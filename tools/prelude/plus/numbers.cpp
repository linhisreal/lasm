#include <algorithm>
#include <cerrno>
#include <cfloat>
#include <charconv>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <limits>
#include <locale.h>

extern "C" const unsigned *__lasm_rules[];

using std::chars_format;
using std::errc;
using std::max;
using std::min;
using std::numeric_limits;
using std::to_chars_result;

namespace {
// These never follow the locale, which `printf` and `strtod` do.
struct plain_point {
    const unsigned *before = __lasm_rules[LC_NUMERIC];
    plain_point() { __lasm_rules[LC_NUMERIC] = 0; }
    ~plain_point() { __lasm_rules[LC_NUMERIC] = before; }
};
float read(const char *s, float) { return strtof(s, 0); }
double read(const char *s, double) { return strtod(s, 0); }
long double read(const char *s, long double) { return strtold(s, 0); }

int text_of(char *to, size_t room, char how, int precision, long double v)
{
    const char format[] = { '%', '.', '*', 'L', how, 0 };
    return snprintf(to, room, format, precision, v);
}
template <class T> struct limits : numeric_limits<T> { };

#if __LDBL_MANT_DIG__ == 64
using quad = __float128;
using bits128 = unsigned __int128;
extern "C" quad strtof128(const char *, char **);
extern "C" int strfromf128(char *, size_t, const char *, quad);
quad read(const char *s, quad) { return strtof128(s, 0); }
int text_of(char *to, size_t room, char how, int precision, quad v)
{
    char format[16];
    snprintf(format, sizeof format, "%%.%d%c", precision, how);
    return strfromf128(to, room, format, v);
}
template <> struct limits<quad> {
    static constexpr int digits = 113, digits10 = 33, max_digits10 = 36, min_exponent = -16381;
    static quad min() { return __builtin_bit_cast(quad, bits128(1) << 112); }
    static quad infinity() { return numeric_limits<double>::infinity(); }
    static quad quiet_NaN() { return numeric_limits<double>::quiet_NaN(); }
};
int top(quad v) { return int(__builtin_bit_cast(bits128, v) >> 112); }
bool isfinite(quad v) { return (top(v) & 0x7FFF) != 0x7FFF; }
bool isnan(quad v) { return v != v; }
bool isinf(quad v) { return !isfinite(v) && !isnan(v); }
bool signbit(quad v) { return top(v) >> 15 & 1; }
quad fabs(quad v) { return signbit(v) ? -v : v; }
quad ldexp(quad v, int by)
{
    // Only for numbers near 1, whose exponent has room.
    return __builtin_bit_cast(quad, __builtin_bit_cast(bits128, v) + (bits128(by) << 112));
}
quad frexp(quad v, int *power)
{
    int more = 0;
    if (!(top(v) & 0x7FFF)) {
        v *= 0x1p120;
        more = -120;
    }
    *power = (top(v) & 0x7FFF) - 16382 + more;
    return ldexp(v, more - *power);
}
quad nearbyint(quad v)
{
    const quad whole = quad(1ull << 56) * (1ull << 56);
    return v + whole - whole;
}
#elif __LDBL_MANT_DIG__ == 113
using quad = long double;
#endif

// The 16-bit formats, whose numbers the headers pass as `float`.
template <int Digits, int Lowest, int Highest> struct narrow {
    float value;
    narrow(float v = 0) : value(v) { }
    operator float() const { return value; }
    narrow operator-() const { return -value; }
};
using half = narrow<11, -14, 16>;
using brain = narrow<8, -126, 128>;
template <int D, int L, int H> struct limits<narrow<D, L, H>> : numeric_limits<float> {
    static constexpr int digits10 = (D - 1) * 30103 / 100000, max_digits10 = D * 30103 / 100000 + 2;
    static float min() { return std::ldexp(1.0f, L); }
    static narrow<D, L, H> infinity() { return numeric_limits<float>::infinity(); }
    static narrow<D, L, H> quiet_NaN() { return numeric_limits<float>::quiet_NaN(); }
};
int side(const char *s, double v)
{
    // Whether the number in `s` is above (1) or below (-1) `v`, the `double` next to it.
    const bool hex = s[1] == 'x';
    char exact[200];
    snprintf(exact, sizeof exact, "%.180e", v);
    exact[1] = exact[0];
    const char *digits = exact + 1;
    s += strspn(s, "0x.");
    // 0.99... is below 1, whose first digit is less.
    if (!hex && *s == '9' && *digits == '1')
        return -1;
    for (; *s && *s != 'e' && *s != 'E'; s++) {
        if (*s == '.')
            continue;
        const char other = *digits == 'e' ? '0' : *digits++;
        if (*s != other)
            return *s > other ? 1 : -1;
    }
    return strspn(digits, "0") < strcspn(digits, "e") ? -1 : 0;
}
template <int D, int L, int H> narrow<D, L, H> read(const char *s, narrow<D, L, H>)
{
    int lean = 0;
    double v;
    if (s[1] == 'x') {
        // 13 digits fit a `double`, and of the others only whether they are all 0 counts.
        char *text = strdup(s), *at = text + 2 + strspn(text + 2, "0.");
        for (int n = 0; *at && (*at | 0x20) != 'p'; at++)
            if (*at != '.' && n++ >= 13) {
                lean |= *at != '0';
                *at = '0';
            }
        v = strtod(text, 0);
        free(text);
    } else {
        v = strtod(s, 0);
    }
    int power;
    std::frexp(v, &power);
    if (!v || power > H)
        return v ? numeric_limits<float>::infinity() : 0;
    const double step = std::ldexp(1.0, max(power - 1, L) - (D - 1)), count = v / step, whole = std::floor(count);
    double over = count - whole;
    if (over == 0.5) {
        if (s[1] != 'x')
            lean = side(s, v);
        over += lean ? lean : std::fmod(whole, 2) - 0.5;
    }
    const float made = float((whole + (over > 0.5)) * step);
    return std::frexp(made, &power), power > H ? numeric_limits<float>::infinity() : made;
}
using std::fabs;
using std::frexp;
using std::isfinite;
using std::isinf;
using std::isnan;
using std::ldexp;
using std::nearbyint;
using std::signbit;

template <class T> using printed = std::conditional_t<sizeof(T) <= 8, long double, T>;

struct shortest {
    char digits[40];
    int count, power;
};
}

