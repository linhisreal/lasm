	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"tools.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	sw	s5, 20(sp)                      # 4-byte Folded Spill
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L__const.main.variables)
	lw	a1, %lo(.L__const.main.variables)(a0)
	addi	a0, a0, %lo(.L__const.main.variables)
	lw	a2, 8(a0)
	lw	a0, 4(a0)
	li	s0, 0
	sw	a1, 4(sp)
	sw	a2, 12(sp)
	sw	a0, 8(sp)
	lui	a0, %hi(scripts)
	addi	s1, a0, %lo(scripts)
	lui	a0, %hi(.L.str.2)
	addi	s2, a0, %lo(.L.str.2)
	lui	a0, %hi(.L.str.3)
	addi	s3, a0, %lo(.L.str.3)
	lui	a0, %hi(.L.str.8)
	addi	s4, a0, %lo(.L.str.8)
	lui	a0, %hi(.L.str.9)
	addi	s5, a0, %lo(.L.str.9)
	li	s6, 16
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	mv	a0, s2
	mv	a1, s0
	call	printf
	li	a0, 0
	call	fflush
	li	a1, 493
	mv	a0, s3
	call	mkdir
	call	fork
	sw	zero, 0(sp)
	beqz	a0, .LBB0_4
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	mv	a1, sp
	li	a2, 0
	call	waitpid
	lw	a0, 0(sp)
	slli	a1, a0, 16
	srli	a1, a1, 24
	andi	a2, a0, 127
	mv	a0, s4
	call	printf
	li	a0, 0
	call	fflush
	mv	a0, s5
	call	system
	addi	s0, s0, 1
	addi	s1, s1, 4
	bne	s0, s6, .LBB0_1
