#include "base.h"

extern int __lasm_errno;
void *memcpy(void *d, const void *s, size_t n);

#if __SIZEOF_POINTER__ == 8 || defined(__arm__)
typedef long seconds;
#else
typedef i64 seconds;
#endif
typedef struct {
    int sec, min, hour, day, month, year, weekday, yearday, dst;
#ifndef __riscv
    // newlib's struct for RISC-V has no room for these.
    long offset;
    const char *zone;
#endif
} date;

enum { EOVERFLOW = 75 };

date __lasm_date;

INLINE int leap(int year) { return !(year & 3) && (year % 100 || !(year & 15)); }

// Days from 1970 to the first of March of `year`, which starts the year here.
INLINE i64 days_before(i64 year)
{
    i64 era = (year >= 0 ? year : year - 399) / 400;
    int of_era = year - era * 400;
    return era * 146097 + of_era * 365 + of_era / 4 - of_era / 100 - 719468;
}

INLINE void name_zone(date *t, const char *zone, long offset)
{
#ifndef __riscv
    t->offset = offset;
    t->zone = zone;
#endif
}

__attribute__((noinline)) date *__lasm_split(i64 time, date *t)
{
    i64 days = time / 86400;
    int left = time - days * 86400;
    if (left < 0) {
        left += 86400;
        days--;
    }
    int weekday = (days + 4) % 7;
    i64 from = days + 719468, era = (from >= 0 ? from : from - 146096) / 146097;
    int day = from - era * 146097;
    int year = (day - day / 1460 + day / 36524 - day / 146096) / 365;
    int in_year = day - (365 * year + year / 4 - year / 100);
    int month = (5 * in_year + 2) / 153;
    i64 full = era * 400 + year + (month >= 10);
    if (full - 1900 != (int)(full - 1900)) {
        __lasm_errno = EOVERFLOW;
        return 0;
    }
    t->sec = left % 60;
    t->min = left / 60 % 60;
    t->hour = left / 3600;
    t->day = in_year - (153 * month + 2) / 5 + 1;
    t->month = month < 10 ? month + 2 : month - 10;
    t->year = full - 1900;
    t->weekday = weekday < 0 ? weekday + 7 : weekday;
    t->yearday = month < 10 ? in_year + 59 + leap(year) : in_year - 306;
    t->dst = 0;
    return t;
}

// When a zone changes its time: `kind` is `J`, `M` or 0, for days counted without February 29th,
// a weekday of a month, and days counted with it.
typedef struct {
    char kind;
    short month, week, day;
    int time;
} change;
// The local time zone: the name, offset and start of standard and of summer time.
typedef struct {
    char name[2][16];
    int offset[2];
    int summer;
    change from[2];
} zone;
zone __lasm_zone = { { "UTC", "UTC" } };
char __lasm_zone_text[64];

char *tzname[2] = { __lasm_zone.name[0], __lasm_zone.name[1] };
long timezone;
int daylight;
char *getenv(const char *name);

INLINE int digits(const char **s, int most)
{
    int n = 0;
    if (**s - '0' >= 10u)
        return -1;
    while (**s - '0' < 10u && n <= most)
        n = n * 10 + *(*s)++ - '0';
    return n > most ? -1 : n;
}

// `[+-]hh[:mm[:ss]]` in seconds, or a number no time can be.
__attribute__((noinline)) int __lasm_zone_time(const char **s)
{
    int minus = **s == '-', total = 0, unit = 3600;
    if (minus || **s == '+')
        ++*s;
    for (; unit; unit /= 60) {
        int n = digits(s, unit == 3600 ? 167 : 59);
        if (n < 0)
            return 1 << 30;
        total += n * unit;
        if (**s != ':' || unit == 1)
            break;
        ++*s;
    }
    return minus ? -total : total;
}

