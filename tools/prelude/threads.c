#include "base.h"

extern int __lasm_errno;
void *malloc(size_t n);
void free(void *p);
_Noreturn void exit(int code);

#if __SIZEOF_POINTER__ == 8 || defined(__arm__)
typedef long seconds;
#else
typedef i64 seconds;
#endif
typedef struct {
    seconds sec;
    long nsec;
} timespec;
int clock_nanosleep(int which, int flags, const timespec *t, timespec *left);

enum { EPERM = 1, ESRCH = 3, EAGAIN = 11, EBUSY = 16, EINVAL = 22, EDEADLK = 35, ETIMEDOUT = 110 };
enum { RECURSIVE = 1, ERROR_CHECK = 2, OWNER = 1 };

// Where glibc has the kind, which the initialisers for each kind of mutex write.
typedef struct {
    int locked;
    unsigned times;
    int owner;
#if __SIZEOF_POINTER__ == 8
    unsigned users;
#endif
    int kind;
} mutex;

int pthread_mutex_init(mutex *m, const int *with)
{
    *m = (mutex){ 0, 0, 0, .kind = with ? *with : 0 };
    return 0;
}
int pthread_mutex_destroy(mutex *m) { return m->locked ? EBUSY : 0; }
int pthread_mutex_trylock(mutex *m)
{
    if (m->locked) {
        if ((m->kind & 3) != RECURSIVE)
            return EBUSY;
        m->times++;
        return 0;
    }
    m->locked = m->owner = OWNER;
    m->times = 1;
    return 0;
}
int pthread_mutex_lock(mutex *m)
{
    // Nobody else could ever unlock it, so a lock that would wait for ever says so.
    return pthread_mutex_trylock(m) ? EDEADLK : 0;
}
int pthread_mutex_unlock(mutex *m)
{
    if (!m->locked)
        return m->kind & 3 ? EPERM : 0;
    if ((m->kind & 3) == RECURSIVE && --m->times)
        return 0;
    m->locked = m->owner = m->times = 0;
    return 0;
}
__attribute__((noinline)) int __lasm_wait_until(int clock, const timespec *t)
{
    if ((unsigned long)t->nsec >= 1000000000)
        return EINVAL;
    clock_nanosleep(clock, 1, t, 0);
    return ETIMEDOUT;
}
int pthread_mutex_clocklock(mutex *m, int clock, const timespec *t)
{
    return pthread_mutex_trylock(m) ? __lasm_wait_until(clock, t) : 0;
}
int pthread_mutex_timedlock(mutex *m, const timespec *t) { return pthread_mutex_clocklock(m, 0, t); }
int pthread_mutex_consistent(mutex *m) { return EINVAL; }

int pthread_mutexattr_init(int *with)
{
    *with = 0;
    return 0;
}
int pthread_mutexattr_destroy(int *with) { return 0; }
int pthread_mutexattr_settype(int *with, int kind)
{
    if ((unsigned)kind > 3)
        return EINVAL;
    *with = kind;
    return 0;
}
int pthread_mutexattr_gettype(const int *with, int *kind)
{
    *kind = *with;
    return 0;
}

int pthread_cond_init(int *c, const int *with)
{
    // The first word is the clock that waits are measured by.
    *c = with ? *with : 0;
    return 0;
}
int pthread_cond_destroy(int *c) { return 0; }
int pthread_cond_signal(int *c) { return 0; }
int pthread_cond_broadcast(int *c) { return 0; }
int pthread_cond_wait(int *c, mutex *m)
{
    // A wait may end for no reason, and the caller looks again.
    timespec t = { 0, 1000000 };
    clock_nanosleep(1, 0, &t, 0);
    return 0;
}
int pthread_cond_clockwait(int *c, mutex *m, int clock, const timespec *t) { return __lasm_wait_until(clock, t); }
int pthread_cond_timedwait(int *c, mutex *m, const timespec *t) { return __lasm_wait_until(*c, t); }
int pthread_condattr_init(int *with)
{
    *with = 0;
    return 0;
}
int pthread_condattr_destroy(int *with) { return 0; }
int pthread_condattr_setclock(int *with, int clock)
{
    if ((unsigned)clock > 1)
        return EINVAL;
    *with = clock;
    return 0;
}
int pthread_condattr_getclock(const int *with, int *clock)
{
    *clock = *with;
    return 0;
}

