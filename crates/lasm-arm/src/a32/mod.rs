pub(crate) mod decode;
pub(crate) mod dsp;
pub(crate) mod extension;
mod lower;
pub(crate) mod native;
mod neon;
pub(crate) mod vfp;

use std::collections::HashSet;

use lasm_asm::labels::resolve_local_labels;
use lasm_asm::sections::{Section, Sections};
use lasm_asm::{Arg, Expr, Item, ItemKind};
use lasm_ir::{Slot, SlotKind};

use crate::a64::lower::labels::{dots, instruction_symbols};
use crate::a64::lower::prelude::referenced_symbols;
use crate::a64::lower::{FIRST_TEMP, LAST_TEMP, NZCV, VECTORS};
use crate::a64::parser::{self, GOT, GOT_SLOT, Instruction, Offset, Operand, PC};
use crate::common::Isa;
use decode::{Decoded, decode};

pub fn compile(src: &str) -> Result<lasm_ir::Program, lasm_ir::Diagnostic> {
    compile_report(src, false).map_err(|mut problems| problems.swap_remove(0))
}

pub fn compile_report(
    src: &str,
    in_memory: bool,
) -> Result<lasm_ir::Program, Vec<lasm_ir::Diagnostic>> {
    let (items, sized) = parser::parse_sized(src, Isa::A32).map_err(|d| vec![d])?;
    let items = got(dots(crate::a64::kept(items)));
    let items = resolve_local_labels(items, instruction_symbols).map_err(|d| vec![d])?;
    let items = lasm_asm::starts::gather(items, referenced_symbols);
    let native = in_memory || sized || native::needed(&items);
    let items = if native {
        native::arrange(items, Isa::A32)
    } else {
        pools(tables(items))
    };
    crate::a64::lower::lower(items, src, Isa::A32, native, 16)
}

pub(crate) fn sets_thumb(kind: &parser::ItemKind) -> Option<bool> {
    let ItemKind::Directive { name, args } = kind else {
        return None;
    };
    match (name.as_str(), args.as_slice()) {
        (".thumb" | ".thumb_func", _) => Some(true),
        (".arm", _) => Some(false),
        (".code", [Arg::Expr(bits)]) => Some(bits.offset == 16),
        _ => None,
    }
}

pub(crate) fn covered_by(mnemonic: &str) -> usize {
    let plain = mnemonic.trim_end_matches(".w").trim_end_matches(".n");
    match plain.strip_prefix("it") {
        Some(ways) if ways.len() < 4 && ways.trim_matches(['t', 'e']).is_empty() => ways.len() + 1,
        _ => 0,
    }
}

fn got(mut items: Vec<parser::Item>) -> Vec<parser::Item> {
    let mut slots: Vec<(String, u32)> = Vec::new();
    let mut used = false;
    for item in &items {
        let ItemKind::Directive { args, .. } = &item.kind else {
            continue;
        };
        for arg in args {
            let Arg::Expr(e) = arg else { continue };
            for name in [&e.sym, &e.minus].into_iter().flatten() {
                used |= name == GOT;
                if name.ends_with(GOT_SLOT) && slots.iter().all(|(slot, _)| slot != name) {
                    slots.push((name.clone(), item.line));
                }
            }
        }
    }
    if slots.is_empty() && !used {
        return items;
    }
    let mut add = |line, kind| {
        items.push(Item {
            line,
            col: 0,
            kind,
            operand_cols: Vec::new(),
        });
    };
    let directive = |name: &str, args| ItemKind::Directive {
        name: name.into(),
        args,
    };
    let expr = |sym, offset| {
        vec![Arg::Expr(Expr {
            sym,
            offset,
            ..Expr::default()
        })]
    };
    add(0, directive(".data", Vec::new()));
    add(0, directive(".p2align", expr(None, 2)));
    add(0, ItemKind::Label(GOT.into()));
    for (slot, line) in slots {
        let symbol = slot.trim_end_matches(GOT_SLOT).to_string();
        add(line, ItemKind::Label(slot));
        add(line, directive(".4byte", expr(Some(symbol), 0)));
    }
    items
}

