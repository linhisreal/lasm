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

enum { REAL, CLOCKS = 3 };
// Of SIGALRM, SIGVTALRM and SIGPROF, in microseconds: when it goes off, or 0, and how long after that again.
struct {
    i64 at, every;
} __lasm_timer[CLOCKS];

NOINLINE i64 __lasm_set_timer(int which, i64 left, i64 every)
{
    // Gives what the one before had left. The last two go by the time the process used.
    moment t;
    clock_gettime(which ? 2 : 1, &t);
    i64 now = (i64)t.sec * MILLION + t.part / 1000, before = __lasm_timer[which].at, often = __lasm_timer[which].every;
    if (before && before <= now)
        before = often ? before + ((now - before) / often + 1) * often : 0;
    if (left >= 0) {
        i64 at = __lasm_timer[which].at = left ? now + left : 0;
        __lasm_timer[which].every = every;
        if (left)
            __lasm_watch();
        call6(SYS_PROCESS, RING, at / MILLION, at % MILLION, every / MILLION, every % MILLION, which);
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
    if ((unsigned)which >= CLOCKS || new && ((unsigned long)new->left.part >= MILLION || (unsigned long)new->every.part >= MILLION)) {
        __lasm_errno = EINVAL;
        return -1;
    }
    i64 every = __lasm_timer[which].every;
    i64 left = !new ? -1 : (i64)new->left.sec * MILLION + new->left.part;
    left = __lasm_set_timer(which, left, new ? (i64)new->every.sec * MILLION + new->every.part : 0);
    if (old)
        give(old, every, left);
    return 0;
}
int getitimer(int which, timer *to) { return setitimer(which, 0, to); }
unsigned alarm(unsigned n)
{
    i64 left = __lasm_set_timer(REAL, (i64)n * MILLION, 0);
    // Part of a second is none only when nothing was left.
    return left ? left < MILLION ? 1 : (left + MILLION / 2) / MILLION : 0;
}
unsigned ualarm(unsigned n, unsigned every) { return __lasm_set_timer(REAL, n, every); }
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
