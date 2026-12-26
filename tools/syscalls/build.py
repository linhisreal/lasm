import pathlib
import re
import subprocess

OUT = pathlib.Path(__file__).parents[2] / "runtime/src/system/data/LinuxNumbers.luau"
# Each architecture's header, and what makes the kernel's own generic one speak for it.
HEADERS = {
    "x86_64": ("/usr/include/x86_64-linux-gnu/asm/unistd_64.h", []),
    "i386": ("/usr/include/x86_64-linux-gnu/asm/unistd_32.h", []),
    "arm": ("/usr/arm-linux-gnueabihf/include/asm/unistd.h", ["-D__ARM_EABI__"]),
    "aarch64": (
        "/usr/include/asm-generic/unistd.h",
        [
            "-D__x86_64__",
            "-D__ARCH_WANT_RENAMEAT",
            "-D__ARCH_WANT_NEW_STAT",
            "-D__ARCH_WANT_SET_GET_RLIMIT",
            "-D__ARCH_WANT_TIME32_SYSCALLS",
            "-D__ARCH_WANT_SYS_CLONE3",
            "-D__ARCH_WANT_MEMFD_SECRET",
        ],
    ),
    "riscv32": (
        "/usr/include/asm-generic/unistd.h",
        ["-D__ARCH_WANT_SYS_CLONE3", "-D__ARCH_WANT_MEMFD_SECRET"],
    ),
}


def calls(path, flags):
    folder = str(pathlib.Path(path).parents[1])
    command = ["gcc", "-E", "-dM", "-undef", "-I", folder, *flags, path]
    text = subprocess.run(command, capture_output=True, text=True, check=True).stdout
    values = dict(re.findall(r"#define (\w+) (.+)", text))
    found = {}
    for name in values:
        if not (match := re.fullmatch(r"__NR_([a-z_]\w+)", name)):
            continue
        value = values[name]
        while value in values:
            value = values[value]
        value = re.sub(r"__NR_SYSCALL_BASE|__NR_OABI_SYSCALL_BASE", "0", value)
        if re.fullmatch(r"[\d+x() ]+", value):
            found[eval(value)] = match[1]
    return {n: name for n, name in found.items() if name not in ("syscalls", "arch_specific_syscall")}


def packed(found):
    # A number is left out where it follows the one before.
    out, last = [], -1
    for number in sorted(found):
        if number != last + 1:
            out.append(str(number))
        out.append(found[number])
        last = number
    return " ".join(out)


lines = ["--!strict", "return {"]
for arch, (path, flags) in HEADERS.items():
    lines.append(f'\t{arch} = "{packed(calls(path, flags))}",')
OUT.write_text("\n".join([*lines, "} :: { [string]: string }", ""]))
