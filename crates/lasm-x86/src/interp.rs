use std::cmp::Ordering;
use std::collections::HashMap;

use lasm_ir::{BinOp, Cond, DATA_BASE, FloatOp, Op, Program, SimdOp, Terminator, Value, WideOp};

pub const MEMORY: usize = 0x10000;

#[derive(Debug)]
pub struct Machine {
    pub r: Vec<u32>,
    pub mem: Vec<u8>,
    pub out: Vec<u8>,
    pub exit: Option<i32>,
    pub dispatches: usize,
    read_only: std::ops::Range<usize>,
}

impl Machine {
    pub fn reg64(&self, slot: usize) -> u64 {
        self.r[slot] as u64 | (self.r[slot + 1] as u64) << 32
    }
}

pub fn run(src: &str) -> Result<Machine, String> {
    let program = crate::compile(src).map_err(|d| d.to_string())?;
    lasm_ir::check::check(&program)?;
    let mut optimized = program.clone();
    crate::optimize(&mut optimized);
    lasm_ir::check::check(&optimized)?;
    let plain = execute(&program);
    same(&plain, &execute(&optimized))?;
    plain
}

// Registers are compared only after a return to 0, where every one of them is live.
fn same(a: &Result<Machine, String>, b: &Result<Machine, String>) -> Result<(), String> {
    let agree = match (a, b) {
        (Ok(a), Ok(b)) => {
            a.out == b.out
                && a.exit == b.exit
                && a.mem == b.mem
                && (a.exit.is_some() || a.r[..170] == b.r[..170])
        }
        (Err(a), Err(b)) => a == b,
        _ => false,
    };
    if agree {
        Ok(())
    } else {
        let show = |m: &Result<Machine, String>| match m {
            Ok(m) => format!(
                "exit {:?}, out {:?}, r {:x?}",
                m.exit,
                String::from_utf8_lossy(&m.out),
                &m.r[..32]
            ),
            Err(e) => e.clone(),
        };
        Err(format!(
            "optimized run differs:\n  plain {}\n  opt   {}",
            show(a),
            show(b)
        ))
    }
}

pub fn execute(program: &Program) -> Result<Machine, String> {
    let mut m = Machine {
        r: vec![0; 256],
        mem: vec![0; MEMORY],
        out: Vec::new(),
        exit: None,
        dispatches: 0,
        read_only: program.rodata.start as usize..program.rodata.end as usize,
    };
    let base = DATA_BASE as usize;
    m.mem[base..base + program.data.len()].copy_from_slice(&program.data);
    m.r[8] = (MEMORY - 8) as u32;
    let blocks: HashMap<u32, usize> = program
        .blocks
        .iter()
        .enumerate()
        .map(|(i, b)| (b.addr, i))
        .collect();
    let mut pc = program.entry;
    for _ in 0..1_000_000 {
        m.dispatches += 1;
        if pc == 0 {
            m.exit = Some(m.r[0] as i32);
            return Ok(m);
        }
        let block = &program.blocks[*blocks
            .get(&pc)
            .ok_or(format!("jump to {pc:#x}, which is not an instruction"))?];
        let mut exit = None;
        for op in &block.ops {
            if let Op::Exit { cond, a, b, target } = *op {
                if test(cond, val(&m, a), val(&m, b)) {
                    exit = Some(target);
                    break;
                }
            } else if !step(&mut m, op)? {
                return Ok(m);
            }
        }
        if let Some(target) = exit {
            pc = target;
            continue;
        }
        pc = match block.term {
            Terminator::Jump(a) | Terminator::Next(a) => a,
            Terminator::Branch {
                cond,
                a,
                b,
                target,
                fallthrough,
            } => {
                if test(cond, val(&m, a), val(&m, b)) {
                    target
                } else {
                    fallthrough
                }
            }
            Terminator::JumpIndirect { base, offset, link } => {
                let target = m.r[base.0 as usize].wrapping_add(offset as u32) & !1;
                if let Some((r, a)) = link {
                    m.r[r.0 as usize] = a;
                }
                target
            }
            Terminator::EndOfText => return Err("ran past the end of .text".into()),
        };
    }
    Err("did not finish".into())
}

fn val(m: &Machine, v: Value) -> u32 {
    match v {
        Value::Reg(r) => m.r[r.0 as usize],
        Value::Imm(i) => i,
    }
}

fn test(cond: Cond, a: u32, b: u32) -> bool {
    let (sa, sb) = (a as i32, b as i32);
    match cond {
        Cond::Eq => a == b,
        Cond::Ne => a != b,
        Cond::Lt => sa < sb,
        Cond::Ge => sa >= sb,
        Cond::Gt => sa > sb,
        Cond::Le => sa <= sb,
        Cond::Ltu => a < b,
        Cond::Geu => a >= b,
        Cond::Gtu => a > b,
        Cond::Leu => a <= b,
    }
}

fn addr(m: &Machine, base: u8, offset: i32, size: usize) -> Result<usize, String> {
    let a = m.r[base as usize].wrapping_add(offset as u32) as usize;
    if a < DATA_BASE as usize || a + size > MEMORY {
        return Err(format!("memory access at {a:#010x} is out of bounds"));
    }
    Ok(a)
}

fn bin(op: BinOp, a: u32, b: u32) -> u32 {
    let (sa, sb) = (a as i32, b as i32);
    match op {
        BinOp::Add => a.wrapping_add(b),
        BinOp::Sub => a.wrapping_sub(b),
        BinOp::And => a & b,
        BinOp::Or => a | b,
        BinOp::Xor => a ^ b,
        BinOp::Sll => a << (b % 32),
        BinOp::Srl => a >> (b % 32),
        BinOp::Sra => (sa >> (b % 32)) as u32,
        BinOp::Slt => (sa < sb) as u32,
        BinOp::Sltu => (a < b) as u32,
        BinOp::Mul => a.wrapping_mul(b),
        BinOp::Mulh => ((sa as i64 * sb as i64) >> 32) as u32,
        BinOp::Mulhsu => ((sa as i64 * b as i64) >> 32) as u32,
        BinOp::Mulhu => ((a as u64 * b as u64) >> 32) as u32,
        BinOp::Div if b == 0 => u32::MAX,
        BinOp::Div => sa.wrapping_div(sb) as u32,
        BinOp::Divu if b == 0 => u32::MAX,
        BinOp::Divu => a / b,
        BinOp::Rem if b == 0 => a,
        BinOp::Rem => sa.wrapping_rem(sb) as u32,
        BinOp::Remu if b == 0 => a,
        BinOp::Remu => a % b,
    }
}

