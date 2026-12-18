//! What register, shift, extension and relocation names stand for.

use super::{Extend, Form, Gpr, PC, Reloc, SP, Shift, Vreg, ZR};

pub fn register(name: &str) -> Option<Gpr> {
    let lower = name.to_ascii_lowercase();
    let fixed = |n, wide| Some(Gpr { n, wide });
    match lower.as_str() {
        "sp" => return fixed(SP, true),
        "wsp" => return fixed(SP, false),
        "xzr" => return fixed(ZR, true),
        "wzr" => return fixed(ZR, false),
        "lr" => return fixed(30, true),
        "fp" => return fixed(29, true),
        "ip0" => return fixed(16, true),
        "ip1" => return fixed(17, true),
        _ => {}
    }
    let (wide, digits) = match lower.split_at_checked(1)? {
        ("x", rest) => (true, rest),
        ("w", rest) => (false, rest),
        _ => return None,
    };
    if digits.is_empty() || !digits.chars().all(|c| c.is_ascii_digit()) || digits.len() > 2 {
        return None;
    }
    let n: u8 = digits.parse().ok()?;
    (n <= 30).then_some(Gpr { n, wide })
}

/// An A32 core register; `sp` and `pc` get [`SP`] and [`PC`].
pub fn a32_register(name: &str) -> Option<Gpr> {
    let lower = name.to_ascii_lowercase();
    let n = match lower.as_str() {
        "sp" => SP,
        "lr" => 14,
        "pc" => PC,
        "ip" => 12,
        "fp" => 11,
        "sl" => 10,
        "sb" => 9,
        _ => {
            let digits = lower.strip_prefix('r')?;
            if digits.is_empty() || digits.len() > 2 || !digits.chars().all(|c| c.is_ascii_digit())
            {
                return None;
            }
            match digits.parse::<u8>().ok()? {
                13 => SP,
                15 => PC,
                n if n < 13 || n == 14 => n,
                _ => return None,
            }
        }
    };
    Some(Gpr { n, wide: false })
}

pub(super) fn lane_bytes(letter: &str) -> Option<u8> {
    Some(match letter {
        "b" => 1,
        "h" => 2,
        "s" => 4,
        "d" => 8,
        "q" => 16,
        _ => return None,
    })
}

/// `q0`, `v1.4s` or `v2.d` (an element whose index the parser reads next).
pub(super) fn vector_register(name: &str) -> Option<(u8, Option<Form>)> {
    let lower = name.to_ascii_lowercase();
    let (base, suffix) = match lower.split_once('.') {
        Some((base, suffix)) => (base, Some(suffix)),
        None => (lower.as_str(), None),
    };
    let (kind, digits) = base.split_at_checked(1)?;
    if digits.is_empty() || !digits.chars().all(|c| c.is_ascii_digit()) {
        return None;
    }
    let n: u8 = digits.parse().ok().filter(|&n| n < 32)?;
    match (kind, suffix) {
        ("v", None) => Some((n, Some(Form::Lanes(1, 16)))),
        ("v", Some(arrangement)) => {
            let count: String = arrangement
                .chars()
                .take_while(|c| c.is_ascii_digit())
                .collect();
            let bytes = lane_bytes(&arrangement[count.len()..])?;
            if count.is_empty() {
                return Some((n, None));
            }
            Some((n, Some(Form::Lanes(count.parse().ok()?, bytes))))
        }
        (scalar, None) => Some((n, Some(Form::Scalar(lane_bytes(scalar)?)))),
        _ => None,
    }
}

/// A32's `s0`-`s31`, `d0`-`d31` and `q0`-`q15`, as the parts of A64's `vN` they share.
pub(super) fn a32_vector(name: &str) -> Option<Vreg> {
    let lower = name.to_ascii_lowercase();
    let (kind, digits) = lower.split_at_checked(1)?;
    if digits.is_empty() || !digits.chars().all(|c| c.is_ascii_digit()) {
        return None;
    }
    let n: u8 = digits.parse().ok()?;
    a32_vector_numbered(lane_bytes(kind).filter(|b| *b >= 4)?, n)
}

pub(super) fn a32_vector_numbered(bytes: u8, n: u8) -> Option<Vreg> {
    let per = 16 / bytes;
    let form = match bytes {
        16 => Form::Lanes(2, 8),
        _ => Form::Element(bytes, n % per),
    };
    (n < if bytes == 16 { 16 } else { 32 }).then_some(Vreg { n: n / per, form })
}

pub(super) fn looks_like_a32_register(name: &str) -> bool {
    let mut chars = name.chars();
    matches!(chars.next(), Some('r' | 'R'))
        && !chars.as_str().is_empty()
        && chars.all(|c| c.is_ascii_digit())
}

// A register-shaped name out of range (x31, w40) is a typo, not an undefined symbol.
pub(super) fn looks_like_register(name: &str) -> bool {
    let mut chars = name.chars();
    matches!(chars.next(), Some('x' | 'w' | 'X' | 'W'))
        && !chars.as_str().is_empty()
        && chars.all(|c| c.is_ascii_digit())
}

pub(super) fn shift_named(name: &str) -> Option<Shift> {
    Some(match name.to_ascii_lowercase().as_str() {
        "lsl" | "asl" => Shift::Lsl,
        "lsr" => Shift::Lsr,
        "asr" => Shift::Asr,
        "ror" => Shift::Ror,
        _ => return None,
    })
}

pub(super) fn extend_named(name: &str) -> Option<Extend> {
    Some(match name.to_ascii_lowercase().as_str() {
        "uxtb" => Extend::Uxtb,
        "uxth" => Extend::Uxth,
        "uxtw" => Extend::Uxtw,
        "uxtx" => Extend::Uxtx,
        "sxtb" => Extend::Sxtb,
        "sxth" => Extend::Sxth,
        "sxtw" => Extend::Sxtw,
        "sxtx" => Extend::Sxtx,
        _ => return None,
    })
}

pub(super) fn reloc_named(name: &str) -> Option<Reloc> {
    Some(match name.to_ascii_lowercase().as_str() {
        // There is one thread, whose pointer starts at 0, so its variables are like any others and
        // `__tls_get_addr` returns its argument.
        "lo12" | "tprel_lo12" | "tprel_lo12_nc" | "dtprel_lo12" | "dtprel_lo12_nc"
        | "tlsgd_lo12" | "tlsldm_lo12_nc" | "tlsdesc_lo12" => Reloc::Lo12,
        "tprel_hi12" | "dtprel_hi12" => Reloc::Hi12,
        "got" | "gottprel" => Reloc::Got,
        "got_lo12" | "gottprel_lo12" => Reloc::GotLo12,
        "tlsgd" | "tlsldm" | "tlsdesc" => Reloc::Page,
        "lower16" => Reloc::Lower16,
        "upper16" => Reloc::Upper16,
        _ => return None,
    })
}
