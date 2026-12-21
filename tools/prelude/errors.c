#include "stream.h"

extern __thread int __lasm_errno;
_Noreturn void exit(int code);
char *strerror(int n);
int fprintf(void *file, const char *format, ...);
int vfprintf(void *file, const char *format, va_list args);
size_t fwrite(const void *from, size_t size, size_t n, void *file);

// `__lasm_start` sets these from the first argument.
char *program_invocation_name = "", *program_invocation_short_name = "";
char *__progname = "", *__progname_full = "";
void __lasm_name_program(char *name)
{
    char *last = name;
    for (char *s = name; *s; s++)
        if (*s == '/')
            last = s + 1;
    program_invocation_name = __progname_full = name;
    program_invocation_short_name = __progname = last;
}

NOINLINE void __lasm_warn(int why, const char *format, va_list args)
{
    fprintf(stderr, "%s: ", __progname);
    if (format)
        vfprintf(stderr, format, args);
    if (why >= 0)
        fprintf(stderr, format ? ": %s" : "%s", strerror(why));
    fwrite("\n", 1, 1, stderr);
}
void vwarn(const char *format, va_list args) { __lasm_warn(__lasm_errno, format, args); }
void vwarnx(const char *format, va_list args) { __lasm_warn(-1, format, args); }
_Noreturn void verr(int code, const char *format, va_list args)
{
    __lasm_warn(__lasm_errno, format, args);
    exit(code);
}
_Noreturn void verrx(int code, const char *format, va_list args)
{
    __lasm_warn(-1, format, args);
    exit(code);
}
#define GIVEN(act)                      \
    va_list args;                       \
    __builtin_va_start(args, format);   \
    act;                                \
    __builtin_va_end(args)
void warn(const char *format, ...) { GIVEN(vwarn(format, args)); }
void warnx(const char *format, ...) { GIVEN(vwarnx(format, args)); }
_Noreturn void err(int code, const char *format, ...)
{
    GIVEN(verr(code, format, args));
}
_Noreturn void errx(int code, const char *format, ...)
{
    GIVEN(verrx(code, format, args));
}

unsigned error_message_count;
int error_one_per_line;
void (*error_print_progname)(void);
const char *__lasm_last_file;
unsigned __lasm_last_line;
NOINLINE void __lasm_error(int code, int why, const char *file, unsigned line, const char *format, va_list args)
{
    if (error_print_progname)
        error_print_progname();
    else
        fprintf(stderr, file ? "%s:" : "%s: ", program_invocation_name);
    if (file)
        fprintf(stderr, "%s:%u: ", file, line);
    vfprintf(stderr, format, args);
    error_message_count++;
    if (why)
        fprintf(stderr, ": %s", strerror(why));
    fwrite("\n", 1, 1, stderr);
    if (code)
        exit(code);
}
void error(int code, int why, const char *format, ...) { GIVEN(__lasm_error(code, why, 0, 0, format, args)); }
void error_at_line(int code, int why, const char *file, unsigned line, const char *format, ...)
{
    if (error_one_per_line) {
        int same = __lasm_last_line == line && __lasm_last_file == file;
        __lasm_last_line = line;
        __lasm_last_file = file;
        if (same)
            return;
    }
    GIVEN(__lasm_error(code, why, file, line, format, args));
}
