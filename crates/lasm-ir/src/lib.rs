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
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Reg(pub u8);

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Value {
    Reg(Reg),
    Imm(u32),
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum BinOp {
    Add,
    Sub,
    And,
    Or,
    Xor,
    Sll,
    Srl,
    Sra,
    Slt,
    Sltu,
    Mul,
    Mulh,
    Mulhsu,
    Mulhu,
    Div,
    Divu,
    Rem,
    Remu,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Cond {
    Eq,
    Ne,
    Lt,
    Ge,
    Ltu,
    Geu,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum Op {
    Mov {
        dst: Reg,
        src: Value,
    },
    Bin {
        op: BinOp,
        dst: Reg,
        a: Value,
        b: Value,
    },
    Load {
        dst: Reg,
        base: Reg,
        offset: i32,
        size: u8,
        signed: bool,
    },
    Store {
        src: Value,
        base: Reg,
        offset: i32,
        size: u8,
    },
    Syscall,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum Terminator {
    Jump(Addr),
    Branch {
        cond: Cond,
        a: Value,
        b: Value,
        target: Addr,
        fallthrough: Addr,
    },
    /// `link` is written after the target is read, so `jalr ra, 0(ra)` still jumps to the old `ra`.
    JumpIndirect {
        base: Reg,
        offset: i32,
        link: Option<(Reg, Addr)>,
    },
    Next(Addr),
    EndOfText,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Block {
    pub addr: Addr,
    pub ops: Vec<Op>,
    pub term: Terminator,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Program {
    pub arch: Arch,
    pub entry: Addr,
    pub data: Vec<u8>,
    pub bss_size: u32,
    pub blocks: Vec<Block>,
}
