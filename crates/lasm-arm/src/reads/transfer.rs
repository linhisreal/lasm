//! Which registers a load or store moves, and to where in memory.

use super::Place;
use crate::a64::parser::{Form, Offset, Operand, SP, Vreg};
use crate::common::Isa;

/// `size` bytes of a register, at `at` bytes past the first address of the instruction.
pub(super) struct Piece {
    pub(super) place: Place,
    at: i64,
    size: i64,
}

pub(super) struct Transfer {
    pub(super) store: bool,
    /// `u8::MAX` when the address comes from a symbol, not a register.
    pub(super) base: u8,
    /// The first address, counted from `base` as it was before the instruction.
    pub(super) offset: Option<i64>,
    /// What the instruction adds to `base`, if it changes it.
    pub(super) change: Option<Option<i64>>,
    pub(super) pieces: Vec<Piece>,
}

impl Piece {
    /// How far past the first address what `place` holds is, if it is in this piece.
    pub(super) fn holds(&self, place: Place) -> Option<i64> {
        match (self.place, place) {
            (Place::Reg(a), Place::Reg(b)) => (a == b).then_some(self.at),
            (Place::Vec(a, from), Place::Vec(b, byte)) => {
                let past = byte - from;
                (a == b && (0..self.size).contains(&past)).then_some(self.at + past)
            }
            _ => None,
        }
    }
}

impl Transfer {
    pub(super) fn size(&self) -> u32 {
        self.pieces.iter().map(|p| p.size as u32).sum()
    }

    /// The places with the value `past` bytes from the first address; all of them for `None`.
    pub(super) fn at(&self, past: Option<i64>) -> Vec<Place> {
        at(&self.pieces, past)
    }
}

pub(super) fn at(pieces: &[Piece], past: Option<i64>) -> Vec<Place> {
    let mut out = Vec::new();
    for piece in pieces {
        match piece.place {
            Place::Reg(_) if past.is_none_or(|n| n == piece.at) => out.push(piece.place),
            Place::Reg(_) => {}
            Place::Vec(n, from) => {
                let bytes = (0..piece.size).step_by(4);
                let bytes = bytes.filter(|b| past.is_none_or(|n| n == piece.at + b));
                out.extend(bytes.map(|b| Place::Vec(n, from + b)));
            }
        }
    }
    out
}

fn of_vector(v: Vreg) -> (Place, i64) {
    let upper = if v.n & crate::a64::parser::UPPER != 0 {
        8
    } else {
        0
    };
    let from = match v.form {
        Form::Element(size, lane) => size as i64 * lane as i64,
        _ => upper,
    };
    (Place::Vec(v.n & 31, from), v.bytes() as i64)
}

/// The registers an operand names, one after another in memory.
pub(super) fn pieces(o: &Operand, out: &mut Vec<Piece>, at: &mut i64) {
    let mut add = |place, size| {
        out.push(Piece {
            place,
            at: *at,
            size,
        });
        *at += size;
    };
    match o {
        Operand::Reg(g) => add(Place::Reg(g.n), if g.wide { 8 } else { 4 }),
        Operand::Regs(list) => list.iter().for_each(|g| add(Place::Reg(g.n), 4)),
        Operand::Vector(v) => {
            let (place, size) = of_vector(*v);
            add(place, size);
        }
        Operand::List(list) => {
            for v in list {
                let (place, size) = of_vector(*v);
                add(place, size);
            }
        }
        Operand::Lane(v, _) => add(Place::Vec(v.n & 31, 0), 16),
        Operand::LaneList(list, _) => {
            (list.iter()).for_each(|v| add(Place::Vec(v.n & 31, 0), 16));
        }
        _ => {}
    }
}

/// The second register of an A32 pair that names only the first.
pub(super) fn pair(name: &str, ops: &[Operand], isa: Isa) -> Option<u8> {
    match ops {
        [Operand::Reg(g), rest @ ..]
            if isa == Isa::A32
                && matches!(name, "ldrd" | "strd" | "ldrexd" | "ldaexd")
                && !matches!(rest, [Operand::Reg(_), ..]) =>
        {
            Some(g.n + 1)
        }
        _ => None,
    }
}

pub(super) fn transfer(name: &str, ops: &[Operand], isa: Isa) -> Option<Transfer> {
    let v = name.strip_prefix('v').unwrap_or(name);
    let store = v.starts_with("st") || v == "push";
    if !(store || v.starts_with("ld") || v == "pop") {
        return None;
    }
    let mut moved = Vec::new();
    let mut size = 0;
    if matches!(v, "push" | "pop") {
        pieces(ops.first()?, &mut moved, &mut size);
        let by = if store { -size } else { size };
        return Some(Transfer {
            store,
            base: SP,
            offset: Some(by.min(0)),
            change: Some(Some(by)),
            pieces: moved,
        });
    }
    if let Some(mode) = v.strip_prefix("ldm").or_else(|| v.strip_prefix("stm")) {
        let (base, changes) = match ops.first()? {
            Operand::Writeback(g) => (g.n, true),
            Operand::Reg(g) => (g.n, false),
            _ => return None,
        };
        pieces(ops.get(1)?, &mut moved, &mut size);
        let (offset, by) = match (mode, store) {
            ("" | "ia", _) | ("fd", false) | ("ea", true) => (Some(0), Some(size)),
            ("db", _) | ("ea", false) | ("fd", true) => (Some(-size), Some(-size)),
            _ => (None, None),
        };
        return Some(Transfer {
            store,
            base,
            offset,
            change: changes.then_some(by),
            pieces: moved,
        });
    }
    let k = ops.iter().position(|o| {
        matches!(
            o,
            Operand::Mem { .. } | Operand::Sym(..) | Operand::Literal(_)
        )
    })?;
    // `stxr w0, x1, [x2]` writes w0.
    let skip = usize::from(store && k > 1 && v.contains('x'));
    let narrow = matches!(ops.first(), Some(Operand::Reg(_))) && v.ends_with(['b', 'h']);
    let interleaved = matches!(v.as_bytes(), [_, _, b'2'..=b'4', ..]);
    if !narrow && !interleaved {
        (ops[skip..k].iter()).for_each(|o| pieces(o, &mut moved, &mut size));
        moved.extend(pair(name, &ops[skip..k], isa).map(|n| Piece {
            place: Place::Reg(n),
            at: 4,
            size: 4,
        }));
    }
    let Operand::Mem { base, offset, pre } = &ops[k] else {
        return Some(Transfer {
            store,
            base: u8::MAX,
            offset: None,
            change: None,
            pieces: moved,
        });
    };
    let offset = match offset {
        Offset::Imm(n) => Some(*n),
        Offset::Aligned(_) => Some(0),
        _ => None,
    };
    let after = match ops.get(k + 1) {
        Some(Operand::Imm(n)) => Some(Some(*n)),
        Some(_) => Some(None),
        None => None,
    };
    let structure = matches!(v.as_bytes(), [_, _, b'1'..=b'4', ..]) && isa == Isa::A32;
    let change = if *pre && structure {
        Some((size > 0).then_some(size))
    } else if *pre {
        Some(offset)
    } else {
        after
    };
    let symbol = matches!(
        &ops[k],
        Operand::Mem {
            offset: Offset::Reloc(..),
            ..
        }
    );
    Some(Transfer {
        store,
        base: if symbol { u8::MAX } else { base.n },
        offset,
        change,
        pieces: moved,
    })
}
