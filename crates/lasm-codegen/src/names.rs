//! What the runtime's helpers call each operation.

use lasm_ir::{FloatOp, SimdOp, TagOp, WideOp};

/// A part of the runtime that generated code keeps in a local.
#[derive(Clone, Copy, PartialEq)]
pub(crate) enum Helper {
    Int32,
    At,
    AtStore,
    Span,
    Int64,
    Float,
    Tags,
    Pointer,
    Clock,
    Vector,
    Step,
    Guards,
    Extended,
    Random,
    Simd,
}

/// Each helper's local, and its field of `rt`, in the order they are declared.
pub(crate) const HELPERS: [(Helper, &str, &str); 15] = [
    (Helper::Int32, "i32", "Int32"),
    (Helper::At, "at", "at"),
    (Helper::AtStore, "atStore", "atStore"),
    (Helper::Span, "span", "span"),
    (Helper::Int64, "i64", "Int64"),
    (Helper::Float, "fp", "Float"),
    (Helper::Tags, "tags", "Tags"),
    (Helper::Pointer, "pointer", "pointer"),
    (Helper::Clock, "clock", "clock"),
    (Helper::Vector, "vec", "Vector"),
    (Helper::Step, "step", "step"),
    (Helper::Guards, "guards", "Guards"),
    (Helper::Extended, "x87", "Extended"),
    (Helper::Random, "random", "random"),
    (Helper::Simd, "simd", "Simd"),
];

/// What the emitted code names, so that it declares nothing it doesn't use.
#[derive(Default, Clone, Copy)]
pub(crate) struct Uses {
    pub(crate) regs: bool,
    pub(crate) mem: bool,
    pub(crate) sys: bool,
    helpers: u32,
    /// The buffer that turns doubles into words and back, and the functions that do it.
    pub(crate) doubles: bool,
    pub(crate) f64: bool,
    pub(crate) words: bool,
}

impl Uses {
    pub(crate) fn add(&mut self, helper: Helper) {
        self.helpers |= 1 << helper as u32;
    }

    pub(crate) fn has(&self, helper: Helper) -> bool {
        self.helpers & 1 << helper as u32 != 0
    }

    pub(crate) fn any(&self) -> bool {
        self.helpers != 0
    }
}

pub(crate) fn wide_name(op: WideOp) -> &'static str {
    match op {
        WideOp::DivU => "divu",
        WideOp::DivS => "divs",
        WideOp::Shl => "shl",
        WideOp::Shr => "shr",
        WideOp::Sar => "sar",
        WideOp::Rol => "rol",
        WideOp::Ror => "ror",
        WideOp::Deposit => "pdep",
        WideOp::Extract => "pext",
    }
}

pub(crate) fn tag_name(op: TagOp) -> &'static str {
    match op {
        TagOp::Check => "check",
        TagOp::Match => "matches",
        TagOp::Get => "get",
        TagOp::Set => "set",
        TagOp::Pick => "pick",
        TagOp::Step => "step",
        TagOp::Masked => "masked",
        TagOp::Mask => "mask",
    }
}

pub(crate) fn float_name(op: FloatOp) -> &'static str {
    match op {
        FloatOp::Add => "add",
        FloatOp::Sub => "sub",
        FloatOp::Mul => "mul",
        FloatOp::Div => "div",
        FloatOp::Min => "min",
        FloatOp::Max => "max",
        FloatOp::Sqrt => "sqrt",
        FloatOp::Compare => "compare",
        FloatOp::FromInt => "fromInt",
        FloatOp::Truncate => "truncate",
        FloatOp::Round => "round",
        FloatOp::Integral => "integral",
        FloatOp::Widen => "widen",
        FloatOp::Narrow => "narrow",
        FloatOp::Halve => "halve",
        FloatOp::Brain => "brain",
        FloatOp::BrainDot => "braindot",
        FloatOp::Fma => "fma",
        FloatOp::Recip => "rcp",
        FloatOp::RecipSqrt => "rsqrt",
    }
}

