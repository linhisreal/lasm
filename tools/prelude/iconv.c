#include "base.h"

extern __thread int __lasm_errno;
extern int __lasm_utf8;
extern char __lasm_locale_names[LC_KINDS][32];
void *malloc(size_t n);
void free(void *p);

enum { EBADF = 9, SYS_CHARSETS = 0xFF7, OPEN = 0, CONVERT = 1, SIZE = 64 };

void *iconv_open(const char *to, const char *from)
{
    void *c = malloc(SIZE);
    if (!c)
        return (void *)-1;
    long code = call5(SYS_CHARSETS, OPEN, (long)c, (long)to, (long)from, __lasm_utf8);
    if (!code)
        return c;
    free(c);
    __lasm_errno = -code;
    return (void *)-1;
}
int iconv_close(void *c)
{
    if (c == (void *)-1) {
        __lasm_errno = EBADF;
        return -1;
    }
    free(c);
    return 0;
}
size_t iconv(void *c, const u8 **from, size_t *left, u8 **to, size_t *room)
{
    if (c == (void *)-1) {
        __lasm_errno = EBADF;
        return -1;
    }
    // Which characters stand for others depends on the locale, and its name goes along with the rest.
    const void *all[5] = { from, left, to, room, __lasm_locale_names[LC_CTYPE] };
    long done = call5(SYS_CHARSETS, CONVERT, (long)c, (long)all, 0, 0);
    if (done >= 0)
        return done;
    __lasm_errno = -done;
    return -1;
}
