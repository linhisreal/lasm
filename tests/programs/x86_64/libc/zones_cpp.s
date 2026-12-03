	.file	"zones_cpp.cpp"
	.text
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC0:
	.string	"%s: %lld to %lld, %d s, saving %d min, %s\n"
	.text
	.p2align 4
	.type	_ZL4showPKcRKNSt6chrono8sys_infoE, @function
_ZL4showPKcRKNSt6chrono8sys_infoE:
.LFB5334:
	.cfi_startproc
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movq	(%rsi), %rcx
	pushq	32(%rsi)
	.cfi_def_cfa_offset 24
	movq	%rdi, %rdx
	movq	24(%rsi), %rax
	movl	$2, %edi
	pushq	%rax
	.cfi_def_cfa_offset 32
	movl	16(%rsi), %r9d
	xorl	%eax, %eax
	movq	8(%rsi), %r8
	leaq	.LC0(%rip), %rsi
	call	__printf_chk@PLT
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE5334:
	.size	_ZL4showPKcRKNSt6chrono8sys_infoE, .-_ZL4showPKcRKNSt6chrono8sys_infoE
	.section	.text._ZNKSt6chrono9time_zone6to_sysINS_8durationIlSt5ratioILl1ELl1EEEEEENS_10time_pointINS_3_V212system_clockENSt11common_typeIJT_S5_EE4typeEEERKNS6_INS_7local_tESA_EENS_6chooseE,"axG",@progbits,_ZNKSt6chrono9time_zone6to_sysINS_8durationIlSt5ratioILl1ELl1EEEEEENS_10time_pointINS_3_V212system_clockENSt11common_typeIJT_S5_EE4typeEEERKNS6_INS_7local_tESA_EENS_6chooseE,comdat
	.align 2
	.p2align 4
	.weak	_ZNKSt6chrono9time_zone6to_sysINS_8durationIlSt5ratioILl1ELl1EEEEEENS_10time_pointINS_3_V212system_clockENSt11common_typeIJT_S5_EE4typeEEERKNS6_INS_7local_tESA_EENS_6chooseE
	.type	_ZNKSt6chrono9time_zone6to_sysINS_8durationIlSt5ratioILl1ELl1EEEEEENS_10time_pointINS_3_V212system_clockENSt11common_typeIJT_S5_EE4typeEEERKNS6_INS_7local_tESA_EENS_6chooseE, @function
