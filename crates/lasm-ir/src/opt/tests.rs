use super::*;
use crate::{
    Arch, BinOp, Block, Cond, FloatOp, Op, Program, Reg, Slot, SlotKind, Terminator, Value, WideOp,
};

const A: Reg = Reg(0);
const B: Reg = Reg(1);
const C: Reg = Reg(2);
const T: Reg = Reg(5);
const U: Reg = Reg(6);

fn r(n: Reg) -> Value {
    Value::Reg(n)
}

fn imm(n: u32) -> Value {
    Value::Imm(n)
}

fn mov(dst: Reg, src: Value) -> Op {
    Op::Mov { dst, src }
}

fn bin(op: BinOp, dst: Reg, a: Value, b: Value) -> Op {
    Op::Bin { op, dst, a, b }
}

fn program(mut blocks: Vec<Block>) -> Program {
    // Tests watch register writes, so an unreachable block reads every register.
    let reads = (0..5).map(Reg).collect();
    let watch = Op::Syscall {
        reads,
        writes: Vec::new(),
    };
    blocks.push(block(0xF000, vec![watch], ret()));
    bare(blocks)
}

fn bare(blocks: Vec<Block>) -> Program {
    Program {
        arch: Arch::X86_64,
        entry: 0x10,
        data: Vec::new(),
        bss_size: 0,
        rodata: 0..0,
        constants: crate::DATA_BASE,
        protects: false,
        faults: Vec::new(),
        blocks,
        slots: (0..8)
            .map(|n| Slot {
                name: format!("s{n}"),
                kind: if n < 5 {
                    SlotKind::Register
                } else {
                    SlotKind::Temp
                },
                role: None,
            })
            .collect(),
        sources: Vec::new(),
        labels: Vec::new(),
        taken: Vec::new(),
        data_labels: Vec::new(),
        exit: A,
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
    }
}

fn block(addr: u32, ops: Vec<Op>, term: Terminator) -> Block {
    Block { addr, ops, term }
}

fn ret() -> Terminator {
    Terminator::JumpIndirect {
        base: Reg(4),
        offset: 0,
        link: None,
    }
}

fn optimized(ops: Vec<Op>, term: Terminator) -> Block {
    let mut p = program(vec![block(0x10, ops, term)]);
    run(&mut p);
    p.blocks.remove(0)
}

#[test]
fn constants_fold() {
    let b = optimized(
        vec![
            mov(T, imm(6)),
            bin(BinOp::Add, A, r(T), imm(4)),
            bin(BinOp::Sub, B, imm(1), imm(3)),
            bin(BinOp::Sra, C, imm(0x8000_0000), imm(33)),
        ],
        ret(),
    );
    assert_eq!(
        b.ops,
        vec![
            mov(A, imm(10)),
            mov(B, imm(0xFFFF_FFFE)),
            mov(C, imm(0xC000_0000))
        ]
    );
}

#[test]
fn a_constant_set_before_a_loop_reaches_its_body() {
    let mut p = program(vec![
        block(0x10, vec![mov(A, imm(3))], Terminator::Jump(0x14)),
        block(
            0x14,
            vec![bin(BinOp::Mul, B, r(B), r(A))],
            Terminator::Branch {
                cond: Cond::Ltu,
                a: r(B),
                b: r(A),
                target: 0x14,
                fallthrough: 0x18,
            },
        ),
        block(0x18, Vec::new(), ret()),
    ]);
    run(&mut p);
    let body = p.blocks.iter().find(|b| b.addr == 0x14).unwrap();
    assert_eq!(body.ops[0], bin(BinOp::Mul, B, r(B), imm(3)));
    assert!(
        matches!(
            body.ops[1],
            Op::Exit {
                a: Value::Reg(A),
                ..
            } | Op::Exit {
                b: Value::Reg(A),
                ..
            }
        ),
        "{:?}",
        body.ops
    );
}

#[test]
fn a_select_a_held_constant_decides_folds() {
    let select = Op::Select {
        dst: B,
        cond: Cond::Eq,
        a: r(A),
        b: imm(u32::MAX),
        then: r(C),
        otherwise: imm(0x7FC0_0000),
    };
    let mut p = program(vec![
        block(0x10, vec![mov(A, imm(u32::MAX))], Terminator::Jump(0x14)),
        block(
            0x14,
            vec![select, bin(BinOp::Add, C, r(B), imm(1))],
            Terminator::Branch {
                cond: Cond::Ne,
                a: r(C),
                b: imm(0),
                target: 0x14,
                fallthrough: 0x18,
            },
        ),
        block(0x18, Vec::new(), ret()),
    ]);
    run(&mut p);
    let body = p.blocks.iter().find(|b| b.addr == 0x14).unwrap();
    assert_eq!(body.ops[0], mov(B, r(C)));
}

