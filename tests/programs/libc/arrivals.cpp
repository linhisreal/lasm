// exit: 138
// Signals from other processes.
#include <errno.h>
#include <fcntl.h>
#include <pthread.h>
#include <semaphore.h>
#include <setjmp.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

static volatile sig_atomic_t last, count, sender_known, code, status;

static void note(int signal)
{
    last = signal;
    count = count + 1;
}

static void tell(int signal, siginfo_t *info, void *context)
{
    note(signal);
    sender_known = info->si_pid > 0;
    code = info->si_code;
    status = info->si_status;
}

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

static int start(void (*run)(void))
{
    fflush(stdout);
    int id = fork();
    if (!id) {
        run();
        _exit(0);
    }
    return id;
}

static int ended(int id)
{
    int how;
    while (waitpid(id, &how, 0) < 0)
        if (errno != EINTR)
            return -errno;
    return WIFEXITED(how) ? WEXITSTATUS(how) : 1000 + WTERMSIG(how);
}

static void poke(void) { nap(20); kill(getppid(), SIGUSR1); }

static void spins(void)
{
    on(SIGUSR1, note, 0);
    int child = start(poke);
    unsigned long turns = 1, sum = 0;
    double part = 1;
    while (!count) {
        turns++;
        sum = sum * 31 + turns;
        part = part / 3 + 1;
    }
    // Nothing the loop holds in registers may have changed.
    unsigned long again = 0;
    double other = 1;
    for (unsigned long i = 2; i <= turns; i++) {
        again = again * 31 + i;
        other = other / 3 + 1;
    }
    printf("spin %d %d %d, end %d\n", last == SIGUSR1, sum == again, part == other, ended(child));
}

static void waits(void)
{
    count = 0;
    int child = start(poke);
    int answer = pause();
    printf("pause %d %s, count %d, end %d\n", answer, strerror(errno), count, ended(child));

    child = start(poke);
    struct timespec t = { 5, 0 }, left = { 0, 0 };
    answer = nanosleep(&t, &left);
    printf("sleep %d %s, left %d, end %d\n", answer, strerror(errno), left.tv_sec == 4, ended(child));

    child = start(poke);
    unsigned rest = sleep(5);
    printf("rest %d, end %d\n", rest == 4 || rest == 5, ended(child));

    int ends[2];
    char byte = '-';
    pipe(ends);
    child = start(poke);
    answer = read(ends[0], &byte, 1);
    printf("read %d %s, end %d\n", answer, strerror(errno), ended(child));

    on(SIGUSR1, note, SA_RESTART);
    fflush(stdout);
    child = fork();
    if (!child) {
        nap(20);
        kill(getppid(), SIGUSR1);
        nap(20);
        write(ends[1], "x", 1);
        _exit(3);
    }
    count = 0;
    answer = read(ends[0], &byte, 1);
    printf("restarted read %d %c, count %d, end %d\n", answer, byte, count, ended(child));
    on(SIGUSR1, note, 0);
}

static int target;
static void slow(void) { nap(60); _exit(4); }
static void children(void)
{
    struct sigaction a = {};
    a.sa_sigaction = tell;
    a.sa_flags = SA_SIGINFO;
    sigaction(SIGCHLD, &a, 0);
    count = 0;
    int child = start(slow);
    pause();
    printf("child %d %d, known %d, exited %d, status %d", last == SIGCHLD, count, sender_known, code == CLD_EXITED, status);
    printf(", end %d\n", ended(child));
    child = start(slow);
    kill(child, SIGTERM);
    while (count < 2)
        pause();
    printf("child killed %d, status %d, end %d\n", code == CLD_KILLED, status, ended(child));
    signal(SIGCHLD, SIG_DFL);
}

static void masked(void)
{
    sigset_t set, before, none;
    sigemptyset(&set);
    sigaddset(&set, SIGUSR1);
    sigprocmask(SIG_BLOCK, &set, &before);
    count = 0;
    int child = start(poke);
    printf("end %d, count %d", ended(child), count);
    nap(5);
    sigpending(&none);
    printf(", pending %d", sigismember(&none, SIGUSR1));
    int answer = sigsuspend(&before);
    printf(", suspended %d %s, count %d\n", answer, strerror(errno), count);

    child = start(poke);
    siginfo_t info;
    struct timespec t = { 5, 0 };
    answer = sigtimedwait(&set, &info, &t);
    printf("waited %d %d, user %d, count %d, end %d\n", answer == SIGUSR1, info.si_pid == child, info.si_code == SI_USER, count, ended(child));
    t = (struct timespec){ 0, 1000000 };
    answer = sigtimedwait(&set, 0, &t);
    printf("nothing %d %s\n", answer, strerror(errno));
    child = start(poke);
    answer = sigwait(&set, &target);
    printf("sigwait %d %d, end %d\n", answer, target == SIGUSR1, ended(child));
    sigprocmask(SIG_SETMASK, &before, 0);
}

