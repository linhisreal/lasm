#include "base.h"

long __lasm_checked(long r);
void *memset(void *to, int c, size_t n);

enum { AT_CWD = -100, NO_FOLLOW = 0x100, NOW = 0x3FFFFFFF, OMIT = 0x3FFFFFFE };
#if defined(__x86_64__)
enum { SYS_STAMP = 280, SYS_SPACE = 137, SYS_FSPACE = 138 };
#elif defined(__aarch64__)
enum { SYS_STAMP = 88, SYS_SPACE = 43, SYS_FSPACE = 44 };
#elif defined(__arm__)
enum { SYS_STAMP = 412, SYS_SPACE = 266, SYS_FSPACE = 267 };
#else
enum { SYS_STAMP = 412, SYS_SPACE = 43, SYS_FSPACE = 44 };
#endif

typedef struct {
    i64 seconds, nanoseconds;
} moment;
INLINE int stamp(int folder, const char *path, const moment *to, int flags)
{
    return __lasm_checked(call5(SYS_STAMP, folder, (long)path, (long)to, flags, 0));
}

// The same for each layout of the times.
#define STAMPS(TIME, TICKS, PAIR, utimensat, futimens, utimes, lutimes, futimes, utime)                  \
    typedef struct {                                                                                     \
        TIME sec;                                                                                        \
        long nsec;                                                                                       \
    } utimensat##_time;                                                                                  \
    typedef struct {                                                                                     \
        TIME sec;                                                                                        \
        TICKS usec;                                                                                      \
    } utimes##_time;                                                                                     \
    typedef struct {                                                                                     \
        PAIR read, written;                                                                              \
    } utime##_times;                                                                                     \
    int utimensat(int folder, const char *path, const utimensat##_time t[2], int flags)                  \
    {                                                                                                    \
        moment to[2];                                                                                    \
        for (int i = 0; t && i < 2; i++)                                                                 \
            to[i] = (moment) { t[i].sec, t[i].nsec };                                                    \
        return stamp(folder, path, t ? to : 0, flags);                                                   \
    }                                                                                                    \
    int futimens(int fd, const utimensat##_time t[2]) { return utimensat(fd, 0, t, 0); }                 \
    INLINE int utimes##_with(int folder, const char *path, const utimes##_time t[2], int flags)          \
    {                                                                                                    \
        moment to[2];                                                                                    \
        for (int i = 0; t && i < 2; i++)                                                                 \
            to[i] = (moment) { t[i].sec, (u64)t[i].usec < 1000000 ? t[i].usec * 1000 : -1 };             \
        return stamp(folder, path, t ? to : 0, flags);                                                   \
    }                                                                                                    \
    int utimes(const char *path, const utimes##_time t[2]) { return utimes##_with(AT_CWD, path, t, 0); } \
    int lutimes(const char *path, const utimes##_time t[2])                                              \
    {                                                                                                    \
        return utimes##_with(AT_CWD, path, t, NO_FOLLOW);                                                \
    }                                                                                                    \
    int futimes(int fd, const utimes##_time t[2]) { return utimes##_with(fd, 0, t, 0); }                 \
    int utime(const char *path, const utime##_times *t)                                                  \
    {                                                                                                    \
        moment to[2];                                                                                    \
        if (t)                                                                                           \
            to[0] = (moment) { t->read, 0 }, to[1] = (moment) { t->written, 0 };                         \
        return stamp(AT_CWD, path, t ? to : 0, 0);                                                       \
    }

#if defined(__arm__)
STAMPS(long, long, long, utimensat, futimens, utimes, lutimes, futimes, utime)
STAMPS(i64, i64, i64, __utimensat64, __futimens64, __utimes64, __lutimes64, __futimes64, __utime64)
#else
STAMPS(i64, i64, i64, utimensat, futimens, utimes, lutimes, futimes, utime)
#endif

typedef struct {
    long type, block;
    u64 blocks, unused, allowed, files, nodes;
    int volume[2];
    long name, part, flags, rest[4];
} space;
INLINE int measure(long number, long file, space *to)
{
#if __SIZEOF_LONG__ == 8
    return __lasm_checked(call(number, file, (long)to, 0));
#else
    // The size Linux knows, which leaves out the padding.
    return __lasm_checked(call(number, file, 84, (long)to));
#endif
}
#define SPACE(COUNT, statvfs, fstatvfs)                                                                   \
    typedef struct {                                                                                     \
        unsigned long block, part;                                                                       \
        COUNT blocks, unused, allowed, files, nodes, given;                                              \
        unsigned long volume;                                                                            \
        int pad[__SIZEOF_LONG__ == 4];                                                                   \
        unsigned long flags, name;                                                                       \
        int type, rest[5];                                                                               \
    } statvfs##_space;                                                                                   \
    INLINE int statvfs##_with(int bad, const space *from, statvfs##_space *to)                           \
    {                                                                                                    \
        if (bad)                                                                                         \
            return -1;                                                                                   \
        memset(to, 0, sizeof *to);                                                                       \
        to->block = from->block, to->part = from->part, to->blocks = from->blocks;                       \
        to->unused = from->unused, to->allowed = from->allowed, to->files = from->files;                 \
        to->nodes = to->given = from->nodes, to->name = from->name, to->type = from->type;               \
        return 0;                                                                                        \
    }                                                                                                    \
    int statvfs(const char *path, statvfs##_space *to)                                                   \
    {                                                                                                    \
        space from;                                                                                      \
        return statvfs##_with(measure(SYS_SPACE, (long)path, &from), &from, to);                         \
    }                                                                                                    \
    int fstatvfs(int fd, statvfs##_space *to)                                                            \
    {                                                                                                    \
        space from;                                                                                      \
        return statvfs##_with(measure(SYS_FSPACE, fd, &from), &from, to);                                \
    }
#if defined(__arm__)
SPACE(unsigned long, statvfs, fstatvfs)
#else
SPACE(u64, statvfs, fstatvfs)
#endif
SPACE(u64, statvfs64, fstatvfs64)
int statfs64(const char *path, space *to) { return measure(SYS_SPACE, (long)path, to); }
int fstatfs64(int fd, space *to) { return measure(SYS_FSPACE, fd, to); }
#if defined(__arm__)
typedef struct {
    long type, block;
    unsigned long blocks, unused, allowed, files, nodes;
    int volume[2];
    long name, part, flags, rest[4];
} short_space;
INLINE int shorten(int bad, const space *from, short_space *to)
{
    if (!bad)
        *to = (short_space) {
            .type = from->type, .block = from->block, .blocks = from->blocks, .unused = from->unused, .allowed = from->allowed,
            .files = from->files, .nodes = from->nodes, .name = from->name, .part = from->part,
        };
    return bad;
}
int statfs(const char *path, short_space *to)
{
    space from;
    return shorten(statfs64(path, &from), &from, to);
}
int fstatfs(int fd, short_space *to)
{
    space from;
    return shorten(fstatfs64(fd, &from), &from, to);
}
#else
int statfs(const char *path, space *to) { return statfs64(path, to); }
int fstatfs(int fd, space *to) { return fstatfs64(fd, to); }
#endif

int __lasm_stamp(const char *path, i64 seconds, long nanoseconds)
{
    moment to[2] = { { 0, OMIT }, { seconds, nanoseconds } };
    return stamp(AT_CWD, path, to, 0);
}
int __lasm_space(const char *path, u64 to[3])
{
    space from;
    const int bad = measure(SYS_SPACE, (long)path, &from);
    to[0] = from.blocks * from.part;
    to[1] = from.unused * from.part;
    to[2] = from.allowed * from.part;
    return bad;
}
int truncate64(const char *path, i64 size);
long __lasm_resize(const char *path, i64 size) { return truncate64(path, size); }
