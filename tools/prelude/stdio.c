#include "stream.h"

void *memcpy(void *d, const void *s, size_t n);
size_t strlen(const char *s);
size_t strnlen(const char *s, size_t n);
_Noreturn void __chk_fail(void);
typedef __WCHAR_TYPE__ wchar;
size_t wcrtomb(char *to, wchar c, void *state);
size_t mbrtowc(wchar *to, const char *s, size_t n, void *state);
size_t wcsnrtombs(char *to, const wchar **from, size_t most, size_t room, void *state);
int vfprintf(void *file, const char *format, va_list args);
void *malloc(size_t n);
char *strchr(const char *s, int c);
char *strerror(int n);
extern __thread int __lasm_errno;

stream __lasm_standard[3] = { { .fd = 0 }, { .fd = 1 }, { .fd = 2 } };
stream *stdin = &__lasm_standard[0], *stdout = &__lasm_standard[1], *stderr = &__lasm_standard[2];
// Sends SIGPIPE, in programs that make pipes.
void (*__lasm_on_broken)(void) = 0;

size_t fwrite(const void *p, size_t size, size_t n, void *file)
{
    size_t all = size * n, done = 0;
    stream *s = numbered(file) ? 0 : file;
    const behind *other = s ? s->behind : 0;
    int fd = fd_of(file);
    while (done < all) {
        const char *from = (const char *)p + done;
        long some = other ? other->write ? other->write(other->with, from, all - done) : 0
            : call(SYS_WRITE, fd, (long)from, all - done);
        if (some <= 0) {
            if (some == -32 && __lasm_on_broken)
                __lasm_on_broken();
            if (s)
                s->flags |= FAILED;
            break;
        }
        done += some;
    }
    return size ? done / size : 0;
}

int fputc(int c, void *file)
{
    u8 b = c;
    return fwrite(&b, 1, 1, file) ? b : -1;
}

int putc(int c, void *file) { return fputc(c, file); }
int putchar(int c) { return fputc(c, stdout); }

int fputs(const char *s, void *file)
{
    size_t n = strlen(s);
    return fwrite(s, 1, n, file) == n ? 1 : -1;
}

int fflush(void *file) { return 0; }

typedef struct out out;
struct out {
    void *file;
    char *to;
    size_t room;
    size_t total;
    size_t held;
    // Set by the functions for wide text, which count characters and not bytes.
    void (*wide)(out *, const char *, size_t);
    int failed;
    char buf[256];
};

__attribute__((noinline)) void __lasm_put(out *o, const char *s, size_t n)
{
    if (o->wide) {
        o->wide(o, s, n);
        return;
    }
    o->total += n;
    if (o->to) {
        size_t some = n < o->room ? n : o->room;
        memcpy(o->to, s, some);
        o->to += some;
        o->room -= some;
        return;
    }
    if (o->held + n > sizeof o->buf) {
        fwrite(o->buf, 1, o->held, o->file);
        o->held = 0;
    }
    if (n > sizeof o->buf) {
        fwrite(s, 1, n, o->file);
        return;
    }
    memcpy(o->buf + o->held, s, n);
    o->held += n;
}

__attribute__((noinline)) void __lasm_repeat(out *o, char c, long n)
{
    while (n-- > 0)
        __lasm_put(o, &c, 1);
}

int puts(const char *s)
{
    out o;
    o.file = stdout;
    o.to = 0;
    o.total = o.held = 0;
    o.wide = 0;
    __lasm_put(&o, s, strlen(s));
    __lasm_put(&o, "\n", 1);
    fwrite(o.buf, 1, o.held, o.file);
    return o.total;
}

enum { LEFT = 1, PLUS = 2, SPACE = 4, HASH = 8, ZERO = 16, UPPER = 32, GROUPS = 64, OWN = 128 };

__attribute__((noinline)) void __lasm_field(out *o, int flags, long width, const char *before,
    long zeros, const char *digits, long n)
{
    // sign or 0x, zeros, digits
    long lead = strlen(before), blank = width - lead - zeros - n;
    if (o->wide)
        for (long i = 0; i < n; i++)
            blank += (digits[i] & 0xC0) == 0x80;
    if (!(flags & LEFT))
        __lasm_repeat(o, ' ', blank);
    __lasm_put(o, before, lead);
    __lasm_repeat(o, '0', zeros);
    __lasm_put(o, digits, n);
    if (flags & LEFT)
        __lasm_repeat(o, ' ', blank);
}

__attribute__((noinline)) long __lasm_grouped(char *to, const char *digits, long n, const char *sizes,
    const char *between, int own)
{
    char *start = to;
    long more = strlen(between);
    while (n) {
        if (own) {
            const char *digit = own_digit(*digits++ - '0');
            while (*digit)
                *to++ = *digit++;
        } else {
            *to++ = *digits++;
        }
        if (--n && more && splits(sizes, n)) {
            memcpy(to, between, more);
            to += more;
        }
    }
    return to - start;
}

