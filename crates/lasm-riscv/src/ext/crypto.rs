use lasm_ir::{BinOp, Cond, Diagnostic, Op, SimdOp, Value};

use super::Emit;
use crate::lower::{Ctx, Lowered};
use crate::parser::Operand;

// SM4 works on big-endian words, so a RISC-V word goes in and out byte-swapped.
const SM4_ZERO: u32 = 0xD6;

/// Zbc, Zbkb, Zbkx, Zicond and the Zkn and Zks instructions.
pub(crate) fn crypto(
    ctx: &Ctx,
    mnemonic: &str,
    ops: &[Operand],
) -> Result<Option<Lowered>, Diagnostic> {
    let count = match mnemonic {
        "brev8" | "zip" | "unzip" | "sha256sig0" | "sha256sig1" | "sha256sum0" | "sha256sum1"
        | "sm3p0" | "sm3p1" => 2,
        "clmul" | "clmulh" | "clmulr" | "pack" | "packh" | "xperm4" | "xperm8" | "czero.eqz"
        | "czero.nez" | "sha512sig0h" | "sha512sig0l" | "sha512sig1h" | "sha512sig1l"
        | "sha512sum0r" | "sha512sum1r" => 3,
        "aes32esi" | "aes32esmi" | "aes32dsi" | "aes32dsmi" | "sm4ed" | "sm4ks" => 4,
        _ => return Ok(None),
    };
    ctx.expect_count(ops, &[count])?;
    let rd = ctx.reg(ops, 0)?;
    let a = ctx.value(ops, 1)?;
    let b = if count > 2 {
        ctx.value(ops, 2)?
    } else {
        Value::Imm(0)
    };
    let mut e = Emit::new();
    let (l, r) = (BinOp::Sll, BinOp::Srl);
    let result = match mnemonic {
        "clmul" | "clmulh" | "clmulr" => {
            let zero = Value::Imm(0);
            let args = vec![a, zero, zero, zero, b, zero, zero, zero, zero];
            let product = e.simd(SimdOp::ClMul, 64, args);
            match mnemonic {
                "clmul" => product[0],
                "clmulh" => product[1],
                _ => e.mix(&[(l, product[1], 1), (r, product[0], 31)]),
            }
        }
        "pack" => {
            let low = e.bin(BinOp::And, a, Value::Imm(0xFFFF));
            e.mix(&[(l, low, 0), (l, b, 16)])
        }
        "packh" => {
            let low = e.bin(BinOp::And, a, Value::Imm(0xFF));
            let high = e.bin(BinOp::And, b, Value::Imm(0xFF));
            e.mix(&[(l, low, 0), (l, high, 8)])
        }
        "czero.eqz" => e.select(Cond::Eq, b, Value::Imm(0), Value::Imm(0), a),
        "czero.nez" => e.select(Cond::Eq, b, Value::Imm(0), a, Value::Imm(0)),
        "xperm8" => {
            // An index past the word has one of bits 2 to 6 set; `pshufb` wants bit 7 for that.
            let past = e.bin(BinOp::And, b, Value::Imm(0x7C7C_7C7C));
            let past = e.bin(BinOp::Add, past, Value::Imm(0x7C7C_7C7C));
            let past = e.bin(BinOp::And, past, Value::Imm(0x8080_8080));
            let index = e.bin(BinOp::Or, b, past);
            e.shuffle([a, Value::Imm(0)], [index, Value::Imm(0)])[0]
        }
        "xperm4" => {
            let (even, odd) = e.nibbles(a);
            let zero = Value::Imm(0);
            let args = vec![even, zero, zero, zero, odd, zero, zero, zero];
            let table = e.simd(SimdOp::UnpackLo, 8, args);
            let (low, high) = e.nibbles(b);
            let picked = e.shuffle([table[0], table[1]], [low, high]);
            e.mix(&[(l, picked[0], 0), (l, picked[1], 4)])
        }
        "brev8" => e.swaps(a, &[(0x0F0F_0F0F, 4), (0x3333_3333, 2), (0x5555_5555, 1)]),
        "zip" => e.swaps(
            a,
            &[
                (0x0000_FF00, 8),
                (0x00F0_00F0, 4),
                (0x0C0C_0C0C, 2),
                (0x2222_2222, 1),
            ],
        ),
        "unzip" => e.swaps(
            a,
            &[
                (0x2222_2222, 1),
                (0x0C0C_0C0C, 2),
                (0x00F0_00F0, 4),
                (0x0000_FF00, 8),
            ],
        ),
        "sha256sig0" => {
            let turned = e.turns(a, &[25, 14]);
            e.mix(&[(l, turned, 0), (r, a, 3)])
        }
        "sha256sig1" => {
            let turned = e.turns(a, &[15, 13]);
            e.mix(&[(l, turned, 0), (r, a, 10)])
        }
        "sha256sum0" => e.turns(a, &[30, 19, 10]),
        "sha256sum1" => e.turns(a, &[26, 21, 7]),
        "sm3p0" => e.turns(a, &[0, 9, 17]),
        "sm3p1" => e.turns(a, &[0, 15, 23]),
        "sha512sig0h" => e.mix(&[(r, a, 1), (r, a, 7), (r, a, 8), (l, b, 31), (l, b, 24)]),
        "sha512sig0l" => e.mix(&[
            (r, a, 1),
            (r, a, 7),
            (r, a, 8),
            (l, b, 31),
            (l, b, 25),
            (l, b, 24),
        ]),
        "sha512sig1h" => e.mix(&[(l, a, 3), (r, a, 6), (r, a, 19), (r, b, 29), (l, b, 13)]),
        "sha512sig1l" => e.mix(&[
            (l, a, 3),
            (r, a, 6),
            (r, a, 19),
            (r, b, 29),
            (l, b, 26),
            (l, b, 13),
        ]),
        "sha512sum0r" => e.mix(&[
            (l, a, 25),
            (l, a, 30),
            (r, a, 28),
            (r, b, 7),
            (r, b, 2),
            (l, b, 4),
        ]),
        "sha512sum1r" => e.mix(&[
            (l, a, 23),
            (r, a, 14),
            (r, a, 18),
            (r, b, 9),
            (l, b, 18),
            (l, b, 14),
        ]),
        _ => {
            let shift = 8 * ctx.imm(ops, 3, 0, 3)? as u32;
            let byte = e.bin(BinOp::Srl, b, Value::Imm(shift));
            let byte = e.bin(BinOp::And, byte, Value::Imm(0xFF));
            let word = if mnemonic.starts_with("sm4") {
                e.sm4(byte, mnemonic == "sm4ks")
            } else {
                e.aes(byte, mnemonic.contains("32d"), mnemonic.ends_with("mi"))
            };
            let turned = e.turns(word, &[shift]);
            e.bin(BinOp::Xor, a, turned)
        }
    };
    e.set(rd, result);
    e.done().map(Some)
}

