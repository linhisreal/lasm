#include "libc.h"

#if __SIZEOF_POINTER__ == 8 || defined(__arm__)
typedef long seconds;
#else
typedef long long seconds;
#endif
struct timespec {
    seconds sec;
    long nsec;
};
struct timeval {
    seconds sec;
    int usec;
};
int clock_gettime(int, struct timespec *);
int gettimeofday(struct timeval *, void *);
int timespec_get(struct timespec *, int);
seconds time(seconds *);
long clock(void);
double difftime(seconds, seconds);

int main(void)
{
    struct timespec a, b;
    struct timeval day;
    seconds now = 0, same = time(&now);
    printf("%d %d\n", now == same, now > 1700000000);
    printf("%d", clock_gettime(0, &a));
    printf(" %d %d\n", a.sec >= now && a.sec <= now + 5, a.nsec >= 0 && a.nsec < 1000000000);
    printf("%d", gettimeofday(&day, 0));
    printf(" %d %d\n", day.sec >= a.sec && day.sec <= a.sec + 5, day.usec >= 0 && day.usec < 1000000);
    int back = 0;
    clock_gettime(1, &a);
    for (int i = 0; i < 200; i++) {
        clock_gettime(1, &b);
        back += b.sec < a.sec || b.sec == a.sec && b.nsec < a.nsec;
        a = b;
    }
    printf("%d %d\n", back, clock_gettime(99, &a));
    long start = clock();
    printf("%d %d\n", start >= 0, clock() - start < 1000000);
    printf("%d %g\n", timespec_get(&a, 1), difftime(now + 90, now));
    return 0;
}
