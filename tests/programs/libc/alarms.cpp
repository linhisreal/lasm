// exit: 0
#include <errno.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/time.h>
#include <sys/wait.h>
#include <unistd.h>

static void on(int s) { }

static void tell(const char *what, pid_t child)
{
    int status = -1;
    errno = 0;
    pid_t got = waitpid(child, &status, 0);
    printf("%s: %d %d ", what, got == child, errno);
    if (WIFSIGNALED(status))
        printf("signal %d\n", WTERMSIG(status));
    else
        printf("exit %d\n", WEXITSTATUS(status));
    fflush(stdout);
}

int main(void)
{
    int ends[2];
    char byte;
    pid_t child;
    pipe(ends);

    if (!(child = fork())) {
        ualarm(20000, 0);
        pause();
        _exit(7);
    }
    tell("pause", child);
    if (!(child = fork())) {
        signal(SIGALRM, on);
        ualarm(20000, 0);
        pause();
        _exit(7);
    }
    tell("handled", child);
    if (!(child = fork())) {
        ualarm(20000, 0);
        read(ends[0], &byte, 1);
        _exit(7);
    }
    tell("read", child);
    if (!(child = fork())) {
        sigset_t none;
        sigemptyset(&none);
        signal(SIGALRM, on);
        ualarm(20000, 0);
        sigsuspend(&none);
        _exit(errno == EINTR);
    }
    tell("sigsuspend", child);
    if (!(child = fork())) {
        if (!fork()) {
            ualarm(20000, 0);
            pause();
            _exit(7);
        }
        int status;
        wait(&status);
        _exit(WTERMSIG(status));
    }
    tell("grandchild", child);

    if (!(child = fork())) {
        ualarm(20000, 0);
        execl("/bin/sleep", "sleep", "20", (char *)0);
    }
    tell("exec sleep", child);
    if (!(child = fork())) {
        dup2(ends[0], 0);
        ualarm(20000, 0);
        execl("/bin/cat", "cat", (char *)0);
    }
    tell("exec cat", child);
    if (!(child = fork())) {
        ualarm(20000, 0);
        execl("/bin/sh", "sh", "-c", "trap 'echo trapped; exit 3' ALRM; sleep 0.1; echo late", (char *)0);
    }
    tell("exec sh", child);
    if (!(child = fork())) {
        signal(SIGALRM, SIG_IGN);
        ualarm(20000, 0);
        execl("/bin/sh", "sh", "-c", "sleep 0.05; echo ignored", (char *)0);
    }
    tell("ignored", child);
    if (!(child = fork())) {
        ualarm(20000, 0);
        execl("/bin/sh", "sh", "-c", "while :; do :; done", (char *)0);
    }
    tell("exec loop", child);

    alarm(100);
    if (!(child = fork()))
        _exit(alarm(0));
    tell("not inherited", child);
    printf("left %d\n", alarm(0));
    return 0;
}
