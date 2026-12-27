#include "base.h"

extern __thread int __lasm_errno;
void *memcpy(void *to, const void *from, size_t n);
int strncmp(const char *a, const char *b, size_t n);
char *strstr(const char *s, const char *find);
void free(void *p);
long read(int fd, void *to, size_t n);
long write(int fd, const void *from, size_t n);

char *getenv(const char *name);
int strcmp(const char *a, const char *b);
size_t strlen(const char *s);
char *strchr(const char *s, int c);
char *stpcpy(char *to, const char *from);
char *strdup(const char *s);
void *malloc(size_t n);
u8 *__lasm_whole_file(const char *path, long *size);
extern const char __lasm_kinds[LC_KINDS][18];
extern char __lasm_locale_names[LC_KINDS][32];

// Where each domain's catalogues are.
typedef struct bound {
    struct bound *next;
    char *domain, *folder, *set;
} bound;
bound *__lasm_bound;
typedef struct {
    u32 magic, form, count, texts, translations;
} catalogue;
// The catalogues that fit a domain and a list of languages, the first one first.
typedef struct texts {
    struct texts *next;
    const char *folder;
    char *domain, *languages;
    int kind, count;
    const catalogue *in[];
} texts;
texts *__lasm_texts;
const char __lasm_text_folder[] = "/usr/share/locale";

NOINLINE bound *__lasm_binding(const char *domain, int make)
{
    if (!domain || !*domain)
        return 0;
    bound *each = __lasm_bound;
    while (each && strcmp(each->domain, domain))
        each = each->next;
    if (!each && make && (each = malloc(sizeof *each))) {
        *each = (bound) { __lasm_bound, strdup(domain), (char *)__lasm_text_folder, 0 };
        __lasm_bound = each;
    }
    return each;
}
char *bindtextdomain(const char *domain, const char *folder)
{
    bound *of = __lasm_binding(domain, folder != 0);
    if (!of)
        return domain && *domain ? (char *)__lasm_text_folder : 0;
    if (folder && strcmp(folder, of->folder))
        of->folder = strdup(folder);
    return of->folder;
}
char *bind_textdomain_codeset(const char *domain, const char *set)
{
    bound *of = __lasm_binding(domain, set != 0);
    if (of && set)
        of->set = strdup(set);
    return of ? of->set : 0;
}
const char __lasm_first_domain[] = "messages";
char *__lasm_domain = (char *)__lasm_first_domain;
char *textdomain(const char *name)
{
    if (!name || !strcmp(name, __lasm_domain))
        return __lasm_domain;
    char *made = !*name || !strcmp(name, __lasm_first_domain) ? (char *)__lasm_first_domain : strdup(name);
    if (!made)
        return 0;
    if (__lasm_domain != __lasm_first_domain)
        free(__lasm_domain);
    return __lasm_domain = made;
}

