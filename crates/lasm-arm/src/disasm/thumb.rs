use super::a32::{HALVES, barrier, list, reg};
use super::{COND, SHIFT, bits, neon, sign};

/// The 16-bit instructions, as they are outside an `it` block.
pub(super) fn narrow(code: u32) -> Option<String> {
    let low = |at: u32| reg(bits(code, at, 3));
    let (d, n, m) = (low(0), low(3), low(6));
    let by = bits(code, 6, 5);
    let top = low(8);
    let byte = bits(code, 0, 8);
    Some(match code >> 11 {
        0 if by == 0 => format!("movs {d}, {n}"),
        kind @ 0..=2 => {
            let by = if by == 0 { 32 } else { by };
            format!("{}s {d}, {n}, #{by}", SHIFT[kind as usize])
        }
        3 => {
            let name = ["adds", "subs"][bits(code, 9, 1) as usize];
            let second = if bits(code, 10, 1) == 1 {
                format!("#{}", bits(code, 6, 3))
            } else {
                m
            };
            format!("{name} {d}, {n}, {second}")
        }
        4 => format!("movs {top}, #{byte}"),
        5 => format!("cmp {top}, #{byte}"),
        6 => format!("adds {top}, #{byte}"),
        7 => format!("subs {top}, #{byte}"),
        8 if bits(code, 10, 1) == 0 => match bits(code, 6, 4) {
            8 => format!("tst {d}, {n}"),
            9 => format!("rsbs {d}, {n}, #0"),
            10 => format!("cmp {d}, {n}"),
            11 => format!("cmn {d}, {n}"),
            13 => format!("muls {d}, {n}, {d}"),
            15 => format!("mvns {d}, {n}"),
            op => {
                let names = [
                    "ands", "eors", "lsls", "lsrs", "asrs", "adcs", "sbcs", "rors", "", "", "", "",
                    "orrs", "", "bics", "",
                ];
                format!("{} {d}, {d}, {n}", names[op as usize])
            }
        },
        8 => {
            let d = reg(bits(code, 7, 1) << 3 | bits(code, 0, 3));
            let m = reg(bits(code, 3, 4));
            match bits(code, 7, 3) {
                0 | 1 => format!("add {d}, {m}"),
                2 | 3 => format!("cmp {d}, {m}"),
                4 | 5 => format!("mov {d}, {m}"),
                6 => format!("bx {m}"),
                _ => format!("blx {m}"),
            }
        }
        9 => format!("ldr {top}, [pc, #{}]", byte * 4),
        10 | 11 => {
            let names = [
                "str", "strh", "strb", "ldrsb", "ldr", "ldrh", "ldrb", "ldrsh",
            ];
            format!("{} {d}, [{n}, {m}]", names[bits(code, 9, 3) as usize])
        }
        12 => format!("str {d}, [{n}, #{}]", by * 4),
        13 => format!("ldr {d}, [{n}, #{}]", by * 4),
        14 => format!("strb {d}, [{n}, #{by}]"),
        15 => format!("ldrb {d}, [{n}, #{by}]"),
        16 => format!("strh {d}, [{n}, #{}]", by * 2),
        17 => format!("ldrh {d}, [{n}, #{}]", by * 2),
        18 => format!("str {top}, [sp, #{}]", byte * 4),
        19 => format!("ldr {top}, [sp, #{}]", byte * 4),
        20 => format!("add {top}, pc, #{}", byte * 4),
        21 => format!("add {top}, sp, #{}", byte * 4),
        22 | 23 => return other(code),
        24 => format!("stmia {top}!, {}", list(byte)),
        25 if byte >> bits(code, 8, 3) & 1 == 1 => format!("ldmia {top}, {}", list(byte)),
        25 => format!("ldmia {top}!, {}", list(byte)),
        26 | 27 => match bits(code, 8, 4) {
            14 => format!("udf #{byte}"),
            15 => format!("svc #{byte}"),
            c => format!("b{}.n .{:+}", COND[c as usize], sign(byte, 8) * 2 + 4),
        },
        28 => format!("b.n .{:+}", sign(bits(code, 0, 11), 11) * 2 + 4),
        _ => return None,
    })
}

