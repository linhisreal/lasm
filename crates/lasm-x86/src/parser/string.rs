use super::{Mem, Operand, Segment};
use crate::lower::{RAX, RDI, RSI};

pub(super) fn plain(
    mnemonic: &str,
    size: Option<u8>,
    ops: &[Operand],
) -> Option<(String, Option<Segment>)> {
    // `rep movsq (%rsi), %es:(%rdi)` as `rep movsq`, and the segment of the source.
    let name = mnemonic.rsplit(' ').next()?;
    let (base, suffix) = name.split_at_checked(4)?;
    let places: &[u16] = match base {
        "movs" => &[RDI, RSI],
        "cmps" => &[RSI, RDI],
        "stos" => &[RDI, RAX],
        "lods" => &[RAX, RSI],
        "scas" => &[RAX, RDI],
        _ => return None,
    };
    let memory = |place: u16, mem: &Mem| {
        let far = matches!(mem.segment, Some(Segment::Fs | Segment::Gs));
        let from = mem
            .base
            .is_some_and(|base| base.slot == place && base.size == 8);
        place != RAX && from && mem.index.is_none() && mem.disp == Default::default() && !far
    };
    let fits = |place: u16, op: &Operand| match op {
        Operand::Mem(mem) => memory(place, mem),
        Operand::Reg(r) => place == RAX && r.slot == RAX && !r.high8,
        _ => false,
    };
    let all = ops.len() == 2 && ops.iter().zip(places).all(|(op, place)| fits(*place, op));
    let one = ops.len() == 1 && places.contains(&RAX) && places.iter().any(|p| fits(*p, &ops[0]));
    if !all && !one {
        return None;
    }
    let size = size.or_else(|| {
        ops.iter().find_map(|op| match op {
            Operand::Reg(r) => Some(r.size),
            Operand::Mem(mem) => mem.size,
            _ => None,
        })
    });
    let suffix = match (suffix, size) {
        ("", Some(1)) => "b",
        ("", Some(2)) => "w",
        ("", Some(4)) => "l",
        ("", Some(8)) => "q",
        ("b" | "w" | "l" | "d" | "q", _) => "",
        _ => return None,
    };
    let segment = ops.iter().find_map(|op| match op {
        Operand::Mem(mem) => mem.segment,
        _ => None,
    });
    Some((format!("{mnemonic}{suffix}"), segment))
}
