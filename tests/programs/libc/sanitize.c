// flags: -fsanitize=undefined,float-cast-overflow -finstrument-functions
int printf(const char *format, ...);
int pipe(int *ends);
int dup2(int from, int to);
int close(int fd);
long read(int fd, void *to, unsigned long size);

#define MOST 0x7FFFFFFF
#define LEAST (-MOST - 1)
struct pair {
    int a, b;
};
volatile int most = MOST, least = LEAST, zero, forty = 40, minus = -5, five = 5;
volatile long long lowest = (long long)-1 << 63 & -1;
volatile unsigned long long wide = 7;
volatile long long result;
volatile double huge = 1e30, odd = -2.5e19;
int numbers[4] = { 1, 2, 3, 4 };
_Alignas(8) char bytes[16];

__attribute__((nonnull)) int takes(int *p) { return p != 0; }
__attribute__((returns_nonnull)) int *gives(int *p) { return p; }

__attribute__((noinline)) void beyond(int at) { result = numbers[at]; }

int main(void)
{
    int ends[2];
    pipe(ends);
    dup2(ends[1], 2);
    close(ends[1]);
    int *none = (int *)(long)zero;
    result = most + 1;
    result = minus * most;
    result = least - 1;
    result = -least;
    result = (1 << forty);
    result = (1 << minus);
    result = minus << 2;
    result = most << 1;
    result = wide >> forty * 2;
    result = lowest - 1;
    beyond(five);
    beyond(five);
    int many[five - 5 + 1];
    many[0] = 1;
    char some[five - 6 < 0 ? five - 5 : 1];
    bytes[0] = 2;
    result = *(_Bool *)bytes;
    result = (int)huge;
    result = (long long)odd;
    result = takes(none);
    result = gives(none) != 0;
    dup2(1, 2);

    // Compilers disagree on places and on the names of types, and addresses differ.
    char byte, line[256], *mark = ": runtime error: ";
    int at = 0, length = 0, shown = 1;
    while (read(ends[0], &byte, 1) == 1) {
        if (byte == '\n') {
            line[length] = 0;
            if (length && shown)
                printf("%s\n", line);
            at = length = 0;
            shown = 1;
        } else if (at < 0) {
        } else if (!mark[at]) {
            shown = shown && (byte != 'x' || line[length - 1] != '0');
            if (byte == '\'')
                at = -1;
            else
                line[length++] = byte;
        } else {
            at = byte == mark[at] ? at + 1 : byte == mark[0];
        }
    }
    return 0;
}
