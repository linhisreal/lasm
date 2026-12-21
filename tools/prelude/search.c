#include "base.h"

extern __thread int __lasm_errno;
void *malloc(size_t n);
void *calloc(size_t n, size_t size);
void free(void *p);
int strcmp(const char *a, const char *b);
void *memcpy(void *to, const void *from, size_t n);

typedef int compare(const void *a, const void *b);

// A tree kept level by chance: no node has a higher `rank` than the one above it.
typedef struct node {
    const void *key;
    struct node *less, *more;
    u32 rank;
} node;
u32 __lasm_rank = 2463534242;
NOINLINE node *__lasm_grow_tree(node **at, const void *key, compare *order)
{
    node *n = *at;
    if (!n) {
        n = malloc(sizeof *n);
        if (!n)
            return 0;
        u32 rank = __lasm_rank;
        rank ^= rank << 13;
        rank ^= rank >> 17;
        __lasm_rank = rank ^= rank << 5;
        *n = (node) { key, 0, 0, rank };
        return *at = n;
    }
    int way = order(key, n->key);
    if (!way)
        return n;
    node **side = way < 0 ? &n->less : &n->more, *found = __lasm_grow_tree(side, key, order), *up = *side;
    if (up && up->rank > n->rank) {
        node **between = way < 0 ? &up->more : &up->less;
        *side = *between;
        *between = n;
        *at = up;
    }
    return found;
}
void *tsearch(const void *key, void **root, compare *order)
{
    return root ? __lasm_grow_tree((node **)root, key, order) : 0;
}
void *tfind(const void *key, void *const *root, compare *order)
{
    node *n = root ? *root : 0;
    for (int way; n && (way = order(key, n->key));)
        n = way < 0 ? n->less : n->more;
    return n;
}
void *tdelete(const void *key, void **root, compare *order)
{
    node **at = (node **)root, *n, *above = 0;
    if (!root)
        return 0;
    for (int way; (n = *at) && (way = order(key, n->key)); at = way < 0 ? &n->less : &n->more)
        above = n;
    if (!n)
        return 0;
    node *a = n->less, *b = n->more;
    while (a && b) {
        if (a->rank > b->rank) {
            *at = a;
            at = &a->more;
            a = *at;
        } else {
            *at = b;
            at = &b->less;
            b = *at;
        }
    }
    *at = a ? a : b;
    free(n);
    return above ? above : (void *)root;
}
enum { PREORDER, POSTORDER, ENDORDER, LEAF };
NOINLINE void __lasm_walk(const node *n, void (*act)(const void *, int, void *), void *with, int depth, int plain)
{
#define TELL(when) plain ? ((void (*)(const void *, int, int))act)(n, when, depth) : act(n, when, with)
    if (!n->less && !n->more) {
        TELL(LEAF);
        return;
    }
    TELL(PREORDER);
    if (n->less)
        __lasm_walk(n->less, act, with, depth + 1, plain);
    TELL(POSTORDER);
    if (n->more)
        __lasm_walk(n->more, act, with, depth + 1, plain);
    TELL(ENDORDER);
}
void twalk(const void *root, void (*act)(const void *, int, int))
{
    if (root && act)
        __lasm_walk(root, (void *)act, 0, 0, 1);
}
void twalk_r(const void *root, void (*act)(const void *, int, void *), void *with)
{
    if (root && act)
        __lasm_walk(root, act, with, 0, 0);
}
void tdestroy(void *root, void (*release)(void *))
{
    node *n = root;
    if (!n)
        return;
    tdestroy(n->less, release);
    tdestroy(n->more, release);
    release((void *)n->key);
    free(n);
}

void *lfind(const void *key, const void *from, size_t *n, size_t size, compare *order)
{
    const char *at = from;
    for (size_t i = 0; i < *n; i++, at += size)
        if (!order(key, at))
            return (void *)at;
    return 0;
}
void *lsearch(const void *key, void *from, size_t *n, size_t size, compare *order)
{
    void *found = lfind(key, from, n, size, order);
    return found ? found : memcpy((char *)from + (*n)++ * size, key, size);
}

typedef struct link {
    struct link *next, *before;
} link;
void insque(void *one, void *after)
{
    link *n = one, *p = after;
    n->before = p;
    n->next = p ? p->next : 0;
    if (p)
        p->next = n;
    if (n->next)
        n->next->before = n;
}
void remque(void *one)
{
    link *n = one;
    if (n->next)
        n->next->before = n->before;
    if (n->before)
        n->before->next = n->next;
}

enum { EINVAL = 22, ENOMEM = 12, ESRCH = 3, ENTER = 1 };
typedef struct {
    char *key;
    void *data;
} pair;
typedef struct {
    pair *at;
    unsigned size, filled;
} table;
table __lasm_table;
int hcreate_r(size_t n, table *t)
{
    if (!t)
        return __lasm_errno = EINVAL, 0;
    if (t->at)
        return 0;
    // A power of two with room left, so that looking for a place always ends.
    unsigned size = 8;
    while (size < n + n / 4 + 1)
        size *= 2;
    t->at = calloc(size, sizeof(pair));
    t->size = size;
    t->filled = 0;
    return t->at != 0;
}
void hdestroy_r(table *t)
{
    free(t->at);
    t->at = 0;
}
int hsearch_r(pair item, int what, pair **found, table *t)
{
    u32 hash = 5381;
    for (const char *s = item.key; *s; s++)
        hash = hash * 33 + (u8)*s;
    *found = 0;
    for (u32 i = hash ^ hash >> 15;; i++) {
        pair *p = &t->at[i & t->size - 1];
        if (p->key && strcmp(p->key, item.key))
            continue;
        if (!p->key) {
            if (what != ENTER)
                return __lasm_errno = ESRCH, 0;
            if (t->filled + 1 == t->size)
                return __lasm_errno = ENOMEM, 0;
            t->filled++;
            *p = item;
        }
        return *found = p, 1;
    }
}
int hcreate(size_t n) { return hcreate_r(n, &__lasm_table); }
void hdestroy(void) { hdestroy_r(&__lasm_table); }
pair *hsearch(pair item, int what)
{
    pair *found;
    hsearch_r(item, what, &found, &__lasm_table);
    return found;
}
