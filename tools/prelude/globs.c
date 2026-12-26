#include "stream.h"

extern __thread int __lasm_errno;
extern char **environ;
void *malloc(size_t n);
void *realloc(void *p, size_t n);
void free(void *p);
void *memcpy(void *to, const void *from, size_t n);
void *memmove(void *to, const void *from, size_t n);
int atoi(const char *s);
size_t strlen(const char *s);
char *strchr(const char *s, int c);
int strcmp(const char *a, const char *b);
int strcoll(const char *a, const char *b);
char *getenv(const char *name);
int setenv(const char *name, const char *value, int over);
int fnmatch(const char *pattern, const char *s, int flags);
void qsort(void *base, size_t n, size_t size, int (*order)(const void *, const void *));
void *opendir(const char *path);
void *readdir(void *folder);
int closedir(void *folder);
int snprintf(char *to, size_t size, const char *format, ...);
int fprintf(void *file, const char *format, ...);
void *popen(const char *command, const char *mode);
int pclose(void *file);
int fgetc(void *file);
int dup(int fd);
int dup2(int from, int to);
int open(const char *path, int flags, ...);
int close(int fd);
int fcntl(int fd, int what, ...);
int getpid(void);
int __lasm_openat(int folder, const char *path, int flags, int mode);
typedef struct {
    char *name, *password;
    int user, group;
    char *about, *home, *shell;
} person;
person *getpwnam(const char *name);
person *getpwuid(int id);

enum { ENOENT = 2, ENOTDIR = 20, ELOOP = 40, LONGEST = 4096 };
enum { ON_ERROR = 1, MARKS = 2, UNSORTED = 4, OFFSETS = 8, KEEPS = 16, APPENDS = 32, NO_ESCAPE = 64, DOTTED = 128, MAGIC = 256,
       OWN_FOLDERS = 512, BRACES = 1024, PLAIN = 2048, TILDE = 4096, ONLY_FOLDERS = 8192, TILDE_ONLY = 16384 };
enum { NO_SPACE = 1, ABORTED, NO_MATCH };
// `struct dirent`: where the kind of a file is, with its name after it. `struct stat`: where st_mode is.
#if defined(__arm__)
enum { KIND = 10 };
#else
enum { KIND = 18 };
#endif
#if defined(__x86_64__)
enum { MODE = 24 };
#else
enum { MODE = 16 };
#endif
enum { IS_FOLDER = 4, IS_LINK = 10 };

typedef struct {
    size_t count;
    char **all;
    size_t offset;
    int flags;
    void (*shut)(void *folder);
    void *(*next)(void *folder);
    void *(*open)(const char *path);
    int (*lstat)(const char *path, void *to);
    int (*stat)(const char *path, void *to);
} globs;
typedef struct {
    globs *to;
    int flags;
    int (*error)(const char *path, int code);
    char path[LONGEST];
} search;

int lstat64(const char *path, void *to);
int stat64(const char *path, void *to);
NOINLINE int __lasm_mode_of(search *s, int follow)
{
    __attribute__((aligned(8))) char room[256];
    int own = s->flags & OWN_FOLDERS;
    int (*look)(const char *, void *) = follow ? own ? s->to->stat : stat64 : own ? s->to->lstat : lstat64;
    int bad = look(s->path, room);
    return bad ? -1 : *(u32 *)(room + MODE) >> 12;
}
NOINLINE int __lasm_glob_add(globs *to, const char *path, int mark)
{
    size_t n = strlen(path), first = to->flags & OFFSETS ? to->offset : 0, count = first + to->count;
    // Room for 14, 30, 62 and so on, and the 0 after them.
    if (!to->all || !(count + 2 & count + 1)) {
        char **more = realloc(to->all, (to->all ? 2 * (count + 2) : 2 * first + 16) * sizeof *more);
        if (!more)
            return NO_SPACE;
        if (!to->all)
            for (size_t i = 0; i < first; i++)
                more[i] = 0;
        to->all = more;
    }
    char *copy = malloc(n + 2);
    if (!copy)
        return NO_SPACE;
    memcpy(copy, path, n);
    if (mark)
        copy[n++] = '/';
    copy[n] = 0;
    to->all[count] = copy;
    to->all[count + 1] = 0;
    to->count++;
    return 0;
}

