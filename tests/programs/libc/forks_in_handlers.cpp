// exit: 0
// Processes made inside a signal's handler that return from it.
#include <errno.h>
#include <pthread.h>
#include <setjmp.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

static volatile sig_atomic_t count, copy, status;

static void on(int signal, void (*run)(int), int flags)
{
    struct sigaction a = {};
    a.sa_handler = run;
    a.sa_flags = flags;
    sigaction(signal, &a, 0);
}
static void nap(int ms)
{
    struct timespec t = { ms / 1000, ms % 1000 * 1000000 };
    while (nanosleep(&t, &t) && errno == EINTR)
        ;
}
static int ended(int id)
{
    int how;
    while (waitpid(id, &how, 0) < 0)
        if (errno != EINTR)
            return -errno;
    return WIFEXITED(how) ? WEXITSTATUS(how) : 1000 + WTERMSIG(how);
}

// Both go on where the signal came, the child first.
static void splits(int signal)
{
    int before = errno;
    count = count + 1;
    fflush(stdout);
    int id = fork();
    if (!id)
        copy = copy + 1;
    else
        status = ended(id);
    errno = before;
}
static int poker;
static void poke(int signal, int ms, int stays = 0)
{
    count = 0;
    fflush(stdout);
    poker = fork();
    if (!poker) {
        nap(ms);
        kill(getppid(), signal);
        nap(stays);
        _exit(0);
    }
}
static void done(void)
{
    if (copy) {
        printf(", in the child\n");
        fflush(stdout);
        _exit(30 + copy);
    }
    printf(", child %d, end %d\n", status, ended(poker));
}

static void spins(void)
{
    on(SIGUSR1, splits, 0);
    poke(SIGUSR1, 20);
    unsigned long turns = 1, sum = 0;
    double part = 1;
    long double most = 1;
    while (!count) {
        turns++;
        sum = sum * 31 + turns;
        part = part / 3 + 1;
        most = most / 7 + turns;
    }
    unsigned long again = 0;
    double other = 1;
    long double rest = 1;
    for (unsigned long i = 2; i <= turns; i++) {
        again = again * 31 + i;
        other = other / 3 + 1;
        rest = rest / 7 + i;
    }
    printf("spin %d %d %d", sum == again, part == other, most == rest);
    done();
}

static void waits(void)
{
    poke(SIGUSR1, 20);
    int answer = pause();
    printf("pause %d %s", answer, strerror(errno));
    done();

    poke(SIGUSR1, 20);
    struct timespec t = { 5, 0 }, left = { 0, 0 };
    answer = nanosleep(&t, &left);
    printf("sleep %d %s, left %d", answer, strerror(errno), left.tv_sec == 4);
    done();

    int ends[2];
    char byte = '-';
    pipe(ends);
    poke(SIGUSR1, 20);
    answer = read(ends[0], &byte, 1);
    printf("read %d %s", answer, strerror(errno));
    done();

    poke(SIGUSR1, 20);
    static char many[100000];
    answer = write(ends[1], many, sizeof many);
    printf("write %d", answer);
    done();
    for (int left = answer; left > 0;)
        left -= read(ends[0], many, sizeof many);

    on(SIGUSR1, splits, SA_RESTART);
    fflush(stdout);
    count = 0;
    poker = fork();
    if (!poker) {
        nap(20);
        kill(getppid(), SIGUSR1);
        nap(60);
        write(ends[1], "xy", 2);
        _exit(0);
    }
    // The parent waits in the handler until the child has read one of the two.
    answer = read(ends[0], &byte, 1);
    printf("restarted read %d %c, count %d", answer, byte, count);
    done();

    poke(SIGUSR1, 20, 60);
    int how;
    answer = waitpid(poker, &how, 0);
    if (copy) {
        printf("restarted wait %d %s", answer, strerror(errno));
        done();
    }
    printf("restarted wait %d, child %d\n", answer == poker, status);
    on(SIGUSR1, splits, 0);
}

static volatile int depth, deepest;
static void within(int signal)
{
    int own = 100 * signal, before = depth;
    depth++;
    if (signal == SIGUSR1) {
        int id = fork();
        if (!id) {
            kill(getppid(), SIGUSR2);
            _exit(0);
        }
        while (!deepest)
            nap(5);
        int answer = ended(id);
        printf("middle %d %d, waited %d, depth %d\n", own == 100 * SIGUSR1, before, copy ? answer == -ECHILD : answer, depth);
        fflush(stdout);
    } else {
        deepest = 1;
        splits(signal);
    }
    depth--;
}
static void nested(void)
{
    on(SIGUSR1, within, 0);
    on(SIGUSR2, within, 0);
    deepest = 0;
    poke(SIGUSR1, 20);
    while (!deepest || depth)
        pause();
    printf("nested %d", depth);
    done();
}

static sigjmp_buf outside, between;
static void leaps(int signal)
{
    splits(signal);
    if (copy)
        siglongjmp(outside, 5);
}
static void inner(int signal)
{
    splits(signal);
    if (copy)
        siglongjmp(between, 6);
}
static void outer(int signal)
{
    volatile int here = 77;
    int value = sigsetjmp(between, 1);
    if (!value) {
        poke(SIGUSR2, 20);
        while (!count)
            pause();
        ended(poker);
    }
    printf("between %d %d\n", value, here);
    fflush(stdout);
}
static void leaves(void)
{
    on(SIGUSR1, leaps, 0);
    int value = sigsetjmp(outside, 1);
    if (!value) {
        poke(SIGUSR1, 20);
        while (!count)
            ;
    }
    sigset_t now;
    sigprocmask(SIG_BLOCK, 0, &now);
    printf("leaped %d, masked %d", value, sigismember(&now, SIGUSR1));
    done();

    on(SIGUSR1, outer, 0);
    on(SIGUSR2, inner, 0);
    poke(SIGUSR1, 20);
    int first = poker;
    pause();
    poker = first;
    printf("out again");
    done();
}

static void again(void)
{
    // A child that came back gets signals like any other, and makes children itself.
    on(SIGUSR1, splits, 0);
    poke(SIGUSR1, 20);
    while (!count)
        ;
    if (copy) {
        poke(SIGUSR1, 20);
        int answer = pause();
        printf("again %d %s, copies %d", answer, strerror(errno), copy);
        if (copy == 2)
            done();
        int end = ended(poker);
        printf(", grandchild %d, end %d\n", status, end);
        fflush(stdout);
        _exit(9);
    }
    printf("first");
    done();
}

static __thread int own;
static void *works(void *with)
{
    own = 8;
    poke(SIGUSR2, 20);
    unsigned long long sum = 0, turns = 0;
    while (!count)
        sum += ++turns;
    printf("thread %d %d", own, sum == turns * (turns + 1) / 2);
    done();
    return with;
}
static void threads(void)
{
    on(SIGUSR2, splits, 0);
    sigset_t set;
    sigemptyset(&set);
    sigaddset(&set, SIGUSR2);
    pthread_t t;
    pthread_create(&t, 0, works, 0);
    // Only the other thread takes it.
    pthread_sigmask(SIG_BLOCK, &set, 0);
    void *got;
    pthread_join(t, &got);
    printf("joined %d\n", got == 0);
}

int main(void)
{
    spins();
    waits();
    nested();
    leaves();
    again();
    threads();
}
