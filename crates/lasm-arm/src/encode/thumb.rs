use super::a32::{extend, halves, list, registers, status};
use super::vfp;
use super::{At, barrier, cond, neon, r, signed, unsigned};
use crate::a32::decode::{Decoded, decode, is_barrier, is_crypto, plain};
use crate::a32::dsp::{self, Kind};
use crate::a64::parser::{Gpr, Instruction, Modifier, Offset, Operand, PC, Reloc, SP, Shift};
use crate::common::cond::Cond;
use Operand::{Imm, Mem, Reg, Regs, Sym, Writeback};

/// A modified immediate, with its bits where `i:imm3:imm8` go.
fn immediate(v: u32) -> Option<u32> {
    let b = v & 0xFF;
    let high = v >> 8 & 0xFF;
    let code = if v <= 0xFF {
        v
    } else if v == b * 0x0001_0001 {
        1 << 8 | b
    } else if v == high * 0x0100_0100 {
        2 << 8 | high
    } else if v == b * 0x0101_0101 {
        3 << 8 | b
    } else {
        let turn = v.leading_zeros() + 8;
        let byte = v.rotate_left(turn);
        if byte > 0xFF {
            return None;
        }
        turn << 7 | byte & 0x7F
    };
    Some(spread(code))
}

/// A 12-bit field as `i:imm3:imm8`.
fn spread(v: u32) -> u32 {
    (v >> 11 & 1) << 26 | (v >> 8 & 7) << 12 | v & 0xFF
}

/// A shift amount as `imm3` and `imm2` with the kind, in place.
fn shifted(by: Option<&Modifier>) -> Option<u32> {
    let (kind, by) = match by {
        None => return Some(0),
        Some(Modifier::Shift(_, 0)) => return Some(0),
        Some(Modifier::Shift(kind, by)) => (*kind as u32, u32::from(by % 32)),
        Some(Modifier::Rrx) => (3, 0),
        Some(_) => return None,
    };
    Some((by >> 2) << 12 | (by & 3) << 6 | kind << 4)
}

/// `op{s} rd, rn, #imm` or `op{s} rd, rn, rm, shift` in the 32-bit form.
fn data(op: u32, sets: bool, rd: u32, rn: u32, rest: &[Operand]) -> Option<u32> {
    let head = op << 21 | u32::from(sets) << 20 | rn << 16 | rd << 8;
    match rest {
        [Imm(v)] => {
            let v = *v as u32;
            let turned = || {
                let (other, value) = match op {
                    8 => (13, v.wrapping_neg()),
                    13 => (8, v.wrapping_neg()),
                    0 => (1, !v),
                    1 => (0, !v),
                    2 => (3, !v),
                    3 => (2, !v),
                    10 => (11, !v),
                    11 => (10, !v),
                    _ => return None,
                };
                Some(head ^ (op ^ other) << 21 | immediate(value)?)
            };
            let code = immediate(v).map(|f| head | f).or_else(turned)?;
            Some(0xF000_0000 | code)
        }
        [Reg(m)] => Some(0xEA00_0000 | head | r(m)),
        [Reg(m), Operand::Modifier(Modifier::ShiftReg(kind, s))] if op == 2 && rn == 15 => {
            let sets = u32::from(sets) << 20;
            Some(0xFA00_F000 | (*kind as u32) << 21 | sets | r(m) << 16 | rd << 8 | r(s))
        }
        [Reg(m), Operand::Modifier(by)] => Some(0xEA00_0000 | head | shifted(Some(by))? | r(m)),
        _ => None,
    }
}

/// The destination, first source and rest of a data instruction whose destination may be left out.
fn split(ops: &[Operand]) -> Option<(&Gpr, &Gpr, &[Operand])> {
    match ops {
        [Reg(d), rest @ ..] if matches!(rest, [_] | [_, Operand::Modifier(_)]) => {
            Some((d, d, rest))
        }
        [Reg(d), Reg(n), rest @ ..] => Some((d, n, rest)),
        _ => None,
    }
}

