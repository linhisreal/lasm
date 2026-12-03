#include <backward/strstream>
#include <climits>
#include <cstring>
#include <new>

namespace std {
char *strstreambuf::_M_alloc(size_t n) { return static_cast<char *>(_M_alloc_fun ? _M_alloc_fun(n) : ::operator new[](n)); }
void strstreambuf::_M_free(char *p)
{
    if (!p)
        return;
    if (_M_free_fun)
        _M_free_fun(p);
    else
        ::operator delete[](p);
}
void strstreambuf::_M_setup(char *read, char *write, streamsize n) throw()
{
    if (!read)
        return;
    const size_t size = n > 0 ? n : n ? INT_MAX : strlen(read);
    setg(read, read, write ? write : read + size);
    if (write)
        setp(write, write + size);
}
strstreambuf::strstreambuf(streamsize n) : _M_alloc_fun(0), _M_free_fun(0), _M_dynamic(true), _M_frozen(false), _M_constant(false)
{
    n = max<streamsize>(n, 16);
    char *made = _M_alloc(n);
    if (made)
        setp(made, made + n), setg(made, made, made);
}
strstreambuf::strstreambuf(void *(*make)(size_t), void (*drop)(void *)) : _M_alloc_fun(make), _M_free_fun(drop), _M_dynamic(true), _M_frozen(false), _M_constant(false)
{
    char *made = _M_alloc(16);
    if (made)
        setp(made, made + 16), setg(made, made, made);
}
#define FIXED(CONSTANT, ...)                                                                                   \
    : _M_alloc_fun(0), _M_free_fun(0), _M_dynamic(false), _M_frozen(false), _M_constant(CONSTANT) { __VA_ARGS__; }
strstreambuf::strstreambuf(char *read, streamsize n, char *write) throw() FIXED(false, _M_setup(read, write, n))
strstreambuf::strstreambuf(signed char *read, streamsize n, signed char *write) throw()
    FIXED(false, _M_setup((char *)read, (char *)write, n))
strstreambuf::strstreambuf(unsigned char *read, streamsize n, unsigned char *write) throw()
    FIXED(false, _M_setup((char *)read, (char *)write, n))
strstreambuf::strstreambuf(const char *read, streamsize n) throw() FIXED(true, _M_setup((char *)read, 0, n))
strstreambuf::strstreambuf(const signed char *read, streamsize n) throw() FIXED(true, _M_setup((char *)read, 0, n))
strstreambuf::strstreambuf(const unsigned char *read, streamsize n) throw() FIXED(true, _M_setup((char *)read, 0, n))
strstreambuf::~strstreambuf()
{
    if (_M_dynamic && !_M_frozen)
        _M_free(eback());
}
void strstreambuf::freeze(bool on) throw()
{
    if (_M_dynamic)
        _M_frozen = on;
}
char *strstreambuf::str() throw()
{
    freeze(true);
    return eback();
}
int strstreambuf::pcount() const throw() { return pptr() ? pptr() - pbase() : 0; }
strstreambuf::int_type strstreambuf::overflow(int_type c)
{
    if (c == _Traits::eof())
        return _Traits::not_eof(c);
    if (pptr() == epptr() && _M_dynamic && !_M_frozen && !_M_constant) {
        const ptrdiff_t old = epptr() - pbase(), room = max<ptrdiff_t>(2 * old, 1), at = gptr() - eback();
        char *made = _M_alloc(room), *before = eback();
        if (made) {
            memcpy(made, pbase(), old);
            setp(made, made + room);
            pbump(old);
            if (before)
                setg(made, made + at, made + max(at, old));
            else
                setg(made, made, made);
            _M_free(before);
        }
    }
    if (pptr() == epptr())
        return _Traits::eof();
    *pptr() = c;
    pbump(1);
    return c;
}
strstreambuf::int_type strstreambuf::pbackfail(int_type c)
{
    if (gptr() == eback())
        return _Traits::eof();
    if (c == _Traits::eof()) {
        gbump(-1);
        return _Traits::not_eof(c);
    }
    if (c != _Traits::to_int_type(gptr()[-1])) {
        if (_M_constant)
            return _Traits::eof();
        gptr()[-1] = c;
    }
    gbump(-1);
    return c;
}
strstreambuf::int_type strstreambuf::underflow()
{
    if (gptr() == egptr() && pptr() && pptr() > egptr())
        setg(eback(), gptr(), pptr());
    return gptr() == egptr() ? _Traits::eof() : _Traits::to_int_type(*gptr());
}
streambuf *strstreambuf::setbuf(char *, streamsize) { return this; }
strstreambuf::pos_type strstreambuf::seekoff(off_type by, ios_base::seekdir from, ios_base::openmode what)
{
    const pos_type bad = off_type(-1);
    const bool reads = what & ios_base::in, writes = what & ios_base::out;
    if (!reads && !writes || reads && writes && from == ios_base::cur || writes && !pptr() || !gptr())
        return bad;
    char *const low = eback(), *const high = epptr() ? epptr() : egptr();
    const off_type start = from == ios_base::beg ? 0 : from == ios_base::end ? high - low : (writes ? pptr() : gptr()) - low;
    by += start;
    if (by < 0 || by > high - low)
        return bad;
    if (writes) {
        char *const first = low + by < pbase() ? low : pbase();
        setp(first, epptr());
        pbump(low + by - first);
    }
    if (reads)
        setg(low, low + by, by <= egptr() - low ? egptr() : by <= pptr() - low ? pptr() : epptr());
    return pos_type(by);
}
strstreambuf::pos_type strstreambuf::seekpos(pos_type to, ios_base::openmode what) { return seekoff(to - pos_type(off_type(0)), ios_base::beg, what); }

istrstream::istrstream(char *s) : istream(0), _M_buf(s, 0) { init(&_M_buf); }
istrstream::istrstream(const char *s) : istream(0), _M_buf(s, 0) { init(&_M_buf); }
istrstream::istrstream(char *s, streamsize n) : istream(0), _M_buf(s, n) { init(&_M_buf); }
istrstream::istrstream(const char *s, streamsize n) : istream(0), _M_buf(s, n) { init(&_M_buf); }
istrstream::~istrstream() { }
strstreambuf *istrstream::rdbuf() const throw() { return const_cast<strstreambuf *>(&_M_buf); }
char *istrstream::str() throw() { return _M_buf.str(); }

ostrstream::ostrstream() : ostream(0), _M_buf() { init(&_M_buf); }
ostrstream::ostrstream(char *s, int n, ios_base::openmode how) : ostream(0), _M_buf(s, n, how & ios_base::app ? s + strlen(s) : s) { init(&_M_buf); }
ostrstream::~ostrstream() { }
strstreambuf *ostrstream::rdbuf() const throw() { return const_cast<strstreambuf *>(&_M_buf); }
void ostrstream::freeze(bool on) throw() { _M_buf.freeze(on); }
char *ostrstream::str() throw() { return _M_buf.str(); }
int ostrstream::pcount() const throw() { return _M_buf.pcount(); }

strstream::strstream() : iostream(0), _M_buf() { init(&_M_buf); }
strstream::strstream(char *s, int n, ios_base::openmode how) : iostream(0), _M_buf(s, n, how & ios_base::app ? s + strlen(s) : s) { init(&_M_buf); }
strstream::~strstream() { }
strstreambuf *strstream::rdbuf() const throw() { return const_cast<strstreambuf *>(&_M_buf); }
void strstream::freeze(bool on) throw() { _M_buf.freeze(on); }
int strstream::pcount() const throw() { return _M_buf.pcount(); }
char *strstream::str() throw() { return _M_buf.str(); }
}
