//! AArch64's optional extensions.

use super::simd::{Table, find};
use super::{signed, unsigned, x};
use crate::a64::lower::copy;
use crate::a64::parser::{Form, Offset, Operand, Vreg};
use Operand::{Imm, Mem, Reg, Vector};

/// Vector registers alone, in the order destination, first, second and third source.
const PLAIN: Table = &[
    ("aese", 0x4E28_4800),
    ("aesd", 0x4E28_5800),
    ("aesmc", 0x4E28_6800),
    ("aesimc", 0x4E28_7800),
    ("sha1c", 0x5E00_0000),
    ("sha1p", 0x5E00_1000),
    ("sha1m", 0x5E00_2000),
    ("sha1su0", 0x5E00_3000),
    ("sha256h", 0x5E00_4000),
    ("sha256h2", 0x5E00_5000),
    ("sha256su1", 0x5E00_6000),
    ("sha1h", 0x5E28_0800),
    ("sha1su1", 0x5E28_1800),
    ("sha256su0", 0x5E28_2800),
    ("eor3", 0xCE00_0000),
    ("bcax", 0xCE20_0000),
    ("sm3ss1", 0xCE40_0000),
    ("sha512h", 0xCE60_8000),
    ("sha512h2", 0xCE60_8400),
    ("sha512su1", 0xCE60_8800),
    ("rax1", 0xCE60_8C00),
    ("sm3partw1", 0xCE60_C000),
    ("sm3partw2", 0xCE60_C400),
    ("sm4ekey", 0xCE60_C800),
    ("sha512su0", 0xCEC0_8000),
    ("sm4e", 0xCEC0_8400),
    ("bfmmla", 0x6E40_EC00),
    ("smmla", 0x4E80_A400),
    ("ummla", 0x6E80_A400),
    ("usmmla", 0x4E80_AC00),
];

const ROUND: Table = &[
    ("sm3tt1a", 0xCE40_8000),
    ("sm3tt1b", 0xCE40_8400),
    ("sm3tt2a", 0xCE40_8800),
    ("sm3tt2b", 0xCE40_8C00),
];

/// By vector, then by element.
const DOT: &[(&str, u32, u32)] = &[
    ("bfdot", 0x2E40_FC00, 0x0F40_F000),
    ("sdot", 0x0E80_9400, 0x0F80_E000),
    ("udot", 0x2E80_9400, 0x2F80_E000),
    ("usdot", 0x0E80_9C00, 0x0F80_F000),
    ("sudot", 0, 0x0F00_F000),
];

const GENERAL: Table = &[
    ("cfinv", 0xD500_401F),
    ("xaflag", 0xD500_403F),
    ("axflag", 0xD500_405F),
    ("sb", 0xD503_30FF),
    ("retaa", 0xD65F_0BFF),
    ("retab", 0xD65F_0FFF),
    ("setf8", 0x3A00_080D),
    ("setf16", 0x3A00_480D),
    ("braaz", 0xD61F_081F),
    ("brabz", 0xD61F_0C1F),
    ("blraaz", 0xD63F_081F),
    ("blrabz", 0xD63F_0C1F),
    ("braa", 0xD71F_0800),
    ("brab", 0xD71F_0C00),
    ("blraa", 0xD73F_0800),
    ("blrab", 0xD73F_0C00),
    ("xpaci", 0xDAC1_43E0),
    ("xpacd", 0xDAC1_47E0),
    ("pacga", 0x9AC0_3000),
    ("subp", 0x9AC0_0000),
    ("subps", 0xBAC0_0000),
    ("gmi", 0x9AC0_1400),
    ("smax", 0x1AC0_6000),
    ("umax", 0x1AC0_6400),
    ("smin", 0x1AC0_6800),
    ("umin", 0x1AC0_6C00),
    ("abs", 0x5AC0_2000),
    ("cnt", 0x5AC0_1C00),
    ("ctz", 0x5AC0_1800),
    ("crc32b", 0x1AC0_4000),
    ("crc32h", 0x1AC0_4400),
    ("crc32w", 0x1AC0_4800),
    ("crc32x", 0x9AC0_4C00),
    ("crc32cb", 0x1AC0_5000),
    ("crc32ch", 0x1AC0_5400),
    ("crc32cw", 0x1AC0_5800),
    ("crc32cx", 0x9AC0_5C00),
];

fn number(v: &Vreg) -> u32 {
    v.n.into()
}

/// An element's index in the bits at 21 and 11, high bit last.
fn index(index: u8) -> u32 {
    let index = u32::from(index);
    (index & 1) << 21 | (index >> 1) << 11
}

