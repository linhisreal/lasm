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

int __cxa_atexit(hook *f, void *with, void *library)
{
    hooks *last = __lasm_last_hooks;
    if (last->count == 32) {
        hooks *more = malloc(sizeof *more);
        if (!more)
            return -1;
        more->before = last;
        more->count = 0;
        __lasm_last_hooks = last = more;
    }
    last->of[last->count].run = f;
    last->of[last->count++].with = with;
    return 0;
}

#if defined(__arm__)
int __aeabi_atexit(void *with, hook *f, void *library) { return __cxa_atexit(f, with, library); }
#endif

void *__dso_handle;

// The first byte says that a `static` in a function is ready.
int __cxa_guard_acquire(char *guard) { return !*guard; }
void __cxa_guard_release(char *guard) { *guard = 1; }
void __cxa_guard_abort(char *guard) {}
