//! AArch64 scalar floating point and NEON, looked up in the encoder's tables.

use super::a64::{base, reg};
use super::{COND, bits, float};
use crate::encode::simd::{
    ACROSS, BITWISE, BY_ELEMENT, CONVERT, DIFFERENT, FLOAT_ACROSS, FLOAT_SAME, FLOAT_UNARY,
    ONE_SOURCE, PERMUTE, SAME, SCALAR, SHIFT_LEFT, SHIFT_RIGHT, THREE_SOURCES, TWO_SOURCES, Table,
    UNARY,
};

const Q: u32 = 1 << 30;
const U: u32 = 1 << 29;
const ALT: u32 = 1 << 23;
/// The size field of an instruction that has one.
const SIZE: u32 = 3 << 22;

/// Each instruction with its registers' shapes, destination first.
const FIXED: &[(&str, u32, &str)] = &[
    ("aese", 0x4E28_4800, "16b 16b"),
    ("aesd", 0x4E28_5800, "16b 16b"),
    ("aesmc", 0x4E28_6800, "16b 16b"),
    ("aesimc", 0x4E28_7800, "16b 16b"),
    ("sha1c", 0x5E00_0000, "q s 4s"),
    ("sha1p", 0x5E00_1000, "q s 4s"),
    ("sha1m", 0x5E00_2000, "q s 4s"),
    ("sha1su0", 0x5E00_3000, "4s 4s 4s"),
    ("sha256h", 0x5E00_4000, "q q 4s"),
    ("sha256h2", 0x5E00_5000, "q q 4s"),
    ("sha256su1", 0x5E00_6000, "4s 4s 4s"),
    ("sha1h", 0x5E28_0800, "s s"),
    ("sha1su1", 0x5E28_1800, "4s 4s"),
    ("sha256su0", 0x5E28_2800, "4s 4s"),
    ("eor3", 0xCE00_0000, "16b 16b 16b 16b"),
    ("bcax", 0xCE20_0000, "16b 16b 16b 16b"),
    ("sm3ss1", 0xCE40_0000, "4s 4s 4s 4s"),
    ("sha512h", 0xCE60_8000, "q q 2d"),
    ("sha512h2", 0xCE60_8400, "q q 2d"),
    ("sha512su1", 0xCE60_8800, "2d 2d 2d"),
    ("rax1", 0xCE60_8C00, "2d 2d 2d"),
    ("sm3partw1", 0xCE60_C000, "4s 4s 4s"),
    ("sm3partw2", 0xCE60_C400, "4s 4s 4s"),
    ("sm4ekey", 0xCE60_C800, "4s 4s 4s"),
    ("sha512su0", 0xCEC0_8000, "2d 2d"),
    ("sm4e", 0xCEC0_8400, "4s 4s"),
    ("bfmmla", 0x6E40_EC00, "4s 8h 8h"),
    ("smmla", 0x4E80_A400, "4s 16b 16b"),
    ("ummla", 0x6E80_A400, "4s 16b 16b"),
    ("usmmla", 0x4E80_AC00, "4s 16b 16b"),
    ("bfcvt", 0x1E63_4000, "h s"),
    ("bfcvtn", 0x0EA1_6800, "4h 4s"),
    ("bfcvtn2", 0x4EA1_6800, "8h 4s"),
    ("bfdot", 0x2E40_FC00, "2s 4h 4h"),
    ("bfdot", 0x6E40_FC00, "4s 8h 8h"),
    ("bfmlalb", 0x2EC0_FC00, "4s 8h 8h"),
    ("bfmlalt", 0x6EC0_FC00, "4s 8h 8h"),
    ("sdot", 0x0E80_9400, "2s 8b 8b"),
    ("sdot", 0x4E80_9400, "4s 16b 16b"),
    ("udot", 0x2E80_9400, "2s 8b 8b"),
    ("udot", 0x6E80_9400, "4s 16b 16b"),
    ("usdot", 0x0E80_9C00, "2s 8b 8b"),
    ("usdot", 0x4E80_9C00, "4s 16b 16b"),
    ("fmlal", 0x0E20_EC00, "2s 2h 2h"),
    ("fmlal", 0x4E20_EC00, "4s 4h 4h"),
    ("fmlsl", 0x0EA0_EC00, "2s 2h 2h"),
    ("fmlsl", 0x4EA0_EC00, "4s 4h 4h"),
    ("fmlal2", 0x2E20_CC00, "2s 2h 2h"),
    ("fmlal2", 0x6E20_CC00, "4s 4h 4h"),
    ("fmlsl2", 0x2EA0_CC00, "2s 2h 2h"),
    ("fmlsl2", 0x6EA0_CC00, "4s 4h 4h"),
];

