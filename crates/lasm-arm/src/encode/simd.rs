//! AArch64 scalar floating point and NEON.

use super::a64::{named_cond, sf};
use super::{unsigned, x};
use crate::a64::parser::{Form, Gpr, Modifier, Offset, Operand, Shift, Vreg};
use Operand::{Float, Imm, List, Mem, Reg, Vector};

const Q: u32 = 1 << 30;
const U: u32 = 1 << 29;
/// Set in the scalar forms of vector instructions, with `Q`.
pub(crate) const SCALAR: u32 = 1 << 28;
/// The high size bit, which picks a second set of float operations.
const ALT: u32 = 1 << 23;

pub(crate) type Table = &'static [(&'static str, u32)];

pub(super) fn find(table: Table, name: &str) -> Option<u32> {
    table
        .iter()
        .find(|(n, _)| *n == name)
        .map(|(_, code)| *code)
}

const fn u(code: u32) -> u32 {
    code | U
}

/// Three registers of one shape, as bits 15 to 11.
pub(crate) const SAME: Table = &[
    ("shadd", 0),
    ("sqadd", 1 << 11),
    ("srhadd", 2 << 11),
    ("shsub", 4 << 11),
    ("sqsub", 5 << 11),
    ("cmgt", 6 << 11),
    ("cmge", 7 << 11),
    ("sshl", 8 << 11),
    ("sqshl", 9 << 11),
    ("srshl", 10 << 11),
    ("sqrshl", 11 << 11),
    ("smax", 12 << 11),
    ("smin", 13 << 11),
    ("sabd", 14 << 11),
    ("saba", 15 << 11),
    ("add", 16 << 11),
    ("cmtst", 17 << 11),
    ("mla", 18 << 11),
    ("mul", 19 << 11),
    ("smaxp", 20 << 11),
    ("sminp", 21 << 11),
    ("sqdmulh", 22 << 11),
    ("addp", 23 << 11),
    ("uhadd", u(0)),
    ("uqadd", u(1 << 11)),
    ("urhadd", u(2 << 11)),
    ("uhsub", u(4 << 11)),
    ("uqsub", u(5 << 11)),
    ("cmhi", u(6 << 11)),
    ("cmhs", u(7 << 11)),
    ("ushl", u(8 << 11)),
    ("uqshl", u(9 << 11)),
    ("urshl", u(10 << 11)),
    ("uqrshl", u(11 << 11)),
    ("umax", u(12 << 11)),
    ("umin", u(13 << 11)),
    ("uabd", u(14 << 11)),
    ("uaba", u(15 << 11)),
    ("sub", u(16 << 11)),
    ("cmeq", u(17 << 11)),
    ("mls", u(18 << 11)),
    ("pmul", u(19 << 11)),
    ("umaxp", u(20 << 11)),
    ("uminp", u(21 << 11)),
    ("sqrdmulh", u(22 << 11)),
];

pub(crate) const BITWISE: Table = &[
    ("and", 0),
    ("bic", 1 << 22),
    ("orr", 2 << 22),
    ("orn", 3 << 22),
    ("eor", u(0)),
    ("bsl", u(1 << 22)),
    ("bit", u(2 << 22)),
    ("bif", u(3 << 22)),
];

pub(crate) const FLOAT_SAME: Table = &[
    ("fmaxnm", 0),
    ("fmla", 1 << 11),
    ("fadd", 2 << 11),
    ("fmulx", 3 << 11),
    ("fcmeq", 4 << 11),
    ("fmax", 6 << 11),
    ("frecps", 7 << 11),
    ("fminnm", ALT),
    ("fmls", ALT | 1 << 11),
    ("fsub", ALT | 2 << 11),
    ("fmin", ALT | 6 << 11),
    ("frsqrts", ALT | 7 << 11),
    ("fmaxnmp", u(0)),
    ("faddp", u(2 << 11)),
    ("fmul", u(3 << 11)),
    ("fcmge", u(4 << 11)),
    ("facge", u(5 << 11)),
    ("fmaxp", u(6 << 11)),
    ("fdiv", u(7 << 11)),
    ("fminnmp", u(ALT)),
    ("fabd", u(ALT | 2 << 11)),
    ("fcmgt", u(ALT | 4 << 11)),
    ("facgt", u(ALT | 5 << 11)),
    ("fminp", u(ALT | 6 << 11)),
];

