#!/usr/bin/env python3
import re
import subprocess
import sys
import tempfile
from concurrent.futures import ProcessPoolExecutor, ThreadPoolExecutor
from functools import cache
from pathlib import Path

HERE = Path(__file__).resolve().parent
CRATES = HERE.parent.parent / "crates"
FILES = ["string", "stdlib", "heap", "sanitize", "callbacks", "env", "stdio", "files", "folders", "stamps", "process", "scan", "wide", "checked", "locale", "uselocale", "time", "date", "fenv", "math", "long", "helpers", "signals", "cxx", "throw", "names", "system", "threads", "texts", "options", "random", "complex", "regex", "coverage", "streams", "words", "search", "errors", "timers", "sockets", "globs", "walk", "log", "iconv", "profile", "poll", "events", "host"]
LINE = subprocess.run(["clang", "--version"], check=True, stdout=subprocess.PIPE, text=True).stdout
VERSION = int(re.search(r"version (\d+)", LINE)[1])
FLAGS = (
    "-S -Os -ffreestanding -fno-builtin -fno-math-errno -ffp-contract=off -fno-pic -fno-vectorize"
    " -fno-slp-vectorize -fno-unroll-loops -fomit-frame-pointer -fno-stack-protector"
    " -fno-asynchronous-unwind-tables -fno-jump-tables -ftls-model=local-exec -w"
).split()
PLUS = [f"plus/{name}" for name in ("errors", "containers", "strings", "ids", "locale", "facets", "streams", "system", "files", "paths", "filesystem", "codecs", "numbers", "strstreams", "zones", "resources", "constants", "older", "oldest")]
# What has strings in it, once more for programs whose strings are the ones from before C++11.
OLD = [name.replace("plus/", "old/") for name in PLUS if name[5:] in ("errors", "strings", "ids", "locale", "facets", "streams", "system", "files", "paths", "filesystem")]
PLUS_FLAGS = (
    "-S -Os -fexceptions -fno-builtin -ffp-contract=off -fno-pic -fno-vectorize -fno-slp-vectorize"
    " -fno-unroll-loops -fomit-frame-pointer -fno-stack-protector -fno-asynchronous-unwind-tables"
    " -fno-jump-tables -ftls-model=local-exec -fno-threadsafe-statics -fno-access-control -fno-strict-aliasing"
    + (" -fno-c++-static-destructors -w" if VERSION > 18 else " -Xclang -fno-c++-static-destructors -w")
).split()
# Nothing packages these headers for rv32, and Arm's have the same sizes.
STUBS = tempfile.TemporaryDirectory()
(Path(STUBS.name) / "gnu").mkdir()
(Path(STUBS.name) / "gnu/stubs-soft.h").touch()
# glibc's one names NEON types, which clang refuses without float registers.
(Path(STUBS.name) / "bits").mkdir()
(Path(STUBS.name) / "bits/math-vector.h").write_text("#include <bits/libm-simd-decl-stubs.h>\n")
ARM_HEADERS = "/usr/arm-linux-gnueabihf/include"
RISCV_HEADERS = [
    "-nostdinc++", "-D__linux__", "-D__gnu_linux__", "-D__unix__", "-D_GNU_SOURCE",
    *(f"-isystem{path}" for path in (
        STUBS.name, f"{ARM_HEADERS}/c++/13", f"{ARM_HEADERS}/c++/13/arm-linux-gnueabihf", ARM_HEADERS
    )),
]
EXTRA = {"streaming": ["-mgeneral-regs-only"], "callbacks": ["-fexceptions"], "search": ["-fexceptions"], "threads": ["-fexceptions"], "time": ["-fexceptions"]}
DROP = re.compile(
    r"\.(globl|global|hidden|type|size|cfi_\w+|addrsig\w*|ident|file|text|fnstart|fnend|save|vsave"
    r"|setfp|pad|cantunwind|attribute|eabi_attribute|option|syntax|cpu|arch|arch_extension|fpu|code|arm|thumb"
    r"|variant_pcs|local|intel_syntax|att_syntax|weak)\b"
)
UNWINDING = re.compile(r"\.(cfi_\w+|fnstart|fnend|save|vsave|setfp|pad|cantunwind)\b")
LOCAL = re.compile(r"\.L[\w.$]+")


@cache
def compiled(name, options):
    source = HERE / f"{name}.c"
    if name in PLUS or name in OLD:
        source = HERE / f"{name.replace('old/', 'plus/')}.cpp"
        headers = RISCV_HEADERS if "riscv" in options else [f"-isystem{STUBS.name}"]
        standard = "-std=" + {"plus/older": "gnu++11", "plus/oldest": "gnu++98"}.get(name, "gnu++20")
        abi = "-D_GLIBCXX_USE_CXX11_ABI=" + ("0" if name in OLD else "1")
        return subprocess.run(
            ["clang++", *options.split(), *headers, *PLUS_FLAGS, standard, abi, "-o", "-", str(source)],
            check=True, stdout=subprocess.PIPE, text=True,
        ).stdout
    return subprocess.run(
        ["clang", *options.split(), *FLAGS, *EXTRA.get(name, []), "-o", "-", str(source)],
        check=True,
        stdout=subprocess.PIPE,
        text=True,
    ).stdout


