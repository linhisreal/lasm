use lasm_ir::{Block, Op, Reg, Value};

// With the number in a7 known, a syscall reads only its own arguments, and the ones that
// return nothing leave a0 alone; the runtime's handlers ignore the other argument slots.
pub(crate) fn narrow_syscalls(block: &mut Block) {
    let mut number = None;
    for op in &mut block.ops {
        if let Op::Syscall { reads, writes } = op
            && let Some(n) = number
        {
            let (args, result) = match n {
                64 => (3, true),
                93 | 0x1000 => (1, false),
                0x1001 => (2, true),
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
