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
	.file	"tools.c"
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
	cmp	r4, #23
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
	.ascii	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\012"
	.ascii	"grep -no -- '*a' in; echo $?\012grep -no -- 'a**' i"
	.ascii	"n; echo $?\012grep -no -- '\\(*a\\)' in; echo $?\012"
	.ascii	"grep -no -- '^*a' in; echo $?\012grep -no -- 'a\\{1"
	.ascii	"' in; echo $?\012grep -no -- 'a\\{2,1\\}' in; echo "
	.ascii	"$?\012grep -no -- 'a\\{,2\\}' in; echo $?\012grep -"
	.ascii	"no -- 'a\\{99999\\}' in; echo $?\012grep -no -- '\\"
	.ascii	"(a' in; echo $?\012grep -no -- 'a\\)' in; echo $?\012"
	.ascii	"grep -no -- '[a' in; echo $?\012grep -no -- '[[:foo"
	.ascii	":]]' in; echo $?\012grep -no -- '[z-a]' in; echo $?"
	.ascii	"\012grep -no -- '\\1' in; echo $?\012grep -no -- '\\"
	.ascii	"(a\\)\\1' in; echo $?\012grep -no -- 'a\\' in; echo"
	.ascii	" $?\012grep -no -- 'a\\|b' in; echo $?\012grep -no "
	.ascii	"-- '[[.a.]]' in; echo $?\012grep -no -- 'a^b$c' in;"
	.ascii	" echo $?\012grep -no -- '\\(^a\\)' in; echo $?\012g"
	.ascii	"rep -no -- '[]a]' in; echo $?\012grep -no -- '[^]a]"
	.ascii	"' in; echo $?\012grep -no -- '\\w' in; echo $?\012g"
	.ascii	"rep -no -- '\\W' in; echo $?\012grep -no -- '\\<a' "
	.ascii	"in; echo $?\012grep -no -- 'b\\>' in; echo $?\012gr"
	.ascii	"ep -no -- '\\bb' in; echo $?\012grep -no -- '\\Bb' "
	.ascii	"in; echo $?\012grep -no -- '^$' in; echo $?\012grep"
	.ascii	" -no -- '$c' in; echo $?\012grep -no -- '[[:alpha:]"
	.ascii	"]\\+' in; echo $?\012grep -no -- '[a\\]' in; echo $"
	.ascii	"?\012grep -no -- '\\*' in; echo $?\000"
	.align	2
.LC13:
	.ascii	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\012"
	.ascii	"grep -Eno -- 'a{1' in; echo $?\012grep -Eno -- 'a{2"
	.ascii	",1}' in; echo $?\012grep -Eno -- '(|a)b' in; echo $"
	.ascii	"?\012grep -Eno -- '(a|ab)(c|bcd)?' in; echo $?\012g"
	.ascii	"rep -Eno -- '(a+)\\1' in; echo $?\012grep -Eno -- '"
	.ascii	"^(a|b)+$' in; echo $?\012grep -Eno -- 'd\\{1\\}' in"
	.ascii	"; echo $?\012grep -Eno -- 'a?b' in; echo $?\012grep"
	.ascii	" -Eno -- '[ab]{2}' in; echo $?\012grep -Eno -- 'a++"
	.ascii	"' in; echo $?\012grep -Eno -- '((a)' in; echo $?\012"
	.ascii	"grep -Eno -- '.*' in; echo $?\000"
	.align	2
.LC14:
	.ascii	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\012"
	.ascii	"sed -E 's/a{1/<&>/g' in\012sed -E 's/a{2,1}/<&>/g' "
	.ascii	"in\012sed -E 's/(|a)b/<&>/g' in\012sed -E 's/(a|ab)"
	.ascii	"(c|bcd)?/<&>/g' in\012sed -E 's/(a+)\\1/<&>/g' in\012"
	.ascii	"sed -E 's/^(a|b)+$/<&>/g' in\012sed -E 's/d\\{1\\}/"
	.ascii	"<&>/g' in\012sed -E 's/a?b/<&>/g' in\012sed -E 's/["
	.ascii	"ab]{2}/<&>/g' in\012sed -E 's/a++/<&>/g' in\012sed "
	.ascii	"-E 's/((a)/<&>/g' in\012sed -E 's/.*/<&>/g' in\000"
	.align	2
.LC15:
	.ascii	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\012"
	.ascii	"sed 's/a/b' in; echo $?\012sed 's/a/b/k' in; echo $"
	.ascii	"?\012sed 'k' in; echo $?\012sed 's/\\(a/b/' in; ech"
	.ascii	"o $?\012sed 's/a/\\1/' in; echo $?\012sed 'y/ab/c/'"
	.ascii	" in; echo $?\012sed '1,2' in; echo $?\012sed '3q5x'"
	.ascii	" in; echo $?\012sed 'p;}' in; echo $?\012sed '{p' i"
	.ascii	"n; echo $?\012sed 'a' in; echo $?\012sed ':' in; ec"
	.ascii	"ho $?\012sed 'b foo' in; echo $?\012sed 's/a/b/0' i"
	.ascii	"n; echo $?\012sed 's/a/b/gg' in; echo $?\012sed '/a"
	.ascii	"' in; echo $?\012sed '1!!p' in; echo $?\012sed '0p'"
	.ascii	" in; echo $?\012sed '//p' in; echo $?\012sed '1,2q'"
	.ascii	" in; echo $?\000"
	.align	2
.LC16:
	.ascii	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\012"
	.ascii	"sed '1d' in; echo $?\012sed '$d' in; echo $?\012sed"
	.ascii	" '/a/!d' in; echo $?\012sed '0,/a/d' in; echo $?\012"
	.ascii	"sed '/ab/,/c/p' in; echo $?\012sed '2,+1d' in; echo"
	.ascii	" $?\012sed '1~2d' in; echo $?\012sed '2,~3d' in; ec"
	.ascii	"ho $?\012sed '1!G;h;$!d' in; echo $?\012sed 'n;d' i"
	.ascii	"n; echo $?\012sed '$!N;P;D' in; echo $?\012sed ':a;"
	.ascii	"N;$!ba;s/\\n/ /g' in; echo $?\000"
	.align	2
