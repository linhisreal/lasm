use lasm_ir::Diagnostic;

use crate::source::Dialect;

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
    LBrace,
    RBrace,
    Percent,
    Dollar,
    At,
    Bang,
    Hash,
    Plus,
    Minus,
    Star,
    Slash,
    Equals,
    Or,
    And,
    Caret,
    Tilde,
    Shl,
    Shr,
    End,
}

#[derive(Debug, Clone, PartialEq)]
pub struct Token {
    pub tok: Tok,
    pub line: u32,
    pub col: u32,
}

impl Token {
    pub fn error(&self, message: impl Into<String>) -> Diagnostic {
        Diagnostic::new(self.line, self.col, message)
    }
}

pub fn lex(src: &str, dialect: &Dialect) -> Result<Vec<Token>, Diagnostic> {
    // `expand` has already taken out `/* */`.
    let mut tokens = Vec::new();
    for (text, line) in src.lines().zip(1..) {
        let mut lexer = Lexer {
            text,
            line,
            at: 0,
            md5: false,
            dialect,
        };
        while let Some(token) = lexer.token()? {
            lexer.md5 = matches!(&token.tok, Tok::Ident(word) if word == "md5");
            tokens.push(token);
        }
        tokens.push(Token {
            tok: Tok::End,
            line,
            col: text.chars().count() as u32 + 1,
        });
    }
    Ok(tokens)
}

struct Lexer<'a> {
    text: &'a str,
    line: u32,
    at: usize,
    // Clang's `.file` ends with one, and it doesn't fit in a number.
    md5: bool,
    dialect: &'a Dialect,
}

impl Lexer<'_> {
    fn rest(&self) -> &str {
        &self.text[self.at..]
    }

    fn error(&self, from: usize, message: impl Into<String>) -> Diagnostic {
        Diagnostic::new(self.line, self.col(from), message)
    }

    fn col(&self, at: usize) -> u32 {
        self.text[..at].chars().count() as u32 + 1
    }

    fn token(&mut self) -> Result<Option<Token>, Diagnostic> {
        let first = self.at == 0;
        self.at += self.rest().len() - self.rest().trim_start().len();
        let rest = self.rest();
        let Some(c) = rest.chars().next() else {
            return Ok(None);
        };
        let comment = (self.dialect.comments.iter()).any(|start| rest.starts_with(start));
        if comment || c == '#' && first {
            return Ok(None);
        }
        let from = self.at;
        let signed = rest.strip_prefix('+');
        let tok = if signed.is_some_and(|rest| float_end(rest).is_some()) {
            self.at += 1;
            self.number()?
        } else if let Some((tok, len)) = mark(rest, self.dialect.marks) {
            self.at += len;
            tok
        } else {
            match c {
                '"' => Tok::Str(self.string()?),
                '\'' => Tok::Int(self.character()?),
                '0'..='9' => self.number()?,
                '.' if float_end(rest).is_some() => self.number()?,
                _ => Tok::Ident(self.name()?),
            }
        };
        Ok(Some(Token {
            tok,
            line: self.line,
            col: self.col(from),
        }))
    }

    fn name(&mut self) -> Result<String, Diagnostic> {
        let rest = self.rest();
        let start = |c: char| {
            c.is_ascii_alphabetic()
                || matches!(c, '_' | '.')
                || c == '$' && self.dialect.dollar_names
        };
        // `%function` and `@progbits` in `.type` and `.section`.
        let named = rest.strip_prefix(['%', '@']).unwrap_or(rest);
        if !named.starts_with(start) {
            let c = rest.chars().next().unwrap_or(' ');
            return Err(self.error(self.at, format!("unexpected character `{c}`")));
        }
        let at_names = !self.dialect.marks.contains('@') && !self.dialect.comments.contains(&"@");
        let more = |c: char| start(c) || c.is_ascii_digit() || c == '$' || c == '@' && at_names;
        let end = named.find(|c| !more(c)).unwrap_or(named.len());
        let name = rest[..rest.len() - named.len() + end].to_string();
        self.at += name.len();
        Ok(name)
    }

    fn number(&mut self) -> Result<Tok, Diagnostic> {
        let rest = self.rest();
        if let Some(end) = float_end(rest) {
            let value = rest[..end].parse().unwrap_or(f64::NAN);
            self.at += end;
            return Ok(Tok::Float(value));
        }
        let end = rest.find(|c: char| !c.is_ascii_alphanumeric());
        let word = &rest[..end.unwrap_or(rest.len())];
        // `0b` is a label reference too, so this comes before the binary prefix.
        let tok = if self.md5 || is_local_label(word) || is_broadcast(word) {
            Tok::Ident(word.to_string())
        } else {
            let value = integer(word);
            Tok::Int(value.ok_or_else(|| self.error(self.at, format!("invalid number `{word}`")))?)
        };
        self.at += word.len();
        Ok(tok)
    }

    fn string(&mut self) -> Result<Vec<u8>, Diagnostic> {
        let from = self.at;
        self.at += 1;
        let mut bytes = Vec::new();
        loop {
            match self.rest().chars().next() {
                Some('"') => {
                    self.at += 1;
                    return Ok(bytes);
                }
                Some(_) => self.piece(&mut bytes)?,
                None => return Err(self.error(from, "unterminated string")),
            }
        }
    }

    fn character(&mut self) -> Result<i64, Diagnostic> {
        let from = self.at;
        self.at += 1;
        let mut bytes = Vec::new();
        self.piece(&mut bytes)?;
        let [byte] = bytes[..] else {
            return Err(self.error(from, "character literal must be one byte"));
        };
        // GNU also takes an unterminated `'A`.
        if self.rest().starts_with('\'') {
            self.at += 1;
        }
        Ok(byte.into())
    }

    fn piece(&mut self, bytes: &mut Vec<u8>) -> Result<(), Diagnostic> {
        if let Some(escape) = self.rest().strip_prefix('\\')
            && let Some((byte, len)) = escaped(escape)
        {
            let byte = byte.ok_or_else(|| self.error(self.at, "`\\x` needs a hex digit"))?;
            bytes.push(byte);
            self.at += 1 + len;
            return Ok(());
        }
        // GNU as drops the `\` of an escape it doesn't know.
        let rest = self.rest();
        let plain = rest.strip_prefix('\\').unwrap_or(rest);
        let end = plain.chars().next().map_or(0, char::len_utf8);
        let (skipped, piece) = (rest.len() - plain.len(), &plain.as_bytes()[..end]);
        bytes.extend_from_slice(piece);
        self.at += skipped + end;
        Ok(())
    }
}