INLINE int zone_name(const char **s, char *to)
{
    int n = 0, quoted = **s == '<';
    const char *p = *s + quoted;
    for (;; p++) {
        int c = *p;
        if (!((c | 32) - 'a' < 26u || quoted && (c - '0' < 10u || c == '+' || c == '-')))
            break;
        if (n < 15)
            to[n++] = c;
    }
    if (n < 3 || quoted && *p++ != '>') {
        *to = 0;
        return 0;
    }
    to[n] = 0;
    *s = p;
    return 1;
}

INLINE int zone_change(const char **s, change *c)
{
    const char *p = *s;
    if (*p++ != ',')
        return 0;
    c->kind = 0;
    c->time = 7200;
    if (*p == 'M') {
        c->kind = *p++;
        c->month = digits(&p, 12);
        if (*p++ != '.')
            return 0;
        c->week = digits(&p, 5);
        if (*p++ != '.')
            return 0;
        c->day = digits(&p, 6);
        if (c->month < 1 || c->week < 1)
            return 0;
    } else {
        if (*p == 'J')
            c->kind = *p++;
        c->day = digits(&p, 365);
        if (c->kind && !c->day)
            return 0;
    }
    if (c->day < 0)
        return 0;
    if (*p == '/') {
        p++;
        c->time = __lasm_zone_time(&p);
        if (c->time == 1 << 30)
            return 0;
    }
    *s = p;
    return 1;
}

// Reads a zone as POSIX writes them. Anything else, a name from the zone files too, is UTC.
__attribute__((noinline)) void __lasm_zone_read(const char *s, zone *z)
{
    static const change usual[2] = { { 'M', 3, 2, 0, 7200 }, { 'M', 11, 1, 0, 7200 } };
    z->offset[0] = z->offset[1] = z->summer = 0;
    if (*s == ':')
        s++;
    if (!*s)
        s = "UTC0";
    z->name[0][0] = z->name[1][0] = 0;
    if (!zone_name(&s, z->name[0]))
        return;
    int west = __lasm_zone_time(&s);
    if (west == 1 << 30)
        return;
    z->offset[0] = z->offset[1] = -west;
    if (!zone_name(&s, z->name[1])) {
        for (int i = 0; i < 16; i++)
            z->name[1][i] = z->name[0][i];
        return;
    }
    z->offset[1] = z->offset[0] + 3600;
    if (*s && *s != ',') {
        west = __lasm_zone_time(&s);
        if (west != 1 << 30)
            z->offset[1] = -west;
    }
    z->summer = 1;
    if (!*s || !zone_change(&s, &z->from[0]) || !zone_change(&s, &z->from[1])) {
        z->from[0] = usual[0];
        z->from[1] = usual[1];
    }
}

void tzset(void)
{
    const char *text = getenv("TZ");
    char *kept = __lasm_zone_text;
    text = text ? text : "";
    int i = 0;
    while (i < 63 && kept[i] == text[i] && text[i])
        i++;
    if (kept[i] == text[i])
        return;
    for (i = 0; i < 63 && text[i]; i++)
        kept[i] = text[i];
    kept[i] = 0;
    __lasm_zone_read(text, &__lasm_zone);
    timezone = -__lasm_zone.offset[0];
    daylight = __lasm_zone.offset[0] != __lasm_zone.offset[1];
}

// The second of a year at which a change comes, in the time that was kept before it.
INLINE i64 changes_at(const change *c, i64 year)
{
    i64 first = days_before(year - 1) + 306, day;
    int long_year = leap(year % 400);
    if (c->kind == 'J') {
        day = first + c->day - 1 + (long_year && c->day >= 60);
    } else if (c->kind == 'M') {
        int moved = c->month < 3 ? c->month + 9 : c->month - 3;
        i64 month = days_before(year - (c->month < 3)) + (153 * moved + 2) / 5;
        int size = c->month == 2 ? 28 + long_year : 30 + ((c->month + (c->month > 7)) & 1);
        int weekday = (month + 4) % 7;
        int from = (c->day - (weekday < 0 ? weekday + 7 : weekday) + 7) % 7 + 7 * (c->week - 1);
        day = month + (from >= size ? from - 7 : from);
    } else {
        day = first + c->day;
    }
    return day * 86400 + c->time;
}

