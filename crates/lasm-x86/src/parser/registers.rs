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
    for (prefix, size) in [("xmm", 16), ("ymm", 32)] {
        if let Some(n) = name
            .strip_prefix(prefix)
            .and_then(|n| n.parse::<u16>().ok())
            && n < 16
        {
            return Some(RegRef {
                slot: 32 + 4 * n,
                size,
                high8: false,
            });
        }
    }
    if let Some(r) = crate::x87::register(&name) {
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
