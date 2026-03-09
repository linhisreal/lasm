mod data;
mod labels;
mod layout;
mod prelude;
mod syscalls;

use std::collections::HashMap;

use lasm_asm::blocks::BlockBuilder;
use lasm_asm::data::{bss_directive, data_directive, text_directive};
use lasm_asm::labels::resolve_local_labels;
use lasm_ir::{
    Addr, Arch, BinOp, Cond, Diagnostic, Op, Program, Reg, Slot, SlotKind, Source, TEXT_BASE,
    Terminator, Value, source_text,
};

use crate::ext::FIRST_TEMP;
use crate::parser::{ABI, Arg, Expr, FABI, Instruction, Item, ItemKind, Operand};
use data::DIALECT;
use labels::{instruction_symbols, taken};
use layout::{Section, common, is_section_switch, layout, section_switch};
use prelude::{PRELUDE, link_prelude};
use syscalls::narrow_syscalls;

pub fn lower(
    items: &[Item],
    src: &str,
    abi: Option<crate::FloatAbi>,
) -> Result<Program, Diagnostic> {
    let items: Vec<Item> = items
        .iter()
        .map(crate::ext::expand_compressed)
        .collect::<Result<_, _>>()?;
    let user = items.len();
    let items = link_prelude(items, abi);
    let items = &resolve_local_labels(items, instruction_symbols)?;
    let layout = layout(items)?;
    let fcsr = items.iter().any(touches_fcsr);
    let doubles = items
        .iter()
        .filter_map(crate::float::double_written)
        .fold(0, |mask, f| mask | 1 << f);
    let counts = items.iter().any(crate::ext::reads_count);
    let mut pending = 0;
    let mut data = Vec::new();
    let mut bss_size = 0;
    let mut section = Section::Text;
    let mut pc = TEXT_BASE;
    let resolve = |e: &Expr| -> Result<i64, String> {
        let addr = |name: &String| {
            layout
                .symbols
                .get(name)
                .copied()
                .ok_or_else(|| format!("undefined symbol `{name}`"))
        };
        let mut value = e.offset as u32;
        if let Some(sym) = &e.sym {
            value = value.wrapping_add(addr(sym)?);
        }
        if let Some(minus) = &e.minus {
            value = value.wrapping_sub(addr(minus)?);
        }
        Ok(value as i64)
    };
    let mut builder = BlockBuilder::default();
    let (user_lines, prelude_lines): (Vec<&str>, Vec<&str>) =
        (src.lines().collect(), PRELUDE.lines().collect());
    let mut sources = Vec::new();
    let mut labels = Vec::new();

    for (index, item) in items.iter().enumerate() {
        match &item.kind {
            ItemKind::Label(name) => {
                if section == Section::Text {
                    labels.push((pc, shown_label(name)));
                }
            }
            _ if section == Section::Drop && !is_section_switch(item) => {}
            ItemKind::Directive { name, args } => {
                if let Some(next) = section_switch(name, args) {
                    section = next;
                    continue;
                }
                let ctx = Ctx {
                    item,
                    symbols: Some(&layout.symbols),
                    pcrel: Some(&layout.pcrel),
                    pc,
                    fcsr,
                    doubles,
                };
                if name == ".comm" || name == ".lcomm" {
                    bss_size = common(&ctx, args, bss_size)?.1;
                    continue;
                }
                match section {
                    Section::Text => text_directive(&DIALECT, item, name)?,
                    Section::Data => {
                        data_directive(&DIALECT, item, name, args, &mut data, &resolve)?
                    }
                    Section::Bss => {
                        bss_size =
                            bss_directive(&DIALECT, item, name, args, bss_size as u64)? as u32
                    }
                    Section::Drop => {}
                }
            }
            ItemKind::Instr(Instruction { mnemonic, operands }) => {
                if section != Section::Text {
                    return Err(Diagnostic::new(
                        item.line,
                        item.col,
                        "instructions belong in .text",
                    ));
                }
                if layout.block_starts.contains(&pc) {
                    if pending > 0 {
                        builder.extend(crate::ext::count(pending));
                        pending = 0;
                    }
                    builder.split(pc);
                }
                let ctx = Ctx {
                    item,
                    symbols: Some(&layout.symbols),
                    pcrel: Some(&layout.pcrel),
                    pc,
                    fcsr,
                    doubles,
                };
                let (mut ops, term) = lower_instr(&ctx, mnemonic, operands)?;
                if counts {
                    pending += crate::ext::hardware_size(&ctx, mnemonic, operands);
                    let before = if term.is_some() {
                        std::mem::take(&mut pending)
                    } else if crate::ext::reads_count(item) {
                        std::mem::replace(&mut pending, 1) - 1
                    } else {
                        0
                    };
                    if before > 0 {
                        ops.splice(0..0, crate::ext::count(before));
                    }
                }
                ops.insert(0, Op::Source(sources.len() as u32));
                let (line, text) = match (index < user, item.line) {
                    (_, 0) => (0, "prelude: end of .text".to_string()),
                    (true, line) => {
                        let text = user_lines.get(line as usize - 1).copied().unwrap_or("");
                        (line, source_text(text))
                    }
                    (false, line) => {
                        let text = prelude_lines.get(line as usize - 1).copied().unwrap_or("");
                        (0, format!("prelude: {}", source_text(text)))
                    }
                };
                sources.push(Source {
                    addr: pc,
                    line,
                    text,
                    note: crate::describe::describe(mnemonic, operands),
                });
                builder.push(pc, ops, term);
                pc += 4;
            }
        }
    }
    if pending > 0 {
        builder.extend(crate::ext::count(pending));
    }
    builder.finish(pc);
    for block in &mut builder.blocks {
        narrow_syscalls(block);
    }

    let entry = ["_start", "main"]
        .iter()
        .find_map(|name| layout.symbols.get(*name).copied())
        .unwrap_or(TEXT_BASE);
    Ok(Program {
        arch: Arch::Riscv32,
        entry,
        data,
        bss_size,
        rodata: 0..0,
        blocks: builder.blocks,
        slots: slots(),
        sources,
        labels,
        taken: taken(items, &layout.symbols),
        exit: Reg(10),
    })
}

