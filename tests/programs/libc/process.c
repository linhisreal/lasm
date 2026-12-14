// exit: 21
#include "libc.h"

// The program runs itself, the shell and its tools in every way there is.
typedef struct file FILE;
extern FILE *stdout;
extern char **environ;
int *__errno_location(void);
int fflush(FILE *);
FILE *popen(const char *, const char *);
int pclose(FILE *);
int system(const char *);
char *fgets(char *, int, FILE *);
int fputs(const char *, FILE *);
FILE *fopen(const char *, const char *);
int fclose(FILE *);
int fork(void);
int waitpid(int, int *, int);
int getpid(void);
_Noreturn void _exit(int);
int execv(const char *, char *const *);
int execve(const char *, char *const *, char *const *);
int execvp(const char *, char *const *);
int execl(const char *, const char *, ...);
int execlp(const char *, const char *, ...);
int execle(const char *, const char *, ...);
int posix_spawn(int *, const char *, const void *, const void *, char *const *, char *const *);
int posix_spawnp(int *, const char *, const void *, const void *, char *const *, char *const *);
int posix_spawn_file_actions_init(void *);
int posix_spawn_file_actions_destroy(void *);
int posix_spawn_file_actions_addopen(void *, int, const char *, int, unsigned);
int posix_spawn_file_actions_adddup2(void *, int, int);
int posix_spawn_file_actions_addchdir_np(void *, const char *);
int posix_spawnattr_init(void *);
int posix_spawnattr_setflags(void *, short);
int posix_spawnattr_setsigmask(void *, const void *);
int posix_spawnattr_setsigdefault(void *, const void *);
int setenv(const char *, const char *, int);
char *getenv(const char *);
int chmod(const char *, unsigned);
int mkdir(const char *, unsigned);
char *strerror(int);
int pipe(int *);
long read(int, void *, size_t);
long write(int, const void *, size_t);
int close(int);
int dup2(int, int);
int fcntl(int, int, ...);
int open(const char *, int, ...);
int sigemptyset(void *);
int sigaddset(void *, int);
int sigprocmask(int, const void *, void *);
int sigismember(const void *, int);
void (*signal(int, void (*)(int)))(int);
int raise(int);
#define errno (*__errno_location())
static void how(const char *what, int status)
{
    if ((status & 127) == 0)
        printf("%s: exit %d\n", what, status >> 8 & 255);
    else
        printf("%s: signal %d\n", what, status & 127);
    fflush(stdout);
}
static void put(const char *path, const char *text, int mode)
{
    FILE *f = fopen(path, "w");
    fputs(text, f);
    fclose(f);
    chmod(path, mode);
}
#define TRY(call)                                                                                  \
    do {                                                                                           \
        int s = 0;                                                                                 \
        fflush(0);                                                                                 \
        int id = fork();                                                                           \
        if (!id) {                                                                                 \
            call;                                                                                  \
            printf("%s failed: %s\n", #call, strerror(errno));                                     \
            fflush(0);                                                                             \
            _exit(9);                                                                              \
        }                                                                                          \
        waitpid(id, &s, 0);                                                                        \
        how(#call, s);                                                                             \
    } while (0)

static int again(int argc, char **argv)
{
    unsigned long long set[16] = {0};
    sigprocmask(0, 0, set);
    printf("again: %d args", argc);
    for (int i = 1; i < argc; i++)
        printf(" [%s]", argv[i]);
    char *x = getenv("X");
    int n = 0;
    while (environ[n])
        n++;
    printf(", X=%s, %d variables, 10 %s, 12 %s", x ? x : "none", n,
           sigismember(set, 10) ? "blocked" : "open", sigismember(set, 12) ? "blocked" : "open");
    printf(", usr1 %s, pid %s, fd 9 %s\n", signal(10, 0) == (void (*)(int))1 ? "ignored" : "usual",
           getpid() > 1 ? "ok" : "bad", fcntl(9, 1) < 0 ? "shut" : "open");
    fflush(stdout);
    if (argc > 2 && !strcmp(argv[2], "crash"))
        raise(11);
    if (argc > 2 && !strcmp(argv[2], "pipe")) {
        for (;;)
            if (write(1, "more\n", 5) < 0)
                return 77;
    }
    return argc > 2 && !strcmp(argv[2], "seven") ? 7 : 0;
}

int main(int argc, char **argv)
{
    if (argc > 1 && !strcmp(argv[1], "again"))
        return again(argc, argv);
    char line[256], *self = "/proc/self/exe", *path = "PATH=/bin:/usr/bin";
    char *words[] = {"me", "again", "seven", 0}, *none[] = {0}, *some[] = {path, "X=1", 0};
    environ = none;
    setenv("PATH", "/bin:/usr/bin", 1);
    mkdir("w", 0755);
    put("w/script", "echo script $0 $1 $#\n", 0755);
    put("w/named", "#!/bin/sh -e\necho named $0 $1; false; echo no\n", 0755);
    put("w/plain", "x\n", 0644);
    put("w/bad", "#!/none/sh\n", 0755);
    put("w/args", "#!/bin/echo one two\n", 0755);
    TRY(execv(self, words));
    TRY(execve(self, words, some));
    TRY(execve(self, words, 0));
    TRY(execl(self, "me", "again", "a b", "", "c", (char *)0));
    TRY(execle(self, "me", "again", "crash", (char *)0, some));
    TRY(execl("/bin/echo", "echo", "hello", "there", (char *)0));
    TRY(execlp("echo", "echo", "by", "path", (char *)0));
    TRY(execlp("nothing", "nothing", (char *)0));
    TRY(execl("w/script", "s", "p", (char *)0));
    TRY(execlp("w/script", "s", "p", (char *)0));
    TRY(execl("w/named", "s", "p", (char *)0));
    TRY(execl("w/args", "s", "p", "q", (char *)0));
    TRY(execl("w/bad", "s", (char *)0));
    TRY(execl("w/plain", "s", (char *)0));
    TRY(execl("w", "s", (char *)0));
    TRY(execl("w/script/x", "s", (char *)0));
    TRY(execvp("", words));
    setenv("PATH", "/none:w:/bin", 1);
    TRY(execlp("script", "s", "p", (char *)0));
    TRY(execlp("plain", "s", "p", (char *)0));
    setenv("PATH", "/bin:/usr/bin", 1);
    how("system", system("echo from the shell; exit 4"));
    how("system", system("kill -9 $$"));
    how("system", system("nothing 2>/dev/null"));
    printf("system(0) = %d\n", system(0) != 0);
    fflush(stdout);
    how("system",
        system("X=5 /proc/self/exe again >/dev/null 2>&1; echo a > w/a; cat w/a; rm w/a; ls w"));
    FILE *f = popen("echo one; echo two; exit 3", "r");
    while (fgets(line, sizeof line, f))
        printf("read %s", line);
    how("pclose", pclose(f));
    f = popen("sort; exit 2", "w");
    fputs("c\na\nb\n", f);
    fflush(f);
    how("pclose", pclose(f));
    f = popen("cat", "we");
    FILE *g = popen("cat", "w");
    fputs("first\n", f);
    how("pclose f", pclose(f));
    fputs("second\n", g);
    how("pclose g", pclose(g));
    errno = 0;
    f = popen("x", "rw");
    printf("popen rw: %d %d\n", f != 0, errno);
    errno = 0;
    f = popen("x", "q");
    printf("popen q: %d %d\n", f != 0, errno);
    fflush(stdout);
    f = popen("while :; do echo y; done", "r");
    fgets(line, 9, f);
    printf("got %s", line);
    how("pclose", pclose(f));

    long long acts[32], attr[64];
    int id = 5, s;
    unsigned long long set[16];
    posix_spawn_file_actions_init(acts);
    posix_spawn_file_actions_addopen(acts, 1, "w/out", 0x41 | 0x200, 0644);
    posix_spawn_file_actions_adddup2(acts, 1, 2);
    char *sh[] = {"sh", "-c", "echo to a file; echo and err >&2; exit 6", 0};
    int made = posix_spawn(&id, "/bin/sh", acts, 0, sh, environ);
    waitpid(id, &s, 0);
    printf("spawn %d\n", made);
    how("spawned", s);
    system("cat w/out");
    posix_spawn_file_actions_destroy(acts);
    posix_spawn_file_actions_init(acts);
    posix_spawn_file_actions_addchdir_np(acts, "w");
    char *cat[] = {"cat", "script", 0};
    int spawned = posix_spawnp(&id, "cat", acts, 0, cat, environ);
    waitpid(id, &s, 0);
    printf("spawnp %d\n", spawned);
    how("spawned", s);
    posix_spawn_file_actions_addopen(acts, 0, "missing", 0, 0);
    id = 5;
    printf("spawnp %d", posix_spawnp(&id, "cat", acts, 0, cat, environ));
    printf(" id %d\n", id);
    posix_spawn_file_actions_destroy(acts);
    printf("missing %d, plain %d\n", posix_spawn(&id, "/none", 0, 0, words, 0),
           posix_spawnp(&id, "w/plain", 0, 0, words, 0));
    printf("script %d\n", posix_spawnp(&id, "w/script", 0, 0, words, 0));
    fflush(stdout);
    posix_spawnattr_init(attr);
    sigemptyset(set);
    sigaddset(set, 10);
    posix_spawnattr_setsigmask(attr, set);
    posix_spawnattr_setflags(attr, 8);
    signal(10, (void (*)(int))1);
    posix_spawn(&id, self, 0, attr, words, some);
    waitpid(id, &s, 0);
    how("mask", s);
    posix_spawnattr_setsigdefault(attr, set);
    posix_spawnattr_setflags(attr, 12);
    posix_spawn(&id, self, 0, attr, words, some);
    waitpid(id, &s, 0);
    how("default", s);
    sigemptyset(set);
    sigaddset(set, 12);
    sigprocmask(0, set, 0);
    TRY(execv(self, words));
    sigprocmask(1, set, 0);
    signal(10, 0);
    int fd = open("w/plain", 0);
    dup2(fd, 9);
    TRY(execv(self, words));
    fcntl(9, 2, 1);
    printf("cloexec %d\n", fcntl(9, 1));
    TRY(execv(self, words));
    int ends[2];
    char *more[] = {"me", "again", "pipe", 0};
    pipe(ends);
    if (!(id = fork())) {
        dup2(ends[1], 1);
        close(ends[0]);
        close(ends[1]);
        execv(self, more);
        _exit(1);
    }
    close(ends[1]);
    read(ends[0], line, 5);
    close(ends[0]);
    waitpid(id, &s, 0);
    how("broken pipe", s);
    printf("last\n");
    fflush(stdout);
    execl("/bin/sh", "sh", "-c", "rm -rf w; echo replaced $1; exit 21", "x", "y", (char *)0);
}
