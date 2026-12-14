	.arch armv7-a
	.fpu vfpv3-d16
	.eabi_attribute 28, 1
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 2
	.eabi_attribute 30, 2
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"shell.c"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC4:
	.ascii	"%d:\012\000"
	.align	2
.LC5:
	.ascii	"w\000"
	.align	2
.LC6:
	.ascii	"/dev/null\000"
	.align	2
.LC7:
	.ascii	"-c\000"
	.align	2
.LC8:
	.ascii	"sh\000"
	.align	2
.LC9:
	.ascii	"/bin/sh\000"
	.align	2
.LC10:
	.ascii	"exit %d, signal %d\012\000"
	.align	2
.LC11:
	.ascii	"rm -rf w\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	movs	r4, #0
	ldr	r3, .L8
	sub	sp, sp, #28
	ldr	r8, .L8+4
.LPIC0:
	add	r3, pc
	ldr	r6, .L8+8
	add	r9, sp, #12
.LPIC1:
	add	r8, pc
.LPIC2:
	add	r6, pc
	mov	r7, r4
	ldm	r3, {r0, r1, r2}
	stm	r9, {r0, r1, r2}
.L3:
	mov	r1, r4
	mov	r0, r8
	bl	printf(PLT)
	movs	r0, #0
	bl	fflush(PLT)
	movw	r1, #493
	mov	r0, r6
	bl	mkdir(PLT)
	bl	fork(PLT)
	str	r7, [sp, #8]
	mov	r5, r0
	cbz	r0, .L7
	movs	r2, #0
	add	r1, sp, #8
	bl	waitpid(PLT)
	ldr	r1, [sp, #8]
	ldr	r0, .L8+12
	adds	r4, r4, #1
	and	r2, r1, #127
.LPIC9:
	add	r0, pc
	ubfx	r1, r1, #8, #8
	bl	printf(PLT)
	movs	r0, #0
	bl	fflush(PLT)
	ldr	r0, .L8+16
.LPIC10:
	add	r0, pc
	bl	system(PLT)
	cmp	r4, #138
	bne	.L3
	movs	r0, #0
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L7:
	mov	r0, r6
	bl	chdir(PLT)
	ldr	r0, .L8+20
	mov	r1, r5
.LPIC4:
	add	r0, pc
	bl	open(PLT)
	mov	r1, r5
	bl	dup2(PLT)
	movs	r1, #2
	movs	r0, #1
	bl	dup2(PLT)
	ldr	r3, .L8+24
	ldr	r2, .L8+28
.LPIC5:
	add	r3, pc
	ldr	r1, .L8+32
	ldr	r0, .L8+36
.LPIC6:
	add	r2, pc
.LPIC7:
	add	r1, pc
	strd	r5, r9, [sp]
	ldr	r3, [r3, r4, lsl #2]
.LPIC8:
	add	r0, pc
	bl	execle(PLT)
	movs	r0, #99
	bl	_exit(PLT)
.L9:
	.align	2
.L8:
	.word	.LANCHOR0-(.LPIC0+4)
	.word	.LC4-(.LPIC1+4)
	.word	.LC5-(.LPIC2+4)
	.word	.LC10-(.LPIC9+4)
	.word	.LC11-(.LPIC10+4)
	.word	.LC6-(.LPIC4+4)
	.word	.LANCHOR1-(.LPIC5+4)
	.word	.LC7-(.LPIC6+4)
	.word	.LC8-(.LPIC7+4)
	.word	.LC9-(.LPIC8+4)
	.size	main, .-main
	.section	.rodata.str1.4
	.align	2
.LC0:
	.ascii	"PATH=/bin:/usr/bin\000"
	.align	2
.LC1:
	.ascii	"HOME=/tmp\000"
	.align	2
.LC12:
	.ascii	"echo \"a  b\" 'c  d' e\\ f; x=\"1  2\"; echo $x \"$"
	.ascii	"x\" '$x' \"\\$x \\\\ \\\" \\a\"\000"
	.align	2
.LC13:
	.ascii	"IFS=:; x=a:b::c:; for i in $x; do echo \"[$i]\"; do"
	.ascii	"ne; set -- $x; echo $#\000"
	.align	2
.LC14:
	.ascii	"x=\" a b \"; set -- $x; echo $# \"$1\"; set -- \"$x"
	.ascii	"\"; echo $#; set -- \"\"$x\"\"; echo $#; echo $*; I"
	.ascii	"FS=-; echo \"$*\" \"$@\"\000"
	.align	2
.LC15:
	.ascii	"set -- a \"b c\" d; for i; do echo $i; done; for i "
	.ascii	"in \"$@\"; do echo \"[$i]\"; done; for i in $@; do "
	.ascii	"echo \"<$i>\"; done; echo \"x$@y\"; echo \"$#\"\000"
	.align	2
.LC16:
	.ascii	"unset x; echo ${x:-d} ${x-e} ${x:=f} $x ${x:+g} ${x"
	.ascii	"+h}; x=; echo \"[${x:-d}] [${x-e}] [${x:+g}] [${x+h"
	.ascii	"}]\"; echo ${#x} ; y=hello; echo ${#y}\000"
	.align	2
.LC17:
	.ascii	"x=/a/b/c.tar.gz; echo ${x##*/} ${x#*/} ${x%.*} ${x%"
	.ascii	"%.*} ${x%/*} \"${x#/a}\" ${x%\"gz\"}\000"
	.align	2
.LC18:
	.ascii	"x='*'; echo \"$x\"; touch a1 a2 b1; echo * a* [ab]1"
	.ascii	" ?2 nothing* \"*\" $x '*'1; echo .*z; x='a*'; echo "
	.ascii	"$x; set -f; echo $x\000"
	.align	2
.LC19:
	.ascii	"if true; then echo y; else echo n; fi; if false; th"
	.ascii	"en echo y; elif true; then echo e; fi; if false; th"
	.ascii	"en :; fi; echo $?\000"
	.align	2
.LC20:
	.ascii	"i=0; while [ $i -lt 5 ]; do i=$((i+1)); [ $i = 2 ] "
	.ascii	"&& continue; [ $i = 4 ] && break; echo $i; done; un"
	.ascii	"til [ $i = 0 ]; do i=$((i-1)); done; echo $i\000"
	.align	2
.LC21:
	.ascii	"for i in 1 2 3; do for j in a b c; do [ $j = b ] &&"
	.ascii	" continue 2; [ $i = 3 ] && break 2; echo $i$j; done"
	.ascii	"; done; echo end\000"
	.align	2
.LC22:
	.ascii	"case abc in a) echo 1;; a*|b) echo 2;; *) echo 3;; "
	.ascii	"esac; case x in y) ;; esac; echo $?; case '*' in '*"
	.ascii	"') echo star;; esac; case ab in (a[!c]) echo not;; "
	.ascii	"esac\000"
	.align	2
.LC23:
	.ascii	"f() { echo \"$1 $#\"; return 3; echo no; }; f a b; "
	.ascii	"echo $?; g() ( x=5; echo $x ); x=1; g; echo $x; h()"
	.ascii	" { x=9; }; h; echo $x\000"
	.align	2
.LC24:
	.ascii	"f() { local x=2 y; echo $x \"[$y]\"; x=3; }; x=1; y"
	.ascii	"=7; f; echo $x $y\000"
	.align	2
.LC25:
	.ascii	"f() { [ $1 -le 1 ] && { echo 1; return; }; echo $(("
	.ascii	" $1 * $(f $(($1-1))) )); }; f 6\000"
	.align	2
.LC26:
	.ascii	"echo $((1+2*3)) $(( (1+2)*3 )) $((7/2)) $((-7/2)) $"
	.ascii	"((-7%3)) $((1<<4)) $((255>>2)) $((5&3)) $((5|3)) $("
	.ascii	"(5^3)) $((~5)) $((!0)) $((!7)) $((3>2)) $((3<=2)) $"
	.ascii	"((1&&0)) $((1||0)) $((1?2:3)) $((0x1f)) $((010)) $("
	.ascii	"(-3))\000"
	.align	2
.LC27:
	.ascii	"x=5; echo $((x+1)) $(($x*2)) $((x+=3)) $x $((x=2)) "
	.ascii	"$((x*=5)) $((x/=3)) $x $((x<<=2)) $((y+1))\000"
	.align	2
.LC28:
	.ascii	"echo $((1/0)); echo after\000"
	.align	2
.LC29:
	.ascii	"echo $((1+)); echo after\000"
	.align	2
.LC30:
	.ascii	"echo $((08)); echo after\000"
	.align	2
.LC31:
	.ascii	"echo abc | cat | cat; echo one two | while read a b"
	.ascii	"; do echo \"$b $a\"; done\000"
	.align	2
.LC32:
	.ascii	"echo foo > f; cat f; echo bar >> f; cat < f; cat f "
	.ascii	"f | wc -l; wc f; cat nothing; echo $?; cat < nothin"
	.ascii	"g; echo $?\000"
	.align	2
.LC33:
	.ascii	"cat <<E\012hello $((1+1)) `echo x` $(echo y) \\$z \""
	.ascii	"q\" 'r'\012  indented\012E\000"
	.align	2
.LC34:
	.ascii	"cat <<'E'\012hello $((1+1)) `echo x` \\$z\012E\000"
	.align	2
.LC35:
	.ascii	"cat <<-E\012\011tab\012\011\011two\012\011E\000"
	.align	2
.LC36:
	.ascii	"cat <<A; cat <<B\012first\012A\012second\012B\000"
	.align	2
.LC37:
	.ascii	"x=$(echo a; echo b; echo; echo); echo \"$x\" \"|\";"
	.ascii	" echo $x; echo \"$(echo \"nested $(echo \"deep\")\""
	.ascii	")\"\000"
	.align	2
.LC38:
	.ascii	"echo `echo a \\`echo b\\``; echo \"`echo \"q\"`\"; "
	.ascii	"x=`false`; echo $?; x=$(exit 5); echo $?\000"
	.align	2
.LC39:
	.ascii	"foo; echo $?; ./foo; echo $?; mkdir d; ./d; echo $?"
	.ascii	"; touch e; ./e; echo $?; /nonexist/x; echo $?\000"
	.align	2
.LC40:
	.ascii	"printf '#!/bin/sh\\necho script $0 $1 $#\\n' > s; c"
	.ascii	"hmod 2>/dev/null; sh s a b; echo 'echo plain $1' > "
	.ascii	"p; sh p q\000"
	.align	2
.LC41:
	.ascii	"echo out; echo err >&2; { echo a; echo b >&2; } 2>/"
	.ascii	"dev/null; { echo c; echo d >&2; } >/dev/null\000"
	.align	2
.LC42:
	.ascii	"exec 3>f; echo three >&3; exec 3>&-; cat f; echo x "
	.ascii	">&3; echo $?\000"
	.align	2
.LC43:
	.ascii	"exec 4<<E\012line1\012line2\012E\012read a <&4; rea"
	.ascii	"d b <&4; echo $b $a; exec 4<&-; read c <&4; echo $?"
	.ascii	"\000"
	.align	2
.LC44:
	.ascii	"(echo sub; exit 3); echo $?; { echo grp; }; (cd /; "
	.ascii	"pwd); x=1; (x=2); echo $x\000"
	.align	2
.LC45:
	.ascii	"! true; echo $?; ! false; echo $?; true && false ||"
	.ascii	" echo or; false && echo no; echo $?; true || echo n"
	.ascii	"o; echo $?\000"
	.align	2
.LC46:
	.ascii	"set -e; false || true; if false; then :; fi; ! true"
	.ascii	"; echo here; false; echo not\000"
	.align	2
.LC47:
	.ascii	"set -e; f() { false; echo in; }; f || echo no; f; e"
	.ascii	"cho not\000"
	.align	2
.LC48:
	.ascii	"set -e; x=$(false); echo not\000"
	.align	2
.LC49:
	.ascii	"set -e; (false); echo not\000"
	.align	2
.LC50:
	.ascii	"set -e; false | true; echo yes; true | false; echo "
	.ascii	"not\000"
	.align	2
.LC51:
	.ascii	"set -u; echo $x; echo not\000"
	.align	2
.LC52:
	.ascii	"set -u; echo ${x-ok}; echo \"$@\" $#; echo $1\000"
	.align	2
.LC53:
	.ascii	"set -x; x=1; echo $x \"a b\"; y=2 echo z; for i in "
	.ascii	"1 2; do :; done; echo hi > f; [ 1 = 1 ]\000"
	.align	2
.LC54:
	.ascii	"set -- a b c; shift; echo $*; shift 2; echo $#; shi"
	.ascii	"ft; echo not\000"
	.align	2
.LC55:
	.ascii	"x=1; export x; sh -c 'echo $x'; y=2 sh -c 'echo $y'"
	.ascii	"; echo \"[$y]\"; z=3; sh -c 'echo [$z]'; export z=4"
	.ascii	"; sh -c 'echo $z'; unset z; sh -c 'echo [$z]'\000"
	.align	2
.LC56:
	.ascii	"readonly r=1; r=2; echo not\000"
	.align	2
.LC57:
	.ascii	"readonly r=1; unset r; echo not\000"
	.align	2
.LC58:
	.ascii	"trap 'echo bye' EXIT; echo hi; exit 3\000"
	.align	2
.LC59:
	.ascii	"trap 'echo bye $?' EXIT; false\000"
	.align	2
.LC60:
	.ascii	"trap 'echo bye' EXIT; (echo sub); echo $(echo cs); "
	.ascii	"trap - EXIT; echo e\000"
	.align	2
.LC61:
	.ascii	"trap 'echo x' EXIT INT; trap; trap '' TERM; trap\000"
	.align	2
.LC62:
	.ascii	"eval 'echo $((1+1))' ';' echo b; x='echo hi'; $x; e"
	.ascii	"val \"y=5\"; echo $y; eval; echo $?\000"
	.align	2
.LC63:
	.ascii	"echo 'v=7; echo in $1' > lib; . ./lib; echo $v; . ."
	.ascii	"/nothing; echo not\000"
	.align	2
.LC64:
	.ascii	"echo 'return 4; echo no' > lib; . ./lib; echo $?\000"
	.align	2
.LC65:
	.ascii	"test 1 -eq 1; echo $?; [ a = b ]; echo $?; [ ! a = "
	.ascii	"b ]; echo $?; [ -z \"\" ]; echo $?; [ -n \"\" ]; ec"
	.ascii	"ho $?; [ ]; echo $?; [ x ]; echo $?; [ 1 -lt 2 -a 2"
	.ascii	" -gt 1 ]; echo $?; [ 1 -lt 1 -o 2 -ge 2 ]; echo $?;"
	.ascii	" [ \\( 1 = 1 \\) ]; echo $?\000"
	.align	2
.LC66:
	.ascii	"[ a -eq 1 ]; echo $?; [ 1 = 1; echo $?; [ a b ]; ec"
	.ascii	"ho $?; test a b c; echo $?\000"
	.align	2
.LC67:
	.ascii	"touch f; mkdir d; echo x > g; [ -f f ]; echo $?; [ "
	.ascii	"-d d ]; echo $?; [ -e h ]; echo $?; [ -s f ]; echo "
	.ascii	"$?; [ -s g ]; echo $?; [ -r g ]; echo $?; [ -d f ];"
	.ascii	" echo $?; [ -x d ]; echo $?; [ -L f ]; echo $?\000"
	.align	2
.LC68:
	.ascii	"printf '%s-%d-%x-%o-%c|%5s|%-5s|%05d|%.2s\\n' a 10 "
	.ascii	"255 8 xyz ab cd 42 long; printf 'a\\tb\\n'; printf "
	.ascii	"'%s\\n' a b c; printf '%s %s\\n' a b c; printf '%%\\"
	.ascii	"n'; printf '%d\\n' 0x10 010 \"'a\"; printf 'no newl"
	.ascii	"ine'; echo; printf '%b\\n' 'a\\tb\\0101'; printf '\\"
	.ascii	"101\\n'\000"
	.align	2
.LC69:
	.ascii	"printf '%d\\n' abc; echo $?; printf '%d\\n' 12x; ec"
	.ascii	"ho $?; printf '%s|'; echo; printf '%5.1f %e %g\\n' "
	.ascii	"3.14159 1000 0.5\000"
	.align	2
.LC70:
	.ascii	"echo -n a; echo b; echo 'a\\tb\\nc'; echo 'x\\cy'; "
	.ascii	"echo z; echo -e a; echo -- a; echo '\\0101'\000"
	.align	2
.LC71:
	.ascii	"echo \"1 2 3\" | { read a b; echo \"$a|$b\"; }; ech"
	.ascii	"o \"a:b:c\" | { IFS=: read x y; echo \"$x|$y\"; }; "
	.ascii	"printf 'a\\\\b\\n' | { read x; echo \"$x\"; }; prin"
	.ascii	"tf 'a\\\\b\\n' | { read -r x; echo \"$x\"; }; print"
	.ascii	"f 'no nl' | { read x; echo $? $x; }\000"
	.align	2
.LC72:
	.ascii	"printf ' a  b  \\n' | { read x; echo \"[$x]\"; }; p"
	.ascii	"rintf 'a:b:\\n' | { IFS=: read x y; echo \"[$x][$y]"
	.ascii	"\"; }; printf 'a:b::\\n' | { IFS=: read x y; echo \""
	.ascii	"[$x][$y]\"; }; printf 'a: b :c\\n' | { IFS=' :' rea"
	.ascii	"d x y z; echo \"[$x][$y][$z]\"; }\000"
	.align	2
.LC73:
	.ascii	"printf 'a\\\\\\nb\\n' | { read x; echo \"$x\"; }; p"
	.ascii	"rintf '\\\\ a b\\n' | { read x y; echo \"[$x][$y]\""
	.ascii	"; }\000"
	.align	2
.LC74:
	.ascii	"while read l; do echo \"> $l\"; done <<E\012one\012"
	.ascii	"two\012E\000"
	.align	2
.LC75:
	.ascii	"while getopts ab:c o -a -b x -cb y rest; do echo \""
	.ascii	"$o $OPTARG $OPTIND\"; done; shift 0; echo $OPTIND\000"
	.align	2
.LC76:
	.ascii	"while getopts :ab: o -x -b; do echo \"$o $OPTARG\";"
	.ascii	" done\000"
	.align	2
.LC77:
	.ascii	"while getopts ab: o -x -b; do echo \"$o $OPTARG\"; "
	.ascii	"done\000"
	.align	2
.LC78:
	.ascii	"mkdir -p a/b; cd a/b; echo ${PWD##*/}; cd ..; echo "
	.ascii	"${PWD##*/}; cd - >/dev/null; echo ${PWD##*/}; cd no"
	.ascii	"where; echo $?; cd; echo $?\000"
	.align	2
.LC79:
	.ascii	"type cd echo foo f; f() { :; }; type f; command -v "
	.ascii	"cd; command -v f; command -v nothing; echo $?; comm"
	.ascii	"and echo hi; command -v if\000"
	.align	2
.LC80:
	.ascii	"sleep 0.05 & wait $!; echo $?; (exit 7) & wait $!; "
	.ascii	"echo $?; wait; echo $?; wait 9999; echo $?\000"
	.align	2
.LC81:
	.ascii	"sh -c 'kill -9 $$'; echo $?; sh -c 'kill -TERM $$';"
	.ascii	" echo $?; sh -c 'kill -ABRT $$'; echo $?; kill -0 $"
	.ascii	"$; echo $?\000"
	.align	2
.LC82:
	.ascii	"sleep 5 & kill $!; wait $!; echo $?\000"
	.align	2
.LC83:
	.ascii	"echo $0 $# $-; sh -c 'echo $0 $1 $@' n a b; sh -c '"
	.ascii	"echo $0'\000"
	.align	2
.LC84:
	.ascii	"if then fi\000"
	.align	2
.LC85:
	.ascii	"echo a; for; do\000"
	.align	2
.LC86:
	.ascii	"echo 'unterminated\000"
	.align	2
.LC87:
	.ascii	"echo \"unterm\000"
	.align	2
.LC88:
	.ascii	"echo $(echo a\000"
	.align	2
.LC89:
	.ascii	"case x in\000"
	.align	2
.LC90:
	.ascii	"while true; do echo a; break\000"
	.align	2
.LC91:
	.ascii	"echo a ;; b\000"
	.align	2
.LC92:
	.ascii	")\000"
	.align	2
.LC93:
	.ascii	"echo a &&\000"
	.align	2
.LC94:
	.ascii	"{ echo a; } | { cat; echo b; }; { echo x; } > f; ca"
	.ascii	"t f; for i in 1 2; do echo $i; done | cat; if true;"
	.ascii	" then echo t; fi > g; cat g\000"
	.align	2
.LC95:
	.ascii	"x=a; x=${x}b; echo ${x}c$x\"d\"; echo a$x; y=$x$x; "
	.ascii	"echo $y; a=1 b=2; echo $a$b; echo ~ | wc -l; HOME=/"
	.ascii	"h; echo ~ ~/x \"~\" a~; x=~/y; echo $x\000"
	.align	2
.LC96:
	.ascii	"echo a#b #c; # comment\000"
	.align	2
.LC97:
	.ascii	"echo a \\\012b; echo \"a\\\012b\"; echo 'a\\\012b'\000"
	.align	2
.LC98:
	.ascii	"x='a b'; case $x in \"a b\") echo q;; esac; case \""
	.ascii	"$x\" in a\\ b) echo r;; esac; p='a*'; case abc in $"
	.ascii	"p) echo s;; esac; case abc in \"$p\") echo t;; *) e"
	.ascii	"cho u;; esac\000"
	.align	2
.LC99:
	.ascii	"ls; touch b a; mkdir d; ls; ls -a; ls d; ls nothing"
	.ascii	"; echo $?; ls -d d a; ls -p; ls -1 a d; rm a; ls; r"
	.ascii	"m -r d; ls; rm nothing; echo $?; rm -f nothing; ech"
	.ascii	"o $?\000"
	.align	2
.LC100:
	.ascii	"mkdir d; mkdir d; echo $?; mkdir -p d/e/f; ls d; rm"
	.ascii	"dir d; echo $?; rmdir d/e/f; ls d/e; cp a b; echo h"
	.ascii	"i > a; cp a b; cat b; mv b c; ls; cp -r d e; ls e; "
	.ascii	"mv a c d; ls d; cp a; echo $?; mv; echo $?\000"
	.align	2
.LC101:
	.ascii	"seq 3; seq 2 4; seq 1 2 7; seq 3 -1 1; seq 0 0.5 1;"
	.ascii	" seq 5 | head -2; seq 5 | tail -n 2; seq 5 | tail -"
	.ascii	"n +4; seq 5 | head -n -3; seq 12 | sort | head -4; "
	.ascii	"seq 12 | sort -n | tail -1; seq 3 | sort -r; printf"
	.ascii	" 'b\\na\\nb\\n' | sort -u; seq 100 | wc -l; echo a "
	.ascii	"b c | wc; echo abc | head -c 2\000"
	.align	2
.LC102:
	.ascii	"seq 3 | tee f g; cat f g | wc -l; echo x | tee -a f"
	.ascii	"; wc -l f g; basename /a/b.c .c; basename a/; dirna"
	.ascii	"me /a/b /a a /a/b/; env -i A=1 env; env -i; FOO=bar"
	.ascii	" env | head -0; env -u FOO true; echo $?\000"
	.align	2
.LC103:
	.ascii	"true | exit 3; echo $?; exit 2; echo no\000"
	.align	2
.LC104:
	.ascii	"exit foo; echo no\000"
	.align	2
.LC105:
	.ascii	"return 3; echo no\000"
	.align	2
.LC106:
	.ascii	"break; echo a; continue; echo b\000"
	.align	2
.LC107:
	.ascii	"umask 027; umask; umask 022; touch f; ls -l f | hea"
	.ascii	"d -c 10; echo; umask 077; mkdir d; ls -ld d | head "
	.ascii	"-c 10; echo\000"
	.align	2
.LC108:
	.ascii	"x=1; unset x; echo ${x-unset}; f() { echo f; }; uns"
	.ascii	"et -f f; f; echo $?; set | head -0; set a b; echo $"
	.ascii	"1; set --; echo $#; set -; echo $#\000"
	.align	2
.LC109:
	.ascii	"echo ${x?bad}; echo no\000"
	.align	2
.LC110:
	.ascii	"echo ${x:?}; echo no\000"
	.align	2
.LC111:
	.ascii	"echo ${x!y}; echo no\000"
	.align	2
.LC112:
	.ascii	"x=abcabc; echo ${x#*b} ${x##*b} ${x%b*} ${x%%b*} ${"
	.ascii	"x#z} ${x%} ; echo ${x#[a]} ${x%[!a]}; p=ab; echo ${"
	.ascii	"x#$p} ${x#\"$p\"}\000"
	.align	2
.LC113:
	.ascii	"set -- 'a b' c; f() { echo $#; }; f \"$@\"; f $@; f"
	.ascii	" \"$*\"; f \"$@\"x; f; set --; f \"$@\"; f \"$*\"; "
	.ascii	"f x\"$@\"\000"
	.align	2
.LC114:
	.ascii	"x=\"a'b\"; echo \"$x\" \"${x}\" \"${y:-\"q r\"}\" $"
	.ascii	"{y:-'s t'} \"${y:-'u'}\"\000"
	.align	2
.LC115:
	.ascii	"f() { cat; }; echo piped | f; f <<E\012heredoc\012E"
	.ascii	"\000"
	.align	2
.LC116:
	.ascii	"f() { echo $1; } > f; f z; cat f\000"
	.align	2
.LC117:
	.ascii	"echo a >/dev/full; echo $?; echo > /dev/null; cat /"
	.ascii	"dev/null; echo $?\000"
	.align	2
.LC118:
	.ascii	"echo abc > f; exec < f; read x; echo $x; exec 2>&1;"
	.ascii	" nope; echo $?\000"
	.align	2
.LC119:
	.ascii	"exec echo gone; echo no\000"
	.align	2
.LC120:
	.ascii	"exec nothing; echo no\000"
	.align	2
.LC121:
	.ascii	"true; echo $?; x=$(echo a) true; echo $?; x=$(false"
	.ascii	") ; echo $?; x=1 y=$x; echo \"[$y]\"\000"
	.align	2
.LC122:
	.ascii	"echo \"${x:-$(echo cmd)}\" \"${x:-$((1+1))}\" ${x:-"
	.ascii	"a b}; set -- ${x:-a b \"c d\"}; echo $#\000"
	.align	2
.LC123:
	.ascii	"echo a|cat;echo b&&echo c||echo d;(echo e);{ echo f"
	.ascii	";}\000"
	.align	2
.LC124:
	.ascii	"for i in; do echo no; done; echo $?; for i in a b\012"
	.ascii	"do echo $i\012done\000"
	.align	2
.LC125:
	.ascii	"if [ 1 = 1 ]\012then\012  echo multi\012else\012  e"
	.ascii	"cho no\012fi\000"
	.align	2
.LC126:
	.ascii	"sh -c 'exit 200'; echo $?; sh -c 'exit 300'; echo $"
	.ascii	"?; sh nofile; echo $?; sh -z; echo $?; echo 'echo f"
	.ascii	"rom stdin $1' | sh -s arg\000"
	.align	2
.LC127:
	.ascii	"set -C; echo a > f; echo b > f; echo $?; cat f; ech"
	.ascii	"o c >| f; cat f\000"
	.align	2
.LC128:
	.ascii	"set -a; q=5; sh -c 'echo $q'; set +a; w=6; sh -c 'e"
	.ascii	"cho [$w]'\000"
	.align	2
.LC129:
	.ascii	"x=5; [ \"$x\" -gt 3 ] && echo big; [ -z \"$nothing\""
	.ascii	" ] && echo empty; test -n \"$x\" -a \"$x\" != 6 && "
	.ascii	"echo both\000"
	.align	2
.LC130:
	.ascii	"command nothing; echo $?; command exit 3; echo no\000"
	.align	2
.LC131:
	.ascii	"hash; wait; echo $?; times | wc -l; ulimit -c 0; ec"
	.ascii	"ho $?\000"
	.align	2
.LC132:
	.ascii	"cat - < /dev/null; echo hi | cat - ; echo x > a; ec"
	.ascii	"ho y | cat a - a\000"
	.align	2
.LC133:
	.ascii	"a=1; a=2 b=$a sh -c 'echo $a $b'; echo $a; a=3 :; e"
	.ascii	"cho $a; a=4 true; echo $a; a=5 eval 'echo $a'; echo"
	.ascii	" $a\000"
	.align	2
.LC134:
	.ascii	"echo \"$(cat <<E\012in subst $((2*3))\012E\012)\"\000"
	.align	2
.LC135:
	.ascii	"x=$(cat <<'E'\012raw $x ' \"\012E\012); echo \"$x\""
	.ascii	"\000"
	.align	2
.LC136:
	.ascii	"alias ll='echo aliased'; ll a\000"
	.align	2
.LC137:
	.ascii	"f() { return; }; false; f; echo $?; f() { false; re"
	.ascii	"turn; }; f; echo $?; f() { :; }; false; f; echo $?\000"
	.align	2
.LC138:
	.ascii	"printf '%s\\n' \"$(printf 'a\\n\\n')\" x; printf %s"
	.ascii	"\\\\n 'a b'; printf '%*d|\\n' 5 3; printf '%-+5d|% "
	.ascii	"d|%#x\\n' 3 4 255\000"
	.align	2
.LC139:
	.ascii	"echo $(( 2147483647 + 1 )) $(( 4294967296 * 4 )) $("
	.ascii	"(9007199254740991))\000"
	.align	2
.LC140:
	.ascii	"ls /nothing/x >f 2>&1; cat f; echo a 1>&2 2>/dev/nu"
	.ascii	"ll; echo b 2>&1 >/dev/null; ( echo c >&2 ) 2>&1 | c"
	.ascii	"at\000"
	.align	2
.LC141:
	.ascii	"trap 'echo caught; x=1' TERM\012kill -TERM $$\012ec"
	.ascii	"ho after $x\012kill -0 $$ && echo alive\012f() { tr"
	.ascii	"ap 'echo int' INT; kill -INT $$; }; f\012(trap 'ech"
	.ascii	"o subexit' EXIT; exit 4); echo $?\000"
	.align	2
.LC142:
	.ascii	"fact() { local n=$1; if [ $n -le 1 ]; then echo 1; "
	.ascii	"else echo $((n * $(fact $((n-1))))); fi; }\012fact "
	.ascii	"10\012count() { [ $1 -gt 0 ] && { echo -n \"$1 \"; "
	.ascii	"count $(($1-1)); }; }\012count 9; echo\000"
	.align	2
.LC143:
	.ascii	"mkdir -p src/lib\012for n in one two three; do echo"
	.ascii	" \"$n file\" > src/$n.txt; done\012for f in src/*.t"
	.ascii	"xt; do b=${f##*/}; mv \"$f\" \"src/lib/${b%.txt}.md"
	.ascii	"\"; done\012ls src src/lib\012cat src/lib/*.md | so"
	.ascii	"rt | while read name rest; do printf '%-6s|%s\\n' \""
	.ascii	"$name\" \"$rest\"; done\012total=0; for n in 1 2 3 "
	.ascii	"4; do total=$((total + n)); done; echo \"total $tot"
	.ascii	"al\"\012rm -rf src; ls | wc -l\000"
	.align	2
.LC144:
	.ascii	"case $# in 0) echo none;; esac\012case \"a b\" in a"
	.ascii	"*b) echo q;; esac\012case '[' in '[') echo b;; esac"
	.ascii	"\012case x in [a-w]) echo no;; [!a-w]) echo yes;; e"
	.ascii	"sac\012case ] in []]) echo close;; esac\012case - i"
	.ascii	"n [a-]) echo dash;; esac\012case 5 in [[:digit:]]) "
	.ascii	"echo digit;; esac\012case A in [[:lower:]]) echo lo"
	.ascii	"wer;; [[:upper:]]) echo upper;; esac\012case 'a\\b'"
	.ascii	" in a\\\\b) echo back;; esac\012case '' in '') echo"
	.ascii	" empty;; esac\000"
	.align	2
.LC145:
	.ascii	"exec 5>&1 >file; echo in; exec >&5 5>&-; echo out; "
	.ascii	"cat file\012{ echo 1; echo 2 >&2; } 2>&1 | sort -r\012"
	.ascii	"f() { echo out; echo err >&2; }\012x=$(f 2>&1 >/dev"
	.ascii	"/null); echo \"x=$x\"\012y=$(f 2>/dev/null); echo \""
	.ascii	"y=$y\"\012f 3>&1 1>&2 2>&3 | cat\000"
	.align	2
.LC146:
	.ascii	"set -- 1 2 3 4 5 6 7 8 9 ten eleven\012echo $10 ${1"
	.ascii	"0} ${11} $#; shift 9; echo $1 $@\012set -- \"$@\" m"
	.ascii	"ore; echo $#; for x do echo -n \"<$x>\"; done; echo"
	.ascii	"\000"
	.align	2
.LC147:
	.ascii	"set -e\012f() { echo in f; return 1; }\012if f; the"
	.ascii	"n echo no; fi\012f || echo caught\012x=$(f) || echo"
	.ascii	" sub\012while f; do :; done\012echo still\012f && e"
	.ascii	"cho no\012echo here\012{ f; echo unreachable; }\000"
	.align	2
.LC148:
	.ascii	"echo \"a\012b\" 'c\012d'\012x=\"line1\012line2\"; e"
	.ascii	"cho $x; echo \"$x\"\012echo \\\012 continued\012if "
	.ascii	"true\012then echo t # comment with 'quote\012fi\012"
	.ascii	"echo \"back\\\\slash\" \"do\\$llar\" \"q\\\"q\" \"t"
	.ascii	"\\`t\" \"o\\ther\"\012echo 'it'\"'\"'s'\000"
	.align	2
.LC149:
	.ascii	"until read x; do echo never; done <<X\012v\012X\012"
	.ascii	"echo $x\012while read -r a b; do echo \"$b:$a\"; do"
	.ascii	"ne <<X | sort\0121 z\0122 y\012X\012cat <<X && echo"
	.ascii	" after\012body\012X\012f() { cat <<X\012in $1\012X\012"
	.ascii	"}\012f arg\000"
	.data
	.align	2
	.set	.LANCHOR0,. + 0
.LC3:
	.word	.LC0
	.word	.LC1
	.word	0
	.section	.data.rel.ro.local,"aw"
	.align	2
	.set	.LANCHOR1,. + 0
	.type	scripts, %object
	.size	scripts, 552
scripts:
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.word	.LC25
	.word	.LC26
	.word	.LC27
	.word	.LC28
	.word	.LC29
	.word	.LC30
	.word	.LC31
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.word	.LC35
	.word	.LC36
	.word	.LC37
	.word	.LC38
	.word	.LC39
	.word	.LC40
	.word	.LC41
	.word	.LC42
	.word	.LC43
	.word	.LC44
	.word	.LC45
	.word	.LC46
	.word	.LC47
	.word	.LC48
	.word	.LC49
	.word	.LC50
	.word	.LC51
	.word	.LC52
	.word	.LC53
	.word	.LC54
	.word	.LC55
	.word	.LC56
	.word	.LC57
	.word	.LC58
	.word	.LC59
	.word	.LC60
	.word	.LC61
	.word	.LC62
	.word	.LC63
	.word	.LC64
	.word	.LC65
	.word	.LC66
	.word	.LC67
	.word	.LC68
	.word	.LC69
	.word	.LC70
	.word	.LC71
	.word	.LC72
	.word	.LC73
	.word	.LC74
	.word	.LC75
	.word	.LC76
	.word	.LC77
	.word	.LC78
	.word	.LC79
	.word	.LC80
	.word	.LC81
	.word	.LC82
	.word	.LC83
	.word	.LC84
	.word	.LC85
	.word	.LC86
	.word	.LC87
	.word	.LC88
	.word	.LC89
	.word	.LC90
	.word	.LC91
	.word	.LC92
	.word	.LC93
	.word	.LC94
	.word	.LC95
	.word	.LC96
	.word	.LC97
	.word	.LC98
	.word	.LC99
	.word	.LC100
	.word	.LC101
	.word	.LC102
	.word	.LC103
	.word	.LC104
	.word	.LC105
	.word	.LC106
	.word	.LC107
	.word	.LC108
	.word	.LC109
	.word	.LC110
	.word	.LC111
	.word	.LC112
	.word	.LC113
	.word	.LC114
	.word	.LC115
	.word	.LC116
	.word	.LC117
	.word	.LC118
	.word	.LC119
	.word	.LC120
	.word	.LC121
	.word	.LC122
	.word	.LC123
	.word	.LC124
	.word	.LC125
	.word	.LC126
	.word	.LC127
	.word	.LC128
	.word	.LC129
	.word	.LC130
	.word	.LC131
	.word	.LC132
	.word	.LC133
	.word	.LC134
	.word	.LC135
	.word	.LC136
	.word	.LC137
	.word	.LC138
	.word	.LC139
	.word	.LC140
	.word	.LC141
	.word	.LC142
	.word	.LC143
	.word	.LC144
	.word	.LC145
	.word	.LC146
	.word	.LC147
	.word	.LC148
	.word	.LC149
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
