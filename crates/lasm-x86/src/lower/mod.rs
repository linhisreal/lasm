mod arith;
mod data;
mod labels;
mod layout;
mod operands;
mod prelude;
mod stack;
mod string;

use std::collections::{HashMap, HashSet};

use lasm_asm::blocks::BlockBuilder;
use lasm_asm::data::common;
use lasm_asm::data::data_directive;
use lasm_asm::labels::resolve_local_labels;
use lasm_asm::sections::{Section, Sections};
use lasm_ir::{
    Addr, Arch, BinOp, Block, DATA_BASE, Diagnostic, Op, Program, Reg, SimdOp, Slot, SlotKind,
    Source, TEXT_BASE, Terminator, Value, source_text,
};

use crate::flags;
use crate::parser::{Expr, Instruction, Item, ItemKind, Mem, Operand, RegRef};
use crate::sse;
use data::DIALECT;
use labels::{instruction_symbols, taken};
use layout::{Layout, drop_ignored_sections, layout};
use prelude::{PRELUDE, link_prelude};
pub use string::Repeat;
pub use string::string_op;

const RAX: u8 = 0;
const RCX: u8 = 2;
const RSI: u8 = 12;
pub const RDI: u8 = 14;
const RDX: u8 = 4;
pub const RSP: u8 = 8;
const RBP: u8 = 10;
pub const MXCSR: u8 = 102;
pub const CONTROL: u8 = 103;
const YMM_UPPER: u8 = 104;
pub const SAVED_FLAGS: u8 = 168;
const DIRECTION: u8 = 169;
const FIRST_TEMP: u8 = 170;
const LAST_TEMP: u8 = 255;

