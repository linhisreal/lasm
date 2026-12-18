use lasm_ir::Diagnostic;

use super::names;
use crate::lower::{Instr, Lowerer, is_vector};
use crate::parser::{Decor, Mem, Operand, is_mask};
use crate::simd::{Shape, entry};
use crate::sse::names::{MOVES, arithmetic, fused};

const ONLY_AVX: &[&str] = &[
    "addsubps",
    "addsubpd",
    "aesimc",
    "aeskeygenassist",
    "blendpd",
    "blendps",
    "blendvpd",
    "blendvps",
    "broadcastf128",
    "broadcasti128",
    "dppd",
    "dpps",
    "extractf128",
    "extracti128",
    "haddpd",
    "haddps",
    "hsubpd",
    "hsubps",
    "insertf128",
    "inserti128",
    "lddqu",
    "maskmovpd",
    "maskmovps",
    "movdqa",
    "movdqu",
    "movmskpd",
    "movmskps",
    "mpsadbw",
    "pand",
    "pandn",
    "pblendd",
    "pblendvb",
    "pblendw",
    "pcmpestri",
    "pcmpestrm",
    "pcmpistri",
    "pcmpistrm",
    "perm2f128",
    "perm2i128",
    "phaddd",
    "phaddsw",
    "phaddw",
    "phminposuw",
    "phsubd",
    "phsubsw",
    "phsubw",
    "pmaskmovd",
    "pmaskmovq",
    "pmovmskb",
    "por",
    "psignb",
    "psignd",
    "psignw",
    "ptest",
    "pxor",
    "rcpps",
    "rcpss",
    "roundpd",
    "roundps",
    "roundsd",
    "roundss",
    "rsqrtps",
    "rsqrtss",
    "testpd",
    "testps",
];

#[derive(PartialEq)]
enum Rounding {
    None,
    Quiet,
    Full,
}

fn rounding(name: &str, scalar: bool) -> Rounding {
    let stem = name.get(..name.len().saturating_sub(2)).unwrap_or("");
    let halves = arithmetic(name).is_some() || name.ends_with('h');
    match stem {
        "add" | "sub" | "mul" | "div" | "sqrt" if halves => Rounding::Full,
        "scalef" | "fmulc" | "fcmulc" | "fmaddc" | "fcmaddc" => Rounding::Full,
        "min" | "max" if halves => Rounding::Quiet,
        "rcp28" | "rsqrt28" | "exp2" | "getexp" | "getmant" | "rndscale" | "reduce" | "range"
        | "fixupimm" | "comi" | "ucomi" => Rounding::Quiet,
        _ if fused(name).is_some() || names::fused_half(name).is_some() => Rounding::Full,
        _ if names::float_compare(name).is_some() => Rounding::Quiet,
        _ if name.starts_with("cvtt") => Rounding::Quiet,
        _ if name.contains("bf16") => Rounding::None,
        _ => match name.strip_prefix("cvt") {
            None | Some("dq2pd" | "udq2pd" | "si2sdl" | "usi2sdl") => Rounding::None,
            Some(
                "ps2pd" | "ph2ps" | "ps2ph" | "ph2psx" | "ph2pd" | "ss2sd" | "sh2ss" | "sh2sd",
            ) => Rounding::Quiet,
            Some(_) if scalar || name.contains('2') => Rounding::Full,
            _ => Rounding::None,
        },
    }
}

/// `extracti32x4`: the bytes of the part, for names with one.
fn part(name: &str) -> Option<u8> {
    let (lanes, count) = name.rsplit_once('x').and_then(|(stem, count)| {
        let bits: u8 = stem.get(stem.len().checked_sub(2)?..)?.parse().ok()?;
        Some((bits, count.parse::<u8>().ok()?))
    })?;
    Some(lanes / 8 * count)
}

