#include <bits/c++config.h>
#undef _GLIBCXX_EXTERN_TEMPLATE
#define _GLIBCXX_EXTERN_TEMPLATE 0
#include <clocale>
#include <cmath>
#include <cstdlib>
#include <cstring>
#include <cwchar>
#include <cwctype>
#include <langinfo.h>
#include <limits>
#include <locale>

#include "facets.h"

extern "C" {
extern const unsigned short __lasm_class[384];
extern const int __lasm_lower[384], __lasm_upper[384];
double __strtod_l(const char *, char **, __locale_t) noexcept;
float __strtof_l(const char *, char **, __locale_t) noexcept;
long double __strtold_l(const char *, char **, __locale_t) noexcept;
size_t __strftime_l(char *, size_t, const char *, const tm *, __locale_t) noexcept;
size_t __ctype_get_mb_cur_max() noexcept;
}

namespace std {
struct in_locale {
    __locale_t old;
    in_locale(__locale_t l) : old(uselocale(l)) { }
    ~in_locale() { uselocale(old); }
};
static __c_locale held(__c_locale l) { return l ? l : &__lasm_c_locale; }

template <typename C> static const C *kept(const char *text, size_t *size, __c_locale l)
{
    // The C library's text, which goes when its locale does, as characters of either kind.
    size_t n = strlen(text);
    C *to = new C[n + 1];
    if constexpr (sizeof(C) == 1)
        memcpy(to, text, n + 1);
    else {
        in_locale now(l);
        mbstate_t state = { };
        n = mbsrtowcs(to, &text, n + 1, &state);
        if (n == (size_t)-1)
            to[n = 0] = 0;
    }
    if (size)
        *size = n;
    return to;
}
template <typename C> static const C *plain(const char *text)
{
    if constexpr (sizeof(C) == 1)
        return text;
    else
        return kept<C>(text, nullptr, &__lasm_c_locale);
}
template <typename C> static C one(const char *text, __c_locale l)
{
    if constexpr (sizeof(C) == 1) {
        // The signs some locales put between digits have to become one byte.
        if (!strcmp(text, "\u202F") || !strcmp(text, "\u00A0"))
            return ' ';
        if (!strcmp(text, "\u2019") || !strcmp(text, "\u066C"))
            return '\'';
        return (unsigned char)*text > 127 ? 0 : *text;
    } else {
        in_locale now(l);
        mbstate_t state = { };
        wchar_t c = 0;
        return mbrtowc(&c, text, strlen(text), &state) > 8 ? 0 : c;
    }
}

const char *__num_base::_S_atoms_out = "-+xX0123456789abcdef0123456789ABCDEF";
const char *__num_base::_S_atoms_in = "-+xX0123456789abcdefABCDEF";
void __num_base::_S_format_float(const ios_base &io, char *to, char size) throw()
{
    const ios_base::fmtflags flags = io.flags(), kind = flags & ios_base::floatfield;
    const bool upper = flags & ios_base::uppercase;
    *to++ = '%';
    if (flags & ios_base::showpos)
        *to++ = '+';
    if (flags & ios_base::showpoint)
        *to++ = '#';
    if (kind != (ios_base::fixed | ios_base::scientific)) {
        *to++ = '.';
        *to++ = '*';
    }
    if (size)
        *to++ = size;
    const char letter = kind == ios_base::fixed ? 'f' : kind == ios_base::scientific ? 'e' : kind ? 'a' : 'g';
    *to++ = upper && letter != 'f' ? letter - 32 : letter;
    *to = 0;
}
template <typename T> static void number(const char *text, T &v, ios_base::iostate &state, T (*read)(const char *, char **, __locale_t) noexcept)
{
    char *end;
    v = read(text, &end, &__lasm_c_locale);
    if (end == text || *end) {
        v = 0;
        state = ios_base::failbit;
    } else if (__builtin_isinf(v)) {
        v = v < 0 ? -numeric_limits<T>::max() : numeric_limits<T>::max();
        state = ios_base::failbit;
    }
}
template <> void __convert_to_v(const char *s, float &v, ios_base::iostate &e, const __c_locale &) throw() { number(s, v, e, __strtof_l); }
template <> void __convert_to_v(const char *s, double &v, ios_base::iostate &e, const __c_locale &) throw() { number(s, v, e, __strtod_l); }
template <> void __convert_to_v(const char *s, long double &v, ios_base::iostate &e, const __c_locale &) throw() { number(s, v, e, __strtold_l); }
bool __verify_grouping(const char *sizes, size_t count, const string &found) throw()
{
    size_t at = found.size() - 1;
    const size_t least = min(at, count - 1);
    for (size_t n = 0; n < least; n++, at--)
        if (found[at] != sizes[n])
            return false;
    for (; at; at--)
        if (found[at] != sizes[least])
            return false;
    const signed char last = sizes[least];
    return last <= 0 || last == 127 || found[0] <= last;
}

template <typename C> static void start(__numpunct_cache<C> *&d)
{
    if (!d)
        d = new __numpunct_cache<C>;
    d->_M_grouping = "";
    d->_M_grouping_size = 0;
    d->_M_use_grouping = false;
    d->_M_decimal_point = '.';
    d->_M_thousands_sep = ',';
    for (int i = 0; i < __num_base::_S_oend; i++)
        d->_M_atoms_out[i] = __num_base::_S_atoms_out[i];
    for (int i = 0; i < __num_base::_S_iend; i++)
        d->_M_atoms_in[i] = __num_base::_S_atoms_in[i];
    d->_M_truename = plain<C>("true");
    d->_M_truename_size = 4;
    d->_M_falsename = plain<C>("false");
    d->_M_falsename_size = 5;
}
template <typename C> static void fill(__numpunct_cache<C> *&d, __c_locale l)
{
    start(d);
    if (l) {
        d->_M_decimal_point = one<C>(nl_langinfo_l(RADIXCHAR, l), l);
        const C between = one<C>(nl_langinfo_l(THOUSEP, l), l);
        const char *sizes = nl_langinfo_l(__GROUPING, l);
        if (between && *sizes) {
            d->_M_thousands_sep = between;
            d->_M_grouping = kept<char>(sizes, &d->_M_grouping_size, l);
            d->_M_use_grouping = (signed char)*sizes > 0 && *sizes != 127;
        }
    }
}
template <typename C> alignas(__numpunct_cache<C>) static char plain_numbers[sizeof(__numpunct_cache<C>)];
template <typename C> static const __numpunct_cache<C> *numbers_of(const locale &l)
{
    if (l._M_impl->_M_facets[OLD_NUMPUNCT - 1 + (sizeof(C) > 1 ? OLD_WIDE_FACETS : 0)])
        return static_cast<const __numpunct_cache<C> *>(__lasm_numbers[2 + (sizeof(C) > 1)](l));
    if (!made<C>(l, NUMPUNCT)) {
        // Nothing but the C locale can be without it.
        static __numpunct_cache<C> *made;
        if (!made) {
            made = new (plain_numbers<C>) __numpunct_cache<C>(1);
            start(made);
        }
        return made;
    }
    return static_cast<const __numpunct_cache<C> *>(__lasm_numbers[sizeof(C) > 1](l));
}
template <> const __numpunct_cache<char> *__use_cache<__numpunct_cache<char>>::operator()(const locale &l) const { return numbers_of<char>(l); }
template <> const __numpunct_cache<wchar_t> *__use_cache<__numpunct_cache<wchar_t>>::operator()(const locale &l) const { return numbers_of<wchar_t>(l); }
template <typename C> static void drop(__numpunct_cache<C> *d)
{
    if (d->_M_grouping_size)
        delete[] d->_M_grouping;
    if constexpr (sizeof(C) > 1) {
        delete[] d->_M_truename;
        delete[] d->_M_falsename;
    }
    delete d;
}
}
numbers_reader *__lasm_numbers[4];
#if !_GLIBCXX_USE_CXX11_ABI
template <class C> static const C *lasting(const std::basic_string<C> &s, size_t &size)
{
    C *to = new C[(size = s.size()) + 1]();
    s.copy(to, size);
    return to;
}
template <class C> static void read_with(std::__numpunct_cache<C> *to, const std::numpunct<C> &how, const std::ctype<C> &letters)
{
    // `__numpunct_cache::_M_cache` has the same name with the newer facets.
    using std::__num_base;
    to->_M_allocated = true;
    to->_M_decimal_point = how.decimal_point();
    to->_M_thousands_sep = how.thousands_sep();
    to->_M_grouping = lasting(how.grouping(), to->_M_grouping_size);
    to->_M_use_grouping = to->_M_grouping_size && (signed char)*to->_M_grouping > 0 && *to->_M_grouping != 127;
    to->_M_truename = lasting(how.truename(), to->_M_truename_size);
    to->_M_falsename = lasting(how.falsename(), to->_M_falsename_size);
    letters.widen(__num_base::_S_atoms_out, __num_base::_S_atoms_out + __num_base::_S_oend, to->_M_atoms_out);
    letters.widen(__num_base::_S_atoms_in, __num_base::_S_atoms_in + __num_base::_S_iend, to->_M_atoms_in);
}
#endif
template <class C> const std::locale::facet *own_numbers(const std::locale &l)
{
    using namespace std;
    const size_t index = THIS_NUMPUNCT - 1 + (sizeof(C) == 1 ? 0 : THIS_WIDE);
    const std::locale::facet *&cache = l._M_impl->_M_caches[index];
    if (!cache) {
        auto *made = new __numpunct_cache<C>;
        try {
#if _GLIBCXX_USE_CXX11_ABI
            made->_M_cache(l);
#else
            read_with(made, use_facet<numpunct<C>>(l), use_facet<ctype<C>>(l));
#endif
        } catch (...) {
            delete made;
            throw;
        }
        l._M_impl->_M_install_cache(made, index);
    }
    return cache;
}
template const std::locale::facet *own_numbers<char>(const std::locale &);
template const std::locale::facet *own_numbers<wchar_t>(const std::locale &);
namespace std {
template <> void numpunct<char>::_M_initialize_numpunct(__c_locale l) { fill(_M_data, l); }
template <> void numpunct<wchar_t>::_M_initialize_numpunct(__c_locale l) { fill(_M_data, l); }
template <> numpunct<char>::~numpunct() { drop(_M_data); }
template <> numpunct<wchar_t>::~numpunct() { drop(_M_data); }

const char *money_base::_S_atoms = "-0123456789";
const money_base::pattern money_base::_S_default_pattern = { { symbol, sign, none, value } };
money_base::pattern money_base::_S_construct_pattern(char first, char space, char place) throw()
{
    const char a = first ? symbol : value, b = first ? value : symbol;
    char f[5] = { }, *to = f;
    auto add = [&](char part) { *to++ = part; };
    switch (place) {
    case 0:
    case 1:
        add(sign), add(a);
        if (space)
            add(money_base::space);
        add(b);
        break;
    case 2:
        add(a);
        if (space)
            add(money_base::space);
        add(b), add(sign);
        break;
    case 3:
    case 4: {
        const char near = place == 3 ? sign : symbol, far = place == 3 ? symbol : sign;
        if (first)
            add(near), add(far);
        else
            add(value);
        if (space)
            add(money_base::space);
        if (first)
            add(value);
        else
            add(near), add(far);
        break;
    }
    default: return pattern();
    }
    if (to == f + 3)
        add(none);
    pattern p;
    memcpy(p.field, f, sizeof p.field);
    return p;
}
template <typename C, bool Intl> static void fill(__moneypunct_cache<C, Intl> *&d, __c_locale l)
{
    if (!d)
        d = new __moneypunct_cache<C, Intl>;
    d->_M_decimal_point = '.';
    d->_M_thousands_sep = ',';
    d->_M_grouping = "";
    d->_M_grouping_size = 0;
    d->_M_use_grouping = false;
    d->_M_frac_digits = 0;
    d->_M_pos_format = d->_M_neg_format = money_base::_S_default_pattern;
    for (int i = 0; i < money_base::_S_end; i++)
        d->_M_atoms[i] = money_base::_S_atoms[i];
    if (!l) {
        d->_M_curr_symbol = plain<C>("");
        d->_M_positive_sign = plain<C>("");
        d->_M_negative_sign = plain<C>("");
        d->_M_curr_symbol_size = d->_M_positive_sign_size = d->_M_negative_sign_size = 0;
        return;
    }
    if (const C point = one<C>(nl_langinfo_l(__MON_DECIMAL_POINT, l), l)) {
        d->_M_decimal_point = point;
        d->_M_frac_digits = *nl_langinfo_l(Intl ? __INT_FRAC_DIGITS : __FRAC_DIGITS, l);
    }
    const C between = one<C>(nl_langinfo_l(__MON_THOUSANDS_SEP, l), l);
    const char *sizes = nl_langinfo_l(__MON_GROUPING, l);
    if (between && *sizes) {
        d->_M_thousands_sep = between;
        d->_M_grouping = kept<char>(sizes, &d->_M_grouping_size, l);
        d->_M_use_grouping = (signed char)*sizes > 0 && *sizes != 127;
    }
    const char place = *nl_langinfo_l(Intl ? __INT_N_SIGN_POSN : __N_SIGN_POSN, l);
    d->_M_curr_symbol = kept<C>(nl_langinfo_l(Intl ? __INT_CURR_SYMBOL : __CURRENCY_SYMBOL, l), &d->_M_curr_symbol_size, l);
    d->_M_positive_sign = kept<C>(nl_langinfo_l(__POSITIVE_SIGN, l), &d->_M_positive_sign_size, l);
    d->_M_negative_sign = kept<C>(place ? nl_langinfo_l(__NEGATIVE_SIGN, l) : "()", &d->_M_negative_sign_size, l);
    d->_M_pos_format = money_base::_S_construct_pattern(*nl_langinfo_l(Intl ? __INT_P_CS_PRECEDES : __P_CS_PRECEDES, l),
        *nl_langinfo_l(Intl ? __INT_P_SEP_BY_SPACE : __P_SEP_BY_SPACE, l), *nl_langinfo_l(Intl ? __INT_P_SIGN_POSN : __P_SIGN_POSN, l));
    d->_M_neg_format = money_base::_S_construct_pattern(*nl_langinfo_l(Intl ? __INT_N_CS_PRECEDES : __N_CS_PRECEDES, l),
        *nl_langinfo_l(Intl ? __INT_N_SEP_BY_SPACE : __N_SEP_BY_SPACE, l), place);
    d->_M_allocated = true;
}
template <typename C, bool Intl> static void drop(__moneypunct_cache<C, Intl> *d)
{
    // The cache frees its own strings, except for the C locale's.
    if (d->_M_allocated && !d->_M_grouping_size)
        d->_M_grouping = nullptr;
    delete d;
}
#define MONEY(C, Intl)                                                                                         \
    template <> void moneypunct<C, Intl>::_M_initialize_moneypunct(__c_locale l, const char *)                 \
    {                                                                                                          \
        fill(_M_data, l);                                                                                      \
    }                                                                                                          \
    template <> moneypunct<C, Intl>::~moneypunct() { drop(_M_data); }
MONEY(char, false)
MONEY(char, true)
MONEY(wchar_t, false)
MONEY(wchar_t, true)

template <> void __timepunct<char>::_M_put(char *to, size_t room, const char *format, const tm *t) const throw()
{
    if (!__strftime_l(to, room, format, t, held(_M_c_locale_timepunct)) && room)
        *to = 0;
}
template <> void __timepunct<wchar_t>::_M_put(wchar_t *to, size_t room, const wchar_t *format, const tm *t) const throw()
{
    in_locale now(held(_M_c_locale_timepunct));
    if (!wcsftime(to, room, format, t) && room)
        *to = 0;
}
template <> const char *__timepunct_cache<char>::_S_timezones[14] = { "GMT", "HST", "AKST", "PST", "MST", "CST", "EST", "AST", "NST", "CET", "IST", "EET", "CST", "JST" };
template <> const wchar_t *__timepunct_cache<wchar_t>::_S_timezones[14] = { L"GMT", L"HST", L"AKST", L"PST", L"MST", L"CST", L"EST", L"AST", L"NST", L"CET", L"IST", L"EET", L"CST", L"JST" };

static const unsigned short __lasm_month_starts[2][13] = {
    { 0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334, 365 },
    { 0, 31, 60, 91, 121, 152, 182, 213, 244, 274, 305, 335, 366 },
};
static const unsigned short *__lasm_months(const tm *t)
{
    const int year = 1900 + t->tm_year;
    return __lasm_month_starts[year % 4 == 0 && (year % 100 || year % 400 == 0)];
}
static int __lasm_week_day(const tm *t, int month, int day)
{
    const int before = t->tm_year + 1899;
    return ((365 * before + before / 4 - before / 100 + before / 400 + __lasm_months(t)[month] + day) % 7 + 7) % 7;
}
void __time_get_state::_M_finalize_state(tm *t)
{
    if (_M_have_I && _M_is_pm)
        t->tm_hour += 12;
    if (_M_have_century)
        t->tm_year = (_M_want_century ? t->tm_year % 100 : 0) + (_M_century - 19) * 100;
    const auto from_year_day = [&] {
        int month = 1;
        while (month < 12 && __lasm_months(t)[month] <= t->tm_yday)
            month++;
        if (!_M_have_mon)
            t->tm_mon = month - 1;
        if (!_M_have_mday)
            t->tm_mday = t->tm_yday - __lasm_months(t)[month - 1] + 1;
        _M_have_mon = _M_have_mday = 1;
    };
    if (_M_want_xday && !_M_have_wday) {
        if (!(_M_have_mon && _M_have_mday) && _M_have_yday)
            from_year_day();
        if (unsigned(t->tm_mon) < 12)
            t->tm_wday = __lasm_week_day(t, t->tm_mon, t->tm_mday);
    }
    if (_M_want_xday && !_M_have_yday && unsigned(t->tm_mon) < 12)
        t->tm_yday = __lasm_months(t)[t->tm_mon] + t->tm_mday - 1;
    if ((_M_have_uweek || _M_have_wweek) && _M_have_wday) {
        const int monday = _M_have_uweek ? 0 : 1, first = __lasm_week_day(t, 0, 1);
        if (!_M_have_yday)
            t->tm_yday = (7 - (first - monday)) % 7 + (int(_M_week_no) - 1) * 7 + (t->tm_wday - monday + 7) % 7;
        if (!_M_have_mday || !_M_have_mon)
            from_year_day();
    }
}

template <typename C, typename I = istreambuf_iterator<C>>
static I read_date(const time_get<C> &facet, I at, I end, ios_base &in, ios_base::iostate &state, tm *t, const C *format, const C *stop)
{
    // Parts such as `%I` and `%p` need each other, so one state is kept unless a class of its own reads each part.
#if _GLIBCXX_USE_CXX11_ABI
    union {
        I (time_get<C>::*method)(I, I, ios_base &, ios_base::iostate &, tm *, char, char) const;
        ptrdiff_t place;
    } read = { &time_get<C>::do_get };
    const auto method = [&](const void *object) {
        return *reinterpret_cast<void *const *>(*static_cast<const char *const *>(object) + (read.place & ~ptrdiff_t(1)));
    };
    const time_get<C> plain(1);
    const bool whole = method(&facet) == method(&plain);
#else
    const bool whole = true;
#endif
    __time_get_state all = {};
    const ctype<C> &kinds = use_facet<ctype<C>>(in.getloc());
    state = ios_base::goodbit;
    while (format != stop && state == ios_base::goodbit) {
        if (at == end) {
            state = ios_base::eofbit | ios_base::failbit;
        } else if (kinds.narrow(*format, 0) == '%') {
            const C *const start = format++;
            char mod = 0, letter = format == stop ? 0 : kinds.narrow(*format, 0);
            if (letter == 'E' || letter == 'O') {
                mod = letter;
                letter = ++format == stop ? 0 : kinds.narrow(*format, 0);
            }
            if (format == stop) {
                state = ios_base::failbit;
                break;
            }
            format++;
            if (whole) {
                C one[4] = { start[0], start[1], mod ? start[2] : C(), C() };
                at = facet._M_extract_via_format(at, end, in, state, t, one, all);
                if (at == end)
                    state |= ios_base::eofbit;
            } else {
                at = facet.do_get(at, end, in, state, t, letter, mod);
            }
        } else if (kinds.is(ctype_base::space, *format)) {
            while (format != stop && kinds.is(ctype_base::space, *format))
                format++;
            while (at != end && kinds.is(ctype_base::space, *at))
                ++at;
        } else if (kinds.tolower(*at) == kinds.tolower(*format) || kinds.toupper(*at) == kinds.toupper(*format)) {
            ++at;
            format++;
        } else {
            state = ios_base::failbit;
        }
    }
    if (whole)
        all._M_finalize_state(t);
    return at;
}
#define GET(C)                                                                                                 \
    template <> istreambuf_iterator<C> time_get<C>::get(istreambuf_iterator<C> at, istreambuf_iterator<C> end, \
        ios_base &in, ios_base::iostate &state, tm *t, const C *format, const C *stop) const                   \
    {                                                                                                          \
        return read_date(*this, at, end, in, state, t, format, stop);                                           \
    }
GET(char)
GET(wchar_t)

template <typename C> static void fill(__timepunct_cache<C> *&d, __c_locale l)
{
    if (!d)
        d = new __timepunct_cache<C>;
    const C **to = &d->_M_date_format;
    // The order of the cache's members, as items of `nl_langinfo`.
    static const int items[] = { D_FMT, ERA_D_FMT, T_FMT, ERA_T_FMT, D_T_FMT, ERA_D_T_FMT, AM_STR, PM_STR, T_FMT_AMPM };
    static const int runs[][2] = { { DAY_1, 7 }, { ABDAY_1, 7 }, { MON_1, 12 }, { ABMON_1, 12 } };
    auto add = [&](int item) {
        const char *text = nl_langinfo_l(item, l);
        // An era's formats are the usual ones where there are no eras.
        if (!*text && item == ERA_D_FMT)
            text = nl_langinfo_l(D_FMT, l);
        if (!*text && item == ERA_T_FMT)
            text = nl_langinfo_l(T_FMT, l);
        if (!*text && item == ERA_D_T_FMT)
            text = nl_langinfo_l(D_T_FMT, l);
        if constexpr (sizeof(C) == 1)
            *to++ = text;
        else
            *to++ = kept<C>(text, nullptr, l);
    };
    for (int item : items)
        add(item);
    for (auto &run : runs)
        for (int n = 0; n < run[1]; n++)
            add(run[0] + n);
}
#define TIMES(C)                                                                                               \
    template <> void __timepunct<C>::_M_initialize_timepunct(__c_locale l)                                     \
    {                                                                                                          \
        _M_c_locale_timepunct = l ? _S_clone_c_locale(l) : _S_get_c_locale();                                  \
        fill(_M_data, _M_c_locale_timepunct);                                                                  \
    }
TIMES(char)
TIMES(wchar_t)

static int way(int n) { return (n > 0) - (n < 0); }
template <> int collate<char>::_M_compare(const char *a, const char *b) const throw() { return way(strcoll_l(a, b, _M_c_locale_collate)); }
template <> size_t collate<char>::_M_transform(char *to, const char *s, size_t n) const throw() { return strxfrm_l(to, s, n, _M_c_locale_collate); }
template <> int collate<wchar_t>::_M_compare(const wchar_t *a, const wchar_t *b) const throw() { return way(wcscoll_l(a, b, _M_c_locale_collate)); }
template <> size_t collate<wchar_t>::_M_transform(wchar_t *to, const wchar_t *s, size_t n) const throw() { return wcsxfrm_l(to, s, n, _M_c_locale_collate); }

extern int __lasm_catalogs;
int __lasm_catalogs = 0;
template <> messages<char>::catalog messages<char>::do_open(const string &, const locale &) const { return __lasm_catalogs++; }
template <> void messages<char>::do_close(catalog) const { }
template <> string messages<char>::do_get(catalog, int, int, const string &usual) const { return usual; }
template <> messages<wchar_t>::catalog messages<wchar_t>::do_open(const string &, const locale &) const { return __lasm_catalogs++; }
template <> void messages<wchar_t>::do_close(catalog) const { }
template <> wstring messages<wchar_t>::do_get(catalog, int, int, const wstring &usual) const { return usual; }

const ctype_base::mask *ctype<char>::classic_table() throw() { return __lasm_class + 128; }
ctype<char>::ctype(__c_locale, const mask *table, bool own, size_t refs)
    : facet(refs), _M_c_locale_ctype(&__lasm_c_locale), _M_del(table && own), _M_toupper(__lasm_upper + 128), _M_tolower(__lasm_lower + 128),
      _M_table(table ? table : __lasm_class + 128), _M_widen_ok(0), _M_narrow_ok(0)
{
    memset(_M_widen, 0, sizeof _M_widen);
    memset(_M_narrow, 0, sizeof _M_narrow);
}
ctype<char>::ctype(const mask *table, bool own, size_t refs) : ctype(nullptr, table, own, refs) { }
ctype<char>::~ctype()
{
    if (_M_del)
        delete[] _M_table;
}
char ctype<char>::do_toupper(char c) const { return _M_toupper[(unsigned char)c]; }
char ctype<char>::do_tolower(char c) const { return _M_tolower[(unsigned char)c]; }
const char *ctype<char>::do_toupper(char *from, const char *end) const
{
    for (; from < end; from++)
        *from = _M_toupper[(unsigned char)*from];
    return end;
}
const char *ctype<char>::do_tolower(char *from, const char *end) const
{
    for (; from < end; from++)
        *from = _M_tolower[(unsigned char)*from];
    return end;
}
void ctype<char>::_M_widen_init() const
{
    char each[256];
    for (int n = 0; n < 256; n++)
        each[n] = n;
    do_widen(each, each + 256, _M_widen);
    _M_widen_ok = memcmp(each, _M_widen, 256) ? 2 : 1;
}
void ctype<char>::_M_narrow_init() const
{
    char each[256], other;
    for (int n = 0; n < 256; n++)
        each[n] = n;
    do_narrow(each, each + 256, 0, _M_narrow);
    _M_narrow_ok = 1;
    // Where 0 stands for no answer, a second question tells it from a real 0.
    do_narrow(each, each + 1, 1, &other);
    if (memcmp(each, _M_narrow, 256) || other == 1)
        _M_narrow_ok = 2;
}
ctype_byname<char>::ctype_byname(const char *name, size_t refs) : ctype<char>(0, false, refs)
{
    if (strcmp(name, "C") && strcmp(name, "POSIX")) {
        __c_locale l;
        _S_create_c_locale(l, name);
        _S_destroy_c_locale(l);
    }
}
ctype_byname<char>::ctype_byname(const string &name, size_t refs) : ctype_byname(name.c_str(), refs) { }
ctype_byname<char>::~ctype_byname() { }

void ctype<wchar_t>::_M_initialize_ctype() throw()
{
    in_locale now(_M_c_locale_ctype);
    _M_narrow_ok = true;
    for (int c = 0; c < 128; c++) {
        const int n = wctob(c);
        _M_narrow[c] = n;
        _M_narrow_ok &= n != EOF;
    }
    for (int c = 0; c < 256; c++)
        _M_widen[c] = btowc(c);
    for (int n = 0; n < 16; n++) {
        _M_bit[n] = 1 << n;
        _M_wmask[n] = _M_convert_to_wmask(1 << n);
    }
}
ctype<wchar_t>::__wmask_type ctype<wchar_t>::_M_convert_to_wmask(const mask m) const throw()
{
    static const struct {
        mask of;
        char name[7];
    } names[] = { { space, "space" }, { print, "print" }, { cntrl, "cntrl" }, { upper, "upper" }, { lower, "lower" }, { alpha, "alpha" },
        { digit, "digit" }, { punct, "punct" }, { xdigit, "xdigit" }, { alnum, "alnum" }, { graph, "graph" }, { blank, "blank" } };
    for (auto &n : names)
        if (n.of == m)
            return wctype(n.name);
    return 0;
}
ctype<wchar_t>::ctype(size_t refs) : __ctype_abstract_base<wchar_t>(refs), _M_c_locale_ctype(&__lasm_c_locale) { _M_initialize_ctype(); }
ctype<wchar_t>::ctype(__c_locale l, size_t refs) : __ctype_abstract_base<wchar_t>(refs), _M_c_locale_ctype(_S_clone_c_locale(l)) { _M_initialize_ctype(); }
ctype<wchar_t>::~ctype() { _S_destroy_c_locale(_M_c_locale_ctype); }
wchar_t ctype<wchar_t>::do_toupper(wchar_t c) const { return towupper_l(c, _M_c_locale_ctype); }
wchar_t ctype<wchar_t>::do_tolower(wchar_t c) const { return towlower_l(c, _M_c_locale_ctype); }
const wchar_t *ctype<wchar_t>::do_toupper(wchar_t *from, const wchar_t *end) const
{
    for (; from < end; from++)
        *from = towupper_l(*from, _M_c_locale_ctype);
    return end;
}
const wchar_t *ctype<wchar_t>::do_tolower(wchar_t *from, const wchar_t *end) const
{
    for (; from < end; from++)
        *from = towlower_l(*from, _M_c_locale_ctype);
    return end;
}
bool ctype<wchar_t>::do_is(mask m, wchar_t c) const
{
    for (int n = 0; n < 16; n++)
        if (m & _M_bit[n] && _M_wmask[n] && iswctype_l(c, _M_wmask[n], _M_c_locale_ctype))
            return true;
    return false;
}
const wchar_t *ctype<wchar_t>::do_is(const wchar_t *from, const wchar_t *end, mask *to) const
{
    for (; from < end; from++, to++) {
        *to = 0;
        for (int n = 0; n < 16; n++)
            if (_M_wmask[n] && iswctype_l(*from, _M_wmask[n], _M_c_locale_ctype))
                *to |= _M_bit[n];
    }
    return end;
}
const wchar_t *ctype<wchar_t>::do_scan_is(mask m, const wchar_t *from, const wchar_t *end) const
{
    while (from < end && !do_is(m, *from))
        from++;
    return from;
}
const wchar_t *ctype<wchar_t>::do_scan_not(mask m, const wchar_t *from, const wchar_t *end) const
{
    while (from < end && do_is(m, *from))
        from++;
    return from;
}
wchar_t ctype<wchar_t>::do_widen(char c) const { return _M_widen[(unsigned char)c]; }
const char *ctype<wchar_t>::do_widen(const char *from, const char *end, wchar_t *to) const
{
    while (from < end)
        *to++ = _M_widen[(unsigned char)*from++];
    return end;
}
char ctype<wchar_t>::do_narrow(wchar_t c, char usual) const
{
    if (_M_narrow_ok && (unsigned)c < 128)
        return _M_narrow[c];
    in_locale now(_M_c_locale_ctype);
    const int n = wctob(c);
    return n == EOF ? usual : n;
}
const wchar_t *ctype<wchar_t>::do_narrow(const wchar_t *from, const wchar_t *end, char usual, char *to) const
{
    while (from < end)
        *to++ = do_narrow(*from++, usual);
    return end;
}
ctype_byname<wchar_t>::ctype_byname(const char *name, size_t refs) : ctype<wchar_t>(refs)
{
    if (strcmp(name, "C") && strcmp(name, "POSIX")) {
        _S_create_c_locale(_M_c_locale_ctype, name);
        _M_initialize_ctype();
    }
}
ctype_byname<wchar_t>::ctype_byname(const string &name, size_t refs) : ctype_byname(name.c_str(), refs) { }
ctype_byname<wchar_t>::~ctype_byname() { }

typedef codecvt<char, char, mbstate_t> same;
typedef codecvt<wchar_t, char, mbstate_t> wide;
same::codecvt(size_t refs) : __codecvt_abstract_base<char, char, mbstate_t>(refs), _M_c_locale_codecvt(&__lasm_c_locale) { }
same::codecvt(__c_locale l, size_t refs) : __codecvt_abstract_base<char, char, mbstate_t>(refs), _M_c_locale_codecvt(_S_clone_c_locale(l)) { }
same::~codecvt() { _S_destroy_c_locale(_M_c_locale_codecvt); }
codecvt_base::result same::do_out(mbstate_t &, const char *from, const char *, const char *&next, char *to, char *, char *&to_next) const
{
    next = from;
    to_next = to;
    return noconv;
}
codecvt_base::result same::do_in(mbstate_t &, const char *from, const char *, const char *&next, char *to, char *, char *&to_next) const
{
    next = from;
    to_next = to;
    return noconv;
}
codecvt_base::result same::do_unshift(mbstate_t &, char *to, char *, char *&next) const
{
    next = to;
    return noconv;
}
int same::do_encoding() const throw() { return 1; }
bool same::do_always_noconv() const throw() { return true; }
int same::do_length(mbstate_t &, const char *from, const char *end, size_t most) const { return min<size_t>(most, end - from); }
int same::do_max_length() const throw() { return 1; }

wide::codecvt(size_t refs) : __codecvt_abstract_base<wchar_t, char, mbstate_t>(refs), _M_c_locale_codecvt(&__lasm_c_locale) { }
wide::codecvt(__c_locale l, size_t refs) : __codecvt_abstract_base<wchar_t, char, mbstate_t>(refs), _M_c_locale_codecvt(_S_clone_c_locale(l)) { }
wide::~codecvt() { _S_destroy_c_locale(_M_c_locale_codecvt); }
codecvt_base::result wide::do_out(mbstate_t &state, const wchar_t *from, const wchar_t *end, const wchar_t *&next, char *to, char *to_end, char *&to_next) const
{
    in_locale now(_M_c_locale_codecvt);
    result done = ok;
    for (; from < end && to < to_end; from++) {
        char bytes[16];
        mbstate_t after = state;
        const size_t n = wcrtomb(bytes, *from, &after);
        if (n == (size_t)-1) {
            done = error;
            break;
        }
        if (n > size_t(to_end - to)) {
            done = partial;
            break;
        }
        memcpy(to, bytes, n);
        to += n;
        state = after;
    }
    if (done == ok && from < end)
        done = partial;
    next = from;
    to_next = to;
    return done;
}
codecvt_base::result wide::do_in(mbstate_t &state, const char *from, const char *end, const char *&next, wchar_t *to, wchar_t *to_end, wchar_t *&to_next) const
{
    in_locale now(_M_c_locale_codecvt);
    result done = ok;
    for (; from < end && to < to_end; to++) {
        mbstate_t after = state;
        const size_t n = mbrtowc(to, from, end - from, &after);
        if (n >= (size_t)-2) {
            done = n == (size_t)-1 ? error : partial;
            break;
        }
        from += n ? n : 1;
        state = after;
    }
    if (done == ok && from < end)
        done = partial;
    next = from;
    to_next = to;
    return done;
}
codecvt_base::result wide::do_unshift(mbstate_t &, char *to, char *, char *&next) const
{
    next = to;
    return noconv;
}
int wide::do_encoding() const throw()
{
    in_locale now(_M_c_locale_codecvt);
    return __ctype_get_mb_cur_max() == 1;
}
bool wide::do_always_noconv() const throw() { return false; }
int wide::do_length(mbstate_t &state, const char *from, const char *end, size_t most) const
{
    in_locale now(_M_c_locale_codecvt);
    const char *start = from;
    for (; from < end && most; most--) {
        const size_t n = mbrtowc(nullptr, from, end - from, &state);
        if (n >= (size_t)-2)
            break;
        from += n ? n : 1;
    }
    return from - start;
}
int wide::do_max_length() const throw()
{
    in_locale now(_M_c_locale_codecvt);
    return __ctype_get_mb_cur_max();
}

// For the streams that are there from the start.
struct letters {
    const void *methods;
    int count;
    __c_locale locale;
    bool own;
    const int *upper, *lower;
    const unsigned short *table;
    char widen_ok, widen[256], narrow[256], narrow_ok;
    constexpr letters(const void *methods)
        : methods(methods), count(1), locale(&__lasm_c_locale), own(false), upper(__lasm_upper + 128), lower(__lasm_lower + 128),
          table(__lasm_class + 128), widen_ok(1), widen(), narrow(), narrow_ok(1)
    {
        for (int n = 0; n < 256; n++)
            widen[n] = narrow[n] = n;
    }
};
static_assert(sizeof(letters) == sizeof(ctype<char>));
extern "C" const void *const _ZTVSt5ctypeIcE[20];
extern "C" constinit letters __lasm_c_letters(&_ZTVSt5ctypeIcE[2]);

#define LIST(C, w)                                                                                             \
    template class ctype_byname<C>;                                                                            \
    template class numpunct<C>;                                                                                \
    template class numpunct_byname<C>;                                                                         \
    template struct __numpunct_cache<C>;                                                                       \
    template class num_get<C>;                                                                                 \
    template class num_put<C>;                                                                                 \
    template class collate<C>;                                                                                 \
    template class collate_byname<C>;                                                                          \
    template class moneypunct<C, false>;                                                                       \
    template class moneypunct<C, true>;                                                                        \
    template class moneypunct_byname<C, false>;                                                                \
    template class moneypunct_byname<C, true>;                                                                 \
    template struct __moneypunct_cache<C, false>;                                                              \
    template struct __moneypunct_cache<C, true>;                                                               \
    template class money_get<C>;                                                                               \
    template class money_put<C>;                                                                               \
    template class __timepunct<C>;                                                                             \
    template struct __timepunct_cache<C>;                                                                      \
    template class time_get<C>;                                                                                \
    template class time_get_byname<C>;                                                                         \
    template class time_put<C>;                                                                                \
    template class time_put_byname<C>;                                                                         \
    template class messages<C>;                                                                                \
    template class messages_byname<C>;                                                                         \
    template class codecvt_byname<C, char, mbstate_t>;                                                         \
    template class __codecvt_abstract_base<C, char, mbstate_t>;                                                \
    template class __ctype_abstract_base<C>;
LIST(char, c)
LIST(wchar_t, w)
}

namespace std {
#define USE(...)                                                                                               \
    template const __VA_ARGS__ *__try_use_facet(const locale &) noexcept;                                      \
    template const __VA_ARGS__ &use_facet(const locale &);                                                     \
    template bool has_facet<__VA_ARGS__>(const locale &) throw();
#define USE_ALL(C)                                                                                             \
    USE(ctype<C>)                                                                                              \
    USE(codecvt<C, char, mbstate_t>)                                                                           \
    USE(numpunct<C>)                                                                                           \
    USE(num_get<C>)                                                                                            \
    USE(num_put<C>)                                                                                            \
    USE(collate<C>)                                                                                            \
    USE(moneypunct<C, false>)                                                                                  \
    USE(moneypunct<C, true>)                                                                                   \
    USE(money_get<C>)                                                                                          \
    USE(money_put<C>)                                                                                          \
    USE(__timepunct<C>)                                                                                        \
    USE(time_get<C>)                                                                                           \
    USE(time_put<C>)                                                                                           \
    USE(messages<C>)
USE_ALL(char)
USE_ALL(wchar_t)
}
