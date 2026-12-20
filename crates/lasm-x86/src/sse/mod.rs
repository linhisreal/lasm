mod compare;
mod convert;
mod masked;
pub(crate) mod names;
mod shuffle;

use lasm_ir::{BinOp, Diagnostic, FloatOp, Op, Reg, Value};

use crate::lower::{CONTROL, Instr, Lowerer, MXCSR, is_vector, vector_slot};
use crate::parser::{Operand, RegRef};
use names::{Fused, MOVES, PACKED_CONVERSIONS, arithmetic, base, compare, fused};

pub(crate) fn handles(mnemonic: &str) -> bool {
    base(mnemonic).is_some()
}

pub(crate) fn width(ops: &[Operand]) -> u8 {
    (ops.iter())
        .map(|o| match o {
            Operand::Reg(r) if r.size >= 16 => r.size,
            _ => 16,
        })
        .max()
        .unwrap_or(16)
}

type Operands<'o> = (RegRef, &'o Operand, &'o Operand, Option<&'o Operand>);

impl Lowerer<'_> {
    pub(crate) fn vector_dst(&self, dst: &Operand, mnemonic: &str) -> Result<RegRef, Diagnostic> {
        match dst {
            Operand::Reg(r) if r.size >= 16 => Ok(self.redirected(*r)),
            _ => Err(self.error_at(
                0,
                format!("`{mnemonic}` needs a vector register as its destination"),
            )),
        }
    }

    pub(crate) fn imm(&self, op: Option<&Operand>, index: usize) -> Result<usize, Diagnostic> {
        match op {
            Some(Operand::Imm(expr)) => Ok(self.value(expr)? as usize),
            _ => Err(self.error_at(index, "expected an immediate")),
        }
    }

    pub(crate) fn mode(&mut self) -> Vec<Value> {
        self.rounding().into_iter().collect()
    }

    fn put(&mut self, dst: RegRef, from: u8, words: &[Value]) {
        let targets: Vec<u16> = (0..words.len() as u8)
            .map(|i| vector_slot(dst, from + i))
            .collect();
        let words: Vec<Value> = words
            .iter()
            .zip(&targets)
            .map(|(&w, &target)| match w {
                // Words still to be read from a slot being written are copied first.
                Value::Reg(r) if r.0 != target && targets.contains(&r.0) => {
                    let t = self.temp();
                    self.push(Op::Mov { dst: t, src: w });
                    Value::Reg(t)
                }
                _ => w,
            })
            .collect();
        for (&word, &target) in words.iter().zip(&targets) {
            if word != Value::Reg(Reg(target)) {
                self.push(Op::Mov {
                    dst: Reg(target),
                    src: word,
                });
            }
        }
    }

    pub(crate) fn finish(&mut self, dst: RegRef, words: &[Value], vex: bool) {
        // A VEX write clears the rest of the register.
        self.put(dst, 0, words);
        self.finish_upper(dst, 4 * words.len() as u8, vex);
    }

    fn finish_upper(&mut self, dst: RegRef, size: u8, vex: bool) {
        if vex && size <= 16 {
            self.put(dst, 4, &[Value::Imm(0); 4]);
        }
        if vex && size <= 32 && self.program.wide {
            self.put(dst, 8, &[Value::Imm(0); 8]);
        }
    }

    pub(crate) fn float(
        &mut self,
        op: FloatOp,
        bits: u8,
        results: usize,
        args: Vec<Value>,
    ) -> Vec<Value> {
        let dst: Vec<Reg> = (0..results).map(|_| self.temp()).collect();
        self.push_float(op, bits, dst.clone(), args);
        dst.into_iter().map(Value::Reg).collect()
    }

    fn control(&mut self, bits: u32) -> Vec<Value> {
        match self.mode().first() {
            Some(&word) if bits != 0 => vec![self.bin(BinOp::Or, word, Value::Imm(bits))],
            other => other.copied().into_iter().collect(),
        }
    }

    fn push_float(&mut self, op: FloatOp, bits: u8, mut dst: Vec<Reg>, mut args: Vec<Value>) {
        if !self.program.mxcsr {
            self.push(Op::Float {
                op,
                bits,
                dst,
                args,
            });
            return;
        }
        if args.len() == op.operands(bits) {
            args.extend(self.rounding());
        }
        let raised = self.temp();
        dst.push(raised);
        self.push(Op::Float {
            op,
            bits,
            dst,
            args,
        });
        if self.evex.decor.sae {
            return;
        }
        self.push(Op::Bin {
            op: BinOp::Or,
            dst: Reg(MXCSR),
            a: Value::Reg(Reg(MXCSR)),
            b: Value::Reg(raised),
        });
    }

    fn lanes(&mut self, op: FloatOp, bits: u8, dst: RegRef, sources: &[&[Value]], extra: &[Value]) {
        // Lane `i` reads only lane `i` of its sources, so no later lane sees a written word.
        let w = bits as usize / 32;
        for lane in 0..sources[0].len() / w {
            let words = lane * w..(lane + 1) * w;
            let mut args: Vec<Value> = sources
                .iter()
                .flat_map(|s| s[words.clone()].to_vec())
                .collect();
            args.extend_from_slice(extra);
            let dst = (0..w)
                .map(|i| Reg(vector_slot(dst, (lane * w + i) as u8)))
                .collect();
            self.push_float(op, bits, dst, args);
        }
    }

    fn binary<'o>(
        &self,
        instr: &Instr<'o>,
        vex: bool,
        imm: bool,
    ) -> Result<Operands<'o>, Diagnostic> {
        let ops = instr.operands;
        let n = 2 + vex as usize + imm as usize;
        self.expect_operands(ops, &[n])?;
        let dst = self.vector_dst(&ops[0], instr.mnemonic)?;
        let (a, b) = if vex {
            (&ops[1], &ops[2])
        } else {
            (&ops[0], &ops[1])
        };
        Ok((dst, a, b, imm.then(|| &ops[n - 1])))
    }

    fn unary<'o>(
        &self,
        instr: &Instr<'o>,
        imm: bool,
    ) -> Result<(&'o Operand, &'o Operand, Option<&'o Operand>), Diagnostic> {
        let ops = instr.operands;
        self.expect_operands(ops, &[2 + imm as usize])?;
        Ok((&ops[0], &ops[1], imm.then(|| &ops[2])))
    }

    fn scalar(&mut self, dst: RegRef, low: &[Value], a: &[Value], vex: bool) {
        let mut words = low.to_vec();
        if vex {
            words.extend_from_slice(&a[low.len()..4]);
        }
        self.finish(dst, &words, vex);
    }

    fn rounding_imm(&mut self, imm: Option<&Operand>, index: usize) -> Result<Value, Diagnostic> {
        let imm = self.imm(imm, index)? as u32;
        let quiet = if imm & 8 != 0 { 32 } else { 0 };
        if !self.program.mxcsr {
            return Ok(Value::Imm(if imm & 4 == 0 { imm & 3 } else { 0 }));
        }
        let word = Value::Reg(Reg(CONTROL));
        let word = if imm & 4 == 0 {
            let kept = self.bin(BinOp::And, word, Value::Imm(!3));
            self.bin(BinOp::Or, kept, Value::Imm(imm & 3))
        } else {
            word
        };
        Ok(if quiet == 0 {
            word
        } else {
            self.bin(BinOp::Or, word, Value::Imm(quiet))
        })
    }

    fn store_vector(
        &mut self,
        dst: &Operand,
        words: &[Value],
        vex: bool,
    ) -> Result<(), Diagnostic> {
        match dst {
            Operand::Reg(r) if r.size >= 16 => {
                self.finish(self.redirected(*r), words, vex);
                Ok(())
            }
            _ => self.write(dst, 4 * words.len() as u8, words),
        }
    }

    pub(crate) fn set_mxcsr(&mut self, value: Value) {
        self.push(Op::Bin {
            op: BinOp::Xor,
            dst: Reg(MXCSR),
            a: value,
            b: Value::Imm(0x1F80),
        });
        let high = self.bin(BinOp::Srl, value, Value::Imm(13));
        let rounding_ftz = self.bin(BinOp::And, high, Value::Imm(7));
        let low = self.bin(BinOp::Srl, value, Value::Imm(3));
        let daz = self.bin(BinOp::And, low, Value::Imm(8));
        let masks = self.bin(BinOp::Sll, value, Value::Imm(1));
        let masks = self.bin(BinOp::And, masks, Value::Imm(0x3F00));
        let unmasked = self.bin(BinOp::Xor, masks, Value::Imm(0x3F00));
        let word = self.bin(BinOp::Or, rounding_ftz, daz);
        self.push(Op::Bin {
            op: BinOp::Or,
            dst: Reg(CONTROL),
            a: word,
            b: unmasked,
        });
    }

    pub(crate) fn sse(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let Some((name, vex, src_size)) = base(instr.mnemonic) else {
            unreachable!("dispatched by `handles`")
        };
        let ops = instr.operands;
        let mnemonic = instr.mnemonic;

        if crate::simd::HASHES.contains(&name) {
            return self.hash(instr);
        }
        if crate::simd::VEX_EXTRAS.contains(&name) {
            return self.vex_extra(instr, name);
        }
        let immediate_permute =
            matches!(name, "permilps" | "permilpd") && matches!(ops.last(), Some(Operand::Imm(_)));
        if let Some(e) = crate::simd::entry(name)
            && !immediate_permute
        {
            return self.simd(instr, e, vex);
        }

        if let Some(form) = fused(name) {
            return self.multiply_add(instr, form);
        }

        if let Some(form) = arithmetic(name) {
            return self.arithmetic_on_floats(instr, form, vex);
        }

        if let Some((predicate, bits, packed)) = compare(name) {
            return self.compare(instr, vex, predicate, bits, packed);
        }

        match name {
            "zeroupper" | "zeroall" => {
                self.zero_vectors(instr, name)?;
            }
            "ldmxcsr" => {
                self.expect_operands(ops, &[1])?;
                let value = self.read(&ops[0], 4)?[0];
                self.set_mxcsr(value);
            }
            "stmxcsr" => {
                self.expect_operands(ops, &[1])?;
                let value = self.bin(BinOp::Xor, Value::Reg(Reg(MXCSR)), Value::Imm(0x1F80));
                self.write(&ops[0], 4, &[value])?;
            }
            _ if MOVES.contains(&name) => {
                let (dst, src, _) = self.unary(instr, false)?;
                if !ops.iter().any(is_vector) {
                    return Err(self.error(format!("`{mnemonic}` needs an xmm or ymm register")));
                }
                let words = self.read(src, width(ops))?;
                self.store_vector(dst, &words, vex)?;
            }
            "movq" | "movd" => {
                let (dst, src, _) = self.unary(instr, false)?;
                let size = if name == "movq" { 8 } else { 4 };
                let mut words = self.read(src, size)?;
                match dst {
                    Operand::Reg(r) if r.size >= 16 => {
                        words.resize(4, Value::Imm(0));
                        self.finish(*r, &words, true);
                    }
                    _ => self.write(dst, size, &words)?,
                }
            }
            "movsd" | "movss" => {
                self.move_one(instr, name, vex)?;
            }
            "ucomisd" | "comisd" | "ucomiss" | "comiss" => {
                self.compare_scalars(instr, name)?;
            }
            "cvtsi2sd" | "cvtsi2ss" => {
                self.int_to_float(instr, name, vex)?;
            }
            "cvttsd2si" | "cvtsd2si" | "cvttss2si" | "cvtss2si" => {
                self.float_to_int(instr, name)?;
            }
            "cvtsd2ss" | "cvtss2sd" => {
                self.resize_float(instr, name, vex)?;
            }
            "roundsd" | "roundss" => {
                self.round_scalar(instr, name, vex)?;
            }
            "roundpd" | "roundps" => {
                self.round_vector(instr, name, vex)?;
            }
            _ if PACKED_CONVERSIONS.contains(&name) => {
                let instr = &Instr {
                    src_size: src_size.or(instr.src_size),
                    ..*instr
                };
                self.convert(instr, name, vex)?;
            }
            _ => self.shuffle(instr, name, vex)?,
        }
        Ok(())
    }

    fn multiply_add(&mut self, instr: &Instr, form: Fused) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        let mnemonic = instr.mnemonic;
        let (order, neg, bits, packed) = form;
        self.expect_operands(ops, &[3])?;
        let dst = self.vector_dst(&ops[0], mnemonic)?;
        let size = if packed { width(ops) } else { 16 };
        let one = self.read(&ops[0], size)?;
        let two = self.read(&ops[1], size)?;
        let three = self.read(&ops[2], if packed { size } else { bits / 8 })?;
        let (x, y, z) = match order {
            "132" => (&one, &three, &two),
            "213" => (&two, &one, &three),
            _ => (&two, &three, &one),
        };
        let w = bits as usize / 32;
        let lanes = if packed { size as usize / 4 / w } else { 1 };
        let mut words = Vec::new();
        for lane in 0..lanes {
            let at = lane * w..(lane + 1) * w;
            let mut args = [&x[at.clone()], &y[at.clone()], &z[at]].concat();
            args.push(Value::Imm(neg[lane % 2]));
            args.extend(self.mode());
            words.extend(self.float(FloatOp::Fma, bits, w, args));
        }
        if packed {
            self.finish(dst, &words, true);
        } else {
            self.scalar(dst, &words, &one, true);
        }
        Ok(())
    }

    fn arithmetic_on_floats(
        &mut self,
        instr: &Instr,
        form: (FloatOp, u8, bool),
        vex: bool,
    ) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        let mnemonic = instr.mnemonic;
        let (op, bits, packed) = form;
        let w = bits as usize / 32;
        let unary = matches!(op, FloatOp::Sqrt | FloatOp::Recip | FloatOp::RecipSqrt);
        let mode = if matches!(
            op,
            FloatOp::Min | FloatOp::Max | FloatOp::Recip | FloatOp::RecipSqrt
        ) {
            Vec::new()
        } else {
            self.mode()
        };
        if packed {
            let size = width(ops);
            if unary {
                let (dst, src, _) = self.unary(instr, false)?;
                let dst = self.vector_dst(dst, mnemonic)?;
                let b = self.read(src, size)?;
                self.lanes(op, bits, dst, &[&b], &mode);
                self.finish_upper(dst, size, vex);
            } else {
                let (dst, a, b, _) = self.binary(instr, vex, false)?;
                let a = self.read(a, size)?;
                let b = self.read(b, size)?;
                self.lanes(op, bits, dst, &[&a, &b], &mode);
                self.finish_upper(dst, size, vex);
            }
            return Ok(());
        }
        let (dst, a, b, _) = self.binary(instr, vex, false)?;
        let a = self.read(a, 16)?;
        let b = self.read(b, bits / 8)?;
        let mut args = if unary {
            b[..w].to_vec()
        } else {
            [&a[..w], &b[..w]].concat()
        };
        args.extend(mode);
        let low = self.float(op, bits, w, args);
        self.scalar(dst, &low, &a, vex);
        Ok(())
    }

    fn zero_vectors(&mut self, instr: &Instr, name: &str) -> Result<(), Diagnostic> {
        let ops = instr.operands;

        self.expect_operands(ops, &[0])?;
        let from = if name == "zeroall" { 0 } else { 4 };
        let words = if self.program.wide { 16 } else { 8 };
        for n in 0..16u16 {
            let r = RegRef {
                slot: 32 + 4 * n,
                size: 32,
                high8: false,
            };
            for i in from..words {
                self.push(Op::Mov {
                    dst: Reg(vector_slot(r, i)),
                    src: Value::Imm(0),
                });
            }
        }
        Ok(())
    }

    fn move_one(&mut self, instr: &Instr, name: &str, vex: bool) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        let mnemonic = instr.mnemonic;

        if !ops.iter().any(is_vector) {
            return Err(self.error(format!("`{mnemonic}` needs an xmm register")));
        }
        let size = if name == "movsd" { 8 } else { 4 };
        if vex && ops.len() == 3 {
            let (dst, a, b, _) = self.binary(instr, true, false)?;
            let a = self.read(a, 16)?;
            let b = self.read(b, size)?;
            self.scalar(dst, &b, &a, true);
            return Ok(());
        }
        let (dst, src, _) = self.unary(instr, false)?;
        let words = self.read(src, size)?;
        match (dst, is_vector(src)) {
            (Operand::Reg(r), true) if r.size >= 16 => {
                let a = self.read(dst, 16)?;
                self.scalar(*r, &words, &a, vex);
            }
            (Operand::Reg(r), false) if vex => {
                let mut words = words;
                words.resize(4, Value::Imm(0));
                self.finish(*r, &words, true);
            }
            _ => self.write(dst, size, &words)?,
        }
        Ok(())
    }

    fn compare_scalars(&mut self, instr: &Instr, name: &str) -> Result<(), Diagnostic> {
        let (a, b, _) = self.unary(instr, false)?;
        let bits = if name.ends_with('d') { 64 } else { 32 };
        let a = self.read(a, bits / 8)?;
        let b = self.read(b, bits / 8)?;
        let mut args = [a, b].concat();
        args.extend(self.control(if name.starts_with('u') { 0 } else { 16 }));
        let code = self.float(FloatOp::Compare, bits, 1, args);
        self.record(&code, &code, &code);
        Ok(())
    }

    fn int_to_float(&mut self, instr: &Instr, name: &str, vex: bool) -> Result<(), Diagnostic> {
        let (dst, a, b, _) = self.binary(instr, vex, false)?;
        let size = self.size(&Instr {
            operands: std::slice::from_ref(b),
            ..*instr
        })?;
        let a = self.read(a, 16)?;
        let mut args = self.read(b, size)?;
        args.resize(2, Value::Imm(0));
        args.push(Value::Imm(8 * size as u32));
        let bits = if name.ends_with('d') { 64 } else { 32 };
        if bits == 32 || size == 8 {
            args.extend(self.mode());
        }
        let low = self.float(FloatOp::FromInt, bits, bits as usize / 32, args);
        self.scalar(dst, &low, &a, vex);
        Ok(())
    }

    fn float_to_int(&mut self, instr: &Instr, name: &str) -> Result<(), Diagnostic> {
        let (dst, src, _) = self.unary(instr, false)?;
        let size = self.size(instr)?;
        let bits = if name.contains("sd") { 64 } else { 32 };
        let mut args = self.read(src, bits / 8)?;
        args.push(Value::Imm(8 * size as u32));
        let op = if name.starts_with("cvtt") {
            FloatOp::Truncate
        } else {
            args.extend(self.mode());
            FloatOp::Round
        };
        let words = self.float(op, bits, 2, args);
        self.write(dst, size, &words)?;
        Ok(())
    }

    fn resize_float(&mut self, instr: &Instr, name: &str, vex: bool) -> Result<(), Diagnostic> {
        let (dst, a, b, _) = self.binary(instr, vex, false)?;
        let a = self.read(a, 16)?;
        let low = if name == "cvtsd2ss" {
            let mut args = self.read(b, 8)?;
            args.extend(self.mode());
            self.float(FloatOp::Narrow, 64, 1, args)
        } else {
            let args = self.read(b, 4)?;
            self.float(FloatOp::Widen, 32, 2, args)
        };
        self.scalar(dst, &low, &a, vex);
        Ok(())
    }

    fn round_scalar(&mut self, instr: &Instr, name: &str, vex: bool) -> Result<(), Diagnostic> {
        let ops = instr.operands;

        let (dst, a, b, imm) = self.binary(instr, vex, true)?;
        let bits = if name.ends_with('d') { 64 } else { 32 };
        let mode = self.rounding_imm(imm, ops.len() - 1)?;
        let a = self.read(a, 16)?;
        let mut args = self.read(b, bits / 8)?;
        args.push(mode);
        let low = self.float(FloatOp::Integral, bits, bits as usize / 32, args);
        self.scalar(dst, &low, &a, vex);
        Ok(())
    }

    fn round_vector(&mut self, instr: &Instr, name: &str, vex: bool) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        let mnemonic = instr.mnemonic;

        let (dst, src, imm) = self.unary(instr, true)?;
        let dst = self.vector_dst(dst, mnemonic)?;
        let bits = if name.ends_with('d') { 64 } else { 32 };
        let mode = self.rounding_imm(imm, 2)?;
        let size = width(ops);
        let b = self.read(src, size)?;
        self.lanes(FloatOp::Integral, bits, dst, &[&b], &[mode]);
        self.finish_upper(dst, size, vex);
        Ok(())
    }
}