pub fn lower(items: Vec<Item>, src: &str, check_addresses: bool) -> Result<Program, Diagnostic> {
    let items = drop_ignored_sections(items)?;
    let user = items.len();
    let items = link_prelude(items);
    let items = resolve_local_labels(items, instruction_symbols)?;
    let layout = layout(&items)?;
    let (user_lines, prelude_lines): (Vec<&str>, Vec<&str>) =
        (src.lines().collect(), PRELUDE.lines().collect());
    let text = |index: usize, line: u32| -> String {
        if line == 0 {
            return "prelude: end of .text".to_string();
        }
        let (lines, prefix) = if index < user {
            (&user_lines, "")
        } else {
            (&prelude_lines, "prelude: ")
        };
        let line = lines.get(line as usize - 1).copied().unwrap_or("");
        format!("{prefix}{}", source_text(line))
    };
    let mut program = emit(&items, &layout, &text, check_addresses)?;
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

fn slots() -> Vec<Slot> {
    (0..=255u8)
        .map(|n| {
            let (name, kind) = match n {
                0..32 => {
                    let half = if n % 2 == 0 { "lo" } else { "hi" };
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
                _ => (format!("t{n}"), SlotKind::Temp),
            };
            Slot { name, kind }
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

/// The slot holding word `i` of an xmm or ymm register; words 4 to 7 are the ymm upper half.
pub fn vector_slot(r: RegRef, i: u8) -> u8 {
    if i < 4 {
        r.slot + i
    } else {
        YMM_UPPER + r.slot - 32 + i - 4
    }
}

fn emit(
    items: &[Item],
    layout: &Layout,
    text: &dyn Fn(usize, u32) -> String,
    check_addresses: bool,
) -> Result<Program, Diagnostic> {
    let mut sources = Vec::new();
    let mut labels = Vec::new();
    let mut sections = Sections::new();
    let mut pc = TEXT_BASE;
    let mut data = Vec::new();
    let mut rodata = Vec::new();
    let mut builder = BlockBuilder::default();
    let mut proven = HashSet::new();
    let symbols = &layout.symbols;
    let plan = flags::analyze(items)?;
    let uses = |name: &dyn Fn(&str) -> bool| {
        (items.iter())
            .any(|item| matches!(&item.kind, ItemKind::Instr(Instruction { mnemonic, .. }) if name(mnemonic)))
    };
    let mxcsr = uses(&|m| m.ends_with("mxcsr"));
    let direction = uses(&|m| m == "std");
    let mut next_pc = TEXT_BASE;
    let pcs: Vec<Addr> = items
        .iter()
        .map(|item| {
            let pc = next_pc;
            if matches!(item.kind, ItemKind::Instr(Instruction { .. })) {
                next_pc += 4;
            }
            pc
        })
        .collect();

    for (index, item) in items.iter().enumerate() {
        if sections.apply(item)? {
            continue;
        }
        let section = sections.current;
        match &item.kind {
            ItemKind::Label(name) => {
                if section == Section::Text {
                    labels.push((
                        pc,
                        name.split_once('#')
                            .map_or(name.as_str(), |(n, _)| n)
                            .to_string(),
                    ));
                }
            }
            ItemKind::Directive { name, args } => {
                if common(item, name, args)?.is_some() {
                    continue;
                }
                let out = match section {
                    Section::Data => &mut data,
                    Section::Rodata => &mut rodata,
                    _ => continue,
                };
                let here = match section {
                    Section::Data => DATA_BASE as i64 + out.len() as i64,
                    _ => layout.rodata_base as i64 + out.len() as i64,
                };
                let resolve = |e: &Expr| resolve(symbols, e, here);
                data_directive(&DIALECT, item, name, args, out, &resolve)?;
            }
            ItemKind::Instr(Instruction {
                mnemonic,
                size,
                src_size,
                operands,
            }) => {
                if layout.block_starts.contains(&pc) {
                    builder.split(pc);
                    proven.clear();
                }
                let mut lowerer = Lowerer {
                    item,
                    pc,
                    symbols,
                    tls_base: layout.tls_base,
                    ops: Vec::new(),
                    next_temp: FIRST_TEMP,
                    items,
                    reads: plan.readers.get(&index).copied(),
                    saved: plan.saved.contains(&index),
                    save: plan.saves.contains(&index),
                    stored: false,
                    snapshot: plan.snapshot.contains(&index) || plan.saves.contains(&index),
                    mxcsr,
                    previous: plan.previous.get(&index).copied().flatten(),
                    extra: None,
                    trap: None,
                    check_addresses,
                    direction,
                    proven: std::mem::take(&mut proven),
                    pcs: &pcs,
                    retest: 0,
                };
                let instr = Instr {
                    mnemonic,
                    size: *size,
                    src_size: *src_size,
                    operands,
                };
                let term = lowerer.instr(&instr)?;
                proven = std::mem::take(&mut lowerer.proven);
                for w in lowerer.ops.iter().flat_map(Op::writes) {
                    proven.retain(|&slot| w.0 & !1 != slot);
                }
                if term.is_some() {
                    proven.clear();
                }
                if lowerer.save && !lowerer.stored {
                    lowerer.ops.push(Op::Mov {
                        dst: Reg(SAVED_FLAGS),
                        src: Value::Imm(0),
                    });
                }
                let adjacent = plan.readers.get(&index).is_some_and(|&(producer, _)| {
                    pcs[producer] + 4 == pc && !layout.block_starts.contains(&pc)
                });
                let split = if adjacent { lowerer.retest } else { 0 };
                let mut rest = lowerer.ops.split_off(split);
                let mut ops = lowerer.ops;
                ops.push(Op::Source(sources.len() as u32));
                ops.append(&mut rest);
                sources.push(Source {
                    addr: pc,
                    line: item.line,
                    text: text(index, item.line),
                    note: crate::describe::describe(mnemonic, operands),
                });
                builder.push(pc, ops, term);
                builder.blocks.extend(lowerer.extra);
                builder.blocks.extend(lowerer.trap);
                pc += 4;
            }
        }
    }
    builder.finish(pc);

    let mut image = data;
    image.resize(image.len().next_multiple_of(16), 0);
    image.extend(rodata);
    debug_assert_eq!(image.len(), layout.image_len);
    // Linux starts `_start` 8 bytes below where `main` expects rsp, at a zero argc.
    let entry = match (symbols.get("_start"), symbols.get("main")) {
        (Some(&start), _) => {
            let stub = pc + 2;
            builder.blocks.push(Block {
                addr: stub,
                ops: vec![Op::Bin {
                    op: BinOp::Sub,
                    dst: Reg(RSP),
                    a: Value::Reg(Reg(RSP)),
                    b: Value::Imm(8),
                }],
                term: Terminator::Jump(start),
            });
            stub
        }
        (None, Some(&main)) => main,
        (None, None) => TEXT_BASE,
    };
    Ok(Program {
        arch: Arch::X86_64,
        entry,
        rodata: layout.rodata_base..(DATA_BASE + layout.image_len as Addr),
        data: image,
        bss_size: layout.bss_size,
        blocks: builder.blocks,
        slots: slots(),
        sources,
        labels,
        taken: taken(items, symbols),
        exit: Reg(0),
    })
}

fn resolve(symbols: &HashMap<String, Addr>, expr: &Expr, here: i64) -> Result<i64, String> {
    let lookup = |name: &String| -> Result<i64, String> {
        if name == "." {
            return Ok(here);
        }
        symbols
            .get(name)
            .map(|&a| a as i64)
            .ok_or_else(|| format!("undefined symbol `{name}` (lasm links no libc)"))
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
    next_temp: u8,
    items: &'a [Item],
    reads: Option<(usize, bool)>,
    /// Whether this reader reads the saved flags, not a known producer's.
    saved: bool,
    /// Whether this producer saves its flags for readers that can't know it.
    pub save: bool,
    pub stored: bool,
    pub snapshot: bool,
    /// Whether the program touches MXCSR, so float ops take the control word and record the
    /// exceptions they raise.
    pub mxcsr: bool,
    previous: Option<usize>,
    extra: Option<Block>,
    // The block at address + 1 a checked memory operand exits to when its address is past 4 GiB.
    trap: Option<Block>,
    pub check_addresses: bool,
    // Whether the program sets the direction flag, so string instructions must read it.
    direction: bool,
    // Base registers this block has already shown to fit in 32 signed bits.
    proven: HashSet<u8>,
    pcs: &'a [Addr],
    retest: usize,
}

fn gpr(slot: u8, size: u8) -> RegRef {
    RegRef {
        slot,
        size,
        high8: false,
    }
}

fn reg(slot: u8) -> Value {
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
        let t = Reg(self.next_temp);
        assert!(self.next_temp < LAST_TEMP, "x86 lowering ran out of temps");
        self.next_temp += 1;
        t
    }

    pub fn push(&mut self, op: Op) {
        self.ops.push(op);
    }

    pub fn bin(&mut self, op: BinOp, a: Value, b: Value) -> Value {
        let dst = self.temp();
        self.push(Op::Bin { op, dst, a, b });
        Value::Reg(dst)
    }

    fn mov(&mut self, dst: u8, src: Value) {
        self.push(Op::Mov { dst: Reg(dst), src });
    }

    pub fn value(&self, expr: &Expr) -> Result<i64, Diagnostic> {
        resolve(self.symbols, expr, self.pc as i64).map_err(|m| self.error(m))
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

    /// The operand size: the suffix or `PTR` size, else the first general register's size.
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

    fn instr(&mut self, instr: &Instr) -> Result<Option<Terminator>, Diagnostic> {
        let ops = instr.operands;
        let mnemonic = instr.mnemonic;
        match mnemonic {
            "nop" | "endbr64" => {}
            "std" | "cld" => {
                if self.direction {
                    self.push(Op::Mov {
                        dst: Reg(DIRECTION),
                        src: Value::Imm((mnemonic == "std") as u32),
                    });
                }
            }
            END_OF_TEXT => return Ok(Some(Terminator::EndOfText)),
            "syscall" => self.push(Op::Syscall {
                reads: [0, 1, 14, 15, 12, 13, 4, 5, 20, 21, 16, 17, 18, 19]
                    .map(Reg)
                    .to_vec(),
                writes: vec![Reg(0), Reg(1)],
            }),
            "ud2" | "hlt" => self.push(Op::Trap(format!("illegal instruction `{mnemonic}`"))),
            "mov" | "movabs" => {
                self.expect_operands(ops, &[2])?;
                let size = self.size(instr)?;
                let words = self.read(&ops[1], size)?;
                self.write(&ops[0], size, &words)?;
            }
            "movq" | "movd" => {
                self.expect_operands(ops, &[2])?;
                let size = if mnemonic == "movq" { 8 } else { 4 };
                let words = self.read(&ops[1], size)?;
                self.write(&ops[0], size, &words)?;
            }
            "movdqu" | "movdqa" | "movups" | "movaps" | "movupd" | "movapd" => {
                self.expect_operands(ops, &[2])?;
                if !ops.iter().any(is_vector) {
                    return Err(self.error(format!("`{mnemonic}` needs an xmm register")));
                }
                let words = self.read(&ops[1], 16)?;
                self.write(&ops[0], 16, &words)?;
            }
            "pxor" | "xorps" | "xorpd"
                if ops.len() == 2 && is_vector(&ops[0]) && ops[0] == ops[1] =>
            {
                self.write(&ops[0], 16, &[Value::Imm(0); 4])?;
            }
            "bts" | "btr" | "btc" => {
                self.expect_operands(ops, &[2])?;
                let size = self.size(instr)?;
                let Operand::Imm(expr) = &ops[1] else {
                    return Err(self.error_at(1, "the bit index must be an immediate"));
                };
                let bit = self.value(expr)? as u32 & (8 * size as u32 - 1);
                let mut words = self.read(&ops[0], size)?;
                let (word, mask) = ((bit / 32) as usize, 1u32 << (bit % 32));
                if self.save {
                    let old = self.bin(BinOp::Srl, words[word], Value::Imm(bit % 32));
                    let old = self.bin(BinOp::And, old, Value::Imm(1));
                    self.save_word(old, 0b11110);
                }
                words[word] = match mnemonic {
                    "bts" => self.bin(BinOp::Or, words[word], Value::Imm(mask)),
                    "btr" => self.bin(BinOp::And, words[word], Value::Imm(!mask)),
                    _ => self.bin(BinOp::Xor, words[word], Value::Imm(mask)),
                };
                self.write(&ops[0], size, &words)?;
            }
            "movzx" | "movsx" | "movsxd" => {
                self.expect_operands(ops, &[2])?;
                let to = self.size(instr)?;
                let from = match (instr.src_size, &ops[1]) {
                    (Some(s), _) => s,
                    (None, Operand::Reg(r)) => r.size,
                    (None, Operand::Mem(Mem { size: Some(s), .. })) => *s,
                    _ if mnemonic == "movsxd" => 4,
                    _ => return Err(self.error("source size is ambiguous; add a size suffix")),
                };
                let word = self.read(&ops[1], from)?[0];
                let words = if mnemonic == "movzx" {
                    vec![word, Value::Imm(0)]
                } else {
                    self.sign_extend(word, from, to)
                };
                self.write(&ops[0], to, &words)?;
            }
            "imul" if ops.len() > 1 => {
                self.expect_operands(ops, &[2, 3])?;
                let size = self.size(instr)?;
                let (x, y) = if ops.len() == 3 {
                    (&ops[1], &ops[2])
                } else {
                    (&ops[0], &ops[1])
                };
                let a = self.read(x, size)?;
                let b = self.read(y, size)?;
                let product = self.mul_low(&a, &b);
                if self.save {
                    self.save_imul(&a, &b, size);
                }
                self.write(&ops[0], size, &product)?;
            }
            "mul" | "imul" => {
                self.expect_operands(ops, &[1])?;
                let size = self.size(instr)?;
                self.widening_mul(mnemonic == "imul", &ops[0], size)?;
            }
            "div" | "idiv" => {
                self.expect_operands(ops, &[1])?;
                let size = self.size(instr)?;
                self.divide(mnemonic == "idiv", &ops[0], size)?;
            }
            "shl" | "sal" | "shr" | "sar" | "rol" | "ror" => {
                self.expect_operands(ops, &[1, 2])?;
                let size = self.size(instr)?;
                self.shift(mnemonic, ops, size)?;
            }
            "cbw" | "cwde" | "cdqe" | "cwd" | "cdq" | "cqo" => {
                let (from, to) = match mnemonic {
                    "cbw" => (1, 2),
                    "cwde" | "cwd" => (2, 4),
                    _ => (4, 8),
                };
                if mnemonic == "cqo" {
                    let sign = self.bin(BinOp::Sra, reg(RAX + 1), Value::Imm(31));
                    self.write_reg(gpr(RDX, 8), 8, &[sign, sign]);
                    return Ok(None);
                }
                let source = self.read_reg(gpr(RAX, from), from)[0];
                let wide = self.sign_extend(source, from, to.max(4));
                if matches!(mnemonic, "cbw" | "cwde" | "cdqe") {
                    self.write_reg(gpr(RAX, to), to, &wide);
                } else {
                    let size = if mnemonic == "cwd" { 2 } else { from };
                    let sign =
                        self.bin(BinOp::Sra, *wide.last().unwrap_or(&source), Value::Imm(31));
                    self.write_reg(gpr(RDX, size), size, &[sign, sign]);
                }
            }
            "lea" => {
                self.expect_operands(ops, &[2])?;
                let Operand::Mem(mem) = &ops[1] else {
                    return Err(self.error_at(1, "`lea` needs a memory operand"));
                };
                let size = self.size(instr)?;
                let words = self.effective_address(mem, size)?;
                self.write(&ops[0], size, &words)?;
            }
            "add" | "sub" | "and" | "or" | "xor" | "cmp" | "test" | "adc" | "sbb" => {
                self.expect_operands(ops, &[2])?;
                let size = self.size(instr)?;
                let a = self.read(&ops[0], size)?;
                let b = self.read(&ops[1], size)?;
                let carry = if matches!(mnemonic, "adc" | "sbb") {
                    let flags = self.flags()?;
                    let test = self.test("b", &flags)?;
                    let bit = self.set(test);
                    Some([bit, Value::Imm(0)])
                } else {
                    None
                };
                let result = match mnemonic {
                    "add" | "adc" => self.add(&a, &b),
                    "sub" | "cmp" | "sbb" => self.sub(&a, &b),
                    "and" | "test" => self.logic(BinOp::And, &a, &b),
                    "or" => self.logic(BinOp::Or, &a, &b),
                    _ => self.logic(BinOp::Xor, &a, &b),
                };
                let result = match carry {
                    Some(bit) if mnemonic == "adc" => self.add(&result, &bit[..a.len()]),
                    Some(bit) => self.sub(&result, &bit[..a.len()]),
                    None => result,
                };
                if self.snapshot {
                    let r = self.narrow(result.clone(), size);
                    self.record(&a, &b, &r);
                }
                if !matches!(mnemonic, "cmp" | "test") {
                    self.write(&ops[0], size, &result)?;
                }
            }
            "crc32" => {
                self.expect_operands(ops, &[2])?;
                let width = match &ops[0] {
                    Operand::Reg(r) if matches!(r.size, 4 | 8) => r.size,
                    _ => return Err(self.error_at(0, "`crc32` writes a 32- or 64-bit register")),
                };
                let size = match (instr.size, &ops[1]) {
                    (Some(size), _) => size,
                    (None, Operand::Reg(r)) => r.size,
                    (None, Operand::Mem(Mem { size: Some(s), .. })) => *s,
                    _ => {
                        return Err(
                            self.error("operand size is ambiguous; add a size suffix or `PTR`")
                        );
                    }
                };
                let crc = self.read(&ops[0], 4)?[0];
                let mut data = self.read(&ops[1], size)?;
                data.resize(2, Value::Imm(0));
                let out = self.simd_call(SimdOp::Crc, size * 8, 1, [vec![crc], data].concat());
                let words = [out[0], Value::Imm(0)];
                self.write(&ops[0], width, &words[..width as usize / 4])?;
            }
            "popcnt" => {
                self.expect_operands(ops, &[2])?;
                let size = self.size(instr)?;
                let src = self.read(&ops[1], size)?;
                let counts: Vec<Value> = src.iter().map(|&w| self.count_bits(w)).collect();
                let mut result = vec![counts[0]];
                if let Some(&high) = counts.get(1) {
                    result[0] = self.bin(BinOp::Add, counts[0], high);
                    result.push(Value::Imm(0));
                }
                self.record(&src, &src, &result);
                self.write(&ops[0], size, &result)?;
            }
            "not" | "neg" | "inc" | "dec" => {
                self.expect_operands(ops, &[1])?;
                let size = self.size(instr)?;
                let a = self.read(&ops[0], size)?;
                let words = if size == 8 { 2 } else { 1 };
                let zero = [Value::Imm(0); 2];
                let one = split(1);
                let (x, y): (&[Value], &[Value]) = match mnemonic {
                    "neg" => (&zero[..words], &a),
                    "not" => (&a, &[Value::Imm(u32::MAX); 2][..words]),
                    _ => (&a, &one[..words]),
                };
                let result = match mnemonic {
                    "not" => self.logic(BinOp::Xor, x, y),
                    "inc" => self.add(x, y),
                    _ => self.sub(x, y),
                };
                if self.snapshot {
                    let r = self.narrow(result.clone(), size);
                    self.record(x, y, &r);
                }
                self.write(&ops[0], size, &result)?;
            }
            _ if flags::condition(mnemonic).is_some() => {
                let name = flags::condition(mnemonic).unwrap_or_default();
                let flags = self.flags()?;
                let test = self.test(name, &flags)?;
                return self.conditional(mnemonic, test, instr);
            }
            "xchg" => {
                self.expect_operands(ops, &[2])?;
                let size = self.size(instr)?;
                let a = self.read(&ops[0], size)?;
                let a = self.stash(a);
                let b = self.read(&ops[1], size)?;
                let b = self.stash(b);
                self.write(&ops[0], size, &b)?;
                self.write(&ops[1], size, &a)?;
            }
            "push" => {
                self.expect_operands(ops, &[1])?;
                let words = match &ops[0] {
                    Operand::Imm(expr) => split(self.value(expr)? as u64).to_vec(),
                    other => self.read(other, 8)?,
                };
                let words = self.stash(words);
                self.push_words(&words);
            }
            "pop" => {
                self.expect_operands(ops, &[1])?;
                let words = self.pop_words();
                self.write(&ops[0], 8, &words)?;
            }
            "leave" => {
                self.mov(RSP, reg(RBP));
                self.mov(RSP + 1, reg(RBP + 1));
                let words = self.pop_words();
                self.mov(RBP, words[0]);
                self.mov(RBP + 1, words[1]);
            }
            "call" => {
                self.expect_operands(ops, &[1])?;
                let target = self.target(&ops[0])?;
                self.push_words(&split(self.pc as u64 + 4));
                return Ok(Some(match target {
                    Ok(addr) => Terminator::Jump(addr),
                    Err(base) => Terminator::JumpIndirect {
                        base,
                        offset: 0,
                        link: None,
                    },
                }));
            }
            "jmp" => {
                self.expect_operands(ops, &[1])?;
                return Ok(Some(match self.target(&ops[0])? {
                    Ok(addr) => Terminator::Jump(addr),
                    Err(base) => Terminator::JumpIndirect {
                        base,
                        offset: 0,
                        link: None,
                    },
                }));
            }
            "ret" => {
                self.expect_operands(ops, &[0, 1])?;
                let words = self.pop_words();
                if let Some(Operand::Imm(expr)) = ops.first() {
                    let extra = self.value(expr)?;
                    self.adjust_rsp(extra);
                }
                let Value::Reg(base) = words[0] else {
                    unreachable!("popped words are temps")
                };
                return Ok(Some(Terminator::JumpIndirect {
                    base,
                    offset: 0,
                    link: None,
                }));
            }
            "vzeroupper" | "vzeroall" => self.sse(instr)?,
            _ if !ops.is_empty() && sse::handles(mnemonic) => self.sse(instr)?,
            _ if ops.is_empty() && string_op(mnemonic).is_some() => {
                let op = string_op(mnemonic).expect("checked above");
                return self.string(op);
            }
            _ if mnemonic.starts_with("rep") => {
                return Err(self.error(format!("string instruction `{mnemonic}` is not supported")));
            }
            _ if ops.iter().any(is_vector) => {
                return Err(self.error(format!("SSE instruction `{mnemonic}` is not supported")));
            }
            _ => return Err(self.error(format!("unknown instruction `{mnemonic}`"))),
        }
        Ok(None)
    }
}
