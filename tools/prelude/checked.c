#include "base.h"

typedef __WCHAR_TYPE__ wchar;
_Noreturn void __chk_fail(void);
size_t strlen(const char *s);
void *memset(void *d, int c, size_t n);
size_t __ctype_get_mb_cur_max(void);
size_t wcslen(const wchar *s);
size_t wcsnlen(const wchar *s, size_t n);

wchar *wcsncpy(wchar *d, const wchar *s, size_t n);
wchar *wmemcpy(wchar *d, const wchar *s, size_t n);

wchar *wcpncpy(wchar *d, const wchar *s, size_t n)
{
    wcsncpy(d, s, n);
    return d + wcsnlen(s, n);
}
wchar *wmempcpy(wchar *d, const wchar *s, size_t n) { return wmemcpy(d, s, n) + n; }
size_t wcslcpy(wchar *d, const wchar *s, size_t size)
{
    size_t n = wcslen(s);
    if (size) {
        size_t fits = n < size ? n : size - 1;
        wmemcpy(d, s, fits);
        d[fits] = 0;
    }
    return n;
}
size_t wcslcat(wchar *d, const wchar *s, size_t size)
{
    size_t before = wcsnlen(d, size);
    return before + wcslcpy(d + before, s, size - before);
}
void explicit_bzero(void *d, size_t n)
{
    memset(d, 0, n);
    // The bytes count as read, so the writes stay.
    __asm__ volatile("" : : "r"(d) : "memory");
}
char *fgets(char *to, int room, void *file);
wchar *fgetws(wchar *to, int room, void *file);
size_t fread(void *to, size_t size, size_t n, void *file);
char *fgets_unlocked(char *to, int room, void *file) { return fgets(to, room, file); }
wchar *fgetws_unlocked(wchar *to, int room, void *file) { return fgetws(to, room, file); }
size_t fread_unlocked(void *to, size_t size, size_t n, void *file) { return fread(to, size, n, file); }

// Room is counted in the characters that the call writes.
#define CHECKED(type, name, wanted, passed, ...)   \
    type name(__VA_ARGS__);                        \
    type __##name##_chk(__VA_ARGS__, size_t room)  \
    {                                              \
        if ((size_t)(wanted) > room)               \
            __chk_fail();                          \
        return name passed;                        \
    }
CHECKED(void *, mempcpy, n, (d, s, n), void *d, const void *s, size_t n)
CHECKED(char *, stpncpy, n, (d, s, n), char *d, const char *s, size_t n)
CHECKED(size_t, strlcpy, n, (d, s, n), char *d, const char *s, size_t n)
CHECKED(size_t, strlcat, n, (d, s, n), char *d, const char *s, size_t n)
CHECKED(void, explicit_bzero, n, (d, n), void *d, size_t n)
CHECKED(wchar *, wmemcpy, n, (d, s, n), wchar *d, const wchar *s, size_t n)
CHECKED(wchar *, wmemmove, n, (d, s, n), wchar *d, const wchar *s, size_t n)
CHECKED(wchar *, wmempcpy, n, (d, s, n), wchar *d, const wchar *s, size_t n)
CHECKED(wchar *, wmemset, n, (d, c, n), wchar *d, wchar c, size_t n)
CHECKED(wchar *, wcscpy, wcslen(s) + 1, (d, s), wchar *d, const wchar *s)
CHECKED(wchar *, wcpcpy, wcslen(s) + 1, (d, s), wchar *d, const wchar *s)
CHECKED(wchar *, wcsncpy, n, (d, s, n), wchar *d, const wchar *s, size_t n)
CHECKED(wchar *, wcpncpy, n, (d, s, n), wchar *d, const wchar *s, size_t n)
CHECKED(wchar *, wcscat, wcslen(d) + wcslen(s) + 1, (d, s), wchar *d, const wchar *s)
CHECKED(wchar *, wcsncat, wcslen(d) + wcsnlen(s, n) + 1, (d, s, n), wchar *d, const wchar *s, size_t n)
CHECKED(size_t, wcslcpy, n, (d, s, n), wchar *d, const wchar *s, size_t n)
CHECKED(size_t, wcslcat, n, (d, s, n), wchar *d, const wchar *s, size_t n)
CHECKED(size_t, wcrtomb, __ctype_get_mb_cur_max(), (d, c, state), char *d, wchar c, void *state)
CHECKED(int, wctomb, __ctype_get_mb_cur_max(), (d, c), char *d, wchar c)
CHECKED(char *, getcwd, n, (d, n), char *d, size_t n)
CHECKED(long, read, n, (file, d, n), int file, void *d, size_t n)
CHECKED(size_t, mbsrtowcs, d ? n : 0, (d, s, n, state), wchar *d, const char **s, size_t n, void *state)
CHECKED(size_t, mbsnrtowcs, d ? n : 0, (d, s, most, n, state), wchar *d, const char **s, size_t most, size_t n, void *state)
CHECKED(size_t, wcsrtombs, d ? n : 0, (d, s, n, state), char *d, const wchar **s, size_t n, void *state)
CHECKED(size_t, wcsnrtombs, d ? n : 0, (d, s, most, n, state), char *d, const wchar **s, size_t most, size_t n, void *state)

#define ROOM_FIRST(type, name, kind)                                   \
    type name(kind *d, int n, void *file);                             \
    type __##name##_chk(kind *d, size_t room, int n, void *file)       \
    {                                                                  \
        if (n > 0 && (size_t)n > room)                                 \
            __chk_fail();                                              \
        return name(d, n, file);                                       \
    }
ROOM_FIRST(char *, fgets_unlocked, char)
ROOM_FIRST(wchar *, fgetws, wchar)
ROOM_FIRST(wchar *, fgetws_unlocked, wchar)
size_t __fread_unlocked_chk(void *to, size_t room, size_t size, size_t n, void *file)
{
    size_t all;
    if (__builtin_mul_overflow(size, n, &all) || all > room)
        __chk_fail();
    return fread(to, size, n, file);
}
int vfwprintf(void *file, const wchar *format, va_list args);
int vswprintf(wchar *to, size_t size, const wchar *format, va_list args);
int vwprintf(const wchar *format, va_list args);
int __vfwprintf_chk(void *file, int level, const wchar *format, va_list args) { return vfwprintf(file, format, args); }
int __vwprintf_chk(int level, const wchar *format, va_list args) { return vwprintf(format, args); }
int __vswprintf_chk(wchar *to, size_t size, int level, size_t room, const wchar *format, va_list args)
{
    if (size > room)
        __chk_fail();
    return vswprintf(to, size, format, args);
}
long __fdelt_chk(long file)
{
    if ((unsigned long)file >= 1024)
        __chk_fail();
    return file / (8 * sizeof(long));
}

CHECKED(long, pread, n, (fd, d, n, at), int fd, void *d, size_t n, long at)
CHECKED(long, pread64, n, (fd, d, n, at), int fd, void *d, size_t n, i64 at)
int open(const char *path, int flags, ...);
int openat(int folder, const char *path, int flags, ...);
int __open_2(const char *path, int flags) { return open(path, flags); }
int __open64_2(const char *path, int flags) { return open(path, flags); }
int __openat_2(int folder, const char *path, int flags) { return openat(folder, path, flags); }
int __openat64_2(int folder, const char *path, int flags) { return openat(folder, path, flags); }
