#include "cxx.h"

void *calloc(size_t n, size_t size);
void free(void *p);
int fputs(const char *s, void *file);
int strcmp(const char *a, const char *b);
_Noreturn void abort(void);
_Noreturn void _ZSt9terminatev(void);

typedef void plain(void);
extern plain *__lasm_describe;
void __lasm_name_thrown(void);

typedef struct foreign {
    u64 class;
    void (*cleanup)(int reason, struct foreign *);
    size_t private[2];
} __attribute__((aligned(16))) unwinding;
void *__cxa_begin_catch(unwinding *u);

typedef struct thrown {
    const type *type;
    void (*destroy)(void *);
    // The exception itself, unless `rethrow_exception` threw it again.
    void *object;
    struct thrown *caught, *cleaning;
    void *adjusted;
    int handlers, references;
    unwinding unwind;
} thrown;

#define OURS 0x474E5543432B2B00
// For a thread that ends inside its functions, which stops nowhere.
#define ENDING 0x4C41534D454E4400

#if defined __x86_64__
enum { STACK = 7, PC = 16, CORE = 17, FIRST = 0, SECOND = 1, FLOATS = 0, FLOAT = 0 };
#elif defined __aarch64__
enum { STACK = 31, PC = 30, CORE = 32, FIRST = 0, SECOND = 1, FLOATS = 32, FLOAT = 64 };
#elif defined __arm__
enum { STACK = 13, PC = 14, CORE = 16, FIRST = 0, SECOND = 1, FLOATS = 32, FLOAT = 256 };
#else
enum { STACK = 2, PC = 1, CORE = 32, FIRST = 10, SECOND = 11, FLOATS = 32, FLOAT = 32 };
#endif

const type *__cxa_current_exception_type(void);
extern const type _ZTISt9exception;
void __lasm_type_name(const char *mangled, char *to, size_t size);

typedef struct {
    size_t core[CORE];
    u64 floats[FLOATS];
} registers;

typedef struct {
    u32 after, start, table, frame;
} row;
extern const row __lasm_frames[], __lasm_frames_end[];
// How many doubles a scalable vector holds.
extern const u32 __lasm_vector;

// Where one function on the stack was left.
typedef struct {
    registers *r;
    const row *row;
    size_t pc, cfa;
} context;

enum { CAUGHT_FOREIGN = 1, FATAL_SECOND = 2, FATAL_FIRST = 3, END = 5, HANDLER = 6, INSTALL = 7, CONTINUE = 8 };

__thread struct {
    thrown *caught;
    unsigned uncaught;
} __lasm_exceptions;
__thread thrown *__lasm_cleaning;
_Noreturn void __lasm_land(registers *r);

INLINE thrown *of(unwinding *u) { return (thrown *)((char *)(u + 1) - sizeof(thrown)); }

void *__cxa_allocate_exception(size_t n)
{
    thrown *t = calloc(1, sizeof *t + n);
    if (!t)
        _ZSt9terminatev();
    t->object = t + 1;
    return t + 1;
}
void __cxa_free_exception(void *object) { free((thrown *)object - 1); }

NOINLINE void __lasm_unshare(void *object)
{
    thrown *t = (thrown *)object - 1;
    if (--t->references)
        return;
    if (t->destroy)
        t->destroy(object);
    free(t);
}
INLINE void discard(thrown *t)
{
    void *object = t->object;
    if (object != t + 1)
        free(t);
    __lasm_unshare(object);
}
void __lasm_discard(int reason, unwinding *u) { discard(of(u)); }

thrown *__cxa_init_primary_exception(void *object, const type *type, void (*destroy)(void *))
{
    thrown *t = (thrown *)object - 1;
    t->type = type;
    t->destroy = destroy;
    t->unwind.class = OURS;
    t->unwind.cleanup = __lasm_discard;
    return t;
}