fn wide_data(d: &Decoded, i: &Instruction) -> Option<u32> {
    let ops = i.operands.as_slice();
    let plain = |base: u32, rd: u32, rn: u32, v: i64| {
        Some(base | rn << 16 | rd << 8 | spread(unsigned(v, 12)?))
    };
    let op = match d.base {
        "and" | "tst" => 0,
        "bic" => 1,
        "orr" | "mov" => 2,
        "orn" | "mvn" => 3,
        "eor" | "teq" => 4,
        "add" | "cmn" => 8,
        "adc" => 10,
        "sbc" => 11,
        "sub" | "cmp" => 13,
        "rsb" | "neg" => 14,
        _ => return None,
    };
    match d.base {
        "tst" | "teq" | "cmp" | "cmn" => match ops {
            [Reg(n), rest @ ..] => data(op, true, 15, r(n), rest),
            _ => None,
        },
        "neg" => match ops {
            [Reg(rd), Reg(n)] => data(op, d.s, r(rd), r(n), &[Imm(0)]),
            _ => None,
        },
        "mov" | "mvn" => {
            let [Reg(rd), rest @ ..] = ops else {
                return None;
            };
            let code = data(op, d.s, r(rd), 15, rest);
            match rest {
                [Imm(v)] if code.is_none() && d.base == "mov" && !d.s => {
                    half(0xF240_0000, r(rd), *v as u32)
                }
                _ => code,
            }
        }
        _ => {
            let (rd, rn, rest) = split(ops)?;
            if let ("add" | "sub", [Imm(v)]) = (d.base, rest) {
                let sub = d.base == "sub";
                let short = i.mnemonic.starts_with("addw") || i.mnemonic.starts_with("subw");
                let encodes = immediate(*v as u32).is_some()
                    || immediate((*v as u32).wrapping_neg()).is_some();
                if short || rn.n == PC || !encodes && !d.s {
                    let sub = sub != (*v < 0);
                    let base = if sub { 0xF2A0_0000 } else { 0xF200_0000 };
                    return plain(base, r(rd), r(rn), v.abs());
                }
            }
            data(op, d.s, r(rd), r(rn), rest)
        }
    }
}

fn half(base: u32, rd: u32, v: u32) -> Option<u32> {
    let v = unsigned(v.into(), 16)?;
    Some(base | v >> 12 << 16 | rd << 8 | spread(v & 0xFFF))
}

/// The kind of a single access: its bits in the 16-bit register form and in the 32-bit form.
fn access(base: &str) -> Option<(u32, u32)> {
    Some(match base {
        "str" => (0, 0xF840_0000),
        "strh" => (1, 0xF820_0000),
        "strb" => (2, 0xF800_0000),
        "ldrsb" => (3, 0xF910_0000),
        "ldr" => (4, 0xF850_0000),
        "ldrh" => (5, 0xF830_0000),
        "ldrb" => (6, 0xF810_0000),
        "ldrsh" => (7, 0xF930_0000),
        _ => return None,
    })
}

/// The address a load from a label or for a literal reads, or the `mov` that replaces it.
fn loaded(d: &Decoded, ops: &[Operand], at: &At) -> Option<Result<i64, u32>> {
    match ops {
        [Reg(_), o @ Sym(..)] => Some(Ok(at.address(o)?)),
        [Reg(t), Operand::Literal(value)] => match at.pool {
            Some(target) => Some(Ok(target.into())),
            None => {
                let i = Instruction {
                    mnemonic: "mov".into(),
                    operands: vec![Reg(*t), value.as_ref().clone()],
                };
                let mov = Decoded { base: "mov", ..*d };
                Some(Err(wide_data(&mov, &i)?))
            }
        },
        _ => None,
    }
}

fn aligned_pc(at: &At) -> i64 {
    (at.pc as i64 + 4) & !3
}

fn wide_transfer(d: &Decoded, ops: &[Operand], at: &At) -> Option<u32> {
    if let Some(found) = loaded(d, ops, at) {
        let [Reg(t), ..] = ops else { return None };
        let by = match found {
            Ok(target) => target - aligned_pc(at),
            Err(code) => return Some(code),
        };
        let up = u32::from(by >= 0) << 23;
        return Some(access(d.base)?.1 | up | 15 << 16 | r(t) << 12 | unsigned(by.abs(), 12)?);
    }
    let [Reg(t), Mem { base, offset, pre }, post @ ..] = ops else {
        return None;
    };
    let code = access(d.base)?.1 | r(base) << 16 | r(t) << 12;
    let small = |n: i64, mode: u32| {
        Some(code | 0x800 | mode | u32::from(n >= 0) << 9 | unsigned(n.abs(), 8)?)
    };
    match (offset, post) {
        (_, [Imm(n)]) => small(*n, 1 << 8),
        (Offset::Imm(n), []) if *pre => small(*n, 1 << 10 | 1 << 8),
        (Offset::Imm(n), []) if base.n == PC => {
            Some(code | u32::from(*n >= 0) << 23 | unsigned(n.abs(), 12)?)
        }
        (Offset::Imm(n), []) if *n < 0 => small(*n, 1 << 10),
        (Offset::Imm(n), []) => Some(code | 1 << 23 | unsigned(*n, 12)?),
        (Offset::Reg(m, by), []) => {
            let by = match by {
                None => 0,
                Some(Modifier::Shift(Shift::Lsl, by)) => u32::from(*by),
                Some(_) => return None,
            };
            Some(code | by << 4 | r(m))
        }
        _ => None,
    }
}

