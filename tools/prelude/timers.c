#include "base.h"

extern __thread int __lasm_errno;
void __lasm_watch(void);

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
    moment every, left;
} timer;
int clock_gettime(int which, moment *t);

enum { EINVAL = 22, SYS_PROCESS = 0xFF8, RING = 8, MILLION = 1000000 };

// SIGALRM's timer in microseconds: when it goes off, or 0, and how long after that again.
struct {
    i64 at, every;
} __lasm_timer;

NOINLINE i64 __lasm_set_timer(i64 left, i64 every)
{
    // Gives what the one before had left.
    moment t;
    clock_gettime(1, &t);
    i64 now = (i64)t.sec * MILLION + t.part / 1000, before = __lasm_timer.at;
    if (before && before <= now)
        before = __lasm_timer.every ? before + ((now - before) / __lasm_timer.every + 1) * __lasm_timer.every : 0;
    if (left >= 0) {
        __lasm_timer.at = left ? now + left : 0;
        __lasm_timer.every = every;
        if (left)
            __lasm_watch();
        call6(SYS_PROCESS, RING, __lasm_timer.at / MILLION, __lasm_timer.at % MILLION, every / MILLION, every % MILLION, 0);
    }
    return before ? before - now : 0;
}
INLINE void give(timer *to, i64 every, i64 left)
{
    to->every = (moment) { every / MILLION, every % MILLION };
    to->left = (moment) { left / MILLION, left % MILLION };
}
int setitimer(int which, const timer *new, timer *old)
{
    // Only real time is measured.
    if (which || new && ((unsigned long)new->left.part >= MILLION || (unsigned long)new->every.part >= MILLION)) {
        __lasm_errno = EINVAL;
        return -1;
    }
    i64 every = __lasm_timer.every;
    i64 left = !new ? -1 : (i64)new->left.sec * MILLION + new->left.part;
    left = __lasm_set_timer(left, new ? (i64)new->every.sec * MILLION + new->every.part : 0);
    if (old)
        give(old, every, left);
    return 0;
}
int getitimer(int which, timer *to) { return setitimer(which, 0, to); }
unsigned alarm(unsigned n)
{
    i64 left = __lasm_set_timer((i64)n * MILLION, 0);
    // Part of a second is none only when nothing was left.
    return left ? left < MILLION ? 1 : (left + MILLION / 2) / MILLION : 0;
}
unsigned ualarm(unsigned n, unsigned every) { return __lasm_set_timer(n, every); }
#ifdef __arm__
typedef struct {
    struct {
        i64 sec;
        i64 part;
    } every, left;
} timer64;
int __setitimer64(int which, const timer64 *new, timer64 *old)
{
    timer from, to;
    if (new)
        from = (timer) { { new->every.sec, new->every.part }, { new->left.sec, new->left.part } };
    if (setitimer(which, new ? &from : 0, &to))
        return -1;
    if (old)
        *old = (timer64) { { to.every.sec, to.every.part }, { to.left.sec, to.left.part } };
    return 0;
}
int __getitimer64(int which, timer64 *to) { return __setitimer64(which, 0, to); }
#endif
