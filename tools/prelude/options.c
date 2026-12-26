#include "base.h"

int fprintf(void *file, const char *format, ...);
size_t strlen(const char *s);
int strncmp(const char *a, const char *b, size_t n);
char *strchr(const char *s, int c);
char *getenv(const char *name);

#define ERRORS ((void *)2)
typedef struct {
    const char *name;
    int takes;
    int *flag;
    int value;
} option;
enum { NONE, NEEDS, MAY };

char *optarg;
int optind = 1, opterr = 1, optopt = '?';
// Where the next letter is, and the arguments passed over so far.
char *__lasm_next_letter;
int __lasm_passed_from, __lasm_passed_to, __lasm_option_order;

INLINE void trade(char **arguments, int from, int middle, int to)
{
    // The arguments passed over go after the options found since.
    for (int i = middle; i < to; i++) {
        char *option = arguments[i];
        int at = from + i - middle;
        for (int j = i; j > at; j--)
            arguments[j] = arguments[j - 1];
        arguments[at] = option;
    }
}

INLINE void exchange(char **arguments)
{
    trade(arguments, __lasm_passed_from, __lasm_passed_to, optind);
    __lasm_passed_from += optind - __lasm_passed_to;
    __lasm_passed_to = optind;
}

__attribute__((noinline)) int __lasm_long_option(int count, char **arguments, const char *letters,
                                                 const option *options, int *which, int alone,
                                                 int loud, const char *prefix)
{
    const char *text = __lasm_next_letter;
    size_t length = 0;
    while (text[length] && text[length] != '=')
        length++;
    const option *found = 0;
    int number = 0, many = 0;
    for (int i = 0; options[i].name; i++)
        if (!strncmp(options[i].name, text, length) && strlen(options[i].name) == length) {
            found = &options[i];
            number = i;
            break;
        }
    if (!found) {
        int total = 0;
        for (int i = 0; options[i].name; i++, total++) {
            const option *o = &options[i];
            if (strncmp(o->name, text, length))
                continue;
            if (!found) {
                found = o;
                number = i;
            } else if (alone || found->takes != o->takes || found->flag != o->flag
                       || found->value != o->value) {
                many = 1;
            }
        }
        if (many) {
            if (loud) {
                fprintf(ERRORS, "%s: option '%s%s' is ambiguous; possibilities:", arguments[0], prefix, text);
                for (int i = 0; i < total; i++) {
                    const option *o = &options[i];
                    if (!strncmp(o->name, text, length)
                        && (o == found || alone || found->takes != o->takes || found->flag != o->flag
                            || found->value != o->value))
                        fprintf(ERRORS, " '%s%s'", prefix, o->name);
                }
                fprintf(ERRORS, "\n");
            }
            __lasm_next_letter += strlen(__lasm_next_letter);
            optind++;
            optopt = 0;
            return '?';
        }
    }
    if (!found) {
        if (alone && arguments[optind][1] != '-' && strchr(letters, *text))
            return -1;
        if (loud)
            fprintf(ERRORS, "%s: unrecognized option '%s%s'\n", arguments[0], prefix, text);
        __lasm_next_letter = 0;
        optind++;
        optopt = 0;
        return '?';
    }
    optind++;
    __lasm_next_letter = 0;
    if (text[length]) {
        if (found->takes == NONE) {
            if (loud)
                fprintf(ERRORS, "%s: option '%s%s' doesn't allow an argument\n", arguments[0], prefix, found->name);
            optopt = found->value;
            return '?';
        }
        optarg = (char *)text + length + 1;
    } else if (found->takes == NEEDS) {
        if (optind >= count) {
            if (loud)
                fprintf(ERRORS, "%s: option '%s%s' requires an argument\n", arguments[0], prefix, found->name);
            optopt = found->value;
            return *letters == ':' ? ':' : '?';
        }
        optarg = arguments[optind++];
    }
    if (which)
        *which = number;
    if (found->flag) {
        *found->flag = found->value;
        return 0;
    }
    return found->value;
}

