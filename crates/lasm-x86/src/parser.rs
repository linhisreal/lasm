use lasm_ir::Diagnostic;

use crate::lexer::{Tok, Token, lex};

#[derive(Debug, Clone, PartialEq)]
pub struct Item {
    pub line: u32,
    pub col: u32,
    pub kind: ItemKind,
    pub operand_cols: Vec<u32>,
}

/// Operands are stored destination first, whichever syntax they were written in.
#[derive(Debug, Clone, PartialEq)]
pub enum ItemKind {
    Label(String),
    Directive {
        name: String,
        args: Vec<Arg>,
    },
    Instr {
        mnemonic: String,
        size: Option<u8>,
        src_size: Option<u8>,
        operands: Vec<Operand>,
    },
}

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

#[derive(Debug, Clone, Copy, PartialEq)]
pub struct RegRef {
    pub slot: u8,
    pub size: u8,
    pub high8: bool,
}

#[derive(Debug, Clone, PartialEq)]
pub struct Mem {
    pub fs: bool,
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

pub fn parse(src: &str) -> Result<Vec<Item>, Diagnostic> {
    let tokens = lex(src)?;
    let mut parser = Parser {
        tokens: &tokens,
        pos: 0,
        intel: false,
        got: false,
    };
    let mut items = Vec::new();
    while parser.pos < tokens.len() {
        parser.statement(&mut items)?;
    }
    Ok(items)
}

const GPR64: [&str; 16] = [
    "rax", "rcx", "rdx", "rbx", "rsp", "rbp", "rsi", "rdi", "r8", "r9", "r10", "r11", "r12", "r13",
    "r14", "r15",
];
const GPR32: [&str; 8] = ["eax", "ecx", "edx", "ebx", "esp", "ebp", "esi", "edi"];
const GPR16: [&str; 8] = ["ax", "cx", "dx", "bx", "sp", "bp", "si", "di"];
const GPR8: [&str; 8] = ["al", "cl", "dl", "bl", "spl", "bpl", "sil", "dil"];
const HIGH8: [&str; 4] = ["ah", "ch", "dh", "bh"];

pub const RIP: u8 = 255;

/// Looks up a register name without its `%`. `rip` comes back with slot `RIP`.
pub fn register(name: &str) -> Option<RegRef> {
    let name = name.to_ascii_lowercase();
    let reg = |n: usize, size| {
        Some(RegRef {
            slot: 2 * n as u8,
            size,
            high8: false,
        })
    };
    if name == "rip" {
        return Some(RegRef {
            slot: RIP,
            size: 8,
            high8: false,
        });
    }
    if let Some(n) = GPR64.iter().position(|r| *r == name) {
        return reg(n, 8);
    }
    if let Some(n) = GPR32.iter().position(|r| *r == name) {
        return reg(n, 4);
    }
    if let Some(n) = GPR16.iter().position(|r| *r == name) {
        return reg(n, 2);
    }
    if let Some(n) = GPR8.iter().position(|r| *r == name) {
        return reg(n, 1);
    }
    if let Some(n) = HIGH8.iter().position(|r| *r == name) {
        return Some(RegRef {
            slot: 2 * n as u8,
            size: 1,
            high8: true,
        });
    }
    for (prefix, size) in [("xmm", 16), ("ymm", 32)] {
        if let Some(n) = name.strip_prefix(prefix).and_then(|n| n.parse::<u8>().ok())
            && n < 16
        {
            return Some(RegRef {
                slot: 32 + 4 * n,
                size,
                high8: false,
            });
        }
    }
    let rest = name.strip_prefix('r')?;
    let digits: String = rest.chars().take_while(|c| c.is_ascii_digit()).collect();
    let n: usize = digits.parse().ok().filter(|n| (8..16).contains(n))?;
    match &rest[digits.len()..] {
        "d" => reg(n, 4),
        "w" => reg(n, 2),
        "b" | "l" => reg(n, 1),
        _ => None,
    }
}

const CONDITIONS: [&str; 30] = [
    "o", "no", "b", "c", "nae", "ae", "nb", "nc", "e", "z", "ne", "nz", "be", "na", "a", "nbe",
    "s", "ns", "p", "pe", "np", "po", "l", "nge", "ge", "nl", "le", "ng", "g", "nle",
];

const MNEMONICS: &[&str] = &[
    "mov", "movabs", "lea", "add", "sub", "adc", "sbb", "and", "or", "xor", "not", "neg", "inc",
    "dec", "cmp", "test", "push", "pop", "call", "jmp", "ret", "leave", "nop", "syscall", "xchg",
    "ud2", "hlt", "imul", "mul", "div", "idiv", "shl", "sal", "shr", "sar", "rol", "ror", "cbw",
    "cwde", "cdqe", "cwd", "cdq", "cqo", "movzx", "movsx", "movsxd", "endbr64", "movdqu", "movdqa",
    "movups", "movaps", "movd", "pxor", "xorps", "bts", "btr", "btc", "popcnt", "crc32",
];

fn is_mnemonic(name: &str) -> bool {
    if MNEMONICS.contains(&name) {
        return true;
    }
    ["j", "set", "cmov"].iter().any(|prefix| {
        name.strip_prefix(prefix)
            .is_some_and(|cond| CONDITIONS.contains(&cond))
    })
}

fn suffix_size(c: char) -> Option<u8> {
    match c {
        'b' => Some(1),
        'w' => Some(2),
        'l' => Some(4),
        'q' => Some(8),
        _ => None,
    }
}

/// Splits an AT&T mnemonic into its base name, operand size and, for extensions, source size.
fn att_mnemonic(name: &str) -> (String, Option<u8>, Option<u8>) {
    let name = name.to_ascii_lowercase();
    let renamed = match name.as_str() {
        "cbtw" => Some("cbw"),
        "cwtl" => Some("cwde"),
        "cltq" => Some("cdqe"),
        "cwtd" => Some("cwd"),
        "cltd" => Some("cdq"),
        "cqto" => Some("cqo"),
        _ => None,
    };
    if let Some(base) = renamed {
        return (base.to_string(), None, None);
    }
    if is_mnemonic(&name) || crate::sse::handles(&name) {
        return (name, None, None);
    }
    for (prefix, base) in [("movz", "movzx"), ("movs", "movsx")] {
        let mut sizes = name
            .strip_prefix(prefix)
            .filter(|rest| rest.len() == 2)
            .map(|rest| rest.chars().map(suffix_size))
            .into_iter()
            .flatten();
        if let (Some(Some(src)), Some(Some(dst))) = (sizes.next(), sizes.next()) {
            return (base.to_string(), Some(dst), Some(src));
        }
    }
    if let Some(last) = name.chars().last()
        && let Some(size) = suffix_size(last)
    {
        let base = &name[..name.len() - 1];
        if is_mnemonic(base) || crate::sse::handles(base) {
            return (base.to_string(), Some(size), None);
        }
    }
    (name, None, None)
}

fn is_jump(mnemonic: &str) -> bool {
    mnemonic == "call" || mnemonic.starts_with('j')
}

// Directives whose arguments lasm never reads, so their syntax is never checked.
fn skips_args(name: &str) -> bool {
    name.starts_with(".cfi_")
        || matches!(
            name,
            ".file"
                | ".ident"
                | ".type"
                | ".size"
                | ".loc"
                | ".globl"
                | ".global"
                | ".local"
                | ".weak"
                | ".hidden"
                | ".protected"
                | ".addrsig"
                | ".addrsig_sym"
        )
}

struct Parser<'a> {
    tokens: &'a [Token],
    pos: usize,
    intel: bool,
    got: bool,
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

