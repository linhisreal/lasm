use std::collections::{BTreeMap, HashMap, HashSet};

use lasm_ir::Diagnostic;

use crate::prelude::directive;
use crate::sections::Sections;
use crate::{Arg, Expr, Item, ItemKind};

// Chunks for programs that catch what they throw or look at their own stack.
pub const THROWS: &str = "_throws";

const EHABI: [&str; 5] = [".save", ".vsave", ".setfp", ".pad", ".movsp"];

pub fn reads_args(name: &str) -> bool {
    name.starts_with(".cfi_") || EHABI.contains(&name)
}

pub fn catches<'a, I: 'a>(
    items: &'a [Item<I>],
    names: impl Fn(&'a Item<I>) -> Vec<&'a String>,
) -> bool {
    // clang calls `__cxa_begin_catch` in every `noexcept` function, but nothing ends that catch.
    let looks = |name: &&String| {
        matches!(
            name.trim_end_matches("@PLT"),
            "__cxa_end_catch" | "_Unwind_RaiseException" | "_Unwind_Backtrace" | "backtrace"
        )
    };
    // Streams catch what a program's own buffer throws.
    let buffer = |name: &&String| name.starts_with("_ZTISt15basic_streambuf");
    let throws = |name: &&String| name.trim_end_matches("@PLT") == "__cxa_throw";
    let any = |is: &dyn Fn(&&String) -> bool| items.iter().any(|item| names(item).iter().any(is));
    // A thread that ends in the middle of its functions cleans up after them.
    let ends = |name: &&String| {
        matches!(
            name.trim_end_matches("@PLT"),
            "pthread_exit" | "pthread_cancel" | "thrd_exit"
        )
    };
    let cleans = |name: &&String| {
        matches!(
            name.trim_end_matches("@PLT"),
            "_Unwind_Resume" | "__cxa_end_cleanup"
        )
    };
    any(&looks) || any(&throws) && any(&buffer) || any(&ends) && any(&cleans)
}

pub fn drop_tables<I>(items: Vec<Item<I>>) -> Vec<Item<I>> {
    // What says where a function catches is of use only to a program that catches.
    let mut sections = Sections::sorted_by(is_table);
    let mut handler = false;
    let mut out = Vec::with_capacity(items.len());
    for item in items {
        // A bad section directive stays, for the pass that reports it.
        let changed = sections.apply(&item) == Ok(true);
        if let ItemKind::Directive { name, .. } = &item.kind {
            handler = name == ".handlerdata" || handler && name != ".fnend" && !changed;
        }
        if changed || !sections.current && !handler {
            out.push(item);
        }
    }
    out
}

fn is_table(section: &str) -> bool {
    section.starts_with(".gcc_except_table")
}

pub fn keep_tables<I>(items: Vec<Item<I>>) -> Vec<Item<I>> {
    let mut out = Vec::with_capacity(items.len());
    let mut handler = false;
    for mut item in items {
        if let ItemKind::Directive { name, args } = &mut item.kind {
            match (name.as_str(), args.first()) {
                (".section" | ".pushsection", Some(Arg::Expr(Expr { sym: Some(s), .. })))
                    if is_table(s) =>
                {
                    *args = vec![symbol(".rodata")];
                }
                (".handlerdata", _) => {
                    let table = format!(".Lunwind.h{}", item.line);
                    out.push(directive(
                        ".cfi_lsda",
                        vec![Arg::Word(format!("0 {table}"))],
                    ));
                    out.push(directive(".section", vec![symbol(".rodata")]));
                    out.push(directive(".balign", vec![constant(4)]));
                    out.push(label(table));
                    handler = true;
                    continue;
                }
                (".fnend", _) if handler => {
                    out.push(directive(".balign", vec![constant(4)]));
                    out.push(directive(".text", Vec::new()));
                    handler = false;
                }
                _ => {}
            }
        }
        out.push(item);
    }
    out
}

#[derive(Clone, Copy)]
pub struct Machine {
    // How many doubles a scalable vector holds.
    pub vector: u32,
    pub register: fn(&str) -> Option<u32>,
    pub stack: u32,
    // Where the return address is at the start of a function, for a processor that pushes it.
    pub pushed: Option<(u32, i64)>,
}

#[derive(Clone, PartialEq)]
enum Rule {
    Undefined,
    At(i64),
    Is(i64),
    Register(u32),
    Computed(Vec<u8>),
    ComputedIs(Vec<u8>),
}

#[derive(Clone, PartialEq)]
enum Base {
    Register(u32, i64),
    Computed(Vec<u8>),
}

#[derive(Clone, PartialEq)]
struct Frame {
    base: Base,
    saved: BTreeMap<u32, Rule>,
}

impl Frame {
    fn new(machine: &Machine) -> Self {
        let (saved, offset) = match machine.pushed {
            Some((register, size)) => (Some((register, Rule::At(-size))), size),
            None => (None, 0),
        };
        Frame {
            base: Base::Register(machine.stack, offset),
            saved: saved.into_iter().collect(),
        }
    }
}

struct Function {
    start: String,
    table: Option<String>,
    frame: Frame,
    kept: Vec<Frame>,
}

struct Row {
    after: String,
    function: Option<(String, Option<String>, usize)>,
}

pub fn tables<I>(
    items: Vec<Item<I>>,
    user: usize,
    machine: Machine,
    calls: impl Fn(&I) -> bool,
) -> Result<(Vec<Item<I>>, usize), Diagnostic> {
    // Each return address gets a row: how to find the caller's registers, and what is caught there.
    let mut items = items;
    let linked = items.split_off(user);
    items.extend(keep_tables(linked));
    let origins = origins(&items);
    let mut arm = arm_functions(&items, &machine)?.into_iter();
    let mut out = Vec::with_capacity(items.len());
    let mut moved = user;
    let (mut rows, mut frames): (Vec<Row>, Vec<Frame>) = (Vec::new(), Vec::new());
    let mut function: Option<Function> = None;
    let mut in_arm = false;
    let mut starts = 0;
    for (at, item) in items.into_iter().enumerate() {
        let mut added = None;
        match &item.kind {
            ItemKind::Directive { name, args } => match name.as_str() {
                ".fnend" => (function, in_arm) = (None, false),
                // Where both kinds of directive are there, ARM's own describe the code.
                _ if in_arm => {}
                ".cfi_startproc" | ".fnstart" => {
                    in_arm = name == ".fnstart";
                    let start = format!(".Lunwind.f{starts}");
                    starts += 1;
                    let (frame, table) = match in_arm {
                        true => arm.next().expect("each function was read"),
                        false => (Frame::new(&machine), None),
                    };
                    added = Some(start.clone());
                    function = Some(Function {
                        start,
                        table,
                        frame,
                        kept: Vec::new(),
                    });
                }
                ".cfi_endproc" => function = None,
                _ => {
                    if let Some(f) = &mut function
                        && let Some(what) = name.strip_prefix(".cfi_")
                    {
                        f.apply(what, &words(args), &machine)
                            .ok_or_else(|| item.error(format!("lasm can't read this `{name}`")))?;
                    }
                }
            },
            ItemKind::Instr(i) if calls(i) => {
                let now = function.as_ref().map(|f| {
                    let known = frames.iter().position(|frame| *frame == f.frame);
                    let frame = known.unwrap_or_else(|| {
                        frames.push(f.frame.clone());
                        frames.len() - 1
                    });
                    let start = f.table.as_ref().and_then(|table| origins.get(table));
                    (start.unwrap_or(&f.start).clone(), f.table.clone(), frame)
                });
                if rows.last().map_or(now.is_some(), |row| row.function != now) {
                    let after = format!(".Lunwind.r{}", rows.len());
                    added = Some(after.clone());
                    rows.push(Row {
                        after,
                        function: now,
                    });
                }
            }
            _ => {}
        }
        out.push(item);
        if let Some(name) = added {
            out.push(label(name));
            moved += usize::from(at < user);
        }
    }
    write(&rows, &frames, machine.vector, &mut out);
    Ok((out, moved))
}

fn origins<I>(items: &[Item<I>]) -> HashMap<String, String> {
    // gcc's name for a function's start can be far from its cold part, so ask the table.
    let named = |item: &Item<I>| match &item.kind {
        ItemKind::Directive { name, args } if name == ".cfi_lsda" => {
            words(args).get(1).map(ToString::to_string)
        }
        _ => None,
    };
    let tables: HashSet<String> = items.iter().filter_map(named).collect();
    let mut found = HashMap::new();
    let mut table = None;
    for (at, item) in items.iter().enumerate() {
        match &item.kind {
            ItemKind::Label(name) if tables.contains(name) => table = Some(name),
            ItemKind::Directive { args, .. } => {
                if let Some(name) = table
                    && let Some(Arg::Expr(Expr { minus: Some(from), .. })) = args.first()
                    // The sizes in front count from the place right after them.
                    && !matches!(items.get(at + 1), Some(Item { kind: ItemKind::Label(next), .. }) if next == from)
                {
                    found.insert(name.clone(), from.clone());
                    table = None;
                }
            }
            _ => {}
        }
    }
    found
}

fn write<I>(rows: &[Row], frames: &[Frame], vector: u32, out: &mut Vec<Item<I>>) {
    let long = |value: Arg| directive(".long", vec![value]);
    let frame_name = |n: usize| format!(".Lunwind.s{n}");
    out.push(directive(".data", Vec::new()));
    out.push(directive(".balign", vec![constant(16)]));
    out.push(label("__lasm_frames".into()));
    for row in rows {
        out.push(long(symbol(&row.after)));
        match &row.function {
            Some((start, table, frame)) => {
                out.push(long(symbol(start)));
                out.push(long(table.as_deref().map_or(constant(0), symbol)));
                out.push(long(symbol(&frame_name(*frame))));
            }
            None => out.extend((0..3).map(|_| long(constant(0)))),
        }
    }
    out.push(label("__lasm_frames_end".into()));
    out.push(label("__lasm_vector".into()));
    out.push(long(constant(vector.into())));
    let mut computed: Vec<&Vec<u8>> = Vec::new();
    for (n, Frame { base, saved }) in frames.iter().enumerate() {
        out.push(label(frame_name(n)));
        let mut code = |bytes| {
            computed.push(bytes);
            symbol(&format!(".Lunwind.e{}", computed.len() - 1))
        };
        let (register, offset) = match base {
            Base::Register(register, offset) => (i64::from(*register), constant(*offset)),
            Base::Computed(bytes) => (-1, code(bytes)),
        };
        out.push(long(constant(register)));
        out.push(long(offset));
        out.push(long(constant(saved.len() as i64)));
        for (register, rule) in saved {
            let (kind, value) = match rule {
                Rule::Undefined => (0, constant(0)),
                Rule::At(offset) => (1, constant(*offset)),
                Rule::Is(offset) => (2, constant(*offset)),
                Rule::Register(other) => (3, constant((*other).into())),
                Rule::Computed(bytes) => (4, code(bytes)),
                Rule::ComputedIs(bytes) => (5, code(bytes)),
            };
            out.push(long(constant(i64::from(*register) | kind << 16)));
            out.push(long(value));
        }
    }
    for (n, bytes) in computed.into_iter().enumerate() {
        out.push(label(format!(".Lunwind.e{n}")));
        let bytes = [&[bytes.len() as u8], bytes.as_slice()].concat();
        let bytes = bytes.into_iter().map(|b| constant(b.into())).collect();
        out.push(directive(".byte", bytes));
    }
    out.push(directive(".balign", vec![constant(4)]));
}

impl Function {
    fn apply(&mut self, what: &str, args: &[&str], machine: &Machine) -> Option<()> {
        let register = |n: usize| {
            let name = *args.get(n)?;
            name.parse().ok().or_else(|| (machine.register)(name))
        };
        let count = |n: usize| number(args.get(n)?);
        let frame = &mut self.frame;
        match what {
            "def_cfa" => frame.base = Base::Register(register(0)?, count(1)?),
            "def_cfa_register" => match &mut frame.base {
                Base::Register(n, _) => *n = register(0)?,
                Base::Computed(_) => return None,
            },
            "def_cfa_offset" | "adjust_cfa_offset" => match &mut frame.base {
                Base::Register(_, offset) if what == "def_cfa_offset" => *offset = count(0)?,
                Base::Register(_, offset) => *offset += count(0)?,
                Base::Computed(_) => return None,
            },
            "offset" => {
                frame.saved.insert(register(0)?, Rule::At(count(1)?));
            }
            "rel_offset" => match frame.base {
                Base::Register(_, offset) => {
                    let at = Rule::At(count(1)? - offset);
                    frame.saved.insert(register(0)?, at);
                }
                Base::Computed(_) => return None,
            },
            "val_offset" => {
                frame.saved.insert(register(0)?, Rule::Is(count(1)?));
            }
            "register" => {
                frame
                    .saved
                    .insert(register(0)?, Rule::Register(register(1)?));
            }
            "undefined" => {
                frame.saved.insert(register(0)?, Rule::Undefined);
            }
            "restore" | "same_value" => {
                for n in 0..args.len() {
                    let n = register(n)?;
                    frame.saved.remove(&n);
                    if let Some((_, at)) = machine.pushed.filter(|&(pc, _)| pc == n) {
                        frame.saved.insert(n, Rule::At(-at));
                    }
                }
            }
            "remember_state" => self.kept.push(frame.clone()),
            "restore_state" => *frame = self.kept.pop()?,
            "escape" => {
                let bytes = args.iter().map(|word| Some(number(word)? as u8));
                frame.escape(&bytes.collect::<Option<Vec<u8>>>()?)?;
            }
            "lsda" => self.table = args.get(1).map(ToString::to_string),
            _ => {}
        }
        Some(())
    }
}

impl Frame {
    fn escape(&mut self, mut bytes: &[u8]) -> Option<()> {
        while let Some((&code, rest)) = bytes.split_first() {
            bytes = rest;
            let register = match code {
                0x0F => None,
                0x10 | 0x16 => Some(uleb(&mut bytes)?),
                // The bytes a call pushed, which its landing pad takes off by itself.
                0x2E => {
                    uleb(&mut bytes)?;
                    continue;
                }
                _ => return None,
            };
            let length = uleb(&mut bytes)? as usize;
            let (block, rest) = bytes.split_at_checked(length)?;
            bytes = rest;
            let block = block.to_vec();
            match register {
                None => self.base = Base::Computed(block),
                Some(n) if code == 0x10 => {
                    self.saved.insert(n, Rule::Computed(block));
                }
                Some(n) => {
                    self.saved.insert(n, Rule::ComputedIs(block));
                }
            }
        }
        Some(())
    }
}

fn uleb(bytes: &mut &[u8]) -> Option<u32> {
    let (mut value, mut shift) = (0u32, 0);
    loop {
        let (&byte, rest) = bytes.split_first()?;
        *bytes = rest;
        value |= u32::from(byte & 0x7F).checked_shl(shift)?;
        shift += 7;
        if byte < 0x80 {
            return Some(value);
        }
    }
}

fn arm_functions<I>(
    items: &[Item<I>],
    machine: &Machine,
) -> Result<Vec<(Frame, Option<String>)>, Diagnostic> {
    // ARM's directives describe a whole function by what its first instructions do.
    let mut found: Vec<(Frame, Option<String>)> = Vec::new();
    let mut pushed = 0;
    for item in items {
        let ItemKind::Directive { name, args } = &item.kind else {
            continue;
        };
        if name == ".fnstart" {
            found.push((Frame::new(machine), None));
            pushed = 0;
        }
        let Some((frame, table)) = found.last_mut() else {
            continue;
        };
        let args = words(args);
        if name == ".cfi_lsda" {
            *table = args.get(1).map(ToString::to_string);
        }
        if EHABI.contains(&name.as_str()) {
            let done = frame.arm(name, &args, &mut pushed, machine);
            done.ok_or_else(|| item.error(format!("lasm can't read this `{name}`")))?;
        }
    }
    Ok(found)
}

impl Frame {
    fn arm(
        &mut self,
        name: &str,
        args: &[&str],
        pushed: &mut i64,
        machine: &Machine,
    ) -> Option<()> {
        let register = |n: usize| (machine.register)(args.get(n)?);
        match name {
            ".pad" => *pushed += number(args.first()?)?,
            ".setfp" => {
                let ahead = args.get(2).map_or(Some(0), |n| number(n))?;
                self.base = Base::Register(register(0)?, *pushed - ahead);
                return Some(());
            }
            ".movsp" => {
                self.base = Base::Register(register(0)?, *pushed);
                return Some(());
            }
            _ => {
                let mut list: Vec<u32> = Vec::new();
                for word in args {
                    match word.strip_prefix('-') {
                        Some(end) => list.extend(list.last()? + 1..=(machine.register)(end)?),
                        None if *word == "ra_auth_code" => {}
                        None => list.push((machine.register)(word)?),
                    }
                }
                let each = if name == ".save" { 4 } else { 8 };
                *pushed += each * list.len() as i64;
                for (n, register) in list.into_iter().enumerate() {
                    let at = Rule::At(each * n as i64 - *pushed);
                    self.saved.insert(register, at);
                }
            }
        }
        if let Base::Register(n, offset) = &mut self.base
            && *n == machine.stack
        {
            *offset = *pushed;
        }
        Some(())
    }
}

fn number(word: &str) -> Option<i64> {
    word.parse().ok()
}

fn words(args: &[Arg]) -> Vec<&str> {
    match args.first() {
        Some(Arg::Word(text)) => text.split_whitespace().collect(),
        _ => Vec::new(),
    }
}

fn symbol(name: &str) -> Arg {
    Arg::Expr(Expr {
        sym: Some(name.into()),
        ..Expr::default()
    })
}

fn constant(offset: i64) -> Arg {
    Arg::Expr(Expr {
        offset,
        ..Expr::default()
    })
}

fn label<I>(name: String) -> Item<I> {
    Item {
        kind: ItemKind::Label(name),
        ..directive("", Vec::new())
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    const X86: Machine = Machine {
        vector: 0,
        register: |name| {
            ["%rax", "%rbx", "%rbp", "%rsp"]
                .iter()
                .position(|r| *r == name)
                .map(|n| n as u32)
        },
        stack: 7,
        pushed: Some((16, 8)),
    };
    const ARM: Machine = Machine {
        vector: 0,
        register: |name| match name {
            "sp" => Some(13),
            "lr" => Some(14),
            _ => name.strip_prefix('r')?.parse().ok(),
        },
        stack: 13,
        pushed: None,
    };

    fn told(name: &str, args: &str) -> Item<bool> {
        directive(name, vec![Arg::Word(args.into())])
    }

    fn code(call: bool) -> Item<bool> {
        Item {
            kind: ItemKind::Instr(call),
            ..directive("", Vec::new())
        }
    }

    fn labels(items: &[Item<bool>]) -> Vec<&str> {
        let name = |item: &'_ Item<bool>| matches!(item.kind, ItemKind::Label(_));
        (items.iter().filter(|item| name(item)))
            .map(|item| match &item.kind {
                ItemKind::Label(name) => name.as_str(),
                _ => unreachable!(),
            })
            .collect()
    }

    #[test]
    fn a_buffer_of_the_programs_own_that_throws_counts_as_catching() {
        let catching = |names: &[&str]| {
            let names: Vec<String> = names.iter().map(ToString::to_string).collect();
            catches(&[code(true)], |_| names.iter().collect())
        };
        let buffer = "_ZTISt15basic_streambufIcSt11char_traitsIcEE";
        assert!(catching(&["__cxa_end_catch@PLT"]));
        assert!(catching(&["__cxa_throw", buffer]));
        assert!(!catching(&["__cxa_throw"]));
        assert!(!catching(&[buffer]));
    }

    #[test]
    fn a_row_is_added_only_where_the_frame_changes() {
        let items = vec![
            told(".cfi_startproc", ""),
            code(true),
            code(true),
            told(".cfi_def_cfa_offset", "16"),
            code(true),
            told(".cfi_endproc", ""),
        ];
        let (out, moved) = tables(items, 6, X86, |call| *call).unwrap();
        assert_eq!(moved, 9);
        let rows = labels(&out);
        assert_eq!(rows[..3], [".Lunwind.f0", ".Lunwind.r0", ".Lunwind.r1"]);
        assert!(!rows.contains(&".Lunwind.r2"));
    }

    #[test]
    fn restoring_brings_the_kept_frame_back() {
        let mut f = Function {
            start: String::new(),
            table: None,
            frame: Frame::new(&X86),
            kept: Vec::new(),
        };
        let first = f.frame.clone();
        for (what, args) in [
            ("remember_state", vec![]),
            ("offset", vec!["%rbx", "-16"]),
            ("def_cfa", vec!["%rbp", "32"]),
        ] {
            f.apply(what, &args, &X86).unwrap();
        }
        assert!(f.frame.base == Base::Register(2, 32));
        assert!(f.frame.saved[&1] == Rule::At(-16));
        f.apply("restore_state", &[], &X86).unwrap();
        assert!(f.frame == first);
        assert!(f.apply("restore_state", &[], &X86).is_none());
    }

    #[test]
    fn arm_saves_are_counted_from_the_caller() {
        let mut frame = Frame::new(&ARM);
        let mut pushed = 0;
        frame
            .arm(".save", &["r4", "-r6", "lr"], &mut pushed, &ARM)
            .unwrap();
        frame.arm(".pad", &["8"], &mut pushed, &ARM).unwrap();
        assert!(frame.base == Base::Register(13, 24));
        let saved: Vec<u32> = frame.saved.keys().copied().collect();
        assert_eq!(saved, [4, 5, 6, 14]);
        assert!(frame.saved[&4] == Rule::At(-16) && frame.saved[&14] == Rule::At(-4));
        frame
            .arm(".setfp", &["r11", "sp", "8"], &mut pushed, &ARM)
            .unwrap();
        assert!(frame.base == Base::Register(11, 16));
    }

    #[test]
    fn a_program_that_never_catches_loses_its_tables() {
        let items = vec![
            directive(".section", vec![symbol(".gcc_except_table")]),
            directive(".byte", vec![constant(255)]),
            directive(".text", Vec::new()),
            code(true),
        ];
        let left = drop_tables(items);
        assert!(
            !left.iter().any(
                |item| matches!(&item.kind, ItemKind::Directive { name, .. } if name == ".byte")
            )
        );
    }
}
