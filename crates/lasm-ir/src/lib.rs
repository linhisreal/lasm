mod calc;
pub mod check;
mod float;
mod op;
pub mod opt;
mod program;
mod protects;
mod simd;
mod tag;
mod wide;

pub use float::FloatOp;
pub use op::{BinOp, Block, Cond, MAX_SLOTS, Op, Reg, Terminator, Value};
pub use program::{Access, Program, Rewrites, Slot, SlotKind, Source, source_text};
pub use protects::protects;
pub use simd::SimdOp;
pub use tag::TagOp;
pub use wide::WideOp;

#[derive(Debug, Clone, PartialEq, Eq, thiserror::Error)]
#[error("{line}:{col}: {message}")]
pub struct Diagnostic {
    pub line: u32,
    pub col: u32,
    pub message: String,
    /// What to write instead, when the frontend knows.
    pub help: Option<String>,
}

impl Diagnostic {
    pub fn new(line: u32, col: u32, message: impl Into<String>) -> Self {
        Self {
            line,
            col,
            message: message.into(),
            help: None,
        }
    }

    pub fn with_help(mut self, help: impl Into<String>) -> Self {
        self.help = Some(help.into());
        self
    }
}

/// A build reports at most this many problems.
pub const MAX_PROBLEMS: usize = 20;

pub type Addr = u32;

pub const TEXT_BASE: Addr = 0x8000_0000;
pub const DATA_BASE: Addr = 0x1000;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Arch {
    Riscv32,
    X86_64,
    Aarch64,
    Arm,
}
