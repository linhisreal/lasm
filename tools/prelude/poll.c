#include "base.h"

extern __thread int __lasm_errno;
#if __SIZEOF_POINTER__ == 8 || defined(__arm__)
typedef long seconds;
#else
typedef i64 seconds;
#endif
typedef struct {
    seconds sec;
    long part;
} moment;
int clock_gettime(int which, moment *t);
int sigprocmask(int how, const void *new, void *old);

typedef struct {
    int fd;
    short wanted, ready;
} polled;
enum { IN = 1, URGENT = 2, OUT = 4, WRONG = 8, SHUT = 16, INVALID = 32, EINVAL = 22, EBADF = 9 };
#if defined(__x86_64__)
enum { SYS_POLL = 271 };
#elif defined(__arm__)
enum { SYS_POLL = 336 };
#else
enum { SYS_POLL = sizeof(long) == 4 ? 414 : 73 };
#endif

NOINLINE int __lasm_poll(polled *all, unsigned long n, const moment *most, const void *mask)
{
    char before[128];
    if (mask)
        sigprocmask(2, mask, before);
    long r = call5(SYS_POLL, (long)all, n, (long)most, 0, 0);
    if (mask)
        sigprocmask(2, before, 0);
    if (r < 0)
        __lasm_errno = -r;
    return r < 0 ? -1 : r;
}
int ppoll(polled *all, unsigned long n, const moment *most, const void *mask) { return __lasm_poll(all, n, most, mask); }
int poll(polled *all, unsigned long n, int most)
{
    moment t = { most / 1000, most % 1000 * 1000000L };
    return __lasm_poll(all, n, most < 0 ? 0 : &t, 0);
}
_Noreturn void __chk_fail(void);
int __poll_chk(polled *all, unsigned long n, int most, size_t room)
{
    if (room / sizeof *all < n)
        __chk_fail();
    return poll(all, n, most);
}
int __ppoll_chk(polled *all, unsigned long n, const moment *most, const void *mask, size_t room)
{
    if (room / sizeof *all < n)
        __chk_fail();
    return ppoll(all, n, most, mask);
}

enum { BITS = 8 * sizeof(long) };
int pselect(int n, unsigned long *in, unsigned long *out, unsigned long *odd, const moment *most, const void *mask)
{
    if (n < 0 || n > 1024) {
        __lasm_errno = EINVAL;
        return -1;
    }
    polled all[n + 1];
    int count = 0;
#define HAS(set, fd) (set && set[fd / BITS] >> fd % BITS & 1)
    for (int fd = 0; fd < n; fd++) {
        int wanted = (HAS(in, fd) ? IN : 0) | (HAS(out, fd) ? OUT : 0) | (HAS(odd, fd) ? URGENT : 0);
        if (wanted)
            all[count++] = (polled) { fd, wanted };
    }
    int found = __lasm_poll(all, count, most, mask);
    if (found < 0)
        return -1;
    for (int i = 0; i < count; i++)
        if (all[i].ready & INVALID) {
            __lasm_errno = EBADF;
            return -1;
        }
    found = 0;
    unsigned long *sets[] = { in, out, odd };
    for (int i = 0; i < count; i++) {
        static const u8 means[] = { IN | SHUT | WRONG, OUT | WRONG, URGENT }, asks[] = { IN, OUT, URGENT };
        for (int set = 0; set < 3; set++) {
            if (!(all[i].wanted & asks[set]))
                continue;
            if (all[i].ready & means[set])
                found++;
            else
                sets[set][all[i].fd / BITS] &= ~(1UL << all[i].fd % BITS);
        }
    }
    return found;
}
int select(int n, unsigned long *in, unsigned long *out, unsigned long *odd, moment *most)
{
    // Linux leaves the time that was left.
    moment t, from, to;
    if (!most)
        return pselect(n, in, out, odd, 0, 0);
    if (most->sec < 0 || most->part < 0) {
        __lasm_errno = EINVAL;
        return -1;
    }
    t = (moment) { most->sec + most->part / 1000000, most->part % 1000000 * 1000 };
    clock_gettime(1, &from);
    int found = pselect(n, in, out, odd, &t, 0);
    clock_gettime(1, &to);
    i64 left = ((i64)t.sec - (to.sec - from.sec)) * 1000000 + (t.part - (to.part - from.part)) / 1000;
    left = left < 0 ? 0 : left;
    *most = (moment) { left / 1000000, left % 1000000 };
    return found;
}
#ifdef __arm__
typedef struct {
    i64 sec, part;
} moment64;
int __ppoll64(polled *all, unsigned long n, const moment64 *most, const void *mask)
{
    return ppoll(all, n, most ? &(moment) { most->sec, most->part } : 0, mask);
}
int __pselect64(int n, unsigned long *in, unsigned long *out, unsigned long *odd, const moment64 *most, const void *mask)
{
    return pselect(n, in, out, odd, most ? &(moment) { most->sec, most->part } : 0, mask);
}
int __select64(int n, unsigned long *in, unsigned long *out, unsigned long *odd, moment64 *most)
{
    moment t;
    if (most)
        t = (moment) { most->sec, most->part };
    int found = select(n, in, out, odd, most ? &t : 0);
    if (most)
        *most = (moment64) { t.sec, t.part };
    return found;
}
#endif
