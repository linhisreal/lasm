use super::*;

fn operands(src: &str) -> Vec<Operand> {
    let items = parse(src).unwrap();
    match &items.last().unwrap().kind {
        ItemKind::Instr(Instruction { operands, .. }) => operands.clone(),
        other => panic!("expected an instruction, got {other:?}"),
    }
}

const X1: Gpr = Gpr { n: 1, wide: true };

#[test]
fn registers() {
    assert_eq!(
        operands("add x0, w1, sp")[..],
        [
            Operand::Reg(Gpr { n: 0, wide: true }),
            Operand::Reg(Gpr { n: 1, wide: false }),
            Operand::Reg(Gpr { n: SP, wide: true }),
        ]
    );
    assert_eq!(
        operands("mov xzr, lr")[..],
        [
            Operand::Reg(Gpr { n: ZR, wide: true }),
            Operand::Reg(Gpr { n: 30, wide: true }),
        ]
    );
    assert!(
        parse("add x0, x31, x1")
            .unwrap_err()
            .message
            .contains("x31")
    );
    assert_eq!(
        operands("mov v0.d[1], x8")[0],
        Operand::Vector(Vreg {
            n: 0,
            form: Form::Element(8, 1)
        })
    );
    assert_eq!(
        operands("ldp q0, q31, [x8]")[1],
        Operand::Vector(Vreg {
            n: 31,
            form: Form::Scalar(16)
        })
    );
    assert_eq!(
        operands("movi v2.4s, #1")[0],
        Operand::Vector(Vreg {
            n: 2,
            form: Form::Lanes(4, 4)
        })
    );
}

#[test]
fn immediates_and_shifts() {
    assert_eq!(
        operands("add x0, x1, #16, lsl #12")[2..],
        [
            Operand::Imm(16),
            Operand::Modifier(Modifier::Shift(Shift::Lsl, 12))
        ]
    );
    assert_eq!(operands("mov w0, #-1")[1], Operand::Imm(-1));
    assert_eq!(operands("mov w0, 0x10")[1], Operand::Imm(16));
    assert_eq!(operands("mov w0, #(2*3)+1")[1], Operand::Imm(7));
    assert_eq!(
        operands("add x0, x1, w2, sxtw")[3],
        Operand::Modifier(Modifier::Extend(Extend::Sxtw, 0))
    );
}

#[test]
fn memory_forms() {
    assert_eq!(
        operands("ldr x0, [x1]")[1],
        Operand::Mem {
            base: X1,
            offset: Offset::Imm(0),
            pre: false
        }
    );
    assert_eq!(
        operands("stp x29, x30, [sp, -16]!")[2],
        Operand::Mem {
            base: Gpr { n: SP, wide: true },
            offset: Offset::Imm(-16),
            pre: true
        }
    );
    assert_eq!(
        operands("ldr x0, [x1], #8")[1..],
        [
            Operand::Mem {
                base: X1,
                offset: Offset::Imm(0),
                pre: false
            },
            Operand::Imm(8)
        ]
    );
    assert_eq!(
        operands("ldr w0, [x1, w2, sxtw #2]")[1],
        Operand::Mem {
            base: X1,
            offset: Offset::Reg(
                Gpr { n: 2, wide: false },
                Some(Modifier::Extend(Extend::Sxtw, 2))
            ),
            pre: false
        }
    );
    assert_eq!(
        operands("ldr x0, [x0, #:got_lo12:counter]")[1],
        Operand::Mem {
            base: Gpr { n: 0, wide: true },
            offset: Offset::Reloc(Reloc::GotLo12, "counter".into(), 0),
            pre: false
        }
    );
}

#[test]
fn symbols_relocations_and_literals() {
    assert_eq!(
        operands("add x0, x0, :lo12:.LC0+4")[2],
        Operand::Reloc(Reloc::Lo12, ".LC0".into(), 4)
    );
    assert_eq!(operands("adrp x0, msg")[1], Operand::Sym("msg".into(), 0));
    assert_eq!(
        operands("ldr x0, =0x123456789")[1],
        Operand::Literal(Box::new(Operand::Imm(0x1_2345_6789)))
    );
    assert_eq!(operands("b.ne 1b")[0], Operand::Sym("1b".into(), 0));
    assert_eq!(
        operands("csel x0, x1, x2, eq")[3],
        Operand::Sym("eq".into(), 0)
    );
}

#[test]
fn comments_and_directives() {
    let items = parse("# a line comment\n\t.section .rodata,\"a\",%progbits // tail\n/* a\nblock */ .xword .L2 - .L1 + 4").unwrap();
    assert_eq!(items.len(), 2);
    let ItemKind::Directive { name, args } = &items[1].kind else {
        panic!()
    };
    assert_eq!(name, ".xword");
    assert_eq!(
        args[..],
        [Arg::Expr(Expr {
            sym: Some(".L2".into()),
            minus: Some(".L1".into()),
            offset: 4,
            ..Expr::default()
        })]
    );
}

