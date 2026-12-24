//! How many bytes GNU `as` makes of each instruction, so that code addresses are the real ones.

use std::collections::HashMap;

use lasm_asm::place::{Length, Reach, Target};
use lasm_ir::Addr;

use super::data::DIALECT;
use crate::parser::registers::{HIGH_XMM, vector};
use crate::parser::{Decor, Expr, Instruction, Item, Mem, Operand, RegRef, Segment};

/// The opcodes of each mnemonic by their encoding: `op` is the whole length, `gp`, `sse` and
/// `mmx` the bytes of prefix and opcode, `vex` and `evex` what an 8-bit displacement counts in.
const TABLE: &str = include_str!("lengths.txt");

#[derive(Clone, Copy)]
struct Form<'a> {
    kind: &'a str,
    unit: &'a str,
    wide: bool,
    imm: bool,
}

/// `movq` between vector registers and others.
const MOVQ: Form = Form {
    kind: "mmx",
    unit: "3",
    wide: true,
    imm: false,
};

pub(crate) struct Lengths(HashMap<&'static str, Form<'static>>);

impl Lengths {
    pub(crate) fn new() -> Self {
        let mut forms = HashMap::new();
        let mut form = None;
        for line in TABLE.lines() {
            let names = match line.split_once(": ") {
                Some((head, names)) => {
                    let mut words = head.split(' ');
                    let (kind, unit) = (words.next(), words.next());
                    let last = words.next();
                    form = kind.zip(unit).map(|(kind, unit)| Form {
                        kind,
                        unit,
                        wide: last == Some("w"),
                        imm: last == Some("imm"),
                    });
                    names
                }
                None => line,
            };
            forms.extend(names.split_whitespace().filter_map(|n| Some((n, form?))));
        }
        Self(forms)
    }

    /// The bytes of `i`, with a jump to a label in its long form.
    pub(crate) fn of(&self, i: &Instruction) -> u32 {
        i.prefixes as u32 + self.plain(i)
    }

    fn plain(&self, i: &Instruction) -> u32 {
        let m = i.mnemonic.as_str();
        if let Some((repeat, rest)) = m.split_once(' ')
            && (repeat.starts_with("rep") || repeat == "data16")
        {
            let rest = Instruction {
                mnemonic: rest.to_string(),
                ..i.clone()
            };
            return 1 + self.plain(&rest);
        }
        if let Some(n) = general(i) {
            return n;
        }
        if crate::x87::handles(m) && m.starts_with('f') && !m.starts_with("fx") || m == "fxch" {
            let waits = matches!(
                m,
                "fstcw" | "fstsw" | "fstenv" | "fsave" | "fclex" | "finit" | "fstenvs" | "fsaves"
            );
            let body = match i.operands.first() {
                Some(Operand::Mem(_)) => rex(i, false) + 1 + operand(i, 1),
                _ => 2,
            };
            return body + waits as u32 + crate::x87::is_short(m) as u32;
        }
        let Some(form) = self.0.get(m) else {
            return 4;
        };
        match form.kind {
            "op" => form.unit.parse().unwrap_or(4),
            "gp" | "sse" | "mmx" => legacy(i, form),
            _ => vex(i, form),
        }
    }
}

fn number(r: &RegRef) -> u16 {
    match r.slot {
        0..32 => r.slot / 2,
        32..96 => (r.slot - 32) / 4,
        HIGH_XMM..340 => 16 + (r.slot - HIGH_XMM) / 4,
        _ => 0,
    }
}

fn is_general(r: &RegRef) -> bool {
    r.slot < 32
}

fn is_vector(r: &RegRef) -> bool {
    (32..96).contains(&r.slot) || (HIGH_XMM..vector(32)).contains(&r.slot)
}

fn fits(value: i64, bits: u32) -> bool {
    (-(1i64 << (bits - 1))..1i64 << (bits - 1)).contains(&value)
}

fn constant(e: &Expr) -> Option<i64> {
    (e.sym.is_none() && e.minus.is_none()).then_some(e.offset)
}

