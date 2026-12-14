	.file	"shell.c"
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
	cmpl	$138, %ebx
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
	.string	"echo \"a  b\" 'c  d' e\\ f; x=\"1  2\"; echo $x \"$x\" '$x' \"\\$x \\\\ \\\" \\a\""
	.align 8
.LC11:
	.string	"IFS=:; x=a:b::c:; for i in $x; do echo \"[$i]\"; done; set -- $x; echo $#"
	.align 8
.LC12:
	.string	"x=\" a b \"; set -- $x; echo $# \"$1\"; set -- \"$x\"; echo $#; set -- \"\"$x\"\"; echo $#; echo $*; IFS=-; echo \"$*\" \"$@\""
	.align 8
.LC13:
	.string	"set -- a \"b c\" d; for i; do echo $i; done; for i in \"$@\"; do echo \"[$i]\"; done; for i in $@; do echo \"<$i>\"; done; echo \"x$@y\"; echo \"$#\""
	.align 8
.LC14:
	.string	"unset x; echo ${x:-d} ${x-e} ${x:=f} $x ${x:+g} ${x+h}; x=; echo \"[${x:-d}] [${x-e}] [${x:+g}] [${x+h}]\"; echo ${#x} ; y=hello; echo ${#y}"
	.align 8
.LC15:
	.string	"x=/a/b/c.tar.gz; echo ${x##*/} ${x#*/} ${x%.*} ${x%%.*} ${x%/*} \"${x#/a}\" ${x%\"gz\"}"
	.align 8
.LC16:
	.string	"x='*'; echo \"$x\"; touch a1 a2 b1; echo * a* [ab]1 ?2 nothing* \"*\" $x '*'1; echo .*z; x='a*'; echo $x; set -f; echo $x"
	.align 8
.LC17:
	.string	"if true; then echo y; else echo n; fi; if false; then echo y; elif true; then echo e; fi; if false; then :; fi; echo $?"
	.align 8
.LC18:
	.string	"i=0; while [ $i -lt 5 ]; do i=$((i+1)); [ $i = 2 ] && continue; [ $i = 4 ] && break; echo $i; done; until [ $i = 0 ]; do i=$((i-1)); done; echo $i"
	.align 8
.LC19:
	.string	"for i in 1 2 3; do for j in a b c; do [ $j = b ] && continue 2; [ $i = 3 ] && break 2; echo $i$j; done; done; echo end"
	.align 8
.LC20:
	.string	"case abc in a) echo 1;; a*|b) echo 2;; *) echo 3;; esac; case x in y) ;; esac; echo $?; case '*' in '*') echo star;; esac; case ab in (a[!c]) echo not;; esac"
	.align 8
.LC21:
	.string	"f() { echo \"$1 $#\"; return 3; echo no; }; f a b; echo $?; g() ( x=5; echo $x ); x=1; g; echo $x; h() { x=9; }; h; echo $x"
	.align 8
.LC22:
	.string	"f() { local x=2 y; echo $x \"[$y]\"; x=3; }; x=1; y=7; f; echo $x $y"
	.align 8
.LC23:
	.string	"f() { [ $1 -le 1 ] && { echo 1; return; }; echo $(( $1 * $(f $(($1-1))) )); }; f 6"
	.align 8
.LC24:
	.string	"echo $((1+2*3)) $(( (1+2)*3 )) $((7/2)) $((-7/2)) $((-7%3)) $((1<<4)) $((255>>2)) $((5&3)) $((5|3)) $((5^3)) $((~5)) $((!0)) $((!7)) $((3>2)) $((3<=2)) $((1&&0)) $((1||0)) $((1?2:3)) $((0x1f)) $((010)) $((-3))"
	.align 8
.LC25:
	.string	"x=5; echo $((x+1)) $(($x*2)) $((x+=3)) $x $((x=2)) $((x*=5)) $((x/=3)) $x $((x<<=2)) $((y+1))"
	.section	.rodata.str1.1
.LC26:
	.string	"echo $((1/0)); echo after"
.LC27:
	.string	"echo $((1+)); echo after"
.LC28:
	.string	"echo $((08)); echo after"
	.section	.rodata.str1.8
	.align 8
