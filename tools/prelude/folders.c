#include "base.h"

extern __thread int __lasm_errno;
void *malloc(size_t n);
void *realloc(void *p, size_t n);
void free(void *p);
void *memcpy(void *to, const void *from, size_t n);
size_t strlen(const char *s);
int strcmp(const char *a, const char *b);
void qsort(void *base, size_t n, size_t size, int (*order)(const void *, const void *));
int close(int fd);
int unlink(const char *path);
long lseek(int fd, long offset, int whence);
void *fdopen(int fd, const char *mode);
int __lasm_openat(int folder, const char *path, int flags, int mode);
long __lasm_checked(long r);
_Noreturn void __chk_fail(void);

enum { ENOENT = 2, ENOTDIR = 20, ENAMETOOLONG = 36, ELOOP = 40, ENOTTY = 25, EINVAL = 22, ENOMEM = 12, EEXIST = 17, ERANGE = 34 };
enum { AT_CWD = -100, REMOVE_FOLDER = 0x200, EMPTY_PATH = 0x1000, NO_FOLLOW = 0x100 };
enum { BOTH = 2, CREATE = 0x40, EXCLUSIVE = 0x80 };
#if defined(__arm__) || defined(__aarch64__)
enum { FOLDER = 0x4000 };
#else
enum { FOLDER = 0x10000 };
#endif

long __lasm_checked(long r)
{
    if (r < 0 && r > -4096) {
        __lasm_errno = -r;
        return -1;
    }
    return r;
}

int mkdirat(int folder, const char *path, unsigned mode)
{
    return __lasm_checked(call(SYS_MKDIRAT, folder, (long)path, mode));
}
int mkdir(const char *path, unsigned mode) { return mkdirat(AT_CWD, path, mode); }
int unlinkat(int folder, const char *path, int flags)
{
    return __lasm_checked(call(SYS_UNLINKAT, folder, (long)path, flags));
}
int rmdir(const char *path) { return unlinkat(AT_CWD, path, REMOVE_FOLDER); }
int renameat(int a, const char *from, int b, const char *to)
{
    return __lasm_checked(call5(SYS_RENAMEAT2, a, (long)from, b, (long)to, 0));
}
int chdir(const char *path) { return __lasm_checked(call(SYS_CHDIR, (long)path, 0, 0)); }
int fchdir(int fd) { return __lasm_checked(call(SYS_FCHDIR, fd, 0, 0)); }

char *getcwd(char *to, size_t size)
{
    char *own = 0;
    if (!to) {
        size = size ? size : 4096;
        to = own = malloc(size);
        if (!to)
            return 0;
    } else if (!size) {
        __lasm_errno = EINVAL;
        return 0;
    }
    if (__lasm_checked(call(SYS_GETCWD, (long)to, size, 0)) < 0) {
        free(own);
        return 0;
    }
    return own ? realloc(own, strlen(own) + 1) : to;
}

int faccessat(int folder, const char *path, int wanted, int flags)
{
    return __lasm_checked(call(SYS_ACCESSAT, folder, (long)path, wanted));
}
int access(const char *path, int wanted) { return faccessat(AT_CWD, path, wanted, 0); }

int linkat(int a, const char *from, int b, const char *to, int flags)
{
    return __lasm_checked(call5(SYS_LINKAT, a, (long)from, b, (long)to, flags));
}
int link(const char *from, const char *to) { return linkat(AT_CWD, from, AT_CWD, to, 0); }
int symlinkat(const char *target, int folder, const char *path)
{
    return __lasm_checked(call(SYS_SYMLINKAT, (long)target, folder, (long)path));
}
int symlink(const char *target, const char *path) { return symlinkat(target, AT_CWD, path); }
long readlinkat(int folder, const char *path, char *to, size_t size)
{
    return __lasm_checked(call5(SYS_READLINKAT, folder, (long)path, (long)to, size, 0));
}
long readlink(const char *path, char *to, size_t size) { return readlinkat(AT_CWD, path, to, size); }
long __readlink_chk(const char *path, char *to, size_t size, size_t room)
{
    if (size > room)
        __chk_fail();
    return readlink(path, to, size);
}
long __readlinkat_chk(int folder, const char *path, char *to, size_t size, size_t room)
{
    if (size > room)
        __chk_fail();
    return readlinkat(folder, path, to, size);
}

