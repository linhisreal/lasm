#include "libc.h"

typedef __WCHAR_TYPE__ wchar;
extern void *stdin;
int sscanf(const char *, const char *, ...);
int swprintf(wchar *, size_t, const wchar *, ...);
int asprintf(char **, const char *, ...);
int vprintf(const char *, va_list);
int *__errno_location(void);
size_t wcslen(const wchar *);

void shown(const char *format, ...)
{
    va_list args, again;
    __builtin_va_start(args, format);
    __builtin_va_copy(again, args);
    vprintf(format, args);
    vprintf(format, again);
    __builtin_va_end(args);
    __builtin_va_end(again);
}

int main(void)
{
    char text[200], *made = 0;
    printf("%2$s, %1$s!\n", "world", "hello");
    printf("%3$d %1$d %2$d %1$d\n", 1, 2, 3);
    printf("[%1$*2$d] [%1$-*2$d] [%1$0*2$d]\n", 42, 8);
    printf("[%2$.*1$f] [%3$*1$.*4$Lf]\n", 6, 3.14159265358979, 2.5L, 3);
    printf("%4$lld %3$g %2$s %1$c %5$p\n", 'c', "text", 1.5, 1LL << 40, (void *)0x10);
    printf("%10$d%9$d%8$d%7$d%6$d%5$d%4$d%3$d%2$d%1$d\n", 0, 1, 2, 3, 4, 5, 6, 7, 8, 9);
    printf("%1$5.2f|%2$e|%3$x|%3$#o|%3$'d\n", 9.875, 1e-7, 255);
    shown("%2$s=%1$ld;%3$.1f\n", 7L, "seven", 0.5);
    int count = 0;
    printf("abc%1$n%2$d\n", &count, 5);
    printf("%d %d\n", snprintf(text, 8, "%2$s%1$s", "tail", "front"), count);
    puts(text);
    asprintf(&made, "%2$s-%1$s", "b", "a");
    puts(made);
    wchar wide[30];
    printf("%d\n", swprintf(wide, 30, L"%2$ls|%1$d", 12, L"wide"));
    printf("%ls\n", wide);

    *__errno_location() = 2;
    printf("%m\n");
    *__errno_location() = 13;
    printf("[%25m] [%-20m] [%.4m] %d\n", 9);
    printf("%s: %m: %s\n", "a", "b");

    char *a = (char *)1, *b = (char *)1, *c = (char *)1;
    wchar *w = 0;
    int n = 0;
    printf("%d ", sscanf("  first second:third 42", "%ms %m[^:]:%ms %d", &a, &b, &c, &n));
    printf("%s|%s|%s|%d\n", a, b, c, n);
    free(a), free(b), free(c);
    printf("%d ", sscanf("abcdef", "%3mc%ms", &a, &b));
    printf("%c%c%c|%s\n", a[0], a[1], a[2], b);
    printf("%d ", sscanf("wide text", "%mls%*[ ]%m[a-s]", &w, &c));
    printf("%d %d\n", (int)wcslen(w), c == 0);
    char *long_word = malloc(1001);
    for (int i = 0; i < 1000; i++)
        long_word[i] = 'a' + i % 26;
    long_word[1000] = 0;
    printf("%d ", sscanf(long_word, "%ms", &a));
    int same = 1;
    for (int i = 0; i <= 1000; i++)
        same &= a[i] == long_word[i];
    printf("%d\n", same);
    int x = 0, y = 0;
    printf("%d ", sscanf("10 20", "%2$d %1$d", &x, &y));
    printf("%d %d\n", x, y);
    return 0;
}
