use lasm_ir::{BinOp, Block, Cond, Op, Reg, Terminator, Value};

use crate::compile;

fn code(src: &str) -> Result<lasm_ir::Program, lasm_ir::Diagnostic> {
    let mut p = compile(src)?;
    for b in &mut p.blocks {
        b.ops.retain(|o| !matches!(o, Op::Source(_)));
    }
    Ok(p)
}

#[test]
fn straight_line_is_one_block() {
    let p = code("main: li a0, 1\naddi a0, a0, 2\nret").unwrap();
    assert_eq!(p.blocks.len(), 1);
    assert_eq!(p.blocks[0].addr, 0x8000_0000);
    assert_eq!(p.blocks[0].ops.len(), 2);
    assert_eq!(
        p.blocks[0].term,
        Terminator::JumpIndirect {
            base: Reg(1),
            offset: 0,
            link: None
        }
    );
}

#[test]
fn x0_writes_dropped() {
    let p = code("addi x0, x0, 5\nmv a0, x0").unwrap();
    assert_eq!(
        p.blocks[0].ops,
        vec![Op::Mov {
            dst: Reg(10),
            src: Value::Imm(0)
        }]
    );
}

#[test]
fn branch_splits_blocks() {
    let p = code("loop: addi t0, t0, -1\nbnez t0, loop\nret").unwrap();
    assert_eq!(p.blocks.len(), 2);
    assert_eq!(
        p.blocks[0].term,
        Terminator::Branch {
            cond: Cond::Ne,
            a: Value::Reg(Reg(5)),
            b: Value::Imm(0),
            target: 0x8000_0000,
            fallthrough: 0x8000_0008,
        }
    );
    assert_eq!(p.blocks[1].addr, 0x8000_0008);
}

#[test]
fn call_sets_return_address() {
    let p = code("main: call f\nret\nf: ret").unwrap();
    assert_eq!(
        p.blocks[0],
        Block {
            addr: 0x8000_0000,
            ops: vec![Op::Mov {
                dst: Reg(1),
                src: Value::Imm(0x8000_0008)
            }],
            term: Terminator::Jump(0x8000_000C),
        }
    );
}

#[test]
fn la_and_data() {
    let p = code(".data\nmsg: .asciz \"hi\"\n.text\nmain: la a0, msg").unwrap();
    assert_eq!(p.data, b"hi\0");
    assert_eq!(
        p.blocks[0].ops,
        vec![Op::Mov {
            dst: Reg(10),
            src: Value::Imm(0x1000)
        }]
    );
}

#[test]
fn hi_lo_resolve() {
    let src = ".data\n.zero 0x800\nx: .word 1\n.text\nlui a0, %hi(x)\naddi a0, a0, %lo(x)";
    let p = code(src).unwrap();
    assert_eq!(
        p.blocks[0].ops[0],
        Op::Mov {
            dst: Reg(10),
            src: Value::Imm(0x2000)
        }
    );
    let Op::Bin { b, .. } = p.blocks[0].ops[1] else {
        panic!()
    };
    assert_eq!(b, Value::Imm(0xFFFF_F800));
}

#[test]
fn undefined_label_errors() {
    let err = code("j nowhere").unwrap_err();
    assert_eq!((err.line, err.col), (1, 3));
}

#[test]
fn unknown_mnemonic_errors() {
    let err = code("frob a0").unwrap_err();
    assert_eq!((err.line, err.col), (1, 1));
    assert!(err.message.contains("frob"), "{}", err.message);
}

#[test]
fn addi_range_errors() {
    let err = code("addi a0, a0, 2048").unwrap_err();
    assert_eq!((err.line, err.col), (1, 14));
}

#[test]
fn wrong_operand_count_errors() {
    let err = code("add a0, a1").unwrap_err();
    assert_eq!((err.line, err.col), (1, 1));
}

#[test]
fn final_branch_falls_into_end_of_text() {
    let p = code("main: bnez zero, main").unwrap();
    let last = p.blocks.last().unwrap();
    assert_eq!(
        (last.addr, &last.term),
        (0x8000_0004, &Terminator::EndOfText)
    );
}

#[test]
fn float_data_directives() {
    let p = code(".data\nx: .double 1.5\ny: .float -0.25, 3\n.text\nmain:\nret").unwrap();
    let mut want = 1.5f64.to_le_bytes().to_vec();
    want.extend((-0.25f32).to_le_bytes());
    want.extend(3.0f32.to_le_bytes());
    assert_eq!(p.data, want);
}

#[test]
fn compiler_data_directives() {
    let src = "\t.section \".note.GNU-stack\",\"\",@progbits\nignored: .word 9\n\
        \t.section .rodata.str1.1,\"aMS\",@progbits,1\ns: .asciz \"\\001\\b\\0007\"\n\
        .data\nq: .quad 0x8000000000000001, -2, s\n.4byte 3\n.2byte 4\n\
        .section .sbss,\"aw\",@nobits\nz: .quad 0\n.comm c, 8, 8\n\
        .text\nmain: la a0, c\nla a1, z";
    let p = code(src).unwrap();
    let mut want = vec![1, 8, 0, b'7', 0];
    want.resize(16, 0);
    want.extend(0x8000_0000_0000_0001u64.to_le_bytes());
    want.extend((-2i64).to_le_bytes());
    want.extend(0x1000u64.to_le_bytes());
    want.extend([3, 0, 0, 0, 4, 0]);
    want.resize(48, 0);
    assert_eq!(p.data, want);
    assert_eq!(p.constants, 0x1010);
    assert_eq!(p.bss_size, 16);
    let bss = 0x1000 + want.len() as u32;
    assert_eq!(
        p.blocks[0].ops,
        vec![
            Op::Mov {
                dst: Reg(10),
                src: Value::Imm(bss + 8)
            },
            Op::Mov {
                dst: Reg(11),
                src: Value::Imm(bss)
            },
        ]
    );
    assert!(code(".comm c, 4\n.comm c, 4").is_err());
}

