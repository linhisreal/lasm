use std::collections::HashMap;

use lasm_ir::{Access, Addr, BinOp, Block, Cond as IrCond, Diagnostic, Op, Reg, Value, WideOp};

use super::flags::{Fusion, Test};
use super::pointers::Signs;
use super::sve::{self, SHORT};
use super::{FIRST_TEMP, LAST_TEMP, SP, xlo};
use crate::a64::parser::{Extend, Gpr, Instruction, Item, ItemKind, PC, Shift, ZR};
use crate::common::Isa;

/// A register value as its words, low first: one for a `w` register, two for an `x` register.
pub(crate) type Words = Vec<Value>;

pub(crate) const ZERO: Value = Value::Imm(0);

/// Lowers one instruction into `ops`, using fresh temps from `FIRST_TEMP`.
pub(crate) struct Lowerer<'a> {
    pub(crate) item: &'a Item,
    pub(crate) pc: Addr,
    pub(crate) symbols: &'a HashMap<String, Addr>,
    pub(crate) ops: Vec<Op>,
    next_temp: u16,
    /// The flag producer an earlier instruction of this block left for fused readers.
    pub(crate) fusion: Option<Fusion>,
    /// `Some` once this instruction writes the flags, holding what fused readers may use.
    pub(crate) produced: Option<Option<Fusion>>,
    pub(crate) access: Option<Access>,
    pub(crate) isa: Isa,
    /// While set, register writes happen only where the test holds: an A32 conditional instruction.
    pub(crate) guard: Option<Test>,
    /// This instruction is Thumb, so `pc` reads 4 ahead instead of 8.
    pub(crate) thumb: bool,
    /// The program has Thumb code, so a branch through a register may carry the Thumb bit.
    pub(crate) interworks: bool,
    /// Jumps to registers drop the Thumb bit even through `lr`, which calls set.
    pub(crate) odd_links: bool,
    /// Jumps to registers may lead to code the program wrote, so they keep the Thumb bit.
    pub(crate) rewrites: bool,
    /// The address after this instruction.
    pub(crate) next: Addr,
    /// Where the literal this loads is, if the program may change it.
    pub(crate) pool: Option<Addr>,
    /// What a call leaves in `lr`.
    pub(crate) link: Addr,
    pub(crate) float_mode: u32,
    /// `Some` while the words a vector instruction writes go here and not to its register.
    pub(crate) caught: Option<Words>,
    /// The same for the words of a whole SVE register.
    pub(crate) kept: Option<Words>,
    /// Float results that aren't numbers become the default NaN and nothing is raised, as in `za`.
    pub(crate) one_nan: bool,
    /// The bytes of an SVE vector.
    pub(crate) vector: u8,
    /// How many of them are being worked on: all, or one 128-bit half.
    pub(crate) span: u8,
    /// While that is a half, its bits of the predicates the instruction names.
    pub(crate) halves: Vec<(u8, Value)>,
    /// Whether the runtime runs the instructions on scalable vectors.
    pub(crate) interprets: bool,
    /// Where SME's `za` is in memory.
    pub(crate) za: Addr,
    /// Whether the program has memory tags.
    pub(crate) tagged: bool,
    /// The predicate, and the bytes of its lanes, that says which lanes' exceptions count.
    pub(crate) raising: Option<(Value, u8)>,
    /// The lane being worked out.
    pub(crate) at: u8,
    /// The program reads or writes the floating-point control or status register.
    pub(crate) tracks: bool,
    /// The program reads A32's GE flags, and its Q flag.
    pub(crate) sees_ge: bool,
    pub(crate) sees_q: bool,
    /// The program sets `tpidr_el0`, which is 0 otherwise.
    pub(crate) thread: bool,
    pub(crate) signs: Signs,
    /// A second block this instruction needs, at an address inside it.
    pub(crate) extra: Option<Block>,
}

/// The slot of a general register's low word; `None` for the zero register.
pub(crate) fn slot(g: Gpr) -> Option<Reg> {
    match g.n {
        ZR | PC => None,
        crate::a64::parser::SP => Some(Reg(SP)),
        n => Some(xlo(n)),
    }
}

