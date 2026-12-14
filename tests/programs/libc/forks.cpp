#include <cerrno>
#include <cfenv>
#include <cstdio>
#include <cstdlib>
#include <pthread.h>
#include <sched.h>
#include <sys/wait.h>
#include <unistd.h>

// The headers for rv32 are ARM's, and without float registers it always rounds to nearest.
#ifdef __riscv
#ifdef __riscv_flen
#define FE_UPWARD 3
#define FE_DOWNWARD 2
#else
#define FE_UPWARD 0
#define FE_DOWNWARD 0
#define ROUNDED(test) 1
#endif
#endif
#ifndef ROUNDED
#define ROUNDED(test) (test)
#endif

// `fork` where more than the memory has to come along.
static thread_local int own = 1;
static pthread_mutex_t lock = PTHREAD_MUTEX_INITIALIZER;
static volatile int beats;

static void before() { puts("before"), fflush(stdout); }
static int parents;
static void parent() { parents++; }
static void inside() { puts("inside"), fflush(stdout); }
static void outer() { puts("outer"), fflush(stdout); }

static void finish(int id)
{
    int status = 0;
    waitpid(id, &status, 0);
    printf("status %d %d\n", WIFEXITED(status), WEXITSTATUS(status));
    fflush(stdout);
}
static void *grandchild(void *)
{
    own += 5;
    return (void *)(long)own;
}
static void *worker(void *with)
{
    own = 40;
    fesetround(FE_UPWARD);
    int id = fork();
    if (!id) {
        volatile double one = 1, three = 3;
        printf("own %d round %d %d self %d busy %d\n", own, fegetround() == FE_UPWARD, ROUNDED(one / three * three > 1),
            pthread_self() == (pthread_t)*(pthread_t *)with, pthread_mutex_trylock(&lock) == EBUSY);
        // The other threads are not here, and new ones may start.
        int before = beats;
        for (int i = 0; i < 1000; i++)
            sched_yield();
        printf("still %d\n", beats == before);
        void *value;
        pthread_t t;
        pthread_create(&t, 0, grandchild, 0);
        pthread_join(t, &value);
        printf("grandchild %ld own %d\n", (long)value, own);
        char *more = (char *)malloc(200000);
        printf("heap %d\n", more != nullptr);
        int inner = fork();
        if (!inner) {
            printf("inner own %d\n", own);
            exit(9);
        }
        finish(inner);
        // The last thread ends the process.
        return 0;
    }
    finish(id);
    printf("parent own %d\n", own);
    return 0;
}

static void *tick(void *)
{
    while (beats >= 0) {
        if (beats < 1000000)
            beats = beats + 1;
        sched_yield();
    }
    return 0;
}

int main()
{
    fesetround(FE_DOWNWARD);
    fflush(stdout);
    int plain = fork();
    if (!plain) {
        printf("round %d\n", fegetround() == FE_DOWNWARD);
        exit(4);
    }
    finish(plain);
    pthread_atfork(before, parent, inside);
    pthread_atfork(0, 0, outer);
    pthread_t ticks;
    pthread_create(&ticks, 0, tick, 0);
    pthread_mutex_lock(&lock);
    pthread_t t;
    pthread_create(&t, 0, worker, &t);
    pthread_join(t, 0);
    pthread_mutex_unlock(&lock);
    int id = fork();
    if (!id) {
        puts("from the first");
        fflush(stdout);
        pthread_exit(0);
    }
    finish(id);
    beats = -1;
    pthread_join(ticks, 0);
    printf("%d parents\n", parents);
}
