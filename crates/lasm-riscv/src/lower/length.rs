//! How many bytes the assembler makes of each instruction, before a linker shortens any.

use lasm_asm::Arg;
use lasm_asm::place::{Length, Reach, Target};
use lasm_ir::Addr;

use super::data::DIALECT;
use crate::parser::{Instruction, Item, ItemKind, Operand};

/// The extensions that change how long instructions are.
#[derive(Clone, Copy, Default)]
struct Extensions {
    c: bool,
    zcb: bool,
    zbb: bool,
}

impl Extensions {
    fn named(arch: &str) -> Self {
        let mut found = Self::default();
        let arch = arch.to_ascii_lowercase();
        let mut parts = arch.split('_');
        for letter in parts.next().and_then(|p| p.get(4..)).unwrap_or("").chars() {
            found.set(&letter.to_string(), true);
        }
        for part in parts {
            let version = part
                .trim_end_matches(|c: char| c.is_ascii_digit())
                .strip_suffix('p')
                .map(|p| p.trim_end_matches(|c: char| c.is_ascii_digit()));
            found.set(version.unwrap_or(part), true);
        }
        found
    }

    fn set(&mut self, name: &str, on: bool) {
        match name {
            "c" | "zca" => self.c = on,
            "zcb" => (self.c, self.zcb) = (self.c || on, on),
            "zbb" | "b" => self.zbb = on,
            _ => {}
        }
    }

    fn option(&mut self, args: &[Arg], stack: &mut Vec<Self>) {
        let words = args.iter().filter_map(|arg| match arg {
            Arg::Word(word) => Some(word.as_str()),
            _ => None,
        });
        for word in words {
            match word {
                "rvc" => self.c = true,
                "norvc" => (self.c, self.zcb) = (false, false),
                "push" => stack.push(*self),
                "pop" => *self = stack.pop().unwrap_or(*self),
                w if w.starts_with("rv32") => *self = Self::named(w),
                w => match w.strip_prefix('-') {
                    Some(name) => self.set(name, false),
                    None => self.set(w, true),
                },
            }
        }
    }
}

const JUMP: [Reach; 2] = [reach(2, 1 << 11), reach(4, 1 << 40)];
const BRANCH: [Reach; 2] = [reach(4, 1 << 12), reach(8, 1 << 40)];
const SHORT_BRANCH: [Reach; 3] = [reach(2, 1 << 8), reach(4, 1 << 12), reach(6, 1 << 40)];

const fn reach(bytes: u32, back: i64) -> Reach {
    Reach {
        bytes,
        back,
        ahead: back - 2,
    }
}

fn small(r: u8) -> bool {
    (8..16).contains(&r)
}

fn six(v: i64) -> bool {
    (-32..32).contains(&v)
}

fn upper(rd: u8, v: i64) -> bool {
    !matches!(rd, 0 | 2) && matches!(v, 1..=31 | 0xFFFE0..=0xFFFFF)
}

/// Whether there is a 2-byte form of `rd = rs + v`.
fn add_fits(rd: u8, rs: u8, v: i64) -> bool {
    match (rd, rs) {
        (0, 0) => v == 0,
        (0, _) => false,
        (_, 0) => six(v),
        (2, 2) if v != 0 && v % 16 == 0 && (-512..512).contains(&v) => true,
        (_, _) if v == 0 => true,
        (_, _) if rd == rs => six(v),
        (_, 2) => small(rd) && v % 4 == 0 && (4..1024).contains(&v),
        _ => false,
    }
}

fn memory(ops: &[Operand]) -> Option<(u8, i64)> {
    match ops.get(1) {
        Some(Operand::Mem { offset, base }) => match **offset {
            Operand::Imm(v) => Some((*base, v)),
            _ => None,
        },
        _ => None,
    }
}

fn compresses(m: &str, ops: &[Operand], has: Extensions) -> bool {
    use Operand::{FReg, Imm, Reg};
    match (m, ops) {
        ("nop" | "ebreak" | "ret", []) => true,
        ("jr" | "jalr", [Reg(rs)]) => *rs != 0,
        ("jalr", [Reg(0 | 1), Reg(rs)]) => *rs != 0,
        ("jalr", [Reg(0 | 1), Reg(rs), Imm(0)]) => *rs != 0,
        ("jr", [Operand::Mem { offset, base }])
        | ("jalr", [Operand::Mem { offset, base }])
        | ("jalr", [Reg(0 | 1), Operand::Mem { offset, base }]) => **offset == Imm(0) && *base != 0,
        ("mv", [Reg(rd), Reg(rs)]) => add_fits(*rd, *rs, 0),
        ("addi", [Reg(rd), Reg(rs), Imm(v)]) => add_fits(*rd, *rs, *v),
        ("add", [Reg(rd), Reg(rs), Imm(v)]) => add_fits(*rd, *rs, *v),
        ("lui", [Reg(rd), Imm(v)]) => upper(*rd, *v),
        ("add", [Reg(rd), Reg(a), Reg(b)]) => {
            *rd != 0 && ((*b != 0 && (*a == 0 || rd == a)) || (*a != 0 && (*b == 0 || rd == b)))
        }
        ("sub", [Reg(rd), Reg(a), Reg(b)]) => rd == a && small(*rd) && small(*b),
        ("xor" | "or" | "and", [Reg(rd), Reg(a), Reg(b)]) => {
            (rd == a || rd == b) && small(*a) && small(*b)
        }
        ("mul", [Reg(rd), Reg(a), Reg(b)]) => {
            has.zcb && (rd == a || rd == b) && small(*a) && small(*b)
        }
        ("andi" | "and", [Reg(rd), Reg(a), Imm(v)]) => {
            rd == a && small(*rd) && (six(*v) || has.zcb && *v == 255)
        }
        ("xori" | "xor", [Reg(rd), Reg(a), Imm(-1)]) => has.zcb && rd == a && small(*rd),
        ("not" | "zext.b", [Reg(rd), Reg(a)]) => has.zcb && rd == a && small(*rd),
        ("sext.b" | "sext.h" | "zext.h", [Reg(rd), Reg(a)]) => {
            has.zcb && has.zbb && rd == a && small(*rd)
        }
        ("slli" | "sll", [Reg(rd), Reg(a), Imm(1..=31)]) => rd == a && *rd != 0,
        ("srli" | "srai" | "srl" | "sra", [Reg(rd), Reg(a), Imm(1..=31)]) => rd == a && small(*rd),
        ("lw" | "sw" | "flw" | "fsw" | "fld" | "fsd", [Reg(r) | FReg(r), _]) => {
            let size = if m.ends_with('d') { 8 } else { 4 };
            memory(ops).is_some_and(|(base, at)| {
                let whole = at >= 0 && at % size == 0;
                let near = small(*r) && small(base) && at < 32 * size;
                whole && (near || base == 2 && at < 64 * size && (m != "lw" || *r != 0))
            })
        }
        ("lbu" | "sb" | "lhu" | "lh" | "sh", [Reg(r), _]) if has.zcb => {
            memory(ops).is_some_and(|(base, at)| {
                let half = m.contains('h');
                small(*r) && small(base) && (0..4).contains(&at) && !(half && at % 2 != 0)
            })
        }
        _ => false,
    }
}

