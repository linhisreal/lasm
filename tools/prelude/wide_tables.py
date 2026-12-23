#!/usr/bin/env python3
"""Writes wide_tables.h: glibc's classes of characters and their other case, in C.UTF-8."""
import ctypes

C = ctypes.CDLL("libc.so.6")
assert C.setlocale(6, b"C.UTF-8") is not None
ALL = range(0x110000)


def rows(name, values, kind="u32"):
    print(f"const {kind} {name}[{len(values)}] = {{")
    for i in range(0, len(values), 12):
        print("    " + ", ".join(map(str, values[i : i + 12])) + ",")
    print("};\n")


def edges(name, test):
    """Where the class starts and ends, one after the other."""
    out, inside = [], False
    for c in ALL:
        if bool(test(c)) != inside:
            inside = not inside
            out.append(c)
    rows(name, out)


def cases(name, other):
    """Runs of characters the same distance from their other case: first, last, step, distance."""
    runs = []
    for c in ALL:
        by = other(c) - c
        if not by:
            continue
        last = runs[-1] if runs else None
        if last and last[3] == by and (c - last[1] == last[2] or last[0] == last[1] and c - last[1] <= 2):
            last[1:3] = c, c - last[1]
        else:
            runs.append([c, c, 1, by])
    rows(name, [n % 2**32 for run in runs for n in run])


print("// Written by wide_tables.py.\n")
edges("__lasm_wide_alpha", C.iswalpha)
edges("__lasm_wide_upper", C.iswupper)
edges("__lasm_wide_lower", C.iswlower)
edges("__lasm_wide_graph", C.iswgraph)
edges("__lasm_wide_none", lambda c: C.wcwidth(c) == 0)
edges("__lasm_wide_double", lambda c: C.wcwidth(c) == 2)
cases("__lasm_to_upper", C.towupper)
cases("__lasm_to_lower", C.towlower)
