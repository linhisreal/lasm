#include <functional>
#include <ios>
#include <limits>
#include <locale>
#include <memory>
#include <mutex>

// Standards before C++17 leave these to the library; naming one here makes the compiler write it down.
namespace std {
#define LIMITS(T)                                                                                              \
    extern const void *const __lasm_limits_##T[];                                                              \
    const void *const __lasm_limits_##T[] = {                                                                  \
        &numeric_limits<T>::is_specialized, &numeric_limits<T>::digits, &numeric_limits<T>::digits10,          \
        &numeric_limits<T>::max_digits10, &numeric_limits<T>::is_signed, &numeric_limits<T>::is_integer,       \
        &numeric_limits<T>::is_exact, &numeric_limits<T>::radix, &numeric_limits<T>::min_exponent,             \
        &numeric_limits<T>::min_exponent10, &numeric_limits<T>::max_exponent, &numeric_limits<T>::max_exponent10, \
        &numeric_limits<T>::has_infinity, &numeric_limits<T>::has_quiet_NaN, &numeric_limits<T>::has_signaling_NaN, \
        &numeric_limits<T>::has_denorm, &numeric_limits<T>::has_denorm_loss, &numeric_limits<T>::is_iec559,    \
        &numeric_limits<T>::is_bounded, &numeric_limits<T>::is_modulo, &numeric_limits<T>::traps,              \
        &numeric_limits<T>::tinyness_before, &numeric_limits<T>::round_style,                                  \
    };
typedef signed char signed_char;
typedef unsigned char unsigned_char;
typedef unsigned short unsigned_short;
typedef unsigned unsigned_int;
typedef unsigned long unsigned_long;
typedef long long long_long;
typedef unsigned long long unsigned_long_long;
typedef long double long_double;
LIMITS(bool)
LIMITS(char)
LIMITS(signed_char)
LIMITS(unsigned_char)
LIMITS(wchar_t)
LIMITS(char8_t)
LIMITS(char16_t)
LIMITS(char32_t)
LIMITS(short)
LIMITS(unsigned_short)
LIMITS(int)
LIMITS(unsigned_int)
LIMITS(long)
LIMITS(unsigned_long)
LIMITS(long_long)
LIMITS(unsigned_long_long)
LIMITS(float)
LIMITS(double)
LIMITS(long_double)

const ios_base::fmtflags ios_base::boolalpha, ios_base::dec, ios_base::fixed, ios_base::hex, ios_base::internal, ios_base::left,
    ios_base::oct, ios_base::right, ios_base::scientific, ios_base::showbase, ios_base::showpoint, ios_base::showpos,
    ios_base::skipws, ios_base::unitbuf, ios_base::uppercase, ios_base::adjustfield, ios_base::basefield, ios_base::floatfield;
const ios_base::iostate ios_base::badbit, ios_base::eofbit, ios_base::failbit, ios_base::goodbit;
const ios_base::openmode ios_base::app, ios_base::ate, ios_base::binary, ios_base::in, ios_base::out, ios_base::trunc;
const ios_base::seekdir ios_base::beg, ios_base::cur, ios_base::end;
const ctype_base::mask ctype_base::upper, ctype_base::lower, ctype_base::alpha, ctype_base::digit, ctype_base::xdigit,
    ctype_base::space, ctype_base::print, ctype_base::graph, ctype_base::cntrl, ctype_base::punct, ctype_base::alnum, ctype_base::blank;
const size_t ctype<char>::table_size;

extern const void *const __lasm_constants[];
const void *const __lasm_constants[] = {
    &adopt_lock, &defer_lock, &try_to_lock, &allocator_arg, &piecewise_construct, &ignore,
    &chrono::system_clock::is_steady, &chrono::steady_clock::is_steady, &string::npos, &wstring::npos,
};
extern const void *const __lasm_places[];
const void *const __lasm_places[] = {
    &placeholders::_1, &placeholders::_2, &placeholders::_3, &placeholders::_4, &placeholders::_5, &placeholders::_6,
    &placeholders::_7, &placeholders::_8, &placeholders::_9, &placeholders::_10, &placeholders::_11, &placeholders::_12,
    &placeholders::_13, &placeholders::_14, &placeholders::_15, &placeholders::_16, &placeholders::_17, &placeholders::_18,
    &placeholders::_19, &placeholders::_20, &placeholders::_21, &placeholders::_22, &placeholders::_23, &placeholders::_24,
    &placeholders::_25, &placeholders::_26, &placeholders::_27, &placeholders::_28, &placeholders::_29,
};
}