// x0-x31, then f0-f31 as two words each, the float CSR state, and temps.
fn slots() -> Vec<Slot> {
    let register = |name: String| Slot {
        name,
        kind: SlotKind::Register,
    };
    let mut slots: Vec<Slot> = ABI.iter().map(|name| register(name.to_string())).collect();
    for name in FABI {
        slots.push(register(format!("{name}_0")));
        slots.push(register(format!("{name}_1")));
    }
    for name in [
        "fflags",
        "frm",
        "control",
        "reservation",
        "instret",
        "instreth",
    ] {
        slots.push(register(name.to_string()));
    }
    slots.extend((FIRST_TEMP..=255).map(|n| Slot {
        name: format!("t{n}"),
        kind: SlotKind::Temp,
    }));
    slots
}

// The parser reads a name starting with `.` as a directive, so no source can write this.
const END_OF_TEXT: &str = ".end_of_text";

// Programs that never read or set the float CSRs round to nearest and skip tracking exceptions.
fn touches_fcsr(item: &Item) -> bool {
    let ItemKind::Instr(Instruction { mnemonic, operands }) = &item.kind else {
        return false;
    };
    if matches!(
        mnemonic.as_str(),
        "frflags" | "fsflags" | "fsflagsi" | "frrm" | "fsrm" | "fsrmi" | "frcsr" | "fscsr"
    ) {
        return true;
    }
    let at = usize::from(mnemonic.starts_with("csrr"));
    mnemonic.starts_with("csr")
        && match operands.get(at) {
            Some(Operand::Sym(name, 0)) => matches!(name.as_str(), "fflags" | "frm" | "fcsr"),
            Some(Operand::Imm(n)) => (1..=3).contains(n),
            _ => false,
        }
}

fn shown_label(name: &str) -> String {
    name.split_once('#').map_or(name, |(n, _)| n).to_string()
}

pub(crate) struct Ctx<'a> {
    item: &'a Item,
    symbols: Option<&'a HashMap<String, Addr>>,
    pcrel: Option<&'a HashMap<Addr, Addr>>,
    pc: Addr,
    pub(crate) fcsr: bool,
    pub(crate) doubles: u32,
}

