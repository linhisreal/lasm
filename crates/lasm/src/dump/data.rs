use std::fmt::Write;

use lasm_ir::{Addr, Arch, DATA_BASE, Program, TEXT_BASE};

use super::Dump;

const ROWS: usize = 32;
const MEMORY: Addr = 1 << 20;
const TLS: Addr = 64;

fn size(n: Addr) -> String {
    if n < 1024 || !n.is_multiple_of(1024) {
        format!("{n} B")
    } else if n.is_multiple_of(1 << 20) {
        format!("{} MiB", n >> 20)
    } else {
        format!("{} KiB", n / 1024)
    }
}

/// Each part of the address space: name, start, end (exclusive) and a note.
pub(crate) fn sections(program: &Program) -> Vec<(&'static str, Addr, Addr, &'static str)> {
    let image = DATA_BASE + program.data.len() as Addr;
    let ro = &program.rodata;
    let native = program.text().start < TEXT_BASE;
    // RISC-V's shadow stack, which only its own instructions write, comes after the bss.
    let shadow = !native && ro.start >= image && !ro.is_empty();
    let (data_end, ro_range) = if ro.is_empty() || native || shadow {
        (image, None)
    } else {
        (ro.start, Some(ro.clone()))
    };
    let tls = if program.arch == Arch::X86_64 {
        TLS.min(program.bss_size)
    } else {
        0
    };
    let bss_end = if shadow {
        ro.start
    } else {
        image + program.bss_size - tls
    };
    let text = program.text();
    let mut out = Vec::new();
    if native {
        out.push(("data", DATA_BASE, text.start, ""));
        out.push((
            "text",
            text.start,
            text.end,
            "code and its literals; read-only",
        ));
    } else {
        out.push(("text", text.start, text.end, "code; not in memory"));
        out.push(("data", DATA_BASE, data_end, ""));
    }
    if let Some(r) = ro_range {
        out.push(("rodata", r.start, r.end, "read-only"));
    }
    out.push(("bss", image, bss_end, "zero when the program starts"));
    if shadow {
        out.push(("shadow", ro.start, ro.end, "return addresses, for `sspush`"));
    }
    if tls > 0 {
        out.push(("tls", bss_end, bss_end + tls, "what %fs:N reads"));
    }
    out
}

fn section_of(sections: &[(&'static str, Addr, Addr, &'static str)], at: Addr) -> &'static str {
    (sections.iter())
        .find(|(_, start, end, _)| (*start..*end).contains(&at))
        .map_or("?", |(name, ..)| name)
}

fn hexdump(d: &Dump, out: &mut String, start: Addr, bytes: &[u8]) {
    let labels = &d.program.data_labels;
    let rows = bytes.len().div_ceil(16);
    for row in 0..rows.min(ROWS) {
        let at = start + 16 * row as Addr;
        let chunk = &bytes[16 * row..(16 * row + 16).min(bytes.len())];
        let hex: Vec<String> = chunk.iter().map(|b| format!("{b:02x}")).collect();
        let text: String = (chunk.iter())
            .map(|&b| {
                if (0x20..0x7f).contains(&b) {
                    b as char
                } else {
                    '.'
                }
            })
            .collect();
        let at_text = d.paint(super::CYAN, &format!("0x{at:08x}"));
        let _ = writeln!(out, "  {at_text}  {:47}  {text}", hex.join(" "));
        let mut marks = String::new();
        for (label_at, name) in labels
            .iter()
            .filter(|(l, _)| (at..at + 16).contains(l) && *l < start + bytes.len() as Addr)
        {
            let col = 14 + 3 * (label_at - at) as usize;
            let pad = if marks.chars().count() < col {
                " ".repeat(col - marks.chars().count())
            } else if marks.is_empty() {
                String::new()
            } else {
                " ".to_string()
            };
            marks.push_str(&pad);
            marks.push_str(&format!("^ {name}"));
        }
        if !marks.is_empty() {
            let _ = writeln!(out, "{}", d.paint(super::DIM, &marks));
        }
    }
    if rows > ROWS {
        let _ = writeln!(out, "  … {} more bytes", bytes.len() - 16 * ROWS);
    }
}

/// Each data label: address, section, name and bytes up to the next label or the section's end.
fn symbols(program: &Program) -> Vec<(Addr, &'static str, &str, Addr)> {
    let sections = sections(program);
    let labels = &program.data_labels;
    (labels.iter().enumerate())
        .map(|(k, (at, name))| {
            let section = section_of(&sections, *at);
            let end = (sections.iter())
                .find(|(n, ..)| *n == section)
                .map_or(*at, |(_, _, end, _)| *end);
            let next = (labels[k + 1..].iter())
                .map(|(a, _)| *a)
                .find(|a| a > at && *a < end)
                .unwrap_or(end);
            (*at, section, name.as_str(), next - at)
        })
        .collect()
}

fn uses(program: &Program, name: &str) -> Vec<u32> {
    let word = |c: char| c.is_alphanumeric() || "_.$".contains(c);
    let mut lines: Vec<u32> = (program.sources.iter())
        .filter(|s| s.line > 0 && s.text.split(|c| !word(c)).any(|w| w == name))
        .map(|s| s.line)
        .collect();
    lines.dedup();
    lines
}