// A float as `m * 2^e`, the least significant word of `m` first.
typedef struct {
    u32 m[4];
    int e;
    int minus;
    int odd; // 1 infinity, 2 NaN
} value;

INLINE void of_double(value *v, double d)
{
    union {
        double d;
        u64 u;
    } x = { d };
    int e = x.u >> 52 & 0x7FF;
    u64 m = x.u << 12 >> 12;
    v->minus = x.u >> 63;
    v->odd = e == 0x7FF ? 1 + (m != 0) : 0;
    m |= (u64)(e != 0) << 52;
    v->m[0] = m;
    v->m[1] = m >> 32;
    v->m[2] = v->m[3] = 0;
    v->e = (e ? e : 1) - 1075;
}

#if __LDBL_MANT_DIG__ != 53
#if __LDBL_MANT_DIG__ == 64
typedef __float128 quad;
#else
typedef long double quad;
#endif
INLINE void of_quad(value *v, quad d)
{
    union {
        quad d;
        u32 w[4];
    } x = { d };
    int top = x.w[3] >> 16, e = top & 0x7FFF;
    x.w[3] &= 0xFFFF;
    v->odd = e == 0x7FFF ? 1 + ((x.w[0] | x.w[1] | x.w[2] | x.w[3]) != 0) : 0;
    x.w[3] |= (e != 0) << 16;
    v->e = (e ? e : 1) - 16383 - 112;
    v->minus = top >> 15;
    for (int i = 0; i < 4; i++)
        v->m[i] = x.w[i];
}
#endif

INLINE void of_long(value *v, long double d)
{
#if __LDBL_MANT_DIG__ == 53
    of_double(v, d);
#elif __LDBL_MANT_DIG__ == 64
    union {
        long double d;
        u32 w[4];
    } x = { d };
    int top = x.w[2] & 0xFFFF, e = top & 0x7FFF;
    v->odd = e == 0x7FFF ? 1 + ((x.w[1] << 1 | x.w[0]) != 0) : 0;
    v->e = (e ? e : 1) - 16383 - 63;
    v->minus = top >> 15;
    v->m[0] = x.w[0];
    v->m[1] = x.w[1];
    v->m[2] = v->m[3] = 0;
#else
    of_quad(v, d);
#endif
}

#if __LDBL_MANT_DIG__ == 53
enum { WORDS = 90 };
#else
enum { WORDS = 1300 };
#endif

INLINE int scale(u32 *big, int n, u32 by, u32 plus)
{
    u64 carry = plus;
    for (int i = 0; i < n; i++) {
        carry += (u64)big[i] * by;
        big[i] = carry % 1000000000;
        carry /= 1000000000;
    }
    if (carry) {
        big[n++] = carry % 1000000000;
        if (carry >= 1000000000)
            big[n++] = carry / 1000000000;
    }
    return n;
}

__attribute__((noinline)) int __lasm_digits(const value *v, char *text, int *point)
{
    // `point` gets how many stand before the point.
    u32 big[WORDS];
    u32 m[4] = { v->m[0], v->m[1], v->m[2], v->m[3] };
    int n = 0, e = v->e;
    if (!(m[0] | m[1] | m[2] | m[3])) {
        text[0] = '0';
        *point = 1;
        return 1;
    }
    while (e < 0 && !(m[0] & 1)) {
        for (int i = 0; i < 3; i++)
            m[i] = m[i] >> 1 | m[i + 1] << 31;
        m[3] >>= 1;
        e++;
    }
    for (int i = 3; i >= 0; i--) {
        n = scale(big, n, 65536, m[i] >> 16);
        n = scale(big, n, 65536, m[i] & 65535);
    }
    int places = 0;
    if (e < 0) {
        // m / 2^p is m * 5^p with p digits after the point.
        places = -e;
        int left = places;
        for (; left >= 12; left -= 12)
            n = scale(big, n, 244140625, 0);
        u32 last = 1;
        while (left--)
            last *= 5;
        n = scale(big, n, last, 0);
    } else {
        for (; e >= 29; e -= 29)
            n = scale(big, n, 1u << 29, 0);
        n = scale(big, n, 1u << e, 0);
    }
    int digits = 0;
    for (int i = n - 1; i >= 0; i--) {
        char nine[9];
        u32 w = big[i];
        for (int j = 8; j >= 0; j--) {
            nine[j] = '0' + w % 10;
            w /= 10;
        }
        int skip = 0;
        while (!digits && skip < 9 && nine[skip] == '0')
            skip++;
        for (; skip < 9; skip++)
            text[digits++] = nine[skip];
    }
    *point = digits - places;
    return digits;
}

