// exit: 0
// flags: -mavx2
#include <stddef.h>
void*malloc(size_t);void free(void*);
struct A{void*(*m[8])(size_t);void(*f[4])(void*);}; void init(struct A*a){for(int i=0;i<8;i++)a->m[i]=malloc;for(int i=0;i<4;i++)a->f[i]=free;}
int printf(const char*,...); int puts(const char*);
struct B{int(*p[8])(const char*);}; __attribute__((noinline)) void fill(struct B*b){for(int i=0;i<8;i++)b->p[i]=puts;}
int main(){struct A a;struct B b;init(&a);fill(&b);int s=0;for(int i=0;i<8;i++)s+=a.m[i]==malloc;for(int i=0;i<4;i++)s+=a.f[i]==free;b.p[7]("hey");printf("%d\n",s);return 0;}