#[test]
fn a_register_set_differently_on_two_paths_stays_a_register() {
    let mut p = program(vec![
        block(
            0x10,
            vec![mov(A, imm(3))],
            Terminator::Branch {
                cond: Cond::Ne,
                a: r(C),
                b: imm(0),
                target: 0x18,
                fallthrough: 0x14,
            },
        ),
        block(0x14, vec![mov(A, imm(4))], Terminator::Jump(0x18)),
        block(
            0x18,
            vec![bin(BinOp::Mul, B, r(B), r(A))],
            Terminator::Jump(0x1C),
        ),
        block(0x1C, Vec::new(), ret()),
    ]);
    run(&mut p);
    let join = p.blocks.iter().find(|b| b.addr == 0x18).unwrap();
    assert_eq!(join.ops, vec![bin(BinOp::Mul, B, r(B), r(A))]);
}

#[test]
fn a_syscall_result_overwritten_before_any_read_is_not_written() {
    let mut p = program(vec![block(
        0x10,
        vec![
            Op::Syscall {
                reads: vec![A, B],
                writes: vec![A],
            },
            mov(A, imm(0)),
            Op::Syscall {
                reads: vec![A, B],
                writes: vec![A],
            },
        ],
        ret(),
    )]);
    run(&mut p);
    let writes: Vec<Vec<Reg>> = p.blocks[0]
        .ops
        .iter()
        .filter_map(|op| match op {
            Op::Syscall { writes, .. } => Some(writes.clone()),
            _ => None,
        })
        .collect();
    assert_eq!(writes, vec![vec![], vec![A]]);
}

#[test]
fn identities_fold() {
    let b = optimized(
        vec![
            bin(BinOp::Add, A, imm(0), r(C)),
            bin(BinOp::Xor, B, r(C), r(C)),
            bin(BinOp::Sltu, Reg(3), r(C), imm(0)),
            bin(BinOp::And, Reg(4), r(C), imm(0xFFFF_FFFF)),
        ],
        Terminator::Jump(0),
    );
    assert_eq!(
        b.ops,
        vec![
            mov(A, r(C)),
            mov(B, imm(0)),
            mov(Reg(3), imm(0)),
            mov(Reg(4), r(C))
        ]
    );
}

#[test]
fn copies_through_temps_disappear() {
    let b = optimized(
        vec![
            bin(BinOp::Add, T, r(B), imm(1)),
            mov(A, r(T)),
            mov(U, r(A)),
            Op::Store {
                src: r(U),
                base: A,
                offset: 0,
                size: 4,
            },
        ],
        ret(),
    );
    assert_eq!(
        b.ops,
        vec![
            bin(BinOp::Add, A, r(B), imm(1)),
            Op::Store {
                src: r(A),
                base: A,
                offset: 0,
                size: 4
            },
        ]
    );
}

#[test]
fn a_copy_dies_when_its_source_is_overwritten() {
    let b = optimized(vec![mov(T, r(A)), mov(A, imm(1)), mov(B, r(T))], ret());
    assert_eq!(b.ops, vec![mov(B, r(A)), mov(A, imm(1))]);
}

#[test]
fn known_branches_become_jumps() {
    let b = optimized(
        vec![mov(A, imm(3))],
        Terminator::Branch {
            cond: Cond::Lt,
            a: r(A),
            b: imm(0xFFFF_FFFF),
            target: 0x20,
            fallthrough: 0x30,
        },
    );
    assert_eq!(b.term, Terminator::Jump(0x30));
}

#[test]
fn overwritten_stores_are_dropped() {
    let b = optimized(vec![mov(A, r(B)), mov(A, r(C)), mov(T, imm(1))], ret());
    assert_eq!(b.ops, vec![mov(A, r(C))]);
}

#[test]
fn liveness_follows_static_successors() {
    let mut p = program(vec![
        block(
            0x10,
            vec![mov(A, imm(1)), mov(B, imm(2))],
            Terminator::Jump(0x20),
        ),
        block(
            0x20,
            vec![mov(B, imm(3)), mov(C, r(A))],
            Terminator::Next(0x30),
        ),
        block(0x30, vec![], ret()),
    ]);
    run(&mut p);
    assert_eq!(p.blocks[0].ops, vec![mov(A, imm(1))]);
}

