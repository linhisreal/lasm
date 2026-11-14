//! Arithmetic as GNU as does it: in 64 bits, with `+` and `-` binding less than `|`, and -1 for a
//! comparison that holds.

use std::collections::HashMap;

use super::Dialect;
use super::scan::{Piece, Tok};

/// Each label's address in two layouts whose sections are at different places.
pub(super) type Labels = HashMap<String, [i64; 2]>;

/// A sum: a number, and what isn't known to be one with how often it is added.
#[derive(Debug, Clone, Default, PartialEq)]
pub(super) struct Value {
    pub(super) number: i64,
    pub(super) terms: Vec<(i64, String)>,
}

impl Value {
    pub(super) fn number(number: i64) -> Self {
        Value {
            number,
            terms: Vec::new(),
        }
    }

    pub(super) fn term(name: &str) -> Self {
        Value {
            number: 0,
            terms: vec![(1, name.to_string())],
        }
    }

    fn times(mut self, by: i64) -> Self {
        self.number = self.number.wrapping_mul(by);
        for (count, _) in &mut self.terms {
            *count = count.wrapping_mul(by);
        }
        self.terms.retain(|(count, _)| *count != 0);
        self
    }

    fn plus(mut self, other: Self) -> Self {
        self.number = self.number.wrapping_add(other.number);
        for (count, name) in other.terms {
            match self.terms.iter_mut().find(|(_, n)| *n == name) {
                Some((old, _)) => *old = old.wrapping_add(count),
                None => self.terms.push((count, name)),
            }
        }
        self.terms.retain(|(count, _)| *count != 0);
        self
    }

    /// What is added comes first, as parsers expect a symbol before `-`.
    pub(super) fn text(&self) -> String {
        let mut out = String::new();
        let (added, taken): (Vec<_>, Vec<_>) = self.terms.iter().partition(|(n, _)| *n > 0);
        for (count, name) in added.into_iter().chain(taken) {
            match (count, out.is_empty()) {
                (1.., true) => {}
                (1.., false) => out.push('+'),
                _ => out.push('-'),
            }
            out.push_str(name);
            if count.unsigned_abs() != 1 {
                out.push_str(&format!("*{}", count.unsigned_abs()));
            }
        }
        match (out.is_empty(), self.number) {
            (true, n) => out.push_str(&n.to_string()),
            (false, 0) => {}
            (false, n) => out.push_str(&format!("{n:+}")),
        }
        out
    }
}

/// What a name stands for.
pub(super) enum Meaning {
    Value(Value),
    /// Another way to write a label.
    Label(String),
    Unknown,
}

pub(super) struct Names<'a> {
    pub(super) meaning: &'a dyn Fn(&str) -> Meaning,
    /// Where the labels are, once the program has been laid out.
    pub(super) labels: Option<&'a Labels>,
    /// A label that isn't there may still come.
    pub(super) partial: bool,
}

pub(super) struct Parser<'a> {
    pub(super) text: &'a str,
    pub(super) pieces: &'a [Piece],
    pub(super) at: usize,
    pub(super) names: &'a Names<'a>,
    pub(super) dialect: &'a Dialect,
    /// Something was worked out, so the text may be replaced with the value.
    pub(super) folded: bool,
    /// The value depends on where labels are, which isn't known yet.
    pub(super) open: bool,
}

impl<'a> Parser<'a> {
    pub(super) fn new(
        text: &'a str,
        pieces: &'a [Piece],
        at: usize,
        names: &'a Names<'a>,
        dialect: &'a Dialect,
    ) -> Self {
        Parser {
            text,
            pieces,
            at,
            names,
            dialect,
            folded: false,
            open: false,
        }
    }

