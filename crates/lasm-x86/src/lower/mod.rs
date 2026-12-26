mod arith;
mod bits;
mod data;
mod emit;
mod instr;
mod labels;
mod layout;
pub(crate) mod length;
mod machine;
mod operands;
mod prelude;
mod stack;
mod string;

use std::collections::{HashMap, HashSet};

use lasm_asm::labels::{dots, resolve_local_labels};
use lasm_asm::{symbols, threads, unwind};
use lasm_ir::{Access, Addr, BinOp, Block, Diagnostic, Op, Program, Reg, Slot, SlotKind, Value};

use crate::avx512::Evex;
use crate::flags;
use crate::parser::{Expr, HIGH_XMM, Item, K, Mem, Operand, RegRef, vector};
pub(crate) use bits::BIT_OPS;
use emit::{Emitter, Traits, reported};
use labels::instruction_symbols;
use layout::{drop_ignored_sections, layout};
pub(crate) use machine::MACHINE_OPS;
use prelude::link_prelude;
pub(crate) use string::Repeat;
pub(crate) use string::string_op;

pub(crate) const RAX: u16 = 0;
const RCX: u16 = 2;
const RBX: u16 = 6;
pub(crate) const RSI: u16 = 12;
pub(crate) const RDI: u16 = 14;
const RDX: u16 = 4;
pub(crate) const RSP: u16 = 8;
pub(crate) const RBP: u16 = 10;
pub(crate) const MXCSR: u16 = 102;
pub(crate) const CONTROL: u16 = 103;
const YMM_UPPER: u16 = 104;
pub(crate) const SAVED_FLAGS: u16 = 168;
const DIRECTION: u16 = 169;
const FIRST_TEMP: u16 = 170;
const LAST_TEMP: u16 = 255;
// Kept XOR the address of the `%fs` block, so it can start at 0.
const FS_BASE: u16 = 256;
const GS_BASE: u16 = 258;
const SLOTS: u16 = 260;
// zmm16 to zmm31 and two scratch registers follow the mask registers.
const HIGH_XMM_END: u16 = vector(32);
const WIDE_YMM: u16 = vector(34);
const WIDE_ZMM: u16 = WIDE_YMM + 4 * 18;
const WIDE_TEMP: u16 = WIDE_ZMM + 8 * 34;
const WIDE_SLOTS: u16 = 1024;

fn wide_slot(n: u16) -> Option<String> {
    let (register, word) = match n {
        K..HIGH_XMM => {
            let half = if n.is_multiple_of(2) { "lo" } else { "hi" };
            return Some(format!("k{}_{half}", (n - K) / 2));
        }
        HIGH_XMM..WIDE_YMM => (16 + (n - HIGH_XMM) / 4, n % 4),
        WIDE_YMM..WIDE_ZMM => (16 + (n - WIDE_YMM) / 4, 4 + n % 4),
        WIDE_ZMM..WIDE_TEMP => ((n - WIDE_ZMM) / 8, 8 + (n - WIDE_ZMM) % 8),
        _ => return None,
    };
    let kind = match word {
        0..4 => "xmm",
        4..8 => "ymm",
        _ => "zmm",
    };
    (register < 32).then(|| format!("{kind}{register}_{word}"))
}

pub(crate) fn label_addresses(items: Vec<Item>) -> Option<HashMap<String, Addr>> {
    let items = dots(
        drop_ignored_sections(items).ok()?,
        instruction_symbols,
        &data::DIALECT,
    );
    let items = resolve_local_labels(items, instruction_symbols).ok()?;
    Some(layout(&items).0.symbols)
}

pub(crate) fn lower(
    items: Vec<Item>,
    src: &str,
    check_addresses: bool,
    debug: bool,
) -> Result<Program, Vec<Diagnostic>> {
    let one = |d: Diagnostic| vec![d];
    let catches = unwind::catches(&items, |item| prelude::referenced_symbols(item, true));
    let items = if catches {
        unwind::keep_tables(items)
    } else {
        items
    };
    let items = drop_ignored_sections(items).map_err(one)?;
    let items = dots(items, instruction_symbols, &data::DIALECT);
    let items = symbols::resolvers(items, labels::chosen);
    let items = symbols::bounds(items, |item| prelude::referenced_symbols(item, true));
    let items = lasm_asm::starts::gather(items, ".quad", |item| {
        prelude::referenced_symbols(item, true)
    });
    let items = labels::got(items);
    let mut user = items.len();
    let mut items = symbols::absent(link_prelude(items, catches));
    if catches {
        let calls = |i: &crate::parser::Instruction| i.mnemonic == "call";
        (items, user) = unwind::tables(items, user, MACHINE, calls).map_err(one)?;
    }
    if threads::starts(&items) {
        let block = Some(layout::thread_size(&items));
        let fence = crate::parser::parse("mfence").expect("a fence parses");
        items = threads::mark(
            items,
            user,
            |item| prelude::referenced_symbols(item, true),
            &fence[0],
        );
        (items, user) =
            threads::gather(&data::DIALECT, items, user, ".quad", block).map_err(one)?;
    }
    let items = resolve_local_labels(items, instruction_symbols).map_err(one)?;
    let (layout, mut problems) = layout(&items);
    let plan = match flags::analyze(&items) {
        Ok(plan) => plan,
        Err(problem) => {
            problems.push(problem);
            return Err(reported(problems, &items[..user]));
        }
    };
    let mut emitter = Emitter::new(&items, user, src, &layout, plan, check_addresses, debug);
    emitter.problems = problems;
    emitter.run();
    emitter.finish()
}

