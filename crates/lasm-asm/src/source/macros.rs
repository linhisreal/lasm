//! Macros, repeated text and conditions, following GNU as.

use std::borrow::Cow;
use std::collections::{BTreeSet, HashMap, HashSet};

use lasm_ir::Diagnostic;

use super::expr::Value;
use super::fold::{Context, Values, definition, locate, mark};
use super::places::{self, Places};
use super::scan::{
    Parts, Tok, character, is_word, is_word_start, parts, pieces, quoted, statements,
    without_comments,
};
use super::{Dialect, Line, data};

const MAX_DEPTH: u32 = 100;
const MAX_LINES: usize = 1 << 20;

#[derive(Clone)]
struct Param {
    name: String,
    default: Option<String>,
    required: bool,
    rest: bool,
}

#[derive(Clone)]
struct Macro {
    params: Vec<Param>,
    body: Vec<Line>,
}

/// What a name from `.req`, `.dn` or `.qn` stands for: `d0`, `i32` and `[1]`.
#[derive(Clone)]
struct Register {
    name: String,
    kind: Option<String>,
    index: String,
}

struct Condition {
    line: Line,
    /// The lines before it were taken.
    outer: bool,
    active: bool,
    /// One of its branches was taken.
    done: bool,
}

#[derive(PartialEq)]
enum End {
    Reached,
    /// `.exitm` ended the text.
    Left,
    /// `.end` ended the program.
    Stopped,
}

/// The directives whose strings are names of symbols.
const TAKE_NAMES: &[&str] = &[
    "globl",
    "global",
    "local",
    "weak",
    "hidden",
    "protected",
    "internal",
    "type",
    "size",
    "comm",
    "lcomm",
    "set",
    "equ",
    "equiv",
    "eqv",
    "byte",
    "2byte",
    "4byte",
    "8byte",
    "hword",
    "half",
    "short",
    "value",
    "word",
    "long",
    "int",
    "quad",
    "xword",
    "dword",
    "uleb128",
    "sleb128",
    "org",
    "space",
    "skip",
    "zero",
    "thumb_func",
    "thumb_set",
    "reloc",
];

struct Expander<'a> {
    dialect: &'a Dialect,
    macros: HashMap<String, Macro>,
    values: Values,
    defined: HashSet<String>,
    /// The names that some line gives a number.
    constants: HashSet<String>,
    registers: HashMap<String, Register>,
    conditions: Vec<Condition>,
    /// The lines whose place a value needs, and those with each numeric label.
    marks: BTreeSet<usize>,
    numeric: HashMap<String, Vec<usize>>,
    out: Vec<Line>,
    /// How many macros have run, which `\@` gives.
    count: u32,
    locals: u32,
    alternate: bool,
    depth: u32,
    places: Places,
    /// The names in quotes, which may have any character, as plain ones.
    names: HashMap<String, String>,
    /// The offset `.struct` is at.
    offset: Option<i64>,
    changed: bool,
}

/// The program's statements, and whether they differ from its text.
pub(super) fn expand(src: &str, dialect: &Dialect) -> Result<(Vec<Line>, bool), Diagnostic> {
    let (lines, comments) = without_comments(src, dialect);
    let mut input = Vec::with_capacity(lines.len());
    for (at, text) in lines.iter().enumerate() {
        let line = at as u32 + 1;
        input.extend((statements(text, dialect).into_iter()).map(|text| Line { text, line }));
    }
    let mut expander = Expander {
        dialect,
        macros: HashMap::new(),
        values: Values::new(),
        defined: HashSet::new(),
        constants: HashSet::new(),
        registers: HashMap::new(),
        conditions: Vec::new(),
        marks: BTreeSet::new(),
        numeric: HashMap::new(),
        out: Vec::with_capacity(input.len()),
        count: 0,
        locals: 0,
        alternate: false,
        depth: 0,
        places: Places::new(false),
        names: HashMap::new(),
        offset: None,
        changed: comments,
    };
    for line in &input {
        let parts = parts(&line.text, dialect);
        if let Some((name, _)) = definition(&parts)
            && !name.contains('\\')
        {
            expander.constants.insert(name.to_string());
        }
        expander.places.sorts |= places::sorts(&parts);
    }
    expander.run(&input)?;
    if let Some(open) = expander.conditions.last() {
        return Err(error(&open.line, "no `.endif` for this"));
    }
    let Expander {
        places,
        out,
        changed,
        ..
    } = expander;
    let changed = changed || places.sorts;
    Ok((places.sort(out), changed))
}