    fn mark(&self, at: usize) -> Option<&'static str> {
        match self.pieces.get(at)?.tok {
            Tok::Mark(m) => Some(m),
            _ => None,
        }
    }

    /// The number a distance between labels is.
    pub(super) fn settle(&mut self, value: Value) -> Value {
        if value.terms.is_empty() || value.terms.iter().map(|(n, _)| n).sum::<i64>() != 0 {
            return value;
        }
        let Some(labels) = self.names.labels else {
            self.open |= (value.terms.iter()).all(|(_, name)| self.dialect.is_symbol(name));
            return value;
        };
        let mut sums = [value.number; 2];
        for (count, name) in &value.terms {
            let Some(places) = labels.get(name) else {
                self.open |= self.names.partial && self.dialect.is_symbol(name);
                return value;
            };
            for (sum, at) in sums.iter_mut().zip(places) {
                *sum = sum.wrapping_add(count.wrapping_mul(*at));
            }
        }
        // Code and data are this far apart, and other sections move between the two layouts.
        if sums[0] != sums[1] || (sums[0] - value.number).abs() >= 1 << 30 {
            return value;
        }
        self.folded = true;
        Value::number(sums[0])
    }

    fn constant(&mut self, value: Value) -> Option<i64> {
        let was = std::mem::take(&mut self.open);
        let value = self.settle(value);
        if self.open {
            return Some(0);
        }
        self.open = was;
        value.terms.is_empty().then_some(value.number)
    }

    fn primary(&mut self) -> Option<Value> {
        let piece = self.pieces.get(self.at)?.clone();
        self.at += 1;
        match piece.tok {
            Tok::Int(n) => {
                // A character, which lexers know only between two quotes.
                self.folded |= self.text[piece.from..].starts_with('\'');
                Some(Value::number(n))
            }
            Tok::Word => {
                let word = &self.text[piece.from..piece.to];
                Some(match (self.names.meaning)(word) {
                    Meaning::Value(value) => {
                        self.folded = true;
                        value
                    }
                    Meaning::Label(name) => Value::term(&name),
                    Meaning::Unknown => Value::term(word),
                })
            }
            Tok::Mark("(") => {
                let value = self.logic()?;
                (self.mark(self.at) == Some(")")).then(|| self.at += 1)?;
                self.folded |= value.terms.iter().all(|(_, n)| self.dialect.is_symbol(n));
                Some(value)
            }
            Tok::Mark("-") => Some(self.primary()?.times(-1)),
            Tok::Mark("+") => {
                self.folded = true;
                self.primary()
            }
            Tok::Mark(m @ ("~" | "!")) => {
                let value = self.primary()?;
                let n = self.constant(value)?;
                self.folded = true;
                Some(Value::number(if m == "~" { !n } else { i64::from(n == 0) }))
            }
            // A register such as `%rax`.
            Tok::Mark("%") if self.dialect.percent_registers => {
                let next = self.pieces.get(self.at)?;
                (next.from == piece.to && next.tok == Tok::Word).then_some(())?;
                self.at += 1;
                Some(Value::term(
                    &self.text[piece.from..self.pieces[self.at - 1].to],
                ))
            }
            _ => None,
        }
    }

    fn operator(&self, among: &[&'static str]) -> Option<&'static str> {
        let mark = self.mark(self.at).filter(|m| among.contains(m))?;
        let next = self.pieces.get(self.at + 1)?;
        let register = mark == "%" && self.dialect.percent_registers && next.tok == Tok::Word;
        (!register).then_some(mark)
    }

    fn binary(
        &mut self,
        among: &[&'static str],
        operand: fn(&mut Self) -> Option<Value>,
        apply: fn(&'static str, i64, i64) -> Option<i64>,
    ) -> Option<Value> {
        let mut left = operand(self)?;
        while let Some(op) = self.operator(among) {
            let back = self.at;
            self.at += 1;
            let Some(right) = operand(self) else {
                self.at = back;
                break;
            };
            left = match op {
                "+" | "-" => {
                    let bare = left.terms.is_empty() && op == "+";
                    self.folded |= (left.number != 0 || bare) && right.terms.is_empty()
                        || bare && right.terms.iter().all(|(_, n)| self.dialect.is_symbol(n));
                    left.plus(right.times(if op == "+" { 1 } else { -1 }))
                }
                "*" if left.terms.is_empty() != right.terms.is_empty() => {
                    let (sum, by) = match left.terms.is_empty() {
                        true => (right, left.number),
                        false => (left, right.number),
                    };
                    match self.settle(sum.clone()).terms.is_empty() || self.open {
                        true => Value::number(self.constant(sum)?.wrapping_mul(by)),
                        // A distance that can't be worked out.
                        false if sum.terms.len() > 1 => return None,
                        false => sum.times(by),
                    }
                }
                _ => {
                    let (a, b) = (self.constant(left)?, self.constant(right)?);
                    self.folded = true;
                    Value::number(apply(op, a, b)?)
                }
            };
        }
        Some(left)
    }

    fn product(&mut self) -> Option<Value> {
        self.binary(&["*", "/", "%", "<<", ">>"], Self::primary, |op, a, b| {
            Some(match op {
                "*" => a.wrapping_mul(b),
                "/" => a.checked_div(b)?,
                "%" => a.checked_rem(b)?,
                "<<" => a.checked_shl(b.try_into().ok()?).unwrap_or(0),
                _ => (a as u64).checked_shr(b.try_into().ok()?).unwrap_or(0) as i64,
            })
        })
    }

    fn bits(&mut self) -> Option<Value> {
        self.binary(&["|", "&", "^", "!"], Self::product, |op, a, b| {
            Some(match op {
                "|" => a | b,
                "&" => a & b,
                "^" => a ^ b,
                _ => a | !b,
            })
        })
    }

    fn sum(&mut self) -> Option<Value> {
        self.binary(&["+", "-"], Self::bits, |_, _, _| None)
    }

    fn comparison(&mut self) -> Option<Value> {
        let marks = &["==", "<>", "!=", "<", ">", ">=", "<="];
        self.binary(marks, Self::sum, |op, a, b| {
            Some(-i64::from(match op {
                "==" => a == b,
                "<>" | "!=" => a != b,
                "<" => a < b,
                ">" => a > b,
                ">=" => a >= b,
                _ => a <= b,
            }))
        })
    }

    fn all(&mut self) -> Option<Value> {
        self.binary(&["&&"], Self::comparison, |_, a, b| {
            Some(i64::from(a != 0 && b != 0))
        })
    }

    pub(super) fn logic(&mut self) -> Option<Value> {
        self.binary(&["||"], Self::all, |_, a, b| {
            Some(i64::from(a != 0 || b != 0))
        })
    }
}
