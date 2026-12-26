#include "base.h"

#define NOINLINE __attribute__((noinline))

void *malloc(size_t n);
void *realloc(void *p, size_t n);
void free(void *p);
size_t strlen(const char *s);
int strncmp(const char *a, const char *b, size_t n);
void *memcpy(void *to, const void *from, size_t n);
size_t strlcpy(char *to, const char *from, size_t size);

// What a mangled C++ name says. A type is written around the name it declares, so it has two parts.
typedef struct {
    const char *left, *right;
} text;
typedef struct {
    const char *at;
    char *pool, *end;
    text known[64], arguments[32];
    int knowns, arguments_known, bad, depth;
    // The last part of a nested name, for its constructor, and whether arguments end it.
    const char *last;
    int templated, constructor;
} names;

NOINLINE const char *__lasm_joined(names *n, const char *a, const char *b, const char *c)
{
    size_t of[3] = { strlen(a), strlen(b), strlen(c) };
    char *to = n->pool;
    if (of[0] + of[1] + of[2] + 1 > (size_t)(n->end - to)) {
        n->bad = 1;
        return "";
    }
    memcpy(to, a, of[0]);
    memcpy(to + of[0], b, of[1]);
    memcpy(to + of[0] + of[1], c, of[2] + 1);
    n->pool = to + of[0] + of[1] + of[2] + 1;
    return to;
}
INLINE int next(names *n, char c)
{
    if (*n->at != c)
        return 0;
    n->at++;
    return 1;
}
INLINE int follows(names *n, const char *s)
{
    if (n->at[0] != s[0] || n->at[1] != s[1])
        return 0;
    n->at += 2;
    return 1;
}
INLINE void keep(names *n, text t)
{
    if (n->knowns == 64)
        n->bad = 1;
    else
        n->known[n->knowns++] = t;
}
NOINLINE const char *__lasm_digits_of_name(names *n)
{
    const char *from = n->at;
    while (*n->at >= '0' && *n->at <= '9')
        n->at++;
    char *to = n->pool;
    if (n->at - from + 1 > n->end - to) {
        n->bad = 1;
        return "";
    }
    memcpy(to, from, n->at - from);
    to[n->at - from] = 0;
    n->pool = to + (n->at - from) + 1;
    return to;
}
NOINLINE int __lasm_place(names *n, int base)
{
    // Counts from 0: `_`, `0_`, `1_`, and in base 36 for `S`.
    if (next(n, '_'))
        return 0;
    int value = 0;
    while (*n->at && *n->at != '_') {
        char c = *n->at++;
        int digit = c <= '9' ? c - '0' : c - 'A' + 10;
        if (digit < 0 || digit >= base || value > 9999)
            return n->bad = 1;
        value = value * base + digit;
    }
    n->bad |= !next(n, '_');
    return value + 1;
}

text __lasm_named_type(names *n);
const char *__lasm_full_name(names *n, int *known);
const char *__lasm_encoding(names *n);

NOINLINE const char *__lasm_whole_of_name(names *n)
{
    text t = __lasm_named_type(n);
    return __lasm_joined(n, t.left, t.right, "");
}
NOINLINE const char *__lasm_list(names *n, const char *open, const char *close, const char *ends)
{
    const char *out = open;
    int first = 1;
    while (*n->at && *n->at != 'E' && *n->at != '.' && !n->bad) {
        if (first && *n->at == 'v') {
            n->at++;
            break;
        }
        out = __lasm_joined(n, out, first ? "" : ", ", __lasm_whole_of_name(n));
        first = 0;
    }
    if (ends)
        n->bad |= !next(n, 'E');
    return __lasm_joined(n, out, close, "");
}

static const char __lasm_builtin_letters[] = "vbwcahstijlmxynofdegz";
static const char *const __lasm_builtin_words[] = { "void", "bool", "wchar_t", "char", "signed char", "unsigned char",
    "short", "unsigned short", "int", "unsigned int", "long", "unsigned long", "long long",
    "unsigned long long", "__int128", "unsigned __int128", "float", "double", "long double",
    "__float128", "..." };

NOINLINE const char *__lasm_builtin(char c)
{
    for (int i = 0; __lasm_builtin_letters[i]; i++)
        if (__lasm_builtin_letters[i] == c)
            return __lasm_builtin_words[i];
    return 0;
}

