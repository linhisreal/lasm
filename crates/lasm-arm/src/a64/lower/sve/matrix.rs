//! SME: the two modes and `za`, as many rows as a vector has bytes,  kept in memory after the program's own data.
//! Row `i` of tile `zaN.T` is row `N + size * i` of `za`.

use lasm_ir::{Addr, BinOp, Cond as IrCond, FloatOp, Op, Reg, Value};

use super::super::float::{NO_INEXACT, ZERO_WARD, fields};
use super::super::ops::{Lowerer, Words, ZERO};
use super::super::{FPSR, VECTORS};
use super::memory::{Place, Transfer};
use super::mode::on_groups;
use super::multi::ZT0;
use super::{Governor, MORE_TEMPS, PREDICATES, Result, SHORT, SVCR, TPIDR2, UPPER};
use crate::a64::parser::{Gpr, Item, ItemKind, Offset, Operand, Shift, Slice, Tile};

/// The bytes a program that uses `za` has after its own: `za`, then `zt0`.
pub(crate) fn hidden(vector: u32) -> u32 {
    vector * vector + ZT0
}

pub(super) const STREAMING: u32 = 1;
pub(super) const STORAGE: u32 = 2;

pub(super) fn is_mode(name: &str) -> bool {
    let name = name.to_ascii_lowercase();
    matches!(
        name.as_str(),
        "svcr" | "svcrsm" | "svcrza" | "svcrsmza" | "tpidr2_el0"
    )
}

/// Whether the program has to know its mode, and needs memory for `za`.
pub(crate) fn uses_za(items: &[Item]) -> bool {
    items.iter().any(|item| match &item.kind {
        ItemKind::Instr(i) => {
            matches!(i.mnemonic.as_str(), "smstart" | "smstop")
                || on_groups(&i.mnemonic, &i.operands)
                || (i.operands.iter()).any(|o| match o {
                    Operand::Tile(_) | Operand::Tiles(_) | Operand::Table(_) => true,
                    Operand::Sym(name, 0) => is_mode(name),
                    _ => false,
                })
        }
        _ => false,
    })
}

/// An outer product's operation: what each pair of lanes adds to a tile's lane.
#[derive(Clone, Copy)]
enum Product {
    Float,
    /// Two f16 pairs in each f32.
    Halves,
    /// bf16
    Half,
    /// Two bf16 pairs in each f32.
    Brain,
    /// The number of bits that are the same.
    Bits,
    /// Four pairs of integers, by the signs of each side.
    Integers(bool, bool),
}

