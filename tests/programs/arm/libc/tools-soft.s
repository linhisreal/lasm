	.text
	.syntax unified
	.eabi_attribute	67, "2.09"	@ Tag_conformance
	.eabi_attribute	6, 10	@ Tag_CPU_arch
	.eabi_attribute	7, 65	@ Tag_CPU_arch_profile
	.eabi_attribute	8, 1	@ Tag_ARM_ISA_use
	.eabi_attribute	9, 2	@ Tag_THUMB_ISA_use
	.eabi_attribute	34, 1	@ Tag_CPU_unaligned_access
	.eabi_attribute	15, 1	@ Tag_ABI_PCS_RW_data
	.eabi_attribute	16, 1	@ Tag_ABI_PCS_RO_data
	.eabi_attribute	17, 2	@ Tag_ABI_PCS_GOT_use
	.eabi_attribute	20, 1	@ Tag_ABI_FP_denormal
	.eabi_attribute	21, 0	@ Tag_ABI_FP_exceptions
	.eabi_attribute	23, 3	@ Tag_ABI_FP_number_model
	.eabi_attribute	24, 1	@ Tag_ABI_align_needed
	.eabi_attribute	25, 1	@ Tag_ABI_align_preserved
	.eabi_attribute	38, 1	@ Tag_ABI_FP_16bit_format
	.eabi_attribute	18, 4	@ Tag_ABI_PCS_wchar_t
	.eabi_attribute	26, 2	@ Tag_ABI_enum_size
	.eabi_attribute	14, 0	@ Tag_ABI_PCS_R9_use
	.file	"tools.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.pad	#32
	sub	sp, sp, #32
	ldr	r0, .LCPI0_0
	add	r7, sp, #12
	mov	r10, #0
	mov	r4, #0