fn tables(items: Vec<parser::Item>) -> Vec<parser::Item> {
    let mut out: Vec<parser::Item> = Vec::with_capacity(items.len());
    let mut in_table = false;
    for mut item in items {
        // Instructions take 4 bytes each here, so an offset that fits a byte in Thumb code may not fit.
        let table = format!(".Ltable_{}", item.line);
        let (line, col) = (item.line, item.col);
        let mut starts = false;
        match &mut item.kind {
            ItemKind::Instr(instr) => {
                in_table = false;
                if let Some(d) = decode(&instr.mnemonic)
                    && matches!(d.base, "tbb" | "tbh")
                    && let [Operand::Mem { base, offset, .. }] = instr.operands.as_slice()
                    && base.n == PC
                    && let Offset::Reg(index, _) = offset
                {
                    instr.operands = vec![Operand::Sym(table.clone(), 0), Operand::Reg(*index)];
                    item.operand_cols.resize(2, col);
                    starts = true;
                }
            }
            ItemKind::Directive { name, args }
                if in_table
                    && matches!(name.as_str(), ".byte" | ".2byte" | ".short" | ".hword") =>
            {
                let entry =
                    |arg: &Arg| matches!(arg, Arg::Expr(e) if e.sym.is_some() && e.shift == 1);
                if args.iter().all(entry) {
                    *name = ".4byte".into();
                    for arg in args {
                        if let Arg::Expr(e) = arg {
                            *e = Expr {
                                sym: e.sym.take(),
                                ..Expr::default()
                            };
                        }
                    }
                }
            }
            _ => {}
        }
        out.push(item);
        if starts {
            in_table = true;
            let mut add = |kind| {
                out.push(Item {
                    line,
                    col,
                    kind,
                    operand_cols: Vec::new(),
                });
            };
            add(ItemKind::Directive {
                name: ".p2align".into(),
                args: vec![Arg::Expr(Expr {
                    offset: 2,
                    ..Expr::default()
                })],
            });
            add(ItemKind::Label(table));
        }
    }
    out
}

fn pools(items: Vec<parser::Item>) -> Vec<parser::Item> {
    let section = |name: &str, at: &parser::Item| Item {
        line: at.line,
        col: at.col,
        kind: ItemKind::Directive {
            name: name.into(),
            args: if name == ".pushsection" {
                vec![Arg::Str(b".rodata".to_vec())]
            } else {
                Vec::new()
            },
        },
        operand_cols: Vec::new(),
    };
    let mut sections = Sections::new();
    let mut out = Vec::with_capacity(items.len());
    // Text addresses have no memory behind them, so data in .text goes to .rodata.
    let mut pending = Vec::new();
    let mut moved = false;
    // The ends of what a table of handlers covers, which stay with the code.
    let ends: HashSet<String> = (items.iter())
        .filter(|item| matches!(&item.kind, ItemKind::Directive { name, .. } if name == ".uleb128"))
        .flat_map(|item| referenced_symbols(item).into_iter().cloned())
        .collect();
    for item in items {
        let in_text = sections.current == Section::Text;
        if sections.apply(&item).unwrap_or(true) || !in_text {
            if moved {
                out.push(section(".popsection", &item));
                moved = false;
            }
            out.append(&mut pending);
            out.push(item);
            continue;
        }
        match &item.kind {
            ItemKind::Label(name) if ends.contains(name) => {
                if moved {
                    out.push(section(".popsection", &item));
                    moved = false;
                }
                out.push(item);
            }
            ItemKind::Label(_) => pending.push(item),
            ItemKind::Directive { name, .. }
                if matches!(name.as_str(), ".align" | ".balign" | ".p2align") =>
            {
                pending.push(item);
            }
            ItemKind::Directive { name, .. } if native::is_data(name) => {
                if !moved {
                    out.push(section(".pushsection", &item));
                    moved = true;
                }
                out.append(&mut pending);
                out.push(item);
            }
            ItemKind::Directive { .. } => out.push(item),
            ItemKind::Instr(_) => {
                if moved {
                    out.push(section(".popsection", &item));
                    moved = false;
                }
                out.append(&mut pending);
                out.push(item);
            }
        }
    }
    if let Some(last) = out.last().cloned()
        && moved
    {
        out.push(section(".popsection", &last));
    }
    out.append(&mut pending);
    out
}