INLINE int cut(char *text, int n, int keep, int *point, int lean)
{
    if (keep >= n)
        return n;
    if (keep < 0) {
        text[0] = lean > 0 ? '1' : '0';
        *point -= lean > 0 ? keep - 1 : 0;
        return lean > 0;
    }
    int up = !lean && text[keep] > '5';
    for (int i = keep; i < n && lean > 0 && !up; i++)
        up = text[i] != '0';
    if (!lean && text[keep] == '5') {
        up = keep && (text[keep - 1] & 1);
        for (int i = keep + 1; i < n && !up; i++)
            up = text[i] != '0';
    }
    if (!up)
        return keep;
    int i = keep;
    while (i && text[i - 1] == '9')
        text[--i] = '0';
    if (i) {
        text[i - 1]++;
        return keep;
    }
    text[0] = '1';
    for (i = 1; i <= keep; i++)
        text[i] = '0';
    ++*point;
    return keep + 1;
}

__attribute__((noinline)) long __lasm_gaps(const char *sizes, long n)
{
    long gaps = 0;
    while (--n > 0)
        gaps += splits(sizes, n);
    return gaps;
}
__attribute__((noinline)) void __lasm_put_apart(out *o, const char *text, int n, int point, const char *sizes)
{
    const char *between = between_text();
    for (int i = 0; i < point;) {
        __lasm_put(o, i < n ? text + i : "0", 1);
        if (++i < point && splits(sizes, point - i))
            __lasm_put(o, between, strlen(between));
    }
}

__attribute__((noinline)) void __lasm_float(out *o, const value *v, int kind, int flags,
    long width, long precision)
{
    char text[WORDS * 9], tail[8];
    const char *sign = v->minus ? "-" : flags & PLUS ? "+" : flags & SPACE ? " " : "";
    if (v->odd) {
        const char *name = flags & UPPER ? (v->odd == 1 ? "INF" : "NAN") : v->odd == 1 ? "inf" : "nan";
        __lasm_field(o, flags, width, sign, 0, name, 3);
        return;
    }
    if (precision < 0)
        precision = 6;
    int point, n = __lasm_digits(v, text, &point), zero = text[0] == '0', ends = 0, lean = leaning(v->minus);
    if (kind == 'g') {
        if (!precision)
            precision = 1;
        n = cut(text, n, precision, &point, lean);
        if (n > precision)
            n = precision;
        if (!(flags & HASH))
            while (n > 1 && text[n - 1] == '0')
                n--;
        long shown = flags & HASH ? precision : n;
        if (point - 1 < -4 || point > precision) {
            kind = 'e';
            precision = shown - 1;
        } else {
            kind = 'f';
            precision = shown > point ? shown - point : 0;
        }
    } else {
        long keep = kind == 'e' ? precision + 1 : point + precision;
        if (kind == 'e' || !zero) {
            n = cut(text, n, keep > n ? n : keep, &point, lean);
            if (kind == 'e' && n > precision + 1)
                n = precision + 1;
        }
    }
    if (kind == 'e') {
        int e = zero ? 0 : point - 1, i = 0, size = e < 0 ? -e : e;
        tail[ends++] = flags & UPPER ? 'E' : 'e';
        tail[ends++] = e < 0 ? '-' : '+';
        char back[6];
        do {
            back[i++] = '0' + size % 10;
            size /= 10;
        } while (size || i < 2);
        while (i)
            tail[ends++] = back[--i];
        point = 1;
    }
    const char *mark = point_text();
    int dot = precision || flags & HASH;
    long before = point > 0 ? point : 1;
    const char *sizes = flags & GROUPS && point > 1 && *between_text() ? groups_text() : "";
    if (*sizes)
        before += __lasm_gaps(sizes, point);
    long all = strlen(sign) + before + dot + precision + ends;
    if (!(flags & (LEFT | ZERO)))
        __lasm_repeat(o, ' ', width - all);
    __lasm_put(o, sign, strlen(sign));
    if ((flags & (LEFT | ZERO)) == ZERO)
        __lasm_repeat(o, '0', width - all);
    if (*sizes) {
        __lasm_put_apart(o, text, n, point, sizes);
    } else if (point > 0) {
        long have = n < point ? n : point;
        __lasm_put(o, text, have);
        __lasm_repeat(o, '0', point - have);
    } else {
        __lasm_put(o, "0", 1);
    }
    if (dot)
        __lasm_put(o, mark, strlen(mark));
    long lead = point < 0 ? -point : 0;
    if (lead > precision)
        lead = precision;
    __lasm_repeat(o, '0', lead);
    long from = point > 0 ? point : 0, have = n > from ? n - from : 0;
    if (have > precision - lead)
        have = precision - lead;
    __lasm_put(o, text + from, have);
    __lasm_repeat(o, '0', precision - lead - have);
    __lasm_put(o, tail, ends);
    if (flags & LEFT)
        __lasm_repeat(o, ' ', width - all);
}