fn other(code: u32) -> Option<String> {
    let (d, m) = (reg(bits(code, 0, 3)), reg(bits(code, 3, 3)));
    Some(match bits(code, 8, 4) {
        0 => {
            let name = ["add", "sub"][bits(code, 7, 1) as usize];
            format!("{name} sp, sp, #{}", bits(code, 0, 7) * 4)
        }
        1 | 3 | 9 | 11 => {
            let name = ["cbz", "cbnz"][bits(code, 11, 1) as usize];
            let away = bits(code, 9, 1) << 6 | bits(code, 3, 5) << 1;
            format!("{name} {d}, .+{}", away + 4)
        }
        2 => {
            let name = ["sxth", "sxtb", "uxth", "uxtb"][bits(code, 6, 2) as usize];
            format!("{name} {d}, {m}")
        }
        4 | 5 => format!("push {}", list(bits(code, 8, 1) << 14 | bits(code, 0, 8))),
        12 | 13 => format!("pop {}", list(bits(code, 8, 1) << 15 | bits(code, 0, 8))),
        10 => {
            let name = ["rev", "rev16", "", "revsh"][bits(code, 6, 2) as usize];
            format!("{name} {d}, {m}")
        }
        14 => format!("bkpt #{}", bits(code, 0, 8)),
        15 if bits(code, 0, 4) != 0 => {
            let given = super::conditions(code)?;
            let same = |c: &str| c == given[0];
            let ways = given[1..].iter().map(|c| if same(c) { 't' } else { 'e' });
            format!("it{} {}", ways.collect::<String>(), given[0])
        }
        15 => {
            let names = ["nop", "yield", "wfe", "wfi", "sev", "sevl"];
            format!("{}.n", names.get(bits(code, 4, 4) as usize)?)
        }
        _ => return None,
    })
}

/// The constant `i:imm3:imm8` stands for.
fn constant(code: u32) -> u32 {
    let field = plain(code);
    let byte = field & 0xFF;
    match field >> 8 {
        0 => byte,
        1 => byte * 0x0001_0001,
        2 => byte * 0x0100_0100,
        3 => byte * 0x0101_0101,
        _ => (0x80 | field & 0x7F).rotate_right(field >> 7),
    }
}

fn plain(code: u32) -> u32 {
    bits(code, 26, 1) << 11 | bits(code, 12, 3) << 8 | bits(code, 0, 8)
}

fn data(code: u32) -> Option<String> {
    let (d, n) = (bits(code, 8, 4), bits(code, 16, 4));
    let s = if bits(code, 20, 1) == 1 { "s" } else { "" };
    let second = if bits(code, 28, 1) == 1 {
        format!("#{}", constant(code))
    } else {
        let m = reg(bits(code, 0, 4));
        let by = bits(code, 12, 3) << 2 | bits(code, 6, 2);
        match (SHIFT[bits(code, 4, 2) as usize], by) {
            ("lsl", 0) => m,
            ("ror", 0) => format!("{m}, rrx"),
            (kind, 0) => format!("{m}, {kind} #32"),
            (kind, by) => format!("{m}, {kind} #{by}"),
        }
    };
    let (name, alone) = match bits(code, 21, 4) {
        0 => ("and", "tst"),
        1 => ("bic", ""),
        2 => ("orr", "mov"),
        3 => ("orn", "mvn"),
        4 => ("eor", "teq"),
        6 if bits(code, 28, 1) == 0 && s.is_empty() && code & 0x10 == 0 => {
            let name = if code & 0x20 == 0 { "pkhbt" } else { "pkhtb" };
            return Some(format!("{name} {}, {}, {second}", reg(d), reg(n)));
        }
        8 => ("add", "cmn"),
        10 => ("adc", ""),
        11 => ("sbc", ""),
        13 => ("sub", "cmp"),
        14 => ("rsb", ""),
        _ => return None,
    };
    Some(if n == 15 && matches!(name, "orr" | "orn") {
        format!("{alone}{s}.w {}, {second}", reg(d))
    } else if d == 15 && !alone.is_empty() {
        format!("{alone}.w {}, {second}", reg(n))
    } else {
        format!("{name}{s}.w {}, {}, {second}", reg(d), reg(n))
    })
}