INLINE int is_summer(i64 time, i64 year, const zone *z)
{
    if (!z->summer)
        return 0;
    // Like glibc, which has no rules for earlier years.
    year = year < 1970 ? 1970 : year;
    i64 on = changes_at(&z->from[0], year) - z->offset[0];
    i64 off = changes_at(&z->from[1], year) - z->offset[1];
    return on > off ? time < off || time >= on : time >= on && time < off;
}

__attribute__((noinline)) date *__lasm_local(i64 time, date *t)
{
    const zone *z = &__lasm_zone;
    if (!__lasm_split(time, t))
        return 0;
    int summer = is_summer(time, (i64)t->year + 1900, z);
    if (!__lasm_split(time + z->offset[summer], t))
        return 0;
    t->dst = summer;
    name_zone(t, z->name[summer], z->offset[summer]);
    return t;
}

date *gmtime_r(const seconds *time, date *t)
{
    name_zone(t, "GMT", 0);
    return __lasm_split(*time, t);
}
date *localtime_r(const seconds *time, date *t)
{
    tzset();
    return __lasm_local(*time, t);
}
date *gmtime(const seconds *time) { return gmtime_r(time, &__lasm_date); }
date *localtime(const seconds *time) { return localtime_r(time, &__lasm_date); }

// Any field may be out of its range, and comes back in it.
__attribute__((noinline)) i64 __lasm_join(date *t)
{
    int month = t->month % 12, over = t->month / 12;
    if (month < 0) {
        month += 12;
        over--;
    }
    i64 year = (i64)t->year + 1900 + over - (month < 2);
    int moved = month < 2 ? month + 10 : month - 2;
    i64 days = days_before(year) + (153 * moved + 2) / 5 + t->day - 1;
    i64 time = days * 86400 + (i64)t->hour * 3600 + (i64)t->min * 60 + t->sec;
    return __lasm_split(time, t) ? time : -1;
}

// The time of a local date. `dst` says which time it is in, or below 0 that it isn't known.
__attribute__((noinline)) i64 __lasm_join_local(date *t)
{
    tzset();
    const zone *z = &__lasm_zone;
    int asked = t->dst;
    i64 at = __lasm_join(t);
    if (at == -1 && t->sec != 59)
        return -1;
    date found;
    // glibc takes summer time in a zone without it to be an hour ahead.
    i64 time = asked > 0 && !z->summer ? at - z->offset[0] - 3600 : at - z->offset[asked > 0];
    if (asked < 0 && z->summer) {
        __lasm_local(time, &found);
        i64 other = at - z->offset[1];
        // In the hour that is there twice either is right.
        if (found.dst && __lasm_local(other, &found) && found.dst)
            time = other;
    }
    return __lasm_local(time, t) ? time : -1;
}

INLINE seconds joined(date *t, i64 time)
{
    if (time != (seconds)time) {
        __lasm_errno = EOVERFLOW;
        return -1;
    }
    return time;
}
seconds mktime(date *t)
{
    return joined(t, __lasm_join_local(t));
}
seconds timegm(date *t)
{
    name_zone(t, "GMT", 0);
    return joined(t, __lasm_join(t));
}

typedef struct {
    char *to;
    size_t room;
    size_t total;
} out;

INLINE void put(out *o, char c)
{
    if (o->total < o->room)
        o->to[o->total] = c;
    o->total++;
}

const char __lasm_days[7][10] = { "Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday",
    "Saturday" };
const char __lasm_months[12][10] = { "January", "February", "March", "April", "May", "June", "July",
    "August", "September", "October", "November", "December" };

// The ISO 8601 week, and in `year` the year it belongs to.
INLINE int iso_week(const date *t, i64 *year)
{
    int from = t->yearday - (t->weekday + 6) % 7 + 3;
    if (from < 0) {
        --*year;
        from += 365 + leap(*year % 400);
    } else if (from >= 365 + leap(*year % 400)) {
        ++*year;
        from = 0;
    }
    return from / 7 + 1;
}

