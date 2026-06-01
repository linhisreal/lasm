# exit: 0
	.arch armv4t
	.fpu softvfp
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 2
	.eabi_attribute 30, 1
	.eabi_attribute 34, 0
	.eabi_attribute 18, 4
	.file	"tables.c"
	.text
	.align	2
	.syntax unified
	.arm
	.type	twice, %function
twice:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L2
.LPIC0:
	add	r3, pc, r3
	ldr	r3, [r3]
	add	r0, r3, r0, lsl #1
	bx	lr
.L3:
	.align	2
.L2:
	.word	.LANCHOR0-(.LPIC0+8)
	.size	twice, .-twice
	.align	2
	.global	small
	.syntax unified
	.arm
	.type	small, %function
small:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #7
	addls	pc, pc, r0, asl #2
	b	.L15
.L7:
	b	.L14
	b	.L13
	b	.L12
	b	.L11
	b	.L10
	b	.L9
	b	.L8
	b	.L6
	.p2align 1
.L14:
	add	r1, r1, r1, lsl #1
	ldr	r3, .L16
.LPIC1:
	add	r3, pc, r3
	ldr	r3, [r3]
	add	r0, r1, r3
	bx	lr
.L13:
	add	r1, r1, r1, lsl #1
	add	r0, r1, #7
	ldr	r3, .L16+4
.LPIC2:
	add	r3, pc, r3
	ldr	r3, [r3]
	add	r0, r0, r3
	bx	lr
.L12:
	add	r1, r1, r1, lsl #1
	add	r0, r1, #1
	ldr	r3, .L16+8
.LPIC3:
	add	r3, pc, r3
	ldr	r3, [r3]
	add	r0, r0, r3
	bx	lr
.L11:
	add	r1, r1, r1, lsl #1
	add	r0, r1, #9
	ldr	r3, .L16+12
.LPIC4:
	add	r3, pc, r3
	ldr	r3, [r3]
	add	r0, r0, r3
	bx	lr
.L10:
	add	r1, r1, r1, lsl #2
	ldr	r3, .L16+16
.LPIC5:
	add	r3, pc, r3
	ldr	r3, [r3]
	add	r0, r1, r3
	bx	lr
.L9:
	add	r1, r1, r1, lsl #2
	add	r0, r1, #7
	ldr	r3, .L16+20
.LPIC6:
	add	r3, pc, r3
	ldr	r3, [r3]
	add	r0, r0, r3
	bx	lr
.L8:
	add	r1, r1, r1, lsl #2
	add	r0, r1, #1
	ldr	r3, .L16+24
.LPIC7:
	add	r3, pc, r3
	ldr	r3, [r3]
	add	r0, r0, r3
	bx	lr
.L6:
	add	r1, r1, r1, lsl #2
	add	r0, r1, #9
	ldr	r3, .L16+28
.LPIC8:
	add	r3, pc, r3
	ldr	r3, [r3]
	add	r0, r0, r3
	bx	lr
.L15:
	mvn	r0, #0
	bx	lr
.L17:
	.align	2
.L16:
	.word	.LANCHOR0-(.LPIC1+8)
	.word	.LANCHOR0-(.LPIC2+8)
	.word	.LANCHOR0-(.LPIC3+8)
	.word	.LANCHOR0-(.LPIC4+8)
	.word	.LANCHOR0-(.LPIC5+8)
	.word	.LANCHOR0-(.LPIC6+8)
	.word	.LANCHOR0-(.LPIC7+8)
	.word	.LANCHOR0-(.LPIC8+8)
	.size	small, .-small
	.align	2
	.global	medium
	.syntax unified
	.arm
	.type	medium, %function
medium:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #15
	addls	pc, pc, r0, asl #2
	b	.L18
.L21:
	b	.L36
	b	.L35
	b	.L34
	b	.L33
	b	.L32
	b	.L31
	b	.L30
	b	.L29
	b	.L28
	b	.L27
	b	.L26
	b	.L25
	b	.L24
	b	.L23
	b	.L22
	b	.L20
	.p2align 1
.L36:
	add	r1, r1, r1, lsl #1
	ldr	r3, .L38
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L38+4
.LPIC9:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #3
	ldr	r3, .L38+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L35:
	add	r1, r1, r1, lsl #1
	add	r1, r1, #7
	ldr	r3, .L38
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L38+12
.LPIC10:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #10
	ldr	r3, .L38+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L34:
	add	r1, r1, r1, lsl #1
	add	r1, r1, #1
	ldr	r3, .L38
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L38+16
.LPIC11:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #4
	ldr	r3, .L38+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L33:
	add	r1, r1, r1, lsl #1
	add	r1, r1, #9
	ldr	r3, .L38
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L38+20
.LPIC12:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #12
	ldr	r3, .L38+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L32:
	add	r1, r1, r1, lsl #2
	ldr	r3, .L38
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L38+24
.LPIC13:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #5
	ldr	r3, .L38+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L31:
	add	r1, r1, r1, lsl #2
	add	r1, r1, #7
	ldr	r3, .L38
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L38+28
.LPIC14:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #12
	ldr	r3, .L38+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L30:
	add	r1, r1, r1, lsl #2
	add	r1, r1, #1
	ldr	r3, .L38
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L38+32
.LPIC15:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #6
	ldr	r3, .L38+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L29:
	add	r1, r1, r1, lsl #2
	add	r1, r1, #9
	ldr	r3, .L38
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L38+36
.LPIC16:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #14
	ldr	r3, .L38+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L28:
	add	r3, r1, r1, lsl #2
	add	r1, r1, r3, lsl #1
	ldr	r3, .L38
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L38+40
.LPIC17:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #11
	ldr	r3, .L38+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L27:
	add	r3, r1, r1, lsl #2
	add	r1, r1, r3, lsl #1
	add	r1, r1, #7
	ldr	r3, .L38
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L38+44
.LPIC18:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #18
	ldr	r3, .L38+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L26:
	add	r3, r1, r1, lsl #2
	add	r1, r1, r3, lsl #1
	add	r1, r1, #1
	ldr	r3, .L38
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L38+48
.LPIC19:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #12
	ldr	r3, .L38+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L25:
	add	r3, r1, r1, lsl #2
	add	r1, r1, r3, lsl #1
	add	r1, r1, #9
	ldr	r3, .L38
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L38+52
.LPIC20:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #20
	ldr	r3, .L38+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L24:
	add	r1, r1, r1, lsl #1
	rsb	r1, r1, r1, lsl #3
	ldr	r3, .L38
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L38+56
.LPIC21:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #21
	ldr	r3, .L38+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L23:
	add	r1, r1, r1, lsl #1
	rsb	r1, r1, r1, lsl #3
	add	r1, r1, #7
	ldr	r3, .L38
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L38+60
.LPIC22:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #28
	ldr	r3, .L38+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L22:
	add	r1, r1, r1, lsl #1
	rsb	r1, r1, r1, lsl #3
	add	r1, r1, #1
	ldr	r3, .L38
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L38+64
.LPIC23:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #22
	ldr	r3, .L38+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L20:
	add	r1, r1, r1, lsl #1
	rsb	r1, r1, r1, lsl #3
	add	r1, r1, #9
	ldr	r3, .L38
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L38+68
.LPIC24:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #30
	ldr	r3, .L38+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
