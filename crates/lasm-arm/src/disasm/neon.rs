//! AArch32 VFP and NEON, looked up in the encoder's tables. Both take A32's codes.

use super::a32::reg;
use super::{bits, float};
use crate::encode::neon::{
    ALT, BITWISE, BY_LANE, CRYPTO, DIFFERENT, DOT, FLOAT_SAME, SAME, SHIFTS, TWO, U, VFP_THREE,
    VFP_TWO,
};
use crate::encode::simd::Table;

/// Where each register's four bits and its odd one are.
const D: (u32, u32) = (12, 22);
const N: (u32, u32) = (16, 7);
const M: (u32, u32) = (0, 5);
const REGISTERS: u32 = 0x004F_F0AF;
const ONE_SOURCE: u32 = 0x0040_F02F;

fn v(code: u32, (low, odd): (u32, u32), kind: char) -> String {
    let (four, odd) = (bits(code, low, 4), bits(code, odd, 1));
    match kind {
        's' => format!("s{}", four << 1 | odd),
        'd' => format!("d{}", odd << 4 | four),
        _ => format!("q{}", (odd << 4 | four) >> 1),
    }
}

fn named(table: Table, code: u32) -> Option<&'static str> {
    table
        .iter()
        .find(|(_, c)| *c == code)
        .map(|(name, _)| *name)
}

/// The A32 code of a Thumb one, with no condition where A32 has one.
pub(super) fn from_thumb(code: u32) -> u32 {
    match code >> 24 {
        0xEF | 0xFF => 0xF200_0000 | (code >> 28 & 1) << 24 | code & 0x00FF_FFFF,
        0xF9 => 0xF400_0000 | code & 0x00FF_FFFF,
        0xEC..=0xEE => code & 0x0FFF_FFFF,
        _ => code,
    }
}

fn dregs(first: u32, count: u32, step: u32, lane: &str) -> String {
    let regs = (0..count).map(|k| format!("d{}{lane}", first + k * step));
    regs.collect::<Vec<_>>().join(", ")
}

/// The instructions on `q` registers alone, and the dot products.
fn fixed(code: u32) -> Option<String> {
    let [d, n, m] = [D, N, M].map(|at| v(code, at, 'q'));
    let alone = code >> 20 & 0xFFB == 0xF3B;
    let places = if alone { ONE_SOURCE } else { REGISTERS };
    if let Some(name) = named(CRYPTO, code & !places) {
        let kind = match name {
            "vmmla" => "bf16",
            "vummla" => "u8",
            _ if name.starts_with('v') => "s8",
            _ if name.starts_with("aes") => "8",
            _ => "32",
        };
        return Some(if alone {
            format!("{name}.{kind} {d}, {m}")
        } else {
            format!("{name}.{kind} {d}, {n}, {m}")
        });
    }
    let whole = bits(code, 6, 1) == 1;
    let kind = if whole { 'q' } else { 'd' };
    let op = code & !REGISTERS & !0x40;
    DOT.iter().find_map(|(name, each, element)| {
        let types = match *name {
            "vdot" => "bf16",
            "vsdot" | "vusdot" => "s8",
            _ => "u8",
        };
        let [d, n] = [D, N].map(|at| v(code, at, kind));
        if op == *each {
            return Some(format!("{name}.{types} {d}, {n}, {}", v(code, M, kind)));
        }
        let (m, index) = (bits(code, 0, 4), bits(code, 5, 1));
        (op == *element).then(|| format!("{name}.{types} {d}, {n}, d{m}[{index}]"))
    })
}

