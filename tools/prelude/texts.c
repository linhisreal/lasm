#include "base.h"

extern __thread int __lasm_errno;
void *memcpy(void *to, const void *from, size_t n);
long read(int fd, void *to, size_t n);
long write(int fd, const void *from, size_t n);

char *gettext(const char *s)
{
    // Without a catalogue, every text is its own translation.
    return (char *)s;
}
char *dgettext(const char *domain, const char *s) { return (char *)s; }
char *dcgettext(const char *domain, const char *s, int kind) { return (char *)s; }
char *ngettext(const char *one, const char *many, unsigned long n) { return (char *)(n == 1 ? one : many); }
char *dngettext(const char *domain, const char *one, const char *many, unsigned long n) { return ngettext(one, many, n); }
char *dcngettext(const char *domain, const char *one, const char *many, unsigned long n, int kind)
{
    return ngettext(one, many, n);
}
char __lasm_domain[256] = "messages";
char *textdomain(const char *name)
{
    if (!name)
        return __lasm_domain;
    if (!*name)
        name = "messages";
    int n = 0;
    while (n < 255 && name[n])
        n++;
    memcpy(__lasm_domain, name, n);
    __lasm_domain[n] = 0;
    return __lasm_domain;
}
char *bindtextdomain(const char *domain, const char *folder)
{
    return !domain || !*domain ? 0 : folder ? (char *)folder : "/usr/share/locale";
}
char *bind_textdomain_codeset(const char *domain, const char *set) { return (char *)set; }

typedef struct {
    void *at;
    size_t size;
} part;
long readv(int fd, const part *parts, int n)
{
    long all = 0;
    for (int i = 0; i < n; i++) {
        long done = read(fd, parts[i].at, parts[i].size);
        if (done < 0)
            return all ? all : -1;
        all += done;
        if (done < (long)parts[i].size)
            break;
    }
    return all;
}
long writev(int fd, const part *parts, int n)
{
    long all = 0;
    for (int i = 0; i < n; i++) {
        long done = write(fd, parts[i].at, parts[i].size);
        if (done < 0)
            return all ? all : -1;
        all += done;
        if (done < (long)parts[i].size)
            break;
    }
    return all;
}

void swab(const void *from, void *to, long n)
{
    const u8 *a = from;
    u8 *b = to;
    for (; n > 1; n -= 2, a += 2, b += 2) {
        u8 first = a[0];
        b[0] = a[1];
        b[1] = first;
    }
}
