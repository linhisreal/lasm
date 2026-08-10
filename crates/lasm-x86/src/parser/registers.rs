use super::RegRef;

const GPR64: [&str; 16] = [
    "rax", "rcx", "rdx", "rbx", "rsp", "rbp", "rsi", "rdi", "r8", "r9", "r10", "r11", "r12", "r13",
    "r14", "r15",
];
const GPR32: [&str; 8] = ["eax", "ecx", "edx", "ebx", "esp", "ebp", "esi", "edi"];
const GPR16: [&str; 8] = ["ax", "cx", "dx", "bx", "sp", "bp", "si", "di"];
const GPR8: [&str; 8] = ["al", "cl", "dl", "bl", "spl", "bpl", "sil", "dil"];
const HIGH8: [&str; 4] = ["ah", "ch", "dh", "bh"];

pub const RIP: u16 = 255;

/// The mask registers, two words each.
pub const K: u16 = 260;
/// Words 0 to 3 of xmm16 and up.
pub const HIGH_XMM: u16 = 276;

/// A register no program can name, for a result before the mask merges it.
pub const SCRATCH: u16 = vector(32);

/// The slot of vector register `n`'s lowest word.
pub const fn vector(n: u16) -> u16 {
    if n < 16 {
        32 + 4 * n
    } else {
        HIGH_XMM + 4 * (n - 16)
    }
}

pub fn is_mask(r: RegRef) -> bool {
    (K..HIGH_XMM).contains(&r.slot)
}

/// Looks up a register name without its `%`. `rip` comes back with slot `RIP`.
pub fn register(name: &str) -> Option<RegRef> {
    let name = name.to_ascii_lowercase();
    let reg = |n: usize, size| {
        Some(RegRef {
            slot: 2 * n as u16,
            size,
            high8: false,
        })
    };
    if name == "rip" {
        return Some(RegRef {
            slot: RIP,
            size: 8,
            high8: false,
        });
    }
    if let Some(n) = GPR64.iter().position(|r| *r == name) {
        return reg(n, 8);
    }
    if let Some(n) = GPR32.iter().position(|r| *r == name) {
        return reg(n, 4);
    }
    if let Some(n) = GPR16.iter().position(|r| *r == name) {
        return reg(n, 2);
    }
    if let Some(n) = GPR8.iter().position(|r| *r == name) {
        return reg(n, 1);
    }
    if let Some(n) = HIGH8.iter().position(|r| *r == name) {
        return Some(RegRef {
            slot: 2 * n as u16,
            size: 1,
            high8: true,
        });
    }
    if let Some(n) = name.strip_prefix('k').and_then(|n| n.parse::<u16>().ok())
        && n < 8
    {
        return Some(RegRef {
            slot: K + 2 * n,
            size: 8,
            high8: false,
        });
    }
    for (prefix, size) in [("xmm", 16), ("ymm", 32), ("zmm", 64)] {
        if let Some(n) = name
            .strip_prefix(prefix)
            .and_then(|n| n.parse::<u16>().ok())
            && n < 32
        {
            return Some(RegRef {
                slot: vector(n),
                size,
                high8: false,
            });
        }
    }
    if let Some(r) = crate::x87::register(&name).or_else(|| crate::tiles::register(&name)) {
        return Some(r);
    }
    let rest = name.strip_prefix('r')?;
    let digits: String = rest.chars().take_while(|c| c.is_ascii_digit()).collect();
    let n: usize = digits.parse().ok().filter(|n| (8..16).contains(n))?;
    match &rest[digits.len()..] {
        "d" => reg(n, 4),
        "w" => reg(n, 2),
        "b" | "l" => reg(n, 1),
        _ => None,
    }
}
