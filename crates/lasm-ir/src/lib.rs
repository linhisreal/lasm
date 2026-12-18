pub mod check;
mod float;
mod op;
pub mod opt;
mod program;
mod simd;
mod wide;

pub use float::FloatOp;
pub use op::{BinOp, Block, Cond, Op, Reg, Terminator, Value};
pub use program::{Program, Slot, SlotKind, Source, source_text};
pub use simd::SimdOp;
pub use wide::WideOp;

#[derive(Debug, Clone, PartialEq, Eq, thiserror::Error)]
#[error("{line}:{col}: {message}")]
pub struct Diagnostic {
    pub line: u32,
    pub col: u32,
    pub message: String,
}

impl Diagnostic {
    pub fn new(line: u32, col: u32, message: impl Into<String>) -> Self {
        Self {
            line,
            col,
            message: message.into(),
        }
    }
}

pub type Addr = u32;

pub const TEXT_BASE: Addr = 0x8000_0000;
pub const DATA_BASE: Addr = 0x1000;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Arch {
    Riscv32,
    X86_64,
}