#[test]
fn a_syscall_keeps_what_it_reads() {
    let b = optimized(
        vec![
            mov(B, imm(7)),
            Op::Syscall {
                reads: vec![B],
                writes: vec![A],
            },
            mov(B, imm(0)),
            mov(A, imm(0)),
        ],
        ret(),
    );
    assert_eq!(b.ops[0], mov(B, imm(7)));
    assert!(matches!(b.ops[1], Op::Syscall { .. }));
}

#[test]
fn a_syscall_ends_what_is_known_about_its_writes() {
    let b = optimized(
        vec![
            mov(A, imm(7)),
            Op::Syscall {
                reads: vec![],
                writes: vec![A],
            },
            mov(B, r(A)),
        ],
        ret(),
    );
    assert_eq!(b.ops.last(), Some(&mov(B, r(A))));
}

#[test]
fn effects_and_traps_stay() {
    let ops = vec![
        Op::Load {
            dst: T,
            base: A,
            offset: 0,
            size: 4,
            signed: false,
        },
        Op::Wide {
            op: WideOp::DivU,
            dst: vec![T, U],
            args: vec![imm(1); 7],
        },
        Op::Float {
            op: FloatOp::Add,
            bits: 32,
            dst: vec![T, U],
            args: vec![imm(1), imm(2), r(B)],
        },
        Op::Trap("x".into()),
        Op::Source(0),
    ];
    assert_eq!(optimized(ops.clone(), ret()).ops, ops);
}

#[test]
fn pure_calls_with_dead_results_go() {
    let b = optimized(
        vec![
            Op::Wide {
                op: WideOp::Shl,
                dst: vec![T, U],
                args: vec![imm(1); 4],
            },
            Op::Float {
                op: FloatOp::Add,
                bits: 32,
                dst: vec![T],
                args: vec![imm(1), imm(2)],
            },
        ],
        ret(),
    );
    assert_eq!(b.ops, vec![]);
}

#[test]
fn indirect_jumps_keep_every_register_the_program_reads() {
    let mut p = program(vec![
        block(0x10, vec![mov(A, imm(1)), mov(C, imm(2))], ret()),
        block(0x20, vec![mov(B, r(C))], ret()),
    ]);
    run(&mut p);
    assert_eq!(p.blocks[0].ops.len(), 2);
}

#[test]
fn code_the_program_writes_may_read_any_register_and_the_code() {
    let mut p = bare(vec![
        block(0x10, vec![mov(A, imm(1)), mov(C, imm(2))], ret()),
        block(0x20, vec![mov(C, imm(3))], ret()),
    ]);
    p.rewrites = Some(crate::Rewrites { state: vec![A, C] });
    run(&mut p);
    assert_eq!(p.blocks[0].ops.len(), 2);
    assert_eq!(p.blocks[1].ops.len(), 1);
}

#[test]
fn writes_to_a_register_nothing_reads_go() {
    let mut p = bare(vec![block(
        0x10,
        vec![mov(A, imm(1)), mov(C, imm(2))],
        ret(),
    )]);
    run(&mut p);
    assert_eq!(p.blocks[0].ops, vec![mov(A, imm(1))]);
}

fn branch(a: Value, b: Value, target: u32, fallthrough: u32) -> Terminator {
    Terminator::Branch {
        cond: Cond::Lt,
        a,
        b,
        target,
        fallthrough,
    }
}

fn exit(a: Value, b: Value, target: u32) -> Op {
    Op::Exit {
        cond: Cond::Lt,
        a,
        b,
        target,
    }
}

fn chain(second: Vec<Op>) -> Program {
    bare(vec![
        block(0x10, vec![mov(A, imm(1))], branch(r(A), r(B), 0x30, 0x20)),
        block(0x20, second, Terminator::Jump(0x30)),
        block(0x30, Vec::new(), ret()),
    ])
}

#[test]
fn fallthrough_after_branch_joins_its_block() {
    let mut p = chain(vec![mov(B, imm(2))]);
    assert!(merge(&mut p));
    assert_eq!(p.blocks.len(), 2);
    assert_eq!(
        p.blocks[0],
        block(
            0x10,
            vec![mov(A, imm(1)), exit(r(A), r(B), 0x30), mov(B, imm(2))],
            Terminator::Jump(0x30)
        )
    );
}

