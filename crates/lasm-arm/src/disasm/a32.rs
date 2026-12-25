use super::{COND, SHIFT, bits, neon};

pub(super) fn reg(n: u32) -> String {
    match n {
        13 => "sp".into(),
        14 => "lr".into(),
        15 => "pc".into(),
        _ => format!("r{n}"),
    }
}

pub(super) fn list(mask: u32) -> String {
    let regs: Vec<String> = (0..16).filter(|n| mask >> n & 1 == 1).map(reg).collect();
    format!("{{{}}}", regs.join(", "))
}

fn shifted(code: u32) -> String {
    let m = reg(bits(code, 0, 4));
    let kind = SHIFT[bits(code, 5, 2) as usize];
    if bits(code, 4, 1) == 1 {
        return format!("{m}, {kind} {}", reg(bits(code, 8, 4)));
    }
    match (kind, bits(code, 7, 5)) {
        ("lsl", 0) => m,
        ("ror", 0) => format!("{m}, rrx"),
        (_, 0) => format!("{m}, {kind} #32"),
        (_, by) => format!("{m}, {kind} #{by}"),
    }
}

fn data(code: u32, c: &str) -> Option<String> {
    let names = [
        "and", "eor", "sub", "rsb", "add", "adc", "sbc", "rsc", "tst", "teq", "cmp", "cmn", "orr",
        "mov", "bic", "mvn",
    ];
    let op = bits(code, 21, 4);
    let name = names[op as usize];
    let s = if bits(code, 20, 1) == 1 { "s" } else { "" };
    let (d, n) = (reg(bits(code, 12, 4)), reg(bits(code, 16, 4)));
    let second = if bits(code, 25, 1) == 1 {
        format!("#{}", bits(code, 0, 8).rotate_right(2 * bits(code, 8, 4)))
    } else {
        shifted(code)
    };
    Some(match op {
        8..=11 if s.is_empty() => return None,
        8..=11 => format!("{name}{c} {n}, {second}"),
        13 | 15 => format!("{name}{s}{c} {d}, {second}"),
        _ => format!("{name}{s}{c} {d}, {n}, {second}"),
    })
}

fn address(code: u32, by: &str) -> String {
    let n = reg(bits(code, 16, 4));
    match (bits(code, 24, 1), bits(code, 21, 1)) {
        (0, _) => format!("[{n}], {by}"),
        (_, 0) => format!("[{n}, {by}]"),
        _ => format!("[{n}, {by}]!"),
    }
}

fn unprivileged(code: u32) -> &'static str {
    match (bits(code, 24, 1), bits(code, 21, 1)) {
        (0, 1) => "t",
        _ => "",
    }
}

fn transfer(code: u32, c: &str) -> Option<String> {
    let load = if bits(code, 20, 1) == 1 { "ldr" } else { "str" };
    let byte = if bits(code, 22, 1) == 1 { "b" } else { "" };
    let minus = if bits(code, 23, 1) == 0 { "-" } else { "" };
    let by = if bits(code, 25, 1) == 0 {
        format!("#{minus}{}", bits(code, 0, 12))
    } else if bits(code, 4, 1) == 0 {
        format!("{minus}{}", shifted(code))
    } else {
        return None;
    };
    let t = reg(bits(code, 12, 4));
    let user = unprivileged(code);
    Some(format!("{load}{byte}{user}{c} {t}, {}", address(code, &by)))
}

fn narrow_transfer(code: u32, c: &str) -> Option<String> {
    let name = match (bits(code, 20, 1), bits(code, 5, 2)) {
        (0, 1) => "strh",
        (0, 2) => "ldrd",
        (0, 3) => "strd",
        (_, 1) => "ldrh",
        (_, 2) => "ldrsb",
        (_, 3) => "ldrsh",
        _ => return None,
    };
    let minus = if bits(code, 23, 1) == 0 { "-" } else { "" };
    let by = if bits(code, 22, 1) == 1 {
        format!("#{minus}{}", bits(code, 8, 4) << 4 | bits(code, 0, 4))
    } else {
        format!("{minus}{}", reg(bits(code, 0, 4)))
    };
    let t = bits(code, 12, 4);
    let t = if name.ends_with('d') {
        format!("{}, {}", reg(t), reg((t + 1) & 15))
    } else {
        reg(t)
    };
    let user = unprivileged(code);
    if !user.is_empty() && name.ends_with('d') {
        return None;
    }
    Some(format!("{name}{user}{c} {t}, {}", address(code, &by)))
}

