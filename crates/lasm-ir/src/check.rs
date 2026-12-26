use std::collections::HashSet;
use std::slice;

use crate::{Program, Reg, SlotKind, Terminator};

pub fn check(program: &Program) -> Result<(), String> {
    for block in &program.blocks {
        let mut written: HashSet<Reg> = HashSet::new();
        let link = match &block.term {
            Terminator::JumpIndirect {
                link: Some((r, _)), ..
            } => slice::from_ref(r),
            _ => &[],
        };
        let steps = (block.ops.iter())
            .map(|op| (op.reads().collect(), op.writes()))
            .chain([(block.term.reads().collect(), link)]);
        for (reads, writes) in steps {
            let reads: Vec<Reg> = reads;
            for r in reads.iter().chain(writes) {
                if program.slots.get(r.0 as usize).is_none() {
                    return Err(format!(
                        "block 0x{:08x} uses slot {}, which the program does not declare",
                        block.addr, r.0
                    ));
                }
            }
            for r in reads {
                let slot = &program.slots[r.0 as usize];
                if slot.kind == SlotKind::Temp && !written.contains(&r) {
                    return Err(format!(
                        "block 0x{:08x} reads temp {} before writing it",
                        block.addr, slot.name
                    ));
                }
            }
            written.extend(writes);
        }
    }
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::{Arch, Block, Op, Slot, Value};

    fn program(ops: Vec<Op>) -> Program {
        let slot = |name: &str, kind| Slot {
            name: name.to_string(),
            kind,
            role: None,
        };
        Program {
            arch: Arch::X86_64,
            entry: 0x8000_0000,
            data: Vec::new(),
            bss_size: 0,
            rodata: 0..0,
            constants: crate::DATA_BASE,
            protects: false,
            faults: Vec::new(),
            blocks: vec![Block {
                addr: 0x8000_0000,
                ops,
                term: Terminator::Jump(0),
            }],
            slots: vec![
                slot("rax_lo", SlotKind::Register),
                slot("t1", SlotKind::Temp),
            ],
            sources: Vec::new(),
            labels: Vec::new(),
            taken: Vec::new(),
            data_labels: Vec::new(),
            exit: Reg(0),
            copies: Vec::new(),
            odd: Vec::new(),
            rewrites: None,
            flags: None,
            vector: None,
            resizes: false,
            za: None,
            threads: false,
            asks: false,
            library: None,
        }
    }

    #[test]
    fn temp_read_before_write_is_reported() {
        let p = program(vec![Op::Mov {
            dst: Reg(0),
            src: Value::Reg(Reg(1)),
        }]);
        assert_eq!(
            check(&p),
            Err("block 0x80000000 reads temp t1 before writing it".to_string())
        );
    }

    #[test]
    fn temp_written_first_passes() {
        let p = program(vec![
            Op::Mov {
                dst: Reg(1),
                src: Value::Imm(3),
            },
            Op::Mov {
                dst: Reg(0),
                src: Value::Reg(Reg(1)),
            },
        ]);
        assert_eq!(check(&p), Ok(()));
    }

    #[test]
    fn unknown_slot_is_reported() {
        let p = program(vec![Op::Mov {
            dst: Reg(5),
            src: Value::Imm(0),
        }]);
        assert_eq!(
            check(&p),
            Err("block 0x80000000 uses slot 5, which the program does not declare".to_string())
        );
    }
}
