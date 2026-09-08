//! Puts in the files that `.include` and `.incbin` name.

use std::fmt::Write;
use std::fs;
use std::path::{Path, PathBuf};

use anyhow::{Context, Result, bail};
use lasm_ir::Program;

/// Files may include each other under `.ifndef`; a line past this depth stays, an error only if it is reached.
const MAX_DEPTH: usize = 32;

/// Where a line of the whole text is.
struct Origin {
    /// `None` is the file being built.
    file: Option<PathBuf>,
    line: u32,
    /// The line of the file being built that put it there.
    top: u32,
}

/// A program's text with every included file in it.
pub(crate) struct Source {
    /// The text of the file being built.
    pub(crate) main: String,
    /// What the compiler reads, when that is more.
    whole: Option<String>,
    origins: Vec<Origin>,
}

impl From<String> for Source {
    fn from(main: String) -> Self {
        Source {
            main,
            whole: None,
            origins: Vec::new(),
        }
    }
}

impl Source {
    pub(crate) fn text(&self) -> &str {
        self.whole.as_deref().unwrap_or(&self.main)
    }

    /// The included file a line is in, and its number there.
    pub(crate) fn place(&self, line: u32) -> (Option<&Path>, u32) {
        match self.origins.get((line as usize).wrapping_sub(1)) {
            Some(origin) => (origin.file.as_deref(), origin.line),
            None => (None, line),
        }
    }

    /// Gives instructions the line of the file being built, that of the `.include` for others.
    pub(crate) fn settle(&self, program: &mut Program) {
        for source in &mut program.sources {
            if let Some(origin) = self.origins.get((source.line as usize).wrapping_sub(1)) {
                source.line = origin.top;
            }
        }
    }
}

/// The labels before `.include "name"`, the name, and what follows it.
fn named<'a>(line: &'a str, directive: &str) -> Option<(&'a str, &'a str, &'a str)> {
    let (labels, rest) = line.split_once(directive)?;
    let is_label = |c: char| c.is_ascii_alphanumeric() || "_.$:".contains(c) || c.is_whitespace();
    let before = labels.trim();
    if !labels.chars().all(is_label) || !(before.is_empty() || before.ends_with(':')) {
        return None;
    }
    let (name, rest) = rest.trim_start().strip_prefix('"')?.split_once('"')?;
    Some((labels, name, rest))
}

struct Reader<'a> {
    main: &'a Path,
    text: String,
    origins: Vec<Origin>,
}

impl Reader<'_> {
    /// Looks for a file beside the one that names it, beside the program and where lasm runs.
    fn find(&self, name: &str, from: &Path) -> Option<PathBuf> {
        let beside = |file: &Path| file.parent().map(|dir| dir.join(name));
        let places = [beside(from), beside(self.main), Some(name.into())];
        places
            .into_iter()
            .flatten()
            .find(|path| path.exists() && !path.is_dir())
    }

    fn add(
        &mut self,
        text: &str,
        file: Option<&Path>,
        top: Option<u32>,
        depth: usize,
    ) -> Result<()> {
        let from = file.unwrap_or(self.main).to_path_buf();
        for (at, line) in text.lines().enumerate() {
            let number = at as u32 + 1;
            let top = top.unwrap_or(number);
            if let Some((labels, name, _)) = named(line, ".include")
                && depth < MAX_DEPTH
                && let Some(path) = self.find(name, &from)
            {
                let mut text = read(&path)?;
                text.insert_str(0, labels.trim_start());
                self.add(&text, Some(&path), Some(top), depth + 1)?;
                continue;
            }
            if let Some((labels, name, rest)) = named(line, ".incbin")
                && let Some(path) = self.find(name, &from)
            {
                let bytes = fs::read(&path)
                    .with_context(|| format!("error: reading {}", path.display()))?;
                let Some(bytes) = part(&bytes, rest) else {
                    bail!(
                        "error: {}:{number}: `.incbin` takes a file, a start and a length",
                        from.display()
                    );
                };
                let _ = write!(self.text, "{labels}.ascii \"");
                for byte in bytes {
                    let _ = write!(self.text, "\\{byte:03o}");
                }
                self.text.push_str("\"\n");
            } else {
                self.text.push_str(line);
                self.text.push('\n');
            }
            self.origins.push(Origin {
                file: file.map(Path::to_path_buf),
                line: number,
                top,
            });
        }
        Ok(())
    }
}

/// The bytes that `, start, length` picks.
fn part<'a>(bytes: &'a [u8], rest: &str) -> Option<&'a [u8]> {
    let mut numbers = Vec::new();
    for text in rest.split(',').skip(1).map(str::trim) {
        numbers.push(match text.strip_prefix("0x") {
            Some(hex) => usize::from_str_radix(hex, 16).ok()?,
            None if text.is_empty() => 0,
            None => text.split_whitespace().next()?.parse().ok()?,
        });
    }
    let bytes = bytes.get(numbers.first().copied().unwrap_or(0)..)?;
    match numbers.get(1) {
        Some(&length) => bytes.get(..length),
        None => Some(bytes),
    }
}

fn read(path: &Path) -> Result<String> {
    fs::read_to_string(path).with_context(|| format!("error: reading {}", path.display()))
}

pub(crate) fn load(input: &Path) -> Result<Source> {
    let main = read(input)?;
    if !main.contains(".include") && !main.contains(".incbin") {
        return Ok(main.into());
    }
    let mut reader = Reader {
        main: input,
        text: String::new(),
        origins: Vec::new(),
    };
    reader.add(&main, None, None, 0)?;
    Ok(Source {
        main,
        whole: Some(reader.text),
        origins: reader.origins,
    })
}