fn wide(op: WideOp, a: &[u32]) -> Result<Vec<u32>, String> {
    let pair = |lo: u32, hi: u32| lo as u64 | (hi as u64) << 32;
    match op {
        WideOp::DivU | WideOp::DivS => {
            let n = pair(a[0], a[1]) as u128 | (pair(a[2], a[3]) as u128) << 64;
            let d = pair(a[4], a[5]);
            let bits = a[6];
            let err = || "lasm: divide error".to_string();
            let (q, r) = if op == WideOp::DivU {
                let d = d as u128;
                if d == 0 || (n / d) >> bits != 0 {
                    return Err(err());
                }
                ((n / d) as u64, (n % d) as u64)
            } else {
                let (n, d) = (n as i128, d as i64 as i128);
                if d == 0 {
                    return Err(err());
                }
                let q = n.checked_div(d).ok_or_else(err)?;
                let limit = 1i128 << (bits - 1);
                if q >= limit || q < -limit {
                    return Err(err());
                }
                (q as u64, (n % d) as u64)
            };
            Ok(vec![q as u32, (q >> 32) as u32, r as u32, (r >> 32) as u32])
        }
        _ => {
            let bits = a[3];
            if bits == 64 {
                let v = pair(a[0], a[1]);
                let n = a[2] & 63;
                let out = match op {
                    WideOp::Shl => v << n,
                    WideOp::Shr => v >> n,
                    WideOp::Sar => ((v as i64) >> n) as u64,
                    WideOp::Rol => v.rotate_left(n),
                    _ => v.rotate_right(n),
                };
                return Ok(vec![out as u32, (out >> 32) as u32]);
            }
            let mask = if bits == 32 {
                u32::MAX
            } else {
                (1 << bits) - 1
            };
            let v = a[0] & mask;
            let n = a[2] & 31;
            let out = match op {
                WideOp::Shl => (v as u64).checked_shl(n).unwrap_or(0) as u32 & mask,
                WideOp::Shr => (v as u64).checked_shr(n).unwrap_or(0) as u32,
                WideOp::Sar => {
                    let signed = ((v << (32 - bits)) as i32) >> (32 - bits);
                    (signed >> n.min(31)) as u32 & mask
                }
                _ => {
                    let n = n % bits;
                    let n = if op == WideOp::Ror && n != 0 {
                        bits - n
                    } else {
                        n
                    };
                    if n == 0 {
                        v
                    } else {
                        ((v << n) | (v >> (bits - n))) & mask
                    }
                }
            };
            Ok(vec![out, a[1]])
        }
    }
}

const IE: u32 = 1;
const DE: u32 = 2;
const ZE: u32 = 4;
const OE: u32 = 8;
const UE: u32 = 16;
const PE: u32 = 32;

/// A float format: `p` bits of precision, `emin` the exponent of the smallest subnormal's unit,
/// `emax` the largest exponent a `p`-bit integer significand can have.
#[derive(Clone, Copy)]
struct Format {
    bits: u8,
    p: u32,
    emin: i32,
    emax: i32,
}

const F64: Format = Format {
    bits: 64,
    p: 53,
    emin: -1074,
    emax: 971,
};
const F32: Format = Format {
    bits: 32,
    p: 24,
    emin: -149,
    emax: 104,
};

impl Format {
    fn of(bits: u8) -> Format {
        if bits == 64 { F64 } else { F32 }
    }
    fn sign(self) -> u64 {
        1 << (self.bits - 1)
    }
    fn exp_mask(self) -> u64 {
        (1 << (self.bits as u32 - self.p)) - 1
    }
    fn inf(self) -> u64 {
        self.exp_mask() << (self.p - 1)
    }
    fn quiet(self) -> u64 {
        1 << (self.p - 2)
    }
    fn default_nan(self) -> u64 {
        self.sign() | self.inf() | self.quiet()
    }
}

/// The control word: rounding mode, flush to zero, denormals are zero, a signaling compare, no
/// inexact exception, and the unmasked exceptions.
#[derive(Clone, Copy)]
struct Control {
    mode: u32,
    ftz: bool,
    daz: bool,
    signaling: bool,
    exact: bool,
    unmasked: u32,
}

impl Control {
    fn new(word: u32) -> Control {
        Control {
            mode: if word & 128 != 0 { 4 } else { word & 3 },
            ftz: word & 4 != 0,
            daz: word & 8 != 0,
            signaling: word & 16 != 0,
            exact: word & 32 != 0,
            unmasked: (word >> 8) & 0x3F,
        }
    }
}

/// A decoded operand worth `m * 2^e`, after denormals-are-zero.
#[derive(Clone, Copy)]
struct Num {
    raw: u64,
    neg: bool,
    m: u128,
    e: i32,
    inf: bool,
    nan: bool,
    snan: bool,
    denormal: bool,
}

fn decode(f: Format, raw: u64, daz: bool) -> Num {
    let field = (raw >> (f.p - 1)) & f.exp_mask();
    let frac = raw & ((1 << (f.p - 1)) - 1);
    let special = field == f.exp_mask();
    let subnormal = field == 0 && frac != 0;
    let flush = subnormal && daz;
    Num {
        raw: if flush { raw & f.sign() } else { raw },
        neg: raw & f.sign() != 0,
        m: if flush {
            0
        } else if field == 0 {
            frac as u128
        } else {
            (frac | 1 << (f.p - 1)) as u128
        },
        e: f.emin + field.max(1) as i32 - 1,
        inf: special && frac == 0,
        nan: special && frac != 0,
        snan: special && frac != 0 && frac & f.quiet() == 0,
        denormal: subnormal && !daz,
    }
}

fn with_sign(f: Format, neg: bool, b: u64) -> u64 {
    if neg { b | f.sign() } else { b }
}

/// `sum >> shift` and where the dropped bits sit against half a unit.
fn cut(sum: u128, shift: i32) -> (u128, Ordering, bool) {
    if shift <= 0 {
        (sum << -shift, Ordering::Less, false)
    } else if shift > 128 {
        (0, Ordering::Less, sum != 0)
    } else {
        let q = if shift == 128 { 0 } else { sum >> shift };
        let rem = sum & (u128::MAX >> (128 - shift));
        (q, rem.cmp(&(1 << (shift - 1))), rem != 0)
    }
}

