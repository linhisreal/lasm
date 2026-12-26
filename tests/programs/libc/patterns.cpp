#include <errno.h>
#include <fcntl.h>
#include <ftw.h>
#include <glob.h>
#include <iconv.h>
#include <locale.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <sys/un.h>
#include <syslog.h>
#include <unistd.h>
#include <wordexp.h>
#include <algorithm>
#include <string>
#include <vector>

static void make(const char *path) { close(open(path, O_CREAT | O_WRONLY, 0644)); }

static void globs(const char *pattern, int flags)
{
    glob_t g = {};
    int bad = glob(pattern, flags, 0, &g);
    printf("%s %d:", pattern, bad);
    for (size_t i = 0; !bad && i < g.gl_pathc; i++)
        printf(" %s", g.gl_pathv[i]);
    printf("\n");
    if (!bad)
        globfree(&g);
}

static void words(const char *s, int flags)
{
    wordexp_t w;
    int bad = wordexp(s, &w, flags);
    printf("%s %d:", s, bad);
    for (size_t i = 0; !bad && i < w.we_wordc; i++)
        printf(" [%s]", w.we_wordv[i]);
    printf("\n");
    if (!bad)
        wordfree(&w);
}

static std::vector<std::string> seen;
static std::string top;
static int tell(const char *path, const struct stat *s, int kind, struct FTW *at)
{
    char line[300], here[200];
    getcwd(here, sizeof here);
    snprintf(line, sizeof line, "%s kind %d base %d level %d folder %d in %s", path, kind, at->base, at->level, S_ISDIR(s->st_mode), here + top.size());
    seen.push_back(line);
    return 0;
}
static int skip(const char *path, const struct stat *, int kind, struct FTW *at)
{
    seen.push_back(path);
    return !strcmp(path + at->base, "x") ? FTW_SKIP_SUBTREE : FTW_CONTINUE;
}
static int older(const char *path, const struct stat *s, int kind)
{
    seen.push_back(std::string(path) + " " + std::to_string(kind) + " " + std::to_string(kind == FTW_F ? (int)s->st_size : 0));
    return 0;
}
static int stops(const char *, const struct stat *, int kind) { return kind == FTW_F ? 42 : 0; }
static void show(const char *what, int done)
{
    printf("%s %d\n", what, done);
    std::sort(seen.begin(), seen.end());
    for (auto &line : seen)
        printf("  %s\n", line.c_str());
    seen.clear();
}

static void convert(const char *to, const char *from, const char *s, size_t n, size_t room = 100)
{
    iconv_t cd = iconv_open(to, from);
    printf("%s>%s", from, to);
    if (cd == (iconv_t)-1) {
        printf(" %s\n", strerror(errno));
        return;
    }
    char out[100], *in = (char *)s, *at = out;
    size_t done = iconv(cd, &in, &n, &at, &room);
    int bad = done == (size_t)-1 ? errno : 0;
    printf(" %d %s left %d:", (int)done, bad ? strerror(bad) : "-", (int)n);
    for (char *p = out; p < at; p++)
        printf(" %02x", (unsigned char)*p);
    printf("\n");
    iconv_close(cd);
}
#define CONVERT(to, from, s, ...) convert(to, from, s, sizeof s - 1, ##__VA_ARGS__)

static void logs()
{
    openlog("lasm", LOG_PERROR, LOG_USER);
    dup2(1, 2);
    syslog(LOG_INFO, "hello %d", 5);
    printf("mask %d\n", setlogmask(LOG_UPTO(LOG_WARNING)));
    syslog(LOG_INFO, "not this");
    errno = ENOENT;
    syslog(LOG_ERR, "why: %m");
    std::string much(1500, 'x');
    much[1499] = '!';
    syslog(LOG_ERR, "%s", much.c_str());
    closelog();
}

