typedef __SIZE_TYPE__ size_t;
typedef __UINTPTR_TYPE__ uptr;
typedef unsigned char u8;
typedef unsigned u32;
typedef unsigned long long u64;
typedef long long i64;
typedef __builtin_va_list va_list;

#if defined(__aarch64__) && !defined(__ARM_FP) && __clang_major__ < 19
// Without float registers clang 18 passes these as integers, but looks for them on the stack.
#define NEXT_DOUBLE(args) ((union { u64 bits; double d; }){ __builtin_va_arg(args, u64) }.d)
#define NEXT_LONG(args) ((union { __int128 bits; long double d; }){ __builtin_va_arg(args, __int128) }.d)
#else
#define NEXT_DOUBLE(args) __builtin_va_arg(args, double)
#define NEXT_LONG(args) __builtin_va_arg(args, long double)
#endif

#define INLINE static inline __attribute__((always_inline))
#ifndef NOINLINE
#define NOINLINE __attribute__((noinline))
#endif

// The /usr/lib/locale file of each kind of rule, or 0; the places of its texts follow two words.
enum { LC_CTYPE, LC_NUMERIC, LC_TIME, LC_COLLATE, LC_MONETARY, LC_MESSAGES, LC_ALL, LC_KINDS = 13 };
extern const u32 *__lasm_rules[LC_KINDS];
INLINE const char *locale_text(int kind, int item) { return (const char *)__lasm_rules[kind] + __lasm_rules[kind][2 + item]; }
INLINE const char *groups_text(void)
{
    // Group sizes from the right, the last one repeated unless a byte that is no size follows.
    return __lasm_rules[LC_NUMERIC] ? locale_text(LC_NUMERIC, 2) : "";
}
INLINE const char *between_text(void) { return __lasm_rules[LC_NUMERIC] ? locale_text(LC_NUMERIC, 1) : ""; }
INLINE const char *own_digit(int n)
{
    return __lasm_rules[LC_CTYPE] ? locale_text(LC_CTYPE, 41 + n) : "0\0001\0002\0003\0004\0005\0006\0007\0008\0009" + 2 * n;
}
INLINE int splits(const char *sizes, long n)
{
    while ((u8)*sizes - 1 < 126u && (n -= *sizes) > 0)
        sizes += sizes[1] != 0;
    return (u8)*sizes - 1 < 126u && !n;
}
INLINE const char *point_text(void) { return __lasm_rules[LC_NUMERIC] ? locale_text(LC_NUMERIC, 0) : "."; }
// What letters do that differs: 1 for the i and I of Turkish, 2 for the space of Ethiopic.
extern int __lasm_alphabet;

// What `exit` calls, the last one first.
typedef void hook(void *with);
typedef struct hooks {
    struct hooks *before;
    int count;
    struct {
        hook *run;
        void *with;
    } of[32];
} hooks;
extern hooks *__lasm_last_hooks;

int __lasm_rounding(void);
INLINE int leaning(int minus)
{
    // 1 away from zero, -1 to it, 0 to the nearest.
    int way = __lasm_rounding();
    return !way ? 0 : way == 3 || (way == 1) != !!minus ? -1 : 1;
}

// How a process a signal ends leaves: the first as a shell shows it, a child so that `wait` can tell.
extern int __lasm_process;
INLINE int ended_by(int signal) { return __lasm_process > 1 ? 0x4C530000 | signal : 128 + signal; }

INLINE long call6(long n, long a, long b, long c, long d, long e, long f)
{
#if defined(__x86_64__)
    long r;
    register long r10 __asm__("r10") = d;
    register long r8 __asm__("r8") = e;
    register long r9 __asm__("r9") = f;
    __asm__ volatile("syscall" : "=a"(r) : "a"(n), "D"(a), "S"(b), "d"(c), "r"(r10), "r"(r8),
                       "r"(r9) : "rcx", "r11", "memory");
    return r;
#elif defined(__aarch64__)
    register long x8 __asm__("x8") = n;
    register long x0 __asm__("x0") = a;
    register long x1 __asm__("x1") = b;
    register long x2 __asm__("x2") = c;
    register long x3 __asm__("x3") = d;
    register long x4 __asm__("x4") = e;
    register long x5 __asm__("x5") = f;
    __asm__ volatile("svc #0" : "+r"(x0) : "r"(x8), "r"(x1), "r"(x2), "r"(x3), "r"(x4), "r"(x5)
                     : "memory");
    return x0;
#elif defined(__arm__)
    register long r7 __asm__("r7") = n;
    register long r0 __asm__("r0") = a;
    register long r1 __asm__("r1") = b;
    register long r2 __asm__("r2") = c;
    register long r3 __asm__("r3") = d;
    register long r4 __asm__("r4") = e;
    register long r5 __asm__("r5") = f;
    __asm__ volatile("svc #0" : "+r"(r0) : "r"(r7), "r"(r1), "r"(r2), "r"(r3), "r"(r4), "r"(r5)
                     : "memory");
    return r0;
#else
    register long a7 __asm__("a7") = n;
    register long a0 __asm__("a0") = a;
    register long a1 __asm__("a1") = b;
    register long a2 __asm__("a2") = c;
    register long a3 __asm__("a3") = d;
    register long a4 __asm__("a4") = e;
    register long a5 __asm__("a5") = f;
    __asm__ volatile("ecall" : "+r"(a0) : "r"(a7), "r"(a1), "r"(a2), "r"(a3), "r"(a4), "r"(a5)
                     : "memory");
    return a0;
#endif
}