/// The scalar instructions on two or three registers of one size, and the sizes they take as bits.
const SCALARS: &[(&str, u32)] = &[
    ("sqadd uqadd sqsub uqsub sqshl uqshl sqrshl uqrshl", 15),
    ("suqadd usqadd sqabs sqneg", 15),
    ("sqdmulh sqrdmulh sqrdmlah sqrdmlsh", 6),
    ("add sub sshl ushl srshl urshl abs neg", 8),
    ("cmgt cmge cmtst cmhi cmhs cmeq cmlt cmle", 8),
];

fn takes(name: &str, size: u32) -> bool {
    let sizes = SCALARS
        .iter()
        .find(|(names, _)| names.split(' ').any(|n| n == name));
    sizes.is_some_and(|(_, sizes)| sizes >> size & 1 == 1)
}

fn named(table: Table, code: u32) -> Option<&'static str> {
    table
        .iter()
        .find(|(_, c)| *c == code)
        .map(|(name, _)| *name)
}

const LETTERS: [&str; 5] = ["b", "h", "s", "d", "q"];

/// A register of `size` lanes that fill it, or half of it.
fn shape(size: u32, whole: bool) -> String {
    format!(
        "{}{}",
        (8 << u32::from(whole)) >> size,
        LETTERS[size as usize]
    )
}

/// A register as `shape` has it: a lane's letter alone is a scalar.
fn v(n: u32, shape: &str) -> String {
    if shape.starts_with(|c: char| c.is_ascii_digit()) {
        format!("v{n}.{shape}")
    } else {
        format!("{shape}{n}")
    }
}

fn fixed(code: u32) -> Option<String> {
    let places = [0, 5, 16, 10];
    FIXED.iter().find_map(|(name, op, shapes)| {
        let shapes: Vec<&str> = shapes.split(' ').collect();
        let fields = places.iter().take(shapes.len());
        if code & !fields.clone().fold(0, |all, at| all | 31 << at) != *op {
            return None;
        }
        let regs = fields
            .zip(&shapes)
            .map(|(at, shape)| v(bits(code, *at, 5), shape));
        Some(format!("{name} {}", regs.collect::<Vec<_>>().join(", ")))
    })
}

