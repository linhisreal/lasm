#include "libc.h"

typedef struct file FILE;
typedef struct folder DIR;
FILE *fopen(const char *, const char *);
FILE *tmpfile(void);
int fclose(FILE *);
int fgetc(FILE *);
int ungetc(int, FILE *);
char *fgets(char *, int, FILE *);
int fprintf(FILE *, const char *, ...);
int fflush(FILE *);
long ftell(FILE *);
void rewind(FILE *);
int remove(const char *);
int rename(const char *, const char *);
char *strerror(int);
int *__errno_location(void);
int open(const char *, int, ...);
int openat(int, const char *, int, ...);
int close(int);
long read(int, void *, size_t);
long write(int, const void *, size_t);
int dup(int);
int dup2(int, int);
int unlink(const char *);
int rmdir(const char *);
int mkdir(const char *, unsigned);
int mkdirat(int, const char *, unsigned);
int unlinkat(int, const char *, int);
int chdir(const char *);
int fchdir(int);
char *getcwd(char *, size_t);
int access(const char *, int);
int chmod(const char *, unsigned);
unsigned umask(unsigned);
int truncate(const char *, long);
int ftruncate(int, long);
int mkstemp(char *);
char *mkdtemp(char *);
DIR *opendir(const char *);
int closedir(DIR *);
void rewinddir(DIR *);
struct dirent64 {
    u64 id;
    i64 next;
    unsigned short length;
    unsigned char kind;
    char name[256];
};
struct dirent64 *readdir64(DIR *);
int scandir64(const char *, struct dirent64 ***, int (*)(const struct dirent64 *),
              int (*)(const struct dirent64 **, const struct dirent64 **));
int alphasort64(const struct dirent64 **, const struct dirent64 **);
#if defined(__arm__)
struct dirent {
    unsigned id, next;
    unsigned short length;
    unsigned char kind;
    char name[256];
};
#else
#define dirent dirent64
#endif
int scandir(const char *, struct dirent ***, int (*)(const struct dirent *),
            int (*)(const struct dirent **, const struct dirent **));
int alphasort(const struct dirent **, const struct dirent **);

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
int fstat(int, struct stat *);

static void said(const char *what, long r)
{
    printf("%s %ld", what, r);
    printf("%s%s\n", r < 0 ? " " : "", r < 0 ? strerror(*__errno_location()) : "");
}
static void put(const char *name, const char *text)
{
    FILE *f = fopen(name, "w");
    fprintf(f, "%s", text);
    fclose(f);
}
static void show(const char *name)
{
    struct stat s;
    int r = stat(name, &s);
    if (r < 0)
        said(name, r);
    else
        printf("%s %o %d %ld\n", name, s.mode, (int)s.links, (s.mode & 0x8000) ? (long)s.size : 0);
}
static int plain(const struct dirent64 *e) { return e->name[0] != '.'; }
static void list(const char *name)
{
    struct dirent64 **all;
    int n = scandir64(name, &all, plain, alphasort64);
    printf("%s has %d:", name, n);
    for (int i = 0; i < n; i++) {
        printf(" %s%s", all[i]->name, all[i]->kind == 4 ? "/" : "");
        free(all[i]);
    }
    printf("\n");
    free(all);
}

static int late(const struct dirent *e) { return e->name[0] > 'a'; }
static void list_late(const char *name)
{
    struct dirent **all;
    int n = scandir(name, &all, late, alphasort);
    printf("%s has %d late:", name, n);
    for (int i = 0; i < n; i++) {
        printf(" %s%s", all[i]->name, all[i]->kind == 4 ? "/" : "");
        free(all[i]);
    }
    printf("\n");
    free(all);
}

