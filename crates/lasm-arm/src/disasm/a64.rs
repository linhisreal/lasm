use super::{COND, SHIFT, bits, sign, simd};
use crate::a64::lower::copy::HINTS;

const EXTEND: [&str; 8] = [
    "uxtb", "uxth", "uxtw", "uxtx", "sxtb", "sxth", "sxtw", "sxtx",
];

/// A register whose number 31 is the zero register.
pub(super) fn reg(n: u32, wide: bool) -> String {
    let kind = if wide { 'x' } else { 'w' };
    match n {
        31 => format!("{kind}zr"),
        n => format!("{kind}{n}"),
    }
}

/// A register whose number 31 is the stack pointer.
pub(super) fn base(n: u32, wide: bool) -> String {
    match (n, wide) {
        (31, true) => "sp".into(),
        (31, false) => "wsp".into(),
        _ => reg(n, wide),
    }
}

/// The constant a logical immediate's N, immr and imms give.
fn mask(code: u32, wide: bool) -> Option<u64> {
    let (n, turn, ones) = (bits(code, 22, 1), bits(code, 16, 6), bits(code, 10, 6));
    let size = 1 << (31 - (n << 6 | !ones & 0x3F).leading_zeros().min(31));
    let ones = (ones & (size - 1)) + 1;
    if size < 2 || ones == size || size == 64 && !wide {
        return None;
    }
    let turn = turn & (size - 1);
    let run = u64::MAX >> (64 - ones);
    let element = if turn == 0 {
        run
    } else {
        (run >> turn | run << (size - turn)) & (u64::MAX >> (64 - size))
    };
    let value = (0..64 / size).fold(0, |all, k| all | element << (k * size));
    Some(if wide { value } else { value & 0xFFFF_FFFF })
}

fn immediate(code: u32, wide: bool) -> Option<String> {
    let (d, n) = (bits(code, 0, 5), bits(code, 5, 5));
    let op = bits(code, 29, 2) as usize;
    let (immr, imms) = (bits(code, 16, 6), bits(code, 10, 6));
    Some(match bits(code, 23, 3) {
        0 | 1 => {
            let away = sign(bits(code, 5, 19) << 2 | bits(code, 29, 2), 21);
            let (name, away) = if wide {
                ("adrp", away * 4096)
            } else {
                ("adr", away)
            };
            format!("{name} {}, .{away:+}", reg(d, true))
        }
        3 => {
            let name = ["smax", "umax", "smin", "umin"].get(bits(code, 18, 4) as usize)?;
            let value = bits(code, 10, 8);
            let value = if name.starts_with('s') {
                sign(value, 8)
            } else {
                value.into()
            };
            format!("{name} {}, {}, #{value}", reg(d, wide), reg(n, wide))
        }
        2 => {
            let name = ["add", "adds", "sub", "subs"][op];
            let d = if op & 1 == 1 {
                reg(d, wide)
            } else {
                base(d, wide)
            };
            let high = if bits(code, 22, 1) == 1 {
                ", lsl #12"
            } else {
                ""
            };
            let value = bits(code, 10, 12);
            format!("{name} {d}, {}, #{value}{high}", base(n, wide))
        }
        4 => {
            let name = ["and", "orr", "eor", "ands"][op];
            let d = if op == 3 { reg(d, wide) } else { base(d, wide) };
            format!(
                "{name} {d}, {}, #{}",
                reg(n, wide),
                mask(code, wide)? as i64
            )
        }
        5 => {
            let name = ["movn", "", "movz", "movk"][op];
            let (value, by) = (bits(code, 5, 16), bits(code, 21, 2) * 16);
            format!("{name} {}, #{value}, lsl #{by}", reg(d, wide))
        }
        6 if wide || immr < 32 => {
            let size = if wide { 64 } else { 32 };
            let (field, insert) = [("sbfx", "sbfiz"), ("bfxil", "bfi"), ("ubfx", "ubfiz")]
                .get(op)
                .copied()?;
            let (name, lsb, width) = if imms >= immr {
                (field, immr, imms - immr + 1)
            } else {
                (insert, size - immr, imms + 1)
            };
            let (d, n) = (reg(d, wide), reg(n, wide));
            format!("{name} {d}, {n}, #{lsb}, #{width}")
        }
        7 => {
            let (d, n, m) = (reg(d, wide), reg(n, wide), reg(immr & 31, wide));
            format!("extr {d}, {n}, {m}, #{imms}")
        }
        _ => return None,
    })
}

