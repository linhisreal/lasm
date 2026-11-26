// exit: 7
#include <csignal>
#include <csetjmp>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <sys/mman.h>
#include <ucontext.h>
static sigjmp_buf back;
static volatile int count;
static void tell(int s, siginfo_t *i, void *c)
{
    printf("signal %d code %d %s\n", s, i->si_code, s == SIGSEGV ? (i->si_addr == (void *)16 ? "16" : "other") : "-");
    count++;
    siglongjmp(back, s);
}
static void plain(int s)
{
    printf("plain %d\n", s);
    siglongjmp(back, s);
}
static void last(int s)
{
    puts("bye");
    fflush(stdout);
    _Exit(7);
}
struct N {
    int a[4];
    int b;
};
__attribute__((noinline)) int load(volatile N *n) { return n->b; }
__attribute__((noinline)) int deep(N *n, int k)
{
    char b[300];
    memset(b, k, 300);
    if (k)
        return deep(n, k - 1) + b[k];
    return load(n);
}
int main()
{
    struct sigaction a {
    };
    a.sa_sigaction = tell;
    a.sa_flags = SA_SIGINFO;
    sigaction(SIGSEGV, &a, 0);
    sigaction(SIGILL, &a, 0);
    sigaction(SIGTRAP, &a, 0);
    sigaction(SIGFPE, &a, 0);
    int local = 5;
    if (!sigsetjmp(back, 1))
        printf("%d\n", load(0));
    else
        printf("back %d\n", local);
    if (!sigsetjmp(back, 1))
        printf("%d\n", deep(0, 9));
    else
        puts("deep");
    if (!sigsetjmp(back, 1)) {
        void (*f)() = (void (*)())16;
        f();
    } else
        puts("jump");
    for (int i = 0; i < 300; i++)
        if (!sigsetjmp(back, 1)) {
            signal(SIGSEGV, [](int s) {
                count++;
                siglongjmp(back, 1);
            });
            load(0);
        }
    printf("%d\n", count);
    char *st = (char *)malloc(65536);
    stack_t ss{};
    ss.ss_sp = st;
    ss.ss_size = 65536;
    sigaltstack(&ss, 0);
    a.sa_sigaction = [](int s, siginfo_t *, void *) {
        char c;
        char *b = (char *)malloc(1);
        printf("own %d\n", s);
        free(b);
        siglongjmp(back, 2);
    };
    a.sa_flags = SA_SIGINFO | SA_ONSTACK;
    sigaction(SIGSEGV, &a, 0);
    if (!sigsetjmp(back, 1))
        load(0);
    signal(SIGABRT, last);
    signal(SIGSEGV, [](int) { abort(); });
    load(0);
    puts("no");
}