static void folders(void)
{
    said("mkdir", mkdir("a", 0777));
    said("again", mkdir("a", 0777));
    said("no parent", mkdir("x/y", 0777));
    said("inside", mkdir("a/b", 0750));
    put("a/one", "1");
    put("a/two", "22");
    said("in a file", mkdir("a/one/c", 0777));
    list("a");
    list_late("a");
    show("a");
    show("a/b");
    show("a/two");
    show("a/./b/../one");
    show("a/three");
    show("a/one/");
    said("not empty", rmdir("a"));
    said("a file", rmdir("a/one"));
    said("a folder", unlink("a/b") < 0);
    said("dot", rmdir("a/."));

    int fd = open("a", 0);
    char c;
    said("read a folder", read(fd, &c, 1));
    said("write to one", open("a", 1));
    int in = openat(fd, "one", 0);
    said("openat", read(in, &c, 1));
    said("mkdirat", mkdirat(fd, "c", 0777));
    said("unlinkat", unlinkat(fd, "c", 0x200));
    said("at a file", openat(in, "one", 0));
    said("no such", openat(99, "one", 0));
    close(in);
    close(fd);

    DIR *d = opendir("a");
    int n = 0;
    while (readdir64(d))
        n++;
    rewinddir(d);
    while (readdir64(d))
        n++;
    said("entries", n);
    said("closedir", closedir(d));
    said("opendir", opendir("a/one") ? 0 : -1);

    char *start = getcwd(0, 0), here[256];
    said("chdir", chdir("a/b"));
    getcwd(here, sizeof here);
    printf("%s\n", strstr(here, "/a/b"));
    said("short", getcwd(here, 3) ? 0 : -1);
    put("three", "333");
    show("../b/three");
    said("up", chdir("../.."));
    said("nowhere", chdir("nowhere"));
    list("a/b");

    said("into itself", rename("a", "a/b/a"));
    said("file to folder", rename("a/one", "a/b"));
    said("folder to file", rename("a/b", "a/one"));
    said("move", rename("a/b", "moved"));
    list("a");
    list("moved");
    said("remove", remove("moved/three"));
    said("remove", remove("moved"));
    free(start);
}

static void permissions(void)
{
    put("locked", "text");
    said("chmod", chmod("locked", 0444));
    said("write", open("locked", 1));
    said("read", open("locked", 0) < 0);
    said("access", access("locked", 4));
    said("access", access("locked", 2));
    said("access", access("missing", 0));
    said("shut", chmod("a", 0500));
    said("create", open("a/new", 0101, 0600));
    said("unlink", unlink("a/two"));
    chmod("a", 0600);
    said("inside", open("a/two", 0));
    chmod("a", 0700);
    printf("%o", umask(077));
    close(open("mine", 0101, 0666));
    printf(" %o\n", umask(022));
    show("mine");
    unlink("mine");
    unlink("locked");
    unlink("a/one");
    unlink("a/two");
    said("rmdir", rmdir("a"));
}

static void temporary(void)
{
    char name[] = "tXXXXXX", dir[] = "dXXXXXX", bad[] = "tXXXXX", text[16] = "";
    FILE *f = tmpfile();
    fprintf(f, "scratch");
    rewind(f);
    fgets(text, sizeof text, f);
    printf("%s %ld\n", text, ftell(f));
    for (const char *s = "cba"; *s; s++)
        ungetc(*s, f);
    printf("%ld", ftell(f));
    printf(" %c", fgetc(f));
    printf("%c", fgetc(f));
    printf("%c", fgetc(f));
    printf(" %d\n", fgetc(f));
    fclose(f);
    int fd = mkstemp(name);
    show(strcmp(name, "tXXXXXX") ? "missing" : name);
    struct stat s;
    fstat(fd, &s);
    printf("%o %d\n", s.mode, (int)s.size);
    write(fd, "0123456789", 10);
    said("shorter", ftruncate(fd, 4));
    said("longer", ftruncate(fd, 6));
    int twin = dup(fd);
    write(twin, "z", 1);
    fstat(fd, &s);
    printf("%d", (int)s.size);
    printf(" %d\n", dup2(fd, 20));
    close(fd);
    close(twin);
    said("still open", ftruncate(20, 2));
    close(20);
    said("closed", ftruncate(20, 2));
    said("by name", truncate(name, 1));
    unlink(name);
    said("folder", mkdtemp(dir) ? 0 : -1);
    said("rmdir", rmdir(dir));
    said("bad name", mkstemp(bad));
}

int main(void)
{
    folders();
    permissions();
    temporary();
    return 0;
}
