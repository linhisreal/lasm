use lasm_asm::threads;
use lasm_ir::Addr;

use super::END_OF_TEXT;
use super::layout::{Layout, ends_block};
use crate::parser::{Instruction, Item, ItemKind, Operand};

pub(crate) fn instruction_symbols(instr: &mut Instruction) -> Vec<(usize, &mut String)> {
    instr
        .operands
        .iter_mut()
        .enumerate()
        .filter_map(|(position, operand)| match operand {
            Operand::Sym(name, _)
            | Operand::Hi(name, _)
            | Operand::Lo(name, _)
            | Operand::PcrelHi(name, _)
            | Operand::PcrelLo(name) => Some((position, name)),
            Operand::Mem { offset, .. } => match offset.as_mut() {
                Operand::Lo(name, _) | Operand::Sym(name, _) | Operand::PcrelLo(name) => {
                    Some((position, name))
                }
                _ => None,
            },
            _ => None,
        })
        .collect()
}

pub(crate) fn named(operand: &Operand) -> Option<(&String, i64)> {
    match operand {
        Operand::Sym(name, offset)
        | Operand::Hi(name, offset)
        | Operand::Lo(name, offset)
        | Operand::PcrelHi(name, offset) => Some((name, *offset)),
        Operand::Mem { offset, .. } => named(offset),
        _ => None,
    }
}

pub(crate) fn is_system_call(i: &Instruction) -> bool {
    i.mnemonic == "ecall"
}

pub(crate) fn asks(items: &[Item]) -> bool {
    // rt_sigaction and clone, in a7.
    let names = |i: &Instruction| {
        i.operands.contains(&Operand::Reg(17))
            && (i.operands.iter()).any(|op| matches!(op, Operand::Imm(134 | 220)))
    };
    threads::asks(items, |i| i.mnemonic == END_OF_TEXT, is_system_call, names)
}

pub(crate) fn taken(items: &[Item], layout: &Layout) -> Vec<Addr> {
    // A label named other than as a jump or branch target may be reached through a register.
    let mut taken: Vec<Addr> = Vec::new();
    let mut take = |(name, offset): (&String, i64)| {
        let at = layout
            .symbols
            .get(name)
            .map(|at| at.wrapping_add(offset as u32));
        taken.extend(at.filter(|&at| layout.is_code(at)));
    };
    for item in items {
        match &item.kind {
            ItemKind::Directive { args, .. } => lasm_asm::named(args).for_each(&mut take),
            ItemKind::Instr(Instruction {
                mnemonic, operands, ..
            }) => {
                let jumps = ends_block(mnemonic);
                (operands.iter())
                    .filter(|o| !(jumps && matches!(o, Operand::Sym(..))))
                    .filter_map(named)
                    .for_each(&mut take);
            }
            ItemKind::Label(_) => {}
        }
    }
    taken.extend(threads::calls(
        items,
        &layout.pcs,
        asks(items),
        is_system_call,
    ));
    taken.sort_unstable();
    taken.dedup();
    taken
}

pub(crate) fn chosen(name: &str, choose: &str, chosen: &str) -> Vec<Item> {
    let text = format!(
        ".text\n.balign 4\n{name}: la t0, {chosen}\nlw t0, 0(t0)\njr t0\n\
         __lasm_call_{choose}: addi sp, sp, -16\nsw ra, 12(sp)\ncall {choose}\n\
         la a1, {chosen}\nsw a0, 0(a1)\nlw ra, 12(sp)\naddi sp, sp, 16\nret\n\
         .data\n.balign 4\n{chosen}: .word 0\n\
         .section .preinit_array.0\n.word __lasm_call_{choose}\n"
    );
    crate::parser::parse(&text).expect("a resolver's code parses")
}
