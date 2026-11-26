#include <algorithm>
#include <memory_resource>

extern "C" std::pmr::memory_resource *__lasm_resource;

namespace std::pmr {
memory_resource::~memory_resource() = default;
namespace {
struct from_new final : memory_resource {
    void *do_allocate(size_t n, size_t to) override { return ::operator new(n, align_val_t(to)); }
    void do_deallocate(void *p, size_t n, size_t to) noexcept override { ::operator delete(p, align_val_t(to)); }
    bool do_is_equal(const memory_resource &other) const noexcept override { return this == &other; }
    void operator delete(void *) { }
};
struct from_nothing final : memory_resource {
    void *do_allocate(size_t, size_t) override { __throw_bad_alloc(); }
    void do_deallocate(void *, size_t, size_t) noexcept override { }
    bool do_is_equal(const memory_resource &other) const noexcept override { return this == &other; }
    void operator delete(void *) { }
};
// Never destroyed, as a program may still use one while it ends.
template <class T> union lasting {
    T value;
    constexpr lasting() : value() { }
    ~lasting() { }
};
}
constinit lasting<from_new> __lasm_from_new;
constinit lasting<from_nothing> __lasm_from_nothing;
memory_resource *new_delete_resource() noexcept { return &__lasm_from_new.value; }
memory_resource *null_memory_resource() noexcept { return &__lasm_from_nothing.value; }
extern "C" constinit memory_resource *__lasm_resource = &__lasm_from_new.value;
memory_resource *get_default_resource() noexcept { return __lasm_resource; }
memory_resource *set_default_resource(memory_resource *r) noexcept
{
    memory_resource *before = __lasm_resource;
    __lasm_resource = r ? r : new_delete_resource();
    return before;
}

class monotonic_buffer_resource::_Chunk {
public:
    _Chunk *next;
    // The size is whole 64s, and the bits below them say which power of two the alignment is.
    size_t size;
};
monotonic_buffer_resource::~monotonic_buffer_resource() { release(); }
void monotonic_buffer_resource::_M_new_buffer(size_t bytes, size_t align)
{
    const size_t wanted = max(bytes, _M_next_bufsiz), size = (wanted + sizeof(_Chunk) + 63) & ~size_t(63);
    align = max(align, alignof(max_align_t));
    void *p = _M_upstream->allocate(size, align);
    _M_head = new (static_cast<char *>(p) + size - sizeof(_Chunk)) _Chunk{ _M_head, size | __lg(align) };
    _M_current_buf = p;
    _M_avail = size - sizeof(_Chunk);
    _M_next_bufsiz *= _S_growth_factor;
}
void monotonic_buffer_resource::_M_release_buffers() noexcept
{
    for (_Chunk *c = std::__exchange(_M_head, nullptr); c;) {
        const _Chunk chunk = *c;
        const size_t size = chunk.size & ~size_t(63);
        _M_upstream->deallocate(reinterpret_cast<char *>(c + 1) - size, size, size_t(1) << chunk.size % 64);
        c = chunk.next;
    }
}

struct __pool_resource::_BigBlock {
    void *at;
    size_t size, align;
};
struct piece {
    piece *next;
    size_t size;
};
struct spare {
    spare *next;
};
struct __pool_resource::_Pool {
    size_t block, count;
    spare *unused;
    piece *pieces;
};
static constexpr unsigned short SIZES[] = { 8, 16, 24, 32, 48, 64, 80, 96, 112, 128, 192, 256, 320, 384, 448, 512, 768, 1024, 1536, 2048, 3072, 4096 };
static size_t __lasm_pool(size_t size)
{
    const size_t n = lower_bound(begin(SIZES), end(SIZES), size) - SIZES;
    return n < size_t(end(SIZES) - SIZES) ? n : n - 1 + __lg(size - 1) - 11;
}
static size_t __lasm_pool_size(size_t n)
{
    const size_t small = end(SIZES) - SIZES;
    return n < small ? SIZES[n] : size_t(8192) << (n - small);
}
static pool_options __lasm_settled(pool_options o)
{
    const size_t most = sizeof(size_t) == 8 ? (1 << 19) - 1 : (1 << 12) - 1, largest = sizeof(size_t) == 8 ? 1 << 22 : 1 << 18;
    const size_t blocks = o.max_blocks_per_chunk ? o.max_blocks_per_chunk : 16384;
    o.max_blocks_per_chunk = blocks > most ? most : (blocks + 3) & ~size_t(3);
    const size_t block = o.largest_required_pool_block ? o.largest_required_pool_block : 4096;
    o.largest_required_pool_block = (min(max(block, size_t(64)), largest) + 7) & ~size_t(7);
    return o;
}
__pool_resource::__pool_resource(const pool_options &o, memory_resource *r)
    : _M_opts(__lasm_settled(o)), _M_unpooled(r), _M_npools(__lasm_pool(_M_opts.largest_required_pool_block) + 1)
{
}
__pool_resource::~__pool_resource() { release(); }
__pool_resource::_Pool *__pool_resource::_M_alloc_pools()
{
    _Pool *pools = static_cast<_Pool *>(resource()->allocate(_M_npools * sizeof(_Pool), alignof(_Pool)));
    for (int n = 0; n < _M_npools; n++)
        pools[n] = { __lasm_pool_size(n), 0, nullptr, nullptr };
    return pools;
}
void *__pool_resource::allocate(size_t bytes, size_t align)
{
    void *p = resource()->allocate(bytes, align);
    try {
        const _BigBlock b = { p, bytes, align };
        const auto after = [](const _BigBlock &a, const _BigBlock &b) { return less<>()(a.at, b.at); };
        _M_unpooled.insert(upper_bound(_M_unpooled.begin(), _M_unpooled.end(), b, after), b);
    } catch (...) {
        resource()->deallocate(p, bytes, align);
        throw;
    }
    return p;
}
void __pool_resource::deallocate(void *p, size_t bytes, size_t align)
{
    const auto before = [](const _BigBlock &a, void *p) { return less<>()(a.at, p); };
    const auto at = lower_bound(_M_unpooled.begin(), _M_unpooled.end(), p, before);
    if (at != _M_unpooled.end() && at->at == p) {
        _M_unpooled.erase(at);
        resource()->deallocate(p, bytes, align);
    }
}
void __pool_resource::release() noexcept
{
    for (const _BigBlock &b : _M_unpooled)
        resource()->deallocate(b.at, b.size, b.align);
    pmr::vector<_BigBlock>(_M_unpooled.get_allocator()).swap(_M_unpooled);
}

template <class Pool> static void __lasm_release_pools(memory_resource *r, Pool *&pools, int count)
{
    if (!pools)
        return;
    for (int n = 0; n < count; n++)
        for (piece *p = pools[n].pieces; p;) {
            const piece last = *p;
            r->deallocate(reinterpret_cast<char *>(p) + sizeof(piece) - last.size, last.size, min<size_t>(pools[n].block & -pools[n].block, 4096));
            p = last.next;
        }
    r->deallocate(std::__exchange(pools, nullptr), count * sizeof(Pool), alignof(Pool));
}
template <class Pool> static void *__lasm_pooled(memory_resource *r, Pool &pool, size_t most)
{
    if (!pool.unused) {
        // Each chunk has twice the blocks of the one before it.
        pool.count = min(max(pool.count * 2, max<size_t>(1024 / pool.block, 1)), most);
        const size_t size = pool.block * pool.count + max(sizeof(piece), pool.block & -pool.block);
        const size_t align = min<size_t>(pool.block & -pool.block, 4096);
        char *made = static_cast<char *>(r->allocate(size, align));
        pool.pieces = new (made + size - sizeof(piece)) piece{ pool.pieces, size };
        for (size_t n = pool.count; n--;)
            pool.unused = new (made + n * pool.block) spare{ pool.unused };
    }
    return std::__exchange(pool.unused, pool.unused->next);
}

unsynchronized_pool_resource::unsynchronized_pool_resource(const pool_options &o, memory_resource *r) : _M_impl(o, r) { }
unsynchronized_pool_resource::~unsynchronized_pool_resource() { release(); }
void unsynchronized_pool_resource::release()
{
    __lasm_release_pools(_M_impl.resource(), _M_pools, _M_impl._M_npools);
    _M_impl.release();
}
synchronized_pool_resource::synchronized_pool_resource(const pool_options &o, memory_resource *r) : _M_impl(o, r) { }
synchronized_pool_resource::~synchronized_pool_resource() { release(); }
void synchronized_pool_resource::release()
{
    __lasm_release_pools(_M_impl.resource(), reinterpret_cast<__pool_resource::_Pool *&>(_M_tpools), _M_impl._M_npools);
    _M_impl.release();
}
#define POOLED(CLASS, POOLS)                                                                                   \
    void *CLASS::do_allocate(size_t bytes, size_t align)                                                       \
    {                                                                                                          \
        const size_t size = (max<size_t>(bytes, 1) + align - 1) & -align;                                \
        if (size > _M_impl._M_opts.largest_required_pool_block)                                                \
            return _M_impl.allocate(bytes, align);                                                             \
        __pool_resource::_Pool *&pools = POOLS;                                                                \
        if (!pools)                                                                                            \
            pools = _M_impl._M_alloc_pools();                                                                  \
        return __lasm_pooled(_M_impl.resource(), pools[__lasm_pool(size)], _M_impl._M_opts.max_blocks_per_chunk); \
    }                                                                                                          \
    void CLASS::do_deallocate(void *p, size_t bytes, size_t align)                                             \
    {                                                                                                          \
        const size_t size = (max<size_t>(bytes, 1) + align - 1) & -align;                                \
        if (size > _M_impl._M_opts.largest_required_pool_block)                                                \
            return _M_impl.deallocate(p, bytes, align);                                                        \
        __pool_resource::_Pool &pool = POOLS[__lasm_pool(size)];                                               \
        pool.unused = new (p) spare{ pool.unused };                                                            \
    }
POOLED(unsynchronized_pool_resource, _M_pools)
POOLED(synchronized_pool_resource, reinterpret_cast<__pool_resource::_Pool *&>(_M_tpools))
}
