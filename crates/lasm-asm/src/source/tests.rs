use std::collections::HashMap;

use super::{Dialect, expand};

const PLAIN: Dialect = Dialect {
    comments: &["//"],
    marks: "",
    dollar_names: true,
    percent_registers: false,
    operand_chars: "",
    word: 4,
    folds: false,
    is_register: |name| name.starts_with('r'),
    labels: places,
};

const FOLDS: Dialect = Dialect {
    folds: true,
    ..PLAIN
};

fn places(text: &str) -> Option<HashMap<String, u32>> {
    let mut at = 0;
    let mut found = HashMap::new();
    for line in text.lines().map(str::trim) {
        if let Some(name) = line.strip_suffix(':') {
            found.insert(name.to_string(), at);
        } else if let Some(size) = line.strip_prefix(".space ") {
            let size = size.split(',').next()?;
            at += size.trim().parse::<u32>().ok()?;
        } else if !line.is_empty() && !matches!(line.get(..4), Some(".set" | ".dat" | ".sec")) {
            at += 4;
        }
    }
    Some(found)
}

fn lines(src: &str, dialect: &Dialect) -> Vec<(u32, String)> {
    let source = expand(src, dialect).unwrap();
    let text = source.text.lines().map(str::trim);
    (text.enumerate())
        .filter(|(_, text)| !text.is_empty())
        .map(|(at, text)| (source.line(at as u32 + 1), text.to_string()))
        .collect()
}

fn text(src: &str, dialect: &Dialect) -> String {
    let lines: Vec<String> = (lines(src, dialect).into_iter()).map(|(_, t)| t).collect();
    lines.join("; ")
}

fn problem(src: &str) -> (u32, String) {
    let problem = expand(src, &PLAIN).err().expect("this is refused");
    (problem.line, problem.message)
}

#[test]
fn a_program_with_nothing_to_expand_stays_as_it_is() {
    let src = "f: add r1, r2 // one\n .word f - 4, a - b\n .set g, f";
    let source = expand(src, &FOLDS).unwrap();
    assert_eq!(source.text, src);
    assert_eq!(source.line(3), 3);
}

#[test]
fn a_macro_puts_in_its_arguments_and_keeps_its_own_lines() {
    let src = ".macro m a, b=7\n use \\a, \\b\n.endm\nx: m 1\n m b=2, a=3\n last";
    assert_eq!(
        lines(src, &PLAIN),
        [
            (4, "x:".to_string()),
            (2, "use 1, 7".to_string()),
            (2, "use 3, 2".to_string()),
            (6, "last".to_string()),
        ]
    );
}

#[test]
fn macro_arguments() {
    let m = |params: &str, call: &str| {
        text(
            &format!(".macro m {params}\n [\\a|\\b]\n.endm\n m {call}"),
            &PLAIN,
        )
    };
    assert_eq!(m("a, b", "1 + 2, x"), "[1+2|x]");
    assert_eq!(m("a b", "1 2"), "[1|2]");
    assert_eq!(m("a, b", "(1 2), \"x, y\""), "[(1 2)|x, y]");
    assert_eq!(m("a, b", ", 5"), "[|5]");
    assert_eq!(m("a, b:vararg", "1, 2, 3"), "[1|2,3]");
    assert_eq!(m("a=(1 + 2), b=x", ""), "[(1 + 2)|x]");
    assert_eq!(m("a, b", "'a', b"), "[97|b]");
}

#[test]
fn a_macro_can_define_macros_and_name_labels() {
    let src = ".macro outer n\n.macro m\\n x\n l\\n\\()_\\x: use \\n, \\x\n.endm\n.endm\n outer 1\n m1 5\n m1 6";
    assert_eq!(text(src, &PLAIN), "l1_5: use 1, 5; l1_6: use 1, 6");
}

#[test]
fn repeated_text() {
    let src = ".set i, 0\n.rept 3\n use i\n .set i, i + 1\n.endr";
    assert_eq!(text(src, &FOLDS), "use 0; use 1; use 2; .set i, 3");
    assert_eq!(
        text(".irp x, 1, r2\n use \\x\n.endr", &PLAIN),
        "use 1; use r2"
    );
    assert_eq!(text(".irpc x, ab\n use \\x\n.endr", &PLAIN), "use a; use b");
}

#[test]
fn exitm_ends_the_macro_and_its_conditions() {
    let src = ".macro m a\n.if \\a\n one\n.exitm\n.endif\n two\n.endm\n m 1\n m 0";
    assert_eq!(text(src, &PLAIN), "one; two");
}

#[test]
fn conditions() {
    let src = ".set a, 2\n.if a == 1\n one\n.elseif a == 2\n two\n.elseif a == 2\n no\n.else\n other\n.endif";
    assert_eq!(text(src, &PLAIN), ".set a, 2; two");
    let src = ".if 0\n.if 1\n no\n.else\n no\n.endif\n.else\n yes\n.endif";
    assert_eq!(text(src, &PLAIN), "yes");
    let src = ".ifdef f\n no\n.endif\nf:\n.ifdef f\n yes\n.endif\n.ifndef g\n yes\n.endif";
    assert_eq!(text(src, &PLAIN), "f:; yes; yes");
}

