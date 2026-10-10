//! What an assembler does to its source before it looks at instructions: macros, repetition,
//! conditions, names for numbers and arithmetic.

mod data;
mod decimal;
mod expr;
mod fold;
mod macros;
mod places;
mod scan;
#[cfg(test)]
mod tests;

use std::borrow::Cow;
use std::collections::HashMap;

use lasm_ir::Diagnostic;

use crate::lex::{Token, lex};

/// How the assembly of one instruction set is written.
#[derive(Clone, Copy)]
pub struct Dialect {
    /// What starts a comment that ends with the line.
    pub comments: &'static [&'static str],
    /// The characters that are tokens of their own.
    pub marks: &'static str,
    /// `$` may be in a name.
    pub dollar_names: bool,
    /// Registers have a `%`, as in `%rax`.
    pub percent_registers: bool,
    /// What spaces separate arguments next to, besides names.
    pub operand_chars: &'static str,
    /// The bytes of a `.word`.
    pub word: i64,
    /// Put numbers in place of arithmetic and of names that stand for one.
    pub folds: bool,
    pub is_register: fn(&str) -> bool,
    /// Where the labels of a program are.
    pub labels: fn(&str) -> Option<HashMap<String, u32>>,
}

impl Dialect {
    fn is_symbol(&self, name: &str) -> bool {
        !name.starts_with('%') && !(self.is_register)(name)
    }
}

/// A program after all that, and the line each of its lines comes from.
pub struct Source<'a> {
    pub text: Cow<'a, str>,
    lines: Vec<u32>,
    /// A number in the text depends on where labels are.
    pub measured: bool,
}

impl Source<'_> {
    pub fn line(&self, line: u32) -> u32 {
        match self.lines.get((line as usize).wrapping_sub(1)) {
            Some(&from) => from,
            None => line,
        }
    }

    pub fn locate(&self, mut problem: Diagnostic) -> Diagnostic {
        problem.line = self.line(problem.line);
        problem
    }

    /// The tokens, on the lines of the source they came from.
    pub fn tokens(&self, dialect: &Dialect) -> Result<Vec<Token>, Diagnostic> {
        let mut tokens = lex(&self.text, dialect).map_err(|d| self.locate(d))?;
        for token in &mut tokens {
            token.line = self.line(token.line);
        }
        Ok(tokens)
    }
}

/// One statement.
#[derive(Debug, Clone, PartialEq)]
struct Line {
    text: String,
    line: u32,
}

/// `text` is `src` itself when there is nothing to do.
pub fn expand<'a>(src: &'a str, dialect: &Dialect) -> Result<Source<'a>, Diagnostic> {
    let (mut lines, mut changed) = macros::expand(src, dialect)?;
    let mut measured = false;
    if dialect.folds {
        let folded = fold::fold(&mut lines, dialect);
        changed |= folded.is_some();
        measured = folded == Some(true);
    }
    if !changed {
        return Ok(Source {
            text: src.into(),
            lines: Vec::new(),
            measured,
        });
    }
    let mut text = String::with_capacity(src.len());
    for line in &lines {
        text.push_str(&line.text);
        text.push('\n');
    }
    Ok(Source {
        text: text.into(),
        lines: lines.into_iter().map(|l| l.line).collect(),
        measured,
    })
}
