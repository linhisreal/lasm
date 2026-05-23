pub(crate) mod cond;

/// Which ARM instruction set a source file is written in.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub(crate) enum Isa {
    A64,
    A32,
}