fn doubleword(d: &Decoded, ops: &[Operand], at: &At) -> Option<u32> {
    let [Reg(t), rest @ ..] = ops else {
        return None;
    };
    let (t2, rest) = match rest {
        [Reg(t2), rest @ ..] => (r(t2), rest),
        _ => (r(t) + 1, rest),
    };
    let load = u32::from(d.base == "ldrd") << 20;
    let (rn, by, mode) = match rest {
        [o @ Sym(..)] => (15, at.address(o)? - aligned_pc(at), 1 << 24),
        [Mem { base, .. }, Imm(n)] => (r(base), *n, 1 << 21),
        [
            Mem {
                base,
                offset: Offset::Imm(n),
                pre,
            },
        ] => (r(base), *n, 1 << 24 | u32::from(*pre) << 21),
        _ => return None,
    };
    let up = u32::from(by >= 0) << 23;
    let field = unsigned(by.abs() >> 2, 8)?;
    Some(0xE840_0000 | load | mode | up | rn << 16 | r(t) << 12 | t2 << 8 | field)
}

fn exclusive(d: &Decoded, ops: &[Operand]) -> Option<u32> {
    let (Mem { base, offset, .. }, regs) = ops.split_last()? else {
        return None;
    };
    let n = r(base) << 16;
    let Offset::Imm(by) = offset else {
        return None;
    };
    Some(match (d.base, regs) {
        ("ldrex", [Reg(t)]) => 0xE850_0F00 | n | r(t) << 12 | unsigned(by >> 2, 8)?,
        ("strex", [Reg(s), Reg(t)]) => {
            0xE840_0000 | n | r(t) << 12 | r(s) << 8 | unsigned(by >> 2, 8)?
        }
        ("ldrexb", [Reg(t)]) => 0xE8D0_0F4F | n | r(t) << 12,
        ("ldrexh", [Reg(t)]) => 0xE8D0_0F5F | n | r(t) << 12,
        ("ldrexd", [Reg(t), Reg(u)]) => 0xE8D0_007F | n | r(t) << 12 | r(u) << 8,
        ("lda", [Reg(t)]) => 0xE8D0_0FAF | n | r(t) << 12,
        ("ldab", [Reg(t)]) => 0xE8D0_0F8F | n | r(t) << 12,
        ("ldah", [Reg(t)]) => 0xE8D0_0F9F | n | r(t) << 12,
        ("stl", [Reg(t)]) => 0xE8C0_0FAF | n | r(t) << 12,
        ("stlb", [Reg(t)]) => 0xE8C0_0F8F | n | r(t) << 12,
        ("stlh", [Reg(t)]) => 0xE8C0_0F9F | n | r(t) << 12,
        ("ldaex", [Reg(t)]) => 0xE8D0_0FEF | n | r(t) << 12,
        ("ldaexb", [Reg(t)]) => 0xE8D0_0FCF | n | r(t) << 12,
        ("ldaexh", [Reg(t)]) => 0xE8D0_0FDF | n | r(t) << 12,
        ("ldaexd", [Reg(t), Reg(u)]) => 0xE8D0_00FF | n | r(t) << 12 | r(u) << 8,
        ("stlex", [Reg(s), Reg(t)]) => 0xE8C0_0FE0 | n | r(t) << 12 | r(s),
        ("stlexb", [Reg(s), Reg(t)]) => 0xE8C0_0FC0 | n | r(t) << 12 | r(s),
        ("stlexh", [Reg(s), Reg(t)]) => 0xE8C0_0FD0 | n | r(t) << 12 | r(s),
        ("stlexd", [Reg(s), Reg(t), Reg(u)]) => 0xE8C0_00F0 | n | r(t) << 12 | r(u) << 8 | r(s),
        ("strexb", [Reg(s), Reg(t)]) => 0xE8C0_0F40 | n | r(t) << 12 | r(s),
        ("strexh", [Reg(s), Reg(t)]) => 0xE8C0_0F50 | n | r(t) << 12 | r(s),
        ("strexd", [Reg(s), Reg(t), Reg(u)]) => 0xE8C0_0070 | n | r(t) << 12 | r(u) << 8 | r(s),
        _ => return None,
    })
}

fn unprivileged(base: &str, ops: &[Operand]) -> Option<u32> {
    let [
        Reg(t),
        Mem {
            base: n,
            offset: Offset::Imm(by),
            ..
        },
    ] = ops
    else {
        return None;
    };
    let code = match base {
        "ldrt" => 0xF850_0E00,
        "ldrbt" => 0xF810_0E00,
        "ldrht" => 0xF830_0E00,
        "ldrsbt" => 0xF910_0E00,
        "ldrsht" => 0xF930_0E00,
        "strt" => 0xF840_0E00,
        "strbt" => 0xF800_0E00,
        _ => 0xF820_0E00,
    };
    Some(code | r(n) << 16 | r(t) << 12 | unsigned(*by, 8)?)
}