NOINLINE size_t __lasm_uleb(const u8 **at)
{
    size_t value = 0;
    for (int shift = 0;; shift += 7) {
        u8 byte = *(*at)++;
        if (shift < 8 * (int)sizeof value)
            value |= (size_t)(byte & 0x7F) << shift;
        if (byte < 0x80)
            return value;
    }
}
NOINLINE long __lasm_sleb(const u8 **at)
{
    size_t value = 0;
    int shift = 0;
    u8 byte;
    do {
        byte = *(*at)++;
        if (shift < 8 * (int)sizeof value)
            value |= (size_t)(byte & 0x7F) << shift;
        shift += 7;
    } while (byte >= 0x80);
    if (shift < 8 * (int)sizeof value && byte & 0x40)
        value |= -((size_t)1 << shift);
    return (long)value;
}

NOINLINE size_t __lasm_computed(const u8 *at, registers *r, size_t first)
{
    // The DWARF operations compilers write for a stack they realign, or one with scalable vectors.
    size_t stack[16];
    int n = 0;
    const u8 *end = at + 1 + *at;
    stack[0] = first;
    at++;
    while (at < end) {
        u8 op = *at++;
        size_t top = stack[n];
        if (op >= 0x70 && op < 0x90) {
            stack[++n] = r->core[op - 0x70] + __lasm_sleb(&at);
            continue;
        }
        if (op >= 0x30 && op < 0x50) {
            stack[++n] = op - 0x30;
            continue;
        }
        switch (op) {
        case 0x06: stack[n] = *(size_t *)top; break;
        case 0x08: stack[++n] = *at++; break;
        case 0x09: stack[++n] = (signed char)*at++; break;
        case 0x0A: stack[++n] = at[0] | at[1] << 8; at += 2; break;
        case 0x0B: stack[++n] = (short)(at[0] | at[1] << 8); at += 2; break;
        case 0x0C: stack[++n] = at[0] | at[1] << 8 | at[2] << 16 | (u32)at[3] << 24; at += 4; break;
        case 0x0D: stack[++n] = (int)(at[0] | at[1] << 8 | at[2] << 16 | (u32)at[3] << 24); at += 4; break;
        case 0x10: stack[++n] = __lasm_uleb(&at); break;
        case 0x11: stack[++n] = __lasm_sleb(&at); break;
        case 0x12: stack[++n] = top; break;
        case 0x1A: n--; stack[n] &= top; break;
        case 0x1C: n--; stack[n] -= top; break;
        case 0x1E: n--; stack[n] *= top; break;
        case 0x22: n--; stack[n] += top; break;
        case 0x23: stack[n] += __lasm_uleb(&at); break;
        case 0x24: n--; stack[n] <<= top; break;
        case 0x25: n--; stack[n] >>= top; break;
        case 0x92: {
            size_t which = __lasm_uleb(&at);
            stack[++n] = (which == 46 ? __lasm_vector : which < CORE ? r->core[which] : 0) + __lasm_sleb(&at);
            break;
        }
        default: abort();
        }
    }
    return stack[n];
}

NOINLINE const row *__lasm_find(size_t pc)
{
#ifdef __arm__
    pc &= ~1u;
#endif
    const row *low = __lasm_frames, *high = __lasm_frames_end;
    while (low < high) {
        const row *middle = low + (high - low) / 2;
        if ((middle->after & (sizeof(void *) == 4 ? ~1u : ~0u)) <= pc)
            low = middle + 1;
        else
            high = middle;
    }
    return low == __lasm_frames || !low[-1].start ? 0 : low - 1;
}

NOINLINE void __lasm_look(context *c)
{
    c->row = __lasm_find(c->pc);
    if (!c->row)
        return;
    const int *frame = (const int *)(size_t)c->row->frame;
    c->cfa = *frame < 0 ? __lasm_computed((const u8 *)(size_t)(u32)frame[1], c->r, 0)
                        : c->r->core[*frame] + frame[1];
}