fn repeats(name: &str, bits: u8, ops: &[Operand]) -> bool {
    let counted = entry(name).is_some_and(|e| e.shape == Shape::Shift)
        && !matches!(ops.last(), Some(Operand::Imm(_)));
    let whole = MOVES.contains(&name)
        || part(name).is_some_and(|_| !name.starts_with("shuf"))
        || counted
        || [
            "movdq",
            "movs",
            "movd",
            "aes",
            "pclmul",
            "pmov",
            "broadcast",
            "pbroadcast",
            "compress",
            "expand",
            "pcompress",
            "pexpand",
        ]
        .iter()
        .any(|start| name.starts_with(start))
        || matches!(
            name,
            "cvtph2ps" | "cvtps2ph" | "pmaddwd" | "punpcklwd" | "punpckhwd"
        );
    let halves = name.starts_with("cvt") || name.starts_with("fpclass") || name.ends_with("ph");
    !whole && (bits >= 32 || bits == 16 && halves)
}

/// What the checks ask about an instruction.
struct Form<'a> {
    name: &'a str,
    ops: &'a [Operand],
    /// The width of a source element.
    bits: u8,
    decor: Decor,
    scalar: bool,
    to_general: bool,
    to_mask: bool,
    to_memory: bool,
    src_size: Option<u8>,
    /// The bytes a repeated element of memory fills.
    repeated: Option<usize>,
    /// The bytes of the widest operand.
    widest: usize,
    /// The last operand that isn't an immediate.
    last: usize,
}

impl<'a> Form<'a> {
    fn new(instr: &Instr<'a>, name: &'a str, decor: Decor) -> Self {
        let ops = instr.operands;
        let bits = names::source(name);
        let to_general = name.starts_with("cvt") && (name.ends_with("si") && name.contains('2'));
        let sizes = ops.iter().filter_map(|op| match op {
            Operand::Reg(r) if is_vector(op) => Some(r.size as usize),
            _ => None,
        });
        let repeated = (decor.broadcast.filter(|&n| n > 0)).map(|n| n as usize * bits as usize / 8);
        let named = ops.iter().find_map(|op| match op {
            Operand::Mem(mem) => repeated.or(mem.size.or(instr.src_size).map(usize::from)),
            _ => None,
        });
        let widest = (sizes.max()).unwrap_or(named.unwrap_or(16));
        let last = ops.len() - 1;
        let last = last - matches!(ops[last], Operand::Imm(_)) as usize;
        Self {
            name,
            ops,
            bits,
            decor,
            scalar: to_general || names::scalar(name),
            to_general,
            to_mask: matches!(&ops[0], Operand::Reg(r) if is_mask(*r)),
            to_memory: matches!(&ops[0], Operand::Mem(_)),
            src_size: instr.src_size,
            repeated,
            widest,
            last,
        }
    }

    /// The bits of an element written and read, for instructions that change the size.
    fn ratio(&self) -> Option<(u8, u8)> {
        let &Form { name, bits, .. } = self;
        match names::narrow(name) {
            Some((from, to, _)) => Some((to, from)),
            None if name.starts_with("pmovzx") || name.starts_with("pmovsx") => {
                Some((names::masked(name), bits))
            }
            None if name == "cvtne2ps2bf16" => None,
            None if name.starts_with("cvt") => Some((names::masked(name), bits)),
            None => None,
        }
    }
}

