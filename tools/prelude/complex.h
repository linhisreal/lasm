T F(scalbn)(T x, int n);
T F(hypot)(T x, T y);
T F(atan2)(T y, T x);
T F(atan)(T x);
T F(sqrt)(T x);
T F(exp)(T x);
T F(log)(T x);
T F(log10)(T x);
T F(log1p)(T x);
T F(sinh)(T x);
T F(cosh)(T x);
T F(asinh)(T x);
void F(sincos)(T x, T *s, T *c);

#define C _Complex T
#define PI K(3.14159265358979323846264338327950288420)
#define COPYSIGN(x, y) F(__builtin_copysign)(x, y)
#define FABS(x) F(__builtin_fabs)(x)

INLINE C F(both)(T x, T y)
{
    C z;
    __real__ z = x;
    __imag__ z = y;
    return z;
}
#define BOTH(x, y) F(both)(x, y)

T F(cabs)(C z) { return F(hypot)(__real__ z, __imag__ z); }
T F(carg)(C z) { return F(atan2)(__imag__ z, __real__ z); }
T F(creal)(C z) { return __real__ z; }
T F(cimag)(C z) { return __imag__ z; }
C F(conj)(C z) { return BOTH(__real__ z, -__imag__ z); }
C F(cproj)(C z)
{
    return INFINITE(__real__ z) || INFINITE(__imag__ z) ? BOTH(__builtin_inf(), COPYSIGN(0, __imag__ z)) : z;
}

KEEP C F(__lasm_grown)(T x, T c, T s, int halved)
{
    // e^x may be too large where its product with the small `c` or `s` is not.
    int limit = (int)((MOST - 1) * 0.693147180559945309417);
    for (int i = 0; i < 2 && x > limit; i++) {
        T e = F(exp)(limit);
        x -= limit;
        c *= e;
        s *= e;
    }
    if (halved) {
        c /= 2;
        s /= 2;
    }
    T e = x > limit ? K(__builtin_inf)() : F(exp)(x);
    // A sine of 0 stays one.
    return BOTH(c * e, s == 0 ? s : s * e);
}

C F(cexp)(C z)
{
    T x = __real__ z, y = __imag__ z, s, c;
    if (y == 0)
        return BOTH(F(exp)(x), y);
    if (FINITE(x)) {
        if (!FINITE(y))
            return BOTH(y - y, y - y);
        F(sincos)(y, &s, &c);
        return F(__lasm_grown)(x, c, s, 0);
    }
    if (NAN(x))
        return BOTH(x + y, x + y);
    if (!FINITE(y))
        return x > 0 ? BOTH(x, y - y) : BOTH(0, COPYSIGN(0, y));
    F(sincos)(y, &s, &c);
    T size = x > 0 ? x : 0;
    return BOTH(COPYSIGN(size, c), COPYSIGN(size, s));
}

C F(ccosh)(C z)
{
    T x = __real__ z, y = __imag__ z, s, c;
    if (NAN(x))
        return BOTH(x + y, y == 0 ? y : x + y);
    T to = COPYSIGN(1, x);
    if (!FINITE(y)) {
        if (FINITE(x))
            return BOTH(y - y, x == 0 ? 0 : y - y);
        return BOTH(x * x, y - y);
    }
    if (!FINITE(x)) {
        if (y == 0)
            return BOTH(x * x, y * to);
        F(sincos)(y, &s, &c);
        return BOTH(COPYSIGN(x, c), COPYSIGN(x, s * to));
    }
    F(sincos)(y, &s, &c);
    if (FABS(x) > (int)((MOST - 1) * 0.693147180559945309417))
        return F(__lasm_grown)(FABS(x), c, s * to, 1);
    return BOTH(F(cosh)(x) * c, F(sinh)(x) * s);
}

C F(csinh)(C z)
{
    T x = __real__ z, y = __imag__ z, s, c;
    if (NAN(x))
        return BOTH(x + y, y == 0 ? y : x + y);
    T to = COPYSIGN(1, x);
    if (!FINITE(y))
        return BOTH(x == 0 ? x : FINITE(x) ? y - y : x * x, y - y);
    if (!FINITE(x)) {
        if (y == 0)
            return z;
        F(sincos)(y, &s, &c);
        return BOTH(COPYSIGN(x, c * to), COPYSIGN(x, s));
    }
    F(sincos)(y, &s, &c);
    if (FABS(x) > (int)((MOST - 1) * 0.693147180559945309417))
        return F(__lasm_grown)(FABS(x), c * to, s, 1);
    return BOTH(F(sinh)(x) * c, F(cosh)(x) * s);
}

