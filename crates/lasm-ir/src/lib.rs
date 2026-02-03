pub mod check;
pub mod opt;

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

#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, PartialOrd, Ord)]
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
/// `DivU`/`DivS` take a 128-bit dividend (low word first), `[dlo, dhi]` and the quotient width
/// in bits, write `[qlo, qhi, rlo, rhi]`, and trap on a zero divisor or a quotient that doesn't
/// fit that width.
/// The shifts and rotates take `[lo, hi, amount, bits]` and write `[lo, hi]`.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum WideOp {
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
/// `Integral` takes `[a..]` and writes `a` rounded to an integral float.
/// `Widen` turns a 32-bit float into a 64-bit one and `Narrow` a 64-bit float into a 32-bit one.
/// `Fma` takes `[a.., b.., c.., neg]` and writes `a * b + c` rounded once; bit 0 of `neg` negates
/// the product and bit 1 negates `c`. A NaN result keeps the first NaN of `a`, `b`, `c` unnegated.
/// `Recip` and `RecipSqrt` take a 32-bit `[a]` and are `rcpss` and `rsqrtss`: `1/a` or `1/sqrt(a)` at
/// the middle of `a`'s top 11 or 10 fraction bits, rounded to 12 fraction bits, a zero or subnormal
/// `a` giving infinity and a subnormal result zero. They ignore the control word and raise nothing.
///
/// Every operation takes an optional last argument, the control word, which `Integral` needs:
/// bits 0-1 the rounding mode (0 to nearest even, 1 down, 2 up, 3 toward zero), bit 2 flushes
/// tiny results to zero, bit 3 reads subnormal operands as zero, bit 4 makes `Compare` signal on
/// any NaN, bit 5 keeps `Integral` from raising inexact, bit 7 rounds to nearest with ties away
/// from zero in place of bits 0-1, and bits 8-13 unmask the invalid,
/// denormal, divide-by-zero, overflow, underflow and inexact exceptions. With it, an operation
/// writes one more word, the exceptions it raised in bits 0-5 in that order, and stops the
/// program with "lasm: floating-point exception" if one of them is unmasked. Without it, it
/// rounds to nearest even with everything masked.
///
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
    Fma,
    Recip,
    RecipSqrt,
}

impl FloatOp {
    /// How many argument words come before the optional control word, for operands `bits` wide.
    pub fn operands(self, bits: u8) -> usize {
        let w = if bits == 64 { 2 } else { 1 };
        match self {
            FloatOp::Sqrt
            | FloatOp::Widen
            | FloatOp::Narrow
            | FloatOp::Integral
            | FloatOp::Recip
            | FloatOp::RecipSqrt => w,
            FloatOp::FromInt => 3,
            FloatOp::Truncate | FloatOp::Round => w + 1,
            FloatOp::Fma => 3 * w + 1,
            _ => 2 * w,
        }
    }
}

