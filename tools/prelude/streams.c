#include "stream.h"

extern __thread int __lasm_errno;
void *malloc(size_t n);
void *realloc(void *p, size_t n);
void free(void *p);
void *memcpy(void *to, const void *from, size_t n);
void *memset(void *to, int c, size_t n);
size_t strnlen(const char *s, size_t n);
int fgetc(void *file);
int ungetc(int c, void *file);
int fputc(int c, void *file);
int fputs(const char *s, void *file);
size_t fread(void *to, size_t size, size_t n, void *file);
size_t fwrite(const void *from, size_t size, size_t n, void *file);
int feof(void *file);
int ferror(void *file);
void clearerr(void *file);
int fileno(void *file);
long getdelim(char **to, size_t *room, int end, void *file);
int fcntl(int fd, int command, ...);
int close(int fd);
int dup3(int from, int to, int flags);
void *fopen(const char *path, const char *mode);

typedef __WINT_TYPE__ wint;
typedef __WCHAR_TYPE__ wchar;
wint fgetwc(void *file);
wint fputwc(wchar c, void *file);
int fputws(const wchar *s, void *file);

enum { EINVAL = 22, ENOMEM = 12, ENOSPC = 28, SET_SHUTS = 2, SHUTS = 0x80000 };

void flockfile(void *file)
{
    // Threads take turns, and a call for a stream is never cut in two.
}
void funlockfile(void *file) {}
int ftrylockfile(void *file) { return 0; }

int __uflow(void *file) { return fgetc(file); }
int __underflow(void *file) { return ungetc(fgetc(file), file); }
int __overflow(void *file, int c) { return fputc(c, file); }
wint __wuflow(void *file) { return fgetwc(file); }
wint __woverflow(void *file, wint c) { return fputwc(c, file); }
int getc_unlocked(void *file) { return fgetc(file); }
int fgetc_unlocked(void *file) { return fgetc(file); }
int getchar_unlocked(void) { return fgetc(stdin); }
int putc_unlocked(int c, void *file) { return fputc(c, file); }
int _IO_putc(int c, void *file) { return fputc(c, file); }
int fputc_unlocked(int c, void *file) { return fputc(c, file); }
int putchar_unlocked(int c) { return fputc(c, stdout); }
int fputs_unlocked(const char *s, void *file) { return fputs(s, file); }
size_t fwrite_unlocked(const void *from, size_t size, size_t n, void *file) { return fwrite(from, size, n, file); }
int feof_unlocked(void *file) { return feof(file); }
int ferror_unlocked(void *file) { return ferror(file); }
void clearerr_unlocked(void *file) { clearerr(file); }
int fileno_unlocked(void *file) { return fileno(file); }
int fflush_unlocked(void *file) { return 0; }
int fcloseall(void) { return 0; }
wint getwc_unlocked(void *file) { return fgetwc(file); }
wint fgetwc_unlocked(void *file) { return fgetwc(file); }
wint getwchar_unlocked(void) { return fgetwc(stdin); }
wint putwc_unlocked(wchar c, void *file) { return fputwc(c, file); }
wint fputwc_unlocked(wchar c, void *file) { return fputwc(c, file); }
wint putwchar_unlocked(wchar c) { return fputwc(c, stdout); }
int fputws_unlocked(const wchar *s, void *file) { return fputws(s, file); }
long __getdelim(char **to, size_t *room, int end, void *file) { return getdelim(to, room, end, file); }
void setbuffer(void *file, char *to, size_t size) {}
int getw(void *file)
{
    int word;
    return fread(&word, sizeof word, 1, file) ? word : -1;
}
int putw(int word, void *file) { return fwrite(&word, sizeof word, 1, file) ? 0 : -1; }

size_t __fbufsize(void *file)
{
    // Nothing is ever held back.
    return 0;
}
size_t __fpending(void *file) { return 0; }
int __flbf(void *file) { return 0; }
void __fpurge(void *file) { clearerr(file); }
void _flushlbf(void) {}
int __fsetlocking(void *file, int how) { return how ? how : 2; }

void *freopen(const char *path, const char *mode, void *file)
{
    int fd = fileno(file);
    if (fd < 0)
        return 0;
    if (!path) {
        clearerr(file);
        return file;
    }
    stream *opened = fopen(path, mode);
    if (!opened) {
        int why = __lasm_errno;
        close(fd);
        __lasm_errno = why;
        return 0;
    }
    if (opened->fd != fd) {
        // The one it takes the place of is closed by that.
        int from = opened->fd, bad = dup3(from, fd, fcntl(from, 1) & 1 ? SHUTS : 0) < 0;
        close(from);
        if (bad)
            return 0;
    }
    stream *s = numbered(file) ? opened : file;
    s->flags = s->count = 0;
    return s;
}
void *freopen64(const char *path, const char *mode, void *file) { return freopen(path, mode, file); }

typedef struct {
    long (*read)(void *with, char *to, size_t n);
    long (*write)(void *with, const char *from, size_t n);
    int (*seek)(void *with, i64 *at, int whence);
    int (*close)(void *with);
} calls;
void *fopencookie(void *with, const char *mode, calls to)
{
    stream *s = malloc(sizeof *s);
    behind *other = malloc(sizeof *other);
    if (!s || !other) {
        free(s);
        free(other);
        return 0;
    }
    memset(s, 0, sizeof *s);
    s->fd = -1;
    s->behind = other;
    *other = (behind) { with, to.read, to.write, to.seek, to.close };
    return s;
}

