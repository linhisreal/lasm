//! Pointer authentication. The architecture leaves the hash and the keys open, so both are
//! lasm's: a signature lies over bits 54:48 of the pointer, and over 63:56 too for an instruction's.
//! `Sign.luau` works out the same one.

use lasm_ir::{BinOp, Block, Cond as IrCond, Diagnostic, Op, Terminator, Value};

use super::ops::{Lowerer, Words, ZERO, slot};
use super::pointers::Signs;
use crate::a64::parser::{Gpr, Offset, Operand, SP};

type Result<T> = std::result::Result<T, Diagnostic>;

const INSTRUCTION: u32 = 0xFF7F_0000;
const DATA: u32 = 0x007F_0000;
const GENERIC: u32 = 0x452E_31D7;

#[derive(Clone, Copy)]
struct Key {
    value: u32,
    mask: u32,
}

/// The key named `ia`, `ib`, `da` or `db`.
fn key(name: &str) -> Option<Key> {
    let (value, mask) = match name {
        "ia" => (0x9E37_79B9, INSTRUCTION),
        "ib" => (0x3C6E_F372, INSTRUCTION),
        "da" => (0xDAA6_6D2B, DATA),
        "db" => (0x78DD_E6E4, DATA),
        _ => return None,
    };
    Some(Key { value, mask })
}

fn hint(name: &str, ops: &[Operand]) -> Option<&'static str> {
    const NAMES: [(u32, &str); 13] = [
        (7, "xpaclri"),
        (8, "pacia1716"),
        (10, "pacib1716"),
        (12, "autia1716"),
        (14, "autib1716"),
        (24, "paciaz"),
        (25, "paciasp"),
        (26, "pacibz"),
        (27, "pacibsp"),
        (28, "autiaz"),
        (29, "autiasp"),
        (30, "autibz"),
        (31, "autibsp"),
    ];
    let same = |&&(n, plain): &&(u32, &str)| match ops {
        [Operand::Imm(by)] if name == "hint" => *by == i64::from(n),
        [] => plain == name,
        _ => false,
    };
    NAMES.iter().find(same).map(|&(_, plain)| plain)
}

/// What an instruction signs. A signature on `x30` is a return address's.
pub(super) fn signs(mnemonic: &str, ops: &[Operand]) -> Signs {
    match hint(mnemonic, ops) {
        Some("pacia1716" | "pacib1716") => return Signs::Pointers,
        Some(name) if name.starts_with("pac") => return Signs::Returns,
        _ => {}
    }
    let Some(rest) = mnemonic.strip_prefix("pac") else {
        return Signs::Nothing;
    };
    match ops.first() {
        _ if key(&rest.replacen('z', "", 1)).is_none() => Signs::Nothing,
        Some(Operand::Reg(g)) if g.n == 30 => Signs::Returns,
        _ => Signs::Pointers,
    }
}

