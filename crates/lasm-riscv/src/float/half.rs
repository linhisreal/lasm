use lasm_ir::{BinOp, Cond, Diagnostic, FloatOp, Op, Reg, Value};

use super::convert::to_int;
use super::{BOXED, classify, constant, control, freg, rounding, signs, single, words};
use crate::ext::Emit;
use crate::lower::Ctx;
use crate::parser::Operand;

const NAN: u32 = 0x7E00;
const BRAIN_NAN: u32 = 0x7FC0;

// A half reads as the canonical NaN unless every bit above it is set.
fn half(ctx: &Ctx, e: &mut Emit, f: u8, nan: u32) -> Value {
    let (lo, hi) = words(f);
    let mut above = e.bin(BinOp::Srl, Value::Reg(lo), Value::Imm(16));
    if ctx.doubles & 1 << f != 0 {
        above = e.select(Cond::Eq, Value::Reg(hi), BOXED, above, Value::Imm(0));
    }
    let low = e.bin(BinOp::And, Value::Reg(lo), Value::Imm(0xFFFF));
    e.select(Cond::Eq, above, Value::Imm(0xFFFF), low, Value::Imm(nan))
}

impl Emit {
    fn set_half(&mut self, f: u8, low: Value) {
        let boxed = self.bin(BinOp::Or, low, Value::Imm(0xFFFF_0000));
        self.set(words(f).0, boxed);
        self.box_f32(f);
    }

    fn call(&mut self, ctx: &Ctx, op: FloatOp, bits: u8, args: Vec<Value>, word: Word) -> Value {
        let dst = self.temp();
        let word = match word {
            Word::Mode(frm) => control(ctx, frm),
            Word::Exact(word) => Some(word),
        };
        self.float(ctx, op, bits, vec![dst], args, word);
        Value::Reg(dst)
    }

    fn widened(&mut self, ctx: &Ctx, half: Value) -> Value {
        self.call(ctx, FloatOp::Widen, 16, vec![half], Word::Mode(None))
    }
}

enum Word {
    Mode(Option<u32>),
    Exact(Value),
}