/// Integer operations on a 128-bit vector held in four words, low word first, split into
/// elements of `Op::Simd::bits`. Unless noted, an operation takes `[a0..a3, b0..b3]`, works
/// element by element, and writes four words.
///
/// - `Add`, `Sub` wrap; `AddS`, `SubS` saturate signed and `AddU`, `SubU` unsigned.
/// - `MulLo`, `MulHi`, `MulHiU` keep the low half, the signed or the unsigned high half.
///   `MulHrs` is `pmulhrsw`. `MulWide` and `MulWideS` multiply elements 0 and 2 into two
///   64-bit products. `MaddWd` is `pmaddwd` and `MaddUbs` is `pmaddubsw`.
/// - `Eq` and `Gt` (signed) give all ones or zero. `Min`, `Max` are signed, `MinU`, `MaxU`
///   unsigned. `Abs` takes `[a..]`. `Sign` is `psign`. `Avg` rounds up. `Sad` is `psadbw`.
/// - `Shl`, `Shr`, `Sar` take `[a.., countlo, counthi]`; a count of `bits` or more clears the
///   element, or fills it with the sign. `ShlV`, `ShrV`, `SarV` take one count per element of `b`.
/// - `ShlBytes`, `ShrBytes` take `[a.., n]` and shift the whole vector by `n` bytes.
/// - `PackS`, `PackU` narrow the elements of `a` then `b` to half width with signed or unsigned
///   saturation. `UnpackLo`, `UnpackHi` interleave the low or high halves of `a` and `b`.
/// - `ShuffleBytes` is `pshufb`. `AlignRight` takes `[a.., b.., n]` and is `palignr`.
///   `ShuffleLow`, `ShuffleHigh` take `[a.., imm]` and are `pshuflw`, `pshufhw`.
/// - `HAdd`, `HSub` add or subtract adjacent pairs of `a` then `b`; `HAddS`, `HSubS` saturate.
/// - `MoveMask` takes `[a..]` and writes one word of sign bits.
/// - `ExtendS`, `ExtendU` take `[a.., tobits, first]` and widen elements from `first` on.
/// - `Blend` takes `[a.., b.., mask]` and picks `b` where the mask bit is set; `BlendV` picks
///   `b` where the element of a third vector `[.., m..]` is negative.
/// - `PermuteV` takes `[a.., c..]` and picks elements of `a` by `c` (`vpermilps`, `vpermilpd`).
///   `Permute8` takes eight words of `a` and of `c` and writes eight (`vpermd`).
/// - `Insert` takes `[a.., lo, hi, index]`; `Extract` takes `[a.., index]` and writes `[lo, hi]`.
/// - `Test` takes `[a.., b..]` (four or eight words each) and writes `2 * ZF + CF` as `ptest`
///   sets them; with `bits` 32 or 64 only sign bits count, as `vtestps`, `vtestpd`.
/// - `MinPos` is `phminposuw`.
/// - `MpSad` takes `[a.., b.., imm]` and is `mpsadbw` on one 128-bit lane: bits 0-1 of `imm` pick
///   the dword of `b`, bit 2 the byte offset into `a`.
/// - `CmpStr` is `pcmpestri`, `pcmpestrm`, `pcmpistri` and `pcmpistrm` with `bits` 8 or 16. It
///   takes `[a.., b.., la, lb, imm]`: `la`, `lb` are the explicit lengths as signed words, unless
///   bit 8 of `imm` asks for null-terminated ones. It writes `[mask0..mask3, index, flags]`, with
///   CF in bit 0 of `flags`, ZF in bit 1, SF in bit 2 and OF in bit 3.
/// - `AesEnc`, `AesEncLast`, `AesDec`, `AesDecLast` take `[state.., key..]` and are one AES
///   round as `aesenc` and friends do it. `AesImc` takes `[a..]` and is `aesimc`; `AesKeyGen`
///   takes `[a.., rcon]` and is `aeskeygenassist`.
/// - `ClMul` takes `[a.., b.., imm]` and is `pclmulqdq`: bit 0 of `imm` picks the quadword of
///   `a`, bit 4 that of `b`.
/// - `Crc` takes `[crc, lo, hi]` and writes one word: `crc` updated with the low `bits` of
///   `[lo, hi]` by CRC-32C, as `crc32` does.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum SimdOp {
    Add,
    Sub,
    AddS,
    SubS,
    AddU,
    SubU,
    MulLo,
    MulHi,
    MulHiU,
    MulHrs,
    MulWide,
    MulWideS,
    MaddWd,
    MaddUbs,
    Eq,
    Gt,
    Min,
    Max,
    MinU,
    MaxU,
    Abs,
    Sign,
    Avg,
    Sad,
    Shl,
    Shr,
    Sar,
    ShlV,
    ShrV,
    SarV,
    ShlBytes,
    ShrBytes,
    PackS,
    PackU,
    UnpackLo,
    UnpackHi,
    ShuffleBytes,
    AlignRight,
    ShuffleLow,
    ShuffleHigh,
    HAdd,
    HSub,
    HAddS,
    HSubS,
    MoveMask,
    ExtendS,
    ExtendU,
    Blend,
    BlendV,
    PermuteV,
    Permute8,
    Insert,
    Extract,
    Test,
    MinPos,
    MpSad,
    CmpStr,
    AesEnc,
    AesEncLast,
    AesDec,
    AesDecLast,
    AesImc,
    AesKeyGen,
    ClMul,
    Crc,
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
    /// The runtime's syscall, which reads the `reads` slots and writes the `writes` slots.
    Syscall {
        reads: Vec<Reg>,
        writes: Vec<Reg>,
    },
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
    /// Integer lanes, done by the runtime's `Simd` module. See [`SimdOp`].
    Simd {
        op: SimdOp,
        bits: u8,
        dst: Vec<Reg>,
        args: Vec<Value>,
    },
    Trap(String),
    /// Microseconds since the program started, as `[lo, hi]`, from `rt.clock()`.
    Clock {
        dst: Vec<Reg>,
    },
    /// Leaves the block for `target` when `cond(a, b)` holds; the optimizer joins a fallthrough
    /// block into its predecessor this way.
    Exit {
        cond: Cond,
        a: Value,
        b: Value,
        target: Addr,
    },
    /// Marks where the ops of `Program::sources[n]` begin; does nothing when run.
    Source(u32),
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

