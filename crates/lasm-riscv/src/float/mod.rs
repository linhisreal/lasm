mod convert;
mod csr;
mod half;

use lasm_ir::{BinOp, Cond, Diagnostic, FloatOp, Op, Reg, Value};

use crate::ext::Emit;
use crate::lower::{Ctx, Lowered};
use crate::parser::{Instruction, Item, ItemKind, Operand};
use convert::{convert, convert_long, to_int_modular};
pub(crate) use csr::read_csr;
pub(crate) use csr::write_csr;
use half::half_ops;

pub(crate) const FFLAGS: Reg = Reg(96);
pub(crate) const FRM: Reg = Reg(97);
pub(crate) const CONTROL: Reg = Reg(98);

const SIGN: u32 = 0x8000_0000;
const BOXED: Value = Value::Imm(0xFFFF_FFFF);

pub(crate) fn words(f: u8) -> (Reg, Reg) {
    (Reg(32 + 2 * f as u16), Reg(33 + 2 * f as u16))
}

fn freg(ctx: &Ctx, ops: &[Operand], index: usize) -> Result<u8, Diagnostic> {
    match ops.get(index) {
        Some(Operand::FReg(f)) => Ok(*f),
        _ => Err(ctx.error_at(index, "expected a float register")),
    }
}

// The f register an instruction writes all 64 bits of, which can leave an f32 unboxed.
pub(crate) fn double_written(item: &Item) -> Option<u8> {
    let ItemKind::Instr(Instruction {
        mnemonic, operands, ..
    }) = &item.kind
    else {
        return None;
    };
    let Some(Operand::FReg(f)) = operands.first() else {
        return None;
    };
    let name = mnemonic.trim_start_matches('.');
    let double = match name.strip_prefix("fcvt.") {
        Some(rest) => rest.starts_with("d."),
        None => {
            matches!(name, "fld" | "fmvp.d.x" | "vfmv.f.s") || name.ends_with(".d") && name != "fsd"
        }
    };
    double.then_some(*f)
}

// NaN boxing: an f32 reads as the canonical NaN unless its high word is all ones.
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

fn control(ctx: &Ctx, frm: Option<u32>) -> Option<Value> {
    match frm {
        None | Some(7) if ctx.fcsr => Some(Value::Reg(CONTROL)),
        None | Some(7 | 0) if !ctx.fcsr => None,
        Some(frm) => Some(Value::Imm(control_of(frm))),
        None => unreachable!("handled above"),
    }
}

// The 32 values `fli` can load; `min` is the smallest normal number of the format.
fn constant(ctx: &Ctx, ops: &[Operand], wide: bool) -> Result<f64, Diagnostic> {
    let normal = if wide {
        f64::MIN_POSITIVE
    } else {
        f32::MIN_POSITIVE.into()
    };
    let value = match &ops[1] {
        Operand::Float(value) => *value,
        Operand::Imm(value) => *value as f64,
        Operand::Sym(name, 0) => match name.as_str() {
            "min" => return Ok(normal),
            "inf" => return Ok(f64::INFINITY),
            "nan" => return Ok(f64::from_bits(0x7FF8 << 48)),
            _ => 0.0,
        },
        _ => 0.0,
    };
    let steps = (-2..=1).flat_map(|e| [1.0, 1.25, 1.5, 1.75].map(|m| m * 2f64.powi(e)));
    let powers = [-16, -15, -8, -7, -4, -3, 2, 3, 4, 7, 8, 15, 16].map(|e| 2f64.powi(e));
    if value == -1.0 || value == normal || steps.chain(powers).any(|v| v == value && v != 3.5) {
        return Ok(value);
    }
    Err(ctx.error_at(1, "`fli` can't load this value"))
}

fn suffix(mnemonic: &str) -> Option<(&str, bool)> {
    if let Some(base) = mnemonic.strip_suffix(".s") {
        Some((base, false))
    } else {
        mnemonic.strip_suffix(".d").map(|base| (base, true))
    }
}

