use crate::{Addr, Arch, Block, DATA_BASE, Reg, TEXT_BASE};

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
    /// What the calling convention uses the register for, as a crash dump names it.
    pub role: Option<&'static str>,
}

/// The parts of an instruction's memory operand: `offset + base + index * scale`.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Access {
    pub base: Option<Reg>,
    pub index: Option<(Reg, u8)>,
    pub offset: i64,
}

/// A source instruction: its address, line (0 for built-in code), text and what it does.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Source {
    pub addr: Addr,
    /// The address after it.
    pub end: Addr,
    pub line: u32,
    pub text: String,
    pub note: Option<String>,
    /// The memory operand, if the instruction has one.
    pub access: Option<Access>,
    /// Whether the instruction calls a function, so a debug build can follow the calls.
    pub call: bool,
    /// Whether other threads may have to see what it does at once, as with a fence.
    pub syncs: bool,
}

/// What code the compiler never saw needs of the code it did.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Rewrites {
    /// The registers such code may read, so every block leaves them as they should be.
    pub state: Vec<Reg>,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Program {
    pub arch: Arch,
    pub entry: Addr,
    pub data: Vec<u8>,
    pub bss_size: u32,
    /// Addresses of read-only data inside the image; a store there traps.
    pub rodata: std::ops::Range<Addr>,
    /// Where the constants that memory starts with end; DATA_BASE if there are none.
    pub constants: Addr,
    /// Set if the program may make other memory read-only while it runs.
    pub protects: bool,
    /// The registers a handler may look at after a fault, so they are right wherever one can happen.
    pub faults: Vec<Reg>,
    pub blocks: Vec<Block>,
    /// Every slot the program may use, indexed by `Reg`.
    pub slots: Vec<Slot>,
    pub sources: Vec<Source>,
    /// Text labels in source order, numeric labels by their number.
    pub labels: Vec<(Addr, String)>,
    /// Text addresses the source names other than as a direct jump target, as in a jump table.
    pub taken: Vec<Addr>,
    /// For code a register may lead to, the bytes a copy of it has to match to be run as the
    /// original. Empty in programs that don't read their own code.
    pub copies: Vec<(Addr, std::ops::Range<Addr>)>,
    /// The code a jump through a register enters one past its address, as ARM does Thumb code. Only
    /// known in programs with `rewrites` or `faults`.
    pub odd: Vec<std::ops::Range<Addr>>,
    /// Set if the program may run code it writes or change its own.
    pub rewrites: Option<Rewrites>,
    /// Labels in data, .rodata and .bss, by address.
    pub data_labels: Vec<(Addr, String)>,
    /// The slot holding the exit code when the program returns to address 0.
    pub exit: Reg,
    /// The slot a debug build keeps the flags in, and each bit's name from bit 0.
    pub flags: Option<(Reg, &'static [&'static str])>,
    /// The bytes of a scalable vector register, if the program was built for more than the least.
    pub vector: Option<u32>,
    /// Whether that may change while the program runs, so `Op::Interpret` works on them.
    pub resizes: bool,
    /// Where SME's `za` is, if the program uses it.
    pub za: Option<Addr>,
    /// Whether the program starts threads.
    pub threads: bool,
    /// Whether it makes processes or takes signals with system calls of its own.
    pub asks: bool,
    /// Where the C library starts, inside which threads don't switch and no signal arrives.
    pub library: Option<Addr>,
}

impl Program {
    pub fn text(&self) -> std::ops::Range<Addr> {
        match self.sources.first() {
            Some(first) if first.addr < TEXT_BASE => {
                first.addr..DATA_BASE + self.data.len() as Addr
            }
            _ => TEXT_BASE..self.sources.last().map_or(TEXT_BASE, |last| last.end),
        }
    }

    pub fn jumps_to_odd(&self) -> bool {
        // Other processors clear bit 0.
        self.arch == Arch::X86_64
    }
}

pub fn source_text(line: &str) -> String {
    line.split_whitespace().collect::<Vec<_>>().join(" ")
}
