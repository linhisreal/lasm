#include "libc.h"

#if __SIZEOF_POINTER__ == 8 || defined(__arm__)
typedef long seconds;
#else
typedef long long seconds;
#endif
struct tm {
    int sec, min, hour, day, month, year, weekday, yearday, dst;
#ifndef __riscv
    long offset;
    const char *zone;
#endif
};
struct tm *gmtime(const seconds *);
struct tm *localtime_r(const seconds *, struct tm *);
seconds mktime(struct tm *);
seconds timegm(struct tm *);
size_t strftime(char *, size_t, const char *, const struct tm *);
char *asctime(const struct tm *);
char *ctime(const seconds *);

int main(void)
{
    static const seconds times[] = { 0, -1, 951782400, 1709210096, 1735603200, 2147483647, -2147483647 - 1,
        -1234567890 };
    char text[200], small[4];
    for (int i = 0; i < sizeof times / sizeof *times; i++) {
        struct tm t = *gmtime(&times[i]);
        printf("%d-%d-%d %d:%d:%d %d %d %d\n", t.year, t.month, t.day, t.hour, t.min, t.sec, t.weekday,
            t.yearday, timegm(&t) == times[i]);
        strftime(text, sizeof text, "%a %A %b %B %C %d %D %e %F %g %G %H %I %j %k %l %m %M %p %P %r", &t);
        puts(text);
        strftime(text, sizeof text, "%R %s %S %T %u %U %V %w %W %x %X %y %Y %z %% %c", &t);
        puts(text);
    }
    struct tm t = { 75, -3, 50, 31, 13, 123 };
    long at = mktime(&t);
    printf("%ld %s", at, asctime(&t));
    printf("%s", ctime(&times[3]));
    localtime_r(&times[3], &t);
    printf("%d", (int)strftime(text, sizeof text, "[%-d|%_m|%5Y|%^a|%#p|%010j|%Ey]", &t));
    printf(" %s %d\n", text, (int)strftime(small, 4, "%Y", &t));
    return 0;
}
