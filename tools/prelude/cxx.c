#include "cxx.h"

void *malloc(size_t n);
void *aligned_alloc(size_t to, size_t n);
void free(void *p);
int strcmp(const char *a, const char *b);
int fputs(const char *s, void *file);
char *strerror(int code);
int vsnprintf(char *to, size_t size, const char *format, va_list args);
_Noreturn void abort(void);

#if __SIZEOF_SIZE_T__ == 8
#define NEW_FEW _Znwm
#define NEW_MANY _Znam
#define NEW_FEW_QUIET _ZnwmRKSt9nothrow_t
#define NEW_MANY_QUIET _ZnamRKSt9nothrow_t
#define NEW_FEW_AT _ZnwmSt11align_val_t
#define NEW_MANY_AT _ZnamSt11align_val_t
#define NEW_FEW_AT_QUIET _ZnwmSt11align_val_tRKSt9nothrow_t
#define NEW_MANY_AT_QUIET _ZnamSt11align_val_tRKSt9nothrow_t
#define DELETE_FEW_SIZED _ZdlPvm
#define DELETE_MANY_SIZED _ZdaPvm
#define DELETE_FEW_SIZED_AT _ZdlPvmSt11align_val_t
#define DELETE_MANY_SIZED_AT _ZdaPvmSt11align_val_t
#else
#define NEW_FEW _Znwj
#define NEW_MANY _Znaj
#define NEW_FEW_QUIET _ZnwjRKSt9nothrow_t
#define NEW_MANY_QUIET _ZnajRKSt9nothrow_t
#define NEW_FEW_AT _ZnwjSt11align_val_t
#define NEW_MANY_AT _ZnajSt11align_val_t
#define NEW_FEW_AT_QUIET _ZnwjSt11align_val_tRKSt9nothrow_t
#define NEW_MANY_AT_QUIET _ZnajSt11align_val_tRKSt9nothrow_t
#define DELETE_FEW_SIZED _ZdlPvj
#define DELETE_MANY_SIZED _ZdaPvj
#define DELETE_FEW_SIZED_AT _ZdlPvjSt11align_val_t
#define DELETE_MANY_SIZED_AT _ZdaPvjSt11align_val_t
#endif

typedef void plain(void);
plain *__lasm_terminate, *__lasm_no_memory, *__lasm_describe;
char _ZSt7nothrow;
char __libc_single_threaded = 1;

_Noreturn void _ZN9__gnu_cxx27__verbose_terminate_handlerEv(void)
{
    if (__lasm_describe)
        __lasm_describe();
    fputs("terminate called without an active exception\n", (void *)2);
    abort();
}
_Noreturn void _ZSt9terminatev(void)
{
    if (!__lasm_terminate)
        _ZN9__gnu_cxx27__verbose_terminate_handlerEv();
    __lasm_terminate();
    abort();
}
plain *_ZSt13set_terminatePFvvE(plain *new)
{
    plain *old = __lasm_terminate;
    __lasm_terminate = new;
    return old ? old : (plain *)abort;
}
plain *_ZSt13get_terminatev(void) { return __lasm_terminate ? __lasm_terminate : (plain *)abort; }
plain *_ZSt15set_new_handlerPFvvE(plain *new)
{
    plain *old = __lasm_no_memory;
    __lasm_no_memory = new;
    return old;
}
plain *_ZSt15get_new_handlerv(void) { return __lasm_no_memory; }

NOINLINE _Noreturn void __lasm_threw_more(const char *type, const char *what, const char *more)
{
    if (__lasm_terminate)
        _ZSt9terminatev();
    fputs("terminate called after throwing an instance of 'std::", (void *)2);
    fputs(type, (void *)2);
    fputs("'\n  what():  ", (void *)2);
    fputs(what, (void *)2);
    if (*more)
        fputs(": ", (void *)2);
    fputs(more, (void *)2);
    fputs("\n", (void *)2);
    abort();
}
_Noreturn void __lasm_threw(const char *type, const char *what) { __lasm_threw_more(type, what, ""); }