impl<'a> Lowerer<'a> {
    pub(crate) fn new(
        item: &'a Item,
        pc: Addr,
        symbols: &'a HashMap<String, Addr>,
        fusion: Option<Fusion>,
    ) -> Self {
        Lowerer {
            item,
            pc,
            symbols,
            ops: Vec::new(),
            next_temp: FIRST_TEMP,
            fusion,
            produced: None,
            access: None,
            isa: Isa::A64,
            guard: None,
            thumb: false,
            interworks: false,
            odd_links: false,
            rewrites: false,
            next: pc + 4,
            pool: None,
            link: pc + 4,
            float_mode: 0,
            caught: None,
            kept: None,
            one_nan: false,
            vector: SHORT,
            span: SHORT,
            halves: Vec::new(),
            interprets: false,
            za: 0,
            tagged: false,
            raising: None,
            at: 0,
            tracks: false,
            sees_ge: false,
            sees_q: false,
            thread: false,
            signs: Signs::Nothing,
            extra: None,
        }
    }

    /// The fused producer the next instruction sees: this one's, or the old one if nothing it reads changed.
    pub(crate) fn fusion_after(&mut self, ops: &[Op]) -> Option<Fusion> {
        if let Some(produced) = self.produced.take() {
            return produced;
        }
        let fusion = self.fusion.take()?;
        let reads = fusion.reads();
        let clobbered = ops.iter().flat_map(Op::writes).any(|w| reads.contains(&w));
        (!clobbered).then_some(fusion)
    }

    pub(crate) fn mnemonic(&self) -> &str {
        match &self.item.kind {
            ItemKind::Instr(Instruction { mnemonic, .. }) => mnemonic,
            _ => "",
        }
    }

    pub(crate) fn error(&self, message: impl Into<String>) -> Diagnostic {
        Diagnostic::new(self.item.line, self.item.col, message)
    }

    pub(crate) fn error_at(&self, index: usize, message: impl Into<String>) -> Diagnostic {
        let col = self
            .item
            .operand_cols
            .get(index)
            .copied()
            .unwrap_or(self.item.col);
        Diagnostic::new(self.item.line, col, message)
    }

    pub(crate) fn symbol(&self, index: usize, name: &str, offset: i64) -> Result<Addr, Diagnostic> {
        self.symbols
            .get(name)
            .map(|addr| addr.wrapping_add(offset as u32))
            .ok_or_else(|| self.error_at(index, format!("undefined symbol `{name}`")))
    }

    pub(crate) fn temp(&mut self) -> Reg {
        if self.next_temp == LAST_TEMP && self.vector > SHORT {
            self.next_temp = sve::MORE_TEMPS;
        }
        let t = Reg(self.next_temp);
        assert!(
            self.next_temp < LAST_TEMP || (sve::MORE_TEMPS..sve::LONG_SLOTS).contains(&t.0),
            "AArch64 lowering ran out of temps"
        );
        self.next_temp += 1;
        t
    }

    /// Where the next temp comes from, for `release`.
    pub(crate) fn mark(&self) -> u16 {
        self.next_temp
    }

    /// Hands the temps taken since `mark` out again; nothing may read them after this.
    pub(crate) fn release(&mut self, mark: u16) {
        self.next_temp = mark;
    }

    pub(crate) fn push(&mut self, op: Op) {
        self.ops.push(op);
    }

    pub(crate) fn mov(&mut self, dst: Reg, src: Value) {
        if Value::Reg(dst) == src {
            return;
        }
        match self.guard {
            Some((cond, a, b)) if dst.0 < FIRST_TEMP => self.push(Op::Select {
                dst,
                cond,
                a,
                b,
                then: src,
                otherwise: Value::Reg(dst),
            }),
            _ => self.push(Op::Mov { dst, src }),
        }
    }

    pub(crate) fn bin(&mut self, op: BinOp, a: Value, b: Value) -> Value {
        let dst = self.temp();
        self.push(Op::Bin { op, dst, a, b });
        Value::Reg(dst)
    }

    pub(crate) fn set(&mut self, cond: IrCond, a: Value, b: Value) -> Value {
        let dst = self.temp();
        self.push(Op::Set { dst, cond, a, b });
        Value::Reg(dst)
    }

