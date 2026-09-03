//! Puts numbers in place of arithmetic, and of the names `.set`, `.equ` and `=` give one.

use std::cell::RefCell;
use std::collections::{BTreeSet, HashMap};

use super::expr::{Labels, Meaning, Names, Parser, Value};
use super::scan::{Parts, Piece, Tok, parts, pieces};
use super::{Dialect, Line};

const MARK: &str = ".Llasm.";

/// The label that stands for the place a line starts at.
pub(super) fn mark(at: usize) -> String {
    format!("{MARK}{at}")
}

/// `text` with each mark on the line that `new` gives for it.
pub(super) fn renumber(text: &str, new: &dyn Fn(usize) -> usize) -> String {
    let mut parts = text.split(MARK);
    let mut out = parts.next().unwrap_or("").to_string();
    for part in parts {
        let end = part
            .find(|c: char| !c.is_ascii_digit())
            .unwrap_or(part.len());
        out += &part[..end]
            .parse()
            .map_or(MARK.to_string(), |at| mark(new(at)));
        out += &part[end..];
    }
    out
}

pub(super) type Values = HashMap<String, Value>;

/// The name and the value of a `.set name, value` or `name = value`.
pub(super) fn definition<'a>(parts: &Parts<'a>) -> Option<(&'a str, &'a str)> {
    if matches!(
        parts.word.to_ascii_lowercase().as_str(),
        ".set" | ".equ" | ".equiv" | ".eqv"
    ) {
        let (name, value) = parts.rest.split_once(',')?;
        return Some((name.trim(), value));
    }
    let value = parts.rest.trim_start().strip_prefix('=')?;
    (!parts.word.is_empty()).then(|| (parts.word, value.strip_prefix('=').unwrap_or(value)))
}

/// The lines each numeric label is on.
fn numeric(lines: &[Line], dialect: &Dialect) -> HashMap<String, Vec<usize>> {
    let mut found: HashMap<String, Vec<usize>> = HashMap::new();
    for (at, line) in lines.iter().enumerate() {
        if !line.text.contains(':') {
            continue;
        }
        for name in parts(&line.text, dialect).names {
            if name.bytes().all(|b| b.is_ascii_digit()) {
                found.entry(name.to_string()).or_default().push(at);
            }
        }
    }
    found
}

/// Works out expressions, noting the lines whose place they need.
pub(super) struct Context<'a> {
    pub(super) dialect: &'a Dialect,
    pub(super) numeric: &'a HashMap<String, Vec<usize>>,
    pub(super) labels: Option<Labels>,
    pub(super) marks: RefCell<BTreeSet<usize>>,
    /// More of the program follows, so a label may be missing.
    partial: bool,
}

/// An expression in a text.
pub(super) struct Found {
    pub(super) value: Value,
    /// The piece after it.
    next: usize,
    folded: bool,
    pub(super) open: bool,
}

impl<'a> Context<'a> {
    pub(super) fn new(dialect: &'a Dialect, numeric: &'a HashMap<String, Vec<usize>>) -> Self {
        Context {
            dialect,
            numeric,
            labels: None,
            marks: RefCell::default(),
            partial: false,
        }
    }

    /// The label that `.`, `1b` or `1f` is on line `at`.
    fn place(&self, word: &str, at: usize) -> Option<String> {
        let line = if word == "." {
            at
        } else {
            let (label, direction) = word.split_at_checked(word.len() - 1)?;
            let lines = self.numeric.get(label)?;
            match direction {
                "b" => *lines.iter().rev().find(|&&l| l <= at)?,
                "f" => *lines.iter().find(|&&l| l > at)?,
                _ => return None,
            }
        };
        self.marks.borrow_mut().insert(line);
        Some(mark(line))
    }