fn multiple(code: u32, c: &str) -> Option<String> {
    let n = reg(bits(code, 16, 4));
    let regs = list(code & 0xFFFF);
    match code & 0x0FFF_0000 {
        0x092D_0000 => return Some(format!("push{c} {regs}")),
        0x08BD_0000 => return Some(format!("pop{c} {regs}")),
        _ if bits(code, 22, 1) == 1 => return None,
        _ => {}
    }
    let mode = ["da", "ia", "db", "ib"][bits(code, 23, 2) as usize];
    let name = if bits(code, 20, 1) == 1 { "ldm" } else { "stm" };
    let write = if bits(code, 21, 1) == 1 { "!" } else { "" };
    Some(format!("{name}{mode}{c} {n}{write}, {regs}"))
}

fn exclusive(code: u32, c: &str) -> Option<String> {
    let (n, t) = (reg(bits(code, 16, 4)), bits(code, 12, 4));
    let size = ["", "d", "b", "h"][bits(code, 21, 2) as usize];
    let pair = |t: u32| match size {
        "d" => format!("{}, {}", reg(t), reg((t + 1) & 15)),
        _ => reg(t),
    };
    let load = bits(code, 20, 1) == 1;
    let ordered = bits(code, 8, 2);
    if bits(code, 23, 1) == 0 || ordered == 1 || ordered == 0 && size == "d" {
        return None;
    }
    if ordered == 0 {
        return Some(if load {
            format!("lda{size}{c} {}, [{n}]", reg(t))
        } else {
            format!("stl{size}{c} {}, [{n}]", reg(bits(code, 0, 4)))
        });
    }
    let r = if ordered == 2 { "a" } else { "r" };
    Some(if load {
        format!("ld{r}ex{size}{c} {}, [{n}]", pair(t))
    } else {
        let from = pair(bits(code, 0, 4));
        let r = if ordered == 2 { "l" } else { "r" };
        format!("st{r}ex{size}{c} {}, {from}, [{n}]", reg(t))
    })
}

pub(super) const HALVES: [&str; 4] = ["bb", "tb", "bt", "tt"];

fn multiply(code: u32, c: &str) -> Option<String> {
    let [d, a, m, n] = [16, 12, 8, 0].map(|low| reg(bits(code, low, 4)));
    let s = if bits(code, 20, 1) == 1 { "s" } else { "" };
    Some(match bits(code, 21, 7) {
        0 => format!("mul{s}{c} {d}, {n}, {m}"),
        1 => format!("mla{s}{c} {d}, {n}, {m}, {a}"),
        3 => format!("mls{c} {d}, {n}, {m}, {a}"),
        2 => format!("umaal{c} {a}, {d}, {n}, {m}"),
        k @ 4..=7 => {
            let name = ["umull", "umlal", "smull", "smlal"][k as usize - 4];
            format!("{name}{s}{c} {a}, {d}, {n}, {m}")
        }
        _ => return None,
    })
}

fn status(code: u32) -> Option<&'static str> {
    [
        None,
        Some("apsr_g"),
        Some("apsr_nzcvq"),
        Some("apsr_nzcvqg"),
    ][bits(code, 18, 2) as usize]
}

