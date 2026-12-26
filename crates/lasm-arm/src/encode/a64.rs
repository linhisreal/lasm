use super::{At, barrier, cond, extension, signed, simd, unsigned, x};
use crate::a64::parser::{
    Extend, Form, Gpr, Instruction, Modifier, Offset, Operand, Reloc, SP, Shift, ZR,
};
use crate::common::cond::Cond;
use Operand::{Imm, Mem, Reg};

const WIDE: u32 = 0x8000_0000;

pub(super) fn sf(g: &Gpr) -> u32 {
    if g.wide { WIDE } else { 0 }
}

pub(super) fn named_cond(o: &Operand) -> Option<u32> {
    match o {
        Operand::Sym(name, 0) => Cond::named(&name.to_ascii_lowercase()).map(cond),
        _ => None,
    }
}

fn shift(kind: Shift) -> u32 {
    kind as u32
}

fn extend(e: Extend) -> u32 {
    e as u32
}

pub(super) fn bitmask(value: u64, wide: bool) -> Option<u32> {
    let value = if wide {
        value
    } else {
        let low = value & 0xFFFF_FFFF;
        low | low << 32
    };
    let mut size = 64u32;
    while size > 2 {
        let half = size / 2;
        let mask = (1u64 << half) - 1;
        if value & mask != value >> half & mask {
            break;
        }
        size = half;
    }
    let mask = u64::MAX >> (64 - size);
    let element = value & mask;
    let ones = element.count_ones();
    if ones == 0 || ones == size {
        return None;
    }
    let run = u64::MAX >> (64 - ones);
    let turn = |v: u64, by: u32| {
        if by == 0 {
            v
        } else {
            (v >> by | v << (size - by)) & mask
        }
    };
    let rotate = (0..size).find(|&by| turn(run, by) == element)?;
    let n = u32::from(size == 64);
    let imms = (!(size * 2 - 1) & 0x3F) | (ones - 1);
    Some(n << 22 | rotate << 16 | imms << 10)
}

fn arith(name: &str, ops: &[Operand], at: &At) -> Option<u32> {
    let zero = |g: &Gpr| Reg(Gpr { n: ZR, ..*g });
    let Reg(first) = ops.first()? else {
        return None;
    };
    // The aliases read or write the zero register.
    let mut full = ops.to_vec();
    match name {
        "cmp" | "cmn" => full.insert(0, zero(first)),
        "neg" | "negs" => full.insert(1, zero(first)),
        _ => {}
    }
    let [Reg(d), Reg(n), second, rest @ ..] = full.as_slice() else {
        return None;
    };
    let mut sub = !matches!(name, "add" | "adds" | "cmn");
    let sets = !matches!(name, "add" | "sub" | "neg");
    let low = x(n) << 5 | x(d) | sf(first);
    let op = |sub: bool| u32::from(sub) << 30 | u32::from(sets) << 29;
    let (value, twelve) = match (second, rest) {
        (Imm(v), []) => (*v, false),
        (Imm(v), [Operand::Modifier(Modifier::Shift(Shift::Lsl, by))]) => (*v, *by == 12),
        (Operand::Reloc(Reloc::Lo12, name, offset), []) => {
            (((at.symbol)(name)? as i64 + offset) & 0xFFF, false)
        }
        (Operand::Reloc(Reloc::Hi12, name, offset), _) => {
            let addr = (at.symbol)(name)? as i64 + offset;
            (addr >> 12 & 0xFFF, true)
        }
        (Reg(m), _) => {
            let stack = n.n == SP || d.n == SP;
            let code = x(m) << 16 | low | op(sub);
            let own = if first.wide {
                Extend::Uxtx
            } else {
                Extend::Uxtw
            };
            return Some(match rest {
                [Operand::Modifier(Modifier::Extend(e, by))] => {
                    code | 0x0B20_0000 | extend(*e) << 13 | u32::from(*by) << 10
                }
                [Operand::Modifier(Modifier::Shift(Shift::Lsl, by))] if stack => {
                    code | 0x0B20_0000 | extend(own) << 13 | u32::from(*by) << 10
                }
                [] if stack => code | 0x0B20_0000 | extend(own) << 13,
                [] => code | 0x0B00_0000,
                [Operand::Modifier(Modifier::Shift(kind, by))] => {
                    code | 0x0B00_0000 | shift(*kind) << 22 | u32::from(*by) << 10
                }
                _ => return None,
            });
        }
        _ => return None,
    };
    let mut value = value;
    if value < 0 {
        (value, sub) = (-value, !sub);
    }
    let (value, high) = if !twelve && value > 0xFFF && value & 0xFFF == 0 {
        (value >> 12, true)
    } else {
        (value, twelve)
    };
    Some(0x1100_0000 | op(sub) | u32::from(high) << 22 | unsigned(value, 12)? << 10 | low)
}

