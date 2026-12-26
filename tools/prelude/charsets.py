#!/usr/bin/env python3
import ctypes
import re
import sys
from pathlib import Path

# Reads what glibc's own iconv does, from a machine that has all of its modules.
FOLDER = Path("/usr/lib/x86_64-linux-gnu/gconv")
# CP1255 and CP1258 join letters with the marks after them, which a table cannot do.
SETS = (
    [f"ISO-8859-{n}" for n in (*range(1, 12), 13, 14, 15, 16)] + [f"CP{n}" for n in range(1250, 1258) if n != 1255]
    + "KOI8-R KOI8-U IBM437 CP737 CP775 IBM850 IBM852 IBM855 IBM857 IBM858 IBM860 IBM861 IBM862 IBM863 IBM865"
    " IBM866 IBM869 IBM874 TIS-620 MACINTOSH MAC-CYRILLIC".split()
)
BLOCK = 64
libc = ctypes.CDLL("libc.so.6")
libc.iconv_open.restype = ctypes.c_void_p
libc.iconv.argtypes = [ctypes.c_void_p] * 5
libc.iconv.restype = ctypes.c_long


def one(cd, given):
    start, room = ctypes.create_string_buffer(given, len(given)), ctypes.create_string_buffer(64)
    at, to = ctypes.c_void_p(ctypes.addressof(start)), ctypes.c_void_p(ctypes.addressof(room))
    left, space = ctypes.c_size_t(len(given)), ctypes.c_size_t(64)
    done = libc.iconv(cd, *map(ctypes.byref, (at, left, to, space)))
    libc.iconv(cd, None, None, None, None)
    return done, room.raw[: 64 - space.value]


def table(name, width, items):
    items = [str(i) for i in items]
    lines = [", ".join(items[i : i + 12]) for i in range(0, len(items), 12)]
    return f"const {width} {name}[{len(items)}] = {{\n    " + ",\n    ".join(lines) + ",\n};\n"


def text(name, data):
    lines = []
    for i in range(0, len(data), 24):
        lines.append('    "' + "".join(f"\\{b:03o}" if b < 32 or b > 126 or chr(b) in '"\\?' else chr(b) for b in data[i : i + 24]) + '"')
    return f"const char {name}[{len(data) + 1}] =\n" + "\n".join(lines) + ";\n"


modules = "\n".join(p.read_text() for p in [FOLDER / "gconv-modules", *sorted((FOLDER / "gconv-modules.d").glob("*.conf"))])
others = {}
for alias, name in re.findall(r"^alias\s+(\S+)//\s+(\S+)//", modules, re.M):
    others.setdefault(name, []).append(alias)

out, names, upper = "", b"", []
for name in SETS:
    cd = libc.iconv_open(b"UCS-4LE", name.encode())
    if cd in (None, 2**64 - 1):
        sys.exit(f"glibc has no {name}")
    for byte in range(256):
        done, got = one(cd, bytes([byte]))
        code = int.from_bytes(got, "little") if done == 0 and len(got) == 4 else 0
        if byte < 128 and code != byte:
            sys.exit(f"{name} isn't ASCII at {byte}: {code}")
        if byte >= 128:
            upper.append(code)
    names += " ".join([name, *others.get(name, [])]).encode() + b" \0"
out += text("__lasm_charset_names", names) + table("__lasm_charsets", "u16", upper)

for locale, name in (b"C", "plain"), (b"C.UTF-8", "wide"):
    if not libc.setlocale(6, locale):
        sys.exit(f"no locale {locale}")
    cd = libc.iconv_open(b"ASCII//TRANSLIT", b"UCS-4LE")
    data, starts, last, count = b"", [], 0, 0
    for code in range(128, 0x110000):
        if 0xD800 <= code < 0xE000:
            continue
        done, got = one(cd, code.to_bytes(4, "little"))
        if done < 0 or got == b"?":
            continue
        if count % BLOCK == 0:
            starts += [code, len(data)]
            last = code
        step = code - last
        data += bytes([step] if step < 255 else [255, step & 255, step >> 8 & 255, step >> 16]) + got + b"\0"
        last, count = code, count + 1
    out += text(f"__lasm_{name}_letters", data) + table(f"__lasm_{name}_starts", "u32", [*starts, 0xFFFFFFFF, len(data)])
Path(__file__).with_name("charsets.h").write_text(out)
