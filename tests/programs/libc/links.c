#include "libc.h"

typedef struct file FILE;
typedef struct folder DIR;
FILE *fopen(const char *, const char *);
int fclose(FILE *);
char *fgets(char *, int, FILE *);
int fputs(const char *, FILE *);
int remove(const char *);
int rename(const char *, const char *);
char *strerror(int);
int *__errno_location(void);
#define errno (*__errno_location())
int open(const char *, int, ...);
int unlink(const char *);
int rmdir(const char *);
int mkdir(const char *, unsigned);
int chdir(const char *);
char *getcwd(char *, size_t);
char *mkdtemp(char *);
int link(const char *, const char *);
int linkat(int, const char *, int, const char *, int);
int symlink(const char *, const char *);
int symlinkat(const char *, int, const char *);
long readlink(const char *, char *, size_t);
long readlinkat(int, const char *, char *, size_t);
char *realpath(const char *, char *);
DIR *opendir(const char *);
int closedir(DIR *);
int dirfd(DIR *);
struct dirent64 {
    u64 id;
    i64 next;
    unsigned short length;
    unsigned char kind;
    char name[256];
};
int scandir64(const char *, struct dirent64 ***, int (*)(const struct dirent64 *),
              int (*)(const struct dirent64 **, const struct dirent64 **));
int alphasort64(const struct dirent64 **, const struct dirent64 **);

#if defined(__arm__)
// `struct stat` for 32-bit times and sizes.
struct stat {
    u64 device;
    unsigned pad, id, mode, links, user, group;
    u64 special;
    unsigned more, size, block, blocks, times[8];
};
#else
struct stat {
    u64 device, id;
#if defined(__x86_64__)
    u64 links;
    unsigned mode, user, group, pad;
    u64 special;
#else
    unsigned mode, links, user, group;
    u64 special;
#if defined(__aarch64__)
    u64 pad;
#endif
#endif
    i64 size, block, blocks, times[9];
};
#endif
int stat(const char *, struct stat *);
int lstat(const char *, struct stat *);

enum { AT_FDCWD = -100, AT_SYMLINK_FOLLOW = 0x400 };
enum { O_WRONLY = 1, O_CREAT = 0x40, O_EXCL = 0x80 };
#if defined(__arm__) || defined(__aarch64__)
enum { O_DIRECTORY = 0x4000, O_NOFOLLOW = 0x8000 };
#else
enum { O_DIRECTORY = 0x10000, O_NOFOLLOW = 0x20000 };
#endif

static char base[4096];

static void tell(const char *what, long result)
{
    printf("%s: %ld %s\n", what, result < 0 ? -1L : result, result < 0 ? strerror(errno) : "");
}

static void put(const char *path, const char *text)
{
    FILE *f = fopen(path, "w");
    if (!f) {
        tell(path, -1);
        return;
    }
    fputs(text, f);
    fclose(f);
}

static void get(const char *path)
{
    char text[64] = "";
    FILE *f = fopen(path, "r");
    if (!f) {
        tell(path, -1);
        return;
    }
    fgets(text, sizeof text, f);
    fclose(f);
    printf("%s holds \"%s\"\n", path, text);
}

static void kind(const char *path)
{
    struct stat it, self;
    int followed = stat(path, &it), own = lstat(path, &self);
    if (own < 0) {
        tell(path, -1);
        return;
    }
    int folder = (self.mode & 0xF000) == 0x4000;
    printf("%s: %o, links %d, size %d", path, self.mode & 0xF000, folder ? 0 : (int)self.links,
           folder ? 0 : (int)self.size);
    if (followed == 0)
        printf(", leads to %o, same %d\n", it.mode & 0xF000, it.id == self.id);
    else
        printf(", leads nowhere\n");
}

static void where(const char *path)
{
    char *to = realpath(path, 0);
    if (!to) {
        tell(path, -1);
        return;
    }
    printf("%s is %s\n", path, strncmp(to, base, strlen(base)) == 0 ? to + strlen(base) : to);
    free(to);
}

