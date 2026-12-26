use std::collections::BTreeMap;

use lasm_ir::Program;

use crate::Arch;

const NAMES: &[u8] = b"\0.text\0.symtab\0.strtab\0";
const FUNCTION: u8 = 0x12;

struct Writer {
    out: Vec<u8>,
    wide: bool,
}

impl Writer {
    fn put(&mut self, size: usize, value: u64) {
        self.out.extend_from_slice(&value.to_le_bytes()[..size]);
    }

    fn word(&mut self, value: u64) {
        self.put(if self.wide { 8 } else { 4 }, value);
    }

    fn section(&mut self, head: [u32; 2], fields: [u64; 4], links: [u32; 2], rest: [u64; 2]) {
        self.put(4, head[0].into());
        self.put(4, head[1].into());
        fields.iter().for_each(|&f| self.word(f));
        links.iter().for_each(|&l| self.put(4, l.into()));
        rest.iter().for_each(|&f| self.word(f));
    }
}

pub(crate) fn elf(program: &Program, arch: Arch) -> Vec<u8> {
    let (machine, wide) = match arch {
        Arch::Riscv => (243, false),
        Arch::X86_64 => (62, true),
        Arch::Aarch64 => (183, true),
        Arch::Arm => (40, false),
    };
    let mut functions: BTreeMap<u32, &str> = BTreeMap::new();
    for (at, name) in &program.labels {
        let inner = name.starts_with(['.', '$']) || name.starts_with(|c: char| c.is_ascii_digit());
        if !inner {
            functions.entry(*at).or_insert(name);
        }
    }
    let code = program.text();
    let (low, high) = (code.start, code.end);
    let (head, section, symbol) = if wide { (64, 64, 24) } else { (52, 40, 16) };
    let table = symbol * (functions.len() + 1);
    let mut names = NAMES.to_vec();

    let mut w = Writer {
        out: b"\x7FELF".to_vec(),
        wide,
    };
    w.out.extend([if wide { 2 } else { 1 }, 1, 1]);
    w.out.resize(16, 0);
    // An executable, with the sections right after this header.
    w.put(2, 2);
    w.put(2, machine);
    w.put(4, 1);
    w.word(low.into());
    w.word(0);
    w.word(head as u64);
    w.put(4, 0);
    for size in [head, 0, 0, section, 4, 3] {
        w.put(2, size as u64);
    }
    let symbols = (head + 4 * section) as u64;
    let texts = symbols + table as u64;
    let used = names.len() + functions.values().map(|n| n.len() + 1).sum::<usize>();
    let word = if wide { 8 } else { 4 };
    w.section([0, 0], [0; 4], [0; 2], [0; 2]);
    // The code itself is Luau, so the section has only a size.
    let size = (high - low).into();
    w.section([1, 8], [6, low.into(), symbols, size], [0; 2], [16, 0]);
    w.section(
        [7, 2],
        [0, 0, symbols, table as u64],
        [3, 1],
        [word, symbol as u64],
    );
    w.section([15, 3], [0, 0, texts, used as u64], [0; 2], [1, 0]);
    w.out.resize(w.out.len() + symbol, 0);
    let mut ends = functions.keys().skip(1).copied().chain([high]);
    for (&at, name) in &functions {
        let size = u64::from(ends.next().unwrap_or(at).saturating_sub(at));
        w.put(4, names.len() as u64);
        if wide {
            w.put(1, FUNCTION.into());
            w.put(1, 0);
            w.put(2, 1);
            w.word(at.into());
            w.word(size);
        } else {
            w.word(at.into());
            w.word(size);
            w.put(1, FUNCTION.into());
            w.put(1, 0);
            w.put(2, 1);
        }
        names.extend(name.as_bytes());
        names.push(0);
    }
    w.out.extend(names);
    w.out
}