/// An immediate as an operand of `size` bytes holds it, if it's known here.
fn immediate(e: &Expr, size: u8) -> Option<i64> {
    constant(e).map(|v| match size {
        1 => v as i8 as i64,
        2 => v as i16 as i64,
        4 => v as i32 as i64,
        _ => v,
    })
}

/// The prefixes an address needs besides REX.
fn around(mem: &Mem) -> u32 {
    let narrow = [mem.base, mem.index].iter().flatten().any(|r| r.size == 4);
    mem.segment
        .is_some_and(|s| matches!(s, Segment::Fs | Segment::Gs)) as u32
        + narrow as u32
}

fn high(mem: &Mem) -> (bool, bool) {
    let is = |r: &Option<RegRef>| r.is_some_and(|r| !mem.rip && number(&r) % 16 >= 8);
    (is(&mem.base), is(&mem.index))
}

/// ModRM, SIB and displacement, where an 8-bit displacement counts in `unit` bytes.
fn address(mem: &Mem, unit: i64) -> u32 {
    if mem.rip {
        return 5;
    }
    let Some(base) = mem.base else {
        return 6;
    };
    let low = number(&base) % 8;
    let sib = (mem.index.is_some() || low == 4) as u32;
    let disp = match constant(&mem.disp).map(|v| v as i32 as i64) {
        Some(0) if low != 5 => 0,
        Some(v) if v % unit == 0 && fits(v / unit, 8) => 1,
        _ => 4,
    };
    1 + sib + disp
}

/// REX for the operands, unless nothing asks for one.
fn rex(i: &Instruction, wide: bool) -> u32 {
    let needs = |op: &Operand| match op {
        Operand::Reg(r) => {
            number(r) % 16 >= 8 || (r.size == 1 && !r.high8 && (4..8).contains(&number(r)))
        }
        Operand::Mem(mem) => high(mem).0 || high(mem).1,
        _ => false,
    };
    (wide
        || i.operands.iter().any(|op| match op {
            Operand::Indirect(inner) => needs(inner),
            op => needs(op),
        })) as u32
}

/// ModRM and what follows it, with the prefixes the address asks for.
fn operand(i: &Instruction, unit: i64) -> u32 {
    let memory = i.operands.iter().find_map(|op| match op {
        Operand::Mem(mem) => Some(mem),
        Operand::Indirect(inner) => match &**inner {
            Operand::Mem(mem) => Some(mem),
            _ => None,
        },
        _ => None,
    });
    memory.map_or(1, |mem| around(mem) + address(mem, unit))
}

fn operand_size(i: &Instruction) -> u8 {
    let register = i.operands.iter().find_map(|op| match op {
        Operand::Reg(r) if is_general(r) => Some(r.size),
        _ => None,
    });
    let memory = i.operands.iter().find_map(|op| match op {
        Operand::Mem(mem) => mem.size,
        _ => None,
    });
    match i.operands.first() {
        // A shift by `%cl`: the register doesn't tell the size.
        Some(Operand::Mem(_)) if register == Some(1) => i.size.or(memory).or(register),
        _ => i.size.or(register).or(memory),
    }
    .unwrap_or(4)
}

