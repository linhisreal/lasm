use std::collections::HashMap;

use lasm_ir::{Addr, DATA_BASE, Diagnostic};

use crate::data::{
    Dialect, alignment, bss_directive, common, data_directive, is_common, text_directive,
};
use crate::labels::is_alias;
use crate::sections::{Section, Sections};
use crate::{Arg, Expr, Item, ItemKind};

#[derive(Default)]
pub struct Image {
    pub data: Vec<u8>,
    pub bss: u32,
    width: u64,
}

impl Image {
    pub fn end(&self) -> Addr {
        DATA_BASE + self.data.len() as Addr
    }

    pub fn align_bss(&mut self) {
        if self.bss > 0 {
            let width = self.width.max(16) as usize;
            self.data.resize(self.data.len().next_multiple_of(width), 0);
        }
    }

    // Constants come first in memory, so that a store has only one address to compare with.
    pub fn constants<I>(
        &mut self,
        dialect: &Dialect,
        items: &[Item<I>],
        resolve: &dyn Fn(&Expr) -> Result<i64, String>,
    ) -> (std::vec::IntoIter<Addr>, Vec<Diagnostic>) {
        // Where each of its labels is, in order.
        let mut places = Vec::new();
        let mut problems = Vec::new();
        let mut sections = Sections::new();
        for item in items {
            if sections.apply(item).unwrap_or(true) || sections.current != Section::Rodata {
                continue;
            }
            let done = match &item.kind {
                ItemKind::Label(_) => {
                    places.push(self.end());
                    Ok(())
                }
                ItemKind::Directive { name, .. } if is_alias(name) || is_common(name) => Ok(()),
                ItemKind::Directive { name, args } => {
                    data_directive(dialect, item, name, args, &mut self.data, resolve)
                }
                ItemKind::Instr(_) => Ok(()),
            };
            problems.extend(done.err());
        }
        self.data.resize(self.data.len().next_multiple_of(16), 0);
        (places.into_iter(), problems)
    }

    pub fn common<'a, I>(
        &mut self,
        item: &Item<I>,
        name: &str,
        args: &'a [Arg],
    ) -> Result<Option<(&'a str, u32)>, Diagnostic> {
        Ok(common(item, name, args, self.bss.into())?.map(|c| {
            self.bss = c.end as u32;
            self.width = self.width.max(c.align);
            (c.name, c.start as u32)
        }))
    }

    pub fn directive<I>(
        &mut self,
        dialect: &Dialect,
        section: Section,
        (item, name, args): (&Item<I>, &str, &[Arg]),
        resolve: &dyn Fn(&Expr) -> Result<i64, String>,
    ) -> Result<(), Diagnostic> {
        match section {
            Section::Text => text_directive(dialect, item, name)?,
            Section::Data => {
                data_directive(dialect, item, name, args, &mut self.data, resolve)?;
            }
            Section::Bss => {
                let to = alignment(dialect, item, name, args)?;
                self.width = self.width.max(to.unwrap_or(1));
                self.bss = bss_directive(dialect, item, name, args, self.bss.into())? as u32;
            }
            Section::Rodata | Section::Drop => {}
        }
        Ok(())
    }
}

#[derive(Default)]
pub struct Symbols {
    known: HashMap<String, Addr>,
    bss: HashMap<String, u32>,
}

impl Symbols {
    fn check<I>(&self, item: &Item<I>, name: &str) -> Result<(), Diagnostic> {
        if self.known.contains_key(name) || self.bss.contains_key(name) {
            return Err(item.error_at(0, format!("`{name}` is defined twice")));
        }
        Ok(())
    }

    pub fn define<I>(&mut self, item: &Item<I>, name: &str, at: Addr) -> Result<(), Diagnostic> {
        self.check(item, name)?;
        self.known.insert(name.to_string(), at);
        Ok(())
    }

    pub fn define_bss<I>(
        &mut self,
        item: &Item<I>,
        name: &str,
        offset: u32,
    ) -> Result<(), Diagnostic> {
        self.check(item, name)?;
        self.bss.insert(name.to_string(), offset);
        Ok(())
    }

    pub fn finish(mut self, bss_base: Addr) -> HashMap<String, Addr> {
        let bss = self.bss.into_iter();
        self.known
            .extend(bss.map(|(name, offset)| (name, bss_base + offset)));
        self.known
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::ItemKind;

    fn item() -> Item<()> {
        Item {
            line: 3,
            col: 1,
            kind: ItemKind::Label(String::new()),
            operand_cols: vec![7],
        }
    }

    #[test]
    fn bss_labels_come_after_the_data() {
        let mut symbols = Symbols::default();
        symbols.define(&item(), "a", 0x1000).unwrap();
        symbols.define_bss(&item(), "b", 8).unwrap();
        let known = symbols.finish(0x2000);
        assert_eq!((known["a"], known["b"]), (0x1000, 0x2008));
    }

    #[test]
    fn a_name_is_defined_once_wherever_it_is() {
        let mut symbols = Symbols::default();
        symbols.define_bss(&item(), "a", 0).unwrap();
        let problem = symbols.define(&item(), "a", 0x1000).unwrap_err();
        assert_eq!((problem.line, problem.col), (3, 7));
        assert_eq!(problem.message, "`a` is defined twice");
    }
}
