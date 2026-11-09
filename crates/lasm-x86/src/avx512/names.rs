use crate::simd::{Shape, entry};
use crate::sse::names::{MOVES, PACKED_CONVERSIONS, compare, fused};

/// An operation the runtime does lane by lane. A word holds two 16-bit or four 8-bit lanes.
#[derive(Clone, PartialEq, Debug)]
pub(crate) struct Lanes {
    pub f: String,
    pub sources: Vec<u8>,
    pub dst: u8,
    pub float: bool,
    pub imm: bool,
    /// The destination is the first source.
    pub tied: bool,
    pub scalar: bool,
}

/// The size of an element by a name's last letters.
fn suffix(name: &str) -> u8 {
    match name {
        // In these a `ps` or `sd` at the end is part of a word like `pabsd`.
        _ if name.starts_with('p') && !name.starts_with("perm") => match name.as_bytes().last() {
            Some(b'b') => 8,
            Some(b'w') => 16,
            Some(b'd' | b's') => 32,
            Some(b'q') => 64,
            _ => 0,
        },
        _ if name.ends_with("ps") || name.ends_with("ss") => 32,
        _ if name.ends_with("pd") || name.ends_with("sd") => 64,
        _ if name.ends_with("ph") || name.ends_with("sh") => 16,
        _ if name.ends_with('b') => 8,
        _ if name.ends_with('w') => 16,
        _ if name.ends_with('d') => 32,
        _ if name.ends_with('q') => 64,
        _ => 0,
    }
}

/// How many bits of the destination one mask bit covers, or 0 for what takes no mask.
pub(crate) fn masked(name: &str) -> u8 {
    match name {
        "psadbw" | "pclmulqdq" | "pslldq" | "psrldq" => 0,
        _ if name.starts_with("aes") => 0,
        "pmaddwd" | "movdqa32" | "movdqu32" | "fmulcph" | "fcmulcph" | "fmaddcph" | "fcmaddcph"
        | "fmulcsh" | "fcmulcsh" | "fmaddcsh" | "fcmaddcsh" => 32,
        "movdqa64" | "movdqu64" => 64,
        "pmaddubsw" | "movdqu16" | "punpcklwd" | "punpckhwd" | "cvtps2ph" | "cvtneps2bf16"
        | "cvtne2ps2bf16" => 16,
        "movdqu8" | "punpcklbw" | "punpckhbw" | "palignr" => 8,
        "punpckldq" | "punpckhdq" | "cvtph2psx" | "movshdup" | "movsldup" => 32,
        "movddup" => 64,
        "cvtps2phx" => 16,
        _ if name.contains("32x") => 32,
        _ if name.contains("64x") => 64,
        _ if name.starts_with("cvt") => name
            .split_once('2')
            .map_or(0, |(_, to)| conversion_bits(to)),
        _ => suffix(name),
    }
}

/// Whether only the lowest element is worked on.
pub(crate) fn scalar(name: &str) -> bool {
    lanes(name).is_some_and(|l| l.scalar)
        || (matches!(
            name.get(name.len().saturating_sub(2)..),
            Some("ss" | "sd" | "sh")
        ) && !MOVES.contains(&name)
            && !["pack", "broadcast", "p"]
                .iter()
                .any(|s| name.starts_with(s)))
}

/// How many bits `{1toN}` repeats, which is also how far apart a masked load's lanes are.
pub(crate) fn source(name: &str) -> u8 {
    match name {
        "pmultishiftqb" | "gf2p8affineqb" | "gf2p8affineinvqb" => 64,
        "packssdw" | "packusdw" | "cvtneps2bf16" | "cvtne2ps2bf16" | "dpbf16ps" => 32,
        _ if name.starts_with("pmovzx") || name.starts_with("pmovsx") => {
            entry(name).map_or(0, |e| e.bits)
        }
        _ if name.starts_with("cvt") => name.split_once('2').map_or(0, |(from, _)| {
            conversion_bits(from.trim_start_matches("cvt").trim_start_matches('t'))
        }),
        _ => masked(name),
    }
}

