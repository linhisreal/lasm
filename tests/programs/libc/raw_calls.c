// exit: 3
// Everything here goes through its own system calls.
typedef unsigned long ul;
typedef unsigned char u8;
#if defined(__x86_64__)
static long sc(long n, long a, long b, long c, long d, long e, long f)
{
    register long r10 __asm__("r10") = d, r8 __asm__("r8") = e, r9 __asm__("r9") = f;
    long r;
    __asm__ volatile("syscall"
                     : "=a"(r)
                     : "0"(n), "D"(a), "S"(b), "d"(c), "r"(r10), "r"(r8), "r"(r9)
                     : "rcx", "r11", "memory");
    return r;
}
enum {
    WRITEV = 20,
    READV = 19,
    PIPE2 = 293,
    FORK = 57,
    WAIT = 61,
    KILL = 62,
    EXITN = 231,
    PROCMASK = 14,
    ACTION = 13,
    GETPID = 39,
    UNAME = 63,
    GTOD = 96,
    FSTAT = 5,
    NEWAT = 262,
    OPENAT = 257,
    PREAD = 17,
    PWRITE = 18,
    IOCTL = 16,
    UID = 102,
    SIT = 38,
    GIT = 36,
    CLONE = 56,
    PRL = 302,
    SYSINFO = 99,
    UNLINKAT = 263,
    PAUSE = 34,
    ALARM = 37,
    CLOSE = 3,
    WRITE = 1,
    RES = 229,
    ROBUST = 273,
    LOCK = 73,
    USAGE = 98,
    TIMES = 100,
    DUP3 = 292
};
#elif defined(__aarch64__)
static long sc(long n, long a, long b, long c, long d, long e, long f)
{
    register long x8 __asm__("x8") = n, x0 __asm__("x0") = a, x1 __asm__("x1") = b, x2 __asm__("x2") = c,
                     x3 __asm__("x3") = d, x4 __asm__("x4") = e, x5 __asm__("x5") = f;
    __asm__ volatile("svc 0" : "+r"(x0) : "r"(x8), "r"(x1), "r"(x2), "r"(x3), "r"(x4), "r"(x5) : "memory");
    return x0;
}
enum {
    WRITEV = 66,
    READV = 65,
    PIPE2 = 59,
    FORK = -1,
    WAIT = 260,
    KILL = 129,
    EXITN = 94,
    PROCMASK = 135,
    ACTION = 134,
    GETPID = 172,
    UNAME = 160,
    GTOD = 169,
    FSTAT = 80,
    NEWAT = 79,
    OPENAT = 56,
    PREAD = 67,
    PWRITE = 68,
    IOCTL = 29,
    UID = 174,
    SIT = 103,
    GIT = 102,
    CLONE = 220,
    PRL = 261,
    SYSINFO = 179,
    UNLINKAT = 35,
    PAUSE = -1,
    ALARM = -1,
    CLOSE = 57,
    WRITE = 64,
    RES = 114,
    ROBUST = 99,
    LOCK = 32,
    USAGE = 165,
    TIMES = 153,
    DUP3 = 24
};
#elif defined(__arm__)
static long sc(long n, long a, long b, long c, long d, long e, long f)
{
    register long r7 __asm__("r7") = n, x0 __asm__("r0") = a, x1 __asm__("r1") = b, x2 __asm__("r2") = c,
                     x3 __asm__("r3") = d, x4 __asm__("r4") = e, x5 __asm__("r5") = f;
    __asm__ volatile("svc 0" : "+r"(x0) : "r"(r7), "r"(x1), "r"(x2), "r"(x3), "r"(x4), "r"(x5) : "memory");
    return x0;
}
enum {
    WRITEV = 146,
    READV = 145,
    PIPE2 = 359,
    FORK = 2,
    WAIT = 114,
    KILL = 37,
    EXITN = 248,
    PROCMASK = 175,
    ACTION = 174,
    GETPID = 20,
    UNAME = 122,
    GTOD = 78,
    FSTAT = 197,
    NEWAT = 327,
    OPENAT = 322,
    PREAD = 180,
    PWRITE = 181,
    IOCTL = 54,
    UID = 199,
    SIT = 104,
    GIT = 105,
    CLONE = 120,
    PRL = 369,
    SYSINFO = 116,
    UNLINKAT = 328,
    PAUSE = 29,
    ALARM = -1,
    CLOSE = 6,
    WRITE = 4,
    RES = 264,
    ROBUST = 338,
    LOCK = 143,
    USAGE = 77,
    TIMES = 43,
    DUP3 = 358
};
#else
static long sc(long n, long a, long b, long c, long d, long e, long f)
{
    register long a7 __asm__("a7") = n, x0 __asm__("a0") = a, x1 __asm__("a1") = b, x2 __asm__("a2") = c,
                     x3 __asm__("a3") = d, x4 __asm__("a4") = e, x5 __asm__("a5") = f;
    __asm__ volatile("ecall" : "+r"(x0) : "r"(a7), "r"(x1), "r"(x2), "r"(x3), "r"(x4), "r"(x5) : "memory");
    return x0;
}
enum {
    WRITEV = 66,
    READV = 65,
    PIPE2 = 59,
    FORK = -1,
    WAIT = 260,
    KILL = 129,
    EXITN = 94,
    PROCMASK = 135,
    ACTION = 134,
    GETPID = 172,
    UNAME = 160,
    GTOD = 169,
    FSTAT = 80,
    NEWAT = 79,
    OPENAT = 56,
    PREAD = 67,
    PWRITE = 68,
    IOCTL = 29,
    UID = 174,
    SIT = 103,
    GIT = 102,
    CLONE = 220,
    PRL = 261,
    SYSINFO = 179,
    UNLINKAT = 35,
    PAUSE = -1,
    ALARM = -1,
    CLOSE = 57,
    WRITE = 64,
    RES = 406,
    ROBUST = 99,
    LOCK = 32,
    USAGE = 165,
    TIMES = 153,
    DUP3 = 24
};
#endif
#define S(n, ...) S6(n, ##__VA_ARGS__, 0, 0, 0, 0, 0, 0)
#define S6(n, a, b, c, d, e, f, ...) sc(n, (long)(a), (long)(b), (long)(c), (long)(d), (long)(e), (long)(f))
#define ME sc(GETPID, 0, 0, 0, 0, 0, 0)
struct iov {
    const void* p;
    ul n;
};
static ul len(const char* s)
{
    ul n = 0;
    while (s[n])
        n++;
    return n;
}
static void say(const char* s, long v)
{
    char b[24];
    int i = 24;
    ul u = v < 0 ? -v : v;
    b[--i] = '\n';
    do
        b[--i] = '0' + u % 10;
    while (u /= 10);
    if (v < 0)
        b[--i] = '-';
    struct iov v2[3] = { { s, len(s) }, { " ", 1 }, { b + i, 24 - i } };
    S(WRITEV, 1, v2, 3);
}
static long dofork(void) { return FORK > 0 ? S(FORK) : S(CLONE, 17); }
static volatile int hits, last;
static void on(int s, int* info, void* u)
{
    hits++;
    last = s;
    if (info[0] != s)
        last = -1;
}
struct act {
    void* h;
    ul fl;
#ifndef __riscv
    void* rest;
#endif
    unsigned m[2];
};
#ifdef __x86_64__
__asm__(".text\nback: mov $15,%eax\nsyscall\n");
extern char back[];
#define REST back
#define RF 0x4000000
#else
#define REST 0
#define RF 0
#endif
static long act(int s, void* h, ul fl)
{
    struct act a = { 0 };
    a.h = h;
    a.fl = fl | RF;
#ifndef __riscv
    a.rest = REST;
#endif
    return S(ACTION, s, &a, 0, 8);
}
static char big[512];
static void must(int ok, int line)
{
    if (!ok)
        say("wrong at line", line);
}
#define MUST(x) must(x, __LINE__)
int main(void)
{
    say("uid is number", S(UID) >= 0);
    say("uname", S(UNAME, big));
    say(big, 0);
    int p[2];
    say("pipe", S(PIPE2, p, 0));
    long id = dofork();
    if (!id) {
        struct iov w[2] = { { "from ", 5 }, { "child", 5 } };
        say("child writes", S(WRITEV, p[1], w, 2));
        S(EXITN, 7);
    }
    int st = 0;
    say("wait", S(WAIT, id, &st, 0, 0) == id);
    say("status", st);
    char x[4] = { 0 }, y[10] = { 0 };
    struct iov r[2] = { { x, 3 }, { y, 9 } };
    S(CLOSE, p[1]);
    long g = S(READV, p[0], r, 2);
    say("readv", g);
    say(x, 1);
    say(y, 2);
    say("end", S(READV, p[0], r, 2));
    id = dofork();
    if (!id) {
        S(KILL, ME, 15);
        say("not here", 0);
    }
    S(WAIT, id, &st, 0, 0);
    say("killed by", st);
    say("sigaction", act(10, on, 4));
    S(KILL, ME, 10);
    say("hits", hits);
    say("last", last);
    unsigned m[2] = { 1u << 9, 0 }, o[2] = { 9, 9 };
    say("mask", S(PROCMASK, 0, m, o, 8));
    say("old", o[0]);
    S(KILL, ME, 10);
    say("kept", hits);
    S(PROCMASK, 1, m, o, 8);
    say("old", o[0]);
    say("then", hits);
    say("ignore", act(12, (void*)1, 0));
    S(KILL, ME, 12);
    say("bad", act(9, on, 0));
    say("badsig", S(KILL, ME, 99));
    say("none", S(KILL, 99999999, 0));
    id = dofork();
    if (!id) {
        m[0] = 1u << 14;
        S(PROCMASK, 0, m, 0, 8);
        S(KILL, ME, 15);
        say("held", 1);
        S(PROCMASK, 1, m, 0, 8);
        say("not here", 0);
    }
    S(WAIT, id, &st, 0, 0);
    say("killed by", st);
    int f = S(OPENAT, -100, "raw.tmp", 0x242, 0600);
    say("open", f > 2);
    say("pwrite",
        S(PWRITE, f, "abcdefgh", 8,
#ifdef __arm__
            0,
#endif
            4));
    say("pread",
        S(PREAD, f, y, 4,
#ifdef __arm__
            0,
#endif
            6));
    y[4] = 0;
    y[2] = 0;
    say(y, 0);
#ifndef __riscv
    MUST(!S(FSTAT, f, big) && *(int*)(big + 48) == 12);
#ifdef __x86_64__
    MUST(*(int*)(big + 24) == 0100600);
#else
    MUST(*(int*)(big + 16) == 0100600);
#endif
    MUST(!S(NEWAT, -100, "raw.tmp", big, 0) && *(int*)(big + 48) == 12);
    MUST(S(NEWAT, -100, "nope", big, 0) == -2);
    MUST(!S(GTOD, big) && *(ul*)big > 1600000000);
#endif
    say("ioctl", S(IOCTL, f, 0x5401, big));
    say("ioctl", S(IOCTL, 77, 0x5401, big));
    say("lock", S(LOCK, f, 2));
    say("robust", S(ROBUST, big, sizeof(long) * 3));
    S(UNLINKAT, -100, "raw.tmp", 0);
    say("sysinfo", S(SYSINFO, big));
    say("usage", S(USAGE, 0, big));
    say("res", S(RES, 1, big));
    say("limit", S(PRL, 0, 7, 0, big));
#ifndef __riscv
    long t[4] = { 0, 0, 0, 20000 }, t2[4] = { 0, 0, 5, 0 }, t3[4];
    act(14, on, 4);
    hits = 0;
    MUST(!S(SIT, 0, t, 0));
    while (!hits)
        ;
    MUST(last == 14);
    S(SIT, 0, t2, 0);
    S(GIT, 0, t3);
    MUST(t3[2] == 4 || t3[2] == 5);
    t2[2] = 0;
    S(SIT, 0, t2, t3);
    S(GIT, 0, t3);
    MUST(!t3[2] && !t3[3]);
    if (PAUSE > 0) {
        S(SIT, 0, t, 0);
        MUST(S(PAUSE) == -4);
    }
    id = dofork();
    if (!id) {
        act(14, 0, 0);
        S(SIT, 0, t, 0);
        for (;;)
            ;
    }
    S(WAIT, id, &st, 0, 0);
    MUST(st == 14);
#endif
    return 3;
}