    pub(crate) fn select(
        &mut self,
        (cond, a, b): (IrCond, Value, Value),
        then: Value,
        otherwise: Value,
    ) -> Value {
        if then == otherwise {
            return then;
        }
        let dst = self.temp();
        self.push(Op::Select {
            dst,
            cond,
            a,
            b,
            then,
            otherwise,
        });
        Value::Reg(dst)
    }

    pub(crate) fn wide(&mut self, op: WideOp, args: Vec<Value>, results: usize) -> Words {
        let dst: Vec<Reg> = (0..results).map(|_| self.temp()).collect();
        let words = dst.iter().map(|&r| Value::Reg(r)).collect();
        self.push(Op::Wide { op, dst, args });
        words
    }

    // Registers.

    pub(crate) fn pc_value(&self) -> u32 {
        crate::a32::native::pc_value(self.pc, self.thumb, false)
    }

    pub(crate) fn read(&self, g: Gpr) -> Words {
        if g.n == PC {
            return vec![Value::Imm(self.pc_value())];
        }
        let words = if g.wide { 2 } else { 1 };
        match slot(g) {
            None => vec![ZERO; words],
            Some(lo) => (0..words as u16)
                .map(|w| Value::Reg(Reg(lo.0 + w)))
                .collect(),
        }
    }

    /// Writes `words` to `g`; a `w` write clears the high word, and `xzr` drops it.
    pub(crate) fn write(&mut self, g: Gpr, words: &[Value]) {
        let Some(lo) = slot(g) else { return };
        // A32 registers are one word; their high slots are never read.
        if self.isa == Isa::A32 {
            self.mov(lo, words[0]);
            return;
        }
        let hi = if g.wide {
            words.get(1).copied().unwrap_or(ZERO)
        } else {
            ZERO
        };
        // `lsl x0, x0, #32` moves the low word up before it goes.
        let hi = if hi == Value::Reg(lo) && words[0] != hi {
            self.bin(BinOp::Or, hi, ZERO)
        } else {
            hi
        };
        self.mov(lo, words[0]);
        self.mov(Reg(lo.0 + 1), hi);
    }

    pub(crate) fn imm(&self, value: i64, wide: bool) -> Words {
        if wide {
            vec![Value::Imm(value as u32), Value::Imm((value >> 32) as u32)]
        } else {
            vec![Value::Imm(value as u32)]
        }
    }

    // Integer arithmetic on one or two words.

    pub(crate) fn add(&mut self, a: &[Value], b: &[Value]) -> Words {
        let lo = self.bin(BinOp::Add, a[0], b[0]);
        if a.len() == 1 {
            return vec![lo];
        }
        let carry = self.set(IrCond::Ltu, lo, a[0]);
        let hi = self.bin(BinOp::Add, a[1], b[1]);
        let hi = self.bin(BinOp::Add, hi, carry);
        vec![lo, hi]
    }

    pub(crate) fn sub(&mut self, a: &[Value], b: &[Value]) -> Words {
        let lo = self.bin(BinOp::Sub, a[0], b[0]);
        if a.len() == 1 {
            return vec![lo];
        }
        let borrow = self.set(IrCond::Ltu, a[0], b[0]);
        let hi = self.bin(BinOp::Sub, a[1], b[1]);
        let hi = self.bin(BinOp::Sub, hi, borrow);
        vec![lo, hi]
    }

    pub(crate) fn logic(&mut self, op: BinOp, a: &[Value], b: &[Value]) -> Words {
        a.iter().zip(b).map(|(&x, &y)| self.bin(op, x, y)).collect()
    }

    pub(crate) fn not(&mut self, a: &[Value]) -> Words {
        let ones = vec![Value::Imm(u32::MAX); a.len()];
        self.logic(BinOp::Xor, a, &ones)
    }

    pub(crate) fn neg(&mut self, a: &[Value]) -> Words {
        let zero = vec![ZERO; a.len()];
        self.sub(&zero, a)
    }

    /// `a` times `b`, keeping as many words as they have.
    pub(crate) fn mul(&mut self, a: &[Value], b: &[Value]) -> Words {
        let lo = self.bin(BinOp::Mul, a[0], b[0]);
        if a.len() == 1 {
            return vec![lo];
        }
        let carry = self.bin(BinOp::Mulhu, a[0], b[0]);
        let cross = self.bin(BinOp::Mul, a[0], b[1]);
        let hi = self.bin(BinOp::Add, carry, cross);
        let cross = self.bin(BinOp::Mul, a[1], b[0]);
        let hi = self.bin(BinOp::Add, hi, cross);
        vec![lo, hi]
    }