INLINE int magic(const char *s, const char *end, int escapes)
{
    int open = 0;
    for (; s < end; s++) {
        if (*s == '*' || *s == '?' || *s == ']' && open)
            return 1;
        open |= *s == '[';
        if (*s == '\\' && escapes && s + 1 < end)
            s++;
    }
    return 0;
}
NOINLINE int __lasm_glob_from(search *s, size_t n, const char *pattern)
{
    int escapes = !(s->flags & NO_ESCAPE);
    while (*pattern == '/') {
        if (n + 1 >= LONGEST)
            return 0;
        s->path[n++] = *pattern++;
    }
    s->path[n] = 0;
    if (!*pattern) {
        int mode = n ? __lasm_mode_of(s, s->path[n - 1] == '/') : -1;
        if (mode < 0)
            return 0;
        int mark = s->flags & MARKS && s->path[n - 1] != '/' && (mode == IS_FOLDER || mode == IS_LINK && __lasm_mode_of(s, 1) == IS_FOLDER);
        return __lasm_glob_add(s->to, s->path, mark);
    }
    const char *end = strchr(pattern, '/');
    int last = !end;
    if (last)
        end = pattern + strlen(pattern);
    if (!magic(pattern, end, escapes)) {
        while (pattern < end) {
            if (escapes && *pattern == '\\' && pattern + 1 < end)
                pattern++;
            if (n + 1 >= LONGEST)
                return 0;
            s->path[n++] = *pattern++;
        }
        return __lasm_glob_from(s, n, end);
    }
    int own = s->flags & OWN_FOLDERS;
    __lasm_errno = 0;
    void *folder = (own ? s->to->open : opendir)(n ? s->path : ".");
    if (!folder) {
        if (__lasm_errno == ENOTDIR || __lasm_errno == ENOENT && n)
            return 0;
        int stops = s->error && s->error(n ? s->path : ".", __lasm_errno);
        return stops || s->flags & ON_ERROR ? ABORTED : 0;
    }
    char part[256];
    int bad = 0;
    if (end - pattern < sizeof part) {
        memcpy(part, pattern, end - pattern);
        part[end - pattern] = 0;
        // FNM_PERIOD and FNM_NOESCAPE.
        int how = (last && s->flags & DOTTED ? 0 : 4) | (escapes ? 0 : 2);
        u8 *entry;
        while (!bad && (entry = (own ? s->to->next : readdir)(folder))) {
            const char *name = (const char *)entry + KIND + 1;
            size_t size = strlen(name);
            int kind = entry[KIND];
            if ((!last || s->flags & ONLY_FOLDERS) && kind && kind != IS_FOLDER && kind != IS_LINK)
                continue;
            if (n + size + 1 >= LONGEST || fnmatch(part, name, how))
                continue;
            memcpy(s->path + n, name, size + 1);
            if ((!last || s->flags & ONLY_FOLDERS) && kind != IS_FOLDER && __lasm_mode_of(s, 1) != IS_FOLDER)
                continue;
            if (last) {
                int mark = s->flags & MARKS && (kind == IS_FOLDER || kind != 8 && __lasm_mode_of(s, 1) == IS_FOLDER);
                bad = __lasm_glob_add(s->to, s->path, mark);
            } else {
                bad = __lasm_glob_from(s, n + size, end);
            }
        }
    }
    s->path[n] = 0;
    own ? s->to->shut(folder) : (void)closedir(folder);
    return bad;
}

