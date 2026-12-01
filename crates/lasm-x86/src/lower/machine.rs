use lasm_ir::{Addr, BinOp, Cond, Diagnostic, Op, Reg, Terminator, Value, WideOp};

use super::{
    DIRECTION, FS_BASE, GS_BASE, Instr, Lowerer, RAX, RBP, RBX, RCX, RDI, RDX, RSI, RSP, gpr, reg,
    split,
};
use crate::flags::Test;
use crate::parser::Operand;

pub(crate) const MACHINE_OPS: &[&str] = &[
    "cmpxchg",
    "cmpxchg8b",
    "cmpxchg16b",
    "xadd",
    "rcl",
    "rcr",
    "lahf",
    "sahf",
    "pushf",
    "pushfq",
    "popf",
    "popfq",
    "stc",
    "clc",
    "cmc",
    "enter",
    "loop",
    "loope",
    "loopz",
    "loopne",
    "loopnz",
    "jrcxz",
    "jecxz",
    "movbe",
    "movnti",
    "movdiri",
    "xlat",
    "xlatb",
    "int3",
    "int",
    "pause",
    "mfence",
    "lfence",
    "sfence",
    "serialize",
    "clflush",
    "clflushopt",
    "clwb",
    "cldemote",
    "prefetcht0",
    "prefetcht1",
    "prefetcht2",
    "prefetchnta",
    "prefetchw",
    "prefetchwt1",
    "prefetchrst2",
    "movrs",
    "cpuid",
    "xgetbv",
    "rdtsc",
    "rdtscp",
    "rdpid",
    "rdrand",
    "rdseed",
    "rdfsbase",
    "rdgsbase",
    "wrfsbase",
    "wrgsbase",
];

const CARRY: u32 = 1;
const ZERO: u32 = 1 << 1;
const OVERFLOW: u32 = 1 << 3;
const ALL: u32 = 0b11111;

// CF ZF SF OF PF AF
const POSITIONS: [u32; 6] = [0, 6, 7, 11, 2, 4];

// Leaves that also depend on ecx; `CPUID` marks the values they give when it is 1.
const COUNTED: [u32; 3] = [7, 0x1D, 0x1E];
const SECOND: u32 = 1 << 30;

// Leaf, then eax, ebx, ecx and edx. Only what lasm runs is listed.
const CPUID: [(u32, [u32; 4]); 12] = [
    (0, [0x1E, 0x756E_6547, 0x6C65_746E, 0x4965_6E69]),
    (1, [0x0005_0650, 0x0001_0800, 0x7ED8_3203, 0x0788_8111]),
    (7, [1, 0xFDAF_0129, 0x0A40_5F43, 0x0080_410C]),
    (SECOND | 7, [0x8000_0030, 0, 0, 0]),
    (0x1D, [1, 0, 0, 0]),
    (SECOND | 0x1D, [0x0400_2000, 0x0008_0040, 16, 0]),
    (0x1E, [0, 0x4010, 0, 0]),
    (SECOND | 0x1E, [0x1FF, 0, 0, 0]),
    (0x8000_0000, [0x8000_0004, 0, 0, 0]),
    (0x8000_0001, [0, 0, 0x0000_0121, 0x2800_0800]),
    // "lasm x86-64 on Luau"
    (
        0x8000_0002,
        [0x6D73_616C, 0x3638_7820, 0x2034_362D, 0x4C20_6E6F],
    ),
    (0x8000_0003, [0x0075_6175, 0, 0, 0]),
];

