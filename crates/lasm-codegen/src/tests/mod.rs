use super::*;
use crate::block::wrap_if;
use crate::branch::negate;
use crate::int::assign;
use lasm_ir::{
    Arch, BinOp, Block, Cond, FloatOp, Op, Program, Reg, Rewrites, SimdOp, Slot, SlotKind, Source,
    Terminator, Value, WideOp,
};

mod block;
mod debug;
mod float;
mod int;
mod loops;
mod memory;

const PLAIN: Options = Options {
    comments: false,
    ops_before: None,
    debug: false,
};

const HELLO: &str = r#"
.data
msg: .ascii "hello\n"
.text
.globl _start
_start:
li a0, 1
la a1, msg
li a2, 6
li a7, 64
ecall
li a0, 0
li a7, 93
ecall
"#;

const BRANCHES: &str = r#"
main:
li t0, 10
li t1, -1
loop:
addi t0, t0, -1
blt t1, t0, loop
bltu t0, t1, done
sw t0, -4(sp)
lb a0, -4(sp)
done:
jalr ra, 0(ra)
"#;

#[test]
fn snapshot_hello() {
    let program = lasm_riscv::compile(HELLO).unwrap();
    insta::assert_snapshot!(emit(&program, "hello.s", &COMMENTED));
}

#[test]
fn snapshot_branches() {
    let program = lasm_riscv::compile(BRANCHES).unwrap();
    insta::assert_snapshot!(emit(&program, "branches.s", &PLAIN));
}

#[test]
fn many_blocks_get_a_written_type() {
    let typed = |blocks: usize| {
        let program =
            lasm_riscv::compile(&format!("main:\n{}ret", "beqz a0, main\n".repeat(blocks)));
        emit(&program.unwrap(), "many.s", &PLAIN).contains("): { [number]: () -> ...number? }\n")
    };
    assert!(!typed(100));
    assert!(typed(2000));
}

#[test]
fn snapshot_wide_ops() {
    let (r, imm) = (|n| Value::Reg(Reg(n)), Value::Imm);
    let program = Program {
        arch: Arch::X86_64,
        entry: 0x8000_0000,
        data: Vec::new(),
        bss_size: 0,
        rodata: 0..0,
        constants: lasm_ir::DATA_BASE,
        protects: false,
        faults: Vec::new(),
        slots: Vec::new(),
        sources: Vec::new(),
        labels: Vec::new(),
        taken: Vec::new(),
        data_labels: Vec::new(),
        exit: Reg(10),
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
        blocks: vec![Block {
            addr: 0x8000_0000,
            ops: vec![
                Op::Set {
                    dst: Reg(96),
                    cond: Cond::Gtu,
                    a: r(0),
                    b: imm(5),
                },
                Op::Select {
                    dst: Reg(2),
                    cond: Cond::Le,
                    a: r(0),
                    b: r(4),
                    then: r(6),
                    otherwise: imm(0),
                },
                Op::Wide {
                    op: WideOp::DivS,
                    dst: vec![Reg(0), Reg(1), Reg(4), Reg(5)],
                    args: vec![r(0), r(1), r(4), r(5), r(2), r(3)],
                },
                Op::Wide {
                    op: WideOp::Shl,
                    dst: vec![Reg(0), Reg(1)],
                    args: vec![r(0), r(1), r(2), imm(64)],
                },
            ],
            term: Terminator::Next(0x8000_0004),
        }],
    };
    insta::assert_snapshot!(emit(&program, "wide.s", &PLAIN));
}

