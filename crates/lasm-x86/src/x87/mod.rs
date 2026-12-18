mod mmx;

use lasm_ir::{Diagnostic, Op, Reg, Value};

use crate::flags;
use crate::lower::{Instr, Lowerer, MXCSR};
use crate::parser::{Mem, Operand, RegRef};

/// Where the parser puts `st(0)` and `mm0`; neither is a slot, since the runtime keeps them.
pub(crate) const ST: u16 = 1000;
pub(crate) const MM: u16 = 1010;

// Each of these is one call that takes and gives nothing.
const PLAIN: [(&str, &str, &[u32]); 32] = [
    ("fld1", "ldconst", &[0]),
    ("fldl2t", "ldconst", &[1]),
    ("fldl2e", "ldconst", &[2]),
    ("fldpi", "ldconst", &[3]),
    ("fldlg2", "ldconst", &[4]),
    ("fldln2", "ldconst", &[5]),
    ("fldz", "ldconst", &[6]),
    ("fchs", "negate", &[]),
    ("fabs", "abs", &[]),
    ("fsqrt", "sqrt", &[]),
    ("frndint", "integral", &[]),
    ("ftst", "test", &[]),
    ("fxam", "examine", &[]),
    ("fsin", "sin", &[]),
    ("fcos", "cos", &[]),
    ("fsincos", "sincos", &[]),
    ("fptan", "tan", &[]),
    ("fpatan", "atan", &[]),
    ("fyl2x", "log2", &[]),
    ("fyl2xp1", "log2p1", &[]),
    ("f2xm1", "exp2m1", &[]),
    ("fscale", "scale", &[]),
    ("fprem", "prem", &[]),
    ("fprem1", "prem1", &[]),
    ("fxtract", "extract", &[]),
    ("fwait", "wait", &[]),
    ("wait", "wait", &[]),
    ("fnclex", "clear", &[]),
    ("fninit", "init", &[]),
    ("fincstp", "step", &[1]),
    ("fdecstp", "step", &[7]),
    ("fnop", "wait", &[]),
];

const OTHERS: [&str; 45] = [
    "fld",
    "fst",
    "fstp",
    "fild",
    "fist",
    "fistp",
    "fisttp",
    "fbld",
    "fbstp",
    "fadd",
    "faddp",
    "fiadd",
    "fmul",
    "fmulp",
    "fimul",
    "fsub",
    "fsubp",
    "fisub",
    "fsubr",
    "fsubrp",
    "fisubr",
    "fdiv",
    "fdivp",
    "fidiv",
    "fdivr",
    "fdivrp",
    "fidivr",
    "fcom",
    "fcomp",
    "fcompp",
    "fucom",
    "fucomp",
    "fucompp",
    "ficom",
    "ficomp",
    "fxch",
    "ffree",
    "ffreep",
    "fclex",
    "finit",
    "fxsave",
    "fxrstor",
    "fxsave64",
    "fxrstor64",
    "emms",
];

// `fnstenvs` and its kind keep the environment in 14 bytes, as 16-bit code does.
const SHORT: [&str; 6] = [
    "fnstenvs", "fstenvs", "fldenvs", "fnsaves", "fsaves", "frstors",
];

pub(crate) fn is_short(name: &str) -> bool {
    SHORT.contains(&name)
}

const STATE: [&str; 13] = [
    "fnstcw", "fstcw", "fldcw", "fnstsw", "fstsw", "fnstenv", "fstenv", "fldenv", "fnsave",
    "fsave", "frstor", "femms", "movntq",
];

fn plain(name: &str) -> Option<(&'static str, &'static [u32])> {
    (PLAIN.iter())
        .find(|(n, ..)| *n == name)
        .map(|&(_, call, args)| (call, args))
}

pub(crate) fn handles(name: &str) -> bool {
    plain(name).is_some()
        || OTHERS.contains(&name)
        || STATE.contains(&name)
        || is_short(name)
        || compares_to_flags(name)
        || name.starts_with("fcmov") && flags::condition(name).is_some()
        || mmx::handles(name)
}

