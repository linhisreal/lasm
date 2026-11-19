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
use lasm_asm::prelude::PRELUDE_LINE;
use lasm_ir::{
    Access, Addr, BinOp, Block, Diagnostic, Op, Program, Reg, Slot, SlotKind, Value, source_text,
};

use crate::avx512::Evex;
use crate::parser::{Expr, HIGH_XMM, Item, K, Mem, Operand, RegRef, vector};
pub(crate) use bits::BIT_OPS;
use emit::emit;
use labels::instruction_symbols;
use layout::{drop_ignored_sections, layout};
pub(crate) use machine::MACHINE_OPS;
use prelude::{PRELUDE, link_prelude};
pub use string::Repeat;
pub use string::string_op;

const RAX: u16 = 0;
const RCX: u16 = 2;
const RBX: u16 = 6;
const RSI: u16 = 12;
pub const RDI: u16 = 14;
const RDX: u16 = 4;
pub const RSP: u16 = 8;
const RBP: u16 = 10;
pub const MXCSR: u16 = 102;
pub const CONTROL: u16 = 103;
const YMM_UPPER: u16 = 104;
pub const SAVED_FLAGS: u16 = 168;
const DIRECTION: u16 = 169;
const FIRST_TEMP: u16 = 170;
const LAST_TEMP: u16 = 255;
// Two words each. The first is kept XOR the address of the `%fs` block, so it can start at 0.
const FS_BASE: u16 = 256;
const GS_BASE: u16 = 258;
const SLOTS: u16 = 260;
// AVX-512 programs have more slots: the mask registers, words 0 to 3 of zmm16 to zmm31 and two
// scratch registers, their words 4 to 7, words 8 to 15 of every register, then more temps.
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

/// Where a program's own labels are, if they can be laid out.
pub(crate) fn label_addresses(items: Vec<Item>) -> Option<HashMap<String, Addr>> {
    let items = dots(
        drop_ignored_sections(items).ok()?,
        instruction_symbols,
        &data::DIALECT,
    );
    let items = resolve_local_labels(items, instruction_symbols).ok()?;
    Some(layout(&items).0.symbols)
}

pub fn lower(
    items: Vec<Item>,
    src: &str,
    check_addresses: bool,
    debug: bool,
) -> Result<Program, Vec<Diagnostic>> {
    let one = |d: Diagnostic| vec![d];
    let items = drop_ignored_sections(items).map_err(one)?;
    let items = dots(items, instruction_symbols, &data::DIALECT);
    let user = items.len();
    let items = link_prelude(items);
    let items = resolve_local_labels(items, instruction_symbols).map_err(one)?;
    let (layout, early) = layout(&items);
    let (user_lines, prelude_lines): (Vec<&str>, Vec<&str>) =
        (src.lines().collect(), PRELUDE.lines().collect());
    let text = |index: usize, line: u32| -> String {
        if line == 0 {
            return "prelude: end of .text".to_string();
        }
        let (lines, prefix, line) = if index < user {
            (&user_lines, "", line)
        } else {
            (&prelude_lines, "prelude: ", line - PRELUDE_LINE)
        };
        let line = lines.get(line as usize - 1).copied().unwrap_or("");
        format!("{prefix}{}", source_text(line))
    };
    let mut program =
        emit(&items, &layout, early, &text, check_addresses, debug).map_err(|problems| {
            let labels = &items[..user.min(items.len())];
            problems
                .into_iter()
                .map(|d| lasm_asm::near::suggest_label(lasm_asm::prelude::locate(d), labels))
                .collect::<Vec<_>>()
        })?;
    for source in &mut program.sources {
        if source.text.starts_with("prelude: ") {
            source.line = 0;
        }
    }
    Ok(program)
}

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

fn err(item: &Item, message: impl Into<String>) -> Diagnostic {
    Diagnostic::new(item.line, item.col, message)
}

