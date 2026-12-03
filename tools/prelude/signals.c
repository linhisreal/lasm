#include "base.h"

// A signal the program sends arrives where `raise` is called, and a fault's where it happens.
extern __thread int __lasm_errno;
extern void (*__lasm_on_abort)(void);
_Noreturn void _exit(int code);
void *memset(void *d, int c, size_t n);
_Noreturn void longjmp(void *at, int value);

typedef void handler(int signal);
typedef void informed(int signal, void *info, void *context);
typedef struct {
    unsigned long bits[128 / sizeof(long)];
} set;
typedef struct {
    union {
        handler *run;
        informed *tell;
    };
    set mask;
    int flags;
    void (*restorer)(void);
} action;
typedef struct {
    int signal, error, code;
    union {
        struct {
            long place;
        };
        int rest[sizeof(long) == 8 ? 28 : 29] __attribute__((aligned(sizeof(long))));
    };
} info;
// What the runtime writes about a fault before it jumps to `__lasm_fault`.
typedef struct {
    int signal, code;
    unsigned long place, at;
} fault;
#if defined(__x86_64__)
enum { CONTEXT = 968, SAVED_PC = 168 };
#elif defined(__aarch64__)
enum { CONTEXT = 4560, SAVED_PC = 440 };
#elif defined(__arm__)
enum { CONTEXT = 744, SAVED_PC = 92 };
#else
enum { CONTEXT = 960, SAVED_PC = 160 };
#endif

#define DEFAULT ((handler *)0)
#define IGNORE ((handler *)1)
#define FAILED ((handler *)-1)
enum { TELLS = 4, ONCE = 0x80000000, NESTS = 0x40000000, RESTARTS = 0x10000000, OWN_STACK = 0x08000000 };
// SIGILL, SIGTRAP, SIGBUS, SIGFPE and SIGSEGV.
enum { FAULTS = 1 << 3 | 1 << 4 | 1 << 6 | 1 << 7 | 1 << 10 };
enum { SYS_FAULT = 0xFFB };
enum { ABORT = 6, KILL = 9, STOP = 19, LAST = 64, EINVAL = 22, ESRCH = 3 };
enum { SENT_TO_THREAD = -6 };
enum { SYS_PROCESS = 0xFF8, KILL_OTHER = 1 };
// This process, and the one that made it. A child writes its own.
int __lasm_process = 1, __lasm_parent = 0;

action __lasm_actions[LAST + 1];
__thread u64 __lasm_mask;
u64 __lasm_pending;
fault __lasm_last_fault;
unsigned long __lasm_fault_stack;
typedef struct {
    char *start;
    int flags;
    size_t size;
} stack;
stack __lasm_other_stack = { 0, 2, 0 };

INLINE int failed(int code)
{
    __lasm_errno = code;
    return -1;
}
INLINE u64 bit(int signal) { return 1ULL << (signal - 1); }
INLINE int fixed(int signal) { return signal == KILL || signal == STOP; }
INLINE u64 read_set(const set *s)
{
    return sizeof(long) == 8 ? s->bits[0] : s->bits[0] | (u64)s->bits[1] << 32;
}
INLINE void write_set(set *s, u64 mask)
{
    s->bits[0] = mask;
    if (sizeof(long) == 4)
        s->bits[1] = mask >> 32;
}

// SIGCHLD, SIGCONT, SIGURG and SIGWINCH do nothing, nor can a program stop with none to go on.
enum { QUIET = 1 << 17 | 1 << 18 | 1 << 19 | 1 << 20 | 1 << 21 | 1 << 22 | 1 << 23 | 1 << 28 };

__attribute__((noinline)) void __lasm_deliver(int signal, int code, const fault *from)
{
    action *a = &__lasm_actions[signal], now = *a;
    if (now.run == IGNORE || (now.run == DEFAULT && signal < 32 && QUIET >> signal & 1))
        return;
    if (now.run == DEFAULT)
        _exit(ended_by(signal));
    u64 before = __lasm_mask;
    __lasm_mask |= read_set(&now.mask);
    if (!(now.flags & NESTS))
        __lasm_mask |= bit(signal);
    if (now.flags & ONCE)
        a->run = DEFAULT;
    if (now.flags & TELLS) {
        info i = { signal, 0, code };
        long context[CONTEXT / sizeof(long)];
        memset(context, 0, sizeof context);
        if (from) {
            i.place = from->place;
            context[SAVED_PC / sizeof(long)] = from->at;
        } else {
            i.rest[0] = i.rest[1] = __lasm_process;
        }
        now.tell(signal, &i, context);
    } else {
        now.run(signal);
    }
    __lasm_mask = before;
}