fn same(code: u32) -> Option<String> {
    let whole = bits(code, 6, 1) == 1;
    let kind = if whole { 'q' } else { 'd' };
    let [d, n, m] = [D, N, M].map(|at| v(code, at, kind));
    let op = code & 0xF10;
    if op == 0x110 {
        let name = named(BITWISE, code & (U | 3 << 20 | 0x110))?;
        return Some(format!("{name} {d}, {n}, {m}"));
    }
    let unsigned = code & U;
    if op >= 0xC10 && unsigned | op != U | 0xC10 {
        let name = named(FLOAT_SAME, unsigned | code & ALT | op)?;
        let size = if bits(code, 20, 1) == 1 { 16 } else { 32 };
        return Some(format!("{name}.f{size} {d}, {n}, {m}"));
    }
    let size = 8 << bits(code, 20, 2);
    let (name, letter) = match named(SAME, unsigned | op) {
        Some("vshl") => ("vshl", 's'),
        Some(name) => (name, signless(name, 's')),
        None => match named(SAME, op)? {
            "vmul" => ("vmul", 'p'),
            name => (name, 'u'),
        },
    };
    // A register shift names the shifted value first.
    let (n, m) = if name.ends_with("shl") {
        (m, n)
    } else {
        (n, m)
    };
    Some(format!("{name}.{letter}{size} {d}, {n}, {m}"))
}

/// `letter`, or `i` for an instruction whose type has no sign.
fn signless(name: &str, letter: char) -> char {
    let names = [
        "vadd", "vsub", "vtst", "vceq", "vmla", "vmls", "vmul", "vpadd", "vsri", "vsli", "vshl",
        "vclz", "vswp", "vtrn", "vuzp", "vzip",
    ];
    if names.contains(&name) || name.ends_with("hn") || name == "vshrn" || name == "vrshrn" {
        'i'
    } else {
        letter
    }
}

fn different(code: u32) -> Option<String> {
    let (op, size) = (code & 0xF00, bits(code, 20, 2));
    let unsigned = code & U;
    let narrow = 8 << size;
    if op == 0xE00 {
        let size = if size == 2 { 64 } else { narrow };
        let [n, m] = [N, M].map(|at| v(code, at, 'd'));
        return Some(format!("vmull.p{size} {}, {n}, {m}", v(code, D, 'q')));
    }
    let (name, letter) = match named(DIFFERENT, unsigned | op) {
        Some(name) => (name, signless(name, 's')),
        None => (named(DIFFERENT, op)?, 'u'),
    };
    let (shapes, size) = match name.as_bytes().last() {
        Some(b'n') => (['d', 'q', 'q'], 2 * narrow),
        Some(b'w') => (['q', 'q', 'd'], narrow),
        _ => (['q', 'd', 'd'], narrow),
    };
    let [d, n, m] = [(D, 0), (N, 1), (M, 2)].map(|(at, k)| v(code, at, shapes[k]));
    Some(format!("{name}.{letter}{size} {d}, {n}, {m}"))
}

fn by_lane(code: u32) -> Option<String> {
    let (op, size) = (code & 0xF00, bits(code, 20, 2));
    let top = code & U != 0;
    let (name, float) = match named(BY_LANE, op) {
        Some(name) => (name, false),
        None => (named(BY_LANE, op - 0x100)?, true),
    };
    let long = named(DIFFERENT, op).is_some() && name.ends_with('l') && name != "vmul";
    let letter = match (float, long && top) {
        (true, _) => 'f',
        (_, true) => 'u',
        _ => signless(name, 's'),
    };
    let whole = if top && !long { 'q' } else { 'd' };
    let d = v(code, D, if long { 'q' } else { whole });
    let lane = lane(code, size == 1);
    Some(format!(
        "{name}.{letter}{} {d}, {}, {lane}",
        8 << size,
        v(code, N, whole)
    ))
}

/// The lane an instruction multiplies by, whose index is in its register's top bits.
fn lane(code: u32, halves: bool) -> String {
    if halves {
        let index = bits(code, 5, 1) << 1 | bits(code, 3, 1);
        format!("d{}[{index}]", bits(code, 0, 3))
    } else {
        format!("d{}[{}]", bits(code, 0, 4), bits(code, 5, 1))
    }
}