    /// The high 64 bits of the 128-bit product of two 64-bit values.
    pub(crate) fn mul_high(&mut self, a: &[Value], b: &[Value], signed: bool) -> Words {
        let (a0, a1, b0, b1) = (a[0], a[1], b[0], b[1]);
        // Column 1: the high word of a0*b0 plus the low words of the cross products.
        let p00 = self.bin(BinOp::Mulhu, a0, b0);
        let p01 = self.bin(BinOp::Mul, a0, b1);
        let p10 = self.bin(BinOp::Mul, a1, b0);
        let s1 = self.bin(BinOp::Add, p00, p01);
        let c1 = self.set(IrCond::Ltu, s1, p00);
        let s2 = self.bin(BinOp::Add, s1, p10);
        let c2 = self.set(IrCond::Ltu, s2, s1);
        let carry = self.bin(BinOp::Add, c1, c2);
        // Columns 2 and 3: a1*b1 plus the high words of the cross products and the carry.
        let h01 = self.bin(BinOp::Mulhu, a0, b1);
        let h10 = self.bin(BinOp::Mulhu, a1, b0);
        let l11 = self.bin(BinOp::Mul, a1, b1);
        let h11 = self.bin(BinOp::Mulhu, a1, b1);
        let mut lo = l11;
        let mut hi = h11;
        for part in [h01, h10, carry] {
            let sum = self.bin(BinOp::Add, lo, part);
            let c = self.set(IrCond::Ltu, sum, lo);
            hi = self.bin(BinOp::Add, hi, c);
            lo = sum;
        }
        let mut high = vec![lo, hi];
        if signed {
            // Signed high = unsigned high - (a < 0 ? b : 0) - (b < 0 ? a : 0).
            for (x, y) in [(a, b), (b, a)] {
                let negative = (IrCond::Lt, x[1], ZERO);
                let lo = self.select(negative, y[0], ZERO);
                let hi = self.select(negative, y[1], ZERO);
                high = self.sub(&high, &[lo, hi]);
            }
        }
        high
    }

    // Shifts.

    /// `a` shifted by a constant; the amount is taken modulo the width.
    pub(crate) fn shift_const(&mut self, kind: Shift, a: &[Value], amount: u32) -> Words {
        if a.len() == 1 {
            let k = amount % 32;
            if k == 0 {
                return a.to_vec();
            }
            let x = a[0];
            return vec![match kind {
                Shift::Lsl => self.bin(BinOp::Sll, x, Value::Imm(k)),
                Shift::Lsr => self.bin(BinOp::Srl, x, Value::Imm(k)),
                Shift::Asr => self.bin(BinOp::Sra, x, Value::Imm(k)),
                Shift::Ror => {
                    let right = self.bin(BinOp::Srl, x, Value::Imm(k));
                    let left = self.bin(BinOp::Sll, x, Value::Imm(32 - k));
                    self.bin(BinOp::Or, right, left)
                }
            }];
        }
        let k = amount % 64;
        let (lo, hi) = (a[0], a[1]);
        if k == 0 {
            return a.to_vec();
        }
        let imm = Value::Imm;
        match kind {
            Shift::Lsl if k < 32 => {
                let new_lo = self.bin(BinOp::Sll, lo, imm(k));
                let up = self.bin(BinOp::Sll, hi, imm(k));
                let carried = self.bin(BinOp::Srl, lo, imm(32 - k));
                vec![new_lo, self.bin(BinOp::Or, up, carried)]
            }
            Shift::Lsl => vec![ZERO, self.shift_word(BinOp::Sll, lo, k - 32)],
            Shift::Lsr | Shift::Asr if k < 32 => {
                let down = self.bin(BinOp::Srl, lo, imm(k));
                let carried = self.bin(BinOp::Sll, hi, imm(32 - k));
                let new_lo = self.bin(BinOp::Or, down, carried);
                let op = if kind == Shift::Lsr {
                    BinOp::Srl
                } else {
                    BinOp::Sra
                };
                vec![new_lo, self.bin(op, hi, imm(k))]
            }
            Shift::Lsr => vec![self.shift_word(BinOp::Srl, hi, k - 32), ZERO],
            Shift::Asr => {
                let sign = self.bin(BinOp::Sra, hi, imm(31));
                vec![self.shift_word(BinOp::Sra, hi, k - 32), sign]
            }
            Shift::Ror => {
                // Rotating by 32 or more swaps the words first.
                let (lo, hi, k) = if k >= 32 {
                    (hi, lo, k - 32)
                } else {
                    (lo, hi, k)
                };
                if k == 0 {
                    return vec![lo, hi];
                }
                let a = self.bin(BinOp::Srl, lo, imm(k));
                let b = self.bin(BinOp::Sll, hi, imm(32 - k));
                let c = self.bin(BinOp::Srl, hi, imm(k));
                let d = self.bin(BinOp::Sll, lo, imm(32 - k));
                vec![self.bin(BinOp::Or, a, b), self.bin(BinOp::Or, c, d)]
            }
        }
    }