# %bb.3:
	li	a0, 0
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	lw	s6, 16(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB0_4:
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	call	chdir
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	li	a1, 0
	call	open
	li	a1, 0
	call	dup2
	li	a0, 1
	li	a1, 2
	call	dup2
	lw	a3, 0(s1)
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	lui	a1, %hi(.L.str.6)
	addi	a1, a1, %lo(.L.str.6)
	lui	a2, %hi(.L.str.7)
	addi	a2, a2, %lo(.L.str.7)
	addi	a5, sp, 4
	li	a4, 0
	call	execle
	li	a0, 99
	call	_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"PATH=/bin:/usr/bin"
	.size	.L.str, 19

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"HOME=/tmp"
	.size	.L.str.1, 10

	.type	.L__const.main.variables,@object # @__const.main.variables
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.L__const.main.variables:
	.word	.L.str
	.word	.L.str.1
	.word	0
	.size	.L__const.main.variables, 12

	.type	.L.str.2,@object                # @.str.2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.2:
	.asciz	"%d:\n"
	.size	.L.str.2, 5

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"w"
	.size	.L.str.3, 2

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"/dev/null"
	.size	.L.str.4, 10

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"/bin/sh"
	.size	.L.str.5, 8

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"sh"
	.size	.L.str.6, 3

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"-c"
	.size	.L.str.7, 3

	.type	scripts,@object                 # @scripts
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
scripts:
	.word	.L.str.10
	.word	.L.str.11
	.word	.L.str.12
	.word	.L.str.13
	.word	.L.str.14
	.word	.L.str.15
	.word	.L.str.16
	.word	.L.str.17
	.word	.L.str.18
	.word	.L.str.19
	.word	.L.str.20
	.word	.L.str.21
	.word	.L.str.22
	.word	.L.str.23
	.word	.L.str.24
	.word	.L.str.25
	.size	scripts, 64

	.type	.L.str.8,@object                # @.str.8
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.8:
	.asciz	"exit %d, signal %d\n"
	.size	.L.str.8, 20

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"rm -rf w"
	.size	.L.str.9, 9

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\ngrep -no -- '*a' in; echo $?\ngrep -no -- 'a**' in; echo $?\ngrep -no -- '\\(*a\\)' in; echo $?\ngrep -no -- '^*a' in; echo $?\ngrep -no -- 'a\\{1' in; echo $?\ngrep -no -- 'a\\{2,1\\}' in; echo $?\ngrep -no -- 'a\\{,2\\}' in; echo $?\ngrep -no -- 'a\\{99999\\}' in; echo $?\ngrep -no -- '\\(a' in; echo $?\ngrep -no -- 'a\\)' in; echo $?\ngrep -no -- '[a' in; echo $?\ngrep -no -- '[[:foo:]]' in; echo $?\ngrep -no -- '[z-a]' in; echo $?\ngrep -no -- '\\1' in; echo $?\ngrep -no -- '\\(a\\)\\1' in; echo $?\ngrep -no -- 'a\\' in; echo $?\ngrep -no -- 'a\\|b' in; echo $?\ngrep -no -- '[[.a.]]' in; echo $?\ngrep -no -- 'a^b$c' in; echo $?\ngrep -no -- '\\(^a\\)' in; echo $?\ngrep -no -- '[]a]' in; echo $?\ngrep -no -- '[^]a]' in; echo $?\ngrep -no -- '\\w' in; echo $?\ngrep -no -- '\\W' in; echo $?\ngrep -no -- '\\<a' in; echo $?\ngrep -no -- 'b\\>' in; echo $?\ngrep -no -- '\\bb' in; echo $?\ngrep -no -- '\\Bb' in; echo $?\ngrep -no -- '^$' in; echo $?\ngrep -no -- '$c' in; echo $?\ngrep -no -- '[[:alpha:]]\\+' in; echo $?\ngrep -no -- '[a\\]' in; echo $?\ngrep -no -- '\\*' in; echo $?"
	.size	.L.str.10, 1080

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\ngrep -Eno -- 'a{1' in; echo $?\ngrep -Eno -- 'a{2,1}' in; echo $?\ngrep -Eno -- '(|a)b' in; echo $?\ngrep -Eno -- '(a|ab)(c|bcd)?' in; echo $?\ngrep -Eno -- '(a+)\\1' in; echo $?\ngrep -Eno -- '^(a|b)+$' in; echo $?\ngrep -Eno -- 'd\\{1\\}' in; echo $?\ngrep -Eno -- 'a?b' in; echo $?\ngrep -Eno -- '[ab]{2}' in; echo $?\ngrep -Eno -- 'a++' in; echo $?\ngrep -Eno -- '((a)' in; echo $?\ngrep -Eno -- '.*' in; echo $?"
	.size	.L.str.11, 446

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed -E 's/a{1/<&>/g' in\nsed -E 's/a{2,1}/<&>/g' in\nsed -E 's/(|a)b/<&>/g' in\nsed -E 's/(a|ab)(c|bcd)?/<&>/g' in\nsed -E 's/(a+)\\1/<&>/g' in\nsed -E 's/^(a|b)+$/<&>/g' in\nsed -E 's/d\\{1\\}/<&>/g' in\nsed -E 's/a?b/<&>/g' in\nsed -E 's/[ab]{2}/<&>/g' in\nsed -E 's/a++/<&>/g' in\nsed -E 's/((a)/<&>/g' in\nsed -E 's/.*/<&>/g' in"
	.size	.L.str.12, 362

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed 's/a/b' in; echo $?\nsed 's/a/b/k' in; echo $?\nsed 'k' in; echo $?\nsed 's/\\(a/b/' in; echo $?\nsed 's/a/\\1/' in; echo $?\nsed 'y/ab/c/' in; echo $?\nsed '1,2' in; echo $?\nsed '3q5x' in; echo $?\nsed 'p;}' in; echo $?\nsed '{p' in; echo $?\nsed 'a' in; echo $?\nsed ':' in; echo $?\nsed 'b foo' in; echo $?\nsed 's/a/b/0' in; echo $?\nsed 's/a/b/gg' in; echo $?\nsed '/a' in; echo $?\nsed '1!!p' in; echo $?\nsed '0p' in; echo $?\nsed '//p' in; echo $?\nsed '1,2q' in; echo $?"
	.size	.L.str.13, 507

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed '1d' in; echo $?\nsed '$d' in; echo $?\nsed '/a/!d' in; echo $?\nsed '0,/a/d' in; echo $?\nsed '/ab/,/c/p' in; echo $?\nsed '2,+1d' in; echo $?\nsed '1~2d' in; echo $?\nsed '2,~3d' in; echo $?\nsed '1!G;h;$!d' in; echo $?\nsed 'n;d' in; echo $?\nsed '$!N;P;D' in; echo $?\nsed ':a;N;$!ba;s/\\n/ /g' in; echo $?"
	.size	.L.str.14, 346

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed 'x;p;x' in; echo $?\nsed 's/a/X/2g' in; echo $?\nsed 's/a*/X/g' in; echo $?\nsed 's/b*/-/2' in; echo $?\nsed 's/\\(.\\)\\(.*\\)/\\2\\1/' in; echo $?\nsed 's/\\w\\+/\\u&/g' in; echo $?\nsed 's/.*/\\U&\\E!/' in; echo $?\nsed 's,a\\,b,x,' in; echo $?\nsed 'l' in; echo $?\nsed 'l 5' in; echo $?\nsed 'a foo' in; echo $?\nsed 'i\\\nfoo' in; echo $?"
	.size	.L.str.15, 367

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed '2,3c\\\nz' in; echo $?\nsed 'a hello\\tworld' in; echo $?\nsed 'y/abc/xyz/' in; echo $?\nsed '2q3' in; echo $?\nsed '2Q' in; echo $?\nsed 'R in' in; echo $?\nsed 's/a/b/w out' in; echo $?\nsed '/b/{s//X/;p}' in; echo $?\nsed '2{p;q}' in; echo $?\nsed 's/a/\\\n/' in; echo $?\nsed 's/x/y/;ta;s/^/n/;:a' in; echo $?\nsed 'N;N;s/\\n/+/g' in; echo $?"
	.size	.L.str.16, 378

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed '$!{h;d};H;x' in; echo $?\nsed 's/[/*]/s/' in; echo $?\nsed 's/\\x61/Q/' in; echo $?\nsed 's/a/\\&/' in; echo $?\nsed '\\,a,d' in; echo $?\nsed '/A/Id' in; echo $?\nsed 'N;s/^a/X/Mg' in; echo $?\nsed 'N;s/$/X/Mg' in; echo $?\nsed '=' in; echo $?\nsed 'N;N;2,4p' in; echo $?\nsed 'e echo hi' in; echo $?\nsed 's/.*/echo \"&\"/e' in; echo $?"
	.size	.L.str.17, 371

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\nsed -e 'a\\' -e 'x' in\necho 'p;k' > s; sed -f s in; printf 'p\\nk\\n' > s; sed -f s in\nsed -i.bak s/a/b/g in; cat in in.bak; ls\nsed -n -i p in; cat in\ncp in b; sed -s '$d' in b; sed -s -n '$=' in b; sed -n '$=' in b\nsed p nofile in; echo $?\nprintf 'a\\nb' | sed p; echo; printf 'a' | sed 'a x'; printf 'a' | sed G; printf 'a\\nb' > x; printf 'c\\n' > y; sed '' x y\nprintf 'a\\0b\\0' | sed -z s/^/x/ | tr '\\0' ,\nsed -n --expression=p in; sed 2>/dev/null; echo $?; sed -k p 2>/dev/null; echo $?"
	.size	.L.str.18, 528

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"echo 1234567 | sed -e ':a' -e 's/\\(.*[0-9]\\)\\([0-9]\\{3\\}\\)/\\1,\\2/;ta'\necho '  x y  ' | sed 's/^[ \\t]*//;s/[ \\t]*$//'\nseq 10 | sed -e :a -e '$q;N;4,$D;ba'\nseq 20 | sed -n '5,10{/7/,/9/p}'\necho hello | sed 's/l/L/3;s/\\(h\\)\\(e\\)/\\2\\1/'\nyes | sed 2q"
	.size	.L.str.19, 246

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\ngrep -c a in; grep -vc a in; grep -l a in in; grep -L a in; echo $?; grep -q zz in; echo $?\ncp in b; grep a in b; grep -h a in b; grep -H a in; grep -c a in b\ngrep -m 2 -n a in; grep -x ab in; grep -F 'a*' in; grep -i AB in; grep -e ab -e d in; grep 'ab\nd' in; printf 'ab\\nd\\n' > p; grep -f p in\ngrep -b a in; grep -ob a in; grep -v a in; grep -vo a in; grep -- -x in; echo $?\nmkdir d; cp in d/x; grep -r ab d; grep ab d; echo $?; grep -s ab d nofile; echo $?; grep ab nofile; echo $?\nprintf 'a\\0b\\nc\\n' | grep a; printf 'a\\0b\\n' | grep -c a; printf 'no end' | grep n\ngrep; echo $?; grep -e; echo $?; grep -k a; echo $?; grep -m x a in; echo $?; grep -A x a in; echo $?"
	.size	.L.str.20, 713

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"seq 30 | grep -A1 5\nseq 30 | grep -1 -n 5\nseq 30 | grep -m1 -A3 5\nseq 30 | grep -A1 -o 5\necho 'foo bar foobar' | grep -ow foo\necho 'foobar foo_' | grep -w foo; echo $?\necho aab | grep -ow 'a*'\nyes | grep -q y; echo $?\nyes | grep -m1 y"
	.size	.L.str.21, 235

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"echo aabbc | tr a; echo $?\necho aabbc | tr -d; echo $?\necho aabbc | tr -d a b; echo $?\necho aabbc | tr ; echo $?\necho aabbc | tr a b c; echo $?\necho aabbc | tr z-a b; echo $?\necho aabbc | tr a ''; echo $?\necho aabbc | tr -k; echo $?\necho aabbc | tr '[=a=]' x; echo $?\necho aabbc | tr ab '[x*]'; echo $?\necho aabbc | tr abc '[x*2]y'; echo $?\necho aabbc | tr a-b A-B; echo $?\necho aabbc | tr '[:lower:]' '[:upper:]'; echo $?\necho aabbc | tr -d a; echo $?\necho aabbc | tr -s a; echo $?\necho aabbc | tr -s ab x; echo $?\necho aabbc | tr -cd a; echo $?\necho aabbc | tr -cs a '\\n'; echo $?\necho aabbc | tr -ds a b; echo $?\necho aabbc | tr -t ab x; echo $?\necho aabbc | tr 'a\\142' xy; echo $?\necho aabbc | tr a '\\n'; echo $?\necho aabbc | tr 'a-' xy; echo $?\necho aabbc | tr '[:foo:]' a; echo $?\necho aabbc | tr ab '[:upper:]'; echo $?\necho aabbc | tr '[:upper:]' '[:digit:]'; echo $?\necho aabbc | tr '[:alpha:]' x; echo $?\necho aabbc | tr -c '[:alpha:]' xy; echo $?"
	.size	.L.str.22, 958

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"echo $((9223372036854775807+1)) $((9223372036854775808)) $((99999999999999999999)) $((0xffffffffffffffff)); x=9223372036854775807; echo $((x-1)) $((x*x)) $((x/-3)) $((-x%10)) $((x>>40)) $((x&-256)) $((x^5)) $((~x))\necho $((1<<63)) $((1<<64)) $((-8>>1)) $((-1>>63)) $((3037000500*3037000500)) $((-7/2)) $((x>-x)) $((x<-x)) $((0777777777777777777777))\n[ 9223372036854775807 -gt 9223372036854775806 ]; echo $?; [ 9223372036854775808 -gt 1 ]; echo $?; [ 0x10 -eq 16 ]; echo $?; [ 010 -eq 10 ]; echo $?\nprintf \"%d %u %x %X %o %i\\n\" 9223372036854775807 -1 -1 255 -8 0x7fffffffffffffff; printf \"%d\\n\" 9223372036854775808; echo $?\nprintf \"[%+d][% d][%05d][%-5d][%.3d][%8.3d][%#x][%#o][%08.3d][%.0d]\\n\" 5 5 -42 42 7 -7 255 8 7 0\nx=9223372036854775808; echo $((x)); echo no"
	.size	.L.str.23, 764

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"trap \"echo got\" USR1; (sleep 0.1; kill -USR1 $$; sleep 0.2) & wait $!; echo $?; wait; echo $?\n(sleep 0.1; kill -USR1 $$) & sleep 0.3; echo $?\ntrap \"x=1\" USR1; (sleep 0.1; kill -USR1 $$) & while [ -z \"$x\" ]; do :; done; echo out\ntrap \"echo a\" USR1; trap \"echo b\" USR2; kill -USR2 $$; kill -USR1 $$; echo $(kill -USR2 $$; echo in)\nf() { kill -USR1 $$; echo in; return 3; }; f; echo $?\ntrap \"return 5\" USR1; f; echo $?\ntrap \"echo child\" CHLD; /bin/true; echo x; trap - CHLD\ntrap \"echo end; exit 7\" TERM; (sleep 0.1; kill $$) & sleep 0.3; echo no"
	.size	.L.str.24, 543

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"trap \"\" TERM; (kill $$); sh -c 'kill $$; echo alive'; trap - TERM; echo ok\nsh -c 'trap \"echo t; exit 3\" TERM; sleep 0.3; echo late' & sleep 0.1; kill $!; wait $!; echo $?\nsleep 5 & kill $!; wait $!; echo $?\n(kill $$; sleep 1); echo no"
	.size	.L.str.25, 235

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
