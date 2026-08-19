#!/usr/bin/env python3
"""Writes real_tables.h: the constants of long.c, to 224 bits."""
from fractions import Fraction
from decimal import Decimal as D, getcontext, ROUND_FLOOR

getcontext().prec = 5200
getcontext().Emax = 10**6
getcontext().Emin = -(10**6)


def arctan(n):
    """atan(1/n)."""
    total, term, k = D(0), D(1) / n, 1
    while term > D(10) ** -5180:
        total += term / k if k % 4 == 1 else -term / k
        term /= n * n
        k += 2
    return total


def zeta(n, bernoulli):
    """Euler and Maclaurin's sum."""
    N = 60
    total = sum(D(1) / D(k) ** n for k in range(1, N))
    total += D(N) ** (1 - n) / (n - 1) + D(N) ** -n / 2
    rise, power = D(n), D(N) ** (-n - 1)
    fact = D(2)
    for k in range(1, 60):
        b = bernoulli[2 * k]
        total += D(b.numerator) / D(b.denominator) * rise * power / fact
        rise *= (n + 2 * k - 1) * (n + 2 * k)
        power /= N * N
        fact *= (2 * k + 1) * (2 * k + 2)
    return total


def bernoulli(n):
    b, out = [Fraction(0)] * (n + 1), []
    for m in range(n + 1):
        b[m] = Fraction(1, m + 1)
        for j in range(m, 0, -1):
            b[j - 1] = j * (b[j - 1] - b[j])
        out.append(b[0])
    return out


def euler(b):
    N = 60
    total = sum(D(1) / k for k in range(1, N)) + D(1) / (2 * N) - D(N).ln()
    for k in range(1, 60):
        c = b[2 * k] / (2 * k)
        total += D(c.numerator) / D(c.denominator) / D(N) ** (2 * k)
    return total


def row(x):
    minus, x, e = int(x < 0), abs(x), 0
    while x >= 1:
        x, e = x / 2, e + 1
    while x < D("0.5"):
        x, e = x * 2, e - 1
    m = int((x * 2**224).to_integral_value())
    return f"{{ {minus}, {e}, " + ", ".join(f"{m >> 32 * i & 0xFFFFFFFF:#x}" for i in range(7)) + " }"


pi = 4 * (4 * arctan(5) - arctan(239))
bits = (2 / pi * D(2) ** 16896).to_integral_value(ROUND_FLOOR)
long_words = [int(bits) >> (16896 - 32 * (i + 1)) & 0xFFFFFFFF for i in range(528)]
getcontext().prec = 90
b = bernoulli(120)
ln2, half = D(2).ln(), D("0.5")
constants = {
    "HALF_PI": pi / 2,
    "LN2": ln2,
    "LN10": D(10).ln(),
    "LN_PI": (+pi).ln(),
    "HALF_LN_TAU": (2 * pi).ln() / 2,
    "INVERSE_ROOT_PI": 1 / pi.sqrt(),
    "EULER": euler(b),
    "ZETA_2": zeta(2, b) / 2,
    "ZETA_3": zeta(3, b) / 3,
    "ZETA_4": zeta(4, b) / 4,
    "ZETA_5": zeta(5, b) / 5,
}
print("// Written by real_tables.py.\n")
print("enum { " + ", ".join(constants) + " };")
print(f"const u32 __lasm_real_constants[{len(constants)}][9] = {{")
for x in constants.values():
    print(f"    {row(x)},")
print("};\n")
print("// B(2k) / (2k (2k - 1))\nconst u32 __lasm_real_stirling[30][9] = {")
for k in range(1, 31):
    c = b[2 * k] / (2 * k * (2 * k - 1))
    print(f"    {row(D(c.numerator) / D(c.denominator))},")
print("};\n")
print("const u32 __lasm_real_two_over_pi[528] = {")
for i in range(0, 528, 8):
    print("    " + ", ".join(f"{w:#x}" for w in long_words[i : i + 8]) + ",")
print("};")
