//! The modes an instruction needs: hardware refuses most of NEON and a few SVE instructions in
//! streaming mode, and what works on `za` unless `za` is on.

use lasm_ir::{Op, Reg, Value};

use super::super::ops::Lowerer;
use super::matrix::{STORAGE, STREAMING};
use super::{SVCR, is_sve};
use crate::a64::parser::{Form, Instruction, Offset, Operand, Tile};
use crate::common::Isa;
use crate::encode::{At, encode};

/// The bits of SVCR a mask keeps and what they have to be.
type Need = (u32, u32);

const OUTSIDE: Need = (STREAMING, 0);
const INSIDE: Need = (STREAMING, STREAMING);
const BOTH: Need = (STREAMING | STORAGE, STREAMING | STORAGE);

impl Lowerer<'_> {
    /// Stops the program at an instruction the current mode has no use for.
    pub(crate) fn check_mode(&mut self, i: &Instruction) {
        let Some((mask, is)) = needs(i) else {
            return;
        };
        let message = match is {
            0 => format!("`{}` is illegal in streaming mode", i.mnemonic),
            STREAMING => format!("`{}` needs streaming mode (`smstart sm`)", i.mnemonic),
            STORAGE => format!("`{}` needs `za` on (`smstart za`)", i.mnemonic),
            _ => format!("`{}` needs streaming mode and `za` (`smstart`)", i.mnemonic),
        };
        self.push(Op::Require {
            value: Value::Reg(Reg(SVCR)),
            mask,
            is,
            message,
        });
    }
}

fn needs(i: &Instruction) -> Option<Need> {
    let (mnemonic, ops) = (i.mnemonic.as_str(), i.operands.as_slice());
    let whole = |o: &Operand| matches!(o, Operand::Tile(Tile { lane: 0, .. }));
    match mnemonic {
        "smstart" | "smstop" => return None,
        "zero" if !(ops.iter()).any(|o| matches!(o, Operand::Tile(_))) => {
            return Some((STORAGE, STORAGE));
        }
        "luti2" | "luti4" => return Some(BOTH),
        _ if (ops.iter()).any(|o| matches!(o, Operand::Table(_))) => {
            return Some((STORAGE, STORAGE));
        }
        "ldr" | "str" if ops.iter().any(whole) => return Some((STORAGE, STORAGE)),
        _ => {}
    }
    if (ops.iter()).any(|o| matches!(o, Operand::Tile(_) | Operand::Tiles(_))) {
        return Some(BOTH);
    }
    if on_groups(mnemonic, ops) {
        return Some(INSIDE);
    }
    let outside = if is_sve(mnemonic, ops) {
        scalable(mnemonic, ops)
    } else {
        let at = At {
            pc: 0,
            bytes: 4,
            thumb: false,
            symbol: &|_| Some(0),
            pool: None,
            old_nop: false,
            switches: false,
            in_it: false,
        };
        let code = encode(i, Isa::A64, &at).and_then(|b| b.try_into().ok());
        code.is_some_and(|b| fixed(u32::from_le_bytes(b)))
    };
    outside.then_some(OUTSIDE)
}

/// Whether an instruction on several vectors is SME2's, which SVE2.1 took only a few of.
pub(super) fn on_groups(mnemonic: &str, ops: &[Operand]) -> bool {
    let strided = |o: &Operand| match o {
        Operand::Scalables(all) => (all.windows(2)).any(|p| p[1].n != (p[0].n + 1) % 32),
        _ => false,
    };
    let moves = ["ld", "st"].iter().any(|p| mnemonic.starts_with(p));
    ops.iter().any(strided)
        || match ops {
            [Operand::Scalables(_), ..] => !moves,
            [Operand::Scalable(_), Operand::Scalables(n), ..] => {
                let narrows = mnemonic.contains("cvt") || mnemonic.contains("shr");
                let shared = matches!(
                    mnemonic,
                    "sqcvtn" | "uqcvtn" | "sqcvtun" | "sqrshrn" | "uqrshrn" | "sqrshrun"
                );
                narrows && !(shared && n.len() == 2)
            }
            _ => false,
        }
}