.LC17:
	.ascii	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\012"
	.ascii	"sed 'x;p;x' in; echo $?\012sed 's/a/X/2g' in; echo "
	.ascii	"$?\012sed 's/a*/X/g' in; echo $?\012sed 's/b*/-/2' "
	.ascii	"in; echo $?\012sed 's/\\(.\\)\\(.*\\)/\\2\\1/' in; "
	.ascii	"echo $?\012sed 's/\\w\\+/\\u&/g' in; echo $?\012sed"
	.ascii	" 's/.*/\\U&\\E!/' in; echo $?\012sed 's,a\\,b,x,' i"
	.ascii	"n; echo $?\012sed 'l' in; echo $?\012sed 'l 5' in; "
	.ascii	"echo $?\012sed 'a foo' in; echo $?\012sed 'i\\\012f"
	.ascii	"oo' in; echo $?\000"
	.align	2
.LC18:
	.ascii	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\012"
	.ascii	"sed '2,3c\\\012z' in; echo $?\012sed 'a hello\\twor"
	.ascii	"ld' in; echo $?\012sed 'y/abc/xyz/' in; echo $?\012"
	.ascii	"sed '2q3' in; echo $?\012sed '2Q' in; echo $?\012se"
	.ascii	"d 'R in' in; echo $?\012sed 's/a/b/w out' in; echo "
	.ascii	"$?\012sed '/b/{s//X/;p}' in; echo $?\012sed '2{p;q}"
	.ascii	"' in; echo $?\012sed 's/a/\\\012/' in; echo $?\012s"
	.ascii	"ed 's/x/y/;ta;s/^/n/;:a' in; echo $?\012sed 'N;N;s/"
	.ascii	"\\n/+/g' in; echo $?\000"
	.align	2
.LC19:
	.ascii	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\012"
	.ascii	"sed '$!{h;d};H;x' in; echo $?\012sed 's/[/*]/s/' in"
	.ascii	"; echo $?\012sed 's/\\x61/Q/' in; echo $?\012sed 's"
	.ascii	"/a/\\&/' in; echo $?\012sed '\\,a,d' in; echo $?\012"
	.ascii	"sed '/A/Id' in; echo $?\012sed 'N;s/^a/X/Mg' in; ec"
	.ascii	"ho $?\012sed 'N;s/$/X/Mg' in; echo $?\012sed '=' in"
	.ascii	"; echo $?\012sed 'N;N;2,4p' in; echo $?\012sed 'e e"
	.ascii	"cho hi' in; echo $?\012sed 's/.*/echo \"&\"/e' in; "
	.ascii	"echo $?\000"
	.align	2
.LC20:
	.ascii	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\012"
	.ascii	"sed -e 'a\\' -e 'x' in\012echo 'p;k' > s; sed -f s "
	.ascii	"in; printf 'p\\nk\\n' > s; sed -f s in\012sed -i.ba"
	.ascii	"k s/a/b/g in; cat in in.bak; ls\012sed -n -i p in; "
	.ascii	"cat in\012cp in b; sed -s '$d' in b; sed -s -n '$='"
	.ascii	" in b; sed -n '$=' in b\012sed p nofile in; echo $?"
	.ascii	"\012printf 'a\\nb' | sed p; echo; printf 'a' | sed "
	.ascii	"'a x'; printf 'a' | sed G; printf 'a\\nb' > x; prin"
	.ascii	"tf 'c\\n' > y; sed '' x y\012printf 'a\\0b\\0' | se"
	.ascii	"d -z s/^/x/ | tr '\\0' ,\012sed -n --expression=p i"
	.ascii	"n; sed 2>/dev/null; echo $?; sed -k p 2>/dev/null; "
	.ascii	"echo $?\000"
	.align	2
.LC21:
	.ascii	"echo 1234567 | sed -e ':a' -e 's/\\(.*[0-9]\\)\\([0"
	.ascii	"-9]\\{3\\}\\)/\\1,\\2/;ta'\012echo '  x y  ' | sed "
	.ascii	"'s/^[ \\t]*//;s/[ \\t]*$//'\012seq 10 | sed -e :a -"
	.ascii	"e '$q;N;4,$D;ba'\012seq 20 | sed -n '5,10{/7/,/9/p}"
	.ascii	"'\012echo hello | sed 's/l/L/3;s/\\(h\\)\\(e\\)/\\2"
	.ascii	"\\1/'\012yes | sed 2q\000"
	.align	2
.LC22:
	.ascii	"printf 'aa*a\\nab\\n^*a\\na^b$c\\nd{1}\\n' > in\012"
	.ascii	"grep -c a in; grep -vc a in; grep -l a in in; grep "
	.ascii	"-L a in; echo $?; grep -q zz in; echo $?\012cp in b"
	.ascii	"; grep a in b; grep -h a in b; grep -H a in; grep -"
	.ascii	"c a in b\012grep -m 2 -n a in; grep -x ab in; grep "
	.ascii	"-F 'a*' in; grep -i AB in; grep -e ab -e d in; grep"
	.ascii	" 'ab\012d' in; printf 'ab\\nd\\n' > p; grep -f p in"
	.ascii	"\012grep -b a in; grep -ob a in; grep -v a in; grep"
	.ascii	" -vo a in; grep -- -x in; echo $?\012mkdir d; cp in"
	.ascii	" d/x; grep -r ab d; grep ab d; echo $?; grep -s ab "
	.ascii	"d nofile; echo $?; grep ab nofile; echo $?\012print"
	.ascii	"f 'a\\0b\\nc\\n' | grep a; printf 'a\\0b\\n' | grep"
	.ascii	" -c a; printf 'no end' | grep n\012grep; echo $?; g"
	.ascii	"rep -e; echo $?; grep -k a; echo $?; grep -m x a in"
	.ascii	"; echo $?; grep -A x a in; echo $?\000"
	.align	2
