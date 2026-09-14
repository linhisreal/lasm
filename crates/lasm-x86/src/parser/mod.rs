mod att;
mod intel;
mod mnemonics;
pub(crate) mod registers;

use lasm_asm::source::{Dialect, expand};
use lasm_ir::Diagnostic;

use crate::lexer::{Tok, Token, lex};
use mnemonics::{att_mnemonic, is_jump, skips_args};

pub use lasm_asm::{Arg, Expr};
pub use registers::{HIGH_XMM, K, RIP, SCRATCH, is_mask, register, vector};

pub type Item = lasm_asm::Item<Instruction>;
pub type ItemKind = lasm_asm::ItemKind<Instruction>;

/// Operands are stored destination first, whichever syntax they were written in.
#[derive(Debug, Clone, PartialEq)]
pub struct Instruction {
    pub mnemonic: String,
    pub decor: Decor,
    pub size: Option<u8>,
    pub src_size: Option<u8>,
    pub operands: Vec<Operand>,
    /// The bytes of prefixes that change nothing here, like `lock`.
    pub prefixes: u8,
    /// Whether it was written with `{evex}` or `{vex}`.
    pub evex: Option<bool>,
}

/// What AVX-512 writes in braces.
#[derive(Debug, Clone, Copy, PartialEq, Default)]
pub struct Decor {
    pub mask: Option<RegRef>,
    pub zero: bool,
    /// How often `{1toN}` repeats the element; 0 for Intel's `BCST`, which doesn't say.
    pub broadcast: Option<u8>,
    pub sae: bool,
    /// 0 nearest, 1 down, 2 up, 3 toward zero.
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
}

