use super::parser::Operand;

/// A plain-words note on what an instruction does, for listings; none yet for AArch64.
pub(crate) fn describe(_mnemonic: &str, _operands: &[Operand]) -> Option<String> {
    None
}
