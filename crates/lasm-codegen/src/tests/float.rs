use super::*;

#[test]
fn float_results_stay_doubles_within_a_block() {
    let r = |n| Value::Reg(Reg(n));
    let f = |op, dst: u16, args: Vec<Value>| Op::Float {
        op,
        bits: 64,
        dst: vec![Reg(dst), Reg(dst + 1)],
        args,
    };
    let ops = vec![
        f(FloatOp::Mul, 32, vec![r(32), r(33), r(36), r(37)]),
        f(FloatOp::Add, 40, vec![r(40), r(41), r(32), r(33)]),
    ];
    let out = emit(&named(48, 0..0, ops), "f.s", &PLAIN)
        .replace("r[", "s")
        .replace("]", "");
    assert!(out.contains("local fb = buffer.create(8)"), "{out}");
    assert!(out.contains("fx = d32 * d36"), "{out}");
    assert!(out.contains("fx = d40 + d32"), "{out}");
    assert_eq!(out.matches("d32 = f64(s32, s33)").count(), 1, "{out}");
    assert!(out.contains("s40, s41 = words(d40)"), "{out}");
    assert!(
        out.contains("if fx == 0 and d32 ~= 0 and d36 ~= 0 or fx ~= fx then"),
        "{out}"
    );
    assert!(
        out.contains("if fx == 0 and d40 ~= -d32 or fx ~= fx then"),
        "{out}"
    );
}

#[test]
fn an_f32_result_read_again_stays_a_double() {
    let r = |n| Value::Reg(Reg(n));
    let f = |op, dst: u16, args: Vec<Value>| Op::Float {
        op,
        bits: 32,
        dst: vec![Reg(dst)],
        args,
    };
    let ops = vec![
        f(FloatOp::Mul, 32, vec![r(34), r(36)]),
        f(FloatOp::Add, 38, vec![r(38), r(32)]),
        f(FloatOp::Add, 40, vec![r(40), r(36)]),
    ];
    let out = emit(&named(48, 0..0, ops), "f.s", &PLAIN)
        .replace("r[", "s")
        .replace("]", "");
    assert!(
        out.contains("buffer.writef32(fb, 0, fx)\n\t\t\t\t\ts32 = buffer.readu32(fb, 0)\n\t\t\t\t\tfx = buffer.readf32(fb, 0)\n\t\t\t\tend\n\t\t\t\tlocal d32 = fx\n"),
        "{out}"
    );
    assert!(out.contains("fx = d38 + d32"), "{out}");
    assert_eq!(
        out.matches("buffer.writeu32(fb, 0, s32)").count(),
        1,
        "{out}"
    );
    assert_eq!(
        out.matches("fx = buffer.readf32(fb, 0)\n\t\t\t\tend")
            .count(),
        1,
        "{out}"
    );
}

#[test]
fn an_f32_result_only_a_runtime_call_reads_is_not_read_back() {
    let r = |n| Value::Reg(Reg(n));
    let f = |dst: u16, args: Vec<Value>| Op::Float {
        op: FloatOp::Mul,
        bits: 32,
        dst: vec![Reg(dst)],
        args,
    };
    let ops = vec![f(32, vec![r(34), r(36)]), f(48, vec![r(32), r(36)])];
    let out = emit(&named(48, 48..50, ops), "f.s", &PLAIN);
    assert!(
        !out.contains("fx = buffer.readf32(fb, 0)\n\t\t\t\tend"),
        "{out}"
    );
}

#[test]
fn an_f32_result_read_inline_after_a_runtime_call_stays_a_double() {
    let r = |n| Value::Reg(Reg(n));
    let f = |dst: u16, args: Vec<Value>| Op::Float {
        op: FloatOp::Mul,
        bits: 32,
        dst: vec![Reg(dst)],
        args,
    };
    let ops = vec![
        f(32, vec![r(34), r(36)]),
        f(48, vec![r(32), r(36)]),
        f(38, vec![r(32), r(36)]),
    ];
    let out = emit(&named(48, 48..50, ops), "f.s", &PLAIN);
    assert!(
        out.contains("fx = buffer.readf32(fb, 0)\n\t\t\t\tend\n\t\t\t\tlocal d32 = fx"),
        "{out}"
    );
}

