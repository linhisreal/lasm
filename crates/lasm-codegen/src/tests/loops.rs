use super::*;

#[test]
fn self_loop_stays_in_its_function() {
    let out = emit(&lasm_riscv::compile(BRANCHES).unwrap(), "b.s", &PLAIN);
    let start = out.find("[0x80000008] = function").expect(&out);
    let body = &out[start..start + out[start..].find("\t\t\tend,").unwrap()];
    assert!(body.contains("function(): ...number?"), "{body}");
    assert!(body.contains("for turn = 1, 64 do"), "{body}");
    assert!(body.contains("continue"), "{body}");
    assert!(body.contains("return 0x80000010, turn"), "{body}");
    assert!(body.contains("return 0x80000008, 64"), "{body}");
    assert!(!out.contains("loopBudget"), "{out}");
}

#[test]
fn a_loop_head_runs_its_branches_as_if_else() {
    let src = "main:\n    li t0, 10\nloop:\n    andi t1, t0, 1\n    beqz t1, even\n    addi a0, a0, 3\n    j next\neven:\n    addi a0, a0, 1\nnext:\n    addi t0, t0, -1\n    bnez t0, loop\n    ret\n";
    let out = emit(&lasm_riscv::compile(src).unwrap(), "r.s", &PLAIN);
    let flat: Vec<&str> = out.lines().map(str::trim_start).collect();
    let flat = flat.join("\n");
    let head = "if pc == 0x80000004 then\n\
                t1 = bit32.band(t0, 1) :: number\n\
                if t1 == 0 then\n\
                a0 = bit32.bor(a0 + 1, 0) :: number\n\
                else\n\
                a0 = bit32.bor(a0 + 3, 0) :: number\n\
                end\n\
                t0 = bit32.bor(t0 - 1, 0) :: number\n\
                if t0 ~= 0 then\n\
                continue\n\
                end\n\
                return 0x80000020, turn\n\
                end\n";
    assert!(flat.contains(head), "{out}");
    let lines: Vec<&str> = out.lines().collect();
    let at = lines
        .iter()
        .position(|l| l.trim_start() == "if t1 == 0 then")
        .expect(&out);
    assert_eq!(
        lines[at + 1].len() - lines[at + 1].trim_start().len(),
        lines[at].len() - lines[at].trim_start().len() + 1,
        "{out}"
    );
}

#[test]
fn a_side_exit_into_the_loop_becomes_if_else_too() {
    let src = "main:\n    li t0, 10\nloop:\n    andi t1, t0, 1\n    beqz t1, even\n    addi a0, a0, 3\n    j next\neven:\n    addi a0, a0, 1\nnext:\n    addi t0, t0, -1\n    bnez t0, loop\n    ret\n";
    let mut program = lasm_riscv::compile(src).unwrap();
    lasm_ir::opt::run(&mut program);
    let out = emit(&program, "r.s", &PLAIN);
    let flat: Vec<&str> = out.lines().map(str::trim_start).collect();
    let flat = flat.join("\n");
    let head = "if t1 == 0 then\n\
                a0 = bit32.bor(a0 + 1, 0) :: number\n\
                else\n\
                a0 = bit32.bor(a0 + 3, 0) :: number\n\
                end\n\
                t0 = bit32.bor(t0 - 1, 0) :: number\n\
                if t0 ~= 0 then\n\
                continue\n\
                end\n";
    assert!(flat.contains(head), "{out}");
}

#[test]
fn loop_members_only_jumped_to_from_inside_get_no_entry() {
    let src = "main:\n    li t0, 10\nloop:\n    andi t1, t0, 1\n    beqz t1, even\n    addi a0, a0, 3\n    j next\neven:\n    addi a0, a0, 1\nnext:\n    addi t0, t0, -1\n    bnez t0, loop\n    ret\n";
    let mut program = lasm_riscv::compile(src).unwrap();
    lasm_ir::opt::run(&mut program);
    let out = emit(&program, "r.s", &PLAIN);
    assert_eq!(out.matches("pc == ").count(), 1, "{out}");
    assert_eq!(out.matches("return loops[1](").count(), 1, "{out}");
}

