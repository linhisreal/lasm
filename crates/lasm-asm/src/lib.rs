pub mod blocks;
pub mod data;
pub mod labels;
pub mod prelude;
pub mod sections;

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

/// A directive argument.
#[derive(Debug, Clone, PartialEq)]
pub enum Arg {
    Expr(Expr),
    Str(Vec<u8>),
    Word(String),
    Float(f64),
    Empty,
}

/// `sym - minus + offset`, any part optional.
#[derive(Debug, Clone, Default, PartialEq)]
pub struct Expr {
    pub sym: Option<String>,
    pub minus: Option<String>,
    pub offset: i64,
}
