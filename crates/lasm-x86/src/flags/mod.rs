mod plan;
mod save;
mod test;

use lasm_ir::{Cond, Value};

pub use plan::{Plan, analyze};

const SLOTS: u16 = 96;

#[derive(Clone, Copy, PartialEq, Debug)]
pub enum Kind {
    // `carry` is false for `dec`, which leaves CF alone.
    Sub { carry: bool },
    Add { carry: bool },
    // The incoming carry is recovered from the low bits of `a`, `b` and `r`.
    Carried { sub: bool },
    Logic,
    // Only ZF and SF are modeled after a shift.
    Shift,
    // `r` holds the `FloatOp::Compare` code.
    Compare,
    // `r` holds `2 * ZF + CF`, and PF is clear.
    Test,
    // `r` holds CF, ZF, SF and OF in bits 0 to 3, and PF is clear.
    Bits,
    // `r` holds CF, ZF, SF, OF and PF in bits 0 to 4.
    Saved,
    Opaque,
}

fn producer(mnemonic: &str) -> Option<Kind> {
    if let Some(op) = crate::lower::string_op(mnemonic) {
        return matches!(op.name, "cmps" | "scas").then_some(Kind::Sub { carry: true });
    }
    if crate::x87::compares_to_flags(mnemonic) {
        return Some(Kind::Compare);
    }
    Some(match mnemonic {
        "cmp" | "sub" | "neg" | "cmpxchg" => Kind::Sub { carry: true },
        "dec" => Kind::Sub { carry: false },
        "add" | "xadd" => Kind::Add { carry: true },
        "adc" => Kind::Carried { sub: false },
        "sbb" => Kind::Carried { sub: true },
        "inc" => Kind::Add { carry: false },
        "and" | "or" | "xor" | "test" | "popcnt" => Kind::Logic,
        "shl" | "sal" | "shr" | "sar" => Kind::Shift,
        "ucomisd" | "comisd" | "ucomiss" | "comiss" | "vucomisd" | "vcomisd" | "vucomiss"
        | "vcomiss" | "vucomish" | "vcomish" => Kind::Compare,
        "ptest" | "vptest" | "vtestps" | "vtestpd" => Kind::Test,
        _ if crate::avx512::sets_flags(mnemonic) => Kind::Test,
        "pcmpestri" | "pcmpestrm" | "pcmpistri" | "pcmpistrm" | "vpcmpestri" | "vpcmpestrm"
        | "vpcmpistri" | "vpcmpistrm" => Kind::Bits,
        "imul" | "mul" | "div" | "idiv" | "rol" | "ror" | "bt" | "bts" | "btr" | "btc" | "bsr"
        | "bsf" | "rep bsf" | "tzcnt" | "rep bsr" | "lzcnt" | "andn" | "blsi" | "blsmsk"
        | "blsr" | "bextr" | "bzhi" | "shld" | "shrd" | "adcx" | "adox" | "rcl" | "rcr"
        | "cmpxchg8b" | "cmpxchg16b" | "stc" | "clc" | "cmc" | "sahf" | "popf" | "popfq"
        | "rdrand" | "rdseed" => Kind::Opaque,
        _ => return None,
    })
}

pub fn condition(mnemonic: &str) -> Option<&str> {
    if let Some(cond) = mnemonic.strip_prefix("fcmov") {
        return match cond {
            "b" | "e" | "be" | "nb" | "ne" | "nbe" => Some(cond),
            "u" => Some("p"),
            "nu" => Some("np"),
            _ => None,
        };
    }
    ["j", "set", "cmov"]
        .iter()
        .find_map(|prefix| mnemonic.strip_prefix(prefix))
        .filter(|cond| !matches!(*cond, "mp" | "rcxz" | "ecxz"))
}

fn reads_flags(mnemonic: &str) -> bool {
    condition(mnemonic).is_some()
        || reads_every_flag(mnemonic)
        || loops_on_zero(mnemonic)
        || matches!(
            mnemonic,
            "adc" | "sbb" | "adcx" | "adox" | "rcl" | "rcr" | "cmc"
        )
}

pub(crate) fn reads_every_flag(mnemonic: &str) -> bool {
    matches!(mnemonic, "lahf" | "pushf" | "pushfq")
}

fn loops_on_zero(mnemonic: &str) -> bool {
    matches!(mnemonic, "loope" | "loopz" | "loopne" | "loopnz")
}

pub struct Flags {
    pub kind: Kind,
    pub mnemonic: String,
    pub size: u8,
    pub a: Vec<Value>,
    pub b: Vec<Value>,
    pub r: Vec<Value>,
}

#[derive(Clone, Copy)]
pub struct Test {
    pub cond: Cond,
    pub a: Value,
    pub b: Value,
}

fn negate(cond: Cond) -> Cond {
    match cond {
        Cond::Eq => Cond::Ne,
        Cond::Ne => Cond::Eq,
        Cond::Lt => Cond::Ge,
        Cond::Ge => Cond::Lt,
        Cond::Gt => Cond::Le,
        Cond::Le => Cond::Gt,
        Cond::Ltu => Cond::Geu,
        Cond::Geu => Cond::Ltu,
        Cond::Gtu => Cond::Leu,
        Cond::Leu => Cond::Gtu,
    }
}

impl Test {
    fn not(self) -> Test {
        Test {
            cond: negate(self.cond),
            ..self
        }
    }

    fn always(value: bool) -> Test {
        let cond = if value { Cond::Eq } else { Cond::Ne };
        Test {
            cond,
            a: Value::Imm(0),
            b: Value::Imm(0),
        }
    }
}

pub fn kind_of(mnemonic: &str) -> Kind {
    producer(mnemonic).unwrap_or(Kind::Opaque)
}