fn system(code: u32) -> Option<String> {
    let n = bits(code, 5, 16);
    match code & 0xFFE0_001F {
        0xD400_0001 => return Some(format!("svc #{n}")),
        0xD420_0000 => return Some(format!("brk #{n}")),
        0xD440_0000 => return Some(format!("hlt #{n}")),
        _ => {}
    }
    match code {
        0xD500_401F => return Some("cfinv".into()),
        0xD500_403F => return Some("xaflag".into()),
        0xD500_405F => return Some("axflag".into()),
        0xD503_30FF => return Some("sb".into()),
        _ => {}
    }
    let field = bits(code, 8, 4);
    match code & 0xFFFF_F0FF {
        0xD503_30BF => return Some(format!("dmb #{field}")),
        0xD503_309F => return Some(format!("dsb #{field}")),
        0xD503_30DF => return Some("isb".into()),
        0xD503_409F => return Some(format!("msr tco, #{field}")),
        0xD503_305F => return Some("clrex".into()),
        _ => {}
    }
    if code & 0xFFFF_F01F == 0xD503_201F {
        return Some(format!("hint #{}", bits(code, 5, 7)));
    }
    let t = reg(bits(code, 0, 5), true);
    match code & 0xFFFF_FFE0 {
        0xD50B_7A20 => return Some(format!("dc cvac, {t}")),
        0xD50B_7B20 => return Some(format!("dc cvau, {t}")),
        0xD50B_7C20 => return Some(format!("dc cvap, {t}")),
        0xD50B_7E20 => return Some(format!("dc civac, {t}")),
        0xD50B_7420 => return Some(format!("dc zva, {t}")),
        0xD50B_7460 => return Some(format!("dc gva, {t}")),
        0xD50B_7480 => return Some(format!("dc gzva, {t}")),
        0xD50B_7520 => return Some(format!("ic ivau, {t}")),
        _ => {}
    }
    let name = match code & 0x000F_FFE0 {
        0xB_0020 => "ctr_el0",
        0xB_00E0 => "dczid_el0",
        0xB_4200 => "nzcv",
        0xB_42E0 => "tco",
        0xB_4400 => "fpcr",
        0xB_4420 => "fpsr",
        0xB_D040 => "tpidr_el0",
        0xB_4240 => "svcr",
        0xB_D0A0 => "tpidr2_el0",
        0xB_E000 => "cntfrq_el0",
        0xB_E040 => "cntvct_el0",
        _ => return None,
    };
    match code >> 20 {
        0xD53 => Some(format!("mrs {t}, {name}")),
        0xD51 => Some(format!("msr {name}, {t}")),
        _ => None,
    }
}

fn branch(code: u32) -> Option<String> {
    let t = reg(bits(code, 0, 5), code >> 31 == 1);
    let near = sign(bits(code, 5, 19), 19) * 4;
    match code >> 24 {
        0x54 => {
            return Some(format!(
                "b.{} .{near:+}",
                COND.get(bits(code, 0, 4) as usize)?
            ));
        }
        0x34 | 0xB4 => return Some(format!("cbz {t}, .{near:+}")),
        0x35 | 0xB5 => return Some(format!("cbnz {t}, .{near:+}")),
        0x36 | 0x37 | 0xB6 | 0xB7 => {
            let name = if bits(code, 24, 1) == 0 {
                "tbz"
            } else {
                "tbnz"
            };
            let bit = bits(code, 31, 1) << 5 | bits(code, 19, 5);
            let away = sign(bits(code, 5, 14), 14) * 4;
            return Some(format!("{name} {t}, #{bit}, .{away:+}"));
        }
        _ => {}
    }
    let away = sign(bits(code, 0, 26), 26) * 4;
    let n = reg(bits(code, 5, 5), true);
    let key = if bits(code, 10, 1) == 1 { 'b' } else { 'a' };
    let with = base(bits(code, 0, 5), true);
    match code & 0xFFFF_F800 {
        0xD65F_0800 => return Some(format!("reta{key}")),
        0xD61F_0800 => return Some(format!("bra{key}z {n}")),
        0xD63F_0800 => return Some(format!("blra{key}z {n}")),
        0xD71F_0800 => return Some(format!("bra{key} {n}, {with}")),
        0xD73F_0800 => return Some(format!("blra{key} {n}, {with}")),
        _ => {}
    }
    match (code >> 26, code & 0xFFFF_FC1F) {
        (5, _) => Some(format!("b .{away:+}")),
        (0x25, _) => Some(format!("bl .{away:+}")),
        (_, 0xD61F_0000) => Some(format!("br {n}")),
        (_, 0xD63F_0000) => Some(format!("blr {n}")),
        (_, 0xD65F_0000) => Some(format!("ret {n}")),
        _ => system(code),
    }
}