        let token = self.next().clone();
        let name = match token.tok {
            Tok::End => return Ok(()),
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
            let mnemonic = self.prefixed(name)?;
            let (mnemonic, size, src_size) = if self.intel {
                (mnemonic.to_ascii_lowercase(), None, None)
            } else {
                att_mnemonic(&mnemonic)
            };
            let mut operands = Vec::new();
            let mut operand_cols = Vec::new();
            if self.peek().tok != Tok::End {
                loop {
                    operand_cols.push(self.peek().col);
                    let jump = is_jump(&mnemonic);
                    operands.push(if self.intel {
                        self.intel_operand(jump)?
                    } else {
                        self.att_operand(jump)?
                    });
                    if !self.eat(&Tok::Comma) {
                        break;
                    }
                }
            }
            if !self.intel {
                operands.reverse();
                operand_cols.reverse();
            }
            self.expect(Tok::End, "end of line")?;
            items.push(Item {
                line: token.line,
                col: token.col,
                kind: ItemKind::Instr {
                    mnemonic,
                    size,
                    src_size,
                    operands,
                },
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

    // `notrack`, `ds` and `lock` change nothing for a single-threaded program without CET.
    // `rep ret` is GCC's two-byte return; any other `rep` is a string instruction.
    fn prefixed(&mut self, name: String) -> Result<String, Diagnostic> {
        let lower = name.to_ascii_lowercase();
        let is_prefix = matches!(
            lower.as_str(),
            "notrack" | "ds" | "lock" | "bnd" | "rep" | "repz" | "repe" | "repnz" | "repne"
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
        self.prefixed(next)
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
        let name = name.clone();
        self.pos += 1;
        // `@PLT` and `@GOTPCREL` say how to reach the symbol, and lasm has one way.
        if self.peek().tok == Tok::At
            && let Some(Tok::Ident(suffix)) = self.peek_at(1)
        {
            self.got |= suffix.eq_ignore_ascii_case("gotpcrel");
            self.pos += 2;
        }
        Ok(name)
    }

    pub(crate) fn expr(&mut self) -> Result<Expr, Diagnostic> {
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
                Tok::Ident(_) => {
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
                }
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

    fn att_register(&mut self) -> Result<RegRef, Diagnostic> {
        self.expect(Tok::Percent, "`%`")?;
        let token = self.peek().clone();
        let Tok::Ident(name) = &token.tok else {
            return Err(self.error("expected a register name"));
        };
        self.pos += 1;
        register(name).ok_or_else(|| {
            Diagnostic::new(token.line, token.col, format!("unknown register `%{name}`"))
        })
    }

    fn att_operand(&mut self, jump: bool) -> Result<Operand, Diagnostic> {
        if self.eat(&Tok::Star) {
            return Ok(match self.att_operand(false)? {
                Operand::Imm(target) => Operand::Target(target),
                operand => Operand::Indirect(Box::new(operand)),
            });
        }
        self.got = false;
        if self.eat(&Tok::Dollar) {
            return Ok(Operand::Imm(self.expr()?));
        }
        let mut fs = false;
        if self.peek().tok == Tok::Percent {
            if let Some(Tok::Ident(seg)) = self.peek_at(1)
                && matches!(self.peek_at(2), Some(Tok::Colon))
            {
                if seg != "fs" {
                    return Err(self.error(format!("segment `%{seg}` is not supported")));
                }
                fs = true;
                self.pos += 3;
            } else {
                return Ok(Operand::Reg(self.att_register()?));
            }
        }
        let disp = if self.peek().tok == Tok::LParen {
            Expr::default()
        } else {
            self.expr()?
        };
        if !self.eat(&Tok::LParen) {
            if jump && !fs {
                return Ok(Operand::Target(disp));
            }
            return Ok(Operand::Mem(Mem {
                fs,
                base: None,
                index: None,
                scale: 1,
                disp,
                rip: false,
                size: None,
            }));
        }
        let base = if self.peek().tok == Tok::Percent {
            Some(self.att_register()?)
        } else {
            None
        };
        let (mut index, mut scale) = (None, 1);
        if self.eat(&Tok::Comma) {
            if self.peek().tok == Tok::Percent {
                index = Some(self.att_register()?);
            }
            if self.eat(&Tok::Comma) {
                scale = self.scale()?;
            }
        }
        self.expect(Tok::RParen, "`)`")?;
        Ok(self.got_load(Mem::new(fs, base, index, scale, disp)))
    }

    fn intel_register(&mut self) -> Option<RegRef> {
        let Tok::Ident(name) = &self.peek().tok else {
            return None;
        };
        if matches!(self.peek_at(1), Some(Tok::Colon)) {
            return None;
        }
        let reg = register(name)?;
        self.pos += 1;
        Some(reg)
    }

    fn keyword(&mut self, word: &str) -> bool {
        if matches!(&self.peek().tok, Tok::Ident(w) if w.eq_ignore_ascii_case(word)) {
            self.pos += 1;
            true
        } else {
            false
        }
    }

    fn ptr_size(&mut self) -> Option<u8> {
        let Tok::Ident(word) = &self.peek().tok else {
            return None;
        };
        let size = match word.to_ascii_uppercase().as_str() {
            "BYTE" => 1,
            "WORD" => 2,
            "DWORD" => 4,
            "QWORD" => 8,
            "XMMWORD" => 16,
            "YMMWORD" => 32,
            _ => return None,
        };
        match self.peek_at(1) {
            Some(Tok::Ident(ptr)) if ptr.eq_ignore_ascii_case("ptr") => {
                self.pos += 2;
                Some(size)
            }
            _ => None,
        }
    }

    fn intel_operand(&mut self, jump: bool) -> Result<Operand, Diagnostic> {
        let wrap = |operand| {
            if jump {
                Operand::Indirect(Box::new(operand))
            } else {
                operand
            }
        };
        // GCC writes indirect jumps and calls through memory as `[QWORD PTR disp[base]]`.
        if self.peek().tok == Tok::LBracket
            && matches!(self.peek_at(2), Some(Tok::Ident(ptr)) if ptr.eq_ignore_ascii_case("ptr"))
        {
            self.pos += 1;
            let operand = self.intel_operand(jump)?;
            self.expect(Tok::RBracket, "`]`")?;
            return Ok(operand);
        }
        self.got = false;
        let size = self.ptr_size();
        // `si[rip]` names a symbol: a register is never followed by `[`.
        if self.peek_at(1) != Some(&Tok::LBracket)
            && let Some(reg) = self.intel_register()
        {
            return Ok(wrap(Operand::Reg(reg)));
        }
        if size.is_none() && self.keyword("offset") {
            if matches!(&self.peek().tok, Tok::Ident(w) if w.eq_ignore_ascii_case("flat"))
                && matches!(self.peek_at(1), Some(Tok::Colon))
            {
                self.pos += 2;
            }
            return Ok(Operand::Imm(self.expr()?));
        }
        let mut fs = false;
        if let Tok::Ident(seg) = &self.peek().tok
            && matches!(self.peek_at(1), Some(Tok::Colon))
        {
            if !seg.eq_ignore_ascii_case("fs") {
                return Err(self.error(format!("segment `{seg}` is not supported")));
            }
            fs = true;
            self.pos += 2;
        }
        let mut disp = if self.peek().tok == Tok::LBracket {
            Expr::default()
        } else {
            self.expr()?
        };
        if !self.eat(&Tok::LBracket) {
            if !fs && size.is_none() {
                if jump {
                    return Ok(Operand::Target(disp));
                }
                if disp.sym.is_none() && disp.minus.is_none() {
                    return Ok(Operand::Imm(disp));
                }
            }
            let mem = Mem {
                size,
                ..Mem::new(fs, None, None, 1, disp)
            };
            return Ok(wrap(Operand::Mem(mem)));
        }
        let (mut base, mut index, mut scale) = (None, None, 1);
        let mut negative = self.eat(&Tok::Minus);
        if !negative {
            self.eat(&Tok::Plus);
        }
        loop {
            if let Some(reg) = self.intel_register() {
                if negative {
                    return Err(self.error("a register can't be subtracted"));
                }
                if self.eat(&Tok::Star) {
                    index = Some(reg);
                    scale = self.scale()?;
                } else if base.is_none() {
                    base = Some(reg);
                } else {
                    index = Some(reg);
                }
            } else if matches!(self.peek_at(1), Some(Tok::Star)) {
                scale = self.scale()?;
                self.pos += 1;
                index = Some(
                    self.intel_register()
                        .ok_or_else(|| self.error("expected an index register"))?,
                );
            } else {
                match self.peek().tok.clone() {
                    Tok::Int(n) => {
                        self.pos += 1;
                        disp.offset = if negative {
                            disp.offset.wrapping_sub(n)
                        } else {
                            disp.offset.wrapping_add(n)
                        };
                    }
                    Tok::Ident(_) => {
                        let name = self.symbol()?;
                        let slot = if negative {
                            &mut disp.minus
                        } else {
                            &mut disp.sym
                        };
                        if slot.is_some() {
                            return Err(self.error("expression is too complex for lasm"));
                        }
                        *slot = Some(name);
                    }
                    _ => return Err(self.error("expected a register, number or symbol")),
                }
            }
            negative = match self.peek().tok {
                Tok::Plus => false,
                Tok::Minus => true,
                _ => break,
            };
            self.pos += 1;
        }
        self.expect(Tok::RBracket, "`]`")?;
        let mem = Mem {
            size,
            ..Mem::new(fs, base, index, scale, disp)
        };
        Ok(match self.got_load(mem) {
            Operand::Imm(target) if jump => Operand::Target(target),
            operand => wrap(operand),
        })
    }

    // There is no GOT: loading a symbol's GOT slot gives the symbol's address.
    fn got_load(&self, mem: Mem) -> Operand {
        if self.got && mem.rip && mem.index.is_none() {
            Operand::Imm(mem.disp)
        } else {
            Operand::Mem(mem)
        }
    }

    fn scale(&mut self) -> Result<u8, Diagnostic> {
        match self.peek().tok {
            Tok::Int(n @ (1 | 2 | 4 | 8)) => {
                self.pos += 1;
                Ok(n as u8)
            }
            _ => Err(self.error("scale must be 1, 2, 4 or 8")),
        }
    }
}

impl Mem {
    fn new(fs: bool, base: Option<RegRef>, index: Option<RegRef>, scale: u8, disp: Expr) -> Self {
        let rip = base.is_some_and(|b| b.slot == RIP);
        Mem {
            fs,
            base: base.filter(|b| b.slot != RIP),
            index,
            scale,
            disp,
            rip,
            size: None,
        }
    }
}
