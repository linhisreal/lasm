//! Constant arithmetic in operands.

use lasm_asm::lex::Tok;
use lasm_ir::Diagnostic;

use super::Parser;

impl Parser<'_> {
    // `+ 8`, `- 4` and the like after a symbol.
    pub(super) fn offset(&mut self) -> Result<i64, Diagnostic> {
        let mut total = 0;
        while matches!(self.at.peek().tok, Tok::Plus | Tok::Minus) {
            total += self.number()?;
        }
        Ok(total)
    }

    // A constant expression; as in GNU `as`, `|`, `&` and `^` bind tighter than `+` and `-`.
    pub(super) fn number(&mut self) -> Result<i64, Diagnostic> {
        let mut value = self.bits()?;
        loop {
            match self.at.peek().tok {
                Tok::Plus => {
                    self.at.pos += 1;
                    value = value.wrapping_add(self.bits()?);
                }
                Tok::Minus => {
                    self.at.pos += 1;
                    value = value.wrapping_sub(self.bits()?);
                }
                _ => return Ok(value),
            }
        }
    }

    pub(super) fn bits(&mut self) -> Result<i64, Diagnostic> {
        let mut value = self.term()?;
        loop {
            let tok = self.at.peek().tok.clone();
            if !matches!(tok, Tok::Or | Tok::And | Tok::Caret) {
                return Ok(value);
            }
            self.at.pos += 1;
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
            match self.at.peek().tok {
                Tok::Star => {
                    self.at.pos += 1;
                    value = value.wrapping_mul(self.factor()?);
                }
                Tok::Shr => {
                    self.at.pos += 1;
                    value = value.wrapping_shr(self.factor()? as u32);
                }
                Tok::Shl => {
                    self.at.pos += 1;
                    value = value.wrapping_shl(self.factor()? as u32);
                }
                Tok::Slash => {
                    self.at.pos += 1;
                    let divisor = self.factor()?;
                    if divisor == 0 {
                        return Err(self.at.error("division by zero"));
                    }
                    value = value.wrapping_div(divisor);
                }
                _ => return Ok(value),
            }
        }
    }

    pub(super) fn factor(&mut self) -> Result<i64, Diagnostic> {
        let token = self.at.take();
        match &token.tok {
            Tok::Int(n) => Ok(*n),
            Tok::Minus => Ok(self.factor()?.wrapping_neg()),
            Tok::Plus => self.factor(),
            Tok::Tilde => Ok(!self.factor()?),
            Tok::LParen => {
                let value = self.number()?;
                self.at.expect(Tok::RParen, "`)`")?;
                Ok(value)
            }
            _ => {
                self.at.pos -= 1;
                Err(self.at.error("expected a number"))
            }
        }
    }
}