int __lasm_by_name(char *const *a, char *const *b) { return strcoll(*a, *b); }
void globfree(globs *to)
{
    if (to->all) {
        size_t first = to->flags & OFFSETS ? to->offset : 0;
        for (size_t i = 0; i < to->count; i++)
            free(to->all[first + i]);
        free(to->all);
    }
    to->all = 0;
    to->count = 0;
}

INLINE const char *brace_end(const char *s, int comma, int escapes)
{
    // Where the brace that starts at `s` ends, or its first comma.
    for (int depth = 0; *s; s++) {
        if (*s == '\\' && escapes && s[1])
            s++;
        else if (*s == '[') {
            const char *at = s + 1 + (s[1] == '!');
            at = strchr(at + (*at == ']'), ']');
            s = at ? at : s;
        } else if (*s == '{')
            depth++;
        else if (*s == '}' && !depth--)
            return s;
        else if (*s == ',' && comma && !depth)
            return s;
    }
    return 0;
}
NOINLINE int __lasm_glob(const char *pattern, int flags, int (*error)(const char *, int), globs *to)
{
    int escapes = !(flags & NO_ESCAPE);
    if (flags & BRACES) {
        const char *open = pattern;
        while (*open && (*open != '{' || !strcmp(open, "{}") && open == pattern || !brace_end(open + 1, 0, escapes)))
            open += *open == '\\' && escapes && open[1] ? 2 : 1;
        if (*open) {
            const char *close = brace_end(open + 1, 0, escapes);
            char *each = malloc(strlen(pattern) + 1);
            size_t before = to->count;
            if (!each)
                return NO_SPACE;
            memcpy(each, pattern, open - pattern);
            for (const char *at = open + 1;;) {
                const char *end = brace_end(at, 1, escapes);
                memcpy(each + (open - pattern), at, end - at);
                memcpy(each + (open - pattern) + (end - at), close + 1, strlen(close + 1) + 1);
                int bad = __lasm_glob(each, flags & ~(KEEPS | PLAIN), error, to);
                if (bad && bad != NO_MATCH) {
                    free(each);
                    return bad;
                }
                if (*end == '}')
                    break;
                at = end + 1;
            }
            free(each);
            return to->count > before ? 0 : flags & KEEPS ? __lasm_glob_add(to, pattern, 0) : NO_MATCH;
        }
    }
    search *s = malloc(sizeof *s);
    if (!s)
        return NO_SPACE;
    size_t before = to->count, n = 0;
    const char *at = pattern;
    int bad = 0;
    s->to = to;
    s->flags = flags;
    s->error = error;
    if (flags & (TILDE | TILDE_ONLY) && *at == '~') {
        const char *end = strchr(at, '/'), *home = 0;
        size_t size = end ? end - at : strlen(at);
        if (size == 1) {
            home = getenv("HOME");
            if (!home || !*home)
                home = getpwuid(1000)->home;
        } else if (size < 64) {
            char name[64];
            memcpy(name, at + 1, size - 1);
            name[size - 1] = 0;
            person *p = getpwnam(name);
            home = p ? p->home : 0;
        }
        if (home && strlen(home) < LONGEST) {
            n = strlen(home);
            memcpy(s->path, home, n);
            at += size;
        } else if (flags & TILDE_ONLY) {
            free(s);
            return NO_MATCH;
        }
        if (!end) {
            // One without anything after it counts whether it is there or not.
            memcpy(s->path + n, at, strlen(at) + 1);
            bad = __lasm_glob_add(to, s->path, flags & MARKS && __lasm_mode_of(s, 1) == IS_FOLDER);
            free(s);
            return bad;
        }
    }
    bad = __lasm_glob_from(s, n, at);
    free(s);
    int has = magic(pattern, pattern + strlen(pattern), escapes);
    if (has)
        to->flags |= MAGIC;
    if (bad)
        return bad;
    if (to->count == before)
        return flags & KEEPS || flags & PLAIN && !has && !strchr(pattern, '[') && !(escapes && strchr(pattern, '\\')) ? __lasm_glob_add(to, pattern, 0) : NO_MATCH;
    if (!(flags & UNSORTED))
        qsort(to->all + (flags & OFFSETS ? to->offset : 0) + before, to->count - before, sizeof *to->all, (void *)__lasm_by_name);
    return 0;
}
int glob(const char *pattern, int flags, int (*error)(const char *, int), globs *to)
{
    if (flags & ~32767) {
        __lasm_errno = 22;
        return -1;
    }
    if (!(flags & APPENDS)) {
        to->count = 0;
        to->all = 0;
    }
    to->flags = flags;
    return __lasm_glob(pattern, flags, error, to);
}
#ifdef __arm__
// Only what it calls with GLOB_ALTDIRFUNC has another layout, whose fields read here are where these are.
int __glob64_time64(const char *pattern, int flags, int (*error)(const char *, int), globs *to) { return glob(pattern, flags, error, to); }
void __globfree64_time64(globs *to) { globfree(to); }
#endif
int glob64(const char *pattern, int flags, int (*error)(const char *, int), globs *to) { return glob(pattern, flags, error, to); }
void globfree64(globs *to) { globfree(to); }
int glob_pattern_p(const char *pattern, int quote) { return magic(pattern, pattern + strlen(pattern), quote); }

