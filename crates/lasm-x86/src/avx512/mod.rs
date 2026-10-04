mod check;
mod compare;
mod convert;
mod masks;
mod names;
mod phi;
mod shuffle;

use lasm_ir::{BinOp, Diagnostic, Op, Reg, Value};

use crate::lower::{CONTROL, Instr, Lowerer, MXCSR, is_vector, vector_slot};
use crate::parser::{Decor, Mem, Operand, RegRef, SCRATCH, is_mask, vector};
use crate::sse::names::{MOVES, arithmetic};
use crate::sse::width;
use names::Lanes;
pub(crate) use names::{handles, sets_flags};

const ZERO: Value = Value::Imm(0);

/// What stands in for the elements of a source that a mask turns off.
#[derive(Clone, Copy)]
pub(crate) struct Filler {
    bits: u8,
    word: [u32; 2],
    scalar: bool,
    // Only the source that is read as one element holds one.
    narrow: bool,
}

/// How an instruction with AVX-512's extras reads and writes, set while it is lowered.
#[derive(Default)]
pub(crate) struct Evex {
    pub decor: Decor,
    // Bits between the elements of a memory source, for `{1toN}` and for lanes that are off.
    source: u8,
    quiet_faults: bool,
    // A broadcast reads memory if any lane is on.
    any: bool,
    scalar: bool,
    filler: Option<Filler>,
    /// The destination's words go to a scratch register, to be merged under the mask.
    redirect: bool,
    /// How many elements the result has, if they don't fill the destination.
    pub lanes: Option<usize>,
    control: Option<Value>,
    lane_masks: Vec<((u8, usize), Value)>,
}

impl Evex {
    pub(crate) fn new(decor: Decor) -> Evex {
        Evex {
            decor,
            ..Evex::default()
        }
    }
}

impl RegRef {
    fn low(self) -> Value {
        Value::Reg(Reg(self.slot))
    }

    fn high(self) -> Value {
        Value::Reg(Reg(self.slot + 1))
    }
}

fn high(r: &RegRef) -> bool {
    r.size == 64 || (r.slot >= vector(16) && r.slot < vector(32) && r.size >= 16) || is_mask(*r)
}

/// Whether an instruction needs more than AVX has.
pub(crate) fn needs(mnemonic: &str, decor: &Decor, ops: &[Operand]) -> bool {
    *decor != Decor::default()
        || handles(mnemonic)
        || ops.iter().any(|op| match op {
            Operand::Reg(r) => high(r),
            Operand::Mem(Mem { index: Some(i), .. }) => high(i),
            _ => false,
        })
}

