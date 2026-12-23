//! A small interpreter of the integer IR, so ARM lowering bugs show up without Lune.

use std::collections::HashMap;

use crate::a64::lower::float::NEON;
use lasm_ir::{BinOp, Cond, DATA_BASE, FloatOp, Op, Program, SimdOp, Terminator, Value, WideOp};

const MEMORY: usize = 1 << 20;

#[derive(Debug, PartialEq)]
pub(crate) struct Run {
    pub(crate) out: Vec<u8>,
    pub(crate) exit: i32,
}

/// Where a program keeps its stack pointer and its syscall number, and the calls it makes.
pub(crate) struct Abi {
    pub(crate) sp: u16,
    pub(crate) number: usize,
    pub(crate) write: u32,
    pub(crate) exits: &'static [u32],
}

pub(crate) const A64: Abi = Abi {
    sp: crate::a64::lower::SP,
    number: 16,
    write: 64,
    exits: &[93, 94],
};

pub(crate) const A32: Abi = Abi {
    sp: crate::a64::lower::SP,
    number: 14,
    write: 4,
    exits: &[1, 248],
};

fn val(r: &[u32], v: Value) -> u32 {
    match v {
        Value::Reg(reg) => r[reg.0 as usize],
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
        BinOp::Clz => a.leading_zeros(),
        BinOp::Ctz => a.trailing_zeros(),
        BinOp::Bswap => a.swap_bytes(),
    }
}

fn flush(w: u32) -> u32 {
    if w & 0x7F80_0000 == 0 {
        w & 0x8000_0000
    } else {
        w
    }
}

// Rounded to f32, but kept under the smallest normal number when the exact value is.
fn fused_before_rounding(a: f64, b: f64, c: f64) -> f64 {
    let least = f64::from(f32::MIN_POSITIVE);
    let r = f64::from((a as f32).mul_add(b as f32, c as f32));
    let below = |sign: f64| sign * (sign * a).mul_add(b, sign * c - least) < 0.0;
    if r.abs() == least && below(r.signum()) {
        r / 2.0
    } else {
        r
    }
}

// The architecture's 9-bit estimates of 1/x and 1/sqrt(x), from the top bits of `x`.
fn estimate(x: f64, root: bool) -> f64 {
    if x == 0.0 || x.is_infinite() || x.is_nan() {
        return if root && x == 0.0 {
            x.recip()
        } else {
            x.recip().copysign(x)
        };
    }
    let (mut m, mut e) = (x.abs(), 0);
    while m >= 1.0 {
        (m, e) = (m / 2.0, e + 1);
    }
    while m < 0.5 {
        (m, e) = (m * 2.0, e - 1);
    }
    if !root {
        let b = (1 << 19) / ((m * 512.0) as u32 * 2 + 1);
        return (f64::from(b.div_ceil(2)) * 2f64.powi(-e - 8)).copysign(x);
    }
    let a = (m * 256.0) as u32 * 2 + 1;
    let a = if e % 2 == 0 { a * 2 } else { a };
    let b = (512..1024).rev().find(|b| a * b * b < 1 << 28).unwrap();
    f64::from(b.div_ceil(2)) * 2f64.powi((-e).div_euclid(2) - 8)
}

