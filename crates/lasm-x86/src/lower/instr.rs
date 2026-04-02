use lasm_ir::{BinOp, Diagnostic, Op, Reg, SimdOp, Terminator, Value};

use super::{
    DIRECTION, END_OF_TEXT, Instr, Lowerer, RAX, RBP, RDX, RSP, gpr, is_vector, reg, split,
    string_op,
};
use crate::flags;
use crate::parser::{Mem, Operand};
use crate::sse;

impl Lowerer<'_> {
    pub(crate) fn instr(&mut self, instr: &Instr) -> Result<Option<Terminator>, Diagnostic> {
        let ops = instr.operands;
        let mnemonic = instr.mnemonic;
        match mnemonic {
            "nop" | "endbr64" => {}
            "std" | "cld" => {
                if self.direction {
                    self.push(Op::Mov {
                        dst: Reg(DIRECTION),
                        src: Value::Imm((mnemonic == "std") as u32),
                    });
                }
            }
            END_OF_TEXT => return Ok(Some(Terminator::EndOfText)),
            "syscall" => self.push(Op::Syscall {
                reads: [0, 1, 14, 15, 12, 13, 4, 5, 20, 21, 16, 17, 18, 19]
                    .map(Reg)
                    .to_vec(),
                writes: vec![Reg(0), Reg(1)],
            }),
            "ud2" | "hlt" => self.push(Op::Trap(format!("illegal instruction `{mnemonic}`"))),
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
            "bts" | "btr" | "btc" => {
                self.expect_operands(ops, &[2])?;
                let size = self.size(instr)?;
                let Operand::Imm(expr) = &ops[1] else {
                    return Err(self.error_at(1, "the bit index must be an immediate"));
                };
                let bit = self.value(expr)? as u32 & (8 * size as u32 - 1);
                let mut words = self.read(&ops[0], size)?;
                let (word, mask) = ((bit / 32) as usize, 1u32 << (bit % 32));
                if self.save {
                    let old = self.bin(BinOp::Srl, words[word], Value::Imm(bit % 32));
                    let old = self.bin(BinOp::And, old, Value::Imm(1));
                    self.save_word(old, 0b11110);
                }
                words[word] = match mnemonic {
                    "bts" => self.bin(BinOp::Or, words[word], Value::Imm(mask)),
                    "btr" => self.bin(BinOp::And, words[word], Value::Imm(!mask)),
                    _ => self.bin(BinOp::Xor, words[word], Value::Imm(mask)),
                };
                self.write(&ops[0], size, &words)?;
            }
            "movzx" | "movsx" | "movsxd" => {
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
            }
            "imul" if ops.len() > 1 => {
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
                let (from, to) = match mnemonic {
                    "cbw" => (1, 2),
                    "cwde" | "cwd" => (2, 4),
                    _ => (4, 8),
                };
                if mnemonic == "cqo" {
                    let sign = self.bin(BinOp::Sra, reg(RAX + 1), Value::Imm(31));
                    self.write_reg(gpr(RDX, 8), 8, &[sign, sign]);
                    return Ok(None);
                }
                let source = self.read_reg(gpr(RAX, from), from)[0];
                let wide = self.sign_extend(source, from, to.max(4));
                if matches!(mnemonic, "cbw" | "cwde" | "cdqe") {
                    self.write_reg(gpr(RAX, to), to, &wide);
                } else {
                    let size = if mnemonic == "cwd" { 2 } else { from };
                    let sign =
                        self.bin(BinOp::Sra, *wide.last().unwrap_or(&source), Value::Imm(31));
                    self.write_reg(gpr(RDX, size), size, &[sign, sign]);
                }
            }
            "lea" => {
                self.expect_operands(ops, &[2])?;
                let Operand::Mem(mem) = &ops[1] else {
                    return Err(self.error_at(1, "`lea` needs a memory operand"));
                };
                let size = self.size(instr)?;
                let words = self.effective_address(mem, size)?;
                self.write(&ops[0], size, &words)?;
            }
            "add" | "sub" | "and" | "or" | "xor" | "cmp" | "test" | "adc" | "sbb" => {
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
            }
            "crc32" => {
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
                        return Err(
                            self.error("operand size is ambiguous; add a size suffix or `PTR`")
                        );
                    }
                };
                let crc = self.read(&ops[0], 4)?[0];
                let mut data = self.read(&ops[1], size)?;
                data.resize(2, Value::Imm(0));
                let out = self.simd_call(SimdOp::Crc, size * 8, 1, [vec![crc], data].concat());
                let words = [out[0], Value::Imm(0)];
                self.write(&ops[0], width, &words[..width as usize / 4])?;
            }
            "popcnt" => {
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
            }
            "bsr" | "bsf" | "rep bsf" | "tzcnt" => {
                self.expect_operands(ops, &[2])?;
                let size = self.size(instr)?;
                let src = self.read(&ops[1], size)?;
                let high = mnemonic == "bsr";
                let lo = self.scan(high, src[0]);
                let mut result = lo;
                if let Some(&hi_word) = src.get(1) {
                    let hi = self.scan(high, hi_word);
                    let hi = self.bin(BinOp::Add, hi, Value::Imm(32));
                    let pick_high = if high { hi_word } else { src[0] };
                    result = if high {
                        self.select(pick_high, hi, lo)
                    } else {
                        self.select(pick_high, lo, hi)
                    };
                }
                let any = src[1..]
                    .iter()
                    .fold(src[0], |acc, &w| self.bin(BinOp::Or, acc, w));
                let empty = if high || mnemonic == "bsf" {
                    self.read(&ops[0], size)?
                } else {
                    vec![Value::Imm(size as u32 * 8), Value::Imm(0)]
                };
                let words: Vec<Value> = [result, Value::Imm(0)][..src.len()]
                    .iter()
                    .zip(&empty)
                    .map(|(&w, &e)| self.select(any, w, e))
                    .collect();
                self.write(&ops[0], size, &words)?;
            }
            "bswap" => {
                self.expect_operands(ops, &[1])?;
                let size = self.size(instr)?;
                let src = self.read(&ops[0], size)?;
                let mut words: Vec<Value> = src.iter().rev().map(|&w| self.swap_bytes(w)).collect();
                if size == 4 {
                    words.push(Value::Imm(0));
                }
                self.write(&ops[0], 8, &words)?;
            }
            "not" | "neg" | "inc" | "dec" => {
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
            }
            _ if flags::condition(mnemonic).is_some() => {
                let name = flags::condition(mnemonic).unwrap_or_default();
                let flags = self.flags()?;
                let test = self.test(name, &flags)?;
                return self.conditional(mnemonic, test, instr);
            }
            "xchg" => {
                self.expect_operands(ops, &[2])?;
                let size = self.size(instr)?;
                let a = self.read(&ops[0], size)?;
                let a = self.stash(a);
                let b = self.read(&ops[1], size)?;
                let b = self.stash(b);
                self.write(&ops[0], size, &b)?;
                self.write(&ops[1], size, &a)?;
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
                self.push_words(&split(self.pc as u64 + 4));
                return Ok(Some(match target {
                    Ok(addr) => Terminator::Jump(addr),
                    Err(base) => Terminator::JumpIndirect {
                        base,
                        offset: 0,
                        link: None,
                    },
                }));
            }
            "jmp" => {
                self.expect_operands(ops, &[1])?;
                return Ok(Some(match self.target(&ops[0])? {
                    Ok(addr) => Terminator::Jump(addr),
                    Err(base) => Terminator::JumpIndirect {
                        base,
                        offset: 0,
                        link: None,
                    },
                }));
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
                return Ok(Some(Terminator::JumpIndirect {
                    base,
                    offset: 0,
                    link: None,
                }));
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
            _ => return Err(self.error(format!("unknown instruction `{mnemonic}`"))),
        }
        Ok(None)
    }
}