tables = set()


def units(text, comment, plus, unwound, options, old=False):
    # Nothing runs before `main` for the library, and only the ids that `ids.cpp` has would need it.
    assert all("2idE,comdat" in line for line in re.findall(r"\.section\s+\.init_array.*", text))
    shown = set(re.findall(r"^\s*\.(?:globl|weak)\s+([\w.$]+)", text, re.M))
    functions, data, private = {}, {}, {}
    in_text, align, current, handlers, skipped, own_copy, constant = True, 1, None, False, False, False, False
    jump = "j" if "riscv" in options else {"//": "b", "@": "b"}.get(comment, "jmp")
    for line in text.splitlines():
        if '"' not in line:
            line = line.split(comment)[0]
        line = line.rstrip().replace("\t", " ")
        word = line.strip()
        if not word:
            continue
        zeros = re.fullmatch(r"\.comm ([\w.$]+),(\d+),(\d+)", word)
        if zeros:
            place = private if zeros[1].startswith(".") else data
            place[zeros[1]] = [int(zeros[3]), f"    .zero {zeros[2]}"]
            continue
        if word.startswith((".section", ".data", ".bss", ".text")):
            in_text = word.startswith((".text", ".section .text"))
            handlers = word.startswith(".section .gcc_except_table")
            skipped = word.startswith(".section .init_array")
            own_copy = word.startswith((".section .tdata", ".section .tbss"))
            constant = word.startswith((".section .rodata", ".section .data.rel.ro"))
            align, current = 1, None if not in_text else current
            continue
        alias = re.fullmatch(r"\.set ([\w.$]+), ([\w.$]+)", word)
        if alias:
            functions[alias[1]] = [f"    {jump} {alias[2]}"]
            continue
        if skipped:
            continue
        if word.startswith((".p2align", ".balign")):
            n = int(re.split(r"[ ,]+", word)[1], 0)
            align = 1 << n if word.startswith(".p2") else n
            continue
        if DROP.match(word) and not (unwound and UNWINDING.match(word)):
            continue
        label = re.fullmatch(r"([\w.$]+):", word)
        if label:
            name = label[1]
            if (not unwound and name.startswith((".Lfunc_end", ".Ltmp"))) or name.startswith(("$", "GCC_except_table")):
                continue
            if handlers and not name.startswith(".Lexception"):
                if current:
                    current.append(name + ":")
                continue
            if in_text and name.startswith("."):
                current.append(name + ":")
                continue
            current = []
            if in_text:
                functions[name] = current
            else:
                current.append(align)
                if own_copy:
                    current.append("    .section .tdata")
                elif constant and not name.startswith("."):
                    current.append("    .section .data.rel.ro")
                if handlers:
                    tables.add(name)
                (private if name.startswith(".") else data)[name] = current
            align = 1
            continue
        # How far a word that holds the address is, which the linker makes for a program's own.
        slot = re.fullmatch(r"\.long ([\w.$]+)\(target2\)", word)
        if slot:
            here, there = f".Lhere{len(private)}", f".Lslot{len(private)}"
            private[there] = [4, f"    .long {slot[1]}"]
            current += [f"{here}:", f"    .long {there}-{here}"]
            continue
        current.append("    " + re.sub(r" +", " ", word) if '"' not in word else "    " + word)
    # ARM reaches thread-local variables through constants between its functions.
    for body in functions.values():
        for at in reversed([n for n, line in enumerate(body) if line.endswith("(TPOFF)")]):
            private[body[at - 1][:-1]] = [4, body[at]]
            del body[at - 1 : at + 1]
    # A name of a file's own could be one of the program's, or of another file here.
    own = {name for name in (*functions, *data) if name not in shown}
    if old:
        # These may have the same names as the ones of the newer strings and be laid out otherwise.
        renamed = re.compile("(?<![\\w.$])(" + "|".join(map(re.escape, sorted(own))) + ")(?![\\w.$])") if own else None
        new = lambda line: renamed.sub(r"\1.old", line) if own and isinstance(line, str) else line
        functions, data, private = ({new(n): [*map(new, body)] for n, body in part.items()} for part in (functions, data, private))
    assert plus or not {name for name in own if "." not in name and not name.startswith("__lasm_")}, own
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


def chunk(name, body, private, serial, letter):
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
        for local in sorted(seen, key=lambda name: name in tables):
            section = "    .section " + (".gcc_except_table" if local in tables else ".rodata")
            if section not in lines:
                lines.append(section)
            align, *rest = private[local]
            if align > 1:
                lines.append(f"    .balign {align}")
            lines += [f"{local}:", *packed(rest)]
    # Code may follow: a program that reads its own keeps its data between functions.
    if seen or not any(re.match(r"    [a-z]", line) for line in lines):
        lines.append("    .balign 4")
    names = {}

    def short(match):
        return names.setdefault(match[0], f".{letter}{serial}_{len(names)}")

    return "\n".join(LOCAL.sub(short, line) for line in lines)


