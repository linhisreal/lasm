//! The instruction a word of machine code stands for, as source text, for `.inst`.
//!
//! The decoders only have to guess well: an answer counts when it encodes to the same word.

mod a32;
mod a64;
mod neon;
mod scalable;
mod simd;
mod thumb;

use lasm_asm::Arg;
use lasm_ir::Diagnostic;

use crate::a32::{covered_by, sets_thumb};
use crate::a64::lower::labels::dots;
use crate::a64::parser::{Instruction, Item, ItemKind, parse_as};
use crate::common::Isa;
use crate::encode::{At, encode};

/// The `count` bits of `code` from bit `low` up.
fn bits(code: u32, low: u32, count: u32) -> u32 {
    code >> low & (u32::MAX >> (32 - count))
}

/// The low `count` bits of `value` as a signed number.
fn sign(value: u32, count: u32) -> i64 {
    i64::from((value << (32 - count)) as i32 >> (32 - count))
}

/// The number an eight-bit float constant stands for.
fn float(byte: u32) -> String {
    let whole = f64::from(16 + (byte & 15)) / 16.0;
    let exponent = (byte >> 4 & 7 ^ 4) as i32 - 3;
    let sign = if byte >> 7 == 1 { -1.0 } else { 1.0 };
    format!("{:?}", sign * whole * 2f64.powi(exponent))
}

const COND: [&str; 15] = [
    "eq", "ne", "hs", "lo", "mi", "pl", "vs", "vc", "hi", "ls", "ge", "lt", "gt", "le", "",
];

const SHIFT: [&str; 4] = ["lsl", "lsr", "asr", "ror"];

/// `text` with the condition an `it` gives it.
fn conditional(text: &str, c: &str, wide: bool) -> Option<String> {
    let end = text.find(['.', ' ']).unwrap_or(text.len());
    let (name, rest) = text.split_at(end);
    if HINTS.contains(&name) {
        return Some(text.into());
    }
    // The short forms leave the flags alone in an `it` block.
    let name = match name.strip_suffix('s') {
        Some(plain) if !wide => plain,
        _ => name,
    };
    (!NEVER.contains(&name)).then(|| format!("{name}{c}{rest}"))
}

/// The ones that do nothing here or run whatever the condition is.
const HINTS: [&str; 14] = [
    "bkpt", "nop", "yield", "wfe", "wfi", "sev", "sevl", "csdb", "dbg", "dmb", "dsb", "isb", "pld",
    "pli",
];

/// The ones that can't be in an `it` block.
const NEVER: [&str; 4] = ["cbz", "cbnz", "clrex", "udf"];

/// The conditions an `it` gives the instructions after it.
fn conditions(code: u32) -> Option<Vec<&'static str>> {
    let (first, mask) = (bits(code, 4, 4), bits(code, 0, 4));
    if code >> 8 != 0xBF || mask == 0 || first > 13 {
        return None;
    }
    let count = 3 - mask.trailing_zeros();
    let rest = (0..count).map(|k| first & !1 | mask >> (3 - k) & 1);
    let all = std::iter::once(first).chain(rest);
    Some(all.map(|c| COND[c as usize]).collect())
}

/// The instruction `code` stands for, checked by encoding it again. In an `it` block `c` is its
/// condition.
fn instruction(code: u32, isa: Isa, thumb: bool, wide: bool, c: &str) -> Option<Item> {
    let text = match (isa, thumb) {
        (Isa::A64, _) => a64::decode(code).or_else(|| scalable::decode(code)),
        (_, false) => a32::decode(code),
        (_, true) if wide => thumb::wide(code),
        (_, true) => thumb::narrow(code),
    }?;
    let text = match c {
        "" => text,
        _ => conditional(&text, c, wide)?,
    };
    let pc = 0x8000;
    let item = parse_as(&format!("{text}\n"), isa)
        .ok()?
        .into_iter()
        .next()?;
    // The program's own `.` get their labels later.
    let labeled = dots(vec![item.clone()]);
    let instr = labeled.iter().find_map(|i| match &i.kind {
        ItemKind::Instr(i) => Some(i),
        _ => None,
    })?;
    let bytes = if thumb && !wide { 2 } else { 4 };
    let at = At {
        pc,
        bytes,
        thumb,
        symbol: &|_| Some(pc),
        pool: None,
        old_nop: false,
        switches: false,
        in_it: !c.is_empty(),
    };
    let want = if bytes == 2 {
        (code as u16).to_le_bytes().to_vec()
    } else if thumb {
        code.rotate_left(16).to_le_bytes().to_vec()
    } else {
        code.to_le_bytes().to_vec()
    };
    (encode(instr, isa, &at)? == want).then_some(item)
}

/// The conditions a written `it` gives.
fn written(it: &Instruction) -> Option<Vec<&'static str>> {
    let at = At {
        pc: 0,
        bytes: 2,
        thumb: true,
        symbol: &|_| None,
        pool: None,
        old_nop: false,
        switches: false,
        in_it: false,
    };
    let code: [u8; 2] = encode(it, Isa::A32, &at)?.try_into().ok()?;
    conditions(u16::from_le_bytes(code).into())
}

/// Puts the instructions in place of `.inst`, `.inst.n` and `.inst.w` directives.
pub(crate) fn expand(items: Vec<Item>, isa: Isa) -> Result<Vec<Item>, Diagnostic> {
    let mut out = Vec::with_capacity(items.len());
    let mut thumb = false;
    // The conditions of what an `it` still covers.
    let mut covered = Vec::new().into_iter();
    for item in items {
        if let Some(on) = sets_thumb(&item.kind) {
            thumb = on && isa == Isa::A32;
        }
        let ItemKind::Directive { name, args } = &item.kind else {
            if let ItemKind::Instr(i) = &item.kind {
                covered.next();
                if thumb && covered_by(&i.mnemonic) > 0 {
                    covered = written(i).unwrap_or_default().into_iter();
                }
            }
            out.push(item);
            continue;
        };
        if !matches!(name.as_str(), ".inst" | ".inst.n" | ".inst.w") {
            out.push(item);
            continue;
        }
        let error = |message: String| Diagnostic {
            line: item.line,
            col: item.col,
            message,
            help: None,
        };
        for arg in args {
            let Arg::Expr(value) = arg else {
                return Err(error(format!("{name} takes numbers")));
            };
            let code = match u32::try_from(value.offset) {
                Ok(code) if value.sym.is_none() => code,
                _ => return Err(error(format!("{name} takes numbers"))),
            };
            let wide = !thumb || name == ".inst.w" || name == ".inst" && code >= 0xE800;
            let c = covered.next().unwrap_or("");
            let given = conditions(code).filter(|_| thumb && !wide && c.is_empty());
            covered = given.map_or(covered, Vec::into_iter);
            let Some(found) = instruction(code, isa, thumb, wide, c) else {
                return Err(error(format!(
                    "lasm doesn't know the instruction {code:#010x}"
                )));
            };
            out.push(Item {
                line: item.line,
                col: item.col,
                operand_cols: vec![item.col; found.operand_cols.len()],
                kind: found.kind,
            });
        }
    }
    Ok(out)
}

#[cfg(test)]
mod tests;
