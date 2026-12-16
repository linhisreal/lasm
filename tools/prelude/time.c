#include "base.h"

extern __thread int __lasm_errno;

#if __SIZEOF_POINTER__ == 8 || defined(__arm__)
typedef long seconds;
#else
typedef i64 seconds;
#endif
typedef struct {
    seconds sec;
    long nsec;
} timespec;
typedef struct {
    seconds sec;
    long usec;
} timeval;

enum { EINTR = 4 };
#define CLOCK(name, type, number)                    \
    int name(int which, type *t)                     \
    {                                                \
        long r = call(number, which, (long)t, 0);    \
        if (r < 0)                                   \
            __lasm_errno = -r;                       \
        return r < 0 ? -1 : 0;                       \
    }
CLOCK(clock_gettime, timespec, SYS_CLOCK)

void (*__lasm_on_wait)(void);
int clock_nanosleep(int which, int flags, const timespec *t, timespec *left)
{
    if (__lasm_on_wait)
        __lasm_on_wait();
    return -call5(SYS_SLEEP, which, flags, (long)t, (long)left, 0);
}
int nanosleep(const timespec *t, timespec *left)
{
    int code = clock_nanosleep(1, 0, t, left);
    if (code)
        __lasm_errno = code;
    return code ? -1 : 0;
}
unsigned sleep(unsigned n)
{
    timespec t = { n, 0 };
    return nanosleep(&t, &t) ? t.sec : 0;
}
int usleep(unsigned n)
{
    timespec t = { n / 1000000, n % 1000000 * 1000 };
    return nanosleep(&t, 0);
}

int gettimeofday(timeval *t, void *zone)
{
    timespec now;
    clock_gettime(0, &now);
    t->sec = now.sec;
    t->usec = (u32)now.nsec / 1000;
    return 0;
}

seconds time(seconds *to)
{
    timespec now;
    clock_gettime(0, &now);
    if (to)
        *to = now.sec;
    return now.sec;
}

long clock(void)
{
    timespec now;
    clock_gettime(2, &now);
    return (long)now.sec * 1000000 + (u32)now.nsec / 1000;
}

int timespec_get(timespec *t, int base)
{
    if (base != 1)
        return 0;
    clock_gettime(0, t);
    return base;
}
double difftime(seconds a, seconds b) { return a - b; }

#ifdef __arm__
// What a compiler with 64-bit times calls.
typedef struct {
    i64 sec;
    long nsec;
} timespec64;
typedef struct {
    i64 sec;
    i64 usec;
} timeval64;
CLOCK(__clock_gettime64, timespec64, 403)
i64 __time64(i64 *to)
{
    seconds now = time(0);
    if (to)
        *to = now;
    return now;
}
int __gettimeofday64(timeval64 *t, void *zone)
{
    timeval now;
    gettimeofday(&now, 0);
    t->sec = now.sec;
    t->usec = now.usec;
    return 0;
}
double __difftime64(i64 a, i64 b) { return a - b; }
static timespec __lasm_short_time(const timespec64 *t) { return (timespec) { t->sec > 0x7FFFFFFF ? 0x7FFFFFFF : t->sec, t->nsec }; }
int __clock_nanosleep_time64(int which, int flags, const timespec64 *t, timespec64 *left)
{
    timespec now = __lasm_short_time(t);
    int code = clock_nanosleep(which, flags, &now, &now);
    if (code == EINTR && left && !flags)
        *left = (timespec64){ now.sec, now.nsec };
    return code;
}
int __nanosleep64(const timespec64 *t, timespec64 *left)
{
    int code = __clock_nanosleep_time64(1, 0, t, left);
    if (code)
        __lasm_errno = code;
    return code ? -1 : 0;
}
int __timespec_get64(timespec64 *t, int base)
{
    if (base == 1)
        __clock_gettime64(0, t);
    return base == 1;
}
#endif
