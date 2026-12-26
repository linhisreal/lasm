#include "base.h"

void *malloc(size_t n);
void *realloc(void *p, size_t n);
void free(void *p);
void *memcpy(void *to, const void *from, size_t n);
void *memmove(void *to, const void *from, size_t n);
void *memset(void *to, int c, size_t n);
size_t strlen(const char *s);
int strcmp(const char *a, const char *b);
size_t mbrtowc(int *to, const char *s, size_t n, void *state);
char *setlocale(int kind, const char *name);
unsigned long wctype(const char *name);
int iswctype(u32 c, unsigned long kind);
u32 towupper(u32 c);

typedef struct {
    void *program;
    unsigned long room, used, syntax;
    char *fast, *translate;
    size_t groups;
    u32 flags;
} regex;
typedef struct {
    int from, to;
} span;

enum { EXTENDED = 1, ICASE = 2, NEWLINE = 4, NOSUB = 8 };
enum { NOTBOL = 1, NOTEOL = 2, STARTEND = 4 };
enum {
    NOMATCH = 1, BADPAT, ECOLLATE, ECTYPE, EESCAPE, ESUBREG, EBRACK, EPAREN, EBRACE, BADBR, ERANGE, ESPACE, BADRPT,
    EEND, ESIZE, ERPAREN
};
enum { MOST_TIMES = 0x7FFF };

// What `word_before` and the like say of a place, for anchors.
enum { START = 1, STOP = 2, LINE_START = 4, LINE_STOP = 8, WORD_BEFORE = 16, WORD_AFTER = 32 };
enum {
    MATCH, CHAR, ANY, SET, // which take a character, then back references
    BACK, SPLIT, JUMP, OPEN, CLOSE,
    ANCHOR, // `a` bits that must be set, `b` bits that must not
    BOUNDARY, // `a` is whether the sides differ
};
typedef struct {
    u8 kind, optional;
    int a, b;
} step;
typedef struct {
    int from, to;
} range;
typedef struct {
    u32 bits[8];
    int not, many;
    u32 classes;
    range *ranges;
} set;
typedef struct {
    step *steps;
    set *sets;
    int count, room, many, flags, refs, groups, wide, any_first;
    u32 first[8];
} program;

typedef struct {
    program *p;
    const char *at, *start, *end;
    int fold, extended, error, nest, done, groups;
    // The token.
    int kind, c, anchor, size;
} parser;
enum {
    T_CHAR, T_END, T_ALT, T_STAR, T_PLUS, T_MAYBE, T_OPEN, T_CLOSE, T_BRACE, T_UNBRACE, T_BRACKET, T_ANY,
    T_ANCHOR, T_BACK, T_CLASS, T_SLASH
};

INLINE int upper(program *p, int c)
{
    return (u32)c < 128 ? c - (((u32)c - 'a' < 26) << 5) : p->wide ? towupper(c) : c;
}
INLINE int character(program *p, const char *s, const char *end, int *c)
{
    u8 first = *s;
    *c = first;
    if (first < 128 || !p->wide)
        return 1;
    char state[8] = { 0 };
    int wide;
    long n = mbrtowc(&wide, s, end - s, state);
    if (n <= 0) {
        *c = -1;
        return 1;
    }
    *c = wide;
    return n;
}

__attribute__((noinline)) int __lasm_regex_room(parser *s, int more)
{
    program *p = s->p;
    if (p->count + more > p->room) {
        int room = p->room * 2 + more + 16;
        step *steps = room < 1 << 24 ? realloc(p->steps, room * sizeof(step)) : 0;
        if (!steps) {
            s->error = s->error ? s->error : ESPACE;
            return 0;
        }
        p->steps = steps;
        p->room = room;
    }
    return 1;
}
__attribute__((noinline)) void __lasm_regex_emit(parser *s, int at, int kind, int a, int b)
{
    // Every jump is relative, so steps can go in front of whole parts.
    program *p = s->p;
    if (!__lasm_regex_room(s, 1))
        return;
    memmove(p->steps + at + 1, p->steps + at, (p->count - at) * sizeof(step));
    p->count++;
    p->steps[at] = (step) { kind, 0, a, b };
}
INLINE void emit(parser *s, int kind, int a, int b) { __lasm_regex_emit(s, s->p->count, kind, a, b); }