/// Two operands half as wide as the result, or a result half as wide.
pub(crate) const DIFFERENT: Table = &[
    ("saddl", 0),
    ("saddw", 1 << 12),
    ("ssubl", 2 << 12),
    ("ssubw", 3 << 12),
    ("addhn", 4 << 12),
    ("sabal", 5 << 12),
    ("subhn", 6 << 12),
    ("sabdl", 7 << 12),
    ("smlal", 8 << 12),
    ("sqdmlal", 9 << 12),
    ("smlsl", 10 << 12),
    ("sqdmlsl", 11 << 12),
    ("smull", 12 << 12),
    ("sqdmull", 13 << 12),
    ("pmull", 14 << 12),
    ("uaddl", u(0)),
    ("uaddw", u(1 << 12)),
    ("usubl", u(2 << 12)),
    ("usubw", u(3 << 12)),
    ("raddhn", u(4 << 12)),
    ("uabal", u(5 << 12)),
    ("rsubhn", u(6 << 12)),
    ("uabdl", u(7 << 12)),
    ("umlal", u(8 << 12)),
    ("umlsl", u(10 << 12)),
    ("umull", u(12 << 12)),
];

/// The last operand is one lane.
pub(crate) const BY_ELEMENT: Table = &[
    ("fmla", 1 << 12),
    ("smlal", 2 << 12),
    ("sqdmlal", 3 << 12),
    ("fmls", 5 << 12),
    ("smlsl", 6 << 12),
    ("sqdmlsl", 7 << 12),
    ("mul", 8 << 12),
    ("fmul", 9 << 12),
    ("smull", 10 << 12),
    ("sqdmull", 11 << 12),
    ("sqdmulh", 12 << 12),
    ("sqrdmulh", 13 << 12),
    ("mla", u(0)),
    ("umlal", u(2 << 12)),
    ("mls", u(4 << 12)),
    ("umlsl", u(6 << 12)),
    ("fmulx", u(9 << 12)),
    ("umull", u(10 << 12)),
    ("sqrdmlah", u(13 << 12)),
    ("sqrdmlsh", u(15 << 12)),
];

pub(crate) const UNARY: Table = &[
    ("rev64", 0),
    ("rev16", 1 << 12),
    ("saddlp", 2 << 12),
    ("suqadd", 3 << 12),
    ("cls", 4 << 12),
    ("cnt", 5 << 12),
    ("sadalp", 6 << 12),
    ("sqabs", 7 << 12),
    ("cmgt", 8 << 12),
    ("cmeq", 9 << 12),
    ("cmlt", 10 << 12),
    ("abs", 11 << 12),
    ("xtn", 18 << 12),
    ("sqxtn", 20 << 12),
    ("rev32", u(0)),
    ("uaddlp", u(2 << 12)),
    ("usqadd", u(3 << 12)),
    ("clz", u(4 << 12)),
    ("mvn", u(5 << 12)),
    ("not", u(5 << 12)),
    ("rbit", u(1 << 22 | 5 << 12)),
    ("uadalp", u(6 << 12)),
    ("sqneg", u(7 << 12)),
    ("cmge", u(8 << 12)),
    ("cmle", u(9 << 12)),
    ("neg", u(11 << 12)),
    ("sqxtun", u(18 << 12)),
    ("shll", u(19 << 12)),
    ("uqxtn", u(20 << 12)),
];