impl Emit {
    fn simd(&mut self, op: SimdOp, bits: u8, args: Vec<Value>) -> [Value; 4] {
        let dst: Vec<_> = (0..4).map(|_| self.temp()).collect();
        let words = [dst[0], dst[1], dst[2], dst[3]].map(Value::Reg);
        self.ops.push(Op::Simd {
            op,
            bits,
            dst,
            args,
        });
        words
    }

    fn shuffle(&mut self, table: [Value; 2], index: [Value; 2]) -> [Value; 4] {
        let zero = Value::Imm(0);
        let args = [table, [zero; 2], index, [zero; 2]].concat();
        self.simd(SimdOp::ShuffleBytes, 8, args)
    }

    // The xor of shifted words.
    fn mix(&mut self, terms: &[(BinOp, Value, u32)]) -> Value {
        let mut all = None;
        for &(op, word, by) in terms {
            let word = match by {
                0 => word,
                _ => self.bin(op, word, Value::Imm(by)),
            };
            all = Some(match all {
                Some(all) => self.bin(BinOp::Xor, all, word),
                None => word,
            });
        }
        all.unwrap_or(Value::Imm(0))
    }

    // The xor of `x` rotated left by each count.
    fn turns(&mut self, x: Value, counts: &[u32]) -> Value {
        let terms: Vec<_> = (counts.iter())
            .map(|&n| match n {
                0 => (BinOp::Sll, x, 0),
                n => (BinOp::Sll, self.rotate(true, x, Value::Imm(n)), 0),
            })
            .collect();
        self.mix(&terms)
    }

    // Each step swaps the bits under `mask` with those `by` above them.
    fn swaps(&mut self, mut x: Value, steps: &[(u32, u32)]) -> Value {
        for &(mask, by) in steps {
            let above = self.bin(BinOp::Srl, x, Value::Imm(by));
            let differ = self.bin(BinOp::Xor, x, above);
            let differ = self.bin(BinOp::And, differ, Value::Imm(mask));
            let up = self.bin(BinOp::Sll, differ, Value::Imm(by));
            x = self.mix(&[
                (BinOp::Sll, x, 0),
                (BinOp::Sll, differ, 0),
                (BinOp::Sll, up, 0),
            ]);
        }
        x
    }

    fn nibbles(&mut self, x: Value) -> (Value, Value) {
        let mask = Value::Imm(0x0F0F_0F0F);
        let even = self.bin(BinOp::And, x, mask);
        let odd = self.bin(BinOp::Srl, x, Value::Imm(4));
        (even, self.bin(BinOp::And, odd, mask))
    }

    fn aes(&mut self, byte: Value, decrypt: bool, mix: bool) -> Value {
        let zero = Value::Imm(0);
        let last = if decrypt {
            SimdOp::AesDecLast
        } else {
            SimdOp::AesEncLast
        };
        let mut state = vec![zero; 8];
        state[0] = byte;
        let out = self.simd(last, 8, state)[0];
        let out = self.bin(BinOp::And, out, Value::Imm(0xFF));
        if !mix {
            return out;
        }
        let columns = if decrypt {
            SimdOp::AesImc
        } else {
            SimdOp::AesMc
        };
        self.simd(columns, 8, vec![out, zero, zero, zero])[0]
    }

    // One round of the cipher on the byte alone, without what the three zero bytes add.
    fn sm4(&mut self, byte: Value, key: bool) -> Value {
        let (op, turns): (_, &[u32]) = if key {
            (SimdOp::Sm4EKey, &[0, 13, 23])
        } else {
            (SimdOp::Sm4E, &[0, 2, 10, 18, 24])
        };
        let zeros = SM4_ZERO * 0x01_0101;
        let extra = turns.iter().fold(0, |x, &n| x ^ zeros.rotate_left(n));
        let top = self.bin(BinOp::Sll, byte, Value::Imm(24));
        let mut args = vec![Value::Imm(0); 8];
        args[1] = top;
        let out = self.simd(op, 32, args)[0];
        let out = self.bin(BinOp::Xor, out, Value::Imm(extra));
        self.bin(BinOp::Bswap, out, Value::Imm(0))
    }
}