impl Segment {
    fn named(name: &str) -> Option<Self> {
        match name.to_ascii_lowercase().as_str() {
            "fs" => Some(Segment::Fs),
            "gs" => Some(Segment::Gs),
            _ => None,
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
    dollar_names: false,
    percent_registers: true,
    operand_chars: "*%-([{}",
    word: 2,
    folds: true,
    is_register: |name| register(name).is_some(),
    labels: |text| crate::lower::label_addresses(parse_tokens(&lex(text).ok()?).ok()?),
};

pub fn parse(src: &str) -> Result<Vec<Item>, Diagnostic> {
    let source = expand(src, &SOURCE)?;
    let mut tokens = lex(&source.text).map_err(|d| source.locate(d))?;
    for token in &mut tokens {
        token.line = source.line(token.line);
    }
    parse_tokens(&tokens)
}

pub(crate) fn parse_tokens(tokens: &[Token]) -> Result<Vec<Item>, Diagnostic> {
    let mut parser = Parser {
        tokens,
        pos: 0,
        intel: false,
        got: false,
        thread: Thread::None,
        decor: Decor::default(),
        prefixes: 0,
        table: false,
    };
    let mut items = Vec::new();
    while parser.pos < tokens.len() {
        parser.statement(&mut items)?;
    }
    // Compilers pad the call of `__tls_get_addr` with `.value 0x6666`, `data16` and `rex64`.
    let pad = |item: &Item| matches!(&item.kind, ItemKind::Instr(i) if matches!(i.mnemonic.as_str(), "rex64" | "data16") && i.operands.is_empty());
    for at in (0..items.len())
        .rev()
        .filter(|&at| pad(&items[at]))
        .collect::<Vec<_>>()
    {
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

/// The name of the address `%fs` starts at.
pub(crate) const THREAD: &str = "#fs";

/// What a thread-local variable's name stood for last.
#[derive(Clone, Copy, PartialEq)]
enum Thread {
    None,
    /// How far it is from the start of `%fs`.
    Offset,
    /// The `call` that turns what `@tlsdesc` gives into that distance.
    Call,
}

struct Parser<'a> {
    tokens: &'a [Token],
    pos: usize,
    intel: bool,
    got: bool,
    thread: Thread,
    decor: Decor,
    prefixes: u8,
    /// Whether an operand reads the table of addresses, like `x@GOTPCREL(%rip)`.
    table: bool,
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
            segment,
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

    fn eat(&mut self, tok: &Tok) -> bool {
        if &self.peek().tok == tok {
            self.pos += 1;
            true
        } else {
            false
        }
    }

    fn expect(&mut self, tok: Tok, what: &str) -> Result<(), Diagnostic> {
        if self.eat(&tok) {
            Ok(())
        } else {
            Err(self.error(format!("expected {what}")))
        }
    }

    fn skip_to_end(&mut self) {
        while self.peek().tok != Tok::End {
            self.pos += 1;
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

        // `{vex}` and `{evex}` pick an encoding, which only the length shows.
        let mut evex = None;
        if self.peek().tok == Tok::LBrace
            && matches!(self.peek_at(1), Some(Tok::Ident(word)) if word.to_ascii_lowercase().trim_start_matches('e').starts_with("vex"))
            && self.peek_at(2) == Some(&Tok::RBrace)
        {
            evex = Some(
                matches!(self.peek_at(1), Some(Tok::Ident(word)) if word.to_ascii_lowercase().starts_with('e')),
            );
            self.pos += 3;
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
                    "expected a label, directive or instruction",
                ));
            }
        };

        if name == ".intel_syntax" || name == ".att_syntax" {
            return self.syntax(token.line, token.col, &name);
        }

        let kind = if name.starts_with('.') {
            let args = if skips_args(&name) {
                self.skip_to_end();
                Vec::new()
            } else {
                self.directive_args()?
            };
            ItemKind::Directive { name, args }
        } else {
            self.prefixes = 0;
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
            self.decor = Decor::default();
            if self.peek().tok != Tok::End {
                loop {
                    if self.peek().tok == Tok::LBrace {
                        self.decorations()?;
                        if !self.eat(&Tok::Comma) {
                            break;
                        }
                        continue;
                    }
                    operand_cols.push(self.peek().col);
                    operands.push(if self.intel {
                        self.intel_operand(jump)?
                    } else {
                        self.att_operand(jump)?
                    });
                    self.decorations()?;
                    if !self.eat(&Tok::Comma) {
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
            // These have a byte more than what stands for them here: `call *x@tlsdesc(%rax)`, and
            // reads of the address table where the address itself has a shorter form.
            let longer = self.thread == Thread::Call
                || self.table
                    && (jump
                        || mnemonic == "push"
                        || mnemonic != "mov"
                            && matches!(operands.first(), Some(Operand::Reg(r)) if r.slot == 0));
            self.expect(Tok::End, "end of line")?;
            items.push(Item {
                line: token.line,
                col: token.col,
                kind: ItemKind::Instr(Instruction {
                    mnemonic,
                    decor: self.decor,
                    size,
                    src_size,
                    operands,
                    prefixes: self.prefixes + longer as u8,
                    evex,
                }),
                operand_cols,
            });
            return Ok(());
        };
        self.expect(Tok::End, "end of line")?;
        items.push(Item {
            line: token.line,
            col: token.col,
            kind,
            operand_cols: Vec::new(),
        });
        Ok(())
    }

    fn syntax(&mut self, line: u32, col: u32, name: &str) -> Result<(), Diagnostic> {
        let arg = match &self.peek().tok {
            Tok::Ident(word) => {
                let word = word.to_ascii_lowercase();
                self.pos += 1;
                Some(word)
            }
            _ => None,
        };
        self.expect(Tok::End, "end of line")?;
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

    // `notrack`, `ds` and `lock` do nothing without threads or CET; `rep ret` is GCC's return.
    fn prefixed(&mut self, name: String) -> Result<String, Diagnostic> {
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
        let Tok::Ident(next) = &self.peek().tok else {
            return Ok(name);
        };
        if !is_prefix {
            return Ok(name);
        }
        let next = next.clone();
        self.pos += 1;
        if lower.starts_with("rep") && !next.eq_ignore_ascii_case("ret") {
            return Ok(format!("{lower} {next}"));
        }
        self.prefixes += 1;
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
        while self.eat(&Tok::LBrace) {
            self.eat(&Tok::Percent);
            let Tok::Ident(word) = self.peek().tok.clone() else {
                return Err(self.error("expected a mask, `z`, a broadcast or a rounding mode"));
            };
            let word = word.to_ascii_lowercase();
            let rounding = ["rn", "rd", "ru", "rz"].iter().position(|r| *r == word);
            match (word.as_str(), register(&word)) {
                ("z", _) => self.decor.zero = true,
                ("sae", _) if !self.decor.sae => self.decor.sae = true,
                (_, Some(r)) if is_mask(r) && r.slot == K => {
                    return Err(self.error("`k0` can't be a mask: it stands for no mask here"));
                }
                (_, Some(r)) if is_mask(r) => self.decor.mask = Some(r),
                _ if word.starts_with("1to") => self.decor.broadcast = word[3..].parse().ok(),
                _ if rounding.is_some()
                    && !self.decor.sae
                    && self.peek_at(1) == Some(&Tok::Minus) =>
                {
                    self.pos += 1;
                    self.decor.rounding = rounding.map(|r| r as u32);
                    self.decor.sae = true;
                }
                _ => {
                    return Err(self.error("expected a mask, `z`, a broadcast or a rounding mode"));
                }
            }
            self.pos += 1;
            if self.decor.rounding.is_some()
                && matches!(&self.peek().tok, Tok::Ident(w) if w.eq_ignore_ascii_case("sae"))
            {
                self.pos += 1;
            }
            self.expect(Tok::RBrace, "`}`")?;
        }
        Ok(())
    }

    // What follows `st`: `(i)`, or nothing for the top of the stack.
    fn stack_register(&mut self) -> Result<RegRef, Diagnostic> {
        let mut n = 0;
        if self.eat(&Tok::LParen) {
            let Tok::Int(i @ 0..8) = self.peek().tok else {
                return Err(self.error("the x87 registers are st(0) to st(7)"));
            };
            n = i as u16;
            self.pos += 1;
            self.expect(Tok::RParen, "`)`")?;
        }
        Ok(RegRef {
            slot: crate::x87::ST + n,
            size: 10,
            high8: false,
        })
    }

    fn directive_args(&mut self) -> Result<Vec<Arg>, Diagnostic> {
        let mut args = Vec::new();
        if self.peek().tok == Tok::End {
            return Ok(args);
        }
        loop {
            if let (Tok::Minus, Some(&Tok::Float(v))) = (&self.peek().tok, self.peek_at(1)) {
                self.pos += 2;
                args.push(Arg::Float(-v));
                if !self.eat(&Tok::Comma) {
                    return Ok(args);
                }
                continue;
            }
            let arg = match self.peek().tok.clone() {
                Tok::Comma | Tok::End => Arg::Empty,
                Tok::Str(bytes) => {
                    self.pos += 1;
                    Arg::Str(bytes)
                }
                Tok::Float(v) => {
                    self.pos += 1;
                    Arg::Float(v)
                }
                Tok::At | Tok::Percent => {
                    self.pos += 1;
                    match &self.next().tok {
                        Tok::Ident(word) => Arg::Word(word.clone()),
                        _ => return Err(self.error("expected a section type")),
                    }
                }
                _ => Arg::Expr(self.expr()?),
            };
            args.push(arg);
            if !self.eat(&Tok::Comma) {
                return Ok(args);
            }
        }
    }

    fn symbol(&mut self) -> Result<String, Diagnostic> {
        let Tok::Ident(name) = &self.peek().tok else {
            return Err(self.error("expected a symbol"));
        };
        let mut name = name.clone();
        self.pos += 1;
        self.thread = Thread::None;
        // `@PLT` and `@GOTPCREL` say how to reach the symbol, and lasm has one way. There is one
        // thread, whose variables lie with the others: `__tls_get_addr` returns its argument.
        if self.peek().tok == Tok::At
            && let Some(Tok::Ident(suffix)) = self.peek_at(1)
        {
            let suffix = suffix.to_ascii_lowercase();
            self.got |= matches!(suffix.as_str(), "gotpcrel" | "gottpoff" | "tlsdesc");
            match suffix.as_str() {
                "tpoff" | "gottpoff" | "tlsdesc" | "dtpoff" => self.thread = Thread::Offset,
                "tlscall" => self.thread = Thread::Call,
                "tlsld" => name = THREAD.to_string(),
                _ => {}
            }
            if name == "_TLS_MODULE_BASE_" {
                name = THREAD.to_string();
            }
            self.pos += 2;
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
            return Err(self.error("expression is too complex for lasm"));
        }
        *slot = Some(name);
        if self.thread == Thread::Offset && !negative && expr.minus.is_none() {
            expr.minus = Some(THREAD.to_string());
        }
        Ok(())
    }

    fn expr(&mut self) -> Result<Expr, Diagnostic> {
        let mut expr = Expr::default();
        let mut negative = self.eat(&Tok::Minus);
        if !negative {
            self.eat(&Tok::Plus);
        }
        loop {
            match self.peek().tok.clone() {
                Tok::Int(n) => {
                    self.pos += 1;
                    expr.offset = if negative {
                        expr.offset.wrapping_sub(n)
                    } else {
                        expr.offset.wrapping_add(n)
                    };
                }
                Tok::Ident(_) => self.symbol_term(&mut expr, negative)?,
                _ => return Err(self.error("expected a number or symbol")),
            }
            negative = match self.peek().tok {
                Tok::Plus => false,
                Tok::Minus => true,
                _ => return Ok(expr),
            };
            self.pos += 1;
        }
    }
}
