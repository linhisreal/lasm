// flags: -std=gnu++20 -D_GLIBCXX_USE_CXX11_ABI=0
#include <bits/stdc++.h>

using namespace std;
template <class C> struct P : numpunct<C> {
    C do_thousands_sep() const { return '\''; }
    C do_decimal_point() const { return ','; }
    string do_grouping() const { return "\3"; }
    basic_string<C> do_truename() const { return basic_string<C>(3, 'y'); }
};
struct Up : collate<char> {
    int do_compare(const char* a, const char* b, const char* c, const char* d) const { return -collate::do_compare(a, b, c, d); }
};
int main()
{
    cout.imbue(locale(locale(), new P<char>));
    cout << boolalpha << 1234567.5 << ' ' << true << ' ' << 9876543 << '\n';
    istringstream in("1'234'567 yyy 2,5");
    in.imbue(cout.getloc());
    long n;
    bool t;
    double d;
    in >> n >> boolalpha >> t >> d;
    cout << n << t << d << in.fail() << '\n';
    wostringstream w;
    w.imbue(locale(locale(), new P<wchar_t>));
    w << 1000000 << L" " << 3.25;
    wstring ws = w.str();
    for (wchar_t c : ws)
        cout << (char)c;
    cout << '\n';
    locale l(locale(), new Up);
    vector<string> v { "b", "c", "a" };
    sort(v.begin(), v.end(), l);
    for (auto& s : v)
        cout << s;
    cout << locale().name() << l.name() << '\n';
    const time_t year = 86400 * 365;
    stringstream m;
    m << put_money(12345) << ' ' << put_time(gmtime(&year), "%Y-%m-%d %A");
    cout << m.str() << '\n';
    tm q = {};
    istringstream("2024-02-29") >> get_time(&q, "%Y-%m-%d");
    cout << q.tm_year << q.tm_mon << q.tm_mday << '\n';
}