enum { AT_OFFSET = 1, AFTER = 2, NO_COMMANDS = 4, AGAIN = 8, SHOWS = 16, NEEDS_VALUE = 32 };
enum { BAD_CHARACTER = 2, NO_VALUE, COMMAND, SYNTAX };
typedef struct {
    size_t count;
    char **all;
    size_t offset;
} words;
typedef struct {
    words *to;
    int flags;
    // The word so far as a pattern, in which `\` comes before what was quoted.
    char *text;
    size_t size, room;
    // Whether there is a word, even if it is empty.
    int has;
    const char *blanks;
    // Whether this is a pattern of `${name#...}`, in which what a variable holds counts too.
    int matches;
    int error;
} reader;

NOINLINE void __lasm_word_put(reader *r, int c, int quoted)
{
    if (quoted && (strchr("*?[]\\", c) || !c))
        __lasm_word_put(r, '\\', 0);
    if (r->size + 1 >= r->room) {
        char *more = realloc(r->text, r->room = 2 * r->room + 64);
        if (!more) {
            r->error = NO_SPACE;
            r->size = 0;
            r->room = 0;
            return;
        }
        r->text = more;
    }
    r->text[r->size++] = c;
    r->text[r->size] = 0;
    r->has = 1;
}
NOINLINE void __lasm_word_add(reader *r, const char *s)
{
    words *w = r->to;
    size_t first = r->flags & AT_OFFSET ? w->offset : 0, n = strlen(s) + 1;
    char **more = realloc(w->all, (first + w->count + 2) * sizeof *more), *copy = malloc(n);
    if (more)
        w->all = more;
    if (!more || !copy) {
        free(copy);
        r->error = NO_SPACE;
        return;
    }
    memcpy(copy, s, n);
    more[first + w->count++] = copy;
    more[first + w->count] = 0;
}
NOINLINE void __lasm_word_plain(char *s)
{
    char *to = s;
    for (; *s; s++)
        *to++ = *s == '\\' && s[1] ? *++s : *s;
    *to = 0;
}
NOINLINE void __lasm_word_end(reader *r)
{
    if (!r->has || r->error)
        return;
    const char *text = r->text ? r->text : "";
    globs found = { 0 };
    if (magic(text, text + r->size, 1) && !glob(text, 0, 0, &found)) {
        for (size_t i = 0; i < found.count; i++)
            __lasm_word_add(r, found.all[i]);
        globfree(&found);
    } else {
        if (r->size)
            __lasm_word_plain(r->text);
        __lasm_word_add(r, text);
    }
    r->has = 0;
    r->size = 0;
    if (r->text)
        *r->text = 0;
}
extern struct {
    int count;
    char **all;
} __lasm_given;
NOINLINE const char *__lasm_word_arguments(void)
{
    // They stay the same while the program runs.
    static char *joined;
    size_t size = 1, n = 0;
    if (joined || !__lasm_given.count)
        return joined ? joined : "";
    for (int i = 1; i <= __lasm_given.count; i++)
        size += strlen(__lasm_given.all[i]) + 1;
    if (!(joined = malloc(size)))
        return "";
    for (int i = 1; i <= __lasm_given.count; i++) {
        size_t more = strlen(__lasm_given.all[i]);
        memcpy(joined + n, __lasm_given.all[i], more);
        joined[n += more] = ' ';
        n++;
    }
    joined[n - 1] = 0;
    return joined;
}
NOINLINE void __lasm_word_value(reader *r, const char *s, int quoted)
{
    // What an expansion gave: split into words unless it is between quotes.
    if (quoted) {
        while (*s)
            __lasm_word_put(r, *s++, 1);
        return;
    }
    int after = 1;
    for (; *s; s++) {
        if (!strchr(r->blanks, *s)) {
            __lasm_word_put(r, *s, !r->matches);
            after = 0;
        } else if (*s == ' ' || *s == '\t' || *s == '\n') {
            __lasm_word_end(r);
        } else {
            // Any other separator ends a word even if there is none, but not after one it has ended.
            if (after)
                r->has = 1;
            __lasm_word_end(r);
            after = 1;
        }
    }
}

