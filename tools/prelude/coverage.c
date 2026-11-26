#include "base.h"

int open(const char *path, int flags, ...);
int close(int fd);
long read(int fd, void *to, size_t n);
long write(int fd, const void *from, size_t n);
long lseek(int fd, long offset, int whence);
int mkdir(const char *path, unsigned mode);
int atexit(void (*f)(void));
void *malloc(size_t n);
void free(void *p);
void *memset(void *d, int c, size_t n);
int fprintf(void *file, const char *format, ...);

enum { READ_WRITE = 2, MAKE = 0100 };
enum { DATA = 0x67636461, FUNCTION = 0x01000000, COUNTERS = 0x01A10000, OLD_SUMMARY = 0xA3000000, SUMMARY = 0xA1000000 };

static struct {
    int fd, used, words, at, version;
    // What the file held before, to add the new counts to.
    u32 *old;
    u32 waiting[256];
} __lasm_counts;

__attribute__((noinline)) void __lasm_flush_counts(void)
{
    write(__lasm_counts.fd, __lasm_counts.waiting, 4 * __lasm_counts.used);
    __lasm_counts.used = 0;
}
__attribute__((noinline)) u32 __lasm_put_count(u32 word)
{
    if (__lasm_counts.used == 256)
        __lasm_flush_counts();
    __lasm_counts.waiting[__lasm_counts.used++] = word;
    int at = __lasm_counts.at++;
    return at < __lasm_counts.words ? __lasm_counts.old[at] : 0;
}

INLINE int major(u32 version)
{
    int first = version >> 24;
    return first >= 'A' ? (first - 'A') * 10 + (version >> 16 & 0xFF) - '0' : first - '0';
}

__attribute__((noinline)) int __lasm_open_counts(const char *path, const u32 *head, int words)
{
    int fd = open(path, READ_WRITE | MAKE, 0666);
    if (fd < 0) {
        int n = 1;
        while (path[n])
            n++;
        char folder[n + 1];
        for (int i = 0; i <= n; i++) {
            folder[i] = 0;
            if (i && path[i] == '/')
                mkdir(folder, 0755);
            folder[i] = path[i];
        }
        fd = open(path, READ_WRITE | MAKE, 0666);
    }
    if (fd < 0) {
        fprintf((void *)2, "profiling:%s:Cannot open\n", path);
        return 0;
    }
    __lasm_counts.fd = fd;
    __lasm_counts.used = __lasm_counts.at = __lasm_counts.words = 0;
    __lasm_counts.version = major(head[1]);
    long size = lseek(fd, 0, 2);
    lseek(fd, 0, 0);
    u32 *old = __lasm_counts.old = size > 0 ? malloc(size) : 0;
    if (old && read(fd, old, size) == size && size >= 4 * words) {
        __lasm_counts.words = size / 4;
        // Counts of another build aren't added to.
        for (int i = 0; i < words; i++)
            if (old[i] != head[i])
                __lasm_counts.words = 0;
    }
    lseek(fd, 0, 0);
    for (int i = 0; i < words; i++)
        __lasm_put_count(head[i]);
    return 1;
}
__attribute__((noinline)) void __lasm_close_counts(void)
{
    __lasm_flush_counts();
    close(__lasm_counts.fd);
    free(__lasm_counts.old);
}

INLINE u32 length_of(u32 words) { return __lasm_counts.version >= 12 ? 4 * words : words; }

__attribute__((noinline)) void __lasm_write_counts(int kind, u32 count, const u64 *values, int merges_bits)
{
    u32 *old = __lasm_counts.old, at = __lasm_counts.at, words = __lasm_counts.words, length = length_of(2 * count);
    int had = at + 2 <= words && old[at] == COUNTERS + (kind << 17), full = had && old[at + 1] == length && at + 2 + 2 * count <= words;
    if (had && !full && old[at + 1] != -length)
        words = __lasm_counts.words = 0;
    const u64 *before = full ? (const u64 *)&old[at + 2] : 0;
    int any = 0;
    for (u32 i = 0; i < count; i++)
        any |= values[i] || full && (old[at + 2 + 2 * i] | old[at + 3 + 2 * i]);
    int now = full ? at + 2 + 2 * count : at + 2;
    // A row of nothing but zeros is only its length, below zero.
    int bare = !any && __lasm_counts.version >= 10;
    __lasm_put_count(COUNTERS + (kind << 17));
    __lasm_put_count(bare ? -length : length);
    for (u32 i = 0; i < count && !bare; i++) {
        u64 was = full ? old[at + 2 + 2 * i] | (u64)old[at + 3 + 2 * i] << 32 : 0;
        u64 sum = merges_bits ? values[i] | was : values[i] + was;
        __lasm_put_count(sum);
        __lasm_put_count(sum >> 32);
    }
    __lasm_counts.at = now;
}

typedef void merge(i64 *values, u32 count);
typedef struct {
    u32 count;
    u64 *values;
} counters;
typedef struct {
    const void *owner;
    u32 name, lines, shape;
    counters kinds[];
} function;
typedef struct unit {
    u32 version;
    struct unit *next;
    u32 stamp;
    u32 rest[];
} unit;
typedef struct {
    const char *path;
    merge *merges[];
} parts;
static unit *__lasm_units;
static int __lasm_dumped, __lasm_run_counted, __lasm_writers_counted;

void __gcov_merge_add(i64 *values, u32 count) { }
void __gcov_merge_ior(i64 *values, u32 count) { }

