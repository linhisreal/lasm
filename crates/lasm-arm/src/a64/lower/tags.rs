//! Memory tagging. The runtime's `Tags` module keeps a tag for every 16 bytes, and in a program
//! that uses them each access first compares it with bits 59:56 of its base register.

use lasm_asm::ItemKind;
use lasm_ir::{BinOp, Cond as IrCond, Diagnostic, Op, Reg, TagOp, Value};

use super::copy;
use super::flags::Kind;
use super::ops::{Lowerer, Words, ZERO, slot};
use super::{FIRST_TEMP, LAST_TEMP, sve};
use crate::a64::parser::{Gpr, Item, Offset, Operand, SP, ZR};

type Result<T> = std::result::Result<T, Diagnostic>;

const GRANULE: i64 = 16;

fn names(op: Option<&Operand>, wanted: &[&str]) -> bool {
    matches!(op, Some(Operand::Sym(name, 0)) if wanted.iter().any(|w| name.eq_ignore_ascii_case(w)))
}

fn is_tag(mnemonic: &str) -> bool {
    matches!(
        mnemonic,
        "irg" | "addg" | "subg" | "gmi" | "stg" | "st2g" | "stzg" | "stz2g" | "stgp" | "ldg"
    )
}

/// Whether a program does anything with tags.
pub(crate) fn uses(items: &[Item]) -> bool {
    items.iter().any(|item| match &item.kind {
        ItemKind::Instr(i) => {
            is_tag(&i.mnemonic)
                || copy::parse(&i.mnemonic).is_some_and(|(kind, ..)| kind == copy::Kind::SetTag)
                || i.mnemonic == "dc" && names(i.operands.first(), &["gva", "gzva"])
                || i.operands.iter().any(|o| names(Some(o), &["tco"]))
        }
        _ => false,
    })
}

