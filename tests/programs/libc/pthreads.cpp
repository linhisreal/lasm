// flags: -std=gnu++20
#include <pthread.h>
#include <semaphore.h>
#include <threads.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <errno.h>
#include <time.h>
#include <unistd.h>
static pthread_mutex_t m = PTHREAD_MUTEX_INITIALIZER;
static pthread_cond_t c = PTHREAD_COND_INITIALIZER;
static pthread_key_t key;
static pthread_barrier_t bar;
static pthread_rwlock_t rw = PTHREAD_RWLOCK_INITIALIZER;
static pthread_spinlock_t spin;
static sem_t sem;
static int turn, count, games, big[5000];
static __thread int own = 3;
static __thread char buf[100];
static int freed;
static void gone(void *p) { __atomic_fetch_add(&freed, strlen((char *)p), __ATOMIC_SEQ_CST); free(p); }
static void *player(void *p)
{
    long me = (long)p;
    pthread_setspecific(key, strdup(me ? "one" : "zero"));
    for (int i = 0; i < 3; i++) {
        pthread_mutex_lock(&m);
        while (turn != me)
            pthread_cond_wait(&c, &m);
        printf("turn %ld own %d\n", me, own++);
        turn = !me;
        games++;
        pthread_cond_signal(&c);
        pthread_mutex_unlock(&m);
    }
    if (me) { while (__atomic_load_n(&turn, __ATOMIC_SEQ_CST) != 5) { usleep(100); } }
    else { sprintf(buf, "x%d", own); }
    int was = pthread_barrier_wait(&bar);
    if (was == PTHREAD_BARRIER_SERIAL_THREAD) __sync_fetch_and_add(&count, 100);
    if (!me) pthread_exit((void *)(long)own);
    return (void *)(long)(own + 40);
}
static void *adder(void *)
{
    for (int i = 0; i < 20000; i++) {
        big[i % 5000]++;
        pthread_spin_lock(&spin);
        count++;
        pthread_spin_unlock(&spin);
        char *p = (char *)malloc(i % 50 + 1);
        *p = i;
        free(p);
    }
    return 0;
}
static void clean(void *p) { printf("clean %s\n", (char *)p); }
static void *waits(void *)
{
    pthread_cleanup_push(clean, (void *)"up");
    sem_wait(&sem);
    sem_post(&sem);
    for (;;) sleep(1);
    pthread_cleanup_pop(1);
    return 0;
}
static int c11(void *p) { mtx_t *k = (mtx_t *)p; mtx_lock(k); count = -1; mtx_unlock(k); return 12; }
int main()
{
    setvbuf(stdout, 0, _IONBF, 0);
    pthread_key_create(&key, gone);
    pthread_barrier_init(&bar, 0, 3);
    pthread_t a, b;
    pthread_create(&a, 0, player, (void *)0);
    pthread_create(&b, 0, player, (void *)1);
    pthread_mutex_lock(&m);
    timespec t;
    clock_gettime(CLOCK_REALTIME, &t);
    pthread_mutex_unlock(&m);
    usleep(3000);
    while (__atomic_load_n(&games, __ATOMIC_SEQ_CST) != 6) usleep(300);
    __atomic_store_n(&turn, 5, __ATOMIC_SEQ_CST);
    int was = pthread_barrier_wait(&bar);
    if (was == PTHREAD_BARRIER_SERIAL_THREAD) __sync_fetch_and_add(&count, 100);
    void *v, *w;
    pthread_join(a, &v);
    pthread_join(b, &w);
    printf("%ld %ld %d own %d freed %d\n", (long)v, (long)w, count, own, freed);
    count = 0;
    pthread_spin_init(&spin, 0);
    pthread_t all[4];
    for (auto &x : all) pthread_create(&x, 0, adder, 0);
    for (auto &x : all) pthread_join(x, 0);
    printf("%d\n", count);
    sem_init(&sem, 0, 0);
    pthread_t k;
    pthread_create(&k, 0, waits, 0);
    sem_post(&sem);
    usleep(500);
    printf("cancel %d\n", pthread_cancel(k));
    pthread_join(k, &v);
    printf("%d\n", v == PTHREAD_CANCELED);
    pthread_mutexattr_t at;
    pthread_mutexattr_init(&at);
    pthread_mutexattr_settype(&at, PTHREAD_MUTEX_ERRORCHECK);
    pthread_mutex_t e;
    pthread_mutex_init(&e, &at);
    pthread_mutex_lock(&e);
    printf("%d\n", pthread_mutex_lock(&e) == EDEADLK);
    pthread_t q;
    pthread_create(&q, 0, [](void *p) -> void * { return (void *)(long)(pthread_mutex_unlock((pthread_mutex_t *)p) == EPERM && pthread_mutex_trylock((pthread_mutex_t *)p) == EBUSY); }, &e);
    pthread_join(q, &v);
    printf("%ld\n", (long)v);
    clock_gettime(CLOCK_REALTIME, &t);
    t.tv_nsec += 2000000;
    if (t.tv_nsec >= 1000000000) t.tv_sec++, t.tv_nsec -= 1000000000;
    pthread_mutex_lock(&m);
    printf("%d\n", pthread_cond_timedwait(&c, &m, &t) == ETIMEDOUT);
    pthread_mutex_unlock(&m);
    mtx_t mt;
    mtx_init(&mt, mtx_plain);
    thrd_t th;
    thrd_create(&th, c11, &mt);
    int code;
    thrd_join(th, &code);
    printf("%d %d\n", code, count);
    pthread_create(&q, 0, [](void *) -> void * { usleep(1000); printf("last\n"); return 0; }, 0);
    pthread_detach(q);
    pthread_exit(0);
}