// Floats as Rust does them, with AArch64's NaNs: the first NaN operand quieted, else positive.
fn float(op: FloatOp, bits: u8, a: &[u32]) -> Vec<u32> {
    let neon = a.get(op.operands(bits)).is_some_and(|w| w & NEON == NEON);
    let flushed: Vec<u32>;
    let a = if neon {
        let floats = op.operands(bits).min(3);
        flushed = (a.iter().enumerate())
            .map(|(i, &w)| if i < floats { flush(w) } else { w })
            .collect();
        &flushed
    } else {
        a
    };
    let wide = bits == 64;
    let w = if wide { 2 } else { 1 };
    let get = |i: usize| -> f64 {
        if a.len() < w * (i + 1) {
            0.0
        } else if wide {
            f64::from_bits(u64::from(a[w * i]) | u64::from(a[w * i + 1]) << 32)
        } else {
            f64::from(f32::from_bits(a[i]))
        }
    };
    let signaling = |i: usize| {
        get(i).is_nan()
            && if wide {
                a[w * i + 1] >> 19 & 1 == 0
            } else {
                a[i] >> 22 & 1 == 0
            }
    };
    // `nans` pairs each operand with its index: the first signaling NaN wins, then the first quiet.
    let put = |x: f64, nans: &[(f64, usize)]| -> Vec<u32> {
        let x = if x.is_nan() {
            (nans.iter().find(|n| signaling(n.1)))
                .or(nans.iter().find(|n| n.0.is_nan()))
                .map_or(f64::NAN, |n| n.0)
        } else {
            x
        };
        if neon {
            let tiny = x.abs() < f64::from(f32::MIN_POSITIVE);
            return vec![match x.is_nan() {
                true => 0x7FC0_0000,
                false if tiny => ((x as f32).to_bits()) & 0x8000_0000,
                false => (x as f32).to_bits(),
            }];
        }
        if wide {
            let b = if x.is_nan() {
                x.to_bits() | 1 << 51
            } else {
                x.to_bits()
            };
            vec![b as u32, (b >> 32) as u32]
        } else {
            let b = (x as f32).to_bits();
            vec![if x.is_nan() { b | 1 << 22 } else { b }]
        }
    };
    let control = a.get(op.operands(bits)).copied().unwrap_or(0);
    let round = |x: f64| match (control & 128, control & 3) {
        (128, _) => x.round(),
        (_, 1) => x.floor(),
        (_, 2) => x.ceil(),
        (_, 3) => x.trunc(),
        _ => x.round_ties_even(),
    };
    let to_int = |x: f64| -> Vec<u32> {
        let v = if x.is_nan() || !(-(2f64.powi(63))..2f64.powi(63)).contains(&x) {
            i64::MIN
        } else {
            x as i64
        };
        vec![v as u32, (v >> 32) as u32]
    };
    let (x, y) = (get(0), get(1));
    let mut r = match op {
        FloatOp::Add => put(x + y, &[(x, 0), (y, 1)]),
        FloatOp::Sub => put(x - y, &[(x, 0), (y, 1)]),
        FloatOp::Mul => put(x * y, &[(x, 0), (y, 1)]),
        FloatOp::Div => put(x / y, &[(x, 0), (y, 1)]),
        FloatOp::Sqrt => put(x.sqrt(), &[(x, 0)]),
        FloatOp::Min | FloatOp::Max => {
            let number = control & 64 != 0 && !signaling(0) && !signaling(1);
            let pick = if x.is_nan() || y.is_nan() {
                match (number, x.is_nan(), y.is_nan()) {
                    (true, true, false) => y,
                    (true, false, true) => x,
                    _ => f64::NAN,
                }
            } else if x == y {
                if (op == FloatOp::Min) == x.is_sign_negative() {
                    x
                } else {
                    y
                }
            } else if (x < y) == (op == FloatOp::Min) {
                x
            } else {
                y
            };
            put(pick, &[(x, 0), (y, 1)])
        }
        FloatOp::Compare => vec![match x.partial_cmp(&y) {
            Some(std::cmp::Ordering::Greater) => 0,
            Some(std::cmp::Ordering::Less) => 1,
            Some(std::cmp::Ordering::Equal) => 2,
            None => 3,
        }],
        FloatOp::FromInt => {
            let v = match a[2] {
                32 => f64::from(a[0] as i32),
                _ => {
                    let i = (u64::from(a[0]) | u64::from(a[1]) << 32) as i64;
                    if wide { i as f64 } else { f64::from(i as f32) }
                }
            };
            put(v, &[])
        }
        FloatOp::Truncate => to_int(x.trunc()),
        FloatOp::Round => to_int(round(x)),
        FloatOp::Integral => put(round(x), &[(x, 0)]),
        FloatOp::Widen => {
            let b = x.to_bits();
            vec![b as u32, (b >> 32) as u32]
        }
        FloatOp::Narrow => vec![(x as f32).to_bits()],
        FloatOp::Fma => {
            let neg = a[3 * w];
            let p = if neg & 1 != 0 { -x } else { x };
            let c = if neg & 2 != 0 { -get(2) } else { get(2) };
            let v = if wide {
                p.mul_add(y, c)
            } else if neon {
                fused_before_rounding(p, y, c)
            } else {
                f64::from((p as f32).mul_add(y as f32, c as f32))
            };
            put(v, &[(c, 2), (p, 0), (y, 1)])
        }
        FloatOp::Halve | FloatOp::Brain | FloatOp::BrainDot => {
            unimplemented!("f16 runs on the real runtime only")
        }
        FloatOp::Recip | FloatOp::RecipSqrt => {
            let root = op == FloatOp::RecipSqrt;
            put(
                if root && x < 0.0 {
                    f64::NAN
                } else {
                    estimate(x, root)
                },
                &[(x, 0)],
            )
        }
    };
    if a.len() > op.operands(bits) {
        r.push(0);
    }
    r
}

