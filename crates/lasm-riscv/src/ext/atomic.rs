use lasm_ir::{BinOp, Cond, Diagnostic, Op, Reg, Value};

use super::{Emit, RESERVATION};
use crate::lower::{Ctx, Lowered};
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
    let Some(name) = name.strip_suffix(".w") else {
        return Ok(None);
    };
    let mut e = Emit::new();
    let word = |e: &mut Emit, base: Reg| {
        let t = e.temp();
        e.ops.push(Op::Load {
            dst: t,
            base,
            offset: 0,
            size: 4,
            signed: false,
        });
        Value::Reg(t)
    };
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
        e.set(RESERVATION, Value::Reg(base));
        e.set(rd, old);
        return e.done().map(Some);
    }
    let op = match name {
        "sc" | "amoswap" => None,
        "amoadd" => Some(BinOp::Add),
        "amoxor" => Some(BinOp::Xor),
        "amoand" => Some(BinOp::And),
        "amoor" => Some(BinOp::Or),
        "amomin" | "amomax" | "amominu" | "amomaxu" => None,
        _ => return Ok(None),
    };
    ctx.expect_count(ops, &[3])?;
    let rd = ctx.reg(ops, 0)?;
    let src = ctx.value(ops, 1)?;
    let base = address(2)?;
    // A single hart's reservation holds until the next sc.w, so only the address can break it.
    if name == "sc" {
        let reserved = Value::Reg(RESERVATION);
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
        e.set(RESERVATION, Value::Imm(0));
        e.set(rd, failed);
        return e.done().map(Some);
    }
    let old = word(&mut e, base);
    let new = match (name, op) {
        (_, Some(op)) => e.bin(op, old, src),
        ("amoswap", _) => src,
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
            e.select(cond, old, src, then, otherwise)
        }
    };
    e.ops.push(Op::Store {
        src: new,
        base,
        offset: 0,
        size: 4,
    });
    e.set(rd, old);
    e.done().map(Some)
}
