// Thread-local variables, of which a program with one thread has one copy.
int printf(const char *format, ...);

static __thread int counter = 5;
__thread long long table[3] = {1, 2, 3};
static __thread char blank[40];
__thread int total;
extern __thread int later;
__thread double __attribute__((aligned(64))) wide = 1.5;

// Names that some assemblers also use for registers.
int fp = 40, lr = 2;

struct pair {
    int *where;
    int value;
};
static int shared = 7;
struct pair pairs[2] = {{&shared, 1}, {&fp, 2}};

__attribute__((noinline)) int *address(void) { return &counter; }
__attribute__((noinline)) int bump(void)
{
    static __thread int calls;
    return ++calls * 100 + ++later;
}

int main(void)
{
    counter += 2;
    table[1] *= counter;
    blank[39] = 9;
    total = (int)table[1] + blank[39] + blank[0];
    *address() += 1;
    printf("%d %d %d %d\n", counter, (int)table[1], blank[39], total);
    int first = bump(), second = bump();
    printf("%d %d %d\n", first, second, later);
    printf("%g %d\n", wide * 2, (int)((unsigned long)&wide % 64));
    fp += lr;
    printf("%d %d\n", *pairs[1].where, *pairs[0].where + pairs[1].value);
    return 0;
}

__thread int later = 30;
