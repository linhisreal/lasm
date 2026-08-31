use lasm_ir::Diagnostic;

#[derive(Debug, Clone, PartialEq)]
pub enum Tok {
    Ident(String),
    Int(i64),
    Float(f64),
    Str(Vec<u8>),
    Comma,
    Colon,
    LBracket,
    RBracket,
    LBrace,
    RBrace,
    LParen,
    RParen,
    Bang,
    Hash,
    Plus,
    Minus,
    Star,
    Slash,
    Equals,
    Shl,
    Shr,
    Or,
    And,
    Caret,
    Tilde,
    End,
}

#[derive(Debug, Clone, PartialEq)]
pub struct Token {
    pub tok: Tok,
    pub line: u32,
    pub col: u32,
}

/// Splits `src` into tokens; `at_comments` makes `@` start a comment, as A32 has it.
pub fn lex(src: &str, at_comments: bool) -> Result<Vec<Token>, Diagnostic> {
    let mut tokens = Vec::new();
    let mut in_comment = false;
    for (index, text) in src.lines().enumerate() {
        let line = index as u32 + 1;
        in_comment = lex_line(text, line, in_comment, at_comments, &mut tokens)?;
        tokens.push(Token {
            tok: Tok::End,
            line,
            col: text.chars().count() as u32 + 1,
        });
    }
    Ok(tokens)
}

fn is_ident_start(c: char) -> bool {
    c.is_ascii_alphabetic() || matches!(c, '_' | '.' | '$')
}

fn is_ident_char(c: char) -> bool {
    c.is_ascii_alphanumeric() || matches!(c, '_' | '.' | '$' | '@')
}