__attribute__((noinline)) set *__lasm_regex_set(parser *s)
{
    program *p = s->p;
    set *sets = realloc(p->sets, (p->many + 1) * sizeof(set));
    if (!sets) {
        s->error = ESPACE;
        return 0;
    }
    p->sets = sets;
    set *new = &sets[p->many];
    memset(new, 0, sizeof *new);
    emit(s, SET, p->many++, 0);
    return s->error ? 0 : new;
}
INLINE void allow(set *t, int c) { t->bits[c >> 5 & 7] |= 1u << (c & 31); }
INLINE void add_range(parser *s, set *t, int from, int to)
{
    for (int c = from; c <= to && c < 256; c++)
        allow(t, c);
    if (!s->p->wide || to < 128)
        return;
    range *ranges = realloc(t->ranges, (t->many + 1) * sizeof(range));
    if (!ranges) {
        s->error = ESPACE;
        return;
    }
    t->ranges = ranges;
    ranges[t->many++] = (range) { from, to };
}
INLINE int add_class(parser *s, set *t, const char *name)
{
    if (s->fold && (!strcmp(name, "upper") || !strcmp(name, "lower")))
        name = "alpha";
    unsigned long kind = wctype(name);
    if (!kind)
        return ECTYPE;
    for (int c = 0; c < 128; c++)
        if (iswctype(c, kind))
            allow(t, c);
    t->classes |= 1u << kind;
    return 0;
}

__attribute__((noinline)) void __lasm_regex_next(parser *s, int caret)
{
    const char *at = s->at;
    s->size = 1;
    if (at >= s->end) {
        s->kind = T_END;
        s->c = 0;
        return;
    }
    int c = (u8)*at, extended = s->extended;
    s->kind = T_CHAR;
    if (c >= 128) {
        s->size = character(s->p, at, s->end, &c);
        s->c = c < 0 ? (u8)*at : c;
        return;
    }
    s->c = c;
    if (c == '\\') {
        if (at + 1 >= s->end) {
            s->kind = T_SLASH;
            return;
        }
        s->size = 1 + character(s->p, at + 1, s->end, &c);
        s->c = c < 0 ? (u8)at[1] : c;
        s->kind = T_ANCHOR;
        switch (c) {
        case '<': s->anchor = 'f'; return;
        case '>': s->anchor = 'l'; return;
        case 'b': case 'B': case '`': case '\'': s->anchor = c; return;
        case 'w': case 'W': case 's': case 'S': s->kind = T_CLASS; return;
        }
        s->kind = (u32)c - '1' < 9 ? T_BACK : T_CHAR;
        if (extended)
            return;
        switch (c) {
        case '|': s->kind = T_ALT; break;
        case '(': s->kind = T_OPEN; break;
        case ')': s->kind = T_CLOSE; break;
        case '+': s->kind = T_PLUS; break;
        case '?': s->kind = T_MAYBE; break;
        case '{': s->kind = T_BRACE; break;
        case '}': s->kind = T_UNBRACE; break;
        }
        return;
    }
    switch (c) {
    case '*': s->kind = T_STAR; return;
    case '.': s->kind = T_ANY; return;
    case '[': s->kind = T_BRACKET; return;
    case '^':
        if (extended || caret || at == s->start) {
            s->kind = T_ANCHOR;
            s->anchor = '^';
        }
        return;
    case '$':
        if (extended || at + 1 == s->end || (at[1] == '\\' && at + 2 < s->end && (at[2] == '|' || at[2] == ')'))) {
            s->kind = T_ANCHOR;
            s->anchor = '$';
        }
        return;
    }
    if (!extended)
        return;
    switch (c) {
    case '|': s->kind = T_ALT; break;
    case '(': s->kind = T_OPEN; break;
    case ')': s->kind = T_CLOSE; break;
    case '+': s->kind = T_PLUS; break;
    case '?': s->kind = T_MAYBE; break;
    case '{': s->kind = T_BRACE; break;
    case '}': s->kind = T_UNBRACE; break;
    }
}
INLINE void advance(parser *s, int caret)
{
    if (s->kind != T_END)
        s->at += s->size;
    __lasm_regex_next(s, caret);
}

// The inside of brackets has tokens of its own.
enum { B_CHAR, B_END, B_CLOSE, B_RANGE, B_CLASS, B_SAME, B_NAMED };
typedef struct {
    int kind, c, size;
} piece;