/// The instructions with one source.
fn two(code: u32) -> Option<String> {
    let whole = if bits(code, 6, 1) == 1 { 'q' } else { 'd' };
    let [d, m] = [D, M].map(|at| v(code, at, whole));
    let size = 8 << bits(code, 18, 2);
    let op = code & 0x3_0780;
    let half = |name: &str, types: &str| {
        let (d, m) = (v(code, D, 'd'), v(code, M, 'q'));
        Some(format!("{name}.{types} {d}, {m}"))
    };
    let long = |name: &str, types: &str, by: &str| {
        let (d, m) = (v(code, D, 'q'), v(code, M, 'd'));
        Some(format!("{name}.{types} {d}, {m}{by}"))
    };
    match code & 0x3_07C0 {
        0x2_0200 => return half("vmovn", &format!("i{}", 2 * size)),
        0x2_0240 => return half("vqmovun", &format!("s{}", 2 * size)),
        0x2_0280 => return half("vqmovn", &format!("s{}", 2 * size)),
        0x2_02C0 => return half("vqmovn", &format!("u{}", 2 * size)),
        0x2_0300 => return long("vshll", &format!("i{size}"), &format!(", #{size}")),
        0x2_0600 => return half("vcvt", "f16.f32"),
        0x2_0640 => return half("vcvt", "bf16.f32"),
        0x2_0700 => return long("vcvt", "f32.f16", ""),
        _ => {}
    }
    if op >= 0x3_0600 {
        let (to, from) =
            [('f', 's'), ('f', 'u'), ('s', 'f'), ('u', 'f')][bits(code, 7, 2) as usize];
        return Some(format!("vcvt.{to}{size}.{from}{size} {d}, {m}"));
    }
    if (0x3_0000..0x3_0400).contains(&op) {
        let mode = ["a", "n", "p", "m"][bits(code, 8, 2) as usize];
        let to = if bits(code, 7, 1) == 1 { 'u' } else { 's' };
        return Some(format!("vcvt{mode}.{to}{size}.f{size} {d}, {m}"));
    }
    let (name, letter) = if let Some(name) = named(TWO, op) {
        let letter = match name {
            "vrecpe" | "vrsqrte" => 'u',
            "vceq" => 'i',
            _ if name.starts_with("vrint") => 'f',
            _ => signless(name, 's'),
        };
        (name, letter)
    } else if op >> 16 == 1 {
        (named(TWO, op - 0x400)?, 'f')
    } else if op >= 0x3_0500 {
        (named(TWO, op - 0x100)?, 'f')
    } else {
        (named(TWO, op - 0x80)?, 'u')
    };
    Some(match name {
        "vmvn" | "vswp" => format!("{name} {d}, {m}"),
        "vcnt" => format!("vcnt.8 {d}, {m}"),
        _ if name.starts_with("vrev") => format!("{name}.{size} {d}, {m}"),
        _ if name.starts_with("vc") && op >> 16 == 1 => {
            format!("{name}.{letter}{size} {d}, {m}, #0")
        }
        _ => format!("{name}.{letter}{size} {d}, {m}"),
    })
}

fn shift(code: u32) -> Option<String> {
    let whole = if bits(code, 6, 1) == 1 { 'q' } else { 'd' };
    let [d, m] = [D, M].map(|at| v(code, at, whole));
    let field = bits(code, 7, 1) << 6 | bits(code, 16, 6);
    let lane = 8 << (31 - (field >> 3).leading_zeros());
    let op = code & 0xF00;
    let unsigned = code & U;
    let (left, right) = (field - lane, 2 * lane - field);
    if op >= 0xC00 {
        let size = if op & 0x200 == 0 { 16 } else { 32 };
        let fixed = if unsigned == 0 { 's' } else { 'u' };
        let types = if op & 0x100 == 0 {
            format!("f{size}.{fixed}{size}")
        } else {
            format!("{fixed}{size}.f{size}")
        };
        return Some(format!("vcvt.{types} {d}, {m}, #{}", 64 - (field & 63)));
    }
    if op == 0xA00 {
        let letter = if unsigned == 0 { 's' } else { 'u' };
        let (d, m) = (v(code, D, 'q'), v(code, M, 'd'));
        return Some(if left == 0 {
            format!("vmovl.{letter}{lane} {d}, {m}")
        } else {
            format!("vshll.{letter}{lane} {d}, {m}, #{left}")
        });
    }
    let narrows = op == 0x800 || op == 0x900;
    let op = if narrows { code & 0xF40 } else { op };
    let (name, letter) = match named(SHIFTS, unsigned | op) {
        Some(name) => (name, signless(name, 's')),
        None => (named(SHIFTS, op)?, 'u'),
    };
    if narrows {
        let (d, m) = (v(code, D, 'd'), v(code, M, 'q'));
        return Some(format!("{name}.{letter}{} {d}, {m}, #{right}", 2 * lane));
    }
    let by = if op >= 0x500 { left } else { right };
    Some(format!("{name}.{letter}{lane} {d}, {m}, #{by}"))
}