NOINLINE const char *__lasm_literal(names *n)
{
    if (follows(n, "_Z")) {
        const char *of = __lasm_encoding(n);
        n->bad |= !next(n, 'E');
        return of;
    }
    char kind = *n->at;
    const char *type = __lasm_whole_of_name(n), *minus = next(n, 'n') ? "-" : "", *value = __lasm_digits_of_name(n);
    n->bad |= !next(n, 'E');
    switch (kind) {
    case 'b': return *value == '0' ? "false" : "true";
    case 'i': return __lasm_joined(n, minus, value, "");
    case 'j': return __lasm_joined(n, value, "u", "");
    case 'l': return __lasm_joined(n, minus, value, "l");
    case 'm': return __lasm_joined(n, value, "ul", "");
    case 'x': return __lasm_joined(n, minus, value, "ll");
    case 'y': return __lasm_joined(n, value, "ull", "");
    }
    return __lasm_joined(n, __lasm_joined(n, "(", type, ")"), minus, value);
}

NOINLINE const char *__lasm_arguments(names *n, int follows_angle)
{
    const char *last = n->last;
    const char *out = follows_angle ? " <" : "<";
    text found[32];
    int count = 0;
    while (*n->at && *n->at != 'E' && !n->bad) {
        text one = { "", "" };
        if (next(n, 'J')) {
            // A pack is written as if its members were arguments.
            while (*n->at && *n->at != 'E' && !n->bad) {
                one.left = __lasm_joined(n, one.left, *one.left ? ", " : "",
                    next(n, 'L') ? __lasm_literal(n) : __lasm_whole_of_name(n));
            }
            n->bad |= !next(n, 'E');
        } else if (next(n, 'L')) {
            one.left = __lasm_literal(n);
        } else if (*n->at == 'X') {
            n->bad = 1;
        } else {
            one = __lasm_named_type(n);
        }
        const char *whole = __lasm_joined(n, one.left, one.right, "");
        out = __lasm_joined(n, out, count && *whole ? ", " : "", whole);
        if (count == 32)
            n->bad = 1;
        else
            found[count++] = one;
    }
    n->bad |= !next(n, 'E');
    n->arguments_known = count;
    for (int i = 0; i < count; i++)
        n->arguments[i] = found[i];
    n->last = last;
    return __lasm_joined(n, out, out[strlen(out) - 1] == '>' ? " >" : ">", "");
}

static const struct {
    char code[3];
    const char *name;
} __lasm_operators[] = { { "nw", " new" }, { "na", " new[]" }, { "dl", " delete" }, { "da", " delete[]" },
    { "ps", "+" }, { "ng", "-" }, { "ad", "&" }, { "de", "*" }, { "co", "~" }, { "pl", "+" }, { "mi", "-" },
    { "ml", "*" }, { "dv", "/" }, { "rm", "%" }, { "an", "&" }, { "or", "|" }, { "eo", "^" }, { "aS", "=" },
    { "pL", "+=" }, { "mI", "-=" }, { "mL", "*=" }, { "dV", "/=" }, { "rM", "%=" }, { "aN", "&=" },
    { "oR", "|=" }, { "eO", "^=" }, { "ls", "<<" }, { "rs", ">>" }, { "lS", "<<=" }, { "rS", ">>=" },
    { "eq", "==" }, { "ne", "!=" }, { "lt", "<" }, { "gt", ">" }, { "le", "<=" }, { "ge", ">=" },
    { "ss", "<=>" }, { "nt", "!" }, { "aa", "&&" }, { "oo", "||" }, { "pp", "++" }, { "mm", "--" },
    { "cm", "," }, { "pm", "->*" }, { "pt", "->" }, { "cl", "()" }, { "ix", "[]" } };

