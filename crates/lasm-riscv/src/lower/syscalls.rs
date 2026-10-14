use lasm_ir::{Block, Op, Reg, Value};

pub(crate) fn narrow_syscalls(block: &mut Block) {
    // The runtime's handlers read only their own arguments, so the rest need no sync.
    let mut number = None;
    for op in &mut block.ops {
        if let Op::Syscall { reads, writes } = op
            && let Some(n) = number
        {
            let (args, result) = match n {
                64 => (3, true),
                93 | 0x1000 => (1, false),
                214 => (1, true),
                0x1001 | 215 => (2, true),
                226 | 453 => (3, true),
                216 => (5, true),
                222 => (6, true),
                0x1002..=0x1004 => (4, false),
                _ => continue,
            };
            *reads = (10..10 + args).chain([17]).map(Reg).collect();
            if !result {
                writes.clear();
            }
        }
        if op.writes().contains(&Reg(17)) {
            number = match op {
                Op::Mov {
                    src: Value::Imm(n), ..
                } => Some(*n),
                _ => None,
            };
        }
    }
}