fn hi(addr: Addr) -> i64 {
    (addr.wrapping_add(0x800) >> 12) as i64
}

fn lo(addr: Addr) -> i64 {
    ((addr << 20) as i32 >> 20) as i64
}

fn imm_value(v: i64) -> Value {
    Value::Imm(v as u32)
}

pub(crate) type Lowered = (Vec<Op>, Option<Terminator>);

fn mov(dst: Reg, src: Value) -> Vec<Op> {
    if dst == Reg(0) {
        vec![]
    } else {
        vec![Op::Mov { dst, src }]
    }
}

fn bin(op: BinOp, dst: Reg, a: Value, b: Value) -> Vec<Op> {
    if dst == Reg(0) {
        vec![]
    } else {
        vec![Op::Bin { op, dst, a, b }]
    }
}

fn r_type(mnemonic: &str) -> Option<BinOp> {
    Some(match mnemonic {
        "add" => BinOp::Add,
        "sub" => BinOp::Sub,
        "sll" => BinOp::Sll,
        "slt" => BinOp::Slt,
        "sltu" => BinOp::Sltu,
        "xor" => BinOp::Xor,
        "srl" => BinOp::Srl,
        "sra" => BinOp::Sra,
        "or" => BinOp::Or,
        "and" => BinOp::And,
        "mul" => BinOp::Mul,
        "mulh" => BinOp::Mulh,
        "mulhsu" => BinOp::Mulhsu,
        "mulhu" => BinOp::Mulhu,
        "div" => BinOp::Div,
        "divu" => BinOp::Divu,
        "rem" => BinOp::Rem,
        "remu" => BinOp::Remu,
        _ => return None,
    })
}

fn i_type(mnemonic: &str) -> Option<(BinOp, i64, i64)> {
    Some(match mnemonic {
        "addi" => (BinOp::Add, -2048, 2047),
        "slti" => (BinOp::Slt, -2048, 2047),
        "sltiu" => (BinOp::Sltu, -2048, 2047),
        "xori" => (BinOp::Xor, -2048, 2047),
        "ori" => (BinOp::Or, -2048, 2047),
        "andi" => (BinOp::And, -2048, 2047),
        "slli" => (BinOp::Sll, 0, 31),
        "srli" => (BinOp::Srl, 0, 31),
        "srai" => (BinOp::Sra, 0, 31),
        _ => return None,
    })
}

// `zero` compares against x0, `Some(true)` putting it first: `blez a0` is `bge x0, a0`.
fn branch(mnemonic: &str) -> Option<(Cond, bool, Option<bool>)> {
    Some(match mnemonic {
        "beq" => (Cond::Eq, false, None),
        "bne" => (Cond::Ne, false, None),
        "blt" => (Cond::Lt, false, None),
        "bge" => (Cond::Ge, false, None),
        "bltu" => (Cond::Ltu, false, None),
        "bgeu" => (Cond::Geu, false, None),
        "bgt" => (Cond::Lt, true, None),
        "ble" => (Cond::Ge, true, None),
        "bgtu" => (Cond::Ltu, true, None),
        "bleu" => (Cond::Geu, true, None),
        "beqz" => (Cond::Eq, false, Some(false)),
        "bnez" => (Cond::Ne, false, Some(false)),
        "bltz" => (Cond::Lt, false, Some(false)),
        "bgez" => (Cond::Ge, false, Some(false)),
        "blez" => (Cond::Ge, false, Some(true)),
        "bgtz" => (Cond::Lt, false, Some(true)),
        _ => return None,
    })
}

fn load(mnemonic: &str) -> Option<(u8, bool)> {
    Some(match mnemonic {
        "lb" => (1, true),
        "lh" => (2, true),
        "lw" => (4, false),
        "lbu" => (1, false),
        "lhu" => (2, false),
        _ => return None,
    })
}

fn store(mnemonic: &str) -> Option<u8> {
    Some(match mnemonic {
        "sb" => 1,
        "sh" => 2,
        "sw" => 4,
        _ => return None,
    })
}

