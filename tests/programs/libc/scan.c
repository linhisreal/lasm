#include "libc.h"

double strtod(const char *, char **);
float strtof(const char *, char **);
long double strtold(const char *, char **);
double atof(const char *);
int sscanf(const char *, const char *, ...);
extern int *__errno_location(void);

static const char *const numbers[] = { "0", "-0", " 1.5x", "1e+", "0x1.8p3", "0x.p1", "infinity", "-inF",
    "nan", ".", "-.5e2", "1e400", "1e-400", "2.4703282292062327e-324", "2.4703282292062328e-324",
    "2.2250738585072011e-308", "1.7976931348623157e308", "9007199254740993",
    "9007199254740993.00000000000000000000000000000001", "3.1415926535897932384626433832795",
    "16777217", "16777217.0000000000001", "3.4028235677973366e38", "1.4e-45", "0x1.fffffefp0",
    "123456789012345678901234567890", "0.1", "1e23", "8.5e-5" };

int main(void)
{
    for (int i = 0; i < sizeof numbers / sizeof *numbers; i++) {
        const char *s = numbers[i];
        char *end;
        *__errno_location() = 0;
        double d = strtod(s, &end);
        int e = *__errno_location();
        printf("%s: %d %d", s, (int)(end - s), e);
        if (d != d) {
            puts(" nan");
            continue;
        }
        float f = strtof(s, 0);
        printf(" %.17g %a %.9g", d, d, f);
        // AArch32's long double has no more room than its double.
        e ? puts("") : printf(" %.15Lg\n", strtold(s, 0));
    }
    printf("%g\n", atof("-12.75abc"));

    int a = 0, b = 0, c = 0, n;
    char name[16] = "", rest[16] = "";
    short h;
    signed char tiny;
    long w;
    i64 big;
    float f;
    double d;
    long double l;
    printf("%d", sscanf("12, -34 0x1f", "%d, %d %i", &a, &b, &c));
    printf(" %d %d %d\n", a, b, c);
    printf("%d", sscanf("part-07: 98.5% done", "%[a-z]-%2d: %f%% %n%15s", name, &a, &f, &n, rest));
    printf(" %s %d %g %d %s\n", name, a, f, n, rest);
    printf("%d", sscanf("077 ff 70000 300 -5", "%o %x %hd %hhd %ld", &a, &b, &h, &tiny, &w));
    printf(" %d %d %d %d %ld\n", a, b, h, tiny, w);
    printf("%d", sscanf("-9223372036854775808 1e-3 2.5e10 7", "%lld%lf%Lf%*d", &big, &d, &l));
    printf(" %lld %g %Lg\n", big, d, l);
    printf("%d %d %d %d\n", sscanf("", "%d", &a), sscanf("x", "%d", &a), sscanf("5 x", "%d %d", &a, &b),
        sscanf("1e+", "%lf", &d));
    name[3] = 0;
    printf("%d", sscanf("a b", "%3c", name));
    printf(" %s\n", name);
    printf("%d", sscanf("key=[v]alue", "%[^=]=%[][v]%s", name, rest, rest + 8));
    printf(" %s %s %s\n", name, rest, rest + 8);
    return 0;
}
