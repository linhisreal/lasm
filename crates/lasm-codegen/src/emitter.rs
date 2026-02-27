use std::collections::HashMap;

use lasm_ir::{Addr, Program, Reg, SlotKind, Terminator, Value};

use crate::branch::Fused;
use crate::float::Double;
use crate::{MAX_LOCALS, Uses};

pub(crate) struct Emitter {
    pub(crate) uses: Uses,
    pub(crate) names: Vec<String>,
    // Slot names, also for registers that stay in `r`.
    pub(crate) slots: Vec<String>,
    pub(crate) local: [bool; 256],
    pub(crate) temp: [bool; 256],
    pub(crate) declared: [bool; 256],
    pub(crate) read: [bool; 256],
    pub(crate) order: Vec<usize>,
    pub(crate) source: Option<String>,
    // Columns left for a line, one tab fewer inside a loop.
    pub(crate) limit: usize,
    pub(crate) inside: Vec<Addr>,
    pub(crate) region: bool,
    // Ranges `at` or `atStore` has passed since their base was last written.
    pub(crate) checked: Vec<(Reg, i32, u32, bool)>,
    pub(crate) rodata: bool,
    pub(crate) store_ahead: bool,
    pub(crate) reread: bool,
    // The comment of a codeless instruction whose test the block's closing branch carries.
    pub(crate) tail: Option<String>,
    // The control word whose default-mode test the `mode` local holds.
    pub(crate) mode: Option<Value>,
    // Registers the rest of a split block reads, kept alive in the piece before it.
    pub(crate) later: HashMap<Addr, Vec<Reg>>,
    // A sum the next load or store takes as its base instead of a temp.
    pub(crate) fused: Option<(Reg, String)>,
    pub(crate) compare: Option<Fused>,
    // Region members something enters or sets `pc` to, so each needs an arm.
    pub(crate) arms: Vec<Addr>,
    // Float results held as doubles in `d<slot>` locals; a dirty one's words aren't written yet.
    pub(crate) doubles: Vec<Double>,
    pub(crate) double_names: Vec<String>,
    // f64 pairs a self-looping block keeps as doubles across its turns.
    pub(crate) carried: Vec<(Vec<Reg>, bool)>,
}

impl Emitter {
    pub(crate) fn new(program: &Program) -> Self {
        let (mut count, mut written, mut read) = ([0usize; 256], [false; 256], [false; 256]);
        read[program.exit.0 as usize] = true;
        for b in &program.blocks {
            let mut touch = |regs: Vec<Reg>| regs.iter().for_each(|r| count[r.0 as usize] += 1);
            for o in &b.ops {
                touch(o.reads());
                touch(o.writes());
                o.reads().iter().for_each(|r| read[r.0 as usize] = true);
                o.writes().iter().for_each(|r| written[r.0 as usize] = true);
            }
            touch(b.term.reads());
            b.term
                .reads()
                .iter()
                .for_each(|r| read[r.0 as usize] = true);
            if let Terminator::JumpIndirect {
                link: Some((dst, _)),
                ..
            } = b.term
            {
                count[dst.0 as usize] += 1;
                written[dst.0 as usize] = true;
            }
        }
        let mut names: Vec<String> = (0..256).map(|n| format!("r[{n}]")).collect();
        let (mut local, mut temp) = ([false; 256], [false; 256]);
        let mut order: Vec<usize> = Vec::new();
        for (n, slot) in program.slots.iter().enumerate() {
            match slot.kind {
                SlotKind::Temp => {
                    temp[n] = true;
                    names[n] = slot.name.clone();
                }
                // Unwritten registers keep their value in r; unread ones would be unused locals.
                SlotKind::Register if written[n] && read[n] => order.push(n),
                SlotKind::Register => {}
            }
        }
        order.sort_by_key(|&n| std::cmp::Reverse(count[n]));
        order.truncate(MAX_LOCALS);
        for &n in &order {
            local[n] = true;
            names[n] = program.slots[n].name.clone();
        }
        Emitter {
            uses: Uses::default(),
            slots: program.slots.iter().map(|s| s.name.clone()).collect(),
            names,
            local,
            temp,
            declared: [false; 256],
            read: [false; 256],
            order,
            source: None,
            limit: 100,
            inside: Vec::new(),
            region: false,
            checked: Vec::new(),
            rodata: !program.rodata.is_empty(),
            store_ahead: false,
            reread: false,
            tail: None,
            mode: None,
            later: HashMap::new(),
            fused: None,
            compare: None,
            arms: Vec::new(),
            doubles: Vec::new(),
            double_names: Vec::new(),
            carried: Vec::new(),
        }
    }

    pub(crate) fn reg(&mut self, r: Reg) -> String {
        let n = r.0 as usize;
        if !self.local[n] && !self.temp[n] {
            self.uses.regs = true;
        }
        self.names[n].clone()
    }

    /// The destination of a single-result op: a temp's first write declares it, and a temp the
    /// block never reads goes to `_`.
    pub(crate) fn dst(&mut self, r: Reg) -> String {
        let n = r.0 as usize;
        if self.temp[n] && !self.read[n] {
            "local _".to_string()
        } else if self.temp[n] && !self.declared[n] {
            self.declared[n] = true;
            format!("local {}", self.names[n])
        } else {
            self.reg(r)
        }
    }

    pub(crate) fn value(&mut self, v: Value) -> String {
        match v {
            Value::Reg(r) => self.reg(r),
            Value::Imm(i) if i >= 0x10000 => format!("0x{i:08X}"),
            Value::Imm(i) => i.to_string(),
        }
    }

    // Flipping the sign bit orders signed words the way unsigned compares order them.
    pub(crate) fn signed(&mut self, v: Value) -> String {
        match v {
            Value::Reg(r) => {
                self.uses.modulo = true;
                format!("({} + 0x80000000) % M", self.reg(r))
            }
            Value::Imm(i) => self.value(Value::Imm(i ^ 0x8000_0000)),
        }
    }

    pub(crate) fn wrap(&mut self, expr: String) -> String {
        self.uses.modulo = true;
        format!("({expr}) % M")
    }

    // Starts a Luau scope: no temp or double local is declared yet.
    pub(crate) fn fresh_scope(&mut self) {
        self.declared = [false; 256];
        self.double_names = self
            .carried
            .iter()
            .map(|(words, _)| self.double_of(words[0]))
            .collect();
    }
}