.LC29:
	.string	"echo abc | cat | cat; echo one two | while read a b; do echo \"$b $a\"; done"
	.align 8
.LC30:
	.string	"echo foo > f; cat f; echo bar >> f; cat < f; cat f f | wc -l; wc f; cat nothing; echo $?; cat < nothing; echo $?"
	.align 8
.LC31:
	.string	"cat <<E\nhello $((1+1)) `echo x` $(echo y) \\$z \"q\" 'r'\n  indented\nE"
	.align 8
.LC32:
	.string	"cat <<'E'\nhello $((1+1)) `echo x` \\$z\nE"
	.section	.rodata.str1.1
.LC33:
	.string	"cat <<-E\n\ttab\n\t\ttwo\n\tE"
	.section	.rodata.str1.8
	.align 8
.LC34:
	.string	"cat <<A; cat <<B\nfirst\nA\nsecond\nB"
	.align 8
.LC35:
	.string	"x=$(echo a; echo b; echo; echo); echo \"$x\" \"|\"; echo $x; echo \"$(echo \"nested $(echo \"deep\")\")\""
	.align 8
.LC36:
	.string	"echo `echo a \\`echo b\\``; echo \"`echo \"q\"`\"; x=`false`; echo $?; x=$(exit 5); echo $?"
	.align 8
.LC37:
	.string	"foo; echo $?; ./foo; echo $?; mkdir d; ./d; echo $?; touch e; ./e; echo $?; /nonexist/x; echo $?"
	.align 8
.LC38:
	.string	"printf '#!/bin/sh\\necho script $0 $1 $#\\n' > s; chmod 2>/dev/null; sh s a b; echo 'echo plain $1' > p; sh p q"
	.align 8
.LC39:
	.string	"echo out; echo err >&2; { echo a; echo b >&2; } 2>/dev/null; { echo c; echo d >&2; } >/dev/null"
	.align 8
.LC40:
	.string	"exec 3>f; echo three >&3; exec 3>&-; cat f; echo x >&3; echo $?"
	.align 8
.LC41:
	.string	"exec 4<<E\nline1\nline2\nE\nread a <&4; read b <&4; echo $b $a; exec 4<&-; read c <&4; echo $?"
	.align 8
.LC42:
	.string	"(echo sub; exit 3); echo $?; { echo grp; }; (cd /; pwd); x=1; (x=2); echo $x"
	.align 8
.LC43:
	.string	"! true; echo $?; ! false; echo $?; true && false || echo or; false && echo no; echo $?; true || echo no; echo $?"
	.align 8
.LC44:
	.string	"set -e; false || true; if false; then :; fi; ! true; echo here; false; echo not"
	.align 8
.LC45:
	.string	"set -e; f() { false; echo in; }; f || echo no; f; echo not"
	.section	.rodata.str1.1
.LC46:
	.string	"set -e; x=$(false); echo not"
.LC47:
	.string	"set -e; (false); echo not"
	.section	.rodata.str1.8
	.align 8
.LC48:
	.string	"set -e; false | true; echo yes; true | false; echo not"
	.section	.rodata.str1.1
.LC49:
	.string	"set -u; echo $x; echo not"
	.section	.rodata.str1.8
	.align 8
.LC50:
	.string	"set -u; echo ${x-ok}; echo \"$@\" $#; echo $1"
	.align 8
.LC51:
	.string	"set -x; x=1; echo $x \"a b\"; y=2 echo z; for i in 1 2; do :; done; echo hi > f; [ 1 = 1 ]"
	.align 8
.LC52:
	.string	"set -- a b c; shift; echo $*; shift 2; echo $#; shift; echo not"
	.align 8
.LC53:
	.string	"x=1; export x; sh -c 'echo $x'; y=2 sh -c 'echo $y'; echo \"[$y]\"; z=3; sh -c 'echo [$z]'; export z=4; sh -c 'echo $z'; unset z; sh -c 'echo [$z]'"
	.section	.rodata.str1.1
.LC54:
	.string	"readonly r=1; r=2; echo not"
	.section	.rodata.str1.8
	.align 8
.LC55:
	.string	"readonly r=1; unset r; echo not"
	.align 8
.LC56:
	.string	"trap 'echo bye' EXIT; echo hi; exit 3"
	.align 8