/// Whether streaming mode lacks an SVE instruction.
fn scalable(mnemonic: &str, ops: &[Operand]) -> bool {
    let by_lane = |o: &Operand| match o {
        Operand::Mem { offset, .. } => matches!(offset, Offset::Lanes(..)),
        Operand::Scattered(..) => true,
        _ => false,
    };
    let quads =
        |o: &Operand| matches!(o, Operand::Scalable(z) if matches!(z.form, Form::Lanes(_, 16)));
    match mnemonic {
        "adr" | "bdep" | "bext" | "bgrp" | "bfmmla" | "compact" | "fadda" | "fexpa" | "fmmla"
        | "ftmad" | "ftsmul" | "ftssel" | "histcnt" | "histseg" | "match" | "nmatch" | "smmla"
        | "ummla" | "usmmla" | "aesd" | "aese" | "aesimc" | "aesmc" | "rax1" | "sm4e"
        | "sm4ekey" | "rdffr" | "rdffrs" | "setffr" | "wrffr" => true,
        "ld1q" | "st1q" => true,
        "pmullb" | "pmullt" => ops.iter().any(quads),
        _ => {
            ["ldff1", "ldnf1", "ldnt1s", "ld1ro"]
                .iter()
                .any(|p| mnemonic.starts_with(p))
                || ops.iter().any(by_lane)
        }
    }
}

/// Whether streaming mode lacks an instruction outside SVE, by its machine code: NEON but for
/// moves out of lane 0 and the scalar reciprocal steps, and `fjcvtzs`.
fn fixed(code: u32) -> bool {
    let is = |(mask, value): (u32, u32)| code & mask == value;
    if is((0x9E00_0000, 0x0E00_0000)) {
        ![
            (0xBFFF_FC00, 0x0E01_2C00),
            (0xBFFF_FC00, 0x0E02_2C00),
            (0xFFFF_FC00, 0x4E04_2C00),
            (0xFFFF_FC00, 0x0E01_3C00),
            (0xFFFF_FC00, 0x0E02_3C00),
            (0xFFFF_FC00, 0x0E04_3C00),
            (0xFFFF_FC00, 0x4E08_3C00),
        ]
        .into_iter()
        .any(is)
    } else if is((0xDE00_0000, 0x5E00_0000)) {
        ![
            (0xFF20_DC00, 0x5E20_DC00),
            (0xFF60_DC00, 0x5E40_1C00),
            (0xDFBF_DC00, 0x5EA1_D800),
            (0xDFFF_DC00, 0x5EF9_D800),
        ]
        .into_iter()
        .any(is)
    } else {
        is((0xBE00_0000, 0x0C00_0000))
            || is((0xFF00_0000, 0xCE00_0000))
            || is((0xFFFF_FC00, 0x1E7E_0000))
    }
}

#[cfg(test)]
mod tests {
    #[test]
    fn neon_is_illegal_where_it_isnt_a_scalar_move() {
        let illegal = |code| super::fixed(code);
        // fmov v0.2d, #1.0; mov w0, v0.s[1]; ld1 {v0.16b}, [x0]; aese; add d0, d0, d0; fjcvtzs
        for code in [
            0x6F03_F600,
            0x0E0C_3C00,
            0x4C40_7000,
            0x4E28_4800,
            0x5EE0_8400,
            0x1E7E_0000,
        ] {
            assert!(illegal(code), "{code:08x}");
        }
        // mov w0, v0.s[0]; smov x0, v0.s[0]; fmulx d0, d0, d0; frecpe d0, d0; ldr q0, [x0];
        // fmadd d0, d0, d0, d0; add x0, x0, x0
        for code in [
            0x0E04_3C00,
            0x4E04_2C00,
            0x5E60_DC00,
            0x5EE1_D800,
            0x3DC0_0000,
            0x1F40_0000,
            0x8B00_0000,
        ] {
            assert!(!illegal(code), "{code:08x}");
        }
    }
}
