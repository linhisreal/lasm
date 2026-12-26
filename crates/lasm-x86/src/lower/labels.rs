use lasm_asm::threads;
use lasm_ir::Addr;

use super::layout::Layout;
use super::prelude::referenced_symbols;
use super::{END_OF_TEXT, RAX};
use crate::parser::{Arg, Expr, GOT_SLOT, Instruction, Item, ItemKind, Operand};

pub(crate) fn is_system_call(i: &Instruction) -> bool {
    matches!(i.mnemonic.as_str(), "syscall" | "int")
}

pub(crate) fn asks(items: &[Item]) -> bool {
    // rt_sigaction, clone, fork and vfork, and those of `int 0x80`.
    const NAMES: [i64; 8] = [13, 56, 57, 58, 2, 120, 174, 190];
    let names = |i: &Instruction| {
        let number = |op: &Operand| match op {
            Operand::Imm(e) => e.sym.is_none() && NAMES.contains(&e.offset),
            _ => false,
        };
        let holds = |op: &Operand| matches!(op, Operand::Reg(r) if r.slot == RAX);
        i.operands.iter().any(number)
            && (i.mnemonic.starts_with("push") || i.operands.iter().any(holds))
    };
    threads::asks(items, |i| i.mnemonic == END_OF_TEXT, is_system_call, names)
}

pub(crate) fn taken(items: &[Item], layout: &Layout) -> Vec<Addr> {
    // A label named other than as a jump or call target may be reached through a register.
    let mut taken: Vec<Addr> = items
        .iter()
        .flat_map(|item| referenced_symbols(item, false))
        .filter_map(|name| layout.symbols.get(name).copied())
        .filter(|&at| layout.is_code(at))
        .chain(threads::calls(
            items,
            &layout.pcs,
            asks(items),
            is_system_call,
        ))
        .collect();
    taken.sort_unstable();
    taken.dedup();
    taken
}

pub(crate) fn got(mut items: Vec<Item>) -> Vec<Item> {
    let mut slots: Vec<(String, u32)> = Vec::new();
    for item in &items {
        for name in referenced_symbols(item, true) {
            if name.ends_with(GOT_SLOT) && slots.iter().all(|(slot, _)| slot != name) {
                slots.push((name.clone(), item.line));
            }
        }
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
    if !slots.is_empty() {
        let eight = Expr {
            offset: 8,
            ..Expr::default()
        };
        add(0, directive(".data", Vec::new()));
        add(0, directive(".balign", vec![Arg::Expr(eight)]));
    }
    for (slot, line) in slots {
        let symbol = Expr {
            sym: Some(slot.trim_end_matches(GOT_SLOT).to_string()),
            ..Expr::default()
        };
        add(line, ItemKind::Label(slot));
        add(line, directive(".quad", vec![Arg::Expr(symbol)]));
    }
    items
}

pub(crate) fn instruction_symbols(instr: &mut Instruction) -> Vec<(usize, &mut String)> {
    instr
        .operands
        .iter_mut()
        .enumerate()
        .flat_map(|(position, operand)| {
            operand_symbols(operand)
                .into_iter()
                .map(move |n| (position, n))
        })
        .collect()
}

fn operand_symbols(operand: &mut Operand) -> Vec<&mut String> {
    let expr = match operand {
        Operand::Imm(e) | Operand::Target(e) => e,
        Operand::Mem(m) => &mut m.disp,
        Operand::Indirect(inner) => return operand_symbols(inner),
        Operand::Reg(_) => return Vec::new(),
    };
    expr.sym.iter_mut().chain(expr.minus.iter_mut()).collect()
}

pub(crate) fn chosen(name: &str, choose: &str, chosen: &str) -> Vec<Item> {
    let text = format!(
        ".att_syntax\n.text\n.balign 16\n{name}: jmp *{chosen}(%rip)\n\
         __lasm_call_{choose}: subq $8, %rsp\ncall {choose}\n\
         movq %rax, {chosen}(%rip)\naddq $8, %rsp\nret\n\
         .data\n.balign 8\n{chosen}: .quad 0\n\
         .section .preinit_array.0\n.quad __lasm_call_{choose}\n"
    );
    crate::parser::parse(&text).expect("a resolver's code parses")
}