fn rounds_up(mode: u32, neg: bool, q: u128, order: Ordering, inexact: bool) -> bool {
    match mode {
        1 => inexact && neg,
        2 => inexact && !neg,
        3 => false,
        4 => order != Ordering::Less,
        _ => order == Ordering::Greater || order == Ordering::Equal && q & 1 == 1,
    }
}

/// Rounds `sum * 2^base` (nonzero) into `f`, raising overflow, underflow and inexact.
fn round(f: Format, neg: bool, sum: u128, base: i32, c: Control, flags: &mut u32) -> u64 {
    let len = (128 - sum.leading_zeros()) as i32;
    let top = base + len - f.p as i32;
    let tiny = top < f.emin && {
        let (q, order, inexact) = cut(sum, top - base);
        !(top == f.emin - 1 && rounds_up(c.mode, neg, q, order, inexact) && q + 1 == 1 << f.p)
    };
    let mut qe = top.max(f.emin);
    let (mut q, order, inexact) = cut(sum, qe - base);
    if rounds_up(c.mode, neg, q, order, inexact) {
        q += 1;
        if q == 1 << f.p {
            q >>= 1;
            qe += 1;
        }
    }
    if qe > f.emax {
        *flags |= OE | PE;
        let to_inf = match c.mode {
            1 => neg,
            2 => !neg,
            3 => false,
            _ => true,
        };
        return with_sign(f, neg, if to_inf { f.inf() } else { f.inf() - 1 });
    }
    if tiny {
        if c.ftz && c.unmasked & UE == 0 {
            *flags |= UE | PE;
            return with_sign(f, neg, 0);
        }
        if inexact || c.unmasked & UE != 0 {
            *flags |= UE;
        }
    }
    if inexact {
        *flags |= PE;
    }
    with_sign(f, neg, (((qe - f.emin) as u64) << (f.p - 1)) + q as u64)
}

/// The quieted first NaN, raising invalid if any operand is signaling.
fn nan_of(f: Format, ops: &[Num], flags: &mut u32) -> Option<u64> {
    if ops.iter().any(|n| n.snan) {
        *flags |= IE;
    }
    ops.iter().find(|n| n.nan).map(|n| n.raw | f.quiet())
}

fn denormals(ops: &[Num], flags: &mut u32) {
    if ops.iter().any(|n| n.denormal) {
        *flags |= DE;
    }
}

/// Rounds `x * y + z` once; bit 0 of `neg` negates the product and bit 1 negates `z`.
fn fused(f: Format, x: Num, y: Num, z: Num, neg: u32, c: Control, flags: &mut u32) -> u64 {
    let sp = x.neg ^ y.neg ^ (neg & 1 != 0);
    let sz = z.neg ^ (neg & 2 != 0);
    if x.inf || y.inf {
        if (!x.inf && x.m == 0) || (!y.inf && y.m == 0) || (z.inf && sz != sp) {
            *flags |= IE;
            return f.default_nan();
        }
        return with_sign(f, sp, f.inf());
    }
    if z.inf {
        return with_sign(f, sz, f.inf());
    }
    if x.m == 0 || y.m == 0 {
        if z.m != 0 {
            return round(f, sz, z.m, z.e, c, flags);
        }
        return with_sign(f, if sp == sz { sp } else { c.mode == 1 }, 0);
    }
    let product = x.m * y.m;
    let ep = x.e + y.e;
    let top = |m: u128, e: i32| e + (128 - m.leading_zeros()) as i32;
    let base = if z.m == 0 {
        top(product, ep)
    } else {
        top(product, ep).max(top(z.m, z.e))
    } - 116;
    let align = |m: u128, e: i32| -> u128 {
        let d = e - base;
        if m == 0 {
            0
        } else if d >= 0 {
            m << d
        } else if -d >= 128 {
            1
        } else {
            m >> -d | (m & ((1 << -d) - 1) != 0) as u128
        }
    };
    let (a, b) = (align(product, ep), align(z.m, z.e));
    let (sum, negative) = if sp == sz {
        (a + b, sp)
    } else if a >= b {
        (a - b, sp)
    } else {
        (b - a, sz)
    };
    if sum == 0 {
        return with_sign(f, c.mode == 1, 0);
    }
    round(f, negative, sum, base, c, flags)
}

fn normalized(n: Num) -> (u128, i32) {
    let shift = n.m.leading_zeros() as i32 - 64;
    (n.m << shift, n.e - shift)
}

fn divide(f: Format, a: Num, b: Num, c: Control, flags: &mut u32) -> u64 {
    let neg = a.neg ^ b.neg;
    if (a.inf && b.inf) || (a.m == 0 && !a.inf && b.m == 0 && !b.inf) {
        *flags |= IE;
        return f.default_nan();
    }
    if a.inf || (b.m == 0 && !b.inf) {
        if !a.inf {
            *flags |= ZE;
        }
        return with_sign(f, neg, f.inf());
    }
    if b.inf || a.m == 0 {
        return with_sign(f, neg, 0);
    }
    let ((ma, ea), (mb, eb)) = (normalized(a), normalized(b));
    let q = (ma << 63) / mb;
    let sticky = (ma << 63) % mb != 0;
    round(f, neg, q << 1 | sticky as u128, ea - eb - 64, c, flags)
}

fn square_root(f: Format, a: Num, c: Control, flags: &mut u32) -> u64 {
    if a.m == 0 && !a.inf {
        return with_sign(f, a.neg, 0);
    }
    if a.neg {
        *flags |= IE;
        return f.default_nan();
    }
    if a.inf {
        return f.inf();
    }
    let (m, e) = normalized(a);
    let (m, e) = if e % 2 != 0 { (m << 1, e - 1) } else { (m, e) };
    let v = m << 62;
    let r = v.isqrt();
    let sticky = r * r != v;
    round(
        f,
        false,
        r << 1 | sticky as u128,
        (e - 62) / 2 - 1,
        c,
        flags,
    )
}

