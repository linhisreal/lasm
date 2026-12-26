#include "base.h"

extern __thread int __lasm_errno;
extern char *__lasm_no_variables[];
int fcntl(int fd, int command, ...);
int isatty(int fd);
char *strcpy(char *to, const char *from);
int strcmp(const char *a, const char *b);
size_t strlen(const char *s);
void *memset(void *to, int c, size_t n);
struct moment;
int clock_gettime(int which, struct moment *to);
int __lasm_processors(void);

enum { ESRCH = 3, ENOENT = 2, EPERM = 1, EFAULT = 14, EINVAL = 22, ENOTTY = 25, ENOSYS = 38, ENAMETOOLONG = 36 };
// Who files belong to.
enum { USER = 1000 };

INLINE int failed(int code)
{
    __lasm_errno = code;
    return -1;
}

int getuid(void) { return USER; }
int geteuid(void) { return USER; }
int getgid(void) { return USER; }
int getegid(void) { return USER; }
int getresuid(int *a, int *b, int *c) { return *a = *b = *c = USER, 0; }
int getresgid(int *a, int *b, int *c) { return *a = *b = *c = USER, 0; }
int setuid(int id) { return id == USER ? 0 : failed(EPERM); }
int seteuid(int id) { return setuid(id); }
int setgid(int id) { return setuid(id); }
int setegid(int id) { return setuid(id); }
int setreuid(int a, int b) { return a != -1 && setuid(a) || b != -1 && setuid(b) ? -1 : 0; }
int setregid(int a, int b) { return setreuid(a, b); }
int getgroups(int n, int *to)
{
    if (n > 0)
        *to = USER;
    return n < 0 ? failed(EINVAL) : 1;
}
int access(const char *path, int wanted);
int chown(const char *path, int user, int group) { return access(path, 0) ? -1 : setreuid(user, group); }
int lchown(const char *path, int user, int group) { return chown(path, user, group); }
int fchown(int fd, int user, int group) { return fcntl(fd, 1) < 0 ? -1 : setreuid(user, group); }

typedef struct {
    char *name, *password;
    int user, group;
    char *about, *home, *shell;
} person;
typedef struct {
    char *name, *password;
    int group;
    char **members;
} people;
person __lasm_person = { "user", "x", USER, USER, "", "/", "/bin/sh" };
people __lasm_people = { "user", "x", USER, __lasm_no_variables };
person *getpwuid(int id) { return id == USER ? &__lasm_person : 0; }
person *getpwnam(const char *name) { return strcmp(name, "user") ? 0 : &__lasm_person; }
people *getgrgid(int id) { return id == USER ? &__lasm_people : 0; }
people *getgrnam(const char *name) { return strcmp(name, "user") ? 0 : &__lasm_people; }
int getpwuid_r(int id, person *to, char *room, size_t size, person **found)
{
    if (*found = id == USER ? to : 0)
        *to = __lasm_person;
    return 0;
}
int getpwnam_r(const char *name, person *to, char *room, size_t size, person **found)
{
    return getpwuid_r(strcmp(name, "user") ? -1 : USER, to, room, size, found);
}
int getgrgid_r(int id, people *to, char *room, size_t size, people **found)
{
    if (*found = id == USER ? to : 0)
        *to = __lasm_people;
    return 0;
}
int getgrnam_r(const char *name, people *to, char *room, size_t size, people **found)
{
    return getgrgid_r(strcmp(name, "user") ? -1 : USER, to, room, size, found);
}
char *getlogin(void) { return __lasm_person.name; }
int getlogin_r(char *to, size_t size) { return size < 5 ? 34 : (strcpy(to, "user"), 0); }