fn scalar(code: u32) -> Option<String> {
    let [d, n, m, a] = [0, 5, 16, 10].map(|at| bits(code, at, 5));
    let kind = bits(code, 22, 2);
    let wide = code >> 31 == 1;
    let op = bits(code, 16, 5);
    if code & 0x7F20_FC00 == 0x1E20_0000 {
        let g = |n| reg(n, wide);
        let letter = ["s", "d", "", "h"][kind as usize];
        return match (op, kind) {
            (30, 1) if !wide => Some(format!("fjcvtzs {}, d{n}", g(d))),
            (14, 2) if wide => Some(format!("fmov {}, v{n}.d[1]", g(d))),
            (15, 2) if wide => Some(format!("fmov v{d}.d[1], {}", g(n))),
            (_, 2) => None,
            (6 | 7, 0) if wide => None,
            (6 | 7, 1) if !wide => None,
            (6, _) => Some(format!("fmov {}, {letter}{n}", g(d))),
            (7, _) => Some(format!("fmov {letter}{d}, {}", g(n))),
            _ => {
                let name = named(CONVERT, op << 16)?;
                Some(if name.ends_with("cvtf") {
                    format!("{name} {letter}{d}, {}", g(n))
                } else {
                    format!("{name} {}, {letter}{n}", g(d))
                })
            }
        };
    }
    if kind == 2 {
        return None;
    }
    let letter = ["s", "d", "", "h"][kind as usize];
    let r = |n: u32| format!("{letter}{n}");
    if code & 0x7F20_0000 == 0x1E00_0000 {
        let name = named(CONVERT, op << 16)?;
        let places = 64 - bits(code, 10, 6);
        if !wide && places > 32 {
            return None;
        }
        return match name {
            "scvtf" | "ucvtf" => Some(format!("{name} {}, {}, #{places}", r(d), reg(n, wide))),
            "fcvtzs" | "fcvtzu" => Some(format!("{name} {}, {}, #{places}", reg(d, wide), r(n))),
            _ => None,
        };
    }
    if wide {
        return None;
    }
    if bits(code, 24, 1) == 1 {
        let name = named(THREE_SOURCES, code & (1 << 21 | 1 << 15))?;
        return Some(format!("{name} {}, {}, {}, {}", r(d), r(n), r(m), r(a)));
    }
    let cond = COND.get(bits(code, 12, 4) as usize);
    match bits(code, 10, 2) {
        1 => {
            let name = ["fccmp", "fccmpe"][bits(code, 4, 1) as usize];
            let flags = bits(code, 0, 4);
            return Some(format!("{name} {}, {}, #{flags}, {}", r(n), r(m), cond?));
        }
        2 => {
            let name = named(TWO_SOURCES, bits(code, 12, 4) << 12)?;
            return Some(format!("{name} {}, {}, {}", r(d), r(n), r(m)));
        }
        3 => return Some(format!("fcsel {}, {}, {}, {}", r(d), r(n), r(m), cond?)),
        _ => {}
    }
    if bits(code, 12, 1) == 1 {
        let value = float(bits(code, 13, 8));
        return (n == 0).then(|| format!("fmov {}, #{value}", r(d)));
    }
    if bits(code, 13, 1) == 1 {
        let name = ["fcmp", "fcmpe"][bits(code, 4, 1) as usize];
        return match (d & 15, m) {
            (0, _) => Some(format!("{name} {}, {}", r(n), r(m))),
            (8, 0) => Some(format!("{name} {}, #0.0", r(n))),
            _ => None,
        };
    }
    if bits(code, 14, 1) == 0 {
        return None;
    }
    let op = bits(code, 15, 6);
    if op >> 2 == 1 {
        let to = ["s", "d", "", "h"][op as usize & 3];
        return (!to.is_empty() && to != letter).then(|| format!("fcvt {to}{d}, {}", r(n)));
    }
    let name = named(ONE_SOURCE, op << 15).filter(|_| op < 16 || kind < 2)?;
    Some(format!("{name} {}, {}", r(d), r(n)))
}

/// `dup`, `ins`, `smov` and `umov`.
fn copy(code: u32) -> Option<String> {
    let (d, n) = (bits(code, 0, 5), bits(code, 5, 5));
    let (place, op) = (bits(code, 16, 5), bits(code, 11, 4));
    let size = place.trailing_zeros();
    if size > 3 {
        return None;
    }
    let (index, letter) = (place >> (size + 1), LETTERS[size as usize]);
    let whole = code & Q != 0;
    let to = shape(size, whole);
    let g = reg(n, size == 3);
    if code & U != 0 {
        let from = op >> size;
        return (whole && code & SCALAR == 0)
            .then(|| format!("mov v{d}.{letter}[{index}], v{n}.{letter}[{from}]"));
    }
    if code & SCALAR != 0 {
        return (op == 0).then(|| format!("mov {letter}{d}, v{n}.{letter}[{index}]"));
    }
    match op {
        0 | 1 if size == 3 && !whole => None,
        0 => Some(format!("dup v{d}.{to}, v{n}.{letter}[{index}]")),
        1 => Some(format!("dup v{d}.{to}, {g}")),
        3 if whole => Some(format!("mov v{d}.{letter}[{index}], {g}")),
        5 if size < 2 + u32::from(whole) => {
            Some(format!("smov {}, v{n}.{letter}[{index}]", reg(d, whole)))
        }
        7 if whole == (size == 3) => {
            Some(format!("umov {}, v{n}.{letter}[{index}]", reg(d, whole)))
        }
        _ => None,
    }
}

/// Three registers of one shape, or two of them.
fn same(name: &str, size: u32, code: u32, count: usize) -> Option<String> {
    let whole = code & Q != 0;
    let one = code & SCALAR != 0;
    if !one && size == 3 && !whole {
        return None;
    }
    let shape = if one {
        LETTERS[size as usize].into()
    } else {
        shape(size, whole)
    };
    let regs = [0, 5, 16].map(|at| v(bits(code, at, 5), &shape));
    Some(format!("{name} {}", regs[..count].join(", ")))
}