impl Lowerer<'_> {
    /// Signs, checks or strips a pointer. Reports whether that is all the instruction does: the
    /// jumps and loads that check one first go on as the plain ones.
    pub(crate) fn signature(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<bool> {
        let general = |n| Gpr { n, wide: true };
        if let Some(name) = hint(mnemonic, ops) {
            if name == "xpaclri" {
                self.strip(general(30), INSTRUCTION);
                return Ok(true);
            }
            let key = key(&name[3..5]).expect("every other hint has a key");
            let (at, with) = match &name[5..] {
                "sp" => (30, Some(SP)),
                "z" => (30, None),
                _ => (17, Some(16)),
            };
            self.sign_or_check(name, general(at), with.map(general), key);
            return Ok(true);
        }
        if matches!(mnemonic, "xpaci" | "xpacd") {
            self.count(ops, &[1])?;
            let mask = if mnemonic == "xpaci" {
                INSTRUCTION
            } else {
                DATA
            };
            let g = self.pointer(ops, 0)?;
            self.strip(g, mask);
            return Ok(true);
        }
        if mnemonic == "pacga" {
            self.count(ops, &[3])?;
            let to = self.pointer(ops, 0)?;
            let (a, b) = (self.reg(ops, 1)?, self.reg(ops, 2)?);
            let (a, b) = (self.read(a), self.read(b));
            let hash = self.hash(&a, a[1], &b, GENERIC);
            let folded = self.bin(BinOp::Srl, hash, Value::Imm(15));
            let high = self.bin(BinOp::Xor, hash, folded);
            self.write(to, &[ZERO, high]);
            return Ok(true);
        }
        if let Some(rest) = mnemonic
            .strip_prefix("pac")
            .or_else(|| mnemonic.strip_prefix("aut"))
        {
            // `paciza` signs with zero, as `pacia` does with a register.
            let zero = rest.as_bytes().get(1) == Some(&b'z');
            let Some(key) = key(&rest.replacen('z', "", 1)) else {
                return Ok(false);
            };
            self.count(ops, &[if zero { 1 } else { 2 }])?;
            let g = self.pointer(ops, 0)?;
            let with = if zero { None } else { Some(self.reg(ops, 1)?) };
            self.sign_or_check(mnemonic, g, with, key);
            return Ok(true);
        }
        let (kind, letter) =
            match mnemonic.strip_suffix('z').unwrap_or(mnemonic) {
                name @ ("retaa" | "retab" | "braa" | "brab" | "blraa" | "blrab" | "ldraa"
                | "ldrab") => name.split_at(name.len() - 1),
                _ => return Ok(false),
            };
        let key = key(&format!(
            "{}{letter}",
            if kind == "ldra" { 'd' } else { 'i' }
        ));
        let key = key.expect("the letter is a or b");
        match (kind, ops) {
            ("reta", []) => {
                self.check(mnemonic, general(30), Some(general(SP)), key);
            }
            ("ldra", [_, Operand::Mem { base, offset, pre }]) => {
                if !matches!(offset, Offset::Imm(_)) {
                    return Err(self.error_at(1, "expected `[x1]` or `[x1, #8]`"));
                }
                let pointer = self.check(mnemonic, *base, None, key);
                if *pre {
                    self.write(*base, &pointer);
                }
            }
            ("bra" | "blra", _) => {
                let zero = mnemonic.ends_with('z');
                self.count(ops, &[if zero { 1 } else { 2 }])?;
                let g = self.pointer(ops, 0)?;
                let with = if zero { None } else { Some(self.reg(ops, 1)?) };
                self.check(mnemonic, g, with, key);
            }
            _ => {}
        }
        Ok(false)
    }

    fn pointer(&self, ops: &[Operand], i: usize) -> Result<Gpr> {
        let g = self.reg(ops, i)?;
        if !g.wide || slot(g).is_none() {
            return Err(self.error_at(i, "expected an x register"));
        }
        Ok(g)
    }

    fn sign_or_check(&mut self, name: &str, g: Gpr, with: Option<Gpr>, key: Key) {
        let pointer = if name.starts_with("aut") {
            self.check(name, g, with, key)
        } else {
            self.signed(g, with, key)
        };
        self.write(g, &pointer);
    }

    /// The pointer with its signature laid over it, or with the same one taken off.
    fn signed(&mut self, g: Gpr, with: Option<Gpr>, key: Key) -> Words {
        let pointer = self.read(g);
        let with = with.map_or(vec![ZERO, ZERO], |g| self.read(g));
        let rest = self.bin(BinOp::And, pointer[1], Value::Imm(!key.mask));
        let hash = self.hash(&pointer, rest, &with, key.value);
        let signature = self.bin(BinOp::And, hash, Value::Imm(key.mask));
        let high = self.bin(BinOp::Xor, pointer[1], signature);
        vec![pointer[0], high]
    }

    fn hash(&mut self, pointer: &[Value], high: Value, with: &[Value], key: u32) -> Value {
        let up = self.bin(BinOp::Sll, high, Value::Imm(16));
        let high = self.bin(BinOp::Xor, high, up);
        let a = self.bin(BinOp::Xor, pointer[0], high);
        let a = self.bin(BinOp::Xor, a, Value::Imm(key));
        let a = self.bin(BinOp::Mul, a, Value::Imm(0x85EB_CA77));
        let down = self.bin(BinOp::Srl, a, Value::Imm(15));
        let a = self.bin(BinOp::Xor, a, down);
        let a = self.bin(BinOp::Xor, a, with[0]);
        let up = self.bin(BinOp::Sll, with[1], Value::Imm(16));
        let high = self.bin(BinOp::Xor, with[1], up);
        let a = self.bin(BinOp::Xor, a, high);
        self.bin(BinOp::Mul, a, Value::Imm(0xC2B2_AE3D))
    }

    /// What bits 63:48 of the pointer hold in `mask` without a signature.
    fn bare(&mut self, high: Value, mask: u32) -> Value {
        let up = self.bin(BinOp::Sll, high, Value::Imm(8));
        let sign = self.bin(BinOp::Sra, up, Value::Imm(31));
        self.bin(BinOp::And, sign, Value::Imm(mask))
    }

    /// The pointer without its signature, after a trap if that isn't the right one.
    fn check(&mut self, name: &str, g: Gpr, with: Option<Gpr>, key: Key) -> Words {
        let pointer = self.signed(g, with, key);
        let left = self.bin(BinOp::And, pointer[1], Value::Imm(key.mask));
        let bare = self.bare(pointer[1], key.mask);
        // No other instruction's block can be here.
        let trap = self.pc + 2;
        self.push(Op::Exit {
            cond: IrCond::Ne,
            a: left,
            b: bare,
            target: trap,
        });
        let register = if g.n == SP {
            "sp".to_string()
        } else {
            format!("x{}", g.n)
        };
        let message = format!("`{name}` found a wrong signature on the pointer in {register}");
        self.extra = Some(Block {
            addr: trap,
            ops: vec![Op::Trap(message)],
            term: Terminator::EndOfText,
        });
        pointer
    }

    fn strip(&mut self, g: Gpr, mask: u32) {
        let pointer = self.read(g);
        let bare = self.bare(pointer[1], mask);
        let rest = self.bin(BinOp::And, pointer[1], Value::Imm(!mask));
        let high = self.bin(BinOp::Or, rest, bare);
        self.write(g, &[pointer[0], high]);
    }
}
