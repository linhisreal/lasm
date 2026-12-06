use lasm_ir::{BinOp, Op, Reg, Value};

use super::wrap_if;
use crate::branch::left;
use crate::emitter::Emitter;
use crate::names::{Helper, float_name, simd_name, tag_name, wide_name};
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

fn write_name(size: u8) -> &'static str {
    match size {
        1 => "writeu8",
        2 => "writeu16",
        _ => "writeu32",
    }
}

fn error(message: &str) -> String {
    let message = escape(format!("lasm: {message}").as_bytes());
    format!("error(\"{message}\", 0)")
}

impl Emitter {
    pub(crate) fn jump_target(&mut self, base: Reg, offset: i32) -> String {
        // jalr clears bit 0 of the target, so `jalr x0, 1(t0)` lands on t0.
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
            Op::Bin { op, dst, a, b } => self.binary(op, dst, a, b),
            Op::Load {
                dst,
                base,
                offset,
                size,
                signed,
            } => self.load(dst, base, offset, size, signed),
            Op::Store {
                src,
                base,
                offset,
                size,
            } => {
                self.uses.mem = true;
                let (write, value) = (write_name(size), self.stored(src, size));
                let at = self.address(base, offset, size, true);
                format!("buffer.{write}(m, {at}, {value})")
            }
            Op::LoadIf {
                when,
                dst,
                base,
                offset,
                size,
                signed,
            } => {
                let at = self.address_if(base, offset, size, false);
                let mut load = format!("buffer.{}(m, {at})", read_name(size, signed));
                if signed {
                    load = format!("bit32.bor({load}, 0)");
                }
                let when = left(self.value(when));
                let dst = self.dst(dst);
                let line = format!("{dst} = if {when} ~= 0 then {load} else 0");
                wrap_if(line, self.limit)
            }
            Op::StoreIf {
                when,
                src,
                base,
                offset,
                size,
            } => {
                let (write, value) = (write_name(size), self.stored(src, size));
                let at = self.address_if(base, offset, size, true);
                let when = left(self.value(when));
                only_if(
                    &format!("{when} ~= 0"),
                    &format!("buffer.{write}(m, {at}, {value})"),
                )
            }
            Op::Probe {
                dst,
                base,
                offset,
                size,
            } => {
                self.uses.add(Helper::Span);
                let base = self.reg(base);
                let dst = self.dst(dst);
                format!("{dst} = if span({base}, {offset}, {size}) then 1 else 0")
            }
            Op::Syscall {
                ref reads,
                ref writes,
            } => {
                self.uses.sys = true;
                let call = "if not sys() then\n\t\t\t\t\treturn nil\n\t\t\t\tend";
                self.synced(call, reads, writes)
            }
            Op::Interpret {
                code,
                ref reads,
                ref writes,
            } => {
                self.uses.add(Helper::Step);
                self.synced(&format!("step({code:#010x})"), reads, writes)
            }
            Op::Set { dst, cond, a, b } => {
                let test = self.cond(cond, a, b);
                let line = format!("{} = if {test} then 1 else 0", self.dst(dst));
                wrap_if(line, self.limit)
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
                self.uses.add(Helper::Int64);
                self.call(dst, &format!("i64.{}", wide_name(op)), args)
            }
            Op::Float {
                op,
                bits,
                ref dst,
                ref args,
            } => {
                self.uses.add(Helper::Float);
                self.call(dst, &format!("fp.{}{bits}", float_name(op)), args)
            }
            Op::Simd {
                op,
                bits,
                ref dst,
                ref args,
            } => {
                self.uses.add(Helper::Simd);
                self.call(dst, &format!("simd.{}{bits}", simd_name(op)), args)
            }
            Op::Tag {
                op,
                ref dst,
                ref args,
            } => {
                self.uses.add(Helper::Tags);
                self.effect(dst, &format!("tags.{}", tag_name(op)), args)
            }
            Op::Guard {
                name,
                ref dst,
                ref args,
            } => {
                self.uses.add(Helper::Guards);
                self.effect(dst, &format!("guards.{name}"), args)
            }
            Op::Extended {
                name,
                ref dst,
                ref args,
            } => {
                self.uses.add(Helper::Extended);
                self.effect(dst, &format!("x87.{name}"), args)
            }
            Op::Vector {
                ref name,
                ref dst,
                ref args,
            } => {
                self.uses.add(Helper::Vector);
                self.effect(dst, &format!("vec.{name}"), args)
            }
            Op::Pointer { ref name, args } => self.pointer(name, args),
            Op::Require {
                value,
                mask,
                is,
                ref message,
            } => {
                let test = format!("bit32.band({}, {mask}) ~= {is}", self.value(value));
                let line = error(message);
                if 20 + line.len() <= self.limit {
                    only_if(&test, &line)
                } else {
                    let line =
                        format!("error(\n\t\t\t\t\t\t\"{message}\",\n\t\t\t\t\t\t0\n\t\t\t\t\t)");
                    only_if(&test, &line)
                }
            }
            Op::Clock { ref dst } => {
                self.uses.add(Helper::Clock);
                self.call(dst, "clock", &[])
            }
            Op::Random { ref dst } => {
                self.uses.add(Helper::Random);
                self.call(dst, "random", &[])
            }
            Op::Trap(ref message) => error(message),
            Op::Exit { cond, a, b, target } => {
                let test = self.cond(cond, a, b);
                let line = self.if_line(&test);
                format!("{line}\n\t\t\t\t\treturn {}\n\t\t\t\tend", addr(target))
            }
            Op::Source(_) => String::new(),
        }
    }

    fn binary(&mut self, op: BinOp, dst: Reg, a: Value, b: Value) -> String {
        let small = |v| matches!(v, Value::Imm(c) if c < 1 << 21);
        match op {
            BinOp::Mulh | BinOp::Mulhu | BinOp::Mulhsu => self.mul_high(op, dst, a, b),
            BinOp::Mul if !small(a) && !small(b) => self.multiply(dst, a, b),
            _ => {
                let dst = self.dst(dst);
                wrap_if(format!("{dst} = {}", self.bin(op, a, b)), self.limit)
            }
        }
    }

    fn multiply(&mut self, dst: Reg, a: Value, b: Value) -> String {
        // The whole product may pass 2^53, so it is put together from 16-bit halves.
        let dst = self.dst(dst);
        let constant = match (a, b) {
            (other, Value::Imm(c)) | (Value::Imm(c), other) => Some((other, c)),
            _ => None,
        };
        let line = match constant {
            Some((other, c)) => {
                let (x, low, high) = (self.value(other), c % 65536, c / 65536);
                if low == 0 {
                    format!("{dst} = {x} * {high} % 65536 * 65536")
                } else {
                    format!("{dst} = bit32.bor({x} * {low} + {x} * {high} % 65536 * 65536, 0)")
                }
            }
            None => {
                let (x, y) = (self.value(a), self.value(b));
                format!(
                    "{dst} = bit32.bor({x} % 65536 * {y} + {x} // 65536 * {y} % 65536 * 65536, 0)"
                )
            }
        };
        if 16 + line.len() <= self.limit {
            return line;
        }
        if constant.is_some() {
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

    fn load(&mut self, dst: Reg, base: Reg, offset: i32, size: u8, signed: bool) -> String {
        let n = dst.0 as usize;
        let at = self.address(base, offset, size, self.store_ahead);
        // A load nobody reads still traps where the address is bad.
        if self.temp[n] && !self.read[n] {
            let checks = at.starts_with("at(") || at.starts_with("atStore(");
            return if checks { at } else { String::new() };
        }
        self.uses.mem = true;
        let load = format!("buffer.{}(m, {at}) :: number", read_name(size, signed));
        let dst = self.dst(dst);
        if !signed {
            return format!("{dst} = {load}");
        }
        let line = format!("{dst} = bit32.bor({load}, 0)");
        if 16 + line.len() <= self.limit {
            line
        } else {
            format!("{dst} =\n\t\t\t\t\tbit32.bor({load}, 0)")
        }
    }

    fn stored(&mut self, src: Value, size: u8) -> String {
        // `buffer.writeu8` and `writeu16` keep only the low bits themselves.
        match (src, size) {
            (Value::Imm(i), 1) => (i & 0xFF).to_string(),
            (Value::Imm(i), 2) => (i & 0xFFFF).to_string(),
            _ => self.value(src),
        }
    }

    fn address_if(&mut self, base: Reg, offset: i32, size: u8, store: bool) -> String {
        // The check of an access that may not happen says nothing about later ones.
        self.uses.mem = true;
        let checked = self.checked.len();
        let at = self.address(base, offset, size, store);
        self.checked.truncate(checked);
        at
    }

    fn synced(&mut self, call: &str, reads: &[Reg], writes: &[Reg]) -> String {
        let mut lines = Vec::new();
        for r in reads.iter().filter(|r| self.local[r.0 as usize]) {
            self.uses.regs = true;
            lines.push(format!("r[{}] = {}", r.0, self.names[r.0 as usize]));
        }
        lines.push(call.to_string());
        for r in writes.iter().filter(|r| self.local[r.0 as usize]) {
            lines.push(format!("{} = r[{}]", self.names[r.0 as usize], r.0));
        }
        lines.join("\n\t\t\t\t")
    }

    fn pointer(&mut self, name: &str, args: [Value; 5]) -> String {
        // Only addresses whose upper word isn't 0 need the runtime.
        self.uses.add(Helper::Pointer);
        let clear = |v: &Value| matches!(v, Value::Imm(0 | u32::MAX));
        let far = |v: &Value| matches!(v, Value::Imm(_)) && !clear(v);
        let high = [args[1], args[3]];
        let args = args.map(|v| self.value(v)).join(", ");
        let call = format!("pointer({args}, \"{name}\")");
        if high.iter().any(far) || high[0] == Value::Imm(u32::MAX) {
            return call;
        }
        let tests: Vec<String> = (high.into_iter().filter(|v| !clear(v)))
            .map(|v| format!("{} ~= 0", left(self.value(v))))
            .collect();
        only_if(&tests.join(" or "), &call)
    }
}

fn only_if(test: &str, line: &str) -> String {
    format!("if {test} then\n\t\t\t\t\t{line}\n\t\t\t\tend")
}
