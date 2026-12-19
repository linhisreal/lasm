	.file	"tools.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"PATH=/bin:/usr/bin"
.LC1:
	.string	"HOME=/tmp"
.LC2:
	.string	"%d:\n"
.LC3:
	.string	"w"
.LC4:
	.string	"/dev/null"
.LC5:
	.string	"-c"
.LC6:
	.string	"sh"
.LC7:
	.string	"/bin/sh"
.LC8:
	.string	"exit %d, signal %d\n"
.LC9:
	.string	"rm -rf w"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB0:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	leaq	.LC0(%rip), %rcx
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movq	%rcx, %xmm0
	leaq	.LC8(%rip), %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	leaq	.LC9(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	leaq	.LC2(%rip), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	leaq	.LC3(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	xorl	%ebx, %ebx
	subq	$56, %rsp
	.cfi_def_cfa_offset 112
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	leaq	.LC1(%rip), %rax
	leaq	12(%rsp), %r15
	movq	$0, 32(%rsp)
	movq	%rax, %xmm1
	punpcklqdq	%xmm1, %xmm0
	movaps	%xmm0, 16(%rsp)
	.p2align 4,,10
	.p2align 3
.L3:
	movl	%ebx, %esi
	movq	%r12, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	movq	%rbp, %rdi
	movl	$493, %esi
	call	mkdir@PLT
	call	fork@PLT
	movl	$0, 12(%rsp)
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L8
	xorl	%edx, %edx
	movq	%r15, %rsi
	addl	$1, %ebx
	call	waitpid@PLT
	movl	12(%rsp), %eax
	movq	%r14, %rdi
	movl	%eax, %edx
	movzbl	%ah, %esi
	xorl	%eax, %eax
	andl	$127, %edx
	call	printf@PLT
	xorl	%edi, %edi
	call	fflush@PLT
	movq	%r13, %rdi
	call	system@PLT
	cmpl	$23, %ebx
	jne	.L3
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L9
	addq	$56, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
.L8:
	.cfi_restore_state
	movq	%rbp, %rdi
	movslq	%ebx, %rbx
	call	chdir@PLT
	xorl	%esi, %esi
	leaq	.LC4(%rip), %rdi
	xorl	%eax, %eax
	call	open@PLT
	xorl	%esi, %esi
	movl	%eax, %edi
	call	dup2@PLT
	movl	$2, %esi
	movl	$1, %edi
	call	dup2@PLT
	leaq	scripts(%rip), %rax
	leaq	16(%rsp), %r9
	xorl	%r8d, %r8d
	movq	(%rax,%rbx,8), %rcx
	leaq	.LC7(%rip), %rdi
	leaq	.LC5(%rip), %rdx
	xorl	%eax, %eax
	leaq	.LC6(%rip), %rsi
	call	execle@PLT
	movl	$99, %edi
	call	_exit@PLT
.L9:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC10:
	.ascii	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\ngrep -no --"
	.ascii	" '*a' in; echo $?\ngrep -no -- 'a**' in; echo $?\ngrep -no -"
	.ascii	"- '\\(*a\\)' in; echo $?\ngrep -no -- '^*a' in; echo $?\ngre"
	.ascii	"p -no -- 'a\\{1' in; echo $?\ngrep -no -- 'a\\{2,1\\}' in; e"
	.ascii	"cho $?\ngrep -no -- 'a\\{,2\\}' in; echo $?\ngrep -no -- 'a\\"
	.ascii	"{99999\\}' in; echo $?\ngrep -no -- '\\(a' in; echo $?\ngrep"
	.ascii	" -no -- 'a\\)' in; echo $?\ngrep -no -- '[a' in; echo $?\ngr"
	.ascii	"ep -no -- '[[:foo:]]' in; echo $?\ngrep -no -- '[z-a]' in; e"
	.ascii	"cho $?\ngrep -no -- '\\1' in; echo $?\ngrep -no -- '\\(a\\)\\"
	.ascii	"1' in; echo $?\ngrep -no -- 'a\\' in; echo $?\ngrep -no -- '"
	.ascii	"a\\|b' in; echo $?\ngrep -no -- '[[.a.]]' in; echo $?\ngrep "
	.ascii	"-no -- 'a^b$c' in; echo $?\ngrep -no -- '\\(^a\\)' in; echo "
	.ascii	"$?\ngrep -no -- '[]a]' in; echo $?\ngrep -no -- '[^]a]' in; "
	.ascii	"echo $?\ngrep -no -- '\\w' in; echo $?\ngrep -no -- '\\W' in"
	.ascii	"; echo $?\ngrep -no -- '\\<a' in;"
	.string	" echo $?\ngrep -no -- 'b\\>' in; echo $?\ngrep -no -- '\\bb' in; echo $?\ngrep -no -- '\\Bb' in; echo $?\ngrep -no -- '^$' in; echo $?\ngrep -no -- '$c' in; echo $?\ngrep -no -- '[[:alpha:]]\\+' in; echo $?\ngrep -no -- '[a\\]' in; echo $?\ngrep -no -- '\\*' in; echo $?"
	.align 8
.LC11:
	.ascii	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\ngrep -Eno -"
	.ascii	"- 'a{1' in; echo $?\ngrep -Eno -- 'a{2,1}' in; echo $?\ngrep"
	.ascii	" -Eno -- '(|a)b' in; echo $?\ngrep -Eno -- '(a|ab)(c|bcd)?' "
	.ascii	"in; echo $?\ngrep -"
	.string	"Eno -- '(a+)\\1' in; echo $?\ngrep -Eno -- '^(a|b)+$' in; echo $?\ngrep -Eno -- 'd\\{1\\}' in; echo $?\ngrep -Eno -- 'a?b' in; echo $?\ngrep -Eno -- '[ab]{2}' in; echo $?\ngrep -Eno -- 'a++' in; echo $?\ngrep -Eno -- '((a)' in; echo $?\ngrep -Eno -- '.*' in; echo $?"
	.align 8
.LC12:
	.ascii	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed -E 's/a"
	.ascii	"{1/<&>/g' in\nsed -E 's/a{2,1}/<&>/g' in\nsed -E 's/("
	.string	"|a)b/<&>/g' in\nsed -E 's/(a|ab)(c|bcd)?/<&>/g' in\nsed -E 's/(a+)\\1/<&>/g' in\nsed -E 's/^(a|b)+$/<&>/g' in\nsed -E 's/d\\{1\\}/<&>/g' in\nsed -E 's/a?b/<&>/g' in\nsed -E 's/[ab]{2}/<&>/g' in\nsed -E 's/a++/<&>/g' in\nsed -E 's/((a)/<&>/g' in\nsed -E 's/.*/<&>/g' in"
	.align 8
.LC13:
	.ascii	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed 's/a/b'"
	.ascii	" in; echo $?\nsed 's/a/b/k' in; echo $?\nsed 'k' in; echo $?"
	.ascii	"\nsed 's/\\(a/b/' in; echo $?\nsed 's/a/\\1/' in; echo $?\ns"
	.ascii	"ed 'y/ab/c/' in; echo $?\nsed '1,2' in; echo $?\nsed '3q5x' "
	.ascii	"in; echo $?\nsed 'p;}' in;"
	.string	" echo $?\nsed '{p' in; echo $?\nsed 'a' in; echo $?\nsed ':' in; echo $?\nsed 'b foo' in; echo $?\nsed 's/a/b/0' in; echo $?\nsed 's/a/b/gg' in; echo $?\nsed '/a' in; echo $?\nsed '1!!p' in; echo $?\nsed '0p' in; echo $?\nsed '//p' in; echo $?\nsed '1,2q' in; echo $?"
	.align 8
.LC14:
	.ascii	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed '1d' in"
	.ascii	"; echo $?\nsed '$d' in; echo $?\nsed "
	.string	"'/a/!d' in; echo $?\nsed '0,/a/d' in; echo $?\nsed '/ab/,/c/p' in; echo $?\nsed '2,+1d' in; echo $?\nsed '1~2d' in; echo $?\nsed '2,~3d' in; echo $?\nsed '1!G;h;$!d' in; echo $?\nsed 'n;d' in; echo $?\nsed '$!N;P;D' in; echo $?\nsed ':a;N;$!ba;s/\\n/ /g' in; echo $?"
	.align 8
.LC15:
	.ascii	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed 'x;p;x'"
	.ascii	" in; echo $?\nsed 's/a/X/2g' in; echo $?\nsed 's/a*/X/g' i"
	.string	"n; echo $?\nsed 's/b*/-/2' in; echo $?\nsed 's/\\(.\\)\\(.*\\)/\\2\\1/' in; echo $?\nsed 's/\\w\\+/\\u&/g' in; echo $?\nsed 's/.*/\\U&\\E!/' in; echo $?\nsed 's,a\\,b,x,' in; echo $?\nsed 'l' in; echo $?\nsed 'l 5' in; echo $?\nsed 'a foo' in; echo $?\nsed 'i\\\nfoo' in; echo $?"
	.align 8
.LC16:
	.ascii	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed '2,3c\\"
	.ascii	"\nz' in; echo $?\nsed 'a hello\\tworld' in; echo $?\nsed 'y/"
	.ascii	"abc/xyz/' in"
	.string	"; echo $?\nsed '2q3' in; echo $?\nsed '2Q' in; echo $?\nsed 'R in' in; echo $?\nsed 's/a/b/w out' in; echo $?\nsed '/b/{s//X/;p}' in; echo $?\nsed '2{p;q}' in; echo $?\nsed 's/a/\\\n/' in; echo $?\nsed 's/x/y/;ta;s/^/n/;:a' in; echo $?\nsed 'N;N;s/\\n/+/g' in; echo $?"
	.align 8
.LC17:
	.ascii	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed '$!{h;d"
	.ascii	"};H;x' in; echo $?\nsed 's/[/*]/s/' in; echo $?\nsed 's/\\x6"
	.ascii	"1/Q"
	.string	"/' in; echo $?\nsed 's/a/\\&/' in; echo $?\nsed '\\,a,d' in; echo $?\nsed '/A/Id' in; echo $?\nsed 'N;s/^a/X/Mg' in; echo $?\nsed 'N;s/$/X/Mg' in; echo $?\nsed '=' in; echo $?\nsed 'N;N;2,4p' in; echo $?\nsed 'e echo hi' in; echo $?\nsed 's/.*/echo \"&\"/e' in; echo $?"
	.align 8
.LC18:
	.ascii	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed -e 'a\\"
	.ascii	"' -e 'x' in\necho 'p;k' > s; sed -f s in; printf 'p\\nk\\n' "
	.ascii	"> s; sed -f s in\nsed -i.bak s/a/b/g in; cat in in.bak; ls\n"
	.ascii	"sed -n -i p in; cat in\ncp in b; sed -s '$d' in b; sed -s -n"
	.ascii	" '$=' in b; sed -n '$=' in b\nsed p nofile in"
	.string	"; echo $?\nprintf 'a\\nb' | sed p; echo; printf 'a' | sed 'a x'; printf 'a' | sed G; printf 'a\\nb' > x; printf 'c\\n' > y; sed '' x y\nprintf 'a\\0b\\0' | sed -z s/^/x/ | tr '\\0' ,\nsed -n --expression=p in; sed 2>/dev/null; echo $?; sed -k p 2>/dev/null; echo $?"
	.align 8
.LC19:
	.string	"echo 1234567 | sed -e ':a' -e 's/\\(.*[0-9]\\)\\([0-9]\\{3\\}\\)/\\1,\\2/;ta'\necho '  x y  ' | sed 's/^[ \\t]*//;s/[ \\t]*$//'\nseq 10 | sed -e :a -e '$q;N;4,$D;ba'\nseq 20 | sed -n '5,10{/7/,/9/p}'\necho hello | sed 's/l/L/3;s/\\(h\\)\\(e\\)/\\2\\1/'\nyes | sed 2q"
	.align 8
.LC20:
	.ascii	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\ngrep -c a i"
	.ascii	"n; grep -vc a in; grep -l a in in; grep -L a in; echo $?; gr"
	.ascii	"ep -q zz in; echo $?\ncp in b; grep a in b; grep -h a in b; "
	.ascii	"grep -H a in; grep -c a in b\ngrep -m 2 -n a in; grep -x ab "
	.ascii	"in; grep -F 'a*' in; grep -i AB in; grep -e ab -e d in; grep"
	.ascii	" 'ab\nd' in; printf 'ab\\nd\\n' > p; grep -f p in\ngrep -b a"
	.ascii	" in; grep -ob a in; grep -v a in; grep -vo a in; grep -- -x "
	.ascii	"in; echo $?\nmkdir d; cp in d/x; grep -r ab d; gr"
	.string	"ep ab d; echo $?; grep -s ab d nofile; echo $?; grep ab nofile; echo $?\nprintf 'a\\0b\\nc\\n' | grep a; printf 'a\\0b\\n' | grep -c a; printf 'no end' | grep n\ngrep; echo $?; grep -e; echo $?; grep -k a; echo $?; grep -m x a in; echo $?; grep -A x a in; echo $?"
	.align 8
.LC21:
	.string	"seq 30 | grep -A1 5\nseq 30 | grep -1 -n 5\nseq 30 | grep -m1 -A3 5\nseq 30 | grep -A1 -o 5\necho 'foo bar foobar' | grep -ow foo\necho 'foobar foo_' | grep -w foo; echo $?\necho aab | grep -ow 'a*'\nyes | grep -q y; echo $?\nyes | grep -m1 y"
	.align 8
.LC22:
	.ascii	"echo aabbc | tr a; echo $?\necho aabbc | tr -d; echo $?\nech"
	.ascii	"o aabbc | tr -d a b; echo $?\necho aabbc | tr ; echo $?\nech"
	.ascii	"o aabbc | tr a b c; echo $?\necho aabbc | tr z-a b; echo $?\n"
	.ascii	"echo aabbc | tr a ''; echo $?\necho aabbc | tr -k; echo $?\n"
	.ascii	"echo aabbc | tr '[=a=]' x; echo $?\necho aabbc | tr ab '[x*]"
	.ascii	"'; echo $?\necho aabbc | tr abc '[x*2]y'; echo $?\necho aabb"
	.ascii	"c | tr a-b A-B; echo $?\necho aabbc | tr '[:lower:]' '[:uppe"
	.ascii	"r:]'; echo $?\necho aabbc | tr -d a; echo $?\necho aabbc | t"
	.ascii	"r -s a; echo $?\necho aabbc | tr -s ab x; echo $?\necho aabb"
	.ascii	"c | tr -cd a; echo $?\necho aabbc | tr -cs a '\\n'; echo $?\n"
	.ascii	"echo aabbc | tr -ds a b; echo $?\necho aabbc | tr -t ab x; e"
	.ascii	"cho $?\necho aabbc | tr 'a\\142' xy; echo $?\necho aabbc | t"
	.ascii	"r "
	.string	"a '\\n'; echo $?\necho aabbc | tr 'a-' xy; echo $?\necho aabbc | tr '[:foo:]' a; echo $?\necho aabbc | tr ab '[:upper:]'; echo $?\necho aabbc | tr '[:upper:]' '[:digit:]'; echo $?\necho aabbc | tr '[:alpha:]' x; echo $?\necho aabbc | tr -c '[:alpha:]' xy; echo $?"
	.align 8
.LC23:
	.ascii	"echo $((9223372036854775807+1)) $((9223372036854775808)) $(("
	.ascii	"99999999999999999999)) $((0xffffffffffffffff)); x=9223372036"
	.ascii	"854775807; echo $((x-1)) $((x*x)) $((x/-3)) $((-x%10)) $((x>"
	.ascii	">40)) $((x&-256)) $((x^5)) $((~x))\necho $((1<<63)) $((1<<64"
	.ascii	")) $((-8>>1)) $((-1>>63)) $((3037000500*3037000500)) $((-7/2"
	.ascii	")) $((x>-x)) $((x<-x)) $((0777777777777777777777))\n[ 922337"
	.ascii	"2036854775807 -gt 9223372036854775806 ]; echo $?; [ 92233720"
	.ascii	"36854775808 -gt 1 ]; echo $?; [ 0x10 -eq 16 ]; echo $?; [ 01"
	.ascii	"0 -eq 10 ]; echo $?\nprintf \"%"
	.string	"d %u %x %X %o %i\\n\" 9223372036854775807 -1 -1 255 -8 0x7fffffffffffffff; printf \"%d\\n\" 9223372036854775808; echo $?\nprintf \"[%+d][% d][%05d][%-5d][%.3d][%8.3d][%#x][%#o][%08.3d][%.0d]\\n\" 5 5 -42 42 7 -7 255 8 7 0\nx=9223372036854775808; echo $((x)); echo no"
	.align 8
.LC24:
	.ascii	"trap \"echo got\" USR1; (sleep 0.1; kill -USR1 $$; sleep 0.2"
	.ascii	") & wait $!; echo $?; wait; echo $?\n(sleep 0.1; kill -USR1 "
	.ascii	"$$) & sleep 0.3; echo $?\ntrap \"x=1\" USR1; (sleep 0.1; kil"
	.ascii	"l -USR1 $$) & while [ -z \"$x\" ]; do :; done; echo out\ntra"
	.ascii	"p \"echo a\" USR1; trap \"echo b\" USR2; kill -USR2 $$; kil"
	.string	"l -USR1 $$; echo $(kill -USR2 $$; echo in)\nf() { kill -USR1 $$; echo in; return 3; }; f; echo $?\ntrap \"return 5\" USR1; f; echo $?\ntrap \"echo child\" CHLD; /bin/true; echo x; trap - CHLD\ntrap \"echo end; exit 7\" TERM; (sleep 0.1; kill $$) & sleep 0.3; echo no"
	.align 8
.LC25:
	.string	"trap \"\" TERM; (kill $$); sh -c 'kill $$; echo alive'; trap - TERM; echo ok\nsh -c 'trap \"echo t; exit 3\" TERM; sleep 0.3; echo late' & sleep 0.1; kill $!; wait $!; echo $?\nsleep 5 & kill $!; wait $!; echo $?\n(kill $$; sleep 1); echo no"
	.align 8
.LC26:
	.ascii	"export LC_ALL=C.UTF-8\nprintf '%s\\n' 'abc' | grep -oP 'a|ab"
	.ascii	"|abc'; echo $?\nprintf '%s\\n' 'xabcab' | grep -oP 'a|ab|abc"
	.ascii	"'; echo $?\nprintf '%s\\n' 'abcd' | grep -oP '(a|ab)(c|bcd)("
	.ascii	"d*)'; echo $?\nprintf '%s\\n' 'aabbc' | grep -oP 'a+?b*?c'; "
	.ascii	"echo $?\nprintf '%s\\n' '<a><b>' | grep -oP '<.+?>'; echo $?"
	.ascii	"\nprintf '%s\\n' 'aaab' | grep -oP 'a++b'; echo $?\nprintf '"
	.ascii	"%s\\n' 'aaa' | grep -oP 'a++b'; echo $?\nprintf '%s\\n' 'aaa"
	.ascii	"b' | grep -oP '(?>a+)ab'; echo $?\nprintf '%s\\n' '12345' | "
	.ascii	"grep -oP '\\d{2,4}?'; echo $?\nprintf '%s\\n' 'foobar xbar' "
	.ascii	"| grep -oP '(?<=foo)bar'; echo $?\nprintf '%s\\n' 'foobar xb"
	.ascii	"ar' | grep -oP '(?<!foo)bar'; echo $?\nprintf '%s\\n' 'fooba"
	.ascii	"r foox' | grep -oP 'foo(?=bar)'; echo $?\nprintf '%s\\n' 'fo"
	.ascii	"obar foox' | grep -oP 'foo(?!bar)'; echo $?\nprintf '%s\\n' "
	.ascii	"'ax bcx cx' | grep -oP '(?<=a|bc)x'; echo $?\nprintf '%s\\n'"
	.ascii	" 'ax' | grep -oP '(?<=a+)x'; echo $?\nprintf '%s\\n' 'foo af"
	.ascii	"oo foo_ foo' | grep -oP '\\bfoo\\b'; echo $?\nprintf '%s\\n'"
	.ascii	" 'foo o' | grep -oP '\\Bo'; echo $?\nprintf '%s\\n' 'hello b"
	.ascii	"ook' | grep -oP '(\\w)\\1'; echo $?\nprintf '%s\\n' 'aabbc' "
	.ascii	"| grep -oP '(?<x>.)\\k<x>'; echo $?\nprintf '%s\\n' 'aaabbb'"
	.ascii	" | grep -oP '(?'\\''x'\\''.)\\k'\\''x'\\''\\k{x}'; echo $?\n"
	.ascii	"printf '%s\\n' 'aa' | grep -oP '(?P<y>a)(?P=y)'; echo $?\npr"
	.ascii	"intf '%s\\n' 'aaaa' | grep -oP '(a)\\g1\\g{1}\\g{-1}'; echo "
	.ascii	"$?\nprintf '%s\\n' 'say hello HELLO' | grep -oP '(?i)HeLLo';"
	.ascii	" echo $?\nprintf '%s\\n' 'aBc abC abc' | grep -oP 'a(?i)b(?-"
	.ascii	"i)c'; echo $?\nprintf '%s\\n' 'aBc aBC' | grep -oP 'a(?i:b)c"
	.ascii	"'; echo $?\nprintf '%s\\n' 'Ac Bc BC' | grep -oP '(?i:a|b)c'"
	.ascii	"; echo $?\nprintf '%s\\n' 'f(a(b)c)(d' | grep -oP '\\((?:[^("
	.ascii	")]++|(?R))*\\)'; echo $?\nprintf '%s\\n' '(((' | grep -oP '\\"
	.ascii	"((?:[^()]++|(?R))*\\)'; echo $?\nprintf '%s\\n' '(a(b)(c))' "
	.ascii	"| grep -oP '^(?<p>\\((?:[^()]|(?&p))*\\))$'; echo $?\nprintf"
	.ascii	" '%s\\n' '(a' | grep -oP '^(?<p>\\((?:[^()]|(?&p))*\\))$'; e"
	.ascii	"cho $?\nprintf '%s\\n' 'racecar abba xyz' | grep -oP '(\\w)("
	.ascii	"?:(?R)|\\w?)\\1'; echo $?\nprintf '%s\\n' 'aba' | grep -oP '"
	.ascii	"(?1)(a|b)(?1)'; echo $?\nprintf '%s\\n' '12-345' | grep -oP "
	.ascii	"'(?(DEFINE)(?<n>\\d+))(?&n)-(?P>n)'; echo $?\nprintf '"
	.ascii	"%s\\n' 'ab c b' | grep -oP '(a)?(?(1)b|c)'; echo $?\nprintf "
	.ascii	"'%s\\n' '\"abc\" def \"gh' | grep -oP '(?<q>\")?\\w+(?(q)\")"
	.ascii	"'; echo $?\nprintf '%s\\n' 'ab cd ad' | grep -oP '(?(?=a)ab|"
	.ascii	"cd)'; echo $?\nprintf '%s\\n' 'ab cd ad' | grep -oP '(?(?!a)"
	.ascii	"cd|ab)'; echo $?\nprintf '%s\\n' 'foobar' | grep -oP 'foo\\K"
	.ascii	"bar'; echo $?\nprintf '%s\\n' 'abc' | grep -oP 'a\\Kb|c'; ec"
	.ascii	"ho $?\nprintf '%s\\n' 'aa' | grep -oP '\\Aa'; echo $?\nprint"
	.ascii	"f '%s\\n' 'aa' | grep -oP 'a\\z'; echo $?\nprintf '%s\\n' 'a"
	.ascii	"a' | grep -oP 'a\\Z'; echo $?\nprintf '%s\\n' 'aaba' | grep "
	.ascii	"-oP '\\Ga'; echo $?\nprintf '%s\\n' 'a.bbb axb' | grep -oP '"
	.ascii	"\\Qa.b\\E+'; echo $?\nprintf '%s\\n' '[x]' | grep -oP '\\Q[x"
	.ascii	"]\\E'; echo $?\nprintf '%s\\n' 'a]b' | grep -oP '[\\Qa]\\E]+"
	.ascii	"'; echo $?\nprintf '%s\\n' 'ABCD' | grep -oP '\\x41\\x{42}\\"
	.ascii	"o{103}\\104'; echo $?\nprintf '%s\\n' 'a\tb\001' | grep -oP "
	.ascii	"'\\cA|\\t|\\e'; echo $?\nprintf '%s\\n' 'ab1 c' | grep -oP '"
	.ascii	"[[:alpha:]]+[^[:space:]]'; echo $?\nprintf '%s\\n' '1-x2 a' "
	.ascii	"| grep -oP '[\\d\\-x]+'; echo $?\nprintf '%s\\n' 'a]b' | gre"
	.ascii	"p -oP '[a\\]b]+'; echo $?\nprintf '%s\\n' ']a' | grep -oP '["
	.ascii	"]a]+'; echo $?\nprintf '%s\\n' "
	.string	"']ab' | grep -oP '[^]a]+'; echo $?\nprintf '%s\\n' 'me@x.org, you@y-z.net' | grep -oP '[\\w.-]+@[\\w.-]+'; echo $?\nprintf '%s\\n' 'a  b c' | grep -oP '\\h+\\H\\s\\S'; echo $?\nprintf '%s\\n' 'abc' | grep -oP '\\N+'; echo $?\nprintf '%s\\n' 'a\rb' | grep -oP '\\R'; echo $?"
	.align 8
.LC27:
	.ascii	"export LC_ALL=C.UTF-8\nprintf '%s\\n' 'a' | grep -oP '(*SKIP"
	.ascii	")a'; echo $?\nprintf '%s\\n' 'abac' | grep -oP 'a(*SKIP)(*FA"
	.ascii	"IL)|\\w'; echo $?\nprintf '%s\\n' 'a \"b c\" d' | grep -oP '"
	.ascii	"\"[^\"]*\"(*SKIP)(*F)|\\w+'; echo $?\nprintf '%s\\n' 'aac aa"
	.ascii	"b' | grep -oP 'a+(*COMMIT)b'; echo $?\nprintf '%s\\n' 'ac' |"
	.ascii	" grep -oP 'a(*THEN)b|ac'; echo $?\nprintf '%s\\n' 'ab a' | g"
	.ascii	"rep -oP '(a(*ACCEPT)b)c'; echo $?\nprintf '%s\\n' 'ab' | gre"
	.ascii	"p -oP '(?x) a b # c'; echo $?\nprintf '%s\\n' 'a b ' | grep "
	.ascii	"-oP '(?x)a\\ b [ ]'; echo $?\nprintf '%s\\n' 'aa bb ab' | gr"
	.ascii	"ep -oP '(?|(a)|(b))\\1'; echo $?\nprintf '%s\\n' 'a' | grep "
	.ascii	"-oP '(?#hi)a'; echo $?\nprintf '%s\\n' 'abac' | grep -oP '(?"
	.ascii	":a|b)+?c'; echo $?\nprintf '%s\\n' 'aaab' | grep -oP '(a*)*b"
	.ascii	"'; echo $?\nprintf '%s\\n' 'aaac' | grep -oP '(a*)*b'; echo "
	.ascii	"$?\nprintf '%s\\n' 'aab' | grep -oP '(a*)+'; echo $?\nprintf"
	.ascii	" '%s\\n' 'a' | grep -oP '(?:)*a'; echo $?\nprintf '%s\\n' 'a"
	.ascii	"bc' | grep -oP '(a|b)*?c'; echo $?\nprintf '%s\\n' 'axxb' | "
	.ascii	"grep -oP 'x*'; echo $?\nprintf '%s\\n' 'a' | grep -oP '^'; e"
	.ascii	"cho $?\nprintf '%s\\n' 'a' | grep -oP '$'; echo $?\nprintf '"
	.ascii	"%s\\n' 'abc:' | grep -oP '(?=(\\w+))\\1:'; echo $?\nprintf '"
	.ascii	"%s\\n' 'a' | grep -oP '(?!)'; echo $?\nprintf '%s\\n' 'a' | "
	.ascii	"grep -oP '(?=)a'; echo $?\nprintf '%s\\n' 'abcdefg' | grep -"
	.ascii	"oP '.{3}'; echo $?\nprintf '%s\\n' 'aaa a{,3}' | grep -oP 'a"
	.ascii	"{,3}'; echo $?\nprintf '%s\\n' 'aaaaa' | grep -oP 'a{2}{2}';"
	.ascii	" echo $?\nprintf '%s\\n' 'a{x}' | grep -oP 'a{x}'; echo $?\n"
	.ascii	"printf '%s\\n' 'a{2' | grep -oP 'a{2'; echo $?\nprintf '%s\\"
	.ascii	"n' 'Hello World' | grep -oP '\\p{Lu}\\p{Ll}+'; echo $?\nprin"
	.ascii	"tf '%s\\n' 'abc1' | grep -oP '\\p{L}+'; echo $?\nprintf '%s\\"
	.ascii	"n' 'a12' | grep -oP '\\pN+'; echo $?\nprintf '%s\\n' 'ab12c'"
	.ascii	" | grep -oP '\\P{L}+'; echo $?\nprintf '%s\\n' 'a1' | grep -"
	.ascii	"oP '\\p{^L}'; echo $?\nprintf '%s\\n' 'abc \316\261\316\262\316"
	.ascii	"\263' | grep -oP '\\p{Greek}+'; echo $?\nprintf '%s\\n' 'x \346"
	.ascii	"\274\242\345\255\227 y' | grep -oP '\\p{Han}+'; echo $?\npri"
	.ascii	"ntf '%s\\n' 'a\320\266' | grep -oP '\\p{Cyrillic}'; echo $?\n"
	.ascii	"printf '%s\\n' '\303\251\303\251a' | grep -oP '\303\251+'; e"
	.ascii	"cho $?\nprintf '%s\\n' '\303\251\346\274\242a' | grep -oP '."
	.ascii	"'; echo $?\nprintf '%s\\n' 'na\303\257ve caf\303\251' | grep"
	.ascii	" -oP '\\w+'; ech"
	.ascii	"o $?\nprintf '%s\\n' '\303\251' | grep -oP '(?i)\303\211'; e"
	.ascii	"cho $?\nprintf '%s\\n' '\320\237\320\240\320\230\320\222\320"
	.ascii	"\225\320\242' | grep -oP '(?i)\320\277\321\200\320\270\320\262"
	.ascii	"\320\265\321\202'; echo $?\nprintf '%s\\n' 'a\303\251\303\274"
	.ascii	"z' | grep -oP '[\303\251-\303\274]+'; echo $?\nprintf '%s\\n"
	.ascii	"' '\303\251a' | grep -oP '(?<=\303\251)a'; echo $?\nprintf '"
	.ascii	"%s\\n' '\303\251a' | grep -oP '\\X'; echo $?\nprintf '%s\\n'"
	.ascii	" 'a.,!\342\200\224b' | grep -oP '\\p{P}+'; echo $?\nprintf '"
	.ascii	"%s\\n' 'a$' | grep -oP '\\p{Sc}'; echo $?\nprintf '%s\\n' 'a"
	.ascii	" b' | grep -oP '\\p{Z}'; echo $?\nprintf '%s\\n' '\303\251 a"
	.ascii	"' | grep -oP '\\b\303\251'; echo $?\nprintf '%s\\n' '\331\243"
	.ascii	"12' | grep -oP '\\d+'; echo $?\nprintf '%s\\n' '\303\211A' |"
	.ascii	" grep -oP '[[:upper:]]+'; echo $?\nprintf '%s\\n' 'a' | grep"
	.ascii	" -oP '\\p{Foo}'; echo $?\nprintf '%s\\n' 'a' | grep -oP '\\p"
	.ascii	"'; echo $?\nprintf '%s\\n'"
	.string	" 'a' | grep -oP '('; echo $?\nprintf '%s\\n' 'a' | grep -oP 'a)'; echo $?\nprintf '%s\\n' 'a' | grep -oP '[a'; echo $?\nprintf '%s\\n' 'a' | grep -oP '*a'; echo $?\nprintf '%s\\n' 'a' | grep -oP 'a**'; echo $?\nprintf '%s\\n' 'a' | grep -oP '(?<a>x)(?<a>y)'; echo $?"
	.align 8
.LC28:
	.ascii	"export LC_ALL=C.UTF-8\nprintf '%s\\n' 'a' | grep -oP '\\1'; "
	.ascii	"echo $?\nprintf '%s\\n' 'a' | grep -oP '(?z)'; echo $?\nprin"
	.ascii	"tf '%s\\n' 'a' | grep -oP '\\'; echo $?\nprintf '%s\\n' 'a' "
	.ascii	"| grep -oP '(?P<1>a)'; echo $?\nprintf '%s\\n' 'a' | grep -o"
	.ascii	"P 'a{3,1}'; echo $?\nprintf '%s\\n' 'a' | grep -oP '[b-a]'; "
	.ascii	"echo $?\nprintf '%s\\n' 'a' | grep -oP '(?1)'; echo $?\nprin"
	.ascii	"tf '%s\\n' 'a' | grep -oP '(?&x)'; echo $?\nprintf '%s\\n' '"
	.ascii	"a' | grep -oP '\\k<z>'; echo $?\nprintf '%s\\n' 'a' | grep -"
	.ascii	"oP '\\i'; echo $?\nprintf '%s\\n' 'a' | grep -oP '[[:foo:]]'"
	.ascii	"; echo $?\nprintf '%s\\n' 'a' | grep -oP '(?<=a*)b'; echo $?"
	.ascii	"\nprintf '%s\\n' 'a' | grep -oP '(*FOO)'; echo $?\nprintf '%"
	.ascii	"s\\n' 'a' | grep -oP '(?<n'; echo $?\nprintf '%s\\n' 'a' | g"
	.ascii	"rep -oP 'a{99999}'; echo $?\nprintf '%s\\n' 'a' | grep -oP '"
	.ascii	"\\x{110000}'; echo $?\nprintf '%s\\n' 'a' | grep -oP '\\g'; "
	.ascii	"echo $?\nprintf '%s\\n' 'a' | grep -oP '\\c'; echo $?\nprint"
	.ascii	"f '%s\\n' 'foobar foo' | grep -oP -w 'foo|foobar'; echo $?\n"
	.ascii	"printf '%s\\n' 'FOO' | grep -oP -w 'foo|foobar'; echo $?\npr"
	.ascii	"intf '%s\\n' 'foo o' | grep -oP -w 'o+'; echo $?\nprintf '%s"
	.ascii	"\\n' 'a b' | grep -oP -w '^a|b$'; echo $?\nprintf '%s\\n' 'f"
	.ascii	"oobar foo' | grep -oP -x 'foo|foobar'; echo $?\nprintf '%s\\"
	.ascii	"n' 'FOO' | grep -oP -x 'foo|foobar'; echo $?\nprintf '%s\\n'"
	.ascii	" 'foo o' | grep -oP -x 'o+'; echo $?\nprintf '%s\\n' 'a b' |"
	.ascii	" grep -oP -x '^a|b$'; echo $?\nprintf '%s\\n' 'foobar foo' |"
	.ascii	" grep -oP -i 'foo|foobar'; echo $?\nprintf '%s\\n' 'FOO' | g"
	.ascii	"rep -oP -i 'foo|foobar'; echo $?\nprintf '%s\\n' 'foo o' | g"
	.ascii	"rep -oP -i 'o+'; echo $?\nprintf '%s\\n' 'a b' | grep -oP -i"
	.ascii	" '^a|b$'; echo $?\nprintf '%s\\n' 'foobar foo' | grep -P -v "
	.ascii	"'foo|foobar'; echo $?\nprintf '%s\\n' 'FOO' | grep -P -v 'fo"
	.ascii	"o|foobar'; echo $?\nprintf '%s\\n' 'foo o' | grep -P -v 'o+'"
	.ascii	"; echo $?\nprintf '%s\\n' 'a b' | grep -P -v '^a|b$'; echo $"
	.ascii	"?\nprintf '%s\\n' 'foobar foo' | grep -P -c 'foo|foobar'; ec"
	.ascii	"ho $?\nprintf '%s\\n' 'FOO' | grep -P -c 'foo|foobar'; echo "
	.ascii	"$?\nprintf '%s\\n' 'foo o' | grep -P -c 'o+'; echo $?\nprint"
	.ascii	"f '%s\\n' 'a b' | grep -P -c '^a|b$'; echo $?\nprintf '%s\\n"
	.ascii	"' 'foobar foo' | grep -oP -n 'foo|foobar'; ec"
	.ascii	"ho $?\nprintf '%s\\n' 'FOO' | grep -oP -n 'foo|foobar'; echo"
	.ascii	" $?\nprintf '%s\\n' 'foo o' | grep -oP -n 'o+'; echo $?\npri"
	.ascii	"ntf '%s\\n' 'a b' | grep -oP -n '^a|b$'; echo $?\nprintf '%s"
	.ascii	"\\n' 'foobar foo' | grep -oP -b 'foo|foobar'; echo $?\nprint"
	.ascii	"f '%s\\n' 'FOO' | grep -oP -b 'foo|foobar'; echo $?\nprintf "
	.ascii	"'%s\\n' 'foo o' | grep -oP -b 'o+'; echo $?\nprintf '%s\\n' "
	.ascii	"'a b' | grep -oP -b '^a|b$'; echo $?\nprintf '%s\\n' 'foobar"
	.ascii	" foo' | grep -oP -z 'foo|foobar'; echo $?\nprintf '%s\\n' 'F"
	.ascii	"OO' | grep -oP -z 'foo|foobar'; echo $?\nprintf '%s\\n' 'foo"
	.ascii	" o' | grep -oP -z 'o+'; echo $?\nprintf '%s\\n' 'a b"
	.string	"' | grep -oP -z '^a|b$'; echo $?\nprintf '%s\\n' 'foobar foo' | grep -oP -iw 'foo|foobar'; echo $?\nprintf '%s\\n' 'FOO' | grep -oP -iw 'foo|foobar'; echo $?\nprintf '%s\\n' 'foo o' | grep -oP -iw 'o+'; echo $?\nprintf '%s\\n' 'a b' | grep -oP -iw '^a|b$'; echo $?"
	.align 8
.LC29:
	.ascii	"printf '%s\\n' 'b' | grep -oP '(?=(*COMMIT)a)b|b'; echo $?\n"
	.ascii	"printf '%s\\n' 'bab' | grep -oP '(?:b(?=x|(*COMMIT)a)b)?b'; "
	.ascii	"echo $?\nprintf '%s\\n' 'abb' | grep -oP 'a(?=b(*SKIP)c)|a|b"
	.ascii	"'; echo $?\nprintf '%s\\n' 'bb' | grep -oP '(?!(?=(*COMMIT)a"
	.ascii	")b)b|b'; echo $?\nprintf '%s\\n' 'bb' | grep -oP '(?=(b(*ACC"
	.ascii	"EPT)c))b\\1|b'; echo $?\nprintf '%s\\n' 'aa"
	.string	"b' | grep -oP '(?>(?>a(*ACCEPT)b)c)d|b'; echo $?\nprintf '%s\\n' 'a' | grep -oP 'a\\3(?=x\\K)'; echo $?\nprintf '%s\\n' 'a' | grep -oP '(?=x\\K)\\3'; echo $?\nprintf '%s\\n' 'ba' | grep -oP '(*COMMIT)a'; echo $?\nprintf '%s\\n' 'xa' | grep -oP '(*COMMIT)[ab]'; echo $?"
	.align 8
.LC30:
	.ascii	"printf '%s\\n' 'ba' | grep -oP '(*NO_START_OPT)(*COMMIT)a'; "
	.ascii	"echo $?\nprintf '%s\\n' 'a' | grep -oP '((?>\\K)[ab])+'; ech"
	.ascii	"o $?\nprintf '%s\\n' 'a' | grep -oP '((?(1)a))+'; echo $?\np"
	.ascii	"rintf '%s\\n' 'aaa' | grep -oP '((?(1)a)){0,3}'; echo $?\npr"
	.ascii	"intf '%s\\n' 'ba' | grep -oP '"
	.string	"b(*ACCEPT)??c'; echo $?\nprintf '%s\\n' 'ba' | grep -oP '(*MARK:x)?a'; echo $?\nprintf '%s\\n' 'ab' | grep -oP '(?:a\\K(*THEN)x|a)b'; echo $?\nprintf '%s\\n' 'ab' | grep -oP '(|a)(*THEN)c|b'; echo $?\nprintf '%s\\n' 'cc' | grep -oP '(*NO_JIT).*(*PRUNE)b|c'; echo $?"
	.align 8
.LC31:
	.ascii	"line=x; i=0; while [ $i -lt 13 ]; do line=$line$line; i=$((i"
	.ascii	"+1)); done\necho \"$line\" | grep -cP '(x|y)*z'; echo $?\nec"
	.ascii	"ho \"$line\" | grep -cP '(x|y)*$'; echo $?\nprintf 'one\\ntw"
	.ascii	"o\\n' > f; printf 'two2\\n' > g; grep -nP 't(?=w)' f g; grep"
	.ascii	" -P -e"
	.string	" a -e b f; echo $?\ngrep -zoP 'one\\ntwo' f | tr '\\0' '!'; grep -FP a f; echo $?; grep -E -F a f; echo $?; grep -P '^t' -c f\ngrep -c -f /dev/null f; echo $?; grep -L -m0 o f; echo $?; grep -vc -f /dev/null f\necho aabb | tr '\\400' x; echo aabb | tr '\\777a' xy"
	.align 8
.LC32:
	.ascii	"echo bbb | sed -E 's/(b|bb{1,2})*/<\\1>/'\necho aaa | sed -E"
	.ascii	" 's/b|a{2,}(a?|a){0,2}c?/<\\1>/'\necho aaaabab | sed -E 's/("
	.ascii	"(a{0,2}b){0,2}((aa{2,}a|bc|b)a?a|(c?b|a){1,2})*)+/<\\1,\\2,\\"
	.ascii	"3,\\4,\\5>/'\necho abaaaab | sed -E 's/a?((b{2,}(c+|bbb{0,2}"
	.ascii	")){0,2}((b+)|caa)?){2}|b{1,2}/<\\1,\\2,\\3,\\4,\\5>/'\necho "
	.ascii	"cba | sed -E 's/(c?)?b/<\\1>/'\necho ccba | sed -E 's/((c?))"
	.ascii	"?b/<\\1,\\2>/'\necho cba | sed -E 's/(c?)*b/<\\1>/'\necho cc"
	.ascii	"ba | sed -E 's/((c?))*b/<\\1,\\2>/'\necho cba | sed -E 's/(c"
	.ascii	"?)+b/<\\1>/'\necho ccba | sed -E 's/((c?))+b/<\\1,\\2>/'\nec"
	.ascii	"ho cba | sed -E 's/(c?){1,2}b/<\\1>/'\necho ccba | sed -E 's"
	.ascii	"/((c?)){1,2}b/<\\1,\\2>/'\necho cba | sed -E 's/(c?){1,3}b/<"
	.ascii	"\\1>/'\necho ccba | sed -E 's/((c?)){1,3}b/<\\1,\\2>/'\necho"
	.ascii	" cba | sed -E 's/(c?){0,2}b/<\\1>/'\necho ccba | sed -E 's/("
	.ascii	"(c?)){0,2}b/<\\1,\\2>/'\necho cba | sed -E 's/(c?){0,3}b/<\\"
	.ascii	"1>/'\necho ccba | sed -E 's/((c?)){0,3}b/<\\1,\\2>/'\necho c"
	.ascii	"ba | sed -E 's/(c?){2,}b/<\\1>/'\necho ccba | sed -E 's/((c?"
	.ascii	")){2,}b/<\\1,\\2>/'\necho cba | sed -E 's/((a)b|c?)*/<\\1,\\"
	.ascii	"2>/'\necho aab | sed -E 's/(a|(b))*/<\\1,\\2>/'\necho aab | "
	.ascii	"sed -E 's/((a)|b)*/<\\1,\\2>/'\necho abab | sed -E 's/((a)(b"
	.ascii	")?)*/<\\1,\\2,\\3>/'\necho xyz | sed -E 's/(x|(y))*z/<\\1,\\"
	.ascii	"2>/'\necho b | sed -E 's/(a*)*/<\\1>/'\necho b | sed -E 's/("
	.ascii	"a*)+/<\\1>/'\necho bba | sed -E 's/((b*b*|b)[ab]|^(a*c)?){1,"
	.ascii	"2}|c/<\\1,\\2,\\3>/'\necho abba | sed -E 's/((\\b[ab])|(a*a+"
	.ascii	"a{0,2}|[ab]{2,}(c{2}a?b{2,}|aa{0,2}a)){2,}){2,}/<\\1,\\2,\\3"
	.ascii	",\\4>/'\necho abbb | sed -E 's/a(\\bb{2}){0,2}/<\\1>/'\necho"
	.ascii	" aabba | sed -E 's/(($b?){0,2}a|a?a{2}){2}/<\\1,\\2>/'\necho"
	.ascii	" bb | sed -E 's/(\\bb|a?|a((ba{2})|a))+/<\\1,\\2,\\3>/'\nech"
	.ascii	"o aabcaa | sed -E 's/((a)|b(a?)){0,3}(c|(a)*)+/<\\1,\\2,\\3,"
	.ascii	"\\4,\\5>/'\necho a | sed -E 's/([ab]*)*c{0,2}\\1/<\\1>/'\nec"
	.ascii	"ho aaac | sed -E 's/(b{2,}a|((a))*\\2?){2,}|(b?)/<\\1"
	.string	",\\2,\\3,\\4>/'\necho a | sed -E 's/(a?|(a{2,}b|b{0,2})|([ab])?a\\3){2,}/<\\1,\\2,\\3>/'\necho abab | sed -E 's/(a|(b))*\\2/<\\1,\\2>/'\necho xaxa | sed -E 's/(x(a?))*\\2/<\\1,\\2>/'\necho aabaab | sed -E 's/((a*)b)*\\2/<\\1,\\2>/'\necho ab | sed -E 's/(a|ab)(c|bcd)?/<\\1,\\2>/'"
	.section	.data.rel.ro.local,"aw"
	.align 32
	.type	scripts, @object
	.size	scripts, 184
scripts:
	.quad	.LC10
	.quad	.LC11
	.quad	.LC12
	.quad	.LC13
	.quad	.LC14
	.quad	.LC15
	.quad	.LC16
	.quad	.LC17
	.quad	.LC18
	.quad	.LC19
	.quad	.LC20
	.quad	.LC21
	.quad	.LC22
	.quad	.LC23
	.quad	.LC24
	.quad	.LC25
	.quad	.LC26
	.quad	.LC27
	.quad	.LC28
	.quad	.LC29
	.quad	.LC30
	.quad	.LC31
	.quad	.LC32
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
