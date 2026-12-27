// flags: -std=gnu++20
#include <backward/strstream>
#include <charconv>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <string>

static int made, dropped;
static void *make(size_t n) { return made++, malloc(n); }
static void drop(void *p) { dropped++, free(p); }
struct open_buffer : std::strstreambuf {
    using std::strstreambuf::strstreambuf;
    using std::strstreambuf::overflow;
    using std::strstreambuf::pbackfail;
};

static void number(float v, decltype(std::__to_chars_float16_t) to, decltype(std::__from_chars_float16_t) from)
{
    // What <charconv> calls for std::float16_t and std::bfloat16_t, which not every compiler has.
    char text[64];
    auto end = to(text, text + sizeof text, v, std::chars_format());
    float back = 0;
    auto got = from(text, end.ptr, back, std::chars_format::general);
    *end.ptr = 0;
    printf("%s %d %d", text, back == v, got.ec == std::errc());
    *to(text, text + sizeof text, v, std::chars_format::scientific).ptr = 0;
    printf(" %s", text);
    *to(text, text + sizeof text, v, std::chars_format::hex).ptr = 0;
    printf(" %s\n", text);
}
static void half(float v) { number(v, std::__to_chars_float16_t, std::__from_chars_float16_t); }
static void brain(float v) { number(v, std::__to_chars_bfloat16_t, std::__from_chars_bfloat16_t); }
static void reads(const char *text, decltype(std::__from_chars_float16_t) from, std::chars_format how = std::chars_format::general)
{
    float v = 42;
    auto got = from(text, text + std::char_traits<char>::length(text), v, how);
    printf("%s: %d %d %a\n", text, int(got.ptr - text), int(got.ec), double(v));
}

int main()
{
    std::ostrstream out;
    out << "numbers " << 42 << ' ' << 2.5 << " and enough text to grow the buffer twice" << std::ends;
    std::cout << out.str() << " | " << out.pcount() << "\n";
    out.freeze(false);

    char room[12];
    std::ostrstream small(room, sizeof room);
    small << "0123456789abcdef";
    std::cout << small.good() << small.bad() << small.pcount() << std::string(room, small.pcount()) << "\n";
    char more[16] = "ab";
    std::ostrstream adds(more, sizeof more - 2, std::ios::app);
    adds << "cd" << std::ends;
    std::cout << more << adds.pcount() << "\n";

    std::istrstream in("12 0x1f word rest");
    int a, b;
    std::string word;
    in >> a >> std::hex >> b >> word;
    std::cout << a << " " << b << " " << word << in.tellg();
    in.seekg(3);
    in >> word;
    in.seekg(-4, std::ios::end);
    std::string last;
    in >> last;
    std::cout << word << last << in.eof() << "\n";
    std::istrstream part("abcdef", 3);
    part >> word;
    std::cout << word << "\n";

    std::strstream both;
    both << "one two " << 3;
    both >> word;
    std::cout << word << both.pcount();
    both >> word >> a;
    std::cout << word << a << both.eof();
    both.clear();
    both.seekp(4);
    both << "TWO";
    both.seekg(0);
    both >> word >> word;
    std::cout << word << both.tellg() << both.tellp() << "\n";
    both << std::ends;

    {
        std::strstreambuf own(make, drop);
        std::ostream to(&own);
        for (int i = 0; i < 30; i++)
            to << i;
        std::cout << own.pcount() << " " << made << dropped;
    }
    std::cout << " " << made << dropped << "\n";
    open_buffer fixed("read", 0);
    std::cout << (char)fixed.sbumpc() << (char)fixed.sbumpc() << fixed.sputbackc('x') << (char)fixed.sputbackc('e') << fixed.sputc('z') << fixed.in_avail() << "\n";

    half(0x1.998p-4f);
    half(65504);
    half(0x1p-24f);
    half(-0x1.92p1f);
    brain(0x1.9ap-4f);
    brain(-0x1.2ep100f);
    brain(0x1p-133f);
    reads("65519.99", std::__from_chars_float16_t);
    reads("65520", std::__from_chars_float16_t);
    reads("1.00048828125", std::__from_chars_float16_t);
    reads("1.000488281250000000000000000000000001", std::__from_chars_float16_t);
    reads("1.001p3", std::__from_chars_float16_t, std::chars_format::hex);
    reads("1.0020000000000000001p3", std::__from_chars_float16_t, std::chars_format::hex);
    reads("1e-9", std::__from_chars_float16_t);
    reads("3.4e38", std::__from_chars_bfloat16_t);
    reads("1.00390625", std::__from_chars_bfloat16_t);
    reads("1.0039062500000000000000000000000001", std::__from_chars_bfloat16_t);
    reads("-inf", std::__from_chars_bfloat16_t);
}
