#include "stream.h"

extern __thread int __lasm_errno;
extern char *program_invocation_short_name;
int socket(int family, int kind, int protocol);
int connect(int fd, const void *name, unsigned n);
long send(int fd, const void *from, size_t n, int flags);
long write(int fd, const void *from, size_t n);
int close(int fd);
int getpid(void);
int snprintf(char *to, size_t size, const char *format, ...);
int vsnprintf(char *to, size_t size, const char *format, va_list args);
int __lasm_openat(int folder, const char *path, int flags, int mode);
void *malloc(size_t n);
void free(void *p);
typedef struct {
    int second, minute, hour, day, month, rest[12];
} date;
date *localtime_r(const long *time, date *to);
int clock_gettime(int clock, void *to);

enum { WITH_NUMBER = 1, TO_CONSOLE = 2, AT_ONCE = 8, TO_ERRORS = 32 };
struct {
    const char *name;
    int options, facility, mask, fd, open;
} __lasm_syslog = { 0, 0, 1 << 3, 255, -1 };

NOINLINE void __lasm_syslog_connect(void)
{
    static const struct {
        unsigned short family;
        char path[14];
    } at = { 1, "/dev/log" };
    // SOCK_DGRAM, and SOCK_STREAM where the log is one, both with SOCK_CLOEXEC.
    for (int kind = 2; kind && !__lasm_syslog.open; kind--) {
        if (__lasm_syslog.fd < 0)
            __lasm_syslog.fd = socket(1, kind | 0x80000, 0);
        if (__lasm_syslog.fd < 0)
            return;
        __lasm_syslog.open = !connect(__lasm_syslog.fd, &at, sizeof at) ? kind : 0;
        if (!__lasm_syslog.open) {
            close(__lasm_syslog.fd);
            __lasm_syslog.fd = -1;
        }
    }
}
void closelog(void)
{
    if (__lasm_syslog.fd >= 0)
        close(__lasm_syslog.fd);
    __lasm_syslog.fd = -1;
    __lasm_syslog.open = 0;
    __lasm_syslog.name = 0;
}
void openlog(const char *name, int options, int facility)
{
    if (name)
        __lasm_syslog.name = name;
    __lasm_syslog.options = options;
    if (!(facility & ~0x3F8))
        __lasm_syslog.facility = facility;
    int error = __lasm_errno;
    if (options & AT_ONCE)
        __lasm_syslog_connect();
    __lasm_errno = error;
}
int setlogmask(int mask)
{
    int old = __lasm_syslog.mask;
    if (mask)
        __lasm_syslog.mask = mask;
    return old;
}
void vsyslog(int level, const char *format, va_list args)
{
    static const char months[] = "JanFebMarAprMayJunJulAugSepOctNovDec";
    if (!(__lasm_syslog.mask >> (level & 7) & 1))
        return;
    level &= 0x3FF;
    if (!(level & 0x3F8))
        level |= __lasm_syslog.facility;
    int error = __lasm_errno;
    __attribute__((aligned(8))) char now[16];
    clock_gettime(0, now);
    date t;
    long seconds = *(long *)now;
#if __riscv_xlen == 32
    i64 wide = seconds;
    localtime_r((void *)&wide, &t);
#else
    localtime_r(&seconds, &t);
#endif
    char small[512], *text = small;
    int n = snprintf(small, sizeof small, "<%d>%.3s %2d %02d:%02d:%02d ", level, months + 3 * t.month, t.day, t.hour, t.minute, t.second);
    int start = n;
    const char *name = __lasm_syslog.name ? __lasm_syslog.name : program_invocation_short_name;
    n += snprintf(small + n, 256, __lasm_syslog.options & WITH_NUMBER ? "%s[%d]: " : "%s: ", name, getpid());
    va_list again;
    __builtin_va_copy(again, args);
    __lasm_errno = error;
    int more = vsnprintf(small + n, sizeof small - n, format, args), head = n;
    if (more >= (int)sizeof small - n && (text = malloc(n + more + 2))) {
        __builtin_memcpy(text, small, n);
        __lasm_errno = error;
        vsnprintf(text + n, more + 1, format, again);
        n += more;
    } else {
        text = text ? text : small;
        n += more < 0 ? 0 : more >= (int)sizeof small - n ? sizeof small - n - 1 : more;
    }
    __builtin_va_end(again);
    int ends = n > head && text[n - 1] == '\n';
    if (__lasm_syslog.options & TO_ERRORS) {
        write(2, text + start, n - start);
        if (!ends)
            write(2, "\n", 1);
    }
    // One try more, since the log may have been started again. MSG_NOSIGNAL.
    int sent = 0;
    for (int i = 0; i < 2 && !sent; i++) {
        if (!__lasm_syslog.open)
            __lasm_syslog_connect();
        if (!__lasm_syslog.open)
            break;
        // Over a stream the 0 after the text is what ends it.
        sent = send(__lasm_syslog.fd, text, n + (__lasm_syslog.open == 1), 0x4000) >= 0;
        if (!sent) {
            close(__lasm_syslog.fd);
            __lasm_syslog.fd = -1;
            __lasm_syslog.open = 0;
        }
    }
    int fd;
    if (!sent && __lasm_syslog.options & TO_CONSOLE && (fd = __lasm_openat(-100, "/dev/console", 1, 0)) >= 0) {
        write(fd, text + start, n - start);
        write(fd, "\r\n", 2);
        close(fd);
    }
    if (text != small)
        free(text);
    __lasm_errno = error;
}
void syslog(int level, const char *format, ...)
{
    va_list args;
    __builtin_va_start(args, format);
    vsyslog(level, format, args);
    __builtin_va_end(args);
}
void __vsyslog_chk(int level, int flag, const char *format, va_list args) { vsyslog(level, format, args); }
void __syslog_chk(int level, int flag, const char *format, ...)
{
    va_list args;
    __builtin_va_start(args, format);
    vsyslog(level, format, args);
    __builtin_va_end(args);
}
