use lasm_ir::{BinOp, Diagnostic, Value};

use super::{ZERO, names};
use crate::lower::{Instr, Lowerer, is_vector, reg};
use crate::parser::{Operand, RegRef, SCRATCH, is_mask};
use crate::sse::width;

const ALL: (Value, Value) = (Value::Imm(u32::MAX), Value::Imm(u32::MAX));

/// How many words a name like `inserti32x8` moves at once.
fn group(name: &str) -> Option<usize> {
    let (rest, count) = name.rsplit_once('x')?;
    let count: usize = count.parse().ok()?;
    Some(if rest.ends_with("64") {
        2 * count
    } else {
        count
    })
}

impl Lowerer<'_> {
    /// Moves between lanes. False if `name` isn't one.
    pub(super) fn rearrange(&mut self, instr: &Instr, name: &str) -> Result<bool, Diagnostic> {
        let ops = instr.operands;
        let bits = names::masked(name) as usize;
        if let Some(kinds) = names::narrow(name) {
            self.narrow_lanes(instr, kinds)?;
            return Ok(true);
        }
        if name == "cvtne2ps2bf16" {
            self.narrow_two(instr)?;
            return Ok(true);
        }
        let known = [
            "shuff32x4",
            "shuff64x2",
            "shufi32x4",
            "shufi64x2",
            "alignd",
            "alignq",
            "psraq",
            "dbpsadbw",
            "permb",
            "permw",
            "pconflictd",
            "pconflictq",
        ]
        .contains(&name)
            || (group(name).is_some()
                && ["extract", "insert", "broadcast"]
                    .iter()
                    .any(|p| name.starts_with(p)))
            || name.starts_with("permi2")
            || name.starts_with("permt2")
            || name.starts_with("pmovm2")
            || name.starts_with("pbroadcastm")
            || (matches!(name, "permd" | "permps" | "permq" | "permpd") && width(ops) >= 32);
        if !known {
            return Ok(false);
        }
        if !matches!(ops[0], Operand::Reg(_)) {
            return Err(self.error_at(0, "the destination must be a register"));
        }
        let dst = self.vector_dst(&ops[0], instr.mnemonic)?;
        let count = dst.size as usize / 4;
        let words = match name {
            "shuff32x4" | "shuff64x2" | "shufi32x4" | "shufi64x2" => {
                self.expect_operands(ops, &[4])?;
                let imm = self.imm(ops.last(), 3)?;
                let a = self.read(&ops[1], dst.size)?;
                let b = self.read(&ops[2], dst.size)?;
                let lanes = count / 4;
                (0..lanes)
                    .flat_map(|h| {
                        let from = if h < lanes / 2 { &a } else { &b };
                        let pick = if lanes == 2 {
                            imm >> h & 1
                        } else {
                            imm >> (2 * h) & 3
                        };
                        from[4 * pick..4 * pick + 4].to_vec()
                    })
                    .collect()
            }
            "alignd" | "alignq" => {
                self.expect_operands(ops, &[4])?;
                let unit = bits / 32;
                let by = self.imm(ops.last(), 3)? % (count / unit) * unit;
                let a = self.read(&ops[1], dst.size)?;
                let b = self.read(&ops[2], dst.size)?;
                [b, a].concat()[by..by + count].to_vec()
            }
            _ if name.starts_with("extract") => {
                self.expect_operands(ops, &[3])?;
                let words = group(name).unwrap_or(4);
                let src = width(&ops[1..2]);
                let a = self.read(&ops[1], src)?;
                let at = self.imm(ops.last(), 2)? % (a.len() / words) * words;
                a[at..at + words].to_vec()
            }
            _ if name.starts_with("insert") => {
                self.expect_operands(ops, &[4])?;
                let words = group(name).unwrap_or(4);
                let mut a = self.read(&ops[1], dst.size)?;
                let b = self.read(&ops[2], 4 * words as u8)?;
                let at = self.imm(ops.last(), 3)? % (count / words) * words;
                a[at..at + words].copy_from_slice(&b[..words]);
                a
            }
            _ if name.starts_with("pbroadcastm") => {
                self.expect_operands(ops, &[2])?;
                let k = self.mask_source(&ops[1])?;
                let quads = name.ends_with('q');
                let keep = if quads { 0xFF } else { 0xFFFF };
                let word = self.bin(BinOp::And, k.low(), Value::Imm(keep));
                (0..count)
                    .map(|i| if quads && i % 2 == 1 { ZERO } else { word })
                    .collect()
            }
            _ if name.starts_with("broadcast") => {
                self.expect_operands(ops, &[2])?;
                let words = group(name).unwrap_or(4);
                let a = self.read(
                    &ops[1],
                    if is_vector(&ops[1]) {
                        16
                    } else {
                        4 * words as u8
                    },
                )?;
                (0..count).map(|i| a[i % words]).collect()
            }
            _ if name.starts_with("pmovm2") => {
                self.expect_operands(ops, &[2])?;
                let k = self.mask_source(&ops[1])?;
                let ones = vec![Value::Imm(u32::MAX); count];
                self.choose(k, bits as u8, &ones, &vec![ZERO; count])
            }
            "psraq" => {
                self.expect_operands(ops, &[3])?;
                self.evex.quiet_faults = matches!(ops[2], Operand::Imm(_));
                let a = self.read(&ops[1], dst.size)?;
                let by = match &ops[2] {
                    Operand::Imm(_) => {
                        vec![Value::Imm(self.imm(ops.last(), 2)? as u32 & 0xFF), ZERO]
                    }
                    other => {
                        let mut by = self.read(other, 16)?;
                        by.truncate(2);
                        by
                    }
                };
                let args = [&[Value::Imm(count as u32 / 2)][..], &by, &a].concat();
                self.vector_call("sarall64", count, args, false)
            }
            "dbpsadbw" => {
                self.expect_operands(ops, &[4])?;
                let imm = self.imm(ops.last(), 3)? as u32;
                let a = self.read(&ops[1], dst.size)?;
                let b = self.read(&ops[2], dst.size)?;
                self.lane_call("sad", count / 4, false, Some(imm), &[&a, &b], count)
            }
            "pconflictd" | "pconflictq" => {
                self.expect_operands(ops, &[2])?;
                let a = self.read(&ops[1], dst.size)?;
                let f = format!("conflict{bits}");
                self.lane_call(&f, 32 * count / bits, false, None, &[&a], count)
            }
            "permq" | "permpd" if matches!(ops.last(), Some(Operand::Imm(_))) => {
                self.expect_operands(ops, &[3])?;
                let imm = self.imm(ops.last(), 2)?;
                let a = self.read(&ops[1], dst.size)?;
                (0..count)
                    .map(|i| a[i / 8 * 8 + 2 * (imm >> (i / 2 % 4 * 2) & 3) + i % 2])
                    .collect()
            }
            _ => {
                self.expect_operands(ops, &[3])?;
                let one = self.read(&ops[1], dst.size)?;
                let two = self.read(&ops[2], dst.size)?;
                let old = match (
                    name.starts_with("permi2") || name.starts_with("permt2"),
                    ops,
                ) {
                    (true, [Operand::Reg(r), ..]) => self.read_reg(*r, dst.size),
                    _ => Vec::new(),
                };
                let (index, table) = if name.starts_with("permi2") {
                    (old, [one, two].concat())
                } else if name.starts_with("permt2") {
                    (one, [old, two].concat())
                } else {
                    (one, two)
                };
                let f = format!("permute{bits}");
                let lanes = 32 * count / bits;
                self.lane_call(&f, lanes, false, None, &[&index, &table], count)
            }
        };
        self.finish(dst, &words, true);
        Ok(true)
    }

    fn mask_source(&self, op: &Operand) -> Result<RegRef, Diagnostic> {
        match op {
            Operand::Reg(r) if is_mask(*r) => Ok(*r),
            _ => Err(self.error_at(1, "expected a mask register")),
        }
    }

    pub(super) fn masked_store(&mut self, instr: &Instr, bits: u8) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        self.expect_operands(ops, &[2])?;
        let size = width(&ops[1..]);
        let words = self.read_source(&ops[1], size)?;
        self.store(&ops[0], bits, &words, size)
    }

    fn read_source(&mut self, op: &Operand, size: u8) -> Result<Vec<Value>, Diagnostic> {
        match op {
            Operand::Reg(r) if r.size >= 16 => Ok(self.read_reg(*r, size)),
            _ => Err(self.error_at(1, "expected a vector register")),
        }
    }

    fn store(
        &mut self,
        dst: &Operand,
        bits: u8,
        words: &[Value],
        bytes: u8,
    ) -> Result<(), Diagnostic> {
        let Operand::Mem(mem) = dst else {
            unreachable!("a store's destination")
        };
        let Some(k) = self.evex.decor.mask else {
            return self.write(dst, bytes, words);
        };
        let at = self.address(mem)?;
        self.store_lanes(at, bits, (k.low(), k.high()), words, bytes);
        Ok(())
    }

    /// Runs the form that writes a register, then stores what it wrote.
    pub(super) fn narrow_to_memory(
        &mut self,
        instr: &Instr,
        name: &str,
        bits: u8,
    ) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        let size = width(&ops[1..]);
        let bytes = match (names::narrow(name), group(name)) {
            (Some((from, to, _)), _) => size / (from / to),
            (_, Some(words)) => 4 * words as u8,
            _ => size / 2,
        };
        let scratch = RegRef {
            slot: SCRATCH,
            size: bytes.max(16),
            high8: false,
        };
        let mut operands = ops.to_vec();
        operands[0] = Operand::Reg(scratch);
        self.unmasked(
            &Instr {
                operands: &operands,
                ..*instr
            },
            name,
            None,
        )?;
        let words = self.read_reg(scratch, scratch.size);
        let words = &words[..(bytes as usize).div_ceil(4)];
        // These check all the memory they name, even for lanes that are off.
        if let (true, Some(mask)) = (name.starts_with("extract"), self.evex.decor.mask) {
            self.evex.quiet_faults = false;
            let old = self.read(&ops[0], bytes)?;
            let merged = self.choose(mask, bits, words, &old);
            return self.write(&ops[0], bytes, &merged);
        }
        self.store(&ops[0], bits, words, bytes)
    }

    /// `vpcompressd` and `vpexpandd`: elements move past the ones that are off.
    pub(super) fn compact(
        &mut self,
        instr: &Instr,
        name: &str,
        bits: u8,
    ) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        self.expect_operands(ops, &[2])?;
        let k = match self.evex.decor.mask {
            Some(k) => (k.low(), k.high()),
            None => ALL,
        };
        let compress = name.contains("compress");
        let size = width(ops);
        let count = size as usize / 4;
        let lanes = Value::Imm(8 * size as u32 / bits as u32);
        let element = Value::Imm(bits as u32);
        if let (true, Operand::Mem(mem)) = (compress, &ops[0]) {
            let words = self.read_source(&ops[1], size)?;
            let (base, offset) = self.address(mem)?;
            let head = [
                Value::Reg(base),
                Value::Imm(offset as u32),
                element,
                k.0,
                k.1,
                lanes,
            ];
            self.vector_call("compressStore", 0, [&head[..], &words].concat(), false);
            return Ok(());
        }
        let dst = self.vector_dst(&ops[0], instr.mnemonic)?;
        let old = if self.evex.decor.zero {
            vec![ZERO; count]
        } else {
            self.read_reg(dst, size)
        };
        let words = if let Operand::Mem(mem) = &ops[1] {
            let (base, offset) = self.address(mem)?;
            let head = [
                Value::Reg(base),
                Value::Imm(offset as u32),
                element,
                k.0,
                k.1,
                lanes,
            ];
            self.vector_call("expandLoad", count, [&head[..], &old].concat(), false)
        } else {
            let a = self.read_source(&ops[1], size)?;
            let f = if compress { "compress" } else { "expand" };
            let head = [element, k.0, k.1, lanes];
            self.vector_call(f, count, [&head[..], &a, &old].concat(), false)
        };
        self.finish(dst, &words, true);
        Ok(())
    }

    pub(super) fn scatter_gather(&mut self, instr: &Instr, name: &str) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        self.expect_operands(ops, &[2])?;
        let gather = name.contains("gather");
        let (data, mem) = if gather {
            (&ops[0], &ops[1])
        } else {
            (&ops[1], &ops[0])
        };
        let (Operand::Reg(data), Operand::Mem(mem), Some(k)) = (data, mem, self.evex.decor.mask)
        else {
            return Err(self.error(format!(
                "`{}` takes a register, a vector-indexed address and a mask",
                instr.mnemonic
            )));
        };
        let Some(index) = mem
            .index
            .filter(|i| i.size >= 16 && !mem.rip && mem.segment.is_none())
        else {
            return Err(self.error("a gather or scatter needs a vector index"));
        };
        if gather && data.slot == index.slot {
            return Err(self.error("a gather's destination and index registers must differ"));
        }
        let kind = name.rsplit_once("er").map_or(name, |(_, kind)| kind);
        let ix = if kind.starts_with('q') { 2 } else { 1 };
        let w = if matches!(&kind[1..], "pd" | "q") {
            2
        } else {
            1
        };
        let lanes = (data.size as usize / 4 / w).min(index.size as usize / 4 / ix);
        let indices = self.read_reg(index, index.size);
        let words = self.read_reg(*data, data.size);
        let disp = self.value(&mem.disp)?;
        let base = match mem.base {
            Some(base) => [reg(base.slot), reg(base.slot + 1)],
            None => [ZERO; 2],
        };
        let base = self.add(
            &base,
            &[Value::Imm(disp as u32), Value::Imm((disp >> 32) as u32)],
        );
        let checked = if self.check_addresses { self.pc() } else { 0 };
        let head = [
            base[0],
            base[1],
            Value::Imm(mem.scale as u32),
            Value::Imm(32 * ix as u32),
            Value::Imm(32 * w as u32),
            Value::Imm(lanes as u32),
            k.low(),
            k.high(),
            Value::Imm(checked),
        ];
        let args = [&head[..], &indices[..lanes * ix], &words[..lanes * w]].concat();
        if gather {
            let mut words = self.vector_call("gather", lanes * w, args, false);
            words.resize(words.len().max(4), ZERO);
            self.finish(*data, &words, true);
        } else {
            self.vector_call("scatter", 0, args, false);
        }
        self.write_mask(&Operand::Reg(k), [ZERO; 2])
    }
}