template <class T> static bool __lasm_reads_as(const shortest &s, T v)
{
    char text[56];
    snprintf(text, sizeof text, "%.*se%d", s.count, s.digits, s.power - s.count + 1);
    return read(text, v) == v;
}
template <class T> static shortest __lasm_shortest(T v)
{
    shortest s;
    int unused;
    // Any number of this many digits comes back from T unchanged, so a shorter one would show as zeros.
    const int sure = v < limits<T>::min() ? 1 : limits<T>::digits10;
    const bool power_of_two = frexp(v, &unused) == T(0.5);
    for (int n = sure;; n++) {
        char text[56];
        text_of(text, sizeof text, 'e', n - 1, printed<T>(v));
        s.digits[0] = text[0];
        memcpy(s.digits + 1, text + 2, n - 1);
        s.count = n;
        s.power = atoi(strchr(text, 'e') + 1);
        if (n >= limits<T>::max_digits10 || __lasm_reads_as(s, v))
            break;
        if (!power_of_two)
            continue;
        // More numbers above a power of two read as it than below, so the next one up may.
        int last = n;
        while (last && s.digits[last - 1] == '9')
            s.digits[--last] = '0';
        if (last) {
            s.digits[last - 1]++;
        } else {
            s.digits[0] = '1';
            s.power++;
        }
        if (__lasm_reads_as(s, v))
            break;
    }
    while (s.count > 1 && s.digits[s.count - 1] == '0')
        s.count--;
    if (s.count == 1 && s.digits[0] >= '5') {
        // GCC takes 1e-40 over 9e-41 where both read as it.
        shortest up = s;
        up.digits[0] = '1';
        up.power++;
        if (__lasm_reads_as(up, v))
            return up;
    }
    return s;
}

static to_chars_result __lasm_put(char *first, char *last, const char *text, size_t n)
{
    if (size_t(last - first) < n)
        return { last, errc::value_too_large };
    memcpy(first, text, n);
    return { first + n, errc{} };
}
template <class T> static to_chars_result __lasm_print(char *first, char *last, char how, int precision, T v)
{
    const size_t room = last - first;
    const size_t n = text_of(first, room, how, precision, printed<T>(v));
    if (n < room)
        return { first + n, errc{} };
    if (n > room)
        return { last, errc::value_too_large };
    char *text = static_cast<char *>(malloc(n + 1));
    if (!text)
        return { last, errc::not_enough_memory };
    text_of(text, n + 1, how, precision, printed<T>(v));
    memcpy(first, text, n);
    free(text);
    return { last, errc{} };
}
template <class T> static bool __lasm_special(char *&first, char *last, T v, to_chars_result &r)
{
    if (!isfinite(v)) {
        const bool minus = signbit(v);
        r = __lasm_put(first, last, isnan(v) ? "-nan" + !minus : "-inf" + !minus, 3 + minus);
        return true;
    }
    if (signbit(v)) {
        if (first == last) {
            r = { last, errc::value_too_large };
            return true;
        }
        *first++ = '-';
    }
    return false;
}

