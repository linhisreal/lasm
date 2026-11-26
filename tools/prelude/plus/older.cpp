#include <bits/c++config.h>
#undef _GLIBCXX_EXTERN_TEMPLATE
#define _GLIBCXX_EXTERN_TEMPLATE 0
// Constructors and calls that later standards made templates or inline, for programs built for C++11 to C++17.
#define _GLIBCXX_DEFINE_EXTERNALLY_INSTANTIATED 1
#include <iterator>
#include <locale>
#include <sstream>
#include <string>

extern "C" {
void __lasm_share(void *object);
void __lasm_unshare(void *object);
typedef void *held;
void _ZNSt15__exception_ptr13exception_ptrC1Ev(held *to) { *to = 0; }
void _ZNSt15__exception_ptr13exception_ptrC2Ev(held *to) { *to = 0; }
void _ZNSt15__exception_ptr13exception_ptrC1ERKS0_(held *to, held *from)
{
    *to = *from;
    if (*to)
        __lasm_share(*to);
}
void _ZNSt15__exception_ptr13exception_ptrC2ERKS0_(held *to, held *from) { _ZNSt15__exception_ptr13exception_ptrC1ERKS0_(to, from); }
held *_ZNSt15__exception_ptr13exception_ptraSERKS0_(held *to, held *from)
{
    void *object = *from;
    if (object)
        __lasm_share(object);
    if (*to)
        __lasm_unshare(*to);
    *to = object;
    return to;
}
void _ZNSt15__exception_ptr13exception_ptrD1Ev(held *from)
{
    if (*from)
        __lasm_unshare(*from);
}
void _ZNSt15__exception_ptr13exception_ptrD2Ev(held *from) { _ZNSt15__exception_ptr13exception_ptrD1Ev(from); }
void _ZNSt15__exception_ptr13exception_ptr4swapERS0_(held *a, held *b)
{
    void *object = *a;
    *a = *b;
    *b = object;
}
bool _ZNSt15__exception_ptreqERKNS_13exception_ptrES2_(held *a, held *b) { return *a == *b; }
bool _ZNSt15__exception_ptrneERKNS_13exception_ptrES2_(held *a, held *b) { return *a != *b; }
}

namespace std {
const locale::category locale::none, locale::ctype, locale::numeric, locale::collate, locale::time, locale::monetary, locale::messages,
    locale::all;
#define LIST(C)                                                                                                \
    template class basic_string<C>;                                                                            \
    template class basic_stringbuf<C>;                                                                         \
    template class basic_istringstream<C>;                                                                     \
    template class basic_ostringstream<C>;                                                                     \
    template class basic_stringstream<C>;                                                                      \
    template class istreambuf_iterator<C>;                                                                     \
    template class ostreambuf_iterator<C>;                                                                     \
    template struct char_traits<C>;                                                                            \
    template basic_string<C>::basic_string(C *, C *, const allocator<C> &);                                    \
    template basic_string<C>::basic_string(const C *, const C *, const allocator<C> &);                        \
    template basic_string<C>::basic_string(typename basic_string<C>::iterator, typename basic_string<C>::iterator, const allocator<C> &);
LIST(char)
LIST(wchar_t)
template istream &operator>>(istream &, char *);
template istream &operator>>(istream &, signed char *);
template istream &operator>>(istream &, unsigned char *);
template wistream &operator>>(wistream &, wchar_t *);
}