fn wide_multiple(d: &Decoded, ops: &[Operand]) -> Option<u32> {
    let (base, write, regs) = match ops {
        [Regs(regs)] => (13, 1, regs),
        [Writeback(b), Regs(regs)] => (r(b), 1, regs),
        [Reg(b), Regs(regs)] => (r(b), 0, regs),
        _ => return None,
    };
    let load = d.base.starts_with("ld") || d.base == "pop";
    let down = matches!(d.base, "push" | "ldmdb" | "ldmea" | "stmdb" | "stmfd");
    if !down && matches!(&d.base[3..], "ib" | "da" | "ed" | "fa") {
        return None;
    }
    if let [one] = regs.as_slice() {
        let code = if load { 0xF850_0000 } else { 0xF840_0000 } | base << 16 | r(one) << 12;
        return Some(match (down, write) {
            (true, 1) => code | 0xD04,
            (true, _) => code | 0xC04,
            (false, 1) => code | 0xB04,
            (false, _) => code | 1 << 23,
        });
    }
    let mode = if down { 0xE900_0000 } else { 0xE880_0000 };
    Some(mode | write << 21 | u32::from(load) << 20 | base << 16 | list(regs))
}

fn multiply(d: &Decoded, ops: &[Operand]) -> Option<u32> {
    let regs: Option<Vec<u32>> = (ops.iter())
        .map(|o| match o {
            Reg(g) => Some(r(g)),
            _ => None,
        })
        .collect();
    let [a, b, c, e] = match (d.base, regs?.as_slice()) {
        ("mul", &[a, b]) => [a, b, a, 15],
        ("sdiv" | "udiv", &[a, b]) => [a, a, b, 15],
        (_, &[a, b, c]) => [a, b, c, 15],
        (_, &[a, b, c, e]) => [a, b, c, e],
        _ => return None,
    };
    let three = |base: u32| Some(base | b << 16 | e << 12 | a << 8 | c);
    let long = |base: u32| Some(base | c << 16 | a << 12 | b << 8 | e);
    match d.base {
        "mul" | "mla" => three(0xFB00_0000),
        "mls" => three(0xFB00_0010),
        "sdiv" => three(0xFB90_F0F0),
        "udiv" => three(0xFBB0_F0F0),
        "smull" => long(0xFB80_0000),
        "umull" => long(0xFBA0_0000),
        "smlal" => long(0xFBC0_0000),
        "umlal" => long(0xFBE0_0000),
        "umaal" => long(0xFBE0_0060),
        "smmul" | "smmla" => three(0xFB50_0000),
        "smmulr" | "smmlar" => three(0xFB50_0010),
        "smmls" => three(0xFB60_0000),
        "smmlsr" => three(0xFB60_0010),
        base => {
            let (n, m) = halves(base);
            let (n, m) = (u32::from(n) << 5, u32::from(m) << 4);
            match &base[..5] {
                "smulw" | "smlaw" => three(0xFB30_0000 | m),
                "smlal" => long(0xFBC0_0080 | n | m),
                _ => three(0xFB10_0000 | n | m),
            }
        }
    }
}

fn parallel(d: &Decoded, ops: &[Operand]) -> Option<u32> {
    let base = d.base;
    let ([rd, rn, rm, ra], by) = registers(base, ops)?;
    let plain = rn << 16 | rd << 8 | rm;
    if let Some((signed, kind, op)) = dsp::parallel(base) {
        let op = match op {
            "add8" => 0,
            "add16" => 1,
            "asx" => 2,
            "sub8" => 4,
            "sub16" => 5,
            _ => 6,
        };
        let kind = match kind {
            Kind::Wrap => 0,
            Kind::Saturate => 1,
            Kind::Halve => 2,
        };
        return Some(0xFA80_F000 | op << 20 | u32::from(!signed) << 6 | kind << 4 | plain);
    }
    let crossed = u32::from(base.ends_with('x')) << 4;
    let product = plain | ra << 12 | crossed;
    // `rd` and `rn` are the low and high words here.
    let long = rm << 16 | rd << 12 | rn << 8 | ra | crossed;
    let pack = |by: u32| 0xEAC0_0000 | (by >> 2) << 12 | (by & 3) << 6;
    Some(match base.trim_end_matches('x') {
        "qadd" => 0xFA80_F080 | plain,
        "qdadd" => 0xFA80_F090 | plain,
        "qsub" => 0xFA80_F0A0 | plain,
        "qdsub" => 0xFA80_F0B0 | plain,
        "sel" => 0xFAA0_F080 | plain,
        "pkhtb" if ops.len() == 4 => pack(by % 32) | 1 << 5 | plain,
        "pkhtb" => pack(0) | rm << 16 | rd << 8 | rn,
        "pkhbt" => pack(by) | plain,
        "ssat16" => 0xF320_0000 | rn << 16 | rd << 8 | by,
        "usat16" => 0xF3A0_0000 | rn << 16 | rd << 8 | by,
        "sxtb16" | "sxtab16" => 0xFA20_F080 | (by / 8) << 4 | plain,
        "uxtb16" | "uxtab16" => 0xFA30_F080 | (by / 8) << 4 | plain,
        "smuad" | "smlad" => 0xFB20_0000 | product,
        "smusd" | "smlsd" => 0xFB40_0000 | product,
        "smlald" => 0xFBC0_00C0 | long,
        "smlsld" => 0xFBD0_00C0 | long,
        "usad8" | "usada8" => 0xFB70_0000 | product,
        _ => return None,
    })
}

