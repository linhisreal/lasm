use std::collections::HashMap;

use lasm_ir::{Addr, Diagnostic};

pub mod blocks;
pub mod cursor;
pub mod data;
pub mod image;
pub mod labels;
pub mod lex;
pub mod near;
pub mod place;
pub mod prelude;
pub mod sections;
pub mod source;

/// One line of assembly: a label, a directive or an instruction of type `I`.
#[derive(Debug, Clone, PartialEq)]
pub struct Item<I> {
    pub line: u32,
    pub col: u32,
    pub kind: ItemKind<I>,
    /// The column each instruction operand starts at, in stored order.
    pub operand_cols: Vec<u32>,
}

impl<I> Item<I> {
    pub fn error(&self, message: impl Into<String>) -> Diagnostic {
        Diagnostic::new(self.line, self.col, message)
    }

    /// An error at the operand at `index`, or at the start of the line if it has none there.
    pub fn error_at(&self, index: usize, message: impl Into<String>) -> Diagnostic {
        let col = self.operand_cols.get(index).copied().unwrap_or(self.col);
        Diagnostic::new(self.line, col, message)
    }
}

#[derive(Debug, Clone, PartialEq)]
pub enum ItemKind<I> {
    Label(String),
    /// `name` keeps its leading dot.
    Directive {
        name: String,
        args: Vec<Arg>,
    },
    Instr(I),
}

#[derive(Debug, Clone, PartialEq)]
pub enum Arg {
    Expr(Expr),
    Str(Vec<u8>),
    Word(String),
    Float(f64),
    Empty,
}

/// `(sym - minus + offset) >> shift`, any part optional.
#[derive(Debug, Clone, Default, PartialEq)]
pub struct Expr {
    pub sym: Option<String>,
    pub minus: Option<String>,
    pub offset: i64,
    pub shift: u32,
}

impl Expr {
    /// `sym - minus + offset`, or the name in it that `symbols` doesn't have.
    pub fn sum(&self, symbols: &HashMap<String, Addr>) -> Result<i64, &str> {
        let address = |name| symbols.get(name).map(|&at| i64::from(at));
        let mut sum = self.offset;
        if let Some(name) = &self.sym {
            sum = sum.wrapping_add(address(name).ok_or(name.as_str())?);
        }
        if let Some(name) = &self.minus {
            sum = sum.wrapping_sub(address(name).ok_or(name.as_str())?);
        }
        Ok(sum)
    }

    pub fn value(&self, symbols: &HashMap<String, Addr>) -> Result<i64, &str> {
        Ok(self.sum(symbols)? >> self.shift)
    }
}

/// The symbols a directive names, each with the number added to it.
pub fn named(args: &[Arg]) -> impl Iterator<Item = (&String, i64)> {
    args.iter().filter_map(|arg| match arg {
        Arg::Expr(e) => Some((e.sym.as_ref()?, e.offset)),
        _ => None,
    })
}

/// Unwraps `result`, or pushes its error onto `problems` and goes on to the next loop turn.
#[macro_export]
macro_rules! or_next {
    ($problems:expr, $result:expr) => {
        match $result {
            Ok(value) => value,
            Err(problem) => {
                $problems.push(problem);
                continue;
            }
        }
    };
}

/// Puts `problems` in source order, prelude (line 0) last, drops repeats and keeps at most `MAX_PROBLEMS`.
pub fn tidy(mut problems: Vec<Diagnostic>) -> Vec<Diagnostic> {
    problems.sort_by(|a, b| {
        (a.line.wrapping_sub(1), a.col, &a.message).cmp(&(
            b.line.wrapping_sub(1),
            b.col,
            &b.message,
        ))
    });
    problems.dedup();
    problems.truncate(lasm_ir::MAX_PROBLEMS);
    problems
}
