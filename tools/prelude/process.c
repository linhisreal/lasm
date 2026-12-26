#include "stream.h"

extern __thread int __lasm_errno;
int access(const char *path, int wanted);
int open(const char *path, int flags, ...);
int close(int fd);
int dup2(int from, int to);
int chdir(const char *path);
int fchdir(int fd);
int fcntl(int fd, int command, ...);
void *fdopen(int fd, const char *mode);
int sigaction(int signal, const void *new, void *old);
int sigprocmask(int how, const void *new, void *old);
void *realloc(void *p, size_t n);
void free(void *p);
char *strdup(const char *s);
void *memset(void *d, int c, size_t n);
_Noreturn void _exit(int code);
extern char **environ;
extern __thread u64 __lasm_mask, __lasm_held;
extern u64 __lasm_pending;
char *getenv(const char *name);
size_t strlen(const char *s);
int _setjmp(void *at) __attribute__((returns_twice));
_Noreturn void longjmp(void *at, int value);
extern int __lasm_parent;
extern void (*__lasm_on_broken)(void);
void __lasm_send_broken(void);
void *memcpy(void *to, const void *from, size_t n);

enum { ENOENT = 2, EINTR = 4, ENOEXEC = 8, EBADF = 9, ECHILD = 10, ENOMEM = 12, EACCES = 13, EINVAL = 22, ENAMETOOLONG = 36 };
enum { SYS_PROCESS = 0xFF8, FORK = 0, EXECUTE = 2, SHUTS = 0x80000 };
#if defined(__x86_64__)
enum { SYS_WAIT = 61, SYS_PIPE2 = 293 };
#elif defined(__arm__)
enum { SYS_WAIT = 114, SYS_PIPE2 = 359 };
#else
enum { SYS_WAIT = 260, SYS_PIPE2 = 59 };
#endif

INLINE long failed(int code)
{
    __lasm_errno = code;
    return -1;
}

INLINE int answered(long n) { return n < 0 ? failed(-n) : n; }

// What `pthread_atfork` was given, the last first, and what is left to do if there are threads.
typedef struct forking {
    struct forking *next, *before;
    void (*prepare)(void), (*parent)(void), (*child)(void);
} forking;
forking *__lasm_forking, *__lasm_first_forking;
void (*__lasm_on_child)(void);
void *malloc(size_t n);
int pthread_atfork(void (*prepare)(void), void (*parent)(void), void (*child)(void))
{
    forking *h = malloc(sizeof *h);
    if (!h)
        return ENOMEM;
    *h = (forking){ __lasm_forking, 0, prepare, parent, child };
    if (__lasm_forking)
        __lasm_forking->before = h;
    else
        __lasm_first_forking = h;
    __lasm_forking = h;
    return 0;
}
int __register_atfork(void (*prepare)(void), void (*parent)(void), void (*child)(void), void *library)
{
    return pthread_atfork(prepare, parent, child);
}

NOINLINE void __lasm_begun(void *at, int id) { longjmp(at, id); }
NOINLINE int __lasm_fork(int hooks)
{
    // The child has a copy of the memory, so it can go on from the registers kept here.
    char kept[512] __attribute__((aligned(16))), stack[1024] __attribute__((aligned(16)));
    for (forking *h = hooks ? __lasm_forking : 0; h; h = h->next)
        if (h->prepare)
            h->prepare();
    int id = _setjmp(kept);
    if (!id) {
        long made = call6(SYS_PROCESS, FORK, (long)__lasm_begun, (long)kept, (long)(stack + sizeof stack), 0, 0);
        for (forking *h = hooks ? __lasm_first_forking : 0; h; h = h->before)
            if (h->parent)
                h->parent();
        return answered(made);
    }
    __lasm_parent = __lasm_process;
    __lasm_process = id;
    // What was kept out was for the parent.
    __lasm_pending = __lasm_held = 0;
    if (__lasm_on_child)
        __lasm_on_child();
    for (forking *h = hooks ? __lasm_first_forking : 0; h; h = h->before)
        if (h->child)
            h->child();
    return 0;
}
int fork(void) { return __lasm_fork(1); }
int vfork(void) { return fork(); }
#if defined(__x86_64__)
enum { SYS_CONTROL = 157 };
#elif defined(__arm__)
enum { SYS_CONTROL = 172 };
#else
enum { SYS_CONTROL = 167 };
#endif
int prctl(int option, long a, long b, long c, long d)
{
    return answered(call6(SYS_CONTROL, option, a, b, c, d, 0));
}
int wait4(int id, int *status, int options, void *used)
{
    return answered(call6(SYS_WAIT, id, (long)status, options, (long)used, 0, 0));
}
#if defined(__arm__)
int __wait4_time64(int id, int *status, int options, void *used)
{
    // With 64-bit times the structure is longer.
    int done = wait4(id, status, options, 0);
    if (done > 0 && used)
        memset(used, 0, 88);
    return done;
}
int __wait3_time64(int *status, int options, void *used) { return __wait4_time64(-1, status, options, used); }
#endif
int waitpid(int id, int *status, int options) { return wait4(id, status, options, 0); }
int wait(int *status) { return wait4(-1, status, 0, 0); }
int wait3(int *status, int options, void *used) { return wait4(-1, status, options, used); }

