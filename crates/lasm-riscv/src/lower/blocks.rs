use lasm_ir::{Addr, Block, Op, Terminator, Value};

#[derive(Default)]
pub(crate) struct BlockBuilder {
    pub(crate) blocks: Vec<Block>,
    current: Option<(Addr, Vec<Op>)>,
}

impl BlockBuilder {
    pub(crate) fn split(&mut self, addr: Addr) {
        if let Some((start, ops)) = self.current.take() {
            self.blocks.push(Block {
                addr: start,
                ops,
                term: Terminator::Next(addr),
            });
        }
    }

    pub(crate) fn extend(&mut self, ops: Vec<Op>) {
        if let Some((_, current)) = &mut self.current {
            current.extend(ops);
        }
    }

    pub(crate) fn push(&mut self, pc: Addr, ops: Vec<Op>, term: Option<Terminator>) {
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

    // A last branch or call can fall through to `end`, which must run off .text, not fail lookup.
    pub(crate) fn finish(&mut self, end: Addr) {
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

    fn reaches(&self, end: Addr) -> bool {
        self.blocks.iter().any(|block| {
            let links_to_end = block
                .ops
                .iter()
                .any(|op| matches!(op, Op::Mov { src: Value::Imm(a), .. } if *a == end));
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
