#include <bits/c++config.h>
#undef _GLIBCXX_EXTERN_TEMPLATE
#define _GLIBCXX_EXTERN_TEMPLATE 0
#include <cstdio>
#include <fcntl.h>
#include <fstream>
#include <unistd.h>

static inline int number(FILE *f)
{
    // A file is its number plus one, as 0 has to mean none.
    return int(long(f)) - 1;
}
static inline FILE *numbered(int fd) { return reinterpret_cast<FILE *>(long(fd) + 1); }

extern "C" void *__lasm_stream(int fd);

namespace std {
static int flags_of(ios_base::openmode mode)
{
    const bool in = mode & ios_base::in, add = mode & ios_base::app, empty = mode & ios_base::trunc;
    const bool out = mode & ios_base::out || add;
    int flags = in && out ? O_RDWR : out ? O_WRONLY : O_RDONLY;
    if (!in && !out || empty && (add || !out))
        return -1;
    if (add)
        flags |= O_CREAT | O_APPEND;
    else if (out && (!in || empty))
        flags |= O_CREAT | O_TRUNC;
    if (mode & ios_base::openmode(_S_noreplace)) {
        if (!(flags & O_CREAT))
            return -1;
        flags |= O_EXCL;
    }
    return flags;
}
__basic_file<char>::__basic_file(__c_lock *) throw() : _M_cfile(0), _M_cfile_created(false) { }
__basic_file<char>::~__basic_file() { close(); }
__basic_file<char> *__basic_file<char>::open(const char *name, ios_base::openmode mode, int)
{
    const int flags = flags_of(mode);
    if (is_open() || flags < 0)
        return 0;
    const int fd = ::open(name, flags, 0666);
    if (fd < 0)
        return 0;
    _M_cfile = numbered(fd);
    _M_cfile_created = true;
    return this;
}
__basic_file<char> *__basic_file<char>::sys_open(int fd, ios_base::openmode mode) throw()
{
    if (is_open() || fd < 0 || flags_of(mode) < 0)
        return 0;
    _M_cfile = numbered(fd);
    _M_cfile_created = true;
    return this;
}
__basic_file<char> *__basic_file<char>::sys_open(__c_file *file, ios_base::openmode)
{
    if (is_open())
        return 0;
    _M_cfile = numbered(fileno(file));
    _M_cfile_created = false;
    return this;
}
__basic_file<char> *__basic_file<char>::close()
{
    if (!is_open())
        return 0;
    const int failed = _M_cfile_created ? ::close(fd()) : 0;
    _M_cfile = 0;
    return failed ? 0 : this;
}
bool __basic_file<char>::is_open() const throw() { return _M_cfile != 0; }
int __basic_file<char>::fd() throw() { return number(_M_cfile); }
__c_file *__basic_file<char>::file() throw() { return reinterpret_cast<__c_file *>(__lasm_stream(fd())); }

streamsize __basic_file<char>::xsputn(const char *from, streamsize n)
{
    streamsize done = 0;
    while (done < n) {
        const streamsize now = write(fd(), from + done, n - done);
        if (now <= 0)
            break;
        done += now;
    }
    return done;
}
streamsize __basic_file<char>::xsputn_2(const char *a, streamsize n, const char *b, streamsize m)
{
    const streamsize done = xsputn(a, n);
    return done < n ? done : done + xsputn(b, m);
}
streamsize __basic_file<char>::xsgetn(char *to, streamsize n) { return read(fd(), to, n); }
streamoff __basic_file<char>::seekoff(streamoff by, ios_base::seekdir from) throw()
{
    return by == off_t(by) ? lseek(fd(), by, from) : -1;
}
int __basic_file<char>::sync() { return 0; }
streamsize __basic_file<char>::showmanyc()
{
    const off_t at = lseek(fd(), 0, SEEK_CUR);
    if (at < 0)
        return 0;
    const off_t end = lseek(fd(), 0, SEEK_END);
    lseek(fd(), at, SEEK_SET);
    return max(end - at, off_t(0));
}

template class basic_filebuf<char>;
template class basic_filebuf<wchar_t>;
template class basic_ifstream<char>;
template class basic_ifstream<wchar_t>;
template class basic_ofstream<char>;
template class basic_ofstream<wchar_t>;
template class basic_fstream<char>;
template class basic_fstream<wchar_t>;
}