/// The memory map and symbols as a JSON object.
pub(crate) fn json(d: &Dump) -> String {
    use crate::json::quote;
    let memory: Vec<String> = (sections(d.program).iter())
        .map(|(name, start, end, note)| {
            format!(
                "{{\"name\":\"{name}\",\"start\":\"0x{start:08x}\",\"bytes\":{},\"note\":{}}}",
                end - start,
                quote(note)
            )
        })
        .collect();
    let symbols: Vec<String> = (symbols(d.program).iter())
        .map(|(at, section, name, bytes)| {
            format!(
                "{{\"addr\":\"0x{at:08x}\",\"section\":\"{section}\",\"name\":{},\"bytes\":{bytes},\"lines\":[{}]}}",
                quote(name),
                (uses(d.program, name).iter())
                    .map(u32::to_string)
                    .collect::<Vec<_>>()
                    .join(",")
            )
        })
        .collect();
    format!(
        "{{\"memory\":[{}],\"symbols\":[{}]}}",
        memory.join(","),
        symbols.join(",")
    )
}

/// The memory map, a hexdump of each part of the data image with its labels, and the data symbols.
pub(crate) fn data(d: &Dump) -> String {
    let program = d.program;
    let sections = sections(program);
    let mut out = format!("{}\n", d.paint(super::BOLD, "Memory"));
    let width = sections
        .iter()
        .map(|(_, s, e, _)| size(e - s).len())
        .max()
        .unwrap_or(0);
    for (name, start, end, note) in &sections {
        let span = if end > start {
            format!("0x{start:08x}–0x{:08x}", end - 1)
        } else {
            format!("0x{start:08x}{}", " ".repeat(11))
        };
        let span = d.paint(super::CYAN, &span);
        let row = format!("  {name:6}  {span}  {:>width$}  {note}", size(end - start));
        let _ = writeln!(out, "{}", row.trim_end());
    }
    let note = format!(
        "the stack pointer starts here, at the end of memory ({} by default)",
        size(MEMORY)
    );
    let _ = writeln!(
        out,
        "  {:6}  {}{}  {:>width$}  {note}",
        "stack",
        d.paint(super::CYAN, &format!("0x{MEMORY:08x}")),
        " ".repeat(11),
        ""
    );
    for (name, start, end, _) in &sections {
        if !matches!(*name, "data" | "rodata") || end == start {
            continue;
        }
        let bytes = &program.data[(start - DATA_BASE) as usize..(end - DATA_BASE) as usize];
        let _ = writeln!(
            out,
            "\n{}",
            d.paint(super::BOLD, &format!("{name}  {}", size(end - start)))
        );
        hexdump(d, &mut out, *start, bytes);
    }
    let symbols = symbols(program);
    if !symbols.is_empty() {
        out.push_str(&format!("\n{}\n", d.paint(super::BOLD, "Symbols")));
        let width = symbols
            .iter()
            .map(|(_, _, n, _)| n.chars().count())
            .max()
            .unwrap_or(0);
        for (at, section, name, bytes) in symbols {
            let lines: Vec<String> = (uses(d.program, name).iter()).map(u32::to_string).collect();
            let used = match lines.len() {
                0 => String::new(),
                1 => format!("used on line {}", lines[0]),
                n if n > 8 => format!("used on lines {}, …", lines[..8].join(", ")),
                _ => format!("used on lines {}", lines.join(", ")),
            };
            let row = format!(
                "  {}  {section:6}  {}  {:6}  {used}",
                d.paint(super::CYAN, &format!("0x{at:08x}")),
                d.paint(super::GREEN, &format!("{name:width$}")),
                size(bytes)
            );
            let _ = writeln!(out, "{}", row.trim_end());
        }
    }
    out
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::dump::listing::tests::dump;

    const DATA: &str = ".data\nmsg: .ascii \"hello, world\\n\"\ncount: .long 3\n.section .rodata\ntable: .quad 1, 2\n.bss\nbuf: .zero 32\n.text\nmain:\n    leaq msg(%rip), %rsi\n    ret\n";

    #[test]
    fn hexdump_marks_only_labels_in_its_bytes() {
        let program =
            lasm_riscv::compile(".data\nx: .word 7\n.bss\ny: .space 4\n.text\nmain:\n    ret\n")
                .unwrap();
        let mut out = String::new();
        hexdump(
            &crate::dump::listing::tests::dump(&program),
            &mut out,
            0x1000,
            &[7, 0, 0, 0],
        );
        assert!(!out.contains("^ y"), "{out}");
    }

    #[test]
    fn a_shadow_stack_comes_after_the_bss() {
        let program = lasm_riscv::compile(
            ".data\nx: .word 7\n.bss\ny: .space 4\n.text\nmain:\n li a7, 167\n ecall\n ret\n",
        )
        .unwrap();
        let out = data(&dump(&program));
        assert!(out.contains("shadow"), "{out}");
        assert!(out.contains("0x00001010"), "{out}");
    }

    #[test]
    fn native_text_is_shown_inside_the_data_image() {
        let program = lasm_arm::a32::compile(
            ".thumb\nmain:\n ldr r0, [pc, #0]\n bx lr\n .word 7\n.data\nx: .word 1\n",
        )
        .unwrap();
        let out = data(&dump(&program));
        assert!(
            out.contains("text    0x00001004\u{2013}0x0000100b"),
            "{out}"
        );
    }

    #[test]
    fn symbols_say_where_they_are_used() {
        let program = lasm_x86::compile(DATA).unwrap();
        let out = data(&dump(&program));
        let msg = out.lines().find(|l| l.contains("data    msg")).unwrap();
        assert!(msg.ends_with("used on line 10"), "{msg}");
        let count = out.lines().find(|l| l.contains("data    count")).unwrap();
        assert!(!count.contains("used"), "{count}");
        assert!(json(&dump(&program)).contains("\"name\":\"msg\",\"bytes\":13,\"lines\":[10]"));
    }

    #[test]
    fn data_view() {
        let program = lasm_x86::compile(DATA).unwrap();
        insta::assert_snapshot!(data(&dump(&program)));
    }
}