__attribute__((noinline)) void __lasm_hexfloat(out *o, const value *v, int flags, long width,
    long precision)
{
    char text[40];
    const char *names = flags & UPPER ? "0123456789ABCDEF" : "0123456789abcdef";
    char before[4] = { 0 };
    int at = 0, n = 0, e = 0;
    if (v->minus || flags & (PLUS | SPACE))
        before[at++] = v->minus ? '-' : flags & PLUS ? '+' : ' ';
    before[at++] = '0';
    before[at] = flags & UPPER ? 'X' : 'x';
    // The first digit is the leading bit, or four of them in an x87 number.
    int bits = __LDBL_MANT_DIG__ == 64 && v->m[2] == 0 && v->e >= -16445 && v->m[1] >> 31 ? 60
        : v->m[2] | v->m[3] || v->e < -16445 ? 112 : 52;
    int first = v->m[bits / 32] >> bits % 32 & 15, count = bits / 4, any = 0;
    for (int i = 0; i < 4; i++)
        any |= v->m[i] != 0;
    u8 digit[29];
    for (int i = 0; i < count; i++) {
        int low = bits - 4 * (i + 1);
        digit[i] = v->m[low / 32] >> low % 32 & 15;
    }
    int keep = count;
    if (precision < 0)
        while (keep && !digit[keep - 1])
            keep--;
    else if (precision < count) {
        keep = precision;
        int rest = digit[keep], more = 0, lean = leaning(v->minus), odd = keep ? digit[keep - 1] & 1 : first & 1;
        for (int i = keep + 1; i < count; i++)
            more |= digit[i];
        if (lean ? lean > 0 && (rest || more) : rest > 8 || (rest == 8 && (more || odd))) {
            int i = keep;
            while (i && digit[i - 1] == 15)
                digit[--i] = 0;
            if (i)
                digit[i - 1]++;
            else
                first++;
        }
    }
    e = any ? v->e + bits : 0;
    if (first == 16) {
        first = 1;
        e += 4;
    }
    text[n++] = names[first & 15];
    long extra = 0;
    if (keep || precision > 0 || flags & HASH) {
        const char *mark = point_text();
        text[n++] = *mark;
        for (; *++mark; extra += o->wide != 0)
            text[n++] = *mark;
    }
    for (int i = 0; i < keep; i++)
        text[n++] = names[digit[i]];
    char tail[8], back[6];
    int ends = 0, i = 0, size = e < 0 ? -e : e;
    tail[ends++] = flags & UPPER ? 'P' : 'p';
    tail[ends++] = e < 0 ? '-' : '+';
    do {
        back[i++] = '0' + size % 10;
        size /= 10;
    } while (size);
    while (i)
        tail[ends++] = back[--i];
    long more = precision > keep ? precision - keep : 0;
    long blank = width - (long)strlen(before) - n - more - ends + extra;
    if (!(flags & (LEFT | ZERO)))
        __lasm_repeat(o, ' ', blank);
    __lasm_put(o, before, strlen(before));
    if ((flags & (LEFT | ZERO)) == ZERO)
        __lasm_repeat(o, '0', blank);
    __lasm_put(o, text, n);
    __lasm_repeat(o, '0', more);
    __lasm_put(o, tail, ends);
    if (flags & LEFT)
        __lasm_repeat(o, ' ', blank);
}

INLINE long characters(const char *s, long most)
{
    long n = 0;
    for (; s[n]; n++)
        if ((s[n] & 0xC0) != 0x80 && !most--)
            break;
    return n;
}

__attribute__((noinline)) void __lasm_wide_text(out *o, int flags, long width, long most, const wchar *s)
{
    char buf[4];
    long bytes = 0, n = 0, shown = 0;
    for (; most < 0 || shown < most; n++) {
        if (!s[n])
            break;
        long size = wcrtomb(buf, s[n], 0);
        if (size < 0) {
            o->failed = 1;
            return;
        }
        long counts = o->wide ? 1 : size;
        if (most >= 0 && shown + counts > most)
            break;
        shown += counts;
    }
    if (!(flags & LEFT))
        __lasm_repeat(o, ' ', width - shown);
    for (long i = 0; i < n; i++)
        __lasm_put(o, buf, wcrtomb(buf, s[i], 0));
    if (flags & LEFT)
        __lasm_repeat(o, ' ', width - shown);
}

__attribute__((noinline)) void __lasm_print_apart(out *o, int flags, long width, long precision,
    const char *before, const char *digits, long n, int shift)
{
    char text[256];
    long zeros = (precision < 0 ? 1 : precision) - n;
    long bytes = __lasm_grouped(text, digits, n, flags & GROUPS ? groups_text() : "", between_text(),
        flags & OWN && !shift);
    long blank = width - (long)strlen(before) - bytes;
    if (o->wide)
        for (long i = 0; i < bytes; i++)
            blank += (text[i] & 0xC0) == 0x80;
    if (precision < 0 && (flags & (LEFT | ZERO)) == ZERO && blank > zeros)
        zeros = blank;
    if (shift == 3 && flags & HASH && zeros < 1)
        zeros = 1;
    __lasm_field(o, flags, width, before, zeros > 0 ? zeros : 0, text, bytes);
}

