#include "stream.h"

extern __thread int __lasm_errno;
_Noreturn void __chk_fail(void);
void *realloc(void *p, size_t n);
void free(void *p);
size_t strlen(const char *s);
int __lasm_openat(int folder, const char *path, int flags, int mode);
int rmdir(const char *path);
int fprintf(void *file, const char *format, ...);

enum { EBADF = 9, EINVAL = 22, EMFILE = 24, ESPIPE = 29, EPIPE = 32, ERANGE = 34 };
extern void (*__lasm_on_broken)(void);
enum { WRITES = 1, BOTH = 2, CREATE = 0x40, EXCLUSIVE = 0x80, EMPTY = 0x200, APPEND = 0x400, SHUTS = 0x80000 };
enum { AT_CWD = -100, EISDIR = 21 };

stream __lasm_streams[STREAMS];

INLINE long checked(long r)
{
    if (r < 0 && r > -4096) {
        __lasm_errno = -r;
        return -1;
    }
    return r;
}

long syscall(long n, ...)
{
    va_list args;
    long a[6];
    __builtin_va_start(args, n);
    for (int i = 0; i < 6; i++)
        a[i] = __builtin_va_arg(args, long);
    __builtin_va_end(args);
    return checked(call6(n, a[0], a[1], a[2], a[3], a[4], a[5]));
}

long read(int fd, void *to, size_t n) { return checked(call(SYS_READ, fd, (long)to, n)); }
long write(int fd, const void *from, size_t n)
{
    long done = call(SYS_WRITE, fd, (long)from, n);
    if (done == -EPIPE && __lasm_on_broken)
        __lasm_on_broken();
    return checked(done);
}
int fcntl(int fd, int command, ...)
{
    va_list args;
    __builtin_va_start(args, command);
    long with = __builtin_va_arg(args, long);
    __builtin_va_end(args);
    // F_GETLK, with 12 its 64-bit form: no other process ever holds a lock.
    if (command == 5 || (sizeof(long) == 4 && command == 12)) {
        *(short *)with = 2;
        return 0;
    }
    return checked(call(SYS_FCNTL, fd, command, with));
}
int fcntl64(int fd, int command, long with) { return fcntl(fd, command, with); }
#ifdef __arm__
int __fcntl_time64(int fd, int command, long with) { return fcntl(fd, command, with); }
#endif
int close(int fd) { return checked(call(SYS_CLOSE, fd, 0, 0)); }

int __lasm_openat(int folder, const char *path, int flags, int mode)
{
    return checked(call5(SYS_OPENAT, folder, (long)path, flags, mode, 0));
}
INLINE int mode_of(int flags, va_list args) { return flags & CREATE ? __builtin_va_arg(args, int) : 0; }
#define OPENS(name, folder, ...)                                      \
    int name(__VA_ARGS__, int flags, ...)                             \
    {                                                                 \
        va_list args;                                                 \
        __builtin_va_start(args, flags);                              \
        int fd = __lasm_openat(folder, path, flags, mode_of(flags, args)); \
        __builtin_va_end(args);                                       \
        return fd;                                                    \
    }
OPENS(open, AT_CWD, const char *path)
OPENS(openat, folder, int folder, const char *path)
OPENS(open64, AT_CWD, const char *path)
OPENS(openat64, folder, int folder, const char *path)
int creat(const char *path, int mode) { return __lasm_openat(AT_CWD, path, WRITES | CREATE | EMPTY, mode); }
int creat64(const char *path, int mode) { return creat(path, mode); }

long lseek(int fd, long offset, int whence)
{
#ifdef __riscv
    i64 at;
    long r = checked(call5(SYS_SEEK, fd, offset >> 31, offset, (long)&at, whence));
    return r < 0 ? r : (long)at;
#else
    return checked(call(SYS_SEEK, fd, offset, whence));
#endif
}

int unlink(const char *path) { return checked(call(SYS_UNLINKAT, AT_CWD, (long)path, 0)); }
int remove(const char *path)
{
    int r = unlink(path);
    return r < 0 && __lasm_errno == EISDIR ? rmdir(path) : r;
}
int rename(const char *from, const char *to)
{
    return checked(call5(SYS_RENAMEAT2, AT_CWD, (long)from, AT_CWD, (long)to, 0));
}