fn three(code: u32) -> Option<String> {
    let op = code & (31 << 11 | U);
    let size = bits(code, 22, 2);
    if bits(code, 14, 2) == 3 {
        let name = named(FLOAT_SAME, code & (U | ALT | 7 << 11))?;
        return float_three(name, 2 + bits(code, 22, 1), code);
    }
    if code & 31 << 11 == 3 << 11 {
        let name = named(BITWISE, code & (U | SIZE))?;
        return (code & SCALAR == 0).then(|| same(name, 0, code, 3))?;
    }
    let name = named(SAME, op)?;
    let fits = if code & SCALAR != 0 {
        takes(name, size)
    } else {
        match name {
            "pmul" => size == 0,
            "sqdmulh" | "sqrdmulh" => size == 1 || size == 2,
            "mla" | "mls" | "mul" => size < 3,
            _ if name.starts_with(['s', 'u']) && !name.contains("shl") => {
                size < 3 || matches!(name, "sub" | "sqadd" | "uqadd" | "sqsub" | "uqsub")
            }
            _ => true,
        }
    };
    fits.then(|| same(name, size, code, 3))?
}

fn float_three(name: &str, size: u32, code: u32) -> Option<String> {
    let scalars = [
        "fmulx", "fcmeq", "frecps", "frsqrts", "fcmge", "facge", "fabd", "fcmgt", "facgt",
    ];
    (code & SCALAR == 0 || scalars.contains(&name)).then(|| same(name, size, code, 3))?
}

/// The instructions with bits 21 clear and 15 set.
fn extra(code: u32) -> Option<String> {
    let size = bits(code, 22, 2);
    let op = bits(code, 11, 4);
    if code & U == 0 {
        return None;
    }
    if op < 2 {
        let name = ["sqrdmlah", "sqrdmlsh"][op as usize];
        return (size == 1 || size == 2).then(|| same(name, size, code, 3))?;
    }
    if size == 0 || code & SCALAR != 0 {
        return None;
    }
    let (name, turn) = match op {
        8..=11 => ("fcmla", (op & 3) * 90),
        12 => ("fcadd", 90),
        14 => ("fcadd", 270),
        _ => return None,
    };
    Some(format!("{}, #{turn}", same(name, size, code, 3)?))
}

fn different(code: u32) -> Option<String> {
    let name = named(DIFFERENT, code & (15 << 12 | U))?;
    let size = bits(code, 22, 2);
    let doubles = name.starts_with("sqdm");
    let fits = match name {
        "pmull" => size == 0 || size == 3,
        _ if doubles => size == 1 || size == 2,
        _ => size < 3 && code & SCALAR == 0,
    };
    if !fits || code & SCALAR != 0 && !doubles {
        return None;
    }
    let [d, n, m] = [0, 5, 16].map(|at| bits(code, at, 5));
    if code & SCALAR != 0 {
        let (wide, narrow) = (LETTERS[size as usize + 1], LETTERS[size as usize]);
        return Some(format!("{name} {wide}{d}, {narrow}{n}, {narrow}{m}"));
    }
    let whole = code & Q != 0;
    let half = if whole { "2" } else { "" };
    let small = shape(size, whole);
    let wide = if size == 3 {
        "1q".into()
    } else {
        shape(size + 1, true)
    };
    let shapes = match name.as_bytes().last() {
        Some(b'w') => [&wide, &wide, &small],
        Some(b'n') => [&small, &wide, &wide],
        _ => [&wide, &small, &small],
    };
    let [d, n, m] = [(d, 0), (n, 1), (m, 2)].map(|(r, k): (u32, usize)| v(r, shapes[k]));
    Some(format!("{name}{half} {d}, {n}, {m}"))
}

