use lasm_ir::{BinOp, Cond, Diagnostic, FloatOp, Op, Reg, Value};

use super::{SIGN, control, float_args, freg, rounding, words};
use crate::ext::Emit;
use crate::lower::Ctx;
use crate::parser::Operand;

pub(crate) fn convert(
    ctx: &Ctx,
    e: &mut Emit,
    rest: &str,
    ops: &[Operand],
) -> Result<bool, Diagnostic> {
    let Some((to, from)) = rest.split_once('.') else {
        return Ok(false);
    };
    let float = |s: &str| match s {
        "s" => Some(false),
        "d" => Some(true),
        _ => None,
    };
    let int = |s: &str| match s {
        "w" => Some(true),
        "wu" => Some(false),
        _ => None,
    };
    let (ops, frm) = rounding(ctx, ops, 2)?;
    match (float(to), float(from), int(to), int(from)) {
        (Some(wide_to), Some(wide_from), _, _) if wide_to != wide_from => {
            let f = freg(ctx, ops, 0)?;
            let args = float_args(ctx, e, ops, 1, wide_from)?;
            let (lo, hi) = words(f);
            if wide_to {
                e.float(
                    ctx,
                    FloatOp::Widen,
                    32,
                    vec![lo, hi],
                    args,
                    control(ctx, frm),
                );
            } else {
                e.float(ctx, FloatOp::Narrow, 64, vec![lo], args, control(ctx, frm));
                e.box_f32(f);
            }
        }
        (Some(wide), None, _, Some(signed)) => {
            let f = freg(ctx, ops, 0)?;
            let x = ctx.value(ops, 1)?;
            let args = if signed {
                vec![x, Value::Imm(0), Value::Imm(32)]
            } else {
                vec![x, Value::Imm(0), Value::Imm(64)]
            };
            let (lo, hi) = words(f);
            let bits = if wide { 64 } else { 32 };
            let dst = if wide { vec![lo, hi] } else { vec![lo] };
            e.float(ctx, FloatOp::FromInt, bits, dst, args, control(ctx, frm));
            if !wide {
                e.box_f32(f);
            }
        }
        (None, Some(wide), Some(signed), _) => {
            let rd = ctx.reg(ops, 0)?;
            let x = float_args(ctx, e, ops, 1, wide)?;
            to_int(ctx, e, rd, x, signed, frm);
        }
        _ => return Ok(false),
    }
    Ok(true)
}

pub(super) fn to_int(
    ctx: &Ctx,
    e: &mut Emit,
    rd: Reg,
    x: Vec<Value>,
    signed: bool,
    frm: Option<u32>,
) {
    let bits = if x.len() == 2 { 64 } else { 32 };
    let (lo, hi) = (e.temp(), e.temp());
    let mut args = x.clone();
    args.push(Value::Imm(64));
    let word = control(ctx, frm);
    let op = if frm == Some(1) {
        FloatOp::Truncate
    } else {
        FloatOp::Round
    };
    let word = if op == FloatOp::Truncate && !ctx.fcsr {
        None
    } else {
        word
    };
    let raised = word.map(|_| e.temp());
    let mut dst = vec![lo, hi];
    if let Some(word) = word {
        args.push(word);
        dst.extend(raised);
    }
    e.ops.push(Op::Float {
        op,
        bits,
        dst,
        args,
    });
    let order = e.temp();
    let zero = vec![Value::Imm(0); x.len()];
    e.ops.push(Op::Float {
        op: FloatOp::Compare,
        bits,
        dst: vec![order],
        args: [x, zero].concat(),
    });
    let (lo, hi, order) = (Value::Reg(lo), Value::Reg(hi), Value::Reg(order));
    let (fits, low, high) = if signed {
        (e.bin(BinOp::Sra, lo, Value::Imm(31)), SIGN, SIGN - 1)
    } else {
        (Value::Imm(0), 0, u32::MAX)
    };
    let saturated = e.select(
        Cond::Eq,
        order,
        Value::Imm(1),
        Value::Imm(low),
        Value::Imm(high),
    );
    let out = e.select(Cond::Eq, hi, fits, lo, saturated);
    if let Some(raised) = raised
        && ctx.fcsr
    {
        let flags = e.select(Cond::Eq, hi, fits, Value::Reg(raised), Value::Imm(1));
        e.raise(flags);
    }
    e.set(rd, out);
}

