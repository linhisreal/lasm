/// 64-bit operations on word lists, low word first, run by the runtime's `Int64`.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum WideOp {
    /// `[n0, n1, n2, n3, dlo, dhi, bits]` to `[qlo, qhi, rlo, rhi]`; traps on zero or overflow.
    DivU,
    /// As `DivU`, signed.
    DivS,
    /// `[lo, hi, amount, bits]` to `[lo, hi]`, as are the other shifts and rotates.
    Shl,
    Shr,
    Sar,
    Rol,
    Ror,
    /// `[lo, hi, mlo, mhi]` to `[lo, hi]`: x86 `pdep`, the low bits placed at the mask's set bits.
    Deposit,
    /// As `Deposit`: x86 `pext`, the bits at the mask's set bits gathered into the low bits.
    Extract,
}
