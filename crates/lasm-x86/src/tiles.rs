use lasm_ir::{BinOp, Diagnostic, Op, Reg, Value};

use crate::lower::{Instr, Lowerer};
use crate::parser::{Mem, Operand, RegRef};

/// AMX's tiles, which only the runtime keeps.
pub const TMM: u16 = 1020;

const OTHERS: [&str; 11] = [
    "ldtilecfg",
    "sttilecfg",
    "tileloadd",
    "tileloaddt1",
    "tileloaddrs",
    "tileloaddrst1",
    "ttransposed",
    "tconjtfp16",
    "tilestored",
    "tilerelease",
    "tilezero",
];

// The runtime's names for the multiplications.
fn product(name: &str) -> Option<&'static str> {
    Some(match name {
        "tdpbssd" => "tile_bssd",
        "tdpbsud" => "tile_bsud",
        "tdpbusd" => "tile_busd",
        "tdpbuud" => "tile_buud",
        "tdpbf16ps" => "tile_bf16ps",
        "tdpfp16ps" => "tile_fp16ps",
        "tcmmimfp16ps" => "tile_imfp16ps",
        "tcmmrlfp16ps" => "tile_rlfp16ps",
        "tdpbf8ps" => "tile_bf8ps",
        "tdpbhf8ps" => "tile_bhf8ps",
        "tdphbf8ps" => "tile_hbf8ps",
        "tdphf8ps" => "tile_hf8ps",
        "tmmultf32ps" => "tile_tf32ps",
        "ttdpbf16ps" => "tile_turned_bf16ps",
        "ttdpfp16ps" => "tile_turned_fp16ps",
        "ttcmmimfp16ps" => "tile_turned_imfp16ps",
        "ttcmmrlfp16ps" => "tile_turned_rlfp16ps",
        "tconjtcmmimfp16ps" => "tile_turned_conjimfp16ps",
        "ttmmultf32ps" => "tile_turned_tf32ps",
        _ => return None,
    })
}

// The runtime's names for what gives a zmm register a row.
fn row(name: &str) -> Option<&'static str> {
    Some(match name {
        "tilemovrow" => "tile_row",
        "tcvtrowd2ps" => "tile_row_d2ps",
        "tcvtrowps2bf16h" => "tile_row_ps2bf16h",
        "tcvtrowps2bf16l" => "tile_row_ps2bf16l",
        "tcvtrowps2phh" => "tile_row_ps2phh",
        "tcvtrowps2phl" => "tile_row_ps2phl",
        _ => return None,
    })
}

// `t2rpntlvwz1rs`: whether the last row is zeros. The ends are hints about the caches.
fn pair(name: &str) -> Option<bool> {
    let rest = name.strip_prefix("t2rpntlvwz")?;
    let (last, hint) = rest.split_at_checked(1)?;
    let known = matches!(last, "0" | "1") && matches!(hint, "" | "t1" | "rs" | "rst1");
    known.then_some(last == "1")
}

pub fn handles(name: &str) -> bool {
    OTHERS.contains(&name) || product(name).is_some() || row(name).is_some() || pair(name).is_some()
}

pub fn register(name: &str) -> Option<RegRef> {
    let n: u16 = name.strip_prefix("tmm")?.parse().ok().filter(|n| *n < 8)?;
    Some(RegRef {
        slot: TMM + n,
        size: 8,
        high8: false,
    })
}

pub fn is_tile(operand: &Operand) -> bool {
    matches!(operand, Operand::Reg(r) if r.slot >= TMM)
}

