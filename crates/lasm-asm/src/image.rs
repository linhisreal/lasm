use std::collections::HashMap;

use lasm_ir::{Addr, DATA_BASE, Diagnostic};

use crate::data::{Dialect, bss_directive, common, data_directive, text_directive};
use crate::sections::Section;
use crate::{Arg, Expr, Item};

/// What a program puts in memory: the bytes of its data, and how many of .bss follow them.
#[derive(Default)]
pub struct Image {
    pub data: Vec<u8>,
    pub bss: u32,
}

impl Image {
    /// The address of the next byte of data.
    pub fn end(&self) -> Addr {
        DATA_BASE + self.data.len() as Addr
    }

    /// Makes room for a `.comm` or `.lcomm`, and gives its name and where it is in .bss.
    pub fn common<'a, I>(
        &mut self,
        item: &Item<I>,
        name: &str,
        args: &'a [Arg],
    ) -> Result<Option<(&'a str, u32)>, Diagnostic> {
        Ok(common(item, name, args, self.bss.into())?.map(|c| {
            self.bss = c.end as u32;
            (c.name, c.start as u32)
        }))
    }

    /// Adds what any other directive in `section` gives.
    pub fn directive<I>(
        &mut self,
        dialect: &Dialect,
        section: Section,
        (item, name, args): (&Item<I>, &str, &[Arg]),
        resolve: &dyn Fn(&Expr) -> Result<i64, String>,
    ) -> Result<(), Diagnostic> {
        match section {
            Section::Text => text_directive(dialect, item, name)?,
            Section::Data | Section::Rodata => {
                data_directive(dialect, item, name, args, &mut self.data, resolve)?;
            }
            Section::Bss => {
                self.bss = bss_directive(dialect, item, name, args, self.bss.into())? as u32;
            }
            Section::Drop => {}
        }
        Ok(())
    }
}

/// The addresses of a program's labels. Where .bss starts is known only after all the data.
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

    /// Every label's address, with .bss at `bss_base`.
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