#[test]
fn snapshot_float_ops() {
    let (r, imm) = (|n| Value::Reg(Reg(n)), Value::Imm);
    let program = Program {
        arch: Arch::X86_64,
        entry: 0x8000_0000,
        data: Vec::new(),
        bss_size: 0,
        rodata: 0..0,
        constants: lasm_ir::DATA_BASE,
        protects: false,
        faults: Vec::new(),
        slots: Vec::new(),
        sources: Vec::new(),
        labels: Vec::new(),
        taken: Vec::new(),
        data_labels: Vec::new(),
        exit: Reg(10),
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
        blocks: vec![Block {
            addr: 0x8000_0000,
            ops: vec![
                Op::Float {
                    op: FloatOp::Add,
                    bits: 64,
                    dst: vec![Reg(32), Reg(33)],
                    args: vec![r(32), r(33), r(36), r(37)],
                },
                Op::Float {
                    op: FloatOp::Sqrt,
                    bits: 32,
                    dst: vec![Reg(32)],
                    args: vec![r(36)],
                },
                Op::Float {
                    op: FloatOp::Compare,
                    bits: 64,
                    dst: vec![Reg(96)],
                    args: vec![r(32), r(33), r(36), r(37)],
                },
                Op::Float {
                    op: FloatOp::Truncate,
                    bits: 64,
                    dst: vec![Reg(0), Reg(1)],
                    args: vec![r(32), r(33), imm(32)],
                },
                Op::Float {
                    op: FloatOp::FromInt,
                    bits: 32,
                    dst: vec![Reg(40)],
                    args: vec![r(0), r(1), imm(64)],
                },
                Op::Float {
                    op: FloatOp::Fma,
                    bits: 32,
                    dst: vec![Reg(40)],
                    args: vec![r(40), r(44), r(48), imm(2), r(103)],
                },
            ],
            term: Terminator::Next(0x8000_0004),
        }],
    };
    insta::assert_snapshot!(emit(&program, "float.s", &PLAIN));
}

#[test]
fn snapshot_simd_ops() {
    let (r, imm) = (|n| Value::Reg(Reg(n)), Value::Imm);
    let program = Program {
        arch: Arch::X86_64,
        entry: 0x8000_0000,
        data: Vec::new(),
        bss_size: 0,
        rodata: 0..0,
        constants: lasm_ir::DATA_BASE,
        protects: false,
        faults: Vec::new(),
        slots: Vec::new(),
        sources: Vec::new(),
        labels: Vec::new(),
        taken: Vec::new(),
        data_labels: Vec::new(),
        exit: Reg(10),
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
        blocks: vec![Block {
            addr: 0x8000_0000,
            ops: vec![
                Op::Simd {
                    op: SimdOp::AddS,
                    bits: 16,
                    dst: vec![Reg(168), Reg(169), Reg(170), Reg(171)],
                    args: (32..40).map(r).collect(),
                },
                Op::Simd {
                    op: SimdOp::MoveMask,
                    bits: 8,
                    dst: vec![Reg(0)],
                    args: (32..36).map(r).collect(),
                },
                Op::Simd {
                    op: SimdOp::Extract,
                    bits: 8,
                    dst: vec![Reg(0), Reg(1)],
                    args: vec![r(32), r(33), r(34), r(35), imm(3)],
                },
            ],
            term: Terminator::Next(0x8000_0004),
        }],
    };
    insta::assert_snapshot!(emit(&program, "simd.s", &PLAIN));
}

fn named(registers: usize, temps: std::ops::Range<usize>, ops: Vec<Op>) -> Program {
    let mut slots: Vec<Slot> = (0..registers)
        .map(|n| Slot {
            name: format!("s{n}"),
            kind: SlotKind::Register,
            role: None,
        })
        .collect();
    slots.extend(temps.map(|n| Slot {
        name: format!("t{n}"),
        kind: SlotKind::Temp,
        role: None,
    }));
    Program {
        arch: Arch::X86_64,
        entry: 0x8000_0000,
        data: Vec::new(),
        bss_size: 0,
        rodata: 0..0,
        constants: lasm_ir::DATA_BASE,
        protects: false,
        faults: Vec::new(),
        slots,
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
        blocks: vec![Block {
            addr: 0x8000_0000,
            ops,
            term: Terminator::Jump(0),
        }],
    }
}

fn word(dst: u16, base: u16, offset: i32, size: u8) -> Op {
    Op::Load {
        dst: Reg(dst),
        base: Reg(base),
        offset,
        size,
        signed: false,
    }
}

const COMMENTED: Options = Options {
    comments: true,
    ops_before: Some(12),
    debug: false,
};

#[test]
fn a_program_with_more_blocks_than_luau_has_room_for_is_split() {
    let mut program = lasm_riscv::compile("main:\nret\n").unwrap();
    let block = program.blocks[0].clone();
    program.blocks = (0..30001)
        .map(|n| Block {
            addr: block.addr + 4 * n,
            ..block.clone()
        })
        .collect();
    let out = emit(&program, "x.s", &PLAIN);
    let (first, rest) = out.split_once("local rest").unwrap();
    assert!(first.matches("function(): number?").count() <= 30000);
    let last = addr(program.blocks[30000].addr);
    assert!(rest.contains(&format!("[{last}] = function")));
}
