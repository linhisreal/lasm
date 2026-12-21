#include "libc.h"

struct command {
    const char *name;
    int (*run)(int);
} __attribute__((aligned(32)));
#define COMMAND(name, body) \
    static int name(int x) { return body; } \
    __attribute__((section("commands"), used)) static struct command name##_entry = {#name, name};
COMMAND(add, x + 1)
int between = 5;
COMMAND(twice, x * 2)
COMMAND(square, x * x)
extern struct command __start_commands[], __stop_commands[];
extern struct command __start_nothing[] __attribute__((weak)), __stop_nothing[] __attribute__((weak));

extern int missing(int) __attribute__((weak));
extern int absent __attribute__((weak));
__attribute__((weak)) int given(void) { return 7; }
int (*volatile kept)(int) = missing;

static int which = 2;
static double first(int n, double a, const char *s) { return n + a + strlen(s); }
static double second(int n, double a, const char *s) { return n * a + strlen(s); }
static void *choose(void) { return which == 1 ? (void *)first : (void *)second; }
double chosen(int, double, const char *) __attribute__((ifunc("choose")));
double (*volatile pointer)(int, double, const char *) = chosen;
__attribute__((constructor)) static void early(void) { printf("early %g\n", chosen(1, 2, "a")); }

int main(void) {
    int count = 0;
    for (struct command *c = __start_commands; c < __stop_commands; c++) {
        count++;
        between += c->run(3) + (int)((unsigned long)c % 32);
    }
    printf("%d %d %d\n", count, between, (int)(__stop_nothing - __start_nothing));
    printf("%d %d %d %d\n", missing == 0, &absent == 0, kept == 0, given());
    if (missing)
        printf("%d\n", missing(1));
    printf("%g %g\n", chosen(3, 2.5, "ab"), pointer(4, 0.5, "abc"));
    return 0;
}
