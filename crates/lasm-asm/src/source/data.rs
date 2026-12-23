//! Directives that others can stand in for.

use super::Dialect;
use super::decimal::decimal;
use super::scan::{Tok, pieces};

/// Directives about listings, versions and visibility.
const IGNORED: &[&str] = &[
    ".title",
    ".sbttl",
    ".list",
    ".nolist",
    ".psize",
    ".eject",
    ".llen",
    ".symver",
    ".version",
    ".gnu_attribute",
    ".desc",
    ".line",
    ".ln",
    ".linkonce",
    ".internal",
    ".nops",
];

pub(super) fn is_ignored(word: &str) -> bool {
    IGNORED.contains(&word)
}

/// The arguments between commas, which strings may contain.
fn arguments<'a>(text: &'a str, dialect: &Dialect) -> Vec<&'a str> {
    let mut found = Vec::new();
    let mut from = 0;
    let mut depth = 0;
    for piece in pieces(text, dialect) {
        match piece.tok {
            Tok::Mark("(") => depth += 1,
            Tok::Mark(")") => depth -= 1,
            Tok::Mark(",") if depth == 0 => {
                found.push(text[from..piece.from].trim());
                from = piece.to;
            }
            _ => {}
        }
    }
    found.push(text[from..].trim());
    found
}

/// The size of the values a directive such as `.dc.w` is about.
fn unit(kind: &str) -> Option<(&'static str, u32)> {
    Some(match kind {
        ".b" => (".byte", 1),
        "" | ".w" => (".short", 2),
        ".l" | ".a" => (".long", 4),
        ".s" => (".float", 4),
        ".d" => (".double", 8),
        _ => return None,
    })
}

/// How many bytes of data a directive makes.
pub(super) fn size(word: &str, text: &str, dialect: &Dialect) -> Option<i64> {
    let width = match word {
        ".byte" => 1,
        ".hword" | ".half" | ".short" | ".2byte" | ".value" => 2,
        ".word" => dialect.word,
        ".long" | ".int" | ".4byte" | ".float" | ".single" => 4,
        ".quad" | ".dword" | ".xword" | ".8byte" | ".double" => 8,
        ".octa" => 16,
        ".tfloat" | ".ldouble" | ".extend" => 10,
        ".float16" | ".hfloat" | ".bfloat16" => 2,
        _ => return None,
    };
    Some(width * arguments(text, dialect).len() as i64)
}

fn digits(word: &str) -> Option<u128> {
    let lower = word.to_ascii_lowercase();
    match lower.strip_prefix("0x") {
        Some(hex) => u128::from_str_radix(hex, 16).ok(),
        None if lower.len() > 1 && lower.starts_with('0') => None,
        None => lower.parse().ok(),
    }
}

/// A 16-byte value as two of 8 bytes.
fn halves(text: &str) -> String {
    let (negative, plain) = match text.strip_prefix('-') {
        Some(rest) => (true, rest.trim()),
        None => (false, text),
    };
    match digits(plain) {
        Some(n) => {
            let n = if negative { n.wrapping_neg() } else { n };
            format!("{}, {}", n as u64 as i64, (n >> 64) as u64 as i64)
        }
        None => format!("{text}, 0"),
    }
}

/// `text` as a floating-point number, unless it is a plain one.
fn float(text: &str) -> Option<f64> {
    let lower = text.to_ascii_lowercase();
    let (sign, rest) = match lower.strip_prefix('-') {
        Some(rest) => (-1.0, rest),
        None => (1.0, lower.strip_prefix('+').unwrap_or(&lower)),
    };
    let value = match rest {
        "inf" | "infinity" => f64::INFINITY,
        // GNU as sets every bit of the payload.
        "nan" => f64::from_bits(!0 >> 1),
        _ => {
            if let Some(hex) = rest.strip_prefix("0x") {
                hexadecimal(hex)?
            } else {
                let rest = rest.strip_prefix('0')?;
                let rest = rest.strip_prefix(|c: char| c.is_ascii_alphabetic())?;
                let digits = rest.starts_with(|c: char| c.is_ascii_digit() || "+-.".contains(c));
                digits.then(|| rest.parse().ok())??
            }
        }
    };
    Some(value * sign)
}