/// `n` rounded to an integer by `mode`: sign, magnitude and whether it was inexact.
fn integer(n: Num, mode: u32) -> (bool, u128, bool) {
    if n.e >= 0 {
        return (n.neg, if n.e >= 64 { u128::MAX } else { n.m << n.e }, false);
    }
    let (mut q, order, inexact) = cut(n.m, -n.e);
    if rounds_up(mode, n.neg, q, order, inexact) {
        q += 1;
    }
    (n.neg, q, inexact)
}

/// Runs a float op whose last argument is the control word; the result ends with the
/// exceptions it raised.
fn approximate(op: FloatOp, x: u32) -> u32 {
    let (sign, e, m) = (x & 0x8000_0000, x >> 23 & 0xFF, x & 0x7F_FFFF);
    let root = op == FloatOp::RecipSqrt;
    if e == 0xFF {
        return match (m != 0, root && sign != 0) {
            (true, _) => x | 0x40_0000,
            (false, true) => 0xFFC0_0000,
            (false, false) => sign,
        };
    }
    if e == 0 {
        return sign | 0x7F80_0000;
    }
    let (q, biased) = if root {
        if sign != 0 {
            return 0xFFC0_0000;
        }
        let p = e as i32 - 127;
        let scale = if p & 1 != 0 { 2.0 } else { 1.0 };
        let t = 1.0 / (scale * (1.0 + ((m >> 13) as f64 + 0.5) / 1024.0)).sqrt();
        ((t * 8192.0 + 0.5).floor() as u32, 126 - (p >> 1))
    } else {
        let d = 4097 + 2 * (m >> 12) as u64;
        ((((1 << 26) + d) / (2 * d)) as u32, 253 - e as i32)
    };
    let (q, biased) = if q == 8192 {
        (4096, biased + 1)
    } else {
        (q, biased)
    };
    if biased <= 0 {
        sign
    } else {
        sign | (biased as u32) << 23 | (q - 4096) << 11
    }
}

fn exact(op: FloatOp, bits: u8, a: &[u32]) -> Result<Vec<u32>, String> {
    let f = Format::of(bits);
    let w = if bits == 64 { 2 } else { 1 };
    let c = Control::new(*a.last().expect("a control word"));
    let raw = |i: usize| -> u64 {
        if bits == 64 {
            ((a[i + 1] as u64) << 32) | a[i] as u64
        } else {
            a[i] as u64
        }
    };
    let num = |i: usize| decode(f, raw(i * w), c.daz);
    let out = |b: u64, bits: u8| -> Vec<u32> {
        if bits == 64 {
            vec![b as u32, (b >> 32) as u32]
        } else {
            vec![b as u32]
        }
    };
    let mut flags = 0;
    let fl = &mut flags;
    let words = match op {
        FloatOp::Add | FloatOp::Sub | FloatOp::Mul | FloatOp::Fma => {
            let constant = |neg: bool, m: u128, e: i32| Num {
                raw: 0,
                neg,
                m,
                e,
                inf: false,
                nan: false,
                snan: false,
                denormal: false,
            };
            let one = constant(false, 1 << (f.p - 1), 1 - f.p as i32);
            let (x, y, z, neg) = match op {
                FloatOp::Add => (num(0), one, num(1), 0),
                FloatOp::Sub => (num(0), one, num(1), 2),
                FloatOp::Mul => {
                    let (x, y) = (num(0), num(1));
                    let zero = constant(x.neg ^ y.neg, 0, f.emin);
                    (x, y, zero, 0)
                }
                _ => (num(0), num(1), num(2), a[3 * w]),
            };
            let ops: &[Num] = match op {
                FloatOp::Add | FloatOp::Sub => &[x, z],
                FloatOp::Mul => &[x, y],
                _ => &[x, y, z],
            };
            match nan_of(f, ops, fl) {
                Some(n) => out(n, bits),
                None => {
                    denormals(ops, fl);
                    out(fused(f, x, y, z, neg, c, fl), bits)
                }
            }
        }
        FloatOp::Div | FloatOp::Sqrt => {
            let ops = if op == FloatOp::Div {
                vec![num(0), num(1)]
            } else {
                vec![num(0)]
            };
            match nan_of(f, &ops, fl) {
                Some(n) => out(n, bits),
                None => {
                    denormals(&ops, fl);
                    let r = if op == FloatOp::Div {
                        divide(f, ops[0], ops[1], c, fl)
                    } else {
                        square_root(f, ops[0], c, fl)
                    };
                    out(r, bits)
                }
            }
        }
        FloatOp::Recip | FloatOp::RecipSqrt => vec![approximate(op, a[0])],
        FloatOp::Min | FloatOp::Max => {
            let (x, y) = (num(0), num(1));
            if x.nan || y.nan {
                *fl |= IE;
                out(y.raw, bits)
            } else {
                denormals(&[x, y], fl);
                let value = |n: Num| {
                    if bits == 64 {
                        f64::from_bits(n.raw)
                    } else {
                        f32::from_bits(n.raw as u32) as f64
                    }
                };
                let pick_x = if op == FloatOp::Min {
                    value(x) < value(y)
                } else {
                    value(x) > value(y)
                };
                out(if pick_x { x.raw } else { y.raw }, bits)
            }
        }
        FloatOp::Compare => {
            let (x, y) = (num(0), num(1));
            if x.nan || y.nan {
                if x.snan || y.snan || c.signaling {
                    *fl |= IE;
                }
                vec![3]
            } else {
                denormals(&[x, y], fl);
                let value = |n: Num| {
                    if bits == 64 {
                        f64::from_bits(n.raw)
                    } else {
                        f32::from_bits(n.raw as u32) as f64
                    }
                };
                vec![match value(x).partial_cmp(&value(y)) {
                    Some(Ordering::Greater) => 0,
                    Some(Ordering::Less) => 1,
                    _ => 2,
                }]
            }
        }
        FloatOp::FromInt => {
            let v = if a[2] == 64 {
                ((a[1] as u64) << 32 | a[0] as u64) as i64
            } else {
                a[0] as i32 as i64
            };
            if v == 0 {
                out(0, bits)
            } else {
                out(round(f, v < 0, v.unsigned_abs() as u128, 0, c, fl), bits)
            }
        }
        FloatOp::Truncate | FloatOp::Round => {
            let n = num(0);
            let intbits = a[w];
            let mode = if op == FloatOp::Truncate { 3 } else { c.mode };
            let (neg, q, inexact) = integer(n, mode);
            let limit = 1u128 << (intbits - 1);
            let v = if n.nan || n.inf || q > limit || (q == limit && !neg) {
                *fl |= IE;
                i64::MIN >> (64 - intbits)
            } else {
                if inexact {
                    *fl |= PE;
                }
                if neg {
                    (q as i64).wrapping_neg()
                } else {
                    q as i64
                }
            };
            let v = if intbits == 32 {
                v as u32 as u64
            } else {
                v as u64
            };
            vec![v as u32, (v >> 32) as u32]
        }
        FloatOp::Integral => {
            let n = num(0);
            if n.nan {
                if n.snan {
                    *fl |= IE;
                }
                out(n.raw | f.quiet(), bits)
            } else if n.inf || n.m == 0 || n.e >= 0 {
                out(n.raw, bits)
            } else {
                let (neg, q, inexact) = integer(n, c.mode);
                if inexact && !c.exact {
                    *fl |= PE;
                }
                let r = if q == 0 {
                    with_sign(f, neg, 0)
                } else {
                    round(f, neg, q, 0, c, &mut 0)
                };
                out(r, bits)
            }
        }
        FloatOp::Widen | FloatOp::Narrow => {
            let (to, to_bits) = if op == FloatOp::Widen {
                (F64, 64)
            } else {
                (F32, 32)
            };
            let n = num(0);
            if n.nan {
                if n.snan {
                    *fl |= IE;
                }
                let payload = (n.raw | f.quiet()) & (f.quiet() * 2 - 1);
                let payload = if to.p > f.p {
                    payload << (to.p - f.p)
                } else {
                    payload >> (f.p - to.p)
                };
                out(with_sign(to, n.neg, to.inf() | payload), to_bits)
            } else if n.inf {
                out(with_sign(to, n.neg, to.inf()), to_bits)
            } else if n.m == 0 {
                out(with_sign(to, n.neg, 0), to_bits)
            } else {
                denormals(&[n], fl);
                out(round(to, n.neg, n.m, n.e, c, fl), to_bits)
            }
        }
    };
    let flags = if flags & (IE | ZE) != 0 {
        flags & !DE
    } else {
        flags
    };
    if flags & c.unmasked != 0 {
        return Err("lasm: floating-point exception".to_string());
    }
    let mut words = words;
    words.push(flags);
    Ok(words)
}

