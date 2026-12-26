#include "base.h"

typedef void start(int argc, char **argv, char **envp);
typedef void end(void);
extern start *__preinit_array_start[], *__preinit_array_end[], *__init_array_start[], *__init_array_end[];
extern end *__fini_array_start[], *__fini_array_end[];

int main(int argc, char **argv, char **envp);
int atexit(end *f);
void __lasm_name_program(char *name);
_Noreturn void exit(int code);
void *malloc(size_t n);
void free(void *p);
int __lasm_futex(int *at, int value, int clock, const void *until);
void __lasm_wake_all(int *at);

void __lasm_finish(void)
{
    for (end **f = __fini_array_end; f != __fini_array_start;)
        (*--f)();
}

// Those after the program's name, for `wordexp`.
struct {
    int count;
    char **all;
} __lasm_given;

_Noreturn void __lasm_start(int argc, char **argv, char **envp)
{
    __lasm_given.all = argv;
    if (argc > 0) {
        __lasm_given.count = argc - 1;
        __lasm_name_program(*argv);
    }
    // Registered first, so it runs after what the program registers.
    atexit(__lasm_finish);
    for (start **f = __preinit_array_start; f != __preinit_array_end; f++)
        (*f)(argc, argv, envp);
    for (start **f = __init_array_start; f != __init_array_end; f++)
        (*f)(argc, argv, envp);
    exit(main(argc, argv, envp));
}

static int __lasm_hook(hooks **from, hook *f, void *with)
{
    hooks *last = *from;
    if (!last || last->count == 32) {
        hooks *more = malloc(sizeof *more);
        if (!more)
            return -1;
        more->before = last;
        more->count = 0;
        *from = last = more;
    }
    last->of[last->count].run = f;
    last->of[last->count++].with = with;
    return 0;
}
int __cxa_atexit(hook *f, void *with, void *library) { return __lasm_hook(&__lasm_last_hooks, f, with); }

// What a thread ends with, before anything `atexit` was given runs.
extern void (*__lasm_on_end)(void);
static __thread hooks *__lasm_last_own_hooks;
static void __lasm_end_thread(void)
{
    for (hooks *last; last = __lasm_last_own_hooks;) {
        if (last->count) {
            last->count--;
            last->of[last->count].run(last->of[last->count].with);
        } else {
            __lasm_last_own_hooks = last->before;
            free(last);
        }
    }
}
int __cxa_thread_atexit(hook *f, void *with, void *library)
{
    __lasm_on_end = __lasm_end_thread;
    return __lasm_hook(&__lasm_last_own_hooks, f, with);
}
int __cxa_thread_atexit_impl(hook *f, void *with, void *library) { return __cxa_thread_atexit(f, with, library); }

#if defined(__arm__)
int __aeabi_atexit(void *with, hook *f, void *library) { return __cxa_atexit(f, with, library); }
#endif

void *__dso_handle;

// The first byte says that a `static` in a function is ready, the next that a thread makes it.
enum { READY = 1, MAKING = 256, WANTED = 512 };
int __cxa_guard_acquire(int *guard)
{
    __atomic_thread_fence(__ATOMIC_SEQ_CST);
    while (*guard & MAKING) {
        *guard |= WANTED;
        if (__lasm_futex(guard, *guard, 1, 0) == 35)
            return 1;
    }
    if (*guard & READY)
        return 0;
    *guard = MAKING;
    return 1;
}
INLINE void leave_guard(int *guard, int now)
{
    __atomic_thread_fence(__ATOMIC_SEQ_CST);
    int wanted = *guard & WANTED;
    *guard = now;
    if (wanted)
        __lasm_wake_all(guard);
}
void __cxa_guard_release(int *guard) { leave_guard(guard, READY); }
void __cxa_guard_abort(int *guard) { leave_guard(guard, 0); }
