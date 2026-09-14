/// Ops on memory tags: four bits for every 16 bytes, kept by the runtime's `Tags` module.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum TagOp {
    /// `[base, offset, high, size]`: traps unless the memory has the tag in bits 24-27 of `high`.
    Check,
    /// Takes what `Check` does and gives whether it would go on.
    Match,
    /// `[address]` gives its tag.
    Get,
    /// `[address, tag, bytes]`.
    Set,
    /// `[mask]` gives a random tag whose bit isn't set in `mask`.
    Pick,
    /// `[tag, n]` gives the tag `n` allowed ones further.
    Step,
    /// `[]` gives whether checks are off for now.
    Masked,
    /// `[off]`.
    Mask,
}