static sigjmp_buf back;
static void leap(int signal) { siglongjmp(back, signal); }
static void leaves(void)
{
    on(SIGUSR1, leap, 0);
    // Volatile, as anything else that changes may be lost.
    volatile int jumps = 0;
    int child;
    if (sigsetjmp(back, 1) < 100 && jumps < 60) {
        jumps++;
        child = start(poke);
        if (jumps < 3)
            for (;;)
                pause();
        else
            for (;;)
                ;
    }
    printf("jumps %d", jumps);
    int left = 0;
    while (wait(0) > 0)
        left++;
    printf(", children %d\n", left);
    on(SIGUSR1, note, 0);
}

static void outer(int signal)
{
    note(signal);
    if (signal == SIGUSR1) {
        // One handler inside another.
        kill(getpid(), SIGUSR2);
        int child = fork();
        if (!child)
            _exit(6);
        status = ended(child);
    }
}
static void nested(void)
{
    on(SIGUSR1, outer, 0);
    on(SIGUSR2, outer, 0);
    count = 0;
    int child = start(poke);
    while (count < 2)
        pause();
    nap(1);
    printf("nested %d, last %d, status %d, end %d\n", count, last == SIGUSR2, status, ended(child));
}

static void stay(void)
{
    on(SIGTERM, note, 0);
    kill(getppid(), SIGUSR2);
    while (!count)
        pause();
    _exit(40 + count);
}
static void obeys(void)
{
    on(SIGUSR2, note, 0);
    count = 0;
    int child = start(stay);
    while (!count)
        pause();
    kill(child, SIGTERM);
    printf("child caught it %d\n", ended(child));
    count = 0;
    child = start(stay);
    while (!count)
        pause();
    kill(child, SIGKILL);
    printf("nobody catches %d\n", ended(child) - 1000);
}

static sem_t ready;
static pthread_t main_thread;
static volatile pthread_t took;
static void post(int signal)
{
    took = pthread_self();
    note(signal);
    sem_post(&ready);
}
static void *worker(void *with)
{
    pthread_kill(main_thread, SIGUSR1);
    while (count < 2)
        nap(1);
    return with;
}
static void *guard(void *with)
{
    int got;
    sigwait((sigset_t *)with, &got);
    return (void *)(long)got;
}
static void threads(void)
{
    sem_init(&ready, 0, 0);
    main_thread = pthread_self();
    on(SIGUSR1, post, SA_RESTART);
    count = 0;
    pthread_t t;
    pthread_create(&t, 0, worker, 0);
    while (sem_wait(&ready))
        ;
    printf("in main %d", pthread_equal(took, main_thread));
    pthread_kill(t, SIGUSR1);
    while (sem_wait(&ready))
        ;
    printf(", in the other %d", pthread_equal(took, t));
    pthread_join(t, 0);

    // One thread waits for what the others keep out.
    sigset_t set;
    sigemptyset(&set);
    sigaddset(&set, SIGUSR1);
    pthread_sigmask(SIG_BLOCK, &set, 0);
    pthread_create(&t, 0, guard, &set);
    int child = start(poke);
    void *got;
    pthread_join(t, &got);
    printf(", guard %d, count %d, end %d\n", (long)got == SIGUSR1, count, ended(child));
    pthread_sigmask(SIG_UNBLOCK, &set, 0);
}

int main(void)
{
    spins();
    waits();
    children();
    masked();
    leaves();
    nested();
    obeys();
    threads();
    // A command's end is the business of `system` alone until it returns.
    on(SIGCHLD, note, 0);
    count = 0;
    printf("system %d\n", system("exit 7") >> 8);
    signal(SIGCHLD, SIG_DFL);
    signal(SIGUSR1, SIG_IGN);
    printf("ignored end %d\n", ended(start(poke)));
    // What nothing catches ends the first process too.
    signal(SIGUSR1, SIG_DFL);
    fflush(stdout);
    if (!fork()) {
        kill(getppid(), SIGUSR1);
        _exit(0);
    }
    for (;;)
        ;
}