fn logical(name: &str, ops: &[Operand]) -> Option<u32> {
    let Reg(first) = ops.first()? else {
        return None;
    };
    let mut full = ops.to_vec();
    match name {
        "tst" => full.insert(0, Reg(Gpr { n: ZR, ..*first })),
        "mvn" => full.insert(1, Reg(Gpr { n: ZR, ..*first })),
        _ => {}
    }
    let op = match name {
        "and" | "bic" => 0,
        "orr" | "orn" | "mvn" => 1,
        "eor" | "eon" => 2,
        _ => 3,
    };
    let not = matches!(name, "bic" | "bics" | "orn" | "eon" | "mvn");
    let [Reg(d), Reg(n), second, rest @ ..] = full.as_slice() else {
        return None;
    };
    let low = sf(first) | op << 29 | x(n) << 5 | x(d);
    match (second, rest) {
        (Imm(v), []) => {
            let v = if not { !*v } else { *v };
            Some(0x1200_0000 | low | bitmask(v as u64, first.wide)?)
        }
        (Reg(m), _) => {
            let by = match rest {
                [] => 0,
                [Operand::Modifier(Modifier::Shift(kind, by))] => {
                    shift(*kind) << 22 | u32::from(*by) << 10
                }
                _ => return None,
            };
            Some(0x0A00_0000 | low | u32::from(not) << 21 | x(m) << 16 | by)
        }
        _ => None,
    }
}

fn move_wide(value: u64, wide: bool) -> Option<u32> {
    (0..if wide { 4 } else { 2 })
        .find(|hw| value & !(0xFFFF << (16 * hw)) == 0)
        .map(|hw| hw << 21 | ((value >> (16 * hw)) as u32) << 5)
}

fn mov(d: &Gpr, source: &Operand) -> Option<u32> {
    match source {
        Reg(n) if d.n == SP || n.n == SP => Some(0x1100_0000 | sf(d) | x(n) << 5 | x(d)),
        Reg(m) => Some(0x2A00_03E0 | sf(d) | x(m) << 16 | x(d)),
        Imm(v) => {
            let mask = if d.wide { u64::MAX } else { 0xFFFF_FFFF };
            let v = *v as u64 & mask;
            let low = sf(d) | x(d);
            let wide = |v, base: u32| move_wide(v, d.wide).map(|f| base | f);
            let code = (d.n != SP)
                .then(|| wide(v, 0x5280_0000).or_else(|| wide(!v & mask, 0x1280_0000)))
                .flatten()
                .or_else(|| Some(0x3200_03E0 | bitmask(v, d.wide)?))?;
            Some(code | low)
        }
        _ => None,
    }
}

fn bitfield(base: u32, d: &Gpr, n: &Gpr, immr: i64, imms: i64) -> u32 {
    let wide = if d.wide { WIDE | 1 << 22 } else { 0 };
    base | wide | (immr as u32) << 16 | (imms as u32) << 10 | x(n) << 5 | x(d)
}

const SBFM: u32 = 0x1300_0000;
const BFM: u32 = 0x3300_0000;
const UBFM: u32 = 0x5300_0000;

fn fields(name: &str, ops: &[Operand]) -> Option<u32> {
    let (d, n, lsb, width) = match ops {
        [Reg(d), Imm(lsb), Imm(width)] => (d, &Gpr { n: ZR, ..*d }, *lsb, *width),
        [Reg(d), Reg(n), Imm(lsb), Imm(width)] => (d, n, *lsb, *width),
        _ => return None,
    };
    let total = if d.wide { 64 } else { 32 };
    let base = match name {
        "ubfx" | "ubfiz" => UBFM,
        "sbfx" | "sbfiz" => SBFM,
        _ => BFM,
    };
    Some(match name {
        "ubfx" | "sbfx" | "bfxil" => bitfield(base, d, n, lsb, lsb + width - 1),
        _ => bitfield(base, d, n, (total - lsb) % total, width - 1),
    })
}

