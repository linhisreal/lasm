use lasm_ir::{BinOp, Cond, Diagnostic, Op, Reg, Value};

use super::{Emit, FIRST_TEMP, INSTRET, JVT};
use crate::lower::{Ctx, Lowered};
use crate::parser::{Instruction, Item, ItemKind, Operand};

fn csr_number(ctx: &Ctx, ops: &[Operand], index: usize) -> Result<u32, Diagnostic> {
    let number = match &ops[index] {
        Operand::Imm(n) if (0..0x1000).contains(n) => *n as u32,
        Operand::Sym(name, 0) => match name.as_str() {
            "fflags" => 1,
            "frm" => 2,
            "fcsr" => 3,
            "ssp" => 0x11,
            "jvt" => 0x17,
            "cycle" => 0xC00,
            "time" => 0xC01,
            "instret" => 0xC02,
            "cycleh" => 0xC80,
            "timeh" => 0xC81,
            "instreth" => 0xC82,
            _ => crate::vector::csr_number(name)
                .ok_or_else(|| ctx.error_at(index, format!("unknown CSR `{name}`")))?,
        },
        _ => return Err(ctx.error_at(index, "expected a CSR")),
    };
    Ok(number)
}

#[derive(Clone, Copy, PartialEq)]
enum CsrOp {
    Write,
    Set,
    Clear,
}

fn csr_parts(
    ctx: &Ctx,
    mnemonic: &str,
    ops: &[Operand],
) -> Result<Option<(Reg, u32, CsrOp, Value)>, Diagnostic> {
    let counter = |name: &str| -> Option<u32> {
        Some(match name {
            "rdcycle" => 0xC00,
            "rdtime" => 0xC01,
            "rdinstret" => 0xC02,
            "rdcycleh" => 0xC80,
            "rdtimeh" => 0xC81,
            "rdinstreth" => 0xC82,
            _ => return None,
        })
    };
    let op_of = |c: char| match c {
        'w' => CsrOp::Write,
        's' => CsrOp::Set,
        _ => CsrOp::Clear,
    };
    let source = |ctx: &Ctx, ops: &[Operand], index: usize, imm: bool| {
        if imm {
            Ok(Value::Imm(ctx.imm(ops, index, 0, 31)? as u32))
        } else {
            ctx.value(ops, index)
        }
    };
    if let Some(csr) = counter(mnemonic) {
        ctx.expect_count(ops, &[1])?;
        return Ok(Some((ctx.reg(ops, 0)?, csr, CsrOp::Set, Value::Imm(0))));
    }
    let float = match mnemonic {
        "frflags" | "fsflags" | "fsflagsi" => Some(1),
        "frrm" | "fsrm" | "fsrmi" => Some(2),
        "frcsr" | "fscsr" => Some(3),
        _ => None,
    };
    if let Some(csr) = float {
        if mnemonic.starts_with("fr") {
            ctx.expect_count(ops, &[1])?;
            return Ok(Some((ctx.reg(ops, 0)?, csr, CsrOp::Set, Value::Imm(0))));
        }
        ctx.expect_count(ops, &[1, 2])?;
        let (rd, at) = if ops.len() == 2 {
            (ctx.reg(ops, 0)?, 1)
        } else {
            (Reg(0), 0)
        };
        let src = source(ctx, ops, at, mnemonic.ends_with('i'))?;
        return Ok(Some((rd, csr, CsrOp::Write, src)));
    }
    let Some(rest) = mnemonic.strip_prefix("csr") else {
        return Ok(None);
    };
    Ok(Some(match rest {
        "r" => {
            ctx.expect_count(ops, &[2])?;
            (
                ctx.reg(ops, 0)?,
                csr_number(ctx, ops, 1)?,
                CsrOp::Set,
                Value::Imm(0),
            )
        }
        "w" | "s" | "c" | "wi" | "si" | "ci" => {
            ctx.expect_count(ops, &[2])?;
            let op = op_of(rest.chars().next().unwrap_or('w'));
            let src = source(ctx, ops, 1, rest.ends_with('i'))?;
            (Reg(0), csr_number(ctx, ops, 0)?, op, src)
        }
        "rw" | "rs" | "rc" | "rwi" | "rsi" | "rci" => {
            ctx.expect_count(ops, &[3])?;
            let op = op_of(rest.chars().nth(1).unwrap_or('w'));
            let src = source(ctx, ops, 2, rest.ends_with('i'))?;
            (ctx.reg(ops, 0)?, csr_number(ctx, ops, 1)?, op, src)
        }
        _ => return Ok(None),
    }))
}