__attribute__((noinline)) void __lasm_own_float(out *o, const value *v, int kind, int flags, long width,
    long precision)
{
    char none;
    out plain;
    plain.wide = 0;
    plain.to = &none;
    plain.room = plain.total = 0;
    __lasm_float(&plain, v, kind, flags, width, precision);
    char text[plain.total + 1];
    plain.to = text;
    plain.room = plain.total;
    __lasm_float(&plain, v, kind, flags, width, precision);
    for (const char *s = text; s < plain.to; s++) {
        const char *own = *s - '0' < 10u ? own_digit(*s - '0') : s;
        __lasm_put(o, own, own == s ? 1 : strlen(own));
    }
}

typedef struct {
    va_list args;
    // For a format that numbers its arguments, all of them and which one is next.
    u64 (*all)[2];
    int next;
} list;
#define NEXT(l, type) ((l)->all ? *(type *)(l)->all[(l)->next] : __builtin_va_arg((l)->args, type))

INLINE int position(const char **f)
{
    // The number in `%2$d`, or 0.
    int n = 0;
    const char *s = *f;
    while (*s - '0' < 10u && n < 4096)
        n = n * 10 + *s++ - '0';
    if (*s != '$' || n > 4096)
        return 0;
    *f = s + 1;
    return n;
}
INLINE int size_of(const char **from, int *wide)
{
    // 16 stands for `L`.
    int size = 4;
    const char *f = *from;
    for (;; f++) {
        if (*f == 'h')
            size /= 2;
        else if (*f == 'l')
            size = size == 4 ? sizeof(long) : 8;
        else if (*f == 'z' || *f == 't')
            size = sizeof(long);
        else if (*f == 'j' || *f == 'q')
            size = 8;
        else if (*f == 'L')
            size = 16;
        else
            break;
        *wide |= *f == 'l';
        if (*f == 'l' && sizeof(long) == 4 && f[1] == 'l')
            size = 8, f++;
    }
    *from = f;
    return size;
}
enum { NONE, WORD, LONGER, REAL, LONG_REAL, ADDRESS };
NOINLINE int __lasm_kinds_of(const char *f, u8 *kinds)
{
    // Which kind each argument is. Without `kinds`, only how many there are.
    int most = 0;
#define IS(which, kind)            \
    {                              \
        int n = which;             \
        if (n > most)              \
            most = n;              \
        if (kinds)                 \
            kinds[n] = kind;       \
    }
    while (*f) {
        if (*f++ != '%')
            continue;
        int which = position(&f), wide = 0;
        while (*f && strchr("-+ #0'I", *f))
            f++;
        for (int part = 0; part < 2; part++) {
            if (part && *f++ != '.') {
                f--;
                break;
            }
            if (*f == '*') {
                f++;
                IS(position(&f), WORD)
            }
            while (*f - '0' < 10u)
                f++;
        }
        int size = size_of(&f, &wide), c = *f;
        if (!c)
            break;
        f++;
        if (c == '%' || c == 'm')
            continue;
        IS(which, strchr("aAeEfFgG", c) ? size == 16 ? LONG_REAL : REAL
            : strchr("sSnp", c) ? ADDRESS : size >= 8 ? LONGER : WORD)
    }
    return most;
}
void __lasm_print(out *o, const char *f, list *l);
NOINLINE void __lasm_print_numbered(out *o, const char *f, list *l)
{
    int n = __lasm_kinds_of(f, 0);
    u8 kinds[n + 1];
    // Each has room for a `long double`.
    u64 all[n + 1][2] __attribute__((aligned(16)));
    for (int i = 0; i <= n; i++)
        kinds[i] = all[i][0] = all[i][1] = 0;
    __lasm_kinds_of(f, kinds);
    for (int i = 1; i <= n; i++) {
        if (kinds[i] == REAL)
            *(double *)all[i] = NEXT_DOUBLE(l->args);
        else if (kinds[i] == LONG_REAL)
            *(long double *)all[i] = NEXT_LONG(l->args);
        else if (kinds[i] == LONGER)
            all[i][0] = __builtin_va_arg(l->args, u64);
        else if (kinds[i] == ADDRESS)
            all[i][0] = (uptr)__builtin_va_arg(l->args, void *);
        else
            all[i][0] = __builtin_va_arg(l->args, u32);
    }
    l->all = all;
    __lasm_print(o, f, l);
}

