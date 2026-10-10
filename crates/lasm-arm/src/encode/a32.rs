use super::vfp;
use super::{At, barrier, cond, neon, r, signed, unsigned};
use crate::a32::decode::{Decoded, decode, is_barrier, is_crypto, plain, thread_pointer};
use crate::a32::dsp::{self, Kind};
use crate::a64::parser::{Gpr, Instruction, Modifier, Offset, Operand, Reloc, Shift};
use Operand::{Imm, Mem, Reg, Regs, Sym, Writeback};

fn immediate(v: u32) -> Option<u32> {
    (0..16u32).find_map(|turn| {
        let byte = v.rotate_left(2 * turn);
        (byte <= 0xFF).then_some(turn << 8 | byte)
    })
}

/// A shifted register operand, without the bit that marks an immediate.
fn shifted(m: &Gpr, by: Option<&Modifier>) -> Option<u32> {
    let field = match by {
        None => 0,
        Some(Modifier::Shift(_, 0)) => 0,
        Some(Modifier::Shift(kind, by)) => u32::from(by % 32) << 7 | (*kind as u32) << 5,
        Some(Modifier::ShiftReg(kind, s)) => r(s) << 8 | (*kind as u32) << 5 | 1 << 4,
        Some(Modifier::Rrx) => 3 << 5,
        Some(_) => return None,
    };
    Some(field | r(m))
}

fn data(d: &Decoded, ops: &[Operand]) -> Option<u32> {
    let names = [
        "and", "eor", "sub", "rsb", "add", "adc", "sbc", "rsc", "tst", "teq", "cmp", "cmn", "orr",
        "mov", "bic", "mvn",
    ];
    let mut op = names.iter().position(|n| *n == d.base)? as u32;
    let compares = (8..12).contains(&op);
    let (rd, rn, rest) = match ops {
        [Reg(n), rest @ ..] if compares => (0, r(n), rest),
        [Reg(d), rest @ ..] if op == 13 || op == 15 => (r(d), 0, rest),
        [Reg(d), rest @ ..] if matches!(rest, [_] | [_, Operand::Modifier(_)]) => {
            (r(d), r(d), rest)
        }
        [Reg(d), Reg(n), rest @ ..] => (r(d), r(n), rest),
        _ => return None,
    };
    let sets = u32::from(d.s || compares) << 20;
    let second = match rest {
        [Reg(m)] => shifted(m, None)?,
        [Reg(m), Operand::Modifier(by)] => shifted(m, Some(by))?,
        [Imm(v)] => {
            let v = *v as u32;
            let direct = immediate(v);
            // The opposite operation takes the constants this one can't.
            let turned = || {
                let (other, value) = match op {
                    2 => (4, v.wrapping_neg()),
                    4 => (2, v.wrapping_neg()),
                    10 => (11, v.wrapping_neg()),
                    11 => (10, v.wrapping_neg()),
                    0 => (14, !v),
                    14 => (0, !v),
                    13 => (15, !v),
                    15 => (13, !v),
                    5 => (6, !v),
                    6 => (5, !v),
                    _ => return None,
                };
                Some((other, immediate(value)?))
            };
            match direct.map(|field| (op, field)).or_else(turned) {
                Some((other, field)) => {
                    op = other;
                    1 << 25 | field
                }
                None if op == 13 && !d.s => return half(0x0300_0000, rd, v),
                None => return None,
            }
        }
        _ => return None,
    };
    Some(op << 21 | sets | rn << 16 | rd << 12 | second)
}

fn half(base: u32, rd: u32, v: u32) -> Option<u32> {
    let v = unsigned(v.into(), 16)?;
    Some(base | v >> 12 << 16 | rd << 12 | v & 0xFFF)
}

