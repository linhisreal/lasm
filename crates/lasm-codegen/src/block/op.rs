use lasm_ir::{BinOp, Op, Reg, SimdOp, TagOp, Value, WideOp};

use super::wrap_if;
use crate::branch::left;
use crate::emitter::Emitter;
use crate::{addr, escape};

fn read_name(size: u8, signed: bool) -> &'static str {
    match (size, signed) {
        (1, false) => "readu8",
        (1, true) => "readi8",
        (2, false) => "readu16",
        (2, true) => "readi16",
        _ => "readu32",
    }
}

fn write_name(size: u8) -> (&'static str, Option<u32>) {
    match size {
        1 => ("writeu8", Some(0xFF)),
        2 => ("writeu16", Some(0xFFFF)),
        _ => ("writeu32", None),
    }
}

impl Emitter {
    // jalr clears bit 0 of the target, so `jalr x0, 1(t0)` lands on t0.
    pub(crate) fn jump_target(&mut self, base: Reg, offset: i32) -> String {
        let base = self.reg(base);
        let sum = match offset {
            // With rewrites the low bit says what kind of code is there, for the runtime.
            0 if self.whole_targets => return base,
            0 => base,
            o if o < 0 => format!("{base} - {}", o.unsigned_abs()),
            o => format!("{base} + {o}"),
        };
        format!("bit32.band({sum}, 4294967294) :: number")
    }

