// exit: 0
#define _Noreturn [[noreturn]]
extern "C" {
#include "libc.h"
}
// <new> and <typeinfo>, for compilers that come without them.
namespace std {
enum class align_val_t : size_t {};
struct nothrow_t {
};
extern const nothrow_t nothrow;
typedef void (*new_handler)();
new_handler set_new_handler(new_handler) noexcept;
class type_info {
public:
    virtual ~type_info();
    const char *name() const { return text; }
    bool operator==(const type_info &other) const { return text == other.text || !strcmp(text, other.text); }

protected:
    const char *text;
};
}
void *operator new(size_t, const std::nothrow_t &) noexcept;
void *operator new[](size_t, const std::nothrow_t &) noexcept;

int alive;
struct Shape {
    Shape() { alive++; }
    virtual ~Shape() { alive--; }
    virtual int area() const = 0;
};
struct Named {
    const char *name;
    explicit Named(const char *n) : name(n) {}
    virtual ~Named() { printf("bye %s\n", name); }
};
struct Square : Shape {
    int side;
    explicit Square(int n) : side(n) {}
    int area() const override { return side * side; }
};
struct Label : Square, Named {
    Label(int n, const char *text) : Square(n), Named(text) {}
};
struct Root {
    int value = 7;
    virtual ~Root() {}
};
struct Left : virtual Root {
    int left = 1;
};
struct Right : virtual Root {
    int right = 2;
};
struct Both : Left, Right {
};
struct Twice1 : Shape {
    int area() const override { return 1; }
};
struct Twice2 : Shape {
    int area() const override { return 2; }
};
struct Two : Twice1, Twice2 {
};
struct Hidden : private Root {
    int x = 3;
    Root *root() { return this; }
    virtual void f() {}
};
struct alignas(64) Wide {
    char room[100];
};

template <class T> struct List {
    T *at = nullptr;
    int count = 0, room = 0;
    ~List() { delete[] at; }
    void add(const T &v)
    {
        if (count == room) {
            T *more = new T[room = room ? room * 2 : 2];
            for (int i = 0; i < count; i++)
                more[i] = at[i];
            delete[] at;
            at = more;
        }
        at[count++] = v;
    }
};

int calls;
char *spare;
void more()
{
    calls++;
    delete[] spare;
    spare = nullptr;
    std::set_new_handler(nullptr);
}

int main()
{
    Shape *shapes[] = { new Square(3), new Label(4, "label"), new Twice1 };
    int sum = 0;
    for (Shape *s : shapes)
        sum += s->area();
    printf("%d %d\n", sum, alive);
    for (Shape *s : shapes) {
        Named *n = dynamic_cast<Named *>(s);
        Square *q = dynamic_cast<Square *>(s);
        Label *l = dynamic_cast<Label *>(s);
        printf("%s %d %d %d\n", n ? n->name : "-", q ? q->side : 0, l == q, typeid(*s) == typeid(Label));
    }
    Named *named = dynamic_cast<Named *>(shapes[1]);
    printf("%d\n", dynamic_cast<Shape *>(named) == shapes[1]);
    printf("%d\n", dynamic_cast<void *>(named) == static_cast<void *>(static_cast<Label *>(shapes[1])));
    for (Shape *s : shapes)
        delete s;
    printf("%d\n", alive);

    Both *both = new Both;
    Root *root = both;
    Left *left = dynamic_cast<Left *>(root);
    Right *right = dynamic_cast<Right *>(left);
    printf("%d %d %d\n", left->left, right->right, dynamic_cast<Both *>(right) == both);
    delete root;
    Two two;
    Shape *first = static_cast<Twice1 *>(&two);
    printf("%d %d\n", dynamic_cast<Twice2 *>(first)->area(), dynamic_cast<Square *>(first) == nullptr);
    Hidden hidden;
    printf("%d\n", dynamic_cast<Hidden *>(hidden.root()) == nullptr);

    List<int> list;
    for (int i = 0; i < 100; i++)
        list.add(i * i);
    printf("%d %d\n", list.at[99], list.count);
    Wide *wide = new Wide[3];
    printf("%d\n", (int)((size_t)wide % 64));
    delete[] wide;
    printf("%s %s %s\n", typeid(int).name(), typeid(const char *).name(), typeid(Both).name());
    printf("%d\n", typeid(int) == typeid(unsigned));

    volatile size_t huge = (size_t)-1 / 2 - 100;
    char *volatile none = new (std::nothrow) char[huge];
    printf("%d\n", none == nullptr);
    spare = new char[100];
    std::set_new_handler(more);
    none = new (std::nothrow) char[huge];
    printf("%d %d\n", none == nullptr, calls);
    return 0;
}
