use lasm_ir::{BinOp, Cond, Diagnostic, Op, Reg, Terminator, Value};

use super::Emit;
use crate::lower::{Ctx, Lowered};
use crate::parser::{Instruction, Item, ItemKind, Operand};

/// 1 between a computed jump and the `lpad` it has to land on. Like the runtime's `Guards`, it is
/// named only in programs that can turn the shadow stack or landing pads on.
pub(super) const LANDING: Reg = Reg(257);
/// How much memory the shadow stack takes, enough for 16,384 calls.
pub(crate) const SHADOW_STACK: u32 = 0x10000;

const PRCTL: i64 = 167;
const T2: Reg = Reg(7);

/// Whether a program can turn the guards on, which takes a `prctl`, or uses the shadow stack in a
/// way that traps while it is off.
pub(crate) fn uses_guards(items: &[Item]) -> bool {
    let any = |test: &dyn Fn(&str, &[Operand]) -> bool| {
        items.iter().any(|item| {
            matches!(&item.kind, ItemKind::Instr(Instruction { mnemonic, operands, .. }) if test(mnemonic, operands))
        })
    };
    let names_prctl = |ops: &[Operand]| matches!(ops.last(), Some(Operand::Imm(n)) if *n == PRCTL);
    let names_pointer = |op: &Operand| match op {
        Operand::Sym(name, 0) => name == "ssp",
        Operand::Imm(n) => *n == 0x11,
        _ => false,
    };
    any(&|m, ops| {
        m.starts_with("ssamoswap") || m.starts_with("csr") && ops.iter().take(2).any(names_pointer)
    }) || any(&|m, _| m == "ecall") && any(&|_, ops| names_prctl(ops))
}

pub(super) fn call(name: &'static str, dst: Vec<Reg>, args: Vec<Value>) -> Op {
    Op::Guard { name, dst, args }
}

/// What a computed jump does first: jumps through `ra`, `t0` and `t2` need no landing pad.
pub(crate) fn leave(term: Option<&Terminator>) -> Option<Op> {
    let Some(Terminator::JumpIndirect { base, .. }) = term else {
        return None;
    };
    (!matches!(base, Reg(1 | 5 | 7))).then(|| call("pads", vec![LANDING], vec![]))
}

/// What a block that starts with another instruction than `lpad` does first. The library has no
/// landing pads, so its functions let every jump in.
pub(crate) fn arrive(prelude: bool) -> Op {
    if prelude {
        return Op::Mov {
            dst: LANDING,
            src: Value::Imm(0),
        };
    }
    Op::Require {
        value: Value::Reg(LANDING),
        mask: 1,
        is: 0,
        message: "software check exception: a computed jump landed on no `lpad`".to_string(),
    }
}

pub(super) fn guards(
    ctx: &Ctx,
    mnemonic: &str,
    ops: &[Operand],
) -> Result<Option<Lowered>, Diagnostic> {
    let mut e = Emit::new();
    match mnemonic {
        "lpad" => {
            ctx.expect_count(ops, &[1])?;
            let label = ctx.imm(ops, 0, 0, 0xFFFFF)? as u32;
            if ctx.guards {
                if label != 0 {
                    let given = e.bin(BinOp::Srl, Value::Reg(T2), Value::Imm(12));
                    let other = e.temp();
                    e.ops.push(Op::Set {
                        cond: Cond::Ne,
                        dst: other,
                        a: given,
                        b: Value::Imm(label),
                    });
                    let bad = e.bin(BinOp::And, Value::Reg(other), Value::Reg(LANDING));
                    e.ops.push(Op::Require {
                        value: bad,
                        mask: 1,
                        is: 0,
                        message: format!(
                            "software check exception: `lpad {label:#x}` needs its number in t2"
                        ),
                    });
                }
                e.set(LANDING, Value::Imm(0));
            }
        }
        "c.sspush" | "c.sspopchk" | "sspush" | "sspopchk" => {
            ctx.expect_count(ops, &[1])?;
            let link = ctx.reg(ops, 0)?;
            if !matches!(link, Reg(1 | 5)) {
                return Err(ctx.error_at(0, "expected `ra` or `t0`"));
            }
            if ctx.guards {
                let name = if mnemonic.ends_with("push") {
                    "push"
                } else {
                    "pop"
                };
                e.ops.push(call(name, vec![], vec![Value::Reg(link)]));
            }
        }
        "ssrdp" if ctx.guards => {
            ctx.expect_count(ops, &[1])?;
            let pointer = e.temp();
            e.ops.push(call("pointer", vec![pointer], vec![]));
            e.set(ctx.reg(ops, 0)?, Value::Reg(pointer));
        }
        "ssamoswap.w" | "ssamoswap.w.aq" | "ssamoswap.w.rl" | "ssamoswap.w.aqrl" => {
            ctx.expect_count(ops, &[3])?;
            let (base, 0) = ctx.mem(ops, 2)? else {
                return Err(ctx.error_at(2, "an atomic takes its address with no offset"));
            };
            let old = e.temp();
            let args = vec![Value::Reg(base), ctx.value(ops, 1)?];
            e.ops.push(call("swap", vec![old], args));
            e.set(ctx.reg(ops, 0)?, Value::Reg(old));
        }
        _ => return Ok(None),
    }
    e.done().map(Some)
}
