use std::collections::HashMap;
use std::sync::LazyLock;

use crate::a64::parser::{Gpr, Operand};
use crate::common::cond::Cond;

/// An A32 mnemonic split into its base, the `s` that sets flags, and its condition.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub(crate) struct Decoded {
    pub(crate) base: &'static str,
    pub(crate) s: bool,
    pub(crate) cond: Cond,
}

// Each base, and whether it takes an `s`.
const BASES: &[(&str, bool)] = &[
    ("and", true),
    ("eor", true),
    ("sub", true),
    ("rsb", true),
    ("add", true),
    ("adc", true),
    ("sbc", true),
    ("rsc", true),
    ("orr", true),
    ("orn", true),
    ("bic", true),
    ("mov", true),
    ("mvn", true),
    ("lsl", true),
    ("lsr", true),
    ("asr", true),
    ("ror", true),
    ("rrx", true),
    ("neg", true),
    ("tst", false),
    ("teq", false),
    ("cmp", false),
    ("cmn", false),
    ("mul", true),
    ("mla", true),
    ("mls", false),
    ("umull", true),
    ("smull", true),
    ("umlal", true),
    ("smlal", true),
    ("sdiv", false),
    ("udiv", false),
    ("movw", false),
    ("movt", false),
    ("b", false),
    ("bl", false),
    ("bx", false),
    ("blx", false),
    ("cbz", false),
    ("cbnz", false),
    ("tbb", false),
    ("tbh", false),
    ("ldr", false),
    ("ldrb", false),
    ("ldrh", false),
    ("ldrsb", false),
    ("ldrsh", false),
    ("ldrd", false),
    ("str", false),
    ("strb", false),
    ("strh", false),
    ("strd", false),
    ("ldm", false),
    ("ldmia", false),
    ("ldmfd", false),
    ("ldmib", false),
    ("ldmed", false),
    ("ldmda", false),
    ("ldmfa", false),
    ("ldmdb", false),
    ("ldmea", false),
    ("stm", false),
    ("stmia", false),
    ("stmea", false),
    ("stmib", false),
    ("stmfa", false),
    ("stmda", false),
    ("stmed", false),
    ("stmdb", false),
    ("stmfd", false),
    ("push", false),
    ("pop", false),
    ("vand", false),
    ("vorr", false),
    ("veor", false),
    ("vbic", false),
    ("vorn", false),
    ("vmvn", false),
    ("vldr", false),
    ("vstr", false),
    ("vpush", false),
    ("vpop", false),
    ("vldm", false),
    ("vldmia", false),
    ("vldmdb", false),
    ("vstm", false),
    ("vstmia", false),
    ("vstmdb", false),
    ("vmrs", false),
    ("vmsr", false),
    ("vmov", false),
    ("vcvt", false),
    ("vcvtr", false),
    ("vcvta", false),
    ("vcvtn", false),
    ("vcvtp", false),
    ("vcvtm", false),
    ("vcvtb", false),
    ("vcvtt", false),
    ("vmovx", false),
    ("vins", false),
    ("vseleq", false),
    ("vselge", false),
    ("vselgt", false),
    ("vselvs", false),
    ("vcmp", false),
    ("vcmpe", false),
    ("vadd", false),
    ("vsub", false),
    ("vmul", false),
    ("vdiv", false),
    ("vnmul", false),
    ("vabs", false),
    ("vneg", false),
    ("vsqrt", false),
    ("vmla", false),
    ("vmls", false),
    ("vnmla", false),
    ("vnmls", false),
    ("vfma", false),
    ("vfms", false),
    ("vfnma", false),
    ("vfnms", false),
    ("vmaxnm", false),
    ("vminnm", false),
    ("vrinta", false),
    ("vrintn", false),
    ("vrintp", false),
    ("vrintm", false),
    ("vrintz", false),
    ("vrintx", false),
    ("vrintr", false),
    ("mrs", false),
    ("msr", false),
    ("adr", false),
    ("clz", false),
    ("rev", false),
    ("rev16", false),
    ("revsh", false),
    ("rbit", false),
    ("ubfx", false),
    ("sbfx", false),
    ("bfi", false),
    ("bfc", false),
    ("uxtb", false),
    ("uxth", false),
    ("sxtb", false),
    ("sxth", false),
    ("uxtab", false),
    ("uxtah", false),
    ("sxtab", false),
    ("sxtah", false),
    ("smmul", false),
    ("smmulr", false),
    ("smmla", false),
    ("smmlar", false),
    ("smmls", false),
    ("smmlsr", false),
    ("umaal", false),
    ("smulbb", false),
    ("smulbt", false),
    ("smultb", false),
    ("smultt", false),
    ("smlabb", false),
    ("smlabt", false),
    ("smlatb", false),
    ("smlatt", false),
    ("smlalbb", false),
    ("smlalbt", false),
    ("smlaltb", false),
    ("smlaltt", false),
    ("smulwb", false),
    ("smulwt", false),
    ("smlawb", false),
    ("smlawt", false),
    ("ssat", false),
    ("usat", false),
    ("ldrex", false),
    ("ldrexb", false),
    ("ldrexh", false),
    ("ldrexd", false),
    ("strex", false),
    ("strexb", false),
    ("strexh", false),
    ("strexd", false),
    ("lda", false),
    ("ldab", false),
    ("ldah", false),
    ("ldaex", false),
    ("ldaexb", false),
    ("ldaexh", false),
    ("ldaexd", false),
    ("stl", false),
    ("stlb", false),
    ("stlh", false),
    ("stlex", false),
    ("stlexb", false),
    ("stlexh", false),
    ("stlexd", false),
    ("ldrt", false),
    ("ldrbt", false),
    ("ldrht", false),
    ("ldrsbt", false),
    ("ldrsht", false),
    ("strt", false),
    ("strbt", false),
    ("strht", false),
    ("mcr", false),
    ("mrc", false),
    ("svc", false),
    ("swi", false),
    ("nop", false),
    ("udf", false),
    ("bkpt", false),
];

