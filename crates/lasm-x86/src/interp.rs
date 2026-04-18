use std::collections::HashMap;

use lasm_ir::{BinOp, Cond, DATA_BASE, FloatOp, Op, Program, Terminator, Value, WideOp};

pub const MEMORY: usize = 0x10000;

#[derive(Debug)]
pub struct Machine {
    pub r: Vec<u32>,
    pub mem: Vec<u8>,
    pub out: Vec<u8>,
    pub exit: Option<i32>,
}

impl Machine {
    pub fn reg64(&self, slot: usize) -> u64 {
        self.r[slot] as u64 | (self.r[slot + 1] as u64) << 32
    }
}

pub fn run(src: &str) -> Result<Machine, String> {
    let program = crate::compile(src).map_err(|d| d.to_string())?;
    execute(&program)
}

pub fn execute(program: &Program) -> Result<Machine, String> {
    let mut m = Machine {
        r: vec![0; 256],
        mem: vec![0; MEMORY],
        out: Vec::new(),
        exit: None,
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
        if pc == 0 {
            m.exit = Some(m.r[0] as i32);
            return Ok(m);
        }
        let block = &program.blocks[*blocks
            .get(&pc)
            .ok_or(format!("jump to {pc:#x}, which is not an instruction"))?];
        for op in &block.ops {
            if !step(&mut m, op)? {
                return Ok(m);
            }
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
    let split128 = |v: u128| (0..4).map(|i| (v >> (32 * i)) as u32).collect::<Vec<_>>();
    match op {
        WideOp::MulU => Ok(split128(
            pair(a[0], a[1]) as u128 * pair(a[2], a[3]) as u128,
        )),
        WideOp::MulS => Ok(split128(
            (pair(a[0], a[1]) as i64 as i128 * pair(a[2], a[3]) as i64 as i128) as u128,
        )),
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

fn float(op: FloatOp, bits: u8, a: &[u32]) -> Vec<u32> {
    let get = |i: usize| -> f64 {
        if bits == 64 {
            f64::from_bits(((a[i + 1] as u64) << 32) | a[i] as u64)
        } else {
            f32::from_bits(a[i]) as f64
        }
    };
    let put = |x: f64, bits: u8| -> Vec<u32> {
        if bits == 64 {
            let b = if x.is_nan() {
                0xFFF8_0000_0000_0000
            } else {
                x.to_bits()
            };
            vec![b as u32, (b >> 32) as u32]
        } else {
            let x = x as f32;
            vec![if x.is_nan() { 0xFFC0_0000 } else { x.to_bits() }]
        }
    };
    let w = if bits == 64 { 2 } else { 1 };
    let (x, y) = (get(0), if a.len() >= 2 * w { get(w) } else { 0.0 });
    let int = |x: f64, intbits: u32| -> Vec<u32> {
        let limit = 2f64.powi(intbits as i32 - 1);
        let v = if x.is_nan() || x < -limit || x >= limit {
            i64::MIN >> (64 - intbits)
        } else {
            x as i64
        };
        let v = if intbits == 32 {
            v as u32 as u64
        } else {
            v as u64
        };
        vec![v as u32, (v >> 32) as u32]
    };
    match op {
        FloatOp::Add => put(x + y, bits),
        FloatOp::Sub => put(x - y, bits),
        FloatOp::Mul => put(x * y, bits),
        FloatOp::Div => put(x / y, bits),
        FloatOp::Min if x < y => a[..w].to_vec(),
        FloatOp::Max if x > y => a[..w].to_vec(),
        FloatOp::Min | FloatOp::Max => a[w..2 * w].to_vec(),
        FloatOp::Sqrt => put(x.sqrt(), bits),
        FloatOp::Compare => vec![match x.partial_cmp(&y) {
            Some(std::cmp::Ordering::Greater) => 0,
            Some(std::cmp::Ordering::Less) => 1,
            Some(std::cmp::Ordering::Equal) => 2,
            None => 3,
        }],
        FloatOp::FromInt => {
            let v = if a[2] == 64 {
                ((a[1] as u64) << 32 | a[0] as u64) as i64
            } else {
                a[0] as i32 as i64
            };
            if bits == 64 {
                put(v as f64, 64)
            } else {
                vec![(v as f32).to_bits()]
            }
        }
        FloatOp::Truncate => int(x.trunc(), a[w]),
        FloatOp::Round => int(x.round_ties_even(), a[w]),
        FloatOp::Widen => put(x, 64),
        FloatOp::Narrow => put(x, 32),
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
            let bytes = val(m, *src).to_le_bytes();
            m.mem[at..at + size].copy_from_slice(&bytes[..size]);
        }
        Op::Syscall => {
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
            for (d, v) in dst.iter().zip(float(*op, *bits, &args)) {
                m.r[d.0 as usize] = v;
            }
        }
        Op::Trap(message) => return Err(format!("lasm: {message}")),
    }
    Ok(true)
}