INLINE int flags_of(const char *mode)
{
    int kind = mode[0], more = 0, flags = 0;
    if (kind != 'r' && kind != 'w' && kind != 'a')
        return -1;
    while (*++mode && *mode != ',') {
        more |= *mode == '+';
        flags |= *mode == 'x' ? EXCLUSIVE : *mode == 'e' ? SHUTS : 0;
    }
    flags |= more ? BOTH : kind == 'r' ? 0 : WRITES;
    return flags | (kind == 'w' ? CREATE | EMPTY : kind == 'a' ? CREATE | APPEND : 0);
}

NOINLINE stream *__lasm_stream(int fd)
{
    stream *s = fd < 3 ? &__lasm_standard[fd] : &__lasm_streams[fd];
    s->fd = fd;
    return s;
}
INLINE stream *of(void *file) { return numbered(file) ? __lasm_stream(fd_of(file)) : file; }
INLINE stream *fresh(int fd)
{
    stream *s = __lasm_stream(fd);
    s->flags = s->count = 0;
    return s;
}

void *fdopen(int fd, const char *mode)
{
    if (fd < 0 || fd >= STREAMS || flags_of(mode) < 0) {
        __lasm_errno = EINVAL;
        return 0;
    }
    return fresh(fd);
}

void *fopen(const char *path, const char *mode)
{
    int flags = flags_of(mode);
    if (flags < 0) {
        __lasm_errno = EINVAL;
        return 0;
    }
    int fd = __lasm_openat(AT_CWD, path, flags, 0666);
    if (fd < 0)
        return 0;
    if (fd >= STREAMS) {
        close(fd);
        __lasm_errno = EMFILE;
        return 0;
    }
    if (flags & APPEND)
        lseek(fd, 0, 2);
    return fresh(fd);
}
void *fopen64(const char *path, const char *mode) { return fopen(path, mode); }

int fclose(void *file)
{
    const behind *other = numbered(file) ? 0 : ((stream *)file)->behind;
    if (!other)
        return close(fd_of(file));
    int bad = other->close ? other->close(other->with) : 0;
    free((void *)other);
    free(file);
    return bad;
}
int fileno(void *file)
{
    int fd = fd_of(file);
    if (fd < 0)
        __lasm_errno = EBADF;
    return fd;
}

__attribute__((noinline)) size_t __lasm_take(void *to, size_t n, void *file)
{
    stream *s = of(file);
    const behind *other = s->behind;
    size_t done = 0;
    while (done < n && s->count)
        ((u8 *)to)[done++] = s->back[--s->count];
    while (done < n) {
        char *at = (char *)to + done;
        long some = !other ? read(s->fd, at, n - done) : other->read ? other->read(other->with, at, n - done) : -1;
        if (some <= 0) {
            s->flags |= some ? FAILED : ENDED;
            break;
        }
        done += some;
    }
    return done;
}

size_t fread(void *to, size_t size, size_t n, void *file)
{
    size_t all;
    if (!size || __builtin_mul_overflow(size, n, &all))
        return 0;
    return __lasm_take(to, all, file) / size;
}
size_t __fread_chk(void *to, size_t room, size_t size, size_t n, void *file)
{
    size_t all;
    if (__builtin_mul_overflow(size, n, &all) || all > room)
        __chk_fail();
    return fread(to, size, n, file);
}

int fgetc(void *file)
{
    u8 c;
    return __lasm_take(&c, 1, file) ? c : -1;
}
int getc(void *file) { return fgetc(file); }
int _IO_getc(void *file) { return fgetc(file); }
int getchar(void) { return fgetc(stdin); }

int ungetc(int c, void *file)
{
    stream *s = of(file);
    if (c == -1 || s->count == BACK)
        return -1;
    s->back[s->count++] = c;
    s->flags &= ~ENDED;
    return (u8)c;
}

char *fgets(char *to, int room, void *file)
{
    int n = 0;
    if (room <= 0)
        return 0;
    while (n < room - 1) {
        int c = fgetc(file);
        if (c < 0)
            break;
        to[n++] = c;
        if (c == '\n')
            break;
    }
    if (!n && room > 1)
        return 0;
    to[n] = 0;
    return to;
}
char *__fgets_chk(char *to, size_t size, int room, void *file)
{
    if (room > 0 && (size_t)room > size)
        __chk_fail();
    return fgets(to, room, file);
}

