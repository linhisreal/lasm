#include "base.h"

extern __thread int __lasm_errno;
void *malloc(size_t n);
void *realloc(void *p, size_t n);
void free(void *p);
void *memcpy(void *to, const void *from, size_t n);
size_t strlen(const char *s);
int close(int fd);
int fchdir(int fd);
void *fdopendir(int fd);
int closedir(void *folder);
typedef struct {
    u64 id;
    i64 next;
    unsigned short length;
    u8 kind;
    char name[256];
} entry;
entry *readdir64(void *folder);
int __lasm_openat(int folder, const char *path, int flags, int mode);
int fstatat(int folder, const char *path, void *to, int flags);
int fstatat64(int folder, const char *path, void *to, int flags);

enum { NOENT = 2, EACCES = 13, EINVAL = 22, LONGEST = 4096, NO_FOLLOW = 0x100, AT_CWD = -100, SHUTS = 0x80000 };
enum { PHYSICAL = 1, ONE_MOUNT = 2, MOVES = 4, DEPTH = 8, ACTIONS = 16 };
enum { FILE, FOLDER, NO_READ, NO_STATUS, LINK, FOLDER_DONE, DANGLES };
enum { STOP = 1, SKIP_TREE = 2, SKIP_REST = 3 };
#if defined(__x86_64__)
enum { MODE = 24 };
#else
enum { MODE = 16 };
#endif

typedef int look(int folder, const char *path, void *to, int flags);
typedef struct {
    int base, level;
} place;
typedef struct {
    look *look;
    void *act;
    int flags, old;
    // Where a relative path starts, and the folders seen, since links can lead back to one.
    int start;
    u64 *seen;
    size_t count;
    char path[LONGEST];
    __attribute__((aligned(8))) char status[256];
} walk;

typedef struct {
    u32 mask, block;
    u64 attributes;
    u32 links, user, group;
    unsigned short mode, unused;
    u64 id, rest[60];
} statx;
int __lasm_statx(int folder, const char *path, int flags, statx *to);

