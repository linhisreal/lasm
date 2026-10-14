mod names;
mod numbers;
mod operands;
mod scalable;

use lasm_asm::cursor::Cursor;
use lasm_asm::lex::{Tok, Token};
use lasm_asm::source::{Dialect, expand};
use lasm_ir::Diagnostic;

use super::lower::data::DIALECT;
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

/// `xzr`/`wzr` and `sp`/`wsp` share encoding 31; lasm numbers them apart.
pub const ZR: u8 = 31;
pub const SP: u8 = 32;
/// The A32 `pc`, which reads as the instruction's address plus 8.
pub const PC: u8 = 33;
/// The label of the global offset table, which A32's PIC code measures from.
pub(crate) const GOT: &str = "_GLOBAL_OFFSET_TABLE_";
/// What a symbol's name ends in when it stands for its slot in the GOT.
pub(crate) const GOT_SLOT: &str = "(GOT)";

/// A general register: `n` is 0 to 30, [`ZR`] or [`SP`]; `wide` for the `x` name.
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
    /// Bytes the extend keeps and whether it sign-extends.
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

/// A `:name:` relocation operator.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Reloc {
    /// `:lo12:`, the low 12 bits of the address.
    Lo12,
    /// `:tprel_hi12:`, the 12 bits above those.
    Hi12,
    /// `:tlsgd:` and `:tlsdesc:` in `adrp`, the page of the symbol itself.
    Page,
    /// `:got:`, the page of the symbol's GOT entry.
    Got,
    /// `:got_lo12:`, the GOT entry's low 12 bits.
    GotLo12,
    /// `:lower16:`, the low half of the address, for A32 `movw`.
    Lower16,
    /// `:upper16:`, the high half, for A32 `movt`.
    Upper16,
}

/// What follows the register in `add x0, x1, x2, lsl #3` or `[x1, w2, sxtw #2]`.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Modifier {
    Shift(Shift, u8),
    Extend(Extend, u8),
    /// `msl #8`: a left shift that fills with ones, on vector immediates.
    Msl(u8),
    /// A32 `lsl r3`: a shift by a register's low byte.
    ShiftReg(Shift, Gpr),
    /// A32 `rrx`: a right rotate by one through the carry flag.
    Rrx,
    /// SVE `mul #3` on a count of lanes.
    Mul(u8),
}

#[derive(Debug, Clone, PartialEq)]
pub enum Offset {
    Imm(i64),
    Reloc(Reloc, String, i64),
    Reg(Gpr, Option<Modifier>),
    /// A32 `[r0, -r1]`: a subtracted index register.
    Sub(Gpr, Option<Modifier>),
    /// A32 `[r0:64]`: a promise that the address is aligned, in bits.
    Aligned(u16),
    /// SVE `#1, mul vl`: whole registers, not bytes.
    Vectors(i64),
    /// SVE `z1.d, lsl #3`: an index for each lane.
    Lanes(Vreg, Option<Modifier>),
}

/// How an instruction names a SIMD and floating-point register.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Form {
    /// `b0`, `h0`, `s0`, `d0`, `q0`: the low bytes as one scalar.
    Scalar(u8),
    /// `v0.4s`: lanes and the bytes of each.
    Lanes(u8, u8),
    /// `v0.s[1]`: one lane, by its bytes and index.
    Element(u8, u8),
    /// Every other lane from the first or second, by their bytes: what SVE's `b` and `t` read.
    Alternate(u8, u8),
}

/// A SIMD and floating-point register `v0`–`v31` in one of its forms.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Vreg {
    pub n: u8,
    pub form: Form,
}

/// Set in `Vreg::n` for the upper half of a register, an odd A32 `dN` split into lanes.
pub(crate) const UPPER: u8 = 0x80;

