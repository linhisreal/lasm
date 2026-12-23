//! AArch32 VFP arithmetic and NEON. The codes are A32's; Thumb moves a few of the top bits.

use super::simd::{Table, find, float_immediate};
use super::{r, unsigned};
use crate::a32::decode::Decoded;
use crate::a64::parser::{Form, Gpr, Instruction, Offset, Operand, Vreg};
use Operand::{Float, Imm, Lane, LaneList, List, Mem, Reg, Vector};

const NEON: u32 = 0xF200_0000;
pub(crate) const U: u32 = 1 << 24;
const Q: u32 = 1 << 6;
/// The high size bit, which picks a second set of float operations.
pub(crate) const ALT: u32 = 1 << 21;

/// VFP arithmetic on three registers; the ones that start with `F` take no condition.
pub(crate) const VFP_THREE: Table = &[
    ("vmla", 0x0E00_0000),
    ("vmls", 0x0E00_0040),
    ("vnmls", 0x0E10_0000),
    ("vnmla", 0x0E10_0040),
    ("vmul", 0x0E20_0000),
    ("vnmul", 0x0E20_0040),
    ("vadd", 0x0E30_0000),
    ("vsub", 0x0E30_0040),
    ("vdiv", 0x0E80_0000),
    ("vfnms", 0x0E90_0000),
    ("vfnma", 0x0E90_0040),
    ("vfma", 0x0EA0_0000),
    ("vfms", 0x0EA0_0040),
    ("vseleq", 0xFE00_0000),
    ("vselvs", 0xFE10_0000),
    ("vselge", 0xFE20_0000),
    ("vselgt", 0xFE30_0000),
    ("vmaxnm", 0xFE80_0000),
    ("vminnm", 0xFE80_0040),
];

pub(crate) const VFP_TWO: Table = &[
    ("vmov", 0x0EB0_0040),
    ("vabs", 0x0EB0_00C0),
    ("vneg", 0x0EB1_0040),
    ("vsqrt", 0x0EB1_00C0),
    ("vcmp", 0x0EB4_0040),
    ("vcmpe", 0x0EB4_00C0),
    ("vrintr", 0x0EB6_0040),
    ("vrintz", 0x0EB6_00C0),
    ("vrintx", 0x0EB7_0040),
    ("vrinta", 0xFEB8_0040),
    ("vrintn", 0xFEB9_0040),
    ("vrintp", 0xFEBA_0040),
    ("vrintm", 0xFEBB_0040),
];

/// Three registers of one shape.
pub(crate) const SAME: Table = &[
    ("vhadd", 0x000),
    ("vqadd", 0x010),
    ("vrhadd", 0x100),
    ("vhsub", 0x200),
    ("vqsub", 0x210),
    ("vcgt", 0x300),
    ("vcge", 0x310),
    ("vshl", 0x400),
    ("vqshl", 0x410),
    ("vrshl", 0x500),
    ("vqrshl", 0x510),
    ("vmax", 0x600),
    ("vmin", 0x610),
    ("vabd", 0x700),
    ("vaba", 0x710),
    ("vadd", 0x800),
    ("vsub", U | 0x800),
    ("vtst", 0x810),
    ("vceq", U | 0x810),
    ("vmla", 0x900),
    ("vmls", U | 0x900),
    ("vmul", 0x910),
    ("vpmax", 0xA00),
    ("vpmin", 0xA10),
    ("vqdmulh", 0xB00),
    ("vqrdmulh", U | 0xB00),
    ("vpadd", 0xB10),
    ("vqrdmlah", U | 0xB10),
    ("vqrdmlsh", U | 0xC10),
];

pub(crate) const FLOAT_SAME: Table = &[
    ("vmaxnm", U | 0xF10),
    ("vminnm", U | ALT | 0xF10),
    ("vfma", 0xC10),
    ("vfms", ALT | 0xC10),
    ("vadd", 0xD00),
    ("vsub", ALT | 0xD00),
    ("vpadd", U | 0xD00),
    ("vabd", U | ALT | 0xD00),
    ("vmla", 0xD10),
    ("vmls", ALT | 0xD10),
    ("vmul", U | 0xD10),
    ("vceq", 0xE00),
    ("vcge", U | 0xE00),
    ("vcgt", U | ALT | 0xE00),
    ("vacge", U | 0xE10),
    ("vacgt", U | ALT | 0xE10),
    ("vmax", 0xF00),
    ("vmin", ALT | 0xF00),
    ("vpmax", U | 0xF00),
    ("vpmin", U | ALT | 0xF00),
    ("vrecps", 0xF10),
    ("vrsqrts", ALT | 0xF10),
];

pub(crate) const BITWISE: Table = &[
    ("vand", 0x0_0110),
    ("vbic", 0x10_0110),
    ("vorr", 0x20_0110),
    ("vorn", 0x30_0110),
    ("veor", U | 0x110),
    ("vbsl", U | 0x10_0110),
    ("vbit", U | 0x20_0110),
    ("vbif", U | 0x30_0110),
];

