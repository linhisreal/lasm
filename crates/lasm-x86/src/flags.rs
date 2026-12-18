use std::collections::{HashMap, HashSet};

use lasm_ir::{BinOp, Cond, Diagnostic, Op, Reg, Value, WideOp};

use crate::lower::{Lowerer, Repeat};
use crate::parser::{Expr, Instruction, Item, ItemKind, Operand};

const SLOTS: u8 = 96;

#[derive(Clone, Copy, PartialEq, Debug)]
pub enum Kind {
    /// `a - b`. `carry` is false for `dec`, which leaves CF alone.
    Sub {
        carry: bool,
    },
    /// `a + b`. `carry` is false for `inc`.
    Add {
        carry: bool,
    },
    /// `adc` and `sbb`: the incoming carry is recovered from the low bit of `a`, `b` and `r`.
    Carried {
        sub: bool,
    },
    Logic,
    /// Only ZF and SF are modeled after a shift.
    Shift,
    /// `ucomisd` and friends: `r` holds the `FloatOp::Compare` code.
    Compare,
    /// `ptest` and `vtestps`: `r` holds `2 * ZF + CF`, and PF is clear.
    Test,
    /// `pcmpistri` and friends: `r` holds CF, ZF, SF and OF in bits 0 to 3, and PF is clear.
    Bits,
    /// The flags a producer saved for readers that can't know it: CF, ZF, SF, OF and PF in
    /// bits 0 to 4 of `r`.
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
        "imul" | "mul" | "div" | "idiv" | "rol" | "ror" | "bts" | "btr" | "btc" => Kind::Opaque,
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
    condition(mnemonic).is_some() || matches!(mnemonic, "adc" | "sbb")
}

#[derive(Default)]
pub struct Plan {
    /// Reader item index to (producer item index, fused).
    pub readers: HashMap<usize, (usize, bool)>,
    pub live: HashSet<usize>,
    pub snapshot: HashSet<usize>,
    /// Readers that may see flags from more than one producer, through a label or a call.
    pub saved: HashSet<usize>,
    /// Producers whose flags may reach such a reader, which save them for it.
    pub saves: HashSet<usize>,
    /// For a shift by `%cl`: the producer whose flags it keeps when the count is 0.
    pub previous: HashMap<usize, Option<usize>>,
}

enum Count {
    Zero,
    Register,
    Other,
}

fn shift_count(item: &Item) -> Count {
    let ItemKind::Instr(Instruction {
        mnemonic,
        size,
        operands,
        ..
    }) = &item.kind
    else {
        return Count::Other;
    };
    if !matches!(
        mnemonic.as_str(),
        "shl" | "sal" | "shr" | "sar" | "rol" | "ror"
    ) {
        return Count::Other;
    }
    let width = size.or(match operands.first() {
        Some(Operand::Reg(r)) => Some(r.size),
        Some(Operand::Mem(m)) => m.size,
        _ => None,
    });
    let mask = if width == Some(8) { 63 } else { 31 };
    match operands.get(1) {
        Some(Operand::Imm(Expr {
            sym: None,
            minus: None,
            offset,
        })) if offset & mask == 0 => Count::Zero,
        Some(Operand::Reg(_)) => Count::Register,
        _ => Count::Other,
    }
}

