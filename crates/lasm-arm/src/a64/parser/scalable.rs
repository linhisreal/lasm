//! SVE and SME operands: `z0.s`, `p1/m`, `[x0, z1.d, lsl #3]`, `za0h.s[w12, 1]`.

use lasm_ir::Diagnostic;

use super::{Form, Gpr, Modifier, Offset, Operand, Parser, Tok, Vreg, lane_bytes, register};

/// How an instruction names a predicate register.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Use {
    /// `p0`
    Whole,
    /// `p0/m`: the lanes it leaves out keep their old values.
    Merging,
    /// `p0/z`: the lanes it leaves out become zero.
    Zeroing,
    /// `p0.s`: a flag for each lane, by the lane's bytes.
    Lanes(u8),
    /// `p0.s[w12, 1]`: one flag, picked by a register plus a number.
    Flag(u8, Gpr, u8),
}

/// A predicate register `p0`–`p15`.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Preg {
    pub n: u8,
    pub form: Use,
}

/// How an instruction names a predicate that holds a count.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum CounterUse {
    /// `pn8`
    Whole,
    /// `pn8/z`
    Zeroing,
    /// `pn8.s`
    Lanes(u8),
    /// `pn8[1]`: one register's worth of the lanes it turns on.
    Part(u8),
}

/// `pn8`: a predicate register read as a count of lanes over several vectors.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Counter {
    pub n: u8,
    pub form: CounterUse,
}

/// `zt0`, SME2's lookup table.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Table {
    Whole,
    /// `{zt0}`
    Listed,
    /// `zt0[8]`, by its byte.
    At(u8),
}

/// Rows or columns of a tile: the first one is a register plus a number. With `w8` to `w11` they
/// are rows of `za` itself.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Slice {
    pub vertical: bool,
    pub index: Gpr,
    pub offset: u8,
    /// How many follow each other: 4 for `0:3`.
    pub count: u8,
    /// The number of groups `vgx2` or `vgx4` spreads over `za`, 0 if it isn't written.
    pub groups: u8,
}

impl Slice {
    /// Whether this is rows of `za`, not of a tile.
    pub fn of_array(&self) -> bool {
        self.index.n < 12
    }
}

/// `za` or a tile of it. `lane` is 0 for all of `za`.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Tile {
    pub n: u8,
    pub lane: u8,
    pub slice: Option<Slice>,
}

fn numbered(name: &str, kind: char, limit: u8) -> Option<u8> {
    let digits = name.strip_prefix(kind)?;
    if digits.is_empty() || digits.len() > 2 || !digits.chars().all(|c| c.is_ascii_digit()) {
        return None;
    }
    digits.parse().ok().filter(|n| *n < limit)
}

/// `z3` or `z3.s`, and the bytes of its lanes if it names them.
fn scalable(name: &str) -> Option<(u8, Option<u8>)> {
    let lower = name.to_ascii_lowercase();
    match lower.split_once('.') {
        Some((base, lane)) => Some((numbered(base, 'z', 32)?, Some(lane_bytes(lane)?))),
        None => Some((numbered(&lower, 'z', 32)?, None)),
    }
}

fn predicate(name: &str) -> Option<(u8, Option<u8>)> {
    let lower = name.to_ascii_lowercase();
    match lower.split_once('.') {
        Some((base, lane)) => Some((numbered(base, 'p', 16)?, Some(lane_bytes(lane)?))),
        None => Some((numbered(&lower, 'p', 16)?, None)),
    }
}

/// `za`, `za.s`, `za1.d` and `za0h.b`: the number, the lane's bytes and whether it is a column.
fn tile(name: &str) -> Option<(u8, u8, Option<bool>)> {
    let lower = name.to_ascii_lowercase();
    let rest = lower.strip_prefix("za")?;
    let (base, lane) = match rest.split_once('.') {
        Some((base, lane)) => (base, lane_bytes(lane)?),
        None => (rest, 0),
    };
    if base.is_empty() {
        return Some((0, lane, None));
    }
    let (digits, vertical) = match base.strip_suffix(['h', 'v']) {
        Some(digits) => (digits, Some(base.ends_with('v'))),
        None => (base, None),
    };
    let n: u8 = digits.parse().ok()?;
    (lane > 0 && n < lane).then_some((n, lane, vertical))
}

/// `pn8` or `pn8.s`.
fn counter(name: &str) -> Option<(u8, Option<u8>)> {
    predicate(&name.to_ascii_lowercase().replacen("pn", "p", 1)).filter(|_| is_counter(name))
}

fn is_counter(name: &str) -> bool {
    name.get(..2).is_some_and(|p| p.eq_ignore_ascii_case("pn"))
}