fn access(name: &str, rt: &Operand, load: bool) -> Option<(u32, u32, u32)> {
    match rt {
        Operand::Vector(v) => {
            let Form::Scalar(bytes) = v.form else {
                return None;
            };
            let l = u32::from(load);
            Some(match bytes {
                16 => (4, 2 | l, 1),
                _ => (bytes.trailing_zeros(), l, 1),
            })
        }
        Reg(g) => {
            let size = match name.as_bytes().last()? {
                b'b' => 0,
                b'h' => 1,
                b'w' => 2,
                _ => 2 + u32::from(g.wide),
            };
            let opc = match (load, name.contains("rs")) {
                (false, _) => 0,
                (true, false) => 1,
                (true, true) => 3 - u32::from(g.wide),
            };
            Some((size, opc, 0))
        }
        _ => None,
    }
}

fn number(o: &Operand) -> Option<u32> {
    match o {
        Reg(g) => Some(x(g)),
        Operand::Vector(v) => Some(v.n.into()),
        _ => None,
    }
}

fn prefetch(ops: &[Operand], at: &At) -> Option<u32> {
    let hint = match ops.first()? {
        Operand::Sym(name, 0) => {
            let name = name.to_ascii_lowercase();
            let kind = ["pld", "pli", "pst"]
                .iter()
                .position(|k| name.starts_with(k))?;
            let rest = name[3..].strip_prefix('l')?;
            let level = rest
                .get(..1)?
                .parse::<u32>()
                .ok()
                .filter(|l| (1..=3).contains(l))?;
            let stream = match rest.get(1..)? {
                "keep" => 0,
                "strm" => 1,
                _ => return None,
            };
            (kind as u32) << 3 | (level - 1) << 1 | stream
        }
        Imm(n) => unsigned(*n, 5)?,
        _ => return None,
    };
    let mut load = ops.to_vec();
    load[0] = Reg(Gpr { n: 0, wide: true });
    let code = transfer("ldr", &load, at)?;
    let literal = code >> 24 == 0x58;
    Some(
        hint | if literal {
            code + 0x8000_0000
        } else {
            code + 0x40_0000
        },
    )
}

fn transfer(name: &str, ops: &[Operand], at: &At) -> Option<u32> {
    let rt = ops.first()?;
    let load = name.starts_with("ld");
    let (size, opc, v) = access(name, rt, load)?;
    let code = (size & 3) << 30 | v << 26 | opc << 22 | number(rt)?;
    // The `adr` a linker relaxes it to.
    if let o @ Operand::Reloc(Reloc::Got, ..) = ops.get(1)? {
        let away = at.address(o)? - at.pc as i64;
        let high = signed(away >> 2, 19)?;
        return Some(0x1000_0000 | (away as u32 & 3) << 29 | high << 5 | number(rt)?);
    }
    let target = match ops.get(1)? {
        o @ Operand::Sym(..) => Some(at.address(o)?),
        Operand::Literal(_) => Some(at.pool? as i64),
        _ => None,
    };
    if let Some(target) = target {
        let kind = match (v, size) {
            (0, 2) if name == "ldrsw" => 2,
            (_, 2) => 0,
            (_, 3) => 1,
            (_, 4) => 2,
            _ => return None,
        };
        let away = signed((target - at.pc as i64) >> 2, 19)?;
        return Some(0x1800_0000 | kind << 30 | v << 26 | away << 5 | number(rt)?);
    }
    let Mem { base, offset, pre } = ops.get(1)? else {
        return None;
    };
    // There is no GOT here, so this is the `add` a linker relaxes such a load to.
    if let Offset::Reloc(Reloc::GotLo12, name, off) = offset {
        let low = ((at.symbol)(name)? as i64 + off) & 0xFFF;
        return Some(0x9100_0000 | (low as u32) << 10 | x(base) << 5 | number(rt)?);
    }
    let code = code | x(base) << 5;
    if let Some(Imm(n)) = ops.get(2) {
        return Some(code | 0x3800_0400 | signed(*n, 9)? << 12);
    }
    let value = match offset {
        Offset::Imm(n) => *n,
        Offset::Reloc(Reloc::Lo12, name, off) => ((at.symbol)(name)? as i64 + off) & 0xFFF,
        Offset::Reg(m, modifier) => {
            let (option, by) = match modifier {
                None => (extend(Extend::Uxtx), None),
                Some(Modifier::Shift(Shift::Lsl, by)) => (extend(Extend::Uxtx), Some(*by)),
                Some(Modifier::Extend(e, by)) => (extend(*e), Some(*by)),
                Some(_) => return None,
            };
            let scaled = u32::from(by.is_some_and(|by| by > 0));
            return Some(code | 0x3820_0800 | x(m) << 16 | option << 13 | scaled << 12);
        }
        _ => return None,
    };
    if *pre {
        return Some(code | 0x3800_0C00 | signed(value, 9)? << 12);
    }
    let scaled = value % (1 << size) == 0 && (0..4096).contains(&(value >> size));
    if scaled && !name.contains("ur") {
        return Some(code | 0x3900_0000 | ((value >> size) as u32 * 1024));
    }
    Some(code | 0x3800_0000 | signed(value, 9)? << 12)
}