#[test]
fn loop_regions_run_their_blocks_in_one_function() {
    let src = "main:\n    li t0, 10\nloop:\n    andi t1, t0, 1\n    beqz t1, even\n    addi a0, a0, 3\n    j next\neven:\n    addi a0, a0, 1\nnext:\n    addi t0, t0, -1\n    bnez t0, loop\n    ret\n";
    let out = emit(&lasm_riscv::compile(src).unwrap(), "r.s", &PLAIN);
    let start = out.find("local loops").expect(&out);
    let body = &out[start..start + out[start..].find("\n\t\t\tend,").unwrap()];
    for want in [
        "function(start: number): (number?, number)",
        "local pc = start",
        "for turn = 1, 64 do",
        "if pc == 0x80000004 then",
        "return 0x80000020, turn",
        "return pc, 64",
    ] {
        assert!(body.contains(want), "{want}\n{body}");
    }
    assert!(
        out.contains("[0x80000004] = function(): ...number?\n\t\t\t\treturn loops[1](0x80000004)"),
        "{out}"
    );
    let code = &out[out.find("blocks = function").unwrap()..];
    for member in ["0x8000000C", "0x80000018"] {
        assert!(!code.contains(&format!("[{member}]")), "{out}");
    }
}

#[test]
fn looped_lines_stay_within_100_columns() {
    for (dsts, k, n, term) in (2..=4u16)
        .flat_map(|d| [0u16, 10, 100].map(move |k| (d, k)))
        .flat_map(|(d, k)| (2..=8).map(move |n| (d, k, n)))
        .flat_map(|(d, k, n)| [0, 0x8000_0000].map(move |t| (d, k, n, Terminator::Jump(t))))
    {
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
                ops: vec![Op::Wide {
                    op: WideOp::DivS,
                    dst: (0..dsts).map(|i| Reg(200 + i)).collect(),
                    args: vec![Value::Reg(Reg(k)); n],
                }],
                term,
            }],
        };
        let out = emit(&program, "w.s", &PLAIN);
        assert!(
            out.lines().all(|l| l.replace('\t', "    ").len() <= 100),
            "{out}"
        );
    }
}

#[test]
fn a_loop_keeps_float_doubles_across_turns() {
    let r = |n| Value::Reg(Reg(n));
    let ops = vec![
        Op::Float {
            op: FloatOp::Add,
            bits: 64,
            dst: vec![Reg(32), Reg(33)],
            args: vec![r(32), r(33), r(36), r(37)],
        },
        Op::Bin {
            op: BinOp::Add,
            dst: Reg(0),
            a: r(0),
            b: Value::Imm(1),
        },
    ];
    let mut program = named(48, 0..0, ops);
    program.blocks[0].term = Terminator::Branch {
        cond: Cond::Ne,
        a: r(0),
        b: Value::Imm(10),
        target: 0x8000_0000,
        fallthrough: 0x8000_0004,
    };
    let out = emit(&program, "f.s", &PLAIN)
        .replace("r[", "s")
        .replace("]", "");
    let has = |text: &str| out.contains(&text.replace('\n', "\n\t\t\t\t"));
    assert!(
        has("local d32 = f64(s32, s33)\nlocal d36 = f64(s36, s37)"),
        "{out}"
    );
    assert!(
        has("local d36 = f64(s36, s37)\nfor turn = 1, 64 do"),
        "{out}"
    );
    assert!(
        has("\td32 = fx\n\ts0 = bit32.bor(s0 + 1, 0) :: number\n\tif s0 ~= 10 then\n\t\tcontinue"),
        "{out}"
    );
    assert!(has("\tend\n\ts32, s33 = words(d32)"), "{out}");
    assert!(
        has("end\ns32, s33 = words(d32)\nreturn 0x80000000, 64"),
        "{out}"
    );
}

