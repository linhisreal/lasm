/// An ARM condition code, as `b.cond`, `csel` and the A32 suffixes name it.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub(crate) enum Cond {
    Eq,
    Ne,
    Hs,
    Lo,
    Mi,
    Pl,
    Vs,
    Vc,
    Hi,
    Ls,
    Ge,
    Lt,
    Gt,
    Le,
    Al,
}

impl Cond {
    pub(crate) fn parse(name: &str) -> Option<Cond> {
        Some(match name {
            "eq" => Cond::Eq,
            "ne" => Cond::Ne,
            "hs" | "cs" => Cond::Hs,
            "lo" | "cc" => Cond::Lo,
            "mi" => Cond::Mi,
            "pl" => Cond::Pl,
            "vs" => Cond::Vs,
            "vc" => Cond::Vc,
            "hi" => Cond::Hi,
            "ls" => Cond::Ls,
            "ge" => Cond::Ge,
            "lt" => Cond::Lt,
            "gt" => Cond::Gt,
            "le" => Cond::Le,
            "al" | "nv" => Cond::Al,
            _ => return None,
        })
    }

    /// As `parse`, with the names SVE gives the conditions a predicate leaves.
    pub(crate) fn named(name: &str) -> Option<Cond> {
        Some(match name {
            "none" => Cond::Eq,
            "any" => Cond::Ne,
            "nlast" => Cond::Hs,
            "last" => Cond::Lo,
            "first" => Cond::Mi,
            "nfrst" => Cond::Pl,
            "pmore" => Cond::Hi,
            "plast" => Cond::Ls,
            "tcont" => Cond::Ge,
            "tstop" => Cond::Lt,
            _ => return Cond::parse(name),
        })
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn aliases() {
        assert_eq!(Cond::parse("cs"), Some(Cond::Hs));
        assert_eq!(Cond::parse("cc"), Some(Cond::Lo));
        assert_eq!(Cond::parse("nv"), Some(Cond::Al));
        assert_eq!(Cond::parse("xx"), None);
        assert_eq!(Cond::parse("first"), None);
        assert_eq!(Cond::named("first"), Some(Cond::Mi));
    }
}