fn register(code: u32, wide: bool) -> Option<String> {
    let (d, n, m) = (bits(code, 0, 5), bits(code, 5, 5), bits(code, 16, 5));
    let op = bits(code, 29, 2) as usize;
    let by = bits(code, 10, 6);
    let kind = SHIFT[bits(code, 22, 2) as usize];
    let (rd, rn, rm) = (reg(d, wide), reg(n, wide), reg(m, wide));
    let a = reg(bits(code, 10, 5), wide);
    let cond = COND.get(bits(code, 12, 4) as usize);
    Some(match bits(code, 21, 8) {
        0x50..=0x57 => {
            let names = ["and", "bic", "orr", "orn", "eor", "eon", "ands", "bics"];
            let name = names[op * 2 + bits(code, 21, 1) as usize];
            format!("{name} {rd}, {rn}, {rm}, {kind} #{by}")
        }
        0x58 | 0x5A | 0x5C => {
            let name = ["add", "adds", "sub", "subs"][op];
            format!("{name} {rd}, {rn}, {rm}, {kind} #{by}")
        }
        0x59 => {
            let name = ["add", "adds", "sub", "subs"][op];
            let extend = bits(code, 13, 3);
            let rd = if op & 1 == 1 { rd } else { base(d, wide) };
            let m = reg(m, extend & 3 == 3);
            let (n, by) = (base(n, wide), bits(code, 10, 3));
            format!("{name} {rd}, {n}, {m}, {} #{by}", EXTEND[extend as usize])
        }
        0xD0 if by == 0 => {
            let name = ["adc", "adcs", "sbc", "sbcs"][op];
            format!("{name} {rd}, {rn}, {rm}")
        }
        0xD0 if by & 31 == 1 => {
            let by = m << 1 | bits(code, 15, 1);
            format!("rmif {rn}, #{by}, #{}", bits(code, 0, 4))
        }
        0xD0 if by == 2 => format!("setf8 {rn}"),
        0xD0 if by == 18 => format!("setf16 {rn}"),
        0xD2 => {
            let name = ["", "ccmn", "", "ccmp"][op];
            let second = if bits(code, 11, 1) == 1 {
                format!("#{m}")
            } else {
                rm
            };
            format!("{name} {rn}, {second}, #{}, {}", bits(code, 0, 4), cond?)
        }
        0xD4 => {
            let names = ["csel", "csinc", "csinv", "csneg"];
            let name = names[op & 2 | bits(code, 10, 1) as usize];
            format!("{name} {rd}, {rn}, {rm}, {}", cond?)
        }
        0xD6 if op == 2 && m == 1 && wide => {
            let key = ["ia", "ib", "da", "db"][by as usize % 4];
            match by {
                0..=3 => format!("pac{key} {rd}, {}", base(n, true)),
                4..=7 => format!("aut{key} {rd}, {}", base(n, true)),
                8..=11 => format!("pac{}z{} {rd}", &key[..1], &key[1..]),
                12..=15 => format!("aut{}z{} {rd}", &key[..1], &key[1..]),
                16 => format!("xpaci {rd}"),
                17 => format!("xpacd {rd}"),
                _ => return None,
            }
        }
        0xD6 if op == 0 && by == 12 && wide => format!("pacga {rd}, {rn}, {}", base(m, true)),
        0xD6 if op == 2 => {
            let names = [
                "rbit", "rev16", "rev32", "rev", "clz", "cls", "ctz", "cnt", "abs",
            ];
            let name = match by {
                2 if !wide => "rev",
                3 if !wide => return None,
                by => names.get(by as usize)?,
            };
            format!("{name} {rd}, {rn}")
        }
        0xD6 => {
            let name = match by {
                2 => "udiv",
                3 => "sdiv",
                8 => "lsl",
                9 => "lsr",
                10 => "asr",
                11 => "ror",
                16..=23 => {
                    let kind = if by & 4 == 0 { "" } else { "c" };
                    let width = ["b", "h", "w", "x"][by as usize & 3];
                    let [d, n] = [d, n].map(|r| reg(r, false));
                    return Some(format!("crc32{kind}{width} {d}, {n}, {rm}"));
                }
                24 => "smax",
                25 => "umax",
                26 => "smin",
                27 => "umin",
                _ => return None,
            };
            format!("{name} {rd}, {rn}, {rm}")
        }
        group @ 0xD8..=0xDF => {
            let minus = bits(code, 15, 1) == 1;
            let (n, m) = (reg(n, false), reg(m, false));
            let name = match (group, minus) {
                (0xD8, false) => return Some(format!("madd {rd}, {rn}, {rm}, {a}")),
                (0xD8, true) => return Some(format!("msub {rd}, {rn}, {rm}, {a}")),
                (0xDA, _) => return Some(format!("smulh {rd}, {rn}, {rm}")),
                (0xDE, _) => return Some(format!("umulh {rd}, {rn}, {rm}")),
                (0xD9, false) => "smaddl",
                (0xD9, true) => "smsubl",
                (0xDD, false) => "umaddl",
                (0xDD, true) => "umsubl",
                _ => return None,
            };
            format!("{name} {rd}, {n}, {m}, {a}")
        }
        _ => return None,
    })
}

