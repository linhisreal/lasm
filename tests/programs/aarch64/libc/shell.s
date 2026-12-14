	.text
	.file	"shell.c"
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
	cmp	w19, #138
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
	.xword	.L.str.26
	.xword	.L.str.27
	.xword	.L.str.28
	.xword	.L.str.29
	.xword	.L.str.30
	.xword	.L.str.31
	.xword	.L.str.32
	.xword	.L.str.33
	.xword	.L.str.34
	.xword	.L.str.35
	.xword	.L.str.36
	.xword	.L.str.37
	.xword	.L.str.38
	.xword	.L.str.39
	.xword	.L.str.40
	.xword	.L.str.41
	.xword	.L.str.42
	.xword	.L.str.43
	.xword	.L.str.44
	.xword	.L.str.45
	.xword	.L.str.46
	.xword	.L.str.47
	.xword	.L.str.48
	.xword	.L.str.49
	.xword	.L.str.50
	.xword	.L.str.51
	.xword	.L.str.52
	.xword	.L.str.53
	.xword	.L.str.54
	.xword	.L.str.55
	.xword	.L.str.56
	.xword	.L.str.57
	.xword	.L.str.58
	.xword	.L.str.59
	.xword	.L.str.60
	.xword	.L.str.61
	.xword	.L.str.62
	.xword	.L.str.63
	.xword	.L.str.64
	.xword	.L.str.65
	.xword	.L.str.66
	.xword	.L.str.67
	.xword	.L.str.68
	.xword	.L.str.69
	.xword	.L.str.70
	.xword	.L.str.71
	.xword	.L.str.72
	.xword	.L.str.73
	.xword	.L.str.74
	.xword	.L.str.75
	.xword	.L.str.76
	.xword	.L.str.77
	.xword	.L.str.78
	.xword	.L.str.79
	.xword	.L.str.80
	.xword	.L.str.81
	.xword	.L.str.82
	.xword	.L.str.83
	.xword	.L.str.84
	.xword	.L.str.85
	.xword	.L.str.86
	.xword	.L.str.87
	.xword	.L.str.88
	.xword	.L.str.89
	.xword	.L.str.90
	.xword	.L.str.91
	.xword	.L.str.92
	.xword	.L.str.93
	.xword	.L.str.94
	.xword	.L.str.95
	.xword	.L.str.96
	.xword	.L.str.97
	.xword	.L.str.98
	.xword	.L.str.99
	.xword	.L.str.100
	.xword	.L.str.101
	.xword	.L.str.102
	.xword	.L.str.103
	.xword	.L.str.104
	.xword	.L.str.105
	.xword	.L.str.106
	.xword	.L.str.107
	.xword	.L.str.108
	.xword	.L.str.109
	.xword	.L.str.110
	.xword	.L.str.111
	.xword	.L.str.112
	.xword	.L.str.113
	.xword	.L.str.114
	.xword	.L.str.115
	.xword	.L.str.116
	.xword	.L.str.117
	.xword	.L.str.118
	.xword	.L.str.119
	.xword	.L.str.120
	.xword	.L.str.121
	.xword	.L.str.122
	.xword	.L.str.123
	.xword	.L.str.124
	.xword	.L.str.125
	.xword	.L.str.126
	.xword	.L.str.127
	.xword	.L.str.128
	.xword	.L.str.129
	.xword	.L.str.130
	.xword	.L.str.131
	.xword	.L.str.132
	.xword	.L.str.133
	.xword	.L.str.134
	.xword	.L.str.135
	.xword	.L.str.136
	.xword	.L.str.137
	.xword	.L.str.138
	.xword	.L.str.139
	.xword	.L.str.140
	.xword	.L.str.141
	.xword	.L.str.142
	.xword	.L.str.143
	.xword	.L.str.144
	.xword	.L.str.145
	.xword	.L.str.146
	.xword	.L.str.147
	.size	scripts, 1104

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
	.asciz	"echo \"a  b\" 'c  d' e\\ f; x=\"1  2\"; echo $x \"$x\" '$x' \"\\$x \\\\ \\\" \\a\""
	.size	.L.str.10, 68

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"IFS=:; x=a:b::c:; for i in $x; do echo \"[$i]\"; done; set -- $x; echo $#"
	.size	.L.str.11, 72

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"x=\" a b \"; set -- $x; echo $# \"$1\"; set -- \"$x\"; echo $#; set -- \"\"$x\"\"; echo $#; echo $*; IFS=-; echo \"$*\" \"$@\""
	.size	.L.str.12, 113

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"set -- a \"b c\" d; for i; do echo $i; done; for i in \"$@\"; do echo \"[$i]\"; done; for i in $@; do echo \"<$i>\"; done; echo \"x$@y\"; echo \"$#\""
	.size	.L.str.13, 138

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"unset x; echo ${x:-d} ${x-e} ${x:=f} $x ${x:+g} ${x+h}; x=; echo \"[${x:-d}] [${x-e}] [${x:+g}] [${x+h}]\"; echo ${#x} ; y=hello; echo ${#y}"
	.size	.L.str.14, 139

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"x=/a/b/c.tar.gz; echo ${x##*/} ${x#*/} ${x%.*} ${x%%.*} ${x%/*} \"${x#/a}\" ${x%\"gz\"}"
	.size	.L.str.15, 84

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"x='*'; echo \"$x\"; touch a1 a2 b1; echo * a* [ab]1 ?2 nothing* \"*\" $x '*'1; echo .*z; x='a*'; echo $x; set -f; echo $x"
	.size	.L.str.16, 118

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"if true; then echo y; else echo n; fi; if false; then echo y; elif true; then echo e; fi; if false; then :; fi; echo $?"
	.size	.L.str.17, 120

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"i=0; while [ $i -lt 5 ]; do i=$((i+1)); [ $i = 2 ] && continue; [ $i = 4 ] && break; echo $i; done; until [ $i = 0 ]; do i=$((i-1)); done; echo $i"
	.size	.L.str.18, 147

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"for i in 1 2 3; do for j in a b c; do [ $j = b ] && continue 2; [ $i = 3 ] && break 2; echo $i$j; done; done; echo end"
	.size	.L.str.19, 119

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"case abc in a) echo 1;; a*|b) echo 2;; *) echo 3;; esac; case x in y) ;; esac; echo $?; case '*' in '*') echo star;; esac; case ab in (a[!c]) echo not;; esac"
	.size	.L.str.20, 158

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"f() { echo \"$1 $#\"; return 3; echo no; }; f a b; echo $?; g() ( x=5; echo $x ); x=1; g; echo $x; h() { x=9; }; h; echo $x"
	.size	.L.str.21, 122

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"f() { local x=2 y; echo $x \"[$y]\"; x=3; }; x=1; y=7; f; echo $x $y"
	.size	.L.str.22, 67

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"f() { [ $1 -le 1 ] && { echo 1; return; }; echo $(( $1 * $(f $(($1-1))) )); }; f 6"
	.size	.L.str.23, 83

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"echo $((1+2*3)) $(( (1+2)*3 )) $((7/2)) $((-7/2)) $((-7%3)) $((1<<4)) $((255>>2)) $((5&3)) $((5|3)) $((5^3)) $((~5)) $((!0)) $((!7)) $((3>2)) $((3<=2)) $((1&&0)) $((1||0)) $((1?2:3)) $((0x1f)) $((010)) $((-3))"
	.size	.L.str.24, 210

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"x=5; echo $((x+1)) $(($x*2)) $((x+=3)) $x $((x=2)) $((x*=5)) $((x/=3)) $x $((x<<=2)) $((y+1))"
	.size	.L.str.25, 94

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"echo $((1/0)); echo after"
	.size	.L.str.26, 26

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"echo $((1+)); echo after"
	.size	.L.str.27, 25

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"echo $((08)); echo after"
	.size	.L.str.28, 25

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"echo abc | cat | cat; echo one two | while read a b; do echo \"$b $a\"; done"
	.size	.L.str.29, 75

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"echo foo > f; cat f; echo bar >> f; cat < f; cat f f | wc -l; wc f; cat nothing; echo $?; cat < nothing; echo $?"
	.size	.L.str.30, 113

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"cat <<E\nhello $((1+1)) `echo x` $(echo y) \\$z \"q\" 'r'\n  indented\nE"
	.size	.L.str.31, 67

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"cat <<'E'\nhello $((1+1)) `echo x` \\$z\nE"
	.size	.L.str.32, 40

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"cat <<-E\n\ttab\n\t\ttwo\n\tE"
	.size	.L.str.33, 23

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	"cat <<A; cat <<B\nfirst\nA\nsecond\nB"
	.size	.L.str.34, 34

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"x=$(echo a; echo b; echo; echo); echo \"$x\" \"|\"; echo $x; echo \"$(echo \"nested $(echo \"deep\")\")\""
	.size	.L.str.35, 96

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"echo `echo a \\`echo b\\``; echo \"`echo \"q\"`\"; x=`false`; echo $?; x=$(exit 5); echo $?"
	.size	.L.str.36, 86

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	"foo; echo $?; ./foo; echo $?; mkdir d; ./d; echo $?; touch e; ./e; echo $?; /nonexist/x; echo $?"
	.size	.L.str.37, 97

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"printf '#!/bin/sh\\necho script $0 $1 $#\\n' > s; chmod 2>/dev/null; sh s a b; echo 'echo plain $1' > p; sh p q"
	.size	.L.str.38, 110

	.type	.L.str.39,@object               // @.str.39
