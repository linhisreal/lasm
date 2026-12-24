mod avx512;
mod bits;
mod flags;
mod integer;
mod lengths;
mod prelude;
mod program;
mod simd;
mod source;
mod sse;
mod string;
mod x87;

use lasm_ir::{BinOp, Op, Reg, SlotKind};

use crate::compile;
use crate::interp::{MEMORY, Machine, run};

const RAX: usize = 0;
const RCX: usize = 2;
const RBX: usize = 6;
const RDX: usize = 4;
const RSP: usize = 8;

fn ok(src: &str) -> Machine {
    run(&format!("main:\n{src}\nret\n")).unwrap_or_else(|e| panic!("{e}\n{src}"))
}

fn error(src: &str) -> String {
    compile(src).unwrap_err().to_string()
}

fn set_sd(n: usize, v: f64) -> String {
    format!(
        "movabsq ${}, %rax\nmovq %rax, %xmm{n}\n",
        v.to_bits() as i64
    )
}

fn set_ss(n: usize, v: f32) -> String {
    format!("movl ${}, %eax\nmovd %eax, %xmm{n}\n", v.to_bits() as i32)
}

fn xmm(m: &Machine, n: usize) -> [u32; 4] {
    let s = 32 + 4 * n;
    [m.r[s], m.r[s + 1], m.r[s + 2], m.r[s + 3]]
}

fn sd(m: &Machine, n: usize) -> u64 {
    m.reg64(32 + 4 * n)
}

fn ymm(m: &Machine, n: usize) -> [u32; 8] {
    let (lo, hi) = (32 + 4 * n, 104 + 4 * n);
    [
        m.r[lo],
        m.r[lo + 1],
        m.r[lo + 2],
        m.r[lo + 3],
        m.r[hi],
        m.r[hi + 1],
        m.r[hi + 2],
        m.r[hi + 3],
    ]
}

fn ok_with(data: &str, body: &str) -> Machine {
    run(&format!("{data}main:\n{body}ret\n")).unwrap_or_else(|e| panic!("{e}\n{body}"))
}