pub(crate) const FLOAT_UNARY: Table = &[
    ("frint32z", 30 << 12),
    ("frint64z", 31 << 12),
    ("frint32x", u(30 << 12)),
    ("frint64x", u(31 << 12)),
    ("fcvtn", 22 << 12),
    ("fcvtl", 23 << 12),
    ("frintn", 24 << 12),
    ("frintm", 25 << 12),
    ("fcvtns", 26 << 12),
    ("fcvtms", 27 << 12),
    ("fcvtas", 28 << 12),
    ("scvtf", 29 << 12),
    ("fcmgt", ALT | 12 << 12),
    ("fcmeq", ALT | 13 << 12),
    ("fcmlt", ALT | 14 << 12),
    ("fabs", ALT | 15 << 12),
    ("frintp", ALT | 24 << 12),
    ("frintz", ALT | 25 << 12),
    ("fcvtps", ALT | 26 << 12),
    ("fcvtzs", ALT | 27 << 12),
    ("urecpe", ALT | 28 << 12),
    ("frecpe", ALT | 29 << 12),
    ("frecpx", ALT | 31 << 12),
    ("fcvtxn", u(22 << 12)),
    ("frinta", u(24 << 12)),
    ("frintx", u(25 << 12)),
    ("fcvtnu", u(26 << 12)),
    ("fcvtmu", u(27 << 12)),
    ("fcvtau", u(28 << 12)),
    ("ucvtf", u(29 << 12)),
    ("fcmge", u(ALT | 12 << 12)),
    ("fcmle", u(ALT | 13 << 12)),
    ("fneg", u(ALT | 15 << 12)),
    ("frinti", u(ALT | 25 << 12)),
    ("fcvtpu", u(ALT | 26 << 12)),
    ("fcvtzu", u(ALT | 27 << 12)),
    ("ursqrte", u(ALT | 28 << 12)),
    ("frsqrte", u(ALT | 29 << 12)),
    ("fsqrt", u(ALT | 31 << 12)),
];

/// All lanes into one scalar.
pub(crate) const ACROSS: Table = &[
    ("saddlv", 3 << 12),
    ("smaxv", 10 << 12),
    ("sminv", 26 << 12),
    ("addv", 27 << 12),
    ("uaddlv", u(3 << 12)),
    ("umaxv", u(10 << 12)),
    ("uminv", u(26 << 12)),
    ("addp", SCALAR | Q | 27 << 12),
];

pub(crate) const FLOAT_ACROSS: Table = &[
    ("fmaxnmv", 12 << 12),
    ("fmaxv", 15 << 12),
    ("fminnmv", ALT | 12 << 12),
    ("fminv", ALT | 15 << 12),
    ("fmaxnmp", SCALAR | Q | 12 << 12),
    ("faddp", SCALAR | Q | 13 << 12),
    ("fmaxp", SCALAR | Q | 15 << 12),
    ("fminnmp", SCALAR | Q | ALT | 12 << 12),
    ("fminp", SCALAR | Q | ALT | 15 << 12),
];

pub(crate) const SHIFT_LEFT: Table = &[
    ("shl", 10 << 11),
    ("sqshl", 14 << 11),
    ("sshll", 20 << 11),
    ("sli", u(10 << 11)),
    ("sqshlu", u(12 << 11)),
    ("uqshl", u(14 << 11)),
    ("ushll", u(20 << 11)),
];

pub(crate) const SHIFT_RIGHT: Table = &[
    ("sshr", 0),
    ("ssra", 2 << 11),
    ("srshr", 4 << 11),
    ("srsra", 6 << 11),
    ("shrn", 16 << 11),
    ("rshrn", 17 << 11),
    ("sqshrn", 18 << 11),
    ("sqrshrn", 19 << 11),
    ("scvtf", 28 << 11),
    ("fcvtzs", 31 << 11),
    ("ushr", u(0)),
    ("usra", u(2 << 11)),
    ("urshr", u(4 << 11)),
    ("ursra", u(6 << 11)),
    ("sri", u(8 << 11)),
    ("sqshrun", u(16 << 11)),
    ("sqrshrun", u(17 << 11)),
    ("uqshrn", u(18 << 11)),
    ("uqrshrn", u(19 << 11)),
    ("ucvtf", u(28 << 11)),
    ("fcvtzu", u(31 << 11)),
];

pub(crate) const PERMUTE: Table = &[
    ("uzp1", 1 << 12),
    ("trn1", 2 << 12),
    ("zip1", 3 << 12),
    ("uzp2", 5 << 12),
    ("trn2", 6 << 12),
    ("zip2", 7 << 12),
];

