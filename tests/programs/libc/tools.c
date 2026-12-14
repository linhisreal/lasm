#include "libc.h"

// Each script runs in an empty folder of its own, and what it does natively comes from dash and the GNU tools.
typedef struct file FILE;
int fflush(FILE *);
int fork(void);
int waitpid(int, int *, int);
int execle(const char *, const char *, ...);
int system(const char *);
int mkdir(const char *, unsigned);
int chdir(const char *);
int dup2(int, int);
int open(const char *, int, ...);
_Noreturn void _exit(int);

static const char *const scripts[] = {
    "printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\n"
    "grep -no -- '*a' in; echo $?\n"
    "grep -no -- 'a**' in; echo $?\n"
    "grep -no -- '\\(*a\\)' in; echo $?\n"
    "grep -no -- '^*a' in; echo $?\n"
    "grep -no -- 'a\\{1' in; echo $?\n"
    "grep -no -- 'a\\{2,1\\}' in; echo $?\n"
    "grep -no -- 'a\\{,2\\}' in; echo $?\n"
    "grep -no -- 'a\\{99999\\}' in; echo $?\n"
    "grep -no -- '\\(a' in; echo $?\n"
    "grep -no -- 'a\\)' in; echo $?\n"
    "grep -no -- '[a' in; echo $?\n"
    "grep -no -- '[[:foo:]]' in; echo $?\n"
    "grep -no -- '[z-a]' in; echo $?\n"
    "grep -no -- '\\1' in; echo $?\n"
    "grep -no -- '\\(a\\)\\1' in; echo $?\n"
    "grep -no -- 'a\\' in; echo $?\n"
    "grep -no -- 'a\\|b' in; echo $?\n"
    "grep -no -- '[[.a.]]' in; echo $?\n"
    "grep -no -- 'a^b$c' in; echo $?\n"
    "grep -no -- '\\(^a\\)' in; echo $?\n"
    "grep -no -- '[]a]' in; echo $?\n"
    "grep -no -- '[^]a]' in; echo $?\n"
    "grep -no -- '\\w' in; echo $?\n"
    "grep -no -- '\\W' in; echo $?\n"
    "grep -no -- '\\<a' in; echo $?\n"
    "grep -no -- 'b\\>' in; echo $?\n"
    "grep -no -- '\\bb' in; echo $?\n"
    "grep -no -- '\\Bb' in; echo $?\n"
    "grep -no -- '^$' in; echo $?\n"
    "grep -no -- '$c' in; echo $?\n"
    "grep -no -- '[[:alpha:]]\\+' in; echo $?\n"
    "grep -no -- '[a\\]' in; echo $?\n"
    "grep -no -- '\\*' in; echo $?",
    "printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\n"
    "grep -Eno -- 'a{1' in; echo $?\n"
    "grep -Eno -- 'a{2,1}' in; echo $?\n"
    "grep -Eno -- '(|a)b' in; echo $?\n"
    "grep -Eno -- '(a|ab)(c|bcd)?' in; echo $?\n"
    "grep -Eno -- '(a+)\\1' in; echo $?\n"
    "grep -Eno -- '^(a|b)+$' in; echo $?\n"
    "grep -Eno -- 'd\\{1\\}' in; echo $?\n"
    "grep -Eno -- 'a?b' in; echo $?\n"
    "grep -Eno -- '[ab]{2}' in; echo $?\n"
    "grep -Eno -- 'a++' in; echo $?\n"
    "grep -Eno -- '((a)' in; echo $?\n"
    "grep -Eno -- '.*' in; echo $?",
    "printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\n"
    "sed -E 's/a{1/<&>/g' in\n"
    "sed -E 's/a{2,1}/<&>/g' in\n"
    "sed -E 's/(|a)b/<&>/g' in\n"
    "sed -E 's/(a|ab)(c|bcd)?/<&>/g' in\n"
    "sed -E 's/(a+)\\1/<&>/g' in\n"
    "sed -E 's/^(a|b)+$/<&>/g' in\n"
    "sed -E 's/d\\{1\\}/<&>/g' in\n"
    "sed -E 's/a?b/<&>/g' in\n"
    "sed -E 's/[ab]{2}/<&>/g' in\n"
    "sed -E 's/a++/<&>/g' in\n"
    "sed -E 's/((a)/<&>/g' in\n"
    "sed -E 's/.*/<&>/g' in",
    "printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\n"
    "sed 's/a/b' in; echo $?\n"
    "sed 's/a/b/k' in; echo $?\n"
    "sed 'k' in; echo $?\n"
    "sed 's/\\(a/b/' in; echo $?\n"
    "sed 's/a/\\1/' in; echo $?\n"
    "sed 'y/ab/c/' in; echo $?\n"
    "sed '1,2' in; echo $?\n"
    "sed '3q5x' in; echo $?\n"
    "sed 'p;}' in; echo $?\n"
    "sed '{p' in; echo $?\n"
    "sed 'a' in; echo $?\n"
    "sed ':' in; echo $?\n"
    "sed 'b foo' in; echo $?\n"
    "sed 's/a/b/0' in; echo $?\n"
    "sed 's/a/b/gg' in; echo $?\n"
    "sed '/a' in; echo $?\n"
    "sed '1!!p' in; echo $?\n"
    "sed '0p' in; echo $?\n"
    "sed '//p' in; echo $?\n"
    "sed '1,2q' in; echo $?",
    "printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\n"
    "sed '1d' in; echo $?\n"
    "sed '$d' in; echo $?\n"
    "sed '/a/!d' in; echo $?\n"
    "sed '0,/a/d' in; echo $?\n"
    "sed '/ab/,/c/p' in; echo $?\n"
    "sed '2,+1d' in; echo $?\n"
    "sed '1~2d' in; echo $?\n"
    "sed '2,~3d' in; echo $?\n"
    "sed '1!G;h;$!d' in; echo $?\n"
    "sed 'n;d' in; echo $?\n"
    "sed '$!N;P;D' in; echo $?\n"
    "sed ':a;N;$!ba;s/\\n/ /g' in; echo $?",
    "printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\n"
    "sed 'x;p;x' in; echo $?\n"
    "sed 's/a/X/2g' in; echo $?\n"
    "sed 's/a*/X/g' in; echo $?\n"
    "sed 's/b*/-/2' in; echo $?\n"
    "sed 's/\\(.\\)\\(.*\\)/\\2\\1/' in; echo $?\n"
    "sed 's/\\w\\+/\\u&/g' in; echo $?\n"
    "sed 's/.*/\\U&\\E!/' in; echo $?\n"
    "sed 's,a\\,b,x,' in; echo $?\n"
    "sed 'l' in; echo $?\n"
    "sed 'l 5' in; echo $?\n"
    "sed 'a foo' in; echo $?\n"
    "sed 'i\\\n"
    "foo' in; echo $?",
    "printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\n"
    "sed '2,3c\\\n"
    "z' in; echo $?\n"
    "sed 'a hello\\tworld' in; echo $?\n"
    "sed 'y/abc/xyz/' in; echo $?\n"
    "sed '2q3' in; echo $?\n"
    "sed '2Q' in; echo $?\n"
    "sed 'R in' in; echo $?\n"
    "sed 's/a/b/w out' in; echo $?\n"
    "sed '/b/{s//X/;p}' in; echo $?\n"
    "sed '2{p;q}' in; echo $?\n"
    "sed 's/a/\\\n"
    "/' in; echo $?\n"
    "sed 's/x/y/;ta;s/^/n/;:a' in; echo $?\n"
    "sed 'N;N;s/\\n/+/g' in; echo $?",
    "printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\n"
    "sed '$!{h;d};H;x' in; echo $?\n"
    "sed 's/[/*]/s/' in; echo $?\n"
    "sed 's/\\x61/Q/' in; echo $?\n"
    "sed 's/a/\\&/' in; echo $?\n"
    "sed '\\,a,d' in; echo $?\n"
    "sed '/A/Id' in; echo $?\n"
    "sed 'N;s/^a/X/Mg' in; echo $?\n"
    "sed 'N;s/$/X/Mg' in; echo $?\n"
    "sed '=' in; echo $?\n"
    "sed 'N;N;2,4p' in; echo $?\n"
    "sed 'e echo hi' in; echo $?\n"
    "sed 's/.*/echo \"&\"/e' in; echo $?",
    "printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\n"
    "sed -e 'a\\' -e 'x' in\n"
    "echo 'p;k' > s; sed -f s in; printf 'p\\nk\\n' > s; sed -f s in\n"
    "sed -i.bak s/a/b/g in; cat in in.bak; ls\n"
    "sed -n -i p in; cat in\n"
    "cp in b; sed -s '$d' in b; sed -s -n '$=' in b; sed -n '$=' in b\n"
    "sed p nofile in; echo $?\n"
    "printf 'a\\nb' | sed p; echo; printf 'a' | sed 'a x'; printf 'a' | sed G; printf 'a\\nb' > x; printf 'c\\n' > y; sed '' x y\n"
    "printf 'a\\0b\\0' | sed -z s/^/x/ | tr '\\0' ,\n"
    "sed -n --expression=p in; sed 2>/dev/null; echo $?; sed -k p 2>/dev/null; echo $?",
    "echo 1234567 | sed -e ':a' -e 's/\\(.*[0-9]\\)\\([0-9]\\{3\\}\\)/\\1,\\2/;ta'\n"
    "echo '  x y  ' | sed 's/^[ \\t]*//;s/[ \\t]*$//'\n"
    "seq 10 | sed -e :a -e '$q;N;4,$D;ba'\n"
    "seq 20 | sed -n '5,10{/7/,/9/p}'\n"
    "echo hello | sed 's/l/L/3;s/\\(h\\)\\(e\\)/\\2\\1/'\n"
    "yes | sed 2q",
    "printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\n"
    "grep -c a in; grep -vc a in; grep -l a in in; grep -L a in; echo $?; grep -q zz in; echo $?\n"
    "cp in b; grep a in b; grep -h a in b; grep -H a in; grep -c a in b\n"
    "grep -m 2 -n a in; grep -x ab in; grep -F 'a*' in; grep -i AB in; grep -e ab -e d in; grep 'ab\n"
    "d' in; printf 'ab\\nd\\n' > p; grep -f p in\n"
    "grep -b a in; grep -ob a in; grep -v a in; grep -vo a in; grep -- -x in; echo $?\n"
    "mkdir d; cp in d/x; grep -r ab d; grep ab d; echo $?; grep -s ab d nofile; echo $?; grep ab nofile; echo $?\n"
    "printf 'a\\0b\\nc\\n' | grep a; printf 'a\\0b\\n' | grep -c a; printf 'no end' | grep n\n"
    "grep; echo $?; grep -e; echo $?; grep -k a; echo $?; grep -m x a in; echo $?; grep -A x a in; echo $?",
    "seq 30 | grep -A1 5\n"
    "seq 30 | grep -1 -n 5\n"
    "seq 30 | grep -m1 -A3 5\n"
    "seq 30 | grep -A1 -o 5\n"
    "echo 'foo bar foobar' | grep -ow foo\n"
    "echo 'foobar foo_' | grep -w foo; echo $?\n"
    "echo aab | grep -ow 'a*'\n"
    "yes | grep -q y; echo $?\n"
    "yes | grep -m1 y",
    "echo aabbc | tr a; echo $?\n"
    "echo aabbc | tr -d; echo $?\n"
    "echo aabbc | tr -d a b; echo $?\n"
    "echo aabbc | tr ; echo $?\n"
    "echo aabbc | tr a b c; echo $?\n"
    "echo aabbc | tr z-a b; echo $?\n"
    "echo aabbc | tr a ''; echo $?\n"
    "echo aabbc | tr -k; echo $?\n"
    "echo aabbc | tr '[=a=]' x; echo $?\n"
    "echo aabbc | tr ab '[x*]'; echo $?\n"
    "echo aabbc | tr abc '[x*2]y'; echo $?\n"
    "echo aabbc | tr a-b A-B; echo $?\n"
    "echo aabbc | tr '[:lower:]' '[:upper:]'; echo $?\n"
    "echo aabbc | tr -d a; echo $?\n"
    "echo aabbc | tr -s a; echo $?\n"
    "echo aabbc | tr -s ab x; echo $?\n"
    "echo aabbc | tr -cd a; echo $?\n"
    "echo aabbc | tr -cs a '\\n'; echo $?\n"
    "echo aabbc | tr -ds a b; echo $?\n"
    "echo aabbc | tr -t ab x; echo $?\n"
    "echo aabbc | tr 'a\\142' xy; echo $?\n"
    "echo aabbc | tr a '\\n'; echo $?\n"
    "echo aabbc | tr 'a-' xy; echo $?\n"
    "echo aabbc | tr '[:foo:]' a; echo $?\n"
    "echo aabbc | tr ab '[:upper:]'; echo $?\n"
    "echo aabbc | tr '[:upper:]' '[:digit:]'; echo $?\n"
    "echo aabbc | tr '[:alpha:]' x; echo $?\n"
    "echo aabbc | tr -c '[:alpha:]' xy; echo $?",
    "echo $((9223372036854775807+1)) $((9223372036854775808)) $((99999999999999999999)) $((0xffffffffffffffff)); x=9223372036854775807; echo $((x-1)) $((x*x)) $((x/-3)) $((-x%10)) $((x>>40)) $((x&-256)) $((x^5)) $((~x))\n"
    "echo $((1<<63)) $((1<<64)) $((-8>>1)) $((-1>>63)) $((3037000500*3037000500)) $((-7/2)) $((x>-x)) $((x<-x)) $((0777777777777777777777))\n"
    "[ 9223372036854775807 -gt 9223372036854775806 ]; echo $?; [ 9223372036854775808 -gt 1 ]; echo $?; [ 0x10 -eq 16 ]; echo $?; [ 010 -eq 10 ]; echo $?\n"
    "printf \"%d %u %x %X %o %i\\n\" 9223372036854775807 -1 -1 255 -8 0x7fffffffffffffff; printf \"%d\\n\" 9223372036854775808; echo $?\n"
    "printf \"[%+d][% d][%05d][%-5d][%.3d][%8.3d][%#x][%#o][%08.3d][%.0d]\\n\" 5 5 -42 42 7 -7 255 8 7 0\n"
    "x=9223372036854775808; echo $((x)); echo no",
    "trap \"echo got\" USR1; (sleep 0.1; kill -USR1 $$; sleep 0.2) & wait $!; echo $?; wait; echo $?\n"
    "(sleep 0.1; kill -USR1 $$) & sleep 0.3; echo $?\n"
    "trap \"x=1\" USR1; (sleep 0.1; kill -USR1 $$) & while [ -z \"$x\" ]; do :; done; echo out\n"
    "trap \"echo a\" USR1; trap \"echo b\" USR2; kill -USR2 $$; kill -USR1 $$; echo $(kill -USR2 $$; echo in)\n"
    "f() { kill -USR1 $$; echo in; return 3; }; f; echo $?\n"
    "trap \"return 5\" USR1; f; echo $?\n"
    "trap \"echo child\" CHLD; /bin/true; echo x; trap - CHLD\n"
    "trap \"echo end; exit 7\" TERM; (sleep 0.1; kill $$) & sleep 0.3; echo no",
    "trap \"\" TERM; (kill $$); sh -c 'kill $$; echo alive'; trap - TERM; echo ok\n"
    "sh -c 'trap \"echo t; exit 3\" TERM; sleep 0.3; echo late' & sleep 0.1; kill $!; wait $!; echo $?\n"
    "sleep 5 & kill $!; wait $!; echo $?\n"
    "(kill $$; sleep 1); echo no",
};

int main(void)
{
    char *variables[] = { "PATH=/bin:/usr/bin", "HOME=/tmp", 0 };
    for (int i = 0; i < sizeof scripts / sizeof *scripts; i++) {
        printf("%d:\n", i);
        fflush(0);
        mkdir("w", 0755);
        int id = fork(), status = 0;
        if (!id) {
            chdir("w");
            dup2(open("/dev/null", 0), 0);
            dup2(1, 2);
            execle("/bin/sh", "sh", "-c", scripts[i], (char *)0, variables);
            _exit(99);
        }
        waitpid(id, &status, 0);
        printf("exit %d, signal %d\n", status >> 8 & 255, status & 127);
        fflush(0);
        system("rm -rf w");
    }
    return 0;
}
