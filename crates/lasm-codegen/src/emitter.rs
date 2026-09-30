use std::collections::HashMap;

use lasm_ir::{Addr, Block, MAX_SLOTS, Op, Program, Reg, SlotKind, Terminator, Value};

use crate::branch::{Fused, if_then};
use crate::float::Double;
use crate::names::Uses;

// Starts a line that `emit_blocks` reads as the source index of the lines after it.
pub(crate) const MARK: &str = "--@source ";

pub(crate) struct Emitter {
    pub(crate) uses: Uses,
    pub(crate) names: Vec<String>,
    pub(crate) slots: Vec<String>,
    pub(crate) local: [bool; MAX_SLOTS],
    pub(crate) temp: [bool; MAX_SLOTS],
    pub(crate) declared: [bool; MAX_SLOTS],
    pub(crate) read: [bool; MAX_SLOTS],
    /// Temps of the current block that stay in `r`, with the names of their locals.
    spilled: Vec<(usize, String)>,
    pub(crate) order: Vec<usize>,
    pub(crate) source: Option<String>,
    pub(crate) limit: usize,
    pub(crate) inside: Vec<Addr>,
    pub(crate) region: bool,
    pub(crate) checked: Vec<(Reg, i32, u32, bool)>,
    pub(crate) rodata: bool,
    pub(crate) whole_targets: bool,
    pub(crate) store_ahead: bool,
    pub(crate) reread: bool,
    pub(crate) tail: Option<String>,
    pub(crate) mode: Option<Value>,
    pub(crate) later: HashMap<Addr, Vec<Reg>>,
    pub(crate) fused: Option<(Reg, String)>,
    pub(crate) compare: Option<Fused>,
    pub(crate) arms: Vec<Addr>,
    pub(crate) doubles: Vec<Double>,
    pub(crate) double_names: Vec<String>,
    pub(crate) carried: Vec<(Vec<Reg>, bool)>,
    pub(crate) debug: bool,
    /// Write a `MARK` line at each source marker, for `emit_blocks`.
    pub(crate) marks: bool,
}

// Luau allows 200 locals a function and 200 upvalues a closure; the rest is for runtime helpers.
const MAX_LOCALS: usize = 180;
const MAX_TEMPS: usize = 150;

impl Emitter {
    pub(crate) fn new(program: &Program, debug: bool) -> Self {
        let (mut count, mut written, mut read) =
            ([0usize; MAX_SLOTS], [false; MAX_SLOTS], [false; MAX_SLOTS]);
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
        let mut names: Vec<String> = (0..MAX_SLOTS).map(|n| format!("r[{n}]")).collect();
        let (mut local, mut temp) = ([false; MAX_SLOTS], [false; MAX_SLOTS]);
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
        order.truncate(if debug { 0 } else { MAX_LOCALS });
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
            declared: [false; MAX_SLOTS],
            read: [false; MAX_SLOTS],
            spilled: Vec::new(),
            order,
            source: None,
            limit: 100,
            inside: Vec::new(),
            region: false,
            checked: Vec::new(),
            rodata: !program.rodata.is_empty() || program.protects || debug,
            whole_targets: program.rewrites.is_some() || program.jumps_to_odd(),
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
            debug,
            marks: false,
        }
    }

    pub(crate) fn reg(&mut self, r: Reg) -> String {
        let n = r.0 as usize;
        if !self.local[n] && !self.temp[n] {
            self.uses.regs = true;
        }
        self.names[n].clone()
    }

    // A temp the block never reads goes to `_`, so no unused local is declared.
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
            Value::Reg(r) => format!("bit32.bxor({}, 0x80000000) :: number", self.reg(r)),
            Value::Imm(i) => self.value(Value::Imm(i ^ 0x8000_0000)),
        }
    }

    pub(crate) fn if_line(&self, test: &str) -> String {
        if_then(test, self.limit).join("\n\t\t\t\t")
    }

    // Untyped, each use in a comparison costs Luau's solver one of its 1,000 extra constraints.
    pub(crate) fn wrapped(&mut self, expr: String) -> String {
        self.wrap(expr) + " :: number"
    }

    // bit32 wraps any integer below 2^53 to 32 bits, and is faster than `% 2^32` in native code.
    pub(crate) fn wrap(&mut self, expr: String) -> String {
        format!("bit32.bor({expr}, 0)")
    }

    // Luau allows 200 locals a function, so the temps of a block past `MAX_TEMPS` stay in `r`.
    pub(crate) fn spill(&mut self, b: &Block) {
        let mut seen = [false; MAX_SLOTS];
        let mut n = 0;
        for w in b.ops.iter().flat_map(Op::writes) {
            let w = w.0 as usize;
            if !self.temp[w] || !self.read[w] || std::mem::replace(&mut seen[w], true) {
                continue;
            }
            n += 1;
            if n > MAX_TEMPS {
                let name = std::mem::replace(&mut self.names[w], format!("r[{w}]"));
                self.spilled.push((w, name));
                self.temp[w] = false;
            }
        }
    }

    pub(crate) fn fresh_scope(&mut self) {
        for (n, name) in self.spilled.drain(..) {
            self.names[n] = name;
            self.temp[n] = true;
        }
        self.declared = [false; MAX_SLOTS];
        self.double_names = self
            .carried
            .iter()
            .map(|(words, _)| self.double_of(words[0]))
            .collect();
    }
}