INLINE u32 word_of(const catalogue *in, u32 at)
{
    u32 word = *(const u32 *)((const char *)in + at);
    return in->magic == 0x950412DE ? word : __builtin_bswap32(word);
}
INLINE char *copied(char *to, const char *from, const char *end)
{
    while (from < end)
        *to++ = *from++;
    return to;
}
NOINLINE void __lasm_catalogues(texts *all, const char *name, const char *end)
{
    // Tries fr_FR.UTF-8, fr_FR.utf8, fr_FR, fr.UTF-8, fr.utf8 and fr, and the same with and without a modifier.
    // The language, the set of characters, that written plainly, the country and the modifier.
    const char *from[5] = { name }, *to[5] = { end, 0, 0, 0, 0 };
    int part = 0, mask = 0;
    for (const char *s = name; s < end; s++) {
        int next = *s == '_' && part < 3 && !mask ? 3 : *s == '.' && part != 1 && part != 4 ? 1 : *s == '@' && part != 4 ? 4 : 0;
        if (next) {
            to[part] = s;
            part = next;
            from[part] = s;
            to[part] = end;
            mask |= 1 << part;
        }
    }
    char plain[40], *p = plain;
    if (mask & 2) {
        int letters = 0;
        for (const char *s = from[1] + 1; s < to[1]; s++)
            letters |= (*s | 32) - 'a' < 26u;
        *p++ = '.';
        if (!letters)
            p = stpcpy(p, "iso");
        for (const char *s = from[1] + 1; s < to[1] && p < plain + 38; s++)
            if ((*s | 32) - 'a' < 26u)
                *p++ = *s | 32;
            else if (*s - '0' < 10u)
                *p++ = *s;
        from[2] = plain;
        to[2] = p;
        mask |= 4;
    }
    size_t length = strlen(all->folder) + (end - name) + strlen(all->domain) + 90;
    char *path = malloc(length);
    for (int with = mask; with >= 0 && path; with--) {
        if (with & ~mask || (with & 6) == 6)
            continue;
        char *at = stpcpy(path, all->folder);
        *at++ = '/';
        at = copied(at, from[0], to[0]);
        for (int i = 0; i < 4; i++) {
            int which = "\3\1\2\4"[i];
            if (with >> which & 1)
                at = copied(at, from[which], to[which]);
        }
        *at++ = '/';
        at = stpcpy(stpcpy(stpcpy(at, __lasm_kinds[all->kind]), "/"), all->domain);
        stpcpy(at, ".mo");
        long size;
        catalogue *in = (catalogue *)__lasm_whole_file(path, &size);
        if (in && size >= 28 && (in->magic == 0x950412DE || in->magic == 0xDE120495) && word_of(in, 4) >> 16 < 2)
            all->in[all->count++] = in;
        else
            free(in);
    }
    free(path);
}
NOINLINE texts *__lasm_texts_of(const char *domain, int kind)
{
    const char *languages = __lasm_locale_names[kind];
    if (!*languages || !strcmp(languages, "C") || !strcmp(languages, "POSIX"))
        return 0;
    const char *wanted = getenv("LANGUAGE");
    if (wanted && *wanted)
        languages = wanted;
    bound *of = __lasm_binding(domain, 0);
    const char *folder = of ? of->folder : __lasm_text_folder;
    for (texts *each = __lasm_texts; each; each = each->next)
        if (each->folder == folder && each->kind == kind && !strcmp(each->domain, domain) && !strcmp(each->languages, languages))
            return each;
    int most = 1;
    for (const char *s = languages; *s; s++)
        most += *s == ':';
    // Each may have a catalogue for every way to leave parts of its name out.
    texts *made = malloc(sizeof *made + 12 * most * sizeof *made->in);
    if (!made)
        return 0;
    *made = (texts) { __lasm_texts, folder, strdup(domain), strdup(languages), kind, 0 };
    for (const char *s = languages; *s;) {
        const char *end = s;
        while (*end && *end != ':')
            end++;
        // The program's own texts are the C locale's.
        if ((end - s == 1 && *s == 'C') || (end - s == 5 && !strncmp(s, "POSIX", 5)))
            break;
        if (end > s)
            __lasm_catalogues(made, s, end);
        s = end + (*end == ':');
    }
    return __lasm_texts = made;
}
NOINLINE const char *__lasm_translation(const catalogue *in, const char *text, u32 *size)
{
    u32 low = 0, high = word_of(in, 8), originals = word_of(in, 12), translations = word_of(in, 16);
    while (low < high) {
        u32 at = (low + high) / 2;
        int order = strcmp(text, (const char *)in + word_of(in, originals + 8 * at + 4));
        if (!order) {
            *size = word_of(in, translations + 8 * at);
            return (const char *)in + word_of(in, translations + 8 * at + 4);
        }
        if (order < 0)
            high = at;
        else
            low = at + 1;
    }
    return 0;
}