fn mark(text: &str, marks: &str) -> Option<(Tok, usize)> {
    let c = text.chars().next()?;
    if c == ';' {
        return Some((Tok::End, 1));
    }
    if !marks.contains(c) {
        return None;
    }
    let tok = match c {
        ',' => Tok::Comma,
        ':' => Tok::Colon,
        '(' => Tok::LParen,
        ')' => Tok::RParen,
        '[' => Tok::LBracket,
        ']' => Tok::RBracket,
        '{' => Tok::LBrace,
        '}' => Tok::RBrace,
        '%' => Tok::Percent,
        '$' => Tok::Dollar,
        '@' => Tok::At,
        '!' => Tok::Bang,
        '#' => Tok::Hash,
        '+' => Tok::Plus,
        '-' => Tok::Minus,
        '*' => Tok::Star,
        '/' => Tok::Slash,
        '=' => Tok::Equals,
        '|' => Tok::Or,
        '&' => Tok::And,
        '^' => Tok::Caret,
        '~' => Tok::Tilde,
        '<' if text.starts_with("<<") => return Some((Tok::Shl, 2)),
        '>' if text.starts_with(">>") => return Some((Tok::Shr, 2)),
        _ => return None,
    };
    Some((tok, 1))
}

fn float_end(text: &str) -> Option<usize> {
    let bytes = text.as_bytes();
    let at = |i: usize| bytes.get(i).copied().unwrap_or(b' ');
    let digits = |from: usize| {
        let more = bytes[from..].iter().take_while(|b| b.is_ascii_digit());
        from + more.count()
    };
    let mut end = digits(0);
    let mut float = false;
    if at(end) == b'.' && (end > 0 || at(1).is_ascii_digit()) {
        end = digits(end + 1);
        float = true;
    }
    if matches!(at(end), b'e' | b'E') {
        let sign = usize::from(matches!(at(end + 1), b'+' | b'-'));
        if at(end + 1 + sign).is_ascii_digit() {
            end = digits(end + 1 + sign);
            float = true;
        }
    }
    let ends = !at(end).is_ascii_alphanumeric() && !matches!(at(end), b'.' | b'_');
    (float && ends).then_some(end)
}

fn is_local_label(word: &str) -> bool {
    word.strip_suffix(['b', 'f'])
        .is_some_and(|n| !n.is_empty() && n.bytes().all(|b| b.is_ascii_digit()))
}

fn is_broadcast(word: &str) -> bool {
    matches!(word, "1to2" | "1to4" | "1to8" | "1to16" | "1to32")
}

pub(crate) fn integer(word: &str) -> Option<i64> {
    let (digits, radix) = match word.as_bytes() {
        [b'0', b'x' | b'X', ..] => (&word[2..], 16),
        [b'0', b'b' | b'B', _, ..] => (&word[2..], 2),
        [b'0', _, ..] => (&word[1..], 8),
        _ => (word, 10),
    };
    u64::from_str_radix(digits, radix).ok().map(|n| n as i64)
}

