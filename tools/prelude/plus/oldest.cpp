#include <bits/c++config.h>
#undef _GLIBCXX_EXTERN_TEMPLATE
#define _GLIBCXX_EXTERN_TEMPLATE 0
#include <string>

// What only programs built for C++98 call.
template class std::basic_string<char>;
template class std::basic_string<wchar_t>;
#define ITERATORS(C)                                                                                      \
    template void std::basic_string<C>::insert(std::basic_string<C>::iterator, std::basic_string<C>::iterator, std::basic_string<C>::iterator);
ITERATORS(char)
ITERATORS(wchar_t)