_ZNKSt6chrono9time_zone6to_sysINS_8durationIlSt5ratioILl1ELl1EEEEEENS_10time_pointINS_3_V212system_clockENSt11common_typeIJT_S5_EE4typeEEERKNS6_INS_7local_tESA_EENS_6chooseE:
.LFB5858:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movl	%edx, %ebp
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rsi, %rbx
	subq	$152, %rsp
	.cfi_def_cfa_offset 176
	movq	(%rsi), %rdx
	movq	%rdi, %rsi
	movq	%fs:40, %rax
	movq	%rax, 136(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rax
	movq	%rax, %rdi
	call	_ZNKSt6chrono9time_zone17_M_get_local_infoENS_10time_pointINS_7local_tENS_8durationIlSt5ratioILl1ELl1EEEEEE@PLT
	movl	(%rsp), %eax
	cmpl	$1, %eax
	je	.L18
	movq	(%rbx), %rbx
	cmpl	$2, %eax
	jne	.L7
	cmpl	$1, %ebp
	je	.L19
.L7:
	subq	24(%rsp), %rbx
.L6:
	movq	104(%rsp), %rdi
	leaq	120(%rsp), %rax
	cmpq	%rax, %rdi
	je	.L8
	movq	120(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L8:
	movq	40(%rsp), %rdi
	leaq	56(%rsp), %rax
	cmpq	%rax, %rdi
	je	.L9
	movq	56(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L9:
	movq	136(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L20
	addq	$152, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movq	%rbx, %rax
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L18:
	.cfi_restore_state
	movq	16(%rsp), %rbx
	jmp	.L6
	.p2align 4,,10
	.p2align 3
.L19:
	subq	88(%rsp), %rbx
	jmp	.L6
.L20:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE5858:
	.size	_ZNKSt6chrono9time_zone6to_sysINS_8durationIlSt5ratioILl1ELl1EEEEEENS_10time_pointINS_3_V212system_clockENSt11common_typeIJT_S5_EE4typeEEERKNS6_INS_7local_tESA_EENS_6chooseE, .-_ZNKSt6chrono9time_zone6to_sysINS_8durationIlSt5ratioILl1ELl1EEEEEENS_10time_pointINS_3_V212system_clockENSt11common_typeIJT_S5_EE4typeEEERKNS6_INS_7local_tESA_EENS_6chooseE
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv, @function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv:
.LFB5916:
	.cfi_startproc
	endbr64
	movq	(%rdi), %rax
	leaq	16(%rdi), %rdx
	cmpq	%rdx, %rax
	je	.L21
	movq	16(%rdi), %rsi
	movq	%rax, %rdi
	addq	$1, %rsi
	jmp	_ZdlPvm@PLT
	.p2align 4,,10
	.p2align 3
.L21:
	ret
	.cfi_endproc
.LFE5916:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	"skipped"
.LC2:
	.string	"unique"
.LC3:
	.string	"ambiguous"
.LC4:
	.string	"%s %lld is %s\n"
.LC5:
	.string	" first"
.LC6:
	.string	" second"
.LC7:
	.string	" earliest %lld, latest %lld\n"
	.section	.text.unlikely,"ax",@progbits
.LCOLDB8:
	.text
.LHOTB8:
	.p2align 4
	.type	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIlSt5ratioILl1ELl1EEEEEE, @function
_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIlSt5ratioILl1ELl1EEEEEE:
.LFB5335:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA5335
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$160, %rsp
	.cfi_def_cfa_offset 192
	movq	%rsi, 8(%rsp)
	movq	%fs:40, %rax
	movq	%rax, 152(%rsp)
	xorl	%eax, %eax
	call	strlen@PLT
	movq	%rbp, %rsi
	movq	%rax, %rdi
.LEHB0:
	call	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE@PLT
	movq	8(%rsp), %r12
	leaq	16(%rsp), %rdi
	movq	%rax, %rsi
	movq	%rax, %rbx
	movq	%r12, %rdx
	call	_ZNKSt6chrono9time_zone17_M_get_local_infoENS_10time_pointINS_7local_tENS_8durationIlSt5ratioILl1ELl1EEEEEE@PLT
.LEHE0:
	movl	16(%rsp), %eax
	leaq	.LC2(%rip), %r8
	testl	%eax, %eax
	je	.L24
	cmpl	$2, %eax
	leaq	.LC1(%rip), %r8
	leaq	.LC3(%rip), %rax
	cmove	%rax, %r8
.L24:
	movq	%r12, %rcx
	movq	%rbp, %rdx
	movl	$2, %edi
	leaq	.LC4(%rip), %rsi
	xorl	%eax, %eax
.LEHB1:
	call	__printf_chk@PLT
	leaq	24(%rsp), %rsi
	leaq	.LC5(%rip), %rdi
	call	_ZL4showPKcRKNSt6chrono8sys_infoE
	movl	16(%rsp), %eax
	testl	%eax, %eax
	je	.L27
	leaq	88(%rsp), %rsi
	leaq	.LC6(%rip), %rdi
	call	_ZL4showPKcRKNSt6chrono8sys_infoE
.L27:
	leaq	8(%rsp), %r12
	movl	$1, %edx
	movq	%rbx, %rdi
	movq	%r12, %rsi
	call	_ZNKSt6chrono9time_zone6to_sysINS_8durationIlSt5ratioILl1ELl1EEEEEENS_10time_pointINS_3_V212system_clockENSt11common_typeIJT_S5_EE4typeEEERKNS6_INS_7local_tESA_EENS_6chooseE
	xorl	%edx, %edx
	movq	%r12, %rsi
	movq	%rbx, %rdi
	movq	%rax, %rbp
	call	_ZNKSt6chrono9time_zone6to_sysINS_8durationIlSt5ratioILl1ELl1EEEEEENS_10time_pointINS_3_V212system_clockENSt11common_typeIJT_S5_EE4typeEEERKNS6_INS_7local_tESA_EENS_6chooseE
	movq	%rax, %rdx
	movq	%rbp, %rcx
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	.LC7(%rip), %rsi
	call	__printf_chk@PLT
.LEHE1:
	leaq	120(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	56(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	152(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L39
	addq	$160, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L39:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
.L33:
	endbr64
	movq	%rax, %rbx
	jmp	.L28
	.globl	__gxx_personality_v0
	.section	.gcc_except_table,"a",@progbits
.LLSDA5335:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5335-.LLSDACSB5335
.LLSDACSB5335:
	.uleb128 .LEHB0-.LFB5335
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB5335
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L33-.LFB5335
	.uleb128 0
.LLSDACSE5335:
	.text
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC5335
	.type	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIlSt5ratioILl1ELl1EEEEEE.cold, @function
_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIlSt5ratioILl1ELl1EEEEEE.cold:
.LFSB5335:
.L28:
	.cfi_def_cfa_offset 192
	.cfi_offset 3, -32
	.cfi_offset 6, -24
	.cfi_offset 12, -16
	leaq	120(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	56(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	152(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L40
	movq	%rbx, %rdi
.LEHB2:
	call	_Unwind_Resume@PLT
.LEHE2:
.L40:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE5335:
	.section	.gcc_except_table
.LLSDAC5335:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC5335-.LLSDACSBC5335
.LLSDACSBC5335:
	.uleb128 .LEHB2-.LCOLDB8
	.uleb128 .LEHE2-.LEHB2
	.uleb128 0
	.uleb128 0
.LLSDACSEC5335:
	.section	.text.unlikely
	.text
	.size	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIlSt5ratioILl1ELl1EEEEEE, .-_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIlSt5ratioILl1ELl1EEEEEE
	.section	.text.unlikely
	.size	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIlSt5ratioILl1ELl1EEEEEE.cold, .-_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIlSt5ratioILl1ELl1EEEEEE.cold
.LCOLDE8:
	.text
.LHOTE8:
	.section	.rodata.str1.1
.LC9:
	.string	"one list"
.LC10:
	.string	"two lists"
.LC11:
	.string	"many zones"
.LC12:
	.string	"few zones"
.LC13:
	.string	"America/New_York"
.LC14:
	.string	"Europe/London"
.LC15:
	.string	"Asia/Kolkata"
.LC16:
	.string	"Australia/Lord_Howe"
.LC17:
	.string	"Etc/UTC"
.LC18:
	.string	"Asia/Ho_Chi_Minh"
.LC19:
	.string	"US/Pacific"
	.section	.rodata.str1.8
	.align 8
.LC20:
	.string	"basic_string: construction from null is not valid"
	.section	.rodata.str1.1
.LC21:
	.string	"basic_string::_M_create"
.LC22:
	.string	"Africa/Accra"
.LC23:
	.string	"Accra 1914"
.LC24:
	.string	"America/Adak"
.LC25:
	.string	"Adak 1983"
	.section	.rodata.str1.8
	.align 8
.LC26:
	.string	"America/Argentina/Buenos_Aires"
	.section	.rodata.str1.1
.LC27:
	.string	"Buenos Aires 1999"
.LC28:
	.string	"London 1850"
.LC29:
	.string	"Europe/Paris"
.LC30:
	.string	"Mars/Olympus"
	.section	.rodata.str1.8
	.align 8
.LC31:
	.string	"%d leap seconds, the last on %lld\n"
	.section	.rodata.str1.1
.LC32:
	.string	"%s, %s\n"
.LC33:
	.string	"Asia/Tokyo"
.LC34:
	.string	"Tokyo %lld\n"
	.section	.text.unlikely
.LCOLDB37:
	.section	.text.startup,"ax",@progbits
.LHOTB37:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB5343:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA5343
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	leaq	.LC15(%rip), %rcx
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r15
	pushq	%r14
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	leaq	-136(%rbp), %r15
	leaq	-128(%rbp), %r14
	pushq	%r13
	.cfi_offset 13, -40
	leaq	-208(%rbp), %r13
	pushq	%r12
	pushq	%rbx
	subq	$200, %rsp
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	movq	.LC35(%rip), %xmm0
	movq	%fs:40, %rax
	movq	%rax, -56(%rbp)
	xorl	%eax, %eax
	leaq	.LC16(%rip), %rax
	movhps	.LC36(%rip), %xmm0
	movq	%rax, %xmm1
	leaq	.LC18(%rip), %rax
	movaps	%xmm0, -192(%rbp)
	movq	%rcx, %xmm0
	leaq	.LC17(%rip), %rcx
	movq	%rax, %xmm2
	punpcklqdq	%xmm1, %xmm0
	leaq	.LC19(%rip), %rax
	movaps	%xmm0, -176(%rbp)
	movq	%rcx, %xmm0
	movq	%rax, -144(%rbp)
	punpcklqdq	%xmm2, %xmm0
	leaq	-192(%rbp), %rax
	movq	%rax, -232(%rbp)
	movaps	%xmm0, -160(%rbp)
	jmp	.L55
	.p2align 4,,10
	.p2align 3
.L44:
	cmpq	$1, %rbx
	jne	.L50
	movzbl	(%r12), %eax
	movb	%al, -208(%rbp)
.L52:
	movq	%r13, %rax
.L51:
	movq	%rbx, -216(%rbp)
	leaq	.LC0(%rip), %rsi
	movl	$2, %edi
	movb	$0, (%rax,%rbx)
	movq	-104(%rbp), %rax
	movl	-112(%rbp), %r9d
	movq	-120(%rbp), %r8
	pushq	-96(%rbp)
	movq	-128(%rbp), %rcx
	pushq	%rax
	xorl	%eax, %eax
	movq	-224(%rbp), %rdx
.LEHB3:
	.cfi_escape 0x2e,0x10
	call	__printf_chk@PLT
.LEHE3:
	movq	-224(%rbp), %rdi
	popq	%rax
	popq	%rdx
	cmpq	%r13, %rdi
	je	.L53
	movq	-208(%rbp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L53:
	movq	-96(%rbp), %rdi
	leaq	-80(%rbp), %rbx
	cmpq	%rbx, %rdi
	je	.L54
	movq	-80(%rbp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L54:
	addq	$8, -232(%rbp)
	movq	-232(%rbp), %rax
	cmpq	%rax, %r15
	je	.L105
.L55:
	movq	-232(%rbp), %rax
	movq	(%rax), %rbx
	movq	%rbx, %rdi
	call	strlen@PLT
	movq	%rbx, %rsi
	movq	%rax, %rdi
.LEHB4:
	call	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE@PLT
	movl	$1720094400, %edx
	movq	%r14, %rdi
	movq	%rax, %r12
	movq	%rax, %rsi
	call	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIlSt5ratioILl1ELl1EEEEEE@PLT
.LEHE4:
	movq	8(%r12), %rbx
	movq	(%r12), %r12
	movq	%r13, -224(%rbp)
	testq	%r12, %r12
	jne	.L42
	testq	%rbx, %rbx
	jne	.L106
.L42:
	cmpq	$15, %rbx
	jbe	.L44
	testq	%rbx, %rbx
	js	.L107
	movq	%rbx, %rdi
	addq	$1, %rdi
	js	.L108
.LEHB5:
	.cfi_escape 0x2e,0
	call	_Znwm@PLT
.LEHE5:
	movq	%rax, -224(%rbp)
	movq	%rax, %rdi
	movq	%rbx, -208(%rbp)
.L49:
	movq	%rbx, %rdx
	movq	%r12, %rsi
	call	memcpy@PLT
	movq	-224(%rbp), %rax
	jmp	.L51
	.p2align 4,,10
	.p2align 3
.L50:
	testq	%rbx, %rbx
	je	.L52
	movq	%r13, %rdi
	jmp	.L49
	.p2align 4,,10
	.p2align 3
.L105:
	movl	$12, %edi
	leaq	.LC22(%rip), %rsi
.LEHB6:
	call	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE@PLT
	movq	%r14, %rdi
	movq	$-1767225600, %rdx
	movq	%rax, %rsi
	call	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIlSt5ratioILl1ELl1EEEEEE@PLT
.LEHE6:
	movq	%r14, %rsi
	leaq	.LC23(%rip), %rdi
.LEHB7:
	call	_ZL4showPKcRKNSt6chrono8sys_infoE
.LEHE7:
	leaq	-96(%rbp), %r15
	movq	%r15, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$12, %edi
	leaq	.LC24(%rip), %rsi
.LEHB8:
	call	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE@PLT
	movq	%r14, %rdi
	movl	$436363200, %edx
	movq	%rax, %rsi
	call	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIlSt5ratioILl1ELl1EEEEEE@PLT
.LEHE8:
	movq	%r14, %rsi
	leaq	.LC25(%rip), %rdi
.LEHB9:
	call	_ZL4showPKcRKNSt6chrono8sys_infoE
.LEHE9:
	movq	%r15, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$30, %edi
	leaq	.LC26(%rip), %rsi
.LEHB10:
	call	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE@PLT
	movq	%r14, %rdi
	movl	$938919600, %edx
	movq	%rax, %rsi
	call	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIlSt5ratioILl1ELl1EEEEEE@PLT
.LEHE10:
	movq	%r14, %rsi
	leaq	.LC27(%rip), %rdi
.LEHB11:
	call	_ZL4showPKcRKNSt6chrono8sys_infoE
.LEHE11:
	movq	%r15, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$13, %edi
	leaq	.LC14(%rip), %rsi
.LEHB12:
	call	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE@PLT
	movq	%r14, %rdi
	movabsq	$-3786825600, %rdx
	movq	%rax, %rsi
	call	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIlSt5ratioILl1ELl1EEEEEE@PLT
.LEHE12:
	movq	%r14, %rsi
	leaq	.LC28(%rip), %rdi
.LEHB13:
	call	_ZL4showPKcRKNSt6chrono8sys_infoE
.LEHE13:
	movq	%r15, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$1710037800, %esi
	leaq	.LC13(%rip), %rdi
.LEHB14:
	call	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIlSt5ratioILl1ELl1EEEEEE
	movl	$1730597400, %esi
	leaq	.LC13(%rip), %rdi
	call	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIlSt5ratioILl1ELl1EEEEEE
	movl	$1717200000, %esi
	leaq	.LC29(%rip), %rdi
	call	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIlSt5ratioILl1ELl1EEEEEE
.LEHE14:
	movl	$12, %edi
	leaq	.LC30(%rip), %rsi
.LEHB15:
	call	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE@PLT
.LEHE15:
.L73:
.LEHB16:
	call	_ZNSt6chrono8get_tzdbEv@PLT
	leaq	.LC31(%rip), %rsi
	movl	$2, %edi
	movq	88(%rax), %rdx
	movq	%rax, %r15
	movq	-8(%rdx), %rax
	movq	%rax, %rcx
	negq	%rcx
	cmovs	%rax, %rcx
	subq	80(%r15), %rdx
	xorl	%eax, %eax
	sarq	$3, %rdx
	call	__printf_chk@PLT
	call	_ZNSt6chrono13get_tzdb_listEv@PLT
	movq	%rax, %rdi
	call	_ZNKSt6chrono9tzdb_list5frontEv@PLT
	leaq	.LC10(%rip), %rcx
	movl	$2, %edi
	leaq	.LC12(%rip), %rdx
	cmpq	%rax, %r15
	leaq	.LC9(%rip), %rax
	leaq	.LC32(%rip), %rsi
	cmove	%rax, %rcx
	movq	40(%r15), %rax
	subq	32(%r15), %rax
	cmpq	$12001, %rax
	leaq	.LC11(%rip), %rax
	cmovnb	%rax, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	$10, %edi
	leaq	.LC33(%rip), %rsi
	call	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE@PLT
	movq	%r14, %rdi
	movl	$1720094400, %edx
	movq	%rax, %rsi
	call	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIlSt5ratioILl1ELl1EEEEEE@PLT
	movq	-112(%rbp), %rax
	movq	-96(%rbp), %rdi
	addq	$1720094400, %rax
	movq	%rax, %r14
	cmpq	%rbx, %rdi
	je	.L58
	movq	-80(%rbp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L58:
	xorl	%eax, %eax
	movq	%r14, %rdx
	movl	$2, %edi
	leaq	.LC34(%rip), %rsi
	call	__printf_chk@PLT
.LEHE16:
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L97
	leaq	-40(%rbp), %rsp
	xorl	%eax, %eax
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L108:
	.cfi_restore_state
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L97
.LEHB17:
	call	_ZSt17__throw_bad_allocv@PLT
.L106:
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L97
	leaq	.LC20(%rip), %rdi
	call	_ZSt19__throw_logic_errorPKc@PLT
.L97:
	call	__stack_chk_fail@PLT
.L107:
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L97
	leaq	.LC21(%rip), %rdi
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE17:
.L80:
	endbr64
	movq	%rax, %rbx
	jmp	.L59
.L81:
	endbr64
	movq	%rax, %rbx
	jmp	.L62
.L85:
	endbr64
	movq	%rax, %rdi
	movq	%rdx, %rax
	jmp	.L70
.L79:
	endbr64
	movq	%rax, %rbx
	jmp	.L62
.L84:
	endbr64
	movq	%rax, %rbx
	jmp	.L68
.L83:
	endbr64
	movq	%rax, %rbx
	jmp	.L68
.L82:
	endbr64
	movq	%rax, %rbx
	jmp	.L68
	.section	.gcc_except_table
	.align 4
.LLSDA5343:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT5343-.LLSDATTD5343
.LLSDATTD5343:
	.byte	0x1
	.uleb128 .LLSDACSE5343-.LLSDACSB5343
.LLSDACSB5343:
	.uleb128 .LEHB3-.LFB5343
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L80-.LFB5343
	.uleb128 0
	.uleb128 .LEHB4-.LFB5343
	.uleb128 .LEHE4-.LEHB4
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB5-.LFB5343
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L79-.LFB5343
	.uleb128 0
	.uleb128 .LEHB6-.LFB5343
	.uleb128 .LEHE6-.LEHB6
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB7-.LFB5343
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L81-.LFB5343
	.uleb128 0
	.uleb128 .LEHB8-.LFB5343
	.uleb128 .LEHE8-.LEHB8
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB9-.LFB5343
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L82-.LFB5343
	.uleb128 0
	.uleb128 .LEHB10-.LFB5343
	.uleb128 .LEHE10-.LEHB10
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB11-.LFB5343
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L83-.LFB5343
	.uleb128 0
	.uleb128 .LEHB12-.LFB5343
	.uleb128 .LEHE12-.LEHB12
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB13-.LFB5343
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L84-.LFB5343
	.uleb128 0
	.uleb128 .LEHB14-.LFB5343
	.uleb128 .LEHE14-.LEHB14
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB15-.LFB5343
	.uleb128 .LEHE15-.LEHB15
	.uleb128 .L85-.LFB5343
	.uleb128 0x1
	.uleb128 .LEHB16-.LFB5343
	.uleb128 .LEHE16-.LEHB16
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB17-.LFB5343
	.uleb128 .LEHE17-.LEHB17
	.uleb128 .L79-.LFB5343
	.uleb128 0
.LLSDACSE5343:
	.byte	0x1
	.byte	0
	.align 4
	.long	DW.ref._ZTISt13runtime_error-.
.LLSDATT5343:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC5343
	.type	main.cold, @function
main.cold:
.LFSB5343:
.L59:
	.cfi_def_cfa 6, 16
	.cfi_offset 3, -56
	.cfi_offset 6, -16
	.cfi_offset 12, -48
	.cfi_offset 13, -40
	.cfi_offset 14, -32
	.cfi_offset 15, -24
	leaq	-224(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L62:
	leaq	-96(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L100
.L75:
	movq	%rbx, %rdi
.L101:
.LEHB18:
	call	_Unwind_Resume@PLT
.LEHE18:
.L70:
	subq	$1, %rax
	jne	.L109
	call	__cxa_begin_catch@PLT
	movq	%rax, %rdi
	movq	(%rax), %rax
	call	*16(%rax)
	movq	%rax, %rdi
.LEHB19:
	call	puts@PLT
.LEHE19:
	call	__cxa_end_catch@PLT
	jmp	.L73
.L86:
	endbr64
	movq	%rax, %rbx
	call	__cxa_end_catch@PLT
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	je	.L75
.L100:
	call	__stack_chk_fail@PLT
.L109:
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	je	.L101
	jmp	.L100
.L68:
	movq	%r15, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	je	.L75
	jmp	.L100
	.cfi_endproc
.LFE5343:
	.section	.gcc_except_table
	.align 4
.LLSDAC5343:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATTC5343-.LLSDATTDC5343
.LLSDATTDC5343:
	.byte	0x1
	.uleb128 .LLSDACSEC5343-.LLSDACSBC5343
.LLSDACSBC5343:
	.uleb128 .LEHB18-.LCOLDB37
	.uleb128 .LEHE18-.LEHB18
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB19-.LCOLDB37
	.uleb128 .LEHE19-.LEHB19
	.uleb128 .L86-.LCOLDB37
	.uleb128 0
.LLSDACSEC5343:
	.byte	0x1
	.byte	0
	.align 4
	.long	DW.ref._ZTISt13runtime_error-.
.LLSDATTC5343:
	.section	.text.unlikely
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE37:
	.section	.text.startup
.LHOTE37:
	.section	.data.rel.ro.local,"aw"
	.align 8
.LC35:
	.quad	.LC13
	.align 8
.LC36:
	.quad	.LC14
	.hidden	DW.ref._ZTISt13runtime_error
	.weak	DW.ref._ZTISt13runtime_error
	.section	.data.rel.local.DW.ref._ZTISt13runtime_error,"awG",@progbits,DW.ref._ZTISt13runtime_error,comdat
	.align 8
	.type	DW.ref._ZTISt13runtime_error, @object
	.size	DW.ref._ZTISt13runtime_error, 8
DW.ref._ZTISt13runtime_error:
	.quad	_ZTISt13runtime_error
	.hidden	DW.ref.__gxx_personality_v0
	.weak	DW.ref.__gxx_personality_v0
	.section	.data.rel.local.DW.ref.__gxx_personality_v0,"awG",@progbits,DW.ref.__gxx_personality_v0,comdat
	.align 8
	.type	DW.ref.__gxx_personality_v0, @object
	.size	DW.ref.__gxx_personality_v0, 8
DW.ref.__gxx_personality_v0:
	.quad	__gxx_personality_v0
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