impl Lowerer<'_> {
    pub(crate) fn machine(&mut self, instr: &Instr) -> Result<Option<Terminator>, Diagnostic> {
        let ops = instr.operands;
        match instr.mnemonic {
            "cmpxchg" => self.compare_exchange(instr)?,
            "cmpxchg8b" => self.compare_exchange_pair(ops, 4)?,
            "cmpxchg16b" => self.compare_exchange_pair(ops, 8)?,
            "xadd" => {
                self.expect_operands(ops, &[2])?;
                let size = self.size(instr)?;
                let a = self.read(&ops[0], size)?;
                let a = self.stash(a);
                let b = self.read(&ops[1], size)?;
                let sum = self.add(&a, &b);
                if self.snapshot {
                    let r = self.narrow(sum.clone(), size);
                    self.record(&a, &b, &r);
                }
                if matches!(ops[0], Operand::Mem(_)) {
                    self.write(&ops[0], size, &sum)?;
                    self.write(&ops[1], size, &a)?;
                } else {
                    self.write(&ops[1], size, &a)?;
                    self.write(&ops[0], size, &sum)?;
                }
            }
            "rcl" | "rcr" => self.rotate_carry(instr)?,
            "stc" => self.save_word(Value::Imm(CARRY), ALL & !CARRY),
            "clc" => self.save_word(Value::Imm(0), ALL & !CARRY),
            "cmc" => {
                let carry = self.flag("b")?;
                let flipped = self.bin(BinOp::Xor, carry, Value::Imm(1));
                self.save_word(flipped, ALL & !CARRY);
            }
            "lahf" => {
                let word = self.eflags()?;
                let low = self.bin(BinOp::And, word, Value::Imm(0xFF));
                self.write(&high_byte(), 1, &[low])?;
            }
            "sahf" => {
                if self.save {
                    let ah = self.read(&high_byte(), 1)?[0];
                    let word = self.kept_flags(ah);
                    let word = self.bin(BinOp::And, word, Value::Imm(!OVERFLOW));
                    let kept = self.bin(BinOp::And, self.saved_flags(), Value::Imm(OVERFLOW));
                    let word = self.bin(BinOp::Or, word, kept);
                    self.save_word(word, 0);
                }
            }
            "pushf" | "pushfq" => {
                let word = self.eflags()?;
                self.push_words(&[word, Value::Imm(0)]);
            }
            "popf" | "popfq" => {
                let word = self.pop_words()[0];
                let direction = self.bin(BinOp::Srl, word, Value::Imm(10));
                self.push(Op::Bin {
                    op: BinOp::And,
                    dst: Reg(DIRECTION),
                    a: direction,
                    b: Value::Imm(1),
                });
                if self.save {
                    let word = self.kept_flags(word);
                    self.save_word(word, 0);
                }
            }
            "enter" => self.enter(ops)?,
            "loop" | "loope" | "loopz" | "loopne" | "loopnz" | "jrcxz" | "jecxz" => {
                return self.count_jump(instr).map(Some);
            }
            "movbe" => {
                self.expect_operands(ops, &[2])?;
                let size = self.size(instr)?;
                let src = self.read(&ops[1], size)?;
                let words: Vec<Value> = (src.iter().rev())
                    .map(|&w| {
                        let swapped = self.bin(BinOp::Bswap, w, Value::Imm(0));
                        if size == 2 {
                            self.bin(BinOp::Srl, swapped, Value::Imm(16))
                        } else {
                            swapped
                        }
                    })
                    .collect();
                self.write(&ops[0], size, &words)?;
            }
            "movnti" | "movdiri" => {
                self.expect_operands(ops, &[2])?;
                let size = self.size(instr)?;
                let words = self.read(&ops[1], size)?;
                self.write(&ops[0], size, &words)?;
            }
            "xlat" | "xlatb" => {
                let al = self.read_reg(gpr(RAX, 1), 1)[0];
                if self.check_addresses {
                    self.check_sum(Some(RBX), Some([al, Value::Imm(0)]), 0, 0, None);
                }
                let base = self.temp();
                self.push(Op::Bin {
                    op: BinOp::Add,
                    dst: base,
                    a: reg(RBX),
                    b: al,
                });
                let byte = self.temp();
                self.push(Op::Load {
                    dst: byte,
                    base,
                    offset: 0,
                    size: 1,
                    signed: false,
                });
                self.write_reg(gpr(RAX, 1), 1, &[Value::Reg(byte)]);
            }
            "int3" => self.push(Op::Trap("breakpoint `int3`".into())),
            "int" => self.interrupt(ops)?,
            "clflush" | "clflushopt" | "clwb" | "cldemote" | "prefetcht0" | "prefetcht1"
            | "prefetcht2" | "prefetchnta" | "prefetchw" | "prefetchwt1" | "prefetchrst2" => {
                self.expect_operands(ops, &[1])?;
                if !matches!(ops[0], Operand::Mem(_)) {
                    return Err(
                        self.error_at(0, format!("`{}` needs a memory operand", instr.mnemonic))
                    );
                }
            }
            "movrs" => {
                if !matches!(ops, [Operand::Reg(_), Operand::Mem(_)]) {
                    return Err(self.error("`movrs` loads a register from memory"));
                }
                return self.instr(&Instr {
                    mnemonic: "mov",
                    ..*instr
                });
            }
            "cpuid" => self.cpuid(),
            "xgetbv" => {
                self.write_reg(gpr(RAX, 8), 8, &split(0xE7));
                self.write_reg(gpr(RDX, 8), 8, &split(0));
            }
            "rdtsc" | "rdtscp" => {
                let us = [self.temp(), self.temp()];
                self.push(Op::Clock { dst: us.to_vec() });
                let ns = self.mul_low(&us.map(Value::Reg), &split(1000));
                self.write_reg(gpr(RAX, 4), 4, &ns[..1]);
                self.write_reg(gpr(RDX, 4), 4, &ns[1..]);
                if instr.mnemonic == "rdtscp" {
                    self.write_reg(gpr(RCX, 8), 8, &split(0));
                }
            }
            "rdpid" => {
                self.expect_operands(ops, &[1])?;
                self.write(&ops[0], 8, &split(0))?;
            }
            "rdrand" | "rdseed" => {
                self.expect_operands(ops, &[1])?;
                let size = self.size(instr)?;
                let bits = [self.temp(), self.temp()];
                self.push(Op::Random { dst: bits.to_vec() });
                self.write(&ops[0], size, &bits.map(Value::Reg))?;
                self.save_word(Value::Imm(CARRY), 0);
            }
            "rdfsbase" | "rdgsbase" | "wrfsbase" | "wrgsbase" => {
                self.expect_operands(ops, &[1])?;
                let size = self.size(instr)?;
                let (slot, hidden) = if instr.mnemonic.ends_with("fsbase") {
                    (FS_BASE, self.tls_base)
                } else {
                    (GS_BASE, 0)
                };
                let moves = self.program.moves_fs || slot == GS_BASE;
                if instr.mnemonic.starts_with("rd") && !moves {
                    self.write(&ops[0], size, &[Value::Imm(hidden), Value::Imm(0)])?;
                } else if instr.mnemonic.starts_with("rd") {
                    let low = self.bin(BinOp::Xor, reg(slot), Value::Imm(hidden));
                    self.write(&ops[0], size, &[low, reg(slot + 1)])?;
                } else {
                    let words = self.read(&ops[0], size)?;
                    let low = self.bin(BinOp::Xor, words[0], Value::Imm(hidden));
                    self.mov(slot, low);
                    self.mov(slot + 1, words.get(1).copied().unwrap_or(Value::Imm(0)));
                }
            }
            _ => self.expect_operands(ops, &[0])?,
        }
        Ok(None)
    }

    fn flag(&mut self, name: &str) -> Result<Value, Diagnostic> {
        let flags = self.flags()?;
        let test = self.test(name, &flags)?;
        Ok(self.set(test))
    }

    fn saved_flags(&self) -> Value {
        reg(super::SAVED_FLAGS)
    }

    fn eflags(&mut self) -> Result<Value, Diagnostic> {
        let saved = self.flags()?.r[0];
        // Bit 1 always reads as 1, and so does IF, bit 9.
        let mut word = Value::Imm(0x202);
        for (from, to) in POSITIONS.into_iter().enumerate() {
            let bit = self.bin(BinOp::Srl, saved, Value::Imm(from as u32));
            let bit = self.bin(BinOp::And, bit, Value::Imm(1));
            let bit = self.bin(BinOp::Sll, bit, Value::Imm(to));
            word = self.bin(BinOp::Or, word, bit);
        }
        if self.program.direction {
            let bit = self.bin(BinOp::Sll, reg(DIRECTION), Value::Imm(10));
            word = self.bin(BinOp::Or, word, bit);
        }
        Ok(word)
    }

    fn kept_flags(&mut self, word: Value) -> Value {
        let mut saved = Value::Imm(0);
        for (to, from) in POSITIONS.into_iter().enumerate() {
            let bit = self.bin(BinOp::Srl, word, Value::Imm(from));
            let bit = self.bin(BinOp::And, bit, Value::Imm(1));
            let bit = self.bin(BinOp::Sll, bit, Value::Imm(to as u32));
            saved = self.bin(BinOp::Or, saved, bit);
        }
        saved
    }

    fn compare_exchange(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        // The destination is written either way, as the processor does, so read-only memory traps.
        let ops = instr.operands;
        self.expect_operands(ops, &[2])?;
        let size = self.size(instr)?;
        let old = self.read(&ops[0], size)?;
        let old = self.stash(old);
        let new = self.read(&ops[1], size)?;
        let acc = self.read_reg(gpr(RAX, size), size);
        let diff = self.sub(&acc, &old);
        let diff = self.narrow(diff, size);
        self.record(&acc, &old, &diff);
        let same = self.zero(&diff);
        let same = self.set(same);
        let next: Vec<Value> = (new.iter().zip(&old))
            .map(|(&new, &old)| self.select(same, new, old))
            .collect();
        let high = self.select(same, reg(RAX + 1), Value::Imm(0));
        self.write_reg(gpr(RAX, size), size, &old);
        if size == 4 {
            self.push(Op::Mov {
                dst: Reg(RAX + 1),
                src: high,
            });
        }
        // A failed 32-bit exchange leaves the upper half of a register alone.
        let kept = match &ops[0] {
            Operand::Reg(r) if size == 4 => {
                let high = self.select(same, Value::Imm(0), reg(r.slot + 1));
                Some((Reg(r.slot + 1), high))
            }
            _ => None,
        };
        self.write(&ops[0], size, &next)?;
        if let Some((dst, src)) = kept {
            self.push(Op::Mov { dst, src });
        }
        Ok(())
    }

    fn compare_exchange_pair(&mut self, ops: &[Operand], half: u8) -> Result<(), Diagnostic> {
        self.expect_operands(ops, &[1])?;
        if !matches!(ops[0], Operand::Mem(_)) {
            return Err(self.error_at(0, "a pair is exchanged only with memory"));
        }
        let old = self.read(&ops[0], 2 * half)?;
        let pair = |this: &mut Self, lo: u16, hi: u16| {
            let mut words = this.read_reg(gpr(lo, half), half);
            words.extend(this.read_reg(gpr(hi, half), half));
            words
        };
        let expected = pair(self, RAX, RDX);
        let new = pair(self, RBX, RCX);
        let mut differ = Value::Imm(0);
        for (&a, &b) in old.iter().zip(&expected) {
            let x = self.bin(BinOp::Xor, a, b);
            differ = self.bin(BinOp::Or, differ, x);
        }
        let next: Vec<Value> = (old.iter().zip(&new))
            .map(|(&old, &new)| self.select(differ, old, new))
            .collect();
        self.write(&ops[0], 2 * half, &next)?;
        let words = half as usize / 4;
        for (slot, loaded) in [(RAX, &old[..words]), (RDX, &old[words..])] {
            for i in 0..2 {
                let loaded = loaded.get(i).copied().unwrap_or(Value::Imm(0));
                let word = self.select(differ, loaded, reg(slot + i as u16));
                self.push(Op::Mov {
                    dst: Reg(slot + i as u16),
                    src: word,
                });
            }
        }
        if self.save {
            let same = self.set(Test {
                cond: Cond::Eq,
                a: differ,
                b: Value::Imm(0),
            });
            let zero = self.bin(BinOp::Sll, same, Value::Imm(1));
            self.save_word(zero, ALL & !ZERO);
        }
        Ok(())
    }

    fn rotate_carry(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        // The operand and CF rotate together as one number of 8 * size + 1 bits.
        let ops = instr.operands;
        self.expect_operands(ops, &[1, 2])?;
        let size = self.size(instr)?;
        let bits = 8 * size as u32;
        let left = instr.mnemonic == "rcl";
        let mask = if size == 8 { 63 } else { 31 };
        let count = match ops.get(1) {
            None => Value::Imm(1),
            Some(Operand::Imm(expr)) => Value::Imm((self.value(expr)? as u32 & mask) % (bits + 1)),
            Some(Operand::Reg(r)) if r.slot == RCX && r.size == 1 && !r.high8 => {
                let cl = self.read_reg(*r, 1)[0];
                let cl = self.bin(BinOp::And, cl, Value::Imm(mask));
                if size < 4 {
                    self.bin(BinOp::Remu, cl, Value::Imm(bits + 1))
                } else {
                    cl
                }
            }
            Some(_) => return Err(self.error_at(1, "a shift count must be an immediate or `%cl`")),
        };
        if count == Value::Imm(0) {
            if self.save {
                self.save_word(self.saved_flags(), 0);
            }
            return Ok(());
        }
        let a = self.read(&ops[0], size)?;
        let a = self.stash(a);
        let carry = self.flag("b")?;
        let mut carried = vec![carry];
        carried.resize(a.len(), Value::Imm(0));
        let rest = self.bin(BinOp::Sub, Value::Imm(bits), count);
        let less = self.bin(BinOp::Sub, count, Value::Imm(1));
        let (into, back) = if left {
            (WideOp::Shl, WideOp::Shr)
        } else {
            (WideOp::Shr, WideOp::Shl)
        };
        let width = bits.max(32);
        let moved = self.wide_words(into, &a, count, width);
        let around = self.wide_words(back, &a, rest, width);
        let around = self.wide_words(back, &around, Value::Imm(1), width);
        let place = if left { less } else { rest };
        let middle = self.wide_words(WideOp::Shl, &carried, place, width);
        let result = self.logic(BinOp::Or, &moved, &around);
        let result = self.logic(BinOp::Or, &result, &middle);
        let result: Vec<Value> = (result.iter().zip(&a))
            .map(|(&new, &old)| self.select(count, new, old))
            .collect();
        let result = self.narrow(result, size);
        if self.save {
            let last = if left { rest } else { less };
            let out = self.wide_words(WideOp::Shr, &a, last, width);
            let out = self.bin(BinOp::And, out[0], Value::Imm(1));
            let top = Self::top_word(&result);
            let sign = (bits - 1) % 32;
            let msb = self.bin(BinOp::Srl, top, Value::Imm(sign));
            let other = if left {
                out
            } else {
                self.bin(BinOp::Srl, top, Value::Imm(sign - 1))
            };
            let over = self.bin(BinOp::Xor, msb, other);
            let over = self.bin(BinOp::And, over, Value::Imm(1));
            let over = self.bin(BinOp::Sll, over, Value::Imm(3));
            let changed = self.bin(BinOp::Or, out, over);
            let kept = self.bin(
                BinOp::And,
                self.saved_flags(),
                Value::Imm(!(CARRY | OVERFLOW)),
            );
            let word = self.bin(BinOp::Or, kept, changed);
            let word = self.select(count, word, self.saved_flags());
            self.save_word(word, 0);
        }
        self.write(&ops[0], size, &result)
    }

    fn enter(&mut self, ops: &[Operand]) -> Result<(), Diagnostic> {
        self.expect_operands(ops, &[2])?;
        let size = self.imm(Some(&ops[0]), 0)? & 0xFFFF;
        let level = self.imm(Some(&ops[1]), 1)? & 31;
        self.push_words(&[reg(RBP), reg(RBP + 1)]);
        let frame = [reg(RSP), reg(RSP + 1)].map(|w| self.stash(vec![w])[0]);
        for i in 1..level {
            let outer: Vec<Value> = (0..2)
                .map(|word| {
                    let dst = self.temp();
                    self.push(Op::Load {
                        dst,
                        base: Reg(RBP),
                        offset: 4 * word - 8 * i as i32,
                        size: 4,
                        signed: false,
                    });
                    Value::Reg(dst)
                })
                .collect();
            self.push_words(&outer);
        }
        if level > 0 {
            self.push_words(&frame);
        }
        self.write_reg(gpr(RBP, 8), 8, &frame);
        self.adjust_rsp(-(size as i64));
        Ok(())
    }

    fn count_jump(&mut self, instr: &Instr) -> Result<Terminator, Diagnostic> {
        let ops = instr.operands;
        self.expect_operands(ops, &[1])?;
        let Operand::Target(expr) = &ops[0] else {
            return Err(self.error_at(0, format!("`{}` needs a label", instr.mnemonic)));
        };
        let target = self.value(expr)? as Addr;
        let zero = match instr.mnemonic {
            "loope" | "loopz" => Some(self.flag("e")?),
            "loopne" | "loopnz" => Some(self.flag("ne")?),
            _ => None,
        };
        let cond = if instr.mnemonic.starts_with('j') {
            Cond::Eq
        } else {
            let less = self.sub(&[reg(RCX), reg(RCX + 1)], &split(1));
            self.write_reg(gpr(RCX, 8), 8, &less);
            Cond::Ne
        };
        let mut count = reg(RCX);
        if instr.mnemonic != "jecxz" {
            count = self.bin(BinOp::Or, count, reg(RCX + 1));
        }
        if let Some(zero) = zero {
            count = self.select(zero, count, Value::Imm(0));
        }
        Ok(Terminator::Branch {
            cond,
            a: count,
            b: Value::Imm(0),
            target,
            fallthrough: self.next,
        })
    }

    pub(super) fn thread_call(&mut self) {
        // Only the generated code has the segment bases; the runtime answers 0 to the number put in.
        const ARCH_PRCTL: u32 = 158;
        const DONE: u32 = 0xFFE;
        const EINVAL: u32 = 22;
        const SET_GS: u32 = 0x1001;
        const REQUEST: u32 = 0x1023;
        const TILE_DATA: u32 = 18;
        let words = |slot: u16| [reg(slot), reg(slot + 1)];
        let args = [words(RAX), words(RDI), words(RSI)].concat();
        let [number, nhigh, code, chigh, addr, high] = self.stash(args)[..] else {
            unreachable!("six words")
        };
        let off = self.bin(BinOp::Xor, number, Value::Imm(ARCH_PRCTL));
        let off = self.bin(BinOp::Or, off, nhigh);
        let mut result = Value::Imm(EINVAL.wrapping_neg());
        // SET_GS, SET_FS, GET_FS and GET_GS.
        for (n, (slot, hidden, set)) in [
            (GS_BASE, 0, true),
            (FS_BASE, self.tls_base, true),
            (FS_BASE, self.tls_base, false),
            (GS_BASE, 0, false),
        ]
        .into_iter()
        .enumerate()
        {
            let other = self.bin(BinOp::Xor, code, Value::Imm(SET_GS + n as u32));
            let other = self.bin(BinOp::Or, other, chigh);
            let other = self.bin(BinOp::Or, other, off);
            result = self.select(other, result, Value::Imm(0));
            if set {
                let low = self.bin(BinOp::Xor, addr, Value::Imm(hidden));
                for (slot, word) in [(slot, low), (slot + 1, high)] {
                    let word = self.select(other, reg(slot), word);
                    self.mov(slot, word);
                }
            } else {
                let when = self.set(Test {
                    cond: Cond::Eq,
                    a: other,
                    b: Value::Imm(0),
                });
                let low = self.bin(BinOp::Xor, reg(slot), Value::Imm(hidden));
                for (offset, src) in [(0, low), (4, reg(slot + 1))] {
                    self.push(Op::StoreIf {
                        when,
                        src,
                        base: Reg(RSI),
                        offset,
                        size: 4,
                    });
                }
            }
        }
        // ARCH_REQ_XCOMP_PERM for tile data, which Linux wants before the first tile.
        let ask = self.bin(BinOp::Xor, code, Value::Imm(REQUEST));
        let which = self.bin(BinOp::Xor, addr, Value::Imm(TILE_DATA));
        let other = [ask, which, chigh, high]
            .into_iter()
            .reduce(|a, b| self.bin(BinOp::Or, a, b))
            .expect("four words");
        result = self.select(other, result, Value::Imm(0));
        let number = self.select(off, number, Value::Imm(DONE));
        self.mov(RAX, number);
        self.system_call();
        let high = self.select(result, Value::Imm(u32::MAX), Value::Imm(0));
        for (slot, word) in [(RAX, result), (RAX + 1, high)] {
            let word = self.select(off, reg(slot), word);
            self.mov(slot, word);
        }
    }

    fn interrupt(&mut self, ops: &[Operand]) -> Result<(), Diagnostic> {
        // `int 0x80` takes i386 numbers and 32-bit arguments; numbers lasm doesn't have fail as unknown.
        self.expect_operands(ops, &[1])?;
        if self.imm(ops.first(), 0)? != 0x80 {
            return Err(self.error_at(0, "only `int 0x80` is supported"));
        }
        const R8: u16 = 16;
        const R9: u16 = 18;
        const R10: u16 = 20;
        const UNKNOWN: u32 = 0xFFF;
        const I386: [(u32, u32); 8] = [
            (1, 60),
            (4, 1),
            (45, 12),
            (91, 11),
            (125, 10),
            (163, 25),
            (192, 9),
            (252, 231),
        ];
        let args = [
            (RDI, RBX),
            (RSI, RCX),
            (RDX, RDX),
            (R10, RSI),
            (R8, RDI),
            (R9, RBP),
        ];
        let before: Vec<(u16, Value)> = (args.iter())
            .flat_map(|&(to, _)| [to, to + 1])
            .map(|slot| (slot, self.stash(vec![reg(slot)])[0]))
            .collect();
        let values = args.map(|(_, from)| self.stash(vec![reg(from)])[0]);
        let own = self.set(Test {
            cond: Cond::Ltu,
            a: reg(RAX),
            b: Value::Imm(0x1000),
        });
        let mut number = self.select(own, Value::Imm(UNKNOWN), reg(RAX));
        for (i386, x86_64) in I386 {
            let other = self.bin(BinOp::Xor, reg(RAX), Value::Imm(i386));
            number = self.select(other, number, Value::Imm(x86_64));
        }
        self.write_reg(gpr(RAX, 4), 4, &[number]);
        for ((to, _), value) in args.into_iter().zip(values) {
            self.write_reg(gpr(to, 4), 4, &[value]);
        }
        self.system_call();
        for (slot, word) in before {
            self.push(Op::Mov {
                dst: Reg(slot),
                src: word,
            });
        }
        Ok(())
    }

    fn cpuid(&mut self) {
        let [leaf, sub] = self.stash(vec![reg(RAX), reg(RCX)])[..] else {
            unreachable!("two words")
        };
        let mut words = [Value::Imm(0); 4];
        for (n, values) in CPUID {
            let mut other = self.bin(BinOp::Xor, leaf, Value::Imm(n & !SECOND));
            if COUNTED.contains(&(n & !SECOND)) {
                let wrong = self.bin(BinOp::Xor, sub, Value::Imm((n & SECOND != 0) as u32));
                other = self.bin(BinOp::Or, other, wrong);
            }
            for (word, value) in words.iter_mut().zip(values) {
                if *word != Value::Imm(value) {
                    *word = self.select(other, *word, Value::Imm(value));
                }
            }
        }
        for (slot, word) in [RAX, RBX, RCX, RDX].into_iter().zip(words) {
            self.write_reg(gpr(slot, 4), 4, &[word]);
        }
    }
}

fn high_byte() -> Operand {
    Operand::Reg(crate::parser::RegRef {
        slot: RAX,
        size: 1,
        high8: true,
    })
}