fn unary(code: u32) -> Option<String> {
    let [d, n] = [0, 5].map(|at| bits(code, at, 5));
    let (size, whole) = (bits(code, 22, 2), code & Q != 0);
    let one = code & SCALAR != 0;
    let op = code & (31 << 12 | U);
    let half = if whole && !one { "2" } else { "" };
    // A narrow and a wide register, the narrow one of `size` lanes.
    let mixed = |size: u32| {
        if one {
            let letters = [size, size + 1].map(|s| LETTERS[s as usize].to_string());
            letters.into()
        } else {
            (shape(size, whole), shape(size + 1, true))
        }
    };
    if op == 5 << 12 | U {
        let name = ["mvn", "rbit"].get(size as usize)?;
        return (!one).then(|| same(name, 0, code, 2))?;
    }
    if let Some(name) = named(UNARY, op) {
        let zero = if name.starts_with("cm") { ", #0" } else { "" };
        let narrows = name.ends_with("xtn") || name == "sqxtun";
        if narrows && size < 3 && !(one && name == "xtn") {
            let (small, wide) = mixed(size);
            return Some(format!("{name}{half} {}, {}", v(d, &small), v(n, &wide)));
        }
        let fits = match name {
            _ if one => takes(name, size),
            "rev64" | "cls" | "clz" => size < 3,
            "rev32" => size < 2,
            "rev16" | "cnt" => size == 0,
            "shll" => {
                let by = 8 << size;
                return (size < 3).then(|| {
                    let (small, wide) = mixed(size);
                    format!("shll{half} {}, {}, #{by}", v(d, &wide), v(n, &small))
                });
            }
            "saddlp" | "uaddlp" | "sadalp" | "uadalp" => {
                return (size < 3).then(|| {
                    let lanes = (4 << u32::from(whole)) >> size;
                    let wide = format!("{lanes}{}", LETTERS[size as usize + 1]);
                    format!("{name} v{d}.{wide}, v{n}.{}", shape(size, whole))
                });
            }
            _ => !narrows,
        };
        return fits.then(|| Some(format!("{}{zero}", same(name, size, code, 2)?)))?;
    }
    let (name, double) = (named(FLOAT_UNARY, op | code & ALT)?, size & 1);
    match name {
        "fcvtl" | "fcvtn" if one => None,
        "fcvtl" => {
            let (small, wide) = mixed(1 + double);
            Some(format!("fcvtl{half} v{d}.{wide}, v{n}.{small}"))
        }
        "fcvtn" => {
            let (small, wide) = mixed(1 + double);
            Some(format!("fcvtn{half} v{d}.{small}, v{n}.{wide}"))
        }
        "fcvtxn" => {
            let (small, wide) = mixed(2);
            (double == 1).then(|| format!("fcvtxn{half} {}, {}", v(d, &small), v(n, &wide)))
        }
        "urecpe" | "ursqrte" if one || double == 1 => None,
        _ => float_two(name, 2 + double, code),
    }
}

fn float_two(name: &str, size: u32, code: u32) -> Option<String> {
    let one = code & SCALAR != 0;
    let scalars = name.starts_with("fcvt")
        || name.starts_with("fcm")
        || matches!(name, "scvtf" | "ucvtf" | "frecpe" | "frsqrte" | "frecpx");
    if one != (name == "frecpx") && !(one && scalars) && one {
        return None;
    }
    if !one && name == "frecpx" {
        return None;
    }
    let zero = if name.starts_with("fcm") {
        ", #0.0"
    } else {
        ""
    };
    Some(format!("{}{zero}", same(name, size, code, 2)?))
}

/// All lanes into one scalar, and the pairwise forms on two lanes.
fn across(code: u32) -> Option<String> {
    let [d, n] = [0, 5].map(|at| bits(code, at, 5));
    let (size, whole) = (bits(code, 22, 2), code & Q != 0);
    let pair = code & SCALAR;
    let op = code & (31 << 12) | pair | if pair != 0 { Q } else { 0 };
    if let Some(name) = named(ACROSS, op | code & U) {
        if name == "addp" {
            return (size == 3).then(|| format!("addp d{d}, v{n}.2d"));
        }
        if size == 3 || size == 2 && !whole {
            return None;
        }
        let to = LETTERS[size as usize + usize::from(name.ends_with("lv"))];
        return Some(format!("{name} {to}{d}, v{n}.{}", shape(size, whole)));
    }
    let name = named(FLOAT_ACROSS, op | code & ALT)?;
    // Half precision leaves out bit 29.
    let size = if code & U == 0 { 1 } else { 2 + (size & 1) };
    if code & U == 0 && code & 1 << 22 != 0 {
        return None;
    }
    let from = match (pair != 0, size) {
        (true, _) => format!("2{}", LETTERS[size as usize]),
        (false, 1) => shape(1, whole),
        (false, 2) if whole => "4s".into(),
        _ => return None,
    };
    Some(format!("{name} {}{d}, v{n}.{from}", LETTERS[size as usize]))
}