.L18:
	bx	lr
.L39:
	.align	2
.L38:
	.word	19088743
	.word	.LANCHOR0-(.LPIC9+8)
	.word	-1640531535
	.word	.LANCHOR0-(.LPIC10+8)
	.word	.LANCHOR0-(.LPIC11+8)
	.word	.LANCHOR0-(.LPIC12+8)
	.word	.LANCHOR0-(.LPIC13+8)
	.word	.LANCHOR0-(.LPIC14+8)
	.word	.LANCHOR0-(.LPIC15+8)
	.word	.LANCHOR0-(.LPIC16+8)
	.word	.LANCHOR0-(.LPIC17+8)
	.word	.LANCHOR0-(.LPIC18+8)
	.word	.LANCHOR0-(.LPIC19+8)
	.word	.LANCHOR0-(.LPIC20+8)
	.word	.LANCHOR0-(.LPIC21+8)
	.word	.LANCHOR0-(.LPIC22+8)
	.word	.LANCHOR0-(.LPIC23+8)
	.word	.LANCHOR0-(.LPIC24+8)
	.size	medium, .-medium
	.align	2
	.global	gaps
	.syntax unified
	.arm
	.type	gaps, %function
gaps:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	add	r3, r0, #7
	cmp	r3, #10
	addls	pc, pc, r3, asl #2
	b	.L50
.L43:
	b	.L49
	b	.L50
	b	.L48
	b	.L47
	b	.L50
	b	.L46
	b	.L50
	b	.L45
	b	.L44
	b	.L50
	b	.L42
	.p2align 1
.L49:
	add	r1, r1, #3
.L48:
	add	r1, r1, r1, lsl #2
.L47:
	ldr	r3, .L54
.LPIC25:
	add	r3, pc, r3
	mov	r2, #0
	str	r2, [r3]
.L46:
	eor	r0, r0, r1
	bx	lr
.L45:
	push	{r4, lr}
	mov	r0, #3
	bl	medium(PLT)
	pop	{r4, lr}
	bx	lr
.L44:
	ldr	r3, .L54+4
.LPIC26:
	add	r3, pc, r3
	ldr	r3, [r3]
	sub	r1, r1, r3
.L42:
	mvn	r0, r1
	bx	lr
.L50:
	mov	r0, r1
	bx	lr
.L55:
	.align	2
.L54:
	.word	.LANCHOR1-(.LPIC25+8)
	.word	.LANCHOR0-(.LPIC26+8)
	.size	gaps, .-gaps
	.align	2
	.global	large
	.syntax unified
	.arm
	.type	large, %function
large:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	r0, r0, #100
	cmp	r0, #143
	addls	pc, pc, r0, asl #2
	b	.L203
.L59:
	b	.L202
	b	.L201
	b	.L200
	b	.L199
	b	.L198
	b	.L197
	b	.L196
	b	.L195
	b	.L194
	b	.L193
	b	.L192
	b	.L191
	b	.L190
	b	.L189
	b	.L188
	b	.L187
	b	.L186
	b	.L185
	b	.L184
	b	.L183
	b	.L182
	b	.L181
	b	.L180
	b	.L179
	b	.L178
	b	.L177
	b	.L176
	b	.L175
	b	.L174
	b	.L173
	b	.L172
	b	.L171
	b	.L170
	b	.L169
	b	.L168
	b	.L167
	b	.L166
	b	.L165
	b	.L164
	b	.L163
	b	.L162
	b	.L161
	b	.L160
	b	.L159
	b	.L158
	b	.L157
	b	.L156
	b	.L155
	b	.L154
	b	.L153
	b	.L152
	b	.L151
	b	.L150
	b	.L149
	b	.L148
	b	.L147
	b	.L146
	b	.L145
	b	.L144
	b	.L143
	b	.L142
	b	.L141
	b	.L140
	b	.L139
	b	.L138
	b	.L137
	b	.L136
	b	.L135
	b	.L134
	b	.L133
	b	.L132
	b	.L131
	b	.L130
	b	.L129
	b	.L128
	b	.L127
	b	.L126
	b	.L125
	b	.L124
	b	.L123
	b	.L122
	b	.L121
	b	.L120
	b	.L119
	b	.L118
	b	.L117
	b	.L116
	b	.L115
	b	.L114
	b	.L113
	b	.L112
	b	.L111
	b	.L110
	b	.L109
	b	.L108
	b	.L107
	b	.L106
	b	.L105
	b	.L104
	b	.L103
	b	.L102
	b	.L101
	b	.L100
	b	.L99
	b	.L98
	b	.L97
	b	.L96
	b	.L95
	b	.L94
	b	.L93
	b	.L92
	b	.L91
	b	.L90
	b	.L89
	b	.L88
	b	.L87
	b	.L86
	b	.L85
	b	.L84
	b	.L83
	b	.L82
	b	.L81
	b	.L80
	b	.L79
	b	.L78
	b	.L77
	b	.L76
	b	.L75
	b	.L74
	b	.L73
	b	.L72
	b	.L71
	b	.L70
	b	.L69
	b	.L68
	b	.L67
	b	.L66
	b	.L65
	b	.L64
	b	.L63
	b	.L62
	b	.L61
	b	.L60
	b	.L58
	.p2align 1
