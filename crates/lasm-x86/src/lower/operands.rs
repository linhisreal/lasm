use lasm_ir::{Access, BinOp, Block, Cond, Diagnostic, Op, Reg, Terminator, Value};

use super::{FS_BASE, GS_BASE, Lowerer, is_temp, mask, reg, split, vector_slot};
use crate::parser::{Mem, Operand, RegRef, Segment};

impl Lowerer<'_> {
    fn note_access(&mut self, mem: &Mem, offset: i64) {
        self.access.get_or_insert(Access {
            base: mem.base.map(|b| Reg(b.slot)),
            index: mem.index.map(|i| (Reg(i.slot), mem.scale)),
            offset,
        });
    }

    pub(crate) fn address(&mut self, mem: &Mem) -> Result<(Reg, i32), Diagnostic> {
        if mem.index.is_some_and(|i| i.size >= 16) {
            return Err(self.error("a vector index works only in a gather"));
        }
        let mut disp = self.value(&mem.disp)?;
        if mem.rip && mem.disp.sym.is_none() {
            disp = disp.wrapping_add(self.next as i64);
        }
        let segment = mem.segment.and_then(|s| self.segment(s, &mut disp));
        self.note_access(mem, disp);
        let offset = disp as u32 as i32;
        if self.check_addresses && (mem.base.is_some() || mem.index.is_some()) {
            self.check_address(mem, offset);
        }
        let base = match (mem.base, mem.index) {
            (Some(base), None) if segment.is_none() => return Ok((Reg(base.slot), offset)),
            (Some(base), None) => reg(base.slot),
            (base, Some(index)) => {
                let shift = mem.scale.trailing_zeros();
                let scaled = if shift == 0 {
                    reg(index.slot)
                } else {
                    self.bin(BinOp::Sll, reg(index.slot), Value::Imm(shift))
                };
                match base {
                    Some(base) => self.bin(BinOp::Add, scaled, reg(base.slot)),
                    None => scaled,
                }
            }
            (None, None) if segment.is_some() => Value::Imm(0),
            (None, None) => {
                let t = self.temp();
                self.mov(t.0, Value::Imm(offset as u32));
                return Ok((t, 0));
            }
        };
        let base = match segment {
            Some(segment) => self.bin(BinOp::Add, segment, base),
            None => base,
        };
        let Value::Reg(base) = base else {
            unreachable!("address math lands in a temp")
        };
        Ok((base, offset))
    }

    fn segment(&mut self, segment: Segment, disp: &mut i64) -> Option<Value> {
        // `%fs` is a constant and `%gs` is 0 unless the program sets them.
        let tls = self.tls_base;
        match segment {
            Segment::Fs if self.program.moves_fs => {
                Some(self.bin(BinOp::Xor, reg(FS_BASE), Value::Imm(tls)))
            }
            Segment::Gs if self.program.moves_gs => Some(reg(GS_BASE)),
            Segment::Fs => {
                *disp = disp.wrapping_add(tls as i64);
                None
            }
            Segment::Gs => None,
        }
    }

    fn check_address(&mut self, mem: &Mem, offset: i32) {
        if let (Some(base), None, true) = (mem.base, mem.index, offset >= -(1 << 30))
            && !self.proven.insert(base.slot)
        {
            return;
        }
        let index = mem.index.map(|i| [reg(i.slot), reg(i.slot + 1)]);
        let shift = mem.scale.trailing_zeros();
        self.check_sum(mem.base.map(|b| b.slot), index, shift, offset, None);
    }

    pub(crate) fn check_sum(
        &mut self,
        base: Option<u16>,
        index: Option<[Value; 2]>,
        shift: u32,
        offset: i32,
        active: Option<Value>,
    ) {
        // Memory is at most 1 GiB, so only base + index * scale can put an access past 4 GiB.
        let near = offset >= -(1 << 30);
        let words = |slot: u16| [reg(slot), reg(slot + 1)];
        let mut sum = match (base, near) {
            (Some(base), true) => words(base),
            (base, _) => {
                let disp = [Value::Imm(offset as u32), Value::Imm((offset >> 31) as u32)];
                match base {
                    Some(base) => {
                        let added = self.add(&disp, &words(base));
                        [added[0], added[1]]
                    }
                    None => disp,
                }
            }
        };
        if let Some([lo, hi]) = index {
            let scaled = if shift == 0 {
                [lo, hi]
            } else {
                let up = self.bin(BinOp::Sll, hi, Value::Imm(shift));
                let carried = self.bin(BinOp::Srl, lo, Value::Imm(32 - shift));
                let hi = self.bin(BinOp::Or, up, carried);
                [self.bin(BinOp::Sll, lo, Value::Imm(shift)), hi]
            };
            let added = self.add(&sum, &scaled);
            sum = [added[0], added[1]];
        }
        let expected = if near {
            self.bin(BinOp::Sra, sum[0], Value::Imm(31))
        } else {
            Value::Imm(0)
        };
        let (a, b) = match active {
            Some(active) => {
                let wrong = self.bin(BinOp::Xor, sum[1], expected);
                (self.bin(BinOp::And, wrong, active), Value::Imm(0))
            }
            None => (sum[1], expected),
        };
        let trap = self.pc + 1;
        self.push(Op::Exit {
            cond: Cond::Ne,
            a,
            b,
            target: trap,
        });
        let message = format!("memory address past 4 GiB at {:#010x}", self.pc);
        self.trap.get_or_insert_with(|| Block {
            addr: trap,
            ops: vec![Op::Trap(message)],
            term: Terminator::EndOfText,
        });
    }

    pub(crate) fn read(&mut self, operand: &Operand, size: u8) -> Result<Vec<Value>, Diagnostic> {
        // Values narrower than 4 bytes come back zero-extended.
        if let Operand::Mem(mem) = operand
            && let Some(words) = self.read_evex(mem, size)?
        {
            return Ok(self.fill(words));
        }
        match operand {
            Operand::Reg(r) if r.size >= 16 => {
                let words = self.read_reg(*r, size);
                Ok(self.fill(words))
            }
            Operand::Reg(r) if r.size < size => Err(self.error("this register is too small")),
            Operand::Reg(r) => Ok(self.read_reg(*r, size)),
            Operand::Imm(_) if size >= 16 => Err(self.error("a constant can't be used here")),
            Operand::Imm(expr) => {
                let value = self.value(expr)? as u64;
                Ok(match size {
                    8 => split(value).to_vec(),
                    _ => vec![Value::Imm(value as u32 & mask(size))],
                })
            }
            Operand::Mem(mem) => {
                let (base, offset) = self.address(mem)?;
                if size < 4 {
                    let dst = self.temp();
                    self.push(Op::Load {
                        dst,
                        base,
                        offset,
                        size,
                        signed: false,
                    });
                    return Ok(vec![Value::Reg(dst)]);
                }
                Ok((0..size as i32 / 4)
                    .map(|word| {
                        let dst = self.temp();
                        self.push(Op::Load {
                            dst,
                            base,
                            offset: offset.wrapping_add(4 * word),
                            size: 4,
                            signed: false,
                        });
                        Value::Reg(dst)
                    })
                    .collect())
            }
            Operand::Indirect(_) | Operand::Target(_) => {
                Err(self.error("a jump target can't be used as a value"))
            }
        }
    }

    pub(crate) fn read_reg(&mut self, r: RegRef, size: u8) -> Vec<Value> {
        let size = size.min(r.size);
        let low = reg(r.slot);
        match size {
            16 | 32 | 64 => (0..size / 4).map(|i| reg(vector_slot(r, i))).collect(),
            8 => vec![low, reg(r.slot + 1)],
            4 => vec![low],
            _ if r.high8 => {
                let shifted = self.bin(BinOp::Srl, low, Value::Imm(8));
                vec![self.bin(BinOp::And, shifted, Value::Imm(0xFF))]
            }
            _ => vec![self.bin(BinOp::And, low, Value::Imm(mask(size)))],
        }
    }

    pub(crate) fn write(
        &mut self,
        operand: &Operand,
        size: u8,
        words: &[Value],
    ) -> Result<(), Diagnostic> {
        // A 4-byte register write clears the high half; narrower writes keep the rest.
        match operand {
            Operand::Reg(r) => {
                self.write_reg(*r, size, words);
                Ok(())
            }
            Operand::Mem(mem) => {
                let (base, offset) = self.address(mem)?;
                if size < 4 {
                    self.push(Op::Store {
                        src: words[0],
                        base,
                        offset,
                        size,
                    });
                    return Ok(());
                }
                for (i, &word) in words.iter().enumerate().take(size as usize / 4) {
                    self.push(Op::Store {
                        src: word,
                        base,
                        offset: offset.wrapping_add(4 * i as i32),
                        size: 4,
                    });
                }
                Ok(())
            }
            _ => Err(self.error("the destination must be a register or memory")),
        }
    }

    pub(crate) fn write_reg(&mut self, r: RegRef, size: u8, words: &[Value]) {
        let slot = r.slot;
        if r.size >= 16 {
            let given = (size as usize / 4).max(1);
            for i in 0..size.clamp(16, r.size) / 4 {
                let word = match words.get(i as usize) {
                    Some(&word) if (i as usize) < given => word,
                    _ => Value::Imm(0),
                };
                self.mov(vector_slot(r, i), word);
            }
            return;
        }
        match size {
            8 => {
                self.mov(slot, words[0]);
                self.mov(slot + 1, words[1]);
            }
            4 => {
                self.mov(slot, words[0]);
                self.mov(slot + 1, Value::Imm(0));
            }
            _ => {
                let (keep, shift) = match (size, r.high8) {
                    (1, true) => (0xFFFF_00FF, 8),
                    (1, false) => (0xFFFF_FF00, 0),
                    _ => (0xFFFF_0000, 0),
                };
                let mut value = self.bin(BinOp::And, words[0], Value::Imm(mask(size)));
                if shift > 0 {
                    value = self.bin(BinOp::Sll, value, Value::Imm(shift));
                }
                let kept = self.bin(BinOp::And, reg(slot), Value::Imm(keep));
                self.push(Op::Bin {
                    op: BinOp::Or,
                    dst: Reg(slot),
                    a: kept,
                    b: value,
                });
            }
        }
    }

    pub(crate) fn stash(&mut self, words: Vec<Value>) -> Vec<Value> {
        words
            .into_iter()
            .map(|w| match w {
                Value::Reg(r) if !is_temp(r.0) => {
                    let t = self.temp();
                    self.mov(t.0, w);
                    Value::Reg(t)
                }
                _ => w,
            })
            .collect()
    }

    pub(crate) fn select(&mut self, flag: Value, then: Value, otherwise: Value) -> Value {
        let dst = self.temp();
        self.push(Op::Select {
            dst,
            cond: Cond::Ne,
            a: flag,
            b: Value::Imm(0),
            then,
            otherwise,
        });
        Value::Reg(dst)
    }

    pub(crate) fn effective_address(
        &mut self,
        mem: &Mem,
        size: u8,
    ) -> Result<Vec<Value>, Diagnostic> {
        let mut disp = self.value(&mem.disp)?;
        if mem.rip && mem.disp.sym.is_none() {
            disp = disp.wrapping_add(self.next as i64);
        }
        self.note_access(mem, disp);
        let words = if size == 8 { 2 } else { 1 };
        let mut acc: Vec<Value> = split(disp as u64)[..words].to_vec();
        if let Some(base) = mem.base {
            let b = self.read_reg(RegRef { size: 8, ..base }, size.max(4));
            acc = self.add(&acc, &b);
        }
        if let Some(index) = mem.index {
            let i = self.read_reg(RegRef { size: 8, ..index }, size.max(4));
            let shift = mem.scale.trailing_zeros();
            let scaled = if shift == 0 {
                i
            } else if words == 1 {
                vec![self.bin(BinOp::Sll, i[0], Value::Imm(shift))]
            } else {
                let lo = self.bin(BinOp::Sll, i[0], Value::Imm(shift));
                let up = self.bin(BinOp::Sll, i[1], Value::Imm(shift));
                let carry = self.bin(BinOp::Srl, i[0], Value::Imm(32 - shift));
                vec![lo, self.bin(BinOp::Or, up, carry)]
            };
            acc = self.add(&acc, &scaled);
        }
        Ok(acc)
    }
}