INLINE piece peek(parser *s)
{
    const char *at = s->at;
    piece t = { B_CHAR, 0, 1 };
    if (at >= s->end)
        return (piece) { B_END, 0, 0 };
    t.size = character(s->p, at, s->end, &t.c);
    if (t.c < 0)
        t.c = (u8)*at;
    if (s->fold)
        t.c = upper(s->p, t.c);
    char after = at + 1 < s->end ? at[1] : 0;
    if (t.c == ']') {
        t.kind = B_CLOSE;
    } else if (t.c == '-') {
        // Three in a row are one that stands for itself.
        if (after == '-' && at + 2 < s->end && at[2] == '-')
            t.size = 3;
        else
            t.kind = B_RANGE;
    } else if (t.c == '[' && (after == ':' || after == '=' || after == '.')) {
        t.kind = after == ':' ? B_CLASS : after == '=' ? B_SAME : B_NAMED;
        t.c = after;
        t.size = 2;
    }
    return t;
}

INLINE int element(parser *s, piece *t, char *name, int last)
{
    s->at += t->size;
    if (t->kind >= B_CLASS) {
        int n = 0;
        for (;; n++) {
            if (n >= 32 || s->at >= s->end)
                return EBRACK;
            char c = *s->at++;
            if (s->at >= s->end)
                return EBRACK;
            if (c == t->c && *s->at == ']')
                break;
            name[n] = c;
        }
        s->at++;
        name[n] = 0;
        if (t->kind != B_CLASS) {
            int size = n ? character(s->p, name, name + n, &t->c) : 0;
            if (size != n || !n)
                t->c = -1;
            else if (s->fold)
                t->c = upper(s->p, t->c);
        }
    } else if (t->kind == B_RANGE && !last) {
        if (peek(s).kind != B_CLOSE)
            return ERANGE;
    }
    return 0;
}

__attribute__((noinline)) int __lasm_regex_brackets(parser *s)
{
    set *t = __lasm_regex_set(s);
    if (!t)
        return ESPACE;
    char name[33];
    piece now = peek(s);
    if (now.kind == B_END)
        return BADPAT;
    if (now.kind == B_CHAR && now.c == '^') {
        t->not = 1;
        if (s->p->flags & NEWLINE)
            allow(t, '\n');
        s->at++;
        now = peek(s);
        if (now.kind == B_END)
            return BADPAT;
    }
    if (now.kind == B_CLOSE)
        now.kind = B_CHAR;
    for (int first = 1;; first = 0) {
        piece from = now, to;
        int error = element(s, &from, name, first);
        if (error)
            return error;
        now = peek(s);
        int ranged = 0;
        if (from.kind != B_CLASS && from.kind != B_SAME) {
            if (now.kind == B_END)
                return EBRACK;
            if (now.kind == B_RANGE) {
                s->at += now.size;
                to = peek(s);
                if (to.kind == B_END)
                    return EBRACK;
                if (to.kind == B_CLOSE) {
                    s->at -= now.size;
                    now.kind = B_CHAR;
                } else {
                    ranged = 1;
                }
            }
        }
        if (ranged) {
            error = element(s, &to, name, 1);
            if (error)
                return error;
            now = peek(s);
            if (to.kind == B_CLASS || to.kind == B_SAME)
                return ERANGE;
            if (from.c < 0 || to.c < 0)
                return ECOLLATE;
            if (from.c > to.c)
                return ERANGE;
            add_range(s, t, from.c, to.c);
        } else if (from.kind == B_CLASS) {
            error = add_class(s, t, name);
            if (error)
                return error;
        } else {
            if (from.c < 0)
                return ECOLLATE;
            add_range(s, t, from.c, from.c);
        }
        if (s->error)
            return s->error;
        if (now.kind == B_END)
            return EBRACK;
        if (now.kind == B_CLOSE)
            break;
    }
    return 0;
}

INLINE int number(parser *s)
{
    int n = -1;
    for (;;) {
        advance(s, 0);
        if (s->kind == T_END)
            return -2;
        if (s->kind == T_UNBRACE || s->c == ',')
            return n;
        if (s->kind != T_CHAR || (u32)s->c - '0' > 9 || n == -2)
            n = -2;
        else
            n = n < 0 ? s->c - '0' : n * 10 + s->c - '0' > MOST_TIMES ? MOST_TIMES + 1 : n * 10 + s->c - '0';
    }
}

