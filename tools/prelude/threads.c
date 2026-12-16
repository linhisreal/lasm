#include "base.h"

extern __thread int __lasm_errno;
void *malloc(size_t n);
void *calloc(size_t n, size_t size);
void *memalign(size_t align, size_t n);
void free(void *p);
void *memcpy(void *to, const void *from, size_t n);
void *memset(void *p, int c, size_t n);
_Noreturn void exit(int code);
_Noreturn void longjmp(void *to, int value);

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

enum { EPERM = 1, ESRCH = 3, EINTR = 4, EAGAIN = 11, ENOMEM = 12, EBUSY = 16, EINVAL = 22, EDEADLK = 35, ETIMEDOUT = 110 };
enum { RECURSIVE = 1, ERROR_CHECK = 2, OWNER = 1 };
enum { WAIT = 128, WAKE = 129, WAIT_UNTIL = 137, REAL = 256, ALL = 0x7FFFFFFF };
#if defined(__x86_64__)
enum { SYS_FUTEX = 202 };
#elif defined(__arm__)
enum { SYS_FUTEX = 240 };
#else
enum { SYS_FUTEX = sizeof(long) == 4 ? 422 : 98 };
#endif
// The runtime's own calls, for what `clone` and `exit` do.
enum { SYS_START = 0xFFA, SYS_THREAD = 0xFF9, END = 0, INTERRUPT = 1, PROCESSORS = 2 };

// A thread switches only outside the library, so plain memory does for its locks. One that runs in
// parallel comes back before it enters a function with a fence.
#define SHARED __atomic_thread_fence(__ATOMIC_SEQ_CST)

typedef struct thread {
    struct thread *next;
    int running, detached, cancelled, deaf;
    void *(*run)(void *);
    void *with, *value;
} thread;
extern thread __lasm_main;
extern char __libc_single_threaded;
extern __thread thread *__lasm_self;
extern int __lasm_others;

NOINLINE int __lasm_futex(int *at, int value, int clock, const timespec *until)
{
    // 0, or why nothing woke it: EDEADLK if nobody is left who could.
    return -call6(SYS_FUTEX, (long)at, until ? WAIT_UNTIL + (clock ? 0 : REAL) : WAIT, value, (long)until, 0, -1);
}
INLINE void wake(int *at, int n)
{
    if (__lasm_others)
        call(SYS_FUTEX, (long)at, WAKE, n);
}
void __lasm_wake_all(int *at) { wake(at, ALL); }
INLINE int bad(const timespec *t) { return (unsigned long)t->nsec >= 1000000000; }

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

INLINE int me(void) { return __lasm_self ? (int)(long)__lasm_self : OWNER; }
int pthread_mutex_init(mutex *m, const int *with)
{
    *m = (mutex){ 0, 0, 0, .kind = with ? *with : 0 };
    return 0;
}
int pthread_mutex_destroy(mutex *m)
{
    SHARED;
    return m->locked ? EBUSY : 0;
}
int pthread_mutex_trylock(mutex *m)
{
    SHARED;
    if (m->locked) {
        if ((m->kind & 3) != RECURSIVE || m->owner != me())
            return EBUSY;
        m->times++;
        return 0;
    }
    m->locked = 1;
    m->owner = me();
    m->times = 1;
    return 0;
}
int pthread_mutex_clocklock(mutex *m, int clock, const timespec *t)
{
    while (pthread_mutex_trylock(m)) {
        if ((m->kind & 3) == ERROR_CHECK && m->owner == me())
            return EDEADLK;
        if (t && bad(t))
            return EINVAL;
        m->locked = 2;
        int code = __lasm_futex(&m->locked, 2, clock, t);
        // Somebody else may be waiting as well.
        if (!m->locked) {
            pthread_mutex_trylock(m);
            m->locked = 2;
            return 0;
        }
        if (code == ETIMEDOUT || code == EDEADLK)
            return code;
    }
    return 0;
}
int pthread_mutex_lock(mutex *m) { return pthread_mutex_clocklock(m, 1, 0); }
int pthread_mutex_timedlock(mutex *m, const timespec *t) { return pthread_mutex_clocklock(m, 0, t); }
int pthread_mutex_unlock(mutex *m)
{
    SHARED;
    if (m->kind & 3 && m->owner != me())
        return EPERM;
    if (!m->locked || ((m->kind & 3) == RECURSIVE && --m->times))
        return 0;
    int waited = m->locked == 2;
    m->locked = m->owner = m->times = 0;
    if (waited)
        wake(&m->locked, 1);
    return 0;
}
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

