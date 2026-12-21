// exit: 4
#include "libc.h"

typedef struct { int quot, rem; } halves;
halves div(int, int);
char *strcasestr(const char *, const char *);
void *memccpy(void *, const void *, int, size_t);
char *index(const char *, int);
char *rindex(const char *, int);
int strverscmp(const char *, const char *);
char *basename(const char *);
char *__xpg_basename(char *);
char *dirname(char *);
char *strsignal(int);
char *strerror_r(int, char *, size_t);
int __xpg_strerror_r(int, char *, size_t);
int fflush(void *);
int fnmatch(const char *, const char *, int);
i64 strtoimax(const char *, char **, int);
u64 strtoumax(const char *, char **, int);
void *tsearch(const void *, void **, int (*)(const void *, const void *));
void *tfind(const void *, void *const *, int (*)(const void *, const void *));
void *tdelete(const void *, void **, int (*)(const void *, const void *));
void twalk(const void *, void (*)(const void *, int, int));
void *lfind(const void *, const void *, size_t *, size_t, int (*)(const void *, const void *));
void *lsearch(const void *, void *, size_t *, size_t, int (*)(const void *, const void *));
typedef struct { char *key; void *data; } entry;
int hcreate(size_t);
entry *hsearch(entry, int);
void hdestroy(void);
void qsort_r(void *, size_t, size_t, int (*)(const void *, const void *, void *), void *);
void *reallocarray(void *, size_t, size_t);
int at_quick_exit(void (*)(void));
_Noreturn void quick_exit(int);

static unsigned seed = 7;
static unsigned roll(unsigned n) { return (seed = seed * 1103515245 + 12345) >> 16 & 0x7fff, (seed >> 16 & 0x7fff) % n; }
static int sign(int n) { return (n > 0) - (n < 0); }
static int by_number(const void *a, const void *b) { return *(const int *)a - *(const int *)b; }
static int by_way(const void *a, const void *b, void *way) { return by_number(a, b) * *(int *)way; }
static int seen, last = -1, ordered = 1;
static void visit(const void *node, int when, int depth)
{
    if (when != 1 && when != 3)
        return;
    int n = **(int **)node;
    ordered &= n > last;
    last = n, seen++;
}
static void bye(void) { printf("quick\n"), fflush(0); }
static void never(void) { printf("never\n"); }

static void word(char *to, const char *from, int most)
{
    int n = roll(most + 1), all = strlen(from);
    while (n--)
        *to++ = from[roll(all)];
    *to = 0;
}

int main(void)
{
    char a[40], b[40];
    printf("%s|%d|%s\n", strcasestr("Hello World", "WORLD"), strcasestr("abc", "x") == 0, strcasestr("q", ""));
    unsigned sum = 0;
    for (int i = 0; i < 400; i++) {
        word(a, "aAbB1", 12), word(b, "aAbB1", 3);
        char *at = strcasestr(a, b);
        sum = sum * 31 + (at ? at - a : 99);
    }
    printf("%u\n", sum);
    for (int i = 0; i < 1500; i++) {
        word(a, "0012a.", 7), word(b, "0012a.", 7);
        sum = sum * 31 + sign(strverscmp(a, b)) + 1;
    }
    printf("%u\n", sum);
    static const int ways[] = { 0, 1, 2, 4, 5, 8, 16, 7, 32, 32 };
    for (int i = 0; i < 4000; i++) {
        int way = ways[roll(10)];
        word(a, way == 32 ? "ab*?@(|)+!" : "ab/.*?[]!-\\", 7), word(b, "ab/.Aab", 7);
        int found = fnmatch(a, b, way);
        sum = sum * 31 + found;
    }
    printf("%u\n", sum);
    printf("%d %d %d %d\n", fnmatch("*.[ch]", "file.c", 0), fnmatch("[[:upper:]]*", "Abc", 0),
        fnmatch("src/*", "src/a/b", 1), fnmatch("@(a|bc)+(d)", "bcdd", 32));
    memset(a, 0, sizeof a);
    printf("%d %s\n", (int)((char *)memccpy(a, "one:two", ':', 7) - a), a);
    printf("%s %s\n", index("a.b.c", '.'), rindex("a.b.c", '.'));
    static const char *paths[] = { "/usr/lib/x.c", "/usr/", "usr", "/", "a//b//", "", ".", "//" };
    for (int i = 0; i < 8; i++) {
        printf("%s ", basename(paths[i]));
        printf("%s ", __xpg_basename(strcpy(a, paths[i])));
        printf("%s\n", dirname(strcpy(a, paths[i])));
    }
    printf("%s|%s|%s\n", strsignal(11), strsignal(14), strsignal(99));
    int full = __xpg_strerror_r(13, b, 40), cut = __xpg_strerror_r(13, a, 4);
    printf("%d %s|%d %s\n", full, b, cut, a);
    printf("%s\n", strerror_r(2, a, 40));
    printf("%d %d\n", div(-17, 5).quot, div(-17, 5).rem);
    printf("%lld %llu\n", strtoimax("-9223372036854775808", 0, 10), strtoumax("ffffffffffffffff", 0, 16));
    printf("%d\n", reallocarray(0, ~(size_t)0 / 2, 4) == 0);

    static int numbers[500];
    void *root = 0;
    int kept = 0;
    for (int i = 0; i < 500; i++) {
        numbers[i] = roll(400);
        int **node = tsearch(&numbers[i], &root, by_number);
        kept += *node == &numbers[i];
    }
    for (int i = 0; i < 400; i += 3)
        kept -= tdelete(&i, &root, by_number) != 0;
    twalk(root, visit);
    int one = 3, two = numbers[0] % 3 ? numbers[0] : numbers[0] + 1;
    printf("%d %d %d %d\n", kept, seen, ordered, tfind(&one, &root, by_number) == 0);
    size_t n = 2;
    int list[4] = { 5, 6 };
    one = 9;
    printf("%d ", lfind(&one, list, &n, 4, by_number) == 0);
    lsearch(&one, list, &n, 4, by_number), lsearch(&one, list, &n, 4, by_number);
    printf("%d %d\n", (int)n, list[2]);
    hcreate(50);
    static char keys[50][8];
    for (long i = 0; i < 50; i++) {
        sprintf(keys[i], "key%d", (int)i);
        hsearch((entry) { keys[i], (void *)i }, 1);
    }
    printf("%d %d\n", (int)(long)hsearch((entry) { "key37", 0 }, 0)->data, hsearch((entry) { "none", 0 }, 0) == 0);
    hdestroy();
    int way = -1;
    qsort_r(numbers, 500, 4, by_way, &way);
    printf("%d\n", numbers[0] >= numbers[1] && numbers[1] >= numbers[250] && numbers[250] >= numbers[499]);
    atexit(never);
    at_quick_exit(bye);
    quick_exit(4);
}
