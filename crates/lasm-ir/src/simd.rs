/// Integer ops on a 128-bit vector of four words, low first, in elements `bits` wide. Unless
/// noted, an op takes `[a.., b..]` and writes four words. Backticked names are x86 originals.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum SimdOp {
    /// Wraps, as does `Sub`.
    Add,
    Sub,
    /// Saturates signed, as does `SubS`.
    AddS,
    SubS,
    /// Saturates unsigned, as does `SubU`.
    AddU,
    SubU,
    MulLo,
    MulHi,
    MulHiU,
    /// `pmulhrsw`.
    MulHrs,
    /// Elements 0 and 2 into two 64-bit products; `MulWideS` signed.
    MulWide,
    MulWideS,
    /// `pmaddwd`.
    MaddWd,
    /// `pmaddubsw`.
    MaddUbs,
    /// All ones or zero, as is `Gt` (signed).
    Eq,
    Gt,
    Min,
    Max,
    MinU,
    MaxU,
    /// `[a..]`.
    Abs,
    /// `psign`.
    Sign,
    /// Rounds up.
    Avg,
    /// `psadbw`.
    Sad,
    /// `[a.., countlo, counthi]`; a count of `bits` or more clears, or `Sar` fills with the sign.
    Shl,
    Shr,
    Sar,
    /// One count per element of `b`, as do `ShrV` and `SarV`.
    ShlV,
    ShrV,
    SarV,
    /// `[a.., n]`: the whole vector by `n` bytes, as does `ShrBytes`.
    ShlBytes,
    ShrBytes,
    /// Narrows `a` then `b` to half width, saturating signed; `PackU` unsigned.
    PackS,
    PackU,
    /// Interleaves the low halves of `a` and `b`; `UnpackHi` the high ones.
    UnpackLo,
    UnpackHi,
    /// `pshufb`.
    ShuffleBytes,
    /// `[a.., b.., n]`: `palignr`.
    AlignRight,
    /// `[a.., imm]`: `pshuflw`; `ShuffleHigh` is `pshufhw`.
    ShuffleLow,
    ShuffleHigh,
    /// Adjacent pairs of `a` then `b`; the `S` forms saturate.
    HAdd,
    HSub,
    HAddS,
    HSubS,
    /// `[a..]` to one word of sign bits.
    MoveMask,
    /// `[a.., tobits, first]`: widens elements from `first` on; `ExtendU` zero-extends.
    ExtendS,
    ExtendU,
    /// `[a.., b.., mask]`: `b` where the mask bit is set.
    Blend,
    /// `[a.., b.., m..]`: `b` where the element of `m` is negative.
    BlendV,
    /// `[a.., c..]`: elements of `a` picked by `c`, as `vpermilps`.
    PermuteV,
    /// Eight words of `a` and of `c` to eight: `vpermd`.
    Permute8,
    /// `[a.., lo, hi, index]`.
    Insert,
    /// `[a.., index]` to `[lo, hi]`.
    Extract,
    /// `ptest` to `2 * ZF + CF`; with `bits` 32 or 64 only sign bits count, as `vtestps`.
    Test,
    /// `phminposuw`.
    MinPos,
    /// `[a.., b.., imm]`: `mpsadbw` on one 128-bit lane.
    MpSad,
    /// `[a.., b.., la, lb, imm]` to `[mask.., index, flags]`: `pcmpestri` and friends.
    CmpStr,
    /// `[state.., key..]`: one round of `aesenc`, as the other `Aes` ops.
    AesEnc,
    AesEncLast,
    AesDec,
    AesDecLast,
    /// `[a..]`: `aesimc`.
    AesImc,
    /// `[a.., rcon]`: `aeskeygenassist`.
    AesKeyGen,
    /// `[a.., b.., imm]`: `pclmulqdq`.
    ClMul,
    /// `[crc, lo, hi]` to one word: CRC-32C of the low `bits`, as `crc32`.
    Crc,
}