#[test]
fn pcrel_resolves_against_the_auipc() {
    let src = ".data\n.zero 0x7F0\nx: .word 1\n.text\nmain: nop\n\
        1: auipc a0, %pcrel_hi(x)\naddi a0, a0, %pcrel_lo(1b)\nlw a1, %pcrel_lo(1b)(a0)";
    let p = code(src).unwrap();
    let ops: Vec<_> = p.blocks.iter().flat_map(|b| &b.ops).collect();
    let target = 0x17F0u32.wrapping_sub(0x8000_0004);
    let hi = target.wrapping_add(0x800) & !0xFFF;
    assert_eq!(
        *ops[0],
        Op::Mov {
            dst: Reg(10),
            src: Value::Imm(0x8000_0004u32.wrapping_add(hi))
        }
    );
    let Op::Bin { b, .. } = ops[1] else { panic!() };
    assert_eq!(
        0x8000_0004u32.wrapping_add(hi).wrapping_add(match b {
            Value::Imm(v) => *v,
            _ => panic!(),
        }),
        0x17F0
    );
    assert!(code("main: addi a0, a0, %pcrel_lo(main)").is_err());
}

#[test]
fn data_values_must_fit() {
    let err = code(".data\n.byte 1, 300").unwrap_err();
    assert_eq!((err.line, err.col), (2, 10));
    assert!(code(".data\n.half 70000").is_err());
    assert!(code(".data\n.word 0x100000000").is_err());
    let p = code(".data\n.byte -1, 255\n.half -32768, 65535").unwrap();
    assert_eq!(p.data, [0xFF, 0xFF, 0x00, 0x80, 0xFF, 0xFF]);
}

#[test]
fn symbol_offsets_resolve() {
    let src = ".data\nmsg: .ascii \"hello\"\n.word msg+4\n.text\nla a0, msg+1\n\
               lui a1, %hi(msg+2)\naddi a1, a1, %lo(msg-1)";
    let p = code(src).unwrap();
    assert_eq!(&p.data[5..], &0x1004u32.to_le_bytes());
    assert_eq!(
        p.blocks[0].ops[0],
        Op::Mov {
            dst: Reg(10),
            src: Value::Imm(0x1001)
        }
    );
    assert_eq!(
        p.blocks[0].ops[1],
        Op::Mov {
            dst: Reg(11),
            src: Value::Imm(0x1000)
        }
    );
    let Op::Bin { b, .. } = p.blocks[0].ops[2] else {
        panic!()
    };
    assert_eq!(b, Value::Imm(0xFFFF_FFFF));
}

#[test]
fn numeric_local_labels_resolve() {
    let p = code("1: addi t0, t0, -1\nbnez t0, 1b\nj 1f\n1: ret").unwrap();
    let Terminator::Branch { target, .. } = p.blocks[0].term else {
        panic!()
    };
    assert_eq!(target, 0x8000_0000);
    assert_eq!(p.blocks[1].term, Terminator::Jump(0x8000_000C));
}

#[test]
fn missing_local_label_errors() {
    let err = code("1: nop\nj 1f").unwrap_err();
    assert_eq!((err.line, err.col), (2, 3));
}

#[test]
fn oversized_bss_errors() {
    let src = ".bss\n".to_string() + &".zero 0x10000000\n".repeat(16);
    let err = code(&src).unwrap_err();
    assert!(err.message.contains("grows past"), "{}", err.message);
}

#[test]
fn jalr_links_after_reading_target() {
    let p = code("jalr ra, 0(ra)").unwrap();
    assert_eq!(
        p.blocks[0].term,
        Terminator::JumpIndirect {
            base: Reg(1),
            offset: 0,
            link: Some((Reg(1), 0x8000_0004))
        }
    );
}

#[test]
fn syscall_lists_abi_registers() {
    let p = compile("main: mv a7, a0\necall\nret").unwrap();
    let call = p.blocks[0].ops.iter().find_map(|o| match o {
        Op::Syscall { reads, writes } => Some((reads.clone(), writes.clone())),
        _ => None,
    });
    let regs = |s: &[u16]| s.iter().map(|&r| Reg(r)).collect::<Vec<_>>();
    assert_eq!(
        call,
        Some((regs(&[10, 11, 12, 13, 14, 15, 17]), regs(&[10])))
    );
}

#[test]
fn slots_are_named() {
    let p = compile("main: ret").unwrap();
    let names: Vec<&str> = p.slots.iter().map(|s| s.name.as_str()).collect();
    assert_eq!(names[..3], ["zero", "ra", "sp"]);
    assert_eq!(names[10], "a0");
    assert_eq!(names[31], "t6");
    assert_eq!(names[32..34], ["ft0_0", "ft0_1"]);
    assert_eq!(
        names[96..102],
        [
            "fflags",
            "frm",
            "control",
            "reservation",
            "instret",
            "instreth"
        ]
    );
    assert_eq!(p.slots[102].kind, lasm_ir::SlotKind::Temp);
    assert_eq!(p.slots.len(), 258);
    assert_eq!(p.exit, Reg(10));
}

#[test]
fn text_labels_are_recorded() {
    let p = compile(".data\nx: .word 1\n.text\nmain:\nnop\n1: j 1b").unwrap();
    assert_eq!(
        p.labels,
        [
            (0x8000_0000, "main".to_string()),
            (0x8000_0004, "1".to_string())
        ]
    );
}

