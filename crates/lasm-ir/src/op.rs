use std::slice;

use crate::{Addr, FloatOp, SimdOp, TagOp, WideOp};

/// Slot numbers are below this.
pub const MAX_SLOTS: usize = 1024;

#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, PartialOrd, Ord)]
pub struct Reg(pub u16);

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
    /// Leading zeros of `a`, 32 for zero; `b` is ignored, as for `Ctz` and `Bswap`.
    Clz,
    /// Trailing zeros of `a`, 32 for zero.
    Ctz,
    /// `a` with its four bytes reversed.
    Bswap,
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
    /// A load that happens only where `when` isn't zero, and gives 0 otherwise.
    LoadIf {
        when: Value,
        dst: Reg,
        base: Reg,
        offset: i32,
        size: u8,
        signed: bool,
    },
    /// A store that happens only where `when` isn't zero.
    StoreIf {
        when: Value,
        src: Value,
        base: Reg,
        offset: i32,
        size: u8,
    },
    /// 1 if `size` bytes there can be loaded, else 0; never traps.
    Probe {
        dst: Reg,
        base: Reg,
        offset: i32,
        size: u8,
    },
    /// The runtime's syscall, which reads the `reads` slots and writes the `writes` slots.
    Syscall {
        reads: Vec<Reg>,
        writes: Vec<Reg>,
    },
    /// The machine instruction `code`, run by the runtime on the slots it names. What it uses
    /// besides these stays in the runtime.
    Interpret {
        code: u32,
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
    /// Stops the program with `message` unless `value & mask` is `is`.
    Require {
        value: Value,
        mask: u32,
        is: u32,
        message: String,
    },
    /// Stops the program unless bits 55:32 of a 64-bit address are zero. `args` is the base's two
    /// words, the two of an offset, and how far left the offset is shifted; `name` is the register
    /// to name.
    Pointer {
        name: String,
        args: [Value; 5],
    },
    /// Memory tags, kept by the runtime's `Tags` module. See [`TagOp`].
    Tag {
        op: TagOp,
        dst: Vec<Reg>,
        args: Vec<Value>,
    },
    /// A call to `name` in the runtime's `Guards` module, a stack of return addresses beside the
    /// ordinary one and the switch for checks on where jumps land.
    Guard {
        name: &'static str,
        dst: Vec<Reg>,
        args: Vec<Value>,
    },
    /// A call to `name` in the runtime's `Extended` module, a stack of eight 80-bit floats.
    Extended {
        name: &'static str,
        dst: Vec<Reg>,
        args: Vec<Value>,
    },
    /// A call to `name` in the runtime's `Vector` unit. It may read and write memory.
    Vector {
        name: String,
        dst: Vec<Reg>,
        args: Vec<Value>,
    },
    Trap(String),
    /// Microseconds since the program started, as `[lo, hi]`, from `rt.clock()`.
    Clock {
        dst: Vec<Reg>,
    },
    /// 64 random bits as `[lo, hi]`, from `rt.random()`.
    Random {
        dst: Vec<Reg>,
    },
    /// Leaves the block for `target` when `cond(a, b)` holds; a joined fallthrough ends this way.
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

impl Block {
    /// Where the exits inside this block go.
    pub fn exits(&self) -> impl Iterator<Item = Addr> + '_ {
        self.ops.iter().filter_map(|op| match *op {
            Op::Exit { target, .. } => Some(target),
            _ => None,
        })
    }
}

impl Value {
    /// The slot, if this isn't a constant.
    pub fn reg(self) -> Option<Reg> {
        match self {
            Value::Reg(r) => Some(r),
            Value::Imm(_) => None,
        }
    }

    pub(crate) fn imm(self) -> Option<u32> {
        match self {
            Value::Reg(_) => None,
            Value::Imm(v) => Some(v),
        }
    }
}

impl Op {
    /// The operands that may be constants, in order: a few of the op's own, or a list.
    fn operands(&self) -> ([Option<&Value>; 4], &[Value]) {
        match self {
            Op::Mov { src, .. } | Op::Store { src, .. } => ([Some(src), None, None, None], &[]),
            Op::Bin { a, b, .. } | Op::Set { a, b, .. } | Op::Exit { a, b, .. } => {
                ([Some(a), Some(b), None, None], &[])
            }
            Op::LoadIf { when, .. } => ([Some(when), None, None, None], &[]),
            Op::StoreIf { when, src, .. } => ([Some(when), Some(src), None, None], &[]),
            Op::Select {
                a,
                b,
                then,
                otherwise,
                ..
            } => ([a, b, then, otherwise].map(Some), &[]),
            Op::Wide { args, .. }
            | Op::Float { args, .. }
            | Op::Simd { args, .. }
            | Op::Tag { args, .. }
            | Op::Guard { args, .. }
            | Op::Extended { args, .. }
            | Op::Vector { args, .. } => ([None; 4], args),
            Op::Pointer { args, .. } => ([None; 4], args),
            Op::Require { value, .. } => ([Some(value), None, None, None], &[]),
            Op::Load { .. }
            | Op::Probe { .. }
            | Op::Syscall { .. }
            | Op::Interpret { .. }
            | Op::Trap(_)
            | Op::Clock { .. }
            | Op::Random { .. }
            | Op::Source(_) => ([None; 4], &[]),
        }
    }