def library(files, options, comment, others=()):
    # Each of `others` is a suffix and the options for programs that pass floats another way. One that
    # is the same as the one before it, or as the plain one, is left out.
    out, serial = [], 0
    with ThreadPoolExecutor() as pool:
        list(pool.map(lambda job: compiled(*job), [(f, o) for f in files for o in (options, *(m for _, m in others))]))
    for file in files:
        plus = file in PLUS or file in OLD
        unwound = plus or "-fexceptions" in EXTRA.get(file, [])
        letter = "o" if file in OLD else "p" if plus else "l"
        functions, data, private = units(compiled(file, options), comment, plus, unwound, options, file in OLD)
        variants = [(suffix, units(compiled(file, more), comment, plus, unwound, more, file in OLD)) for suffix, more in others]
        for name, body in functions.items():
            if name.startswith(("__cxx_global_var_init", "_GLOBAL__sub_I")):
                continue
            assert plus or not any(name == other for other, _ in out), f"{name} is in two files"
            text = chunk(name, body, private, serial, letter)
            out.append((name, text))
            for suffix, (theirs, _, constants) in variants:
                if chunk(name, theirs[name], constants, serial, letter) != text:
                    serial += 1
                    text = chunk(name, theirs[name], constants, serial, letter)
                    out.append((name, chunk(name + suffix, theirs[name], constants, serial, letter)))
            serial += 1
        for name, (align, *body) in data.items():
            assert align <= 16, name
            assert plus or not any(name == other for other, _ in out), f"{name} is in two files"
            out.append((name, chunk(name, packed(body), private, serial, letter)))
            serial += 1
    return out


def outline_atomics():
    # `gcc -moutline-atomics`, the default, calls these.
    out = []
    for order, suffix in ("relax", ""), ("acq", "a"), ("rel", "l"), ("acq_rel", "al"), ("sync", "al"):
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
    have, written = set(), set()
    for earlier in ("prelude.s", "libc.s", "libstdc++.s", "cow.s"):
        if earlier == path.name:
            break
        have |= set(re.findall(r"^([\w.]+):", (path.parent / earlier).read_text(), re.M))
    text = f"{comment} Written by tools/prelude/build.py from the C files beside it.\n"
    plain = {name: body for name, body in chunks if body.startswith(name + ":")}
    for name, body in chunks:
        label = body.partition(":")[0]
        assert path.name in ("libc.s", "cow.s") or name not in have or not name.startswith("__lasm_"), f"{name} is taken"
        if name not in have and label not in have | written:
            written.add(label)
            assert not re.search(rf":\n    \S+ {re.escape(name)}$", body), f"{name} is only itself"
            if label != name:
                calls = re.compile(rf" bl? {re.escape(name)}$", re.M)
                assert not calls.search(body) or calls.search(plain[name]), f"{label} calls itself"
            text += "\n" + body + "\n"
    path.write_text(text)
    print(path.relative_to(CRATES), len(text.splitlines()))


def both(crate, comment, options, more=(), others=(), written=()):
    write(CRATES / crate / "libc.s", comment, library([*FILES, *more], options, comment, others) + list(written))
    write(CRATES / crate / "libstdc++.s", comment, library(PLUS, options, comment, others))
    write(CRATES / crate / "cow.s", comment, library(OLD, options, comment, others))


ARM = "--target=armv8a-linux-gnueabihf -marm -mfpu=fp-armv8 -mexecute-only -mtp=cp15"
RISCV = "--target=riscv32-unknown-elf -mno-global-merge -march=rv32imafd_zfa -menable-experimental-extensions"
JOBS = [
    ("lasm-x86/src", "#", "--target=x86_64-linux-gnu -msse4.1", ["quad", "start", "integers", "cpu"]),
    (
        "lasm-arm/src/a64", "//", "--target=aarch64-linux-gnu", ["quad", "start", "integers", "streaming"],
        [(".soft", "--target=aarch64-linux-gnu -mgeneral-regs-only" + (" -mabi=aapcs-soft" if VERSION > 18 else ""))], outline_atomics(),
    ),
    ("lasm-arm/src/a32", "@", ARM, ["start", "integers"], [(".soft", ARM + " -mfloat-abi=softfp")]),
    (
        "lasm-riscv/src", "#", RISCV + " -mabi=ilp32d", ["quad", "start", "integers"],
        [(".ilp32", RISCV + " -mabi=ilp32"), (".ilp32f", RISCV + " -mabi=ilp32f")],
    ),
]
with ProcessPoolExecutor(2) as pool:
    # An argument such as `x86` leaves the others as they are.
    jobs = [pool.submit(both, *job) for job in JOBS if any(name in job[0] for name in sys.argv[1:] or [""])]
    for job in jobs:
        job.result()
