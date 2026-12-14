	.text
	.file	"tools.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	str	x23, [sp, #48]                  // 8-byte Folded Spill
	stp	x22, x21, [sp, #64]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	.cfi_remember_state
	adrp	x8, .L__const.main.variables
	add	x8, x8, :lo12:.L__const.main.variables
	mov	x19, xzr
	ldr	q0, [x8]
	ldr	x8, [x8, #16]
	adrp	x20, .L.str.2
	add	x20, x20, :lo12:.L.str.2
	adrp	x21, .L.str.3
	add	x21, x21, :lo12:.L.str.3
	adrp	x22, .L.str.8
	add	x22, x22, :lo12:.L.str.8
	adrp	x23, .L.str.9
	add	x23, x23, :lo12:.L.str.9
	str	q0, [sp]
	str	x8, [sp, #16]
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	mov	x0, x20
	mov	w1, w19
	bl	printf
	mov	x0, xzr
	bl	fflush
	mov	x0, x21
	mov	w1, #493                        // =0x1ed
	bl	mkdir
	bl	fork
	str	wzr, [x29, #28]
	cbz	w0, .LBB0_4
// %bb.2:                               //   in Loop: Header=BB0_1 Depth=1
	add	x1, x29, #28
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [x29, #28]
	mov	x0, x22
	ubfx	w1, w8, #8, #8
	and	w2, w8, #0x7f
	bl	printf
	mov	x0, xzr
	bl	fflush
	mov	x0, x23
	bl	system
	add	x19, x19, #1
	cmp	w19, #16
	b.ne	.LBB0_1
// %bb.3:
	mov	w0, wzr
	.cfi_def_cfa wsp, 96
	ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
	ldr	x23, [sp, #48]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #96
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB0_4:
	.cfi_restore_state
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	bl	chdir
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	mov	w1, wzr
	bl	open
	mov	w1, wzr
	bl	dup2
	mov	w0, #1                          // =0x1
	mov	w1, #2                          // =0x2
	bl	dup2
	adrp	x8, scripts
	add	x8, x8, :lo12:scripts
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	ldr	x3, [x8, x19, lsl #3]
	adrp	x1, .L.str.6
	add	x1, x1, :lo12:.L.str.6
	adrp	x2, .L.str.7
	add	x2, x2, :lo12:.L.str.7
	mov	x5, sp
	mov	x4, xzr
	bl	execle
	mov	w0, #99                         // =0x63
	bl	_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"PATH=/bin:/usr/bin"
	.size	.L.str, 19

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"HOME=/tmp"
	.size	.L.str.1, 10

	.type	.L__const.main.variables,@object // @__const.main.variables
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.L__const.main.variables:
	.xword	.L.str
	.xword	.L.str.1
	.xword	0
	.size	.L__const.main.variables, 24

	.type	.L.str.2,@object                // @.str.2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.2:
	.asciz	"%d:\n"
	.size	.L.str.2, 5

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"w"
	.size	.L.str.3, 2

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"/dev/null"
	.size	.L.str.4, 10

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"/bin/sh"
	.size	.L.str.5, 8

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"sh"
	.size	.L.str.6, 3

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"-c"
	.size	.L.str.7, 3

	.type	scripts,@object                 // @scripts
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
scripts:
	.xword	.L.str.10
	.xword	.L.str.11
	.xword	.L.str.12
	.xword	.L.str.13
	.xword	.L.str.14
	.xword	.L.str.15
	.xword	.L.str.16
	.xword	.L.str.17
	.xword	.L.str.18
	.xword	.L.str.19
	.xword	.L.str.20
	.xword	.L.str.21
	.xword	.L.str.22
	.xword	.L.str.23
	.xword	.L.str.24
	.xword	.L.str.25
	.size	scripts, 128

	.type	.L.str.8,@object                // @.str.8
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.8:
	.asciz	"exit %d, signal %d\n"
	.size	.L.str.8, 20

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"rm -rf w"
	.size	.L.str.9, 9

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\ngrep -no -- '*a' in; echo $?\ngrep -no -- 'a**' in; echo $?\ngrep -no -- '\\(*a\\)' in; echo $?\ngrep -no -- '^*a' in; echo $?\ngrep -no -- 'a\\{1' in; echo $?\ngrep -no -- 'a\\{2,1\\}' in; echo $?\ngrep -no -- 'a\\{,2\\}' in; echo $?\ngrep -no -- 'a\\{99999\\}' in; echo $?\ngrep -no -- '\\(a' in; echo $?\ngrep -no -- 'a\\)' in; echo $?\ngrep -no -- '[a' in; echo $?\ngrep -no -- '[[:foo:]]' in; echo $?\ngrep -no -- '[z-a]' in; echo $?\ngrep -no -- '\\1' in; echo $?\ngrep -no -- '\\(a\\)\\1' in; echo $?\ngrep -no -- 'a\\' in; echo $?\ngrep -no -- 'a\\|b' in; echo $?\ngrep -no -- '[[.a.]]' in; echo $?\ngrep -no -- 'a^b$c' in; echo $?\ngrep -no -- '\\(^a\\)' in; echo $?\ngrep -no -- '[]a]' in; echo $?\ngrep -no -- '[^]a]' in; echo $?\ngrep -no -- '\\w' in; echo $?\ngrep -no -- '\\W' in; echo $?\ngrep -no -- '\\<a' in; echo $?\ngrep -no -- 'b\\>' in; echo $?\ngrep -no -- '\\bb' in; echo $?\ngrep -no -- '\\Bb' in; echo $?\ngrep -no -- '^$' in; echo $?\ngrep -no -- '$c' in; echo $?\ngrep -no -- '[[:alpha:]]\\+' in; echo $?\ngrep -no -- '[a\\]' in; echo $?\ngrep -no -- '\\*' in; echo $?"
	.size	.L.str.10, 1080

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\ngrep -Eno -- 'a{1' in; echo $?\ngrep -Eno -- 'a{2,1}' in; echo $?\ngrep -Eno -- '(|a)b' in; echo $?\ngrep -Eno -- '(a|ab)(c|bcd)?' in; echo $?\ngrep -Eno -- '(a+)\\1' in; echo $?\ngrep -Eno -- '^(a|b)+$' in; echo $?\ngrep -Eno -- 'd\\{1\\}' in; echo $?\ngrep -Eno -- 'a?b' in; echo $?\ngrep -Eno -- '[ab]{2}' in; echo $?\ngrep -Eno -- 'a++' in; echo $?\ngrep -Eno -- '((a)' in; echo $?\ngrep -Eno -- '.*' in; echo $?"
	.size	.L.str.11, 446

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed -E 's/a{1/<&>/g' in\nsed -E 's/a{2,1}/<&>/g' in\nsed -E 's/(|a)b/<&>/g' in\nsed -E 's/(a|ab)(c|bcd)?/<&>/g' in\nsed -E 's/(a+)\\1/<&>/g' in\nsed -E 's/^(a|b)+$/<&>/g' in\nsed -E 's/d\\{1\\}/<&>/g' in\nsed -E 's/a?b/<&>/g' in\nsed -E 's/[ab]{2}/<&>/g' in\nsed -E 's/a++/<&>/g' in\nsed -E 's/((a)/<&>/g' in\nsed -E 's/.*/<&>/g' in"
	.size	.L.str.12, 362

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed 's/a/b' in; echo $?\nsed 's/a/b/k' in; echo $?\nsed 'k' in; echo $?\nsed 's/\\(a/b/' in; echo $?\nsed 's/a/\\1/' in; echo $?\nsed 'y/ab/c/' in; echo $?\nsed '1,2' in; echo $?\nsed '3q5x' in; echo $?\nsed 'p;}' in; echo $?\nsed '{p' in; echo $?\nsed 'a' in; echo $?\nsed ':' in; echo $?\nsed 'b foo' in; echo $?\nsed 's/a/b/0' in; echo $?\nsed 's/a/b/gg' in; echo $?\nsed '/a' in; echo $?\nsed '1!!p' in; echo $?\nsed '0p' in; echo $?\nsed '//p' in; echo $?\nsed '1,2q' in; echo $?"
	.size	.L.str.13, 507

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed '1d' in; echo $?\nsed '$d' in; echo $?\nsed '/a/!d' in; echo $?\nsed '0,/a/d' in; echo $?\nsed '/ab/,/c/p' in; echo $?\nsed '2,+1d' in; echo $?\nsed '1~2d' in; echo $?\nsed '2,~3d' in; echo $?\nsed '1!G;h;$!d' in; echo $?\nsed 'n;d' in; echo $?\nsed '$!N;P;D' in; echo $?\nsed ':a;N;$!ba;s/\\n/ /g' in; echo $?"
	.size	.L.str.14, 346

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed 'x;p;x' in; echo $?\nsed 's/a/X/2g' in; echo $?\nsed 's/a*/X/g' in; echo $?\nsed 's/b*/-/2' in; echo $?\nsed 's/\\(.\\)\\(.*\\)/\\2\\1/' in; echo $?\nsed 's/\\w\\+/\\u&/g' in; echo $?\nsed 's/.*/\\U&\\E!/' in; echo $?\nsed 's,a\\,b,x,' in; echo $?\nsed 'l' in; echo $?\nsed 'l 5' in; echo $?\nsed 'a foo' in; echo $?\nsed 'i\\\nfoo' in; echo $?"
	.size	.L.str.15, 367

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed '2,3c\\\nz' in; echo $?\nsed 'a hello\\tworld' in; echo $?\nsed 'y/abc/xyz/' in; echo $?\nsed '2q3' in; echo $?\nsed '2Q' in; echo $?\nsed 'R in' in; echo $?\nsed 's/a/b/w out' in; echo $?\nsed '/b/{s//X/;p}' in; echo $?\nsed '2{p;q}' in; echo $?\nsed 's/a/\\\n/' in; echo $?\nsed 's/x/y/;ta;s/^/n/;:a' in; echo $?\nsed 'N;N;s/\\n/+/g' in; echo $?"
	.size	.L.str.16, 378

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed '$!{h;d};H;x' in; echo $?\nsed 's/[/*]/s/' in; echo $?\nsed 's/\\x61/Q/' in; echo $?\nsed 's/a/\\&/' in; echo $?\nsed '\\,a,d' in; echo $?\nsed '/A/Id' in; echo $?\nsed 'N;s/^a/X/Mg' in; echo $?\nsed 'N;s/$/X/Mg' in; echo $?\nsed '=' in; echo $?\nsed 'N;N;2,4p' in; echo $?\nsed 'e echo hi' in; echo $?\nsed 's/.*/echo \"&\"/e' in; echo $?"
	.size	.L.str.17, 371

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed -e 'a\\' -e 'x' in\necho 'p;k' > s; sed -f s in; printf 'p\\nk\\n' > s; sed -f s in\nsed -i.bak s/a/b/g in; cat in in.bak; ls\nsed -n -i p in; cat in\ncp in b; sed -s '$d' in b; sed -s -n '$=' in b; sed -n '$=' in b\nsed p nofile in; echo $?\nprintf 'a\\nb' | sed p; echo; printf 'a' | sed 'a x'; printf 'a' | sed G; printf 'a\\nb' > x; printf 'c\\n' > y; sed '' x y\nprintf 'a\\0b\\0' | sed -z s/^/x/ | tr '\\0' ,\nsed -n --expression=p in; sed 2>/dev/null; echo $?; sed -k p 2>/dev/null; echo $?"
	.size	.L.str.18, 528

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"echo 1234567 | sed -e ':a' -e 's/\\(.*[0-9]\\)\\([0-9]\\{3\\}\\)/\\1,\\2/;ta'\necho '  x y  ' | sed 's/^[ \\t]*//;s/[ \\t]*$//'\nseq 10 | sed -e :a -e '$q;N;4,$D;ba'\nseq 20 | sed -n '5,10{/7/,/9/p}'\necho hello | sed 's/l/L/3;s/\\(h\\)\\(e\\)/\\2\\1/'\nyes | sed 2q"
	.size	.L.str.19, 246

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\ngrep -c a in; grep -vc a in; grep -l a in in; grep -L a in; echo $?; grep -q zz in; echo $?\ncp in b; grep a in b; grep -h a in b; grep -H a in; grep -c a in b\ngrep -m 2 -n a in; grep -x ab in; grep -F 'a*' in; grep -i AB in; grep -e ab -e d in; grep 'ab\nd' in; printf 'ab\\nd\\n' > p; grep -f p in\ngrep -b a in; grep -ob a in; grep -v a in; grep -vo a in; grep -- -x in; echo $?\nmkdir d; cp in d/x; grep -r ab d; grep ab d; echo $?; grep -s ab d nofile; echo $?; grep ab nofile; echo $?\nprintf 'a\\0b\\nc\\n' | grep a; printf 'a\\0b\\n' | grep -c a; printf 'no end' | grep n\ngrep; echo $?; grep -e; echo $?; grep -k a; echo $?; grep -m x a in; echo $?; grep -A x a in; echo $?"
	.size	.L.str.20, 713

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"seq 30 | grep -A1 5\nseq 30 | grep -1 -n 5\nseq 30 | grep -m1 -A3 5\nseq 30 | grep -A1 -o 5\necho 'foo bar foobar' | grep -ow foo\necho 'foobar foo_' | grep -w foo; echo $?\necho aab | grep -ow 'a*'\nyes | grep -q y; echo $?\nyes | grep -m1 y"
	.size	.L.str.21, 235

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"echo aabbc | tr a; echo $?\necho aabbc | tr -d; echo $?\necho aabbc | tr -d a b; echo $?\necho aabbc | tr ; echo $?\necho aabbc | tr a b c; echo $?\necho aabbc | tr z-a b; echo $?\necho aabbc | tr a ''; echo $?\necho aabbc | tr -k; echo $?\necho aabbc | tr '[=a=]' x; echo $?\necho aabbc | tr ab '[x*]'; echo $?\necho aabbc | tr abc '[x*2]y'; echo $?\necho aabbc | tr a-b A-B; echo $?\necho aabbc | tr '[:lower:]' '[:upper:]'; echo $?\necho aabbc | tr -d a; echo $?\necho aabbc | tr -s a; echo $?\necho aabbc | tr -s ab x; echo $?\necho aabbc | tr -cd a; echo $?\necho aabbc | tr -cs a '\\n'; echo $?\necho aabbc | tr -ds a b; echo $?\necho aabbc | tr -t ab x; echo $?\necho aabbc | tr 'a\\142' xy; echo $?\necho aabbc | tr a '\\n'; echo $?\necho aabbc | tr 'a-' xy; echo $?\necho aabbc | tr '[:foo:]' a; echo $?\necho aabbc | tr ab '[:upper:]'; echo $?\necho aabbc | tr '[:upper:]' '[:digit:]'; echo $?\necho aabbc | tr '[:alpha:]' x; echo $?\necho aabbc | tr -c '[:alpha:]' xy; echo $?"
	.size	.L.str.22, 958

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"echo $((9223372036854775807+1)) $((9223372036854775808)) $((99999999999999999999)) $((0xffffffffffffffff)); x=9223372036854775807; echo $((x-1)) $((x*x)) $((x/-3)) $((-x%10)) $((x>>40)) $((x&-256)) $((x^5)) $((~x))\necho $((1<<63)) $((1<<64)) $((-8>>1)) $((-1>>63)) $((3037000500*3037000500)) $((-7/2)) $((x>-x)) $((x<-x)) $((0777777777777777777777))\n[ 9223372036854775807 -gt 9223372036854775806 ]; echo $?; [ 9223372036854775808 -gt 1 ]; echo $?; [ 0x10 -eq 16 ]; echo $?; [ 010 -eq 10 ]; echo $?\nprintf \"%d %u %x %X %o %i\\n\" 9223372036854775807 -1 -1 255 -8 0x7fffffffffffffff; printf \"%d\\n\" 9223372036854775808; echo $?\nprintf \"[%+d][% d][%05d][%-5d][%.3d][%8.3d][%#x][%#o][%08.3d][%.0d]\\n\" 5 5 -42 42 7 -7 255 8 7 0\nx=9223372036854775808; echo $((x)); echo no"
	.size	.L.str.23, 764

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"trap \"echo got\" USR1; (sleep 0.1; kill -USR1 $$; sleep 0.2) & wait $!; echo $?; wait; echo $?\n(sleep 0.1; kill -USR1 $$) & sleep 0.3; echo $?\ntrap \"x=1\" USR1; (sleep 0.1; kill -USR1 $$) & while [ -z \"$x\" ]; do :; done; echo out\ntrap \"echo a\" USR1; trap \"echo b\" USR2; kill -USR2 $$; kill -USR1 $$; echo $(kill -USR2 $$; echo in)\nf() { kill -USR1 $$; echo in; return 3; }; f; echo $?\ntrap \"return 5\" USR1; f; echo $?\ntrap \"echo child\" CHLD; /bin/true; echo x; trap - CHLD\ntrap \"echo end; exit 7\" TERM; (sleep 0.1; kill $$) & sleep 0.3; echo no"
	.size	.L.str.24, 543

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"trap \"\" TERM; (kill $$); sh -c 'kill $$; echo alive'; trap - TERM; echo ok\nsh -c 'trap \"echo t; exit 3\" TERM; sleep 0.3; echo late' & sleep 0.1; kill $!; wait $!; echo $?\nsleep 5 & kill $!; wait $!; echo $?\n(kill $$; sleep 1); echo no"
	.size	.L.str.25, 235

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
