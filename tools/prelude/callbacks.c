#include "base.h"

void *malloc(size_t n);
void free(void *p);
void *memcpy(void *d, const void *s, size_t n);

typedef int compare(const void *, const void *);
typedef int compare_with(const void *, const void *, void *);

INLINE void sort(void *base, size_t n, size_t size, compare *order, compare_with *other, void *with)
{
    // Merges runs bottom up, so equal elements keep their order as with glibc.
    char *from = base, *spare = malloc(n * size), *to = spare;
    if (n < 2 || !size || !spare) {
        free(spare);
        return;
    }
    for (size_t run = 1; run < n; run *= 2) {
        for (size_t at = 0; at < n; at += 2 * run) {
            size_t left = at, middle = at + run < n ? at + run : n, right = middle;
            size_t end = at + 2 * run < n ? at + 2 * run : n;
            for (size_t i = at; i < end; i++) {
                int take = right == end
                    || (left < middle && (order ? order(from + left * size, from + right * size)
                        : other(from + left * size, from + right * size, with)) <= 0);
                memcpy(to + i * size, from + (take ? left++ : right++) * size, size);
            }
        }
        char *t = from;
        from = to;
        to = t;
    }
    if (from != base)
        memcpy(base, from, n * size);
    free(spare);
}

void qsort(void *base, size_t n, size_t size, compare *order) { sort(base, n, size, order, 0, 0); }
void qsort_r(void *base, size_t n, size_t size, compare_with *order, void *with) { sort(base, n, size, 0, order, with); }

void *bsearch(const void *key, const void *base, size_t n, size_t size, compare *order)
{
    const char *from = base;
    while (n) {
        const char *middle = from + n / 2 * size;
        int o = order(key, middle);
        if (!o)
            return (void *)middle;
        if (o > 0) {
            from = middle + size;
            n--;
        }
        n /= 2;
    }
    return 0;
}

int __lasm_futex(int *at, int value, int clock, const void *until);
void __lasm_wake_all(int *at);
INLINE void again(int **once)
{
    // One that throws can be called again.
    if (*once) {
        **once = 0;
        __lasm_wake_all(*once);
    }
}
int pthread_once(int *once, void (*f)(void))
{
    __atomic_thread_fence(__ATOMIC_SEQ_CST);
    while (*once == 1)
        if (__lasm_futex(once, 1, 1, 0) == 35)
            return 0;
    if (*once != 2) {
        __attribute__((cleanup(again))) int *running = once;
        *once = 1;
        f();
        running = 0;
        *once = 2;
        __lasm_wake_all(once);
    }
    return 0;
}
void call_once(int *once, void (*f)(void)) { pthread_once(once, f); }
