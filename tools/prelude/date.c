#include "base.h"

extern __thread int __lasm_errno;
void *memcpy(void *d, const void *s, size_t n);
void *malloc(size_t n);
void *realloc(void *p, size_t n);
void free(void *p);
char *getenv(const char *name);
int __lasm_openat(int folder, const char *path, int flags, int mode);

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

INLINE i64 days_before(i64 year)
{
    // The year starts in March here.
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

// `J` counts days without February 29th, `M` weekdays of a month, and 0 days with it.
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
// Whether TZ is set and its text, as they were when the zone was read.
char __lasm_zone_text[256];

char *tzname[2] = { __lasm_zone.name[0], __lasm_zone.name[1] };
long timezone;
int daylight;

INLINE int digits(const char **s, int most)
{
    int n = 0;
    if (**s - '0' >= 10u)
        return -1;
    while (**s - '0' < 10u && n <= most)
        n = n * 10 + *(*s)++ - '0';
    return n > most ? -1 : n;
}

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

__attribute__((noinline)) void __lasm_zone_read(const char *s, zone *z)
{
    // Anything but a zone as POSIX writes them is UTC.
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

// Highest first, `width` bytes each; the names of kinds stay when the zone changes.
typedef struct {
    u8 *data;
    const u8 *times, *used, *kinds;
    const char *names;
    int changes, count, width;
    // `ruled` is whether `__lasm_zone` goes on after the last change.
    int usual, summer, ruled;
} zone_file;
zone_file __lasm_zone_file;

INLINE u32 four_at(const u8 *p) { return (u32)p[0] << 24 | p[1] << 16 | p[2] << 8 | p[3]; }
INLINE i64 change_time(const zone_file *f, int i)
{
    const u8 *p = f->times + (long)i * f->width;
    i64 high = (int)four_at(p);
    return f->width == 4 ? high : (i64)((u64)high << 32 | four_at(p + 4));
}
INLINE const u8 *kind_after(const zone_file *f, int i) { return f->kinds + 6 * f->used[i]; }
INLINE const char *kind_name(const zone_file *f, const u8 *kind) { return f->names + kind[5]; }

enum {
#if defined(__x86_64__)
    READ = 0, CLOSE = 3,
#elif defined(__arm__)
    READ = 3, CLOSE = 6,
#else
    READ = 63, CLOSE = 57,
#endif
    HERE = -100
};

__attribute__((noinline)) u8 *__lasm_whole_file(const char *path, long *size)
{
    int kept = __lasm_errno, fd = __lasm_openat(HERE, path, 0, 0);
    __lasm_errno = kept;
    if (fd < 0)
        return 0;
    long room = 4096, full = 0, n;
    u8 *data = malloc(room);
    while (data && (n = call(READ, fd, (long)(data + full), room - full)) > 0) {
        full += n;
        if (full == room) {
            u8 *more = realloc(data, room *= 2);
            if (!more)
                free(data);
            data = more;
        }
    }
    call(CLOSE, fd, 0, 0);
    *size = full;
    return data;
}

__attribute__((noinline)) int __lasm_zone_parse(u8 *data, long size, zone_file *f)
{
    // The part with 64-bit times is the second one.
    const u8 *p = data, *end = data + size;
    f->width = 4;
    for (;; f->width = 8) {
        if (end - p < 44 || four_at(p) != 0x545A6966)
            return 0;
        u32 n[6], total = 0;
        for (int i = 0; i < 6; i++) {
            n[i] = four_at(p + 20 + 4 * i);
            if (n[i] > size)
                return 0;
        }
        int version = p[4];
        f->changes = n[3];
        f->count = n[4];
        f->times = p + 44;
        f->used = f->times + n[3] * f->width;
        f->kinds = f->used + n[3];
        f->names = (const char *)f->kinds + 6 * n[4];
        p = (const u8 *)f->names + n[5] + n[2] * (f->width + 4) + n[1] + n[0];
        if (p > end || !n[4] || !n[5] || f->names[n[5] - 1])
            return 0;
        for (int i = 0; i < f->changes; i++)
            if (f->used[i] >= n[4])
                return 0;
        for (int i = 0; i < f->count; i++)
            if (f->kinds[6 * i + 5] >= n[5])
                return 0;
        if (version && f->width == 4)
            continue;
        char *names = malloc(n[5]);
        if (!names)
            return 0;
        f->names = memcpy(names, f->names, n[5]);
        break;
    }
    f->ruled = 0;
    if (f->width == 8 && end - p > 2 && *p == '\n' && p[1] != '\n' && end[-1] == '\n') {
        end = p + 1;
        while (*end != '\n')
            end++;
        *(u8 *)end = 0;
        f->ruled = 1;
        __lasm_zone_read((const char *)p + 1, &__lasm_zone);
    }
    f->data = data;
    return 1;
}

INLINE const u8 *first_kind(const zone_file *f, int summer)
{
    for (int i = 0; i < f->count; i++)
        if (f->kinds[6 * i + 4] == summer)
            return f->kinds + 6 * i;
    return 0;
}

INLINE void name_kinds(const zone_file *f, const u8 *usual, const u8 *summer)
{
    tzname[0] = (char *)kind_name(f, usual ? usual : summer);
    tzname[1] = (char *)kind_name(f, summer ? summer : usual);
}

INLINE void name_rule(void)
{
    tzname[0] = __lasm_zone.name[0];
    tzname[1] = __lasm_zone.name[1];
    timezone = -__lasm_zone.offset[0];
    daylight = __lasm_zone.offset[0] != __lasm_zone.offset[1];
}

INLINE int zone_from_file(const char *name)
{
    zone_file *f = &__lasm_zone_file;
    free(f->data);
    f->data = 0;
    char path[512];
    int n = 0;
    if (!name) {
        name = "/etc/localtime";
    } else if (*name != '/') {
        const char *folder = getenv("TZDIR");
        if (!folder || !*folder)
            folder = "/usr/share/zoneinfo";
        for (; folder[n] && n < 255; n++)
            path[n] = folder[n];
        path[n++] = '/';
    }
    for (; *name && n < 511; n++)
        path[n] = *name++;
    path[n] = 0;
    long size;
    u8 *data = __lasm_whole_file(path, &size);
    if (!data)
        return 0;
    if (!__lasm_zone_parse(data, size, f)) {
        free(data);
        return 0;
    }
    const u8 *usual = 0, *summer = 0;
    for (int i = f->changes; i-- && (!usual || !summer);) {
        const u8 *kind = kind_after(f, i);
        if (kind[4])
            summer = summer ? summer : kind;
        else
            usual = usual ? usual : kind;
    }
    if (!usual && !summer)
        usual = f->kinds;
    f->usual = usual ? (int)four_at(usual) : 0;
    f->summer = summer && (int)four_at(summer) != f->usual;
    name_kinds(f, usual, summer);
    timezone = -f->usual;
    daylight = f->summer;
    return 1;
}

void tzset(void)
{
    const char *text = getenv("TZ");
    char *kept = __lasm_zone_text, set = text ? 'y' : 'n';
    text = text ? text : "";
    int i = 1;
    while (i < 255 && kept[i] == text[i - 1] && text[i - 1])
        i++;
    if (kept[0] == set && kept[i] == text[i - 1])
        return;
    kept[0] = set;
    for (i = 1; i < 255 && text[i - 1]; i++)
        kept[i] = text[i - 1];
    kept[i] = 0;
    text += *text == ':';
    if ((set == 'n' || *text) && zone_from_file(set == 'n' ? 0 : text))
        return;
    __lasm_zone_read(text, &__lasm_zone);
    name_rule();
}

// How far the last local time found is from UTC, for a `struct tm` that doesn't say.
long __lasm_offset;

INLINE i64 changes_at(const change *c, i64 year)
{
    // In the time that was kept before the change.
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

__attribute__((noinline)) const u8 *__lasm_zone_kind(i64 time)
{
    // 0 where the file's rule says.
    const zone_file *f = &__lasm_zone_file;
    int low = 0, high = f->changes;
    while (low < high) {
        int middle = (low + high) / 2;
        if (change_time(f, middle) <= time)
            low = middle + 1;
        else
            high = middle;
    }
    const u8 *kind, *other = 0;
    if (!low) {
        kind = first_kind(f, 0);
        other = first_kind(f, 1);
        kind = kind ? kind : f->kinds;
        name_kinds(f, kind, other);
    } else if (low == f->changes && f->ruled) {
        return 0;
    } else {
        kind = kind_after(f, low - 1);
        for (int i = low; i < f->changes && !other; i++)
            if (kind_after(f, i)[4] != kind[4])
                other = kind_after(f, i);
        name_kinds(f, kind[4] ? other : kind, kind[4] ? kind : other);
    }
    timezone = -f->usual;
    daylight = f->summer;
    return kind;
}

__attribute__((noinline)) date *__lasm_local(i64 time, date *t)
{
    const zone *z = &__lasm_zone;
    const zone_file *f = &__lasm_zone_file;
    const u8 *kind = f->data ? __lasm_zone_kind(time) : 0;
    if (kind) {
        int offset = four_at(kind);
        if (!__lasm_split(time + offset, t))
            return 0;
        t->dst = kind[4];
        __lasm_offset = offset;
        name_zone(t, kind_name(f, kind), offset);
        return t;
    }
    if (!__lasm_split(time, t))
        return 0;
    int summer = is_summer(time, (i64)t->year + 1900, z);
    if (!__lasm_split(time + z->offset[summer], t))
        return 0;
    if (f->data)
        name_rule();
    t->dst = summer;
    __lasm_offset = z->offset[summer];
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

__attribute__((noinline)) i64 __lasm_join(date *t)
{
    // Any field may be out of its range, and comes back in it.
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

// How far the last local date was from UTC, which the search for the next one starts with.
i64 __lasm_guess;

__attribute__((noinline)) i64 __lasm_join_local(date *t)
{
    // Searches as glibc does, so dates that come twice or never have the same answers.
    tzset();
    date asked = *t, found;
    int wanted = t->dst, second = t->sec, summer = 0, probes = 6;
    asked.sec = second < 0 ? 0 : second > 59 ? 59 : second;
    int adjust = second - asked.sec;
    i64 at = __lasm_join(&asked);
    if (at == -1 && asked.sec != 59)
        return -1;
    i64 time = at + __lasm_guess, before = time, last = time;
    for (;;) {
        if (!__lasm_local(time, &found))
            return -1;
        i64 off = at - time - __lasm_offset;
        if (!off)
            break;
        // It goes back and forth between two times, so the date was left out.
        if (time == before && time != last
            && (wanted < 0 ? summer <= found.dst : !wanted != !found.dst))
            goto done;
        if (!--probes) {
            __lasm_errno = EOVERFLOW;
            return -1;
        }
        before = last;
        last = time;
        time += off;
        summer = found.dst;
    }
    if (wanted >= 0 && !wanted != !found.dst) {
        // The nearest time of the kind asked for says how far it is from UTC.
        for (i64 by = 601200; by < 268828200; by += 601200)
            for (int way = -1; way < 2; way += 2) {
                if (!__lasm_local(time + way * by, &found))
                    return -1;
                if (!wanted == !found.dst) {
                    time = at - __lasm_offset;
                    goto done;
                }
            }
        time += wanted ? -3600 : 3600;
    }
done:
    __lasm_guess = time - at;
    time += adjust;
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
    // For `asctime`, whose texts are English in every locale.
    int plain;
    // The flag of `%EY`, for the year in it.
    char years;
} out;

enum { ENDLESS = 0x7FFFFFFF };
INLINE int has(const char *set, char c)
{
    while (*set && *set != c)
        set++;
    return *set;
}
INLINE void put(out *o, char c)
{
    if (o->total < o->room)
        o->to[o->total] = c;
    o->total++;
}

const char *__lasm_c_time_text(int item);
const char *__lasm_time_text(int item);
// The places of the locale's texts for dates.
enum {
    DAYS = 0, MONTHS = 14, NOONS = 38, DATE_TIME = 40, DATE, TIME, TIME_12, ERAS, ERA_DATE = 46, DIGITS,
    ERA_DATE_TIME, ERA_TIME, ERA_COUNT, MONTHS_ALONE = 111, SHORT_ALONE = 135
};
INLINE const char *text_of(const out *o, int item)
{
    return o->plain || !__lasm_rules[LC_TIME] ? __lasm_c_time_text(item) : __lasm_time_text(item);
}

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

typedef struct {
    const char *name, *format;
    i64 year;
} era;

INLINE const char *number(const char *s, i64 *n)
{
    int minus = *s == '-';
    s += minus || *s == '+';
    for (*n = 0; *s - '0' < 10u; s++)
        *n = *n * 10 + *s - '0';
    if (minus)
        *n = -*n;
    return s;
}
INLINE const char *era_date(const char *s, i64 *year, i64 *all)
{
    // `-*` and `+*` stand before and after all dates.
    if (s[1] == '*') {
        *all = *s == '-' ? -1LL << 62 : 1LL << 62;
        return s + 2;
    }
    i64 month, day;
    s = number(s, year);
    s = number(number(s + 1, &month) + 1, &day);
    // There is no year 0, and -1 is the one before 1.
    *year += *year < 0;
    *all = *year * 512 + month * 32 + day;
    return s;
}
__attribute__((noinline)) int __lasm_era(const date *t, era *e)
{
    i64 year = (i64)t->year + 1900, now = year * 512 + (t->month + 1) * 32 + t->day;
    if (!__lasm_rules[LC_TIME] || __lasm_rules[LC_TIME][1] <= ERA_COUNT)
        return 0;
    const char *s = locale_text(LC_TIME, ERAS);
    for (u32 left = *(const u32 *)locale_text(LC_TIME, ERA_COUNT); left; left--) {
        i64 first, from, to, start, none;
        int back = *s == '-';
        s = era_date(number(s + 2, &first) + 1, &start, &from);
        s = era_date(s + 1, &none, &to) + 1;
        if (from <= now && now <= to || to <= now && now <= from) {
            e->name = s;
            while (*s != ':')
                s++;
            e->format = s + 1;
            e->year = first + (back == from <= to ? start - year : year - start);
            return 1;
        }
        while (*s++)
            ;
    }
    return 0;
}

INLINE const char *own_digits(int n)
{
    if (!__lasm_rules[LC_TIME] || n < 0 || n > 99)
        return "";
    const char *s = locale_text(LC_TIME, DIGITS), *end = locale_text(LC_TIME, DIGITS + 1);
    for (; n && s < end; n--)
        while (*s++)
            ;
    return s < end ? s : "";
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
        int kind = *f == 'E' || *f == 'O' ? *f++ : 0;
        const char *text = 0, *whole = 0;
        long most = ENDLESS;
        era e;
        int lower = 0;
        i64 n = 0, year = (i64)t->year + 1900;
        int digits = 2;
        char blank = '0';
        // Only some conversions have another form, and the rest aren't conversions then.
        switch (*f && kind && !has(kind == 'E' ? "cCpPrRtnTuxXyYzZ%" : "bBCdegGhHIjklmMnpPrRsStTuUVwWyzZ%", *f) ? 0 : *f) {
        case 'a':
        case 'A':
            text = (unsigned)t->weekday < 7 ? text_of(o, DAYS + (*f == 'A' ? 7 : 0) + t->weekday) : "?";
            up |= swap;
            break;
        case 'b':
        case 'h':
        case 'B':
            text = (unsigned)t->month >= 12 ? "?"
                : text_of(o, t->month + (kind ? *f == 'B' ? MONTHS_ALONE : SHORT_ALONE : *f == 'B' ? MONTHS + 12 : MONTHS));
            up |= swap;
            break;
        case 'c':
            whole = kind ? text_of(o, ERA_DATE_TIME) : "";
            if (!*whole)
                whole = text_of(o, DATE_TIME);
            break;
        case 'D': whole = "%m/%d/%y"; break;
        case 'x':
            whole = kind ? text_of(o, ERA_DATE) : "";
            if (!*whole)
                whole = text_of(o, DATE);
            break;
        case 'r':
            whole = text_of(o, TIME_12);
            if (!*whole)
                whole = "%I:%M:%S %p";
            break;
        case 'R': whole = "%H:%M"; break;
        case 'T': whole = "%H:%M:%S"; break;
        case 'X':
            whole = kind ? text_of(o, ERA_TIME) : "";
            if (!*whole)
                whole = text_of(o, TIME);
            break;
        case 'F': whole = "%Y-%m-%d"; break;
        case 'n': text = "\n"; break;
        case 't': text = "\t"; break;
        case '%': text = "%"; break;
        case 'p':
        case 'P':
            text = text_of(o, NOONS + (t->hour > 11));
            if (*f == 'P' || swap) {
                up = 0;
                lower = 1;
            }
            break;
        case 'Z':
#ifdef __riscv
            text = tzname[t->dst > 0];
#else
            text = t->zone && *t->zone ? t->zone : t->dst < 0 ? "" : tzname[t->dst > 0];
#endif
            if (swap) {
                up = 0;
                lower = 1;
            }
            break;
        case 'z': {
#ifdef __riscv
            long by = __lasm_zone_file.data ? __lasm_offset : __lasm_zone.offset[t->dst > 0];
#else
            long by = t->offset;
#endif
            if (t->dst < 0)
                continue;
            int size = (by < 0 ? -by : by) / 60;
            for (int i = 1; i < width; i++)
                put(o, pad == '0' || pad == '+' ? '0' : ' ');
            put(o, by < 0 ? '-' : '+');
            n = size / 60 * 100 + size % 60;
            digits = 4;
            break;
        }
        case 'C':
            if (kind == 'E' && __lasm_era(t, &e)) {
                text = e.name;
                most = e.format - e.name - 1;
                break;
            }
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
        case 'y':
            n = (year % 100 + 100) % 100;
            if (kind == 'E' && __lasm_era(t, &e)) {
                n = e.year;
                if (!pad)
                    pad = o->years;
            }
            break;
        case 'Y':
            if (kind && __lasm_era(t, &e)) {
                whole = e.format;
                break;
            }
            n = year;
            digits = 1;
            break;
        default:
            if (!*f)
                f--;
            // Shown as it is.
            up |= swap && (*f == 'b' || *f == 'h');
            text = start;
            most = f - start + 1;
        }
        if (whole) {
            char years = o->years;
            if (*f == 'Y' && pad)
                o->years = pad;
            out none = { 0, 0, 0, o->plain, o->years };
            if (width) {
                __lasm_date_text(&none, whole, t, up);
                for (long fill = width - (long)none.total; fill > 0; fill--)
                    put(o, pad == '0' || pad == '+' ? '0' : ' ');
            }
            __lasm_date_text(o, whole, t, up);
            o->years = years;
            continue;
        }
        if (kind == 'O' && !text && *own_digits(n))
            text = own_digits(n);
        if (text) {
            int length = 0;
            while (length < most && text[length])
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
    out o = { to, 25, 0, 1 };
    __lasm_date_text(&o, "%a %b %e %H:%M:%S %Y\n", t, 0);
    to[o.total <= 25 ? o.total : 0] = 0;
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

int strncasecmp(const char *a, const char *b, size_t n);
size_t strlen(const char *s);
int isspace(int c);
INLINE const char *named(const char *s, int items, int kinds, int n, int *which)
{
    // One of `n` names in its full or its short form, of which the longest counts.
    size_t best = 0;
    for (int i = 0; i < n * kinds; i++) {
        const char *name = __lasm_time_text(items + i);
        size_t size = strlen(name);
        if (size > best && !strncasecmp(s, name, size)) {
            best = size;
            *which = i % n;
        }
    }
    return best ? s + best : 0;
}
INLINE const char *ranged(const char *s, int most_digits, int least, int most, int *to)
{
    int n = 0, some = 0;
    while (*s == ' ')
        s++;
    for (; some < most_digits && *s - '0' < 10u; some++)
        n = n * 10 + *s++ - '0';
    if (!some || n < least || n > most)
        return 0;
    *to = n;
    return s;
}
// What was read that only means something with the rest.
typedef struct {
    int noon, late, century, short_year, month, day, yearday, weekday, any, weeks[2];
    int since;
    i64 stamp;
} parts;
NOINLINE const char *__lasm_read_date(const char *s, const char *f, date *t, parts *p)
{
#define PART(digits, least, most, to) \
    if (!(s = ranged(s, digits, least, most, &n))) \
        return 0; \
    to = n
#define WHOLE(text) \
    if (!(s = __lasm_read_date(s, text, t, p))) \
        return 0
    for (; *f; f++) {
        int n;
        if (isspace((u8)*f)) {
            while (isspace((u8)*s))
                s++;
            continue;
        }
        if (*f != '%') {
            if (*s++ != *f)
                return 0;
            continue;
        }
        for (f++; has("_-0^#EO", *f) || *f - '0' < 10u; f++)
            ;
        switch (*f) {
        case '%':
            if (*s++ != '%')
                return 0;
            break;
        case 'a':
        case 'A':
            if (!(s = named(s, DAYS, 2, 7, &t->weekday)))
                return 0;
            p->weekday = 1;
            break;
        case 'b':
        case 'B':
        case 'h':
            if (!(s = named(s, MONTHS, 2, 12, &t->month)))
                return 0;
            p->month = p->any = 1;
            break;
        case 'c':
            WHOLE(__lasm_time_text(DATE_TIME));
            break;
        case 'C':
            PART(2, 0, 99, p->century);
            p->any = 1;
            break;
        case 'd':
        case 'e':
            PART(2, 1, 31, t->day);
            p->day = p->any = 1;
            break;
        case 'D':
            WHOLE("%m/%d/%y");
            break;
        case 'x':
            WHOLE(__lasm_time_text(DATE));
            break;
        case 'X':
            WHOLE(__lasm_time_text(TIME));
            break;
        case 'F':
            WHOLE("%Y-%m-%d");
            break;
        case 'H':
        case 'k':
            PART(2, 0, 23, t->hour);
            p->noon = 0;
            break;
        case 'I':
        case 'l':
            PART(2, 1, 12, t->hour);
            t->hour %= 12;
            p->noon = 1;
            break;
        case 'j':
            PART(3, 1, 366, t->yearday);
            t->yearday--;
            p->yearday = 1;
            break;
        case 'm':
            PART(2, 1, 12, t->month);
            t->month--;
            p->month = p->any = 1;
            break;
        case 'M':
            PART(2, 0, 59, t->min);
            break;
        case 'n':
        case 't':
            while (isspace((u8)*s))
                s++;
            break;
        case 'p':
        case 'P':
            if (!(s = named(s, NOONS, 1, 2, &p->late)))
                return 0;
            break;
        case 'r':
            WHOLE(*__lasm_time_text(TIME_12) ? __lasm_time_text(TIME_12) : "%I:%M:%S %p");
            break;
        case 'R':
            WHOLE("%H:%M");
            break;
        case 's':
            if (*s - '0' >= 10u)
                return 0;
            for (p->stamp = 0; *s - '0' < 10u; s++)
                p->stamp = p->stamp * 10 + *s - '0';
            tzset();
            __lasm_local(p->stamp, t);
            break;
        case 'S':
            PART(2, 0, 61, t->sec);
            break;
        case 'T':
            WHOLE("%H:%M:%S");
            break;
        case 'u':
            PART(1, 1, 7, t->weekday);
            t->weekday %= 7;
            p->weekday = 1;
            break;
        case 'w':
            PART(1, 0, 6, t->weekday);
            p->weekday = 1;
            break;
        case 'g':
            PART(2, 0, 99, n);
            break;
        case 'G':
            if (*s - '0' >= 10u)
                return 0;
            while (*s - '0' < 10u)
                s++;
            break;
        case 'U':
        case 'W':
            PART(2, 0, 53, p->weeks[*f == 'W']);
            p->since = 1 + (*f == 'W');
            break;
        case 'V':
            PART(2, 0, 53, n);
            break;
        case 'y':
            PART(2, 0, 99, t->year);
            t->year += t->year < 69 ? 100 : 0;
            p->short_year = p->any = 1;
            break;
        case 'Y':
            PART(4, 0, 9999, t->year);
            t->year -= 1900;
            p->short_year = 0;
            p->century = -1;
            p->any = 1;
            break;
        case 'z': {
            while (isspace((u8)*s))
                s++;
            long offset = 0;
            if (*s == 'Z') {
                s++;
            } else {
                int minus = *s == '-', some = 0;
                if (!minus && *s != '+')
                    return 0;
                for (n = 0, s++; some < 4 && *s - '0' < 10u; some++) {
                    n = n * 10 + *s++ - '0';
                    if (some == 1 && *s == ':')
                        s++;
                }
                if (some == 2)
                    n *= 100;
                else if (some != 4)
                    return 0;
                if (n % 100 >= 60)
                    return 0;
                offset = (n / 100 * 60 + n % 100) * 60L * (minus ? -1 : 1);
            }
#ifndef __riscv
            t->offset = offset;
#endif
            break;
        }
        case 'Z':
            // Read, but as in glibc it changes nothing.
            while (isspace((u8)*s))
                s++;
            while (*s && !isspace((u8)*s))
                s++;
            break;
        default:
            return 0;
        }
    }
    return s;
}
INLINE int days_into(int year, int month)
{
    // By the month from 0. The year has its 1900 taken away.
    return month < 2 ? month * 31 : (153 * (month - 2) + 2) / 5 + 59 + leap(year + 1900);
}
char *strptime(const char *s, const char *format, date *t)
{
    parts p = { .century = -1 };
    s = __lasm_read_date(s, format, t, &p);
    if (!s)
        return 0;
    if (p.noon && p.late)
        t->hour += 12;
    if (p.century >= 0)
        t->year = (p.short_year ? t->year % 100 : 0) + (p.century - 19) * 100;
    if (p.any && !p.weekday) {
        if (!(p.month && p.day) && p.yearday) {
            int month = 0;
            while (month < 11 && days_into(t->year, month + 1) <= t->yearday)
                month++;
            if (!p.month)
                t->month = month;
            if (!p.day)
                t->day = t->yearday - days_into(t->year, month) + 1;
            p.month = p.day = 1;
        }
        if (t->month >= 0) {
            i64 year = (i64)t->year + 1900;
            int month = t->month, days = days_before(year - (month < 2)) + (153 * (month < 2 ? month + 10 : month - 2) + 2) / 5
                + t->day - 1;
            t->weekday = ((days + 4) % 7 + 7) % 7;
        }
    }
    if (p.any && !p.yearday && t->month >= 0)
        t->yearday = days_into(t->year, t->month) + t->day - 1;
    if (p.since && p.weekday) {
        int monday = p.since == 2;
        i64 first = days_before((i64)t->year + 1899) + 306;
        int offset = ((first + 4 - monday) % 7 + 7) % 7;
        if (!p.yearday)
            t->yearday = (7 - offset) % 7 + (p.weeks[monday] - 1) * 7 + (t->weekday - monday + 7) % 7;
        if (!p.day || !p.month) {
            int at = 0;
            while (at < 11 && days_into(t->year, at + 1) <= t->yearday)
                at++;
            if (!p.month)
                t->month = at;
            if (!p.day)
                t->day = t->yearday - days_into(t->year, at) + 1;
        }
    }
    return (char *)s;
}

#ifdef __arm__
date *__gmtime64_r(const i64 *time, date *t)
{
    // What a compiler with 64-bit times calls.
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