// A label or a call starts a path with unknown flags; a jump's fall-through doesn't. A reader on
// such a path reads the saved flags, which every producer whose flags can leave its straight
// line saves.
pub fn analyze(items: &[Item]) -> Result<Plan, Diagnostic> {
    let mut plan = Plan::default();
    let mut current: Option<(usize, bool)> = None;
    for (index, item) in items.iter().enumerate() {
        let mnemonic = match &item.kind {
            ItemKind::Label(_) => {
                current = None;
                continue;
            }
            ItemKind::Directive { .. } => continue,
            ItemKind::Instr(Instruction { mnemonic, .. }) => mnemonic.as_str(),
        };
        if reads_flags(mnemonic) && current.is_none() {
            plan.saved.insert(index);
        }
        if reads_flags(mnemonic)
            && let Some((producer, clean)) = current
        {
            let read = condition(mnemonic).map_or(Some("b"), |c| base(c).map(|(b, _)| b));
            let kind = kind_of(producer_mnemonic(items, producer));
            if read.is_some_and(|b| !direct(kind, b)) || broken(&plan.previous, items, producer) {
                plan.saved.insert(index);
            } else {
                let fusable = clean && matches!(producer_mnemonic(items, producer), "cmp" | "test");
                plan.readers.insert(index, (producer, fusable));
                plan.live.insert(producer);
                if !fusable {
                    plan.snapshot.insert(producer);
                }
                let mut shift = producer;
                while let Some(&Some(previous)) = plan.previous.get(&shift) {
                    plan.live.insert(previous);
                    plan.snapshot.insert(previous);
                    shift = previous;
                }
            }
        }
        if let Some((_, clean)) = &mut current
            && !mnemonic.starts_with('j')
        {
            *clean = false;
        }
        if producer(mnemonic).is_some() {
            match shift_count(item) {
                Count::Zero => {}
                Count::Register => {
                    plan.previous.insert(index, current.map(|(p, _)| p));
                    current = Some((index, true));
                }
                Count::Other => {
                    if repeated(mnemonic) {
                        plan.previous.insert(index, current.map(|(p, _)| p));
                    }
                    current = Some((index, true));
                }
            }
        }
        if matches!(mnemonic, "call" | "ret" | "jmp") {
            current = None;
        }
    }
    let broken: Vec<usize> = (plan.previous.keys().copied())
        .filter(|&p| broken(&plan.previous, items, p))
        .collect();
    for p in broken {
        plan.previous.remove(&p);
    }
    if !plan.saved.is_empty() {
        plan.saves = saving(items, &plan.saved);
    }
    Ok(plan)
}

// Whether `test` can evaluate condition `base` from this producer's inputs and result.
fn direct(kind: Kind, base: &str) -> bool {
    match kind {
        Kind::Opaque => false,
        Kind::Shift => matches!(base, "e" | "s" | "p"),
        Kind::Add { carry: false } | Kind::Sub { carry: false } => !matches!(base, "b" | "be"),
        _ => true,
    }
}

// A shift by `%cl` keeps the flags before it when the count is 0, which a reader can only
// re-read when every such producer back to a known one can be re-read.
fn broken(previous: &HashMap<usize, Option<usize>>, items: &[Item], mut node: usize) -> bool {
    while let Some(&before) = previous.get(&node) {
        let Some(before) = before else {
            return true;
        };
        let kind = kind_of(producer_mnemonic(items, before));
        let repeat = repeated(producer_mnemonic(items, node));
        // Only these can leave ZF set with CF or SF != OF, which no subtraction can rebuild.
        if repeat && matches!(kind, Kind::Compare | Kind::Test | Kind::Bits) {
            return true;
        }
        let needs: &[&str] = if repeat {
            &["b", "e", "l", "s", "p"]
        } else {
            &["e", "s", "p"]
        };
        if needs.iter().any(|&base| !direct(kind, base)) {
            return true;
        }
        node = before;
    }
    false
}

// A repeated compare that runs no times keeps the flags before it.
fn repeated(mnemonic: &str) -> bool {
    crate::lower::string_op(mnemonic)
        .is_some_and(|op| op.repeat != Repeat::Once && matches!(op.name, "cmps" | "scas"))
}

