use lasm_ir::{BinOp, Cond, Diagnostic, Op, Reg, Terminator, Value};

use super::{Ctx, END_OF_TEXT, Lowered, bin, imm_value, mov};
use crate::ext::{FIRST_TEMP, JVT};
use crate::parser::Operand;

fn r_type(mnemonic: &str) -> Option<BinOp> {
    Some(match mnemonic {
        "add" => BinOp::Add,
        "sub" => BinOp::Sub,
        "sll" => BinOp::Sll,
        "slt" => BinOp::Slt,
        "sltu" => BinOp::Sltu,
        "xor" => BinOp::Xor,
        "srl" => BinOp::Srl,
        "sra" => BinOp::Sra,
        "or" => BinOp::Or,
        "and" => BinOp::And,
        "mul" => BinOp::Mul,
        "mulh" => BinOp::Mulh,
        "mulhsu" => BinOp::Mulhsu,
        "mulhu" => BinOp::Mulhu,
        "div" => BinOp::Div,
        "divu" => BinOp::Divu,
        "rem" => BinOp::Rem,
        "remu" => BinOp::Remu,
        _ => return None,
    })
}

fn i_type(mnemonic: &str) -> Option<(BinOp, i64, i64)> {
    Some(match mnemonic {
        "addi" => (BinOp::Add, -2048, 2047),
        "slti" => (BinOp::Slt, -2048, 2047),
        "sltiu" => (BinOp::Sltu, -2048, 2047),
        "xori" => (BinOp::Xor, -2048, 2047),
        "ori" => (BinOp::Or, -2048, 2047),
        "andi" => (BinOp::And, -2048, 2047),
        "slli" => (BinOp::Sll, 0, 31),
        "srli" => (BinOp::Srl, 0, 31),
        "srai" => (BinOp::Sra, 0, 31),
        _ => return None,
    })
}

// `zero` compares against x0, `Some(true)` putting it first: `blez a0` is `bge x0, a0`.
fn branch_kind(mnemonic: &str) -> Option<(Cond, bool, Option<bool>)> {
    Some(match mnemonic {
        "beq" => (Cond::Eq, false, None),
        "bne" => (Cond::Ne, false, None),
        "blt" => (Cond::Lt, false, None),
        "bge" => (Cond::Ge, false, None),
        "bltu" => (Cond::Ltu, false, None),
        "bgeu" => (Cond::Geu, false, None),
        "bgt" => (Cond::Lt, true, None),
        "ble" => (Cond::Ge, true, None),
        "bgtu" => (Cond::Ltu, true, None),
        "bleu" => (Cond::Geu, true, None),
        "beqz" => (Cond::Eq, false, Some(false)),
        "bnez" => (Cond::Ne, false, Some(false)),
        "bltz" => (Cond::Lt, false, Some(false)),
        "bgez" => (Cond::Ge, false, Some(false)),
        "blez" => (Cond::Ge, false, Some(true)),
        "bgtz" => (Cond::Lt, false, Some(true)),
        _ => return None,
    })
}

fn load_kind(mnemonic: &str) -> Option<(u8, bool)> {
    Some(match mnemonic {
        "lb" => (1, true),
        "lh" => (2, true),
        "lw" => (4, false),
        "lbu" => (1, false),
        "lhu" => (2, false),
        _ => return None,
    })
}

fn store_size(mnemonic: &str) -> Option<u8> {
    Some(match mnemonic {
        "sb" => 1,
        "sh" => 2,
        "sw" => 4,
        _ => return None,
    })
}

/// What an instruction that goes on to the next one is lowered to.
fn straight(ops: Vec<Op>) -> Result<Lowered, Diagnostic> {
    Ok((ops, None))
}

