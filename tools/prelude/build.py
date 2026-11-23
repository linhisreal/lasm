#!/usr/bin/env python3
import re
import subprocess
from pathlib import Path

HERE = Path(__file__).resolve().parent
CRATES = HERE.parent.parent / "crates"
FILES = ["string", "stdlib", "env", "stdio", "files", "folders", "process", "scan", "wide", "locale", "time", "date", "fenv", "math", "long", "helpers", "signals", "cxx", "system", "options", "random", "complex", "regex"]
FLAGS = (
    "-S -Os -ffreestanding -fno-builtin -fno-math-errno -ffp-contract=off -fno-pic -fno-vectorize"
    " -fno-slp-vectorize -fno-unroll-loops -fomit-frame-pointer -fno-stack-protector"
    " -fno-asynchronous-unwind-tables -fno-jump-tables -w"
).split()
EXTRA = {"streaming": ["-mgeneral-regs-only"]}
DROP = re.compile(
    r"\.(globl|global|hidden|type|size|cfi_\w+|addrsig\w*|ident|file|text|fnstart|fnend|save|vsave"
    r"|setfp|pad|cantunwind|attribute|eabi_attribute|option|syntax|cpu|arch|fpu|code|arm|thumb"
    r"|variant_pcs|intel_syntax|att_syntax|weak)\b"
)
LOCAL = re.compile(r"\.L[\w.$]+")


def compiled(name, options):
    source = HERE / f"{name}.c"
    return subprocess.run(
        ["clang", *options.split(), *FLAGS, *EXTRA.get(name, []), "-o", "-", str(source)],
        check=True,
        capture_output=True,
        text=True,
    ).stdout


def units(text, comment):
    functions, data, private = {}, {}, {}
    in_text, align, current = True, 1, None
    for line in text.splitlines():
        if '"' not in line:
            line = line.split(comment)[0]
        line = line.rstrip().replace("\t", " ")
        word = line.strip()
        if not word:
            continue
        if word.startswith((".section", ".data", ".bss", ".text")):
            in_text = word.startswith((".text", ".section .text"))
            align, current = 1, None if not in_text else current
            continue
        if word.startswith((".p2align", ".balign")):
            n = int(re.split(r"[ ,]+", word)[1], 0)
            align = 1 << n if word.startswith(".p2") else n
            continue
        if DROP.match(word):
            continue
        label = re.fullmatch(r"([\w.$]+):", word)
        if label:
            name = label[1]
            if name.startswith((".Lfunc_end", ".Ltmp")) or name.startswith("$"):
                continue
            if in_text and name.startswith("."):
                current.append(name + ":")
                continue
            current = []
            if in_text:
                functions[name] = current
            else:
                current.append(align)
                (private if name.startswith(".") else data)[name] = current
            align = 1
            continue
        current.append("    " + re.sub(r" +", " ", word) if '"' not in word else "    " + word)
    return functions, data, private


def packed(lines):
    out, count = [], 0
    for line in lines:
        match = re.fullmatch(r"    (\.(?:byte|short|hword|half|word|long|quad|xword)) (\S+)", line)
        if match and out and count and count < 8 and out[-1].startswith(f"    {match[1]} "):
            out[-1] += ", " + match[2]
            count += 1
        else:
            out.append(line)
            count = 1 if match else 0
    return out


def chunk(name, body, private, serial):
    # Each function gets its own copy of the constants it uses, under names no program has.
    lines, seen, queue = [f"{name}:"], [], list(body)
    while queue:
        line = queue.pop(0)
        for local in LOCAL.findall(line):
            if local in private and local not in seen:
                seen.append(local)
                queue += private[local][1:]
    lines += body
    if seen:
        lines.append("    .section .rodata")
        for local in seen:
            align, *rest = private[local]
            if align > 1:
                lines.append(f"    .balign {align}")
            lines += [f"{local}:", *packed(rest)]
    # Code may follow: a program that reads its own keeps its data between functions.
    if seen or not any(re.match(r"    [a-z]", line) for line in lines):
        lines.append("    .balign 4")
    names = {}

    def short(match):
        return names.setdefault(match[0], f".l{serial}_{len(names)}")

    return "\n".join(LOCAL.sub(short, line) for line in lines)


