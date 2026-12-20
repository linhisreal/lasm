use lasm_ir::{Block, Op, Reg, Value};

use super::{X8, xlo};
use crate::common::Isa;

pub(crate) fn narrow_syscalls(block: &mut Block, isa: Isa) {
    // A32 Linux numbers its calls apart from A64, and keeps the number in r7.
    let (number_slot, write, exits): (Reg, u32, &[u32]) = match isa {
        Isa::A64 => (Reg(X8), 64, &[93, 94]),
        Isa::A32 => (xlo(7), 4, &[1, 248]),
    };
    let mut number = None;
    for op in &mut block.ops {
        if let Op::Syscall { reads, writes } = op
            && let Some(n) = number
        {
            let (args, result) = match n {
                n if n == write => (3, true),
                n if exits.contains(&n) => (1, false),
                0x1000 => (1, false),
                0x1001 => (2, true),
                0x1002..=0x1004 => (4, false),
                _ => continue,
            };
            // The runtime's handlers read only their own arguments, so the rest need no sync.
            *reads = match isa {
                Isa::A64 => (0..args)
                    .map(xlo)
                    .chain([Reg(X8), Reg(X8 + 1)])
                    // The runtime refuses a pointer that isn't an address.
                    .chain((n == write).then_some(Reg(xlo(1).0 + 1)))
                    .collect(),
                Isa::A32 => (0..args).map(xlo).chain([number_slot]).collect(),
            };
            if !result {
                writes.clear();
            }
        }
        if op.writes().contains(&number_slot) {
            number = match op {
                Op::Mov {
                    src: Value::Imm(n), ..
                } => Some(*n),
                _ => None,
            };
        }
    }
}