enum { LONGEST = 4096, MOST_LINKS = 40 };

char *realpath(const char *path, char *to)
{
    // What is left of the path stands at the end of `rest`, so that a link's own path fits before it.
    char made[LONGEST], rest[LONGEST], link[LONGEST];
    size_t used = 0, at, length;
    int links = 0;
    if (!path || !*path) {
        __lasm_errno = path ? ENOENT : EINVAL;
        return 0;
    }
    length = strlen(path);
    if (length >= LONGEST)
        goto too_long;
    at = LONGEST - 1 - length;
    memcpy(rest + at, path, length + 1);
    if (*path != '/') {
        if (!getcwd(made, LONGEST))
            return 0;
        used = strlen(made);
        used = used == 1 ? 0 : used;
    }
    while (rest[at]) {
        size_t n = 0, before = used;
        long size;
        while (rest[at] == '/')
            at++;
        while (rest[at + n] && rest[at + n] != '/')
            n++;
        if (n == 2 && rest[at] == '.' && rest[at + 1] == '.') {
            while (used && made[--used] != '/')
                ;
        } else if (n && !(n == 1 && rest[at] == '.')) {
            if (used + n + 2 > LONGEST)
                goto too_long;
            made[used++] = '/';
            memcpy(made + used, rest + at, n);
            used += n;
            made[used] = 0;
            size = readlink(made, link, LONGEST);
            if (size >= 0) {
                if (++links > MOST_LINKS) {
                    __lasm_errno = ELOOP;
                    return 0;
                }
                at += n;
                if ((size_t)size > at)
                    goto too_long;
                at -= size;
                memcpy(rest + at, link, size);
                used = *link == '/' ? 0 : before;
                continue;
            }
            if (__lasm_errno != EINVAL)
                return 0;
        }
        at += n;
        if (rest[at] == '/' && used) {
            if (used + 3 > LONGEST)
                goto too_long;
            made[used] = '/';
            made[used + 1] = '.';
            made[used + 2] = 0;
            if (access(made, 0) < 0)
                return 0;
        }
    }
    if (!used)
        made[used++] = '/';
    made[used] = 0;
    if (!to && !(to = malloc(used + 1)))
        return 0;
    return memcpy(to, made, used + 1);
too_long:
    __lasm_errno = ENAMETOOLONG;
    return 0;
}
char *canonicalize_file_name(const char *path) { return realpath(path, 0); }
char *__realpath_chk(const char *path, char *to, size_t room)
{
    if (room < LONGEST)
        __chk_fail();
    return realpath(path, to);
}
int fchmodat(int folder, const char *path, unsigned mode, int flags)
{
    return __lasm_checked(call(SYS_CHMODAT, folder, (long)path, mode));
}
int chmod(const char *path, unsigned mode) { return fchmodat(AT_CWD, path, mode, 0); }
int fchmod(int fd, unsigned mode) { return __lasm_checked(call(SYS_FCHMOD, fd, mode, 0)); }
unsigned umask(unsigned mode) { return call(SYS_UMASK, mode, 0, 0); }

int truncate(const char *path, long size)
{
    return __lasm_checked(call(SYS_TRUNCATE, (long)path, size, size >> 31));
}
int ftruncate(int fd, long size) { return __lasm_checked(call(SYS_FTRUNCATE, fd, size, size >> 31)); }
int truncate64(const char *path, i64 size)
{
    return truncate(path, size == (long)size ? (long)size : -1);
}
int ftruncate64(int fd, i64 size) { return ftruncate(fd, size == (long)size ? (long)size : -1); }

int dup(int fd) { return __lasm_checked(call(SYS_DUP, fd, 0, 0)); }
int dup3(int fd, int to, int flags) { return __lasm_checked(call(SYS_DUP3, fd, to, flags)); }
int dup2(int fd, int to)
{
    if (fd != to)
        return dup3(fd, to, 0);
    fd = dup(fd);
    if (fd < 0)
        return -1;
    close(fd);
    return to;
}