NOINLINE const char *__lasm_one_name(names *n)
{
    n->templated = n->constructor = 0;
    next(n, 'L');
    if (*n->at >= '0' && *n->at <= '9') {
        size_t length = 0;
        while (*n->at >= '0' && *n->at <= '9' && length < 100000)
            length = length * 10 + (*n->at++ - '0');
        if (length > strlen(n->at) || length + 1 > (size_t)(n->end - n->pool)) {
            n->bad = 1;
            return "";
        }
        char *to = n->pool;
        memcpy(to, n->at, length);
        to[length] = 0;
        n->pool += length + 1;
        n->at += length;
        const char *name = strncmp(to, "_GLOBAL__N_", 11) ? to : "(anonymous namespace)";
        n->last = name;
        while (next(n, 'B')) {
            const char *last = n->last;
            const char *tag = __lasm_one_name(n);
            name = __lasm_joined(n, __lasm_joined(n, name, "[abi:", tag), "]", "");
            n->last = last;
        }
        return name;
    }
    if (*n->at == 'C' || (*n->at == 'D' && n->at[1] >= '0' && n->at[1] <= '9')) {
        int gone = *n->at == 'D';
        n->constructor = 1;
        n->at += 2;
        return __lasm_joined(n, gone ? "~" : "", n->last, "");
    }
    if (follows(n, "Ul")) {
        const char *list = __lasm_list(n, "(", ")", "E");
        int which = __lasm_place(n, 10) + 1;
        char digits[12];
        int at = 11;
        digits[at] = 0;
        do
            digits[--at] = '0' + which % 10;
        while (which /= 10);
        return __lasm_joined(n, __lasm_joined(n, "{lambda", list, "#"), digits + at, "}");
    }
    if (follows(n, "Ut")) {
        int which = __lasm_place(n, 10) + 1;
        char digits[2] = { '0' + which % 10, 0 };
        n->bad |= which > 9;
        return __lasm_joined(n, "{unnamed type#", digits, "}");
    }
    if (follows(n, "cv")) {
        const char *to = __lasm_whole_of_name(n);
        n->constructor = 1;
        return __lasm_joined(n, "operator ", to, "");
    }
    for (u32 i = 0; i < sizeof __lasm_operators / sizeof *__lasm_operators; i++)
        if (follows(n, __lasm_operators[i].code))
            return __lasm_joined(n, "operator", __lasm_operators[i].name, "");
    n->bad = 1;
    return "";
}

NOINLINE const char *__lasm_known(names *n, int *whole)
{
    // After an `S`.
    *whole = 1;
    static const char codes[] = "absiod";
    static const char *const full[] = { "std::allocator", "std::basic_string", "std::string",
        "std::istream", "std::ostream", "std::iostream" };
    static const char *const last[] = { "allocator", "basic_string", "basic_string", "basic_istream",
        "basic_ostream", "basic_iostream" };
    for (int i = 0; codes[i]; i++) {
        if (next(n, codes[i])) {
            n->last = last[i];
            if (i > 1 && (*n->at == 'C' || *n->at == 'D'))
                return __lasm_joined(n, "std::", last[i], i == 2 ? "<char, std::char_traits<char>, std::allocator<char> >" : "<char, std::char_traits<char> >");
            return full[i];
        }
    }
    int place = __lasm_place(n, 36);
    if (place >= n->knowns) {
        n->bad = 1;
        return "";
    }
    return __lasm_joined(n, n->known[place].left, n->known[place].right, "");
}