/// P, U and W, with the base and what is added to it.
fn address(ops: &[Operand]) -> Option<(u32, Result<i64, u32>)> {
    let [Mem { base, offset, pre }, post @ ..] = ops else {
        return None;
    };
    let rn = r(base) << 16;
    let before = 1 << 24 | u32::from(*pre) << 21;
    let up = 1 << 23;
    Some(match (post, offset) {
        ([], Offset::Imm(n)) => (rn | before, Ok(*n)),
        ([], Offset::Reg(m, by)) => (rn | before | up, Err(shifted(m, by.as_ref())?)),
        ([], Offset::Sub(m, by)) => (rn | before, Err(shifted(m, by.as_ref())?)),
        ([Imm(n)], _) => (rn, Ok(*n)),
        ([Reg(m)], _) => (rn | up, Err(shifted(m, None)?)),
        ([Reg(m), Operand::Modifier(by)], _) => (rn | up, Err(shifted(m, Some(by))?)),
        ([Operand::Neg(m)], _) => (rn, Err(shifted(m, None)?)),
        ([Operand::Neg(m), Operand::Modifier(by)], _) => (rn, Err(shifted(m, Some(by))?)),
        _ => return None,
    })
}

fn transfer(d: &Decoded, ops: &[Operand], at: &At) -> Option<u32> {
    let [Reg(rt), rest @ ..] = ops else {
        return None;
    };
    let rest = match rest {
        [Reg(_), more @ ..] if d.base.ends_with('d') => more,
        _ => rest,
    };
    let target = match rest {
        [o @ Operand::Sym(..)] => Some(at.address(o)?),
        [Operand::Literal(value)] => match at.pool {
            Some(target) => Some(target.into()),
            None => {
                let mov = Decoded { base: "mov", ..*d };
                return data(&mov, &[Reg(*rt), value.as_ref().clone()]);
            }
        },
        _ => None,
    };
    let (code, by) = match target {
        Some(target) => (15 << 16 | 1 << 24, Ok(target - (at.pc as i64 + 8))),
        None => address(rest)?,
    };
    let code = code | r(rt) << 12;
    let load = u32::from(d.base.starts_with("ld")) << 20;
    // GAS subtracts a zero distance to a literal.
    let least = i64::from(at.pool.is_some());
    let up = |n: i64| u32::from(n >= least) << 23;
    if matches!(d.base, "ldr" | "str" | "ldrb" | "strb") {
        let byte = u32::from(d.base.ends_with('b')) << 22;
        return Some(match by {
            Ok(n) => 0x0400_0000 | code | byte | load | up(n) | unsigned(n.abs(), 12)?,
            Err(index) => 0x0600_0000 | code | byte | load | index,
        });
    }
    let (load, kind) = match d.base {
        "strh" => (0, 1),
        "ldrd" => (0, 2),
        "strd" => (0, 3),
        "ldrh" => (load, 1),
        "ldrsb" => (load, 2),
        _ => (load, 3),
    };
    let field = match by {
        Ok(n) => {
            let v = unsigned(n.abs(), 8)?;
            up(n) | 1 << 22 | v >> 4 << 8 | v & 15
        }
        Err(index) => index,
    };
    Some(0x90 | code | load | kind << 5 | field)
}

/// The mask of a register list.
pub(super) fn list(regs: &[Gpr]) -> u32 {
    regs.iter().fold(0, |mask, g| mask | 1 << r(g))
}

fn multiple(d: &Decoded, ops: &[Operand]) -> Option<u32> {
    if let ("push" | "pop", [Regs(regs)]) = (d.base, ops) {
        return Some(match (d.base, regs.as_slice()) {
            ("push", [one]) => 0x052D_0004 | r(one) << 12,
            (_, [one]) => 0x049D_0004 | r(one) << 12,
            ("push", _) => 0x092D_0000 | list(regs),
            _ => 0x08BD_0000 | list(regs),
        });
    }
    let (base, write, regs) = match ops {
        [Writeback(b), Regs(regs)] => (b, 1, regs),
        [Reg(b), Regs(regs)] => (b, 0, regs),
        _ => return None,
    };
    // Whether the address moves before each access, and whether it moves up.
    let (before, up) = match d.base {
        "ldm" | "ldmia" | "ldmfd" | "stm" | "stmia" | "stmea" => (0, 1),
        "ldmib" | "ldmed" | "stmib" | "stmfa" => (1, 1),
        "ldmda" | "ldmfa" | "stmda" | "stmed" => (0, 0),
        "ldmdb" | "ldmea" | "stmdb" | "stmfd" => (1, 0),
        _ => return None,
    };
    let load = u32::from(d.base.starts_with("ld"));
    let mode = before << 24 | up << 23 | write << 21 | load << 20;
    Some(0x0800_0000 | mode | r(base) << 16 | list(regs))
}

