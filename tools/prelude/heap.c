#include "base.h"

extern __thread int __lasm_errno;
void *memcpy(void *to, const void *from, size_t n);
void *memmove(void *to, const void *from, size_t n);
void *memset(void *to, int c, size_t n);

typedef struct block {
    // Bytes of the block before this one, or 0, and of this one with its head. A free one's `size` is odd.
    u32 before, size;
    struct block *next, *last;
} block;

enum { HEAD = 8, LEAST = (sizeof(block) + 15) & -16, ENOMEM = 12, MOST = 0x7FFFFFC0, TRIES = 8 };

// Free blocks by size: one list for each up to 496 bytes, then four for each power of two.
block *__lasm_bins[128];
u32 __lasm_filled[4];
// The head without a block that ends the memory taken so far.
block *__lasm_last_block;

INLINE block *head(void *p) { return (block *)((char *)p - HEAD); }
INLINE void *body(block *b) { return (char *)b + HEAD; }
INLINE block *after(block *b, u32 size) { return (block *)((char *)b + size); }
INLINE u32 whole(size_t n) { return n + HEAD <= LEAST ? LEAST : (n + HEAD + 15) & -16; }

INLINE u32 bin(u32 size)
{
    u32 n = size / 16;
    if (n < 32)
        return n;
    u32 top = 31 - __builtin_clz(n);
    return 12 + top * 4 + (n >> (top - 2) & 3);
}

INLINE void insert(block *b, u32 size)
{
    u32 n = bin(size);
    block *next = __lasm_bins[n];
    b->size = size | 1;
    b->next = next;
    b->last = 0;
    if (next)
        next->last = b;
    else
        __lasm_filled[n / 32] |= 1u << n % 32;
    __lasm_bins[n] = b;
}

INLINE void unlink(block *b)
{
    block *next = b->next, *last = b->last;
    if (next)
        next->last = last;
    if (last) {
        last->next = next;
        return;
    }
    u32 n = bin(b->size);
    __lasm_bins[n] = next;
    if (!next)
        __lasm_filled[n / 32] &= ~(1u << n % 32);
}

NOINLINE void __lasm_release(block *b)
{
    u32 size = b->size;
    block *next = after(b, size);
    if (next->size & 1) {
        unlink(next);
        size += next->size - 1;
    }
    if (b->before) {
        block *before = (block *)((char *)b - b->before);
        if (before->size & 1) {
            unlink(before);
            size += before->size - 1;
            b = before;
        }
    }
    after(b, size)->before = size;
    insert(b, size);
}

INLINE void cut(block *b, u32 size)
{
    u32 rest = b->size - size;
    if (rest < LEAST)
        return;
    block *tail = after(b, size);
    b->size = tail->before = size;
    tail->size = rest;
    __lasm_release(tail);
}

NOINLINE block *__lasm_fitting(u32 size)
{
    u32 n = bin(size);
    block *b = __lasm_bins[n];
    for (int i = 0; b && i < TRIES; i++, b = b->next)
        if (b->size > size)
            return b;
    // Any block of a later list is large enough.
    u32 word = (n + 1) / 32, bits = __lasm_filled[word] >> (n + 1) % 32 << (n + 1) % 32;
    while (!bits && ++word < 4)
        bits = __lasm_filled[word];
    if (bits)
        return __lasm_bins[word * 32 + __builtin_ctz(bits)];
    while (b && b->size < size)
        b = b->next;
    return b;
}

INLINE int ends_at(uptr at) { return (uptr)call(SYS_BRK, at, 0, 0) == at; }