pub(crate) const DIFFERENT: Table = &[
    ("vaddl", 0x000),
    ("vaddw", 0x100),
    ("vsubl", 0x200),
    ("vsubw", 0x300),
    ("vaddhn", 0x400),
    ("vraddhn", U | 0x400),
    ("vabal", 0x500),
    ("vsubhn", 0x600),
    ("vrsubhn", U | 0x600),
    ("vabdl", 0x700),
    ("vmlal", 0x800),
    ("vqdmlal", 0x900),
    ("vmlsl", 0xA00),
    ("vqdmlsl", 0xB00),
    ("vmull", 0xC00),
    ("vqdmull", 0xD00),
];

pub(crate) const BY_LANE: Table = &[
    ("vmla", 0x000),
    ("vmlal", 0x200),
    ("vqdmlal", 0x300),
    ("vmls", 0x400),
    ("vmlsl", 0x600),
    ("vqdmlsl", 0x700),
    ("vmul", 0x800),
    ("vmull", 0xA00),
    ("vqdmull", 0xB00),
    ("vqdmulh", 0xC00),
    ("vqrdmulh", 0xD00),
    ("vqrdmlah", 0xE00),
    ("vqrdmlsh", 0xF00),
];

/// Two registers: bits 17 and 16, then 10 to 6.
pub(crate) const TWO: Table = &[
    ("vrev64", 0x000),
    ("vrev32", 0x080),
    ("vrev16", 0x100),
    ("vpaddl", 0x200),
    ("vcls", 0x400),
    ("vclz", 0x480),
    ("vcnt", 0x500),
    ("vmvn", 0x580),
    ("vpadal", 0x600),
    ("vqabs", 0x700),
    ("vqneg", 0x780),
    ("vcgt", 0x1_0000),
    ("vcge", 0x1_0080),
    ("vceq", 0x1_0100),
    ("vcle", 0x1_0180),
    ("vclt", 0x1_0200),
    ("vabs", 0x1_0300),
    ("vneg", 0x1_0380),
    ("vswp", 0x2_0000),
    ("vtrn", 0x2_0080),
    ("vuzp", 0x2_0100),
    ("vzip", 0x2_0180),
    ("vmovn", 0x2_0200),
    ("vqmovun", 0x2_0240),
    ("vqmovn", 0x2_0280),
    ("vrintn", 0x2_0400),
    ("vrintx", 0x2_0480),
    ("vrinta", 0x2_0500),
    ("vrintz", 0x2_0580),
    ("vrintm", 0x2_0680),
    ("vrintp", 0x2_0780),
    ("vrecpe", 0x3_0400),
    ("vrsqrte", 0x3_0480),
];

pub(crate) const SHIFTS: Table = &[
    ("vshr", 0x000),
    ("vsra", 0x100),
    ("vrshr", 0x200),
    ("vrsra", 0x300),
    ("vsri", U | 0x400),
    ("vshrn", 0x800),
    ("vrshrn", 0x840),
    ("vqshrun", U | 0x800),
    ("vqrshrun", U | 0x840),
    ("vqshrn", 0x900),
    ("vqrshrn", 0x940),
    ("vshl", 0x500),
    ("vsli", U | 0x500),
    ("vqshlu", U | 0x600),
    ("vqshl", 0x700),
    ("vshll", 0xA00),
];

/// The register's number counted in its own size, where `q` counts as two `d`.
fn number(v: &Vreg) -> Option<u32> {
    let n = u32::from(v.n);
    match v.form {
        Form::Element(4, k) => Some(4 * n + u32::from(k)),
        Form::Element(8, k) => Some(2 * n + u32::from(k)),
        Form::Lanes(2, 8) => Some(2 * n),
        _ => None,
    }
}

/// The four-bit field and the bit that goes with it.
fn parts(v: &Vreg) -> Option<(u32, u32)> {
    let n = number(v)?;
    Some(if v.bytes() == 4 {
        (n >> 1, n & 1)
    } else {
        (n & 15, n >> 4)
    })
}

fn rd(v: &Vreg) -> Option<u32> {
    parts(v).map(|(n, bit)| bit << 22 | n << 12)
}

fn rn(v: &Vreg) -> Option<u32> {
    parts(v).map(|(n, bit)| bit << 7 | n << 16)
}

fn rm(v: &Vreg) -> Option<u32> {
    parts(v).map(|(n, bit)| bit << 5 | n)
}

fn quad(v: &Vreg) -> u32 {
    if v.bytes() == 16 { Q } else { 0 }
}

/// A type such as `s16`: its letter and its bits.
fn split(kind: &str) -> Option<(char, u32)> {
    let digits = kind.trim_start_matches(|c: char| c.is_ascii_alphabetic());
    let letter = kind.chars().next().filter(char::is_ascii_alphabetic);
    Some((letter.unwrap_or(' '), digits.parse().ok()?))
}

fn log(bits: u32) -> u32 {
    bits.trailing_zeros().saturating_sub(3)
}

/// The coprocessor number that tells the float sizes apart.
fn float_size(bits: u32) -> Option<u32> {
    match bits {
        16 => Some(0x900),
        32 => Some(0xA00),
        64 => Some(0xB00),
        _ => None,
    }
}

/// Whether signed and unsigned are one instruction, whatever the type says.
fn either_sign(base: &str) -> bool {
    base.ends_with("hn") || {
        [
            "vadd", "vsub", "vmul", "vmla", "vmls", "vtst", "vpadd", "vshl", "vshrn", "vrshrn",
        ]
        .contains(&base)
    }
}