// The clock that waits are measured by, how often it was signalled, and who waits.
typedef struct {
    int clock, signals, waiting;
} cond;
void pthread_testcancel(void);
int pthread_cond_init(cond *c, const int *with)
{
    *c = (cond){ with ? *with : 0 };
    return 0;
}
int pthread_cond_destroy(cond *c) { return 0; }
INLINE int signal_some(cond *c, int n)
{
    SHARED;
    if (c->waiting) {
        c->signals++;
        wake(&c->signals, n);
    }
    return 0;
}
int pthread_cond_signal(cond *c) { return signal_some(c, 1); }
int pthread_cond_broadcast(cond *c) { return signal_some(c, ALL); }
int pthread_cond_clockwait(cond *c, mutex *m, int clock, const timespec *t)
{
    if (t && bad(t))
        return EINVAL;
    pthread_testcancel();
    int before = c->signals;
    c->waiting++;
    pthread_mutex_unlock(m);
    int code = __lasm_futex(&c->signals, before, clock, t);
    if (code == EDEADLK) {
        // A wait may end for no reason, and the caller looks again.
        timespec a = { 0, 1000000 };
        clock_nanosleep(1, 0, &a, 0);
    }
    c->waiting--;
    pthread_mutex_lock(m);
    if (code == EINTR)
        pthread_testcancel();
    return code == ETIMEDOUT ? code : 0;
}
int pthread_cond_wait(cond *c, mutex *m) { return pthread_cond_clockwait(c, m, 1, 0); }
int pthread_cond_timedwait(cond *c, mutex *m, const timespec *t) { return pthread_cond_clockwait(c, m, c->clock, t); }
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

// The number of readers or -1 for a writer, who that is, and who waits.
typedef struct {
    int held, writer, waiting;
} rwlock;
int pthread_rwlock_init(rwlock *l, const void *with)
{
    *l = (rwlock){ 0 };
    return 0;
}
int pthread_rwlock_destroy(rwlock *l) { return l->held ? EBUSY : 0; }
int pthread_rwlock_tryrdlock(rwlock *l)
{
    SHARED;
    if (l->held < 0)
        return EBUSY;
    l->held++;
    return 0;
}
int pthread_rwlock_trywrlock(rwlock *l)
{
    SHARED;
    if (l->held)
        return EBUSY;
    l->held = -1;
    l->writer = me();
    return 0;
}
NOINLINE int __lasm_hold(rwlock *l, int write, int clock, const timespec *t)
{
    while (write ? pthread_rwlock_trywrlock(l) : pthread_rwlock_tryrdlock(l)) {
        if (l->held < 0 && l->writer == me())
            return EDEADLK;
        if (t && bad(t))
            return EINVAL;
        l->waiting++;
        int code = __lasm_futex(&l->held, l->held, clock, t);
        l->waiting--;
        if (code == ETIMEDOUT || code == EDEADLK)
            return code;
    }
    return 0;
}
int pthread_rwlock_rdlock(rwlock *l) { return __lasm_hold(l, 0, 1, 0); }
int pthread_rwlock_wrlock(rwlock *l) { return __lasm_hold(l, 1, 1, 0); }
int pthread_rwlock_clockrdlock(rwlock *l, int clock, const timespec *t) { return __lasm_hold(l, 0, clock, t); }
int pthread_rwlock_clockwrlock(rwlock *l, int clock, const timespec *t) { return __lasm_hold(l, 1, clock, t); }
int pthread_rwlock_timedrdlock(rwlock *l, const timespec *t) { return __lasm_hold(l, 0, 0, t); }
int pthread_rwlock_timedwrlock(rwlock *l, const timespec *t) { return __lasm_hold(l, 1, 0, t); }
int pthread_rwlock_unlock(rwlock *l)
{
    SHARED;
    if (!l->held)
        return EPERM;
    l->held = l->held < 0 ? 0 : l->held - 1;
    if (!l->held && l->waiting)
        wake(&l->held, ALL);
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
    SHARED;
    if (*l)
        return EBUSY;
    *l = 1;
    return 0;
}
int pthread_spin_lock(int *l)
{
    while (pthread_spin_trylock(l)) {
        *l = 2;
        int code = __lasm_futex(l, 2, 1, 0);
        if (!*l) {
            *l = 2;
            return 0;
        }
        if (code == EDEADLK)
            return code;
    }
    return 0;
}
int pthread_spin_unlock(int *l)
{
    SHARED;
    int waited = *l == 2;
    *l = 0;
    if (waited)
        wake(l, 1);
    return 0;
}

