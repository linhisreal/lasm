// flags: -std=gnu++20
#include <iostream>
#include <thread>
#include <mutex>
#include <shared_mutex>
#include <future>
#include <condition_variable>
#include <random>
#include <memory_resource>
#include <valarray>
#include <system_error>
#include <memory>
#include <vector>
#include <map>
#include <list>
#include <atomic>
#include <semaphore>
#include <latch>
#include <functional>
#include <any>
#include <variant>
#include <optional>
#include <typeindex>
#include <bitset>
#include <queue>
#include <deque>
#include <numeric>
#include <algorithm>
#include <span>
#include <stop_token>
using namespace std;
struct D {
    const char *n;
    ~D() { printf("~%s\n", n); }
};
thread_local D tl{"tls"};
static D st{"static"};
struct counting : pmr::memory_resource {
    int a = 0, d = 0;
    size_t bytes = 0;
    void *do_allocate(size_t n, size_t al) override
    {
        a++;
        bytes += n;
        return pmr::new_delete_resource()->allocate(n, al);
    }
    void do_deallocate(void *p, size_t n, size_t al) override
    {
        d++;
        bytes -= n;
        pmr::new_delete_resource()->deallocate(p, n, al);
    }
    bool do_is_equal(const memory_resource &o) const noexcept override { return this == &o; }
};
int main()
{
    cout << tl.n << "\n";
    mutex m;
    {
        lock_guard g(m);
        cout << m.try_lock();
    }
    {
        unique_lock l(m, try_to_lock);
        cout << l.owns_lock();
    }
    recursive_mutex r;
    r.lock();
    r.lock();
    r.unlock();
    r.unlock();
    shared_mutex sm;
    {
        shared_lock a(sm), b(sm);
        cout << sm.try_lock();
    }
    cout << "\n";
    once_flag f;
    for (int i = 0; i < 3; i++)
        call_once(f, [&] { cout << "once" << i << "\n"; });
    try {
        once_flag g;
        call_once(g, [] { throw 5; });
    } catch (int e) {
        cout << e << "\n";
    }
    auto d = async(launch::deferred, [](int a) { return a * 2; }, 21);
    cout << d.get() << "\n";
    promise<string> p;
    auto fu = p.get_future();
    p.set_value("kept");
    cout << fu.get() << "\n";
    try {
        promise<int> q;
        auto g = q.get_future();
        {
            auto z = move(q);
        }
        g.get();
    } catch (const future_error &e) {
        cout << e.what() << " " << e.code() << "\n";
    }
    packaged_task<int(int)> pt([](int x) { return x + 1; });
    auto pf = pt.get_future();
    pt(4);
    cout << pf.get() << "\n";
    counting_semaphore<4> s(1);
    s.acquire();
    cout << s.try_acquire() << "\n";
    latch la(1);
    la.count_down();
    la.wait();
    random_device rd;
    cout << (rd() != rd() || rd() != rd()) << rd.entropy() << "\n";
    mt19937 g(42);
    cout << g() << " " << uniform_int_distribution<>(1, 6)(g) << " " << normal_distribution<>()(g) << " "
         << uniform_real_distribution<>()(g) << "\n";
    mt19937_64 g6(1);
    cout << g6() << "\n";
    counting c;
    {
        pmr::monotonic_buffer_resource b(64, &c);
        pmr::vector<int> v(&b);
        for (int i = 0; i < 1000; i++)
            v.push_back(i);
        cout << accumulate(v.begin(), v.end(), 0) << "\n";
    }
    cout << c.a - c.d << " " << c.bytes << "\n";
    {
        pmr::unsynchronized_pool_resource b(&c);
        pmr::map<int, pmr::string> v(&b);
        for (int i = 0; i < 500; i++)
            v[i * 7 % 501] = string(i % 60, 'x');
        for (int i = 0; i < 250; i++)
            v.erase(i);
        cout << v.size() << v[300].size() << "\n";
        void *big = b.allocate(1 << 17);
        b.deallocate(big, 1 << 17);
        auto q = (uintptr_t)b.allocate(96, 32);
        cout << q % 32 << "\n";
    }
    cout << c.bytes << "\n";
    {
        pmr::synchronized_pool_resource b(pmr::pool_options{10, 600}, &c);
        cout << b.options().largest_required_pool_block << " " << b.options().max_blocks_per_chunk << "\n";
        pmr::list<int> l(&b);
        for (int i = 0; i < 100; i++)
            l.push_back(i);
        l.reverse();
        l.sort();
        cout << l.front() << l.back() << "\n";
    }
    cout << c.bytes << (pmr::get_default_resource() == pmr::new_delete_resource()) << "\n";
    try {
        (void)pmr::null_memory_resource()->allocate(1);
    } catch (bad_alloc &e) {
        cout << e.what() << "\n";
    }
    valarray<int> va(24);
    iota(begin(va), end(va), 0);
    valarray<int> gs = va[gslice(3, {2, 3}, {7, 2})];
    for (int x : gs)
        cout << x << " ";
    cout << va.sum() << "\n";
    cout << make_error_code(errc::invalid_argument) << " " << system_category().message(2) << " "
         << generic_category().name() << (error_code(2, system_category()) == errc::no_such_file_or_directory) << "\n";
    try {
        throw system_error(EACCES, generic_category(), "ctx");
    } catch (const exception &e) {
        cout << e.what() << "\n";
    }
    try {
        thread th([] {});
        th.join();
        cout << "ran\n";
    } catch (const system_error &e) {
        cout << "ran\n";
    }
    shared_ptr<int> sp = make_shared<int>(3);
    atomic_store(&sp, make_shared<int>(4));
    cout << *atomic_load(&sp) << "\n";
    atomic<shared_ptr<int>> as(sp);
    cout << *as.load() << "\n";
    weak_ptr<int> wp;
    try {
        shared_ptr<int> x(wp);
    } catch (bad_weak_ptr &e) {
        cout << e.what() << "\n";
    }
    any an = 5;
    try {
        any_cast<string>(an);
    } catch (bad_any_cast &e) {
        cout << e.what() << "\n";
    }
    variant<int, string> vr = "s";
    try {
        get<int>(vr);
    } catch (bad_variant_access &e) {
        cout << e.what() << "\n";
    }
    try {
        optional<int>().value();
    } catch (bad_optional_access &e) {
        cout << e.what() << "\n";
    }
    function<int()> fn;
    try {
        fn();
    } catch (bad_function_call &e) {
        cout << e.what() << "\n";
    }
    cout << bitset<10>(37) << " " << bitset<70>("1101").count() << "\n";
    try {
        cout << stoi("12x") << stod("2.5e3") << stoll("-99999999999") << stoul("ff", 0, 16);
        stoi("zz");
    } catch (invalid_argument &e) {
        cout << e.what() << "\n";
    }
    try {
        stoi("99999999999");
    } catch (out_of_range &e) {
        cout << e.what() << "\n";
    }
    cout << "\n";
    cout << to_string(1.5) << to_string(-7) << to_wstring(12).size() << "\n";
    stop_source ss;
    stop_callback sc(ss.get_token(), [] { cout << "stopped\n"; });
    ss.request_stop();
    char *h = 0;
    try {
        vector<int>().at(3);
    } catch (out_of_range &e) {
        cout << e.what() << "\n";
    }
    try {
        vector<int> v;
        v.reserve(-1);
    } catch (length_error &e) {
        cout << e.what() << "\n";
    }
    try {
        string("ab").substr(5);
    } catch (out_of_range &e) {
        cout << e.what() << "\n";
    }
}
