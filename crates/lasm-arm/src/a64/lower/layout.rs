use std::collections::{HashMap, HashSet};

use lasm_asm::data::data_directive;
use lasm_asm::image::{Image, Symbols};
use lasm_asm::labels::{alias, resolve_aliases};
use lasm_asm::sections::{Section, Sections};
use lasm_asm::{or_next, threads};
use lasm_ir::{Addr, Diagnostic, TEXT_BASE};

use super::END_OF_TEXT;
use super::data::DIALECT;
use super::extension::plain;
use crate::a64::parser::{Arg, Expr, Instruction, Item, ItemKind, Operand};
use crate::common::Isa;

pub(crate) struct Layout {
    pub(crate) symbols: HashMap<String, Addr>,
    pub(crate) block_starts: HashSet<Addr>,
    pub(crate) addresses: Vec<Addr>,
    pub(crate) end: Addr,
    pub(crate) constants: Addr,
}

pub(crate) fn layout(items: &[Item], isa: Isa, sizes: Option<&[u32]>) -> (Layout, Vec<Diagnostic>) {
    let mut problems = Vec::new();
    let mut symbols = Symbols::default();
    let mut waiting = Vec::new();
    let mut addresses = Vec::with_capacity(items.len());
    let mut block_starts = HashSet::new();
    let mut image = Image::default();
    let mut sections = Sections::new();
    let mut pc = TEXT_BASE;
    let zero = &|_: &_| Ok(0);
    let (mut places, wrong) = image.constants(&DIALECT, items, zero);
    problems.extend(wrong);
    let constants = image.end();
    let mut aliases = Vec::new();

    for (index, item) in items.iter().enumerate() {
        if or_next!(problems, sections.apply(item)) {
            continue;
        }
        let section = sections.current;
        let native = sizes.filter(|_| section == Section::Text);
        if native.is_some() {
            pc = image.end();
        }
        addresses.resize(index, pc);
        addresses.push(pc);
        if section == Section::Drop {
            continue;
        }
        if let Some(found) = or_next!(problems, alias(item)) {
            aliases.push(found);
            continue;
        }
        match &item.kind {
            ItemKind::Label(name) => {
                let defined = match section {
                    Section::Text => symbols.define(item, name, pc),
                    Section::Bss => symbols.define_bss(item, name, image.bss),
                    Section::Rodata => symbols.define(item, name, places.next().unwrap_or(0)),
                    _ => symbols.define(item, name, image.end()),
                };
                or_next!(problems, defined);
                if section == Section::Text {
                    waiting.push(pc);
                }
            }
            ItemKind::Directive { name, args } => {
                if let Some((label, start)) = or_next!(problems, image.common(item, name, args)) {
                    or_next!(problems, symbols.define_bss(item, label, start));
                    continue;
                }
                let line = (item, name.as_str(), args.as_slice());
                let done = match native {
                    Some(sizes) => {
                        if crate::a32::native::is_data(name) {
                            waiting.clear();
                        }
                        native_directive(line, &mut image.data, sizes[index], zero)
                    }
                    None => image.directive(&DIALECT, section, line, zero),
                };
                or_next!(problems, done);
            }
            ItemKind::Instr(instr) => {
                block_starts.extend(waiting.drain(..));
                let bytes = sizes.map_or(4, |s| s[index]);
                if ends_block(instr, isa) {
                    block_starts.insert(pc + bytes);
                }
                pc += bytes;
                if native.is_some() {
                    image.data.resize(image.data.len() + bytes as usize, 0);
                }
            }
        }
    }

    addresses.resize(items.len() + 1, pc);
    block_starts.extend(waiting);
    let calls = |i: &Instruction| is_system_call(i, isa);
    block_starts.extend(threads::calls(items, &addresses, asks(items, isa), calls));
    image.align_bss();
    let mut symbols = symbols.finish(image.end());
    problems.extend(resolve_aliases(aliases, &mut symbols, |symbols, e| {
        value(symbols, e, isa)
    }));
    let layout = Layout {
        symbols,
        block_starts,
        addresses,
        end: image.end() + image.bss,
        constants,
    };
    (layout, problems)
}

pub(crate) fn value(symbols: &HashMap<String, Addr>, e: &Expr, isa: Isa) -> Result<i64, String> {
    let sum = (e.sum(symbols)).map_err(|name| format!("undefined symbol `{name}`"))?;
    // A32 addresses are 32 bits, so a difference of them wraps.
    let wraps = isa == Isa::A32 && e.sym.is_some() && e.minus.is_some();
    Ok(if wraps { i64::from(sum as i32) } else { sum } >> e.shift)
}

pub(crate) fn native_directive(
    (item, name, args): (&Item, &str, &[Arg]),
    data: &mut Vec<u8>,
    bytes: u32,
    resolve: &dyn Fn(&Expr) -> Result<i64, String>,
) -> Result<(), Diagnostic> {
    if matches!(name, ".align" | ".balign" | ".p2align") {
        data.resize(data.len() + bytes as usize, 0);
        return Ok(());
    }
    data_directive(&DIALECT, item, name, args, data, resolve)
}

pub(crate) fn asks(items: &[Item], isa: Isa) -> bool {
    // rt_sigaction and clone, and on A32 fork and vfork too.
    let (register, numbers): (u8, &[i64]) = match isa {
        Isa::A64 => (8, &[134, 220]),
        Isa::A32 => (7, &[2, 120, 174, 190]),
    };
    let names = |i: &Instruction| {
        let holds = |op: &Operand| matches!(op, Operand::Reg(r) if r.n == register);
        let number = |op: &Operand| matches!(op, Operand::Imm(n) if numbers.contains(n));
        i.operands.iter().any(holds) && i.operands.iter().any(number)
    };
    let ends = |i: &Instruction| i.mnemonic == END_OF_TEXT;
    threads::asks(items, ends, |i| is_system_call(i, isa), names)
}

pub(crate) fn is_system_call(instr: &Instruction, isa: Isa) -> bool {
    matches!(crate::reads::base(instr, isa).0, "svc" | "swi")
}

pub(crate) fn synchronizes(instr: &Instruction, isa: Isa) -> bool {
    // On A32 a system call flushes too.
    let (name, _) = crate::reads::base(instr, isa);
    name == "isb" || isa == Isa::A32 && matches!(name, "svc" | "swi")
}

pub(crate) fn ends_block(instr: &Instruction, isa: Isa) -> bool {
    let mnemonic = instr.mnemonic.as_str();
    if isa == Isa::A32 {
        return mnemonic == END_OF_TEXT || crate::a32::ends_block(instr);
    }
    let mnemonic = plain(mnemonic);
    mnemonic == END_OF_TEXT
        || mnemonic.starts_with("b.")
        || super::copy::parse(mnemonic).is_some_and(|(_, stage, _)| stage > 0)
        || matches!(
            mnemonic,
            "b" | "bl" | "br" | "blr" | "ret" | "cbz" | "cbnz" | "tbz" | "tbnz"
        )
}