// A producer saves its flags when a read of the saved flags can see them: walking back from those
// reads, a producer that keeps some flags passes the need on, any other stops it.
fn saving(items: &[Item], readers: &HashSet<usize>) -> HashSet<usize> {
    let n = items.len();
    let (anywhere, returns) = (n, n + 1);
    let labels: HashMap<&str, usize> = (items.iter().enumerate())
        .filter_map(|(index, item)| match &item.kind {
            ItemKind::Label(name) => Some((name.as_str(), index)),
            _ => None,
        })
        .collect();
    let mut preds = vec![Vec::new(); n + 2];
    let mut points = Vec::new();
    for (index, item) in items.iter().enumerate() {
        let mut next = vec![index + 1];
        if let ItemKind::Instr(Instruction {
            mnemonic, operands, ..
        }) = &item.kind
        {
            let target = match operands.first() {
                Some(Operand::Target(Expr {
                    sym: Some(name),
                    minus: None,
                    offset: 0,
                })) => labels.get(name.as_str()).copied(),
                _ => None,
            };
            if matches!(mnemonic.as_str(), "ret" | "jmp" | "call") {
                next.clear();
            }
            if mnemonic == "ret" {
                next.push(returns);
            } else if mnemonic.starts_with('j')
                || mnemonic.starts_with("loop")
                || mnemonic == "call"
            {
                next.push(target.unwrap_or(anywhere));
            }
            if mnemonic == "call" {
                points.push(index + 1);
            }
        }
        for to in next.into_iter().filter(|&to| to < n || to >= anywhere) {
            preds[to].push(index);
        }
    }
    for &point in points.iter().filter(|&&p| p < n) {
        preds[point].push(returns);
        preds[point].push(anywhere);
    }
    for &label in labels.values() {
        preds[label].push(anywhere);
    }
    let passes = |index: usize| match items.get(index).map(|item| &item.kind) {
        Some(ItemKind::Instr(Instruction { mnemonic, .. })) if producer(mnemonic).is_some() => {
            keeps(mnemonic)
                || repeated(mnemonic)
                || !matches!(shift_count(&items[index]), Count::Other)
        }
        _ => true,
    };
    let mut live_in = vec![false; n + 2];
    let mut live_out = vec![false; n + 2];
    let mut work: Vec<usize> = readers.iter().copied().collect();
    for &r in &work {
        live_in[r] = true;
    }
    while let Some(to) = work.pop() {
        for &from in &preds[to] {
            live_out[from] = true;
            if !live_in[from] && passes(from) {
                live_in[from] = true;
                work.push(from);
            }
        }
    }
    (0..n)
        .filter(|&i| live_out[i])
        .filter(|&i| match &items[i].kind {
            ItemKind::Instr(Instruction { mnemonic, .. }) => {
                producer(mnemonic).is_some() && !matches!(shift_count(&items[i]), Count::Zero)
            }
            _ => false,
        })
        .collect()
}

// These keep some flags from before them, so the producer before them saves too.
fn keeps(mnemonic: &str) -> bool {
    matches!(
        mnemonic,
        "inc" | "dec" | "rol" | "ror" | "bts" | "btr" | "btc"
    )
}

fn producer_mnemonic(items: &[Item], index: usize) -> &str {
    match &items[index].kind {
        ItemKind::Instr(Instruction { mnemonic, .. }) => mnemonic,
        _ => "",
    }
}

/// What a reader needs to evaluate a condition: the producer's inputs and result, as words.
pub struct Flags {
    pub kind: Kind,
    pub mnemonic: String,
    pub size: u8,
    pub a: Vec<Value>,
    pub b: Vec<Value>,
    pub r: Vec<Value>,
}

/// A condition as one IR compare.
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

/// Maps every x86 condition name to a base condition and whether it is negated.
fn base(name: &str) -> Option<(&'static str, bool)> {
    Some(match name {
        "o" => ("o", false),
        "no" => ("o", true),
        "b" | "c" | "nae" => ("b", false),
        "ae" | "nb" | "nc" => ("b", true),
        "e" | "z" => ("e", false),
        "ne" | "nz" => ("e", true),
        "be" | "na" => ("be", false),
        "a" | "nbe" => ("be", true),
        "s" => ("s", false),
        "ns" => ("s", true),
        "p" | "pe" => ("p", false),
        "np" | "po" => ("p", true),
        "l" | "nge" => ("l", false),
        "ge" | "nl" => ("l", true),
        "le" | "ng" => ("le", false),
        "g" | "nle" => ("le", true),
        _ => return None,
    })
}

