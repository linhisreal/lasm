use lasm_ir::{BinOp, Diagnostic, Op, Reg, Value};

use super::width;
use crate::lower::{Instr, Lowerer, is_vector, vector_slot};
use crate::parser::Operand;

impl Lowerer<'_> {
    pub(crate) fn shuffle(
        &mut self,
        instr: &Instr,
        name: &str,
        vex: bool,
    ) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        let mnemonic = instr.mnemonic;
        let size = width(ops);
        let halves = size as usize / 16;
        type Half<'a> = &'a dyn Fn(usize, &[Value], &[Value]) -> [Value; 4];
        let per_half = |d: &[Value], s: &[Value], f: Half| {
            (0..halves)
                .flat_map(|h| f(h, &d[4 * h..4 * h + 4], &s[4 * h..4 * h + 4]))
                .collect::<Vec<Value>>()
        };
        match name {
            "pshufd" | "permilps" | "permilpd" | "movddup" | "movshdup" | "movsldup" => {
                let imm = matches!(name, "pshufd" | "permilps" | "permilpd");
                let (dst, src, imm_op) = self.unary(instr, imm)?;
                let dst = self.vector_dst(dst, mnemonic)?;
                let n = if imm { self.imm(imm_op, 2)? } else { 0 };
                let s = if name == "movddup" && size == 16 && !is_vector(src) {
                    let mut low = self.read(src, 8)?;
                    low.resize(4, Value::Imm(0));
                    low
                } else {
                    self.read(src, size)?
                };
                let pick = |i: usize| (n >> (2 * i)) & 3;
                let words = per_half(&s, &s, &|h, _, s| match name {
                    "pshufd" | "permilps" => [s[pick(0)], s[pick(1)], s[pick(2)], s[pick(3)]],
                    "permilpd" => {
                        let (x, y) = ((n >> (2 * h)) & 1, (n >> (2 * h + 1)) & 1);
                        [s[2 * x], s[2 * x + 1], s[2 * y], s[2 * y + 1]]
                    }
                    "movddup" => [s[0], s[1], s[0], s[1]],
                    "movshdup" => [s[1], s[1], s[3], s[3]],
                    _ => [s[0], s[0], s[2], s[2]],
                });
                self.finish(dst, &words, vex);
            }
            "permpd" | "permq" => {
                let (dst, src, imm_op) = self.unary(instr, true)?;
                let dst = self.vector_dst(dst, mnemonic)?;
                let n = self.imm(imm_op, 2)?;
                let s = self.read(src, 32)?;
                let words: Vec<Value> = (0..4)
                    .flat_map(|i| {
                        let e = (n >> (2 * i)) & 3;
                        [s[2 * e], s[2 * e + 1]]
                    })
                    .collect();
                self.finish(dst, &words, vex);
            }
            "broadcastss" | "broadcastsd" | "broadcastf128" | "broadcasti128" => {
                let (dst, src, _) = self.unary(instr, false)?;
                let dst = self.vector_dst(dst, mnemonic)?;
                let unit = match name {
                    "broadcastss" => 1,
                    "broadcastsd" => 2,
                    _ => 4,
                };
                let s = self.read(src, 4 * unit as u8)?;
                let words: Vec<Value> = (0..dst.size as usize / 4).map(|i| s[i % unit]).collect();
                self.finish(dst, &words, vex);
            }
            "extractf128" | "extracti128" => {
                let (dst, src, imm_op) = self.unary(instr, true)?;
                let n = self.imm(imm_op, 2)? & 1;
                let s = self.read(src, 32)?;
                self.store_vector(dst, &s[4 * n..4 * n + 4], true)?;
            }
            "maskmovps" | "maskmovpd" | "pmaskmovd" | "pmaskmovq" => {
                self.masked_move(instr, name)?;
            }
            "maskmovdqu" => self.masked_bytes(instr)?,
            _ if name.contains("gather") => self.gather(instr, name)?,
            "insertf128" | "inserti128" => {
                let (dst, a, b, imm_op) = self.binary(instr, true, true)?;
                let n = self.imm(imm_op, 3)? & 1;
                let mut words = self.read(a, 32)?;
                let b = self.read(b, 16)?;
                words[4 * n..4 * n + 4].copy_from_slice(&b);
                self.finish(dst, &words, true);
            }
            "perm2f128" | "perm2i128" => {
                let (dst, a, b, imm_op) = self.binary(instr, true, true)?;
                let n = self.imm(imm_op, 3)?;
                let a = self.read(a, 32)?;
                let b = self.read(b, 32)?;
                let sources = [&a[..4], &a[4..], &b[..4], &b[4..]];
                let words: Vec<Value> = (0..2)
                    .flat_map(|h| {
                        let sel = n >> (4 * h);
                        if sel & 8 != 0 {
                            vec![Value::Imm(0); 4]
                        } else {
                            sources[sel & 3].to_vec()
                        }
                    })
                    .collect();
                self.finish(dst, &words, true);
            }
            "movlps" | "movlpd" | "movhps" | "movhpd" => {
                let high = matches!(name, "movhps" | "movhpd");
                if let [dst @ Operand::Mem(_), src] = ops {
                    let s = self.read(src, 16)?;
                    let half = if high { &s[2..] } else { &s[..2] };
                    return self.write(dst, 8, half);
                }
                let (dst, a, b, _) = self.binary(instr, vex, false)?;
                // A symbol's entry in the address table reads as its address.
                let in_table = matches!(b, Operand::Imm(e) if e.sym.is_some());
                if !matches!(b, Operand::Mem(_)) && !in_table {
                    return Err(self.error(format!("`{mnemonic}` needs a memory operand")));
                }
                let d = self.read(a, 16)?;
                let s = self.read(b, 8)?;
                let words = if high {
                    [d[0], d[1], s[0], s[1]]
                } else {
                    [s[0], s[1], d[2], d[3]]
                };
                self.finish(dst, &words, vex);
            }
            "movlhps" | "movhlps" | "unpcklpd" | "unpckhpd" | "unpcklps" | "unpckhps"
            | "shufps" | "shufpd" => {
                let imm = matches!(name, "shufps" | "shufpd");
                let (dst, a, b, imm_op) = self.binary(instr, vex, imm)?;
                let n = if imm {
                    self.imm(imm_op, ops.len() - 1)?
                } else {
                    0
                };
                let d = self.read(a, size)?;
                let s = self.read(b, size)?;
                let pick = |i: usize| (n >> (2 * i)) & 3;
                let words = per_half(&d, &s, &|h, d, s| match name {
                    "unpcklpd" | "movlhps" => [d[0], d[1], s[0], s[1]],
                    "unpckhpd" => [d[2], d[3], s[2], s[3]],
                    "unpcklps" => [d[0], s[0], d[1], s[1]],
                    "unpckhps" => [d[2], s[2], d[3], s[3]],
                    "movhlps" => [s[2], s[3], d[2], d[3]],
                    "shufps" => [d[pick(0)], d[pick(1)], s[pick(2)], s[pick(3)]],
                    _ => {
                        let (x, y) = (2 * ((n >> (2 * h)) & 1), 2 * ((n >> (2 * h + 1)) & 1));
                        [d[x], d[x + 1], s[y], s[y + 1]]
                    }
                });
                self.finish(dst, &words, vex);
            }
            _ => {
                let (op, invert) = match name {
                    "andpd" | "andps" | "pand" => (BinOp::And, false),
                    "andnpd" | "andnps" | "pandn" => (BinOp::And, true),
                    "orpd" | "orps" | "por" => (BinOp::Or, false),
                    _ => (BinOp::Xor, false),
                };
                let (dst, a, b, _) = self.binary(instr, vex, false)?;
                let a = self.read(a, size)?;
                let b = self.read(b, size)?;
                for (i, (&x, &y)) in a.iter().zip(&b).enumerate() {
                    let x = if invert {
                        self.bin(BinOp::Xor, x, Value::Imm(u32::MAX))
                    } else {
                        x
                    };
                    self.push(Op::Bin {
                        op,
                        dst: Reg(vector_slot(dst, i as u8)),
                        a: x,
                        b: y,
                    });
                }
                self.finish_upper(dst, size, vex);
            }
        }
        Ok(())
    }
}
