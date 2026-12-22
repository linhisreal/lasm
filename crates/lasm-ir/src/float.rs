/// IEEE ops on bit patterns: an f64 is two words, low first, an f32 one, and an f16 the low half
/// of one. `a..` is one operand.
/// An optional last word is the control word; with it, the raised exceptions follow the result.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum FloatOp {
    /// `[a.., b..]`, as are `Sub` to `Max`.
    Add,
    Sub,
    Mul,
    Div,
    /// `a < b ? a : b`, so an unordered pair gives `b`.
    Min,
    /// `a > b ? a : b`.
    Max,
    Sqrt,
    /// One word: 0 greater, 1 less, 2 equal, 3 unordered.
    Compare,
    /// `[lo, hi, intbits]`, a signed integer. For an f16, `intbits` also holds 256 times the
    /// number of fraction bits.
    FromInt,
    /// `[a.., intbits]` to `[lo, hi]`; NaN or out of range gives the most negative value.
    Truncate,
    /// As `Truncate`, by the rounding mode.
    Round,
    /// Rounds to an integral float; always takes a control word.
    Integral,
    /// f32 to f64, or f16 to f32.
    Widen,
    /// f64 to f32.
    Narrow,
    /// f32 or f64 to f16.
    Halve,
    /// f32 to bf16.
    Brain,
    /// `[c, a, b]`: two bf16 in `a` times the two in `b`, added to the f32 `c`. Rounds to odd,
    /// flushes denormals and raises nothing.
    BrainDot,
    /// `[a.., b.., c.., neg]`: `a * b + c` rounded once; `neg` negates the product (1) or `c` (2).
    Fma,
    /// `rcpss`: ignores the control word and raises nothing.
    Recip,
    /// `rsqrtss`, likewise.
    RecipSqrt,
}

impl FloatOp {
    /// Argument words before the optional control word, for operands `bits` wide.
    pub fn operands(self, bits: u8) -> usize {
        let w = if bits == 64 { 2 } else { 1 };
        match self {
            FloatOp::Sqrt
            | FloatOp::Widen
            | FloatOp::Narrow
            | FloatOp::Halve
            | FloatOp::Brain
            | FloatOp::Integral
            | FloatOp::Recip
            | FloatOp::RecipSqrt => w,
            FloatOp::FromInt | FloatOp::BrainDot => 3,
            FloatOp::Truncate | FloatOp::Round => w + 1,
            FloatOp::Fma => 3 * w + 1,
            _ => 2 * w,
        }
    }
}
