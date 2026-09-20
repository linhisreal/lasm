use lasm_ir::{BinOp, Diagnostic, Op, Reg, Terminator, Value};

use super::Emit;
use crate::lower::{Ctx, Lowered};
use crate::parser::Operand;

const SP: Reg = Reg(2);

fn saved(n: u16) -> Reg {
    Reg(if n < 2 { 8 + n } else { 16 + n })
}

/// Zcmp: a whole prologue or epilogue in one instruction, and moves between `a0`, `a1` and `s`.
pub(crate) fn stack(
    ctx: &Ctx,
    mnemonic: &str,
    ops: &[Operand],
) -> Result<Option<Lowered>, Diagnostic> {
    let mut e = Emit::new();
    let (a0, a1) = (Reg(10), Reg(11));
    match mnemonic {
        "cm.push" | "cm.pop" | "cm.popret" | "cm.popretz" => {}
        "cm.mvsa01" | "cm.mva01s" => {
            ctx.expect_count(ops, &[2])?;
            let (x, y) = (ctx.reg(ops, 0)?, ctx.reg(ops, 1)?);
            for (index, r) in [x, y].into_iter().enumerate() {
                if !(0..8).any(|n| saved(n) == r) {
                    return Err(ctx.error_at(index, "expected a register from s0 to s7"));
                }
            }
            if mnemonic == "cm.mvsa01" {
                if x == y {
                    return Err(ctx.error_at(1, "`cm.mvsa01` needs two different registers"));
                }
                e.set(x, Value::Reg(a0));
                e.set(y, Value::Reg(a1));
            } else {
                e.set(a0, Value::Reg(x));
                e.set(a1, Value::Reg(y));
            }
            return e.done().map(Some);
        }
        _ => return Ok(None),
    }
    ctx.expect_count(ops, &[2])?;
    let Operand::Saved(count) = ops[0] else {
        return Err(ctx.error_at(0, "expected a register list like `{ra, s0-s3}`"));
    };
    let count = u16::from(count);
    let push = mnemonic == "cm.push";
    let least = i64::from((4 * (count + 1)).next_multiple_of(16));
    let size = ctx.imm(ops, 1, -160, 160)? * if push { -1 } else { 1 };
    if size % 16 != 0 || !(least..=least + 48).contains(&size) {
        let sign = if push { "-" } else { "" };
        return Err(ctx.error_at(
            1,
            format!(
                "the stack adjustment must be a multiple of 16 from {sign}{least} to {sign}{}",
                least + 48
            ),
        ));
    }
    let top = if push { 0 } else { size as i32 };
    let list = (0..count).rev().map(saved).chain([Reg(1)]);
    for (index, r) in list.enumerate() {
        let offset = top - 4 * (index as i32 + 1);
        e.ops.push(if push {
            Op::Store {
                src: Value::Reg(r),
                base: SP,
                offset,
                size: 4,
            }
        } else {
            Op::Load {
                dst: r,
                base: SP,
                offset,
                size: 4,
                signed: false,
            }
        });
    }
    if mnemonic == "cm.popretz" {
        e.set(a0, Value::Imm(0));
    }
    e.ops.push(Op::Bin {
        op: if push { BinOp::Sub } else { BinOp::Add },
        dst: SP,
        a: Value::Reg(SP),
        b: Value::Imm(size as u32),
    });
    let ret = mnemonic
        .contains("ret")
        .then_some(Terminator::JumpIndirect {
            base: Reg(1),
            offset: 0,
            link: None,
        });
    Ok(Some((e.ops, ret)))
}