pub(crate) fn escaped(text: &str) -> Option<(Option<u8>, usize)> {
    // GNU as gives no byte for `\x` without a digit.
    let byte = match text.bytes().next()? {
        b'n' => b'\n',
        b't' => b'\t',
        b'r' => b'\r',
        b'b' => 8,
        b'f' => 12,
        b'v' => 11,
        b'0'..=b'7' => {
            let digits = text
                .bytes()
                .take(3)
                .take_while(|b| (b'0'..=b'7').contains(b));
            let len = digits.count();
            let value = u32::from_str_radix(&text[..len], 8).ok();
            return Some((value.map(|v| v as u8), len));
        }
        b'x' | b'X' => {
            let digits = text[1..].bytes().map_while(|b| (b as char).to_digit(16));
            let (value, len) = digits.fold((0, 0), |(v, n), d| (v << 4 | d as u8, n + 1));
            return Some(((len > 0).then_some(value), 1 + len));
        }
        _ => return None,
    };
    Some((Some(byte), 1))
}

#[cfg(test)]
mod tests {
    use super::*;

    const DIALECT: Dialect = Dialect {
        comments: &["//"],
        marks: ",:()-+#<>",
        dollar_names: true,
        percent_registers: false,
        operand_chars: "",
        word: 4,
        folds: false,
        is_register: |_| false,
        labels: |_| None,
    };

    fn toks(src: &str) -> Vec<Tok> {
        let tokens = lex(src, &DIALECT).unwrap();
        let mut toks: Vec<Tok> = tokens.into_iter().map(|t| t.tok).collect();
        assert_eq!(toks.pop(), Some(Tok::End));
        toks
    }

    fn problem(src: &str) -> (u32, String) {
        let problem = lex(src, &DIALECT).unwrap_err();
        (problem.col, problem.message)
    }

    #[test]
    fn numbers_in_every_base() {
        let int = |n| vec![Tok::Int(n)];
        assert_eq!(toks("0x1F"), int(31));
        assert_eq!(toks("0b101"), int(5));
        assert_eq!(toks("017"), int(15));
        assert_eq!(toks("0"), int(0));
        assert_eq!(toks("0xffffffffffffffff"), int(-1));
        assert_eq!(toks("1.5e-3"), vec![Tok::Float(0.0015)]);
        assert_eq!(toks("2e3"), vec![Tok::Float(2000.0)]);
        assert_eq!(problem("a, 12q"), (4, "invalid number `12q`".into()));
    }

    #[test]
    fn local_labels_are_names() {
        assert_eq!(toks("1b"), vec![Tok::Ident("1b".into())]);
        assert_eq!(toks("0f"), vec![Tok::Ident("0f".into())]);
    }

    #[test]
    fn strings_have_the_escapes_of_gnu_as() {
        let bytes = |src: &str| match &toks(src)[..] {
            [Tok::Str(bytes)] => bytes.clone(),
            other => panic!("{other:?}"),
        };
        assert_eq!(
            bytes(r#""\a|\v|\e|\x4|\x4g|\x414|\q|\400|\X41|\b\f""#),
            b"a|\x0b|e|\x04|\x04g|\x14|q|\x00|A|\x08\x0c"
        );
        assert_eq!(bytes(r#""é\"\\\n""#), "é\"\\\n".as_bytes());
        assert_eq!(problem(r#"x "ab"#), (3, "unterminated string".into()));
        assert_eq!(problem(r#""a\xg""#), (3, "`\\x` needs a hex digit".into()));
    }

    #[test]
    fn characters_may_lack_the_closing_quote() {
        assert_eq!(toks("'A', '\\n', 'B"), {
            let [a, n, b] = [65, 10, 66].map(Tok::Int);
            vec![a, Tok::Comma, n, Tok::Comma, b]
        });
        assert_eq!(problem("'é'").1, "character literal must be one byte");
        assert_eq!(problem("'").1, "character literal must be one byte");
    }

    #[test]
    fn a_hash_starts_a_comment_only_first_on_a_line() {
        assert_eq!(toks("  # one"), vec![]);
        assert_eq!(toks("#1"), vec![]);
        assert_eq!(toks("a #1 // b"), {
            vec![Tok::Ident("a".into()), Tok::Hash, Tok::Int(1)]
        });
    }

    #[test]
    fn marks_and_names() {
        let ident = |name: &str| Tok::Ident(name.into());
        assert_eq!(
            toks("%function @x a$b@plt << >>;.c"),
            vec![
                ident("%function"),
                ident("@x"),
                ident("a$b@plt"),
                Tok::Shl,
                Tok::Shr,
                Tok::End,
                ident(".c"),
            ]
        );
        assert_eq!(problem("a ! b"), (3, "unexpected character `!`".into()));
        assert_eq!(problem("é"), (1, "unexpected character `é`".into()));
    }

    #[test]
    fn a_float_may_leave_out_a_side() {
        for (text, value) in [
            (".5", 0.5),
            ("1.", 1.0),
            ("1.e2", 100.0),
            (".5e1", 5.0),
            ("+.5", 0.5),
            ("+1.5", 1.5),
        ] {
            assert_eq!(toks(text), [Tok::Float(value)], "{text}");
        }
        assert_eq!(toks("-1."), [Tok::Minus, Tok::Float(1.0)]);
        assert_eq!(toks(".L5"), [Tok::Ident(".L5".into())]);
        assert_eq!(toks("+5"), [Tok::Plus, Tok::Int(5)]);
    }
}