__attribute__((noinline)) void __lasm_print(out *o, const char *f, list *l)
{
    for (;;) {
        const char *from = f;
        while (*f && *f != '%')
            f++;
        __lasm_put(o, from, f - from);
        if (!*f)
            return;
        const char *start = f++;
        int flags = 0, which = *f - '1' < 9u ? position(&f) : 0;
        if (which && !l->all) {
            __lasm_print_numbered(o, start, l);
            return;
        }
        for (;; f++) {
            int flag = *f == '-' ? LEFT : *f == '+' ? PLUS : *f == ' ' ? SPACE
                : *f == '#' ? HASH : *f == '0' ? ZERO : *f == '\'' ? GROUPS : *f == 'I' ? OWN : 0;
            if (!flag)
                break;
            flags |= flag;
        }
        long width = 0, precision = -1;
        if (*f == '*') {
            f++;
            l->next = l->all ? position(&f) : 0;
            width = NEXT(l, int);
            if (width < 0) {
                width = -width;
                flags |= LEFT;
            }
        }
        while (*f - '0' < 10u)
            width = width * 10 + *f++ - '0';
        if (*f == '.') {
            f++;
            precision = 0;
            if (*f == '*') {
                f++;
                l->next = l->all ? position(&f) : 0;
                precision = NEXT(l, int);
            }
            while (*f - '0' < 10u)
                precision = precision * 10 + *f++ - '0';
        }
        int wide = 0, size = size_of(&f, &wide);
        l->next = which;
        char c = *f++, text[24], before[3] = { 0 };
        if (c == 'E' || c == 'F' || c == 'G' || c == 'A') {
            flags |= UPPER;
            c += 32;
        }
        if (c == 'S' || c == 'C') {
            c += 32;
            wide = 1;
        }
        switch (c) {
        case '%':
            __lasm_put(o, "%", 1);
            continue;
        case 'c':
            if (wide) {
                wchar one[2] = { NEXT(l, wchar), 0 };
                if (one[0]) {
                    __lasm_wide_text(o, flags, width, -1, one);
                    continue;
                }
                text[0] = 0;
                __lasm_field(o, flags, width, "", 0, text, 1);
                continue;
            }
            text[0] = NEXT(l, int);
            __lasm_field(o, flags, width, "", 0, text, 1);
            continue;
        case 'm':
        case 's': {
            const char *s = c == 'm' ? strerror(__lasm_errno) : NEXT(l, const char *);
            if (wide && s && c == 's') {
                __lasm_wide_text(o, flags, width, precision, (const wchar *)s);
                continue;
            }
            if (!s)
                s = precision < 0 || precision >= 6 ? "(null)" : "";
            __lasm_field(o, flags, width, "", 0, s, precision < 0 ? strlen(s)
                : o->wide ? characters(s, precision) : strnlen(s, precision));
            continue;
        }
        case 'n': {
            void *at = NEXT(l, void *);
            if (size == 8)
                *(i64 *)at = o->total;
            else if (size == 4)
                *(int *)at = o->total;
            else if (size == 2)
                *(short *)at = o->total;
            else
                *(char *)at = o->total;
            continue;
        }
        case 'e':
        case 'f':
        case 'g':
        case 'a': {
            value v;
            if (size == 16)
                of_long(&v, l->all ? *(long double *)l->all[which] : NEXT_LONG(l->args));
            else
                of_double(&v, l->all ? *(double *)l->all[which] : NEXT_DOUBLE(l->args));
            if (c == 'a' && !v.odd)
                __lasm_hexfloat(o, &v, flags, width, precision);
            else if (flags & OWN)
                __lasm_own_float(o, &v, c, flags, width, precision);
            else
                __lasm_float(o, &v, c, flags, width, precision);
            continue;
        }
        case 'd':
        case 'i':
        case 'u':
        case 'x':
        case 'X':
        case 'o':
        case 'b':
        case 'p':
            break;
        default:
            if (!c)
                return;
            __lasm_put(o, start, f - start);
            continue;
        }
        u64 n;
        if (c == 'p') {
            n = (uptr)NEXT(l, void *);
            if (!n) {
                __lasm_field(o, flags, width, "", 0, "(nil)", 5);
                continue;
            }
            flags |= HASH;
        } else if (size >= 8) {
            n = NEXT(l, u64);
        } else {
            n = NEXT(l, u32);
        }
        int at = 0;
        if (c == 'd' || c == 'i') {
            i64 s = size >= 8 ? (i64)n : size == 4 ? (int)n : size == 2 ? (short)n : (signed char)n;
            n = s < 0 ? -(u64)s : (u64)s;
            if (s < 0 || flags & (PLUS | SPACE))
                before[at++] = s < 0 ? '-' : flags & PLUS ? '+' : ' ';
        } else if (size < 4) {
            n &= size == 2 ? 0xFFFF : 0xFF;
        }
        u32 shift = c == 'o' ? 3 : c == 'b' ? 1 : c == 'x' || c == 'X' || c == 'p' ? 4 : 0;
        char digits[64];
        int i = 64;
        if (n && flags & HASH && (shift == 4 || shift == 1)) {
            before[0] = '0';
            before[1] = c == 'p' ? 'x' : c;
        }
        const char *names = c == 'X' ? "0123456789ABCDEF" : "0123456789abcdef";
        if (shift) {
            for (; n; n >>= shift)
                digits[--i] = names[n & ((1 << shift) - 1)];
        } else {
            for (; n >> 32; n /= 10)
                digits[--i] = '0' + n % 10;
            for (u32 low = n; low; low /= 10)
                digits[--i] = '0' + low % 10;
        }
        if (flags & (GROUPS | OWN)) {
            __lasm_print_apart(o, flags, width, precision, before, digits + i, 64 - i, shift);
            continue;
        }
        long zeros = (precision < 0 ? 1 : precision) - (64 - i);
        if (precision < 0 && (flags & (LEFT | ZERO)) == ZERO) {
            long fill = width - (long)strlen(before) - (64 - i);
            if (fill > zeros)
                zeros = fill;
        }
        if (c == 'o' && flags & HASH && zeros < 1)
            zeros = 1;
        __lasm_field(o, flags, width, before, zeros > 0 ? zeros : 0, digits + i, 64 - i);
    }
}

