#include <bits/c++config.h>
// The headers would settle on their own versions of what is written here.
#undef _GLIBCXX_EXTERN_TEMPLATE
#define _GLIBCXX_EXTERN_TEMPLATE 0
#include <cstdio>
#include <cxxabi.h>
#include <ext/stdio_sync_filebuf.h>
#include <complex>
#include <iomanip>
#include <iostream>
#include <sstream>

#include "facets.h"

extern "C" std::ctype<char> __lasm_c_letters;

namespace std {
ios_base::ios_base() throw()
    : _M_precision(), _M_width(), _M_flags(), _M_exception(), _M_streambuf_state(), _M_callbacks(0), _M_word_zero(), _M_word_size(_S_local_word_size),
      _M_word(_M_local_word)
{
}
ios_base::~ios_base()
{
    _M_call_callbacks(erase_event);
    _M_dispose_callbacks();
    if (_M_word != _M_local_word)
        delete[] _M_word;
}
void ios_base::_M_init() throw()
{
    _M_precision = 6;
    _M_width = 0;
    _M_flags = skipws | dec;
    _M_ios_locale = locale();
}
locale ios_base::imbue(const locale &l) throw()
{
    locale old = _M_ios_locale;
    _M_ios_locale = l;
    _M_call_callbacks(imbue_event);
    return old;
}
void ios_base::register_callback(event_callback call, int index) { _M_callbacks = new _Callback_list(call, index, _M_callbacks); }
void ios_base::_M_call_callbacks(event e) throw()
{
    for (_Callback_list *c = _M_callbacks; c; c = c->_M_next)
        try {
            c->_M_fn(e, *this, c->_M_index);
        } catch (...) {
        }
}
void ios_base::_M_dispose_callbacks() throw()
{
    _Callback_list *c = _M_callbacks;
    while (c && !c->_M_remove_reference()) {
        _Callback_list *next = c->_M_next;
        delete c;
        c = next;
    }
    _M_callbacks = nullptr;
}
ios_base::_Words &ios_base::_M_grow_words(int at, bool number)
{
    if (at < 0 || at == __INT_MAX__) {
        _M_streambuf_state |= badbit;
        if (_M_streambuf_state & _M_exception)
            __throw_ios_failure("ios_base::_M_grow_words is not valid");
        if (number)
            _M_word_zero._M_iword = 0;
        else
            _M_word_zero._M_pword = 0;
        return _M_word_zero;
    }
    if (at >= _S_local_word_size) {
        _Words *words = new _Words[at + 1];
        for (int i = 0; i < _M_word_size; i++)
            words[i] = _M_word[i];
        if (_M_word != _M_local_word)
            delete[] _M_word;
        _M_word = words;
        _M_word_size = at + 1;
    }
    return _M_word[at];
}
void ios_base::_M_move(ios_base &from) noexcept
{
    _M_precision = from._M_precision;
    _M_width = from._M_width;
    _M_flags = from._M_flags;
    _M_exception = from._M_exception;
    _M_streambuf_state = from._M_streambuf_state;
    _M_callbacks = std::__exchange(from._M_callbacks, nullptr);
    if (_M_word != _M_local_word)
        delete[] _M_word;
    if (from._M_word == from._M_local_word) {
        _M_word = _M_local_word;
        _M_word_size = _S_local_word_size;
        for (int i = 0; i < _S_local_word_size; i++)
            _M_word[i] = std::__exchange(from._M_word[i], {});
    } else {
        _M_word = std::__exchange(from._M_word, from._M_local_word);
        _M_word_size = std::__exchange(from._M_word_size, (int)_S_local_word_size);
    }
    _M_ios_locale = from._M_ios_locale;
}
void ios_base::_M_swap(ios_base &other) noexcept
{
    std::swap(_M_precision, other._M_precision);
    std::swap(_M_width, other._M_width);
    std::swap(_M_flags, other._M_flags);
    std::swap(_M_exception, other._M_exception);
    std::swap(_M_streambuf_state, other._M_streambuf_state);
    std::swap(_M_callbacks, other._M_callbacks);
    const bool here = _M_word == _M_local_word, there = other._M_word == other._M_local_word;
    for (int i = 0; i < _S_local_word_size; i++)
        std::swap(_M_local_word[i], other._M_local_word[i]);
    std::swap(_M_word, other._M_word);
    if (there)
        _M_word = _M_local_word;
    if (here)
        other._M_word = other._M_local_word;
    std::swap(_M_word_size, other._M_word_size);
    std::swap(_M_ios_locale, other._M_ios_locale);
}
extern int __lasm_words;
int __lasm_words = 3;
int ios_base::xalloc() throw() { return ++__lasm_words; }

extern bool __lasm_synced;
bool __lasm_synced = true;
bool ios_base::sync_with_stdio(bool sync)
{
    // The streams have nothing of their own to hold back, so only the answer changes.
    return std::__exchange(__lasm_synced, sync);
}
ios_base::Init::Init() { }
ios_base::Init::~Init() { }
void ios_base_library_init() { }

template <> void basic_ios<char>::_M_cache_locale(const locale &l)
{
    _M_ctype = std::__try_use_facet<ctype<char>>(l);
    _M_num_put = 0;
    _M_num_get = 0;
}
template <> void basic_ios<wchar_t>::_M_cache_locale(const locale &l)
{
    _M_ctype = std::__try_use_facet<ctype<wchar_t>>(l);
    _M_num_put = 0;
    _M_num_get = 0;
}
template <typename C, typename T> [[gnu::always_inline]] inline void put_number(basic_ostream<C> &out, T v)
{
    typename basic_ostream<C>::sentry ready(out);
    if (!ready)
        return;
    ios_base::iostate state = ios_base::goodbit;
    try {
        const auto *f = static_cast<const num_put<C> *>(made<C>(out._M_ios_locale, NUM_PUT));
        const C fill = out.fill();
        // The library's own needs nothing of the facet, and a call by name leaves the other types out.
        if ((f ? f->put(out, out, fill, v) : reinterpret_cast<const num_put<C> &>(out).num_put<C>::do_put(out, out, fill, v)).failed())
            state |= ios_base::badbit;
    } catch (__cxxabiv1::__forced_unwind &) {
        out._M_setstate(ios_base::badbit);
        throw;
    } catch (...) {
        out._M_setstate(ios_base::badbit);
    }
    if (state)
        out.setstate(state);
}
template <typename C, typename T> [[gnu::always_inline]] inline void get_number(basic_istream<C> &in, T &v)
{
    typename basic_istream<C>::sentry ready(in, false);
    if (!ready)
        return;
    ios_base::iostate state = ios_base::goodbit;
    try {
        const auto *f = static_cast<const num_get<C> *>(made<C>(in._M_ios_locale, NUM_GET));
        const auto get = [&](auto &to) {
            if (f)
                f->get(in, 0, in, state, to);
            else
                reinterpret_cast<const num_get<C> &>(in).num_get<C>::do_get(in, 0, in, state, to);
        };
        if constexpr (is_same_v<T, short> || is_same_v<T, int>) {
            long wide;
            get(wide);
            v = max<long>(min<long>(wide, numeric_limits<T>::max()), numeric_limits<T>::min());
            if (v != wide)
                state |= ios_base::failbit;
        } else {
            get(v);
        }
    } catch (__cxxabiv1::__forced_unwind &) {
        in._M_setstate(ios_base::badbit);
        throw;
    } catch (...) {
        in._M_setstate(ios_base::badbit);
    }
    if (state)
        in.setstate(state);
}
#define PUT(C, T)                                                                                              \
    template <> template <> basic_ostream<C> &basic_ostream<C>::_M_insert(T v)                                 \
    {                                                                                                          \
        put_number(*this, v);                                                                                         \
        return *this;                                                                                          \
    }
#define GET(C, T)                                                                                              \
    template <> template <> basic_istream<C> &basic_istream<C>::_M_extract(T &v)                               \
    {                                                                                                          \
        get_number(*this, v);                                                                                         \
        return *this;                                                                                          \
    }
#define GET_NARROW(C, T)                                                                                       \
    template <> basic_istream<C> &basic_istream<C>::operator>>(T &v)                                           \
    {                                                                                                          \
        get_number(*this, v);                                                                                  \
        return *this;                                                                                          \
    }
#define NUMBERS(C)                                                                                             \
    PUT(C, long)                                                                                               \
    PUT(C, unsigned long)                                                                                      \
    PUT(C, bool)                                                                                               \
    PUT(C, long long)                                                                                          \
    PUT(C, unsigned long long)                                                                                 \
    PUT(C, double)                                                                                             \
    PUT(C, long double)                                                                                        \
    PUT(C, const void *)                                                                                       \
    GET_NARROW(C, short)                                                                                       \
    GET_NARROW(C, int)                                                                                         \
    GET(C, unsigned short)                                                                                     \
    GET(C, unsigned)                                                                                           \
    GET(C, long)                                                                                               \
    GET(C, unsigned long)                                                                                      \
    GET(C, bool)                                                                                               \
    GET(C, long long)                                                                                          \
    GET(C, unsigned long long)                                                                                 \
    GET(C, float)                                                                                              \
    GET(C, double)                                                                                             \
    GET(C, long double)                                                                                        \
    GET(C, void *)
NUMBERS(char)
NUMBERS(wchar_t)

template <typename C> [[gnu::always_inline]] inline streamsize copied(basic_streambuf<C> *from, basic_streambuf<C> *to, bool &ended)
{
    typedef char_traits<C> traits;
    streamsize done = 0;
    ended = true;
    for (auto c = from->sgetc(); !traits::eq_int_type(c, traits::eof()); c = from->snextc(), done++)
        if (traits::eq_int_type(to->sputc(traits::to_char_type(c)), traits::eof())) {
            ended = false;
            break;
        }
    return done;
}
template <> streamsize __copy_streambufs_eof(streambuf *from, streambuf *to, bool &ended) { return copied(from, to, ended); }
template <> streamsize __copy_streambufs_eof(wstreambuf *from, wstreambuf *to, bool &ended) { return copied(from, to, ended); }

template <typename C> [[gnu::always_inline]] inline void line(basic_istream<C> &in, C *to, streamsize room, C end)
{
    typedef char_traits<C> traits;
    in._M_gcount = 0;
    ios_base::iostate state = ios_base::goodbit;
    typename basic_istream<C>::sentry ready(in, true);
    if (ready)
        try {
            auto *from = in.rdbuf();
            auto c = from->sgetc();
            while (in._M_gcount + 1 < room && !traits::eq_int_type(c, traits::eof()) && !traits::eq_int_type(c, traits::to_int_type(end))) {
                *to++ = traits::to_char_type(c);
                in._M_gcount++;
                c = from->snextc();
            }
            if (traits::eq_int_type(c, traits::eof()))
                state |= ios_base::eofbit;
            else if (traits::eq_int_type(c, traits::to_int_type(end))) {
                in._M_gcount++;
                from->sbumpc();
            } else
                state |= ios_base::failbit;
        } catch (...) {
            in._M_setstate(ios_base::badbit);
        }
    if (room > 0)
        *to = C();
    if (!in._M_gcount)
        state |= ios_base::failbit;
    if (state)
        in.setstate(state);
}
template <> istream &istream::getline(char *to, streamsize room, char end)
{
    line(*this, to, room, end);
    return *this;
}
template <> wistream &wistream::getline(wchar_t *to, streamsize room, wchar_t end)
{
    line(*this, to, room, end);
    return *this;
}
template <typename C> [[gnu::always_inline]] inline void skip(basic_istream<C> &in, streamsize most, bool has_end, typename char_traits<C>::int_type end)
{
    typedef char_traits<C> traits;
    in._M_gcount = 0;
    typename basic_istream<C>::sentry ready(in, true);
    if (!ready || most <= 0)
        return;
    ios_base::iostate state = ios_base::goodbit;
    try {
        const bool forever = most == __gnu_cxx::__numeric_traits<streamsize>::__max;
        auto *from = in.rdbuf();
        while (forever || in._M_gcount < most) {
            auto c = from->sbumpc();
            if (traits::eq_int_type(c, traits::eof())) {
                state |= ios_base::eofbit;
                break;
            }
            if (in._M_gcount < __gnu_cxx::__numeric_traits<streamsize>::__max)
                in._M_gcount++;
            if (has_end && traits::eq_int_type(c, end))
                break;
        }
    } catch (...) {
        in._M_setstate(ios_base::badbit);
    }
    if (state)
        in.setstate(state);
}
#define SKIPS(C)                                                                                               \
    template <> basic_istream<C> &basic_istream<C>::ignore(streamsize n)                                       \
    {                                                                                                          \
        if (n == 1)                                                                                            \
            return ignore();                                                                                   \
        skip(*this, n, false, traits_type::eof());                                                             \
        return *this;                                                                                          \
    }                                                                                                          \
    template <> basic_istream<C> &basic_istream<C>::ignore(streamsize n, int_type end)                         \
    {                                                                                                          \
        skip(*this, n, !traits_type::eq_int_type(end, traits_type::eof()), end);                               \
        return *this;                                                                                          \
    }
SKIPS(char)
SKIPS(wchar_t)
template <typename C> [[gnu::always_inline]] inline void line(basic_istream<C> &in, basic_string<C> &to, C end)
{
    typedef char_traits<C> traits;
    bool any = false;
    ios_base::iostate state = ios_base::goodbit;
    typename basic_istream<C>::sentry ready(in, true);
    if (ready)
        try {
            to.erase();
            auto *from = in.rdbuf();
            auto c = from->sgetc();
            for (; !traits::eq_int_type(c, traits::eof()); c = from->snextc()) {
                any = true;
                if (traits::eq_int_type(c, traits::to_int_type(end))) {
                    from->sbumpc();
                    break;
                }
                if (to.size() == to.max_size()) {
                    state |= ios_base::failbit;
                    break;
                }
                to += traits::to_char_type(c);
            }
            if (traits::eq_int_type(c, traits::eof()))
                state |= ios_base::eofbit;
        } catch (...) {
            in._M_setstate(ios_base::badbit);
        }
    if (!any)
        state |= ios_base::failbit;
    if (state)
        in.setstate(state);
}
template <> istream &getline(istream &in, string &to, char end)
{
    line(in, to, end);
    return in;
}
template <> wistream &getline(wistream &in, wstring &to, wchar_t end)
{
    line(in, to, end);
    return in;
}
template <> istream &operator>>(istream &in, string &to)
{
    size_t done = 0;
    ios_base::iostate state = ios_base::goodbit;
    istream::sentry ready(in, false);
    if (ready)
        try {
            to.erase();
            const size_t most = in.width() > 0 ? in.width() : to.max_size();
            const ctype<char> &kinds = use_facet<ctype<char>>(in.getloc());
            streambuf *from = in.rdbuf();
            int c = from->sgetc();
            for (; done < most && c != EOF && !kinds.is(ctype_base::space, c); done++) {
                to += c;
                c = from->snextc();
            }
            if (done < most && c == EOF)
                state |= ios_base::eofbit;
            in.width(0);
        } catch (...) {
            in._M_setstate(ios_base::badbit);
        }
    if (!done)
        state |= ios_base::failbit;
    if (state)
        in.setstate(state);
    return in;
}
template void __istream_extract(wistream &, wchar_t *, streamsize);
void __istream_extract(istream &in, char *to, streamsize room)
{
    streamsize done = 0;
    ios_base::iostate state = ios_base::goodbit;
    istream::sentry ready(in, false);
    if (ready) {
        try {
            const streamsize width = in.width();
            if (width > 0 && width < room)
                room = width;
            const ctype<char> &kinds = use_facet<ctype<char>>(in.getloc());
            streambuf *from = in.rdbuf();
            int c = from->sgetc();
            while (done < room - 1 && c != EOF && !kinds.is(ctype_base::space, c)) {
                *to++ = c;
                done++;
                c = from->snextc();
            }
            if (done < room - 1 && c == EOF)
                state |= ios_base::eofbit;
            *to = 0;
            in.width(0);
        } catch (...) {
            in._M_setstate(ios_base::badbit);
        }
    }
    if (!done)
        state |= ios_base::failbit;
    if (state)
        in.setstate(state);
}
}

