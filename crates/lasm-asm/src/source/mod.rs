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

#[derive(Clone, Copy)]
pub struct Dialect {
    pub comments: &'static [&'static str],
    pub marks: &'static str,
    pub dollar_names: bool,
    pub percent_registers: bool,
    pub operand_chars: &'static str,
    pub word: i64,
    pub folds: bool,
    pub is_register: fn(&str) -> bool,
    // Asked for in two layouts, so that a distance counts only if both agree.
    pub labels: fn(&str) -> Option<HashMap<String, u32>>,
}

impl Dialect {
    fn is_symbol(&self, name: &str) -> bool {
        !name.starts_with('%') && !(self.is_register)(name)
    }
}

pub struct Source<'a> {
    pub text: Cow<'a, str>,
    lines: Vec<u32>,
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

    pub fn tokens(&self, dialect: &Dialect) -> Result<Vec<Token>, Diagnostic> {
        let mut tokens = lex(&self.text, dialect).map_err(|d| self.locate(d))?;
        for token in &mut tokens {
            token.line = self.line(token.line);
        }
        Ok(tokens)
    }
}

#[derive(Debug, Clone, PartialEq)]
struct Line {
    text: String,
    line: u32,
}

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