.LC23:
	.ascii	"seq 30 | grep -A1 5\012seq 30 | grep -1 -n 5\012seq"
	.ascii	" 30 | grep -m1 -A3 5\012seq 30 | grep -A1 -o 5\012e"
	.ascii	"cho 'foo bar foobar' | grep -ow foo\012echo 'foobar"
	.ascii	" foo_' | grep -w foo; echo $?\012echo aab | grep -o"
	.ascii	"w 'a*'\012yes | grep -q y; echo $?\012yes | grep -m"
	.ascii	"1 y\000"
	.align	2
.LC24:
	.ascii	"echo aabbc | tr a; echo $?\012echo aabbc | tr -d; e"
	.ascii	"cho $?\012echo aabbc | tr -d a b; echo $?\012echo a"
	.ascii	"abbc | tr ; echo $?\012echo aabbc | tr a b c; echo "
	.ascii	"$?\012echo aabbc | tr z-a b; echo $?\012echo aabbc "
	.ascii	"| tr a ''; echo $?\012echo aabbc | tr -k; echo $?\012"
	.ascii	"echo aabbc | tr '[=a=]' x; echo $?\012echo aabbc | "
	.ascii	"tr ab '[x*]'; echo $?\012echo aabbc | tr abc '[x*2]"
	.ascii	"y'; echo $?\012echo aabbc | tr a-b A-B; echo $?\012"
	.ascii	"echo aabbc | tr '[:lower:]' '[:upper:]'; echo $?\012"
	.ascii	"echo aabbc | tr -d a; echo $?\012echo aabbc | tr -s"
	.ascii	" a; echo $?\012echo aabbc | tr -s ab x; echo $?\012"
	.ascii	"echo aabbc | tr -cd a; echo $?\012echo aabbc | tr -"
	.ascii	"cs a '\\n'; echo $?\012echo aabbc | tr -ds a b; ech"
	.ascii	"o $?\012echo aabbc | tr -t ab x; echo $?\012echo aa"
	.ascii	"bbc | tr 'a\\142' xy; echo $?\012echo aabbc | tr a "
	.ascii	"'\\n'; echo $?\012echo aabbc | tr 'a-' xy; echo $?\012"
	.ascii	"echo aabbc | tr '[:foo:]' a; echo $?\012echo aabbc "
	.ascii	"| tr ab '[:upper:]'; echo $?\012echo aabbc | tr '[:"
	.ascii	"upper:]' '[:digit:]'; echo $?\012echo aabbc | tr '["
	.ascii	":alpha:]' x; echo $?\012echo aabbc | tr -c '[:alpha"
	.ascii	":]' xy; echo $?\000"
	.align	2
.LC25:
	.ascii	"echo $((9223372036854775807+1)) $((9223372036854775"
	.ascii	"808)) $((99999999999999999999)) $((0xffffffffffffff"
	.ascii	"ff)); x=9223372036854775807; echo $((x-1)) $((x*x))"
	.ascii	" $((x/-3)) $((-x%10)) $((x>>40)) $((x&-256)) $((x^5"
	.ascii	")) $((~x))\012echo $((1<<63)) $((1<<64)) $((-8>>1))"
	.ascii	" $((-1>>63)) $((3037000500*3037000500)) $((-7/2)) $"
	.ascii	"((x>-x)) $((x<-x)) $((0777777777777777777777))\012["
	.ascii	" 9223372036854775807 -gt 9223372036854775806 ]; ech"
	.ascii	"o $?; [ 9223372036854775808 -gt 1 ]; echo $?; [ 0x1"
	.ascii	"0 -eq 16 ]; echo $?; [ 010 -eq 10 ]; echo $?\012pri"
	.ascii	"ntf \"%d %u %x %X %o %i\\n\" 9223372036854775807 -1"
	.ascii	" -1 255 -8 0x7fffffffffffffff; printf \"%d\\n\" 922"
	.ascii	"3372036854775808; echo $?\012printf \"[%+d][% d][%0"
	.ascii	"5d][%-5d][%.3d][%8.3d][%#x][%#o][%08.3d][%.0d]\\n\""
	.ascii	" 5 5 -42 42 7 -7 255 8 7 0\012x=9223372036854775808"
	.ascii	"; echo $((x)); echo no\000"
	.align	2
.LC26:
	.ascii	"trap \"echo got\" USR1; (sleep 0.1; kill -USR1 $$; "
	.ascii	"sleep 0.2) & wait $!; echo $?; wait; echo $?\012(sl"
	.ascii	"eep 0.1; kill -USR1 $$) & sleep 0.3; echo $?\012tra"
	.ascii	"p \"x=1\" USR1; (sleep 0.1; kill -USR1 $$) & while "
	.ascii	"[ -z \"$x\" ]; do :; done; echo out\012trap \"echo "
	.ascii	"a\" USR1; trap \"echo b\" USR2; kill -USR2 $$; kill"
	.ascii	" -USR1 $$; echo $(kill -USR2 $$; echo in)\012f() { "
	.ascii	"kill -USR1 $$; echo in; return 3; }; f; echo $?\012"
	.ascii	"trap \"return 5\" USR1; f; echo $?\012trap \"echo c"
	.ascii	"hild\" CHLD; /bin/true; echo x; trap - CHLD\012trap"
	.ascii	" \"echo end; exit 7\" TERM; (sleep 0.1; kill $$) & "
	.ascii	"sleep 0.3; echo no\000"
	.align	2
.LC27:
	.ascii	"trap \"\" TERM; (kill $$); sh -c 'kill $$; echo ali"
	.ascii	"ve'; trap - TERM; echo ok\012sh -c 'trap \"echo t; "
	.ascii	"exit 3\" TERM; sleep 0.3; echo late' & sleep 0.1; k"
	.ascii	"ill $!; wait $!; echo $?\012sleep 5 & kill $!; wait"
	.ascii	" $!; echo $?\012(kill $$; sleep 1); echo no\000"
	.align	2
