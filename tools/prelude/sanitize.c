#include "cxx.h"

#define stderr ((void *)2)
int fprintf(void *file, const char *format, ...);
int snprintf(char *to, size_t size, const char *format, ...);
int fflush(void *file);
_Noreturn void _exit(int code);
char *__cxa_demangle(const char *mangled, char *to, size_t *size, int *status);
void free(void *p);
void *memcpy(void *to, const void *from, size_t n);

typedef unsigned short u16;
typedef struct {
    const char *file;
    u32 line, column;
} place;
enum { INTEGER = 0, REAL = 1 };
typedef struct {
    u16 kind, form;
    char name[];
} kind;
#if __SIZEOF_POINTER__ == 8
typedef __int128 wide;
typedef unsigned __int128 uwide;
#define ADDRESS "0x%012lx"
#else
typedef i64 wide;
typedef u64 uwide;
#define ADDRESS "0x%08lx"
#endif

NOINLINE void __lasm_report_at(const place *at, const char *what)
{
    if (at->file)
        fprintf(stderr, at->column ? "%s:%u:%u: " : "%s:%u: ", at->file, at->line, at->column);
    else
        fprintf(stderr, "<unknown>: ");
    fprintf(stderr, "%s: ", what);
}
NOINLINE int __lasm_reports(place *at)
{
    // Gives 0 for a place that was told of before.
    place now = *at;
    if (now.column == ~0u)
        return 0;
    at->column = ~0u;
    __lasm_report_at(&now, "runtime error");
    return 1;
}
INLINE int bits(const kind *k) { return k->kind == INTEGER ? 1 << (k->form >> 1) : k->form; }
INLINE int is_signed(const kind *k) { return k->kind == INTEGER && k->form & 1; }

NOINLINE wide __lasm_reported(const kind *k, uptr given)
{
    // A value that fits a pointer is in it.
    int size = bits(k);
    if (size <= sizeof given * 8) {
        int rest = sizeof given * 8 - size;
        return is_signed(k) ? (wide)((long)(given << rest) >> rest) : (wide)(uwide)(given << rest >> rest);
    }
    return size == 64 ? is_signed(k) ? (wide) * (i64 *)given : (wide)(uwide) * (u64 *)given : *(wide *)given;
}
NOINLINE void __lasm_report_value(const kind *k, uptr given)
{
    int size = bits(k);
    if (k->kind == REAL) {
        long double value;
        const void *from = size <= sizeof given * 8 ? (void *)&given : (void *)given;
        if (size == 32)
            value = *(const float *)from;
        else if (size == 64)
            value = *(const double *)from;
        else if (size == 16) {
            // Not every C library goes from 16 bits to 128 in one step.
            volatile float single = *(const _Float16 *)from;
            value = single;
        }
        else
            value = *(const long double *)from;
        fprintf(stderr, "%Lg", value);
        return;
    }
    if (k->kind != INTEGER) {
        fprintf(stderr, "<unknown>");
        return;
    }
#if __SIZEOF_POINTER__ == 8
    if (size > 64) {
        const u32 *words = (const u32 *)given;
        fprintf(stderr, "0x%08x%08x%08x%08x", words[3], words[2], words[1], words[0]);
        return;
    }
#endif
    wide value = __lasm_reported(k, given);
    fprintf(stderr, is_signed(k) ? "%lld" : "%llu", (i64)value);
}

INLINE int mapped(uptr at) { return at >= 4096 && at <= ((uptr)__builtin_frame_address(0) | 0xFFFF); }
NOINLINE void __lasm_report_bytes(uptr at, int width, const char *what)
{
    // The bytes around an address, with a mark under `width` of them.
    if (!mapped(at))
        return;
    uptr from = at - 4;
    for (uptr p = from; p < from + 32; p++)
        if (mapped(p))
            fprintf(stderr, p % 8 ? " %02x" : "  %02x", *(u8 *)p);
        else
            fprintf(stderr, p % 8 ? " ??" : "  ??");
    int before = 1 + 3 * 4;
    for (uptr p = from; p <= at; p++)
        before += p % 8 == 0;
    fprintf(stderr, width ? "\n%*s^~" : "\n%*s^ ", before, "");
    for (uptr p = at; p + 1 < at + width; p++)
        fprintf(stderr, (p + 1) % 8 ? "~~~" : "~~~~");
    fprintf(stderr, "\n");
    if (what)
        fprintf(stderr, "%*s%s\n", before, "", what);
}
NOINLINE void __lasm_report_pointer(uptr at)
{
    fprintf(stderr, ADDRESS ": note: pointer points here\n", at);
    __lasm_report_bytes(at, 0, 0);
}
INLINE void note(const place *at, const char *what)
{
    if (!at->file)
        return;
    __lasm_report_at(at, "note");
    fprintf(stderr, "%s\n", what);
}
_Noreturn void __lasm_reported_last(void)
{
    fflush(0);
    _exit(1);
}