#[test]
fn labels_named_outside_jumps_are_taken() {
    let p = compile(
        ".data\nt: .word two\n.text\nmain:\nj one\none:\nlui t0, %hi(three)\ntwo:\nbeqz t0, one\nthree:\nret",
    )
    .unwrap();
    assert_eq!(p.taken, [0x8000_0008, 0x8000_000C]);
}

#[test]
fn sources_mark_each_instruction() {
    let p = compile("main:\n\taddi\ta0, a0, 1\n  ret").unwrap();
    let first = p.sources.first().unwrap();
    assert_eq!((first.addr, first.line), (0x8000_0000, 2));
    assert_eq!(first.text, "addi a0, a0, 1");
    assert_eq!(p.blocks[0].ops[0], Op::Source(0));
}

#[test]
fn every_program_passes_the_checker() {
    let root = concat!(env!("CARGO_MANIFEST_DIR"), "/../../tests/programs");
    let mut count = 0;
    for entry in std::fs::read_dir(root).unwrap() {
        let path = entry.unwrap().path();
        if path.extension().is_none_or(|x| x != "s") {
            continue;
        }
        let p = compile(&std::fs::read_to_string(&path).unwrap()).unwrap();
        lasm_ir::check::check(&p).unwrap_or_else(|e| panic!("{}: {e}", path.display()));
        count += 1;
    }
    assert!(count > 0);
}

#[test]
fn instructions_are_described() {
    let note = |instr: &str| {
        let p = compile(&format!("main:\n{instr}\nl: ret\n.data\nx: .word 0")).unwrap();
        p.sources[0].note.clone()
    };
    for (instr, want) in [
        ("addi a0, a0, 1", "a0 = a0 + 1"),
        ("add a0, a1, a2", "a0 = a1 + a2"),
        ("sub t0, t1, t2", "t0 = t1 - t2"),
        ("mul a0, a0, a1", "a0 = a0 * a1"),
        ("slli a0, a1, 2", "a0 = a1 << 2"),
        ("srai a0, a1, 2", "a0 = a1 >> 2 (signed)"),
        ("li a7, 64", "a7 = 64"),
        ("mv a0, s1", "a0 = s1"),
        ("la a1, x", "a1 = &x"),
        ("lw a0, 8(sp)", "a0 = [sp + 8]"),
        ("sw a0, -4(sp)", "[sp - 4] = a0"),
        ("beq a0, zero, l", "if a0 == zero goto l"),
        ("bltu a0, a1, l", "if a0 < a1 (unsigned) goto l"),
        ("j l", "goto l"),
        ("call l", "call l"),
        ("ret", "return"),
        ("ecall", "syscall a7"),
    ] {
        assert_eq!(note(instr).as_deref(), Some(want), "{instr}");
    }
}

#[test]
fn optimize_folds_upper_and_lower_halves() {
    let mut p =
        compile("main:\nlui a0, 0x12345\naddi a0, a0, 0x678\naddi a1, a0, 1\necall\nret").unwrap();
    lasm_ir::opt::run(&mut p);
    let ops: Vec<&Op> = p.blocks[0]
        .ops
        .iter()
        .filter(|o| matches!(o, Op::Mov { .. }))
        .collect();
    assert_eq!(
        ops,
        [
            &Op::Mov {
                dst: Reg(10),
                src: Value::Imm(0x1234_5678)
            },
            &Op::Mov {
                dst: Reg(11),
                src: Value::Imm(0x1234_5679)
            }
        ]
    );
}

#[test]
fn ebreak_and_unimp_trap() {
    for (src, message) in [
        ("ebreak", "ebreak"),
        ("unimp", "illegal instruction `unimp`"),
    ] {
        let p = code(src).unwrap();
        assert_eq!(p.blocks[0].ops, vec![Op::Trap(message.into())]);
    }
}

#[test]
fn counters_read_the_clock() {
    let p = code("rdtimeh a0").unwrap();
    assert_eq!(
        p.blocks[0].ops,
        vec![
            Op::Clock {
                dst: vec![Reg(102), Reg(103)]
            },
            Op::Mov {
                dst: Reg(10),
                src: Value::Reg(Reg(103))
            }
        ]
    );
}

#[test]
fn float_ops_track_flags_only_with_fcsr() {
    let add = |dst: Vec<Reg>, args: Vec<Value>| Op::Float {
        op: lasm_ir::FloatOp::Add,
        bits: 64,
        dst,
        args,
    };
    let words = vec![
        Value::Reg(Reg(52)),
        Value::Reg(Reg(53)),
        Value::Reg(Reg(54)),
        Value::Reg(Reg(55)),
    ];
    let p = code("fadd.d fa0, fa0, fa1").unwrap();
    assert_eq!(
        p.blocks[0].ops,
        vec![add(vec![Reg(52), Reg(53)], words.clone())]
    );
    let p = code("fadd.d fa0, fa0, fa1\nfrflags a0").unwrap();
    let mut args = words;
    args.push(Value::Reg(Reg(98)));
    assert_eq!(
        p.blocks[0].ops[0],
        add(vec![Reg(52), Reg(53), Reg(102)], args)
    );
    assert_eq!(
        p.blocks[0].ops[1],
        Op::Bin {
            op: BinOp::Or,
            dst: Reg(96),
            a: Value::Reg(Reg(96)),
            b: Value::Reg(Reg(102))
        }
    );
}

