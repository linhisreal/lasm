use lasm_ir::{BinOp, Cond, Diagnostic, Op, Reg, Value, WideOp};

use crate::lower::{Ctx, Lowered};
use crate::parser::{Instruction, Item, ItemKind, Operand};

/// The first slot instructions use for intermediate values; each instruction starts over.
pub const RESERVATION: Reg = Reg(99);
pub const INSTRET: (Reg, Reg) = (Reg(100), Reg(101));
pub const FIRST_TEMP: u8 = 102;

pub struct Emit {
    pub ops: Vec<Op>,
    next: u8,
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

    fn count_bits(&mut self, w: Value) -> Value {
        let half = self.bin(BinOp::Srl, w, Value::Imm(1));
        let half = self.bin(BinOp::And, half, Value::Imm(0x5555_5555));
        let pairs = self.bin(BinOp::Sub, w, half);
        let low = self.bin(BinOp::And, pairs, Value::Imm(0x3333_3333));
        let high = self.bin(BinOp::Srl, pairs, Value::Imm(2));
        let high = self.bin(BinOp::And, high, Value::Imm(0x3333_3333));
        let nibbles = self.bin(BinOp::Add, low, high);
        let shifted = self.bin(BinOp::Srl, nibbles, Value::Imm(4));
        let bytes = self.bin(BinOp::Add, nibbles, shifted);
        let mut x = self.bin(BinOp::And, bytes, Value::Imm(0x0F0F_0F0F));
        for shift in [8, 16] {
            let y = self.bin(BinOp::Srl, x, Value::Imm(shift));
            x = self.bin(BinOp::Add, x, y);
        }
        self.bin(BinOp::And, x, Value::Imm(0x3F))
    }

    fn rotate(&mut self, left: bool, x: Value, n: Value) -> Value {
        let (first, second) = if left {
            (BinOp::Sll, BinOp::Srl)
        } else {
            (BinOp::Srl, BinOp::Sll)
        };
        let a = self.bin(first, x, n);
        let back = match n {
            Value::Imm(n) => Value::Imm(n.wrapping_neg() & 31),
            _ => self.bin(BinOp::Sub, Value::Imm(0), n),
        };
        let b = self.bin(second, x, back);
        self.bin(BinOp::Or, a, b)
    }
}

const COMPRESSED_TWO_ADDRESS: &[&str] = &[
    "addi", "slli", "srli", "srai", "andi", "add", "sub", "xor", "or", "and",
];

/// Rewrites a `c.` instruction as the base instruction it stands for.
pub fn expand_compressed(item: &Item) -> Result<Item, Diagnostic> {
    let ItemKind::Instr(Instruction { mnemonic, operands }) = &item.kind else {
        return Ok(item.clone());
    };
    let Some(name) = mnemonic.strip_prefix("c.") else {
        return Ok(item.clone());
    };
    let unknown = || {
        Diagnostic::new(
            item.line,
            item.col,
            format!("unknown instruction `{mnemonic}`"),
        )
    };
    let mut cols = item.operand_cols.clone();
    let (base, operands) = match name {
        "nop" | "ebreak" | "j" | "jal" | "jr" | "jalr" | "beqz" | "bnez" | "li" | "lui" | "mv"
        | "lw" | "sw" | "flw" | "fsw" | "fld" | "fsd" => (name.to_string(), operands.clone()),
        "lwsp" | "swsp" | "flwsp" | "fswsp" | "fldsp" | "fsdsp" => {
            (name.trim_end_matches("sp").to_string(), operands.clone())
        }
        "addi16sp" | "addi4spn" => {
            let mut ops = operands.clone();
            if name == "addi16sp" {
                ops.insert(0, Operand::Reg(2));
                cols.insert(0, cols.first().copied().unwrap_or(item.col));
            }
            ("addi".to_string(), ops)
        }
        _ if COMPRESSED_TWO_ADDRESS.contains(&name) && operands.len() == 2 => {
            let mut ops = operands.clone();
            ops.insert(0, ops[0].clone());
            cols.insert(0, cols[0]);
            (name.to_string(), ops)
        }
        _ => return Err(unknown()),
    };
    Ok(Item {
        line: item.line,
        col: item.col,
        kind: ItemKind::Instr(Instruction {
            mnemonic: base,
            operands,
        }),
        operand_cols: cols,
    })
}