/// The instructions with a 12- or 16-bit constant, and the bit fields.
fn plain_constant(code: u32) -> Option<String> {
    let (d, n) = (reg(bits(code, 8, 4)), reg(bits(code, 16, 4)));
    let value = plain(code);
    let half = bits(code, 16, 4) << 12 | value;
    let lsb = bits(code, 12, 3) << 2 | bits(code, 6, 2);
    let width = bits(code, 0, 5);
    let shift = match (bits(code, 21, 1), lsb) {
        (0, 0) => String::new(),
        (0, by) => format!(", lsl #{by}"),
        (_, by) => format!(", asr #{by}"),
    };
    Some(match bits(code, 20, 5) {
        0 if n == "pc" => format!("adr.w {d}, .+{}", value + 4),
        10 if n == "pc" => format!("adr.w {d}, .{:+}", 4 - i64::from(value)),
        0 => format!("addw {d}, {n}, #{value}"),
        10 => format!("subw {d}, {n}, #{value}"),
        4 => format!("movw {d}, #{half}"),
        12 => format!("movt {d}, #{half}"),
        18 if lsb == 0 => format!("ssat16 {d}, #{}, {n}", width + 1),
        26 if lsb == 0 => format!("usat16 {d}, #{width}, {n}"),
        16 | 18 => format!("ssat {d}, #{}, {n}{shift}", width + 1),
        24 | 26 => format!("usat {d}, #{width}, {n}{shift}"),
        20 => format!("sbfx {d}, {n}, #{lsb}, #{}", width + 1),
        28 => format!("ubfx {d}, {n}, #{lsb}, #{}", width + 1),
        22 if width >= lsb && n == "pc" => format!("bfc {d}, #{lsb}, #{}", width + 1 - lsb),
        22 if width >= lsb => format!("bfi {d}, {n}, #{lsb}, #{}", width + 1 - lsb),
        _ => return None,
    })
}

fn branch(code: u32) -> Option<String> {
    let (s, j1, j2) = (bits(code, 26, 1), bits(code, 13, 1), bits(code, 11, 1));
    let low = bits(code, 0, 11) << 1;
    let far = s << 24 | (!(j1 ^ s) & 1) << 23 | (!(j2 ^ s) & 1) << 22 | bits(code, 16, 10) << 12;
    let far = sign(far | low, 25) + 4;
    match (bits(code, 14, 1), bits(code, 12, 1)) {
        (1, 1) => return Some(format!("bl .{far:+}")),
        (1, _) => return Some(format!("blx .{far:+}")),
        (_, 1) => return Some(format!("b.w .{far:+}")),
        _ => {}
    }
    if let Some(c) = COND[..14].get(bits(code, 22, 4) as usize) {
        let away = s << 20 | j2 << 19 | j1 << 18 | bits(code, 16, 6) << 12 | low;
        return Some(format!("b{c}.w .{:+}", sign(away, 21) + 4));
    }
    let field = bits(code, 0, 4);
    match code & 0xFFFF_FFF0 {
        0xF3AF_80F0 => return Some(format!("dbg #{field}")),
        0xF3AF_8010 if field == 4 => return Some("csdb".into()),
        0xF3AF_8000 => {
            let names = ["nop", "yield", "wfe", "wfi", "sev", "sevl"];
            return Some(format!("{}.w", names.get(field as usize)?));
        }
        0xF3BF_8F20 => return Some("clrex".into()),
        0xF3BF_8F40 => return Some(format!("dsb #{field}")),
        0xF3BF_8F50 => return Some(format!("dmb #{field}")),
        0xF3BF_8F60 => return Some("isb".into()),
        _ => {}
    }
    match code & 0xFFF0_F000 {
        0xF3E0_8000 => Some(format!("mrs {}, apsr", reg(bits(code, 8, 4)))),
        0xF380_8000 => {
            let name = ["", "apsr_g", "apsr_nzcvq", "apsr_nzcvqg"][bits(code, 10, 2) as usize];
            (!name.is_empty()).then(|| format!("msr {name}, {}", reg(bits(code, 16, 4))))
        }
        0xF7F0_A000 => {
            let n = bits(code, 16, 4) << 12 | bits(code, 0, 12);
            Some(format!("udf.w #{n}"))
        }
        _ => None,
    }
}

