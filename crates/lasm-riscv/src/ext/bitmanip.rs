use lasm_ir::{BinOp, Cond, Diagnostic, Value};

use super::Emit;
use crate::lower::{Ctx, Lowered};
use crate::parser::Operand;

pub(crate) fn bitmanip(
    ctx: &Ctx,
    mnemonic: &str,
    ops: &[Operand],
) -> Result<Option<Lowered>, Diagnostic> {
    let unary = matches!(
        mnemonic,
        "clz"
            | "ctz"
            | "cpop"
            | "orc.b"
            | "rev8"
            | "sext.b"
            | "sext.h"
            | "zext.h"
            | "zext.b"
            | "sltz"
            | "sgtz"
    );
    let immediate = matches!(mnemonic, "rori" | "bseti" | "bclri" | "binvi" | "bexti");
    let binary = immediate
        || matches!(
            mnemonic,
            "sh1add"
                | "sh2add"
                | "sh3add"
                | "andn"
                | "orn"
                | "xnor"
                | "min"
                | "max"
                | "minu"
                | "maxu"
                | "rol"
                | "ror"
                | "bset"
                | "bclr"
                | "binv"
                | "bext"
        );
    if !unary && !binary {
        return Ok(None);
    }
    ctx.expect_count(ops, &[if unary { 2 } else { 3 }])?;
    let rd = ctx.reg(ops, 0)?;
    let a = ctx.value(ops, 1)?;
    let b = if immediate {
        Value::Imm(ctx.imm(ops, 2, 0, 31)? as u32)
    } else if binary {
        ctx.value(ops, 2)?
    } else {
        Value::Imm(0)
    };
    let mut e = Emit::new();
    let ones = Value::Imm(u32::MAX);
    let result = match mnemonic {
        "sltz" => e.bin(BinOp::Slt, a, Value::Imm(0)),
        "sgtz" => e.bin(BinOp::Slt, Value::Imm(0), a),
        "sext.b" | "sext.h" => {
            let shift = Value::Imm(if mnemonic == "sext.b" { 24 } else { 16 });
            let up = e.bin(BinOp::Sll, a, shift);
            e.bin(BinOp::Sra, up, shift)
        }
        "zext.b" => e.bin(BinOp::And, a, Value::Imm(0xFF)),
        "zext.h" => e.bin(BinOp::And, a, Value::Imm(0xFFFF)),
        "sh1add" | "sh2add" | "sh3add" => {
            let shift = (mnemonic.as_bytes()[2] - b'0') as u32;
            let scaled = e.bin(BinOp::Sll, a, Value::Imm(shift));
            e.bin(BinOp::Add, scaled, b)
        }
        "andn" | "orn" => {
            let inverted = e.bin(BinOp::Xor, b, ones);
            let op = if mnemonic == "andn" {
                BinOp::And
            } else {
                BinOp::Or
            };
            e.bin(op, a, inverted)
        }
        "xnor" => {
            let x = e.bin(BinOp::Xor, a, b);
            e.bin(BinOp::Xor, x, ones)
        }
        "clz" => {
            let mut smeared = a;
            for shift in [1, 2, 4, 8, 16] {
                let s = e.bin(BinOp::Srl, smeared, Value::Imm(shift));
                smeared = e.bin(BinOp::Or, smeared, s);
            }
            let zeros = e.bin(BinOp::Xor, smeared, ones);
            e.count_bits(zeros)
        }
        "ctz" => {
            let negated = e.bin(BinOp::Sub, Value::Imm(0), a);
            let lowest = e.bin(BinOp::And, a, negated);
            let below = e.bin(BinOp::Sub, lowest, Value::Imm(1));
            e.count_bits(below)
        }
        "cpop" => e.count_bits(a),
        "min" | "max" | "minu" | "maxu" => {
            let cond = if mnemonic.ends_with('u') {
                Cond::Ltu
            } else {
                Cond::Lt
            };
            let (then, otherwise) = if mnemonic.starts_with("min") {
                (a, b)
            } else {
                (b, a)
            };
            e.select(cond, a, b, then, otherwise)
        }
        "rol" => e.rotate(true, a, b),
        "ror" | "rori" if b == Value::Imm(0) => a,
        "ror" | "rori" => e.rotate(false, a, b),
        "orc.b" => {
            let low = e.bin(BinOp::And, a, Value::Imm(0x7F7F_7F7F));
            let carried = e.bin(BinOp::Add, low, Value::Imm(0x7F7F_7F7F));
            let any = e.bin(BinOp::Or, carried, a);
            let top = e.bin(BinOp::And, any, Value::Imm(0x8080_8080));
            let ones = e.bin(BinOp::Srl, top, Value::Imm(7));
            let rest = e.bin(BinOp::Sub, top, ones);
            e.bin(BinOp::Or, rest, top)
        }
        "rev8" => {
            let b0 = e.bin(BinOp::Sll, a, Value::Imm(24));
            let m1 = e.bin(BinOp::And, a, Value::Imm(0xFF00));
            let b1 = e.bin(BinOp::Sll, m1, Value::Imm(8));
            let s2 = e.bin(BinOp::Srl, a, Value::Imm(8));
            let b2 = e.bin(BinOp::And, s2, Value::Imm(0xFF00));
            let b3 = e.bin(BinOp::Srl, a, Value::Imm(24));
            let x = e.bin(BinOp::Or, b0, b1);
            let y = e.bin(BinOp::Or, b2, b3);
            e.bin(BinOp::Or, x, y)
        }
        _ => {
            let bit = e.bin(BinOp::Sll, Value::Imm(1), b);
            match mnemonic.trim_end_matches('i') {
                "bset" => e.bin(BinOp::Or, a, bit),
                "binv" => e.bin(BinOp::Xor, a, bit),
                "bclr" => {
                    let mask = e.bin(BinOp::Xor, bit, ones);
                    e.bin(BinOp::And, a, mask)
                }
                _ => {
                    let shifted = e.bin(BinOp::Srl, a, b);
                    e.bin(BinOp::And, shifted, Value::Imm(1))
                }
            }
        }
    };
    e.set(rd, result);
    e.done().map(Some)
}

