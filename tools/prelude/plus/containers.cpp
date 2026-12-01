#include <bits/functional_hash.h>
#include <bits/hashtable_policy.h>
#include <bits/stl_list.h>
#include <bits/stl_tree.h>
#include <cmath>
#include <cstring>
#include <system_error>

#include "primes.h"

namespace std {
typedef _Rb_tree_node_base node;

node *_Rb_tree_increment(node *x) noexcept
{
    if (x->_M_right) {
        for (x = x->_M_right; x->_M_left;)
            x = x->_M_left;
        return x;
    }
    node *up = x->_M_parent;
    for (; x == up->_M_right; up = up->_M_parent)
        x = up;
    // The header is reached from both sides when only the root is there.
    return x->_M_right != up ? up : x;
}
const node *_Rb_tree_increment(const node *x) noexcept { return _Rb_tree_increment(const_cast<node *>(x)); }
node *_Rb_tree_decrement(node *x) noexcept
{
    if (x->_M_color == _S_red && x->_M_parent->_M_parent == x)
        return x->_M_right;
    if (x->_M_left) {
        for (x = x->_M_left; x->_M_right;)
            x = x->_M_right;
        return x;
    }
    node *up = x->_M_parent;
    for (; x == up->_M_left; up = up->_M_parent)
        x = up;
    return up;
}
const node *_Rb_tree_decrement(const node *x) noexcept { return _Rb_tree_decrement(const_cast<node *>(x)); }

static void hang(node *old, node *now, node *&root)
{
    now->_M_parent = old->_M_parent;
    if (old == root)
        root = now;
    else if (old == old->_M_parent->_M_left)
        old->_M_parent->_M_left = now;
    else
        old->_M_parent->_M_right = now;
}
static void turn(node *x, bool left, node *&root)
{
    node *y = left ? x->_M_right : x->_M_left;
    node *&from = left ? y->_M_left : y->_M_right;
    (left ? x->_M_right : x->_M_left) = from;
    if (from)
        from->_M_parent = x;
    hang(x, y, root);
    from = x;
    x->_M_parent = y;
}
void _Rb_tree_insert_and_rebalance(const bool left, node *x, node *up, node &header) noexcept
{
    node *&root = header._M_parent;
    x->_M_parent = up;
    x->_M_left = x->_M_right = nullptr;
    x->_M_color = _S_red;
    if (left) {
        up->_M_left = x;
        if (up == &header)
            header._M_parent = header._M_right = x;
        else if (up == header._M_left)
            header._M_left = x;
    } else {
        up->_M_right = x;
        if (up == header._M_right)
            header._M_right = x;
    }
    while (x != root && x->_M_parent->_M_color == _S_red) {
        node *over = x->_M_parent->_M_parent;
        bool on_left = x->_M_parent == over->_M_left;
        node *uncle = on_left ? over->_M_right : over->_M_left;
        if (uncle && uncle->_M_color == _S_red) {
            x->_M_parent->_M_color = uncle->_M_color = _S_black;
            over->_M_color = _S_red;
            x = over;
            continue;
        }
        if (x == (on_left ? x->_M_parent->_M_right : x->_M_parent->_M_left)) {
            x = x->_M_parent;
            turn(x, on_left, root);
        }
        x->_M_parent->_M_color = _S_black;
        over->_M_color = _S_red;
        turn(over, !on_left, root);
    }
    root->_M_color = _S_black;
}
node *_Rb_tree_rebalance_for_erase(node *const z, node &header) noexcept
{
    node *&root = header._M_parent, *y = z, *x, *up;
    if (!z->_M_left || !z->_M_right)
        x = z->_M_left ? z->_M_left : z->_M_right;
    else {
        for (y = z->_M_right; y->_M_left;)
            y = y->_M_left;
        x = y->_M_right;
    }
    if (y != z) {
        z->_M_left->_M_parent = y;
        y->_M_left = z->_M_left;
        up = y;
        if (y != z->_M_right) {
            up = y->_M_parent;
            if (x)
                x->_M_parent = up;
            up->_M_left = x;
            y->_M_right = z->_M_right;
            z->_M_right->_M_parent = y;
        }
        hang(z, y, root);
        swap(y->_M_color, z->_M_color);
    } else {
        up = z->_M_parent;
        if (x)
            x->_M_parent = up;
        if (root == z)
            root = x;
        else if (up->_M_left == z)
            up->_M_left = x;
        else
            up->_M_right = x;
        if (header._M_left == z)
            header._M_left = x ? node::_S_minimum(x) : up;
        if (header._M_right == z)
            header._M_right = x ? node::_S_maximum(x) : up;
    }
    if (z->_M_color == _S_red)
        return z;
    auto black = [](node *n) { return !n || n->_M_color == _S_black; };
    while (x != root && black(x)) {
        bool on_left = x == up->_M_left;
        node *w = on_left ? up->_M_right : up->_M_left;
        if (w->_M_color == _S_red) {
            w->_M_color = _S_black;
            up->_M_color = _S_red;
            turn(up, on_left, root);
            w = on_left ? up->_M_right : up->_M_left;
        }
        if (black(w->_M_left) && black(w->_M_right)) {
            w->_M_color = _S_red;
            x = up;
            up = up->_M_parent;
            continue;
        }
        if (black(on_left ? w->_M_right : w->_M_left)) {
            (on_left ? w->_M_left : w->_M_right)->_M_color = _S_black;
            w->_M_color = _S_red;
            turn(w, !on_left, root);
            w = on_left ? up->_M_right : up->_M_left;
        }
        w->_M_color = up->_M_color;
        up->_M_color = _S_black;
        if (node *far = on_left ? w->_M_right : w->_M_left)
            far->_M_color = _S_black;
        turn(up, on_left, root);
        break;
    }
    if (x)
        x->_M_color = _S_black;
    return z;
}
unsigned _Rb_tree_black_count(const node *from, const node *root) noexcept
{
    unsigned n = 0;
    for (; from; from = from == root ? nullptr : from->_M_parent)
        n += from->_M_color == _S_black;
    return n;
}

namespace __detail {
void _List_node_base::_M_hook(_List_node_base *const at) noexcept
{
    _M_next = at;
    _M_prev = at->_M_prev;
    at->_M_prev->_M_next = this;
    at->_M_prev = this;
}
void _List_node_base::_M_unhook() noexcept
{
    _M_prev->_M_next = _M_next;
    _M_next->_M_prev = _M_prev;
}
void _List_node_base::_M_reverse() noexcept
{
    _List_node_base *at = this;
    do {
        std::swap(at->_M_next, at->_M_prev);
        at = at->_M_prev;
    } while (at != this);
}
void _List_node_base::_M_transfer(_List_node_base *const first, _List_node_base *const last) noexcept
{
    if (this == last)
        return;
    last->_M_prev->_M_next = this;
    first->_M_prev->_M_next = last;
    _M_prev->_M_next = first;
    _List_node_base *before = _M_prev;
    _M_prev = last->_M_prev;
    last->_M_prev = first->_M_prev;
    first->_M_prev = before;
}
void _List_node_base::swap(_List_node_base &a, _List_node_base &b) noexcept
{
    std::swap(a._M_next, b._M_next);
    std::swap(a._M_prev, b._M_prev);
    // The ends of an emptied list still point at the other one.
    if (a._M_next == &b)
        a._M_next = a._M_prev = &a;
    else
        a._M_next->_M_prev = a._M_prev->_M_next = &a;
    if (b._M_next == &a)
        b._M_next = b._M_prev = &b;
    else
        b._M_next->_M_prev = b._M_prev->_M_next = &b;
}

size_t _Prime_rehash_policy::_M_next_bkt(size_t n) const
{
    if (!n)
        return 1;
    size_t at = 0, end = sizeof __lasm_primes / sizeof *__lasm_primes;
    // The two largest sizes are the same as nothing larger fits.
    while (at < end) {
        size_t half = (at + end) / 2;
        if (__lasm_primes[half] < n)
            at = half + 1;
        else
            end = half;
    }
    if (n < 14)
        at = n < 3 ? 0 : n < 4 ? 1 : n < 6 ? 2 : n < 8 ? 3 : n < 12 ? 4 : 5;
    size_t last = sizeof __lasm_primes / sizeof *__lasm_primes - 1;
    if (at >= last) {
        _M_next_resize = -1;
        return __lasm_primes[last];
    }
    _M_next_resize = __builtin_floor(__lasm_primes[at] * (double)_M_max_load_factor);
    return __lasm_primes[at];
}
pair<bool, size_t> _Prime_rehash_policy::_M_need_rehash(size_t buckets, size_t held, size_t added) const
{
    if (held + added <= _M_next_resize)
        return { false, 0 };
    double least = max<size_t>(held + added, _M_next_resize ? 0 : 11) / (double)_M_max_load_factor;
    if (least >= buckets)
        return { true, _M_next_bkt(max<size_t>(__builtin_floor(least) + 1, buckets * _S_growth_factor)) };
    _M_next_resize = __builtin_floor(buckets * (double)_M_max_load_factor);
    return { false, 0 };
}
}

size_t _Hash_bytes(const void *from, size_t size, size_t seed)
{
    const unsigned char *at = static_cast<const unsigned char *>(from);
    if constexpr (sizeof(size_t) == 8) {
        const unsigned long long by = 0xC6A4A7935BD1E995;
        auto mix = [](unsigned long long v) { return v ^ v >> 47; };
        unsigned long long hash = seed ^ size * by, word;
        for (; size >= 8; size -= 8, at += 8) {
            memcpy(&word, at, 8);
            hash = (hash ^ mix(word * by) * by) * by;
        }
        if (size) {
            for (word = 0; size--;)
                word = word << 8 | at[size];
            hash = (hash ^ word) * by;
        }
        return mix(mix(hash) * by);
    }
    const unsigned by = 0x5BD1E995;
    unsigned hash = seed ^ size, word;
    for (; size >= 4; size -= 4, at += 4) {
        memcpy(&word, at, 4);
        word *= by;
        hash = hash * by ^ (word ^ word >> 24) * by;
    }
    if (size) {
        for (word = 0; size--;)
            word = word << 8 | at[size];
        hash = (hash ^ word) * by;
    }
    hash = (hash ^ hash >> 13) * by;
    return hash ^ hash >> 15;
}
size_t _Fnv_hash_bytes(const void *from, size_t size, size_t hash)
{
    const unsigned char *at = static_cast<const unsigned char *>(from);
    while (size--)
        hash = (hash ^ *at++) * (sizeof(size_t) == 8 ? (size_t)1099511628211 : 16777619);
    return hash;
}
size_t hash<long double>::operator()(long double v) const noexcept
{
    if (v == 0)
        return 0;
    const long double by = numeric_limits<size_t>::max() + 1.0L;
    int power;
    v = frexpl(v, &power);
    v = (v < 0 ? -(v + 0.5L) : v) * by;
    const size_t high = v;
    v = (v - high) * by;
    return high + (size_t)v + numeric_limits<size_t>::max() / __LDBL_MAX_EXP__ * power;
}
}
