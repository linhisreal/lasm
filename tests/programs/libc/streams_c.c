// exit: 3
#include "libc.h"

typedef __WCHAR_TYPE__ wchar;
extern void *stdin, *stdout, *stderr;
int getchar_unlocked(void);
int putchar_unlocked(int);
int getc_unlocked(void *);
int putc_unlocked(int, void *);
int fputs_unlocked(const char *, void *);
size_t fwrite_unlocked(const void *, size_t, size_t, void *);
size_t fread_unlocked(void *, size_t, size_t, void *);
int feof_unlocked(void *);
int ferror_unlocked(void *);
void clearerr_unlocked(void *);
int fileno_unlocked(void *);
void flockfile(void *);
int ftrylockfile(void *);
void funlockfile(void *);
int __uflow(void *);
int __overflow(void *, int);
long __getdelim(char **, size_t *, int, void *);
void *fopen(const char *, const char *);
void *freopen(const char *, const char *, void *);
int fclose(void *);
int fprintf(void *, const char *, ...);
int fscanf(void *, const char *, ...);
int fputs(const char *, void *);
char *fgets(char *, int, void *);
int fgetc(void *);
int fputc(int, void *);
int ungetc(int, void *);
size_t fread(void *, size_t, size_t, void *);
int fseek(void *, long, int);
long ftell(void *);
int fflush(void *);
int feof(void *);
int ferror(void *);
int fileno(void *);
int unlink(const char *);
int mkdir(const char *, unsigned);
int rmdir(const char *);
void *fmemopen(void *, size_t, const char *);
void *open_memstream(char **, size_t *);
void *open_wmemstream(wchar **, size_t *);
int fwprintf(void *, const wchar *, ...);
typedef struct {
    long (*read)(void *, char *, size_t);
    long (*write)(void *, const char *, size_t);
    int (*seek)(void *, i64 *, int);
    int (*close)(void *);
} calls;
void *fopencookie(void *, const char *, calls);
int setvbuf(void *, char *, int, size_t);

// What glibc's header does with the words of a `FILE`.
#define OWN(file, n) (((char **)(file))[n])
#define FAST_GET(file) (OWN(file, 1) >= OWN(file, 2) ? __uflow(file) : *(unsigned char *)OWN(file, 1)++)
#define FAST_PUT(c, file) (OWN(file, 5) >= OWN(file, 6) ? __overflow(file, (unsigned char)(c)) : (unsigned char)(*OWN(file, 5)++ = (c)))
#define FAST_END(file) ((*(int *)(file) & 16) != 0)
#define FAST_BAD(file) ((*(int *)(file) & 32) != 0)

static int left = 5, closed;
static long give(void *with, char *to, size_t n)
{
    size_t i = 0;
    for (; i < n && left; i++)
        to[i] = *(char *)with + --left;
    return i;
}
static long take(void *with, const char *from, size_t n)
{
    for (size_t i = 0; i < n; i++)
        ((int *)with)[(unsigned char)from[i] == 'x']++;
    return n;
}
static int end(void *with) { return closed++, 0; }

int main(void)
{
    char text[100], *line = 0;
    size_t room = 0;
    mkdir("/tmp/lasm-streams", 0777);
    const char *path = "/tmp/lasm-streams/a", *other = "/tmp/lasm-streams/b";
    void *f = fopen(path, "w+");
    flockfile(f);
    printf("%d %d\n", f != 0, ftrylockfile(f));
    for (const char *s = "first line\nsecond\n"; *s; s++)
        FAST_PUT(*s, f);
    putc_unlocked('t', f);
    fputs_unlocked("hird", f);
    fwrite_unlocked(":4\n", 1, 3, f);
    funlockfile(f);
    printf("%ld\n", ftell(f));
    fseek(f, 0, 0);
    int c = getc_unlocked(f);
    printf("%c%c %d\n", c, FAST_GET(f), FAST_END(f));
    printf("%ld ", __getdelim(&line, &room, '\n', f));
    printf("%s", line);
    printf("%ld ", __getdelim(&line, &room, ':', f));
    printf("%s\n", line);
    printf("%d ", (int)fread_unlocked(text, 1, 50, f));
    printf("%d %d %d %d\n", feof_unlocked(f) != 0, FAST_END(f), ferror_unlocked(f), FAST_GET(f));
    clearerr_unlocked(f);
    printf("%d %d\n", FAST_END(f), FAST_BAD(f));
    printf("%d\n", ungetc('z', f));
    printf("%c %d\n", FAST_GET(f), fileno_unlocked(f) == fileno(f));
    fclose(f);
    f = fopen(path, "r");
    printf("%d ", fputc('x', f));
    printf("%d %d\n", FAST_BAD(f), ferror(f) != 0);
    f = freopen(other, "w", f);
    fprintf(f, "%d-%s", 12, "other");
    f = freopen(other, "r", f);
    int n = 0;
    printf("%d ", fscanf(f, "%d-%99s", &n, text));
    printf("%d %s\n", n, text);
    printf("%d\n", freopen("/tmp/lasm-streams/none/x", "r", f) == 0);

    char memory[20] = "12 words here";
    f = fmemopen(memory, 13, "r");
    printf("%d ", fscanf(f, "%d %s", &n, text));
    printf("%d %s ", n, text);
    fgets(text, 100, f);
    printf("[%s] %d %ld\n", text, fgetc(f), ftell(f));
    fclose(f);
    f = fmemopen(memory, sizeof memory, "w");
    setvbuf(f, 0, 2, 0);
    fprintf(f, "%05d", 42);
    fflush(f);
    printf("%s %ld\n", memory, ftell(f));
    fclose(f);
    f = fmemopen(memory, sizeof memory, "a+");
    fputs("+more", f);
    fseek(f, 1, 0);
    fgets(text, 100, f);
    fclose(f);
    printf("%s %s\n", memory, text);

    char *grown = 0;
    size_t size = 0;
    f = open_memstream(&grown, &size);
    for (int i = 0; i < 100; i++)
        fprintf(f, "%d,", i);
    fflush(f);
    printf("%d %.12s %s\n", (int)size, grown, grown + size - 6);
    fseek(f, 0, 0);
    fputs("AB", f);
    fclose(f);
    printf("%d %.6s\n", (int)size, grown);
    free(grown);
    wchar *wide = 0;
    f = open_wmemstream(&wide, &size);
    fwprintf(f, L"%d %ls", 7, L"wide");
    fclose(f);
    printf("%d %ls\n", (int)size, wide);
    free(wide);

    char base = 'a';
    int counts[2] = { 0, 0 };
    f = fopencookie(&base, "r", (calls) { give });
    printf("%s ", fgets(text, 100, f));
    printf("%d\n", feof(f) != 0);
    fclose(f);
    f = fopencookie(counts, "w", (calls) { 0, take, 0, end });
    fputs("xaxbx", f);
    fclose(f);
    printf("%d %d %d\n", counts[0], counts[1], closed);

    printf("%d ", stdin != 0);
    putchar_unlocked('o');
    putchar_unlocked('k');
    putchar_unlocked('\n');
    printf("%d\n", getchar_unlocked());
    fflush(stdout);
    freopen(path, "w", stdout);
    printf("into the file");
    puts(" and more");
    fflush(stdout);
    f = fopen(path, "r");
    fgets(text, 100, f);
    fprintf(stderr, "%s", text);
    n = text[0] == 'i' && text[14] == 'a';
    unlink(path);
    unlink(other);
    rmdir("/tmp/lasm-streams");
    return n ? 3 : 1;
}