fn immediate(code: u32) -> String {
    let d = v(code, D, if bits(code, 6, 1) == 1 { 'q' } else { 'd' });
    let byte = bits(code, 24, 1) << 7 | bits(code, 16, 3) << 4 | bits(code, 0, 4);
    let (mode, inverse) = (bits(code, 8, 4), bits(code, 5, 1) == 1);
    let name = match (mode & 1 == 1 && mode < 12, inverse) {
        (false, false) => "vmov",
        (false, true) => "vmvn",
        (true, false) => "vorr",
        (true, true) => "vbic",
    };
    match mode {
        0..=7 => format!("{name}.i32 {d}, #{}", byte << (8 * (mode >> 1))),
        8..=11 => format!("{name}.i16 {d}, #{}", byte << (8 * (mode >> 1 & 1))),
        12 => format!("{name}.i32 {d}, #{}", byte << 8 | 0xFF),
        13 => format!("{name}.i32 {d}, #{}", byte << 16 | 0xFFFF),
        14 if inverse => {
            let ones = (0..8).filter(|k| byte >> k & 1 == 1);
            let mask = ones.fold(0u64, |all, k| all | 0xFF << (8 * k));
            format!("vmov.i64 {d}, #{mask:#x}")
        }
        14 => format!("vmov.i8 {d}, #{byte}"),
        _ => format!("vmov.f32 {d}, #{}", float(byte)),
    }
}

fn vector(code: u32) -> Option<String> {
    if bits(code, 23, 1) == 0 {
        return same(code);
    }
    if bits(code, 4, 1) == 1 {
        return if bits(code, 19, 3) == 0 && bits(code, 7, 1) == 0 {
            Some(immediate(code))
        } else {
            shift(code)
        };
    }
    if bits(code, 20, 2) < 3 {
        return if bits(code, 6, 1) == 0 {
            different(code)
        } else {
            by_lane(code)
        };
    }
    let whole = if bits(code, 6, 1) == 1 { 'q' } else { 'd' };
    let [d, n, m] = [D, N, M].map(|at| v(code, at, whole));
    if code & U == 0 {
        return Some(format!("vext.8 {d}, {n}, {m}, #{}", bits(code, 8, 4)));
    }
    if bits(code, 11, 1) == 0 {
        return two(code);
    }
    if bits(code, 10, 1) == 0 {
        let name = ["vtbl", "vtbx"][bits(code, 6, 1) as usize];
        let first = bits(code, 7, 1) << 4 | bits(code, 16, 4);
        let list = dregs(first, bits(code, 8, 2) + 1, 1, "");
        let [d, m] = [D, M].map(|at| v(code, at, 'd'));
        return Some(format!("{name}.8 {d}, {{{list}}}, {m}"));
    }
    let place = bits(code, 16, 4);
    let size = place.trailing_zeros();
    (size < 3).then(|| {
        let from = v(code, M, 'd');
        format!("vdup.{} {d}, {from}[{}]", 8 << size, place >> (size + 1))
    })
}

