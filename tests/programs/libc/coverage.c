#include "libc.h"

int open(const char *, int, ...);
long read(int, void *, unsigned long);
int close(int);
int unlink(const char *);
void __gcov_dump(void);
void __gcov_reset(void);

#define FILE_NAME "/tmp/lasm/coverage.gcda"

int never(int x) { return x * 2; }
int count(int x)
{
    if (x > 3)
        return 1;
    for (int i = 0; i < x; i++)
        if (i == 1)
            printf("one\n");
    return 0;
}
void show(void)
{
    unsigned words[256];
    int fd = open(FILE_NAME, 0), n = read(fd, words, sizeof words) / 4;
    close(fd);
    // Where a function's checksums and the build's own stamp stand depends on the compiler's options.
    for (int i = 3; i < n; i++)
        if (words[i] >> 28 == 0 || words[i] >> 28 == 15)
            printf("%d:%d ", i, words[i]);
    printf("\n");
}
int main(void)
{
    unlink(FILE_NAME);
    int n = 0;
    for (int i = 0; i < 6; i++)
        n += count(i);
    if (n > 100)
        never(n);
    __gcov_dump();
    show();
    __gcov_reset();
    count(9);
    __gcov_dump();
    show();
    return 0;
}