.LPC0_0:
	ldr	r0, [pc, r0]
	str	r0, [sp, #16]
	ldr	r0, .LCPI0_1
.LPC0_1:
	add	r0, pc, r0
	ldrd	r0, r1, [r0, #4]
	str	r0, [sp, #20]
	str	r1, [sp, #24]
	ldr	r8, .LCPI0_2
	ldr	r9, .LCPI0_3
	ldr	r5, .LCPI0_4
.LPC0_2:
	add	r8, pc, r8
	ldr	r6, .LCPI0_5
.LPC0_3:
	add	r9, pc, r9
.LPC0_4:
	add	r5, pc, r5
.LPC0_5:
	add	r6, pc, r6
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r8
	mov	r1, r4
	bl	printf
	mov	r0, #0
	bl	fflush
	mov	r0, r9
	movw	r1, #493
	bl	mkdir
	bl	fork
	cmp	r0, #0
	str	r10, [sp, #12]
	beq	.LBB0_4
@ %bb.2:                                @   in Loop: Header=BB0_1 Depth=1
	mov	r1, r7
	mov	r2, #0
	bl	waitpid
	ldr	r0, [sp, #12]
	and	r2, r0, #127
	ubfx	r1, r0, #8, #8
	mov	r0, r5
	bl	printf
	mov	r0, #0
	bl	fflush
	mov	r0, r6
	bl	system
	add	r4, r4, #1
	cmp	r4, #16
	bne	.LBB0_1
@ %bb.3:
	mov	r0, #0
	add	sp, sp, #32
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.LBB0_4:
	ldr	r0, .LCPI0_6
.LPC0_6:
	add	r0, pc, r0
	bl	chdir
	ldr	r0, .LCPI0_7
	mov	r1, #0
	mov	r6, #0
.LPC0_7:
	add	r0, pc, r0
	bl	open
	mov	r1, #0
	bl	dup2
	mov	r0, #1
	mov	r1, #2
	bl	dup2
	add	r7, sp, #16
	strd	r6, r7, [sp]
	ldr	r0, .LCPI0_8
.LPC0_8:
	add	r0, pc, r0
	ldr	r3, [r0, r4, lsl #2]
	ldr	r0, .LCPI0_9
	ldr	r1, .LCPI0_10
	ldr	r2, .LCPI0_11
.LPC0_9:
	add	r0, pc, r0
.LPC0_10:
	add	r1, pc, r1
.LPC0_11:
	add	r2, pc, r2
	bl	execle
	mov	r0, #99
	bl	_exit
	.p2align	2
@ %bb.5:
.LCPI0_0:
	.long	.L__const.main.variables-(.LPC0_0+8)
.LCPI0_1:
	.long	.L__const.main.variables-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str.2-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str.3-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.8-(.LPC0_4+8)
.LCPI0_5:
	.long	.L.str.9-(.LPC0_5+8)
.LCPI0_6:
	.long	.L.str.3-(.LPC0_6+8)
.LCPI0_7:
	.long	.L.str.4-(.LPC0_7+8)
.LCPI0_8:
	.long	scripts-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.5-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.6-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.7-(.LPC0_11+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"PATH=/bin:/usr/bin"
	.size	.L.str, 19

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"HOME=/tmp"
	.size	.L.str.1, 10

	.type	.L__const.main.variables,%object @ @__const.main.variables
	.section	.data.rel.ro,"aw",%progbits
	.p2align	3, 0x0
.L__const.main.variables:
	.long	.L.str
	.long	.L.str.1
	.long	0
	.size	.L__const.main.variables, 12

	.type	.L.str.2,%object                @ @.str.2
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.2:
	.asciz	"%d:\n"
	.size	.L.str.2, 5

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"w"
	.size	.L.str.3, 2

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"/dev/null"
	.size	.L.str.4, 10

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"/bin/sh"
	.size	.L.str.5, 8

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"sh"
	.size	.L.str.6, 3

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"-c"
	.size	.L.str.7, 3

	.type	scripts,%object                 @ @scripts
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
scripts:
	.long	.L.str.10
	.long	.L.str.11
	.long	.L.str.12
	.long	.L.str.13
	.long	.L.str.14
	.long	.L.str.15
	.long	.L.str.16
	.long	.L.str.17
	.long	.L.str.18
	.long	.L.str.19
	.long	.L.str.20
	.long	.L.str.21
	.long	.L.str.22
	.long	.L.str.23
	.long	.L.str.24
	.long	.L.str.25
	.size	scripts, 64

	.type	.L.str.8,%object                @ @.str.8
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.8:
	.asciz	"exit %d, signal %d\n"
	.size	.L.str.8, 20

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"rm -rf w"
	.size	.L.str.9, 9

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\ngrep -no -- '*a' in; echo $?\ngrep -no -- 'a**' in; echo $?\ngrep -no -- '\\(*a\\)' in; echo $?\ngrep -no -- '^*a' in; echo $?\ngrep -no -- 'a\\{1' in; echo $?\ngrep -no -- 'a\\{2,1\\}' in; echo $?\ngrep -no -- 'a\\{,2\\}' in; echo $?\ngrep -no -- 'a\\{99999\\}' in; echo $?\ngrep -no -- '\\(a' in; echo $?\ngrep -no -- 'a\\)' in; echo $?\ngrep -no -- '[a' in; echo $?\ngrep -no -- '[[:foo:]]' in; echo $?\ngrep -no -- '[z-a]' in; echo $?\ngrep -no -- '\\1' in; echo $?\ngrep -no -- '\\(a\\)\\1' in; echo $?\ngrep -no -- 'a\\' in; echo $?\ngrep -no -- 'a\\|b' in; echo $?\ngrep -no -- '[[.a.]]' in; echo $?\ngrep -no -- 'a^b$c' in; echo $?\ngrep -no -- '\\(^a\\)' in; echo $?\ngrep -no -- '[]a]' in; echo $?\ngrep -no -- '[^]a]' in; echo $?\ngrep -no -- '\\w' in; echo $?\ngrep -no -- '\\W' in; echo $?\ngrep -no -- '\\<a' in; echo $?\ngrep -no -- 'b\\>' in; echo $?\ngrep -no -- '\\bb' in; echo $?\ngrep -no -- '\\Bb' in; echo $?\ngrep -no -- '^$' in; echo $?\ngrep -no -- '$c' in; echo $?\ngrep -no -- '[[:alpha:]]\\+' in; echo $?\ngrep -no -- '[a\\]' in; echo $?\ngrep -no -- '\\*' in; echo $?"
	.size	.L.str.10, 1080

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\ngrep -Eno -- 'a{1' in; echo $?\ngrep -Eno -- 'a{2,1}' in; echo $?\ngrep -Eno -- '(|a)b' in; echo $?\ngrep -Eno -- '(a|ab)(c|bcd)?' in; echo $?\ngrep -Eno -- '(a+)\\1' in; echo $?\ngrep -Eno -- '^(a|b)+$' in; echo $?\ngrep -Eno -- 'd\\{1\\}' in; echo $?\ngrep -Eno -- 'a?b' in; echo $?\ngrep -Eno -- '[ab]{2}' in; echo $?\ngrep -Eno -- 'a++' in; echo $?\ngrep -Eno -- '((a)' in; echo $?\ngrep -Eno -- '.*' in; echo $?"
	.size	.L.str.11, 446

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed -E 's/a{1/<&>/g' in\nsed -E 's/a{2,1}/<&>/g' in\nsed -E 's/(|a)b/<&>/g' in\nsed -E 's/(a|ab)(c|bcd)?/<&>/g' in\nsed -E 's/(a+)\\1/<&>/g' in\nsed -E 's/^(a|b)+$/<&>/g' in\nsed -E 's/d\\{1\\}/<&>/g' in\nsed -E 's/a?b/<&>/g' in\nsed -E 's/[ab]{2}/<&>/g' in\nsed -E 's/a++/<&>/g' in\nsed -E 's/((a)/<&>/g' in\nsed -E 's/.*/<&>/g' in"
	.size	.L.str.12, 362

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed 's/a/b' in; echo $?\nsed 's/a/b/k' in; echo $?\nsed 'k' in; echo $?\nsed 's/\\(a/b/' in; echo $?\nsed 's/a/\\1/' in; echo $?\nsed 'y/ab/c/' in; echo $?\nsed '1,2' in; echo $?\nsed '3q5x' in; echo $?\nsed 'p;}' in; echo $?\nsed '{p' in; echo $?\nsed 'a' in; echo $?\nsed ':' in; echo $?\nsed 'b foo' in; echo $?\nsed 's/a/b/0' in; echo $?\nsed 's/a/b/gg' in; echo $?\nsed '/a' in; echo $?\nsed '1!!p' in; echo $?\nsed '0p' in; echo $?\nsed '//p' in; echo $?\nsed '1,2q' in; echo $?"
	.size	.L.str.13, 507

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed '1d' in; echo $?\nsed '$d' in; echo $?\nsed '/a/!d' in; echo $?\nsed '0,/a/d' in; echo $?\nsed '/ab/,/c/p' in; echo $?\nsed '2,+1d' in; echo $?\nsed '1~2d' in; echo $?\nsed '2,~3d' in; echo $?\nsed '1!G;h;$!d' in; echo $?\nsed 'n;d' in; echo $?\nsed '$!N;P;D' in; echo $?\nsed ':a;N;$!ba;s/\\n/ /g' in; echo $?"
	.size	.L.str.14, 346

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed 'x;p;x' in; echo $?\nsed 's/a/X/2g' in; echo $?\nsed 's/a*/X/g' in; echo $?\nsed 's/b*/-/2' in; echo $?\nsed 's/\\(.\\)\\(.*\\)/\\2\\1/' in; echo $?\nsed 's/\\w\\+/\\u&/g' in; echo $?\nsed 's/.*/\\U&\\E!/' in; echo $?\nsed 's,a\\,b,x,' in; echo $?\nsed 'l' in; echo $?\nsed 'l 5' in; echo $?\nsed 'a foo' in; echo $?\nsed 'i\\\nfoo' in; echo $?"
	.size	.L.str.15, 367

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed '2,3c\\\nz' in; echo $?\nsed 'a hello\\tworld' in; echo $?\nsed 'y/abc/xyz/' in; echo $?\nsed '2q3' in; echo $?\nsed '2Q' in; echo $?\nsed 'R in' in; echo $?\nsed 's/a/b/w out' in; echo $?\nsed '/b/{s//X/;p}' in; echo $?\nsed '2{p;q}' in; echo $?\nsed 's/a/\\\n/' in; echo $?\nsed 's/x/y/;ta;s/^/n/;:a' in; echo $?\nsed 'N;N;s/\\n/+/g' in; echo $?"
	.size	.L.str.16, 378

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed '$!{h;d};H;x' in; echo $?\nsed 's/[/*]/s/' in; echo $?\nsed 's/\\x61/Q/' in; echo $?\nsed 's/a/\\&/' in; echo $?\nsed '\\,a,d' in; echo $?\nsed '/A/Id' in; echo $?\nsed 'N;s/^a/X/Mg' in; echo $?\nsed 'N;s/$/X/Mg' in; echo $?\nsed '=' in; echo $?\nsed 'N;N;2,4p' in; echo $?\nsed 'e echo hi' in; echo $?\nsed 's/.*/echo \"&\"/e' in; echo $?"
	.size	.L.str.17, 371

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed -e 'a\\' -e 'x' in\necho 'p;k' > s; sed -f s in; printf 'p\\nk\\n' > s; sed -f s in\nsed -i.bak s/a/b/g in; cat in in.bak; ls\nsed -n -i p in; cat in\ncp in b; sed -s '$d' in b; sed -s -n '$=' in b; sed -n '$=' in b\nsed p nofile in; echo $?\nprintf 'a\\nb' | sed p; echo; printf 'a' | sed 'a x'; printf 'a' | sed G; printf 'a\\nb' > x; printf 'c\\n' > y; sed '' x y\nprintf 'a\\0b\\0' | sed -z s/^/x/ | tr '\\0' ,\nsed -n --expression=p in; sed 2>/dev/null; echo $?; sed -k p 2>/dev/null; echo $?"
	.size	.L.str.18, 528

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"echo 1234567 | sed -e ':a' -e 's/\\(.*[0-9]\\)\\([0-9]\\{3\\}\\)/\\1,\\2/;ta'\necho '  x y  ' | sed 's/^[ \\t]*//;s/[ \\t]*$//'\nseq 10 | sed -e :a -e '$q;N;4,$D;ba'\nseq 20 | sed -n '5,10{/7/,/9/p}'\necho hello | sed 's/l/L/3;s/\\(h\\)\\(e\\)/\\2\\1/'\nyes | sed 2q"
	.size	.L.str.19, 246

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\ngrep -c a in; grep -vc a in; grep -l a in in; grep -L a in; echo $?; grep -q zz in; echo $?\ncp in b; grep a in b; grep -h a in b; grep -H a in; grep -c a in b\ngrep -m 2 -n a in; grep -x ab in; grep -F 'a*' in; grep -i AB in; grep -e ab -e d in; grep 'ab\nd' in; printf 'ab\\nd\\n' > p; grep -f p in\ngrep -b a in; grep -ob a in; grep -v a in; grep -vo a in; grep -- -x in; echo $?\nmkdir d; cp in d/x; grep -r ab d; grep ab d; echo $?; grep -s ab d nofile; echo $?; grep ab nofile; echo $?\nprintf 'a\\0b\\nc\\n' | grep a; printf 'a\\0b\\n' | grep -c a; printf 'no end' | grep n\ngrep; echo $?; grep -e; echo $?; grep -k a; echo $?; grep -m x a in; echo $?; grep -A x a in; echo $?"
	.size	.L.str.20, 713

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"seq 30 | grep -A1 5\nseq 30 | grep -1 -n 5\nseq 30 | grep -m1 -A3 5\nseq 30 | grep -A1 -o 5\necho 'foo bar foobar' | grep -ow foo\necho 'foobar foo_' | grep -w foo; echo $?\necho aab | grep -ow 'a*'\nyes | grep -q y; echo $?\nyes | grep -m1 y"
	.size	.L.str.21, 235

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"echo aabbc | tr a; echo $?\necho aabbc | tr -d; echo $?\necho aabbc | tr -d a b; echo $?\necho aabbc | tr ; echo $?\necho aabbc | tr a b c; echo $?\necho aabbc | tr z-a b; echo $?\necho aabbc | tr a ''; echo $?\necho aabbc | tr -k; echo $?\necho aabbc | tr '[=a=]' x; echo $?\necho aabbc | tr ab '[x*]'; echo $?\necho aabbc | tr abc '[x*2]y'; echo $?\necho aabbc | tr a-b A-B; echo $?\necho aabbc | tr '[:lower:]' '[:upper:]'; echo $?\necho aabbc | tr -d a; echo $?\necho aabbc | tr -s a; echo $?\necho aabbc | tr -s ab x; echo $?\necho aabbc | tr -cd a; echo $?\necho aabbc | tr -cs a '\\n'; echo $?\necho aabbc | tr -ds a b; echo $?\necho aabbc | tr -t ab x; echo $?\necho aabbc | tr 'a\\142' xy; echo $?\necho aabbc | tr a '\\n'; echo $?\necho aabbc | tr 'a-' xy; echo $?\necho aabbc | tr '[:foo:]' a; echo $?\necho aabbc | tr ab '[:upper:]'; echo $?\necho aabbc | tr '[:upper:]' '[:digit:]'; echo $?\necho aabbc | tr '[:alpha:]' x; echo $?\necho aabbc | tr -c '[:alpha:]' xy; echo $?"
	.size	.L.str.22, 958

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"echo $((9223372036854775807+1)) $((9223372036854775808)) $((99999999999999999999)) $((0xffffffffffffffff)); x=9223372036854775807; echo $((x-1)) $((x*x)) $((x/-3)) $((-x%10)) $((x>>40)) $((x&-256)) $((x^5)) $((~x))\necho $((1<<63)) $((1<<64)) $((-8>>1)) $((-1>>63)) $((3037000500*3037000500)) $((-7/2)) $((x>-x)) $((x<-x)) $((0777777777777777777777))\n[ 9223372036854775807 -gt 9223372036854775806 ]; echo $?; [ 9223372036854775808 -gt 1 ]; echo $?; [ 0x10 -eq 16 ]; echo $?; [ 010 -eq 10 ]; echo $?\nprintf \"%d %u %x %X %o %i\\n\" 9223372036854775807 -1 -1 255 -8 0x7fffffffffffffff; printf \"%d\\n\" 9223372036854775808; echo $?\nprintf \"[%+d][% d][%05d][%-5d][%.3d][%8.3d][%#x][%#o][%08.3d][%.0d]\\n\" 5 5 -42 42 7 -7 255 8 7 0\nx=9223372036854775808; echo $((x)); echo no"
	.size	.L.str.23, 764

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"trap \"echo got\" USR1; (sleep 0.1; kill -USR1 $$; sleep 0.2) & wait $!; echo $?; wait; echo $?\n(sleep 0.1; kill -USR1 $$) & sleep 0.3; echo $?\ntrap \"x=1\" USR1; (sleep 0.1; kill -USR1 $$) & while [ -z \"$x\" ]; do :; done; echo out\ntrap \"echo a\" USR1; trap \"echo b\" USR2; kill -USR2 $$; kill -USR1 $$; echo $(kill -USR2 $$; echo in)\nf() { kill -USR1 $$; echo in; return 3; }; f; echo $?\ntrap \"return 5\" USR1; f; echo $?\ntrap \"echo child\" CHLD; /bin/true; echo x; trap - CHLD\ntrap \"echo end; exit 7\" TERM; (sleep 0.1; kill $$) & sleep 0.3; echo no"
	.size	.L.str.24, 543

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"trap \"\" TERM; (kill $$); sh -c 'kill $$; echo alive'; trap - TERM; echo ok\nsh -c 'trap \"echo t; exit 3\" TERM; sleep 0.3; echo late' & sleep 0.1; kill $!; wait $!; echo $?\nsleep 5 & kill $!; wait $!; echo $?\n(kill $$; sleep 1); echo no"
	.size	.L.str.25, 235

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