NOINLINE void __lasm_leave(context *c)
{
    // Puts the registers back to what the caller of this function had.
    const int *frame = (const int *)(size_t)c->row->frame + 2;
    registers old = *c->r;
    size_t cfa = c->cfa;
    c->r->core[STACK] = cfa;
    for (int left = *frame++; left; left--, frame += 2) {
        int kind = frame[0] >> 16, n = frame[0] & 0xFFFF;
        const u8 *code = (const u8 *)(size_t)(u32)frame[1];
        size_t at = cfa + frame[1];
        if (kind >= 4)
            at = __lasm_computed(code, &old, cfa);
        if (FLOATS > 0 && n >= FLOAT && n < FLOAT + FLOATS) {
            if (kind == 1 || kind == 4)
                c->r->floats[n - FLOAT] = *(u64 *)at;
            continue;
        }
        if (n >= CORE)
            continue;
        switch (kind) {
        case 0: c->r->core[n] = 0; break;
        case 1:
        case 4: c->r->core[n] = *(size_t *)at; break;
        case 3: c->r->core[n] = old.core[frame[1]]; break;
        default: c->r->core[n] = at;
        }
    }
#ifdef __aarch64__
    c->r->core[PC] = (u32)c->r->core[PC];
#endif
    if (c->pc == c->r->core[PC] && c->r->core[STACK] == old.core[STACK])
        c->r->core[PC] = 0;
    c->pc = c->r->core[PC];
}

INLINE void begin(context *c, registers *r)
{
    c->r = r;
    c->pc = r->core[PC];
    __lasm_look(c);
}

NOINLINE size_t __lasm_encoded(const u8 **at, u8 how)
{
    const u8 *from = *at;
    size_t value;
    switch (how & 15) {
    case 1: value = __lasm_uleb(at); break;
    case 9: value = __lasm_sleb(at); break;
    case 2: value = *(const unsigned short *)from; *at += 2; break;
    case 10: value = *(const short *)from; *at += 2; break;
    case 3: value = *(const u32 *)from; *at += 4; break;
    case 11: value = *(const int *)from; *at += 4; break;
    case 4:
    case 12: value = *(const u64 *)from; *at += 8; break;
    default: value = *(const size_t *)from; *at += sizeof value;
    }
    if (value && (how & 0x70) == 0x10)
        value += (size_t)from;
    return value && how & 0x80 ? *(const size_t *)value : value;
}

INLINE const type *__lasm_type_at(const u8 *types, u8 how, long n)
{
#ifdef __arm__
    // `(TARGET2)`: how far the word that holds the address is.
    how = 0x9B;
#endif
    static const u8 sizes[] = { sizeof(size_t), 0, 2, 4, 8 };
    types -= n * sizes[how & 7];
    return (const type *)__lasm_encoded(&types, how);
}

// Finds what a function does with an exception that reaches its call before `pc`.
typedef struct {
    size_t landing;
    long selector;
    void *adjusted;
    int found;
} decision;
enum { NOTHING, CLEANUP, CATCH, TERMINATE };