C F(ctanh)(C z)
{
    T x = __real__ z, y = __imag__ z, s, c;
    if (!FINITE(x) || !FINITE(y)) {
        if (INFINITE(x)) {
            s = c = 1;
            if (FINITE(y) && FABS(y) > 1)
                F(sincos)(y, &s, &c);
            else
                s = y;
            return BOTH(COPYSIGN(1, x), COPYSIGN(0, s * c));
        }
        if (y == 0)
            return z;
        return BOTH(x == 0 ? x : x + (y - y), x + (y - y));
    }
    F(sincos)(y, &s, &c);
    T size = FABS(x);
    if (size > DIGITS) {
        // The rest of the denominator is too small to see: 4 s c e^(-2 |x|).
        T e = F(exp)(-size);
        return BOTH(COPYSIGN(1, x), 4 * s * c * e * e);
    }
    T h = F(sinh)(x), under = h * h + c * c;
    return BOTH(h * F(cosh)(x) / under, s * c / under);
}

C F(csin)(C z)
{
    // sin z = -i sinh iz, and so for the others.
    T x = __real__ z;
    z = F(csinh)(BOTH(-__imag__ z, x));
    T up = -__real__ z;
    return BOTH(__imag__ z, !FINITE(x) && INFINITE(up) ? FABS(up) : up);
}
C F(ccos)(C z) { return F(ccosh)(BOTH(-__imag__ z, __real__ z)); }
C F(ctan)(C z)
{
    z = F(ctanh)(BOTH(-__imag__ z, __real__ z));
    return BOTH(__imag__ z, -__real__ z);
}

C F(csqrt)(C z)
{
    T x = __real__ z, y = __imag__ z;
    if (INFINITE(y))
        return BOTH(y * y, y);
    if (INFINITE(x)) {
        if (x > 0)
            return BOTH(x, NAN(y) ? y : COPYSIGN(0, y));
        return BOTH(NAN(y) ? y : 0, COPYSIGN(x, y));
    }
    if (NAN(x) || NAN(y))
        return BOTH(x + y, x + y);
    T wide = FABS(x) > FABS(y) ? FABS(x) : FABS(y);
    if (wide == 0)
        return BOTH(0, y);
    // Sums that would overflow, or have few bits, are worked out a power of four away.
    int by = wide >= F(scalbn)(1, MOST - 2) ? 4 : wide < F(scalbn)(1, 4 - MOST + DIGITS) ? -2 * DIGITS : 0;
    if (by) {
        x = F(scalbn)(x, -by);
        y = F(scalbn)(y, -by);
    }
    T root = F(sqrt)((FABS(x) + F(hypot)(x, y)) / 2), other = FABS(y) / (2 * root);
    if (by) {
        root = F(scalbn)(root, by / 2);
        other = F(scalbn)(other, by / 2);
    }
    return x >= 0 ? BOTH(root, COPYSIGN(other, y)) : BOTH(other, COPYSIGN(root, y));
}

INLINE void F(square)(T x, T *high, T *low)
{
    T split = x * (((u64)1 << (DIGITS + 1) / 2) + 1), a = split - (split - x), b = x - a;
    *high = x * x;
    *low = ((a * a - *high) + 2 * a * b) + b * b;
}

KEEP T F(__lasm_beyond_one)(T x, T y)
{
    // Near the unit circle most bits of x^2 + y^2 - 1 cancel.
    T of[5] = { -1 };
    F(square)(x, &of[1], &of[2]);
    F(square)(y, &of[3], &of[4]);
    for (int turn = 0; turn < 3; turn++)
        for (int i = 0; i < 4; i++) {
            T sum = of[i] + of[i + 1], part = sum - of[i];
            of[i] = (of[i] - (sum - part)) + (of[i + 1] - part);
            of[i + 1] = sum;
        }
    return of[4] + (of[3] + (of[2] + (of[1] + of[0])));
}

KEEP C F(__lasm_clog)(C z, int ten)
{
    T x = FABS(__real__ z), y = FABS(__imag__ z), r;
    T turn = F(atan2)(__imag__ z, __real__ z);
    if (x < y) {
        T t = x;
        x = y;
        y = t;
    }
    if (INFINITE(x) || INFINITE(y)) {
        r = K(__builtin_inf)();
    } else if (NAN(x) || NAN(y)) {
        r = x + y;
    } else if (x == 0) {
        r = -1 / x;
    } else if (x > K(0.5) && x < 2 && y < 2) {
        T beyond = x == 1 ? y * y : F(__lasm_beyond_one)(x, y);
        r = beyond > -K(0.5) && beyond < 1 ? F(log1p)(beyond) / 2 : F(log)(F(hypot)(x, y));
        r = ten ? r * K(0.434294481903251827651128918916605082294) : r;
    } else {
        int by = x > F(scalbn)(1, MOST - 2) ? 2 : x < F(scalbn)(1, 2 - MOST + DIGITS) ? -DIGITS : 0;
        if (by) {
            x = F(scalbn)(x, -by);
            y = F(scalbn)(y, -by);
        }
        r = F(hypot)(x, y);
        r = ten ? F(log10)(r) + by * K(0.301029995663981195213738894724493026768)
                : F(log)(r) + by * K(0.693147180559945309417232121458176568076);
    }
    return BOTH(r, ten ? turn * K(0.434294481903251827651128918916605082294) : turn);
}
C F(clog)(C z) { return F(__lasm_clog)(z, 0); }
C F(clog10)(C z) { return F(__lasm_clog)(z, 1); }
C F(cpow)(C z, C n) { return F(cexp)(n * F(clog)(z)); }

