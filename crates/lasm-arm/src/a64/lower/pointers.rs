use lasm_asm::ItemKind;
use lasm_ir::{BinOp, Cond as IrCond, Diagnostic, Op, Reg, Value};

use super::ops::{Lowerer, ZERO, slot};
use super::{copy, sign};
use crate::a64::parser::{Extend, Gpr, Item, Modifier, Offset, Operand, SP, Shift};

type Result<T> = std::result::Result<T, Diagnostic>;

#[derive(Clone, Copy, Default, PartialEq, Eq, PartialOrd, Ord, Debug)]
pub(crate) enum Signs {
    #[default]
    Nothing,
    Returns,
    Pointers,
}

pub(crate) fn signs(items: &[Item]) -> Signs {
    let of = |item: &Item| match &item.kind {
        ItemKind::Instr(i) => sign::signs(&i.mnemonic, &i.operands),
        _ => Signs::Nothing,
    };
    items.iter().map(of).max().unwrap_or_default()
}

pub(crate) struct Index {
    pub(crate) low: Value,
    pub(crate) high: Value,
    pub(crate) by: u32,
}

impl Index {
    pub(crate) fn number(n: i64) -> Index {
        Index {
            low: Value::Imm(n as u32),
            high: Value::Imm((n >> 32) as u32),
            by: 0,
        }
    }
}

impl Lowerer<'_> {
    pub(crate) fn check_address(&mut self, name: &str, base: [Value; 2], index: Index) {
        self.push(Op::Pointer {
            name: name.to_string(),
            args: [
                base[0],
                base[1],
                index.low,
                index.high,
                Value::Imm(index.by),
            ],
        });
    }

    pub(crate) fn high_when(&mut self, when: Value, high: Value) -> Value {
        // A zero passes the check, for an access that doesn't happen.
        match when {
            Value::Imm(0) => ZERO,
            Value::Imm(_) => high,
            _ => self.select((IrCond::Ne, when, ZERO), high, ZERO),
        }
    }

    fn check_base(&mut self, g: Gpr, index: Index) {
        let x = self.read_as(g, true);
        self.check_address(&name(g), [x[0], x[1]], index);
    }

    pub(crate) fn added(&mut self, g: Gpr, modifier: Option<Modifier>) -> Index {
        let low = self.read(g)[0];
        let high = match modifier {
            Some(Modifier::Extend(Extend::Sxtw, _)) => self.bin(BinOp::Sra, low, Value::Imm(31)),
            Some(Modifier::Extend(Extend::Uxtw, _)) => ZERO,
            _ => self.read_as(g, true)[1],
        };
        let by = match modifier {
            Some(Modifier::Shift(Shift::Lsl, by) | Modifier::Extend(_, by)) => by.into(),
            _ => 0,
        };
        Index { low, high, by }
    }

    pub(crate) fn check_pointers(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        // SVE's loads and stores check their own addresses, since that depends on the lanes.
        let mark = self.mark();
        match mnemonic {
            "ret" if ops.is_empty() => self.check_base(Gpr { n: 30, wide: true }, Index::number(0)),
            "ret" | "br" | "blr" => {
                let g = self.reg(ops, 0)?;
                self.check_base(g, Index::number(0));
            }
            _ if self.program.signs < Signs::Pointers => {}
            "dc" => {
                if let [Operand::Sym(what, 0), Operand::Reg(g)] = ops
                    && ["zva", "gva", "gzva"]
                        .iter()
                        .any(|w| what.eq_ignore_ascii_case(w))
                {
                    self.check_base(*g, Index::number(0));
                }
            }
            "ldraa" | "ldrab" => {}
            _ if mnemonic.starts_with("prf") || super::sve::is_sve(mnemonic, ops) => {}
            _ if let Some((kind, ..)) = copy::parse(mnemonic) => {
                if let Some([to, from, size]) = copy::registers(kind, ops) {
                    let n = self.read(*size)[0];
                    for g in [Some(to), (!kind.sets()).then_some(from)]
                        .into_iter()
                        .flatten()
                    {
                        let x = self.read(*g);
                        let high = self.high_when(n, x[1]);
                        self.check_address(&name(*g), [x[0], high], Index::number(0));
                    }
                }
            }
            _ => {
                for op in ops {
                    let Operand::Mem { base, offset, .. } = op else {
                        continue;
                    };
                    // What goes into `sp` is checked there.
                    let index = match offset {
                        Offset::Imm(n) => Index::number(*n),
                        Offset::Reg(g, modifier) => self.added(*g, *modifier),
                        _ => Index::number(0),
                    };
                    if base.n != SP || matches!(offset, Offset::Reg(..)) {
                        self.check_base(*base, index);
                    }
                }
            }
        }
        self.release(mark);
        Ok(())
    }

    pub(crate) fn check_stack(&mut self, ops: &[Operand]) {
        let is_sp = |o: &Operand| matches!(o, Operand::Reg(g) if g.n == SP);
        let other = |o: &Operand| matches!(o, Operand::Reg(g) if g.n != SP);
        if self.program.signs == Signs::Pointers
            && ops.first().is_some_and(is_sp)
            && ops[1..].iter().any(other)
        {
            self.check_base(Gpr { n: SP, wide: true }, Index::number(0));
        }
    }

    pub(crate) fn strays(&mut self, base: [Value; 2], index: Index) -> Value {
        let offset = self.shift_const(Shift::Lsl, &[index.low, index.high], index.by);
        let sum = self.add(&base, &offset);
        let up = self.bin(BinOp::And, sum[1], Value::Imm(0x00FF_FFFF));
        self.set(IrCond::Ne, up, ZERO)
    }
}

pub(crate) fn name(g: Gpr) -> String {
    match slot(g) {
        Some(Reg(62)) => "sp".to_string(),
        _ => format!("x{}", g.n),
    }
}
