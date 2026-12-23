// exit: 3
#include "libc.h"

static int by_value(const void *a, const void *b) { return *(const int *)a / 10 - *(const int *)b / 10; }

static void bye(void) { puts("bye"); }
static void first(void) { puts("first"); }

static unsigned sum(const unsigned char *p, size_t n)
{
    unsigned s = 0;
    while (n--)
        s = s * 31 + *p++;
    return s;
}

int main(void)
{
    char a[64], b[64];
    strcpy(a, "Hello, ");
    strcat(a, "World");
    strncat(a, "!!!", 1);
    strncpy(b, "abc", 10);
    printf("%s %d %s %d\n", a, (int)strlen(a), b, b[9]);
    printf("%d %d %d %d %d\n", strcmp("a", "b") < 0, strcmp("b", "a") > 0, strcmp("ab", "ab"),
        strncmp("abc", "abd", 2), strcasecmp("HeLLo", "hEllO"));
    printf("%s|%s|%s|%s|%d\n", strchr(a, 'o'), strrchr(a, 'o'), strstr(a, "Wor"), strpbrk(a, "xyzW"),
        strchr(a, 'q') == 0);
    printf("%d %d %d\n", (int)strspn("aabbcc", "ab"), (int)strcspn("aabbcc", "c"),
        (int)((char *)memchr(a, ',', 20) - a));
    for (char *t = strtok(a, " ,!"); t; t = strtok(0, " ,!"))
        printf("[%s]", t);
    puts("");
    for (char *p = strcpy(b, "MiXed 123, case."); *p; p++)
        *p = isalpha(*p) ? (*p & 32 ? toupper(*p) : tolower(*p)) : isdigit(*p) ? '#' : ispunct(*p) ? '_' : *p;
    puts(b);

    char *end;
    printf("%ld %ld %lu %lld %llu\n", strtol(" -0x1fz", &end, 0), strtol("777", 0, 8),
        strtoul("4000000000", 0, 10), strtoll("-9223372036854775809", 0, 10),
        strtoull("zz", 0, 36));
    printf("%s %d\n", end, atoi("42 is it"));

    int v[60];
    srand(7);
    for (int i = 0; i < 60; i++)
        v[i] = rand() % 500;
    qsort(v, 60, sizeof *v, by_value);
    for (int i = 0; i < 60; i++)
        printf("%d%c", v[i], i % 20 == 19 ? '\n' : ' ');
    int key = v[33];
    int *at = bsearch(&key, v, 60, sizeof *v, by_value);
    printf("%d\n", at && *at / 10 == key / 10);

    unsigned total = 0;
    unsigned char *kept[16] = { 0 };
    size_t size[16] = { 0 };
    for (int i = 0; i < 600; i++) {
        int k = rand() % 16;
        size_t n = 1 + rand() % (i % 10 ? 200 : 5000);
        if (!kept[k]) {
            kept[k] = i % 3 ? malloc(n) : calloc(n, 1);
            size[k] = i % 3 ? 0 : n;
        } else if (rand() % 2) {
            total += sum(kept[k], size[k]);
            free(kept[k]);
            kept[k] = 0;
            continue;
        } else {
            kept[k] = realloc(kept[k], n);
            size[k] = n < size[k] ? n : size[k];
        }
        total += sum(kept[k], size[k]);
        memset(kept[k], i, n);
        size[k] = n;
    }
    printf("%u\n", total);
    char *aligned = aligned_alloc(256, 512), *copy = strdup("copied");
    printf("%d %s\n", (int)((size_t)aligned % 256), copy);
    atexit(bye);
    atexit(first);
    exit(3);
}