fn target(op: Option<&Operand>) -> Target<'_> {
    match op {
        Some(Operand::Sym(name, offset)) => Some((name, *offset)),
        _ => None,
    }
}

fn length(i: &Instruction, has: Extensions) -> Length<'_> {
    use Operand::{Imm, Reg, Sym};
    let (m, ops) = (i.mnemonic.as_str(), i.operands.as_slice());
    let fixed = |bytes| Length { bytes, jump: None };
    let one = |fits: bool| if has.c && fits { 2 } else { 4 };
    if i.compressed || m.starts_with("c.") || m.starts_with("cm.") {
        return fixed(2);
    }
    let zero = |op: &Operand| matches!(op, Reg(0));
    let near = |op: &Operand| matches!(op, Reg(r) if small(*r));
    let jump: Option<&[Reach]> = match (m, ops) {
        ("j", [_]) | ("jal", [_] | [Reg(0 | 1), _]) if has.c => Some(&JUMP),
        ("beqz" | "bnez", [r, _]) if has.c && near(r) => Some(&SHORT_BRANCH),
        ("beq" | "bne", [a, b, _]) if has.c && (zero(a) && near(b) || near(a) && zero(b)) => {
            Some(&SHORT_BRANCH)
        }
        (_, [.., Sym(..)]) if m.starts_with('b') => Some(&BRANCH),
        _ => None,
    };
    if let Some(forms) = jump {
        return Length {
            bytes: 4,
            jump: Some((target(ops.last()), forms)),
        };
    }
    let shifts = |ops: &[Operand]| match ops {
        [Reg(rd), Reg(rs)] => one(rd == rs && *rd != 0) + one(small(*rd)),
        _ => 8,
    };
    fixed(match (m, ops) {
        ("la" | "lla" | "lga" | "la.tls.ie" | "la.tls.gd" | "call" | "tail" | "jump", _) => 8,
        ("li", [Reg(rd), Imm(v)]) => {
            let v = *v as i32 as i64;
            let low = (v << 52) >> 52;
            let high = (v - low) >> 12 & 0xFFFFF;
            match (high, low) {
                (0, _) => one(add_fits(*rd, 0, low)),
                (_, 0) => one(upper(*rd, high)),
                // `li` and `slli`, as clang prefers.
                _ if six(v >> v.trailing_zeros()) => one(*rd != 0) + one(*rd != 0),
                _ => one(upper(*rd, high)) + one(add_fits(*rd, *rd, low)),
            }
        }
        ("sext.b" | "sext.h" | "zext.h", _) if !has.zbb => shifts(ops),
        ("vmsge.vx" | "vmsgeu.vx", _) => match ops {
            [vd, _, _, Operand::Masked, _] if *vd != Operand::VReg(0) => 16,
            _ => 8,
        },
        (
            "lb" | "lh" | "lw" | "lbu" | "lhu" | "sb" | "sh" | "sw" | "flw" | "fsw" | "fld" | "fsd",
            [_, Sym(..), ..],
        ) => 8,
        _ => one(compresses(m, ops, has)),
    })
}

/// The address of every item, and the end of the code last.
pub(crate) fn place(items: &[Item]) -> Vec<Addr> {
    let mut has = Extensions::default();
    let mut stack = Vec::new();
    let extensions: Vec<Extensions> = (items.iter())
        .map(|item| {
            if let ItemKind::Directive { name, args } = &item.kind {
                match (name.as_str(), args.as_slice()) {
                    (".option", args) => has.option(args, &mut stack),
                    (".attribute", [Arg::Expr(tag), Arg::Str(arch)])
                        if tag.sym.is_some() || tag.offset == 5 =>
                    {
                        has = Extensions::named(&String::from_utf8_lossy(arch));
                    }
                    _ => {}
                }
            }
            has
        })
        .collect();
    lasm_asm::place::place(&DIALECT, items, |at, i| length(i, extensions[at]))
}