fn exclusive(d: &Decoded, ops: &[Operand]) -> Option<u32> {
    let (Mem { base, .. }, regs) = ops.split_last()? else {
        return None;
    };
    let size = match d
        .base
        .trim_start_matches("ldrex")
        .trim_start_matches("strex")
    {
        name if name.ends_with('d') => 1,
        name if name.ends_with('b') => 2,
        name if name.ends_with('h') => 3,
        _ => 0,
    };
    let low = size << 21 | r(base) << 16;
    let ordered = !matches!(&d.base[..3], "ldr" | "str");
    match (d.base.starts_with("ld"), regs) {
        (true, [Reg(t)]) if ordered && !d.base.contains("ex") => {
            Some(0x0190_0C9F | low | r(t) << 12)
        }
        (true, [Reg(t), ..]) if ordered => Some(0x0190_0E9F | low | r(t) << 12),
        (false, [Reg(t)]) => Some(0x0180_FC90 | low | r(t)),
        (false, [Reg(s), Reg(t), ..]) if ordered => Some(0x0180_0E90 | low | r(s) << 12 | r(t)),
        (true, [Reg(t), ..]) => Some(0x0190_0F9F | low | r(t) << 12),
        (false, [Reg(s), Reg(t), ..]) => Some(0x0180_0F90 | low | r(s) << 12 | r(t)),
        _ => None,
    }
}

/// The registers `smlabt` and its kind multiply, as bits 5 and 6: top halves.
pub(super) fn halves(base: &str) -> (bool, bool) {
    let letters = &base.as_bytes()[base.len() - 2..];
    (letters[0] == b't', letters[1] == b't')
}

fn multiply(d: &Decoded, ops: &[Operand]) -> Option<u32> {
    let regs = match (d.base, numbers(ops)?.as_slice()) {
        ("mul", &[a, b]) => [a, b, a, 0],
        ("sdiv" | "udiv", &[a, b]) => [a, a, b, 0],
        (_, &[a, b, c]) => [a, b, c, 0],
        (_, &[a, b, c, e]) => [a, b, c, e],
        _ => return None,
    };
    let sets = u32::from(d.s) << 20;
    // `mul rd, rn, rm` and the accumulating forms, whose extra register is in bits 12-15.
    let three = |base: u32| Some(base | regs[0] << 16 | regs[3] << 12 | regs[2] << 8 | regs[1]);
    // The low word comes first in the source and second in the code.
    let long = |base: u32| Some(base | regs[1] << 16 | regs[0] << 12 | regs[3] << 8 | regs[2]);
    match d.base {
        "mul" => three(0x90 | sets),
        "mla" => three(0x0020_0090 | sets),
        "mls" => three(0x0060_0090),
        "umaal" => long(0x0040_0090),
        "umull" => long(0x0080_0090 | sets),
        "umlal" => long(0x00A0_0090 | sets),
        "smull" => long(0x00C0_0090 | sets),
        "smlal" => long(0x00E0_0090 | sets),
        "sdiv" => three(0x0710_F010),
        "udiv" => three(0x0730_F010),
        "smmul" => three(0x0750_F010),
        "smmulr" => three(0x0750_F030),
        "smmla" => three(0x0750_0010),
        "smmlar" => three(0x0750_0030),
        "smmls" => three(0x0750_00D0),
        "smmlsr" => three(0x0750_00F0),
        base => {
            let (n, m) = halves(base);
            let (n, m) = (u32::from(n) << 5, u32::from(m) << 6);
            match &base[..5] {
                "smulw" => three(0x0120_00A0 | m),
                "smlaw" => three(0x0120_0080 | m),
                "smlal" => long(0x0140_0080 | n | m),
                _ if base.starts_with("smul") => three(0x0160_0080 | n | m),
                _ => three(0x0100_0080 | n | m),
            }
        }
    }
}

/// The fields `msr` writes: bit 0 for GE and bit 1 for the flags.
pub(super) fn status(name: &str) -> Option<u8> {
    let (flags, greater) = dsp::fields(name)?;
    Some(u8::from(flags) << 1 | u8::from(greater))
}

