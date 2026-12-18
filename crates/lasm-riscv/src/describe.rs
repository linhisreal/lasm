use crate::parser::{ABI, FABI, Operand};

fn operand(o: &Operand) -> String {
    let symbol = |name: &str, offset: i64| match offset {
        0 => name.to_string(),
        n if n < 0 => format!("{name} - {}", n.unsigned_abs()),
        n => format!("{name} + {n}"),
    };
    match o {
        Operand::Reg(r) => ABI[*r as usize].to_string(),
        Operand::FReg(r) => FABI[*r as usize].to_string(),
        Operand::VReg(n) => format!("v{n}"),
        Operand::Masked => "v0.t".to_string(),
        Operand::Imm(n) => n.to_string(),
        Operand::Sym(name, offset) => symbol(name, *offset),
        Operand::Hi(name, offset) => format!("%hi({})", symbol(name, *offset)),
        Operand::Lo(name, offset) => format!("%lo({})", symbol(name, *offset)),
        Operand::PcrelHi(name, offset) => format!("%pcrel_hi({})", symbol(name, *offset)),
        Operand::PcrelLo(label) => format!("%pcrel_lo({label})"),
        Operand::Mem { offset, base } => {
            let base = ABI[*base as usize];
            match offset.as_ref() {
                Operand::Imm(0) => format!("[{base}]"),
                Operand::Imm(n) if *n < 0 => format!("[{base} - {}]", n.unsigned_abs()),
                other => format!("[{base} + {}]", operand(other)),
            }
        }
        Operand::Str(_) | Operand::Distance(..) => String::new(),
        Operand::Saved(0) => "{ra}".to_string(),
        Operand::Saved(1) => "{ra, s0}".to_string(),
        Operand::Saved(n) => format!("{{ra, s0-s{}}}", n - 1),
        Operand::Float(v) => v.to_string(),
    }
}

fn binary(mnemonic: &str) -> Option<&'static str> {
    Some(match mnemonic.strip_suffix('i').unwrap_or(mnemonic) {
        "add" => "+",
        "sub" => "-",
        "and" => "&",
        "or" => "|",
        "xor" => "^",
        "sll" => "<<",
        "srl" => ">>",
        "sra" => ">> (signed)",
        "mul" => "*",
        "div" | "divu" => "/",
        "rem" | "remu" => "%",
        _ => return None,
    })
}

fn branch(mnemonic: &str) -> Option<&'static str> {
    Some(match mnemonic {
        "beq" => "==",
        "bne" => "!=",
        "blt" => "<",
        "bge" => ">=",
        "bltu" => "< (unsigned)",
        "bgeu" => ">= (unsigned)",
        _ => return None,
    })
}

pub(crate) fn describe(mnemonic: &str, operands: &[Operand]) -> Option<String> {
    let n: Vec<String> = operands.iter().map(operand).collect();
    let note = match (mnemonic, n.len()) {
        ("li" | "mv", 2) => format!("{} = {}", n[0], n[1]),
        ("la", 2) => format!("{} = &{}", n[0], n[1]),
        ("lui", 2) => format!("{} = {} << 12", n[0], n[1]),
        ("lw" | "lh" | "lb" | "lhu" | "lbu", 2) => format!("{} = {}", n[0], n[1]),
        ("sw" | "sh" | "sb", 2) => format!("{} = {}", n[1], n[0]),
        ("j", 1) => format!("goto {}", n[0]),
        ("call" | "jal", 1) => format!("call {}", n[0]),
        ("ret", 0) => "return".to_string(),
        ("ecall", 0) => "syscall a7".to_string(),
        (m, 3) if branch(m).is_some() => {
            let (op, unsigned) = match branch(m)?.split_once(' ') {
                Some((op, rest)) => (op, format!(" {rest}")),
                None => (branch(m)?, String::new()),
            };
            format!("if {} {op} {}{unsigned} goto {}", n[0], n[1], n[2])
        }
        (m, 3) => {
            let op = binary(m)?;
            match op.split_once(' ') {
                Some((op, rest)) => format!("{} = {} {op} {} {rest}", n[0], n[1], n[2]),
                None => format!("{} = {} {op} {}", n[0], n[1], n[2]),
            }
        }
        _ => return None,
    };
    Some(note)
}
