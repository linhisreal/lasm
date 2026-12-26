use lasm_asm::ItemKind;

use crate::a32::native::Line;
use crate::a64::parser::{Instruction, Operand};
use crate::common::Isa;
use crate::reads::base;

const EXECUTE: i64 = 4;
const ASKS: [&str; 3] = ["mmap", "mmap64", "mprotect"];

pub(crate) fn rewrites(lines: &[Line], isa: Isa) -> bool {
    // `mmap` and `mprotect`, whose third argument says what the memory is for.
    let (number, calls) = match isa {
        Isa::A64 => (8, [222, 226]),
        Isa::A32 => (7, [192, 125]),
    };
    // A wrapper takes the number as an argument, so it is somewhere else in the program.
    let named = || {
        lines.iter().any(|l| match l.kind {
            ItemKind::Instr(i) => constant(i, isa).is_some_and(|(_, n)| calls.contains(&n)),
            _ => false,
        })
    };
    let mut inside = false;
    lines.iter().enumerate().any(|(at, line)| {
        let i = match line.kind {
            ItemKind::Instr(i) => i,
            ItemKind::Label(name) => {
                // In the C functions themselves the callers say.
                inside = ASKS.contains(&name.as_str()) || inside && name.starts_with('.');
                return false;
            }
            ItemKind::Directive { .. } => return false,
        };
        let asks =
            |o: &Operand| matches!(o, Operand::Sym(name, 0) if ASKS.contains(&name.as_str()));
        let called = matches!(base(i, isa).0, "svc" | "swi")
            && !inside
            && value(lines, at, number, isa).map_or_else(named, |n| calls.contains(&n));
        (called || i.operands.iter().any(asks))
            && value(lines, at, 2, isa).is_none_or(|n| n & EXECUTE != 0)
    })
}

fn constant(i: &Instruction, isa: Isa) -> Option<(u8, i64)> {
    match (base(i, isa), i.operands.as_slice()) {
        (("mov" | "movz" | "movw" | "ldr", true), [Operand::Reg(g), Operand::Imm(n)]) => {
            Some((g.n, *n))
        }
        _ => None,
    }
}

fn value(lines: &[Line], at: usize, n: u8, isa: Isa) -> Option<i64> {
    for line in lines[..at].iter().rev() {
        let i = match line.kind {
            ItemKind::Instr(i) => i,
            ItemKind::Label(_) => return None,
            ItemKind::Directive { .. } => continue,
        };
        let (name, _) = base(i, isa);
        if let Some((_, value)) = constant(i, isa).filter(|(to, _)| *to == n) {
            return Some(value);
        }
        // A system call leaves every register but the first alone.
        let ends = matches!(name, "b" | "br" | "ret" | "bl" | "blr" | "bx" | "blx");
        let names = |o: &Operand| match o {
            Operand::Reg(g) => g.n == n,
            Operand::Regs(regs) => regs.iter().any(|g| g.n == n),
            _ => false,
        };
        if ends || !matches!(name, "svc" | "swi") && i.operands.iter().any(names) {
            return None;
        }
    }
    None
}
