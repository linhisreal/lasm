use std::fmt::Write;

use lasm_ir::{Diagnostic, MAX_PROBLEMS};

use crate::include::Source;
use crate::json::quote;

const RED: &str = "\x1b[31m";
const BOLD_RED: &str = "\x1b[1;31m";
const YELLOW: &str = "\x1b[33m";
const DIM: &str = "\x1b[2m";
const RESET: &str = "\x1b[0m";
const WIDTH: usize = 80;

pub(crate) fn problems(
    file: &str,
    arch: &str,
    source: &Source,
    problems: &[Diagnostic],
    ignored: usize,
    color: bool,
) -> String {
    let paint = |code: &str, text: &str| {
        if color {
            format!("{code}{text}{RESET}")
        } else {
            text.to_string()
        }
    };
    let lines: Vec<&str> = source.text().lines().collect();
    let n = problems.len();
    let mut out = format!(
        "{} {}\n",
        paint(BOLD_RED, &format!("✕ {file} didn't build")),
        paint(
            DIM,
            &format!(" {arch} · {n} problem{}", if n == 1 { "" } else { "s" })
        ),
    );
    for d in problems {
        let _ = writeln!(out, "\n{} {}", paint(BOLD_RED, "error:"), d.message);
        if d.line == 0 || d.line as usize > lines.len() {
            let _ = writeln!(out, "  {} built-in prelude", paint(DIM, "-->"));
        } else {
            let (included, line) = source.place(d.line);
            let within = included.map_or(String::new(), |file| format!("{} ", file.display()));
            let _ = writeln!(out, "  {} {within}line {line}", paint(DIM, "-->"));
            let at = d.line as usize;
            let shown = at.saturating_sub(1).max(1)..=(at + 1).min(lines.len());
            let shown: Vec<usize> = shown
                .filter(|&n| source.place(n as u32).0 == included)
                .collect();
            let place = |n: usize| source.place(n as u32).1;
            let width = shown.last().map_or(0, |&n| place(n).to_string().len());
            for number in shown {
                let (text, token) = display(lines[number - 1], (number == at).then_some(d.col));
                let text = match token {
                    Some((start, end)) if color => {
                        let chars: Vec<char> = text.chars().collect();
                        let part = |r: std::ops::Range<usize>| chars[r].iter().collect::<String>();
                        format!(
                            "{}{}{}",
                            part(0..start),
                            paint(RED, &part(start..end)),
                            part(end..chars.len())
                        )
                    }
                    _ => text,
                };
                let mark = if number == at {
                    paint(RED, "▶")
                } else {
                    " ".into()
                };
                let _ = writeln!(out, "  {mark} {:>width$} │ {text}", place(number));
            }
        }
        if let Some(help) = &d.help {
            let _ = writeln!(out, "  {} {help}", paint(YELLOW, "hint:"));
        }
    }
    if n >= MAX_PROBLEMS {
        let _ = writeln!(
            out,
            "\n{}",
            paint(DIM, &format!("stopped after {MAX_PROBLEMS} problems"))
        );
    }
    if ignored > 0 {
        let s = if ignored == 1 { "" } else { "s" };
        let line = format!("ignored {ignored} no-op directive{s}");
        let _ = writeln!(out, "\n{}", paint(DIM, &line));
    }
    out
}

fn title(d: &Diagnostic, line: u32) -> String {
    let kind = if d.message.starts_with("undefined symbol") {
        "Unknown label"
    } else if d.message.starts_with("unknown instruction") {
        "Unsupported instruction"
    } else if d.message.starts_with("expected") && d.message.contains("operand") {
        "Wrong operands"
    } else {
        "Problem"
    };
    if d.line == 0 {
        kind.to_string()
    } else {
        format!("{kind} on line {line}")
    }
}

