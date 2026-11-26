#include "base.h"

typedef void start(int argc, char **argv, char **envp);
typedef void end(void);
extern start *__preinit_array_start[], *__preinit_array_end[], *__init_array_start[], *__init_array_end[];
extern end *__fini_array_start[], *__fini_array_end[];

int main(int argc, char **argv, char **envp);
int atexit(end *f);
_Noreturn void exit(int code);
void *malloc(size_t n);

void __lasm_finish(void)
{
    for (end **f = __fini_array_end; f != __fini_array_start;)
        (*--f)();
}

_Noreturn void __lasm_start(int argc, char **argv, char **envp)
{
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
    if (last->count == 32) {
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

// The program's one thread ends before anything `atexit` was given runs.
extern void (*__lasm_on_end)(void);
static hooks __lasm_own_hooks, *__lasm_last_own_hooks = &__lasm_own_hooks;
static void __lasm_end_thread(void)
{
    for (hooks *last; last = __lasm_last_own_hooks, last->count || last->before;) {
        if (last->count) {
            last->count--;
            last->of[last->count].run(last->of[last->count].with);
        } else {
            __lasm_last_own_hooks = last->before;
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

int __cxa_guard_acquire(char *guard)
{
    // The first byte says that a `static` in a function is ready.
    return !*guard;
}
void __cxa_guard_release(char *guard) { *guard = 1; }
void __cxa_guard_abort(char *guard) {}