impl Lowerer<'_> {
    /// Where `za` is in memory.
    pub(crate) fn za(&self) -> Addr {
        self.program.za.expect("the program uses `za`")
    }

    pub(super) fn tiles(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<bool> {
        match (mnemonic, ops) {
            ("smstart" | "smstop", _) => {
                self.count(ops, &[0, 1])?;
                let which = match ops.first() {
                    None => STREAMING | STORAGE,
                    Some(Operand::Sym(s, 0)) if s.eq_ignore_ascii_case("sm") => STREAMING,
                    Some(Operand::Tile(Tile { lane: 0, .. })) => STORAGE,
                    Some(_) => return Err(self.error_at(0, "expected `sm` or `za`")),
                };
                let on = if mnemonic == "smstart" { which } else { 0 };
                self.enter(which, Value::Imm(on));
            }
            ("zero", [Operand::Tiles(tiles)]) => {
                let base = self.za_base();
                for row in 0..self.span {
                    if tiles.iter().any(|t| t.lane == 0 || row % t.lane == t.n) {
                        self.write_row(base, self.row_at(row), &self.nothing());
                    }
                }
            }
            (
                "mov" | "mova",
                [
                    Operand::Scalable(d),
                    Operand::Predicate(_),
                    Operand::Tile(tile),
                ],
            ) => {
                let words = self.read_slice(tile, 2)?;
                let governor = self.governor(ops, 1);
                self.put_under(*d, governor, tile.lane, &words);
            }
            (
                "mov" | "mova",
                [
                    Operand::Tile(tile),
                    Operand::Predicate(_),
                    Operand::Scalable(n),
                ],
            ) => {
                let Some(Governor { bits, .. }) = self.governor(ops, 1) else {
                    unreachable!()
                };
                let old = self.read_slice(tile, 0)?;
                let words = self.merged(bits, tile.lane, &self.all(*n), &old);
                self.write_slice(tile, 0, &words)?;
            }
            ("ldr" | "str", [Operand::Tile(tile @ Tile { lane: 0, .. }), _]) => {
                let Place::Row(from, offset) = self.place(ops, 1, self.span)? else {
                    return Err(self.error_at(1, "expected an address such as `[x0]`"));
                };
                let row = tile.slice.map_or(0, |s| i64::from(s.offset));
                let vectors = match &ops[1] {
                    Operand::Mem {
                        offset: Offset::Vectors(n),
                        ..
                    } => *n,
                    _ => 0,
                };
                if row != vectors {
                    return Err(self.error_at(1, "expected the row's own number before `mul vl`"));
                }
                self.check_row(&ops[1], Value::Imm(1));
                let at = self.slice_at(tile, 0)?;
                let (source, start, to, first) = if mnemonic == "ldr" {
                    (from, offset, at, 0)
                } else {
                    (at, 0, from, offset)
                };
                let words = self.read_row(source, start);
                self.write_row(to, first, &words);
            }
            (_, [Operand::Tiles(tiles), Operand::Predicate(_), _]) if tiles.len() == 1 => {
                let load = mnemonic.starts_with("ld1");
                let size = ["b", "h", "w", "d", "q"]
                    .iter()
                    .position(|s| {
                        mnemonic.strip_prefix(if load { "ld1" } else { "st1" }) == Some(s)
                    })
                    .map(|n| 1u8 << n);
                let tile = tiles[0];
                if size != Some(tile.lane) {
                    return Ok(false);
                }
                let transfer = Transfer::whole(load, tile.lane);
                let place = self.place(ops, 2, self.span)?;
                let p = self.flags_of(ops, 1)?;
                let on = self.bin(BinOp::And, p, Value::Imm(self.every(tile.lane)));
                self.check_row(&ops[2], on);
                if load {
                    let words = self.load_row(p, tile.lane, &transfer, &place, 0);
                    self.write_slice(&tile, 0, &words)?;
                } else {
                    let words = self.read_slice(&tile, 0)?;
                    self.store_row(p, tile.lane, &transfer, &place, 0, &words);
                }
            }
            ("addha" | "addva", [Operand::Tile(tile), ..]) => {
                self.count(ops, &[4])?;
                let columns = mnemonic == "addha";
                let from = self.source(ops, 3, tile.lane)?;
                self.for_each_cell(*tile, ops, |s, row, column, old| {
                    let i = if columns { column } else { row };
                    let x = s.lane(&from, tile.lane, i, false);
                    s.add(old, &x)
                })?;
            }
            (_, [Operand::Tile(tile), ..]) => return self.outer_product(mnemonic, *tile, ops),
            _ => return Ok(false),
        }
        Ok(true)
    }

    fn outer_product(&mut self, mnemonic: &str, tile: Tile, ops: &[Operand]) -> Result<bool> {
        let (name, minus) = match mnemonic.strip_suffix("mopa") {
            Some(name) => (name, false),
            None => match mnemonic.strip_suffix("mops") {
                Some(name) => (name, true),
                None => return Ok(false),
            },
        };
        self.count(ops, &[5])?;
        let lane = tile.lane;
        let from = self.zlane(ops, 3)?;
        let kind = match (name, lane / from.min(lane).max(1)) {
            ("f", 1) => Product::Float,
            ("f", 2) if lane == 4 => Product::Halves,
            ("bf", 1) if lane == 2 => Product::Half,
            ("bf", 2) if lane == 4 => Product::Brain,
            ("b", 1) if lane == 4 => Product::Bits,
            ("s" | "u" | "su" | "us", 4) | ("s" | "u", 2) if lane >= 4 => {
                Product::Integers(name.starts_with('s'), matches!(name, "s" | "us"))
            }
            _ => return Ok(false),
        };
        let (a, b) = (self.source(ops, 3, from)?, self.source(ops, 4, from)?);
        let per = lane / from;
        if let Product::Float = kind {
            let bits = 8 * lane;
            self.for_each_cell(tile, ops, |s, row, column, old| {
                let x = s.lane(&a, lane, row, false);
                let y = s.lane(&b, lane, column, false);
                let args = [&x[..], &y, old, &[Value::Imm(minus.into())]].concat();
                let r = s.fop_raised(FloatOp::Fma, bits, args, None).0;
                s.with_one_nan(&r, bits)
            })?;
            return Ok(true);
        }
        if let Product::Half | Product::Bits = kind {
            self.one_nan = true;
            self.for_each_cell(tile, ops, |s, row, column, old| {
                let x = s.lane(&a, lane, row, false);
                let y = s.lane(&b, lane, column, false);
                if let Product::Half = kind {
                    return s.brain_sum(&[x[0], y[0], old[0]], minus);
                }
                let differ = s.bin(BinOp::Xor, x[0], y[0]);
                let bytes = s.bits_in_bytes(differ);
                let bits = s.bin(BinOp::Mul, bytes, Value::Imm(0x0101_0101));
                let bits = s.bin(BinOp::Srl, bits, Value::Imm(24));
                let same = s.bin(BinOp::Sub, Value::Imm(32), bits);
                if minus {
                    s.sub(old, &[same])
                } else {
                    s.add(old, &[same])
                }
            })?;
            self.one_nan = false;
            return Ok(true);
        }
        self.one_nan = true;
        let (rows, columns) = (self.flags_of(ops, 1)?, self.flags_of(ops, 2)?);
        self.cells(tile, |s, row, column, old| {
            let mut pairs = Vec::new();
            let mut any = ZERO;
            let (one, two) = match kind {
                Product::Integers(one, two) => (one, two),
                _ => (false, false),
            };
            for i in 0..per {
                pairs.push(s.settled(3, |s| {
                    let (i, j) = (row * per + i, column * per + i);
                    let down = s.bin(BinOp::Srl, rows, Value::Imm((i * from).into()));
                    let down = s.bin(BinOp::And, down, Value::Imm(1));
                    let across = s.bin(BinOp::Srl, columns, Value::Imm((j * from).into()));
                    let across = s.bin(BinOp::And, across, Value::Imm(1));
                    let mut x = s.lane(&a, from, i, one)[0];
                    if minus && !matches!(kind, Product::Integers(..)) {
                        x = s.bin(BinOp::Xor, x, Value::Imm(0x8000));
                    }
                    let y = s.lane(&b, from, j, two)[0];
                    // Each side is zero on its own, so infinity by a lane that is off is NaN.
                    let x = s.select((IrCond::Ne, down, ZERO), x, ZERO);
                    let y = s.select((IrCond::Ne, across, ZERO), y, ZERO);
                    vec![s.bin(BinOp::And, down, across), x, y]
                }));
            }
            for pair in &pairs {
                any = s.bin(BinOp::Or, any, pair[0]);
            }
            let r = match kind {
                Product::Integers(..) => {
                    let mut sum = old.to_vec();
                    for pair in &pairs {
                        let p = s.bin(BinOp::Mul, pair[1], pair[2]);
                        // The product of two halfwords is signed unless both sides aren't.
                        let p = s.extend(&[p], 4, one || two, old.len());
                        sum = if minus {
                            s.sub(&sum, &p)
                        } else {
                            s.add(&sum, &p)
                        };
                    }
                    sum
                }
                Product::Brain => {
                    let mut join = |side: usize| {
                        let up = s.bin(BinOp::Sll, pairs[1][side], Value::Imm(16));
                        s.bin(BinOp::Or, pairs[0][side], up)
                    };
                    let both = [join(1), join(2)];
                    let r = s.temp();
                    s.push(Op::Float {
                        op: FloatOp::BrainDot,
                        bits: 32,
                        dst: vec![r],
                        args: vec![old[0], both[0], both[1]],
                    });
                    vec![Value::Reg(r)]
                }
                _ => {
                    let sum = s.exact_halves(&pairs);
                    let args = vec![old[0], sum];
                    let r = s.fop_raised(FloatOp::Add, 32, args, None).0;
                    s.with_one_nan(&r, 32)
                }
            };
            s.choose((IrCond::Ne, any, ZERO), &r, old)
        });
        self.one_nan = false;
        Ok(true)
    }

    /// The f32 nearest to the sum of two products of f16 pairs, the last two values of each entry.
    pub(super) fn exact_halves(&mut self, pairs: &[Words]) -> Value {
        self.settled(1, |s| {
            let mut products = Words::new();
            for pair in pairs {
                products.extend(s.settled(2, |s| {
                    let mut sides = Words::new();
                    for &half in &pair[pair.len() - 2..] {
                        // This bit asks for the value alone: FZ16 flushes it, and AHP doesn't apply.
                        let control = Some(NO_INEXACT);
                        let single = s.step(FloatOp::Widen, 16, vec![half], control);
                        sides.extend(s.step(FloatOp::Widen, 32, single, None));
                    }
                    s.step(FloatOp::Mul, 64, sides, None)
                }));
            }
            // Rounded to odd, so that the second rounding sees what the first one dropped.
            let (sum, raised) = s.fop_raised(FloatOp::Add, 64, products, Some(ZERO_WARD));
            if !s.one_nan {
                s.raise(raised.unwrap_or(ZERO));
            }
            let dropped = s.bin(BinOp::Srl, raised.unwrap_or(ZERO), Value::Imm(5));
            let dropped = s.bin(BinOp::And, dropped, Value::Imm(1));
            let low = s.bin(BinOp::Or, sum[0], dropped);
            s.fop(FloatOp::Narrow, 64, vec![low, sum[1]], None)
        })[0]
    }

    // An operation whose NaN the next one keeps.
    fn step(&mut self, op: FloatOp, bits: u8, args: Words, control: Option<u32>) -> Words {
        let (r, raised) = self.fop_raised(op, bits, args, control);
        if !self.one_nan {
            self.raise(raised.unwrap_or(ZERO));
        }
        r
    }

    /// `x`, or the default NaN if it is any.
    pub(crate) fn with_one_nan(&mut self, x: &[Value], bits: u8) -> Words {
        let (sign, exponent, unit) = fields(bits);
        let top = x.len() - 1;
        let mut size = self.bin(BinOp::And, x[top], Value::Imm(sign - 1));
        if top == 1 {
            let rest = self.set(IrCond::Ne, x[0], ZERO);
            size = self.bin(BinOp::Or, size, rest);
        }
        let mut nan = vec![ZERO; x.len()];
        nan[top] = Value::Imm(exponent | (unit / 2));
        self.choose((IrCond::Gtu, size, Value::Imm(exponent)), &nan, x)
    }

    // Changes the lanes of a tile whose row and column are both on.
    fn for_each_cell(
        &mut self,
        tile: Tile,
        ops: &[Operand],
        mut f: impl FnMut(&mut Self, u8, u8, &[Value]) -> Words,
    ) -> Result<()> {
        let (rows, columns) = (self.flags_of(ops, 1)?, self.flags_of(ops, 2)?);
        self.cells(tile, |s, row, column, old| {
            let r = f(s, row, column, old);
            let on = s.bin(BinOp::Srl, rows, Value::Imm((row * tile.lane).into()));
            let across = s.bin(BinOp::Srl, columns, Value::Imm((column * tile.lane).into()));
            let on = s.bin(BinOp::And, on, across);
            let on = s.bin(BinOp::And, on, Value::Imm(1));
            s.choose((IrCond::Ne, on, ZERO), &r, old)
        });
        Ok(())
    }

    fn cells(&mut self, tile: Tile, mut f: impl FnMut(&mut Self, u8, u8, &[Value]) -> Words) {
        let base = self.za_base();
        let lane = tile.lane;
        for row in 0..self.span / lane {
            for column in 0..self.span / lane {
                let mark = self.mark();
                let at = self.row_at(tile.n + lane * row) + i32::from(column * lane);
                let old = self.load_lane(base, at, lane);
                let new = f(self, row, column, &old);
                self.store_lane(base, at, lane, &new);
                self.release(mark);
            }
        }
    }

    pub(super) fn za_base(&mut self) -> Reg {
        let base = self.temp();
        self.mov(base, Value::Imm(self.za()));
        base
    }

    /// Row `row` of `za`, from its start.
    pub(super) fn row_at(&self, row: u8) -> i32 {
        i32::from(row) * i32::from(self.span)
    }

    /// The registers that entering or leaving streaming mode clears.
    fn streamed(&self) -> Vec<u16> {
        let more = if self.span > SHORT {
            UPPER..MORE_TEMPS
        } else {
            0..0
        };
        (VECTORS..VECTORS + 128)
            .chain(PREDICATES..SVCR)
            .chain(more)
            .collect()
    }

    /// Where a slice starts, or for `za[w12, 1]` that row.
    fn slice_at(&mut self, tile: &Tile, i: usize) -> Result<Reg> {
        let Some(Slice {
            vertical,
            index,
            offset,
            count,
            ..
        }) = tile.slice
        else {
            return Err(self.error_at(i, "expected a slice such as `za0h.s[w12, 0]`"));
        };
        let (vector, size) = (u32::from(self.span), u32::from(tile.lane.max(1)));
        let mut index = self.read(index)[0];
        if count > 1 {
            // A group starts at a multiple of its size.
            index = self.bin(BinOp::And, index, Value::Imm(!(u32::from(count) - 1)));
        }
        let k = self.bin(BinOp::Add, index, Value::Imm(offset.into()));
        let k = self.bin(BinOp::And, k, Value::Imm(vector / size - 1));
        let apart = if vertical { size } else { vector * size };
        let k = self.shift_const(Shift::Lsl, &[k], apart.trailing_zeros())[0];
        let first = self.za() + vector * u32::from(tile.n);
        let at = self.bin(BinOp::Add, k, Value::Imm(first));
        let base = self.temp();
        self.mov(base, at);
        Ok(base)
    }

    pub(super) fn read_slice(&mut self, tile: &Tile, i: usize) -> Result<Words> {
        let at = self.slice_at(tile, i)?;
        if !tile.slice.is_some_and(|s| s.vertical) || tile.lane == self.span {
            return Ok(self.read_row(at, 0));
        }
        let lane = tile.lane;
        Ok(self.build(self.shape(lane), |s, k| {
            s.load_lane(at, s.row_at(lane * k), lane)
        }))
    }

    pub(super) fn write_slice(&mut self, tile: &Tile, i: usize, words: &[Value]) -> Result<()> {
        let at = self.slice_at(tile, i)?;
        if !tile.slice.is_some_and(|s| s.vertical) || tile.lane == self.span {
            self.write_row(at, 0, words);
            return Ok(());
        }
        let lane = tile.lane;
        let from = super::Source::Lanes(words.to_vec());
        for k in 0..self.span / lane {
            let mark = self.mark();
            let x = self.lane(&from, lane, k, false);
            self.store_lane(at, self.row_at(lane * k), lane, &x);
            self.release(mark);
        }
        Ok(())
    }

    pub(super) fn read_row(&mut self, base: Reg, offset: i32) -> Words {
        (0..i32::from(self.span / 4))
            .map(|w| self.load_word(base, offset.wrapping_add(4 * w), 4))
            .collect()
    }

    pub(super) fn write_row(&mut self, base: Reg, offset: i32, words: &[Value]) {
        for (w, &src) in words.iter().enumerate() {
            self.push(Op::Store {
                src,
                base,
                offset: offset.wrapping_add(4 * w as i32),
                size: 4,
            });
        }
    }

    /// `msr` and `mrs` of SME's registers, if `name` is one.
    pub(crate) fn mode_register(
        &mut self,
        read: bool,
        name: &str,
        ops: &[Operand],
    ) -> Result<bool> {
        let which = match name.to_ascii_lowercase().as_str() {
            "tpidr2_el0" => {
                let g = self.reg(ops, usize::from(!read))?;
                let words = [Value::Reg(Reg(TPIDR2)), Value::Reg(Reg(TPIDR2 + 1))];
                if read {
                    self.write(g, &words);
                } else {
                    let new = self.read(g);
                    self.mov(Reg(TPIDR2), new[0]);
                    self.mov(Reg(TPIDR2 + 1), new.get(1).copied().unwrap_or(ZERO));
                }
                return Ok(true);
            }
            "svcr" | "svcrsmza" => STREAMING | STORAGE,
            "svcrsm" => STREAMING,
            "svcrza" => STORAGE,
            _ => return Ok(false),
        };
        if read {
            let g = self.reg(ops, 0)?;
            self.write(g, &[Value::Reg(Reg(SVCR)), ZERO]);
        } else if let Some(Operand::Imm(n)) = ops.get(1) {
            let on = if n & 1 == 1 { which } else { 0 };
            self.enter(which, Value::Imm(on));
        } else {
            let g: Gpr = self.reg(ops, 1)?;
            let on = self.read(g)[0];
            let on = self.bin(BinOp::And, on, Value::Imm(which));
            self.enter(which, on);
        }
        Ok(true)
    }

    /// Linux ends streaming mode at a system call and keeps `za`.
    pub(crate) fn leave_streaming(&mut self) {
        if self.program.za.is_some() && self.program.interprets {
            self.run_leave();
        } else if self.program.za.is_some() {
            self.enter(STREAMING, ZERO);
        }
    }

    // Sets the `which` bits of SVCR to `on`. Entering or leaving streaming mode clears the vector
    // registers, and turning `za` on clears it.
    fn enter(&mut self, which: u32, on: Value) {
        let old = Value::Reg(Reg(SVCR));
        let kept = self.bin(BinOp::And, old, Value::Imm(!which));
        let new = self.bin(BinOp::Or, kept, on);
        let changed = self.bin(BinOp::Xor, old, new);
        if which & STREAMING != 0 {
            let moved = self.bin(BinOp::And, changed, Value::Imm(STREAMING));
            let same = (IrCond::Eq, moved, ZERO);
            for r in self.streamed() {
                let mark = self.mark();
                let x = self.select(same, Value::Reg(Reg(r)), ZERO);
                self.mov(Reg(r), x);
                self.release(mark);
            }
            if self.tracks {
                // Every exception counts as raised.
                let x = self.select(same, Value::Reg(Reg(FPSR)), Value::Imm(0x0800_003F));
                self.mov(Reg(FPSR), x);
            }
        }
        if which & STORAGE != 0 {
            let started = self.bin(BinOp::And, changed, new);
            let when = self.bin(BinOp::And, started, Value::Imm(STORAGE));
            let base = self.za_base();
            for w in 0..hidden(self.span.into()) as i32 / 4 {
                self.push(Op::StoreIf {
                    when,
                    src: ZERO,
                    base,
                    offset: 4 * w,
                    size: 4,
                });
            }
        }
        self.mov(Reg(SVCR), new);
    }
}