#[test]
fn conversion_compare_and_min_run_on_doubles() {
    let r = |n| Value::Reg(Reg(n));
    let ops = vec![
        Op::Float {
            op: FloatOp::FromInt,
            bits: 64,
            dst: vec![Reg(32), Reg(33)],
            args: vec![r(0), Value::Imm(0), Value::Imm(32)],
        },
        Op::Float {
            op: FloatOp::Min,
            bits: 64,
            dst: vec![Reg(36), Reg(37)],
            args: vec![r(32), r(33), r(40), r(41)],
        },
        Op::Float {
            op: FloatOp::Compare,
            bits: 64,
            dst: vec![Reg(4)],
            args: vec![r(36), r(37), r(32), r(33)],
        },
    ];
    let out = emit(&named(48, 0..0, ops), "f.s", &PLAIN)
        .replace("r[", "s")
        .replace("]", "");
    assert!(!out.contains("fp."), "{out}");
    assert!(
        out.contains("fx = if s0 >= 0x80000000 then s0 - 4294967296 else s0"),
        "{out}"
    );
    let has = |text: &str| out.contains(&text.replace('\n', "\n\t\t\t\t"));
    assert!(
        has("fx = d40\nif d32 < d40 then\n\tfx = d32\nend\nlocal d36 = fx"),
        "{out}"
    );
    assert!(
        has("elseif d36 > d32 then\n\tfx = 0\nelseif d36 == d32 then"),
        "{out}"
    );
    assert!(has("end\ns4 = fx"), "{out}");
}

#[test]
fn operands_that_share_only_their_low_word_get_a_local_each() {
    let r = |n| Value::Reg(Reg(n));
    let ops = vec![
        Op::Bin {
            op: BinOp::Xor,
            dst: Reg(48),
            a: r(33),
            b: Value::Imm(0x8000_0000),
        },
        Op::Float {
            op: FloatOp::Mul,
            bits: 64,
            dst: vec![Reg(36), Reg(37)],
            args: vec![r(32), r(33), r(32), r(48)],
        },
    ];
    let out = emit(&named(48, 48..49, ops), "f.s", &PLAIN)
        .replace("r[", "s")
        .replace("]", "");
    assert!(out.contains("d32 = f64(s32, s33)"), "{out}");
    assert!(out.contains("d32b = f64(s32, t48)"), "{out}");
    assert!(out.contains("fx = d32 * d32b"), "{out}");
}

#[test]
fn a_temp_reused_after_a_float_compare_is_written_and_tested_as_itself() {
    let r = |n| Value::Reg(Reg(n));
    let odd = |dst, a, b| Op::Bin {
        op: BinOp::And,
        dst: Reg(dst),
        a,
        b,
    };
    let ops = vec![
        Op::Float {
            op: FloatOp::Compare,
            bits: 64,
            dst: vec![Reg(48)],
            args: vec![r(32), r(33), Value::Imm(0), Value::Imm(0x3FF0_0000)],
        },
        odd(49, r(48), Value::Imm(1)),
        Op::Exit {
            cond: Cond::Eq,
            a: r(49),
            b: Value::Imm(0),
            target: 0x8000_0010,
        },
        odd(49, r(4), r(6)),
        Op::Mov {
            dst: Reg(8),
            src: r(49),
        },
    ];
    let mut program = named(48, 48..50, ops);
    program.blocks[0].term = Terminator::Branch {
        cond: Cond::Eq,
        a: r(49),
        b: Value::Imm(0),
        target: 0x8000_0010,
        fallthrough: 0x8000_0004,
    };
    let out = emit(&program, "f.s", &PLAIN)
        .replace("r[", "s")
        .replace("]", "");
    assert!(out.contains("if d32 >= 1.0 then"), "{out}");
    assert!(out.contains("t49 = bit32.band(s4, s6)"), "{out}");
    assert!(out.contains("if t49 == 0 then"), "{out}");
}

#[test]
fn a_float_compare_outlives_other_uses_of_its_bits_temp() {
    let r = |n| Value::Reg(Reg(n));
    let ops = vec![
        Op::Float {
            op: FloatOp::Compare,
            bits: 64,
            dst: vec![Reg(48)],
            args: vec![r(32), r(33), Value::Imm(0), Value::Imm(0x3FF0_0000)],
        },
        Op::Mov {
            dst: Reg(49),
            src: Value::Imm(4096),
        },
        Op::Mov {
            dst: Reg(8),
            src: r(49),
        },
        Op::Bin {
            op: BinOp::And,
            dst: Reg(49),
            a: r(48),
            b: Value::Imm(1),
        },
    ];
    let mut program = named(48, 48..50, ops);
    program.blocks[0].term = Terminator::Branch {
        cond: Cond::Ne,
        a: r(49),
        b: Value::Imm(0),
        target: 0x8000_0010,
        fallthrough: 0x8000_0004,
    };
    let out = emit(&program, "f.s", &PLAIN);
    assert!(out.contains("if not (d32 >= 1.0) then"), "{out}");
    assert!(out.contains("t49 = 4096"), "{out}");
    assert!(!out.contains("t48"), "{out}");
}

