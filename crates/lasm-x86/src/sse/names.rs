use lasm_ir::FloatOp;

pub(crate) const MOVES: [&str; 11] = [
    "movaps", "movups", "movapd", "movupd", "movdqa", "movdqu", "movntps", "movntpd", "movntdq",
    "movntdqa", "lddqu",
];

const NAMED: [&str; 49] = [
    "movlps",
    "movhps",
    "movlpd",
    "movhpd",
    "movddup",
    "movshdup",
    "movsldup",
    "andpd",
    "andps",
    "pand",
    "andnpd",
    "andnps",
    "pandn",
    "orpd",
    "orps",
    "por",
    "xorpd",
    "xorps",
    "pxor",
    "movsd",
    "movss",
    "unpcklpd",
    "unpckhpd",
    "unpcklps",
    "unpckhps",
    "movlhps",
    "movhlps",
    "shufps",
    "shufpd",
    "pshufd",
    "cvtsi2sd",
    "cvtsi2ss",
    "cvttsd2si",
    "cvtsd2si",
    "cvttss2si",
    "cvtss2si",
    "cvtsd2ss",
    "cvtss2sd",
    "ucomisd",
    "comisd",
    "ucomiss",
    "comiss",
    "roundsd",
    "roundss",
    "roundpd",
    "roundps",
    "ldmxcsr",
    "stmxcsr",
    "maskmovdqu",
];

pub(crate) const PACKED_CONVERSIONS: [&str; 8] = [
    "cvtdq2pd",
    "cvtdq2ps",
    "cvtps2pd",
    "cvtpd2ps",
    "cvttps2dq",
    "cvtps2dq",
    "cvttpd2dq",
    "cvtpd2dq",
];

const VEX_ONLY: [&str; 30] = [
    "maskmovps",
    "maskmovpd",
    "pmaskmovd",
    "pmaskmovq",
    "gatherdps",
    "gatherdpd",
    "gatherqps",
    "gatherqpd",
    "pgatherdd",
    "pgatherdq",
    "pgatherqd",
    "pgatherqq",
    "zeroupper",
    "zeroall",
    "movq",
    "movd",
    "broadcastss",
    "broadcastsd",
    "broadcastf128",
    "broadcasti128",
    "extractf128",
    "extracti128",
    "insertf128",
    "inserti128",
    "perm2f128",
    "perm2i128",
    "permilps",
    "permilpd",
    "permpd",
    "permq",
];

// Bit `c` of the mask is the result for compare code `c`; 16 to 31 repeat 0 to 15.
pub(crate) const PREDICATES: [(&str, u32); 32] = [
    ("eq", 0b0100),
    ("lt", 0b0010),
    ("le", 0b0110),
    ("unord", 0b1000),
    ("neq", 0b1011),
    ("nlt", 0b1101),
    ("nle", 0b1001),
    ("ord", 0b0111),
    ("eq_uq", 0b1100),
    ("nge", 0b1010),
    ("ngt", 0b1110),
    ("false", 0),
    ("neq_oq", 0b0011),
    ("ge", 0b0101),
    ("gt", 0b0001),
    ("true", 0b1111),
    ("eq_os", 0b0100),
    ("lt_oq", 0b0010),
    ("le_oq", 0b0110),
    ("unord_s", 0b1000),
    ("neq_us", 0b1011),
    ("nlt_uq", 0b1101),
    ("nle_uq", 0b1001),
    ("ord_s", 0b0111),
    ("eq_us", 0b1100),
    ("nge_uq", 0b1010),
    ("ngt_uq", 0b1110),
    ("false_os", 0),
    ("neq_os", 0b0011),
    ("ge_oq", 0b0101),
    ("gt_oq", 0b0001),
    ("true_us", 0b1111),
];

const PREDICATE_ALIASES: [(&str, usize); 14] = [
    ("eq_oq", 0),
    ("lt_os", 1),
    ("le_os", 2),
    ("unord_q", 3),
    ("neq_uq", 4),
    ("nlt_us", 5),
    ("nle_us", 6),
    ("ord_q", 7),
    ("nge_us", 9),
    ("ngt_us", 10),
    ("false_oq", 11),
    ("ge_os", 13),
    ("gt_os", 14),
    ("true_uq", 15),
];