typedef struct {
    i64 seconds;
    u32 nanoseconds, unused;
} time;
typedef struct {
    u32 mask, block;
    u64 attributes;
    u32 links, user, group;
    unsigned short mode, unused;
    u64 id, size, blocks, known;
    time read, born, changed, written;
    u32 major, minor, rest[30];
} statx;

// `struct stat` with 64-bit numbers. x86-64 has its own order.
typedef struct {
    u64 device, id;
#if defined(__x86_64__)
    u64 links;
    u32 mode, user, group, unused;
    u64 special;
#else
    u32 mode, links, user, group;
    u64 special;
#if defined(__aarch64__)
    u64 unused;
#endif
#endif
    i64 size, block, blocks;
    struct {
        i64 seconds, nanoseconds;
    } read, written, changed;
#if defined(__x86_64__)
    i64 rest[3];
#else
    int rest[__SIZEOF_LONG__ == 8 ? 2 : 0];
#endif
} status;

__attribute__((noinline)) int __lasm_statx(int folder, const char *path, int flags, statx *to)
{
    return __lasm_checked(call5(SYS_STATX, folder, (long)path, flags, 0x7FF, (long)to));
}

int fstatat(int folder, const char *path, status *to, int flags)
{
    statx from;
    if (__lasm_statx(folder, path, flags, &from) < 0)
        return -1;
    *to = (status){
        .device = 1, .id = from.id, .links = from.links, .mode = from.mode, .user = from.user,
        .group = from.group, .size = from.size, .block = from.block, .blocks = from.blocks,
        .special = from.major << 8 | from.minor,
    };
    to->read.seconds = from.read.seconds;
    to->read.nanoseconds = from.read.nanoseconds;
    to->written.seconds = from.written.seconds;
    to->written.nanoseconds = from.written.nanoseconds;
    to->changed.seconds = from.changed.seconds;
    to->changed.nanoseconds = from.changed.nanoseconds;
    return 0;
}

#if defined(__arm__)
int __fstatat64_time64(int folder, const char *path, status *to, int flags)
{
    // 32-bit ARM has three layouts. Newer glibc uses the one above, under names of their own.
    return fstatat(folder, path, to, flags);
}
int __stat64_time64(const char *path, status *to) { return fstatat(AT_CWD, path, to, 0); }
int __lstat64_time64(const char *path, status *to) { return fstatat(AT_CWD, path, to, NO_FOLLOW); }
int __fstat64_time64(int fd, status *to) { return fstatat(fd, "", to, EMPTY_PATH); }

typedef struct {
    u64 device;
    u32 unused, id, mode, links, user, group;
    u64 special;
    u32 pad, size, block, blocks;
    struct {
        u32 seconds, nanoseconds;
    } read, written, changed;
    u32 rest[2];
} status32;
typedef struct {
    u64 device;
    u32 unused, short_id, mode, links, user, group;
    u64 special, pad;
    i64 size;
    u32 block, more;
    u64 blocks;
    struct {
        u32 seconds, nanoseconds;
    } read, written, changed;
    u64 id;
} status64;
#define SHORT(name, type, also)                                                                 \
    int name(int folder, const char *path, type *to, int flags)                                 \
    {                                                                                           \
        statx from;                                                                             \
        if (__lasm_statx(folder, path, flags, &from) < 0)                                       \
            return -1;                                                                          \
        *to = (type){                                                                           \
            .device = 1, .id = from.id, .links = from.links, .mode = from.mode,                 \
            .user = from.user, .group = from.group, .size = from.size, .block = from.block,     \
            .blocks = from.blocks, .special = from.major << 8 | from.minor,                     \
            .read = { from.read.seconds, from.read.nanoseconds },                               \
            .written = { from.written.seconds, from.written.nanoseconds },                      \
            .changed = { from.changed.seconds, from.changed.nanoseconds },                      \
        };                                                                                      \
        also;                                                                                   \
        return 0;                                                                               \
    }
