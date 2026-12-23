#include "libc.h"

typedef struct file FILE;
extern FILE *stdin;
FILE *fopen(const char *, const char *);
int fclose(FILE *);
size_t fread(void *, size_t, size_t, FILE *);
size_t fwrite(const void *, size_t, size_t, FILE *);
int fgetc(FILE *);
int getchar(void);
int ungetc(int, FILE *);
char *fgets(char *, int, FILE *);
long getline(char **, size_t *, FILE *);
int fseek(FILE *, long, int);
long ftell(FILE *);
void rewind(FILE *);
int feof(FILE *);
int ferror(FILE *);
void clearerr(FILE *);
int fflush(FILE *);
int fprintf(FILE *, const char *, ...);
int fscanf(FILE *, const char *, ...);
int scanf(const char *, ...);
int remove(const char *);
int rename(const char *, const char *);
char *strerror(int);
int *__errno_location(void);

static void input(void)
{
    int a, b;
    char word[16], *line = 0;
    double d;
    size_t room = 0;
    printf("%d", scanf("%d + %d = %lf", &a, &b, &d));
    printf(" %d %d %g\n", a, b, d);
    printf("%d", scanf("%5s", word));
    printf(" %s", word);
    int c = getchar();
    printf(" %c", c);
    printf(" %d", ungetc('!', stdin));
    printf(" %c\n", getchar());
    long n = getline(&line, &room, stdin);
    printf("%ld %s", n, line);
    n = getline(&line, &room, stdin);
    printf("%ld %d\n", n, line[n - 1] == 'y');
    while ((c = getchar()) != -1)
        putchar(c);
    printf("%d %d\n", feof(stdin) != 0, scanf("%d", &a));
    free(line);
}

long syscall(long, ...);

int main(void)
{
    static const char hello[] = "from syscall\n";
#if defined(__x86_64__)
    long number = 1;
#elif defined(__arm__)
    long number = 4;
#else
    long number = 64;
#endif
    fflush(0);
    long wrote = syscall(number, 1, hello, sizeof hello - 1);
    printf("%d", (int)wrote);
    printf(" %d\n", (int)syscall(number, 99, hello, 1l));
    char text[64];
    int a = 0, b = 0;
    input();
    remove("lasm-test.txt");
    FILE *f = fopen("lasm-test.txt", "r");
    printf("%d %s\n", f == 0, strerror(*__errno_location()));
    f = fopen("lasm-test.txt", "w+");
    printf("%d\n", fprintf(f, "first line\nsecond %d %x\nlast", 42, 255));
    fflush(f);
    printf("%ld %d\n", ftell(f), fgetc(f));
    rewind(f);
    printf("%s", fgets(text, sizeof text, f));
    printf("%d", fscanf(f, "second %d %x", &a, &b));
    printf(" %d %d %ld\n", a, b, ftell(f));
    fseek(f, -4, 2);
    memset(text, 0, sizeof text);
    printf("%d", (int)fread(text, 1, 10, f));
    printf(" %s %d %d\n", text, feof(f) != 0, ferror(f) != 0);
    fseek(f, 6, 0);
    fwrite("LINE", 1, 4, f);
    fclose(f);
    f = fopen("lasm-test.txt", "a");
    fprintf(f, "!\n");
    fflush(f);
    printf("%ld\n", ftell(f));
    fclose(f);
    rename("lasm-test.txt", "lasm-test-2.txt");
    printf("%d\n", fopen("lasm-test.txt", "r") == 0);
    f = fopen("lasm-test-2.txt", "r");
    while (fgets(text, 8, f))
        printf("[%s]", text);
    printf("\n%d", (int)fwrite("x", 1, 1, f));
    printf(" %d", ferror(f) != 0);
    clearerr(f);
    printf(" %d\n", ferror(f) != 0);
    fclose(f);
    a = remove("lasm-test-2.txt");
    printf("%d %d\n", a, remove("lasm-test-2.txt"));
    printf("%s, %s, %s\n", strerror(22), strerror(0), strerror(1234));
    return 0;
}