#define SAY(...) fprintf(stderr, __VA_ARGS__)
// Each comes once more for programs that stop at the first report.
#define HANDLER(name, takes, gives)                         \
    void __ubsan_handle_##name takes;                       \
    _Noreturn void __ubsan_handle_##name##_abort takes      \
    {                                                       \
        __ubsan_handle_##name gives;                        \
        __lasm_reported_last();                             \
    }                                                       \
    void __ubsan_handle_##name takes

typedef struct {
    place at;
    const kind *kind;
} one;
typedef struct {
    place at;
    const kind *left, *right;
} two;

NOINLINE void __lasm_report_overflow(one *d, uptr a, uptr b, const char *sign)
{
    if (!__lasm_reports(&d->at))
        return;
    SAY("%s integer overflow: ", is_signed(d->kind) ? "signed" : "unsigned");
    __lasm_report_value(d->kind, a);
    SAY(" %s ", sign);
    __lasm_report_value(d->kind, b);
    SAY(" cannot be represented in type %s\n", d->kind->name);
}
HANDLER(add_overflow, (one * d, uptr a, uptr b), (d, a, b)) { __lasm_report_overflow(d, a, b, "+"); }
HANDLER(sub_overflow, (one * d, uptr a, uptr b), (d, a, b)) { __lasm_report_overflow(d, a, b, "-"); }
HANDLER(mul_overflow, (one * d, uptr a, uptr b), (d, a, b)) { __lasm_report_overflow(d, a, b, "*"); }
HANDLER(negate_overflow, (one * d, uptr a), (d, a))
{
    if (!__lasm_reports(&d->at))
        return;
    SAY("negation of ");
    __lasm_report_value(d->kind, a);
    SAY(" cannot be represented in type %s%s\n", d->kind->name,
        is_signed(d->kind) ? "; cast to an unsigned type to negate this value to itself" : "");
}
HANDLER(divrem_overflow, (one * d, uptr a, uptr b), (d, a, b))
{
    if (!__lasm_reports(&d->at))
        return;
    if (is_signed(d->kind) && __lasm_reported(d->kind, b) == -1) {
        SAY("division of ");
        __lasm_report_value(d->kind, a);
        SAY(" by -1 cannot be represented in type %s\n", d->kind->name);
    } else {
        SAY("division by zero\n");
    }
}
HANDLER(shift_out_of_bounds, (two * d, uptr a, uptr by), (d, a, by))
{
    if (!__lasm_reports(&d->at))
        return;
    wide count = __lasm_reported(d->right, by);
    if (is_signed(d->right) && count < 0) {
        SAY("shift exponent ");
        __lasm_report_value(d->right, by);
        SAY(" is negative\n");
    } else if ((uwide)count >= bits(d->left)) {
        SAY("shift exponent ");
        __lasm_report_value(d->right, by);
        SAY(" is too large for %d-bit type %s\n", bits(d->left), d->left->name);
    } else if (is_signed(d->left) && __lasm_reported(d->left, a) < 0) {
        SAY("left shift of negative value ");
        __lasm_report_value(d->left, a);
        SAY("\n");
    } else {
        SAY("left shift of ");
        __lasm_report_value(d->left, a);
        SAY(" by ");
        __lasm_report_value(d->right, by);
        SAY(" places cannot be represented in type %s\n", d->left->name);
    }
}
HANDLER(out_of_bounds, (two * d, uptr index), (d, index))
{
    if (!__lasm_reports(&d->at))
        return;
    SAY("index ");
    __lasm_report_value(d->right, index);
    SAY(" out of bounds for type %s\n", d->left->name);
}
HANDLER(local_out_of_bounds, (place * d), (d))
{
    if (__lasm_reports(d))
        SAY("access out of bounds\n");
}
_Noreturn void __ubsan_handle_builtin_unreachable(place *d)
{
    __lasm_reports(d);
    SAY("execution reached an unreachable program point\n");
    __lasm_reported_last();
}
_Noreturn void __ubsan_handle_missing_return(place *d)
{
    __lasm_reports(d);
    SAY("execution reached the end of a value-returning function without returning a value\n");
    __lasm_reported_last();
}
HANDLER(vla_bound_not_positive, (one * d, uptr bound), (d, bound))
{
    if (!__lasm_reports(&d->at))
        return;
    SAY("variable length array bound evaluates to non-positive value ");
    __lasm_report_value(d->kind, bound);
    SAY("\n");
}
HANDLER(float_cast_overflow, (two * d, uptr from), (d, from))
{
    if (!__lasm_reports(&d->at))
        return;
    __lasm_report_value(d->left, from);
    SAY(" is outside the range of representable values of type %s\n", d->right->name);
}
HANDLER(load_invalid_value, (one * d, uptr value), (d, value))
{
    if (!__lasm_reports(&d->at))
        return;
    SAY("load of value ");
    __lasm_report_value(d->kind, value);
    SAY(", which is not a valid value for type %s\n", d->kind->name);
}
typedef struct {
    place at;
    u8 which;
} builtin;
HANDLER(invalid_builtin, (builtin * d), (d))
{
    if (!__lasm_reports(&d->at))
        return;
    if (d->which == 2)
        SAY("assumption is violated during execution\n");
    else
        SAY("passing zero to %s, which is not a valid argument\n", d->which ? "clz()" : "ctz()");
}