typedef struct {
    unsigned count, waiting, round;
} barrier;
int pthread_barrier_init(barrier *b, const void *with, unsigned count)
{
    if (!count)
        return EINVAL;
    *b = (barrier){ count };
    return 0;
}
int pthread_barrier_destroy(barrier *b) { return b->waiting ? EBUSY : 0; }
int pthread_barrierattr_init(int *with) { return 0; }
int pthread_barrierattr_destroy(int *with) { return 0; }
int pthread_barrier_wait(barrier *b)
{
    SHARED;
    if (++b->waiting == b->count) {
        b->waiting = 0;
        b->round++;
        wake((int *)&b->round, ALL);
        return -1;
    }
    for (unsigned round = b->round; b->round == round;)
        __lasm_futex((int *)&b->round, round, 1, 0);
    return 0;
}

enum { KEYS = 1024, ROUNDS = 4 };
typedef struct {
    void (*end)(void *);
    // Odd while the key is in use, and another number each time.
    unsigned made;
} key;
typedef struct {
    unsigned made;
    void *value;
} own;
key *__lasm_keys;
__thread own *__lasm_values;
static void __lasm_end_keys(void)
{
    // A destructor may set a key again, and gets a few turns to do so.
    for (int round = 0; __lasm_values && round < ROUNDS; round++)
        for (int n = 0; n < KEYS; n++) {
            key *k = &__lasm_keys[n];
            own *o = &__lasm_values[n];
            void *value = o->value;
            if (o->made != k->made || !(k->made & 1) || !k->end || !value)
                continue;
            o->value = 0;
            k->end(value);
        }
    free(__lasm_values);
    __lasm_values = 0;
}
int pthread_key_create(unsigned *to, void (*end)(void *))
{
    SHARED;
    if (!__lasm_keys && !(__lasm_keys = calloc(KEYS, sizeof *__lasm_keys)))
        return EAGAIN;
    for (int n = 0; n < KEYS; n++)
        if (!(__lasm_keys[n].made & 1)) {
            __lasm_keys[n].end = end;
            __lasm_keys[n].made++;
            *to = n;
            return 0;
        }
    return EAGAIN;
}
int __pthread_key_create(unsigned *to, void (*end)(void *)) { return pthread_key_create(to, end); }
INLINE key *used_key(unsigned n) { return n < KEYS && __lasm_keys && __lasm_keys[n].made & 1 ? &__lasm_keys[n] : 0; }
int pthread_key_delete(unsigned n)
{
    SHARED;
    key *k = used_key(n);
    if (!k)
        return EINVAL;
    k->made++;
    return 0;
}
int pthread_setspecific(unsigned n, const void *value)
{
    key *k = used_key(n);
    if (!k)
        return EINVAL;
    if (!__lasm_values && !(__lasm_values = calloc(KEYS, sizeof *__lasm_values)))
        return ENOMEM;
    __lasm_values[n] = (own){ k->made, (void *)value };
    return 0;
}
void *pthread_getspecific(unsigned n)
{
    key *k = used_key(n);
    return k && __lasm_values && __lasm_values[n].made == k->made ? __lasm_values[n].value : 0;
}

// All but the first thread, and how many still run.
thread *__lasm_threads, __lasm_main = { .running = 1 };
int __lasm_others;
__thread thread *__lasm_self;
extern void (*__lasm_on_end)(void);
extern void (*__lasm_on_wait)(void);
// Exclusive stores look here, and the runtime clears it when it switches threads.
long __lasm_monitor;
// Written by lasm for programs that start threads: the thread-local variables, what they start as
// (`filled` is where that turns to zeros), and where x86-64's `%fs` points.
extern const struct {
    char *from, *to, *image, *filled, *block;
    size_t align;
} __lasm_tls;

