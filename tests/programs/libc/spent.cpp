// exit: 0
#include <errno.h>
#include <initializer_list>
#include <signal.h>
#include <stdio.h>
#include <string.h>
#include <sys/resource.h>
#include <sys/time.h>
#include <sys/times.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

static volatile int rung[32];
static volatile unsigned work;
static void ring(int signal) { rung[signal]++; }
static double at(clockid_t clock)
{
    timespec t;
    clock_gettime(clock, &t);
    return t.tv_sec + t.tv_nsec / 1e9;
}
static double seconds(timeval t) { return t.tv_sec + t.tv_usec / 1e6; }
static void spin(double enough)
{
    double from = at(CLOCK_PROCESS_CPUTIME_ID);
    while (at(CLOCK_PROCESS_CPUTIME_ID) - from < enough)
        for (int i = 0; i < 500; i++)
            work += i;
}
static const char *about(double got, double want) { return got > want * 0.8 - 0.005 && got < want * 2 + 0.05 ? "right" : "wrong"; }

int main()
{
    setvbuf(stdout, 0, _IONBF, 0);
    double real = at(CLOCK_MONOTONIC), used = at(CLOCK_PROCESS_CPUTIME_ID);
    clock_t before = clock();
    usleep(150000);
    printf("asleep: %d, used %d, clock %d\n", at(CLOCK_MONOTONIC) - real >= 0.15, at(CLOCK_PROCESS_CPUTIME_ID) - used < 0.1,
        clock() - before < CLOCKS_PER_SEC / 10);
    spin(0.05);
    printf("busy: %s\n", about(at(CLOCK_PROCESS_CPUTIME_ID) - used, 0.05));
    printf("thread: %d\n", at(CLOCK_THREAD_CPUTIME_ID) - used >= 0.05);

    for (int which : { ITIMER_VIRTUAL, ITIMER_PROF }) {
        int signal = which == ITIMER_VIRTUAL ? SIGVTALRM : SIGPROF;
        ::signal(signal, ring);
        itimerval once = { { 0, 0 }, { 0, 30000 } }, left;
        printf("set: %d\n", setitimer(which, &once, 0));
        getitimer(which, &left);
        printf("left: %d\n", left.it_value.tv_usec > 0 && left.it_value.tv_usec <= 40000);
        usleep(60000);
        printf("asleep: %d\n", rung[signal]);
        spin(0.06);
        getitimer(which, &left);
        printf("awake: %d, left %d\n", rung[signal], (int)left.it_value.tv_usec);
        itimerval often = { { 0, 10000 }, { 0, 10000 } }, none = {};
        setitimer(which, &often, 0);
        spin(0.08);
        setitimer(which, &none, &left);
        printf("often: %d, every %d\n", rung[signal] > 3, (int)left.it_interval.tv_usec);
    }
    printf("fourth: %d", setitimer((__itimer_which)3, 0, 0));
    printf(" %d\n", errno == EINVAL);

    if (!fork()) {
        printf("child starts at %d\n", at(CLOCK_PROCESS_CPUTIME_ID) < 0.05);
        spin(0.05);
        _exit(0);
    }
    rusage u;
    getrusage(RUSAGE_CHILDREN, &u);
    printf("before wait: %d\n", (int)(seconds(u.ru_utime) * 100));
    wait(0);
    getrusage(RUSAGE_CHILDREN, &u);
    printf("after: %s\n", about(seconds(u.ru_utime) + seconds(u.ru_stime), 0.05));
    getrusage(RUSAGE_SELF, &u);
    printf("own: %d\n", seconds(u.ru_utime) + seconds(u.ru_stime) > 0.25);
    tms t;
    long now = times(&t);
    printf("times: %d %d %d\n", now > 0, t.tms_utime + t.tms_stime >= 25, t.tms_cutime + t.tms_cstime >= 4);
    printf("bad: %d %d\n", getrusage((__rusage_who_t)7, &u), errno == EINVAL);

    // The timer goes on in a program that takes this one's place.
    ::signal(SIGPROF, SIG_DFL);
    if (!fork()) {
        itimerval once = { { 0, 0 }, { 0, 20000 } };
        setitimer(ITIMER_PROF, &once, 0);
        execl("/bin/sh", "sh", "-c", "while :; do :; done", (char *)0);
    }
    int status;
    wait(&status);
    printf("ended by %s\n", WTERMSIG(status) == SIGPROF ? "SIGPROF" : "something else");
}
