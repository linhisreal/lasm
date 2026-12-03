#include <locale>

#include "facets.h"

extern "C" std::ctype<char> __lasm_c_letters;

namespace std {
template <class F> static const locale::facet *only(__c_locale l) { return l ? nullptr : new F(1); }
template <class F> static const locale::facet *of(__c_locale l) { return l ? new F(l, 0) : new F(1); }
template <class F> static const locale::facet *called(__c_locale l) { return l ? new F(l, "", 0) : new F(1); }
template <class C> static const locale::facet *punctuation(__c_locale l)
{
    __lasm_numbers[2 * OLD_ABI + (sizeof(C) > 1)] = own_numbers<C>;
    return of<numpunct<C>>(l);
}
static const locale::facet *letters(__c_locale l) { return l ? nullptr : &__lasm_c_letters; }

enum { CTYPE, NUMERIC, TIME, COLLATE, MONETARY, MESSAGES };
#define ID(n, name, kind, ...)                                                                                 \
    extern known id##n __asm__(name);                                                                          \
    known id##n = { n, __VA_ARGS__, kind };
typedef mbstate_t state;
#if _GLIBCXX_USE_CXX11_ABI
ID(1, "_ZNSt5ctypeIcE2idE", CTYPE, letters)
ID(2, "_ZNSt7codecvtIcc11__mbstate_tE2idE", CTYPE, of<codecvt<char, char, state>>)
ID(3, "_ZNSt7__cxx118numpunctIcE2idE", NUMERIC, punctuation<char>)
ID(4, "_ZNSt7num_getIcSt19istreambuf_iteratorIcSt11char_traitsIcEEE2idE", NUMERIC, only<num_get<char>>)
ID(5, "_ZNSt7num_putIcSt19ostreambuf_iteratorIcSt11char_traitsIcEEE2idE", NUMERIC, only<num_put<char>>)
ID(6, "_ZNSt7__cxx117collateIcE2idE", COLLATE, of<collate<char>>)
ID(7, "_ZNSt7__cxx1110moneypunctIcLb0EE2idE", MONETARY, called<moneypunct<char, false>>)
ID(8, "_ZNSt7__cxx1110moneypunctIcLb1EE2idE", MONETARY, called<moneypunct<char, true>>)
ID(9, "_ZNSt7__cxx119money_getIcSt19istreambuf_iteratorIcSt11char_traitsIcEEE2idE", MONETARY, only<money_get<char>>)
ID(10, "_ZNSt7__cxx119money_putIcSt19ostreambuf_iteratorIcSt11char_traitsIcEEE2idE", MONETARY, only<money_put<char>>)
ID(11, "_ZNSt11__timepunctIcE2idE", TIME, called<__timepunct<char>>)
ID(12, "_ZNSt7__cxx118time_getIcSt19istreambuf_iteratorIcSt11char_traitsIcEEE2idE", TIME, only<time_get<char>>)
ID(13, "_ZNSt8time_putIcSt19ostreambuf_iteratorIcSt11char_traitsIcEEE2idE", TIME, only<time_put<char>>)
ID(14, "_ZNSt7__cxx118messagesIcE2idE", MESSAGES, called<messages<char>>)
ID(15, "_ZNSt5ctypeIwE2idE", CTYPE, of<ctype<wchar_t>>)
ID(16, "_ZNSt7codecvtIwc11__mbstate_tE2idE", CTYPE, of<codecvt<wchar_t, char, state>>)
ID(17, "_ZNSt7__cxx118numpunctIwE2idE", NUMERIC, punctuation<wchar_t>)
ID(18, "_ZNSt7num_getIwSt19istreambuf_iteratorIwSt11char_traitsIwEEE2idE", NUMERIC, only<num_get<wchar_t>>)
ID(19, "_ZNSt7num_putIwSt19ostreambuf_iteratorIwSt11char_traitsIwEEE2idE", NUMERIC, only<num_put<wchar_t>>)
ID(20, "_ZNSt7__cxx117collateIwE2idE", COLLATE, of<collate<wchar_t>>)
ID(21, "_ZNSt7__cxx1110moneypunctIwLb0EE2idE", MONETARY, called<moneypunct<wchar_t, false>>)
ID(22, "_ZNSt7__cxx1110moneypunctIwLb1EE2idE", MONETARY, called<moneypunct<wchar_t, true>>)
ID(23, "_ZNSt7__cxx119money_getIwSt19istreambuf_iteratorIwSt11char_traitsIwEEE2idE", MONETARY, only<money_get<wchar_t>>)
ID(24, "_ZNSt7__cxx119money_putIwSt19ostreambuf_iteratorIwSt11char_traitsIwEEE2idE", MONETARY, only<money_put<wchar_t>>)
ID(25, "_ZNSt11__timepunctIwE2idE", TIME, called<__timepunct<wchar_t>>)
ID(26, "_ZNSt7__cxx118time_getIwSt19istreambuf_iteratorIwSt11char_traitsIwEEE2idE", TIME, only<time_get<wchar_t>>)
ID(27, "_ZNSt8time_putIwSt19ostreambuf_iteratorIwSt11char_traitsIwEEE2idE", TIME, only<time_put<wchar_t>>)
ID(28, "_ZNSt7__cxx118messagesIwE2idE", MESSAGES, called<messages<wchar_t>>)
ID(29, "_ZNSt7codecvtIDsc11__mbstate_tE2idE", CTYPE, only<codecvt<char16_t, char, state>>)
ID(30, "_ZNSt7codecvtIDic11__mbstate_tE2idE", CTYPE, only<codecvt<char32_t, char, state>>)
ID(31, "_ZNSt7codecvtIDsDu11__mbstate_tE2idE", CTYPE, only<codecvt<char16_t, char8_t, state>>)
ID(32, "_ZNSt7codecvtIDiDu11__mbstate_tE2idE", CTYPE, only<codecvt<char32_t, char8_t, state>>)
#else
ID(33, "_ZNSt8numpunctIcE2idE", NUMERIC, punctuation<char>)
ID(34, "_ZNSt7collateIcE2idE", COLLATE, of<collate<char>>)
ID(35, "_ZNSt10moneypunctIcLb0EE2idE", MONETARY, called<moneypunct<char, false>>)
ID(36, "_ZNSt10moneypunctIcLb1EE2idE", MONETARY, called<moneypunct<char, true>>)
ID(37, "_ZNSt9money_getIcSt19istreambuf_iteratorIcSt11char_traitsIcEEE2idE", MONETARY, only<money_get<char>>)
ID(38, "_ZNSt9money_putIcSt19ostreambuf_iteratorIcSt11char_traitsIcEEE2idE", MONETARY, only<money_put<char>>)
ID(39, "_ZNSt8time_getIcSt19istreambuf_iteratorIcSt11char_traitsIcEEE2idE", TIME, only<time_get<char>>)
ID(40, "_ZNSt8messagesIcE2idE", MESSAGES, called<messages<char>>)
ID(41, "_ZNSt8numpunctIwE2idE", NUMERIC, punctuation<wchar_t>)
ID(42, "_ZNSt7collateIwE2idE", COLLATE, of<collate<wchar_t>>)
ID(43, "_ZNSt10moneypunctIwLb0EE2idE", MONETARY, called<moneypunct<wchar_t, false>>)
ID(44, "_ZNSt10moneypunctIwLb1EE2idE", MONETARY, called<moneypunct<wchar_t, true>>)
ID(45, "_ZNSt9money_getIwSt19istreambuf_iteratorIwSt11char_traitsIwEEE2idE", MONETARY, only<money_get<wchar_t>>)
ID(46, "_ZNSt9money_putIwSt19ostreambuf_iteratorIwSt11char_traitsIwEEE2idE", MONETARY, only<money_put<wchar_t>>)
ID(47, "_ZNSt8time_getIwSt19istreambuf_iteratorIwSt11char_traitsIwEEE2idE", TIME, only<time_get<wchar_t>>)
ID(48, "_ZNSt8messagesIwE2idE", MESSAGES, called<messages<wchar_t>>)
#endif
}
