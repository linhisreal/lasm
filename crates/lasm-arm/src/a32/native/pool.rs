//! Where the literals of `ldr r0, =value` go.

use lasm_asm::{Arg, Expr, ItemKind};

use super::{POOL, aligned, directive, made, pool_value};
use crate::a64::parser::{Item, Operand};
use crate::common::Isa;

/// The literals waiting for the next pool.
pub(super) struct Pool {
    isa: Isa,
    /// With each one's size.
    values: Vec<(Operand, u8)>,
    /// On A32, where in `values` each literal is that some instruction loads.
    names: Vec<(usize, String)>,
    /// The one of `values` that only aligns the next.
    gap: Option<usize>,
}

impl Pool {
    pub(super) fn new(isa: Isa) -> Self {
        Pool {
            isa,
            values: Vec::new(),
            names: Vec::new(),
            gap: None,
        }
    }

    pub(super) fn add(&mut self, value: &Operand, size: u8) {
        if self.isa == Isa::A64 {
            let entry = (value.clone(), size);
            if !self.values.contains(&entry) {
                self.values.push(entry);
            }
            return;
        }
        let name = pool_value(value, size);
        if self.names.iter().any(|(_, known)| *known == name) {
            return;
        }
        // GAS splits a long literal into words, which others may then share.
        let words = match value {
            Operand::Imm(n) if size == 8 => {
                let n = *n as u64;
                vec![
                    Operand::Imm((n as u32).into()),
                    Operand::Imm((n >> 32) as i64),
                ]
            }
            _ => vec![value.clone()],
        };
        let long = words.len() == 2;
        let mut at = 0;
        while at < self.values.len() {
            if !long && self.gap == Some(at) {
                self.gap = None;
                self.values[at] = (value.clone(), 4);
                break;
            }
            let here = self.values[at..].iter().map(|(v, _)| v);
            if (!long || at % 2 == 0)
                && at + words.len() <= self.values.len()
                && here.zip(&words).all(|(a, b)| a == b)
            {
                break;
            }
            at += 1;
        }
        if at == self.values.len() {
            if long && at % 2 == 1 {
                self.gap = Some(at);
                self.values.push((Operand::Imm(0), 4));
                at += 1;
            }
            self.values.extend(words.into_iter().map(|w| (w, 4)));
        }
        self.names.push((at, name));
    }

    pub(super) fn flush(&mut self, out: &mut Vec<Item>, at: &Item) {
        let mut names = std::mem::take(&mut self.names);
        self.gap = None;
        // On AArch64 GAS keeps a pool for each size, smallest first.
        self.values.sort_by_key(|&(_, size)| size);
        if names.iter().any(|(_, name)| name.starts_with("8:")) {
            out.push(made(at, aligned(8)));
        }
        let mut last = 0;
        for (index, (value, size)) in self.values.drain(..).enumerate() {
            if size != last {
                out.push(made(at, aligned(size.into())));
                last = size;
            }
            let mut e = match &value {
                Operand::Sym(name, offset) => Expr {
                    sym: Some(name.clone()),
                    offset: *offset,
                    ..Expr::default()
                },
                Operand::Imm(v) => Expr {
                    offset: *v,
                    ..Expr::default()
                },
                _ => continue,
            };
            if self.isa == Isa::A64 {
                names.push((index, pool_value(&value, size)));
            }
            for (_, name) in names.iter().filter(|(k, _)| *k == index) {
                let label = format!("{POOL}{}:{name}", out.len());
                out.push(made(at, ItemKind::Label(label)));
            }
            if size == 4 {
                if e.sym.is_none() {
                    e.offset = e.offset as u32 as i64;
                }
                out.push(made(at, directive(".4byte", vec![Arg::Expr(e)])));
                continue;
            }
            let mut words = vec![Arg::Expr(e)];
            words.resize_with(size as usize / 8, || Arg::Expr(Expr::default()));
            out.push(made(at, directive(".8byte", words)));
        }
    }
}