/// Splits `mnemonic`; the longest base that leaves a valid `s` and condition wins, so `bls` is
/// `b` + `ls` and `bleq` is `bl` + `eq`.
pub(crate) fn decode(mnemonic: &str) -> Option<Decoded> {
    // A type such as `.f32` follows the condition, as in `vaddeq.f32`.
    let mnemonic = match mnemonic.split_once('.') {
        Some((head, _)) if mnemonic.starts_with('v') || is_crypto(head) => head,
        _ => mnemonic,
    };
    let name = mnemonic
        .strip_suffix(".w")
        .or_else(|| mnemonic.strip_suffix(".n"))
        .unwrap_or(mnemonic);
    // Thumb's 12-bit immediate forms do what `add` and `sub` do.
    for (wide, base) in [("addw", "add"), ("subw", "sub")] {
        if let Some(cond) = name.strip_prefix(wide).and_then(|r| suffix(r, false)) {
            return Some(Decoded {
                base,
                s: false,
                cond: cond.1,
            });
        }
    }
    (1..=name.len()).rev().find_map(|end| {
        let (base, takes_s) = known().get_key_value(name.get(..end)?)?;
        let (s, cond) = suffix(&name[end..], *takes_s)?;
        Some(Decoded { base, s, cond })
    })
}

/// Every base, and whether it takes an `s`.
fn known() -> &'static HashMap<&'static str, bool> {
    static KNOWN: LazyLock<HashMap<&str, bool>> = LazyLock::new(|| {
        let others = [
            super::neon::BASES,
            super::extension::BASES,
            super::dsp::BASES,
        ];
        let others = others.into_iter().flatten().map(|&base| (base, false));
        // The rows of `BASES` come last, to win.
        others.chain(BASES.iter().copied()).collect()
    });
    &KNOWN
}