_Noreturn void __lasm_faulted(void)
{
    fault f = __lasm_last_fault;
    __lasm_last_fault.signal = 0;
    handler *run = __lasm_actions[f.signal].run;
    if (run != DEFAULT && run != IGNORE && !(__lasm_mask & bit(f.signal)))
        __lasm_deliver(f.signal, f.code, &f);
    // What faulted can't be tried again, so the program stops as it does without a handler.
    for (;;)
        call(SYS_FAULT, 0, 0, 0);
}
__attribute__((naked, noreturn)) void __lasm_fault(void)
{
    // The interrupted function may use memory that its stack pointer isn't below yet.
#if defined(__x86_64__)
    __asm__("movq __lasm_fault_stack, %rax\n\ttestq %rax, %rax\n\tjne .Lchosen\n\tleaq -16384(%rsp), %rax\n"
            ".Lchosen:\n\tandq $-16, %rax\n\tmovq %rax, %rsp\n\tcld\n\tcall __lasm_faulted");
#elif defined(__aarch64__)
    __asm__("adrp x0, __lasm_fault_stack\n\tldr x0, [x0, :lo12:__lasm_fault_stack]\n\tcbnz x0, .Lchosen\n\tsub x0, sp, #16384\n"
            ".Lchosen:\n\tand sp, x0, #-16\n\tbl __lasm_faulted");
#elif defined(__arm__)
    __asm__("movw r0, :lower16:__lasm_fault_stack\n\tmovt r0, :upper16:__lasm_fault_stack\n\tldr r0, [r0]\n\tcmp r0, #0\n"
            "\tsubeq r0, sp, #16384\n\tbic r0, r0, #15\n\tmov sp, r0\n\tbl __lasm_faulted");
#else
    __asm__("lui a0, %hi(__lasm_fault_stack)\n\tlw a0, %lo(__lasm_fault_stack)(a0)\n\tbnez a0, .Lchosen\n\tli a0, -16384\n\tadd a0, sp, a0\n"
            ".Lchosen:\n\tandi sp, a0, -16\n\tcall __lasm_faulted");
#endif
}

__attribute__((noinline)) void __lasm_deliver_waiting(void)
{
    for (u64 ready; ready = __lasm_pending & ~__lasm_mask, ready;) {
        int signal = (u32)ready ? __builtin_ctz((u32)ready) + 1 : __builtin_ctz(ready >> 32) + 33;
        __lasm_pending &= ~bit(signal);
        __lasm_deliver(signal, SENT_TO_THREAD, 0);
    }
}

__attribute__((noinline)) int __lasm_send(int signal, int code)
{
    if (signal < 0 || signal > LAST)
        return failed(EINVAL);
    if (!signal)
        return 0;
    if (__lasm_mask & bit(signal)) {
        if (__lasm_actions[signal].run != IGNORE)
            __lasm_pending |= bit(signal);
        return 0;
    }
    __lasm_deliver(signal, code, 0);
    __lasm_deliver_waiting();
    return 0;
}

int raise(int signal) { return __lasm_send(signal, SENT_TO_THREAD); }
int getpid(void) { return __lasm_process; }
int getppid(void) { return __lasm_parent; }
int kill(int who, int signal)
{
    if (who == __lasm_process || who == 0 || who == -1)
        return __lasm_send(signal, 0);
    int answer = call(SYS_PROCESS, KILL_OTHER, who, signal);
    return answer < 0 ? failed(-answer) : 0;
}

void __lasm_raise_abort(void)
{
    __lasm_mask &= ~bit(ABORT);
    raise(ABORT);
}

__attribute__((noinline)) void __lasm_choose_stack(void)
{
    int own = 0;
    for (u32 left = FAULTS; left; left &= left - 1)
        own |= __lasm_actions[__builtin_ctz(left) + 1].flags & OWN_STACK;
    const stack *s = &__lasm_other_stack;
    __lasm_fault_stack = own && !(s->flags & 2) ? (unsigned long)(s->start + s->size) : 0;
}
int sigaltstack(const stack *new, stack *old)
{
    stack before = __lasm_other_stack;
    if (new) {
        if (new->flags & ~3)
            return failed(EINVAL);
        if (!(new->flags & 2) && new->size < 2048)
            return failed(12);
        __lasm_other_stack = *new;
        __lasm_choose_stack();
    }
    if (old)
        *old = before;
    return 0;
}

