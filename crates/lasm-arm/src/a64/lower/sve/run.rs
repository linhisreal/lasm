use lasm_ir::{Diagnostic, Op, Reg, Value};

use super::super::ops::{Lowerer, slot};
use super::matrix::is_mode;
use super::{SVCR, is_sve};
use crate::a64::lower::{FIRST_TEMP, FPCR, FPSR, NZCV, VECTORS};
use crate::a64::parser::{Gpr, Instruction, Item, ItemKind, Offset, Operand, Use, Vreg};
use crate::common::Isa;
use crate::encode::{At, encode};

// `smstop sm`
const LEAVE: u32 = 0xD503_427F;

pub(crate) fn resizes(items: &[Item]) -> bool {
    let instructions = || {
        items.iter().filter_map(|item| match &item.kind {
            ItemKind::Instr(i) => Some(i),
            _ => None,
        })
    };
    instructions().any(|i| i.mnemonic == "svc")
        && instructions().any(|i| {
            matches!(
                i.operands[..],
                // 50 is SVE's `prctl` option, 63 SME's.
                [Operand::Reg(Gpr { n: 0, .. }), Operand::Imm(50 | 63), ..]
            )
        })
}

fn general(g: Gpr) -> Vec<Reg> {
    slot(g).map_or(Vec::new(), |r| vec![r, Reg(r.0 + 1)])
}

fn vector(v: Vreg) -> impl Iterator<Item = Reg> {
    let first = VECTORS + 4 * u16::from(v.n);
    (first..first + 4).map(Reg)
}

fn named(o: &Operand) -> Vec<Reg> {
    let inside = |offset: &Offset| match offset {
        Offset::Reg(g, _) => general(*g),
        Offset::Lanes(v, _) => vector(*v).collect(),
        _ => Vec::new(),
    };
    match o {
        Operand::Reg(g) => general(*g),
        Operand::Vector(v) | Operand::Scalable(v) => vector(*v).collect(),
        Operand::Part(n, _) => {
            let first = VECTORS + 4 * u16::from(*n);
            (first..first + 4).map(Reg).collect()
        }
        Operand::Scalables(all) | Operand::List(all) => {
            all.iter().flat_map(|v| vector(*v)).collect()
        }
        Operand::Mem { base, offset, .. } => [general(*base), inside(offset)].concat(),
        Operand::Scattered(v, offset) => vector(*v).chain(inside(offset)).collect(),
        Operand::Tile(t) => t.slice.map_or(Vec::new(), |s| general(s.index)),
        Operand::Tiles(all) => (all.iter().filter_map(|t| t.slice))
            .flat_map(|s| general(s.index))
            .collect(),
        Operand::Predicate(p) => match p.form {
            Use::Flag(_, index, _) => general(index),
            _ => Vec::new(),
        },
        _ => Vec::new(),
    }
}

impl Lowerer<'_> {
    pub(crate) fn run(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<bool, Diagnostic> {
        let modes = (ops.iter())
            .any(|o| matches!(o, Operand::Sym(s, 0) if is_mode(s) && !s.eq_ignore_ascii_case("tpidr2_el0")));
        if !self.program.interprets || !modes && !is_sve(mnemonic, ops) {
            return Ok(false);
        }
        let at = At {
            pc: 0,
            bytes: 4,
            thumb: false,
            symbol: &|_| None,
            pool: None,
            old_nop: false,
            switches: false,
            in_it: false,
        };
        let instruction = Instruction {
            mnemonic: mnemonic.to_string(),
            operands: ops.to_vec(),
        };
        let Some(code) = encode(&instruction, Isa::A64, &at).and_then(|b| b.try_into().ok()) else {
            let message = format!("`{mnemonic}` with these operands is not supported");
            return Err(self.error(message));
        };
        let code = u32::from_le_bytes(code);
        if matches!(mnemonic, "smstart" | "smstop") || modes && mnemonic == "msr" {
            let reads = ops.iter().flat_map(named).collect();
            self.change_mode(code, reads);
            return Ok(true);
        }
        let mut writes = ops.first().map_or(Vec::new(), named);
        let mut reads: Vec<Reg> = ops.iter().flat_map(named).collect();
        let on_predicates = matches!(
            ops.first(),
            Some(Operand::Predicate(_) | Operand::Predicates(_) | Operand::Counter(_))
        );
        if on_predicates || matches!(mnemonic, "ptest" | "ctermeq" | "ctermne") {
            let flags = (NZCV..NZCV + 4).map(Reg);
            reads.extend(flags.clone());
            writes.extend(flags);
            self.produced = Some(None);
        }
        if self.tracks {
            reads.extend([Reg(FPCR), Reg(FPSR)]);
            writes.push(Reg(FPSR));
        }
        self.push(Op::Interpret {
            code,
            reads: unique(reads),
            writes: unique(writes),
        });
        Ok(true)
    }

    fn change_mode(&mut self, code: u32, mut reads: Vec<Reg>) {
        // A change of streaming mode clears every vector.
        let mut writes: Vec<Reg> = (VECTORS..FIRST_TEMP).map(Reg).collect();
        writes.push(Reg(SVCR));
        if self.tracks {
            writes.push(Reg(FPSR));
        }
        reads.extend(&writes);
        self.push(Op::Interpret {
            code,
            reads,
            writes,
        });
    }

    pub(super) fn run_leave(&mut self) {
        self.change_mode(LEAVE, Vec::new());
    }

    pub(super) fn run_clear(&mut self) {
        let written: Vec<u16> = (self.ops.iter())
            .filter(|op| !matches!(op, Op::Interpret { .. }))
            .flat_map(Op::writes)
            .map(|r| r.0)
            .collect();
        for n in 0..32 {
            let first = VECTORS + 4 * n;
            if written.iter().any(|r| (first..first + 4).contains(r)) {
                self.push(Op::Vector {
                    name: "clear".to_string(),
                    dst: Vec::new(),
                    args: vec![Value::Imm(n.into())],
                });
            }
        }
    }
}

fn unique(mut regs: Vec<Reg>) -> Vec<Reg> {
    regs.sort_unstable();
    regs.dedup();
    regs
}