/// `value`, `bits` wide, as the shift mode and byte of a vector immediate.
fn spread(value: u64, bits: u32, logic: bool) -> Option<(u32, u32)> {
    let low = value as u32;
    if bits == 64 {
        let bytes = value.to_le_bytes();
        if !logic && bytes.iter().all(|b| matches!(b, 0 | 0xFF)) {
            let mask = (0..8).filter(|&k| bytes[k] != 0).map(|k| 1 << k).sum();
            return Some((0x1E, mask));
        }
        if (value >> 32) as u32 != low {
            return None;
        }
    }
    let odd = u32::from(logic);
    if bits >= 32 {
        for k in 0..4 {
            if low & !(0xFF << (8 * k)) == 0 {
                return Some(((2 * k) | odd, low >> (8 * k)));
            }
        }
        if !logic && low & 0xFFFF_00FF == 0xFF {
            return Some((0xC, low >> 8));
        }
        if !logic && low & 0xFF00_FFFF == 0xFFFF {
            return Some((0xD, low >> 16));
        }
        if low >> 16 != low & 0xFFFF {
            return None;
        }
    }
    let half = low & 0xFFFF;
    if bits >= 16 || logic {
        let half = if bits == 8 {
            (half & 0xFF) * 0x101
        } else {
            half
        };
        for k in 0..2 {
            if half & !(0xFF << (8 * k)) == 0 {
                return Some((8 | (2 * k) | odd, half >> (8 * k)));
            }
        }
        if logic || half >> 8 != half & 0xFF {
            return None;
        }
    }
    Some((0xE, half & 0xFF))
}

fn immediate(base: &str, kind: &str, d: &Vreg, value: i64) -> Option<u32> {
    let (_, bits) = split(kind)?;
    let logic = matches!(base, "vorr" | "vorn" | "vbic" | "vand");
    let cut = |v: u64| if bits == 64 { v } else { v & ((1 << bits) - 1) };
    // `i64` takes all 64 bits, and a narrower one written as a negative number wraps.
    let value = cut(value as u64);
    let inverse = cut(!value);
    let mut op = u32::from(matches!(base, "vmvn" | "vbic" | "vand"));
    let found = match base {
        "vand" | "vorn" => spread(inverse, bits, true),
        "vorr" | "vbic" => spread(value, bits, true),
        _ => {
            // `vmvn` has no byte or 64-bit form.
            let fits = |(mode, _): &(u32, u32), op| op == 0 || mode & 0xE != 0xE;
            spread(value, bits, false)
                .filter(|m| fits(m, op))
                .or_else(|| {
                    op ^= 1;
                    spread(inverse, bits, false).filter(|m| fits(m, op))
                })
        }
    };
    let (mode, byte) = found?;
    let op = if logic { op } else { op | mode >> 4 };
    Some(NEON | 0x0080_0010 | quad(d) | rd(d)? | op << 5 | (mode & 15) << 8 | eight(byte))
}

/// Eight bits split over the instruction as NEON immediates are.
fn eight(byte: u32) -> u32 {
    (byte >> 7) << 24 | (byte >> 4 & 7) << 16 | byte & 15
}

/// `register` for lane instructions, whose number shares its bits with the index.
fn lane_register(v: &Vreg, index: u8, bits: u32) -> Option<u32> {
    let (n, index) = (number(v)?, u32::from(index));
    Some(if bits == 16 {
        (n & 7) | (index & 1) << 3 | (index >> 1) << 5
    } else {
        (n & 15) | index << 5
    })
}

fn shift(base: &str, kind: &str, d: &Vreg, m: &Vreg, by: i64) -> Option<u32> {
    let (letter, bits) = split(kind)?;
    let code = find(SHIFTS, base)?;
    let regs = rd(d)? | rm(m)?;
    let u = if letter == 'u' && !either_sign(base) {
        U
    } else {
        0
    };
    if base == "vshll" && by == i64::from(bits) {
        return Some(0xF3B2_0300 | log(bits) << 18 | regs);
    }
    if by == 0 && base != "vshl" && !matches!(base, "vsli" | "vqshl" | "vqshlu" | "vshll") {
        return None;
    }
    let narrow = base.ends_with('n') && base != "vshl";
    let lane = i64::from(if narrow { bits / 2 } else { bits });
    let left = matches!(code & 0xF00, 0x500 | 0x600 | 0x700 | 0xA00);
    let field = if left { lane + by } else { 2 * lane - by } as u32;
    let whole = if narrow || base == "vshll" {
        0
    } else {
        quad(d)
    };
    let size = (field >> 6) << 7 | (field & 63) << 16;
    Some(NEON | 0x0080_0010 | code | u | size | whole | regs)
}