int pipe2(int *ends, int flags)
{
    __lasm_on_broken = __lasm_send_broken;
    return answered(call(SYS_PIPE2, (long)ends, flags, 0));
}
int pipe(int *ends) { return pipe2(ends, 0); }

int execve(const char *path, char *const *arguments, char *const *variables)
{
    return failed(-call6(SYS_PROCESS, EXECUTE, (long)path, (long)arguments, (long)variables, (long)&__lasm_mask, 0));
}
int execv(const char *path, char *const *arguments) { return execve(path, arguments, environ); }

NOINLINE int __lasm_search(const char *name, char *const *arguments, char *const *variables, int shell)
{
    char path[4096];
    size_t length = strlen(name);
    if (!length)
        return failed(ENOENT);
    int named = 0, refused = 0;
    for (const char *at = name; *at; at++)
        named |= *at == '/';
    const char *folder = named ? "" : getenv("PATH");
    if (!folder)
        folder = "/bin:/usr/bin";
    for (;; folder++) {
        size_t n = 0;
        for (; *folder && *folder != ':'; folder++)
            if (n < sizeof path)
                path[n++] = *folder;
        if (n + length + 2 > sizeof path)
            return failed(ENAMETOOLONG);
        if (n)
            path[n++] = '/';
        memcpy(path + n, name, length + 1);
        execve(path, arguments, variables);
        if (__lasm_errno == ENOEXEC && shell) {
            // A file that isn't a program is a script.
            int count = 0;
            while (arguments[count])
                count++;
            char *list[count + 3];
            list[0] = "/bin/sh";
            list[1] = path;
            for (int i = 1; i <= count; i++)
                list[i + 1] = arguments[i];
            list[count + 1] = list[count + 2] = 0;
            return execve(list[0], list, variables);
        }
        if (__lasm_errno == ENOEXEC || named)
            return -1;
        refused |= __lasm_errno == EACCES;
        if (!*folder)
            return failed(refused ? EACCES : ENOENT);
    }
}
int execvpe(const char *name, char *const *arguments, char *const *variables)
{
    return __lasm_search(name, arguments, variables, 1);
}
int execvp(const char *name, char *const *arguments) { return execvpe(name, arguments, environ); }

#define LISTS(name, run, variables)                        \
    int name(const char *path, const char *first, ...)     \
    {                                                      \
        int count = 1;                                     \
        va_list args;                                      \
        __builtin_va_start(args, first);                   \
        while (first && __builtin_va_arg(args, char *))    \
            count++;                                       \
        __builtin_va_end(args);                            \
        char *list[count + 1];                             \
        __builtin_va_start(args, first);                   \
        list[0] = (char *)first;                           \
        for (int i = 1; first && i <= count; i++)          \
            list[i] = __builtin_va_arg(args, char *);      \
        list[count] = 0;                                   \
        char *const *with = variables;                     \
        __builtin_va_end(args);                            \
        return run(path, list, with);                      \
    }
LISTS(execl, execve, environ)
LISTS(execlp, execvpe, environ)
LISTS(execle, execve, __builtin_va_arg(args, char **))

// What a child does before it runs its program.
enum { CLOSE, COPY, OPEN, ENTER, ENTER_OPEN, CLOSE_FROM };
typedef struct {
    int kind, fd, other, flags;
    unsigned mode;
    char *path;
} act;
typedef struct {
    int room, used;
    act *all;
    int rest[16];
} acts;
typedef struct {
    short flags;
    int group;
    u32 defaults[32], mask[32];
    int priority, policy;
    int rest[16];
} settings;
enum { SET_DEFAULTS = 4, SET_MASK = 8, ALL_SETTINGS = 0xFF };

