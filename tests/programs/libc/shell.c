#include "libc.h"

// Each script runs in an empty folder of its own, and what it does natively comes from dash.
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
    "echo \"a  b\" 'c  d' e\\ f; x=\"1  2\"; echo $x \"$x\" '$x' \"\\$x \\\\ \\\" \\a\"",
    "IFS=:; x=a:b::c:; for i in $x; do echo \"[$i]\"; done; set -- $x; echo $#",
    "x=\" a b \"; set -- $x; echo $# \"$1\"; set -- \"$x\"; echo $#; set -- \"\"$x\"\"; echo $#; echo $*; IFS=-; echo \"$*\" \"$@\"",
    "set -- a \"b c\" d; for i; do echo $i; done; for i in \"$@\"; do echo \"[$i]\"; done; for i in $@; do echo \"<$i>\"; done; echo \"x$@y\"; echo \"$#\"",
    "unset x; echo ${x:-d} ${x-e} ${x:=f} $x ${x:+g} ${x+h}; x=; echo \"[${x:-d}] [${x-e}] [${x:+g}] [${x+h}]\"; echo ${#x} ; y=hello; echo ${#y}",
    "x=/a/b/c.tar.gz; echo ${x##*/} ${x#*/} ${x%.*} ${x%%.*} ${x%/*} \"${x#/a}\" ${x%\"gz\"}",
    "x='*'; echo \"$x\"; touch a1 a2 b1; echo * a* [ab]1 ?2 nothing* \"*\" $x '*'1; echo .*z; x='a*'; echo $x; set -f; echo $x",
    "if true; then echo y; else echo n; fi; if false; then echo y; elif true; then echo e; fi; if false; then :; fi; echo $?",
    "i=0; while [ $i -lt 5 ]; do i=$((i+1)); [ $i = 2 ] && continue; [ $i = 4 ] && break; echo $i; done; until [ $i = 0 ]; do i=$((i-1)); done; echo $i",
    "for i in 1 2 3; do for j in a b c; do [ $j = b ] && continue 2; [ $i = 3 ] && break 2; echo $i$j; done; done; echo end",
    "case abc in a) echo 1;; a*|b) echo 2;; *) echo 3;; esac; case x in y) ;; esac; echo $?; case '*' in '*') echo star;; esac; case ab in (a[!c]) echo not;; esac",
    "f() { echo \"$1 $#\"; return 3; echo no; }; f a b; echo $?; g() ( x=5; echo $x ); x=1; g; echo $x; h() { x=9; }; h; echo $x",
    "f() { local x=2 y; echo $x \"[$y]\"; x=3; }; x=1; y=7; f; echo $x $y",
    "f() { [ $1 -le 1 ] && { echo 1; return; }; echo $(( $1 * $(f $(($1-1))) )); }; f 6",
    "echo $((1+2*3)) $(( (1+2)*3 )) $((7/2)) $((-7/2)) $((-7%3)) $((1<<4)) $((255>>2)) $((5&3)) $((5|3)) $((5^3)) $((~5)) $((!0)) $((!7)) $((3>2)) $((3<=2)) $((1&&0)) $((1||0)) $((1?2:3)) $((0x1f)) $((010)) $((-3))",
    "x=5; echo $((x+1)) $(($x*2)) $((x+=3)) $x $((x=2)) $((x*=5)) $((x/=3)) $x $((x<<=2)) $((y+1))",
    "echo $((1/0)); echo after",
    "echo $((1+)); echo after",
    "echo $((08)); echo after",
    "echo abc | cat | cat; echo one two | while read a b; do echo \"$b $a\"; done",
    "echo foo > f; cat f; echo bar >> f; cat < f; cat f f | wc -l; wc f; cat nothing; echo $?; cat < nothing; echo $?",
    "cat <<E\nhello $((1+1)) `echo x` $(echo y) \\$z \"q\" 'r'\n  indented\nE",
    "cat <<'E'\nhello $((1+1)) `echo x` \\$z\nE",
    "cat <<-E\n\ttab\n\t\ttwo\n\tE",
    "cat <<A; cat <<B\nfirst\nA\nsecond\nB",
    "x=$(echo a; echo b; echo; echo); echo \"$x\" \"|\"; echo $x; echo \"$(echo \"nested $(echo \"deep\")\")\"",
    "echo `echo a \\`echo b\\``; echo \"`echo \"q\"`\"; x=`false`; echo $?; x=$(exit 5); echo $?",
    "foo; echo $?; ./foo; echo $?; mkdir d; ./d; echo $?; touch e; ./e; echo $?; /nonexist/x; echo $?",
    "printf '#!/bin/sh\\necho script $0 $1 $#\\n' > s; chmod 2>/dev/null; sh s a b; echo 'echo plain $1' > p; sh p q",
    "echo out; echo err >&2; { echo a; echo b >&2; } 2>/dev/null; { echo c; echo d >&2; } >/dev/null",
    "exec 3>f; echo three >&3; exec 3>&-; cat f; echo x >&3; echo $?",
    "exec 4<<E\nline1\nline2\nE\nread a <&4; read b <&4; echo $b $a; exec 4<&-; read c <&4; echo $?",
    "(echo sub; exit 3); echo $?; { echo grp; }; (cd /; pwd); x=1; (x=2); echo $x",
    "! true; echo $?; ! false; echo $?; true && false || echo or; false && echo no; echo $?; true || echo no; echo $?",
    "set -e; false || true; if false; then :; fi; ! true; echo here; false; echo not",
    "set -e; f() { false; echo in; }; f || echo no; f; echo not",
    "set -e; x=$(false); echo not",
    "set -e; (false); echo not",
    "set -e; false | true; echo yes; true | false; echo not",
    "set -u; echo $x; echo not",
    "set -u; echo ${x-ok}; echo \"$@\" $#; echo $1",
    "set -x; x=1; echo $x \"a b\"; y=2 echo z; for i in 1 2; do :; done; echo hi > f; [ 1 = 1 ]",
    "set -- a b c; shift; echo $*; shift 2; echo $#; shift; echo not",
    "x=1; export x; sh -c 'echo $x'; y=2 sh -c 'echo $y'; echo \"[$y]\"; z=3; sh -c 'echo [$z]'; export z=4; sh -c 'echo $z'; unset z; sh -c 'echo [$z]'",
    "readonly r=1; r=2; echo not",
    "readonly r=1; unset r; echo not",
    "trap 'echo bye' EXIT; echo hi; exit 3",
    "trap 'echo bye $?' EXIT; false",
    "trap 'echo bye' EXIT; (echo sub); echo $(echo cs); trap - EXIT; echo e",
    "trap 'echo x' EXIT INT; trap; trap '' TERM; trap",
    "eval 'echo $((1+1))' ';' echo b; x='echo hi'; $x; eval \"y=5\"; echo $y; eval; echo $?",
    "echo 'v=7; echo in $1' > lib; . ./lib; echo $v; . ./nothing; echo not",
    "echo 'return 4; echo no' > lib; . ./lib; echo $?",
    "test 1 -eq 1; echo $?; [ a = b ]; echo $?; [ ! a = b ]; echo $?; [ -z \"\" ]; echo $?; [ -n \"\" ]; echo $?; [ ]; echo $?; [ x ]; echo $?; [ 1 -lt 2 -a 2 -gt 1 ]; echo $?; [ 1 -lt 1 -o 2 -ge 2 ]; echo $?; [ \\( 1 = 1 \\) ]; echo $?",
    "[ a -eq 1 ]; echo $?; [ 1 = 1; echo $?; [ a b ]; echo $?; test a b c; echo $?",
    "touch f; mkdir d; echo x > g; [ -f f ]; echo $?; [ -d d ]; echo $?; [ -e h ]; echo $?; [ -s f ]; echo $?; [ -s g ]; echo $?; [ -r g ]; echo $?; [ -d f ]; echo $?; [ -x d ]; echo $?; [ -L f ]; echo $?",
    "printf '%s-%d-%x-%o-%c|%5s|%-5s|%05d|%.2s\\n' a 10 255 8 xyz ab cd 42 long; printf 'a\\tb\\n'; printf '%s\\n' a b c; printf '%s %s\\n' a b c; printf '%%\\n'; printf '%d\\n' 0x10 010 \"'a\"; printf 'no newline'; echo; printf '%b\\n' 'a\\tb\\0101'; printf '\\101\\n'",
    "printf '%d\\n' abc; echo $?; printf '%d\\n' 12x; echo $?; printf '%s|'; echo; printf '%5.1f %e %g\\n' 3.14159 1000 0.5",
    "echo -n a; echo b; echo 'a\\tb\\nc'; echo 'x\\cy'; echo z; echo -e a; echo -- a; echo '\\0101'",
    "echo \"1 2 3\" | { read a b; echo \"$a|$b\"; }; echo \"a:b:c\" | { IFS=: read x y; echo \"$x|$y\"; }; printf 'a\\\\b\\n' | { read x; echo \"$x\"; }; printf 'a\\\\b\\n' | { read -r x; echo \"$x\"; }; printf 'no nl' | { read x; echo $? $x; }",
    "printf ' a  b  \\n' | { read x; echo \"[$x]\"; }; printf 'a:b:\\n' | { IFS=: read x y; echo \"[$x][$y]\"; }; printf 'a:b::\\n' | { IFS=: read x y; echo \"[$x][$y]\"; }; printf 'a: b :c\\n' | { IFS=' :' read x y z; echo \"[$x][$y][$z]\"; }",
    "printf 'a\\\\\\nb\\n' | { read x; echo \"$x\"; }; printf '\\\\ a b\\n' | { read x y; echo \"[$x][$y]\"; }",
    "while read l; do echo \"> $l\"; done <<E\none\ntwo\nE",
    "while getopts ab:c o -a -b x -cb y rest; do echo \"$o $OPTARG $OPTIND\"; done; shift 0; echo $OPTIND",
    "while getopts :ab: o -x -b; do echo \"$o $OPTARG\"; done",
    "while getopts ab: o -x -b; do echo \"$o $OPTARG\"; done",
    "mkdir -p a/b; cd a/b; echo ${PWD##*/}; cd ..; echo ${PWD##*/}; cd - >/dev/null; echo ${PWD##*/}; cd nowhere; echo $?; cd; echo $?",
    "type cd echo foo f; f() { :; }; type f; command -v cd; command -v f; command -v nothing; echo $?; command echo hi; command -v if",
    "sleep 0.05 & wait $!; echo $?; (exit 7) & wait $!; echo $?; wait; echo $?; wait 9999; echo $?",
    "sh -c 'kill -9 $$'; echo $?; sh -c 'kill -TERM $$'; echo $?; sh -c 'kill -ABRT $$'; echo $?; kill -0 $$; echo $?",
    "sleep 5 & kill $!; wait $!; echo $?",
    "echo $0 $# $-; sh -c 'echo $0 $1 $@' n a b; sh -c 'echo $0'",
    "if then fi",
    "echo a; for; do",
    "echo 'unterminated",
    "echo \"unterm",
    "echo $(echo a",
    "case x in",
    "while true; do echo a; break",
    "echo a ;; b",
    ")",
    "echo a &&",
    "{ echo a; } | { cat; echo b; }; { echo x; } > f; cat f; for i in 1 2; do echo $i; done | cat; if true; then echo t; fi > g; cat g",
    "x=a; x=${x}b; echo ${x}c$x\"d\"; echo a$x; y=$x$x; echo $y; a=1 b=2; echo $a$b; echo ~ | wc -l; HOME=/h; echo ~ ~/x \"~\" a~; x=~/y; echo $x",
    "echo a#b #c; # comment",
    "echo a \\\nb; echo \"a\\\nb\"; echo 'a\\\nb'",
    "x='a b'; case $x in \"a b\") echo q;; esac; case \"$x\" in a\\ b) echo r;; esac; p='a*'; case abc in $p) echo s;; esac; case abc in \"$p\") echo t;; *) echo u;; esac",
    "ls; touch b a; mkdir d; ls; ls -a; ls d; ls nothing; echo $?; ls -d d a; ls -p; ls -1 a d; rm a; ls; rm -r d; ls; rm nothing; echo $?; rm -f nothing; echo $?",
    "mkdir d; mkdir d; echo $?; mkdir -p d/e/f; ls d; rmdir d; echo $?; rmdir d/e/f; ls d/e; cp a b; echo hi > a; cp a b; cat b; mv b c; ls; cp -r d e; ls e; mv a c d; ls d; cp a; echo $?; mv; echo $?",
    "seq 3; seq 2 4; seq 1 2 7; seq 3 -1 1; seq 0 0.5 1; seq 5 | head -2; seq 5 | tail -n 2; seq 5 | tail -n +4; seq 5 | head -n -3; seq 12 | sort | head -4; seq 12 | sort -n | tail -1; seq 3 | sort -r; printf 'b\\na\\nb\\n' | sort -u; seq 100 | wc -l; echo a b c | wc; echo abc | head -c 2",
    "seq 3 | tee f g; cat f g | wc -l; echo x | tee -a f; wc -l f g; basename /a/b.c .c; basename a/; dirname /a/b /a a /a/b/; env -i A=1 env; env -i; FOO=bar env | head -0; env -u FOO true; echo $?",
    "true | exit 3; echo $?; exit 2; echo no",
    "exit foo; echo no",
    "return 3; echo no",
    "break; echo a; continue; echo b",
    "umask 027; umask; umask 022; touch f; ls -l f | head -c 10; echo; umask 077; mkdir d; ls -ld d | head -c 10; echo",
    "x=1; unset x; echo ${x-unset}; f() { echo f; }; unset -f f; f; echo $?; set | head -0; set a b; echo $1; set --; echo $#; set -; echo $#",
    "echo ${x?bad}; echo no",
    "echo ${x:?}; echo no",
    "echo ${x!y}; echo no",
    "x=abcabc; echo ${x#*b} ${x##*b} ${x%b*} ${x%%b*} ${x#z} ${x%} ; echo ${x#[a]} ${x%[!a]}; p=ab; echo ${x#$p} ${x#\"$p\"}",
    "set -- 'a b' c; f() { echo $#; }; f \"$@\"; f $@; f \"$*\"; f \"$@\"x; f; set --; f \"$@\"; f \"$*\"; f x\"$@\"",
    "x=\"a'b\"; echo \"$x\" \"${x}\" \"${y:-\"q r\"}\" ${y:-'s t'} \"${y:-'u'}\"",
    "f() { cat; }; echo piped | f; f <<E\nheredoc\nE",
    "f() { echo $1; } > f; f z; cat f",
    "echo a >/dev/full; echo $?; echo > /dev/null; cat /dev/null; echo $?",
    "echo abc > f; exec < f; read x; echo $x; exec 2>&1; nope; echo $?",
    "exec echo gone; echo no",
    "exec nothing; echo no",
    "true; echo $?; x=$(echo a) true; echo $?; x=$(false) ; echo $?; x=1 y=$x; echo \"[$y]\"",
    "echo \"${x:-$(echo cmd)}\" \"${x:-$((1+1))}\" ${x:-a b}; set -- ${x:-a b \"c d\"}; echo $#",
    "echo a|cat;echo b&&echo c||echo d;(echo e);{ echo f;}",
    "for i in; do echo no; done; echo $?; for i in a b\ndo echo $i\ndone",
    "if [ 1 = 1 ]\nthen\n  echo multi\nelse\n  echo no\nfi",
    "sh -c 'exit 200'; echo $?; sh -c 'exit 300'; echo $?; sh nofile; echo $?; sh -z; echo $?; echo 'echo from stdin $1' | sh -s arg",
    "set -C; echo a > f; echo b > f; echo $?; cat f; echo c >| f; cat f",
    "set -a; q=5; sh -c 'echo $q'; set +a; w=6; sh -c 'echo [$w]'",
    "x=5; [ \"$x\" -gt 3 ] && echo big; [ -z \"$nothing\" ] && echo empty; test -n \"$x\" -a \"$x\" != 6 && echo both",
    "command nothing; echo $?; command exit 3; echo no",
    "hash; wait; echo $?; times | wc -l; ulimit -c 0; echo $?",
    "cat - < /dev/null; echo hi | cat - ; echo x > a; echo y | cat a - a",
    "a=1; a=2 b=$a sh -c 'echo $a $b'; echo $a; a=3 :; echo $a; a=4 true; echo $a; a=5 eval 'echo $a'; echo $a",
    "echo \"$(cat <<E\nin subst $((2*3))\nE\n)\"",
    "x=$(cat <<'E'\nraw $x ' \"\nE\n); echo \"$x\"",
    "alias ll='echo aliased'; ll a",
    "f() { return; }; false; f; echo $?; f() { false; return; }; f; echo $?; f() { :; }; false; f; echo $?",
    "printf '%s\\n' \"$(printf 'a\\n\\n')\" x; printf %s\\\\n 'a b'; printf '%*d|\\n' 5 3; printf '%-+5d|% d|%#x\\n' 3 4 255",
    "echo $(( 2147483647 + 1 )) $(( 4294967296 * 4 )) $((9007199254740991))",
    "ls /nothing/x >f 2>&1; cat f; echo a 1>&2 2>/dev/null; echo b 2>&1 >/dev/null; ( echo c >&2 ) 2>&1 | cat",
    "trap 'echo caught; x=1' TERM\nkill -TERM $$\necho after $x\nkill -0 $$ && echo alive\n"
    "f() { trap 'echo int' INT; kill -INT $$; }; f\n(trap 'echo subexit' EXIT; exit 4); echo $?",
    "fact() { local n=$1; if [ $n -le 1 ]; then echo 1; else echo $((n * $(fact $((n-1))))); fi; }\n"
    "fact 10\ncount() { [ $1 -gt 0 ] && { echo -n \"$1 \"; count $(($1-1)); }; }\ncount 9; echo",
    "mkdir -p src/lib\nfor n in one two three; do echo \"$n file\" > src/$n.txt; done\n"
    "for f in src/*.txt; do b=${f##*/}; mv \"$f\" \"src/lib/${b%.txt}.md\"; done\nls src src/lib\n"
    "cat src/lib/*.md | sort | while read name rest; do printf '%-6s|%s\\n' \"$name\" \"$rest\"; done\n"
    "total=0; for n in 1 2 3 4; do total=$((total + n)); done; echo \"total $total\"\n"
    "rm -rf src; ls | wc -l",
    "case $# in 0) echo none;; esac\ncase \"a b\" in a*b) echo q;; esac\n"
    "case '[' in '[') echo b;; esac\ncase x in [a-w]) echo no;; [!a-w]) echo yes;; esac\n"
    "case ] in []]) echo close;; esac\ncase - in [a-]) echo dash;; esac\n"
    "case 5 in [[:digit:]]) echo digit;; esac\n"
    "case A in [[:lower:]]) echo lower;; [[:upper:]]) echo upper;; esac\n"
    "case 'a\\b' in a\\\\b) echo back;; esac\ncase '' in '') echo empty;; esac",
    "exec 5>&1 >file; echo in; exec >&5 5>&-; echo out; cat file\n"
    "{ echo 1; echo 2 >&2; } 2>&1 | sort -r\nf() { echo out; echo err >&2; }\n"
    "x=$(f 2>&1 >/dev/null); echo \"x=$x\"\ny=$(f 2>/dev/null); echo \"y=$y\"\nf 3>&1 1>&2 2>&3 | cat",
    "set -- 1 2 3 4 5 6 7 8 9 ten eleven\necho $10 ${10} ${11} $#; shift 9; echo $1 $@\n"
    "set -- \"$@\" more; echo $#; for x do echo -n \"<$x>\"; done; echo",
    "set -e\nf() { echo in f; return 1; }\nif f; then echo no; fi\nf || echo caught\n"
    "x=$(f) || echo sub\nwhile f; do :; done\necho still\nf && echo no\necho here\n"
    "{ f; echo unreachable; }",
    "echo \"a\nb\" 'c\nd'\nx=\"line1\nline2\"; echo $x; echo \"$x\"\necho \\\n continued\nif true\n"
    "then echo t # comment with 'quote\nfi\necho \"back\\\\slash\" \"do\\$llar\" \"q\\\"q\" \"t\\`t\" \"o\\ther\"\n"
    "echo 'it'\"'\"'s'",
    "until read x; do echo never; done <<X\nv\nX\necho $x\n"
    "while read -r a b; do echo \"$b:$a\"; done <<X | sort\n1 z\n2 y\nX\ncat <<X && echo after\nbody\n"
    "X\nf() { cat <<X\nin $1\nX\n}\nf arg",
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