impl Lowerer<'_> {
    pub(crate) fn avx512(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        if let Some((op, bits)) = names::mask_op(instr.mnemonic) {
            return self.mask_op(instr, op, bits);
        }
        let (name, sized) = match names::base(instr.mnemonic) {
            Some((name, sized)) => (name, sized),
            None => match crate::sse::names::base(instr.mnemonic) {
                Some((name, _, sized)) if instr.mnemonic.starts_with('v') => (name, sized),
                _ => {
                    return Err(self.error(format!(
                        "`{}` is not supported with these registers",
                        instr.mnemonic
                    )));
                }
            },
        };
        let instr = &Instr {
            src_size: sized.or(instr.src_size),
            ..*instr
        };
        let ops = instr.operands;
        if ops.is_empty() {
            return Err(self.error(format!("`{}` needs operands", instr.mnemonic)));
        }
        if let Some((four, scalar)) = names::four(name) {
            return self.four(instr, four, scalar);
        }
        let shared = match name {
            "movrsb" => Some("vmovdqu8"),
            "movrsw" => Some("vmovdqu16"),
            "movrsd" => Some("vmovdqu32"),
            "movrsq" => Some("vmovdqu64"),
            _ => None,
        };
        if let Some(mnemonic) = shared {
            if !matches!(ops, [Operand::Reg(_), Operand::Mem(_)]) {
                return Err(self.error(format!("`v{name}` loads a register from memory")));
            }
            return self.avx512(&Instr { mnemonic, ..*instr });
        }
        if names::prefetches(name) {
            return self.prefetch_vector(instr, name);
        }
        let bits = names::masked(name);
        let lanes = names::lanes(name);
        self.evex.scalar = names::scalar(name);
        self.evex.source = names::source(name);
        self.check_form(instr, name)?;
        let shift = crate::simd::entry(name).is_some_and(|e| e.shape == crate::simd::Shape::Shift);
        self.evex.quiet_faults = names::lanewise(name)
            || self.evex.scalar
            || (shift && matches!(ops.last(), Some(Operand::Imm(_))));
        self.evex.any = name.contains("broadcast");
        if let (true, Operand::Reg(r)) = (self.evex.any, &ops[0]) {
            self.evex.lanes = Some(8 * r.size as usize / bits.max(8) as usize);
        }

        let moves = MOVES.contains(&name) || name.starts_with("movdq");
        if moves && matches!(ops[0], Operand::Mem(_)) {
            return self.masked_store(instr, bits);
        }
        let to_mask = matches!(&ops[0], Operand::Reg(r) if is_mask(*r));
        let compares = names::float_compare(name).is_some() || names::int_compare(name).is_some();
        if compares && !to_mask {
            return Err(self.error_at(0, "this compare writes a mask register"));
        }
        if to_mask {
            return self.set_mask(instr, name);
        }
        if name.contains("gather") || name.contains("scatter") {
            return self.scatter_gather(instr, name);
        }
        if name.contains("compress") || name.contains("expand") {
            return self.compact(instr, name, bits);
        }
        let float = arithmetic(name).is_some()
            || crate::sse::names::fused(name).is_some()
            || names::fused_half(name).is_some()
            || (name.starts_with("cvt") && bits != 0 && !name.contains("bf16"))
            || lanes.as_ref().is_some_and(|l| l.float);
        if self.evex.decor.mask.is_some() && self.program.mxcsr && float {
            self.evex.filler = Some(self.one(name));
        }
        if matches!(ops[0], Operand::Mem(_))
            && (names::narrow(name).is_some()
                || (name.starts_with("extract") && name.contains('x') && name != "extractps")
                || name == "cvtps2ph")
        {
            return self.narrow_to_memory(instr, name, bits);
        }
        if matches!(name, "movss" | "movsd" | "movsh") {
            return self.move_scalar(instr, bits);
        }

        let Some(mask) = self.evex.decor.mask else {
            return self.unmasked(instr, name, lanes);
        };
        if bits == 0 || !is_vector(&ops[0]) {
            return Err(self.error(format!("`{}` takes no mask", instr.mnemonic)));
        }
        let Operand::Reg(dst) = ops[0] else {
            unreachable!("a vector destination")
        };
        self.evex.redirect = true;
        self.unmasked(instr, name, lanes)?;
        self.evex.redirect = false;
        let scratch = RegRef {
            slot: SCRATCH,
            ..dst
        };
        let words = self.read_reg(scratch, dst.size);
        self.merge(dst, &words, mask, bits);
        Ok(())
    }

    // The value 1 of a source's element, which raises nothing in any of these operations.
    fn one(&self, name: &str) -> Filler {
        let halves = name.ends_with("cph") || name.ends_with("csh");
        // `fixupimm` can be told to raise something for 1, but not for 2.
        let fixup = name.starts_with("fixup");
        let from = name
            .strip_prefix("cvt")
            .and_then(|rest| rest.split_once('2'))
            .map_or(name, |(from, _)| from);
        let bits = self.evex.source;
        let float = from.ends_with(['s', 'd', 'h']) && !from.ends_with('q');
        let word = match bits {
            _ if halves => [0x3C00_3C00; 2],
            32 if fixup => [0x4000_0000; 2],
            64 if fixup => [0, 0x4000_0000],
            16 if from.ends_with('h') => [0x3C00_3C00; 2],
            32 if float => [0x3F80_0000; 2],
            64 if float => [0, 0x3FF0_0000],
            _ => [0, 0],
        };
        Filler {
            bits,
            word,
            scalar: self.evex.scalar,
            narrow: name.starts_with("cvt"),
        }
    }

    fn unmasked(
        &mut self,
        instr: &Instr,
        name: &str,
        lanes: Option<Lanes>,
    ) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        if let Some(lanes) = lanes {
            return self.lane_op(instr, &lanes);
        }
        if let Some((order, neg, scalar)) = names::fused_half(name) {
            return self.fused_halves(instr, &order, neg, scalar);
        }
        if self.convert_scalar(instr, name)? || self.rearrange(instr, name)? {
            return Ok(());
        }
        let plain = match name {
            "pandd" | "pandq" => "vpand",
            "pandnd" | "pandnq" => "vpandn",
            "pord" | "porq" => "vpor",
            "pxord" | "pxorq" => "vpxor",
            _ if name.starts_with("movdq") => "vmovdqu",
            "movw" => {
                return self.move_word(ops);
            }
            "ucomish" | "comish" => {
                self.expect_operands(ops, &[2])?;
                let a = self.read(&ops[0], 2)?;
                let b = self.read(&ops[1], 2)?;
                let signaling = Some((name == "comish") as u32);
                let code = self.lane_call("order16", 1, true, signaling, &[&a, &b], 1);
                self.record(&code, &code, &code);
                return Ok(());
            }
            "pblendmb" | "pblendmw" | "pblendmd" | "pblendmq" | "blendmps" | "blendmpd" => {
                return self.blend(instr);
            }
            "pternlogd" | "pternlogq" => return self.ternary_logic(instr),
            _ if instr.mnemonic.starts_with('v') && crate::sse::handles(instr.mnemonic) => {
                instr.mnemonic
            }
            _ => {
                return Err(self.error(format!("unknown instruction `{}`", instr.mnemonic)));
            }
        };
        self.sse(&Instr {
            mnemonic: plain,
            ..*instr
        })
    }

    /// The register an instruction's result goes to first.
    pub(crate) fn redirected(&self, dst: RegRef) -> RegRef {
        if self.evex.redirect {
            RegRef {
                slot: SCRATCH,
                ..dst
            }
        } else {
            dst
        }
    }

    /// A memory source under `{1toN}`, or one whose lanes the mask may turn off.
    pub(crate) fn read_evex(
        &mut self,
        mem: &Mem,
        size: u8,
    ) -> Result<Option<Vec<Value>>, Diagnostic> {
        let Decor {
            broadcast, mask, ..
        } = self.evex.decor;
        let bits = self.evex.source;
        let count = size as usize / 4;
        if broadcast.is_some() {
            if bits < 16 {
                return Err(self.error("this instruction can't repeat an element of memory"));
            }
            let (base, offset) = self.address(mem)?;
            let lanes = (8 * size as u32 / bits as u32).max(1);
            let (lo, hi) = match mask {
                Some(k) if self.evex.quiet_faults => (self.any_lane(k, lanes), ZERO),
                _ => (Value::Imm(1), ZERO),
            };
            let words = (bits as usize / 32).max(1);
            let one = self.load_lanes(base, offset, bits, (lo, hi), bits / 8);
            let one = if bits == 16 {
                vec![self.bin(BinOp::Mul, one[0], Value::Imm(0x1_0001))]
            } else {
                one
            };
            return Ok(Some((0..count.max(1)).map(|i| one[i % words]).collect()));
        }
        if let (true, Some(k)) = (self.evex.any, mask) {
            let unit = bits.min(32);
            let on = self.any_lane(k, self.evex.lanes.unwrap_or(1) as u32);
            let all = self.bin(BinOp::Sub, ZERO, on);
            let (base, offset) = self.address(mem)?;
            return Ok(Some(self.load_lanes(base, offset, unit, (all, ZERO), size)));
        }
        let Some(k) = mask.filter(|_| self.evex.quiet_faults) else {
            return Ok(None);
        };
        let (base, offset) = self.address(mem)?;
        let k = if self.evex.scalar {
            (self.bin(BinOp::And, k.low(), Value::Imm(1)), ZERO)
        } else {
            (k.low(), k.high())
        };
        Ok(Some(self.load_lanes(base, offset, bits, k, size)))
    }

    /// 1 if any of the mask's first `lanes` bits is on.
    fn any_lane(&mut self, mask: RegRef, lanes: u32) -> Value {
        let on = match lanes {
            64 => self.bin(BinOp::Or, mask.low(), mask.high()),
            32 => mask.low(),
            _ => self.bin(BinOp::And, mask.low(), Value::Imm((1 << lanes) - 1)),
        };
        self.select(on, Value::Imm(1), ZERO)
    }

    // `rt.Vector.load`: `bytes` bytes from memory, with 0 for lanes that are off, unread.
    fn load_lanes(
        &mut self,
        base: Reg,
        offset: i32,
        bits: u8,
        k: (Value, Value),
        bytes: u8,
    ) -> Vec<Value> {
        let args = vec![
            Value::Reg(base),
            Value::Imm(offset as u32),
            Value::Imm(bits as u32 / 8),
            k.0,
            k.1,
            Value::Imm(bytes as u32),
        ];
        self.vector_call("load", (bytes as usize / 4).max(1), args, false)
    }

    fn store_lanes(
        &mut self,
        (base, offset): (Reg, i32),
        bits: u8,
        k: (Value, Value),
        words: &[Value],
        bytes: u8,
    ) {
        let mut args = vec![
            Value::Reg(base),
            Value::Imm(offset as u32),
            Value::Imm(bits as u32 / 8),
            k.0,
            k.1,
            Value::Imm(bytes as u32),
        ];
        args.extend_from_slice(words);
        self.vector_call("store", 0, args, false);
    }

    /// Puts 1 in the lanes of a float source that the mask turns off, so they raise nothing.
    pub(crate) fn fill(&mut self, words: Vec<Value>) -> Vec<Value> {
        let (Some(filler), Some(mask)) = (self.evex.filler, self.evex.decor.mask) else {
            return words;
        };
        let w = (filler.bits as usize / 32).max(1);
        if filler.scalar {
            if filler.narrow && words.len() == 4 {
                return words;
            }
            let on = self.bin(BinOp::And, mask.low(), Value::Imm(1));
            return (words.iter().enumerate())
                .map(|(i, &word)| {
                    if filler.bits == 16 && i == 0 {
                        let kept = self.bin(BinOp::And, word, Value::Imm(0xFFFF_0000));
                        let other = self.bin(BinOp::Or, kept, Value::Imm(0x3C00));
                        self.select(on, word, other)
                    } else if i < w {
                        self.select(on, word, Value::Imm(filler.word[i]))
                    } else {
                        word
                    }
                })
                .collect();
        }
        let other: Vec<Value> = (0..words.len())
            .map(|i| Value::Imm(filler.word[i % 2]))
            .collect();
        self.choose(mask, filler.bits, &words, &other)
    }

    /// Each lane from `on` or `off`, as the mask's bit says.
    fn choose(&mut self, mask: RegRef, bits: u8, on: &[Value], off: &[Value]) -> Vec<Value> {
        let w = (bits as usize / 32).max(1);
        let mut out = Vec::new();
        for (i, (&a, &b)) in on.iter().zip(off).enumerate() {
            if bits >= 32 {
                let flag = self.bin(BinOp::And, mask.low(), Value::Imm(1 << (i / w)));
                out.push(self.select(flag, a, b));
            } else {
                let keep = self.lane_mask(mask, bits, i);
                let changed = self.bin(BinOp::Xor, a, b);
                let kept = self.bin(BinOp::And, changed, keep);
                out.push(self.bin(BinOp::Xor, kept, b));
            }
        }
        out
    }

    /// All ones in each 8 or 16-bit lane of word `i` whose mask bit is on.
    fn lane_mask(&mut self, mask: RegRef, bits: u8, i: usize) -> Value {
        let known = self.evex.lane_masks.iter().find(|m| m.0 == (bits, i));
        if let Some(&(_, value)) = known {
            return value;
        }
        let per = 32 / bits as usize;
        let at = i * per;
        let from = if at < 32 { mask.low() } else { mask.high() };
        let shifted = if at.is_multiple_of(32) {
            from
        } else {
            self.bin(BinOp::Srl, from, Value::Imm(at as u32 % 32))
        };
        let on = self.bin(BinOp::And, shifted, Value::Imm((1 << per) - 1));
        let (spread, ones, fill) = if bits == 8 {
            (0x0020_4081, 0x0101_0101, 0xFF)
        } else {
            (0x8001, 0x0001_0001, 0xFFFF)
        };
        let spread = self.bin(BinOp::Mul, on, Value::Imm(spread));
        let spread = self.bin(BinOp::And, spread, Value::Imm(ones));
        let value = self.bin(BinOp::Mul, spread, Value::Imm(fill));
        self.evex.lane_masks.push(((bits, i), value));
        value
    }

    fn merge(&mut self, dst: RegRef, words: &[Value], mask: RegRef, bits: u8) {
        let zero = self.evex.decor.zero;
        let old: Vec<Value> = (0..words.len())
            .map(|i| {
                if zero {
                    ZERO
                } else {
                    Value::Reg(Reg(vector_slot(dst, i as u8)))
                }
            })
            .collect();
        let mut merged = if self.evex.scalar {
            let mut merged = words.to_vec();
            if bits == 16 {
                let low = self.bin(BinOp::And, mask.low(), Value::Imm(1));
                let on = self.select(low, words[0], old[0]);
                let on = self.bin(BinOp::And, on, Value::Imm(0xFFFF));
                let rest = self.bin(BinOp::And, words[0], Value::Imm(0xFFFF_0000));
                merged[0] = self.bin(BinOp::Or, on, rest);
            } else {
                let low = self.bin(BinOp::And, mask.low(), Value::Imm(1));
                for i in 0..bits as usize / 32 {
                    merged[i] = self.select(low, words[i], old[i]);
                }
            }
            merged
        } else {
            self.choose(mask, bits, words, &old)
        };
        // What is past the last element is 0, whatever the mask says of it.
        if let Some(lanes) = self.evex.lanes {
            let end = lanes * bits as usize;
            if !end.is_multiple_of(32) {
                let keep = Value::Imm((1 << (end % 32)) - 1);
                merged[end / 32] = self.bin(BinOp::And, merged[end / 32], keep);
            }
            merged[end.div_ceil(32)..].fill(ZERO);
        }
        self.finish(dst, &merged, true);
    }

    /// Calls `rt.Vector.<name>`. With `float`, the call also gives the exceptions it raised.
    fn vector_call(
        &mut self,
        name: &str,
        results: usize,
        args: Vec<Value>,
        float: bool,
    ) -> Vec<Value> {
        let track = float && self.program.mxcsr && !self.evex.decor.sae;
        let mut dst: Vec<Reg> = (0..results).map(|_| self.temp()).collect();
        let out = dst.iter().copied().map(Value::Reg).collect();
        if track {
            dst.push(self.temp());
        }
        let raised = dst.last().copied();
        self.push(Op::Vector {
            name: name.to_string(),
            dst,
            args,
        });
        if let (true, Some(raised)) = (track, raised) {
            self.push(Op::Bin {
                op: BinOp::Or,
                dst: Reg(MXCSR),
                a: Value::Reg(Reg(MXCSR)),
                b: Value::Reg(raised),
            });
        }
        out
    }

    /// The control word, with an embedded rounding mode in place of MXCSR's.
    pub(crate) fn rounding(&mut self) -> Option<Value> {
        if let Some(word) = self.evex.control {
            return Some(word);
        }
        let decor = self.evex.decor;
        if !decor.sae {
            return self.program.mxcsr.then_some(Value::Reg(Reg(CONTROL)));
        }
        let fixed = decor.rounding.unwrap_or(0);
        if !self.program.mxcsr {
            return (fixed != 0).then_some(Value::Imm(fixed));
        }
        // Bits 8 to 13 are the exceptions that trap, which `{sae}` turns off.
        let keep = if decor.rounding.is_some() {
            !0x3F03
        } else {
            !0x3F00
        };
        let mut word = self.bin(BinOp::And, Value::Reg(Reg(CONTROL)), Value::Imm(keep));
        if fixed != 0 {
            word = self.bin(BinOp::Or, word, Value::Imm(fixed));
        }
        self.evex.control = Some(word);
        Some(word)
    }

    // Bit 17 tells a control word of 0 from none, which has no flags to report.
    fn control_word(&mut self) -> Value {
        match self.rounding() {
            Some(word) if self.program.mxcsr => self.bin(BinOp::Or, word, Value::Imm(1 << 17)),
            word => word.unwrap_or(ZERO),
        }
    }

    fn lane_call(
        &mut self,
        f: &str,
        lanes: usize,
        float: bool,
        imm: Option<u32>,
        sources: &[&[Value]],
        results: usize,
    ) -> Vec<Value> {
        let mut args = vec![Value::Imm(lanes as u32), Value::Imm(imm.unwrap_or(0))];
        args.push(if float { self.control_word() } else { ZERO });
        args.extend(sources.concat());
        self.vector_call(f, results, args, float)
    }

    fn lane_op(&mut self, instr: &Instr, lanes: &Lanes) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        let dst = self.vector_dst(&ops[0], instr.mnemonic)?;
        let imm = if lanes.imm {
            Some(self.imm(ops.last(), ops.len() - 1)? as u32 & 0xFF)
        } else {
            None
        };
        let given = &ops[1 - lanes.tied as usize..ops.len() - lanes.imm as usize];
        if lanes.scalar {
            // The last source holds the lane; the one before it the rest of the result.
            let unary = lanes.sources.len() == 1;
            self.expect_operands(ops, &[3 + lanes.imm as usize])?;
            let size = lanes.dst / 8;
            let a = self.read(&ops[1], 16)?;
            let mut sources = Vec::new();
            for op in if unary { &given[1..] } else { given } {
                let mut words = self.read(op, size)?;
                words.truncate((size as usize / 4).max(1));
                sources.push(words);
            }
            let views: Vec<&[Value]> = sources.iter().map(Vec::as_slice).collect();
            let results = (size as usize / 4).max(1);
            let low = self.lane_call(&lanes.f, 1, lanes.float, imm, &views, results);
            self.finish_scalar(dst, &low, &a, lanes.dst);
            return Ok(());
        }
        if given.len() != lanes.sources.len() {
            return self.expect_operands(
                ops,
                &[1 + lanes.sources.len() - lanes.tied as usize + lanes.imm as usize],
            );
        }
        let wide = lanes.sources[0].max(lanes.dst) as usize;
        let size = if lanes.sources[0] > lanes.dst {
            self.source_size(instr, lanes.sources[0] / lanes.dst, &ops[1])
        } else {
            dst.size
        };
        let count = 8 * size as usize / wide;
        let mut sources = Vec::new();
        for (op, &bits) in given.iter().zip(&lanes.sources) {
            let bytes = count * bits as usize / 8;
            let mut words = self.read(op, bytes as u8)?;
            words.truncate(bytes.div_ceil(4));
            sources.push(words);
        }
        let views: Vec<&[Value]> = sources.iter().map(Vec::as_slice).collect();
        let results = (count * lanes.dst as usize).div_ceil(32);
        if lanes.sources[0] > lanes.dst {
            self.evex.lanes = Some(count);
        }
        let mut words = self.lane_call(&lanes.f, count, lanes.float, imm, &views, results);
        words.resize(words.len().max(4), ZERO);
        self.finish(dst, &words, true);
        Ok(())
    }

    /// The size of a source `ratio` times wider than the destination.
    pub(crate) fn source_size(&self, instr: &Instr, ratio: u8, source: &Operand) -> u8 {
        let repeated = self.evex.decor.broadcast.filter(|&n| n > 0);
        match (source, &instr.operands[0]) {
            (Operand::Reg(r), _) => r.size,
            (Operand::Mem(Mem { size: Some(s), .. }), _) if *s >= 16 => *s,
            _ if let Some(n) = repeated => n * (self.evex.source / 8),
            (_, Operand::Reg(r)) if r.size == 32 && ratio == 2 => 64,
            _ => instr.src_size.unwrap_or(if ratio > 2 { 64 } else { 16 }),
        }
    }

    fn finish_scalar(&mut self, dst: RegRef, low: &[Value], rest: &[Value], bits: u8) {
        let mut words = low.to_vec();
        if bits == 16 {
            let kept = self.bin(BinOp::And, rest[0], Value::Imm(0xFFFF_0000));
            words = vec![self.bin(BinOp::Or, kept, low[0])];
        }
        words.extend_from_slice(&rest[words.len()..4]);
        self.finish(dst, &words, true);
    }

    fn fused_halves(
        &mut self,
        instr: &Instr,
        order: &str,
        neg: [u32; 2],
        scalar: bool,
    ) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        self.expect_operands(ops, &[3])?;
        let dst = self.vector_dst(&ops[0], instr.mnemonic)?;
        let size = if scalar { 16 } else { width(ops) };
        let read = if scalar { 2 } else { size };
        let whole = self.read_reg(
            match ops[0] {
                Operand::Reg(r) => r,
                _ => dst,
            },
            size,
        );
        let one = self.read(&ops[0], read)?;
        let two = self.read(&ops[1], read)?;
        let three = self.read(&ops[2], read)?;
        let sources: [&[Value]; 3] = match order {
            "132" => [&one, &three, &two],
            "213" => [&two, &one, &three],
            _ => [&two, &three, &one],
        };
        let imm = Some(neg[0] | neg[1] << 2);
        let lanes = if scalar { 1 } else { size as usize / 2 };
        let results = one.len();
        let words = self.lane_call("fma16", lanes, true, imm, &sources, results);
        if scalar {
            self.finish_scalar(dst, &words, &whole, 16);
        } else {
            self.finish(dst, &words, true);
        }
        Ok(())
    }

    fn move_word(&mut self, ops: &[Operand]) -> Result<(), Diagnostic> {
        self.expect_operands(ops, &[2])?;
        let word = self.read(&ops[1], 2)?[0];
        match ops[0] {
            Operand::Reg(r) if r.size >= 16 => {
                self.finish(r, &[word, ZERO, ZERO, ZERO], true);
                Ok(())
            }
            Operand::Reg(r) => {
                self.write_reg(RegRef { size: 4, ..r }, 4, &[word]);
                Ok(())
            }
            _ => self.write(&ops[0], 2, &[word]),
        }
    }

    fn move_scalar(&mut self, instr: &Instr, bits: u8) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        let size = bits / 8;
        self.evex.scalar = true;
        let mask = self.evex.decor.mask;
        self.expect_operands(ops, &[2, 3])?;
        if let (Operand::Mem(mem), 2) = (&ops[0], ops.len()) {
            let words = self.read(&ops[1], size)?;
            let on = match mask {
                Some(k) => self.bin(BinOp::And, k.low(), Value::Imm(1)),
                None => Value::Imm(1),
            };
            let (base, offset) = self.address(mem)?;
            self.store_lanes((base, offset), bits, (on, ZERO), &words, size);
            return Ok(());
        }
        let dst = self.vector_dst(&ops[0], instr.mnemonic)?;
        let low = self.read(&ops[ops.len() - 1], size)?;
        let rest = if ops.len() == 3 {
            self.read(&ops[1], 16)?
        } else {
            vec![ZERO; 4]
        };
        let mut words = low;
        if bits == 16 {
            let kept = self.bin(BinOp::And, rest[0], Value::Imm(0xFFFF_0000));
            words = vec![self.bin(BinOp::Or, kept, words[0])];
        }
        words.extend_from_slice(&rest[words.len()..4]);
        match mask {
            Some(k) => self.merge(dst, &words, k, bits),
            None => self.finish(dst, &words, true),
        }
        Ok(())
    }

    fn blend(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        self.expect_operands(ops, &[3])?;
        let dst = self.vector_dst(&ops[0], instr.mnemonic)?;
        let Some(mask) = self.evex.decor.mask else {
            let words = self.read(&ops[2], dst.size)?;
            self.finish(dst, &words, true);
            return Ok(());
        };
        let a = self.read(&ops[1], dst.size)?;
        let b = self.read(&ops[2], dst.size)?;
        let words = if self.evex.decor.zero {
            b
        } else {
            self.choose(mask, self.evex.source, &b, &a)
        };
        self.finish(dst, &words, true);
        // The mask has done its part, unless `{z}` still has to clear the lanes that are off.
        if self.evex.redirect && !self.evex.decor.zero {
            let Operand::Reg(real) = ops[0] else {
                return Ok(());
            };
            self.evex.redirect = false;
            self.finish(real, &words, true);
        }
        Ok(())
    }

    // The immediate is the result for each of the eight mixes of the three bits. As a sum of
    // products under xor, a word takes at most seven operations each way.
    fn ternary_logic(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        self.expect_operands(ops, &[4])?;
        let dst = self.vector_dst(&ops[0], instr.mnemonic)?;
        let imm = self.imm(ops.last(), 3)? as u32;
        let mut terms: Vec<u32> = (0..8).map(|i| imm >> i & 1).collect();
        for step in [1, 2, 4] {
            for i in 0..8 {
                if i & step != 0 {
                    terms[i] ^= terms[i ^ step];
                }
            }
        }
        let a = self.read(&ops[0], dst.size)?;
        let b = self.read(&ops[1], dst.size)?;
        let c = self.read(&ops[2], dst.size)?;
        let words: Vec<Value> = (0..a.len())
            .map(|i| {
                let mut sum = Value::Imm(if terms[0] == 1 { u32::MAX } else { 0 });
                for (n, _) in terms.iter().enumerate().skip(1).filter(|(_, t)| **t == 1) {
                    let mut product = None;
                    for (bit, word) in [(4, a[i]), (2, b[i]), (1, c[i])] {
                        if n & bit != 0 {
                            product = Some(match product {
                                Some(p) => self.bin(BinOp::And, p, word),
                                None => word,
                            });
                        }
                    }
                    if let Some(product) = product {
                        sum = if sum == ZERO {
                            product
                        } else {
                            self.bin(BinOp::Xor, sum, product)
                        };
                    }
                }
                sum
            })
            .collect();
        self.finish(dst, &words, true);
        Ok(())
    }
}
