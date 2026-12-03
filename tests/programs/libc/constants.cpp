#include <csetjmp>
#include <csignal>
#include <cstdio>
#include <cstring>
#include <sys/mman.h>

alignas(4096) static const int table[1024] = {1, 2, 3, 4};
alignas(4096) static const int other[1024] = {10, 20};
static int kept[4] = {5, 6, 7, 8};
static sigjmp_buf back;

static void caught(int) { siglongjmp(back, 1); }

template <class F> static void attempt(const char *name, F write) {
    if (sigsetjmp(back, 1) == 0) {
        write();
        printf("%s: written\n", name);
    } else {
        printf("%s: fault\n", name);
    }
}

int main() {
    signal(SIGSEGV, caught);
    int *volatile fixed = const_cast<int *>(table);
    int *volatile free = kept;
    char *volatile text = const_cast<char *>("words");
    attempt("table", [&] { fixed[2] = 9; });
    attempt("text", [&] { text[0] = 'W'; });
    attempt("memcpy", [&] { memcpy(fixed, free, sizeof kept); });
    attempt("data", [&] { free[2] += fixed[2]; });
    printf("%d %s %d\n", fixed[2], text, free[2]);
    printf("%d\n", mprotect(fixed, 4096, PROT_READ | PROT_WRITE));
    int *volatile second = const_cast<int *>(other);
    attempt("table", [&] { fixed[2] = 9; });
    attempt("other", [&] { second[1] = 9; });
    printf("%d %d\n", fixed[2], second[1]);
    printf("%d\n", mprotect(fixed, 4096, PROT_READ));
    attempt("table", [&] { fixed[2] = 10; });
}