.L202:
	add	r1, r1, r1, lsl #1
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+4
.LPIC27:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #3
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L201:
	add	r1, r1, r1, lsl #2
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+12
.LPIC28:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #5
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L200:
	rsb	r1, r1, r1, lsl #3
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+16
.LPIC29:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #7
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L199:
	add	r1, r1, r1, lsl #3
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+20
.LPIC30:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #9
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L198:
	add	r2, r1, r1, lsl #2
	add	r2, r1, r2, lsl #1
	ldr	r3, .L204
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+24
.LPIC31:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #11
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L197:
	add	r2, r1, r1, lsl #1
	add	r2, r1, r2, lsl #2
	ldr	r3, .L204
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+28
.LPIC32:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #13
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L196:
	add	r1, r1, r1, lsl #1
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+32
.LPIC33:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #3
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L195:
	add	r1, r1, r1, lsl #2
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+36
.LPIC34:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #5
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L194:
	rsb	r1, r1, r1, lsl #3
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+40
.LPIC35:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #7
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L193:
	add	r1, r1, r1, lsl #3
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+44
.LPIC36:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #9
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L192:
	add	r2, r1, r1, lsl #2
	add	r2, r1, r2, lsl #1
	ldr	r3, .L204
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+48
.LPIC37:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #11
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L191:
	add	r2, r1, r1, lsl #1
	add	r2, r1, r2, lsl #2
	ldr	r3, .L204
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+52
.LPIC38:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #13
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L190:
	add	r1, r1, r1, lsl #1
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+56
.LPIC39:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #3
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L189:
	add	r1, r1, r1, lsl #2
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+60
.LPIC40:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #5
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L188:
	rsb	r1, r1, r1, lsl #3
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+64
.LPIC41:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #7
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L187:
	add	r1, r1, r1, lsl #3
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+68
.LPIC42:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #9
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L186:
	add	r2, r1, r1, lsl #2
	add	r2, r1, r2, lsl #1
	ldr	r3, .L204
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+72
.LPIC43:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #11
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L185:
	add	r2, r1, r1, lsl #1
	add	r2, r1, r2, lsl #2
	ldr	r3, .L204
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+76
.LPIC44:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #13
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L184:
	add	r1, r1, r1, lsl #1
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+80
.LPIC45:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #3
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L183:
	add	r1, r1, r1, lsl #2
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+84
.LPIC46:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #5
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L182:
	rsb	r1, r1, r1, lsl #3
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+88
.LPIC47:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #7
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L181:
	add	r1, r1, r1, lsl #3
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+92
.LPIC48:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #9
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L180:
	add	r2, r1, r1, lsl #2
	add	r2, r1, r2, lsl #1
	ldr	r3, .L204
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+96
.LPIC49:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #11
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L179:
	add	r2, r1, r1, lsl #1
	add	r2, r1, r2, lsl #2
	ldr	r3, .L204
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+100
.LPIC50:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #13
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L178:
	add	r1, r1, r1, lsl #1
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+104
.LPIC51:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #3
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L177:
	add	r1, r1, r1, lsl #2
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+108
.LPIC52:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #5
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L176:
	rsb	r1, r1, r1, lsl #3
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+112
.LPIC53:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #7
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L175:
	add	r1, r1, r1, lsl #3
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+116
.LPIC54:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #9
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L174:
	add	r2, r1, r1, lsl #2
	add	r2, r1, r2, lsl #1
	ldr	r3, .L204
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+120
.LPIC55:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #11
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L173:
	add	r2, r1, r1, lsl #1
	add	r2, r1, r2, lsl #2
	ldr	r3, .L204
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+124
.LPIC56:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #13
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L172:
	add	r1, r1, r1, lsl #1
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+128
.LPIC57:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #3
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L171:
	add	r1, r1, r1, lsl #2
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+132
.LPIC58:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #5
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L170:
	rsb	r1, r1, r1, lsl #3
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+136
.LPIC59:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #7
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L169:
	add	r1, r1, r1, lsl #3
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+140
.LPIC60:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #9
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L168:
	add	r2, r1, r1, lsl #2
	add	r2, r1, r2, lsl #1
	ldr	r3, .L204
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+144
.LPIC61:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #11
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L167:
	add	r2, r1, r1, lsl #1
	add	r2, r1, r2, lsl #2
	ldr	r3, .L204
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+148
.LPIC62:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #13
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L166:
	add	r1, r1, r1, lsl #1
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+152
.LPIC63:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #3
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L165:
	add	r1, r1, r1, lsl #2
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+156
.LPIC64:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #5
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L164:
	rsb	r1, r1, r1, lsl #3
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+160
.LPIC65:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #7
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L163:
	add	r1, r1, r1, lsl #3
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+164
.LPIC66:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #9
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L162:
	add	r2, r1, r1, lsl #2
	add	r2, r1, r2, lsl #1
	ldr	r3, .L204
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+168
.LPIC67:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #11
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L161:
	add	r2, r1, r1, lsl #1
	add	r2, r1, r2, lsl #2
	ldr	r3, .L204
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+172
.LPIC68:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #13
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L160:
	add	r1, r1, r1, lsl #1
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+176
.LPIC69:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #3
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L159:
	add	r1, r1, r1, lsl #2
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+180
.LPIC70:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #5
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L158:
	rsb	r1, r1, r1, lsl #3
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+184
.LPIC71:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #7
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L157:
	add	r1, r1, r1, lsl #3
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+188
.LPIC72:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #9
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L156:
	add	r2, r1, r1, lsl #2
	add	r2, r1, r2, lsl #1
	ldr	r3, .L204
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+192
.LPIC73:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #11
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L155:
	add	r2, r1, r1, lsl #1
	add	r2, r1, r2, lsl #2
	ldr	r3, .L204
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+196
.LPIC74:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #13
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L154:
	add	r1, r1, r1, lsl #1
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+200
.LPIC75:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #3
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L153:
	add	r1, r1, r1, lsl #2
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+204
.LPIC76:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #5
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L152:
	rsb	r1, r1, r1, lsl #3
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+208
.LPIC77:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #7
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L151:
	add	r1, r1, r1, lsl #3
	ldr	r3, .L204
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+212
.LPIC78:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #9
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L150:
	add	r2, r1, r1, lsl #2
	add	r2, r1, r2, lsl #1
	ldr	r3, .L204
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+216
.LPIC79:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #11
	ldr	r3, .L204+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L205:
	.align	2