fn pair(name: &str, ops: &[Operand]) -> Option<u32> {
    let [first, second, Mem { base, offset, pre }, rest @ ..] = ops else {
        return None;
    };
    let load = name.starts_with("ld");
    let (size, _, v) = access(name, first, load)?;
    let opc = match (v, size) {
        _ if name == "ldpsw" => 1,
        (0, _) => (size - 2) * 2,
        _ => size - 2,
    };
    let (value, mode) = match (offset, rest) {
        (Offset::Imm(_), [Imm(n)]) => (*n, 1),
        (Offset::Imm(n), []) if name.ends_with("np") => (*n, 0),
        (Offset::Imm(n), []) => (*n, if *pre { 3 } else { 2 }),
        _ => return None,
    };
    let field = signed(value >> size, 7)?;
    Some(
        0x2800_0000
            | opc << 30
            | v << 26
            | mode << 23
            | u32::from(load) << 22
            | field << 15
            | number(second)? << 10
            | x(base) << 5
            | number(first)?,
    )
}

fn atomic(name: &str, ops: &[Operand]) -> Option<u32> {
    let (Mem { base, .. }, regs) = ops.split_last()? else {
        return None;
    };
    let rn = x(base) << 5;
    let regs: Option<Vec<&Gpr>> = (regs.iter())
        .map(|o| match o {
            Reg(g) => Some(g),
            _ => None,
        })
        .collect();
    let regs = regs?;
    if let "ldxp" | "ldaxp" | "stxp" | "stlxp" = name {
        let ordered = u32::from(name.len() == 5) << 15;
        let (load, s, t, u) = match regs.as_slice() {
            [t, u] => (1 << 22, 31, t, u),
            [s, t, u] => (0, x(s), t, u),
            _ => return None,
        };
        let size = u32::from(t.wide) << 30;
        return Some(0x8820_0000 | size | load | s << 16 | ordered | x(u) << 10 | rn | x(t));
    }
    if let Some(order) = name.strip_prefix("casp") {
        let [s, _, t, _] = regs.as_slice() else {
            return None;
        };
        let order = u32::from(order.contains('a')) << 22 | u32::from(order.contains('l')) << 15;
        let size = u32::from(t.wide) << 30;
        return Some(0x0820_7C00 | size | order | x(s) << 16 | rn | x(t));
    }
    let (rest, narrow) = match name.as_bytes().last()? {
        b'b' => (&name[..name.len() - 1], Some(0)),
        b'h' => (&name[..name.len() - 1], Some(1)),
        _ => (name, None),
    };
    let size = narrow.unwrap_or(2 + u32::from(regs.last()?.wide)) << 30;
    let plain = match rest {
        "ldxr" => 0x085F_7C00,
        "ldaxr" => 0x085F_FC00,
        "stxr" => 0x0800_7C00,
        "stlxr" => 0x0800_FC00,
        "ldar" => 0x08DF_FC00,
        "stlr" => 0x089F_FC00,
        "ldapr" => 0x38BF_C000,
        _ => 0,
    };
    if plain != 0 {
        return Some(match regs.as_slice() {
            [t] => plain | size | rn | x(t),
            [s, t] => plain | size | x(s) << 16 | rn | x(t),
            _ => return None,
        });
    }
    let ops = [
        "add", "clr", "eor", "set", "smax", "smin", "umax", "umin", "swp", "cas",
    ];
    let body = ["ld", "st"]
        .iter()
        .find_map(|p| rest.strip_prefix(p))
        .unwrap_or(rest);
    let (which, order) = ops
        .iter()
        .enumerate()
        .find_map(|(k, op)| Some((k as u32, body.strip_prefix(op)?)))?;
    let acquire = u32::from(order.contains('a'));
    let release = u32::from(order.contains('l'));
    let (s, t) = match regs.as_slice() {
        [s, t] => (x(s), x(t)),
        [s] => (x(s), 31),
        _ => return None,
    };
    let low = size | s << 16 | rn | t;
    Some(match which {
        9 => 0x08A0_7C00 | low | acquire << 22 | release << 15,
        8 => 0x3820_8000 | low | acquire << 23 | release << 22,
        _ => 0x3820_0000 | low | acquire << 23 | release << 22 | which << 12,
    })
}