fn regs(values: &[Value]) -> Vec<Reg> {
    values
        .iter()
        .filter_map(|v| match v {
            Value::Reg(r) => Some(*r),
            Value::Imm(_) => None,
        })
        .collect()
}

impl Op {
    /// The slots this op reads.
    pub fn reads(&self) -> Vec<Reg> {
        match self {
            Op::Mov { src, .. } => regs(&[*src]),
            Op::Bin { a, b, .. } | Op::Set { a, b, .. } | Op::Exit { a, b, .. } => regs(&[*a, *b]),
            Op::Load { base, .. } => vec![*base],
            Op::Store { src, base, .. } => [regs(&[*src]), vec![*base]].concat(),
            Op::Syscall { reads, .. } => reads.clone(),
            Op::Select {
                a,
                b,
                then,
                otherwise,
                ..
            } => regs(&[*a, *b, *then, *otherwise]),
            Op::Wide { args, .. } | Op::Float { args, .. } | Op::Simd { args, .. } => regs(args),
            Op::Trap(_) | Op::Clock { .. } | Op::Source(_) => Vec::new(),
        }
    }

    /// The slots this op writes.
    pub fn writes(&self) -> Vec<Reg> {
        match self {
            Op::Mov { dst, .. }
            | Op::Bin { dst, .. }
            | Op::Load { dst, .. }
            | Op::Set { dst, .. }
            | Op::Select { dst, .. } => vec![*dst],
            Op::Syscall { writes, .. } => writes.clone(),
            Op::Wide { dst, .. }
            | Op::Float { dst, .. }
            | Op::Simd { dst, .. }
            | Op::Clock { dst } => dst.clone(),
            Op::Store { .. } | Op::Trap(_) | Op::Exit { .. } | Op::Source(_) => Vec::new(),
        }
    }
}

impl Terminator {
    /// The slots this terminator reads; a link register it writes comes after.
    pub fn reads(&self) -> Vec<Reg> {
        match self {
            Terminator::Branch { a, b, .. } => regs(&[*a, *b]),
            Terminator::JumpIndirect { base, .. } => vec![*base],
            Terminator::Jump(_) | Terminator::Next(_) | Terminator::EndOfText => Vec::new(),
        }
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum SlotKind {
    /// Kept across blocks.
    Register,
    /// Written and read within one block.
    Temp,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Slot {
    pub name: String,
    pub kind: SlotKind,
}

/// A source instruction: its address, line (0 for built-in code), text and what it does.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Source {
    pub addr: Addr,
    pub line: u32,
    pub text: String,
    pub note: Option<String>,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Program {
    pub arch: Arch,
    pub entry: Addr,
    pub data: Vec<u8>,
    pub bss_size: u32,
    /// Addresses of read-only data inside the image; a store there traps.
    pub rodata: std::ops::Range<Addr>,
    pub blocks: Vec<Block>,
    /// Every slot the program may use, indexed by `Reg`.
    pub slots: Vec<Slot>,
    pub sources: Vec<Source>,
    /// Text labels in source order, numeric labels by their number.
    pub labels: Vec<(Addr, String)>,
    /// Text addresses the source names other than as a direct jump target, as in a jump table.
    pub taken: Vec<Addr>,
    /// The slot holding the exit code when the program returns to address 0.
    pub exit: Reg,
}

/// A source line as a comment shows it: trimmed, with runs of whitespace as one space.
pub fn source_text(line: &str) -> String {
    line.split_whitespace().collect::<Vec<_>>().join(" ")
}
