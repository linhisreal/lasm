mod att;
mod intel;
mod mnemonics;
pub(crate) mod registers;
mod string;

use lasm_asm::source::{Dialect, expand};
use lasm_ir::Diagnostic;

use crate::lower::{RBP, RDI, RSP};
use lasm_asm::cursor::Cursor;
use lasm_asm::lex::{Tok, Token, lex};
use mnemonics::{att_mnemonic, is_jump, skips_args};

pub use lasm_asm::{Arg, Expr};
pub use registers::{HIGH_XMM, K, RIP, SCRATCH, is_mask, register, vector};

pub type Item = lasm_asm::Item<Instruction>;
pub type ItemKind = lasm_asm::ItemKind<Instruction>;

// Operands are stored destination first, whichever syntax they were written in.
#[derive(Debug, Clone, PartialEq)]
pub struct Instruction {
    pub mnemonic: String,
    pub decor: Decor,
    pub size: Option<u8>,
    pub src_size: Option<u8>,
    pub operands: Vec<Operand>,
    pub prefixes: u8,
    pub locked: bool,
    pub evex: Option<bool>,
}

#[derive(Debug, Clone, Copy, PartialEq, Default)]
pub struct Decor {
    pub mask: Option<RegRef>,
    pub zero: bool,
    // 0 for Intel's `BCST`, which doesn't say how often.
    pub broadcast: Option<u8>,
    pub sae: bool,
    // 0 nearest, 1 down, 2 up, 3 toward zero.
    pub rounding: Option<u32>,
}

#[derive(Debug, Clone, Copy, PartialEq)]
pub struct RegRef {
    pub slot: u16,
    pub size: u8,
    pub high8: bool,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Segment {
    Fs,
    Gs,
    // These start at address 0.
    Cs,
    Ds,
    Es,
    Ss,
}

impl Segment {
    fn named(name: &str) -> Option<Self> {
        match name.to_ascii_lowercase().as_str() {
            "fs" => Some(Segment::Fs),
            "gs" => Some(Segment::Gs),
            "cs" => Some(Segment::Cs),
            "ds" => Some(Segment::Ds),
            "es" => Some(Segment::Es),
            "ss" => Some(Segment::Ss),
            _ => None,
        }
    }

