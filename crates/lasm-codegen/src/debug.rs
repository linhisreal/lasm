use std::collections::{BTreeMap, HashMap, HashSet};
use std::fmt::Write;

use lasm_ir::{Addr, Op, Program, Reg, SlotKind, Source, Value, WideOp};

use crate::{Options, addr, escape};

// Data only: nothing in the generated code reads it, so it costs no time while running.
pub(crate) fn debug_table(
    program: &Program,
    source_name: &str,
    options: &Options,
    regions: &[Vec<usize>],
) -> String {
    let text = options.comments;
    let mut out = format!(
        "\tdebug = {{\n\t\tfile = \"{}\",\n",
        escape(source_name.as_bytes())
    );
    if options.debug {
        out.push_str("\t\tbuild = \"debug\",\n");
        out.push_str("\t\tsource = {\n");
        for s in &program.sources {
            let _ = writeln!(out, "\t\t\t[{}] = {},", addr(s.addr), s.line);
        }
        out.push_str("\t\t},\n");
        out.push_str("\t\tcalls = {\n");
        for s in program.sources.iter().filter(|s| s.call) {
            let _ = writeln!(out, "\t\t\t[{}] = {},", addr(s.addr), addr(s.end));
        }
        out.push_str("\t\t},\n");
        out.push_str(&debug_names(program));
        out.push_str(&debug_accesses(program));
        out.push_str(&debug_traps(program));
        out.push_str(&debug_views(program));
    }
    let mut shown: Vec<u32> = Vec::new();
    let mut ranges: Vec<(u32, u32)> = Vec::new();
    for b in &program.blocks {
        let lines: Vec<u32> = (b.ops.iter())
            .filter_map(|o| match o {
                Op::Source(i) => program.sources.get(*i as usize).map(|s| s.line),
                _ => None,
            })
            .filter(|&line| line > 0)
            .collect();
        let first = lines.iter().min().copied().unwrap_or(0);
        let last = lines.iter().max().copied().unwrap_or(0);
        shown.extend(lines);
        ranges.push((first, last));
    }
    // A trap in a loop region is reported at the address it was entered by, so each entry covers all members.
    for members in regions {
        let user = || members.iter().map(|&m| ranges[m]).filter(|r| r.0 > 0);
        let first = user().map(|r| r.0).min().unwrap_or(0);
        let last = user().map(|r| r.1).max().unwrap_or(0);
        for &m in members {
            ranges[m] = (first, last);
        }
    }
    out.push_str("\t\tlines = {\n");
    for (b, (first, last)) in program.blocks.iter().zip(&ranges) {
        let _ = writeln!(out, "\t\t\t[{}] = {{ {first}, {last} }},", addr(b.addr));
    }
    out.push_str("\t\t},\n");
    if text {
        shown.sort_unstable();
        shown.dedup();
        let mut texts: HashMap<u32, &Source> = HashMap::new();
        for s in &program.sources {
            texts.entry(s.line).or_insert(s);
        }
        out.push_str("\t\ttext = {\n");
        for line in shown {
            if let Some(source) = texts.get(&line) {
                let _ = writeln!(
                    out,
                    "\t\t\t[{line}] = \"{}\",",
                    escape(source.text.as_bytes())
                );
            }
        }
        out.push_str("\t\t},\n");
    }
    // Where labels share an address, the first is shown, but a compiler's own only if all are.
    let mut labels: BTreeMap<Addr, &str> = BTreeMap::new();
    for (at, name) in &program.labels {
        let shown = labels.entry(*at).or_insert(name);
        if shown.starts_with(".L") && !name.starts_with(".L") {
            *shown = name;
        }
    }
    out.push_str("\t\tlabels = {\n");
    for (at, name) in labels {
        let _ = writeln!(
            out,
            "\t\t\t[{}] = \"{}\",",
            addr(at),
            escape(name.as_bytes())
        );
    }
    out.push_str("\t\t},\n\t},\n");
    out
}

fn debug_names(program: &Program) -> String {
    let mut roles = String::from("\t\troles = {\n");
    let mut names = String::from("\t\tnames = {\n");
    for (n, slot) in program.slots.iter().enumerate() {
        if let Some(role) = slot.role {
            let _ = writeln!(roles, "\t\t\t[{n}] = \"{role}\",");
        }
        // Slots below 96 are registers in every arch, and one with a role is anywhere; a multi-word
        // register is named at its first word.
        if (n >= 96 && slot.role.is_none()) || slot.kind != SlotKind::Register {
            continue;
        }
        let name = match slot.name.rsplit_once('_') {
            Some((base, "lo" | "0")) => base,
            Some(_) => continue,
            None => &slot.name,
        };
        let _ = writeln!(names, "\t\t\t[{n}] = \"{name}\",");
    }
    roles.push_str("\t\t},\n");
    names.push_str("\t\t},\n");
    if let Some((slot, bits)) = program.flags {
        let bits: Vec<String> = bits.iter().map(|b| format!("\"{b}\"")).collect();
        let _ = writeln!(
            names,
            "\t\tflags = {{ {}, {{ {} }} }},",
            slot.0,
            bits.join(", ")
        );
    }
    roles + &names
}