/// The `.h` and `.bf16` instructions. Every f16 is an exact f32, so what f16 has no operation
/// for runs on f32.
pub(super) fn half_ops(
    ctx: &Ctx,
    e: &mut Emit,
    mnemonic: &str,
    ops: &[Operand],
) -> Result<bool, Diagnostic> {
    match mnemonic {
        "flh" => {
            ctx.expect_count(ops, &[2])?;
            let f = freg(ctx, ops, 0)?;
            let (base, offset) = ctx.mem(ops, 1)?;
            let dst = e.temp();
            e.ops.push(Op::Load {
                dst,
                base,
                offset,
                size: 2,
                signed: false,
            });
            e.set_half(f, Value::Reg(dst));
            return Ok(true);
        }
        "fsh" => {
            ctx.expect_count(ops, &[2])?;
            let src = Value::Reg(words(freg(ctx, ops, 0)?).0);
            let (base, offset) = ctx.mem(ops, 1)?;
            e.ops.push(Op::Store {
                src,
                base,
                offset,
                size: 2,
            });
            return Ok(true);
        }
        "fmv.x.h" => {
            ctx.expect_count(ops, &[2])?;
            let rd = ctx.reg(ops, 0)?;
            let lo = Value::Reg(words(freg(ctx, ops, 1)?).0);
            let up = e.bin(BinOp::Sll, lo, Value::Imm(16));
            let word = e.bin(BinOp::Sra, up, Value::Imm(16));
            e.set(rd, word);
            return Ok(true);
        }
        "fmv.h.x" => {
            ctx.expect_count(ops, &[2])?;
            let f = freg(ctx, ops, 0)?;
            let x = ctx.value(ops, 1)?;
            e.set_half(f, x);
            return Ok(true);
        }
        _ => {}
    }
    if let Some(rest) = mnemonic.strip_prefix("fcvt.") {
        return convert_half(ctx, e, rest, ops);
    }
    let Some(base) = mnemonic.strip_suffix(".h") else {
        return Ok(false);
    };
    let zero = Value::Imm(0);
    match base {
        "fadd" | "fsub" | "fmul" | "fdiv" | "fsqrt" | "fmadd" | "fmsub" | "fnmsub" | "fnmadd" => {
            let (count, op, neg) = match base {
                "fadd" => (3, FloatOp::Add, None),
                "fsub" => (3, FloatOp::Sub, None),
                "fmul" => (3, FloatOp::Mul, None),
                "fdiv" => (3, FloatOp::Div, None),
                "fsqrt" => (2, FloatOp::Sqrt, None),
                "fmadd" => (4, FloatOp::Fma, Some(0)),
                "fmsub" => (4, FloatOp::Fma, Some(2)),
                "fnmsub" => (4, FloatOp::Fma, Some(1)),
                _ => (4, FloatOp::Fma, Some(3)),
            };
            let (ops, frm) = rounding(ctx, ops, count)?;
            let f = freg(ctx, ops, 0)?;
            let mut args = Vec::new();
            for index in 1..count {
                let x = freg(ctx, ops, index)?;
                args.push(half(ctx, e, x, NAN));
            }
            args.extend(neg.map(Value::Imm));
            let r = e.call(ctx, op, 16, args, Word::Mode(frm));
            e.set_half(f, r);
        }
        "fmin" | "fmax" | "fminm" | "fmaxm" => {
            ctx.expect_count(ops, &[3])?;
            let f = freg(ctx, ops, 0)?;
            let (a, b) = (freg(ctx, ops, 1)?, freg(ctx, ops, 2)?);
            let (a, b) = (half(ctx, e, a, NAN), half(ctx, e, b, NAN));
            let (a, b) = (e.widened(ctx, a), e.widened(ctx, b));
            let op = if base.starts_with("fmin") {
                FloatOp::Min
            } else {
                FloatOp::Max
            };
            let word = control(ctx, None).unwrap_or(zero);
            let mut r = e.call(ctx, op, 32, vec![a, b], Word::Exact(word));
            if base.ends_with('m') {
                r = e.nan_if_unordered(&[a, b], 32, r, 0x7FC0_0000);
            }
            let r = e.call(ctx, FloatOp::Halve, 32, vec![r], Word::Mode(Some(0)));
            e.set_half(f, r);
        }
        "fsgnj" | "fsgnjn" | "fsgnjx" | "fmv" | "fneg" | "fabs" => {
            let (kind, a, b) = signs(ctx, base, ops)?;
            let f = freg(ctx, ops, 0)?;
            let x = half(ctx, e, a, NAN);
            let y = if a == b { x } else { half(ctx, e, b, NAN) };
            let theirs = match kind {
                "fsgnjn" => e.bin(BinOp::Xor, y, Value::Imm(0x8000)),
                "fsgnjx" => e.bin(BinOp::Xor, x, y),
                _ => y,
            };
            let theirs = e.bin(BinOp::And, theirs, Value::Imm(0x8000));
            let mine = e.bin(BinOp::And, x, Value::Imm(0x7FFF));
            let r = e.bin(BinOp::Or, mine, theirs);
            e.set_half(f, r);
        }
        "feq" | "flt" | "fle" | "fgt" | "fge" | "fltq" | "fleq" => {
            ctx.expect_count(ops, &[3])?;
            let rd = ctx.reg(ops, 0)?;
            let (a, b) = if matches!(base, "fgt" | "fge") {
                (2, 1)
            } else {
                (1, 2)
            };
            let (a, b) = (freg(ctx, ops, a)?, freg(ctx, ops, b)?);
            let (a, b) = (half(ctx, e, a, NAN), half(ctx, e, b, NAN));
            let (a, b) = (e.widened(ctx, a), e.widened(ctx, b));
            e.compare(ctx, base, 32, rd, vec![a], vec![b]);
        }
        "fround" | "froundnx" => {
            let (ops, frm) = rounding(ctx, ops, 2)?;
            let f = freg(ctx, ops, 0)?;
            let x = freg(ctx, ops, 1)?;
            let x = half(ctx, e, x, NAN);
            let x = e.widened(ctx, x);
            let word = e.integral_word(ctx, base, frm);
            let r = e.call(ctx, FloatOp::Integral, 32, vec![x], Word::Exact(word));
            let r = e.call(ctx, FloatOp::Halve, 32, vec![r], Word::Mode(Some(0)));
            e.set_half(f, r);
        }
        "fclass" => {
            ctx.expect_count(ops, &[2])?;
            let rd = ctx.reg(ops, 0)?;
            let x = freg(ctx, ops, 1)?;
            let x = half(ctx, e, x, NAN);
            let top = e.bin(BinOp::Sll, x, Value::Imm(16));
            let class = classify(e, top, None, 26, 0x1F);
            e.set(rd, class);
        }
        "fli" => {
            ctx.expect_count(ops, &[2])?;
            let f = freg(ctx, ops, 0)?;
            let bits = match &ops[1] {
                Operand::Sym(name, 0) if name == "min" => 0x0400,
                _ => match constant(ctx, ops, false)? {
                    v if v.is_nan() => NAN,
                    // 2^-16 and 2^-15 are subnormal halves and 2^16 is past the largest one.
                    v if v.is_infinite() || v == 65536.0 => 0x7C00,
                    v if v.abs() < 2f64.powi(-14) => (v * 2f64.powi(24)) as u32,
                    v => {
                        let bits = (v as f32).to_bits();
                        (bits >> 16 & 0x8000) | ((bits & 0x7FFF_FFFF) - (112 << 23)) >> 13
                    }
                },
            };
            e.set_half(f, Value::Imm(bits));
        }
        _ => return Ok(false),
    }
    Ok(true)
}

