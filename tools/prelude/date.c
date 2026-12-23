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

INLINE void name_zone(date *t, const char *zone)
{
#ifndef __riscv
    t->offset = 0;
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

date *gmtime_r(const seconds *time, date *t)
{
    name_zone(t, "GMT");
    return __lasm_split(*time, t);
}
date *localtime_r(const seconds *time, date *t)
{
    name_zone(t, "UTC");
    return __lasm_split(*time, t);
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

INLINE seconds joined(date *t)
{
    i64 time = __lasm_join(t);
    if (time != (seconds)time) {
        __lasm_errno = EOVERFLOW;
        return -1;
    }
    return time;
}
seconds mktime(date *t)
{
    name_zone(t, "UTC");
    return joined(t);
}
seconds timegm(date *t)
{
    name_zone(t, "GMT");
    return joined(t);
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
            text = "UTC";
#else
            text = t->zone ? t->zone : "";
#endif
            if (swap) {
                text = text[0] == 'G' ? "gmt" : "utc";
                up = 0;
            }
            break;
        case 'z': {
            long by = 0;
#ifndef __riscv
            by = t->offset;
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
            n = __lasm_join(&copy);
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
                put(o, up && text[i] - 'a' < 26u ? text[i] - 32 : text[i]);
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
    name_zone(t, "GMT");
    return __lasm_split(*time, t);
}
date *__localtime64_r(const i64 *time, date *t)
{
    name_zone(t, "UTC");
    return __lasm_split(*time, t);
}
date *__gmtime64(const i64 *time) { return __gmtime64_r(time, &__lasm_date); }
date *__localtime64(const i64 *time) { return __localtime64_r(time, &__lasm_date); }
i64 __mktime64(date *t)
{
    name_zone(t, "UTC");
    return __lasm_join(t);
}
i64 __timegm64(date *t)
{
    name_zone(t, "GMT");
    return __lasm_join(t);
}
char *__ctime64_r(const i64 *time, char *to)
{
    date t;
    return __localtime64_r(time, &t) ? asctime_r(&t, to) : 0;
}
char *__ctime64(const i64 *time) { return __ctime64_r(time, __lasm_date_line); }
#endif
