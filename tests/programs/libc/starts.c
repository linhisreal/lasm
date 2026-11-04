// exit: 3
int printf(const char *format, ...);
int atexit(void (*f)(void));
int ready, many;

__attribute__((constructor)) static void plain(int argc, char **argv, char **envp)
{
    printf("plain %d %d\n", argc, argv[0] && !argv[1]);
}
__attribute__((constructor(200))) static void second(void) { printf("second %d\n", ready); }
__attribute__((constructor(101))) static void first(void)
{
    ready = 1;
    printf("first\n");
}
__attribute__((destructor)) static void bye(void) { printf("bye %d\n", many); }
__attribute__((destructor(101))) static void last(void) { printf("last\n"); }

static void late(void) { printf("late\n"); }
static void hook(void)
{
    printf("hook\n");
    atexit(late);
}
static void count(void) { many++; }

int main(void)
{
    atexit(hook);
    for (int i = 0; i < 100; i++)
        if (atexit(count))
            return 1;
    printf("main %d\n", ready);
    return 3;
}