/// Scalar float operations with one source, then two.
pub(crate) const ONE_SOURCE: Table = &[
    ("fmov", 0),
    ("fabs", 1 << 15),
    ("fneg", 2 << 15),
    ("fsqrt", 3 << 15),
    ("frintn", 8 << 15),
    ("frintp", 9 << 15),
    ("frintm", 10 << 15),
    ("frintz", 11 << 15),
    ("frinta", 12 << 15),
    ("frintx", 14 << 15),
    ("frinti", 15 << 15),
    ("frint32z", 16 << 15),
    ("frint32x", 17 << 15),
    ("frint64z", 18 << 15),
    ("frint64x", 19 << 15),
];

pub(crate) const TWO_SOURCES: Table = &[
    ("fmul", 0),
    ("fdiv", 1 << 12),
    ("fadd", 2 << 12),
    ("fsub", 3 << 12),
    ("fmax", 4 << 12),
    ("fmin", 5 << 12),
    ("fmaxnm", 6 << 12),
    ("fminnm", 7 << 12),
    ("fnmul", 8 << 12),
];

pub(crate) const THREE_SOURCES: Table = &[
    ("fmadd", 0),
    ("fmsub", 1 << 15),
    ("fnmadd", 1 << 21),
    ("fnmsub", 1 << 21 | 1 << 15),
];

/// Between float and general registers: the rounding mode and the operation.
pub(crate) const CONVERT: Table = &[
    ("fcvtns", 0),
    ("fcvtnu", 1 << 16),
    ("scvtf", 2 << 16),
    ("ucvtf", 3 << 16),
    ("fcvtas", 4 << 16),
    ("fcvtau", 5 << 16),
    ("fcvtps", 8 << 16),
    ("fcvtpu", 9 << 16),
    ("fcvtms", 16 << 16),
    ("fcvtmu", 17 << 16),
    ("fcvtzs", 24 << 16),
    ("fcvtzu", 25 << 16),
];

fn rd(v: &Vreg) -> u32 {
    v.n.into()
}

fn rn(v: &Vreg) -> u32 {
    rd(v) << 5
}

fn rm(v: &Vreg) -> u32 {
    rd(v) << 16
}

fn lane(v: &Vreg) -> u32 {
    match v.form {
        Form::Scalar(b) | Form::Lanes(_, b) | Form::Element(b, _) | Form::Alternate(b, _) => {
            b.into()
        }
    }
}

fn is_scalar(v: &Vreg) -> bool {
    matches!(v.form, Form::Scalar(_))
}

/// The lane size as the two bits at 22.
fn size(v: &Vreg) -> u32 {
    lane(v).trailing_zeros() << 22
}

/// `Q` for a whole register, and the bits that make an instruction scalar.
fn shape(v: &Vreg) -> u32 {
    match v.form {
        Form::Scalar(_) => SCALAR | Q,
        _ if v.bytes() == 16 => Q,
        _ => 0,
    }
}

/// `base` with the size bit of a float lane, or `half` for the half-precision encoding.
fn float_size(v: &Vreg, base: u32, half: u32) -> Option<u32> {
    match lane(v) {
        2 => Some(half),
        4 => Some(base),
        8 => Some(base | 1 << 22),
        _ => None,
    }
}

/// The type field of a scalar float instruction.
fn float_type(v: &Vreg) -> Option<u32> {
    if !is_scalar(v) {
        return None;
    }
    match lane(v) {
        2 => Some(3 << 22),
        4 => Some(0),
        8 => Some(1 << 22),
        _ => None,
    }
}

/// A lane's size and index in the five bits of `dup` and `ins`.
fn picked(v: &Vreg) -> Option<u32> {
    let Form::Element(bytes, index) = v.form else {
        return None;
    };
    Some((u32::from(index) << 1 | 1) << bytes.trailing_zeros())
}

/// The eight bits that stand for a float constant.
pub(super) fn float_immediate(value: f64) -> Option<u32> {
    let bits = value.to_bits();
    let top = (bits >> 48) as u32;
    let fits = bits << 16 == 0 && matches!(top >> 6 & 0x1FF, 0x100 | 0x0FF);
    fits.then_some(top >> 8 & 0x80 | top & 0x7F)
}