typedef struct {
    char system[65], host[65], release[65], version[65], machine[65], domain[65];
} names;
#if defined(__x86_64__)
#define MACHINE "x86_64"
#elif defined(__aarch64__)
#define MACHINE "aarch64"
#elif defined(__arm__)
#define MACHINE "armv7l"
#else
#define MACHINE "riscv32"
#endif
const char __lasm_host[] = "roblox";
int uname(names *to)
{
    memset(to, 0, sizeof *to);
    strcpy(to->system, "Linux");
    strcpy(to->host, __lasm_host);
    strcpy(to->release, "6.8.0");
    strcpy(to->version, "#1 lasm");
    strcpy(to->machine, MACHINE);
    strcpy(to->domain, "(none)");
    return 0;
}
int gethostname(char *to, size_t size)
{
    size_t n = sizeof __lasm_host;
    for (size_t i = 0; i < n && i < size; i++)
        to[i] = __lasm_host[i];
    return size < n ? failed(ENAMETOOLONG) : 0;
}
_Noreturn void __chk_fail(void);
int __gethostname_chk(char *to, size_t size, size_t room)
{
    if (size > room)
        __chk_fail();
    return gethostname(to, size);
}
int get_nprocs(void) { return __lasm_processors(); }
int get_nprocs_conf(void) { return __lasm_processors(); }

int fsync(int fd)
{
    // Writes are never held back, so a file is as safe as it gets.
    return fcntl(fd, 1) < 0 ? -1 : 0;
}
int fdatasync(int fd) { return fsync(fd); }
int syncfs(int fd) { return fsync(fd); }
void sync(void) {}
int flock(int fd, int what) { return fsync(fd); }
int lockf(int fd, int what, long size) { return fsync(fd); }
int lockf64(int fd, int what, i64 size) { return fsync(fd); }

enum { STACK = 3, FILES = 7, KINDS = 16 };
typedef struct {
    unsigned long now, most;
} limit;
typedef struct {
    u64 now, most;
} limit64;
int getrlimit64(int which, limit64 *to)
{
    if ((unsigned)which >= KINDS)
        return failed(EINVAL);
    // The rest of the 1 MiB or more that a program has.
    u64 n = which == FILES ? 1024 : which == STACK ? (uptr)__builtin_frame_address(0) | 0xFFFF : ~0ULL;
    *to = (limit64) { n, n };
    return 0;
}
int getrlimit(int which, limit *to)
{
    limit64 full;
    if (getrlimit64(which, &full))
        return -1;
    *to = (limit) { full.now, full.most };
    return 0;
}
int setrlimit(int which, const limit *from) { return (unsigned)which < KINDS ? 0 : failed(EINVAL); }
int setrlimit64(int which, const limit64 *from) { return (unsigned)which < KINDS ? 0 : failed(EINVAL); }

#if __SIZEOF_POINTER__ == 8 || defined(__arm__)
typedef long seconds;
#else
typedef i64 seconds;
#endif
typedef struct moment {
    seconds sec;
    long part;
} moment;
typedef struct {
    moment user, system;
    long rest[14];
} usage;
int getrusage(int who, usage *to)
{
    // Of the process, of the thread, and what its children used, which has a clock only here.
    moment spent;
    if (who < -1 || who > 1)
        return failed(EINVAL);
    clock_gettime(who < 0 ? 0x4C53 : who ? 3 : 2, &spent);
    memset(to, 0, sizeof *to);
    to->user = (moment) { spent.sec, spent.part / 1000 };
    // The most memory it had, in KiB: all there is.
    to->rest[0] = ((uptr)__builtin_frame_address(0) | 0xFFFF) / 1024 + 1;
    return 0;
}
long times(long *to)
{
    // In hundredths of a second.
    moment now;
    if (to) {
        for (int i = 0; i < 2; i++) {
            clock_gettime(i ? 0x4C53 : 2, &now);
            to[2 * i] = now.sec * 100 + now.part / 10000000;
        }
        to[1] = to[3] = 0;
    }
    clock_gettime(1, &now);
    return now.sec * 100 + now.part / 10000000;
}
int clock_getres(int which, moment *to)
{
    if (which < 0 || which > 11)
        return failed(EINVAL);
    if (to)
        *to = (moment) { 0, 1000 };
    return 0;
}
#ifdef __arm__
typedef struct {
    i64 sec;
    i64 part;
} moment64;
int __clock_getres64(int which, moment64 *to)
{
    moment t;
    if (clock_getres(which, &t))
        return -1;
    if (to)
        *to = (moment64) { t.sec, t.part };
    return 0;
}
int __getrusage64(int who, struct { moment64 user, system; i64 rest[14]; } *to)
{
    usage u;
    if (getrusage(who, &u))
        return -1;
    memset(to, 0, sizeof *to);
    to->user = (moment64) { u.user.sec, u.user.part };
    to->rest[0] = u.rest[0];
    return 0;
}
#endif
int nice(int by) { return 0; }
int getpriority(int what, int who) { return 0; }
int setpriority(int what, int who, int to) { return 0; }
int getpgrp(void) { return __lasm_process; }
int getpgid(int id) { return id ? id : __lasm_process; }
int getsid(int id) { return id ? id : __lasm_process; }
int setpgid(int id, int group) { return 0; }
int setsid(void) { return __lasm_process; }