/// The plain load or store that does what an ordered or unprivileged one does here.
pub(crate) fn plain(base: &'static str) -> &'static str {
    match base {
        "lda" | "ldrt" => "ldr",
        "ldab" | "ldrbt" => "ldrb",
        "ldah" | "ldrht" => "ldrh",
        "ldrsbt" => "ldrsb",
        "ldrsht" => "ldrsh",
        "stl" | "strt" => "str",
        "stlb" | "strbt" => "strb",
        "stlh" | "strht" => "strh",
        "ldaex" => "ldrex",
        "ldaexb" => "ldrexb",
        "ldaexh" => "ldrexh",
        "ldaexd" => "ldrexd",
        "stlex" => "strex",
        "stlexb" => "strexb",
        "stlexh" => "strexh",
        "stlexd" => "strexd",
        other => other,
    }
}

/// Whether `mcr` is one of the barriers from before Armv7.
pub(crate) fn is_barrier(ops: &[Operand]) -> bool {
    let named = |i: usize, name: &str| matches!(ops.get(i), Some(Operand::Sym(s, 0)) if s.eq_ignore_ascii_case(name));
    let kind = matches!(ops.get(5), Some(Operand::Imm(4))) && (named(4, "c10") || named(4, "c5"))
        || matches!(ops.get(5), Some(Operand::Imm(5))) && named(4, "c10");
    named(0, "p15") && matches!(ops.get(1), Some(Operand::Imm(0))) && named(3, "c7") && kind
}

/// The register that `mrc` reads the thread pointer into, which is 0: there is one thread.
pub(crate) fn thread_pointer(ops: &[Operand]) -> Option<Gpr> {
    let named = |i: usize, name: &str| matches!(ops.get(i), Some(Operand::Sym(s, 0)) if s.eq_ignore_ascii_case(name));
    match (ops.get(1), ops.get(2), ops.get(5)) {
        (Some(Operand::Imm(0)), Some(Operand::Reg(r)), Some(Operand::Imm(3)))
            if named(0, "p15") && named(3, "c13") && named(4, "c0") =>
        {
            Some(*r)
        }
        _ => None,
    }
}

pub(crate) fn is_crypto(head: &str) -> bool {
    head.starts_with("aes") || head.starts_with("sha1") || head.starts_with("sha2")
}

// `s`, a condition, both in either order, or nothing.
fn suffix(rest: &str, takes_s: bool) -> Option<(bool, Cond)> {
    if rest.is_empty() {
        return Some((false, Cond::Al));
    }
    if takes_s && rest == "s" {
        return Some((true, Cond::Al));
    }
    if let Some(c) = Cond::parse(rest) {
        return Some((false, c));
    }
    if !takes_s {
        return None;
    }
    let cond = rest
        .strip_prefix('s')
        .or_else(|| rest.strip_suffix('s'))
        .and_then(Cond::parse)?;
    Some((true, cond))
}

/// Whether a conditional form of `base` can run as selects on its results, with no branch.
pub(crate) fn selects(base: &str) -> bool {
    !matches!(
        base,
        "b" | "bl" | "bx" | "blx" | "tbb" | "tbh" | "svc" | "swi" | "udf" | "bkpt" | "push" | "pop"
    ) && !base.starts_with("ld")
        && !base.starts_with("st")
        && !base.starts_with("vld")
        && !base.starts_with("vst")
        && !matches!(base, "vpush" | "vpop")
}

#[cfg(test)]
mod tests {
    use super::*;

    fn split(m: &str) -> (&'static str, bool, Cond) {
        let d = decode(m).unwrap();
        (d.base, d.s, d.cond)
    }

    #[test]
    fn suffixes() {
        assert_eq!(split("bls"), ("b", false, Cond::Ls));
        assert_eq!(split("blt"), ("b", false, Cond::Lt));
        assert_eq!(split("bleq"), ("bl", false, Cond::Eq));
        assert_eq!(split("bl"), ("bl", false, Cond::Al));
        assert_eq!(split("teq"), ("teq", false, Cond::Al));
        assert_eq!(split("mls"), ("mls", false, Cond::Al));
        assert_eq!(split("muls"), ("mul", true, Cond::Al));
        assert_eq!(split("addseq"), ("add", true, Cond::Eq));
        assert_eq!(split("addeqs"), ("add", true, Cond::Eq));
        assert_eq!(split("ldrbeq"), ("ldrb", false, Cond::Eq));
        assert_eq!(split("ldrsh"), ("ldrsh", false, Cond::Al));
        assert_eq!(split("stmfd"), ("stmfd", false, Cond::Al));
        assert_eq!(split("ldmhs"), ("ldm", false, Cond::Hs));
        assert_eq!(split("movs.w"), ("mov", true, Cond::Al));
        assert_eq!(split("popne"), ("pop", false, Cond::Ne));
        assert_eq!(decode("frob"), None);
        assert_eq!(decode("ldrs"), None);
    }
}