fn select(name: &str, ops: &[Operand]) -> Option<u32> {
    let base = |name: &str| match name {
        "csel" => 0x1A80_0000,
        "csinc" | "cset" | "cinc" => 0x1A80_0400,
        "csinv" | "csetm" | "cinv" => 0x5A80_0000,
        _ => 0x5A80_0400,
    };
    let (d, n, m, c) = match ops {
        [Reg(d), c] => (d, 31, 31, named_cond(c)? ^ 1),
        [Reg(d), Reg(n), c] => (d, x(n), x(n), named_cond(c)? ^ 1),
        [Reg(d), Reg(n), Reg(m), c] => (d, x(n), x(m), named_cond(c)?),
        _ => return None,
    };
    Some(base(name) | sf(d) | m << 16 | c << 12 | n << 5 | x(d))
}

fn hint(name: &str, ops: &[Operand]) -> Option<u32> {
    let n = match (name, ops) {
        ("hint", [Imm(n)]) => unsigned(*n, 7)?,
        ("bti", []) => 32,
        ("bti", [Operand::Sym(kind, 0)]) => match kind.as_str() {
            "c" => 34,
            "j" => 36,
            "jc" => 38,
            _ => return None,
        },
        _ => match name {
            "nop" => 0,
            "yield" => 1,
            "wfe" => 2,
            "wfi" => 3,
            "sev" => 4,
            "sevl" => 5,
            "dgh" => 6,
            "xpaclri" => 7,
            "pacia1716" => 8,
            "pacib1716" => 10,
            "autia1716" => 12,
            "autib1716" => 14,
            "csdb" => 20,
            "paciaz" => 24,
            "paciasp" => 25,
            "pacibz" => 26,
            "pacibsp" => 27,
            "autiaz" => 28,
            "autiasp" => 29,
            "autibz" => 30,
            "autibsp" => 31,
            _ => return None,
        },
    };
    Some(0xD503_201F | n << 5)
}

fn system_register(name: &str) -> Option<u32> {
    // op1, CRn, CRm and op2 of the ones user code can name.
    let (n, m, op2) = match name.to_ascii_lowercase().as_str() {
        "nzcv" => (4, 2, 0),
        "tco" => (4, 2, 7),
        "fpcr" => (4, 4, 0),
        "fpsr" => (4, 4, 1),
        "ctr_el0" => (0, 0, 1),
        "dczid_el0" => (0, 0, 7),
        "svcr" => (4, 2, 2),
        "tpidr_el0" => (13, 0, 2),
        "tpidr2_el0" => (13, 0, 5),
        "cntfrq_el0" => (14, 0, 0),
        "cntvct_el0" => (14, 0, 2),
        _ => return None,
    };
    Some(3 << 16 | n << 12 | m << 8 | op2 << 5)
}