__attribute__((noinline)) int __lasm_option(int count, char **arguments, const char *letters,
                                            const option *options, int *which, int alone)
{
    int loud = opterr;
    if (count < 1)
        return -1;
    optarg = 0;
    if (optind == 0 || !__lasm_option_order) {
        if (optind == 0)
            optind = 1;
        __lasm_passed_from = __lasm_passed_to = optind;
        __lasm_next_letter = 0;
        __lasm_option_order = *letters == '-' ? '-' : *letters == '+' || getenv("POSIXLY_CORRECT") ? '+' : 'p';
    }
    int order = __lasm_option_order;
    if (*letters == '-' || *letters == '+')
        letters++;
    if (*letters == ':')
        loud = 0;
#define PLAIN(s) ((s)[0] != '-' || !(s)[1])
    if (!__lasm_next_letter || !*__lasm_next_letter) {
        if (__lasm_passed_to > optind)
            __lasm_passed_to = optind;
        if (__lasm_passed_from > optind)
            __lasm_passed_from = optind;
        if (order == 'p') {
            if (__lasm_passed_from != __lasm_passed_to && __lasm_passed_to != optind)
                exchange(arguments);
            else if (__lasm_passed_to != optind)
                __lasm_passed_from = optind;
            while (optind < count && PLAIN(arguments[optind]))
                optind++;
            __lasm_passed_to = optind;
        }
        if (optind != count && arguments[optind][0] == '-' && arguments[optind][1] == '-'
            && !arguments[optind][2]) {
            optind++;
            if (__lasm_passed_from != __lasm_passed_to && __lasm_passed_to != optind)
                exchange(arguments);
            else if (__lasm_passed_from == __lasm_passed_to)
                __lasm_passed_from = optind;
            __lasm_passed_to = count;
            optind = count;
        }
        if (optind == count) {
            if (__lasm_passed_from != __lasm_passed_to)
                optind = __lasm_passed_from;
            return -1;
        }
        char *now = arguments[optind];
        if (PLAIN(now)) {
            if (order == '+')
                return -1;
            optarg = arguments[optind++];
            return 1;
        }
        if (options) {
            if (now[1] == '-') {
                __lasm_next_letter = now + 2;
                return __lasm_long_option(count, arguments, letters, options, which, alone, loud, "--");
            }
            if (alone && (now[2] || !strchr(letters, now[1]))) {
                __lasm_next_letter = now + 1;
                int code = __lasm_long_option(count, arguments, letters, options, which, alone, loud, "-");
                if (code != -1)
                    return code;
            }
        }
        __lasm_next_letter = now + 1;
    }
    char c = *__lasm_next_letter++;
    const char *form = strchr(letters, c);
    if (!*__lasm_next_letter)
        optind++;
    if (!form || c == ':' || c == ';') {
        if (loud)
            fprintf(ERRORS, "%s: invalid option -- '%c'\n", arguments[0], c);
        optopt = c;
        return '?';
    }
    // `W;` in the letters makes `-W name` the same as `--name`.
    int words = form[0] == 'W' && form[1] == ';' && options;
    if (!words && form[1] != ':')
        return c;
    if (!words && form[2] == ':') {
        if (*__lasm_next_letter) {
            optarg = __lasm_next_letter;
            optind++;
        }
        __lasm_next_letter = 0;
        return c;
    }
    if (*__lasm_next_letter) {
        optarg = __lasm_next_letter;
        if (!words)
            optind++;
    } else if (optind == count) {
        if (loud)
            fprintf(ERRORS, "%s: option requires an argument -- '%c'\n", arguments[0], c);
        optopt = c;
        __lasm_next_letter = 0;
        return *letters == ':' ? ':' : '?';
    } else if (words) {
        optarg = arguments[optind];
    } else {
        optarg = arguments[optind++];
    }
    __lasm_next_letter = 0;
    if (words) {
        __lasm_next_letter = optarg;
        optarg = 0;
        return __lasm_long_option(count, arguments, letters, options, which, 0, loud, "-W ");
    }
    return c;
}

int getopt(int count, char *const *arguments, const char *letters)
{
    return __lasm_option(count, (char **)arguments, letters, 0, 0, 0);
}
int getopt_long(int count, char *const *arguments, const char *letters, const option *options, int *which)
{
    return __lasm_option(count, (char **)arguments, letters, options, which, 0);
}
int getopt_long_only(int count, char *const *arguments, const char *letters, const option *options, int *which)
{
    return __lasm_option(count, (char **)arguments, letters, options, which, 1);
}
int __posix_getopt(int count, char *const *arguments, const char *letters)
{
    // `+` in front stops at the first argument that is no option, as POSIX asks.
    if (!__lasm_option_order && *letters != '+' && *letters != '-') {
        __lasm_option_order = '+';
        __lasm_passed_from = __lasm_passed_to = optind += !optind;
    }
    return getopt(count, arguments, letters);
}