#[test]
fn a_condition_on_how_far_labels_are() {
    let src = "f:\n one\n two\n.if . - f == 8\n yes\n.endif";
    assert_eq!(text(src, &FOLDS), "f:; one; two; yes");
}

#[test]
fn arithmetic_binds_as_gnu_as_does() {
    let word = |e: &str| text(&format!(" .word {e}"), &FOLDS);
    assert_eq!(word("1 + 2 * 3"), ".word 7");
    assert_eq!(word("1 | 2 + 4"), ".word 7");
    assert_eq!(word("3 == 1 + 2"), ".word -1");
    assert_eq!(word("1 << 2 + 1, ~1, !5, -7 / 2"), ".word 5, -2, 0, -3");
    assert_eq!(word("f + 4 * 2 - 3"), ".word f+5");
    assert_eq!(word("1 / 0"), ".word 1 / 0");
}

#[test]
fn registers_and_addresses_stay() {
    let src = " .set four, 4\n use (r1), four*2(r1), four(r2)";
    assert_eq!(text(src, &FOLDS), ".set four, 4; use (r1), 8(r1), 4(r2)");
}

#[test]
fn a_name_used_before_its_line_gets_its_first_value() {
    let src = " .word a\n a = 1\n .word a\n a = 2\n .word a";
    assert_eq!(text(src, &FOLDS), ".word 1; .word 1; .set a, 2; .word 2");
}

#[test]
fn distances_become_numbers_where_an_instruction_or_a_size_needs_one() {
    let src = "f:\n one\n two\ng:\n use g - f\n .space 32 - (. - f)\n .word (g - f) * 2, g - f";
    assert_eq!(
        text(src, &FOLDS),
        "f:; one; two; g:; use 8; .space 20; .word 16, g - f"
    );
}

#[test]
fn a_distance_added_to_a_relocation_stays_a_sum() {
    let src = "f:\n one\n two\ng:\n .word x(GOT_PREL)-((f+8)-g)";
    assert_eq!(
        text(src, &FOLDS),
        "f:; one; two; g:; .word x(GOT_PREL)+g-f-8"
    );
}

#[test]
fn a_dollar_can_be_inside_a_name() {
    let src = ".macro m a\n use \\a\n.endm\n m _ZN3$_0clEv\n m f$1";
    assert_eq!(text(src, &PLAIN), "use _ZN3$_0clEv; use f$1");
}

#[test]
fn numeric_labels_in_distances() {
    let src = "1:\n one\n1:\n .space (1f - 1b) * 2\n two\n1:";
    // `.space` is part of what it measures, so no size fits.
    assert!(text(src, &FOLDS).contains(".space (1f - 1b) * 2;"));
    let src = "1:\n one\n two\n1:\n use 1b - 2f, (1f - 1b) * 2\n2:\n1:";
    assert_eq!(text(src, &FOLDS), "1:; one; two; 1:; use -4, 8; 2:; 1:");
}

#[test]
fn register_names() {
    let src = "n .req r3\n use n, [n]\n .unreq n\n use n\nv .dn d1.i32[1]\n add v, v\n add.i8 v";
    assert_eq!(
        text(src, &PLAIN),
        "use r3, [r3]; use n; add.i32 d1[1], d1[1]; add.i8 d1[1]"
    );
}

#[test]
fn altmacro() {
    let src =
        ".altmacro\n.macro m a, b\n LOCAL l\nl: use a\n .ascii \"&b\"\n.endm\n m %1+2, <x, y>";
    assert_eq!(text(src, &PLAIN), ".LL0000: use 3; .ascii \"x,y\"");
}

#[test]
fn problems_are_at_their_lines() {
    assert_eq!(
        problem(".macro m a:req\n use \\a\n.endm\n\n m"),
        (5, "macro `m` needs its argument `a`".into())
    );
    assert_eq!(
        problem(".macro m\n m\n.endm\n m"),
        (2, "macros call each other too deeply".into())
    );
    assert_eq!(problem("\n.if 1"), (2, "no `.endif` for this".into()));
    assert_eq!(
        problem("\n.rept 2"),
        (2, "no `.endr` for this `.rept`".into())
    );
    assert_eq!(problem(".endif"), (1, "`.endif` without an `.if`".into()));
    assert_eq!(problem(".error \"too big\""), (1, "too big".into()));
    assert_eq!(
        problem(".if x > 1\n.endif"),
        (1, "`x` has no value before this line".into())
    );
    assert_eq!(
        problem("a\n.exitm"),
        (2, "`.exitm` is only for macros".into())
    );
}