    /// The expression that starts at piece `from`. `whole` works out a distance even where the
    /// parser takes two labels.
    pub(super) fn evaluate(
        &self,
        text: &str,
        pieces: &[Piece],
        from: usize,
        at: usize,
        whole: bool,
        value: &dyn Fn(&str) -> Option<Value>,
    ) -> Option<Found> {
        let meaning = |word: &str| {
            if !self.dialect.is_symbol(word) {
                return Meaning::Unknown;
            }
            if let Some(value) = value(word) {
                return Meaning::Value(value);
            }
            if let Some(line) = word.strip_prefix(MARK).and_then(|n| n.parse().ok()) {
                self.marks.borrow_mut().insert(line);
                return Meaning::Label(word.to_string());
            }
            self.place(word, at)
                .map_or(Meaning::Unknown, Meaning::Label)
        };
        let names = Names {
            meaning: &meaning,
            labels: self.labels.as_ref(),
            partial: self.partial,
        };
        let mut parser = Parser::new(text, pieces, from, &names, self.dialect);
        let mut value = parser.logic()?;
        if whole || value.terms.len() > 2 || value.terms.iter().any(|(n, _)| n.abs() != 1) {
            value = parser.settle(value);
        }
        Some(Found {
            value,
            next: parser.at,
            folded: parser.folded,
            open: parser.open,
        })
    }

    /// The value of all of `text`.
    pub(super) fn whole(
        &self,
        text: &str,
        at: usize,
        value: &dyn Fn(&str) -> Option<Value>,
    ) -> Option<Found> {
        let pieces = pieces(text, self.dialect);
        let found = self.evaluate(text, &pieces, 0, at, true, value)?;
        (found.next == pieces.len()).then_some(found)
    }

    /// `text` with a value in place of each expression that needs one, and whether one depends on
    /// where labels are.
    fn operands(
        &self,
        text: &str,
        at: usize,
        whole: bool,
        value: &dyn Fn(&str) -> Option<Value>,
    ) -> (Option<String>, bool) {
        let pieces = pieces(text, self.dialect);
        let mut out = String::new();
        let mut copied = 0;
        let mut open = false;
        let mut from = 0;
        while let Some(piece) = pieces.get(from) {
            let before = from.checked_sub(1).map(|b| &pieces[b]);
            let called = piece.tok == Tok::Mark("(")
                && before.is_some_and(|b| {
                    b.to == piece.from && matches!(b.tok, Tok::Word | Tok::Int(_) | Tok::Mark(")"))
                });
            let decoration = before.is_some_and(|b| b.tok == Tok::Mark("{"));
            let found = match piece.tok {
                Tok::Str | Tok::Other => None,
                _ if called || decoration => None,
                _ => self.evaluate(text, &pieces, from, at, whole, value),
            };
            let Some(found) = found else {
                from += 1;
                continue;
            };
            open |= found.open;
            if found.folded || found.open {
                out.push_str(&text[copied..piece.from]);
                if found.open {
                    // Any number will do until the labels have places.
                    out.push_str(&found.value.number.to_string());
                } else {
                    out.push_str(&found.value.text());
                }
                copied = pieces[found.next - 1].to;
            }
            from = found.next;
        }
        if copied == 0 {
            return (None, open);
        }
        out.push_str(&text[copied..]);
        (Some(out), open)
    }
}

/// The lines as text, with a label at each place that needs one.
fn text<'a>(lines: impl Iterator<Item = &'a str>, marks: &BTreeSet<usize>) -> String {
    let mut out = String::new();
    let mut count = 0;
    for (at, line) in lines.enumerate() {
        if marks.contains(&at) {
            out.push_str(&format!("{}:\n", mark(at)));
        }
        out.push_str(line);
        out.push('\n');
        count = at + 1;
    }
    for at in marks.range(count..) {
        out.push_str(&format!("{}:\n", mark(*at)));
    }
    out
}

/// Where the labels of a program are, with its sections in two places.
fn measure<'a>(
    lines: impl Iterator<Item = &'a str>,
    marks: &BTreeSet<usize>,
    dialect: &Dialect,
) -> Labels {
    let mut text = text(lines, marks);
    let Some(one) = (dialect.labels)(&text) else {
        return Labels::new();
    };
    text.push_str(".data\n.space 4096\n");
    let Some(mut two) = (dialect.labels)(&text) else {
        return Labels::new();
    };
    (one.into_iter())
        .filter_map(|(name, at)| {
            let other = two.remove(&name)?;
            Some((name, [at.into(), other.into()]))
        })
        .collect()
}