/// `vld1` to `vld4` and the stores.
fn structure(code: u32) -> Option<String> {
    let first = bits(code, 22, 1) << 4 | bits(code, 12, 4);
    let way = ["vst", "vld"][bits(code, 21, 1) as usize];
    let after = match bits(code, 0, 4) {
        15 => String::new(),
        13 => "!".into(),
        m => format!(", {}", reg(m)),
    };
    let n = reg(bits(code, 16, 4));
    let at = |align: u32| match align {
        0 => format!("[{n}]{after}"),
        bits => format!("[{n}:{bits}]{after}"),
    };
    if bits(code, 23, 1) == 0 {
        let (many, count, step) = match bits(code, 8, 4) {
            7 => (1, 1, 1),
            10 => (1, 2, 1),
            6 => (1, 3, 1),
            2 => (1, 4, 1),
            8 => (2, 2, 1),
            9 => (2, 2, 2),
            3 => (2, 4, 1),
            4 => (3, 3, 1),
            5 => (3, 3, 2),
            0 => (4, 4, 1),
            1 => (4, 4, 2),
            _ => return None,
        };
        let align = [0, 64, 128, 256][bits(code, 4, 2) as usize];
        let list = dregs(first, count, step, "");
        let size = 8 << bits(code, 6, 2);
        return Some(format!("{way}{many}.{size} {{{list}}}, {}", at(align)));
    }
    let (size, many) = (bits(code, 10, 2), bits(code, 8, 2) + 1);
    if size == 3 {
        let size = bits(code, 6, 2);
        let align = match (bits(code, 4, 1), many, size) {
            (0, ..) => 0,
            (_, 4, 2) => 64,
            (_, 4, 3) => 128,
            _ => (8 * many) << size,
        };
        let apart = bits(code, 5, 1);
        let (count, step) = if many == 1 {
            (1 + apart, 1)
        } else {
            (many, 1 + apart)
        };
        let list = dregs(first, count, step, "[]");
        let size = 8 << size.min(2);
        return Some(format!("{way}{many}.{size} {{{list}}}, {}", at(align)));
    }
    let field = bits(code, 4, 4);
    let apart = if size > 0 { field >> size & 1 } else { 0 };
    let align = match (field & if size == 2 { 3 } else { 1 }, many, size) {
        (0, ..) => 0,
        (1, 4, 2) => 64,
        _ => (8 * many) << size,
    };
    let index = format!("[{}]", field >> (size + 1));
    let list = dregs(first, many, 1 + apart, &index);
    Some(format!(
        "{way}{many}.{} {{{list}}}, {}",
        8 << size,
        at(align)
    ))
}

/// The loads and stores of `s` and `d` registers, and the moves of two core registers.
fn transfer(code: u32, c: &str) -> Option<String> {
    let load = bits(code, 20, 1) == 1;
    let n = reg(bits(code, 16, 4));
    let cp = bits(code, 8, 4);
    let kind = if cp == 11 { 'd' } else { 's' };
    if code & 0x0FE0_0ED0 == 0x0C40_0A10 {
        let pair = format!("{}, {n}", reg(bits(code, 12, 4)));
        let single = bits(code, 0, 4) << 1 | bits(code, 5, 1);
        let to = match kind {
            'd' => v(code, M, 'd'),
            _ => format!("s{single}, s{}", single + 1),
        };
        return Some(if load {
            format!("vmov{c} {pair}, {to}")
        } else {
            format!("vmov{c} {to}, {pair}")
        });
    }
    let (up, write) = (bits(code, 23, 1), bits(code, 21, 1));
    let words = bits(code, 0, 8);
    let first = v(code, D, kind);
    if bits(code, 24, 1) == 1 && write == 0 {
        let name = if load { "vldr" } else { "vstr" };
        let (half, by) = if cp == 9 { (".16", 2) } else { ("", 4) };
        let minus = if up == 0 { "-" } else { "" };
        return Some(format!(
            "{name}{c}{half} {first}, [{n}, #{minus}{}]",
            words * by
        ));
    }
    let name = if load { "vldm" } else { "vstm" };
    let mode = match (bits(code, 24, 1), up) {
        (0, 1) => "ia",
        (1, 0) => "db",
        _ => return None,
    };
    let count = if kind == 'd' { words / 2 } else { words };
    let start: u32 = first[1..].parse().ok()?;
    if cp == 9 || count == 0 || start + count > 32 {
        return None;
    }
    let bang = if write == 1 { "!" } else { "" };
    let last = start + count - 1;
    Some(format!(
        "{name}{mode}{c} {n}{bang}, {{{first}-{kind}{last}}}"
    ))
}