/// A 32-bit branch's offset with its two bits folded into J1 and J2.
fn far(by: i64) -> Option<u32> {
    let v = signed(by >> 1, 24)?;
    let s = v >> 23 & 1;
    let j1 = !(v >> 22 ^ s) & 1;
    let j2 = !(v >> 21 ^ s) & 1;
    Some(s << 26 | j1 << 13 | j2 << 11 | (v >> 11 & 0x3FF) << 16 | v & 0x7FF)
}

fn wide(d: &Decoded, i: &Instruction, at: &At) -> Option<u32> {
    let ops = i.operands.as_slice();
    let away = |o: &Operand| Some(at.address(o)? - (at.pc as i64 + 4));
    Some(match d.base {
        "b" if d.cond != Cond::Al && !at.in_it => {
            let v = signed(away(ops.first()?)? >> 1, 20)?;
            let (s, j2, j1) = (v >> 19 & 1, v >> 18 & 1, v >> 17 & 1);
            let low = j1 << 13 | j2 << 11 | v & 0x7FF;
            0xF000_8000 | s << 26 | cond(d.cond) << 22 | (v >> 11 & 0x3F) << 16 | low
        }
        "b" => 0xF000_9000 | far(away(ops.first()?)?)?,
        "bl" if !at.switches => 0xF000_D000 | far(away(ops.first()?)?)?,
        "bl" | "blx" => 0xF000_C000 | far(at.address(ops.first()?)? - aligned_pc(at))?,
        "lsl" | "lsr" | "asr" | "ror" | "rrx" => {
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
            data(2, d.s, r(rd), 15, &[Reg(*rm), Operand::Modifier(by)])?
        }
        "movw" | "movt" => {
            let [Reg(rd), value] = ops else { return None };
            let v = match value {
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
            };
            let base = if d.base == "movw" {
                0xF240_0000
            } else {
                0xF2C0_0000
            };
            half(base, r(rd), v)?
        }
        "adr" => {
            let [Reg(rd), label] = ops else { return None };
            let by = at.address(label)? - aligned_pc(at);
            let base = if by < 0 { 0xF2AF_0000 } else { 0xF20F_0000 };
            base | r(rd) << 8 | spread(unsigned(by.abs(), 12)?)
        }
        "ldrd" | "strd" => doubleword(d, ops, at)?,
        b if ["ldrex", "strex", "lda", "stl"]
            .iter()
            .any(|x| b.starts_with(x)) =>
        {
            exclusive(d, ops)?
        }
        b if b.ends_with('t') && plain(b) != b => unprivileged(b, ops)?,
        "mcr" if is_barrier(ops) => super::a32::barrier_code(ops)?,
        "mrc" => super::a32::thread_code(ops)?,
        b if access(b).is_some() => wide_transfer(d, ops, at)?,
        b if b.starts_with("ldm") || b.starts_with("stm") || b == "push" || b == "pop" => {
            wide_multiple(d, ops)?
        }
        "tbb" | "tbh" => {
            let [
                Mem {
                    base,
                    offset: Offset::Reg(m, _),
                    ..
                },
            ] = ops
            else {
                return None;
            };
            0xE8D0_F000 | r(base) << 16 | u32::from(d.base == "tbh") << 4 | r(m)
        }
        "clz" | "rev" | "rev16" | "revsh" | "rbit" => {
            let [Reg(rd), Reg(m)] = ops else { return None };
            let base = match d.base {
                "clz" => 0xFAB0_F080,
                "rev" => 0xFA90_F080,
                "rev16" => 0xFA90_F090,
                "rbit" => 0xFA90_F0A0,
                _ => 0xFA90_F0B0,
            };
            base | r(m) << 16 | r(rd) << 8 | r(m)
        }
        "ubfx" | "sbfx" | "bfi" | "bfc" => {
            let (rd, rn, lsb, width) = match ops {
                [Reg(d), Imm(lsb), Imm(width)] => (d, 15, *lsb as u32, *width as u32),
                [Reg(d), Reg(n), Imm(lsb), Imm(width)] => (d, r(n), *lsb as u32, *width as u32),
                _ => return None,
            };
            let (base, top) = match d.base {
                "ubfx" => (0xF3C0_0000, width - 1),
                "sbfx" => (0xF340_0000, width - 1),
                _ => (0xF360_0000, lsb + width - 1),
            };
            base | rn << 16 | (lsb >> 2) << 12 | r(rd) << 8 | (lsb & 3) << 6 | top
        }
        "uxtb" | "uxth" | "sxtb" | "sxth" | "uxtab" | "uxtah" | "sxtab" | "sxtah" => {
            let (rd, rn, rm, turn) = extend(d.base, ops)?;
            let base = match (d.base.starts_with('s'), d.base.ends_with('b')) {
                (true, true) => 0xFA40_F080,
                (true, false) => 0xFA00_F080,
                (false, true) => 0xFA50_F080,
                (false, false) => 0xFA10_F080,
            };
            base | rn << 16 | rd << 8 | turn << 4 | rm
        }
        b if dsp::BASES.contains(&b) => parallel(d, ops)?,
        "ssat" | "usat" => {
            let [Reg(rd), Imm(bits), Reg(n), rest @ ..] = ops else {
                return None;
            };
            let by = match rest {
                [] => 0,
                [Operand::Modifier(Modifier::Shift(kind, by))] => {
                    let by = u32::from(by % 32);
                    (by >> 2) << 12 | (by & 3) << 6 | u32::from(*kind == Shift::Asr) << 21
                }
                _ => return None,
            };
            let (base, bits) = if d.base == "ssat" {
                (0xF300_0000, *bits as u32 - 1)
            } else {
                (0xF380_0000, *bits as u32)
            };
            base | r(n) << 16 | r(rd) << 8 | by | bits
        }
        "mrs" => match ops {
            [Reg(rd), _] => 0xF3EF_8000 | r(rd) << 8,
            _ => return None,
        },
        "msr" => match ops {
            [Sym(name, 0), Reg(n)] => 0xF380_8000 | r(n) << 16 | u32::from(status(name)?) << 10,
            _ => return None,
        },
        "udf" => {
            let [Imm(n)] = ops else { return None };
            let n = unsigned(*n, 16)?;
            0xF7F0_A000 | n >> 12 << 16 | n & 0xFFF
        }
        _ => wide_data(d, i).or_else(|| multiply(d, ops))?,
    })
}