.L.str.39:
	.asciz	"echo out; echo err >&2; { echo a; echo b >&2; } 2>/dev/null; { echo c; echo d >&2; } >/dev/null"
	.size	.L.str.39, 96

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.asciz	"exec 3>f; echo three >&3; exec 3>&-; cat f; echo x >&3; echo $?"
	.size	.L.str.40, 64

	.type	.L.str.41,@object               // @.str.41
.L.str.41:
	.asciz	"exec 4<<E\nline1\nline2\nE\nread a <&4; read b <&4; echo $b $a; exec 4<&-; read c <&4; echo $?"
	.size	.L.str.41, 91

	.type	.L.str.42,@object               // @.str.42
.L.str.42:
	.asciz	"(echo sub; exit 3); echo $?; { echo grp; }; (cd /; pwd); x=1; (x=2); echo $x"
	.size	.L.str.42, 77

	.type	.L.str.43,@object               // @.str.43
.L.str.43:
	.asciz	"! true; echo $?; ! false; echo $?; true && false || echo or; false && echo no; echo $?; true || echo no; echo $?"
	.size	.L.str.43, 113

	.type	.L.str.44,@object               // @.str.44
.L.str.44:
	.asciz	"set -e; false || true; if false; then :; fi; ! true; echo here; false; echo not"
	.size	.L.str.44, 80

	.type	.L.str.45,@object               // @.str.45