fn wide(op: WideOp, a: &[u32]) -> Result<Vec<u32>, String> {
    let pair = |lo: u32, hi: u32| lo as u64 | (hi as u64) << 32;
    let split = |v: u64| vec![v as u32, (v >> 32) as u32];
    match op {
        WideOp::DivU | WideOp::DivS => {
            assert_eq!(a[6], 64, "AArch64 divides 64 by 64 bits");
            let (n, d) = (pair(a[0], a[1]), pair(a[4], a[5]));
            if d == 0 {
                return Err("divide by zero reached the runtime".into());
            }
            let (q, r) = if op == WideOp::DivU {
                (n / d, n % d)
            } else {
                let (n, d) = (n as i64, d as i64);
                let q = n
                    .checked_div(d)
                    .ok_or("signed divide overflow reached the runtime")?;
                (q as u64, (n % d) as u64)
            };
            Ok([split(q), split(r)].concat())
        }
        WideOp::Shl | WideOp::Shr | WideOp::Sar | WideOp::Ror => {
            assert_eq!(a[3], 64);
            let (v, n) = (pair(a[0], a[1]), a[2] & 63);
            Ok(split(match op {
                WideOp::Shl => v << n,
                WideOp::Shr => v >> n,
                WideOp::Sar => ((v as i64) >> n) as u64,
                _ => v.rotate_right(n),
            }))
        }
        other => Err(format!("{other:?} is not used by AArch64")),
    }
}