C F(casin)(C z)
{
    T x = __real__ z, y = __imag__ z;
    if (NAN(x) || NAN(y)) {
        if (x == 0)
            return z;
        if (INFINITE(x))
            return BOTH(y, FABS(x));
        return BOTH(x + y, INFINITE(y) ? y : x + y);
    }
    if (FABS(x) > F(scalbn)(1, DIGITS) || FABS(y) > F(scalbn)(1, DIGITS)) {
        z = F(clog)(BOTH(FABS(y), x));
        T size = __real__ z + K(0.693147180559945309417232121458176568076);
        return BOTH(__imag__ z, COPYSIGN(size, y));
    }
    // Kahan's form, whose sums have terms of one sign only.
    C a = F(csqrt)(BOTH(1 - x, -y)), b = F(csqrt)(BOTH(1 + x, y));
    return BOTH(F(atan2)(x, __real__ a * __real__ b - __imag__ a * __imag__ b),
                COPYSIGN(F(asinh)(__real__ a * __imag__ b - __imag__ a * __real__ b), y));
}

C F(cacos)(C z)
{
    T x = __real__ z, y = __imag__ z;
    if (NAN(x) || NAN(y)) {
        if (x == 0)
            return BOTH(PI / 2, y);
        if (INFINITE(x))
            return BOTH(y, -FABS(x));
        return BOTH(x + y, INFINITE(y) ? -y : x + y);
    }
    if (FABS(x) > F(scalbn)(1, DIGITS) || FABS(y) > F(scalbn)(1, DIGITS)) {
        z = F(clog)(BOTH(x, FABS(y)));
        T size = __real__ z + K(0.693147180559945309417232121458176568076);
        return BOTH(__imag__ z, COPYSIGN(size, -y));
    }
    C a = F(csqrt)(BOTH(1 - x, -y)), b = F(csqrt)(BOTH(1 + x, y));
    return BOTH(2 * F(atan2)(__real__ a, __real__ b),
                COPYSIGN(F(asinh)(__real__ b * __imag__ a - __imag__ b * __real__ a), -y));
}

C F(casinh)(C z)
{
    z = F(casin)(BOTH(-__imag__ z, __real__ z));
    return BOTH(__imag__ z, -__real__ z);
}
C F(cacosh)(C z)
{
    C w = F(cacos)(z);
    T size = FABS(__imag__ w);
    return BOTH(size, NAN(__real__ w) ? __real__ w : COPYSIGN(__real__ w, __imag__ z));
}

C F(catanh)(C z)
{
    T x = __real__ z, y = __imag__ z, size = FABS(x), up = FABS(y), r, turn;
    if (NAN(x) || NAN(y)) {
        if (x == 0 || INFINITE(x))
            return BOTH(COPYSIGN(0, x), y);
        return INFINITE(y) ? BOTH(COPYSIGN(0, x), COPYSIGN(PI / 2, y)) : BOTH(x + y, x + y);
    }
    if (size > F(scalbn)(1, DIGITS) || up > F(scalbn)(1, DIGITS)) {
        // x / |z|^2, with the larger part divided out first.
        T big = size > up ? size : up, little = size > up ? up / size : size / up;
        r = INFINITE(big) ? 0 : size / big / (1 + little * little) / big;
        return BOTH(COPYSIGN(r, x), COPYSIGN(PI / 2, y));
    }
    if (size == 1 && up < F(scalbn)(1, -DIGITS)) {
        r = up == 0 ? 1 / up : (K(0.693147180559945309417232121458176568076) - F(log)(up)) / 2;
        turn = up == 0 ? 0 : PI / 4;
    } else {
        // The square of a tiny part adds nothing and would only underflow.
        T y2 = up < F(scalbn)(1, -2 * DIGITS) ? 0 : up * up;
        r = F(log1p)(4 * (size / ((1 - size) * (1 - size) + y2))) / 4;
        turn = F(atan2)(2 * up, (1 - size) * (1 + size) - y2) / 2;
    }
    return BOTH(COPYSIGN(r, x), COPYSIGN(turn, y));
}
C F(catan)(C z)
{
    z = F(catanh)(BOTH(-__imag__ z, __real__ z));
    return BOTH(__imag__ z, -__real__ z);
}

#undef C
#undef T
#undef F
#undef K
#undef DIGITS
#undef MOST
