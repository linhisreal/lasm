// exit: 0
int printf(const char*,...);
struct N{int k;int v;struct N*next;}; static struct N a={1,10,0},b={2,20,&a};
__attribute__((noinline)) struct N*find(struct N*n,int k){for(;n;n=n->next)if(n->k==k)return n;return 0;}
__attribute__((noinline)) int get(int k){struct N*n=find(&b,k);return n?n->v:((struct N*)0)->v;}
static inline struct N*look(int k){if(k==1)return &a;if(k==2)return &b;return 0;}
__attribute__((noinline)) int two(int k){return look(k)->v;}
int main(){printf("%d %d %d %d\n",get(1),get(2),two(1),two(2));return 0;}