fn lower_instr(ctx: &Ctx, mnemonic: &str, ops: &[Operand]) -> Result<Lowered, Diagnostic> {
    let next = ctx.pc + 4;
    let none = |ops: Vec<Op>| Ok((ops, None));

    if let Some(op) = r_type(mnemonic) {
        ctx.expect_count(ops, &[3])?;
        return none(bin(
            op,
            ctx.reg(ops, 0)?,
            ctx.value(ops, 1)?,
            ctx.value(ops, 2)?,
        ));
    }
    if let Some((op, min, max)) = i_type(mnemonic) {
        ctx.expect_count(ops, &[3])?;
        let imm = imm_value(ctx.imm(ops, 2, min, max)?);
        return none(bin(op, ctx.reg(ops, 0)?, ctx.value(ops, 1)?, imm));
    }
    if let Some((size, signed)) = load(mnemonic) {
        ctx.expect_count(ops, &[2])?;
        let dst = ctx.reg(ops, 0)?;
        if let Operand::Sym(..) = ops[1] {
            let addr = Value::Imm(ctx.target(ops, 1)?);
            if dst == Reg(0) {
                return none(vec![]);
            }
            return none(vec![
                Op::Mov { dst, src: addr },
                Op::Load {
                    dst,
                    base: dst,
                    offset: 0,
                    size,
                    signed,
                },
            ]);
        }
        let (base, offset) = ctx.mem(ops, 1)?;
        if dst == Reg(0) {
            return none(vec![]);
        }
        return none(vec![Op::Load {
            dst,
            base,
            offset,
            size,
            signed,
        }]);
    }
    if let Some(size) = store(mnemonic) {
        if let [_, Operand::Sym(..), _] = ops {
            let scratch = ctx.reg(ops, 2)?;
            return none(vec![
                Op::Mov {
                    dst: scratch,
                    src: Value::Imm(ctx.target(ops, 1)?),
                },
                Op::Store {
                    src: ctx.value(ops, 0)?,
                    base: scratch,
                    offset: 0,
                    size,
                },
            ]);
        }
        ctx.expect_count(ops, &[2])?;
        let (base, offset) = ctx.mem(ops, 1)?;
        return none(vec![Op::Store {
            src: ctx.value(ops, 0)?,
            base,
            offset,
            size,
        }]);
    }
    if let Some((cond, swap, zero)) = branch(mnemonic) {
        let (a, b, target) = match zero {
            None => {
                ctx.expect_count(ops, &[3])?;
                (ctx.value(ops, 0)?, ctx.value(ops, 1)?, ctx.target(ops, 2)?)
            }
            Some(zero_first) => {
                ctx.expect_count(ops, &[2])?;
                let reg = ctx.value(ops, 0)?;
                let zero = Value::Imm(0);
                let (a, b) = if zero_first { (zero, reg) } else { (reg, zero) };
                (a, b, ctx.target(ops, 1)?)
            }
        };
        let (a, b) = if swap { (b, a) } else { (a, b) };
        return Ok((
            vec![],
            Some(Terminator::Branch {
                cond,
                a,
                b,
                target,
                fallthrough: next,
            }),
        ));
    }

    let link = |rd: Reg| mov(rd, Value::Imm(next));
    match mnemonic {
        "nop" => {
            ctx.expect_count(ops, &[0])?;
            none(vec![])
        }
        "ecall" => {
            ctx.expect_count(ops, &[0])?;
            none(vec![Op::Syscall {
                reads: [10, 11, 12, 13, 14, 15, 17].map(Reg).to_vec(),
                writes: vec![Reg(10)],
            }])
        }
        "lui" => {
            ctx.expect_count(ops, &[2])?;
            let imm = ctx.imm(ops, 1, 0, 0xF_FFFF)?;
            none(mov(ctx.reg(ops, 0)?, imm_value(imm << 12)))
        }
        "auipc" => {
            ctx.expect_count(ops, &[2])?;
            let imm = ctx.imm(ops, 1, 0, 0xF_FFFF)?;
            let addr = ctx.pc.wrapping_add((imm as u32) << 12);
            none(mov(ctx.reg(ops, 0)?, Value::Imm(addr)))
        }
        "li" => {
            ctx.expect_count(ops, &[2])?;
            let imm = ctx.imm(ops, 1, i32::MIN as i64, u32::MAX as i64)?;
            none(mov(ctx.reg(ops, 0)?, imm_value(imm)))
        }
        "la" | "lla" => {
            ctx.expect_count(ops, &[2])?;
            none(mov(ctx.reg(ops, 0)?, Value::Imm(ctx.target(ops, 1)?)))
        }
        "mv" => {
            ctx.expect_count(ops, &[2])?;
            none(mov(ctx.reg(ops, 0)?, ctx.value(ops, 1)?))
        }
        "not" => {
            ctx.expect_count(ops, &[2])?;
            none(bin(
                BinOp::Xor,
                ctx.reg(ops, 0)?,
                ctx.value(ops, 1)?,
                Value::Imm(u32::MAX),
            ))
        }
        "neg" => {
            ctx.expect_count(ops, &[2])?;
            none(bin(
                BinOp::Sub,
                ctx.reg(ops, 0)?,
                Value::Imm(0),
                ctx.value(ops, 1)?,
            ))
        }
        "seqz" => {
            ctx.expect_count(ops, &[2])?;
            none(bin(
                BinOp::Sltu,
                ctx.reg(ops, 0)?,
                ctx.value(ops, 1)?,
                Value::Imm(1),
            ))
        }
        "snez" => {
            ctx.expect_count(ops, &[2])?;
            none(bin(
                BinOp::Sltu,
                ctx.reg(ops, 0)?,
                Value::Imm(0),
                ctx.value(ops, 1)?,
            ))
        }
        END_OF_TEXT => Ok((Vec::new(), Some(Terminator::EndOfText))),
        "j" | "tail" | "jump" => {
            ctx.expect_count(ops, &[if mnemonic == "jump" { 2 } else { 1 }])?;
            Ok((vec![], Some(Terminator::Jump(ctx.target(ops, 0)?))))
        }
        "call" => {
            ctx.expect_count(ops, &[1])?;
            Ok((link(Reg(1)), Some(Terminator::Jump(ctx.target(ops, 0)?))))
        }
        "jal" => {
            ctx.expect_count(ops, &[1, 2])?;
            let (rd, target) = match ops.len() {
                1 => (Reg(1), ctx.target(ops, 0)?),
                _ => (ctx.reg(ops, 0)?, ctx.target(ops, 1)?),
            };
            Ok((link(rd), Some(Terminator::Jump(target))))
        }
        "jr" | "ret" | "jalr" => {
            let (rd, base, offset) = match (mnemonic, ops.len()) {
                ("ret", _) => {
                    ctx.expect_count(ops, &[0])?;
                    (Reg(0), Reg(1), 0)
                }
                ("jr", _) => {
                    ctx.expect_count(ops, &[1])?;
                    (Reg(0), ctx.reg(ops, 0)?, 0)
                }
                (_, 1) => (Reg(1), ctx.reg(ops, 0)?, 0),
                (_, 2) => {
                    let (base, offset) = ctx.mem(ops, 1)?;
                    (ctx.reg(ops, 0)?, base, offset)
                }
                (_, 3) => (
                    ctx.reg(ops, 0)?,
                    ctx.reg(ops, 1)?,
                    ctx.imm(ops, 2, -2048, 2047)? as i32,
                ),
                _ => {
                    ctx.expect_count(ops, &[1, 2, 3])?;
                    unreachable!()
                }
            };
            let link = (rd != Reg(0)).then_some((rd, next));
            Ok((
                vec![],
                Some(Terminator::JumpIndirect { base, offset, link }),
            ))
        }
        _ => crate::ext::lower(ctx, mnemonic, ops)?
            .ok_or_else(|| ctx.error_at_item(format!("unknown instruction `{mnemonic}`"))),
    }
}