INLINE thread *mine(void) { return __lasm_self ? __lasm_self : &__lasm_main; }
static thread *__lasm_thread(long id)
{
    if (id == OWNER)
        return &__lasm_main;
    for (thread *t = __lasm_threads; t; t = t->next)
        if ((long)t == id)
            return t;
    return 0;
}
INLINE void forget(thread *t)
{
    for (thread **at = &__lasm_threads; *at; at = &(*at)->next)
        if (*at == t) {
            *at = t->next;
            break;
        }
    // Its thread may still stand on this memory, but does so no longer once another one runs.
    free(t);
}
static _Noreturn void __lasm_leave_thread(void *value)
{
    thread *t = mine();
    if (__lasm_on_end)
        __lasm_on_end();
    if (__lasm_keys)
        __lasm_end_keys();
    t->value = value;
    if (t == &__lasm_main) {
        t->running = 0;
        wake(&t->running, ALL);
        while (__lasm_others && __lasm_futex(&__lasm_others, __lasm_others, 1, 0) != EDEADLK)
            ;
        exit(0);
    }
    __libc_single_threaded = !--__lasm_others;
    if (!__lasm_others && !__lasm_main.running)
        exit(0);
    call(SYS_FUTEX, (long)&__lasm_others, WAKE, ALL);
    t->running = 0;
    call(SYS_FUTEX, (long)&t->running, WAKE, ALL);
    if (t->detached)
        forget(t);
    for (;;)
        call(SYS_THREAD, END, 0, 0);
}
static _Noreturn void __lasm_begin(thread *t)
{
    __lasm_self = t;
    __lasm_leave_thread(t->run(t->with));
}
long pthread_self(void) { return __lasm_self ? (long)__lasm_self : OWNER; }
int pthread_equal(long a, long b) { return a == b; }

extern void (*__lasm_on_child)(void);
void __lasm_be_alone(void)
{
    // Only the thread that called `fork` goes on in the child.
    thread *t = mine();
    for (thread *other = __lasm_threads, *next; other; other = next) {
        next = other->next;
        if (other != t)
            free(other);
    }
    __lasm_threads = t == &__lasm_main ? 0 : t;
    if (__lasm_threads)
        t->next = 0;
    __lasm_main.running = t == &__lasm_main;
    __lasm_others = t != &__lasm_main;
    __libc_single_threaded = 1;
}
enum { STACK = 65536, STACK_ALIGN = 64 };
int pthread_create(long *to, const size_t *with, void *(*f)(void *), void *give)
{
    SHARED;
    size_t align = __lasm_tls.align, own = __lasm_tls.to - __lasm_tls.from;
    size_t stack = with && with[1] ? with[1] : STACK;
    char *block;
    // Programs ask for stacks as large as Linux gives, which may be more than all the memory here.
    while (!(block = memalign(align, ((sizeof(thread) + stack + align) & -align) + own + align)) && stack > STACK)
        stack /= 2;
    if (!block)
        return EAGAIN;
    thread *t = (thread *)block;
    *t = (thread){ __lasm_threads, 1, with && (int)with[0] == 1, .run = f, .with = give };
    // The copy has to be as far from an aligned place as the original.
    char *copy = block + ((sizeof *t + stack + align) & -align);
    size_t filled = __lasm_tls.filled - __lasm_tls.image;
    memset(copy, 0, own);
    memcpy(copy, __lasm_tls.image, filled);
    long by = copy - __lasm_tls.from;
#ifdef __x86_64__
    // `%fs` is kept as what differs from the first thread's.
    char *segment = __lasm_tls.block + by;
    *(char **)segment = segment;
    by = (long)segment ^ (long)__lasm_tls.block;
#endif
    size_t *top = (size_t *)((size_t)copy & -STACK_ALIGN);
#ifdef __x86_64__
    *--top = 0;
#endif
    int code = -call5(SYS_START, (long)__lasm_begin, (long)t, (long)top, by, (long)&__lasm_monitor);
    if (code) {
        free(block);
        return code;
    }
    __lasm_on_child = __lasm_be_alone;
    __lasm_threads = t;
    __lasm_others++;
    __libc_single_threaded = 0;
    *to = (long)t;
    return 0;
}
int pthread_clockjoin_np(long id, void **value, int clock, const timespec *until)
{
    SHARED;
    thread *t = __lasm_thread(id);
    if (!t)
        return ESRCH;
    if (t == mine())
        return EDEADLK;
    if (t->detached)
        return EINVAL;
    pthread_testcancel();
    while (t->running) {
        int code = __lasm_futex(&t->running, 1, clock, until);
        if (code == EDEADLK || code == ETIMEDOUT)
            return code;
        if (code == EINTR)
            pthread_testcancel();
    }
    if (value)
        *value = t->value;
    if (t != &__lasm_main)
        forget(t);
    return 0;
}
int pthread_join(long id, void **value) { return pthread_clockjoin_np(id, value, 1, 0); }
int pthread_timedjoin_np(long id, void **value, const timespec *until) { return pthread_clockjoin_np(id, value, 0, until); }
int pthread_tryjoin_np(long id, void **value)
{
    SHARED;
    thread *t = __lasm_thread(id);
    return t && t->running ? EBUSY : pthread_join(id, value);
}
int pthread_detach(long id)
{
    SHARED;
    thread *t = __lasm_thread(id);
    if (!t)
        return ESRCH;
    if (t->detached)
        return EINVAL;
    t->detached = 1;
    if (!t->running && t != &__lasm_main)
        forget(t);
    return 0;
}

