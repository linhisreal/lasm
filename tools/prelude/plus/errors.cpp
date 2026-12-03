#include <cstdarg>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <exception>
#include <functional>
#include <ios>
#include <new>
#include <stdexcept>
#include <typeinfo>

extern "C" {
void *__lasm_current();
void __lasm_share(void *object);
void __lasm_unshare(void *object);
const std::type_info *__lasm_type_of(void *object);
extern void (*__lasm_no_memory)();
void __lasm_fill_in(char *to, char *end, const char *format, va_list args);
[[noreturn]] void __cxa_throw_bad_array_new_length();
void *__cxa_begin_catch(void *) noexcept;
}

namespace std {
exception::~exception() noexcept { }
const char *exception::what() const noexcept { return "std::exception"; }
bad_exception::~bad_exception() noexcept { }
const char *bad_exception::what() const noexcept { return "std::bad_exception"; }
bad_alloc::~bad_alloc() noexcept { }
const char *bad_alloc::what() const noexcept { return "std::bad_alloc"; }
bad_array_new_length::~bad_array_new_length() noexcept { }
const char *bad_array_new_length::what() const noexcept { return "std::bad_array_new_length"; }
bad_cast::~bad_cast() noexcept { }
const char *bad_cast::what() const noexcept { return "std::bad_cast"; }
bad_typeid::~bad_typeid() noexcept { }
const char *bad_typeid::what() const noexcept { return "std::bad_typeid"; }
bad_function_call::~bad_function_call() noexcept { }
const char *bad_function_call::what() const noexcept { return "bad_function_call"; }
nested_exception::~nested_exception() noexcept { }

namespace __exception_ptr {
exception_ptr::exception_ptr(void *object) noexcept : _M_exception_object(object) { _M_addref(); }
void exception_ptr::_M_addref() noexcept
{
    if (_M_exception_object)
        __lasm_share(_M_exception_object);
}
void exception_ptr::_M_release() noexcept
{
    if (_M_exception_object)
        __lasm_unshare(_M_exception_object);
    _M_exception_object = nullptr;
}
void *exception_ptr::_M_get() const noexcept { return _M_exception_object; }
const type_info *exception_ptr::__cxa_exception_type() const noexcept
{
    return _M_exception_object ? __lasm_type_of(_M_exception_object) : nullptr;
}
}
exception_ptr current_exception() noexcept
{
    exception_ptr p;
    p._M_exception_object = __lasm_current();
    return p;
}

#if _GLIBCXX_USE_CXX11_ABI
// Copies of a message share it, after what strings had before C++11: a count of the other owners.
struct shared {
    size_t size, room;
    int others;
};
static int &others_of(const __cow_string &s) { return reinterpret_cast<shared *>(const_cast<char *>(s._M_p))[-1].others; }
__cow_string::__cow_string(const char *text, size_t n)
{
    shared *head = static_cast<shared *>(::operator new(sizeof(shared) + n + 1));
    *head = { n, n, 0 };
    char *to = reinterpret_cast<char *>(head + 1);
    memcpy(to, text, n);
    to[n] = 0;
    _M_p = to;
}
__cow_string::__cow_string(const string &text) : __cow_string(text.data(), text.size()) { }
__cow_string::__cow_string() : __cow_string("", 0) { }
__cow_string::__cow_string(const __cow_string &other) noexcept : _M_p(other._M_p) { ++others_of(*this); }
__cow_string &__cow_string::operator=(const __cow_string &other) noexcept
{
    ++others_of(other);
    this->~__cow_string();
    _M_p = other._M_p;
    return *this;
}
__cow_string::__cow_string(__cow_string &&other) noexcept : __cow_string(other) { }
__cow_string &__cow_string::operator=(__cow_string &&other) noexcept { return *this = other; }
__cow_string::~__cow_string()
{
    if (others_of(*this)-- <= 0)
        ::operator delete(reinterpret_cast<shared *>(const_cast<char *>(_M_p)) - 1);
}
#define TEXT_OF(message) message._M_p
#else
__sso_string::__sso_string(const char *text, size_t n)
{
    _M_s._M_p = n > 15 ? static_cast<char *>(::operator new(n + 1)) : _M_s._M_local_buf;
    if (n > 15)
        memcpy(_M_s._M_local_buf, &n, sizeof n);
    char *to = const_cast<char *>(_M_s._M_p);
    memcpy(to, text, n);
    to[n] = 0;
    _M_s._M_string_length = n;
}
__sso_string::__sso_string(const string &text) : __sso_string(text.data(), text.size()) { }
#define TEXT_OF(message) message.c_str()
#endif

#if _GLIBCXX_USE_CXX11_ABI
#define TOLD(name)                                                                                 \
    name::name(const string &text) : _M_msg(text) { }                                              \
    name::name(const char *text) : _M_msg(text, strlen(text)) { }                                  \
    name::name(const name &other) noexcept : exception(other), _M_msg(other._M_msg) { }            \
    name::name(name &&other) noexcept : exception(other), _M_msg(other._M_msg) { }                 \
    name &name::operator=(const name &other) noexcept                                              \
    {                                                                                              \
        _M_msg = other._M_msg;                                                                     \
        return *this;                                                                              \
    }                                                                                              \
    name &name::operator=(name &&other) noexcept { return *this = other; }                         \
    name::~name() noexcept { }                                                                     \
    const char *name::what() const noexcept { return TEXT_OF(_M_msg); }
#else
#define TOLD(name) name::name(const string &text) : _M_msg(text) { }
#endif
TOLD(logic_error)
TOLD(runtime_error)

#define KIND(name, base)                                                                           \
    name::name(const string &text) : base(text) { }                                                \
    name::name(const char *text) : base(text) { }                                                  \
    name::~name() noexcept { }
KIND(domain_error, logic_error)
KIND(invalid_argument, logic_error)
KIND(length_error, logic_error)
KIND(out_of_range, logic_error)
KIND(range_error, runtime_error)
KIND(overflow_error, runtime_error)
KIND(underflow_error, runtime_error)

const error_category &generic_category() noexcept;
}