pub(crate) fn lower_instr(
    ctx: &Ctx,
    mnemonic: &str,
    ops: &[Operand],
) -> Result<Lowered, Diagnostic> {
    let next = ctx.next;

    if let Some(op) = r_type(mnemonic) {
        ctx.expect_count(ops, &[3])?;
        return straight(bin(
            op,
            ctx.reg(ops, 0)?,
            ctx.value(ops, 1)?,
            ctx.value(ops, 2)?,
        ));
    }
    if let Some((op, min, max)) = i_type(mnemonic) {
        ctx.expect_count(ops, &[3])?;
        let imm = imm_value(ctx.imm(ops, 2, min, max)?);
        return straight(bin(op, ctx.reg(ops, 0)?, ctx.value(ops, 1)?, imm));
    }
    if let Some((size, signed)) = load_kind(mnemonic) {
        return load(ctx, ops, size, signed);
    }
    if let Some(size) = store_size(mnemonic) {
        return store(ctx, ops, size);
    }
    if let Some(kind) = branch_kind(mnemonic) {
        return branch(ctx, ops, kind);
    }

    let link = |rd: Reg| mov(rd, Value::Imm(next));
    match mnemonic {
        "nop" => {
            ctx.expect_count(ops, &[0])?;
            straight(vec![])
        }
        "ecall" => {
            ctx.expect_count(ops, &[0])?;
            straight(vec![Op::Syscall {
                reads: [10, 11, 12, 13, 14, 15, 17].map(Reg).to_vec(),
                writes: vec![Reg(10)],
            }])
        }
        "lui" => {
            ctx.expect_count(ops, &[2])?;
            let imm = ctx.imm(ops, 1, 0, 0xF_FFFF)?;
            straight(mov(ctx.reg(ops, 0)?, imm_value(imm << 12)))
        }
        "auipc" => {
            ctx.expect_count(ops, &[2])?;
            let imm = ctx.imm(ops, 1, 0, 0xF_FFFF)?;
            let addr = ctx.pc.wrapping_add((imm as u32) << 12);
            straight(mov(ctx.reg(ops, 0)?, Value::Imm(addr)))
        }
        "li" => {
            ctx.expect_count(ops, &[2])?;
            let imm = ctx.imm(ops, 1, i32::MIN as i64, u32::MAX as i64)?;
            straight(mov(ctx.reg(ops, 0)?, imm_value(imm)))
        }
        "la" | "lla" | "lga" | "la.tls.ie" | "la.tls.gd" => {
            ctx.expect_count(ops, &[2])?;
            straight(mov(ctx.reg(ops, 0)?, Value::Imm(ctx.target(ops, 1)?)))
        }
        "mv" => {
            ctx.expect_count(ops, &[2])?;
            straight(mov(ctx.reg(ops, 0)?, ctx.value(ops, 1)?))
        }
        "not" => {
            ctx.expect_count(ops, &[2])?;
            straight(bin(
                BinOp::Xor,
                ctx.reg(ops, 0)?,
                ctx.value(ops, 1)?,
                Value::Imm(u32::MAX),
            ))
        }
        "neg" => {
            ctx.expect_count(ops, &[2])?;
            straight(bin(
                BinOp::Sub,
                ctx.reg(ops, 0)?,
                Value::Imm(0),
                ctx.value(ops, 1)?,
            ))
        }
        "seqz" => {
            ctx.expect_count(ops, &[2])?;
            straight(bin(
                BinOp::Sltu,
                ctx.reg(ops, 0)?,
                ctx.value(ops, 1)?,
                Value::Imm(1),
            ))
        }
        "snez" => {
            ctx.expect_count(ops, &[2])?;
            straight(bin(
                BinOp::Sltu,
                ctx.reg(ops, 0)?,
                Value::Imm(0),
                ctx.value(ops, 1)?,
            ))
        }
        END_OF_TEXT => Ok((Vec::new(), Some(Terminator::EndOfText))),
        "j" | "tail" | "jump" => {
            ctx.expect_count(ops, &[if mnemonic == "jump" { 2 } else { 1 }])?;
            Ok((vec![], Some(Terminator::Jump(ctx.target(ops, 0)?))))
        }
        "call" => {
            ctx.expect_count(ops, &[1])?;
            Ok((link(Reg(1)), Some(Terminator::Jump(ctx.target(ops, 0)?))))
        }
        "jal" => {
            ctx.expect_count(ops, &[1, 2])?;
            let (rd, target) = match ops.len() {
                1 => (Reg(1), ctx.target(ops, 0)?),
                _ => (ctx.reg(ops, 0)?, ctx.target(ops, 1)?),
            };
            Ok((link(rd), Some(Terminator::Jump(target))))
        }
        "cm.jt" | "cm.jalt" => table_jump(ctx, mnemonic, ops),
        "jr" | "ret" | "jalr" => jump_to_register(ctx, mnemonic, ops),
        _ => crate::ext::lower(ctx, mnemonic, ops)?
            .ok_or_else(|| ctx.error_at_item(format!("unknown instruction `{mnemonic}`"))),
    }
}