fn three(base: &str, kind: &str, d: &Vreg, n: &Vreg, m: &Operand) -> Option<u32> {
    let (letter, bits) = split(kind)?;
    let float = letter == 'f' && base != "vtst";
    let u = if letter == 'u' && (base == "vshl" || !either_sign(base)) {
        U
    } else {
        0
    };
    let size = log(bits) << 20;
    let start = rd(d)? | rn(n)?;
    let long = find(DIFFERENT, base);
    let m = match m {
        Lane(m, index) => {
            let q = if long.is_none() && quad(d) != 0 { U } else { 0 };
            let kind = u32::from(float) << 8;
            let code = find(BY_LANE, base)? | kind | if long.is_some() { u } else { q };
            return Some(
                NEON | 0x0080_0040 | code | size | start | lane_register(m, *index, bits)?,
            );
        }
        Vector(m) => m,
        _ => return None,
    };
    let regs = start | rm(m)?;
    if let Some(code) = long {
        let size = match base {
            _ if base.ends_with("hn") => size - (1 << 20),
            _ if letter == 'p' && bits == 64 => 2 << 20,
            _ => size,
        };
        let code = if letter == 'p' { 0xE00 } else { code };
        return Some(NEON | 0x0080_0000 | code | u | size | regs);
    }
    let regs = regs | quad(d);
    if float {
        let half = u32::from(bits == 16) << 20;
        return Some(NEON | find(FLOAT_SAME, base)? | half | regs);
    }
    let polynomial = if letter == 'p' { U } else { 0 };
    Some(NEON | find(SAME, base)? | polynomial | u | size | regs)
}

fn two(base: &str, types: &[&str], d: &Vreg, m: &Vreg) -> Option<u32> {
    let regs = rd(d)? | rm(m)?;
    let code = 0xF3B0_0000 | regs;
    if let [to, from] = types {
        let ((to, bits), (from, from_bits)) = (split(to)?, split(from)?);
        if (to, from) == ('f', 'f') {
            let op = if bits == 16 { 0x600 } else { 0x700 };
            return Some(code | 0x2_0000 | 1 << 18 | op);
        }
        let size = log(bits.min(from_bits)) << 18;
        let op = match base {
            "vcvta" => 0x000,
            "vcvtn" => 0x100,
            "vcvtp" => 0x200,
            "vcvtm" => 0x300,
            _ if to == 'f' => 0x600,
            _ => 0x700,
        };
        let unsigned = u32::from(to == 'u' || from == 'u') << 7;
        return Some(code | 0x3_0000 | size | op | unsigned | quad(d));
    }
    let (letter, bits) = split(types.first().unwrap_or(&"8"))?;
    if base == "vmovl" {
        return shift("vshll", types[0], d, m, 0);
    }
    // With two lanes these swap the same pair, and only `vtrn` has a code for it.
    let base = if bits == 32 && quad(d) == 0 && matches!(base, "vzip" | "vuzp") {
        "vtrn"
    } else {
        base
    };
    let narrows = base.ends_with("movn") || base == "vqmovun";
    let size = if narrows { bits / 2 } else { bits };
    // Bitwise ones have no size.
    let size = if matches!(base, "vmvn" | "vswp") {
        8
    } else {
        size
    };
    let unsigned = match (base, letter) {
        ("vqmovn", 'u') => 1 << 6,
        ("vpaddl" | "vpadal", 'u') => 1 << 7,
        _ => 0,
    };
    let takes_float = find(TWO, base)? >> 16 == 1 || matches!(base, "vrecpe" | "vrsqrte");
    let float = match (letter, takes_float) {
        ('f', true) if base.starts_with("vr") => 1 << 8,
        ('f', true) => 1 << 10,
        _ => 0,
    };
    let whole = if narrows { 0 } else { quad(d) };
    Some(code | find(TWO, base)? | log(size) << 18 | unsigned | float | whole)
}

/// `vfmal` and `vfmsl`, whose sources are `s` registers for a `d` result.
fn multiply_halves(base: &str, d: &Vreg, n: &Vreg, m: &Operand) -> Option<u32> {
    let minus = base == "vfmsl";
    let start = rd(d)? | rn(n)? | quad(d);
    match m {
        Vector(m) => Some(0xFC20_0810 | u32::from(minus) << 23 | start | rm(m)?),
        Lane(m, index) => {
            let (n, index) = (number(m)?, u32::from(*index));
            let low = if m.bytes() == 4 {
                n >> 1 | (n & 1) << 5 | index << 3
            } else {
                n | (index & 1) << 3 | (index >> 1) << 5
            };
            Some(0xFE00_0810 | u32::from(minus) << 20 | start | low)
        }
        _ => None,
    }
}

