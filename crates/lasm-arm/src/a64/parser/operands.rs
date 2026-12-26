use lasm_asm::lex::Tok;
use lasm_ir::Diagnostic;

use super::names::{
    a32_vector, a32_vector_numbered, extend_named, lane_bytes, looks_like_a32_register,
    looks_like_register, reloc_named, shift_named, vector_register,
};
use super::{Form, Gpr, MODULE, Modifier, Offset, Operand, PC, Parser, Reloc, SP, Vreg};
use crate::common::Isa;

impl Parser<'_> {
    pub(super) fn operand(&mut self) -> Result<Operand, Diagnostic> {
        let token = self.at.peek();
        let err = |message: &str| token.error(message);
        match &token.tok {
            Tok::LBracket => {
                self.at.pos += 1;
                self.memory()
            }
            Tok::LBrace if self.isa == Isa::A32 => {
                self.at.pos += 1;
                if matches!(&self.at.peek().tok, Tok::Ident(name) if a32_vector(name).is_some()) {
                    return self.a32_vector_list();
                }
                self.gpr_list()
            }
            Tok::LBrace => {
                self.at.pos += 1;
                if let Some(list) = self.scalable_list()? {
                    return Ok(list);
                }
                self.register_list()
            }
            Tok::Minus if self.isa == Isa::A32 && self.register_at(1).is_some() => {
                let reg = self.register_at(1).unwrap_or(Gpr { n: 0, wide: false });
                self.at.pos += 2;
                Ok(Operand::Neg(reg))
            }
            Tok::Equals => {
                self.at.pos += 1;
                Ok(Operand::Literal(Box::new(self.value()?)))
            }
            Tok::Str(bytes) => {
                self.at.pos += 1;
                Ok(Operand::Str(bytes.clone()))
            }
            // `adrp x8, d0` and `bl lr` name symbols that share a register's name.
            Tok::Ident(_) if self.named && self.is_last() => self.value(),
            Tok::Ident(name) => {
                if let Some(reg) = self.register(name) {
                    self.at.pos += 1;
                    if self.at.eat(&Tok::Bang) {
                        return Ok(Operand::Writeback(reg));
                    }
                    return Ok(Operand::Reg(reg));
                }
                if let Some(v) = a32_vector(name).filter(|_| self.isa == Isa::A32) {
                    self.at.pos += 1;
                    if self.at.peek().tok != Tok::LBracket {
                        return Ok(Operand::Vector(v));
                    }
                    self.at.pos += 1;
                    let Tok::Int(index @ 0..8) = self.at.take().tok else {
                        self.at.pos -= 1;
                        return Err(self.at.error("expected a lane index"));
                    };
                    self.at.expect(Tok::RBracket, "`]`")?;
                    return Ok(Operand::Lane(v, index as u8));
                }
                if self.isa == Isa::A32 && looks_like_a32_register(name) {
                    return Err(err(&format!("unknown register `{name}`")));
                }
                if let Some((n, form)) = vector_register(name).filter(|_| self.isa == Isa::A64) {
                    self.at.pos += 1;
                    // `v2.4b[1]` is four bytes taken together.
                    let grouped = matches!(form, Some(Form::Lanes(4, 1) | Form::Lanes(2, 2)))
                        && self.at.peek().tok == Tok::LBracket;
                    let form = match form {
                        Some(form) if !grouped => form,
                        _ => {
                            let bytes =
                                lane_bytes(name.rsplit('.').next().unwrap_or("")).unwrap_or(1);
                            let bytes = if grouped { 4 } else { bytes };
                            self.at.expect(Tok::LBracket, "`[` and a lane index")?;
                            let Tok::Int(index) = self.at.take().tok else {
                                self.at.pos -= 1;
                                return Err(self.at.error("expected a lane index"));
                            };
                            self.at.expect(Tok::RBracket, "`]`")?;
                            if index < 0 || index as u32 * bytes as u32 >= 16 {
                                return Err(err(&format!("lane {index} is past the register")));
                            }
                            Form::Element(bytes, index as u8)
                        }
                    };
                    return Ok(Operand::Vector(Vreg { n, form }));
                }
                if looks_like_register(name) {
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

    fn is_last(&self) -> bool {
        let mut rest = self.at.rest().iter().map(|t| &t.tok);
        rest.find(|tok| matches!(tok, Tok::Comma | Tok::End)) != Some(&Tok::Comma)
    }

    fn a32_vector_list(&mut self) -> Result<Operand, Diagnostic> {
        let mut regs = Vec::new();
        let mut lanes: Option<Option<u8>> = None;
        loop {
            let first = self.a32_vector_next()?;
            if self.at.eat(&Tok::LBracket) {
                let index = match self.at.peek().tok {
                    Tok::Int(index @ 0..8) => {
                        self.at.pos += 1;
                        Some(index as u8)
                    }
                    _ => None,
                };
                self.at.expect(Tok::RBracket, "a lane index and `]`")?;
                if lanes.unwrap_or(index) != index || lanes.is_none() && !regs.is_empty() {
                    return Err(self.at.error("every register must name the same lane"));
                }
                lanes = Some(index);
            } else if lanes.is_some() {
                return Err(self.at.error("every register must name the same lane"));
            }
            regs.push(first);
            if self.at.eat(&Tok::Minus) {
                let last = self.a32_vector_next()?;
                let number = |v: Vreg| match v.form {
                    Form::Element(bytes, index) => v.n * (16 / bytes) + index,
                    _ => v.n,
                };
                if last.bytes() != first.bytes() || number(last) < number(first) {
                    return Err(self.at.error("a register range must go up"));
                }
                regs.extend(
                    (number(first) + 1..=number(last))
                        .filter_map(|n| a32_vector_numbered(first.bytes(), n)),
                );
            }
            match self.at.take().tok {
                Tok::Comma => {}
                Tok::RBrace => {
                    return Ok(match lanes {
                        Some(index) => Operand::LaneList(regs, index),
                        None => Operand::List(regs),
                    });
                }
                _ => {
                    self.at.pos -= 1;
                    return Err(self.at.error("expected `,` or `}`"));
                }
            }
        }
    }

    fn a32_vector_next(&mut self) -> Result<Vreg, Diagnostic> {
        let Tok::Ident(name) = &self.at.peek().tok else {
            return Err(self.at.error("expected an `s` or `d` register"));
        };
        let v = a32_vector(name).ok_or_else(|| self.at.error("expected an `s` or `d` register"))?;
        self.at.pos += 1;
        Ok(v)
    }

    fn gpr_list(&mut self) -> Result<Operand, Diagnostic> {
        // `ldm` and `stm` go in register order, whatever order was written.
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
                .ok_or_else(|| self.at.error("expected a register"))?;
            self.at.pos += 1;
            if self.at.eat(&Tok::Minus) {
                let last = self
                    .register_at(0)
                    .ok_or_else(|| self.at.error("expected a register"))?;
                self.at.pos += 1;
                if number(last) < number(first) {
                    return Err(self.at.error("a register range must go up"));
                }
                regs.extend((number(first)..=number(last)).map(from_number));
            } else {
                regs.push(first);
            }
            match self.at.take().tok {
                Tok::Comma => {}
                Tok::RBrace => break,
                _ => {
                    self.at.pos -= 1;
                    return Err(self.at.error("expected `,` or `}`"));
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
            let Tok::Ident(name) = &self.at.peek().tok else {
                return Err(self.at.error("expected a SIMD register"));
            };
            let (n, form) =
                vector_register(name).ok_or_else(|| self.at.error("expected a SIMD register"))?;
            let bytes = lane_bytes(name.rsplit('.').next().unwrap_or("")).unwrap_or(1);
            self.at.pos += 1;
            regs.push((n, form, bytes));
            match self.at.take().tok {
                Tok::Comma => {}
                Tok::Minus => {
                    let Tok::Ident(last) = self.at.take().tok.clone() else {
                        return Err(self.at.error("expected a SIMD register"));
                    };
                    let (end, _) = vector_register(&last)
                        .ok_or_else(|| self.at.error("expected a SIMD register"))?;
                    let mut at = n;
                    while at != end {
                        at = (at + 1) % 32;
                        regs.push((at, form, bytes));
                    }
                    self.at.expect(Tok::RBrace, "`}`")?;
                    break;
                }
                Tok::RBrace => break,
                _ => {
                    self.at.pos -= 1;
                    return Err(self.at.error("expected `,` or `}`"));
                }
            }
        }
        let index = if self.at.eat(&Tok::LBracket) {
            let Tok::Int(index) = self.at.take().tok else {
                self.at.pos -= 1;
                return Err(self.at.error("expected a lane index"));
            };
            self.at.expect(Tok::RBracket, "`]`")?;
            Some(index as u8)
        } else {
            None
        };
        regs.into_iter()
            .map(|(n, form, bytes)| {
                let form = match (index, form) {
                    (Some(i), _) if i as u32 * bytes as u32 >= 16 => {
                        return Err(self.at.error(format!("lane {i} is past the register")));
                    }
                    (Some(i), _) => Form::Element(bytes, i),
                    (None, Some(form)) => form,
                    (None, None) => {
                        return Err(self.at.error("expected an arrangement such as `.4s`"));
                    }
                };
                Ok(Vreg { n, form })
            })
            .collect::<Result<_, _>>()
            .map(Operand::List)
    }

    pub(super) fn modifier(&mut self) -> Result<Option<Modifier>, Diagnostic> {
        let Tok::Ident(name) = &self.at.peek().tok else {
            return Ok(None);
        };
        let amount_follows = matches!(self.at.peek_at(1), Some(Tok::Hash | Tok::Int(_)));
        if self.isa == Isa::A32 {
            if name.eq_ignore_ascii_case("rrx") {
                self.at.pos += 1;
                return Ok(Some(Modifier::Rrx));
            }
            if let (Some(shift), Some(by)) = (shift_named(name), self.register_at(1)) {
                self.at.pos += 2;
                return Ok(Some(Modifier::ShiftReg(shift, by)));
            }
        }
        if self.isa == Isa::A64
            && let Some(mul) = self.multiplier()?
        {
            return Ok(Some(mul));
        }
        if let Some(shift) = shift_named(name)
            && amount_follows
        {
            self.at.pos += 1;
            return Ok(Some(Modifier::Shift(shift, self.amount()?)));
        }
        if name.eq_ignore_ascii_case("msl") && amount_follows {
            self.at.pos += 1;
            return Ok(Some(Modifier::Msl(self.amount()?)));
        }
        if let Some(extend) = extend_named(name) {
            self.at.pos += 1;
            let amount = if amount_follows { self.amount()? } else { 0 };
            return Ok(Some(Modifier::Extend(extend, amount)));
        }
        Ok(None)
    }

    pub(super) fn amount(&mut self) -> Result<u8, Diagnostic> {
        self.at.eat(&Tok::Hash);
        let start = self.at.pos;
        match self.number() {
            Ok(n) if (0..64).contains(&n) => Ok(n as u8),
            _ => {
                self.at.pos = start;
                Err(self.at.error("expected a shift amount from 0 to 63"))
            }
        }
    }

    pub(super) fn value(&mut self) -> Result<Operand, Diagnostic> {
        self.at.eat(&Tok::Hash);
        let token = self.at.peek();
        match &token.tok {
            Tok::Colon => {
                self.at.pos += 1;
                let Tok::Ident(name) = self.at.take().tok.clone() else {
                    self.at.pos -= 1;
                    return Err(self.at.error("expected a relocation name such as `lo12`"));
                };
                let reloc = reloc_named(&name).ok_or_else(|| {
                    token.error(format!("relocation `:{name}:` is not supported"))
                })?;
                self.at.expect(Tok::Colon, "`:`")?;
                let Tok::Ident(mut sym) = self.at.take().tok.clone() else {
                    self.at.pos -= 1;
                    return Err(self.at.error("expected a symbol"));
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
                self.at.pos += 1;
                Ok(Operand::Float(*value))
            }
            Tok::Minus if matches!(self.at.peek_at(1), Some(Tok::Float(_))) => {
                self.at.pos += 1;
                let Tok::Float(value) = self.at.take().tok else {
                    unreachable!()
                };
                Ok(Operand::Float(-value))
            }
            Tok::Ident(name) => {
                self.at.pos += 1;
                // Calls through the PLT reach the function itself: there is no dynamic linker.
                if self.isa == Isa::A32
                    && self.at.peek().tok == Tok::LParen
                    && let Some(Tok::Ident(kind)) = self.at.peek_at(1)
                    && matches!(kind.to_ascii_lowercase().as_str(), "plt" | "tlscall")
                {
                    self.descriptor |= kind.eq_ignore_ascii_case("tlscall");
                    self.at.pos += 2;
                    self.at.expect(Tok::RParen, "`)`")?;
                }
                let offset = self.offset()?;
                Ok(Operand::Sym(name.clone(), offset))
            }
            Tok::Int(_) | Tok::Minus | Tok::Plus | Tok::Tilde | Tok::LParen => {
                Ok(Operand::Imm(self.number()?))
            }
            _ => Err(token.error("expected an operand")),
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
            .ok_or_else(|| self.at.error("expected a base register"))?;
        self.at.pos += 1;
        let mut align = None;
        // Both `[r0 :64]` and `[r0, :64]` are used.
        if self.isa == Isa::A32
            && self.at.peek().tok == Tok::Comma
            && matches!(
                (self.at.peek_at(1), self.at.peek_at(2)),
                (Some(Tok::Colon), Some(Tok::Int(_)))
            )
        {
            self.at.pos += 1;
        }
        if self.isa == Isa::A32 && self.at.peek().tok == Tok::Colon {
            self.at.pos += 1;
            align = u16::try_from(self.number()?).ok();
        }
        let offset = if self.at.eat(&Tok::Comma) {
            let sign = match self.at.peek().tok {
                Tok::Minus | Tok::Plus if self.isa == Isa::A32 && self.register_at(1).is_some() => {
                    let minus = self.at.peek().tok == Tok::Minus;
                    self.at.pos += 1;
                    minus
                }
                _ => false,
            };
            match self.register_at(0) {
                Some(index) => {
                    self.at.pos += 1;
                    let modifier = if self.at.eat(&Tok::Comma) {
                        Some(
                            self.modifier()?
                                .ok_or_else(|| self.at.error("expected `lsl` or an extend"))?,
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
                    _ => return Err(self.at.error("expected an offset")),
                },
            }
        } else {
            align.map_or(Offset::Imm(0), Offset::Aligned)
        };
        self.at.expect(Tok::RBracket, "`]`")?;
        let pre = self.at.peek().tok == Tok::Bang;
        if pre {
            self.at.pos += 1;
        }
        Ok(Operand::Mem { base, offset, pre })
    }
}