impl Emit {
    fn count_bits(&mut self, w: Value) -> Value {
        let half = self.bin(BinOp::Srl, w, Value::Imm(1));
        let half = self.bin(BinOp::And, half, Value::Imm(0x5555_5555));
        let pairs = self.bin(BinOp::Sub, w, half);
        let low = self.bin(BinOp::And, pairs, Value::Imm(0x3333_3333));
        let high = self.bin(BinOp::Srl, pairs, Value::Imm(2));
        let high = self.bin(BinOp::And, high, Value::Imm(0x3333_3333));
        let nibbles = self.bin(BinOp::Add, low, high);
        let shifted = self.bin(BinOp::Srl, nibbles, Value::Imm(4));
        let bytes = self.bin(BinOp::Add, nibbles, shifted);
        let mut x = self.bin(BinOp::And, bytes, Value::Imm(0x0F0F_0F0F));
        for shift in [8, 16] {
            let y = self.bin(BinOp::Srl, x, Value::Imm(shift));
            x = self.bin(BinOp::Add, x, y);
        }
        self.bin(BinOp::And, x, Value::Imm(0x3F))
    }

    fn rotate(&mut self, left: bool, x: Value, n: Value) -> Value {
        let (first, second) = if left {
            (BinOp::Sll, BinOp::Srl)
        } else {
            (BinOp::Srl, BinOp::Sll)
        };
        let a = self.bin(first, x, n);
        let back = match n {
            Value::Imm(n) => Value::Imm(n.wrapping_neg() & 31),
            _ => self.bin(BinOp::Sub, Value::Imm(0), n),
        };
        let b = self.bin(second, x, back);
        self.bin(BinOp::Or, a, b)
    }
}