/// Whether a directive's arguments are numbers or addresses, and whether each has to be a number.
fn takes_values(word: &str) -> Option<bool> {
    let word = word.to_ascii_lowercase();
    match word.strip_prefix('.') {
        None => Some(true),
        Some(
            "byte" | "half" | "hword" | "short" | "word" | "long" | "int" | "quad" | "dword"
            | "xword" | "value" | "2byte" | "4byte" | "8byte",
        ) => Some(false),
        Some(
            "space" | "skip" | "zero" | "fill" | "align" | "balign" | "p2align" | "org" | "comm"
            | "lcomm" | "uleb128" | "sleb128",
        ) => Some(true),
        _ => None,
    }
}

/// What each line has besides its labels.
struct Shape {
    /// Where the word after the labels ends.
    head: usize,
    defines: Option<(String, String)>,
    /// It has a word such as `.set` rather than `=`.
    set: bool,
    /// `None` leaves the line alone.
    whole: Option<bool>,
}

impl Shape {
    /// The line already is a `.set` of `value`.
    fn is(&self, value: &Value) -> bool {
        (self.defines.as_ref()).is_some_and(|(_, v)| self.set && v.trim() == value.text())
    }
}

fn shape(line: &Line, dialect: &Dialect) -> Shape {
    let parts = parts(&line.text, dialect);
    let defines = definition(&parts).map(|(n, v)| (n.to_string(), v.to_string()));
    Shape {
        head: line.text.len() - parts.rest.len(),
        whole: takes_values(parts.word)
            .filter(|_| defines.is_none() && !parts.rest.trim().is_empty()),
        set: parts.word.starts_with('.') && !parts.rest.trim_start().starts_with('='),
        defines,
    }
}

/// The first value of each name, which uses before its definition get.
fn first_values(shapes: &[Shape], context: &Context) -> Values {
    let mut known = Values::new();
    if shapes.iter().all(|s| s.defines.is_none()) {
        return known;
    }
    for _ in 0..16 {
        let mut now = Values::new();
        let mut first = Values::new();
        for (at, shape) in shapes.iter().enumerate() {
            let Some((name, _)) = &shape.defines else {
                continue;
            };
            define(shape, at, context, &mut now, &known);
            if let Some(value) = now.get(name).filter(|_| !first.contains_key(name)) {
                first.insert(name.clone(), value.clone());
            }
        }
        if first == known {
            break;
        }
        known = first;
    }
    known
}

/// Gives a line's name its value, and whether that waits for the layout.
fn define(shape: &Shape, at: usize, context: &Context, now: &mut Values, first: &Values) -> bool {
    let Some((name, text)) = &shape.defines else {
        return false;
    };
    let value = |word: &str| {
        let known = now.get(word);
        known
            .or_else(|| first.get(word).filter(|_| word != name))
            .cloned()
    };
    match context.whole(text, at, &value) {
        Some(found) => {
            now.insert(name.clone(), found.value);
            found.open
        }
        None => {
            now.remove(name);
            false
        }
    }
}

