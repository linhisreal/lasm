pub mod blocks;
pub mod cursor;
pub mod data;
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
pub fn tidy(mut problems: Vec<lasm_ir::Diagnostic>) -> Vec<lasm_ir::Diagnostic> {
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