.L204:
	.word	19088743
	.word	.LANCHOR0-(.LPIC27+8)
	.word	-1640531535
	.word	.LANCHOR0-(.LPIC28+8)
	.word	.LANCHOR0-(.LPIC29+8)
	.word	.LANCHOR0-(.LPIC30+8)
	.word	.LANCHOR0-(.LPIC31+8)
	.word	.LANCHOR0-(.LPIC32+8)
	.word	.LANCHOR0-(.LPIC33+8)
	.word	.LANCHOR0-(.LPIC34+8)
	.word	.LANCHOR0-(.LPIC35+8)
	.word	.LANCHOR0-(.LPIC36+8)
	.word	.LANCHOR0-(.LPIC37+8)
	.word	.LANCHOR0-(.LPIC38+8)
	.word	.LANCHOR0-(.LPIC39+8)
	.word	.LANCHOR0-(.LPIC40+8)
	.word	.LANCHOR0-(.LPIC41+8)
	.word	.LANCHOR0-(.LPIC42+8)
	.word	.LANCHOR0-(.LPIC43+8)
	.word	.LANCHOR0-(.LPIC44+8)
	.word	.LANCHOR0-(.LPIC45+8)
	.word	.LANCHOR0-(.LPIC46+8)
	.word	.LANCHOR0-(.LPIC47+8)
	.word	.LANCHOR0-(.LPIC48+8)
	.word	.LANCHOR0-(.LPIC49+8)
	.word	.LANCHOR0-(.LPIC50+8)
	.word	.LANCHOR0-(.LPIC51+8)
	.word	.LANCHOR0-(.LPIC52+8)
	.word	.LANCHOR0-(.LPIC53+8)
	.word	.LANCHOR0-(.LPIC54+8)
	.word	.LANCHOR0-(.LPIC55+8)
	.word	.LANCHOR0-(.LPIC56+8)
	.word	.LANCHOR0-(.LPIC57+8)
	.word	.LANCHOR0-(.LPIC58+8)
	.word	.LANCHOR0-(.LPIC59+8)
	.word	.LANCHOR0-(.LPIC60+8)
	.word	.LANCHOR0-(.LPIC61+8)
	.word	.LANCHOR0-(.LPIC62+8)
	.word	.LANCHOR0-(.LPIC63+8)
	.word	.LANCHOR0-(.LPIC64+8)
	.word	.LANCHOR0-(.LPIC65+8)
	.word	.LANCHOR0-(.LPIC66+8)
	.word	.LANCHOR0-(.LPIC67+8)
	.word	.LANCHOR0-(.LPIC68+8)
	.word	.LANCHOR0-(.LPIC69+8)
	.word	.LANCHOR0-(.LPIC70+8)
	.word	.LANCHOR0-(.LPIC71+8)
	.word	.LANCHOR0-(.LPIC72+8)
	.word	.LANCHOR0-(.LPIC73+8)
	.word	.LANCHOR0-(.LPIC74+8)
	.word	.LANCHOR0-(.LPIC75+8)
	.word	.LANCHOR0-(.LPIC76+8)
	.word	.LANCHOR0-(.LPIC77+8)
	.word	.LANCHOR0-(.LPIC78+8)
	.word	.LANCHOR0-(.LPIC79+8)
	.word	.LANCHOR0-(.LPIC80+8)
	.word	.LANCHOR0-(.LPIC81+8)
	.word	.LANCHOR0-(.LPIC82+8)
	.word	.LANCHOR0-(.LPIC83+8)
	.word	.LANCHOR0-(.LPIC84+8)
	.word	.LANCHOR0-(.LPIC85+8)
	.word	.LANCHOR0-(.LPIC86+8)
	.word	.LANCHOR0-(.LPIC87+8)
	.word	.LANCHOR0-(.LPIC88+8)
	.word	.LANCHOR0-(.LPIC89+8)
	.word	.LANCHOR0-(.LPIC90+8)
	.word	.LANCHOR0-(.LPIC91+8)
	.word	.LANCHOR0-(.LPIC92+8)
	.word	.LANCHOR0-(.LPIC93+8)
	.word	.LANCHOR0-(.LPIC94+8)
	.word	.LANCHOR0-(.LPIC95+8)
	.word	.LANCHOR0-(.LPIC96+8)
	.word	.LANCHOR0-(.LPIC97+8)
	.word	.LANCHOR0-(.LPIC98+8)
	.word	.LANCHOR0-(.LPIC99+8)
	.word	.LANCHOR0-(.LPIC100+8)
	.word	.LANCHOR0-(.LPIC101+8)
	.word	.LANCHOR0-(.LPIC102+8)
	.word	.LANCHOR0-(.LPIC103+8)
	.word	.LANCHOR0-(.LPIC104+8)
	.word	.LANCHOR0-(.LPIC105+8)
	.word	.LANCHOR0-(.LPIC106+8)
	.word	.LANCHOR0-(.LPIC107+8)
	.word	.LANCHOR0-(.LPIC108+8)
	.word	.LANCHOR0-(.LPIC109+8)
	.word	.LANCHOR0-(.LPIC110+8)
	.word	.LANCHOR0-(.LPIC111+8)
	.word	.LANCHOR0-(.LPIC112+8)
	.word	.LANCHOR0-(.LPIC113+8)
	.word	.LANCHOR0-(.LPIC114+8)
	.word	.LANCHOR0-(.LPIC115+8)
	.word	.LANCHOR0-(.LPIC116+8)
	.word	.LANCHOR0-(.LPIC117+8)
	.word	.LANCHOR0-(.LPIC118+8)
	.word	.LANCHOR0-(.LPIC119+8)
	.word	.LANCHOR0-(.LPIC120+8)
	.word	.LANCHOR0-(.LPIC121+8)
	.word	.LANCHOR0-(.LPIC122+8)
	.word	.LANCHOR0-(.LPIC123+8)
	.word	.LANCHOR0-(.LPIC124+8)
	.word	.LANCHOR0-(.LPIC125+8)
	.word	.LANCHOR0-(.LPIC126+8)
	.word	.LANCHOR0-(.LPIC127+8)
	.word	.LANCHOR0-(.LPIC128+8)
	.word	.LANCHOR0-(.LPIC129+8)
	.word	.LANCHOR0-(.LPIC130+8)
	.word	.LANCHOR0-(.LPIC131+8)
	.word	19088743
	.word	.LANCHOR0-(.LPIC132+8)
	.word	-1640531535