int vfprintf(void *file, const char *format, va_list args)
{
    out o;
    o.file = file;
    o.to = 0;
    o.total = o.held = 0;
    o.wide = 0;
    o.failed = 0;
    list l;
    l.all = 0;
    __builtin_va_copy(l.args, args);
    __lasm_print(&o, format, &l);
    fwrite(o.buf, 1, o.held, file);
    return o.failed ? -1 : o.total;
}

int vsnprintf(char *to, size_t size, const char *format, va_list args)
{
    out o;
    char none;
    o.to = size ? to : &none;
    o.room = size ? size - 1 : 0;
    o.total = o.held = 0;
    o.wide = 0;
    o.failed = 0;
    list l;
    l.all = 0;
    __builtin_va_copy(l.args, args);
    __lasm_print(&o, format, &l);
    *o.to = 0;
    return o.failed ? -1 : o.total;
}

__attribute__((noinline)) int __lasm_from_float(char *to, size_t size, const char *format, const value *v)
{
    // The format is only `%`, a precision and the letter.
    out o;
    char none;
    o.to = size ? to : &none;
    o.room = size ? size - 1 : 0;
    o.total = o.held = 0;
    o.wide = 0;
    o.failed = 0;
    long precision = -1;
    if (*++format == '.')
        for (precision = 0; *++format - '0' < 10u;)
            precision = precision * 10 + *format - '0';
    int kind = *format | 32, flags = *format == kind ? 0 : UPPER;
    if (kind == 'a' && !v->odd)
        __lasm_hexfloat(&o, v, flags, 0, precision);
    else
        __lasm_float(&o, v, kind, flags, 0, precision);
    *o.to = 0;
    return o.total;
}
#define FROM(name, type, take)                                       \
    int name(char *to, size_t size, const char *format, type d)      \
    {                                                                \
        value v;                                                     \
        take(&v, d);                                                 \
        return __lasm_from_float(to, size, format, &v);              \
    }
FROM(strfromf, float, of_double)
FROM(strfromd, double, of_double)
FROM(strfroml, long double, of_long)
FROM(strfromf32, float, of_double)
FROM(strfromf64, double, of_double)
FROM(strfromf32x, double, of_double)
#if __LDBL_MANT_DIG__ != 53
FROM(strfromf64x, long double, of_long)
FROM(strfromf128, quad, of_quad)
#endif

int vsprintf(char *to, const char *format, va_list args)
{
    return vsnprintf(to, 0x7FFFFFFF, format, args);
}
int vprintf(const char *format, va_list args) { return vfprintf(stdout, format, args); }

#define SHOW(call)                          \
    va_list args;                           \
    __builtin_va_start(args, format);       \
    int n = call;                           \
    __builtin_va_end(args);                 \
    return n

int printf(const char *format, ...) { SHOW(vfprintf(stdout, format, args)); }
int fprintf(void *file, const char *format, ...) { SHOW(vfprintf(file, format, args)); }
int sprintf(char *to, const char *format, ...) { SHOW(vsprintf(to, format, args)); }
int snprintf(char *to, size_t size, const char *format, ...)
{
    SHOW(vsnprintf(to, size, format, args));
}
int __printf_chk(int level, const char *format, ...) { SHOW(vfprintf(stdout, format, args)); }
int __fprintf_chk(void *file, int level, const char *format, ...)
{
    SHOW(vfprintf(file, format, args));
}

int __vsnprintf_chk(char *to, size_t size, int level, size_t room, const char *format, va_list args)
{
    if (room < size)
        __chk_fail();
    return vsnprintf(to, size, format, args);
}