pub(super) fn vector(name: &str, ops: &[Operand]) -> Option<u32> {
    if let Some(code) = find(PLAIN, name) {
        return ops
            .iter()
            .zip([0, 5, 16, 10])
            .try_fold(code, |code, (o, at)| {
                let Vector(v) = o else { return None };
                Some(code | number(v) << at)
            });
    }
    if let ("bfcvt", [Vector(d), Vector(n)]) = (name, ops) {
        return Some(0x1E63_4000 | number(n) << 5 | number(d));
    }
    if let ("bfcvtn" | "bfcvtn2", [Vector(d), Vector(n)]) = (name, ops) {
        let high = u32::from(name.ends_with('2')) << 30;
        return Some(0x0EA1_6800 | high | number(n) << 5 | number(d));
    }
    if name == "fjcvtzs" {
        let [Reg(d), Vector(n)] = ops else {
            return None;
        };
        return Some(0x1E7E_0000 | number(n) << 5 | x(d));
    }
    let [Vector(d), Vector(n), Vector(m), rest @ ..] = ops else {
        return None;
    };
    let whole = u32::from(d.bytes() == 16) << 30;
    let low = number(m) << 16 | number(n) << 5 | number(d);
    if let Some(code) = find(ROUND, name) {
        let Form::Element(4, index) = m.form else {
            return None;
        };
        return Some(code | u32::from(index) << 12 | low);
    }
    if let Some((_, each, element)) = DOT.iter().find(|(n, ..)| *n == name) {
        return Some(match m.form {
            Form::Element(4, at) => element | whole | index(at) | low,
            _ => each | whole | low,
        });
    }
    match (name, rest) {
        ("bfmlalb" | "bfmlalt", []) => {
            let top = u32::from(name.ends_with('t')) << 30;
            Some(match m.form {
                Form::Element(_, at) => {
                    let at = u32::from(at);
                    0x0FC0_F000 | top | (at & 3) << 20 | (at >> 2) << 11 | low
                }
                _ => 0x2EC0_FC00 | top | low,
            })
        }
        ("xar", [Imm(by)]) => Some(0xCE80_0000 | unsigned(*by, 6)? << 10 | low),
        ("fcmla", [Imm(turn)]) => {
            let turn = (turn / 90) as u32;
            let (Form::Lanes(_, lane) | Form::Element(lane, _)) = d.form else {
                return None;
            };
            let size = lane.trailing_zeros() << 22;
            Some(match m.form {
                Form::Element(4, at) => {
                    0x2F00_1000 | size | turn << 13 | index(at << 1) | whole | low
                }
                Form::Element(_, at) => 0x2F00_1000 | size | turn << 13 | index(at) | whole | low,
                _ => 0x2E00_C400 | size | turn << 11 | whole | low,
            })
        }
        ("fcadd", [Imm(turn)]) => {
            let Form::Lanes(_, lane) = d.form else {
                return None;
            };
            let size = lane.trailing_zeros() << 22;
            Some(0x2E00_E400 | size | u32::from(*turn == 270) << 12 | whole | low)
        }
        _ => None,
    }
}