long getdelim(char **to, size_t *room, int end, void *file)
{
    size_t n = 0;
    for (;;) {
        int c = fgetc(file);
        if (c < 0 && !n)
            return -1;
        if (!*to || n + 2 > *room) {
            size_t more = *to && *room >= 60 ? 2 * *room : 120;
            char *moved = realloc(*to, more);
            if (!moved)
                return -1;
            *to = moved;
            *room = more;
        }
        if (c >= 0)
            (*to)[n++] = c;
        if (c < 0 || c == end)
            break;
    }
    (*to)[n] = 0;
    return n;
}
long getline(char **to, size_t *room, void *file) { return getdelim(to, room, '\n', file); }

NOINLINE long __lasm_move(stream *s, long offset, int whence)
{
    const behind *other = s->behind;
    if (!other)
        return lseek(s->fd, offset, whence);
    i64 at = offset;
    if (!other->seek) {
        __lasm_errno = ESPIPE;
        return -1;
    }
    return other->seek(other->with, &at, whence) ? -1 : (long)at;
}
int fseek(void *file, long offset, int whence)
{
    stream *s = of(file);
    if (whence == 1)
        offset -= s->count;
    if (__lasm_move(s, offset, whence) < 0)
        return -1;
    s->count = 0;
    s->flags &= ~ENDED;
    return 0;
}
long ftell(void *file)
{
    stream *s = of(file);
    long at = __lasm_move(s, 0, 1);
    return at < 0 ? at : at - s->count;
}
int fseeko(void *file, long offset, int whence) { return fseek(file, offset, whence); }
long ftello(void *file) { return ftell(file); }
int fgetpos(void *file, long *at)
{
    *at = ftell(file);
    return *at < 0 ? -1 : 0;
}
int fsetpos(void *file, const long *at) { return fseek(file, *at, 0); }

i64 lseek64(int fd, i64 offset, int whence)
{
    if (offset != (long)offset) {
        __lasm_errno = EINVAL;
        return -1;
    }
    return lseek(fd, offset, whence);
}

#define MOVED(name, type, act, bytes)                    \
    long name(int fd, bytes at, size_t n, type offset)   \
    {                                                    \
        long before = lseek(fd, 0, 1);                   \
        if (before < 0 || lseek(fd, offset, 0) < 0)      \
            return -1;                                   \
        long done = act(fd, at, n);                      \
        lseek(fd, before, 0);                            \
        return done;                                     \
    }
MOVED(pread, long, read, void *)
MOVED(pwrite, long, write, const void *)
MOVED(pread64, i64, read, void *)
MOVED(pwrite64, i64, write, const void *)
int fseeko64(void *file, i64 offset, int whence)
{
    if (offset != (long)offset) {
        __lasm_errno = EINVAL;
        return -1;
    }
    return fseek(file, offset, whence);
}
i64 ftello64(void *file) { return ftell(file); }

int feof(void *file) { return of(file)->flags & ENDED ? 1 : 0; }
int ferror(void *file) { return of(file)->flags & FAILED ? 1 : 0; }
void clearerr(void *file) { of(file)->flags &= ~(ENDED | FAILED); }
void rewind(void *file)
{
    fseek(file, 0, 0);
    clearerr(file);
}

int setvbuf(void *file, char *to, int how, size_t size) { return 0; }
void setbuf(void *file, char *to) {}
void setlinebuf(void *file) {}