/// The value of `mov`-style immediates, with the bits its eight are split into.
fn split(byte: u32) -> u32 {
    byte >> 5 << 16 | (byte & 31) << 5
}

fn immediate(name: &str, ops: &[Operand]) -> Option<u32> {
    let (Vector(d), value) = (ops.first()?, ops.get(1)?) else {
        return None;
    };
    let whole = if d.bytes() == 16 { Q } else { 0 };
    let base = 0x0F00_0400 | whole | rd(d);
    if let Float(value) = value {
        let kind = match lane(d) {
            2 => 0xF800,
            4 => 0xF000,
            _ => U | 0xF000,
        };
        return Some(base | kind | split(float_immediate(*value)?));
    }
    let Imm(value) = value else { return None };
    if lane(d) == 8 {
        // Every byte is all zeros or all ones, one bit for each.
        let bytes = (*value as u64).to_le_bytes();
        let mut mask = 0;
        for (k, byte) in bytes.into_iter().enumerate() {
            match byte {
                0 => {}
                0xFF => mask |= 1 << k,
                _ => return None,
            }
        }
        return (name == "movi").then_some(base | U | 0xE000 | split(mask));
    }
    let (by, ones) = match ops.get(2) {
        None => (0, false),
        Some(Operand::Modifier(Modifier::Shift(Shift::Lsl, by))) => (*by, false),
        Some(Operand::Modifier(Modifier::Msl(by))) => (*by, true),
        _ => return None,
    };
    let by = u32::from(by) / 8;
    let mode = match lane(d) {
        _ if ones => 0xC + by - 1,
        1 => 0xE,
        2 => 0x8 | by << 1,
        _ => by << 1,
    };
    let kind = match name {
        "movi" => 0,
        "mvni" => U,
        "orr" => 1 << 12,
        _ => U | 1 << 12,
    };
    Some(base | kind | mode << 12 | split(unsigned(*value, 8)?))
}

/// The two halves of a `...2` name.
fn upper(name: &str, table: Table) -> Option<(&str, u32)> {
    if find(table, name).is_some() {
        return Some((name, 0));
    }
    let base = name.strip_suffix('2')?;
    find(table, base).map(|_| (base, Q))
}

fn shifted(name: &str, d: &Vreg, n: &Vreg, by: i64) -> Option<u32> {
    // The narrower side gives the lane size.
    let small = if lane(d) < lane(n) { d } else { n };
    let bits = 8 * i64::from(lane(small));
    let form = if is_scalar(d) { SCALAR | Q } else { 0 } | shape(small);
    let base = 0x0F00_0400 | form | rn(n) | rd(d);
    if let Some((left, _)) = upper(name, SHIFT_LEFT) {
        let field = (0..bits).contains(&by).then_some(bits + by)?;
        return Some(base | find(SHIFT_LEFT, left)? | (field as u32) << 16);
    }
    let (right, _) = upper(name, SHIFT_RIGHT)?;
    let field = (1..=bits).contains(&by).then_some(2 * bits - by)?;
    Some(base | find(SHIFT_RIGHT, right)? | (field as u32) << 16)
}

fn by_element(name: &str, d: &Vreg, n: &Vreg, m: &Vreg) -> Option<u32> {
    let Form::Element(bytes, index) = m.form else {
        return None;
    };
    let index = u32::from(index);
    // Half lanes use the register's fifth bit for the index.
    let (h, l, m_bit) = match bytes {
        2 => (index >> 2, index >> 1 & 1, (index & 1) << 20),
        4 => (index >> 1, index & 1, 0),
        _ => (index, 0, 0),
    };
    let low = shape(n) | rn(n) | rd(d) | rm(m) | h << 11 | l << 21 | m_bit;
    if let Some(code) = match name {
        "fmlal" => Some(0),
        "fmlsl" => Some(4 << 12),
        "fmlal2" => Some(U | 8 << 12),
        "fmlsl2" => Some(U | 12 << 12),
        _ => None,
    } {
        let whole = if d.bytes() == 16 { Q } else { 0 };
        return Some(0x0F80_0000 | code | whole | low);
    }
    let (base, _) = upper(name, BY_ELEMENT)?;
    let code = 0x0F00_0000 | find(BY_ELEMENT, base)? | low;
    Some(if name.starts_with('f') {
        code | match bytes {
            2 => 0,
            4 => 2 << 22,
            _ => 3 << 22,
        }
    } else {
        code | size(m)
    })
}