fn float(op: FloatOp, bits: u8, a: &[u32]) -> Result<Vec<u32>, String> {
    if a.len() > op.operands(bits) {
        exact(op, bits, a)
    } else {
        exact(op, bits, &[a, &[0]].concat())
    }
}

fn step(m: &mut Machine, op: &Op) -> Result<bool, String> {
    match op {
        Op::Mov { dst, src } => m.r[dst.0 as usize] = val(m, *src),
        Op::Bin { op, dst, a, b } => m.r[dst.0 as usize] = bin(*op, val(m, *a), val(m, *b)),
        Op::Load {
            dst,
            base,
            offset,
            size,
            signed,
        } => {
            let size = *size as usize;
            let at = addr(m, base.0, *offset, size)?;
            let mut bytes = [0u8; 4];
            bytes[..size].copy_from_slice(&m.mem[at..at + size]);
            let raw = u32::from_le_bytes(bytes);
            m.r[dst.0 as usize] = match (size, signed) {
                (1, true) => raw as u8 as i8 as u32,
                (2, true) => raw as u16 as i16 as u32,
                _ => raw,
            };
        }
        Op::Store {
            src,
            base,
            offset,
            size,
        } => {
            let size = *size as usize;
            let at = addr(m, base.0, *offset, size)?;
            if at < m.read_only.end && at + size > m.read_only.start {
                return Err(format!("write to read-only memory at {at:#010x}"));
            }
            let bytes = val(m, *src).to_le_bytes();
            m.mem[at..at + size].copy_from_slice(&bytes[..size]);
        }
        Op::Source(_) => {}
        Op::Syscall { .. } => {
            let arg = |i: usize| m.r[[14, 12, 4][i]];
            match m.r[0] {
                1 => {
                    let (ptr, len) = (arg(1) as usize, arg(2) as usize);
                    let text = m.mem[ptr..ptr + len].to_vec();
                    m.out.extend(text);
                    m.r[0] = len as u32;
                    m.r[1] = 0;
                }
                60 | 231 => {
                    m.exit = Some(arg(0) as i32);
                    return Ok(false);
                }
                n => return Err(format!("unknown syscall {n}")),
            }
        }
        Op::Set { dst, cond, a, b } => {
            m.r[dst.0 as usize] = test(*cond, val(m, *a), val(m, *b)) as u32
        }
        Op::Select {
            dst,
            cond,
            a,
            b,
            then,
            otherwise,
        } => {
            let pick = if test(*cond, val(m, *a), val(m, *b)) {
                then
            } else {
                otherwise
            };
            m.r[dst.0 as usize] = val(m, *pick);
        }
        Op::Wide { op, dst, args } => {
            let args: Vec<u32> = args.iter().map(|&v| val(m, v)).collect();
            for (d, v) in dst.iter().zip(wide(*op, &args)?) {
                m.r[d.0 as usize] = v;
            }
        }
        Op::Float {
            op,
            bits,
            dst,
            args,
        } => {
            let args: Vec<u32> = args.iter().map(|&v| val(m, v)).collect();
            for (d, v) in dst.iter().zip(float(*op, *bits, &args)?) {
                m.r[d.0 as usize] = v;
            }
        }
        Op::Simd {
            op,
            bits,
            dst,
            args,
        } => {
            let args: Vec<u32> = args.iter().map(|&v| val(m, v)).collect();
            for (d, v) in dst.iter().zip(simd(*op, *bits as u32, &args)) {
                m.r[d.0 as usize] = v;
            }
        }
        Op::Trap(message) => return Err(format!("lasm: {message}")),
        Op::Clock { .. } => return Err("the x86 lowering emits no clock".into()),
        Op::Exit { .. } => {}
    }
    Ok(true)
}

fn vector(w: &[u32]) -> u128 {
    w.iter()
        .take(4)
        .enumerate()
        .fold(0, |v, (i, &x)| v | (x as u128) << (32 * i))
}

fn words(v: u128) -> Vec<u32> {
    (0..4).map(|i| (v >> (32 * i)) as u32).collect()
}

fn mask(bits: u32) -> u64 {
    if bits == 64 {
        u64::MAX
    } else {
        (1 << bits) - 1
    }
}