impl Lowerer<'_> {
    fn sized(&self, ops: &[Operand], i: usize, bytes: usize) -> Result<(), Diagnostic> {
        let fine = match &ops[i] {
            Operand::Reg(r) => r.size as usize == bytes.max(16) && !is_mask(*r),
            Operand::Mem(Mem { size: Some(s), .. }) => *s as usize == bytes,
            _ => true,
        };
        if fine {
            return Ok(());
        }
        let what = match (&ops[i], bytes) {
            (Operand::Reg(_), 32) => "a ymm register",
            (Operand::Reg(_), 64) => "a zmm register",
            (Operand::Reg(_), _) => "an xmm register",
            _ => return Err(self.error_at(i, format!("this operand must be {bytes} bytes"))),
        };
        Err(self.error_at(i, format!("this operand must be {what}")))
    }

    /// The same for the AVX instructions that share their names with AVX-512's.
    pub(crate) fn check_avx(&self, instr: &Instr) -> Result<(), Diagnostic> {
        let Some((name, _, sized)) = crate::sse::names::base(instr.mnemonic) else {
            return Ok(());
        };
        let known = instr.mnemonic.starts_with('v') && !ONLY_AVX.contains(&name);
        if !known || instr.operands.is_empty() || name.contains("gather") {
            return Ok(());
        }
        let instr = &Instr {
            src_size: sized.or(instr.src_size),
            ..*instr
        };
        self.check_form(instr, name)
    }

    /// Refuses the sizes and extras that no encoding has.
    pub(super) fn check_form(&self, instr: &Instr, name: &str) -> Result<(), Diagnostic> {
        if instr.operands.len() < 2 {
            if name.ends_with("mxcsr") {
                return Ok(());
            }
            return Err(self.error(format!("`v{name}` needs more operands")));
        }
        let form = &Form::new(instr, name, self.evex.decor);
        self.check_extras(form)?;
        if form.scalar {
            return self.check_scalar(form);
        }
        if name.contains("gather") || name.contains("scatter") {
            return self.check_gather(instr, name);
        }
        if let Some(bytes) = part(name).filter(|_| !name.starts_with("shuf")) {
            return self.check_part(form, bytes as usize);
        }
        if name.starts_with("broadcast") || name.starts_with("pbroadcast") {
            return self.check_broadcast(form);
        }
        if let Some((to, from)) = form.ratio() {
            return self.check_resize(form, to as usize, from as usize);
        }
        self.check_whole(form)
    }

    /// Masks, rounding and repeated elements where no encoding takes them.
    fn check_extras(&self, form: &Form) -> Result<(), Diagnostic> {
        let &Form {
            name,
            ops,
            bits,
            decor,
            scalar,
            to_general,
            to_mask,
            to_memory,
            widest,
            ..
        } = form;
        if ONLY_AVX.contains(&name) || (to_mask && name.starts_with("movdq")) {
            return Err(self.error(format!("`v{name}` has no AVX-512 form")));
        }
        let whole = [
            "comi",
            "ucomi",
            "cvtsi2",
            "cvtusi2",
            "pbroadcastm",
            "pmovm2",
        ];
        if decor.mask.is_some()
            && (to_general
                || (name.starts_with("pmov") && name.ends_with("2m"))
                || whole.iter().any(|start| name.starts_with(start)))
        {
            return Err(self.error(format!("`v{name}` takes no mask")));
        }
        if decor.zero && (decor.mask.is_none() || to_mask || to_memory) {
            return Err(self.error("`{z}` needs a mask and a vector register to write"));
        }
        let only_zmm = ["rcp28p", "rsqrt28p", "exp2p"];
        if only_zmm.iter().any(|start| name.starts_with(start)) && widest != 64 {
            return Err(self.error(format!("`v{name}` only takes zmm registers")));
        }
        if decor.sae {
            let allowed = rounding(name, scalar);
            let short = |op: &Operand| matches!(op, Operand::Reg(r) if r.size == 4);
            let exact = name.ends_with("si2sd") && ops.last().is_some_and(short);
            let has_memory = ops.iter().any(|op| matches!(op, Operand::Mem(_)));
            if allowed == Rounding::None
                || exact
                || (decor.rounding.is_some() != (allowed == Rounding::Full))
                || has_memory
                || !(scalar || widest == 64)
            {
                return Err(self.error("this instruction doesn't take that rounding mode here"));
            }
        }
        if decor.broadcast.is_some() && (scalar || !repeats(name, bits, ops)) {
            return Err(self.error(format!("`v{name}` can't repeat an element of memory")));
        }
        Ok(())
    }

    /// What a memory operand may be called: the whole source, or the element it repeats.
    fn check_source(&self, form: &Form, i: usize, bytes: usize) -> Result<(), Diagnostic> {
        let &Form {
            ops,
            bits,
            decor,
            repeated,
            ..
        } = form;
        match &ops[i] {
            Operand::Mem(mem) if decor.broadcast.is_some() => {
                if repeated.is_some_and(|total| total != bytes)
                    || mem.size.is_some_and(|s| s != bits / 8)
                {
                    let n = bytes / (bits as usize / 8);
                    return Err(self.error_at(i, format!("this must be `{{1to{n}}}`")));
                }
                Ok(())
            }
            _ => self.sized(ops, i, bytes),
        }
    }

    fn check_scalar(&self, form: &Form) -> Result<(), Diagnostic> {
        let &Form {
            name,
            ops,
            bits,
            to_general,
            to_mask,
            last,
            ..
        } = form;
        let from_general = name.starts_with("cvt") && name.contains("si2");
        for (i, op) in ops.iter().enumerate().take(last + 1) {
            let general = (i == 0 && to_general) || (i == last && from_general);
            match op {
                Operand::Reg(r)
                    if general && r.size != 4 && r.size != 8 || general && is_mask(*r) =>
                {
                    return Err(self.error_at(i, "this must be a 32 or 64-bit register"));
                }
                Operand::Mem(Mem { size: Some(s), .. }) if general && !matches!(s, 4 | 8) => {
                    return Err(self.error_at(i, "this operand must be 4 or 8 bytes"));
                }
                _ if general || (i == 0 && to_mask) => {}
                Operand::Reg(_) => self.sized(ops, i, 16)?,
                _ => self.sized(ops, i, bits as usize / 8)?,
            }
        }
        Ok(())
    }

    /// Instructions that move a 128 or 256-bit part of a vector.
    fn check_part(&self, form: &Form, bytes: usize) -> Result<(), Diagnostic> {
        let &Form {
            name,
            ops,
            to_memory,
            widest,
            last,
            ..
        } = form;
        if name.starts_with("extract") {
            self.sized(ops, 0, bytes)?;
        } else {
            self.sized(ops, last, bytes)?;
        }
        let fine = if name.starts_with("insert") {
            self.sized(ops, 1, widest)?;
            self.sized(ops, 0, widest)?;
            widest > bytes
        } else {
            widest > bytes && (to_memory || !name.contains("broadcast") || is_vector(&ops[0]))
        };
        let pair = name.ends_with("32x2");
        let register = name.starts_with("broadcast") && !pair && is_vector(&ops[last]);
        if !fine || register || (name == "broadcastf32x2" && widest == 16) {
            return Err(self.error(format!("`v{name}` has no form with these operands")));
        }
        Ok(())
    }

    fn check_broadcast(&self, form: &Form) -> Result<(), Diagnostic> {
        let &Form {
            name,
            ops,
            bits,
            last,
            ..
        } = form;
        if is_vector(&ops[last]) || name.starts_with('b') && matches!(ops[last], Operand::Reg(_)) {
            self.sized(ops, last, 16)?;
        }
        let general = matches!(ops[last], Operand::Reg(r) if r.size < 16 && !is_mask(r));
        let bytes = if bits == 64 { 8 } else { 4 };
        let element = bits as usize / 8;
        match ops[last] {
            Operand::Mem(Mem { size: Some(s), .. }) if s as usize != element => {
                return Err(self.error_at(last, format!("this operand must be {element} bytes")));
            }
            Operand::Reg(r) if is_mask(r) && !name.starts_with("pbroadcastm") => {
                return Err(self.error_at(last, "this can't be a mask register"));
            }
            _ => {}
        }
        if general && !matches!(ops[last], Operand::Reg(r) if r.size == bytes) {
            return Err(self.error_at(last, format!("this must be a {}-bit register", bytes * 8)));
        }
        if name == "broadcastsd" && matches!(ops[0], Operand::Reg(r) if r.size == 16) {
            return Err(self.error_at(0, "`vbroadcastsd` writes a ymm or zmm register"));
        }
        Ok(())
    }

    /// Conversions between elements of `from` and `to` bits.
    fn check_resize(&self, form: &Form, to: usize, from: usize) -> Result<(), Diagnostic> {
        let &Form {
            ops,
            to_memory,
            repeated,
            widest,
            ..
        } = form;
        if from > to {
            let whole = match &ops[1] {
                Operand::Reg(_) => widest,
                Operand::Mem(mem) => (repeated.or(mem.size.or(form.src_size).map(usize::from)))
                    .unwrap_or(widest * from / to),
                _ => return Ok(()),
            };
            if to_memory && matches!(ops[1], Operand::Reg(_)) || !to_memory {
                self.sized(ops, 0, whole * to / from)?;
            }
            return self.check_source(form, 1, whole);
        }
        let whole = match &ops[0] {
            Operand::Reg(r) => r.size as usize,
            _ => widest,
        };
        self.sized(ops, 0, whole)?;
        self.check_source(form, 1, whole * from / to)
    }

    fn check_whole(&self, form: &Form) -> Result<(), Diagnostic> {
        let &Form {
            name,
            ops,
            to_mask,
            repeated,
            widest,
            last,
            ..
        } = form;
        let shift = name == "psraq" || entry(name).is_some_and(|e| e.shape == Shape::Shift);
        if shift && last == 2 {
            self.sized(ops, 0, widest)?;
            self.sized(ops, 1, widest)?;
            return self.sized(ops, 2, 16);
        }
        let shuffles = name.starts_with("shuff") || name.starts_with("shufi");
        if widest == 16 && (shuffles || matches!(name, "permd" | "permq" | "permps" | "permpd")) {
            return Err(self.error(format!("`v{name}` has no xmm form")));
        }
        let single = matches!(name, "movd" | "movq" | "movw")
            || name.starts_with("pextr")
            || name.starts_with("pinsr")
            || matches!(name, "extractps" | "insertps")
            || name.starts_with("movh")
            || name.starts_with("movl");
        if single {
            for i in 0..=last {
                if is_vector(&ops[i]) {
                    self.sized(ops, i, 16)?;
                }
            }
            return Ok(());
        }
        if repeated.is_some_and(|total| !matches!(total, 16 | 32 | 64)) {
            return Err(self.error("this repeats an element a number of times no vector has"));
        }
        let from_mask = name.starts_with("pmovm2") || name.starts_with("pbroadcastm");
        for i in to_mask as usize..=last {
            if !(from_mask && i == 1) {
                self.check_source(form, i, widest)?;
            }
        }
        Ok(())
    }

    fn check_gather(&self, instr: &Instr, name: &str) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        let (data, memory) = if name.contains("gather") {
            (0, 1)
        } else {
            (1, 0)
        };
        let (Some(Operand::Mem(mem)), Some(Operand::Reg(r))) = (ops.get(memory), ops.get(data))
        else {
            return Ok(());
        };
        let Some(index) = mem.index.filter(|i| i.size >= 16) else {
            return Ok(());
        };
        let kind = &name.as_bytes()[name.len() - 2..];
        // `gatherdps` names the index before a two-letter type, `pgatherdq` before one letter.
        let (from, wide) = match name.starts_with('p') {
            true => (kind[0], kind[1] == b'q'),
            false => (name.as_bytes()[name.len() - 3], kind[1] == b'd'),
        };
        let (index_bits, bits) = (
            if from == b'q' { 64 } else { 32 },
            if wide { 64 } else { 32 },
        );
        let lanes = (r.size as usize * 8 / bits).min(index.size as usize * 8 / index_bits);
        let fits = |size: u8, bits: usize| size as usize == (lanes * bits / 8).max(16);
        if !fits(r.size, bits) || !fits(index.size, index_bits) {
            return Err(self.error("the index and the data have different numbers of elements"));
        }
        if self.evex.decor.zero {
            return Err(self.error(format!("`v{name}` can't clear the lanes that are off")));
        }
        if self.evex.decor.mask.is_none() {
            return Err(self.error(format!("`v{name}` needs a mask")));
        }
        Ok(())
    }
}
