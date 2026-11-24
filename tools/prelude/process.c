#include "base.h"

// There is one process and no shell, so these answer as glibc does on a system without /bin/sh.
extern int __lasm_errno;
int access(const char *path, int wanted);
int fclose(void *file);
void *opendir(const char *path);
int closedir(void *folder);
char *getenv(const char *name);
size_t strlen(const char *s);
void *memcpy(void *to, const void *from, size_t n);

enum { ENOENT = 2, ENOEXEC = 8, ECHILD = 10, EACCES = 13, EINVAL = 22, ENAMETOOLONG = 36, ENOSYS = 38 };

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
// The shell's status for a command it can't find, 127.
int system(const char *command)
{
    failed(ENOENT);
    return command ? 127 << 8 : 0;
}

int fork(void) { return failed(ENOSYS); }
int vfork(void) { return failed(ENOSYS); }
int wait(int *status) { return failed(ECHILD); }
int waitpid(int id, int *status, int options) { return failed(ECHILD); }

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

// Tries each folder of PATH. A file that isn't a program is a script, for `shell` to run.
__attribute__((noinline)) int __lasm_search(const char *name, int shell)
{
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