/// Integer instructions whose length depends on more than their opcode.
fn general(i: &Instruction) -> Option<u32> {
    let ops = i.operands.as_slice();
    let size = operand_size(i);
    let prefix = |size: u8| (size == 2) as u32 + rex(i, size == 8);
    let full = |size: u8| size.min(4) as u32;
    let accumulator = matches!(ops, [Operand::Reg(r), ..] if r.slot == 0 && !r.high8);
    let imm8 = |e: &Expr| immediate(e, size).is_some_and(|v| fits(v, 8));
    Some(match (i.mnemonic.as_str(), ops) {
        ("adc" | "add" | "and" | "cmp" | "or" | "sbb" | "sub" | "xor", [_, Operand::Imm(e)]) => {
            prefix(size)
                + 1
                + match () {
                    _ if accumulator && size == 1 => 1,
                    _ if size == 1 || imm8(e) => operand(i, 1) + 1,
                    _ if accumulator => full(size),
                    _ => operand(i, 1) + full(size),
                }
        }
        ("test", [_, Operand::Imm(_)]) => {
            prefix(size) + 1 + full(size) + if accumulator { 0 } else { operand(i, 1) }
        }
        ("adc" | "add" | "and" | "cmp" | "or" | "sbb" | "sub" | "xor" | "test", _) => {
            prefix(size) + 1 + operand(i, 1)
        }
        ("mov", [Operand::Reg(r), Operand::Imm(e)]) if is_general(r) => {
            prefix(size)
                + match immediate(e, 8) {
                    Some(v) if size == 8 && !fits(v, 32) => 9,
                    _ if size == 8 => 6,
                    _ => 1 + size as u32,
                }
        }
        ("mov", [_, Operand::Imm(_)]) => prefix(size) + 1 + operand(i, 1) + full(size),
        ("mov", _)
            if ops
                .iter()
                .any(|op| matches!(op, Operand::Reg(r) if !is_general(r))) =>
        {
            legacy(i, &MOVQ)
        }
        ("mov", _) => prefix(size) + 1 + operand(i, 1),
        ("movabs", [Operand::Reg(_), Operand::Imm(_)]) => prefix(size) + 1 + size as u32,
        ("movabs", _) => prefix(size) + 9,
        ("movsxd", _) => prefix(size) + 1 + operand(i, 1),
        ("movsx" | "movzx", [Operand::Reg(to), source]) => {
            let from = match source {
                Operand::Reg(r) => Some(r.size),
                Operand::Mem(mem) => i.src_size.or(mem.size),
                _ => None,
            };
            prefix(to.size) + 1 + (from != Some(4)) as u32 + operand(i, 1)
        }
        ("imul", [_, .., Operand::Imm(e)]) => {
            prefix(size) + 1 + operand(i, 1) + if imm8(e) { 1 } else { full(size) }
        }
        // GNU `as` turns these to the encoding of APX.
        ("imul", [_, _, _]) | ("movbe", [Operand::Reg(_), Operand::Reg(_)]) => 5 + operand(i, 1),
        ("imul", [_, _]) => prefix(size) + 2 + operand(i, 1),
        ("imul", _) => prefix(size) + 1 + operand(i, 1),
        ("push", [Operand::Imm(e)]) => {
            let word = i.size == Some(2);
            let size = if word { 2 } else { 8 };
            let short = immediate(e, size).is_some_and(|v| fits(v, 8));
            word as u32 + if short { 2 } else { 1 + full(size) }
        }
        ("push" | "pop", [op]) => {
            let word = i.size == Some(2)
                || matches!(op, Operand::Reg(r) if r.size == 2)
                || matches!(op, Operand::Mem(mem) if mem.size == Some(2));
            let body = match op {
                Operand::Reg(_) => 1,
                _ => 1 + operand(i, 1),
            };
            word as u32 + rex(i, false) + body
        }
        ("pushf" | "popf", _) => 1 + (i.size == Some(2)) as u32,
        ("leave", _) => 1 + (i.size == Some(2)) as u32,
        ("enter", _) => 4 + (i.size == Some(2)) as u32,
        ("call" | "jmp", [Operand::Target(_)]) => 5,
        ("call" | "jmp", _) => rex(i, false) + 1 + operand(i, 1),
        ("jrcxz" | "loop" | "loope" | "loopz" | "loopne" | "loopnz", _) => 2,
        ("jecxz", _) => 3,
        ("fwait" | "wait", _) => 1,
        ("ret", _) => (i.size == Some(2)) as u32 + 1 + 2 * ops.len() as u32,
        ("xchg", [Operand::Reg(a), Operand::Reg(b)])
            if size > 1 && (a.slot == 0 || b.slot == 0) && !(size == 4 && a.slot == b.slot) =>
        {
            prefix(size) + 1
        }
        ("xchg", _) => prefix(size) + 1 + operand(i, 1),
        ("bswap", _) => prefix(size) + 2,
        ("int", _) => 2,
        (m, _)
            if let Some(op) = super::string::string_op(m)
                && (ops.is_empty() || !m.ends_with("sd")) =>
        {
            1 + matches!(op.size, 2 | 8) as u32
        }
        ("nop", []) => 1,
        ("nop", _) => prefix(size) + 2 + operand(i, 1),
        ("ud2", []) => 2,
        ("ud2", [Operand::Reg(r), _]) => prefix(r.size) + 2 + operand(i, 1),
        // The form with an immediate is AMD's, whose prefix is always three bytes.
        ("bextr", [_, _, Operand::Imm(_)]) => 4 + operand(i, 1) + 4,
        (m, [Operand::Target(_)]) if m.starts_with('j') => 6,
        _ => return None,
    })
}

