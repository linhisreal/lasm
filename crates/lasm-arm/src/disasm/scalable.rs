//! SVE and SME, from the table of forms.

use super::bits;
use crate::encode::scalable::{PATTERNS, decode as form};

/// Splits `text` at the first number after `start`.
fn number<'a>(text: &'a str, start: &str) -> Option<(&'a str, u32, &'a str)> {
    let at = text.find(start)?;
    let digits = &text[at + start.len()..];
    let end = digits.find(|c: char| !c.is_ascii_digit());
    let (n, rest) = digits.split_at(end.unwrap_or(digits.len()));
    Some((&text[..at], n.parse().ok()?, rest))
}

/// `{z30.s*4}` as `{z30.s, z31.s, z0.s, z1.s}`, and the same for `p`.
fn list(text: &str) -> Option<String> {
    let at = text[..text.find('*')?].rfind('{')?;
    let (open, end) = if text[at..].starts_with("{p") {
        ("{p", 16)
    } else {
        ("{z", 32)
    };
    let (_, first, rest) = number(&text[at..], open)?;
    let head = &text[..at];
    let (lane, count, rest) = number(rest, "*")?;
    let (step, rest) = match rest.strip_prefix('+') {
        Some(_) => number(rest, "+").map(|(_, step, rest)| (step, rest))?,
        None => (1, rest),
    };
    let one = |k| format!("{}{}{lane}", &open[1..], (first + k * step) % end);
    let all: Vec<String> = (0..count).map(one).collect();
    Some(format!("{head}{{{}{rest}", all.join(", ")))
}

fn pattern(name: &str, n: u32) -> String {
    if name.starts_with("prf") {
        let ways = ["l1keep", "l1strm", "l2keep", "l2strm", "l3keep", "l3strm"];
        return match ways.get(n as usize % 8) {
            Some(way) => format!("{}{way}", if n < 8 { "pld" } else { "pst" }),
            None => format!("#{n}"),
        };
    }
    match PATTERNS.iter().find(|p| p.0 == n) {
        Some((_, pattern)) => pattern.to_string(),
        None if (1..=8).contains(&n) => format!("vl{n}"),
        None => format!("#{n}"),
    }
}

/// Register 31, which the table leaves as a number.
fn last_register(name: &str, text: &str) -> String {
    let stack = matches!(name, "addvl" | "addpl" | "addsvl" | "addspl" | "mov");
    let (x, w) = if stack { ("sp", "wsp") } else { ("xzr", "wzr") };
    text.replace("[x31", "[sp")
        .replace("x31", x)
        .replace("w31", w)
}

pub(super) fn decode(code: u32) -> Option<String> {
    if code & 0xFFFF_F8FF == 0xD503_407F {
        let which = ["", "svcrsm", "svcrza", "svcrsmza"][bits(code, 9, 2) as usize];
        return Some(format!("msr {which}, #{}", bits(code, 8, 1)));
    }
    let mut text = form(code)?;
    let name = text.split(' ').next()?.to_string();
    if let Some((head, mask, rest)) = number(&text, "{za#") {
        let tiles = (0..8).filter(|n| mask >> n & 1 == 1);
        let tiles: Vec<String> = tiles.map(|n| format!("za{n}.d")).collect();
        text = format!("{head}{{{}{rest}", tiles.join(", "));
    }
    if let Some((head, n, rest)) = number(&text, "~#") {
        text = format!("{head}{}{rest}", pattern(&name, n));
    }
    while text.contains("*") {
        text = list(&text)?;
    }
    Some(last_register(&name, &text))
}
