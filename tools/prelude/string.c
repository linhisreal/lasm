#include "base.h"

size_t strlen(const char *s);
void *memcpy(void *d, const void *s, size_t n);
void *memmove(void *d, const void *s, size_t n);
void *memset(void *d, int c, size_t n);
void *malloc(size_t n);
_Noreturn void __chk_fail(void);
size_t strnlen(const char *s, size_t n);

int strcmp(const char *a, const char *b)
{
    while (*a && *a == *b)
        a++, b++;
    return (u8)*a - (u8)*b;
}

int strncmp(const char *a, const char *b, size_t n)
{
    for (; n && *a && *a == *b; n--)
        a++, b++;
    return n ? (u8)*a - (u8)*b : 0;
}

INLINE int own_i(void)
{
    // Turkish has an I without a dot, so its capital i isn't the ASCII one.
    return __lasm_alphabet == 1;
}
INLINE int lower(int c) { return c >= 'A' && c <= 'Z' && !(c == 'I' && own_i()) ? c + 32 : c; }

int strncasecmp(const char *a, const char *b, size_t n)
{
    for (; n; n--, a++, b++) {
        int x = lower((u8)*a), y = lower((u8)*b);
        if (x != y || !x)
            return x - y;
    }
    return 0;
}

int strcasecmp(const char *a, const char *b) { return strncasecmp(a, b, ~(size_t)0); }

char *stpcpy(char *d, const char *s)
{
    while ((*d = *s))
        d++, s++;
    return d;
}

char *strcpy(char *d, const char *s)
{
    stpcpy(d, s);
    return d;
}

char *stpncpy(char *d, const char *s, size_t n)
{
    size_t have = strnlen(s, n);
    memcpy(d, s, have);
    memset(d + have, 0, n - have);
    return d + have;
}

char *strncpy(char *d, const char *s, size_t n)
{
    stpncpy(d, s, n);
    return d;
}

char *strcat(char *d, const char *s)
{
    stpcpy(d + strlen(d), s);
    return d;
}

char *strncat(char *d, const char *s, size_t n)
{
    char *end = d + strlen(d);
    size_t have = strnlen(s, n);
    memcpy(end, s, have);
    end[have] = 0;
    return d;
}

void *memchr(const void *s, int c, size_t n)
{
    for (const u8 *p = s; n; n--, p++)
        if (*p == (u8)c)
            return (void *)p;
    return 0;
}

void *memrchr(const void *s, int c, size_t n)
{
    const u8 *p = s;
    while (n--)
        if (p[n] == (u8)c)
            return (void *)(p + n);
    return 0;
}

void *rawmemchr(const void *s, int c)
{
    const u8 *p = s;
    while (*p != (u8)c)
        p++;
    return (void *)p;
}

void *mempcpy(void *d, const void *s, size_t n) { return (char *)memcpy(d, s, n) + n; }

int bcmp(const void *a, const void *b, size_t n)
{
    const u8 *p = a, *q = b;
    for (; n; n--)
        if (*p++ != *q++)
            return 1;
    return 0;
}

void bzero(void *d, size_t n) { memset(d, 0, n); }
void bcopy(const void *s, void *d, size_t n) { memmove(d, s, n); }

size_t strnlen(const char *s, size_t n)
{
    size_t i = 0;
    while (i < n && s[i])
        i++;
    return i;
}

char *strchrnul(const char *s, int c)
{
    while (*s && *s != (char)c)
        s++;
    return (char *)s;
}

char *strchr(const char *s, int c)
{
    s = strchrnul(s, c);
    return *s == (char)c ? (char *)s : 0;
}

char *strrchr(const char *s, int c) { return memrchr(s, c, strlen(s) + 1); }

void *memmem(const void *s, size_t n, const void *find, size_t size)
{
    const u8 *p = s, *q = find;
    if (!size)
        return (void *)p;
    for (; n >= size; n--, p++) {
        size_t i = 0;
        while (p[i] == q[i])
            if (++i == size)
                return (void *)p;
    }
    return 0;
}

char *strstr(const char *s, const char *find) { return memmem(s, strlen(s), find, strlen(find)); }