.LC57:
	.string	"trap 'echo bye $?' EXIT; false"
	.align 8
.LC58:
	.string	"trap 'echo bye' EXIT; (echo sub); echo $(echo cs); trap - EXIT; echo e"
	.align 8
.LC59:
	.string	"trap 'echo x' EXIT INT; trap; trap '' TERM; trap"
	.align 8
.LC60:
	.string	"eval 'echo $((1+1))' ';' echo b; x='echo hi'; $x; eval \"y=5\"; echo $y; eval; echo $?"
	.align 8
.LC61:
	.string	"echo 'v=7; echo in $1' > lib; . ./lib; echo $v; . ./nothing; echo not"
	.align 8
.LC62:
	.string	"echo 'return 4; echo no' > lib; . ./lib; echo $?"
	.align 8
.LC63:
	.string	"test 1 -eq 1; echo $?; [ a = b ]; echo $?; [ ! a = b ]; echo $?; [ -z \"\" ]; echo $?; [ -n \"\" ]; echo $?; [ ]; echo $?; [ x ]; echo $?; [ 1 -lt 2 -a 2 -gt 1 ]; echo $?; [ 1 -lt 1 -o 2 -ge 2 ]; echo $?; [ \\( 1 = 1 \\) ]; echo $?"
	.align 8
.LC64:
	.string	"[ a -eq 1 ]; echo $?; [ 1 = 1; echo $?; [ a b ]; echo $?; test a b c; echo $?"
	.align 8
.LC65:
	.string	"touch f; mkdir d; echo x > g; [ -f f ]; echo $?; [ -d d ]; echo $?; [ -e h ]; echo $?; [ -s f ]; echo $?; [ -s g ]; echo $?; [ -r g ]; echo $?; [ -d f ]; echo $?; [ -x d ]; echo $?; [ -L f ]; echo $?"
	.align 8
.LC66:
	.string	"printf '%s-%d-%x-%o-%c|%5s|%-5s|%05d|%.2s\\n' a 10 255 8 xyz ab cd 42 long; printf 'a\\tb\\n'; printf '%s\\n' a b c; printf '%s %s\\n' a b c; printf '%%\\n'; printf '%d\\n' 0x10 010 \"'a\"; printf 'no newline'; echo; printf '%b\\n' 'a\\tb\\0101'; printf '\\101\\n'"
	.align 8
.LC67:
	.string	"printf '%d\\n' abc; echo $?; printf '%d\\n' 12x; echo $?; printf '%s|'; echo; printf '%5.1f %e %g\\n' 3.14159 1000 0.5"
	.align 8
.LC68:
	.string	"echo -n a; echo b; echo 'a\\tb\\nc'; echo 'x\\cy'; echo z; echo -e a; echo -- a; echo '\\0101'"
	.align 8
.LC69:
	.string	"echo \"1 2 3\" | { read a b; echo \"$a|$b\"; }; echo \"a:b:c\" | { IFS=: read x y; echo \"$x|$y\"; }; printf 'a\\\\b\\n' | { read x; echo \"$x\"; }; printf 'a\\\\b\\n' | { read -r x; echo \"$x\"; }; printf 'no nl' | { read x; echo $? $x; }"
	.align 8
.LC70:
	.string	"printf ' a  b  \\n' | { read x; echo \"[$x]\"; }; printf 'a:b:\\n' | { IFS=: read x y; echo \"[$x][$y]\"; }; printf 'a:b::\\n' | { IFS=: read x y; echo \"[$x][$y]\"; }; printf 'a: b :c\\n' | { IFS=' :' read x y z; echo \"[$x][$y][$z]\"; }"
	.align 8
.LC71:
	.string	"printf 'a\\\\\\nb\\n' | { read x; echo \"$x\"; }; printf '\\\\ a b\\n' | { read x y; echo \"[$x][$y]\"; }"
	.align 8
.LC72:
	.string	"while read l; do echo \"> $l\"; done <<E\none\ntwo\nE"
	.align 8
.LC73:
	.string	"while getopts ab:c o -a -b x -cb y rest; do echo \"$o $OPTARG $OPTIND\"; done; shift 0; echo $OPTIND"
	.align 8