.L.str.45:
	.asciz	"set -e; f() { false; echo in; }; f || echo no; f; echo not"
	.size	.L.str.45, 59

	.type	.L.str.46,@object               // @.str.46
.L.str.46:
	.asciz	"set -e; x=$(false); echo not"
	.size	.L.str.46, 29

	.type	.L.str.47,@object               // @.str.47
.L.str.47:
	.asciz	"set -e; (false); echo not"
	.size	.L.str.47, 26

	.type	.L.str.48,@object               // @.str.48
.L.str.48:
	.asciz	"set -e; false | true; echo yes; true | false; echo not"
	.size	.L.str.48, 55

	.type	.L.str.49,@object               // @.str.49
.L.str.49:
	.asciz	"set -u; echo $x; echo not"
	.size	.L.str.49, 26

	.type	.L.str.50,@object               // @.str.50
.L.str.50:
	.asciz	"set -u; echo ${x-ok}; echo \"$@\" $#; echo $1"
	.size	.L.str.50, 44

	.type	.L.str.51,@object               // @.str.51
.L.str.51:
	.asciz	"set -x; x=1; echo $x \"a b\"; y=2 echo z; for i in 1 2; do :; done; echo hi > f; [ 1 = 1 ]"
	.size	.L.str.51, 89

	.type	.L.str.52,@object               // @.str.52
.L.str.52:
	.asciz	"set -- a b c; shift; echo $*; shift 2; echo $#; shift; echo not"
	.size	.L.str.52, 64

	.type	.L.str.53,@object               // @.str.53
.L.str.53:
	.asciz	"x=1; export x; sh -c 'echo $x'; y=2 sh -c 'echo $y'; echo \"[$y]\"; z=3; sh -c 'echo [$z]'; export z=4; sh -c 'echo $z'; unset z; sh -c 'echo [$z]'"
	.size	.L.str.53, 146

	.type	.L.str.54,@object               // @.str.54
.L.str.54:
	.asciz	"readonly r=1; r=2; echo not"
	.size	.L.str.54, 28

	.type	.L.str.55,@object               // @.str.55
.L.str.55:
	.asciz	"readonly r=1; unset r; echo not"
	.size	.L.str.55, 32

	.type	.L.str.56,@object               // @.str.56
.L.str.56:
	.asciz	"trap 'echo bye' EXIT; echo hi; exit 3"
	.size	.L.str.56, 38

	.type	.L.str.57,@object               // @.str.57
.L.str.57:
	.asciz	"trap 'echo bye $?' EXIT; false"
	.size	.L.str.57, 31

	.type	.L.str.58,@object               // @.str.58
.L.str.58:
	.asciz	"trap 'echo bye' EXIT; (echo sub); echo $(echo cs); trap - EXIT; echo e"
	.size	.L.str.58, 71

	.type	.L.str.59,@object               // @.str.59
.L.str.59:
	.asciz	"trap 'echo x' EXIT INT; trap; trap '' TERM; trap"
	.size	.L.str.59, 49

	.type	.L.str.60,@object               // @.str.60
.L.str.60:
	.asciz	"eval 'echo $((1+1))' ';' echo b; x='echo hi'; $x; eval \"y=5\"; echo $y; eval; echo $?"
	.size	.L.str.60, 85

	.type	.L.str.61,@object               // @.str.61
.L.str.61:
	.asciz	"echo 'v=7; echo in $1' > lib; . ./lib; echo $v; . ./nothing; echo not"
	.size	.L.str.61, 70

	.type	.L.str.62,@object               // @.str.62