template <class T> static to_chars_result __lasm_hex(char *first, char *last, T v, int precision)
{
    int power = 0;
    char digits[34] = { '0' };
    int count = 1;
    if (v != 0) {
        T part = frexp(v, &power) * 2;
        power--;
        // Only a wanted number of digits is counted from where such a small number's digits start.
        if (precision >= 0 && power < limits<T>::min_exponent - 1) {
            part = ldexp(part, power - (limits<T>::min_exponent - 1));
            power = limits<T>::min_exponent - 1;
        }
        // The digit before the point has the bits that the ones after it leave over.
        const int over = (limits<T>::digits - 1) % 4;
        if (sizeof(T) > 8 && over) {
            part = ldexp(part, over);
            power -= over;
        }
        const int most = (limits<T>::digits + 2) / 4;
        if (precision >= 0 && precision < most) {
            T scaled = ldexp(part, 4 * precision);
            part = ldexp(nearbyint(scaled), -4 * precision);
        }
        for (count = 0; count <= most; count++) {
            const int d = int(part);
            digits[count] = "0123456789abcdef"[d];
            part = (part - d) * 16;
        }
        while (count > 1 && digits[count - 1] == '0')
            count--;
    }
    char end[12];
    const size_t ends = snprintf(end, sizeof end, "p%+d", power), after = precision < 0 ? count - 1 : precision;
    if (size_t(last - first) < 1 + (after ? 1 + after : 0) + ends)
        return { last, errc::value_too_large };
    *first++ = digits[0];
    if (after) {
        *first++ = '.';
        memset(first, '0', after);
        memcpy(first, digits + 1, min<size_t>(after, count - 1));
        first += after;
    }
    memcpy(first, end, ends);
    return { first + ends, errc{} };
}

template <class T> static to_chars_result __lasm_to_chars(char *first, char *last, T v, chars_format format)
{
    plain_point plain;
    to_chars_result r;
    if (__lasm_special(first, last, v, r))
        return r;
    v = fabs(v);
    if (format == chars_format::hex)
        return __lasm_hex(first, last, v, -1);
    shortest s;
    if (v == 0) {
        s.digits[0] = '0';
        s.count = 1;
        s.power = 0;
    } else {
        s = __lasm_shortest(v);
    }
    const int size = s.power < 0 ? 1 - s.power + s.count : max(s.power + 1, s.count + (s.count > s.power + 1));
    char end[12];
    const int ends = snprintf(end, sizeof end, "e%c%02d", s.power < 0 ? '-' : '+', abs(s.power));
    const int other = s.count + (s.count > 1) + ends;
    bool fixed = format == chars_format::fixed;
    if (format == chars_format{})
        fixed = size <= other;
    else if (format == chars_format::general)
        fixed = s.power >= -4 && s.power < 6;
    if (!fixed) {
        if (last - first < other)
            return { last, errc::value_too_large };
        *first++ = s.digits[0];
        if (s.count > 1) {
            *first++ = '.';
            memcpy(first, s.digits + 1, s.count - 1);
            first += s.count - 1;
        }
        memcpy(first, end, ends);
        return { first + ends, errc{} };
    }
    if (last - first < size)
        return { last, errc::value_too_large };
    // A whole number has all its own digits, also the ones that the shortest form leaves out.
    if (s.power >= s.count)
        return __lasm_print(first, last, 'f', 0, v);
    if (s.power < 0) {
        memset(first, '0', 1 - s.power);
        first[1] = '.';
        memcpy(first + 1 - s.power, s.digits, s.count);
    } else {
        const int whole = s.power + 1;
        memcpy(first, s.digits, min(whole, s.count));
        if (s.count > whole) {
            first[whole] = '.';
            memcpy(first + whole + 1, s.digits + whole, s.count - whole);
        }
    }
    return { first + size, errc{} };
}
template <class T>
static to_chars_result __lasm_to_chars(char *first, char *last, T v, chars_format format, int precision)
{
    plain_point plain;
    to_chars_result r;
    if (precision < 0)
        precision = 6;
    if (__lasm_special(first, last, v, r))
        return r;
    v = fabs(v);
    if (format == chars_format::hex)
        return __lasm_hex(first, last, v, precision);
    const char how = format == chars_format::fixed ? 'f' : format == chars_format::scientific ? 'e' : 'g';
    return __lasm_print(first, last, how, precision, v);
}