fn misc(code: u32, c: &str) -> Option<String> {
    let [d, a, s, m] = [16, 12, 8, 0].map(|low| reg(bits(code, low, 4)));
    let xy = HALVES[bits(code, 5, 2) as usize];
    Some(match (bits(code, 20, 8), bits(code, 4, 4)) {
        (0x12, 1) => format!("bx{c} {m}"),
        (0x12, 3) => format!("blx{c} {m}"),
        (0x12, 7) => format!("bkpt #{}", bits(code, 8, 12) << 4 | bits(code, 0, 4)),
        (0x10 | 0x12 | 0x14, 4) => {
            let kind = if bits(code, 9, 1) == 1 { "c" } else { "" };
            let width = ["b", "h", "w"][bits(code, 21, 2) as usize];
            format!("crc32{kind}{width} {a}, {d}, {m}")
        }
        (0x16, 1) => format!("clz{c} {a}, {m}"),
        (0x10, 0) => format!("mrs{c} {a}, apsr"),
        (0x12, 0) if code & 0x3FF00 == 0xF000 => format!("msr{c} {}, {m}", status(code)?),
        (0x10 | 0x12 | 0x14 | 0x16, 5) => {
            let name = ["qadd", "qsub", "qdadd", "qdsub"][bits(code, 21, 2) as usize];
            format!("{name}{c} {a}, {m}, {d}")
        }
        (0x10, 8 | 10 | 12 | 14) => format!("smla{xy}{c} {d}, {m}, {s}, {a}"),
        (0x12, 8 | 12) => format!("smlaw{}{c} {d}, {m}, {s}, {a}", &xy[1..]),
        (0x12, 10 | 14) => format!("smulw{}{c} {d}, {m}, {s}", &xy[1..]),
        (0x14, 8 | 10 | 12 | 14) => format!("smlal{xy}{c} {a}, {d}, {m}, {s}"),
        (0x16, 8 | 10 | 12 | 14) => format!("smul{xy}{c} {d}, {m}, {s}"),
        _ => return None,
    })
}