/// The instructions that make and store memory tags.
fn tags(code: u32) -> Option<String> {
    let [t, n] = [0, 5].map(|at| bits(code, at, 5));
    if code & 0xBFC0_C000 == 0x9180_0000 {
        let name = if bits(code, 30, 1) == 1 {
            "subg"
        } else {
            "addg"
        };
        let (by, tag) = (bits(code, 16, 6) * 16, bits(code, 10, 4));
        return Some(format!(
            "{name} {}, {}, #{by}, #{tag}",
            base(t, true),
            base(n, true)
        ));
    }
    let (m, op) = (bits(code, 16, 5), bits(code, 10, 6));
    match (code >> 21, op) {
        (0x4D6, 4) => {
            let m = reg(m, true);
            return Some(format!("irg {}, {}, {m}", base(t, true), base(n, true)));
        }
        (0x4D6, 5) => {
            return Some(format!(
                "gmi {}, {}, {}",
                reg(t, true),
                base(n, true),
                reg(m, true)
            ));
        }
        (0x4D6 | 0x5D6, 0) => {
            let name = if bits(code, 29, 1) == 1 {
                "subps"
            } else {
                "subp"
            };
            return Some(format!(
                "{name} {}, {}, {}",
                reg(t, true),
                base(n, true),
                base(m, true)
            ));
        }
        _ => {}
    }
    let place = |mode: u32, by: i64| {
        let n = base(n, true);
        match mode {
            1 => format!("[{n}], #{by}"),
            2 => format!("[{n}, #{by}]"),
            _ => format!("[{n}, #{by}]!"),
        }
    };
    if code & 0xFE40_0000 == 0x6800_0000 && bits(code, 23, 2) != 0 {
        let at = place(bits(code, 23, 2), sign(bits(code, 15, 7), 7) * 16);
        return Some(format!(
            "stgp {}, {}, {at}",
            reg(t, true),
            reg(bits(code, 10, 5), true)
        ));
    }
    if code & 0xFF20_0000 != 0xD920_0000 {
        return None;
    }
    let (op, mode) = (bits(code, 22, 2), bits(code, 10, 2));
    let by = sign(bits(code, 12, 9), 9) * 16;
    match (mode, op) {
        (0, 1) => Some(format!("ldg {}, {}", reg(t, true), place(2, by))),
        (0, _) => None,
        _ => {
            let name = ["stg", "stzg", "st2g", "stz2g"][op as usize];
            Some(format!("{name} {}, {}", base(t, true), place(mode, by)))
        }
    }
}