    fn is_usual(self, base: Option<RegRef>) -> bool {
        match base.map(|r| r.slot) {
            Some(RSP | RBP) => self == Segment::Ss,
            // Strings go to `es:rdi`.
            Some(RDI) => matches!(self, Segment::Ds | Segment::Es),
            _ => self == Segment::Ds,
        }
    }
}

#[derive(Debug, Clone, PartialEq)]
pub struct Mem {
    pub segment: Option<Segment>,
    pub base: Option<RegRef>,
    pub index: Option<RegRef>,
    pub scale: u8,
    pub disp: Expr,
    pub rip: bool,
    pub size: Option<u8>,
}

#[derive(Debug, Clone, PartialEq)]
pub enum Operand {
    Reg(RegRef),
    Imm(Expr),
    Mem(Mem),
    Indirect(Box<Operand>),
    Target(Expr),
}

const SOURCE: Dialect = Dialect {
    comments: &["#"],
    marks: ",:()[]+-*$%@{}",
    dollar_names: false,
    percent_registers: true,
    operand_chars: "*%-([{}",
    word: 2,
    folds: true,
    is_register: |name| register(name).is_some(),
    labels: |text| crate::lower::label_addresses(parse_tokens(&lex(text, &SOURCE).ok()?).ok()?),
};

pub fn parse(src: &str) -> Result<Vec<Item>, Diagnostic> {
    parse_tokens(&expand(src, &SOURCE)?.tokens(&SOURCE)?)
}

pub(crate) fn parse_tokens(tokens: &[Token]) -> Result<Vec<Item>, Diagnostic> {
    let mut parser = Parser {
        at: Cursor::new(tokens),
        intel: false,
        got: false,
        thread: Thread::None,
        decor: Decor::default(),
        prefixes: 0,
        locked: false,
        table: false,
        loaded: None,
    };
    let mut items = Vec::new();
    while !parser.at.at_end() {
        parser.statement(&mut items)?;
    }
    // Compilers pad the call of `__tls_get_addr` with `.value 0x6666`, `data16` and `rex64`.
    let is_pad = |item: &Item| match &item.kind {
        ItemKind::Instr(i) => {
            matches!(i.mnemonic.as_str(), "rex64" | "data16") && i.operands.is_empty()
        }
        _ => false,
    };
    for at in (0..items.len()).rev() {
        if !items.get(at).is_some_and(is_pad) {
            continue;
        }
        items.remove(at);
        let (mut next, mut bytes) = (at, 1);
        if at > 0
            && let ItemKind::Directive { name, args } = &items[at - 1].kind
            && matches!(name.as_str(), ".value" | ".word")
            && matches!(&args[..], [Arg::Expr(e)] if e.sym.is_none() && e.offset == 0x6666)
        {
            items.remove(at - 1);
            (next, bytes) = (at - 1, 3);
        }
        if let Some(ItemKind::Instr(i)) = items.get_mut(next).map(|item| &mut item.kind) {
            i.prefixes += bytes;
        }
    }
    Ok(items)
}

pub(crate) const THREAD: &str = "#fs";
// The table is at 0, so an address and its distance from the table are the same.
pub(crate) const GOT: &str = "_GLOBAL_OFFSET_TABLE_";
pub(crate) const GOT_SLOT: &str = "@GOT";

#[derive(Clone, Copy, PartialEq)]
enum Thread {
    None,
    Offset,
    Call,
}

struct Parser<'a> {
    at: Cursor<'a>,
    intel: bool,
    got: bool,
    thread: Thread,
    decor: Decor,
    prefixes: u8,
    locked: bool,
    table: bool,
    // The size a read of the address table was written with.
    loaded: Option<u8>,
}

impl Mem {
    fn new(
        segment: Option<Segment>,
        base: Option<RegRef>,
        index: Option<RegRef>,
        scale: u8,
        disp: Expr,
    ) -> Self {
        let rip = base.is_some_and(|b| b.slot == RIP);
        Mem {
            segment: segment.filter(|s| !s.is_usual(base)),
            base: base.filter(|b| b.slot != RIP),
            index,
            scale,
            disp,
            rip,
            size: None,
        }
    }
}