#[test]
fn register_lists() {
    let v = |n, form| Vreg { n, form };
    assert_eq!(
        operands("ld2 { v0.4s, v1.4s }, [x13], #32")[0],
        Operand::List(vec![v(0, Form::Lanes(4, 4)), v(1, Form::Lanes(4, 4))])
    );
    assert_eq!(
        operands("st1 {v30.16b - v1.16b}, [x0]")[0],
        Operand::List(vec![
            v(30, Form::Lanes(16, 1)),
            v(31, Form::Lanes(16, 1)),
            v(0, Form::Lanes(16, 1)),
            v(1, Form::Lanes(16, 1))
        ])
    );
    assert_eq!(
        operands("movi v0.4s, #0x12, msl #8")[2],
        Operand::Modifier(Modifier::Msl(8))
    );
    assert_eq!(
        operands("ld1 { v2.s }[3], [x1]")[0],
        Operand::List(vec![v(2, Form::Element(4, 3))])
    );
}

#[test]
fn one_scalable_register_needs_no_braces() {
    assert_eq!(
        operands("ld1d z3.d, p0/z, [x1]"),
        operands("ld1d { z3.d }, p0/z, [x1]")
    );
    assert_eq!(
        operands("stnt1w z3.s, p0, [x1]"),
        operands("stnt1w { z3.s }, p0, [x1]")
    );
}

#[test]
fn a32_forms() {
    let ops = |src: &str| match &parse_as(src, Isa::A32).unwrap().last().unwrap().kind {
        ItemKind::Instr(Instruction { operands, .. }) => operands.clone(),
        other => panic!("{other:?}"),
    };
    let r = |n| Gpr { n, wide: false };
    assert_eq!(
        ops("push {r7, r4-r6, lr} @ save"),
        vec![Operand::Regs(vec![r(4), r(5), r(6), r(7), r(14)])]
    );
    assert_eq!(
        ops("ldmia r0!, {r1, pc}"),
        vec![Operand::Writeback(r(0)), Operand::Regs(vec![r(1), r(PC)])]
    );
    assert_eq!(
        ops("add r0, r1, r2, lsl r3"),
        vec![
            Operand::Reg(r(0)),
            Operand::Reg(r(1)),
            Operand::Reg(r(2)),
            Operand::Modifier(Modifier::ShiftReg(Shift::Lsl, r(3))),
        ]
    );
    assert_eq!(
        ops("mov r0, r1, rrx"),
        vec![
            Operand::Reg(r(0)),
            Operand::Reg(r(1)),
            Operand::Modifier(Modifier::Rrx)
        ]
    );
    assert_eq!(
        ops("ldr r0, [r13, -r1, asr #2]"),
        vec![
            Operand::Reg(r(0)),
            Operand::Mem {
                base: r(SP),
                offset: Offset::Sub(r(1), Some(Modifier::Shift(Shift::Asr, 2))),
                pre: false
            }
        ]
    );
    assert_eq!(
        ops("ldr r0, [r1], -r2"),
        vec![
            Operand::Reg(r(0)),
            Operand::Mem {
                base: r(1),
                offset: Offset::Imm(0),
                pre: false
            },
            Operand::Neg(r(2))
        ]
    );
    assert_eq!(
        ops("movw r0, #:lower16:msg"),
        vec![
            Operand::Reg(r(0)),
            Operand::Reloc(Reloc::Lower16, "msg".into(), 0)
        ]
    );
    assert!(parse_as("mov r16, r0", Isa::A32).is_err());
}

#[test]
fn a_jump_table_entry_shifts_a_label_difference() {
    let items = parse(".byte (.LBB1_13-.LBB1_2)>>2\n.hword (8 >> 1)").unwrap();
    let ItemKind::Directive { args, .. } = &items[0].kind else {
        panic!()
    };
    assert_eq!(
        args[..],
        [Arg::Expr(Expr {
            sym: Some(".LBB1_13".into()),
            minus: Some(".LBB1_2".into()),
            offset: 0,
            shift: 2,
        })]
    );
    let ItemKind::Directive { args, .. } = &items[1].kind else {
        panic!()
    };
    assert_eq!(
        args[..],
        [Arg::Expr(Expr {
            offset: 4,
            ..Expr::default()
        })]
    );
}

#[test]
fn a_symbol_may_be_named_like_a_register() {
    let last = |src: &str| match &parse(src).unwrap()[0].kind {
        ItemKind::Instr(i) => i.operands.last().unwrap().clone(),
        other => panic!("{other:?}"),
    };
    for (src, name, offset) in [
        ("adrp x13, q1+4", "q1", 4),
        ("adrp x8, d0", "d0", 0),
        ("adr x8, sp", "sp", 0),
        ("bl x1", "x1", 0),
        ("b.eq s0", "s0", 0),
        ("cbz x0, x1", "x1", 0),
        ("tbz w0, #3, w3", "w3", 0),
    ] {
        assert_eq!(last(src), Operand::Sym(name.into(), offset), "{src}");
    }
    let items = parse(".xword q1+8").unwrap();
    let ItemKind::Directive { args, .. } = &items[0].kind else {
        panic!()
    };
    let to = Expr {
        sym: Some("q1".into()),
        offset: 8,
        ..Expr::default()
    };
    assert_eq!(args[..], [Arg::Expr(to)]);
}
