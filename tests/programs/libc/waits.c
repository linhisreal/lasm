// exit: 142
#include "libc.h"

typedef struct { int fd; short events, revents; } polled;
#if defined(__riscv) && __riscv_xlen == 32
typedef struct { i64 seconds; long micros; } span;
#else
typedef struct { long seconds, micros; } span;
#endif
typedef struct { span every, first; } timer;
int poll(polled *, unsigned long, int);
int select(int, void *, void *, void *, void *);
int pipe(int *);
int fflush(void *);
long read(int, void *, size_t);
long write(int, const void *, size_t);
int open(const char *, int, ...);
int close(int);
int usleep(unsigned);
unsigned alarm(unsigned);
unsigned ualarm(unsigned, unsigned);
int setitimer(int, const timer *, timer *);
int getitimer(int, timer *);
void (*signal(int, void (*)(int)))(int);
int pause(void);
unsigned sleep(unsigned);
int *__errno_location(void);
unsigned getuid(void);
int fsync(int);
int gethostname(char *, size_t);
int isatty(int);
int fork(void);
int waitpid(int, int *, int);
_Noreturn void _exit(int);

static volatile int rang;
static void ring(int signal) { rang += signal == 14; }

int main(void)
{
    int ends[2];
    char byte = 0;
    pipe(ends);
    polled both[3] = { { ends[0], 1, 0 }, { ends[1], 4, 0 }, { -1, 1, 9 } };
    printf("%d ", poll(both, 3, 0));
    printf("%d %d %d\n", both[0].revents, both[1].revents, both[2].revents);
    printf("%d\n", poll(both, 1, 20));
    write(ends[1], "x", 1);
    printf("%d ", poll(both, 1, -1));
    printf("%d\n", both[0].revents);
    unsigned long in[32] = { 0 }, out[32] = { 0 };
    int bits = 8 * sizeof *in;
    in[ends[0] / bits] |= 1ul << ends[0] % bits;
    out[ends[1] / bits] |= 1ul << ends[1] % bits;
    printf("%d ", select(ends[1] + 1, in, out, 0, 0));
    printf("%d %d\n", in[0] == 1ul << ends[0], out[0] == 1ul << ends[1]);
    read(ends[0], &byte, 1);
    span little = { 0, 10000 };
    printf("%d ", select(ends[0] + 1, in, 0, 0, &little));
    printf("%d\n", in[0] == 0);
    fflush(0);
    int child = fork();
    if (!child) {
        usleep(20000);
        write(ends[1], "c", 1);
        _exit(0);
    }
    both[0].events = 1;
    printf("%d ", poll(both, 1, -1));
    read(ends[0], &byte, 1);
    printf("%c\n", byte);
    waitpid(child, 0, 0);
    close(ends[1]);
    printf("%d ", poll(both, 1, -1));
    printf("%d\n", both[0].revents);
    close(ends[0]);
    printf("%d ", poll(both, 1, 0));
    printf("%d\n", both[0].revents);

    signal(14, ring);
    printf("%d ", alarm(100));
    printf("%d ", alarm(50));
    printf("%d\n", alarm(0));
    ualarm(20000, 0);
    printf("%d ", pause());
    printf("%d %d\n", *__errno_location(), rang);
    timer often = { { 0, 5000 }, { 0, 5000 } }, now;
    setitimer(0, &often, 0);
    while (rang < 4)
        ;
    getitimer(0, &now);
    printf("%d %d\n", (int)now.every.micros, now.first.seconds == 0 && now.first.micros <= 5000);
    setitimer(0, &(timer) { 0 }, 0);
    int before = rang;
    usleep(15000);
    printf("%d\n", rang == before);
    ualarm(20000, 0);
    printf("%d ", poll(0, 0, -1));
    printf("%d\n", *__errno_location());
    ualarm(20000, 0);
    printf("%d\n", poll(0, 0, 5000));

    unsigned char some[64] = { 0 };
    int random = open("/dev/urandom", 0), different = 0;
    printf("%d ", (int)read(random, some, 64));
    for (int i = 1; i < 64; i++)
        different |= some[i] != some[0];
    printf("%d\n", different);
    char name[80];
    printf("%u %d ", getuid(), gethostname(name, 80));
    printf("%d\n", isatty(random));
    signal(14, 0);
    fflush(0);
    ualarm(10000, 0);
    for (;;)
        ;
}
