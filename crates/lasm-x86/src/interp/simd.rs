use lasm_ir::SimdOp;

use super::crypto::crypto;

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

pub(crate) fn simd(op: SimdOp, bits: u32, a: &[u32]) -> Vec<u32> {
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
