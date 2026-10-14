pub(crate) mod cond;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub(crate) enum Isa {
    A64,
    A32,
}