NOINLINE const char *__lasm_full_name(names *n, int *known)
{
    // `known` says whether the name is one already in the list of known ones.
    const char *out = "";
    const char *after = "";
    *known = 0;
    n->templated = 0;
    if (next(n, 'N')) {
        for (;;) {
            if (next(n, 'K'))
                after = __lasm_joined(n, " const", after, "");
            else if (next(n, 'V'))
                after = __lasm_joined(n, " volatile", after, "");
            else if (next(n, 'R'))
                after = __lasm_joined(n, after, " &", "");
            else if (next(n, 'O'))
                after = __lasm_joined(n, after, " &&", "");
            else
                break;
        }
        while (!next(n, 'E')) {
            if (!*n->at || n->bad) {
                n->bad = 1;
                return "";
            }
            if (follows(n, "St")) {
                out = "std";
                continue;
            }
            if (*n->at == 'S') {
                n->at++;
                out = __lasm_known(n, known);
                continue;
            }
            if (next(n, 'I')) {
                out = __lasm_joined(n, out, __lasm_arguments(n, *out && out[strlen(out) - 1] == '<'), "");
                n->templated = 1;
            } else if (next(n, 'T')) {
                int which = __lasm_place(n, 10);
                n->bad |= which >= n->arguments_known;
                out = n->bad ? "" : n->arguments[which].left;
            } else {
                const char *part = __lasm_one_name(n);
                out = __lasm_joined(n, out, *out ? "::" : "", part);
            }
            *known = 0;
            if (*n->at != 'E')
                keep(n, (text){ out, "" });
        }
        if (*after && n->depth == 1)
            return __lasm_joined(n, out, "\1", after);
        return out;
    }
    if (next(n, 'Z')) {
        const char *inside = __lasm_encoding(n);
        n->bad |= !next(n, 'E');
        if (next(n, 's'))
            return __lasm_joined(n, inside, "::string literal", "");
        int again;
        const char *name = __lasm_full_name(n, &again);
        if (next(n, '_'))
            __lasm_digits_of_name(n);
        return __lasm_joined(n, inside, "::", name);
    }
    if (follows(n, "St")) {
        out = __lasm_joined(n, "std::", __lasm_one_name(n), "");
    } else if (*n->at == 'S') {
        n->at++;
        out = __lasm_known(n, known);
    } else {
        out = __lasm_one_name(n);
    }
    if (next(n, 'I')) {
        if (!*known)
            keep(n, (text){ out, "" });
        *known = 0;
        out = __lasm_joined(n, out, __lasm_arguments(n, *out && out[strlen(out) - 1] == '<'), "");
        n->templated = 1;
    }
    return out;
}

NOINLINE text __lasm_around(names *n, text t, const char *mark)
{
    // A function or an array is declared in brackets.
    if (*t.right == '(')
        return (text){ __lasm_joined(n, t.left, "(", mark), __lasm_joined(n, ")", t.right, "") };
    if (*t.right == ' ')
        return (text){ __lasm_joined(n, t.left, " (", mark), __lasm_joined(n, ")", t.right, "") };
    return (text){ __lasm_joined(n, t.left, mark, ""), t.right };
}

NOINLINE text __lasm_named_type(names *n)
{
    text t = { "", "" };
    if (n->bad || ++n->depth > 100) {
        n->bad = 1;
        return t;
    }
    char c = *n->at;
    const char *word = __lasm_builtin(c);
    if (word) {
        n->at++;
        n->depth--;
        t.left = word;
        return t;
    }
    if (c == 'D') {
        char kind = n->at[1];
        const char *name = kind == 'n' ? "decltype(nullptr)" : kind == 'u' ? "char8_t" : kind == 's' ? "char16_t"
            : kind == 'i' ? "char32_t" : kind == 'a' ? "auto" : 0;
        if (name) {
            n->at += 2;
            t.left = name;
            n->depth--;
            return t;
        }
        n->bad = 1;
        return t;
    }
    switch (c) {
    case 'P':
    case 'R':
    case 'O':
        n->at++;
        t = __lasm_around(n, __lasm_named_type(n), c == 'P' ? "*" : c == 'R' ? "&" : "&&");
        break;
    case 'K':
    case 'V':
        n->at++;
        t = __lasm_named_type(n);
        if (*t.right == '(')
            t.right = __lasm_joined(n, t.right, c == 'K' ? " const" : " volatile", "");
        else
            t.left = __lasm_joined(n, t.left, c == 'K' ? " const" : " volatile", "");
        break;
    case 'F': {
        n->at++;
        next(n, 'Y');
        text back = __lasm_named_type(n);
        const char *list = __lasm_list(n, "(", ")", "E");
        t.left = __lasm_joined(n, back.left, *back.right ? "" : " ", "");
        t.right = __lasm_joined(n, list, back.right, "");
        break;
    }
    case 'A': {
        n->at++;
        const char *size = __lasm_digits_of_name(n);
        n->bad |= !next(n, '_');
        text of = __lasm_named_type(n);
        const char *more = *of.right == ' ' ? of.right + 1 : of.right;
        t.left = of.left;
        t.right = __lasm_joined(n, __lasm_joined(n, " [", size, "]"), more, "");
        break;
    }
    case 'M': {
        n->at++;
        const char *of = __lasm_whole_of_name(n);
        text member = __lasm_named_type(n);
        t = __lasm_around(n, member, __lasm_joined(n, *member.right == '(' ? "" : " ", of, "::*"));
        break;
    }
    case 'T': {
        n->at++;
        int which = __lasm_place(n, 10);
        if (which >= n->arguments_known)
            n->bad = 1;
        else
            t = n->arguments[which];
        break;
    }
    default: {
        int known;
        if (c == 'S' && (n->at[1] == '_' || (n->at[1] >= '0' && n->at[1] <= '9') || (n->at[1] >= 'A' && n->at[1] <= 'Z'))) {
            const char *from = n->at++;
            int place = __lasm_place(n, 36);
            if (place < n->knowns && *n->at != 'I') {
                n->depth--;
                return n->known[place];
            }
            n->at = from;
        }
        t.left = __lasm_full_name(n, &known);
        if (known) {
            n->depth--;
            return t;
        }
    }
    }
    keep(n, t);
    n->depth--;
    return t;
}

