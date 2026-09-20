mod scalable;

use lasm_asm::source::{Dialect, expand};
use lasm_ir::Diagnostic;

use super::lexer::{Tok, Token, lex};
use super::lower::data::DIALECT;
use crate::common::Isa;
use crate::common::cond::Cond;

pub use lasm_asm::{Arg, Expr};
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

/// The program, and whether it counts on its code being laid out as an assembler would.
pub(crate) fn parse_sized(src: &str, isa: Isa) -> Result<(Vec<Item>, bool), Diagnostic> {
    let dialect = if isa == Isa::A32 { A32 } else { A64 };
    match parse_source(src, isa, &dialect) {
        Ok((items, sized)) if !items.iter().any(needs_size) => Ok((items, sized)),
        // Arithmetic such as `(end - start) * 2` or `a % b` is worked out first.
        _ => parse_source(
            src,
            isa,
            &Dialect {
                folds: true,
                ..dialect
            },
        ),
    }
}

fn parse_source(src: &str, isa: Isa, dialect: &Dialect) -> Result<(Vec<Item>, bool), Diagnostic> {
    let source = expand(src, dialect)?;
    let mut tokens = lex(&source.text, isa == Isa::A32).map_err(|d| source.locate(d))?;
    for token in &mut tokens {
        token.line = source.line(token.line);
    }
    let (tokens, sized) = super::constants::resolve(tokens, isa);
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
        tokens,
        pos: 0,
        isa,
        named: false,
        descriptor: false,
    };
    let mut items = Vec::new();
    let names_module = |t: &Token| matches!(&t.tok, Tok::Ident(n) if n == MODULE || n.to_ascii_lowercase().starts_with("tlsldm"));
    if tokens.iter().any(names_module) {
        items.push(module_base());
    }
    while parser.pos < tokens.len() {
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
        tokens: &tokens,
        pos: 0,
        isa,
        named: false,
        descriptor: false,
    };
    let value = parser.number().ok()?;
    (parser.pos + 1 == tokens.len()).then_some(value)
}

pub fn register(name: &str) -> Option<Gpr> {
    let lower = name.to_ascii_lowercase();
    let fixed = |n, wide| Some(Gpr { n, wide });
    match lower.as_str() {
        "sp" => return fixed(SP, true),
        "wsp" => return fixed(SP, false),
        "xzr" => return fixed(ZR, true),
        "wzr" => return fixed(ZR, false),
        "lr" => return fixed(30, true),
        "fp" => return fixed(29, true),
        "ip0" => return fixed(16, true),
        "ip1" => return fixed(17, true),
        _ => {}
    }
    let (wide, digits) = match lower.split_at_checked(1)? {
        ("x", rest) => (true, rest),
        ("w", rest) => (false, rest),
        _ => return None,
    };
    if digits.is_empty() || !digits.chars().all(|c| c.is_ascii_digit()) || digits.len() > 2 {
        return None;
    }
    let n: u8 = digits.parse().ok()?;
    (n <= 30).then_some(Gpr { n, wide })
}

/// An A32 core register; `sp` and `pc` get [`SP`] and [`PC`].
pub fn a32_register(name: &str) -> Option<Gpr> {
    let lower = name.to_ascii_lowercase();
    let n = match lower.as_str() {
        "sp" => SP,
        "lr" => 14,
        "pc" => PC,
        "ip" => 12,
        "fp" => 11,
        "sl" => 10,
        "sb" => 9,
        _ => {
            let digits = lower.strip_prefix('r')?;
            if digits.is_empty() || digits.len() > 2 || !digits.chars().all(|c| c.is_ascii_digit())
            {
                return None;
            }
            match digits.parse::<u8>().ok()? {
                13 => SP,
                15 => PC,
                n if n < 13 || n == 14 => n,
                _ => return None,
            }
        }
    };
    Some(Gpr { n, wide: false })
}

fn lane_bytes(letter: &str) -> Option<u8> {
    Some(match letter {
        "b" => 1,
        "h" => 2,
        "s" => 4,
        "d" => 8,
        "q" => 16,
        _ => return None,
    })
}

/// `q0`, `v1.4s` or `v2.d` (an element whose index the parser reads next).
fn vector_register(name: &str) -> Option<(u8, Option<Form>)> {
    let lower = name.to_ascii_lowercase();
    let (base, suffix) = match lower.split_once('.') {
        Some((base, suffix)) => (base, Some(suffix)),
        None => (lower.as_str(), None),
    };
    let (kind, digits) = base.split_at_checked(1)?;
    if digits.is_empty() || !digits.chars().all(|c| c.is_ascii_digit()) {
        return None;
    }
    let n: u8 = digits.parse().ok().filter(|&n| n < 32)?;
    match (kind, suffix) {
        ("v", None) => Some((n, Some(Form::Lanes(1, 16)))),
        ("v", Some(arrangement)) => {
            let count: String = arrangement
                .chars()
                .take_while(|c| c.is_ascii_digit())
                .collect();
            let bytes = lane_bytes(&arrangement[count.len()..])?;
            if count.is_empty() {
                return Some((n, None));
            }
            Some((n, Some(Form::Lanes(count.parse().ok()?, bytes))))
        }
        (scalar, None) => Some((n, Some(Form::Scalar(lane_bytes(scalar)?)))),
        _ => None,
    }
}