typedef struct {
    const char *at;
    int depth, error;
} sum;
NOINLINE long __lasm_word_sum(sum *s, int level)
{
    while (*s->at == ' ' || *s->at == '\t' || *s->at == '\n')
        s->at++;
    if (level == 2) {
        char c = *s->at;
        if (c == '-' || c == '+') {
            s->at++;
            long n = __lasm_word_sum(s, 2);
            return c == '-' ? -n : n;
        }
        if (c == '(') {
            s->at++;
            long n = __lasm_word_sum(s, 0);
            if (*s->at++ != ')')
                s->error = SYNTAX;
            return n;
        }
        char *end;
        long strtol(const char *, char **, int);
        long n = strtol(s->at, &end, 0);
        if (end == s->at)
            s->error = SYNTAX;
        s->at = end;
        return n;
    }
    long n = __lasm_word_sum(s, level + 1);
    while (!s->error) {
        while (*s->at == ' ' || *s->at == '\t' || *s->at == '\n')
            s->at++;
        char c = *s->at;
        if (level ? c != '*' && c != '/' : c != '+' && c != '-')
            break;
        s->at++;
        long by = __lasm_word_sum(s, level + 1);
        if (c == '/' && !by)
            s->error = SYNTAX;
        else
            n = c == '+' ? n + by : c == '-' ? n - by : c == '*' ? n * by : n / by;
    }
    return n;
}

NOINLINE void __lasm_word_run(reader *r, const char *command, size_t n, int quoted)
{
    if (r->flags & NO_COMMANDS) {
        r->error = COMMAND;
        return;
    }
    char *copy = malloc(n + 1), *all = 0;
    size_t size = 0, room = 0;
    if (!copy) {
        r->error = NO_SPACE;
        return;
    }
    memcpy(copy, command, n);
    copy[n] = 0;
    int kept = -1;
    if (!(r->flags & SHOWS)) {
        kept = fcntl(2, 1030, 3);
        int quiet = open("/dev/null", 1);
        dup2(quiet, 2);
        close(quiet);
    }
    void *file = popen(copy, "r");
    if (kept >= 0) {
        dup2(kept, 2);
        close(kept);
    }
    free(copy);
    if (!file) {
        r->error = NO_SPACE;
        return;
    }
    for (int c; (c = fgetc(file)) >= 0;) {
        if (size + 1 >= room) {
            char *more = realloc(all, room = 2 * room + 256);
            if (!more)
                break;
            all = more;
        }
        all[size++] = c;
    }
    pclose(file);
    while (size && all[size - 1] == '\n')
        size--;
    if (all) {
        all[size] = 0;
        __lasm_word_value(r, all, quoted);
        free(all);
    }
}

