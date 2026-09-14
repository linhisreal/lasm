use lasm_asm::source::{Dialect, expand};
use lasm_ir::Diagnostic;

use crate::lexer::{Tok, Token, lex};

pub use lasm_asm::{Arg, Expr};

pub type Item = lasm_asm::Item<Instruction>;
pub type ItemKind = lasm_asm::ItemKind<Instruction>;

#[derive(Debug, Clone, PartialEq)]
pub struct Instruction {
    pub mnemonic: String,
    pub operands: Vec<Operand>,
    /// Whether it was written with `c.`.
    pub compressed: bool,
}

#[derive(Debug, Clone, PartialEq)]
pub enum Operand {
    Reg(u8),
    FReg(u8),
    VReg(u8),
    /// `v0.t`, which runs only the elements whose bit in v0 is set.
    Masked,
    Imm(i64),
    Sym(String, i64),
    /// `a - b + 4`, which only data has.
    Distance(String, String, i64),
    Hi(String, i64),
    Lo(String, i64),
    PcrelHi(String, i64),
    /// `%pcrel_lo(label)`: the low part of what the `%pcrel_hi` at `label` addresses.
    PcrelLo(String),
    Mem {
        offset: Box<Operand>,
        base: u8,
    },
    Str(Vec<u8>),
    Float(f64),
    /// `{ra, s0-s3}`: `ra` and how many `s` registers.
    Saved(u8),
}

pub(crate) const SOURCE: Dialect = Dialect {
    comments: &["#", "//"],
    dollar_names: true,
    percent_registers: false,
    operand_chars: "",
    word: 4,
    folds: true,
    is_register: |name| register(name).is_some() || float_register(name).is_some(),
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
        vector: false,
        data: false,
        names: Names::Never,
    };
    let mut items = Vec::new();
    while parser.pos < tokens.len() {
        parser.statement(&mut items)?;
    }
    add_got(&mut items);
    Ok(items)
}

/// Adds the word with the address of each symbol that `%got_pcrel_hi` names.
fn add_got(items: &mut Vec<Item>) {
    let mut slots: Vec<(String, u32)> = Vec::new();
    for item in items.iter() {
        if let ItemKind::Instr(i) = &item.kind
            && let Some(Operand::PcrelHi(slot, _)) = i.operands.last()
            && slot.ends_with(GOT_SLOT)
            && slots.iter().all(|(known, _)| known != slot)
        {
            slots.push((slot.clone(), item.line));
        }
    }
    let mut add = |line, kind| {
        items.push(Item {
            line,
            col: 0,
            kind,
            operand_cols: Vec::new(),
        })
    };
    let directive = |name: &str, sym: Option<&str>, offset| ItemKind::Directive {
        name: name.into(),
        args: vec![Arg::Expr(Expr {
            sym: sym.map(str::to_string),
            offset,
            ..Expr::default()
        })],
    };
    for (k, (slot, line)) in slots.iter().enumerate() {
        if k == 0 {
            add(*line, directive(".section", Some(".data"), 0));
            add(*line, directive(".p2align", None, 2));
        }
        add(*line, ItemKind::Label(slot.clone()));
        let symbol = slot.trim_end_matches(GOT_SLOT);
        add(*line, directive(".word", Some(symbol), 0));
    }
}

fn arg(operand: Operand, line: u32, col: u32) -> Result<Arg, Diagnostic> {
    Ok(match operand {
        Operand::Imm(offset) => Arg::Expr(Expr {
            offset,
            ..Expr::default()
        }),
        Operand::Sym(sym, offset) => Arg::Expr(Expr {
            sym: Some(sym),
            minus: None,
            offset,
            shift: 0,
        }),
        Operand::Distance(sym, minus, offset) => Arg::Expr(Expr {
            sym: Some(sym),
            minus: Some(minus),
            offset,
            shift: 0,
        }),
        Operand::Str(bytes) => Arg::Str(bytes),
        Operand::Float(value) => Arg::Float(value),
        _ => return Err(Diagnostic::new(line, col, "expected a number or symbol")),
    })
}

