//! Splits a line into pieces without knowing any instruction.

use super::Dialect;

#[derive(Debug, Clone, PartialEq)]
pub(super) enum Tok {
    /// A name, or a number that is none here: `1f`, `1.5`, `0x1p3`.
    Word,
    Int(i64),
    Str,
    /// An operator, a bracket or any other character.
    Mark(&'static str),
    Other,
}

#[derive(Debug, Clone, PartialEq)]
pub(super) struct Piece {
    pub(super) tok: Tok,
    /// Its bytes in the line.
    pub(super) from: usize,
    pub(super) to: usize,
}

const MARKS: &[&str] = &[
    "<<", ">>", "<>", "<=", ">=", "==", "!=", "&&", "||", "+", "-", "*", "/", "%", "&", "|", "^",
    "~", "!", "(", ")", "[", "]", "{", "}", "<", ">", ",", ":", "=", ";",
];

pub(super) fn is_word_start(c: char) -> bool {
    c.is_ascii_alphabetic() || matches!(c, '_' | '.')
}

pub(super) fn is_word(c: char, dialect: &Dialect) -> bool {
    c.is_ascii_alphanumeric() || matches!(c, '_' | '.' | '@') || c == '$' && dialect.dollar_names
}

/// Where the string or character that starts at `at` ends.
pub(super) fn quoted(text: &str, at: usize) -> usize {
    let bytes = text.as_bytes();
    let escaped = |i: usize| i + if bytes[i] == b'\\' { 2 } else { 1 };
    let mut i = at + 1;
    if bytes[at] == b'\'' {
        if i < bytes.len() {
            i = escaped(i).min(bytes.len());
            while !text.is_char_boundary(i) {
                i += 1;
            }
        }
        return i + usize::from(bytes.get(i) == Some(&b'\''));
    }
    while i < bytes.len() && bytes[i] != bytes[at] {
        i = escaped(i);
    }
    (i + 1).min(bytes.len())
}

/// The number a character such as `'a'` is.
pub(super) fn character(text: &str) -> i64 {
    let inner = text[1..].strip_suffix('\'').unwrap_or(&text[1..]);
    let inner = if inner.is_empty() { "'" } else { inner };
    match inner.strip_prefix('\\') {
        Some("n") => 10,
        Some("t") => 9,
        Some("r") => 13,
        Some("b") => 8,
        Some("f") => 12,
        Some(octal) if octal.starts_with(|c: char| c.is_digit(8)) => {
            i64::from_str_radix(octal, 8).unwrap_or(0)
        }
        Some(c) => c.chars().next().map_or(92, |c| c as i64),
        None => inner.chars().next().map_or(0, |c| c as i64),
    }
}

fn integer(word: &str) -> Option<i64> {
    let lower = word.to_ascii_lowercase();
    let (digits, radix) = match lower.as_bytes() {
        [b'0', b'x', ..] => (&lower[2..], 16),
        [b'0', b'b', _, ..] => (&lower[2..], 2),
        [b'0', _, ..] => (&lower[1..], 8),
        _ => (&lower[..], 10),
    };
    u64::from_str_radix(digits, radix).ok().map(|n| n as i64)
}

pub(super) fn pieces(text: &str, dialect: &Dialect) -> Vec<Piece> {
    let mut found = Vec::new();
    let mut at = 0;
    while let Some(c) = text[at..].chars().next() {
        let from = at;
        let tok = if c.is_whitespace() {
            at += c.len_utf8();
            continue;
        } else if c == '"' || c == '\'' {
            at = quoted(text, at);
            match c {
                '"' => Tok::Str,
                _ => Tok::Int(character(&text[from..at])),
            }
        } else if is_word_start(c) || c.is_ascii_digit() || c == '$' && dialect.dollar_names {
            let rest = &text[at..];
            let mut end = (rest.find(|c| !is_word(c, dialect))).unwrap_or(rest.len());
            // The exponent of `1.5e-3`.
            let number = c.is_ascii_digit() && !rest.starts_with("0x");
            if number && rest[..end].ends_with(['e', 'E']) && rest[end..].starts_with(['+', '-']) {
                let digits = &rest[end + 1..];
                let more = digits.find(|c: char| !c.is_ascii_digit());
                end += 1 + more.unwrap_or(digits.len());
            }
            at += end;
            match integer(&text[from..at]) {
                Some(n) if c.is_ascii_digit() => Tok::Int(n),
                _ => Tok::Word,
            }
        } else if let Some(mark) = MARKS.iter().find(|m| text[at..].starts_with(**m)) {
            at += mark.len();
            Tok::Mark(mark)
        } else {
            at += c.len_utf8();
            Tok::Other
        };
        found.push(Piece { tok, from, to: at });
    }
    found
}

/// The lines without their comments, and whether one was a `/* */`.
pub(super) fn without_comments(src: &str, dialect: &Dialect) -> (Vec<String>, bool) {
    let mut open = false;
    let mut any = false;
    let bare = |text: &str| {
        let mut code = String::with_capacity(text.len());
        let mut at = 0;
        while let Some(c) = text[at..].chars().next() {
            let rest = &text[at..];
            if open {
                let end = rest.find("*/");
                open = end.is_none();
                let end = end.map_or(rest.len(), |e| e + 2);
                code.extend(rest[..end].chars().map(|_| ' '));
                at += end;
            } else if rest.starts_with("/*") {
                (open, any) = (true, true);
                code.push_str("  ");
                at += 2;
            } else if (dialect.comments.iter()).any(|start| rest.starts_with(start))
                && !code.ends_with('\\')
                || c == '#' && code.trim().is_empty()
            {
                break;
            } else if c == '"' || c == '\'' {
                let end = quoted(text, at);
                code.push_str(&text[at..end]);
                at = end;
            } else {
                code.push(c);
                at += c.len_utf8();
            }
        }
        code
    };
    (src.lines().map(bare).collect(), any)
}

/// The statements of a line, which `;` separates, each after as many spaces as were before it.
pub(super) fn statements(text: &str, dialect: &Dialect) -> Vec<String> {
    if !text.contains(';') {
        return vec![text.to_string()];
    }
    let mut found = Vec::new();
    let mut from = 0;
    let after = |from: usize, to: usize| {
        let before = text[..from].chars().count();
        format!("{}{}", " ".repeat(before), &text[from..to])
    };
    for piece in pieces(text, dialect) {
        if piece.tok == Tok::Mark(";") {
            found.push(after(from, piece.from));
            from = piece.to;
        }
    }
    found.push(after(from, text.len()));
    found
}

/// A statement's parts: its labels, then the word that says what it is, then the rest.
pub(super) struct Parts<'a> {
    pub(super) labels: &'a str,
    pub(super) names: Vec<&'a str>,
    pub(super) word: &'a str,
    pub(super) rest: &'a str,
}

pub(super) fn parts<'a>(text: &'a str, dialect: &Dialect) -> Parts<'a> {
    let mut at = 0;
    let mut names = Vec::new();
    let word_at = |at: usize| {
        let from = at + text[at..].len() - text[at..].trim_start().len();
        let end = text[from..].find(|c| !is_word(c, dialect));
        (from, end.map_or(text.len(), |e| from + e))
    };
    loop {
        let (from, to) = word_at(at);
        let after = text[to..].trim_start();
        if from < to && after.starts_with(':') && !after.starts_with("::") {
            names.push(&text[from..to]);
            at = text.len() - after.len() + 1;
            continue;
        }
        return Parts {
            labels: &text[..at],
            names,
            word: &text[from..to],
            rest: &text[to..],
        };
    }
}