fn narrow(d: &Decoded, ops: &[Operand], at: &At) -> Option<u32> {
    let low = |g: &Gpr| r(g) & 7;
    let two = |op: u32, d: &Gpr, m: &Gpr| 0x4000 | op << 6 | low(m) << 3 | low(d);
    let away = |o: &Operand| Some(at.address(o)? - (at.pc as i64 + 4));
    let high = |op: u32, d: &Gpr, m: &Gpr| op | (r(d) >> 3) << 7 | r(m) << 3 | low(d);
    // A single-register `ldm` or `stm` without `!` is a plain load or store.
    let word = |load: u32, t: &Gpr, n: &Gpr| 0x6000 | load << 11 | low(n) << 3 | low(t);
    Some(match (d.base, ops) {
        ("b", [o]) if d.cond != Cond::Al && !at.in_it => {
            0xD000 | cond(d.cond) << 8 | signed(away(o)? >> 1, 8)?
        }
        ("b", [o]) => 0xE000 | signed(away(o)? >> 1, 11)?,
        ("bx", [Reg(m)]) => 0x4700 | r(m) << 3,
        ("blx", [Reg(m)]) => 0x4780 | r(m) << 3,
        ("cbz" | "cbnz", [Reg(n), o]) => {
            let by = unsigned(away(o)? >> 1, 6)?;
            let base = if d.base == "cbz" { 0xB100 } else { 0xB900 };
            base | by >> 5 << 9 | (by & 31) << 3 | low(n)
        }
        ("svc" | "swi", [Imm(n)]) => 0xDF00 | unsigned(*n, 8)?,
        ("bkpt", [Imm(n)]) => 0xBE00 | unsigned(*n, 8)?,
        ("udf", [Imm(n)]) => 0xDE00 | unsigned(*n, 8)?,
        ("mov", [Reg(t), Reg(m)]) if d.s => low(m) << 3 | low(t),
        ("mov", [Reg(t), Reg(m)]) => high(0x4600, t, m),
        ("mov", [Reg(d), Imm(v)]) => 0x2000 | low(d) << 8 | unsigned(*v, 8)?,
        ("mov", [Reg(d), Reg(m), Operand::Modifier(Modifier::Shift(kind, by))]) => {
            (*kind as u32) << 11 | u32::from(by % 32) << 6 | low(m) << 3 | low(d)
        }
        ("mvn", [Reg(d), Reg(m)]) => two(15, d, m),
        ("neg", [Reg(d), Reg(m)]) | ("rsb", [Reg(d), Reg(m), Imm(0)]) => two(9, d, m),
        ("rsb", [Reg(d), Imm(0)]) => two(9, d, d),
        ("and" | "eor" | "orr" | "adc" | "bic" | "sbc" | "mul", _) => {
            let op = match d.base {
                "and" => 0,
                "eor" => 1,
                "adc" => 5,
                "sbc" => 6,
                "orr" => 12,
                "mul" => 13,
                _ => 14,
            };
            match ops {
                [Reg(d), Reg(m)] => two(op, d, m),
                [Reg(d), Reg(n), Reg(m)] => two(op, d, if d == n { m } else { n }),
                _ => return None,
            }
        }
        ("tst", [Reg(n), Reg(m)]) => two(8, n, m),
        ("cmn", [Reg(n), Reg(m)]) => two(11, n, m),
        ("cmp", [Reg(n), Imm(v)]) => 0x2800 | low(n) << 8 | unsigned(*v, 8)?,
        ("cmp", [Reg(n), Reg(m)]) if r(n) < 8 && r(m) < 8 => two(10, n, m),
        ("cmp", [Reg(n), Reg(m)]) => high(0x4500, n, m),
        ("lsl" | "lsr" | "asr" | "ror", _) => {
            let (t, m, by) = match ops {
                [Reg(t), by] => (t, t, by),
                [Reg(t), Reg(m), by] => (t, m, by),
                _ => return None,
            };
            let (kind, by_register) = match d.base {
                "lsl" => (0, 2),
                "lsr" => (1, 3),
                "asr" => (2, 4),
                _ => (3, 7),
            };
            match by {
                Imm(n) => kind << 11 | (*n as u32 & 31) << 6 | low(m) << 3 | low(t),
                Reg(s) => two(by_register, t, s),
                _ => return None,
            }
        }
        ("add" | "sub", _) => short_add(d, ops)?,
        ("adr", [Reg(d), o]) => {
            0xA000 | low(d) << 8 | unsigned((at.address(o)? - aligned_pc(at)) >> 2, 8)?
        }
        ("uxtb" | "uxth" | "sxtb" | "sxth" | "rev" | "rev16" | "revsh", _) => {
            let (t, m) = match ops {
                [Reg(t)] => (t, t),
                [Reg(t), Reg(m)] => (t, m),
                _ => return None,
            };
            let base = match d.base {
                "sxth" => 0xB200,
                "sxtb" => 0xB240,
                "uxth" => 0xB280,
                "uxtb" => 0xB2C0,
                "rev" => 0xBA00,
                "rev16" => 0xBA40,
                _ => 0xBAC0,
            };
            base | low(m) << 3 | low(t)
        }
        ("push", [Regs(regs)]) => {
            let all = list(regs);
            0xB400 | (all >> 14 & 1) << 8 | all & 0xFF
        }
        ("pop", [Regs(regs)]) => {
            let all = list(regs);
            0xBC00 | (all >> 15) << 8 | all & 0xFF
        }
        (_, [Writeback(b), Regs(regs)]) => {
            let load = u32::from(d.base.starts_with("ld"));
            if b.n == SP {
                return match (load, regs.as_slice()) {
                    (1, _) => Some(0xBC00 | list(regs)),
                    _ => None,
                };
            }
            0xC000 | load << 11 | low(b) << 8 | list(regs)
        }
        (_, [Reg(b), Regs(regs)]) => {
            let load = u32::from(d.base.starts_with("ld"));
            match regs.as_slice() {
                [t] => word(load, t, b),
                _ => 0xC000 | load << 11 | low(b) << 8 | list(regs),
            }
        }
        ("ldr", [Reg(t), Sym(..) | Operand::Literal(_)]) => match loaded(d, ops, at)? {
            Ok(target) => 0x4800 | low(t) << 8 | unsigned((target - aligned_pc(at)) >> 2, 8)?,
            // Without Thumb-2 only a `movs` is there to load a small constant.
            Err(_) => match &ops[1] {
                Operand::Literal(value) => match value.as_ref() {
                    Imm(v) => 0x2000 | low(t) << 8 | unsigned(*v, 8)?,
                    _ => return None,
                },
                _ => return None,
            },
        },
        (_, [Reg(t), Mem { base, offset, .. }]) => {
            let load = u32::from(d.base.starts_with("ld"));
            match offset {
                Offset::Reg(m, None) => {
                    let kind = access(d.base)?.0;
                    0x5000 | kind << 9 | low(m) << 6 | low(base) << 3 | low(t)
                }
                Offset::Imm(n) if base.n == SP || base.n == PC => {
                    let head = if base.n == PC {
                        0x4800
                    } else {
                        0x9000 | load << 11
                    };
                    head | low(t) << 8 | unsigned(n >> 2, 8)?
                }
                Offset::Imm(n) => {
                    let (head, scale) = match d.base {
                        "ldr" | "str" => (0x6000, 2),
                        "ldrb" | "strb" => (0x7000, 0),
                        _ => (0x8000, 1),
                    };
                    let by = unsigned(n >> scale, 5)?;
                    head | load << 11 | by << 6 | low(base) << 3 | low(t)
                }
                _ => return None,
            }
        }
        _ => return None,
    })
}