pub fn is_vector(operand: &Operand) -> bool {
    matches!(operand, Operand::Reg(r) if r.size >= 16)
}

// Words 4 to 7 are the ymm upper half, and 8 to 15 the zmm one.
pub fn vector_slot(r: RegRef, i: u8) -> u16 {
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
    let lookup = |name: &String| -> Result<i64, String> {
        symbols
            .get(name)
            .map(|&a| a as i64)
            .ok_or_else(|| format!("undefined symbol `{name}` (not in lasm's C library either)"))
    };
    let mut value = expr.offset;
    if let Some(sym) = &expr.sym {
        value = value.wrapping_add(lookup(sym)?);
    }
    if let Some(minus) = &expr.minus {
        value = value.wrapping_sub(lookup(minus)?);
    }
    Ok(value)
}

pub struct Instr<'a> {
    pub mnemonic: &'a str,
    pub size: Option<u8>,
    pub src_size: Option<u8>,
    pub operands: &'a [Operand],
}

pub struct Lowerer<'a> {
    pub(crate) item: &'a Item,
    pc: Addr,
    symbols: &'a HashMap<String, Addr>,
    pub tls_base: Addr,
    pub ops: Vec<Op>,
    next_temp: u16,
    items: &'a [Item],
    reads: Option<(usize, bool)>,
    saved: bool,
    pub save: bool,
    pub stored: bool,
    pub snapshot: bool,
    pub mxcsr: bool,
    previous: Option<usize>,
    extra: Option<Block>,
    // The block at address + 1 a checked memory operand exits to when its address is past 4 GiB.
    trap: Option<Block>,
    pub check_addresses: bool,
    direction: bool,
    pub adjust: bool,
    prctl: bool,
    moves_fs: bool,
    moves_gs: bool,
    proven: HashSet<u16>,
    /// The address of the instruction after this one.
    next: Addr,
    pcs: &'a [Addr],
    retest: usize,
    pub access: Option<Access>,
    /// The program has AVX-512 registers.
    pub wide: bool,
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
    pub fn error(&self, message: impl Into<String>) -> Diagnostic {
        err(self.item, message)
    }

    pub fn error_at(&self, operand: usize, message: impl Into<String>) -> Diagnostic {
        let col = self
            .item
            .operand_cols
            .get(operand)
            .copied()
            .unwrap_or(self.item.col);
        Diagnostic::new(self.item.line, col, message)
    }

    pub fn temp(&mut self) -> Reg {
        if self.wide && self.next_temp == LAST_TEMP {
            self.next_temp = WIDE_TEMP;
        }
        let t = Reg(self.next_temp);
        assert!(
            self.next_temp < if self.wide { WIDE_SLOTS } else { LAST_TEMP },
            "x86 lowering ran out of temps"
        );
        self.next_temp += 1;
        t
    }

    pub(crate) fn pc(&self) -> Addr {
        self.pc
    }

    pub fn push(&mut self, op: Op) {
        self.ops.push(op);
    }

    pub fn bin(&mut self, op: BinOp, a: Value, b: Value) -> Value {
        let dst = self.temp();
        self.push(Op::Bin { op, dst, a, b });
        Value::Reg(dst)
    }

    fn mov(&mut self, dst: u16, src: Value) {
        self.push(Op::Mov { dst: Reg(dst), src });
    }

    pub fn value(&self, expr: &Expr) -> Result<i64, Diagnostic> {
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

    pub fn expect_operands(
        &self,
        operands: &[Operand],
        counts: &[usize],
    ) -> Result<(), Diagnostic> {
        if counts.contains(&operands.len()) {
            return Ok(());
        }
        let wanted: Vec<String> = counts.iter().map(|c| c.to_string()).collect();
        Err(self.error(format!(
            "expected {} operands, found {}",
            wanted.join(" or "),
            operands.len()
        )))
    }

    pub fn size(&self, instr: &Instr) -> Result<u8, Diagnostic> {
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