.LC28:
	.ascii	"export LC_ALL=C.UTF-8\012printf '%s\\n' 'abc' | gre"
	.ascii	"p -oP 'a|ab|abc'; echo $?\012printf '%s\\n' 'xabcab"
	.ascii	"' | grep -oP 'a|ab|abc'; echo $?\012printf '%s\\n' "
	.ascii	"'abcd' | grep -oP '(a|ab)(c|bcd)(d*)'; echo $?\012p"
	.ascii	"rintf '%s\\n' 'aabbc' | grep -oP 'a+?b*?c'; echo $?"
	.ascii	"\012printf '%s\\n' '<a><b>' | grep -oP '<.+?>'; ech"
	.ascii	"o $?\012printf '%s\\n' 'aaab' | grep -oP 'a++b'; ec"
	.ascii	"ho $?\012printf '%s\\n' 'aaa' | grep -oP 'a++b'; ec"
	.ascii	"ho $?\012printf '%s\\n' 'aaab' | grep -oP '(?>a+)ab"
	.ascii	"'; echo $?\012printf '%s\\n' '12345' | grep -oP '\\"
	.ascii	"d{2,4}?'; echo $?\012printf '%s\\n' 'foobar xbar' |"
	.ascii	" grep -oP '(?<=foo)bar'; echo $?\012printf '%s\\n' "
	.ascii	"'foobar xbar' | grep -oP '(?<!foo)bar'; echo $?\012"
	.ascii	"printf '%s\\n' 'foobar foox' | grep -oP 'foo(?=bar)"
	.ascii	"'; echo $?\012printf '%s\\n' 'foobar foox' | grep -"
	.ascii	"oP 'foo(?!bar)'; echo $?\012printf '%s\\n' 'ax bcx "
	.ascii	"cx' | grep -oP '(?<=a|bc)x'; echo $?\012printf '%s\\"
	.ascii	"n' 'ax' | grep -oP '(?<=a+)x'; echo $?\012printf '%"
	.ascii	"s\\n' 'foo afoo foo_ foo' | grep -oP '\\bfoo\\b'; e"
	.ascii	"cho $?\012printf '%s\\n' 'foo o' | grep -oP '\\Bo';"
	.ascii	" echo $?\012printf '%s\\n' 'hello book' | grep -oP "
	.ascii	"'(\\w)\\1'; echo $?\012printf '%s\\n' 'aabbc' | gre"
	.ascii	"p -oP '(?<x>.)\\k<x>'; echo $?\012printf '%s\\n' 'a"
	.ascii	"aabbb' | grep -oP '(?'\\''x'\\''.)\\k'\\''x'\\''\\k"
	.ascii	"{x}'; echo $?\012printf '%s\\n' 'aa' | grep -oP '(?"
	.ascii	"P<y>a)(?P=y)'; echo $?\012printf '%s\\n' 'aaaa' | g"
	.ascii	"rep -oP '(a)\\g1\\g{1}\\g{-1}'; echo $?\012printf '"
	.ascii	"%s\\n' 'say hello HELLO' | grep -oP '(?i)HeLLo'; ec"
	.ascii	"ho $?\012printf '%s\\n' 'aBc abC abc' | grep -oP 'a"
	.ascii	"(?i)b(?-i)c'; echo $?\012printf '%s\\n' 'aBc aBC' |"
	.ascii	" grep -oP 'a(?i:b)c'; echo $?\012printf '%s\\n' 'Ac"
	.ascii	" Bc BC' | grep -oP '(?i:a|b)c'; echo $?\012printf '"
	.ascii	"%s\\n' 'f(a(b)c)(d' | grep -oP '\\((?:[^()]++|(?R))"
	.ascii	"*\\)'; echo $?\012printf '%s\\n' '(((' | grep -oP '"
	.ascii	"\\((?:[^()]++|(?R))*\\)'; echo $?\012printf '%s\\n'"
	.ascii	" '(a(b)(c))' | grep -oP '^(?<p>\\((?:[^()]|(?&p))*\\"
	.ascii	"))$'; echo $?\012printf '%s\\n' '(a' | grep -oP '^("
	.ascii	"?<p>\\((?:[^()]|(?&p))*\\))$'; echo $?\012printf '%"
	.ascii	"s\\n' 'racecar abba xyz' | grep -oP '(\\w)(?:(?R)|\\"
	.ascii	"w?)\\1'; echo $?\012printf '%s\\n' 'aba' | grep -oP"
	.ascii	" '(?1)(a|b)(?1)'; echo $?\012printf '%s\\n' '12-345"
	.ascii	"' | grep -oP '(?(DEFINE)(?<n>\\d+))(?&n)-(?P>n)'; e"
	.ascii	"cho $?\012printf '"
	.ascii	"%s\\n' 'ab c b' | grep -oP '(a)?(?(1)b|c)'; echo $?"
	.ascii	"\012printf '%s\\n' '\"abc\" def \"gh' | grep -oP '("
	.ascii	"?<q>\")?\\w+(?(q)\")'; echo $?\012printf '%s\\n' 'a"
	.ascii	"b cd ad' | grep -oP '(?(?=a)ab|cd)'; echo $?\012pri"
	.ascii	"ntf '%s\\n' 'ab cd ad' | grep -oP '(?(?!a)cd|ab)'; "
	.ascii	"echo $?\012printf '%s\\n' 'foobar' | grep -oP 'foo\\"
	.ascii	"Kbar'; echo $?\012printf '%s\\n' 'abc' | grep -oP '"
	.ascii	"a\\Kb|c'; echo $?\012printf '%s\\n' 'aa' | grep -oP"
	.ascii	" '\\Aa'; echo $?\012printf '%s\\n' 'aa' | grep -oP "
	.ascii	"'a\\z'; echo $?\012printf '%s\\n' 'aa' | grep -oP '"
	.ascii	"a\\Z'; echo $?\012printf '%s\\n' 'aaba' | grep -oP "
	.ascii	"'\\Ga'; echo $?\012printf '%s\\n' 'a.bbb axb' | gre"
	.ascii	"p -oP '\\Qa.b\\E+'; echo $?\012printf '%s\\n' '[x]'"
	.ascii	" | grep -oP '\\Q[x]\\E'; echo $?\012printf '%s\\n' "
	.ascii	"'a]b' | grep -oP '[\\Qa]\\E]+'; echo $?\012printf '"
	.ascii	"%s\\n' 'ABCD' | grep -oP '\\x41\\x{42}\\o{103}\\104"
	.ascii	"'; echo $?\012printf '%s\\n' 'a\011b\001' | grep -o"
	.ascii	"P '\\cA|\\t|\\e'; echo $?\012printf '%s\\n' 'ab1 c'"
	.ascii	" | grep -oP '[[:alpha:]]+[^[:space:]]'; echo $?\012"
	.ascii	"printf '%s\\n' '1-x2 a' | grep -oP '[\\d\\-x]+'; ec"
	.ascii	"ho $?\012printf '%s\\n' 'a]b' | grep -oP '[a\\]b]+'"
	.ascii	"; echo $?\012printf '%s\\n' ']a' | grep -oP '[]a]+'"
	.ascii	"; echo $?\012printf '%s\\n' ']ab' | grep -oP '[^]a]"
	.ascii	"+'; echo $?\012printf '%s\\n' 'me@x.org, you@y-z.ne"
	.ascii	"t' | grep -oP '[\\w.-]+@[\\w.-]+'; echo $?\012print"
	.ascii	"f '%s\\n' 'a  b c' | grep -oP '\\h+\\H\\s\\S'; echo"
	.ascii	" $?\012printf '%s\\n' 'abc' | grep -oP '\\N+'; echo"
	.ascii	" $?\012printf '%s\\n' 'a\015b' | grep -oP '\\R'; ec"
	.ascii	"ho $?\000"
	.align	2