/// Every line's new text, or `None` where it stays, and whether a number is still missing.
fn pass(lines: &[Line], shapes: &[Shape], context: &Context) -> (Vec<Option<String>>, bool) {
    let first = first_values(shapes, context);
    let mut count: HashMap<&str, usize> = HashMap::new();
    for (name, _) in shapes.iter().filter_map(|s| s.defines.as_ref()) {
        *count.entry(name).or_default() += 1;
    }
    let mut left = count.clone();
    let mut now = Values::new();
    let mut open = false;
    let mut out = Vec::with_capacity(lines.len());
    for (at, (line, shape)) in lines.iter().zip(shapes).enumerate() {
        if let Some((name, _)) = &shape.defines {
            open |= define(shape, at, context, &mut now, &first);
            let left = left.get_mut(name.as_str()).expect("counted above");
            *left -= 1;
            let labels = &line.text[..labels_end(line, context.dialect)];
            out.push(match now.get(name) {
                Some(value) if shape.is(value) && *left == 0 => None,
                // Only the last value stays, for the symbol table.
                _ if *left > 0 => Some(labels.to_string()),
                Some(v) if v.terms.iter().any(|(_, n)| !context.dialect.is_symbol(n)) => {
                    Some(labels.to_string())
                }
                Some(value) => Some(format!("{labels} .set {name}, {}", value.text())),
                None => None,
            });
            continue;
        }
        let Some(whole) = shape.whole else {
            out.push(None);
            continue;
        };
        let value = |word: &str| {
            let value = now.get(word).or_else(|| first.get(word))?;
            // The symbol table has a label's other name.
            let label = value.terms.iter().map(|(n, _)| n).sum::<i64>() == 1
                && value
                    .terms
                    .iter()
                    .all(|(_, n)| context.dialect.is_symbol(n));
            (!label || count[word] > 1).then(|| value.clone())
        };
        let (head, rest) = line.text.split_at(shape.head);
        let (text, waits) = context.operands(rest, at, whole, &value);
        open |= waits;
        out.push(text.map(|rest| format!("{head}{rest}")));
    }
    (out, open)
}

fn labels_end(line: &Line, dialect: &Dialect) -> usize {
    parts(&line.text, dialect).labels.len()
}

/// The new texts, after laying the program out if a number depends on it.
fn settle(lines: &[Line], context: &mut Context, always: bool) -> Vec<Option<String>> {
    let shapes: Vec<Shape> = lines.iter().map(|l| shape(l, context.dialect)).collect();
    let (mut new, open) = pass(lines, &shapes, context);
    if !open && !always {
        return new;
    }
    for _ in 0..8 {
        let texts = (new.iter().zip(lines)).map(|(n, l)| n.as_deref().unwrap_or(&l.text));
        let labels = measure(texts, &context.marks.borrow(), context.dialect);
        if context.labels.as_ref() == Some(&labels) {
            return new;
        }
        context.labels = Some(labels);
        new = pass(lines, &shapes, context).0;
    }
    context.labels = Some(Labels::new());
    pass(lines, &shapes, context).0
}

/// Where the labels are in the lines so far, and where the places of `context` are.
pub(super) fn locate(lines: &[Line], context: &mut Context) {
    if context.dialect.folds {
        context.partial = true;
        settle(lines, context, true);
        context.partial = false;
    } else {
        let texts = lines.iter().map(|l| l.text.as_str());
        let labels = measure(texts, &context.marks.borrow(), context.dialect);
        context.labels = Some(labels);
    }
}

/// If anything changed, whether that took laying the program out.
pub(super) fn fold(lines: &mut Vec<Line>, dialect: &Dialect) -> Option<bool> {
    let numeric = numeric(lines, dialect);
    let mut context = Context::new(dialect, &numeric);
    let new = settle(lines, &mut context, false);
    let measured = context.labels.is_some();
    if new.iter().all(Option::is_none) {
        return None;
    }
    let named = |text: &String| -> Vec<usize> {
        let numbers = text.split(MARK).skip(1);
        let digits = |t: &str| t.find(|c: char| !c.is_ascii_digit()).unwrap_or(t.len());
        numbers
            .filter_map(|t| t[..digits(t)].parse().ok())
            .collect()
    };
    let marks: BTreeSet<usize> = new.iter().flatten().flat_map(named).collect();
    let old = std::mem::take(lines);
    for (at, (line, text)) in old.into_iter().zip(new).enumerate() {
        if marks.contains(&at) {
            lines.push(Line {
                text: format!("{}:", mark(at)),
                line: line.line,
            });
        }
        lines.push(Line {
            text: text.unwrap_or(line.text),
            line: line.line,
        });
    }
    Some(measured)
}