// From 2^63 up, the low word of the integer is the low mantissa word shifted left.
pub(super) fn to_int_modular(ctx: &Ctx, e: &mut Emit, rd: Reg, x: Vec<Value>) {
    let (low, high) = (x[0], x[1]);
    let (lo, hi) = (e.temp(), e.temp());
    let word = ctx.fcsr.then_some(Value::Imm(3));
    let mut dst = vec![lo, hi];
    let raised = word.map(|_| e.temp());
    dst.extend(raised);
    let args = [vec![low, high, Value::Imm(64)], word.into_iter().collect()].concat();
    e.ops.push(Op::Float {
        op: FloatOp::Truncate,
        bits: 64,
        dst,
        args,
    });
    let (lo, hi) = (Value::Reg(lo), Value::Reg(hi));
    let exp = e.bin(BinOp::Srl, high, Value::Imm(20));
    let exp = e.bin(BinOp::And, exp, Value::Imm(0x7FF));
    let by = e.bin(BinOp::Sub, exp, Value::Imm(1075));
    let shifted = e.bin(BinOp::Sll, low, by);
    let shifted = e.select(Cond::Ltu, by, Value::Imm(32), shifted, Value::Imm(0));
    let negated = e.bin(BinOp::Sub, Value::Imm(0), shifted);
    let shifted = e.select(Cond::Lt, high, Value::Imm(0), negated, shifted);
    let out = e.select(Cond::Ltu, exp, Value::Imm(1023 + 63), lo, shifted);
    if let Some(raised) = raised {
        let fits = e.bin(BinOp::Sra, lo, Value::Imm(31));
        let flags = e.select(Cond::Eq, hi, fits, Value::Reg(raised), Value::Imm(1));
        e.raise(flags);
    }
    e.set(rd, out);
}

// The prelude's 64-bit conversions work on the pair `r`, `r+1`, low word first.
pub(crate) fn convert_long(
    ctx: &Ctx,
    e: &mut Emit,
    rest: &str,
    ops: &[Operand],
) -> Result<bool, Diagnostic> {
    let (ops, frm) = rounding(ctx, ops, 2)?;
    let pair = |index: usize| -> Result<(Reg, Reg), Diagnostic> {
        match ctx.reg(ops, index)? {
            Reg(r) if (1..31).contains(&r) => Ok((Reg(r), Reg(r + 1))),
            _ => Err(ctx.error_at(index, "expected the low register of a pair")),
        }
    };
    match rest {
        "d.l" | "s.l" => {
            let wide = rest == "d.l";
            let f = freg(ctx, ops, 0)?;
            let (lo, hi) = pair(1)?;
            let (dlo, dhi) = words(f);
            let dst = if wide { vec![dlo, dhi] } else { vec![dlo] };
            let args = vec![Value::Reg(lo), Value::Reg(hi), Value::Imm(64)];
            e.float(
                ctx,
                FloatOp::FromInt,
                if wide { 64 } else { 32 },
                dst,
                args,
                control(ctx, frm),
            );
            if !wide {
                e.box_f32(f);
            }
        }
        "l.d" | "l.s" => {
            let wide = rest == "l.d";
            let bits = if wide { 64 } else { 32 };
            let (rlo, rhi) = pair(0)?;
            let x = float_args(ctx, e, ops, 1, wide)?;
            let (lo, hi) = (e.temp(), e.temp());
            let op = if frm == Some(1) {
                FloatOp::Truncate
            } else {
                FloatOp::Round
            };
            let word = if op == FloatOp::Truncate && !ctx.fcsr {
                None
            } else {
                control(ctx, frm)
            };
            let mut args = x.clone();
            args.push(Value::Imm(64));
            e.float(ctx, op, bits, vec![lo, hi], args, word);
            let order = e.temp();
            let zero = vec![Value::Imm(0); x.len()];
            e.ops.push(Op::Float {
                op: FloatOp::Compare,
                bits,
                dst: vec![order],
                args: [x, zero].concat(),
            });
            let (lo, hi, order) = (Value::Reg(lo), Value::Reg(hi), Value::Reg(order));
            let flipped = e.bin(BinOp::Xor, hi, Value::Imm(SIGN));
            let indefinite = e.bin(BinOp::Or, flipped, lo);
            let sat_lo = e.select(
                Cond::Eq,
                order,
                Value::Imm(1),
                Value::Imm(0),
                Value::Imm(u32::MAX),
            );
            let sat_hi = e.select(
                Cond::Eq,
                order,
                Value::Imm(1),
                Value::Imm(SIGN),
                Value::Imm(SIGN - 1),
            );
            let out_lo = e.select(Cond::Eq, indefinite, Value::Imm(0), sat_lo, lo);
            let out_hi = e.select(Cond::Eq, indefinite, Value::Imm(0), sat_hi, hi);
            e.set(rlo, out_lo);
            e.set(rhi, out_hi);
        }
        _ => return Ok(false),
    }
    Ok(true)
}