#[test]
fn a_float_compare_read_only_by_a_branch_becomes_its_condition() {
    let r = |n| Value::Reg(Reg(n));
    let compare = Op::Float {
        op: FloatOp::Compare,
        bits: 64,
        dst: vec![Reg(48)],
        args: vec![r(32), r(33), Value::Imm(0), Value::Imm(0x3FF0_0000)],
    };
    let branch = |cond, a, k| Terminator::Branch {
        cond,
        a: r(a),
        b: Value::Imm(k),
        target: 0x8000_0010,
        fallthrough: 0x8000_0004,
    };
    let shown = |ops: Vec<Op>, term| {
        let mut program = named(48, 48..50, ops);
        program.blocks[0].term = term;
        emit(&program, "f.s", &PLAIN)
            .replace("r[", "s")
            .replace("]", "")
    };
    let odd = Op::Bin {
        op: BinOp::And,
        dst: Reg(49),
        a: r(48),
        b: Value::Imm(1),
    };
    let out = shown(vec![compare.clone(), odd], branch(Cond::Eq, 49, 0));
    assert!(out.contains("if d32 >= 1.0 then"), "{out}");
    assert!(!out.contains("fx") && !out.contains("bit32"), "{out}");
    let exit = Op::Exit {
        cond: Cond::Ne,
        a: r(48),
        b: Value::Imm(0),
        target: 0x8000_0010,
    };
    let out = shown(vec![compare.clone(), exit], Terminator::Jump(0x8000_0004));
    assert!(out.contains("if not (d32 > 1.0) then"), "{out}");
    assert_eq!(negate("not (x > y)"), "x > y");
    assert_eq!(negate("not (a) or (b)"), "not (not (a) or (b))");
    let out = shown(vec![compare.clone()], branch(Cond::Geu, 48, 2));
    assert!(
        out.contains("if not (d32 < 1.0 or d32 > 1.0) then"),
        "{out}"
    );
    let snapshot = Op::Mov {
        dst: Reg(4),
        src: r(48),
    };
    let out = shown(vec![compare, snapshot], branch(Cond::Ne, 48, 0));
    assert!(out.contains("local t48 = fx"), "{out}");
}

#[test]
fn a_cached_double_is_named_after_its_register() {
    let r = |n| Value::Reg(Reg(n));
    let ops = vec![
        Op::Float {
            op: FloatOp::Add,
            bits: 64,
            dst: vec![Reg(32), Reg(33)],
            args: vec![r(32), r(33), r(36), r(37)],
        },
        Op::Mov {
            dst: Reg(0),
            src: r(33),
        },
    ];
    let mut program = named(48, 0..0, ops);
    for (n, name) in [
        (32, "xmm0_0"),
        (33, "xmm0_1"),
        (36, "xmm1_0"),
        (37, "xmm1_1"),
    ] {
        program.slots[n].name = name.to_string();
    }
    let out = emit(&program, "f.s", &PLAIN);
    for want in [
        "local xmm0 = f64(xmm0_0, xmm0_1)",
        "local xmm1 = f64(r[36], r[37])",
        "local fx = xmm0 + xmm1",
        "xmm0_0, xmm0_1 = words(xmm0)",
    ] {
        assert!(out.contains(want), "{want}\n{out}");
    }
}