fn conversion_bits(kind: &str) -> u8 {
    match kind {
        "ph" | "w" | "uw" | "phx" | "sh" => 16,
        "ps" | "dq" | "udq" | "psx" | "ss" => 32,
        "pd" | "qq" | "uqq" | "sd" => 64,
        _ => 0,
    }
}

fn conversion(name: &str) -> Option<Lanes> {
    let rest = name.strip_prefix("cvt")?;
    let (truncate, rest) = match rest.strip_prefix('t') {
        Some(rest) => ("t", rest),
        None => ("", rest),
    };
    let (from, to) = rest.split_once('2')?;
    let to = match (from, to) {
        ("ph", "psx") => "ps",
        ("ps", "phx") => "ph",
        ("ph", "ps") | ("ps", "ph") => return None,
        _ => to,
    };
    if PACKED_CONVERSIONS.contains(&name) {
        return None;
    }
    let kind = |k: &str| {
        Some(match k {
            "ph" => "f16",
            "ps" => "f32",
            "pd" => "f64",
            "w" => "i16",
            "uw" => "u16",
            "dq" => "i32",
            "udq" => "u32",
            "qq" => "i64",
            "uqq" => "u64",
            _ => return None,
        })
    };
    let (source, target) = (kind(from)?, kind(to)?);
    let floats = [source, target].map(|k| k.starts_with('f'));
    if floats == [false, false] || (truncate == "t" && target.starts_with('f')) {
        return None;
    }
    let small = ["i16", "u16"];
    if (small.contains(&source) && target != "f16") || (small.contains(&target) && source != "f16")
    {
        return None;
    }
    Some(Lanes {
        f: format!("{truncate}{source}to{target}"),
        sources: vec![conversion_bits(from)],
        dst: conversion_bits(to),
        float: true,
        imm: false,
        tied: false,
        scalar: false,
    })
}

pub(crate) fn lanes(name: &str) -> Option<Lanes> {
    let bits = suffix(name);
    let whole = |f: &str, sources: usize, imm: bool, tied: bool| Lanes {
        f: format!("{f}{bits}"),
        sources: vec![bits; sources],
        dst: bits,
        float: false,
        imm,
        tied,
        scalar: false,
    };
    let int = match name {
        "pabsq" => whole("abs", 1, false, false),
        "pminsq" => whole("min", 2, false, false),
        "pmaxsq" => whole("max", 2, false, false),
        "pminuq" => whole("minu", 2, false, false),
        "pmaxuq" => whole("maxu", 2, false, false),
        "pmullq" => whole("mul", 2, false, false),
        "psravw" | "psravq" => whole("sar", 2, false, false),
        "psllvw" => whole("shl", 2, false, false),
        "psrlvw" => whole("shr", 2, false, false),
        "prolvd" | "prolvq" => whole("rol", 2, false, false),
        "prorvd" | "prorvq" => whole("ror", 2, false, false),
        "prold" | "prolq" => whole("roli", 1, true, false),
        "prord" | "prorq" => whole("rori", 1, true, false),
        "plzcntd" | "plzcntq" => whole("lzcnt", 1, false, false),
        "popcntb" | "popcntw" | "popcntd" | "popcntq" => whole("popcnt", 1, false, false),
        "pshldw" | "pshldd" | "pshldq" => whole("shldi", 2, true, false),
        "pshrdw" | "pshrdd" | "pshrdq" => whole("shrdi", 2, true, false),
        "pshldvw" | "pshldvd" | "pshldvq" => whole("shld", 3, false, true),
        "pshrdvw" | "pshrdvd" | "pshrdvq" => whole("shrd", 3, false, true),
        "pmadd52luq" => whole("maddlo", 3, false, true),
        "pmadd52huq" => whole("maddhi", 3, false, true),
        "pmultishiftqb" => Lanes {
            f: "multishift64".into(),
            sources: vec![64, 64],
            dst: 64,
            ..whole("", 2, false, false)
        },
        "dpbf16ps" => whole("dotbf", 3, false, true),
        "cvtneps2bf16" => Lanes {
            f: "f32tobf16".into(),
            sources: vec![32],
            dst: 16,
            ..whole("", 1, false, false)
        },
        _ => return conversion(name).or_else(|| float(name)),
    };
    Some(int)
}