fn three(base: u32, ops: &[Operand]) -> Option<u32> {
    match ops {
        [Reg(d), Reg(n), Reg(m)] => Some(base | sf(d) | x(m) << 16 | x(n) << 5 | x(d)),
        _ => None,
    }
}

pub(super) fn encode(i: &Instruction, at: &At) -> Option<u32> {
    let name = i.mnemonic.as_str();
    let ops = i.operands.as_slice();
    if crate::a64::lower::sve::is_sve(name, ops) {
        return super::scalable::encode(name, ops);
    }
    let away = |o: &Operand, bits| signed((at.address(o)? - at.pc as i64) >> 2, bits);
    let three = |base: u32| three(base, ops);
    let multiply = |base: u32| match ops {
        [Reg(d), Reg(n), Reg(m), rest @ ..] => {
            let a = match rest {
                [Reg(a)] => x(a),
                _ => 31,
            };
            Some(base | sf(d) | x(m) << 16 | a << 10 | x(n) << 5 | x(d))
        }
        _ => None,
    };
    if let Some(c) = name.strip_prefix("b.") {
        return Some(0x5400_0000 | away(ops.first()?, 19)? << 5 | cond(Cond::named(c)?));
    }
    let plain = name.starts_with("ldr") || name.starts_with("str") || {
        ["ldu", "stu", "ldp", "stp", "ldn", "stn"].contains(&name.get(..3).unwrap_or(""))
    };
    let vector = |o: &Operand| matches!(o, Operand::Vector(_) | Operand::List(_));
    if ops.iter().any(vector) && !plain {
        return extension::vector(name, ops).or_else(|| simd::encode(name, ops));
    }
    match name {
        "add" | "adds" | "sub" | "subs" | "cmp" | "cmn" | "neg" | "negs" => arith(name, ops, at),
        "and" | "ands" | "orr" | "eor" | "bic" | "bics" | "orn" | "eon" | "tst" | "mvn" => {
            logical(name, ops)
        }
        "mov" => match ops {
            [Reg(d), source] => mov(d, source),
            _ => None,
        },
        "movz" | "movn" | "movk" => move_half(at, name, ops),
        "lsl" | "lsr" | "asr" | "ror" | "lslv" | "lsrv" | "asrv" | "rorv" => {
            shift_register(name, ops)
        }
        "extr" => match ops {
            [Reg(d), Reg(n), Reg(m), Imm(by)] => {
                Some(bitfield(0x1380_0000, d, n, x(m).into(), *by))
            }
            _ => None,
        },
        "ubfx" | "sbfx" | "ubfiz" | "sbfiz" | "bfi" | "bfxil" | "bfc" => fields(name, ops),
        "sxtb" | "sxth" | "sxtw" | "uxtb" | "uxth" => extend_register(name, ops),
        "mul" | "madd" => multiply(0x1B00_0000),
        "mneg" | "msub" => multiply(0x1B00_8000),
        "smull" | "smaddl" => multiply(0x9B20_0000),
        "smnegl" | "smsubl" => multiply(0x9B20_8000),
        "umull" | "umaddl" => multiply(0x9BA0_0000),
        "umnegl" | "umsubl" => multiply(0x9BA0_8000),
        "smulh" => multiply(0x9B40_0000),
        "umulh" => multiply(0x9BC0_0000),
        "adc" => three(0x1A00_0000),
        "adcs" => three(0x3A00_0000),
        "sbc" => three(0x5A00_0000),
        "sbcs" => three(0x7A00_0000),
        "ngc" | "ngcs" => match ops {
            [Reg(d), Reg(m)] => {
                let base = if name == "ngc" {
                    0x5A00_03E0
                } else {
                    0x7A00_03E0
                };
                Some(base | sf(d) | x(m) << 16 | x(d))
            }
            _ => None,
        },
        "udiv" => three(0x1AC0_0800),
        "sdiv" => three(0x1AC0_0C00),
        "clz" | "cls" | "rbit" | "rev" | "rev16" | "rev32" | "rev64" => bits(name, ops),
        "csel" | "csinc" | "csinv" | "csneg" | "cset" | "csetm" | "cinc" | "cinv" | "cneg" => {
            select(name, ops)
        }
        "ccmp" | "ccmn" => cond_compare(name, ops),
        "adr" => {
            let [Reg(d), label] = ops else { return None };
            let by = signed(at.address(label)? - at.pc as i64, 21)?;
            Some(0x1000_0000 | (by & 3) << 29 | by >> 2 << 5 | x(d))
        }
        "adrp" => {
            let [Reg(d), label] = ops else { return None };
            let by = signed((at.address(label)? >> 12) - (at.pc >> 12) as i64, 21)?;
            Some(0x9000_0000 | (by & 3) << 29 | by >> 2 << 5 | x(d))
        }
        "b" => Some(0x1400_0000 | away(ops.first()?, 26)?),
        "bl" => Some(0x9400_0000 | away(ops.first()?, 26)?),
        "cbz" | "cbnz" => {
            let [Reg(t), label] = ops else { return None };
            let base = 0x3400_0000 | u32::from(name == "cbnz") << 24;
            Some(base | sf(t) | away(label, 19)? << 5 | x(t))
        }
        "tbz" | "tbnz" => {
            let [Reg(t), Imm(bit), label] = ops else {
                return None;
            };
            let bit = unsigned(*bit, 6)?;
            let base = 0x3600_0000 | u32::from(name == "tbnz") << 24;
            Some(base | bit >> 5 << 31 | (bit & 31) << 19 | away(label, 14)? << 5 | x(t))
        }
        "br" | "blr" | "ret" => jump_to_register(name, ops),
        "svc" | "brk" | "hlt" | "udf" => trap(name, ops),
        "dmb" => Some(0xD503_30BF | barrier(ops)? << 8),
        "dsb" => Some(0xD503_309F | barrier(ops)? << 8),
        "ssbb" => Some(0xD503_309F),
        "isb" => Some(0xD503_3FDF),
        "clrex" => Some(0xD503_3F5F),
        "dc" | "ic" => cache(name, ops),
        "msr" if matches!(ops, [Operand::Sym(name, 0), Imm(_)] if name.eq_ignore_ascii_case("tco")) =>
        {
            let Imm(by) = ops[1] else { return None };
            Some(0xD503_409F | unsigned(by, 4)? << 8)
        }
        "msr" if let [Operand::Sym(name, 0), Imm(by)] = ops => set_mode(name, *by),
        "mrs" | "msr" => move_system(ops),
        "ldr" | "ldrb" | "ldrh" | "ldrsb" | "ldrsh" | "ldrsw" | "ldur" | "ldurb" | "ldurh"
        | "ldursb" | "ldursh" | "ldursw" | "str" | "strb" | "strh" | "stur" | "sturb" | "sturh" => {
            transfer(name, ops, at)
        }
        "prfm" | "prfum" => prefetch(ops, at),
        "ldp" | "stp" | "ldnp" | "stnp" | "ldpsw" => pair(name, ops),
        _ => (hint(name, ops).or_else(|| extension::general(name, ops)))
            .or_else(|| atomic(name, ops)),
    }
}