.LC29:
	.ascii	"export LC_ALL=C.UTF-8\012printf '%s\\n' 'a' | grep "
	.ascii	"-oP '(*SKIP)a'; echo $?\012printf '%s\\n' 'abac' | "
	.ascii	"grep -oP 'a(*SKIP)(*FAIL)|\\w'; echo $?\012printf '"
	.ascii	"%s\\n' 'a \"b c\" d' | grep -oP '\"[^\"]*\"(*SKIP)("
	.ascii	"*F)|\\w+'; echo $?\012printf '%s\\n' 'aac aab' | gr"
	.ascii	"ep -oP 'a+(*COMMIT)b'; echo $?\012printf '%s\\n' 'a"
	.ascii	"c' | grep -oP 'a(*THEN)b|ac'; echo $?\012printf '%s"
	.ascii	"\\n' 'ab a' | grep -oP '(a(*ACCEPT)b)c'; echo $?\012"
	.ascii	"printf '%s\\n' 'ab' | grep -oP '(?x) a b # c'; echo"
	.ascii	" $?\012printf '%s\\n' 'a b ' | grep -oP '(?x)a\\ b "
	.ascii	"[ ]'; echo $?\012printf '%s\\n' 'aa bb ab' | grep -"
	.ascii	"oP '(?|(a)|(b))\\1'; echo $?\012printf '%s\\n' 'a' "
	.ascii	"| grep -oP '(?#hi)a'; echo $?\012printf '%s\\n' 'ab"
	.ascii	"ac' | grep -oP '(?:a|b)+?c'; echo $?\012printf '%s\\"
	.ascii	"n' 'aaab' | grep -oP '(a*)*b'; echo $?\012printf '%"
	.ascii	"s\\n' 'aaac' | grep -oP '(a*)*b'; echo $?\012printf"
	.ascii	" '%s\\n' 'aab' | grep -oP '(a*)+'; echo $?\012print"
	.ascii	"f '%s\\n' 'a' | grep -oP '(?:)*a'; echo $?\012print"
	.ascii	"f '%s\\n' 'abc' | grep -oP '(a|b)*?c'; echo $?\012p"
	.ascii	"rintf '%s\\n' 'axxb' | grep -oP 'x*'; echo $?\012pr"
	.ascii	"intf '%s\\n' 'a' | grep -oP '^'; echo $?\012printf "
	.ascii	"'%s\\n' 'a' | grep -oP '$'; echo $?\012printf '%s\\"
	.ascii	"n' 'abc:' | grep -oP '(?=(\\w+))\\1:'; echo $?\012p"
	.ascii	"rintf '%s\\n' 'a' | grep -oP '(?!)'; echo $?\012pri"
	.ascii	"ntf '%s\\n' 'a' | grep -oP '(?=)a'; echo $?\012prin"
	.ascii	"tf '%s\\n' 'abcdefg' | grep -oP '.{3}'; echo $?\012"
	.ascii	"printf '%s\\n' 'aaa a{,3}' | grep -oP 'a{,3}'; echo"
	.ascii	" $?\012printf '%s\\n' 'aaaaa' | grep -oP 'a{2}{2}';"
	.ascii	" echo $?\012printf '%s\\n' 'a{x}' | grep -oP 'a{x}'"
	.ascii	"; echo $?\012printf '%s\\n' 'a{2' | grep -oP 'a{2';"
	.ascii	" echo $?\012printf '%s\\n' 'Hello World' | grep -oP"
	.ascii	" '\\p{Lu}\\p{Ll}+'; echo $?\012printf '%s\\n' 'abc1"
	.ascii	"' | grep -oP '\\p{L}+'; echo $?\012printf '%s\\n' '"
	.ascii	"a12' | grep -oP '\\pN+'; echo $?\012printf '%s\\n' "
	.ascii	"'ab12c' | grep -oP '\\P{L}+'; echo $?\012printf '%s"
	.ascii	"\\n' 'a1' | grep -oP '\\p{^L}'; echo $?\012printf '"
	.ascii	"%s\\n' 'abc \316\261\316\262\316\263' | grep -oP '\\"
	.ascii	"p{Greek}+'; echo $?\012printf '%s\\n' 'x \346\274\242"
	.ascii	"\345\255\227 y' | grep -oP '\\p{Han}+'; echo $?\012"
	.ascii	"printf '%s\\n' 'a\320\266' | grep -oP '\\p{Cyrillic"
	.ascii	"}'; echo $?\012printf '%s\\n' '\303\251\303\251a' |"
	.ascii	" grep -oP '\303\251+'; echo $?\012printf '%s\\n' '\303"
	.ascii	"\251\346\274\242a' | grep -oP '.'; echo $?\012print"
	.ascii	"f '%s\\n' 'na\303\257ve caf\303\251' | grep -oP '\\"
	.ascii	"w+'; ech"
	.ascii	"o $?\012printf '%s\\n' '\303\251' | grep -oP '(?i)\303"
	.ascii	"\211'; echo $?\012printf '%s\\n' '\320\237\320\240\320"
	.ascii	"\230\320\222\320\225\320\242' | grep -oP '(?i)\320\277"
	.ascii	"\321\200\320\270\320\262\320\265\321\202'; echo $?\012"
	.ascii	"printf '%s\\n' 'a\303\251\303\274z' | grep -oP '[\303"
	.ascii	"\251-\303\274]+'; echo $?\012printf '%s\\n' '\303\251"
	.ascii	"a' | grep -oP '(?<=\303\251)a'; echo $?\012printf '"
	.ascii	"%s\\n' '\303\251a' | grep -oP '\\X'; echo $?\012pri"
	.ascii	"ntf '%s\\n' 'a.,!\342\200\224b' | grep -oP '\\p{P}+"
	.ascii	"'; echo $?\012printf '%s\\n' 'a$' | grep -oP '\\p{S"
	.ascii	"c}'; echo $?\012printf '%s\\n' 'a b' | grep -oP '\\"
	.ascii	"p{Z}'; echo $?\012printf '%s\\n' '\303\251 a' | gre"
	.ascii	"p -oP '\\b\303\251'; echo $?\012printf '%s\\n' '\331"
	.ascii	"\24312' | grep -oP '\\d+'; echo $?\012printf '%s\\n"
	.ascii	"' '\303\211A' | grep -oP '[[:upper:]]+'; echo $?\012"
	.ascii	"printf '%s\\n' 'a' | grep -oP '\\p{Foo}'; echo $?\012"
	.ascii	"printf '%s\\n' 'a' | grep -oP '\\p'; echo $?\012pri"
	.ascii	"ntf '%s\\n' 'a' | grep -oP '('; echo $?\012printf '"
	.ascii	"%s\\n' 'a' | grep -oP 'a)'; echo $?\012printf '%s\\"
	.ascii	"n' 'a' | grep -oP '[a'; echo $?\012printf '%s\\n' '"
	.ascii	"a' | grep -oP '*a'; echo $?\012printf '%s\\n' 'a' |"
	.ascii	" grep -oP 'a**'; echo $?\012printf '%s\\n' 'a' | gr"
	.ascii	"ep -oP '(?<a>x)(?<a>y)'; echo $?\000"
	.align	2
