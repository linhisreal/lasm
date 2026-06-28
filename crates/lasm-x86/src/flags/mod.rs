mod plan;
mod save;
mod test;

use lasm_ir::{Cond, Value};

pub use plan::analyze;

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
    Some(match mnemonic {
        "cmp" | "sub" | "neg" => Kind::Sub { carry: true },
        "dec" => Kind::Sub { carry: false },
        "add" => Kind::Add { carry: true },
        "adc" => Kind::Carried { sub: false },
        "sbb" => Kind::Carried { sub: true },
        "inc" => Kind::Add { carry: false },
        "and" | "or" | "xor" | "test" | "popcnt" => Kind::Logic,
        "shl" | "sal" | "shr" | "sar" => Kind::Shift,
        "ucomisd" | "comisd" | "ucomiss" | "comiss" | "vucomisd" | "vcomisd" | "vucomiss"
        | "vcomiss" => Kind::Compare,
        "ptest" | "vptest" | "vtestps" | "vtestpd" => Kind::Test,
        "pcmpestri" | "pcmpestrm" | "pcmpistri" | "pcmpistrm" | "vpcmpestri" | "vpcmpestrm"
        | "vpcmpistri" | "vpcmpistrm" => Kind::Bits,
        "imul" | "mul" | "div" | "idiv" | "rol" | "ror" | "bt" | "bts" | "btr" | "btc" | "bsr"
        | "bsf" | "rep bsf" | "tzcnt" | "rep bsr" | "lzcnt" | "andn" | "blsi" | "blsmsk"
        | "blsr" | "bextr" | "bzhi" | "shld" | "shrd" | "adcx" | "adox" => Kind::Opaque,
        _ => return None,
    })
}

pub fn condition(mnemonic: &str) -> Option<&str> {
    ["j", "set", "cmov"]
        .iter()
        .find_map(|prefix| mnemonic.strip_prefix(prefix))
        .filter(|cond| *cond != "mp")
}

fn reads_flags(mnemonic: &str) -> bool {
    condition(mnemonic).is_some() || matches!(mnemonic, "adc" | "sbb" | "adcx" | "adox")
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