#[test]
fn doubles_cross_to_words_through_two_helpers() {
    let r = |n| Value::Reg(Reg(n));
    let ops = vec![
        Op::Float {
            op: FloatOp::Add,
            bits: 64,
            dst: vec![Reg(32), Reg(33)],
            args: vec![r(32), r(33), r(36), r(37)],
        },
        Op::Mov {
            dst: Reg(0),
            src: r(33),
        },
    ];
    let out = emit(&named(48, 0..0, ops), "f.s", &PLAIN)
        .replace("r[", "s")
        .replace("]", "");
    let has = |text: &str| out.contains(&text.replace('\n', "\n\t\t"));
    assert!(
        has("local fb = buffer.create(8)\n\
             local function f64(lo: number, hi: number): number\n\
             \tbuffer.writeu32(fb, 0, lo)\n\
             \tbuffer.writeu32(fb, 4, hi)\n\
             \treturn buffer.readf64(fb, 0)\n\
             end\n\
             local function words(x: number): (number, number)\n\
             \tbuffer.writef64(fb, 0, x)\n\
             \treturn buffer.readu32(fb, 0), buffer.readu32(fb, 4)\n\
             end\n"),
        "{out}"
    );
    assert!(out.contains("local d32 = f64(s32, s33)"), "{out}");
    assert!(out.contains("s32, s33 = words(d32)"), "{out}");
    assert_eq!(out.matches("buffer.readf64").count(), 1, "{out}");
}

#[test]
fn widening_and_narrowing_run_on_doubles() {
    let r = |n| Value::Reg(Reg(n));
    let program = named(
        48,
        0..0,
        vec![
            Op::Float {
                op: FloatOp::Widen,
                bits: 32,
                dst: vec![Reg(32), Reg(33)],
                args: vec![r(36)],
            },
            Op::Float {
                op: FloatOp::Narrow,
                bits: 64,
                dst: vec![Reg(40)],
                args: vec![r(32), r(33)],
            },
        ],
    );
    let out = emit(&program, "f.s", &PLAIN)
        .replace("r[", "s")
        .replace("]", "");
    let has = |text: &str| out.contains(&text.replace('\n', "\n\t\t\t\t"));
    assert!(
        has(
            "buffer.writeu32(fb, 0, s36)\nlocal d36 = buffer.readf32(fb, 0)\nlocal fx = d36\nif fx ~= fx then"
        ),
        "{out}"
    );
    assert!(
        has("local d32 = fx\nfx = d32\nif not (fx * fx > 1.4e-76) and fx ~= 0 then"),
        "{out}"
    );
    assert!(
        has("else\n\tbuffer.writef32(fb, 0, fx)\n\ts40 = buffer.readu32(fb, 0)\nend"),
        "{out}"
    );
}

#[test]
fn truncation_runs_on_doubles() {
    let r = |n| Value::Reg(Reg(n));
    let truncate = |intbits, dst: Vec<Reg>| Op::Float {
        op: FloatOp::Truncate,
        bits: 64,
        dst,
        args: vec![r(32), r(33), Value::Imm(intbits)],
    };
    let program = named(
        48,
        0..0,
        vec![
            truncate(32, vec![Reg(0), Reg(1)]),
            truncate(64, vec![Reg(2), Reg(3)]),
        ],
    );
    let out = emit(&program, "f.s", &PLAIN)
        .replace("r[", "s")
        .replace("]", "");
    let has = |text: &str| out.contains(&text.replace('\n', "\n\t\t\t\t"));
    assert!(!out.contains("fp.truncate"), "{out}");
    assert!(
        has(
            "local fx = -2147483648\nif d32 > -2147483649 and d32 < 2147483648 then\n\tfx = if d32 < 0 then -math.floor(-d32) else math.floor(d32)\nend\ns0 = bit32.bor(fx, 0)\ns1 = 0"
        ),
        "{out}"
    );
    assert!(
        has(
            "fx = -9223372036854775808\nif d32 >= -9223372036854775808 and d32 < 9223372036854775808 then"
        ),
        "{out}"
    );
    assert!(
        has("end\ns2 = bit32.bor(fx, 0)\ns3 = bit32.bor(fx // 4294967296, 0)"),
        "{out}"
    );
}

#[test]
fn truncating_a_constant_gives_its_words() {
    let imm = |x: f64| {
        [
            Value::Imm(x.to_bits() as u32),
            Value::Imm((x.to_bits() >> 32) as u32),
        ]
    };
    let truncate = |x: f64, intbits, dst: Vec<Reg>| Op::Float {
        op: FloatOp::Truncate,
        bits: 64,
        dst,
        args: [imm(x).to_vec(), vec![Value::Imm(intbits)]].concat(),
    };
    let program = named(
        8,
        0..0,
        vec![
            truncate(-2.7, 32, vec![Reg(0), Reg(1)]),
            truncate(2147483648.0, 32, vec![Reg(2), Reg(3)]),
            truncate(-3e9, 64, vec![Reg(4), Reg(5)]),
            truncate(9223372036854775808.0, 64, vec![Reg(6), Reg(7)]),
        ],
    );
    let out = emit(&program, "f.s", &PLAIN)
        .replace("r[", "s")
        .replace("]", "");
    for want in [
        "s0 = 4294967294\n",
        "s1 = 0\n",
        "s2 = 2147483648\n",
        "s3 = 0\n",
        "s4 = 1294967296\n",
        "s5 = 4294967295\n",
        "s6 = 0\n",
        "s7 = 2147483648\n",
    ] {
        assert!(out.contains(want), "{want}{out}");
    }
    assert!(!out.contains("math.floor"), "{out}");
}