NOINLINE const char *__lasm_word_expand(reader *r, const char *s, int stop, int quoted);
NOINLINE const char *__lasm_word_inner(reader *r, const char *s, char **to, int pattern)
{
    reader in = { r->to, r->flags, .blanks = "", .matches = pattern };
    s = __lasm_word_expand(&in, s, '}', 0);
    r->error = in.error;
    if (in.text && !pattern)
        __lasm_word_plain(in.text);
    *to = in.text;
    return s;
}
NOINLINE const char *__lasm_word_dollar(reader *r, const char *s, int quoted)
{
    char name[128], number[24], *made = 0;
    size_t n = 0;
    if (s[0] == '(' && s[1] == '(' || s[0] == '[') {
        int square = *s == '[';
        const char *start = s += square ? 1 : 2;
        int depth = 0;
        for (; *s && (depth || *s != (square ? ']' : ')')); s++)
            depth += (*s == (square ? '[' : '(')) - (*s == (square ? ']' : ')'));
        if (*s && (square || s[1] == ')')) {
            reader in = { r->to, r->flags, .blanks = "" };
            char *copy = malloc(s - start + 1);
            if (!copy)
                return r->error = NO_SPACE, s;
            memcpy(copy, start, s - start);
            copy[s - start] = 0;
            __lasm_word_expand(&in, copy, 0, 2);
            free(copy);
            if (in.text)
                __lasm_word_plain(in.text);
            sum all = { in.text ? in.text : "0" };
            long value = in.has ? __lasm_word_sum(&all, 0) : 0;
            r->error = in.error ? in.error : all.error || *all.at && in.has ? SYNTAX : 0;
            free(in.text);
            snprintf(number, sizeof number, "%ld", value);
            __lasm_word_value(r, number, quoted);
            return s + (square ? 1 : 2);
        }
        if (square)
            return r->error = SYNTAX, s;
        s = start - 2;
    }
    if (*s == '(') {
        const char *start = ++s;
        int depth = 0, within = 0;
        for (; *s && (within || depth || *s != ')'); s++) {
            if (within) {
                if (*s == '\\' && within == '"' && s[1])
                    s++;
                else if (*s == within)
                    within = 0;
            } else if (*s == '\'' || *s == '"') {
                within = *s;
            } else if (*s == '\\' && s[1]) {
                s++;
            } else {
                depth += (*s == '(') - (*s == ')');
            }
        }
        if (!*s)
            return r->error = SYNTAX, s;
        __lasm_word_run(r, start, s - start, quoted);
        return s + 1;
    }
    int brace = *s == '{', length = brace && s[1] == '#';
    const char *from = s;
    s += brace + length;
    if ((*s | 32) - 'a' < 26u || *s == '_')
        while (((*s | 32) - 'a' < 26u || *s == '_' || *s - '0' < 10u) && n < sizeof name - 1)
            name[n++] = *s++;
    else if (*s - '0' < 10u)
        do
            name[n++] = *s++;
        while (brace && *s - '0' < 10u && n < 8);
    else if (*s && strchr("*@$#", *s))
        name[n++] = *s++;
    name[n] = 0;
    if (!n) {
        if (brace)
            return r->error = SYNTAX, s;
        __lasm_word_put(r, '$', quoted);
        return from;
    }
    const char *value = 0;
    int special = strchr("*@$#", *name) != 0, digits = *name - '0' < 10u, many = *name == '*' || *name == '@';
    // Each argument stays a word of its own.
    int apart = quoted == 1 && *name == '@' && !length;
    if (length && special && !many)
        return r->error = SYNTAX, s;
    if (*name == '$')
        value = number, snprintf(number, sizeof number, "%d", getpid());
    else if (*name == '#')
        value = number, snprintf(number, sizeof number, "%d", __lasm_given.count);
    else if (many)
        value = __lasm_word_arguments();
    else if (digits)
        value = atoi(name) <= __lasm_given.count ? __lasm_given.all[atoi(name)] : 0;
    else
        value = getenv(name);
    if (!brace)
        goto show;
    int colon = *s == ':' && s[1] && strchr("-=?+", s[1]);
    s += colon;
    int act = *s;
    if (!value && r->flags & NEEDS_VALUE && !special)
        return r->error = NO_VALUE, s;
    if (act == '}') {
        s++;
        goto show;
    }
    if (!act || !strchr("-=?+%#", act))
        return r->error = SYNTAX, s;
    s++;
    if (length || apart) {
        // Glibc takes what follows for the length, but not for the arguments.
        int set = value && (*value || !colon);
        s = __lasm_word_inner(r, s + (*s == act), &made, 1);
        if (length && !many && act != '?' && act != '%' && act != '#' && set == (act == '+')) {
            snprintf(number, sizeof number, "%d", made ? (int)strlen(made) : 0);
            __lasm_word_value(r, number, quoted);
            free(made);
            return s;
        }
        free(made);
        goto show;
    }
    int set = value && (*value || !colon);
    if (act == '%' || act == '#') {
        int most = *s == act;
        s = __lasm_word_inner(r, s + most, &made, 1);
        if (value && made && !r->error) {
            size_t size = strlen(value), best = act == '#' ? 0 : size;
            char *copy = malloc(size + 1);
            if (!copy)
                return r->error = NO_SPACE, s;
            for (size_t i = 0; i <= size; i++) {
                size_t at = (act == '#') != most ? i : size - i;
                memcpy(copy, value, size + 1);
                if (act == '#')
                    copy[at] = 0;
                if (!fnmatch(made, act == '#' ? copy : copy + at, 0)) {
                    best = at;
                    break;
                }
            }
            memcpy(copy, value, size + 1);
            if (act == '%')
                copy[best] = 0;
            __lasm_word_value(r, act == '#' ? copy + best : copy, quoted);
            free(copy);
        }
        free(made);
        return s;
    }
    if (act == '+' ? set : act == '-' && !set)
        return __lasm_word_expand(r, s, '}', quoted);
    s = __lasm_word_inner(r, s, &made, 0);
    if (act == '=' && !set && !r->error) {
        if (!special)
            setenv(name, made ? made : "", 1);
        __lasm_word_value(r, made ? made : "", quoted);
    } else if (act == '?' && !set && !r->error) {
        // Glibc says so and goes on.
        fprintf(stderr, "%s: %s\n", name, made ? made : "parameter null or not set");
    } else if (act != '+' && value) {
        __lasm_word_value(r, value, quoted);
    }
    free(made);
    return s;
show:
    if (!value && r->flags & NEEDS_VALUE && !special)
        return r->error = NO_VALUE, s;
    if (length) {
        snprintf(number, sizeof number, "%d", many ? __lasm_given.count : value ? (int)strlen(value) : 0);
        value = number;
    }
    for (int i = 1; apart && i <= __lasm_given.count; i++) {
        if (i > 1)
            __lasm_word_end(r);
        r->has = 1;
        __lasm_word_value(r, __lasm_given.all[i], 1);
        value = 0;
    }
    if (value)
        __lasm_word_value(r, value, quoted);
    return s;
}

NOINLINE const char *__lasm_word_expand(reader *r, const char *s, int stop, int quoted)
{
    // `quoted` is 1 between double quotes and 2 in arithmetic, where a quote is only a character.
    int first = 1;
    while (!r->error) {
        int c = *s++;
        if (c == stop && (c || !stop))
            return s - !c;
        if (!c) {
            r->error = SYNTAX;
        } else if (c == '\\') {
            if (!*s)
                r->error = SYNTAX;
            else if (*s == '\n')
                s++;
            else if (quoted && !strchr("$`\"\\", *s))
                __lasm_word_put(r, c, 1);
            else
                __lasm_word_put(r, *s++, 1);
        } else if (c == '$') {
            s = __lasm_word_dollar(r, s, quoted);
        } else if (c == '`') {
            const char *start = s;
            while (*s && *s != '`')
                s += *s == '\\' && s[1] ? 2 : 1;
            char *copy = malloc(s - start + 1);
            size_t n = 0;
            if (!*s || !copy) {
                r->error = copy ? SYNTAX : NO_SPACE;
                free(copy);
                break;
            }
            for (; start < s; start++) {
                if (*start == '\\' && strchr("$`\\", start[1]))
                    start++;
                copy[n++] = *start;
            }
            __lasm_word_run(r, copy, n, quoted);
            free(copy);
            s++;
        } else if (c == '"' && quoted < 2) {
            if (quoted && !stop) {
                r->error = SYNTAX;
                break;
            }
            r->has = 1;
            s = __lasm_word_expand(r, s, '"', !quoted);
        } else if (c == '\'' && !quoted) {
            r->has = 1;
            while (*s && *s != '\'')
                __lasm_word_put(r, *s++, 1);
            if (*s)
                s++;
            else
                r->error = SYNTAX;
        } else if (quoted) {
            __lasm_word_put(r, c, 1);
        } else if (c == '~' && first && !stop) {
            const char *end = s;
            while (*end && !strchr("/ \t\n:", *end) && !strchr("\\'\"$`", *end))
                end++;
            const char *home = 0;
            char name[64];
            if (end == s) {
                home = getenv("HOME");
                home = home ? home : getpwuid(1000)->home;
            } else if (end - s < sizeof name) {
                memcpy(name, s, end - s);
                name[end - s] = 0;
                person *p = getpwnam(name);
                home = p ? p->home : 0;
            }
            if (home) {
                __lasm_word_value(r, home, 1);
                s = end;
            } else {
                __lasm_word_put(r, '~', 0);
            }
        } else if (stop == '}') {
            if (*r->blanks && strchr(" \t\n", c))
                __lasm_word_end(r);
            else
                __lasm_word_put(r, c, 0);
        } else if (c == ' ' || c == '\t') {
            __lasm_word_end(r);
            first = 1;
            continue;
        } else if (strchr("\n|&;<>(){}", c)) {
            r->error = BAD_CHARACTER;
        } else {
            __lasm_word_put(r, c, 0);
        }
        first = 0;
    }
    return s;
}

