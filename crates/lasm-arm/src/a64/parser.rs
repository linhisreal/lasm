mod names;
mod numbers;
mod operands;
mod scalable;

use lasm_asm::cursor::Cursor;
use lasm_asm::lex::{Tok, Token};
use lasm_asm::source::{Dialect, expand};
use lasm_ir::Diagnostic;

use crate::common::Isa;
use crate::common::cond::Cond;
use names::{lane_bytes, vector_register};

pub use lasm_asm::{Arg, Expr};
pub use names::{a32_register, register};
pub use scalable::{Counter, CounterUse, Preg, Slice, Table, Tile, Use};

pub type Item = lasm_asm::Item<Instruction>;
pub type ItemKind = lasm_asm::ItemKind<Instruction>;

#[derive(Debug, Clone, PartialEq)]
pub struct Instruction {
    pub mnemonic: String,
    pub operands: Vec<Operand>,
}

// `xzr` and `sp` share encoding 31; lasm numbers them apart.
pub const ZR: u8 = 31;
pub const SP: u8 = 32;
// Reads as the instruction's address plus 8.
pub const PC: u8 = 33;
pub(crate) const GOT: &str = "_GLOBAL_OFFSET_TABLE_";
pub(crate) const GOT_SLOT: &str = "(GOT)";

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Gpr {
    pub n: u8,
    pub wide: bool,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Shift {
    Lsl,
    Lsr,
    Asr,
    Ror,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Extend {
    Uxtb,
    Uxth,
    Uxtw,
    Uxtx,
    Sxtb,
    Sxth,
    Sxtw,
    Sxtx,
}

impl Extend {
    pub fn width(self) -> (u8, bool) {
        match self {
            Extend::Uxtb => (1, false),
            Extend::Uxth => (2, false),
            Extend::Uxtw => (4, false),
            Extend::Uxtx => (8, false),
            Extend::Sxtb => (1, true),
            Extend::Sxth => (2, true),
            Extend::Sxtw => (4, true),
            Extend::Sxtx => (8, true),
        }
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Reloc {
    Lo12,
    Hi12,
    Page,
    Got,
    GotLo12,
    Lower16,
    Upper16,
    // 16 bits of an address, from the lowest part up.
    Part(u8),
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Modifier {
    Shift(Shift, u8),
    Extend(Extend, u8),
    // `msl #8`: shifts in ones.
    Msl(u8),
    ShiftReg(Shift, Gpr),
    Rrx,
    Mul(u8),
}

#[derive(Debug, Clone, PartialEq)]
pub enum Offset {
    Imm(i64),
    Reloc(Reloc, String, i64),
    Reg(Gpr, Option<Modifier>),
    Sub(Gpr, Option<Modifier>),
    Aligned(u16),
    Vectors(i64),
    Lanes(Vreg, Option<Modifier>),
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Form {
    // `b0`, `h0`, `s0`, `d0`, `q0`
    Scalar(u8),
    Lanes(u8, u8),
    Element(u8, u8),
    Alternate(u8, u8),
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Vreg {
    pub n: u8,
    pub form: Form,
}

// Set in `Vreg::n` for the upper half of a register, an odd A32 `dN` split into lanes.
pub(crate) const UPPER: u8 = 0x80;

impl Vreg {
    pub fn bytes(self) -> u8 {
        match self.form {
            Form::Scalar(b) | Form::Element(b, _) => b,
            Form::Lanes(count, b) => count * b,
            Form::Alternate(..) => 16,
        }
    }
}

#[derive(Debug, Clone, PartialEq)]
pub enum Operand {
    Reg(Gpr),
    Vector(Vreg),
    Imm(i64),
    Float(f64),
    Sym(String, i64),
    Reloc(Reloc, String, i64),
    Modifier(Modifier),
    // A post-index offset is the next operand.
    Mem {
        base: Gpr,
        offset: Offset,
        pre: bool,
    },
    Literal(Box<Operand>),
    List(Vec<Vreg>),
    // `d0[1]`: the mnemonic gives the lane's size.
    Lane(Vreg, u8),
    // `{d0[1], d1[1]}`, or `None` for `{d0[], d1[]}`.
    LaneList(Vec<Vreg>, Option<u8>),
    Regs(Vec<Gpr>),
    Writeback(Gpr),
    Neg(Gpr),
    Scalable(Vreg),
    Scalables(Vec<Vreg>),
    // `z0[3]`: the instruction gives the part's size.
    Part(u8, u8),
    Predicate(Preg),
    Predicates([Preg; 2]),
    Counter(Counter),
    Table(Table),
    Scattered(Vreg, Offset),
    Tile(Tile),
    Tiles(Vec<Tile>),
    Str(Vec<u8>),
}

pub fn parse(src: &str) -> Result<Vec<Item>, Diagnostic> {
    parse_as(src, Isa::A64)
}

pub(crate) fn parse_as(src: &str, isa: Isa) -> Result<Vec<Item>, Diagnostic> {
    Ok(parse_sized(src, isa)?.0)
}

const A64: Dialect = Dialect {
    comments: &["//"],
    marks: ",:[]{}()!#+-*/=|&^~<>",
    dollar_names: true,
    percent_registers: false,
    operand_chars: "",
    word: 4,
    folds: false,
    is_register: |name| register(name).is_some() || vector_register(name).is_some(),
    labels: |text| super::constants::label_addresses(text, Isa::A64),
};

const A32: Dialect = Dialect {
    comments: &["//", "@"],
    operand_chars: "[]{}",
    is_register: |name| a32_register(name).is_some() || vector_register(name).is_some(),
    labels: |text| super::constants::label_addresses(text, Isa::A32),
    ..A64
};

pub(super) fn dialect(isa: Isa) -> &'static Dialect {
    match isa {
        Isa::A64 => &A64,
        Isa::A32 => &A32,
    }
}

pub(crate) fn parse_sized(src: &str, isa: Isa) -> Result<(Vec<Item>, bool), Diagnostic> {
    let dialect = dialect(isa);
    match parse_source(src, isa, dialect) {
        Ok((items, sized)) if !items.iter().any(needs_size) => Ok((items, sized)),
        // Arithmetic such as `(end - start) * 2` or `a % b` is worked out first.
        _ => parse_source(
            src,
            isa,
            &Dialect {
                folds: true,
                ..*dialect
            },
        ),
    }
}

fn parse_source(src: &str, isa: Isa, dialect: &Dialect) -> Result<(Vec<Item>, bool), Diagnostic> {
    let source = expand(src, dialect)?;
    let (tokens, sized) = super::constants::resolve(source.tokens(dialect)?, isa);
    let sized = sized || isa == Isa::A32 && source.measured;
    Ok((parse_tokens(&tokens, isa)?, sized))
}

fn needs_size(item: &Item) -> bool {
    let ItemKind::Directive { name, args } = &item.kind else {
        return false;
    };
    matches!(
        name.as_str(),
        ".skip" | ".space" | ".zero" | ".fill" | ".uleb128" | ".sleb128"
    ) && args
        .iter()
        .any(|a| matches!(a, Arg::Expr(e) if e.sym.is_some()))
}

pub(crate) fn parse_tokens(tokens: &[Token], isa: Isa) -> Result<Vec<Item>, Diagnostic> {
    let mut parser = Parser {
        at: Cursor::new(tokens),
        isa,
        named: false,
        descriptor: false,
    };
    let mut items = Vec::new();
    let names_module = |t: &Token| matches!(&t.tok, Tok::Ident(n) if n == MODULE || n.to_ascii_lowercase().starts_with("tlsldm"));
    if tokens.iter().any(names_module) {
        items.push(module_base());
    }
    while !parser.at.at_end() {
        parser.statement(&mut items)?;
    }
    crate::disasm::expand(items, isa)
}

const MODULE: &str = "_TLS_MODULE_BASE_";

fn module_base() -> Item {
    let value = |sym: Option<&str>| {
        Arg::Expr(Expr {
            sym: sym.map(str::to_string),
            ..Expr::default()
        })
    };
    Item {
        line: 0,
        col: 0,
        kind: ItemKind::Directive {
            name: ".set".into(),
            args: vec![value(Some(MODULE)), value(None)],
        },
        operand_cols: Vec::new(),
    }
}

pub(crate) fn number(mut tokens: Vec<Token>, isa: Isa) -> Option<i64> {
    let last = tokens.last()?.clone();
    tokens.push(Token {
        tok: Tok::End,
        ..last
    });
    let mut parser = Parser {
        at: Cursor::new(&tokens),
        isa,
        named: false,
        descriptor: false,
    };
    let value = parser.number().ok()?;
    (parser.at.rest().len() == 1).then_some(value)
}

// Directives whose arguments lasm never reads, so their syntax doesn't matter.
const SKIPPED: &[&str] = &[
    "size",
    "type",
    "file",
    "ident",
    "addrsig",
    "addrsig_sym",
    "loc",
    "globl",
    "global",
    "extern",
    "local",
    "weak",
    "hidden",
    "protected",
    "internal",
    "arch",
    "arch_extension",
    "cpu",
    "variant_pcs",
    "build_version",
    "aeabi_subsection",
    "aeabi_attribute",
    "syntax",
    "arm",
    "thumb",
    "thumb_func",
    "fpu",
    "fnstart",
    "fnend",
    "save",
    "vsave",
    "setfp",
    "pad",
    "movsp",
    "cantunwind",
    "personality",
    "personalityindex",
    "tlsdesccall",
    "handlerdata",
    "object_arch",
];

fn takes_symbol(mnemonic: &str) -> bool {
    matches!(
        mnemonic.to_ascii_lowercase().as_str(),
        "b" | "bl" | "cbz" | "cbnz" | "tbz" | "tbnz" | "adr" | "adrp"
    ) || mnemonic.starts_with("b.")
        || mnemonic
            .strip_prefix('b')
            .is_some_and(|c| Cond::parse(c).is_some())
}

struct Parser<'a> {
    at: Cursor<'a>,
    isa: Isa,
    named: bool,
    descriptor: bool,
}

impl Parser<'_> {
    fn register(&self, name: &str) -> Option<Gpr> {
        match self.isa {
            Isa::A64 => register(name),
            Isa::A32 => a32_register(name),
        }
    }

    fn register_at(&self, offset: usize) -> Option<Gpr> {
        match self.at.peek_at(offset) {
            Some(Tok::Ident(name)) => self.register(name),
            _ => None,
        }
    }

    fn statement(&mut self, items: &mut Vec<Item>) -> Result<(), Diagnostic> {
        self.at.labels(items);
        let Some((token, name)) = self.at.word()? else {
            return Ok(());
        };
        if let Some(directive) = name.strip_prefix('.')
            && (SKIPPED.contains(&directive) || directive.starts_with("cfi_"))
        {
            // Only the names matter: a branch to a global symbol is always long, for one.
            let named = matches!(
                directive,
                "globl" | "global" | "weak" | "type" | "arch" | "cpu"
            );
            let mut args = Vec::new();
            if lasm_asm::unwind::reads_args(&name) {
                args.push(Arg::Word(self.at.words()));
            }
            loop {
                match &self.at.take().tok {
                    Tok::End => break,
                    Tok::Ident(word) if named => args.push(Arg::Word(word.clone())),
                    _ => {}
                }
            }
            items.push(Item {
                line: token.line,
                col: token.col,
                kind: ItemKind::Directive { name, args },
                operand_cols: Vec::new(),
            });
            return Ok(());
        }
        let kind = if name.starts_with('.') {
            let (args, cols) = self.list(Self::arg)?;
            items.push(Item {
                line: token.line,
                col: token.col,
                kind: ItemKind::Directive { name, args },
                operand_cols: cols,
            });
            return Ok(());
        } else {
            self.named = takes_symbol(&name);
            self.descriptor = false;
            let (mut operands, cols) = self.list(Self::operand)?;
            let mut mnemonic = self.mnemonic(&name);
            // The braces around a single register may be left out.
            if let Some(Operand::Scalable(v)) = operands.first()
                && ["ld1", "ldff1", "ldnf1", "ldnt1", "st1", "stnt1"]
                    .iter()
                    .any(|start| mnemonic.starts_with(start))
            {
                operands[0] = Operand::Scalables(vec![*v]);
            }
            // One register needs no braces.
            if self.isa == Isa::A32
                && matches!(
                    mnemonic.as_bytes(),
                    [b'v', b'l' | b's', b'd' | b't', b'1'..=b'4', b'.', ..]
                )
            {
                match operands.first() {
                    Some(Operand::Vector(v)) if v.bytes() == 8 => {
                        operands[0] = Operand::List(vec![*v]);
                    }
                    Some(Operand::Lane(v, lane)) => {
                        operands[0] = Operand::LaneList(vec![*v], Some(*lane));
                    }
                    _ => {}
                }
            }
            // The upper half is cleared by any write to the lower.
            if let ("uxtw", Isa::A64, [Operand::Reg(to), Operand::Reg(_)]) =
                (mnemonic.as_str(), self.isa, &mut operands[..])
            {
                to.wide = false;
                mnemonic = "mov".into();
            }
            // A descriptor's function turns the variable's address into its offset, the same here.
            let resolves = self.descriptor && matches!(mnemonic.as_str(), "ldr" | "bl")
                || mnemonic == "blr"
                    && matches!(items.last(), Some(Item { kind: ItemKind::Directive { name, .. }, .. })
                        if name == ".tlsdesccall");
            if resolves {
                let nop = Instruction {
                    mnemonic: "nop".into(),
                    operands: Vec::new(),
                };
                (ItemKind::Instr(nop), Vec::new())
            } else {
                (ItemKind::Instr(Instruction { mnemonic, operands }), cols)
            }
        };
        items.push(Item {
            line: token.line,
            col: token.col,
            kind: kind.0,
            operand_cols: kind.1,
        });
        Ok(())
    }

    fn list<T>(
        &mut self,
        one: fn(&mut Self) -> Result<T, Diagnostic>,
    ) -> Result<(Vec<T>, Vec<u32>), Diagnostic> {
        let mut values = Vec::new();
        let mut cols = Vec::new();
        if self.at.eat(&Tok::End) {
            return Ok((values, cols));
        }
        loop {
            cols.push(self.at.peek().col);
            values.push(one(self)?);
            match self.at.take().tok {
                Tok::Comma => continue,
                Tok::End => return Ok((values, cols)),
                _ => {
                    self.at.pos -= 1;
                    return Err(self.at.error("expected `,` or end of line"));
                }
            }
        }
    }

    fn arg(&mut self) -> Result<Arg, Diagnostic> {
        match &self.at.peek().tok {
            Tok::Str(bytes) => {
                self.at.pos += 1;
                return Ok(Arg::Str(bytes.clone()));
            }
            Tok::Float(value) => {
                self.at.pos += 1;
                return Ok(Arg::Float(*value));
            }
            Tok::Minus if matches!(self.at.peek_at(1), Some(Tok::Float(_))) => {
                self.at.pos += 1;
                let Tok::Float(value) = self.at.take().tok else {
                    unreachable!()
                };
                return Ok(Arg::Float(-value));
            }
            Tok::Comma | Tok::End => return Ok(Arg::Empty),
            _ => {}
        }
        self.symbolic().map(Arg::Expr)
    }

    fn symbolic(&mut self) -> Result<Expr, Diagnostic> {
        let start = self.at.peek().clone();
        let bad = || {
            Diagnostic::new(
                start.line,
                start.col,
                "expected a number, a symbol or `a - b`",
            )
        };
        let mut expr = Expr::default();
        let mut sign = 1;
        match self.at.peek().tok {
            Tok::Minus => {
                sign = -1;
                self.at.pos += 1;
            }
            Tok::Plus => self.at.pos += 1,
            _ => {}
        }
        loop {
            match &self.at.peek().tok {
                Tok::LParen
                    if expr == Expr::default()
                        && sign == 1
                        && !matches!(self.at.peek_at(1), Some(Tok::Int(_) | Tok::LParen)) =>
                {
                    self.at.pos += 1;
                    expr = self.symbolic()?;
                    self.at.expect(Tok::RParen, "`)`")?;
                    if self.at.eat(&Tok::Shr) {
                        expr.shift = self.factor()? as u32;
                        return Ok(expr);
                    }
                    // Thumb's branch tables hold distances in halfwords.
                    if self.at.peek().tok == Tok::Slash
                        && matches!(self.at.peek_at(1), Some(Tok::Int(2)))
                        && expr.minus.is_some()
                    {
                        self.at.pos += 2;
                        expr.shift = 1;
                        return Ok(expr);
                    }
                }
                Tok::LParen
                    if sign == -1
                        && expr.minus.is_none()
                        && !matches!(self.at.peek_at(1), Some(Tok::Int(_) | Tok::LParen)) =>
                {
                    self.at.pos += 1;
                    let inner = self.symbolic()?;
                    self.at.expect(Tok::RParen, "`)`")?;
                    if inner.shift != 0 || inner.minus.is_some() && expr.sym.is_some() {
                        return Err(bad());
                    }
                    expr.minus = inner.sym;
                    expr.sym = expr.sym.or(inner.minus);
                    expr.offset = expr.offset.wrapping_sub(inner.offset);
                }
                Tok::Int(_) | Tok::Tilde | Tok::LParen => {
                    expr.offset = expr.offset.wrapping_add(self.bits()?.wrapping_mul(sign));
                }
                Tok::Ident(name) => {
                    self.at.pos += 1;
                    let slot = if sign == 1 {
                        &mut expr.sym
                    } else {
                        &mut expr.minus
                    };
                    if slot.is_some() {
                        return Err(bad());
                    }
                    *slot = Some(name.clone());
                    if sign == 1 && self.isa == Isa::A32 && self.at.peek().tok == Tok::LParen {
                        self.relocated(&mut expr)?;
                    }
                }
                _ => return Err(bad()),
            }
            match self.at.peek().tok {
                Tok::Plus => sign = 1,
                Tok::Minus => sign = -1,
                _ => break,
            }
            self.at.pos += 1;
        }
        Ok(expr)
    }

    fn relocated(&mut self, expr: &mut Expr) -> Result<(), Diagnostic> {
        let (at, name) = (self.at.pos + 1, expr.sym.clone().unwrap_or_default());
        let kind = match self.at.peek_at(1) {
            Some(Tok::Ident(kind)) => kind.to_ascii_uppercase(),
            _ => String::new(),
        };
        self.at.pos += 2;
        self.at.expect(Tok::RParen, "`)`")?;
        if kind == "TLSDESC" {
            // The descriptor's call then has nothing left to work out.
            self.at.pos += self
                .at
                .rest()
                .iter()
                .position(|t| t.tok == Tok::End)
                .unwrap_or(0);
            return Ok(());
        }
        let slot = Some(format!("{name}{GOT_SLOT}"));
        let table = Some(GOT.to_string());
        (expr.sym, expr.minus) = match kind.as_str() {
            "PLT" | "TARGET1" | "TPOFF" | "TLSLDO" => return Ok(()),
            "GOT" => (slot, table),
            "GOTOFF" => (expr.sym.take(), table),
            "TARGET2" => (slot, Some(".".into())),
            "GOT_PREL" | "GOTTPOFF" | "TLSGD" | "TLSLDM" => {
                let slot = match kind.as_str() {
                    "TLSGD" => Some(name),
                    "TLSLDM" => Some(MODULE.into()),
                    _ => slot,
                };
                let tokens = self.at.rest().iter().map(|t| &t.tok);
                // Clang's `-((.LPC0+8)-.Ltmp0)`, where `.Ltmp0` is this very line.
                let addend: Vec<&Tok> = tokens.take(11).collect();
                match addend.as_slice() {
                    [
                        Tok::Minus,
                        Tok::LParen,
                        Tok::LParen,
                        Tok::Ident(pc),
                        Tok::Plus,
                        Tok::Int(ahead),
                        Tok::RParen,
                        Tok::Minus,
                        Tok::Ident(here),
                        Tok::RParen,
                        Tok::End,
                    ] if self.last_label() == Some(here) => {
                        expr.offset = expr.offset.wrapping_sub(*ahead);
                        let pc = pc.clone();
                        self.at.pos += 10;
                        (slot, Some(pc))
                    }
                    // The same once worked out.
                    [
                        Tok::Plus,
                        Tok::Ident(here),
                        Tok::Minus,
                        Tok::Ident(pc),
                        Tok::Minus,
                        Tok::Int(ahead),
                        Tok::End,
                        ..,
                    ] if self.last_label() == Some(here) => {
                        expr.offset = expr.offset.wrapping_sub(*ahead);
                        let pc = pc.clone();
                        self.at.pos += 6;
                        (slot, Some(pc))
                    }
                    // GCC's `+ (. - .LPIC0 - 8)`.
                    [
                        Tok::Plus,
                        Tok::LParen,
                        Tok::Ident(here),
                        Tok::Minus,
                        Tok::Ident(pc),
                        Tok::Minus,
                        Tok::Int(ahead),
                        Tok::RParen,
                        Tok::End,
                        ..,
                    ] if here == "." => {
                        expr.offset = expr.offset.wrapping_sub(*ahead);
                        let pc = pc.clone();
                        self.at.pos += 8;
                        (slot, Some(pc))
                    }
                    _ => (slot, Some(".".into())),
                }
            }
            _ => {
                self.at.pos = at;
                return Err(self
                    .at
                    .error(format!("relocation `({kind})` is not supported")));
            }
        };
        Ok(())
    }

    fn last_label(&self) -> Option<&String> {
        let taken = self.at.taken();
        let colon = taken.iter().rposition(|t| t.tok == Tok::Colon)?;
        match &taken.get(colon.checked_sub(1)?)?.tok {
            Tok::Ident(name) => Some(name),
            _ => None,
        }
    }

    fn mnemonic(&self, name: &str) -> String {
        // GNU `as` also takes `b.ne` as `bne`; `bic` and the rest are not conditions.
        let name = name.to_ascii_lowercase();
        match name.strip_prefix('b') {
            Some(cond) if self.isa == Isa::A64 && Cond::parse(cond).is_some() => {
                format!("b.{cond}")
            }
            _ => name,
        }
    }
}

#[cfg(test)]
mod tests;