fn csr_number(ctx: &Ctx, ops: &[Operand], index: usize) -> Result<u32, Diagnostic> {
    let number = match &ops[index] {
        Operand::Imm(n) if (0..0x1000).contains(n) => *n as u32,
        Operand::Sym(name, 0) => match name.as_str() {
            "fflags" => 1,
            "frm" => 2,
            "fcsr" => 3,
            "cycle" => 0xC00,
            "time" => 0xC01,
            "instret" => 0xC02,
            "cycleh" => 0xC80,
            "timeh" => 0xC81,
            "instreth" => 0xC82,
            _ => return Err(ctx.error_at(index, format!("unknown CSR `{name}`"))),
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

// The CSR read, the operation and its operand, as `csrrw rd, csr, src` would spell them.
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
pub fn reads_count(item: &Item) -> bool {
    let ItemKind::Instr(Instruction { mnemonic, operands }) = &item.kind else {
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

// Adds `n` retired instructions to the 64-bit count.
pub fn count(n: u32) -> Vec<Op> {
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

fn csr(ctx: &Ctx, mnemonic: &str, ops: &[Operand]) -> Result<Option<Lowered>, Diagnostic> {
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
                let new = match op {
                    CsrOp::Write => src,
                    CsrOp::Set => e.bin(BinOp::Or, old, src),
                    CsrOp::Clear => {
                        let keep = e.bin(BinOp::Xor, src, Value::Imm(u32::MAX));
                        e.bin(BinOp::And, old, keep)
                    }
                };
                crate::float::write_csr(&mut e, number, new);
            }
            e.set(rd, old);
        }
        _ => return Err(ctx.error_at_item(format!("CSR {number:#x} is not supported"))),
    }
    e.done().map(Some)
}

fn bitmanip(ctx: &Ctx, mnemonic: &str, ops: &[Operand]) -> Result<Option<Lowered>, Diagnostic> {
    let unary = matches!(
        mnemonic,
        "clz"
            | "ctz"
            | "cpop"
            | "orc.b"
            | "rev8"
            | "sext.b"
            | "sext.h"
            | "zext.h"
            | "zext.b"
            | "sltz"
            | "sgtz"
    );
    let immediate = matches!(mnemonic, "rori" | "bseti" | "bclri" | "binvi" | "bexti");
    let binary = immediate
        || matches!(
            mnemonic,
            "sh1add"
                | "sh2add"
                | "sh3add"
                | "andn"
                | "orn"
                | "xnor"
                | "min"
                | "max"
                | "minu"
                | "maxu"
                | "rol"
                | "ror"
                | "bset"
                | "bclr"
                | "binv"
                | "bext"
        );
    if !unary && !binary {
        return Ok(None);
    }
    ctx.expect_count(ops, &[if unary { 2 } else { 3 }])?;
    let rd = ctx.reg(ops, 0)?;
    let a = ctx.value(ops, 1)?;
    let b = if immediate {
        Value::Imm(ctx.imm(ops, 2, 0, 31)? as u32)
    } else if binary {
        ctx.value(ops, 2)?
    } else {
        Value::Imm(0)
    };
    let mut e = Emit::new();
    let ones = Value::Imm(u32::MAX);
    let result = match mnemonic {
        "sltz" => e.bin(BinOp::Slt, a, Value::Imm(0)),
        "sgtz" => e.bin(BinOp::Slt, Value::Imm(0), a),
        "sext.b" | "sext.h" => {
            let shift = Value::Imm(if mnemonic == "sext.b" { 24 } else { 16 });
            let up = e.bin(BinOp::Sll, a, shift);
            e.bin(BinOp::Sra, up, shift)
        }
        "zext.b" => e.bin(BinOp::And, a, Value::Imm(0xFF)),
        "zext.h" => e.bin(BinOp::And, a, Value::Imm(0xFFFF)),
        "sh1add" | "sh2add" | "sh3add" => {
            let shift = (mnemonic.as_bytes()[2] - b'0') as u32;
            let scaled = e.bin(BinOp::Sll, a, Value::Imm(shift));
            e.bin(BinOp::Add, scaled, b)
        }
        "andn" | "orn" => {
            let inverted = e.bin(BinOp::Xor, b, ones);
            let op = if mnemonic == "andn" {
                BinOp::And
            } else {
                BinOp::Or
            };
            e.bin(op, a, inverted)
        }
        "xnor" => {
            let x = e.bin(BinOp::Xor, a, b);
            e.bin(BinOp::Xor, x, ones)
        }
        "clz" => {
            let mut smeared = a;
            for shift in [1, 2, 4, 8, 16] {
                let s = e.bin(BinOp::Srl, smeared, Value::Imm(shift));
                smeared = e.bin(BinOp::Or, smeared, s);
            }
            let zeros = e.bin(BinOp::Xor, smeared, ones);
            e.count_bits(zeros)
        }
        "ctz" => {
            let negated = e.bin(BinOp::Sub, Value::Imm(0), a);
            let lowest = e.bin(BinOp::And, a, negated);
            let below = e.bin(BinOp::Sub, lowest, Value::Imm(1));
            e.count_bits(below)
        }
        "cpop" => e.count_bits(a),
        "min" | "max" | "minu" | "maxu" => {
            let cond = if mnemonic.ends_with('u') {
                Cond::Ltu
            } else {
                Cond::Lt
            };
            let (then, otherwise) = if mnemonic.starts_with("min") {
                (a, b)
            } else {
                (b, a)
            };
            e.select(cond, a, b, then, otherwise)
        }
        "rol" => e.rotate(true, a, b),
        "ror" | "rori" if b == Value::Imm(0) => a,
        "ror" | "rori" => e.rotate(false, a, b),
        "orc.b" => {
            let low = e.bin(BinOp::And, a, Value::Imm(0x7F7F_7F7F));
            let carried = e.bin(BinOp::Add, low, Value::Imm(0x7F7F_7F7F));
            let any = e.bin(BinOp::Or, carried, a);
            let top = e.bin(BinOp::And, any, Value::Imm(0x8080_8080));
            let ones = e.bin(BinOp::Srl, top, Value::Imm(7));
            let rest = e.bin(BinOp::Sub, top, ones);
            e.bin(BinOp::Or, rest, top)
        }
        "rev8" => {
            let b0 = e.bin(BinOp::Sll, a, Value::Imm(24));
            let m1 = e.bin(BinOp::And, a, Value::Imm(0xFF00));
            let b1 = e.bin(BinOp::Sll, m1, Value::Imm(8));
            let s2 = e.bin(BinOp::Srl, a, Value::Imm(8));
            let b2 = e.bin(BinOp::And, s2, Value::Imm(0xFF00));
            let b3 = e.bin(BinOp::Srl, a, Value::Imm(24));
            let x = e.bin(BinOp::Or, b0, b1);
            let y = e.bin(BinOp::Or, b2, b3);
            e.bin(BinOp::Or, x, y)
        }
        _ => {
            let bit = e.bin(BinOp::Sll, Value::Imm(1), b);
            match mnemonic.trim_end_matches('i') {
                "bset" => e.bin(BinOp::Or, a, bit),
                "binv" => e.bin(BinOp::Xor, a, bit),
                "bclr" => {
                    let mask = e.bin(BinOp::Xor, bit, ones);
                    e.bin(BinOp::And, a, mask)
                }
                _ => {
                    let shifted = e.bin(BinOp::Srl, a, b);
                    e.bin(BinOp::And, shifted, Value::Imm(1))
                }
            }
        }
    };
    e.set(rd, result);
    e.done().map(Some)
}

fn atomic(ctx: &Ctx, mnemonic: &str, ops: &[Operand]) -> Result<Option<Lowered>, Diagnostic> {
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

/// Lowers the instructions past RV32IM: Zicsr, Zicntr, Zba, Zbb, Zbs, A and their pseudos.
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
