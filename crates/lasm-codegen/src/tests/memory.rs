use super::*;

#[test]
fn loads_pass_base_and_offset_to_at() {
    let src = "main:\n    lw a0, 8(sp)\n    lw a1, -4(sp)\n    lw a2, 0(sp)\n    add a0, a0, a1\n    add a0, a0, a2\n    ret\n";
    let out = emit(&lasm_riscv::compile(src).unwrap(), "x.s", &PLAIN);
    for want in ["at(r[2], 8, 4)", "at(r[2], -4, 4)", "at(r[2], 0, 4)"] {
        assert!(out.contains(want), "{want}\n{out}");
    }
}

#[test]
fn accesses_off_one_base_share_a_span_check() {
    let src = "main:\n    sb a0, 28(sp)\n    sb a0, 27(sp)\n    sb a0, 22(sp)\n    lw a1, 24(sp)\n    addi sp, sp, 4\n    sw a1, 0(sp)\n    ret\n";
    let out = emit(&lasm_riscv::compile(src).unwrap(), "x.s", &PLAIN);
    let guard = "if not span(sp, 4, 25) then\n\t\t\t\t\tat(sp, 28, 1)\n\t\t\t\t\tat(sp, 27, 1)\n\t\t\t\t\tat(sp, 22, 1)\n\t\t\t\t\tat(sp, 24, 4)\n\t\t\t\t\tat(sp, 4, 4)\n\t\t\t\tend";
    assert!(out.contains(guard), "{out}");
    assert!(out.contains("local span = rt.span"), "{out}");
    assert!(
        out.contains("buffer.writeu8(m, bit32.bor(sp + 28, 0), r[10])"),
        "{out}"
    );
    assert!(
        out.contains("buffer.readu32(m, bit32.bor(sp + 24, 0))"),
        "{out}"
    );
    assert!(out.contains("buffer.writeu32(m, sp, a1)"), "{out}");
    assert_eq!(out.matches("span(").count(), 1, "{out}");
}

#[test]
fn a_span_follows_its_base_through_a_constant_step() {
    let src = "main:\n    sw a0, 0(sp)\n    addi sp, sp, -4\n    sw a1, 0(sp)\n    ret\n";
    let out = emit(&lasm_riscv::compile(src).unwrap(), "x.s", &PLAIN);
    let guard =
        "if not span(sp, -4, 8) then\n\t\t\t\t\tat(sp, 0, 4)\n\t\t\t\t\tat(sp, -4, 4)\n\t\t\t\tend";
    assert!(out.contains(guard), "{out}");
    assert!(out.contains("buffer.writeu32(m, sp, r[11])"), "{out}");
    assert_eq!(out.matches("at(").count(), 2, "{out}");
}

#[test]
fn narrow_stores_skip_the_mask() {
    let src = "main:\n    sb a0, 0(sp)\n    sh a1, 2(sp)\n    ret\n";
    let out = emit(&lasm_riscv::compile(src).unwrap(), "x.s", &PLAIN);
    assert!(out.contains("buffer.writeu8(m, r[2], r[10])"), "{out}");
    assert!(
        out.contains("buffer.writeu16(m, bit32.bor(r[2] + 2, 0), r[11])"),
        "{out}"
    );
    assert!(
        !out.contains(", 255)") && !out.contains(", 65535)"),
        "{out}"
    );
}

#[test]
fn stores_check_rodata_and_a_load_check_proves_no_store() {
    let store = |offset| Op::Store {
        src: Value::Reg(Reg(1)),
        base: Reg(2),
        offset,
        size: 4,
    };
    let mut program = named(
        4,
        0..0,
        vec![word(1, 2, 0, 1), store(0), store(0), word(3, 2, 0, 4)],
    );
    program.rodata = 0x1010..0x1018;
    let out = emit(&program, "c.s", &PLAIN)
        .replace("r[", "s")
        .replace("]", "");
    assert!(
        out.contains("\trodata = { base = 0x00001010, size = 8 },"),
        "{out}"
    );
    assert!(out.contains("local atStore = rt.atStore"), "{out}");
    assert_eq!(
        out.matches("buffer.writeu32(m, atStore(s2, 0, 4), s1)")
            .count(),
        1,
        "{out}"
    );
    assert!(out.contains("buffer.writeu32(m, s2, s1)"), "{out}");
    assert!(out.contains("s1 = buffer.readu8(m, at(s2, 0, 1))"), "{out}");
    assert!(out.contains("s3 = buffer.readu32(m, s2)"), "{out}");
}