fn elements(v: u128, bits: u32) -> Vec<u64> {
    (0..128 / bits)
        .map(|i| (v >> (bits * i)) as u64 & mask(bits))
        .collect()
}

fn join(e: &[u64], bits: u32) -> u128 {
    e.iter().enumerate().fold(0, |v, (i, &x)| {
        v | ((x & mask(bits)) as u128) << (bits as usize * i)
    })
}

fn signed(x: u64, bits: u32) -> i64 {
    ((x << (64 - bits)) as i64) >> (64 - bits)
}

fn saturate(x: i64, bits: u32, unsigned: bool) -> u64 {
    let (lo, hi) = if unsigned {
        (0, (1i64 << bits) - 1)
    } else {
        (-(1i64 << (bits - 1)), (1i64 << (bits - 1)) - 1)
    };
    x.clamp(lo, hi) as u64 & mask(bits)
}

fn simd(op: SimdOp, bits: u32, a: &[u32]) -> Vec<u32> {
    if op == SimdOp::CmpStr {
        return compare_strings(bits, a);
    }
    if let Some(out) = crypto(op, bits, a) {
        return out;
    }
    if op == SimdOp::Permute8 {
        return (0..8).map(|i| a[(a[8 + i] & 7) as usize]).collect();
    }
    if op == SimdOp::Test {
        let n = a.len() / 2;
        let sign = |x: u32, i: usize| match bits {
            32 => x & 0x8000_0000,
            64 if i % 2 == 1 => x & 0x8000_0000,
            64 => 0,
            _ => x,
        };
        let zf = (0..n).all(|i| sign(a[i] & a[n + i], i) == 0);
        let cf = (0..n).all(|i| sign(!a[i] & a[n + i], i) == 0);
        return vec![2 * zf as u32 + cf as u32];
    }
    let x = vector(a);
    let y = vector(a.get(4..).unwrap_or(&[]));
    let ea = elements(x, bits);
    let eb = elements(y, bits);
    let n = ea.len();
    let pairwise = |f: &dyn Fn(u64, u64) -> u64| {
        let e: Vec<u64> = ea.iter().zip(&eb).map(|(&p, &q)| f(p, q)).collect();
        words(join(&e, bits))
    };
    let s = |v: u64| signed(v, bits);
    let m = mask(bits);
    let lanes = |f: &dyn Fn(usize) -> u64, out_bits: u32| {
        let e: Vec<u64> = (0..128 / out_bits as usize).map(f).collect();
        words(join(&e, out_bits))
    };
    match op {
        SimdOp::Add => pairwise(&|p, q| p.wrapping_add(q)),
        SimdOp::Sub => pairwise(&|p, q| p.wrapping_sub(q)),
        SimdOp::AddS => pairwise(&|p, q| saturate(s(p) + s(q), bits, false)),
        SimdOp::SubS => pairwise(&|p, q| saturate(s(p) - s(q), bits, false)),
        SimdOp::AddU => pairwise(&|p, q| saturate(p as i64 + q as i64, bits, true)),
        SimdOp::SubU => pairwise(&|p, q| saturate(p as i64 - q as i64, bits, true)),
        SimdOp::MulLo => pairwise(&|p, q| p.wrapping_mul(q)),
        SimdOp::MulHi => pairwise(&|p, q| ((s(p) * s(q)) >> bits) as u64),
        SimdOp::MulHiU => pairwise(&|p, q| (p * q) >> bits),
        SimdOp::MulHrs => pairwise(&|p, q| ((((s(p) * s(q)) >> 14) + 1) >> 1) as u64),
        SimdOp::MulWide | SimdOp::MulWideS => lanes(
            &|i| {
                let (p, q) = (ea[2 * i], eb[2 * i]);
                if op == SimdOp::MulWide {
                    p * q
                } else {
                    (s(p) * s(q)) as u64
                }
            },
            64,
        ),
        SimdOp::MaddWd => lanes(
            &|i| (s(ea[2 * i]) * s(eb[2 * i]) + s(ea[2 * i + 1]) * s(eb[2 * i + 1])) as u64,
            32,
        ),
        SimdOp::MaddUbs => lanes(
            &|i| {
                let sum = ea[2 * i] as i64 * s(eb[2 * i]) + ea[2 * i + 1] as i64 * s(eb[2 * i + 1]);
                saturate(sum, 16, false)
            },
            16,
        ),
        SimdOp::Eq => pairwise(&|p, q| if p == q { m } else { 0 }),
        SimdOp::Gt => pairwise(&|p, q| if s(p) > s(q) { m } else { 0 }),
        SimdOp::Min => pairwise(&|p, q| if s(p) < s(q) { p } else { q }),
        SimdOp::Max => pairwise(&|p, q| if s(p) > s(q) { p } else { q }),
        SimdOp::MinU => pairwise(&|p, q| p.min(q)),
        SimdOp::MaxU => pairwise(&|p, q| p.max(q)),
        SimdOp::Abs => pairwise(&|p, _| s(p).unsigned_abs()),
        SimdOp::Sign => pairwise(&|p, q| match s(q).signum() {
            -1 => p.wrapping_neg(),
            0 => 0,
            _ => p,
        }),
        SimdOp::Avg => pairwise(&|p, q| (p + q + 1) >> 1),
        SimdOp::Sad => lanes(
            &|i| {
                if i % 4 != 0 {
                    return 0;
                }
                let h = i / 4 * 8;
                (h..h + 8).map(|j| ea[j].abs_diff(eb[j])).sum()
            },
            16,
        ),
        SimdOp::Shl | SimdOp::Shr | SimdOp::Sar => {
            let count = a[4] as u64 | (a[5] as u64) << 32;
            pairwise(&|p, _| shift(op, p, count, bits))
        }
        SimdOp::ShlV | SimdOp::ShrV | SimdOp::SarV => {
            let op = match op {
                SimdOp::ShlV => SimdOp::Shl,
                SimdOp::ShrV => SimdOp::Shr,
                _ => SimdOp::Sar,
            };
            pairwise(&|p, q| shift(op, p, q, bits))
        }
        SimdOp::ShlBytes | SimdOp::ShrBytes => {
            let k = a[4].min(16) * 8;
            let v = match (op, k) {
                (_, 128) => 0,
                (SimdOp::ShlBytes, k) => x << k,
                (_, k) => x >> k,
            };
            words(v)
        }
        SimdOp::PackS | SimdOp::PackU => {
            let half = bits / 2;
            let e: Vec<u64> = ea
                .iter()
                .chain(&eb)
                .map(|&v| saturate(s(v), half, op == SimdOp::PackU))
                .collect();
            words(join(&e, half))
        }
        SimdOp::UnpackLo | SimdOp::UnpackHi => {
            let start = if op == SimdOp::UnpackLo { 0 } else { n / 2 };
            let e: Vec<u64> = (start..start + n / 2)
                .flat_map(|i| [ea[i], eb[i]])
                .collect();
            words(join(&e, bits))
        }
        SimdOp::ShuffleBytes => pairwise_index(&ea, &eb, |i| {
            if eb[i] & 0x80 != 0 {
                0
            } else {
                ea[(eb[i] & 15) as usize]
            }
        }),
        SimdOp::MpSad => {
            let (from, block) = (4 * (a[8] as usize >> 2 & 1), 4 * (a[8] as usize & 3));
            let sums: Vec<u64> = (0..8)
                .map(|i| {
                    (0..4)
                        .map(|j| ea[from + i + j].abs_diff(eb[block + j]))
                        .sum()
                })
                .collect();
            words(join(&sums, 16))
        }
        SimdOp::AlignRight => {
            let k = a[8] as usize;
            let both = [eb.clone(), ea.clone()].concat();
            let e: Vec<u64> = (0..16).map(|i| *both.get(i + k).unwrap_or(&0)).collect();
            words(join(&e, 8))
        }
        SimdOp::ShuffleLow | SimdOp::ShuffleHigh => {
            let imm = a[4] as usize;
            let base = if op == SimdOp::ShuffleLow { 0 } else { 4 };
            let mut e = ea.clone();
            for i in 0..4 {
                e[base + i] = ea[base + ((imm >> (2 * i)) & 3)];
            }
            words(join(&e, bits))
        }
        SimdOp::HAdd | SimdOp::HSub | SimdOp::HAddS | SimdOp::HSubS => {
            let both = [ea.clone(), eb.clone()].concat();
            let e: Vec<u64> = (0..n)
                .map(|i| {
                    let (p, q) = (s(both[2 * i]), s(both[2 * i + 1]));
                    let r = if matches!(op, SimdOp::HAdd | SimdOp::HAddS) {
                        p + q
                    } else {
                        p - q
                    };
                    if matches!(op, SimdOp::HAddS | SimdOp::HSubS) {
                        saturate(r, bits, false)
                    } else {
                        r as u64
                    }
                })
                .collect();
            words(join(&e, bits))
        }
        SimdOp::MoveMask => vec![
            ea.iter()
                .enumerate()
                .fold(0, |v, (i, &e)| v | ((e >> (bits - 1)) as u32) << i),
        ],
        SimdOp::ExtendS | SimdOp::ExtendU => {
            let (to, first) = (a[4], a[5] as usize);
            lanes(
                &|i| {
                    let e = ea[first + i];
                    if op == SimdOp::ExtendS {
                        s(e) as u64
                    } else {
                        e
                    }
                },
                to,
            )
        }
        SimdOp::Blend => {
            let imm = a[8];
            pairwise_index(&ea, &eb, |i| if imm >> i & 1 != 0 { eb[i] } else { ea[i] })
        }
        SimdOp::BlendV => {
            let ec = elements(vector(&a[8..12]), bits);
            pairwise_index(&ea, &eb, |i| {
                if ec[i] >> (bits - 1) != 0 {
                    eb[i]
                } else {
                    ea[i]
                }
            })
        }
        SimdOp::PermuteV => pairwise_index(&ea, &eb, |i| {
            if bits == 32 {
                ea[(eb[i] & 3) as usize]
            } else {
                ea[(eb[i] >> 1 & 1) as usize]
            }
        }),
        SimdOp::Insert => {
            let v = a[4] as u64 | (a[5] as u64) << 32;
            let mut e = ea.clone();
            e[a[6] as usize % n] = v & m;
            words(join(&e, bits))
        }
        SimdOp::Extract => {
            let v = ea[a[4] as usize % n];
            vec![v as u32, (v >> 32) as u32]
        }
        SimdOp::MinPos => {
            let (i, v) = ea.iter().enumerate().min_by_key(|&(i, v)| (*v, i)).unwrap();
            vec![(*v as u32) | (i as u32) << 16, 0, 0, 0]
        }
        _ => unreachable!("handled before the element-wise ops"),
    }
}