int sigaction(int signal, const action *new, action *old)
{
    if (signal < 1 || signal > LAST || (new && fixed(signal)))
        return failed(EINVAL);
    action *a = &__lasm_actions[signal], before = *a;
    if (new) {
        *a = *new;
        write_set(&a->mask, read_set(&new->mask) & ~(bit(KILL) | bit(STOP)));
        if (a->run == IGNORE)
            __lasm_pending &= ~bit(signal);
        __lasm_on_abort = __lasm_raise_abort;
        if (signal < 32 && FAULTS >> (signal - 1) & 1) {
            __lasm_choose_stack();
            call(SYS_FAULT, (long)__lasm_fault, (long)&__lasm_last_fault, 0);
        }
    }
    if (old)
        *old = before;
    return 0;
}

__attribute__((noinline)) handler *__lasm_signal(int signal, handler *run, int flags)
{
    action new = { .run = run, .flags = flags }, old;
    if (run == FAILED)
        return failed(EINVAL), FAILED;
    return sigaction(signal, &new, &old) ? FAILED : old.run;
}
handler *signal(int signal, handler *run) { return __lasm_signal(signal, run, RESTARTS); }
handler *bsd_signal(int signal, handler *run) { return __lasm_signal(signal, run, RESTARTS); }
handler *__sysv_signal(int signal, handler *run) { return __lasm_signal(signal, run, ONCE | NESTS); }
handler *sysv_signal(int signal, handler *run) { return __lasm_signal(signal, run, ONCE | NESTS); }

int sigemptyset(set *s)
{
    for (int i = 0; i < 128 / sizeof(long); i++)
        s->bits[i] = 0;
    return 0;
}
int sigfillset(set *s)
{
    for (int i = 0; i < 128 / sizeof(long); i++)
        s->bits[i] = -1;
    return 0;
}
int sigaddset(set *s, int signal)
{
    if (signal < 1 || signal > LAST)
        return failed(EINVAL);
    write_set(s, read_set(s) | bit(signal));
    return 0;
}
int sigdelset(set *s, int signal)
{
    if (signal < 1 || signal > LAST)
        return failed(EINVAL);
    write_set(s, read_set(s) & ~bit(signal));
    return 0;
}
int sigismember(const set *s, int signal)
{
    return signal < 1 || signal > LAST ? failed(EINVAL) : read_set(s) >> (signal - 1) & 1;
}
int sigpending(set *s)
{
    sigemptyset(s);
    write_set(s, __lasm_pending);
    return 0;
}

int sigprocmask(int how, const set *new, set *old)
{
    u64 before = __lasm_mask;
    if (new) {
        u64 mask = read_set(new);
        if (how < 0 || how > 2)
            return failed(EINVAL);
        mask = how == 0 ? before | mask : how == 1 ? before & ~mask : mask;
        __lasm_mask = mask & ~(bit(KILL) | bit(STOP));
    }
    if (old) {
        sigemptyset(old);
        write_set(old, before);
    }
    __lasm_deliver_waiting();
    return 0;
}
int pthread_sigmask(int how, const set *new, set *old)
{
    return sigprocmask(how, new, old) ? EINVAL : 0;
}

// What follows the registers in a `jmp_buf`.
typedef struct {
    int saved;
    unsigned long mask[8 / sizeof(long)];
} kept;
#if defined(__x86_64__)
enum { REGISTERS = 64 };
#elif defined(__aarch64__)
enum { REGISTERS = 176 };
#elif defined(__arm__)
enum { REGISTERS = 256 };
#else
enum { REGISTERS = 152 };
#endif

int __lasm_keep_mask(kept *k, int save)
{
    k->saved = save != 0;
    if (save) {
        k->mask[0] = __lasm_mask;
        if (sizeof(long) == 4)
            k->mask[1] = __lasm_mask >> 32;
    }
    return 0;
}

_Noreturn void siglongjmp(char *at, int value)
{
    kept *k = (kept *)(at + REGISTERS);
    if (k->saved) {
        __lasm_mask = sizeof(long) == 8 ? k->mask[0] : k->mask[0] | (u64)k->mask[1] << 32;
        __lasm_deliver_waiting();
    }
    longjmp(at, value);
}
