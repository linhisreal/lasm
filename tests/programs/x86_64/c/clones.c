#include <stdio.h>

__attribute__((target_clones("avx512f", "avx2", "sse4.2", "default"), noinline))
int dot(const int *a, const int *b, int n)
{
    int sum = 0;
    for (int i = 0; i < n; i++)
        sum += a[i] * b[i];
    return sum;
}


int main(void)
{
    int a[33], b[33];
    for (int i = 0; i < 33; i++)
        a[i] = i, b[i] = 2 * i + 1;
    printf("%d\n", dot(a, b, 33));
    __builtin_cpu_init();
    printf("%d %d %d\n", !!__builtin_cpu_supports("sse2"), !!__builtin_cpu_supports("avx2"), !!__builtin_cpu_supports("x86-64-v3"));
    return 0;
}
