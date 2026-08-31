use lasm_ir::Diagnostic;

#[derive(Debug, Clone, PartialEq)]
pub enum Tok {
    Ident(String),
    Int(i64),
    Float(f64),
    Str(Vec<u8>),
    Comma,
    Colon,
    LParen,
    RParen,
    LBracket,
    RBracket,
    Plus,
    Minus,
    Star,
    Dollar,
    Percent,
    At,
    LBrace,
    RBrace,
    End,
}

#[derive(Debug, Clone, PartialEq)]
pub struct Token {
    pub tok: Tok,
    pub line: u32,
    pub col: u32,
}

pub fn lex(src: &str) -> Result<Vec<Token>, Diagnostic> {
    let mut tokens = Vec::new();
    for (index, text) in src.lines().enumerate() {
        let line = index as u32 + 1;
        lex_line(text, line, &mut tokens)?;
        tokens.push(Token {
            tok: Tok::End,
            line,
            col: text.chars().count() as u32 + 1,
        });
    }
    Ok(tokens)
}

fn is_ident_start(c: char) -> bool {
    c.is_ascii_alphabetic() || matches!(c, '_' | '.')
}

fn is_ident_char(c: char) -> bool {
    c.is_ascii_alphanumeric() || matches!(c, '_' | '.')
}

fn lex_line(text: &str, line: u32, out: &mut Vec<Token>) -> Result<(), Diagnostic> {
    let chars: Vec<char> = text.chars().collect();
    let mut i = 0;
    while i < chars.len() {
        let c = chars[i];
        let col = i as u32 + 1;
        let push = |out: &mut Vec<Token>, tok| out.push(Token { tok, line, col });
        match c {
            ' ' | '\t' | '\r' => i += 1,
            '#' => break,
            '/' if chars.get(i + 1) == Some(&'*') => {
                let close = (i + 2..chars.len().saturating_sub(1))
                    .find(|&j| chars[j] == '*' && chars[j + 1] == '/')
                    .ok_or_else(|| Diagnostic::new(line, col, "unterminated `/*` comment"))?;
                i = close + 2;
            }
            ';' => {
                push(out, Tok::End);
                i += 1;
            }
            ',' | ':' | '(' | ')' | '[' | ']' | '+' | '-' | '*' | '$' | '%' | '@' | '{' | '}' => {
                let tok = match c {
                    ',' => Tok::Comma,
                    ':' => Tok::Colon,
                    '(' => Tok::LParen,
                    ')' => Tok::RParen,
                    '[' => Tok::LBracket,
                    '{' => Tok::LBrace,
                    '}' => Tok::RBrace,
                    ']' => Tok::RBracket,
                    '+' => Tok::Plus,
                    '-' => Tok::Minus,
                    '*' => Tok::Star,
                    '$' => Tok::Dollar,
                    '%' => Tok::Percent,
                    _ => Tok::At,
                };
                push(out, tok);
                i += 1;
            }
            '"' => {
                let (bytes, next) = lex_quoted(&chars, i + 1, '"', line)?;
                push(out, Tok::Str(bytes));
                i = next;
            }
            '\'' => {
                let (bytes, next) = lex_quoted(&chars, i + 1, '\'', line)?;
                let [byte] = bytes[..] else {
                    return Err(Diagnostic::new(
                        line,
                        col,
                        "character literal must be one byte",
                    ));
                };
                push(out, Tok::Int(byte as i64));
                i = next;
            }
            c if c.is_ascii_digit() && float_end(&chars, i).is_some() => {
                let end = float_end(&chars, i).unwrap_or(i);
                let word: String = chars[i..end].iter().collect();
                push(out, Tok::Float(word.parse().unwrap_or(f64::NAN)));
                i = end;
            }
            c if c.is_ascii_digit() => {
                let start = i;
                while i < chars.len() && chars[i].is_ascii_alphanumeric() {
                    i += 1;
                }
                let word: String = chars[start..i].iter().collect();
                if is_local_label_ref(&word) || is_broadcast(&word) {
                    push(out, Tok::Ident(word));
                    continue;
                }
                push(
                    out,
                    Tok::Int(parse_int(&word).ok_or_else(|| {
                        Diagnostic::new(line, col, format!("invalid number `{word}`"))
                    })?),
                );
            }
            c if is_ident_start(c) => {
                let start = i;
                while i < chars.len() && is_ident_char(chars[i]) {
                    i += 1;
                }
                push(out, Tok::Ident(chars[start..i].iter().collect()));
            }
            other => {
                return Err(Diagnostic::new(
                    line,
                    col,
                    format!("unexpected character `{other}`"),
                ));
            }
        }
    }
    Ok(())
}