.L.str.62:
	.asciz	"echo 'return 4; echo no' > lib; . ./lib; echo $?"
	.size	.L.str.62, 49

	.type	.L.str.63,@object               // @.str.63
.L.str.63:
	.asciz	"test 1 -eq 1; echo $?; [ a = b ]; echo $?; [ ! a = b ]; echo $?; [ -z \"\" ]; echo $?; [ -n \"\" ]; echo $?; [ ]; echo $?; [ x ]; echo $?; [ 1 -lt 2 -a 2 -gt 1 ]; echo $?; [ 1 -lt 1 -o 2 -ge 2 ]; echo $?; [ \\( 1 = 1 \\) ]; echo $?"
	.size	.L.str.63, 226

	.type	.L.str.64,@object               // @.str.64
.L.str.64:
	.asciz	"[ a -eq 1 ]; echo $?; [ 1 = 1; echo $?; [ a b ]; echo $?; test a b c; echo $?"
	.size	.L.str.64, 78

	.type	.L.str.65,@object               // @.str.65
.L.str.65:
	.asciz	"touch f; mkdir d; echo x > g; [ -f f ]; echo $?; [ -d d ]; echo $?; [ -e h ]; echo $?; [ -s f ]; echo $?; [ -s g ]; echo $?; [ -r g ]; echo $?; [ -d f ]; echo $?; [ -x d ]; echo $?; [ -L f ]; echo $?"
	.size	.L.str.65, 200

	.type	.L.str.66,@object               // @.str.66
.L.str.66:
	.asciz	"printf '%s-%d-%x-%o-%c|%5s|%-5s|%05d|%.2s\\n' a 10 255 8 xyz ab cd 42 long; printf 'a\\tb\\n'; printf '%s\\n' a b c; printf '%s %s\\n' a b c; printf '%%\\n'; printf '%d\\n' 0x10 010 \"'a\"; printf 'no newline'; echo; printf '%b\\n' 'a\\tb\\0101'; printf '\\101\\n'"
	.size	.L.str.66, 251

	.type	.L.str.67,@object               // @.str.67
.L.str.67:
	.asciz	"printf '%d\\n' abc; echo $?; printf '%d\\n' 12x; echo $?; printf '%s|'; echo; printf '%5.1f %e %g\\n' 3.14159 1000 0.5"
	.size	.L.str.67, 116

	.type	.L.str.68,@object               // @.str.68
.L.str.68:
	.asciz	"echo -n a; echo b; echo 'a\\tb\\nc'; echo 'x\\cy'; echo z; echo -e a; echo -- a; echo '\\0101'"
	.size	.L.str.68, 91

	.type	.L.str.69,@object               // @.str.69
.L.str.69:
	.asciz	"echo \"1 2 3\" | { read a b; echo \"$a|$b\"; }; echo \"a:b:c\" | { IFS=: read x y; echo \"$x|$y\"; }; printf 'a\\\\b\\n' | { read x; echo \"$x\"; }; printf 'a\\\\b\\n' | { read -r x; echo \"$x\"; }; printf 'no nl' | { read x; echo $? $x; }"
	.size	.L.str.69, 222

	.type	.L.str.70,@object               // @.str.70
.L.str.70:
	.asciz	"printf ' a  b  \\n' | { read x; echo \"[$x]\"; }; printf 'a:b:\\n' | { IFS=: read x y; echo \"[$x][$y]\"; }; printf 'a:b::\\n' | { IFS=: read x y; echo \"[$x][$y]\"; }; printf 'a: b :c\\n' | { IFS=' :' read x y z; echo \"[$x][$y][$z]\"; }"
	.size	.L.str.70, 227

	.type	.L.str.71,@object               // @.str.71
.L.str.71:
	.asciz	"printf 'a\\\\\\nb\\n' | { read x; echo \"$x\"; }; printf '\\\\ a b\\n' | { read x y; echo \"[$x][$y]\"; }"
	.size	.L.str.71, 95

	.type	.L.str.72,@object               // @.str.72
.L.str.72:
	.asciz	"while read l; do echo \"> $l\"; done <<E\none\ntwo\nE"
	.size	.L.str.72, 49

	.type	.L.str.73,@object               // @.str.73
.L.str.73:
	.asciz	"while getopts ab:c o -a -b x -cb y rest; do echo \"$o $OPTARG $OPTIND\"; done; shift 0; echo $OPTIND"
	.size	.L.str.73, 99

	.type	.L.str.74,@object               // @.str.74
.L.str.74:
	.asciz	"while getopts :ab: o -x -b; do echo \"$o $OPTARG\"; done"
	.size	.L.str.74, 55

	.type	.L.str.75,@object               // @.str.75
.L.str.75:
	.asciz	"while getopts ab: o -x -b; do echo \"$o $OPTARG\"; done"
	.size	.L.str.75, 54

	.type	.L.str.76,@object               // @.str.76
