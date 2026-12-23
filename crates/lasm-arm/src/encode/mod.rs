//! The machine code of the instructions lasm runs, as GNU `as` writes it.
//!
//! lasm never runs these bytes. A program with .text in memory may read its own instructions,
//! to check or copy them, so they hold what the assembler would put there.

mod a32;
mod a64;
mod extension;
mod image;
pub(crate) mod neon;
pub(crate) use neon::constant_move;
pub(crate) mod scalable;
pub(crate) mod simd;
mod thumb;
mod vfp;

use lasm_ir::Addr;

pub(crate) use image::Image;

use crate::a64::parser::{Gpr, Instruction, Operand, PC, Reloc, SP, ZR};
use crate::common::Isa;
use crate::common::cond::Cond;

/// What an encoding depends on besides the instruction.
pub(crate) struct At<'a> {
    pub(crate) pc: Addr,
    /// The bytes the layout gave the instruction.
    pub(crate) bytes: u32,
    pub(crate) thumb: bool,
    pub(crate) symbol: &'a dyn Fn(&str) -> Option<Addr>,
    /// Where the literal of `ldr r0, =value` is; `None` if it needs none.
    pub(crate) pool: Option<Addr>,
    /// The core predates the `nop` instruction.
    pub(crate) old_nop: bool,
    /// A `bl` to code in the other instruction set, which the linker makes a `blx`.
    pub(crate) switches: bool,
    /// An `it` gives the instruction its condition.
    pub(crate) in_it: bool,
}

impl At<'_> {
    fn address(&self, o: &Operand) -> Option<i64> {
        match o {
            Operand::Sym(name, offset) | Operand::Reloc(Reloc::Got, name, offset) => {
                Some((self.symbol)(name)? as i64 + offset)
            }
            _ => None,
        }
    }
}

/// The instruction's bytes, or `None` for one this module doesn't know.
pub(crate) fn encode(i: &Instruction, isa: Isa, at: &At) -> Option<Vec<u8>> {
    if isa == Isa::A64 {
        return Some(a64::encode(i, at)?.to_le_bytes().to_vec());
    }
    if at.pool.is_none()
        && let Some(mov) = neon::constant_move(i)
    {
        return encode(&mov, isa, at);
    }
    if !at.thumb {
        return Some(a32::encode(i, at)?.to_le_bytes().to_vec());
    }
    let code = thumb::encode(i, at)?;
    let low = (code as u16).to_le_bytes();
    if at.bytes == 2 {
        return Some(low.to_vec());
    }
    // A 32-bit Thumb instruction is two halfwords, the first one first.
    let mut out = ((code >> 16) as u16).to_le_bytes().to_vec();
    out.extend(low);
    Some(out)
}

fn cond(c: Cond) -> u32 {
    c as u32
}

/// `value` as a `bits`-wide field, if it fits as a signed number.
fn signed(value: i64, bits: u32) -> Option<u32> {
    let half = 1i64 << (bits - 1);
    (-half..half)
        .contains(&value)
        .then_some(value as u32 & (u32::MAX >> (32 - bits)))
}

/// `value` as a `bits`-wide field, if it fits as an unsigned number.
fn unsigned(value: i64, bits: u32) -> Option<u32> {
    (0..1i64 << bits).contains(&value).then_some(value as u32)
}

/// A32's number for a register.
fn r(g: &Gpr) -> u32 {
    match g.n {
        SP => 13,
        PC => 15,
        n => n.into(),
    }
}

/// A64's number, where 31 is both `sp` and `xzr`.
fn x(g: &Gpr) -> u32 {
    match g.n {
        SP | ZR => 31,
        n => n.into(),
    }
}

/// The option field of `dmb` and `dsb`.
fn barrier(ops: &[Operand]) -> Option<u32> {
    let name = match ops {
        [] => return Some(15),
        [Operand::Sym(name, 0)] => name.to_ascii_lowercase(),
        [Operand::Imm(n)] => return unsigned(*n, 4),
        _ => return None,
    };
    Some(match name.as_str() {
        "sy" => 15,
        "st" => 14,
        "ld" => 13,
        "ish" => 11,
        "ishst" => 10,
        "ishld" => 9,
        "nsh" => 7,
        "nshst" => 6,
        "nshld" => 5,
        "osh" => 3,
        "oshst" => 2,
        "oshld" => 1,
        _ => return None,
    })
}

#[cfg(test)]
mod tests;