pub const ABI: [&str; 32] = [
    "zero", "ra", "sp", "gp", "tp", "t0", "t1", "t2", "s0", "s1", "a0", "a1", "a2", "a3", "a4",
    "a5", "a6", "a7", "s2", "s3", "s4", "s5", "s6", "s7", "s8", "s9", "s10", "s11", "t3", "t4",
    "t5", "t6",
];

pub const FABI: [&str; 32] = [
    "ft0", "ft1", "ft2", "ft3", "ft4", "ft5", "ft6", "ft7", "fs0", "fs1", "fa0", "fa1", "fa2",
    "fa3", "fa4", "fa5", "fa6", "fa7", "fs2", "fs3", "fs4", "fs5", "fs6", "fs7", "fs8", "fs9",
    "fs10", "fs11", "ft8", "ft9", "ft10", "ft11",
];

fn float_register(name: &str) -> Option<u8> {
    if let Some(index) = FABI.iter().position(|abi| *abi == name) {
        return Some(index as u8);
    }
    let number: u8 = name.strip_prefix('f')?.parse().ok()?;
    (number < 32).then_some(number)
}

fn register(name: &str) -> Option<u8> {
    if name == "fp" {
        return Some(8);
    }
    if let Some(index) = ABI.iter().position(|abi| *abi == name) {
        return Some(index as u8);
    }
    let number: u8 = name.strip_prefix('x')?.parse().ok()?;
    (number < 32).then_some(number)
}

// Only a vector instruction's operands: elsewhere `v1` can be a label.
fn vector_register(name: &str) -> Option<Operand> {
    if name == "v0.t" {
        return Some(Operand::Masked);
    }
    let number: u8 = name.strip_prefix('v')?.parse().ok()?;
    (number < 32).then_some(Operand::VReg(number))
}

fn saved_number(register: u8) -> Option<u8> {
    match register {
        8 | 9 => Some(register - 8),
        18..=27 => Some(register - 16),
        _ => None,
    }
}

// A register-shaped name out of range (a9, x40) is a typo, not an undefined symbol.
fn looks_like_register(name: &str) -> bool {
    let mut chars = name.chars();
    matches!(chars.next(), Some('x' | 'a' | 't' | 's'))
        && !chars.as_str().is_empty()
        && chars.all(|c| c.is_ascii_digit())
}

const SKIPPED: &[&str] = &[
    "size",
    "type",
    "file",
    "ident",
    "addrsig",
    "addrsig_sym",
    "option",
    "loc",
    "globl",
    "global",
    "local",
    "weak",
    "hidden",
    "protected",
    "internal",
];

// Where a name is a symbol even if a register has it, as GNU as reads it.
#[derive(Clone, Copy, PartialEq)]
enum Names {
    Never,
    Last,
    First,
    Always,
}

fn names(mnemonic: &str) -> Names {
    let word = mnemonic.trim_start_matches("c.");
    match word {
        _ if mnemonic.starts_with('.') => Names::Always,
        "jump" => Names::First,
        "call" | "tail" | "j" | "jal" | "la" | "lla" | "lga" | "la.tls.ie" | "la.tls.gd"
        | "beq" | "bne" | "blt" | "bge" | "bltu" | "bgeu" | "bgt" | "ble" | "bgtu" | "bleu"
        | "beqz" | "bnez" | "bltz" | "bgez" | "blez" | "bgtz" => Names::Last,
        _ => Names::Never,
    }
}

const RELOCATIONS: [&str; 10] = [
    "hi",
    "lo",
    "pcrel_hi",
    "pcrel_lo",
    "got_pcrel_hi",
    "tprel_hi",
    "tprel_lo",
    "tprel_add",
    "tls_gd_pcrel_hi",
    "tls_ie_pcrel_hi",
];

/// What a symbol's name ends with for the word that holds its address.
pub(crate) const GOT_SLOT: &str = "#got";

