//! A32 NEON, renamed to the A64 instruction that does the same and lowered by the A64 code.
//! `dN` is half of a 128-bit register here, so a write to it keeps the other half.

use lasm_ir::{Access, BinOp, Diagnostic, FloatOp, Op, Reg, Value};

use super::decode::Decoded;
use crate::a64::lower::float::NEON;
use crate::a64::lower::neon::{Shape, Source, whole};
use crate::a64::lower::ops::{Lowerer, Words, slot};
use crate::a64::parser::{Form, Offset, Operand, UPPER, Vreg};

type Result<T> = std::result::Result<T, Diagnostic>;

/// How an instruction's operands relate in size.
#[derive(Clone, Copy, PartialEq, Eq)]
enum Sizes {
    Same,
    /// A `q` result with lanes twice the type's, from `d` operands.
    Long,
    /// The same, but the first operand is as wide as the result.
    Wide,
    /// A `d` result with lanes half the type's, from a `q` operand.
    Narrow,
    /// Pairs added into lanes twice as wide.
    Pairs,
}

/// The mnemonics `Lowerer::vneon` takes; those VFP shares need a `d` or `q` operand.
pub(crate) const BASES: &[&str] = &[
    "vmax", "vmin", "vabd", "vaba", "vabdl", "vabal", "vceq", "vcgt", "vcge", "vclt", "vcle",
    "vacge", "vacgt", "vacle", "vaclt", "vtst", "vqadd", "vqsub", "vhadd", "vrhadd", "vhsub",
    "vshl", "vshr", "vrshr", "vsra", "vrsra", "vsli", "vsri", "vshll", "vshrn", "vrshrn", "vmovl",
    "vmovn", "vqmovn", "vqmovun", "vaddl", "vsubl", "vaddw", "vsubw", "vmull", "vmlal", "vmlsl",
    "vpadd", "vpmax", "vpmin", "vpaddl", "vpadal", "vbsl", "vbit", "vbif", "vcnt", "vclz", "vcls",
    "vrev16", "vrev32", "vrev64", "vext", "vdup", "vswp", "vtrn", "vzip", "vuzp", "vtbl", "vtbx",
    "vqdmulh", "vqrdmulh", "vqrdmlah", "vqrdmlsh", "vqdmull", "vqdmlal", "vqdmlsl", "vaddhn",
    "vsubhn", "vraddhn", "vrsubhn", "vqshl", "vqshlu", "vrshl", "vqrshl", "vqshrn", "vqshrun",
    "vqrshrn", "vqrshrun", "vqabs", "vqneg", "vrecpe", "vrsqrte", "vrecps", "vrsqrts", "vfmal",
    "vfmsl", "vld1", "vld2", "vld3", "vld4", "vst1", "vst2", "vst3", "vst4",
];

/// `v` as a `d` or `q` register split into `lane`-byte lanes.
pub(crate) fn arranged(v: Vreg, lane: u8) -> Option<Vreg> {
    match v.form {
        Form::Element(8, half) => Some(Vreg {
            n: if half == 1 { v.n | UPPER } else { v.n },
            form: Form::Lanes(8 / lane, lane),
        }),
        Form::Lanes(..) => Some(Vreg {
            n: v.n,
            form: Form::Lanes(16 / lane, lane),
        }),
        _ => None,
    }
}

/// Lane `index` of a `d` register.
pub(crate) fn element(v: Vreg, lane: u8, index: u8) -> Option<Vreg> {
    let Form::Element(8, half) = v.form else {
        return None;
    };
    (index * lane < 8).then_some(Vreg {
        n: v.n,
        form: Form::Element(lane, half * (8 / lane) + index),
    })
}

fn halves(v: Vreg) -> Vec<Vreg> {
    match v.form {
        Form::Lanes(..) => (0..2)
            .map(|half| Vreg {
                n: v.n,
                form: Form::Element(8, half),
            })
            .collect(),
        _ => vec![v],
    }
}