.LC30:
	.ascii	"export LC_ALL=C.UTF-8\012printf '%s\\n' 'a' | grep "
	.ascii	"-oP '\\1'; echo $?\012printf '%s\\n' 'a' | grep -oP"
	.ascii	" '(?z)'; echo $?\012printf '%s\\n' 'a' | grep -oP '"
	.ascii	"\\'; echo $?\012printf '%s\\n' 'a' | grep -oP '(?P<"
	.ascii	"1>a)'; echo $?\012printf '%s\\n' 'a' | grep -oP 'a{"
	.ascii	"3,1}'; echo $?\012printf '%s\\n' 'a' | grep -oP '[b"
	.ascii	"-a]'; echo $?\012printf '%s\\n' 'a' | grep -oP '(?1"
	.ascii	")'; echo $?\012printf '%s\\n' 'a' | grep -oP '(?&x)"
	.ascii	"'; echo $?\012printf '%s\\n' 'a' | grep -oP '\\k<z>"
	.ascii	"'; echo $?\012printf '%s\\n' 'a' | grep -oP '\\i'; "
	.ascii	"echo $?\012printf '%s\\n' 'a' | grep -oP '[[:foo:]]"
	.ascii	"'; echo $?\012printf '%s\\n' 'a' | grep -oP '(?<=a*"
	.ascii	")b'; echo $?\012printf '%s\\n' 'a' | grep -oP '(*FO"
	.ascii	"O)'; echo $?\012printf '%s\\n' 'a' | grep -oP '(?<n"
	.ascii	"'; echo $?\012printf '%s\\n' 'a' | grep -oP 'a{9999"
	.ascii	"9}'; echo $?\012printf '%s\\n' 'a' | grep -oP '\\x{"
	.ascii	"110000}'; echo $?\012printf '%s\\n' 'a' | grep -oP "
	.ascii	"'\\g'; echo $?\012printf '%s\\n' 'a' | grep -oP '\\"
	.ascii	"c'; echo $?\012printf '%s\\n' 'foobar foo' | grep -"
	.ascii	"oP -w 'foo|foobar'; echo $?\012printf '%s\\n' 'FOO'"
	.ascii	" | grep -oP -w 'foo|foobar'; echo $?\012printf '%s\\"
	.ascii	"n' 'foo o' | grep -oP -w 'o+'; echo $?\012printf '%"
	.ascii	"s\\n' 'a b' | grep -oP -w '^a|b$'; echo $?\012print"
	.ascii	"f '%s\\n' 'foobar foo' | grep -oP -x 'foo|foobar'; "
	.ascii	"echo $?\012printf '%s\\n' 'FOO' | grep -oP -x 'foo|"
	.ascii	"foobar'; echo $?\012printf '%s\\n' 'foo o' | grep -"
	.ascii	"oP -x 'o+'; echo $?\012printf '%s\\n' 'a b' | grep "
	.ascii	"-oP -x '^a|b$'; echo $?\012printf '%s\\n' 'foobar f"
	.ascii	"oo' | grep -oP -i 'foo|foobar'; echo $?\012printf '"
	.ascii	"%s\\n' 'FOO' | grep -oP -i 'foo|foobar'; echo $?\012"
	.ascii	"printf '%s\\n' 'foo o' | grep -oP -i 'o+'; echo $?\012"
	.ascii	"printf '%s\\n' 'a b' | grep -oP -i '^a|b$'; echo $?"
	.ascii	"\012printf '%s\\n' 'foobar foo' | grep -P -v 'foo|f"
	.ascii	"oobar'; echo $?\012printf '%s\\n' 'FOO' | grep -P -"
	.ascii	"v 'foo|foobar'; echo $?\012printf '%s\\n' 'foo o' |"
	.ascii	" grep -P -v 'o+'; echo $?\012printf '%s\\n' 'a b' |"
	.ascii	" grep -P -v '^a|b$'; echo $?\012printf '%s\\n' 'foo"
	.ascii	"bar foo' | grep -P -c 'foo|foobar'; echo $?\012prin"
	.ascii	"tf '%s\\n' 'FOO' | grep -P -c 'foo|foobar'; echo $?"
	.ascii	"\012printf '%s\\n' 'foo o' | grep -P -c 'o+'; echo "
	.ascii	"$?\012printf '%s\\n' 'a b' | grep -P -c '^a|b$'; ec"
	.ascii	"ho $?\012printf '%s\\n' 'foobar foo' | grep -oP -n "
	.ascii	"'foo|foobar'; ec"
	.ascii	"ho $?\012printf '%s\\n' 'FOO' | grep -oP -n 'foo|fo"
	.ascii	"obar'; echo $?\012printf '%s\\n' 'foo o' | grep -oP"
	.ascii	" -n 'o+'; echo $?\012printf '%s\\n' 'a b' | grep -o"
	.ascii	"P -n '^a|b$'; echo $?\012printf '%s\\n' 'foobar foo"
	.ascii	"' | grep -oP -b 'foo|foobar'; echo $?\012printf '%s"
	.ascii	"\\n' 'FOO' | grep -oP -b 'foo|foobar'; echo $?\012p"
	.ascii	"rintf '%s\\n' 'foo o' | grep -oP -b 'o+'; echo $?\012"
	.ascii	"printf '%s\\n' 'a b' | grep -oP -b '^a|b$'; echo $?"
	.ascii	"\012printf '%s\\n' 'foobar foo' | grep -oP -z 'foo|"
	.ascii	"foobar'; echo $?\012printf '%s\\n' 'FOO' | grep -oP"
	.ascii	" -z 'foo|foobar'; echo $?\012printf '%s\\n' 'foo o'"
	.ascii	" | grep -oP -z 'o+'; echo $?\012printf '%s\\n' 'a b"
	.ascii	"' | grep -oP -z '^a|b$'; echo $?\012printf '%s\\n' "
	.ascii	"'foobar foo' | grep -oP -iw 'foo|foobar'; echo $?\012"
	.ascii	"printf '%s\\n' 'FOO' | grep -oP -iw 'foo|foobar'; e"
	.ascii	"cho $?\012printf '%s\\n' 'foo o' | grep -oP -iw 'o+"
	.ascii	"'; echo $?\012printf '%s\\n' 'a b' | grep -oP -iw '"
	.ascii	"^a|b$'; echo $?\000"
	.align	2