/// The operands of a DSP instruction as `rd`, `rn`, `rm`, a fourth register and a number.
pub(super) fn registers(base: &str, ops: &[Operand]) -> Option<([u32; 4], u32)> {
    if let "ssat16" | "usat16" = base {
        let [Reg(d), Imm(bits), Reg(n)] = ops else {
            return None;
        };
        let bits = *bits as u32 - u32::from(base == "ssat16");
        return Some(([r(d), r(n), 0, 0], bits));
    }
    let (front, by) = match ops {
        [front @ .., Operand::Modifier(Modifier::Shift(_, by))] => (front, u32::from(*by)),
        _ => (ops, 0),
    };
    let regs: Option<Vec<u32>> = (front.iter())
        .map(|o| match o {
            Reg(g) => Some(r(g)),
            _ => None,
        })
        .collect();
    let [d, n, m, a] = match regs?[..] {
        [d] => [d, 15, d, 15],
        [d, m] if base.ends_with("xtb16") => [d, 15, m, 15],
        [d, m] => [d, d, m, 15],
        [d, n, m] => [d, n, m, 15],
        [d, n, m, a] => [d, n, m, a],
        _ => return None,
    };
    // These name the second source first.
    let swaps = matches!(base, "qadd" | "qsub" | "qdadd" | "qdsub");
    Some((if swaps { [d, m, n, a] } else { [d, n, m, a] }, by))
}

fn parallel(d: &Decoded, ops: &[Operand]) -> Option<u32> {
    let base = d.base;
    let ([rd, rn, rm, ra], by) = registers(base, ops)?;
    let plain = rn << 16 | rd << 12 | rm;
    if let Some((signed, kind, op)) = dsp::parallel(base) {
        let kind = match kind {
            Kind::Wrap => 1,
            Kind::Saturate => 2,
            Kind::Halve => 3,
        };
        let op = match op {
            "add16" => 0,
            "asx" => 1,
            "sax" => 2,
            "sub16" => 3,
            "add8" => 4,
            _ => 7,
        };
        let group = u32::from(!signed) << 2 | kind;
        return Some(0x0600_0F10 | group << 20 | op << 5 | plain);
    }
    let crossed = u32::from(base.ends_with('x')) << 5;
    let product = rd << 16 | ra << 12 | rm << 8 | rn | crossed;
    // `rd` and `rn` are the low and high words here.
    let long = rn << 16 | rd << 12 | ra << 8 | rm | crossed;
    Some(match base.trim_end_matches('x') {
        "qadd" => 0x0100_0050 | plain,
        "qsub" => 0x0120_0050 | plain,
        "qdadd" => 0x0140_0050 | plain,
        "qdsub" => 0x0160_0050 | plain,
        "sel" => 0x0680_0FB0 | plain,
        "pkhtb" if ops.len() == 4 => 0x0680_0050 | (by % 32) << 7 | plain,
        // Without a shift this is `pkhbt` with its sources swapped.
        "pkhtb" => 0x0680_0010 | rm << 16 | rd << 12 | rn,
        "pkhbt" => 0x0680_0010 | by << 7 | plain,
        "ssat16" => 0x06A0_0F30 | by << 16 | rd << 12 | rn,
        "usat16" => 0x06E0_0F30 | by << 16 | rd << 12 | rn,
        "sxtb16" | "sxtab16" => 0x0680_0070 | (by / 8) << 10 | plain,
        "uxtb16" | "uxtab16" => 0x06C0_0070 | (by / 8) << 10 | plain,
        "smuad" | "smlad" => 0x0700_0010 | product,
        "smusd" | "smlsd" => 0x0700_0050 | product,
        "smlald" => 0x0740_0010 | long,
        "smlsld" => 0x0740_0050 | long,
        "usad8" | "usada8" => 0x0780_0010 | product,
        _ => return None,
    })
}

/// `mcr` as a barrier, with the condition for always.
pub(super) fn barrier_code(ops: &[Operand]) -> Option<u32> {
    let [_, _, Reg(t), _, Sym(m, _), Imm(kind)] = ops else {
        return None;
    };
    let m = m[1..].parse::<u32>().ok()?;
    Some(0xEE07_0F10 | r(t) << 12 | (*kind as u32) << 5 | m)
}