// `set` is the line of the latest earlier instruction in the block that wrote the base.
fn debug_accesses(program: &Program) -> String {
    let mut out = String::from("\t\taccesses = {\n");
    for b in &program.blocks {
        let mut written: HashMap<Reg, u32> = HashMap::new();
        let mut line = 0;
        for o in &b.ops {
            let Op::Source(i) = *o else {
                for &w in o.writes() {
                    written.insert(w, line);
                }
                continue;
            };
            let Some(s) = program.sources.get(i as usize) else {
                continue;
            };
            line = s.line;
            let Some(a) = s.access else {
                continue;
            };
            let mut fields = Vec::new();
            if let Some(base) = a.base {
                fields.push(format!("base = {}", base.0));
            }
            if let Some((index, scale)) = a.index {
                fields.push(format!("index = {}, scale = {scale}", index.0));
            }
            fields.push(format!("offset = {}", a.offset));
            if let Some(&set) = a
                .base
                .and_then(|base| written.get(&base))
                .filter(|&&l| l > 0)
            {
                fields.push(format!("set = {set}"));
            }
            let _ = writeln!(
                out,
                "\t\t\t[{}] = {{ {} }},",
                addr(s.addr),
                fields.join(", ")
            );
        }
    }
    out.push_str("\t\t},\n");
    out
}

// The first slot of the register a word belongs to, as the names table keys it; none for a temp.
fn register(program: &Program, value: &Value) -> Option<u16> {
    let Value::Reg(Reg(slot)) = *value else {
        return None;
    };
    if slot >= 96 {
        return None;
    }
    let base = |n: u16| {
        let name = &program.slots[n as usize].name;
        name.rsplit_once('_')
            .map_or(name.as_str(), |(b, _)| b)
            .to_string()
    };
    let mine = base(slot);
    let mut first = slot;
    while first > 0 && base(first - 1) == mine {
        first -= 1;
    }
    Some(first)
}

fn debug_traps(program: &Program) -> String {
    let mut divides = String::from("\t\tdivides = {\n");
    let mut floats = String::from("\t\tfloats = {\n");
    let mut seen: HashSet<(bool, Addr)> = HashSet::new();
    for b in &program.blocks {
        let mut written: HashMap<Reg, u32> = HashMap::new();
        let (mut line, mut at) = (0, 0);
        for o in &b.ops {
            match o {
                Op::Source(i) => {
                    if let Some(s) = program.sources.get(*i as usize) {
                        (line, at) = (s.line, s.addr);
                    }
                    continue;
                }
                Op::Wide {
                    op: WideOp::DivU | WideOp::DivS,
                    args,
                    ..
                } if seen.insert((true, at)) => {
                    let mut dividend: Vec<u16> = Vec::new();
                    for r in args[..4].iter().rev().filter_map(|v| register(program, v)) {
                        if !dividend.contains(&r) {
                            dividend.push(r);
                        }
                    }
                    let list: Vec<String> = dividend.iter().map(u16::to_string).collect();
                    let mut fields = vec![format!("dividend = {{ {} }}", list.join(", "))];
                    if let Some(r) = register(program, &args[4]) {
                        fields.push(format!("divisor = {r}"));
                        if let Value::Reg(reg) = args[4]
                            && let Some(&set) = written.get(&reg).filter(|&&l| l > 0)
                        {
                            fields.push(format!("set = {set}"));
                        }
                    }
                    let _ = writeln!(
                        divides,
                        "\t\t\t[{}] = {{ {} }},",
                        addr(at),
                        fields.join(", ")
                    );
                }
                Op::Float { bits, args, .. } if seen.insert((false, at)) => {
                    let mut regs: Vec<u16> = Vec::new();
                    for r in args.iter().filter_map(|v| register(program, v)) {
                        if !regs.contains(&r) {
                            regs.push(r);
                        }
                    }
                    let list: Vec<String> = regs.iter().map(u16::to_string).collect();
                    let _ = writeln!(
                        floats,
                        "\t\t\t[{}] = {{ bits = {bits}, args = {{ {} }} }},",
                        addr(at),
                        list.join(", ")
                    );
                }
                _ => {}
            }
            for &w in o.writes() {
                written.insert(w, line);
            }
        }
    }
    divides.push_str("\t\t},\n");
    floats.push_str("\t\t},\n");
    divides + &floats
}

// The float registers each instruction writes and how to read them; the dump goes by the last one.
fn debug_views(program: &Program) -> String {
    let mut out = String::from("\t\tdataLabels = {\n");
    for (at, name) in &program.data_labels {
        let _ = writeln!(
            out,
            "\t\t\t[{}] = \"{}\",",
            addr(*at),
            escape(name.as_bytes())
        );
    }
    out.push_str("\t\t},\n\t\tfloatViews = {\n");
    for b in &program.blocks {
        let mut views: Vec<(Addr, u16, &str)> = Vec::new();
        let (mut at, mut kind, mut slots) = (0, None, Vec::new());
        let mut flush = |at: Addr, kind: Option<&'static str>, slots: &mut Vec<u16>| {
            if let Some(kind) = kind {
                for &slot in slots.iter() {
                    views.push((at, slot, kind));
                }
            }
            slots.clear();
        };
        for o in &b.ops {
            match o {
                Op::Source(i) => {
                    flush(at, kind.take(), &mut slots);
                    at = program.sources.get(*i as usize).map_or(at, |s| s.addr);
                    continue;
                }
                Op::Float { bits: 64, .. } => kind = Some("f64"),
                Op::Float { bits: 32, .. } => kind = Some("f32"),
                Op::Simd { .. } => kind = Some("int"),
                _ => {}
            }
            for &r in o.writes() {
                if let Some(slot) = register(program, &Value::Reg(r))
                    && slot >= 32
                    && !slots.contains(&slot)
                {
                    slots.push(slot);
                }
            }
        }
        flush(at, kind, &mut slots);
        if !views.is_empty() {
            let list: Vec<String> = (views.iter())
                .map(|(at, slot, kind)| format!("{{ {}, {slot}, \"{kind}\" }}", addr(*at)))
                .collect();
            let _ = writeln!(out, "\t\t\t[{}] = {{ {} }},", addr(b.addr), list.join(", "));
        }
    }
    out.push_str("\t\t},\n");
    out
}