fn structure(base: &str, kind: &str, ops: &[Operand]) -> Option<u32> {
    let [
        list,
        Mem {
            base: g,
            offset,
            pre,
        },
        rest @ ..,
    ] = ops
    else {
        return None;
    };
    let align = match offset {
        Offset::Imm(0) => 0,
        Offset::Aligned(bits) => u32::from(*bits),
        _ => return None,
    };
    let step = match rest {
        [Reg(m)] => r(m),
        _ if *pre => 13,
        _ => 15,
    };
    let (_, bits) = split(kind)?;
    let size = log(bits);
    let many = u32::from(base.as_bytes().last()?.checked_sub(b'1')?);
    let load = u32::from(base.starts_with("vld")) << 21;
    let (regs, index) = match list {
        List(regs) => (regs, None),
        LaneList(regs, index) => (regs, Some(*index)),
        _ => return None,
    };
    let first = regs.first()?;
    let low = load | r(g) << 16 | rd(first)? | step;
    // `{d0, d2}` skips a register each time.
    let numbers: Option<Vec<u32>> = regs.iter().map(number).collect();
    let numbers = numbers?;
    let apart = matches!(numbers.as_slice(), [a, b, ..] if b - a == 2) && regs[0].bytes() == 8;
    let count: u32 = regs.iter().map(|v| u32::from(v.bytes()) / 8).sum();
    match index {
        None => {
            let form = match (many, count) {
                (0, 1) => 7,
                (0, 2) => 10,
                (0, 3) => 6,
                (0, _) => 2,
                (1, 4) => 3,
                (1, _) => 8 + u32::from(apart),
                (2, _) => 4 + u32::from(apart),
                _ => u32::from(apart),
            };
            let align = match align {
                0 => 0,
                64 => 1,
                128 => 2,
                _ => 3,
            };
            Some(0xF400_0000 | low | form << 8 | size << 6 | align << 4)
        }
        Some(None) => {
            let total = bits * (many + 1);
            let aligned = u32::from(align != 0);
            // Four words may be aligned to 16 bytes, which takes the fourth size.
            let size = if many == 3 && align == 128 { 3 } else { size };
            let pair = u32::from(apart || many == 0 && count == 2) << 5;
            (total >= align || align == 0)
                .then_some(0xF480_0C00 | low | many << 8 | size << 6 | pair | aligned << 4)
        }
        Some(Some(index)) => {
            let index = u32::from(index) << (size + 1);
            let apart = if apart && size > 0 { 1 << size } else { 0 };
            let align = match (align, size, many) {
                (0, ..) => 0,
                (_, 2, 0) => 3,
                (128, 2, 3) => 2,
                _ => 1,
            };
            Some(0xF480_0000 | low | size << 10 | many << 8 | (index | apart | align) << 4)
        }
    }
}

fn convert(base: &str, types: &[&str], ops: &[Operand]) -> Option<u32> {
    let [to, from] = types else { return None };
    let ((to, to_bits), (from, from_bits)) = (split(to)?, split(from)?);
    let (Vector(d), Vector(m)) = (ops.first()?, ops.get(1)?) else {
        return None;
    };
    let regs = rd(d)? | rm(m)?;
    if let Some(Imm(fraction)) = ops.get(2) {
        // The register holds the fixed-point number too, so only one is named.
        let (float, fixed) = if to == 'f' {
            (to_bits, from_bits)
        } else {
            (from_bits, to_bits)
        };
        let unsigned = u32::from(to == 'u' || from == 'u') << 16;
        let out = u32::from(to != 'f') << 18;
        let left = (i64::from(fixed) - fraction) as u32;
        let places = left >> 1 | (left & 1) << 5;
        let wide = u32::from(fixed == 32) << 7;
        let code = 0x0EBA_0040 | unsigned | out | wide | places;
        return Some(code | float_size(float)? | rd(d)?);
    }
    if base == "vcvtb" || base == "vcvtt" {
        let top = u32::from(base == "vcvtt") << 7;
        let (down, other) = if to_bits == 16 {
            (1 << 16, from_bits)
        } else {
            (0, to_bits)
        };
        return Some(0x0EB2_0040 | top | down | float_size(other)? | regs);
    }
    let signed = |c| u32::from(c == 's') << 7;
    Some(match (to, from) {
        ('f', 'f') => 0x0EB7_00C0 | float_size(from_bits)? | regs,
        ('f', _) => 0x0EB8_0040 | signed(from) | float_size(to_bits)? | regs,
        _ => {
            let size = float_size(from_bits)?;
            match base.as_bytes().get(4) {
                None | Some(b'r') => {
                    let zero = u32::from(base == "vcvt") << 7;
                    0x0EBC_0040 | u32::from(to == 's') << 16 | zero | size | regs
                }
                Some(mode) => {
                    let mode = b"anpm".iter().position(|m| m == mode)? as u32;
                    0xFEBC_0040 | mode << 16 | signed(to) | size | regs
                }
            }
        }
    })
}

/// The `vmov` GAS writes for `vldr d0, =value` if there is one.
pub(crate) fn constant_move(i: &Instruction) -> Option<Instruction> {
    let rest = i.mnemonic.strip_prefix("vldr")?;
    let [Vector(d), Operand::Literal(value)] = &i.operands[..] else {
        return None;
    };
    let Imm(n) = *value.as_ref() else { return None };
    let (number, kind) = if d.bytes() == 4 {
        (f32::from_bits(n as u32).into(), "f32")
    } else {
        (f64::from_bits(n as u64), "f64")
    };
    let (kind, value) = if float_immediate(number).is_some() {
        (kind, Float(number))
    } else {
        immediate("vmov", "i64", d, n).filter(|_| d.bytes() == 8)?;
        ("i64", Imm(n))
    };
    let cond = rest.split('.').next()?;
    Some(Instruction {
        mnemonic: format!("vmov{cond}.{kind}"),
        operands: vec![Vector(*d), value],
    })
}