INLINE const parts *parts_of(const unit *u)
{
    // GCC 12 put a checksum before the path.
    unsigned long at = (unsigned long)&u->rest[major(u->version) >= 12];
    return (const parts *)(at + sizeof(long) - 1 & -sizeof(long));
}
INLINE int kinds_of(const unit *u)
{
    int version = major(u->version);
    return version >= 15 ? 10 : version == 14 ? 9 : 8;
}
void __gcov_init(unit *u)
{
    u->next = __lasm_units;
    __lasm_units = u;
}

typedef struct {
    u32 count;
    const function **all;
} functions;
INLINE functions functions_of(const unit *u) { return *(const functions *)&parts_of(u)->merges[kinds_of(u)]; }

typedef struct writer {
    struct writer *next;
    void (*write)(void), (*reset)(void);
} writer;
static writer *__lasm_writers;

__attribute__((noinline)) void __lasm_write_all(void)
{
    for (writer *w = __lasm_writers; w; w = w->next)
        w->write();
    if (__lasm_writers)
        __lasm_writers_counted = 1;
}

void __gcov_dump(void)
{
    __lasm_write_all();
    if (__lasm_dumped)
        return;
    __lasm_dumped = 1;
    u64 most = 0;
    for (const unit *u = __lasm_units; u; u = u->next) {
        functions f = functions_of(u);
        for (u32 i = 0; i < f.count; i++)
            if (parts_of(u)->merges[0] && f.all[i] && f.all[i]->owner == u)
                for (u32 k = 0; k < f.all[i]->kinds[0].count; k++)
                    most = f.all[i]->kinds[0].values[k] > most ? f.all[i]->kinds[0].values[k] : most;
    }
    for (const unit *u = __lasm_units; u; u = u->next) {
        const parts *p = parts_of(u);
        functions f = functions_of(u);
        const u32 head[] = { DATA, u->version, u->stamp, u->rest[0] };
        if (!__lasm_open_counts(p->path, head, major(u->version) >= 12 ? 4 : 3))
            continue;
        __lasm_put_count(SUMMARY);
        __lasm_put_count(length_of(2));
        int at = __lasm_counts.at;
        const u32 *old = __lasm_counts.words >= at + 2 ? __lasm_counts.old + at : 0;
        // A program is one run however often it writes.
        int first = !__lasm_run_counted;
        __lasm_put_count((old ? old[0] : 0) + first);
        __lasm_put_count((old ? old[1] : 0) + (first ? most : 0));
        for (u32 i = 0; i < f.count; i++) {
            const function *one = f.all[i];
            int ours = one && one->owner == u;
            __lasm_put_count(FUNCTION);
            __lasm_put_count(ours ? length_of(3) : 0);
            if (!ours)
                continue;
            __lasm_put_count(one->name);
            __lasm_put_count(one->lines);
            __lasm_put_count(one->shape);
            const counters *c = one->kinds;
            for (int kind = 0; kind < kinds_of(u); kind++)
                if (p->merges[kind]) {
                    __lasm_write_counts(kind, c->count, c->values, p->merges[kind] == __gcov_merge_ior);
                    c++;
                }
        }
        __lasm_put_count(0);
        __lasm_close_counts();
    }
    if (__lasm_units)
        __lasm_run_counted = 1;
}
void __gcov_exit(void) { __gcov_dump(); }
void __gcov_reset(void)
{
    for (writer *w = __lasm_writers; w; w = w->next)
        w->reset();
    __lasm_dumped = 0;
    for (const unit *u = __lasm_units; u; u = u->next) {
        functions f = functions_of(u);
        for (u32 i = 0; i < f.count; i++) {
            const function *one = f.all[i];
            if (!one || one->owner != u)
                continue;
            const counters *c = one->kinds;
            for (int kind = 0; kind < kinds_of(u); kind++)
                if (parts_of(u)->merges[kind]) {
                    memset(c->values, 0, 8 * c->count);
                    c++;
                }
        }
    }
}
void __gcov_flush(void)
{
    __gcov_dump();
    __gcov_reset();
}

void llvm_gcov_init(void (*write)(void), void (*reset)(void))
{
    writer *w = malloc(sizeof *w);
    if (!w)
        return;
    if (!__lasm_writers)
        atexit(__lasm_write_all);
    *w = (writer) { __lasm_writers, write, reset };
    __lasm_writers = w;
}
void llvm_gcda_start_file(const char *path, u32 version, u32 checksum)
{
    const u32 head[] = { DATA, version, checksum };
    __lasm_counts.fd = -1;
    __lasm_open_counts(path, head, 3);
}
void llvm_gcda_emit_function(u32 name, u32 lines, u32 shape)
{
    __lasm_put_count(FUNCTION);
    __lasm_put_count(length_of(3));
    __lasm_put_count(name);
    __lasm_put_count(lines);
    __lasm_put_count(shape);
}
void llvm_gcda_emit_arcs(u32 count, u64 *values) { __lasm_write_counts(0, count, values, 0); }
void llvm_gcda_summary_info(void)
{
    int recent = __lasm_counts.version >= 9, words = recent ? 2 : 3;
    __lasm_put_count(recent ? SUMMARY : OLD_SUMMARY);
    __lasm_put_count(length_of(words));
    if (!recent) {
        __lasm_put_count(0);
        __lasm_put_count(0);
    }
    int at = __lasm_counts.at;
    __lasm_put_count((at < __lasm_counts.words ? __lasm_counts.old[at] : 0) + !__lasm_writers_counted);
    if (recent)
        __lasm_put_count(0);
}
void llvm_gcda_end_file(void)
{
    __lasm_put_count(0);
    __lasm_close_counts();
}