void wordfree(words *w)
{
    if (w->all) {
        // The first ones may be there for the caller.
        for (char **at = w->all + w->offset; *at; at++)
            free(*at);
        free(w->all);
        w->all = 0;
    }
}
int wordexp(const char *s, words *to, int flags)
{
    if (flags & AGAIN)
        wordfree(to);
    words old = *to;
    if (!(flags & AFTER)) {
        to->count = 0;
        if (!(flags & AT_OFFSET))
            to->offset = 0;
        to->all = malloc((to->offset + 1) * sizeof *to->all);
        if (!to->all)
            return NO_SPACE;
        for (size_t i = 0; i <= to->offset; i++)
            to->all[i] = 0;
    }
    flags = to->offset ? flags | AT_OFFSET : flags & ~AT_OFFSET;
    size_t before = to->count;
    const char *blanks = getenv("IFS");
    reader r = { to, flags, .blanks = blanks ? blanks : " \t\n" };
    __lasm_word_expand(&r, s, 0, 0);
    __lasm_word_end(&r);
    free(r.text);
    if (!r.error)
        return 0;
    if (r.error == NO_SPACE)
        return NO_SPACE;
    if (flags & AFTER) {
        while (to->count > before)
            free(to->all[to->offset + --to->count]);
        to->all[to->offset + before] = 0;
        return r.error;
    }
    wordfree(to);
    *to = old;
    return r.error;
}