#[test]
fn sc_stores_only_at_the_reserved_address() {
    let p = code("lr.w a0, (a1)\nsc.w a2, a3, (a1)").unwrap();
    let ops = &p.blocks[0].ops;
    assert!(ops.contains(&Op::Mov {
        dst: Reg(99),
        src: Value::Reg(Reg(11))
    }));
    assert!(ops.contains(&Op::Select {
        dst: Reg(104),
        cond: Cond::Eq,
        a: Value::Reg(Reg(99)),
        b: Value::Reg(Reg(11)),
        then: Value::Imm(0),
        otherwise: Value::Imm(1),
    }));
    assert_eq!(
        ops[ops.len() - 2..],
        [
            Op::Mov {
                dst: Reg(99),
                src: Value::Imm(0)
            },
            Op::Mov {
                dst: Reg(12),
                src: Value::Reg(Reg(104))
            }
        ]
    );
}

#[test]
fn instret_counts_each_block_once() {
    let p = code("main: rdinstret a0\nloop: addi a0, a0, 1\naddi a1, a1, 1\nbnez a1, loop\nret")
        .unwrap();
    let adds = |b: &Block| {
        b.ops
            .iter()
            .filter_map(|o| match o {
                Op::Bin {
                    op: BinOp::Add,
                    dst: Reg(100),
                    b: Value::Imm(n),
                    ..
                } => Some(*n),
                _ => None,
            })
            .collect::<Vec<_>>()
    };
    assert_eq!(adds(&p.blocks[0]), [1]);
    assert_eq!(adds(&p.blocks[1]), [3]);
    assert_eq!(adds(&p.blocks[2]), [1]);
    assert!(p.blocks[0].ops.contains(&Op::Mov {
        dst: Reg(10),
        src: Value::Reg(Reg(100))
    }));
    let sizes = code("main: rdinstret a0\nli a1, 5\nli a1, 0x12345\nli a1, 0x12000\nla a1, main\nlw a1, main\ncall main")
        .unwrap();
    assert_eq!(adds(&sizes.blocks[0]), [1 + 1 + 2 + 1 + 2 + 2 + 2]);
    let quiet = code("main: rdtime a0\nloop: addi a1, a1, 1\nbnez a1, loop").unwrap();
    assert!(quiet.blocks.iter().all(|b| adds(b).is_empty()));
}

#[test]
fn syscalls_read_only_their_arguments() {
    let syscall = |src| {
        code(src).unwrap().blocks[0]
            .ops
            .iter()
            .find_map(|o| match o {
                Op::Syscall { reads, writes } => Some((reads.clone(), writes.clone())),
                _ => None,
            })
            .unwrap()
    };
    let regs = |r: &[u16]| r.iter().map(|&n| Reg(n)).collect::<Vec<_>>();
    assert_eq!(
        syscall("li a7, 64\necall"),
        (regs(&[10, 11, 12, 17]), regs(&[10]))
    );
    assert_eq!(syscall("li a7, 93\necall"), (regs(&[10, 17]), vec![]));
    assert_eq!(
        syscall("li a7, 0x1003\necall"),
        (regs(&[10, 11, 12, 13, 17]), vec![])
    );
    let all = (regs(&[10, 11, 12, 13, 14, 15, 17]), regs(&[10]));
    assert_eq!(syscall("ecall"), all);
    assert_eq!(syscall("li a7, 64\nmv a7, a0\necall"), all);
    assert_eq!(syscall("li a7, 500\necall"), all);
}

#[test]
fn f32_results_are_nan_boxed() {
    let p = code("flw ft0, 4(a0)\nfmv.w.x ft1, a1").unwrap();
    let ops = &p.blocks[0].ops;
    assert_eq!(
        ops[1],
        Op::Mov {
            dst: Reg(33),
            src: Value::Imm(u32::MAX)
        }
    );
    assert_eq!(
        ops[3],
        Op::Mov {
            dst: Reg(35),
            src: Value::Imm(u32::MAX)
        }
    );
}

#[test]
fn f32_inputs_check_nan_boxing_only_where_a_double_was_written() {
    let selects = |src| {
        code(src).unwrap().blocks[0]
            .ops
            .iter()
            .filter(|o| matches!(o, Op::Select { .. }))
            .count()
    };
    assert_eq!(selects("flw ft0, 0(a0)\nfadd.s ft1, ft0, ft2"), 0);
    assert_eq!(selects("fadd.s ft1, ft0, ft2\nfld ft0, 0(a0)"), 1);
    assert_eq!(selects("fadd.s ft1, ft0, ft0\nfcvt.d.w ft0, a0"), 1);
    assert_eq!(selects("fmv.x.w a0, ft0\nfld ft0, 0(a0)"), 0);
}

#[test]
fn float_errors() {
    for (src, needle) in [
        ("fadd.d fa0, fa1, a2", "expected a float register"),
        ("fadd.d fa0, fa1, fa2, up", "expected a rounding mode"),
        ("fmin.d fa0, fa1", "takes 3 operands"),
        ("fli.s fa0, 0.3", "can't load this value"),
        ("fcvtmod.w.d a0, fa0", "needs the rounding mode `rtz`"),
        ("fadd.h fa0, fa1, a2", "expected a float register"),
    ] {
        let err = code(src).unwrap_err();
        assert!(err.message.contains(needle), "{src}: {}", err.message);
    }
}

#[test]
fn prelude_links_what_is_called() {
    let p = code("main: call memset\nret").unwrap();
    let labels: Vec<&str> = p.labels.iter().map(|(_, name)| name.as_str()).collect();
    assert_eq!(labels[..2], ["main", "memset"]);
    assert!(p.blocks.iter().any(|b| b.term == Terminator::EndOfText));
    assert!(p.sources.iter().any(|s| s.text.starts_with("prelude: ")));
    assert_eq!(code("main: ret").unwrap().labels.len(), 1);
    assert!(code("main: call __lasm_divu64").is_err());
}