// By number; an empty one has no name.
const char __lasm_errors[] =
    "Success\0"
    "Operation not permitted\0"
    "No such file or directory\0"
    "No such process\0"
    "Interrupted system call\0"
    "Input/output error\0"
    "No such device or address\0"
    "Argument list too long\0"
    "Exec format error\0"
    "Bad file descriptor\0"
    "No child processes\0"
    "Resource temporarily unavailable\0"
    "Cannot allocate memory\0"
    "Permission denied\0"
    "Bad address\0"
    "Block device required\0"
    "Device or resource busy\0"
    "File exists\0"
    "Invalid cross-device link\0"
    "No such device\0"
    "Not a directory\0"
    "Is a directory\0"
    "Invalid argument\0"
    "Too many open files in system\0"
    "Too many open files\0"
    "Inappropriate ioctl for device\0"
    "Text file busy\0"
    "File too large\0"
    "No space left on device\0"
    "Illegal seek\0"
    "Read-only file system\0"
    "Too many links\0"
    "Broken pipe\0"
    "Numerical argument out of domain\0"
    "Numerical result out of range\0"
    "Resource deadlock avoided\0"
    "File name too long\0"
    "No locks available\0"
    "Function not implemented\0"
    "Directory not empty\0"
    "Too many levels of symbolic links\0"
    "\0"
    "No message of desired type\0"
    "Identifier removed\0"
    "Channel number out of range\0"
    "Level 2 not synchronized\0"
    "Level 3 halted\0"
    "Level 3 reset\0"
    "Link number out of range\0"
    "Protocol driver not attached\0"
    "No CSI structure available\0"
    "Level 2 halted\0"
    "Invalid exchange\0"
    "Invalid request descriptor\0"
    "Exchange full\0"
    "No anode\0"
    "Invalid request code\0"
    "Invalid slot\0"
    "\0"
    "Bad font file format\0"
    "Device not a stream\0"
    "No data available\0"
    "Timer expired\0"
    "Out of streams resources\0"
    "Machine is not on the network\0"
    "Package not installed\0"
    "Object is remote\0"
    "Link has been severed\0"
    "Advertise error\0"
    "Srmount error\0"
    "Communication error on send\0"
    "Protocol error\0"
    "Multihop attempted\0"
    "RFS specific error\0"
    "Bad message\0"
    "Value too large for defined data type\0"
    "Name not unique on network\0"
    "File descriptor in bad state\0"
    "Remote address changed\0"
    "Can not access a needed shared library\0"
    "Accessing a corrupted shared library\0"
    ".lib section in a.out corrupted\0"
    "Attempting to link in too many shared libraries\0"
    "Cannot exec a shared library directly\0"
    "Invalid or incomplete multibyte or wide character\0"
    "Interrupted system call should be restarted\0"
    "Streams pipe error\0"
    "Too many users\0"
    "Socket operation on non-socket\0"
    "Destination address required\0"
    "Message too long\0"
    "Protocol wrong type for socket\0"
    "Protocol not available\0"
    "Protocol not supported\0"
    "Socket type not supported\0"
    "Operation not supported\0"
    "Protocol family not supported\0"
    "Address family not supported by protocol\0"
    "Address already in use\0"
    "Cannot assign requested address\0"
    "Network is down\0"
    "Network is unreachable\0"
    "Network dropped connection on reset\0"
    "Software caused connection abort\0"
    "Connection reset by peer\0"
    "No buffer space available\0"
    "Transport endpoint is already connected\0"
    "Transport endpoint is not connected\0"
    "Cannot send after transport endpoint shutdown\0"
    "Too many references: cannot splice\0"
    "Connection timed out\0"
    "Connection refused\0"
    "Host is down\0"
    "No route to host\0"
    "Operation already in progress\0"
    "Operation now in progress\0"
    "Stale file handle\0"
    "Structure needs cleaning\0"
    "Not a XENIX named type file\0"
    "No XENIX semaphores available\0"
    "Is a named type file\0"
    "Remote I/O error\0"
    "Disk quota exceeded\0"
    "No medium found\0"
    "Wrong medium type\0"
    "Operation canceled\0"
    "Required key not available\0"
    "Key has expired\0"
    "Key has been revoked\0"
    "Key was rejected by service\0"
    "Owner died\0"
    "State not recoverable\0"
    "Operation not possible due to RF-kill\0"
    "Memory page has hardware error\0";
char __lasm_error_text[32];

int sprintf(char *to, const char *format, ...);

char *strerror(int n)
{
    const char *text = __lasm_errors;
    if ((unsigned)n < 134) {
        for (int i = 0; i < n; i++)
            text += strlen(text) + 1;
        if (*text)
            return (char *)text;
    }
    sprintf(__lasm_error_text, "Unknown error %d", n);
    return __lasm_error_text;
}

void perror(const char *s)
{
    char *why = strerror(__lasm_errno);
    s && *s ? fprintf(stderr, "%s: %s\n", s, why) : fprintf(stderr, "%s\n", why);
}