fn load(ctx: &Ctx, ops: &[Operand], size: u8, signed: bool) -> Result<Lowered, Diagnostic> {
    ctx.expect_count(ops, &[2])?;
    let dst = ctx.reg(ops, 0)?;
    if let Operand::Sym(..) = ops[1] {
        let addr = Value::Imm(ctx.target(ops, 1)?);
        if dst == Reg(0) {
            return straight(vec![]);
        }
        return straight(vec![
            Op::Mov { dst, src: addr },
            Op::Load {
                dst,
                base: dst,
                offset: 0,
                size,
                signed,
            },
        ]);
    }
    let (base, offset) = ctx.mem(ops, 1)?;
    if dst == Reg(0) {
        return straight(vec![]);
    }
    straight(vec![Op::Load {
        dst,
        base,
        offset,
        size,
        signed,
    }])
}

fn store(ctx: &Ctx, ops: &[Operand], size: u8) -> Result<Lowered, Diagnostic> {
    if let [_, Operand::Sym(..), _] = ops {
        let scratch = ctx.reg(ops, 2)?;
        return straight(vec![
            Op::Mov {
                dst: scratch,
                src: Value::Imm(ctx.target(ops, 1)?),
            },
            Op::Store {
                src: ctx.value(ops, 0)?,
                base: scratch,
                offset: 0,
                size,
            },
        ]);
    }
    ctx.expect_count(ops, &[2])?;
    let (base, offset) = ctx.mem(ops, 1)?;
    straight(vec![Op::Store {
        src: ctx.value(ops, 0)?,
        base,
        offset,
        size,
    }])
}

fn branch(
    ctx: &Ctx,
    ops: &[Operand],
    kind: (Cond, bool, Option<bool>),
) -> Result<Lowered, Diagnostic> {
    let next = ctx.next;

    let (cond, swap, zero) = kind;
    let (a, b, target) = match zero {
        None => {
            ctx.expect_count(ops, &[3])?;
            (ctx.value(ops, 0)?, ctx.value(ops, 1)?, ctx.target(ops, 2)?)
        }
        Some(zero_first) => {
            ctx.expect_count(ops, &[2])?;
            let reg = ctx.value(ops, 0)?;
            let zero = Value::Imm(0);
            let (a, b) = if zero_first { (zero, reg) } else { (reg, zero) };
            (a, b, ctx.target(ops, 1)?)
        }
    };
    let (a, b) = if swap { (b, a) } else { (a, b) };
    Ok((
        vec![],
        Some(Terminator::Branch {
            cond,
            a,
            b,
            target,
            fallthrough: next,
        }),
    ))
}

fn table_jump(ctx: &Ctx, mnemonic: &str, ops: &[Operand]) -> Result<Lowered, Diagnostic> {
    let next = ctx.next;

    ctx.expect_count(ops, &[1])?;
    let call = mnemonic == "cm.jalt";
    let (lo, hi) = if call { (32, 255) } else { (0, 31) };
    let target = Reg(FIRST_TEMP);
    let load = Op::Load {
        dst: target,
        base: JVT,
        offset: 4 * ctx.imm(ops, 0, lo, hi)? as i32,
        size: 4,
        signed: false,
    };
    let jump = Terminator::JumpIndirect {
        base: target,
        offset: 0,
        link: call.then_some((Reg(1), next)),
    };
    Ok((vec![load], Some(jump)))
}

fn jump_to_register(ctx: &Ctx, mnemonic: &str, ops: &[Operand]) -> Result<Lowered, Diagnostic> {
    let next = ctx.next;

    let (rd, base, offset) = match (mnemonic, ops.len()) {
        ("ret", _) => {
            ctx.expect_count(ops, &[0])?;
            (Reg(0), Reg(1), 0)
        }
        ("jr", _) => {
            ctx.expect_count(ops, &[1])?;
            (Reg(0), ctx.reg(ops, 0)?, 0)
        }
        (_, 1) => (Reg(1), ctx.reg(ops, 0)?, 0),
        (_, 2) => {
            let (base, offset) = ctx.mem(ops, 1)?;
            (ctx.reg(ops, 0)?, base, offset)
        }
        (_, 3) => (
            ctx.reg(ops, 0)?,
            ctx.reg(ops, 1)?,
            ctx.imm(ops, 2, -2048, 2047)? as i32,
        ),
        _ => {
            ctx.expect_count(ops, &[1, 2, 3])?;
            unreachable!()
        }
    };
    let link = (rd != Reg(0)).then_some((rd, next));
    Ok((
        vec![],
        Some(Terminator::JumpIndirect { base, offset, link }),
    ))
}