/// A32's `s0`-`s31`, `d0`-`d31` and `q0`-`q15`, as the parts of A64's `vN` they share.
fn a32_vector(name: &str) -> Option<Vreg> {
    let lower = name.to_ascii_lowercase();
    let (kind, digits) = lower.split_at_checked(1)?;
    if digits.is_empty() || !digits.chars().all(|c| c.is_ascii_digit()) {
        return None;
    }
    let n: u8 = digits.parse().ok()?;
    a32_vector_numbered(lane_bytes(kind).filter(|b| *b >= 4)?, n)
}

fn a32_vector_numbered(bytes: u8, n: u8) -> Option<Vreg> {
    let per = 16 / bytes;
    let form = match bytes {
        16 => Form::Lanes(2, 8),
        _ => Form::Element(bytes, n % per),
    };
    (n < if bytes == 16 { 16 } else { 32 }).then_some(Vreg { n: n / per, form })
}

fn looks_like_a32_register(name: &str) -> bool {
    let mut chars = name.chars();
    matches!(chars.next(), Some('r' | 'R'))
        && !chars.as_str().is_empty()
        && chars.all(|c| c.is_ascii_digit())
}

// A register-shaped name out of range (x31, w40) is a typo, not an undefined symbol.
fn looks_like_register(name: &str) -> bool {
    let mut chars = name.chars();
    matches!(chars.next(), Some('x' | 'w' | 'X' | 'W'))
        && !chars.as_str().is_empty()
        && chars.all(|c| c.is_ascii_digit())
}

fn shift_named(name: &str) -> Option<Shift> {
    Some(match name.to_ascii_lowercase().as_str() {
        "lsl" | "asl" => Shift::Lsl,
        "lsr" => Shift::Lsr,
        "asr" => Shift::Asr,
        "ror" => Shift::Ror,
        _ => return None,
    })
}

fn extend_named(name: &str) -> Option<Extend> {
    Some(match name.to_ascii_lowercase().as_str() {
        "uxtb" => Extend::Uxtb,
        "uxth" => Extend::Uxth,
        "uxtw" => Extend::Uxtw,
        "uxtx" => Extend::Uxtx,
        "sxtb" => Extend::Sxtb,
        "sxth" => Extend::Sxth,
        "sxtw" => Extend::Sxtw,
        "sxtx" => Extend::Sxtx,
        _ => return None,
    })
}