int tcgetattr(int fd, void *to)
{
    // Nothing that `isatty` says yes to has settings.
    return fcntl(fd, 1) < 0 ? -1 : failed(ENOTTY);
}
int tcsetattr(int fd, int when, const void *from) { return tcgetattr(fd, 0); }
int ioctl(int fd, unsigned long what, ...) { return tcgetattr(fd, 0); }
char *ttyname(int fd) { return isatty(fd) ? "/dev/tty" : 0; }
int ttyname_r(int fd, char *to, size_t size) { return !isatty(fd) ? ENOTTY : size < 9 ? 34 : (strcpy(to, "/dev/tty"), 0); }
char *ctermid(char *to) { return to ? strcpy(to, "/dev/tty") : "/dev/tty"; }

int madvise(void *at, size_t size, int what)
{
    if ((uptr)at % 4096)
        return failed(EINVAL);
    // MADV_DONTNEED
    if (what == 4)
        memset(at, 0, size);
    return 0;
}
int posix_madvise(void *at, size_t size, int what) { return 0; }
int posix_fadvise(int fd, long from, long size, int what) { return 0; }
int posix_fadvise64(int fd, i64 from, i64 size, int what) { return 0; }
int msync(void *at, size_t size, int flags) { return (uptr)at % 4096 ? failed(EINVAL) : 0; }
int mlock(const void *at, size_t size) { return 0; }
int munlock(const void *at, size_t size) { return 0; }

void *sbrk(long by)
{
    char *end = (char *)call(SYS_BRK, 0, 0, 0);
    if (by && (char *)call(SYS_BRK, (long)(end + by), 0, 0) != end + by) {
        __lasm_errno = 12;
        return (void *)-1;
    }
    return end;
}
int brk(void *to) { return (void *)call(SYS_BRK, (long)to, 0, 0) == to ? 0 : failed(12); }

// AT_HWCAP and AT_HWCAP2 as Linux gives them, for what lasm runs.
#if defined(__aarch64__)
enum { CAN = 0x1FB, CAN_TOO = 0 };
#elif defined(__arm__)
// Halves, Thumb, VFP, the DSP instructions, NEON, VFPv3 and VFPv4, and division.
enum { CAN = 0x7F0D6, CAN_TOO = 0x1F };
#elif defined(__riscv)
enum { CAN = 1 << 8 | 1 << 12 | 1 | 1 << 5 | 1 << 3 | 1 << 2, CAN_TOO = 0 };
#else
enum { CAN = 0x07888111, CAN_TOO = 0 };
#endif
unsigned long getauxval(unsigned long what)
{
    switch (what) {
    case 6: // AT_PAGESZ
        return 4096;
    case 11: // AT_UID, AT_EUID, AT_GID, AT_EGID
    case 12:
    case 13:
    case 14:
        return USER;
    case 15: // AT_PLATFORM
        return (unsigned long)MACHINE;
    case 16:
        return CAN;
    case 17: // AT_CLKTCK
        return 100;
    case 23: // AT_SECURE
        return 0;
    case 26:
        return CAN_TOO;
    }
    __lasm_errno = ENOENT;
    return 0;
}
u32 htonl(u32 n) { return __builtin_bswap32(n); }
u32 ntohl(u32 n) { return __builtin_bswap32(n); }
unsigned short htons(unsigned short n) { return __builtin_bswap16(n); }
unsigned short ntohs(unsigned short n) { return __builtin_bswap16(n); }