/// A problem at the first word of a line.
fn error(line: &Line, message: impl Into<String>) -> Diagnostic {
    let spaces = line.text.chars().take_while(|c| c.is_whitespace()).count();
    Diagnostic::new(line.line, spaces as u32 + 1, message)
}

fn is_name(c: char) -> bool {
    c.is_ascii_alphanumeric() || matches!(c, '_' | '.' | '$')
}

/// The word at the start of `text`, and the rest.
fn word(text: &str) -> (&str, &str) {
    let text = text.trim_start();
    text.split_at(text.find(|c| !is_name(c)).unwrap_or(text.len()))
}

fn comma(text: &str) -> &str {
    let text = text.trim_start();
    text.strip_prefix(',').unwrap_or(text).trim_start()
}

/// The text inside one pair of quotes, or all of it.
fn unquoted(text: &str) -> &str {
    let inner = text.strip_prefix('"').and_then(|t| t.strip_suffix('"'));
    inner.unwrap_or(text)
}

/// Where the block that starts before `from` ends.
fn block_end(
    lines: &[Line],
    from: usize,
    starts: &[&str],
    end: &str,
    d: &Dialect,
) -> Option<usize> {
    let mut depth = 0;
    for (at, line) in lines.iter().enumerate().skip(from) {
        if !line.text.contains('.') {
            continue;
        }
        let word = parts(&line.text, d).word.to_ascii_lowercase();
        if starts.contains(&word.as_str()) {
            depth += 1;
        } else if word == end {
            if depth == 0 {
                return Some(at);
            }
            depth -= 1;
        }
    }
    None
}

fn parameters(text: &str) -> Option<Vec<Param>> {
    let mut text = text.trim();
    if let Some(inner) = text.strip_prefix('(') {
        text = inner.strip_suffix(')')?;
    }
    let mut found = Vec::new();
    while !text.is_empty() {
        let (name, mut rest) = word(text);
        if !name.starts_with(is_word_start) {
            return None;
        }
        let mut param = Param {
            name: name.to_string(),
            default: None,
            required: false,
            rest: false,
        };
        if let Some(kind) = rest.trim_start().strip_prefix(':') {
            let (kind, more) = word(kind);
            match kind {
                "req" => param.required = true,
                "vararg" => param.rest = true,
                _ => return None,
            }
            rest = more;
        }
        if let Some(value) = rest.trim_start().strip_prefix('=') {
            let (value, more) = argument(value.trim_start());
            param.default = Some(value);
            rest = more;
        }
        found.push(param);
        text = comma(rest);
    }
    Some(found)
}

/// Where the string at the start of `text` ends.
fn string_end(text: &str) -> usize {
    let mut escaped = false;
    for (at, c) in text.char_indices().skip(1) {
        match c {
            '"' if !escaped => return at + 1,
            _ => escaped = c == '\\' && !escaped,
        }
    }
    text.len()
}

/// The argument at the start of `text`, without the quotes around it, and the rest.
fn argument(text: &str) -> (String, &str) {
    if text.starts_with('"') {
        let end = string_end(text);
        return (unquoted(&text[..end]).to_string(), &text[end..]);
    }
    let mut depth = 0;
    let mut at = 0;
    while let Some(c) = text[at..].chars().next() {
        match c {
            '"' => {
                at += string_end(&text[at..]);
                continue;
            }
            ',' => break,
            c if c.is_whitespace() && depth == 0 => break,
            '(' | '[' => depth += 1,
            ')' | ']' if depth > 0 => depth -= 1,
            _ => {}
        }
        at += c.len_utf8();
    }
    (text[..at].to_string(), &text[at..])
}