.L.str.76:
	.asciz	"mkdir -p a/b; cd a/b; echo ${PWD##*/}; cd ..; echo ${PWD##*/}; cd - >/dev/null; echo ${PWD##*/}; cd nowhere; echo $?; cd; echo $?"
	.size	.L.str.76, 130

	.type	.L.str.77,@object               // @.str.77
.L.str.77:
	.asciz	"type cd echo foo f; f() { :; }; type f; command -v cd; command -v f; command -v nothing; echo $?; command echo hi; command -v if"
	.size	.L.str.77, 129

	.type	.L.str.78,@object               // @.str.78
.L.str.78:
	.asciz	"sleep 0.05 & wait $!; echo $?; (exit 7) & wait $!; echo $?; wait; echo $?; wait 9999; echo $?"
	.size	.L.str.78, 94

	.type	.L.str.79,@object               // @.str.79
.L.str.79:
	.asciz	"sh -c 'kill -9 $$'; echo $?; sh -c 'kill -TERM $$'; echo $?; sh -c 'kill -ABRT $$'; echo $?; kill -0 $$; echo $?"
	.size	.L.str.79, 113

	.type	.L.str.80,@object               // @.str.80
.L.str.80:
	.asciz	"sleep 5 & kill $!; wait $!; echo $?"
	.size	.L.str.80, 36

	.type	.L.str.81,@object               // @.str.81
.L.str.81:
	.asciz	"echo $0 $# $-; sh -c 'echo $0 $1 $@' n a b; sh -c 'echo $0'"
	.size	.L.str.81, 60

	.type	.L.str.82,@object               // @.str.82
.L.str.82:
	.asciz	"if then fi"
	.size	.L.str.82, 11

	.type	.L.str.83,@object               // @.str.83
.L.str.83:
	.asciz	"echo a; for; do"
	.size	.L.str.83, 16

	.type	.L.str.84,@object               // @.str.84
.L.str.84:
	.asciz	"echo 'unterminated"
	.size	.L.str.84, 19

	.type	.L.str.85,@object               // @.str.85
.L.str.85:
	.asciz	"echo \"unterm"
	.size	.L.str.85, 13

	.type	.L.str.86,@object               // @.str.86
.L.str.86:
	.asciz	"echo $(echo a"
	.size	.L.str.86, 14

	.type	.L.str.87,@object               // @.str.87
.L.str.87:
	.asciz	"case x in"
	.size	.L.str.87, 10

	.type	.L.str.88,@object               // @.str.88
.L.str.88:
	.asciz	"while true; do echo a; break"
	.size	.L.str.88, 29

	.type	.L.str.89,@object               // @.str.89
.L.str.89:
	.asciz	"echo a ;; b"
	.size	.L.str.89, 12

	.type	.L.str.90,@object               // @.str.90
.L.str.90:
	.asciz	")"
	.size	.L.str.90, 2

	.type	.L.str.91,@object               // @.str.91
.L.str.91:
	.asciz	"echo a &&"
	.size	.L.str.91, 10

	.type	.L.str.92,@object               // @.str.92
.L.str.92:
	.asciz	"{ echo a; } | { cat; echo b; }; { echo x; } > f; cat f; for i in 1 2; do echo $i; done | cat; if true; then echo t; fi > g; cat g"
	.size	.L.str.92, 130

	.type	.L.str.93,@object               // @.str.93
.L.str.93:
	.asciz	"x=a; x=${x}b; echo ${x}c$x\"d\"; echo a$x; y=$x$x; echo $y; a=1 b=2; echo $a$b; echo ~ | wc -l; HOME=/h; echo ~ ~/x \"~\" a~; x=~/y; echo $x"
	.size	.L.str.93, 137

	.type	.L.str.94,@object               // @.str.94
.L.str.94:
	.asciz	"echo a#b #c; # comment"
	.size	.L.str.94, 23

	.type	.L.str.95,@object               // @.str.95
.L.str.95:
	.asciz	"echo a \\\nb; echo \"a\\\nb\"; echo 'a\\\nb'"
	.size	.L.str.95, 37

	.type	.L.str.96,@object               // @.str.96
.L.str.96:
	.asciz	"x='a b'; case $x in \"a b\") echo q;; esac; case \"$x\" in a\\ b) echo r;; esac; p='a*'; case abc in $p) echo s;; esac; case abc in \"$p\") echo t;; *) echo u;; esac"
	.size	.L.str.96, 159

	.type	.L.str.97,@object               // @.str.97
.L.str.97:
	.asciz	"ls; touch b a; mkdir d; ls; ls -a; ls d; ls nothing; echo $?; ls -d d a; ls -p; ls -1 a d; rm a; ls; rm -r d; ls; rm nothing; echo $?; rm -f nothing; echo $?"
	.size	.L.str.97, 158

	.type	.L.str.98,@object               // @.str.98