fn by_element(code: u32) -> Option<String> {
    let [d, n, m] = [0, 5, 16].map(|at| bits(code, at, 5));
    let (size, whole) = (bits(code, 22, 2), code & Q != 0);
    let one = code & SCALAR != 0;
    let (h, l, low) = (bits(code, 11, 1), bits(code, 21, 1), bits(code, 20, 1));
    let words = h << 1 | l;
    let halves = words << 1 | low;
    let op = bits(code, 12, 4);
    let u = code & U != 0;
    let long = shape(2, whole);
    // `m` with four bits of number and three of index, or five and two.
    let half = format!("v{}.h[{halves}]", m & 15);
    let word = format!("v{m}.s[{words}]");
    if !one {
        let halves = if whole { "4h" } else { "2h" };
        match (op, size, u) {
            (0, 2, false) => return Some(format!("fmlal v{d}.{long}, v{n}.{halves}, {half}")),
            (4, 2, false) => return Some(format!("fmlsl v{d}.{long}, v{n}.{halves}, {half}")),
            (8, 2, true) => return Some(format!("fmlal2 v{d}.{long}, v{n}.{halves}, {half}")),
            (12, 2, true) => return Some(format!("fmlsl2 v{d}.{long}, v{n}.{halves}, {half}")),
            (14, 2, _) | (15, 0 | 2, false) => {
                let name = match (op, size, u) {
                    (14, _, false) => "sdot",
                    (14, ..) => "udot",
                    (_, 0, _) => "sudot",
                    _ => "usdot",
                };
                let from = shape(0, whole);
                return Some(format!("{name} v{d}.{long}, v{n}.{from}, v{m}.4b[{words}]"));
            }
            (15, 1, false) => {
                let from = shape(1, whole);
                return Some(format!("bfdot v{d}.{long}, v{n}.{from}, v{m}.2h[{words}]"));
            }
            (15, 3, false) => {
                let name = if whole { "bfmlalt" } else { "bfmlalb" };
                return Some(format!("{name} v{d}.4s, v{n}.8h, {half}"));
            }
            (1 | 3 | 5 | 7, 1 | 2, true) => {
                let turn = (op >> 1) * 90;
                let (lane, index) = if size == 1 { ("h", words) } else { ("s", h) };
                if size == 1 && h == 1 && !whole || size == 2 && (l == 1 || !whole) {
                    return None;
                }
                let to = shape(size, whole);
                return Some(format!(
                    "fcmla v{d}.{to}, v{n}.{to}, v{m}.{lane}[{index}], #{turn}"
                ));
            }
            _ => {}
        }
    }
    let name = named(BY_ELEMENT, op << 12 | code & U)?;
    if name.starts_with('f') {
        let (size, lane) = match size {
            0 => (1, half),
            2 => (2, word),
            3 if l == 0 && (one || whole) => (3, format!("v{m}.d[{h}]")),
            _ => return None,
        };
        let from = if one {
            LETTERS[size].into()
        } else {
            shape(size as u32, whole)
        };
        return Some(format!("{name} {}, {}, {lane}", v(d, &from), v(n, &from)));
    }
    let lane = match size {
        1 => half,
        2 => word,
        _ => return None,
    };
    let doubles = name.starts_with("sq");
    if one && !doubles {
        return None;
    }
    let (from, wide) = if one {
        let [from, wide] = [size, size + 1].map(|s| LETTERS[s as usize].to_string());
        (from, wide)
    } else {
        (shape(size, whole), shape(size + 1, true))
    };
    if name.ends_with('l') && name != "mul" {
        let half = if whole && !one { "2" } else { "" };
        return Some(format!(
            "{name}{half} {}, {}, {lane}",
            v(d, &wide),
            v(n, &from)
        ));
    }
    Some(format!("{name} {}, {}, {lane}", v(d, &from), v(n, &from)))
}

fn shift(code: u32) -> Option<String> {
    let [d, n] = [0, 5].map(|at| bits(code, at, 5));
    let (field, whole) = (bits(code, 16, 7), code & Q != 0);
    let one = code & SCALAR != 0;
    let size = 31 - (field >> 3).leading_zeros();
    let lane = 8 << size;
    let op = code & (31 << 11 | U);
    let left = named(SHIFT_LEFT, op);
    let name = left.or_else(|| named(SHIFT_RIGHT, op))?;
    let by = if left.is_some() {
        field - lane
    } else {
        2 * lane - field
    };
    let half = if whole && !one { "2" } else { "" };
    let narrows = name.ends_with("rn") || name.ends_with("run");
    if narrows || name.ends_with("shll") {
        let saturates = name.starts_with("sq") || name.starts_with("uq");
        if size == 3 || one && !(narrows && saturates) {
            return None;
        }
        let (small, wide) = if one {
            (
                LETTERS[size as usize].into(),
                LETTERS[size as usize + 1].into(),
            )
        } else {
            (shape(size, whole), shape(size + 1, true))
        };
        let (d, n) = if narrows {
            (v(d, &small), v(n, &wide))
        } else {
            (v(d, &wide), v(n, &small))
        };
        return Some(format!("{name}{half} {d}, {n}, #{by}"));
    }
    let any = matches!(name, "sqshl" | "uqshl" | "sqshlu");
    let fits = match name {
        "scvtf" | "ucvtf" | "fcvtzs" | "fcvtzu" => size > 0,
        _ => !one || size == 3 || any,
    };
    fits.then(|| Some(format!("{}, #{by}", same(name, size, code, 2)?)))?
}