pub(crate) fn passes_floats_in_core(items: &[parser::Item]) -> bool {
    let mut attributes = false;
    let mut vector = false;
    for item in items {
        match &item.kind {
            ItemKind::Directive { name, args } if name == ".eabi_attribute" => {
                attributes = true;
                if let [Arg::Expr(tag), Arg::Expr(value)] = args.as_slice()
                    && (tag.offset == 28 || tag.sym.as_deref() == Some("Tag_ABI_VFP_args"))
                    && value.offset == 1
                {
                    return false;
                }
            }
            ItemKind::Instr(instr) => {
                vector |= (instr.operands.iter())
                    .any(|o| matches!(o, Operand::Vector(_) | Operand::List(_)));
            }
            _ => {}
        }
    }
    attributes || !vector
}

pub fn ignored_directives(src: &str) -> usize {
    parser::parse_as(src, Isa::A32).map_or(0, |items| crate::a64::lower::ignored(&items))
}

pub(crate) fn is_call(mnemonic: &str) -> bool {
    decode(mnemonic).is_some_and(|d| matches!(d.base, "bl" | "blx"))
}

pub(crate) fn ends_block(instr: &Instruction) -> bool {
    let Some(d) = decode(&instr.mnemonic) else {
        return false;
    };
    matches!(
        d.base,
        "b" | "bl" | "bx" | "blx" | "cbz" | "cbnz" | "tbb" | "tbh"
    ) || writes_pc(&d, &instr.operands)
        || skips(&d)
}

pub(crate) fn skips(d: &Decoded) -> bool {
    d.cond != crate::common::cond::Cond::Al && !decode::selects(d.base)
}

pub(crate) fn writes_pc(d: &Decoded, ops: &[Operand]) -> bool {
    let is_pc = |o: Option<&Operand>| matches!(o, Some(Operand::Reg(g)) if g.n == PC);
    match d.base {
        "pop" => matches!(ops.first(), Some(Operand::Regs(regs)) if regs.iter().any(|g| g.n == PC)),
        b if b.starts_with("ldm") => {
            matches!(ops.get(1), Some(Operand::Regs(regs)) if regs.iter().any(|g| g.n == PC))
        }
        "cmp" | "cmn" | "tst" | "teq" => false,
        b if b.starts_with("st") || b == "push" => false,
        _ => is_pc(ops.first()),
    }
}

// The slot of the thread pointer, in a program with threads.
pub(crate) const THREAD: u16 = 32;

pub(crate) fn slots() -> Vec<Slot> {
    let mut slots = crate::a64::lower::slots(Isa::A64, false, false);
    let roles = |n: u8| -> Option<&'static str> {
        Some(match n {
            0 => "return value / 1st argument",
            1 => "2nd argument",
            2 => "3rd argument",
            3 => "4th argument",
            7 => "syscall number",
            11 => "frame pointer",
            14 => "return address",
            _ => return None,
        })
    };
    // A64's x15 to x30 and the x13 slot go unused: A32 has 15 registers and sp sits in A64's.
    for n in (0..13u8).chain([14]) {
        slots[2 * n as usize] = Slot {
            name: format!("r{n}"),
            kind: SlotKind::Register,
            role: roles(n),
        };
        slots[2 * n as usize + 1].name = format!("r{n}_hi");
    }
    for w in 0..FIRST_TEMP - VECTORS {
        slots[(VECTORS + w) as usize].name = format!("d{}_{}", w / 2, w % 2);
    }
    slots[vfp::FPSCR as usize].name = "fpscr".into();
    slots[dsp::GREATER as usize].name = "ge".into();
    slots[dsp::STICKY as usize].name = "q".into();
    slots[THREAD as usize].name = "tpidruro".into();
    debug_assert_eq!(slots[NZCV as usize].name, "n");
    debug_assert_eq!(slots[FIRST_TEMP as usize].kind, SlotKind::Temp);
    debug_assert_eq!(slots.len(), LAST_TEMP as usize + 1);
    slots
}

#[cfg(test)]
mod tests;
