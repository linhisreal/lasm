use lasm_ir::{BinOp, Cond, Diagnostic, Op, Reg, Value};

use super::{Emit, RESERVATION};
use crate::lower::{Ctx, Lowered, lower_instr};
use crate::parser::Operand;

pub(crate) fn atomic(
    ctx: &Ctx,
    mnemonic: &str,
    ops: &[Operand],
) -> Result<Option<Lowered>, Diagnostic> {
    let name = mnemonic
        .strip_suffix(".aqrl")
        .or_else(|| mnemonic.strip_suffix(".aq"))
        .or_else(|| mnemonic.strip_suffix(".rl"))
        .unwrap_or(mnemonic);
    let ordered = name != mnemonic;
    let Some((name, size)) = name.rsplit_once('.').and_then(|(name, size)| {
        let size = match size {
            "b" => 1,
            "h" => 2,
            "w" => 4,
            "d" if name == "amocas" => 8,
            _ => return None,
        };
        Some((name, size))
    }) else {
        return ordered_access(ctx, name, ordered, ops);
    };
    if size != 4 && !name.starts_with("amo") {
        return Ok(None);
    }
    let mut e = Emit::new();
    let word = |e: &mut Emit, base: Reg| e.load(base, 0, size.min(4));
    let address = |index: usize| -> Result<Reg, Diagnostic> {
        match ctx.mem(ops, index)? {
            (base, 0) => Ok(base),
            _ => Err(ctx.error_at(index, "an atomic takes its address with no offset")),
        }
    };
    if name == "lr" {
        ctx.expect_count(ops, &[2])?;
        let rd = ctx.reg(ops, 0)?;
        let base = address(1)?;
        let old = word(&mut e, base);
        reserve(ctx, &mut e, Value::Reg(base));
        e.set(rd, old);
        return e.done().map(Some);
    }
    let op = match name {
        "sc" | "amoswap" | "amocas" => None,
        "amoadd" => Some(BinOp::Add),
        "amoxor" => Some(BinOp::Xor),
        "amoand" => Some(BinOp::And),
        "amoor" => Some(BinOp::Or),
        "amomin" | "amomax" | "amominu" | "amomaxu" => None,
        _ => return Ok(None),
    };
    ctx.expect_count(ops, &[3])?;
    if name == "amocas" && size == 8 {
        return compare_pair(ctx, ops, address(2)?).map(Some);
    }
    let rd = ctx.reg(ops, 0)?;
    let src = ctx.value(ops, 1)?;
    let base = address(2)?;
    if name == "sc" {
        let reserved = match monitor(ctx, &mut e) {
            Some(cell) => e.load(cell, 0, 4),
            None => Value::Reg(RESERVATION),
        };
        let old = word(&mut e, base);
        let new = e.select(Cond::Eq, reserved, Value::Reg(base), src, old);
        let failed = e.select(
            Cond::Eq,
            reserved,
            Value::Reg(base),
            Value::Imm(0),
            Value::Imm(1),
        );
        e.ops.push(Op::Store {
            src: new,
            base,
            offset: 0,
            size: 4,
        });
        reserve(ctx, &mut e, Value::Imm(0));
        e.set(rd, failed);
        return e.done().map(Some);
    }
    let old = word(&mut e, base);
    let new = match (name, op) {
        (_, Some(op)) => e.bin(op, old, src),
        ("amoswap", _) => src,
        ("amocas", _) => {
            let expected = ctx.value(ops, 0)?;
            let expected = e.extend(expected, size, true);
            e.select(Cond::Eq, old, expected, src, old)
        }
        _ => {
            let cond = if name.ends_with('u') {
                Cond::Ltu
            } else {
                Cond::Lt
            };
            let (then, otherwise) = if name.starts_with("amomin") {
                (old, src)
            } else {
                (src, old)
            };
            let signed = !name.ends_with('u');
            let (a, b) = (e.extend(old, size, signed), e.extend(src, size, signed));
            e.select(cond, a, b, then, otherwise)
        }
    };
    e.ops.push(Op::Store {
        src: new,
        base,
        offset: 0,
        size,
    });
    e.set(rd, old);
    e.done().map(Some)
}

fn monitor(ctx: &Ctx, e: &mut Emit) -> Option<Reg> {
    let address = ctx.monitor?;
    let cell = e.temp();
    e.set(cell, Value::Imm(address));
    Some(cell)
}

fn reserve(ctx: &Ctx, e: &mut Emit, address: Value) {
    // One thread's reservation holds until its next sc.w. With more of them it is in memory, where
    // the runtime clears it when another one gets a turn.
    match monitor(ctx, e) {
        Some(base) => e.ops.push(Op::Store {
            src: address,
            base,
            offset: 0,
            size: 4,
        }),
        None => e.set(RESERVATION, address),
    }
}

fn ordered_access(
    ctx: &Ctx,
    name: &str,
    ordered: bool,
    ops: &[Operand],
) -> Result<Option<Lowered>, Diagnostic> {
    // Zalasr: `lw.aq` and `sw.rl` are the plain accesses on one hart.
    if ordered && matches!(name, "lb" | "lh" | "lw" | "sb" | "sh" | "sw") {
        ctx.expect_count(ops, &[2])?;
        return match ctx.mem(ops, 1)? {
            (_, 0) => lower_instr(ctx, name, ops).map(Some),
            _ => Err(ctx.error_at(1, "an atomic takes its address with no offset")),
        };
    }
    Ok(None)
}

fn compare_pair(ctx: &Ctx, ops: &[Operand], base: Reg) -> Result<Lowered, Diagnostic> {
    // Each value is in an even register and the next; the pair at x0 is zero.
    let pair = |index: usize| match ctx.reg(ops, index)? {
        Reg(r) if r % 2 == 0 => Ok(r),
        _ => Err(ctx.error_at(index, "expected an even register, the first of a pair")),
    };
    let (rd, src) = (pair(0)?, pair(1)?);
    let words = |r: u16| match r {
        0 => [Value::Imm(0); 2],
        r => [Value::Reg(Reg(r)), Value::Reg(Reg(r + 1))],
    };
    let mut e = Emit::new();
    let old = [e.load(base, 0, 4), e.load(base, 4, 4)];
    let (expected, new) = (words(rd), words(src));
    let low = e.bin(BinOp::Xor, old[0], expected[0]);
    let high = e.bin(BinOp::Xor, old[1], expected[1]);
    let differ = e.bin(BinOp::Or, low, high);
    for i in 0..2 {
        let src = e.select(Cond::Eq, differ, Value::Imm(0), new[i], old[i]);
        e.ops.push(Op::Store {
            src,
            base,
            offset: 4 * i as i32,
            size: 4,
        });
    }
    if rd != 0 {
        e.set(Reg(rd), old[0]);
        e.set(Reg(rd + 1), old[1]);
    }
    e.done()
}

impl Emit {
    fn load(&mut self, base: Reg, offset: i32, size: u8) -> Value {
        let dst = self.temp();
        self.ops.push(Op::Load {
            dst,
            base,
            offset,
            size,
            signed: size < 4,
        });
        Value::Reg(dst)
    }

    fn extend(&mut self, x: Value, size: u8, signed: bool) -> Value {
        if size == 4 {
            return x;
        }
        let by = Value::Imm(32 - 8 * u32::from(size));
        let up = self.bin(BinOp::Sll, x, by);
        self.bin(if signed { BinOp::Sra } else { BinOp::Srl }, up, by)
    }
}