INLINE void copied(step *to, const step *from, int size)
{
    // As in glibc, only what was written first knows it is optional.
    for (int i = 0; i < size; i++)
        to[i] = (step) { from[i].kind, 0, from[i].a, from[i].b };
}

INLINE void repeat(parser *s, int from, int least, int most, int group, int *there)
{
    // `x{2,4}` is x x ((x)? x)?, and `x{2,}` is x x x*.
    program *p = s->p;
    int size = p->count - from, optional = most < 0 ? 1 : most - least;
    if (!least && !most) {
        p->count = from;
        *there = 0;
        return;
    }
    i64 total = (i64)size * (least + optional) + optional + 1;
    if (total > 1 << 22 || !__lasm_regex_room(s, total)) {
        s->error = ESPACE;
        return;
    }
    step *steps = p->steps;
    for (int i = 1; i < least; i++)
        copied(steps + from + i * size, steps + from, size);
    if (!optional) {
        p->count = from + least * size;
        return;
    }
    int at = from + least * size;
    if (least)
        copied(steps + at + optional, steps + from, size);
    else
        memmove(steps + at + optional, steps + from, size * sizeof(step));
    step *copy = steps + at + optional;
    if (group >= 0)
        copy[size - 1].optional = 1;
    for (int i = 1; i < optional; i++)
        copied(copy + i * size, copy, size);
    // The outermost option comes first and leaves out the most.
    for (int i = 0; i < optional; i++) {
        int kept = optional - i;
        steps[at + i] = (step) { SPLIT, 0, optional - i + kept * size, 0 };
    }
    p->count = at + optional + optional * size;
    if (most < 0) {
        steps[at].a++;
        steps[p->count] = (step) { JUMP, 0, at - p->count, 0 };
        p->count++;
    }
}

__attribute__((noinline)) int __lasm_regex_either(parser *s);

INLINE int item(parser *s)
{
    program *p = s->p;
    int from = p->count, there = 1, group = -1;
    switch (s->kind) {
    case T_OPEN:
        group = s->groups++;
        emit(s, OPEN, group, 0);
        advance(s, 1);
        if (s->kind != T_CLOSE) {
            if (++s->nest > 1000) {
                s->error = ESPACE;
                return 0;
            }
            __lasm_regex_either(s);
            s->nest--;
            if (!s->error && s->kind != T_CLOSE)
                s->error = EPAREN;
        }
        if (group < 9)
            s->done |= 1 << group;
        emit(s, CLOSE, group, 0);
        break;
    case T_BRACKET:
        s->at++;
        s->error = __lasm_regex_brackets(s);
        s->size = 1;
        break;
    case T_BACK: {
        int which = s->c - '1';
        if (!(s->done >> which & 1)) {
            s->error = ESUBREG;
            return 0;
        }
        if (which >= p->refs)
            p->refs = which + 1;
        emit(s, BACK, which, 0);
        break;
    }
    case T_ANCHOR: {
        switch (s->anchor) {
        case '^': emit(s, ANCHOR, LINE_START, 0); break;
        case '$': emit(s, ANCHOR, LINE_STOP, 0); break;
        case '`': emit(s, ANCHOR, START, 0); break;
        case '\'': emit(s, ANCHOR, STOP, 0); break;
        case 'f': emit(s, ANCHOR, WORD_AFTER, WORD_BEFORE); break;
        case 'l': emit(s, ANCHOR, WORD_BEFORE, WORD_AFTER); break;
        default: emit(s, BOUNDARY, s->anchor == 'b', 0);
        }
        advance(s, 0);
        return 1;
    }
    case T_CLASS: {
        set *t = __lasm_regex_set(s);
        if (t) {
            add_class(s, t, (s->c | 32) == 'w' ? "alnum" : "space");
            if ((s->c | 32) == 'w')
                allow(t, '_');
            t->not = s->c < 'a';
        }
        break;
    }
    case T_ANY:
        emit(s, ANY, 0, 0);
        break;
    case T_SLASH:
        s->error = EESCAPE;
        return 0;
    case T_ALT:
    case T_END:
        return 0;
    case T_BRACE:
    case T_STAR:
    case T_PLUS:
    case T_MAYBE:
        if (s->extended || s->kind == T_BRACE) {
            s->error = BADRPT;
            return 0;
        }
    default:
        if (s->kind == T_CLOSE && !s->extended) {
            s->error = ERPAREN;
            return 0;
        }
        emit(s, CHAR, s->fold ? upper(p, s->c) : s->c, 0);
    }
    if (s->error)
        return 0;
    advance(s, 0);
    while (s->kind == T_STAR || s->kind == T_PLUS || s->kind == T_MAYBE || s->kind == T_BRACE) {
        int least = s->kind == T_PLUS, most = s->kind == T_MAYBE ? 1 : -1;
        if (s->kind == T_BRACE) {
            least = number(s);
            if (least == -1) {
                if (s->kind != T_CHAR || s->c != ',') {
                    s->error = BADBR;
                    return 0;
                }
                least = 0;
            }
            most = least == -2 ? 0 : s->kind == T_UNBRACE ? least : s->kind == T_CHAR && s->c == ',' ? number(s) : -2;
            if (least == -2 || most == -2)
                s->error = s->kind == T_END ? EBRACE : BADBR;
            else if ((most != -1 && least > most) || s->kind != T_UNBRACE)
                s->error = BADBR;
            else if ((most == -1 ? least : most) > MOST_TIMES)
                s->error = ESIZE;
        }
        if (s->error)
            return 0;
        advance(s, 0);
        if (there)
            repeat(s, from, least, most, group, &there);
        // A group that is repeated twice over has one more thing around it.
        group = -1;
        if (s->error)
            return 0;
        if (!s->extended && (s->kind == T_STAR || s->kind == T_BRACE)) {
            s->error = BADRPT;
            return 0;
        }
    }
    return there;
}

