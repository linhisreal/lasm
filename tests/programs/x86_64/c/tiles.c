// flags: -mamx-tile -mamx-int8 -mamx-bf16
#include <immintrin.h>
#include <stdio.h>
#include <string.h>
#include <sys/syscall.h>
#include <unistd.h>

// Tile sizes, and products of random bytes and floats with every kind of special value.
struct config {
    unsigned char palette, start, zeros[14];
    unsigned short width[16];
    unsigned char rows[16];
};

static unsigned seed = 12345;
static unsigned next(void)
{
    seed = seed * 1664525 + 1013904223;
    return seed >> 8;
}

static unsigned a[256], b[256], c[256];

static unsigned hash(const unsigned *p)
{
    unsigned h = 2166136261u;
    for (int i = 0; i < 256; i++)
        h = (h ^ p[i]) * 16777619u;
    return h;
}

static unsigned brain(int kind)
{
    // Brain floats: near 1, or of any size, or one of the special ones.
    static const unsigned short special[] = { 0, 0x8000, 1, 0x807F, 0x80, 0x7F7F, 0xFF7F, 0x7F80, 0xFF80,
        0x7FC1, 0xFFA2, 0x7F83 };
    unsigned n = next();
    if (kind == 0)
        return (n & 0x80FF) | 0x3F00;
    if (kind == 1)
        return n & 0xFFFF;
    if (kind == 2)
        return (n & 0x80FF) | (n >> 16 & 1 ? 0x0080 : 0x3F00);
    return n % 23 ? (n & 0x80FF) | 0x3F00 : special[n / 23 % 12];
}

static void show(const char *name)
{
    memset(c, 0x55, sizeof c);
    _tile_stored(0, c, 64);
    printf("%s %08x %08x %08x\n", name, c[0], c[17], hash(c));
}

int main(void)
{
    static const unsigned char sizes[][3] = { { 16, 64, 16 }, { 1, 4, 1 }, { 5, 12, 7 }, { 16, 8, 3 }, { 3, 60, 16 } };
    if (syscall(SYS_arch_prctl, 0x1023, 18))
        return 1;
    for (int i = 0; i < 5; i++) {
        int rows = sizes[i][0], width = sizes[i][1], inner = sizes[i][2];
        struct config config = { 1 }, back;
        for (int t = 0; t < 3; t++) {
            config.rows[t] = t == 2 ? inner : rows;
            config.width[t] = t == 1 ? 4 * inner : width;
        }
        _tile_loadconfig(&config);
        _tile_storeconfig(&back);
        printf("%d %d %d\n", rows, width, memcmp(&config, &back, 64));
        for (int j = 0; j < 256; j++) {
            a[j] = next() * 77773;
            b[j] = next() * 77773;
            c[j] = next();
        }
        _tile_loadd(1, a, 64);
        _tile_stream_loadd(2, b, 64);
        _tile_loadd(0, c, 64);
        _tile_dpbssd(0, 1, 2);
        show("ssd");
        _tile_dpbsud(0, 1, 2);
        show("sud");
        _tile_dpbusd(0, 1, 2);
        show("usd");
        _tile_dpbuud(0, 1, 2);
        show("uud");
        _tile_zero(0);
        _tile_dpbuud(0, 1, 2);
        show("zero");
        for (int kind = 0; kind < 4; kind++) {
            for (int j = 0; j < 256; j++) {
                a[j] = brain(kind) << 16;
                a[j] |= brain(kind);
                b[j] = brain(kind) << 16;
                b[j] |= brain(kind);
                c[j] = brain(kind) << 16 | (next() & 0xFFFF);
            }
            _tile_loadd(1, a, 64);
            _tile_loadd(2, b, 64);
            _tile_loadd(0, c, 64);
            _tile_dpbf16ps(0, 1, 2);
            show("bf16");
            _tile_dpbf16ps(0, 1, 2);
            show("again");
        }
    }
    // Rows further apart than they are wide, and going backwards.
    _tile_loadd(0, a + 128, -32);
    show("back");
    _tile_release();
    memset(c, 1, sizeof c);
    _tile_storeconfig(c);
    printf("%x %x\n", c[0], c[15]);
    return 0;
}