fn media(code: u32, c: &str) -> Option<String> {
    let [n, d, s, m] = [16, 12, 8, 0].map(|low| reg(bits(code, low, 4)));
    let turn = match bits(code, 10, 2) {
        0 => String::new(),
        by => format!(", ror #{}", by * 8),
    };
    let alone = bits(code, 16, 4) == 15;
    let extend = |name: &str| {
        Some(if alone {
            format!("{}{}{c} {d}, {m}{turn}", &name[..3], &name[4..])
        } else {
            format!("{name}{c} {d}, {n}, {m}{turn}")
        })
    };
    // In the multiplies the destination is where the others have a source.
    let long = |name: &str, plain: &str| {
        let round = if bits(code, 5, 1) == 1 { "r" } else { "" };
        Some(if bits(code, 12, 4) == 15 {
            format!("{plain}{round}{c} {n}, {m}, {s}")
        } else {
            format!("{name}{round}{c} {n}, {m}, {s}, {d}")
        })
    };
    let by = bits(code, 7, 5);
    let (top, op) = (bits(code, 16, 5), bits(code, 4, 4));
    let cross = if op & 2 == 2 { "x" } else { "" };
    let sixteen = bits(code, 16, 4);
    match (bits(code, 20, 8), op) {
        (group @ (0x61..=0x63 | 0x65..=0x67), _) if op & 1 == 1 => {
            let kind = ["s", "q", "sh", "", "u", "uq", "uh"][group as usize - 0x61];
            let name = match op >> 1 {
                0 => "add16",
                1 => "asx",
                2 => "sax",
                3 => "sub16",
                4 => "add8",
                7 => "sub8",
                _ => return None,
            };
            Some(format!("{kind}{name}{c} {d}, {n}, {m}"))
        }
        (0x68, 1 | 9) if by == 0 => Some(format!("pkhbt{c} {d}, {n}, {m}")),
        (0x68, 1 | 9) => Some(format!("pkhbt{c} {d}, {n}, {m}, lsl #{by}")),
        (0x68, 5 | 13) => {
            let by = if by == 0 { 32 } else { by };
            Some(format!("pkhtb{c} {d}, {n}, {m}, asr #{by}"))
        }
        (0x68, 11) => Some(format!("sel{c} {d}, {n}, {m}")),
        (0x68, 7) => extend("sxtab16"),
        (0x6C, 7) => extend("uxtab16"),
        (0x6A, 3) => Some(format!("ssat16{c} {d}, #{}, {m}", sixteen + 1)),
        (0x6E, 3) => Some(format!("usat16{c} {d}, #{sixteen}, {m}")),
        (0x70, 1 | 3 | 5 | 7) => {
            let kind = if op & 4 == 0 { "ad" } else { "sd" };
            Some(match bits(code, 12, 4) {
                15 => format!("smu{kind}{cross}{c} {n}, {m}, {s}"),
                _ => format!("sml{kind}{cross}{c} {n}, {m}, {s}, {d}"),
            })
        }
        (0x74, 1 | 3 | 5 | 7) => {
            let kind = if op & 4 == 0 { "ald" } else { "sld" };
            Some(format!("sml{kind}{cross}{c} {d}, {n}, {m}, {s}"))
        }
        (0x78, 1) => Some(match bits(code, 12, 4) {
            15 => format!("usad8{c} {n}, {m}, {s}"),
            _ => format!("usada8{c} {n}, {m}, {s}, {d}"),
        }),
        (0x6A, 7) => extend("sxtab"),
        (0x6B, 7) => extend("sxtah"),
        (0x6E, 7) => extend("uxtab"),
        (0x6F, 7) => extend("uxtah"),
        (0x6B, 3) => Some(format!("rev{c} {d}, {m}")),
        (0x6B, 11) => Some(format!("rev16{c} {d}, {m}")),
        (0x6F, 3) => Some(format!("rbit{c} {d}, {m}")),
        (0x6F, 11) => Some(format!("revsh{c} {d}, {m}")),
        (0x6A | 0x6B | 0x6E | 0x6F, _) if op & 3 == 1 => {
            let (name, add) = if code >> 22 & 1 == 0 {
                ("ssat", 1)
            } else {
                ("usat", 0)
            };
            let shift = match (bits(code, 6, 1), by) {
                (0, 0) => String::new(),
                (0, by) => format!(", lsl #{by}"),
                (_, 0) => ", asr #32".into(),
                (_, by) => format!(", asr #{by}"),
            };
            Some(format!("{name}{c} {d}, #{}, {m}{shift}", top + add))
        }
        (0x71, 1) => Some(format!("sdiv{c} {n}, {m}, {s}")),
        (0x73, 1) => Some(format!("udiv{c} {n}, {m}, {s}")),
        (0x75, 1 | 3) => long("smmla", "smmul"),
        (0x75, 13 | 15) => long("smmls", "smmls"),
        (0x7A | 0x7B, _) if op & 7 == 5 => Some(format!("sbfx{c} {d}, {m}, #{by}, #{}", top + 1)),
        (0x7E | 0x7F, _) if op & 7 == 5 => Some(format!("ubfx{c} {d}, {m}, #{by}, #{}", top + 1)),
        (0x7C | 0x7D, _) if op & 7 == 1 && top >= by => {
            let width = top + 1 - by;
            Some(match bits(code, 0, 4) {
                15 => format!("bfc{c} {d}, #{by}, #{width}"),
                _ => format!("bfi{c} {d}, {m}, #{by}, #{width}"),
            })
        }
        (0x7F, 15) => Some(format!(
            "udf #{}",
            bits(code, 8, 12) << 4 | bits(code, 0, 4)
        )),
        _ => None,
    }
}

fn unconditional(code: u32) -> Option<String> {
    if let Some(text) = neon::decode(code, "") {
        return Some(text);
    }
    if bits(code, 25, 3) == 5 {
        let away = super::sign(bits(code, 0, 24), 24) * 4 + i64::from(bits(code, 24, 1)) * 2 + 8;
        return Some(format!("blx .{away:+}"));
    }
    let field = bits(code, 0, 4);
    match code & 0xFFFF_FFF0 {
        0xF57F_F010 => return Some("clrex".into()),
        0xF57F_F040 => return Some(format!("dsb #{field}")),
        0xF57F_F050 => return Some(format!("dmb #{field}")),
        0xF57F_F060 => return Some("isb".into()),
        _ => {}
    }
    let name = match code & 0xFD70_F000 {
        0xF550_F000 => "pld",
        0xF510_F000 => "pldw",
        0xF450_F000 => "pli",
        _ => return None,
    };
    let n = reg(bits(code, 16, 4));
    Some(if bits(code, 25, 1) == 1 {
        format!("{name} [{n}, {}]", shifted(code))
    } else {
        let minus = if bits(code, 23, 1) == 0 { "-" } else { "" };
        format!("{name} [{n}, #{minus}{}]", bits(code, 0, 12))
    })
}