// A program that catches gets these, and others the ones that print the message and stop.
#define THROWS(name) name##_throws
extern "C" {
[[noreturn]] void THROWS(__cxa_bad_cast)() { throw std::bad_cast(); }
[[noreturn]] void THROWS(__cxa_bad_typeid)() { throw std::bad_typeid(); }
[[noreturn]] void THROWS(__cxa_throw_bad_array_new_length)() { throw std::bad_array_new_length(); }
[[noreturn]] void THROWS(_ZSt17__throw_bad_allocv)() { throw std::bad_alloc(); }
[[noreturn]] void THROWS(_ZSt16__throw_bad_castv)() { throw std::bad_cast(); }
[[noreturn]] void THROWS(_ZSt18__throw_bad_typeidv)() { throw std::bad_typeid(); }
[[noreturn]] void THROWS(_ZSt21__throw_bad_exceptionv)() { throw std::bad_exception(); }
[[noreturn]] void THROWS(_ZSt28__throw_bad_array_new_lengthv)() { throw std::bad_array_new_length(); }
[[noreturn]] void THROWS(_ZSt25__throw_bad_function_callv)() { throw std::bad_function_call(); }
[[noreturn]] void THROWS(_ZSt20__throw_length_errorPKc)(const char *what) { throw std::length_error(what); }
[[noreturn]] void THROWS(_ZSt19__throw_logic_errorPKc)(const char *what) { throw std::logic_error(what); }
[[noreturn]] void THROWS(_ZSt20__throw_out_of_rangePKc)(const char *what) { throw std::out_of_range(what); }
[[noreturn]] void THROWS(_ZSt20__throw_domain_errorPKc)(const char *what) { throw std::domain_error(what); }
[[noreturn]] void THROWS(_ZSt24__throw_invalid_argumentPKc)(const char *what) { throw std::invalid_argument(what); }
[[noreturn]] void THROWS(_ZSt21__throw_runtime_errorPKc)(const char *what) { throw std::runtime_error(what); }
[[noreturn]] void THROWS(_ZSt19__throw_range_errorPKc)(const char *what) { throw std::range_error(what); }
[[noreturn]] void THROWS(_ZSt22__throw_overflow_errorPKc)(const char *what) { throw std::overflow_error(what); }
[[noreturn]] void THROWS(_ZSt23__throw_underflow_errorPKc)(const char *what) { throw std::underflow_error(what); }
[[noreturn]] void THROWS(_ZSt24__throw_out_of_range_fmtPKcz)(const char *format, ...)
{
    char what[512];
    va_list args;
    va_start(args, format);
    __lasm_fill_in(what, what + sizeof what - 1, format, args);
    va_end(args);
    throw std::out_of_range(what);
}
void *THROWS(__lasm_new)(size_t n, size_t to, int quiet)
{
    n += !n;
    for (;;) {
        void *p = to > 16 ? aligned_alloc(to, n) : malloc(n);
        if (p)
            return p;
        if (!__lasm_no_memory) {
            if (quiet)
                return nullptr;
            std::__throw_bad_alloc();
        }
        if (!quiet) {
            __lasm_no_memory();
            continue;
        }
        try {
            __lasm_no_memory();
        } catch (const std::bad_alloc &) {
            return nullptr;
        }
    }
}
}