impl Vreg {
    /// The bytes the form covers.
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
    /// `[base, offset]`, with `!` for pre-index; a post-index offset is the next operand.
    Mem {
        base: Gpr,
        offset: Offset,
        pre: bool,
    },
    /// `=value`, which `ldr` turns into a load of the constant.
    Literal(Box<Operand>),
    /// `{ v0.4s, v1.4s }`, or `{ v0.s, v1.s }[1]` with each register an element.
    List(Vec<Vreg>),
    /// A32's `d0[1]`: a lane whose size the mnemonic gives.
    Lane(Vreg, u8),
    /// A32's `{d0[1], d1[1]}`, or `{d0[], d1[]}` for every lane.
    LaneList(Vec<Vreg>, Option<u8>),
    /// An A32 register list such as `{r4-r7, lr}`, in register order.
    Regs(Vec<Gpr>),
    /// An A32 base register with `!`, which `ldm` and `stm` update.
    Writeback(Gpr),
    /// An A32 subtracted post-index register, `-r1`.
    Neg(Gpr),
    /// An SVE register: `z0.s`, `z0.s[1]` or, as a 16-byte scalar, `z0`. It is `v0`'s own bytes.
    Scalable(Vreg),
    /// `{ z0.s - z3.s }`
    Scalables(Vec<Vreg>),
    /// `z0[3]`: a part of a register whose size the instruction gives.
    Part(u8, u8),
    Predicate(Preg),
    /// `{ p0.s, p1.s }`
    Predicates([Preg; 2]),
    Counter(Counter),
    Table(Table),
    /// `[z0.d, #8]`: an address for each lane.
    Scattered(Vreg, Offset),
    Tile(Tile),
    /// `{ za0.s, za1.s }`, or one slice of a tile.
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

/// The program, and whether it counts on its code being laid out as an assembler would.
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

/// A directive whose size isn't a number yet.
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

/// Where the offsets of a module's thread-local variables count from, which is 0 here.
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

/// The value of a whole constant expression.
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
    /// The instruction takes a symbol, so `z0` alone may be one.
    named: bool,
    /// The operand is a part of a TLS descriptor.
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
            let named = matches!(directive, "globl" | "global" | "weak" | "arch" | "cpu");
            let mut args = Vec::new();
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
            let (mut args, cols) = self.list(Self::arg)?;
            if DIALECT.widths.iter().any(|(w, _)| *w == name) {
                for arg in &mut args {
                    if let Arg::Word(sym) = arg {
                        *arg = Arg::Expr(Expr {
                            sym: Some(std::mem::take(sym)),
                            ..Expr::default()
                        });
                    }
                }
            }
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
            let mnemonic = self.mnemonic(&name);
            // `adrp x8, fp` and `bl lr` name symbols that share a register's other name.
            if self.named
                && let Some(Operand::Reg(_)) = operands.last()
                && let [
                    ..,
                    Token {
                        tok: Tok::Ident(last),
                        ..
                    },
                    _,
                ] = self.at.taken()
                && matches!(last.as_str(), "fp" | "lr" | "ip" | "sl" | "sb")
            {
                let symbol = Operand::Sym(last.clone(), 0);
                operands.pop();
                operands.push(symbol);
            }
            // The braces around a single register may be left out.
            if let Some(Operand::Scalable(v)) = operands.first()
                && ["ld1", "ldff1", "ldnf1", "ldnt1", "st1", "stnt1"]
                    .iter()
                    .any(|start| mnemonic.starts_with(start))
            {
                operands[0] = Operand::Scalables(vec![*v]);
            }
            // A descriptor's function turns the variable's address into its offset, the same here.
            let resolves = self.descriptor && mnemonic == "ldr"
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

    // A directive argument: a string, a float, or `sym - minus + offset` in any order of terms.
    fn arg(&mut self) -> Result<Arg, Diagnostic> {
        match &self.at.peek().tok {
            Tok::Str(bytes) => {
                self.at.pos += 1;
                return Ok(Arg::Str(bytes.to_vec()));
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
        let expr = self.symbolic()?;
        if let Some(name) = &expr.sym
            && expr.minus.is_none()
            && (register(name).is_some() || vector_register(name).is_some())
        {
            return Ok(Arg::Word(name.clone()));
        }
        Ok(Arg::Expr(expr))
    }

    // `sym - minus + offset`, or that in parentheses and shifted right.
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
                    expr.offset = expr.offset.wrapping_add(self.bits()?.wrapping_mul(sign))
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
                    *slot = Some(name.to_string());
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

    // What follows `name` in `name(GOT)`: an A32 relocation, as an expression on the GOT's labels.
    fn relocated(&mut self, expr: &mut Expr) -> Result<(), Diagnostic> {
        let (at, name) = (self.at.pos + 1, expr.sym.clone().unwrap_or_default());
        let kind = match self.at.peek_at(1) {
            Some(Tok::Ident(kind)) => kind.to_ascii_uppercase(),
            _ => String::new(),
        };
        self.at.pos += 2;
        self.at.expect(Tok::RParen, "`)`")?;
        let slot = Some(format!("{name}{GOT_SLOT}"));
        let table = Some(GOT.to_string());
        (expr.sym, expr.minus) = match kind.as_str() {
            "PLT" | "TARGET1" | "TPOFF" | "TLSLDO" => return Ok(()),
            "GOT" => (slot, table),
            "GOTOFF" => (expr.sym.take(), table),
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

    // GNU `as` also takes A64's `b.ne` as `bne`; `bic` and the rest are not conditions.
    fn mnemonic(&self, name: &str) -> String {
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