fn immediates(i: &Instruction) -> u32 {
    let count = |op: &&Operand| matches!(op, Operand::Imm(_));
    i.operands.iter().filter(count).count() as u32
}

fn legacy(i: &Instruction, form: &Form) -> u32 {
    let m = i.mnemonic.as_str();
    let opcode: u32 = form.unit.parse().unwrap_or(2);
    let of = |keep: fn(&RegRef) -> bool| {
        (i.operands.iter()).find_map(|op| match op {
            Operand::Reg(r) if keep(r) => Some(r.size),
            _ => None,
        })
    };
    let size = operand_size(i);
    let (mut prefix, mut wide) = (0, false);
    if form.kind == "gp" {
        let source = match i.operands.as_slice() {
            [_, Operand::Reg(r)] if m == "crc32" => r.size,
            [_, Operand::Mem(mem)] if m == "crc32" => i.size.or(mem.size).unwrap_or(4),
            _ => size,
        };
        prefix = (form.wide && source == 2) as u32;
        wide = form.wide
            && (size == 8
                || of(is_general) == Some(8) && (size != 1 || m == "crc32")
                || source == 8);
    } else if form.wide {
        let memory = i.operands.iter().find_map(|op| match op {
            Operand::Mem(mem) => i.size.or(mem.size),
            _ => None,
        });
        wide = match m {
            "pextrq" | "pinsrq" => true,
            "cvtsi2sd" | "cvtsi2ss" => of(is_general).or(memory).or(i.size) == Some(8),
            "pcmpestri" | "pcmpestrm" => i.size == Some(8),
            _ => of(is_general) == Some(8),
        };
    }
    wide |= matches!(m, "fxsave64" | "fxrstor64" | "cmpxchg16b");
    let short = form.kind == "mmx" && of(is_vector).is_none();
    // `shl $1` has an opcode of its own.
    let one = matches!(
        m,
        "rcl" | "rcr" | "rol" | "ror" | "sal" | "sar" | "shl" | "shr"
    ) && matches!(i.operands.as_slice(), [_, Operand::Imm(e)] if constant(e) == Some(1));
    let opcode =
        opcode + (m == "pextrw" && matches!(i.operands.first(), Some(Operand::Mem(_)))) as u32;
    prefix + rex(i, wide) + opcode - short as u32 + operand(i, 1) + immediates(i) - one as u32
}