const fn gmul(mut a: u8, mut b: u8) -> u8 {
    let mut p = 0;
    while b != 0 {
        if b & 1 != 0 {
            p ^= a;
        }
        a = a << 1 ^ if a & 0x80 != 0 { 0x1B } else { 0 };
        b >>= 1;
    }
    p
}

const SBOX: [u8; 256] = {
    let mut table = [0; 256];
    let mut x = 0;
    while x < 256 {
        let mut inv = 0u8;
        let mut y = 1;
        while y < 256 {
            if gmul(x as u8, y as u8) == 1 {
                inv = y as u8;
            }
            y += 1;
        }
        table[x] = inv
            ^ inv.rotate_left(1)
            ^ inv.rotate_left(2)
            ^ inv.rotate_left(3)
            ^ inv.rotate_left(4)
            ^ 0x63;
        x += 1;
    }
    table
};

const INV_SBOX: [u8; 256] = {
    let mut table = [0; 256];
    let mut x = 0;
    while x < 256 {
        table[SBOX[x] as usize] = x as u8;
        x += 1;
    }
    table
};

fn sbox(x: u8) -> u8 {
    SBOX[x as usize]
}

fn inv_sbox(x: u8) -> u8 {
    INV_SBOX[x as usize]
}

fn mix(s: [u8; 16], m: [u8; 4]) -> [u8; 16] {
    let mut out = [0; 16];
    for c in 0..4 {
        for r in 0..4 {
            out[4 * c + r] = (0..4).fold(0, |acc, k| acc ^ gmul(m[(k + 4 - r) % 4], s[4 * c + k]));
        }
    }
    out
}

