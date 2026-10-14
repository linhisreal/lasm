use std::cmp::Ordering;

use lasm_ir::FloatOp;

const IE: u32 = 1;
const DE: u32 = 2;
const ZE: u32 = 4;
const OE: u32 = 8;
const UE: u32 = 16;
const PE: u32 = 32;

// `emin` is the smallest subnormal's unit exponent, `emax` the largest a `p`-bit significand has.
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

fn fused(f: Format, x: Num, y: Num, z: Num, neg: u32, c: Control, flags: &mut u32) -> u64 {
    // Bit 0 of `neg` negates the product and bit 1 negates `z`.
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
        _ if bits == 16 => return Err("only the end-to-end tests run f16".into()),
        FloatOp::Halve | FloatOp::Brain | FloatOp::BrainDot => {
            return Err("only the end-to-end tests run f16".into());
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
        let names = ["IE", "DE", "ZE", "OE", "UE", "PE"];
        let raised: Vec<&str> = (0..6)
            .filter(|bit| flags & c.unmasked & 1 << bit != 0)
            .map(|bit| names[bit])
            .collect();
        return Err(format!(
            "lasm: floating-point exception: {}",
            raised.join(" ")
        ));
    }
    let mut words = words;
    words.push(flags);
    Ok(words)
}

pub(crate) fn float(op: FloatOp, bits: u8, a: &[u32]) -> Result<Vec<u32>, String> {
    if a.len() > op.operands(bits) {
        exact(op, bits, a)
    } else {
        exact(op, bits, &[a, &[0]].concat())
    }
}