typedef struct {
    place at, declared;
    int index;
} argument;
NOINLINE void __lasm_report_argument(argument *d, const char *where)
{
    if (!__lasm_reports(&d->at))
        return;
    SAY("null pointer passed as argument %d, which is declared to never be null\n", d->index);
    note(&d->declared, where);
}
HANDLER(nonnull_arg, (argument * d), (d)) { __lasm_report_argument(d, "nonnull attribute specified here"); }
HANDLER(nullability_arg, (argument * d), (d))
{
    __lasm_report_argument(d, "_Nonnull type annotation specified here");
}
NOINLINE void __lasm_report_return(place *declared, place *at, const char *where)
{
    if (!at || !__lasm_reports(at))
        return;
    SAY("null pointer returned from function declared to never return null\n");
    note(declared, where);
}
HANDLER(nonnull_return_v1, (place * d, place *at), (d, at))
{
    __lasm_report_return(d, at, "returns_nonnull attribute specified here");
}
HANDLER(nullability_return_v1, (place * d, place *at), (d, at))
{
    __lasm_report_return(d, at, "_Nonnull return type annotation specified here");
}
HANDLER(pointer_overflow, (place * d, uptr base, uptr result), (d, base, result))
{
    if (!__lasm_reports(d))
        return;
    if (!base && !result)
        SAY("applying zero offset to null pointer\n");
    else if (!base)
        SAY("applying non-zero offset %lu to null pointer\n", (unsigned long)result);
    else if (!result)
        SAY("applying non-zero offset to non-null pointer " ADDRESS " produced null pointer\n", base);
    else if ((long)base >= 0 != (long)result >= 0)
        SAY("pointer index expression with base " ADDRESS " overflowed to " ADDRESS "\n", base, result);
    else if (base > result)
        SAY("addition of unsigned offset to " ADDRESS " overflowed to " ADDRESS "\n", base, result);
    else
        SAY("subtraction of unsigned offset from " ADDRESS " overflowed to " ADDRESS "\n", base, result);
}
typedef struct {
    place at;
    const kind *left, *right;
    u8 what;
} change;
HANDLER(implicit_conversion, (change * d, uptr from, uptr to), (d, from, to))
{
    if (!__lasm_reports(&d->at))
        return;
    SAY("implicit conversion from type %s of value ", d->left->name);
    __lasm_report_value(d->left, from);
    SAY(" (%d-bit, %ssigned) to type %s changed the value to ", bits(d->left), is_signed(d->left) ? "" : "un",
        d->right->name);
    __lasm_report_value(d->right, to);
    SAY(" (%d-bit, %ssigned)\n", bits(d->right), is_signed(d->right) ? "" : "un");
}
typedef struct {
    place at, assumed;
    const kind *kind;
} aligned;
HANDLER(alignment_assumption, (aligned * d, uptr p, uptr to, uptr offset), (d, p, to, offset))
{
    if (!__lasm_reports(&d->at))
        return;
    SAY("assumption of %lu byte alignment ", (unsigned long)to);
    if (offset)
        SAY("(with offset of %lu byte) ", (unsigned long)offset);
    SAY("for pointer of type %s failed\n", d->kind->name);
    note(&d->assumed, "alignment assumption was specified here");
    uptr real = p - offset;
    SAY(ADDRESS ": note: %saddress is %lu aligned, misalignment offset is %lu bytes\n", p, offset ? "offset " : "",
        (unsigned long)(real & -real), (unsigned long)(real & to - 1));
    __lasm_report_bytes(p, 0, 0);
}
HANDLER(function_type_mismatch, (one * d, uptr function), (d, function))
{
    if (__lasm_reports(&d->at))
        SAY("call to function " ADDRESS " through pointer to incorrect function type %s\n", function, d->kind->name);
}