// `fmv`, `fneg` and `fabs` are the sign injections with both operands the same.
fn signs(ctx: &Ctx, base: &str, ops: &[Operand]) -> Result<(&'static str, u8, u8), Diagnostic> {
    let kind = match base {
        "fmv" | "fsgnj" => "fsgnj",
        "fneg" | "fsgnjn" => "fsgnjn",
        _ => "fsgnjx",
    };
    let same = !base.starts_with("fsgnj");
    ctx.expect_count(ops, &[if same { 2 } else { 3 }])?;
    let a = freg(ctx, ops, 1)?;
    Ok((kind, a, if same { a } else { freg(ctx, ops, 2)? }))
}

// The class bit of a float whose top word is `top`; `low` is the rest of an f64.
fn classify(e: &mut Emit, top: Value, low: Option<Value>, shift: u32, max: u32) -> Value {
    let exp = e.bin(BinOp::Srl, top, Value::Imm(shift));
    let exp = e.bin(BinOp::And, exp, Value::Imm(max));
    let mut frac = e.bin(BinOp::And, top, Value::Imm((1 << shift) - 1));
    if let Some(low) = low {
        frac = e.bin(BinOp::Or, frac, low);
    }
    let sign = e.bin(BinOp::Srl, top, Value::Imm(31));
    let zero_or_sub = e.select(Cond::Eq, frac, Value::Imm(0), Value::Imm(3), Value::Imm(2));
    let inf_or_normal = e.select(Cond::Eq, exp, Value::Imm(max), Value::Imm(0), Value::Imm(1));
    let k = e.select(Cond::Eq, exp, Value::Imm(0), zero_or_sub, inf_or_normal);
    let positive = e.bin(BinOp::Sub, Value::Imm(7), k);
    let ordered = e.select(Cond::Eq, sign, Value::Imm(0), positive, k);
    let quiet = e.bin(BinOp::And, top, Value::Imm(1 << (shift - 1)));
    let nan = e.select(Cond::Eq, quiet, Value::Imm(0), Value::Imm(8), Value::Imm(9));
    let special = e.select(Cond::Eq, frac, Value::Imm(0), ordered, nan);
    let index = e.select(Cond::Eq, exp, Value::Imm(max), special, ordered);
    e.bin(BinOp::Sll, Value::Imm(1), index)
}

fn result(f: u8, wide: bool) -> Vec<Reg> {
    let (lo, hi) = words(f);
    if wide { vec![lo, hi] } else { vec![lo] }
}