pub(super) fn thread_code(ops: &[Operand]) -> Option<u32> {
    Some(0xEE1D_0F70 | r(&thread_pointer(ops)?) << 12)
}

fn hint(name: &str, ops: &[Operand]) -> Option<u32> {
    Some(match name {
        "nop" => 0x0320_F000,
        "yield" => 0x0320_F001,
        "wfe" => 0x0320_F002,
        "wfi" => 0x0320_F003,
        "sev" => 0x0320_F004,
        "sevl" => 0x0320_F005,
        "csdb" => 0x0320_F014,
        "dbg" => match ops {
            [Imm(n)] => 0x0320_F0F0 | unsigned(*n, 4)?,
            _ => return None,
        },
        "dmb" => 0xF57F_F050 | barrier(ops)?,
        "dsb" => 0xF57F_F040 | barrier(ops)?,
        "isb" => 0xF57F_F06F,
        "clrex" => 0xF57F_F01F,
        "pld" | "pldw" | "pli" => {
            let base = match name {
                "pld" => 0xF550_F000,
                "pldw" => 0xF510_F000,
                _ => 0xF450_F000,
            };
            let [
                Mem {
                    base: n, offset, ..
                },
            ] = ops
            else {
                return None;
            };
            let rn = r(n) << 16;
            match offset {
                Offset::Imm(n) => base | rn | u32::from(*n >= 0) << 23 | unsigned(n.abs(), 12)?,
                Offset::Reg(m, by) => base | 1 << 25 | rn | 1 << 23 | shifted(m, by.as_ref())?,
                _ => return None,
            }
        }
        _ => return None,
    })
}

/// What `lsl` and its kind shift: the result's register, the operand's, and by what.
pub(super) fn shift<'a>(
    d: &Decoded,
    i: &Instruction,
    ops: &'a [Operand],
) -> Option<(&'a Gpr, &'a Gpr, Modifier)> {
    let (rd, rm, by) = match ops {
        [Reg(d), Reg(m)] if i.mnemonic.starts_with("rrx") => (d, m, None),
        [Reg(d), by] => (d, d, Some(by)),
        [Reg(d), Reg(m), by] => (d, m, Some(by)),
        _ => return None,
    };
    let kind = match d.base {
        "lsl" => Shift::Lsl,
        "lsr" => Shift::Lsr,
        "asr" => Shift::Asr,
        _ => Shift::Ror,
    };
    let by = match by {
        None => Modifier::Rrx,
        Some(Imm(n)) => Modifier::Shift(kind, *n as u8),
        Some(Reg(s)) => Modifier::ShiftReg(kind, *s),
        Some(_) => return None,
    };
    Some((rd, rm, by))
}

/// The 16 bits `movw` or `movt` takes.
pub(super) fn half_of(value: &Operand, at: &At) -> Option<u32> {
    Some(match value {
        Imm(v) => *v as u32,
        Operand::Reloc(which, name, offset) => {
            let v = (at.symbol)(name)?.wrapping_add(*offset as u32);
            if *which == Reloc::Upper16 {
                v >> 16
            } else {
                v & 0xFFFF
            }
        }
        _ => return None,
    })
}

/// The registers, first bit and width that `ubfx` and its kind name.
pub(super) fn bit_range(ops: &[Operand]) -> Option<(&Gpr, u32, u32, u32)> {
    Some(match ops {
        [Reg(d), Imm(lsb), Imm(width)] => (d, 15, *lsb as u32, *width as u32),
        [Reg(d), Reg(n), Imm(lsb), Imm(width)] => (d, r(n), *lsb as u32, *width as u32),
        _ => return None,
    })
}

pub(super) fn numbers(ops: &[Operand]) -> Option<Vec<u32>> {
    (ops.iter())
        .map(|o| match o {
            Reg(g) => Some(r(g)),
            _ => None,
        })
        .collect()
}