pub(super) fn general(name: &str, ops: &[Operand]) -> Option<u32> {
    if let Some((kind, stage, hint)) = copy::parse(name) {
        let [to, from, size] = copy::registers(kind, ops)?;
        let base = match kind {
            copy::Kind::CopyForward => 0x1900_0400 | stage << 22 | hint << 12,
            copy::Kind::Copy => 0x1D00_0400 | stage << 22 | hint << 12,
            copy::Kind::SetTag => 0x1DC0_0400 | (stage << 2 | hint) << 12,
            copy::Kind::Set => 0x19C0_0400 | (stage << 2 | hint) << 12,
        };
        return Some(base | x(from) << 16 | x(size) << 5 | x(to));
    }
    if let ("smax" | "umax" | "smin" | "umin", [Reg(d), Reg(n), Imm(by)]) = (name, ops) {
        let which = ["smax", "umax", "smin", "umin"]
            .iter()
            .position(|s| *s == name)? as u32;
        let wide = u32::from(d.wide) << 31;
        let by = (*by as u32 & 0xFF) << 10;
        return Some(0x11C0_0000 | wide | which << 18 | by | x(n) << 5 | x(d));
    }
    if let Some(code) = find(GENERAL, name) {
        let code = match (name, ops) {
            ("smax" | "umax" | "smin" | "umin" | "abs" | "cnt" | "ctz", [Reg(d), ..]) if d.wide => {
                code | 1 << 31
            }
            _ => code,
        };
        // The first register is the destination only in the ones that name three or `xpac`.
        let places: &[u32] = match ops {
            [_, _, _] => &[0, 5, 16],
            [_, _] if matches!(name, "abs" | "cnt" | "ctz") => &[0, 5],
            [_, _] => &[5, 0],
            _ if name.starts_with("xpac") => &[0],
            _ => &[5],
        };
        return ops.iter().zip(places).try_fold(code, |code, (o, at)| {
            let Reg(g) = o else { return None };
            Some(code | x(g) << at)
        });
    }
    if let Some(code) = tags(name, ops) {
        return Some(code);
    }
    match (name, ops) {
        ("rmif", [Reg(n), Imm(by), Imm(mask)]) => {
            Some(0xBA00_0400 | unsigned(*by, 6)? << 15 | x(n) << 5 | unsigned(*mask, 4)?)
        }
        ("ldraa" | "ldrab", [Reg(t), Mem { base, offset, pre }]) => {
            let Offset::Imm(by) = offset else {
                return None;
            };
            let by = signed(by >> 3, 10)?;
            let key = u32::from(name == "ldrab") << 23;
            let split = (by >> 9) << 22 | (by & 0x1FF) << 12;
            Some(0xF820_0400 | key | split | u32::from(*pre) << 11 | x(base) << 5 | x(t))
        }
        _ if name.starts_with("ldapur") || name.starts_with("stlur") => {
            let [
                Reg(t),
                Mem {
                    base,
                    offset: Offset::Imm(by),
                    ..
                },
            ] = ops
            else {
                return None;
            };
            let load = name.starts_with('l');
            let rest = &name[if load { 6 } else { 5 }..];
            let (size, op) = match rest {
                "" => (2 | u32::from(t.wide), u32::from(load)),
                "b" => (0, u32::from(load)),
                "h" => (1, u32::from(load)),
                "sb" => (0, 3 - u32::from(t.wide)),
                "sh" => (1, 3 - u32::from(t.wide)),
                "sw" => (2, 2),
                _ => return None,
            };
            Some(0x1900_0000 | size << 30 | op << 22 | signed(*by, 9)? << 12 | x(base) << 5 | x(t))
        }
        _ => {
            let (op, rest) = match name.split_at_checked(3)? {
                ("pac", rest) => (0, rest),
                ("aut", rest) => (4, rest),
                _ => return None,
            };
            let (zero, rest) = match rest.as_bytes() {
                [b'i' | b'd', b'z', _] => (true, [rest.as_bytes()[0], rest.as_bytes()[2]]),
                [kind @ (b'i' | b'd'), key] => (false, [*kind, *key]),
                _ => return None,
            };
            let key = u32::from(rest[0] == b'd') << 1 | u32::from(rest[1] == b'b');
            let (d, n) = match ops {
                [Reg(d)] if zero => (d, 31),
                [Reg(d), Reg(n)] if !zero => (d, x(n)),
                _ => return None,
            };
            Some(0xDAC1_0000 | u32::from(zero) << 13 | (op | key) << 10 | n << 5 | x(d))
        }
    }
}

/// The instructions that make and store memory tags.
fn tags(name: &str, ops: &[Operand]) -> Option<u32> {
    if let ("irg", [Reg(d), Reg(n), rest @ ..]) = (name, ops) {
        let left_out = match rest {
            [Reg(m)] => x(m),
            _ => 31,
        };
        return Some(0x9AC0_1000 | left_out << 16 | x(n) << 5 | x(d));
    }
    if let ("cmpp", [Reg(n), Reg(m)]) = (name, ops) {
        return Some(0xBAC0_001F | x(m) << 16 | x(n) << 5);
    }
    if let ("addg" | "subg", [Reg(d), Reg(n), Imm(by), Imm(tag)]) = (name, ops) {
        let down = u32::from(name == "subg") << 30;
        let by = unsigned(by >> 4, 6)? << 16 | unsigned(*tag, 4)? << 10;
        return Some(0x9180_0000 | down | by | x(n) << 5 | x(d));
    }
    let at = usize::from(name == "stgp") + 1;
    let (Some(Reg(t)), Some(Mem { base, offset, pre })) = (ops.first(), ops.get(at)) else {
        return None;
    };
    let Offset::Imm(by) = offset else { return None };
    let (mode, by) = match ops.get(at + 1) {
        Some(Imm(after)) => (1, *after),
        _ if *pre => (3, *by),
        _ => (2, *by),
    };
    let place = x(base) << 5 | x(t);
    if name == "stgp" {
        let Reg(u) = &ops[1] else { return None };
        return Some(0x6800_0000 | mode << 23 | signed(by >> 4, 7)? << 15 | x(u) << 10 | place);
    }
    let by = signed(by >> 4, 9)? << 12;
    let code = match name {
        "ldg" => return Some(0xD960_0000 | by | place),
        "stg" => 0xD920_0000,
        "stzg" => 0xD960_0000,
        "st2g" => 0xD9A0_0000,
        "stz2g" => 0xD9E0_0000,
        _ => return None,
    };
    Some(code | mode << 10 | by | place)
}