NOINLINE int __lasm_grow(u32 size)
{
    uptr now = call(SYS_BRK, 0, 0, 0);
    block *b = __lasm_last_block;
    u32 before = 0;
    if (b && (uptr)body(b) == now) {
        before = b->before;
        block *free = (block *)((char *)b - before);
        if (free->size & 1)
            size -= free->size - 1;
    } else {
        // The first time, or the program moved the end itself.
        b = (block *)(((now + 15) & -16) + HEAD);
        now = (uptr)body(b);
    }
    u32 more = (size + 0xFFFF) & -0x10000;
    if (!ends_at(now + more) && !ends_at(now + (more = size))) {
        __lasm_errno = ENOMEM;
        return 0;
    }
    b->before = before;
    b->size = more;
    __lasm_last_block = after(b, more);
    __lasm_last_block->size = 0;
    __lasm_release(b);
    return 1;
}

void *malloc(size_t n)
{
    if (n > MOST) {
        __lasm_errno = ENOMEM;
        return 0;
    }
    u32 size = whole(n);
    block *b;
    while (!(b = __lasm_fitting(size)))
        if (!__lasm_grow(size))
            return 0;
    unlink(b);
    b->size--;
    cut(b, size);
    return body(b);
}

void free(void *p)
{
    if (p)
        __lasm_release(head(p));
}

void *calloc(size_t n, size_t size)
{
    size_t all;
    if (__builtin_mul_overflow(n, size, &all))
        all = ~(size_t)0;
    void *p = malloc(all);
    return p ? memset(p, 0, all) : 0;
}

void *realloc(void *p, size_t n)
{
    if (!p)
        return malloc(n);
    if (!n) {
        free(p);
        return 0;
    }
    if (n > MOST) {
        __lasm_errno = ENOMEM;
        return 0;
    }
    block *b = head(p);
    u32 size = whole(n), have = b->size;
    if (have < size) {
        block *next = after(b, have);
        u32 more = next->size & 1 ? next->size - 1 : 0;
        // Nothing but the end follows, so the memory itself can grow.
        if (have + more < size && after(next, more) == __lasm_last_block && __lasm_grow(size - have)) {
            next = after(b, have);
            more = next->size & 1 ? next->size - 1 : 0;
        }
        block *before = (block *)((char *)b - b->before);
        u32 less = b->before && before->size & 1 ? before->size - 1 : 0;
        if (have + more + less < size) {
            void *q = malloc(n);
            if (q) {
                memcpy(q, p, have - HEAD);
                __lasm_release(b);
            }
            return q;
        }
        if (more)
            unlink(next);
        if (have + more < size) {
            unlink(before);
            have += less;
            b = before;
            memmove(body(b), p, have - less - HEAD);
        }
        b->size = have + more;
        after(b, b->size)->before = b->size;
    }
    cut(b, size);
    return body(b);
}

void *aligned_alloc(size_t to, size_t n)
{
    if (to <= 16)
        return malloc(n);
    if (n > MOST || to > MOST - n) {
        __lasm_errno = ENOMEM;
        return 0;
    }
    char *p = malloc(n + to + LEAST);
    if (!p)
        return 0;
    block *b = head(p);
    if ((uptr)p % to) {
        block *front = b;
        b = head((void *)(((uptr)p + LEAST + to - 1) & -(uptr)to));
        u32 less = (char *)b - (char *)front;
        b->before = less;
        b->size = front->size - less;
        after(b, b->size)->before = b->size;
        front->size = less;
        __lasm_release(front);
    }
    cut(b, whole(n));
    return body(b);
}

void *memalign(size_t to, size_t n) { return aligned_alloc(to, n); }
int posix_memalign(void **at, size_t to, size_t n)
{
    void *p = aligned_alloc(to, n);
    if (!p)
        return ENOMEM;
    *at = p;
    return 0;
}
void *valloc(size_t n) { return aligned_alloc(4096, n); }
void *pvalloc(size_t n) { return aligned_alloc(4096, (n + 4095) & -(size_t)4096); }

void *reallocarray(void *p, size_t n, size_t size)
{
    size_t all;
    if (__builtin_mul_overflow(n, size, &all))
        all = ~(size_t)0;
    return realloc(p, all);
}
size_t malloc_usable_size(void *p) { return p ? head(p)->size - HEAD : 0; }
int malloc_trim(size_t left) { return 0; }
int mallopt(int what, int value) { return 1; }
