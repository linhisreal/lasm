use lasm_ir::{BinOp, Cond, Value};

use super::{CONTROL, FFLAGS, FRM};
use crate::ext::Emit;

pub fn read_csr(e: &mut Emit, number: u32) -> Value {
    if number == 2 {
        let old = e.temp();
        e.set(old, Value::Reg(FRM));
        return Value::Reg(old);
    }
    let flags = e.riscv_flags(Value::Reg(FFLAGS));
    if number == 1 {
        return flags;
    }
    let frm = e.bin(BinOp::Sll, Value::Reg(FRM), Value::Imm(5));
    e.bin(BinOp::Or, frm, flags)
}

pub fn write_csr(e: &mut Emit, number: u32, new: Value) {
    if number != 2 {
        let low = e.bin(BinOp::And, new, Value::Imm(31));
        let x86 = e.x86_flags(low);
        e.set(FFLAGS, x86);
    }
    if number != 1 {
        let frm = if number == 3 {
            e.bin(BinOp::Srl, new, Value::Imm(5))
        } else {
            new
        };
        let frm = e.bin(BinOp::And, frm, Value::Imm(7));
        // Two bits a mode: RNE 0, RTZ 3, RDN 1, RUP 2, packed as 0b10_01_11_00.
        let pair = e.bin(BinOp::Sll, frm, Value::Imm(1));
        let table = e.bin(BinOp::Srl, Value::Imm(0x9C), pair);
        let mode = e.bin(BinOp::And, table, Value::Imm(3));
        let word = e.select(Cond::Eq, frm, Value::Imm(4), Value::Imm(128), mode);
        e.set(FRM, frm);
        e.set(CONTROL, word);
    }
}

impl Emit {
    // fflags in RISC-V order (NV DZ OF UF NX) from the x86 order the runtime raises them in.
    fn riscv_flags(&mut self, x86: Value) -> Value {
        let mut out = Value::Imm(0);
        for (bit, shift) in [(1u32, 4i32), (4, 1), (8, -1), (16, -3), (32, -5)] {
            let b = self.bin(BinOp::And, x86, Value::Imm(bit));
            let moved = if shift > 0 {
                self.bin(BinOp::Sll, b, Value::Imm(shift as u32))
            } else {
                self.bin(BinOp::Srl, b, Value::Imm((-shift) as u32))
            };
            out = if out == Value::Imm(0) {
                moved
            } else {
                self.bin(BinOp::Or, out, moved)
            };
        }
        out
    }

    fn x86_flags(&mut self, riscv: Value) -> Value {
        let mut out = Value::Imm(0);
        for (bit, shift) in [(16u32, -4i32), (8, -1), (4, 1), (2, 3), (1, 5)] {
            let b = self.bin(BinOp::And, riscv, Value::Imm(bit));
            let moved = if shift > 0 {
                self.bin(BinOp::Sll, b, Value::Imm(shift as u32))
            } else {
                self.bin(BinOp::Srl, b, Value::Imm((-shift) as u32))
            };
            out = if out == Value::Imm(0) {
                moved
            } else {
                self.bin(BinOp::Or, out, moved)
            };
        }
        out
    }
}