fn short_add(d: &Decoded, ops: &[Operand]) -> Option<u32> {
    let low = |g: &Gpr| r(g) & 7;
    let sub = u32::from(d.base == "sub");
    let (t, n, second) = match ops {
        [Reg(t), second] => (t, t, second),
        [Reg(t), Reg(n), second] => (t, n, second),
        _ => return None,
    };
    let small = |second: u32| Some(0x1800 | sub << 9 | second << 6 | low(n) << 3 | low(t));
    match second {
        Imm(v) if t.n == SP => Some(0xB000 | sub << 7 | unsigned(v >> 2, 7)?),
        Imm(v) if n.n == SP => Some(0xA800 | low(t) << 8 | unsigned(v >> 2, 8)?),
        Imm(v) if n.n == PC => Some(0xA000 | low(t) << 8 | unsigned(v >> 2, 8)?),
        Imm(v) if t == n => Some(0x3000 | sub << 11 | low(t) << 8 | unsigned(*v, 8)?),
        Imm(v) => Some(small(unsigned(*v, 3)?)? | 1 << 10),
        // In an `it` block, where the short form sets no flags, GAS prefers it.
        Reg(m) if d.cond != Cond::Al && [t, n, m].iter().all(|g| g.n < 8) => small(low(m)),
        Reg(m) if sub == 1 || d.s || t != n && t != m => small(low(m)),
        Reg(m) => {
            let m = if t == n { m } else { n };
            Some(0x4400 | (r(t) >> 3) << 7 | r(m) << 3 | low(t))
        }
        _ => None,
    }
}