impl Ctx<'_> {
    pub(crate) fn error_at_item(&self, message: impl Into<String>) -> Diagnostic {
        Diagnostic::new(self.item.line, self.item.col, message)
    }

    pub(crate) fn error_at(&self, index: usize, message: impl Into<String>) -> Diagnostic {
        let col = self
            .item
            .operand_cols
            .get(index)
            .copied()
            .unwrap_or(self.item.col);
        Diagnostic::new(self.item.line, col, message)
    }

    // During layout symbols are not known yet; any address works because only sizes matter.
    fn symbol(&self, index: usize, name: &str, offset: i64) -> Result<Addr, Diagnostic> {
        match self.symbols {
            None => Ok(0),
            Some(symbols) => symbols
                .get(name)
                .map(|addr| addr.wrapping_add(offset as u32))
                .ok_or_else(|| self.error_at(index, format!("undefined symbol `{name}`"))),
        }
    }

    // `%pcrel_lo(L)` is the low part of what the `auipc` at L addressed, relative to L.
    fn pcrel_lo(&self, index: usize, label: &str) -> Result<Addr, Diagnostic> {
        let (Some(_), Some(pcrel)) = (self.symbols, self.pcrel) else {
            return Ok(0);
        };
        let at = self.symbol(index, label, 0)?;
        pcrel
            .get(&at)
            .map(|target| target.wrapping_sub(at))
            .ok_or_else(|| {
                self.error_at(
                    index,
                    format!("`{label}` does not label a `%pcrel_hi` auipc"),
                )
            })
    }

    fn count(&self, args: &[Arg]) -> Result<u32, Diagnostic> {
        match args.first() {
            Some(Arg::Expr(Expr {
                sym: None,
                minus: None,
                offset,
            })) if (0..=0x1000_0000).contains(offset) => Ok(*offset as u32),
            _ => Err(self.error_at(0, "expected a non-negative size")),
        }
    }

    pub(crate) fn expect_count(
        &self,
        operands: &[Operand],
        counts: &[usize],
    ) -> Result<(), Diagnostic> {
        if counts.contains(&operands.len()) {
            return Ok(());
        }
        let ItemKind::Instr(Instruction { mnemonic, .. }) = &self.item.kind else {
            unreachable!()
        };
        let expected = counts
            .iter()
            .map(|c| c.to_string())
            .collect::<Vec<_>>()
            .join(" or ");
        Err(self.error_at_item(format!(
            "`{mnemonic}` takes {expected} operands, got {}",
            operands.len()
        )))
    }

    pub(crate) fn reg(&self, operands: &[Operand], index: usize) -> Result<Reg, Diagnostic> {
        match operands[index] {
            Operand::Reg(r) => Ok(Reg(r)),
            _ => Err(self.error_at(index, "expected a register")),
        }
    }

    pub(crate) fn value(&self, operands: &[Operand], index: usize) -> Result<Value, Diagnostic> {
        Ok(match self.reg(operands, index)? {
            Reg(0) => Value::Imm(0),
            r => Value::Reg(r),
        })
    }

    pub(crate) fn imm(
        &self,
        operands: &[Operand],
        index: usize,
        min: i64,
        max: i64,
    ) -> Result<i64, Diagnostic> {
        let value = match &operands[index] {
            Operand::Imm(v) => *v,
            Operand::Lo(sym, offset) => lo(self.symbol(index, sym, *offset)?),
            Operand::Hi(sym, offset) => hi(self.symbol(index, sym, *offset)?),
            Operand::PcrelHi(sym, offset) => {
                hi(self.symbol(index, sym, *offset)?.wrapping_sub(self.pc))
            }
            Operand::PcrelLo(label) => lo(self.pcrel_lo(index, label)?),
            _ => return Err(self.error_at(index, "expected an immediate")),
        };
        if (min..=max).contains(&value) {
            Ok(value)
        } else {
            Err(self.error_at(index, format!("immediate {value} is outside {min}..={max}")))
        }
    }

    pub(crate) fn target(&self, operands: &[Operand], index: usize) -> Result<Addr, Diagnostic> {
        match &operands[index] {
            Operand::Sym(name, offset) => self.symbol(index, name, *offset),
            _ => Err(self.error_at(index, "expected a label")),
        }
    }

    pub(crate) fn mem(&self, operands: &[Operand], index: usize) -> Result<(Reg, i32), Diagnostic> {
        let Operand::Mem { offset, base } = &operands[index] else {
            return Err(self.error_at(index, "expected a memory operand like `8(sp)`"));
        };
        let offset = self
            .imm(std::slice::from_ref(offset), 0, -2048, 2047)
            .map_err(|mut e| {
                e.col = self.error_at(index, "").col;
                e
            })?;
        Ok((Reg(*base), offset as i32))
    }
}

#[cfg(test)]
mod tests;