/// The ordered loads and stores with an offset.
fn ordered(code: u32) -> Option<String> {
    let (size, op) = (bits(code, 30, 2), bits(code, 22, 2));
    let width = ["b", "h", "w", ""][size as usize];
    let (name, wide) = match op {
        0 => ("stlur", size == 3),
        1 => ("ldapur", size == 3),
        _ => ("ldapurs", op == 2),
    };
    let width = if size == 2 && op < 2 { "" } else { width };
    let (t, n) = (reg(bits(code, 0, 5), wide), base(bits(code, 5, 5), true));
    let by = sign(bits(code, 12, 9), 9);
    (bits(code, 21, 1) == 0).then(|| format!("{name}{width} {t}, [{n}, #{by}]"))
}

/// The three parts of a memory copy or fill.
fn copy(code: u32) -> Option<String> {
    if bits(code, 21, 1) == 1 || bits(code, 10, 2) != 1 {
        return None;
    }
    let [d, n, s] = [0, 5, 16].map(|at| reg(bits(code, at, 5), true));
    let (stage, hint) = (bits(code, 22, 2), bits(code, 12, 4));
    let part = |stage: u32| ["p", "m", "e"].get(stage as usize);
    let forward = bits(code, 26, 1) == 0;
    if stage == 3 {
        let kind = if forward { "set" } else { "setg" };
        let part = part(hint >> 2)?;
        let hint = ["", "t", "n", "tn"][hint as usize & 3];
        return Some(format!("{kind}{part}{hint} [{d}]!, {n}!, {s}"));
    }
    let name = if forward { "cpyf" } else { "cpy" };
    let hint = HINTS[hint as usize];
    Some(format!("{name}{}{hint} [{d}]!, [{s}]!, {n}!", part(stage)?))
}

/// The mnemonic after `ld` or `st`, and the register of a single access.
fn accessed(code: u32) -> Option<(bool, String, String)> {
    let (size, opc, t) = (bits(code, 30, 2), bits(code, 22, 2), bits(code, 0, 5));
    if bits(code, 26, 1) == 1 {
        let kind = match (opc, size) {
            (2 | 3, 0) => 'q',
            (0 | 1, _) => ['b', 'h', 's', 'd'][size as usize],
            _ => return None,
        };
        return Some((opc & 1 == 1, "r".into(), format!("{kind}{t}")));
    }
    let width = ["b", "h", "w", ""][size as usize];
    Some(match opc {
        0 | 1 => {
            let width = if size == 2 { "" } else { width };
            (opc == 1, format!("r{width}"), reg(t, size == 3))
        }
        _ if size == 3 || size == 2 && opc == 3 => return None,
        _ => (true, format!("rs{width}"), reg(t, opc == 2)),
    })
}