.LC31:
	.ascii	"printf '%s\\n' 'b' | grep -oP '(?=(*COMMIT)a)b|b'; "
	.ascii	"echo $?\012printf '%s\\n' 'bab' | grep -oP '(?:b(?="
	.ascii	"x|(*COMMIT)a)b)?b'; echo $?\012printf '%s\\n' 'abb'"
	.ascii	" | grep -oP 'a(?=b(*SKIP)c)|a|b'; echo $?\012printf"
	.ascii	" '%s\\n' 'bb' | grep -oP '(?!(?=(*COMMIT)a)b)b|b'; "
	.ascii	"echo $?\012printf '%s\\n' 'bb' | grep -oP '(?=(b(*A"
	.ascii	"CCEPT)c))b\\1|b'; echo $?\012printf '%s\\n' 'aab' |"
	.ascii	" grep -oP '(?>(?>a(*ACCEPT)b)c)d|b'; echo $?\012pri"
	.ascii	"ntf '%s\\n' 'a' | grep -oP 'a\\3(?=x\\K)'; echo $?\012"
	.ascii	"printf '%s\\n' 'a' | grep -oP '(?=x\\K)\\3'; echo $"
	.ascii	"?\012printf '%s\\n' 'ba' | grep -oP '(*COMMIT)a'; e"
	.ascii	"cho $?\012printf '%s\\n' 'xa' | grep -oP '(*COMMIT)"
	.ascii	"[ab]'; echo $?\000"
	.align	2
.LC32:
	.ascii	"printf '%s\\n' 'ba' | grep -oP '(*NO_START_OPT)(*CO"
	.ascii	"MMIT)a'; echo $?\012printf '%s\\n' 'a' | grep -oP '"
	.ascii	"((?>\\K)[ab])+'; echo $?\012printf '%s\\n' 'a' | gr"
	.ascii	"ep -oP '((?(1)a))+'; echo $?\012printf '%s\\n' 'aaa"
	.ascii	"' | grep -oP '((?(1)a)){0,3}'; echo $?\012printf '%"
	.ascii	"s\\n' 'ba' | grep -oP 'b(*ACCEPT)??c'; echo $?\012p"
	.ascii	"rintf '%s\\n' 'ba' | grep -oP '(*MARK:x)?a'; echo $"
	.ascii	"?\012printf '%s\\n' 'ab' | grep -oP '(?:a\\K(*THEN)"
	.ascii	"x|a)b'; echo $?\012printf '%s\\n' 'ab' | grep -oP '"
	.ascii	"(|a)(*THEN)c|b'; echo $?\012printf '%s\\n' 'cc' | g"
	.ascii	"rep -oP '(*NO_JIT).*(*PRUNE)b|c'; echo $?\000"
	.align	2
