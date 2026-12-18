use crate::parser::{Expr, Mem, Operand, RegRef, Segment};

const LOW: [[&str; 4]; 8] = [
    ["rax", "eax", "ax", "al"],
    ["rcx", "ecx", "cx", "cl"],
    ["rdx", "edx", "dx", "dl"],
    ["rbx", "ebx", "bx", "bl"],
    ["rsp", "esp", "sp", "spl"],
    ["rbp", "ebp", "bp", "bpl"],
    ["rsi", "esi", "si", "sil"],
    ["rdi", "edi", "di", "dil"],
];

fn reg(r: &RegRef) -> String {
    if r.slot >= crate::tiles::TMM {
        return format!("tmm{}", r.slot - crate::tiles::TMM);
    }
    if r.slot >= crate::x87::MM {
        return format!("mm{}", r.slot - crate::x87::MM);
    }
    if r.slot >= crate::x87::ST {
        return format!("st({})", r.slot - crate::x87::ST);
    }
    if r.slot >= 32 {
        let kind = if r.size == 32 { "ymm" } else { "xmm" };
        return format!("{kind}{}", (r.slot - 32) / 4);
    }
    let n = (r.slot / 2) as usize;
    if r.high8 {
        return ["ah", "ch", "dh", "bh"][n].to_string();
    }
    let column = match r.size {
        8 => 0,
        4 => 1,
        2 => 2,
        _ => 3,
    };
    match LOW.get(n) {
        Some(names) if r.slot < 16 => names[column].to_string(),
        _ => format!("r{n}{}", ["", "d", "w", "b"][column]),
    }
}

fn expr(e: &Expr) -> String {
    let mut out = e.sym.clone().unwrap_or_default();
    if let Some(minus) = &e.minus {
        out = format!("{out} - {minus}");
    }
    match (out.is_empty(), e.offset) {
        (true, n) => n.to_string(),
        (false, 0) => out,
        (false, n) if n < 0 => format!("{out} - {}", n.unsigned_abs()),
        (false, n) => format!("{out} + {n}"),
    }
}

fn mem(m: &Mem) -> String {
    let mut parts = Vec::new();
    if let Some(base) = m.base.filter(|_| !m.rip) {
        parts.push(reg(&base));
    }
    if let Some(index) = m.index {
        parts.push(if m.scale > 1 {
            format!("{}*{}", reg(&index), m.scale)
        } else {
            reg(&index)
        });
    }
    let mut out = parts.join(" + ");
    let disp = &m.disp;
    if disp.sym.is_some() || out.is_empty() {
        let d = expr(disp);
        out = if out.is_empty() {
            d
        } else {
            format!("{d} + {out}")
        };
    } else if disp.offset < 0 {
        out = format!("{out} - {}", disp.offset.unsigned_abs());
    } else if disp.offset > 0 {
        out = format!("{out} + {}", disp.offset);
    }
    let prefix = match m.segment {
        Some(Segment::Fs) => "fs:",
        Some(Segment::Gs) => "gs:",
        None => "",
    };
    format!("{prefix}[{out}]")
}

fn operand(o: &Operand) -> String {
    match o {
        Operand::Reg(r) => reg(r),
        Operand::Imm(e) | Operand::Target(e) => expr(e),
        Operand::Mem(m) => mem(m),
        Operand::Indirect(inner) => operand(inner),
    }
}

fn condition(code: &str) -> Option<&'static str> {
    Some(match code {
        "e" | "z" => "equal",
        "ne" | "nz" => "not equal",
        "l" | "nge" => "less",
        "le" | "ng" => "less or equal",
        "g" | "nle" => "greater",
        "ge" | "nl" => "greater or equal",
        "b" | "c" | "nae" => "below",
        "be" | "na" => "below or equal",
        "a" | "nbe" => "above",
        "ae" | "nb" | "nc" => "above or equal",
        "s" => "negative",
        "ns" => "not negative",
        "o" => "overflow",
        "no" => "no overflow",
        "p" | "pe" => "parity",
        "np" | "po" => "no parity",
        _ => return None,
    })
}

pub(crate) fn describe(mnemonic: &str, operands: &[Operand]) -> Option<String> {
    let names: Vec<String> = operands.iter().map(operand).collect();
    let arithmetic = |sign: &str| format!("{} {sign}= {}", names[0], names[1]);
    let flags = |text: String, set: &str| format!("{text}; sets {set}");
    let note = match (mnemonic, names.len()) {
        ("mov" | "movabs" | "movzx" | "movsx" | "movsxd", 2) => {
            format!("{} = {}", names[0], names[1])
        }
        ("lea", 2) => format!("{} = &{}", names[0], names[1]),
        ("xor" | "sub", 2) if names[0] == names[1] => format!("{} = 0", names[0]),
        ("add", 2) => flags(arithmetic("+"), "CF ZF SF OF"),
        ("sub", 2) => flags(arithmetic("-"), "CF ZF SF OF"),
        ("xor", 2) => flags(arithmetic("^"), "ZF SF"),
        ("and", 2) => flags(arithmetic("&"), "ZF SF"),
        ("or", 2) => flags(arithmetic("|"), "ZF SF"),
        ("shl" | "sal", 2) => arithmetic("<<"),
        ("shr", 2) => arithmetic(">>"),
        ("sar", 2) => format!("{} (signed)", arithmetic(">>")),
        ("shl" | "sal" | "shr" | "sar", 1) => {
            let sign = if matches!(mnemonic, "shl" | "sal") {
                "<<"
            } else {
                ">>"
            };
            format!("{} {sign}= 1", names[0])
        }
        ("cmp", 2) => format!("compare {} with {}", names[0], names[1]),
        ("test", 2) => format!("test {} & {}", names[0], names[1]),
        ("inc", 1) => format!("{} += 1", names[0]),
        ("dec", 1) => format!("{} -= 1", names[0]),
        ("neg", 1) => format!("{0} = -{0}", names[0]),
        ("not", 1) => format!("{0} = ~{0}", names[0]),
        ("push", 1) => format!("push {}", names[0]),
        ("pop", 1) => format!("pop {}", names[0]),
        ("call", 1) => format!("call {}", names[0]),
        ("jmp", 1) => format!("goto {}", names[0]),
        ("ret", 0) => "return".to_string(),
        ("addsd" | "subsd" | "mulsd" | "divsd" | "addss" | "subss" | "mulss" | "divss", 2) => {
            let sign = match &mnemonic[..3] {
                "add" => "+",
                "sub" => "-",
                "mul" => "*",
                _ => "/",
            };
            let width = if mnemonic.ends_with('d') {
                "f64"
            } else {
                "f32"
            };
            format!("{} ({width})", arithmetic(sign))
        }
        (
            "movsd" | "movss" | "movaps" | "movapd" | "movups" | "movupd" | "movdqa" | "movdqu"
            | "movq" | "movd",
            2,
        ) => format!("{} = {}", names[0], names[1]),
        (m, 1) if m.starts_with('j') => {
            format!("if {} goto {}", condition(&m[1..])?, names[0])
        }
        (m, 1) if m.starts_with("set") => format!("{} = {}", names[0], condition(&m[3..])?),
        (m, 2) if m.starts_with("cmov") => {
            format!(
                "if {} then {} = {}",
                condition(&m[4..])?,
                names[0],
                names[1]
            )
        }
        _ => return None,
    };
    Some(note)
}
