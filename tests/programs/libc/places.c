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
TIME __mktime64(struct tm *);
#define localtime __localtime64
#define mktime __mktime64
#else
#define TIME seconds
struct tm *localtime(const TIME *);
TIME mktime(struct tm *);
#endif
size_t strftime(char *, size_t, const char *, const struct tm *);
int setenv(const char *, const char *, int);
void tzset(void);
extern char *tzname[2];
extern long timezone;
extern int daylight;

static const char *zones[] = { "America/New_York", "Europe/London", "Europe/Dublin", "Asia/Ho_Chi_Minh",
    "Asia/Kolkata", "Australia/Lord_Howe", "America/Sao_Paulo", "Africa/Casablanca", "Pacific/Apia",
    ":Asia/Tokyo", "EST5EDT", "UTC", "Etc/GMT+5", "Asia/Tehran", "America/St_Johns", "/no/such/file" };
static const long times[] = { -2147483647 - 1, -1633280400, -1000000000, -880218000, 0, 9972000, 120000000, 467596800,
    828234000, 1000000000, 1111885199, 1325239200, 1325325600, 1552201199, 1552201200, 1583000000, 1711846800,
    1720000000, 1730611799, 1730615400, 2000000000, 2147483647 };
static const int dates[][6] = { { 2024, 3, 10, 2, 30, 0 }, { 2024, 7, 4, 12, 0, 0 }, { 2024, 1, 31, 23, 59, 59 },
    { 2011, 12, 30, 12, 0, 0 }, { 1969, 7, 20, 20, 17, 40 }, { 1995, 14, 40, 25, 61, 61 }, { 1943, 6, 1, 0, 0, 0 },
    { 2024, 3, 31, 1, 30, 0 }, { 2090, 7, 1, 0, 0, 0 } };

static void put(const char *what, const struct tm *t)
{
    char text[80];
    strftime(text, sizeof text, "%Y-%m-%d %H:%M:%S %Z %z %j", t);
    printf("%s %s %d", what, text, t->dst);
}

int main(void)
{
    for (int i = 0; i < sizeof zones / sizeof *zones; i++) {
        setenv("TZ", zones[i], 1);
        tzset();
        printf("%s: %s %s %ld %d\n", zones[i], tzname[0], tzname[1], timezone, daylight != 0);
        for (int k = 0; k < sizeof times / sizeof *times; k++) {
            TIME at = times[k];
            put(" ", localtime(&at));
            printf(" %s %s %ld\n", tzname[0], tzname[1], timezone);
        }
        for (int k = 0; k < sizeof dates / sizeof *dates; k++)
            for (int dst = -1; dst < 2; dst++) {
                const int *d = dates[k];
                struct tm t = { d[5], d[4], d[3], d[2], d[1] - 1, d[0] - 1900, 0, 0, dst };
                TIME at = mktime(&t);
                printf(" %lld", (long long)at);
                if (at != -1)
                    put("", &t);
                printf("\n");
            }
    }
    return 0;
}
