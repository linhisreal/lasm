use lasm_ir::{BinOp, Diagnostic, Op, Reg, Value};

use crate::lower::{Instr, Lowerer, RDI};
use crate::parser::Operand;

// Masked-out elements use the always-mapped `%fs` block instead, so they can't fault.
impl Lowerer<'_> {
    fn guarded(&mut self, flag: Value, base: Value, offset: u32) -> (Reg, i32) {
        let away = Value::Imm(self.tls_base.wrapping_sub(offset));
        let Value::Reg(at) = self.select(flag, base, away) else {
            unreachable!("a select lands in a temp")
        };
        (at, offset as i32)
    }

    fn load_at(&mut self, (base, offset): (Reg, i32), size: u8) -> Value {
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

    fn store_masked(&mut self, flag: Value, at: (Reg, i32), value: Value, size: u8) {
        let old = self.load_at(at, size);
        let src = self.select(flag, value, old);
        self.push(Op::Store {
            src,
            base: at.0,
            offset: at.1,
            size,
        });
    }

    fn sign_flags(&mut self, mask: &[Value], w: usize) -> Vec<Value> {
        (0..mask.len())
            .map(|k| self.bin(BinOp::And, mask[k / w * w + w - 1], Value::Imm(0x8000_0000)))
            .collect()
    }

    pub(crate) fn masked_move(&mut self, instr: &Instr, name: &str) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        self.expect_operands(ops, &[3])?;
        let w = if matches!(name, "maskmovpd" | "pmaskmovq") {
            2
        } else {
            1
        };
        let Operand::Reg(mask) = ops[1] else {
            return Err(self.error_at(1, "expected a mask register"));
        };
        let size = mask.size;
        let m = self.read(&ops[1], size)?;
        let flags = self.sign_flags(&m, w);
        match (&ops[0], &ops[2]) {
            (Operand::Reg(_), Operand::Mem(mem)) => {
                let dst = self.vector_dst(&ops[0], instr.mnemonic)?;
                let (base, offset) = self.address(mem)?;
                let mut words = Vec::new();
                for (k, &flag) in flags.iter().enumerate() {
                    let at = self.guarded(
                        flag,
                        Value::Reg(base),
                        (offset as u32).wrapping_add(4 * k as u32),
                    );
                    let word = self.load_at(at, 4);
                    words.push(self.select(flag, word, Value::Imm(0)));
                }
                self.finish(dst, &words, true);
            }
            (Operand::Mem(mem), Operand::Reg(_)) => {
                let src = self.read(&ops[2], size)?;
                let (base, offset) = self.address(mem)?;
                for (k, &flag) in flags.iter().enumerate() {
                    let at = self.guarded(
                        flag,
                        Value::Reg(base),
                        (offset as u32).wrapping_add(4 * k as u32),
                    );
                    self.store_masked(flag, at, src[k], 4);
                }
            }
            _ => {
                return Err(self.error(format!(
                    "`{}` moves between a register and memory",
                    instr.mnemonic
                )));
            }
        }
        Ok(())
    }

    pub(crate) fn masked_bytes(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        self.expect_operands(ops, &[2])?;
        if !ops
            .iter()
            .all(|o| matches!(o, Operand::Reg(r) if r.size == 16))
        {
            return Err(self.error("`maskmovdqu` takes two xmm registers"));
        }
        let data = self.read(&ops[0], 16)?;
        let mask = self.read(&ops[1], 16)?;
        for i in 0..16 {
            let (k, shift) = (i / 4, 8 * (i % 4) as u32);
            let flag = self.bin(BinOp::And, mask[k], Value::Imm(0x80 << shift));
            let at = self.guarded(flag, Value::Reg(Reg(RDI)), i as u32);
            let byte = if shift == 0 {
                data[k]
            } else {
                self.bin(BinOp::Srl, data[k], Value::Imm(shift))
            };
            self.store_masked(flag, at, byte, 1);
        }
        Ok(())
    }

    pub(crate) fn gather(&mut self, instr: &Instr, name: &str) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        self.expect_operands(ops, &[3])?;
        let kind = name
            .strip_prefix('p')
            .unwrap_or(name)
            .trim_start_matches("gather");
        let ix = if kind.starts_with('q') { 2 } else { 1 };
        let w = if matches!(&kind[1..], "pd" | "q") {
            2
        } else {
            1
        };
        let dst = self.vector_dst(&ops[0], instr.mnemonic)?;
        let (Operand::Mem(mem), Operand::Reg(mask)) = (&ops[1], &ops[2]) else {
            return Err(self.error(format!(
                "`{}` takes a register, a vector-indexed address and a mask register",
                instr.mnemonic
            )));
        };
        let Some(index) = mem
            .index
            .filter(|i| i.size >= 16 && !mem.rip && mem.segment.is_none())
        else {
            return Err(self.error_at(1, "a gather needs an xmm or ymm index"));
        };
        if dst.slot == index.slot || dst.slot == mask.slot || index.slot == mask.slot {
            return Err(
                self.error("a gather's destination, index and mask registers must all differ")
            );
        }
        let n = (dst.size as usize / 4 / w).min(index.size as usize / 4 / ix);
        let idx = self.read(&Operand::Reg(index), index.size)?;
        let m = self.read(&ops[2], dst.size)?;
        let old = self.read(&ops[0], dst.size)?;
        let disp = self.value(&mem.disp)? as u32;
        let shift = mem.scale.trailing_zeros();
        let mut words = vec![Value::Imm(0); 8];
        for i in 0..n {
            let flag = self.bin(BinOp::And, m[i * w + w - 1], Value::Imm(0x8000_0000));
            if self.check_addresses {
                let lo = idx[i * ix];
                let hi = if ix == 2 {
                    idx[i * ix + 1]
                } else {
                    self.bin(BinOp::Sra, lo, Value::Imm(31))
                };
                let base = mem.base.map(|b| b.slot);
                let active = self.bin(BinOp::Sra, flag, Value::Imm(31));
                self.check_sum(base, Some([lo, hi]), shift, disp as i32, Some(active));
            }
            let scaled = self.bin(BinOp::Sll, idx[i * ix], Value::Imm(shift));
            let addr = match mem.base {
                Some(base) => self.bin(BinOp::Add, scaled, Value::Reg(Reg(base.slot))),
                None => scaled,
            };
            for j in 0..w {
                let at = self.guarded(flag, addr, disp.wrapping_add(4 * j as u32));
                let word = self.load_at(at, 4);
                words[i * w + j] = self.select(flag, word, old[i * w + j]);
            }
        }
        self.put(dst, 0, &words);
        self.put(*mask, 0, &[Value::Imm(0); 8]);
        Ok(())
    }
}
