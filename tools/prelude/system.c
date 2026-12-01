#include "base.h"

extern __thread int __lasm_errno;

#if __SIZEOF_POINTER__ == 4 && !defined(__arm__)
typedef i64 offset;
#else
typedef long offset;
#endif
enum { EINVAL = 22, PAGE = 4096 };
// A 32-bit system takes the place in a file as a number of pages.
enum { UNIT = sizeof(long) == 4 ? PAGE : 1 };

INLINE long checked(long r)
{
    if ((unsigned long)r > -4096UL) {
        __lasm_errno = -r;
        return -1;
    }
    return r;
}

void *mmap64(void *at, size_t size, int rights, int flags, int fd, i64 from)
{
    if (from & (PAGE - 1))
        return (void *)checked(-EINVAL);
    return (void *)checked(call6(SYS_MMAP, (long)at, size, rights, flags, fd, from / UNIT));
}
void *mmap(void *at, size_t size, int rights, int flags, int fd, offset from)
{
    if (from & (PAGE - 1))
        return (void *)checked(-EINVAL);
    return (void *)checked(call6(SYS_MMAP, (long)at, size, rights, flags, fd, from / UNIT));
}
int munmap(void *at, size_t size) { return checked(call(SYS_MUNMAP, (long)at, size, 0)); }
int mprotect(void *at, size_t size, int rights)
{
    return checked(call(SYS_MPROTECT, (long)at, size, rights));
}
void *mremap(void *at, size_t size, size_t wanted, int flags, ...)
{
    va_list args;
    __builtin_va_start(args, flags);
    long to = flags & 2 ? __builtin_va_arg(args, long) : 0;
    __builtin_va_end(args);
    return (void *)checked(call5(SYS_MREMAP, (long)at, size, wanted, flags, to));
}

int __lasm_processors(void);
int getpagesize(void) { return PAGE; }

long sysconf(int name)
{
    // An option this system has not got is -1, which is no error.
    switch (name) {
    case 0: // _SC_ARG_MAX
        return 2097152;
    case 2: // _SC_CLK_TCK
        return 100;
    case 3: // _SC_NGROUPS_MAX
        return 65536;
    case 4: // _SC_OPEN_MAX
        return 1024;
    case 5: // _SC_STREAM_MAX
        return 16;
    case 16: // _SC_MAPPED_FILES
    case 19: // _SC_MEMORY_PROTECTION
    case 29: // _SC_VERSION
    case 46: // _SC_2_VERSION
    case 149: // _SC_MONOTONIC_CLOCK
        return 200809;
    case 30: // _SC_PAGESIZE
        return PAGE;
    case 36: // _SC_BC_BASE_MAX, _SC_BC_DIM_MAX, _SC_BC_SCALE_MAX, _SC_BC_STRING_MAX
    case 38:
        return 99;
    case 37:
    case 43: // _SC_LINE_MAX
        return 2048;
    case 39:
        return 1000;
    case 40: // _SC_COLL_WEIGHTS_MAX
        return 255;
    case 42: // _SC_EXPR_NEST_MAX
        return 32;
    case 44: // _SC_RE_DUP_MAX
        return 32767;
    case 60: // _SC_IOV_MAX
        return 1024;
    case 69: // _SC_GETGR_R_SIZE_MAX, _SC_GETPW_R_SIZE_MAX
    case 70:
        return 1024;
    case 71: // _SC_LOGIN_NAME_MAX
        return 256;
    case 72: // _SC_TTY_NAME_MAX
        return 32;
    case 83: // _SC_NPROCESSORS_CONF, _SC_NPROCESSORS_ONLN
    case 84:
        return __lasm_processors();
    case 85: // _SC_PHYS_PAGES
    case 86: // _SC_AVPHYS_PAGES
        // The stack starts at the top of memory, and memory comes in 64 KiB.
        return ((uptr)&name | 0xFFFF) / PAGE + 1;
    case 87: // _SC_ATEXIT_MAX
        return 2147483647;
    case 101: // _SC_CHAR_BIT
        return 8;
    case 180: // _SC_HOST_NAME_MAX
        return 64;
    }
    if (name < 0 || name > 250)
        __lasm_errno = EINVAL;
    return -1;
}
