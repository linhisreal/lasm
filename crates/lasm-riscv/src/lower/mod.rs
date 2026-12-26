mod ctx;
mod data;
mod emit;
mod instr;
mod labels;
mod layout;
mod length;
mod prelude;
mod syscalls;

use std::collections::HashMap;

use lasm_asm::labels::{dots, resolve_local_labels};
use lasm_asm::{symbols, threads, unwind};
use lasm_ir::{Addr, BinOp, Diagnostic, Op, Program, Reg, Slot, SlotKind, Terminator, Value};

use crate::ext::FIRST_TEMP;
use crate::parser::{ABI, FABI, Instruction, Item, ItemKind, Operand};

pub(crate) use ctx::Ctx;
use data::DIALECT;
use emit::Emitter;
pub(crate) use instr::lower_instr;
use labels::instruction_symbols;
use layout::layout;
use prelude::link_prelude;

pub(crate) fn label_addresses(items: Vec<Item>) -> Option<HashMap<String, Addr>> {
    let items = dots(items, instruction_symbols, &DIALECT);
    let items = resolve_local_labels(items, instruction_symbols).ok()?;
    Some(layout(&items).0.symbols)
}

pub(crate) fn lower(
    items: &[Item],
    src: &str,
    abi: Option<crate::FloatAbi>,
) -> Result<Program, Vec<Diagnostic>> {
    let one = |d: Diagnostic| vec![d];
    let items: Vec<Item> = (items.iter())
        .map(crate::ext::expand_compressed)
        .collect::<Result<_, _>>()
        .map_err(one)?;
    let catches = unwind::catches(&items, prelude::referenced_symbols);
    let items = if catches {
        unwind::keep_tables(items)
    } else {
        items
    };
    let items = dots(items, instruction_symbols, &DIALECT);
    let items = symbols::resolvers(items, labels::chosen);
    let items = symbols::bounds(items, prelude::referenced_symbols);
    let items = lasm_asm::starts::gather(items, ".word", prelude::referenced_symbols);
    let mut user = items.len();
    let mut items = symbols::absent(link_prelude(items, abi, catches));
    if catches {
        (items, user) = unwind::tables(items, user, MACHINE, |i: &Instruction| {
            matches!(i.mnemonic.as_str(), "call" | "jal" | "jalr" | "cm.jalt")
        })
        .map_err(one)?;
    }
    if threads::starts(&items) {
        let fence = crate::parser::parse("fence").expect("a fence parses");
        items = threads::mark(items, user, prelude::referenced_symbols, &fence[0]);
        (items, user) = threads::gather(&DIALECT, items, user, ".word", None).map_err(one)?;
    }
    let items = resolve_local_labels(items, instruction_symbols).map_err(one)?;
    let (layout, problems) = layout(&items);
    let mut emitter = Emitter::new(&items, user, src, &layout);
    emitter.problems = problems;
    emitter.run();
    emitter.finish()
}

const MACHINE: unwind::Machine = unwind::Machine {
    vector: 2,
    register: |name| {
        let find = |names: &[&str]| names.iter().position(|&other| other == name);
        let numbered = |prefix| {
            name.strip_prefix(prefix)
                .and_then(|n| n.parse::<usize>().ok())
        };
        (find(&ABI).or_else(|| numbered("x")))
            .or_else(|| Some(32 + find(&FABI).or_else(|| numbered("f"))?))
            .map(|n| n as u32)
    },
    stack: 2,
    pushed: None,
};

fn slots() -> Vec<Slot> {
    let register = |name: String| Slot {
        name,
        kind: SlotKind::Register,
        role: None,
    };
    let mut slots: Vec<Slot> = ABI.iter().map(|name| register(name.to_string())).collect();
    slots[1].role = Some("return address");
    slots[2].role = Some("stack");
    for (n, role) in [
        "return value / 1st argument",
        "2nd argument",
        "3rd argument",
        "4th argument",
        "5th argument",
        "6th argument",
    ]
    .into_iter()
    .enumerate()
    {
        slots[10 + n].role = Some(role);
    }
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
        role: None,
    }));
    slots.push(register("jvt".to_string()));
    slots.push(register("landing".to_string()));
    slots
}

// The parser reads a name starting with `.` as a directive, so no source can write this.
const END_OF_TEXT: &str = ".end_of_text";

fn touches_fcsr(item: &Item) -> bool {
    // Programs that never touch the float CSRs round to nearest and skip tracking exceptions.
    let ItemKind::Instr(Instruction {
        mnemonic, operands, ..
    }) = &item.kind
    else {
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

impl Ctx<'_> {}

#[cfg(test)]
mod tests;

pub(crate) fn ignored(items: &[Item]) -> usize {
    DIALECT.ignored_in(items)
}
