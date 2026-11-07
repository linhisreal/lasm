# exit: 0
	.text
	.syntax unified
	.eabi_attribute	67, "2.09"	@ Tag_conformance
	.eabi_attribute	6, 10	@ Tag_CPU_arch
	.eabi_attribute	7, 65	@ Tag_CPU_arch_profile
	.eabi_attribute	8, 1	@ Tag_ARM_ISA_use
	.eabi_attribute	9, 2	@ Tag_THUMB_ISA_use
	.fpu	vfpv3-d16
	.eabi_attribute	34, 1	@ Tag_CPU_unaligned_access
	.eabi_attribute	15, 1	@ Tag_ABI_PCS_RW_data
	.eabi_attribute	16, 1	@ Tag_ABI_PCS_RO_data
	.eabi_attribute	17, 2	@ Tag_ABI_PCS_GOT_use
	.eabi_attribute	20, 1	@ Tag_ABI_FP_denormal
	.eabi_attribute	21, 0	@ Tag_ABI_FP_exceptions
	.eabi_attribute	23, 3	@ Tag_ABI_FP_number_model
	.eabi_attribute	24, 1	@ Tag_ABI_align_needed
	.eabi_attribute	25, 1	@ Tag_ABI_align_preserved
	.eabi_attribute	28, 1	@ Tag_ABI_VFP_args
	.eabi_attribute	38, 1	@ Tag_ABI_FP_16bit_format
	.eabi_attribute	18, 4	@ Tag_ABI_PCS_wchar_t
	.eabi_attribute	26, 2	@ Tag_ABI_enum_size
	.eabi_attribute	14, 0	@ Tag_ABI_PCS_R9_use
	.file	"standard_streams.c"
	.file	0 "/src" "standard_streams.c" md5 0x4b120b019dfdd847011b6382a7da20e6
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
.Lfunc_begin0:
	.loc	0 3 0                           @ standard_streams.c:3:0
	.fnstart
	.cfi_sections .debug_frame
	.cfi_startproc
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset lr, -4
	.cfi_offset r4, -8
.Ltmp0:
	.loc	0 3 24 prologue_end             @ standard_streams.c:3:24
	ldr	r0, .LCPI0_0
.LPC0_0:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	.loc	0 3 18 is_stmt 0                @ standard_streams.c:3:18
	bl	fgetc
.Ltmp1:
	.loc	0 3 31                          @ standard_streams.c:3:31
	ldr	r1, .LCPI0_1
	.loc	0 3 18                          @ standard_streams.c:3:18
	mov	r2, r0
.Ltmp2:
	@DEBUG_VALUE: main:c <- $r2
	.loc	0 3 39                          @ standard_streams.c:3:39
	ldr	r4, .LCPI0_2
	.loc	0 3 31                          @ standard_streams.c:3:31
.LPC0_1:
	add	r1, pc, r1
	.loc	0 3 39                          @ standard_streams.c:3:39
.LPC0_2:
	ldr	r4, [pc, r4]
	ldr	r0, [r4]
	.loc	0 3 31                          @ standard_streams.c:3:31
	bl	fprintf
.Ltmp3:
	.loc	0 3 68                          @ standard_streams.c:3:68
	ldr	r3, [r4]
	.loc	0 3 56                          @ standard_streams.c:3:56
	mov	r1, #2
	ldr	r0, .LCPI0_3
	mov	r2, #1
.LPC0_3:
	add	r0, pc, r0
	bl	fwrite
.Ltmp4:
	.loc	0 3 76                          @ standard_streams.c:3:76
	mov	r0, #0
	.loc	0 3 76 epilogue_begin           @ standard_streams.c:3:76
	pop	{r4, pc}
.Ltmp5:
	.p2align	2
@ %bb.1:
	.loc	0 0 76                          @ standard_streams.c:0:76
.LCPI0_0:
.Ltmp6:
	.long	stdin(GOT_PREL)-((.LPC0_0+8)-.Ltmp6)
.LCPI0_1:
	.long	.L.str-(.LPC0_1+8)
.LCPI0_2:
.Ltmp7:
	.long	stdout(GOT_PREL)-((.LPC0_2+8)-.Ltmp7)
