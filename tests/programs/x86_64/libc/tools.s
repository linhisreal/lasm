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
	cmpl	$16, %ebx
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
	.section	.data.rel.ro.local,"aw"
	.align 32
	.type	scripts, @object
	.size	scripts, 128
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