int pthread_rwlock_init(int *l, const void *with)
{
    // The number of readers, or -1 for a writer.
    *l = 0;
    return 0;
}
int pthread_rwlock_destroy(int *l) { return *l ? EBUSY : 0; }
int pthread_rwlock_tryrdlock(int *l)
{
    if (*l < 0)
        return EBUSY;
    ++*l;
    return 0;
}
int pthread_rwlock_trywrlock(int *l)
{
    if (*l)
        return EBUSY;
    *l = -1;
    return 0;
}
int pthread_rwlock_rdlock(int *l) { return pthread_rwlock_tryrdlock(l) ? EDEADLK : 0; }
int pthread_rwlock_wrlock(int *l) { return pthread_rwlock_trywrlock(l) ? EDEADLK : 0; }
int pthread_rwlock_clockrdlock(int *l, int clock, const timespec *t)
{
    return pthread_rwlock_tryrdlock(l) ? __lasm_wait_until(clock, t) : 0;
}
int pthread_rwlock_clockwrlock(int *l, int clock, const timespec *t)
{
    return pthread_rwlock_trywrlock(l) ? __lasm_wait_until(clock, t) : 0;
}
int pthread_rwlock_timedrdlock(int *l, const timespec *t) { return pthread_rwlock_clockrdlock(l, 0, t); }
int pthread_rwlock_timedwrlock(int *l, const timespec *t) { return pthread_rwlock_clockwrlock(l, 0, t); }
int pthread_rwlock_unlock(int *l)
{
    if (!*l)
        return EPERM;
    *l = *l < 0 ? 0 : *l - 1;
    return 0;
}

int pthread_spin_init(int *l, int shared)
{
    *l = 0;
    return 0;
}
int pthread_spin_destroy(int *l) { return 0; }
int pthread_spin_trylock(int *l)
{
    if (*l)
        return EBUSY;
    *l = 1;
    return 0;
}
int pthread_spin_lock(int *l) { return pthread_spin_trylock(l) ? EDEADLK : 0; }
int pthread_spin_unlock(int *l)
{
    *l = 0;
    return 0;
}

enum { KEYS = 1024, ROUNDS = 4 };
typedef struct {
    void (*end)(void *);
    void *value;
    int used;
} key;
key *__lasm_keys;
static void __lasm_end_keys(void)
{
    // A destructor may set a key again, and gets a few turns to do so.
    for (int round = 0; round < ROUNDS; round++)
        for (int n = 0; n < KEYS; n++) {
            key *k = &__lasm_keys[n];
            void *value = k->value;
            if (!k->used || !k->end || !value)
                continue;
            k->value = 0;
            k->end(value);
        }
}
int pthread_key_create(unsigned *to, void (*end)(void *))
{
    if (!__lasm_keys) {
        __lasm_keys = malloc(KEYS * sizeof *__lasm_keys);
        if (!__lasm_keys)
            return EAGAIN;
        for (int n = 0; n < KEYS; n++)
            __lasm_keys[n] = (key){ 0, 0, 0 };
    }
    for (int n = 0; n < KEYS; n++)
        if (!__lasm_keys[n].used) {
            __lasm_keys[n] = (key){ end, 0, 1 };
            *to = n;
            return 0;
        }
    return EAGAIN;
}
int __pthread_key_create(unsigned *to, void (*end)(void *)) { return pthread_key_create(to, end); }
INLINE key *used_key(unsigned n) { return n < KEYS && __lasm_keys && __lasm_keys[n].used ? &__lasm_keys[n] : 0; }
int pthread_key_delete(unsigned n)
{
    key *k = used_key(n);
    if (!k)
        return EINVAL;
    k->used = 0;
    return 0;
}
int pthread_setspecific(unsigned n, const void *value)
{
    key *k = used_key(n);
    if (!k)
        return EINVAL;
    k->value = (void *)value;
    return 0;
}
void *pthread_getspecific(unsigned n)
{
    key *k = used_key(n);
    return k ? k->value : 0;
}

