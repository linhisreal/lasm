use lasm_asm::Expr;
use lasm_ir::Diagnostic;

use super::registers::register;
use super::{Mem, Operand, Parser, RegRef, Segment};
use crate::lexer::Tok;

impl Parser<'_> {
    fn intel_register(&mut self) -> Option<RegRef> {
        if self.peek().tok == Tok::Percent {
            self.pos += 1;
            let found = self.intel_register();
            if found.is_none() {
                self.pos -= 1;
            }
            return found;
        }
        let Tok::Ident(name) = &self.peek().tok else {
            return None;
        };
        if matches!(self.peek_at(1), Some(Tok::Colon)) {
            return None;
        }
        if name.eq_ignore_ascii_case("st") && self.peek_at(1) != Some(&Tok::LBracket) {
            self.pos += 1;
            return self.stack_register().ok();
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
            "QWORD" | "MMWORD" => 8,
            "TBYTE" => 10,
            "XMMWORD" => 16,
            "YMMWORD" => 32,
            "ZMMWORD" => 64,
            _ => return None,
        };
        match self.peek_at(1) {
            Some(Tok::Ident(ptr)) if ptr.eq_ignore_ascii_case("ptr") => {
                self.pos += 2;
                Some(size)
            }
            Some(Tok::Ident(word)) if word.eq_ignore_ascii_case("bcst") => {
                self.pos += 2;
                self.decor.broadcast = Some(0);
                Some(size)
            }
            _ => None,
        }
    }

    pub(crate) fn intel_operand(&mut self, jump: bool) -> Result<Operand, Diagnostic> {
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
        let mut segment = None;
        if let Tok::Ident(seg) = &self.peek().tok
            && matches!(self.peek_at(1), Some(Tok::Colon))
        {
            segment = Segment::named(seg);
            if segment.is_none() {
                return Err(self.error(format!("segment `{seg}` is not supported")));
            }
            self.pos += 2;
        }
        let mut disp = if self.peek().tok == Tok::LBracket {
            Expr::default()
        } else {
            self.expr()?
        };
        if !self.eat(&Tok::LBracket) {
            if segment.is_none() && size.is_none() {
                if jump {
                    return Ok(Operand::Target(disp));
                }
                if disp.sym.is_none() && disp.minus.is_none() {
                    return Ok(Operand::Imm(disp));
                }
            }
            let mem = Mem {
                size,
                ..Mem::new(segment, None, None, 1, disp)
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
            ..Mem::new(segment, base, index, scale, disp)
        };
        Ok(match self.got_load(mem) {
            Operand::Imm(target) if jump => Operand::Target(target),
            operand => wrap(operand),
        })
    }

    // There is no GOT: loading a symbol's GOT slot gives the symbol's address.
    pub(crate) fn got_load(&self, mem: Mem) -> Operand {
        if self.got && mem.rip && mem.index.is_none() {
            Operand::Imm(mem.disp)
        } else {
            Operand::Mem(mem)
        }
    }

    pub(crate) fn scale(&mut self) -> Result<u8, Diagnostic> {
        match self.peek().tok {
            Tok::Int(n @ (1 | 2 | 4 | 8)) => {
                self.pos += 1;
                Ok(n as u8)
            }
            _ => Err(self.error("scale must be 1, 2, 4 or 8")),
        }
    }
}