size_t strspn(const char *s, const char *set)
{
    size_t i = 0;
    while (s[i] && strchr(set, s[i]))
        i++;
    return i;
}

size_t strcspn(const char *s, const char *set)
{
    size_t i = 0;
    while (s[i] && !strchr(set, s[i]))
        i++;
    return i;
}

char *strpbrk(const char *s, const char *set)
{
    s += strcspn(s, set);
    return *s ? (char *)s : 0;
}

char *strtok_r(char *s, const char *set, char **rest)
{
    if (!s)
        s = *rest;
    s += strspn(s, set);
    char *end = s + strcspn(s, set);
    *rest = *end ? end + 1 : end;
    *end = 0;
    return end == s ? 0 : s;
}

char *__lasm_token;
char *strtok(char *s, const char *set) { return strtok_r(s, set, &__lasm_token); }

char *strsep(char **at, const char *set)
{
    char *s = *at;
    if (!s)
        return 0;
    char *end = s + strcspn(s, set);
    *at = *end ? end + 1 : 0;
    *end = 0;
    return s;
}

char *strndup(const char *s, size_t n)
{
    n = strnlen(s, n);
    char *d = malloc(n + 1);
    if (d) {
        memcpy(d, s, n);
        d[n] = 0;
    }
    return d;
}

char *strdup(const char *s) { return strndup(s, ~(size_t)0); }

INLINE void room(size_t n, size_t size)
{
    if (n > size)
        __chk_fail();
}

char *__stpcpy_chk(char *d, const char *s, size_t size)
{
    room(strlen(s) + 1, size);
    return stpcpy(d, s);
}

char *__strcpy_chk(char *d, const char *s, size_t size)
{
    room(strlen(s) + 1, size);
    return strcpy(d, s);
}

char *__strncpy_chk(char *d, const char *s, size_t n, size_t size)
{
    room(n, size);
    return strncpy(d, s, n);
}

char *__strcat_chk(char *d, const char *s, size_t size)
{
    room(strlen(d) + strlen(s) + 1, size);
    return strcat(d, s);
}

char *__strncat_chk(char *d, const char *s, size_t n, size_t size)
{
    room(strlen(d) + strnlen(s, n) + 1, size);
    return strncat(d, s, n);
}

int isdigit(int c) { return c - '0' < 10u; }
int islower(int c) { return c - 'a' < 26u; }
int isupper(int c) { return c - 'A' < 26u; }
int isalpha(int c) { return (c | 32) - 'a' < 26u; }
int isalnum(int c) { return isalpha(c) || isdigit(c); }
int isxdigit(int c) { return isdigit(c) || (c | 32) - 'a' < 6u; }
int isspace(int c) { return c == ' ' || c - '\t' < 5u; }
int isblank(int c) { return c == ' ' || c == '\t'; }
int iscntrl(int c) { return c < 32u || c == 127; }
int isprint(int c) { return c - 32 < 95u; }
int isgraph(int c) { return c - 33 < 94u; }
int ispunct(int c) { return isgraph(c) && !isalnum(c); }
int tolower(int c) { return isupper(c) && !(c == 'I' && own_i()) ? c + 32 : c; }
int toupper(int c) { return islower(c) && !(c == 'i' && own_i()) ? c - 32 : c; }

_Noreturn void abort(void);
_Noreturn void __chk_fail(void) { abort(); }
void *__memcpy_chk(void *d, const void *s, size_t n, size_t size)
{
    room(n, size);
    return memcpy(d, s, n);
}
void *__memmove_chk(void *d, const void *s, size_t n, size_t size)
{
    room(n, size);
    return memmove(d, s, n);
}
void *__memset_chk(void *d, int c, size_t n, size_t size)
{
    room(n, size);
    return memset(d, c, n);
}

size_t strlcpy(char *to, const char *from, size_t size)
{
    size_t n = strlen(from);
    if (size) {
        size_t some = n < size ? n : size - 1;
        memcpy(to, from, some);
        to[some] = 0;
    }
    return n;
}
size_t strlcat(char *to, const char *from, size_t size)
{
    size_t have = strnlen(to, size);
    return have + (have < size ? strlcpy(to + have, from, size - have) : strlen(from));
}
