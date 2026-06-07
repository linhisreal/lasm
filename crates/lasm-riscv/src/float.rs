use lasm_ir::{BinOp, Cond, Diagnostic, FloatOp, Op, Reg, Value};

use crate::ext::Emit;
use crate::lower::{Ctx, Lowered};
use crate::parser::{Instruction, Item, ItemKind, Operand};

pub const FFLAGS: Reg = Reg(96);
pub const FRM: Reg = Reg(97);
pub const CONTROL: Reg = Reg(98);

const SIGN: u32 = 0x8000_0000;
const BOXED: Value = Value::Imm(0xFFFF_FFFF);

fn words(f: u8) -> (Reg, Reg) {
    (Reg(32 + 2 * f), Reg(33 + 2 * f))
}

fn freg(ctx: &Ctx, ops: &[Operand], index: usize) -> Result<u8, Diagnostic> {
    match ops.get(index) {
        Some(Operand::FReg(f)) => Ok(*f),
        _ => Err(ctx.error_at(index, "expected a float register")),
    }
}

// The f register an instruction writes all 64 bits of, which can leave an f32 unboxed.
pub fn double_written(item: &Item) -> Option<u8> {
    let ItemKind::Instr(Instruction { mnemonic, operands }) = &item.kind else {
        return None;
    };
    let Some(Operand::FReg(f)) = operands.first() else {
        return None;
    };
    let name = mnemonic.trim_start_matches('.');
    let double = match name.strip_prefix("fcvt.") {
        Some(rest) => rest.starts_with("d."),
        None => name == "fld" || name == "fmvp.d.x" || name.ends_with(".d") && name != "fsd",
    };
    double.then_some(*f)
}

// An f32 operand reads as the canonical NaN unless its high word is all ones; only registers
// the program writes as doubles need the check.
fn single(ctx: &Ctx, e: &mut Emit, f: u8) -> Value {
    let (lo, hi) = words(f);
    if ctx.doubles & 1 << f == 0 {
        return Value::Reg(lo);
    }
    let earlier = e.ops.iter().find_map(|op| match op {
        Op::Select { dst, a, then, .. } if *a == Value::Reg(hi) && *then == Value::Reg(lo) => {
            Some(Value::Reg(*dst))
        }
        _ => None,
    });
    if let Some(earlier) = earlier {
        return earlier;
    }
    e.select(
        Cond::Eq,
        Value::Reg(hi),
        BOXED,
        Value::Reg(lo),
        Value::Imm(0x7FC0_0000),
    )
}

// The words of a float operand: one for f32, low then high for f64.
fn float_args(
    ctx: &Ctx,
    e: &mut Emit,
    ops: &[Operand],
    index: usize,
    wide: bool,
) -> Result<Vec<Value>, Diagnostic> {
    let f = freg(ctx, ops, index)?;
    let (lo, hi) = words(f);
    Ok(if wide {
        vec![Value::Reg(lo), Value::Reg(hi)]
    } else {
        vec![single(ctx, e, f)]
    })
}

fn frm_of(name: &str) -> Option<u32> {
    Some(match name {
        "rne" => 0,
        "rtz" => 1,
        "rdn" => 2,
        "rup" => 3,
        "rmm" => 4,
        "dyn" => 7,
        _ => return None,
    })
}

// The float control word for a RISC-V rounding mode; 5 and 6 are reserved and round to nearest.
fn control_of(frm: u32) -> u32 {
    match frm {
        1 => 3,
        2 => 1,
        3 => 2,
        4 => 128,
        _ => 0,
    }
}

// Splits off a trailing rounding-mode operand, checking the count of the rest.
fn rounding<'a>(
    ctx: &Ctx,
    ops: &'a [Operand],
    count: usize,
) -> Result<(&'a [Operand], Option<u32>), Diagnostic> {
    ctx.expect_count(ops, &[count, count + 1])?;
    if ops.len() == count {
        return Ok((ops, None));
    }
    match &ops[count] {
        Operand::Sym(name, 0) if frm_of(name).is_some() => Ok((&ops[..count], frm_of(name))),
        _ => Err(ctx.error_at(count, "expected a rounding mode")),
    }
}