fn single(code: u32) -> Option<String> {
    let (n, t) = (reg(bits(code, 16, 4)), bits(code, 12, 4));
    let load = bits(code, 20, 1) == 1;
    let width = ["b", "h", ""].get(bits(code, 21, 2) as usize)?;
    let name = match (load, bits(code, 24, 1)) {
        (true, 0) if t == 15 && !width.is_empty() => ["pld", "pldw"][(*width == "h") as usize],
        (true, 1) if t == 15 => "pli",
        (true, 0) => "ldr",
        (true, _) => "ldrs",
        (false, _) => "str",
    };
    let name = match name {
        "pld" | "pldw" | "pli" => name.to_string(),
        name => format!("{name}{width}.w {},", reg(t)),
    };
    let near = bits(code, 0, 8);
    if bits(code, 23, 1) == 1 || n == "pc" {
        let sign = if bits(code, 23, 1) == 1 { "" } else { "-" };
        return Some(format!("{name} [{n}, #{sign}{}]", bits(code, 0, 12)));
    }
    let up = if bits(code, 9, 1) == 1 { "" } else { "-" };
    Some(
        match (bits(code, 11, 1), bits(code, 10, 1), bits(code, 8, 1)) {
            (0, 0, 0) if bits(code, 6, 4) == 0 => {
                let m = reg(bits(code, 0, 4));
                match bits(code, 4, 2) {
                    0 => format!("{name} [{n}, {m}]"),
                    by => format!("{name} [{n}, {m}, lsl #{by}]"),
                }
            }
            (1, 1, 0) if up.is_empty() => {
                format!("{} [{n}, #{near}]", name.replace(".w", "t"))
            }
            (1, 1, 0) => format!("{name} [{n}, #{up}{near}]"),
            (1, 1, 1) => format!("{name} [{n}, #{up}{near}]!"),
            (1, 0, 1) => format!("{name} [{n}], #{up}{near}"),
            _ => return None,
        },
    )
}