fn float(name: &str) -> Option<Lanes> {
    let (op, kind) = name.split_at(name.len().checked_sub(2)?);
    let bits = match kind.as_bytes() {
        [b'p' | b's', b's'] => 32,
        [b'p' | b's', b'd'] => 64,
        [b'p' | b's', b'h'] => 16,
        _ => return None,
    };
    let scalar = kind.starts_with('s');
    let half = bits == 16;
    let (f, count, imm, tied) = match op {
        "add" | "sub" | "mul" | "div" | "min" | "max" if half => (op, 2, false, false),
        "sqrt" | "rcp" | "rsqrt" if half => (op, 1, false, false),
        "scalef" => (op, 2, false, false),
        "getexp" => (op, 1, false, false),
        "getmant" | "rndscale" | "reduce" => (op, 1, true, false),
        "range" if !half => (op, 2, true, false),
        "fixupimm" if !half => (op, 3, true, true),
        "rcp14" | "rsqrt14" | "rcp28" | "rsqrt28" if !half => (op, 1, false, false),
        "exp2" if !half && !scalar => (op, 1, false, false),
        "fmulc" | "fcmulc" if half => (op, 2, false, false),
        "fmaddc" | "fcmaddc" if half => (op, 3, false, true),
        _ => return None,
    };
    let bits = if op.ends_with('c') && half { 32 } else { bits };
    Some(Lanes {
        f: if f.ends_with("14") || f.ends_with("28") || f == "exp2" {
            format!("{f}_{bits}")
        } else {
            format!("{f}{bits}")
        },
        sources: vec![bits; count],
        dst: bits,
        float: true,
        imm,
        tied,
        scalar,
    })
}

/// `fmadd213ph` and its kind: the order, the signs of `Fma` for even and odd lanes, and if scalar.
pub(crate) fn fused_half(name: &str) -> Option<(String, [u32; 2], bool)> {
    let single = name.strip_suffix('h')?.to_string() + "s";
    let (order, neg, _, packed) = fused(&single)?;
    Some((order.to_string(), neg, !packed))
}

/// A compare into a mask: the predicate if the name has it, the bits, if packed, if of halves.
pub(crate) fn float_compare(name: &str) -> Option<(Option<usize>, u8, bool)> {
    match name.strip_suffix('h') {
        Some(stem) => compare(&format!("{stem}s")).map(|(p, _, packed)| (p, 16, packed)),
        None => compare(name),
    }
}

/// `pcmpltud`: the predicate if the name has it, the bits and if signed.
pub(crate) fn int_compare(name: &str) -> Option<(Option<u32>, u8, bool)> {
    let rest = name.strip_prefix("pcmp")?;
    let bits = suffix(rest);
    let stem = &rest[..rest.len().checked_sub(1)?];
    let (stem, signed) = match stem.strip_suffix('u') {
        Some(stem) => (stem, false),
        None => (stem, true),
    };
    let predicate = match stem {
        "" => None,
        "eq" => Some(0),
        "lt" => Some(1),
        "le" => Some(2),
        "false" => Some(3),
        "neq" => Some(4),
        "nlt" | "ge" => Some(5),
        "nle" | "gt" => Some(6),
        "true" => Some(7),
        _ => return None,
    };
    matches!(bits, 8..=64).then_some((predicate, bits, signed))
}

/// `pmovusqb`: from and to in bits, and 0 to cut, 1 to saturate signed, 2 unsigned.
pub(crate) fn narrow(name: &str) -> Option<(u8, u8, u32)> {
    let rest = name.strip_prefix("pmov")?;
    let (kinds, mode) = match rest.len() {
        2 => (rest, 0),
        3 => (rest.strip_prefix('s')?, 1),
        4 => (rest.strip_prefix("us")?, 2),
        _ => return None,
    };
    let bits = |c: &str| match c {
        "b" => 8,
        "w" => 16,
        "d" => 32,
        "q" => 64,
        _ => 0,
    };
    let (from, to) = (bits(&kinds[..1]), bits(&kinds[1..]));
    (to > 0 && from > to).then_some((from, to, mode))
}

