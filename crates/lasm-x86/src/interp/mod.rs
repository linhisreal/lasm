mod crypto;
mod float;
mod simd;
#[cfg(test)]
mod tests;

use float::float;
use lasm_ir::{BinOp, Cond, DATA_BASE, Op, Program, SimdOp, Terminator, Value, WideOp};
use simd::simd;
use std::collections::HashMap;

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
        r: vec![0; program.slots.len()],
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

fn addr(m: &Machine, base: u16, offset: i32, size: usize) -> Result<usize, String> {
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
        BinOp::Clz => a.leading_zeros(),
        BinOp::Ctz => a.trailing_zeros(),
        BinOp::Bswap => a.swap_bytes(),
    }
}

fn wide(op: WideOp, a: &[u32]) -> Result<Vec<u32>, String> {
    let pair = |lo: u32, hi: u32| lo as u64 | (hi as u64) << 32;
    match op {
        WideOp::DivU | WideOp::DivS => {
            let n = pair(a[0], a[1]) as u128 | (pair(a[2], a[3]) as u128) << 64;
            let d = pair(a[4], a[5]);
            let bits = a[6];
            let kind = if op == WideOp::DivU {
                "unsigned"
            } else {
                "signed"
            };
            let err = || format!("lasm: divide error: {n:#x} / {d:#x}, {kind} {bits}-bit quotient");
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
        WideOp::Deposit | WideOp::Extract => {
            let (v, mask) = (pair(a[0], a[1]), pair(a[2], a[3]));
            let (mut out, mut k) = (0u64, 0);
            for i in (0..64).filter(|i| mask >> i & 1 == 1) {
                if op == WideOp::Deposit {
                    out |= (v >> k & 1) << i;
                } else {
                    out |= (v >> i & 1) << k;
                }
                k += 1;
            }
            Ok(vec![out as u32, (out >> 32) as u32])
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
                0xFFE => {}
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
            if matches!(
                op,
                SimdOp::Sha1C
                    | SimdOp::Sha1P
                    | SimdOp::Sha1M
                    | SimdOp::Sha256H
                    | SimdOp::Sha256H2
                    | SimdOp::Sha256Su0
                    | SimdOp::Sha256Su1
                    | SimdOp::GfMul
                    | SimdOp::GfAffine
                    | SimdOp::GfAffineInverse
            ) {
                return Err(format!("only the end-to-end tests run {op:?}"));
            }
            let args: Vec<u32> = args.iter().map(|&v| val(m, v)).collect();
            for (d, v) in dst.iter().zip(simd(*op, *bits as u32, &args)) {
                m.r[d.0 as usize] = v;
            }
        }
        Op::Trap(message) => return Err(format!("lasm: {message}")),
        Op::Clock { .. } | Op::Random { .. } => {
            return Err("clocks and random numbers differ on every run".into());
        }
        Op::Require { .. } => return Err("x86 has no streaming mode".into()),
        Op::Pointer { .. } => return Err("x86 signs no pointers".into()),
        Op::Vector { .. } | Op::Interpret { .. } => {
            return Err("only the end-to-end tests run vectors".into());
        }
        Op::Extended { .. } => return Err("only the end-to-end tests run x87".into()),
        Op::Guard { .. } => return Err("x86 has no such guards".into()),
        Op::Tag { .. } => return Err("x86 has no memory tags".into()),
        Op::StoreIf {
            when,
            src,
            base,
            offset,
            size,
        } => {
            if val(m, *when) != 0 {
                let store = Op::Store {
                    src: *src,
                    base: *base,
                    offset: *offset,
                    size: *size,
                };
                return step(m, &store);
            }
        }
        Op::LoadIf { .. } | Op::Probe { .. } => {
            return Err("only the end-to-end tests run masked loads".into());
        }
        Op::Exit { .. } => {}
    }
    Ok(true)
}

impl Machine {
    pub fn reg64(&self, slot: usize) -> u64 {
        self.r[slot] as u64 | (self.r[slot + 1] as u64) << 32
    }
}
