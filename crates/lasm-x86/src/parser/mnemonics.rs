const CONDITIONS: [&str; 30] = [
    "o", "no", "b", "c", "nae", "ae", "nb", "nc", "e", "z", "ne", "nz", "be", "na", "a", "nbe",
    "s", "ns", "p", "pe", "np", "po", "l", "nge", "ge", "nl", "le", "ng", "g", "nle",
];

const MNEMONICS: &[&str] = &[
    "ud0", "ud1", "mov", "movabs", "lea", "add", "sub", "adc", "sbb", "and", "or", "xor", "not",
    "neg", "inc", "dec", "cmp", "test", "push", "pop", "call", "jmp", "ret", "leave", "nop",
    "syscall", "xchg", "ud2", "hlt", "rdpmc", "imul", "mul", "div", "idiv", "shl", "sal", "shr",
    "sar", "rol", "ror", "cbw", "cwde", "cdqe", "cwd", "cdq", "cqo", "movzx", "movsx", "movsxd",
    "endbr64", "movdqu", "movdqa", "movups", "movaps", "movd", "pxor", "xorps", "popcnt", "crc32",
];

fn is_mnemonic(name: &str) -> bool {
    if MNEMONICS.contains(&name)
        || crate::lower::MACHINE_OPS.contains(&name)
        || crate::lower::BIT_OPS.contains(&name)
    {
        return true;
    }
    ["j", "set", "cmov"].iter().any(|prefix| {
        name.strip_prefix(prefix)
            .is_some_and(|cond| CONDITIONS.contains(&cond))
    })
}

fn suffix_size(c: char) -> Option<u8> {
    match c {
        'b' => Some(1),
        'w' => Some(2),
        'l' => Some(4),
        'q' => Some(8),
        _ => None,
    }
}

pub(crate) fn att_mnemonic(name: &str) -> (String, Option<u8>, Option<u8>) {
    let name = name.to_ascii_lowercase();
    let renamed = match name.as_str() {
        "ud2a" => Some("ud2"),
        "ud2b" => Some("ud1"),
        "cbtw" => Some("cbw"),
        "cwtl" => Some("cwde"),
        "cltq" => Some("cdqe"),
        "cwtd" => Some("cwd"),
        "cltd" => Some("cdq"),
        "cqto" => Some("cqo"),
        _ => None,
    };
    if let Some(base) = renamed {
        return (base.to_string(), None, None);
    }
    if crate::x87::handles(&name) || crate::tiles::handles(&name) {
        return (name, None, None);
    }
    if let Some((base, size)) = crate::x87::att(&name) {
        return (base.to_string(), Some(size), None);
    }
    if is_mnemonic(&name) || crate::sse::handles(&name) || crate::avx512::handles(&name) {
        return (name, None, None);
    }
    for (prefix, base) in [("movz", "movzx"), ("movs", "movsx")] {
        let mut sizes = name
            .strip_prefix(prefix)
            .filter(|rest| rest.len() == 2)
            .map(|rest| rest.chars().map(suffix_size))
            .into_iter()
            .flatten();
        if let (Some(Some(src)), Some(Some(dst))) = (sizes.next(), sizes.next()) {
            return (base.to_string(), Some(dst), Some(src));
        }
    }
    if let Some(last) = name.chars().last()
        && let Some(size) = suffix_size(last)
    {
        let base = &name[..name.len() - 1];
        if is_mnemonic(base) || crate::sse::handles(base) || crate::avx512::handles(base) {
            return (base.to_string(), Some(size), None);
        }
    }
    (name, None, None)
}

pub(crate) fn is_jump(mnemonic: &str) -> bool {
    mnemonic == "call" || mnemonic.starts_with('j') || mnemonic.starts_with("loop")
}

pub(crate) fn skips_args(name: &str) -> bool {
    // lasm never reads these directives' arguments, so their syntax is never checked.
    name.starts_with(".cfi_")
        || matches!(
            name,
            ".file"
                | ".ident"
                | ".type"
                | ".size"
                | ".loc"
                | ".globl"
                | ".global"
                | ".extern"
                | ".local"
                | ".weak"
                | ".hidden"
                | ".protected"
                | ".internal"
                | ".addrsig"
                | ".addrsig_sym"
        )
}