/// `v4fmaddps` and its kind run four times, on four registers and four elements of memory. Gives
/// what they run, and if it is scalar.
pub(crate) fn four(name: &str) -> Option<(Four, bool)> {
    Some(match name {
        "4fmaddps" => (Four::Fused(0), false),
        "4fnmaddps" => (Four::Fused(1), false),
        "4fmaddss" => (Four::Fused(0), true),
        "4fnmaddss" => (Four::Fused(1), true),
        "p4dpwssd" => (Four::Dot(false), false),
        "p4dpwssds" => (Four::Dot(true), false),
        _ => return None,
    })
}

#[derive(Clone, Copy)]
pub(crate) enum Four {
    /// `Fma`'s signs.
    Fused(u32),
    /// Whether it saturates.
    Dot(bool),
}

/// The gathers and scatters that only fetch: `gatherpf0dps`.
pub(crate) fn prefetches(name: &str) -> bool {
    let rest = name
        .strip_prefix("gatherpf")
        .or(name.strip_prefix("scatterpf"));
    let kind = rest.and_then(|r| r.strip_prefix('0').or(r.strip_prefix('1')));
    matches!(kind, Some("dps" | "dpd" | "qps" | "qpd"))
}

const OTHERS: &[&str] = &[
    "movrsb",
    "movrsw",
    "movrsd",
    "movrsq",
    "pandd",
    "pandq",
    "pandnd",
    "pandnq",
    "pord",
    "porq",
    "pxord",
    "pxorq",
    "movdqa32",
    "movdqa64",
    "movdqu8",
    "movdqu16",
    "movdqu32",
    "movdqu64",
    "pternlogd",
    "pternlogq",
    "psraq",
    "pconflictd",
    "pconflictq",
    "pblendmb",
    "pblendmw",
    "pblendmd",
    "pblendmq",
    "blendmps",
    "blendmpd",
    "permb",
    "permw",
    "permi2b",
    "permi2w",
    "permi2d",
    "permi2q",
    "permi2ps",
    "permi2pd",
    "permt2b",
    "permt2w",
    "permt2d",
    "permt2q",
    "permt2ps",
    "permt2pd",
    "alignd",
    "alignq",
    "shuff32x4",
    "shuff64x2",
    "shufi32x4",
    "shufi64x2",
    "extractf32x4",
    "extractf64x2",
    "extractf32x8",
    "extractf64x4",
    "extracti32x4",
    "extracti64x2",
    "extracti32x8",
    "extracti64x4",
    "insertf32x4",
    "insertf64x2",
    "insertf32x8",
    "insertf64x4",
    "inserti32x4",
    "inserti64x2",
    "inserti32x8",
    "inserti64x4",
    "broadcastf32x2",
    "broadcastf32x4",
    "broadcastf64x2",
    "broadcastf32x8",
    "broadcastf64x4",
    "broadcasti32x2",
    "broadcasti32x4",
    "broadcasti64x2",
    "broadcasti32x8",
    "broadcasti64x4",
    "pcompressb",
    "pcompressw",
    "pcompressd",
    "pcompressq",
    "compressps",
    "compresspd",
    "pexpandb",
    "pexpandw",
    "pexpandd",
    "pexpandq",
    "expandps",
    "expandpd",
    "pbroadcastmb2q",
    "pbroadcastmw2d",
    "pshufbitqmb",
    "p2intersectd",
    "p2intersectq",
    "dbpsadbw",
    "cvtne2ps2bf16",
    "ptestmb",
    "ptestmw",
    "ptestmd",
    "ptestmq",
    "ptestnmb",
    "ptestnmw",
    "ptestnmd",
    "ptestnmq",
    "pmovb2m",
    "pmovw2m",
    "pmovd2m",
    "pmovq2m",
    "pmovm2b",
    "pmovm2w",
    "pmovm2d",
    "pmovm2q",
    "movw",
    "movsh",
    "ucomish",
    "comish",
    "scatterdps",
    "scatterdpd",
    "scatterqps",
    "scatterqpd",
    "pscatterdd",
    "pscatterdq",
    "pscatterqd",
    "pscatterqq",
    "cvtsd2usi",
    "cvttsd2usi",
    "cvtss2usi",
    "cvttss2usi",
    "cvtusi2sd",
    "cvtusi2ss",
    "cvtsi2sh",
    "cvtusi2sh",
    "cvtsh2si",
    "cvtsh2usi",
    "cvttsh2si",
    "cvttsh2usi",
    "cvtss2sh",
    "cvtsd2sh",
    "cvtsh2ss",
    "cvtsh2sd",
];