#[test]
fn prelude_libm_follows_the_float_abi() {
    let soft = code("main: call sqrt\nret").unwrap();
    let hard = code("main: fmv.d fa0, fa1\ncall sqrt\nret").unwrap();
    let attribute = code(".attribute 5, \"rv32i2p1_f2p2_d2p2\"\nmain: call sqrt\nret").unwrap();
    let sqrt = |p: &lasm_ir::Program| {
        p.sources
            .iter()
            .filter(|s| s.text.starts_with("prelude: ") && s.text != "prelude: end of .text")
            .map(|s| s.text.clone())
            .collect::<Vec<_>>()
    };
    assert_eq!(sqrt(&hard), ["prelude: fsqrt.d fa0, fa0", "prelude: ret"]);
    assert_eq!(sqrt(&attribute), sqrt(&hard));
    assert_eq!(sqrt(&soft)[0], "prelude: fmvp.d.x ft0, a0, a1");
    let forced = |src, abi| crate::compile_with(src, Some(abi)).unwrap();
    assert_eq!(
        sqrt(&forced("main: call sqrt\nret", crate::FloatAbi::Double)),
        sqrt(&hard)
    );
    assert_eq!(
        sqrt(&forced(
            "main: fmv.d fa0, fa1\ncall sqrt\nret",
            crate::FloatAbi::Soft
        )),
        sqrt(&soft)
    );
    let sqrtf = "main: call sqrtf\ncall sqrt\nret";
    let single = code(&format!(".attribute 5, \"rv32i2p1_m2p0_f2p2\"\n{sqrtf}")).unwrap();
    assert_eq!(sqrt(&single)[..2], sqrt(&soft)[..2]);
    assert!(sqrt(&single).contains(&"prelude: fsqrt.s fa0, fa0".to_string()));
    let guessed = code(&format!(
        "f: fadd.s fa0, fa0, fa1\ncall __extendsfdf2\n{sqrtf}"
    ))
    .unwrap();
    assert!(sqrt(&guessed).contains(&"prelude: fcvt.d.s ft0, fa0".to_string()));
    assert!(sqrt(&guessed).contains(&"prelude: fmvp.d.x ft0, a0, a1".to_string()));
}

#[test]
fn prelude_divides_with_wide_ops() {
    let p = code("main: call __divdi3\nret").unwrap();
    let wide = p
        .blocks
        .iter()
        .flat_map(|b| &b.ops)
        .find_map(|op| match op {
            Op::Wide { op, args, .. } => Some((*op, args.clone())),
            _ => None,
        });
    let (op, args) = wide.unwrap();
    assert_eq!(op, lasm_ir::WideOp::DivS);
    assert_eq!(args[6], Value::Imm(64));
    assert_eq!(args[2], args[3]);
}

#[test]
fn csr_errors() {
    for (src, needle) in [
        ("csrw cycle, a0", "read-only"),
        ("csrr a0, mstatus", "unknown CSR `mstatus`"),
        ("csrr a0, 0x300", "not supported"),
        ("amoadd.w a0, a1, 4(a2)", "no offset"),
        ("c.frob a0", "unknown instruction `c.frob`"),
    ] {
        let err = code(src).unwrap_err();
        assert!(err.message.contains(needle), "{src}: {}", err.message);
    }
    assert!(code("csrrs a0, cycle, zero").is_ok());
}

#[test]
fn compressed_expands_to_base() {
    assert_eq!(
        code("c.addi a0, 3").unwrap().blocks,
        code("addi a0, a0, 3").unwrap().blocks
    );
    assert_eq!(
        code("c.addi16sp sp, -16").unwrap().blocks,
        code("addi sp, sp, -16").unwrap().blocks
    );
    assert_eq!(
        code("c.lwsp a0, 4(sp)").unwrap().blocks,
        code("lw a0, 4(sp)").unwrap().blocks
    );
}

#[test]
fn riscv_reports_every_bad_instruction() {
    let problems = crate::compile_report("main: frob a0\n j nowhere\n ret", None, 128).unwrap_err();
    let lines: Vec<u32> = problems.iter().map(|d| d.line).collect();
    assert_eq!(lines, [1, 2]);
}

#[test]
fn an_unknown_target_suggests_the_closest_label() {
    let problems = crate::compile_report("main: j lop\nloop: ret", None, 128).unwrap_err();
    assert_eq!(
        problems[0].help.as_deref(),
        Some("did you mean `loop` (line 2)?")
    );
}

#[test]
fn a_problem_in_the_prelude_has_no_user_line() {
    let src = "main: call __stack_chk_fail\nret\n.Llasm_smashed:\nret\n".to_string()
        + &"nop\n".repeat(120);
    let problems = crate::compile_report(&src, None, 128).unwrap_err();
    assert_eq!(problems[0].line, 0, "{:?}", problems[0]);
}

#[test]
fn riscv_slots_have_roles() {
    let p = compile("main: ret").unwrap();
    let role = |n: usize| p.slots[n].role;
    assert_eq!(role(10), Some("return value / 1st argument"));
    assert_eq!(role(11), Some("2nd argument"));
    assert_eq!(role(15), Some("6th argument"));
    assert_eq!(role(2), Some("stack"));
    assert_eq!(role(1), Some("return address"));
    assert_eq!(role(16), None);
}

#[test]
fn riscv_memory_operand_records_access() {
    let p = compile("main: sw a0, 8(sp)\nret").unwrap();
    assert_eq!(
        p.sources[0].access,
        Some(lasm_ir::Access {
            base: Some(Reg(2)),
            index: None,
            offset: 8
        })
    );
    assert_eq!(p.sources[1].access, None);
}