NOINLINE const char *__lasm_encoding(names *n)
{
    static const struct {
        char code[3];
        const char *name;
    } special[] = { { "TV", "vtable for " }, { "TT", "VTT for " }, { "TI", "typeinfo for " },
        { "TS", "typeinfo name for " } };
    for (int i = 0; i < 4; i++)
        if (follows(n, special[i].code))
            return __lasm_joined(n, special[i].name, __lasm_whole_of_name(n), "");
    if (follows(n, "Th") || follows(n, "Tv")) {
        int virtual = n->at[-1] == 'v';
        for (int i = 0; i <= virtual; i++) {
            next(n, 'n');
            __lasm_digits_of_name(n);
            n->bad |= !next(n, '_');
        }
        return __lasm_joined(n, virtual ? "virtual thunk to " : "non-virtual thunk to ", __lasm_encoding(n), "");
    }
    if (follows(n, "GV")) {
        int known;
        return __lasm_joined(n, "guard variable for ", __lasm_full_name(n, &known), "");
    }
    int known, depth = n->depth;
    n->depth = 1;
    const char *name = __lasm_full_name(n, &known), *after = "";
    n->depth = depth;
    for (const char *c = name; *c; c++) {
        if (*c == 1) {
            *(char *)c = 0;
            after = c + 1;
        }
    }
    if (!*n->at || *n->at == 'E' || *n->at == '.')
        return __lasm_joined(n, name, after, "");
    text back = { "", "" };
    const char *last = name + strlen(name);
    if (n->templated && !n->constructor && last > name && last[-1] == '>') {
        back = __lasm_named_type(n);
        back.left = __lasm_joined(n, back.left, " ", "");
    }
    const char *list = __lasm_list(n, "(", ")", 0);
    return __lasm_joined(n, __lasm_joined(n, back.left, name, list), after, back.right);
}

NOINLINE char *__lasm_unmangled(const char *mangled, char **pool)
{
    names *n = malloc(sizeof *n + 65536);
    if (!n)
        return 0;
    __builtin_memset(n, 0, sizeof *n);
    n->pool = (char *)(n + 1);
    n->end = n->pool + 65536;
    n->last = "";
    n->at = mangled;
    const char *out = follows(n, "_Z") ? __lasm_encoding(n) : __lasm_whole_of_name(n);
    *pool = (char *)n;
    return n->bad || *n->at ? 0 : (char *)out;
}
void __lasm_type_name(const char *mangled, char *to, size_t size)
{
    char *pool = 0;
    const char *name = __lasm_unmangled(mangled, &pool);
    strlcpy(to, name ? name : mangled, size);
    free(pool);
}
char *__cxa_demangle(const char *mangled, char *to, size_t *size, int *status)
{
    int ignored;
    if (!status)
        status = &ignored;
    *status = -3;
    if (!mangled || (to && !size))
        return 0;
    char *pool = 0;
    const char *name = __lasm_unmangled(mangled, &pool);
    *status = pool ? -2 : -1;
    if (name) {
        size_t length = strlen(name) + 1;
        if (!to || *size < length) {
            to = realloc(to, length);
            if (size)
                *size = length;
        }
        *status = to ? 0 : -1;
        if (to)
            memcpy(to, name, length);
    } else {
        to = 0;
    }
    free(pool);
    return to;
}
