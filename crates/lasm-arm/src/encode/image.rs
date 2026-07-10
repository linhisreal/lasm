use std::collections::{HashMap, HashSet};

use lasm_asm::{Arg, ItemKind};
use lasm_ir::Addr;

use super::{At, encode};
use crate::a32::native::{Nops, Plan, literal_label, nops, pc_value};
use crate::a32::{covered_by, sets_thumb};
use crate::a64::parser::{Instruction, Item, Offset, Operand, PC};
use crate::common::Isa;

/// Writes the machine code of a .text that is part of the data image.
pub(crate) struct Image<'a> {
    isa: Isa,
    symbols: &'a HashMap<String, Addr>,
    /// Where the literal is that each `ldr r0, =value` loads.
    pools: HashMap<usize, Addr>,
    nops: Nops,
    /// How many items are the program's own; the prelude comes after them.
    user: usize,
    /// The addresses of Thumb instructions.
    thumb: HashSet<Addr>,
    /// The items an `it` covers.
    in_it: HashSet<usize>,
    /// What the program loads of its own code: one place, or everything from an address on.
    read: Vec<(Addr, bool)>,
    /// Whether the machine code may run, once the program has changed some of it.
    runs: bool,
}

impl<'a> Image<'a> {
    pub(crate) fn new(
        items: &[Item],
        user: usize,
        isa: Isa,
        plan: &Plan,
        symbols: &'a HashMap<String, Addr>,
        addresses: &[Addr],
    ) -> Image<'a> {
        let mut pools = HashMap::new();
        let mut next: HashMap<&str, Addr> = HashMap::new();
        for (index, item) in items[..user].iter().enumerate().rev() {
            match &item.kind {
                ItemKind::Label(name) => {
                    if let Some(value) = literal_label(name) {
                        next.insert(value, addresses[index]);
                    }
                }
                ItemKind::Instr(i) => {
                    if let Some(value) = crate::a32::native::literal(i, isa)
                        && let Some(&at) = next.get(value.as_str())
                    {
                        pools.insert(index, at);
                    }
                }
                ItemKind::Directive { .. } => {}
            }
        }
        let mut read: Vec<(Addr, bool)> = (plan.reads.iter())
            .filter_map(|(label, offset)| {
                let at = *symbols.get(label)?;
                Some((
                    at.wrapping_add(offset.unwrap_or(0) as u32),
                    offset.is_none(),
                ))
            })
            .collect();
        let mut thumb = HashSet::new();
        let mut in_it = HashSet::new();
        let (mut in_thumb, mut covered) = (false, 0usize);
        for (index, (item, &at)) in items[..user].iter().zip(addresses).enumerate() {
            in_thumb = sets_thumb(&item.kind).unwrap_or(in_thumb);
            let ItemKind::Instr(i) = &item.kind else {
                continue;
            };
            if in_thumb {
                thumb.insert(at);
                if covered > 0 {
                    in_it.insert(index);
                }
                covered = covered.saturating_sub(1).max(covered_by(&i.mnemonic));
            }
            for o in &i.operands {
                if let Operand::Mem {
                    base,
                    offset: Offset::Imm(n),
                    ..
                } = o
                    && base.n == PC
                {
                    let pc = pc_value(at, in_thumb, true);
                    read.push((pc.wrapping_add(*n as u32), false));
                }
            }
        }
        Image {
            isa,
            symbols,
            pools,
            nops: nops(&items[..user]),
            user,
            thumb,
            in_it,
            read,
            runs: plan.rewrites,
        }
    }

    /// Where the literal is that the instruction loads.
    pub(crate) fn pool(&self, index: usize) -> Option<Addr> {
        self.pools.get(&index).copied()
    }

    /// The machine code of the instruction at `pc`, or of an undefined one if lasm can't encode it.
    pub(crate) fn instruction(
        &self,
        i: &Instruction,
        index: usize,
        pc: Addr,
        bytes: u32,
        thumb: bool,
    ) -> Result<Vec<u8>, String> {
        if bytes == 0 {
            return Ok(Vec::new());
        }
        let at = At {
            pc,
            bytes,
            thumb,
            old_nop: !if thumb {
                self.nops.thumb2
            } else {
                self.nops.arm
            },
            symbol: &|name| self.symbols.get(name).copied(),
            pool: self.pools.get(&index).copied(),
            switches: self.isa == Isa::A32
                && matches!(i.operands.first(), Some(Operand::Sym(name, _))
                    if self.symbols.get(name).is_some_and(|to| self.thumb.contains(to) != thumb)),
            in_it: self.in_it.contains(&index),
        };
        if let Some(code) = encode(i, self.isa, &at) {
            return Ok(code);
        }
        let read = index < self.user
            && (self.read.iter())
                .any(|&(from, on)| from < pc + bytes && (on || pc < from.wrapping_add(4)));
        if read {
            return Err(format!(
                "the program reads this instruction's machine code, which lasm can't give for `{}`",
                i.mnemonic
            ));
        }
        // Zeros are an `andeq` on A32, which would run as if nothing were missing.
        Ok(match (self.runs && self.isa == Isa::A32, thumb, bytes) {
            (true, true, 2) => vec![0x00, 0xDE],
            (true, true, _) => vec![0xF0, 0xF7, 0x00, 0xA0],
            (true, false, _) => vec![0xF0, 0x00, 0xF0, 0xE7],
            _ => vec![0; bytes as usize],
        })
    }

    /// What an alignment directive puts in the `bytes` it skips.
    pub(crate) fn padding(&self, args: &[Arg], bytes: u32, thumb: bool) -> Vec<u8> {
        if let Some(Arg::Expr(fill)) = args.get(1) {
            return vec![fill.offset as u8; bytes as usize];
        }
        let step = if thumb { 2 } else { 4 };
        let mut out = vec![0; (bytes % step) as usize];
        let mut nop = |code: &[u8]| {
            while out.len() + code.len() <= bytes as usize {
                out.extend(code);
            }
        };
        match (self.isa, thumb) {
            (Isa::A64, _) => nop(&[0x1F, 0x20, 0x03, 0xD5]),
            (_, false) if self.nops.arm => nop(&[0x00, 0xF0, 0x20, 0xE3]),
            (_, false) => nop(&[0x00, 0x00, 0xA0, 0xE1]),
            (_, true) if !self.nops.thumb2 => nop(&[0xC0, 0x46]),
            (_, true) => {
                if (bytes - out.len() as u32) % 4 == 2 {
                    out.extend([0x00, 0xBF]);
                }
                while out.len() < bytes as usize {
                    out.extend([0xAF, 0xF3, 0x00, 0x80]);
                }
            }
        }
        out
    }
}