.LC74:
	.string	"while getopts :ab: o -x -b; do echo \"$o $OPTARG\"; done"
	.align 8
.LC75:
	.string	"while getopts ab: o -x -b; do echo \"$o $OPTARG\"; done"
	.align 8
.LC76:
	.string	"mkdir -p a/b; cd a/b; echo ${PWD##*/}; cd ..; echo ${PWD##*/}; cd - >/dev/null; echo ${PWD##*/}; cd nowhere; echo $?; cd; echo $?"
	.align 8
.LC77:
	.string	"type cd echo foo f; f() { :; }; type f; command -v cd; command -v f; command -v nothing; echo $?; command echo hi; command -v if"
	.align 8
.LC78:
	.string	"sleep 0.05 & wait $!; echo $?; (exit 7) & wait $!; echo $?; wait; echo $?; wait 9999; echo $?"
	.align 8
.LC79:
	.string	"sh -c 'kill -9 $$'; echo $?; sh -c 'kill -TERM $$'; echo $?; sh -c 'kill -ABRT $$'; echo $?; kill -0 $$; echo $?"
	.align 8
.LC80:
	.string	"sleep 5 & kill $!; wait $!; echo $?"
	.align 8
.LC81:
	.string	"echo $0 $# $-; sh -c 'echo $0 $1 $@' n a b; sh -c 'echo $0'"
	.section	.rodata.str1.1
.LC82:
	.string	"if then fi"
.LC83:
	.string	"echo a; for; do"
.LC84:
	.string	"echo 'unterminated"
.LC85:
	.string	"echo \"unterm"
.LC86:
	.string	"echo $(echo a"
.LC87:
	.string	"case x in"
.LC88:
	.string	"while true; do echo a; break"
.LC89:
	.string	"echo a ;; b"
.LC90:
	.string	")"
.LC91:
	.string	"echo a &&"
	.section	.rodata.str1.8
	.align 8
.LC92:
	.string	"{ echo a; } | { cat; echo b; }; { echo x; } > f; cat f; for i in 1 2; do echo $i; done | cat; if true; then echo t; fi > g; cat g"
	.align 8
.LC93:
	.string	"x=a; x=${x}b; echo ${x}c$x\"d\"; echo a$x; y=$x$x; echo $y; a=1 b=2; echo $a$b; echo ~ | wc -l; HOME=/h; echo ~ ~/x \"~\" a~; x=~/y; echo $x"
	.section	.rodata.str1.1
.LC94:
	.string	"echo a#b #c; # comment"
	.section	.rodata.str1.8
	.align 8
.LC95:
	.string	"echo a \\\nb; echo \"a\\\nb\"; echo 'a\\\nb'"
	.align 8
.LC96:
	.string	"x='a b'; case $x in \"a b\") echo q;; esac; case \"$x\" in a\\ b) echo r;; esac; p='a*'; case abc in $p) echo s;; esac; case abc in \"$p\") echo t;; *) echo u;; esac"
	.align 8
.LC97:
	.string	"ls; touch b a; mkdir d; ls; ls -a; ls d; ls nothing; echo $?; ls -d d a; ls -p; ls -1 a d; rm a; ls; rm -r d; ls; rm nothing; echo $?; rm -f nothing; echo $?"
	.align 8
.LC98:
	.string	"mkdir d; mkdir d; echo $?; mkdir -p d/e/f; ls d; rmdir d; echo $?; rmdir d/e/f; ls d/e; cp a b; echo hi > a; cp a b; cat b; mv b c; ls; cp -r d e; ls e; mv a c d; ls d; cp a; echo $?; mv; echo $?"
	.align 8
.LC99:
	.ascii	"seq 3; seq 2 4; seq 1 2 7;"
	.string	" seq 3 -1 1; seq 0 0.5 1; seq 5 | head -2; seq 5 | tail -n 2; seq 5 | tail -n +4; seq 5 | head -n -3; seq 12 | sort | head -4; seq 12 | sort -n | tail -1; seq 3 | sort -r; printf 'b\\na\\nb\\n' | sort -u; seq 100 | wc -l; echo a b c | wc; echo abc | head -c 2"
	.align 8
