use lasm_asm::Expr;
use lasm_ir::Diagnostic;

use super::registers::register;
use super::{Mem, Operand, Parser, RegRef};
use crate::lexer::Tok;

impl Parser<'_> {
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

    pub(crate) fn att_operand(&mut self, jump: bool) -> Result<Operand, Diagnostic> {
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
}
