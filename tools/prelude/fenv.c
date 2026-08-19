#include "base.h"

#if defined(__x86_64__)
enum { INVALID = 1, BY_ZERO = 4, OVERFLOW = 8, UNDERFLOW = 16, INEXACT = 32, ALL = 0x3D, MODES = 0xC00 };
typedef struct {
    u32 control, status, tags, other[4], mxcsr;
} environment;
typedef struct {
    unsigned short control, unused;
    u32 mxcsr;
} mode;
typedef unsigned short flags;

INLINE u32 control(void)
{
    unsigned short word;
    __asm__ volatile("fnstcw %0" : "=m"(word));
    return word;
}
INLINE void set_control(u32 to)
{
    unsigned short word = to;
    __asm__ volatile("fldcw %0" : : "m"(word));
}
INLINE u32 mxcsr(void)
{
    u32 word;
    __asm__ volatile("stmxcsr %0" : "=m"(word));
    return word;
}
INLINE void set_mxcsr(u32 word) { __asm__ volatile("ldmxcsr %0" : : "m"(word)); }
INLINE u32 raised(void)
{
    unsigned short word;
    __asm__ volatile("fnstsw %0" : "=m"(word));
    return word | mxcsr();
}
// Turns flags off and on in the x87 status word, which can only be loaded with all the rest.
INLINE void change(int off, int on)
{
    environment all;
    __asm__ volatile("fnstenv %0" : "=m"(all));
    all.status = all.status & ~off | on;
    __asm__ volatile("fldenv %0" : : "m"(all));
}
INLINE void divide(float a, float b) { __asm__ volatile("divss %1, %0" : "+x"(a) : "x"(b)); }

int feclearexcept(int which)
{
    change(which & ALL, 0);
    set_mxcsr(mxcsr() & ~(which & ALL));
    return 0;
}
int feraiseexcept(int which)
{
    if (which & INVALID)
        divide(0, 0);
    if (which & BY_ZERO)
        divide(1, 0);
    if (which &= OVERFLOW | UNDERFLOW | INEXACT) {
        change(0, which);
        __asm__ volatile("fwait");
    }
    return 0;
}
int fesetexcept(int which)
{
    set_mxcsr(mxcsr() | which & ALL);
    return 0;
}
int fesetexceptflag(const flags *from, int which)
{
    which &= ALL;
    change(which, *from & which);
    set_mxcsr(mxcsr() & ~which | *from & which);
    return 0;
}
int fegetround(void) { return control() & MODES; }
int fesetround(int to)
{
    if (to & ~MODES)
        return 1;
    set_control(control() & ~MODES | to);
    set_mxcsr(mxcsr() & ~(MODES << 3) | to << 3);
    return 0;
}
int fegetenv(environment *to)
{
    __asm__ volatile("fnstenv %0\n\tfldenv %0" : "=m"(*to));
    to->mxcsr = mxcsr();
    return 0;
}
int feholdexcept(environment *to)
{
    fegetenv(to);
    environment all = *to;
    all.control |= ALL;
    all.status &= ~ALL;
    __asm__ volatile("fldenv %0" : : "m"(all));
    set_mxcsr(to->mxcsr & ~ALL | ALL << 7);
    return 0;
}
int fesetenv(const environment *from)
{
    environment all;
    __asm__ volatile("fnstenv %0" : "=m"(all));
    long preset = (long)from;
    u32 word = preset == -2 ? 0x342 : 0x37F, sse = preset == -2 ? 0x100 : 0x1F80, status = 0;
    if (preset != -1 && preset != -2) {
        word = from->control;
        status = from->status & ALL;
        sse = from->mxcsr;
    }
    all.control = all.control & ~0xF3F | word & 0xF3F;
    all.status = all.status & ~ALL | status;
    __asm__ volatile("fldenv %0" : : "m"(all));
    set_mxcsr(sse);
    return 0;
}
int fegetmode(mode *to)
{
    to->control = control();
    to->mxcsr = mxcsr();
    return 0;
}
int fesetmode(const mode *from)
{
    int preset = from == (const mode *)-1;
    set_control(preset ? 0x37F : from->control);
    set_mxcsr(mxcsr() & 0x3F | (preset ? 0x1F80 : from->mxcsr & ~0x3F));
    return 0;
}
int fegetexcept(void) { return ~control() & ALL; }
int feenableexcept(int which)
{
    int before = fegetexcept();
    set_control(control() & ~(which & ALL));
    set_mxcsr(mxcsr() & ~((which & ALL) << 7));
    return before;
}
int fedisableexcept(int which)
{
    int before = fegetexcept();
    set_control(control() | which & ALL);
    set_mxcsr(mxcsr() | (which & ALL) << 7);
    return before;
}
#else
#if defined(__riscv)
enum { INEXACT = 1, UNDERFLOW = 2, OVERFLOW = 4, BY_ZERO = 8, INVALID = 16, ALL = 31, MODES = 7, TOP = 4 };
typedef u32 environment;
#define GET(name) ({ u32 word; __asm__ volatile("fr" #name " %0" : "=r"(word)); word; })
#define SET(name, to) ({ u32 word = to; __asm__ volatile("fs" #name " %0" : : "r"(word)); })
INLINE u32 raised(void) { return GET(flags); }
INLINE void set_raised(u32 to) { SET(flags, to); }
INLINE u32 control(void) { return GET(rm); }
INLINE void set_control(u32 to) { SET(rm, to); }
INLINE environment both(void) { return GET(csr); }
INLINE void set_both(environment to) { SET(csr, to); }
#elif defined(__aarch64__)
enum { INVALID = 1, BY_ZERO = 2, OVERFLOW = 4, UNDERFLOW = 8, INEXACT = 16, ALL = 31, MODES = 0xC00000, TOP = MODES };
typedef struct {
    u32 control, status;
} environment;
#define GET(name) ({ u64 word; __asm__ volatile("mrs %0, " #name : "=r"(word)); (u32)word; })
#define SET(name, to) ({ u64 word = (u32)(to); __asm__ volatile("msr " #name ", %0" : : "r"(word)); })
INLINE u32 raised(void) { return GET(fpsr); }
INLINE void set_raised(u32 to) { SET(fpsr, to); }
INLINE u32 control(void) { return GET(fpcr); }
INLINE void set_control(u32 to) { SET(fpcr, to); }
INLINE environment both(void) { return (environment){ control(), raised() }; }
INLINE void set_both(environment to)
{
    set_control(to.control);
    set_raised(to.status);
}
#else
enum { INVALID = 1, BY_ZERO = 2, OVERFLOW = 4, UNDERFLOW = 8, INEXACT = 16, ALL = 31, MODES = 0xC00000, TOP = MODES };
typedef u32 environment;
INLINE environment both(void)
{
    u32 word;
    __asm__ volatile("vmrs %0, fpscr" : "=r"(word));
    return word;
}
INLINE void set_both(environment to) { __asm__ volatile("vmsr fpscr, %0" : : "r"(to)); }
INLINE u32 raised(void) { return both(); }
INLINE void set_raised(u32 to) { set_both(to); }
INLINE u32 control(void) { return both(); }
INLINE void set_control(u32 to) { set_both(to); }
#endif
typedef u32 flags;
typedef u32 mode;

