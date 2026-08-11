#include "base.h"

extern int __lasm_errno;
_Noreturn void __chk_fail(void);
void *realloc(void *p, size_t n);
size_t strlen(const char *s);
int __lasm_openat(int folder, const char *path, int flags, int mode);
int rmdir(const char *path);
int fprintf(void *file, const char *format, ...);

enum { EBADF = 9, EINVAL = 22, EMFILE = 24, ERANGE = 34 };
enum { WRITES = 1, BOTH = 2, CREATE = 0x40, EXCLUSIVE = 0x80, EMPTY = 0x200, APPEND = 0x400 };
enum { AT_CWD = -100, STREAMS = 64, BACK = 8, EISDIR = 21 };
enum { ENDED = 1, FAILED = 2 };

// By file descriptor: the characters put back, and how reading ended.
typedef struct {
    u8 back[BACK];
    short count;
    short state;
} stream;
stream __lasm_streams[STREAMS];
// The files a write failed on, a bit each.
extern u64 __lasm_unwritten;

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
long write(int fd, const void *from, size_t n) { return checked(call(SYS_WRITE, fd, (long)from, n)); }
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

INLINE int number(void *file) { return (int)(long)file; }

INLINE int flags_of(const char *mode)
{
    int kind = mode[0], more = 0, flags = 0;
    if (kind != 'r' && kind != 'w' && kind != 'a')
        return -1;
    while (*++mode && *mode != ',') {
        more |= *mode == '+';
        flags |= *mode == 'x' ? EXCLUSIVE : 0;
    }
    flags |= more ? BOTH : kind == 'r' ? 0 : WRITES;
    return flags | (kind == 'w' ? CREATE | EMPTY : kind == 'a' ? CREATE | APPEND : 0);
}

INLINE void forget(int fd)
{
    __lasm_streams[fd].count = __lasm_streams[fd].state = 0;
    __lasm_unwritten &= ~(1ULL << fd);
}

void *fdopen(int fd, const char *mode)
{
    if (fd < 0 || fd >= STREAMS || flags_of(mode) < 0) {
        __lasm_errno = EINVAL;
        return 0;
    }
    forget(fd);
    return (void *)(long)fd;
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
    forget(fd);
    return (void *)(long)fd;
}
void *fopen64(const char *path, const char *mode) { return fopen(path, mode); }

int fclose(void *file) { return close(number(file)); }
int fileno(void *file) { return number(file); }

__attribute__((noinline)) size_t __lasm_take(void *to, size_t n, void *file)
{
    int fd = number(file);
    stream *s = &__lasm_streams[fd];
    size_t done = 0;
    while (done < n && s->count)
        ((u8 *)to)[done++] = s->back[--s->count];
    while (done < n) {
        long some = read(fd, (char *)to + done, n - done);
        if (some <= 0) {
            s->state |= some ? FAILED : ENDED;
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
int getchar(void) { return fgetc(0); }

int ungetc(int c, void *file)
{
    stream *s = &__lasm_streams[number(file)];
    if (c == -1 || s->count == BACK)
        return -1;
    s->back[s->count++] = c;
    s->state &= ~ENDED;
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

int fseek(void *file, long offset, int whence)
{
    stream *s = &__lasm_streams[number(file)];
    if (whence == 1)
        offset -= s->count;
    if (lseek(number(file), offset, whence) < 0)
        return -1;
    s->count = 0;
    s->state &= ~ENDED;
    return 0;
}
long ftell(void *file)
{
    long at = lseek(number(file), 0, 1);
    return at < 0 ? at : at - __lasm_streams[number(file)].count;
}
int fseeko(void *file, long offset, int whence) { return fseek(file, offset, whence); }
long ftello(void *file) { return ftell(file); }
int fgetpos(void *file, long *at)
{
    *at = ftell(file);
    return *at < 0 ? -1 : 0;
}
int fsetpos(void *file, const long *at) { return fseek(file, *at, 0); }

#ifndef __riscv
i64 lseek64(int fd, i64 offset, int whence)
{
    if (offset != (long)offset) {
        __lasm_errno = EINVAL;
        return -1;
    }
    return lseek(fd, offset, whence);
}
int fseeko64(void *file, i64 offset, int whence)
{
    if (offset != (long)offset) {
        __lasm_errno = EINVAL;
        return -1;
    }
    return fseek(file, offset, whence);
}
i64 ftello64(void *file) { return ftell(file); }
#endif

int feof(void *file) { return __lasm_streams[number(file)].state & ENDED; }
int ferror(void *file)
{
    return __lasm_streams[number(file)].state & FAILED || __lasm_unwritten >> number(file) & 1;
}
void clearerr(void *file)
{
    __lasm_streams[number(file)].state = 0;
    __lasm_unwritten &= ~(1ULL << number(file));
}
void rewind(void *file)
{
    fseek(file, 0, 0);
    clearerr(file);
}

int setvbuf(void *file, char *to, int how, size_t size) { return 0; }
void setbuf(void *file, char *to) {}
void setlinebuf(void *file) {}

const struct {
    u8 number;
    char text[52];
} __lasm_errors[] = {
    { 0, "Success" },
    { 1, "Operation not permitted" },
    { 2, "No such file or directory" },
    { 5, "Input/output error" },
    { 9, "Bad file descriptor" },
    { 11, "Resource temporarily unavailable" },
    { 12, "Cannot allocate memory" },
    { 13, "Permission denied" },
    { 14, "Bad address" },
    { 16, "Device or resource busy" },
    { 17, "File exists" },
    { 20, "Not a directory" },
    { 21, "Is a directory" },
    { 22, "Invalid argument" },
    { 24, "Too many open files" },
    { 27, "File too large" },
    { 28, "No space left on device" },
    { 29, "Illegal seek" },
    { 30, "Read-only file system" },
    { 32, "Broken pipe" },
    { 33, "Numerical argument out of domain" },
    { 34, "Numerical result out of range" },
    { 39, "Directory not empty" },
    { 75, "Value too large for defined data type" },
    { 84, "Invalid or incomplete multibyte or wide character" },
};
char __lasm_error_text[32];

int sprintf(char *to, const char *format, ...);

char *strerror(int n)
{
    for (int i = 0; i < sizeof __lasm_errors / sizeof *__lasm_errors; i++)
        if (__lasm_errors[i].number == n)
            return (char *)__lasm_errors[i].text;
    sprintf(__lasm_error_text, "Unknown error %d", n);
    return __lasm_error_text;
}

void perror(const char *s)
{
    char *why = strerror(__lasm_errno);
    s && *s ? fprintf((void *)2, "%s: %s\n", s, why) : fprintf((void *)2, "%s\n", why);
}