/// `ldrd`, `strd`, the exclusives and the table branches.
fn double(code: u32) -> Option<String> {
    let [n, t, u, s] = [16, 12, 8, 0].map(|low| reg(bits(code, low, 4)));
    let by = bits(code, 0, 8) * 4;
    let load = bits(code, 20, 1) == 1;
    match (bits(code, 21, 4), bits(code, 4, 4)) {
        (2, _) if load => return Some(format!("ldrex {t}, [{n}, #{by}]")),
        (2, _) => return Some(format!("strex {u}, {t}, [{n}, #{by}]")),
        (6, 0) if load => return Some(format!("tbb [{n}, {s}]")),
        (6, 1) if load => return Some(format!("tbh [{n}, {s}, lsl #1]")),
        (6, 4) if load => return Some(format!("ldrexb {t}, [{n}]")),
        (6, 5) if load => return Some(format!("ldrexh {t}, [{n}]")),
        (6, 7) if load => return Some(format!("ldrexd {t}, {u}, [{n}]")),
        (6, kind @ 8..=15) => {
            let size = ["b", "h", "", "d"][kind as usize & 3];
            return match (load, kind) {
                (_, 11) => None,
                (true, 8..=10) => Some(format!("lda{size} {t}, [{n}]")),
                (false, 8..=10) => Some(format!("stl{size} {t}, [{n}]")),
                (true, 15) => Some(format!("ldaexd {t}, {u}, [{n}]")),
                (false, 15) => Some(format!("stlexd {s}, {t}, {u}, [{n}]")),
                (true, _) => Some(format!("ldaex{size} {t}, [{n}]")),
                (false, _) => Some(format!("stlex{size} {s}, {t}, [{n}]")),
            };
        }
        (6, 4) => return Some(format!("strexb {s}, {t}, [{n}]")),
        (6, 5) => return Some(format!("strexh {s}, {t}, [{n}]")),
        (6, 7) => return Some(format!("strexd {s}, {t}, {u}, [{n}]")),
        _ => {}
    }
    let name = if load { "ldrd" } else { "strd" };
    let minus = if bits(code, 23, 1) == 1 { "" } else { "-" };
    match (bits(code, 24, 1), bits(code, 21, 1)) {
        (1, 0) => Some(format!("{name} {t}, {u}, [{n}, #{minus}{by}]")),
        (1, _) => Some(format!("{name} {t}, {u}, [{n}, #{minus}{by}]!")),
        (_, 1) => Some(format!("{name} {t}, {u}, [{n}], #{minus}{by}")),
        _ => None,
    }
}

fn multiple(code: u32) -> Option<String> {
    let mode = match bits(code, 23, 2) {
        1 => "ia",
        2 => "db",
        _ => return None,
    };
    let name = if bits(code, 20, 1) == 1 { "ldm" } else { "stm" };
    let write = if bits(code, 21, 1) == 1 { "!" } else { "" };
    let n = reg(bits(code, 16, 4));
    Some(format!(
        "{name}{mode}.w {n}{write}, {}",
        list(code & 0xFFFF)
    ))
}

fn multiply(code: u32) -> Option<String> {
    let [n, a, d, m] = [16, 12, 8, 0].map(|low| reg(bits(code, low, 4)));
    let op = bits(code, 4, 4);
    let alone = a == "pc";
    let xy = HALVES[(bits(code, 5, 1) | bits(code, 4, 1) << 1) as usize];
    let round = if op & 1 == 1 { "r" } else { "" };
    let four = |name: &str| Some(format!("{name} {d}, {n}, {m}, {a}"));
    let long = |name: &str| Some(format!("{name} {a}, {d}, {n}, {m}"));
    match (bits(code, 20, 4), op) {
        (0, 0) if alone => Some(format!("mul.w {d}, {n}, {m}")),
        (0, 0) => four("mla"),
        (0, 1) => four("mls"),
        (1, 0..=3) if alone => Some(format!("smul{xy} {d}, {n}, {m}")),
        (1, 0..=3) => four(&format!("smla{xy}")),
        (2 | 4 | 7, 0 | 1) => {
            let name = match (bits(code, 20, 4), alone) {
                (2, true) => "smuad",
                (2, false) => "smlad",
                (4, true) => "smusd",
                (4, false) => "smlsd",
                (_, true) if op == 0 => "usad8",
                (_, false) if op == 0 => "usada8",
                _ => return None,
            };
            let cross = if op == 1 { "x" } else { "" };
            if alone {
                Some(format!("{name}{cross} {d}, {n}, {m}"))
            } else {
                four(&format!("{name}{cross}"))
            }
        }
        (12, 12) => long("smlald"),
        (12, 13) => long("smlaldx"),
        (13, 12) => long("smlsld"),
        (13, 13) => long("smlsldx"),
        (3, 0 | 1) if alone => Some(format!("smulw{} {d}, {n}, {m}", &xy[1..])),
        (3, 0 | 1) => four(&format!("smlaw{}", &xy[1..])),
        (5, 0 | 1) if alone => Some(format!("smmul{round} {d}, {n}, {m}")),
        (5, 0 | 1) => four(&format!("smmla{round}")),
        (6, 0 | 1) => four(&format!("smmls{round}")),
        (8, 0) => long("smull"),
        (10, 0) => long("umull"),
        (12, 0) => long("smlal"),
        (12, 8..=11) => long(&format!("smlal{xy}")),
        (14, 0) => long("umlal"),
        (14, 6) => long("umaal"),
        (9, 15) => Some(format!("sdiv {d}, {n}, {m}")),
        (11, 15) => Some(format!("udiv {d}, {n}, {m}")),
        _ => None,
    }
}