typedef struct {
    const char *found;
    int public, many;
} above;
NOINLINE void __lasm_above(above *a, const type *t, const type *wanted, const char *at, int public)
{
    if (_ZNKSt9type_infoeqERKS_(t, wanted)) {
        a->many |= a->found && a->found != at;
        a->found = at;
        a->public |= public;
    } else if (t->kind == _ZTVN10__cxxabiv120__si_class_type_infoE + 2) {
        __lasm_above(a, ((const derived *)t)->base, wanted, at, public);
    } else if (t->kind == _ZTVN10__cxxabiv121__vmi_class_type_infoE + 2) {
        const joined *j = (const joined *)t;
        for (u32 i = 0; i < j->count; i++) {
            long how = j->of[i].how, offset = how >> 8;
            if (how & VIRTUAL)
                offset = *(const long *)(*(const char *const *)at + offset);
            __lasm_above(a, j->of[i].base, wanted, at + offset, public && how & PUBLIC);
        }
    }
}
INLINE int is_class(const type *t)
{
    return t->kind == _ZTVN10__cxxabiv117__class_type_infoE + 2
        || t->kind == _ZTVN10__cxxabiv120__si_class_type_infoE + 2
        || t->kind == _ZTVN10__cxxabiv121__vmi_class_type_infoE + 2;
}
INLINE int is_pointer(const type *t) { return t->kind == _ZTVN10__cxxabiv119__pointer_type_infoE + 2; }
INLINE int up(const type *wanted, const type *t, void **object)
{
    above a = { 0 };
    __lasm_above(&a, t, wanted, *object, 1);
    if (!a.found || a.many || !a.public)
        return 0;
    *object = (void *)a.found;
    return 1;
}
NOINLINE int __lasm_catches(const type *wanted, const type *t, void **object)
{
    // Whether `catch (wanted)` takes a thrown `t`, and where the part of the object it asks for is.
    static const long none[2];
    int pointers = is_pointer(wanted);
    int member = wanted->kind == _ZTVN10__cxxabiv129__pointer_to_member_type_infoE + 2;
    if (is_pointer(t))
        *object = *(void **)*object;
    if (_ZNKSt9type_infoeqERKS_(wanted, t))
        return 1;
    if ((pointers || member) && _ZNKSt9type_infoeqERKS_(t, &_ZTIDn)) {
        // A null pointer to a member function is a pair.
        *object = pointers ? 0 : (void *)none;
        return 1;
    }
    if (is_class(wanted)) {
        if (!is_class(t))
            return 0;
        if (up(wanted, t, object))
            return 1;
        // What streams throw holds one for programs with strings from before C++11, after four words.
        if (strcmp(t->name, "St13__ios_failure") || strcmp(wanted->name, "NSt8ios_base7failureE"))
            return 0;
        *object = (long *)*object + 4;
        return 1;
    }
    while (is_pointer(wanted) && is_pointer(t)) {
        const pointer *to = (const pointer *)wanted, *from = (const pointer *)t;
        const int kept = 7, promises = 0x60;
        if (from->flags & ~to->flags & kept || to->flags & ~from->flags & promises)
            return 0;
        wanted = to->to;
        t = from->to;
        if (_ZNKSt9type_infoeqERKS_(wanted, t))
            return 1;
        if (pointers == 1) {
            if (_ZNKSt9type_infoeqERKS_(wanted, &_ZTIv))
                return t->kind != _ZTVN10__cxxabiv120__function_type_infoE + 2;
            if (is_class(wanted) && is_class(t))
                return !*object || up(wanted, t, object);
        }
        // Below the first pointer, every one above a changed one has to be const.
        if (!(to->flags & 1))
            return 0;
        pointers = 2;
    }
    return 0;
}

NOINLINE int __lasm_allowed(const u8 *types, u8 how, long filter, const thrown *t, void *object)
{
#ifdef __arm__
    for (const size_t *at = (const size_t *)types - filter - 1; *at; at++) {
        void *adjusted = object;
        const u8 *word = (const u8 *)at;
        if (__lasm_catches((const type *)__lasm_encoded(&word, 0x9B), t->type, &adjusted))
            return 1;
    }
#else
    const u8 *at = types - filter - 1;
    for (size_t n; (n = __lasm_uleb(&at));) {
        void *adjusted = object;
        if (__lasm_catches(__lasm_type_at(types, how, n), t->type, &adjusted))
            return 1;
    }
#endif
    return 0;
}