SHORT(__lasm_stat32, status32, )
SHORT(fstatat64, status64, to->short_id = from.id)
int stat(const char *path, status32 *to) { return __lasm_stat32(AT_CWD, path, to, 0); }
int lstat(const char *path, status32 *to) { return __lasm_stat32(AT_CWD, path, to, NO_FOLLOW); }
int fstat(int fd, status32 *to) { return __lasm_stat32(fd, "", to, EMPTY_PATH); }
int __xstat(int version, const char *path, status32 *to) { return stat(path, to); }
int __lxstat(int version, const char *path, status32 *to) { return lstat(path, to); }
int __fxstat(int version, int fd, status32 *to) { return fstat(fd, to); }
#define WIDE status64
#else
int fstatat64(int folder, const char *path, status *to, int flags) { return fstatat(folder, path, to, flags); }
int stat(const char *path, status *to) { return fstatat(AT_CWD, path, to, 0); }
int lstat(const char *path, status *to) { return fstatat(AT_CWD, path, to, NO_FOLLOW); }
int fstat(int fd, status *to) { return fstatat(fd, "", to, EMPTY_PATH); }
int __xstat(int version, const char *path, status *to) { return stat(path, to); }
int __lxstat(int version, const char *path, status *to) { return lstat(path, to); }
int __fxstat(int version, int fd, status *to) { return fstat(fd, to); }
#define WIDE status
#endif
int stat64(const char *path, WIDE *to) { return fstatat64(AT_CWD, path, to, 0); }
int lstat64(const char *path, WIDE *to) { return fstatat64(AT_CWD, path, to, NO_FOLLOW); }
int fstat64(int fd, WIDE *to) { return fstatat64(fd, "", to, EMPTY_PATH); }

enum { TTY = 136 };
int isatty(int fd)
{
    statx from;
    if (__lasm_statx(fd, "", EMPTY_PATH, &from) < 0)
        return 0;
    if (from.major == TTY)
        return 1;
    __lasm_errno = ENOTTY;
    return 0;
}

typedef struct {
    u64 id;
    i64 next;
    unsigned short length;
    u8 kind;
    char name[256];
} entry;
#if defined(__arm__)
typedef struct {
    u32 id, next;
    unsigned short length;
    u8 kind;
    char name[256];
} short_entry;
#endif
typedef struct {
    int fd;
    int at, end;
    long told;
    __attribute__((aligned(8))) char room[2048];
#if defined(__arm__)
    short_entry shorter;
#endif
} folder;

void *fdopendir(int fd)
{
    folder *f = malloc(sizeof *f);
    if (!f)
        return 0;
    f->fd = fd;
    f->at = f->end = f->told = 0;
    return f;
}
void *opendir(const char *path)
{
    int fd = __lasm_openat(AT_CWD, path, FOLDER, 0);
    if (fd < 0)
        return 0;
    void *f = fdopendir(fd);
    if (!f)
        close(fd);
    return f;
}
int closedir(folder *f)
{
    int fd = f->fd;
    free(f);
    return close(fd);
}
int dirfd(folder *f) { return f->fd; }

entry *readdir64(folder *f)
{
    if (f->at >= f->end) {
        f->at = 0;
        f->end = __lasm_checked(call(SYS_GETDENTS, f->fd, (long)f->room, sizeof f->room));
        if (f->end <= 0)
            return 0;
    }
    entry *e = (entry *)(f->room + f->at);
    f->at += e->length;
    f->told = e->next;
    return e;
}
#if defined(__arm__)
void *readdir(folder *f)
{
    entry *e = readdir64(f);
    if (!e)
        return 0;
    f->shorter.id = e->id;
    f->shorter.next = e->next;
    f->shorter.length = sizeof f->shorter;
    f->shorter.kind = e->kind;
    memcpy(f->shorter.name, e->name, strlen(e->name) + 1);
    return &f->shorter;
}
#else
entry *readdir(folder *f) { return readdir64(f); }
#endif
long telldir(folder *f) { return f->told; }
void seekdir(folder *f, long to)
{
    lseek(f->fd, to, 0);
    f->told = to;
    f->at = f->end = 0;
}
void rewinddir(folder *f) { seekdir(f, 0); }

