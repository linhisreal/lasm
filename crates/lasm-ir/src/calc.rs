//! What the IR's conditions and binary operations work out to.

use crate::{BinOp, Cond};

impl Cond {
    /// The condition that holds when this one doesn't.
    pub fn inverse(self) -> Cond {
        match self {
            Cond::Eq => Cond::Ne,
            Cond::Ne => Cond::Eq,
            Cond::Lt => Cond::Ge,
            Cond::Ge => Cond::Lt,
            Cond::Ltu => Cond::Geu,
            Cond::Geu => Cond::Ltu,
            Cond::Gt => Cond::Le,
            Cond::Le => Cond::Gt,
            Cond::Gtu => Cond::Leu,
            Cond::Leu => Cond::Gtu,
        }
    }

    pub fn holds(self, a: u32, b: u32) -> bool {
        let (sa, sb) = (a as i32, b as i32);
        match self {
            Cond::Eq => a == b,
            Cond::Ne => a != b,
            Cond::Lt => sa < sb,
            Cond::Ge => sa >= sb,
            Cond::Gt => sa > sb,
            Cond::Le => sa <= sb,
            Cond::Ltu => a < b,
            Cond::Geu => a >= b,
            Cond::Gtu => a > b,
            Cond::Leu => a <= b,
        }
    }
}

impl BinOp {
    pub fn apply(self, a: u32, b: u32) -> u32 {
        let (sa, sb) = (a as i32, b as i32);
        match self {
            BinOp::Add => a.wrapping_add(b),
            BinOp::Sub => a.wrapping_sub(b),
            BinOp::And => a & b,
            BinOp::Or => a | b,
            BinOp::Xor => a ^ b,
            BinOp::Sll => a << (b % 32),
            BinOp::Srl => a >> (b % 32),
            BinOp::Sra => (sa >> (b % 32)) as u32,
            BinOp::Slt => (sa < sb) as u32,
            BinOp::Sltu => (a < b) as u32,
            BinOp::Mul => a.wrapping_mul(b),
            BinOp::Mulh => ((sa as i64 * sb as i64) >> 32) as u32,
            BinOp::Mulhsu => ((sa as i64 * b as i64) >> 32) as u32,
            BinOp::Mulhu => ((a as u64 * b as u64) >> 32) as u32,
            BinOp::Div if b == 0 => u32::MAX,
            BinOp::Div => sa.wrapping_div(sb) as u32,
            BinOp::Divu if b == 0 => u32::MAX,
            BinOp::Divu => a / b,
            BinOp::Rem if b == 0 => a,
            BinOp::Rem => sa.wrapping_rem(sb) as u32,
            BinOp::Remu if b == 0 => a,
            BinOp::Remu => a % b,
            BinOp::Clz => a.leading_zeros(),
            BinOp::Ctz => a.trailing_zeros(),
            BinOp::Bswap => a.swap_bytes(),
        }
    }
}
