#include "libc.h"

extern char *optarg;
extern int optind, opterr, optopt;
struct option {
    const char *name;
    int takes;
    int *flag;
    int value;
};
int getopt(int, char *const *, const char *);
int getopt_long(int, char *const *, const char *, const struct option *, int *);
int getopt_long_only(int, char *const *, const char *, const struct option *, int *);
int fflush(void *);
int dup2(int, int);

int loud;
const struct option names[] = {
    { "all", 0, 0, 'a' }, { "also", 1, 0, 'A' }, { "file", 1, 0, 'f' },
    { "level", 2, 0, 'l' }, { "loud", 0, &loud, 7 }, { 0 },
};

void walk(int kind, const char *letters, char **arguments)
{
    int count = 0, c, which;
    while (arguments[count])
        count++;
    printf("-- %s\n", letters);
    optind = 0;
    loud = 0;
    do {
        which = -1;
        fflush(0);
        c = kind == 0   ? getopt(count, arguments, letters)
            : kind == 1 ? getopt_long(count, arguments, letters, names, &which)
                        : getopt_long_only(count, arguments, letters, names, &which);
        printf("%d %d '%s' %d %d %d\n", c, optind, optarg ? optarg : "", c == '?' ? optopt : 0, which, loud);
    } while (c != -1);
    for (int i = 1; i < count; i++)
        printf("[%s]", arguments[i]);
    puts("");
}
#define WALK(kind, letters, ...) walk(kind, letters, (char *[]) { "prog", __VA_ARGS__, 0 })

int main(void)
{
    fflush(0);
    dup2(1, 2);
    WALK(0, "ab:c::", "-a", "one", "-bval", "-b", "val", "-c", "-cx", "two", "--", "-a");
    WALK(0, "+ab:", "-a", "one", "-a");
    WALK(0, "-ab:", "one", "-a", "two");
    WALK(0, "ab:", "-x", "-b");
    WALK(0, ":ab:", "-x", "-b");
    WALK(1, "af:l::", "rest", "--all", "--file", "x", "--file=y", "--level", "--level=3", "--loud", "-f", "z", "-l9");
    WALK(1, "a", "--al", "--fi=1", "--none", "--all=1", "--file");
    WALK(2, "af:", "-all", "-file", "x", "-a", "-lo", "-zz", "end");
    return 0;
}