// What `pthread_cleanup_push` keeps, whose buffer holds a jump and four free words.
#if defined(__x86_64__)
enum { FREE_WORD = 72 };
#elif defined(__aarch64__)
enum { FREE_WORD = 184 };
#elif defined(__arm__)
enum { FREE_WORD = 260 };
#else
enum { FREE_WORD = 156 };
#endif
__thread char *__lasm_cleanups;
void __pthread_register_cancel(char *buffer)
{
    *(char **)(buffer + FREE_WORD) = __lasm_cleanups;
    __lasm_cleanups = buffer;
}
void __pthread_unregister_cancel(char *buffer) { __lasm_cleanups = *(char **)(buffer + FREE_WORD); }
// Runs what the functions above have to clean up, then what it is given.
void __lasm_unwind_all(void (*then)(void *), void *with);
_Noreturn void __lasm_quit(void *value)
{
    char *buffer = __lasm_cleanups;
    mine()->value = value;
    if (buffer) {
        __lasm_cleanups = *(char **)(buffer + FREE_WORD);
        longjmp(buffer, 1);
    }
    __lasm_leave_thread(value);
}
_Noreturn void __pthread_unwind_next(char *buffer) { __lasm_quit(mine()->value); }
_Noreturn void pthread_exit(void *value)
{
    mine()->deaf = 1;
    __lasm_unwind_all((void (*)(void *))__lasm_quit, value);
    __lasm_quit(value);
}
void pthread_testcancel(void)
{
    thread *t = mine();
    if (t->cancelled && !t->deaf)
        pthread_exit((void *)-1);
}
int pthread_cancel(long id)
{
    SHARED;
    thread *t = __lasm_thread(id);
    if (!t)
        return ESRCH;
    __lasm_on_wait = pthread_testcancel;
    t->cancelled = 1;
    if (t != mine())
        call(SYS_THREAD, INTERRUPT, t == &__lasm_main ? 0 : (long)t, 0);
    return 0;
}
int raise(int signal);
int __lasm_tell(long thread, int signal);
int pthread_kill(long id, int signal)
{
    thread *t = __lasm_thread(id);
    if (!t)
        return ESRCH;
    if ((unsigned)signal > 64)
        return EINVAL;
    if (signal && t == mine())
        raise(signal);
    else if (signal)
        __lasm_tell(t == &__lasm_main ? 0 : (long)t, signal);
    return 0;
}
int pthread_setcancelstate(int state, int *old)
{
    thread *t = mine();
    if ((unsigned)state > 1)
        return EINVAL;
    if (old)
        *old = t->deaf;
    t->deaf = state;
    return 0;
}
int pthread_setcanceltype(int type, int *old)
{
    // One that may end at any moment still ends only where it waits.
    static __thread int __lasm_cancel_type;
    if (old)
        *old = __lasm_cancel_type;
    __lasm_cancel_type = type;
    return 0;
}

int pthread_attr_init(size_t *with)
{
    with[0] = with[1] = 0;
    return 0;
}
int pthread_attr_destroy(size_t *with) { return 0; }
int pthread_attr_setdetachstate(size_t *with, int state)
{
    if ((unsigned)state > 1)
        return EINVAL;
    with[0] = state;
    return 0;
}
int pthread_attr_getdetachstate(const size_t *with, int *state)
{
    *state = with[0];
    return 0;
}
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
int sched_yield(void)
{
    return call(SYS_YIELD, 0, 0, 0);
}
int pthread_yield(void) { return sched_yield(); }
int __lasm_processors(void) { return call(SYS_THREAD, PROCESSORS, 0, 0); }