INLINE int branch(parser *s)
{
    int there = 0;
    do
        there |= item(s);
    while (!s->error && s->kind != T_ALT && s->kind != T_END && (!s->nest || s->kind != T_CLOSE));
    return there;
}

__attribute__((noinline)) int __lasm_regex_either(parser *s)
{
    program *p = s->p;
    int from = p->count, before = s->done, there = branch(s);
    while (!s->error && s->kind == T_ALT) {
        advance(s, 1);
        int middle = p->count, right = 0;
        if (s->kind != T_ALT && s->kind != T_END && (!s->nest || s->kind != T_CLOSE)) {
            int all = s->done;
            s->done = before;
            right = branch(s);
            s->done |= all;
        }
        if (s->error)
            break;
        if (there && right) {
            __lasm_regex_emit(s, middle, JUMP, p->count - middle + 1, 0);
            __lasm_regex_emit(s, from, SPLIT, middle - from + 2, 0);
        } else if (there || right) {
            __lasm_regex_emit(s, from, SPLIT, p->count - from + 1, 0);
            there = 1;
        }
    }
    return there;
}

INLINE void clear(program *p)
{
    for (int i = 0; i < p->many; i++)
        free(p->sets[i].ranges);
    free(p->sets);
    free(p->steps);
    free(p);
}

INLINE int belongs(program *p, set *t, int c)
{
    if (c < 0)
        return 0;
    int in = 0;
    if (c < 128 || (!p->wide && c < 256)) {
        in = t->bits[c >> 5] >> (c & 31) & 1;
    } else {
        for (int i = 0; i < t->many && !in; i++)
            in = c >= t->ranges[i].from && c <= t->ranges[i].to;
        for (int kind = 1; kind < 32 && !in; kind++)
            in = t->classes >> kind & 1 && iswctype(c, kind);
    }
    return in != t->not;
}

INLINE void starts(program *p)
{
    // The bytes a match can start with, to pass over the others quickly.
    int *stack = malloc(p->count * 2 * sizeof(int)), depth = 0;
    char *seen = malloc(p->count);
    p->any_first = !stack || !seen;
    if (!p->any_first) {
        memset(seen, 0, p->count);
        stack[depth++] = 0;
    }
    while (depth && !p->any_first) {
        int at = stack[--depth];
        if (seen[at])
            continue;
        seen[at] = 1;
        step *now = &p->steps[at];
        int c = now->a;
        switch (now->kind) {
        case CHAR:
            if (p->flags & ICASE || (c >= 128 && p->wide)) {
                if (c >= 128 || p->wide) {
                    p->any_first = 1;
                    break;
                }
                p->first[c >> 5] |= 1u << (c & 31);
                if ((u32)c - 'A' < 26)
                    p->first[3] |= 1u << (c & 31);
            } else {
                p->first[c >> 5] |= 1u << (c & 31);
            }
            break;
        case SET:
            if (p->flags & ICASE || p->wide) {
                p->any_first = 1;
                break;
            }
            for (int i = 0; i < 8; i++)
                p->first[i] |= p->sets[c].not ? ~p->sets[c].bits[i] : p->sets[c].bits[i];
            break;
        case MATCH:
        case ANY:
        case BACK:
            p->any_first = 1;
            break;
        case JUMP:
            stack[depth++] = at + c;
            break;
        case SPLIT:
            stack[depth++] = at + c;
        default:
            stack[depth++] = at + 1;
        }
    }
    free(stack);
    free(seen);
}