.LCPI0_3:
	.long	.L.str.1-(.LPC0_3+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%d\n"
	.size	.L.str, 4

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"x\n"
	.size	.L.str.1, 3

	.section	.debug_loclists,"",%progbits
	.long	.Ldebug_list_header_end0-.Ldebug_list_header_start0 @ Length
.Ldebug_list_header_start0:
	.short	5                               @ Version
	.byte	4                               @ Address size
	.byte	0                               @ Segment selector size
	.long	1                               @ Offset entry count
.Lloclists_table_base0:
	.long	.Ldebug_loc0-.Lloclists_table_base0
.Ldebug_loc0:
	.byte	4                               @ DW_LLE_offset_pair
	.uleb128 .Ltmp2-.Lfunc_begin0           @   starting offset
	.uleb128 .Ltmp3-.Lfunc_begin0           @   ending offset
	.byte	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.byte	0                               @ DW_LLE_end_of_list
.Ldebug_list_header_end0:
	.section	.debug_abbrev,"",%progbits
	.byte	1                               @ Abbreviation Code
	.byte	17                              @ DW_TAG_compile_unit
	.byte	1                               @ DW_CHILDREN_yes
	.byte	37                              @ DW_AT_producer
	.byte	37                              @ DW_FORM_strx1
	.byte	19                              @ DW_AT_language
	.byte	5                               @ DW_FORM_data2
	.byte	3                               @ DW_AT_name
	.byte	37                              @ DW_FORM_strx1
	.byte	114                             @ DW_AT_str_offsets_base
	.byte	23                              @ DW_FORM_sec_offset
	.byte	16                              @ DW_AT_stmt_list
	.byte	23                              @ DW_FORM_sec_offset
	.byte	27                              @ DW_AT_comp_dir
	.byte	37                              @ DW_FORM_strx1
	.byte	17                              @ DW_AT_low_pc
	.byte	27                              @ DW_FORM_addrx
	.byte	18                              @ DW_AT_high_pc
	.byte	6                               @ DW_FORM_data4
	.byte	115                             @ DW_AT_addr_base
	.byte	23                              @ DW_FORM_sec_offset
	.ascii	"\214\001"                      @ DW_AT_loclists_base
	.byte	23                              @ DW_FORM_sec_offset
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	2                               @ Abbreviation Code
	.byte	52                              @ DW_TAG_variable
	.byte	0                               @ DW_CHILDREN_no
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	58                              @ DW_AT_decl_file
	.byte	11                              @ DW_FORM_data1
	.byte	59                              @ DW_AT_decl_line
	.byte	11                              @ DW_FORM_data1
	.byte	2                               @ DW_AT_location
	.byte	24                              @ DW_FORM_exprloc
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	3                               @ Abbreviation Code
	.byte	1                               @ DW_TAG_array_type
	.byte	1                               @ DW_CHILDREN_yes
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	4                               @ Abbreviation Code
	.byte	33                              @ DW_TAG_subrange_type
	.byte	0                               @ DW_CHILDREN_no
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	55                              @ DW_AT_count
	.byte	11                              @ DW_FORM_data1
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	5                               @ Abbreviation Code
	.byte	36                              @ DW_TAG_base_type
	.byte	0                               @ DW_CHILDREN_no
	.byte	3                               @ DW_AT_name
	.byte	37                              @ DW_FORM_strx1
	.byte	62                              @ DW_AT_encoding
	.byte	11                              @ DW_FORM_data1
	.byte	11                              @ DW_AT_byte_size
	.byte	11                              @ DW_FORM_data1
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	6                               @ Abbreviation Code
	.byte	36                              @ DW_TAG_base_type
	.byte	0                               @ DW_CHILDREN_no
	.byte	3                               @ DW_AT_name
	.byte	37                              @ DW_FORM_strx1
	.byte	11                              @ DW_AT_byte_size
	.byte	11                              @ DW_FORM_data1
	.byte	62                              @ DW_AT_encoding
	.byte	11                              @ DW_FORM_data1
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	7                               @ Abbreviation Code
	.byte	46                              @ DW_TAG_subprogram
	.byte	1                               @ DW_CHILDREN_yes
	.byte	17                              @ DW_AT_low_pc
	.byte	27                              @ DW_FORM_addrx
	.byte	18                              @ DW_AT_high_pc
	.byte	6                               @ DW_FORM_data4
	.byte	64                              @ DW_AT_frame_base
	.byte	24                              @ DW_FORM_exprloc
	.byte	122                             @ DW_AT_call_all_calls
	.byte	25                              @ DW_FORM_flag_present
	.byte	3                               @ DW_AT_name
	.byte	37                              @ DW_FORM_strx1
	.byte	58                              @ DW_AT_decl_file
	.byte	11                              @ DW_FORM_data1
	.byte	59                              @ DW_AT_decl_line
	.byte	11                              @ DW_FORM_data1
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	63                              @ DW_AT_external
	.byte	25                              @ DW_FORM_flag_present
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	8                               @ Abbreviation Code
	.byte	52                              @ DW_TAG_variable
	.byte	0                               @ DW_CHILDREN_no
	.byte	2                               @ DW_AT_location
	.byte	34                              @ DW_FORM_loclistx
	.byte	3                               @ DW_AT_name
	.byte	37                              @ DW_FORM_strx1
	.byte	58                              @ DW_AT_decl_file
	.byte	11                              @ DW_FORM_data1
	.byte	59                              @ DW_AT_decl_line
	.byte	11                              @ DW_FORM_data1
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	9                               @ Abbreviation Code
	.byte	72                              @ DW_TAG_call_site
	.byte	0                               @ DW_CHILDREN_no
	.byte	127                             @ DW_AT_call_origin
	.byte	19                              @ DW_FORM_ref4
	.byte	125                             @ DW_AT_call_return_pc
	.byte	27                              @ DW_FORM_addrx
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	10                              @ Abbreviation Code
	.byte	46                              @ DW_TAG_subprogram
	.byte	1                               @ DW_CHILDREN_yes
	.byte	3                               @ DW_AT_name
	.byte	37                              @ DW_FORM_strx1
	.byte	58                              @ DW_AT_decl_file
	.byte	11                              @ DW_FORM_data1
	.byte	59                              @ DW_AT_decl_line
	.byte	11                              @ DW_FORM_data1
	.byte	39                              @ DW_AT_prototyped
	.byte	25                              @ DW_FORM_flag_present
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	60                              @ DW_AT_declaration
	.byte	25                              @ DW_FORM_flag_present
	.byte	63                              @ DW_AT_external
	.byte	25                              @ DW_FORM_flag_present
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	11                              @ Abbreviation Code
	.byte	5                               @ DW_TAG_formal_parameter
	.byte	0                               @ DW_CHILDREN_no
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	12                              @ Abbreviation Code
	.byte	15                              @ DW_TAG_pointer_type
	.byte	0                               @ DW_CHILDREN_no
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	13                              @ Abbreviation Code
	.byte	22                              @ DW_TAG_typedef
	.byte	0                               @ DW_CHILDREN_no
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	3                               @ DW_AT_name
	.byte	37                              @ DW_FORM_strx1
	.byte	58                              @ DW_AT_decl_file
	.byte	11                              @ DW_FORM_data1
	.byte	59                              @ DW_AT_decl_line
	.byte	11                              @ DW_FORM_data1
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	14                              @ Abbreviation Code
	.byte	19                              @ DW_TAG_structure_type
	.byte	0                               @ DW_CHILDREN_no
	.byte	3                               @ DW_AT_name
	.byte	37                              @ DW_FORM_strx1
	.byte	60                              @ DW_AT_declaration
	.byte	25                              @ DW_FORM_flag_present
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	15                              @ Abbreviation Code
	.byte	24                              @ DW_TAG_unspecified_parameters
	.byte	0                               @ DW_CHILDREN_no
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	16                              @ Abbreviation Code
	.byte	38                              @ DW_TAG_const_type
	.byte	0                               @ DW_CHILDREN_no
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	0                               @ EOM(3)
	.section	.debug_info,"",%progbits
.Lcu_begin0:
	.long	.Ldebug_info_end0-.Ldebug_info_start0 @ Length of Unit
.Ldebug_info_start0:
	.short	5                               @ DWARF version number
	.byte	1                               @ DWARF Unit Type
	.byte	4                               @ Address Size (in bytes)
	.long	.debug_abbrev                   @ Offset Into Abbrev. Section
	.byte	1                               @ Abbrev [1] 0xc:0xb4 DW_TAG_compile_unit
	.byte	0                               @ DW_AT_producer
	.short	29                              @ DW_AT_language
	.byte	1                               @ DW_AT_name
	.long	.Lstr_offsets_base0             @ DW_AT_str_offsets_base
	.long	.Lline_table_start0             @ DW_AT_stmt_list
	.byte	2                               @ DW_AT_comp_dir
	.byte	2                               @ DW_AT_low_pc
	.long	.Lfunc_end0-.Lfunc_begin0       @ DW_AT_high_pc
	.long	.Laddr_table_base0              @ DW_AT_addr_base
	.long	.Lloclists_table_base0          @ DW_AT_loclists_base
	.byte	2                               @ Abbrev [2] 0x27:0xa DW_TAG_variable
	.long	49                              @ DW_AT_type
	.byte	0                               @ DW_AT_decl_file
	.byte	3                               @ DW_AT_decl_line
	.byte	2                               @ DW_AT_location
	.byte	161
	.byte	0
	.byte	3                               @ Abbrev [3] 0x31:0xc DW_TAG_array_type
	.long	61                              @ DW_AT_type
	.byte	4                               @ Abbrev [4] 0x36:0x6 DW_TAG_subrange_type
	.long	65                              @ DW_AT_type
	.byte	4                               @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	5                               @ Abbrev [5] 0x3d:0x4 DW_TAG_base_type
	.byte	3                               @ DW_AT_name
	.byte	8                               @ DW_AT_encoding
	.byte	1                               @ DW_AT_byte_size
	.byte	6                               @ Abbrev [6] 0x41:0x4 DW_TAG_base_type
	.byte	4                               @ DW_AT_name
	.byte	8                               @ DW_AT_byte_size
	.byte	7                               @ DW_AT_encoding
	.byte	2                               @ Abbrev [2] 0x45:0xa DW_TAG_variable
	.long	79                              @ DW_AT_type
	.byte	0                               @ DW_AT_decl_file
	.byte	3                               @ DW_AT_decl_line
	.byte	2                               @ DW_AT_location
	.byte	161
	.byte	1
	.byte	3                               @ Abbrev [3] 0x4f:0xc DW_TAG_array_type
	.long	61                              @ DW_AT_type
	.byte	4                               @ Abbrev [4] 0x54:0x6 DW_TAG_subrange_type
	.long	65                              @ DW_AT_type
	.byte	3                               @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	7                               @ Abbrev [7] 0x5b:0x25 DW_TAG_subprogram
	.byte	2                               @ DW_AT_low_pc
	.long	.Lfunc_end0-.Lfunc_begin0       @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	93
                                        @ DW_AT_call_all_calls
	.byte	10                              @ DW_AT_name
	.byte	0                               @ DW_AT_decl_file
	.byte	3                               @ DW_AT_decl_line
	.long	142                             @ DW_AT_type
                                        @ DW_AT_external
	.byte	8                               @ Abbrev [8] 0x6a:0x9 DW_TAG_variable
	.byte	0                               @ DW_AT_location
	.byte	11                              @ DW_AT_name
	.byte	0                               @ DW_AT_decl_file
	.byte	3                               @ DW_AT_decl_line
	.long	142                             @ DW_AT_type
	.byte	9                               @ Abbrev [9] 0x73:0x6 DW_TAG_call_site
	.long	128                             @ DW_AT_call_origin
	.byte	3                               @ DW_AT_call_return_pc
	.byte	9                               @ Abbrev [9] 0x79:0x6 DW_TAG_call_site
	.long	161                             @ DW_AT_call_origin
	.byte	4                               @ DW_AT_call_return_pc
	.byte	0                               @ End Of Children Mark
	.byte	10                              @ Abbrev [10] 0x80:0xe DW_TAG_subprogram
	.byte	5                               @ DW_AT_name
	.byte	0                               @ DW_AT_decl_file
	.byte	2                               @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.long	142                             @ DW_AT_type
                                        @ DW_AT_declaration
                                        @ DW_AT_external
	.byte	11                              @ Abbrev [11] 0x88:0x5 DW_TAG_formal_parameter
	.long	146                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	5                               @ Abbrev [5] 0x8e:0x4 DW_TAG_base_type
	.byte	6                               @ DW_AT_name
	.byte	5                               @ DW_AT_encoding
	.byte	4                               @ DW_AT_byte_size
	.byte	12                              @ Abbrev [12] 0x92:0x5 DW_TAG_pointer_type
	.long	151                             @ DW_AT_type
	.byte	13                              @ Abbrev [13] 0x97:0x8 DW_TAG_typedef
	.long	159                             @ DW_AT_type
	.byte	8                               @ DW_AT_name
	.byte	0                               @ DW_AT_decl_file
	.byte	2                               @ DW_AT_decl_line
	.byte	14                              @ Abbrev [14] 0x9f:0x2 DW_TAG_structure_type
	.byte	7                               @ DW_AT_name
                                        @ DW_AT_declaration
	.byte	10                              @ Abbrev [10] 0xa1:0x14 DW_TAG_subprogram
	.byte	9                               @ DW_AT_name
	.byte	0                               @ DW_AT_decl_file
	.byte	2                               @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.long	142                             @ DW_AT_type
                                        @ DW_AT_declaration
                                        @ DW_AT_external
	.byte	11                              @ Abbrev [11] 0xa9:0x5 DW_TAG_formal_parameter
	.long	146                             @ DW_AT_type
	.byte	11                              @ Abbrev [11] 0xae:0x5 DW_TAG_formal_parameter
	.long	181                             @ DW_AT_type
	.byte	15                              @ Abbrev [15] 0xb3:0x1 DW_TAG_unspecified_parameters
	.byte	0                               @ End Of Children Mark
	.byte	12                              @ Abbrev [12] 0xb5:0x5 DW_TAG_pointer_type
	.long	186                             @ DW_AT_type
	.byte	16                              @ Abbrev [16] 0xba:0x5 DW_TAG_const_type
	.long	61                              @ DW_AT_type
	.byte	0                               @ End Of Children Mark
.Ldebug_info_end0:
	.section	.debug_str_offsets,"",%progbits
	.long	52                              @ Length of String Offsets Set
	.short	5
	.short	0
.Lstr_offsets_base0:
	.section	.debug_str,"MS",%progbits,1
.Linfo_string0:
	.byte	0                               @ string offset=0
.Linfo_string1:
	.asciz	"standard_streams.c"            @ string offset=1
.Linfo_string2:
	.asciz	"/src"                          @ string offset=20
.Linfo_string3:
	.asciz	"char"                          @ string offset=25
.Linfo_string4:
	.asciz	"__ARRAY_SIZE_TYPE__"           @ string offset=30
.Linfo_string5:
	.asciz	"fgetc"                         @ string offset=50
.Linfo_string6:
	.asciz	"int"                           @ string offset=56
.Linfo_string7:
	.asciz	"_IO_FILE"                      @ string offset=60
.Linfo_string8:
	.asciz	"FILE"                          @ string offset=69
.Linfo_string9:
	.asciz	"fprintf"                       @ string offset=74
.Linfo_string10:
	.asciz	"main"                          @ string offset=82
.Linfo_string11:
	.asciz	"c"                             @ string offset=87
	.section	.debug_str_offsets,"",%progbits
	.long	.Linfo_string0
	.long	.Linfo_string1
	.long	.Linfo_string2
	.long	.Linfo_string3
	.long	.Linfo_string4
	.long	.Linfo_string5
	.long	.Linfo_string6
	.long	.Linfo_string7
	.long	.Linfo_string8
	.long	.Linfo_string9
	.long	.Linfo_string10
	.long	.Linfo_string11
	.section	.debug_addr,"",%progbits
	.long	.Ldebug_addr_end0-.Ldebug_addr_start0 @ Length of contribution
.Ldebug_addr_start0:
	.short	5                               @ DWARF version number
	.byte	4                               @ Address size
	.byte	0                               @ Segment selector size
.Laddr_table_base0:
	.long	.L.str
	.long	.L.str.1
	.long	.Lfunc_begin0
	.long	.Ltmp1
	.long	.Ltmp3
.Ldebug_addr_end0:
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
	.section	.debug_line,"",%progbits
.Lline_table_start0:
