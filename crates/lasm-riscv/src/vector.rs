use lasm_ir::{Diagnostic, Op, Reg, Value};

use crate::ext::Emit;
use crate::lower::{Ctx, Lowered};
use crate::parser::{Instruction, Item, ItemKind, Operand};

// The immediates of a `.vi` form.
#[derive(Clone, Copy, PartialEq)]
enum Five {
    Signed,
    Unsigned,
    Six,
}

const BINARY: &[(&str, &str, Five)] = &[
    (
        "vadd vand vor vxor vsaddu vsadd vmseq vmsne vmsleu vmsle",
        "vv vx vi",
        Five::Signed,
    ),
    ("vrsub vmsgtu vmsgt", "vx vi", Five::Signed),
    (
        "vsub vandn vssubu vssub vminu vmin vmaxu vmax vaaddu vaadd vasubu vasub vmul vmulh vmulhu \
         vmulhsu vdivu vdiv vremu vrem vsmul vmsltu vmslt vclmul vclmulh vrol vwaddu vwadd vwsubu \
         vwsub vwmulu vwmul vwmulsu",
        "vv vx",
        Five::Signed,
    ),
    (
        "vsll vsrl vsra vssrl vssra vwsll vrgather",
        "vv vx vi",
        Five::Unsigned,
    ),
    ("vror", "vv vx vi", Five::Six),
    ("vwaddu vwadd vwsubu vwsub", "wv wx", Five::Signed),
    ("vnsrl vnsra vnclipu vnclip", "wv wx wi", Five::Unsigned),
    ("vrgatherei16", "vv", Five::Signed),
    ("vslideup vslidedown", "vx vi", Five::Unsigned),
    ("vslide1up vslide1down vmsge vmsgeu", "vx", Five::Signed),
    (
        "vredsum vredand vredor vredxor vredminu vredmin vredmaxu vredmax vwredsumu vwredsum \
         vfredosum vfredusum vfredmin vfredmax vfwredosum vfwredusum",
        "vs",
        Five::Signed,
    ),
    (
        "vfadd vfsub vfmul vfdiv vfmin vfmax vfsgnj vfsgnjn vfsgnjx vfwadd vfwsub vfwmul vmfeq \
         vmfne vmflt vmfle",
        "vv vf",
        Five::Signed,
    ),
    ("vfwadd vfwsub", "wv wf", Five::Signed),
    (
        "vfrsub vfrdiv vmfgt vmfge vfslide1up vfslide1down",
        "vf",
        Five::Signed,
    ),
];

// The multiply-adds name the other factor before `vs2`.
const TERNARY: &[(&str, &str)] = &[
    ("vmacc vnmsac vmadd vnmsub vwmaccu vwmacc vwmaccsu", "vv vx"),
    ("vwmaccus", "vx"),
    (
        "vfmacc vfnmacc vfmsac vfnmsac vfmadd vfnmadd vfmsub vfnmsub vfwmacc vfwnmacc vfwmsac \
         vfwnmsac vfwmaccbf16",
        "vv vf",
    ),
];

const UNARY: &str = "vzext.vf2 vzext.vf4 vzext.vf8 vsext.vf2 vsext.vf4 vsext.vf8 vbrev.v vbrev8.v \
     vrev8.v vclz.v vctz.v vcpop.v viota.m vmsbf.m vmsif.m vmsof.m vfsqrt.v vfrsqrt7.v vfrec7.v \
     vfclass.v vfcvt.xu.f.v vfcvt.x.f.v vfcvt.rtz.xu.f.v vfcvt.rtz.x.f.v vfcvt.f.xu.v vfcvt.f.x.v \
     vfwcvt.xu.f.v vfwcvt.x.f.v vfwcvt.rtz.xu.f.v vfwcvt.rtz.x.f.v vfwcvt.f.xu.v vfwcvt.f.x.v \
     vfwcvt.f.f.v vfncvt.xu.f.w vfncvt.x.f.w vfncvt.rtz.xu.f.w vfncvt.rtz.x.f.w vfncvt.f.xu.w \
     vfncvt.f.x.w vfncvt.f.f.w vfncvt.rod.f.f.w vfwcvtbf16.f.f.v vfncvtbf16.f.f.w";

const MASKS: &str = "vmand vmnand vmandn vmxor vmor vmnor vmorn vmxnor";

fn named(list: &str, name: &str) -> bool {
    list.split_whitespace().any(|n| n == name)
}

/// Whether an instruction needs the vector unit.
pub(crate) fn uses_vectors(item: &Item) -> bool {
    let ItemKind::Instr(Instruction {
        mnemonic, operands, ..
    }) = &item.kind
    else {
        return false;
    };
    mnemonic.starts_with('v')
        || mnemonic.starts_with("csr")
            && operands.iter().any(|o| match o {
                Operand::Sym(name, 0) => csr_number(name).is_some(),
                Operand::Imm(n) => {
                    matches!(*n, 8..=10 | 15 | 0xC20..=0xC22) && !mnemonic.ends_with('i')
                }
                _ => false,
            })
}

pub(crate) fn csr_number(name: &str) -> Option<u32> {
    Some(match name {
        "vstart" => 8,
        "vxsat" => 9,
        "vxrm" => 10,
        "vcsr" => 15,
        "vl" => 0xC20,
        "vtype" => 0xC21,
        "vlenb" => 0xC22,
        _ => return None,
    })
}

pub(crate) fn call(e: &mut Emit, name: impl Into<String>, dst: Vec<Reg>, args: Vec<Value>) {
    e.ops.push(Op::Vector {
        name: name.into(),
        dst,
        args,
    });
}

fn number(n: u32) -> Value {
    Value::Imm(n)
}

fn vreg(ctx: &Ctx, ops: &[Operand], index: usize) -> Result<Value, Diagnostic> {
    match ops.get(index) {
        Some(Operand::VReg(n)) => Ok(number(u32::from(*n))),
        _ => Err(ctx.error_at(index, "expected a vector register")),
    }
}

// Splits `v0.t` off the end, giving 0 if it was there.
fn mask<'a>(
    ctx: &Ctx,
    ops: &'a [Operand],
    count: usize,
) -> Result<(&'a [Operand], Value), Diagnostic> {
    ctx.expect_count(ops, &[count, count + 1])?;
    match ops.get(count) {
        None => Ok((ops, number(1))),
        Some(Operand::Masked) => Ok((&ops[..count], number(0))),
        Some(_) => Err(ctx.error_at(count, "expected the mask `v0.t`")),
    }
}

// `v0` as the carry or the choice of a merge.
fn carry(ctx: &Ctx, ops: &[Operand], index: usize) -> Result<(), Diagnostic> {
    match ops.get(index) {
        Some(Operand::VReg(0)) => Ok(()),
        _ => Err(ctx.error_at(index, "expected `v0`")),
    }
}

fn float(ctx: &Ctx, ops: &[Operand], index: usize) -> Result<Vec<Value>, Diagnostic> {
    match ops.get(index) {
        Some(Operand::FReg(f)) => {
            let (lo, hi) = crate::float::words(*f);
            Ok(vec![Value::Reg(lo), Value::Reg(hi)])
        }
        _ => Err(ctx.error_at(index, "expected a float register")),
    }
}

// The operand a form names by its last letter.
fn source(
    ctx: &Ctx,
    ops: &[Operand],
    index: usize,
    form: &str,
    five: Five,
) -> Result<Vec<Value>, Diagnostic> {
    Ok(match form.as_bytes()[1] {
        b'x' => vec![ctx.value(ops, index)?],
        b'f' => float(ctx, ops, index)?,
        b'i' => {
            let (min, max) = match five {
                Five::Signed => (-16, 15),
                Five::Unsigned => (0, 31),
                Five::Six => (0, 63),
            };
            vec![number(ctx.imm(ops, index, min, max)? as u32)]
        }
        _ => vec![vreg(ctx, ops, index)?],
    })
}

// An instruction that may raise float exceptions takes the control word and gives them back.
fn push(ctx: &Ctx, e: &mut Emit, name: String, mut args: Vec<Value>) {
    let float = name.starts_with("vf") || name.starts_with("vmf");
    let moves = ["vfslide", "vfmerge", "vfmv"];
    if float && ctx.fcsr && !moves.iter().any(|m| name.starts_with(m)) {
        args.push(Value::Reg(crate::float::CONTROL));
        let raised = e.temp();
        call(e, name, vec![raised], args);
        e.raise(Value::Reg(raised));
    } else {
        call(e, name, Vec::new(), args);
    }
}

fn vtype(ctx: &Ctx, ops: &[Operand], from: usize) -> Result<u32, Diagnostic> {
    if let [Operand::Imm(_)] = &ops[from.min(ops.len())..] {
        return Ok(ctx.imm(ops, from, 0, 2047)? as u32);
    }
    let mut word = 0;
    let mut seen = 0;
    for (index, operand) in ops.iter().enumerate().skip(from) {
        let Operand::Sym(name, 0) = operand else {
            return Err(ctx.error_at(index, "expected a setting like `e32`, `m1`, `ta` or `ma`"));
        };
        let (kind, bits) = match name.as_str() {
            "e8" => (0, 0),
            "e16" => (0, 1 << 3),
            "e32" => (0, 2 << 3),
            "e64" => (0, 3 << 3),
            "m1" => (1, 0),
            "m2" => (1, 1),
            "m4" => (1, 2),
            "m8" => (1, 3),
            "mf8" => (1, 5),
            "mf4" => (1, 6),
            "mf2" => (1, 7),
            "tu" => (2, 0),
            "ta" => (2, 1 << 6),
            "mu" => (3, 0),
            "ma" => (3, 1 << 7),
            _ => return Err(ctx.error_at(index, format!("unknown vector setting `{name}`"))),
        };
        if seen >> kind != 0 {
            return Err(ctx.error_at(index, format!("`{name}` is out of order")));
        }
        seen |= 1 << kind;
        word |= bits;
    }
    if seen & 1 == 0 {
        return Err(ctx.error_at_item("expected an element width like `e32`"));
    }
    Ok(word)
}

fn configure(ctx: &Ctx, mnemonic: &str, ops: &[Operand]) -> Result<Lowered, Diagnostic> {
    if ops.len() < 3 {
        ctx.expect_count(ops, &[3])?;
    }
    let mut e = Emit::new();
    let rd = ctx.reg(ops, 0)?;
    let (avl, keep) = if mnemonic == "vsetivli" {
        (number(ctx.imm(ops, 1, 0, 31)? as u32), 0)
    } else {
        match ctx.reg(ops, 1)? {
            Reg(0) => (number(u32::MAX), u32::from(rd == Reg(0))),
            r => (Value::Reg(r), 0),
        }
    };
    let kind = if mnemonic == "vsetvl" {
        ctx.expect_count(ops, &[3])?;
        ctx.value(ops, 2)?
    } else {
        number(vtype(ctx, ops, 2)?)
    };
    let dst = if rd == Reg(0) { vec![] } else { vec![rd] };
    call(&mut e, "vsetvl", dst, vec![avl, kind, number(keep)]);
    e.done()
}

enum Address {
    Unit,
    Strided,
    Indexed(u32),
}

struct Access {
    store: bool,
    // 0 for the width in `vtype`.
    bits: u32,
    fields: u32,
    address: Address,
    first: bool,
}

fn width(text: &str) -> Option<u32> {
    let bits = text.parse().ok()?;
    matches!(bits, 8 | 16 | 32 | 64).then_some(bits)
}

fn segments(text: &str) -> Option<(u32, &str)> {
    let Some(rest) = text.strip_prefix("seg") else {
        return Some((1, text));
    };
    let fields = rest.get(..1)?.parse().ok()?;
    (2..=8).contains(&fields).then_some((fields, &rest[1..]))
}

fn access(mnemonic: &str) -> Option<Access> {
    let name = mnemonic.strip_prefix('v')?.strip_suffix(".v")?;
    let store = name.starts_with('s');
    let rest = name.strip_prefix(['l', 's'])?;
    let made = |bits, fields, address, first| {
        Some(Access {
            store,
            bits,
            fields,
            address,
            first,
        })
    };
    if let Some(rest) = rest.strip_prefix("ux").or_else(|| rest.strip_prefix("ox")) {
        let (fields, rest) = segments(rest)?;
        let index = width(rest.strip_prefix("ei")?)?;
        return made(0, fields, Address::Indexed(index), false);
    }
    if let Some((fields, rest)) = segments(rest)
        && let Some(rest) = rest.strip_prefix('e')
    {
        let plain = rest.strip_suffix("ff").filter(|_| !store);
        let bits = width(plain.unwrap_or(rest))?;
        return made(bits, fields, Address::Unit, plain.is_some());
    }
    let (fields, rest) = segments(rest.strip_prefix('s')?)?;
    let bits = width(rest.strip_prefix('e')?)?;
    made(bits, fields, Address::Strided, false)
}

// `vl4re32.v` and `vs4r.v`: whether it stores, how many registers, and the bytes of an element.
fn whole(mnemonic: &str) -> Option<(bool, u32, u32)> {
    let name = mnemonic.strip_prefix('v')?.strip_suffix(".v")?;
    let store = name.starts_with('s');
    let rest = name.strip_prefix(['l', 's'])?;
    let count = rest.get(..1)?.parse().ok()?;
    let rest = rest[1..].strip_prefix('r')?;
    let bits = match rest.strip_prefix('e') {
        Some(bits) if !store => width(bits)?,
        _ if rest.is_empty() => 8,
        _ => return None,
    };
    matches!(count, 1 | 2 | 4 | 8).then_some((store, count, bits / 8))
}

fn base(ctx: &Ctx, ops: &[Operand], index: usize) -> Result<Value, Diagnostic> {
    match ctx.mem(ops, index)? {
        (Reg(0), 0) => Ok(number(0)),
        (r, 0) => Ok(Value::Reg(r)),
        _ => Err(ctx.error_at(index, "a vector access takes no offset")),
    }
}

fn group(ctx: &Ctx, ops: &[Operand], index: usize, count: u32) -> Result<Value, Diagnostic> {
    let reg = vreg(ctx, ops, index)?;
    match reg {
        Value::Imm(n) if n % count != 0 => {
            Err(ctx.error_at(index, format!("v{n} can't start a group of {count}")))
        }
        _ => Ok(reg),
    }
}

fn memory(ctx: &Ctx, mnemonic: &str, ops: &[Operand]) -> Result<Option<Lowered>, Diagnostic> {
    let mut e = Emit::new();
    if let "vlm.v" | "vle1.v" | "vsm.v" | "vse1.v" = mnemonic {
        ctx.expect_count(ops, &[2])?;
        let name = if mnemonic.starts_with("vl") {
            "vlm_v"
        } else {
            "vsm_v"
        };
        let args = vec![vreg(ctx, ops, 0)?, base(ctx, ops, 1)?];
        call(&mut e, name, vec![], args);
        return e.done().map(Some);
    }
    if let Some((store, count, size)) = whole(mnemonic) {
        ctx.expect_count(ops, &[2])?;
        let args = vec![
            group(ctx, ops, 0, count)?,
            base(ctx, ops, 1)?,
            number(count),
            number(size),
        ];
        call(&mut e, if store { "store" } else { "load" }, vec![], args);
        return e.done().map(Some);
    }
    let Some(a) = access(mnemonic) else {
        return Ok(None);
    };
    let count = if matches!(a.address, Address::Unit) {
        2
    } else {
        3
    };
    if matches!(a.address, Address::Indexed(64)) {
        return Err(ctx.error_at_item("RV32 has no 64-bit indexes"));
    }
    let (ops, vm) = mask(ctx, ops, count)?;
    let mut args = vec![vreg(ctx, ops, 0)?, base(ctx, ops, 1)?, vm];
    args.extend(match a.address {
        Address::Unit => [number(a.fields * a.bits / 8), number(0), number(0)],
        Address::Strided => [ctx.value(ops, 2)?, number(0), number(0)],
        Address::Indexed(bits) => [number(0), vreg(ctx, ops, 2)?, number(bits)],
    });
    let name = format!(
        "{}_{}_{}{}",
        if a.store { "store" } else { "load" },
        a.bits,
        a.fields,
        if a.first { "_f" } else { "" }
    );
    call(&mut e, name, vec![], args);
    e.done().map(Some)
}

// An assembler name for another instruction, with its operands.
fn pseudo(ctx: &Ctx, mnemonic: &str, ops: &[Operand]) -> Result<Option<Lowered>, Diagnostic> {
    let again = |count: usize, name: &str, build: &dyn Fn(&[Operand]) -> Vec<Operand>| {
        if ops.len() < count {
            ctx.expect_count(ops, &[count])?;
        }
        let mut made = build(ops);
        made.extend_from_slice(&ops[count..]);
        lower(ctx, name, &made)
    };
    let x0 = Operand::Reg(0);
    let same = |ops: &[Operand]| vec![ops[0].clone(), ops[1].clone(), ops[1].clone()];
    let zero = |ops: &[Operand]| vec![ops[0].clone(), ops[1].clone(), x0.clone()];
    let swapped = |ops: &[Operand]| vec![ops[0].clone(), ops[2].clone(), ops[1].clone()];
    let onto = |ops: &[Operand]| vec![ops[0].clone(), ops[0].clone(), ops[0].clone()];
    match mnemonic {
        "vneg.v" => again(2, "vrsub.vx", &zero),
        "vwcvt.x.x.v" => again(2, "vwadd.vx", &zero),
        "vwcvtu.x.x.v" => again(2, "vwaddu.vx", &zero),
        "vncvt.x.x.w" => again(2, "vnsrl.wx", &zero),
        "vnot.v" => again(2, "vxor.vi", &|ops| {
            vec![ops[0].clone(), ops[1].clone(), Operand::Imm(-1)]
        }),
        "vfneg.v" => again(2, "vfsgnjn.vv", &same),
        "vfabs.v" => again(2, "vfsgnjx.vv", &same),
        "vmmv.m" | "vmcpy.m" => again(2, "vmand.mm", &same),
        "vmnot.m" => again(2, "vmnand.mm", &same),
        "vmclr.m" => again(1, "vmxor.mm", &onto),
        "vmset.m" => again(1, "vmxnor.mm", &onto),
        "vpopc.m" => lower(ctx, "vcpop.m", ops),
        "vfredsum.vs" => lower(ctx, "vfredusum.vs", ops),
        "vfwredsum.vs" => lower(ctx, "vfwredusum.vs", ops),
        "vmandnot.mm" => lower(ctx, "vmandn.mm", ops),
        "vmornot.mm" => lower(ctx, "vmorn.mm", ops),
        "vmsgt.vv" => again(3, "vmslt.vv", &swapped),
        "vmsgtu.vv" => again(3, "vmsltu.vv", &swapped),
        "vmsge.vv" => again(3, "vmsle.vv", &swapped),
        "vmsgeu.vv" => again(3, "vmsleu.vv", &swapped),
        "vmfgt.vv" => again(3, "vmflt.vv", &swapped),
        "vmfge.vv" => again(3, "vmfle.vv", &swapped),
        "vmslt.vi" | "vmsltu.vi" | "vmsge.vi" | "vmsgeu.vi" => {
            if ops.len() < 3 {
                ctx.expect_count(ops, &[3])?;
            }
            let less = ctx.imm(ops, 2, -15, 16)? - 1;
            let name = match mnemonic {
                "vmslt.vi" => "vmsle.vi",
                "vmsltu.vi" => "vmsleu.vi",
                "vmsge.vi" => "vmsgt.vi",
                _ => "vmsgtu.vi",
            };
            again(3, name, &|ops| {
                vec![ops[0].clone(), ops[1].clone(), Operand::Imm(less)]
            })
        }
        // What an assembler makes of it with a register to work in.
        "vmsge.vx" | "vmsgeu.vx" if ops.len() == 5 => {
            let (Operand::VReg(vd), Operand::VReg(work)) = (&ops[0], &ops[4]) else {
                return Err(ctx.error_at(4, "expected a vector register"));
            };
            if ops[3] != Operand::Masked || vd == work || *work == 0 {
                return Err(
                    ctx.error_at(4, "expected `v0.t`, then a register other than vd and v0")
                );
            }
            let less = if mnemonic == "vmsge.vx" {
                "vmslt.vx"
            } else {
                "vmsltu.vx"
            };
            let (vd, work, v0) = (&ops[0], &ops[4], &Operand::VReg(0));
            let mut steps = vec![(less, vec![work, &ops[1], &ops[2]])];
            if vd == v0 {
                steps.push(("vmandn.mm", vec![vd, vd, work]));
            } else {
                steps.push(("vmandn.mm", vec![work, v0, work]));
                steps.push(("vmandn.mm", vec![vd, vd, v0]));
                steps.push(("vmor.mm", vec![vd, work, vd]));
            }
            let mut made = Vec::new();
            for (name, ops) in steps {
                let ops: Vec<Operand> = ops.into_iter().cloned().collect();
                made.extend(lower(ctx, name, &ops)?.into_iter().flat_map(|(ops, _)| ops));
            }
            Ok(Some((made, None)))
        }
        _ => Ok(None),
    }
}

fn moves(ctx: &Ctx, mnemonic: &str, ops: &[Operand]) -> Result<Option<Lowered>, Diagnostic> {
    let mut e = Emit::new();
    let (name, form) = mnemonic.split_once('.').unwrap_or((mnemonic, ""));
    match mnemonic {
        "vmv.x.s" | "vcpop.m" | "vfirst.m" => {
            let (ops, vm) = if name == "vmv" {
                ctx.expect_count(ops, &[2])?;
                (ops, None)
            } else {
                let (ops, vm) = mask(ctx, ops, 2)?;
                (ops, Some(vm))
            };
            let rd = ctx.reg(ops, 0)?;
            let dst = if rd == Reg(0) { vec![] } else { vec![rd] };
            let args = [vreg(ctx, ops, 1)?].into_iter().chain(vm).collect();
            call(&mut e, mnemonic.replace('.', "_"), dst, args);
        }
        "vfmv.f.s" => {
            ctx.expect_count(ops, &[2])?;
            let Operand::FReg(f) = ops[0] else {
                return Err(ctx.error_at(0, "expected a float register"));
            };
            let (lo, hi) = crate::float::words(f);
            let args = vec![vreg(ctx, ops, 1)?];
            call(&mut e, "vfmv_f_s", vec![lo, hi], args);
        }
        "vmv.s.x" | "vfmv.s.f" | "vfmv.v.f" => {
            ctx.expect_count(ops, &[2])?;
            let mut args = vec![vreg(ctx, ops, 0)?];
            let form = format!("v{}", &form[2..]);
            args.extend(source(ctx, ops, 1, &form, Five::Signed)?);
            call(&mut e, mnemonic.replace('.', "_"), vec![], args);
        }
        "vmv.v.v" | "vmv.v.x" | "vmv.v.i" => {
            ctx.expect_count(ops, &[2])?;
            let form = format!("v{}", &form[2..]);
            let mut args = vec![vreg(ctx, ops, 0)?, number(0)];
            args.extend(source(ctx, ops, 1, &form, Five::Signed)?);
            let name = if form == "vv" { "vmv_vv" } else { "vmv_vx" };
            call(&mut e, name, vec![], args);
        }
        "vmv1r.v" | "vmv2r.v" | "vmv4r.v" | "vmv8r.v" => {
            ctx.expect_count(ops, &[2])?;
            let count = u32::from(mnemonic.as_bytes()[3] - b'0');
            let args = vec![
                group(ctx, ops, 0, count)?,
                group(ctx, ops, 1, count)?,
                number(count),
            ];
            call(&mut e, "vmvr", vec![], args);
        }
        "vcompress.vm" | "vghsh.vv" | "vsha2ms.vv" | "vsha2ch.vv" | "vsha2cl.vv" | "vsm3me.vv" => {
            ctx.expect_count(ops, &[3])?;
            let args = (0..3)
                .map(|i| vreg(ctx, ops, i))
                .collect::<Result<_, _>>()?;
            call(&mut e, mnemonic.replace('.', "_"), vec![], args);
        }
        "vgmul.vv" | "vaesem.vv" | "vaesem.vs" | "vaesef.vv" | "vaesef.vs" | "vaesdm.vv"
        | "vaesdm.vs" | "vaesdf.vv" | "vaesdf.vs" | "vsm4r.vv" | "vsm4r.vs" => {
            ctx.expect_count(ops, &[2])?;
            let args = vec![vreg(ctx, ops, 0)?, vreg(ctx, ops, 1)?];
            call(&mut e, mnemonic.replace('.', "_"), vec![], args);
        }
        "vaeskf1.vi" | "vaeskf2.vi" | "vsm4k.vi" | "vsm3c.vi" => {
            ctx.expect_count(ops, &[3])?;
            let mut args = vec![vreg(ctx, ops, 0)?, vreg(ctx, ops, 1)?];
            args.extend(source(ctx, ops, 2, form, Five::Unsigned)?);
            call(&mut e, mnemonic.replace('.', "_"), vec![], args);
        }
        "vid.v" => {
            let (ops, vm) = mask(ctx, ops, 1)?;
            let args = vec![vreg(ctx, ops, 0)?, vm];
            call(&mut e, "vid_v", vec![], args);
        }
        "vmerge.vvm" | "vmerge.vxm" | "vmerge.vim" | "vfmerge.vfm" | "vadc.vvm" | "vadc.vxm"
        | "vadc.vim" | "vsbc.vvm" | "vsbc.vxm" | "vmadc.vvm" | "vmadc.vxm" | "vmadc.vim"
        | "vmsbc.vvm" | "vmsbc.vxm" => {
            ctx.expect_count(ops, &[4])?;
            carry(ctx, ops, 3)?;
            let mut args = vec![vreg(ctx, ops, 0)?, vreg(ctx, ops, 1)?];
            args.extend(source(ctx, ops, 2, form, Five::Signed)?);
            let form = form.replace("vim", "vxm");
            call(&mut e, format!("{name}_{form}"), vec![], args);
        }
        "vmadc.vv" | "vmadc.vx" | "vmadc.vi" | "vmsbc.vv" | "vmsbc.vx" => {
            ctx.expect_count(ops, &[3])?;
            let mut args = vec![vreg(ctx, ops, 0)?, vreg(ctx, ops, 1)?];
            args.extend(source(ctx, ops, 2, form, Five::Signed)?);
            let form = form.replace("vi", "vx");
            call(&mut e, format!("{name}_{form}"), vec![], args);
        }
        _ if form == "mm" && named(MASKS, name) => {
            ctx.expect_count(ops, &[3])?;
            let args = (0..3)
                .map(|i| vreg(ctx, ops, i))
                .collect::<Result<_, _>>()?;
            call(&mut e, format!("{name}_mm"), vec![], args);
        }
        _ => return Ok(None),
    }
    e.done().map(Some)
}

pub(crate) fn lower(
    ctx: &Ctx,
    mnemonic: &str,
    ops: &[Operand],
) -> Result<Option<Lowered>, Diagnostic> {
    if let "vsetvli" | "vsetivli" | "vsetvl" = mnemonic {
        return configure(ctx, mnemonic, ops).map(Some);
    }
    if let Some(lowered) = memory(ctx, mnemonic, ops)? {
        return Ok(Some(lowered));
    }
    if let Some(lowered) = moves(ctx, mnemonic, ops)? {
        return Ok(Some(lowered));
    }
    if let Some(lowered) = pseudo(ctx, mnemonic, ops)? {
        return Ok(Some(lowered));
    }
    let mut e = Emit::new();
    if named(UNARY, mnemonic) {
        let (ops, vm) = mask(ctx, ops, 2)?;
        let args = vec![vreg(ctx, ops, 0)?, vreg(ctx, ops, 1)?, vm];
        push(ctx, &mut e, mnemonic.replace('.', "_"), args);
        return e.done().map(Some);
    }
    let Some((name, form)) = mnemonic.split_once('.') else {
        return Ok(None);
    };
    let binary = BINARY
        .iter()
        .find(|(names, forms, _)| named(names, name) && named(forms, form));
    if let Some(&(_, _, five)) = binary {
        let (ops, vm) = mask(ctx, ops, 3)?;
        let mut args = vec![vreg(ctx, ops, 0)?, vreg(ctx, ops, 1)?];
        args.extend(source(ctx, ops, 2, form, five)?);
        args.push(vm);
        let form = form.replace('i', "x");
        push(ctx, &mut e, format!("{name}_{form}"), args);
        return e.done().map(Some);
    }
    if TERNARY
        .iter()
        .any(|(names, forms)| named(names, name) && named(forms, form))
    {
        let (ops, vm) = mask(ctx, ops, 3)?;
        let mut args = vec![vreg(ctx, ops, 0)?, vreg(ctx, ops, 2)?];
        args.extend(source(ctx, ops, 1, form, Five::Signed)?);
        args.push(vm);
        push(ctx, &mut e, format!("{name}_{form}"), args);
        return e.done().map(Some);
    }
    Ok(None)
}
