use lasm_asm::Expr;
use lasm_ir::Diagnostic;

use super::registers::register;
use super::{Mem, Operand, Parser, RegRef, Segment};
use lasm_asm::lex::Tok;

impl Parser<'_> {
    fn att_register(&mut self) -> Result<RegRef, Diagnostic> {
        self.at.expect(Tok::Percent, "`%`")?;
        let token = self.at.peek();
        let Tok::Ident(name) = &token.tok else {
            return Err(self.at.error("expected a register name"));
        };
        self.at.pos += 1;
        if name.eq_ignore_ascii_case("st") {
            return self.stack_register();
        }
        register(name).ok_or_else(|| token.error(format!("unknown register `%{name}`")))
    }

    pub(crate) fn att_operand(&mut self, jump: bool) -> Result<Operand, Diagnostic> {
        if self.at.eat(&Tok::Star) {
            return Ok(match self.att_operand(false)? {
                Operand::Imm(target) => Operand::Target(target),
                operand => Operand::Indirect(Box::new(operand)),
            });
        }
        self.got = false;
        if self.at.eat(&Tok::Dollar) {
            return Ok(Operand::Imm(self.expr()?));
        }
        let mut segment = None;
        if self.at.peek().tok == Tok::Percent {
            if let Some(Tok::Ident(seg)) = self.at.peek_at(1)
                && matches!(self.at.peek_at(2), Some(Tok::Colon))
            {
                segment = Segment::named(seg);
                if segment.is_none() {
                    return Err(self.at.error(format!("segment `%{seg}` is not supported")));
                }
                self.at.pos += 3;
            } else {
                return Ok(Operand::Reg(self.att_register()?));
            }
        }
        let disp = if self.at.peek().tok == Tok::LParen {
            Expr::default()
        } else {
            self.expr()?
        };
        if !self.at.eat(&Tok::LParen) {
            if jump && segment.is_none() {
                return Ok(Operand::Target(disp));
            }
            return Ok(Operand::Mem(Mem {
                segment,
                base: None,
                index: None,
                scale: 1,
                disp,
                rip: false,
                size: None,
            }));
        }
        let base = if self.at.peek().tok == Tok::Percent {
            Some(self.att_register()?)
        } else {
            None
        };
        let (mut index, mut scale) = (None, 1);
        if self.at.eat(&Tok::Comma) {
            if self.at.peek().tok == Tok::Percent {
                index = Some(self.att_register()?);
            }
            if self.at.eat(&Tok::Comma) {
                scale = self.scale()?;
            }
        }
        self.at.expect(Tok::RParen, "`)`")?;
        Ok(self.got_load(Mem::new(segment, base, index, scale, disp)))
    }
}