#[test]
fn labeled_fallthrough_joins_its_block() {
    let mut p = chain(vec![mov(B, imm(2))]);
    p.labels.push((0x20, "x".into()));
    assert!(merge(&mut p));
    assert_eq!(p.blocks.len(), 2);
}

#[test]
fn taken_fallthrough_stays_separate() {
    let mut p = chain(vec![mov(B, imm(2))]);
    p.taken.push(0x20);
    assert!(!merge(&mut p));
    assert_eq!(p.blocks.len(), 3);
}

#[test]
fn block_with_two_predecessors_stays_separate() {
    let mut p = chain(vec![mov(B, imm(2))]);
    p.blocks
        .push(block(0x40, Vec::new(), Terminator::Jump(0x20)));
    assert!(!merge(&mut p));
    assert_eq!(p.blocks.len(), 4);
}

#[test]
fn merged_blocks_keep_every_address_taken_entry() {
    let mut p = chain(vec![mov(B, imm(2))]);
    p.blocks[0].ops.push(Op::Store {
        src: imm(0x20),
        base: C,
        offset: 0,
        size: 4,
    });
    assert!(!merge(&mut p));
    assert_eq!(p.blocks.len(), 3);
}

#[test]
fn joined_blocks_keep_their_entry_when_a_label_is_taken() {
    let mut p = chain(vec![mov(B, imm(2))]);
    p.taken = vec![0x30];
    assert!(merge(&mut p));
    let addrs: Vec<Addr> = p.blocks.iter().map(|b| b.addr).collect();
    assert_eq!(addrs, [0x10, 0x20, 0x30]);
    assert_eq!(p.blocks[0].ops.len(), 3);
}

#[test]
fn merge_stops_before_local_limit() {
    let unread = |n| vec![mov(T, imm(1)); n];
    let mut p = chain(unread(50));
    p.blocks[0].ops = unread(100);
    assert!(merge(&mut p));
    let mut p = chain(unread(51));
    p.blocks[0].ops = unread(100);
    assert!(!merge(&mut p));
}

#[test]
fn exit_keeps_writes_its_target_reads() {
    let mut p = chain(vec![mov(A, imm(2))]);
    p.blocks[0].term = branch(r(C), imm(0), 0x30, 0x20);
    run(&mut p);
    assert_eq!(
        p.blocks[0].ops,
        vec![mov(A, imm(1)), exit(r(C), imm(0), 0x30), mov(A, imm(2))]
    );
}

#[test]
fn known_exit_folds() {
    let taken = optimized(vec![exit(imm(1), imm(2), 0x30), mov(A, imm(5))], ret());
    assert_eq!((taken.ops, taken.term), (vec![], Terminator::Jump(0x30)));
    let never = optimized(vec![exit(imm(2), imm(1), 0x30), mov(A, imm(5))], ret());
    assert_eq!(never.ops, vec![mov(A, imm(5))]);
}

fn load(dst: Reg) -> Op {
    Op::Load {
        dst,
        base: C,
        offset: 4,
        size: 4,
        signed: false,
    }
}

#[test]
fn repeated_load_is_reused() {
    let b = optimized(vec![load(A), load(B)], ret());
    assert_eq!(b.ops, vec![load(A), mov(B, r(A))]);
}

#[test]
fn loads_reload_after_any_store_or_call() {
    let b = optimized(
        vec![
            load(A),
            Op::Store {
                src: imm(1),
                base: C,
                offset: 8,
                size: 4,
            },
            load(B),
            Op::Syscall {
                reads: Vec::new(),
                writes: Vec::new(),
            },
            load(Reg(3)),
            Op::Simd {
                op: crate::SimdOp::Add,
                bits: 32,
                dst: vec![A],
                args: vec![imm(0); 8],
            },
            load(Reg(4)),
        ],
        ret(),
    );
    let loads = b
        .ops
        .iter()
        .filter(|op| matches!(op, Op::Load { .. }))
        .count();
    assert_eq!(loads, 4, "{:?}", b.ops);
}

#[test]
fn a_load_into_its_base_is_not_reused() {
    let into_base = Op::Load {
        dst: C,
        base: C,
        offset: 4,
        size: 4,
        signed: false,
    };
    let b = optimized(vec![into_base.clone(), into_base.clone()], ret());
    assert_eq!(b.ops, vec![into_base.clone(), into_base]);
}