#[test]
fn riscv_call_marks_its_source() {
    let p = compile("main: call f\njal g\njal t0, g\nj g\njalr a1\nret\nf: ret\ng: ret").unwrap();
    let calls: Vec<bool> = p.sources.iter().map(|s| s.call).collect();
    assert_eq!(calls, [true, true, false, false, true, false, false, false]);
}

#[test]
fn a_bad_directive_keeps_earlier_problems() {
    let src = "main: frob a0
 ret
.data
.ascii 5
.word nowhere
";
    let problems = crate::compile_report(src, None, 128).unwrap_err();
    let lines: Vec<u32> = problems.iter().map(|d| d.line).collect();
    assert_eq!(lines, [1, 4, 5]);
}

#[test]
fn counts_directives_that_do_nothing() {
    let src = "\t.file \"a.c\"\n\t.globl main\nmain:\n\t.cfi_startproc\n\tret\n\t.cfi_endproc\n\t.data\nx: .word 1\n";
    assert_eq!(crate::ignored_directives(src), 4);
}

#[test]
fn fli_loads_every_constant_in_each_format() {
    let bits = |src: &str| -> Vec<u32> {
        code(src).unwrap().blocks[0]
            .ops
            .iter()
            .filter_map(|op| match op {
                Op::Mov {
                    src: Value::Imm(n), ..
                } => Some(*n),
                Op::Bin {
                    op: BinOp::Or,
                    a: Value::Imm(a),
                    b: Value::Imm(b),
                    ..
                } => Some(a | b),
                _ => None,
            })
            .collect()
    };
    assert_eq!(bits("fli.s fa0, min"), [0x0080_0000, u32::MAX]);
    assert_eq!(bits("fli.d fa0, min"), [0, 0x0010_0000]);
    assert_eq!(bits("fli.h fa0, min"), [0xFFFF_0400, u32::MAX]);
    assert_eq!(
        bits("fli.h fa0, 0.0000152587890625"),
        [0xFFFF_0100, u32::MAX]
    );
    assert_eq!(bits("fli.h fa0, -1.0"), [0xFFFF_BC00, u32::MAX]);
    assert_eq!(bits("fli.d fa0, nan"), [0, 0x7FF8_0000]);
}

#[test]
fn register_list_errors() {
    for (src, needle) in [
        ("cm.push {ra, s0-s10}, -64", "expected a list like"),
        ("cm.push {s0, s1}, -16", "expected a list like"),
        ("cm.push {ra, s1}, -16", "expected a list like"),
        ("cm.push {ra, s0-s3}, -16", "from -32 to -80"),
        ("cm.pop {ra}, 24", "from 16 to 64"),
        ("cm.push ra, -16", "expected a register list"),
        ("cm.mvsa01 s1, s1", "two different registers"),
        ("cm.mva01s s8, s0", "from s0 to s7"),
        ("amocas.d a1, a2, (a4)", "expected an even register"),
        ("lw.aq a0, 4(a1)", "no offset"),
    ] {
        let err = code(src).unwrap_err();
        assert!(err.message.contains(needle), "{src}: {}", err.message);
    }
}

#[test]
fn numbered_register_lists_are_the_same() {
    let ops = |src| code(src).unwrap().blocks[0].ops.clone();
    assert_eq!(
        ops("cm.push {ra, s0-s3}, -32"),
        ops("cm.push {x1, x8-x9, x18-x19}, -32")
    );
}

#[test]
fn symbols_can_be_named_like_registers() {
    let program = code(
        ".text\nmain:\n    la a0, f1\n    lui a1, %hi(s1)\n    call a2\n    beqz a0, t0\n    j f2\n\
         a2: ret\nt0: ret\nf2: ret\n.data\nf1: .word s1, f1+4\n.local s1\n.comm s1, 8, 4\n",
    )
    .unwrap();
    assert_eq!(program.data[..4], 0x1010u32.to_le_bytes());
    assert_eq!(program.data[4..8], 0x1004u32.to_le_bytes());
    assert_eq!(program.bss_size, 8);
}

#[test]
fn vector_instructions_call_the_unit() {
    let ops = |src| code(src).unwrap().blocks[0].ops.clone();
    let vector = |name: &str, dst: &[u16], args: &[Value]| Op::Vector {
        name: name.into(),
        dst: dst.iter().copied().map(Reg).collect(),
        args: args.to_vec(),
    };
    let i = Value::Imm;
    let r = |n| Value::Reg(Reg(n));
    for (src, want) in [
        (
            "vsetvli a0, a1, e32, m2, ta, ma",
            vector("vsetvl", &[10], &[r(11), i(0xD1), i(0)]),
        ),
        (
            "vsetvli zero, zero, e8, mf2, tu, mu",
            vector("vsetvl", &[], &[i(u32::MAX), i(7), i(1)]),
        ),
        (
            "vsetvli a0, zero, e64",
            vector("vsetvl", &[10], &[i(u32::MAX), i(0x18), i(0)]),
        ),
        (
            "vadd.vi v1, v2, -3, v0.t",
            vector("vadd_vx", &[], &[i(1), i(2), i(-3i32 as u32), i(0)]),
        ),
        (
            "vmacc.vx v1, a0, v2",
            vector("vmacc_vx", &[], &[i(1), i(2), r(10), i(1)]),
        ),
        (
            "vmsge.vi v1, v2, 5",
            vector("vmsgt_vx", &[], &[i(1), i(2), i(4), i(1)]),
        ),
        (
            "vfadd.vf v1, v2, fa0",
            vector("vfadd_vf", &[], &[i(1), i(2), r(52), r(53), i(1)]),
        ),
        (
            "vle32.v v8, (a0)",
            vector("load_32_1", &[], &[i(8), r(10), i(1), i(4), i(0), i(0)]),
        ),
        (
            "vsoxseg2ei16.v v8, (a0), v4, v0.t",
            vector("store_0_2", &[], &[i(8), r(10), i(0), i(0), i(4), i(16)]),
        ),
        (
            "vl2re8.v v8, (a0)",
            vector("load", &[], &[i(8), r(10), i(2), i(1)]),
        ),
    ] {
        assert_eq!(ops(src).last(), Some(&want), "{src}");
    }
}

