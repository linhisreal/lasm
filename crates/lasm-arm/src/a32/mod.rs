//! AArch32 (A32) assembly in GNU unified syntax, as `gcc -S` and `clang -S` write it.
//!
//! It shares the A64 parser and lowering: `rN` lives in the low slot of A64's `xN`, `sp` in
//! A64's `sp`, and the A32 instructions are lowered on the same helpers.

mod decode;
mod lower;
mod vfp;

use lasm_asm::sections::{Section, Sections};
use lasm_asm::{Arg, Item, ItemKind};
use lasm_ir::{Slot, SlotKind};

use crate::a64::lower::data::DIALECT;
use crate::a64::lower::{FIRST_TEMP, LAST_TEMP, NZCV, VECTORS};
use crate::a64::parser::{self, Instruction, Operand, PC};
use crate::common::Isa;
use decode::{Decoded, decode};

/// Compiles A32 assembly to lasm IR.
pub fn compile(src: &str) -> Result<lasm_ir::Program, lasm_ir::Diagnostic> {
    compile_report(src).map_err(|mut problems| problems.swap_remove(0))
}

/// Like `compile`, reporting every instruction that fails, up to `lasm_ir::MAX_PROBLEMS`.
pub fn compile_report(src: &str) -> Result<lasm_ir::Program, Vec<lasm_ir::Diagnostic>> {
    let items = parser::parse_as(src, Isa::A32).map_err(|d| vec![d])?;
    crate::a64::lower::lower(pools(items), src, Isa::A32)
}

/// Moves data written in .text, such as literal pools, into .rodata with the labels and
/// alignment just before it, since text addresses have no memory behind them.
fn pools(items: Vec<parser::Item>) -> Vec<parser::Item> {
    let data = |name: &str| {
        DIALECT.widths.iter().any(|(w, _)| *w == name)
            || matches!(
                name,
                ".ascii"
                    | ".asciz"
                    | ".string"
                    | ".space"
                    | ".zero"
                    | ".skip"
                    | ".float"
                    | ".single"
                    | ".double"
            )
    };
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
    let mut pending = Vec::new();
    let mut moved = false;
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
            ItemKind::Label(_) => pending.push(item),
            ItemKind::Directive { name, .. }
                if matches!(name.as_str(), ".align" | ".balign" | ".p2align") =>
            {
                pending.push(item)
            }
            ItemKind::Directive { name, .. } if data(name) => {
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

/// Whether floats go in core registers: the build attribute says so, or no VFP register is used.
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

/// How many directives in `src` do nothing, for the build-error footer; 0 if it doesn't parse.
pub fn ignored_directives(src: &str) -> usize {
    parser::parse_as(src, Isa::A32).map_or(0, |items| crate::a64::lower::ignored(&items))
}

/// Cleans a compiled program with the IR passes in `lasm_ir::opt`.
pub fn optimize(program: &mut lasm_ir::Program) {
    lasm_ir::opt::run(program);
}

pub(crate) fn is_call(mnemonic: &str) -> bool {
    decode(mnemonic).is_some_and(|d| matches!(d.base, "bl" | "blx"))
}

/// Whether `instr` leaves its block: a branch, a write to `pc`, or a conditional instruction
/// that skips itself by leaving for the next one.
pub(crate) fn ends_block(instr: &Instruction) -> bool {
    let Some(d) = decode(&instr.mnemonic) else {
        return false;
    };
    matches!(d.base, "b" | "bl" | "bx" | "blx") || writes_pc(&d, &instr.operands) || skips(&d)
}

/// A conditional instruction that can't run as selects, so it leaves early when the test fails.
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

pub(crate) fn slots() -> Vec<Slot> {
    let mut slots = crate::a64::lower::slots(Isa::A64);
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
    debug_assert_eq!(slots[NZCV as usize].name, "n");
    debug_assert_eq!(slots[FIRST_TEMP as usize].kind, SlotKind::Temp);
    debug_assert_eq!(slots.len(), LAST_TEMP as usize + 1);
    slots
}

#[cfg(test)]
mod tests;