NOINLINE decision __lasm_decide(const context *c, unwinding *u)
{
    decision d = { 0 };
    const u8 *at = (const u8 *)(size_t)c->row->table;
    if (!at)
        return d;
    size_t start = c->row->start, pads = start, pc = c->pc - 1;
#ifdef __arm__
    start &= ~1u;
    pads = start;
    pc = (c->pc & ~1u) - 1;
#endif
    const thrown *t = u->class == OURS ? of(u) : 0;
    u8 how = *at++;
    if (how != 0xFF)
        pads = __lasm_encoded(&at, how);
    u8 types_how = *at++;
    const u8 *types = 0;
    if (types_how != 0xFF) {
        size_t ahead = __lasm_uleb(&at);
        types = at + ahead;
    }
    how = *at++;
    size_t length = __lasm_uleb(&at);
    const u8 *actions = at + length, *action = 0;
    d.found = TERMINATE;
    while (at < actions) {
        size_t from = __lasm_encoded(&at, how), size = __lasm_encoded(&at, how), landing = __lasm_encoded(&at, how);
        size_t which = __lasm_uleb(&at);
        if (pc < start + from)
            return d;
        if (pc < start + from + size) {
            if (!landing) {
                d.found = NOTHING;
                return d;
            }
            d.landing = pads + landing;
            action = which ? actions + which - 1 : 0;
            d.found = CLEANUP;
            break;
        }
    }
    while (action) {
        long filter = __lasm_sleb(&action);
        const u8 *here = action;
        long next = __lasm_sleb(&action);
        if (filter > 0) {
            const type *wanted = __lasm_type_at(types, types_how, filter);
            d.adjusted = t ? t->object : (void *)(u + 1);
            if (!wanted || (t && __lasm_catches(wanted, t->type, &d.adjusted))) {
                d.selector = filter;
                d.found = CATCH;
                return d;
            }
        } else if (filter < 0 && !(t && __lasm_allowed(types, types_how, filter, t, t->object))) {
            d.adjusted = t ? t->object : 0;
            d.selector = filter;
            d.found = CATCH;
            return d;
        }
        if (!next)
            break;
        action = here + next;
    }
    return d;
}

_Noreturn NOINLINE void __lasm_arrive(context *c, unwinding *u, const decision *d)
{
    c->r->core[FIRST] = (size_t)u;
    c->r->core[SECOND] = d->selector;
    c->r->core[PC] = d->landing;
#ifdef __arm__
    thrown *t = of(u);
    if (d->found == CLEANUP && t->cleaning != t) {
        t->cleaning = __lasm_cleaning;
        __lasm_cleaning = t;
    }
#endif
    __lasm_land(c->r);
}

NOINLINE int __lasm_descend(unwinding *u, registers *r)
{
    // The second pass: runs what each function has to clean up, down to the one that catches.
    context c;
    begin(&c, r);
    while (c.row) {
        decision d = __lasm_decide(&c, u);
        int last = c.cfa == u->private[1];
        if (d.found == CLEANUP || (d.found == CATCH && last)) {
            if (last && u->class == OURS)
                of(u)->adjusted = d.adjusted;
            __lasm_arrive(&c, u, &d);
        }
        if (d.found == TERMINATE && u->class != ENDING) {
            __cxa_begin_catch(u);
            _ZSt9terminatev();
        }
        __lasm_leave(&c);
        __lasm_look(&c);
    }
    return FATAL_SECOND;
}

__attribute__((weak)) int __lasm_unwind(unwinding *u, registers *r)
{
    // Weak, so that calls stay for the one below to take.
    return END;
}
NOINLINE int __lasm_unwind_throws(unwinding *u, registers *r)
{
    registers copy = *r;
    context c;
    begin(&c, &copy);
    while (c.row) {
        decision d = __lasm_decide(&c, u);
        if (d.found == CATCH || d.found == TERMINATE) {
            u->private[0] = 0;
            u->private[1] = c.cfa;
            return __lasm_descend(u, r);
        }
        __lasm_leave(&c);
        __lasm_look(&c);
    }
    return END;
}
int __lasm_unwind_from(unwinding *u, void *b, void *c, registers *r) { return __lasm_unwind(u, r); }
__thread struct {
    thrown object;
    void (*then)(void *);
    void *with;
} __lasm_ending;
_Noreturn void __lasm_resume(unwinding *u, void *b, void *c, registers *r)
{
    __lasm_descend(u, r);
    if (u->class == ENDING)
        __lasm_ending.then(__lasm_ending.with);
    abort();
}
void __lasm_unwind_all(void (*then)(void *), void *with) { }
_Noreturn void __lasm_unwind_all_from(void (*then)(void *), void *with, void *c, registers *r)
{
    __lasm_ending.object.unwind.class = ENDING;
    __lasm_ending.object.unwind.private[1] = 0;
    __lasm_ending.then = then;
    __lasm_ending.with = with;
    __lasm_resume(&__lasm_ending.object.unwind, 0, 0, r);
}
int _Unwind_RaiseException(unwinding *u) { return END; }

