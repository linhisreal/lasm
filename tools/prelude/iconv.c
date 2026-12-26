#include "base.h"

typedef unsigned short u16;
#include "charsets.h"

extern __thread int __lasm_errno;
extern int __lasm_utf8;
void *malloc(size_t n);
void free(void *p);
size_t strlen(const char *s);
int strncmp(const char *a, const char *b, size_t n);

enum { E2BIG = 7, EINVAL = 22, EILSEQ = 84, EBADF = 9 };
// The kinds of charset; the ones with a table follow, in the order of its columns.
enum { ASCII, UTF8, UTF16, UTF32, UCS2, UCS4, TABLE };
enum { HOST = 0, LITTLE = 0, BIG = 1, MARKED = 2, OWN = 4 };
typedef struct {
    u8 kind, order;
} charset;
typedef struct {
    charset from, to;
    u8 replaces, skips;
    // The byte order a mark gave, and whether one is still to be read or written.
    u8 reads, unread, unwritten;
    // For a table: the byte of each character, found by its low bits.
    u8 back[256];
} converter;

const char __lasm_unicode_names[] =
    "\0\0ASCII US-ASCII US ANSI_X3.4-1968 ANSI_X3.4-1986 ANSI_X3.4 ISO_646.IRV:1991 ISO-IR-6 ISO646-US CP367 IBM367 CSASCII 646 \0"
    "\1\0UTF-8 UTF8 ISO-IR-193 ISO-10646/UTF-8 ISO-10646/UTF8 \0"
    "\2\2UTF-16 UTF16 \0\2\0UTF-16LE UTF16LE \0\2\1UTF-16BE UTF16BE \0"
    "\3\2UTF-32 UTF32 \0\3\0UTF-32LE UTF32LE \0\3\1UTF-32BE UTF32BE \0"
    "\4\2UNICODE CSUNICODE \0\4\0UCS-2 UCS2 UCS-2LE UNICODELITTLE ISO-10646/UCS2 \0\4\1UCS-2BE UNICODEBIG \0"
    "\5\1UCS-4 UCS4 UCS-4BE CSUCS4 ISO-10646 10646-1:1993 10646-1:1993/UCS4 ISO-10646/UCS4 \0\5\0UCS-4LE \0\5\4WCHAR_T INTERNAL \0";

INLINE int among(const char *names, const char *name, size_t n)
{
    while (*names) {
        size_t i = 0;
        while (names[i] != ' ')
            i++;
        if (i == n && !strncmp(names, name, n))
            return 1;
        names += i + 1;
    }
    return 0;
}
NOINLINE int __lasm_find_charset(charset *to, const char *name, converter *with)
{
    char s[40];
    int n = 0, slashes = 0;
    for (; *name && slashes < 2; name++) {
        // Only ISO 10646 has a name with a slash, and one or two more may end any.
        if (*name == '/' && (name[1] == '/' || !name[1] || slashes)) {
            slashes++;
            continue;
        }
        if (slashes)
            break;
        if (n == sizeof s - 1)
            return 0;
        s[n++] = *name - 'a' < 26u ? *name - 32 : *name;
    }
    while (n && s[n - 1] == '/')
        n--;
    s[n] = 0;
    for (; with && *name;) {
        while (*name == '/' || *name == ',')
            name++;
        size_t size = 0;
        char word[12] = "";
        for (; *name && *name != '/' && *name != ','; name++, size++)
            if (size < sizeof word - 1)
                word[size] = *name & ~32;
        with->replaces |= size == 8 && !strncmp(word, "TRANSLIT", 8);
        with->skips |= size == 6 && !strncmp(word, "IGNORE", 6);
    }
    if (!n) {
        *to = (charset) { __lasm_utf8 ? UTF8 : ASCII };
        return 1;
    }
    for (const char *at = __lasm_unicode_names; at < __lasm_unicode_names + sizeof __lasm_unicode_names - 1; at += strlen(at + 2) + 3)
        if (among(at + 2, s, n)) {
            *to = (charset) { at[0], at[1] };
            return 1;
        }
    int kind = TABLE;
    for (const char *at = __lasm_charset_names; *at; at += strlen(at) + 1, kind++)
        if (among(at, s, n)) {
            *to = (charset) { kind };
            return 1;
        }
    return 0;
}