#[test]
fn default_mode_floats_run_inline_and_report_inexact() {
    let r = |n| Value::Reg(Reg(n));
    let float = |op, raised, args: Vec<Value>| Op::Float {
        op,
        bits: 64,
        dst: vec![Reg(32), Reg(33), Reg(raised)],
        args,
    };
    let or = |raised| Op::Bin {
        op: BinOp::Or,
        dst: Reg(41),
        a: r(41),
        b: r(raised),
    };
    let ops = vec![
        float(FloatOp::Mul, 48, vec![r(32), r(33), r(36), r(37), r(40)]),
        or(48),
        float(FloatOp::Add, 49, vec![r(32), r(33), r(36), r(37), r(40)]),
        or(49),
        float(
            FloatOp::FromInt,
            50,
            vec![r(34), r(35), Value::Imm(32), r(40)],
        ),
        or(50),
        Op::Mov {
            dst: Reg(40),
            src: Value::Imm(0),
        },
        float(FloatOp::Div, 51, vec![r(32), r(33), r(36), r(37), r(40)]),
        or(51),
    ];
    let out = emit(&named(48, 48..52, ops), "f.s", &PLAIN)
        .replace("r[", "s")
        .replace("]", "");
    let has = |text: &str| out.contains(&text.replace('\n', "\n\t\t\t\t"));
    assert!(
        has(
            "local fx = d32 * d36\nlocal mode = bit32.band(s40, 0xFFF3) == 0\nlocal ok = mode\n\
             ok = ok and math.abs(d32) >= 1e-250 and math.abs(d32) <= 1e299\n\
             ok = ok and math.abs(d36) >= 1e-250 and math.abs(d36) <= 1e299\n\
             ok = ok and math.abs(fx) >= 1e-250 and math.abs(fx) <= 1e299\n\
             local t48: number\nif ok then\n\tlocal c = 134217729 * d32"
        ),
        "{out}"
    );
    assert!(
        has(
            "\tlocal err = ah * bh - fx + ah * bl + al * bh + al * bl\n\tt48 = if err == 0 then 0 else 32\nelse"
        ),
        "{out}"
    );
    assert!(
        has("\tlocal e = fx - d32\n\tt49 = if d32 - (fx - e) + (d36 - e) == 0 then 0 else 32"),
        "{out}"
    );
    assert!(has("local t50 = 0"), "{out}");
    assert!(has("fx = d32 + d36\nok = mode\n"), "{out}");
    assert!(has("s40 = 0\n"), "{out}");
    assert!(
        has("fx = d32 / d36\nmode = bit32.band(s40, 0xFFF3) == 0\nok = mode\n"),
        "{out}"
    );
    assert_eq!(out.matches("bit32.band(s40").count(), 2, "{out}");
    assert!(!out.contains("fp.fromInt"), "{out}");
    assert!(
        out.contains("fp.mul64(") && out.contains("fp.add64("),
        "{out}"
    );
}

#[test]
fn floats_with_a_control_word_still_call_the_runtime() {
    let r = |n| Value::Reg(Reg(n));
    let ops = vec![Op::Float {
        op: FloatOp::Add,
        bits: 64,
        dst: vec![Reg(32), Reg(33)],
        args: vec![r(32), r(33), r(36), r(37), r(40)],
    }];
    let out = emit(&named(48, 0..0, ops), "f.s", &PLAIN);
    assert!(out.contains("fp.add64("), "{out}");
    assert!(!out.contains("fx ="), "{out}");
}