pub(super) fn encode(i: &Instruction, at: &At) -> Option<u32> {
    let ops = i.operands.as_slice();
    if at.old_nop && i.mnemonic == "nop" {
        return Some(0xE1A0_0000);
    }
    if let Some(code) = hint(&i.mnemonic, ops) {
        // These have no condition; the others in the group run always.
        return Some(if code >> 28 == 15 {
            code
        } else {
            code | 14 << 28
        });
    }
    let d = decode(&i.mnemonic)?;
    let always = |code: u32| Some(cond(d.cond) << 28 | code);
    let away = |o: &Operand| Some(at.address(o)? - (at.pc as i64 + 8));
    let code = match d.base {
        "lsl" | "lsr" | "asr" | "ror" | "rrx" => {
            let (rd, rm, by) = shift(&d, i, ops)?;
            0x01A0_0000 | u32::from(d.s) << 20 | r(rd) << 12 | shifted(rm, Some(&by))?
        }
        "neg" => {
            let [Reg(rd), rest @ ..] = ops else {
                return None;
            };
            let rn = match rest {
                [Reg(n)] => r(n),
                _ => return None,
            };
            0x0260_0000 | u32::from(d.s) << 20 | rn << 16 | r(rd) << 12
        }
        "movw" | "movt" => {
            let [Reg(rd), value] = ops else { return None };
            let v = half_of(value, at)?;
            let base = if d.base == "movw" {
                0x0300_0000
            } else {
                0x0340_0000
            };
            half(base, r(rd), v)?
        }
        "bl" | "blx" if at.switches || d.base == "blx" && matches!(ops, [Operand::Sym(..)]) => {
            let by = away(&ops[0])?;
            return Some(0xFA00_0000 | ((by >> 1 & 1) as u32) << 24 | signed(by >> 2, 24)?);
        }
        "b" | "bl" => {
            let base = if d.base == "b" {
                0x0A00_0000
            } else {
                0x0B00_0000
            };
            base | signed(away(ops.first()?)? >> 2, 24)?
        }
        "bx" | "blx" => {
            let [Reg(m)] = ops else { return None };
            let link = u32::from(d.base == "blx") << 5;
            0x012F_FF10 | link | r(m)
        }
        "ldr" | "ldrb" | "ldrh" | "ldrsb" | "ldrsh" | "ldrd" | "str" | "strb" | "strh" | "strd" => {
            transfer(&d, ops, at)?
        }
        b if ["ldrex", "strex", "lda", "stl"]
            .iter()
            .any(|x| b.starts_with(x)) =>
        {
            exclusive(&d, ops)?
        }
        // The unprivileged forms are written after the access and have the bit for before it.
        b if b.ends_with('t') && plain(b) != b => {
            let d = Decoded {
                base: plain(b),
                ..d
            };
            transfer(&d, ops, at)? & !(1 << 24) | 1 << 21
        }
        "mcr" if is_barrier(ops) => barrier_code(ops)? & 0x0FFF_FFFF,
        "mrc" => thread_code(ops)? & 0x0FFF_FFFF,
        b if b.starts_with("ldm") || b.starts_with("stm") || b == "push" || b == "pop" => {
            multiple(&d, ops)?
        }
        "clz" | "rev" | "rev16" | "revsh" | "rbit" => {
            let [Reg(rd), Reg(m)] = ops else { return None };
            let base = match d.base {
                "clz" => 0x016F_0F10,
                "rev" => 0x06BF_0F30,
                "rev16" => 0x06BF_0FB0,
                "revsh" => 0x06FF_0FB0,
                _ => 0x06FF_0F30,
            };
            base | r(rd) << 12 | r(m)
        }
        "ubfx" | "sbfx" | "bfi" | "bfc" => {
            let (rd, rn, lsb, width) = bit_range(ops)?;
            let (base, top) = match d.base {
                "ubfx" => (0x07E0_0050, width - 1),
                "sbfx" => (0x07A0_0050, width - 1),
                _ => (0x07C0_0010, lsb + width - 1),
            };
            base | top << 16 | r(rd) << 12 | lsb << 7 | rn
        }
        "uxtb" | "uxth" | "sxtb" | "sxth" | "uxtab" | "uxtah" | "sxtab" | "sxtah" => {
            let (rd, rn, rm, turn) = extend(d.base, ops)?;
            let base = match (d.base.starts_with('s'), d.base.ends_with('b')) {
                (true, true) => 0x06A0_0070,
                (true, false) => 0x06B0_0070,
                (false, true) => 0x06E0_0070,
                (false, false) => 0x06F0_0070,
            };
            base | rn << 16 | rd << 12 | turn << 10 | rm
        }
        b if dsp::BASES.contains(&b) => parallel(&d, ops)?,
        "ssat" | "usat" => {
            let [Reg(rd), Imm(bits), Reg(n), rest @ ..] = ops else {
                return None;
            };
            let by = match rest {
                [] => 0,
                [Operand::Modifier(Modifier::Shift(kind, by))] => {
                    u32::from(by % 32) << 7 | u32::from(*kind == Shift::Asr) << 6
                }
                _ => return None,
            };
            let (base, bits) = if d.base == "ssat" {
                (0x06A0_0010, *bits as u32 - 1)
            } else {
                (0x06E0_0010, *bits as u32)
            };
            base | bits << 16 | r(rd) << 12 | by | r(n)
        }
        "adr" => {
            let [Reg(rd), label] = ops else { return None };
            let by = away(label)?;
            let base = if by < 0 { 0x024F_0000 } else { 0x028F_0000 };
            base | r(rd) << 12 | immediate(by.unsigned_abs() as u32)?
        }
        "mrs" => match ops {
            [Reg(rd), _] => 0x010F_0000 | r(rd) << 12,
            _ => return None,
        },
        "msr" => {
            let [Sym(name, 0), from] = ops else {
                return None;
            };
            let to = 0x0120_F000 | u32::from(status(name)?) << 18;
            match from {
                Reg(n) => to | r(n),
                Imm(n) => to | 1 << 25 | immediate(*n as u32)?,
                _ => return None,
            }
        }
        "svc" | "swi" | "udf" | "bkpt" => {
            let [Imm(n)] = ops else { return None };
            let n = *n as u32;
            match d.base {
                "udf" => 0x07F0_00F0 | n >> 4 << 8 | n & 15,
                "bkpt" => 0x0120_0070 | n >> 4 << 8 | n & 15,
                _ => 0x0F00_0000 | n,
            }
        }
        b if b.starts_with("mul")
            || b.starts_with("ml")
            || b.starts_with("um")
            || b.starts_with("sm")
            || b.ends_with("div") && !b.starts_with('v') =>
        {
            multiply(&d, ops)?
        }
        b if vfp::is_transfer(b) && !i.mnemonic.ends_with(".16") => vfp::encode(&d, ops, at)?,
        b if b.starts_with("crc") => {
            let [Reg(rd), Reg(rn), Reg(rm)] = ops else {
                return None;
            };
            let (size, castagnoli) = checksum(b);
            let kind = size << 21 | castagnoli << 9;
            0x0100_0040 | kind | r(rn) << 16 | r(rd) << 12 | r(rm)
        }
        b if b.starts_with('v') || is_crypto(b) => {
            let code = neon::encode(&d, &i.mnemonic, ops)?;
            // The top bits are set only in the ones that take no condition.
            if code >> 28 != 0 {
                return Some(code);
            }
            code
        }
        _ => data(&d, ops)?,
    };
    always(code)
}

/// The size of `crc32b` and the rest, and whether it is a `crc32c` one.
pub(super) fn checksum(base: &str) -> (u32, u32) {
    let size = match base.as_bytes()[base.len() - 1] {
        b'b' => 0,
        b'h' => 1,
        _ => 2,
    };
    (size, u32::from(base.starts_with("crc32c")))
}

/// The registers of `uxtab rd, rn, rm, ror #n` and its kind, and the rotation in bytes.
pub(super) fn extend(base: &str, ops: &[Operand]) -> Option<(u32, u32, u32, u32)> {
    let (ops, turn) = match ops {
        [
            front @ ..,
            Operand::Modifier(Modifier::Shift(Shift::Ror, by)),
        ] => (front, u32::from(*by) / 8),
        _ => (ops, 0),
    };
    match ops {
        [Reg(d)] => Some((r(d), 15, r(d), turn)),
        [Reg(d), Reg(m)] if base.len() == 4 => Some((r(d), 15, r(m), turn)),
        [Reg(d), Reg(m)] => Some((r(d), r(d), r(m), turn)),
        [Reg(d), Reg(n), Reg(m)] => Some((r(d), r(n), r(m), turn)),
        _ => None,
    }
}
