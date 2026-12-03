#pragma once
#include <locale>

extern "C" __locale_struct __lasm_c_locale;

// The last 16 are the facets whose names have no `__cxx11`.
enum { NEW_FACETS = 32, KNOWN_FACETS = 48 };
// An id of the library's own, followed by how to make its facet; a null locale is the C one.
struct known {
    size_t index;
    const std::locale::facet *(*make)(__locale_t from);
    int kind;
};

// Reading and writing numbers must not name the ids of these, which would bring in the facets whole.
enum { NUMPUNCT = 3, NUM_GET, NUM_PUT, WIDE_FACETS = 14, OLD_NUMPUNCT = NEW_FACETS + 1, OLD_WIDE_FACETS = 8 };
template <class C> inline const std::locale::facet *made(const std::locale &l, int index)
{
    return l._M_impl->_M_facets[index - 1 + (sizeof(C) == 1 ? 0 : WIDE_FACETS)];
}
// Set when a `numpunct` is made, for char and wchar_t, and for the ones without `__cxx11`.
typedef const std::locale::facet *numbers_reader(const std::locale &);
extern numbers_reader *__lasm_numbers[4];
#if _GLIBCXX_USE_CXX11_ABI
#define own_numbers __lasm_own_numbers
enum { THIS_NUMPUNCT = NUMPUNCT, THIS_WIDE = WIDE_FACETS, OLD_ABI = 0 };
#else
#define own_numbers __lasm_old_numbers
enum { THIS_NUMPUNCT = OLD_NUMPUNCT, THIS_WIDE = OLD_WIDE_FACETS, OLD_ABI = 1 };
#endif
template <class C> const std::locale::facet *own_numbers(const std::locale &);

namespace std {
template <> const __numpunct_cache<char> *__use_cache<__numpunct_cache<char>>::operator()(const locale &) const;
template <> const __numpunct_cache<wchar_t> *__use_cache<__numpunct_cache<wchar_t>>::operator()(const locale &) const;
}
