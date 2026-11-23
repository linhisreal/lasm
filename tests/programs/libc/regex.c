#include "libc.h"

typedef struct {
    int from, to;
} span;
typedef struct {
    void *program;
    unsigned long sizes[3];
    char *fast, *translate;
    size_t groups;
    unsigned flags;
} regex;
int regcomp(regex *, const char *, int);
int regexec(const regex *, const char *, size_t, span *, int);
size_t regerror(int, const regex *, char *, size_t);
void regfree(regex *);
char *setlocale(int, const char *);

enum { EXTENDED = 1, ICASE = 2, NEWLINE = 4, NOSUB = 8 };

void try(const char *pattern, int flags, const char *text, int how)
{
    regex r;
    span at[5];
    int code = regcomp(&r, pattern, flags);
    printf("/%s/ %d", pattern, flags);
    if (code) {
        char why[24];
        size_t need = regerror(code, &r, why, sizeof why);
        printf(" error %d %d %s\n", code, (int)need, why);
        return;
    }
    if (how & 4) {
        at[0].from = 2;
        at[0].to = strlen(text) - 1;
    }
    code = regexec(&r, text, flags & NOSUB ? 0 : 5, at, how);
    printf(" (%d) '%s' %d", (int)r.groups, text, code);
    for (int i = 0; !code && !(flags & NOSUB) && i < 5; i++)
        if (at[i].from >= 0)
            printf(" %d:%d-%d", i, at[i].from, at[i].to);
    puts("");
    regfree(&r);
}

int main(void)
{
    const char *cases[][2] = {
        { "abc", "xxabcabc" }, { "a*b", "caaab" }, { "(a|ab)(c|bcd)(d*)", "abcd" }, { "(a*)*", "aab" },
        { "(a*)+", "b" }, { "x{2,3}", "axxxxb" }, { "(foo|foobar|bar)+", "a foobarfoo" }, { "^[^@]+@[^@]+\\.com$", "me@there.com" },
        { "([0-9]+)-([0-9]+)", "tel 555-1234" }, { "[[:space:]]+$", "ends  " }, { "(a)|(b)", "b" }, { "\\bword\\b", "a word." },
        { "([a-c]+)\\1", "xabcabc" }, { "()", "z" }, { "a{0}b", "ab" }, { "[]a-]+", "x]-a" }, { "(((a)b)?c)*", "abcc" }, { ".*", "all\nof it" },
        { "(a?){3}b", "aab" }, { "((a|b)*c)*d", "abcacd" },
        { "(", "" }, { "a)", "a)" }, { "[a", "" }, { "a{2", "" }, { "*a", "" }, { "[[:none:]]", "" }, { "\\", "" }, { "[b-a]", "" }, { "a{3,2}", "" }, { "(a)\\2", "" },
    };
    for (int i = 0; i < sizeof cases / sizeof *cases; i++)
        try(cases[i][0], EXTENDED, cases[i][1], 0);
    try("\\(a\\+\\)b\\|c", 0, "xaab", 0);
    try("*a\\{1,2\\}", 0, "x*aaa", 0);
    try("a+(b)", 0, "aa+(b)", 0);
    try("x\\(^a\\|b$\\)", 0, "xb", 0);
    try("\\(x", 0, "", 0);
    try("HeLLo [w-z]+", EXTENDED | ICASE, "say HEllO WYz", 0);
    try("^b.*$", EXTENDED | NEWLINE, "abc\nbcd\nb", 0);
    try("b.c", EXTENDED | NEWLINE, "b\nc bxc", 0);
    try("(b)", EXTENDED | NOSUB, "abc", 0);
    try("^a", EXTENDED, "abc", 1);
    try("c$", EXTENDED, "abc", 2);
    try("b*", EXTENDED, "abbbbb", 4);
    // Doubles with each more letter for a matcher that tries one way after another.
    try("(x+x+)+y", EXTENDED, "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx", 0);
    try("^.é", EXTENDED, "éé", 0);
    setlocale(6, "C.UTF-8");
    try("^.é", EXTENDED, "éé", 0);
    try("[^é]+", EXTENDED, "éabü", 0);
    try("É\\w", EXTENDED | ICASE, "aéü", 0);
    return 0;
}