const char *const __lasm_accesses[] = {
    "load of", "store to", "reference binding to", "member access within", "member call on", "constructor call on",
    "downcast of", "downcast of", "upcast of", "cast to virtual base of", "_Nonnull binding to", "dynamic operation on",
};
typedef struct {
    place at;
    const kind *kind;
    u8 align, does;
} access;
HANDLER(type_mismatch_v1, (access * d, uptr p), (d, p))
{
    if (!__lasm_reports(&d->at))
        return;
    uptr to = (uptr)1 << d->align;
    if (!p) {
        SAY("%s null pointer of type %s\n", __lasm_accesses[d->does], d->kind->name);
        return;
    }
    if (p & to - 1)
        SAY("%s misaligned address " ADDRESS " for type %s, which requires %lu byte alignment\n", __lasm_accesses[d->does], p,
            d->kind->name, (unsigned long)to);
    else
        SAY("%s address " ADDRESS " with insufficient space for an object of type %s\n", __lasm_accesses[d->does], p, d->kind->name);
    __lasm_report_pointer(p);
}

// Checks that passed, by a hash of the type and of the object's virtual table.
uptr __ubsan_vptr_type_cache[128];
NOINLINE int __lasm_holds(const type *t, const char *at, const type *wanted, const char *p)
{
    if (at == p && _ZNKSt9type_infoeqERKS_(t, wanted))
        return 1;
    if (t->kind == _ZTVN10__cxxabiv120__si_class_type_infoE + 2)
        return __lasm_holds(((const derived *)t)->base, at, wanted, p);
    if (t->kind != _ZTVN10__cxxabiv121__vmi_class_type_infoE + 2)
        return 0;
    const joined *j = (const joined *)t;
    for (u32 i = 0; i < j->count; i++) {
        long how = j->of[i].how, offset = how >> 8;
        if (how & VIRTUAL)
            offset = *(const long *)(*(const char *const *)at + offset);
        if (__lasm_holds(j->of[i].base, at + offset, wanted, p))
            return 1;
    }
    return 0;
}
typedef struct {
    place at;
    const kind *kind;
    const type *type;
    u8 does;
} dynamic;
HANDLER(dynamic_type_cache_miss, (dynamic * d, const char *p, uptr hash), (d, p, hash))
{
    const long *table = mapped((uptr)p) ? *(const long *const *)p : 0;
    const type *whole = 0;
    if ((uptr)table % sizeof(long) == 0 && mapped((uptr)(table - 2)))
        whole = (const type *)table[-1];
    if (!mapped((uptr)whole) || (uptr)whole % sizeof(long) || !mapped((uptr)whole->name))
        whole = 0;
    if (whole && __lasm_holds(whole, p + table[-2], d->type, p)) {
        __ubsan_vptr_type_cache[hash % 128] = hash;
        return;
    }
    if (!__lasm_reports(&d->at))
        return;
    SAY("%s address " ADDRESS " which does not point to an object of type %s\n", __lasm_accesses[d->does], (uptr)p, d->kind->name);
    char label[256] = "invalid vptr";
    if (!whole) {
        SAY(ADDRESS ": note: object has invalid vptr\n", (uptr)p);
    } else {
        int bad;
        char *name = __cxa_demangle(whole->name + (*whole->name == '*'), 0, 0, &bad);
        const char *shown = name ? name : whole->name;
        SAY(ADDRESS ": note: object is ", (uptr)p);
        if (table[-2])
            SAY("base class subobject at offset %ld within object ", -table[-2]);
        SAY("of type '%s'\n", shown);
        snprintf(label, sizeof label, "vptr for '%s'", shown);
        free(name);
    }
    __lasm_report_bytes((uptr)p, sizeof p, label);
}
// Nothing is recorded for `-finstrument-functions` and `-pg` unless the program has its own.
void __cyg_profile_func_enter(void *function, void *from) {}
void __cyg_profile_func_exit(void *function, void *from) {}
void mcount(void) {}
void _mcount(void *from) {}
void __fentry__(void) {}
#ifdef __arm__
__attribute__((naked)) void __gnu_mcount_nc(void) { __asm__("pop {ip, lr}\n\tbx ip"); }
#endif
