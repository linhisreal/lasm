#include <cerrno>
#include <cstring>
#include <cxxabi.h>
#include <future>
#include <ios>
#include <memory>
#include <mutex>
#include <numeric>
#include <random>
#include <shared_mutex>
#include <sys/random.h>
#include <thread>
#include <condition_variable>
#include <valarray>
#include <regex>
#include <system_error>

namespace std {
error_category::~error_category() { }
__cow_string error_category::_M_message(int code) const { return __cow_string(message(code)); }
error_condition error_category::default_error_condition(int code) const noexcept { return error_condition(code, *this); }
bool error_category::equivalent(int code, const error_condition &with) const noexcept { return default_error_condition(code) == with; }
bool error_category::equivalent(const error_code &code, int with) const noexcept { return *this == code.category() && code.value() == with; }
error_condition error_code::default_error_condition() const noexcept { return category().default_error_condition(value()); }
namespace {
struct moment {
#ifdef __riscv
    // The headers used here are 32-bit Arm's, whose seconds are shorter.
    long long seconds;
#else
    time_t seconds;
#endif
    long nanoseconds;
    moment(long long s = 0, long ns = 0) : seconds(s), nanoseconds(ns) { }
    operator timespec *() { return reinterpret_cast<timespec *>(this); }
};
struct general : error_category {
    const char *name() const noexcept final { return "generic"; }
    string message(int code) const final { return strerror(code); }
};
struct system_kind : error_category {
    const char *name() const noexcept final { return "system"; }
    string message(int code) const final { return strerror(code); }
    error_condition default_error_condition(int code) const noexcept final
    {
        // The numbers Linux gives a meaning.
        const bool known = code >= 0 && code < 134 && code != 41 && code != 58;
        return error_condition(code, known ? generic_category() : system_category());
    }
};
struct streaming : error_category {
    const char *name() const noexcept final { return "iostream"; }
    string message(int code) const final { return code == int(io_errc::stream) ? "iostream error" : "Unknown error"; }
};
struct later : error_category {
    const char *name() const noexcept final { return "future"; }
    string message(int code) const final
    {
        switch (future_errc(code)) {
        case future_errc::promise_already_satisfied: return "Promise already satisfied";
        case future_errc::future_already_retrieved: return "Future already retrieved";
        case future_errc::no_state: return "No associated state";
        case future_errc::broken_promise: return "Broken promise";
        default: return "Unknown error";
        }
    }
};
}
constinit general __lasm_generic;
constinit system_kind __lasm_system;
constinit streaming __lasm_iostream;
constinit later __lasm_future;
namespace _V2 {
const error_category &generic_category() noexcept { return __lasm_generic; }
const error_category &system_category() noexcept { return __lasm_system; }
}
const error_category &iostream_category() noexcept { return __lasm_iostream; }
const error_category &future_category() noexcept { return __lasm_future; }

system_error::~system_error() noexcept { }
extern "C" [[noreturn]] void _ZSt20__throw_system_errori_throws(int code) { throw system_error(error_code(code, generic_category())); }

ios_base::failure::failure(const string &what) : system_error(io_errc::stream, what) { }
ios_base::failure::failure(const string &what, const error_code &code) : system_error(code, what) { }
ios_base::failure::failure(const char *what, const error_code &code) : system_error(code, what) { }
ios_base::failure::~failure() { }
const char *ios_base::failure::what() const throw() { return runtime_error::what(); }
struct __ios_failure : ios_base::failure {
    __ios_failure(const char *what, const error_code &code) : failure(what, code) { }
    ~__ios_failure();
};
__ios_failure::~__ios_failure() { }
extern "C" [[noreturn]] void _ZSt19__throw_ios_failurePKc_throws(const char *what) { throw __ios_failure(what, io_errc::stream); }
extern "C" [[noreturn]] void _ZSt19__throw_ios_failurePKci_throws(const char *what, int code)
{
    throw __ios_failure(what, code ? error_code(code, system_category()) : error_code(io_errc::stream));
}

future_error::~future_error() noexcept { }
const char *future_error::what() const noexcept { return logic_error::what(); }
void __throw_future_error(int code) { throw future_error(make_error_code(future_errc(code))); }
__future_base::_Result_base::_Result_base() = default;
__future_base::_Result_base::~_Result_base() = default;
void __future_base::_State_baseV2::_Make_ready::_S_run(void *held)
{
    unique_ptr<_Make_ready> ready { static_cast<_Make_ready *>(held) };
    if (auto state = ready->_M_shared_state.lock())
        state->_M_status._M_store_notify_all(_Status::__ready, memory_order_release);
}
void __future_base::_State_baseV2::_Make_ready::_M_set() { __cxxabiv1::__cxa_thread_atexit(_S_run, this, 0); }

static const char *__lasm_wrong_with(regex_constants::error_type code)
{
    switch (int(code)) {
    case regex_constants::error_collate: return "Invalid collating element in regular expression";
    case regex_constants::error_ctype: return "Invalid character class in regular expression";
    case regex_constants::error_escape: return "Invalid escape in regular expression";
    case regex_constants::error_backref: return "Invalid back reference in regular expression";
    case regex_constants::error_brack: return "Mismatched '[' and ']' in regular expression";
    case regex_constants::error_paren: return "Mismatched '(' and ')' in regular expression";
    case regex_constants::error_brace: return "Mismatched '{' and '}' in regular expression";
    case regex_constants::error_badbrace: return "Invalid range in '{}' in regular expression";
    case regex_constants::error_range: return "Invalid character range in regular expression";
    case regex_constants::error_space: return "Insufficient memory to compile regular expression";
    case regex_constants::error_badrepeat: return "Invalid '?', '*', or '+' in regular expression";
    case regex_constants::error_complexity: return "Complexity of regex match exceeded implementation limits";
    case regex_constants::error_stack: return "Insufficient memory to determine regex match";
    case regex_constants::_S_null: return "Unexpected null character in regular expression";
    case regex_constants::_S_grammar: return "Conflicting regex grammar options";
    }
    return "regex error";
}
regex_error::regex_error(regex_constants::error_type code) : runtime_error(__lasm_wrong_with(code)), _M_code(code) { }
regex_error::~regex_error() noexcept { }
void __throw_regex_error(regex_constants::error_type code) { throw regex_error(code); }

bad_weak_ptr::~bad_weak_ptr() noexcept { }
const char *bad_weak_ptr::what() const noexcept { return "bad_weak_ptr"; }

// One thread is all there is, so another can't start.
thread::_State::~_State() = default;
void thread::_M_start_thread(_State_ptr, void (*)()) { __throw_system_error(int(errc::resource_unavailable_try_again)); }
void thread::join() { __throw_system_error(int(_M_id == id() ? errc::invalid_argument : errc::no_such_process)); }
void thread::detach() { __throw_system_error(int(_M_id == id() ? errc::invalid_argument : errc::no_such_process)); }
unsigned thread::hardware_concurrency() noexcept { return 1; }
namespace this_thread {
void __sleep_for(chrono::seconds s, chrono::nanoseconds ns)
{
    moment t = { s.count(), long(ns.count()) };
    nanosleep(t, 0);
}
}
condition_variable::condition_variable() noexcept = default;
condition_variable::~condition_variable() noexcept = default;
void condition_variable::wait(unique_lock<mutex> &lock) { _M_cond.wait(*lock.mutex()); }
void condition_variable::notify_one() noexcept { }
void condition_variable::notify_all() noexcept { }
void notify_all_at_thread_exit(condition_variable &, unique_lock<mutex> lock)
{
    __cxxabiv1::__cxa_thread_atexit([](void *held) { static_cast<mutex *>(held)->unlock(); }, lock.release(), 0);
}
bool __atomic_futex_unsigned_base::_M_futex_wait_until(unsigned *, unsigned, bool wait_for, chrono::seconds s, chrono::nanoseconds ns)
{
    moment t = { wait_for ? s.count() : 0, wait_for ? long(ns.count()) : 1000000 };
    clock_nanosleep(CLOCK_REALTIME, wait_for ? TIMER_ABSTIME : 0, t, 0);
    return !wait_for;
}
bool __atomic_futex_unsigned_base::_M_futex_wait_until_steady(unsigned *, unsigned, bool wait_for, chrono::seconds s, chrono::nanoseconds ns)
{
    moment t = { wait_for ? s.count() : 0, wait_for ? long(ns.count()) : 1000000 };
    clock_nanosleep(CLOCK_MONOTONIC, wait_for ? TIMER_ABSTIME : 0, t, 0);
    return !wait_for;
}
void __atomic_futex_unsigned_base::_M_futex_notify_all(unsigned *) { }

__thread void *__once_callable;
__thread void (*__once_call)();
extern "C" void __once_proxy() { __once_call(); }

namespace chrono {
inline namespace _V2 {
system_clock::time_point system_clock::now() noexcept
{
    moment t;
    clock_gettime(CLOCK_REALTIME, t);
    return time_point(duration(seconds(t.seconds) + nanoseconds(t.nanoseconds)));
}
steady_clock::time_point steady_clock::now() noexcept
{
    moment t;
    clock_gettime(CLOCK_MONOTONIC, t);
    return time_point(duration(seconds(t.seconds) + nanoseconds(t.nanoseconds)));
}
}
}

void random_device::_M_init(const string &name)
{
    for (const char *known : { "default", "rand_s", "rdseed", "rdrand", "rdrnd", "darn", "getentropy", "arc4random", "hw", "hardware",
                               "/dev/urandom", "/dev/random" })
        if (name == known)
            return;
    __throw_runtime_error("random_device::random_device(const std::string&): unsupported token");
}
void random_device::_M_init_pretr1(const string &name) { }
void random_device::_M_fini() { }
random_device::result_type random_device::_M_getval()
{
    result_type r;
    getrandom(&r, sizeof r, 0);
    return r;
}
random_device::result_type random_device::_M_getval_pretr1() { return _M_getval(); }
double random_device::_M_getentropy() const noexcept { return 32; }

_Sp_locker::_Sp_locker(const void *) noexcept { }
_Sp_locker::_Sp_locker(const void *, const void *) noexcept { }
_Sp_locker::~_Sp_locker() { }
bool _Sp_make_shared_tag::_S_eq(const type_info &t) noexcept { return t == typeid(_Sp_make_shared_tag); }

template class valarray<size_t>;
gslice::_Indexer::_Indexer(size_t start, const valarray<size_t> &sizes, const valarray<size_t> &strides)
    : _M_count(1), _M_start(start), _M_size(sizes), _M_stride(strides), _M_index(sizes.size() ? accumulate(begin(sizes), end(sizes), size_t(1), multiplies<>()) : 0)
{
    const size_t kinds = sizes.size();
    for (size_t i = 0; i < _M_index.size(); i++) {
        size_t at = start, left = i;
        for (size_t k = kinds; k--; left /= sizes[k])
            at += left % sizes[k] * strides[k];
        _M_index[i] = at;
    }
}
[[noreturn]] void __glibcxx_assert_fail(const char *file, int line, const char *f, const char *what) noexcept
{
    if (file && f && what)
        fprintf(stderr, "%s:%d: %s: Assertion '%s' failed.\n", file, line, f, what);
    else if (f)
        fprintf(stderr, "%s: Undefined behavior detected.\n", f);
    abort();
}
}
namespace __cxxabiv1 {
__forced_unwind::~__forced_unwind() throw() { }
__foreign_exception::~__foreign_exception() throw() { }
}