fn hint(name: &str, ops: &[Operand], at: &At) -> Option<u32> {
    let plain = name.trim_end_matches(".w").trim_end_matches(".n");
    let which = ["nop", "yield", "wfe", "wfi", "sev", "sevl"];
    if let Some(n) = which.iter().position(|h| *h == plain) {
        let n = n as u32;
        if n == 0 && at.old_nop && at.bytes == 2 {
            return Some(0x46C0);
        }
        return Some(if at.bytes == 2 {
            0xBF00 | n << 4
        } else {
            0xF3AF_8000 | n
        });
    }
    if let (Some(rest), [Sym(c, 0)]) = (plain.strip_prefix("it"), ops) {
        let first = cond(Cond::parse(&c.to_ascii_lowercase())?);
        let mut mask = 0;
        for (k, way) in rest.bytes().enumerate() {
            mask |= (first & 1 ^ u32::from(way == b'e')) << (3 - k);
        }
        return Some(0xBF00 | first << 4 | mask | 1 << (3 - rest.len()));
    }
    Some(match plain {
        "csdb" => 0xF3AF_8014,
        "dbg" => match ops {
            [Imm(n)] => 0xF3AF_80F0 | unsigned(*n, 4)?,
            _ => return None,
        },
        "dmb" => 0xF3BF_8F50 | barrier(ops)?,
        "dsb" => 0xF3BF_8F40 | barrier(ops)?,
        "isb" => 0xF3BF_8F6F,
        "clrex" => 0xF3BF_8F2F,
        "pld" | "pldw" | "pli" => {
            let base = match plain {
                "pld" => 0xF810_F000,
                "pldw" => 0xF830_F000,
                _ => 0xF910_F000,
            };
            let [
                Mem {
                    base: n,
                    offset: Offset::Imm(by),
                    ..
                },
            ] = ops
            else {
                return None;
            };
            let base = base | r(n) << 16;
            if *by < 0 {
                base | 0xC00 | unsigned(-by, 8)?
            } else {
                base | 1 << 23 | unsigned(*by, 12)?
            }
        }
        _ => return None,
    })
}

pub(super) fn encode(i: &Instruction, at: &At) -> Option<u32> {
    let ops = i.operands.as_slice();
    if let Some(code) = hint(&i.mnemonic, ops, at) {
        return Some(code);
    }
    let d = decode(&i.mnemonic)?;
    if vfp::is_transfer(d.base) && !i.mnemonic.ends_with(".16") {
        return Some(14 << 28 | vfp::encode(&d, ops, at)?);
    }
    if d.base.starts_with("crc") {
        let [Reg(rd), Reg(rn), Reg(rm)] = ops else {
            return None;
        };
        let (size, castagnoli) = super::a32::checksum(d.base);
        let kind = castagnoli << 20 | size << 4;
        return Some(0xFAC0_F080 | kind | r(rn) << 16 | r(rd) << 8 | r(rm));
    }
    if d.base.starts_with('v') || is_crypto(d.base) {
        return neon::encode(&d, &i.mnemonic, ops).map(neon::thumb);
    }
    if at.bytes == 2 {
        narrow(&d, ops, at)
    } else {
        wide(&d, i, at)
    }
}