// The control word an op takes, or None to round to nearest without tracking exceptions.
fn control(ctx: &Ctx, frm: Option<u32>) -> Option<Value> {
    match frm {
        None | Some(7) if ctx.fcsr => Some(Value::Reg(CONTROL)),
        None | Some(7) | Some(0) if !ctx.fcsr => None,
        Some(frm) => Some(Value::Imm(control_of(frm))),
        None => unreachable!("handled above"),
    }
}

impl Emit {
    // Runs a float op; with a control word, the exceptions it raised go into fflags if tracked.
    fn float(
        &mut self,
        ctx: &Ctx,
        op: FloatOp,
        bits: u8,
        mut dst: Vec<Reg>,
        mut args: Vec<Value>,
        control: Option<Value>,
    ) {
        let mut raised = None;
        if let Some(control) = control {
            args.push(control);
            let t = self.temp();
            dst.push(t);
            raised = Some(t);
        }
        self.ops.push(Op::Float {
            op,
            bits,
            dst,
            args,
        });
        if let Some(t) = raised
            && ctx.fcsr
        {
            self.raise(Value::Reg(t));
        }
    }

    fn raise(&mut self, flags: Value) {
        self.ops.push(Op::Bin {
            op: BinOp::Or,
            dst: FFLAGS,
            a: Value::Reg(FFLAGS),
            b: flags,
        });
    }

    fn box_f32(&mut self, f: u8) {
        self.set(words(f).1, BOXED);
    }

    // fflags in RISC-V order (NV DZ OF UF NX) from the x86 order the runtime raises them in.
    fn riscv_flags(&mut self, x86: Value) -> Value {
        let mut out = Value::Imm(0);
        for (bit, shift) in [(1u32, 4i32), (4, 1), (8, -1), (16, -3), (32, -5)] {
            let b = self.bin(BinOp::And, x86, Value::Imm(bit));
            let moved = if shift > 0 {
                self.bin(BinOp::Sll, b, Value::Imm(shift as u32))
            } else {
                self.bin(BinOp::Srl, b, Value::Imm((-shift) as u32))
            };
            out = if out == Value::Imm(0) {
                moved
            } else {
                self.bin(BinOp::Or, out, moved)
            };
        }
        out
    }

    fn x86_flags(&mut self, riscv: Value) -> Value {
        let mut out = Value::Imm(0);
        for (bit, shift) in [(16u32, -4i32), (8, -1), (4, 1), (2, 3), (1, 5)] {
            let b = self.bin(BinOp::And, riscv, Value::Imm(bit));
            let moved = if shift > 0 {
                self.bin(BinOp::Sll, b, Value::Imm(shift as u32))
            } else {
                self.bin(BinOp::Srl, b, Value::Imm((-shift) as u32))
            };
            out = if out == Value::Imm(0) {
                moved
            } else {
                self.bin(BinOp::Or, out, moved)
            };
        }
        out
    }
}

/// The value of float CSR 1 (fflags), 2 (frm) or 3 (fcsr).
pub fn read_csr(e: &mut Emit, number: u32) -> Value {
    if number == 2 {
        let old = e.temp();
        e.set(old, Value::Reg(FRM));
        return Value::Reg(old);
    }
    let flags = e.riscv_flags(Value::Reg(FFLAGS));
    if number == 1 {
        return flags;
    }
    let frm = e.bin(BinOp::Sll, Value::Reg(FRM), Value::Imm(5));
    e.bin(BinOp::Or, frm, flags)
}

/// Sets float CSR 1, 2 or 3, and with frm the control word it rounds by.
pub fn write_csr(e: &mut Emit, number: u32, new: Value) {
    if number != 2 {
        let low = e.bin(BinOp::And, new, Value::Imm(31));
        let x86 = e.x86_flags(low);
        e.set(FFLAGS, x86);
    }
    if number != 1 {
        let frm = if number == 3 {
            e.bin(BinOp::Srl, new, Value::Imm(5))
        } else {
            new
        };
        let frm = e.bin(BinOp::And, frm, Value::Imm(7));
        // Two bits a mode: RNE 0, RTZ 3, RDN 1, RUP 2, packed as 0b10_01_11_00.
        let pair = e.bin(BinOp::Sll, frm, Value::Imm(1));
        let table = e.bin(BinOp::Srl, Value::Imm(0x9C), pair);
        let mode = e.bin(BinOp::And, table, Value::Imm(3));
        let word = e.select(Cond::Eq, frm, Value::Imm(4), Value::Imm(128), mode);
        e.set(FRM, frm);
        e.set(CONTROL, word);
    }
}

