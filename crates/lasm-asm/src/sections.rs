use std::collections::HashSet;

use lasm_ir::Diagnostic;

use crate::{Arg, Expr, Item, ItemKind};

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Section {
    Text,
    Data,
    Rodata,
    Bss,
    Drop,
}

pub fn section_named(name: &str) -> Section {
    let base = name.split('.').nth(1).unwrap_or("");
    match base {
        "text" | "ltext" => Section::Text,
        "rodata" | "srodata" | "lrodata" => Section::Rodata,
        "bss" | "sbss" | "tbss" | "lbss" => Section::Bss,
        "note" | "comment" | "eh_frame" | "gcc_except_table" | "ARM" | "riscv" => Section::Drop,
        _ if base.starts_with("debug") || base.starts_with("llvm") => Section::Drop,
        _ => Section::Data,
    }
}

pub struct Sections<S = Section> {
    pub current: S,
    previous: S,
    stack: Vec<(S, S)>,
    kind: Box<dyn Fn(&str) -> S>,
    // Sections with other names that a directive marked executable.
    code: HashSet<String>,
}

impl Default for Sections {
    fn default() -> Self {
        Self::new()
    }
}

impl Sections {
    pub fn new() -> Self {
        Sections::sorted_by(section_named)
    }
}

impl<S: Copy> Sections<S> {
    pub fn sorted_by(kind: impl Fn(&str) -> S + 'static) -> Self {
        Sections {
            current: kind(".text"),
            previous: kind(".text"),
            stack: Vec::new(),
            kind: Box::new(kind),
            code: HashSet::new(),
        }
    }

    pub fn apply<I>(&mut self, item: &Item<I>) -> Result<bool, Diagnostic> {
        let ItemKind::Directive { name, args } = &item.kind else {
            return Ok(false);
        };
        let err = |message: &str| item.error(message);
        let next = match name.as_str() {
            ".previous" => {
                std::mem::swap(&mut self.current, &mut self.previous);
                return Ok(true);
            }
            ".popsection" => {
                let (current, previous) = self
                    .stack
                    .pop()
                    .ok_or_else(|| err("`.popsection` without `.pushsection`"))?;
                self.current = current;
                self.previous = previous;
                return Ok(true);
            }
            ".text" | ".data" | ".rodata" | ".bss" => (self.kind)(name),
            ".section" | ".pushsection" => {
                let section = match args.first() {
                    Some(Arg::Expr(Expr { sym: Some(s), .. })) => s.clone(),
                    Some(Arg::Str(bytes)) => String::from_utf8_lossy(bytes).into_owned(),
                    _ => return Err(err("expected a section name")),
                };
                if name == ".pushsection" {
                    self.stack.push((self.current, self.previous));
                }
                let runs = matches!(args.get(1), Some(Arg::Str(flags)) if flags.contains(&b'x'));
                if runs && !section.starts_with(".init") && !section.starts_with(".fini") {
                    self.code.insert(section.clone());
                }
                let known = self.code.contains(&section);
                (self.kind)(if known { ".text" } else { &section })
            }
            _ => return Ok(false),
        };
        self.previous = self.current;
        self.current = next;
        Ok(true)
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::{Arg, Expr};

    fn directive(name: &str, args: Vec<Arg>) -> Item<()> {
        Item {
            line: 1,
            col: 1,
            kind: ItemKind::Directive {
                name: name.into(),
                args,
            },
            operand_cols: Vec::new(),
        }
    }

    fn named(section: &str) -> Item<()> {
        let sym = Expr {
            sym: Some(section.into()),
            ..Expr::default()
        };
        directive(".section", vec![Arg::Expr(sym)])
    }

    #[test]
    fn sections_are_known_by_their_first_name() {
        let cases = [
            (".text.startup", Section::Text),
            (".rodata.str1.1", Section::Rodata),
            (".srodata", Section::Rodata),
            (".sdata", Section::Data),
            (".data.rel.ro", Section::Data),
            (".init_array", Section::Data),
            (".sbss", Section::Bss),
            (".tbss", Section::Bss),
            (".note.GNU-stack", Section::Drop),
            (".debug_info", Section::Drop),
            (".riscv.attributes", Section::Drop),
            (".llvm_addrsig", Section::Drop),
            (".eh_frame", Section::Drop),
            (".gcc_except_table", Section::Drop),
            (".ARM.extab", Section::Drop),
        ];
        for (name, section) in cases {
            assert_eq!(section_named(name), section, "{name}");
        }
    }

    #[test]
    fn previous_and_popsection_go_back() {
        let mut s = Sections::new();
        assert!(s.apply(&named(".data")).unwrap());
        assert!(s.apply(&directive(".bss", Vec::new())).unwrap());
        assert!(s.apply(&directive(".previous", Vec::new())).unwrap());
        assert_eq!(s.current, Section::Data);
        let push = directive(".pushsection", vec![Arg::Str(b".rodata".to_vec())]);
        assert!(s.apply(&push).unwrap());
        assert_eq!(s.current, Section::Rodata);
        assert!(s.apply(&directive(".popsection", Vec::new())).unwrap());
        assert_eq!(s.current, Section::Data);
        assert!(!s.apply(&directive(".word", Vec::new())).unwrap());
    }

    #[test]
    fn a_section_directive_needs_a_name() {
        let err = Sections::new()
            .apply(&directive(".section", Vec::new()))
            .unwrap_err();
        assert_eq!(err.message, "expected a section name");
        let err = Sections::new()
            .apply(&directive(".popsection", Vec::new()))
            .unwrap_err();
        assert_eq!(err.message, "`.popsection` without `.pushsection`");
    }
}