fn single(code: u32) -> Option<String> {
    let indexed = bits(code, 24, 1) == 0 && bits(code, 21, 1) == 1;
    if code & 0xFEC0_0000 == 0xF880_0000 && (!indexed || bits(code, 10, 2) == 2) {
        let load = single(code - 0x40_0000)?;
        let (name, rest) = load.split_once(' ')?;
        let name = if name == "ldur" { "prfum" } else { "prfm" };
        let (_, place) = rest
            .split_once(',')
            .filter(|_| name == "prfum" || load.starts_with("ldr "))?;
        return Some(format!("{name} #{},{place}", bits(code, 0, 5)));
    }
    let n = base(bits(code, 5, 5), true);
    let near = sign(bits(code, 12, 9), 9);
    if bits(code, 24, 1) == 0 && bits(code, 21, 1) == 1 && bits(code, 10, 2) == 0 {
        return atomic(code, &n);
    }
    if code & 0xFF20_0400 == 0xF820_0400 {
        return Some(checked(code, &n));
    }
    let (load, rest, t) = accessed(code)?;
    let name = |mode: &str| format!("{}{mode}{rest} {t}", if load { "ld" } else { "st" });
    if bits(code, 24, 1) == 1 {
        let q = bits(code, 26, 1) == 1 && bits(code, 23, 1) == 1;
        let size = if q { 4 } else { bits(code, 30, 2) };
        return Some(format!(
            "{}, [{n}, #{}]",
            name(""),
            bits(code, 10, 12) << size
        ));
    }
    if bits(code, 21, 1) == 1 {
        let extend = bits(code, 13, 3);
        let m = reg(bits(code, 16, 5), extend & 1 == 1);
        let q = bits(code, 26, 1) == 1 && bits(code, 23, 1) == 1;
        let size = if q { 4 } else { bits(code, 30, 2) };
        let by = match (EXTEND[extend as usize], bits(code, 12, 1)) {
            ("uxtx", 0) => String::new(),
            ("uxtx", _) => format!(", lsl #{size}"),
            (kind, 0) => format!(", {kind}"),
            (kind, _) => format!(", {kind} #{size}"),
        };
        return Some(format!("{}, [{n}, {m}{by}]", name("")));
    }
    match bits(code, 10, 2) {
        // `ldur`: the `r` of `ldr` gets a `u` before it.
        0 => Some(format!("{}, [{n}, #{near}]", name("u"))),
        1 => Some(format!("{}, [{n}], #{near}", name(""))),
        3 => Some(format!("{}, [{n}, #{near}]!", name(""))),
        _ => None,
    }
}

fn pair(code: u32) -> Option<String> {
    let opc = bits(code, 30, 2);
    let load = bits(code, 22, 1) == 1;
    let (t, u) = (bits(code, 0, 5), bits(code, 10, 5));
    let mode = bits(code, 23, 2);
    let (size, t, u) = if bits(code, 26, 1) == 1 {
        let kind = ["s", "d", "q"].get(opc as usize)?;
        (opc + 2, format!("{kind}{t}"), format!("{kind}{u}"))
    } else {
        let wide = opc > 0;
        (2 + (opc >> 1), reg(t, wide), reg(u, wide))
    };
    let name = match (load, mode) {
        _ if opc == 1 && bits(code, 26, 1) == 0 => "ldpsw",
        (true, 0) => "ldnp",
        (false, 0) => "stnp",
        (true, _) => "ldp",
        (false, _) => "stp",
    };
    let n = base(bits(code, 5, 5), true);
    let by = sign(bits(code, 15, 7), 7) << size;
    Some(match mode {
        1 => format!("{name} {t}, {u}, [{n}], #{by}"),
        3 => format!("{name} {t}, {u}, [{n}, #{by}]!"),
        _ => format!("{name} {t}, {u}, [{n}, #{by}]"),
    })
}

/// `ldraa` and `ldrab`.
fn checked(code: u32, n: &str) -> String {
    let key = if bits(code, 23, 1) == 1 { 'b' } else { 'a' };
    let by = sign(bits(code, 22, 1) << 9 | bits(code, 12, 9), 10) * 8;
    let after = if bits(code, 11, 1) == 1 { "!" } else { "" };
    format!(
        "ldra{key} {}, [{n}, #{by}]{after}",
        reg(bits(code, 0, 5), true)
    )
}

/// The LSE atomics.
fn atomic(code: u32, n: &str) -> Option<String> {
    let size = bits(code, 30, 2);
    let width = ["b", "h", "", ""][size as usize];
    let order = ["", "l", "a", "al"][bits(code, 22, 2) as usize];
    let (s, t) = (bits(code, 16, 5), reg(bits(code, 0, 5), size == 3));
    if code & 0x3FFF_FC00 == 0x38BF_C000 {
        return Some(format!("ldapr{width} {t}, [{n}]"));
    }
    let which = bits(code, 12, 4) as usize;
    let names = [
        "ldadd", "ldclr", "ldeor", "ldset", "ldsmax", "ldsmin", "ldumax", "ldumin", "swp",
    ];
    let s = reg(s, size == 3);
    Some(format!(
        "{}{order}{width} {s}, {t}, [{n}]",
        names.get(which)?
    ))
}