pub(super) fn barrier(code: u32, c: &str) -> Option<String> {
    if code & 0x0FFF_0FFF == 0x0E1D_0F70 {
        return Some(format!(
            "mrc{c} p15, 0, {}, c13, c0, 3",
            reg(bits(code, 12, 4))
        ));
    }
    if code & 0x0FFF_0FFF == 0x0E1E_0F10 {
        return Some(format!(
            "mrc{c} p15, 0, {}, c14, c0, 0",
            reg(bits(code, 12, 4))
        ));
    }
    if code & 0x0FF0_0FEF == 0x0C50_0F0E {
        let (low, high) = (reg(bits(code, 12, 4)), reg(bits(code, 16, 4)));
        return Some(format!(
            "mrrc{c} p15, {}, {low}, {high}, c14",
            bits(code, 4, 1)
        ));
    }
    (code & 0x0FFF_0F10 == 0x0E07_0F10).then(|| {
        let (t, m, kind) = (bits(code, 12, 4), bits(code, 0, 4), bits(code, 5, 3));
        format!("mcr{c} p15, 0, {}, c7, c{m}, {kind}", reg(t))
    })
}

pub(super) fn decode(code: u32) -> Option<String> {
    let Some(&c) = COND.get(code as usize >> 28) else {
        return unconditional(code);
    };
    let d = reg(bits(code, 12, 4));
    match bits(code, 25, 3) {
        0 if code & 0x90 == 0x90 => match (bits(code, 5, 2), bits(code, 24, 1)) {
            (0, 0) => multiply(code, c),
            (0, _) => exclusive(code, c),
            _ => narrow_transfer(code, c),
        },
        0 if code & 0x0190_0000 == 0x0100_0000 => misc(code, c),
        1 if code & 0x0190_0000 == 0x0100_0000 => {
            let value = bits(code, 16, 4) << 12 | bits(code, 0, 12);
            match bits(code, 20, 5) {
                0x10 => Some(format!("movw{c} {d}, #{value}")),
                0x14 => Some(format!("movt{c} {d}, #{value}")),
                0x12 if code & 0x3F000 == 0xF000 && bits(code, 18, 2) != 0 => {
                    let word = bits(code, 0, 8).rotate_right(2 * bits(code, 8, 4));
                    Some(format!("msr{c} {}, #{word}", status(code)?))
                }
                _ if code & 0x0FFF_FFFF == 0x0320_F014 => Some(format!("csdb{c}")),
                _ if code & 0x0FFF_FFF0 == 0x0320_F0F0 => {
                    Some(format!("dbg{c} #{}", bits(code, 0, 4)))
                }
                _ if code & 0x0FFF_FFF8 == 0x0320_F000 => {
                    let names = ["nop", "yield", "wfe", "wfi", "sev", "sevl"];
                    Some(format!("{}{c}", names.get(bits(code, 0, 3) as usize)?))
                }
                _ => None,
            }
        }
        0 | 1 => data(code, c),
        3 if bits(code, 4, 1) == 1 => media(code, c),
        2 | 3 => transfer(code, c),
        4 => multiple(code, c),
        5 => {
            let name = if bits(code, 24, 1) == 1 { "bl" } else { "b" };
            let away = super::sign(bits(code, 0, 24), 24) * 4 + 8;
            Some(format!("{name}{c} .{away:+}"))
        }
        6 | 7 if bits(code, 25, 3) == 6 || bits(code, 24, 1) == 0 => {
            barrier(code, c).or_else(|| neon::decode(code & 0x0FFF_FFFF, c))
        }
        7 if bits(code, 24, 1) == 1 => Some(format!("svc{c} #{}", bits(code, 0, 24))),
        _ => None,
    }
}