impl Lowerer<'_> {
    /// Whether a mnemonic VFP shares is the vector form: on `d` or `q` registers, without `.f64`.
    pub(crate) fn is_neon(&self, d: &Decoded, types: &[&str], ops: &[Operand]) -> bool {
        BASES.contains(&d.base)
            || !types.is_empty()
                && !types.contains(&"f64")
                && matches!(ops.first(), Some(Operand::Vector(v)) if v.bytes() >= 8)
    }

    pub(crate) fn vneon(&mut self, d: &Decoded, types: &[&str], ops: &[Operand]) -> Result<()> {
        self.a32_mode(|s| s.neon_renamed(d, types, ops))
    }

    /// Runs `f` with NEON's fixed rounding and flushing.
    pub(crate) fn a32_mode<T>(&mut self, f: impl FnOnce(&mut Self) -> T) -> T {
        self.float_mode = NEON;
        let r = f(self);
        self.float_mode = 0;
        r
    }

    fn neon_renamed(&mut self, d: &Decoded, types: &[&str], ops: &[Operand]) -> Result<()> {
        let base = d.base;
        let unsupported = |s: &Self| s.error(format!("`{}` is not supported yet", s.mnemonic()));
        if let Some(n) = (base.strip_prefix("vld")).or_else(|| base.strip_prefix("vst")) {
            let n = n.parse().map_err(|_| unsupported(self))?;
            return self.neon_structure(base.starts_with("vld"), n, types, ops);
        }
        // Bitwise instructions take any type or none.
        let kind = types.first().copied().unwrap_or("8");
        let digits = kind.trim_start_matches(|c: char| c.is_ascii_alphabetic());
        let class = &kind[..kind.len() - digits.len()];
        let lane = match digits {
            "8" => 1,
            "16" => 2,
            "32" => 4,
            "64" => 8,
            _ => return Err(unsupported(self)),
        };
        let polynomial = matches!((base, lane), ("vmul", 1) | ("vmull", 1 | 8));
        if class == "p" && !polynomial || class == "f" && !matches!(lane, 2 | 4) {
            return Err(unsupported(self));
        }
        match base {
            "vdup" => return self.neon_dup(lane, ops),
            "vfmal" | "vfmsl" if kind == "f16" => {
                return self.neon_multiply_add_halves(base == "vfmsl", ops);
            }
            "vswp" | "vtrn" | "vzip" | "vuzp" => return self.neon_exchange(base, lane, ops),
            _ => {}
        }
        let (name, sizes, swap) = match self.neon_name(base, class, types, ops) {
            Some(found) => found,
            None => return Err(unsupported(self)),
        };
        let whole_byte = matches!(base, "vbsl" | "vbit" | "vbif" | "vtbl" | "vtbx" | "vext");
        let (to, first, rest) = match sizes {
            Sizes::Same if whole_byte => (1, 1, 1),
            Sizes::Same => (lane, lane, lane),
            Sizes::Long if base == "vcvt" => (lane, lane / 2, lane / 2),
            Sizes::Long | Sizes::Pairs => (lane * 2, lane, lane),
            Sizes::Wide => (lane * 2, lane * 2, lane),
            // `vcvt.f16.f32` names its result's type first.
            Sizes::Narrow if base == "vcvt" => (lane, lane * 2, lane * 2),
            Sizes::Narrow => (lane / 2, lane, lane),
        };
        if to == 0 || to > 8 && class != "p" {
            return Err(unsupported(self));
        }
        // `vadd.i32 q0, q1` is `vadd.i32 q0, q0, q1`.
        let two = matches!(
            base,
            "vabs"
                | "vneg"
                | "vqabs"
                | "vqneg"
                | "vrecpe"
                | "vrsqrte"
                | "vcnt"
                | "vclz"
                | "vcls"
                | "vmovl"
                | "vmovn"
        ) || base.starts_with("vqmov")
            || base.starts_with("vrev")
            || base.starts_with("vrint")
            || base.starts_with("vcvt")
            || sizes == Sizes::Pairs;
        let mut ops = ops.to_vec();
        if ops.len() == if base == "vext" { 3 } else { 2 } && !two {
            ops.insert(1, ops[0].clone());
        }
        let mut full = None;
        for (i, op) in ops.iter_mut().enumerate() {
            let size = [to, first, rest][i.min(2)];
            *op = match &*op {
                Operand::Vector(v) => {
                    let v = arranged(*v, size)
                        .ok_or_else(|| self.error_at(i, "expected a `d` or `q` register"))?;
                    // What a `q` result's operand would measure if every size were the same.
                    let bytes = match (sizes, i) {
                        (Sizes::Long, 1..) | (Sizes::Wide, 2..) => v.bytes() * 2,
                        (Sizes::Narrow, 0) => v.bytes() * 2,
                        _ => v.bytes(),
                    };
                    let must = matches!(sizes, Sizes::Long | Sizes::Wide | Sizes::Narrow);
                    if (must && bytes != 16) || *full.get_or_insert(bytes) != bytes {
                        return Err(self.error_at(i, "the register has the wrong size"));
                    }
                    Operand::Vector(v)
                }
                Operand::Lane(v, index) => Operand::Vector(
                    element(*v, size, *index)
                        .ok_or_else(|| self.error_at(i, "the lane is past the register"))?,
                ),
                Operand::List(regs) => Operand::List(
                    (regs.iter().flat_map(|v| halves(*v)))
                        .map(|v| {
                            arranged(v, 1).ok_or_else(|| self.error_at(i, "expected `d` registers"))
                        })
                        .collect::<Result<_>>()?,
                ),
                other => other.clone(),
            };
        }
        if swap {
            self.count(&ops, &[3])?;
            ops.swap(1, 2);
        }
        match base {
            "vext" => {
                self.count(&ops, &[4])?;
                let bytes = match full {
                    Some(b) => b as i64,
                    None => return Err(unsupported(self)),
                };
                let n = self.int(&ops, 3, 0, bytes / lane as i64 - 1)?;
                ops[3] = Operand::Imm(n * lane as i64);
            }
            "vmla" | "vmls" if class == "f" => return self.neon_multiply_add(base, &ops),
            // `vshll.i8 q0, d0, #8` is A64's `shll`, one past what `ushll` takes.
            "vshll" if ops.get(2) == Some(&Operand::Imm(8 * lane as i64)) => {
                ops[2] = Operand::Imm(8 * lane as i64 - 1);
                self.neon("ushll", &ops)?;
                ops[2] = Operand::Imm(1);
                ops[1] = ops[0].clone();
                self.neon("shl", &ops)?;
                return Ok(());
            }
            _ => {}
        }
        if self.extension(&name, &ops)? || self.neon(&name, &ops)? {
            Ok(())
        } else {
            Err(unsupported(self))
        }
    }

    // The A64 mnemonic, how the operands relate, and whether the two sources trade places.
    fn neon_name(
        &self,
        base: &str,
        class: &str,
        types: &[&str],
        ops: &[Operand],
    ) -> Option<(String, Sizes, bool)> {
        use Sizes::*;
        let float = class == "f";
        let u = class == "u";
        let sign = if u { "u" } else { "s" };
        let immediate = matches!(ops.last(), Some(Operand::Imm(_)));
        let plain = |name: &str| Some((name.to_string(), Same, false));
        // `add` or `fadd`, and `smax`, `umax` or `fmax`.
        let either = |name: &str| plain(&format!("{}{name}", if float { "f" } else { "" }));
        let typed = |name: &str| plain(&format!("{}{name}", if float { "f" } else { sign }));
        let signed = |name: &str, sizes| match class {
            "s" | "u" => Some((format!("{sign}{name}"), sizes, false)),
            _ => None,
        };
        match base {
            "vmul" if class == "p" => plain("pmul"),
            "vmull" if class == "p" => Some(("pmull".into(), Long, false)),
            "vqdmulh" | "vqrdmulh" | "vqrdmlah" | "vqrdmlsh" | "vqabs" | "vqneg"
                if class == "s" =>
            {
                plain(&format!("s{}", &base[1..]))
            }
            "vqdmull" | "vqdmlal" | "vqdmlsl" if class == "s" => {
                Some((format!("s{}", &base[1..]), Long, false))
            }
            "vaddhn" | "vsubhn" | "vraddhn" | "vrsubhn" => Some((base[1..].into(), Narrow, false)),
            "vqshl" | "vrshl" | "vqrshl" => signed(&base[1..], Same),
            "vqshlu" if class == "s" => plain("sqshlu"),
            "vqshrn" | "vqrshrn" => signed(&base[1..], Narrow),
            "vqshrun" | "vqrshrun" if class == "s" => {
                Some((format!("s{}", &base[1..]), Narrow, false))
            }
            "vrecpe" | "vrsqrte" => typed(&base[1..]),
            "vrecps" | "vrsqrts" if float => either(&base[1..]),
            "vadd" | "vsub" | "vmul" | "vmla" | "vmls" | "vabs" | "vneg" => either(&base[1..]),
            "vfma" if float => plain("fmla"),
            "vfms" if float => plain("fmls"),
            "vmax" | "vmin" | "vabd" => typed(&base[1..]),
            "vmaxnm" | "vminnm" if float => either(&base[1..]),
            "vaba" => signed("aba", Same),
            "vceq" => either("cmeq"),
            "vcgt" | "vcge" | "vclt" | "vcle" => {
                // Against `#0` A64 has every comparison; between registers, only the greater ones.
                let zero = matches!(ops.last(), Some(Operand::Imm(_) | Operand::Float(_)));
                let swap = !zero && matches!(base, "vclt" | "vcle");
                let name = match (base, zero) {
                    ("vclt", true) => "cmlt",
                    ("vcle", true) => "cmle",
                    ("vcgt" | "vclt", _) if u => "cmhi",
                    ("vcgt" | "vclt", _) => "cmgt",
                    _ if u => "cmhs",
                    _ => "cmge",
                };
                let (name, sizes, _) = either(name)?;
                Some((name, sizes, swap))
            }
            "vacge" | "vacgt" | "vacle" | "vaclt" if float => {
                let name = if base.ends_with('e') {
                    "facge"
                } else {
                    "facgt"
                };
                Some((name.into(), Same, base.contains("cl")))
            }
            "vtst" => plain("cmtst"),
            "vqadd" | "vqsub" => signed(&base[1..], Same),
            "vhadd" | "vhsub" => signed(&base[1..], Same),
            "vrhadd" => signed("rhadd", Same),
            "vpadd" => either("addp"),
            "vpmax" => typed("maxp"),
            "vpmin" => typed("minp"),
            "vpaddl" => signed("addlp", Pairs),
            "vpadal" => signed("adalp", Pairs),
            "vshl" if immediate => plain("shl"),
            "vshl" => signed("shl", Same),
            "vshr" => signed("shr", Same),
            "vrshr" => signed("rshr", Same),
            "vsra" => signed("sra", Same),
            "vrsra" => signed("rsra", Same),
            "vsli" | "vsri" | "vbsl" | "vbit" | "vbif" | "vtbl" | "vtbx" | "vext" | "vcnt"
            | "vrev16" | "vrev32" | "vrev64" | "vclz" | "vcls" => plain(&base[1..]),
            "vshll" => Some((format!("{sign}shll"), Long, false)),
            "vmovl" => signed("xtl", Long),
            "vaddl" | "vsubl" | "vmull" | "vmlal" | "vmlsl" | "vabdl" | "vabal" => {
                signed(&base[1..], Long)
            }
            "vaddw" | "vsubw" => signed(&base[1..], Wide),
            "vmovn" => Some(("xtn".into(), Narrow, false)),
            "vshrn" | "vrshrn" => Some((base[1..].into(), Narrow, false)),
            "vqmovn" => signed("qxtn", Narrow),
            "vqmovun" if class == "s" => Some(("sqxtun".into(), Narrow, false)),
            "vrintx" if float => plain("frintx"),
            "vrintn" | "vrinta" | "vrintm" | "vrintp" | "vrintz" if float => either(&base[1..]),
            "vcvt" | "vcvta" | "vcvtn" | "vcvtm" | "vcvtp" => match types {
                ["f16", "f32"] if base == "vcvt" => Some(("fcvtn".into(), Narrow, false)),
                ["bf16", "f32"] if base == "vcvt" => Some(("bfcvtn".into(), Narrow, false)),
                ["f32", "f16"] if base == "vcvt" => Some(("fcvtl".into(), Long, false)),
                ["f32", from @ ("s32" | "u32")] | ["f16", from @ ("s16" | "u16")]
                    if base == "vcvt" =>
                {
                    plain(&format!("{}cvtf", &from[..1]))
                }
                [to @ ("s32" | "u32"), "f32"] | [to @ ("s16" | "u16"), "f16"] => {
                    let mode = base.strip_prefix("vcvt").filter(|m| !m.is_empty());
                    plain(&format!("fcvt{}{}", mode.unwrap_or("z"), &to[..1]))
                }
                _ => None,
            },
            _ => None,
        }
    }

    // NEON's `vmla.f32` rounds the product, unlike A64's `fmla`.
    fn neon_multiply_add(&mut self, base: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[3])?;
        let (d, shape) = self.arranged(ops, 0)?;
        let a = self.operand(ops, 1, shape)?;
        let b = self.operand(ops, 2, shape)?;
        let acc = Source::Lanes(whole(d));
        let op = if base == "vmla" {
            FloatOp::Add
        } else {
            FloatOp::Sub
        };
        let r = self.build(shape, |s, k| {
            let x = s.lane(&a, shape.lane, k, false);
            let y = s.lane(&b, shape.lane, k, false);
            let z = s.lane(&acc, shape.lane, k, false);
            let bits = shape.bits() as u8;
            let p = s.fop(FloatOp::Mul, bits, [x, y].concat(), None);
            s.fop(op, bits, [z, p].concat(), None)
        });
        self.write_vector(d, &r);
        Ok(())
    }

    // `vfmal.f16 q0, d2, d4` or `vfmal.f16 d0, s2, s5[1]`.
    fn neon_multiply_add_halves(&mut self, minus: bool, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[3])?;
        let d = self.neon_register(ops, 0, 4)?;
        let from = d.bytes() / 2;
        let mut lanes = Vec::new();
        for k in 0..from / 2 {
            for i in [1, 2] {
                let (v, k) = match ops[i] {
                    Operand::Vector(v) => (v, k),
                    Operand::Lane(v, index) if i == 2 && 2 * index < from => (v, index),
                    _ => return Err(self.error_at(i, "expected a register")),
                };
                match v.form {
                    Form::Element(bytes, at) if bytes == from => lanes.push(Vreg {
                        n: v.n,
                        form: Form::Element(2, at * (bytes / 2) + k),
                    }),
                    _ => return Err(self.error_at(i, "the register has the wrong size")),
                }
            }
        }
        let acc = Source::Lanes(whole(d));
        let shape = Shape {
            count: from / 2,
            lane: 4,
        };
        let r = self.build(shape, |s, k| {
            let x = s.read_vector(lanes[2 * k as usize]);
            let y = s.read_vector(lanes[2 * k as usize + 1]);
            let z = s.lane(&acc, 4, k, false);
            s.multiply_add_halves(x, y, z, minus)
        });
        self.write_vector(d, &r);
        Ok(())
    }

    fn neon_register(&self, ops: &[Operand], i: usize, lane: u8) -> Result<Vreg> {
        match ops.get(i) {
            Some(Operand::Vector(v)) => arranged(*v, lane),
            _ => None,
        }
        .ok_or_else(|| self.error_at(i, "expected a `d` or `q` register"))
    }

    fn neon_dup(&mut self, lane: u8, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2])?;
        let d = self.neon_register(ops, 0, lane)?;
        let value = match &ops[1] {
            Operand::Reg(g) => self.read(*g),
            Operand::Lane(v, index) => {
                let e = element(*v, lane, *index)
                    .ok_or_else(|| self.error_at(1, "the lane is past the register"))?;
                self.read_vector(e)
            }
            _ => return Err(self.error_at(1, "expected a register or a lane")),
        };
        let words = self.replicate(&value, lane, d.bytes());
        self.write_vector(d, &words);
        Ok(())
    }

    // Instructions that write both their registers.
    fn neon_exchange(&mut self, base: &str, lane: u8, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2])?;
        let d = self.neon_register(ops, 0, lane)?;
        let m = self.neon_register(ops, 1, lane)?;
        if d.bytes() != m.bytes() {
            return Err(self.error_at(1, "the register has the wrong size"));
        }
        let count = d.bytes() / lane;
        let half = count / 2;
        let (a, b) = (Source::Lanes(whole(d)), Source::Lanes(whole(m)));
        let shape = Shape { count, lane };
        let mut results = Vec::new();
        for second in 0..2 {
            results.push(self.build(shape, |s, k| {
                let (from_b, i) = match base {
                    "vswp" => (second == 0, k),
                    "vtrn" => (k % 2 == 1, k - k % 2 + second),
                    "vzip" => (k % 2 == 1, second * half + k / 2),
                    _ => (k >= half, 2 * (k % half) + second),
                };
                s.lane(if from_b { &b } else { &a }, lane, i, false)
            }));
        }
        self.write_vector(d, &results[0]);
        self.write_vector(m, &results[1]);
        Ok(())
    }

    // `vld1`-`vld4` and `vst1`-`vst4` on whole registers, one lane, or every lane (`d0[]`).
    fn neon_structure(&mut self, load: bool, n: u8, types: &[&str], ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2, 3])?;
        let lane: u8 = match types
            .first()
            .map(|t| t.trim_start_matches(|c: char| !c.is_ascii_digit()))
        {
            Some("8") => 1,
            Some("16") => 2,
            Some("32") => 4,
            Some("64") if n == 1 => 8,
            _ => return Err(self.error("expected a lane size of 8, 16 or 32")),
        };
        let (regs, index) = match ops.first() {
            Some(Operand::List(regs)) => (regs.iter().flat_map(|v| halves(*v)).collect(), None),
            Some(Operand::LaneList(regs, index)) => (regs.clone(), Some(*index)),
            _ => return Err(self.error_at(0, "expected a register list such as `{d0, d1}`")),
        };
        let regs: Vec<Vreg> = regs;
        let whole_d = |v: &Vreg| matches!(v.form, Form::Element(8, _));
        let fits = match (index, n) {
            (None, 1) => (1..=4).contains(&regs.len()),
            (None, 2) => matches!(regs.len(), 2 | 4),
            (Some(None), 1) => matches!(regs.len(), 1 | 2),
            _ => regs.len() == n as usize,
        };
        if !fits || !regs.iter().all(whole_d) {
            return Err(self.error_at(0, "the register list doesn't fit this instruction"));
        }
        let (base_gpr, pre) = match ops.get(1) {
            Some(Operand::Mem {
                base,
                offset: Offset::Imm(0) | Offset::Aligned(_),
                pre,
            }) => (*base, *pre),
            _ => return Err(self.error_at(1, "expected an address such as `[r0]`")),
        };
        let base = slot(base_gpr).ok_or_else(|| self.error_at(1, "`pc` cannot be used here"))?;
        let size = match index {
            None => 8 * regs.len() as u32,
            Some(_) => n as u32 * lane as u32,
        };
        let step = match ops.get(2) {
            Some(Operand::Reg(g)) => Some(self.read(*g)[0]),
            Some(_) => return Err(self.error_at(2, "expected a register")),
            None => pre.then_some(Value::Imm(size)),
        };
        self.access = Some(Access {
            base: Some(base),
            index: None,
            offset: 0,
        });
        match index {
            None if n == 1 => self.move_words(load, &regs, base, 0),
            None => self.neon_interleaved(load, n, lane, &regs, base),
            Some(Some(index)) => {
                for (r, v) in regs.iter().enumerate() {
                    let e = element(*v, lane, index)
                        .ok_or_else(|| self.error_at(0, "the lane is past the register"))?;
                    let at = r as i32 * lane as i32;
                    if load {
                        let words = self.load_lane(base, at, lane);
                        self.write_vector(e, &words);
                    } else {
                        let words = self.read_vector(e);
                        self.store_lane(base, at, lane, &words);
                    }
                }
            }
            Some(None) if load => {
                let values: Vec<Words> = (0..n as i32)
                    .map(|r| self.load_lane(base, r * lane as i32, lane))
                    .collect();
                for (r, v) in regs.iter().enumerate() {
                    let words = self.replicate(&values[r % n as usize], lane, 8);
                    self.write_vector(*v, &words);
                }
            }
            Some(None) => return Err(self.error_at(0, "a store needs a lane number")),
        }
        if let Some(step) = step {
            let new = self.bin(BinOp::Add, Value::Reg(base), step);
            self.write(base_gpr, &[new]);
        }
        Ok(())
    }

    fn neon_interleaved(&mut self, load: bool, n: u8, lane: u8, regs: &[Vreg], base: Reg) {
        // `vld2 {d0-d3}` fills d0 and d2, then d1 and d3.
        let groups = regs.len() as u8 / n;
        let count = 8 / lane;
        if load {
            let words = 2 * regs.len() as i32;
            let loaded = (0..words).map(|w| self.load_word(base, 4 * w, 4)).collect();
            let memory = Source::Lanes(loaded);
            let mut results = Vec::new();
            for r in 0..regs.len() as u8 {
                let (group, member) = (r % groups, r / groups);
                results.push(self.build(Shape { count, lane }, |s, k| {
                    s.lane(&memory, lane, (group * count + k) * n + member, false)
                }));
            }
            for (v, words) in regs.iter().zip(results) {
                self.write_vector(*v, &words);
            }
            return;
        }
        let sources: Vec<Source> = (regs.iter())
            .map(|v| Source::Lanes(self.read_vector(*v)))
            .collect();
        let all = Shape {
            count: count * regs.len() as u8,
            lane,
        };
        let words = self.build(all, |s, k| {
            let (at, member) = (k / n, k % n);
            let r = at / count + member * groups;
            s.lane(&sources[r as usize], lane, at % count, false)
        });
        for (w, &src) in words.iter().enumerate() {
            self.push(Op::Store {
                src,
                base,
                offset: 4 * w as i32,
                size: 4,
            });
        }
    }
}