def library(files, options, comment, others=()):
    # Each of `others` is a suffix and the options for programs that pass floats another way. One that
    # is the same as the one before it, or as the plain one, is left out.
    out, serial = [], 0
    for file in files:
        functions, data, private = units(compiled(file, options), comment)
        variants = [(suffix, units(compiled(file, more), comment)) for suffix, more in others]
        for name, body in functions.items():
            text = chunk(name, body, private, serial)
            out.append((name, text))
            for suffix, (theirs, _, constants) in variants:
                if chunk(name, theirs[name], constants, serial) != text:
                    serial += 1
                    text = chunk(name, theirs[name], constants, serial)
                    out.append((name, chunk(name + suffix, theirs[name], constants, serial)))
            serial += 1
        for name, (align, *body) in data.items():
            assert align <= 16, name
            out.append((name, chunk(name, packed(body), private, serial)))
            serial += 1
    return out


def outline_atomics():
    # `gcc -moutline-atomics`, the default, calls these.
    out = []
    for order, suffix in ("relax", ""), ("acq", "a"), ("rel", "l"), ("acq_rel", "al"):
        for size, letter, reg in (1, "b", "w"), (2, "h", "w"), (4, "", "w"), (8, "", "x"):
            for op in "swp", "ldadd", "ldclr", "ldeor", "ldset":
                name = f"__aarch64_{op}{size}_{order}"
                out.append((name, f"{name}:\n    {op}{suffix}{letter} {reg}0, {reg}0, [x1]\n    ret"))
            name = f"__aarch64_cas{size}_{order}"
            out.append((name, f"{name}:\n    cas{suffix}{letter} {reg}0, {reg}1, [x2]\n    ret"))
        name = f"__aarch64_cas16_{order}"
        out.append((name, f"{name}:\n    casp{suffix} x0, x1, x2, x3, [x4]\n    ret"))
    return out


def write(path, comment, chunks):
    by_hand = (path.parent / "prelude.s").read_text()
    have = set(re.findall(r"^([\w.]+):", by_hand, re.M))
    text = f"{comment} Written by tools/prelude/build.py from the C files beside it.\n"
    for name, body in chunks:
        if name not in have:
            assert not re.search(rf":\n    \S+ {re.escape(name)}$", body), f"{name} is only itself"
            text += "\n" + body + "\n"
    path.write_text(text)
    print(path.relative_to(CRATES), len(text.splitlines()))


write(
    CRATES / "lasm-x86/src/libc.s",
    "#",
    library([*FILES, "quad", "start", "integers"], "--target=x86_64-linux-gnu -msse4.1", "#"),
)
write(
    CRATES / "lasm-arm/src/a64/libc.s",
    "//",
    library([*FILES, "quad", "start", "integers", "streaming"], "--target=aarch64-linux-gnu", "//") + outline_atomics(),
)
ARM = "--target=armv8a-linux-gnueabihf -marm -mfpu=fp-armv8 -mexecute-only"
write(
    CRATES / "lasm-arm/src/a32/libc.s",
    "@",
    library([*FILES, "start", "integers"], ARM, "@", [(".soft", ARM + " -mfloat-abi=softfp")]),
)
RISCV = "--target=riscv32-unknown-elf -march=rv32imafd_zfa -menable-experimental-extensions"
write(
    CRATES / "lasm-riscv/src/libc.s",
    "#",
    library([*FILES, "quad", "start", "integers"], RISCV + " -mabi=ilp32d", "#", [(".ilp32", RISCV + " -mabi=ilp32"), (".ilp32f", RISCV + " -mabi=ilp32f")]),
)