pub(crate) fn execute(program: &Program, abi: &Abi) -> Result<Run, String> {
    let mut r = vec![0u32; lasm_ir::MAX_SLOTS];
    let mut mem = vec![0u8; MEMORY];
    let mut out = Vec::new();
    let base = DATA_BASE as usize;
    mem[base..base + program.data.len()].copy_from_slice(&program.data);
    r[abi.sp as usize] = MEMORY as u32;
    let blocks: HashMap<u32, usize> = (program.blocks.iter().enumerate())
        .map(|(i, b)| (b.addr, i))
        .collect();
    let addr = |r: &[u32], base: u16, offset: i32, size: usize| {
        let a = r[base as usize].wrapping_add(offset as u32) as usize;
        if a < DATA_BASE as usize || a + size > MEMORY {
            return Err(format!("memory access at {a:#010x} is out of bounds"));
        }
        Ok(a)
    };
    let mut pc = program.entry;
    for _ in 0..5_000_000 {
        if pc == 0 {
            return Ok(Run {
                out,
                exit: r[program.exit.0 as usize] as i32,
            });
        }
        if program.rewrites.is_some() {
            // The Thumb bit, which only code made at run time needs.
            pc &= !1;
        }
        if !blocks.contains_key(&pc) {
            // A copy runs as the original, as `original` in Run.luau has it.
            let copy = program.copies.iter().find(|(entry, all)| {
                let to = pc.wrapping_sub(entry - all.start) as usize;
                let same = mem.get(to..to.saturating_add(all.len()));
                same == Some(&mem[all.start as usize..all.end as usize])
            });
            pc = copy.map_or(pc, |(entry, _)| *entry);
        }
        let block = &program.blocks[*blocks
            .get(&pc)
            .ok_or(format!("jump to {pc:#x}, which is not an instruction"))?];
        let mut exit = None;
        for op in &block.ops {
            match op {
                Op::Mov { dst, src } => r[dst.0 as usize] = val(&r, *src),
                Op::Bin { op, dst, a, b } => r[dst.0 as usize] = bin(*op, val(&r, *a), val(&r, *b)),
                Op::Set { dst, cond, a, b } => {
                    r[dst.0 as usize] = test(*cond, val(&r, *a), val(&r, *b)) as u32
                }
                Op::Select {
                    dst,
                    cond,
                    a,
                    b,
                    then,
                    otherwise,
                } => {
                    let pick = if test(*cond, val(&r, *a), val(&r, *b)) {
                        then
                    } else {
                        otherwise
                    };
                    r[dst.0 as usize] = val(&r, *pick);
                }
                Op::Load {
                    dst,
                    base,
                    offset,
                    size,
                    signed,
                } => {
                    let size = *size as usize;
                    let at = addr(&r, base.0, *offset, size)?;
                    let mut bytes = [0u8; 4];
                    bytes[..size].copy_from_slice(&mem[at..at + size]);
                    let raw = u32::from_le_bytes(bytes);
                    r[dst.0 as usize] = match (size, signed) {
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
                    let at = addr(&r, base.0, *offset, size)?;
                    mem[at..at + size].copy_from_slice(&val(&r, *src).to_le_bytes()[..size]);
                }
                Op::Pointer { name, args } => {
                    let a = args.map(|v| u64::from(val(&r, v)));
                    let offset = (a[2] | a[3] << 32) << a[4];
                    let sum = (a[0] | a[1] << 32).wrapping_add(offset);
                    if sum >> 32 & 0xFF_FFFF != 0 {
                        return Err(format!("{name} holds {sum:#018x}, not an address"));
                    }
                }
                Op::Wide { op, dst, args } => {
                    let args: Vec<u32> = args.iter().map(|&v| val(&r, v)).collect();
                    for (d, v) in dst.iter().zip(wide(*op, &args)?) {
                        r[d.0 as usize] = v;
                    }
                }
                Op::Float {
                    op,
                    bits,
                    dst,
                    args,
                } => {
                    let args: Vec<u32> = args.iter().map(|&v| val(&r, v)).collect();
                    for (d, v) in dst.iter().zip(float(*op, *bits, &args)) {
                        r[d.0 as usize] = v;
                    }
                }
                Op::Simd {
                    op: SimdOp::ClMul,
                    dst,
                    args,
                    ..
                } => {
                    let a: Vec<u32> = args.iter().map(|&v| val(&r, v)).collect();
                    let pair = |i: usize| u128::from(a[i]) | u128::from(a[i + 1]) << 32;
                    let (x, y) = (pair(0), pair(4));
                    let p = (0..64)
                        .filter(|i| y >> i & 1 != 0)
                        .fold(0, |sum, i| sum ^ x << i);
                    for (i, d) in dst.iter().enumerate() {
                        r[d.0 as usize] = (p >> (32 * i)) as u32;
                    }
                }
                Op::Syscall { .. } => {
                    let arg = |i: usize| r[2 * i];
                    match r[abi.number] {
                        n if n == abi.write => {
                            let (ptr, len) = (arg(1) as usize, arg(2) as usize);
                            out.extend_from_slice(&mem[ptr..ptr + len]);
                            r[0] = len as u32;
                            r[1] = 0;
                        }
                        n if abi.exits.contains(&n) => {
                            return Ok(Run {
                                out,
                                exit: arg(0) as i32,
                            });
                        }
                        // mmap, once.
                        192 | 222 => {
                            r[0] = 0x8_0000;
                            r[1] = 0;
                        }
                        0xF0002 => r[0] = 0,
                        n => return Err(format!("unknown syscall {n}")),
                    }
                }
                Op::Exit { cond, a, b, target } => {
                    if test(*cond, val(&r, *a), val(&r, *b)) {
                        exit = Some(*target);
                        break;
                    }
                }
                Op::Require {
                    value,
                    mask,
                    is,
                    message,
                } => {
                    if val(&r, *value) & mask != *is {
                        return Err(message.clone());
                    }
                }
                Op::Trap(message) => return Err(message.clone()),
                Op::Source(_) => {}
                other => return Err(format!("unexpected op {other:?}")),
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
                if test(cond, val(&r, a), val(&r, b)) {
                    target
                } else {
                    fallthrough
                }
            }
            Terminator::JumpIndirect { base, offset, link } => {
                let target = r[base.0 as usize].wrapping_add(offset as u32);
                if let Some((reg, a)) = link {
                    r[reg.0 as usize] = a;
                }
                target
            }
            Terminator::EndOfText => return Err("ran past the end of .text".into()),
        };
    }
    Err("did not finish".into())
}
