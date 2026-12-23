use lasm_ir::{Op, Value};

use super::error;
use crate::compile;

fn calls(src: &str) -> Vec<String> {
    let program = compile(&format!("main:\n{src}\nret\n")).unwrap_or_else(|e| panic!("{src}: {e}"));
    (program.blocks.iter().flat_map(|b| &b.ops))
        .filter_map(|op| match op {
            Op::Extended { name, args, .. } => {
                let args = args.iter().map(|a| match a {
                    Value::Imm(n) => format!(" {n}"),
                    Value::Reg(_) => " r".to_string(),
                });
                Some(format!("{name}{}", args.collect::<String>()))
            }
            _ => None,
        })
        .collect()
}

#[test]
fn att_and_intel_mean_the_same() {
    for (att, intel, want) in [
        ("fsubp", "fsubrp st(1), st", "arith 2 1 0 1"),
        ("fsubrp %st, %st(2)", "fsubp st(2), st", "arith 2 2 2 0"),
        ("fdiv %st, %st(3)", "fdivr st(3), st", "arith 3 3 0 3"),
        ("fdiv %st(3), %st", "fdiv st, st(3)", "arith 3 0 0 3"),
        ("fsub %st(3)", "fsub st(3)", "arith 2 0 0 3"),
        ("fimull (%rdi)", "fimul DWORD PTR [rdi]", "arithint 1 0 r r"),
        ("filds (%rdi)", "fild WORD PTR [rdi]", "ldint r r"),
        ("fldt (%rdi)", "fld TBYTE PTR [rdi]", "ld80 r r r"),
        ("fxch", "fxch st(1)", "exchange 1"),
        ("fcom %st(2)", "fcom st(2)", "compare 0 2"),
    ] {
        assert_eq!(calls(att)[0], want, "{att}");
        let intel = format!(".intel_syntax noprefix\n{intel}");
        assert_eq!(calls(&intel)[0], want, "{intel}");
    }
    assert_eq!(calls("faddp"), ["arith 0 1 1 0", "pop"]);
}

#[test]
fn wrong_operands_are_errors() {
    for (src, want) in [
        ("fadd %st(1), %st(2)", "needs st(0) as an operand"),
        ("fld %st(8)", "st(0) to st(7)"),
        ("fstps %st(1), %st", "expected 1 operands"),
        ("fistl %eax", "needs a memory operand"),
        ("addsd %st(1), %xmm0", "can't use an x87 register"),
        ("pmulld %mm1, %mm0", "can't use an MMX register"),
        ("movaps %mm1, %xmm0", "can't use an MMX register"),
        ("addl %mm1, %eax", "can't use an MMX register"),
    ] {
        let message = error(&format!("main:\n{src}\nret"));
        assert!(message.contains(want), "{src}: {message}");
    }
}