/// A move between core and float registers, or of a constant.
fn mov(types: &[&str], ops: &[Operand]) -> Option<u32> {
    let kind = types.first().copied().unwrap_or("32");
    let (letter, bits) = split(kind)?;
    let half = if kind == "f16" { 0x900 } else { 0xA00 };
    let pair = |a: &Gpr, b: &Gpr| r(a) << 12 | r(b) << 16;
    let follows = |a: &Vreg, b: &Vreg| Some(number(b)? == number(a)? + 1);
    Some(match ops {
        [Vector(d), value @ (Float(_) | Imm(_))] => {
            let value = match value {
                Float(value) => *value,
                Imm(n) if letter == 'f' => *n as f64,
                Imm(n) => return immediate("vmov", kind, d, *n),
                _ => return None,
            };
            let Some(byte) = float_immediate(value) else {
                // Only a vector can hold zero, as an integer.
                return (value.to_bits() == 0 && bits == 32 && d.bytes() > 4)
                    .then(|| immediate("vmov", "i32", d, 0))?;
            };
            if d.bytes() == 4 || bits == 64 {
                let split = (byte >> 4) << 16 | byte & 15;
                0x0EB0_0000 | float_size(bits)? | rd(d)? | split
            } else {
                let half = u32::from(bits == 16) << 9;
                (NEON | 0x0080_0F10 | quad(d) | rd(d)? | eight(byte)) ^ half
            }
        }
        [Vector(d), Vector(m)] if d.bytes() == 4 || letter == 'f' && d.bytes() == 8 => {
            let size = if d.bytes() == 4 { half } else { 0xB00 };
            0x0EB0_0040 | size | rd(d)? | rm(m)?
        }
        [Vector(d), Vector(m)] => {
            NEON | find(BITWISE, "vorr")? | quad(d) | rd(d)? | rn(m)? | rm(m)?
        }
        [Vector(n), Reg(g)] => 0x0E00_0010 | half | rn(n)? | r(g) << 12,
        [Reg(g), Vector(n)] => 0x0E10_0010 | half | rn(n)? | r(g) << 12,
        [Vector(d), Reg(a), Reg(b)] => 0x0C40_0B10 | pair(a, b) | rm(d)?,
        [Reg(a), Reg(b), Vector(d)] => 0x0C50_0B10 | pair(a, b) | rm(d)?,
        [Vector(s), Vector(t), Reg(a), Reg(b)] if follows(s, t)? => {
            0x0C40_0A10 | pair(a, b) | rm(s)?
        }
        [Reg(a), Reg(b), Vector(s), Vector(t)] if follows(s, t)? => {
            0x0C50_0A10 | pair(a, b) | rm(s)?
        }
        [Lane(d, index), Reg(g)] => 0x0E00_0B10 | lane(d, *index, bits)? | r(g) << 12,
        [Reg(g), Lane(d, index)] => {
            let unsigned = u32::from(letter == 'u') << 23;
            0x0E10_0B10 | unsigned | lane(d, *index, bits)? | r(g) << 12
        }
        _ => return None,
    })
}

fn lane(d: &Vreg, index: u8, bits: u32) -> Option<u32> {
    let index = u32::from(index);
    // The lowest set bit tells the size: 1xxx a byte, 0xx1 a half, 0x00 a word.
    let field = match bits {
        8 => 8 | index,
        16 => index << 1 | 1,
        32 => index << 2,
        _ => return None,
    };
    Some(rn(d)? | (field >> 2) << 21 | (field & 3) << 5)
}

pub(crate) const CRYPTO: Table = &[
    ("aese", 0xF3B0_0300),
    ("aesd", 0xF3B0_0340),
    ("aesmc", 0xF3B0_0380),
    ("aesimc", 0xF3B0_03C0),
    ("sha1h", 0xF3B9_02C0),
    ("sha1su1", 0xF3BA_0380),
    ("sha256su0", 0xF3BA_03C0),
    ("sha1c", 0xF200_0C40),
    ("sha1p", 0xF210_0C40),
    ("sha1m", 0xF220_0C40),
    ("sha1su0", 0xF230_0C40),
    ("sha256h", 0xF300_0C40),
    ("sha256h2", 0xF310_0C40),
    ("sha256su1", 0xF320_0C40),
    ("vmmla", 0xFC00_0C40),
    ("vsmmla", 0xFC20_0C40),
    ("vummla", 0xFC20_0C50),
    ("vusmmla", 0xFCA0_0C40),
];

/// By vector, then by lane.
pub(crate) const DOT: &[(&str, u32, u32)] = &[
    ("vdot", 0xFC00_0D00, 0xFE00_0D00),
    ("vsdot", 0xFC20_0D00, 0xFE20_0D00),
    ("vudot", 0xFC20_0D10, 0xFE20_0D10),
    ("vusdot", 0xFCA0_0D00, 0xFE80_0D00),
    ("vsudot", 0, 0xFE80_0D10),
];

