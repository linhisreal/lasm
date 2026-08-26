use std::collections::HashMap;

use crate::{Block, Op, Reg, Value};

const WRITE: u32 = 2;

/// Whether the program may take away its right to write to some memory. `number` holds a system
/// call's number, one of `calls` for `mmap` and `mprotect`, and `right` their third argument.
pub fn protects(blocks: &[Block], number: Reg, right: Reg, calls: &[u32]) -> bool {
    // A wrapper takes the number as an argument, so it is somewhere else in the program.
    let mut unknown = false;
    let mut named = false;
    for block in blocks {
        let mut known: HashMap<Reg, u32> = HashMap::new();
        for op in &block.ops {
            if matches!(op, Op::Syscall { .. }) {
                let limits = known.get(&right).is_none_or(|n| n & WRITE == 0);
                match known.get(&number) {
                    Some(n) if calls.contains(n) && limits => return true,
                    Some(_) => {}
                    None => unknown = true,
                }
            }
            for reg in op.writes() {
                known.remove(&reg);
            }
            if let Op::Mov {
                dst,
                src: Value::Imm(n),
            } = *op
            {
                known.insert(dst, n);
                named |= calls.contains(&n);
            }
        }
    }
    unknown && named
}
