#include "base.h"

// There is no shell, so these answer as glibc does on a system without /bin/sh.
extern __thread int __lasm_errno;
int access(const char *path, int wanted);
int fclose(void *file);
void *opendir(const char *path);
int closedir(void *folder);
char *getenv(const char *name);
size_t strlen(const char *s);
int _setjmp(void *at) __attribute__((returns_twice));
_Noreturn void longjmp(void *at, int value);
int raise(int signal);
extern int __lasm_parent;
extern void (*__lasm_on_broken)(void);
void *memcpy(void *to, const void *from, size_t n);

enum { ENOENT = 2, ENOEXEC = 8, ECHILD = 10, EACCES = 13, EINVAL = 22, ENAMETOOLONG = 36, SIGPIPE = 13 };
enum { SYS_PROCESS = 0xFF8, FORK = 0 };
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

void *popen(const char *command, const char *mode)
{
    int read = 0, write = 0;
    for (; *mode; mode++) {
        if (*mode == 'r')
            read = 1;
        else if (*mode == 'w')
            write = 1;
        else if (*mode != 'e')
            read = write = 1;
    }
    failed(read == write ? EINVAL : ENOENT);
    return 0;
}
int pclose(void *file) { return fclose(file); }
int system(const char *command)
{
    // The shell's status for a command it can't find, 127.
    failed(ENOENT);
    return command ? 127 << 8 : 0;
}

INLINE int answered(long n) { return n < 0 ? failed(-n) : n; }

NOINLINE void __lasm_begun(void *at, int id) { longjmp(at, id); }
NOINLINE int fork(void)
{
    // The child has a copy of the memory, so it can go on from the registers kept here.
    char kept[512] __attribute__((aligned(16))), stack[1024] __attribute__((aligned(16)));
    int id = _setjmp(kept);
    if (!id)
        return answered(call6(SYS_PROCESS, FORK, (long)__lasm_begun, (long)kept, (long)(stack + sizeof stack), 0, 0));
    __lasm_parent = __lasm_process;
    __lasm_process = id;
    return 0;
}
int vfork(void) { return fork(); }
int wait4(int id, int *status, int options, void *used)
{
    return answered(call6(SYS_WAIT, id, (long)status, options, (long)used, 0, 0));
}
int waitpid(int id, int *status, int options) { return wait4(id, status, options, 0); }
int wait(int *status) { return wait4(-1, status, 0, 0); }
int wait3(int *status, int options, void *used) { return wait4(-1, status, options, used); }

void __lasm_send_broken(void) { raise(SIGPIPE); }
int pipe2(int *ends, int flags)
{
    __lasm_on_broken = __lasm_send_broken;
    return answered(call(SYS_PIPE2, (long)ends, flags, 0));
}
int pipe(int *ends) { return pipe2(ends, 0); }

int execve(const char *path, char *const *arguments, char *const *variables)
{
    if (access(path, 1) < 0)
        return -1;
    void *folder = opendir(path);
    if (folder)
        closedir(folder);
    return failed(folder ? EACCES : ENOEXEC);
}
int execv(const char *path, char *const *arguments) { return execve(path, arguments, 0); }

__attribute__((noinline)) int __lasm_search(const char *name, int shell)
{
    // A file that isn't a program is a script, for `shell` to run.
    char path[4096];
    size_t length = strlen(name);
    if (!length)
        return failed(ENOENT);
    int named = 0;
    for (const char *at = name; *at; at++)
        named |= *at == '/';
    const char *folder = named ? "" : getenv("PATH");
    if (!folder)
        folder = "/bin:/usr/bin";
    for (int refused = 0;; folder++) {
        size_t n = 0;
        for (; *folder && *folder != ':'; folder++)
            if (n < sizeof path)
                path[n++] = *folder;
        if (n + length + 2 > sizeof path)
            return failed(ENAMETOOLONG);
        if (n)
            path[n++] = '/';
        memcpy(path + n, name, length + 1);
        execve(path, 0, 0);
        if (__lasm_errno == ENOEXEC)
            return failed(shell ? ENOENT : ENOEXEC);
        if (named)
            return -1;
        refused |= __lasm_errno == EACCES;
        if (!*folder)
            return failed(refused ? EACCES : ENOENT);
    }
}
int execvpe(const char *name, char *const *arguments, char *const *variables)
{
    return __lasm_search(name, 1);
}
int execvp(const char *name, char *const *arguments) { return __lasm_search(name, 1); }

int execl(const char *path, const char *first, ...) { return execve(path, 0, 0); }
int execlp(const char *name, const char *first, ...) { return __lasm_search(name, 1); }
int execle(const char *path, const char *first, ...) { return execve(path, 0, 0); }

int posix_spawn(int *id, const char *path, const void *actions, const void *attributes,
                char *const *arguments, char *const *variables)
{
    execve(path, arguments, variables);
    return __lasm_errno;
}
int posix_spawnp(int *id, const char *name, const void *actions, const void *attributes,
                 char *const *arguments, char *const *variables)
{
    __lasm_search(name, 0);
    return __lasm_errno;
}
