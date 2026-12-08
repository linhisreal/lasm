//! SIMD and floating-point registers, for what compilers use them for in integer code: moving
//! and copying 64- and 128-bit values. `vN` is four word slots from `VECTORS + 4N`, low first.

use lasm_ir::{BinOp, Diagnostic, Op, Reg, Value};

use super::VECTORS;
use super::ops::{Lowerer, Words, ZERO};
use crate::a64::parser::{Form, Operand, UPPER, Vreg};
use crate::common::Isa;

type Result<T> = std::result::Result<T, Diagnostic>;

pub(crate) fn word(v: Vreg, w: u8) -> Reg {
    let upper = if v.n & UPPER != 0 { 2 } else { 0 };
    Reg(VECTORS + 4 * u16::from(v.n & !UPPER) + upper + u16::from(w))
}

impl Lowerer<'_> {
    pub(crate) fn vector(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        if self.extension(mnemonic, ops)?
            || self.neon(mnemonic, ops)?
            || self.float(mnemonic, ops)?
        {
            return Ok(());
        }
        match mnemonic {
            "ldr" | "ldur" | "ldp" | "ldnp" => self.load_vector(mnemonic, ops),
            "str" | "stur" | "stp" | "stnp" => self.store_vector(mnemonic, ops),
            "mov" | "umov" | "ins" | "fmov" | "orr" => self.move_vector(mnemonic, ops),
            "movi" => {
                self.count(ops, &[2])?;
                let v = self.vreg(ops, 0)?;
                let value = self.int(ops, 1, i64::MIN, i64::MAX)?;
                let lane = match v.form {
                    Form::Lanes(_, bytes) | Form::Scalar(bytes) => bytes.min(8),
                    _ => return Err(self.error_at(0, "expected a register")),
                };
                let words = self.replicate(&self.imm(value, lane == 8), lane, v.bytes());
                self.write_vector(v, &words);
                Ok(())
            }
            "dup" => {
                self.count(ops, &[2])?;
                let v = self.vreg(ops, 0)?;
                let lane = match v.form {
                    Form::Lanes(_, lane) => lane,
                    Form::Scalar(_) => return self.move_vector(mnemonic, ops),
                    _ => {
                        return Err(self.error_at(0, "expected an arrangement such as `v0.4s`"));
                    }
                };
                let source = match &ops[1] {
                    Operand::Reg(g) => self.read(*g),
                    Operand::Vector(
                        e @ Vreg {
                            form: Form::Element(..),
                            ..
                        },
                    ) => self.read_vector(*e),
                    _ => return Err(self.error_at(1, "expected a register or an element")),
                };
                let words = self.replicate(&source, lane, v.bytes());
                self.write_vector(v, &words);
                Ok(())
            }
            _ => Err(self.error(format!(
                "`{mnemonic}` on SIMD and floating-point registers is not supported yet"
            ))),
        }
    }

    fn vreg(&self, ops: &[Operand], i: usize) -> Result<Vreg> {
        match ops.get(i) {
            Some(Operand::Vector(v)) => Ok(*v),
            _ => Err(self.error_at(i, "expected a SIMD and floating-point register")),
        }
    }

    /// The register's bytes as words; a lane under 4 bytes comes zero-extended in one word.
    pub(crate) fn read_vector(&mut self, v: Vreg) -> Words {
        let bytes = v.bytes();
        let start = match v.form {
            Form::Element(lane, index) => lane as u32 * index as u32,
            _ => 0,
        };
        if bytes >= 4 {
            let first = (start / 4) as u8;
            return (0..bytes / 4)
                .map(|w| Value::Reg(word(v, first + w)))
                .collect();
        }
        let source = Value::Reg(word(v, (start / 4) as u8));
        let shifted = match start % 4 {
            0 => source,
            byte => self.bin(BinOp::Srl, source, Value::Imm(8 * byte)),
        };
        let mask = if bytes == 1 { 0xFF } else { 0xFFFF };
        vec![self.bin(BinOp::And, shifted, Value::Imm(mask))]
    }

    /// Writes `words` to the bytes `v` names. A scalar or 64-bit write clears the bytes above it,
    /// and an element write keeps the other lanes.
    pub(crate) fn write_vector(&mut self, v: Vreg, words: &[Value]) {
        if let Some(caught) = &mut self.caught {
            *caught = words.to_vec();
            return;
        }
        let bytes = v.bytes() as u32;
        let (start, keep_rest) = match v.form {
            Form::Element(lane, index) => (lane as u32 * index as u32, true),
            // An A32 `d` register is half of a `q`, and writing one keeps the other.
            _ => (0, self.program.isa == Isa::A32),
        };
        if bytes < 4 {
            let at = word(v, (start / 4) as u8);
            let shift = 8 * (start % 4);
            let mask = if bytes == 1 { 0xFFu32 } else { 0xFFFF };
            let value = self.bin(BinOp::And, words[0], Value::Imm(mask));
            let value = if shift == 0 {
                value
            } else {
                self.bin(BinOp::Sll, value, Value::Imm(shift))
            };
            let kept = if keep_rest {
                self.bin(BinOp::And, Value::Reg(at), Value::Imm(!(mask << shift)))
            } else {
                ZERO
            };
            let merged = self.bin(BinOp::Or, kept, value);
            self.mov(at, merged);
            if !keep_rest {
                for w in 1..4 {
                    self.mov(word(v, w), ZERO);
                }
            }
            return;
        }
        let first = (start / 4) as u8;
        for (w, &value) in words.iter().take((bytes / 4) as usize).enumerate() {
            self.mov(word(v, first + w as u8), value);
        }
        if !keep_rest {
            for w in (bytes / 4) as u8..4 {
                self.mov(word(v, w), ZERO);
            }
        }
    }

    /// `value`, `lane` bytes wide, repeated across `total` bytes, as words.
    pub(crate) fn replicate(&mut self, value: &[Value], lane: u8, total: u8) -> Words {
        let one = match lane {
            1 | 2 => {
                let mask = if lane == 1 { 0xFF } else { 0xFFFF };
                let mut w = self.bin(BinOp::And, value[0], Value::Imm(mask));
                let mut width = lane as u32 * 8;
                while width < 32 {
                    let up = self.bin(BinOp::Sll, w, Value::Imm(width));
                    w = self.bin(BinOp::Or, w, up);
                    width *= 2;
                }
                vec![w]
            }
            4 => vec![value[0]],
            _ => vec![value[0], value.get(1).copied().unwrap_or(ZERO)],
        };
        let words = (total as usize).max(4) / 4;
        one.iter().copied().cycle().take(words).collect()
    }

    fn load_vector(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        let pair = matches!(mnemonic, "ldp" | "ldnp");
        let first = self.vreg(ops, 0)?;
        let at = if pair { 2 } else { 1 };
        if let (false, Some(Operand::Literal(value))) = (pair, ops.get(1)) {
            self.count(ops, &[2])?;
            let mut words = self.pooled(value, first.bytes() > 4)?;
            words.resize(first.bytes().div_ceil(4) as usize, ZERO);
            self.write_vector(first, &words);
            return Ok(());
        }
        let (base, offset, writeback) = match ops.get(1) {
            Some(Operand::Sym(name, offset)) if !pair => {
                self.count(ops, &[2])?;
                let addr = self.symbol(1, name, *offset)?;
                let base = self.temp();
                self.mov(base, Value::Imm(addr));
                (base, 0, None)
            }
            _ => {
                self.count(ops, &[at + 1, at + 2])?;
                self.address(ops, at)?
            }
        };
        let mut regs = vec![first];
        if pair {
            regs.push(self.vreg(ops, 1)?);
        }
        let mut loaded = Vec::new();
        for (k, v) in regs.iter().enumerate() {
            let bytes = v.bytes();
            let start = offset.wrapping_add(k as i32 * bytes as i32);
            let words: Words = if bytes >= 4 {
                (0..bytes / 4)
                    .map(|w| self.load_word(base, start.wrapping_add(4 * w as i32), 4))
                    .collect()
            } else {
                vec![self.load_word(base, start, bytes)]
            };
            loaded.push(words);
        }
        self.update_base(writeback);
        for (v, words) in regs.into_iter().zip(loaded) {
            self.write_vector(v, &words);
        }
        Ok(())
    }

    pub(crate) fn load_word(&mut self, base: Reg, offset: i32, size: u8) -> Value {
        let dst = self.temp();
        self.push(Op::Load {
            dst,
            base,
            offset,
            size,
            signed: false,
        });
        Value::Reg(dst)
    }

    fn store_vector(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        let pair = matches!(mnemonic, "stp" | "stnp");
        let at = if pair { 2 } else { 1 };
        self.count(ops, &[at + 1, at + 2])?;
        let mut regs = vec![self.vreg(ops, 0)?];
        if pair {
            regs.push(self.vreg(ops, 1)?);
        }
        let (base, offset, writeback) = self.address(ops, at)?;
        for (k, v) in regs.into_iter().enumerate() {
            let bytes = v.bytes();
            let start = offset.wrapping_add(k as i32 * bytes as i32);
            let words = self.read_vector(v);
            if bytes < 4 {
                self.push(Op::Store {
                    src: words[0],
                    base,
                    offset: start,
                    size: bytes,
                });
                continue;
            }
            for (w, src) in words.into_iter().enumerate() {
                self.push(Op::Store {
                    src,
                    base,
                    offset: start.wrapping_add(4 * w as i32),
                    size: 4,
                });
            }
        }
        self.update_base(writeback);
        Ok(())
    }

    // `mov`, `umov`, `ins`, `fmov` and the `orr` copy, between general and SIMD registers.
    fn move_vector(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        if mnemonic == "orr" {
            // `orr v0.16b, v1.16b, v1.16b` is the copy `mov` stands for.
            self.count(ops, &[3])?;
            if ops[1] != ops[2] {
                return Err(self.error("vector `orr` is not supported yet"));
            }
        } else {
            self.count(ops, &[2])?;
        }
        let words = match &ops[1] {
            Operand::Vector(v) => self.read_vector(*v),
            Operand::Reg(g) => self.read(*g),
            Operand::Imm(0) if mnemonic == "fmov" => vec![ZERO, ZERO],
            _ => return Err(self.error_at(1, "expected a register")),
        };
        match &ops[0] {
            Operand::Vector(v) => self.write_vector(*v, &words),
            Operand::Reg(g) => {
                let mut words = words;
                words.resize(2, ZERO);
                self.write(*g, &words);
            }
            _ => return Err(self.error_at(0, "expected a register")),
        }
        Ok(())
    }
}