int posix_spawn_file_actions_init(acts *a)
{
    memset(a, 0, sizeof *a);
    return 0;
}
int posix_spawn_file_actions_destroy(acts *a)
{
    for (int i = 0; i < a->used; i++)
        free(a->all[i].path);
    free(a->all);
    return 0;
}
NOINLINE int __lasm_add_act(acts *a, int kind, int fd, int other, const char *path, int flags, unsigned mode)
{
    if (fd < 0 || other < 0)
        return EBADF;
    if (a->used == a->room) {
        act *more = realloc(a->all, (a->room + 8) * sizeof *more);
        if (!more)
            return ENOMEM;
        a->all = more;
        a->room += 8;
    }
    char *copy = path ? strdup(path) : 0;
    if (path && !copy)
        return ENOMEM;
    a->all[a->used++] = (act){ kind, fd, other, flags, mode, copy };
    return 0;
}
int posix_spawn_file_actions_addclose(acts *a, int fd) { return __lasm_add_act(a, CLOSE, fd, 0, 0, 0, 0); }
int posix_spawn_file_actions_adddup2(acts *a, int fd, int to) { return __lasm_add_act(a, COPY, fd, to, 0, 0, 0); }
int posix_spawn_file_actions_addopen(acts *a, int fd, const char *path, int flags, unsigned mode)
{
    return __lasm_add_act(a, OPEN, fd, 0, path, flags, mode);
}
int posix_spawn_file_actions_addchdir_np(acts *a, const char *path)
{
    return __lasm_add_act(a, ENTER, 0, 0, path, 0, 0);
}
int posix_spawn_file_actions_addfchdir_np(acts *a, int fd) { return __lasm_add_act(a, ENTER_OPEN, fd, 0, 0, 0, 0); }
int posix_spawn_file_actions_addclosefrom_np(acts *a, int fd)
{
    return __lasm_add_act(a, CLOSE_FROM, fd, 0, 0, 0, 0);
}

int posix_spawnattr_init(settings *s)
{
    memset(s, 0, sizeof *s);
    return 0;
}
int posix_spawnattr_destroy(settings *s) { return 0; }
int posix_spawnattr_setflags(settings *s, short flags)
{
    if (flags & ~ALL_SETTINGS)
        return EINVAL;
    s->flags = flags;
    return 0;
}
#define SETTING(name, type, put, get)                                      \
    int posix_spawnattr_set##name(settings *s, type value) { put; return 0; } \
    int posix_spawnattr_get##name(const settings *s, type *value) { get; return 0; }
int posix_spawnattr_getflags(const settings *s, short *flags)
{
    *flags = s->flags;
    return 0;
}
SETTING(pgroup, int, s->group = value, *value = s->group)
SETTING(schedpolicy, int, s->policy = value, *value = s->policy)
int posix_spawnattr_setschedparam(settings *s, const int *value) { return s->priority = *value, 0; }
int posix_spawnattr_getschedparam(const settings *s, int *value) { return *value = s->priority, 0; }
int posix_spawnattr_setsigmask(settings *s, const void *from) { return memcpy(s->mask, from, sizeof s->mask), 0; }
int posix_spawnattr_getsigmask(const settings *s, void *to) { return memcpy(to, s->mask, sizeof s->mask), 0; }
int posix_spawnattr_setsigdefault(settings *s, const void *from)
{
    return memcpy(s->defaults, from, sizeof s->defaults), 0;
}
int posix_spawnattr_getsigdefault(const settings *s, void *to)
{
    return memcpy(to, s->defaults, sizeof s->defaults), 0;
}

INLINE int changed(const acts *a, int *report)
{
    for (int i = 0; i < a->used; i++) {
        const act *now = &a->all[i];
        int to = now->kind == COPY ? now->other : now->fd;
        // The pipe that carries the error moves out of the way.
        if ((now->kind == COPY || now->kind == OPEN) && to == *report)
            *report = fcntl(*report, 1030, to + 1);
        switch (now->kind) {
        case CLOSE:
            if (now->fd != *report)
                close(now->fd);
            break;
        case COPY:
            if (now->fd == to ? fcntl(to, 2, 0) < 0 : dup2(now->fd, to) < 0)
                return -1;
            break;
        case OPEN: {
            close(to);
            int fd = open(now->path, now->flags, now->mode);
            if (fd < 0 || (fd != to && dup2(fd, to) < 0))
                return -1;
            if (fd != to)
                close(fd);
            break;
        }
        case ENTER:
            if (chdir(now->path) < 0)
                return -1;
            break;
        case ENTER_OPEN:
            if (fchdir(now->fd) < 0)
                return -1;
            break;
        default:
            for (int fd = now->fd; fd < 1024; fd++)
                if (fd != *report)
                    close(fd);
        }
    }
    return 0;
}

INLINE int ended(int id, int *status)
{
    // Whatever signals arrive meanwhile.
    int answer;
    while (answer = waitpid(id, status, 0), answer < 0 && __lasm_errno == EINTR)
        ;
    return answer;
}

