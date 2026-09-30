use lasm_ir::{Reg, Slot, SlotKind};

use super::sve;
use crate::common::Isa;

/// `x0`–`x30` take two slots each, low word first: `xN` is slots `2N` and `2N + 1`.
pub(crate) const fn xlo(n: u8) -> Reg {
    Reg(2 * n as u16)
}
pub(crate) const X8: u16 = 16;
pub(crate) const X30: u16 = 60;
pub(crate) const SP: u16 = 62;
/// N, Z, C and V, each 0 or 1.
pub(crate) const NZCV: u16 = 64;
/// Copies of a flag producer's operands and result that a later reader in the block compares.
pub(crate) const SAVED: u16 = 68;
/// The runtime's float control word, and the exceptions raised so far in its order with QC.
pub(crate) const FPCR: u16 = 74;
pub(crate) const FPSR: u16 = 75;
pub(crate) const VECTORS: u16 = 76;
pub(crate) const FIRST_TEMP: u16 = VECTORS + 32 * 4;
pub(crate) const LAST_TEMP: u16 = 255;

/// `scalable` adds what only SVE and SME have, and `tpidr_el0`.
pub(crate) fn slots(isa: Isa, scalable: bool, long: bool) -> Vec<Slot> {
    if isa == Isa::A32 {
        return crate::a32::slots();
    }
    let register = |name: String, role| Slot {
        name,
        kind: SlotKind::Register,
        role,
    };
    let roles = |n: u8| -> Option<&'static str> {
        Some(match n {
            0 => "return value / 1st argument",
            1 => "2nd argument",
            2 => "3rd argument",
            3 => "4th argument",
            4 => "5th argument",
            5 => "6th argument",
            6 => "7th argument",
            7 => "8th argument",
            8 => "syscall number",
            29 => "frame pointer",
            30 => "return address",
            _ => return None,
        })
    };
    let mut slots = Vec::with_capacity(256);
    for n in 0..31u8 {
        slots.push(register(format!("x{n}"), roles(n)));
        slots.push(register(format!("x{n}_hi"), None));
    }
    slots.push(register("sp".into(), Some("stack")));
    slots.push(register("sp_hi".into(), None));
    for name in ["n", "z", "c", "v"] {
        slots.push(register(name.into(), None));
    }
    for name in [
        "cmp_a", "cmp_a_hi", "cmp_b", "cmp_b_hi", "cmp_r", "cmp_r_hi",
    ] {
        slots.push(register(name.into(), None));
    }
    debug_assert_eq!(slots.len(), FPCR as usize);
    slots.push(register("fpcr".into(), None));
    slots.push(register("fpsr".into(), None));
    for v in 0..32 {
        for w in 0..4 {
            slots.push(register(format!("v{v}_{w}"), None));
        }
    }
    debug_assert_eq!(slots.len(), FIRST_TEMP as usize);
    let temp = |n: u16| Slot {
        name: format!("t{n}"),
        kind: SlotKind::Temp,
        role: None,
    };
    slots.extend((FIRST_TEMP..=LAST_TEMP).map(temp));
    if scalable {
        // The runtime keeps its own between these and the temps.
        for n in slots.len() as u16..sve::PREDICATES {
            slots.push(register(format!("r{n}"), None));
        }
        slots.extend((0..16).map(|n| register(format!("p{n}"), None)));
        for name in ["ffr", "svcr", "tpidr2", "tpidr2_hi", "tpidr", "tpidr_hi"] {
            slots.push(register(name.into(), None));
        }
        debug_assert_eq!(slots.len(), sve::SLOTS as usize);
    }
    if long {
        for n in slots.len() as u16..sve::UPPER {
            slots.push(register(format!("r{n}"), None));
        }
        for v in 0..32 {
            slots.extend((4..8).map(|w| register(format!("v{v}_{w}"), None)));
        }
        slots.extend((sve::MORE_TEMPS..sve::LONG_SLOTS).map(temp));
    }
    slots
}

/// The registers an instruction may read: all but what one leaves for the next in its block.
pub(super) fn state(isa: Isa, scalable: bool, long: bool) -> Vec<Reg> {
    let kept = match isa {
        Isa::A64 => (0..NZCV).collect::<Vec<u16>>(),
        Isa::A32 => {
            let core = (0..15).map(|n| 2 * n);
            core.chain([
                crate::a32::vfp::FPSCR,
                crate::a32::dsp::GREATER,
                crate::a32::dsp::STICKY,
                SP,
            ])
            .collect()
        }
    };
    (kept.into_iter())
        .chain(NZCV..SAVED)
        .chain(FPCR..FIRST_TEMP)
        .chain((sve::PREDICATES..sve::SLOTS).filter(|_| scalable))
        .chain((sve::UPPER..sve::MORE_TEMPS).filter(|_| long))
        .map(Reg)
        .collect()
}
