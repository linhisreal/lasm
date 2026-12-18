use lasm_ir::{BinOp, Cond, Value};

use super::{CONTROL, FFLAGS, FRM};
use crate::ext::Emit;

pub(crate) fn read_csr(e: &mut Emit, number: u32) -> Value {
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

pub(crate) fn write_csr(e: &mut Emit, number: u32, new: Value) {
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
        self.moved_bits(x86, [(1, 4), (4, 1), (8, -1), (16, -3), (32, -5)])
    }

    fn x86_flags(&mut self, riscv: Value) -> Value {
        self.moved_bits(riscv, [(16, -4), (8, -1), (4, 1), (2, 3), (1, 5)])
    }

    /// Each of these bits of `from`, moved left by so many.
    fn moved_bits(&mut self, from: Value, moves: [(u32, i32); 5]) -> Value {
        let mut out = Value::Imm(0);
        for (bit, by) in moves {
            let b = self.bin(BinOp::And, from, Value::Imm(bit));
            let op = if by > 0 { BinOp::Sll } else { BinOp::Srl };
            let moved = self.bin(op, b, Value::Imm(by.unsigned_abs()));
            out = if out == Value::Imm(0) {
                moved
            } else {
                self.bin(BinOp::Or, out, moved)
            };
        }
        out
    }
}
