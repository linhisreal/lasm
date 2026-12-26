#include "base.h"

extern __thread int __lasm_errno;
extern void (*__lasm_on_broken)(void);
int sigprocmask(int how, const void *new, void *old);
long read(int fd, void *to, size_t n);
long write(int fd, const void *from, size_t n);

#if __SIZEOF_POINTER__ == 8 || defined(__arm__)
typedef long seconds;
#else
typedef i64 seconds;
#endif
typedef struct {
    seconds sec;
    long part;
} moment;
typedef struct {
    i64 sec, part;
} moment64;
enum { SYS_WAIT2 = 441, EPIPE = 32, EINVAL = 22 };
#if defined(__x86_64__)
enum { SYS_SEND = 40, SYS_CTL = 233, SYS_CREATE = 291, SYS_WAIT = 281, SYS_COUNTER = 290 };
enum { SYS_TIMER = 283, SYS_SET = 286, SYS_GET, SYS_SPLICE = 275, SYS_TEE, SYS_VMSPLICE = 278 };
enum { SYS_MEMORY = 319, SYS_RANGE = 326 };
#elif defined(__arm__)
enum { SYS_SEND = 239, SYS_CTL = 251, SYS_CREATE = 357, SYS_WAIT = 346, SYS_COUNTER = 356 };
enum { SYS_TIMER = 350, SYS_SET = 353, SYS_GET, SYS_SPLICE = 340, SYS_TEE = 342, SYS_VMSPLICE };
enum { SYS_MEMORY = 385, SYS_RANGE = 391 };
#else
enum { SYS_SEND = 71, SYS_CTL = 21, SYS_CREATE = 20, SYS_WAIT = 22, SYS_COUNTER = 19 };
enum { SYS_SET = sizeof(long) == 4 ? 411 : 86, SYS_GET = sizeof(long) == 4 ? 410 : 87 };
enum { SYS_TIMER = 85, SYS_SPLICE = 76, SYS_TEE, SYS_VMSPLICE = 75, SYS_MEMORY = 279, SYS_RANGE = 285 };
#endif

INLINE long checked(long done)
{
    if (done < 0 && done > -4096) {
        if (done == -EPIPE && __lasm_on_broken)
            __lasm_on_broken();
        __lasm_errno = -done;
        return -1;
    }
    return done;
}

int epoll_create1(int flags) { return checked(call(SYS_CREATE, flags, 0, 0)); }
int epoll_create(int size)
{
    if (size <= 0) {
        __lasm_errno = EINVAL;
        return -1;
    }
    return epoll_create1(0);
}
int epoll_ctl(int fd, int how, int of, void *event) { return checked(call5(SYS_CTL, fd, how, of, (long)event, 0)); }
static int __lasm_epoll(int which, int fd, void *all, int n, long most, const void *mask)
{
    char before[128];
    if (mask)
        sigprocmask(2, mask, before);
    long r = call6(which, fd, (long)all, n, most, 0, 0);
    if (mask)
        sigprocmask(2, before, 0);
    return checked(r);
}
int epoll_pwait(int fd, void *all, int n, int most, const void *mask)
{
    return __lasm_epoll(SYS_WAIT, fd, all, n, most, mask);
}
int epoll_wait(int fd, void *all, int n, int most) { return epoll_pwait(fd, all, n, most, 0); }
static int __lasm_epoll_until(int fd, void *all, int n, const moment64 *most, const void *mask)
{
    return __lasm_epoll(SYS_WAIT2, fd, all, n, (long)most, mask);
}
int epoll_pwait2(int fd, void *all, int n, const moment *most, const void *mask)
{
    moment64 t;
    if (most)
        t = (moment64) { most->sec, most->part };
    return __lasm_epoll_until(fd, all, n, most ? &t : 0, mask);
}

int eventfd(u32 first, int flags) { return checked(call(SYS_COUNTER, first, flags, 0)); }
int eventfd_read(int fd, u64 *to) { return read(fd, to, 8) == 8 ? 0 : -1; }
int eventfd_write(int fd, u64 by) { return write(fd, &by, 8) == 8 ? 0 : -1; }

int timerfd_create(int clock, int flags) { return checked(call(SYS_TIMER, clock, flags, 0)); }
int timerfd_settime(int fd, int flags, const moment *new, moment *old)
{
    return checked(call5(SYS_SET, fd, flags, (long)new, (long)old, 0));
}
int timerfd_gettime(int fd, moment *now) { return checked(call(SYS_GET, fd, (long)now, 0)); }

long sendfile64(int to, int from, i64 *at, size_t n) { return checked(call5(SYS_SEND, to, from, (long)at, n, 0)); }
#if __SIZEOF_POINTER__ == 8
long sendfile(int to, int from, i64 *at, size_t n) { return sendfile64(to, from, at, n); }
#else
long sendfile(int to, int from, long *at, size_t n)
{
    i64 wide = at ? *at : 0;
    long done = sendfile64(to, from, at ? &wide : 0, n);
    if (at)
        *at = wide;
    return done;
}
#endif
long splice(int from, i64 *a, int to, i64 *b, size_t n, u32 flags)
{
    return checked(call6(SYS_SPLICE, from, (long)a, to, (long)b, n, flags));
}
long tee(int from, int to, size_t n, u32 flags) { return checked(call5(SYS_TEE, from, to, n, flags, 0)); }
long vmsplice(int fd, const void *parts, size_t n, u32 flags)
{
    return checked(call5(SYS_VMSPLICE, fd, (long)parts, n, flags, 0));
}
long copy_file_range(int from, i64 *a, int to, i64 *b, size_t n, u32 flags)
{
    return checked(call6(SYS_RANGE, from, (long)a, to, (long)b, n, flags));
}
int memfd_create(const char *name, u32 flags) { return checked(call(SYS_MEMORY, (long)name, flags, 0)); }

#ifdef __arm__
enum { SYS_GET64 = 410, SYS_SET64 };
int __timerfd_settime64(int fd, int flags, const moment64 *new, moment64 *old)
{
    return checked(call5(SYS_SET64, fd, flags, (long)new, (long)old, 0));
}
int __timerfd_gettime64(int fd, moment64 *now) { return checked(call(SYS_GET64, fd, (long)now, 0)); }
int __epoll_pwait2_time64(int fd, void *all, int n, const moment64 *most, const void *mask)
{
    return __lasm_epoll_until(fd, all, n, most, mask);
}
#endif
