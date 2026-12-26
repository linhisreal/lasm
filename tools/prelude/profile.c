#include "base.h"

typedef unsigned short u16;
#ifdef __x86_64__
// A function keeps its own arguments there while its call is counted.
#define KEEPS_FLOATS __attribute__((target("general-regs-only")))
#else
#define KEEPS_FLOATS
#endif

int open(const char *path, int flags, ...);
long write(int fd, const void *from, size_t n);
int close(int fd);
int getpid(void);
char *getenv(const char *name);
int atexit(void (*f)(void));
int snprintf(char *to, size_t size, const char *format, ...);
void *mmap(void *at, size_t size, int rights, int flags, int fd, long from);
int munmap(void *at, size_t size);

enum { SYS_PROFILE = 0xFF6, SAMPLE = 0, RANGE = 1 };
enum { OFF, ON, BUSY };
// Samples in a second, and how much code shares a counter.
enum { RATE = 1000, STEP = 4, FEW = 1024 };

typedef struct {
    uptr from, to;
    u32 count;
} arc;
// Which call went where and how often, as a hash table with room for `mask` + 1.
struct {
    int state;
    u32 used, mask;
    arc *arcs;
    uptr low, high;
    u16 *times;
    size_t size;
} __lasm_profile;

int profil(u16 *times, size_t size, size_t offset, unsigned scale)
{
    call6(SYS_PROFILE, SAMPLE, (long)times, scale ? size : 0, offset, scale, 100);
    return 0;
}

KEEPS_FLOATS INLINE arc *place(arc *arcs, u32 mask, uptr from, uptr to)
{
    u32 at = ((u32)from * 31 ^ (u32)to) * 0x9E3779B1u >> 7;
    for (;; at++) {
        arc *a = &arcs[at & mask];
        if (!a->count || a->from == from && a->to == to)
            return a;
    }
}
KEEPS_FLOATS static arc *room(u32 count)
{
    arc *new = mmap(0, count * sizeof *new, 3, 0x22, -1, 0);
    return (uptr)new > -4096ul ? 0 : new;
}
__attribute__((used)) KEEPS_FLOATS void __lasm_count_call(uptr from, uptr to)
{
    if (__lasm_profile.state != ON)
        return;
    // Nothing that this calls may be counted meanwhile.
    __lasm_profile.state = BUSY;
    u32 mask = __lasm_profile.mask;
    arc *a = place(__lasm_profile.arcs, mask, from, to);
    if (!a->count) {
        *a = (arc) { from, to, 0 };
        if (++__lasm_profile.used > mask / 4 * 3) {
            arc *old = __lasm_profile.arcs, *new = room(2 * mask + 2);
            if (!new) {
                __lasm_profile.used--;
                a->count = 0;
                __lasm_profile.state = ON;
                return;
            }
            a->count = 1;
            for (u32 i = 0; i <= mask; i++)
                if (old[i].count)
                    *place(new, 2 * mask + 1, old[i].from, old[i].to) = old[i];
            munmap(old, (mask + 1) * sizeof *old);
            __lasm_profile.arcs = new;
            __lasm_profile.mask = mask = 2 * mask + 1;
            a = place(new, mask, from, to);
            a->count = 0;
        }
    }
    a->count += a->count != ~0u;
    __lasm_profile.state = ON;
}

void moncontrol(int on)
{
    if (!__lasm_profile.arcs)
        return;
    call6(SYS_PROFILE, SAMPLE, (long)__lasm_profile.times, on ? __lasm_profile.size : 0, __lasm_profile.low, 0x10000 * 2 / STEP, RATE);
    __lasm_profile.state = on ? ON : OFF;
}
void monstartup(uptr low, uptr high)
{
    low &= -(uptr)STEP;
    size_t size = (high - low + STEP - 1) / STEP * sizeof(u16);
    if (__lasm_profile.arcs)
        return;
    u16 *times = mmap(0, size, 3, 0x22, -1, 0);
    arc *arcs = room(FEW);
    if ((uptr)times > -4096ul || !arcs)
        return;
    __lasm_profile.low = low;
    __lasm_profile.high = low + size / sizeof(u16) * STEP;
    __lasm_profile.times = times;
    __lasm_profile.size = size;
    __lasm_profile.arcs = arcs;
    __lasm_profile.mask = FEW - 1;
    moncontrol(1);
}
void __monstartup(uptr low, uptr high) { monstartup(low, high); }