#[test]
fn constants_give_stores_a_higher_lowest_address() {
    let store = |offset| Op::Store {
        src: Value::Reg(Reg(1)),
        base: Reg(2),
        offset,
        size: 4,
    };
    let mut program = named(4, 0..0, vec![store(0), store(4), word(3, 2, 4, 4)]);
    program.constants = 0x1010;
    let out = emit(&program, "c.s", &PLAIN);
    assert!(out.contains("\tconstants = 0x00001010,"), "{out}");
    assert!(out.contains("local stores = rt.stores"), "{out}");
    assert_eq!(out.matches("if not stores(r[2], 0, 8) then").count(), 1);
    assert!(out.contains("atStore(r[2], 4, 4)"), "{out}");
}

#[test]
fn a_load_before_its_store_takes_the_store_check() {
    let store = Op::Store {
        src: Value::Reg(Reg(1)),
        base: Reg(2),
        offset: 0,
        size: 4,
    };
    let mut program = named(4, 0..0, vec![word(1, 2, 0, 4), store.clone()]);
    program.rodata = 0x1010..0x1018;
    let out = emit(&program, "c.s", &PLAIN)
        .replace("r[", "s")
        .replace("]", "");
    assert!(
        out.contains("s1 = buffer.readu32(m, atStore(s2, 0, 4))"),
        "{out}"
    );
    assert!(out.contains("buffer.writeu32(m, s2, s1)"), "{out}");
    let sys = Op::Syscall {
        reads: Vec::new(),
        writes: Vec::new(),
    };
    program.blocks[0].ops = vec![word(1, 2, 0, 4), sys, store];
    let out = emit(&program, "c.s", &PLAIN)
        .replace("r[", "s")
        .replace("]", "");
    assert!(
        out.contains("s1 = buffer.readu32(m, at(s2, 0, 4))"),
        "{out}"
    );
}

#[test]
fn without_rodata_stores_use_at() {
    let store = Op::Store {
        src: Value::Reg(Reg(1)),
        base: Reg(2),
        offset: 0,
        size: 4,
    };
    let out = emit(&named(4, 0..0, vec![store]), "c.s", &PLAIN);
    assert!(
        !out.contains("atStore") && !out.contains("rodata ="),
        "{out}"
    );
}

#[test]
fn an_address_read_once_goes_straight_into_at() {
    let r = |n| Value::Reg(Reg(n));
    let sum = |op, dst| Op::Bin {
        op,
        dst: Reg(dst),
        a: r(2),
        b: r(3),
    };
    let store = Op::Store {
        src: r(1),
        base: Reg(17),
        offset: 0,
        size: 4,
    };
    let program = named(
        16,
        16..18,
        vec![
            sum(BinOp::Add, 16),
            word(1, 16, 4, 4),
            sum(BinOp::Sub, 17),
            store,
            sum(BinOp::Add, 16),
            word(4, 16, 0, 4),
            word(5, 16, 4, 4),
        ],
    );
    let out = emit(&program, "f.s", &PLAIN)
        .replace("r[", "s")
        .replace("]", "");
    assert!(
        out.contains("s1 = buffer.readu32(m, at(s2 + s3, 4, 4))"),
        "{out}"
    );
    assert!(
        out.contains("buffer.writeu32(m, at(s2 - s3, 0, 4), s1)"),
        "{out}"
    );
    assert!(
        out.contains("local t16 = bit32.bor(s2 + s3, 0) :: number\n"),
        "{out}"
    );
    assert!(out.contains("at(t16, 4, 4)"), "{out}");
}

