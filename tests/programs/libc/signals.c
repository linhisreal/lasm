// exit: 134
#include "libc.h"

typedef void handler(int);
typedef struct {
    unsigned long bits[128 / sizeof(long)];
} set;
struct action {
    void *run;
    set mask;
    int flags;
    void (*restorer)(void);
};
handler *signal(int, handler *);
int raise(int);
int kill(int, int);
int getpid(void);
int sigaction(int, const struct action *, struct action *);
int sigemptyset(set *);
int sigfillset(set *);
int sigaddset(set *, int);
int sigdelset(set *, int);
int sigismember(const set *, int);
int sigprocmask(int, const set *, set *);
int sigpending(set *);
_Noreturn void abort(void);
int *__errno_location(void);

int fflush(void *);
int level, raised;
void nested(int which)
{
    printf("%*s> %d\n", 2 * level++, "", which);
    if (which == 10 && raised++ < 2)
        raise(10), raise(12);
    printf("%*s< %d\n", 2 * --level, "", which);
}
void told(int which, int *info, void *context)
{
    printf("told %d %d %d\n", which, info[0], info[2] == -6);
}
void last(int which)
{
    printf("last %d\n", which);
    fflush(0);
}

int main(void)
{
    set some, old, waiting;
    printf("%d %d\n", signal(10, nested) == 0, signal(12, nested) == 0);
    printf("%d\n", signal(10, nested) == nested);
    raise(10);

    struct action a = { told, { { 0 } }, 4 }, before;
    printf("%d", sigaction(12, &a, &before));
    printf(" %d\n", before.run == nested);
    raise(12);
    a.flags = 4 | (int)0x80000000;
    sigaction(12, &a, 0);
    kill(getpid(), 12);
    sigaction(12, 0, &before);
    printf("%d\n", before.run == 0);

    sigemptyset(&some);
    sigaddset(&some, 10);
    sigaddset(&some, 40);
    printf("%d %d %d\n", sigismember(&some, 10), sigismember(&some, 11), sigismember(&some, 40));
    int refused = sigaddset(&some, 0);
    printf("%d %d\n", refused, *__errno_location());
    signal(40, nested);
    printf("%d\n", sigprocmask(0, &some, 0));
    raise(10);
    raise(40);
    raise(10);
    sigpending(&waiting);
    printf("waiting %d %d %d\n", sigismember(&waiting, 10), sigismember(&waiting, 11),
           sigismember(&waiting, 40));
    sigdelset(&some, 40);
    sigprocmask(1, &some, &old);
    printf("%d %d\n", sigismember(&old, 10), sigismember(&old, 40));
    signal(40, (handler *)1);
    sigpending(&waiting);
    printf("waiting %d\n", sigismember(&waiting, 40));

    // SIGKILL can't be caught, SIGCHLD does nothing by itself.
    refused = signal(9, nested) == (handler *)-1;
    printf("%d %d\n", refused, *__errno_location());
    printf("%d %d %d\n", raise(17), raise(0), raise(99));
    signal(15, (handler *)1);
    printf("%d\n", raise(15));
    signal(6, last);
    abort();
}