fn vex(i: &Instruction, form: &Form) -> u32 {
    let m = i.mnemonic.as_str();
    let ops = i.operands.as_slice();
    let vectors = || {
        ops.iter().filter_map(|op| match op {
            Operand::Reg(r) if is_vector(r) => Some(*r),
            Operand::Mem(Mem { index: Some(r), .. }) if is_vector(r) => Some(*r),
            _ => None,
        })
    };
    let memory = ops.iter().find_map(|op| match op {
        Operand::Mem(mem) => Some(mem),
        _ => None,
    });
    let to_mask = !m.starts_with('k')
        && matches!(ops, [Operand::Reg(r), ..] if crate::parser::registers::is_mask(*r));
    let from_general =
        m.starts_with("vpbroadcast") && matches!(ops, [_, Operand::Reg(r)] if is_general(r));
    let shifts_memory = form.unit == "shift" || matches!(m, "vpslldq" | "vpsrldq");
    let evex = i.evex.unwrap_or(false)
        || form.kind == "evex"
        || i.decor != Decor::default()
        || vectors().any(|r| r.size == 64 || number(&r) >= 16)
        || to_mask
        || from_general
        || shifts_memory && matches!(ops, [_, Operand::Mem(_), Operand::Imm(_)])
        || form.unit == "64" && memory.is_some() && vectors().any(|r| r.size == 32);
    let evex = evex && !(i.evex == Some(false) && form.kind == "evex");
    let tile = form.unit == "sib"
        && memory.is_some_and(|mem| {
            mem.index.is_none() && mem.base.is_some_and(|r| number(&r) % 8 != 4)
        });
    let body = 1 + immediates(i) + form.imm as u32 + tile as u32;
    if evex {
        let unit = memory.map_or(1, |mem| unit(i, form, mem, vectors().map(|r| r.size).max()));
        return 4 + body + operand(i, unit);
    }
    if ops.is_empty() {
        return 2 + body;
    }
    let general = |size| {
        let is = |op: &Operand| matches!(op, Operand::Reg(r) if is_general(r) && r.size == size);
        ops.iter().any(is)
    };
    let three = match (form.kind, m) {
        ("vex3" | "evex", _) => true,
        ("vex*", "kmovd") => !general(4),
        ("vex*", "vcvtsi2sd" | "vcvtsi2ss") => {
            general(8) || memory.is_some_and(|mem| i.size.or(mem.size) == Some(8))
        }
        ("vex*", "vpextrw") => memory.is_some(),
        ("vex*", _) => general(8),
        _ => false,
    };
    let coded = ops.iter().rev().find(|op| !matches!(op, Operand::Imm(_)));
    let far = |op: Option<&Operand>| matches!(op, Some(Operand::Reg(r)) if number(r) >= 8);
    // A move between registers has a form with either of them in the short prefix.
    let turns = matches!(
        m,
        "vmovapd"
            | "vmovaps"
            | "vmovdqa"
            | "vmovdqu"
            | "vmovupd"
            | "vmovups"
            | "vmovsd"
            | "vmovss"
            | "vmovq"
    );
    let far = match memory {
        Some(mem) => high(mem).0 || high(mem).1,
        None if m == "vmovd" && matches!(ops, [Operand::Reg(r), _] if is_general(r)) => {
            far(ops.first())
        }
        None if turns => far(coded) && far(ops.first()),
        None => far(coded),
    };
    (if three || far { 3 } else { 2 }) + body + operand(i, 1)
}

/// What an 8-bit displacement counts in with EVEX.
fn unit(i: &Instruction, form: &Form, mem: &Mem, vector: Option<u8>) -> i64 {
    let vector = vector.unwrap_or(16) as i64;
    let whole = match form.unit {
        "gpr" => i.size.or(mem.size).unwrap_or(4) as i64,
        "dup" => {
            if vector == 16 {
                8
            } else {
                vector
            }
        }
        "shift" if matches!(i.operands.last(), Some(Operand::Imm(_))) => vector,
        "shift" => 16,
        unit => match unit.split_once('/') {
            Some((_, part)) => vector / part.parse().unwrap_or(1),
            None => unit.parse().unwrap_or(1),
        },
    };
    match i.decor.broadcast {
        Some(0) => mem.size.map_or(4, |n| n as i64),
        Some(count) => whole.max(count as i64) / count as i64,
        None => whole,
    }
}

/// The forms of a jump within a section, whose target counts from the end of the instruction.
const JUMP: [Reach; 2] = near(5);
const BRANCH: [Reach; 2] = near(6);

const fn near(long: u32) -> [Reach; 2] {
    let short = Reach {
        bytes: 2,
        back: 126,
        ahead: 129,
    };
    let far = Reach {
        bytes: long,
        back: i64::MAX,
        ahead: i64::MAX,
    };
    [short, far]
}

fn target(e: &Expr) -> Target<'_> {
    Some((e.sym.as_deref().filter(|_| e.minus.is_none())?, e.offset))
}

/// The address of every item, and the end of the code last.
pub(crate) fn place(items: &[Item]) -> Vec<Addr> {
    let lengths = Lengths::new();
    lasm_asm::place::place(&DIALECT, items, |_, i| Length {
        bytes: lengths.of(i),
        jump: match i.operands.as_slice() {
            [Operand::Target(e)] if i.prefixes == 0 => match i.mnemonic.as_str() {
                "jmp" => Some((target(e), &JUMP)),
                "call" | "jrcxz" | "jecxz" => None,
                m if m.starts_with('j') => Some((target(e), &BRANCH)),
                _ => None,
            },
            _ => None,
        },
    })
}