// The count, and who waits.
int sem_init(int *s, int shared, unsigned n)
{
    s[0] = n;
    s[1] = 0;
    return 0;
}
int sem_destroy(int *s) { return 0; }
int sem_post(int *s)
{
    SHARED;
    ++*s;
    if (s[1])
        wake(s, 1);
    return 0;
}
int sem_getvalue(int *s, int *to)
{
    SHARED;
    *to = *s;
    return 0;
}
int sem_trywait(int *s)
{
    SHARED;
    if (*s <= 0) {
        __lasm_errno = EAGAIN;
        return -1;
    }
    --*s;
    return 0;
}
int sem_clockwait(int *s, int clock, const timespec *t)
{
    pthread_testcancel();
    while (sem_trywait(s)) {
        if (t && bad(t)) {
            __lasm_errno = EINVAL;
            return -1;
        }
        s[1]++;
        int code = __lasm_futex(s, 0, clock, t);
        s[1]--;
        if (code == EINTR)
            pthread_testcancel();
        if (code == EDEADLK || code == ETIMEDOUT || code == EINTR) {
            __lasm_errno = code;
            return -1;
        }
    }
    return 0;
}
int sem_wait(int *s) { return sem_clockwait(s, 1, 0); }
int sem_timedwait(int *s, const timespec *t) { return sem_clockwait(s, 0, t); }

// C11's names for the same things.
enum { DONE, BUSY, FAILED, NO_MEMORY, TOO_LATE };
INLINE int told(int code)
{
    return !code ? DONE : code == EBUSY ? BUSY : code == ETIMEDOUT ? TOO_LATE : code == ENOMEM || code == EAGAIN ? NO_MEMORY : FAILED;
}
int thrd_create(long *to, int (*f)(void *), void *give) { return told(pthread_create(to, 0, (void *(*)(void *))f, give)); }
int thrd_join(long id, int *value)
{
    void *was = 0;
    int code = pthread_join(id, &was);
    if (value && !code)
        *value = (int)(long)was;
    return told(code);
}
int thrd_detach(long id) { return told(pthread_detach(id)); }
long thrd_current(void) { return pthread_self(); }
int thrd_equal(long a, long b) { return a == b; }
void thrd_yield(void) { sched_yield(); }
_Noreturn void thrd_exit(int value) { pthread_exit((void *)(long)value); }
int thrd_sleep(const timespec *t, timespec *left) { return clock_nanosleep(0, 0, t, left) ? -1 : 0; }
int mtx_init(mutex *m, int kind) { return pthread_mutex_init(m, &(int){ kind & 1 }); }
void mtx_destroy(mutex *m) { }
int mtx_lock(mutex *m) { return told(pthread_mutex_lock(m)); }
int mtx_trylock(mutex *m) { return told(pthread_mutex_trylock(m)); }
int mtx_timedlock(mutex *m, const timespec *t) { return told(pthread_mutex_timedlock(m, t)); }
int mtx_unlock(mutex *m) { return told(pthread_mutex_unlock(m)); }
int cnd_init(cond *c) { return pthread_cond_init(c, 0); }
void cnd_destroy(cond *c) { }
int cnd_signal(cond *c) { return pthread_cond_signal(c); }
int cnd_broadcast(cond *c) { return pthread_cond_broadcast(c); }
int cnd_wait(cond *c, mutex *m) { return told(pthread_cond_wait(c, m)); }
int cnd_timedwait(cond *c, mutex *m, const timespec *t) { return told(pthread_cond_timedwait(c, m, t)); }
int tss_create(unsigned *to, void (*end)(void *)) { return told(pthread_key_create(to, end)); }
void tss_delete(unsigned n) { pthread_key_delete(n); }
void *tss_get(unsigned n) { return pthread_getspecific(n); }
int tss_set(unsigned n, void *value) { return told(pthread_setspecific(n, value)); }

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
UNTIL(__pthread_rwlock_timedrdlock64, pthread_rwlock_timedrdlock, rwlock)
UNTIL(__pthread_rwlock_timedwrlock64, pthread_rwlock_timedwrlock, rwlock)
UNTIL(__sem_timedwait64, sem_timedwait, int)
UNTIL_BY(__pthread_mutex_clocklock64, pthread_mutex_clocklock, mutex)
UNTIL_BY(__pthread_rwlock_clockrdlock64, pthread_rwlock_clockrdlock, rwlock)
UNTIL_BY(__pthread_rwlock_clockwrlock64, pthread_rwlock_clockwrlock, rwlock)
UNTIL_BY(__sem_clockwait64, sem_clockwait, int)
int __pthread_cond_clockwait64(cond *c, mutex *m, int clock, const timespec64 *t)
{
    timespec now = SHORT;
    return pthread_cond_clockwait(c, m, clock, &now);
}
int __pthread_cond_timedwait64(cond *c, mutex *m, const timespec64 *t)
{
    timespec now = SHORT;
    return pthread_cond_timedwait(c, m, &now);
}
#endif