fn convert_half(ctx: &Ctx, e: &mut Emit, rest: &str, ops: &[Operand]) -> Result<bool, Diagnostic> {
    if !rest.split('.').any(|part| matches!(part, "h" | "bf16")) {
        return Ok(false);
    }
    let (ops, frm) = rounding(ctx, ops, 2)?;
    match rest {
        "h.s" | "h.d" | "bf16.s" => {
            let f = freg(ctx, ops, 0)?;
            let x = freg(ctx, ops, 1)?;
            let (bits, args) = if rest == "h.d" {
                let (lo, hi) = words(x);
                (64, vec![Value::Reg(lo), Value::Reg(hi)])
            } else {
                (32, vec![single(ctx, e, x)])
            };
            let op = if rest == "bf16.s" {
                FloatOp::Brain
            } else {
                FloatOp::Halve
            };
            let r = e.call(ctx, op, bits, args, Word::Mode(frm));
            e.set_half(f, r);
        }
        "s.h" | "d.h" => {
            let f = freg(ctx, ops, 0)?;
            let x = freg(ctx, ops, 1)?;
            let x = half(ctx, e, x, NAN);
            let r = e.widened(ctx, x);
            let (lo, hi) = words(f);
            if rest == "s.h" {
                e.set(lo, r);
                e.box_f32(f);
            } else {
                let word = control(ctx, None);
                e.float(ctx, FloatOp::Widen, 32, vec![lo, hi], vec![r], word);
            }
        }
        "s.bf16" => {
            let f = freg(ctx, ops, 0)?;
            let x = freg(ctx, ops, 1)?;
            let x = half(ctx, e, x, BRAIN_NAN);
            let r = e.bin(BinOp::Sll, x, Value::Imm(16));
            let size = e.bin(BinOp::And, r, Value::Imm(0x7FFF_FFFF));
            let infinity = Value::Imm(0x7F80_0000);
            if ctx.fcsr {
                let quiet = e.bin(BinOp::And, r, Value::Imm(0x40_0000));
                let signaling =
                    e.select(Cond::Eq, quiet, Value::Imm(0), Value::Imm(1), Value::Imm(0));
                let raised = e.select(Cond::Gtu, size, infinity, signaling, Value::Imm(0));
                e.raise(raised);
            }
            let r = e.select(Cond::Gtu, size, infinity, Value::Imm(0x7FC0_0000), r);
            e.set(words(f).0, r);
            e.box_f32(f);
        }
        "h.w" | "h.wu" => {
            let f = freg(ctx, ops, 0)?;
            let x = ctx.value(ops, 1)?;
            let bits = if rest == "h.w" { 32 } else { 64 };
            let args = vec![x, Value::Imm(0), Value::Imm(bits)];
            let r = e.call(ctx, FloatOp::FromInt, 16, args, Word::Mode(frm));
            e.set_half(f, r);
        }
        "w.h" | "wu.h" => {
            let rd: Reg = ctx.reg(ops, 0)?;
            let x = freg(ctx, ops, 1)?;
            let x = half(ctx, e, x, NAN);
            let x = e.widened(ctx, x);
            to_int(ctx, e, rd, vec![x], rest == "w.h", frm);
        }
        _ => return Ok(false),
    }
    Ok(true)
}