fn immediate(code: u32) -> Option<String> {
    let (d, whole) = (bits(code, 0, 5), code & Q != 0);
    if code & SCALAR != 0 {
        return None;
    }
    let byte = bits(code, 16, 3) << 5 | bits(code, 5, 5);
    let (mode, inverse) = (bits(code, 12, 4), code & U != 0);
    if bits(code, 11, 1) == 1 {
        let to = shape(1, whole);
        return (mode == 15 && !inverse).then(|| format!("fmov v{d}.{to}, #{}", float(byte)));
    }
    let name = match (mode & 1 == 1 && mode < 12, inverse) {
        (false, false) => "movi",
        (false, true) => "mvni",
        (true, false) => "orr",
        (true, true) => "bic",
    };
    Some(match (mode, inverse) {
        (0..=7, _) => {
            let by = (mode >> 1) * 8;
            format!("{name} v{d}.{}, #{byte}, lsl #{by}", shape(2, whole))
        }
        (8..=11, _) => {
            let by = (mode >> 1 & 1) * 8;
            format!("{name} v{d}.{}, #{byte}, lsl #{by}", shape(1, whole))
        }
        (12 | 13, _) => {
            let by = (mode - 11) * 8;
            format!("{name} v{d}.{}, #{byte}, msl #{by}", shape(2, whole))
        }
        (14, false) => format!("movi v{d}.{}, #{byte}", shape(0, whole)),
        (14, true) => {
            let ones = (0..8).filter(|k| byte >> k & 1 == 1);
            let mask = ones.fold(0u64, |all, k| all | 0xFF << (8 * k));
            let to = if whole {
                format!("v{d}.2d")
            } else {
                format!("d{d}")
            };
            format!("movi {to}, #{mask:#x}")
        }
        (_, false) => format!("fmov v{d}.{}, #{}", shape(2, whole), float(byte)),
        _ if whole => format!("fmov v{d}.2d, #{}", float(byte)),
        _ => return None,
    })
}

/// Vector instructions, and the scalar ones that are lanes of them.
fn lanes(code: u32) -> Option<String> {
    let one = code & SCALAR != 0;
    let size = bits(code, 22, 2);
    if bits(code, 24, 1) == 1 {
        if bits(code, 10, 1) == 0 {
            return by_element(code);
        }
        return match (bits(code, 23, 1), bits(code, 19, 4)) {
            (0, 0) => immediate(code),
            (0, _) if bits(code, 10, 1) == 1 => shift(code),
            _ => None,
        };
    }
    let [d, n, m] = [0, 5, 16].map(|at| bits(code, at, 5));
    if bits(code, 21, 1) == 1 {
        return match (bits(code, 10, 2), bits(code, 17, 4)) {
            (1 | 3, _) => three(code),
            (0, _) => different(code),
            (_, 0) => unary(code),
            (_, 8) if bits(code, 10, 2) == 2 => across(code),
            (_, 12) if bits(code, 22, 1) == 1 => {
                let name = named(FLOAT_UNARY, code & (31 << 12 | U | ALT))?;
                let halves = !name.starts_with("frint3") && !name.starts_with("frint6");
                let other = matches!(name, "fcvtl" | "fcvtn" | "fcvtxn" | "urecpe" | "ursqrte");
                (halves && !other).then(|| float_two(name, 1, code))?
            }
            _ => None,
        };
    }
    if bits(code, 10, 1) == 1 {
        return match (bits(code, 15, 1), size) {
            (1, _) => extra(code),
            (0, 0) => copy(code),
            (0, 1 | 3) if bits(code, 14, 1) == 0 => {
                let name = named(FLOAT_SAME, code & (U | ALT | 7 << 11))?;
                float_three(name, 1, code)
            }
            _ => None,
        };
    }
    if one || bits(code, 15, 1) == 1 {
        return None;
    }
    let whole = code & Q != 0;
    if code & U != 0 {
        let by = bits(code, 11, 4);
        let to = shape(0, whole);
        return (size == 0 && (whole || by < 8))
            .then(|| format!("ext v{d}.{to}, v{n}.{to}, v{m}.{to}, #{by}"));
    }
    if bits(code, 11, 1) == 1 {
        return same(named(PERMUTE, code & 7 << 12)?, size, code, 3);
    }
    let name = ["tbl", "tbx"][bits(code, 12, 1) as usize];
    let list = list(n, bits(code, 13, 2) + 1, "16b");
    let to = shape(0, whole);
    (size == 0).then(|| format!("{name} v{d}.{to}, {{{list}}}, v{m}.{to}"))
}