namespace __gnu_cxx {
template class stdio_sync_filebuf<char>;
template class stdio_sync_filebuf<wchar_t>;
}

namespace std {
#define LIST(C)                                                                                                \
    template class basic_ios<C>;                                                                               \
    template class basic_streambuf<C>;                                                                         \
    template class basic_ostream<C>;                                                                           \
    template class basic_istream<C>;                                                                           \
    template class basic_iostream<C>;                                                                          \
    template class basic_stringbuf<C>;                                                                         \
    template class basic_istringstream<C>;                                                                     \
    template class basic_ostringstream<C>;                                                                     \
    template class basic_stringstream<C>;                                                                      \
    template basic_ostream<C> &endl(basic_ostream<C> &);                                                       \
    template basic_ostream<C> &ends(basic_ostream<C> &);                                                       \
    template basic_ostream<C> &flush(basic_ostream<C> &);                                                      \
    template basic_istream<C> &ws(basic_istream<C> &);                                                         \
    template basic_ostream<C> &operator<<(basic_ostream<C> &, C);                                              \
    template basic_ostream<C> &operator<<(basic_ostream<C> &, const C *);                                      \
    template basic_ostream<C> &operator<<(basic_ostream<C> &, const basic_string<C> &);                        \
    template basic_ostream<C> &__ostream_insert(basic_ostream<C> &, const C *, streamsize);                    \
    template basic_istream<C> &operator>>(basic_istream<C> &, C &);                                            \
    template basic_istream<C> &getline(basic_istream<C> &, basic_string<C> &);                                 \
    template basic_ostream<C> &operator<<(basic_ostream<C> &, _Setfill<C>);                                    \
    template basic_ostream<C> &operator<<(basic_ostream<C> &, _Setiosflags);                                   \
    template basic_ostream<C> &operator<<(basic_ostream<C> &, _Resetiosflags);                                 \
    template basic_ostream<C> &operator<<(basic_ostream<C> &, _Setbase);                                       \
    template basic_ostream<C> &operator<<(basic_ostream<C> &, _Setprecision);                                  \
    template basic_ostream<C> &operator<<(basic_ostream<C> &, _Setw);                                          \
    template basic_istream<C> &operator>>(basic_istream<C> &, _Setfill<C>);                                    \
    template basic_istream<C> &operator>>(basic_istream<C> &, _Setiosflags);                                   \
    template basic_istream<C> &operator>>(basic_istream<C> &, _Resetiosflags);                                 \
    template basic_istream<C> &operator>>(basic_istream<C> &, _Setbase);                                       \
    template basic_istream<C> &operator>>(basic_istream<C> &, _Setprecision);                                  \
    template basic_istream<C> &operator>>(basic_istream<C> &, _Setw);
LIST(char)
LIST(wchar_t)
template wistream &operator>>(wistream &, wstring &);
template ostream &operator<<(ostream &, unsigned char);
template ostream &operator<<(ostream &, signed char);
template ostream &operator<<(ostream &, const unsigned char *);
template ostream &operator<<(ostream &, const signed char *);
template istream &operator>>(istream &, unsigned char &);
template istream &operator>>(istream &, signed char &);
template wostream &operator<<(wostream &, char);
template wostream &operator<<(wostream &, const char *);

#define COMPLEX(C, T)                                                                                          \
    template basic_istream<C> &operator>>(basic_istream<C> &, complex<T> &);                                   \
    template basic_ostream<C> &operator<<(basic_ostream<C> &, const complex<T> &);
COMPLEX(char, float)
COMPLEX(char, double)
COMPLEX(char, long double)
COMPLEX(wchar_t, float)
COMPLEX(wchar_t, double)
COMPLEX(wchar_t, long double)

// The streams every program starts with, laid out as their classes are, so that nothing has to run before `main`.
struct base {
    const void *methods;
    streamsize precision, width;
    int flags, exception, state;
    const void *callbacks;
    const void *zero[2], *words[16];
    int size;
    const void *word;
    const void *locale, *tie;
};
struct narrow_end {
    char fill = ' ';
    bool filled = true;
    const void *buffer, *letters = &__lasm_c_letters, *put = nullptr, *get = nullptr;
};
struct wide_end {
    wchar_t fill = 0;
    bool filled = false;
    const void *buffer, *letters = nullptr, *put = nullptr, *get = nullptr;
};
}
extern "C" {
extern const void *const _ZTVSo[10], *const _ZTVSi[10], *const _ZTVSt13basic_ostreamIwSt11char_traitsIwEE[10],
    *const _ZTVSt13basic_istreamIwSt11char_traitsIwEE[10], *const _ZTVN9__gnu_cxx18stdio_sync_filebufIcSt11char_traitsIcEEE[16],
    *const _ZTVN9__gnu_cxx18stdio_sync_filebufIwSt11char_traitsIwEEE[16];
}
namespace std {
struct impl;
extern impl __lasm_classic;
struct buffer {
    const void *methods, *places[6], *locale, *file;
    int last;
};
static_assert(sizeof(buffer) == sizeof(__gnu_cxx::stdio_sync_filebuf<char>));
static_assert(sizeof(buffer) == sizeof(__gnu_cxx::stdio_sync_filebuf<wchar_t>));
template <typename End> struct writer {
    const void *methods;
    base ios;
    End end;
};
template <typename End> struct reader {
    const void *methods;
    streamsize count;
    base ios;
    End end;
};
static_assert(sizeof(writer<narrow_end>) == sizeof(ostream) && sizeof(reader<narrow_end>) == sizeof(istream));
static_assert(sizeof(writer<wide_end>) == sizeof(wostream) && sizeof(reader<wide_end>) == sizeof(wistream));

#define NUMBER(n) reinterpret_cast<const void *>(n)
#define BUFFER(name, kind, n)                                                                                  \
    extern buffer name;                                                                                        \
    buffer name = { &_ZTVN9__gnu_cxx18stdio_sync_filebufI##kind##St11char_traitsI##kind##EEE[2], { }, &__lasm_classic, NUMBER(n), -1 };
BUFFER(__lasm_in, c, 0)
BUFFER(__lasm_out, c, 1)
BUFFER(__lasm_err, c, 2)
BUFFER(__lasm_log, c, 2)
BUFFER(__lasm_wide_in, w, 0)
BUFFER(__lasm_wide_out, w, 1)
BUFFER(__lasm_wide_err, w, 2)
BUFFER(__lasm_wide_log, w, 2)
#define BASE(table, self, more, tie) { &table[8], 6, 0, (int)(ios_base::skipws | ios_base::dec) | (more), 0, 0, nullptr, { }, { }, 8, &self.ios.words, &__lasm_classic, tie }
#define OUT(id, name, end, table, own, more, tie)                                                              \
    extern writer<end> id __asm__(name);                                                                       \
    writer<end> id = { &table[3], BASE(table, id, more, tie), { .buffer = &own } };
#define IN(id, name, end, table, own, tie)                                                                     \
    extern reader<end> id __asm__(name);                                                                       \
    reader<end> id = { &table[3], 0, BASE(table, id, 0, tie), { .buffer = &own } };
OUT(narrow_out, "_ZSt4cout", narrow_end, _ZTVSo, __lasm_out, 0, nullptr)
OUT(narrow_err, "_ZSt4cerr", narrow_end, _ZTVSo, __lasm_err, (int)ios_base::unitbuf, &narrow_out)
OUT(narrow_log, "_ZSt4clog", narrow_end, _ZTVSo, __lasm_log, 0, nullptr)
IN(narrow_in, "_ZSt3cin", narrow_end, _ZTVSi, __lasm_in, &narrow_out)
#define WIDE(kind) _ZTVSt13basic_##kind##IwSt11char_traitsIwEE
OUT(wide_out, "_ZSt5wcout", wide_end, WIDE(ostream), __lasm_wide_out, 0, nullptr)
OUT(wide_err, "_ZSt5wcerr", wide_end, WIDE(ostream), __lasm_wide_err, (int)ios_base::unitbuf, &wide_out)
OUT(wide_log, "_ZSt5wclog", wide_end, WIDE(ostream), __lasm_wide_log, 0, nullptr)
IN(wide_in, "_ZSt4wcin", wide_end, WIDE(istream), __lasm_wide_in, &wide_out)
}
