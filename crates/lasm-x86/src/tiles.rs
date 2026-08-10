use lasm_ir::{BinOp, Diagnostic, Op, Reg, Value};

use crate::lower::{Instr, Lowerer};
use crate::parser::{Mem, Operand, RegRef};

/// AMX's tiles, which only the runtime keeps.
pub const TMM: u16 = 1020;

const OTHERS: [&str; 7] = [
    "ldtilecfg",
    "sttilecfg",
    "tileloadd",
    "tileloaddt1",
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
        _ => return None,
    })
}

pub fn handles(name: &str) -> bool {
    OTHERS.contains(&name) || product(name).is_some()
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
                let call = if store { "tile_store" } else { "tile_load" };
                self.tile_call(call, vec![tile, at, stride]);
            }
        }
        Ok(())
    }
}