const MACHINE: unwind::Machine = unwind::Machine {
    vector: 2,
    register: |name| {
        let known = ["rax", "rdx", "rcx", "rbx", "rsi", "rdi", "rbp", "rsp"];
        match known.iter().position(|&other| other == name) {
            Some(n) => Some(n as u32),
            None if name == "rip" => Some(16),
            None => name.strip_prefix('r')?.parse().ok(),
        }
    },
    stack: 7,
    pushed: Some((16, 8)),
};

const GPRS: [&str; 16] = [
    "rax", "rcx", "rdx", "rbx", "rsp", "rbp", "rsi", "rdi", "r8", "r9", "r10", "r11", "r12", "r13",
    "r14", "r15",
];

fn slots(wide: bool) -> Vec<Slot> {
    (0..if wide { WIDE_SLOTS } else { SLOTS })
        .map(|n| {
            let (name, kind) = match n {
                0..32 => {
                    let half = if n.is_multiple_of(2) { "lo" } else { "hi" };
                    (
                        format!("{}_{half}", GPRS[n as usize / 2]),
                        SlotKind::Register,
                    )
                }
                32..96 => (format!("xmm{}_{}", (n - 32) / 4, n % 4), SlotKind::Register),
                96..102 => (format!("flag{}", n - 96), SlotKind::Register),
                MXCSR => ("mxcsr".to_string(), SlotKind::Register),
                103 => ("control".to_string(), SlotKind::Register),
                YMM_UPPER..SAVED_FLAGS => (
                    format!("ymm{}_{}", (n - YMM_UPPER) / 4, 4 + n % 4),
                    SlotKind::Register,
                ),
                SAVED_FLAGS => ("flags".to_string(), SlotKind::Register),
                DIRECTION => ("df".to_string(), SlotKind::Register),
                FS_BASE..SLOTS => {
                    let name = if n < GS_BASE { "fs" } else { "gs" };
                    (format!("{name}base_{}", n % 2), SlotKind::Register)
                }
                FIRST_TEMP..FS_BASE => (format!("t{n}"), SlotKind::Temp),
                _ => match wide_slot(n) {
                    Some(name) => (name, SlotKind::Register),
                    None => (format!("t{n}"), SlotKind::Temp),
                },
            };
            let role = match n {
                0 => Some("return value"),
                14 => Some("1st argument"),
                12 => Some("2nd argument"),
                4 => Some("3rd argument"),
                2 => Some("4th argument"),
                16 => Some("5th argument"),
                18 => Some("6th argument"),
                8 => Some("stack"),
                K..HIGH_XMM if n.is_multiple_of(2) => Some("mask"),
                HIGH_XMM..HIGH_XMM_END if n.is_multiple_of(4) => Some("vector"),
                _ => None,
            };
            Slot { name, kind, role }
        })
        .collect()
}

// The parser reads a name starting with `.` as a directive, so no source can write this.
const END_OF_TEXT: &str = ".end_of_text";

pub(crate) fn is_vector(operand: &Operand) -> bool {
    matches!(operand, Operand::Reg(r) if r.size >= 16)
}

pub(crate) fn vector_slot(r: RegRef, i: u8) -> u16 {
    // Words 4 to 7 are the ymm upper half, and 8 to 15 the zmm one.
    let i = u16::from(i);
    let high = r.slot >= HIGH_XMM;
    match i {
        0..4 => r.slot + i,
        4..8 if high => WIDE_YMM + r.slot - HIGH_XMM + i - 4,
        4..8 => YMM_UPPER + r.slot - 32 + i - 4,
        _ if high => WIDE_ZMM + 8 * (16 + (r.slot - HIGH_XMM) / 4) + i - 8,
        _ => WIDE_ZMM + 8 * ((r.slot - 32) / 4) + i - 8,
    }
}

fn is_temp(slot: u16) -> bool {
    (FIRST_TEMP..LAST_TEMP).contains(&slot) || slot >= WIDE_TEMP
}

fn resolve(symbols: &HashMap<String, Addr>, expr: &Expr) -> Result<i64, String> {
    let undefined = |name| format!("undefined symbol `{name}` (not in lasm's C library either)");
    expr.value(symbols).map_err(undefined)
}