// A program that reads cycle or instret counts the instructions it runs; others skip it.
pub(crate) fn reads_count(item: &Item) -> bool {
    let ItemKind::Instr(Instruction {
        mnemonic, operands, ..
    }) = &item.kind
    else {
        return false;
    };
    if matches!(
        mnemonic.as_str(),
        "rdcycle" | "rdcycleh" | "rdinstret" | "rdinstreth"
    ) {
        return true;
    }
    let at = usize::from(mnemonic.starts_with("csrr"));
    mnemonic.starts_with("csr")
        && match operands.get(at) {
            Some(Operand::Sym(name, 0)) => {
                matches!(name.as_str(), "cycle" | "cycleh" | "instret" | "instreth")
            }
            Some(Operand::Imm(n)) => matches!(n, 0xC00 | 0xC02 | 0xC80 | 0xC82),
            _ => false,
        }
}

pub(crate) fn count(n: u32) -> Vec<Op> {
    let (lo, hi) = INSTRET;
    let carry = Reg(FIRST_TEMP);
    vec![
        Op::Bin {
            op: BinOp::Add,
            dst: lo,
            a: Value::Reg(lo),
            b: Value::Imm(n),
        },
        Op::Select {
            dst: carry,
            cond: Cond::Ltu,
            a: Value::Reg(lo),
            b: Value::Imm(n),
            then: Value::Imm(1),
            otherwise: Value::Imm(0),
        },
        Op::Bin {
            op: BinOp::Add,
            dst: hi,
            a: Value::Reg(hi),
            b: Value::Reg(carry),
        },
    ]
}

fn changed(e: &mut Emit, op: CsrOp, old: Value, src: Value) -> Value {
    match op {
        CsrOp::Write => src,
        CsrOp::Set => e.bin(BinOp::Or, old, src),
        CsrOp::Clear => {
            let keep = e.bin(BinOp::Xor, src, Value::Imm(u32::MAX));
            e.bin(BinOp::And, old, keep)
        }
    }
}

pub(crate) fn csr(
    ctx: &Ctx,
    mnemonic: &str,
    ops: &[Operand],
) -> Result<Option<Lowered>, Diagnostic> {
    let Some((rd, number, op, src)) = csr_parts(ctx, mnemonic, ops)? else {
        return Ok(None);
    };
    let mut e = Emit::new();
    let writes = op == CsrOp::Write || src != Value::Imm(0);
    match number {
        0xC00..=0xC02 | 0xC80..=0xC82 => {
            if writes {
                return Err(ctx.error_at_item(format!("CSR {number:#x} is read-only")));
            }
            if rd != Reg(0) {
                let (lo, hi) = if number & 0xF == 1 {
                    let (lo, hi) = (e.temp(), e.temp());
                    e.ops.push(Op::Clock { dst: vec![lo, hi] });
                    (lo, hi)
                } else {
                    INSTRET
                };
                let word = if number >= 0xC80 { hi } else { lo };
                e.set(rd, Value::Reg(word));
            }
        }
        1..=3 => {
            let old = crate::float::read_csr(&mut e, number);
            if writes {
                let new = changed(&mut e, op, old, src);
                crate::float::write_csr(&mut e, number, new);
            }
            e.set(rd, old);
        }
        0x11 => {
            let old = e.temp();
            e.ops.push(super::guards::call("get", vec![old], vec![]));
            if writes {
                let new = changed(&mut e, op, Value::Reg(old), src);
                e.ops.push(super::guards::call("set", vec![], vec![new]));
            }
            e.set(rd, Value::Reg(old));
        }
        0x17 => {
            let old = e.temp();
            e.set(old, Value::Reg(JVT));
            if writes {
                let new = changed(&mut e, op, Value::Reg(old), src);
                let table = e.bin(BinOp::And, new, Value::Imm(!63));
                e.set(JVT, table);
            }
            e.set(rd, Value::Reg(old));
        }
        8..=10 | 15 | 0xC20..=0xC22 => {
            if writes && number > 15 {
                return Err(ctx.error_at_item(format!("CSR {number:#x} is read-only")));
            }
            let old = e.temp();
            let csr = Value::Imm(number);
            crate::vector::call(&mut e, "read", vec![old], vec![csr]);
            if writes {
                let new = changed(&mut e, op, Value::Reg(old), src);
                crate::vector::call(&mut e, "write", vec![], vec![csr, new]);
            }
            e.set(rd, Value::Reg(old));
        }
        _ => return Err(ctx.error_at_item(format!("CSR {number:#x} is not supported"))),
    }
    e.done().map(Some)
}
