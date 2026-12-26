#include "base.h"

#define NOINLINE __attribute__((noinline))

typedef struct {
    void *kind;
    const char *name;
} type;
typedef struct {
    type type;
    const type *base;
} derived;
typedef struct {
    type type;
    u32 flags, count;
    struct {
        const type *base;
        long how;
    } of[];
} joined;
enum { VIRTUAL = 1, PUBLIC = 2 };

typedef struct {
    type type;
    u32 flags;
    const type *to;
} pointer;

#define KIND(name) extern void *_ZTVN10__cxxabiv1##name##E[11]
KIND(17__class_type_info);
KIND(20__si_class_type_info);
KIND(21__vmi_class_type_info);
KIND(23__fundamental_type_info);
KIND(17__array_type_info);
KIND(20__function_type_info);
KIND(16__enum_type_info);
KIND(19__pointer_type_info);
KIND(29__pointer_to_member_type_info);

#undef KIND

extern const type _ZTIv, _ZTIDn;
int _ZNKSt9type_infoeqERKS_(const type *a, const type *b);
