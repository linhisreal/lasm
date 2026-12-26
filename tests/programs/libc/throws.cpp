// exit: 3
#include <cstdint>
#include <cstdio>
#include <exception>
#include <new>
#include <stdexcept>
#include <typeinfo>
struct Log {
    const char *n;
    Log(const char *n) : n(n) { printf("[%s", n); }
    ~Log() { printf(" %s]", n); }
};
struct A {
    int a = 1;
    virtual ~A() {}
};
struct B {
    int b = 2;
    virtual ~B() {}
};
struct C : A, B {
    int c = 3;
};
struct V : virtual A {
    int v = 4;
};
struct W : virtual A {
    int w = 5;
};
struct D : V, W {};
struct P : private A {};
struct AA : A {};
struct BB : A {};
struct Amb : AA, BB {};
template <class T> void t(T x) {
    Log l("t");
    throw x;
}
template <class F> void run(const char *name, F f) {
    printf("%s: ", name);
    try {
        f();
    } catch (B &b) {
        printf("B %d", b.b);
    } catch (A &a) {
        printf("A %d", a.a);
    } catch (const void *p) {
        printf("ptr %d", p != nullptr);
    } catch (long l) {
        printf("long %ld", l);
    } catch (int i) {
        printf("int %d", i);
    } catch (double d) {
        printf("double %g", d);
    } catch (std::exception &e) {
        printf("std %s", e.what());
    } catch (...) {
        printf("any");
    }
    printf("\n");
}
int deep(int n) {
    Log l("d");
    volatile double x = n * 1.5;
    if (n == 0)
        throw 7;
    int r = deep(n - 1);
    return r + (int)x;
}
struct Ctor {
    Log a{"a"}, b{"b"};
    Ctor(bool f) {
        if (f)
            throw 1.5;
    }
};
void fn() noexcept(false) { throw std::runtime_error("run"); }
struct Dtor {
    ~Dtor() noexcept(false) {
        printf("(un %d)", std::uncaught_exceptions());
        try {
            throw 3;
        } catch (int i) {
            printf("in%d", i);
        }
    }
};
int with_floats(double a, double b, int n) {
    double k = a * b;
    long long q = n * 1000000007LL;
    int s = 0;
    for (int i = 0; i < 4; i++) {
        try {
            if (i % 2)
                throw i;
            s += i;
        } catch (int e) {
            s += 10 * e;
        }
        k += a;
    }
    printf("k %g q %lld ", k, q);
    return s;
}
enum E { e1 = 5 };
class X {};
struct Fault {
    int code;
    virtual ~Fault() {}
};
struct Worse : Fault {};
void climb(int n) {
    Log l("c");
    if (n == 3) {
        Worse w;
        w.code = 9;
        throw w;
    }
    if (n == 5)
        throw 42;
    climb(n + 1);
}
int main() {
    try {
        climb(1);
    } catch (Fault &f) {
        printf("fault %d\n", f.code);
    }
    run("climb", [] { climb(4); });
    run("B in C", [] { t(C()); });
    run("virt", [] { t(D()); });
    run("private", [] { t(P()); });
    run("ambiguous", [] { t(Amb()); });
    run("ptr", [] { t((C *)0); });
    run("cstr", [] { t("hi"); });
    run("null", [] { t(nullptr); });
    run("long", [] { t(5L); });
    run("enum", [] { t(e1); });
    run("X", [] { t(X()); });
    run("deep", [] { deep(5); });
    run("ctor", [] { Ctor c(true); });
    run("std", [] { fn(); });
    run("dtor", [] {
        Dtor d;
        throw 9;
    });
    run("rethrow", [] {
        try {
            throw 8;
        } catch (int &i) {
            i++;
            Log l("r");
            throw;
        }
    });
    run("nested", [] {
        try {
            throw 1;
        } catch (int) {
            try {
                throw 2;
            } catch (int j) {
                printf("%d ", j);
            }
            throw 3.5;
        }
    });
    run("new", [] {
        try {
            operator new(SIZE_MAX / 4);
        } catch (std::bad_alloc &e) {
            printf("%s ", e.what());
            throw;
        }
    });
    run("cast", [] {
        C c;
        A &a = c;
        dynamic_cast<V &>(a);
    });
    run("typeid", [] {
        A *p = 0;
        printf("%s", typeid(*p).name());
    });
    printf("%d\n", with_floats(1.5, 2.5, 77));
    std::exception_ptr p;
    try {
        throw std::out_of_range("oor");
    } catch (...) {
        p = std::current_exception();
    }
    for (int i = 0; i < 2; i++)
        run("eptr", [&] { std::rethrow_exception(p); });
    run("make", [] { std::rethrow_exception(std::make_exception_ptr(42)); });
    try {
        try {
            throw std::logic_error("inner");
        } catch (...) {
            std::throw_with_nested(std::runtime_error("outer"));
        }
    } catch (std::exception &e) {
        printf("%s <- ", e.what());
        try {
            std::rethrow_if_nested(e);
        } catch (std::exception &f) {
            printf("%s\n", f.what());
        }
    }
    try {
        throw C();
    } catch (A a) {
        printf("copy %d\n", a.a);
    }
    try {
        int x = 5;
        throw &x;
    } catch (const int *q) {
        printf("const %d\n", *q);
    }
    printf("left %d\n", std::uncaught_exceptions());
    fflush(stdout);
    std::set_terminate([] {
        printf("bye\n");
        fflush(stdout);
        _Exit(3);
    });
    []() noexcept {
        Log l("n");
        throw 1;
    }();
}