/// `fcomi` and its kind, which set CF, ZF and PF.
pub(crate) fn compares_to_flags(name: &str) -> bool {
    matches!(
        name,
        "fcomi" | "fcomip" | "fucomi" | "fucomip" | "fcompi" | "fucompi"
    )
}

/// Splits an AT&T name into the base name and the size its suffix gives.
pub(crate) fn att(name: &str) -> Option<(&str, u8)> {
    let long =
        (name.strip_suffix("ll")).filter(|base| matches!(*base, "fild" | "fistp" | "fisttp"));
    let (base, size) = if let Some(base) = long {
        (base, 8)
    } else {
        let (base, last) = name.split_at_checked(name.len().checked_sub(1)?)?;
        let integer = base.starts_with("fi");
        let size = match last {
            "s" if integer => 2,
            "l" if integer => 4,
            "q" if integer => 8,
            "s" => 4,
            "l" => 8,
            "t" => 10,
            _ => return None,
        };
        (base, size)
    };
    let sized = matches!(
        base,
        "fld"
            | "fst"
            | "fstp"
            | "fild"
            | "fist"
            | "fistp"
            | "fisttp"
            | "fcom"
            | "fcomp"
            | "ficom"
            | "ficomp"
    ) || (arithmetic(base).is_some_and(|a| !a.pop));
    (sized && (size != 10 || matches!(base, "fld" | "fstp"))).then_some((base, size))
}

/// AT&T syntax swaps `fsub` with `fsubr`, and `fdiv` with `fdivr`, when `st(i)` is written.
pub(crate) fn att_swap(name: &str, operands: &[Operand]) -> Option<&'static str> {
    let swapped = match name {
        "fsub" => "fsubr",
        "fsubr" => "fsub",
        "fsubp" => "fsubrp",
        "fsubrp" => "fsubp",
        "fdiv" => "fdivr",
        "fdivr" => "fdiv",
        "fdivp" => "fdivrp",
        "fdivrp" => "fdivp",
        _ => return None,
    };
    let into_other = match operands {
        [] => true,
        [_] => name.ends_with('p'),
        [Operand::Reg(dst), ..] => dst.slot != ST,
        _ => false,
    };
    into_other.then_some(swapped)
}

struct Arithmetic {
    op: u32,
    reverse: bool,
    integer: bool,
    pop: bool,
}

fn arithmetic(name: &str) -> Option<Arithmetic> {
    let rest = name.strip_prefix('f')?;
    let (rest, integer) = match rest.strip_prefix('i') {
        Some(rest) => (rest, true),
        None => (rest, false),
    };
    let (rest, pop) = match rest.strip_suffix('p') {
        Some(rest) => (rest, true),
        None => (rest, false),
    };
    let (op, reverse) = match rest {
        "add" => (0, false),
        "mul" => (1, false),
        "sub" => (2, false),
        "subr" => (2, true),
        "div" => (3, false),
        "divr" => (3, true),
        _ => return None,
    };
    (!(integer && pop)).then_some(Arithmetic {
        op,
        reverse,
        integer,
        pop,
    })
}

fn st(operand: &Operand) -> Option<u32> {
    match operand {
        Operand::Reg(r) if (ST..ST + 8).contains(&r.slot) => Some((r.slot - ST) as u32),
        _ => None,
    }
}

/// Whether the runtime's `Extended` module keeps this register.
pub(crate) fn is_stacked(operand: &Operand) -> bool {
    matches!(operand, Operand::Reg(r) if r.slot >= ST && r.slot < MM + 8)
}