int main()
{
    setvbuf(stdout, 0, _IONBF, 0);
    char folder[] = "/tmp/lasm-patternsXXXXXX";
    mkdtemp(folder);
    chdir(folder);
    top = folder;
    for (const char *path : { "a", "a/x", "a/x/y", "b", ".hid" })
        mkdir(path, 0755);
    for (const char *path : { "a/f1", "a/f2.c", "a/x/f1", "a/x/y/z", "b/f1", ".dot", "c.c", "d.c", "q s", "[x]" })
        make(path);
    symlink("a", "la");
    symlink("nowhere", "dang");
    FILE *f = fopen("c.c", "w");
    fputs("int main;\n", f);
    fclose(f);

    globs("*", 0);
    globs("*", GLOB_MARK);
    globs(".*", 0);
    globs("*/f?", 0);
    globs("*/*/", 0);
    globs("[a-c]*.c", 0);
    globs("{d,c}.c", GLOB_BRACE);
    globs("{a,b}/{f1,x/*}", GLOB_BRACE);
    globs("none*", 0);
    globs("none*", GLOB_NOCHECK);
    globs("none", GLOB_NOMAGIC);
    globs("\\[x\\]", 0);
    globs("./a/../b/*", 0);
    setenv("HOME", "/tmp/home", 1);
    globs("~/nothing", GLOB_TILDE | GLOB_NOCHECK);
    glob_t g;
    g.gl_offs = 2;
    glob("*.c", GLOB_DOOFFS, 0, &g);
    glob("b/*", GLOB_DOOFFS | GLOB_APPEND, 0, &g);
    printf("append %d %d %s %s\n", (int)g.gl_pathc, g.gl_pathv[0] == 0, g.gl_pathv[2], g.gl_pathv[4]);
    globfree(&g);

    setenv("X", "one two", 1);
    unsetenv("NO");
    words("a 'b c' \"$X\" $X", 0);
    words("*.c \"*.c\"", 0);
    words("~/bin ${NO:-other} ${X%% *} ${#X} $((2 * (3 + 4)))", 0);
    words("$(echo from; echo shell) `echo old`", 0);
    words("$(echo no)", WRDE_NOCMD);
    words("$NO", WRDE_UNDEF);
    words("a | b", 0);
    words("'open", 0);
    words("", 0);

    symlink("../..", "a/x/up");
    show("nftw", nftw("a", tell, 8, FTW_PHYS));
    show("depth", nftw("./a/", tell, 8, FTW_PHYS | FTW_DEPTH | FTW_CHDIR));
    show("moves", nftw("a", tell, 8, FTW_PHYS | FTW_CHDIR));
    show("follows", nftw("dang", tell, 8, 0));
    show("skips", nftw("a", skip, 8, FTW_PHYS | FTW_ACTIONRETVAL));
    show("ftw", ftw("a/x/y", older, 8));
    show("through links", ftw("la", older, 8));
    show("stops", ftw("a", stops, 8));
    show("missing", ftw("nothing", stops, 8));
    chdir("/");
    printf("%d\n", nftw(folder, [](const char *path, const struct stat *, int, struct FTW *) { return remove(path); }, 8, FTW_PHYS | FTW_DEPTH));
    printf("removed %d\n", access(folder, F_OK));

    CONVERT("UTF-8", "ISO-8859-1", "caf\xe9");
    CONVERT("latin1", "UTF-8", "caf\xc3\xa9");
    CONVERT("UTF-16", "UTF-8", "a\xf0\x9f\x98\x80");
    CONVERT("UTF-8", "UTF-16", "\xfe\xff\0a\xd8\x3d\xde\0");
    CONVERT("UTF-32LE", "UTF-8", "\xe2\x82\xac");
    CONVERT("CP1251", "UTF-8", "\xd0\x9f\xd1\x80\xd0\xb8");
    CONVERT("UTF-8", "KOI8-R", "\xf0\xd2\xc9");
    CONVERT("ASCII", "UTF-8", "caf\xc3\xa9!");
    CONVERT("ASCII//TRANSLIT", "UTF-8", "\xe2\x80\x9cx\xe2\x80\x9d \xe2\x82\xac \xe4\xb8\x80");
    CONVERT("ASCII//IGNORE", "UTF-8", "a\xe4\xb8\x80z");
    CONVERT("UTF-16LE", "UTF-8", "a\xe2\x82");
    CONVERT("UTF-16LE", "UTF-8", "a\xff");
    CONVERT("UTF-16LE", "UTF-8", "abcdef", 5);
    CONVERT("WCHAR_T", "WINDOWS-1252", "\x80");
    CONVERT("nothing", "UTF-8", "");
    setlocale(LC_ALL, "C.UTF-8");
    CONVERT("ASCII//TRANSLIT", "UTF-8", "caf\xc3\xa9");
    logs();
}