fn reloc_named(name: &str) -> Option<Reloc> {
    Some(match name.to_ascii_lowercase().as_str() {
        // There is one thread, whose pointer starts at 0, so its variables are like any others and
        // `__tls_get_addr` returns its argument.
        "lo12" | "tprel_lo12" | "tprel_lo12_nc" | "dtprel_lo12" | "dtprel_lo12_nc"
        | "tlsgd_lo12" | "tlsldm_lo12_nc" | "tlsdesc_lo12" => Reloc::Lo12,
        "tprel_hi12" | "dtprel_hi12" => Reloc::Hi12,
        "got" | "gottprel" => Reloc::Got,
        "got_lo12" | "gottprel_lo12" => Reloc::GotLo12,
        "tlsgd" | "tlsldm" | "tlsdesc" => Reloc::Page,
        "lower16" => Reloc::Lower16,
        "upper16" => Reloc::Upper16,
        _ => return None,
    })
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
    tokens: &'a [Token],
    pos: usize,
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
        match self.peek_at(offset) {
            Some(Tok::Ident(name)) => self.register(name),
            _ => None,
        }
    }

    fn peek(&self) -> &Token {
        &self.tokens[self.pos]
    }

    fn peek_at(&self, offset: usize) -> Option<&Tok> {
        self.tokens.get(self.pos + offset).map(|t| &t.tok)
    }

    fn next(&mut self) -> &Token {
        let token = &self.tokens[self.pos];
        self.pos += 1;
        token
    }

    fn error(&self, message: impl Into<String>) -> Diagnostic {
        let token = self.peek();
        Diagnostic::new(token.line, token.col, message)
    }

    fn expect(&mut self, tok: Tok, what: &str) -> Result<(), Diagnostic> {
        if self.peek().tok == tok {
            self.pos += 1;
            Ok(())
        } else {
            Err(self.error(format!("expected {what}")))
        }
    }

    fn statement(&mut self, items: &mut Vec<Item>) -> Result<(), Diagnostic> {
        loop {
            let name = match (&self.peek().tok, self.peek_at(1)) {
                (Tok::Ident(name), Some(Tok::Colon)) => name.clone(),
                (Tok::Int(n), Some(Tok::Colon)) if *n >= 0 => n.to_string(),
                _ => break,
            };
            let token = self.peek();
            items.push(Item {
                line: token.line,
                col: token.col,
                kind: ItemKind::Label(name),
                operand_cols: Vec::new(),
            });
            self.pos += 2;
        }
        let token = self.next().clone();
        let name = match token.tok {
            Tok::End => return Ok(()),
            Tok::Ident(name) if name.starts_with('.') => name.to_ascii_lowercase(),
            Tok::Ident(name) => name,
            _ => {
                return Err(Diagnostic::new(
                    token.line,
                    token.col,
                    "expected an instruction or directive",
                ));
            }
        };
        if let Some(directive) = name.strip_prefix('.')
            && (SKIPPED.contains(&directive) || directive.starts_with("cfi_"))
        {
            // Only the names matter: a branch to a global symbol is always long, for one.
            let named = matches!(directive, "globl" | "global" | "weak" | "arch" | "cpu");
            let mut args = Vec::new();
            loop {
                match &self.next().tok {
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
                && let Tok::Ident(last) = &self.tokens[self.pos.saturating_sub(2)].tok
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
        if self.peek().tok == Tok::End {
            self.pos += 1;
            return Ok((values, cols));
        }
        loop {
            cols.push(self.peek().col);
            values.push(one(self)?);
            match self.next().tok {
                Tok::Comma => continue,
                Tok::End => return Ok((values, cols)),
                _ => {
                    self.pos -= 1;
                    return Err(self.error("expected `,` or end of line"));
                }
            }
        }
    }

    // A directive argument: a string, a float, or `sym - minus + offset` in any order of terms.
    fn arg(&mut self) -> Result<Arg, Diagnostic> {
        match self.peek().tok.clone() {
            Tok::Str(bytes) => {
                self.pos += 1;
                return Ok(Arg::Str(bytes));
            }
            Tok::Float(value) => {
                self.pos += 1;
                return Ok(Arg::Float(value));
            }
            Tok::Minus if matches!(self.peek_at(1), Some(Tok::Float(_))) => {
                self.pos += 1;
                let Tok::Float(value) = self.next().tok else {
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
        let start = self.peek().clone();
        let bad = || {
            Diagnostic::new(
                start.line,
                start.col,
                "expected a number, a symbol or `a - b`",
            )
        };
        let mut expr = Expr::default();
        let mut sign = 1;
        match self.peek().tok {
            Tok::Minus => {
                sign = -1;
                self.pos += 1;
            }
            Tok::Plus => self.pos += 1,
            _ => {}
        }
        loop {
            match self.peek().tok.clone() {
                Tok::LParen
                    if expr == Expr::default()
                        && sign == 1
                        && !matches!(self.peek_at(1), Some(Tok::Int(_) | Tok::LParen)) =>
                {
                    self.pos += 1;
                    expr = self.symbolic()?;
                    self.expect(Tok::RParen, "`)`")?;
                    if self.peek().tok == Tok::Shr {
                        self.pos += 1;
                        expr.shift = self.factor()? as u32;
                        return Ok(expr);
                    }
                    // Thumb's branch tables hold distances in halfwords.
                    if self.peek().tok == Tok::Slash
                        && matches!(self.peek_at(1), Some(Tok::Int(2)))
                        && expr.minus.is_some()
                    {
                        self.pos += 2;
                        expr.shift = 1;
                        return Ok(expr);
                    }
                }
                Tok::LParen
                    if sign == -1
                        && expr.minus.is_none()
                        && !matches!(self.peek_at(1), Some(Tok::Int(_) | Tok::LParen)) =>
                {
                    self.pos += 1;
                    let inner = self.symbolic()?;
                    self.expect(Tok::RParen, "`)`")?;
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
                    self.pos += 1;
                    let slot = if sign == 1 {
                        &mut expr.sym
                    } else {
                        &mut expr.minus
                    };
                    if slot.is_some() {
                        return Err(bad());
                    }
                    *slot = Some(name);
                    if sign == 1 && self.isa == Isa::A32 && self.peek().tok == Tok::LParen {
                        self.relocated(&mut expr)?;
                    }
                }
                _ => return Err(bad()),
            }
            match self.peek().tok {
                Tok::Plus => sign = 1,
                Tok::Minus => sign = -1,
                _ => break,
            }
            self.pos += 1;
        }
        Ok(expr)
    }

    // What follows `name` in `name(GOT)`: an A32 relocation, as an expression on the GOT's labels.
    fn relocated(&mut self, expr: &mut Expr) -> Result<(), Diagnostic> {
        let (at, name) = (self.pos + 1, expr.sym.clone().unwrap_or_default());
        let kind = match self.peek_at(1) {
            Some(Tok::Ident(kind)) => kind.to_ascii_uppercase(),
            _ => String::new(),
        };
        self.pos += 2;
        self.expect(Tok::RParen, "`)`")?;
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
                let tokens = self.tokens[self.pos..].iter().map(|t| &t.tok);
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
                        self.pos += 10;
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
                        self.pos += 8;
                        (slot, Some(pc))
                    }
                    _ => (slot, Some(".".into())),
                }
            }
            _ => {
                self.pos = at;
                return Err(self.error(format!("relocation `({kind})` is not supported")));
            }
        };
        Ok(())
    }

    fn last_label(&self) -> Option<&String> {
        let colon = (self.tokens[..self.pos].iter()).rposition(|t| t.tok == Tok::Colon)?;
        match &self.tokens.get(colon.checked_sub(1)?)?.tok {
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

    fn operand(&mut self) -> Result<Operand, Diagnostic> {
        let token = self.peek().clone();
        let err = |message: &str| Diagnostic::new(token.line, token.col, message);
        match token.tok {
            Tok::LBracket => {
                self.pos += 1;
                self.memory()
            }
            Tok::LBrace if self.isa == Isa::A32 => {
                self.pos += 1;
                if matches!(&self.peek().tok, Tok::Ident(name) if a32_vector(name).is_some()) {
                    return self.a32_vector_list();
                }
                self.gpr_list()
            }
            Tok::LBrace => {
                self.pos += 1;
                if let Some(list) = self.scalable_list()? {
                    return Ok(list);
                }
                self.register_list()
            }
            Tok::Minus if self.isa == Isa::A32 && self.register_at(1).is_some() => {
                let reg = self.register_at(1).unwrap_or(Gpr { n: 0, wide: false });
                self.pos += 2;
                Ok(Operand::Neg(reg))
            }
            Tok::Equals => {
                self.pos += 1;
                Ok(Operand::Literal(Box::new(self.value()?)))
            }
            Tok::Str(bytes) => {
                self.pos += 1;
                Ok(Operand::Str(bytes))
            }
            Tok::Ident(name) => {
                if let Some(reg) = self.register(&name) {
                    self.pos += 1;
                    if self.peek().tok == Tok::Bang {
                        self.pos += 1;
                        return Ok(Operand::Writeback(reg));
                    }
                    return Ok(Operand::Reg(reg));
                }
                if let Some(v) = a32_vector(&name).filter(|_| self.isa == Isa::A32) {
                    self.pos += 1;
                    if self.peek().tok != Tok::LBracket {
                        return Ok(Operand::Vector(v));
                    }
                    self.pos += 1;
                    let Tok::Int(index @ 0..8) = self.next().tok else {
                        self.pos -= 1;
                        return Err(self.error("expected a lane index"));
                    };
                    self.expect(Tok::RBracket, "`]`")?;
                    return Ok(Operand::Lane(v, index as u8));
                }
                if self.isa == Isa::A32 && looks_like_a32_register(&name) {
                    return Err(err(&format!("unknown register `{name}`")));
                }
                if let Some((n, form)) = vector_register(&name).filter(|_| self.isa == Isa::A64) {
                    self.pos += 1;
                    // `v2.4b[1]` is four bytes taken together.
                    let grouped = matches!(form, Some(Form::Lanes(4, 1) | Form::Lanes(2, 2)))
                        && self.peek().tok == Tok::LBracket;
                    let form = match form {
                        Some(form) if !grouped => form,
                        _ => {
                            // `v0.s[1]`: the lane size, then the index in brackets.
                            let bytes =
                                lane_bytes(name.rsplit('.').next().unwrap_or("")).unwrap_or(1);
                            let bytes = if grouped { 4 } else { bytes };
                            self.expect(Tok::LBracket, "`[` and a lane index")?;
                            let Tok::Int(index) = self.next().tok else {
                                self.pos -= 1;
                                return Err(self.error("expected a lane index"));
                            };
                            self.expect(Tok::RBracket, "`]`")?;
                            if index < 0 || index as u32 * bytes as u32 >= 16 {
                                return Err(err(&format!("lane {index} is past the register")));
                            }
                            Form::Element(bytes, index as u8)
                        }
                    };
                    return Ok(Operand::Vector(Vreg { n, form }));
                }
                if looks_like_register(&name) {
                    return Err(err(&format!("unknown register `{name}`")));
                }
                if self.isa == Isa::A64
                    && let Some(operand) = self.scalable_operand(!self.named)?
                {
                    return Ok(operand);
                }
                if let Some(modifier) = self.modifier()? {
                    return Ok(Operand::Modifier(modifier));
                }
                self.value()
            }
            _ => self.value(),
        }
    }

    // `{d8-d11, d14}`.
    fn a32_vector_list(&mut self) -> Result<Operand, Diagnostic> {
        let mut regs = Vec::new();
        let mut lanes: Option<Option<u8>> = None;
        loop {
            let first = self.a32_vector_next()?;
            if self.peek().tok == Tok::LBracket {
                self.pos += 1;
                let index = match self.peek().tok {
                    Tok::Int(index @ 0..8) => {
                        self.pos += 1;
                        Some(index as u8)
                    }
                    _ => None,
                };
                self.expect(Tok::RBracket, "a lane index and `]`")?;
                if lanes.unwrap_or(index) != index || lanes.is_none() && !regs.is_empty() {
                    return Err(self.error("every register must name the same lane"));
                }
                lanes = Some(index);
            } else if lanes.is_some() {
                return Err(self.error("every register must name the same lane"));
            }
            regs.push(first);
            if self.peek().tok == Tok::Minus {
                self.pos += 1;
                let last = self.a32_vector_next()?;
                let number = |v: Vreg| match v.form {
                    Form::Element(bytes, index) => v.n * (16 / bytes) + index,
                    _ => v.n,
                };
                if last.bytes() != first.bytes() || number(last) < number(first) {
                    return Err(self.error("a register range must go up"));
                }
                regs.extend(
                    (number(first) + 1..=number(last))
                        .filter_map(|n| a32_vector_numbered(first.bytes(), n)),
                );
            }
            match self.next().tok {
                Tok::Comma => {}
                Tok::RBrace => {
                    return Ok(match lanes {
                        Some(index) => Operand::LaneList(regs, index),
                        None => Operand::List(regs),
                    });
                }
                _ => {
                    self.pos -= 1;
                    return Err(self.error("expected `,` or `}`"));
                }
            }
        }
    }

    fn a32_vector_next(&mut self) -> Result<Vreg, Diagnostic> {
        let Tok::Ident(name) = self.peek().tok.clone() else {
            return Err(self.error("expected an `s` or `d` register"));
        };
        let v = a32_vector(&name).ok_or_else(|| self.error("expected an `s` or `d` register"))?;
        self.pos += 1;
        Ok(v)
    }

    // `{r4-r7, lr}`, sorted by register number as `ldm` and `stm` use them.
    fn gpr_list(&mut self) -> Result<Operand, Diagnostic> {
        let number = |g: Gpr| match g.n {
            SP => 13,
            PC => 15,
            n => n,
        };
        let from_number = |n: u8| match n {
            13 => Gpr { n: SP, wide: false },
            15 => Gpr { n: PC, wide: false },
            n => Gpr { n, wide: false },
        };
        let mut regs: Vec<Gpr> = Vec::new();
        loop {
            let first = self
                .register_at(0)
                .ok_or_else(|| self.error("expected a register"))?;
            self.pos += 1;
            if self.peek().tok == Tok::Minus {
                self.pos += 1;
                let last = self
                    .register_at(0)
                    .ok_or_else(|| self.error("expected a register"))?;
                self.pos += 1;
                if number(last) < number(first) {
                    return Err(self.error("a register range must go up"));
                }
                regs.extend((number(first)..=number(last)).map(from_number));
            } else {
                regs.push(first);
            }
            match self.next().tok {
                Tok::Comma => {}
                Tok::RBrace => break,
                _ => {
                    self.pos -= 1;
                    return Err(self.error("expected `,` or `}`"));
                }
            }
        }
        regs.sort_by_key(|&g| number(g));
        regs.dedup();
        Ok(Operand::Regs(regs))
    }

    fn register_list(&mut self) -> Result<Operand, Diagnostic> {
        let mut regs: Vec<(u8, Option<Form>, u8)> = Vec::new();
        loop {
            let Tok::Ident(name) = self.peek().tok.clone() else {
                return Err(self.error("expected a SIMD register"));
            };
            let (n, form) =
                vector_register(&name).ok_or_else(|| self.error("expected a SIMD register"))?;
            let bytes = lane_bytes(name.rsplit('.').next().unwrap_or("")).unwrap_or(1);
            self.pos += 1;
            regs.push((n, form, bytes));
            match self.next().tok {
                Tok::Comma => {}
                Tok::Minus => {
                    let Tok::Ident(last) = self.next().tok.clone() else {
                        return Err(self.error("expected a SIMD register"));
                    };
                    let (end, _) = vector_register(&last)
                        .ok_or_else(|| self.error("expected a SIMD register"))?;
                    let mut at = n;
                    while at != end {
                        at = (at + 1) % 32;
                        regs.push((at, form, bytes));
                    }
                    self.expect(Tok::RBrace, "`}`")?;
                    break;
                }
                Tok::RBrace => break,
                _ => {
                    self.pos -= 1;
                    return Err(self.error("expected `,` or `}`"));
                }
            }
        }
        let index = if self.peek().tok == Tok::LBracket {
            self.pos += 1;
            let Tok::Int(index) = self.next().tok else {
                self.pos -= 1;
                return Err(self.error("expected a lane index"));
            };
            self.expect(Tok::RBracket, "`]`")?;
            Some(index as u8)
        } else {
            None
        };
        regs.into_iter()
            .map(|(n, form, bytes)| {
                let form = match (index, form) {
                    (Some(i), _) if i as u32 * bytes as u32 >= 16 => {
                        return Err(self.error(format!("lane {i} is past the register")));
                    }
                    (Some(i), _) => Form::Element(bytes, i),
                    (None, Some(form)) => form,
                    (None, None) => return Err(self.error("expected an arrangement such as `.4s`")),
                };
                Ok(Vreg { n, form })
            })
            .collect::<Result<_, _>>()
            .map(Operand::List)
    }

    // `lsl #3` or `sxtw`/`sxtw #2`, if the next tokens are one.
    fn modifier(&mut self) -> Result<Option<Modifier>, Diagnostic> {
        let Tok::Ident(name) = self.peek().tok.clone() else {
            return Ok(None);
        };
        let amount_follows = matches!(self.peek_at(1), Some(Tok::Hash | Tok::Int(_)));
        if self.isa == Isa::A32 {
            if name.eq_ignore_ascii_case("rrx") {
                self.pos += 1;
                return Ok(Some(Modifier::Rrx));
            }
            if let (Some(shift), Some(by)) = (shift_named(&name), self.register_at(1)) {
                self.pos += 2;
                return Ok(Some(Modifier::ShiftReg(shift, by)));
            }
        }
        if self.isa == Isa::A64
            && let Some(mul) = self.multiplier()?
        {
            return Ok(Some(mul));
        }
        if let Some(shift) = shift_named(&name)
            && amount_follows
        {
            self.pos += 1;
            return Ok(Some(Modifier::Shift(shift, self.amount()?)));
        }
        if name.eq_ignore_ascii_case("msl") && amount_follows {
            self.pos += 1;
            return Ok(Some(Modifier::Msl(self.amount()?)));
        }
        if let Some(extend) = extend_named(&name) {
            self.pos += 1;
            let amount = if amount_follows { self.amount()? } else { 0 };
            return Ok(Some(Modifier::Extend(extend, amount)));
        }
        Ok(None)
    }

    fn amount(&mut self) -> Result<u8, Diagnostic> {
        if self.peek().tok == Tok::Hash {
            self.pos += 1;
        }
        let start = self.pos;
        match self.number() {
            Ok(n) if (0..64).contains(&n) => Ok(n as u8),
            _ => {
                self.pos = start;
                Err(self.error("expected a shift amount from 0 to 63"))
            }
        }
    }

    // An immediate, a symbol with an offset, or a relocation, with or without `#`.
    fn value(&mut self) -> Result<Operand, Diagnostic> {
        if self.peek().tok == Tok::Hash {
            self.pos += 1;
        }
        let token = self.peek().clone();
        match token.tok {
            Tok::Colon => {
                self.pos += 1;
                let Tok::Ident(name) = self.next().tok.clone() else {
                    self.pos -= 1;
                    return Err(self.error("expected a relocation name such as `lo12`"));
                };
                let reloc = reloc_named(&name).ok_or_else(|| {
                    Diagnostic::new(
                        token.line,
                        token.col,
                        format!("relocation `:{name}:` is not supported"),
                    )
                })?;
                self.expect(Tok::Colon, "`:`")?;
                let Tok::Ident(mut sym) = self.next().tok.clone() else {
                    self.pos -= 1;
                    return Err(self.error("expected a symbol"));
                };
                let name = name.to_ascii_lowercase();
                self.descriptor |= name == "tlsdesc_lo12";
                if name.starts_with("tlsldm") {
                    sym = MODULE.into();
                }
                let offset = self.offset()?;
                Ok(match reloc {
                    Reloc::Page => Operand::Sym(sym, offset),
                    reloc => Operand::Reloc(reloc, sym, offset),
                })
            }
            Tok::Float(value) => {
                self.pos += 1;
                Ok(Operand::Float(value))
            }
            Tok::Minus if matches!(self.peek_at(1), Some(Tok::Float(_))) => {
                self.pos += 1;
                let Tok::Float(value) = self.next().tok else {
                    unreachable!()
                };
                Ok(Operand::Float(-value))
            }
            Tok::Ident(name) => {
                self.pos += 1;
                // Calls through the PLT reach the function itself: there is no dynamic linker.
                if self.isa == Isa::A32
                    && self.peek().tok == Tok::LParen
                    && matches!(self.peek_at(1), Some(Tok::Ident(s)) if s.eq_ignore_ascii_case("plt"))
                {
                    self.pos += 2;
                    self.expect(Tok::RParen, "`)`")?;
                }
                let offset = self.offset()?;
                Ok(Operand::Sym(name, offset))
            }
            Tok::Int(_) | Tok::Minus | Tok::Plus | Tok::Tilde | Tok::LParen => {
                Ok(Operand::Imm(self.number()?))
            }
            _ => Err(Diagnostic::new(
                token.line,
                token.col,
                "expected an operand",
            )),
        }
    }

    // `+ 8`, `- 4` and the like after a symbol.
    fn offset(&mut self) -> Result<i64, Diagnostic> {
        let mut total = 0;
        while matches!(self.peek().tok, Tok::Plus | Tok::Minus) {
            total += self.number()?;
        }
        Ok(total)
    }

    // A constant expression; as in GNU `as`, `|`, `&` and `^` bind tighter than `+` and `-`.
    fn number(&mut self) -> Result<i64, Diagnostic> {
        let mut value = self.bits()?;
        loop {
            match self.peek().tok {
                Tok::Plus => {
                    self.pos += 1;
                    value = value.wrapping_add(self.bits()?);
                }
                Tok::Minus => {
                    self.pos += 1;
                    value = value.wrapping_sub(self.bits()?);
                }
                _ => return Ok(value),
            }
        }
    }

    fn bits(&mut self) -> Result<i64, Diagnostic> {
        let mut value = self.term()?;
        loop {
            let tok = self.peek().tok.clone();
            if !matches!(tok, Tok::Or | Tok::And | Tok::Caret) {
                return Ok(value);
            }
            self.pos += 1;
            let other = self.term()?;
            value = match tok {
                Tok::Or => value | other,
                Tok::And => value & other,
                _ => value ^ other,
            };
        }
    }

    fn term(&mut self) -> Result<i64, Diagnostic> {
        let mut value = self.factor()?;
        loop {
            match self.peek().tok {
                Tok::Star => {
                    self.pos += 1;
                    value = value.wrapping_mul(self.factor()?);
                }
                Tok::Shr => {
                    self.pos += 1;
                    value = value.wrapping_shr(self.factor()? as u32);
                }
                Tok::Shl => {
                    self.pos += 1;
                    value = value.wrapping_shl(self.factor()? as u32);
                }
                Tok::Slash => {
                    self.pos += 1;
                    let divisor = self.factor()?;
                    if divisor == 0 {
                        return Err(self.error("division by zero"));
                    }
                    value = value.wrapping_div(divisor);
                }
                _ => return Ok(value),
            }
        }
    }

    fn factor(&mut self) -> Result<i64, Diagnostic> {
        let token = self.next().clone();
        match token.tok {
            Tok::Int(n) => Ok(n),
            Tok::Minus => Ok(self.factor()?.wrapping_neg()),
            Tok::Plus => self.factor(),
            Tok::Tilde => Ok(!self.factor()?),
            Tok::LParen => {
                let value = self.number()?;
                self.expect(Tok::RParen, "`)`")?;
                Ok(value)
            }
            _ => {
                self.pos -= 1;
                Err(self.error("expected a number"))
            }
        }
    }

    fn memory(&mut self) -> Result<Operand, Diagnostic> {
        if self.isa == Isa::A64
            && let Some(scattered) = self.scattered()?
        {
            return Ok(scattered);
        }
        let base = self
            .register_at(0)
            .ok_or_else(|| self.error("expected a base register"))?;
        self.pos += 1;
        let mut align = None;
        if self.isa == Isa::A32 && self.peek().tok == Tok::Colon {
            self.pos += 1;
            align = u16::try_from(self.number()?).ok();
        }
        let offset = if self.peek().tok == Tok::Comma {
            self.pos += 1;
            let sign = match self.peek().tok {
                Tok::Minus | Tok::Plus if self.isa == Isa::A32 && self.register_at(1).is_some() => {
                    let minus = self.peek().tok == Tok::Minus;
                    self.pos += 1;
                    minus
                }
                _ => false,
            };
            match self.register_at(0) {
                Some(index) => {
                    self.pos += 1;
                    let modifier = if self.peek().tok == Tok::Comma {
                        self.pos += 1;
                        Some(
                            self.modifier()?
                                .ok_or_else(|| self.error("expected `lsl` or an extend"))?,
                        )
                    } else {
                        None
                    };
                    if sign {
                        Offset::Sub(index, modifier)
                    } else {
                        Offset::Reg(index, modifier)
                    }
                }
                None if self.isa == Isa::A64
                    && let Some(lanes) = self.scalable_index()? =>
                {
                    lanes
                }
                None => match self.value()? {
                    Operand::Imm(n) if self.by_vectors() => Offset::Vectors(n),
                    Operand::Imm(n) => Offset::Imm(n),
                    Operand::Reloc(reloc, sym, offset) => Offset::Reloc(reloc, sym, offset),
                    _ => return Err(self.error("expected an offset")),
                },
            }
        } else {
            align.map_or(Offset::Imm(0), Offset::Aligned)
        };
        self.expect(Tok::RBracket, "`]`")?;
        let pre = self.peek().tok == Tok::Bang;
        if pre {
            self.pos += 1;
        }
        Ok(Operand::Mem { base, offset, pre })
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn operands(src: &str) -> Vec<Operand> {
        let items = parse(src).unwrap();
        match &items.last().unwrap().kind {
            ItemKind::Instr(Instruction { operands, .. }) => operands.clone(),
            other => panic!("expected an instruction, got {other:?}"),
        }
    }

    const X1: Gpr = Gpr { n: 1, wide: true };

    #[test]
    fn registers() {
        assert_eq!(
            operands("add x0, w1, sp")[..],
            [
                Operand::Reg(Gpr { n: 0, wide: true }),
                Operand::Reg(Gpr { n: 1, wide: false }),
                Operand::Reg(Gpr { n: SP, wide: true }),
            ]
        );
        assert_eq!(
            operands("mov xzr, lr")[..],
            [
                Operand::Reg(Gpr { n: ZR, wide: true }),
                Operand::Reg(Gpr { n: 30, wide: true }),
            ]
        );
        assert!(
            parse("add x0, x31, x1")
                .unwrap_err()
                .message
                .contains("x31")
        );
        assert_eq!(
            operands("mov v0.d[1], x8")[0],
            Operand::Vector(Vreg {
                n: 0,
                form: Form::Element(8, 1)
            })
        );
        assert_eq!(
            operands("ldp q0, q31, [x8]")[1],
            Operand::Vector(Vreg {
                n: 31,
                form: Form::Scalar(16)
            })
        );
        assert_eq!(
            operands("movi v2.4s, #1")[0],
            Operand::Vector(Vreg {
                n: 2,
                form: Form::Lanes(4, 4)
            })
        );
    }

    #[test]
    fn immediates_and_shifts() {
        assert_eq!(
            operands("add x0, x1, #16, lsl #12")[2..],
            [
                Operand::Imm(16),
                Operand::Modifier(Modifier::Shift(Shift::Lsl, 12))
            ]
        );
        assert_eq!(operands("mov w0, #-1")[1], Operand::Imm(-1));
        assert_eq!(operands("mov w0, 0x10")[1], Operand::Imm(16));
        assert_eq!(operands("mov w0, #(2*3)+1")[1], Operand::Imm(7));
        assert_eq!(
            operands("add x0, x1, w2, sxtw")[3],
            Operand::Modifier(Modifier::Extend(Extend::Sxtw, 0))
        );
    }

    #[test]
    fn memory_forms() {
        assert_eq!(
            operands("ldr x0, [x1]")[1],
            Operand::Mem {
                base: X1,
                offset: Offset::Imm(0),
                pre: false
            }
        );
        assert_eq!(
            operands("stp x29, x30, [sp, -16]!")[2],
            Operand::Mem {
                base: Gpr { n: SP, wide: true },
                offset: Offset::Imm(-16),
                pre: true
            }
        );
        assert_eq!(
            operands("ldr x0, [x1], #8")[1..],
            [
                Operand::Mem {
                    base: X1,
                    offset: Offset::Imm(0),
                    pre: false
                },
                Operand::Imm(8)
            ]
        );
        assert_eq!(
            operands("ldr w0, [x1, w2, sxtw #2]")[1],
            Operand::Mem {
                base: X1,
                offset: Offset::Reg(
                    Gpr { n: 2, wide: false },
                    Some(Modifier::Extend(Extend::Sxtw, 2))
                ),
                pre: false
            }
        );
        assert_eq!(
            operands("ldr x0, [x0, #:got_lo12:counter]")[1],
            Operand::Mem {
                base: Gpr { n: 0, wide: true },
                offset: Offset::Reloc(Reloc::GotLo12, "counter".into(), 0),
                pre: false
            }
        );
    }

    #[test]
    fn symbols_relocations_and_literals() {
        assert_eq!(
            operands("add x0, x0, :lo12:.LC0+4")[2],
            Operand::Reloc(Reloc::Lo12, ".LC0".into(), 4)
        );
        assert_eq!(operands("adrp x0, msg")[1], Operand::Sym("msg".into(), 0));
        assert_eq!(
            operands("ldr x0, =0x123456789")[1],
            Operand::Literal(Box::new(Operand::Imm(0x1_2345_6789)))
        );
        assert_eq!(operands("b.ne 1b")[0], Operand::Sym("1b".into(), 0));
        assert_eq!(
            operands("csel x0, x1, x2, eq")[3],
            Operand::Sym("eq".into(), 0)
        );
    }

    #[test]
    fn comments_and_directives() {
        let items = parse("# a line comment\n\t.section .rodata,\"a\",%progbits // tail\n/* a\nblock */ .xword .L2 - .L1 + 4").unwrap();
        assert_eq!(items.len(), 2);
        let ItemKind::Directive { name, args } = &items[1].kind else {
            panic!()
        };
        assert_eq!(name, ".xword");
        assert_eq!(
            args[..],
            [Arg::Expr(Expr {
                sym: Some(".L2".into()),
                minus: Some(".L1".into()),
                offset: 4,
                ..Expr::default()
            })]
        );
    }

    #[test]
    fn register_lists() {
        let v = |n, form| Vreg { n, form };
        assert_eq!(
            operands("ld2 { v0.4s, v1.4s }, [x13], #32")[0],
            Operand::List(vec![v(0, Form::Lanes(4, 4)), v(1, Form::Lanes(4, 4))])
        );
        assert_eq!(
            operands("st1 {v30.16b - v1.16b}, [x0]")[0],
            Operand::List(vec![
                v(30, Form::Lanes(16, 1)),
                v(31, Form::Lanes(16, 1)),
                v(0, Form::Lanes(16, 1)),
                v(1, Form::Lanes(16, 1))
            ])
        );
        assert_eq!(
            operands("movi v0.4s, #0x12, msl #8")[2],
            Operand::Modifier(Modifier::Msl(8))
        );
        assert_eq!(
            operands("ld1 { v2.s }[3], [x1]")[0],
            Operand::List(vec![v(2, Form::Element(4, 3))])
        );
    }

    #[test]
    fn one_scalable_register_needs_no_braces() {
        assert_eq!(
            operands("ld1d z3.d, p0/z, [x1]"),
            operands("ld1d { z3.d }, p0/z, [x1]")
        );
        assert_eq!(
            operands("stnt1w z3.s, p0, [x1]"),
            operands("stnt1w { z3.s }, p0, [x1]")
        );
    }

    #[test]
    fn a32_forms() {
        let ops = |src: &str| match &parse_as(src, Isa::A32).unwrap().last().unwrap().kind {
            ItemKind::Instr(Instruction { operands, .. }) => operands.clone(),
            other => panic!("{other:?}"),
        };
        let r = |n| Gpr { n, wide: false };
        assert_eq!(
            ops("push {r7, r4-r6, lr} @ save"),
            vec![Operand::Regs(vec![r(4), r(5), r(6), r(7), r(14)])]
        );
        assert_eq!(
            ops("ldmia r0!, {r1, pc}"),
            vec![Operand::Writeback(r(0)), Operand::Regs(vec![r(1), r(PC)])]
        );
        assert_eq!(
            ops("add r0, r1, r2, lsl r3"),
            vec![
                Operand::Reg(r(0)),
                Operand::Reg(r(1)),
                Operand::Reg(r(2)),
                Operand::Modifier(Modifier::ShiftReg(Shift::Lsl, r(3))),
            ]
        );
        assert_eq!(
            ops("mov r0, r1, rrx"),
            vec![
                Operand::Reg(r(0)),
                Operand::Reg(r(1)),
                Operand::Modifier(Modifier::Rrx)
            ]
        );
        assert_eq!(
            ops("ldr r0, [r13, -r1, asr #2]"),
            vec![
                Operand::Reg(r(0)),
                Operand::Mem {
                    base: r(SP),
                    offset: Offset::Sub(r(1), Some(Modifier::Shift(Shift::Asr, 2))),
                    pre: false
                }
            ]
        );
        assert_eq!(
            ops("ldr r0, [r1], -r2"),
            vec![
                Operand::Reg(r(0)),
                Operand::Mem {
                    base: r(1),
                    offset: Offset::Imm(0),
                    pre: false
                },
                Operand::Neg(r(2))
            ]
        );
        assert_eq!(
            ops("movw r0, #:lower16:msg"),
            vec![
                Operand::Reg(r(0)),
                Operand::Reloc(Reloc::Lower16, "msg".into(), 0)
            ]
        );
        assert!(parse_as("mov r16, r0", Isa::A32).is_err());
    }

    #[test]
    fn a_jump_table_entry_shifts_a_label_difference() {
        let items = parse(".byte (.LBB1_13-.LBB1_2)>>2\n.hword (8 >> 1)").unwrap();
        let ItemKind::Directive { args, .. } = &items[0].kind else {
            panic!()
        };
        assert_eq!(
            args[..],
            [Arg::Expr(Expr {
                sym: Some(".LBB1_13".into()),
                minus: Some(".LBB1_2".into()),
                offset: 0,
                shift: 2,
            })]
        );
        let ItemKind::Directive { args, .. } = &items[1].kind else {
            panic!()
        };
        assert_eq!(
            args[..],
            [Arg::Expr(Expr {
                offset: 4,
                ..Expr::default()
            })]
        );
    }
}
