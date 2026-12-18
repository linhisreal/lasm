use lasm_ir::{Addr, Block, Op, Terminator, Value};

/// Collects lowered ops into blocks; a block closes at its terminator or where a label splits it.
#[derive(Default)]
pub struct BlockBuilder {
    pub blocks: Vec<Block>,
    current: Option<(Addr, Vec<Op>)>,
}

impl BlockBuilder {
    /// Closes the open block so the next op starts one at `addr`.
    pub fn split(&mut self, addr: Addr) {
        if let Some((start, ops)) = self.current.take() {
            self.blocks.push(Block {
                addr: start,
                ops,
                term: Terminator::Next(addr),
            });
        }
    }

    /// Adds ops to the open block, if there is one.
    pub fn extend(&mut self, ops: Vec<Op>) {
        if let Some((_, current)) = &mut self.current {
            current.extend(ops);
        }
    }

    /// Adds the ops of the instruction at `pc`, closing the block if it ends in `term`.
    pub fn push(&mut self, pc: Addr, ops: Vec<Op>, term: Option<Terminator>) {
        let (_, current) = self.current.get_or_insert_with(|| (pc, Vec::new()));
        current.extend(ops);
        if let Some(term) = term {
            let (start, ops) = self.current.take().expect("block is open");
            self.blocks.push(Block {
                addr: start,
                ops,
                term,
            });
        }
    }

    /// Closes the open block. With none open, a block at `end`, the address after the last
    /// instruction, runs off .text when a last branch or call can reach it.
    pub fn finish(&mut self, end: Addr) {
        let (addr, ops) = match self.current.take() {
            Some(open) => open,
            None if self.reaches(end) => (end, Vec::new()),
            None => return,
        };
        self.blocks.push(Block {
            addr,
            ops,
            term: Terminator::EndOfText,
        });
    }

    // A call links its return address in a register (RISC-V) or on the stack (x86).
    fn reaches(&self, end: Addr) -> bool {
        self.blocks.iter().any(|block| {
            let links_to_end = block.ops.iter().any(|op| {
                matches!(op, Op::Mov { src: Value::Imm(a), .. } | Op::Store { src: Value::Imm(a), .. } if *a == end)
            });
            links_to_end
                || match block.term {
                    Terminator::Next(a) | Terminator::Jump(a) => a == end,
                    Terminator::Branch {
                        target,
                        fallthrough,
                        ..
                    } => target == end || fallthrough == end,
                    Terminator::JumpIndirect { link, .. } => link.is_some_and(|(_, a)| a == end),
                    Terminator::EndOfText => false,
                }
        })
    }
}

#[cfg(test)]
mod tests {
    use lasm_ir::{Op, Reg, Terminator, Value};

    use super::*;

    fn ends_in_end_of_text(link: Op) -> bool {
        let end = 0x8000_0008;
        let mut builder = BlockBuilder::default();
        builder.push(0x8000_0000, vec![link], Some(Terminator::Jump(0x8000_0100)));
        builder.finish(end);
        builder
            .blocks
            .last()
            .is_some_and(|b| b.addr == end && b.term == Terminator::EndOfText)
    }

    #[test]
    fn a_final_call_falls_into_end_of_text() {
        let end = Value::Imm(0x8000_0008);
        let mov = Op::Mov {
            dst: Reg(1),
            src: end,
        };
        let store = Op::Store {
            base: Reg(2),
            offset: 0,
            src: end,
            size: 4,
        };
        assert!(ends_in_end_of_text(mov));
        assert!(ends_in_end_of_text(store));
    }
}
