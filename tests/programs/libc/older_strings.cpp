// flags: -std=gnu++20 -D_GLIBCXX_USE_CXX11_ABI=0
#include <bits/stdc++.h>

using namespace std;
struct Cat : error_category {
    const char* name() const noexcept { return "mine"; }
    string message(int n) const { return "code " + to_string(n); }
};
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
    string a(3, 'x'), b = a;
    const char* p = b.c_str();
    printf("%d ", a.c_str() == p);
    b += "yz";
    printf("%s %s %zu\n", a.c_str(), b.c_str(), b.capacity() >= 5 ? b.size() : 0);
    string e;
    e.reserve(40);
    e.assign(b, 1, 3);
    e.replace(e.begin(), e.end(), 5, 'q');
    e.resize(7, 'r');
    e.push_back('s');
    swap(a, e);
    cout << a << '|' << e << '|' << a.rfind("q") << a.find_first_of("rs") << a.find_last_not_of("s") << (a < e) << '\n';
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
    cout.imbue(locale::classic());
    try {
        ifstream f;
        f.exceptions(ios::failbit);
        f.open("/none/x");
    } catch (const ios_base::failure& x) {
        cout << "failure " << x.what() << '\n';
    }
    try {
        istringstream f("a");
        f.exceptions(ios::failbit);
        int k;
        f >> k;
    } catch (const exception& x) {
        cout << "exception " << x.what() << '\n';
    }
    try {
        throw ios_base::failure("own");
    } catch (const ios_base::failure& x) {
        cout << x.what() << '\n';
    }
    try {
        throw system_error(make_error_code(errc::io_error), string("disk"));
    } catch (const system_error& x) {
        cout << x.what() << '|' << x.code().message() << '\n';
    }
    static const Cat cat;
    error_code c(7, cat);
    cout << c << ' ' << c.message() << ' ' << generic_category().message(ENOENT) << '\n';
    try {
        throw invalid_argument(string("bad ") + "arg");
    } catch (const logic_error& x) {
        string s = x.what();
        cout << s << '\n';
    }
    try {
        stoi("zz");
    } catch (const exception& x) {
        cout << x.what() << '\n';
    }
    try {
        string("abc").substr(9);
    } catch (const out_of_range& x) {
        cout << x.what() << '\n';
    }
    locale l(locale(), new Up);
    vector<string> v { "b", "c", "a" };
    sort(v.begin(), v.end(), l);
    for (auto& s : v)
        cout << s;
    cout << locale().name() << l.name() << '\n';
    string line, all;
    istringstream lines("one\ntwo words\n\nend");
    while (getline(lines, line))
        all += "[" + line + "]";
    cout << all << '\n';
    const time_t year = 86400 * 365;
    stringstream m;
    m << put_money(12345) << ' ' << put_time(gmtime(&year), "%Y-%m-%d %A");
    cout << m.str() << '\n';
    tm q = {};
    istringstream("2024-02-29") >> get_time(&q, "%Y-%m-%d");
    cout << q.tm_year << q.tm_mon << q.tm_mday << '\n';
    smatch r;
    string text = "key=value; k2=v2";
    regex re("(\\w+)=(\\w+)");
    for (sregex_iterator i(text.begin(), text.end(), re), z; i != z; ++i)
        cout << (*i)[1] << ">" << (*i)[2] << ' ';
    cout << regex_replace(text, re, "$2:$1") << '\n';
    namespace fs = std::filesystem;
    fs::path root = "old";
    fs::remove_all(root);
    fs::create_directories(root / "a" / "b");
    ofstream(root / "a" / "f.txt") << "text";
    set<string> names;
    for (auto& x : fs::recursive_directory_iterator(root))
        names.insert(x.path().string());
    for (auto& s : names)
        cout << s << ' ';
    cout << (root / "a/../x").lexically_normal() << fs::file_size(root / "a/f.txt") << ' ' << (root / "a/f.txt").extension()
         << '\n';
    try {
        fs::file_size(root / "no");
    } catch (const fs::filesystem_error& x) {
        cout << x.what() << x.path1() << '\n';
    }
    cout << fs::remove_all(root) << '\n';
    ofstream o(string("old.txt").c_str());
    o << "hi " << 5;
    o.close();
    fstream io(string("old.txt"));
    string h;
    io >> h;
    cout << h << '\n';
    remove("old.txt");
    cout << to_string(3.5) << stod("2.5") << quoted("a\"b") << bitset<5>("10110").to_string() << ' '
         << (u16string(u"ab") + u"c").size() << (u32string(3, 'x') == U"xxx") << '\n';
    exception_ptr ep = make_exception_ptr(runtime_error("later"));
    try {
        rethrow_exception(ep);
    } catch (runtime_error& x) {
        cout << x.what() << '\n';
    }
    async(launch::deferred, [] { cout << "async\n"; }).get();
    wstring_convert<codecvt_utf8<wchar_t>> cv;
    cout << cv.to_bytes(L"\u00e9") << cv.from_bytes("é").size() << '\n';
}
