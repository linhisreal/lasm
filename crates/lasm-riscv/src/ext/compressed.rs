use lasm_ir::Diagnostic;

use crate::parser::{Instruction, Item, ItemKind, Operand};

const COMPRESSED_TWO_ADDRESS: &[&str] = &[
    "addi", "slli", "srli", "srai", "andi", "add", "sub", "xor", "or", "and", "mul",
];

pub(crate) fn expand_compressed(item: &Item) -> Result<Item, Diagnostic> {
    let ItemKind::Instr(Instruction {
        mnemonic, operands, ..
    }) = &item.kind
    else {
        return Ok(item.clone());
    };
    let Some(name) = mnemonic.strip_prefix("c.") else {
        return Ok(item.clone());
    };
    if name.starts_with("mop.") || name.starts_with("ntl.") || name.starts_with("ssp") {
        return Ok(item.clone());
    }
    let unknown = || {
        Diagnostic::new(
            item.line,
            item.col,
            format!("unknown instruction `{mnemonic}`"),
        )
    };
    let mut cols = item.operand_cols.clone();
    let (base, operands) = match name {
        "nop" | "ebreak" | "j" | "jal" | "jr" | "jalr" | "beqz" | "bnez" | "li" | "lui" | "mv"
        | "lw" | "sw" | "lbu" | "lhu" | "lh" | "sb" | "sh" | "flw" | "fsw" | "fld" | "fsd" => {
            (name.to_string(), operands.clone())
        }
        "lwsp" | "swsp" | "flwsp" | "fswsp" | "fldsp" | "fsdsp" => {
            (name.trim_end_matches("sp").to_string(), operands.clone())
        }
        "addi16sp" | "addi4spn" => {
            let mut ops = operands.clone();
            if name == "addi16sp" {
                ops.insert(0, Operand::Reg(2));
                cols.insert(0, cols.first().copied().unwrap_or(item.col));
            }
            ("addi".to_string(), ops)
        }
        "not" | "zext.b" | "sext.b" | "zext.h" | "sext.h" if operands.len() == 1 => {
            cols.insert(0, cols[0]);
            (
                name.to_string(),
                vec![operands[0].clone(), operands[0].clone()],
            )
        }
        _ if COMPRESSED_TWO_ADDRESS.contains(&name) && operands.len() == 2 => {
            let mut ops = operands.clone();
            ops.insert(0, ops[0].clone());
            cols.insert(0, cols[0]);
            (name.to_string(), ops)
        }
        _ => return Err(unknown()),
    };
    Ok(Item {
        line: item.line,
        col: item.col,
        kind: ItemKind::Instr(Instruction {
            mnemonic: base,
            operands,
            compressed: true,
        }),
        operand_cols: cols,
    })
}
