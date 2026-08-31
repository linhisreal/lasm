use lasm_ir::{Op, Program, Value};

use super::{Dump, listing::columns};

/// The listing with the block's IR ops on the right instead of its Luau.
pub(crate) fn ir(d: &Dump) -> String {
    columns(d, &|b| ops(d.program, b))
}

/// A block's IR ops as lines tagged with their source index.
pub(crate) fn ops(program: &Program, b: &lasm_ir::Block) -> lasm_codegen::Lines {
    let mut tag = None;
    let mut lines = Vec::new();
    for o in &b.ops {
        match o {
            Op::Source(i) => tag = Some(*i),
            _ => lines.extend(op(program, o).map(|text| (tag, text))),
        }
    }
    lines
}

fn value(program: &Program, v: Value) -> String {
    match v {
        Value::Reg(r) => program.slots[r.0 as usize].name.clone(),
        Value::Imm(n) if n > 9 => format!("0x{n:x}"),
        Value::Imm(n) => n.to_string(),
    }
}

fn word(debug: impl std::fmt::Debug) -> String {
    format!("{debug:?}").to_lowercase()
}

fn place(program: &Program, base: lasm_ir::Reg, offset: i32) -> String {
    let base = value(program, Value::Reg(base));
    match offset {
        0 => format!("[{base}]"),
        n if n < 0 => format!("[{base} - {}]", n.unsigned_abs()),
        n => format!("[{base} + {n}]"),
    }
}

/// One IR op as `dst = op a, b`, with registers by name; `None` for a source marker.
pub(crate) fn op(program: &Program, op: &Op) -> Option<String> {
    let v = |x: &Value| value(program, *x);
    let r = |x: &lasm_ir::Reg| value(program, Value::Reg(*x));
    let list = |xs: &[Value]| xs.iter().map(v).collect::<Vec<_>>().join(", ");
    let dsts = |xs: &[lasm_ir::Reg]| xs.iter().map(r).collect::<Vec<_>>().join(", ");
    Some(match op {
        Op::Mov { dst, src } => format!("{} = {}", r(dst), v(src)),
        Op::Bin { op, dst, a, .. }
            if matches!(
                op,
                lasm_ir::BinOp::Clz | lasm_ir::BinOp::Ctz | lasm_ir::BinOp::Bswap
            ) =>
        {
            format!("{} = {} {}", r(dst), word(op), v(a))
        }
        Op::Bin { op, dst, a, b } => format!("{} = {} {}, {}", r(dst), word(op), v(a), v(b)),
        Op::Load {
            dst,
            base,
            offset,
            size,
            signed,
        } => {
            let sign = if *signed { " signed" } else { "" };
            let at = place(program, *base, *offset);
            format!("{} = load{}{sign} {at}", r(dst), size * 8)
        }
        Op::Store {
            src,
            base,
            offset,
            size,
        } => format!(
            "store{} {}, {}",
            size * 8,
            place(program, *base, *offset),
            v(src)
        ),
        Op::LoadIf {
            when,
            dst,
            base,
            offset,
            size,
            signed,
        } => {
            let sign = if *signed { " signed" } else { "" };
            let at = place(program, *base, *offset);
            format!("{} = load{}{sign} {at} if {}", r(dst), size * 8, v(when))
        }
        Op::StoreIf {
            when,
            src,
            base,
            offset,
            size,
        } => format!(
            "store{} {}, {} if {}",
            size * 8,
            place(program, *base, *offset),
            v(src),
            v(when)
        ),
        Op::Probe {
            dst,
            base,
            offset,
            size,
        } => format!(
            "{} = probe{} {}",
            r(dst),
            size * 8,
            place(program, *base, *offset)
        ),
        Op::Syscall { .. } => "syscall".to_string(),
        Op::Interpret { code, .. } => format!("interpret 0x{code:08x}"),
        Op::Set { dst, cond, a, b } => format!("{} = {} {}, {}", r(dst), word(cond), v(a), v(b)),
        Op::Select {
            dst,
            cond,
            a,
            b,
            then,
            otherwise,
        } => format!(
            "{} = if {} {}, {} then {} else {}",
            r(dst),
            word(cond),
            v(a),
            v(b),
            v(then),
            v(otherwise)
        ),
        Op::Wide { op, dst, args } => format!("{} = {} {}", dsts(dst), word(op), list(args)),
        Op::Float {
            op,
            bits,
            dst,
            args,
        } => format!("{} = {}{bits} {}", dsts(dst), word(op), list(args)),
        Op::Simd {
            op,
            bits,
            dst,
            args,
        } => format!("{} = {}{bits} {}", dsts(dst), word(op), list(args)),
        Op::Tag { op, dst, args } if dst.is_empty() => format!("tag {} {}", word(op), list(args)),
        Op::Tag { op, dst, args } => format!("{} = tag {} {}", dsts(dst), word(op), list(args)),
        Op::Pointer { name, args } => format!("pointer {name} {}", list(args)),
        Op::Require {
            value: v,
            mask,
            is,
            message,
        } => format!(
            "require {} & {mask} == {is} {message:?}",
            value(program, *v)
        ),
        Op::Trap(message) => format!("trap {message:?}"),
        Op::Clock { dst } => format!("{} = clock", dsts(dst)),
        Op::Guard { name, dst, args } if dst.is_empty() => {
            format!("guard {name} {}", list(args))
        }
        Op::Guard { name, dst, args } => format!("{} = guard {name} {}", dsts(dst), list(args)),
        Op::Extended { name, dst, args } if dst.is_empty() => {
            format!("extended {name} {}", list(args))
        }
        Op::Extended { name, dst, args } => {
            format!("{} = extended {name} {}", dsts(dst), list(args))
        }
        Op::Vector { name, dst, args } if dst.is_empty() => {
            format!("vector {name} {}", list(args))
        }
        Op::Vector { name, dst, args } => {
            format!("{} = vector {name} {}", dsts(dst), list(args))
        }
        Op::Random { dst } => format!("{} = random", dsts(dst)),
        Op::Exit { cond, a, b, target } => {
            format!(
                "exit to 0x{target:08x} if {} {}, {}",
                word(cond),
                v(a),
                v(b)
            )
        }
        Op::Source(_) => return None,
    })
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::dump::listing::tests::{FIB, dump};

    #[test]
    fn ir_fib() {
        let mut program = lasm_x86::compile(FIB).unwrap();
        lasm_ir::opt::run(&mut program);
        insta::assert_snapshot!(ir(&dump(&program)));
    }
}