NOINLINE void __lasm_iconv_reset(converter *c)
{
    c->unread = c->from.order == MARKED;
    c->unwritten = c->to.order == MARKED;
    c->reads = c->from.order & BIG;
}
void *iconv_open(const char *to, const char *from)
{
    converter new = { 0 };
    if (!__lasm_find_charset(&new.to, to, &new) || !__lasm_find_charset(&new.from, from, 0)) {
        __lasm_errno = EINVAL;
        return (void *)-1;
    }
    converter *c = malloc(sizeof *c);
    if (!c)
        return (void *)-1;
    *c = new;
    if (c->to.kind >= TABLE) {
        const u16 *all = &__lasm_charsets[(c->to.kind - TABLE) * 128];
        for (int i = 0; i < 128; i++) {
            u8 at = all[i];
            if (!all[i])
                continue;
            while (c->back[at])
                at++;
            c->back[at] = 128 + i;
        }
    }
    __lasm_iconv_reset(c);
    return c;
}
int iconv_close(void *c)
{
    if (c == (void *)-1) {
        __lasm_errno = EBADF;
        return -1;
    }
    free(c);
    return 0;
}

enum { BAD = -1, SHORT = -2, MARK = 0xFFFFFFFF };
INLINE u32 unit(const u8 *s, int size, int big)
{
    u32 n = 0;
    for (int i = 0; i < size; i++)
        n |= s[i] << 8 * (big ? size - 1 - i : i);
    return n;
}
NOINLINE int __lasm_iconv_read(converter *c, const u8 *s, size_t n, u32 *to)
{
    int kind = c->from.kind, size = kind == UTF16 || kind == UCS2 ? 2 : 4;
    if (kind == UTF8) {
        u32 b = *s, all;
        int more = b < 0xC2 ? 0 : b < 0xE0 ? 1 : b < 0xF0 ? 2 : b < 0xF5 ? 3 : 0;
        if (b < 128)
            return *to = b, 1;
        if (!more)
            return BAD;
        all = b & 0x3F >> more;
        for (int i = 1; i <= more; i++) {
            if (i >= n)
                return SHORT;
            if (s[i] >> 6 != 2 || i == 1 && (b == 0xE0 && s[1] < 0xA0 || b == 0xED && s[1] >= 0xA0 || b == 0xF0 && s[1] < 0x90 || b == 0xF4 && s[1] >= 0x90))
                return BAD;
            all = all << 6 | s[i] & 63;
        }
        *to = all;
        return more + 1;
    }
    if (kind == ASCII || kind >= TABLE) {
        *to = *s < 128 ? *s : kind == ASCII ? 0 : __lasm_charsets[(kind - TABLE) * 128 + *s - 128];
        return *s && !*to ? BAD : 1;
    }
    if (n < size)
        return SHORT;
    u32 code = unit(s, size, c->reads);
    if (c->unread) {
        c->unread = 0;
        if (code == 0xFEFF || code == (size == 2 ? 0xFFFE : 0xFFFE0000)) {
            c->reads ^= code != 0xFEFF;
            *to = MARK;
            return size;
        }
    }
    if (kind == UTF16 && code >> 11 == 0x1B) {
        if (code >= 0xDC00)
            return BAD;
        if (n < 4)
            return SHORT;
        u32 low = unit(s + 2, 2, c->reads);
        if (low >> 10 != 0x37)
            return BAD;
        *to = 0x10000 + (code - 0xD800 << 10 | low - 0xDC00);
        return 4;
    }
    if (kind != UCS4 && code >> 11 == 0x1B || code > (kind == UCS4 ? 0x7FFFFFFF : 0x10FFFF))
        return BAD;
    *to = code;
    return size;
}

NOINLINE int __lasm_iconv_write(converter *c, u32 code, u8 *to)
{
    // The bytes of a character: 0 if the charset has none for it.
    int kind = c->to.kind, size = kind == UTF16 || kind == UCS2 ? 2 : 4;
    if (kind == ASCII || code < 128 && (kind == UTF8 || kind >= TABLE))
        return code < 128 ? to[0] = code, 1 : 0;
    if (kind >= TABLE) {
        const u16 *all = &__lasm_charsets[(kind - TABLE) * 128];
        for (u8 at = code; c->back[at]; at++)
            if (all[c->back[at] - 128] == code)
                return to[0] = c->back[at], 1;
        return 0;
    }
    if (kind != UCS4 && (code > 0x10FFFF || code >> 11 == 0x1B) || kind == UCS2 && code > 0xFFFF)
        return 0;
    if (kind == UTF8) {
        int more = code < 0x800 ? 1 : code < 0x10000 ? 2 : 3;
        to[0] = 0xFF00 >> more + 1 | code >> 6 * more;
        for (int i = 1; i <= more; i++)
            to[i] = 0x80 | code >> 6 * (more - i) & 63;
        return more + 1;
    }
    int big = c->to.order & BIG, n = 0;
    u32 units[2] = { code };
    if (kind == UTF16 && code > 0xFFFF) {
        units[0] = 0xD800 + (code - 0x10000 >> 10);
        units[1] = 0xDC00 + (code & 1023);
    }
    for (int u = 0; u < 1 + (units[1] != 0); u++)
        for (int i = 0; i < size; i++)
            to[n++] = units[u] >> 8 * (big ? size - 1 - i : i);
    return n;
}

