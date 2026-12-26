#include <iostream>
#include <iomanip>
#include <sstream>
#include <string>
#include <map>
#include <set>
#include <unordered_map>
#include <vector>
#include <list>
#include <algorithm>
#include <limits>
#include <complex>
#include <bitset>
struct P {
    int x, y;
};
std::ostream &operator<<(std::ostream &o, const P &p) { return o << '(' << p.x << ", " << p.y << ')'; }
int main()
{
    std::cout << "hello " << 42 << ' ' << 3.14159 << ' ' << true << std::boolalpha << false << std::endl;
    std::cout << std::hex << 255 << ' ' << std::showbase << 255 << std::oct << ' ' << 8 << std::dec << ' '
              << std::uppercase << std::hex << 48879 << std::dec << std::nouppercase << std::noshowbase << '\n';
    std::cout << std::setw(8) << 42 << '|' << std::left << std::setw(8) << 42 << '|' << std::setfill('*') << std::right
              << std::setw(8) << -42 << '|' << std::internal << std::setw(8) << -42 << std::setfill(' ') << '\n';
    std::cout << std::fixed << std::setprecision(3) << 2.0 / 3 << ' ' << std::scientific << 12345.678 << ' '
              << std::defaultfloat << 1e100 << ' ' << 0.1f << ' ' << 1.0L / 3 << ' ' << std::showpos << 5
              << std::noshowpos << '\n';
    std::cout << P{3, 4} << ' ' << (void *)0x1234 << ' ' << (const char *)"cs" << ' ' << std::string("str") << ' '
              << (short)-3 << ' ' << (unsigned char)'u' << ' ' << 123456789012345LL << ' ' << ~0ULL << '\n';
    std::map<std::string, int> m;
    for (const char *w : {"the", "cat", "the", "dog"})
        m[w]++;
    for (auto &[k, v] : m)
        std::cout << k << '=' << v << ' ';
    std::cout << m.count("cat") << m.size() << '\n';
    m.erase("cat");
    std::set<int> s{5, 1, 3, 1};
    for (int i : s)
        std::cout << i;
    std::cout << '\n';
    std::unordered_map<std::string, int> u;
    for (int i = 0; i < 100; i++)
        u["k" + std::to_string(i)] = i;
    int t = 0;
    for (auto &p : u)
        t += p.second;
    std::cout << t << ' ' << u.at("k7") << ' ' << u.count("x") << '\n';
    std::list<int> l{3, 1, 2};
    l.sort();
    l.reverse();
    for (int i : l)
        std::cout << i << ',';
    std::cout << '\n';
    std::stringstream ss;
    ss << 1 << ' ' << 2.5 << " word";
    int a;
    double b;
    std::string w;
    ss >> a >> b >> w;
    std::cout << a << '/' << b << '/' << w << ' ' << ss.eof() << '\n';
    std::istringstream is("10 0x1f abc 7,8\nline two\n\nend");
    int q;
    is >> q;
    std::cout << q;
    is >> std::hex >> q;
    std::cout << ' ' << q << std::dec;
    is >> w;
    std::cout << w;
    is >> std::dec >> q;
    char c;
    is >> c;
    std::cout << q << c;
    std::string line;
    while (std::getline(is, line))
        std::cout << '[' << line << ']';
    std::cout << '\n';
    std::istringstream bad("zz");
    bad >> q;
    std::cout << bad.fail() << q << '\n';
    std::string str = "hello world";
    str.replace(0, 5, "HELLO!!");
    str.insert(3, "--");
    str += std::string(20, 'x');
    str.erase(5, 2);
    std::cout << str << ' ' << str.find("wor") << ' ' << str.substr(3, 6) << ' ' << str.rfind('x') << ' ' << (str < "z")
              << str.compare("a") << '\n';
    std::cout << std::stoi("42") + std::stod("1.5") << ' ' << std::to_string(3.5) << ' ' << std::complex<double>(1, 2)
              << ' ' << std::bitset<8>(77) << '\n';
    std::ostringstream os;
    os << std::setw(5) << "ab" << std::left << std::setw(5) << "cd" << '.';
    std::cout << os.str() << os.str().size() << '\n';
    try {
        std::stoi("x");
    } catch (std::invalid_argument &e) {
        std::cout << e.what() << '\n';
    }
    try {
        std::string("a").at(4);
    } catch (std::out_of_range &e) {
        std::cout << e.what() << '\n';
    }
    int n, sum = 0;
    while (std::cin >> n)
        sum += n;
    std::cout << "sum " << sum << ' ' << std::cin.eof() << '\n';
    std::cout << std::numeric_limits<double>::max() << ' ' << 1.0 / 0 << ' ' << -0.0 << std::flush;
    std::cout.put('\n').write("abc\n", 4);
}