#[test]
fn a_load_nothing_reads_only_checks_its_address() {
    let load = |dst, offset| Op::Load {
        dst: Reg(dst),
        base: Reg(8),
        offset,
        size: 4,
        signed: false,
    };
    let program = named(16, 16..18, vec![load(0, 0), load(16, 4), load(17, 0)]);
    let out = emit(&program, "f.s", &PLAIN)
        .replace("r[", "s")
        .replace("]", "");
    assert!(out.contains("\t\t\t\tat(s8, 4, 4)\n"), "{out}");
    assert!(!out.contains("local _"), "{out}");
    assert_eq!(out.matches("buffer.readu32").count(), 1, "{out}");
}

#[test]
fn rewrite_of_a_checked_address_skips_at() {
    let store = |offset, size| Op::Store {
        src: Value::Reg(Reg(1)),
        base: Reg(2),
        offset,
        size,
    };
    let ops = vec![
        word(1, 2, 4, 4),
        store(4, 4),
        store(6, 2),
        store(0, 1),
        word(3, 2, 8, 4),
    ];
    let out = emit(&named(4, 0..0, ops), "c.s", &PLAIN)
        .replace("r[", "s")
        .replace("]", "");
    assert!(
        out.contains("s1 = buffer.readu32(m, bit32.bor(s2 + 4, 0))"),
        "{out}"
    );
    assert!(
        out.contains("buffer.writeu32(m, bit32.bor(s2 + 4, 0), s1)"),
        "{out}"
    );
    assert!(
        out.contains("buffer.writeu16(m, bit32.bor(s2 + 6, 0), s1)"),
        "{out}"
    );
    assert!(out.contains("buffer.writeu8(m, s2, s1)"), "{out}");
    assert!(
        out.contains("s3 = buffer.readu32(m, bit32.bor(s2 + 8, 0))"),
        "{out}"
    );
}

#[test]
fn write_to_base_forgets_the_check() {
    let ops = vec![
        word(1, 2, 0, 4),
        word(2, 2, 0, 4),
        word(3, 2, 0, 4),
        word(1, 3, 0, 4),
    ];
    let out = emit(&named(4, 0..0, ops), "c.s", &PLAIN)
        .replace("r[", "s")
        .replace("]", "");
    assert!(out.contains("s2 = buffer.readu32(m, s2)"), "{out}");
    assert!(
        out.contains("s3 = buffer.readu32(m, at(s2, 0, 4))"),
        "{out}"
    );
    assert!(
        out.contains("s1 = buffer.readu32(m, at(s3, 0, 4))"),
        "{out}"
    );
}

#[test]
fn a_checked_base_at_offset_zero_is_used_as_is() {
    let ops = vec![word(1, 2, 0, 4), word(3, 2, 0, 1)];
    let out = emit(&named(4, 0..0, ops), "c.s", &PLAIN)
        .replace("r[", "s")
        .replace("]", "");
    assert!(out.contains("s3 = buffer.readu8(m, s2)"), "{out}");
}

#[test]
fn conditional_accesses_check_their_address_only_when_they_happen() {
    let r = |n| Value::Reg(Reg(n));
    let mut program = lasm_riscv::compile("main:\n    ret\n").unwrap();
    program.blocks[0].ops = vec![
        Op::LoadIf {
            when: r(10),
            dst: Reg(11),
            base: Reg(12),
            offset: 8,
            size: 2,
            signed: true,
        },
        Op::StoreIf {
            when: r(10),
            src: r(11),
            base: Reg(12),
            offset: 8,
            size: 2,
        },
        Op::Load {
            dst: Reg(13),
            base: Reg(12),
            offset: 8,
            size: 2,
            signed: false,
        },
        Op::Probe {
            dst: Reg(14),
            base: Reg(12),
            offset: 4,
            size: 4,
        },
    ];
    let out = emit(&program, "x.s", &PLAIN);
    assert_eq!(out.matches("at(r[12], 8, 2)").count(), 3, "{out}");
    for want in [
        "if r[10] ~= 0 then bit32.bor(buffer.readi16(m, at(r[12], 8, 2)), 0) else 0",
        "if r[10] ~= 0 then\n\t\t\t\t\tbuffer.writeu16(m, at(r[12], 8, 2), a1)\n\t\t\t\tend",
        "r[14] = if span(r[12], 4, 4) then 1 else 0",
    ] {
        assert!(out.contains(want), "{want}\n{out}");
    }
}