fn vreg(n: u8, lane: Option<u8>) -> Vreg {
    let form = match lane {
        Some(bytes) => Form::Lanes(16 / bytes, bytes),
        None => Form::Scalar(16),
    };
    Vreg { n, form }
}

impl Parser<'_> {
    /// A register of SVE or SME, if that is what comes next. A plain `z0` or `p0` could also be a
    /// symbol, which `named` says the instruction doesn't take.
    pub(super) fn scalable_operand(&mut self, named: bool) -> Result<Option<Operand>, Diagnostic> {
        let Tok::Ident(name) = &self.at.peek().tok else {
            return Ok(None);
        };
        let plain = matches!(self.at.peek_at(1), Some(Tok::Comma | Tok::End));
        if let Some((n, lane)) = scalable(name)
            && (lane.is_some() || named && (plain || self.at.peek_at(1) == Some(&Tok::LBracket)))
        {
            self.at.pos += 1;
            if lane.is_none() && self.at.peek().tok == Tok::LBracket {
                return Ok(Some(Operand::Part(n, self.part(16)?)));
            }
            let mut v = vreg(n, lane);
            if let (Some(bytes), Tok::LBracket) = (lane, &self.at.peek().tok) {
                self.at.pos += 1;
                let index = self.number()?;
                self.at.expect(Tok::RBracket, "`]`")?;
                // `dup` reads zero past the end of a register that could have been longer.
                if index < 0 || index * i64::from(bytes) >= 64 {
                    return Err(self.at.error(format!("lane {index} is past the register")));
                }
                v.form = Form::Element(bytes, index as u8);
            }
            return Ok(Some(Operand::Scalable(v)));
        }
        if let Some((n, lane)) = predicate(name)
            && (lane.is_some() || named && (plain || self.at.peek_at(1) == Some(&Tok::Slash)))
        {
            self.at.pos += 1;
            let form = match (lane, &self.at.peek().tok) {
                (None, Tok::Slash) => {
                    self.at.pos += 1;
                    match &self.at.take().tok {
                        Tok::Ident(how) if how.eq_ignore_ascii_case("m") => Use::Merging,
                        Tok::Ident(how) if how.eq_ignore_ascii_case("z") => Use::Zeroing,
                        _ => {
                            self.at.pos -= 1;
                            return Err(self.at.error("expected `m` or `z`"));
                        }
                    }
                }
                (None, _) => Use::Whole,
                (Some(bytes), Tok::LBracket) => {
                    let (index, offset) = self.picked()?;
                    Use::Flag(bytes, index, offset)
                }
                (Some(bytes), _) => Use::Lanes(bytes),
            };
            return Ok(Some(Operand::Predicate(Preg { n, form })));
        }
        if let Some((n, lane)) = counter(name) {
            self.at.pos += 1;
            let form = match (lane, &self.at.peek().tok) {
                (Some(bytes), _) => CounterUse::Lanes(bytes),
                (None, Tok::LBracket) => CounterUse::Part(self.part(4)?),
                (None, Tok::Slash) => {
                    self.at.pos += 1;
                    if !matches!(&self.at.peek().tok, Tok::Ident(how) if how.eq_ignore_ascii_case("z"))
                    {
                        return Err(self.at.error("expected `z`"));
                    }
                    self.at.pos += 1;
                    CounterUse::Zeroing
                }
                _ => CounterUse::Whole,
            };
            return Ok(Some(Operand::Counter(Counter { n, form })));
        }
        if name.eq_ignore_ascii_case("zt0") && (plain || self.at.peek_at(1) == Some(&Tok::LBracket))
        {
            self.at.pos += 1;
            let form = match self.at.peek().tok {
                Tok::LBracket => Table::At(self.part(64)?),
                _ => Table::Whole,
            };
            return Ok(Some(Operand::Table(form)));
        }
        match self.tile()? {
            Some(tile) => Ok(Some(Operand::Tile(tile))),
            None => Ok(None),
        }
    }

    /// `[3]`, below `end`.
    fn part(&mut self, end: i64) -> Result<u8, Diagnostic> {
        self.at.expect(Tok::LBracket, "`[`")?;
        self.at.eat(&Tok::Hash);
        let index = self.number()?;
        if !(0..end).contains(&index) {
            return Err(self
                .at
                .error(format!("expected a number from 0 to {}", end - 1)));
        }
        self.at.expect(Tok::RBracket, "`]`")?;
        Ok(index as u8)
    }

    fn tile(&mut self) -> Result<Option<Tile>, Diagnostic> {
        let Tok::Ident(name) = &self.at.peek().tok else {
            return Ok(None);
        };
        let indexed = self.at.peek_at(1) == Some(&Tok::LBracket);
        let ends = matches!(
            self.at.peek_at(1),
            Some(Tok::Comma | Tok::End | Tok::RBrace)
        );
        let Some((n, lane, vertical)) = tile(name).filter(|_| indexed || ends) else {
            return Ok(None);
        };
        self.at.pos += 1;
        let slice = match indexed {
            true => Some(self.slice(lane, vertical)?),
            false => None,
        };
        Ok(Some(Tile { n, lane, slice }))
    }

    // `[w12, 1]`, `[w12, 0:3]` or `[w8, 2, vgx4]`.
    fn slice(&mut self, lane: u8, vertical: Option<bool>) -> Result<Slice, Diagnostic> {
        self.at.expect(Tok::LBracket, "`[`")?;
        let first = if lane == 0 || vertical.is_some() {
            12
        } else {
            8
        };
        let index = self.selector(first)?;
        let mut slice = Slice {
            vertical: vertical == Some(true),
            index,
            offset: 0,
            count: 1,
            groups: 0,
        };
        if self.at.eat(&Tok::Comma) {
            slice.offset = self.row()?;
            if self.at.eat(&Tok::Colon) {
                let last = self.row()?;
                slice.count = match i16::from(last) - i16::from(slice.offset) {
                    1 => 2,
                    3 => 4,
                    _ => {
                        return Err(self.at.error("expected a range of 2 or 4, such as `0:3`"));
                    }
                };
            }
        }
        if self.at.peek().tok == Tok::Comma && slice.of_array() {
            self.at.pos += 1;
            slice.groups = match &self.at.peek().tok {
                Tok::Ident(name) if name.eq_ignore_ascii_case("vgx2") => 2,
                Tok::Ident(name) if name.eq_ignore_ascii_case("vgx4") => 4,
                _ => return Err(self.at.error("expected `vgx2` or `vgx4`")),
            };
            self.at.pos += 1;
        }
        self.at.expect(Tok::RBracket, "`]`")?;
        Ok(slice)
    }

    /// One of the four registers from `first` that pick a row.
    fn selector(&mut self, first: u8) -> Result<Gpr, Diagnostic> {
        let index = match &self.at.peek().tok {
            Tok::Ident(name) => register(name),
            _ => None,
        };
        let Some(index) = index.filter(|g| !g.wide && (first..first + 4).contains(&g.n)) else {
            return Err(self
                .at
                .error(format!("expected `w{first}` to `w{}`", first + 3)));
        };
        self.at.pos += 1;
        Ok(index)
    }

    fn row(&mut self) -> Result<u8, Diagnostic> {
        self.at.eat(&Tok::Hash);
        let row = self.number()?;
        if !(0..16).contains(&row) {
            self.at.pos -= 1;
            return Err(self.at.error("expected a number from 0 to 15"));
        }
        Ok(row as u8)
    }

    // `[w12, 1]`, or `[w12]` for a zero.
    fn picked(&mut self) -> Result<(Gpr, u8), Diagnostic> {
        self.at.expect(Tok::LBracket, "`[`")?;
        let index = self.selector(12)?;
        let mut offset = 0;
        if self.at.eat(&Tok::Comma) {
            offset = self.row()?;
        }
        self.at.expect(Tok::RBracket, "`]`")?;
        Ok((index, offset))
    }

    /// What `{` opens, if it is a list of SVE registers or of tiles.
    pub(super) fn scalable_list(&mut self) -> Result<Option<Operand>, Diagnostic> {
        if self.at.eat(&Tok::RBrace) {
            return Ok(Some(Operand::Tiles(Vec::new())));
        }
        let Tok::Ident(name) = &self.at.peek().tok else {
            return Ok(None);
        };
        if tile(name).is_some() {
            let mut tiles = Vec::new();
            loop {
                let next = self
                    .tile()?
                    .ok_or_else(|| self.at.error("expected a tile"))?;
                tiles.push(next);
                match self.at.take().tok {
                    Tok::Comma => {}
                    Tok::RBrace => return Ok(Some(Operand::Tiles(tiles))),
                    _ => {
                        self.at.pos -= 1;
                        return Err(self.at.error("expected `,` or `}`"));
                    }
                }
            }
        }
        if name.eq_ignore_ascii_case("zt0") {
            self.at.pos += 1;
            self.at.expect(Tok::RBrace, "`}`")?;
            return Ok(Some(Operand::Table(Table::Listed)));
        }
        if predicate(name).is_some() {
            return self.predicate_pair().map(Some);
        }
        if scalable(name).is_none() {
            return Ok(None);
        }
        let mut regs: Vec<Vreg> = Vec::new();
        loop {
            let first = self.scalable_next()?;
            regs.push(first);
            match self.at.take().tok {
                Tok::Comma => {}
                Tok::RBrace => return Ok(Some(Operand::Scalables(regs))),
                Tok::Minus => {
                    let last = self.scalable_next()?;
                    let mut n = first.n;
                    while n != last.n {
                        n = (n + 1) % 32;
                        regs.push(Vreg { n, ..first });
                    }
                    self.at.expect(Tok::RBrace, "`}`")?;
                    return Ok(Some(Operand::Scalables(regs)));
                }
                _ => {
                    self.at.pos -= 1;
                    return Err(self.at.error("expected `,` or `}`"));
                }
            }
        }
    }

    // `p0.s, p1.s}` or `p0.s-p1.s}`.
    fn predicate_pair(&mut self) -> Result<Operand, Diagnostic> {
        let mut pair = Vec::new();
        for end in [Tok::Comma, Tok::RBrace] {
            let found = match &self.at.peek().tok {
                Tok::Ident(name) => predicate(name),
                _ => None,
            };
            let Some((n, Some(lane))) = found else {
                return Err(self.at.error("expected a predicate such as `p0.s`"));
            };
            self.at.pos += 1;
            let form = Use::Lanes(lane);
            pair.push(Preg { n, form });
            if end == Tok::Comma && self.at.peek().tok == Tok::Minus {
                self.at.pos += 1;
            } else {
                self.at.expect(end, "two predicates in the list")?;
            }
        }
        Ok(Operand::Predicates([pair[0], pair[1]]))
    }

    fn scalable_next(&mut self) -> Result<Vreg, Diagnostic> {
        let found = match &self.at.peek().tok {
            Tok::Ident(name) => scalable(name),
            _ => None,
        };
        let Some((n, Some(lane))) = found else {
            return Err(self.at.error("expected a register such as `z0.s`"));
        };
        self.at.pos += 1;
        Ok(vreg(n, Some(lane)))
    }

    /// `z1.d` with what scales or extends it, where an address takes it.
    pub(super) fn scalable_index(&mut self) -> Result<Option<Offset>, Diagnostic> {
        let Some(v) = self.scalable_at() else {
            return Ok(None);
        };
        self.at.pos += 1;
        let mut modifier: Option<Modifier> = None;
        if self.at.eat(&Tok::Comma) {
            modifier = self.modifier()?;
            if modifier.is_none() {
                return Err(self.at.error("expected `lsl` or an extend"));
            }
        }
        Ok(Some(Offset::Lanes(v, modifier)))
    }

    fn scalable_at(&self) -> Option<Vreg> {
        match &self.at.peek().tok {
            Tok::Ident(name) => scalable(name)
                .filter(|(_, lane)| lane.is_some())
                .map(|(n, lane)| vreg(n, lane)),
            _ => None,
        }
    }

    /// The rest of `[z0.d, ..]`, if a vector is the base.
    pub(super) fn scattered(&mut self) -> Result<Option<Operand>, Diagnostic> {
        let Some(base) = self.scalable_at() else {
            return Ok(None);
        };
        self.at.pos += 1;
        let mut offset = Offset::Imm(0);
        if self.at.eat(&Tok::Comma) {
            offset = if let Some(lanes) = self.scalable_index()? {
                lanes
            } else if let Some(g) = self.register_at(0) {
                self.at.pos += 1;
                Offset::Reg(g, None)
            } else {
                match self.value()? {
                    Operand::Imm(n) => Offset::Imm(n),
                    _ => return Err(self.at.error("expected an offset")),
                }
            };
        }
        self.at.expect(Tok::RBracket, "`]`")?;
        Ok(Some(Operand::Scattered(base, offset)))
    }

    /// `, mul vl` after an offset: it counts whole registers.
    pub(super) fn by_vectors(&mut self) -> bool {
        let word = |at: usize, word: &str| matches!(self.at.peek_at(at), Some(Tok::Ident(w)) if w.eq_ignore_ascii_case(word));
        let found = self.at.peek().tok == Tok::Comma && word(1, "mul") && word(2, "vl");
        if found {
            self.at.pos += 3;
        }
        found
    }

    /// `mul #3` after a count of lanes.
    pub(super) fn multiplier(&mut self) -> Result<Option<Modifier>, Diagnostic> {
        let mul = matches!(&self.at.peek().tok, Tok::Ident(w) if w.eq_ignore_ascii_case("mul"));
        if !mul || !matches!(self.at.peek_at(1), Some(Tok::Hash | Tok::Int(_))) {
            return Ok(None);
        }
        self.at.pos += 1;
        Ok(Some(Modifier::Mul(self.amount()?)))
    }
}
