//! The instruction a word of machine code stands for, as source text, for `.inst`.
//!
//! The decoders only have to guess well: an answer counts when it encodes to the same word.

mod a32;
mod a64;
mod scalable;
mod thumb;

use lasm_asm::Arg;
use lasm_ir::Diagnostic;

use crate::a32::sets_thumb;
use crate::a64::lower::labels::dots;
use crate::a64::parser::{Item, ItemKind, parse_as};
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

const COND: [&str; 15] = [
    "eq", "ne", "hs", "lo", "mi", "pl", "vs", "vc", "hi", "ls", "ge", "lt", "gt", "le", "",
];

const SHIFT: [&str; 4] = ["lsl", "lsr", "asr", "ror"];

/// The instruction `code` stands for, checked by encoding it again.
fn instruction(code: u32, isa: Isa, thumb: bool, wide: bool) -> Option<Item> {
    let text = match (isa, thumb) {
        (Isa::A64, _) => a64::decode(code).or_else(|| scalable::decode(code)),
        (_, false) => a32::decode(code),
        (_, true) if wide => thumb::wide(code),
        (_, true) => thumb::narrow(code),
    }?;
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

/// Puts the instructions in place of `.inst`, `.inst.n` and `.inst.w` directives.
pub(crate) fn expand(items: Vec<Item>, isa: Isa) -> Result<Vec<Item>, Diagnostic> {
    let mut out = Vec::with_capacity(items.len());
    let mut thumb = false;
    for item in items {
        if let Some(on) = sets_thumb(&item.kind) {
            thumb = on && isa == Isa::A32;
        }
        let ItemKind::Directive { name, args } = &item.kind else {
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
            let Some(found) = instruction(code, isa, thumb, wide) else {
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