/// The sign, biased exponent and fraction of a number in a format that Rust lacks.
fn rounded(text: &str, precision: u32, width: u32) -> Option<(u64, u32, u64)> {
    let lower = text.to_ascii_lowercase();
    let prefix = |text: &str| {
        let rest = text.strip_prefix('0')?;
        (rest.strip_prefix(|c: char| c.is_ascii_alphabetic() && c != 'e' && c != 'x'))
            .map(str::to_string)
    };
    let lower = prefix(&lower).unwrap_or(lower);
    let (sign, plain) = match lower.strip_prefix('-') {
        Some(rest) => (1, rest),
        None => (0, lower.strip_prefix('+').unwrap_or(&lower)),
    };
    let (exponent, fraction) = match plain {
        "inf" | "infinity" => ((1 << width) - 1, 1 << (precision - 1)),
        "nan" => ((1 << width) - 1, !0 >> (64 - precision)),
        _ => decimal(plain, precision, width)?,
    };
    Some((sign, exponent, fraction))
}

fn hexadecimal(text: &str) -> Option<f64> {
    let (digits, power) = text.split_once('p')?;
    let (whole, part) = digits.split_once('.').unwrap_or((digits, ""));
    let mantissa = u64::from_str_radix(&format!("{whole}{part}"), 16).ok()?;
    let power = power.parse::<i32>().ok()? - 4 * part.len() as i32;
    // Two steps, as 2^power alone may be too small for a double.
    let half = power / 2;
    Some(mantissa as f64 * 2f64.powi(half) * 2f64.powi(power - half))
}

/// Another way to write a directive that parsers know.
pub(super) fn rewrite(word: &str, text: &str, dialect: &Dialect) -> Option<String> {
    let first = |name: &str| format!(" {name} {}", text.trim());
    match word {
        ".eqv" => return Some(first(".equ")),
        ".octa" => {
            let values = arguments(text, dialect).into_iter().map(halves);
            return Some(format!(" .quad {}", values.collect::<Vec<_>>().join(", ")));
        }
        ".double" | ".float" | ".single" => {
            let values = arguments(text, dialect);
            values.iter().find_map(|v| float(v))?;
            let bits = |text: &&str| {
                let value = float(text).or_else(|| text.parse().ok())?;
                Some(match word {
                    ".double" => (value.to_bits() as i64).to_string(),
                    _ => (value as f32).to_bits().to_string(),
                })
            };
            let bits: Option<Vec<String>> = values.iter().map(bits).collect();
            let name = if word == ".double" { ".quad" } else { ".long" };
            return Some(format!(" {name} {}", bits?.join(", ")));
        }
        ".hfloat" => return Some(first(".float16")),
        ".bfloat16" => {
            let values = arguments(text, dialect).into_iter().map(|value| {
                let (sign, exponent, fraction) = rounded(value, 8, 8)?;
                Some((sign << 15 | u64::from(exponent) << 7 | fraction & 0x7F).to_string())
            });
            return Some(format!(
                " .short {}",
                values.collect::<Option<Vec<_>>>()?.join(", ")
            ));
        }
        ".tfloat" | ".ldouble" | ".extend" => {
            let mut bytes = Vec::new();
            for value in arguments(text, dialect) {
                let (sign, exponent, fraction) = rounded(value, 64, 15)?;
                let top = sign as u16 * 0x8000 + exponent as u16;
                let all = fraction.to_le_bytes().into_iter().chain(top.to_le_bytes());
                bytes.extend(all.map(|byte| byte.to_string()));
            }
            return Some(format!(" .byte {}", bytes.join(", ")));
        }
        _ => {}
    }
    if let Some((name, _)) = word.strip_prefix(".dcb").and_then(unit) {
        let values = arguments(text, dialect);
        let (_, size) = unit(word.strip_prefix(".dcb")?)?;
        let value = values.get(1).copied().unwrap_or("0");
        if matches!(name, ".float" | ".double") {
            return None;
        }
        return Some(format!(" .fill {}, {size}, {value}", values[0]));
    }
    if let Some((name, _)) = word.strip_prefix(".dc").and_then(unit) {
        return Some(first(name));
    }
    if let Some((_, size)) = word.strip_prefix(".ds").and_then(unit) {
        return Some(format!(" .space ({}) * {size}", text.trim()));
    }
    None
}

/// `"a" "b"` as one string.
pub(super) fn join_strings(text: &str, dialect: &Dialect) -> Option<String> {
    let pieces = pieces(text, dialect);
    let mut out = String::new();
    let mut copied = 0;
    for pair in pieces.windows(2) {
        if pair[0].tok == Tok::Str && pair[1].tok == Tok::Str {
            out.push_str(&text[copied..pair[0].to - 1]);
            copied = pair[1].from + 1;
        }
    }
    (copied > 0).then(|| out + &text[copied..])
}