int feclearexcept(int which)
{
    set_raised(raised() & ~(which & ALL));
    return 0;
}
int fesetexcept(int which)
{
    set_raised(raised() | which & ALL);
    return 0;
}
int feraiseexcept(int which)
{
#ifdef __aarch64__
    // Done with arithmetic there, whose overflow and underflow are inexact too.
    if (which & (OVERFLOW | UNDERFLOW))
        which |= INEXACT;
#endif
    return fesetexcept(which);
}
int fesetexceptflag(const flags *from, int which)
{
    which &= ALL;
    set_raised(raised() & ~which | *from & which);
    return 0;
}
int fegetround(void) { return control() & MODES; }
int fesetround(int to)
{
    if (to & ~MODES || (u32)to > TOP)
        return 1;
    set_control(control() & ~MODES | to);
    return 0;
}
int fegetenv(environment *to)
{
    *to = both();
    return 0;
}
int feholdexcept(environment *to)
{
    *to = both();
    set_raised(raised() & ~ALL);
    return 0;
}
int fesetenv(const environment *from)
{
    static const environment usual;
    set_both(from == (const environment *)-1 ? usual : *from);
    return 0;
}
int fegetmode(mode *to)
{
    *to = control();
    return 0;
}
int fesetmode(const mode *from)
{
    u32 to = from == (const mode *)-1 ? 0 : *from;
#ifdef __arm__
    to = control() & 0xF800001F | to & ~0xF800001F;
#endif
    set_control(to);
    return 0;
}
// None of these processors has to stop on an exception, and lasm's don't.
int fegetexcept(void) { return 0; }
int feenableexcept(int which) { return which & ALL ? -1 : 0; }
int fedisableexcept(int which) { return 0; }
#endif

int fetestexcept(int which) { return raised() & which & ALL; }
int fegetexceptflag(flags *to, int which)
{
    *to = fetestexcept(which);
    return 0;
}
int fetestexceptflag(const flags *from, int which) { return *from & which & ALL; }
int feupdateenv(const environment *from)
{
    int before = fetestexcept(ALL);
    fesetenv(from);
    return feraiseexcept(before);
}

// 0 nearest, 1 down, 2 up, 3 to zero. A program that names nothing of <fenv.h> gets this one,
// which leaves its floats untracked, and the others get `.rounds`.
int __lasm_rounding(void) { return 0; }
int rounding(void) __asm__("__lasm_rounding.rounds");
int rounding(void)
{
    u32 now = control() & MODES;
#if defined(__x86_64__)
    return now >> 10;
#elif defined(__riscv)
    return 0x02130 >> 4 * now & 15;
#else
    return 0x3120 >> (now >> 20) & 15;
#endif
}

// Raises exceptions of binary128, which `quad.h` numbers.
void __lasm_flag(int which) { }
void flag(int which) __asm__("__lasm_flag.rounds");
void flag(int which)
{
#if defined(__x86_64__)
    set_mxcsr(mxcsr() | which & 1 | (which & 30) << 1);
#elif defined(__riscv)
    int out = 0;
    for (int i = 0; i < 5; i++)
        out |= (which >> i & 1) << (4 - i);
    set_raised(raised() | out);
#else
    set_raised(raised() | which);
#endif
}