fn three(name: &str, d: &Vreg, n: &Vreg, m: &Vreg) -> Option<u32> {
    if matches!(m.form, Form::Element(..)) {
        return by_element(name, d, n, m);
    }
    let regs = rm(m) | rn(n) | rd(d);
    if let Some(ty) = float_type(d)
        && let Some(op) = find(TWO_SOURCES, name)
    {
        return Some(0x1E20_0800 | ty | op | regs);
    }
    // These are the opposite comparison with the operands swapped.
    let turned = match name {
        "cmle" => "cmge",
        "cmlt" => "cmgt",
        "cmls" => "cmhs",
        "cmlo" => "cmhi",
        "fcmle" => "fcmge",
        "fcmlt" => "fcmgt",
        "facle" => "facge",
        "faclt" => "facgt",
        _ => "",
    };
    if !turned.is_empty() {
        return three(turned, d, m, n);
    }
    let same = shape(d) | regs;
    if let Some(op) = find(BITWISE, name) {
        return Some(0x0E20_1C00 | same | op);
    }
    if let Some(op) = find(SAME, name) {
        return Some(0x0E20_0400 | same | op | size(d));
    }
    if let Some(op) = find(FLOAT_SAME, name) {
        return Some(op | same | float_size(d, 0x0E20_C400, 0x0E40_0400)?);
    }
    if let Some(op) = find(PERMUTE, name) {
        return Some(0x0E00_0800 | same | op | size(d));
    }
    let special = match name {
        "sqrdmlah" => 0x2E00_8400 | size(d),
        "sqrdmlsh" => 0x2E00_8C00 | size(d),
        "fmlal" => 0x0E20_EC00,
        "fmlsl" => 0x0EA0_EC00,
        "fmlal2" => 0x2E20_CC00,
        "fmlsl2" => 0x2EA0_CC00,
        _ => 0,
    };
    if special != 0 {
        return Some(special | same);
    }
    let (base, _) = upper(name, DIFFERENT)?;
    // The narrowest operand gives the lane size and which half is used.
    let small = [d, n, m].into_iter().min_by_key(|v| lane(v))?;
    Some(0x0E20_0000 | shape(small) | regs | find(DIFFERENT, base)? | size(small))
}

fn two(name: &str, d: &Vreg, n: &Vreg) -> Option<u32> {
    let regs = rn(n) | rd(d);
    if let (Some(to), Some(from)) = (float_type(d), float_type(n)) {
        if name == "fcvt" {
            return Some(0x1E22_4000 | from | to >> 7 | regs);
        }
        if let Some(op) = find(ONE_SOURCE, name) {
            return Some(0x1E20_4000 | to | op | regs);
        }
    }
    if name == "mov" || name == "dup" || name == "ins" {
        return match (d.form, n.form) {
            (Form::Element(..), Form::Element(bytes, index)) => {
                let from = u32::from(index) << bytes.trailing_zeros() << 11;
                Some(0x6E00_0400 | picked(d)? << 16 | from | regs)
            }
            (_, Form::Element(..)) => Some(0x0E00_0400 | shape(d) | picked(n)? << 16 | regs),
            (Form::Lanes(..), Form::Lanes(..)) => Some(0x0EA0_1C00 | shape(d) | rm(n) | regs),
            _ => None,
        };
    }
    if is_scalar(d) && !is_scalar(n) {
        let whole = if n.bytes() == 16 { Q } else { 0 };
        if let Some(op) = find(ACROSS, name) {
            return Some(0x0E30_0800 | op | whole | size(n) | regs);
        }
        let op = find(FLOAT_ACROSS, name)? | whole;
        // Only the half-precision forms leave out bit 29.
        return Some(op | float_size(n, u(0x0E30_0800), 0x0E30_0800)? | regs);
    }
    let small = if lane(d) < lane(n) { d } else { n };
    let form = shape(small) | regs;
    if let Some((base, _)) = upper(name, UNARY) {
        return Some(0x0E20_0800 | form | find(UNARY, base)? | size(small));
    }
    if name.starts_with("fcvtl") || name.starts_with("fcvtn") && lane(d) < lane(n) {
        let (base, _) = upper(name, FLOAT_UNARY)?;
        let wide = u32::from(lane(small) == 4) << 22;
        return Some(0x0E20_0800 | form | find(FLOAT_UNARY, base)? | wide);
    }
    let (base, _) = upper(name, FLOAT_UNARY)?;
    let op = find(FLOAT_UNARY, base)?;
    if base == "fcvtxn" {
        return Some(0x0E60_0800 | form | op);
    }
    Some(op | form | float_size(d, 0x0E20_0800, 0x0E78_0800)?)
}