pub(crate) fn lower(
    ctx: &Ctx,
    mnemonic: &str,
    ops: &[Operand],
) -> Result<Option<Lowered>, Diagnostic> {
    let mut e = Emit::new();
    match mnemonic {
        "flw" | "fsw" | "fld" | "fsd" => {
            load_or_store(ctx, &mut e, mnemonic, ops)?;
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
    if half_ops(ctx, &mut e, mnemonic, ops)? {
        return e.done().map(Some);
    }
    if mnemonic == "fcvtmod.w.d" {
        let (ops, frm) = rounding(ctx, ops, 2)?;
        if frm != Some(1) {
            return Err(ctx.error_at_item("`fcvtmod.w.d` needs the rounding mode `rtz`"));
        }
        let rd = ctx.reg(ops, 0)?;
        let x = float_args(ctx, &mut e, ops, 1, true)?;
        to_int_modular(ctx, &mut e, rd, x);
        return e.done().map(Some);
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
    match base {
        "fadd" | "fsub" | "fmul" | "fdiv" | "fsqrt" => {
            arithmetic(ctx, &mut e, base, wide, ops)?;
        }
        "fmin" | "fmax" | "fminm" | "fmaxm" => {
            minimum_or_maximum(ctx, &mut e, base, wide, ops)?;
        }
        "fmadd" | "fmsub" | "fnmsub" | "fnmadd" => {
            multiply_add(ctx, &mut e, base, wide, ops)?;
        }
        "fsgnj" | "fsgnjn" | "fsgnjx" | "fmv" | "fneg" | "fabs" => {
            move_sign(ctx, &mut e, base, wide, ops)?;
        }
        "feq" | "flt" | "fle" | "fgt" | "fge" | "fltq" | "fleq" => {
            compare(ctx, &mut e, base, wide, ops)?;
        }
        "fli" => {
            ctx.expect_count(ops, &[2])?;
            let f = freg(ctx, ops, 0)?;
            let value = constant(ctx, ops, wide)?;
            let (lo, hi) = words(f);
            if wide {
                let bits = value.to_bits();
                e.set(lo, Value::Imm(bits as u32));
                e.set(hi, Value::Imm((bits >> 32) as u32));
            } else {
                e.set(lo, Value::Imm((value as f32).to_bits()));
                e.box_f32(f);
            }
        }
        "fround" | "froundnx" => {
            let (ops, frm) = rounding(ctx, ops, 2)?;
            let f = freg(ctx, ops, 0)?;
            let args = float_args(ctx, &mut e, ops, 1, wide)?;
            let word = e.integral_word(ctx, base, frm);
            let dst = result(f, wide);
            e.float(ctx, FloatOp::Integral, bits, dst, args, Some(word));
            if !wide {
                e.box_f32(f);
            }
        }
        "fclass" => {
            class_of(ctx, &mut e, wide, ops)?;
        }
        _ => return Ok(None),
    }
    e.done().map(Some)
}

fn load_or_store(
    ctx: &Ctx,
    e: &mut Emit,
    mnemonic: &str,
    ops: &[Operand],
) -> Result<(), Diagnostic> {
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
    Ok(())
}

fn arithmetic(
    ctx: &Ctx,
    e: &mut Emit,
    base: &str,
    wide: bool,
    ops: &[Operand],
) -> Result<(), Diagnostic> {
    let bits = if wide { 64 } else { 32 };

    let unary = base == "fsqrt";
    let (ops, frm) = rounding(ctx, ops, if unary { 2 } else { 3 })?;
    let f = freg(ctx, ops, 0)?;
    let mut args = float_args(ctx, e, ops, 1, wide)?;
    if !unary {
        args.extend(float_args(ctx, e, ops, 2, wide)?);
    }
    let op = match base {
        "fadd" => FloatOp::Add,
        "fsub" => FloatOp::Sub,
        "fmul" => FloatOp::Mul,
        "fdiv" => FloatOp::Div,
        _ => FloatOp::Sqrt,
    };
    let dst = result(f, wide);
    e.float(ctx, op, bits, dst, args, control(ctx, frm));
    if !wide {
        e.box_f32(f);
    }
    Ok(())
}

fn minimum_or_maximum(
    ctx: &Ctx,
    e: &mut Emit,
    base: &str,
    wide: bool,
    ops: &[Operand],
) -> Result<(), Diagnostic> {
    let bits = if wide { 64 } else { 32 };

    ctx.expect_count(ops, &[3])?;
    let f = freg(ctx, ops, 0)?;
    let mut args = float_args(ctx, e, ops, 1, wide)?;
    args.extend(float_args(ctx, e, ops, 2, wide)?);
    let op = if base.starts_with("fmin") {
        FloatOp::Min
    } else {
        FloatOp::Max
    };
    // The runtime gives RISC-V's min and max only on its exact path, never inline.
    let word = control(ctx, None).unwrap_or(Value::Imm(0));
    let dst = result(f, wide);
    if base.ends_with('m') {
        let t: Vec<Reg> = dst.iter().map(|_| e.temp()).collect();
        e.float(ctx, op, bits, t.clone(), args.clone(), Some(word));
        let top = Value::Reg(t[t.len() - 1]);
        let nan = if wide { 0x7FF8_0000 } else { 0x7FC0_0000 };
        let top = e.nan_if_unordered(&args, bits, top, nan);
        if wide {
            let low = e.nan_if_unordered(&args, bits, Value::Reg(t[0]), 0);
            e.set(dst[0], low);
        }
        e.set(dst[dst.len() - 1], top);
    } else {
        e.float(ctx, op, bits, dst, args, Some(word));
    }
    if !wide {
        e.box_f32(f);
    }
    Ok(())
}

fn multiply_add(
    ctx: &Ctx,
    e: &mut Emit,
    base: &str,
    wide: bool,
    ops: &[Operand],
) -> Result<(), Diagnostic> {
    let bits = if wide { 64 } else { 32 };

    let (ops, frm) = rounding(ctx, ops, 4)?;
    let f = freg(ctx, ops, 0)?;
    let mut args = Vec::new();
    for index in 1..4 {
        args.extend(float_args(ctx, e, ops, index, wide)?);
    }
    let neg = match base {
        "fmadd" => 0,
        "fmsub" => 2,
        "fnmsub" => 1,
        _ => 3,
    };
    args.push(Value::Imm(neg));
    let dst = result(f, wide);
    e.float(ctx, FloatOp::Fma, bits, dst, args, control(ctx, frm));
    if !wide {
        e.box_f32(f);
    }
    Ok(())
}

fn move_sign(
    ctx: &Ctx,
    e: &mut Emit,
    base: &str,
    wide: bool,
    ops: &[Operand],
) -> Result<(), Diagnostic> {
    let (kind, a, b) = signs(ctx, base, ops)?;
    let f = freg(ctx, ops, 0)?;
    let (top, low) = if wide {
        (Value::Reg(words(a).1), Some(words(a).0))
    } else {
        (single(ctx, e, a), None)
    };
    let other = match (wide, a == b) {
        (true, _) => Value::Reg(words(b).1),
        (false, true) => top,
        (false, false) => single(ctx, e, b),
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
    Ok(())
}

fn compare(
    ctx: &Ctx,
    e: &mut Emit,
    base: &str,
    wide: bool,
    ops: &[Operand],
) -> Result<(), Diagnostic> {
    let bits = if wide { 64 } else { 32 };

    ctx.expect_count(ops, &[3])?;
    let rd = ctx.reg(ops, 0)?;
    let (x, y) = if matches!(base, "fgt" | "fge") {
        (2, 1)
    } else {
        (1, 2)
    };
    let x = float_args(ctx, e, ops, x, wide)?;
    let y = float_args(ctx, e, ops, y, wide)?;
    e.compare(ctx, base, bits, rd, x, y);
    Ok(())
}

fn class_of(ctx: &Ctx, e: &mut Emit, wide: bool, ops: &[Operand]) -> Result<(), Diagnostic> {
    ctx.expect_count(ops, &[2])?;
    let rd = ctx.reg(ops, 0)?;
    let x = freg(ctx, ops, 1)?;
    let (lo, hi) = words(x);
    let class = if wide {
        classify(e, Value::Reg(hi), Some(Value::Reg(lo)), 20, 0x7FF)
    } else {
        let top = single(ctx, e, x);
        classify(e, top, None, 23, 0xFF)
    };
    e.set(rd, class);
    Ok(())
}

impl Emit {
    fn compare(&mut self, ctx: &Ctx, base: &str, bits: u8, rd: Reg, x: Vec<Value>, y: Vec<Value>) {
        let word = match control(ctx, None) {
            Some(word) if !base.ends_with('q') => Some(self.bin(BinOp::Or, word, Value::Imm(16))),
            word => word,
        };
        let r = self.temp();
        self.float(ctx, FloatOp::Compare, bits, vec![r], [x, y].concat(), word);
        let r = Value::Reg(r);
        let (one, zero) = (Value::Imm(1), Value::Imm(0));
        let out = match base {
            "feq" => self.select(Cond::Eq, r, Value::Imm(2), one, zero),
            "flt" | "fgt" | "fltq" => self.select(Cond::Eq, r, one, one, zero),
            _ => {
                let less = self.bin(BinOp::Sub, r, one);
                self.select(Cond::Ltu, less, Value::Imm(2), one, zero)
            }
        };
        self.set(rd, out);
    }

    fn integral_word(&mut self, ctx: &Ctx, base: &str, frm: Option<u32>) -> Value {
        let quiet = if base == "fround" { 32 } else { 0 };
        match control(ctx, frm) {
            Some(Value::Imm(word)) => Value::Imm(word | quiet),
            Some(word) if quiet != 0 => self.bin(BinOp::Or, word, Value::Imm(quiet)),
            Some(word) => word,
            None => Value::Imm(quiet),
        }
    }

    fn nan_if_unordered(&mut self, args: &[Value], bits: u8, r: Value, nan: u32) -> Value {
        let order = self.temp();
        self.ops.push(Op::Float {
            op: FloatOp::Compare,
            bits,
            dst: vec![order],
            args: args.to_vec(),
        });
        self.select(
            Cond::Eq,
            Value::Reg(order),
            Value::Imm(3),
            Value::Imm(nan),
            r,
        )
    }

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

    pub(crate) fn raise(&mut self, flags: Value) {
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
}