fn exclusive(code: u32) -> Option<String> {
    let size = bits(code, 30, 2);
    let width = ["b", "h", "", ""][size as usize];
    let n = base(bits(code, 5, 5), true);
    let (s, t) = (bits(code, 16, 5), reg(bits(code, 0, 5), size == 3));
    let order = match (bits(code, 22, 1), bits(code, 15, 1)) {
        (0, 0) => "",
        (1, 0) => "a",
        (0, _) => "l",
        _ => "al",
    };
    if code & 0xBFA0_7C00 == 0x0820_7C00 {
        let first = bits(code, 0, 5);
        if s % 2 == 1 || first % 2 == 1 {
            return None;
        }
        let name = |n| reg(n, size == 1);
        let (s, u, t, v) = (name(s), name(s + 1), name(first), name(first + 1));
        return Some(format!("casp{order} {s}, {u}, {t}, {v}, [{n}]"));
    }
    if code & 0x3FA0_7C00 == 0x08A0_7C00 {
        return Some(format!(
            "cas{order}{width} {}, {t}, [{n}]",
            reg(s, size == 3)
        ));
    }
    let name = match code & 0x3FE0_FC00 {
        _ if size > 1 && code & 0x3FA0_0000 == 0x0820_0000 => {
            let order = bits(code, 15, 1) == 1;
            let u = reg(bits(code, 10, 5), size == 3);
            return Some(if bits(code, 22, 1) == 1 {
                format!("{} {t}, {u}, [{n}]", ["ldxp", "ldaxp"][order as usize])
            } else {
                let name = ["stxp", "stlxp"][order as usize];
                format!("{name} {}, {t}, {u}, [{n}]", reg(s, false))
            });
        }
        0x0840_7C00 => "ldxr",
        0x0840_FC00 => "ldaxr",
        0x08C0_FC00 => "ldar",
        0x0880_FC00 => "stlr",
        0x0800_7C00 => return Some(format!("stxr{width} {}, {t}, [{n}]", reg(s, false))),
        0x0800_FC00 => return Some(format!("stlxr{width} {}, {t}, [{n}]", reg(s, false))),
        _ => return None,
    };
    Some(format!("{name}{width} {t}, [{n}]"))
}

fn literal(code: u32) -> Option<String> {
    let away = sign(bits(code, 5, 19), 19) * 4;
    let t = bits(code, 0, 5);
    let opc = bits(code, 30, 2) as usize;
    let (name, t) = if bits(code, 26, 1) == 1 {
        ("ldr", format!("{}{t}", ["s", "d", "q"].get(opc)?))
    } else {
        match opc {
            2 => ("ldrsw", reg(t, true)),
            3 => return None,
            opc => ("ldr", reg(t, opc == 1)),
        }
    };
    Some(format!("{name} {t}, .{away:+}"))
}

pub(super) fn decode(code: u32) -> Option<String> {
    let wide = code >> 31 == 1;
    if code < 0x1_0000 {
        return Some(format!("udf #{code}"));
    }
    if let Some(text) = tags(code) {
        return Some(text);
    }
    match bits(code, 24, 5) {
        0x10..=0x13 => immediate(code, wide),
        0x14..=0x17 => branch(code),
        0x0A | 0x0B | 0x1A | 0x1B => register(code, wide),
        _ => match (bits(code, 27, 3), bits(code, 24, 3)) {
            (7, 0 | 1 | 4 | 5) => single(code),
            (3, 1) if bits(code, 10, 2) == 0 => ordered(code),
            (3, 1 | 5) if code >> 30 == 0 => copy(code),
            (3, 0 | 4) => literal(code),
            (5, 0 | 1 | 4 | 5) => pair(code),
            (1, 0) => exclusive(code),
            (1, 4 | 5) if code >> 31 == 0 => simd::structure(code),
            (1 | 3 | 5 | 7, 6 | 7) => simd::decode(code),
            _ => None,
        },
    }
}
