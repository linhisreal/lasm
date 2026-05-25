use lasm_ir::{BinOp, Diagnostic, FloatOp, Op, Reg, Value};

use crate::lower::{CONTROL, Instr, Lowerer, MXCSR, RDI, is_vector, vector_slot};
use crate::parser::{Mem, Operand, RegRef};

const MOVES: [&str; 11] = [
    "movaps", "movups", "movapd", "movupd", "movdqa", "movdqu", "movntps", "movntpd", "movntdq",
    "movntdqa", "lddqu",
];

const NAMED: [&str; 45] = [
    "movddup",
    "movshdup",
    "movsldup",
    "andpd",
    "andps",
    "pand",
    "andnpd",
    "andnps",
    "pandn",
    "orpd",
    "orps",
    "por",
    "xorpd",
    "xorps",
    "pxor",
    "movsd",
    "movss",
    "unpcklpd",
    "unpckhpd",
    "unpcklps",
    "unpckhps",
    "movlhps",
    "movhlps",
    "shufps",
    "shufpd",
    "pshufd",
    "cvtsi2sd",
    "cvtsi2ss",
    "cvttsd2si",
    "cvtsd2si",
    "cvttss2si",
    "cvtss2si",
    "cvtsd2ss",
    "cvtss2sd",
    "ucomisd",
    "comisd",
    "ucomiss",
    "comiss",
    "roundsd",
    "roundss",
    "roundpd",
    "roundps",
    "ldmxcsr",
    "stmxcsr",
    "maskmovdqu",
];

const PACKED_CONVERSIONS: [&str; 8] = [
    "cvtdq2pd",
    "cvtdq2ps",
    "cvtps2pd",
    "cvtpd2ps",
    "cvttps2dq",
    "cvtps2dq",
    "cvttpd2dq",
    "cvtpd2dq",
];

const VEX_ONLY: [&str; 30] = [
    "maskmovps",
    "maskmovpd",
    "pmaskmovd",
    "pmaskmovq",
    "gatherdps",
    "gatherdpd",
    "gatherqps",
    "gatherqpd",
    "pgatherdd",
    "pgatherdq",
    "pgatherqd",
    "pgatherqq",
    "zeroupper",
    "zeroall",
    "movq",
    "movd",
    "broadcastss",
    "broadcastsd",
    "broadcastf128",
    "broadcasti128",
    "extractf128",
    "extracti128",
    "insertf128",
    "inserti128",
    "perm2f128",
    "perm2i128",
    "permilps",
    "permilpd",
    "permpd",
    "permq",
];

/// Compare predicates by number: bit `c` of the mask is the result for compare code `c`
/// (0 greater, 1 less, 2 equal, 3 unordered). Numbers 16 to 31 repeat 0 to 15.
const PREDICATES: [(&str, u32); 32] = [
    ("eq", 0b0100),
    ("lt", 0b0010),
    ("le", 0b0110),
    ("unord", 0b1000),
    ("neq", 0b1011),
    ("nlt", 0b1101),
    ("nle", 0b1001),
    ("ord", 0b0111),
    ("eq_uq", 0b1100),
    ("nge", 0b1010),
    ("ngt", 0b1110),
    ("false", 0),
    ("neq_oq", 0b0011),
    ("ge", 0b0101),
    ("gt", 0b0001),
    ("true", 0b1111),
    ("eq_os", 0b0100),
    ("lt_oq", 0b0010),
    ("le_oq", 0b0110),
    ("unord_s", 0b1000),
    ("neq_us", 0b1011),
    ("nlt_uq", 0b1101),
    ("nle_uq", 0b1001),
    ("ord_s", 0b0111),
    ("eq_us", 0b1100),
    ("nge_uq", 0b1010),
    ("ngt_uq", 0b1110),
    ("false_os", 0),
    ("neq_os", 0b0011),
    ("ge_oq", 0b0101),
    ("gt_oq", 0b0001),
    ("true_us", 0b1111),
];

