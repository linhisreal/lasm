// flags: -std=gnu++20
#include <atomic>
#include <cmath>
#include <cstdio>
#include <mutex>
#include <string>
#include <thread>
#include <vector>
static std::mutex lock;
static std::atomic<int> primes;
static unsigned char sieve[4][8192];
static double sums[4];
thread_local unsigned state;
static void work(int me)
{
    state = me + 1;
    for (int round = 0; round < 4; round++) {
        unsigned char *mine = sieve[me];
        for (int i = 0; i < 8192; i++) mine[i] = 1;
        for (int i = 2; i < 8192; i++) {
            int n = i + me * 1000, prime = n > 1;
            for (int d = 2; d * d <= n; d++) if (n % d == 0) { prime = 0; break; }
            mine[i] = prime;
        }
        double sum = 0;
        for (int i = 1; i < 20000; i++) { state = state * 1664525 + 1013904223; sum += std::sin(i * 0.001 * me) + (state >> 20); }
        int count = 0;
        for (int i = 2; i < 8192; i++) count += mine[i];
        primes += count;
        std::lock_guard<std::mutex> hold(lock);
        sums[me] += sum;
    }
}
int main()
{
    std::vector<std::thread> all;
    for (int i = 0; i < 4; i++) all.emplace_back(work, i);
    for (auto &t : all) t.join();
    printf("%d\n", primes.load());
    for (double s : sums) printf("%.6f\n", s);
    std::string text;
    std::thread([&] { for (int i = 0; i < 2000; i++) text += "ab"[i & 1]; }).join();
    printf("%zu %c\n", text.size(), text[1999]);
}
