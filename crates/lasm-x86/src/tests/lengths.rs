use lasm_asm::ItemKind;
use lasm_ir::TEXT_BASE;

use crate::lower::label_addresses;
use crate::lower::length::Lengths;
use crate::parser::parse;

#[test]
fn instructions_are_as_long_as_the_assembler_makes_them() {
    let lengths = Lengths::new();
    let mut syntax = "";
    let mut wrong = Vec::new();
    for line in include_str!("../../tests/encodings/lengths.txt").lines() {
        // Each line is the bytes GNU `as` 2.42 makes, then the instruction.
        let Some((bytes, text)) = line.split_once('\t') else {
            syntax = line;
            continue;
        };
        let items = parse(&format!("{syntax}\n{text}\n")).expect(text);
        let found: u32 = (items.iter())
            .filter_map(|item| match &item.kind {
                ItemKind::Instr(i) => Some(lengths.of(i)),
                _ => None,
            })
            .sum();
        if found.to_string() != bytes {
            wrong.push(format!("{found} instead of {line}"));
        }
    }
    assert!(wrong.is_empty(), "{}", wrong.join("\n"));
}

fn end(src: &str) -> u32 {
    label_addresses(parse(src).unwrap()).unwrap()["end"] - TEXT_BASE
}

#[test]
fn jumps_are_short_when_they_reach() {
    let ahead = |jump: &str, n: usize| end(&format!("{jump} end\n{}end:\n", "nop\n".repeat(n)));
    assert_eq!(ahead("jmp", 127), 2 + 127);
    assert_eq!(ahead("jmp", 128), 5 + 128);
    assert_eq!(ahead("jne", 128), 6 + 128);
    let back = |n: usize| end(&format!("a:\n{}jmp a\nend:\n", "nop\n".repeat(n)));
    assert_eq!(back(126), 126 + 2);
    assert_eq!(back(127), 127 + 5);
    assert_eq!(end("jmp printf\nend:\n"), 5);
}

#[test]
fn alignment_in_code_takes_room() {
    assert_eq!(end("ret\n.p2align 4\nend:\n"), 16);
    assert_eq!(end("ret\n.p2align 4,,10\nend:\n"), 1);
    assert_eq!(end("ret\n.p2align 4,,10\n.p2align 3\nend:\n"), 8);
}

#[test]
fn a_function_section_starts_as_aligned_as_its_widest_part() {
    let section = |name| format!(".section .text.{name},\"ax\",@progbits\n");
    let src = format!(
        "ret\n{}ret\n{}nop\n.p2align 4\nend:\n",
        section("one"),
        section("two")
    );
    assert_eq!(end(&src), 32);
}

#[test]
fn a_pause_may_be_written_as_rep_nop() {
    assert_eq!(end("rep nop\nrep; nop\nend:\n"), 4);
}

#[test]
fn reads_of_the_address_table_keep_their_length() {
    for (text, bytes) in [
        ("call *f@GOTPCREL(%rip)", 6),
        ("jmp *f@GOTPCREL(%rip)", 6),
        ("pushq f@GOTPCREL(%rip)", 6),
        ("movq f@GOTPCREL(%rip), %rax", 7),
        ("cmpq f@GOTPCREL(%rip), %rax", 7),
        ("cmpq f@GOTPCREL(%rip), %rcx", 7),
    ] {
        assert_eq!(end(&format!("{text}\nend: ret\nf: ret\n")), bytes, "{text}");
    }
}

#[test]
fn code_runs_through_the_padding_of_an_alignment() {
    let m = super::ok(
        "xorl %ebx, %ebx\njmp 1f\n1:\n.p2align 5\n2:\nincl %ebx\ncmpl $3, %ebx\njne 2b\n.p2align 4\ncall 3f\n\
         .p2align 6\nleaq 4f(%rip), %rax\njmp *%rax\n3: ret\n4:\n.p2align 4\naddl $10, %ebx",
    );
    assert_eq!(m.reg64(6), 13);
}