/// Between core registers and `s` registers, lanes or the status register.
fn moves(code: u32, c: &str) -> Option<String> {
    let t = reg(bits(code, 12, 4));
    let load = bits(code, 20, 1) == 1;
    match code & 0x0FFF_0FFF {
        0x0EE1_0A10 => return Some(format!("vmsr{c} fpscr, {t}")),
        0x0EF1_0A10 if t == "pc" => return Some(format!("vmrs{c} APSR_nzcv, fpscr")),
        0x0EF1_0A10 => return Some(format!("vmrs{c} {t}, fpscr")),
        _ => {}
    }
    if bits(code, 8, 4) != 11 {
        let half = if bits(code, 8, 4) == 9 { ".f16" } else { "" };
        let s = v(code, N, 's');
        return Some(if load {
            format!("vmov{c}{half} {t}, {s}")
        } else {
            format!("vmov{c}{half} {s}, {t}")
        });
    }
    let high = bits(code, 23, 1) == 1;
    if high && !load {
        let kind = if bits(code, 21, 1) == 1 { 'q' } else { 'd' };
        let size = match (bits(code, 22, 1), bits(code, 5, 1)) {
            (1, _) => 8,
            (_, 1) => 16,
            _ => 32,
        };
        return Some(format!("vdup{c}.{size} {}, {t}", v(code, N, kind)));
    }
    let field = bits(code, 21, 2) << 2 | bits(code, 5, 2);
    let (size, index) = match field {
        8.. => (8, field & 7),
        _ if field & 1 == 1 => (16, field >> 1),
        _ => (32, field >> 2),
    };
    let lane = format!("{}[{index}]", v(code, N, 'd'));
    let letter = match (size, high) {
        (32, _) => "",
        (_, true) => "u",
        _ => "s",
    };
    Some(if load {
        format!("vmov{c}.{letter}{size} {t}, {lane}")
    } else {
        format!("vmov{c}.{size} {lane}, {t}")
    })
}

fn arithmetic(code: u32, c: &str) -> Option<String> {
    let (size, kind) = match bits(code, 8, 4) {
        9 => (16, 's'),
        10 => (32, 's'),
        11 => (64, 'd'),
        _ => return None,
    };
    let [d, n, m] = [D, N, M].map(|at| v(code, at, kind));
    let op = code & 0xFFB0_0040;
    if op & 0x0FB0_0000 != 0x0EB0_0000 {
        let name = named(VFP_THREE, op)?;
        return Some(format!("{name}{c}.f{size} {d}, {n}, {m}"));
    }
    if bits(code, 6, 1) == 0 {
        let byte = bits(code, 16, 4) << 4 | bits(code, 0, 4);
        return Some(format!("vmov{c}.f{size} {d}, #{}", float(byte)));
    }
    let top = bits(code, 7, 1) == 1;
    let (sd, sm) = (v(code, D, 's'), v(code, M, 's'));
    let whole = |signed: bool| if signed { 's' } else { 'u' };
    if code >> 28 != 0 {
        match bits(code, 16, 4) {
            0 if size == 32 => {
                let name = if top { "vins" } else { "vmovx" };
                return Some(format!("{name}.f16 {d}, {m}"));
            }
            mode @ 12.. => {
                let mode = ["a", "n", "p", "m"][mode as usize & 3];
                let to = whole(top);
                return Some(format!("vcvt{mode}.{to}32.f{size} {sd}, {m}"));
            }
            _ => {}
        }
    } else {
        match bits(code, 16, 4) {
            op @ (2 | 3) => {
                let name = if top { "vcvtt" } else { "vcvtb" };
                return Some(match (op, size) {
                    (3, 16) => format!("{name}{c}.bf16.f32 {sd}, {sm}"),
                    (2, _) => format!("{name}{c}.f{size}.f16 {d}, {sm}"),
                    _ => format!("{name}{c}.f16.f{size} {sd}, {m}"),
                });
            }
            5 if code & 0x2F == 0 => {
                let name = if top { "vcmpe" } else { "vcmp" };
                return Some(format!("{name}{c}.f{size} {d}, #0.0"));
            }
            7 if top => {
                return match size {
                    32 => Some(format!("vcvt{c}.f64.f32 {}, {m}", v(code, D, 'd'))),
                    64 => Some(format!("vcvt{c}.f32.f64 {sd}, {m}")),
                    _ => None,
                };
            }
            8 => return Some(format!("vcvt{c}.f{size}.{}32 {d}, {sm}", whole(top))),
            9 if size == 64 => return Some(format!("vjcvt{c}.s32.f64 {sd}, {m}")),
            op @ (12 | 13) => {
                let name = if top { "vcvt" } else { "vcvtr" };
                return Some(format!("{name}{c}.{}32.f{size} {sd}, {m}", whole(op == 13)));
            }
            op @ (10 | 11 | 14 | 15) => {
                let fixed = if top { 32 } else { 16 };
                let left = bits(code, 0, 4) << 1 | bits(code, 5, 1);
                let places = i64::from(fixed) - i64::from(left);
                let fixed = format!("{}{fixed}", whole(op & 1 == 0));
                let types = if op < 12 {
                    format!("f{size}.{fixed}")
                } else {
                    format!("{fixed}.f{size}")
                };
                return Some(format!("vcvt{c}.{types} {d}, {d}, #{places}"));
            }
            _ => {}
        }
    }
    let name = named(VFP_TWO, code & 0xFFBF_00C0)?;
    Some(format!("{name}{c}.f{size} {d}, {m}"))
}