.LC100:
	.string	"seq 3 | tee f g; cat f g | wc -l; echo x | tee -a f; wc -l f g; basename /a/b.c .c; basename a/; dirname /a/b /a a /a/b/; env -i A=1 env; env -i; FOO=bar env | head -0; env -u FOO true; echo $?"
	.align 8
.LC101:
	.string	"true | exit 3; echo $?; exit 2; echo no"
	.section	.rodata.str1.1
.LC102:
	.string	"exit foo; echo no"
.LC103:
	.string	"return 3; echo no"
	.section	.rodata.str1.8
	.align 8
.LC104:
	.string	"break; echo a; continue; echo b"
	.align 8
.LC105:
	.string	"umask 027; umask; umask 022; touch f; ls -l f | head -c 10; echo; umask 077; mkdir d; ls -ld d | head -c 10; echo"
	.align 8
.LC106:
	.string	"x=1; unset x; echo ${x-unset}; f() { echo f; }; unset -f f; f; echo $?; set | head -0; set a b; echo $1; set --; echo $#; set -; echo $#"
	.section	.rodata.str1.1
.LC107:
	.string	"echo ${x?bad}; echo no"
.LC108:
	.string	"echo ${x:?}; echo no"
.LC109:
	.string	"echo ${x!y}; echo no"
	.section	.rodata.str1.8
	.align 8
.LC110:
	.string	"x=abcabc; echo ${x#*b} ${x##*b} ${x%b*} ${x%%b*} ${x#z} ${x%} ; echo ${x#[a]} ${x%[!a]}; p=ab; echo ${x#$p} ${x#\"$p\"}"
	.align 8
.LC111:
	.string	"set -- 'a b' c; f() { echo $#; }; f \"$@\"; f $@; f \"$*\"; f \"$@\"x; f; set --; f \"$@\"; f \"$*\"; f x\"$@\""
	.align 8
.LC112:
	.string	"x=\"a'b\"; echo \"$x\" \"${x}\" \"${y:-\"q r\"}\" ${y:-'s t'} \"${y:-'u'}\""
	.align 8
.LC113:
	.string	"f() { cat; }; echo piped | f; f <<E\nheredoc\nE"
	.align 8
.LC114:
	.string	"f() { echo $1; } > f; f z; cat f"
	.align 8
.LC115:
	.string	"echo a >/dev/full; echo $?; echo > /dev/null; cat /dev/null; echo $?"
	.align 8
.LC116:
	.string	"echo abc > f; exec < f; read x; echo $x; exec 2>&1; nope; echo $?"
	.section	.rodata.str1.1
.LC117:
	.string	"exec echo gone; echo no"
.LC118:
	.string	"exec nothing; echo no"
	.section	.rodata.str1.8
	.align 8
.LC119:
	.string	"true; echo $?; x=$(echo a) true; echo $?; x=$(false) ; echo $?; x=1 y=$x; echo \"[$y]\""
	.align 8
.LC120:
	.string	"echo \"${x:-$(echo cmd)}\" \"${x:-$((1+1))}\" ${x:-a b}; set -- ${x:-a b \"c d\"}; echo $#"
	.align 8
.LC121:
	.string	"echo a|cat;echo b&&echo c||echo d;(echo e);{ echo f;}"
	.align 8
.LC122:
	.string	"for i in; do echo no; done; echo $?; for i in a b\ndo echo $i\ndone"
	.align 8
.LC123:
	.string	"if [ 1 = 1 ]\nthen\n  echo multi\nelse\n  echo no\nfi"
	.align 8
.LC124:
	.string	"sh -c 'exit 200'; echo $?; sh -c 'exit 300'; echo $?; sh nofile; echo $?; sh -z; echo $?; echo 'echo from stdin $1' | sh -s arg"
	.align 8
.LC125:
	.string	"set -C; echo a > f; echo b > f; echo $?; cat f; echo c >| f; cat f"
	.align 8
.LC126:
	.string	"set -a; q=5; sh -c 'echo $q'; set +a; w=6; sh -c 'echo [$w]'"
	.align 8
.LC127:
	.string	"x=5; [ \"$x\" -gt 3 ] && echo big; [ -z \"$nothing\" ] && echo empty; test -n \"$x\" -a \"$x\" != 6 && echo both"
	.align 8