.L149:
	add	r2, r1, r1, lsl #1
	add	r2, r1, r2, lsl #2
	ldr	r3, .L204+428
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+220
.LPIC80:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #13
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L148:
	add	r1, r1, r1, lsl #1
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+224
.LPIC81:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #3
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L147:
	add	r1, r1, r1, lsl #2
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+228
.LPIC82:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #5
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L146:
	rsb	r1, r1, r1, lsl #3
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+232
.LPIC83:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #7
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L145:
	add	r1, r1, r1, lsl #3
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+236
.LPIC84:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #9
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L144:
	add	r2, r1, r1, lsl #2
	add	r2, r1, r2, lsl #1
	ldr	r3, .L204+428
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+240
.LPIC85:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #11
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L143:
	add	r2, r1, r1, lsl #1
	add	r2, r1, r2, lsl #2
	ldr	r3, .L204+428
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+244
.LPIC86:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #13
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L142:
	add	r1, r1, r1, lsl #1
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+248
.LPIC87:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #3
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L141:
	add	r1, r1, r1, lsl #2
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+252
.LPIC88:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #5
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L140:
	rsb	r1, r1, r1, lsl #3
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+256
.LPIC89:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #7
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L139:
	add	r1, r1, r1, lsl #3
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+260
.LPIC90:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #9
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L138:
	add	r2, r1, r1, lsl #2
	add	r2, r1, r2, lsl #1
	ldr	r3, .L204+428
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+264
.LPIC91:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #11
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L137:
	add	r2, r1, r1, lsl #1
	add	r2, r1, r2, lsl #2
	ldr	r3, .L204+428
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+268
.LPIC92:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #13
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L136:
	add	r1, r1, r1, lsl #1
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+272
.LPIC93:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #3
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L135:
	add	r1, r1, r1, lsl #2
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+276
.LPIC94:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #5
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L134:
	rsb	r1, r1, r1, lsl #3
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+280
.LPIC95:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #7
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L133:
	add	r1, r1, r1, lsl #3
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+284
.LPIC96:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #9
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L132:
	add	r2, r1, r1, lsl #2
	add	r2, r1, r2, lsl #1
	ldr	r3, .L204+428
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+288
.LPIC97:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #11
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L131:
	add	r2, r1, r1, lsl #1
	add	r2, r1, r2, lsl #2
	ldr	r3, .L204+428
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+292
.LPIC98:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #13
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L130:
	add	r1, r1, r1, lsl #1
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+296
.LPIC99:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #3
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L129:
	add	r1, r1, r1, lsl #2
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+300
.LPIC100:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #5
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L128:
	rsb	r1, r1, r1, lsl #3
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+304
.LPIC101:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #7
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L127:
	add	r1, r1, r1, lsl #3
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+308
.LPIC102:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #9
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L126:
	add	r2, r1, r1, lsl #2
	add	r2, r1, r2, lsl #1
	ldr	r3, .L204+428
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+312
.LPIC103:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #11
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L125:
	add	r2, r1, r1, lsl #1
	add	r2, r1, r2, lsl #2
	ldr	r3, .L204+428
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+316
.LPIC104:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #13
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L124:
	add	r1, r1, r1, lsl #1
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+320
.LPIC105:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #3
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L123:
	add	r1, r1, r1, lsl #2
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+324
.LPIC106:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #5
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L122:
	rsb	r1, r1, r1, lsl #3
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+328
.LPIC107:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #7
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L121:
	add	r1, r1, r1, lsl #3
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+332
.LPIC108:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #9
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L120:
	add	r2, r1, r1, lsl #2
	add	r2, r1, r2, lsl #1
	ldr	r3, .L204+428
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+336
.LPIC109:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #11
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L119:
	add	r2, r1, r1, lsl #1
	add	r2, r1, r2, lsl #2
	ldr	r3, .L204+428
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+340
.LPIC110:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #13
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L118:
	add	r1, r1, r1, lsl #1
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+344
.LPIC111:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #3
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L117:
	add	r1, r1, r1, lsl #2
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+348
.LPIC112:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #5
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L116:
	rsb	r1, r1, r1, lsl #3
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+352
.LPIC113:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #7
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L115:
	add	r1, r1, r1, lsl #3
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+356
.LPIC114:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #9
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L114:
	add	r2, r1, r1, lsl #2
	add	r2, r1, r2, lsl #1
	ldr	r3, .L204+428
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+360
.LPIC115:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #11
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L113:
	add	r2, r1, r1, lsl #1
	add	r2, r1, r2, lsl #2
	ldr	r3, .L204+428
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+364
.LPIC116:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #13
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L112:
	add	r1, r1, r1, lsl #1
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+368
.LPIC117:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #3
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L111:
	add	r1, r1, r1, lsl #2
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+372
.LPIC118:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #5
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L110:
	rsb	r1, r1, r1, lsl #3
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+376
.LPIC119:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #7
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L109:
	add	r1, r1, r1, lsl #3
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+380
.LPIC120:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #9
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L108:
	add	r2, r1, r1, lsl #2
	add	r2, r1, r2, lsl #1
	ldr	r3, .L204+428
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+384
.LPIC121:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #11
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L107:
	add	r2, r1, r1, lsl #1
	add	r2, r1, r2, lsl #2
	ldr	r3, .L204+428
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+388
.LPIC122:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #13
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L106:
	add	r1, r1, r1, lsl #1
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+392
.LPIC123:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #3
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L105:
	add	r1, r1, r1, lsl #2
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+396
.LPIC124:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #5
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L104:
	rsb	r1, r1, r1, lsl #3
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+400
.LPIC125:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #7
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L103:
	add	r1, r1, r1, lsl #3
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+404
.LPIC126:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #9
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L102:
	add	r2, r1, r1, lsl #2
	add	r2, r1, r2, lsl #1
	ldr	r3, .L204+428
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+408
.LPIC127:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #11
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L101:
	add	r2, r1, r1, lsl #1
	add	r2, r1, r2, lsl #2
	ldr	r3, .L204+428
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+412
.LPIC128:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #13
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L100:
	add	r1, r1, r1, lsl #1
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+416
.LPIC129:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #3
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L99:
	add	r1, r1, r1, lsl #2
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+420
.LPIC130:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #5
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L98:
	rsb	r1, r1, r1, lsl #3
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+424
.LPIC131:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #7
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L97:
	add	r1, r1, r1, lsl #3
	ldr	r3, .L204+428
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L204+432
.LPIC132:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #9
	ldr	r3, .L204+436
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L96:
	add	r2, r1, r1, lsl #2
	add	r2, r1, r2, lsl #1
	ldr	r3, .L206
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+4
.LPIC133:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #11
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L95:
	add	r2, r1, r1, lsl #1
	add	r2, r1, r2, lsl #2
	ldr	r3, .L206
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+12
.LPIC134:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #13
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L94:
	add	r1, r1, r1, lsl #1
	ldr	r3, .L206
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+16
.LPIC135:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #3
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L93:
	add	r1, r1, r1, lsl #2
	ldr	r3, .L206
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+20
.LPIC136:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #5
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L92:
	rsb	r1, r1, r1, lsl #3
	ldr	r3, .L206
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+24
.LPIC137:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #7
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L91:
	add	r1, r1, r1, lsl #3
	ldr	r3, .L206
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+28
.LPIC138:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #9
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L90:
	add	r2, r1, r1, lsl #2
	add	r2, r1, r2, lsl #1
	ldr	r3, .L206
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+32
.LPIC139:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #11
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L89:
	add	r2, r1, r1, lsl #1
	add	r2, r1, r2, lsl #2
	ldr	r3, .L206
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+36
.LPIC140:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #13
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L88:
	add	r1, r1, r1, lsl #1
	ldr	r3, .L206
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+40
.LPIC141:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #3
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L87:
	add	r1, r1, r1, lsl #2
	ldr	r3, .L206
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+44
.LPIC142:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #5
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L86:
	rsb	r1, r1, r1, lsl #3
	ldr	r3, .L206
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+48
.LPIC143:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #7
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L85:
	add	r1, r1, r1, lsl #3
	ldr	r3, .L206
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+52
.LPIC144:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #9
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L84:
	add	r2, r1, r1, lsl #2
	add	r2, r1, r2, lsl #1
	ldr	r3, .L206
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+56
.LPIC145:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #11
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L83:
	add	r2, r1, r1, lsl #1
	add	r2, r1, r2, lsl #2
	ldr	r3, .L206
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+60
.LPIC146:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #13
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L82:
	add	r1, r1, r1, lsl #1
	ldr	r3, .L206
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+64
.LPIC147:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #3
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L81:
	add	r1, r1, r1, lsl #2
	ldr	r3, .L206
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+68
.LPIC148:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #5
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L80:
	rsb	r1, r1, r1, lsl #3
	ldr	r3, .L206
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+72
.LPIC149:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #7
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L79:
	add	r1, r1, r1, lsl #3
	ldr	r3, .L206
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+76
.LPIC150:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #9
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L78:
	add	r2, r1, r1, lsl #2
	add	r2, r1, r2, lsl #1
	ldr	r3, .L206
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+80
.LPIC151:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #11
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L77:
	add	r2, r1, r1, lsl #1
	add	r2, r1, r2, lsl #2
	ldr	r3, .L206
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+84
.LPIC152:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #13
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L76:
	add	r1, r1, r1, lsl #1
	ldr	r3, .L206
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+88
.LPIC153:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #3
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L75:
	add	r1, r1, r1, lsl #2
	ldr	r3, .L206
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+92
.LPIC154:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #5
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L74:
	rsb	r1, r1, r1, lsl #3
	ldr	r3, .L206
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+96
.LPIC155:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #7
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L73:
	add	r1, r1, r1, lsl #3
	ldr	r3, .L206
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+100
.LPIC156:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #9
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L72:
	add	r2, r1, r1, lsl #2
	add	r2, r1, r2, lsl #1
	ldr	r3, .L206
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+104
.LPIC157:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #11
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L71:
	add	r2, r1, r1, lsl #1
	add	r2, r1, r2, lsl #2
	ldr	r3, .L206
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+108
.LPIC158:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #13
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L70:
	add	r1, r1, r1, lsl #1
	ldr	r3, .L206
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+112
.LPIC159:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #3
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L69:
	add	r1, r1, r1, lsl #2
	ldr	r3, .L206
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+116
.LPIC160:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #5
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L68:
	rsb	r1, r1, r1, lsl #3
	ldr	r3, .L206
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+120
.LPIC161:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #7
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L67:
	add	r1, r1, r1, lsl #3
	ldr	r3, .L206
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+124
.LPIC162:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #9
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L66:
	add	r2, r1, r1, lsl #2
	add	r2, r1, r2, lsl #1
	ldr	r3, .L206
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+128
.LPIC163:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #11
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L65:
	add	r2, r1, r1, lsl #1
	add	r2, r1, r2, lsl #2
	ldr	r3, .L206
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+132
.LPIC164:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #13
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L64:
	add	r1, r1, r1, lsl #1
	ldr	r3, .L206
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+136
.LPIC165:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #3
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L63:
	add	r1, r1, r1, lsl #2
	ldr	r3, .L206
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+140
.LPIC166:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #5
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L62:
	rsb	r1, r1, r1, lsl #3
	ldr	r3, .L206
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+144
.LPIC167:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #7
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L61:
	add	r1, r1, r1, lsl #3
	ldr	r3, .L206
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+148
.LPIC168:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #9
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L60:
	add	r2, r1, r1, lsl #2
	add	r2, r1, r2, lsl #1
	ldr	r3, .L206
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+152
.LPIC169:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #11
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L58:
	add	r3, r1, r1, lsl #1
	add	r1, r1, r3, lsl #2
	ldr	r3, .L206
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r2, .L206+156
.LPIC170:
	add	r2, pc, r2
	ldr	r2, [r2]
	add	r3, r3, r2
	add	r3, r3, r3, lsl #16
	eor	r3, r3, r3, lsr #11
	add	r3, r3, r3, lsl #3
	eor	r0, r3, #13
	ldr	r3, .L206+8
	mul	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L203:
	mov	r0, #1
	bx	lr