pub(crate) struct Instr<'a> {
    pub mnemonic: &'a str,
    pub size: Option<u8>,
    pub src_size: Option<u8>,
    pub operands: &'a [Operand],
}

pub(crate) struct Lowerer<'a> {
    pub(crate) item: &'a Item,
    pc: Addr,
    symbols: &'a HashMap<String, Addr>,
    pub(crate) program: Traits,
    pub tls_base: Addr,
    pub ops: Vec<Op>,
    next_temp: u16,
    items: &'a [Item],
    reads: Option<(usize, bool)>,
    saved: bool,
    pub save: bool,
    pub stored: bool,
    pub snapshot: bool,
    previous: Option<usize>,
    extra: Option<Block>,
    // The block at address + 1 a checked memory operand exits to when its address is past 4 GiB.
    trap: Option<Block>,
    pub check_addresses: bool,
    proven: HashSet<u16>,
    next: Addr,
    pcs: &'a [Addr],
    retest: usize,
    pub access: Option<Access>,
    pub(crate) evex: Evex,
}

fn gpr(slot: u16, size: u8) -> RegRef {
    RegRef {
        slot,
        size,
        high8: false,
    }
}

pub(crate) fn reg(slot: u16) -> Value {
    Value::Reg(Reg(slot))
}

fn split(value: u64) -> [Value; 2] {
    [Value::Imm(value as u32), Value::Imm((value >> 32) as u32)]
}

fn mask(size: u8) -> u32 {
    match size {
        1 => 0xFF,
        2 => 0xFFFF,
        _ => u32::MAX,
    }
}

impl Lowerer<'_> {
    pub(crate) fn error(&self, message: impl Into<String>) -> Diagnostic {
        self.item.error(message)
    }

    pub(crate) fn error_at(&self, operand: usize, message: impl Into<String>) -> Diagnostic {
        self.item.error_at(operand, message)
    }

    pub(crate) fn temp(&mut self) -> Reg {
        if self.program.wide && self.next_temp == LAST_TEMP {
            self.next_temp = WIDE_TEMP;
        }
        let t = Reg(self.next_temp);
        assert!(
            self.next_temp
                < if self.program.wide {
                    WIDE_SLOTS
                } else {
                    LAST_TEMP
                },
            "x86 lowering ran out of temps"
        );
        self.next_temp += 1;
        t
    }

    pub(crate) fn pc(&self) -> Addr {
        self.pc
    }

    pub(crate) fn push(&mut self, op: Op) {
        self.ops.push(op);
    }

    pub(crate) fn bin(&mut self, op: BinOp, a: Value, b: Value) -> Value {
        let dst = self.temp();
        self.push(Op::Bin { op, dst, a, b });
        Value::Reg(dst)
    }

    fn mov(&mut self, dst: u16, src: Value) {
        self.push(Op::Mov { dst: Reg(dst), src });
    }

    pub(crate) fn value(&self, expr: &Expr) -> Result<i64, Diagnostic> {
        resolve(self.symbols, expr).map_err(|m| {
            let crate::parser::ItemKind::Instr(crate::parser::Instruction { operands, .. }) =
                &self.item.kind
            else {
                return self.error(m);
            };
            let holds = |op: &Operand| -> bool {
                let op = match op {
                    Operand::Indirect(inner) => inner,
                    op => op,
                };
                match op {
                    Operand::Imm(e) | Operand::Target(e) => std::ptr::eq(e, expr),
                    Operand::Mem(mem) => std::ptr::eq(&mem.disp, expr),
                    _ => false,
                }
            };
            match operands.iter().position(holds) {
                Some(i) => self.error_at(i, m),
                None => self.error(m),
            }
        })
    }

    pub(crate) fn expect_operands(
        &self,
        operands: &[Operand],
        counts: &[usize],
    ) -> Result<(), Diagnostic> {
        if counts.contains(&operands.len()) {
            return Ok(());
        }
        let wanted: Vec<String> = counts.iter().map(ToString::to_string).collect();
        Err(self.error(format!(
            "expected {} operands, found {}",
            wanted.join(" or "),
            operands.len()
        )))
    }

    pub(crate) fn size(&self, instr: &Instr) -> Result<u8, Diagnostic> {
        if let Some(size) = instr.size {
            return Ok(size);
        }
        for operand in instr.operands {
            match operand {
                Operand::Reg(r) if r.size <= 8 => return Ok(r.size),
                Operand::Mem(Mem { size: Some(s), .. }) => return Ok(*s),
                _ => {}
            }
        }
        Err(self.error("operand size is ambiguous; add a size suffix or `PTR`"))
    }
}

pub(crate) fn ignored(items: &[Item]) -> usize {
    data::DIALECT.ignored_in(items)
}
