mod atomic;
mod bitmanip;
mod compressed;
mod crypto;
mod csr;
mod stack;

use lasm_ir::{BinOp, Cond, Diagnostic, Op, Reg, Value, WideOp};

use crate::lower::{Ctx, Lowered};
use crate::parser::Operand;
use atomic::atomic;
use bitmanip::bitmanip;
pub use compressed::expand_compressed;
use crypto::crypto;
pub use csr::count;
use csr::csr;
pub use csr::reads_count;
use stack::stack;

pub const RESERVATION: Reg = Reg(99);
pub const INSTRET: (Reg, Reg) = (Reg(100), Reg(101));
pub const FIRST_TEMP: u16 = 102;
/// The base of Zcmt's jump table, named only in programs that use it.
pub const JVT: Reg = Reg(256);
// What `cbo.zero` clears, as qemu and most cores have it.
const CACHE_LINE: u32 = 64;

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
        "fence" | "fence.i" | "fence.tso" | "pause" | "wfi" | "wrs.nto" | "wrs.sto" => {
            ctx.expect_count(ops, &[0, 2])?;
            return Ok(Some((Vec::new(), None)));
        }
        "lpad" => {
            ctx.expect_count(ops, &[1])?;
            ctx.imm(ops, 0, 0, 0xFFFFF)?;
            return Ok(Some((Vec::new(), None)));
        }
        "ntl.p1" | "ntl.pall" | "ntl.s1" | "ntl.all" | "c.ntl.p1" | "c.ntl.pall" | "c.ntl.s1"
        | "c.ntl.all" => {
            ctx.expect_count(ops, &[0])?;
            return Ok(Some((Vec::new(), None)));
        }
        "prefetch.i" | "prefetch.r" | "prefetch.w" | "cbo.clean" | "cbo.flush" | "cbo.inval" => {
            ctx.expect_count(ops, &[1])?;
            ctx.mem(ops, 0)?;
            return Ok(Some((Vec::new(), None)));
        }
        "cbo.zero" => {
            ctx.expect_count(ops, &[1])?;
            let mut e = Emit::new();
            let line = e.temp();
            e.ops.push(Op::Bin {
                op: BinOp::And,
                dst: line,
                a: Value::Reg(ctx.mem(ops, 0)?.0),
                b: Value::Imm(!(CACHE_LINE - 1)),
            });
            for offset in (0..CACHE_LINE as i32).step_by(4) {
                e.ops.push(Op::Store {
                    src: Value::Imm(0),
                    base: line,
                    offset,
                    size: 4,
                });
            }
            return e.done().map(Some);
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
        "c.sspush" | "c.sspopchk" | "sspush" | "sspopchk" => {
            ctx.expect_count(ops, &[1])?;
            if !matches!(ctx.reg(ops, 0)?, Reg(1 | 5)) {
                return Err(ctx.error_at(0, "expected `ra` or `t0`"));
            }
            return Ok(Some((Vec::new(), None)));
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
    if let Some(count) = may_be_operation(mnemonic) {
        ctx.expect_count(ops, &[count])?;
        for at in 1..count {
            ctx.reg(ops, at)?;
        }
        let mut e = Emit::new();
        if count > 0 {
            e.set(ctx.reg(ops, 0)?, Value::Imm(0));
        }
        return e.done().map(Some);
    }
    if mnemonic.starts_with('v') {
        return crate::vector::lower(ctx, mnemonic, ops);
    }
    if let Some(lowered) = bitmanip(ctx, mnemonic, ops)? {
        return Ok(Some(lowered));
    }
    if let Some(lowered) = crypto(ctx, mnemonic, ops)? {
        return Ok(Some(lowered));
    }
    if let Some(lowered) = stack(ctx, mnemonic, ops)? {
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

// Zimop: an instruction that gives 0 until an extension gives it a meaning. `ssrdp` is one, and
// Linux leaves the shadow stack off.
fn may_be_operation(mnemonic: &str) -> Option<usize> {
    let below = |n: &str, limit: u32| {
        n.parse()
            .is_ok_and(|v: u32| v < limit && n == v.to_string())
    };
    if let Some(n) = mnemonic.strip_prefix("mop.rr.") {
        below(n, 8).then_some(3)
    } else if let Some(n) = mnemonic.strip_prefix("mop.r.") {
        below(n, 32).then_some(2)
    } else if let Some(n) = mnemonic.strip_prefix("c.mop.") {
        (below(n, 16) && n.ends_with(['1', '3', '5', '7', '9'])).then_some(0)
    } else {
        (mnemonic == "ssrdp").then_some(1)
    }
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
