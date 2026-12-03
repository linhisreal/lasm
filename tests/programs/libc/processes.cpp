#include <cerrno>
#include <csignal>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fcntl.h>
#include <string>
#include <sys/mman.h>
#include <sys/wait.h>
#include <unistd.h>
#include <vector>

static int shared = 5;

static void tell(const char *name, int status) {
    if (WIFEXITED(status))
        printf("%s: exit %d\n", name, WEXITSTATUS(status));
    else
        printf("%s: signal %d\n", name, WTERMSIG(status));
    fflush(stdout);
}

static void failed(long result, int code) {
    int now = errno;
    printf("%ld %d\n", result, now == code);
}

template <class F> static int child(F body) {
    fflush(stdout);
    int id = fork();
    if (!id) {
        body();
        fflush(stdout);
        _exit(0);
    }
    return id;
}

int main() {
    int status, first = getpid();
    int id = child([&] {
        shared += 1;
        printf("child has %d, a parent %d\n", shared, getppid() == first && getpid() != first);
        fflush(stdout);
        _exit(3);
    });
    printf("%d\n", waitpid(id, &status, 0) == id);
    tell("changed", status);
    printf("parent has %d\n", shared);
    failed(wait(&status), ECHILD);

    // A pipe each way, more than one holds.
    int to[2], from[2];
    pipe(to), pipe(from);
    id = child([&] {
        close(to[1]), close(from[0]);
        unsigned sum = 0, count = 0;
        unsigned char bytes[1000];
        for (ssize_t n; (n = read(to[0], bytes, sizeof bytes)) > 0; count += n)
            for (int i = 0; i < n; i++)
                sum = sum * 31 + bytes[i];
        std::string answer = std::to_string(count) + " bytes, " + std::to_string(sum);
        write(from[1], answer.c_str(), answer.size() + 1);
    });
    close(to[0]), close(from[1]);
    std::vector<unsigned char> many(200000);
    for (size_t i = 0; i < many.size(); i++)
        many[i] = i * 7 + (i >> 8);
    printf("wrote %zd\n", write(to[1], many.data(), many.size()));
    close(to[1]);
    char text[64];
    ssize_t n = read(from[0], text, sizeof text);
    printf("%zd %s\n", n, text);
    printf("then %zd\n", read(from[0], text, sizeof text));
    close(from[0]);
    waitpid(id, &status, 0);
    tell("sum", status);

    // A shell's `a | b`, and children of children.
    pipe(to);
    int left = child([&] {
        dup2(to[1], 1);
        close(to[0]), close(to[1]);
        for (int i = 0; i < 5; i++)
            printf("line %d\n", i);
    });
    int right = child([&] {
        dup2(to[0], 0);
        close(to[0]), close(to[1]);
        int inner = child([] { exit(7); });
        int how;
        waitpid(inner, &how, 0);
        char line[64];
        while (fgets(line, sizeof line, stdin))
            printf("%d: %s", WEXITSTATUS(how), line);
    });
    close(to[0]), close(to[1]);
    waitpid(left, 0, 0), waitpid(right, 0, 0);

    id = child([] { abort(); });
    waitpid(id, &status, 0), tell("abort", status);
    id = child([] { *(volatile int *)16 = 1; });
    waitpid(id, &status, 0), tell("fault", status);
    id = child([] {
        for (;;)
            shared++;
    });
    printf("%d\n", waitpid(id, &status, WNOHANG));
    printf("%d\n", kill(id, 0));
    printf("%d\n", kill(id, SIGKILL));
    waitpid(id, &status, 0), tell("loop", status);
    failed(kill(id, SIGKILL), ESRCH);

    pipe(to);
    id = child([&] {
        close(to[0]);
        write(to[1], "x", 1);
        puts("not here");
    });
    close(to[0]);
    waitpid(id, &status, 0), tell("broken", status);
    signal(SIGPIPE, SIG_IGN);
    failed(write(to[1], "x", 1), EPIPE);
    close(to[1]);

    pipe2(to, O_NONBLOCK);
    failed(read(to[0], text, 1), EAGAIN);

    // The heap and what `mmap` gave are copies, and the files are shared.
    int file = open("/tmp/lasm-processes", O_RDWR | O_CREAT | O_TRUNC, 0600);
    char *heap = strdup("before");
    char *map = (char *)mmap(0, 4096, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
    strcpy(map, "mapped");
    id = child([&] {
        strcpy(heap, "after");
        void *more = malloc(100000);
        printf("%s %s %d\n", heap, map, more != nullptr);
        write(file, "child ", 6);
        munmap(map, 4096);
    });
    waitpid(id, 0, 0);
    write(file, "parent", 6);
    memset(text, 0, sizeof text);
    close(file);
    file = open("/tmp/lasm-processes", O_RDONLY);
    read(file, text, sizeof text);
    printf("%s %s %s\n", heap, map, text);
    unlink("/tmp/lasm-processes");

    std::vector<int> all;
    for (int i = 0; i < 5; i++)
        all.push_back(child([&] { _exit(i * 10); }));
    int sum = 0;
    while (wait(&status) > 0)
        sum += WEXITSTATUS(status);
    printf("%d\n", sum);
}
