#include <errno.h>
#include <libintl.h>
#include <locale.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>

typedef struct {
    const char *from, *to;
    int from_size, to_size;
} text;

#define TEXT(a, b) { a, b, sizeof a - 1, sizeof b - 1 }

static void catalogue(const char *folder, const char *language, const char *kind, const char *domain, const text *all, int count, int other)
{
    // The texts have to come sorted. `other` writes the words in the other byte order.
    char path[200];
    mkdir(folder, 0755);
    sprintf(path, "%s/%s", folder, language);
    mkdir(path, 0755);
    sprintf(path, "%s/%s/%s", folder, language, kind);
    mkdir(path, 0755);
    sprintf(path, "%s/%s/%s/%s.mo", folder, language, kind, domain);
    FILE *f = fopen(path, "w");
    const unsigned n = count;
    unsigned head[7] = { 0x950412de, 0, n, 28, 28 + 8 * n, 0, 28 + 16 * n }, at = head[6];
#define WORD(x) (other ? __builtin_bswap32(x) : (x))
    for (int i = 0; i < 7; i++)
        head[i] = WORD(head[i]);
    fwrite(head, 4, 7, f);
    for (int side = 0; side < 2; side++)
        for (int i = 0; i < count; i++) {
            unsigned size = side ? all[i].to_size : all[i].from_size;
            unsigned place[2] = { WORD(size), WORD(at) };
            fwrite(place, 4, 2, f);
            at += size + 1;
        }
    for (int side = 0; side < 2; side++)
        for (int i = 0; i < count; i++)
            fwrite(side ? all[i].to : all[i].from, 1, (side ? all[i].to_size : all[i].from_size) + 1, f);
    fclose(f);
}

static const text french[] = {
    TEXT("", "Content-Type: text/plain; charset=UTF-8\nPlural-Forms: nplurals=2; plural=(n > 1);\n"),
    TEXT("Good \"day\"\n", "Bonne \"journ\303\251e\"\n"),
    TEXT("Open", "Ouvrir"),
    TEXT("door\004Open", "Ouverte"),
    TEXT("one file\0%d files", "un fichier\0%d fichiers"),
};
static const text polish[] = {
    TEXT("", "Content-Type: text/plain; charset=UTF-8\nPlural-Forms: nplurals=3; plural=(n==1 ? 0 : n%10>=2 && n%10<=4 && (n%100<10 || n%100>=20) ? 1 : 2);\n"),
    TEXT("one file\0%d files", "plik\0%d pliki\0%d plik\303\263w"),
};
static const text slovene[] = {
    TEXT("", "Content-Type: text/plain; charset=UTF-8\nPlural-Forms: nplurals=4; plural=(n%100==1 ? 1 : n%100==2 ? 2 : n%100==3 || n%100==4 ? 3 : 0);\n"),
    TEXT("Close", "Zapri"),
    TEXT("one file\0%d files", "%d datotek\0%d datoteka\0%d datoteki\0%d datoteke"),
};
static const text canadian[] = { TEXT("", "Content-Type: text/plain; charset=UTF-8\n"), TEXT("Open", "Ouvrir (CA)") };
static const text times[] = { TEXT("", "Content-Type: text/plain; charset=UTF-8\n"), TEXT("Open", "Heure") };

static void counts(void)
{
    static const int all[] = { 0, 1, 2, 3, 4, 5, 11, 12, 21, 22, 25, 101, 103, 112, 122 };
    for (unsigned i = 0; i < sizeof all / sizeof *all; i++) {
        printf(ngettext("one file", "%d files", all[i]), all[i]);
        printf("|");
    }
    puts("");
}

int main(void)
{
    catalogue("texts", "fr", "LC_MESSAGES", "tool", french, 5, 0);
    catalogue("texts", "fr_CA", "LC_MESSAGES", "tool", canadian, 2, 0);
    catalogue("texts", "fr", "LC_TIME", "tool", times, 2, 0);
    catalogue("texts", "pl.utf8", "LC_MESSAGES", "tool", polish, 2, 1);
    catalogue("texts", "sl_SI", "LC_MESSAGES", "tool", slovene, 3, 0);
    catalogue("others", "fr", "LC_MESSAGES", "tool", canadian, 2, 0);

    printf("%s, ", textdomain(NULL));
    printf("%s\n", bindtextdomain("tool", NULL));
    printf("%s, ", bindtextdomain("tool", "texts"));
    printf("%s\n", bindtextdomain("tool", NULL));
    printf("%s, ", textdomain("tool"));
    printf("%s\n", textdomain(NULL));
    printf("%s ", bind_textdomain_codeset("tool", NULL) ? "a set" : "no set");
    printf("%s\n", bind_textdomain_codeset("tool", "UTF-8"));

    const char *plain = "Open";
    printf("%d %s\n", gettext(plain) == plain, gettext(plain));
    counts();

    if (!setlocale(LC_ALL, "fr_FR.UTF-8"))
        puts("no French");
    errno = 5;
    printf("%s, %s, %s%d\n", gettext("Open"), gettext("Close"), gettext("Good \"day\"\n"), errno);
    printf("%s, %s, %s\n", dgettext("tool", "Open"), dgettext("none", "Open"), dcgettext("tool", "Open", LC_TIME));
    printf("%s\n", gettext("door\004Open"));
    printf("%d\n", gettext("") != NULL && strstr(gettext(""), "Plural-Forms") != NULL);
    counts();
    printf("%s\n", dngettext("none", "one", "many", 2));

    if (!setlocale(LC_MESSAGES, "fr_CA.UTF-8"))
        puts("no Canadian French");
    // What it lacks comes from the one for all of French.
    printf("%s, %s", gettext("Open"), gettext("Good \"day\"\n"));
    if (!setlocale(LC_MESSAGES, "pl_PL.UTF-8"))
        puts("no Polish");
    counts();
    if (!setlocale(LC_MESSAGES, "sl_SI.UTF-8"))
        puts("no Slovene");
    counts();

    setenv("LANGUAGE", "xx:pl:sl_SI:fr", 1);
    setlocale(LC_MESSAGES, "fr_FR.UTF-8");
    printf("%s, %s, %s", gettext("Open"), gettext("Close"), gettext("Good \"day\"\n"));
    counts();
    setenv("LANGUAGE", "C:fr", 1);
    // glibc remembers its last answers until something is bound.
    bindtextdomain("tool", "others");
    bindtextdomain("tool", "texts");
    setlocale(LC_MESSAGES, "fr_FR.UTF-8");
    printf("%s\n", gettext("Open"));
    unsetenv("LANGUAGE");
    setlocale(LC_MESSAGES, "fr_FR.UTF-8");
    bindtextdomain("tool", "others");
    printf("%s\n", gettext("Open"));
    setlocale(LC_ALL, "C");
    printf("%s\n", gettext("Open"));
}
