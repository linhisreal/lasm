// exit: 6
#include "libc.h"

typedef struct { int sec, min, hour, day, month, year, weekday, yearday, summer; long offset; const char *zone; } parts;
extern void *stderr;
extern char *program_invocation_short_name, *__progname;
char *strptime(const char *, const char *, parts *);
char *setlocale(int, const char *);
int getpagesize(void);
int isatty(int);
int open(const char *, int, ...);
int __open_2(const char *, int);
long write(int, const void *, size_t);
long pread(int, void *, size_t, long);
long __pread_chk(int, void *, size_t, long, size_t);
int close(int);
unsigned getuid(void);
unsigned geteuid(void);
unsigned getgid(void);
int fsync(int);
int sync(void);
int flock(int, int);
int truncate(const char *, long);
int unlink(const char *);
int *__errno_location(void);
void *fopen(const char *, const char *);
int fclose(void *);
int fileno(void *);
int fflush(void *);
void warnx(const char *, ...);
void warn(const char *, ...);
_Noreturn void errx(int, const char *, ...);
typedef struct { char system[65], node[65], release[65], version[65], machine[65], domain[65]; } names;
int uname(names *);
unsigned htonl(unsigned);
unsigned short ntohs(unsigned short);

static int unset = -1;
static void show(const char *text, const char *format)
{
    parts p = { unset, unset, unset, unset, unset, unset, unset, unset, unset };
    const char *end = strptime(text, format, &p);
    printf("%s: ", format);
    if (end)
        printf("[%s] %d-%d-%d %d:%d:%d %d %d\n", end, p.year, p.month, p.day, p.hour, p.min, p.sec, p.weekday, p.yearday);
    else
        printf("no\n");
}

int main(int count, char **args)
{
    show("2024-02-29 23:59:58 rest", "%Y-%m-%d %H:%M:%S");
    show("2024-02-29T01:02", "%FT%R");
    show("Tue, 05 Mar 2019 07:08:09", "%a, %d %b %Y %T");
    show("Wednesday December 31 99", "%A %B %d %y");
    show("12:30:15 AM", "%I:%M:%S %p");
    show("11 pm", "%I %p");
    show("60 2023", "%j %Y");
    show("03/04/05", "%D");
    show("  7%  8", " %e%% %k");
    show("Thu Jan  1 00:00:00 1970", "%c");
    show("13", "%m");
    show("2024/x", "%Y/%d");
    show("20 69", "%C %y");
    show("May 9", "%h%n%d");
    unset = 0;
    show("7", "%e");
    show("May 9", "%h%n%d");
    show("30 1999", "%U %Y");
    show("31", "%y");
    show("2020 10 3", "%Y %W %u");

    names n;
    printf("%d %s\n", uname(&n), n.system);
    printf("%u %u %u\n", getuid(), geteuid(), getgid());
    printf("%x %x\n", htonl(0x01020304), ntohs(0x1234));
    int nothing = open("/dev/null", 2), tty = isatty(nothing);
    printf("%d %d\n", tty, *__errno_location());
    int file = open("/tmp/lasm-host", 0102, 0600);
    printf("%d ", (int)write(file, "0123456789", 10));
    char text[20] = "";
    printf("%d %d %d\n", (int)__pread_chk(file, text, 4, 3, 20), fsync(file), flock(file, 2));
    puts(text);
    close(file);
    truncate("/tmp/lasm-host", 4);
    file = __open_2("/tmp/lasm-host", 0);
    printf("%d\n", (int)pread(file, text, 20, 0));
    close(file);
    unlink("/tmp/lasm-host");
    void *f = fopen("/dev/full", "w");
    printf("%d %d\n", f != 0, isatty(fileno(f)));
    fclose(f);
    printf("%d\n", program_invocation_short_name && !strcmp(program_invocation_short_name, __progname));
    fflush(0);
    warnx("%d", 5);
    *__errno_location() = 2;
    warn("file");
    errx(6, "done");
}