/// `ld1` to `ld4`, their `r` forms, and the stores.
fn structure(name: &str, ops: &[Operand]) -> Option<u32> {
    let [
        List(list),
        Mem {
            base,
            offset,
            pre: false,
        },
        rest @ ..,
    ] = ops
    else {
        return None;
    };
    if *offset != Offset::Imm(0) {
        return None;
    }
    let first = list.first()?;
    let step = match rest {
        [] => 0,
        [Imm(_)] => 1 << 23 | 31 << 16,
        [Reg(m)] => 1 << 23 | x(m) << 16,
        _ => return None,
    };
    let load = if name.starts_with("ld") { 1 << 22 } else { 0 };
    let low = load | step | x(base) << 5 | rd(first);
    let many = u32::from(name.as_bytes().get(2)?.checked_sub(b'1')?);
    let kind = (many & 1) << 21 | (many >> 1) << 13;
    let log = lane(first).trailing_zeros();
    if name.ends_with('r') {
        return Some(0x0D00_C000 | shape(first) | low | kind | log << 10);
    }
    if let Form::Element(bytes, index) = first.form {
        let at = u32::from(index) * u32::from(bytes);
        let group = match log {
            0 => 0,
            1 => 2 << 13,
            _ => 4 << 13,
        };
        let double = u32::from(log == 3) << 10;
        let place = (at >> 3) << 30 | (at >> 2 & 1) << 12 | (at & 3) << 10;
        return Some(0x0D00_0000 | low | kind | group | double | place);
    }
    let op = match (many, list.len()) {
        (0, 1) => 7,
        (0, 2) => 10,
        (0, 3) => 6,
        (0, 4) => 2,
        (1, _) => 8,
        (2, _) => 4,
        _ => 0,
    };
    Some(0x0C00_0000 | shape(first) | low | op << 12 | log << 10)
}

fn general(name: &str, ops: &[Operand]) -> Option<u32> {
    let fraction = match ops.get(2) {
        Some(Imm(n)) => Some(*n as u32),
        None => None,
        _ => return None,
    };
    match (&ops[0], &ops[1]) {
        (Reg(g), Vector(v)) if matches!(v.form, Form::Element(..)) => match name {
            "fmov" => Some(0x9EAE_0000 | rn(v) | x(g)),
            _ => {
                let op = if name == "smov" { 0x2C00 } else { 0x3C00 };
                let wide = if name == "smov" { g.wide } else { lane(v) == 8 };
                let q = if wide { Q } else { 0 };
                Some(0x0E00_0000 | op | q | picked(v)? << 16 | rn(v) | x(g))
            }
        },
        (Vector(v), Reg(g)) if matches!(v.form, Form::Element(..)) => match name {
            "fmov" => Some(0x9EAF_0000 | x(g) << 5 | rd(v)),
            _ => Some(0x4E00_1C00 | picked(v)? << 16 | x(g) << 5 | rd(v)),
        },
        (Vector(v), Reg(g)) if name == "dup" => {
            Some(0x0E00_0C00 | shape(v) | lane(v) << 16 | x(g) << 5 | rd(v))
        }
        (Reg(g), Vector(v)) => {
            let op = if name == "fmov" {
                6 << 16
            } else {
                find(CONVERT, name)?
            };
            scaled(op, g, v, fraction).map(|code| code | rn(v) | x(g))
        }
        (Vector(v), Reg(g)) => {
            let op = if name == "fmov" {
                7 << 16
            } else {
                find(CONVERT, name)?
            };
            scaled(op, g, v, fraction).map(|code| code | x(g) << 5 | rd(v))
        }
        _ => None,
    }
}