int regcomp(regex *r, const char *pattern, int flags)
{
    program *p = malloc(sizeof *p);
    memset(r, 0, sizeof *r);
    if (!p)
        return ESPACE;
    memset(p, 0, sizeof *p);
    p->flags = flags;
    const char *locale = setlocale(LC_CTYPE, 0);
    p->wide = strcmp(locale, "C") && strcmp(locale, "POSIX");
    parser s = { .p = p, .at = pattern, .start = pattern, .end = pattern + strlen(pattern) };
    s.fold = flags & ICASE;
    s.extended = flags & EXTENDED;
    __lasm_regex_next(&s, 1);
    __lasm_regex_either(&s);
    emit(&s, MATCH, 0, 0);
    if (s.error) {
        clear(p);
        return s.error == ERPAREN ? EPAREN : s.error;
    }
    p->groups = s.groups;
    starts(p);
    r->program = p;
    r->groups = s.groups;
    return 0;
}

void regfree(regex *r)
{
    if (r->program)
        clear(r->program);
    r->program = 0;
}

size_t regerror(int code, const regex *r, char *to, size_t size)
{
    static const char texts[] = "Success\0No match\0Invalid regular expression\0Invalid collation character\0"
                                "Invalid character class name\0Trailing backslash\0Invalid back reference\0"
                                "Unmatched [, [^, [:, [., or [=\0Unmatched ( or \\(\0Unmatched \\{\0"
                                "Invalid content of \\{\\}\0Invalid range end\0Memory exhausted\0"
                                "Invalid preceding regular expression\0Premature end of regular expression\0"
                                "Regular expression too big\0Unmatched ) or \\)";
    const char *text = texts;
    while (code-- > 0)
        text += strlen(text) + 1;
    size_t need = strlen(text) + 1;
    if (size) {
        size_t n = need < size ? need : size;
        memcpy(to, text, n);
        to[n - 1] = 0;
    }
    return need;
}

// A way to match so far: its step, how much of a back reference it has passed, where it began, then
// each group's span and the spans before the last group that took something was closed.
enum { AT, PASSED, BEGAN, SPANS };
typedef struct {
    int *of, count, room;
} ways;
typedef struct {
    program *p;
    int size, groups, refs, failed;
    ways now, next, waiting;
    // Steps gone through at this place, with the groups that back references name.
    int *latest, *seen, seen_count, seen_room;
    char *open;
    int *way;
} machine;

INLINE int *more(machine *m, ways *w)
{
    if (w->count == w->room) {
        int room = w->room * 2 + 8;
        int *of = realloc(w->of, (size_t)room * m->size * sizeof(int));
        if (!of) {
            m->failed = 1;
            return 0;
        }
        w->of = of;
        w->room = room;
    }
    return w->of + w->count++ * m->size;
}
INLINE void push(machine *m, ways *w)
{
    int *to = more(m, w);
    if (to)
        for (int i = 0; i < m->size; i++)
            to[i] = m->way[i];
}

INLINE int again(machine *m, int at)
{
    int refs = m->refs * 2, size = refs + 1, *spans = m->way + SPANS;
    if (!refs) {
        int was = m->latest[at];
        m->latest[at] = 1;
        return was;
    }
    for (int i = m->latest[at]; i; i = m->seen[(i - 1) * size]) {
        int *old = m->seen + (i - 1) * size + 1, same = 1;
        for (int k = 0; k < refs; k++)
            same &= old[k] == spans[k];
        if (same)
            return 1;
    }
    if (m->seen_count == m->seen_room) {
        int room = m->seen_room * 2 + 16;
        int *seen = realloc(m->seen, (size_t)room * size * sizeof(int));
        if (!seen) {
            m->failed = 1;
            return 1;
        }
        m->seen = seen;
        m->seen_room = room;
    }
    int *new = m->seen + m->seen_count++ * size;
    new[0] = m->latest[at];
    for (int k = 0; k < refs; k++)
        new[k + 1] = spans[k];
    m->latest[at] = m->seen_count;
    return 0;
}