// Which form a number takes is a C expression in the catalogue's header.
typedef struct {
    const char *at;
    unsigned long n;
} counting;
const char __lasm_counting[15][3] = { "||", "&&", "==", "!=", "<=", ">=", "<", ">", "+", "-", "*", "/", "%" };
const char __lasm_strength[13] = { 1, 2, 3, 3, 4, 4, 4, 4, 5, 5, 6, 6, 6 };
unsigned long __lasm_counted(counting *in, int least)
{
    while (*in->at == ' ' || *in->at == '\t')
        in->at++;
    unsigned long a = 0;
    char c = *in->at;
    if (c == '!') {
        in->at++;
        a = !__lasm_counted(in, 7);
    } else if (c == '(') {
        in->at++;
        a = __lasm_counted(in, 0);
        if (*in->at == ')')
            in->at++;
    } else if (c == 'n') {
        in->at++;
        a = in->n;
    } else {
        while (*in->at - '0' < 10u)
            a = 10 * a + (*in->at++ - '0');
    }
    for (;;) {
        while (*in->at == ' ' || *in->at == '\t')
            in->at++;
        if (*in->at == '?' && !least) {
            in->at++;
            unsigned long yes = __lasm_counted(in, 0);
            if (*in->at == ':')
                in->at++;
            unsigned long no = __lasm_counted(in, 0);
            return a ? yes : no;
        }
        int which = 0;
        while (which < 13 && (in->at[0] != __lasm_counting[which][0] || (__lasm_counting[which][1] && in->at[1] != __lasm_counting[which][1])))
            which++;
        if (which == 13 || __lasm_strength[which] < least)
            return a;
        in->at += 1 + (__lasm_counting[which][1] != 0);
        unsigned long b = __lasm_counted(in, __lasm_strength[which] + 1);
        if (which > 10 && !b)
            return 0;
        a = which == 0 ? a || b : which == 1 ? a && b : which == 2 ? a == b : which == 3 ? a != b : which == 4 ? a <= b
            : which == 5 ? a >= b : which == 6 ? a < b : which == 7 ? a > b : which == 8 ? a + b : which == 9 ? a - b
            : which == 10 ? a * b : which == 11 ? a / b : a % b;
    }
}
NOINLINE u32 __lasm_plural(const catalogue *in, unsigned long n)
{
    u32 size;
    const char *head = __lasm_translation(in, "", &size), *forms = head ? strstr(head, "nplurals=") : 0;
    const char *by = head ? strstr(head, "plural=") : 0;
    if (!forms || !by)
        return n != 1;
    counting how = { by + 7, n };
    u32 most = 0;
    for (forms += 9; *forms == ' '; forms++)
        ;
    while (*forms - '0' < 10u)
        most = 10 * most + (*forms++ - '0');
    unsigned long form = __lasm_counted(&how, 0);
    return form < most ? form : 0;
}

INLINE char *translated(const char *domain, const char *one, const char *many, unsigned long n, int kind)
{
    if (one && (u32)kind < LC_KINDS && kind != LC_ALL) {
        int before = __lasm_errno;
        texts *all = __lasm_texts_of(domain ? domain : __lasm_domain, kind);
        for (int i = 0; all && i < all->count; i++) {
            u32 size;
            const char *found = __lasm_translation(all->in[i], one, &size);
            if (!found)
                continue;
            if (many) {
                const char *end = found + size;
                for (u32 form = __lasm_plural(all->in[i], n); form; form--) {
                    const char *next = found + strlen(found) + 1;
                    if (next >= end)
                        break;
                    found = next;
                }
            }
            one = found;
            many = 0;
            break;
        }
        __lasm_errno = before;
    }
    return (char *)(many && n != 1 ? many : one);
}
char *dcgettext(const char *domain, const char *s, int kind) { return translated(domain, s, 0, 0, kind); }
char *dcngettext(const char *domain, const char *one, const char *many, unsigned long n, int kind)
{
    return translated(domain, one, many, n, kind);
}
char *dgettext(const char *domain, const char *s) { return dcgettext(domain, s, LC_MESSAGES); }
char *gettext(const char *s) { return dcgettext(0, s, LC_MESSAGES); }
char *dngettext(const char *domain, const char *one, const char *many, unsigned long n)
{
    return dcngettext(domain, one, many, n, LC_MESSAGES);
}
char *ngettext(const char *one, const char *many, unsigned long n) { return dcngettext(0, one, many, n, LC_MESSAGES); }

typedef struct {
    void *at;
    size_t size;
} part;
long readv(int fd, const part *parts, int n)
{
    long all = 0;
    for (int i = 0; i < n; i++) {
        long done = read(fd, parts[i].at, parts[i].size);
        if (done < 0)
            return all ? all : -1;
        all += done;
        if (done < (long)parts[i].size)
            break;
    }
    return all;
}
long writev(int fd, const part *parts, int n)
{
    long all = 0;
    for (int i = 0; i < n; i++) {
        long done = write(fd, parts[i].at, parts[i].size);
        if (done < 0)
            return all ? all : -1;
        all += done;
        if (done < (long)parts[i].size)
            break;
    }
    return all;
}

void swab(const void *from, void *to, long n)
{
    const u8 *a = from;
    u8 *b = to;
    for (; n > 1; n -= 2, a += 2, b += 2) {
        u8 first = a[0];
        b[0] = a[1];
        b[1] = first;
    }
}
