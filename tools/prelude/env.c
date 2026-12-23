#include "base.h"

extern int __lasm_errno;
void *malloc(size_t n);
void *memcpy(void *to, const void *from, size_t n);
size_t strlen(const char *s);

enum { EINVAL = 22, ENOMEM = 12 };

// Programs start with no variables. The list is malloc's once one is set.
char *__lasm_no_variables[1];
char **environ = __lasm_no_variables;

// Where the variable is in the list, or the end of it.
__attribute__((noinline)) char **__lasm_variable(const char *name, size_t n)
{
    char **at = environ;
    if (!at)
        at = environ = __lasm_no_variables;
    for (; *at; at++) {
        size_t i = 0;
        while (i < n && (*at)[i] == name[i])
            i++;
        if (i == n && (*at)[n] == '=')
            break;
    }
    return at;
}
INLINE size_t named(const char *name)
{
    size_t n = 0;
    while (name && name[n] && name[n] != '=')
        n++;
    return n;
}

char *getenv(const char *name)
{
    size_t n = strlen(name);
    char *at = *__lasm_variable(name, n);
    return at && n ? at + n + 1 : 0;
}
char *secure_getenv(const char *name) { return getenv(name); }

int putenv(char *text)
{
    size_t n = named(text);
    char **at = __lasm_variable(text, n);
    if (*at) {
        *at = text;
        return 0;
    }
    size_t count = at - environ;
    char **list = malloc((count + 2) * sizeof *list);
    if (!list) {
        __lasm_errno = ENOMEM;
        return -1;
    }
    memcpy(list, environ, count * sizeof *list);
    list[count] = text;
    list[count + 1] = 0;
    environ = list;
    return 0;
}

int setenv(const char *name, const char *value, int replace)
{
    size_t n = named(name), size = strlen(value) + 1;
    if (!n || name[n]) {
        __lasm_errno = EINVAL;
        return -1;
    }
    if (!replace && *__lasm_variable(name, n))
        return 0;
    char *text = malloc(n + 1 + size);
    if (!text) {
        __lasm_errno = ENOMEM;
        return -1;
    }
    memcpy(text, name, n);
    text[n] = '=';
    memcpy(text + n + 1, value, size);
    return putenv(text);
}

int unsetenv(const char *name)
{
    size_t n = named(name);
    if (!n || name[n]) {
        __lasm_errno = EINVAL;
        return -1;
    }
    for (char **at = __lasm_variable(name, n); *at; at++)
        at[0] = at[1];
    return 0;
}
int clearenv(void)
{
    environ = __lasm_no_variables;
    return 0;
}
