use lasm_ir::{Block, Op, Reg, Value};

use super::{X8, xlo};

// The runtime's handlers read only their own arguments, so the rest need no sync.
pub(crate) fn narrow_syscalls(block: &mut Block) {
    let mut number = None;
    for op in &mut block.ops {
        if let Op::Syscall { reads, writes } = op
            && let Some(n) = number
        {
            let (args, result) = match n {
                64 => (3, true),
                93 | 94 | 0x1000 => (1, false),
                0x1001 => (2, true),
                0x1002..=0x1004 => (4, false),
                _ => continue,
            };
            *reads = (0..args).map(xlo).chain([Reg(X8), Reg(X8 + 1)]).collect();
            if !result {
                writes.clear();
            }
        }
        if op.writes().contains(&Reg(X8)) {
            number = match op {
                Op::Mov {
                    src: Value::Imm(n), ..
                } => Some(*n),
                _ => None,
            };
        }
    }
}
