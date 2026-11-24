#include "libc.h"

// Running commands where there is no shell: this runs in an empty root folder.
typedef struct file FILE;
extern char **environ;
int *__errno_location(void);
FILE *fopen(const char *, const char *);
int fputs(const char *, FILE *);
int fflush(FILE *);
FILE *popen(const char *, const char *);
int pclose(FILE *);
int system(const char *);
int wait(int *);
int waitpid(int, int *, int);
int execv(const char *, char *const *);
int execvp(const char *, char *const *);
int execl(const char *, const char *, ...);
int execlp(const char *, const char *, ...);
int execle(const char *, const char *, ...);
int posix_spawn(int *, const char *, const void *, const void *, char *const *, char *const *);
int posix_spawnp(int *, const char *, const void *, const void *, char *const *, char *const *);
int setenv(const char *, const char *, int);
int mkdir(const char *, unsigned);
int chmod(const char *, unsigned);
int fork(void);
#define errno (*__errno_location())

static void write_file(const char *path, unsigned mode)
{
    FILE *file = fopen(path, "w");
    fputs("a script\n", file);
    printf("pclose %d\n", pclose(file));
    chmod(path, mode);
}

#define SHOW(call)                                                                                 \
    do {                                                                                           \
        errno = 0;                                                                                 \
        int result = (call);                                                                       \
        printf("%s = %d, errno %d\n", #call, result, errno);                                       \
        fflush(0);                                                                                 \
    } while (0)

int main(void)
{
    char *words[] = { "x", 0 };
    int status = 5, id = 7;
    SHOW(popen("ls", "r") != 0);
    SHOW(popen("ls", "w") != 0);
    SHOW(popen("ls", "re") != 0);
    SHOW(popen("ls", "rw") != 0);
    SHOW(popen("ls", "") != 0);
    SHOW(popen("ls", "x") != 0);
    SHOW(system("ls"));
    SHOW(system(0));
    SHOW(wait(&status));
    SHOW(waitpid(-1, &status, 1));
    SHOW(waitpid(1, 0, 0));
    mkdir("bin", 0755);
    write_file("bin/script", 0755);
    write_file("bin/text", 0644);
    SHOW(execv("/bin/x", words));
    SHOW(execv("/bin/text", words));
    SHOW(execv("/bin/script", words));
    SHOW(execv("/bin", words));
    SHOW(execv("/bin/text/x", words));
    SHOW(execl("/bin/x", "x", (char *)0));
    SHOW(execle("/bin/script", "x", (char *)0, environ));
    SHOW(execvp("x", words));
    SHOW(execvp("text", words));
    SHOW(execvp("", words));
    SHOW(execvp("bin/text", words));
    SHOW(execvp("bin/script", words));
    SHOW(execvp("script", words));
    SHOW(execlp("./x", "x", (char *)0));
    SHOW(posix_spawn(&id, "/bin/x", 0, 0, words, environ));
    SHOW(posix_spawn(&id, "/bin/script", 0, 0, words, environ));
    SHOW(posix_spawnp(&id, "x", 0, 0, words, environ));
    SHOW(posix_spawnp(&id, "script", 0, 0, words, environ));
    setenv("PATH", "/none::bin/", 1);
    SHOW(execvp("text", words));
    SHOW(execvp("script", words));
    setenv("PATH", "", 1);
    SHOW(execvp("text", words));
    printf("%d %d\n", status, id);
#ifndef NATIVE
    SHOW(fork());
#else
    printf("fork() = -1, errno 38\n");
#endif
    return 0;
}