impl Lowerer<'_> {
    pub fn set(&mut self, test: Test) -> Value {
        let dst = self.temp();
        self.push(Op::Set {
            dst,
            cond: test.cond,
            a: test.a,
            b: test.b,
        });
        Value::Reg(dst)
    }

    fn truthy(&self, value: Value) -> Test {
        Test {
            cond: Cond::Ne,
            a: value,
            b: Value::Imm(0),
        }
    }

    /// Sign-extends narrow words so signed compares see the right sign.
    fn signed_words(&mut self, words: &[Value], size: u8) -> Vec<Value> {
        if size >= 4 {
            return words.to_vec();
        }
        self.sign_extend(words[0], size, 4)
    }

    fn equal(&mut self, a: &[Value], b: &[Value]) -> Test {
        if a.len() == 1 {
            return Test {
                cond: Cond::Eq,
                a: a[0],
                b: b[0],
            };
        }
        let lo = self.bin(BinOp::Xor, a[0], b[0]);
        let hi = self.bin(BinOp::Xor, a[1], b[1]);
        let any = self.bin(BinOp::Or, lo, hi);
        Test {
            cond: Cond::Eq,
            a: any,
            b: Value::Imm(0),
        }
    }

    fn less(&mut self, a: &[Value], b: &[Value], signed: bool) -> Test {
        let high = if signed { Cond::Lt } else { Cond::Ltu };
        if a.len() == 1 {
            return Test {
                cond: high,
                a: a[0],
                b: b[0],
            };
        }
        let above = self.set(Test {
            cond: high,
            a: a[1],
            b: b[1],
        });
        let same = self.set(Test {
            cond: Cond::Eq,
            a: a[1],
            b: b[1],
        });
        let low = self.set(Test {
            cond: Cond::Ltu,
            a: a[0],
            b: b[0],
        });
        let both = self.bin(BinOp::And, same, low);
        let result = self.bin(BinOp::Or, above, both);
        self.truthy(result)
    }

    fn top_word(words: &[Value]) -> Value {
        words[words.len() - 1]
    }

    /// Tests the sign bit of a value of `size` bytes.
    fn negative(&mut self, words: &[Value], size: u8) -> Test {
        let top = Self::top_word(words);
        if size >= 4 {
            return Test {
                cond: Cond::Lt,
                a: top,
                b: Value::Imm(0),
            };
        }
        let bit = self.bin(BinOp::And, top, Value::Imm(1 << (8 * size - 1)));
        self.truthy(bit)
    }

    pub fn zero(&mut self, words: &[Value]) -> Test {
        let zeros = vec![Value::Imm(0); words.len()];
        self.equal(words, &zeros)
    }

    fn either(&mut self, x: Test, y: Test) -> Test {
        let (x, y) = (self.set(x), self.set(y));
        let any = self.bin(BinOp::Or, x, y);
        self.truthy(any)
    }

    fn differ(&mut self, x: Test, y: Test) -> Test {
        let (x, y) = (self.set(x), self.set(y));
        let diff = self.bin(BinOp::Xor, x, y);
        self.truthy(diff)
    }

    fn masked(&mut self, words: Vec<Value>, size: u8) -> Vec<Value> {
        if size >= 4 {
            return words;
        }
        vec![self.bin(BinOp::And, words[0], Value::Imm((1 << (8 * size)) - 1))]
    }

    fn overflow(&mut self, f: &Flags) -> Test {
        let (a, b, r) = (
            Self::top_word(&f.a),
            Self::top_word(&f.b),
            Self::top_word(&f.r),
        );
        let ar = self.bin(BinOp::Xor, a, r);
        let other = match f.kind {
            Kind::Add { .. } | Kind::Carried { sub: false } => {
                let br = self.bin(BinOp::Xor, b, r);
                self.bin(BinOp::And, ar, br)
            }
            _ => {
                let ab = self.bin(BinOp::Xor, a, b);
                self.bin(BinOp::And, ar, ab)
            }
        };
        self.negative(&[other], f.size)
    }

    /// Evaluates an x86 condition from the flags a producer left.
    pub fn test(&mut self, name: &str, f: &Flags) -> Result<Test, Diagnostic> {
        let Some((base, negated)) = base(name) else {
            return Err(self.error(format!("unknown condition `{name}`")));
        };
        let unsupported = || format!("`{name}` after `{}` is not supported", f.mnemonic);
        let reads_carry = matches!(base, "b" | "be");
        let test = match f.kind {
            Kind::Opaque => return Err(self.error(unsupported())),
            Kind::Test | Kind::Bits if base == "p" => Test::always(false),
            Kind::Saved if base == "p" => {
                let bit = self.bin(BinOp::Srl, f.r[0], Value::Imm(4));
                let bit = self.bin(BinOp::And, bit, Value::Imm(1));
                self.truthy(bit)
            }
            Kind::Bits | Kind::Saved => {
                let code = f.r[0];
                let bits = match base {
                    "b" => code,
                    "e" => self.bin(BinOp::Srl, code, Value::Imm(1)),
                    "s" => self.bin(BinOp::Srl, code, Value::Imm(2)),
                    "o" => self.bin(BinOp::Srl, code, Value::Imm(3)),
                    "be" => self.bin(BinOp::And, code, Value::Imm(3)),
                    _ => {
                        let sign = self.bin(BinOp::Srl, code, Value::Imm(2));
                        let over = self.bin(BinOp::Srl, code, Value::Imm(3));
                        let less = self.bin(BinOp::Xor, sign, over);
                        if base == "l" {
                            less
                        } else {
                            let zero = self.bin(BinOp::Srl, code, Value::Imm(1));
                            self.bin(BinOp::Or, less, zero)
                        }
                    }
                };
                let bit = if base == "be" {
                    bits
                } else {
                    self.bin(BinOp::And, bits, Value::Imm(1))
                };
                self.truthy(bit)
            }
            Kind::Compare | Kind::Test => {
                let code = f.r[0];
                match base {
                    "e" | "le" => Test {
                        cond: Cond::Geu,
                        a: code,
                        b: Value::Imm(2),
                    },
                    "b" => {
                        let odd = self.bin(BinOp::And, code, Value::Imm(1));
                        self.truthy(odd)
                    }
                    "be" => self.truthy(code),
                    "p" => Test {
                        cond: Cond::Eq,
                        a: code,
                        b: Value::Imm(3),
                    },
                    _ => Test::always(false),
                }
            }
            Kind::Logic if base == "p" && f.mnemonic == "popcnt" => Test::always(false),
            _ if base == "p" => self.parity(f.r[0]),
            Kind::Shift if !matches!(base, "e" | "s") => return Err(self.error(unsupported())),
            Kind::Sub { carry: false } | Kind::Add { carry: false } if reads_carry => {
                return Err(self.error(unsupported()));
            }
            Kind::Sub { .. } => match base {
                "e" => self.equal(&f.a.clone(), &f.b.clone()),
                "b" => self.less(&f.a.clone(), &f.b.clone(), false),
                "be" => self.less(&f.b.clone(), &f.a.clone(), false).not(),
                "l" | "le" => {
                    let a = self.signed_words(&f.a, f.size);
                    let b = self.signed_words(&f.b, f.size);
                    if base == "l" {
                        self.less(&a, &b, true)
                    } else {
                        self.less(&b, &a, true).not()
                    }
                }
                "s" => self.negative(&f.r.clone(), f.size),
                _ => {
                    let a = self.signed_words(&f.a, f.size);
                    let b = self.signed_words(&f.b, f.size);
                    let lt = self.less(&a, &b, true);
                    let sign = self.negative(&f.r.clone(), f.size);
                    self.differ(lt, sign)
                }
            },
            Kind::Add { .. } => {
                let r = f.r.clone();
                match base {
                    "e" => self.zero(&r),
                    "b" => self.less(&r, &f.a.clone(), false),
                    "be" => {
                        let carry = self.less(&r, &f.a.clone(), false);
                        let zero = self.zero(&r);
                        self.either(carry, zero)
                    }
                    "s" => self.negative(&r, f.size),
                    "o" => self.overflow(f),
                    "l" | "le" => {
                        let sign = self.negative(&r, f.size);
                        let over = self.overflow(f);
                        let less = self.differ(sign, over);
                        if base == "l" {
                            less
                        } else {
                            let zero = self.zero(&r);
                            self.either(less, zero)
                        }
                    }
                    _ => unreachable!("base conditions are listed above"),
                }
            }
            Kind::Carried { sub } => {
                let r = f.r.clone();
                match base {
                    "e" => self.zero(&r),
                    "s" => self.negative(&r, f.size),
                    "o" => self.overflow(f),
                    "b" => self.carry_out(f, sub),
                    "be" => {
                        let carry = self.carry_out(f, sub);
                        let zero = self.zero(&r);
                        self.either(carry, zero)
                    }
                    _ => {
                        let sign = self.negative(&r, f.size);
                        let over = self.overflow(f);
                        let less = self.differ(sign, over);
                        if base == "l" {
                            less
                        } else {
                            let zero = self.zero(&r);
                            self.either(less, zero)
                        }
                    }
                }
            }
            Kind::Logic | Kind::Shift => {
                let r = f.r.clone();
                match base {
                    "o" | "b" => Test::always(false),
                    "e" | "be" => self.zero(&r),
                    "s" | "l" => self.negative(&r, f.size),
                    _ => {
                        let sign = self.negative(&r, f.size);
                        let zero = self.zero(&r);
                        self.either(sign, zero)
                    }
                }
            }
        };
        Ok(if negated { test.not() } else { test })
    }

    /// PF: set when the low byte of the result has an even number of one bits.
    fn parity(&mut self, r: Value) -> Test {
        let mut x = self.bin(BinOp::And, r, Value::Imm(0xFF));
        for shift in [4, 2, 1] {
            let y = self.bin(BinOp::Srl, x, Value::Imm(shift));
            x = self.bin(BinOp::Xor, x, y);
        }
        let odd = self.bin(BinOp::And, x, Value::Imm(1));
        Test {
            cond: Cond::Eq,
            a: odd,
            b: Value::Imm(0),
        }
    }

    /// CF of `adc`/`sbb`. For `sbb` it is `a < b`, or `a == b` with a borrow in;
    /// for `adc`, `r < a`, or `r == a` with a carry in.
    fn carry_out(&mut self, f: &Flags, sub: bool) -> Test {
        let (x, y) = if sub {
            (f.a.clone(), f.b.clone())
        } else {
            (f.r.clone(), f.a.clone())
        };
        let other = if sub { f.r[0] } else { f.b[0] };
        let diff = self.bin(BinOp::Sub, x[0], y[0]);
        let diff = self.bin(BinOp::Sub, diff, other);
        let carry_in = self.bin(BinOp::And, diff, Value::Imm(1));
        let below = self.less(&x, &y, false);
        let below = self.set(below);
        let same = self.equal(&x, &y);
        let same = self.set(same);
        let tie = self.bin(BinOp::And, same, carry_in);
        let any = self.bin(BinOp::Or, below, tie);
        self.truthy(any)
    }

    /// Records a producer's flags into the flag slots when a later reader can't re-read them.
    pub fn record(&mut self, a: &[Value], b: &[Value], r: &[Value]) {
        if !self.snapshot {
            return;
        }
        if self.save {
            self.save_flags(a, b, r);
        }
        let words = [(0u8, a), (2, b), (4, r)];
        for (offset, values) in words {
            for (i, &value) in values.iter().enumerate() {
                self.push(Op::Mov {
                    dst: Reg(SLOTS + offset + i as u8),
                    src: value,
                });
            }
        }
    }

    // Flags lasm doesn't model after this producer save as clear; inc and dec keep CF.
    fn save_flags(&mut self, a: &[Value], b: &[Value], r: &[Value]) {
        let Ok((kind, mnemonic, size)) = self.producer_shape(self.item) else {
            return;
        };
        if kind == Kind::Shift {
            return;
        }
        let keep = match kind {
            Kind::Add { carry: false } | Kind::Sub { carry: false } => 1,
            _ => 0,
        };
        let f = Flags {
            kind,
            mnemonic,
            size,
            a: a.to_vec(),
            b: b.to_vec(),
            r: r.to_vec(),
        };
        let mut saved = Value::Imm(0);
        for (bit, name) in ["b", "e", "s", "o", "p"].into_iter().enumerate() {
            if keep & (1 << bit) != 0 {
                continue;
            }
            let Ok(test) = self.test(name, &f) else {
                continue;
            };
            let set = self.set(test);
            let set = self.bin(BinOp::Sll, set, Value::Imm(bit as u32));
            saved = self.bin(BinOp::Or, saved, set);
        }
        self.save_word(saved, keep);
    }

    /// Saves `word` as the flags for readers past a label, keeping the bits in `keep` from
    /// the flags before.
    pub fn save_word(&mut self, word: Value, keep: u32) {
        if !self.save {
            return;
        }
        let saved = Reg(crate::lower::SAVED_FLAGS);
        let word = if keep == 0 {
            word
        } else {
            let kept = self.bin(BinOp::And, Value::Reg(saved), Value::Imm(keep));
            self.bin(BinOp::Or, kept, word)
        };
        self.push(Op::Mov {
            dst: saved,
            src: word,
        });
        self.stored = true;
    }

    /// Saves CF and OF of a multiply whose full product is `lo` then `hi`: set when `hi` isn't
    /// the extension of `lo`.
    pub fn save_mul(&mut self, signed: bool, lo: &[Value], hi: &[Value]) {
        let expected = if signed {
            self.bin(BinOp::Sra, Self::top_word(lo), Value::Imm(31))
        } else {
            Value::Imm(0)
        };
        let mut differ = Value::Imm(0);
        for &word in hi {
            let x = self.bin(BinOp::Xor, word, expected);
            differ = self.bin(BinOp::Or, differ, x);
        }
        let wide = self.set(self.truthy(differ));
        self.save_overflow(wide);
    }

    /// Saves CF and OF of an 8- or 16-bit multiply whose product fits one word.
    pub fn save_short_mul(&mut self, signed: bool, product: Value, size: u8) {
        let wide = if signed {
            let narrow = self.sign_extend(product, size, 4)[0];
            self.set(Test {
                cond: Cond::Ne,
                a: narrow,
                b: product,
            })
        } else {
            let high = self.bin(BinOp::Srl, product, Value::Imm(8 * size as u32));
            self.set(self.truthy(high))
        };
        self.save_overflow(wide);
    }

    /// Saves CF and OF of a two- or three-operand `imul`.
    pub fn save_imul(&mut self, a: &[Value], b: &[Value], size: u8) {
        if size <= 2 {
            let x = self.sign_extend(a[0], size, 4)[0];
            let y = self.sign_extend(b[0], size, 4)[0];
            let product = self.bin(BinOp::Mul, x, y);
            return self.save_short_mul(true, product, size);
        }
        if size == 4 {
            let lo = self.bin(BinOp::Mul, a[0], b[0]);
            let hi = self.bin(BinOp::Mulh, a[0], b[0]);
            return self.save_mul(true, &[lo], &[hi]);
        }
        let p = self.mul128(true, [a[0], a[1]], [b[0], b[1]]);
        self.save_mul(true, &p[..2], &p[2..]);
    }

    fn save_overflow(&mut self, wide: Value) {
        let both = self.bin(BinOp::Mul, wide, Value::Imm(0b1001));
        self.save_word(both, 0);
    }

    /// Saves CF and OF of a rotate with result `r`, keeping ZF, SF and PF; a `%cl` count of 0
    /// keeps every flag.
    pub fn save_rotate(&mut self, left: bool, r: &[Value], size: u8, count: Result<u32, Value>) {
        const UNTOUCHED: u32 = 0b10110;
        let top = Self::top_word(r);
        let sign = if size >= 4 { 31 } else { 8 * size as u32 - 1 };
        let msb = self.bin(BinOp::Srl, top, Value::Imm(sign));
        let msb = self.bin(BinOp::And, msb, Value::Imm(1));
        let (carry, other) = if left {
            let low = self.bin(BinOp::And, r[0], Value::Imm(1));
            (low, low)
        } else {
            let next = self.bin(BinOp::Srl, top, Value::Imm(sign - 1));
            (msb, self.bin(BinOp::And, next, Value::Imm(1)))
        };
        let over = self.bin(BinOp::Xor, msb, other);
        let over = self.bin(BinOp::Sll, over, Value::Imm(3));
        let word = self.bin(BinOp::Or, carry, over);
        let Err(cl) = count else {
            return self.save_word(word, UNTOUCHED);
        };
        let saved = Value::Reg(Reg(crate::lower::SAVED_FLAGS));
        let kept = self.bin(BinOp::And, saved, Value::Imm(UNTOUCHED));
        let rotated = self.bin(BinOp::Or, kept, word);
        let mask = if size == 8 { 63 } else { 31 };
        let moved = self.bin(BinOp::And, cl, Value::Imm(mask));
        let word = self.select(moved, rotated, saved);
        self.save_word(word, 0);
    }

    /// Saves every flag of `shl`, `shr` or `sar` of `a` with result `r`; a `%cl` count of 0
    /// keeps them all.
    pub fn save_shift(
        &mut self,
        op: WideOp,
        a: &[Value],
        r: &[Value],
        size: u8,
        count: Result<u32, Value>,
    ) {
        let bits = 8 * size as u32;
        let mask = if size == 8 { 63 } else { 31 };
        // The last bit shifted out is the top or bottom bit of `a` shifted one place less.
        let last = match count {
            Ok(1) => a.to_vec(),
            Ok(n) if size == 8 => self.shift64(op, a, n - 1),
            Ok(n) => {
                let (binop, value) = match op {
                    WideOp::Shl => (BinOp::Sll, a[0]),
                    WideOp::Shr => (BinOp::Srl, a[0]),
                    _ => (BinOp::Sra, self.sign_extend(a[0], size, 4)[0]),
                };
                vec![self.bin(binop, value, Value::Imm(n - 1))]
            }
            Err(cl) => {
                let less = self.bin(BinOp::Sub, cl, Value::Imm(1));
                let less = self.bin(BinOp::And, less, Value::Imm(mask));
                let hi = a.get(1).copied().unwrap_or(Value::Imm(0));
                let out = self.wide(op, vec![a[0], hi, less, Value::Imm(bits)], 2);
                out[..a.len()].to_vec()
            }
        };
        let sign = if size >= 4 { 31 } else { bits - 1 };
        let top = |this: &mut Self, words: &[Value]| {
            let bit = this.bin(BinOp::Srl, Self::top_word(words), Value::Imm(sign));
            this.bin(BinOp::And, bit, Value::Imm(1))
        };
        let carry = match op {
            WideOp::Shl => top(self, &last),
            _ => self.bin(BinOp::And, last[0], Value::Imm(1)),
        };
        let over = match op {
            WideOp::Shl => {
                let msb = top(self, r);
                self.bin(BinOp::Xor, msb, carry)
            }
            WideOp::Shr => top(self, a),
            _ => Value::Imm(0),
        };
        let f = Flags {
            kind: Kind::Shift,
            mnemonic: String::new(),
            size,
            a: a.to_vec(),
            b: a.to_vec(),
            r: r.to_vec(),
        };
        let mut word = carry;
        for (bit, name) in [(1, "e"), (2, "s"), (4, "p")] {
            let Ok(test) = self.test(name, &f) else {
                continue;
            };
            let set = self.set(test);
            let set = self.bin(BinOp::Sll, set, Value::Imm(bit));
            word = self.bin(BinOp::Or, word, set);
        }
        let over = self.bin(BinOp::Sll, over, Value::Imm(3));
        let word = self.bin(BinOp::Or, word, over);
        let Err(cl) = count else {
            return self.save_word(word, 0);
        };
        let moved = self.bin(BinOp::And, cl, Value::Imm(mask));
        let saved = Value::Reg(Reg(crate::lower::SAVED_FLAGS));
        let word = self.select(moved, word, saved);
        self.save_word(word, 0);
    }

    /// Fills the flag slots with a subtraction whose flags are those `previous` left, for a
    /// repeated compare that may run no times and then overwrites them.
    pub fn keep_flags_if_empty(&mut self, previous: usize, size: u8) -> Result<(), Diagnostic> {
        let old = self.producer_flags(previous, false)?;
        let flag = |this: &mut Self, name: &str| -> Result<Value, Diagnostic> {
            let test = this.test(name, &old)?;
            Ok(this.set(test))
        };
        let [zero, carry, less, sign, even] = [
            flag(self, "e")?,
            flag(self, "b")?,
            flag(self, "l")?,
            flag(self, "s")?,
            flag(self, "p")?,
        ];
        let not = |this: &mut Self, v: Value| this.bin(BinOp::Xor, v, Value::Imm(1));
        let both = |this: &mut Self, x: Value, y: Value| this.bin(BinOp::And, x, y);
        let (nonzero, nocarry, more) = (not(self, zero), not(self, carry), not(self, less));
        let above = both(self, nonzero, nocarry);
        let below = both(self, nonzero, carry);
        let a = (both(self, above, more), both(self, above, less));
        let b = (both(self, below, less), both(self, below, more));
        let odd = not(self, even);
        let low = if size == 1 {
            self.bin(BinOp::Xor, odd, sign)
        } else {
            odd
        };
        let r = (low, sign);
        let top = if size >= 4 { 31 } else { 8 * size as u32 - 1 };
        for (offset, (one, negative)) in [(0u8, a), (2, b), (4, r)] {
            let negative = self.bin(BinOp::Sll, negative, Value::Imm(top));
            let words = if size == 8 {
                vec![one, negative]
            } else {
                vec![self.bin(BinOp::Or, one, negative)]
            };
            for (i, word) in words.into_iter().enumerate() {
                self.push(Op::Mov {
                    dst: Reg(SLOTS + offset + i as u8),
                    src: word,
                });
            }
        }
        Ok(())
    }

    /// The flags as the flag slots hold them.
    pub fn recorded(&self, kind: Kind, mnemonic: &str, size: u8) -> Flags {
        let words = if size == 8 { 2 } else { 1 };
        let slots = |offset: u8| -> Vec<Value> {
            (0..words)
                .map(|i| Value::Reg(Reg(SLOTS + offset + i)))
                .collect()
        };
        Flags {
            kind,
            mnemonic: mnemonic.to_string(),
            size,
            a: slots(0),
            b: slots(2),
            r: slots(4),
        }
    }

    /// Masks a narrow result so the flags see only its `size` bytes.
    pub fn narrow(&mut self, words: Vec<Value>, size: u8) -> Vec<Value> {
        self.masked(words, size)
    }
}

pub fn kind_of(mnemonic: &str) -> Kind {
    producer(mnemonic).unwrap_or(Kind::Opaque)
}
