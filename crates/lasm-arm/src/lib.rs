//! ARM frontends: `a64` compiles AArch64 and `a32` AArch32, on a shared parser and lowering.

pub mod a32;
pub mod a64;
mod common;
mod disasm;
mod encode;
#[cfg(test)]
mod interp;
mod reads;
mod rewrites;