static void target(const char *path)
{
    char to[64];
    long n = readlink(path, to, sizeof to);
    if (n < 0)
        tell(path, -1);
    else
        printf("%s -> %.*s\n", path, (int)n, to);
}

int main(void)
{
    for (int i = -1; i < 136; i++)
        puts(strerror(i));
    char name[] = "/tmp/linksXXXXXX", few[4] = "...";
    if (!mkdtemp(name) || chdir(name) < 0 || !getcwd(base, sizeof base))
        return 1;

    put("one", "first");
    tell("link", link("one", "two"));
    tell("link again", link("one", "two"));
    kind("one");
    put("two", "second");
    get("one");
    tell("unlink", unlink("one"));
    kind("two");
    get("two");
    tell("link gone", link("one", "three"));
    mkdir("dir", 0755);
    tell("link a folder", link("dir", "other"));
    tell("link into", linkat(AT_FDCWD, "two", AT_FDCWD, "dir/inner", 0));
    tell("rename onto itself", rename("two", "dir/inner"));
    kind("two");

    tell("symlink", symlink("two", "soft"));
    tell("symlink again", symlink("two", "soft"));
    tell("symlink nothing", symlink("", "empty"));
    tell("symlink folder", symlink("dir", "way"));
    tell("symlink up", symlink("../way/./inner", "dir/up"));
    tell("symlink round", symlink("round", "round"));
    tell("symlink nowhere", symlink("made", "nowhere"));
    kind("soft"), kind("way"), kind("way/"), kind("dir/up"), kind("round"), kind("nowhere");
    get("soft"), get("way/inner"), get("way/up"), get("round"), get("nowhere");
    target("soft"), target("way"), target("dir/up"), target("two"), target("way/"), target("none");
    tell("readlink short", readlink("dir/up", few, 3));
    puts(few);
    tell("readlink none", readlink("dir/up", few, 0));
    where("soft"), where("way/up"), where("way/../soft"), where("round"), where("nowhere");
    where("two/"), where("two/."), where("/"), where("//tmp/../"), where(""), where("way//"), where("none/..");

    put("soft", "third");
    get("two");
    tell("exclusive", open("nowhere", O_CREAT | O_EXCL | O_WRONLY, 0644));
    put("nowhere", "through");
    get("made");
    tell("open link itself", open("soft", O_NOFOLLOW));
    tell("open link as folder", open("way", O_NOFOLLOW | O_DIRECTORY));
    tell("mkdir on a link", mkdir("way", 0755));
    tell("rmdir a link", rmdir("way"));
    tell("rmdir through", rmdir("way/"));
    tell("unlink through", unlink("way/"));
    tell("rename a link", rename("soft", "way/moved"));
    target("dir/moved");
    get("dir/moved");
    tell("hard link to a link", link("way", "copy"));
    target("copy");
    kind("copy");
    tell("hard link through", linkat(AT_FDCWD, "nowhere", AT_FDCWD, "real", AT_SYMLINK_FOLLOW));
    kind("real");
    tell("chdir", chdir("way"));
    where(".");

    DIR *here = opendir(".");
    struct dirent64 **all;
    int n = scandir64(".", &all, 0, alphasort64);
    for (int i = 0; i < n; i++)
        printf("%s %d\n", all[i]->name, all[i]->kind);
    tell("readlinkat", readlinkat(dirfd(here), "moved", few, 3));
    tell("symlinkat", symlinkat("up", dirfd(here), "more"));
    target("more");
    closedir(here);

    const char *made[] = { "more", "moved", "up", "inner", "../way", "../copy", "../nowhere", "../made", "../real",
                           "../round", "../two", "../dir" };
    for (int i = 0; i < 12; i++)
        if (remove(made[i]) < 0)
            tell(made[i], -1);
    return rmdir(name) < 0;
}