.LC33:
	.ascii	"line=x; i=0; while [ $i -lt 13 ]; do line=$line$lin"
	.ascii	"e; i=$((i+1)); done\012echo \"$line\" | grep -cP '("
	.ascii	"x|y)*z'; echo $?\012echo \"$line\" | grep -cP '(x|y"
	.ascii	")*$'; echo $?\012printf 'one\\ntwo\\n' > f; printf "
	.ascii	"'two2\\n' > g; grep -nP 't(?=w)' f g; grep -P -e a "
	.ascii	"-e b f; echo $?\012grep -zoP 'one\\ntwo' f | tr '\\"
	.ascii	"0' '!'; grep -FP a f; echo $?; grep -E -F a f; echo"
	.ascii	" $?; grep -P '^t' -c f\012grep -c -f /dev/null f; e"
	.ascii	"cho $?; grep -L -m0 o f; echo $?; grep -vc -f /dev/"
	.ascii	"null f\012echo aabb | tr '\\400' x; echo aabb | tr "
	.ascii	"'\\777a' xy\000"
	.align	2
.LC34:
	.ascii	"echo bbb | sed -E 's/(b|bb{1,2})*/<\\1>/'\012echo a"
	.ascii	"aa | sed -E 's/b|a{2,}(a?|a){0,2}c?/<\\1>/'\012echo"
	.ascii	" aaaabab | sed -E 's/((a{0,2}b){0,2}((aa{2,}a|bc|b)"
	.ascii	"a?a|(c?b|a){1,2})*)+/<\\1,\\2,\\3,\\4,\\5>/'\012ech"
	.ascii	"o abaaaab | sed -E 's/a?((b{2,}(c+|bbb{0,2})){0,2}("
	.ascii	"(b+)|caa)?){2}|b{1,2}/<\\1,\\2,\\3,\\4,\\5>/'\012ec"
	.ascii	"ho cba | sed -E 's/(c?)?b/<\\1>/'\012echo ccba | se"
	.ascii	"d -E 's/((c?))?b/<\\1,\\2>/'\012echo cba | sed -E '"
	.ascii	"s/(c?)*b/<\\1>/'\012echo ccba | sed -E 's/((c?))*b/"
	.ascii	"<\\1,\\2>/'\012echo cba | sed -E 's/(c?)+b/<\\1>/'\012"
	.ascii	"echo ccba | sed -E 's/((c?))+b/<\\1,\\2>/'\012echo "
	.ascii	"cba | sed -E 's/(c?){1,2}b/<\\1>/'\012echo ccba | s"
	.ascii	"ed -E 's/((c?)){1,2}b/<\\1,\\2>/'\012echo cba | sed"
	.ascii	" -E 's/(c?){1,3}b/<\\1>/'\012echo ccba | sed -E 's/"
	.ascii	"((c?)){1,3}b/<\\1,\\2>/'\012echo cba | sed -E 's/(c"
	.ascii	"?){0,2}b/<\\1>/'\012echo ccba | sed -E 's/((c?)){0,"
	.ascii	"2}b/<\\1,\\2>/'\012echo cba | sed -E 's/(c?){0,3}b/"
	.ascii	"<\\1>/'\012echo ccba | sed -E 's/((c?)){0,3}b/<\\1,"
	.ascii	"\\2>/'\012echo cba | sed -E 's/(c?){2,}b/<\\1>/'\012"
	.ascii	"echo ccba | sed -E 's/((c?)){2,}b/<\\1,\\2>/'\012ec"
	.ascii	"ho cba | sed -E 's/((a)b|c?)*/<\\1,\\2>/'\012echo a"
	.ascii	"ab | sed -E 's/(a|(b))*/<\\1,\\2>/'\012echo aab | s"
	.ascii	"ed -E 's/((a)|b)*/<\\1,\\2>/'\012echo abab | sed -E"
	.ascii	" 's/((a)(b)?)*/<\\1,\\2,\\3>/'\012echo xyz | sed -E"
	.ascii	" 's/(x|(y))*z/<\\1,\\2>/'\012echo b | sed -E 's/(a*"
	.ascii	")*/<\\1>/'\012echo b | sed -E 's/(a*)+/<\\1>/'\012e"
	.ascii	"cho bba | sed -E 's/((b*b*|b)[ab]|^(a*c)?){1,2}|c/<"
	.ascii	"\\1,\\2,\\3>/'\012echo abba | sed -E 's/((\\b[ab])|"
	.ascii	"(a*a+a{0,2}|[ab]{2,}(c{2}a?b{2,}|aa{0,2}a)){2,}){2,"
	.ascii	"}/<\\1,\\2,\\3,\\4>/'\012echo abbb | sed -E 's/a(\\"
	.ascii	"bb{2}){0,2}/<\\1>/'\012echo aabba | sed -E 's/(($b?"
	.ascii	"){0,2}a|a?a{2}){2}/<\\1,\\2>/'\012echo bb | sed -E "
	.ascii	"'s/(\\bb|a?|a((ba{2})|a))+/<\\1,\\2,\\3>/'\012echo "
	.ascii	"aabcaa | sed -E 's/((a)|b(a?)){0,3}(c|(a)*)+/<\\1,\\"
	.ascii	"2,\\3,\\4,\\5>/'\012echo a | sed -E 's/([ab]*)*c{0,"
	.ascii	"2}\\1/<\\1>/'\012echo aaac | sed -E 's/(b{2,}a|((a)"
	.ascii	")*\\2?){2,}|(b?)/<\\1,\\2,\\3,\\4>/'\012echo a | se"
	.ascii	"d -E 's/(a?|(a{2,}b|b{0,2})|([ab])?a\\3){2,}/<\\1,\\"
	.ascii	"2,\\3>/'\012echo abab | sed -E 's/(a|(b))*\\2/<\\1,"
	.ascii	"\\2>/'\012echo xaxa | sed -E 's/(x(a?))*\\2/<\\1,\\"
	.ascii	"2>/'\012echo aabaab | sed -E 's/((a*)b)*\\2/<\\1,\\"
	.ascii	"2>/'\012echo ab | sed -E 's/(a|ab)(c|bcd)?/<\\1,\\2"
	.ascii	">/'\000"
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
	.size	scripts, 92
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
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
