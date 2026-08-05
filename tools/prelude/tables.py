#!/usr/bin/env python3
"""Writes tables.h: the constants of math.c, worked out to 420 digits."""
from decimal import Decimal as D, getcontext

getcontext().prec = 420
one, two = D(1), D(2)


def atan(x):
    """For |x| <= 1."""
    halvings = 0
    while abs(x) > D("0.001"):
        x = x / (one + (one + x * x).sqrt())
        halvings += 1
    total, term, n = D(0), x, 1
    while abs(term) > D(10) ** -415:
        total += term / n
        term *= -x * x
        n += 2
    return total * 2**halvings


def pair(x):
    high = float(x)
    return high, float(x - D(high))


def show(name, rows):
    print(f"const double {name}[{len(rows)}][2] = {{")
    for a, b in rows:
        print(f"    {{ {a.hex()}, {b.hex()} }},")
    print("};\n")


def constant(name, x):
    a, b = pair(x)
    print(f"#define {name}_HIGH {a.hex()}\n#define {name}_LOW {b.hex()}")


def cut(x, bits):
    """The first `bits` bits, so that products with small integers are exact."""
    mantissa, exponent = float(x).hex().split("p")
    scale = two ** (bits - 1 - int(exponent))
    return D(int(x * scale)) / scale


pi, ln2 = 4 * atan(one), two.ln()
print("// Written by tables.py.\n")
for name, x in {
    "PI": pi,
    "HALF_PI": pi / 2,
    "LN2": ln2,
    "INVERSE_LN2": 1 / ln2,
    "INVERSE_LN10": 1 / D(10).ln(),
    "THIRD": one / 3,
    "LN10": D(10).ln(),
    "ROOT_PI": pi.sqrt(),
    "HALF_LOG_TAU": (2 * pi).ln() / 2,
    "EULER": D("0.57721566490153286060651209008240243104215933593992359880576723"),
}.items():
    constant(name, x)
for name, x, step in ("LN2", ln2, 32), ("HALF_PI", pi / 2, 1):
    left = x / step
    for i, bits in enumerate((32, 32)):
        part = cut(left, bits)
        print(f"#define {name}_STEP_{i} {float(part).hex()}")
        left -= part
    print(f"#define {name}_STEP_2 {float(left).hex()}")
ln2_high = cut(ln2, 40)
print(f"#define LN2_SHORT {float(ln2_high).hex()}\n#define LN2_REST {float(ln2 - ln2_high).hex()}\n")

show("__lasm_exp_table", [pair((ln2 * i / 32).exp()) for i in range(32)])

# For a number in [180, 360) / 256: a short reciprocal near its middle, and minus its logarithm.
rows = []
for i in range(180, 360):
    inverse = one if i in (255, 256) else D(round(D(512) * 512 / (2 * i + 1))) / 512
    rows.append((float(inverse), *pair(-inverse.ln())))
print(f"const double __lasm_log_table[{len(rows)}][3] = {{")
for a, b, c in rows:
    print(f"    {{ {a.hex()}, {b.hex()}, {c.hex()} }},")
print("};\n")

show("__lasm_atan_table", [pair(atan(D(i) / 16)) for i in range(17)])

print("const double __lasm_erfc_steps[12] = {")
for n in range(1, 13):
    print(f"    {float((-D(n * n) / 4).exp()).hex()},")
print("};\n")

bits = int(2 / pi * two**1216)
words = [bits >> (1216 - 32 * (i + 1)) & 0xFFFFFFFF for i in range(38)]
print("const unsigned __lasm_two_over_pi[38] = {")
for i in range(0, 38, 6):
    print("    " + " ".join(f"{w:#010x}," for w in words[i : i + 6]))
print("};")