.LC128:
	.string	"command nothing; echo $?; command exit 3; echo no"
	.align 8
.LC129:
	.string	"hash; wait; echo $?; times | wc -l; ulimit -c 0; echo $?"
	.align 8
.LC130:
	.string	"cat - < /dev/null; echo hi | cat - ; echo x > a; echo y | cat a - a"
	.align 8
.LC131:
	.string	"a=1; a=2 b=$a sh -c 'echo $a $b'; echo $a; a=3 :; echo $a; a=4 true; echo $a; a=5 eval 'echo $a'; echo $a"
	.align 8
.LC132:
	.string	"echo \"$(cat <<E\nin subst $((2*3))\nE\n)\""
	.align 8
.LC133:
	.string	"x=$(cat <<'E'\nraw $x ' \"\nE\n); echo \"$x\""
	.section	.rodata.str1.1
.LC134:
	.string	"alias ll='echo aliased'; ll a"
	.section	.rodata.str1.8
	.align 8
.LC135:
	.string	"f() { return; }; false; f; echo $?; f() { false; return; }; f; echo $?; f() { :; }; false; f; echo $?"
	.align 8
.LC136:
	.string	"printf '%s\\n' \"$(printf 'a\\n\\n')\" x; printf %s\\\\n 'a b'; printf '%*d|\\n' 5 3; printf '%-+5d|% d|%#x\\n' 3 4 255"
	.align 8
.LC137:
	.string	"echo $(( 2147483647 + 1 )) $(( 4294967296 * 4 )) $((9007199254740991))"
	.align 8
.LC138:
	.string	"ls /nothing/x >f 2>&1; cat f; echo a 1>&2 2>/dev/null; echo b 2>&1 >/dev/null; ( echo c >&2 ) 2>&1 | cat"
	.align 8
.LC139:
	.string	"trap 'echo caught; x=1' TERM\nkill -TERM $$\necho after $x\nkill -0 $$ && echo alive\nf() { trap 'echo int' INT; kill -INT $$; }; f\n(trap 'echo subexit' EXIT; exit 4); echo $?"
	.align 8
.LC140:
	.string	"fact() { local n=$1; if [ $n -le 1 ]; then echo 1; else echo $((n * $(fact $((n-1))))); fi; }\nfact 10\ncount() { [ $1 -gt 0 ] && { echo -n \"$1 \"; count $(($1-1)); }; }\ncount 9; echo"
	.align 8
.LC141:
	.ascii	"mkdir -p src/lib\nfor n in one two three; do echo \"$n file\""
	.ascii	" > src/$n.txt; done\nfor f in src/*.txt; do "
	.string	"b=${f##*/}; mv \"$f\" \"src/lib/${b%.txt}.md\"; done\nls src src/lib\ncat src/lib/*.md | sort | while read name rest; do printf '%-6s|%s\\n' \"$name\" \"$rest\"; done\ntotal=0; for n in 1 2 3 4; do total=$((total + n)); done; echo \"total $total\"\nrm -rf src; ls | wc -l"
	.align 8
.LC142:
	.ascii	"case $# in 0) echo none;; esac\ncase \"a b\" in a*b) echo q;"
	.ascii	"; esac\ncase '[' in '[') echo b;; esac\ncase x in [a-w]) ech"
	.ascii	"o no;; [!a-w]) ech"
	.string	"o yes;; esac\ncase ] in []]) echo close;; esac\ncase - in [a-]) echo dash;; esac\ncase 5 in [[:digit:]]) echo digit;; esac\ncase A in [[:lower:]]) echo lower;; [[:upper:]]) echo upper;; esac\ncase 'a\\b' in a\\\\b) echo back;; esac\ncase '' in '') echo empty;; esac"
	.align 8
.LC143:
	.string	"exec 5>&1 >file; echo in; exec >&5 5>&-; echo out; cat file\n{ echo 1; echo 2 >&2; } 2>&1 | sort -r\nf() { echo out; echo err >&2; }\nx=$(f 2>&1 >/dev/null); echo \"x=$x\"\ny=$(f 2>/dev/null); echo \"y=$y\"\nf 3>&1 1>&2 2>&3 | cat"
	.align 8