pub(crate) fn arithmetic(name: &str) -> Option<(FloatOp, u8, bool)> {
    let (op, kind) = name.split_at(name.len().checked_sub(2)?);
    let op = match op {
        "add" => FloatOp::Add,
        "sub" => FloatOp::Sub,
        "mul" => FloatOp::Mul,
        "div" => FloatOp::Div,
        "min" => FloatOp::Min,
        "max" => FloatOp::Max,
        "sqrt" => FloatOp::Sqrt,
        "rcp" => FloatOp::Recip,
        "rsqrt" => FloatOp::RecipSqrt,
        _ => return None,
    };
    let (bits, packed) = shape(kind)?;
    if bits == 64 && matches!(op, FloatOp::Recip | FloatOp::RecipSqrt) {
        return None;
    }
    Some((op, bits, packed))
}

fn shape(kind: &str) -> Option<(u8, bool)> {
    Some(match kind {
        "sd" => (64, false),
        "ss" => (32, false),
        "pd" => (64, true),
        "ps" => (32, true),
        _ => return None,
    })
}

pub(crate) fn compare(name: &str) -> Option<(Option<usize>, u8, bool)> {
    let rest = name.strip_prefix("cmp")?;
    let (predicate, kind) = rest.split_at(rest.len().checked_sub(2)?);
    let (bits, packed) = shape(kind)?;
    if predicate.is_empty() {
        return Some((None, bits, packed));
    }
    let index = PREDICATES
        .iter()
        .position(|(n, _)| *n == predicate)
        .or_else(|| {
            PREDICATE_ALIASES
                .iter()
                .find(|(n, _)| *n == predicate)
                .map(|(_, i)| *i)
        })?;
    Some((Some(index), bits, packed))
}

fn known(name: &str) -> bool {
    arithmetic(name).is_some()
        || compare(name).is_some()
        || NAMED.contains(&name)
        || MOVES.contains(&name)
        || PACKED_CONVERSIONS.contains(&name)
        || crate::simd::HASHES.contains(&name)
        || crate::simd::entry(name).is_some_and(|e| !e.vex_only)
}

/// A fused multiply-add: the order of its operands, what it negates in even and odd lanes, the bits
/// of a lane, and whether it is on whole vectors.
pub(crate) type Fused<'a> = (&'a str, [u32; 2], u8, bool);

pub(crate) fn fused(name: &str) -> Option<Fused<'_>> {
    let (neg, rest) = [
        ("fmaddsub", [2, 0]),
        ("fmsubadd", [0, 2]),
        ("fmadd", [0, 0]),
        ("fmsub", [2, 2]),
        ("fnmadd", [1, 1]),
        ("fnmsub", [3, 3]),
    ]
    .into_iter()
    .find_map(|(prefix, neg)| name.strip_prefix(prefix).map(|rest| (neg, rest)))?;
    let (order, suffix) = rest.split_at_checked(3)?;
    let (bits, packed) = match suffix {
        "pd" => (64, true),
        "ps" => (32, true),
        "sd" if neg[0] == neg[1] => (64, false),
        "ss" if neg[0] == neg[1] => (32, false),
        _ => return None,
    };
    matches!(order, "132" | "213" | "231").then_some((order, neg, bits, packed))
}

pub(crate) fn base(mnemonic: &str) -> Option<(&str, bool, Option<u8>)> {
    let mut name = mnemonic;
    let mut src = None;
    for (suffix, size) in [('x', 16), ('y', 32), ('z', 64)] {
        if let Some(trimmed) = mnemonic.strip_suffix(suffix)
            && matches!(trimmed, "vcvtpd2ps" | "vcvttpd2dq" | "vcvtpd2dq")
        {
            name = trimmed;
            src = Some(size);
        }
    }
    if known(name) {
        return Some((name, false, src));
    }
    let rest = name.strip_prefix('v')?;
    ((known(rest) && !crate::simd::HASHES.contains(&rest))
        || VEX_ONLY.contains(&rest)
        || crate::simd::VEX_EXTRAS.contains(&rest)
        || crate::simd::entry(rest).is_some()
        || fused(rest).is_some())
    .then_some((rest, true, src))
}
