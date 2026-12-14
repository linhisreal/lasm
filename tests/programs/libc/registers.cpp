#include <setjmp.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <ucontext.h>

static sigjmp_buf back;
extern "C" char fault_at[];

#if defined(__x86_64__)
#define SET                                                                       \
    "movl $0x11, %%eax\n movl $0x22, %%ecx\n movl $0x33, %%edx\n movl $-4, %%esi\n" \
    "movabsq $0x123456789abcdef0, %%r8\n movl $6, %%r9d\n movsd %1, %%xmm3\n"       \
    "addsd %%xmm3, %%xmm3\n addl $1, %%eax\n movl $16, %%edi\n"
#define FAULT "movl (%%rdi), %%eax\n"
#define AFTER                                                                      \
    "movl $0, %%eax\n movl $0, %%ecx\n movl $0, %%edx\n movl $0, %%esi\n movl $0, %%r8d\n" \
    "xorps %%xmm3, %%xmm3\n movl $0, %%r9d\n movl $0, %%edi\n"
#define CLOBBERS "rax", "rcx", "rdx", "rsi", "rdi", "r8", "r9", "xmm3", "memory", "cc"
#elif defined(__aarch64__)
#define SET                                                                 \
    "mov w1, #0x11\n mov w2, #0x22\n mov x3, #-4\n ldr x4, =0x123456789abcdef0\n" \
    "ldr d3, %1\n fadd d3, d3, d3\n add w1, w1, #1\n mov x5, #16\n mov w6, #6\n"
#define FAULT "ldr w1, [x5]\n"
#define AFTER                                                              \
    "mov x1, #0\n mov x2, #0\n mov x3, #0\n mov x4, #0\n mov x5, #0\n mov x6, #0\n" \
    "movi v3.2d, #0\n"
#define CLOBBERS "x1", "x2", "x3", "x4", "x5", "x6", "v3", "memory", "cc"
#elif defined(__arm__) && defined(__ARM_FP)
#define SET                                                             \
    "vldr d3, %1\n mov r1, #0x11\n mov r2, #0x22\n mvn r3, #3\n"         \
    "vadd.f64 d3, d3, d3\n add r1, r1, #1\n mov r4, #16\n mov r5, #6\n"
#define FAULT "ldr r1, [r4]\n"
#define AFTER                                                            \
    "mov r1, #0\n mov r2, #0\n mov r3, #0\n mov r4, #0\n mov r5, #0\n vsub.f64 d3, d3, d3\n"
#define CLOBBERS "r1", "r2", "r3", "r4", "r5", "d3", "memory", "cc"
#elif defined(__arm__)
#define SET "mov r1, #0x12\n mov r2, #0x22\n mvn r3, #3\n mov r4, #16\n mov r5, #6\n ldr r0, %1\n"
#define FAULT "ldr r1, [r4]\n"
#define AFTER "mov r1, #0\n mov r2, #0\n mov r3, #0\n mov r4, #0\n mov r5, #0\n"
#define CLOBBERS "r0", "r1", "r2", "r3", "r4", "r5", "memory", "cc"
#elif defined(__riscv_flen)
#define SET                                                        \
    "fld ft3, %1\n li t0, 0x11\n li t1, 0x22\n li t2, -4\n"         \
    "fadd.d ft3, ft3, ft3\n addi t0, t0, 1\n li t3, 16\n li t4, 6\n"
#define FAULT "lw t0, 0(t3)\n"
#define AFTER                                                       \
    "li t0, 0\n li t1, 0\n li t2, 0\n li t3, 0\n li t4, 0\n fcvt.d.w ft3, zero\n"
#define CLOBBERS "t0", "t1", "t2", "t3", "t4", "ft3", "memory"
#else
#define SET "li t0, 0x12\n li t1, 0x22\n li t2, -4\n li t3, 16\n li t4, 6\n lw a0, %1\n"
#define FAULT "lw t0, 0(t3)\n"
#define AFTER "li t0, 0\n li t1, 0\n li t2, 0\n li t3, 0\n li t4, 0\n"
#define CLOBBERS "a0", "t0", "t1", "t2", "t3", "t4", "memory"
#endif