INLINE long call5(long n, long a, long b, long c, long d, long e)
{
    return call6(n, a, b, c, d, e, 0);
}

INLINE long call(long n, long a, long b, long c)
{
#if defined(__x86_64__)
    long r;
    __asm__ volatile("syscall" : "=a"(r) : "a"(n), "D"(a), "S"(b), "d"(c) : "rcx", "r11", "memory");
    return r;
#elif defined(__aarch64__)
    register long x8 __asm__("x8") = n;
    register long x0 __asm__("x0") = a;
    register long x1 __asm__("x1") = b;
    register long x2 __asm__("x2") = c;
    __asm__ volatile("svc #0" : "+r"(x0) : "r"(x8), "r"(x1), "r"(x2) : "memory");
    return x0;
#elif defined(__arm__)
    register long r7 __asm__("r7") = n;
    register long r0 __asm__("r0") = a;
    register long r1 __asm__("r1") = b;
    register long r2 __asm__("r2") = c;
    __asm__ volatile("svc #0" : "+r"(r0) : "r"(r7), "r"(r1), "r"(r2) : "memory");
    return r0;
#else
    register long a7 __asm__("a7") = n;
    register long a0 __asm__("a0") = a;
    register long a1 __asm__("a1") = b;
    register long a2 __asm__("a2") = c;
    __asm__ volatile("ecall" : "+r"(a0) : "r"(a7), "r"(a1), "r"(a2) : "memory");
    return a0;
#endif
}

#if defined(__x86_64__)
enum { SYS_WRITE = 1, SYS_EXIT = 60, SYS_BRK = 12, SYS_CLOCK = 228, SYS_SLEEP = 230 };
enum { SYS_MMAP = 9, SYS_MUNMAP = 11, SYS_MREMAP = 25, SYS_MPROTECT = 10 };
enum { SYS_READ = 0, SYS_CLOSE = 3, SYS_OPENAT = 257, SYS_SEEK = 8, SYS_UNLINKAT = 263, SYS_RENAMEAT2 = 316 };
enum { SYS_LINKAT = 265, SYS_SYMLINKAT = 266, SYS_READLINKAT = 267 };
enum { SYS_MKDIRAT = 258, SYS_ACCESSAT = 269, SYS_CHMODAT = 268, SYS_FCHMOD = 91, SYS_CHDIR = 80, SYS_FCHDIR = 81 };
enum { SYS_GETCWD = 79, SYS_GETDENTS = 217, SYS_STATX = 332, SYS_TRUNCATE = 76, SYS_FTRUNCATE = 77 };
enum { SYS_YIELD = 24, SYS_FCNTL = 72, SYS_DUP = 32, SYS_DUP3 = 292, SYS_UMASK = 95, SYS_RANDOM = 318 };
#elif defined(__arm__)
enum { SYS_WRITE = 4, SYS_EXIT = 1, SYS_BRK = 45, SYS_CLOCK = 263, SYS_SLEEP = 265 };
enum { SYS_MMAP = 192, SYS_MUNMAP = 91, SYS_MREMAP = 163, SYS_MPROTECT = 125 };
enum { SYS_READ = 3, SYS_CLOSE = 6, SYS_OPENAT = 322, SYS_SEEK = 19, SYS_UNLINKAT = 328, SYS_RENAMEAT2 = 382 };
enum { SYS_LINKAT = 330, SYS_SYMLINKAT = 331, SYS_READLINKAT = 332 };
enum { SYS_MKDIRAT = 323, SYS_ACCESSAT = 334, SYS_CHMODAT = 333, SYS_FCHMOD = 94, SYS_CHDIR = 12, SYS_FCHDIR = 133 };
enum { SYS_GETCWD = 183, SYS_GETDENTS = 217, SYS_STATX = 397, SYS_TRUNCATE = 92, SYS_FTRUNCATE = 93 };
enum { SYS_YIELD = 158, SYS_FCNTL = 221, SYS_DUP = 41, SYS_DUP3 = 358, SYS_UMASK = 60, SYS_RANDOM = 384 };
#else
enum { SYS_WRITE = 64, SYS_EXIT = 93, SYS_BRK = 214 };
enum { SYS_MMAP = 222, SYS_MUNMAP = 215, SYS_MREMAP = 216, SYS_MPROTECT = 226 };
enum { SYS_READ = 63, SYS_CLOSE = 57, SYS_OPENAT = 56, SYS_SEEK = 62, SYS_UNLINKAT = 35, SYS_RENAMEAT2 = 276 };
enum { SYS_LINKAT = 37, SYS_SYMLINKAT = 36, SYS_READLINKAT = 78 };
enum { SYS_MKDIRAT = 34, SYS_ACCESSAT = 48, SYS_CHMODAT = 53, SYS_FCHMOD = 52, SYS_CHDIR = 49, SYS_FCHDIR = 50 };
enum { SYS_GETCWD = 17, SYS_GETDENTS = 61, SYS_STATX = 291, SYS_TRUNCATE = 45, SYS_FTRUNCATE = 46 };
enum { SYS_FCNTL = 25, SYS_YIELD = 124, SYS_DUP = 23, SYS_DUP3 = 24, SYS_UMASK = 166, SYS_RANDOM = 278 };
// RISC-V's 32-bit Linux only has the call with 64-bit times.
enum { SYS_CLOCK = sizeof(long) == 4 ? 403 : 113, SYS_SLEEP = sizeof(long) == 4 ? 407 : 115 };
#endif