/// The A32 code; its condition is left at zero for an instruction that takes one.
pub(super) fn encode(d: &Decoded, mnemonic: &str, ops: &[Operand]) -> Option<u32> {
    let types: Vec<&str> = mnemonic.split('.').skip(1).collect();
    let types = types.as_slice();
    let kind = types.first().copied().unwrap_or("8");
    let base = d.base;
    if crate::a32::extension::BASES.contains(&base) {
        return extension(base, kind, ops);
    }
    if let ("bf16", [Vector(d), Vector(m)]) = (kind, ops) {
        let code = match base {
            "vcvt" => 0xF3B6_0640,
            "vcvtb" => 0x0EB3_0940,
            "vcvtt" => 0x0EB3_09C0,
            _ => return None,
        };
        return Some(code | rd(d)? | rm(m)?);
    }
    match base {
        "vmrs" => return matches!(ops, [_, Operand::Sym(..)]).then(|| status(&ops[0]))?,
        "vmsr" => {
            let Reg(g) = ops.get(1)? else { return None };
            return Some(0x0EE1_0A10 | r(g) << 12);
        }
        "vmov" => return mov(types, ops),
        "vmovx" | "vins" => {
            let [Vector(d), Vector(m)] = ops else {
                return None;
            };
            let op = u32::from(base == "vins") << 7;
            return Some(0xFEB0_0A40 | op | rd(d)? | rm(m)?);
        }
        "vldr" | "vstr" => {
            let [
                Vector(v),
                Mem {
                    base: g,
                    offset: Offset::Imm(by),
                    ..
                },
            ] = ops
            else {
                return None;
            };
            let load = u32::from(base == "vldr") << 20;
            let up = u32::from(*by >= 0) << 23;
            let halves = unsigned(by.abs() >> 1, 8)?;
            return Some(0x0D00_0900 | up | load | r(g) << 16 | rd(v)? | halves);
        }
        _ if base.starts_with("vld") || base.starts_with("vst") => {
            return structure(base, kind, ops);
        }
        "vdup" => {
            let (_, bits) = split(kind)?;
            return match ops {
                [Vector(d), Reg(g)] => {
                    let size = match bits {
                        8 => 1 << 22,
                        16 => 1 << 5,
                        _ => 0,
                    };
                    Some(0x0E80_0B10 | size | quad(d) << 15 | rn(d)? | r(g) << 12)
                }
                [Vector(d), Lane(m, index)] => {
                    let at = (u32::from(*index) << 1 | 1) << log(bits);
                    Some(0xF3B0_0C00 | at << 16 | quad(d) | rd(d)? | rm(m)?)
                }
                _ => None,
            };
        }
        "vtbl" | "vtbx" => {
            let [Vector(d), List(list), Vector(m)] = ops else {
                return None;
            };
            let words: u32 = list.iter().map(|v| u32::from(v.bytes())).sum();
            let extends = u32::from(base == "vtbx") << 6;
            let many = (words / 8 - 1) << 8;
            return Some(0xF3B0_0800 | many | extends | rd(d)? | rn(list.first()?)? | rm(m)?);
        }
        "vext" => {
            let (n, m, by) = match ops {
                [Vector(_), Vector(n), Vector(m), Imm(by)] => (n, m, by),
                [Vector(n), Vector(m), Imm(by)] => (n, m, by),
                _ => return None,
            };
            let Vector(d) = &ops[0] else { return None };
            let bytes = *by as u32 * split(kind)?.1 / 8;
            return Some(0xF2B0_0000 | bytes << 8 | quad(d) | rd(d)? | rn(n)? | rm(m)?);
        }
        _ => {}
    }
    let Vector(first) = ops.first()? else {
        return None;
    };
    let scalar = first.bytes() == 4 || types.contains(&"f64") && base != "vmvn";
    let mixed = matches!(ops.get(1), Some(Vector(m)) if m.bytes() == 4) && base != "vfmal";
    if scalar || mixed && base.starts_with("vcvt") {
        if base.starts_with("vcvt") {
            return convert(base, types, ops);
        }
        let size = float_size(split(kind)?.1)?;
        return match ops {
            [Vector(d), Float(_) | Imm(0)] if base.starts_with("vcmp") => {
                let op = find(VFP_TWO, base)? | 1 << 16;
                Some(op | size | rd(d)?)
            }
            [Vector(d), Vector(m)] => match find(VFP_TWO, base) {
                Some(op) => Some(op | size | rd(d)? | rm(m)?),
                None => Some(find(VFP_THREE, base)? | size | rd(d)? | rn(d)? | rm(m)?),
            },
            [Vector(d), Vector(n), Vector(m)] => {
                Some(find(VFP_THREE, base)? | size | rd(d)? | rn(n)? | rm(m)?)
            }
            _ => None,
        };
    }
    let turned = match base {
        "vclt" => "vcgt",
        "vcle" => "vcge",
        "vaclt" => "vacgt",
        "vacle" => "vacge",
        _ => "",
    };
    match ops {
        [Vector(d), .., Imm(n)] if matches!(base, "vorr" | "vbic" | "vand" | "vorn" | "vmvn") => {
            immediate(base, kind, d, *n)
        }
        [Vector(d), Vector(m), Imm(fraction)] if base == "vcvt" => {
            let (to, from) = (split(types.first()?)?, split(types.get(1)?)?);
            let unsigned = if to.0 == 'u' || from.0 == 'u' { U } else { 0 };
            let op = 0xC00 | u32::from(to.0 != 'f') << 8 | u32::from(to.1 == 32) << 9;
            let field = (64 - *fraction as u32) << 16;
            Some(NEON | 0x0080_0010 | op | unsigned | field | quad(d) | rd(d)? | rm(m)?)
        }
        [Vector(d), Vector(m), Float(_) | Imm(0)] if base.starts_with("vc") && base != "vcvt" => {
            two(base, types, d, m)
        }
        [Vector(d), Float(_) | Imm(0)] if base.starts_with("vc") => two(base, types, d, d),
        [Vector(d), Vector(m), Imm(by)] => shift(base, kind, d, m, *by),
        [Vector(d), Imm(by)] => shift(base, kind, d, d, *by),
        [Vector(d), Vector(n), m] if base.starts_with("vfm") && base.ends_with('l') => {
            multiply_halves(base, d, n, m)
        }
        [Vector(d), Vector(n), Vector(m)] if !turned.is_empty() => {
            three(turned, kind, d, m, &Vector(*n))
        }
        [Vector(d), Vector(m)] if !turned.is_empty() => three(turned, kind, d, m, &Vector(*d)),
        [Vector(d), Vector(n), Vector(m)] if find(BITWISE, base).is_some() => {
            Some(NEON | find(BITWISE, base)? | quad(d) | rd(d)? | rn(n)? | rm(m)?)
        }
        [Vector(d), Vector(m)] if find(BITWISE, base).is_some() => {
            Some(NEON | find(BITWISE, base)? | quad(d) | rd(d)? | rn(d)? | rm(m)?)
        }
        // A register shift names the shifted value last.
        [Vector(d), Vector(n), Vector(m)] if base.ends_with("shl") => {
            three(base, kind, d, m, &Vector(*n))
        }
        [Vector(d), Vector(m)] if base.ends_with("shl") => three(base, kind, d, m, &Vector(*d)),
        [Vector(d), Vector(n), m] => three(base, kind, d, n, m),
        [Vector(d), Vector(m)] => {
            let compares = matches!(base, "vceq" | "vcgt" | "vcge");
            if !compares
                && (find(TWO, base).is_some() || base.starts_with("vcvt") || base == "vmovl")
            {
                two(base, types, d, m)
            } else {
                three(base, kind, d, d, &Vector(*m))
            }
        }
        [Vector(d), m @ Lane(..)] => three(base, kind, d, d, m),
        _ => None,
    }
}