    fn shift_word(&mut self, op: BinOp, x: Value, k: u32) -> Value {
        if k == 0 {
            x
        } else {
            self.bin(op, x, Value::Imm(k))
        }
    }

    /// `a` shifted by a register amount, taken modulo the width as A64 does.
    pub(crate) fn shift_var(&mut self, kind: Shift, a: &[Value], amount: Value) -> Words {
        if a.len() == 1 {
            let s = self.bin(BinOp::And, amount, Value::Imm(31));
            let x = a[0];
            return vec![match kind {
                Shift::Lsl => self.bin(BinOp::Sll, x, s),
                Shift::Lsr => self.bin(BinOp::Srl, x, s),
                Shift::Asr => self.bin(BinOp::Sra, x, s),
                Shift::Ror => {
                    let right = self.bin(BinOp::Srl, x, s);
                    let back = self.bin(BinOp::Sub, Value::Imm(32), s);
                    let back = self.bin(BinOp::And, back, Value::Imm(31));
                    let left = self.bin(BinOp::Sll, x, back);
                    self.bin(BinOp::Or, right, left)
                }
            }];
        }
        let s = self.bin(BinOp::And, amount, Value::Imm(63));
        let op = match kind {
            Shift::Lsl => WideOp::Shl,
            Shift::Lsr => WideOp::Shr,
            Shift::Asr => WideOp::Sar,
            Shift::Ror => WideOp::Ror,
        };
        self.wide(op, vec![a[0], a[1], s, Value::Imm(64)], 2)
    }

    // Extends.

    /// The low `bytes` of `a`, zero- or sign-extended to `words` words.
    pub(crate) fn extend(&mut self, a: &[Value], bytes: u8, signed: bool, words: usize) -> Words {
        let lo = match bytes {
            1 | 2 if signed => {
                let shift = Value::Imm(32 - 8 * bytes as u32);
                let up = self.bin(BinOp::Sll, a[0], shift);
                self.bin(BinOp::Sra, up, shift)
            }
            1 => self.bin(BinOp::And, a[0], Value::Imm(0xFF)),
            2 => self.bin(BinOp::And, a[0], Value::Imm(0xFFFF)),
            _ => a[0],
        };
        if words == 1 {
            return vec![lo];
        }
        let hi = match bytes {
            8 => a.get(1).copied().unwrap_or(ZERO),
            _ if signed => self.bin(BinOp::Sra, lo, Value::Imm(31)),
            _ => ZERO,
        };
        vec![lo, hi]
    }

    pub(crate) fn extend_by(&mut self, a: &[Value], ext: Extend, words: usize) -> Words {
        let (bytes, signed) = ext.width();
        self.extend(a, bytes, signed, words)
    }

    /// A 0 or 1 that says whether a one- or two-word value is zero.
    pub(crate) fn is_zero(&mut self, a: &[Value]) -> (IrCond, Value, Value) {
        if a.len() == 1 {
            return (IrCond::Eq, a[0], ZERO);
        }
        let any = self.bin(BinOp::Or, a[0], a[1]);
        (IrCond::Eq, any, ZERO)
    }
}
