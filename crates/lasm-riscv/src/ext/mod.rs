mod atomic;
mod bitmanip;
mod compressed;
mod csr;

use lasm_ir::{BinOp, Cond, Diagnostic, Op, Reg, Value, WideOp};

use crate::lower::{Ctx, Lowered};
use crate::parser::Operand;
use atomic::atomic;
use bitmanip::bitmanip;
pub use compressed::expand_compressed;
pub use csr::count;
use csr::csr;
pub use csr::reads_count;

pub const RESERVATION: Reg = Reg(99);
pub const INSTRET: (Reg, Reg) = (Reg(100), Reg(101));
pub const FIRST_TEMP: u16 = 102;

pub struct Emit {
    pub ops: Vec<Op>,
    next: u16,
}

// How many instructions the assembler makes of this one, before the linker relaxes any.
pub fn hardware_size(ctx: &Ctx, mnemonic: &str, ops: &[Operand]) -> u32 {
    match mnemonic {
        "la" | "lla" | "call" | "tail" | "jump" => 2,
        "li" => match ctx.imm(ops, 1, i32::MIN as i64, u32::MAX as i64) {
            Ok(v) if (-2048..2048).contains(&(v as i32)) || v & 0xFFF == 0 => 1,
            _ => 2,
        },
        "lb" | "lh" | "lw" | "lbu" | "lhu" | "sb" | "sh" | "sw" | "flw" | "fsw" | "fld" | "fsd" => {
            match ops.get(1) {
                Some(Operand::Sym(..)) => 2,
                _ => 1,
            }
        }
        _ => 1,
    }
}

pub fn lower(ctx: &Ctx, mnemonic: &str, ops: &[Operand]) -> Result<Option<Lowered>, Diagnostic> {
    match mnemonic {
        "fence" | "fence.i" | "fence.tso" | "pause" | "wfi" => {
            ctx.expect_count(ops, &[0, 2])?;
            return Ok(Some((Vec::new(), None)));
        }
        ".divu64" | ".divs64" => {
            ctx.expect_count(ops, &[0])?;
            let mut e = Emit::new();
            let (a0, a1, a2, a3) = (Reg(10), Reg(11), Reg(12), Reg(13));
            let (op, high) = if mnemonic == ".divs64" {
                let sign = e.bin(BinOp::Sra, Value::Reg(a1), Value::Imm(31));
                (WideOp::DivS, sign)
            } else {
                (WideOp::DivU, Value::Imm(0))
            };
            e.ops.push(Op::Wide {
                op,
                dst: vec![a0, a1, a2, a3],
                args: vec![
                    Value::Reg(a0),
                    Value::Reg(a1),
                    high,
                    high,
                    Value::Reg(a2),
                    Value::Reg(a3),
                    Value::Imm(64),
                ],
            });
            return e.done().map(Some);
        }
        "ebreak" | "unimp" => {
            ctx.expect_count(ops, &[0])?;
            let message = if mnemonic == "ebreak" {
                "ebreak".to_string()
            } else {
                "illegal instruction `unimp`".to_string()
            };
            return Ok(Some((vec![Op::Trap(message)], None)));
        }
        _ => {}
    }
    if let Some(lowered) = bitmanip(ctx, mnemonic, ops)? {
        return Ok(Some(lowered));
    }
    if let Some(lowered) = atomic(ctx, mnemonic, ops)? {
        return Ok(Some(lowered));
    }
    if let Some(lowered) = crate::float::lower(ctx, mnemonic, ops)? {
        return Ok(Some(lowered));
    }
    csr(ctx, mnemonic, ops)
}

impl Emit {
    pub fn new() -> Self {
        Emit {
            ops: Vec::new(),
            next: FIRST_TEMP,
        }
    }

    pub fn temp(&mut self) -> Reg {
        let r = Reg(self.next);
        self.next += 1;
        r
    }

    pub fn bin(&mut self, op: BinOp, a: Value, b: Value) -> Value {
        let dst = self.temp();
        self.ops.push(Op::Bin { op, dst, a, b });
        Value::Reg(dst)
    }

    pub fn select(
        &mut self,
        cond: Cond,
        a: Value,
        b: Value,
        then: Value,
        otherwise: Value,
    ) -> Value {
        let dst = self.temp();
        self.ops.push(Op::Select {
            dst,
            cond,
            a,
            b,
            then,
            otherwise,
        });
        Value::Reg(dst)
    }

    pub fn set(&mut self, dst: Reg, src: Value) {
        if dst != Reg(0) {
            self.ops.push(Op::Mov { dst, src });
        }
    }

    pub fn done(self) -> Result<Lowered, Diagnostic> {
        Ok((self.ops, None))
    }
}