fn display(line: &str, col: Option<u32>) -> (String, Option<(usize, usize)>) {
    let chars: Vec<char> = line
        .trim_end()
        .chars()
        .map(|c| if c == '\t' { ' ' } else { c })
        .collect();
    let indent = chars.iter().take_while(|c| **c == ' ').count();
    let mut text: Vec<char> = chars[indent..].to_vec();
    let mut token = col.and_then(|col| {
        let start = (col as usize).checked_sub(1)?.checked_sub(indent)?;
        (start < text.len()).then(|| {
            let len = text[start..]
                .iter()
                .take_while(|c| !c.is_whitespace() && **c != ',')
                .count()
                .max(1);
            (start, start + len)
        })
    });
    if text.len() > WIDTH {
        text.truncate(WIDTH - 1);
        text.push('…');
        token = token
            .filter(|&(start, _)| start < WIDTH - 1)
            .map(|(start, end)| (start, end.min(WIDTH - 1)));
    }
    (text.into_iter().collect(), token)
}

pub(crate) fn problems_json(
    file: &str,
    arch: &str,
    source: &Source,
    problems: &[Diagnostic],
) -> String {
    let items: Vec<String> = problems
        .iter()
        .map(|d| {
            let help = d.help.as_deref().map_or("null".to_string(), quote);
            let (included, line) = source.place(d.line);
            let included = included.map_or(String::new(), |file| {
                format!("\"file\":{},", quote(&file.display().to_string()))
            });
            format!(
                "{{{included}\"line\":{line},\"col\":{},\"title\":{},\"message\":{},\"help\":{help}}}",
                d.col,
                quote(&title(d, line)),
                quote(&d.message)
            )
        })
        .collect();
    format!(
        "{{\"file\":{},\"arch\":{},\"problems\":[{}]}}\n",
        quote(file),
        quote(arch),
        items.join(",")
    )
}

#[cfg(test)]
mod tests {
    use lasm_ir::Diagnostic;

    use super::*;

    const FIB: &str = "main:\n    movq $10, %rdi\n    call prnt\n    movq %rax, %rdi\n    ret\n\
                       add128:\n    addq %rdx, %rax\n    stc\n    adcq $0, %rbx\n";

    fn two() -> Vec<Diagnostic> {
        vec![
            Diagnostic::new(
                3,
                10,
                "undefined symbol `prnt` (not in lasm's C library either)",
            )
            .with_help("did you mean `print` (line 30)?"),
            Diagnostic::new(8, 5, "unknown instruction `stc`")
                .with_help("set the carry flag with an add that overflows"),
        ]
    }

    #[test]
    fn two_problems() {
        insta::assert_snapshot!(problems(
            "fib.s",
            "x86-64",
            &FIB.to_string().into(),
            &two(),
            0,
            false
        ));
    }

    #[test]
    fn two_problems_in_color() {
        insta::assert_snapshot!(problems(
            "fib.s",
            "x86-64",
            &FIB.to_string().into(),
            &two(),
            0,
            true
        ));
    }

    #[test]
    fn first_line_problem() {
        let one = [Diagnostic::new(1, 1, "expected an instruction")];
        insta::assert_snapshot!(problems(
            "a.s",
            "riscv32",
            &"frob a0\nret\n".to_string().into(),
            &one,
            0,
            false
        ));
    }

    #[test]
    fn prelude_problem() {
        let one = [Diagnostic::new(0, 0, "undefined symbol `x`")];
        insta::assert_snapshot!(problems(
            "a.s",
            "riscv32",
            &"ret\n".to_string().into(),
            &one,
            0,
            false
        ));
    }

    #[test]
    fn ignored_directives_footer() {
        let one = [Diagnostic::new(1, 1, "expected an instruction")];
        let out = problems(
            "a.s",
            "riscv32",
            &"frob a0\nret\n".to_string().into(),
            &one,
            3,
            false,
        );
        assert!(out.ends_with("\nignored 3 no-op directives\n"), "{out}");
        let out = problems(
            "a.s",
            "riscv32",
            &"frob a0\nret\n".to_string().into(),
            &one,
            0,
            false,
        );
        assert!(!out.contains("ignored"), "{out}");
    }

    #[test]
    fn json_escapes() {
        let one = [Diagnostic::new(2, 3, "bad \"x\"\tthere").with_help("try y")];
        insta::assert_snapshot!(problems_json(
            "a.s",
            "x86-64",
            &"ret\n".to_string().into(),
            &one
        ));
    }
}