.L.str.98:
	.asciz	"mkdir d; mkdir d; echo $?; mkdir -p d/e/f; ls d; rmdir d; echo $?; rmdir d/e/f; ls d/e; cp a b; echo hi > a; cp a b; cat b; mv b c; ls; cp -r d e; ls e; mv a c d; ls d; cp a; echo $?; mv; echo $?"
	.size	.L.str.98, 196

	.type	.L.str.99,@object               // @.str.99
.L.str.99:
	.asciz	"seq 3; seq 2 4; seq 1 2 7; seq 3 -1 1; seq 0 0.5 1; seq 5 | head -2; seq 5 | tail -n 2; seq 5 | tail -n +4; seq 5 | head -n -3; seq 12 | sort | head -4; seq 12 | sort -n | tail -1; seq 3 | sort -r; printf 'b\\na\\nb\\n' | sort -u; seq 100 | wc -l; echo a b c | wc; echo abc | head -c 2"
	.size	.L.str.99, 283

	.type	.L.str.100,@object              // @.str.100
.L.str.100:
	.asciz	"seq 3 | tee f g; cat f g | wc -l; echo x | tee -a f; wc -l f g; basename /a/b.c .c; basename a/; dirname /a/b /a a /a/b/; env -i A=1 env; env -i; FOO=bar env | head -0; env -u FOO true; echo $?"
	.size	.L.str.100, 194

	.type	.L.str.101,@object              // @.str.101
.L.str.101:
	.asciz	"true | exit 3; echo $?; exit 2; echo no"
	.size	.L.str.101, 40

	.type	.L.str.102,@object              // @.str.102
.L.str.102:
	.asciz	"exit foo; echo no"
	.size	.L.str.102, 18

	.type	.L.str.103,@object              // @.str.103
.L.str.103:
	.asciz	"return 3; echo no"
	.size	.L.str.103, 18

	.type	.L.str.104,@object              // @.str.104
.L.str.104:
	.asciz	"break; echo a; continue; echo b"
	.size	.L.str.104, 32

	.type	.L.str.105,@object              // @.str.105
.L.str.105:
	.asciz	"umask 027; umask; umask 022; touch f; ls -l f | head -c 10; echo; umask 077; mkdir d; ls -ld d | head -c 10; echo"
	.size	.L.str.105, 114

	.type	.L.str.106,@object              // @.str.106
.L.str.106:
	.asciz	"x=1; unset x; echo ${x-unset}; f() { echo f; }; unset -f f; f; echo $?; set | head -0; set a b; echo $1; set --; echo $#; set -; echo $#"
	.size	.L.str.106, 137

	.type	.L.str.107,@object              // @.str.107
.L.str.107:
	.asciz	"echo ${x?bad}; echo no"
	.size	.L.str.107, 23

	.type	.L.str.108,@object              // @.str.108
.L.str.108:
	.asciz	"echo ${x:?}; echo no"
	.size	.L.str.108, 21

	.type	.L.str.109,@object              // @.str.109
.L.str.109:
	.asciz	"echo ${x!y}; echo no"
	.size	.L.str.109, 21

	.type	.L.str.110,@object              // @.str.110
.L.str.110:
	.asciz	"x=abcabc; echo ${x#*b} ${x##*b} ${x%b*} ${x%%b*} ${x#z} ${x%} ; echo ${x#[a]} ${x%[!a]}; p=ab; echo ${x#$p} ${x#\"$p\"}"
	.size	.L.str.110, 118

	.type	.L.str.111,@object              // @.str.111
.L.str.111:
	.asciz	"set -- 'a b' c; f() { echo $#; }; f \"$@\"; f $@; f \"$*\"; f \"$@\"x; f; set --; f \"$@\"; f \"$*\"; f x\"$@\""
	.size	.L.str.111, 100

	.type	.L.str.112,@object              // @.str.112
.L.str.112:
	.asciz	"x=\"a'b\"; echo \"$x\" \"${x}\" \"${y:-\"q r\"}\" ${y:-'s t'} \"${y:-'u'}\""
	.size	.L.str.112, 64

	.type	.L.str.113,@object              // @.str.113
.L.str.113:
	.asciz	"f() { cat; }; echo piped | f; f <<E\nheredoc\nE"
	.size	.L.str.113, 46

	.type	.L.str.114,@object              // @.str.114
.L.str.114:
	.asciz	"f() { echo $1; } > f; f z; cat f"
	.size	.L.str.114, 33

	.type	.L.str.115,@object              // @.str.115
.L.str.115:
	.asciz	"echo a >/dev/full; echo $?; echo > /dev/null; cat /dev/null; echo $?"
	.size	.L.str.115, 69

	.type	.L.str.116,@object              // @.str.116