static bool __lasm_word(const char *from, const char *last, const char *word)
{
    for (; *word; from++, word++)
        if (from == last || (*from | 0x20) != *word)
            return false;
    return true;
}
static inline bool is_digit(char c, bool hex)
{
    return unsigned(c - '0') < 10 || hex && unsigned((c | 0x20) - 'a') < 6;
}
template <class T>
static std::from_chars_result __lasm_from_chars(const char *first, const char *last, T &to, chars_format format)
{
    const char *at = first;
    const bool minus = at != last && *at == '-', hex = format == chars_format::hex;
    at += minus;
    if (__lasm_word(at, last, "inf")) {
        to = minus ? -limits<T>::infinity() : limits<T>::infinity();
        return { at + (__lasm_word(at, last, "infinity") ? 8 : 3), errc{} };
    }
    if (__lasm_word(at, last, "nan")) {
        at += 3;
        if (at != last && *at == '(') {
            const char *end = at + 1;
            while (end != last && (*end == '_' || is_digit(*end, false) || unsigned((*end | 0x20) - 'a') < 26))
                end++;
            if (end != last && *end == ')')
                at = end + 1;
        }
        to = minus ? -limits<T>::quiet_NaN() : limits<T>::quiet_NaN();
        return { at, errc{} };
    }
    const char *const start = at;
    bool any = false, point = false, something = false;
    for (; at != last; at++) {
        if (*at == '.' && !point) {
            point = true;
        } else if (is_digit(*at, hex)) {
            any = true;
            something |= *at != '0';
        } else {
            break;
        }
    }
    if (!any)
        return { first, errc::invalid_argument };
    bool power = false;
    if (format != chars_format::fixed && at != last && (*at | 0x20) == (hex ? 'p' : 'e')) {
        const char *end = at + 1;
        end += end != last && (*end == '+' || *end == '-');
        if (end != last && is_digit(*end, false)) {
            power = true;
            while (end != last && is_digit(*end, false))
                end++;
            at = end;
        }
    }
    if (format == chars_format::scientific && !power)
        return { first, errc::invalid_argument };
    const size_t n = at - start;
    char few[128], *text = n + 3 > sizeof few ? static_cast<char *>(malloc(n + 3)) : few;
    if (!text)
        return { first, errc::not_enough_memory };
    text[0] = '0';
    text[1] = hex ? 'x' : '0';
    memcpy(text + 2, start, n);
    text[n + 2] = 0;
    T v;
    {
        plain_point plain;
        const int before = errno;
        v = read(text, T());
        errno = before;
    }
    if (text != few)
        free(text);
    if (isinf(v) || !v && something)
        return { at, errc::result_out_of_range };
    to = minus ? -v : v;
    return { at, errc{} };
}

namespace std {
#define NUMBERS(T)                                                                                             \
    to_chars_result to_chars(char *first, char *last, T v) noexcept { return __lasm_to_chars(first, last, v, chars_format{}); } \
    to_chars_result to_chars(char *first, char *last, T v, chars_format f) noexcept { return __lasm_to_chars(first, last, v, f); } \
    to_chars_result to_chars(char *first, char *last, T v, chars_format f, int precision) noexcept             \
    {                                                                                                          \
        return __lasm_to_chars(first, last, v, f, precision);                                                  \
    }                                                                                                          \
    from_chars_result from_chars(const char *first, const char *last, T &v, chars_format f) noexcept           \
    {                                                                                                          \
        return __lasm_from_chars(first, last, v, f);                                                           \
    }
NUMBERS(float)
NUMBERS(double)
NUMBERS(long double)

#define NARROW(T, to_text, from_text)                                                                          \
    to_chars_result to_text(char *first, char *last, float v, chars_format f) noexcept                         \
    {                                                                                                          \
        return __lasm_to_chars(first, last, T(v), f);                                                          \
    }                                                                                                          \
    from_chars_result from_text(const char *first, const char *last, float &v, chars_format f) noexcept        \
    {                                                                                                          \
        T read;                                                                                                \
        const from_chars_result r = __lasm_from_chars(first, last, read, f);                                   \
        if (r.ec == errc{})                                                                                    \
            v = read;                                                                                          \
        return r;                                                                                              \
    }
NARROW(half, __to_chars_float16_t, __from_chars_float16_t)
NARROW(brain, __to_chars_bfloat16_t, __from_chars_bfloat16_t)
}

#if __LDBL_MANT_DIG__ != 53
extern "C" {
to_chars_result _ZSt8to_charsPcS_DF128_(char *first, char *last, quad v) { return __lasm_to_chars(first, last, v, chars_format{}); }
to_chars_result _ZSt8to_charsPcS_DF128_St12chars_format(char *first, char *last, quad v, chars_format f) { return __lasm_to_chars(first, last, v, f); }
to_chars_result _ZSt8to_charsPcS_DF128_St12chars_formati(char *first, char *last, quad v, chars_format f, int precision)
{
    return __lasm_to_chars(first, last, v, f, precision);
}
std::from_chars_result _ZSt10from_charsPKcS0_RDF128_St12chars_format(const char *first, const char *last, quad &v, chars_format f)
{
    return __lasm_from_chars(first, last, v, f);
}
}
#endif