impl Expander<'_> {
    fn active(&self) -> bool {
        self.conditions.last().is_none_or(|c| c.active)
    }

    fn run(&mut self, input: &[Line]) -> Result<End, Diagnostic> {
        let mut at = 0;
        while let Some(line) = input.get(at) {
            at += 1;
            let dialect = self.dialect;
            let line = &*self.unquote(line);
            let parts = parts(&line.text, dialect);
            let word = parts.word.to_ascii_lowercase();
            let directive = word.starts_with('.');
            if directive && self.condition(line, &word, &parts)? {
                self.changed = true;
                continue;
            }
            if !self.active() {
                continue;
            }
            for name in &parts.names {
                self.defined.insert(name.to_string());
                if name.bytes().all(|b| b.is_ascii_digit()) {
                    let lines = self.numeric.entry(name.to_string()).or_default();
                    lines.push(self.out.len());
                }
            }
            let block = |starts: &[&str], end: &str| {
                block_end(input, at, starts, end, dialect)
                    .ok_or_else(|| error(line, format!("no `{end}` for this `{word}`")))
            };
            match word.as_str() {
                ".macro" => {
                    let end = block(&[".macro"], ".endm")?;
                    self.labels(line, &parts);
                    self.define(line, parts.rest, &input[at..end])?;
                    at = end + 1;
                }
                ".rept" | ".rep" | ".irp" | ".irpc" => {
                    let end = block(&[".rept", ".rep", ".irp", ".irpc"], ".endr")?;
                    self.labels(line, &parts);
                    if self.repeat(line, &word, parts.rest, &input[at..end])? == End::Stopped {
                        return Ok(End::Stopped);
                    }
                    at = end + 1;
                }
                ".endm" | ".endr" => {
                    return Err(error(line, format!("`{word}` without its start")));
                }
                ".exitm" if self.depth == 0 => {
                    return Err(error(line, "`.exitm` is only for macros"));
                }
                ".exitm" => {
                    self.labels(line, &parts);
                    return Ok(End::Left);
                }
                ".end" => {
                    self.labels(line, &parts);
                    self.conditions.clear();
                    return Ok(End::Stopped);
                }
                ".purgem" => {
                    self.labels(line, &parts);
                    for name in parts.rest.split(',').map(str::trim) {
                        self.macros.remove(&name.to_ascii_lowercase());
                    }
                }
                ".altmacro" | ".noaltmacro" => {
                    self.labels(line, &parts);
                    self.alternate = word == ".altmacro";
                }
                ".error" | ".err" => {
                    let message = unquoted(parts.rest.trim());
                    let message = if message.is_empty() {
                        "`.err`"
                    } else {
                        message
                    };
                    return Err(error(line, message));
                }
                ".warning" | ".print" => self.labels(line, &parts),
                ".unreq" => {
                    self.labels(line, &parts);
                    let name = parts.rest.trim();
                    for name in [name.into(), name.to_lowercase(), name.to_uppercase()] {
                        self.registers.remove(&name);
                    }
                }
                _ => match self.macros.get(&word).filter(|_| !word.is_empty()) {
                    Some(found) => {
                        let found = found.clone();
                        self.labels(line, &parts);
                        if self.call(line, &word, &found, parts.rest)? == End::Stopped {
                            return Ok(End::Stopped);
                        }
                    }
                    None => self.statement(line, &parts)?,
                },
            }
            if self.out.len() > MAX_LINES {
                return Err(error(
                    line,
                    "the program is too long once macros are expanded",
                ));
            }
        }
        Ok(End::Reached)
    }

    /// The line with a plain name for each one in quotes, where a string is a name.
    fn unquote<'l>(&mut self, line: &'l Line) -> Cow<'l, Line> {
        if !line.text.contains('"') || !self.active() {
            return Cow::Borrowed(line);
        }
        let text = &line.text;
        let all = pieces(text, self.dialect);
        let is = |at: usize, mark| all.get(at).is_some_and(|p| p.tok == Tok::Mark(mark));
        let mut first = 0;
        while is(first + 1, ":") && !is(first + 2, ":") {
            first += 2;
        }
        let word = all.get(first).map_or("", |p| &text[p.from..p.to]);
        let word = word.to_ascii_lowercase();
        let named = match word.strip_prefix('.') {
            Some(name) => TAKE_NAMES.contains(&name),
            None => !self.macros.contains_key(&word) && !matches!(word.as_str(), "" | "#"),
        };
        let mut out = String::new();
        let mut copied = 0;
        for (at, piece) in all.iter().enumerate() {
            if piece.tok == Tok::Str && (at < first || named) {
                out.push_str(&text[copied..piece.from]);
                out.push_str(&self.plain(&text[piece.from + 1..piece.to - 1]));
                copied = piece.to;
            }
        }
        if copied == 0 {
            return Cow::Borrowed(line);
        }
        self.changed = true;
        Cow::Owned(Line {
            text: out + &text[copied..],
            line: line.line,
        })
    }

    fn plain(&mut self, name: &str) -> String {
        let fits =
            name.starts_with(is_word_start) && name.chars().all(|c| is_word(c, self.dialect));
        if fits && !(self.dialect.is_register)(name) {
            return name.to_string();
        }
        let count = self.names.len();
        let new = || {
            let letters = name.chars().map(|c| match c {
                c if c.is_ascii_alphanumeric() || c == '.' => c,
                _ => '_',
            });
            format!("_{}.{count}", letters.collect::<String>())
        };
        (self.names.entry(name.to_string()).or_insert_with(new)).clone()
    }

    /// Keeps only the labels of a line that is done.
    fn labels(&mut self, line: &Line, parts: &Parts) {
        self.changed = true;
        let mut add = |text: String| {
            self.out.push(Line {
                text,
                line: line.line,
            });
        };
        if let Some(offset) = self.offset {
            for name in &parts.names {
                self.values.insert(name.to_string(), Value::number(offset));
                add(format!(" .set {name}, {offset}"));
            }
        } else if !parts.names.is_empty() {
            add(parts.labels.to_string());
        }
    }

    fn statement(&mut self, line: &Line, parts: &Parts) -> Result<(), Diagnostic> {
        if self.alias(parts) {
            self.labels(line, parts);
            return Ok(());
        }
        let word = parts.word.to_ascii_lowercase();
        let here = definition(parts).filter(|(name, _)| *name == ".");
        if let Some((_, to)) = here {
            self.labels(line, parts);
            return self.origin(line, to);
        }
        if (word.starts_with('.') || self.offset.is_some()) && self.directive(line, &word, parts)? {
            return Ok(());
        }
        if let Some((name, text)) = definition(parts) {
            let mut context = Context::new(self.dialect, &self.numeric);
            context.marks.get_mut().append(&mut self.marks);
            let value = |w: &str| self.values.get(w).cloned();
            let found = context.whole(text, self.out.len(), &value);
            self.marks = context.marks.into_inner();
            self.defined.insert(name.to_string());
            match found {
                Some(found) => self.values.insert(name.to_string(), found.value),
                None => self.values.remove(name),
            };
        }
        let mut line = line.clone();
        if !self.registers.is_empty() && !parts.rest.trim().is_empty() {
            line.text = self.rename(parts).unwrap_or(line.text);
        }
        self.out.push(line);
        Ok(())
    }

    /// Whether this took care of a directive.
    fn directive(&mut self, line: &Line, word: &str, parts: &Parts) -> Result<bool, Diagnostic> {
        let text = parts.rest;
        if data::is_ignored(word) {
            self.labels(line, parts);
            return Ok(true);
        }
        let instead = |text: &str| Line {
            text: format!("{}{text}", parts.labels),
            line: line.line,
        };
        let going = [
            ".text",
            ".data",
            ".bss",
            ".section",
            ".pushsection",
            ".popsection",
            ".previous",
            ".subsection",
        ];
        if going.contains(&word) {
            self.offset = None;
            if let Some(text) = self.places.go(word, text, self.out.len()) {
                self.changed = true;
                self.out.push(instead(&text));
                return Ok(true);
            }
            return Ok(false);
        }
        match word {
            ".equiv" => {
                let name = text.split(',').next().unwrap_or("").trim();
                if self.defined.contains(name) {
                    return Err(error(line, format!("`{name}` already has a value")));
                }
            }
            ".include" | ".incbin" => {
                let name = text.split(',').next().unwrap_or("").trim();
                let message =
                    format!("can't include {name}: it isn't there, or it includes itself");
                return Err(error(line, message));
            }
            ".org" => {
                self.labels(line, parts);
                self.origin(line, text)?;
                return Ok(true);
            }
            ".struct" | ".offset" => {
                self.labels(line, parts);
                self.offset =
                    Some(self.number(line, if text.trim().is_empty() { "0" } else { text })?);
                return Ok(true);
            }
            _ => {}
        }
        if let Some(offset) = self.offset
            && definition(parts).is_none()
        {
            self.labels(line, parts);
            let first = text.split(',').next().unwrap_or("");
            self.offset = Some(match word {
                "" => offset,
                ".space" | ".skip" | ".zero" => offset + self.number(line, first)?,
                ".balign" | ".p2align" => {
                    let n = self.number(line, first)?;
                    let to = if word == ".balign" {
                        n
                    } else {
                        1 << n.clamp(0, 32)
                    };
                    offset + (-offset).rem_euclid(to.max(1))
                }
                _ => match data::size(word, text, self.dialect) {
                    Some(size) => offset + size,
                    None => return Err(error(line, "only sizes belong after `.struct`")),
                },
            });
            return Ok(true);
        }
        let new = data::rewrite(word, text, self.dialect).or_else(|| {
            let text = matches!(
                word,
                ".ascii" | ".asciz" | ".string" | ".string16" | ".string32"
            )
            .then(|| data::join_strings(text, self.dialect))??;
            Some(format!(" {word} {}", text.trim()))
        });
        let Some(new) = new else {
            return Ok(false);
        };
        self.changed = true;
        let new = instead(&new);
        self.statement(&new, &super::scan::parts(&new.text, self.dialect))?;
        Ok(true)
    }

    /// Goes to a place later in the section, as `.org to, fill` and `. = to` do.
    fn origin(&mut self, line: &Line, text: &str) -> Result<(), Diagnostic> {
        let (to, fill) = text.split_once(',').unwrap_or((text, "0"));
        let fill = fill.trim();
        let mut context = Context::new(self.dialect, &self.numeric);
        let value = |w: &str| self.values.get(w).cloned();
        let found = context.whole(to, self.out.len(), &value);
        self.marks.append(context.marks.get_mut());
        let Some(found) = found else {
            return Err(error(line, format!("can't work out `{}`", to.trim())));
        };
        let counts = found.value.terms.iter().map(|(n, _)| n);
        let from = match counts.sum::<i64>() {
            0 => format!("(. - {})", mark(self.places.start())),
            _ => ".".to_string(),
        };
        self.out.push(Line {
            text: format!(" .space ({}) - {from}, {fill}", to.trim()),
            line: line.line,
        });
        Ok(())
    }

    /// Takes in a line such as `count .req x3`.
    fn alias(&mut self, parts: &Parts) -> bool {
        let (directive, value) = word(parts.rest);
        if parts.word.is_empty() || !matches!(directive, ".req" | ".dn" | ".qn") {
            return false;
        }
        let value = value.trim();
        let value = match (self.registers.get(value), value.split_once('.')) {
            (Some(known), _) => known.clone(),
            (None, Some((name, kind))) if directive != ".req" => {
                let (kind, index) = kind.split_at(kind.find('[').unwrap_or(kind.len()));
                Register {
                    name: name.to_string(),
                    kind: Some(kind.to_string()),
                    index: index.to_string(),
                }
            }
            _ => Register {
                name: value.to_string(),
                kind: None,
                index: String::new(),
            },
        };
        let name = parts.word;
        for name in [name.into(), name.to_lowercase(), name.to_uppercase()] {
            self.registers.insert(name, value.clone());
        }
        true
    }

    /// The line with registers in place of the names `.req` gave them.
    fn rename(&self, parts: &Parts) -> Option<String> {
        let mut rest = String::new();
        let mut copied = 0;
        let mut kind = None;
        for piece in pieces(parts.rest, self.dialect) {
            let text = &parts.rest[piece.from..piece.to];
            let name = text.split('.').next().unwrap_or(text);
            if piece.tok == Tok::Word
                && let Some(register) = self.registers.get(name)
            {
                rest.push_str(&parts.rest[copied..piece.from]);
                rest.push_str(&register.name);
                rest.push_str(&register.index);
                copied = piece.from + name.len();
                kind = kind.or(register.kind.as_ref());
            }
        }
        if copied == 0 {
            return None;
        }
        rest.push_str(&parts.rest[copied..]);
        // `vadd sum, sum, x` takes its type from what the names were given.
        let kind = kind.filter(|_| !parts.word.contains('.'));
        let kind = kind.map_or(String::new(), |k| format!(".{k}"));
        Some(format!("{} {}{kind}{rest}", parts.labels, parts.word))
    }

    /// The number an expression is at this line.
    fn number(&mut self, line: &Line, text: &str) -> Result<i64, Diagnostic> {
        let text = text.trim();
        let mut context = Context::new(self.dialect, &self.numeric);
        context.marks.get_mut().append(&mut self.marks);
        let value = |w: &str| self.values.get(w).cloned();
        let at = self.out.len();
        let mut found = context.whole(text, at, &value);
        if found.as_ref().is_some_and(|f| f.open) {
            let mut lines = self.out.clone();
            // Any number does for a name whose line is still to come.
            let missing = self.constants.iter().filter(|n| !self.defined.contains(*n));
            lines.extend(missing.map(|name| Line {
                text: format!(" .set {name}, 0"),
                line: 0,
            }));
            locate(&lines, &mut context);
            found = context.whole(text, at, &value);
        }
        self.marks = context.marks.into_inner();
        match found.map(|f| f.value) {
            Some(Value { number, terms }) if terms.is_empty() => Ok(number),
            _ => {
                let pieces = pieces(text, self.dialect);
                let words = pieces.iter().filter(|p| p.tok == Tok::Word);
                let mut words = words.map(|p| &text[p.from..p.to]);
                let unknown = words.find(|w| {
                    w.starts_with(is_word_start) && *w != "." && !self.defined.contains(*w)
                });
                Err(error(
                    line,
                    match unknown {
                        Some(name) => format!("`{name}` has no value before this line"),
                        None => format!("`{text}` isn't a number here"),
                    },
                ))
            }
        }
    }

    /// Whether a line is about conditions.
    fn condition(&mut self, line: &Line, word: &str, parts: &Parts) -> Result<bool, Diagnostic> {
        let text = parts.rest.trim();
        if word.starts_with(".if") {
            let known = [
                ".if",
                ".ifne",
                ".ifeq",
                ".ifge",
                ".ifgt",
                ".ifle",
                ".iflt",
                ".ifdef",
                ".ifndef",
                ".ifnotdef",
                ".ifb",
                ".ifnb",
                ".ifc",
                ".ifnc",
                ".ifeqs",
                ".ifnes",
            ];
            if !known.contains(&word) {
                return Ok(false);
            }
            let outer = self.active();
            if outer {
                self.labels(line, parts);
            }
            let holds = outer && self.holds(line, word, text)?;
            self.conditions.push(Condition {
                line: line.clone(),
                outer,
                active: holds,
                done: holds,
            });
            return Ok(true);
        }
        if !matches!(word, ".else" | ".elseif" | ".endif") {
            return Ok(false);
        }
        let Some(last) = self.conditions.last() else {
            return Err(error(line, format!("`{word}` without an `.if`")));
        };
        let open = last.outer && !last.done;
        let holds = open && (word != ".elseif" || self.number(line, text)? != 0);
        if word == ".endif" {
            self.conditions.pop();
        } else if let Some(last) = self.conditions.last_mut() {
            last.active = holds;
            last.done |= holds;
        }
        Ok(true)
    }

    fn holds(&mut self, line: &Line, word: &str, text: &str) -> Result<bool, Diagnostic> {
        let two = || {
            let end = if text.starts_with('"') {
                string_end(text)
            } else {
                0
            };
            let comma = text[end..].find(',').map(|c| end + c);
            let Some(comma) = comma else {
                return Err(error(line, format!("`{word}` takes two texts")));
            };
            Ok(text[..comma].trim() == text[comma + 1..].trim())
        };
        Ok(match word {
            ".ifdef" => self.defined.contains(text),
            ".ifndef" | ".ifnotdef" => !self.defined.contains(text),
            ".ifb" => text.is_empty(),
            ".ifnb" => !text.is_empty(),
            ".ifc" | ".ifeqs" => two()?,
            ".ifnc" | ".ifnes" => !two()?,
            _ => {
                let n = self.number(line, text)?;
                match word {
                    ".ifeq" => n == 0,
                    ".ifge" => n >= 0,
                    ".ifgt" => n > 0,
                    ".ifle" => n <= 0,
                    ".iflt" => n < 0,
                    _ => n != 0,
                }
            }
        })
    }

    fn define(&mut self, line: &Line, text: &str, body: &[Line]) -> Result<(), Diagnostic> {
        let (name, rest) = word(text);
        if name.is_empty() {
            return Err(error(line, "`.macro` needs a name"));
        }
        let Some(params) = parameters(comma(rest)) else {
            return Err(error(
                line,
                format!("can't read the arguments of macro `{name}`"),
            ));
        };
        let new = Macro {
            params,
            body: body.to_vec(),
        };
        if self.macros.insert(name.to_ascii_lowercase(), new).is_some() {
            return Err(error(line, format!("macro `{name}` is defined twice")));
        }
        Ok(())
    }

    /// Runs text made from the body of a macro or a loop.
    fn body(&mut self, line: &Line, text: &[Line]) -> Result<End, Diagnostic> {
        if self.depth == MAX_DEPTH {
            return Err(error(line, "macros call each other too deeply"));
        }
        let open = self.conditions.len();
        self.depth += 1;
        let end = self.run(text)?;
        self.depth -= 1;
        if end != End::Reached {
            self.conditions.truncate(open);
        } else if let Some(left) = self.conditions.get(open) {
            return Err(error(
                &left.line,
                "no `.endif` for this before the text ends",
            ));
        }
        Ok(end)
    }

    fn call(&mut self, line: &Line, name: &str, of: &Macro, text: &str) -> Result<End, Diagnostic> {
        let mut given: Vec<Option<String>> = vec![None; of.params.len()];
        let text = squeeze(text.trim(), self.alternate, self.dialect);
        let mut text = text.as_str();
        let mut next = 0;
        while !text.is_empty() {
            let (key, rest) = word(text);
            let keyword =
                (rest.strip_prefix('=')).filter(|r| !key.is_empty() && !r.starts_with('='));
            let index = if let Some(value) = keyword {
                text = value;
                of.params
                    .iter()
                    .position(|p| p.name == key)
                    .ok_or_else(|| error(line, format!("macro `{name}` has no argument `{key}`")))?
            } else {
                next += 1;
                next - 1
            };
            let Some(param) = of.params.get(index) else {
                return Err(error(
                    line,
                    format!("too many arguments for macro `{name}`"),
                ));
            };
            let (value, rest) = if param.rest {
                (text.to_string(), "")
            } else {
                self.argument(line, text)?
            };
            given[index] = Some(value);
            text = comma(rest);
        }
        let mut values = HashMap::new();
        for (param, value) in of.params.iter().zip(given) {
            let value = value.filter(|v| !v.is_empty());
            if param.required && value.is_none() {
                let message = format!("macro `{name}` needs its argument `{}`", param.name);
                return Err(error(line, message));
            }
            let value = value.or_else(|| param.default.clone()).unwrap_or_default();
            values.insert(param.name.clone(), value);
        }
        let text = self.fill(&of.body, &mut values);
        self.count += 1;
        self.body(line, &text)
    }

    /// An argument of a macro, with what `.altmacro` adds: `%2+3`, `<a b>` and `'a b'`.
    fn argument<'t>(
        &mut self,
        line: &Line,
        text: &'t str,
    ) -> Result<(String, &'t str), Diagnostic> {
        if !self.alternate {
            return Ok(argument(text));
        }
        if let Some(rest) = text.strip_prefix('%') {
            let end = rest.find(',').unwrap_or(rest.len());
            let number = self.number(line, &rest[..end])?;
            return Ok((number.to_string(), &rest[end..]));
        }
        let Some(open) = text.chars().next().filter(|c| matches!(c, '<' | '\'')) else {
            return Ok(argument(text));
        };
        let mut value = String::new();
        let mut depth = 0;
        let mut chars = text.char_indices().skip(1);
        while let Some((at, c)) = chars.next() {
            match c {
                '!' => value.extend(chars.next().map(|(_, c)| c)),
                '>' | '\'' if depth == 0 && (c == '>') == (open == '<') => {
                    return Ok((value, &text[at + 1..]));
                }
                _ => {
                    depth += i32::from(c == '<') - i32::from(c == '>');
                    value.push(c);
                }
            }
        }
        Err(error(
            line,
            format!("no end for the argument that starts with `{open}`"),
        ))
    }

    /// The lines of a body with `values` in place of the arguments' names.
    fn fill(&mut self, body: &[Line], values: &mut HashMap<String, String>) -> Vec<Line> {
        let mut out = Vec::with_capacity(body.len());
        for line in body {
            if self.alternate {
                let parts = parts(&line.text, self.dialect);
                if parts.word.eq_ignore_ascii_case("local") {
                    for name in parts.rest.split(',') {
                        let label = format!(".LL{:04x}", self.locals);
                        values.insert(name.trim().to_string(), label);
                        self.locals += 1;
                    }
                    continue;
                }
            }
            let text = self.substitute(&line.text, values);
            let made = statements(&text, self.dialect).into_iter();
            out.extend(made.map(|text| Line {
                text,
                line: line.line,
            }));
        }
        out
    }

    fn substitute(&self, text: &str, values: &HashMap<String, String>) -> String {
        if !self.alternate && !text.contains('\\') {
            return text.to_string();
        }
        let mut out = String::with_capacity(text.len());
        let mut rest = text;
        let mut quoted = false;
        while let Some(c) = rest.chars().next() {
            let after = &rest[c.len_utf8()..];
            if c == '\\' {
                let (name, more) = word(after);
                if let Some(more) = after.strip_prefix("()") {
                    rest = more;
                } else if let Some(more) = after.strip_prefix('@') {
                    out.push_str(&self.count.to_string());
                    rest = more;
                } else if let Some(value) = values.get(name).filter(|_| after.starts_with(name)) {
                    out.push_str(value);
                    rest = more
                        .strip_prefix('&')
                        .filter(|_| self.alternate)
                        .unwrap_or(more);
                } else {
                    // The next character may be a `\` or a quote that this one is about.
                    let end = after.chars().next().map_or(0, char::len_utf8);
                    out.push('\\');
                    out.push_str(&after[..end]);
                    rest = &after[end..];
                }
                continue;
            }
            if self.alternate && is_word_start(c) {
                let (name, more) = word(rest);
                let joined = more.strip_prefix('&');
                match values
                    .get(name)
                    .filter(|_| !quoted || joined.is_some() || out.ends_with('&'))
                {
                    Some(value) => {
                        if out.ends_with('&') {
                            out.pop();
                        }
                        out.push_str(value);
                        rest = joined.unwrap_or(more);
                    }
                    None => {
                        out.push_str(name);
                        rest = more;
                    }
                }
                continue;
            }
            quoted ^= c == '"';
            out.push(c);
            rest = after;
        }
        out
    }

    fn repeat(
        &mut self,
        line: &Line,
        kind: &str,
        text: &str,
        body: &[Line],
    ) -> Result<End, Diagnostic> {
        if matches!(kind, ".rept" | ".rep") {
            let count = self.number(line, text)?;
            if count > MAX_LINES as i64 {
                return Err(error(line, format!("{count} times is too many")));
            }
            for _ in 0..count.max(0) {
                match self.body(line, body)? {
                    End::Reached => {}
                    End::Left => break,
                    End::Stopped => return Ok(End::Stopped),
                }
            }
            return Ok(End::Reached);
        }
        let (name, rest) = word(text);
        if name.is_empty() {
            return Err(error(line, format!("`{kind}` needs a name")));
        }
        let rest = comma(rest).trim_end();
        let mut items = Vec::new();
        if kind == ".irpc" {
            let inner = unquoted(rest);
            let quoted = inner.len() < rest.len();
            let chars = inner.chars().filter(|c| quoted || !c.is_whitespace());
            items.extend(chars.map(String::from));
        } else {
            let text = squeeze(rest, self.alternate, self.dialect);
            let mut text = text.as_str();
            while !text.is_empty() {
                let (item, more) = self.argument(line, text)?;
                items.push(item);
                text = comma(more);
            }
        }
        if items.is_empty() {
            items.push(String::new());
        }
        for item in items {
            let mut values = HashMap::from([(name.to_string(), item)]);
            let text = self.fill(body, &mut values);
            match self.body(line, &text)? {
                End::Reached => {}
                End::Left => break,
                End::Stopped => return Ok(End::Stopped),
            }
        }
        Ok(End::Reached)
    }
}

/// Drops the spaces that don't separate anything, so `a + b` is one argument and `a b` is two.
/// Characters become numbers unless `quotes` says that `'` starts a string.
fn squeeze(text: &str, quotes: bool, dialect: &Dialect) -> String {
    let separates = |c: char| is_name(c) || c == '"' || dialect.operand_chars.contains(c);
    let mut out = String::with_capacity(text.len());
    let mut at = 0;
    while let Some(c) = text[at..].chars().next() {
        if c == '"' {
            let end = at + string_end(&text[at..]);
            out.push_str(&text[at..end]);
            at = end;
        } else if c == '\'' && !quotes {
            let end = quoted(text, at);
            out.push_str(&character(&text[at..end]).to_string());
            at = end;
        } else if c.is_whitespace() {
            let rest = text[at..].trim_start();
            at = text.len() - rest.len();
            if out.ends_with(separates) && rest.starts_with(separates) {
                out.push(' ');
            }
        } else {
            out.push(c);
            at += c.len_utf8();
        }
    }
    out
}