fn move_half(at: &At, name: &str, ops: &[Operand]) -> Option<u32> {
    let (d, v, hw) = match ops {
        [Reg(d), Imm(v)] => (d, *v, 0),
        [Reg(d), Imm(v), Operand::Modifier(Modifier::Shift(_, by))] => (d, *v, u32::from(*by) / 16),
        [Reg(d), Operand::Reloc(Reloc::Part(n), sym, offset)] => {
            let addr = (at.symbol)(sym)? as i64 + offset;
            (d, addr >> (16 * n) & 0xFFFF, u32::from(*n))
        }
        _ => return None,
    };
    let base = match name {
        "movz" => 0x5280_0000,
        "movn" => 0x1280_0000,
        _ => 0x7280_0000,
    };
    Some(base | sf(d) | hw << 21 | unsigned(v, 16)? << 5 | x(d))
}

fn shift_register(name: &str, ops: &[Operand]) -> Option<u32> {
    let [Reg(d), Reg(n), by] = ops else {
        return None;
    };
    let kind = match &name[..3] {
        "lsl" => 0,
        "lsr" => 1,
        "asr" => 2,
        _ => 3,
    };
    let Imm(by) = by else {
        return three(0x1AC0_2000 | kind << 10, ops);
    };
    let top = if d.wide { 63 } else { 31 };
    Some(match kind {
        0 => bitfield(UBFM, d, n, -by & top, top - by),
        1 => bitfield(UBFM, d, n, *by, top),
        2 => bitfield(SBFM, d, n, *by, top),
        _ => bitfield(0x1380_0000, d, n, x(n).into(), *by),
    })
}

