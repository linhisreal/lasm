use std::fmt::Write;

use lasm_ir::{Diagnostic, MAX_PROBLEMS};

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
    source: &str,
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
    let lines: Vec<&str> = source.lines().collect();
    let n = problems.len();
    let mut out = format!(
        "{} {}\n",
        paint(BOLD_RED, &format!("✕ {file} didn't build")),
        paint(
            DIM,
            &format!(" {arch} · {n} problem{}", if n == 1 { "" } else { "s" })
        ),
    );
    for (k, d) in problems.iter().enumerate() {
        let _ = writeln!(out, "\n{}. {}", k + 1, title(d));
        if d.line == 0 || d.line as usize > lines.len() {
            let _ = writeln!(out, "  in the built-in prelude");
        } else {
            let at = d.line as usize;
            let shown = at.saturating_sub(1).max(1)..=(at + 1).min(lines.len());
            let width = shown.end().to_string().len();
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
                let _ = writeln!(out, "  {mark} {number:>width$} │ {text}");
            }
        }
        let _ = writeln!(out, "  {}", sentence(&d.message));
        if let Some(help) = &d.help {
            let _ = writeln!(out, "  {} {help}", paint(YELLOW, "Instead:"));
        }
    }
    if n >= MAX_PROBLEMS {
        let _ = writeln!(
            out,
            "\n{}",
            paint(DIM, &format!("Stopped after {MAX_PROBLEMS} problems."))
        );
    }
    if ignored > 0 {
        let s = if ignored == 1 { "" } else { "s" };
        let line = format!("Ignored {ignored} directive{s} that don't change the program.");
        let _ = writeln!(out, "\n{}", paint(DIM, &line));
    }
    out
}

fn title(d: &Diagnostic) -> String {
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
        format!("{kind} on line {}", d.line)
    }
}

fn sentence(message: &str) -> String {
    if let Some(name) = message
        .strip_prefix("unknown instruction `")
        .and_then(|rest| rest.strip_suffix('`'))
    {
        return format!("lasm doesn't support `{name}` yet.");
    }
    let mut chars = message.chars();
    let mut out: String = chars
        .next()
        .map(|c| c.to_uppercase().collect())
        .unwrap_or_default();
    out.push_str(chars.as_str());
    if !out.ends_with(['.', '?', '!']) {
        out.push('.');
    }
    out
}

// Tabs become single spaces so a column still points at the same character.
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

pub(crate) fn problems_json(file: &str, arch: &str, problems: &[Diagnostic]) -> String {
    let items: Vec<String> = problems
        .iter()
        .map(|d| {
            let help = d.help.as_deref().map_or("null".to_string(), quote);
            format!(
                "{{\"line\":{},\"col\":{},\"title\":{},\"message\":{},\"help\":{help}}}",
                d.line,
                d.col,
                quote(&title(d)),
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
            Diagnostic::new(3, 10, "undefined symbol `prnt` (lasm links no libc)")
                .with_help("did you mean `print` (line 30)?"),
            Diagnostic::new(8, 5, "unknown instruction `stc`")
                .with_help("set the carry flag with an add that overflows"),
        ]
    }

    #[test]
    fn two_problems() {
        insta::assert_snapshot!(problems("fib.s", "x86-64", FIB, &two(), 0, false));
    }

    #[test]
    fn two_problems_in_color() {
        insta::assert_snapshot!(problems("fib.s", "x86-64", FIB, &two(), 0, true));
    }

    #[test]
    fn first_line_problem() {
        let one = [Diagnostic::new(1, 1, "expected an instruction")];
        insta::assert_snapshot!(problems("a.s", "riscv32", "frob a0\nret\n", &one, 0, false));
    }

    #[test]
    fn prelude_problem() {
        let one = [Diagnostic::new(0, 0, "undefined symbol `x`")];
        insta::assert_snapshot!(problems("a.s", "riscv32", "ret\n", &one, 0, false));
    }

    #[test]
    fn ignored_directives_footer() {
        let one = [Diagnostic::new(1, 1, "expected an instruction")];
        let out = problems("a.s", "riscv32", "frob a0\nret\n", &one, 3, false);
        assert!(
            out.ends_with("\nIgnored 3 directives that don't change the program.\n"),
            "{out}"
        );
        let out = problems("a.s", "riscv32", "frob a0\nret\n", &one, 0, false);
        assert!(!out.contains("Ignored"), "{out}");
    }

    #[test]
    fn json_escapes() {
        let one = [Diagnostic::new(2, 3, "bad \"x\"\tthere").with_help("try y")];
        insta::assert_snapshot!(problems_json("a.s", "x86-64", &one));
    }
}