__attribute__((noinline)) void __lasm_date_text(out *o, const char *f, const date *t, int upper)
{
    for (; *f; f++) {
        if (*f != '%') {
            put(o, upper && *f - 'a' < 26u ? *f - 32 : *f);
            continue;
        }
        const char *start = f++;
        char pad = 0;
        int up = upper, swap = 0, width = 0;
        for (;; f++) {
            if (*f == '_' || *f == '-' || *f == '0' || *f == '+')
                pad = *f;
            else if (*f == '^')
                up = 1;
            else if (*f == '#')
                swap = 1;
            else
                break;
        }
        for (; *f - '0' < 10u; f++)
            if (width < 100000000)
                width = width * 10 + *f - '0';
        if (*f == 'E' || *f == 'O')
            f++;
        const char *text = 0, *whole = 0;
        int lower = 0;
        i64 n = 0, year = (i64)t->year + 1900;
        int digits = 2;
        char blank = '0';
        switch (*f) {
        case 'a':
        case 'A':
            text = (unsigned)t->weekday < 7 ? __lasm_days[t->weekday] : "?";
            up |= swap;
            break;
        case 'b':
        case 'h':
        case 'B':
            text = (unsigned)t->month < 12 ? __lasm_months[t->month] : "?";
            up |= swap;
            break;
        case 'c': whole = "%a %b %e %H:%M:%S %Y"; break;
        case 'D':
        case 'x': whole = "%m/%d/%y"; break;
        case 'r': whole = "%I:%M:%S %p"; break;
        case 'R': whole = "%H:%M"; break;
        case 'T':
        case 'X': whole = "%H:%M:%S"; break;
        case 'F': whole = "%Y-%m-%d"; break;
        case 'n': text = "\n"; break;
        case 't': text = "\t"; break;
        case '%': text = "%"; break;
        case 'p': text = t->hour > 11 ? swap ? "pm" : "PM" : swap ? "am" : "AM"; break;
        case 'P':
            text = t->hour > 11 ? "pm" : "am";
            up = 0;
            break;
        case 'Z':
#ifdef __riscv
            text = tzname[t->dst > 0];
#else
            text = t->zone ? t->zone : "";
#endif
            if (swap) {
                up = 0;
                lower = 1;
            }
            break;
        case 'z': {
#ifdef __riscv
            long by = __lasm_zone.offset[t->dst > 0];
#else
            long by = t->offset;
#endif
            if (t->dst < 0)
                continue;
            char zone[6];
            int size = (by < 0 ? -by : by) / 60;
            size = size / 60 * 100 + size % 60;
            zone[0] = by < 0 ? '-' : '+';
            for (int i = 4; i; i--) {
                zone[i] = '0' + size % 10;
                size /= 10;
            }
            zone[5] = 0;
            put(o, zone[0]);
            int from = 1;
            if (pad == '-' || pad == '_')
                for (; from < 4 && zone[from] == '0'; from++)
                    if (pad == '_')
                        put(o, ' ');
            for (int i = from; i < 5; i++)
                put(o, zone[i]);
            continue;
        }
        case 'C':
            n = year / 100 - (year % 100 < 0);
            digits = 1;
            break;
        case 'd': n = t->day; break;
        case 'e':
            n = t->day;
            blank = ' ';
            break;
        case 'g':
        case 'G':
        case 'V': {
            int week = iso_week(t, &year);
            n = *f == 'V' ? week : *f == 'G' ? year : (year % 100 + 100) % 100;
            if (*f == 'G')
                digits = 1;
            break;
        }
        case 'k': blank = ' ';
        case 'H': n = t->hour; break;
        case 'l': blank = ' ';
        case 'I': n = t->hour % 12 ? t->hour % 12 : 12; break;
        case 'j':
            n = t->yearday + 1;
            digits = 3;
            break;
        case 'm': n = t->month + 1; break;
        case 'M': n = t->min; break;
        case 's': {
            date copy = *t;
            n = __lasm_join_local(&copy);
            digits = 1;
            blank = ' ';
            break;
        }
        case 'S': n = t->sec; break;
        case 'u':
            n = (t->weekday + 6) % 7 + 1;
            digits = 1;
            break;
        case 'U': n = (t->yearday - t->weekday + 7) / 7; break;
        case 'w':
            n = t->weekday;
            digits = 1;
            break;
        case 'W': n = (t->yearday - (t->weekday + 6) % 7 + 7) / 7; break;
        case 'y': n = (year % 100 + 100) % 100; break;
        case 'Y':
            n = year;
            digits = 1;
            break;
        default:
            if (!*f)
                f--;
            for (; start <= f; start++)
                put(o, *start);
            continue;
        }
        if (whole) {
            size_t before = o->total;
            out none = { 0, 0, 0 };
            if (width) {
                __lasm_date_text(&none, whole, t, up);
                for (long fill = width - (long)none.total; fill > 0; fill--)
                    put(o, pad == '0' || pad == '+' ? '0' : ' ');
            }
            __lasm_date_text(o, whole, t, up);
            continue;
        }
        if (text) {
            int size = *f == 'a' || *f == 'b' || *f == 'h' ? 3 : 100;
            int length = 0;
            while (length < size && text[length])
                length++;
            for (int i = length; i < width; i++)
                put(o, pad == '0' || pad == '+' ? '0' : ' ');
            for (int i = 0; i < length; i++)
                put(o, up && text[i] - 'a' < 26u ? text[i] - 32 : lower && text[i] - 'A' < 26u ? text[i] + 32 : text[i]);
            continue;
        }
        char number[24];
        int size = 0, minus = n < 0;
        u64 left = minus ? -(u64)n : n;
        do
            number[size++] = '0' + left % 10;
        while (left /= 10);
        if (pad == '-')
            digits = 0;
        if (pad)
            blank = pad == '_' || pad == '-' ? ' ' : '0';
        if (width > digits)
            digits = width;
        int fill = digits - size - minus;
        if (minus && blank == '0')
            put(o, '-');
        while (fill-- > 0)
            put(o, blank);
        if (minus && blank != '0')
            put(o, '-');
        while (size)
            put(o, number[--size]);
    }
}

