//! How many bytes GNU `as` gives each instruction.

use std::collections::{HashMap, HashSet};

use lasm_asm::data::{align_up, alignment, count, data_directive};
use lasm_asm::{Arg, ItemKind};

use super::super::covered_by;
use super::super::decode::decode;
use super::{LR, core, is_data, literal_label, pool_value, pooled, text};
use crate::a64::lower::data::DIALECT;
use crate::a64::parser::{Gpr, Instruction, Item, Modifier, Offset, Operand, PC, SP, Shift};
use crate::common::cond::Cond;

/// Whether the core has `nop` instructions; older ones use a `mov`.
pub(crate) struct Nops {
    pub(crate) arm: bool,
    pub(crate) thumb2: bool,
}

pub(crate) fn nops(items: &[Item]) -> Nops {
    let names = |start: &str| {
        let is = |a: &Arg| matches!(a, Arg::Word(w) if w.starts_with(start));
        core(items).is_some_and(|args| args.iter().any(is))
    };
    let thumb2 = !thumb1_only(items);
    Nops {
        arm: thumb2 && !names("armv6t2") || names("armv6k") || names("armv6z"),
        thumb2,
    }
}

/// Whether `.arch` or `.cpu` names a core without Thumb-2, whose `ldr r0, =n` differs.
pub(super) fn thumb1_only(items: &[Item]) -> bool {
    let words = core(items);
    let old = |w: &str| {
        ["armv4", "armv5", "armv6"].iter().any(|v| w.starts_with(v)) && !w.starts_with("armv6t2")
            || matches!(w, "m0" | "m0plus" | "m1" | "arm7tdmi" | "arm9tdmi")
    };
    words.is_some_and(|args| args.iter().any(|a| matches!(a, Arg::Word(w) if old(w))))
}

enum Size {
    Fixed(u32),
    /// Two bytes while the target is within the range of the short branch.
    Branch(usize, i64, i64),
    /// Two bytes while the word is aligned and up to 1020 bytes ahead.
    Ahead(usize, i64),
    Align(u64, u64),
}

fn grown(size: &Size, pc: u64, at: &[u64]) -> u32 {
    match *size {
        Size::Fixed(n) => n,
        Size::Branch(target, offset, reach) => {
            let away = at[target] as i64 + offset - (pc as i64 + 4);
            if (-reach..=reach - 2).contains(&away) {
                2
            } else {
                4
            }
        }
        Size::Ahead(target, offset) => {
            let away = at[target] as i64 + offset - ((pc as i64 + 4) & !3);
            if (0..=1020).contains(&away) && away % 4 == 0 {
                2
            } else {
                4
            }
        }
        Size::Align(to, most) => {
            let pad = align_up(pc, to) - pc;
            if pad > most { 0 } else { pad as u32 }
        }
    }
}

/// How many bytes each of the program's own .text items takes; other items get 4.
pub(crate) fn sizes(items: &[Item], user: usize) -> Vec<u32> {
    let user = &items[..user.min(items.len())];
    let lines = text(user);
    let thumb1 = thumb1_only(user);
    let mut global: HashSet<&str> = HashSet::new();
    for item in user {
        if let ItemKind::Directive { name, args } = &item.kind
            && matches!(name.as_str(), ".globl" | ".global" | ".weak")
        {
            global.extend(args.iter().filter_map(|a| match a {
                Arg::Word(w) => Some(w.as_str()),
                _ => None,
            }));
        }
    }
    let labels: HashMap<&str, usize> = (lines.iter().enumerate())
        .filter_map(|(at, l)| match l.kind {
            ItemKind::Label(name) => Some((name.as_str(), at)),
            _ => None,
        })
        .collect();
    let mut sizes: Vec<Size> = Vec::with_capacity(lines.len());
    let mut covered = 0;
    for (at, line) in lines.iter().enumerate() {
        let size = match line.kind {
            ItemKind::Label(_) => Size::Fixed(0),
            ItemKind::Directive { name, args } => {
                let item = &user[line.index];
                match alignment(&DIALECT, item, name, args) {
                    Ok(Some(to)) => Size::Align(to, count(item, args, 2).unwrap_or(u64::MAX)),
                    _ if is_data(name) => {
                        let mut bytes = Vec::new();
                        let zero = &|_: &_| Ok(0);
                        // The layout pass reports a bad directive.
                        let _ = data_directive(&DIALECT, item, name, args, &mut bytes, zero);
                        Size::Fixed(bytes.len() as u32)
                    }
                    _ => Size::Fixed(0),
                }
            }
            // A32 has conditions on the instructions themselves, so `it` is only a check.
            ItemKind::Instr(i) if !line.thumb && i.mnemonic.starts_with("it") => Size::Fixed(0),
            ItemKind::Instr(_) if !line.thumb => Size::Fixed(4),
            ItemKind::Instr(i) => {
                let covers = covered_by(&i.mnemonic);
                if covers > 0 {
                    covered = covers;
                    sizes.push(Size::Fixed(2));
                    continue;
                }
                let in_it = covered > 0;
                covered = covered.saturating_sub(1);
                let to = |name: &String| {
                    let known = labels.get(name.as_str()).copied();
                    known.filter(|_| !global.contains(name.as_str()))
                };
                match &i.operands[..] {
                    [Operand::Reg(g), Operand::Literal(value)] => {
                        let wanted = pool_value(value, 4);
                        let pool = lines[at..].iter().position(|l| {
                            matches!(l.kind, ItemKind::Label(n)
                                if literal_label(n) == Some(wanted.as_str()))
                        });
                        match pool {
                            Some(k)
                                if g.n < 8
                                    && !i.mnemonic.ends_with(".w")
                                    && pooled(value, true, thumb1) =>
                            {
                                Size::Ahead(at + k, 0)
                            }
                            None if thumb1 => Size::Fixed(2),
                            _ => Size::Fixed(4),
                        }
                    }
                    _ => thumb_size(i, in_it, &to),
                }
            }
        };
        sizes.push(size);
    }
    let mut taken: Vec<u32> = (sizes.iter())
        .map(|s| match s {
            Size::Fixed(n) => *n,
            Size::Align(..) => 0,
            _ => 2,
        })
        .collect();
    // Short branches only ever grow, so this ends.
    loop {
        let mut start = Vec::with_capacity(lines.len());
        let mut pc = 0u64;
        for (size, bytes) in sizes.iter().zip(&mut taken) {
            if let Size::Align(..) = size {
                *bytes = grown(size, pc, &[]);
            }
            start.push(pc);
            pc += u64::from(*bytes);
        }
        let mut changed = false;
        for (k, size) in sizes.iter().enumerate() {
            if let Size::Branch(..) | Size::Ahead(..) = size
                && taken[k] == 2
                && grown(size, start[k], &start) == 4
            {
                taken[k] = 4;
                changed = true;
            }
        }
        if !changed {
            break;
        }
    }
    let mut out = vec![4; items.len()];
    for (line, bytes) in lines.iter().zip(taken) {
        out[line.index] = bytes;
    }
    out
}

