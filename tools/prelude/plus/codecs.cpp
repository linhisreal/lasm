#include <codecvt>
#include <locale>

typedef unsigned char u8;
enum : char32_t { BAD = 0xFFFFFFFF, MORE = 0xFFFFFFFE, LAST = 0x10FFFF };
enum { HEADER_IN = std::consume_header, HEADER_OUT = std::generate_header, LITTLE = std::little_endian };
typedef std::codecvt_base::result result;
using std::codecvt_base;

static char32_t __lasm_read_utf8(const u8 *&from, const u8 *end, char32_t most)
{
    const size_t left = end - from;
    const char32_t a = from[0];
    if (a < 0x80) {
        from++;
        return a;
    }
    if (a < 0xC2 || a > (most > 0xFFFF ? 0xF4 : 0xEF))
        return BAD;
    const size_t size = a < 0xE0 ? 2 : a < 0xF0 ? 3 : 4;
    if (left < 2)
        return MORE;
    const u8 low = a == 0xE0 ? 0xA0 : a == 0xF0 ? 0x90 : 0x80, high = a == 0xED ? 0x9F : a == 0xF4 ? 0x8F : 0xBF;
    if (from[1] < low || from[1] > high)
        return BAD;
    char32_t c = a & 0x7F >> size;
    for (size_t i = 1; i < size; i++) {
        if (i == left)
            return MORE;
        if ((from[i] & 0xC0) != 0x80)
            return BAD;
        c = c << 6 | from[i] & 0x3F;
    }
    from += size;
    return c;
}
static bool __lasm_write_utf8(u8 *&to, u8 *end, char32_t c)
{
    const size_t size = c < 0x80 ? 1 : c < 0x800 ? 2 : c < 0x10000 ? 3 : 4;
    if (size_t(end - to) < size)
        return false;
    if (size == 1) {
        *to++ = c;
        return true;
    }
    for (size_t i = size; --i; c >>= 6)
        to[i] = 0x80 | c & 0x3F;
    to[0] = 0xF00 >> size | c;
    to += size;
    return true;
}
static inline char32_t half(const u8 *at, int mode) { return mode & LITTLE ? at[1] << 8 | at[0] : at[0] << 8 | at[1]; }
static char32_t __lasm_read_utf16(const u8 *&from, const u8 *end, char32_t most, int mode)
{
    if (end - from < 2)
        return MORE;
    char32_t c = half(from, mode);
    if (c - 0xD800 < 0x400) {
        if (most <= 0xFFFF)
            return BAD;
        if (end - from < 4)
            return MORE;
        const char32_t low = half(from + 2, mode);
        if (low - 0xDC00 >= 0x400)
            return BAD;
        from += 2;
        c = ((c - 0xD800) << 10) + (low - 0xDC00) + 0x10000;
    } else if (c - 0xDC00 < 0x400) {
        return BAD;
    }
    from += 2;
    return c;
}
static bool __lasm_write_utf16(u8 *&to, u8 *end, char32_t c, int mode)
{
    const char32_t halves[] = { c < 0x10000 ? c : 0xD7C0 + (c >> 10), 0xDC00 + (c & 0x3FF) };
    const int count = c < 0x10000 ? 1 : 2;
    if (end - to < 2 * count)
        return false;
    for (int i = 0; i < count; i++) {
        *to++ = mode & LITTLE ? halves[i] : halves[i] >> 8;
        *to++ = mode & LITTLE ? halves[i] >> 8 : halves[i];
    }
    return true;
}

// WIDE is for bytes that are UTF-16, PAIRS for a program's side that is.
enum { WIDE = 1, PAIRS = 2 };
template <int KIND> static inline char32_t next(const u8 *&from, const u8 *end, char32_t most, int mode)
{
    return KIND & WIDE ? __lasm_read_utf16(from, end, most, mode) : __lasm_read_utf8(from, end, most);
}
template <int KIND> static inline void skip_header(const u8 *&from, const u8 *end, int &mode)
{
    if (!(mode & HEADER_IN))
        return;
    if (!(KIND & WIDE)) {
        if (end - from >= 3 && from[0] == 0xEF && from[1] == 0xBB && from[2] == 0xBF)
            from += 3;
    } else if (end - from >= 2 && (from[0] ^ from[1]) == 1 && from[0] >= 0xFE) {
        mode = from[0] == 0xFF ? mode | LITTLE : mode & ~LITTLE;
        from += 2;
    }
}
template <class C, int KIND>
static result __lasm_in(const u8 *&from, const u8 *end, C *&to, C *to_end, char32_t most, int mode)
{
    skip_header<KIND>(from, end, mode);
    if (!(KIND & PAIRS) && sizeof(C) == 2 && most > 0xFFFF)
        most = 0xFFFF;
    while (from != end) {
        if (to == to_end)
            return codecvt_base::partial;
        const u8 *const start = from;
        const char32_t c = next<KIND>(from, end, most, mode);
        if (c == MORE)
            return codecvt_base::partial;
        if (c > most) {
            from = start;
            return codecvt_base::error;
        }
        if (KIND & PAIRS && c > 0xFFFF) {
            if (to_end - to < 2) {
                from = start;
                return codecvt_base::partial;
            }
            *to++ = 0xD7C0 + (c >> 10);
            *to++ = 0xDC00 + (c & 0x3FF);
        } else {
            *to++ = c;
        }
    }
    return codecvt_base::ok;
}
template <class C, int KIND>
static result __lasm_out(const C *&from, const C *end, u8 *&to, u8 *to_end, char32_t most, int mode)
{
    if (mode & HEADER_OUT && !(KIND & WIDE ? __lasm_write_utf16(to, to_end, 0xFEFF, mode) : __lasm_write_utf8(to, to_end, 0xFEFF)))
        return codecvt_base::partial;
    while (from != end) {
        char32_t c = from[0];
        int count = 1;
        if (KIND & WIDE && sizeof(C) == 2 && to_end - to < 2)
            return codecvt_base::partial;
        if (c - 0xD800 < 0x800) {
            if (!(KIND & PAIRS) || c >= 0xDC00)
                return codecvt_base::error;
            if (end - from < 2)
                return codecvt_base::partial;
            const char32_t low = from[1];
            if (low - 0xDC00 >= 0x400)
                return codecvt_base::error;
            c = ((c - 0xD800) << 10) + (low - 0xDC00) + 0x10000;
            count = 2;
        }
        if (c > most)
            return codecvt_base::error;
        if (!(KIND & WIDE ? __lasm_write_utf16(to, to_end, c, mode) : __lasm_write_utf8(to, to_end, c)))
            return codecvt_base::partial;
        from += count;
    }
    return codecvt_base::ok;
}
template <int KIND, bool SMALL> static int __lasm_length(const u8 *from, const u8 *end, size_t max, char32_t most, int mode)
{
    const u8 *const start = from;
    skip_header<KIND>(from, end, mode);
    if (SMALL && most > 0xFFFF)
        most = 0xFFFF;
    while (max && from != end) {
        const u8 *const before = from;
        const char32_t c = next<KIND>(from, end, most, mode);
        const size_t units = KIND & PAIRS && c > 0xFFFF ? 2 : 1;
        if (c > most || units > max) {
            from = before;
            break;
        }
        max -= units;
    }
    return from - start;
}

