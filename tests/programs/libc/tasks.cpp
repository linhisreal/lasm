// flags: -std=gnu++20
#include <atomic>
#include <barrier>
#include <chrono>
#include <condition_variable>
#include <cstdio>
#include <deque>
#include <future>
#include <latch>
#include <mutex>
#include <numeric>
#include <semaphore>
#include <shared_mutex>
#include <stdexcept>
#include <string>
#include <thread>
#include <vector>
#include <errno.h>
using namespace std::chrono_literals;

thread_local int own = 7;
thread_local std::string text = "start";
struct Loud {
    int n = 0;
    ~Loud() { if (n) printf("gone %d\n", n); }
};
thread_local Loud loud;

template <class T> struct Channel {
    std::mutex m;
    std::condition_variable has, room;
    std::deque<T> q;
    bool closed = false;
    void put(T v)
    {
        std::unique_lock l(m);
        room.wait(l, [&] { return q.size() < 4; });
        q.push_back(std::move(v));
        has.notify_one();
    }
    bool take(T &v)
    {
        std::unique_lock l(m);
        has.wait(l, [&] { return !q.empty() || closed; });
        if (q.empty())
            return false;
        v = std::move(q.front());
        q.pop_front();
        room.notify_one();
        return true;
    }
    void close()
    {
        std::lock_guard l(m);
        closed = true;
        has.notify_all();
    }
};

int main()
{
    setvbuf(stdout, 0, _IONBF, 0);
    std::atomic<int> total { 0 };
    long plain = 0;
    std::mutex guard;
    {
        std::vector<std::thread> all;
        for (int i = 0; i < 4; i++)
            all.emplace_back([&, i] {
                own += i;
                text += std::to_string(i);
                errno = i;
                for (int n = 0; n < 5000; n++) {
                    total++;
                    std::lock_guard l(guard);
                    plain += i;
                }
                if (own != 7 + i || text != "start" + std::to_string(i) || errno != i)
                    printf("mixed up\n");
            });
        for (auto &t : all)
            t.join();
    }
    printf("%d %ld %d %s\n", total.load(), plain, own, text.c_str());
    Channel<std::string> c;
    size_t length = 0;
    std::thread eater([&] {
        for (std::string s; c.take(s);)
            length += s.size();
    });
    for (int i = 0; i < 100; i++)
        c.put(std::string(i, 'x'));
    c.close();
    eater.join();
    printf("%zu\n", length);
    auto later = std::async(std::launch::async, [](int a) { return a * 2; }, 21);
    auto wrong = std::async(std::launch::async, []() -> int { throw std::runtime_error("no luck"); });
    printf("%d\n", later.get());
    try {
        wrong.get();
    } catch (std::exception &e) {
        printf("%s\n", e.what());
    }
    std::promise<int> p;
    auto f = p.get_future();
    printf("%d\n", f.wait_for(5ms) == std::future_status::timeout);
    std::thread([&] { loud.n = 3; p.set_value_at_thread_exit(5); }).join();
    printf("%d\n", f.get());
    std::once_flag once;
    int runs = 0;
    auto make = [&] { std::this_thread::sleep_for(2ms); runs++; };
    std::thread a([&] { std::call_once(once, make); }), b([&] { std::call_once(once, make); });
    a.join(), b.join();
    printf("%d\n", runs);
    std::latch ready(3);
    std::counting_semaphore<4> go(0);
    int phases = 0;
    std::barrier meet(3, [&]() noexcept { phases++; });
    std::atomic<int> sum { 0 };
    {
        std::vector<std::jthread> js;
        for (int i = 1; i <= 3; i++)
            js.emplace_back([&, i] {
                ready.count_down();
                go.acquire();
                for (int r = 0; r < 3; r++) {
                    sum += i * phases;
                    meet.arrive_and_wait();
                }
            });
        ready.wait();
        go.release(3);
    }
    printf("%d %d\n", sum.load(), phases);
    std::atomic<int> flag { 0 };
    std::thread w([&] { flag.wait(0); printf("woke %d\n", flag.load()); });
    std::this_thread::sleep_for(3ms);
    flag = 9;
    flag.notify_one();
    w.join();
    std::shared_mutex rw;
    int seen = 0;
    std::thread r1([&] { for (int i = 0; i < 200; i++) { std::shared_lock l(rw); seen |= plain == 30000; } });
    for (int i = 0; i < 50; i++) { std::unique_lock l(rw); plain++; plain--; }
    r1.join();
    printf("%d\n", seen);
    std::jthread stops([](std::stop_token t) { int n = 0; while (!t.stop_requested()) { std::this_thread::yield(); n++; } printf("stopped\n"); });
    std::this_thread::sleep_for(2ms);
    stops.request_stop();
    stops.join();
    int raw = 0;
    std::thread spin([&] { while (!__atomic_load_n(&raw, __ATOMIC_ACQUIRE)) ; printf("spun\n"); });
    std::this_thread::sleep_for(1ms);
    __atomic_store_n(&raw, 1, __ATOMIC_RELEASE);
    spin.join();
    std::thread d([] { });
    d.detach();
    try {
        d.join();
    } catch (std::system_error &e) {
        printf("%d\n", e.code().value());
    }
    printf("%d\n", std::this_thread::get_id() != std::thread::id());
    return 0;
}