fn test_loop(test_ops: Vec<Op>, back: u32) -> Program {
    let mut p = bare(vec![
        block(0x10, vec![mov(A, imm(1))], Terminator::Next(0x20)),
        block(0x20, test_ops, branch(r(A), r(B), back, 0x30)),
        block(0x30, Vec::new(), ret()),
    ]);
    p.labels.push((0x20, "test".into()));
    p
}

#[test]
fn loop_test_is_copied_into_its_body() {
    let mut p = test_loop(vec![mov(B, imm(2))], 0x10);
    assert!(duplicate(&mut p));
    assert_eq!(
        p.blocks[0],
        block(
            0x10,
            vec![mov(A, imm(1)), mov(B, imm(2))],
            branch(r(A), r(B), 0x10, 0x30)
        )
    );
    assert_eq!(p.blocks.len(), 3);
}

#[test]
fn large_test_block_is_not_copied() {
    let mut p = test_loop(vec![mov(B, imm(2)); 25], 0x10);
    assert!(!duplicate(&mut p));
}

#[test]
fn copy_needs_a_branch_back() {
    let mut p = test_loop(vec![mov(B, imm(2))], 0x30);
    assert!(!duplicate(&mut p));
}

fn load_if(when: Value) -> Op {
    Op::LoadIf {
        when,
        dst: A,
        base: C,
        offset: 4,
        size: 1,
        signed: true,
    }
}

fn store_if(when: Value) -> Op {
    Op::StoreIf {
        when,
        src: r(B),
        base: C,
        offset: 4,
        size: 1,
    }
}

#[test]
fn accesses_with_a_known_condition_happen_or_go() {
    let ops = |when| optimized(vec![load_if(when), store_if(when)], ret()).ops;
    assert_eq!(ops(imm(0)), vec![mov(A, imm(0))]);
    let always = vec![
        Op::Load {
            dst: A,
            base: C,
            offset: 4,
            size: 1,
            signed: true,
        },
        Op::Store {
            src: r(B),
            base: C,
            offset: 4,
            size: 1,
        },
    ];
    assert_eq!(ops(imm(1)), always);
    let maybe = vec![load_if(r(Reg(3))), store_if(r(Reg(3)))];
    assert_eq!(ops(r(Reg(3))), maybe);
}

#[test]
fn a_pointer_is_checked_once_until_it_changes() {
    let check = |index: Value| Op::Pointer {
        name: "a".into(),
        args: [r(A), r(B), index, imm(0), imm(0)],
    };
    let far = Op::Pointer {
        name: "a".into(),
        args: [r(A), imm(0), imm(8), imm(1 << 18), imm(0)],
    };
    let ops = vec![
        check(imm(0)),
        check(imm(8)),
        far.clone(),
        Op::Load {
            dst: B,
            base: C,
            offset: 0,
            size: 4,
            signed: false,
        },
        check(imm(8)),
        mov(B, imm(0)),
        check(imm(0)),
    ];
    let left = optimized(ops, ret()).ops;
    let names = |op: &&Op| matches!(op, Op::Pointer { .. });
    let left: Vec<Op> = left.iter().filter(names).cloned().collect();
    assert_eq!(left, vec![check(imm(0)), far, check(imm(8))]);
}

#[test]
fn a_probe_nothing_reads_goes_but_a_load_that_may_trap_stays() {
    let probe = Op::Probe {
        dst: T,
        base: C,
        offset: 0,
        size: 4,
    };
    let mut load = load_if(r(B));
    if let Op::LoadIf { dst, .. } = &mut load {
        *dst = T;
    }
    let block = optimized(vec![probe, load.clone()], ret());
    assert_eq!(block.ops, vec![load]);
}

fn rom(ops: Vec<Op>) -> Block {
    let mut p = program(vec![block(0x10, ops, ret())]);
    p.data = vec![1, 2, 3, 4, 0xF0, 0xFF, 0, 0];
    p.rodata = 0x1004..0x1008;
    run(&mut p);
    p.blocks.remove(0)
}

fn rom_load(dst: Reg, offset: i32, size: u8, signed: bool) -> Op {
    Op::Load {
        dst,
        base: T,
        offset,
        size,
        signed,
    }
}

#[test]
fn loads_from_rodata_fold() {
    let b = rom(vec![
        mov(T, imm(0x1000)),
        rom_load(A, 4, 4, false),
        rom_load(B, 4, 1, true),
        rom_load(C, 5, 2, false),
    ]);
    assert_eq!(
        b.ops,
        vec![
            mov(A, imm(0xFFF0)),
            mov(B, imm(0xFFFF_FFF0)),
            mov(C, imm(0xFF))
        ]
    );
}