NOINLINE int __lasm_visit_tell(walk *w, int kind, int base, int level)
{
    static const u8 older[] = { FILE, FOLDER, NO_READ, NO_STATUS, FILE, FOLDER, NO_STATUS };
    if (w->old)
        return ((int (*)(const char *, void *, int))w->act)(w->path, w->status, older[kind]);
    place at = { base, level };
    return ((int (*)(const char *, void *, int, place *))w->act)(w->path, w->status, kind, &at);
}
INLINE int moved(walk *w, int size)
{
    // Into the folder that the first `size` bytes of the path name.
    if (!(w->flags & MOVES))
        return 0;
    if (fchdir(w->start) < 0)
        return -1;
    if (!size)
        return 0;
    int fd;
    char kept = w->path[size];
    w->path[size] = 0;
    fd = __lasm_openat(w->start, w->path, SHUTS, 0);
    w->path[size] = kept;
    int bad = fd < 0 ? -1 : fchdir(fd);
    if (fd >= 0)
        close(fd);
    return bad;
}
NOINLINE int __lasm_visit(walk *w, int base, int size, int level)
{
    int physical = w->flags & PHYSICAL, kind = FILE;
    if (w->look(w->start, w->path, w->status, physical ? NO_FOLLOW : 0) < 0) {
        if (__lasm_errno != EACCES && __lasm_errno != NOENT)
            return -1;
        int bad = __lasm_errno;
        if (!physical && !w->look(w->start, w->path, w->status, NO_FOLLOW) && *(u32 *)(w->status + MODE) >> 12 == 10)
            kind = DANGLES;
        else if (!level)
            return __lasm_errno = bad, -1;
        else
            kind = NO_STATUS;
    } else {
        u32 mode = *(u32 *)(w->status + MODE) >> 12;
        kind = mode == 4 ? FOLDER : mode == 10 ? LINK : FILE;
    }
    if (kind != FOLDER) {
        int answer = __lasm_visit_tell(w, kind, base, level);
        return w->flags & ACTIONS && answer == SKIP_TREE ? 0 : answer;
    }
    statx now;
    if (!physical) {
        __lasm_statx(w->start, w->path, 0, &now);
        for (size_t i = 0; i < w->count; i++)
            if (w->seen[i] == now.id)
                return 0;
        if (!(w->count + 1 & w->count)) {
            u64 *more = realloc(w->seen, 2 * (w->count + 1) * sizeof *more);
            if (!more)
                return -1;
            w->seen = more;
        }
        w->seen[w->count++] = now.id;
    }
    int fd = __lasm_openat(w->start, w->path, SHUTS, 0);
    void *folder = fd < 0 ? 0 : fdopendir(fd);
    if (!folder) {
        if (fd >= 0 || __lasm_errno != EACCES)
            return -1;
        return __lasm_visit_tell(w, NO_READ, base, level);
    }
    int answer = 0;
    if (!(w->flags & DEPTH)) {
        answer = __lasm_visit_tell(w, FOLDER, base, level);
        if (answer) {
            closedir(folder);
            return w->flags & ACTIONS && answer == SKIP_TREE ? 0 : answer;
        }
    }
    // The names are read at once, so that only one folder is open however deep they go.
    char *names = 0;
    size_t end = 0, room = 0;
    for (entry *e; (e = readdir64(folder));) {
        size_t n = strlen(e->name) + 1;
        if (e->name[0] == '.' && (!e->name[1] || e->name[1] == '.' && !e->name[2]))
            continue;
        if (end + n > room) {
            char *more = realloc(names, room = 2 * room + 512);
            if (!more) {
                closedir(folder);
                free(names);
                return -1;
            }
            names = more;
        }
        memcpy(names + end, e->name, n);
        end += n;
    }
    closedir(folder);
    int from = size;
    if (w->path[from - 1] != '/')
        w->path[from++] = '/';
    if (moved(w, size))
        answer = -1;
    for (size_t at = 0; at < end && !answer;) {
        size_t n = strlen(names + at);
        if (from + n >= LONGEST) {
            __lasm_errno = 36;
            answer = -1;
            break;
        }
        memcpy(w->path + from, names + at, n + 1);
        answer = __lasm_visit(w, from, from + n, level + 1);
        at += n + 1;
    }
    free(names);
    w->path[size] = 0;
    if (w->flags & ACTIONS && answer == SKIP_REST)
        answer = 0;
    if (!answer && w->flags & DEPTH) {
        w->look(w->start, w->path, w->status, physical ? NO_FOLLOW : 0);
        answer = __lasm_visit_tell(w, FOLDER_DONE, base, level);
    }
    // Glibc is still in the folder when it tells of the end of it.
    if (!answer && moved(w, base > 1 || !level && w->path[0] != '/' ? base - (base > 1) : base))
        answer = -1;
    return answer;
}
NOINLINE int __lasm_visit_from(const char *path, void *act, int most, int flags, look *look, int old)
{
    size_t size = strlen(path);
    if (!size) {
        __lasm_errno = NOENT;
        return -1;
    }
    if (flags & ~31) {
        __lasm_errno = EINVAL;
        return -1;
    }
    walk *w = malloc(sizeof *w);
    if (!w)
        return -1;
    while (size > 1 && path[size - 1] == '/')
        size--;
    if (size >= LONGEST) {
        free(w);
        __lasm_errno = 36;
        return -1;
    }
    memcpy(w->path, path, size);
    w->path[size] = 0;
    w->look = look;
    w->act = act;
    w->flags = flags;
    w->old = old;
    w->seen = 0;
    w->count = 0;
    w->start = flags & MOVES ? __lasm_openat(AT_CWD, ".", SHUTS, 0) : AT_CWD;
    int base = size;
    while (base && w->path[base - 1] != '/')
        base--;
    int answer = -1;
    if (!moved(w, base > 1 ? base - 1 : base))
        answer = __lasm_visit(w, base, size, 0);
    if (flags & ACTIONS && answer == SKIP_REST)
        answer = 0;
    int error = __lasm_errno;
    if (flags & MOVES) {
        fchdir(w->start);
        close(w->start);
    }
    free(w->seen);
    free(w);
    __lasm_errno = error;
    return answer;
}
#if defined(__arm__)
int __lasm_stat32(int folder, const char *path, void *to, int flags);
#define SHORT __lasm_stat32
#else
#define SHORT fstatat
#endif
int ftw(const char *path, void *act, int most) { return __lasm_visit_from(path, act, most, 0, SHORT, 1); }
int nftw(const char *path, void *act, int most, int flags) { return __lasm_visit_from(path, act, most, flags, SHORT, 0); }
int ftw64(const char *path, void *act, int most) { return __lasm_visit_from(path, act, most, 0, fstatat64, 1); }
int nftw64(const char *path, void *act, int most, int flags) { return __lasm_visit_from(path, act, most, flags, fstatat64, 0); }
#ifdef __arm__
int __ftw64_time64(const char *path, void *act, int most) { return __lasm_visit_from(path, act, most, 0, fstatat, 1); }
int __nftw64_time64(const char *path, void *act, int most, int flags) { return __lasm_visit_from(path, act, most, flags, fstatat, 0); }
#endif