.L.str.116:
	.asciz	"echo abc > f; exec < f; read x; echo $x; exec 2>&1; nope; echo $?"
	.size	.L.str.116, 66

	.type	.L.str.117,@object              // @.str.117
.L.str.117:
	.asciz	"exec echo gone; echo no"
	.size	.L.str.117, 24

	.type	.L.str.118,@object              // @.str.118
.L.str.118:
	.asciz	"exec nothing; echo no"
	.size	.L.str.118, 22

	.type	.L.str.119,@object              // @.str.119
.L.str.119:
	.asciz	"true; echo $?; x=$(echo a) true; echo $?; x=$(false) ; echo $?; x=1 y=$x; echo \"[$y]\""
	.size	.L.str.119, 86

	.type	.L.str.120,@object              // @.str.120
.L.str.120:
	.asciz	"echo \"${x:-$(echo cmd)}\" \"${x:-$((1+1))}\" ${x:-a b}; set -- ${x:-a b \"c d\"}; echo $#"
	.size	.L.str.120, 85

	.type	.L.str.121,@object              // @.str.121
.L.str.121:
	.asciz	"echo a|cat;echo b&&echo c||echo d;(echo e);{ echo f;}"
	.size	.L.str.121, 54

	.type	.L.str.122,@object              // @.str.122
.L.str.122:
	.asciz	"for i in; do echo no; done; echo $?; for i in a b\ndo echo $i\ndone"
	.size	.L.str.122, 66

	.type	.L.str.123,@object              // @.str.123
.L.str.123:
	.asciz	"if [ 1 = 1 ]\nthen\n  echo multi\nelse\n  echo no\nfi"
	.size	.L.str.123, 49

	.type	.L.str.124,@object              // @.str.124
.L.str.124:
	.asciz	"sh -c 'exit 200'; echo $?; sh -c 'exit 300'; echo $?; sh nofile; echo $?; sh -z; echo $?; echo 'echo from stdin $1' | sh -s arg"
	.size	.L.str.124, 128

	.type	.L.str.125,@object              // @.str.125
.L.str.125:
	.asciz	"set -C; echo a > f; echo b > f; echo $?; cat f; echo c >| f; cat f"
	.size	.L.str.125, 67

	.type	.L.str.126,@object              // @.str.126
.L.str.126:
	.asciz	"set -a; q=5; sh -c 'echo $q'; set +a; w=6; sh -c 'echo [$w]'"
	.size	.L.str.126, 61

	.type	.L.str.127,@object              // @.str.127
.L.str.127:
	.asciz	"x=5; [ \"$x\" -gt 3 ] && echo big; [ -z \"$nothing\" ] && echo empty; test -n \"$x\" -a \"$x\" != 6 && echo both"
	.size	.L.str.127, 105

	.type	.L.str.128,@object              // @.str.128
.L.str.128:
	.asciz	"command nothing; echo $?; command exit 3; echo no"
	.size	.L.str.128, 50

	.type	.L.str.129,@object              // @.str.129
.L.str.129:
	.asciz	"hash; wait; echo $?; times | wc -l; ulimit -c 0; echo $?"
	.size	.L.str.129, 57

	.type	.L.str.130,@object              // @.str.130
.L.str.130:
	.asciz	"cat - < /dev/null; echo hi | cat - ; echo x > a; echo y | cat a - a"
	.size	.L.str.130, 68

	.type	.L.str.131,@object              // @.str.131
.L.str.131:
	.asciz	"a=1; a=2 b=$a sh -c 'echo $a $b'; echo $a; a=3 :; echo $a; a=4 true; echo $a; a=5 eval 'echo $a'; echo $a"
	.size	.L.str.131, 106

	.type	.L.str.132,@object              // @.str.132
.L.str.132:
	.asciz	"echo \"$(cat <<E\nin subst $((2*3))\nE\n)\""
	.size	.L.str.132, 39

	.type	.L.str.133,@object              // @.str.133
.L.str.133:
	.asciz	"x=$(cat <<'E'\nraw $x ' \"\nE\n); echo \"$x\""
	.size	.L.str.133, 40

	.type	.L.str.134,@object              // @.str.134
.L.str.134:
	.asciz	"alias ll='echo aliased'; ll a"
	.size	.L.str.134, 30

	.type	.L.str.135,@object              // @.str.135
.L.str.135:
	.asciz	"f() { return; }; false; f; echo $?; f() { false; return; }; f; echo $?; f() { :; }; false; f; echo $?"
	.size	.L.str.135, 102

	.type	.L.str.136,@object              // @.str.136
.L.str.136:
	.asciz	"printf '%s\\n' \"$(printf 'a\\n\\n')\" x; printf %s\\\\n 'a b'; printf '%*d|\\n' 5 3; printf '%-+5d|% d|%#x\\n' 3 4 255"
	.size	.L.str.136, 111

	.type	.L.str.137,@object              // @.str.137