int alphasort64(const entry **a, const entry **b) { return strcmp((*a)->name, (*b)->name); }
int scandir64(const char *path, entry ***to, int (*keep)(const entry *), int (*order)(const entry **, const entry **))
{
    folder *f = opendir(path);
    entry **all = 0, *e;
    int n = 0, room = 0;
    if (!f)
        return -1;
    while ((e = readdir64(f))) {
        if (keep && !keep(e))
            continue;
        if (n == room)
            all = realloc(all, (room = room ? 2 * room : 16) * sizeof *all);
        all[n] = malloc(e->length);
        memcpy(all[n++], e, e->length);
    }
    closedir(f);
    if (order)
        qsort(all, n, sizeof *all, (void *)order);
    *to = all;
    return n;
}
#if !defined(__arm__)
int alphasort(const entry **a, const entry **b) { return alphasort64(a, b); }
int scandir(const char *path, entry ***to, int (*keep)(const entry *), int (*order)(const entry **, const entry **))
{
    return scandir64(path, to, keep, order);
}
#else
int alphasort(const short_entry **a, const short_entry **b) { return strcmp((*a)->name, (*b)->name); }
int scandir(const char *path, short_entry ***to, int (*keep)(const short_entry *), int (*order)(const short_entry **, const short_entry **))
{
    folder *f = opendir(path);
    short_entry **all = 0, *e;
    int n = 0, room = 0;
    if (!f)
        return -1;
    while ((e = readdir(f))) {
        if (keep && !keep(e))
            continue;
        if (n == room)
            all = realloc(all, (room = room ? 2 * room : 16) * sizeof *all);
        all[n] = malloc(sizeof *e);
        memcpy(all[n++], e, sizeof *e);
    }
    closedir(f);
    if (order)
        qsort(all, n, sizeof *all, (void *)order);
    *to = all;
    return n;
}
#endif

u32 __lasm_name_seed;
__attribute__((noinline)) char *__lasm_unique(char *name, int after)
{
    long n = strlen(name) - after;
    char *x = name + n - 6;
    if (after < 0 || n < 6)
        return 0;
    for (int i = 0; i < 6; i++)
        if (x[i] != 'X')
            return 0;
    return x;
}
__attribute__((noinline)) void __lasm_letters(char *x)
{
    u32 n = __lasm_name_seed = __lasm_name_seed * 1664525 + 1013904223;
    for (int i = 0; i < 6; i++, n /= 26)
        x[i] = 'a' + n % 26;
}
int mkostemps(char *name, int after, int flags)
{
    char *x = __lasm_unique(name, after);
    if (!x) {
        __lasm_errno = EINVAL;
        return -1;
    }
    for (;;) {
        __lasm_letters(x);
        int fd = __lasm_openat(AT_CWD, name, flags | BOTH | CREATE | EXCLUSIVE, 0600);
        if (fd >= 0 || __lasm_errno != EEXIST)
            return fd;
    }
}
int mkstemps(char *name, int after) { return mkostemps(name, after, 0); }
int mkostemp(char *name, int flags) { return mkostemps(name, 0, flags); }
int mkstemp(char *name) { return mkostemps(name, 0, 0); }
int mkstemp64(char *name) { return mkostemps(name, 0, 0); }
char *mkdtemp(char *name)
{
    char *x = __lasm_unique(name, 0);
    if (!x) {
        __lasm_errno = EINVAL;
        return 0;
    }
    for (;;) {
        __lasm_letters(x);
        if (mkdir(name, 0700) == 0)
            return name;
        if (__lasm_errno != EEXIST)
            return 0;
    }
}
char __lasm_temporary[20];
char *tmpnam(char *to)
{
    to = to ? to : __lasm_temporary;
    do {
        memcpy(to, "/tmp/fileXXXXXX", 16);
        __lasm_letters(to + 9);
    } while (access(to, 0) == 0);
    return to;
}
void *tmpfile(void)
{
    char name[] = "/tmp/fileXXXXXX";
    int fd = mkstemp(name);
    if (fd < 0)
        return 0;
    unlink(name);
    return fdopen(fd, "w+");
}
void *tmpfile64(void) { return tmpfile(); }
