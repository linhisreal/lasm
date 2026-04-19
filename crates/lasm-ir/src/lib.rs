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
    Gt,
    Le,
    Gtu,
    Leu,
}

/// Operations on several 32-bit words at once, done by the runtime's `Int64` module.
///
/// `MulU`/`MulS` take `[alo, ahi, blo, bhi]` and write the 128-bit product, low word first.
/// `DivU`/`DivS` take a 128-bit dividend (low word first), `[dlo, dhi]` and the quotient width
/// in bits, write `[qlo, qhi, rlo, rhi]`, and trap on a zero divisor or a quotient that doesn't
/// fit that width.
/// The shifts and rotates take `[lo, hi, amount, bits]` and write `[lo, hi]`.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum WideOp {
    MulU,
    MulS,
    DivU,
    DivS,
    Shl,
    Shr,
    Sar,
    Rol,
    Ror,
}

/// IEEE float operations on bit patterns held in register words: a 64-bit float is two words,
/// low first, and a 32-bit float is one. `Op::Float::bits` is the width of the float operand.
/// `Add` through `Max` take `[a.., b..]`, `Sqrt` takes `[a..]`, and they write one float.
/// `Min` is `a < b ? a : b` and `Max` is `a > b ? a : b`, so an unordered pair gives `b`.
/// `Compare` takes `[a.., b..]` and writes one word: 0 greater, 1 less, 2 equal, 3 unordered.
/// `FromInt` takes `[lo, hi, intbits]`, a signed integer of that width, and writes a float.
/// `Truncate` and `Round` take `[a.., intbits]` and write `[lo, hi]`, a signed integer of that
/// width, zero-extended; NaN or a result out of range gives its most negative value.
/// `Integral` takes `[a.., mode]` and writes `a` rounded to an integral float.
/// `Widen` turns a 32-bit float into a 64-bit one and `Narrow` a 64-bit float into a 32-bit one.
///
/// `Add`, `Sub`, `Mul`, `Div`, `Sqrt`, `FromInt`, `Round` and `Narrow` take an optional last
/// argument, the rounding mode: 0 to nearest even (the default), 1 down, 2 up, 3 toward zero.
/// A NaN operand comes back quieted with its payload, the first one if both are NaN; an invalid
/// operation gives the default NaN (sign set, quiet bit only).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum FloatOp {
    Add,
    Sub,
    Mul,
    Div,
    Min,
    Max,
    Sqrt,
    Compare,
    FromInt,
    Truncate,
    Round,
    Integral,
    Widen,
    Narrow,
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
    Set {
        dst: Reg,
        cond: Cond,
        a: Value,
        b: Value,
    },
    Select {
        dst: Reg,
        cond: Cond,
        a: Value,
        b: Value,
        then: Value,
        otherwise: Value,
    },
    Wide {
        op: WideOp,
        dst: Vec<Reg>,
        args: Vec<Value>,
    },
    Float {
        op: FloatOp,
        bits: u8,
        dst: Vec<Reg>,
        args: Vec<Value>,
    },
    Trap(String),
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