struct Parser<'a> {
    tokens: &'a [Token],
    pos: usize,
    vector: bool,
    /// The line is a directive.
    data: bool,
    names: Names,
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
            let mut args = Vec::new();
            let mut on = true;
            loop {
                match &self.next().tok {
                    Tok::End => break,
                    Tok::Minus => on = false,
                    Tok::Ident(word) if directive == "option" => {
                        let sign = if std::mem::replace(&mut on, true) {
                            ""
                        } else {
                            "-"
                        };
                        args.push(Arg::Word(format!("{sign}{word}")));
                    }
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
        self.data = name.starts_with('.');
        self.vector = name.starts_with(['v', 'V']);
        self.names = names(&name.to_ascii_lowercase());
        let relaxes = matches!(self.names, Names::Never) && name.eq_ignore_ascii_case("add");
        let (mut operands, operand_cols) = self.operands()?;
        if relaxes && operands.len() == 4 && matches!(operands[3], Operand::Hi(..)) {
            // `%tprel_add` only tells the linker about the instruction.
            operands.pop();
        }
        let kind = if name.starts_with('.') {
            let args = operands
                .into_iter()
                .zip(&operand_cols)
                .map(|(operand, &col)| arg(operand, token.line, col))
                .collect::<Result<_, _>>()?;
            ItemKind::Directive { name, args }
        } else {
            ItemKind::Instr(Instruction {
                mnemonic: name.to_ascii_lowercase(),
                operands,
                compressed: false,
            })
        };
        items.push(Item {
            line: token.line,
            col: token.col,
            kind,
            operand_cols,
        });
        Ok(())
    }

    fn operands(&mut self) -> Result<(Vec<Operand>, Vec<u32>), Diagnostic> {
        let mut operands = Vec::new();
        let mut cols = Vec::new();
        if self.peek().tok == Tok::End {
            self.pos += 1;
            return Ok((operands, cols));
        }
        loop {
            cols.push(self.peek().col);
            // `.p2align 4, , 15` leaves the fill out.
            operands.push(match self.peek().tok {
                Tok::Comma if self.data => Operand::Imm(0),
                _ => self.operand()?,
            });
            match self.next().tok {
                Tok::Comma => continue,
                Tok::End => return Ok((operands, cols)),
                _ => {
                    self.pos -= 1;
                    return Err(self.error("expected `,` or end of line"));
                }
            }
        }
    }

    fn operand(&mut self) -> Result<Operand, Diagnostic> {
        let token = self.next().clone();
        let offset = match token.tok {
            Tok::Str(bytes) => return Ok(Operand::Str(bytes)),
            Tok::Float(value) => return Ok(Operand::Float(value)),
            Tok::Ident(name) => {
                let symbol = match self.names {
                    Names::Never => false,
                    Names::Last => self.peek().tok != Tok::Comma,
                    Names::First => self.peek().tok == Tok::Comma,
                    Names::Always => true,
                };
                if symbol {
                    let name = name.strip_suffix("@plt").unwrap_or(&name).to_string();
                    return self.symbol(name);
                }
                if self.vector
                    && let Some(operand) = vector_register(&name)
                {
                    return Ok(operand);
                }
                if let Some(reg) = register(&name) {
                    return Ok(Operand::Reg(reg));
                }
                if let Some(reg) = float_register(&name) {
                    return Ok(Operand::FReg(reg));
                }
                if looks_like_register(&name) {
                    return Err(Diagnostic::new(
                        token.line,
                        token.col,
                        format!("unknown register `{name}`"),
                    ));
                }
                let name = name
                    .strip_suffix("@plt")
                    .map_or(name.clone(), str::to_string);
                self.symbol(name)?
            }
            Tok::Int(value) => Operand::Imm(value),
            Tok::Minus => match self.next().tok {
                Tok::Int(value) => Operand::Imm(-value),
                Tok::Float(value) => return Ok(Operand::Float(-value)),
                _ => {
                    return Err(Diagnostic::new(
                        token.line,
                        token.col,
                        "expected a number after `-`",
                    ));
                }
            },
            Tok::Percent => self.relocation()?,
            Tok::LBrace => return self.saved_registers(),
            Tok::LParen => {
                self.pos -= 1;
                Operand::Imm(0)
            }
            _ => {
                return Err(Diagnostic::new(
                    token.line,
                    token.col,
                    "expected an operand",
                ));
            }
        };
        if self.peek().tok != Tok::LParen {
            return Ok(offset);
        }
        self.pos += 1;
        let base = match &self.peek().tok {
            Tok::Ident(name) => register(name),
            _ => None,
        }
        .ok_or_else(|| self.error("expected a base register"))?;
        self.pos += 1;
        self.expect(Tok::RParen, "`)`")?;
        Ok(Operand::Mem {
            offset: Box::new(offset),
            base,
        })
    }

    // Ranges join as `s` numbers, so `s0-s3` and `x8-x9, x18-x19` are the same list.
    fn saved_registers(&mut self) -> Result<Operand, Diagnostic> {
        let start = self.pos;
        let count = self.saved_count();
        if let Some(count) = count.filter(|&n| n <= 12 && n != 11) {
            self.expect(Tok::RBrace, "`}`")?;
            return Ok(Operand::Saved(count));
        }
        self.pos = start;
        Err(self.error("expected a list like `ra`, `ra, s0` or `ra, s0-s3` in `{}`"))
    }

    fn saved_count(&mut self) -> Option<u8> {
        if self.list_register()? != 1 {
            return None;
        }
        let mut count = 0;
        while self.peek().tok == Tok::Comma {
            self.pos += 1;
            if saved_number(self.list_register()?)? != count {
                return None;
            }
            count += 1;
            if self.peek().tok == Tok::Minus {
                self.pos += 1;
                let last = saved_number(self.list_register()?)?;
                if last < count {
                    return None;
                }
                count = last + 1;
            }
        }
        Some(count)
    }

    fn list_register(&mut self) -> Option<u8> {
        let Tok::Ident(name) = &self.peek().tok else {
            return None;
        };
        let found = register(name)?;
        self.pos += 1;
        Some(found)
    }

    fn symbol(&mut self, name: String) -> Result<Operand, Diagnostic> {
        if self.data
            && self.peek().tok == Tok::Minus
            && let Some(Tok::Ident(minus)) = self.peek_at(1).cloned()
        {
            self.pos += 2;
            return Ok(Operand::Distance(name, minus, self.symbol_offset()?));
        }
        Ok(Operand::Sym(name, self.symbol_offset()?))
    }

    fn symbol_offset(&mut self) -> Result<i64, Diagnostic> {
        let sign = match self.peek().tok {
            Tok::Plus => 1,
            Tok::Minus => -1,
            _ => return Ok(0),
        };
        self.pos += 1;
        match self.next().tok {
            Tok::Int(value) => Ok(sign * value),
            _ => {
                self.pos -= 1;
                Err(self.error("expected a number after the symbol's `+` or `-`"))
            }
        }
    }

    fn relocation(&mut self) -> Result<Operand, Diagnostic> {
        let kind = match &self.peek().tok {
            Tok::Ident(kind) if RELOCATIONS.contains(&kind.as_str()) => kind.clone(),
            _ => {
                return Err(self.error("expected `hi`, `lo`, `pcrel_hi` or `pcrel_lo` after `%`"));
            }
        };
        self.pos += 1;
        self.expect(Tok::LParen, "`(`")?;
        let Tok::Ident(symbol) = self.peek().tok.clone() else {
            return Err(self.error("expected a symbol"));
        };
        self.pos += 1;
        let offset = self.symbol_offset()?;
        self.expect(Tok::RParen, "`)`")?;
        Ok(match kind.as_str() {
            // There is one thread, whose pointer is 0, so its variables are like any others and
            // `__tls_get_addr` returns its argument.
            "hi" | "tprel_hi" | "tprel_add" => Operand::Hi(symbol, offset),
            "lo" | "tprel_lo" => Operand::Lo(symbol, offset),
            "pcrel_hi" | "tls_gd_pcrel_hi" => Operand::PcrelHi(symbol, offset),
            "got_pcrel_hi" | "tls_ie_pcrel_hi" => {
                Operand::PcrelHi(format!("{symbol}{GOT_SLOT}"), offset)
            }
            _ => Operand::PcrelLo(symbol),
        })
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn instr(src: &str) -> Vec<Operand> {
        let items = parse(src).unwrap();
        match &items.last().unwrap().kind {
            ItemKind::Instr(Instruction { operands, .. }) => operands.clone(),
            other => panic!("expected an instruction, got {other:?}"),
        }
    }

    #[test]
    fn parses_label_and_instr() {
        let items = parse("main: addi a0, zero, 5").unwrap();
        assert_eq!(
            items,
            vec![
                Item {
                    line: 1,
                    col: 1,
                    kind: ItemKind::Label("main".into()),
                    operand_cols: vec![],
                },
                Item {
                    line: 1,
                    col: 7,
                    kind: ItemKind::Instr(Instruction {
                        mnemonic: "addi".into(),
                        operands: vec![Operand::Reg(10), Operand::Reg(0), Operand::Imm(5)],
                        compressed: false,
                    }),
                    operand_cols: vec![12, 16, 22],
                },
            ]
        );
    }

    #[test]
    fn parses_mem_operand() {
        assert_eq!(
            instr("lw t0, -4(sp)"),
            vec![
                Operand::Reg(5),
                Operand::Mem {
                    offset: Box::new(Operand::Imm(-4)),
                    base: 2
                }
            ]
        );
    }

    #[test]
    fn parses_hi_lo() {
        let items = parse("lui a0, %hi(msg)\naddi a0, a0, %lo(msg)").unwrap();
        let ItemKind::Instr(Instruction {
            operands: first, ..
        }) = &items[0].kind
        else {
            panic!()
        };
        let ItemKind::Instr(Instruction {
            operands: second, ..
        }) = &items[1].kind
        else {
            panic!()
        };
        assert_eq!(first[1], Operand::Hi("msg".into(), 0));
        assert_eq!(second[2], Operand::Lo("msg".into(), 0));
        assert_eq!(items[1].line, 2);
    }

    #[test]
    fn parses_directive_string() {
        let items = parse(".asciz \"hi\\n\"").unwrap();
        assert_eq!(
            items[0].kind,
            ItemKind::Directive {
                name: ".asciz".into(),
                args: vec![Arg::Str(b"hi\n".to_vec())]
            }
        );
    }

    #[test]
    fn directive_args_are_expressions() {
        let items = parse(".word msg+4, -7").unwrap();
        let sym = Expr {
            sym: Some("msg".into()),
            minus: None,
            offset: 4,
            shift: 0,
        };
        let number = Expr {
            offset: -7,
            ..Expr::default()
        };
        assert_eq!(
            items[0].kind,
            ItemKind::Directive {
                name: ".word".into(),
                args: vec![Arg::Expr(sym), Arg::Expr(number)]
            }
        );
    }

    #[test]
    fn a_relocation_is_no_directive_arg() {
        let err = parse(".word 1, %lo(msg)").unwrap_err();
        assert_eq!(
            (err.col, err.message.as_str()),
            (10, "expected a number or symbol")
        );
    }

    #[test]
    fn parses_char_and_hex() {
        let items = parse("li a0, 'A'; li a1, 0xff").unwrap();
        let ItemKind::Instr(Instruction {
            operands: first, ..
        }) = &items[0].kind
        else {
            panic!()
        };
        let ItemKind::Instr(Instruction {
            operands: second, ..
        }) = &items[1].kind
        else {
            panic!()
        };
        assert_eq!(first[1], Operand::Imm(65));
        assert_eq!(second[1], Operand::Imm(255));
    }

    #[test]
    fn rejects_bad_register() {
        let err = parse("add a0, a9, a1").unwrap_err();
        assert_eq!((err.line, err.col), (1, 9));
        assert!(err.message.contains("a9"), "{}", err.message);
    }

    #[test]
    fn parses_symbol_offsets() {
        assert_eq!(instr("la a0, msg+4")[1], Operand::Sym("msg".into(), 4));
        assert_eq!(
            instr("lui a0, %hi(msg-8)")[1],
            Operand::Hi("msg".into(), -8)
        );
    }

    #[test]
    fn parses_numeric_labels() {
        let items = parse("1: j 1b").unwrap();
        assert_eq!(items[0].kind, ItemKind::Label("1".into()));
        let ItemKind::Instr(Instruction { operands, .. }) = &items[1].kind else {
            panic!()
        };
        assert_eq!(operands[0], Operand::Sym("1b".into(), 0));
    }

    #[test]
    fn end_of_line_column_counts_characters() {
        let err = parse(".ascii \"é\",").unwrap_err();
        assert_eq!((err.line, err.col), (1, 12));
    }

    #[test]
    fn rejects_unterminated_string() {
        let err = parse(".ascii \"abc").unwrap_err();
        assert_eq!(err.line, 1);
    }
}