#[test]
fn a_loop_keeps_doubles_that_controlled_ops_use() {
    let r = |n| Value::Reg(Reg(n));
    let ops = vec![
        Op::Float {
            op: FloatOp::Mul,
            bits: 64,
            dst: vec![Reg(32), Reg(33), Reg(48)],
            args: vec![r(32), r(33), r(36), r(37), r(40)],
        },
        Op::Bin {
            op: BinOp::Or,
            dst: Reg(41),
            a: r(41),
            b: r(48),
        },
        Op::Bin {
            op: BinOp::Add,
            dst: Reg(0),
            a: r(0),
            b: Value::Imm(1),
        },
    ];
    let mut program = named(48, 48..49, ops);
    program.blocks[0].term = Terminator::Branch {
        cond: Cond::Ne,
        a: r(0),
        b: Value::Imm(10),
        target: 0x8000_0000,
        fallthrough: 0x8000_0004,
    };
    let out = emit(&program, "f.s", &PLAIN)
        .replace("r[", "s")
        .replace("]", "");
    let has = |text: &str| out.contains(&text.replace('\n', "\n\t\t\t\t"));
    assert!(
        has("local d36 = f64(s36, s37)\nfor turn = 1, 64 do\n\tlocal fx = d32 * d36"),
        "{out}"
    );
    assert!(
        has("\td32 = fx\n\ts41 = bit32.bor(s41, t48) :: number"),
        "{out}"
    );
}

#[test]
fn a_loop_region_keeps_float_doubles_across_turns() {
    let r = |n| Value::Reg(Reg(n));
    let mut program = named(
        48,
        0..0,
        vec![Op::Float {
            op: FloatOp::Add,
            bits: 64,
            dst: vec![Reg(32), Reg(33)],
            args: vec![r(32), r(33), r(36), r(37)],
        }],
    );
    program.blocks[0].term = Terminator::Jump(0x8000_0004);
    program.blocks.push(Block {
        addr: 0x8000_0004,
        ops: vec![Op::Bin {
            op: BinOp::Add,
            dst: Reg(0),
            a: r(0),
            b: Value::Imm(1),
        }],
        term: Terminator::Branch {
            cond: Cond::Ne,
            a: r(0),
            b: Value::Imm(10),
            target: 0x8000_0000,
            fallthrough: 0x8000_0008,
        },
    });
    let out = emit(&program, "f.s", &PLAIN)
        .replace("r[", "s")
        .replace("]", "");
    let has = |text: &str| out.contains(&text.replace('\n', "\n\t\t\t\t"));
    assert!(
        has("local d36 = f64(s36, s37)\nlocal pc = start\nfor turn = 1, 64 do"),
        "{out}"
    );
    assert!(
        has(
            "\t\td32 = fx\n\t\ts0 = bit32.bor(s0 + 1, 0) :: number\n\t\tif s0 ~= 10 then\n\t\t\tcontinue\n\t\tend"
        ),
        "{out}"
    );
    assert!(
        has("\tend\nend\ns32, s33 = words(d32)\nreturn pc, 64"),
        "{out}"
    );
}

#[test]
fn a_loop_keeps_doubles_its_exit_tail_reads_as_words() {
    let r = |n| Value::Reg(Reg(n));
    let ops = vec![
        Op::Float {
            op: FloatOp::Add,
            bits: 64,
            dst: vec![Reg(32), Reg(33)],
            args: vec![r(32), r(33), r(36), r(37)],
        },
        Op::Bin {
            op: BinOp::Add,
            dst: Reg(0),
            a: r(0),
            b: Value::Imm(1),
        },
        Op::Exit {
            cond: Cond::Ne,
            a: r(0),
            b: Value::Imm(10),
            target: 0x8000_0000,
        },
        Op::Float {
            op: FloatOp::Truncate,
            bits: 64,
            dst: vec![Reg(2), Reg(3)],
            args: vec![r(32), r(33), Value::Imm(32)],
        },
    ];
    let mut program = named(48, 0..0, ops);
    program.blocks[0].term = Terminator::Jump(0x8000_0010);
    let out = emit(&program, "f.s", &PLAIN)
        .replace("r[", "s")
        .replace("]", "");
    let has = |text: &str| out.contains(&text.replace('\n', "\n\t\t\t\t"));
    assert!(
        has("local d32 = f64(s32, s33)\nlocal d36 = f64(s36, s37)"),
        "{out}"
    );
    assert!(
        has("\tif s0 ~= 10 then\n\t\tcontinue\n\tend\n\tfx = -2147483648\n\tif d32 > "),
        "{out}"
    );
}