fn list(first: u32, count: u32, shape: &str) -> String {
    let regs = (0..count).map(|k| v((first + k) % 32, shape));
    regs.collect::<Vec<_>>().join(", ")
}

/// `ld1` to `ld4`, their `r` forms, and the stores.
pub(super) fn structure(code: u32) -> Option<String> {
    let [t, n, m] = [0, 5, 16].map(|at| bits(code, at, 5));
    let whole = code & Q != 0;
    let (size, op) = (bits(code, 10, 2), bits(code, 12, 4));
    let after = bits(code, 23, 1) == 1;
    let way = if bits(code, 22, 1) == 1 { "ld" } else { "st" };
    let step = |bytes: u32| match (after, m) {
        (false, _) => String::new(),
        (true, 31) => format!(", #{bytes}"),
        (true, _) => format!(", {}", reg(m, true)),
    };
    let at = base(n, true);
    if !after && m & 31 != if bits(code, 24, 1) == 1 { m & 16 } else { 0 } {
        return None;
    }
    if bits(code, 24, 1) == 0 {
        let (many, count) = match op {
            0 => (4, 4),
            2 => (1, 4),
            4 => (3, 3),
            6 => (1, 3),
            7 => (1, 1),
            8 => (2, 2),
            10 => (1, 2),
            _ => return None,
        };
        if bits(code, 21, 1) == 1 || size == 3 && !whole && many > 1 {
            return None;
        }
        let list = list(t, count, &shape(size, whole));
        let step = step(count * if whole { 16 } else { 8 });
        return Some(format!("{way}{many} {{{list}}}, [{at}]{step}"));
    }
    let many = (op >> 1 & 1) << 1 | bits(code, 21, 1);
    let many = (many & 2) + (many & 1) + 1;
    let (group, s) = (op >> 2, op & 1);
    if group == 3 {
        let list = list(t, many, &shape(size, whole));
        return (way == "ld" && s == 0)
            .then(|| format!("ld{many}r {{{list}}}, [{at}]{}", step(many << size)));
    }
    let index = u32::from(whole) << 3 | s << 2 | size;
    let log = match (group, size) {
        (0, _) => 0,
        (1, 0 | 2) => 1,
        (2, 0) => 2,
        (2, 1) if s == 0 => 3,
        _ => return None,
    };
    let list = list(t, many, "").replace(", ", ",");
    let regs: Vec<String> = list
        .split(',')
        .map(|r| format!("v{r}.{}", LETTERS[log]))
        .collect();
    let step = step(many << log);
    let index = index >> log;
    Some(format!(
        "{way}{many} {{{}}}[{index}], [{at}]{step}",
        regs.join(", ")
    ))
}

pub(super) fn decode(code: u32) -> Option<String> {
    if let Some(text) = fixed(code) {
        return Some(text);
    }
    match code >> 24 {
        0xCE => {
            let [d, n, m] = [0, 5, 16].map(|at| bits(code, at, 5));
            if code & 0xFFE0_0000 == 0xCE80_0000 {
                let by = bits(code, 10, 6);
                return Some(format!("xar v{d}.2d, v{n}.2d, v{m}.2d, #{by}"));
            }
            let name = ["sm3tt1a", "sm3tt1b", "sm3tt2a", "sm3tt2b"][bits(code, 10, 2) as usize];
            let index = bits(code, 12, 2);
            (code & 0xFFE0_C000 == 0xCE40_8000)
                .then(|| format!("{name} v{d}.4s, v{n}.4s, v{m}.s[{index}]"))
        }
        0x1E | 0x1F | 0x9E => scalar(code),
        top if top >> 7 == 0 => lanes(code),
        _ => None,
    }
}