void _mcleanup(void)
{
    static const struct {
        char name[4];
        u32 version, none[3];
    } head = { "gmon", 1 };
    moncontrol(0);
    if (!__lasm_profile.arcs)
        return;
    char path[256];
    const char *prefix = getenv("GMON_OUT_PREFIX");
    if (prefix)
        snprintf(path, sizeof path, "%s.%d", prefix, getpid());
    // O_WRONLY, O_CREAT and O_TRUNC.
    int fd = open(prefix ? path : "gmon.out", 01 | 0100 | 01000, 0666);
    if (fd < 0)
        return;
    write(fd, &head, sizeof head);
    struct __attribute__((packed)) {
        u8 tag;
        uptr low, high;
        u32 size, rate;
        char unit[15], letter;
    } times = { 0, __lasm_profile.low, __lasm_profile.high, __lasm_profile.size / sizeof(u16), RATE, "seconds", 's' };
    write(fd, &times, sizeof times);
    write(fd, __lasm_profile.times, __lasm_profile.size);
    struct __attribute__((packed)) {
        u8 tag;
        uptr from, to;
        u32 count;
    } arcs[64];
    int n = 0;
    for (u32 i = 0; i <= __lasm_profile.mask; i++) {
        arc *a = &__lasm_profile.arcs[i];
        if (!a->count)
            continue;
        arcs[n].tag = 1;
        arcs[n].from = a->from;
        arcs[n].to = a->to;
        arcs[n].count = a->count;
        if (++n == 64) {
            write(fd, arcs, sizeof arcs);
            n = 0;
        }
    }
    write(fd, arcs, n * sizeof *arcs);
    close(fd);
}
void write_profiling(void) { _mcleanup(); }

// Runs before the constructors of a program that `-pg` built.
void __lasm_profile_start(void)
{
    uptr range[2];
    call6(SYS_PROFILE, RANGE, (long)range, 0, 0, 0, 0);
    atexit(_mcleanup);
    monstartup(range[0], range[1]);
}

#if defined(__x86_64__)
// The caller's return address is above the frame that the function has made, or on top of the stack.
#define COUNTS(name, FROM)                                                                                        \
    __attribute__((naked)) void name(void)                                                                            \
    {                                                                                                                 \
        __asm__("subq $72, %rsp\n\tmovq %rax, (%rsp)\n\tmovq %rcx, 8(%rsp)\n\tmovq %rdx, 16(%rsp)\n\t"                  \
                "movq %rsi, 24(%rsp)\n\tmovq %rdi, 32(%rsp)\n\tmovq %r8, 40(%rsp)\n\tmovq %r9, 48(%rsp)\n\t"            \
                "movq %r10, 56(%rsp)\n\tmovq %r11, 64(%rsp)\n\tmovq " FROM ", %rdi\n\tmovq 72(%rsp), %rsi\n\t"           \
                "callq __lasm_count_call\n\tmovq (%rsp), %rax\n\tmovq 8(%rsp), %rcx\n\tmovq 16(%rsp), %rdx\n\t"         \
                "movq 24(%rsp), %rsi\n\tmovq 32(%rsp), %rdi\n\tmovq 40(%rsp), %r8\n\tmovq 48(%rsp), %r9\n\t"            \
                "movq 56(%rsp), %r10\n\tmovq 64(%rsp), %r11\n\taddq $72, %rsp\n\tretq");                              \
    }
COUNTS(mcount, "8(%rbp)")
COUNTS(_mcount, "8(%rbp)")
COUNTS(__fentry__, "80(%rsp)")
#elif defined(__aarch64__)
// Clang gives no argument, but both compilers keep a frame.
#define COUNTS(name) \
    __attribute__((naked)) void name(void) { __asm__("ldr x0, [x29, #8]\n\tmov x1, x30\n\tb __lasm_count_call"); }
COUNTS(mcount)
COUNTS(_mcount)
#elif defined(__arm__)
// Clang's own, for functions with a frame in r7 (Thumb, by the bit in lr) or r11.
__attribute__((naked)) void mcount(void)
{
    __asm__("mov r1, lr\n\ttst lr, #1\n\tldrne r0, [r7, #4]\n\tldreq r0, [r11, #4]\n\tb __lasm_count_call");
}
__attribute__((naked)) void __gnu_mcount_nc(void)
{
    // The function has put its return address on the stack, which this takes away.
    __asm__("push {r0, r1, r2, r3, lr}\n\tldr r0, [sp, #20]\n\tmov r1, lr\n\tbl __lasm_count_call\n\t"
            "pop {r0, r1, r2, r3, ip, lr}\n\tbx ip");
}
#else
__attribute__((used)) void __lasm_count_from(uptr from, const uptr *frame, uptr to, uptr stack)
{
    // GCC says where the call came from, and clang doesn't but has a frame.
    if (from - __lasm_profile.low >= __lasm_profile.high - __lasm_profile.low && (uptr)frame > stack && !((uptr)frame & 3)
        && (uptr)frame - stack < 0x10000)
        from = frame[-1];
    __lasm_count_call(from, to);
}
#define COUNTS(name) \
    __attribute__((naked)) void name(void) { __asm__("mv a1, s0\n\tmv a2, ra\n\tmv a3, sp\n\ttail __lasm_count_from"); }
COUNTS(mcount)
COUNTS(_mcount)
#endif