static char *frame;
static void look(int s, siginfo_t *i, void *p)
{
    ucontext_t *u = (ucontext_t *)p;
    sigset_t *mask = &u->uc_sigmask;
    double d;
    uintptr_t pc, sp;
    int more = 1;
#if defined(__x86_64__)
    greg_t *g = u->uc_mcontext.gregs;
    pc = g[REG_RIP], sp = g[REG_RSP];
    unsigned at[] = { (unsigned)g[REG_RAX], (unsigned)g[REG_RCX], (unsigned)g[REG_RSI], (unsigned)g[REG_RDI], (unsigned)g[REG_R9] };
    memcpy(&d, &u->uc_mcontext.fpregs->_xmm[3], 8);
    more = g[REG_R8] == 0x123456789abcdef0 && g[REG_TRAPNO] == 14 && g[REG_CR2] == 16
        && (u->uc_mcontext.fpregs->mxcsr & 0xffc0) == 0x1f80;
#elif defined(__aarch64__)
    unsigned long long *g = u->uc_mcontext.regs;
    pc = u->uc_mcontext.pc, sp = u->uc_mcontext.sp;
    unsigned at[] = { (unsigned)g[1], (unsigned)g[2], (unsigned)g[3], (unsigned)g[5], (unsigned)g[6] };
    struct fpsimd_context *f = (struct fpsimd_context *)u->uc_mcontext.__reserved;
    memcpy(&d, &f->vregs[3], 8);
    more = g[4] == 0x123456789abcdef0 && u->uc_mcontext.fault_address == 16 && f->head.magic == FPSIMD_MAGIC && f->head.size == 528;
#elif defined(__arm__)
    mcontext_t *g = &u->uc_mcontext;
    pc = g->arm_pc, sp = g->arm_sp;
    unsigned at[] = { (unsigned)g->arm_r1, (unsigned)g->arm_r2, (unsigned)g->arm_r3, (unsigned)g->arm_r4, (unsigned)g->arm_r5 };
#ifdef __ARM_FP
    memcpy(&d, &u->uc_regspace[2 + 2 * 3], 8);
#else
    d = 2.5;
#endif
    more = u->uc_regspace[0] == 0x56465001;
#else
    // The context of a riscv32 glibc, whose headers no package has.
    unsigned long *g = (unsigned long *)((char *)p + 160);
    pc = g[0], sp = g[2];
    mask = (sigset_t *)((char *)p + 20);
    unsigned at[] = { (unsigned)g[5], (unsigned)g[6], (unsigned)g[7], (unsigned)g[28], (unsigned)g[29] };
#ifdef __riscv_flen
    memcpy(&d, (char *)p + 160 + 128 + 3 * 8, 8);
#else
    d = 2.5;
#endif
#endif
    for (int k = 0; k < 5; k++)
        printf("%x ", at[k]);
    printf("signal %d at %d float %g address %d stack %d mask %d more %d\n", s, (int)(pc - (uintptr_t)fault_at), d,
        (int)(uintptr_t)i->si_addr, frame - (char *)sp < 4096 && (char *)sp - frame < 4096, sigismember(mask, SIGUSR1), more);
    siglongjmp(back, 1);
}

__attribute__((noinline)) static double half(double *from, int n, int *sum)
{
    double t = 0;
    for (int k = 0; k < n; k++) {
        t += from[k] * 0.5;
        *sum += k;
    }
    return t;
}

int main(void)
{
    struct sigaction a = {};
    a.sa_sigaction = look;
    a.sa_flags = SA_SIGINFO;
    sigaction(SIGSEGV, &a, 0);
    sigset_t set;
    sigemptyset(&set);
    sigaddset(&set, SIGUSR1);
    sigprocmask(SIG_BLOCK, &set, 0);
    double x = 1.25;
    frame = (char *)&x;
    int out = 0;
    if (!sigsetjmp(back, 1))
        __asm__ volatile(SET ".globl fault_at\nfault_at:\n" FAULT AFTER : "+r"(out) : "m"(x) : CLOBBERS);
    int sum = 0;
    double few[4] = { 1, 2, 3, 4 };
    double t = half(few, 4, &sum);
    printf("%g %d\n", t, sum);
    return 0;
}