impl Lowerer<'_> {
    fn tile_call(&mut self, name: &str, args: Vec<Value>) {
        self.push(Op::Vector {
            name: name.to_string(),
            dst: Vec::new(),
            args,
        });
    }

    fn tile(&self, instr: &Instr, index: usize) -> Result<Value, Diagnostic> {
        match &instr.operands[index] {
            Operand::Reg(r) if r.slot >= TMM => Ok(Value::Imm(u32::from(r.slot - TMM))),
            _ => Err(self.error_at(index, "expected a tile register, tmm0 to tmm7")),
        }
    }

    // The address of `mem` without its index, as one word.
    fn tile_address(&mut self, mem: &Mem) -> Result<Value, Diagnostic> {
        let mem = Mem {
            index: None,
            ..mem.clone()
        };
        let (base, offset) = self.address(&mem)?;
        Ok(self.bin(BinOp::Add, Value::Reg(base), Value::Imm(offset as u32)))
    }

    pub fn tiles(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let (name, ops) = (instr.mnemonic, instr.operands);
        if let Some(call) = product(name) {
            self.expect_operands(ops, &[3])?;
            let args = (0..3)
                .map(|i| self.tile(instr, i))
                .collect::<Result<Vec<_>, _>>()?;
            if args[0] == args[1] || args[0] == args[2] || args[1] == args[2] {
                return Err(self.error(format!("`{name}` needs three different tiles")));
            }
            self.tile_call(call, args);
            return Ok(());
        }
        if let Some(call) = row(name) {
            return self.tile_row(instr, call);
        }
        if !handles(name) {
            return Err(self.error(format!("`{name}` doesn't take tile registers")));
        }
        let memory = |at: usize| match ops.get(at) {
            Some(Operand::Mem(mem)) => Ok(mem),
            _ => Err(self.error_at(at, format!("`{name}` needs a memory operand here"))),
        };
        match name {
            "tilerelease" => {
                self.expect_operands(ops, &[0])?;
                self.tile_call("tile_release", vec![]);
            }
            "ttransposed" | "tconjtfp16" => {
                self.expect_operands(ops, &[2])?;
                let (to, from) = (self.tile(instr, 0)?, self.tile(instr, 1)?);
                let conjugate = Value::Imm((name == "tconjtfp16") as u32);
                self.tile_call("tile_turn", vec![to, from, conjugate]);
            }
            "tilezero" => {
                self.expect_operands(ops, &[1])?;
                let tile = self.tile(instr, 0)?;
                self.tile_call("tile_zero", vec![tile]);
            }
            "ldtilecfg" | "sttilecfg" => {
                self.expect_operands(ops, &[1])?;
                let mem = memory(0)?;
                let (base, offset) = self.address(mem)?;
                let at = self.bin(BinOp::Add, Value::Reg(base), Value::Imm(offset as u32));
                let call = if name == "ldtilecfg" {
                    "tile_configure"
                } else {
                    "tile_configuration"
                };
                self.tile_call(call, vec![at]);
            }
            _ => {
                self.expect_operands(ops, &[2])?;
                let store = name == "tilestored";
                let mem = memory(usize::from(!store))?;
                let tile = self.tile(instr, usize::from(store))?;
                if mem.rip {
                    return Err(self.error("a tile's rows need a base register for their address"));
                }
                // The index is how far apart the rows are.
                let stride = match mem.index {
                    Some(index) => self.bin(
                        BinOp::Sll,
                        Value::Reg(Reg(index.slot)),
                        Value::Imm(u32::from(mem.scale).trailing_zeros()),
                    ),
                    None => Value::Imm(0),
                };
                let at = self.tile_address(mem)?;
                if let Some(short) = pair(name) {
                    let args = vec![tile, at, stride, Value::Imm(short as u32)];
                    self.tile_call("tile_load_pair", args);
                    return Ok(());
                }
                let call = if store { "tile_store" } else { "tile_load" };
                self.tile_call(call, vec![tile, at, stride]);
            }
        }
        Ok(())
    }

    // The row is in the low half of a register and which 64 bytes of it in the high half, or in the
    // low six bits of an immediate and the two above.
    fn tile_row(&mut self, instr: &Instr, call: &str) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        self.expect_operands(ops, &[3])?;
        let dst = match &ops[0] {
            Operand::Reg(r) if r.size == 64 => *r,
            _ => return Err(self.error_at(0, "this operand must be a zmm register")),
        };
        let tile = self.tile(instr, 1)?;
        let which = match &ops[2] {
            Operand::Reg(r) if r.size == 4 => Value::Reg(Reg(r.slot)),
            Operand::Imm(_) => {
                let imm = self.imm(ops.get(2), 2)? as u32 & 0xFF;
                Value::Imm(imm & 63 | (imm >> 6) << 16)
            }
            _ => return Err(self.error_at(2, "this must be a 32-bit register or an immediate")),
        };
        let words: Vec<Reg> = (0..16).map(|_| self.temp()).collect();
        self.push(Op::Vector {
            name: call.to_string(),
            dst: words.clone(),
            args: vec![tile, which],
        });
        let words: Vec<Value> = words.into_iter().map(Value::Reg).collect();
        self.finish(dst, &words, true);
        Ok(())
    }
}
