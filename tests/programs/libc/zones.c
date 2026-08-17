#include "libc.h"

#if __SIZEOF_POINTER__ == 8 || defined(__arm__)
typedef long seconds;
#else
typedef i64 seconds;
#endif
struct tm {
    int sec, min, hour, day, month, year, weekday, yearday, dst;
#ifndef __riscv
    long offset;
    const char *zone;
#endif
};
#ifdef __arm__
#define TIME i64
struct tm *__localtime64(const TIME *);
struct tm *__gmtime64(const TIME *);
TIME __mktime64(struct tm *);
#define localtime __localtime64
#define gmtime __gmtime64
#define mktime __mktime64
#else
#define TIME seconds
struct tm *localtime(const TIME *);
struct tm *gmtime(const TIME *);
TIME mktime(struct tm *);
#endif
size_t strftime(char *, size_t, const char *, const struct tm *);
int setenv(const char *, const char *, int);
void tzset(void);
extern char *tzname[2];
extern long timezone;
extern int daylight;

static const char *zones[] = { "UTC0", "EST5EDT,M3.2.0,M11.1.0", "CET-1CEST,M3.5.0,M10.5.0/3",
    "AEST-10AEDT,M10.1.0,M4.1.0/3", "<+0330>-3:30", "NZST-12NZDT,M9.5.0,M4.1.0/3",
    "<-03>3<-02>,M3.5.0/-2,M10.5.0/-1", "GMT0BST,M3.5.0/1,M10.5.0", "ABC5:15:30DEF3,J60/0,300/12:30", ":IST-5:30",
    "9bad", "Foo/Bar" };
// Both sides of the changes in the zones above.
static const long times[] = { 0, 951782400, 1111885199, 1111885200, 1711846799, 1711846800, 1710053999, 1710054000,
    1730005200, 1730611799, 1730615400, 1712415600, 1728144000, 2000000000 };

static void put(const char *what, const struct tm *t)
{
    char text[80];
    strftime(text, sizeof text, "%Y-%m-%d %H:%M:%S %Z %z %j", t);
    printf("%s %s %d\n", what, text, t->dst);
}

int main(void)
{
    for (int i = 0; i < sizeof zones / sizeof *zones; i++) {
        setenv("TZ", zones[i], 1);
        tzset();
        printf("%s: %s %s %ld %d\n", zones[i], tzname[0], tzname[1], timezone, daylight != 0);
        for (int k = 0; k < sizeof times / sizeof *times; k++) {
            TIME at = times[k];
            struct tm t = *localtime(&at);
            put(" ", &t);
            t.month += 5;
            t.dst = 0;
            printf("  %lld", (i64)mktime(&t));
            printf(" %d %d\n", t.hour, t.dst);
        }
        struct tm t = { 0, 30, 12, 32, 6, 124, 0, 0, -1 };
        printf("  %lld", (i64)mktime(&t));
        put("", &t);
        TIME now = 1720000000;
        printf("  %d\n", gmtime(&now)->hour);
    }
    return 0;
}