__attribute__((noinline)) void *__lasm_new(size_t n, size_t to, int quiet)
{
    n += !n;
    for (;;) {
        void *p = to > 16 ? aligned_alloc(to, n) : malloc(n);
        if (p || (!__lasm_no_memory && quiet))
            return p;
        if (!__lasm_no_memory)
            __lasm_threw("bad_alloc", "std::bad_alloc");
        __lasm_no_memory();
    }
}
void *NEW_FEW(size_t n) { return __lasm_new(n, 0, 0); }
void *NEW_MANY(size_t n) { return __lasm_new(n, 0, 0); }
void *NEW_FEW_QUIET(size_t n, const void *tag) { return __lasm_new(n, 0, 1); }
void *NEW_MANY_QUIET(size_t n, const void *tag) { return __lasm_new(n, 0, 1); }
void *NEW_FEW_AT(size_t n, size_t to) { return __lasm_new(n, to, 0); }
void *NEW_MANY_AT(size_t n, size_t to) { return __lasm_new(n, to, 0); }
void *NEW_FEW_AT_QUIET(size_t n, size_t to, const void *tag) { return __lasm_new(n, to, 1); }
void *NEW_MANY_AT_QUIET(size_t n, size_t to, const void *tag) { return __lasm_new(n, to, 1); }
void _ZdlPv(void *p) { free(p); }
void _ZdaPv(void *p) { free(p); }
void DELETE_FEW_SIZED(void *p, size_t n) { free(p); }
void DELETE_MANY_SIZED(void *p, size_t n) { free(p); }
void _ZdlPvRKSt9nothrow_t(void *p, const void *tag) { free(p); }
void _ZdaPvRKSt9nothrow_t(void *p, const void *tag) { free(p); }
void _ZdlPvSt11align_val_t(void *p, size_t to) { free(p); }
void _ZdaPvSt11align_val_t(void *p, size_t to) { free(p); }
void _ZdlPvSt11align_val_tRKSt9nothrow_t(void *p, size_t to, const void *nothrow) { free(p); }
void _ZdaPvSt11align_val_tRKSt9nothrow_t(void *p, size_t to, const void *nothrow) { free(p); }
void DELETE_FEW_SIZED_AT(void *p, size_t n, size_t to) { free(p); }
void DELETE_MANY_SIZED_AT(void *p, size_t n, size_t to) { free(p); }

_Noreturn void __cxa_pure_virtual(void)
{
    fputs("pure virtual method called\n", (void *)2);
    _ZSt9terminatev();
}
_Noreturn void __cxa_deleted_virtual(void)
{
    fputs("deleted virtual method called\n", (void *)2);
    _ZSt9terminatev();
}
_Noreturn void __cxa_bad_cast(void) { __lasm_threw("bad_cast", "std::bad_cast"); }
_Noreturn void __cxa_bad_typeid(void) { __lasm_threw("bad_typeid", "std::bad_typeid"); }
_Noreturn void __cxa_throw_bad_array_new_length(void)
{
    __lasm_threw("bad_array_new_length", "std::bad_array_new_length");
}
_Noreturn void _ZSt17__throw_bad_allocv(void) { __lasm_threw("bad_alloc", "std::bad_alloc"); }
_Noreturn void _ZSt28__throw_bad_array_new_lengthv(void) { __cxa_throw_bad_array_new_length(); }
_Noreturn void _ZSt25__throw_bad_function_callv(void) { __lasm_threw("bad_function_call", "bad_function_call"); }
_Noreturn void _ZSt20__throw_length_errorPKc(const char *what) { __lasm_threw("length_error", what); }
_Noreturn void _ZSt19__throw_logic_errorPKc(const char *what) { __lasm_threw("logic_error", what); }
_Noreturn void _ZSt20__throw_out_of_rangePKc(const char *what) { __lasm_threw("out_of_range", what); }
_Noreturn void _ZSt20__throw_domain_errorPKc(const char *what) { __lasm_threw("domain_error", what); }
_Noreturn void _ZSt24__throw_invalid_argumentPKc(const char *what) { __lasm_threw("invalid_argument", what); }
_Noreturn void _ZSt21__throw_runtime_errorPKc(const char *what) { __lasm_threw("runtime_error", what); }
_Noreturn void _ZSt19__throw_range_errorPKc(const char *what) { __lasm_threw("range_error", what); }
_Noreturn void _ZSt22__throw_overflow_errorPKc(const char *what) { __lasm_threw("overflow_error", what); }
_Noreturn void _ZSt23__throw_underflow_errorPKc(const char *what) { __lasm_threw("underflow_error", what); }
_Noreturn void _ZSt16__throw_bad_castv(void) { __lasm_threw("bad_cast", "std::bad_cast"); }
_Noreturn void _ZSt18__throw_bad_typeidv(void) { __lasm_threw("bad_typeid", "std::bad_typeid"); }
_Noreturn void _ZSt21__throw_bad_exceptionv(void) { __lasm_threw("bad_exception", "std::bad_exception"); }
NOINLINE void __lasm_fill_in(char *to, char *end, const char *format, va_list args)
{
    // Only `%s` and `%zu` are ever in it, and `vsnprintf` is large.
    for (; *format && to < end; format++) {
        if (*format != '%') {
            *to++ = *format;
            continue;
        }
        if (*++format == 's') {
            for (const char *s = __builtin_va_arg(args, const char *); *s && to < end;)
                *to++ = *s++;
        } else if (*format == 'z') {
            format++;
            char digits[24], *d = digits + sizeof digits;
            size_t n = __builtin_va_arg(args, size_t);
            do
                *--d = '0' + n % 10;
            while (n /= 10);
            while (d < digits + sizeof digits && to < end)
                *to++ = *d++;
        } else {
            *to++ = '%';
        }
    }
    *to = 0;
}
_Noreturn void _ZSt24__throw_out_of_range_fmtPKcz(const char *format, ...)
{
    char what[512];
    va_list args;
    __builtin_va_start(args, format);
    __lasm_fill_in(what, what + sizeof what - 1, format, args);
    __lasm_threw("out_of_range", what);
}
_Noreturn void _ZSt19__throw_ios_failurePKc(const char *what) { __lasm_threw_more("__ios_failure", what, "iostream error"); }
_Noreturn void _ZSt19__throw_ios_failurePKci(const char *what, int code)
{
    __lasm_threw_more("__ios_failure", what, code ? strerror(code) : "iostream error");
}
_Noreturn void _ZSt20__throw_system_errori(int code) { __lasm_threw("system_error", strerror(code)); }
_Noreturn void __cxa_rethrow(void)
{
    // Nothing is ever caught here, so nothing can be thrown again.
    _ZSt9terminatev();
}

