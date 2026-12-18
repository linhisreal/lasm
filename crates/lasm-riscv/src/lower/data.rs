use lasm_ir::Diagnostic;

use super::Ctx;
use super::layout::{align, section_size};
use crate::parser::{Arg, Expr};

const IGNORED_DIRECTIVES: &[&str] = &[
    ".globl",
    ".global",
    ".local",
    ".weak",
    ".hidden",
    ".protected",
    ".internal",
    ".type",
    ".size",
    ".file",
    ".loc",
    ".option",
    ".attribute",
    ".ident",
    ".addrsig",
    ".addrsig_sym",
];

fn ignored(name: &str) -> bool {
    IGNORED_DIRECTIVES.contains(&name) || name.starts_with(".cfi_")
}

pub(crate) fn text_directive(ctx: &Ctx, name: &str) -> Result<(), Diagnostic> {
    if ignored(name) || matches!(name, ".align" | ".p2align" | ".balign") {
        Ok(())
    } else {
        Err(ctx.error_at_item(format!("`{name}` is not supported in .text")))
    }
}

pub(crate) fn data_directive(
    ctx: &Ctx,
    name: &str,
    args: &[Arg],
    data: &mut Vec<u8>,
) -> Result<(), Diagnostic> {
    match name {
        ".byte" | ".half" | ".short" | ".2byte" | ".word" | ".long" | ".4byte" => {
            let size = match name {
                ".byte" => 1,
                ".half" | ".short" | ".2byte" => 2,
                _ => 4,
            };
            let bits = 8 * size as u32;
            let (min, max) = (-(1i64 << (bits - 1)), (1i64 << bits) - 1);
            for (index, arg) in args.iter().enumerate() {
                let value = ctx.data_value(index, arg)?;
                if !(min..=max).contains(&value) {
                    return Err(ctx.error_at(index, format!("{value} does not fit in {name}")));
                }
                data.extend_from_slice(&(value as u32).to_le_bytes()[..size]);
            }
        }
        ".quad" | ".dword" | ".8byte" => {
            for (index, arg) in args.iter().enumerate() {
                let value = ctx.data_value(index, arg)?;
                let value = match arg {
                    Arg::Expr(Expr { sym: Some(_), .. }) => value as u32 as u64,
                    _ => value as u64,
                };
                data.extend_from_slice(&value.to_le_bytes());
            }
        }
        ".double" | ".float" | ".single" => {
            for (index, arg) in args.iter().enumerate() {
                let value = match *arg {
                    Arg::Float(v) => v,
                    Arg::Expr(Expr {
                        sym: None,
                        minus: None,
                        offset,
                    }) => offset as f64,
                    _ => return Err(ctx.error_at(index, "expected a number")),
                };
                if name == ".double" {
                    data.extend_from_slice(&value.to_le_bytes());
                } else {
                    data.extend_from_slice(&(value as f32).to_le_bytes());
                }
            }
        }
        ".ascii" | ".asciz" | ".string" => {
            for (index, arg) in args.iter().enumerate() {
                let Arg::Str(bytes) = arg else {
                    return Err(ctx.error_at(index, "expected a string"));
                };
                data.extend_from_slice(bytes);
                if name != ".ascii" {
                    data.push(0);
                }
            }
        }
        ".zero" | ".space" | ".skip" => {
            let size = section_size(ctx, data.len() as u64 + ctx.count(args)? as u64)?;
            data.resize(size as usize, 0);
        }
        ".align" | ".p2align" | ".balign" => {
            let aligned = align(data.len() as u64, alignment(ctx, name, args)?);
            data.resize(section_size(ctx, aligned)? as usize, 0);
        }
        _ if ignored(name) => {}
        _ => return Err(ctx.error_at_item(format!("unknown directive `{name}`"))),
    }
    Ok(())
}

pub(crate) fn bss_directive(
    ctx: &Ctx,
    name: &str,
    args: &[Arg],
    size: u32,
) -> Result<u32, Diagnostic> {
    match name {
        ".zero" | ".space" | ".skip" => section_size(ctx, size as u64 + ctx.count(args)? as u64),
        ".byte" | ".half" | ".short" | ".2byte" | ".word" | ".long" | ".4byte" | ".quad"
        | ".dword" | ".8byte" => {
            if args.iter().any(|arg| *arg != Arg::Expr(Expr::default())) {
                return Err(ctx.error_at_item("a .bss value must be zero"));
            }
            let each = match name {
                ".byte" => 1,
                ".half" | ".short" | ".2byte" => 2,
                ".quad" | ".dword" | ".8byte" => 8,
                _ => 4,
            };
            section_size(ctx, size as u64 + each * args.len() as u64)
        }
        ".align" | ".p2align" | ".balign" => {
            section_size(ctx, align(size as u64, alignment(ctx, name, args)?))
        }
        _ if ignored(name) => Ok(size),
        _ => Err(ctx.error_at_item(format!("`{name}` is not supported in .bss"))),
    }
}

fn alignment(ctx: &Ctx, name: &str, args: &[Arg]) -> Result<u32, Diagnostic> {
    let n = ctx.count(args)?;
    if name == ".balign" {
        return Ok(n.max(1));
    }
    if n > 16 {
        return Err(ctx.error_at(0, "alignment too large"));
    }
    Ok(1 << n)
}

// A Luau buffer tops out at 1 GiB, so anything near this could never load anyway.
pub(crate) const MAX_SECTION_SIZE: u64 = 0x1000_0000;
