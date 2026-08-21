use super::{At, r, unsigned};
use crate::a32::decode::Decoded;
use crate::a64::parser::{Form, Offset, Operand, Vreg};
use Operand::{List, Mem, Reg, Vector, Writeback};

/// The bits that name a first register, and the words it holds.
fn register(v: &Vreg) -> Option<(u32, u32)> {
    let n = u32::from(v.n);
    Some(match v.form {
        Form::Element(4, k) => {
            let n = 4 * n + u32::from(k);
            ((n & 1) << 22 | (n >> 1) << 12 | 0xA00, 1)
        }
        Form::Element(8, k) => {
            let n = 2 * n + u32::from(k);
            ((n >> 4) << 22 | (n & 15) << 12 | 0xB00, 2)
        }
        Form::Lanes(2, 8) => ((n >> 3) << 22 | (n & 7) << 13 | 0xB00, 4),
        _ => return None,
    })
}

/// A load or store of `s`, `d` or `q` registers without its condition; ARM and Thumb share it.
pub(super) fn encode(d: &Decoded, ops: &[Operand], at: &At) -> Option<u32> {
    let load = u32::from(d.base.starts_with("vld") || d.base == "vpop") << 20;
    if let ("vldr" | "vstr", [Vector(v), address]) = (d.base, ops) {
        let (rn, by) = match address {
            Mem {
                base,
                offset: Offset::Imm(n),
                ..
            } => (r(base), *n),
            label => {
                let ahead = if at.thumb { 4 } else { 8 };
                let target = match label {
                    Operand::Literal(_) => at.pool?.into(),
                    _ => at.address(label)?,
                };
                (15, target - ((at.pc as i64 + ahead) & !3))
            }
        };
        let up = u32::from(by >= 0) << 23;
        let words = unsigned(by.abs() >> 2, 8)?;
        return Some(0x0D00_0000 | up | load | rn << 16 | register(v)?.0 | words);
    }
    let down = d.base == "vpush" || d.base.ends_with("db");
    let (rn, write, list) = match ops {
        [List(list)] => (13, 1, list),
        [Writeback(g), List(list)] => (r(g), 1, list),
        [Reg(g), List(list)] => (r(g), 0, list),
        _ => return None,
    };
    let (first, _) = register(list.first()?)?;
    let words: Option<u32> = list.iter().map(|v| Some(register(v)?.1)).sum();
    let mode = if down { 1 << 24 } else { 1 << 23 };
    Some(0x0C00_0000 | mode | write << 21 | load | rn << 16 | first | words?)
}

pub(super) fn is_transfer(base: &str) -> bool {
    matches!(base, "vldr" | "vstr" | "vpush" | "vpop") || {
        base.starts_with("vldm") || base.starts_with("vstm")
    }
}