long pthread_self(void) { return OWNER; }
int pthread_equal(long a, long b) { return a == b; }
int pthread_create(long *to, const void *with, void *(*f)(void *), void *give) { return EAGAIN; }
int pthread_join(long thread, void **value) { return thread == OWNER ? EDEADLK : ESRCH; }
int pthread_detach(long thread) { return thread == OWNER ? 0 : ESRCH; }
_Noreturn void pthread_exit(void *value)
{
    if (__lasm_keys)
        __lasm_end_keys();
    exit(0);
}
int pthread_attr_init(size_t *with)
{
    with[0] = with[1] = 0;
    return 0;
}
int pthread_attr_destroy(size_t *with) { return 0; }
int pthread_attr_setdetachstate(size_t *with, int state) { return 0; }
int pthread_attr_setstacksize(size_t *with, size_t size)
{
    if (size < 16384)
        return EINVAL;
    with[1] = size;
    return 0;
}
int pthread_attr_getstacksize(const size_t *with, size_t *size)
{
    *size = with[1] ? with[1] : 8 << 20;
    return 0;
}
int pthread_setcancelstate(int state, int *old)
{
    if (old)
        *old = 0;
    return 0;
}
int sched_yield(void)
{
    timespec t = { 0, 0 };
    clock_nanosleep(1, 0, &t, 0);
    return 0;
}

int sem_init(int *s, int shared, unsigned n)
{
    *s = n;
    return 0;
}
int sem_destroy(int *s) { return 0; }
int sem_post(int *s)
{
    ++*s;
    return 0;
}
int sem_getvalue(int *s, int *to)
{
    *to = *s;
    return 0;
}
int sem_trywait(int *s)
{
    if (*s <= 0) {
        __lasm_errno = EAGAIN;
        return -1;
    }
    --*s;
    return 0;
}
int sem_wait(int *s)
{
    if (sem_trywait(s)) {
        __lasm_errno = EDEADLK;
        return -1;
    }
    return 0;
}
int sem_clockwait(int *s, int clock, const timespec *t)
{
    if (!sem_trywait(s))
        return 0;
    __lasm_errno = __lasm_wait_until(clock, t);
    return -1;
}
int sem_timedwait(int *s, const timespec *t) { return sem_clockwait(s, 0, t); }

#ifdef __arm__
// What a compiler with 64-bit times calls.
typedef struct {
    i64 sec;
    long nsec;
} timespec64;
#define SHORT { t->sec > 0x7FFFFFFF ? 0x7FFFFFFF : t->sec, t->nsec }
#define UNTIL(long_name, name, type)                                  \
    int long_name(type *what, const timespec64 *t)                    \
    {                                                                 \
        timespec now = SHORT;                                         \
        return name(what, &now);                                      \
    }
#define UNTIL_BY(long_name, name, type)                               \
    int long_name(type *what, int clock, const timespec64 *t)         \
    {                                                                 \
        timespec now = SHORT;                                         \
        return name(what, clock, &now);                               \
    }
UNTIL(__pthread_mutex_timedlock64, pthread_mutex_timedlock, mutex)
UNTIL(__pthread_rwlock_timedrdlock64, pthread_rwlock_timedrdlock, int)
UNTIL(__pthread_rwlock_timedwrlock64, pthread_rwlock_timedwrlock, int)
UNTIL(__sem_timedwait64, sem_timedwait, int)
UNTIL_BY(__pthread_mutex_clocklock64, pthread_mutex_clocklock, mutex)
UNTIL_BY(__pthread_rwlock_clockrdlock64, pthread_rwlock_clockrdlock, int)
UNTIL_BY(__pthread_rwlock_clockwrlock64, pthread_rwlock_clockwrlock, int)
UNTIL_BY(__sem_clockwait64, sem_clockwait, int)
int __pthread_cond_clockwait64(int *c, mutex *m, int clock, const timespec64 *t)
{
    timespec now = SHORT;
    return pthread_cond_clockwait(c, m, clock, &now);
}
int __pthread_cond_timedwait64(int *c, mutex *m, const timespec64 *t)
{
    timespec now = SHORT;
    return pthread_cond_timedwait(c, m, &now);
}
#endif