.L207:
	.align	2
.L206:
	.word	19088743
	.word	.LANCHOR0-(.LPIC133+8)
	.word	-1640531535
	.word	.LANCHOR0-(.LPIC134+8)
	.word	.LANCHOR0-(.LPIC135+8)
	.word	.LANCHOR0-(.LPIC136+8)
	.word	.LANCHOR0-(.LPIC137+8)
	.word	.LANCHOR0-(.LPIC138+8)
	.word	.LANCHOR0-(.LPIC139+8)
	.word	.LANCHOR0-(.LPIC140+8)
	.word	.LANCHOR0-(.LPIC141+8)
	.word	.LANCHOR0-(.LPIC142+8)
	.word	.LANCHOR0-(.LPIC143+8)
	.word	.LANCHOR0-(.LPIC144+8)
	.word	.LANCHOR0-(.LPIC145+8)
	.word	.LANCHOR0-(.LPIC146+8)
	.word	.LANCHOR0-(.LPIC147+8)
	.word	.LANCHOR0-(.LPIC148+8)
	.word	.LANCHOR0-(.LPIC149+8)
	.word	.LANCHOR0-(.LPIC150+8)
	.word	.LANCHOR0-(.LPIC151+8)
	.word	.LANCHOR0-(.LPIC152+8)
	.word	.LANCHOR0-(.LPIC153+8)
	.word	.LANCHOR0-(.LPIC154+8)
	.word	.LANCHOR0-(.LPIC155+8)
	.word	.LANCHOR0-(.LPIC156+8)
	.word	.LANCHOR0-(.LPIC157+8)
	.word	.LANCHOR0-(.LPIC158+8)
	.word	.LANCHOR0-(.LPIC159+8)
	.word	.LANCHOR0-(.LPIC160+8)
	.word	.LANCHOR0-(.LPIC161+8)
	.word	.LANCHOR0-(.LPIC162+8)
	.word	.LANCHOR0-(.LPIC163+8)
	.word	.LANCHOR0-(.LPIC164+8)
	.word	.LANCHOR0-(.LPIC165+8)
	.word	.LANCHOR0-(.LPIC166+8)
	.word	.LANCHOR0-(.LPIC167+8)
	.word	.LANCHOR0-(.LPIC168+8)
	.word	.LANCHOR0-(.LPIC169+8)
	.word	.LANCHOR0-(.LPIC170+8)
	.size	large, .-large
	.align	2
	.global	main
	.syntax unified
	.arm
	.type	main, %function
main:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #28
	ldr	r3, .L228
.LPIC171:
	add	r3, pc, r3
	ldr	r2, .L228+4
.LPIC172:
	add	r2, pc, r2
	str	r2, [r3]
	mvn	r5, #8
	mov	lr, #17
	ldr	r4, .L228+8
	ldr	r6, .L228+12
	b	.L216
.L210:
	add	r5, r5, #1
	cmp	r5, #260
	beq	.L227
.L216:
	rsb	r7, lr, lr, lsl #5
	mov	r1, lr
	mov	r0, r5
	bl	small(PLT)
	add	r1, r0, r7
	rsb	r7, r1, r1, lsl #5
	mov	r0, r5
	bl	medium(PLT)
	add	r1, r7, r0
	rsb	r7, r1, r1, lsl #5
	mov	r0, r5
	bl	large(PLT)
	add	r7, r7, r0
	ldr	r3, .L228+16
.LPIC173:
	add	r3, pc, r3
	ldr	r3, [r3]
	cmp	r3, #0
	moveq	r0, #5
	movne	r0, r5
	movne	lr, pc
	bxne	r3
.L209:
	add	r1, r0, r7
	rsb	r7, r1, r1, lsl #5
	mov	r0, r5
	bl	gaps(PLT)
	add	lr, r7, r0
	tst	r5, #15
	bne	.L210
	mov	r3, lr
	mov	r1, #0
	mov	r2, #10
	strb	r2, [sp, #23]
	add	r0, sp, #23
	mov	r2, #23
	mov	r7, r1
.L215:
	sub	r2, r2, #1
	adds	r8, r3, r1
	adc	r8, r8, #0
	umull	ip, r9, r4, r8
	bic	ip, r9, #3
	add	ip, ip, r9, lsr #2
	sub	r8, r8, ip
	subs	r8, r3, r8
	umull	ip, r9, r8, r4
	lsr	ip, ip, #1
	add	ip, ip, ip, lsl #2
	sub	ip, r3, ip, lsl #1
	add	ip, ip, #48
	strb	ip, [r0, #-1]!
	mov	r9, r3
	mov	r8, r1
	mov	r10, r7
	adds	ip, r3, r1
	movcs	r10, #1
	add	ip, ip, r10
	umull	r10, fp, r4, ip
	bic	r10, fp, #3
	add	r10, r10, fp, lsr #2
	sub	ip, ip, r10
	subs	ip, r3, ip
	sbc	r3, r1, #0
	mul	r1, r6, ip
	mla	r1, r4, r3, r1
	umull	r3, r10, ip, r4
	add	r1, r1, r10
	lsr	r3, r3, #1
	orr	r3, r3, r1, lsl #31
	lsr	r1, r1, #1
	cmp	r9, #10
	sbcs	r8, r8, #0
	bcs	.L215
	mov	r7, #4
	mov	r0, #1
	mov	r1, sp
	add	r1, r1, r2
	rsb	r2, r2, #24
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	b	.L210
.L227:
	mov	r1, #0
	mov	r3, #10
	strb	r3, [sp, #23]
	add	ip, sp, #23
	mov	r2, #23
	ldr	r0, .L228+8
	mov	r5, r1
	ldr	r4, .L228+12
.L221:
	sub	r2, r2, #1
	adds	r6, lr, r1
	adc	r6, r6, #0
	umull	r3, r7, r0, r6
	bic	r3, r7, #3
	add	r3, r3, r7, lsr #2
	sub	r6, r6, r3
	subs	r6, lr, r6
	umull	r3, r7, r6, r0
	lsr	r3, r3, #1
	add	r3, r3, r3, lsl #2
	sub	r3, lr, r3, lsl #1
	add	r3, r3, #48
	strb	r3, [ip, #-1]!
	mov	r7, lr
	mov	r6, r1
	mov	r8, r5
	adds	r3, lr, r1
	movcs	r8, #1
	add	r3, r3, r8
	umull	r8, r9, r0, r3
	bic	r8, r9, #3
	add	r8, r8, r9, lsr #2
	sub	r3, r3, r8
	subs	r3, lr, r3
	sbc	lr, r1, #0
	mul	r1, r4, r3
	mla	r1, r0, lr, r1
	umull	lr, r8, r3, r0
	add	r3, r1, r8
	lsr	lr, lr, #1
	orr	lr, lr, r3, lsl #31
	lsr	r1, r3, #1
	cmp	r7, #10
	sbcs	r6, r6, #0
	bcs	.L221
	mov	r7, #4
	mov	r0, #1
	mov	r1, sp
	add	r1, r1, r2
	rsb	r2, r2, #24
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	mov	r0, #0
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	bx	lr
.L229:
	.align	2
.L228:
	.word	.LANCHOR1-(.LPIC171+8)
	.word	twice-(.LPIC172+8)
	.word	-858993459
	.word	-858993460
	.word	.LANCHOR1-(.LPIC173+8)
	.size	main, .-main
	.global	hook
	.global	bias
	.data
	.align	2
	.set	.LANCHOR0,. + 0
	.type	bias, %object
	.size	bias, 4
bias:
	.word	3
	.bss
	.align	2
	.set	.LANCHOR1,. + 0
	.type	hook, %object
	.size	hook, 4
hook:
	.space	4
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