fn float_end(chars: &[char], start: usize) -> Option<usize> {
    let digits = |mut i: usize| {
        while i < chars.len() && chars[i].is_ascii_digit() {
            i += 1;
        }
        i
    };
    let at = |i: usize| chars.get(i).copied().unwrap_or(' ');
    let mut i = digits(start);
    let mut float = false;
    if at(i) == '.' && at(i + 1).is_ascii_digit() {
        i = digits(i + 1);
        float = true;
    }
    if matches!(at(i), 'e' | 'E') {
        let sign = usize::from(matches!(at(i + 1), '+' | '-'));
        if at(i + 1 + sign).is_ascii_digit() {
            i = digits(i + 1 + sign);
            float = true;
        }
    }
    let ends = !at(i).is_ascii_alphanumeric() && at(i) != '.' && at(i) != '_';
    (float && ends).then_some(i)
}

// `0b`/`0f` are label references too, so this runs before the `0b` binary prefix.
fn is_local_label_ref(word: &str) -> bool {
    word.len() > 1
        && word.ends_with(['b', 'f'])
        && word[..word.len() - 1].chars().all(|c| c.is_ascii_digit())
}

// `{1to16}` after a memory operand.
fn is_broadcast(word: &str) -> bool {
    matches!(word, "1to2" | "1to4" | "1to8" | "1to16" | "1to32")
}

fn parse_int(word: &str) -> Option<i64> {
    let lower = word.to_ascii_lowercase();
    let unsigned = if let Some(hex) = lower.strip_prefix("0x") {
        u64::from_str_radix(hex, 16).ok()?
    } else if let Some(bin) = lower.strip_prefix("0b") {
        u64::from_str_radix(bin, 2).ok()?
    } else if lower.len() > 1 && lower.starts_with('0') {
        u64::from_str_radix(&lower[1..], 8).ok()?
    } else {
        lower.parse().ok()?
    };
    Some(unsigned as i64)
}

fn lex_quoted(
    chars: &[char],
    start: usize,
    quote: char,
    line: u32,
) -> Result<(Vec<u8>, usize), Diagnostic> {
    let mut bytes = Vec::new();
    let mut i = start;
    loop {
        let Some(&c) = chars.get(i) else {
            return Err(Diagnostic::new(line, start as u32, "unterminated string"));
        };
        i += 1;
        if c == quote {
            return Ok((bytes, i));
        }
        if c != '\\' {
            let mut buf = [0; 4];
            bytes.extend_from_slice(c.encode_utf8(&mut buf).as_bytes());
            continue;
        }
        let escaped = chars
            .get(i)
            .copied()
            .ok_or_else(|| Diagnostic::new(line, i as u32, "unterminated string"))?;
        i += 1;
        let byte = match escaped {
            'n' => b'\n',
            't' => b'\t',
            'r' => b'\r',
            'b' => 8,
            'f' => 12,
            'v' => 11,
            'a' => 7,
            'e' => 27,
            '\\' => b'\\',
            '"' => b'"',
            '\'' => b'\'',
            // GCC writes every non-printable byte as up to three octal digits.
            '0'..='7' => {
                let mut value = escaped.to_digit(8).unwrap_or(0);
                for _ in 0..2 {
                    match chars.get(i).and_then(|c| c.to_digit(8)) {
                        Some(digit) => {
                            value = value * 8 + digit;
                            i += 1;
                        }
                        None => break,
                    }
                }
                value as u8
            }
            'x' => {
                let hex: String = chars
                    .iter()
                    .skip(i)
                    .take_while(|c| c.is_ascii_hexdigit())
                    .take(2)
                    .collect();
                i += hex.len();
                u8::from_str_radix(&hex, 16).map_err(|_| {
                    Diagnostic::new(line, i as u32, format!("invalid escape `\\x{hex}`"))
                })?
            }
            // GNU as drops the `\` of an escape it does not know.
            other if other.is_ascii() => other as u8,
            other => {
                return Err(Diagnostic::new(
                    line,
                    i as u32 - 1,
                    format!("unknown escape `\\{other}`"),
                ));
            }
        };
        bytes.push(byte);
    }
}