/// The size of a Thumb instruction, by the rules GAS picks the 16-bit encoding with.
fn thumb_size(i: &Instruction, in_it: bool, to: &dyn Fn(&String) -> Option<usize>) -> Size {
    use Operand::{Imm, Mem, Reg, Regs, Sym, Writeback};
    let plain = i.mnemonic.trim_end_matches(".w").trim_end_matches(".n");
    let hint = matches!(plain, "nop" | "yield" | "wfe" | "wfi" | "sev" | "sevl");
    if i.mnemonic.ends_with(".n") {
        return Size::Fixed(2);
    }
    if i.mnemonic.ends_with(".w") && !i.mnemonic.starts_with('v') {
        return Size::Fixed(4);
    }
    if hint {
        return Size::Fixed(2);
    }
    let Some(d) = decode(&i.mnemonic) else {
        return Size::Fixed(4);
    };
    // Outside an `it` block the short forms set the flags; inside one they don't.
    let flags = d.s != in_it;
    let low = |g: &Gpr| g.n < 8;
    let word = |n: i64, most: i64| (0..=most).contains(&n) && n % 4 == 0;
    let ops = i.operands.as_slice();
    let wide_name = i.mnemonic.starts_with("addw") || i.mnemonic.starts_with("subw");
    let short = match (d.base, ops) {
        ("b", [Sym(name, offset)]) => {
            let reach = if d.cond == Cond::Al || in_it {
                2048
            } else {
                256
            };
            return to(name).map_or(Size::Fixed(4), |t| Size::Branch(t, *offset, reach));
        }
        ("bx" | "blx", [Reg(_)]) | ("cbz" | "cbnz" | "bkpt" | "svc" | "swi" | "udf", _) => true,
        ("ldr", [Reg(g), Sym(name, offset)]) | ("adr", [Reg(g), Sym(name, offset)]) if low(g) => {
            return to(name).map_or(Size::Fixed(4), |t| Size::Ahead(t, *offset));
        }
        ("mov", [Reg(g), Reg(m)]) => !d.s || low(g) && low(m) && !in_it,
        ("mov", [Reg(g), Imm(n)]) => low(g) && (0..256).contains(n) && flags,
        ("mov", [Reg(g), Reg(m), Operand::Modifier(Modifier::Shift(kind, _))]) => {
            low(g) && low(m) && flags && *kind != Shift::Ror
        }
        ("mvn" | "neg", [Reg(g), Reg(m)]) => low(g) && low(m) && flags,
        ("rsb", [Reg(g), Imm(0)]) => low(g) && flags,
        ("rsb", [Reg(g), Reg(m), Imm(0)]) => low(g) && low(m) && flags,
        ("and" | "eor" | "orr" | "adc", [Reg(g), Reg(m)] | [Reg(g), Reg(m), Reg(_)])
            if ops.len() == 2 || g == m =>
        {
            low(g) && flags && ops[1..].iter().all(|o| matches!(o, Reg(m) if low(m)))
        }
        ("and" | "eor" | "orr" | "adc", [Reg(g), Reg(n), Reg(m)]) => {
            g == m && low(g) && low(n) && flags
        }
        ("bic" | "sbc", [Reg(g), Reg(m)]) => low(g) && low(m) && flags,
        ("bic" | "sbc", [Reg(g), Reg(n), Reg(m)]) => g == n && low(g) && low(m) && flags,
        ("add" | "sub", _) if wide_name => false,
        ("add" | "sub", [Reg(g), Imm(n)]) if g.n == SP => word(*n, 508) && !d.s,
        ("add" | "sub", [Reg(g), Reg(n), Imm(k)]) if g.n == SP && n.n == SP => {
            word(*k, 508) && !d.s
        }
        ("add", [Reg(g), Reg(n), Imm(k)]) if n.n == SP || n.n == PC => {
            low(g) && word(*k, 1020) && !d.s
        }
        ("add" | "sub", [Reg(g), Imm(k)]) => low(g) && (0..256).contains(k) && flags,
        ("add" | "sub", [Reg(g), Reg(n), Imm(k)]) => {
            low(g) && low(n) && flags && (0..if g == n { 256 } else { 8 }).contains(k)
        }
        ("add", [Reg(g), Reg(m)]) => !d.s || low(g) && low(m) && flags,
        ("add", [Reg(g), Reg(n), Reg(m)]) => {
            low(g) && low(n) && low(m) && flags || !d.s && (g == n || g == m)
        }
        ("sub", [Reg(g), Reg(m)]) => low(g) && low(m) && flags,
        ("sub", [Reg(g), Reg(n), Reg(m)]) => low(g) && low(n) && low(m) && flags,
        ("cmp", [Reg(n), Imm(k)]) => low(n) && (0..256).contains(k),
        ("cmp", [Reg(_), Reg(_)]) => true,
        ("cmn" | "tst", [Reg(n), Reg(m)]) => low(n) && low(m),
        ("lsl" | "lsr" | "asr", [Reg(g), Imm(_)]) => low(g) && flags,
        ("lsl" | "lsr" | "asr", [Reg(g), Reg(m), Imm(_)]) => low(g) && low(m) && flags,
        ("lsl" | "lsr" | "asr" | "ror", [Reg(g), Reg(s)]) => low(g) && low(s) && flags,
        ("lsl" | "lsr" | "asr" | "ror", [Reg(g), Reg(n), Reg(s)]) => {
            g == n && low(g) && low(s) && flags
        }
        ("mul", [Reg(g), Reg(m)]) => low(g) && low(m) && flags,
        ("mul", [Reg(g), Reg(n), Reg(m)]) => {
            (g == n || g == m) && low(g) && low(n) && low(m) && flags
        }
        (
            "uxtb" | "uxth" | "sxtb" | "sxth" | "rev" | "rev16" | "revsh",
            [Reg(g)] | [Reg(g), Reg(_)],
        ) => low(g) && ops[1..].iter().all(|o| matches!(o, Reg(m) if low(m))),
        (_, [Reg(t), Mem { base, offset, pre }]) => {
            let load = d.base.starts_with("ldr");
            match offset {
                _ if *pre || !low(t) => false,
                Offset::Imm(n) if base.n == SP => matches!(d.base, "ldr" | "str") && word(*n, 1020),
                Offset::Imm(n) if base.n == PC => d.base == "ldr" && word(*n, 1020),
                Offset::Imm(n) if low(base) => match d.base {
                    "ldr" | "str" => word(*n, 124),
                    "ldrh" | "strh" => (0..=62).contains(n) && n % 2 == 0,
                    "ldrb" | "strb" => (0..=31).contains(n),
                    _ => false,
                },
                Offset::Reg(m, None) => {
                    let single = load && d.base != "ldrd" && !d.base.starts_with("ldrex")
                        || matches!(d.base, "str" | "strb" | "strh");
                    single && low(base) && low(m)
                }
                _ => false,
            }
        }
        ("push", [Regs(regs)]) => regs.iter().all(|g| low(g) || g.n == LR),
        ("pop", [Regs(regs)]) => regs.iter().all(|g| low(g) || g.n == PC),
        ("ldm" | "ldmia" | "ldmfd", [Writeback(b), Regs(regs)]) => {
            regs.iter().all(low) && (b.n == SP || low(b) && !regs.contains(b))
        }
        ("ldm" | "ldmia" | "ldmfd", [Reg(b), Regs(regs)]) => {
            low(b) && regs.iter().all(low) && (regs.contains(b) || regs.len() == 1)
        }
        ("stm" | "stmia" | "stmea", [Writeback(b), Regs(regs)]) => {
            (b.n == SP || low(b)) && regs.iter().all(low)
        }
        ("stm" | "stmia" | "stmea", [Reg(b), Regs(regs)]) => {
            low(b) && regs.len() == 1 && regs.iter().all(low)
        }
        _ => false,
    };
    Size::Fixed(if short { 2 } else { 4 })
}