const PREDICATE_ALIASES: [(&str, usize); 14] = [
    ("eq_oq", 0),
    ("lt_os", 1),
    ("le_os", 2),
    ("unord_q", 3),
    ("neq_uq", 4),
    ("nlt_us", 5),
    ("nle_us", 6),
    ("ord_q", 7),
    ("nge_us", 9),
    ("ngt_us", 10),
    ("false_oq", 11),
    ("ge_os", 13),
    ("gt_os", 14),
    ("true_uq", 15),
];

/// Splits `addsd`, `mulps` and the like into the operation, float width and whether it is packed.
fn arithmetic(name: &str) -> Option<(FloatOp, u8, bool)> {
    let (op, kind) = name.split_at(name.len().checked_sub(2)?);
    let op = match op {
        "add" => FloatOp::Add,
        "sub" => FloatOp::Sub,
        "mul" => FloatOp::Mul,
        "div" => FloatOp::Div,
        "min" => FloatOp::Min,
        "max" => FloatOp::Max,
        "sqrt" => FloatOp::Sqrt,
        "rcp" => FloatOp::Recip,
        "rsqrt" => FloatOp::RecipSqrt,
        _ => return None,
    };
    let (bits, packed) = shape(kind)?;
    if bits == 64 && matches!(op, FloatOp::Recip | FloatOp::RecipSqrt) {
        return None;
    }
    Some((op, bits, packed))
}

fn shape(kind: &str) -> Option<(u8, bool)> {
    Some(match kind {
        "sd" => (64, false),
        "ss" => (32, false),
        "pd" => (64, true),
        "ps" => (32, true),
        _ => return None,
    })
}

/// `cmpltsd` and friends: the predicate mask if the name carries one, the width and packing.
fn compare(name: &str) -> Option<(Option<usize>, u8, bool)> {
    let rest = name.strip_prefix("cmp")?;
    let (predicate, kind) = rest.split_at(rest.len().checked_sub(2)?);
    let (bits, packed) = shape(kind)?;
    if predicate.is_empty() {
        return Some((None, bits, packed));
    }
    let index = PREDICATES
        .iter()
        .position(|(n, _)| *n == predicate)
        .or_else(|| {
            PREDICATE_ALIASES
                .iter()
                .find(|(n, _)| *n == predicate)
                .map(|(_, i)| *i)
        })?;
    Some((Some(index), bits, packed))
}

fn known(name: &str) -> bool {
    arithmetic(name).is_some()
        || compare(name).is_some()
        || NAMED.contains(&name)
        || MOVES.contains(&name)
        || PACKED_CONVERSIONS.contains(&name)
        || crate::simd::entry(name).is_some_and(|e| !e.vex_only)
}

/// An FMA mnemonic without its `v`: which operand order, the `neg` bits of the even and odd
/// elements, the element width and whether it is packed.
fn fused(name: &str) -> Option<(&str, [u32; 2], u8, bool)> {
    let (neg, rest) = [
        ("fmaddsub", [2, 0]),
        ("fmsubadd", [0, 2]),
        ("fmadd", [0, 0]),
        ("fmsub", [2, 2]),
        ("fnmadd", [1, 1]),
        ("fnmsub", [3, 3]),
    ]
    .into_iter()
    .find_map(|(prefix, neg)| name.strip_prefix(prefix).map(|rest| (neg, rest)))?;
    let (order, suffix) = rest.split_at_checked(3)?;
    let (bits, packed) = match suffix {
        "pd" => (64, true),
        "ps" => (32, true),
        "sd" if neg[0] == neg[1] => (64, false),
        "ss" if neg[0] == neg[1] => (32, false),
        _ => return None,
    };
    matches!(order, "132" | "213" | "231").then_some((order, neg, bits, packed))
}

/// The legacy name of an SSE or AVX mnemonic, whether it is VEX encoded, and the source size
/// that an AT&T `x`/`y` suffix gives a narrowing conversion.
fn base(mnemonic: &str) -> Option<(&str, bool, Option<u8>)> {
    let mut name = mnemonic;
    let mut src = None;
    for (suffix, size) in [('x', 16), ('y', 32)] {
        if let Some(trimmed) = mnemonic.strip_suffix(suffix)
            && matches!(trimmed, "vcvtpd2ps" | "vcvttpd2dq" | "vcvtpd2dq")
        {
            name = trimmed;
            src = Some(size);
        }
    }
    if known(name) {
        return Some((name, false, src));
    }
    let rest = name.strip_prefix('v')?;
    (known(rest)
        || VEX_ONLY.contains(&rest)
        || crate::simd::entry(rest).is_some()
        || fused(rest).is_some())
    .then_some((rest, true, src))
}