__attribute__((noinline)) void __lasm_regex_follow(machine *m, int place, int around)
{
    program *p = m->p;
    int *way = m->way, *spans = way + SPANS, *before = spans + 2 * m->groups, groups = m->groups;
    m->waiting.count = 0;
    int at = way[AT];
    while (!m->failed) {
        step *now = &p->steps[at];
        int go = 0, a = now->a;
        if (now->kind == SPLIT && m->open[at]) {
            // Going round without taking anything leaves the loop.
            go = a;
        } else if (!again(m, at)) {
            switch (now->kind) {
            case SPLIT:
                m->open[at] = 1;
                way[AT] = at;
                push(m, &m->waiting);
                go = 1;
                break;
            case JUMP:
                go = a;
                break;
            case OPEN:
                go = 1;
                if (a < groups) {
                    spans[2 * a] = place;
                    spans[2 * a + 1] = -1;
                }
                break;
            case CLOSE:
                go = 1;
                if (a >= groups)
                    break;
                if (spans[2 * a] < place) {
                    spans[2 * a + 1] = place;
                    for (int i = 0; i < 2 * groups; i++)
                        before[i] = spans[i];
                } else if (now->optional && before[2 * a] != -1) {
                    for (int i = 0; i < 2 * groups; i++)
                        spans[i] = before[i];
                } else {
                    spans[2 * a + 1] = place;
                }
                break;
            case ANCHOR:
                go = (around & a) == a && !(around & now->b);
                break;
            case BOUNDARY:
                go = (!(around & WORD_BEFORE) != !(around & WORD_AFTER)) == a;
                break;
            case BACK:
                if (spans[2 * a + 1] < 0)
                    break;
                if (spans[2 * a] == spans[2 * a + 1]) {
                    go = 1;
                    break;
                }
            default:
                way[AT] = at;
                way[PASSED] = 0;
                push(m, &m->next);
            }
        }
        if (go) {
            at += go;
            continue;
        }
        if (!m->waiting.count)
            break;
        int *from = m->waiting.of + --m->waiting.count * m->size;
        for (int i = 0; i < m->size; i++)
            way[i] = from[i];
        at = way[AT];
        m->open[at] = 0;
        at += p->steps[at].a;
    }
}

INLINE int is_word(program *p, int c)
{
    if (c < 0)
        return 0;
    if (c < 128 || !p->wide)
        return (u32)c - '0' < 10 || (u32)(c | 32) - 'a' < 26 || c == '_';
    return iswctype(c, 1);
}

