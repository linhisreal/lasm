//! Runs AArch64 programs through a small interpreter of the integer IR, plain and optimized,
//! so lowering bugs show up without Lune.

use std::collections::HashMap;
use std::path::Path;

use lasm_ir::{BinOp, Cond, DATA_BASE, FloatOp, Op, Program, Terminator, Value, WideOp};

const MEMORY: usize = 1 << 20;

#[derive(Debug, PartialEq)]
struct Run {
    out: Vec<u8>,
    exit: i32,
}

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

// Floats as Rust does them, with AArch64's NaNs: the first NaN operand quieted, else positive.
fn float(op: FloatOp, bits: u8, a: &[u32]) -> Vec<u32> {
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
    let put = |x: f64, nans: &[f64]| -> Vec<u32> {
        let x = if x.is_nan() {
            nans.iter()
                .find(|n| n.is_nan())
                .copied()
                .unwrap_or(f64::NAN)
        } else {
            x
        };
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
        FloatOp::Add => put(x + y, &[x, y]),
        FloatOp::Sub => put(x - y, &[x, y]),
        FloatOp::Mul => put(x * y, &[x, y]),
        FloatOp::Div => put(x / y, &[x, y]),
        FloatOp::Sqrt => put(x.sqrt(), &[x]),
        FloatOp::Min | FloatOp::Max => {
            let number = control & 64 != 0;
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
            put(pick, &[x, y])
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
        FloatOp::Integral => put(round(x), &[x]),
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
            } else {
                f64::from((p as f32).mul_add(y as f32, c as f32))
            };
            put(v, &[c, p, y])
        }
        FloatOp::Recip | FloatOp::RecipSqrt => unreachable!("AArch64 has no x86 approximations"),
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

fn execute(program: &Program) -> Result<Run, String> {
    let mut r = vec![0u32; 256];
    let mut mem = vec![0u8; MEMORY];
    let mut out = Vec::new();
    let base = DATA_BASE as usize;
    mem[base..base + program.data.len()].copy_from_slice(&program.data);
    r[super::lower::SP as usize] = MEMORY as u32;
    let blocks: HashMap<u32, usize> = (program.blocks.iter().enumerate())
        .map(|(i, b)| (b.addr, i))
        .collect();
    let addr = |r: &[u32], base: u8, offset: i32, size: usize| {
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
                Op::Syscall { .. } => {
                    let arg = |i: usize| r[2 * i];
                    match r[16] {
                        64 => {
                            let (ptr, len) = (arg(1) as usize, arg(2) as usize);
                            out.extend_from_slice(&mem[ptr..ptr + len]);
                            r[0] = len as u32;
                            r[1] = 0;
                        }
                        93 | 94 => {
                            return Ok(Run {
                                out,
                                exit: arg(0) as i32,
                            });
                        }
                        n => return Err(format!("unknown syscall {n}")),
                    }
                }
                Op::Exit { cond, a, b, target } => {
                    if test(*cond, val(&r, *a), val(&r, *b)) {
                        exit = Some(*target);
                        break;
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

/// Compiles and runs `src` plain and optimized, and checks that both agree.
fn run(src: &str) -> Result<Run, String> {
    let program =
        super::compile(src).map_err(|d| format!("{}:{}: {}", d.line, d.col, d.message))?;
    lasm_ir::check::check(&program)?;
    let mut optimized = program.clone();
    super::optimize(&mut optimized);
    lasm_ir::check::check(&optimized)?;
    let plain = execute(&program)?;
    let fast = execute(&optimized)?;
    if plain != fast {
        return Err(format!("optimized run differs: {plain:?} vs {fast:?}"));
    }
    Ok(plain)
}

fn output(src: &str) -> String {
    let run = run(src).unwrap();
    String::from_utf8(run.out).unwrap()
}

fn exit_code(src: &str) -> i32 {
    run(src).unwrap().exit
}

// Runs a program that returns from `main` with the value of an expression in `x0`.
fn returns(body: &str) -> u64 {
    let src = format!("main:\n{body}\n    ret\n");
    let program = super::compile(&src).unwrap();
    let mut results = Vec::new();
    for optimize in [false, true] {
        // Read x0 in full: the exit code is only its low word, so the high word is a second run
        // that names it as the exit slot, which also keeps the optimizer from dropping it.
        let mut words = [0u64; 2];
        for (w, word) in words.iter_mut().enumerate() {
            let mut probe = program.clone();
            probe.exit = lasm_ir::Reg(w as u8);
            if optimize {
                super::optimize(&mut probe);
            }
            *word = execute(&probe).unwrap().exit as u32 as u64;
        }
        results.push(words[0] | words[1] << 32);
    }
    assert_eq!(results[0], results[1], "optimized run differs for\n{src}");
    results[0]
}

#[test]
fn hello() {
    let src = "
    .data
msg: .ascii \"hi\\n\"
    .text
_start:
    mov x0, #1
    adrp x1, msg
    add x1, x1, :lo12:msg
    mov x2, #3
    mov x8, #64
    svc #0
    mov x0, #7
    mov x8, #93
    svc #0
";
    let run = run(src).unwrap();
    assert_eq!((run.out.as_slice(), run.exit), (&b"hi\n"[..], 7));
}

#[test]
fn moves_and_wide_arithmetic() {
    assert_eq!(returns("    mov x0, #-1"), u64::MAX);
    assert_eq!(returns("    mov w0, #-1"), 0xFFFF_FFFF);
    assert_eq!(
        returns("    movz x0, #0x1234, lsl #32\n    movk x0, #0x5678, lsl #16"),
        0x1234_5678_0000
    );
    assert_eq!(returns("    movn x0, #0"), u64::MAX);
    assert_eq!(returns("    mov x1, #-1\n    add x0, x1, #2"), 1);
    assert_eq!(returns("    mov x1, #0\n    sub x0, x1, #1"), u64::MAX);
    assert_eq!(returns("    mov x1, #3\n    sub w0, w1, #5"), 0xFFFF_FFFE);
    assert_eq!(
        returns("    mov x1, #1\n    add x0, x1, x1, lsl #40"),
        (1 << 40) + 1
    );
    assert_eq!(
        returns("    mov w1, #-2\n    mov x2, #10\n    add x0, x2, w1, sxtw"),
        8
    );
    assert_eq!(
        returns("    mov w1, #-2\n    mov x2, #10\n    add x0, x2, w1, uxtw #1"),
        10 + 0x1_FFFF_FFFC
    );
    assert_eq!(
        returns("    ldr x1, =0x123456789abcdef0\n    neg x0, x1"),
        0x1234_5678_9abc_def0u64.wrapping_neg()
    );
    assert_eq!(returns("    mov x1, #0xff00\n    mvn x0, x1"), !0xff00);
}

#[test]
fn shifts_and_bits() {
    let v = "    ldr x1, =0xF0E0D0C0B0A09080\n";
    for (k, op) in [
        (0, "lsl"),
        (4, "lsl"),
        (32, "lsl"),
        (36, "lsl"),
        (63, "lsr"),
        (8, "asr"),
        (40, "asr"),
        (12, "ror"),
        (44, "ror"),
    ] {
        let expected = {
            let x = 0xF0E0D0C0B0A09080u64;
            match op {
                "lsl" => x << k,
                "lsr" => x >> k,
                "asr" => ((x as i64) >> k) as u64,
                _ => x.rotate_right(k),
            }
        };
        assert_eq!(
            returns(&format!("{v}    {op} x0, x1, #{k}")),
            expected,
            "{op} {k}"
        );
        assert_eq!(
            returns(&format!("{v}    mov x2, #{}\n    {op} x0, x1, x2", k + 64)),
            expected,
            "{op} by register {k}"
        );
    }
    assert_eq!(returns(&format!("{v}    ubfx x0, x1, #28, #12")), 0xC0B);
    assert_eq!(returns(&format!("{v}    sbfx x0, x1, #60, #4")), u64::MAX);
    assert_eq!(
        returns(&format!("{v}    ubfiz x0, x1, #40, #8")),
        0x80 << 40
    );
    assert_eq!(
        returns(&format!("{v}    mov x0, #0\n    bfi x0, x1, #4, #8")),
        0x800
    );
    assert_eq!(
        returns(&format!("{v}    mov x0, #-1\n    bfxil x0, x1, #0, #16")),
        0xFFFF_FFFF_FFFF_9080
    );
    assert_eq!(returns(&format!("{v}    clz x0, x1")), 0);
    assert_eq!(returns("    mov x1, #1\n    clz x0, x1"), 63);
    assert_eq!(returns(&format!("{v}    rev x0, x1")), 0x8090A0B0C0D0E0F0);
    assert_eq!(
        returns(&format!("{v}    rbit x0, x1")),
        0xF0E0D0C0B0A09080u64.reverse_bits()
    );
    assert_eq!(
        returns(&format!("{v}    sxtb x0, w1")),
        0xFFFF_FFFF_FFFF_FF80
    );
    assert_eq!(returns(&format!("{v}    sxth w0, w1")), 0xFFFF_9080);
    assert_eq!(
        returns(&format!("{v}    extr x0, x1, x1, #8")),
        0x80F0E0D0C0B0A090
    );
}

#[test]
fn multiply_and_divide() {
    let pair = "    ldr x1, =0xFEDCBA9876543210\n    ldr x2, =0x0123456789ABCDEF\n";
    let (a, b) = (0xFEDCBA9876543210u64, 0x0123456789ABCDEFu64);
    assert_eq!(
        returns(&format!("{pair}    mul x0, x1, x2")),
        a.wrapping_mul(b)
    );
    assert_eq!(
        returns(&format!("{pair}    umulh x0, x1, x2")),
        ((a as u128 * b as u128) >> 64) as u64
    );
    assert_eq!(
        returns(&format!("{pair}    smulh x0, x1, x2")),
        ((a as i64 as i128 * b as i64 as i128) >> 64) as u64
    );
    assert_eq!(returns(&format!("{pair}    udiv x0, x1, x2")), a / b);
    assert_eq!(
        returns(&format!("{pair}    sdiv x0, x1, x2")),
        (a as i64 / b as i64) as u64
    );
    assert_eq!(
        returns(&format!(
            "{pair}    udiv x3, x1, x2\n    msub x0, x3, x2, x1"
        )),
        a % b
    );
    assert_eq!(returns("    mov x1, #9\n    udiv x0, x1, xzr"), 0);
    assert_eq!(returns("    mov w1, #9\n    sdiv w0, w1, wzr"), 0);
    assert_eq!(
        returns("    mov x1, #1\n    lsl x1, x1, #63\n    mov x2, #-1\n    sdiv x0, x1, x2"),
        1 << 63
    );
    assert_eq!(
        returns("    mov w1, #-3\n    mov w2, #5\n    smull x0, w1, w2"),
        (-15i64) as u64
    );
    assert_eq!(
        returns("    mov w1, #-3\n    mov w2, #5\n    umull x0, w1, w2"),
        0xFFFF_FFFD * 5
    );
}

#[test]
fn flags_fused_and_not() {
    // Each case sets x0 to 1 when the condition holds, through a fused branch, a `cset`
    // and a reader in another block.
    let cases: &[(&str, &str, &str, bool)] = &[
        ("x", "-1", "1", true), // lt
        ("w", "-1", "1", true),
        ("x", "5", "5", false),
    ];
    for &(r, a, b, _) in cases {
        for cond in [
            "eq", "ne", "lt", "ge", "gt", "le", "lo", "hs", "hi", "ls", "mi", "pl", "vs", "vc",
        ] {
            let (x, y): (i64, i64) = (a.parse().unwrap(), b.parse().unwrap());
            let (ux, uy) = if r == "w" {
                (x as u32 as u64, y as u32 as u64)
            } else {
                (x as u64, y as u64)
            };
            let (sx, sy) = if r == "w" {
                (x as i32 as i64, y as i32 as i64)
            } else {
                (x, y)
            };
            let diff = if r == "w" {
                (sx as i32).wrapping_sub(sy as i32) as i64
            } else {
                sx.wrapping_sub(sy)
            };
            let overflow = if r == "w" {
                (sx as i32).checked_sub(sy as i32).is_none()
            } else {
                sx.checked_sub(sy).is_none()
            };
            let expected = match cond {
                "eq" => ux == uy,
                "ne" => ux != uy,
                "lt" => sx < sy,
                "ge" => sx >= sy,
                "gt" => sx > sy,
                "le" => sx <= sy,
                "lo" => ux < uy,
                "hs" => ux >= uy,
                "hi" => ux > uy,
                "ls" => ux <= uy,
                "mi" => diff < 0,
                "pl" => diff >= 0,
                "vs" => overflow,
                _ => !overflow,
            } as u64;
            let setup = format!("    mov x1, #{a}\n    mov x2, #{b}\n    cmp {r}1, {r}2\n");
            let fused =
                format!("{setup}    mov x0, #0\n    b.{cond} 1f\n    b 2f\n1:\n    mov x0, #1\n2:");
            let set = format!("{setup}    cset x0, {cond}");
            let apart = format!("{setup}    b 1f\n1:\n    cset w0, {cond}");
            for body in [&fused, &set, &apart] {
                assert_eq!(returns(body), expected, "{cond} on {r} {a}, {b}:\n{body}");
            }
        }
    }
}

#[test]
fn conditional_select_and_compare() {
    let src = "    mov x1, #3\n    mov x2, #4\n    cmp x1, x2\n    csel x0, x1, x2, lt";
    assert_eq!(returns(src), 3);
    let src = "    mov x1, #3\n    mov x2, #4\n    cmp x1, x2\n    csinc x0, x1, x2, gt";
    assert_eq!(returns(src), 5);
    let src = "    mov x1, #3\n    cmp x1, #3\n    csetm x0, eq";
    assert_eq!(returns(src), u64::MAX);
    // x1 == 3 && x2 == 5, the way compilers chain conditions.
    let chain = |b: i32| {
        format!(
            "    mov x1, #3\n    mov x2, #{b}\n    cmp x1, #3\n    ccmp x2, #5, #0, eq\n    cset x0, eq"
        )
    };
    assert_eq!(returns(&chain(5)), 1);
    assert_eq!(returns(&chain(6)), 0);
    let src = "    mov x1, #0\n    tst x1, #1\n    cinc x0, x1, eq";
    assert_eq!(returns(src), 1);
}

#[test]
fn memory_forms() {
    let src = "
    .data
buf: .xword 0x1122334455667788, 2, 3
    .text
main:
    adrp x1, buf
    add x1, x1, :lo12:buf
    ldr w0, [x1, #4]
    ldrb w2, [x1], #1
    ldrsb x3, [x1, #6]
    ldp x4, x5, [x1, #7]!
    add x0, x0, x2
    add x0, x0, x3
    add x0, x0, x4
    add x0, x0, x5
    mov x6, #2
    ldr x7, [x1, x6, lsl #3]
    add x0, x0, x7
    stp x0, x7, [sp, #-16]!
    ldr x0, [sp], #16
    ret
";
    // The word at 4, the first byte, the signed byte at 7, the pair at 8, and 0 past the data.
    let expected = 0x11223344u64 + 0x88 + 0x11 + 2 + 3;
    let run = run(src).unwrap();
    assert_eq!(run.exit as u32 as u64, expected as u32 as u64);
}

#[test]
fn calls_and_returns() {
    let src = "
main:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    mov w0, #10
    bl twice
    adr x1, twice
    blr x1
    ldp x29, x30, [sp], #16
    ret
twice:
    lsl w0, w0, #1
    ret
";
    assert_eq!(exit_code(src), 40);
}

#[test]
fn reports_unknown_and_missing() {
    let err = super::compile("main:\n    frob x0\n").unwrap_err();
    assert_eq!(
        (err.line, err.message.as_str()),
        (2, "`frob` is not supported yet")
    );
    let err = super::compile("main:\n    b nowhere\n").unwrap_err();
    assert!(err.message.contains("nowhere"), "{}", err.message);
    let err = super::compile("main:\n    frecpe v0.4s, v1.4s\n").unwrap_err();
    assert!(err.message.contains("not supported yet"), "{}", err.message);
}

#[test]
fn prelude_functions() {
    let src = "
    .data
a: .ascii \"abcdefghijklmnopq\"
b: .zero 24
    .text
main:
    stp x29, x30, [sp, #-16]!
    adrp x0, b
    add x0, x0, :lo12:b
    adrp x1, a
    add x1, x1, :lo12:a
    mov x2, #17
    bl memcpy
    mov w1, #0x7a
    mov x2, #3
    bl memset
    bl strlen
    mov x19, x0
    adrp x0, b
    add x0, x0, :lo12:b
    mov x1, x0
    add x0, x0, #2
    mov x2, #9
    bl memmove
    adrp x0, b
    add x0, x0, :lo12:b
    mov x1, x0
    mov x2, #17
    mov x8, #64
    mov x0, #1
    svc #0
    mov x0, x19
    ldp x29, x30, [sp], #16
    ret
";
    let run = run(src).unwrap();
    assert_eq!(String::from_utf8(run.out).unwrap(), "zzzzzdefghilmnopq");
    assert_eq!(run.exit, 17);
}

/// Every program in `tests/programs/aarch64`, with its `.out` and `# exit:` line.
#[test]
fn programs() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../tests/programs/aarch64");
    let mut count = 0;
    let mut failures = Vec::new();
    for dir in [root.clone(), root.join("c")] {
        let mut inputs: Vec<_> = std::fs::read_dir(&dir)
            .unwrap()
            .map(|e| e.unwrap().path())
            .filter(|p| p.extension().is_some_and(|e| e == "s"))
            .collect();
        inputs.sort();
        for input in inputs {
            count += 1;
            let src = std::fs::read_to_string(&input).unwrap();
            let stem = input.file_stem().unwrap().to_string_lossy().into_owned();
            let program = stem.split('-').next().unwrap();
            let expected = std::fs::read_to_string(input.with_file_name(format!("{program}.out")))
                .unwrap_or_default();
            let exit = src
                .lines()
                .next()
                .and_then(|l| l.strip_prefix("# exit:"))
                .map_or(0, |c| c.trim().parse().unwrap());
            match run(&src) {
                Ok(run) if String::from_utf8_lossy(&run.out) == expected && run.exit == exit => {}
                Ok(run) => failures.push(format!(
                    "{stem}: printed {:?} and exited {}, expected {expected:?} and {exit}",
                    String::from_utf8_lossy(&run.out),
                    run.exit
                )),
                Err(e) => failures.push(format!("{stem}: {e}")),
            }
        }
    }
    assert!(count > 0);
    assert!(
        failures.is_empty(),
        "{} of {count} failed:\n{}",
        failures.len(),
        failures.join("\n")
    );
}

#[test]
fn printing_works() {
    assert_eq!(
        output("_start:\n    mov x0, #1\n    mov x8, #93\n    svc #0\n"),
        ""
    );
}

#[test]
fn float_conversions_saturate_and_give_zero_for_nan() {
    let nan = "    movz x1, #0x7ff8, lsl #48\n    fmov d0, x1\n";
    assert_eq!(returns(&format!("{nan}    fcvtzs x0, d0")), 0);
    assert_eq!(returns(&format!("{nan}    fcvtzu w0, d0")), 0);
    assert_eq!(returns("    fmov d0, #-1.0\n    fcvtzu x0, d0"), 0);
    assert_eq!(
        returns("    movz x1, #0x4330, lsl #48\n    fmov d0, x1\n    fcvtzs w0, d0"),
        0x7FFF_FFFF
    );
    assert_eq!(
        returns("    movz x1, #0xc330, lsl #48\n    fmov d0, x1\n    fcvtzs w0, d0"),
        0x8000_0000
    );
    assert_eq!(
        returns("    movz x1, #0x43f0, lsl #48\n    fmov d0, x1\n    fcvtzu x0, d0"),
        u64::MAX
    );
    assert_eq!(
        returns("    movz x1, #0x43e0, lsl #48\n    fmov d0, x1\n    fcvtzu x0, d0"),
        1 << 63
    );
    assert_eq!(returns("    fmov d0, #2.5\n    fcvtas x0, d0"), 3);
    assert_eq!(returns("    fmov d0, #2.5\n    fcvtns x0, d0"), 2);
    assert_eq!(
        returns("    fmov s0, #-2.5\n    fcvtms w0, s0"),
        0xFFFF_FFFD
    );
    assert_eq!(
        returns("    mov x1, #-1\n    ucvtf d0, x1\n    fmov x0, d0"),
        0x43F0_0000_0000_0000
    );
}

#[test]
fn fcmp_sets_nzcv_and_unordered_sets_v() {
    let nan = "    movz x1, #0x7ff8, lsl #48\n    fmov d1, x1\n";
    assert_eq!(
        returns("    fmov d0, #1.0\n    fmov d1, #2.0\n    fcmp d0, d1\n    cset w0, mi"),
        1
    );
    assert_eq!(
        returns("    fmov d0, #2.0\n    fcmp d0, #0.0\n    cset w0, gt"),
        1
    );
    assert_eq!(
        returns(&format!("{nan}    fcmp d1, d1\n    cset w0, vs")),
        1
    );
    assert_eq!(
        returns(&format!("{nan}    fcmp d1, d1\n    cset w0, lt")),
        1
    );
    assert_eq!(
        returns(&format!("{nan}    fcmp d1, d1\n    cset w0, mi")),
        0
    );
    assert_eq!(
        returns("    fmov s0, #1.0\n    fmov s1, #2.0\n    fccmp s0, s1, #4, eq\n    cset w0, eq"),
        1
    );
    assert_eq!(
        returns(
            "    fmov s0, #1.0\n    fmov s1, #1.0\n    cmp x0, x0\n    fccmp s0, s1, #0, eq\n    cset w0, eq"
        ),
        1
    );
}

#[test]
fn scalar_writes_clear_the_rest_of_the_register() {
    let src = "    movi v0.2d, #-1\n    fmov d1, #1.0\n    fadd s0, s1, s1\n    mov x0, v0.d[1]";
    assert_eq!(returns(src), 0);
    assert_eq!(
        returns("    fmov d0, #1.5\n    fnmul d0, d0, d0\n    fmov x0, d0"),
        (-2.25f64).to_bits()
    );
}

#[test]
fn prelude_math_functions() {
    let call = |setup: &str, name: &str| {
        returns(&format!(
            "    stp x29, x30, [sp, #-16]!\n{setup}\n    bl {name}\n    fmov x0, d0\n    ldp x29, x30, [sp], #16"
        ))
    };
    let d = |x: f64| x.to_bits();
    assert_eq!(call("    fmov d0, #4.0", "sqrt"), d(2.0));
    assert_eq!(call("    fmov d0, #-2.5", "fabs"), d(2.5));
    assert_eq!(call("    fmov d0, #-2.5", "floor"), d(-3.0));
    assert_eq!(call("    fmov d0, #-2.5", "ceil"), d(-2.0));
    assert_eq!(call("    fmov d0, #-2.5", "trunc"), d(-2.0));
    assert_eq!(call("    fmov d0, #2.5", "rint"), d(2.0));
    assert_eq!(call("    fmov d0, #1.0\n    fmov d1, #2.0", "fmin"), d(1.0));
    assert_eq!(call("    fmov d0, #1.0\n    fmov d1, #2.0", "fmax"), d(2.0));
    assert_eq!(
        call(
            "    fmov d0, #2.0\n    fmov d1, #3.0\n    fmov d2, #1.0",
            "fma"
        ),
        d(7.0)
    );
    assert_eq!(
        returns(
            "    stp x29, x30, [sp, #-16]!\n    fmov d0, #-2.5\n    bl lrint\n    ldp x29, x30, [sp], #16"
        ),
        (-2i64) as u64
    );
}

#[test]
fn fixed_point_conversions_scale_by_a_power_of_two() {
    assert_eq!(
        returns("    mov w1, #10\n    scvtf s0, w1, #2\n    fmov w0, s0"),
        2.5f32.to_bits() as u64
    );
    assert_eq!(
        returns("    mov x1, #-3\n    scvtf d0, x1, #1\n    fmov x0, d0"),
        (-1.5f64).to_bits()
    );
    assert_eq!(returns("    fmov d0, #2.75\n    fcvtzs w0, d0, #3"), 22);
    assert_eq!(returns("    fmov s0, #1.5\n    fcvtzu x0, s0, #4"), 24);
}

#[test]
fn lse_atomics_read_modify_write() {
    // `x9` points at a stack slot holding `x3`; the result packs the old value and the new one.
    let run = |setup: &str, op: &str, wide: bool| {
        let new = if wide { "x4" } else { "w4" };
        returns(&format!(
            "    sub sp, sp, #16\n    mov x9, sp\n{setup}\n    str x3, [x9]\n    {op}\n    ldr {new}, [x9]\n    add sp, sp, #16\n    mov w2, w2\n    orr x0, x2, x4, lsl #32"
        ))
    };
    let pack = |old: u64, new: u64| old | new << 32;
    assert_eq!(
        run("    mov x3, #5\n    mov x1, #3", "ldadd x1, x2, [x9]", true),
        pack(5, 8)
    );
    assert_eq!(
        run(
            "    mov x3, #0xf5\n    mov w1, #0x0f",
            "ldclrb w1, w2, [x9]",
            false
        ),
        pack(0xf5, 0xf0)
    );
    assert_eq!(
        run(
            "    mov x3, #0x1f0\n    mov w1, #0x0f",
            "ldsetalh w1, w2, [x9]",
            false
        ),
        pack(0x1f0, 0x1ff)
    );
    assert_eq!(
        run(
            "    mov x3, #0xfffe\n    mov w1, #3",
            "ldsmaxh w1, w2, [x9]",
            false
        ),
        pack(0xfffe, 3)
    );
    assert_eq!(
        run(
            "    mov x3, #7\n    mov w1, #-1",
            "ldumin w1, w2, [x9]",
            false
        ),
        pack(7, 7)
    );
    assert_eq!(
        run(
            "    mov x3, #7\n    mov w1, #-1",
            "ldsmina w1, w2, [x9]",
            false
        ),
        pack(7, 0xffff_ffff)
    );
    assert_eq!(
        run(
            "    mov x3, #0x66\n    mov w1, #0x0f",
            "ldeorlb w1, w2, [x9]",
            false
        ),
        pack(0x66, 0x69)
    );
    assert_eq!(
        run(
            "    mov x3, #9\n    mov w1, #4",
            "swpal w1, w2, [x9]",
            false
        ),
        pack(9, 4)
    );
    assert_eq!(
        run(
            "    mov x3, #9\n    mov w2, #9\n    mov w1, #6",
            "cas w2, w1, [x9]",
            false
        ),
        pack(9, 6)
    );
    assert_eq!(
        run(
            "    mov x3, #9\n    mov w2, #8\n    mov w1, #6",
            "casal w2, w1, [x9]",
            false
        ),
        pack(9, 9)
    );
    assert_eq!(
        run(
            "    mov x3, #0x1ff\n    mov w2, #0xff\n    mov w1, #1",
            "casb w2, w1, [x9]",
            false
        ),
        pack(0xff, 0x101)
    );
    assert_eq!(
        run(
            "    mov x3, #10\n    mov w2, #0\n    mov w1, #5",
            "staddl w1, [x9]",
            false
        ),
        pack(0, 15)
    );
}