impl Lowerer<'_> {
    fn tag(&mut self, op: TagOp, args: Vec<Value>) -> Value {
        let to = self.temp();
        self.push(Op::Tag {
            op,
            dst: vec![to],
            args,
        });
        Value::Reg(to)
    }

    pub(crate) fn set_tags(&mut self, at: Value, high: Value, bytes: Value) {
        let tag = self.tag_of(high);
        self.push(Op::Tag {
            op: TagOp::Set,
            dst: Vec::new(),
            args: vec![at, tag, bytes],
        });
    }

    fn tag_of(&mut self, high: Value) -> Value {
        let down = self.bin(BinOp::Srl, high, Value::Imm(24));
        self.bin(BinOp::And, down, Value::Imm(15))
    }

    fn with_tag(&mut self, high: Value, tag: Value) -> Value {
        let rest = self.bin(BinOp::And, high, Value::Imm(0xF0FF_FFFF));
        let up = self.bin(BinOp::Sll, tag, Value::Imm(24));
        self.bin(BinOp::Or, rest, up)
    }

    /// The instructions that make, compare and store tags. Reports whether this was one.
    pub(crate) fn tagging(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<bool> {
        match mnemonic {
            "irg" => {
                self.count(ops, &[2, 3])?;
                let (d, n) = (self.reg(ops, 0)?, self.reg(ops, 1)?);
                let left_out = match ops.get(2) {
                    Some(_) => self.read(self.reg(ops, 2)?)[0],
                    None => ZERO,
                };
                let x = self.read(n);
                let tag = self.tag(TagOp::Pick, vec![left_out]);
                let high = self.with_tag(x[1], tag);
                self.write(d, &[x[0], high]);
            }
            "addg" | "subg" => {
                self.count(ops, &[4])?;
                let (d, n) = (self.reg(ops, 0)?, self.reg(ops, 1)?);
                let by = self.int(ops, 2, 0, 63 * GRANULE)?;
                if by % GRANULE != 0 {
                    return Err(self.error_at(2, "expected a multiple of 16"));
                }
                let step = self.int(ops, 3, 0, 15)? as u32;
                let x = self.read(n);
                let old = self.tag_of(x[1]);
                let tag = self.tag(TagOp::Step, vec![old, Value::Imm(step)]);
                let by = self.imm(if mnemonic == "addg" { by } else { -by }, true);
                let sum = self.add(&x, &by);
                let high = self.with_tag(sum[1], tag);
                self.write(d, &[sum[0], high]);
            }
            "gmi" => {
                self.count(ops, &[3])?;
                let (d, n, m) = (self.reg(ops, 0)?, self.reg(ops, 1)?, self.reg(ops, 2)?);
                let (x, mask) = (self.read(n), self.read(m));
                let tag = self.tag_of(x[1]);
                let bit = self.bin(BinOp::Sll, Value::Imm(1), tag);
                let low = self.bin(BinOp::Or, mask[0], bit);
                self.write(d, &[low, mask[1]]);
            }
            "subp" | "subps" | "cmpp" => {
                let compares = mnemonic == "cmpp";
                self.count(ops, &[if compares { 2 } else { 3 }])?;
                let d = if compares {
                    Gpr { n: ZR, wide: true }
                } else {
                    self.reg(ops, 0)?
                };
                let first = usize::from(!compares);
                let (a, b) = (
                    self.address_bits(ops, first)?,
                    self.address_bits(ops, first + 1)?,
                );
                let r = self.sub(&a, &b);
                if mnemonic == "subp" {
                    self.write(d, &r);
                } else {
                    self.produce(Kind::Sub, d, &a, &b, &r);
                }
            }
            "ldg" => {
                self.count(ops, &[2])?;
                let t = self.reg(ops, 0)?;
                let (base, offset, _) = self.address(ops, 1)?;
                let at = self.bin(BinOp::Add, Value::Reg(base), Value::Imm(offset as u32));
                let tag = self.tag(TagOp::Get, vec![at]);
                let x = self.read(t);
                let high = self.with_tag(x[1], tag);
                self.write(t, &[x[0], high]);
            }
            "stg" | "st2g" | "stzg" | "stz2g" => {
                self.count(ops, &[2, 3])?;
                let t = self.reg(ops, 0)?;
                let (base, offset, writeback) = self.address(ops, 1)?;
                let bytes = if mnemonic.contains('2') { 32 } else { 16 };
                self.store_tag(t, base, offset, bytes)?;
                if mnemonic.contains('z') {
                    self.zero(base, offset, bytes);
                }
                self.update_base(writeback);
            }
            "stgp" => {
                self.count(ops, &[3, 4])?;
                let (t, u) = (self.reg(ops, 0)?, self.reg(ops, 1)?);
                let (base, offset, writeback) = self.address(ops, 2)?;
                let words = [self.read(t), self.read(u)].concat();
                let tag = Gpr {
                    n: (base.0 / 2) as u8,
                    wide: true,
                };
                self.store_tag(tag, base, offset, 16)?;
                for (k, &src) in words.iter().enumerate() {
                    self.push(Op::Store {
                        src,
                        base,
                        offset: offset + 4 * k as i32,
                        size: 4,
                    });
                }
                self.update_base(writeback);
            }
            "dc" if names(ops.first(), &["zva", "gva", "gzva"]) => {
                self.count(ops, &[2])?;
                let g = self.reg(ops, 1)?;
                let x = self.read(g);
                let start = self.bin(BinOp::And, x[0], Value::Imm(!63));
                let start = self.value_reg(start);
                if !names(ops.first(), &["zva"]) {
                    self.set_tags(Value::Reg(start), x[1], Value::Imm(64));
                }
                if !names(ops.first(), &["gva"]) {
                    self.zero(start, 0, 64);
                }
            }
            _ => return Ok(false),
        }
        Ok(true)
    }

    /// The low 56 bits of a register, extended.
    fn address_bits(&mut self, ops: &[Operand], i: usize) -> Result<Words> {
        let x = self.read(self.reg(ops, i)?);
        let up = self.bin(BinOp::Sll, x[1], Value::Imm(8));
        let high = self.bin(BinOp::Sra, up, Value::Imm(8));
        Ok(vec![x[0], high])
    }

    fn store_tag(&mut self, t: Gpr, base: Reg, offset: i32, bytes: u32) -> Result<()> {
        let high = self.read(t)[1];
        let at = self.bin(BinOp::Add, Value::Reg(base), Value::Imm(offset as u32));
        self.set_tags(at, high, Value::Imm(bytes));
        Ok(())
    }

    fn zero(&mut self, base: Reg, offset: i32, bytes: u32) {
        for at in (0..bytes as i32).step_by(4) {
            self.push(Op::Store {
                src: ZERO,
                base,
                offset: offset + at,
                size: 4,
            });
        }
    }

    pub(crate) fn read_checks(&mut self) -> Value {
        let off = self.tag(TagOp::Masked, Vec::new());
        self.bin(BinOp::Sll, off, Value::Imm(25))
    }

    pub(crate) fn write_checks(&mut self, off: Value) {
        self.push(Op::Tag {
            op: TagOp::Mask,
            dst: Vec::new(),
            args: vec![off],
        });
    }

    /// Puts a tag check in front of every access this instruction makes.
    pub(crate) fn check_tags(&mut self, mnemonic: &str, ops: &[Operand]) {
        if is_tag(mnemonic) || names(ops.first(), &["gva", "gzva"]) {
            return;
        }
        let (loads, stores) = if let Some((kind, ..)) = copy::parse(mnemonic) {
            let Some([to, from, _]) = copy::registers(kind, ops) else {
                return;
            };
            (Some(*from), (kind != copy::Kind::SetTag).then_some(*to))
        } else if let (true, Some(Operand::Reg(g))) = (mnemonic == "dc", ops.get(1)) {
            (None, Some(*g))
        } else {
            let base = ops.iter().enumerate().find_map(|(i, o)| match o {
                // The compiler knows what a fixed distance from `sp` is, so that isn't checked.
                Operand::Mem { base, offset, pre } => {
                    let fixed = !pre
                        && !matches!(offset, Offset::Reg(..) | Offset::Lanes(..))
                        && i + 1 == ops.len();
                    Some(*base).filter(|g| g.n != SP || !fixed)
                }
                _ => None,
            });
            (base, base)
        };
        let high = |g: Option<Gpr>| Some(Reg(slot(g?)?.0 + 1));
        let (loads, stores) = (high(loads), high(stores));
        let ops = std::mem::take(&mut self.ops);
        self.ops = self.checked(ops, loads, stores);
        if let Some(mut inside) = self.extra.take() {
            inside.ops = self.checked(inside.ops, loads, stores);
            self.extra = Some(inside);
        }
    }

    fn checked(&mut self, ops: Vec<Op>, loads: Option<Reg>, stores: Option<Reg>) -> Vec<Op> {
        // Temps this instruction released may still be in use in the middle of it.
        let past = (ops
            .iter()
            .flat_map(|op| op.reads().chain(op.writes().iter().copied())))
        .filter(|r| {
            (FIRST_TEMP..LAST_TEMP).contains(&r.0)
                || (sve::MORE_TEMPS..sve::LONG_SLOTS).contains(&r.0)
        })
        .map(|r| r.0 + 1);
        let mark = past.max().unwrap_or(FIRST_TEMP).max(self.mark());
        self.release(mark);
        let mut out = Vec::with_capacity(ops.len());
        let mut kept: Vec<(Reg, Reg)> = Vec::new();
        for high in [loads, stores.filter(|s| Some(*s) != loads)]
            .into_iter()
            .flatten()
        {
            if ops.iter().any(|op| op.writes().contains(&high)) {
                let copy = self.temp();
                out.push(Op::Mov {
                    dst: copy,
                    src: Value::Reg(high),
                });
                kept.push((high, copy));
            }
        }
        let under = |high: Reg| {
            (kept.iter())
                .find(|(of, _)| *of == high)
                .map_or(high, |&(_, copy)| copy)
        };
        for op in ops {
            let (high, when) = match op {
                Op::Load { .. } => (loads, None),
                Op::Store { .. } => (stores, None),
                Op::LoadIf { when, .. } => (loads, Some(when)),
                Op::StoreIf { when, .. } => (stores, Some(when)),
                _ => (None, None),
            };
            let access = match op {
                Op::Load {
                    base, offset, size, ..
                }
                | Op::Store {
                    base, offset, size, ..
                }
                | Op::LoadIf {
                    base, offset, size, ..
                }
                | Op::StoreIf {
                    base, offset, size, ..
                } => high.map(|high| (high, base, offset, size)),
                _ => None,
            };
            if let Some((high, base, offset, size)) = access {
                let mut bytes = Value::Imm(size.into());
                if let Some(when) = when {
                    let mark = self.mark();
                    let dst = self.temp();
                    self.release(mark);
                    out.push(Op::Select {
                        dst,
                        cond: IrCond::Ne,
                        a: when,
                        b: ZERO,
                        then: bytes,
                        otherwise: ZERO,
                    });
                    bytes = Value::Reg(dst);
                }
                let high = under(high);
                out.push(Op::Tag {
                    op: TagOp::Check,
                    dst: Vec::new(),
                    args: vec![
                        Value::Reg(base),
                        Value::Imm(offset as u32),
                        Value::Reg(high),
                        bytes,
                    ],
                });
            }
            let probe = match op {
                Op::Probe {
                    dst,
                    base,
                    offset,
                    size,
                } => loads.map(|high| (dst, base, offset, size, high)),
                _ => None,
            };
            out.push(op);
            if let Some((probed, base, offset, size, high)) = probe {
                // A load that may stop early stops at another tag too.
                let mark = self.mark();
                let dst = self.temp();
                self.release(mark);
                out.push(Op::Tag {
                    op: TagOp::Match,
                    dst: vec![dst],
                    args: vec![
                        Value::Reg(base),
                        Value::Imm(offset as u32),
                        Value::Reg(under(high)),
                        Value::Imm(size.into()),
                    ],
                });
                out.push(Op::Bin {
                    op: BinOp::And,
                    dst: probed,
                    a: Value::Reg(probed),
                    b: Value::Reg(dst),
                });
            }
        }
        out
    }
}