NOINLINE const char *__lasm_letters_for(u32 code)
{
    // Every 64 characters say where they start; the ones between are counted from the one before.
    const u32 *starts = __lasm_utf8 ? __lasm_wide_starts : __lasm_plain_starts;
    const char *all = __lasm_utf8 ? __lasm_wide_letters : __lasm_plain_letters;
    if (code < starts[0])
        return 0;
    while (starts[2] <= code)
        starts += 2;
    const u8 *at = (const u8 *)all + starts[1], *end = (const u8 *)all + starts[3];
    for (u32 now = starts[0]; at < end; at += strlen((const char *)at) + 1) {
        u32 step = *at++;
        if (step == 255) {
            step = at[0] | at[1] << 8 | at[2] << 16;
            at += 3;
        }
        now += step;
        if (now >= code)
            return now == code ? (const char *)at : 0;
    }
    return 0;
}

size_t iconv(converter *c, const u8 **from, size_t *left, u8 **to, size_t *room)
{
    if (c == (void *)-1) {
        __lasm_errno = EBADF;
        return -1;
    }
    if (!from || !*from) {
        __lasm_iconv_reset(c);
        return 0;
    }
    const u8 *s = *from;
    size_t n = *left, space = *room, changed = 0;
    u8 *out = *to;
    int error = 0, skipped = 0;
    // Glibc writes the mark along with the first character, or at once if it need not read any.
    while (n || c->unwritten && c->from.order == OWN) {
        u32 code;
        u8 bytes[32];
        int took, size;
        if (c->unwritten && c->from.order == OWN) {
            size = __lasm_iconv_write(c, 0xFEFF, bytes);
            took = 0;
            goto put;
        }
        if (*s < 128 && c->from.kind <= UTF8 && c->to.kind <= UTF8) {
            if (!space) {
                error = E2BIG;
                break;
            }
            *out++ = *s++;
            space--;
            n--;
            continue;
        }
        took = __lasm_iconv_read(c, s, n, &code);
        if (took == SHORT) {
            error = EINVAL;
            break;
        }
        if (took == BAD) {
            if (!c->skips) {
                error = EILSEQ;
                break;
            }
            skipped = 1;
            took = 1;
            if (c->from.kind == UTF8)
                while (took < n && s[took] >> 6 == 2 && took < 4)
                    took++;
            else if (c->from.kind < TABLE && c->from.kind)
                took = c->from.kind == UTF16 || c->from.kind == UCS2 ? 2 : 4;
            s += took;
            n -= took;
            continue;
        }
        if (code == MARK) {
            s += took;
            n -= took;
            continue;
        }
        size = __lasm_iconv_write(c, code, bytes);
        if (!size) {
            // Glibc drops the tags of plane 14 everywhere.
            if (code >> 7 == 0xE0000 >> 7) {
                s += took;
                n -= took;
                continue;
            }
            const char *instead = c->replaces ? __lasm_letters_for(code) : 0;
            if (c->replaces && !instead)
                instead = "?";
            if (instead) {
                for (; *instead; instead++)
                    size += __lasm_iconv_write(c, (u8)*instead, bytes + size);
                changed++;
            } else if (c->skips) {
                skipped = 1;
            } else {
                error = EILSEQ;
                break;
            }
        }
        if (c->unwritten && size) {
            u8 mark[4];
            int start = __lasm_iconv_write(c, 0xFEFF, mark);
            if (start > space) {
                error = E2BIG;
                break;
            }
            for (int i = 0; i < start; i++)
                *out++ = mark[i];
            space -= start;
            c->unwritten = 0;
        }
    put:
        if (size > space) {
            error = E2BIG;
            break;
        }
        c->unwritten &= took != 0;
        for (int i = 0; i < size; i++)
            *out++ = bytes[i];
        space -= size;
        s += took;
        n -= took;
    }
    *from = s;
    *left = n;
    *to = out;
    *room = space;
    if (error || skipped) {
        __lasm_errno = error ? error : EILSEQ;
        return -1;
    }
    return changed;
}