#[test]
fn comments_may_span_lines() {
    assert_eq!(text("one /* a\n b */ two // c", &PLAIN), "one; two");
}
#[test]
fn directives_other_ones_stand_in_for() {
    let one = |line: &str| text(line, &PLAIN);
    assert_eq!(one(".octa 0x10000000000000002, -1"), ".quad 2, 1, -1, -1");
    assert_eq!(
        one(".double 0x1.8p1, 2.5"),
        ".quad 4613937818241073152, 4612811918334230528"
    );
    assert_eq!(
        one(".float inf, -inf, nan"),
        ".long 2139095040, 4286578688, 2147483647"
    );
    assert_eq!(one(".float 0r1.5"), ".long 1069547520");
    assert_eq!(one(".float 1.5, -2"), ".float 1.5, -2");
    assert_eq!(one(".dc.b 1, 2"), ".byte 1, 2");
    assert_eq!(one(".dcb.w 3, 7"), ".fill 3, 2, 7");
    assert_eq!(one(".ds.l 2 + 1"), ".space (2 + 1) * 4");
    assert_eq!(one(".ascii \"a\" \"b\", \"c\""), ".ascii \"ab\", \"c\"");
    assert_eq!(one("a\n.title \"x\"\n.eqv n, 4\n.end\nb"), "a; .equ n, 4");
}

#[test]
fn org_goes_to_an_offset_in_its_section() {
    let src = ".data\n one\n .org 8, 5\nm:\n two\n .org m + 12\n . = . + 4\n three";
    assert_eq!(
        text(src, &FOLDS),
        ".data; .data; one; .space 4, 5; m:; two; .space 8, 0; .space 4, 0; three"
    );
}

#[test]
fn struct_names_offsets() {
    let src = " .struct 4\na: .space 8\nb: .long 0, 0\nc:\n .text\n use a, b, c";
    assert_eq!(
        text(src, &FOLDS),
        ".set a, 4; .set b, 12; .set c, 20; .text; use 4, 12, 20"
    );
    let far = " .struct 9223372036854775807\n .long 0\nd:";
    assert_eq!(text(far, &FOLDS), ".set d, -9223372036854775805");
}

#[test]
fn subsections_follow_what_comes_before_them() {
    let src = ".data\n one\n.subsection 2\n four\n.data 1\n three\n.previous\n five\n.data\n two\n.text\n six";
    assert_eq!(
        text(src, &PLAIN),
        ".text; .text; six; .data; .data; one; .data; two; .data; .data; three; .data; .data; four; .data; five"
    );
}

#[test]
fn org_counts_from_the_section_and_not_the_subsection() {
    let src = ".data 1\n one\n .org 12\n two\n .data\n three";
    assert_eq!(
        text(src, &FOLDS),
        ".data; .data; three; .data; .data; one; .space 4, 0; two"
    );
}

#[test]
fn subsections_of_named_sections() {
    let src = ".data\n one\n.pushsection .data, 1\n three\n.popsection\n two";
    assert_eq!(
        text(src, &PLAIN),
        ".data; .data; one; .data; two; .data; .data; three"
    );
}

#[test]
fn names_in_quotes() {
    let src = "\"a b\": call \"f\"\n .long \"a b\" - \"a$b\", 1\n .ascii \"a b\"\n \"r1\" = 3\n use \"r1\", r1";
    assert_eq!(
        text(src, &PLAIN),
        "_a_b.0: call f; .long _a_b.0 - a$b, 1; .ascii \"a b\"; _r1.1 = 3; use _r1.1, r1"
    );
    let src = ".macro say text\n .ascii \"\\text\"\n.endm\n say \"a b\"";
    assert_eq!(text(src, &PLAIN), ".ascii \"a b\"");
}

#[test]
fn floats_of_other_sizes() {
    let one = |line: &str| text(line, &PLAIN);
    assert_eq!(
        one(".tfloat -1.5"),
        ".byte 0, 0, 0, 0, 0, 0, 0, 192, 255, 191"
    );
    assert_eq!(
        one(".bfloat16 1.5, -inf, 0.1"),
        ".short 16320, 65408, 15821"
    );
    assert_eq!(one(".hfloat 1.5"), ".float16 1.5");
}

#[test]
fn a_quote_that_never_closes_is_left_for_the_parser() {
    assert_eq!(text(" \"\n", &PLAIN), "\"");
    assert_eq!(text(" call \"abc\n", &PLAIN), "call \"abc");
}

#[test]
fn a_section_name_may_hold_any_mark() {
    let name = " .section .note.GNU-split-stack,\"\",@progbits";
    assert_eq!(
        text(name, &PLAIN),
        ".section \".note.GNU-split-stack\",\"\",@progbits"
    );
    assert_eq!(
        text(" .section .text.a_1,\"ax\"", &PLAIN),
        ".section .text.a_1,\"ax\""
    );
}