// Returns whether a `/* */` comment is still open at the end of the line.
fn lex_line(
    text: &str,
    line: u32,
    mut in_comment: bool,
    at_comments: bool,
    out: &mut Vec<Token>,
) -> Result<bool, Diagnostic> {
    let chars: Vec<char> = text.chars().collect();
    let mut i = 0;
    // GNU as reads `#` as a comment only at the start of a line; elsewhere it marks an immediate.
    let first = chars.iter().position(|c| !c.is_whitespace());
    while i < chars.len() {
        if in_comment {
            if chars[i] == '*' && chars.get(i + 1) == Some(&'/') {
                in_comment = false;
                i += 2;
            } else {
                i += 1;
            }
            continue;
        }
        let c = chars[i];
        let col = i as u32 + 1;
        let push = |out: &mut Vec<Token>, tok| out.push(Token { tok, line, col });
        match c {
            ' ' | '\t' | '\r' => i += 1,
            '#' if Some(i) == first => break,
            '@' if at_comments => break,
            '/' if chars.get(i + 1) == Some(&'/') => break,
            '/' if chars.get(i + 1) == Some(&'*') => {
                in_comment = true;
                i += 2;
            }
            ';' => {
                push(out, Tok::End);
                i += 1;
            }
            '>' if chars.get(i + 1) == Some(&'>') => {
                push(out, Tok::Shr);
                i += 2;
            }
            '<' if chars.get(i + 1) == Some(&'<') => {
                push(out, Tok::Shl);
                i += 2;
            }
            ',' | ':' | '[' | ']' | '{' | '}' | '(' | ')' | '!' | '#' | '+' | '-' | '*' | '/'
            | '=' | '|' | '&' | '^' | '~' => {
                let tok = match c {
                    ',' => Tok::Comma,
                    ':' => Tok::Colon,
                    '[' => Tok::LBracket,
                    ']' => Tok::RBracket,
                    '{' => Tok::LBrace,
                    '}' => Tok::RBrace,
                    '(' => Tok::LParen,
                    ')' => Tok::RParen,
                    '!' => Tok::Bang,
                    '#' => Tok::Hash,
                    '+' => Tok::Plus,
                    '-' => Tok::Minus,
                    '*' => Tok::Star,
                    '/' => Tok::Slash,
                    '|' => Tok::Or,
                    '&' => Tok::And,
                    '^' => Tok::Caret,
                    '~' => Tok::Tilde,
                    _ => Tok::Equals,
                };
                push(out, tok);
                i += 1;
            }
            '"' => {
                let (bytes, next) = lex_quoted(&chars, i + 1, line)?;
                push(out, Tok::Str(bytes));
                i = next;
            }
            '\'' => {
                let (byte, next) = lex_char(&chars, i + 1, line)?;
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
                if is_local_label_ref(&word) {
                    push(out, Tok::Ident(word));
                    continue;
                }
                let value = parse_int(&word).ok_or_else(|| {
                    Diagnostic::new(line, col, format!("invalid number `{word}`"))
                })?;
                push(out, Tok::Int(value));
            }
            // `%function` and `%progbits` in `.type` and `.section`.
            '%' | '@' if chars.get(i + 1).is_some_and(|&c| is_ident_start(c)) => {
                let start = i;
                i += 1;
                while i < chars.len() && is_ident_char(chars[i]) {
                    i += 1;
                }
                push(out, Tok::Ident(chars[start..i].iter().collect()));
            }
            c if is_ident_start(c) => {
                let start = i;
                while i < chars.len()
                    && is_ident_char(chars[i])
                    && !(at_comments && chars[i] == '@')
                {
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
    Ok(in_comment)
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

fn parse_int(word: &str) -> Option<i64> {
    let lower = word.to_ascii_lowercase();
    if let Some(hex) = lower.strip_prefix("0x") {
        u64::from_str_radix(hex, 16).ok().map(|v| v as i64)
    } else if let Some(bin) = lower.strip_prefix("0b") {
        u64::from_str_radix(bin, 2).ok().map(|v| v as i64)
    } else if lower.len() > 1 && lower.starts_with('0') {
        u64::from_str_radix(&lower[1..], 8).ok().map(|v| v as i64)
    } else {
        lower
            .parse()
            .ok()
            .or_else(|| lower.parse::<u64>().ok().map(|v| v as i64))
    }
}

fn escape(chars: &[char], i: &mut usize, line: u32) -> Result<u8, Diagnostic> {
    let escaped = chars
        .get(*i)
        .copied()
        .ok_or_else(|| Diagnostic::new(line, *i as u32, "unterminated string"))?;
    *i += 1;
    Ok(match escaped {
        'n' => b'\n',
        't' => b'\t',
        'r' => b'\r',
        'b' => 8,
        'f' => 12,
        'a' => 7,
        'v' => 11,
        'e' => 27,
        '0'..='7' => {
            let digits = chars[*i - 1..]
                .iter()
                .take(3)
                .take_while(|c| ('0'..='7').contains(c))
                .count();
            let octal: String = chars[*i - 1..*i - 1 + digits].iter().collect();
            *i += digits - 1;
            u32::from_str_radix(&octal, 8).unwrap() as u8
        }
        '\\' => b'\\',
        '"' => b'"',
        '\'' => b'\'',
        'x' => {
            let hex: String = chars
                .iter()
                .skip(*i)
                .take(2)
                .take_while(|c| c.is_ascii_hexdigit())
                .collect();
            *i += hex.len();
            u8::from_str_radix(&hex, 16).map_err(|_| {
                Diagnostic::new(line, *i as u32 - 1, format!("invalid escape `\\x{hex}`"))
            })?
        }
        // GNU as drops the `\` of an escape it does not know.
        other if other.is_ascii() => other as u8,
        other => {
            return Err(Diagnostic::new(
                line,
                *i as u32 - 1,
                format!("unknown escape `\\{other}`"),
            ));
        }
    })
}

fn lex_quoted(chars: &[char], start: usize, line: u32) -> Result<(Vec<u8>, usize), Diagnostic> {
    let mut bytes = Vec::new();
    let mut i = start;
    loop {
        let Some(&c) = chars.get(i) else {
            return Err(Diagnostic::new(line, start as u32, "unterminated string"));
        };
        i += 1;
        match c {
            '"' => return Ok((bytes, i)),
            '\\' => bytes.push(escape(chars, &mut i, line)?),
            c => {
                let mut buf = [0; 4];
                bytes.extend_from_slice(c.encode_utf8(&mut buf).as_bytes());
            }
        }
    }
}

// `'A'`, `'\n'`, and GNU's unterminated `'A` all give one byte.
fn lex_char(chars: &[char], start: usize, line: u32) -> Result<(u8, usize), Diagnostic> {
    let mut i = start;
    let byte = match chars.get(i) {
        Some('\\') => {
            i += 1;
            escape(chars, &mut i, line)?
        }
        Some(&c) if c.is_ascii() => {
            i += 1;
            c as u8
        }
        _ => {
            return Err(Diagnostic::new(
                line,
                start as u32,
                "character literal must be one byte",
            ));
        }
    };
    if chars.get(i) == Some(&'\'') {
        i += 1;
    }
    Ok((byte, i))
}