    /// The same operands to change.
    pub(crate) fn values_mut(&mut self) -> impl Iterator<Item = &mut Value> {
        let (own, list): ([Option<&mut Value>; 4], &mut [Value]) = match self {
            Op::Mov { src, .. } | Op::Store { src, .. } => ([Some(src), None, None, None], &mut []),
            Op::Bin { a, b, .. } | Op::Set { a, b, .. } | Op::Exit { a, b, .. } => {
                ([Some(a), Some(b), None, None], &mut [])
            }
            Op::LoadIf { when, .. } => ([Some(when), None, None, None], &mut []),
            Op::StoreIf { when, src, .. } => ([Some(when), Some(src), None, None], &mut []),
            Op::Select {
                a,
                b,
                then,
                otherwise,
                ..
            } => ([a, b, then, otherwise].map(Some), &mut []),
            Op::Wide { args, .. }
            | Op::Float { args, .. }
            | Op::Simd { args, .. }
            | Op::Tag { args, .. }
            | Op::Guard { args, .. }
            | Op::Extended { args, .. }
            | Op::Vector { args, .. } => (Default::default(), args),
            Op::Pointer { args, .. } => (Default::default(), args),
            Op::Require { value, .. } => ([Some(value), None, None, None], &mut []),
            Op::Load { .. }
            | Op::Probe { .. }
            | Op::Syscall { .. }
            | Op::Interpret { .. }
            | Op::Trap(_)
            | Op::Clock { .. }
            | Op::Random { .. }
            | Op::Source(_) => (Default::default(), &mut []),
        };
        own.into_iter().flatten().chain(list)
    }

    /// The operands that may be constants, in order.
    pub(crate) fn values(&self) -> impl Iterator<Item = Value> + '_ {
        let (own, list) = self.operands();
        own.into_iter().flatten().chain(list).copied()
    }

    /// The slot an access takes its address from.
    pub(crate) fn base_mut(&mut self) -> Option<&mut Reg> {
        match self {
            Op::Load { base, .. }
            | Op::Probe { base, .. }
            | Op::LoadIf { base, .. }
            | Op::Store { base, .. }
            | Op::StoreIf { base, .. } => Some(base),
            _ => None,
        }
    }

    /// The slots this op reads.
    pub fn reads(&self) -> impl Iterator<Item = Reg> + '_ {
        let (base, own): (Option<Reg>, &[Reg]) = match self {
            Op::Load { base, .. }
            | Op::Probe { base, .. }
            | Op::LoadIf { base, .. }
            | Op::Store { base, .. }
            | Op::StoreIf { base, .. } => (Some(*base), &[]),
            Op::Syscall { reads, .. } | Op::Interpret { reads, .. } => (None, reads),
            _ => (None, &[]),
        };
        (self.values().filter_map(Value::reg))
            .chain(base)
            .chain(own.iter().copied())
    }

    /// The slots this op writes.
    pub fn writes(&self) -> &[Reg] {
        match self {
            Op::Mov { dst, .. }
            | Op::Bin { dst, .. }
            | Op::Load { dst, .. }
            | Op::LoadIf { dst, .. }
            | Op::Probe { dst, .. }
            | Op::Set { dst, .. }
            | Op::Select { dst, .. } => slice::from_ref(dst),
            Op::Syscall { writes: dst, .. }
            | Op::Interpret { writes: dst, .. }
            | Op::Wide { dst, .. }
            | Op::Float { dst, .. }
            | Op::Simd { dst, .. }
            | Op::Tag { dst, .. }
            | Op::Guard { dst, .. }
            | Op::Extended { dst, .. }
            | Op::Vector { dst, .. }
            | Op::Clock { dst }
            | Op::Random { dst } => dst,
            Op::Store { .. }
            | Op::StoreIf { .. }
            | Op::Pointer { .. }
            | Op::Require { .. }
            | Op::Trap(_)
            | Op::Exit { .. }
            | Op::Source(_) => &[],
        }
    }

    pub(crate) fn writes_mut(&mut self) -> &mut [Reg] {
        match self {
            Op::Mov { dst, .. }
            | Op::Bin { dst, .. }
            | Op::Load { dst, .. }
            | Op::LoadIf { dst, .. }
            | Op::Probe { dst, .. }
            | Op::Set { dst, .. }
            | Op::Select { dst, .. } => slice::from_mut(dst),
            Op::Syscall { writes: dst, .. }
            | Op::Interpret { writes: dst, .. }
            | Op::Wide { dst, .. }
            | Op::Float { dst, .. }
            | Op::Simd { dst, .. }
            | Op::Tag { dst, .. }
            | Op::Guard { dst, .. }
            | Op::Extended { dst, .. }
            | Op::Vector { dst, .. }
            | Op::Clock { dst }
            | Op::Random { dst } => dst,
            Op::Store { .. }
            | Op::StoreIf { .. }
            | Op::Pointer { .. }
            | Op::Require { .. }
            | Op::Trap(_)
            | Op::Exit { .. }
            | Op::Source(_) => &mut [],
        }
    }
}

impl Terminator {
    /// The slots this terminator reads; a link register it writes comes after.
    pub fn reads(&self) -> impl Iterator<Item = Reg> + use<> {
        let read = match *self {
            Terminator::Branch { a, b, .. } => [a.reg(), b.reg()],
            Terminator::JumpIndirect { base, .. } => [Some(base), None],
            Terminator::Jump(_) | Terminator::Next(_) | Terminator::EndOfText => [None; 2],
        };
        read.into_iter().flatten()
    }

    /// The blocks named as the next one: a branch's target, then where it falls through to.
    pub fn targets(&self) -> impl Iterator<Item = Addr> + use<> {
        let next = match *self {
            Terminator::Jump(to) | Terminator::Next(to) => [Some(to), None],
            Terminator::Branch {
                target,
                fallthrough,
                ..
            } => [Some(target), Some(fallthrough)],
            Terminator::JumpIndirect { .. } | Terminator::EndOfText => [None; 2],
        };
        next.into_iter().flatten()
    }
}
