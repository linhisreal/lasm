// exit: 0
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <wordexp.h>

static void words(const char *s)
{
    wordexp_t w = {};
    int bad = wordexp(s, &w, 0);
    printf("%s %d:", s, bad);
    for (size_t i = 0; !bad && i < w.we_wordc; i++)
        printf(" [%s]", w.we_wordv[i]);
    printf("\n");
    if (!bad)
        wordfree(&w);
}

int main(int count, char **given)
{
    const char *all[] = {
        "$1", "$2", "$9", "$#", "$@", "$*", "\"$@\"", "\"a$@b\"", "${1}", "${#1}", "${#@}", "${#*}", "${##}",
        "${2:-x}", "${9:-x}", "${1#o}", "${@:-q}", "${10}", "\"${@}\"", "a$@b", "${1:=z}", "${9:=z}", "${#}",
        "${*}", "${1+y}", "${#9}", "\"\"$9", "\"$9\"", "${3%t*}", "${@:=z}", "${*=z}", "${#:-x}", "${#%4}",
        "${@#o}", "\"${@#o}\"", "\"${@:-x}\"", "${@%t}", "${##4}", "${1:?m}", "${9:?m}", "${@+k}", "${9=q}",
        "${09}", "${01}", "\"${1}\"", "${#1:-x}", "${@:?m}", "${1", "${#*%x}", "$1$2",
    };
    freopen("/dev/null", "w", stderr);
    for (const char *s : all)
        words(s);
    if (count > 1) {
        words("\"$*\"");
        printf("%s\n", getenv("9") ? getenv("9") : "unset");
        return 0;
    }
    fflush(stdout);
    unsetenv("9");
    execl("/proc/self/exe", "again", "one", "two  words", "", "t*st", (char *)0);
}