fn scaled(op: u32, g: &Gpr, v: &Vreg, fraction: Option<u32>) -> Option<u32> {
    let base = sf(g) | float_type(v)? | op;
    Some(match fraction {
        Some(n) => 0x1E00_0000 | base | (64 - n) << 10,
        None => 0x1E20_0000 | base,
    })
}

pub(super) fn encode(name: &str, ops: &[Operand]) -> Option<u32> {
    match ops {
        [List(_), ..] => structure(name, ops),
        [Vector(d), List(list), Vector(m)] => {
            let extends = u32::from(name == "tbx") << 12;
            let many = (list.len() as u32 - 1) << 13;
            Some(0x0E00_0000 | shape(d) | rm(m) | many | extends | rn(list.first()?) | rd(d))
        }
        [Vector(d), Float(value)] if is_scalar(d) => {
            if matches!(name, "fcmp" | "fcmpe") {
                let signals = u32::from(name == "fcmpe") << 4;
                return Some(0x1E20_2008 | float_type(d)? | rn(d) | signals);
            }
            // Zero has no short form, so GNU as moves the zero register instead.
            if *value == 0.0 {
                return None;
            }
            Some(0x1E20_1000 | float_type(d)? | float_immediate(*value)? << 13 | rd(d))
        }
        [Vector(d), Imm(0)] if matches!(name, "fcmp" | "fcmpe") => {
            encode(name, &[Vector(*d), Float(0.0)])
        }
        [Vector(n), Vector(m)] if matches!(name, "fcmp" | "fcmpe") => {
            let signals = u32::from(name == "fcmpe") << 4;
            Some(0x1E20_2000 | float_type(n)? | rm(m) | rn(n) | signals)
        }
        [Vector(n), Vector(m), Imm(flags), c] => {
            let signals = u32::from(name == "fccmpe") << 4;
            let extra = named_cond(c).map(|c| c << 12);
            match name {
                "fccmp" | "fccmpe" => {
                    let low = extra? | unsigned(*flags, 4)? | signals;
                    Some(0x1E20_0400 | float_type(n)? | rm(m) | rn(n) | low)
                }
                _ => None,
            }
        }
        [Vector(d), Vector(n), Vector(m), Vector(a)] => {
            let op = find(THREE_SOURCES, name)? | rd(a) << 10;
            Some(0x1F00_0000 | float_type(d)? | op | rm(m) | rn(n) | rd(d))
        }
        [Vector(d), Vector(n), Vector(m), Imm(by)] if name == "ext" => {
            Some(0x2E00_0000 | shape(d) | rm(m) | unsigned(*by, 4)? << 11 | rn(n) | rd(d))
        }
        [Vector(d), Vector(n), Vector(m), c] if name == "fcsel" => {
            Some(0x1E20_0C00 | float_type(d)? | named_cond(c)? << 12 | rm(m) | rn(n) | rd(d))
        }
        [Vector(d), Vector(n), Vector(m)] => three(name, d, n, m),
        [Vector(d), Vector(n)] => match name {
            "sxtl" | "uxtl" | "sxtl2" | "uxtl2" => {
                let long = if name.starts_with('s') {
                    "sshll"
                } else {
                    "ushll"
                };
                shifted(long, d, n, 0)
            }
            _ => two(name, d, n),
        },
        [Vector(d), Vector(n), Float(_) | Imm(0)]
            if name.starts_with("cm") || name.starts_with("fcm") =>
        {
            two(name, d, n)
        }
        [Vector(d), Vector(n), Imm(_)] if name.starts_with("shll") => two(name, d, n),
        [Vector(d), Vector(n), Imm(by)] => shifted(name, d, n, *by),
        [Vector(_), Reg(_), ..] | [Reg(_), Vector(_), ..] => general(name, ops),
        [Vector(_), Imm(_) | Float(_), ..] => immediate(name, ops),
        _ => None,
    }
}