#[test]
fn fma_without_a_control_word_runs_inline() {
    let r = |n| Value::Reg(Reg(n));
    for (bits, dst, args, test) in [
        (
            64,
            vec![Reg(0), Reg(1)],
            vec![r(2), r(3), r(4), r(5), r(6), r(7), Value::Imm(1)],
            "if not ok or fx ~= fx then",
        ),
        (
            32,
            vec![Reg(0)],
            vec![r(2), r(3), r(4), Value::Imm(2)],
            "if not ok or not (fx * fx > 1.4e-76) and fx ~= 0 then",
        ),
    ] {
        let op = Op::Float {
            op: FloatOp::Fma,
            bits,
            dst,
            args,
        };
        let out = emit(&named(8, 8..8, vec![op]), "t.s", &PLAIN);
        assert!(out.contains("local s = fx "), "{out}");
        assert!(out.contains(test), "{out}");
        assert!(out.contains(&format!("fp.fma{bits}(")), "{out}");
    }
}

#[test]
fn fma_checks_a_repeated_operand_once() {
    let r = |n| Value::Reg(Reg(n));
    let op = Op::Float {
        op: FloatOp::Fma,
        bits: 64,
        dst: vec![Reg(0), Reg(1)],
        args: vec![r(2), r(3), r(2), r(3), r(4), r(5), Value::Imm(0)],
    };
    let out = emit(&named(8, 8..8, vec![op]), "t.s", &PLAIN);
    assert_eq!(out.matches("<= 1e40").count(), 1, "{out}");
}

#[test]
fn adding_a_negative_constant_compares_without_its_sign() {
    let r = |n| Value::Reg(Reg(n));
    let op = Op::Float {
        op: FloatOp::Add,
        bits: 64,
        dst: vec![Reg(0), Reg(1)],
        args: vec![r(2), r(3), Value::Imm(0), Value::Imm(0xBFF0_0000)],
    };
    let out = emit(&named(8, 8..8, vec![op]), "t.s", &PLAIN);
    assert!(out.contains("+ -1.0"), "{out}");
    assert!(out.contains("~= 1.0 or fx ~= fx then"), "{out}");
}

#[test]
fn only_operands_that_may_be_zero_are_tested() {
    let r = |n| Value::Reg(Reg(n));
    let half = [Value::Imm(0), Value::Imm(0x3FE0_0000)];
    let zero = [Value::Imm(0), Value::Imm(0)];
    let own = [r(2), r(3)];
    for (op, a, b, test) in [
        (
            FloatOp::Mul,
            own,
            half,
            "if fx == 0 and d2 ~= 0 or fx ~= fx then",
        ),
        (
            FloatOp::Mul,
            own,
            own,
            "if fx == 0 and d2 ~= 0 or fx ~= fx then",
        ),
        (FloatOp::Mul, own, zero, "if fx ~= fx then"),
        (FloatOp::Div, half, own, "if fx == 0 or fx ~= fx then"),
    ] {
        let op = Op::Float {
            op,
            bits: 64,
            dst: vec![Reg(0), Reg(1)],
            args: [a, b].concat(),
        };
        let out = emit(&named(8, 8..8, vec![op]), "t.s", &PLAIN)
            .replace("r[", "s")
            .replace("]", "");
        assert!(out.contains(test), "{test}: {out}");
    }
}

#[test]
fn from_int_of_a_constant_folds() {
    let op = Op::Float {
        op: FloatOp::FromInt,
        bits: 64,
        dst: vec![Reg(0), Reg(1)],
        args: vec![Value::Imm(0xFFFF_FFF9), Value::Imm(0), Value::Imm(32)],
    };
    let out = emit(&named(8, 8..8, vec![op]), "t.s", &PLAIN);
    assert!(out.contains("fx = -7.0"), "{out}");
    assert!(!out.contains(">= 0x80000000"), "{out}");
}

#[test]
fn flushed_floats_run_inline_and_send_tiny_ones_to_the_runtime() {
    let r = |n| Value::Reg(Reg(n));
    let flush = Value::Imm(0x400C);
    for (op, args, guard) in [
        (FloatOp::Add, vec![r(2), r(3), flush], "math.abs(fx) >= 7.8"),
        (FloatOp::Mul, vec![r(2), r(3), flush], "math.abs(d2) >= 1.1"),
        (
            FloatOp::Fma,
            vec![r(2), r(3), r(4), Value::Imm(0), flush],
            "math.abs(d4) >= 1.1",
        ),
    ] {
        let op = Op::Float {
            op,
            bits: 32,
            dst: vec![Reg(0)],
            args,
        };
        let out = emit(&named(8, 8..8, vec![op]), "t.s", &PLAIN);
        assert!(out.contains(guard), "{out}");
        assert!(out.contains("16396) :: number"), "{out}");
    }
}