const MASK_OPS: &[&str] = &[
    "kmov", "kand", "kandn", "kor", "kxor", "kxnor", "knot", "kortest", "ktest", "kshiftl",
    "kshiftr", "kadd",
];

/// A mask instruction's operation and size in bits.
pub(crate) fn mask_op(name: &str) -> Option<(&str, u8)> {
    match name {
        "kunpckbw" => return Some(("kunpck", 16)),
        "kunpckwd" => return Some(("kunpck", 32)),
        "kunpckdq" => return Some(("kunpck", 64)),
        _ => {}
    }
    let (op, _) = name.split_at_checked(name.len().checked_sub(1)?)?;
    MASK_OPS.contains(&op).then(|| (op, suffix(name)))
}

/// Whether a mask instruction sets ZF and CF, and nothing else.
pub(crate) fn sets_flags(mnemonic: &str) -> bool {
    matches!(mask_op(mnemonic), Some(("kortest" | "ktest", _)))
}

/// The name without its `v`, and a size that AT&T's `x`, `y` or `z` at its end gives.
pub(crate) fn base(mnemonic: &str) -> Option<(&str, Option<u8>)> {
    let name = mnemonic.strip_prefix('v')?;
    if known(name) {
        return Some((name, None));
    }
    let size = match name.chars().last()? {
        'x' => 16,
        'y' => 32,
        'z' => 64,
        _ => return None,
    };
    let short = &name[..name.len() - 1];
    let sized = short.starts_with("cvt") || short.starts_with("fpclass");
    (sized && known(short)).then_some((short, Some(size)))
}

fn known(name: &str) -> bool {
    OTHERS.contains(&name)
        || lanes(name).is_some()
        || narrow(name).is_some()
        || four(name).is_some()
        || prefetches(name)
        || fused_half(name).is_some()
        || (int_compare(name).is_some() && entry(name).is_none())
        || (name.ends_with('h') && float_compare(name).is_some())
        || matches!(
            name,
            "fpclassps" | "fpclasspd" | "fpclassph" | "fpclassss" | "fpclasssd" | "fpclasssh"
        )
}

/// Whether `name` is an instruction AVX-512 added.
pub(crate) fn handles(mnemonic: &str) -> bool {
    mask_op(mnemonic).is_some() || base(mnemonic).is_some()
}

/// Instructions whose lanes read the lanes of memory in the same place, so a lane that is off
/// can't fault.
pub(crate) fn lanewise(name: &str) -> bool {
    use Shape::*;
    if lanes(name).is_some()
        || MOVES.contains(&name)
        || name.starts_with("movdq")
        || name.starts_with("pdp")
        || fused(name).is_some()
        || fused_half(name).is_some()
        || name.starts_with("cvt")
    {
        return !matches!(name, "cvtne2ps2bf16" | "pmultishiftqb");
    }
    if name.starts_with("punpck") || name.starts_with("pack") || name.starts_with("perm") {
        return false;
    }
    if let Some(e) = entry(name) {
        return matches!(e.shape, Unary | Binary | Extend(_))
            && !matches!(name, "pshufb" | "pmaddwd" | "pmaddubsw");
    }
    crate::sse::names::arithmetic(name).is_some()
        || name.starts_with("pand")
        || name.starts_with("por")
        || name.starts_with("pxor")
        || name.starts_with("pternlog")
        || name.starts_with("and")
        || name.starts_with("or")
        || name.starts_with("xor")
        || name.contains("blendm")
}
