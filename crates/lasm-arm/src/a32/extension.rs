//! The optional extensions of Armv8's A32: the same operations as A64's under other names.

use lasm_ir::{BinOp, Diagnostic, Reg, Value};

use super::decode::Decoded;
use super::neon::{arranged, element};
use super::vfp::{FPSCR, WRITTEN};
use crate::a64::lower::ops::Lowerer;
use crate::a64::parser::{Form, Operand, Vreg};

type Result<T> = std::result::Result<T, Diagnostic>;

pub(crate) const BASES: &[&str] = &[
    "crc32b",
    "crc32h",
    "crc32w",
    "crc32cb",
    "crc32ch",
    "crc32cw",
    "aese",
    "aesd",
    "aesmc",
    "aesimc",
    "sha1c",
    "sha1p",
    "sha1m",
    "sha1h",
    "sha1su0",
    "sha1su1",
    "sha256h",
    "sha256h2",
    "sha256su0",
    "sha256su1",
    "vdot",
    "vmmla",
    "vfmab",
    "vfmat",
    "vsdot",
    "vudot",
    "vusdot",
    "vsudot",
    "vsmmla",
    "vummla",
    "vusmmla",
    "vcmla",
    "vcadd",
    "vjcvt",
];

impl Lowerer<'_> {
    pub(crate) fn a32_extension(&mut self, d: &Decoded, ops: &[Operand]) -> Result<()> {
        let base = d.base;
        if base.starts_with("crc") {
            self.general_extension(base, ops)?;
            return Ok(());
        }
        if base == "vjcvt" {
            self.count(ops, &[2])?;
            let (Some(Operand::Vector(to)), Some(Operand::Vector(from))) =
                (ops.first(), ops.get(1))
            else {
                return Err(self.error("expected an `s` and a `d` register"));
            };
            let x = self.read_vector(*from);
            if x.len() != 2 || to.bytes() != 4 {
                return Err(self.error("expected an `s` and a `d` register"));
            }
            let (r, exact) = self.convert_js(&x);
            self.write_vector(*to, &[r]);
            let z = self.bin(BinOp::Sll, exact, Value::Imm(2));
            let flags = self.bin(BinOp::Add, z, Value::Imm(WRITTEN));
            self.mov(Reg(FPSCR), flags);
            return Ok(());
        }
        let brain = matches!(base, "vdot" | "vmmla" | "vfmab" | "vfmat");
        if brain && !self.mnemonic().ends_with(".bf16") {
            return Err(self.error(format!("expected `{base}.bf16`")));
        }
        let half = self.mnemonic().ends_with(".f16");
        // The sizes of the result's lanes and of the sources'.
        let (to, from) = match base {
            "vcmla" | "vcadd" if half => (2, 2),
            _ if brain => (4, 2),
            "vsdot" | "vudot" | "vusdot" | "vsudot" | "vsmmla" | "vummla" | "vusmmla" => (4, 1),
            _ => (4, 4),
        };
        let mut full = None;
        let mut renamed = Vec::new();
        for (i, op) in ops.iter().enumerate() {
            renamed.push(match op {
                Operand::Vector(v) => {
                    let whole = *full.get_or_insert(v.bytes());
                    let v = arranged(*v, if i == 0 { to } else { from })
                        .filter(|_| v.bytes() == whole)
                        .ok_or_else(|| self.error_at(i, "the register has the wrong size"))?;
                    Operand::Vector(v)
                }
                // An index counts groups of four bytes, or complex numbers.
                Operand::Lane(v, index) => {
                    let size = match base {
                        "vfmab" | "vfmat" => 2,
                        _ if from == 1 => 4,
                        _ => 2 * from,
                    };
                    let picked = element(*v, size, *index)
                        .ok_or_else(|| self.error_at(i, "the lane is past the register"))?;
                    let form = match picked.form {
                        Form::Element(8, at) => Form::Element(4, at),
                        Form::Element(_, at) if from == 2 && !brain => Form::Element(2, at),
                        form => form,
                    };
                    Operand::Vector(Vreg { form, ..picked })
                }
                other => other.clone(),
            });
        }
        let quad = !matches!(
            base,
            "vdot" | "vsdot" | "vudot" | "vusdot" | "vsudot" | "vcmla" | "vcadd"
        );
        if quad && full != Some(16) {
            return Err(self.error("expected `q` registers"));
        }
        let name = match base {
            "vcmla" | "vcadd" => format!("f{}", &base[1..]),
            "vdot" | "vmmla" => format!("bf{}", &base[1..]),
            "vfmab" => "bfmlalb".into(),
            "vfmat" => "bfmlalt".into(),
            _ => base.trim_start_matches('v').to_string(),
        };
        self.a32_mode(|s| s.extension(&name, &renamed))?;
        Ok(())
    }
}