#[test]
fn vector_errors() {
    for (src, needle) in [
        ("vsetvli a0, a1, m1", "expected an element width"),
        ("vsetvli a0, a1, e32, ta, m1", "out of order"),
        ("vsetvli a0, a1, e128, m1", "unknown vector setting"),
        ("vadd.vi v1, v2, 16", "outside -16..=15"),
        ("vadd.vv v1, v2, a0", "expected a vector register"),
        ("vadd.vv v1, v2, v3, v0", "expected the mask"),
        ("vmerge.vvm v1, v2, v3, v4", "expected `v0`"),
        ("vsub.vi v1, v2, 1", "unknown instruction"),
        ("vle32.v v1, 4(a0)", "no offset"),
        ("vl2r.v v1, (a0)", "can't start a group of 2"),
        ("vluxei64.v v1, (a0), v2", "no 64-bit indexes"),
        ("csrw vl, a0", "read-only"),
    ] {
        let err = code(src).unwrap_err();
        assert!(err.message.contains(needle), "{src}: {}", err.message);
    }
}

#[test]
fn may_be_operations_give_zero() {
    let ops = |src| code(src).unwrap().blocks[0].ops.clone();
    let zero = |dst| {
        vec![Op::Mov {
            dst: Reg(dst),
            src: Value::Imm(0),
        }]
    };
    assert_eq!(ops("mop.r.31 a0, a1"), zero(10));
    assert_eq!(ops("mop.rr.7 a0, a1, a2"), zero(10));
    assert_eq!(ops("ssrdp t0"), zero(5));
    for src in [
        "c.mop.15",
        "lpad 5",
        "sspush ra",
        "c.sspopchk t0",
        "c.ntl.p1",
    ] {
        assert_eq!(ops(src), [], "{src}");
    }
    for src in [
        "mop.r.32 a0, a1",
        "mop.rr.8 a0, a1, a2",
        "c.mop.2",
        "sspush a0",
        "cm.jt 32",
        "cm.jalt 31",
    ] {
        assert!(code(src).is_err(), "{src}");
    }
}

#[test]
fn guards_cost_nothing_unless_a_program_can_turn_them_on() {
    let guarded = |program: &lasm_ir::Program| {
        program
            .blocks
            .iter()
            .flat_map(|b| &b.ops)
            .any(|op| matches!(op, Op::Guard { .. } | Op::Require { .. }))
    };
    let body = "lpad 1\nsspush ra\nssrdp a0\nla a1, f\njalr a1\nsspopchk ra\nret\nf: ret\n";
    let plain = code(&format!("main: {body}")).unwrap();
    assert!(!guarded(&plain));
    assert!(plain.rodata.is_empty());
    let armed = code(&format!("main: li a7, 167\necall\n{body}")).unwrap();
    assert!(guarded(&armed));
    assert_eq!(armed.rodata.len(), 0x10000);
    assert!(code("ssamoswap.w a0, a1, 4(a2)").is_err());
}

#[test]
fn every_library_function_links() {
    let calls = [
        include_str!("../prelude.s"),
        include_str!("../libc.s"),
        include_str!("../libstdc++.s"),
        include_str!("../cow.s"),
    ]
    .into_iter()
    .flat_map(str::lines)
    .filter_map(|line| line.strip_suffix(':'))
    .filter(|name| name.starts_with(|c: char| c == '_' || c.is_alphabetic()))
    .filter(|name| !name.contains('.') && !name.ends_with("_throws"))
    .map(|name| format!("    j {name}\n"))
    .collect::<String>();
    for abi in [
        crate::FloatAbi::Soft,
        crate::FloatAbi::Single,
        crate::FloatAbi::Double,
    ] {
        crate::compile_with(&format!("main:\n{calls}"), Some(abi)).unwrap();
    }
}

#[test]
fn thread_locals_and_the_got_name_the_symbol_itself() {
    let data = "\n.data\nx: .word 1\nv: .word 7\n";
    let program = |body: &str| code(&format!("main:\n{body}\nret{data}")).unwrap();
    let plain = program("lui a0, %hi(v)\naddi a0, a0, %lo(v)");
    for body in [
        "lui a0, %tprel_hi(v)\naddi a0, a0, %tprel_lo(v)",
        "1: auipc a0, %tls_gd_pcrel_hi(v)\naddi a0, a0, %pcrel_lo(1b)",
    ] {
        assert_eq!(program(body).blocks, plain.blocks, "{body}");
    }
    let got = program("1: auipc a0, %got_pcrel_hi(v)\nlw a0, %pcrel_lo(1b)(a0)");
    assert_eq!(got.data, [1, 0, 0, 0, 7, 0, 0, 0, 4, 0x10, 0, 0]);
    let add = program("lui a0, %tprel_hi(v)\nadd a0, a0, tp, %tprel_add(v)");
    assert_eq!(add.blocks, program("lui a0, %hi(v)\nadd a0, a0, tp").blocks);
}

fn end(arch: &str, body: &str) -> u32 {
    let src = format!(".attribute 5, \"{arch}\"\nmain:\n{body}\nend: ret\n");
    super::label_addresses(crate::parser::parse(&src).unwrap()).unwrap()["end"] - lasm_ir::TEXT_BASE
}

