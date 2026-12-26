#include "libc.h"

int dprintf(int, const char *, ...);
int asprintf(char **, const char *, ...);
int vasprintf(char **, const char *, va_list);
int vdprintf(int, const char *, va_list);
double drand48(void);
long lrand48(void), mrand48(void);
void srand48(long);
double erand48(unsigned short *);
long nrand48(unsigned short *), jrand48(unsigned short *);
unsigned short *seed48(unsigned short *);
void lcong48(unsigned short *);
int rand_r(unsigned *);
long sysconf(int);
int getpagesize(void);
void *mmap64(void *, size_t, int, int, int, long long);
void *mremap(void *, size_t, size_t, int, ...);
int munmap(void *, size_t), mprotect(void *, size_t, int);
int *__errno_location(void);
int usleep(unsigned);
unsigned sleep(unsigned);
#if __SIZEOF_POINTER__ == 8 || defined(__arm__)
struct time {
    long sec, nsec;
};
#else
struct time {
    long long sec;
    long nsec;
};
#endif
int nanosleep(const struct time *, struct time *);
int clock_nanosleep(int, int, const struct time *, struct time *);
int clock_gettime(int, struct time *);

int through(int fd, char **to, const char *format, ...)
{
    va_list args;
    __builtin_va_start(args, format);
    int n = to ? vasprintf(to, format, args) : vdprintf(fd, format, args);
    __builtin_va_end(args);
    return n;
}

double since(struct time from)
{
    struct time now;
    clock_gettime(1, &now);
    return now.sec - from.sec + (now.nsec - from.nsec) / 1e9;
}

int fflush(void *);
int main(void)
{
    char *text;
    fflush(0);
    printf("%d\n", dprintf(1, "%s %5.2f\n", "direct", 3.14159));
    int size = asprintf(&text, "%d-%s-%x", 42, "answer", 255);
    printf("%d %s\n", size, text);
    free(text);
    printf("%d\n", asprintf(&text, "%0300d", 7));
    printf("%d %c\n", (int)strlen(text), text[299]);
    free(text);
    fflush(0);
    printf("%d\n", through(1, 0, "[%d]\n", 5));
    printf("%d\n", through(0, &text, "<%s>", ""));
    puts(text);

    for (int turn = 0; turn < 2; turn++) {
        printf("%.17g", drand48());
        printf(" %ld", lrand48());
        printf(" %ld\n", mrand48());
        srand48(-12345);
    }
    unsigned short own[3] = { 1, 2, 3 }, *before, rule[7] = { 9, 8, 7, 5, 0, 1, 11 };
    printf("%.17g", erand48(own));
    printf(" %ld", nrand48(own));
    printf(" %ld", jrand48(own));
    printf(" %d\n", own[1]);
    before = seed48(own);
    printf("%d %d %d\n", before[0], before[1], before[2]);
    lcong48(rule);
    printf("%.17g", drand48());
    printf(" %ld\n", mrand48());
    unsigned seed = 2024;
    for (int i = 0; i < 4; i++)
        printf("%d ", rand_r(&seed));
    printf("%u\n", seed);

    printf("%d %d %d %d\n", (int)sysconf(30), getpagesize(), (int)sysconf(2), (int)sysconf(60));
    printf("%d %d\n", sysconf(84) >= 1, sysconf(85) > 16);
    *__errno_location() = 0;
    int none = sysconf(-1);
    printf("%d %d\n", none, *__errno_location());

    int *pages = mmap64(0, 8192, 3, 0x22, -1, 0);
    printf("%d %d\n", (int)((size_t)pages % 4096), pages[2047]);
    pages[0] = 77;
    pages = mremap(pages, 8192, 65536, 1);
    printf("%d %d\n", pages[0], pages[16383]);
    printf("%d", mprotect(pages, 4096, 1));
    printf(" %d", pages[0]);
    printf(" %d", mprotect(pages, 4096, 3));
    pages[0]++;
    printf(" %d", pages[0]);
    printf(" %d\n", munmap(pages, 65536));
    void *bad = mmap64(0, 4096, 3, 0x22, -1, 5);
    printf("%d %d\n", bad == (void *)-1, *__errno_location());

    struct time start, wait = { 0, 20000000 };
    clock_gettime(1, &start);
    printf("%d", nanosleep(&wait, 0));
    printf(" %d\n", since(start) >= 0.02);
    printf("%d %d", usleep(10000), sleep(0));
    printf(" %d\n", since(start) >= 0.03);
    wait = start;
    wait.nsec += 50000000;
    if (wait.nsec >= 1000000000)
        wait.nsec -= 1000000000, wait.sec++;
    printf("%d", clock_nanosleep(1, 1, &wait, 0));
    printf(" %d\n", since(start) >= 0.05);
    clock_gettime(0, &wait);
    printf("%d\n", clock_nanosleep(0, 1, &wait, 0));
    wait.nsec = 1000000000;
    none = nanosleep(&wait, 0);
    printf("%d %d %d\n", none, *__errno_location(), clock_nanosleep(3, 0, &wait, 0));
    return 0;
}