.L.str.137:
	.asciz	"echo $(( 2147483647 + 1 )) $(( 4294967296 * 4 )) $((9007199254740991))"
	.size	.L.str.137, 71

	.type	.L.str.138,@object              // @.str.138
.L.str.138:
	.asciz	"ls /nothing/x >f 2>&1; cat f; echo a 1>&2 2>/dev/null; echo b 2>&1 >/dev/null; ( echo c >&2 ) 2>&1 | cat"
	.size	.L.str.138, 105

	.type	.L.str.139,@object              // @.str.139
.L.str.139:
	.asciz	"trap 'echo caught; x=1' TERM\nkill -TERM $$\necho after $x\nkill -0 $$ && echo alive\nf() { trap 'echo int' INT; kill -INT $$; }; f\n(trap 'echo subexit' EXIT; exit 4); echo $?"
	.size	.L.str.139, 172

	.type	.L.str.140,@object              // @.str.140
.L.str.140:
	.asciz	"fact() { local n=$1; if [ $n -le 1 ]; then echo 1; else echo $((n * $(fact $((n-1))))); fi; }\nfact 10\ncount() { [ $1 -gt 0 ] && { echo -n \"$1 \"; count $(($1-1)); }; }\ncount 9; echo"
	.size	.L.str.140, 181

	.type	.L.str.141,@object              // @.str.141
.L.str.141:
	.asciz	"mkdir -p src/lib\nfor n in one two three; do echo \"$n file\" > src/$n.txt; done\nfor f in src/*.txt; do b=${f##*/}; mv \"$f\" \"src/lib/${b%.txt}.md\"; done\nls src src/lib\ncat src/lib/*.md | sort | while read name rest; do printf '%-6s|%s\\n' \"$name\" \"$rest\"; done\ntotal=0; for n in 1 2 3 4; do total=$((total + n)); done; echo \"total $total\"\nrm -rf src; ls | wc -l"
	.size	.L.str.141, 358

	.type	.L.str.142,@object              // @.str.142
.L.str.142:
	.asciz	"case $# in 0) echo none;; esac\ncase \"a b\" in a*b) echo q;; esac\ncase '[' in '[') echo b;; esac\ncase x in [a-w]) echo no;; [!a-w]) echo yes;; esac\ncase ] in []]) echo close;; esac\ncase - in [a-]) echo dash;; esac\ncase 5 in [[:digit:]]) echo digit;; esac\ncase A in [[:lower:]]) echo lower;; [[:upper:]]) echo upper;; esac\ncase 'a\\b' in a\\\\b) echo back;; esac\ncase '' in '') echo empty;; esac"
	.size	.L.str.142, 390

	.type	.L.str.143,@object              // @.str.143
.L.str.143:
	.asciz	"exec 5>&1 >file; echo in; exec >&5 5>&-; echo out; cat file\n{ echo 1; echo 2 >&2; } 2>&1 | sort -r\nf() { echo out; echo err >&2; }\nx=$(f 2>&1 >/dev/null); echo \"x=$x\"\ny=$(f 2>/dev/null); echo \"y=$y\"\nf 3>&1 1>&2 2>&3 | cat"
	.size	.L.str.143, 222

	.type	.L.str.144,@object              // @.str.144
.L.str.144:
	.asciz	"set -- 1 2 3 4 5 6 7 8 9 ten eleven\necho $10 ${10} ${11} $#; shift 9; echo $1 $@\nset -- \"$@\" more; echo $#; for x do echo -n \"<$x>\"; done; echo"
	.size	.L.str.144, 144

	.type	.L.str.145,@object              // @.str.145
.L.str.145:
	.asciz	"set -e\nf() { echo in f; return 1; }\nif f; then echo no; fi\nf || echo caught\nx=$(f) || echo sub\nwhile f; do :; done\necho still\nf && echo no\necho here\n{ f; echo unreachable; }"
	.size	.L.str.145, 174

	.type	.L.str.146,@object              // @.str.146
.L.str.146:
	.asciz	"echo \"a\nb\" 'c\nd'\nx=\"line1\nline2\"; echo $x; echo \"$x\"\necho \\\n continued\nif true\nthen echo t # comment with 'quote\nfi\necho \"back\\\\slash\" \"do\\$llar\" \"q\\\"q\" \"t\\`t\" \"o\\ther\"\necho 'it'\"'\"'s'"
	.size	.L.str.146, 185

	.type	.L.str.147,@object              // @.str.147
.L.str.147:
	.asciz	"until read x; do echo never; done <<X\nv\nX\necho $x\nwhile read -r a b; do echo \"$b:$a\"; done <<X | sort\n1 z\n2 y\nX\ncat <<X && echo after\nbody\nX\nf() { cat <<X\nin $1\nX\n}\nf arg"
	.size	.L.str.147, 171

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