int __vsprintf_chk(char *to, int level, size_t room, const char *format, va_list args)
{
    size_t n = vsnprintf(to, room < 0x7FFFFFFF ? room : 0x7FFFFFFF, format, args);
    if (n >= room)
        __chk_fail();
    return n;
}
int __vprintf_chk(int level, const char *format, va_list args) { return vprintf(format, args); }
int __vfprintf_chk(void *file, int level, const char *format, va_list args)
{
    return vfprintf(file, format, args);
}
int vdprintf(int fd, const char *format, va_list args)
{
    return vfprintf((void *)(uptr)fd, format, args);
}
int dprintf(int fd, const char *format, ...) { SHOW(vdprintf(fd, format, args)); }
int __vdprintf_chk(int fd, int level, const char *format, va_list args)
{
    return vdprintf(fd, format, args);
}
int __dprintf_chk(int fd, int level, const char *format, ...) { SHOW(vdprintf(fd, format, args)); }

int vasprintf(char **to, const char *format, va_list args)
{
    int n = vsnprintf(0, 0, format, args);
    char *text = n < 0 ? 0 : malloc(n + 1);
    if (!text)
        return -1;
    vsnprintf(text, n + 1, format, args);
    *to = text;
    return n;
}
int asprintf(char **to, const char *format, ...) { SHOW(vasprintf(to, format, args)); }
int __vasprintf_chk(char **to, int level, const char *format, va_list args)
{
    return vasprintf(to, format, args);
}
int __asprintf_chk(char **to, int level, const char *format, ...) { SHOW(vasprintf(to, format, args)); }

int __snprintf_chk(char *to, size_t size, int level, size_t room, const char *format, ...)
{
    SHOW(__vsnprintf_chk(to, size, level, room, format, args));
}
int __sprintf_chk(char *to, int level, size_t room, const char *format, ...)
{
    SHOW(__vsprintf_chk(to, level, room, format, args));
}

void __lasm_wide_file(out *o, const char *s, size_t n)
{
    size_t before = o->total;
    o->wide = 0;
    __lasm_put(o, s, n);
    o->wide = __lasm_wide_file;
    for (size_t i = 0; i < n; i++)
        before += (s[i] & 0xC0) != 0x80;
    o->total = before;
}

void __lasm_wide_memory(out *o, const char *s, size_t n)
{
    for (size_t i = 0; i < n; o->total++) {
        wchar c = 0;
        long used = mbrtowc(&c, s + i, n - i, 0);
        i += used > 0 ? used : 1;
        if (o->room) {
            *(wchar *)o->to = c;
            o->to += sizeof c;
            o->room--;
        }
    }
}

__attribute__((noinline)) int __lasm_print_wide(out *o, const wchar *format, list *l)
{
    const wchar *from = format;
    long n = wcsnrtombs(0, &from, -1, 0, 0);
    if (n < 0)
        return -1;
    char text[n + 1];
    wcsnrtombs(text, &format, -1, n + 1, 0);
    o->total = o->held = o->failed = 0;
    __lasm_print(o, text, l);
    return o->failed ? -1 : 0;
}

int vfwprintf(void *file, const wchar *format, va_list args)
{
    out o;
    o.file = file;
    o.to = 0;
    o.wide = __lasm_wide_file;
    list l;
    l.all = 0;
    __builtin_va_copy(l.args, args);
    int failed = __lasm_print_wide(&o, format, &l);
    if (failed)
        return failed;
    fwrite(o.buf, 1, o.held, file);
    return o.total;
}

int vswprintf(wchar *to, size_t size, const wchar *format, va_list args)
{
    out o;
    if (!size)
        return -1;
    o.to = (char *)to;
    o.room = size - 1;
    o.wide = __lasm_wide_memory;
    list l;
    l.all = 0;
    __builtin_va_copy(l.args, args);
    int failed = __lasm_print_wide(&o, format, &l);
    *(wchar *)o.to = 0;
    return failed || o.total >= size ? -1 : o.total;
}
int vwprintf(const wchar *format, va_list args) { return vfwprintf(stdout, format, args); }
int wprintf(const wchar *format, ...) { SHOW(vfwprintf(stdout, format, args)); }
int fwprintf(void *file, const wchar *format, ...) { SHOW(vfwprintf(file, format, args)); }
int swprintf(wchar *to, size_t size, const wchar *format, ...)
{
    SHOW(vswprintf(to, size, format, args));
}
int __wprintf_chk(int level, const wchar *format, ...) { SHOW(vfwprintf(stdout, format, args)); }
int __fwprintf_chk(void *file, int level, const wchar *format, ...)
{
    SHOW(vfwprintf(file, format, args));
}
int __swprintf_chk(wchar *to, size_t size, int level, size_t room, const wchar *format, ...)
{
    if (room < size)
        __chk_fail();
    SHOW(vswprintf(to, size, format, args));
}