void __gxx_personality_v0(void) { _ZSt9terminatev(); }
void __gcc_personality_v0(void) { _ZSt9terminatev(); }

#define KIND(name) void *_ZTVN10__cxxabiv1##name##E[11]
KIND(17__class_type_info);
KIND(20__si_class_type_info);
KIND(21__vmi_class_type_info);
KIND(23__fundamental_type_info);
KIND(17__array_type_info);
KIND(20__function_type_info);
KIND(16__enum_type_info);
KIND(19__pointer_type_info);
KIND(29__pointer_to_member_type_info);

int _ZNKSt9type_infoeqERKS_(const type *a, const type *b)
{
    return a->name == b->name || (*a->name != '*' && !strcmp(a->name, b->name));
}

#define FUNDAMENTAL(letters)                                                                       \
    const type _ZTI##letters = { _ZTVN10__cxxabiv123__fundamental_type_infoE + 2, #letters };      \
    const pointer _ZTIP##letters                                                                   \
        = { { _ZTVN10__cxxabiv119__pointer_type_infoE + 2, "P" #letters }, 0, &_ZTI##letters };    \
    const pointer _ZTIPK##letters                                                                  \
        = { { _ZTVN10__cxxabiv119__pointer_type_infoE + 2, "PK" #letters }, 1, &_ZTI##letters }
FUNDAMENTAL(v);
FUNDAMENTAL(b);
FUNDAMENTAL(w);
FUNDAMENTAL(c);
FUNDAMENTAL(a);
FUNDAMENTAL(h);
FUNDAMENTAL(s);
FUNDAMENTAL(t);
FUNDAMENTAL(i);
FUNDAMENTAL(j);
FUNDAMENTAL(l);
FUNDAMENTAL(m);
FUNDAMENTAL(x);
FUNDAMENTAL(y);
FUNDAMENTAL(n);
FUNDAMENTAL(o);
FUNDAMENTAL(f);
FUNDAMENTAL(d);
FUNDAMENTAL(e);
FUNDAMENTAL(Dn);
FUNDAMENTAL(Du);
FUNDAMENTAL(Ds);
FUNDAMENTAL(Di);

typedef struct {
    const char *from;
    const type *source, *target;
    const char *down, *found;
    int downs, founds, seen, reached;
} search;

__attribute__((noinline)) void __lasm_bases(search *s, const type *t, const char *at,
                                            const char *inside, int open, int whole)
{
    // `inside` is the target around `at`, `open` whether each step from it was public, `whole` from
    // the object itself.
    if (_ZNKSt9type_infoeqERKS_(t, s->target)) {
        inside = at;
        open = 1;
        if (s->found != at) {
            s->founds++;
            s->found = at;
            s->seen = 0;
        }
        s->seen |= whole;
    } else if (at == s->from && _ZNKSt9type_infoeqERKS_(t, s->source)) {
        if (inside && open && s->down != inside) {
            s->downs++;
            s->down = inside;
        }
        s->reached |= whole;
        return;
    }
    if (t->kind == _ZTVN10__cxxabiv120__si_class_type_infoE + 2) {
        __lasm_bases(s, ((const derived *)t)->base, at, inside, open, whole);
    } else if (t->kind == _ZTVN10__cxxabiv121__vmi_class_type_infoE + 2) {
        const joined *j = (const joined *)t;
        for (u32 i = 0; i < j->count; i++) {
            long how = j->of[i].how, offset = how >> 8;
            if (how & VIRTUAL)
                offset = *(const long *)(*(const char *const *)at + offset);
            int public = (how & PUBLIC) != 0;
            __lasm_bases(s, j->of[i].base, at + offset, inside, open && public, whole && public);
        }
    }
}

void *__dynamic_cast(const char *from, const type *source, const type *target, long hint)
{
    const long *table = *(const long *const *)from;
    const char *object = from + table[-2];
    const type *whole = (const type *)table[-1];
    search s = { from, source, target };
    __lasm_bases(&s, whole, object, 0, 1, 1);
    if (s.downs == 1)
        return (void *)s.down;
    return (void *)(!s.downs && s.founds == 1 && s.seen && s.reached ? s.found : 0);
}
