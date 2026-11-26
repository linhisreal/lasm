#pragma once
#include <locale>

extern "C" __locale_struct __lasm_c_locale;

enum { KNOWN_FACETS = 32 };
// An id of the library's own, followed by how to make its facet; a null locale is the C one.
struct known {
    size_t index;
    const std::locale::facet *(*make)(__locale_t from);
    int kind;
};

// Reading and writing numbers must not name the ids of these, which would bring in the facets whole.
enum { NUMPUNCT = 3, NUM_GET, NUM_PUT, WIDE_FACETS = 14 };
template <class C> inline const std::locale::facet *made(const std::locale &l, int index)
{
    return l._M_impl->_M_facets[index - 1 + (sizeof(C) == 1 ? 0 : WIDE_FACETS)];
}
// Set when a `numpunct` is made, for char and wchar_t.
extern const std::locale::facet *(*__lasm_numbers[2])(const std::locale &);
template <class C> const std::locale::facet *own_numbers(const std::locale &);

namespace std {
template <> const __numpunct_cache<char> *__use_cache<__numpunct_cache<char>>::operator()(const locale &) const;
template <> const __numpunct_cache<wchar_t> *__use_cache<__numpunct_cache<wchar_t>>::operator()(const locale &) const;
}