.LC144:
	.string	"set -- 1 2 3 4 5 6 7 8 9 ten eleven\necho $10 ${10} ${11} $#; shift 9; echo $1 $@\nset -- \"$@\" more; echo $#; for x do echo -n \"<$x>\"; done; echo"
	.align 8
.LC145:
	.string	"set -e\nf() { echo in f; return 1; }\nif f; then echo no; fi\nf || echo caught\nx=$(f) || echo sub\nwhile f; do :; done\necho still\nf && echo no\necho here\n{ f; echo unreachable; }"
	.align 8
.LC146:
	.string	"echo \"a\nb\" 'c\nd'\nx=\"line1\nline2\"; echo $x; echo \"$x\"\necho \\\n continued\nif true\nthen echo t # comment with 'quote\nfi\necho \"back\\\\slash\" \"do\\$llar\" \"q\\\"q\" \"t\\`t\" \"o\\ther\"\necho 'it'\"'\"'s'"
	.align 8
.LC147:
	.string	"until read x; do echo never; done <<X\nv\nX\necho $x\nwhile read -r a b; do echo \"$b:$a\"; done <<X | sort\n1 z\n2 y\nX\ncat <<X && echo after\nbody\nX\nf() { cat <<X\nin $1\nX\n}\nf arg"
	.section	.data.rel.ro.local,"aw"
	.align 32
	.type	scripts, @object
	.size	scripts, 1104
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
	.quad	.LC33
	.quad	.LC34
	.quad	.LC35
	.quad	.LC36
	.quad	.LC37
	.quad	.LC38
	.quad	.LC39
	.quad	.LC40
	.quad	.LC41
	.quad	.LC42
	.quad	.LC43
	.quad	.LC44
	.quad	.LC45
	.quad	.LC46
	.quad	.LC47
	.quad	.LC48
	.quad	.LC49
	.quad	.LC50
	.quad	.LC51
	.quad	.LC52
	.quad	.LC53
	.quad	.LC54
	.quad	.LC55
	.quad	.LC56
	.quad	.LC57
	.quad	.LC58
	.quad	.LC59
	.quad	.LC60
	.quad	.LC61
	.quad	.LC62
	.quad	.LC63
	.quad	.LC64
	.quad	.LC65
	.quad	.LC66
	.quad	.LC67
	.quad	.LC68
	.quad	.LC69
	.quad	.LC70
	.quad	.LC71
	.quad	.LC72
	.quad	.LC73
	.quad	.LC74
	.quad	.LC75
	.quad	.LC76
	.quad	.LC77
	.quad	.LC78
	.quad	.LC79
	.quad	.LC80
	.quad	.LC81
	.quad	.LC82
	.quad	.LC83
	.quad	.LC84
	.quad	.LC85
	.quad	.LC86
	.quad	.LC87
	.quad	.LC88
	.quad	.LC89
	.quad	.LC90
	.quad	.LC91
	.quad	.LC92
	.quad	.LC93
	.quad	.LC94
	.quad	.LC95
	.quad	.LC96
	.quad	.LC97
	.quad	.LC98
	.quad	.LC99
	.quad	.LC100
	.quad	.LC101
	.quad	.LC102
	.quad	.LC103
	.quad	.LC104
	.quad	.LC105
	.quad	.LC106
	.quad	.LC107
	.quad	.LC108
	.quad	.LC109
	.quad	.LC110
	.quad	.LC111
	.quad	.LC112
	.quad	.LC113
	.quad	.LC114
	.quad	.LC115
	.quad	.LC116
	.quad	.LC117
	.quad	.LC118
	.quad	.LC119
	.quad	.LC120
	.quad	.LC121
	.quad	.LC122
	.quad	.LC123
	.quad	.LC124
	.quad	.LC125
	.quad	.LC126
	.quad	.LC127
	.quad	.LC128
	.quad	.LC129
	.quad	.LC130
	.quad	.LC131
	.quad	.LC132
	.quad	.LC133
	.quad	.LC134
	.quad	.LC135
	.quad	.LC136
	.quad	.LC137
	.quad	.LC138
	.quad	.LC139
	.quad	.LC140
	.quad	.LC141
	.quad	.LC142
	.quad	.LC143
	.quad	.LC144
	.quad	.LC145
	.quad	.LC146
	.quad	.LC147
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
