#include <string>

namespace std {
#define LIST(C)                                                                                                \
    template class basic_string<C>;                                                                            \
    template basic_string<C> operator+(const C *, const basic_string<C> &);                                    \
    template basic_string<C> operator+(C, const basic_string<C> &);                                            \
    template basic_string<C> operator+(const basic_string<C> &, const basic_string<C> &);                      \
    template bool operator==(const basic_string<C> &, const basic_string<C> &);
LIST(char)
LIST(wchar_t)
template class allocator<char>;
template class allocator<wchar_t>;
}
