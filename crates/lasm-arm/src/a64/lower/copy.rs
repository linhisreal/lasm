//! `cpyfp`, `cpyp`, `setp` and the two instructions that follow each. The first picks the way to
//! go, the second moves eight bytes a turn and the last one byte a turn, in blocks that jump to
//! themselves. N is set for a copy that goes down, as in the architecture's option B.

use lasm_ir::{BinOp, Block, Cond as IrCond, Diagnostic, Op, Reg, Terminator, Value};

use super::NZCV;
use super::ops::{Lowerer, ZERO, slot};
use crate::a64::parser::{Gpr, Offset, Operand};

type Result<T> = std::result::Result<T, Diagnostic>;

#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub(crate) enum Kind {
    Copy,
    /// Always upward.
    CopyForward,
    Set,
    /// Gives the memory the tag of the address too.
    SetTag,
}

impl Kind {
    pub(crate) fn sets(self) -> bool {
        matches!(self, Kind::Set | Kind::SetTag)
    }
}

/// What a mnemonic does, which of the three it is, and the code of its unprivileged and
/// non-temporal suffix.
pub(crate) fn parse(mnemonic: &str) -> Option<(Kind, u32, u32)> {
    let (kind, rest) = if let Some(rest) = mnemonic.strip_prefix("cpyf") {
        (Kind::CopyForward, rest)
    } else if let Some(rest) = mnemonic.strip_prefix("cpy") {
        (Kind::Copy, rest)
    } else if let Some(rest) = mnemonic.strip_prefix("setg") {
        (Kind::SetTag, rest)
    } else {
        (Kind::Set, mnemonic.strip_prefix("set")?)
    };
    let stage = "pme".find(rest.chars().next()?)? as u32;
    let rest = &rest[1..];
    let hint = if kind.sets() {
        ["", "t", "n", "tn"].iter().position(|s| *s == rest)?
    } else {
        HINTS.iter().position(|s| *s == rest)?
    };
    Some((kind, stage, hint as u32))
}

pub(crate) const HINTS: [&str; 16] = [
    "", "wt", "rt", "t", "wn", "wtwn", "rtwn", "twn", "rn", "wtrn", "rtrn", "trn", "n", "wtn",
    "rtn", "tn",
];

/// The registers of the target, the source or value, and the size.
pub(crate) fn registers(kind: Kind, ops: &[Operand]) -> Option<[&Gpr; 3]> {
    let at = |o| match o {
        &Operand::Mem {
            ref base,
            offset: Offset::Imm(0),
            pre: true,
        } => Some(base),
        _ => None,
    };
    match (kind, ops) {
        (Kind::Set | Kind::SetTag, [to, Operand::Writeback(size), Operand::Reg(value)]) => {
            Some([at(to)?, value, size])
        }
        (Kind::Copy | Kind::CopyForward, [to, from, Operand::Writeback(size)]) => {
            Some([at(to)?, at(from)?, size])
        }
        _ => None,
    }
}

impl Lowerer<'_> {
    pub(crate) fn copy(
        &mut self,
        (kind, stage, _): (Kind, u32, u32),
        ops: &[Operand],
    ) -> Result<Option<Terminator>> {
        let Some([to, from, size]) = registers(kind, ops) else {
            let form = if kind.sets() {
                "expected `[x0]!, x1!, x2`"
            } else {
                "expected `[x0]!, [x1]!, x2!`"
            };
            return Err(self.error_at(0, form));
        };
        let (to, from, size) = (*to, *from, *size);
        let named = [Some(to), Some(size), (!kind.sets()).then_some(from)];
        if named
            .iter()
            .flatten()
            .any(|&g| !g.wide || slot(g).is_none())
        {
            return Err(self.error("expected x registers"));
        }
        if stage == 0 {
            let mut down = ZERO;
            if kind == Kind::Copy {
                let (d, s, n) = (self.read(to), self.read(from), self.read(size));
                let above = self.bin(BinOp::Sub, d[0], s[0]);
                let inside = self.set(IrCond::Ltu, above, n[0]);
                let apart = self.set(IrCond::Ne, above, ZERO);
                down = self.bin(BinOp::And, inside, apart);
                for (g, at) in [(to, d), (from, s)] {
                    let by = self.select((IrCond::Ne, down, ZERO), n[0], ZERO);
                    let end = self.add(&at, &[by, ZERO]);
                    self.write(g, &end);
                }
            }
            if kind == Kind::SetTag {
                let (at, n) = (self.read(to), self.read(size));
                self.set_tags(at[0], at[1], n[0]);
            }
            self.set_nzcv([down, ZERO, Value::Imm(1), ZERO]);
            return Ok(None);
        }

        let bytes: u8 = if stage == 1 { 8 } else { 1 };
        let left = |s: &mut Self| {
            let n = s.read(size);
            let low = if bytes == 8 {
                s.bin(BinOp::And, n[0], Value::Imm(!7))
            } else {
                n[0]
            };
            s.bin(BinOp::Or, low, n[1])
        };
        let (step, back) = if kind == Kind::Copy {
            let down = Value::Reg(Reg(NZCV));
            let up = Value::Imm(bytes.into());
            let step = self.select(
                (IrCond::Ne, down, ZERO),
                Value::Imm((bytes as u32).wrapping_neg()),
                up,
            );
            let high = self.bin(BinOp::Sub, ZERO, down);
            (vec![step, high], Some(self.bin(BinOp::And, step, high)))
        } else {
            (vec![Value::Imm(bytes.into()), ZERO], None)
        };
        let place = |s: &mut Self, g: Gpr| {
            let at = s.read(g)[0];
            let at = back.map_or(at, |back| s.bin(BinOp::Add, at, back));
            s.value_reg(at)
        };
        let words = if kind.sets() {
            let byte = self.read(from)[0];
            let byte = self.bin(BinOp::And, byte, Value::Imm(0xFF));
            let all = self.bin(BinOp::Mul, byte, Value::Imm(0x0101_0101));
            vec![all, all]
        } else {
            let base = place(self, from);
            self.load_words(base, 0, bytes, false, bytes == 8)
        };
        let base = place(self, to);
        for (k, &src) in words.iter().take(bytes.div_ceil(4).into()).enumerate() {
            self.push(Op::Store {
                src,
                base,
                offset: 4 * k as i32,
                size: bytes.min(4),
            });
        }
        for g in [Some(to), (!kind.sets()).then_some(from)]
            .into_iter()
            .flatten()
        {
            let at = self.read(g);
            let next = self.add(&at, &step);
            self.write(g, &next);
        }
        let n = self.read(size);
        let less = self.sub(&n, &[Value::Imm(bytes.into()), ZERO]);
        self.write(size, &less);
        let more = left(self);
        // Between this instruction and the next, where no other can be.
        let body = self.pc + 2;
        self.extra = Some(Block {
            addr: body,
            ops: std::mem::take(&mut self.ops),
            term: Terminator::Branch {
                cond: IrCond::Ne,
                a: more,
                b: ZERO,
                target: body,
                fallthrough: self.next,
            },
        });
        let any = left(self);
        Ok(Some(Terminator::Branch {
            cond: IrCond::Eq,
            a: any,
            b: ZERO,
            target: self.next,
            fallthrough: body,
        }))
    }
}
