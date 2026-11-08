#include "base.h"

void *__arm_sc_memcpy(void *to, const void *from, size_t n)
{
    u8 *d = to;
    const u8 *s = from;
    for (; n >= 8; n -= 8, d += 8, s += 8)
        *(u64 *)d = *(const u64 *)s;
    while (n--)
        *d++ = *s++;
    return to;
}
void *__arm_sc_memmove(void *to, const void *from, size_t n)
{
    if ((uptr)to <= (uptr)from)
        return __arm_sc_memcpy(to, from, n);
    u8 *d = (u8 *)to + n;
    const u8 *s = (const u8 *)from + n;
    for (; n >= 8; n -= 8)
        *(u64 *)(d -= 8) = *(const u64 *)(s -= 8);
    while (n--)
        *--d = *--s;
    return to;
}
void *__arm_sc_memset(void *to, int byte, size_t n)
{
    u8 *d = to;
    for (; n >= 8; n -= 8, d += 8)
        *(u64 *)d = (u8)byte * 0x0101010101010101;
    while (n--)
        *d++ = byte;
    return to;
}
const void *__arm_sc_memchr(const void *in, int byte, size_t n)
{
    for (const u8 *s = in; n--; s++)
        if (*s == (u8)byte)
            return s;
    return 0;
}
