#include "base.h"

// A signal the program sends arrives where `raise` is called, and a fault's where it happens.
extern __thread int __lasm_errno;
extern void (*__lasm_on_abort)(void);
extern void (*__lasm_on_broken)(void);
_Noreturn void _exit(int code);
void *memset(void *d, int c, size_t n);
void *memcpy(void *to, const void *from, size_t n);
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
    // The registers in the runtime's own order.
    u32 slots[204];
} fault;
#if defined(__x86_64__)
enum { CONTEXT = 968, SAVED = 40, SAVED_MASK = 296 };
#elif defined(__aarch64__)
enum { CONTEXT = 4560, SAVED = 184, SAVED_MASK = 40 };
#elif defined(__arm__)
enum { CONTEXT = 744, SAVED = 32, SAVED_MASK = 104 };
#else
enum { CONTEXT = 960, SAVED = 160, SAVED_MASK = 20 };
#endif

#define DEFAULT ((handler *)0)
#define IGNORE ((handler *)1)
#define FAILED ((handler *)-1)
enum { TELLS = 4, ONCE = 0x80000000, NESTS = 0x40000000, RESTARTS = 0x10000000, OWN_STACK = 0x08000000 };
// SIGILL, SIGTRAP, SIGBUS, SIGFPE and SIGSEGV.
enum { FAULTS = 1 << 3 | 1 << 4 | 1 << 6 | 1 << 7 | 1 << 10 };
enum { SYS_FAULT = 0xFFB };
enum { ABORT = 6, KILL = 9, BROKEN = 13, STOP = 19, LAST = 64, EINVAL = 22, ESRCH = 3 };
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

// The exceptions as x86 orders them in another order.
INLINE u32 reordered(u32 raised, int invalid, int zero, int over, int under, int inexact)
{
    return (raised & 1) << invalid | (raised >> 2 & 1) << zero | (raised >> 3 & 1) << over
        | (raised >> 4 & 1) << under | (raised >> 5 & 1) << inexact;
}
#if defined(__aarch64__) || defined(__arm__)
INLINE u32 conditions(const u32 *slots) { return slots[64] << 31 | slots[65] << 30 | slots[66] << 29 | slots[67] << 28; }
#endif
NOINLINE void __lasm_describe_fault(char *to, const fault *from)
{
    const u32 *slots = from->slots;
    long *saved = (long *)(to + SAVED);
#if defined(__x86_64__)
    static const u8 order[] = { 8, 9, 10, 11, 12, 13, 14, 15, 7, 6, 5, 3, 2, 0, 1, 4 };
    u32 flags = slots[168];
    for (int i = 0; i < 16; i++)
        saved[i] = ((const long *)slots)[order[i]];
    saved[16] = from->at;
    // Interrupts are on, the code segment is the usual one, and the last word is the address again.
    saved[17] = 0x202 | flags & 1 | (flags & 6) << 5 | (flags & 8) << 8 | (flags & 16) >> 2 | (flags & 32) >> 1 | slots[169] << 10;
    saved[18] = 0x002b000000000033;
    saved[20] = from->signal == 11 ? 14 : from->signal == 8 ? 0 : from->signal == 5 ? 3 : 6;
    saved[22] = from->signal == 11 ? from->place : 0;
    char *floats = to + 424;
    *(char **)(saved + 23) = floats;
    *(short *)floats = 0x37f;
    ((u32 *)floats)[6] = slots[102] ^ 0x1f80;
    ((u32 *)floats)[7] = 0xffff;
    memcpy(floats + 160, slots + 32, 256);
#elif defined(__aarch64__)
    saved[-1] = from->place;
    memcpy(saved, slots, 32 * sizeof(long));
    saved[32] = from->at;
    saved[33] = conditions(slots);
    u32 *floats = (u32 *)(to + 464);
    floats[0] = 0x46508001;
    floats[1] = 528;
    floats[2] = reordered(slots[75], 0, 1, 2, 3, 4);
    floats[3] = slots[74];
    memcpy(floats + 4, slots + 76, 512);
#elif defined(__arm__)
    for (int i = 0; i < 13; i++)
        saved[i] = slots[2 * i];
    saved[13] = slots[62];
    saved[14] = slots[28];
    u32 greater = slots[3];
    // The runtime sets the lowest bit for Thumb code.
    saved[15] = from->at & ~1ul;
    saved[16] = 0x10 | conditions(slots) | slots[5] << 27
        | ((greater & 1) | (greater >> 7 & 2) | (greater >> 14 & 4) | (greater >> 21 & 8)) << 16
        | (from->at & 1) << 5;
    saved[17] = from->place;
    u32 *floats = (u32 *)(to + 232);
    floats[0] = 0x56465001;
    floats[1] = 0x120;
    memcpy(floats + 2, slots + 76, 256);
    floats[66] = slots[74] | reordered(slots[75], 0, 1, 2, 3, 4);
#else
    memcpy(saved, slots, 32 * sizeof(long));
    saved[0] = from->at;
    memcpy(saved + 32, slots + 32, 256);
    saved[96] = reordered(slots[96], 4, 3, 2, 1, 0) | slots[97] << 5;
#endif
}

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
        long context[CONTEXT / sizeof(long)] __attribute__((aligned(16)));
        memset(context, 0, sizeof context);
        write_set((set *)((char *)context + SAVED_MASK), before);
        if (from) {
            i.place = from->place;
            __lasm_describe_fault((char *)context, from);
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
void __lasm_send_broken(void) { raise(BROKEN); }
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
        if (signal == BROKEN)
            __lasm_on_broken = __lasm_send_broken;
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