    pub(crate) fn op(&mut self, o: &Op) -> String {
        match *o {
            Op::Mov { dst, src } => {
                let dst = self.dst(dst);
                format!("{dst} = {}", self.value(src))
            }
            Op::Bin {
                op: op @ (BinOp::Mulh | BinOp::Mulhu | BinOp::Mulhsu),
                dst,
                a,
                b,
            } => self.mul_high(op, dst, a, b),
            Op::Bin {
                op: BinOp::Mul,
                dst,
                a,
                b,
            } if !matches!((a, b), (_, Value::Imm(c)) | (Value::Imm(c), _) if c < 1 << 21) => {
                let dst = self.dst(dst);
                let line = match (a, b) {
                    (other, Value::Imm(c)) | (Value::Imm(c), other) => {
                        let (x, low, high) = (self.value(other), c % 65536, c / 65536);
                        if low == 0 {
                            format!("{dst} = {x} * {high} % 65536 * 65536")
                        } else {
                            format!(
                                "{dst} = bit32.bor({x} * {low} + {x} * {high} % 65536 * 65536, 0)"
                            )
                        }
                    }
                    _ => {
                        let (x, y) = (self.value(a), self.value(b));
                        format!(
                            "{dst} = bit32.bor({x} % 65536 * {y} + {x} // 65536 * {y} % 65536 * 65536, 0)"
                        )
                    }
                };
                if 16 + line.len() <= self.limit {
                    return line;
                }
                if matches!((a, b), (Value::Imm(_), _) | (_, Value::Imm(_))) {
                    return format!("{dst} = {}", self.int32("mul", a, b));
                }
                let (x, y) = (self.value(a), self.value(b));
                let (declare, name) = match dst.strip_prefix("local ") {
                    Some("_") => return String::new(),
                    Some(name) => (format!("local {name}: number\n\t\t\t\t"), name),
                    None => (String::new(), dst.as_str()),
                };
                format!(
                    "{declare}do\n\t\t\t\t\tlocal high = {x} // 65536 * {y} % 65536\n\t\t\t\t\t\
                     {name} = bit32.bor({x} % 65536 * {y} + high * 65536, 0)\n\t\t\t\tend"
                )
            }
            Op::Bin { op, dst, a, b } => {
                let dst = self.dst(dst);
                wrap_if(format!("{dst} = {}", self.bin(op, a, b)), self.limit)
            }
            Op::Load {
                dst,
                base,
                offset,
                size,
                signed,
            } => {
                let n = dst.0 as usize;
                if self.temp[n] && !self.read[n] {
                    let at = self.address(base, offset, size, self.store_ahead);
                    let checks = at.starts_with("at(") || at.starts_with("atStore(");
                    return if checks { at } else { String::new() };
                }
                self.uses.mem = true;
                let load = format!(
                    "buffer.{}(m, {}) :: number",
                    read_name(size, signed),
                    self.address(base, offset, size, self.store_ahead)
                );
                let dst = self.dst(dst);
                if signed {
                    let line = format!("{dst} = bit32.bor({load}, 0)");
                    if 16 + line.len() <= self.limit {
                        line
                    } else {
                        format!("{dst} =\n\t\t\t\t\tbit32.bor({load}, 0)")
                    }
                } else {
                    format!("{dst} = {load}")
                }
            }
            Op::Store {
                src,
                base,
                offset,
                size,
            } => {
                self.uses.mem = true;
                let (write, mask) = write_name(size);
                // buffer.writeu8 and writeu16 keep only the low bits themselves.
                let v = match (src, mask) {
                    (Value::Imm(i), Some(mask)) => (i & mask).to_string(),
                    _ => self.value(src),
                };
                format!(
                    "buffer.{write}(m, {}, {v})",
                    self.address(base, offset, size, true)
                )
            }
            Op::LoadIf {
                when,
                dst,
                base,
                offset,
                size,
                signed,
            } => {
                self.uses.mem = true;
                let checked = self.checked.len();
                let load = format!("buffer.{}(m, {})", read_name(size, signed), {
                    self.address(base, offset, size, false)
                });
                // The check runs only where the load does.
                self.checked.truncate(checked);
                let load = if signed {
                    format!("bit32.bor({load}, 0)")
                } else {
                    load
                };
                let when = left(self.value(when));
                let dst = self.dst(dst);
                wrap_if(
                    format!("{dst} = if {when} ~= 0 then {load} else 0"),
                    self.limit,
                )
            }
            Op::StoreIf {
                when,
                src,
                base,
                offset,
                size,
            } => {
                self.uses.mem = true;
                let (write, mask) = write_name(size);
                let v = match (src, mask) {
                    (Value::Imm(i), Some(mask)) => (i & mask).to_string(),
                    _ => self.value(src),
                };
                let checked = self.checked.len();
                let at = self.address(base, offset, size, true);
                self.checked.truncate(checked);
                let when = left(self.value(when));
                format!("if {when} ~= 0 then\n\t\t\t\t\tbuffer.{write}(m, {at}, {v})\n\t\t\t\tend")
            }
            Op::Probe {
                dst,
                base,
                offset,
                size,
            } => {
                self.uses.span = true;
                let base = self.reg(base);
                let dst = self.dst(dst);
                format!("{dst} = if span({base}, {offset}, {size}) then 1 else 0")
            }
            Op::Syscall {
                ref reads,
                ref writes,
            }
            | Op::Interpret {
                ref reads,
                ref writes,
                ..
            } => {
                let mut lines = Vec::new();
                for r in reads.iter().filter(|r| self.local[r.0 as usize]) {
                    self.uses.regs = true;
                    lines.push(format!("r[{}] = {}", r.0, self.names[r.0 as usize]));
                }
                if let Op::Interpret { code, .. } = *o {
                    self.uses.step = true;
                    lines.push(format!("step({code:#010x})"));
                } else {
                    self.uses.sys = true;
                    lines.push("if not sys() then\n\t\t\t\t\treturn nil\n\t\t\t\tend".to_string());
                }
                for r in writes.iter().filter(|r| self.local[r.0 as usize]) {
                    lines.push(format!("{} = r[{}]", self.names[r.0 as usize], r.0));
                }
                lines.join("\n\t\t\t\t")
            }
            Op::Set { dst, cond, a, b } => {
                let test = self.cond(cond, a, b);
                wrap_if(
                    format!("{} = if {test} then 1 else 0", self.dst(dst)),
                    self.limit,
                )
            }
            Op::Select {
                dst,
                cond,
                a,
                b,
                then,
                otherwise,
            } => {
                let test = self.cond(cond, a, b);
                let (then, otherwise) = (self.value(then), self.value(otherwise));
                let line = format!("{} = if {test} then {then} else {otherwise}", self.dst(dst));
                wrap_if(line, self.limit)
            }
            Op::Wide {
                op,
                ref dst,
                ref args,
            } => {
                self.uses.int64 = true;
                let name = match op {
                    WideOp::DivU => "divu",
                    WideOp::DivS => "divs",
                    WideOp::Shl => "shl",
                    WideOp::Shr => "shr",
                    WideOp::Sar => "sar",
                    WideOp::Rol => "rol",
                    WideOp::Ror => "ror",
                    WideOp::Deposit => "pdep",
                    WideOp::Extract => "pext",
                };
                self.call(dst, &format!("i64.{name}"), args)
            }
            Op::Float {
                op,
                bits,
                ref dst,
                ref args,
            } => {
                self.uses.float = true;
                let name = self.float_name(op);
                self.call(dst, &format!("fp.{name}{bits}"), args)
            }
            Op::Simd {
                op,
                bits,
                ref dst,
                ref args,
            } => {
                self.uses.simd = true;
                let name = match op {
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
                };
                self.call(dst, &format!("simd.{name}{bits}"), args)
            }
            Op::Tag {
                op,
                ref dst,
                ref args,
            } => {
                self.uses.tags = true;
                let name = match op {
                    TagOp::Check => "check",
                    TagOp::Match => "matches",
                    TagOp::Get => "get",
                    TagOp::Set => "set",
                    TagOp::Pick => "pick",
                    TagOp::Step => "step",
                    TagOp::Masked => "masked",
                    TagOp::Mask => "mask",
                };
                self.effect(dst, &format!("tags.{name}"), args)
            }
            Op::Guard {
                name,
                ref dst,
                ref args,
            } => {
                self.uses.guards = true;
                self.effect(dst, &format!("guards.{name}"), args)
            }
            Op::Extended {
                name,
                ref dst,
                ref args,
            } => {
                self.uses.extended = true;
                self.effect(dst, &format!("x87.{name}"), args)
            }
            Op::Vector {
                ref name,
                ref dst,
                ref args,
            } => {
                self.uses.vector = true;
                self.effect(dst, &format!("vec.{name}"), args)
            }
            Op::Pointer { ref name, args } => {
                self.uses.pointer = true;
                let clear = |v: &Value| matches!(v, Value::Imm(0 | u32::MAX));
                let far = |v: &Value| matches!(v, Value::Imm(_)) && !clear(v);
                let high = [args[1], args[3]];
                let args = args.map(|v| self.value(v)).join(", ");
                if high.iter().any(far) || high[0] == Value::Imm(u32::MAX) {
                    return format!("pointer({args}, \"{name}\")");
                }
                let tests: Vec<String> = (high.into_iter().filter(|v| !clear(v)))
                    .map(|v| format!("{} ~= 0", left(self.value(v))))
                    .collect();
                format!(
                    "if {} then\n\t\t\t\t\tpointer({args}, \"{name}\")\n\t\t\t\tend",
                    tests.join(" or ")
                )
            }
            Op::Require {
                value,
                mask,
                is,
                ref message,
            } => {
                let message = escape(format!("lasm: {message}").as_bytes());
                format!(
                    "if bit32.band({}, {mask}) ~= {is} then\n\t\t\t\t\terror(\"{message}\", 0)\n\t\t\t\tend",
                    self.value(value)
                )
            }
            Op::Clock { ref dst } => {
                self.uses.clock = true;
                self.call(dst, "clock", &[])
            }
            Op::Random { ref dst } => {
                self.uses.random = true;
                self.call(dst, "random", &[])
            }
            Op::Trap(ref message) => {
                let message = escape(format!("lasm: {message}").as_bytes());
                format!("error(\"{message}\", 0)")
            }
            Op::Exit { cond, a, b, target } => {
                let test = self.cond(cond, a, b);
                let line = self.if_line(&test);
                format!("{line}\n\t\t\t\t\treturn {}\n\t\t\t\tend", addr(target))
            }
            Op::Source(_) => String::new(),
        }
    }
}