fn extend_register(name: &str, ops: &[Operand]) -> Option<u32> {
    let [Reg(d), Reg(n)] = ops else { return None };
    let top = match &name[3..] {
        "b" => 7,
        "h" => 15,
        _ => 31,
    };
    Some(if name.starts_with('s') {
        bitfield(SBFM, d, n, 0, top)
    } else {
        bitfield(UBFM, &Gpr { wide: false, ..*d }, n, 0, top)
    })
}

fn bits(name: &str, ops: &[Operand]) -> Option<u32> {
    let [Reg(d), Reg(n)] = ops else { return None };
    let op = match name {
        "rbit" => 0,
        "rev16" => 1,
        "rev" | "rev64" if d.wide => 3,
        "clz" => 4,
        "cls" => 5,
        _ => 2,
    };
    Some(0x5AC0_0000 | sf(d) | op << 10 | x(n) << 5 | x(d))
}

fn cond_compare(name: &str, ops: &[Operand]) -> Option<u32> {
    let [Reg(n), second, Imm(flags), c] = ops else {
        return None;
    };
    let base = if name == "ccmp" {
        0x7A40_0000
    } else {
        0x3A40_0000
    };
    let (m, form) = match second {
        Reg(m) => (x(m), 0),
        Imm(v) => (unsigned(*v, 5)?, 0x800),
        _ => return None,
    };
    let low = named_cond(c)? << 12 | x(n) << 5 | unsigned(*flags, 4)?;
    Some(base | sf(n) | m << 16 | form | low)
}

fn cache(name: &str, ops: &[Operand]) -> Option<u32> {
    let [Operand::Sym(op, 0), Reg(t)] = ops else {
        return None;
    };
    let op = match (name, op.as_str()) {
        ("dc", "cvac") => 0x7A20,
        ("dc", "cvau") => 0x7B20,
        ("dc", "cvap") => 0x7C20,
        ("dc", "civac") => 0x7E20,
        ("dc", "zva") => 0x7420,
        ("dc", "gva") => 0x7460,
        ("dc", "gzva") => 0x7480,
        ("ic", "ivau") => 0x7520,
        _ => return None,
    };
    Some(0xD50B_0000 | op | x(t))
}

fn jump_to_register(name: &str, ops: &[Operand]) -> Option<u32> {
    let n = match ops {
        [] => 30,
        [Reg(n)] => x(n),
        _ => return None,
    };
    let base = match name {
        "br" => 0xD61F_0000,
        "blr" => 0xD63F_0000,
        _ => 0xD65F_0000,
    };
    Some(base | n << 5)
}

fn trap(name: &str, ops: &[Operand]) -> Option<u32> {
    let [Imm(n)] = ops else { return None };
    let n = unsigned(*n, 16)?;
    Some(match name {
        "svc" => 0xD400_0001 | n << 5,
        "brk" => 0xD420_0000 | n << 5,
        "hlt" => 0xD440_0000 | n << 5,
        _ => n,
    })
}

fn set_mode(name: &str, by: i64) -> Option<u32> {
    let which = match name.to_ascii_lowercase().as_str() {
        "svcrsm" => 0x200,
        "svcrza" => 0x400,
        "svcrsmza" => 0x600,
        _ => return None,
    };
    Some(0xD503_407F | which | unsigned(by, 1)? << 8)
}

fn move_system(ops: &[Operand]) -> Option<u32> {
    let (t, register, read) = match ops {
        [Reg(t), Operand::Sym(name, 0)] => (t, name, 1 << 21),
        [Operand::Sym(name, 0), Reg(t)] => (t, name, 0),
        _ => return None,
    };
    Some(0xD518_0000 | read | system_register(register)? | x(t))
}