pub(crate) fn simd_name(op: SimdOp) -> &'static str {
    match op {
        SimdOp::Add => "add",
        SimdOp::Sub => "sub",
        SimdOp::AddS => "adds",
        SimdOp::SubS => "subs",
        SimdOp::AddU => "addu",
        SimdOp::SubU => "subu",
        SimdOp::MulLo => "mullo",
        SimdOp::MulHi => "mulhi",
        SimdOp::MulHiU => "mulhiu",
        SimdOp::MulHrs => "mulhrs",
        SimdOp::MulWide => "mulwide",
        SimdOp::MulWideS => "mulwides",
        SimdOp::MaddWd => "maddwd",
        SimdOp::MaddUbs => "maddubs",
        SimdOp::Eq => "eq",
        SimdOp::Gt => "gt",
        SimdOp::Min => "min",
        SimdOp::Max => "max",
        SimdOp::MinU => "minu",
        SimdOp::MaxU => "maxu",
        SimdOp::Abs => "abs",
        SimdOp::Sign => "sign",
        SimdOp::Avg => "avg",
        SimdOp::Sad => "sad",
        SimdOp::Shl => "shl",
        SimdOp::Shr => "shr",
        SimdOp::Sar => "sar",
        SimdOp::ShlV => "shlv",
        SimdOp::ShrV => "shrv",
        SimdOp::SarV => "sarv",
        SimdOp::ShlBytes => "shlbytes",
        SimdOp::ShrBytes => "shrbytes",
        SimdOp::PackS => "packs",
        SimdOp::PackU => "packu",
        SimdOp::UnpackLo => "unpacklo",
        SimdOp::UnpackHi => "unpackhi",
        SimdOp::ShuffleBytes => "shufflebytes",
        SimdOp::AlignRight => "alignright",
        SimdOp::ShuffleLow => "shufflelow",
        SimdOp::ShuffleHigh => "shufflehigh",
        SimdOp::HAdd => "hadd",
        SimdOp::HSub => "hsub",
        SimdOp::HAddS => "hadds",
        SimdOp::HSubS => "hsubs",
        SimdOp::MoveMask => "movemask",
        SimdOp::ExtendS => "extends",
        SimdOp::ExtendU => "extendu",
        SimdOp::Blend => "blend",
        SimdOp::BlendV => "blendv",
        SimdOp::PermuteV => "permutev",
        SimdOp::Permute8 => "permute8",
        SimdOp::Insert => "insert",
        SimdOp::Extract => "extract",
        SimdOp::Test => "test",
        SimdOp::MinPos => "minpos",
        SimdOp::MpSad => "mpsad",
        SimdOp::CmpStr => "cmpstr",
        SimdOp::AesEnc => "aesenc",
        SimdOp::AesEncLast => "aesenclast",
        SimdOp::AesDec => "aesdec",
        SimdOp::AesDecLast => "aesdeclast",
        SimdOp::AesImc => "aesimc",
        SimdOp::AesKeyGen => "aeskeygen",
        SimdOp::ClMul => "clmul",
        SimdOp::GfMul => "gfmul",
        SimdOp::GfAffine => "gfaffine",
        SimdOp::GfAffineInverse => "gfaffineinverse",
        SimdOp::Crc => "crc",
        SimdOp::AesMc => "aesmc",
        SimdOp::CrcIeee => "crcieee",
        SimdOp::Sha1C => "sha1c",
        SimdOp::Sha1P => "sha1p",
        SimdOp::Sha1M => "sha1m",
        SimdOp::Sha1Su1 => "sha1su1",
        SimdOp::Sha256H => "sha256h",
        SimdOp::Sha256H2 => "sha256h2",
        SimdOp::Sha256Su0 => "sha256su0",
        SimdOp::Sha256Su1 => "sha256su1",
        SimdOp::Sha512H => "sha512h",
        SimdOp::Sha512H2 => "sha512h2",
        SimdOp::Sha512Su0 => "sha512su0",
        SimdOp::Sha512Su1 => "sha512su1",
        SimdOp::Sm3PartW1 => "sm3partw1",
        SimdOp::Sm3PartW2 => "sm3partw2",
        SimdOp::Sm3Tt1A => "sm3tt1a",
        SimdOp::Sm3Tt1B => "sm3tt1b",
        SimdOp::Sm3Tt2A => "sm3tt2a",
        SimdOp::Sm3Tt2B => "sm3tt2b",
        SimdOp::Sm4E => "sm4e",
        SimdOp::Sm4EKey => "sm4ekey",
    }
}