size_t strftime(char *to, size_t room, const char *format, const date *t)
{
    out o = { to, room, 0 };
    tzset();
    __lasm_date_text(&o, format, t, 0);
    if (o.total >= room)
        return 0;
    to[o.total] = 0;
    return o.total;
}

char *asctime_r(const date *t, char *to)
{
    strftime(to, 26, "%a %b %e %H:%M:%S %Y\n", t);
    return to;
}
char __lasm_date_line[32];
char *asctime(const date *t) { return asctime_r(t, __lasm_date_line); }
char *ctime_r(const seconds *time, char *to)
{
    date t;
    return localtime_r(time, &t) ? asctime_r(&t, to) : 0;
}
char *ctime(const seconds *time) { return ctime_r(time, __lasm_date_line); }

#ifdef __arm__
// What a compiler with 64-bit times calls.
date *__gmtime64_r(const i64 *time, date *t)
{
    name_zone(t, "GMT", 0);
    return __lasm_split(*time, t);
}
date *__localtime64_r(const i64 *time, date *t)
{
    tzset();
    return __lasm_local(*time, t);
}
date *__gmtime64(const i64 *time) { return __gmtime64_r(time, &__lasm_date); }
date *__localtime64(const i64 *time) { return __localtime64_r(time, &__lasm_date); }
i64 __mktime64(date *t)
{
    return __lasm_join_local(t);
}
i64 __timegm64(date *t)
{
    name_zone(t, "GMT", 0);
    return __lasm_join(t);
}
char *__ctime64_r(const i64 *time, char *to)
{
    date t;
    return __localtime64_r(time, &t) ? asctime_r(&t, to) : 0;
}
char *__ctime64(const i64 *time) { return __ctime64_r(time, __lasm_date_line); }
#endif