/// Whether `mnemonic` is an SSE or AVX instruction that `Lowerer::sse` lowers.
pub fn handles(mnemonic: &str) -> bool {
    base(mnemonic).is_some()
}

pub fn width(ops: &[Operand]) -> u8 {
    if ops
        .iter()
        .any(|o| matches!(o, Operand::Reg(r) if r.size == 32))
    {
        32
    } else {
        16
    }
}

type Operands<'o> = (RegRef, &'o Operand, &'o Operand, Option<&'o Operand>);

impl Lowerer<'_> {
    pub fn vector_dst(&self, dst: &Operand, mnemonic: &str) -> Result<RegRef, Diagnostic> {
        match dst {
            Operand::Reg(r) if r.size >= 16 => Ok(*r),
            _ => Err(self.error_at(
                0,
                format!("`{mnemonic}` needs an xmm or ymm register as its destination"),
            )),
        }
    }

    pub fn imm(&self, op: Option<&Operand>, index: usize) -> Result<usize, Diagnostic> {
        match op {
            Some(Operand::Imm(expr)) => Ok(self.value(expr)? as usize),
            _ => Err(self.error_at(index, "expected an immediate")),
        }
    }

    pub fn mode(&self) -> Vec<Value> {
        if self.mxcsr {
            vec![Value::Reg(Reg(CONTROL))]
        } else {
            Vec::new()
        }
    }

    /// Writes words into a vector register from word `from`, leaving the other words alone.
    /// Words still to be read from a slot being written are copied first.
    fn put(&mut self, dst: RegRef, from: u8, words: &[Value]) {
        let targets: Vec<u8> = (0..words.len() as u8)
            .map(|i| vector_slot(dst, from + i))
            .collect();
        let words: Vec<Value> = words
            .iter()
            .zip(&targets)
            .map(|(&w, &target)| match w {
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

    /// Writes a result; a VEX write to an xmm register clears the ymm upper half.
    pub fn finish(&mut self, dst: RegRef, words: &[Value], vex: bool) {
        self.put(dst, 0, words);
        if vex && words.len() <= 4 {
            self.put(dst, 4, &[Value::Imm(0); 4]);
        }
    }

    fn finish_upper(&mut self, dst: RegRef, size: u8, vex: bool) {
        if vex && size == 16 {
            self.put(dst, 4, &[Value::Imm(0); 4]);
        }
    }

    pub fn float(&mut self, op: FloatOp, bits: u8, results: usize, args: Vec<Value>) -> Vec<Value> {
        let dst: Vec<Reg> = (0..results).map(|_| self.temp()).collect();
        self.push_float(op, bits, dst.clone(), args);
        dst.into_iter().map(Value::Reg).collect()
    }

    /// The control word with `bits` set, when the program tracks MXCSR.
    fn control(&mut self, bits: u32) -> Vec<Value> {
        match self.mode().first() {
            Some(&word) if bits != 0 => vec![self.bin(BinOp::Or, word, Value::Imm(bits))],
            other => other.copied().into_iter().collect(),
        }
    }

    /// Pushes a float op; with MXCSR tracked it takes the control word unless `args` has one,
    /// and its exceptions are added to MXCSR.
    fn push_float(&mut self, op: FloatOp, bits: u8, mut dst: Vec<Reg>, mut args: Vec<Value>) {
        if !self.mxcsr {
            self.push(Op::Float {
                op,
                bits,
                dst,
                args,
            });
            return;
        }
        if args.len() == op.operands(bits) {
            args.push(Value::Reg(Reg(CONTROL)));
        }
        let raised = self.temp();
        dst.push(raised);
        self.push(Op::Float {
            op,
            bits,
            dst,
            args,
        });
        self.push(Op::Bin {
            op: BinOp::Or,
            dst: Reg(MXCSR),
            a: Value::Reg(Reg(MXCSR)),
            b: Value::Reg(raised),
        });
    }

    /// Runs `op` on each lane, writing the lane's words straight into `dst`: lane `i` reads
    /// only lane `i` of its sources, so no later lane sees a written word.
    fn lanes(&mut self, op: FloatOp, bits: u8, dst: RegRef, sources: &[&[Value]], extra: &[Value]) {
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

    /// The operands of an instruction that combines two sources: `op dst, b` reads `dst` as
    /// `a`, and the VEX form `op dst, a, b` names it.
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

    /// A scalar result in the low lane, the rest of the low 128 bits from `a`.
    fn scalar(&mut self, dst: RegRef, low: &[Value], a: &[Value], vex: bool) {
        let mut words = low.to_vec();
        if vex {
            words.extend_from_slice(&a[low.len()..4]);
        }
        self.finish(dst, &words, vex);
    }

    /// The control word for a `round*` immediate: bits 0-1 the mode unless bit 2 picks MXCSR's,
    /// and bit 3 keeps inexact from being raised.
    fn rounding_imm(&mut self, imm: Option<&Operand>, index: usize) -> Result<Value, Diagnostic> {
        let imm = self.imm(imm, index)? as u32;
        let quiet = if imm & 8 != 0 { 32 } else { 0 };
        if !self.mxcsr {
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
                self.finish(*r, words, vex);
                Ok(())
            }
            _ => self.write(dst, 4 * words.len() as u8, words),
        }
    }

    pub fn sse(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let Some((name, vex, src_size)) = base(instr.mnemonic) else {
            unreachable!("dispatched by `handles`")
        };
        let ops = instr.operands;
        let mnemonic = instr.mnemonic;

        let immediate_permute =
            matches!(name, "permilps" | "permilpd") && matches!(ops.last(), Some(Operand::Imm(_)));
        if let Some(e) = crate::simd::entry(name)
            && !immediate_permute
        {
            return self.simd(instr, e, vex);
        }

        if let Some((order, neg, bits, packed)) = fused(name) {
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
            return Ok(());
        }

        if let Some((op, bits, packed)) = arithmetic(name) {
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
            return Ok(());
        }

        if let Some((predicate, bits, packed)) = compare(name) {
            return self.compare(instr, vex, predicate, bits, packed);
        }

        match name {
            "zeroupper" | "zeroall" => {
                self.expect_operands(ops, &[0])?;
                let from = if name == "zeroall" { 0 } else { 4 };
                for n in 0..16u8 {
                    let r = RegRef {
                        slot: 32 + 4 * n,
                        size: 32,
                        high8: false,
                    };
                    for i in from..8 {
                        self.push(Op::Mov {
                            dst: Reg(vector_slot(r, i)),
                            src: Value::Imm(0),
                        });
                    }
                }
            }
            "ldmxcsr" => {
                self.expect_operands(ops, &[1])?;
                let value = self.read(&ops[0], 4)?[0];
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
            }
            "ucomisd" | "comisd" | "ucomiss" | "comiss" => {
                let (a, b, _) = self.unary(instr, false)?;
                let bits = if name.ends_with('d') { 64 } else { 32 };
                let a = self.read(a, bits / 8)?;
                let b = self.read(b, bits / 8)?;
                let mut args = [a, b].concat();
                args.extend(self.control(if name.starts_with('u') { 0 } else { 16 }));
                let code = self.float(FloatOp::Compare, bits, 1, args);
                self.record(&code, &code, &code);
            }
            "cvtsi2sd" | "cvtsi2ss" => {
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
            }
            "cvttsd2si" | "cvtsd2si" | "cvttss2si" | "cvtss2si" => {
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
            }
            "cvtsd2ss" | "cvtss2sd" => {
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
            }
            "roundsd" | "roundss" => {
                let (dst, a, b, imm) = self.binary(instr, vex, true)?;
                let bits = if name.ends_with('d') { 64 } else { 32 };
                let mode = self.rounding_imm(imm, ops.len() - 1)?;
                let a = self.read(a, 16)?;
                let mut args = self.read(b, bits / 8)?;
                args.push(mode);
                let low = self.float(FloatOp::Integral, bits, bits as usize / 32, args);
                self.scalar(dst, &low, &a, vex);
            }
            "roundpd" | "roundps" => {
                let (dst, src, imm) = self.unary(instr, true)?;
                let dst = self.vector_dst(dst, mnemonic)?;
                let bits = if name.ends_with('d') { 64 } else { 32 };
                let mode = self.rounding_imm(imm, 2)?;
                let size = width(ops);
                let b = self.read(src, size)?;
                self.lanes(FloatOp::Integral, bits, dst, &[&b], &[mode]);
                self.finish_upper(dst, size, vex);
            }
            _ if PACKED_CONVERSIONS.contains(&name) => self.convert(instr, name, vex, src_size)?,
            _ => self.shuffle(instr, name, vex)?,
        }
        Ok(())
    }

    fn compare(
        &mut self,
        instr: &Instr,
        vex: bool,
        predicate: Option<usize>,
        bits: u8,
        packed: bool,
    ) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        let (dst, a, b, imm) = self.binary(instr, vex, predicate.is_none())?;
        let n = match predicate {
            Some(n) => n,
            None => {
                let n = self.imm(imm, ops.len() - 1)?;
                if n >= if vex { 32 } else { 8 } {
                    return Err(self.error_at(ops.len() - 1, "unknown compare predicate"));
                }
                n
            }
        };
        let mask = PREDICATES[n].1;
        let signaling = matches!(n & 3, 1 | 2) != (n & 16 != 0);
        let control = self.control(if signaling { 16 } else { 0 });
        let w = bits as usize / 32;
        let size = if packed { width(ops) } else { 16 };
        let a = self.read(a, size)?;
        let b = self.read(b, if packed { size } else { bits / 8 })?;
        let count = if packed { size as usize / 4 / w } else { 1 };
        let mut words = Vec::new();
        for lane in 0..count {
            let range = lane * w..(lane + 1) * w;
            let mut args = [&a[range.clone()], &b[range]].concat();
            args.extend_from_slice(&control);
            let code = self.float(FloatOp::Compare, bits, 1, args)[0];
            let shifted = self.bin(BinOp::Srl, Value::Imm(mask), code);
            let bit = self.bin(BinOp::And, shifted, Value::Imm(1));
            let all = self.bin(BinOp::Sub, Value::Imm(0), bit);
            words.extend(std::iter::repeat_n(all, w));
        }
        if packed {
            self.finish(dst, &words, vex);
        } else {
            self.scalar(dst, &words, &a, vex);
        }
        Ok(())
    }

    fn convert(
        &mut self,
        instr: &Instr,
        name: &str,
        vex: bool,
        src_size: Option<u8>,
    ) -> Result<(), Diagnostic> {
        let (dst, src, _) = self.unary(instr, false)?;
        let dst = self.vector_dst(dst, instr.mnemonic)?;
        let mode = self.mode();
        let mut words = Vec::new();
        match name {
            "cvtdq2pd" | "cvtps2pd" => {
                let n = dst.size as usize / 8;
                let b = self.read(src, 4 * n as u8)?;
                for &word in &b[..n] {
                    words.extend(if name == "cvtdq2pd" {
                        let args = vec![word, Value::Imm(0), Value::Imm(32)];
                        self.float(FloatOp::FromInt, 64, 2, args)
                    } else {
                        self.float(FloatOp::Widen, 32, 2, vec![word])
                    });
                }
            }
            "cvtdq2ps" | "cvttps2dq" | "cvtps2dq" => {
                for word in self.read(src, dst.size)? {
                    let (op, results, mut args) = match name {
                        "cvtdq2ps" => (
                            FloatOp::FromInt,
                            1,
                            vec![word, Value::Imm(0), Value::Imm(32)],
                        ),
                        "cvttps2dq" => (FloatOp::Truncate, 2, vec![word, Value::Imm(32)]),
                        _ => (FloatOp::Round, 2, vec![word, Value::Imm(32)]),
                    };
                    if op != FloatOp::Truncate {
                        args.extend_from_slice(&mode);
                    }
                    words.push(self.float(op, 32, results, args)[0]);
                }
            }
            _ => {
                let bytes = match src {
                    Operand::Reg(r) => r.size,
                    Operand::Mem(Mem { size: Some(s), .. }) => *s,
                    _ => src_size.unwrap_or(16),
                };
                for pair in self.read(src, bytes)?.chunks(2) {
                    let mut args = pair.to_vec();
                    let (op, results) = match name {
                        "cvtpd2ps" => (FloatOp::Narrow, 1),
                        "cvttpd2dq" => (FloatOp::Truncate, 2),
                        _ => (FloatOp::Round, 2),
                    };
                    if op != FloatOp::Narrow {
                        args.push(Value::Imm(32));
                    }
                    if op != FloatOp::Truncate {
                        args.extend_from_slice(&mode);
                    }
                    words.push(self.float(op, 64, results, args)[0]);
                }
                words.resize(4, Value::Imm(0));
            }
        }
        self.finish(dst, &words, vex);
        Ok(())
    }

    fn shuffle(&mut self, instr: &Instr, name: &str, vex: bool) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        let mnemonic = instr.mnemonic;
        let size = width(ops);
        let halves = size as usize / 16;
        type Half<'a> = &'a dyn Fn(usize, &[Value], &[Value]) -> [Value; 4];
        let per_half = |d: &[Value], s: &[Value], f: Half| {
            (0..halves)
                .flat_map(|h| f(h, &d[4 * h..4 * h + 4], &s[4 * h..4 * h + 4]))
                .collect::<Vec<Value>>()
        };
        match name {
            "pshufd" | "permilps" | "permilpd" | "movddup" | "movshdup" | "movsldup" => {
                let imm = matches!(name, "pshufd" | "permilps" | "permilpd");
                let (dst, src, imm_op) = self.unary(instr, imm)?;
                let dst = self.vector_dst(dst, mnemonic)?;
                let n = if imm { self.imm(imm_op, 2)? } else { 0 };
                let s = if name == "movddup" && size == 16 && !is_vector(src) {
                    let mut low = self.read(src, 8)?;
                    low.resize(4, Value::Imm(0));
                    low
                } else {
                    self.read(src, size)?
                };
                let pick = |i: usize| (n >> (2 * i)) & 3;
                let words = per_half(&s, &s, &|h, _, s| match name {
                    "pshufd" | "permilps" => [s[pick(0)], s[pick(1)], s[pick(2)], s[pick(3)]],
                    "permilpd" => {
                        let (x, y) = ((n >> (2 * h)) & 1, (n >> (2 * h + 1)) & 1);
                        [s[2 * x], s[2 * x + 1], s[2 * y], s[2 * y + 1]]
                    }
                    "movddup" => [s[0], s[1], s[0], s[1]],
                    "movshdup" => [s[1], s[1], s[3], s[3]],
                    _ => [s[0], s[0], s[2], s[2]],
                });
                self.finish(dst, &words, vex);
            }
            "permpd" | "permq" => {
                let (dst, src, imm_op) = self.unary(instr, true)?;
                let dst = self.vector_dst(dst, mnemonic)?;
                let n = self.imm(imm_op, 2)?;
                let s = self.read(src, 32)?;
                let words: Vec<Value> = (0..4)
                    .flat_map(|i| {
                        let e = (n >> (2 * i)) & 3;
                        [s[2 * e], s[2 * e + 1]]
                    })
                    .collect();
                self.finish(dst, &words, vex);
            }
            "broadcastss" | "broadcastsd" | "broadcastf128" | "broadcasti128" => {
                let (dst, src, _) = self.unary(instr, false)?;
                let dst = self.vector_dst(dst, mnemonic)?;
                let unit = match name {
                    "broadcastss" => 1,
                    "broadcastsd" => 2,
                    _ => 4,
                };
                let s = self.read(src, 4 * unit as u8)?;
                let words: Vec<Value> = (0..dst.size as usize / 4).map(|i| s[i % unit]).collect();
                self.finish(dst, &words, vex);
            }
            "extractf128" | "extracti128" => {
                let (dst, src, imm_op) = self.unary(instr, true)?;
                let n = self.imm(imm_op, 2)? & 1;
                let s = self.read(src, 32)?;
                self.store_vector(dst, &s[4 * n..4 * n + 4], true)?;
            }
            "maskmovps" | "maskmovpd" | "pmaskmovd" | "pmaskmovq" => {
                self.masked_move(instr, name)?
            }
            "maskmovdqu" => self.masked_bytes(instr)?,
            _ if name.contains("gather") => self.gather(instr, name)?,
            "insertf128" | "inserti128" => {
                let (dst, a, b, imm_op) = self.binary(instr, true, true)?;
                let n = self.imm(imm_op, 3)? & 1;
                let mut words = self.read(a, 32)?;
                let b = self.read(b, 16)?;
                words[4 * n..4 * n + 4].copy_from_slice(&b);
                self.finish(dst, &words, true);
            }
            "perm2f128" | "perm2i128" => {
                let (dst, a, b, imm_op) = self.binary(instr, true, true)?;
                let n = self.imm(imm_op, 3)?;
                let a = self.read(a, 32)?;
                let b = self.read(b, 32)?;
                let sources = [&a[..4], &a[4..], &b[..4], &b[4..]];
                let words: Vec<Value> = (0..2)
                    .flat_map(|h| {
                        let sel = n >> (4 * h);
                        if sel & 8 != 0 {
                            vec![Value::Imm(0); 4]
                        } else {
                            sources[sel & 3].to_vec()
                        }
                    })
                    .collect();
                self.finish(dst, &words, true);
            }
            "movlhps" | "movhlps" | "unpcklpd" | "unpckhpd" | "unpcklps" | "unpckhps"
            | "shufps" | "shufpd" => {
                let imm = matches!(name, "shufps" | "shufpd");
                let (dst, a, b, imm_op) = self.binary(instr, vex, imm)?;
                let n = if imm {
                    self.imm(imm_op, ops.len() - 1)?
                } else {
                    0
                };
                let d = self.read(a, size)?;
                let s = self.read(b, size)?;
                let pick = |i: usize| (n >> (2 * i)) & 3;
                let words = per_half(&d, &s, &|h, d, s| match name {
                    "unpcklpd" | "movlhps" => [d[0], d[1], s[0], s[1]],
                    "unpckhpd" => [d[2], d[3], s[2], s[3]],
                    "unpcklps" => [d[0], s[0], d[1], s[1]],
                    "unpckhps" => [d[2], s[2], d[3], s[3]],
                    "movhlps" => [s[2], s[3], d[2], d[3]],
                    "shufps" => [d[pick(0)], d[pick(1)], s[pick(2)], s[pick(3)]],
                    _ => {
                        let (x, y) = (2 * ((n >> (2 * h)) & 1), 2 * ((n >> (2 * h + 1)) & 1));
                        [d[x], d[x + 1], s[y], s[y + 1]]
                    }
                });
                self.finish(dst, &words, vex);
            }
            _ => {
                let (op, invert) = match name {
                    "andpd" | "andps" | "pand" => (BinOp::And, false),
                    "andnpd" | "andnps" | "pandn" => (BinOp::And, true),
                    "orpd" | "orps" | "por" => (BinOp::Or, false),
                    _ => (BinOp::Xor, false),
                };
                let (dst, a, b, _) = self.binary(instr, vex, false)?;
                let a = self.read(a, size)?;
                let b = self.read(b, size)?;
                for (i, (&x, &y)) in a.iter().zip(&b).enumerate() {
                    let x = if invert {
                        self.bin(BinOp::Xor, x, Value::Imm(u32::MAX))
                    } else {
                        x
                    };
                    self.push(Op::Bin {
                        op,
                        dst: Reg(vector_slot(dst, i as u8)),
                        a: x,
                        b: y,
                    });
                }
                self.finish_upper(dst, size, vex);
            }
        }
        Ok(())
    }
}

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

    fn masked_move(&mut self, instr: &Instr, name: &str) -> Result<(), Diagnostic> {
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

    fn masked_bytes(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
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

    fn gather(&mut self, instr: &Instr, name: &str) -> Result<(), Diagnostic> {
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
        let Some(index) = mem.index.filter(|i| i.size >= 16 && !mem.rip && !mem.fs) else {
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