int regexec(const regex *r, const char *text, size_t many, span *spans, int flags)
{
    if (flags & ~(NOTBOL | NOTEOL | STARTEND))
        return BADPAT;
    program *p = r->program;
    int place = 0, stop;
    if (flags & STARTEND) {
        place = spans[0].from;
        stop = spans[0].to;
    } else {
        stop = strlen(text);
    }
    if (p->flags & NOSUB)
        many = 0;
    int groups = many > 1 ? many - 1 < p->groups ? many - 1 : p->groups : 0;
    machine m = { .p = p, .refs = p->refs, .groups = groups > p->refs ? groups : p->refs };
    m.size = SPANS + 4 * m.groups;
    int kept = 2 * groups + 2;
    m.latest = malloc(p->count * sizeof(int));
    m.open = malloc(p->count);
    m.way = malloc((m.size + kept) * sizeof(int));
    if (!m.latest || !m.open || !m.way) {
        m.failed = 1;
        stop = place - 1;
    }
    int *best = m.way + m.size, found = 0, previous = -1;
    if (!m.failed) {
        memset(m.open, 0, p->count);
        memset(m.latest, 0, p->count * sizeof(int));
        if (p->wide)
            for (int at = 0; at < place;)
                at += character(p, text + at, text + stop, &previous);
        else if (place)
            previous = (u8)text[place - 1];
    }
    const char *end = text + stop;
    int lines = p->flags & NEWLINE, fold = p->flags & ICASE;
    while (!m.failed && place <= stop) {
        if (!m.now.count) {
            if (found)
                break;
            if (!p->any_first && place < stop) {
                int from = place;
                while (place < stop && !(p->first[(u8)text[place] >> 5] >> (text[place] & 31) & 1))
                    place++;
                if (place == stop)
                    break;
                if (place != from) {
                    int back = place - 1;
                    while (p->wide && back > from && ((u8)text[back] & 0xC0) == 0x80)
                        back--;
                    character(p, text + back, end, &previous);
                }
            } else if (!p->any_first) {
                break;
            }
        }
        // All ways to match go on together, the preferred ones first, so there is no going back.
        int c = -1, size = 1, around = 0;
        if (place < stop)
            size = character(p, text + place, end, &c);
        if (place == 0)
            around |= START | (flags & NOTBOL ? 0 : LINE_START);
        else if (lines && previous == '\n')
            around |= LINE_START;
        if (place == stop)
            around |= STOP | (flags & NOTEOL ? 0 : LINE_STOP);
        else if (lines && c == '\n')
            around |= LINE_STOP;
        if (is_word(p, previous))
            around |= WORD_BEFORE;
        if (is_word(p, c))
            around |= WORD_AFTER;

        ways came = m.now;
        m.next.count = 0;
        m.seen_count = 0;
        memset(m.latest, 0, p->count * sizeof(int));
        for (int i = 0; i < came.count && !m.failed; i++) {
            int *from = came.of + i * m.size;
            for (int k = 0; k < m.size; k++)
                m.way[k] = from[k];
            if (m.way[PASSED]) {
                push(&m, &m.next);
                continue;
            }
            __lasm_regex_follow(&m, place, around);
        }
        if (!found) {
            for (int k = 0; k < m.size; k++)
                m.way[k] = k < SPANS ? 0 : -1;
            m.way[BEGAN] = place;
            __lasm_regex_follow(&m, place, around);
        }
        if (m.failed)
            break;

        // Take the character.
        ways here = m.next;
        m.now.count = 0;
        int upped = fold && c >= 0 ? upper(p, c) : c;
        for (int i = 0; i < here.count && !m.failed; i++) {
            int *from = here.of + i * m.size;
            if (found && from[BEGAN] > best[0])
                break;
            step *now = &p->steps[from[AT]];
            int go = 0, passed = 0;
            switch (now->kind) {
            case MATCH:
                if (!found || from[BEGAN] < best[0] || place > best[1]) {
                    found = 1;
                    best[0] = from[BEGAN];
                    best[1] = place;
                    for (int k = 0; k < 2 * groups; k++)
                        best[k + 2] = from[SPANS + k];
                }
                break;
            case CHAR:
                go = c >= 0 ? upped == now->a : place < stop && (u8)text[place] == now->a;
                break;
            case ANY:
                go = c > 0 && !(lines && c == '\n');
                break;
            case SET:
                go = belongs(p, &p->sets[now->a], upped);
                break;
            case BACK: {
                int *group = from + SPANS + 2 * now->a, there;
                passed = from[PASSED];
                if (place == stop)
                    break;
                character(p, text + group[0] + passed, end, &there);
                go = c >= 0 ? (fold ? upper(p, there) : there) == upped : text[group[0] + passed] == text[place];
                passed += size;
                if (passed < group[1] - group[0] && go) {
                    int *to = more(&m, &m.now);
                    if (to) {
                        for (int k = 0; k < m.size; k++)
                            to[k] = from[k];
                        to[PASSED] = passed;
                    }
                    go = 0;
                }
            }
            }
            if (go) {
                int *to = more(&m, &m.now);
                if (to) {
                    for (int k = 0; k < m.size; k++)
                        to[k] = from[k];
                    to[AT]++;
                    to[PASSED] = 0;
                }
            }
        }
        if (found && !many)
            break;
        previous = c;
        place += size;
    }
    for (size_t i = 0; found && !m.failed && i < many; i++) {
        int from = i <= groups ? best[2 * i] : -1, to = i <= groups ? best[2 * i + 1] : -1;
        spans[i].from = to < 0 ? -1 : from;
        spans[i].to = to;
    }
    free(m.latest);
    free(m.open);
    free(m.way);
    free(m.now.of);
    free(m.next.of);
    free(m.waiting.of);
    free(m.seen);
    return m.failed ? ESPACE : !found;
}