namespace std {
#define CODEC(CLASS, NAME, C, E, KIND, MOST, MODE, LONGEST, HEADER)                                                      \
    CLASS::~NAME() { }                                                                                         \
    result CLASS::do_out(state_type &, const C *from, const C *end, const C *&at, E *to, E *to_end, E *&to_at) const \
    {                                                                                                          \
        at = from;                                                                                             \
        to_at = to;                                                                                            \
        return __lasm_out<C, KIND>(at, end, reinterpret_cast<u8 *&>(to_at), reinterpret_cast<u8 *>(to_end), MOST, MODE); \
    }                                                                                                          \
    result CLASS::do_unshift(state_type &, E *to, E *, E *&at) const                                            \
    {                                                                                                          \
        at = to;                                                                                               \
        return noconv;                                                                                         \
    }                                                                                                          \
    result CLASS::do_in(state_type &, const E *from, const E *end, const E *&at, C *to, C *to_end, C *&to_at) const \
    {                                                                                                          \
        at = from;                                                                                             \
        to_at = to;                                                                                            \
        return __lasm_in<C, KIND>(reinterpret_cast<const u8 *&>(at), reinterpret_cast<const u8 *>(end), to_at, to_end, MOST, MODE); \
    }                                                                                                          \
    int CLASS::do_encoding() const throw() { return 0; }                                                       \
    bool CLASS::do_always_noconv() const throw() { return false; }                                             \
    int CLASS::do_length(state_type &, const E *from, const E *end, size_t max) const                          \
    {                                                                                                          \
        return __lasm_length<KIND, sizeof(C) == 2 && !(KIND & PAIRS)>(reinterpret_cast<const u8 *>(from),       \
                                                                       reinterpret_cast<const u8 *>(end), max, MOST, MODE); \
    }                                                                                                          \
    int CLASS::do_max_length() const throw() { return LONGEST + (MODE & HEADER_IN ? HEADER : 0); }
typedef codecvt<char16_t, char, mbstate_t> narrow16;
typedef codecvt<char32_t, char, mbstate_t> narrow32;
typedef codecvt<char16_t, char8_t, mbstate_t> eight16;
typedef codecvt<char32_t, char8_t, mbstate_t> eight32;
CODEC(narrow16, codecvt, char16_t, char, PAIRS, LAST, 0, 4, 0)
CODEC(narrow32, codecvt, char32_t, char, 0, LAST, 0, 4, 0)
CODEC(eight16, codecvt, char16_t, char8_t, PAIRS, LAST, 0, 4, 0)
CODEC(eight32, codecvt, char32_t, char8_t, 0, LAST, 0, 4, 0)
#define BASES(C, WORD)                                                                                         \
    CODEC(__codecvt_utf8_base<C>, __codecvt_utf8_base, C, char, 0, _M_maxcode, _M_mode, (WORD == 2 ? 3 : 4), 3) \
    CODEC(__codecvt_utf16_base<C>, __codecvt_utf16_base, C, char, WIDE, _M_maxcode, _M_mode, (WORD == 2 ? 2 : 4), 2) \
    CODEC(__codecvt_utf8_utf16_base<C>, __codecvt_utf8_utf16_base, C, char, PAIRS, _M_maxcode, _M_mode, 4, 3)
BASES(char16_t, 2)
BASES(char32_t, 4)
BASES(wchar_t, 4)
template class codecvt_byname<char16_t, char, mbstate_t>;
template class codecvt_byname<char32_t, char, mbstate_t>;
template class codecvt_byname<char16_t, char8_t, mbstate_t>;
template class codecvt_byname<char32_t, char8_t, mbstate_t>;
}