/// The shifts by a register, the extends and the bit reversals.
fn register(code: u32) -> Option<String> {
    let [n, d, m] = [16, 8, 0].map(|low| reg(bits(code, low, 4)));
    let op = bits(code, 20, 4) as usize;
    if bits(code, 4, 4) == 0 && op < 8 {
        let s = if op & 1 == 1 { "s" } else { "" };
        return Some(format!("{}{s}.w {d}, {n}, {m}", SHIFT[op >> 1]));
    }
    if op < 8 {
        let kind = match op {
            0 => "sxtah",
            1 => "uxtah",
            2 => "sxtab16",
            3 => "uxtab16",
            4 => "sxtab",
            5 => "uxtab",
            _ => return None,
        };
        let turn = match bits(code, 4, 2) {
            0 => String::new(),
            by => format!(", ror #{}", by * 8),
        };
        return Some(if n == "pc" {
            format!("{}{}.w {d}, {m}{turn}", &kind[..3], &kind[4..])
        } else {
            format!("{kind} {d}, {n}, {m}{turn}")
        });
    }
    let kind = bits(code, 4, 4) as usize;
    let add = ["add8", "add16", "asx", "", "sub8", "sub16", "sax", ""][op & 7];
    if kind < 8 && kind & 3 < 3 && !add.is_empty() {
        let kind = ["s", "q", "sh", "", "u", "uq", "uh"][kind];
        return Some(format!("{kind}{add} {d}, {n}, {m}"));
    }
    match (op, kind) {
        (8, 8..=11) => {
            let name = ["qadd", "qdadd", "qsub", "qdsub"][kind - 8];
            return Some(format!("{name} {d}, {m}, {n}"));
        }
        (12 | 13, 8..=10) => {
            let c = if op == 13 { "c" } else { "" };
            let width = ["b", "h", "w"][kind - 8];
            return Some(format!("crc32{c}{width} {d}, {n}, {m}"));
        }
        (10, 8) => return Some(format!("sel {d}, {n}, {m}")),
        _ => {}
    }
    let name = match (op, bits(code, 4, 4)) {
        (9, 8) => "rev.w",
        (9, 9) => "rev16.w",
        (9, 10) => "rbit",
        (9, 11) => "revsh.w",
        (11, 8) => "clz",
        _ => return None,
    };
    Some(format!("{name} {d}, {m}"))
}

/// The 32-bit instructions, first halfword on top.
pub(super) fn wide(code: u32) -> Option<String> {
    let vector = code >> 24 == 0xF9 && bits(code, 20, 1) == 0;
    if vector || bits(code, 26, 2) == 3 && code >> 29 == 7 {
        return barrier(code, "").or_else(|| neon::decode(neon::from_thumb(code), ""));
    }
    match bits(code, 25, 4) {
        4 if bits(code, 22, 1) == 0 => multiple(code),
        4 => double(code),
        5 => data(code),
        8..=11 if bits(code, 15, 1) == 1 => branch(code),
        8 | 10 if bits(code, 25, 1) == 0 => data(code),
        9 | 11 => plain_constant(code),
        12 => single(code),
        13 if bits(code, 24, 1) == 0 => register(code),
        13 => multiply(code),
        _ => None,
    }
}