/// The complex numbers and the half precision multiplies that widen.
fn extension(code: u32) -> Option<String> {
    let whole = bits(code, 6, 1) == 1;
    let kind = if whole { 'q' } else { 'd' };
    let [d, n, m] = [D, N, M].map(|at| v(code, at, kind));
    let lanes = bits(code, 25, 1) == 1;
    if code & 0xFDB0_0F10 == 0xFC30_0810 {
        let name = if whole { "vfmat" } else { "vfmab" };
        let [d, n, m] = [D, N, M].map(|at| v(code, at, 'q'));
        let m = if lanes { lane(code, true) } else { m };
        return Some(format!("{name}.bf16 {d}, {n}, {m}"));
    }
    if code & 0xF10 == 0x810 {
        let from = if whole { 'd' } else { 's' };
        let [n, m] = [N, M].map(|at| v(code, at, from));
        let (minus, m) = match (lanes, whole) {
            (false, _) => (bits(code, 23, 1), m),
            (_, true) => (bits(code, 20, 1), lane(code, true)),
            _ => {
                let s = bits(code, 0, 3) << 1 | bits(code, 5, 1);
                (bits(code, 20, 1), format!("s{s}[{}]", bits(code, 3, 1)))
            }
        };
        let name = if minus == 1 { "vfmsl" } else { "vfmal" };
        return Some(format!("{name}.f16 {d}, {n}, {m}"));
    }
    if code & 0xF10 != 0x800 {
        return None;
    }
    if lanes {
        let turn = bits(code, 20, 2) * 90;
        let (size, m) = if bits(code, 23, 1) == 1 {
            (32, format!("{}[0]", v(code, M, 'd')))
        } else {
            (16, lane(code, false))
        };
        return Some(format!("vcmla.f{size} {d}, {n}, {m}, #{turn}"));
    }
    let size = if bits(code, 20, 1) == 1 { 32 } else { 16 };
    let (name, turn) = if bits(code, 21, 1) == 1 {
        ("vcmla", bits(code, 23, 2) * 90)
    } else {
        ("vcadd", 90 + bits(code, 24, 1) * 180)
    };
    Some(format!("{name}.f{size} {d}, {n}, {m}, #{turn}"))
}

/// `code` has no condition where it can take one, which is then `c`.
pub(super) fn decode(code: u32, c: &str) -> Option<String> {
    if let Some(text) = fixed(code) {
        return Some(text);
    }
    let float = (9..12).contains(&bits(code, 8, 4));
    match code >> 24 {
        0xF2 | 0xF3 => vector(code),
        0xF4 if bits(code, 20, 1) == 0 => structure(code),
        0x0C | 0x0D if float => transfer(code, c),
        0x0E if float && bits(code, 4, 1) == 1 => moves(code, c),
        0x0E | 0xFE if float => arithmetic(code, c),
        0xFC..=0xFE => extension(code),
        _ => None,
    }
}