#[test]
fn instructions_have_the_length_clang_gives_them() {
    let (plain, short) = ("rv32i2p1_m2p0", "rv32i2p1_m2p0_f2p2_d2p2_c2p0");
    for (body, long, compressed) in [
        ("addi a0, a0, 31", 4, 2),
        ("addi a0, a0, 32", 4, 4),
        ("addi sp, sp, -512", 4, 2),
        ("addi a0, sp, 1020", 4, 2),
        ("addi a6, sp, 16", 4, 4),
        ("add a0, a1, a0", 4, 2),
        ("sub a0, a1, a0", 4, 4),
        ("mv t0, t1", 4, 2),
        ("li a0, 2048", 8, 4),
        ("li a0, 0x1f01f", 8, 4),
        ("li a0, 0x12345678", 8, 8),
        ("lui sp, 1", 4, 4),
        ("lw a0, 124(a1)", 4, 2),
        ("lw a0, 128(a1)", 4, 4),
        ("lw ra, 252(sp)", 4, 2),
        ("fld fa0, 248(a0)", 4, 2),
        ("lw a0, end", 8, 8),
        ("la a0, end", 8, 8),
        ("call end", 8, 8),
        ("j end", 4, 2),
        ("beqz a0, end", 4, 2),
        ("beqz t0, end", 4, 4),
        ("jr a0", 4, 2),
        ("jalr a0", 4, 2),
        ("sext.b a0, a0", 8, 4),
        ("c.addi a0, 1", 2, 2),
        (".option push\n.option norvc\nnop\n.option pop\nnop", 8, 6),
        (".option rvc\nnop", 2, 2),
    ] {
        assert_eq!(end(plain, body), long, "{body}");
        assert_eq!(end(short, body), compressed, "{body}");
    }
    assert_eq!(end("rv32i2p1_m2p0_c2p0_zcb1p0", "mul a0, a0, a1"), 2);
    assert_eq!(end("rv32i2p1_zbb1p0", "sext.b a0, a0"), 4);
}

#[test]
fn branches_grow_when_their_target_is_far() {
    let far = |arch: &str, branch: &str, n: usize| {
        end(arch, &format!("{branch}, end\n{}", "ecall\n".repeat(n))) - 4 * n as u32
    };
    let short = "rv32i2p1_c2p0";
    assert_eq!(far(short, "beqz a0", 63), 2);
    assert_eq!(far(short, "beqz a0", 64), 4);
    assert_eq!(far(short, "beqz a0", 1024), 6);
    assert_eq!(far(short, "blt a0, a1", 1024), 8);
    assert_eq!(far("rv32i2p1", "beqz a0", 1022), 4);
    assert_eq!(far("rv32i2p1", "beqz a0", 1023), 8);
}

#[test]
fn an_offset_too_large_for_64_bits_wraps() {
    let src = "main: srli a0, main-9223372036854775808, 2\nret";
    assert!(code(src).is_err());
}

#[test]
fn text_with_data_in_it_is_in_memory() {
    let src = ".word 9\nf: li a0, 30\nret\n.p2align 4\nmain: la a1, f\nlw a2, -4(a1)\nret\ntable: .word 1, main\n.data\nd: .byte 5";
    let program = compile(src).unwrap();
    let text = program.text();
    assert!(text.start < lasm_ir::TEXT_BASE);
    assert!(program.rodata.end as usize == lasm_ir::DATA_BASE as usize + program.data.len());
    let at = |offset: usize| {
        let from = (program.rodata.start - lasm_ir::DATA_BASE) as usize + offset;
        u32::from_le_bytes(program.data[from..from + 4].try_into().unwrap())
    };
    assert_eq!((at(0), at(4)), (9, 0));
    assert_eq!(program.entry, program.rodata.start + 16);
    assert_eq!(at(32), 1);
    assert_eq!(at(36), program.entry);
    assert_eq!(program.taken, [program.rodata.start + 4, program.entry]);
}

#[test]
fn threads_share_one_reservation_in_memory() {
    let turns = "main:\n    lr.w a0, (a1)\n    sc.w a2, a3, (a1)\n    ret\n";
    let alone = compile(turns).unwrap();
    let threads = compile(&format!("{turns}    call pthread_create\n")).unwrap();
    let stores = |p: &lasm_ir::Program| {
        let main = &p.blocks[0];
        main.ops
            .iter()
            .filter(|op| matches!(op, Op::Store { .. }))
            .count()
    };
    // The load and the store each set it as well.
    assert_eq!((stores(&alone), stores(&threads)), (1, 3));
    assert!(
        !alone.threads && alone.library.is_none() && threads.threads && threads.library.is_some()
    );
}

#[test]
fn a_process_made_in_a_handler_can_go_on_at_a_system_call() {
    let turns = "main:\n    li a7, 64\n    ecall\n    bnez a0, main\n    ret\n";
    let calls = |rest: &str| {
        let program = compile(&format!("{turns}{rest}")).unwrap();
        let ecall = program.entry + 4;
        (
            program.blocks.iter().any(|b| b.addr == ecall),
            program.taken.contains(&ecall),
        )
    };
    let watches = "    call sigaction\n";
    assert_eq!(calls(watches), (false, false));
    assert_eq!(calls("    call fork\n"), (false, false));
    assert_eq!(calls(&format!("{watches}    call fork\n")), (true, true));
}

#[test]
fn many_unknown_symbols_are_reported_quickly() {
    let mut src = String::from("main: ret\n");
    for n in 0..20_000 {
        src += &format!("l{n}: call missing{n}\n");
    }
    let from = std::time::Instant::now();
    let problems = crate::compile_report(&src, None, 128).unwrap_err();
    assert_eq!(problems.len(), lasm_ir::MAX_PROBLEMS);
    assert!(from.elapsed().as_secs() < 20);
}