fn extension(base: &str, kind: &str, ops: &[Operand]) -> Option<u32> {
    if let Some(code) = find(CRYPTO, base) {
        return match ops {
            [Vector(d), Vector(m)] => Some(code | rd(d)? | rm(m)?),
            [Vector(d), Vector(n), Vector(m)] => Some(code | rd(d)? | rn(n)? | rm(m)?),
            _ => None,
        };
    }
    if base == "vjcvt" {
        let [Vector(d), Vector(m)] = ops else {
            return None;
        };
        return Some(0x0EB9_0BC0 | rd(d)? | rm(m)?);
    }
    let [Vector(d), Vector(n), m, rest @ ..] = ops else {
        return None;
    };
    let start = quad(d) | rd(d)? | rn(n)?;
    // A lane's register has four bits, and its index takes the fifth's place.
    let picked = |m: &Vreg, index: u8| Some(number(m)? | u32::from(index) << 5);
    if let Some((_, each, element)) = DOT.iter().find(|(name, ..)| *name == base) {
        return match m {
            Vector(m) => Some(each | start | rm(m)?),
            Lane(m, index) => Some(element | start | picked(m, *index)?),
            _ => None,
        };
    }
    if let "vfmab" | "vfmat" = base {
        let top = u32::from(base == "vfmat") << 6;
        let start = 0xFC30_0810 | top | rd(d)? | rn(n)?;
        return match m {
            Vector(m) => Some(start | rm(m)?),
            Lane(m, index) => {
                let index = u32::from(*index);
                let index = (index & 1) << 3 | (index >> 1) << 5;
                Some(start | 0x0200_0000 | number(m)? | index)
            }
            _ => None,
        };
    }
    let [Imm(turn)] = rest else { return None };
    let turn = (turn / 90) as u32;
    let single = kind == "f32";
    match (base, m) {
        ("vcadd", Vector(m)) => {
            Some(0xFC80_0800 | (turn >> 1) << 24 | u32::from(single) << 20 | start | rm(m)?)
        }
        ("vcmla", Vector(m)) => {
            Some(0xFC20_0800 | turn << 23 | u32::from(single) << 20 | start | rm(m)?)
        }
        ("vcmla", Lane(m, _)) if single => Some(0xFE80_0800 | turn << 20 | start | rm(m)?),
        ("vcmla", Lane(m, index)) => Some(0xFE00_0800 | turn << 20 | start | picked(m, *index)?),
        _ => None,
    }
}

fn status(to: &Operand) -> Option<u32> {
    let to = match to {
        Reg(g) => r(g),
        // `APSR_nzcv` takes the place of `pc`.
        _ => 15,
    };
    Some(0x0EF1_0A10 | to << 12)
}

/// The Thumb code of an A32 one without its condition.
pub(super) fn thumb(code: u32) -> u32 {
    match code >> 24 {
        0xF2 | 0xF3 => 0xEF00_0000 | (code & U) << 4 | code & 0x00FF_FFFF,
        0xF4 => 0xF900_0000 | code & 0x00FF_FFFF,
        top if top < 0x10 => 0xE000_0000 | code,
        _ => code,
    }
}
