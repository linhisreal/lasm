use lasm_ir::{Addr, BinOp, Diagnostic, Op, Reg, SimdOp, Terminator, Value};

use super::{
    DIRECTION, END_OF_TEXT, Instr, Lowerer, RAX, RBP, RDX, RSP, gpr, is_vector, reg, split,
    string_op,
};
use crate::flags;
use crate::parser::{Mem, Operand, is_mask};
use crate::sse;
use crate::{tiles, x87};

// rdi, rsi, rdx, r10, r8 and r9.
pub(crate) const ARGUMENTS: [u16; 6] = [14, 12, 4, 20, 16, 18];

fn jump(target: Result<Addr, Reg>) -> Terminator {
    match target {
        Ok(addr) => Terminator::Jump(addr),
        Err(base) => Terminator::JumpIndirect {
            base,
            offset: 0,
            link: None,
        },
    }
}

impl Lowerer<'_> {
    pub(crate) fn system_call(&mut self, args: [u16; 6]) {
        let args = args.into_iter().flat_map(|slot| [slot, slot + 1]);
        self.push(Op::Syscall {
            reads: [RAX, RAX + 1].into_iter().chain(args).map(Reg).collect(),
            writes: vec![Reg(0), Reg(1)],
        });
    }

    pub(crate) fn instr(&mut self, instr: &Instr) -> Result<Option<Terminator>, Diagnostic> {
        let ops = instr.operands;
        let mnemonic = instr.mnemonic;
        if ops.iter().any(x87::is_stacked) || x87::handles(mnemonic) {
            return self.x87(instr).map(|()| None);
        }
        if tiles::handles(mnemonic) || ops.iter().any(tiles::is_tile) {
            return self.tiles(instr).map(|()| None);
        }
        let base = |op: &Operand| match op {
            Operand::Mem(mem) => mem.base,
            _ => None,
        };
        if let Some(i) =
            (ops.iter()).position(|op| base(op).is_some_and(|b| b.size >= 16 || is_mask(b)))
        {
            return Err(self.error_at(i, "the base of an address must be a general register"));
        }
        if self.program.wide && crate::avx512::needs(mnemonic, &self.evex.decor, ops) {
            return self.avx512(instr).map(|()| None);
        }
        self.check_avx(instr)?;
        match mnemonic {
            "nop" | "endbr64" => {}
            "std" | "cld" => {
                if self.program.direction {
                    self.push(Op::Mov {
                        dst: Reg(DIRECTION),
                        src: Value::Imm((mnemonic == "std") as u32),
                    });
                }
            }
            END_OF_TEXT => return Ok(Some(Terminator::EndOfText)),
            "syscall" if self.program.prctl => self.thread_call(),
            "syscall" => self.system_call(ARGUMENTS),
            // Linux keeps the counters to itself unless a program asks for them.
            "rdpmc" => self.push(Op::Trap(
                "`rdpmc` is not allowed in user programs".to_string(),
            )),
            "ud2" | "ud1" | "ud0" | "hlt" => {
                self.push(Op::Trap(format!("illegal instruction `{mnemonic}`")));
            }
            "mov" | "movabs" => {
                self.expect_operands(ops, &[2])?;
                let size = self.size(instr)?;
                let words = self.read(&ops[1], size)?;
                self.write(&ops[0], size, &words)?;
            }
            "movq" | "movd" => {
                self.expect_operands(ops, &[2])?;
                let size = if mnemonic == "movq" { 8 } else { 4 };
                let words = self.read(&ops[1], size)?;
                self.write(&ops[0], size, &words)?;
            }
            "movdqu" | "movdqa" | "movups" | "movaps" | "movupd" | "movapd" => {
                self.expect_operands(ops, &[2])?;
                if !ops.iter().any(is_vector) {
                    return Err(self.error(format!("`{mnemonic}` needs an xmm register")));
                }
                let words = self.read(&ops[1], 16)?;
                self.write(&ops[0], 16, &words)?;
            }
            "pxor" | "xorps" | "xorpd"
                if ops.len() == 2 && is_vector(&ops[0]) && ops[0] == ops[1] =>
            {
                self.write(&ops[0], 16, &[Value::Imm(0); 4])?;
            }
            "movzx" | "movsx" | "movsxd" => {
                self.extend(instr)?;
            }
            "imul" if ops.len() > 1 => {
                self.multiply(instr)?;
            }
            "mul" | "imul" => {
                self.expect_operands(ops, &[1])?;
                let size = self.size(instr)?;
                self.widening_mul(mnemonic == "imul", &ops[0], size)?;
            }
            "div" | "idiv" => {
                self.expect_operands(ops, &[1])?;
                let size = self.size(instr)?;
                self.divide(mnemonic == "idiv", &ops[0], size)?;
            }
            "shl" | "sal" | "shr" | "sar" | "rol" | "ror" => {
                self.expect_operands(ops, &[1, 2])?;
                let size = self.size(instr)?;
                self.shift(mnemonic, ops, size)?;
            }
            "cbw" | "cwde" | "cdqe" | "cwd" | "cdq" | "cqo" => {
                self.extend_accumulator(instr)?;
            }
            "lea" => {
                self.load_address(instr)?;
            }
            "add" | "sub" | "and" | "or" | "xor" | "cmp" | "test" | "adc" | "sbb" => {
                self.arithmetic(instr)?;
            }
            "crc32" => {
                self.crc32(instr)?;
            }
            "popcnt" => {
                self.count_ones(instr)?;
            }
            _ if super::BIT_OPS.contains(&mnemonic) => self.bit_op(instr)?,
            _ if super::MACHINE_OPS.contains(&mnemonic) => return self.machine(instr),
            "not" | "neg" | "inc" | "dec" => {
                self.arithmetic_on_one(instr)?;
            }
            _ if flags::condition(mnemonic).is_some() => {
                let name = flags::condition(mnemonic).unwrap_or_default();
                let flags = self.flags()?;
                let test = self.test(name, &flags)?;
                return self.conditional(mnemonic, test, instr);
            }
            "xchg" => {
                self.exchange(instr)?;
            }
            "push" => {
                self.expect_operands(ops, &[1])?;
                let words = match &ops[0] {
                    Operand::Imm(expr) => split(self.value(expr)? as u64).to_vec(),
                    other => self.read(other, 8)?,
                };
                let words = self.stash(words);
                self.push_words(&words);
            }
            "pop" => {
                self.expect_operands(ops, &[1])?;
                let words = self.pop_words();
                self.write(&ops[0], 8, &words)?;
            }
            "leave" => {
                self.mov(RSP, reg(RBP));
                self.mov(RSP + 1, reg(RBP + 1));
                let words = self.pop_words();
                self.mov(RBP, words[0]);
                self.mov(RBP + 1, words[1]);
            }
            "call" => {
                self.expect_operands(ops, &[1])?;
                let target = self.target(&ops[0])?;
                self.push_words(&split(self.next as u64));
                return Ok(Some(jump(target)));
            }
            "jmp" => {
                self.expect_operands(ops, &[1])?;
                return Ok(Some(jump(self.target(&ops[0])?)));
            }
            "ret" => {
                self.expect_operands(ops, &[0, 1])?;
                let words = self.pop_words();
                if let Some(Operand::Imm(expr)) = ops.first() {
                    let extra = self.value(expr)?;
                    self.adjust_rsp(extra);
                }
                let Value::Reg(base) = words[0] else {
                    unreachable!("popped words are temps")
                };
                return Ok(Some(jump(Err(base))));
            }
            "vzeroupper" | "vzeroall" => self.sse(instr)?,
            _ if !ops.is_empty() && sse::handles(mnemonic) => self.sse(instr)?,
            _ if ops.is_empty() && string_op(mnemonic).is_some() => {
                let op = string_op(mnemonic).expect("checked above");
                return self.string(op);
            }
            _ if mnemonic.starts_with("rep") => {
                return Err(self.error(format!("string instruction `{mnemonic}` is not supported")));
            }
            _ if ops.iter().any(is_vector) => {
                return Err(self.error(format!("SSE instruction `{mnemonic}` is not supported")));
            }
            _ => {
                return Err(self.error(format!("unknown instruction `{mnemonic}`")));
            }
        }
        Ok(None)
    }

    fn extend(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        let mnemonic = instr.mnemonic;

        self.expect_operands(ops, &[2])?;
        let to = self.size(instr)?;
        let from = match (instr.src_size, &ops[1]) {
            (Some(s), _) => s,
            (None, Operand::Reg(r)) => r.size,
            (None, Operand::Mem(Mem { size: Some(s), .. })) => *s,
            _ if mnemonic == "movsxd" => 4,
            _ => return Err(self.error("source size is ambiguous; add a size suffix")),
        };
        let word = self.read(&ops[1], from)?[0];
        let words = if mnemonic == "movzx" {
            vec![word, Value::Imm(0)]
        } else {
            self.sign_extend(word, from, to)
        };
        self.write(&ops[0], to, &words)?;
        Ok(())
    }

    fn multiply(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let ops = instr.operands;

        self.expect_operands(ops, &[2, 3])?;
        let size = self.size(instr)?;
        let (x, y) = if ops.len() == 3 {
            (&ops[1], &ops[2])
        } else {
            (&ops[0], &ops[1])
        };
        let a = self.read(x, size)?;
        let b = self.read(y, size)?;
        let product = self.mul_low(&a, &b);
        if self.save {
            self.save_imul(&a, &b, size);
        }
        self.write(&ops[0], size, &product)?;
        Ok(())
    }

    fn extend_accumulator(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let mnemonic = instr.mnemonic;

        let (from, to) = match mnemonic {
            "cbw" => (1, 2),
            "cwde" | "cwd" => (2, 4),
            _ => (4, 8),
        };
        if mnemonic == "cqo" {
            let sign = self.bin(BinOp::Sra, reg(RAX + 1), Value::Imm(31));
            self.write_reg(gpr(RDX, 8), 8, &[sign, sign]);
            return Ok(());
        }
        let source = self.read_reg(gpr(RAX, from), from)[0];
        let wide = self.sign_extend(source, from, to.max(4));
        if matches!(mnemonic, "cbw" | "cwde" | "cdqe") {
            self.write_reg(gpr(RAX, to), to, &wide);
        } else {
            let size = if mnemonic == "cwd" { 2 } else { from };
            let sign = self.bin(BinOp::Sra, *wide.last().unwrap_or(&source), Value::Imm(31));
            self.write_reg(gpr(RDX, size), size, &[sign, sign]);
        }
        Ok(())
    }

    fn load_address(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let ops = instr.operands;

        self.expect_operands(ops, &[2])?;
        let size = self.size(instr)?;
        let words = match &ops[1] {
            Operand::Mem(mem) => self.effective_address(mem, size)?,
            Operand::Imm(e) if e.minus.is_some() => self.read(&ops[1], size)?,
            _ => return Err(self.error_at(1, "`lea` needs a memory operand")),
        };
        self.write(&ops[0], size, &words)?;
        Ok(())
    }

    fn arithmetic(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        let mnemonic = instr.mnemonic;

        self.expect_operands(ops, &[2])?;
        let size = self.size(instr)?;
        let a = self.read(&ops[0], size)?;
        let b = self.read(&ops[1], size)?;
        let carry = if matches!(mnemonic, "adc" | "sbb") {
            let flags = self.flags()?;
            let test = self.test("b", &flags)?;
            let bit = self.set(test);
            Some([bit, Value::Imm(0)])
        } else {
            None
        };
        let result = match mnemonic {
            "add" | "adc" => self.add(&a, &b),
            "sub" | "cmp" | "sbb" => self.sub(&a, &b),
            "and" | "test" => self.logic(BinOp::And, &a, &b),
            "or" => self.logic(BinOp::Or, &a, &b),
            _ => self.logic(BinOp::Xor, &a, &b),
        };
        let result = match carry {
            Some(bit) if mnemonic == "adc" => self.add(&result, &bit[..a.len()]),
            Some(bit) => self.sub(&result, &bit[..a.len()]),
            None => result,
        };
        if self.snapshot {
            let r = self.narrow(result.clone(), size);
            self.record(&a, &b, &r);
        }
        if !matches!(mnemonic, "cmp" | "test") {
            self.write(&ops[0], size, &result)?;
        }
        Ok(())
    }

    fn arithmetic_on_one(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        let mnemonic = instr.mnemonic;

        self.expect_operands(ops, &[1])?;
        let size = self.size(instr)?;
        let a = self.read(&ops[0], size)?;
        let words = if size == 8 { 2 } else { 1 };
        let zero = [Value::Imm(0); 2];
        let one = split(1);
        let (x, y): (&[Value], &[Value]) = match mnemonic {
            "neg" => (&zero[..words], &a),
            "not" => (&a, &[Value::Imm(u32::MAX); 2][..words]),
            _ => (&a, &one[..words]),
        };
        let result = match mnemonic {
            "not" => self.logic(BinOp::Xor, x, y),
            "inc" => self.add(x, y),
            _ => self.sub(x, y),
        };
        if self.snapshot {
            let r = self.narrow(result.clone(), size);
            self.record(x, y, &r);
        }
        self.write(&ops[0], size, &result)?;
        Ok(())
    }

    fn crc32(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let ops = instr.operands;

        self.expect_operands(ops, &[2])?;
        let width = match &ops[0] {
            Operand::Reg(r) if matches!(r.size, 4 | 8) => r.size,
            _ => return Err(self.error_at(0, "`crc32` writes a 32- or 64-bit register")),
        };
        let size = match (instr.size, &ops[1]) {
            (Some(size), _) => size,
            (None, Operand::Reg(r)) => r.size,
            (None, Operand::Mem(Mem { size: Some(s), .. })) => *s,
            _ => {
                return Err(self.error("operand size is ambiguous; add a size suffix or `PTR`"));
            }
        };
        let crc = self.read(&ops[0], 4)?[0];
        let mut data = self.read(&ops[1], size)?;
        data.resize(2, Value::Imm(0));
        let out = self.simd_call(SimdOp::Crc, size * 8, 1, [vec![crc], data].concat());
        let words = [out[0], Value::Imm(0)];
        self.write(&ops[0], width, &words[..width as usize / 4])?;
        Ok(())
    }

    fn count_ones(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let ops = instr.operands;

        self.expect_operands(ops, &[2])?;
        let size = self.size(instr)?;
        let src = self.read(&ops[1], size)?;
        let counts: Vec<Value> = src.iter().map(|&w| self.count_bits(w)).collect();
        let mut result = vec![counts[0]];
        if let Some(&high) = counts.get(1) {
            result[0] = self.bin(BinOp::Add, counts[0], high);
            result.push(Value::Imm(0));
        }
        self.record(&src, &src, &result);
        self.write(&ops[0], size, &result)?;
        Ok(())
    }

    fn exchange(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let ops = instr.operands;

        self.expect_operands(ops, &[2])?;
        let size = self.size(instr)?;
        let a = self.read(&ops[0], size)?;
        let a = self.stash(a);
        let b = self.read(&ops[1], size)?;
        let b = self.stash(b);
        self.write(&ops[0], size, &b)?;
        self.write(&ops[1], size, &a)?;
        Ok(())
    }
}