impl Lowerer<'_> {
    fn extended(&mut self, name: &'static str, results: usize, args: &[Value]) -> Vec<Value> {
        let dst: Vec<Reg> = (0..results).map(|_| self.temp()).collect();
        self.push(Op::Extended {
            name,
            dst: dst.clone(),
            args: args.to_vec(),
        });
        dst.into_iter().map(Value::Reg).collect()
    }

    fn extended_with(&mut self, name: &'static str, args: &[u32]) {
        let args: Vec<Value> = args.iter().map(|&a| Value::Imm(a)).collect();
        self.extended(name, 0, &args);
    }

    fn memory<'o>(&self, instr: &Instr<'o>) -> Result<&'o Mem, Diagnostic> {
        self.expect_operands(instr.operands, &[1])?;
        match &instr.operands[0] {
            Operand::Mem(mem) => Ok(mem),
            _ => Err(self.error_at(0, format!("`{}` needs a memory operand", instr.mnemonic))),
        }
    }

    fn load_words(&mut self, base: Reg, offset: i32, sizes: &[u8]) -> Vec<Value> {
        let mut at = offset;
        (sizes.iter())
            .map(|&size| {
                let dst = self.temp();
                self.push(Op::Load {
                    dst,
                    base,
                    offset: at,
                    size,
                    signed: false,
                });
                at = at.wrapping_add(size as i32);
                Value::Reg(dst)
            })
            .collect()
    }

    fn store_words(&mut self, base: Reg, offset: i32, words: &[(Value, u8)]) {
        let mut at = offset;
        for &(src, size) in words {
            self.push(Op::Store {
                src,
                base,
                offset: at,
                size,
            });
            at = at.wrapping_add(size as i32);
        }
    }

    // A number in memory: the suffix of the calls that take it, and its words.
    fn number(&mut self, instr: &Instr, integer: bool) -> Result<(usize, Vec<Value>), Diagnostic> {
        let mem = self.memory(instr)?;
        let default = if integer { 2 } else { 4 };
        let size = instr.size.or(mem.size).unwrap_or(default);
        let sizes = if integer { [2, 4, 8] } else { [4, 8, 10] };
        if !sizes.contains(&size) {
            return Err(self.error_at(0, format!("`{}` can't take that size", instr.mnemonic)));
        }
        if size == 10 {
            let (base, offset) = self.address(mem)?;
            return Ok((2, self.load_words(base, offset, &[4, 4, 2])));
        }
        let words = self.read(&instr.operands[0], size)?;
        if integer {
            let words = if size == 8 {
                words
            } else {
                self.sign_extend(words[0], size, 8)
            };
            return Ok((3, words));
        }
        Ok(((size == 8) as usize, words))
    }

    fn stack_index(&self, instr: &Instr, index: usize) -> Result<u32, Diagnostic> {
        (instr.operands.get(index).and_then(st)).ok_or_else(|| {
            self.error_at(index, format!("`{}` takes st(0) to st(7)", instr.mnemonic))
        })
    }

    // `op st(i)` and `op st, st(i)` say the same; without operands it is st(1).
    fn other(&self, instr: &Instr) -> Result<u32, Diagnostic> {
        match instr.operands.len() {
            0 => Ok(1),
            1 => self.stack_index(instr, 0),
            _ => {
                self.expect_operands(instr.operands, &[2])?;
                if self.stack_index(instr, 0)? != 0 {
                    return Err(self.error_at(0, "the first operand has to be st(0)"));
                }
                self.stack_index(instr, 1)
            }
        }
    }

    pub(crate) fn x87(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        let name = instr.mnemonic;
        if let Some((call, args)) = plain(name) {
            self.expect_operands(ops, &[0])?;
            self.extended_with(call, args);
            return Ok(());
        }
        if mmx::handles(name) || !handles(name) {
            return self.mmx(instr);
        }
        if let Some(a) = arithmetic(name) {
            return self.stack_arithmetic(instr, &a);
        }
        if name.starts_with("fcmov") {
            let i = self.other(instr)?;
            let found = self.flags()?;
            let test = self.test(flags::condition(name).unwrap_or_default(), &found)?;
            let when = self.set(test);
            self.extended("cmov", 0, &[Value::Imm(i), when]);
            return Ok(());
        }
        if compares_to_flags(name) {
            let i = self.other(instr)?;
            let quiet = Value::Imm(name.starts_with("fu") as u32);
            let code = self.extended("order", 1, &[quiet, Value::Imm(i)]);
            if !name.ends_with("omi") {
                self.extended("pop", 0, &[]);
            }
            self.record(&code, &code, &code);
            return Ok(());
        }
        match name {
            "fld" | "fild" => {
                if let Some(i) = ops.first().and_then(st) {
                    self.expect_operands(ops, &[1])?;
                    self.extended_with("dup", &[i]);
                    return Ok(());
                }
                let (which, words) = self.number(instr, name == "fild")?;
                self.extended(["ld32", "ld64", "ld80", "ldint"][which], 0, &words);
            }
            "fst" | "fstp" => {
                self.expect_operands(ops, &[1])?;
                if let Some(i) = st(&ops[0]) {
                    self.extended_with("copy", &[i]);
                } else {
                    let mem = self.memory(instr)?;
                    match instr.size.or(mem.size).unwrap_or(4) {
                        4 => {
                            let words = self.extended("st32", 1, &[]);
                            self.write(&ops[0], 4, &words)?;
                        }
                        8 => {
                            let words = self.extended("st64", 2, &[]);
                            self.write(&ops[0], 8, &words)?;
                        }
                        10 if name == "fstp" => {
                            let words = self.extended("st80", 3, &[]);
                            self.store_ten(mem, &words)?;
                        }
                        _ => {
                            return Err(self.error_at(0, format!("`{name}` can't take that size")));
                        }
                    }
                }
                if name == "fstp" {
                    self.extended("pop", 0, &[]);
                }
            }
            "fist" | "fistp" | "fisttp" => {
                let mem = self.memory(instr)?;
                let size = instr.size.or(mem.size).unwrap_or(2);
                if !matches!(size, 2 | 4 | 8) || (name == "fist" && size == 8) {
                    return Err(self.error_at(0, format!("`{name}` can't take that size")));
                }
                let args = [8 * size as u32, (name == "fisttp") as u32].map(Value::Imm);
                let words = self.extended("stint", 2, &args);
                self.write(&ops[0], size, &words)?;
                if name != "fist" {
                    self.extended("pop", 0, &[]);
                }
            }
            "fbld" => {
                let (base, offset) = self.address(self.memory(instr)?)?;
                let words = self.load_words(base, offset, &[4, 4, 2]);
                self.extended("ldbcd", 0, &words);
            }
            "fbstp" => {
                let words = self.extended("stbcd", 3, &[]);
                self.store_ten(self.memory(instr)?, &words)?;
                self.extended("pop", 0, &[]);
            }
            "fcom" | "fcomp" | "fucom" | "fucomp" | "ficom" | "ficomp" => {
                if matches!(ops.first(), Some(Operand::Mem(_))) && !name.starts_with("fu") {
                    let (which, words) = self.number(instr, name.starts_with("fi"))?;
                    let call = ["compare32", "compare64", "", "compareint"][which];
                    if call.is_empty() {
                        return Err(self.error_at(0, format!("`{name}` can't take that size")));
                    }
                    self.extended(call, 0, &words);
                } else {
                    let i = self.other(instr)?;
                    self.extended_with("compare", &[name.starts_with("fu") as u32, i]);
                }
                if name.ends_with('p') {
                    self.extended("pop", 0, &[]);
                }
            }
            "fcompp" | "fucompp" => {
                self.expect_operands(ops, &[0])?;
                self.extended_with("compare", &[(name == "fucompp") as u32, 1]);
                self.extended("pop", 0, &[]);
                self.extended("pop", 0, &[]);
            }
            "fxch" => {
                let i = self.other(instr)?;
                self.extended_with("exchange", &[i]);
            }
            "ffree" | "ffreep" => {
                self.expect_operands(ops, &[1])?;
                let i = self.stack_index(instr, 0)?;
                self.extended_with("free", &[i]);
                if name == "ffreep" {
                    self.extended("pop", 0, &[]);
                }
            }
            "emms" | "femms" => {
                self.expect_operands(ops, &[0])?;
                self.extended("emms", 0, &[]);
            }
            _ => self.stack_state(instr)?,
        }
        Ok(())
    }

    fn store_ten(&mut self, mem: &Mem, words: &[Value]) -> Result<(), Diagnostic> {
        let (base, offset) = self.address(mem)?;
        self.store_words(base, offset, &[(words[0], 4), (words[1], 4), (words[2], 2)]);
        Ok(())
    }

    fn stack_arithmetic(&mut self, instr: &Instr, a: &Arithmetic) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        let reverse = a.reverse as u32;
        if a.integer || matches!(ops, [Operand::Mem(_)]) && !a.pop {
            let (which, words) = self.number(instr, a.integer)?;
            let call = ["arith32", "arith64", "", "arithint"][which];
            if call.is_empty() {
                return Err(self.error_at(0, format!("`{}` can't take that size", instr.mnemonic)));
            }
            let args = [&[Value::Imm(a.op), Value::Imm(reverse)][..], &words].concat();
            self.extended(call, 0, &args);
            return Ok(());
        }
        let (dst, src) = match ops.len() {
            0 => (1, 0),
            1 if a.pop => (self.stack_index(instr, 0)?, 0),
            1 => (0, self.stack_index(instr, 0)?),
            _ => {
                self.expect_operands(ops, &[2])?;
                (self.stack_index(instr, 0)?, self.stack_index(instr, 1)?)
            }
        };
        if dst != 0 && src != 0 || a.pop && src != 0 {
            return Err(self.error(format!("`{}` needs st(0) as an operand", instr.mnemonic)));
        }
        let (x, y) = if a.reverse { (src, dst) } else { (dst, src) };
        self.extended_with("arith", &[a.op, dst, x, y]);
        if a.pop || ops.is_empty() {
            self.extended("pop", 0, &[]);
        }
        Ok(())
    }

    fn stack_state(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        let name = instr.mnemonic;
        let field = if is_short(name) { 2 } else { 4 };
        let waits = matches!(
            name,
            "fclex" | "finit" | "fstcw" | "fstsw" | "fstenv" | "fsave"
        );
        if waits {
            self.extended("wait", 0, &[]);
        }
        match name {
            "fclex" => self.extended_with("clear", &[]),
            "finit" => self.extended_with("init", &[]),
            "fnstcw" | "fstcw" => {
                self.memory(instr)?;
                let word = self.extended("control", 1, &[]);
                self.write(&ops[0], 2, &word)?;
            }
            "fldcw" => {
                self.memory(instr)?;
                let word = self.read(&ops[0], 2)?;
                self.extended("setcontrol", 0, &word);
            }
            "fnstsw" | "fstsw" => {
                self.expect_operands(ops, &[1])?;
                if matches!(ops[0], Operand::Reg(r) if r.slot != 0 || r.size != 2) {
                    return Err(self.error_at(0, format!("`{name}` writes ax or memory")));
                }
                let word = self.extended("status", 1, &[]);
                self.write(&ops[0], 2, &word)?;
            }
            "fnstenv" | "fstenv" | "fnstenvs" | "fstenvs" => {
                let (base, offset) = self.address(self.memory(instr)?)?;
                self.store_environment(base, offset, field);
                self.extended("mask", 0, &[]);
            }
            "fldenv" | "fldenvs" => {
                let (base, offset) = self.address(self.memory(instr)?)?;
                self.load_environment(base, offset, field);
            }
            "fnsave" | "fsave" | "fnsaves" | "fsaves" => {
                let (base, offset) = self.address(self.memory(instr)?)?;
                self.store_environment(base, offset, field);
                for i in 0..8 {
                    let raw = self.extended("raw", 3, &[Value::Imm(i)]);
                    let words = [(raw[0], 4), (raw[1], 4), (raw[2], 2)];
                    self.store_words(base, offset.wrapping_add(7 * field + 10 * i as i32), &words);
                }
                self.extended("init", 0, &[]);
            }
            "frstor" | "frstors" => {
                let (base, offset) = self.address(self.memory(instr)?)?;
                self.load_environment(base, offset, field);
                for i in 0..8 {
                    let at = offset.wrapping_add(7 * field + 10 * i as i32);
                    let words = self.load_words(base, at, &[4, 4, 2]);
                    let args = [&[Value::Imm(i)][..], &words].concat();
                    self.extended("setraw", 0, &args);
                }
            }
            "fxsave" | "fxsave64" => {
                let (base, offset) = self.address(self.memory(instr)?)?;
                let zero = Value::Imm(0);
                let control = self.extended("control", 1, &[])[0];
                let status = self.extended("status", 1, &[])[0];
                let used = self.extended("used", 1, &[])[0];
                let mxcsr = self.mxcsr_word();
                let words = [(control, 2), (status, 2), (used, 4)];
                self.store_words(base, offset, &words);
                let words = [zero, zero, zero, zero, mxcsr, Value::Imm(0xFFFF)].map(|w| (w, 4));
                self.store_words(base, offset.wrapping_add(8), &words);
                for i in 0..8 {
                    let raw = self.extended("raw", 3, &[Value::Imm(i)]);
                    let words = [raw[0], raw[1], raw[2], zero].map(|w| (w, 4));
                    self.store_words(base, offset.wrapping_add(32 + 16 * i as i32), &words);
                }
                for word in 0..64 {
                    let at = offset.wrapping_add(160 + 4 * word);
                    self.store_words(base, at, &[(Value::Reg(Reg(32 + word as u16)), 4)]);
                }
            }
            _ => {
                let (base, offset) = self.address(self.memory(instr)?)?;
                let words = self.load_words(base, offset, &[2, 2, 1]);
                let args = [&words[..], &[Value::Imm(1)]].concat();
                self.extended("settags", 0, &args);
                let mxcsr = self.load_words(base, offset.wrapping_add(24), &[4])[0];
                self.set_mxcsr(mxcsr);
                for i in 0..8 {
                    let at = offset.wrapping_add(32 + 16 * i as i32);
                    let words = self.load_words(base, at, &[4, 4, 2]);
                    let args = [&[Value::Imm(i)][..], &words].concat();
                    self.extended("setraw", 0, &args);
                }
                for word in 0..64 {
                    self.push(Op::Load {
                        dst: Reg(32 + word),
                        base,
                        offset: offset.wrapping_add(160 + 4 * word as i32),
                        size: 4,
                        signed: false,
                    });
                }
            }
        }
        Ok(())
    }

    // The addresses of the last instruction and its operand are given as 0.
    fn store_environment(&mut self, base: Reg, offset: i32, field: i32) {
        let upper = Value::Imm(0xFFFF);
        let zero = Value::Imm(0);
        for (i, call) in ["control", "status", "tags"].into_iter().enumerate() {
            let word = self.extended(call, 1, &[])[0];
            if field == 2 {
                self.store_words(base, offset.wrapping_add(2 * i as i32), &[(word, 2)]);
                continue;
            }
            self.store_words(base, offset + 4 * i as i32, &[(word, 2), (upper, 2)]);
        }
        if field == 2 {
            self.store_words(base, offset.wrapping_add(6), &[(zero, 4), (zero, 4)]);
            return;
        }
        let words = [
            (zero, 4),
            (zero, 4),
            (zero, 4),
            (Value::Imm(0xFFFF_0000), 4),
        ];
        self.store_words(base, offset + 12, &words);
    }

    fn load_environment(&mut self, base: Reg, offset: i32, field: i32) {
        let mut args: Vec<Value> = (0..3)
            .map(|i| self.load_words(base, offset.wrapping_add(field * i), &[2])[0])
            .collect();
        args.push(Value::Imm(0));
        self.extended("settags", 0, &args);
    }

    fn mxcsr_word(&mut self) -> Value {
        let word = Value::Reg(Reg(MXCSR));
        self.bin(lasm_ir::BinOp::Xor, word, Value::Imm(0x1F80))
    }
}

/// The register an x87 or MMX name means, without its `%`.
pub(crate) fn register(name: &str) -> Option<RegRef> {
    let n: u16 = name.strip_prefix("mm")?.parse().ok().filter(|n| *n < 8)?;
    Some(RegRef {
        slot: MM + n,
        size: 8,
        high8: false,
    })
}
