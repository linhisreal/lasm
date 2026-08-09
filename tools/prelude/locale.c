#include "base.h"

int strcmp(const char *a, const char *b);

// The C library's `struct lconv`, all of it for the C locale.
typedef struct {
    const char *point, *text[9];
    char number[14];
} conventions;
const conventions __lasm_conventions = {
    ".", { "", "", "", "", "", "", "", "", "" },
    { 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127 }
};
const conventions *localeconv(void) { return &__lasm_conventions; }

// There is one locale, C, and its text is UTF-8.
char *setlocale(int kind, const char *name)
{
    if ((unsigned)kind > 12)
        return 0;
    if (!name || !*name || !strcmp(name, "C") || !strcmp(name, "POSIX"))
        return "C";
    return strcmp(name, "C.UTF-8") && strcmp(name, "C.utf8") ? 0 : "C.UTF-8";
}

int strcoll(const char *a, const char *b) { return strcmp(a, b); }
