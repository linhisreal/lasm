use crate::{Op, Program, Value};

// The number of the C library's own call for `fork`.
const FORK: u32 = 0xFF8;

pub fn forks(program: &Program) -> bool {
    let calls = |op: &Op| matches!(op, Op::Mov { src: Value::Imm(n), .. } if *n == FORK);
    program.blocks.iter().any(|b| b.ops.iter().any(calls))
}