// A stream over memory: the program's own for `fmemopen`, one that grows for `open_memstream`.
typedef struct {
    char *text;
    size_t size, room, at;
    int own, appends;
    // Where the program wants to see a growing one, and the bytes of a character.
    char **shown;
    size_t *count;
    int unit;
} memory;
static long __lasm_memory_read(void *with, char *to, size_t n)
{
    memory *m = with;
    size_t left = m->at < m->size ? m->size - m->at : 0;
    n = n < left ? n : left;
    memcpy(to, m->text + m->at, n);
    m->at += n;
    return n;
}
static long __lasm_memory_write(void *with, const char *from, size_t n)
{
    memory *m = with;
    if (m->appends)
        m->at = m->size;
    size_t left = m->at < m->room ? m->room - m->at : 0;
    if (n > left) {
        n = left;
        if (!n) {
            __lasm_errno = ENOSPC;
            return 0;
        }
    }
    memcpy(m->text + m->at, from, n);
    m->at += n;
    if (m->at > m->size) {
        m->size = m->at;
        if (m->size < m->room)
            m->text[m->size] = 0;
    }
    return n;
}
static int __lasm_memory_seek(void *with, i64 *at, int whence)
{
    memory *m = with;
    i64 to = *at + (whence == 1 ? m->at : whence == 2 ? m->size : 0);
    if (to < 0 || to > 0x7FFFFFFF || !m->shown && to > m->room) {
        __lasm_errno = EINVAL;
        return -1;
    }
    *at = m->at = to;
    return 0;
}
static int __lasm_memory_close(void *with)
{
    memory *m = with;
    if (m->own)
        free(m->text);
    free(m);
    return 0;
}
void *fmemopen(void *text, size_t size, const char *mode)
{
    int more = mode[1] == '+' || mode[1] && mode[2] == '+', kind = mode[0];
    if (kind != 'r' && kind != 'w' && kind != 'a')
        return __lasm_errno = EINVAL, (void *)0;
    memory *m = malloc(sizeof *m);
    char *own = text ? text : malloc(size + 1);
    if (!m || !own)
        return 0;
    size_t have = text ? kind == 'w' ? 0 : strnlen(text, size) : 0;
    if (kind == 'r' && text)
        have = size;
    *m = (memory) { own, have, size, kind == 'a' ? have : 0, !text, kind == 'a' };
    if (kind == 'w' && size)
        *own = 0;
    calls to = { kind == 'r' || more ? __lasm_memory_read : 0, kind != 'r' || more ? __lasm_memory_write : 0,
        __lasm_memory_seek, __lasm_memory_close };
    return fopencookie(m, mode, to);
}

NOINLINE int __lasm_show(memory *m, size_t need)
{
    if (need + sizeof(wchar) > m->room) {
        size_t room = need + need / 2 + 64;
        char *text = realloc(m->text, room);
        if (!text)
            return __lasm_errno = ENOMEM, 0;
        memset(text + m->room, 0, room - m->room);
        m->text = text;
        m->room = room;
    }
    if (need > m->size)
        m->size = need;
    size_t shown = m->at < m->size ? m->at : m->size;
    memset(m->text + m->size, 0, m->unit);
    *m->shown = m->text;
    *m->count = shown / m->unit;
    return 1;
}
static long __lasm_growing_write(void *with, const char *from, size_t n)
{
    memory *m = with;
    size_t at = m->at, wide = 0;
    if (m->unit == 1) {
        if (at + n > m->size && !__lasm_show(m, at + n))
            return 0;
        memcpy(m->text + at, from, n);
        m->at = at + n;
    } else {
        // Text comes as UTF-8, whole characters at a time.
        for (size_t i = 0; i < n; i++)
            wide += ((u8)from[i] & 0xC0) != 0x80;
        if (at + 4 * wide > m->size && !__lasm_show(m, at + 4 * wide))
            return 0;
        u32 *to = (u32 *)(m->text + at);
        for (size_t i = 0; i < n;) {
            u32 c = (u8)from[i++];
            for (c &= c < 0x80 ? 0x7F : c < 0xE0 ? 0x1F : c < 0xF0 ? 15 : 7; i < n && ((u8)from[i] & 0xC0) == 0x80; i++)
                c = c << 6 | (u8)from[i] & 0x3F;
            *to++ = c;
        }
        m->at = at + 4 * wide;
    }
    return __lasm_show(m, m->at) ? n : 0;
}
static int __lasm_growing_seek(void *with, i64 *at, int whence)
{
    memory *m = with;
    i64 by = *at * m->unit;
    if (__lasm_memory_seek(m, &by, whence))
        return -1;
    *at = by / m->unit;
    __lasm_show(m, m->size);
    return 0;
}
static int __lasm_growing_close(void *with)
{
    // The text is the program's from here on, and ends where it was last written.
    memory *m = with;
    if (m->at < m->size)
        memset(m->text + m->at, 0, m->unit);
    free(m);
    return 0;
}
static void *__lasm_growing(char **text, size_t *size, int unit)
{
    memory *m = malloc(sizeof *m);
    if (!m)
        return 0;
    *m = (memory) { .shown = text, .count = size, .unit = unit };
    if (!__lasm_show(m, 0))
        return 0;
    return fopencookie(m, "w", (calls) { 0, __lasm_growing_write, __lasm_growing_seek, __lasm_growing_close });
}
void *open_memstream(char **text, size_t *size) { return __lasm_growing(text, size, 1); }
void *open_wmemstream(wchar **text, size_t *size) { return __lasm_growing((char **)text, size, sizeof(wchar)); }