impl Parser<'_> {
    fn skip_to_end(&mut self) {
        while self.at.peek().tok != Tok::End {
            self.at.pos += 1;
        }
    }

    fn statement(&mut self, items: &mut Vec<Item>) -> Result<(), Diagnostic> {
        self.at.labels(items);

        // `{vex}` and `{evex}` pick an encoding, which only the length shows.
        let mut evex = None;
        if self.at.peek().tok == Tok::LBrace
            && matches!(self.at.peek_at(1), Some(Tok::Ident(word)) if word.to_ascii_lowercase().trim_start_matches('e').starts_with("vex"))
            && self.at.peek_at(2) == Some(&Tok::RBrace)
        {
            evex = Some(
                matches!(self.at.peek_at(1), Some(Tok::Ident(word)) if word.to_ascii_lowercase().starts_with('e')),
            );
            self.at.pos += 3;
        }
        let Some((token, name)) = self.at.word()? else {
            return Ok(());
        };

        if name == ".intel_syntax" || name == ".att_syntax" {
            return self.syntax(token.line, token.col, &name);
        }

        let kind = if name.starts_with('.') {
            let args = if lasm_asm::unwind::reads_args(&name) {
                vec![Arg::Word(self.at.words())]
            } else if matches!(name.as_str(), ".weak" | ".type") {
                self.at.names()
            } else if skips_args(&name) {
                self.skip_to_end();
                Vec::new()
            } else {
                self.directive_args()?
            };
            ItemKind::Directive { name, args }
        } else {
            self.prefixes = 0;
            self.locked = false;
            let mnemonic = self.prefixed(name)?;
            self.thread = Thread::None;
            let (mnemonic, size, src_size) = if self.intel {
                (mnemonic.to_ascii_lowercase(), None, None)
            } else {
                att_mnemonic(&mnemonic)
            };
            let jump = is_jump(&mnemonic);
            let mut operands = Vec::new();
            let mut operand_cols = Vec::new();
            self.table = false;
            self.loaded = None;
            self.decor = Decor::default();
            if self.at.peek().tok != Tok::End {
                loop {
                    if self.at.peek().tok == Tok::LBrace {
                        self.decorations()?;
                        if !self.at.eat(&Tok::Comma) {
                            break;
                        }
                        continue;
                    }
                    operand_cols.push(self.at.peek().col);
                    operands.push(if self.intel {
                        self.intel_operand(jump)?
                    } else {
                        self.att_operand(jump)?
                    });
                    self.decorations()?;
                    if !self.at.eat(&Tok::Comma) {
                        break;
                    }
                }
            }
            // GNU as writes the operands of `enter` in the same order in both syntaxes.
            if !self.intel && mnemonic != "enter" {
                operands.reverse();
                operand_cols.reverse();
            }
            if self.thread == Thread::Call {
                operands.clear();
                operand_cols.clear();
            }
            let mnemonic = match crate::x87::att_swap(&mnemonic, &operands) {
                Some(swapped) if !self.intel => swapped.to_string(),
                _ if self.thread == Thread::Call => "nop".to_string(),
                _ => mnemonic,
            };
            let sized = operands.iter().any(|o| matches!(o, Operand::Reg(_)));
            let size = size.or(self.loaded.filter(|_| !sized && !jump));
            let mut prefixes = self.prefixes;
            let mut mnemonic = mnemonic;
            if let Some((name, segment)) = string::plain(&mnemonic, size, &operands) {
                mnemonic = name;
                prefixes += segment.is_some() as u8;
                operands.clear();
                operand_cols.clear();
            }
            // `call *x@tlsdesc(%rax)` and reads of the address table are a byte longer than what replaces them.
            let longer = self.thread == Thread::Call
                || self.table
                    && (jump
                        || mnemonic == "push"
                        || mnemonic != "mov"
                            && matches!(operands.first(), Some(Operand::Reg(r)) if r.slot == 0));
            self.at.expect(Tok::End, "end of line")?;
            items.push(Item {
                line: token.line,
                col: token.col,
                kind: ItemKind::Instr(Instruction {
                    mnemonic,
                    decor: self.decor,
                    size,
                    src_size,
                    operands,
                    prefixes: prefixes + longer as u8,
                    locked: self.locked,
                    evex,
                }),
                operand_cols,
            });
            return Ok(());
        };
        self.at.expect(Tok::End, "end of line")?;
        items.push(Item {
            line: token.line,
            col: token.col,
            kind,
            operand_cols: Vec::new(),
        });
        Ok(())
    }

    fn syntax(&mut self, line: u32, col: u32, name: &str) -> Result<(), Diagnostic> {
        let arg = match &self.at.peek().tok {
            Tok::Ident(word) => {
                let word = word.to_ascii_lowercase();
                self.at.pos += 1;
                Some(word)
            }
            _ => None,
        };
        self.at.expect(Tok::End, "end of line")?;
        let (intel, ok) = if name == ".intel_syntax" {
            (true, arg.as_deref() == Some("noprefix"))
        } else {
            (false, arg.as_deref().is_none_or(|a| a == "prefix"))
        };
        if !ok {
            let message = if intel {
                "only `.intel_syntax noprefix` is supported"
            } else {
                "only `.att_syntax prefix` is supported"
            };
            return Err(Diagnostic::new(line, col, message));
        }
        self.intel = intel;
        Ok(())
    }

    fn prefixed(&mut self, name: String) -> Result<String, Diagnostic> {
        // `notrack`, `ds` and `lock` do nothing without threads or CET; `rep ret` is GCC's return.
        let lower = name.to_ascii_lowercase();
        let is_prefix = matches!(
            lower.as_str(),
            "notrack"
                | "ds"
                | "lock"
                | "bnd"
                | "rep"
                | "repz"
                | "repe"
                | "repnz"
                | "repne"
                | "data16"
        );
        if !is_prefix {
            return Ok(name);
        }
        // `lock; cmpxchgl` and `rep; movsb` are the same bytes as without the `;`.
        let start = self.at.pos;
        while !self.at.at_end() && self.at.peek().tok == Tok::End {
            self.at.pos += 1;
        }
        let next = match self.at.rest() {
            [first, second, ..] if second.tok != Tok::Colon => &first.tok,
            _ => &Tok::End,
        };
        let Tok::Ident(next) = next else {
            self.at.pos = start;
            return Ok(name);
        };
        if next.starts_with('.') {
            self.at.pos = start;
            return Ok(name);
        }
        let next = next.clone();
        self.at.pos += 1;
        if lower.starts_with("rep") && !["ret", "nop"].contains(&&*next.to_ascii_lowercase()) {
            return Ok(format!("{lower} {next}"));
        }
        self.prefixes += 1;
        self.locked |= lower == "lock";
        if lower == "data16" {
            let next = self.prefixed(next)?.to_ascii_lowercase();
            return Ok(match format!("{next}s") {
                short if crate::x87::is_short(&short) => short,
                _ if next.starts_with("nop") || next == "leaq" || next == "lea" => next,
                _ => {
                    self.prefixes -= 1;
                    format!("data16 {next}")
                }
            });
        }
        self.prefixed(next)
    }

    fn decorations(&mut self) -> Result<(), Diagnostic> {
        while self.at.eat(&Tok::LBrace) {
            self.at.eat(&Tok::Percent);
            let Tok::Ident(word) = &self.at.peek().tok else {
                return Err(self
                    .at
                    .error("expected a mask, `z`, a broadcast or a rounding mode"));
            };
            let word = word.to_ascii_lowercase();
            let rounding = ["rn", "rd", "ru", "rz"].iter().position(|r| *r == word);
            match (word.as_str(), register(&word)) {
                ("z", _) => self.decor.zero = true,
                ("sae", _) if !self.decor.sae => self.decor.sae = true,
                (_, Some(r)) if is_mask(r) && r.slot == K => {
                    return Err(self
                        .at
                        .error("`k0` can't be a mask: it stands for no mask here"));
                }
                (_, Some(r)) if is_mask(r) => self.decor.mask = Some(r),
                _ if word.starts_with("1to") => self.decor.broadcast = word[3..].parse().ok(),
                _ if rounding.is_some()
                    && !self.decor.sae
                    && self.at.peek_at(1) == Some(&Tok::Minus) =>
                {
                    self.at.pos += 1;
                    self.decor.rounding = rounding.map(|r| r as u32);
                    self.decor.sae = true;
                }
                _ => {
                    return Err(self
                        .at
                        .error("expected a mask, `z`, a broadcast or a rounding mode"));
                }
            }
            self.at.pos += 1;
            if self.decor.rounding.is_some()
                && matches!(&self.at.peek().tok, Tok::Ident(w) if w.eq_ignore_ascii_case("sae"))
            {
                self.at.pos += 1;
            }
            self.at.expect(Tok::RBrace, "`}`")?;
        }
        Ok(())
    }

    fn stack_register(&mut self) -> Result<RegRef, Diagnostic> {
        let mut n = 0;
        if self.at.eat(&Tok::LParen) {
            let Tok::Int(i @ 0..8) = self.at.peek().tok else {
                return Err(self.at.error("the x87 registers are st(0) to st(7)"));
            };
            n = i as u16;
            self.at.pos += 1;
            self.at.expect(Tok::RParen, "`)`")?;
        }
        Ok(RegRef {
            slot: crate::x87::ST + n,
            size: 10,
            high8: false,
        })
    }

    fn directive_args(&mut self) -> Result<Vec<Arg>, Diagnostic> {
        let mut args = Vec::new();
        if self.at.peek().tok == Tok::End {
            return Ok(args);
        }
        loop {
            if let (Tok::Minus, Some(&Tok::Float(v))) = (&self.at.peek().tok, self.at.peek_at(1)) {
                self.at.pos += 2;
                args.push(Arg::Float(-v));
                if !self.at.eat(&Tok::Comma) {
                    return Ok(args);
                }
                continue;
            }
            let arg = match &self.at.peek().tok {
                Tok::Comma | Tok::End => Arg::Empty,
                Tok::Str(bytes) => {
                    self.at.pos += 1;
                    Arg::Str(bytes.clone())
                }
                Tok::Float(v) => {
                    self.at.pos += 1;
                    Arg::Float(*v)
                }
                Tok::At | Tok::Percent => {
                    self.at.pos += 1;
                    match &self.at.take().tok {
                        Tok::Ident(word) => Arg::Word(word.clone()),
                        _ => return Err(self.at.error("expected a section type")),
                    }
                }
                _ => Arg::Expr(self.expr()?),
            };
            args.push(arg);
            if !self.at.eat(&Tok::Comma) {
                return Ok(args);
            }
        }
    }

    fn symbol(&mut self) -> Result<String, Diagnostic> {
        let Tok::Ident(name) = &self.at.peek().tok else {
            return Err(self.at.error("expected a symbol"));
        };
        let mut name = name.clone();
        self.at.pos += 1;
        self.thread = Thread::None;
        // lasm has one way to reach a symbol, whatever `@PLT` or `@GOTPCREL` says, and one thread.
        if self.at.peek().tok == Tok::At
            && let Some(Tok::Ident(suffix)) = self.at.peek_at(1)
        {
            let suffix = suffix.to_ascii_lowercase();
            self.got |= matches!(suffix.as_str(), "gotpcrel" | "gottpoff" | "tlsdesc");
            match suffix.as_str() {
                "tpoff" | "gottpoff" | "tlsdesc" | "dtpoff" => self.thread = Thread::Offset,
                "tlscall" => self.thread = Thread::Call,
                "got" => name += GOT_SLOT,
                "tlsld" => name = THREAD.to_string(),
                _ => {}
            }
            if name == "_TLS_MODULE_BASE_" {
                name = THREAD.to_string();
            }
            self.at.pos += 2;
        }
        Ok(name)
    }

    fn symbol_term(&mut self, expr: &mut Expr, negative: bool) -> Result<(), Diagnostic> {
        let name = self.symbol()?;
        let slot = if negative {
            &mut expr.minus
        } else {
            &mut expr.sym
        };
        if slot.is_some() {
            return Err(self.at.error("expression is too complex for lasm"));
        }
        *slot = Some(name);
        if self.thread == Thread::Offset && !negative && expr.minus.is_none() {
            expr.minus = Some(THREAD.to_string());
        }
        Ok(())
    }

    fn expr(&mut self) -> Result<Expr, Diagnostic> {
        let mut expr = Expr::default();
        let mut negative = self.at.eat(&Tok::Minus);
        if !negative {
            self.at.eat(&Tok::Plus);
        }
        loop {
            match &self.at.peek().tok {
                Tok::Int(n) => {
                    self.at.pos += 1;
                    expr.offset = if negative {
                        expr.offset.wrapping_sub(*n)
                    } else {
                        expr.offset.wrapping_add(*n)
                    };
                }
                Tok::Ident(_) => self.symbol_term(&mut expr, negative)?,
                _ => return Err(self.at.error("expected a number or symbol")),
            }
            negative = match self.at.peek().tok {
                Tok::Plus => false,
                Tok::Minus => true,
                _ => return Ok(expr),
            };
            self.at.pos += 1;
        }
    }
}