#[test]
fn loads_from_data_or_across_rodata_stay() {
    let b = rom(vec![
        mov(T, imm(0x1000)),
        rom_load(A, 0, 4, false),
        rom_load(B, 6, 4, false),
    ]);
    assert_eq!(
        b.ops
            .iter()
            .filter(|o| matches!(o, Op::Load { .. }))
            .count(),
        2,
        "{:?}",
        b.ops
    );
}

#[test]
fn mask_of_a_narrow_load_goes() {
    let byte = Op::Load {
        dst: A,
        base: C,
        offset: 0,
        size: 1,
        signed: false,
    };
    let b = optimized(
        vec![byte.clone(), bin(BinOp::And, B, r(A), imm(0xFF))],
        ret(),
    );
    assert_eq!(b.ops, vec![byte, mov(B, r(A))]);
}

#[test]
fn narrow_store_skips_its_mask() {
    let store = |src| Op::Store {
        src,
        base: C,
        offset: 0,
        size: 1,
    };
    let b = optimized(
        vec![bin(BinOp::And, T, r(A), imm(0xFF)), store(r(T))],
        ret(),
    );
    assert_eq!(b.ops, vec![store(r(A))]);
}

#[test]
fn a_mask_that_clears_unknown_bits_stays() {
    let b = optimized(vec![bin(BinOp::And, B, r(A), imm(0xFF))], ret());
    assert_eq!(b.ops, vec![bin(BinOp::And, B, r(A), imm(0xFF))]);
}

#[test]
fn link_is_written_after_the_target_is_read() {
    let b = optimized(
        vec![mov(Reg(4), imm(0x40))],
        Terminator::JumpIndirect {
            base: Reg(4),
            offset: 0,
            link: Some((Reg(4), 0x14)),
        },
    );
    assert_eq!(b.ops, vec![mov(Reg(4), imm(0x40))]);
}

#[test]
fn observer_sees_every_pass_in_order() {
    let blocks = vec![
        block(
            0x10,
            vec![mov(A, imm(1)), mov(T, r(A)), mov(B, r(T))],
            Terminator::Jump(0x14),
        ),
        block(0x14, vec![bin(BinOp::Add, C, r(B), imm(2))], ret()),
    ];
    let mut plain = program(blocks.clone());
    run(&mut plain);
    let mut seen = Vec::new();
    let mut watched = program(blocks);
    run_observed(&mut watched, &mut |name, p| {
        seen.push((name.to_string(), p.clone()));
    });
    assert_eq!(watched, plain);
    let names: Vec<&str> = seen.iter().map(|(n, _)| n.as_str()).collect();
    assert_eq!(
        &names[..5],
        ["duplicate", "merge", "coalesce", "forward", "sweep"]
    );
    assert_eq!(names.len() % 3, 2);
    assert_eq!(seen.last().unwrap().1, plain);
}

#[test]
fn a_mode_is_required_once_until_it_changes() {
    let require = |value| Op::Require {
        value,
        mask: 1,
        is: 0,
        message: "x".into(),
    };
    let ops = vec![
        require(r(A)),
        require(r(A)),
        mov(A, imm(2)),
        require(r(A)),
        mov(A, imm(3)),
        require(r(A)),
    ];
    let left = optimized(ops, ret()).ops;
    let names = |op: &&Op| matches!(op, Op::Require { .. });
    let left: Vec<Op> = left.iter().filter(names).cloned().collect();
    assert_eq!(left, vec![require(r(A)), require(imm(3))]);
}

#[test]
fn jumps_go_past_empty_blocks() {
    let branch = |target, fallthrough| Terminator::Branch {
        cond: Cond::Eq,
        a: Value::Reg(A),
        b: imm(0),
        target,
        fallthrough,
    };
    let mut p = bare(vec![
        block(0x10, vec![mov(A, imm(1))], branch(0x15, 0x12)),
        block(0x12, Vec::new(), Terminator::Next(0x15)),
        block(0x15, Vec::new(), Terminator::Next(0x20)),
        block(0x20, vec![mov(B, imm(1))], Terminator::Jump(0x15)),
    ]);
    assert!(skip(&mut p));
    assert_eq!(p.blocks.len(), 2);
    assert_eq!(p.blocks[0].term, branch(0x20, 0x20));
    assert_eq!(p.blocks[1].term, Terminator::Jump(0x20));
}
