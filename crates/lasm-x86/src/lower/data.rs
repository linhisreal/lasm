use lasm_ir::Diagnostic;

use super::err;
use super::layout::align_up;
use crate::parser::{Arg, Expr, Item};

pub(crate) const MAX_SECTION_SIZE: u64 = 0x1000_0000;

const IGNORED: &[&str] = &[
    ".globl",
    ".global",
    ".local",
    ".weak",
    ".hidden",
    ".protected",
    ".type",
    ".size",
    ".file",
    ".ident",
    ".loc",
    ".addrsig",
    ".addrsig_sym",
    ".set",
    ".equ",
    ".equiv",
];

fn ignored(name: &str) -> bool {
    IGNORED.contains(&name) || name.starts_with(".cfi_")
}

pub(crate) fn text_directive(item: &Item, name: &str) -> Result<(), Diagnostic> {
    if ignored(name) || matches!(name, ".align" | ".balign" | ".p2align") {
        return Ok(());
    }
    Err(err(item, format!("`{name}` is not supported in .text")))
}

fn count(item: &Item, args: &[Arg], index: usize) -> Result<u64, Diagnostic> {
    match args.get(index) {
        Some(Arg::Expr(Expr {
            sym: None,
            minus: None,
            offset,
        })) if *offset >= 0 => Ok(*offset as u64),
        _ => Err(err(item, "expected a non-negative number")),
    }
}

pub(crate) fn alignment(item: &Item, name: &str, args: &[Arg]) -> Result<Option<u64>, Diagnostic> {
    let to = match name {
        ".align" | ".balign" => count(item, args, 0)?,
        ".p2align" => 1 << count(item, args, 0)?.min(16),
        _ => return Ok(None),
    };
    Ok(Some(to.max(1)))
}

pub(crate) fn bss_directive(
    item: &Item,
    name: &str,
    args: &[Arg],
    size: u64,
) -> Result<u64, Diagnostic> {
    if ignored(name) {
        return Ok(size);
    }
    if let Some(to) = alignment(item, name, args)? {
        return Ok(align_up(size, to));
    }
    match name {
        ".zero" | ".skip" | ".space" => Ok(size + count(item, args, 0)?),
        _ => Err(err(item, format!("`{name}` is not supported in .bss"))),
    }
}

type Resolver<'a> = dyn Fn(&Expr) -> Result<i64, String> + 'a;

pub(crate) fn data_directive(
    item: &Item,
    name: &str,
    args: &[Arg],
    out: &mut Vec<u8>,
    resolve: &Resolver,
) -> Result<(), Diagnostic> {
    if ignored(name) {
        return Ok(());
    }
    if let Some(to) = alignment(item, name, args)? {
        out.resize(align_up(out.len() as u64, to) as usize, 0);
        return Ok(());
    }
    let width = match name {
        ".byte" => 1,
        ".value" | ".short" | ".word" | ".hword" | ".2byte" => 2,
        ".long" | ".int" | ".4byte" => 4,
        ".quad" | ".8byte" => 8,
        ".ascii" | ".asciz" | ".string" => {
            for arg in args {
                let Arg::Str(bytes) = arg else {
                    return Err(err(item, format!("`{name}` takes strings")));
                };
                out.extend_from_slice(bytes);
                if name != ".ascii" {
                    out.push(0);
                }
            }
            return Ok(());
        }
        ".double" | ".float" | ".single" => {
            for arg in args {
                let value = match arg {
                    Arg::Float(v) => *v,
                    Arg::Expr(e) if e.sym.is_none() && e.minus.is_none() => e.offset as f64,
                    _ => return Err(err(item, format!("`{name}` takes numbers"))),
                };
                if name == ".double" {
                    out.extend_from_slice(&value.to_le_bytes());
                } else {
                    out.extend_from_slice(&(value as f32).to_le_bytes());
                }
            }
            return Ok(());
        }
        ".zero" | ".skip" | ".space" => {
            let fill = match args.get(1) {
                Some(Arg::Expr(e)) => e.offset as u8,
                _ => 0,
            };
            let n = count(item, args, 0)? as usize;
            out.resize(out.len() + n, fill);
            return Ok(());
        }
        _ => return Err(err(item, format!("unknown directive `{name}`"))),
    };
    for arg in args {
        let Arg::Expr(expr) = arg else {
            return Err(err(item, format!("`{name}` takes numbers or symbols")));
        };
        let value = resolve(expr).map_err(|m| err(item, m))?;
        if width < 8 {
            let bits = width * 8;
            let (min, max) = (-(1i64 << (bits - 1)), (1i64 << bits) - 1);
            if value < min || value > max {
                return Err(err(
                    item,
                    format!("{value} does not fit in {bits} bits for `{name}`"),
                ));
            }
        }
        out.extend_from_slice(&value.to_le_bytes()[..width]);
    }
    Ok(())
}