fn aes_round(op: SimdOp, state: [u8; 16], key: [u8; 16]) -> [u8; 16] {
    let decrypt = matches!(op, SimdOp::AesDec | SimdOp::AesDecLast);
    let mut s = [0; 16];
    for c in 0..4 {
        for r in 0..4 {
            let from = if decrypt {
                (c + 4 - r) % 4
            } else {
                (c + r) % 4
            };
            let x = state[4 * from + r];
            s[4 * c + r] = if decrypt { inv_sbox(x) } else { sbox(x) };
        }
    }
    s = match op {
        SimdOp::AesEnc => mix(s, [2, 3, 1, 1]),
        SimdOp::AesDec => mix(s, [14, 11, 13, 9]),
        _ => s,
    };
    std::array::from_fn(|i| s[i] ^ key[i])
}

fn bytes(w: &[u32]) -> [u8; 16] {
    std::array::from_fn(|i| (w[i / 4] >> (8 * (i % 4))) as u8)
}

fn from_bytes(b: [u8; 16]) -> Vec<u32> {
    b.chunks(4)
        .map(|c| u32::from_le_bytes([c[0], c[1], c[2], c[3]]))
        .collect()
}

fn crypto(op: SimdOp, bits: u32, a: &[u32]) -> Option<Vec<u32>> {
    let sub_word = |w: u32| u32::from_le_bytes(w.to_le_bytes().map(sbox));
    Some(match op {
        SimdOp::AesEnc | SimdOp::AesEncLast | SimdOp::AesDec | SimdOp::AesDecLast => {
            from_bytes(aes_round(op, bytes(&a[..4]), bytes(&a[4..8])))
        }
        SimdOp::AesImc => from_bytes(mix(bytes(a), [14, 11, 13, 9])),
        SimdOp::AesKeyGen => {
            let (x1, x3) = (sub_word(a[1]), sub_word(a[3]));
            vec![x1, x1.rotate_right(8) ^ a[4], x3, x3.rotate_right(8) ^ a[4]]
        }
        SimdOp::ClMul => {
            let pick = |w: &[u32], high: bool| {
                let w = if high { &w[2..4] } else { &w[..2] };
                w[0] as u128 | (w[1] as u128) << 32
            };
            let (x, y) = (
                pick(&a[..4], a[8] & 1 != 0),
                pick(&a[4..8], a[8] & 0x10 != 0),
            );
            let p = (0..64)
                .filter(|i| y >> i & 1 != 0)
                .fold(0u128, |acc, i| acc ^ x << i);
            (0..4).map(|i| (p >> (32 * i)) as u32).collect()
        }
        SimdOp::Crc => {
            let data = a[1] as u64 | (a[2] as u64) << 32;
            let mut crc = a[0];
            for i in 0..bits {
                let bit = (crc ^ (data >> i) as u32) & 1;
                crc = crc >> 1 ^ if bit != 0 { 0x82F6_3B78 } else { 0 };
            }
            vec![crc]
        }
        _ => return None,
    })
}

fn compare_strings(bits: u32, a: &[u32]) -> Vec<u32> {
    let n = 128 / bits as usize;
    let imm = a[10];
    let x = elements(vector(&a[..4]), bits);
    let y = elements(vector(&a[4..8]), bits);
    let length = |e: &[u64], explicit: u32| {
        if imm & 0x100 != 0 {
            e.iter().position(|&v| v == 0).unwrap_or(n)
        } else {
            ((explicit as i32).unsigned_abs() as usize).min(n)
        }
    };
    let (la, lb) = (length(&x, a[8]), length(&y, a[9]));
    let value = |v: u64| {
        if imm & 2 != 0 {
            signed(v, bits)
        } else {
            v as i64
        }
    };
    let aggregation = imm >> 2 & 3;
    let pair = |i: usize, j: usize| match (i < la, j < lb) {
        (true, true) if aggregation == 1 && i.is_multiple_of(2) => value(y[j]) >= value(x[i]),
        (true, true) if aggregation == 1 => value(y[j]) <= value(x[i]),
        (true, true) => x[i] == y[j],
        (false, false) => aggregation >= 2,
        (false, true) => aggregation == 3,
        (true, false) => false,
    };
    let mut res = 0u32;
    for j in 0..n {
        let bit = match aggregation {
            0 => (0..n).any(|i| pair(i, j)),
            1 => (0..n).step_by(2).any(|i| pair(i, j) && pair(i + 1, j)),
            2 => pair(j, j),
            _ => (0..n - j).all(|i| pair(i, j + i)),
        };
        res |= (bit as u32) << j;
    }
    res = match imm >> 4 & 3 {
        1 => !res & ((1 << n) - 1),
        3 => res ^ ((1 << lb) - 1),
        _ => res,
    };
    let index = match res {
        0 => n as u32,
        _ if imm & 0x40 != 0 => 31 - res.leading_zeros(),
        _ => res.trailing_zeros(),
    };
    let mask = if imm & 0x40 == 0 {
        vec![res, 0, 0, 0]
    } else {
        let e: Vec<u64> = (0..n).map(|j| mask(bits) * (res >> j & 1) as u64).collect();
        words(join(&e, bits))
    };
    let flags =
        (res != 0) as u32 | ((lb < n) as u32) << 1 | ((la < n) as u32) << 2 | (res & 1) << 3;
    [mask, vec![index, flags]].concat()
}

fn pairwise_index(ea: &[u64], _eb: &[u64], f: impl Fn(usize) -> u64) -> Vec<u32> {
    let bits = 128 / ea.len() as u32;
    let e: Vec<u64> = (0..ea.len()).map(f).collect();
    words(join(&e, bits))
}

fn shift(op: SimdOp, v: u64, count: u64, bits: u32) -> u64 {
    let big = count >= bits as u64;
    match op {
        SimdOp::Shl if big => 0,
        SimdOp::Shl => v << count,
        SimdOp::Shr if big => 0,
        SimdOp::Shr => v >> count,
        _ => (signed(v, bits) >> count.min(bits as u64 - 1)) as u64,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn control_bit_7_rounds_ties_away() {
        let half_ulp = [0, 0x3FF0_0000, 0, 0x3CA0_0000];
        let away = float(FloatOp::Add, 64, &[&half_ulp[..], &[128]].concat()).unwrap();
        assert_eq!(away, [1, 0x3FF0_0000, 32]);
        let even = float(FloatOp::Add, 64, &[&half_ulp[..], &[0]].concat()).unwrap();
        assert_eq!(even, [0, 0x3FF0_0000, 32]);
    }
}