#[test]
fn a_taken_loop_member_keeps_its_entry() {
    let r = |n| Value::Reg(Reg(n));
    let mut program = named(4, 0..0, Vec::new());
    program.taken.push(0x8000_0004);
    program.blocks[0].term = Terminator::Jump(0x8000_0004);
    program.blocks.push(Block {
        addr: 0x8000_0004,
        ops: vec![Op::Bin {
            op: BinOp::Add,
            dst: Reg(0),
            a: r(0),
            b: Value::Imm(1),
        }],
        term: Terminator::Branch {
            cond: Cond::Ne,
            a: r(0),
            b: Value::Imm(10),
            target: 0x8000_0000,
            fallthrough: 0x8000_0008,
        },
    });
    let out = emit(&program, "f.s", &PLAIN);
    assert!(
        out.contains(
            "\t\tlocal loops: { (number) -> (number?, number) } = {\n\t\t\tfunction(start: number): (number?, number)\n\t\t\t\tlocal pc = start\n"
        ),
        "{out}"
    );
    for at in ["0x80000000", "0x80000004"] {
        assert!(
            out.contains(&format!(
                "\t\t\t[{at}] = function(): ...number?\n\t\t\t\treturn loops[1]({at})\n\t\t\tend,\n"
            )),
            "{out}"
        );
    }
    assert_eq!(
        out.matches("s0 = bit32.bor(s0 + 1, 0) :: number").count(),
        2,
        "{out}"
    );
}

#[test]
fn a_loop_does_not_load_doubles_only_its_exit_tail_reads() {
    let r = |n| Value::Reg(Reg(n));
    let add = |dst: u16, args: [u16; 4]| Op::Float {
        op: FloatOp::Add,
        bits: 64,
        dst: vec![Reg(dst), Reg(dst + 1)],
        args: args.map(r).to_vec(),
    };
    let ops = vec![
        add(32, [32, 33, 36, 37]),
        Op::Bin {
            op: BinOp::Add,
            dst: Reg(0),
            a: r(0),
            b: Value::Imm(1),
        },
        Op::Exit {
            cond: Cond::Ne,
            a: r(0),
            b: Value::Imm(10),
            target: 0x8000_0000,
        },
        Op::Bin {
            op: BinOp::Xor,
            dst: Reg(48),
            a: r(41),
            b: Value::Imm(0x8000_0000),
        },
        add(44, [40, 48, 32, 33]),
    ];
    let mut program = named(48, 48..49, ops);
    program.blocks[0].term = Terminator::Jump(0x8000_0010);
    let out = emit(&program, "f.s", &PLAIN)
        .replace("r[", "s")
        .replace("]", "");
    let (before, body) = out.split_once("for turn").unwrap();
    assert!(before.contains("local d32 = f64(s32, s33)"), "{out}");
    assert!(!before.contains("t48"), "{out}");
    assert!(body.contains("d40 = f64(s40, t48)"), "{out}");
}

#[test]
fn a_thread_can_stop_before_a_block_that_syncs() {
    let turns = "main:\n    call pthread_create\n    li t0, 9\nloop:\n    andi t1, t0, 1\n    beqz t1, next\n    amoadd.w a0, a1, (a2)\nnext:\n    addi t0, t0, -1\n    bnez t0, loop\n    ret\n";
    let mut p = lasm_riscv::compile(turns).unwrap();
    let out = emit(&p, "t.s", &PLAIN);
    let table = out.split("threads = {").nth(1).expect(&out);
    let table = &table[..table.find("\n\t},").unwrap()];
    assert!(out.contains("\n\tlibrary = 0x80000028,"), "{out}");
    assert!(table.contains("0x80000014, "), "{table}");
    assert!(!table.contains("0x80000018,"), "{table}");
    assert!(out.contains("return 0x80000014, turn"), "{out}");
    p.threads = false;
    let out = emit(&p, "t.s", &PLAIN);
    assert!(!out.contains("return 0x80000014, turn"), "{out}");
}