INLINE _Noreturn void raise_thrown(thrown *t, registers *r)
{
    __lasm_describe = __lasm_name_thrown;
    __lasm_exceptions.uncaught++;
    __lasm_unwind(&t->unwind, r);
    __cxa_begin_catch(&t->unwind);
    _ZSt9terminatev();
}
_Noreturn void __lasm_throw(void *object, const type *type, void (*destroy)(void *), registers *r)
{
    thrown *t = __cxa_init_primary_exception(object, type, destroy);
    t->references = 1;
    raise_thrown(t, r);
}
_Noreturn void __cxa_throw(void *object, const type *type, void (*destroy)(void *))
{
    __lasm_throw(object, type, destroy, 0);
}
_Noreturn void __lasm_rethrow(void *a, void *b, void *c, registers *r)
{
    thrown *t = __lasm_exceptions.caught;
    if (!t)
        _ZSt9terminatev();
    if (t->unwind.class != OURS) {
        __lasm_exceptions.caught = 0;
        __lasm_unwind(&t->unwind, r);
        _ZSt9terminatev();
    }
    t->handlers = -t->handlers;
    raise_thrown(t, r);
}
_Noreturn void __cxa_rethrow_throws(void) { __lasm_rethrow(0, 0, 0, 0); }

_Noreturn void __lasm_rethrow_exception(void **pointer, void *b, void *c, registers *r)
{
    thrown *first = (thrown *)*pointer - 1, *t = (thrown *)__cxa_allocate_exception(0) - 1;
    __cxa_init_primary_exception(t + 1, first->type, 0);
    t->object = *pointer;
    first->references++;
    raise_thrown(t, r);
}
_Noreturn void _ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE(void **pointer)
{
    __lasm_rethrow_exception(pointer, 0, 0, 0);
}

void *__cxa_get_exception_ptr(unwinding *u) { return of(u)->adjusted; }
void *__cxa_begin_catch(unwinding *u)
{
    thrown *t = of(u), *top = __lasm_exceptions.caught;
    if (u->class != OURS) {
        if (top)
            _ZSt9terminatev();
        // Only its place is used, as nothing is known of the memory before it.
        __lasm_exceptions.caught = t;
        return u + 1;
    }
    t->handlers = (t->handlers < 0 ? -t->handlers : t->handlers) + 1;
    __lasm_exceptions.uncaught--;
    if (t != top) {
        t->caught = top;
        __lasm_exceptions.caught = t;
    }
    return t->adjusted;
}
void __cxa_end_catch(void)
{
    thrown *t = __lasm_exceptions.caught;
    if (!t)
        return;
    if (t->unwind.class != OURS) {
        __lasm_exceptions.caught = 0;
        if (t->unwind.cleanup)
            t->unwind.cleanup(CAUGHT_FOREIGN, &t->unwind);
        return;
    }
    if (t->handlers < 0) {
        if (!++t->handlers)
            __lasm_exceptions.caught = t->caught;
    } else if (!--t->handlers) {
        __lasm_exceptions.caught = t->caught;
        discard(t);
    }
}
int _ZSt19uncaught_exceptionsv(void) { return __lasm_exceptions.uncaught; }
_Bool _ZSt18uncaught_exceptionv(void) { return __lasm_exceptions.uncaught != 0; }
void *__cxa_get_globals(void) { return &__lasm_exceptions; }
void *__cxa_get_globals_fast(void) { return &__lasm_exceptions; }
const type *__cxa_current_exception_type(void)
{
    thrown *t = __lasm_exceptions.caught;
    return t && t->unwind.class == OURS ? t->type : 0;
}
_Noreturn void __cxa_call_terminate(unwinding *u)
{
    if (u)
        __cxa_begin_catch(u);
    _ZSt9terminatev();
}
static plain *__lasm_unexpected;
plain *_ZSt14set_unexpectedPFvvE(plain *new)
{
    plain *old = __lasm_unexpected;
    __lasm_unexpected = new;
    return old ? old : _ZSt9terminatev;
}
plain *_ZSt14get_unexpectedv(void) { return __lasm_unexpected ? __lasm_unexpected : _ZSt9terminatev; }
_Noreturn void _ZSt10unexpectedv(void)
{
    if (__lasm_unexpected)
        __lasm_unexpected();
    _ZSt9terminatev();
}
_Noreturn void __cxa_call_unexpected(unwinding *u)
{
    __cxa_begin_catch(u);
    _ZSt10unexpectedv();
}
_Noreturn void _Unwind_Resume(void *exception) { _ZSt9terminatev(); }