fn suffix(mnemonic: &str) -> Option<(&str, bool)> {
    if let Some(base) = mnemonic.strip_suffix(".s") {
        Some((base, false))
    } else {
        mnemonic.strip_suffix(".d").map(|base| (base, true))
    }
}

/// Lowers an F, D or Zfa move instruction, or returns None for anything else.
pub fn lower(ctx: &Ctx, mnemonic: &str, ops: &[Operand]) -> Result<Option<Lowered>, Diagnostic> {
    let mut e = Emit::new();
    match mnemonic {
        "flw" | "fsw" | "fld" | "fsd" => {
            ctx.expect_count(ops, &[2])?;
            let f = freg(ctx, ops, 0)?;
            let (base, offset) = ctx.mem(ops, 1)?;
            let (lo, hi) = words(f);
            let wide = mnemonic.ends_with('d');
            let load = mnemonic.starts_with("fl");
            for (word, at) in [(lo, offset), (hi, offset + 4)]
                .into_iter()
                .take(1 + wide as usize)
            {
                e.ops.push(if load {
                    Op::Load {
                        dst: word,
                        base,
                        offset: at,
                        size: 4,
                        signed: false,
                    }
                } else {
                    Op::Store {
                        src: Value::Reg(word),
                        base,
                        offset: at,
                        size: 4,
                    }
                });
            }
            if load && !wide {
                e.box_f32(f);
            }
            return e.done().map(Some);
        }
        "fmv.x.w" | "fmv.x.s" => {
            ctx.expect_count(ops, &[2])?;
            let (lo, _) = words(freg(ctx, ops, 1)?);
            e.set(ctx.reg(ops, 0)?, Value::Reg(lo));
            return e.done().map(Some);
        }
        "fmv.w.x" | "fmv.s.x" => {
            ctx.expect_count(ops, &[2])?;
            let f = freg(ctx, ops, 0)?;
            e.set(words(f).0, ctx.value(ops, 1)?);
            e.box_f32(f);
            return e.done().map(Some);
        }
        "fmvh.x.d" => {
            ctx.expect_count(ops, &[2])?;
            let (_, hi) = words(freg(ctx, ops, 1)?);
            e.set(ctx.reg(ops, 0)?, Value::Reg(hi));
            return e.done().map(Some);
        }
        "fmvp.d.x" => {
            ctx.expect_count(ops, &[3])?;
            let (lo, hi) = words(freg(ctx, ops, 0)?);
            let (a, b) = (ctx.value(ops, 1)?, ctx.value(ops, 2)?);
            e.set(lo, a);
            e.set(hi, b);
            return e.done().map(Some);
        }
        _ => {}
    }
    if let Some(rest) = mnemonic.strip_prefix(".fcvt.") {
        return convert_long(ctx, &mut e, rest, ops).map(|found| found.then_some((e.ops, None)));
    }
    if let Some(rest) = mnemonic.strip_prefix("fcvt.") {
        return convert(ctx, &mut e, rest, ops).map(|found| found.then_some((e.ops, None)));
    }
    let Some((base, wide)) = suffix(mnemonic) else {
        return Ok(None);
    };
    let bits = if wide { 64 } else { 32 };
    let result = |f: u8| -> Vec<Reg> {
        let (lo, hi) = words(f);
        if wide { vec![lo, hi] } else { vec![lo] }
    };
    match base {
        "fadd" | "fsub" | "fmul" | "fdiv" | "fsqrt" => {
            let unary = base == "fsqrt";
            let (ops, frm) = rounding(ctx, ops, if unary { 2 } else { 3 })?;
            let f = freg(ctx, ops, 0)?;
            let mut args = float_args(ctx, &mut e, ops, 1, wide)?;
            if !unary {
                args.extend(float_args(ctx, &mut e, ops, 2, wide)?);
            }
            let op = match base {
                "fadd" => FloatOp::Add,
                "fsub" => FloatOp::Sub,
                "fmul" => FloatOp::Mul,
                "fdiv" => FloatOp::Div,
                _ => FloatOp::Sqrt,
            };
            let dst = result(f);
            e.float(ctx, op, bits, dst, args, control(ctx, frm));
            if !wide {
                e.box_f32(f);
            }
        }
        "fmin" | "fmax" => {
            ctx.expect_count(ops, &[3])?;
            let f = freg(ctx, ops, 0)?;
            let mut args = float_args(ctx, &mut e, ops, 1, wide)?;
            args.extend(float_args(ctx, &mut e, ops, 2, wide)?);
            let op = if base == "fmin" {
                FloatOp::Min
            } else {
                FloatOp::Max
            };
            // The runtime gives RISC-V's min and max only on its exact path, never inline.
            let word = control(ctx, None).unwrap_or(Value::Imm(0));
            let dst = result(f);
            e.float(ctx, op, bits, dst, args, Some(word));
            if !wide {
                e.box_f32(f);
            }
        }
        "fmadd" | "fmsub" | "fnmsub" | "fnmadd" => {
            let (ops, frm) = rounding(ctx, ops, 4)?;
            let f = freg(ctx, ops, 0)?;
            let mut args = Vec::new();
            for index in 1..4 {
                args.extend(float_args(ctx, &mut e, ops, index, wide)?);
            }
            let neg = match base {
                "fmadd" => 0,
                "fmsub" => 2,
                "fnmsub" => 1,
                _ => 3,
            };
            args.push(Value::Imm(neg));
            let dst = result(f);
            e.float(ctx, FloatOp::Fma, bits, dst, args, control(ctx, frm));
            if !wide {
                e.box_f32(f);
            }
        }
        "fsgnj" | "fsgnjn" | "fsgnjx" | "fmv" | "fneg" | "fabs" => {
            let (kind, a, b) = match base {
                "fmv" | "fneg" | "fabs" => {
                    ctx.expect_count(ops, &[2])?;
                    let kind = match base {
                        "fmv" => "fsgnj",
                        "fneg" => "fsgnjn",
                        _ => "fsgnjx",
                    };
                    (kind, freg(ctx, ops, 1)?, freg(ctx, ops, 1)?)
                }
                _ => {
                    ctx.expect_count(ops, &[3])?;
                    (base, freg(ctx, ops, 1)?, freg(ctx, ops, 2)?)
                }
            };
            let f = freg(ctx, ops, 0)?;
            let (top, low) = if wide {
                (Value::Reg(words(a).1), Some(words(a).0))
            } else {
                (single(ctx, &mut e, a), None)
            };
            let other = match (wide, a == b) {
                (true, _) => Value::Reg(words(b).1),
                (false, true) => top,
                (false, false) => single(ctx, &mut e, b),
            };
            let (dst_top, dst_low) = if wide {
                (words(f).1, Some(words(f).0))
            } else {
                (words(f).0, None)
            };
            let sign = if kind == "fsgnj" && a == b {
                top
            } else {
                let theirs = e.bin(BinOp::And, other, Value::Imm(SIGN));
                match kind {
                    "fsgnj" | "fsgnjn" => {
                        let theirs = if kind == "fsgnjn" {
                            e.bin(BinOp::Xor, theirs, Value::Imm(SIGN))
                        } else {
                            theirs
                        };
                        let mine = e.bin(BinOp::And, top, Value::Imm(!SIGN));
                        e.bin(BinOp::Or, mine, theirs)
                    }
                    _ => e.bin(BinOp::Xor, top, theirs),
                }
            };
            e.set(dst_top, sign);
            if let (Some(dst_low), Some(low)) = (dst_low, low) {
                e.set(dst_low, Value::Reg(low));
            }
            if !wide {
                e.box_f32(f);
            }
        }
        "feq" | "flt" | "fle" | "fgt" | "fge" => {
            ctx.expect_count(ops, &[3])?;
            let rd = ctx.reg(ops, 0)?;
            let (x, y) = if matches!(base, "fgt" | "fge") {
                (2, 1)
            } else {
                (1, 2)
            };
            let mut args = float_args(ctx, &mut e, ops, x, wide)?;
            args.extend(float_args(ctx, &mut e, ops, y, wide)?);
            let word = match control(ctx, None) {
                Some(word) if base != "feq" => Some(e.bin(BinOp::Or, word, Value::Imm(16))),
                word => word,
            };
            let r = e.temp();
            e.float(ctx, FloatOp::Compare, bits, vec![r], args, word);
            let r = Value::Reg(r);
            let out = match base {
                "feq" => e.select(Cond::Eq, r, Value::Imm(2), Value::Imm(1), Value::Imm(0)),
                "flt" | "fgt" => e.select(Cond::Eq, r, Value::Imm(1), Value::Imm(1), Value::Imm(0)),
                _ => {
                    let less = e.bin(BinOp::Sub, r, Value::Imm(1));
                    e.select(Cond::Ltu, less, Value::Imm(2), Value::Imm(1), Value::Imm(0))
                }
            };
            e.set(rd, out);
        }
        "fround" | "froundnx" => {
            let (ops, frm) = rounding(ctx, ops, 2)?;
            let f = freg(ctx, ops, 0)?;
            let args = float_args(ctx, &mut e, ops, 1, wide)?;
            let quiet = if base == "fround" { 32 } else { 0 };
            let word = match control(ctx, frm) {
                Some(Value::Imm(word)) => Value::Imm(word | quiet),
                Some(word) if quiet != 0 => e.bin(BinOp::Or, word, Value::Imm(quiet)),
                Some(word) => word,
                None => Value::Imm(quiet),
            };
            let dst = result(f);
            e.float(ctx, FloatOp::Integral, bits, dst, args, Some(word));
            if !wide {
                e.box_f32(f);
            }
        }
        "fclass" => {
            ctx.expect_count(ops, &[2])?;
            let rd = ctx.reg(ops, 0)?;
            let x = freg(ctx, ops, 1)?;
            let (lo, hi) = words(x);
            let (top, shift, max, frac_mask, quiet_bit) = if wide {
                (Value::Reg(hi), 20, 0x7FF, 0xF_FFFF, 0x8_0000)
            } else {
                (single(ctx, &mut e, x), 23, 0xFF, 0x7F_FFFF, 0x40_0000)
            };
            let exp = e.bin(BinOp::Srl, top, Value::Imm(shift));
            let exp = e.bin(BinOp::And, exp, Value::Imm(max));
            let mut frac = e.bin(BinOp::And, top, Value::Imm(frac_mask));
            if wide {
                frac = e.bin(BinOp::Or, frac, Value::Reg(lo));
            }
            let sign = e.bin(BinOp::Srl, top, Value::Imm(31));
            let zero_or_sub = e.select(Cond::Eq, frac, Value::Imm(0), Value::Imm(3), Value::Imm(2));
            let inf_or_normal =
                e.select(Cond::Eq, exp, Value::Imm(max), Value::Imm(0), Value::Imm(1));
            let k = e.select(Cond::Eq, exp, Value::Imm(0), zero_or_sub, inf_or_normal);
            let positive = e.bin(BinOp::Sub, Value::Imm(7), k);
            let ordered = e.select(Cond::Eq, sign, Value::Imm(0), positive, k);
            let quiet = e.bin(BinOp::And, top, Value::Imm(quiet_bit));
            let nan = e.select(Cond::Eq, quiet, Value::Imm(0), Value::Imm(8), Value::Imm(9));
            let special = e.select(Cond::Eq, frac, Value::Imm(0), ordered, nan);
            let index = e.select(Cond::Eq, exp, Value::Imm(max), special, ordered);
            let class = e.bin(BinOp::Sll, Value::Imm(1), index);
            e.set(rd, class);
        }
        _ => return Ok(None),
    }
    e.done().map(Some)
}

// `fcvt.<to>.<from>`: between widths, from integers, and to integers saturating as RISC-V does.
fn convert(ctx: &Ctx, e: &mut Emit, rest: &str, ops: &[Operand]) -> Result<bool, Diagnostic> {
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
            let bits = if wide { 64 } else { 32 };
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
        _ => return Ok(false),
    }
    Ok(true)
}

// The prelude's 64-bit conversions on the register pair `r`, `r+1`, low word first:
// `.fcvt.d.l fd, r` and `.fcvt.s.l`, and `.fcvt.l.d r, fs, rm` and `.fcvt.l.s`, which saturate.
fn convert_long(ctx: &Ctx, e: &mut Emit, rest: &str, ops: &[Operand]) -> Result<bool, Diagnostic> {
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