NOINLINE int __lasm_spawn(int *id, const char *name, const acts *a, const settings *s, char *const *arguments,
                          char *const *variables, int search)
{
    int ends[2], code = 0, before = __lasm_errno;
    long bad = call(SYS_PIPE2, (long)ends, SHUTS, 0);
    if (bad < 0)
        return -bad;
    int child = __lasm_fork(0);
    if (child < 0) {
        close(ends[0]);
        close(ends[1]);
        code = __lasm_errno;
        __lasm_errno = before;
        return code;
    }
    if (!child) {
        close(ends[0]);
        if (s && s->flags & SET_DEFAULTS) {
            u32 none[48] = { 0 };
            for (int signal = 1; signal <= 64; signal++)
                if (s->defaults[(signal - 1) / 32] >> ((signal - 1) % 32) & 1)
                    sigaction(signal, none, 0);
        }
        if (s && s->flags & SET_MASK)
            __lasm_mask = s->mask[0] | (u64)s->mask[1] << 32;
        if (!a || changed(a, &ends[1]) == 0) {
            if (search)
                __lasm_search(name, arguments, variables, 0);
            else
                execve(name, arguments, variables);
        }
        code = __lasm_errno;
        call(SYS_WRITE, ends[1], (long)&code, sizeof code);
        _exit(127);
    }
    close(ends[1]);
    call(SYS_READ, ends[0], (long)&code, sizeof code);
    close(ends[0]);
    if (code)
        ended(child, 0);
    else if (id)
        *id = child;
    __lasm_errno = before;
    return code;
}
int posix_spawn(int *id, const char *path, const acts *a, const settings *s, char *const *arguments,
                char *const *variables)
{
    return __lasm_spawn(id, path, a, s, arguments, variables, 0);
}
int posix_spawnp(int *id, const char *name, const acts *a, const settings *s, char *const *arguments,
                 char *const *variables)
{
    return __lasm_spawn(id, name, a, s, arguments, variables, 1);
}

int system(const char *command)
{
    if (!command)
        return access("/bin/sh", 1) == 0;
    char *list[] = { "sh", "-c", "--", (char *)command, 0 };
    int id, status = 127 << 8;
    // SIGCHLD waits until the command has ended, but the command starts without that.
    u64 before = __lasm_mask;
    settings s = { SET_MASK, .mask = { before, before >> 32 } };
    __lasm_mask |= 1 << 16;
    int code = posix_spawn(&id, "/bin/sh", 0, &s, list, environ);
    int answer = code ? 0 : ended(id, &status);
    sigprocmask(2, (u32[32]){ before, before >> 32 }, 0);
    if (code)
        return failed(code), status;
    return answer < 0 ? -1 : status;
}

// The child at the other end of each stream `popen` made.
int __lasm_popened[64];
void *popen(const char *command, const char *mode)
{
    int read = 0, write = 0, shut = 0;
    for (const char *at = mode; *at; at++) {
        read |= *at == 'r';
        write |= *at == 'w';
        shut |= *at == 'e';
        if (*at != 'r' && *at != 'w' && *at != 'e')
            read = write = 1;
    }
    if (read == write)
        return failed(EINVAL), (void *)0;
    int ends[2], id;
    __lasm_on_broken = __lasm_send_broken;
    if (answered(call(SYS_PIPE2, (long)ends, SHUTS, 0)) < 0)
        return 0;
    int own = ends[write], theirs = ends[!write];
    acts a;
    posix_spawn_file_actions_init(&a);
    int code = posix_spawn_file_actions_adddup2(&a, theirs, read);
    for (int fd = 0; !code && fd < 64; fd++)
        if (__lasm_popened[fd] && fd != read)
            code = posix_spawn_file_actions_addclose(&a, fd);
    char *list[] = { "sh", "-c", "--", (char *)command, 0 };
    if (!code)
        code = posix_spawn(&id, "/bin/sh", &a, 0, list, environ);
    posix_spawn_file_actions_destroy(&a);
    close(theirs);
    void *file = code ? 0 : fdopen(own, read ? "r" : "w");
    if (!file) {
        close(own);
        if (code)
            failed(code);
        return 0;
    }
    if (!shut)
        fcntl(own, 2, 0);
    __lasm_popened[own] = id;
    return file;
}
int pclose(void *file)
{
    int fd = fd_of(file), id = fd >= 0 && fd < 64 ? __lasm_popened[fd] : 0, status;
    if (!id)
        return close(fd);
    __lasm_popened[fd] = 0;
    close(fd);
    return ended(id, &status) < 0 ? -1 : status;
}