#ifdef __arm__
_Noreturn void __cxa_end_cleanup(void) { _ZSt9terminatev(); }
_Noreturn void __lasm_end_cleanup(void *a, void *b, void *c, registers *r)
{
    thrown *t = __lasm_cleaning;
    __lasm_cleaning = t->cleaning;
    t->cleaning = 0;
    __lasm_resume(&t->unwind, 0, 0, r);
}
#endif

void *__lasm_current(void)
{
    // `std::exception_ptr` holds the thrown object.
    thrown *t = __lasm_exceptions.caught;
    if (!t || t->unwind.class != OURS)
        return 0;
    ((thrown *)t->object - 1)->references++;
    return t->object;
}
void __lasm_share(void *object) { ((thrown *)object - 1)->references++; }
const type *__lasm_type_of(void *object) { return ((thrown *)object - 1)->type; }

int __lasm_trace(int (*each)(context *, void *), void *with, void *b, registers *r)
{
    // What a program sees of its own stack
    context c;
    begin(&c, r);
    while (c.row) {
        if (each(&c, with))
            return FATAL_FIRST;
        __lasm_leave(&c);
        __lasm_look(&c);
    }
    return END;
}
void _Unwind_DeleteException(unwinding *u)
{
    if (u->cleanup)
        u->cleanup(CAUGHT_FOREIGN, u);
}
size_t _Unwind_GetIP(context *c) { return c->pc; }
size_t _Unwind_GetIPInfo(context *c, int *before)
{
    *before = 0;
    return c->pc;
}
size_t _Unwind_GetCFA(context *c) { return c->r->core[STACK]; }
size_t _Unwind_GetGR(context *c, int n) { return n < CORE ? c->r->core[n] : 0; }
size_t _Unwind_GetRegionStart(context *c) { return c->row->start; }
size_t _Unwind_GetLanguageSpecificData(context *c) { return c->row->table; }
void *_Unwind_FindEnclosingFunction(void *pc)
{
    const row *found = __lasm_find((size_t)pc);
    return found ? (void *)(size_t)found->start : 0;
}

typedef struct {
    void **to;
    int size, n;
} addresses;
int __lasm_note(context *c, void *with)
{
    addresses *a = with;
    if (a->n < a->size)
        a->to[a->n++] = (void *)c->pc;
    return a->n == a->size;
}
int _Unwind_Backtrace(int (*each)(context *, void *), void *with);
int backtrace(void **to, int size)
{
    addresses a = { to, size, 0 };
    if (size > 0)
        _Unwind_Backtrace(__lasm_note, &a);
    return a.n;
}

void __lasm_name_thrown(void)
{
    thrown *t = __lasm_exceptions.caught;
    if (!t || t->unwind.class != OURS)
        return;
    char name[1024];
    const type *type = t->type;
    __lasm_type_name(type->name + (*type->name == '*'), name, sizeof name);
    fputs("terminate called after throwing an instance of '", (void *)2);
    fputs(name, (void *)2);
    fputs("'\n", (void *)2);
    void *object = t->object;
    if (__lasm_catches(&_ZTISt9exception, type, &object)) {
        const char *(*what)(void *) = (*(const char *(***)(void *))object)[2];
        fputs("  what():  ", (void *)2);
        fputs(what(object), (void *)2);
        fputs("\n", (void *)2);
    }
    abort();
}
