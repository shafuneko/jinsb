	.build_version ios, 15, 0	sdk_version 26, 5
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[TouchGuardWindow hitTest:withEvent:]
"-[TouchGuardWindow hitTest:withEvent:]": ; @"\01-[TouchGuardWindow hitTest:withEvent:]"
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception0
; %bb.0:
	pacibsp
	stp	d9, d8, [sp, #-48]!             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset b8, -40
	.cfi_offset b9, -48
	mov	x19, x2
	mov.16b	v8, v1
	mov.16b	v9, v0
	mov	x0, x2
	bl	_objc_retain
Ltmp0:
	mov.16b	v0, v9
	mov.16b	v1, v8
	bl	_tg_hit_test_point
Ltmp1:
; %bb.1:
	cbz	w0, LBB0_7
; %bb.2:
Lloh0:
	adrp	x8, _gRoot@PAGE
Lloh1:
	ldr	x20, [x8, _gRoot@PAGEOFF]
	mov	x0, x20
	bl	_objc_retain
	cbz	x20, LBB0_4
; %bb.3:
	mov	x0, x20
	bl	_objc_retain
LBB0_4:
	mov	x0, x20
	bl	_objc_release
	b	LBB0_8
LBB0_5:
Ltmp2:
	cmp	w1, #1
	b.ne	LBB0_9
; %bb.6:
                                        ; kill: def $w1 killed $w1 killed $x1
	bl	"-[TouchGuardWindow hitTest:withEvent:].cold.1"
LBB0_7:
	mov	x20, #0                         ; =0x0
LBB0_8:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #48               ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1916
	brk	#0xc471
Ltmp1916:
	b	_objc_autoreleaseReturnValue
LBB0_9:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh0, Lloh1
Lfunc_end0:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table0:
Lexception0:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase0-Lttbaseref0
Lttbaseref0:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end0-Lcst_begin0
Lcst_begin0:
	.uleb128 Lfunc_begin0-Lfunc_begin0      ; >> Call Site 1 <<
	.uleb128 Ltmp0-Lfunc_begin0             ;   Call between Lfunc_begin0 and Ltmp0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp0-Lfunc_begin0             ; >> Call Site 2 <<
	.uleb128 Ltmp1-Ltmp0                    ;   Call between Ltmp0 and Ltmp1
	.uleb128 Ltmp2-Lfunc_begin0             ;     jumps to Ltmp2
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Lfunc_end0-Ltmp1               ;   Call between Ltmp1 and Lfunc_end0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end0:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1917:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1917
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_hit_test_point
_tg_hit_test_point:                     ; @tg_hit_test_point
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception1
; %bb.0:
	pacibsp
	sub	sp, sp, #80
	stp	d11, d10, [sp, #16]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset b8, -40
	.cfi_offset b9, -48
	.cfi_offset b10, -56
	.cfi_offset b11, -64
	mov.16b	v8, v1
	mov.16b	v9, v0
Lloh2:
	adrp	x0, _gLock@PAGE
Lloh3:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_trylock
	cbz	w0, LBB1_2
; %bb.1:
	mov	w19, #0                         ; =0x0
	b	LBB1_11
LBB1_2:
Lloh4:
	adrp	x9, _gState@PAGE+2376
Lloh5:
	add	x9, x9, _gState@PAGEOFF+2376
	ldr	w8, [x9]
	ldr	d0, [x9, #96]
	fmov	d10, #1.00000000
	fadd	d0, d0, d10
	str	d0, [x9, #96]
	cmp	w8, #2
	b.eq	LBB1_8
; %bb.3:
	cmp	w8, #1
	b.ne	LBB1_7
; %bb.4:
	stp	d8, d9, [sp]
Lloh6:
	adrp	x8, _gState@PAGE+2428
Lloh7:
	add	x8, x8, _gState@PAGEOFF+2428
	ldp	w0, w1, [x8]
	ldur	d0, [x8, #12]
	ldur	d1, [x8, #20]
Ltmp3:
	add	x2, sp, #8
	mov	x3, sp
	mov.16b	v2, v9
	mov.16b	v3, v8
	bl	_tg_window_to_natural
Ltmp4:
; %bb.5:
Lloh8:
	adrp	x0, _gState@PAGE+40
Lloh9:
	add	x0, x0, _gState@PAGEOFF+40
	ldr	w1, [x0, #1536]
	ldp	d1, d0, [sp]
Ltmp5:
	bl	_tg_hit_any
Ltmp6:
; %bb.6:
	mov	x19, x0
	cbnz	w0, LBB1_9
LBB1_7:
	mov	w19, #0                         ; =0x0
	adrp	x8, _gState@PAGE+2488
	ldr	d0, [x8, _gState@PAGEOFF+2488]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2488]
	b	LBB1_10
LBB1_8:
	mov	w19, #1                         ; =0x1
LBB1_9:
	adrp	x8, _gState@PAGE+2480
	ldr	d0, [x8, _gState@PAGEOFF+2480]
	fadd	d0, d0, d10
	str	d0, [x8, _gState@PAGEOFF+2480]
LBB1_10:
Lloh10:
	adrp	x0, _gLock@PAGE
Lloh11:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
LBB1_11:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	retab
LBB1_12:
Ltmp7:
	cmp	w1, #1
	b.ne	LBB1_14
; %bb.13:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w19, #0                         ; =0x0
	b	LBB1_10
LBB1_14:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2, Lloh3
	.loh AdrpAdd	Lloh4, Lloh5
	.loh AdrpAdd	Lloh6, Lloh7
	.loh AdrpAdd	Lloh8, Lloh9
	.loh AdrpAdd	Lloh10, Lloh11
Lfunc_end1:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table1:
Lexception1:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase1-Lttbaseref1
Lttbaseref1:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end1-Lcst_begin1
Lcst_begin1:
	.uleb128 Lfunc_begin1-Lfunc_begin1      ; >> Call Site 1 <<
	.uleb128 Ltmp3-Lfunc_begin1             ;   Call between Lfunc_begin1 and Ltmp3
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp3-Lfunc_begin1             ; >> Call Site 2 <<
	.uleb128 Ltmp6-Ltmp3                    ;   Call between Ltmp3 and Ltmp6
	.uleb128 Ltmp7-Lfunc_begin1             ;     jumps to Ltmp7
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp6-Lfunc_begin1             ; >> Call Site 3 <<
	.uleb128 Lfunc_end1-Ltmp6               ;   Call between Ltmp6 and Lfunc_end1
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end1:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1918:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1918
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[TouchGuardWindow pointInside:withEvent:]
"-[TouchGuardWindow pointInside:withEvent:]": ; @"\01-[TouchGuardWindow pointInside:withEvent:]"
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception2
; %bb.0:
	pacibsp
	stp	d9, d8, [sp, #-48]!             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset b8, -40
	.cfi_offset b9, -48
	mov	x19, x2
	mov.16b	v8, v1
	mov.16b	v9, v0
	mov	x0, x2
	bl	_objc_retain
Ltmp8:
	mov.16b	v0, v9
	mov.16b	v1, v8
	bl	_tg_hit_test_point
Ltmp9:
; %bb.1:
	cmp	w0, #0
	cset	w20, ne
LBB2_2:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #48               ; 16-byte Folded Reload
	retab
LBB2_3:
Ltmp10:
                                        ; kill: def $w1 killed $w1 killed $x1
	bl	"-[TouchGuardWindow pointInside:withEvent:].cold.1"
	mov	w20, #0                         ; =0x0
	b	LBB2_2
Lfunc_end2:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table2:
Lexception2:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase2-Lttbaseref2
Lttbaseref2:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end2-Lcst_begin2
Lcst_begin2:
	.uleb128 Lfunc_begin2-Lfunc_begin2      ; >> Call Site 1 <<
	.uleb128 Ltmp8-Lfunc_begin2             ;   Call between Lfunc_begin2 and Ltmp8
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp8-Lfunc_begin2             ; >> Call Site 2 <<
	.uleb128 Ltmp9-Ltmp8                    ;   Call between Ltmp8 and Ltmp9
	.uleb128 Ltmp10-Lfunc_begin2            ;     jumps to Ltmp10
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp9-Lfunc_begin2             ; >> Call Site 3 <<
	.uleb128 Lfunc_end2-Ltmp9               ;   Call between Ltmp9 and Lfunc_end2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end2:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1919:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1919
Lttbase2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[TouchGuardRootView pointInside:withEvent:]
"-[TouchGuardRootView pointInside:withEvent:]": ; @"\01-[TouchGuardRootView pointInside:withEvent:]"
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception3
; %bb.0:
	pacibsp
	stp	d9, d8, [sp, #-48]!             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset b8, -40
	.cfi_offset b9, -48
	mov	x19, x2
	mov.16b	v8, v1
	mov.16b	v9, v0
	mov	x0, x2
	bl	_objc_retain
Ltmp11:
	mov.16b	v0, v9
	mov.16b	v1, v8
	bl	_tg_hit_test_point
Ltmp12:
; %bb.1:
	cmp	w0, #0
	cset	w20, ne
LBB3_2:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #48               ; 16-byte Folded Reload
	retab
LBB3_3:
Ltmp13:
                                        ; kill: def $w1 killed $w1 killed $x1
	bl	"-[TouchGuardRootView pointInside:withEvent:].cold.1"
	mov	w20, #0                         ; =0x0
	b	LBB3_2
Lfunc_end3:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table3:
Lexception3:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase3-Lttbaseref3
Lttbaseref3:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end3-Lcst_begin3
Lcst_begin3:
	.uleb128 Lfunc_begin3-Lfunc_begin3      ; >> Call Site 1 <<
	.uleb128 Ltmp11-Lfunc_begin3            ;   Call between Lfunc_begin3 and Ltmp11
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp11-Lfunc_begin3            ; >> Call Site 2 <<
	.uleb128 Ltmp12-Ltmp11                  ;   Call between Ltmp11 and Ltmp12
	.uleb128 Ltmp13-Lfunc_begin3            ;     jumps to Ltmp13
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp12-Lfunc_begin3            ; >> Call Site 3 <<
	.uleb128 Lfunc_end3-Ltmp12              ;   Call between Ltmp12 and Lfunc_end3
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end3:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1920:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1920
Lttbase3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[TouchGuardRootView hitTest:withEvent:]
"-[TouchGuardRootView hitTest:withEvent:]": ; @"\01-[TouchGuardRootView hitTest:withEvent:]"
Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception4
; %bb.0:
	pacibsp
	stp	d9, d8, [sp, #-48]!             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset b8, -40
	.cfi_offset b9, -48
	mov	x19, x2
	mov.16b	v8, v1
	mov.16b	v9, v0
	mov	x20, x0
	mov	x0, x2
	bl	_objc_retain
Ltmp14:
	mov.16b	v0, v9
	mov.16b	v1, v8
	bl	_tg_hit_test_point
Ltmp15:
; %bb.1:
	cmp	w0, #0
	csel	x20, xzr, x20, eq
	mov	x0, x20
	bl	_objc_retain
LBB4_2:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #48               ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1921
	brk	#0xc471
Ltmp1921:
	b	_objc_autoreleaseReturnValue
LBB4_3:
Ltmp16:
                                        ; kill: def $w1 killed $w1 killed $x1
	bl	"-[TouchGuardRootView hitTest:withEvent:].cold.1"
	mov	x20, #0                         ; =0x0
	b	LBB4_2
Lfunc_end4:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table4:
Lexception4:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase4-Lttbaseref4
Lttbaseref4:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end4-Lcst_begin4
Lcst_begin4:
	.uleb128 Lfunc_begin4-Lfunc_begin4      ; >> Call Site 1 <<
	.uleb128 Ltmp14-Lfunc_begin4            ;   Call between Lfunc_begin4 and Ltmp14
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp14-Lfunc_begin4            ; >> Call Site 2 <<
	.uleb128 Ltmp15-Ltmp14                  ;   Call between Ltmp14 and Ltmp15
	.uleb128 Ltmp16-Lfunc_begin4            ;     jumps to Ltmp16
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp15-Lfunc_begin4            ; >> Call Site 3 <<
	.uleb128 Lfunc_end4-Ltmp15              ;   Call between Ltmp15 and Lfunc_end4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end4:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1922:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1922
Lttbase4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[TouchGuardRootView touchesBegan:withEvent:]
"-[TouchGuardRootView touchesBegan:withEvent:]": ; @"\01-[TouchGuardRootView touchesBegan:withEvent:]"
Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception5
; %bb.0:
	pacibsp
	sub	sp, sp, #384
	stp	d13, d12, [sp, #240]            ; 16-byte Folded Spill
	stp	d11, d10, [sp, #256]            ; 16-byte Folded Spill
	stp	d9, d8, [sp, #272]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #288]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #304]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #320]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #336]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #352]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #368]            ; 16-byte Folded Spill
	add	x29, sp, #368
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	.cfi_offset b12, -136
	.cfi_offset b13, -144
	mov	x20, x3
	mov	x19, x2
Lloh12:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh13:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh14:
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	mov	x0, x2
	bl	_objc_retain
	str	x20, [sp, #8]                   ; 8-byte Folded Spill
	mov	x0, x20
	bl	_objc_retain
	mov	x0, x19
	bl	_objc_retain
Ltmp17:
Lloh15:
	adrp	x0, _gLock@PAGE
Lloh16:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_trylock
Ltmp18:
; %bb.1:
	cbnz	w0, LBB5_50
; %bb.2:
Lloh17:
	adrp	x26, _gState@PAGE+2376
Lloh18:
	add	x26, x26, _gState@PAGEOFF+2376
	ldrb	w8, [x26, #4]
	ldr	w9, [x26]
	adrp	x27, _gPoints@PAGE
	ldr	x10, [x27, _gPoints@PAGEOFF]
	cmp	w8, #1
	ccmp	w9, #2, #0, eq
	ccmp	x10, #0, #4, eq
	b.ne	LBB5_4
; %bb.3:
	adrp	x8, _gState@PAGE+2496
	ldr	d0, [x8, _gState@PAGEOFF+2496]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2496]
Ltmp19:
Lloh19:
	adrp	x0, _gLock@PAGE
Lloh20:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp20:
	b	LBB5_50
LBB5_4:
Ltmp21:
Lloh21:
	adrp	x0, _gLock@PAGE
Lloh22:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp22:
; %bb.5:
Lloh23:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.500@PAGE
Lloh24:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.500@PAGEOFF]
Ltmp23:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp24:
; %bb.6:
Ltmp25:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp26:
; %bb.7:
	tbnz	w0, #0, LBB5_11
; %bb.8:
Lloh25:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.404@PAGE
Lloh26:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.404@PAGEOFF]
Ltmp27:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp28:
; %bb.9:
Ltmp29:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp30:
; %bb.10:
	tbz	w0, #0, LBB5_50
LBB5_11:
Lloh27:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.357@PAGE
Lloh28:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.357@PAGEOFF]
Ltmp31:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp32:
; %bb.12:
	cmp	x0, #1
	b.lt	LBB5_50
; %bb.13:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	mov	x0, x19
	bl	_objc_retain
Lloh29:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.406@PAGE
Lloh30:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.406@PAGEOFF]
Ltmp33:
	add	x2, sp, #16
	add	x3, sp, #96
	mov	x0, x19
	str	x1, [sp]                        ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp34:
; %bb.14:
	mov	x23, x0
	cbz	x0, LBB5_49
; %bb.15:
	ldr	x8, [sp, #32]
Lloh31:
	adrp	x22, _gLock@PAGE
Lloh32:
	add	x22, x22, _gLock@PAGEOFF
	ldr	x28, [x8]
Lloh33:
	adrp	x20, _gState@PAGE+2428
Lloh34:
	add	x20, x20, _gState@PAGEOFF+2428
	fmov	d10, #1.00000000
	fmov	d11, #-1.00000000
	movi.2d	v12, #0000000000000000
LBB5_16:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB5_17 Depth 2
	mov	x21, #0                         ; =0x0
Lloh35:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.502@PAGE
Lloh36:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.502@PAGEOFF]
LBB5_17:                                ;   Parent Loop BB5_16 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB5_19
; %bb.18:                               ;   in Loop: Header=BB5_17 Depth=2
Ltmp36:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp37:
LBB5_19:                                ;   in Loop: Header=BB5_17 Depth=2
	ldr	x8, [sp, #24]
	add	x8, x8, x21, lsl #3
	ldr	x25, [x8]
	mov	x0, x25
	bl	_objc_retain
Ltmp39:
	mov	x0, x25
	mov	x1, x24
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp40:
; %bb.20:                               ;   in Loop: Header=BB5_17 Depth=2
Ltmp41:
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov	x0, x22
	bl	_pthread_mutex_trylock
Ltmp42:
; %bb.21:                               ;   in Loop: Header=BB5_17 Depth=2
	cbnz	w0, LBB5_41
; %bb.22:                               ;   in Loop: Header=BB5_17 Depth=2
	ldrb	w8, [x26, #4]
	ldr	w9, [x26]
	ldr	x10, [x27, _gPoints@PAGEOFF]
	cmp	w8, #1
	ccmp	w9, #2, #0, eq
	ccmp	x10, #0, #4, eq
	b.ne	LBB5_24
; %bb.23:                               ;   in Loop: Header=BB5_17 Depth=2
Ltmp43:
	mov	x0, x22
	bl	_pthread_mutex_unlock
Ltmp44:
	b	LBB5_41
LBB5_24:                                ;   in Loop: Header=BB5_17 Depth=2
	stp	d9, d8, [sp, #80]
	ldp	w0, w1, [x20]
	ldur	d0, [x20, #12]
	ldur	d1, [x20, #20]
Ltmp46:
	add	x2, sp, #88
	add	x3, sp, #80
	mov.16b	v2, v8
	mov.16b	v3, v9
	bl	_tg_window_to_natural
Ltmp47:
; %bb.25:                               ;   in Loop: Header=BB5_17 Depth=2
	ldp	d1, d0, [sp, #80]
Ltmp48:
	bl	_tg_point_valid
Ltmp49:
; %bb.26:                               ;   in Loop: Header=BB5_17 Depth=2
	cbz	w0, LBB5_37
; %bb.27:                               ;   in Loop: Header=BB5_17 Depth=2
Lloh37:
	adrp	x9, _gState@PAGE+2424
Lloh38:
	add	x9, x9, _gState@PAGEOFF+2424
	ldr	w8, [x9]
	cbz	w8, LBB5_35
; %bb.28:                               ;   in Loop: Header=BB5_17 Depth=2
	ldr	d2, [x9, #16]
	fcmp	d2, d10
	b.le	LBB5_35
; %bb.29:                               ;   in Loop: Header=BB5_17 Depth=2
	ldr	d0, [x9, #24]
	fcmp	d0, d10
	b.le	LBB5_35
; %bb.30:                               ;   in Loop: Header=BB5_17 Depth=2
	ldr	d3, [sp, #88]
	fcmp	d3, d11
	b.mi	LBB5_37
; %bb.31:                               ;   in Loop: Header=BB5_17 Depth=2
	ldr	d1, [sp, #80]
	fcmp	d1, d11
	b.mi	LBB5_37
; %bb.32:                               ;   in Loop: Header=BB5_17 Depth=2
	fadd	d4, d2, d10
	fcmp	d3, d4
	b.gt	LBB5_37
; %bb.33:                               ;   in Loop: Header=BB5_17 Depth=2
	fadd	d4, d0, d10
	fcmp	d1, d4
	b.gt	LBB5_37
; %bb.34:                               ;   in Loop: Header=BB5_17 Depth=2
	fmov	x8, d3
	and	x9, x8, #0x7fffffffffffffff
	sub	x10, x9, #1
	mov	x12, #4503599627370495          ; =0xfffffffffffff
	cmp	x10, x12
	cset	w10, lo
	mov	x13, #-4503599627370496         ; =0xfff0000000000000
	add	x11, x9, x13
	lsr	x11, x11, #53
	cmp	x11, #1023
	cset	w11, lo
	cmp	x8, #0
	csel	w11, wzr, w11, ge
	csel	w10, wzr, w10, ge
	mov	x14, #9218868437227405312       ; =0x7ff0000000000000
	cmp	x8, x14
	csinc	w8, w10, wzr, ne
	cmp	x9, x14
	csinc	w8, w8, wzr, le
	orr	w8, w8, w11
	fcmp	d3, d2
	fcsel	d2, d2, d3, gt
	cmp	w8, #0
	fcsel	d2, d12, d2, ne
	str	d2, [sp, #88]
	fmov	x8, d1
	and	x9, x8, #0x7fffffffffffffff
	sub	x10, x9, #1
	cmp	x10, x12
	cset	w10, lo
	add	x11, x9, x13
	lsr	x11, x11, #53
	cmp	x11, #1023
	cset	w11, lo
	cmp	x8, #0
	csel	w11, wzr, w11, ge
	csel	w10, wzr, w10, ge
	cmp	x8, x14
	csinc	w8, w10, wzr, ne
	cmp	x9, x14
	csinc	w8, w8, wzr, le
	orr	w8, w8, w11
	fcmp	d1, d0
	fcsel	d0, d0, d1, gt
	cmp	w8, #0
	fcsel	d0, d12, d0, ne
	str	d0, [sp, #80]
LBB5_35:                                ;   in Loop: Header=BB5_17 Depth=2
	adrp	x10, _gPointCount@PAGE
	ldrsw	x8, [x10, _gPointCount@PAGEOFF]
	cmp	w8, #2, lsl #12                 ; =8192
	b.ge	LBB5_38
; %bb.36:                               ;   in Loop: Header=BB5_17 Depth=2
	ldr	d0, [sp, #88]
	ldr	x9, [x27, _gPoints@PAGEOFF]
	add	x9, x9, x8, lsl #4
	str	d0, [x9]
	ldr	d0, [sp, #80]
	str	d0, [x9, #8]
	add	w8, w8, #1
	str	w8, [x10, _gPointCount@PAGEOFF]
	b	LBB5_39
LBB5_37:                                ;   in Loop: Header=BB5_17 Depth=2
	adrp	x8, _gState@PAGE+2416
	ldr	d0, [x8, _gState@PAGEOFF+2416]
	fadd	d0, d0, d10
	str	d0, [x8, _gState@PAGEOFF+2416]
Ltmp50:
	mov	x0, x22
	bl	_pthread_mutex_unlock
Ltmp51:
	b	LBB5_41
LBB5_38:                                ;   in Loop: Header=BB5_17 Depth=2
	adrp	x8, _gState@PAGE+2416
	ldr	d0, [x8, _gState@PAGEOFF+2416]
	fadd	d0, d0, d10
	str	d0, [x8, _gState@PAGEOFF+2416]
LBB5_39:                                ;   in Loop: Header=BB5_17 Depth=2
	adrp	x8, _gState@PAGE+2408
	ldr	d0, [x8, _gState@PAGEOFF+2408]
	fadd	d0, d0, d10
	str	d0, [x8, _gState@PAGEOFF+2408]
LBB5_40:                                ;   in Loop: Header=BB5_17 Depth=2
Ltmp53:
	mov	x0, x22
	bl	_pthread_mutex_unlock
Ltmp54:
LBB5_41:                                ;   in Loop: Header=BB5_17 Depth=2
Ltmp56:
	mov	x0, x25
	bl	_objc_release
Ltmp57:
; %bb.42:                               ;   in Loop: Header=BB5_17 Depth=2
	add	x21, x21, #1
	cmp	x23, x21
	b.ne	LBB5_17
	b	LBB5_47
LBB5_43:                                ;   in Loop: Header=BB5_17 Depth=2
Ltmp45:
	b	LBB5_45
LBB5_44:                                ;   in Loop: Header=BB5_17 Depth=2
Ltmp52:
LBB5_45:                                ;   in Loop: Header=BB5_17 Depth=2
	cmp	w1, #1
	b.ne	LBB5_63
; %bb.46:                               ;   in Loop: Header=BB5_17 Depth=2
	bl	_objc_begin_catch
Lloh39:
	adrp	x9, __MergedGlobals@PAGE
Lloh40:
	add	x9, x9, __MergedGlobals@PAGEOFF
	mov	w10, #1                         ; =0x1
	ldaddal	w10, w8, [x9]
	add	x8, x9, #4
	stlr	w10, [x8]
	bl	_objc_end_catch
	b	LBB5_40
LBB5_47:                                ;   in Loop: Header=BB5_16 Depth=1
Ltmp58:
	add	x2, sp, #16
	add	x3, sp, #96
	mov	x0, x19
	ldr	x1, [sp]                        ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp59:
; %bb.48:                               ;   in Loop: Header=BB5_16 Depth=1
	mov	x23, x0
	cbnz	x0, LBB5_16
LBB5_49:
Ltmp61:
	mov	x0, x19
	bl	_objc_release
Ltmp62:
LBB5_50:
Ltmp63:
	mov	x0, x19
	bl	_objc_release
Ltmp64:
LBB5_51:
Ltmp65:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp66:
; %bb.52:
Ltmp67:
	mov	x0, x19
	bl	_objc_release
Ltmp68:
; %bb.53:
	ldur	x8, [x29, #-144]
Lloh41:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh42:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh43:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB5_55
; %bb.54:
	ldp	x29, x30, [sp, #368]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #352]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #336]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #320]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #304]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #288]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #272]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #256]            ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #240]            ; 16-byte Folded Reload
	add	sp, sp, #384
	retab
LBB5_55:
	bl	___stack_chk_fail
LBB5_56:
Ltmp60:
	b	LBB5_59
LBB5_57:
Ltmp35:
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
	cbz	w1, LBB5_61
	b	LBB5_65
LBB5_58:
Ltmp38:
LBB5_59:
	mov	x8, x1
	cbz	w8, LBB5_61
	b	LBB5_65
LBB5_60:
Ltmp69:
LBB5_61:
	bl	__Unwind_Resume
LBB5_62:
Ltmp55:
LBB5_63:
	cmp	w1, #1
	b.ne	LBB5_65
; %bb.64:
	bl	_objc_begin_catch
	mov	w8, #1                          ; =0x1
Lloh44:
	adrp	x10, __MergedGlobals@PAGE
Lloh45:
	add	x10, x10, __MergedGlobals@PAGEOFF
	ldaddal	w8, w9, [x10]
	add	x9, x10, #4
	stlr	w8, [x9]
	bl	_objc_end_catch
	b	LBB5_49
LBB5_65:
	cmp	w1, #1
	b.ne	LBB5_61
; %bb.66:
	bl	_objc_begin_catch
Lloh46:
	adrp	x8, __MergedGlobals@PAGE
Lloh47:
	add	x8, x8, __MergedGlobals@PAGEOFF
	mov	w9, #1                          ; =0x1
	ldaddal	w9, w10, [x8]
	add	x8, x8, #4
	stlr	w9, [x8]
	bl	_objc_end_catch
	b	LBB5_51
	.loh AdrpAdd	Lloh15, Lloh16
	.loh AdrpLdrGotLdr	Lloh12, Lloh13, Lloh14
	.loh AdrpAdd	Lloh17, Lloh18
	.loh AdrpAdd	Lloh19, Lloh20
	.loh AdrpAdd	Lloh21, Lloh22
	.loh AdrpLdr	Lloh23, Lloh24
	.loh AdrpLdr	Lloh25, Lloh26
	.loh AdrpLdr	Lloh27, Lloh28
	.loh AdrpLdr	Lloh29, Lloh30
	.loh AdrpAdd	Lloh33, Lloh34
	.loh AdrpAdd	Lloh31, Lloh32
	.loh AdrpLdr	Lloh35, Lloh36
	.loh AdrpAdd	Lloh37, Lloh38
	.loh AdrpAdd	Lloh39, Lloh40
	.loh AdrpLdrGotLdr	Lloh41, Lloh42, Lloh43
	.loh AdrpAdd	Lloh44, Lloh45
	.loh AdrpAdd	Lloh46, Lloh47
Lfunc_end5:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table5:
Lexception5:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase5-Lttbaseref5
Lttbaseref5:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end5-Lcst_begin5
Lcst_begin5:
	.uleb128 Lfunc_begin5-Lfunc_begin5      ; >> Call Site 1 <<
	.uleb128 Ltmp17-Lfunc_begin5            ;   Call between Lfunc_begin5 and Ltmp17
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp17-Lfunc_begin5            ; >> Call Site 2 <<
	.uleb128 Ltmp32-Ltmp17                  ;   Call between Ltmp17 and Ltmp32
	.uleb128 Ltmp35-Lfunc_begin5            ;     jumps to Ltmp35
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp32-Lfunc_begin5            ; >> Call Site 3 <<
	.uleb128 Ltmp33-Ltmp32                  ;   Call between Ltmp32 and Ltmp33
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp33-Lfunc_begin5            ; >> Call Site 4 <<
	.uleb128 Ltmp34-Ltmp33                  ;   Call between Ltmp33 and Ltmp34
	.uleb128 Ltmp35-Lfunc_begin5            ;     jumps to Ltmp35
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp36-Lfunc_begin5            ; >> Call Site 5 <<
	.uleb128 Ltmp37-Ltmp36                  ;   Call between Ltmp36 and Ltmp37
	.uleb128 Ltmp38-Lfunc_begin5            ;     jumps to Ltmp38
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp37-Lfunc_begin5            ; >> Call Site 6 <<
	.uleb128 Ltmp39-Ltmp37                  ;   Call between Ltmp37 and Ltmp39
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp39-Lfunc_begin5            ; >> Call Site 7 <<
	.uleb128 Ltmp42-Ltmp39                  ;   Call between Ltmp39 and Ltmp42
	.uleb128 Ltmp55-Lfunc_begin5            ;     jumps to Ltmp55
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp43-Lfunc_begin5            ; >> Call Site 8 <<
	.uleb128 Ltmp44-Ltmp43                  ;   Call between Ltmp43 and Ltmp44
	.uleb128 Ltmp45-Lfunc_begin5            ;     jumps to Ltmp45
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp46-Lfunc_begin5            ; >> Call Site 9 <<
	.uleb128 Ltmp51-Ltmp46                  ;   Call between Ltmp46 and Ltmp51
	.uleb128 Ltmp52-Lfunc_begin5            ;     jumps to Ltmp52
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp53-Lfunc_begin5            ; >> Call Site 10 <<
	.uleb128 Ltmp54-Ltmp53                  ;   Call between Ltmp53 and Ltmp54
	.uleb128 Ltmp55-Lfunc_begin5            ;     jumps to Ltmp55
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp56-Lfunc_begin5            ; >> Call Site 11 <<
	.uleb128 Ltmp57-Ltmp56                  ;   Call between Ltmp56 and Ltmp57
	.uleb128 Ltmp69-Lfunc_begin5            ;     jumps to Ltmp69
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp57-Lfunc_begin5            ; >> Call Site 12 <<
	.uleb128 Ltmp58-Ltmp57                  ;   Call between Ltmp57 and Ltmp58
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp58-Lfunc_begin5            ; >> Call Site 13 <<
	.uleb128 Ltmp59-Ltmp58                  ;   Call between Ltmp58 and Ltmp59
	.uleb128 Ltmp60-Lfunc_begin5            ;     jumps to Ltmp60
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp61-Lfunc_begin5            ; >> Call Site 14 <<
	.uleb128 Ltmp68-Ltmp61                  ;   Call between Ltmp61 and Ltmp68
	.uleb128 Ltmp69-Lfunc_begin5            ;     jumps to Ltmp69
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp68-Lfunc_begin5            ; >> Call Site 15 <<
	.uleb128 Lfunc_end5-Ltmp68              ;   Call between Ltmp68 and Lfunc_end5
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end5:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1923:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1923
Lttbase5:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function touchguard_start_recording
lCPI6_0:
	.quad	0x4082c00000000000              ; double 600
lCPI6_1:
	.quad	0x41cdcd6500000000              ; double 1.0E+9
lCPI6_2:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_start_recording
	.p2align	2
_touchguard_start_recording:            ; @touchguard_start_recording
Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception6
; %bb.0:
	pacibsp
	sub	sp, sp, #192
	stp	d11, d10, [sp, #96]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #112]              ; 16-byte Folded Spill
	stp	x24, x23, [sp, #128]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #144]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #160]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #176]            ; 16-byte Folded Spill
	add	x29, sp, #176
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset b8, -72
	.cfi_offset b9, -80
	.cfi_offset b10, -88
	.cfi_offset b11, -96
	mov	x19, x0
	adrp	x20, _gInstalled@PAGE
	cbz	x0, LBB6_4
; %bb.1:
	str	xzr, [x19]
	ldrb	w8, [x20, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB6_30
; %bb.2:
Lloh48:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh49:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh50:
	ldr	w8, [x8]
Lloh51:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh52:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh53:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB6_6
; %bb.3:
	mov	w0, #0                          ; =0x0
Lloh54:
	adrp	x8, l__unnamed_cfstring_.15@PAGE
Lloh55:
	add	x8, x8, l__unnamed_cfstring_.15@PAGEOFF
	b	LBB6_31
LBB6_4:
	ldrb	w8, [x20, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB6_59
; %bb.5:
Lloh56:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh57:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh58:
	ldr	w8, [x8]
Lloh59:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh60:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh61:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB6_59
LBB6_6:
Lloh62:
	adrp	x8, __MergedGlobals@PAGE
Lloh63:
	add	x8, x8, __MergedGlobals@PAGEOFF
	add	x9, x8, #4
	stlr	wzr, [x9]
	stlr	wzr, [x8]
Ltmp70:
Lloh64:
	adrp	x0, _gLock@PAGE
Lloh65:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp71:
; %bb.7:
	adrp	x8, _gState@PAGE+2504
	strb	wzr, [x8, _gState@PAGEOFF+2504]
Ltmp72:
Lloh66:
	adrp	x0, _gLock@PAGE
Lloh67:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp73:
; %bb.8:
Lloh68:
	adrp	x8, _gScriptOwned@PAGE
	strb	wzr, [x8, _gScriptOwned@PAGEOFF]
Lloh69:
	adrp	x8, _gScriptOwner@PAGE
	ldr	x0, [x8, _gScriptOwner@PAGEOFF]
	str	xzr, [x8, _gScriptOwner@PAGEOFF]
	bl	_objc_release
Lloh70:
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Lloh71:
	adrp	x8, _gPrefEnabledValid@PAGE
	strb	wzr, [x8, _gPrefEnabledValid@PAGEOFF]
Ltmp74:
	bl	_tg_drop_stale_window_if_needed
Ltmp75:
; %bb.9:
Ltmp76:
	mov	w0, #1                          ; =0x1
	bl	_tg_apply_state
Ltmp77:
; %bb.10:
	ldrb	w8, [x20, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB6_32
; %bb.11:
Ltmp79:
Lloh72:
	adrp	x0, _gLock@PAGE
Lloh73:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp80:
; %bb.12:
Lloh74:
	adrp	x8, _gState@PAGE+8
Lloh75:
	ldr	d0, [x8, _gState@PAGEOFF+8]
	frinta	d0, d0
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
Lloh76:
	adrp	x9, lCPI6_0@PAGE
Lloh77:
	ldr	d1, [x9, lCPI6_0@PAGEOFF]
	fcmp	d0, d1
	fcsel	d1, d1, d0, gt
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x8, x9
	fmov	d2, #5.00000000
	fccmp	d0, d2, #8, le
	fcsel	d8, d2, d1, mi
	adrp	x20, _gPoints@PAGE
	ldr	x8, [x20, _gPoints@PAGEOFF]
	cbnz	x8, LBB6_14
; %bb.13:
	mov	w0, #8192                       ; =0x2000
	mov	w1, #16                         ; =0x10
	bl	_calloc
	str	x0, [x20, _gPoints@PAGEOFF]
	cbz	x0, LBB6_46
LBB6_14:
Lloh78:
	adrp	x8, _gPointCount@PAGE
	str	wzr, [x8, _gPointCount@PAGEOFF]
Lloh79:
	adrp	x8, _gState@PAGE+2380
Lloh80:
	add	x8, x8, _gState@PAGEOFF+2380
	stur	xzr, [x8, #36]
	stur	xzr, [x8, #28]
	mov	w9, #1                          ; =0x1
	strb	w9, [x8]
Ltmp81:
	bl	_CACurrentMediaTime
Ltmp82:
; %bb.15:
Lloh81:
	adrp	x8, _gState@PAGE+2376
Lloh82:
	add	x8, x8, _gState@PAGEOFF+2376
	fadd	d1, d8, d0
	stp	d0, d1, [x8, #16]
	ldr	w9, [x8, #8]
	add	w22, w9, #1
	str	w22, [x8, #8]
	ldrb	w9, [x8, #128]
	cmp	w9, #0
	mov	w10, #2                         ; =0x2
	csel	w10, wzr, w10, ne
	str	w10, [x8]
	eor	w21, w9, #0x1
LBB6_16:
Ltmp83:
Lloh83:
	adrp	x0, _gLock@PAGE
Lloh84:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp84:
; %bb.17:
	ldr	x8, [x20, _gPoints@PAGEOFF]
	cbz	x8, LBB6_34
; %bb.18:
	tbz	w21, #0, LBB6_36
; %bb.19:
Ltmp89:
	bl	_tg_window_ensure
Ltmp90:
; %bb.20:
	tbz	w0, #0, LBB6_40
; %bb.21:
Ltmp97:
	mov	w0, #1                          ; =0x1
	bl	_tg_window_show
Ltmp98:
; %bb.22:
Ltmp99:
	bl	_tg_start_timer
Ltmp100:
; %bb.23:
Ltmp101:
	bl	_tg_schedule_rings
Ltmp102:
; %bb.24:
Ltmp104:
Lloh85:
	adrp	x0, _gLock@PAGE
Lloh86:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp105:
; %bb.25:
Lloh87:
	adrp	x8, _gState@PAGE+2428
Lloh88:
	add	x8, x8, _gState@PAGEOFF+2428
	ldur	d9, [x8, #12]
	ldur	d10, [x8, #20]
	ldp	w21, w20, [x8]
Ltmp106:
Lloh89:
	adrp	x0, _gLock@PAGE
Lloh90:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp107:
; %bb.26:
Lloh91:
	adrp	x8, l__unnamed_cfstring_.39@PAGE
Lloh92:
	add	x8, x8, l__unnamed_cfstring_.39@PAGEOFF
Lloh93:
	adrp	x9, l__unnamed_cfstring_.36@PAGE
Lloh94:
	add	x9, x9, l__unnamed_cfstring_.36@PAGEOFF
	cmp	w21, #1
	csel	x8, x9, x8, eq
Ltmp108:
	stp	x20, x8, [sp, #24]
	stp	d9, d10, [sp, #8]
	str	d8, [sp]
Lloh95:
	adrp	x0, l__unnamed_cfstring_.33@PAGE
Lloh96:
	add	x0, x0, l__unnamed_cfstring_.33@PAGEOFF
	bl	_rl_log
Ltmp109:
; %bb.27:
Lloh97:
	adrp	x8, lCPI6_1@PAGE
Lloh98:
	ldr	d0, [x8, lCPI6_1@PAGEOFF]
	fmul	d0, d8, d0
	fcvtzs	x1, d0
	mov	x0, #0                          ; =0x0
	bl	_dispatch_time
	mov	x21, x0
Ltmp110:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp111:
; %bb.28:
	mov	x20, x0
	add	x8, sp, #48
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #48]
Lloh99:
	adrp	x9, lCPI6_2@PAGE
Lloh100:
	ldr	d0, [x9, lCPI6_2@PAGEOFF]
	str	d0, [sp, #56]
	add	x8, x8, #16
Lloh101:
	adrp	x9, "___block_descriptor_44_e5_v8?0l"@PAGE
Lloh102:
	add	x9, x9, "___block_descriptor_44_e5_v8?0l"@PAGEOFF
	adrp	x16, ___touchguard_start_recording_block_invoke@PAGE
	add	x16, x16, ___touchguard_start_recording_block_invoke@PAGEOFF
	pacia	x16, x8
	stp	x16, x9, [sp, #64]
	str	w22, [sp, #88]
	str	d8, [sp, #80]
Ltmp112:
	add	x0, sp, #48
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp113:
; %bb.29:
	mov	x22, x0
	mov	x0, x21
	mov	x1, x20
	mov	x2, x22
	bl	_dispatch_after
	mov	x0, x22
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	w0, #1                          ; =0x1
	b	LBB6_60
LBB6_30:
	mov	w0, #0                          ; =0x0
Lloh103:
	adrp	x8, l__unnamed_cfstring_.12@PAGE
Lloh104:
	add	x8, x8, l__unnamed_cfstring_.12@PAGEOFF
LBB6_31:
	str	x8, [x19]
	b	LBB6_60
LBB6_32:
	cbz	x19, LBB6_59
; %bb.33:
	mov	w0, #0                          ; =0x0
Lloh105:
	adrp	x8, l__unnamed_cfstring_.18@PAGE
Lloh106:
	add	x8, x8, l__unnamed_cfstring_.18@PAGEOFF
	b	LBB6_31
LBB6_34:
	cbz	x19, LBB6_59
; %bb.35:
	mov	w0, #0                          ; =0x0
Lloh107:
	adrp	x8, l__unnamed_cfstring_.21@PAGE
Lloh108:
	add	x8, x8, l__unnamed_cfstring_.21@PAGEOFF
	b	LBB6_31
LBB6_36:
Ltmp85:
Lloh109:
	adrp	x0, _gLock@PAGE
Lloh110:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp86:
; %bb.37:
Lloh111:
	adrp	x8, _gState@PAGE+2376
Lloh112:
	add	x8, x8, _gState@PAGEOFF+2376
	strb	wzr, [x8, #4]
	ldr	w9, [x8, #8]
	add	w9, w9, #1
	str	w9, [x8, #8]
	str	wzr, [x8]
Ltmp87:
Lloh113:
	adrp	x0, _gLock@PAGE
Lloh114:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp88:
; %bb.38:
	cbz	x19, LBB6_59
; %bb.39:
Lloh115:
	adrp	x8, _gLastError@PAGE
Lloh116:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh117:
	adrp	x9, l__unnamed_cfstring_.24@PAGE
Lloh118:
	add	x9, x9, l__unnamed_cfstring_.24@PAGEOFF
	b	LBB6_45
LBB6_40:
Ltmp91:
Lloh119:
	adrp	x0, _gLock@PAGE
Lloh120:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp92:
; %bb.41:
Lloh121:
	adrp	x8, _gState@PAGE+2376
Lloh122:
	add	x8, x8, _gState@PAGEOFF+2376
	strb	wzr, [x8, #4]
	ldr	w9, [x8, #8]
	add	w9, w9, #1
	str	w9, [x8, #8]
	str	wzr, [x8]
Ltmp93:
Lloh123:
	adrp	x0, _gLock@PAGE
Lloh124:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp94:
; %bb.42:
	adrp	x20, _gLastError@PAGE
	ldr	x8, [x20, _gLastError@PAGEOFF]
Lloh125:
	adrp	x9, l__unnamed_cfstring_.27@PAGE
Lloh126:
	add	x9, x9, l__unnamed_cfstring_.27@PAGEOFF
	cmp	x8, #0
	csel	x0, x9, x8, eq
Ltmp95:
	bl	_tg_enter_failsafe
Ltmp96:
; %bb.43:
	cbz	x19, LBB6_59
; %bb.44:
	ldr	x8, [x20, _gLastError@PAGEOFF]
Lloh127:
	adrp	x9, l__unnamed_cfstring_.30@PAGE
Lloh128:
	add	x9, x9, l__unnamed_cfstring_.30@PAGEOFF
LBB6_45:
	cmp	x8, #0
	csel	x20, x9, x8, eq
	mov	x0, x20
	bl	_objc_retainAutorelease
	mov	w0, #0                          ; =0x0
	str	x20, [x19]
	b	LBB6_60
LBB6_46:
	mov	w22, #0                         ; =0x0
	mov	w21, #0                         ; =0x0
	b	LBB6_16
LBB6_47:
Ltmp114:
	b	LBB6_50
LBB6_48:
Ltmp103:
	b	LBB6_50
LBB6_49:
Ltmp78:
LBB6_50:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB6_62
; %bb.51:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Ltmp115:
Lloh129:
	adrp	x0, _gLock@PAGE
Lloh130:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp116:
; %bb.52:
Lloh131:
	adrp	x8, _gState@PAGE+2376
Lloh132:
	add	x8, x8, _gState@PAGEOFF+2376
	strb	wzr, [x8, #4]
	str	wzr, [x8]
Ltmp117:
Lloh133:
	adrp	x0, _gLock@PAGE
Lloh134:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp118:
; %bb.53:
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh135:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh136:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp119:
	str	x20, [sp]
Lloh137:
	adrp	x2, l__unnamed_cfstring_.51@PAGE
Lloh138:
	add	x2, x2, l__unnamed_cfstring_.51@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp120:
; %bb.54:
Ltmp121:
	mov	x22, x0
	bl	_tg_enter_failsafe
Ltmp122:
; %bb.55:
	mov	x0, x22
	bl	_objc_release
	cbz	x19, LBB6_58
; %bb.56:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp123:
	str	x20, [sp]
Lloh139:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh140:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp124:
; %bb.57:
	bl	_objc_autorelease
	str	x0, [x19]
LBB6_58:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
LBB6_59:
	mov	w0, #0                          ; =0x0
LBB6_60:
	ldp	x29, x30, [sp, #176]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #160]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #144]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #128]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #112]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #96]             ; 16-byte Folded Reload
	add	sp, sp, #192
	retab
LBB6_61:
Ltmp125:
	mov	x20, x0
	bl	_objc_end_catch
LBB6_62:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh51, Lloh52, Lloh53
	.loh AdrpLdrGotLdr	Lloh48, Lloh49, Lloh50
	.loh AdrpAdd	Lloh54, Lloh55
	.loh AdrpLdrGotLdr	Lloh59, Lloh60, Lloh61
	.loh AdrpLdrGotLdr	Lloh56, Lloh57, Lloh58
	.loh AdrpAdd	Lloh64, Lloh65
	.loh AdrpAdd	Lloh62, Lloh63
	.loh AdrpAdd	Lloh66, Lloh67
	.loh AdrpAdrp	Lloh70, Lloh71
	.loh AdrpAdrp	Lloh68, Lloh69
	.loh AdrpAdd	Lloh72, Lloh73
	.loh AdrpLdr	Lloh76, Lloh77
	.loh AdrpLdr	Lloh74, Lloh75
	.loh AdrpAdd	Lloh79, Lloh80
	.loh AdrpAdrp	Lloh78, Lloh79
	.loh AdrpAdd	Lloh81, Lloh82
	.loh AdrpAdd	Lloh83, Lloh84
	.loh AdrpAdd	Lloh85, Lloh86
	.loh AdrpAdd	Lloh89, Lloh90
	.loh AdrpAdd	Lloh87, Lloh88
	.loh AdrpAdd	Lloh95, Lloh96
	.loh AdrpAdd	Lloh93, Lloh94
	.loh AdrpAdd	Lloh91, Lloh92
	.loh AdrpLdr	Lloh97, Lloh98
	.loh AdrpAdd	Lloh101, Lloh102
	.loh AdrpAdrp	Lloh99, Lloh101
	.loh AdrpLdr	Lloh99, Lloh100
	.loh AdrpAdd	Lloh103, Lloh104
	.loh AdrpAdd	Lloh105, Lloh106
	.loh AdrpAdd	Lloh107, Lloh108
	.loh AdrpAdd	Lloh109, Lloh110
	.loh AdrpAdd	Lloh113, Lloh114
	.loh AdrpAdd	Lloh111, Lloh112
	.loh AdrpAdd	Lloh117, Lloh118
	.loh AdrpLdr	Lloh115, Lloh116
	.loh AdrpAdd	Lloh119, Lloh120
	.loh AdrpAdd	Lloh123, Lloh124
	.loh AdrpAdd	Lloh121, Lloh122
	.loh AdrpAdd	Lloh125, Lloh126
	.loh AdrpAdd	Lloh127, Lloh128
	.loh AdrpAdd	Lloh129, Lloh130
	.loh AdrpAdd	Lloh133, Lloh134
	.loh AdrpAdd	Lloh131, Lloh132
	.loh AdrpAdd	Lloh137, Lloh138
	.loh AdrpLdr	Lloh135, Lloh136
	.loh AdrpAdd	Lloh139, Lloh140
Lfunc_end6:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table6:
Lexception6:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase6-Lttbaseref6
Lttbaseref6:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end6-Lcst_begin6
Lcst_begin6:
	.uleb128 Ltmp70-Lfunc_begin6            ; >> Call Site 1 <<
	.uleb128 Ltmp73-Ltmp70                  ;   Call between Ltmp70 and Ltmp73
	.uleb128 Ltmp78-Lfunc_begin6            ;     jumps to Ltmp78
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp73-Lfunc_begin6            ; >> Call Site 2 <<
	.uleb128 Ltmp74-Ltmp73                  ;   Call between Ltmp73 and Ltmp74
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp74-Lfunc_begin6            ; >> Call Site 3 <<
	.uleb128 Ltmp77-Ltmp74                  ;   Call between Ltmp74 and Ltmp77
	.uleb128 Ltmp78-Lfunc_begin6            ;     jumps to Ltmp78
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp79-Lfunc_begin6            ; >> Call Site 4 <<
	.uleb128 Ltmp102-Ltmp79                 ;   Call between Ltmp79 and Ltmp102
	.uleb128 Ltmp103-Lfunc_begin6           ;     jumps to Ltmp103
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp104-Lfunc_begin6           ; >> Call Site 5 <<
	.uleb128 Ltmp113-Ltmp104                ;   Call between Ltmp104 and Ltmp113
	.uleb128 Ltmp114-Lfunc_begin6           ;     jumps to Ltmp114
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp113-Lfunc_begin6           ; >> Call Site 6 <<
	.uleb128 Ltmp85-Ltmp113                 ;   Call between Ltmp113 and Ltmp85
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp85-Lfunc_begin6            ; >> Call Site 7 <<
	.uleb128 Ltmp96-Ltmp85                  ;   Call between Ltmp85 and Ltmp96
	.uleb128 Ltmp103-Lfunc_begin6           ;     jumps to Ltmp103
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp96-Lfunc_begin6            ; >> Call Site 8 <<
	.uleb128 Ltmp115-Ltmp96                 ;   Call between Ltmp96 and Ltmp115
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp115-Lfunc_begin6           ; >> Call Site 9 <<
	.uleb128 Ltmp122-Ltmp115                ;   Call between Ltmp115 and Ltmp122
	.uleb128 Ltmp125-Lfunc_begin6           ;     jumps to Ltmp125
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp122-Lfunc_begin6           ; >> Call Site 10 <<
	.uleb128 Ltmp123-Ltmp122                ;   Call between Ltmp122 and Ltmp123
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp123-Lfunc_begin6           ; >> Call Site 11 <<
	.uleb128 Ltmp124-Ltmp123                ;   Call between Ltmp123 and Ltmp124
	.uleb128 Ltmp125-Lfunc_begin6           ;     jumps to Ltmp125
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp124-Lfunc_begin6           ; >> Call Site 12 <<
	.uleb128 Lfunc_end6-Ltmp124             ;   Call between Ltmp124 and Lfunc_end6
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end6:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1924:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1924
Lttbase6:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_drop_stale_window_if_needed
_tg_drop_stale_window_if_needed:        ; @tg_drop_stale_window_if_needed
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	adrp	x20, _gWin@PAGE
	ldr	x8, [x20, _gWin@PAGEOFF]
Lloh141:
	adrp	x9, _g_inj_sbpid@GOTPAGE
Lloh142:
	ldr	x9, [x9, _g_inj_sbpid@GOTPAGEOFF]
Lloh143:
	ldr	x9, [x9]
	adrp	x19, _gWindowSBpid@PAGE
	ldr	x10, [x19, _gWindowSBpid@PAGEOFF]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	ccmp	x10, #0, #4, ne
	ccmp	x10, x9, #4, ne
	b.eq	LBB7_4
; %bb.1:
	stp	x10, x9, [sp]
Lloh144:
	adrp	x0, l__unnamed_cfstring_.505@PAGE
Lloh145:
	add	x0, x0, l__unnamed_cfstring_.505@PAGEOFF
	bl	_rl_log
	bl	_tg_forget_window
Lloh146:
	adrp	x8, _gOrientNotifStarted@PAGE
	strb	wzr, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh147:
	adrp	x8, _gHaveRotation@PAGE
	strb	wzr, [x8, _gHaveRotation@PAGEOFF]
Lloh148:
	adrp	x8, _gLastOrientPoll@PAGE
	str	xzr, [x8, _gLastOrientPoll@PAGEOFF]
Lloh149:
	adrp	x8, _gDetectedRotation@PAGE
	str	wzr, [x8, _gDetectedRotation@PAGEOFF]
Lloh150:
	adrp	x8, _gRotationSource@PAGE
	ldr	x0, [x8, _gRotationSource@PAGEOFF]
Lloh151:
	adrp	x9, l__unnamed_cfstring_.9@PAGE
Lloh152:
	add	x9, x9, l__unnamed_cfstring_.9@PAGEOFF
	str	x9, [x8, _gRotationSource@PAGEOFF]
	bl	_objc_release
Lloh153:
	adrp	x0, _gLock@PAGE
Lloh154:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
	adrp	x8, _gState@PAGE+2380
	ldrb	w8, [x8, _gState@PAGEOFF+2380]
	cmp	w8, #1
	b.ne	LBB7_3
; %bb.2:
Lloh155:
	adrp	x8, _gState@PAGE+2380
Lloh156:
	add	x8, x8, _gState@PAGEOFF+2380
	strb	wzr, [x8]
	ldr	w9, [x8, #4]
	add	w9, w9, #1
	str	w9, [x8, #4]
	adrp	x8, _gPointCount@PAGE
	str	wzr, [x8, _gPointCount@PAGEOFF]
LBB7_3:
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Lloh157:
	adrp	x0, _gLock@PAGE
Lloh158:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	ldr	x8, [x20, _gWin@PAGEOFF]
LBB7_4:
	cbnz	x8, LBB7_6
; %bb.5:
	str	xzr, [x19, _gWindowSBpid@PAGEOFF]
LBB7_6:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
	.loh AdrpLdrGotLdr	Lloh141, Lloh142, Lloh143
	.loh AdrpAdd	Lloh153, Lloh154
	.loh AdrpAdd	Lloh151, Lloh152
	.loh AdrpAdrp	Lloh149, Lloh150
	.loh AdrpAdrp	Lloh148, Lloh149
	.loh AdrpAdrp	Lloh147, Lloh148
	.loh AdrpAdrp	Lloh146, Lloh147
	.loh AdrpAdd	Lloh144, Lloh145
	.loh AdrpAdd	Lloh155, Lloh156
	.loh AdrpAdd	Lloh157, Lloh158
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tg_apply_state
lCPI8_0:
	.quad	0x4046800000000000              ; double 45
lCPI8_1:
	.quad	0x4082c00000000000              ; double 600
lCPI8_2:
	.quad	0x408f400000000000              ; double 1000
lCPI8_3:
	.quad	0x4072c00000000000              ; double 300
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0
lCPI8_4:
	.quad	0x0000000000000000              ; double 0
	.quad	0x4038000000000000              ; double 24
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_tg_apply_state:                        ; @tg_apply_state
Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception7
; %bb.0:
	pacibsp
	stp	d15, d14, [sp, #-160]!          ; 16-byte Folded Spill
	stp	d13, d12, [sp, #16]             ; 16-byte Folded Spill
	stp	d11, d10, [sp, #32]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #48]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #64]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #80]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #96]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #112]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #144]            ; 16-byte Folded Spill
	add	x29, sp, #144
	sub	sp, sp, #2784
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	.cfi_offset b12, -136
	.cfi_offset b13, -144
	.cfi_offset b14, -152
	.cfi_offset b15, -160
Lloh159:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh160:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh161:
	ldr	x8, [x8]
	stur	x8, [x29, #-168]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB8_216
; %bb.1:
Lloh162:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh163:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh164:
	ldr	w8, [x8]
Lloh165:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh166:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh167:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB8_6
; %bb.2:
Ltmp422:
Lloh168:
	adrp	x0, _gLock@PAGE
Lloh169:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp423:
; %bb.3:
Lloh170:
	adrp	x8, _gState@PAGE+2376
Lloh171:
	add	x8, x8, _gState@PAGEOFF+2376
	str	wzr, [x8]
	strb	wzr, [x8, #4]
Ltmp424:
Lloh172:
	adrp	x0, _gLock@PAGE
Lloh173:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp425:
; %bb.4:
Ltmp426:
	bl	_tg_forget_window
Ltmp427:
; %bb.5:
	adrp	x8, _gAppliedSBpid@PAGE
	str	xzr, [x8, _gAppliedSBpid@PAGEOFF]
	b	LBB8_216
LBB8_6:
Ltmp126:
	mov	x20, x0
	bl	_tg_check_failures
Ltmp127:
; %bb.7:
Ltmp128:
	bl	_tg_drop_stale_window_if_needed
Ltmp129:
; %bb.8:
	adrp	x8, _gScriptOwned@PAGE
	ldrb	w8, [x8, _gScriptOwned@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB8_11
; %bb.9:
Ltmp418:
	bl	_tg_refresh_geometry
Ltmp419:
; %bb.10:
Ltmp420:
	bl	_tg_apply_effective_state
Ltmp421:
	b	LBB8_216
LBB8_11:
Ltmp130:
Lloh174:
	adrp	x0, l__unnamed_cfstring_.177@PAGE
Lloh175:
	add	x0, x0, l__unnamed_cfstring_.177@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_tg_pref_bool
	str	w0, [sp, #200]                  ; 4-byte Folded Spill
Ltmp131:
; %bb.12:
Ltmp133:
Lloh176:
	adrp	x0, l__unnamed_cfstring_.180@PAGE
Lloh177:
	add	x0, x0, l__unnamed_cfstring_.180@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_tg_pref_bool
Ltmp134:
; %bb.13:
Ltmp136:
	mov	x21, x0
Lloh178:
	adrp	x0, l__unnamed_cfstring_.183@PAGE
Lloh179:
	add	x0, x0, l__unnamed_cfstring_.183@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_tg_pref_bool
Ltmp137:
; %bb.14:
Ltmp139:
	str	w0, [sp, #196]                  ; 4-byte Folded Spill
Lloh180:
	adrp	x0, l__unnamed_cfstring_.195@PAGE
Lloh181:
	add	x0, x0, l__unnamed_cfstring_.195@PAGEOFF
Lloh182:
	adrp	x8, lCPI8_0@PAGE
Lloh183:
	ldr	d0, [x8, lCPI8_0@PAGEOFF]
	bl	_tg_pref_double
Ltmp140:
; %bb.15:
	frinta	d0, d0
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
Lloh184:
	adrp	x9, lCPI8_1@PAGE
Lloh185:
	ldr	d1, [x9, lCPI8_1@PAGEOFF]
	fcmp	d0, d1
	fcsel	d1, d1, d0, gt
	mov	x19, #9218868437227405311       ; =0x7fefffffffffffff
	cmp	x8, x19
	fmov	d2, #5.00000000
	fccmp	d0, d2, #8, le
	fcsel	d14, d2, d1, mi
Ltmp142:
Lloh186:
	adrp	x0, l__unnamed_cfstring_.199@PAGE
Lloh187:
	add	x0, x0, l__unnamed_cfstring_.199@PAGEOFF
	fmov	d0, #24.00000000
	bl	_tg_pref_double
Ltmp143:
; %bb.16:
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
	mov	x9, #4641240890982006784        ; =0x4069000000000000
	fmov	d1, x9
	fcmp	d0, d1
	fcsel	d1, d1, d0, gt
	cmp	x8, x19
	fmov	d8, #1.00000000
	fccmp	d0, d8, #8, le
	fcsel	d0, d8, d1, mi
	str	d0, [sp, #184]                  ; 8-byte Folded Spill
Ltmp145:
Lloh188:
	adrp	x0, l__unnamed_cfstring_.204@PAGE
Lloh189:
	add	x0, x0, l__unnamed_cfstring_.204@PAGEOFF
	fmov	d0, #3.00000000
	bl	_tg_pref_double
Ltmp146:
; %bb.17:
	str	w21, [sp, #180]                 ; 4-byte Folded Spill
	frinta	d0, d0
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
Lloh190:
	adrp	x9, lCPI8_2@PAGE
Lloh191:
	ldr	d1, [x9, lCPI8_2@PAGEOFF]
	fcmp	d0, d1
	fcsel	d1, d1, d0, gt
	cmp	x8, x19
	fccmp	d0, d8, #8, le
	fcsel	d15, d8, d1, mi
Ltmp148:
Lloh192:
	adrp	x0, l__unnamed_cfstring_.209@PAGE
Lloh193:
	add	x0, x0, l__unnamed_cfstring_.209@PAGEOFF
	fmov	d0, #24.00000000
	bl	_tg_pref_double
Ltmp149:
; %bb.18:
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
Lloh194:
	adrp	x9, lCPI8_3@PAGE
Lloh195:
	ldr	d1, [x9, lCPI8_3@PAGEOFF]
	fcmp	d0, d1
	fcsel	d1, d1, d0, gt
	cmp	x8, x19
	fmov	d2, #2.00000000
	fccmp	d0, d2, #8, le
	fcsel	d13, d2, d1, mi
Ltmp150:
	bl	_tg_refresh_geometry
Ltmp151:
; %bb.19:
Ltmp153:
Lloh196:
	adrp	x0, _gLock@PAGE
Lloh197:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp154:
; %bb.20:
Lloh198:
	adrp	x8, _gState@PAGE+2424
Lloh199:
	add	x8, x8, _gState@PAGEOFF+2424
	ldr	w21, [x8]
	ldp	d8, d9, [x8, #16]
Ltmp155:
Lloh200:
	adrp	x0, _gLock@PAGE
Lloh201:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp156:
; %bb.21:
	add	x19, sp, #320
	add	x0, sp, #1096
	mov	w1, #1536                       ; =0x600
	bl	_bzero
	add	x0, sp, #456
	mov	w1, #640                        ; =0x280
	bl	_bzero
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x19, #96]
	stp	q0, q0, [x19, #64]
	stp	q0, q0, [sp, #320]
	str	q0, [sp, #352]
	str	q0, [x19, #48]
	cbz	w20, LBB8_73
; %bb.22:
Ltmp158:
Lloh202:
	adrp	x0, l__unnamed_cfstring_.69@PAGE
Lloh203:
	add	x0, x0, l__unnamed_cfstring_.69@PAGEOFF
Lloh204:
	adrp	x1, l__unnamed_cfstring_.510@PAGE
Lloh205:
	add	x1, x1, l__unnamed_cfstring_.510@PAGEOFF
	bl	_tg_pref_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp159:
; %bb.23:
	mov	x23, x0
	bl	_objc_retain
Lloh206:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh207:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp160:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp161:
; %bb.24:
Ltmp162:
	mov	x0, x23
	bl	_objc_opt_isKindOfClass
Ltmp163:
; %bb.25:
	tbz	w0, #0, LBB8_74
; %bb.26:
Lloh208:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.467@PAGE
Lloh209:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.467@PAGEOFF]
Ltmp164:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp165:
; %bb.27:
	cbz	x0, LBB8_74
; %bb.28:
Lloh210:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.515@PAGE
Lloh211:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.515@PAGEOFF]
Ltmp166:
	mov	x0, x23
	mov	w2, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
Ltmp167:
; %bb.29:
	ldr	x2, [sp, #216]                  ; 8-byte Folded Reload
	cbz	x2, LBB8_75
; %bb.30:
Lloh212:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.516@PAGE
Lloh213:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.516@PAGEOFF]
Lloh214:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.518@PAGE
Lloh215:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.518@PAGEOFF]
Ltmp168:
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]                  ; 8-byte Folded Spill
Ltmp169:
LBB8_31:
Lloh216:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.404@PAGE
Lloh217:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.404@PAGEOFF]
Ltmp171:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp172:
; %bb.32:
Ltmp173:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp174:
; %bb.33:
	tbz	w0, #0, LBB8_76
; %bb.34:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #256]
	ldr	x19, [sp, #224]                 ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
Lloh218:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.406@PAGE
Lloh219:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.406@PAGEOFF]
Ltmp175:
	add	x2, sp, #256
	add	x3, sp, #2632
	mov	x0, x19
	str	x1, [sp, #168]                  ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp176:
; %bb.35:
	mov	x19, x0
	cbz	x0, LBB8_77
; %bb.36:
	str	wzr, [sp, #204]                 ; 4-byte Folded Spill
	cmp	w21, #0
	cset	w8, ne
	fmov	d0, #1.00000000
	fcmp	d8, d0
	cset	w9, gt
	fcmp	d9, d0
	csel	w9, wzr, w9, le
	ldr	x10, [sp, #272]
	ldr	x21, [x10]
	tst	w9, w8
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.401@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.408@PAGE
	movi.2d	v0, #0000000000000000
	fcsel	d8, d8, d0, ne
	fcsel	d9, d9, d0, ne
LBB8_37:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB8_38 Depth 2
	mov	x25, #0                         ; =0x0
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.401@PAGEOFF]
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.408@PAGEOFF]
	str	x8, [sp, #208]                  ; 8-byte Folded Spill
LBB8_38:                                ;   Parent Loop BB8_37 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	LBB8_40
; %bb.39:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp177:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp178:
LBB8_40:                                ;   in Loop: Header=BB8_38 Depth=2
	ldr	w8, [sp, #204]                  ; 4-byte Folded Reload
	cmp	w8, #63
	b.gt	LBB8_78
; %bb.41:                               ;   in Loop: Header=BB8_38 Depth=2
	ldr	x8, [sp, #264]
	add	x8, x8, x25, lsl #3
	ldr	x22, [x8]
Lloh220:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh221:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Ltmp179:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp180:
; %bb.42:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp181:
	mov	x0, x22
	bl	_objc_opt_isKindOfClass
Ltmp182:
; %bb.43:                               ;   in Loop: Header=BB8_38 Depth=2
	tbz	w0, #0, LBB8_70
; %bb.44:                               ;   in Loop: Header=BB8_38 Depth=2
	mov	x0, x22
	bl	_objc_retain
Ltmp183:
	mov	x0, x22
	mov	x1, x28
Lloh222:
	adrp	x2, l__unnamed_cfstring_.332@PAGE
Lloh223:
	add	x2, x2, l__unnamed_cfstring_.332@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp184:
; %bb.45:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp185:
	mov	x26, x0
	mov	x0, x22
	mov	x1, x28
Lloh224:
	adrp	x2, l__unnamed_cfstring_.335@PAGE
Lloh225:
	add	x2, x2, l__unnamed_cfstring_.335@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp186:
; %bb.46:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp187:
	mov	x27, x0
	mov	x0, x22
	mov	x1, x28
Lloh226:
	adrp	x2, l__unnamed_cfstring_.338@PAGE
Lloh227:
	add	x2, x2, l__unnamed_cfstring_.338@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp188:
; %bb.47:                               ;   in Loop: Header=BB8_38 Depth=2
	mov	x24, x0
Lloh228:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh229:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp189:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp190:
; %bb.48:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp191:
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
Ltmp192:
; %bb.49:                               ;   in Loop: Header=BB8_38 Depth=2
	tbz	w0, #0, LBB8_66
; %bb.50:                               ;   in Loop: Header=BB8_38 Depth=2
Lloh230:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh231:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp193:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp194:
; %bb.51:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp195:
	mov	x0, x27
	bl	_objc_opt_isKindOfClass
Ltmp196:
; %bb.52:                               ;   in Loop: Header=BB8_38 Depth=2
	tbz	w0, #0, LBB8_66
; %bb.53:                               ;   in Loop: Header=BB8_38 Depth=2
Lloh232:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh233:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp197:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp198:
; %bb.54:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp199:
	mov	x0, x24
	bl	_objc_opt_isKindOfClass
Ltmp200:
; %bb.55:                               ;   in Loop: Header=BB8_38 Depth=2
	tbnz	w0, #0, LBB8_58
; %bb.56:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp201:
	mov	x0, x24
	bl	_objc_release
Ltmp202:
; %bb.57:                               ;   in Loop: Header=BB8_38 Depth=2
Lloh234:
	adrp	x24, l__unnamed_nsconstantdoublenumber_@PAGE
Lloh235:
	add	x24, x24, l__unnamed_nsconstantdoublenumber_@PAGEOFF
LBB8_58:                                ;   in Loop: Header=BB8_38 Depth=2
Ltmp203:
	mov	x0, x26
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp204:
; %bb.59:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp205:
	mov.16b	v10, v0
	mov	x0, x27
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp206:
; %bb.60:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp207:
	mov.16b	v11, v0
	mov	x0, x24
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp208:
; %bb.61:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp209:
	mov.16b	v12, v0
	mov.16b	v0, v10
	mov.16b	v1, v11
	bl	_tg_point_valid
Ltmp210:
; %bb.62:                               ;   in Loop: Header=BB8_38 Depth=2
	fmov	x8, d12
	and	x8, x8, #0x7fffffffffffffff
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x8, x9
	cset	w8, gt
	cbz	w0, LBB8_66
; %bb.63:                               ;   in Loop: Header=BB8_38 Depth=2
	tbnz	w8, #0, LBB8_66
; %bb.64:                               ;   in Loop: Header=BB8_38 Depth=2
	stp	d10, d11, [sp, #232]
	str	d12, [sp, #248]
Ltmp211:
	add	x0, sp, #232
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_validate_circle
Ltmp212:
; %bb.65:                               ;   in Loop: Header=BB8_38 Depth=2
	ldr	w9, [sp, #204]                  ; 4-byte Folded Reload
	mov	w8, #24                         ; =0x18
	add	x10, sp, #1096
	smaddl	x8, w9, w8, x10
	add	w9, w9, #1
	ldur	q0, [sp, #232]
	str	q0, [x8]
	ldr	x10, [sp, #248]
	str	x10, [x8, #16]
	str	w9, [sp, #204]                  ; 4-byte Folded Spill
LBB8_66:                                ;   in Loop: Header=BB8_38 Depth=2
Ltmp214:
	mov	x0, x24
	bl	_objc_release
Ltmp215:
; %bb.67:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp216:
	mov	x0, x27
	bl	_objc_release
Ltmp217:
; %bb.68:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp218:
	mov	x0, x26
	bl	_objc_release
Ltmp219:
; %bb.69:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp220:
	mov	x0, x22
	bl	_objc_release
Ltmp221:
LBB8_70:                                ;   in Loop: Header=BB8_38 Depth=2
	add	x25, x25, #1
	cmp	x19, x25
	b.ne	LBB8_38
; %bb.71:                               ;   in Loop: Header=BB8_37 Depth=1
Ltmp222:
	add	x2, sp, #256
	add	x3, sp, #2632
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp223:
; %bb.72:                               ;   in Loop: Header=BB8_37 Depth=1
	mov	x19, x0
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.401@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.408@PAGE
	cbnz	x0, LBB8_37
	b	LBB8_78
LBB8_73:
	str	xzr, [sp, #208]                 ; 8-byte Folded Spill
	mov	w21, #0                         ; =0x0
	mov	w19, #0                         ; =0x0
	str	wzr, [sp, #204]                 ; 4-byte Folded Spill
	movi.2d	v8, #0000000000000000
	b	LBB8_204
LBB8_74:
	str	wzr, [sp, #204]                 ; 4-byte Folded Spill
	b	LBB8_81
LBB8_75:
	str	wzr, [sp, #204]                 ; 4-byte Folded Spill
	b	LBB8_80
LBB8_76:
	str	wzr, [sp, #204]                 ; 4-byte Folded Spill
	b	LBB8_79
LBB8_77:
	str	wzr, [sp, #204]                 ; 4-byte Folded Spill
LBB8_78:
Ltmp225:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp226:
LBB8_79:
Ltmp227:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp228:
LBB8_80:
Ltmp229:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp230:
LBB8_81:
Ltmp231:
	mov	x0, x23
	bl	_objc_release
Ltmp232:
; %bb.82:
Ltmp233:
	mov	x0, x23
	bl	_objc_release
Ltmp234:
; %bb.83:
Ltmp235:
Lloh236:
	adrp	x0, l__unnamed_cfstring_.72@PAGE
Lloh237:
	add	x0, x0, l__unnamed_cfstring_.72@PAGEOFF
Lloh238:
	adrp	x1, l__unnamed_cfstring_.365@PAGE
Lloh239:
	add	x1, x1, l__unnamed_cfstring_.365@PAGEOFF
	bl	_tg_pref_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]                  ; 8-byte Folded Spill
Ltmp236:
; %bb.84:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_retain
Lloh240:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh241:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp237:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp238:
; %bb.85:
Ltmp239:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp240:
; %bb.86:
	movi.2d	v8, #0000000000000000
	tbz	w0, #0, LBB8_100
; %bb.87:
Lloh242:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.467@PAGE
Lloh243:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.467@PAGEOFF]
Ltmp241:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp242:
; %bb.88:
	cbz	x0, LBB8_100
; %bb.89:
Lloh244:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.515@PAGE
Lloh245:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.515@PAGEOFF]
Ltmp243:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	mov	w2, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]                  ; 8-byte Folded Spill
Ltmp244:
; %bb.90:
	ldr	x2, [sp, #136]                  ; 8-byte Folded Reload
	cbz	x2, LBB8_101
; %bb.91:
Lloh246:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.516@PAGE
Lloh247:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.516@PAGEOFF]
Lloh248:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.518@PAGE
Lloh249:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.518@PAGEOFF]
Ltmp245:
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
Ltmp246:
LBB8_92:
Lloh250:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh251:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Ltmp248:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp249:
; %bb.93:
Ltmp250:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp251:
; %bb.94:
	tbz	w0, #0, LBB8_102
; %bb.95:
	ldr	x19, [sp, #144]                 ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
Lloh252:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.401@PAGE
Lloh253:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.401@PAGEOFF]
Ltmp252:
Lloh254:
	adrp	x2, l__unnamed_cfstring_.103@PAGE
Lloh255:
	add	x2, x2, l__unnamed_cfstring_.103@PAGEOFF
	mov	x0, x19
	str	x1, [sp, #216]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp253:
; %bb.96:
	mov	x19, x0
Lloh256:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.404@PAGE
Lloh257:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.404@PAGEOFF]
Ltmp254:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp255:
; %bb.97:
Ltmp256:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp257:
; %bb.98:
	tbz	w0, #0, LBB8_103
; %bb.99:
Ltmp258:
Lloh258:
	adrp	x2, l__unnamed_cfstring_.103@PAGE
Lloh259:
	add	x2, x2, l__unnamed_cfstring_.103@PAGEOFF
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]                  ; 8-byte Folded Spill
Ltmp259:
	b	LBB8_104
LBB8_100:
	str	xzr, [sp, #208]                 ; 8-byte Folded Spill
	mov	w21, #0                         ; =0x0
	mov	w19, #0                         ; =0x0
	b	LBB8_202
LBB8_101:
	str	xzr, [sp, #208]                 ; 8-byte Folded Spill
	mov	w21, #0                         ; =0x0
	mov	w19, #0                         ; =0x0
	b	LBB8_201
LBB8_102:
	str	xzr, [sp, #208]                 ; 8-byte Folded Spill
	mov	w21, #0                         ; =0x0
	mov	w19, #0                         ; =0x0
	movi.2d	v8, #0000000000000000
	b	LBB8_200
LBB8_103:
	str	xzr, [sp, #152]                 ; 8-byte Folded Spill
LBB8_104:
Ltmp260:
	mov	x0, x19
	bl	_objc_release
Ltmp261:
; %bb.105:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #256]
	ldr	x19, [sp, #152]                 ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
Lloh260:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.406@PAGE
Lloh261:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.406@PAGEOFF]
Ltmp262:
	add	x2, sp, #256
	add	x3, sp, #2632
	mov	x0, x19
	str	x1, [sp, #8]                    ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp263:
; %bb.106:
	cbz	x0, LBB8_170
; %bb.107:
	str	xzr, [sp, #208]                 ; 8-byte Folded Spill
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	stp	x0, x8, [sp, #160]              ; 16-byte Folded Spill
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.403@PAGE
	movi.2d	v0, #0xffffffffffffffff
	fneg.2d	v1, v0
	mov	x8, #9218868437227405312        ; =0x7ff0000000000000
	dup.2d	v0, x8
	stp	q0, q1, [sp, #32]               ; 32-byte Folded Spill
Lloh262:
	adrp	x8, lCPI8_4@PAGE
Lloh263:
	ldr	q0, [x8, lCPI8_4@PAGEOFF]
	str	q0, [sp, #16]                   ; 16-byte Folded Spill
LBB8_108:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB8_109 Depth 2
	mov	x26, #0                         ; =0x0
Lloh264:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.408@PAGE
Lloh265:
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.408@PAGEOFF]
Lloh266:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.522@PAGE
Lloh267:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.522@PAGEOFF]
	str	x8, [sp, #72]                   ; 8-byte Folded Spill
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.403@PAGEOFF]
	stp	x8, x10, [sp, #120]             ; 16-byte Folded Spill
LBB8_109:                               ;   Parent Loop BB8_108 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	ldr	x9, [sp, #168]                  ; 8-byte Folded Reload
	cmp	x8, x9
	b.eq	LBB8_111
; %bb.110:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp264:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp265:
LBB8_111:                               ;   in Loop: Header=BB8_109 Depth=2
	ldr	x8, [sp, #208]                  ; 8-byte Folded Reload
	cmp	w8, #15
	b.gt	LBB8_171
; %bb.112:                              ;   in Loop: Header=BB8_109 Depth=2
	ldr	x8, [sp, #264]
	add	x8, x8, x26, lsl #3
	ldr	x25, [x8]
Lloh268:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh269:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Ltmp266:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp267:
; %bb.113:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp268:
	mov	x0, x25
	bl	_objc_opt_isKindOfClass
Ltmp269:
; %bb.114:                              ;   in Loop: Header=BB8_109 Depth=2
	tbz	w0, #0, LBB8_167
; %bb.115:                              ;   in Loop: Header=BB8_109 Depth=2
	mov	x0, x25
	bl	_objc_retain
Ltmp270:
	mov	x0, x25
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
Lloh270:
	adrp	x2, l__unnamed_cfstring_.332@PAGE
Lloh271:
	add	x2, x2, l__unnamed_cfstring_.332@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp271:
; %bb.116:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp272:
	mov	x24, x0
	mov	x0, x25
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
Lloh272:
	adrp	x2, l__unnamed_cfstring_.335@PAGE
Lloh273:
	add	x2, x2, l__unnamed_cfstring_.335@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp273:
; %bb.117:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp274:
	mov	x27, x0
	mov	x0, x25
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
Lloh274:
	adrp	x2, l__unnamed_cfstring_.338@PAGE
Lloh275:
	add	x2, x2, l__unnamed_cfstring_.338@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp275:
; %bb.118:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp276:
	mov	x21, x0
	mov	x0, x25
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
Lloh276:
	adrp	x2, l__unnamed_cfstring_.346@PAGE
Lloh277:
	add	x2, x2, l__unnamed_cfstring_.346@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp277:
; %bb.119:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp278:
	mov	x22, x0
	mov	x0, x25
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
Lloh278:
	adrp	x2, l__unnamed_cfstring_.349@PAGE
Lloh279:
	add	x2, x2, l__unnamed_cfstring_.349@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp279:
; %bb.120:                              ;   in Loop: Header=BB8_109 Depth=2
	mov	x19, x0
Lloh280:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh281:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp280:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp281:
; %bb.121:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp282:
	mov	x0, x24
	bl	_objc_opt_isKindOfClass
Ltmp283:
; %bb.122:                              ;   in Loop: Header=BB8_109 Depth=2
	tbz	w0, #0, LBB8_161
; %bb.123:                              ;   in Loop: Header=BB8_109 Depth=2
Lloh282:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh283:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp284:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp285:
; %bb.124:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp286:
	mov	x0, x27
	bl	_objc_opt_isKindOfClass
Ltmp287:
; %bb.125:                              ;   in Loop: Header=BB8_109 Depth=2
	tbz	w0, #0, LBB8_161
; %bb.126:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp288:
	mov	x0, x24
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp289:
; %bb.127:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp290:
	mov.16b	v8, v0
	mov	x0, x27
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp291:
; %bb.128:                              ;   in Loop: Header=BB8_109 Depth=2
	mov.16b	v9, v0
Lloh284:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh285:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp292:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp293:
; %bb.129:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp294:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp295:
; %bb.130:                              ;   in Loop: Header=BB8_109 Depth=2
	fmov	d0, #24.00000000
	str	q0, [sp, #96]                   ; 16-byte Folded Spill
	tbz	w0, #0, LBB8_132
; %bb.131:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp296:
	mov	x0, x21
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
                                        ; kill: def $d0 killed $d0 def $q0
	str	q0, [sp, #96]                   ; 16-byte Folded Spill
Ltmp297:
LBB8_132:                               ;   in Loop: Header=BB8_109 Depth=2
Lloh286:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh287:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp298:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp299:
; %bb.133:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp300:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp301:
; %bb.134:                              ;   in Loop: Header=BB8_109 Depth=2
	movi.2d	v0, #0000000000000000
	str	q0, [sp, #80]                   ; 16-byte Folded Spill
	tbz	w0, #0, LBB8_136
; %bb.135:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp302:
	mov	x0, x19
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
                                        ; kill: def $d0 killed $d0 def $q0
	str	q0, [sp, #80]                   ; 16-byte Folded Spill
Ltmp303:
LBB8_136:                               ;   in Loop: Header=BB8_109 Depth=2
Lloh288:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh289:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp304:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp305:
; %bb.137:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp306:
	mov	x0, x22
	bl	_objc_opt_isKindOfClass
Ltmp307:
; %bb.138:                              ;   in Loop: Header=BB8_109 Depth=2
	tbz	w0, #0, LBB8_141
; %bb.139:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp308:
	mov	x0, x22
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp309:
; %bb.140:                              ;   in Loop: Header=BB8_109 Depth=2
	mov	x28, x0
	b	LBB8_142
LBB8_141:                               ;   in Loop: Header=BB8_109 Depth=2
	mov	w28, #0                         ; =0x0
LBB8_142:                               ;   in Loop: Header=BB8_109 Depth=2
Ltmp310:
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_point_valid
Ltmp311:
; %bb.143:                              ;   in Loop: Header=BB8_109 Depth=2
	cbz	w0, LBB8_161
; %bb.144:                              ;   in Loop: Header=BB8_109 Depth=2
	ldp	x8, x1, [sp, #208]              ; 16-byte Folded Reload
	mov	w9, #40                         ; =0x28
	add	x10, sp, #456
	smaddl	x8, w8, w9, x10
	ldp	q2, q0, [sp, #80]               ; 32-byte Folded Reload
	mov.d	v2[1], v0[0]
	stp	d8, d9, [x8]
	ldp	q1, q0, [sp, #32]               ; 32-byte Folded Reload
	and.16b	v0, v2, v0
	cmgt.2d	v0, v1, v0
	ldr	q1, [sp, #16]                   ; 16-byte Folded Reload
	bsl.16b	v0, v2, v1
	stur	q0, [x8, #24]
	str	w28, [x8, #16]
Ltmp312:
	mov	x0, x25
Lloh290:
	adrp	x2, l__unnamed_cfstring_.106@PAGE
Lloh291:
	add	x2, x2, l__unnamed_cfstring_.106@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp313:
; %bb.145:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp314:
	mov	x28, x0
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_opt_respondsToSelector
Ltmp315:
; %bb.146:                              ;   in Loop: Header=BB8_109 Depth=2
	ldr	x8, [sp, #208]                  ; 8-byte Folded Reload
	sxtw	x9, w8
	str	x9, [sp, #96]                   ; 8-byte Folded Spill
	tbz	w0, #0, LBB8_150
; %bb.147:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp316:
	mov	x0, x25
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
Lloh292:
	adrp	x2, l__unnamed_cfstring_.106@PAGE
Lloh293:
	add	x2, x2, l__unnamed_cfstring_.106@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp317:
; %bb.148:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp318:
	mov	x23, x0
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp319:
; %bb.149:                              ;   in Loop: Header=BB8_109 Depth=2
	add	x8, sp, #384
	ldr	x9, [sp, #96]                   ; 8-byte Folded Reload
	add	x8, x8, x9, lsl #2
	str	w0, [x8]
Ltmp320:
	mov	x0, x23
	bl	_objc_release
Ltmp321:
	b	LBB8_151
LBB8_150:                               ;   in Loop: Header=BB8_109 Depth=2
	add	x8, sp, #384
	add	x8, x8, x9, lsl #2
	str	wzr, [x8]
LBB8_151:                               ;   in Loop: Header=BB8_109 Depth=2
Ltmp322:
	mov	x0, x28
	bl	_objc_release
Ltmp323:
; %bb.152:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp324:
	mov	x0, x25
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
Lloh294:
	adrp	x2, l__unnamed_cfstring_.352@PAGE
Lloh295:
	add	x2, x2, l__unnamed_cfstring_.352@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp325:
; %bb.153:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp326:
	mov	x28, x0
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_opt_respondsToSelector
Ltmp327:
; %bb.154:                              ;   in Loop: Header=BB8_109 Depth=2
	tbz	w0, #0, LBB8_158
; %bb.155:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp328:
	mov	x0, x25
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
Lloh296:
	adrp	x2, l__unnamed_cfstring_.352@PAGE
Lloh297:
	add	x2, x2, l__unnamed_cfstring_.352@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp329:
; %bb.156:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp330:
	mov	x23, x0
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp331:
; %bb.157:                              ;   in Loop: Header=BB8_109 Depth=2
	add	x8, sp, #320
	ldr	x9, [sp, #96]                   ; 8-byte Folded Reload
	add	x8, x8, x9, lsl #2
	str	w0, [x8]
Ltmp333:
	mov	x0, x23
	bl	_objc_release
Ltmp334:
	b	LBB8_159
LBB8_158:                               ;   in Loop: Header=BB8_109 Depth=2
	add	x8, sp, #320
	ldr	x9, [sp, #96]                   ; 8-byte Folded Reload
	add	x8, x8, x9, lsl #2
	str	wzr, [x8]
LBB8_159:                               ;   in Loop: Header=BB8_109 Depth=2
Ltmp335:
	mov	x0, x28
	bl	_objc_release
Ltmp336:
; %bb.160:                              ;   in Loop: Header=BB8_109 Depth=2
	ldr	x8, [sp, #208]                  ; 8-byte Folded Reload
	add	w8, w8, #1
	str	x8, [sp, #208]                  ; 8-byte Folded Spill
LBB8_161:                               ;   in Loop: Header=BB8_109 Depth=2
Ltmp337:
	mov	x0, x19
	bl	_objc_release
Ltmp338:
; %bb.162:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp339:
	mov	x0, x22
	bl	_objc_release
Ltmp340:
; %bb.163:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp341:
	mov	x0, x21
	bl	_objc_release
Ltmp342:
; %bb.164:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp343:
	mov	x0, x27
	bl	_objc_release
Ltmp344:
; %bb.165:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp345:
	mov	x0, x24
	bl	_objc_release
Ltmp346:
; %bb.166:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp347:
	mov	x0, x25
	bl	_objc_release
Ltmp348:
LBB8_167:                               ;   in Loop: Header=BB8_109 Depth=2
	add	x26, x26, #1
	ldr	x8, [sp, #160]                  ; 8-byte Folded Reload
	cmp	x8, x26
	b.ne	LBB8_109
; %bb.168:                              ;   in Loop: Header=BB8_108 Depth=1
Ltmp349:
	add	x2, sp, #256
	add	x3, sp, #2632
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp350:
; %bb.169:                              ;   in Loop: Header=BB8_108 Depth=1
	str	x0, [sp, #160]                  ; 8-byte Folded Spill
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.403@PAGE
	cbnz	x0, LBB8_108
	b	LBB8_171
LBB8_170:
	str	xzr, [sp, #208]                 ; 8-byte Folded Spill
LBB8_171:
Ltmp352:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp353:
; %bb.172:
Ltmp354:
Lloh298:
	adrp	x2, l__unnamed_cfstring_.288@PAGE
Lloh299:
	add	x2, x2, l__unnamed_cfstring_.288@PAGEOFF
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp355:
; %bb.173:
	mov	x19, x0
Lloh300:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh301:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp356:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp357:
; %bb.174:
Ltmp358:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp359:
; %bb.175:
	movi.2d	v8, #0000000000000000
	tbz	w0, #0, LBB8_179
; %bb.176:
Ltmp360:
Lloh302:
	adrp	x2, l__unnamed_cfstring_.288@PAGE
Lloh303:
	add	x2, x2, l__unnamed_cfstring_.288@PAGEOFF
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp361:
; %bb.177:
	mov	x21, x0
Lloh304:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.408@PAGE
Lloh305:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.408@PAGEOFF]
Ltmp362:
	bl	_objc_msgSend
Ltmp363:
; %bb.178:
Ltmp364:
	mov.16b	v8, v0
	mov	x0, x21
	bl	_objc_release
Ltmp365:
LBB8_179:
Ltmp366:
	mov	x0, x19
	bl	_objc_release
Ltmp367:
; %bb.180:
Ltmp368:
Lloh306:
	adrp	x2, l__unnamed_cfstring_.95@PAGE
Lloh307:
	add	x2, x2, l__unnamed_cfstring_.95@PAGEOFF
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp369:
; %bb.181:
	mov	x21, x0
Lloh308:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh309:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp370:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp371:
; %bb.182:
Ltmp372:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp373:
; %bb.183:
	tbz	w0, #0, LBB8_187
; %bb.184:
Ltmp374:
Lloh310:
	adrp	x2, l__unnamed_cfstring_.95@PAGE
Lloh311:
	add	x2, x2, l__unnamed_cfstring_.95@PAGEOFF
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp375:
; %bb.185:
	mov	x22, x0
Lloh312:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.522@PAGE
Lloh313:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.522@PAGEOFF]
Ltmp376:
	bl	_objc_msgSend
Ltmp377:
; %bb.186:
Ltmp378:
	mov	x19, x0
	mov	x0, x22
	bl	_objc_release
Ltmp379:
	b	LBB8_188
LBB8_187:
	mov	w19, #0                         ; =0x0
LBB8_188:
Ltmp380:
	mov	x0, x21
	bl	_objc_release
Ltmp381:
; %bb.189:
Ltmp382:
Lloh314:
	adrp	x2, l__unnamed_cfstring_.106@PAGE
Lloh315:
	add	x2, x2, l__unnamed_cfstring_.106@PAGEOFF
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp383:
; %bb.190:
	mov	x22, x0
Lloh316:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh317:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp384:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp385:
; %bb.191:
Ltmp386:
	mov	x0, x22
	bl	_objc_opt_isKindOfClass
Ltmp387:
; %bb.192:
	tbz	w0, #0, LBB8_196
; %bb.193:
Ltmp388:
Lloh318:
	adrp	x2, l__unnamed_cfstring_.106@PAGE
Lloh319:
	add	x2, x2, l__unnamed_cfstring_.106@PAGEOFF
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp389:
; %bb.194:
	mov	x23, x0
Lloh320:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.522@PAGE
Lloh321:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.522@PAGEOFF]
Ltmp390:
	bl	_objc_msgSend
Ltmp391:
; %bb.195:
Ltmp392:
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
Ltmp393:
	b	LBB8_197
LBB8_196:
	mov	w21, #0                         ; =0x0
LBB8_197:
Ltmp394:
	mov	x0, x22
	bl	_objc_release
Ltmp395:
; %bb.198:
Ltmp396:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp397:
; %bb.199:
Ltmp398:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp399:
LBB8_200:
Ltmp400:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp401:
LBB8_201:
Ltmp402:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp403:
LBB8_202:
Ltmp404:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp405:
; %bb.203:
Ltmp406:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp407:
LBB8_204:
Ltmp408:
Lloh322:
	adrp	x0, _gLock@PAGE
Lloh323:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp409:
; %bb.205:
Lloh324:
	adrp	x8, _gState@PAGE
Lloh325:
	add	x8, x8, _gState@PAGEOFF
	ldr	w9, [sp, #200]                  ; 4-byte Folded Reload
	strb	w9, [x8]
	ldr	w9, [sp, #180]                  ; 4-byte Folded Reload
	strb	w9, [x8, #1]
	ldr	w9, [sp, #196]                  ; 4-byte Folded Reload
	strb	w9, [x8, #2]
	ldr	d0, [sp, #184]                  ; 8-byte Folded Reload
	stp	d14, d0, [x8, #8]
	stp	d15, d13, [x8, #24]
	cbz	w20, LBB8_207
; %bb.206:
	mov	w8, #24                         ; =0x18
	ldr	w22, [sp, #204]                 ; 4-byte Folded Reload
	smull	x2, w22, w8
Lloh326:
	adrp	x20, _gState@PAGE+40
Lloh327:
	add	x20, x20, _gState@PAGEOFF+40
	add	x1, sp, #1096
	mov	x0, x20
	mov	w3, #2472                       ; =0x9a8
	bl	___memcpy_chk
	str	w22, [x20, #1536]
	ldr	x23, [sp, #208]                 ; 8-byte Folded Reload
	mov	x8, x23
	sbfiz	x22, x8, #2, #32
	add	x8, x22, w23, sxtw
	lsl	x2, x8, #3
	add	x0, x20, #1544
	add	x1, sp, #456
	mov	w3, #928                        ; =0x3a0
	bl	___memcpy_chk
	add	x0, x20, #2184
	add	x1, sp, #384
	mov	x2, x22
	mov	w3, #288                        ; =0x120
	bl	___memcpy_chk
	add	x0, x20, #2248
	add	x1, sp, #320
	mov	x2, x22
	mov	w3, #224                        ; =0xe0
	bl	___memcpy_chk
	str	w23, [x20, #2312]
	str	d8, [x20, #2320]
	str	w19, [x20, #2328]
	str	w21, [x20, #2332]
LBB8_207:
	adrp	x8, _gState@PAGE+2504
	ldrb	w8, [x8, _gState@PAGEOFF+2504]
	tbz	w8, #0, LBB8_209
; %bb.208:
	mov	w19, #0                         ; =0x0
	b	LBB8_212
LBB8_209:
	adrp	x8, _gState@PAGE+2380
	ldrb	w8, [x8, _gState@PAGEOFF+2380]
	tbz	w8, #0, LBB8_211
; %bb.210:
	mov	w19, #2                         ; =0x2
	b	LBB8_212
LBB8_211:
Lloh328:
	adrp	x8, _gState@PAGE+1576
Lloh329:
	ldr	w8, [x8, _gState@PAGEOFF+1576]
	cmp	w8, #0
	ldr	w8, [sp, #200]                  ; 4-byte Folded Reload
	csel	w19, wzr, w8, le
LBB8_212:
	adrp	x8, _gState@PAGE+2376
	str	w19, [x8, _gState@PAGEOFF+2376]
Ltmp411:
Lloh330:
	adrp	x0, _gLock@PAGE
Lloh331:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp412:
; %bb.213:
Ltmp413:
	mov	x0, x19
	bl	_tg_sync_window
Ltmp414:
; %bb.214:
Ltmp415:
	bl	_tg_schedule_rings
Ltmp416:
; %bb.215:
Lloh332:
	adrp	x8, _g_inj_sbpid@GOTPAGE
Lloh333:
	ldr	x8, [x8, _g_inj_sbpid@GOTPAGEOFF]
Lloh334:
	ldr	x8, [x8]
	adrp	x9, _gAppliedSBpid@PAGE
	str	x8, [x9, _gAppliedSBpid@PAGEOFF]
LBB8_216:
	ldur	x8, [x29, #-168]
Lloh335:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh336:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh337:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB8_218
; %bb.217:
	add	sp, sp, #2784
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #32]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #16]             ; 16-byte Folded Reload
	ldp	d15, d14, [sp], #160            ; 16-byte Folded Reload
	retab
LBB8_218:
	bl	___stack_chk_fail
LBB8_219:
Ltmp351:
	b	LBB8_237
LBB8_220:
Ltmp224:
	b	LBB8_237
LBB8_221:
Ltmp247:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB8_238
; %bb.222:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
	str	xzr, [sp, #144]                 ; 8-byte Folded Spill
	b	LBB8_92
LBB8_223:
Ltmp170:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB8_238
; %bb.224:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
	str	xzr, [sp, #224]                 ; 8-byte Folded Spill
	b	LBB8_31
LBB8_225:
Ltmp147:
	b	LBB8_237
LBB8_226:
Ltmp144:
	b	LBB8_237
LBB8_227:
Ltmp141:
	b	LBB8_237
LBB8_228:
Ltmp138:
	b	LBB8_237
LBB8_229:
Ltmp135:
	b	LBB8_237
LBB8_230:
Ltmp132:
	b	LBB8_237
LBB8_231:
Ltmp157:
	b	LBB8_237
LBB8_232:
Ltmp152:
	b	LBB8_237
LBB8_233:
Ltmp417:
	b	LBB8_237
LBB8_234:
Ltmp213:
	b	LBB8_237
LBB8_235:
Ltmp410:
	b	LBB8_237
LBB8_236:
Ltmp332:
LBB8_237:
	mov	x19, x0
LBB8_238:
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
	b	LBB8_240
LBB8_239:
Ltmp428:
	mov	x19, x0
	cbz	w1, LBB8_248
LBB8_240:
	cmp	w1, #1
	b.ne	LBB8_248
; %bb.241:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh338:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh339:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh340:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh341:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp429:
	str	x19, [sp]
Lloh342:
	adrp	x2, l__unnamed_cfstring_.513@PAGE
Lloh343:
	add	x2, x2, l__unnamed_cfstring_.513@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp430:
; %bb.242:
Ltmp431:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp432:
; %bb.243:
Ltmp434:
	mov	x0, x20
	bl	_objc_release
Ltmp435:
; %bb.244:
Ltmp436:
	mov	x0, x19
	bl	_objc_release
Ltmp437:
; %bb.245:
	bl	_objc_end_catch
	b	LBB8_216
LBB8_246:
Ltmp433:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB8_248
LBB8_247:
Ltmp438:
	mov	x19, x0
LBB8_248:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh159, Lloh160, Lloh161
	.loh AdrpLdrGotLdr	Lloh165, Lloh166, Lloh167
	.loh AdrpLdrGotLdr	Lloh162, Lloh163, Lloh164
	.loh AdrpAdd	Lloh168, Lloh169
	.loh AdrpAdd	Lloh172, Lloh173
	.loh AdrpAdd	Lloh170, Lloh171
	.loh AdrpAdd	Lloh174, Lloh175
	.loh AdrpAdd	Lloh176, Lloh177
	.loh AdrpAdd	Lloh178, Lloh179
	.loh AdrpLdr	Lloh182, Lloh183
	.loh AdrpAdd	Lloh180, Lloh181
	.loh AdrpAdd	Lloh186, Lloh187
	.loh AdrpLdr	Lloh184, Lloh185
	.loh AdrpAdd	Lloh188, Lloh189
	.loh AdrpAdd	Lloh192, Lloh193
	.loh AdrpLdr	Lloh190, Lloh191
	.loh AdrpLdr	Lloh194, Lloh195
	.loh AdrpAdd	Lloh196, Lloh197
	.loh AdrpAdd	Lloh200, Lloh201
	.loh AdrpAdd	Lloh198, Lloh199
	.loh AdrpAdd	Lloh204, Lloh205
	.loh AdrpAdd	Lloh202, Lloh203
	.loh AdrpLdr	Lloh206, Lloh207
	.loh AdrpLdr	Lloh208, Lloh209
	.loh AdrpLdr	Lloh210, Lloh211
	.loh AdrpLdr	Lloh214, Lloh215
	.loh AdrpAdrp	Lloh212, Lloh214
	.loh AdrpLdr	Lloh212, Lloh213
	.loh AdrpLdr	Lloh216, Lloh217
	.loh AdrpLdr	Lloh218, Lloh219
	.loh AdrpLdr	Lloh220, Lloh221
	.loh AdrpAdd	Lloh222, Lloh223
	.loh AdrpAdd	Lloh224, Lloh225
	.loh AdrpAdd	Lloh226, Lloh227
	.loh AdrpLdr	Lloh228, Lloh229
	.loh AdrpLdr	Lloh230, Lloh231
	.loh AdrpLdr	Lloh232, Lloh233
	.loh AdrpAdd	Lloh234, Lloh235
	.loh AdrpAdd	Lloh238, Lloh239
	.loh AdrpAdd	Lloh236, Lloh237
	.loh AdrpLdr	Lloh240, Lloh241
	.loh AdrpLdr	Lloh242, Lloh243
	.loh AdrpLdr	Lloh244, Lloh245
	.loh AdrpLdr	Lloh248, Lloh249
	.loh AdrpAdrp	Lloh246, Lloh248
	.loh AdrpLdr	Lloh246, Lloh247
	.loh AdrpLdr	Lloh250, Lloh251
	.loh AdrpAdd	Lloh254, Lloh255
	.loh AdrpLdr	Lloh252, Lloh253
	.loh AdrpLdr	Lloh256, Lloh257
	.loh AdrpAdd	Lloh258, Lloh259
	.loh AdrpLdr	Lloh260, Lloh261
	.loh AdrpLdr	Lloh262, Lloh263
	.loh AdrpLdr	Lloh266, Lloh267
	.loh AdrpAdrp	Lloh264, Lloh266
	.loh AdrpLdr	Lloh264, Lloh265
	.loh AdrpLdr	Lloh268, Lloh269
	.loh AdrpAdd	Lloh270, Lloh271
	.loh AdrpAdd	Lloh272, Lloh273
	.loh AdrpAdd	Lloh274, Lloh275
	.loh AdrpAdd	Lloh276, Lloh277
	.loh AdrpAdd	Lloh278, Lloh279
	.loh AdrpLdr	Lloh280, Lloh281
	.loh AdrpLdr	Lloh282, Lloh283
	.loh AdrpLdr	Lloh284, Lloh285
	.loh AdrpLdr	Lloh286, Lloh287
	.loh AdrpLdr	Lloh288, Lloh289
	.loh AdrpAdd	Lloh290, Lloh291
	.loh AdrpAdd	Lloh292, Lloh293
	.loh AdrpAdd	Lloh294, Lloh295
	.loh AdrpAdd	Lloh296, Lloh297
	.loh AdrpAdd	Lloh298, Lloh299
	.loh AdrpLdr	Lloh300, Lloh301
	.loh AdrpAdd	Lloh302, Lloh303
	.loh AdrpLdr	Lloh304, Lloh305
	.loh AdrpAdd	Lloh306, Lloh307
	.loh AdrpLdr	Lloh308, Lloh309
	.loh AdrpAdd	Lloh310, Lloh311
	.loh AdrpLdr	Lloh312, Lloh313
	.loh AdrpAdd	Lloh314, Lloh315
	.loh AdrpLdr	Lloh316, Lloh317
	.loh AdrpAdd	Lloh318, Lloh319
	.loh AdrpLdr	Lloh320, Lloh321
	.loh AdrpAdd	Lloh322, Lloh323
	.loh AdrpAdd	Lloh324, Lloh325
	.loh AdrpAdd	Lloh326, Lloh327
	.loh AdrpLdr	Lloh328, Lloh329
	.loh AdrpAdd	Lloh330, Lloh331
	.loh AdrpLdrGotLdr	Lloh332, Lloh333, Lloh334
	.loh AdrpLdrGotLdr	Lloh335, Lloh336, Lloh337
	.loh AdrpAdd	Lloh342, Lloh343
	.loh AdrpLdr	Lloh340, Lloh341
	.loh AdrpAdrp	Lloh338, Lloh340
	.loh AdrpLdr	Lloh338, Lloh339
Lfunc_end7:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table8:
Lexception7:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase7-Lttbaseref7
Lttbaseref7:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end7-Lcst_begin7
Lcst_begin7:
	.uleb128 Ltmp422-Lfunc_begin7           ; >> Call Site 1 <<
	.uleb128 Ltmp421-Ltmp422                ;   Call between Ltmp422 and Ltmp421
	.uleb128 Ltmp428-Lfunc_begin7           ;     jumps to Ltmp428
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp130-Lfunc_begin7           ; >> Call Site 2 <<
	.uleb128 Ltmp131-Ltmp130                ;   Call between Ltmp130 and Ltmp131
	.uleb128 Ltmp132-Lfunc_begin7           ;     jumps to Ltmp132
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp133-Lfunc_begin7           ; >> Call Site 3 <<
	.uleb128 Ltmp134-Ltmp133                ;   Call between Ltmp133 and Ltmp134
	.uleb128 Ltmp135-Lfunc_begin7           ;     jumps to Ltmp135
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp136-Lfunc_begin7           ; >> Call Site 4 <<
	.uleb128 Ltmp137-Ltmp136                ;   Call between Ltmp136 and Ltmp137
	.uleb128 Ltmp138-Lfunc_begin7           ;     jumps to Ltmp138
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp139-Lfunc_begin7           ; >> Call Site 5 <<
	.uleb128 Ltmp140-Ltmp139                ;   Call between Ltmp139 and Ltmp140
	.uleb128 Ltmp141-Lfunc_begin7           ;     jumps to Ltmp141
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp142-Lfunc_begin7           ; >> Call Site 6 <<
	.uleb128 Ltmp143-Ltmp142                ;   Call between Ltmp142 and Ltmp143
	.uleb128 Ltmp144-Lfunc_begin7           ;     jumps to Ltmp144
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp145-Lfunc_begin7           ; >> Call Site 7 <<
	.uleb128 Ltmp146-Ltmp145                ;   Call between Ltmp145 and Ltmp146
	.uleb128 Ltmp147-Lfunc_begin7           ;     jumps to Ltmp147
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp148-Lfunc_begin7           ; >> Call Site 8 <<
	.uleb128 Ltmp151-Ltmp148                ;   Call between Ltmp148 and Ltmp151
	.uleb128 Ltmp152-Lfunc_begin7           ;     jumps to Ltmp152
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp153-Lfunc_begin7           ; >> Call Site 9 <<
	.uleb128 Ltmp156-Ltmp153                ;   Call between Ltmp153 and Ltmp156
	.uleb128 Ltmp157-Lfunc_begin7           ;     jumps to Ltmp157
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp156-Lfunc_begin7           ; >> Call Site 10 <<
	.uleb128 Ltmp158-Ltmp156                ;   Call between Ltmp156 and Ltmp158
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp158-Lfunc_begin7           ; >> Call Site 11 <<
	.uleb128 Ltmp159-Ltmp158                ;   Call between Ltmp158 and Ltmp159
	.uleb128 Ltmp410-Lfunc_begin7           ;     jumps to Ltmp410
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp159-Lfunc_begin7           ; >> Call Site 12 <<
	.uleb128 Ltmp160-Ltmp159                ;   Call between Ltmp159 and Ltmp160
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp160-Lfunc_begin7           ; >> Call Site 13 <<
	.uleb128 Ltmp167-Ltmp160                ;   Call between Ltmp160 and Ltmp167
	.uleb128 Ltmp410-Lfunc_begin7           ;     jumps to Ltmp410
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp168-Lfunc_begin7           ; >> Call Site 14 <<
	.uleb128 Ltmp169-Ltmp168                ;   Call between Ltmp168 and Ltmp169
	.uleb128 Ltmp170-Lfunc_begin7           ;     jumps to Ltmp170
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp171-Lfunc_begin7           ; >> Call Site 15 <<
	.uleb128 Ltmp174-Ltmp171                ;   Call between Ltmp171 and Ltmp174
	.uleb128 Ltmp410-Lfunc_begin7           ;     jumps to Ltmp410
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp174-Lfunc_begin7           ; >> Call Site 16 <<
	.uleb128 Ltmp175-Ltmp174                ;   Call between Ltmp174 and Ltmp175
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp175-Lfunc_begin7           ; >> Call Site 17 <<
	.uleb128 Ltmp176-Ltmp175                ;   Call between Ltmp175 and Ltmp176
	.uleb128 Ltmp410-Lfunc_begin7           ;     jumps to Ltmp410
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp177-Lfunc_begin7           ; >> Call Site 18 <<
	.uleb128 Ltmp182-Ltmp177                ;   Call between Ltmp177 and Ltmp182
	.uleb128 Ltmp213-Lfunc_begin7           ;     jumps to Ltmp213
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp182-Lfunc_begin7           ; >> Call Site 19 <<
	.uleb128 Ltmp183-Ltmp182                ;   Call between Ltmp182 and Ltmp183
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp183-Lfunc_begin7           ; >> Call Site 20 <<
	.uleb128 Ltmp200-Ltmp183                ;   Call between Ltmp183 and Ltmp200
	.uleb128 Ltmp213-Lfunc_begin7           ;     jumps to Ltmp213
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp201-Lfunc_begin7           ; >> Call Site 21 <<
	.uleb128 Ltmp202-Ltmp201                ;   Call between Ltmp201 and Ltmp202
	.uleb128 Ltmp438-Lfunc_begin7           ;     jumps to Ltmp438
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp203-Lfunc_begin7           ; >> Call Site 22 <<
	.uleb128 Ltmp212-Ltmp203                ;   Call between Ltmp203 and Ltmp212
	.uleb128 Ltmp213-Lfunc_begin7           ;     jumps to Ltmp213
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp214-Lfunc_begin7           ; >> Call Site 23 <<
	.uleb128 Ltmp221-Ltmp214                ;   Call between Ltmp214 and Ltmp221
	.uleb128 Ltmp438-Lfunc_begin7           ;     jumps to Ltmp438
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp222-Lfunc_begin7           ; >> Call Site 24 <<
	.uleb128 Ltmp223-Ltmp222                ;   Call between Ltmp222 and Ltmp223
	.uleb128 Ltmp224-Lfunc_begin7           ;     jumps to Ltmp224
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp225-Lfunc_begin7           ; >> Call Site 25 <<
	.uleb128 Ltmp234-Ltmp225                ;   Call between Ltmp225 and Ltmp234
	.uleb128 Ltmp438-Lfunc_begin7           ;     jumps to Ltmp438
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp235-Lfunc_begin7           ; >> Call Site 26 <<
	.uleb128 Ltmp236-Ltmp235                ;   Call between Ltmp235 and Ltmp236
	.uleb128 Ltmp410-Lfunc_begin7           ;     jumps to Ltmp410
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp236-Lfunc_begin7           ; >> Call Site 27 <<
	.uleb128 Ltmp237-Ltmp236                ;   Call between Ltmp236 and Ltmp237
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp237-Lfunc_begin7           ; >> Call Site 28 <<
	.uleb128 Ltmp244-Ltmp237                ;   Call between Ltmp237 and Ltmp244
	.uleb128 Ltmp410-Lfunc_begin7           ;     jumps to Ltmp410
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp245-Lfunc_begin7           ; >> Call Site 29 <<
	.uleb128 Ltmp246-Ltmp245                ;   Call between Ltmp245 and Ltmp246
	.uleb128 Ltmp247-Lfunc_begin7           ;     jumps to Ltmp247
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp248-Lfunc_begin7           ; >> Call Site 30 <<
	.uleb128 Ltmp251-Ltmp248                ;   Call between Ltmp248 and Ltmp251
	.uleb128 Ltmp410-Lfunc_begin7           ;     jumps to Ltmp410
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp251-Lfunc_begin7           ; >> Call Site 31 <<
	.uleb128 Ltmp252-Ltmp251                ;   Call between Ltmp251 and Ltmp252
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp252-Lfunc_begin7           ; >> Call Site 32 <<
	.uleb128 Ltmp259-Ltmp252                ;   Call between Ltmp252 and Ltmp259
	.uleb128 Ltmp410-Lfunc_begin7           ;     jumps to Ltmp410
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp260-Lfunc_begin7           ; >> Call Site 33 <<
	.uleb128 Ltmp261-Ltmp260                ;   Call between Ltmp260 and Ltmp261
	.uleb128 Ltmp438-Lfunc_begin7           ;     jumps to Ltmp438
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp261-Lfunc_begin7           ; >> Call Site 34 <<
	.uleb128 Ltmp262-Ltmp261                ;   Call between Ltmp261 and Ltmp262
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp262-Lfunc_begin7           ; >> Call Site 35 <<
	.uleb128 Ltmp263-Ltmp262                ;   Call between Ltmp262 and Ltmp263
	.uleb128 Ltmp410-Lfunc_begin7           ;     jumps to Ltmp410
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp264-Lfunc_begin7           ; >> Call Site 36 <<
	.uleb128 Ltmp269-Ltmp264                ;   Call between Ltmp264 and Ltmp269
	.uleb128 Ltmp332-Lfunc_begin7           ;     jumps to Ltmp332
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp269-Lfunc_begin7           ; >> Call Site 37 <<
	.uleb128 Ltmp270-Ltmp269                ;   Call between Ltmp269 and Ltmp270
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp270-Lfunc_begin7           ; >> Call Site 38 <<
	.uleb128 Ltmp319-Ltmp270                ;   Call between Ltmp270 and Ltmp319
	.uleb128 Ltmp332-Lfunc_begin7           ;     jumps to Ltmp332
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp320-Lfunc_begin7           ; >> Call Site 39 <<
	.uleb128 Ltmp323-Ltmp320                ;   Call between Ltmp320 and Ltmp323
	.uleb128 Ltmp438-Lfunc_begin7           ;     jumps to Ltmp438
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp324-Lfunc_begin7           ; >> Call Site 40 <<
	.uleb128 Ltmp331-Ltmp324                ;   Call between Ltmp324 and Ltmp331
	.uleb128 Ltmp332-Lfunc_begin7           ;     jumps to Ltmp332
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp333-Lfunc_begin7           ; >> Call Site 41 <<
	.uleb128 Ltmp348-Ltmp333                ;   Call between Ltmp333 and Ltmp348
	.uleb128 Ltmp438-Lfunc_begin7           ;     jumps to Ltmp438
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp349-Lfunc_begin7           ; >> Call Site 42 <<
	.uleb128 Ltmp350-Ltmp349                ;   Call between Ltmp349 and Ltmp350
	.uleb128 Ltmp351-Lfunc_begin7           ;     jumps to Ltmp351
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp352-Lfunc_begin7           ; >> Call Site 43 <<
	.uleb128 Ltmp353-Ltmp352                ;   Call between Ltmp352 and Ltmp353
	.uleb128 Ltmp438-Lfunc_begin7           ;     jumps to Ltmp438
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp354-Lfunc_begin7           ; >> Call Site 44 <<
	.uleb128 Ltmp363-Ltmp354                ;   Call between Ltmp354 and Ltmp363
	.uleb128 Ltmp410-Lfunc_begin7           ;     jumps to Ltmp410
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp364-Lfunc_begin7           ; >> Call Site 45 <<
	.uleb128 Ltmp367-Ltmp364                ;   Call between Ltmp364 and Ltmp367
	.uleb128 Ltmp438-Lfunc_begin7           ;     jumps to Ltmp438
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp368-Lfunc_begin7           ; >> Call Site 46 <<
	.uleb128 Ltmp377-Ltmp368                ;   Call between Ltmp368 and Ltmp377
	.uleb128 Ltmp410-Lfunc_begin7           ;     jumps to Ltmp410
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp378-Lfunc_begin7           ; >> Call Site 47 <<
	.uleb128 Ltmp381-Ltmp378                ;   Call between Ltmp378 and Ltmp381
	.uleb128 Ltmp438-Lfunc_begin7           ;     jumps to Ltmp438
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp382-Lfunc_begin7           ; >> Call Site 48 <<
	.uleb128 Ltmp391-Ltmp382                ;   Call between Ltmp382 and Ltmp391
	.uleb128 Ltmp410-Lfunc_begin7           ;     jumps to Ltmp410
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp392-Lfunc_begin7           ; >> Call Site 49 <<
	.uleb128 Ltmp407-Ltmp392                ;   Call between Ltmp392 and Ltmp407
	.uleb128 Ltmp438-Lfunc_begin7           ;     jumps to Ltmp438
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp408-Lfunc_begin7           ; >> Call Site 50 <<
	.uleb128 Ltmp409-Ltmp408                ;   Call between Ltmp408 and Ltmp409
	.uleb128 Ltmp410-Lfunc_begin7           ;     jumps to Ltmp410
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp411-Lfunc_begin7           ; >> Call Site 51 <<
	.uleb128 Ltmp416-Ltmp411                ;   Call between Ltmp411 and Ltmp416
	.uleb128 Ltmp417-Lfunc_begin7           ;     jumps to Ltmp417
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp416-Lfunc_begin7           ; >> Call Site 52 <<
	.uleb128 Ltmp429-Ltmp416                ;   Call between Ltmp416 and Ltmp429
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp429-Lfunc_begin7           ; >> Call Site 53 <<
	.uleb128 Ltmp432-Ltmp429                ;   Call between Ltmp429 and Ltmp432
	.uleb128 Ltmp433-Lfunc_begin7           ;     jumps to Ltmp433
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp434-Lfunc_begin7           ; >> Call Site 54 <<
	.uleb128 Ltmp437-Ltmp434                ;   Call between Ltmp434 and Ltmp437
	.uleb128 Ltmp438-Lfunc_begin7           ;     jumps to Ltmp438
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp437-Lfunc_begin7           ; >> Call Site 55 <<
	.uleb128 Lfunc_end7-Ltmp437             ;   Call between Ltmp437 and Lfunc_end7
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end7:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1925:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1925
Lttbase7:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tg_window_ensure
lCPI9_0:
	.quad	0x3fb999999999999a              ; double 0.10000000000000001
lCPI9_1:
	.quad	0x3fe199999999999a              ; double 0.55000000000000004
lCPI9_2:
	.quad	0x3fee666666666666              ; double 0.94999999999999996
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_tg_window_ensure:                      ; @tg_window_ensure
Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception8
; %bb.0:
	pacibsp
	sub	sp, sp, #160
	stp	d9, d8, [sp, #48]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #64]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #80]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #96]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #112]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #144]            ; 16-byte Folded Spill
	add	x29, sp, #144
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	adrp	x19, _gWin@PAGE
	ldr	x8, [x19, _gWin@PAGEOFF]
Lloh344:
	adrp	x9, _gRoot@PAGE
Lloh345:
	ldr	x9, [x9, _gRoot@PAGEOFF]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	b.ne	LBB9_4
; %bb.1:
Lloh346:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh347:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh348:
	ldr	w8, [x8]
Lloh349:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh350:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh351:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB9_5
; %bb.2:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh352:
	adrp	x9, l__unnamed_cfstring_.420@PAGE
Lloh353:
	add	x9, x9, l__unnamed_cfstring_.420@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
LBB9_3:
	mov	w21, #0                         ; =0x0
	b	LBB9_50
LBB9_4:
	mov	w21, #1                         ; =0x1
	b	LBB9_50
LBB9_5:
Ltmp439:
	bl	_tg_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp440:
; %bb.6:
	mov	x23, x0
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.523@PAGE
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.530@PAGE
	adrp	x22, _OBJC_SELECTOR_REFERENCES_.532@PAGE
	cbz	x0, LBB9_10
; %bb.7:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.523@PAGEOFF]
Ltmp442:
	bl	_objc_alloc
Ltmp443:
; %bb.8:
Lloh354:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.525@PAGE
Lloh355:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.525@PAGEOFF]
Ltmp444:
	mov	x2, x23
	bl	_objc_msgSend
Ltmp445:
; %bb.9:
	mov	x20, x0
	cbnz	x0, LBB9_15
LBB9_10:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.523@PAGEOFF]
Ltmp447:
	bl	_objc_alloc
Ltmp448:
; %bb.11:
	mov	x20, x0
Lloh356:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.526@PAGE
Lloh357:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.526@PAGEOFF]
Lloh358:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.528@PAGE
Lloh359:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.528@PAGEOFF]
Ltmp449:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp450:
; %bb.12:
	mov	x21, x0
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.530@PAGEOFF]
Ltmp451:
	bl	_objc_msgSend
Ltmp452:
; %bb.13:
	ldr	x1, [x22, _OBJC_SELECTOR_REFERENCES_.532@PAGEOFF]
Ltmp453:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp454:
; %bb.14:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
	cbz	x20, LBB9_48
LBB9_15:
	str	x23, [sp, #40]                  ; 8-byte Folded Spill
Lloh360:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.536@PAGE
Lloh361:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.536@PAGEOFF]
Lloh362:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.538@PAGE
Lloh363:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.538@PAGEOFF]
Ltmp456:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp457:
; %bb.16:
	mov	x21, x0
Lloh364:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.540@PAGE
Lloh365:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.540@PAGEOFF]
Ltmp458:
	mov	x0, x20
	mov	x1, x25
	mov	x2, x21
	bl	_objc_msgSend
Ltmp459:
; %bb.17:
	mov	x0, x21
	bl	_objc_release
Lloh366:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.542@PAGE
Lloh367:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.542@PAGEOFF]
Ltmp460:
	mov	x0, x20
	mov	x1, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp461:
; %bb.18:
Lloh368:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh369:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh370:
	ldr	d0, [x8]
	fmov	d1, #12.00000000
	fadd	d8, d0, d1
Lloh371:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.544@PAGE
Lloh372:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.544@PAGEOFF]
Ltmp462:
	mov	x0, x20
	mov.16b	v0, v8
	bl	_objc_msgSend
Ltmp463:
; %bb.19:
Lloh373:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.546@PAGE
Lloh374:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.546@PAGEOFF]
Ltmp464:
	mov	x0, x20
	mov	x1, x27
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp465:
; %bb.20:
Lloh375:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.548@PAGE
Lloh376:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.548@PAGEOFF]
Ltmp466:
	mov	x0, x20
	mov	x1, x28
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp467:
; %bb.21:
Lloh377:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.549@PAGE
Lloh378:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.549@PAGEOFF]
Ltmp469:
	bl	_objc_alloc
Ltmp470:
; %bb.22:
	mov	x21, x0
	ldr	x24, [x24, _OBJC_SELECTOR_REFERENCES_.530@PAGEOFF]
Ltmp471:
	mov	x0, x20
	mov	x1, x24
	bl	_objc_msgSend
Ltmp472:
; %bb.23:
	ldr	x1, [x22, _OBJC_SELECTOR_REFERENCES_.532@PAGEOFF]
Ltmp473:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp474:
; %bb.24:
	mov	x22, x0
	cmp	x0, #0
	cset	w21, ne
	cbz	x0, LBB9_37
; %bb.25:
Lloh379:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.536@PAGE
Lloh380:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.536@PAGEOFF]
Ltmp478:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp479:
; %bb.26:
Ltmp480:
	mov	x28, x0
	mov	x0, x22
	mov	x1, x25
	mov	x2, x28
	bl	_objc_msgSend
Ltmp481:
; %bb.27:
	mov	x0, x28
	bl	_objc_release
Ltmp482:
	mov	x0, x22
	mov	x1, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp483:
; %bb.28:
Ltmp484:
	mov	x0, x22
	mov	x1, x27
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp485:
; %bb.29:
Lloh381:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.554@PAGE
Lloh382:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.554@PAGEOFF]
Ltmp486:
	mov	x0, x22
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp487:
; %bb.30:
Lloh383:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.556@PAGE
Lloh384:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.556@PAGEOFF]
Ltmp488:
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
Ltmp489:
; %bb.31:
	mov	x0, x20
	bl	_objc_retain
	ldr	x0, [x19, _gWin@PAGEOFF]
	str	x20, [x19, _gWin@PAGEOFF]
	bl	_objc_release
	mov	x0, x22
	bl	_objc_retain
	adrp	x8, _gRoot@PAGE
	ldr	x0, [x8, _gRoot@PAGEOFF]
	str	x22, [x8, _gRoot@PAGEOFF]
	bl	_objc_release
Ltmp490:
	mov	x0, x20
	mov	x1, x24
	bl	_objc_msgSend
Ltmp491:
; %bb.32:
Lloh385:
	adrp	x8, _gBounds@PAGE
Lloh386:
	add	x8, x8, _gBounds@PAGEOFF
	stp	d0, d1, [x8]
	stp	d2, d3, [x8, #16]
Lloh387:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.536@PAGE
Lloh388:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.536@PAGEOFF]
Ltmp493:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp494:
; %bb.33:
	adrp	x9, _gClearColor@PAGE
	ldr	x8, [x9, _gClearColor@PAGEOFF]
	str	x0, [x9, _gClearColor@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh389:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.536@PAGE
Lloh390:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.536@PAGEOFF]
Lloh391:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.558@PAGE
Lloh392:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.558@PAGEOFF]
Ltmp495:
Lloh393:
	adrp	x8, lCPI9_0@PAGE
Lloh394:
	ldr	d0, [x8, lCPI9_0@PAGEOFF]
Lloh395:
	adrp	x8, lCPI9_1@PAGE
Lloh396:
	ldr	d2, [x8, lCPI9_1@PAGEOFF]
Lloh397:
	adrp	x8, lCPI9_2@PAGE
Lloh398:
	ldr	d1, [x8, lCPI9_2@PAGEOFF]
	mov.16b	v3, v1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp496:
; %bb.34:
	adrp	x9, _gRingColor@PAGE
	ldr	x8, [x9, _gRingColor@PAGEOFF]
	str	x0, [x9, _gRingColor@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh399:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGE
Lloh400:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGEOFF]
Lloh401:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.326@PAGE
Lloh402:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.326@PAGEOFF]
Ltmp497:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp498:
; %bb.35:
	adrp	x9, _gRingLayers@PAGE
	ldr	x8, [x9, _gRingLayers@PAGEOFF]
	str	x0, [x9, _gRingLayers@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh403:
	adrp	x8, _gRingBroken@PAGE
	strb	wzr, [x8, _gRingBroken@PAGEOFF]
Lloh404:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh405:
	adrp	x8, _gWindowShown@PAGE
Lloh406:
	adrp	x9, _g_inj_sbpid@GOTPAGE
Lloh407:
	ldr	x9, [x9, _g_inj_sbpid@GOTPAGEOFF]
	strb	wzr, [x8, _gWindowShown@PAGEOFF]
Lloh408:
	ldr	x8, [x9]
	adrp	x9, _gWindowSBpid@PAGE
	str	x8, [x9, _gWindowSBpid@PAGEOFF]
	adrp	x8, _gGeomStampValid@PAGE
	strb	wzr, [x8, _gGeomStampValid@PAGEOFF]
Ltmp500:
	bl	_tg_refresh_geometry
                                        ; kill: def $w0 killed $w0 def $x0
Ltmp501:
; %bb.36:
Lloh409:
	adrp	x8, _gBounds@PAGE+16
Lloh410:
	add	x8, x8, _gBounds@PAGEOFF+16
	ldp	d0, d1, [x8]
Ltmp502:
	str	x0, [sp, #24]
	stp	d0, d1, [sp, #8]
	str	d8, [sp]
Lloh411:
	adrp	x0, l__unnamed_cfstring_.561@PAGE
Lloh412:
	add	x0, x0, l__unnamed_cfstring_.561@PAGEOFF
	bl	_rl_log
Ltmp503:
	b	LBB9_38
LBB9_37:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh413:
	adrp	x9, l__unnamed_cfstring_.552@PAGE
Lloh414:
	add	x9, x9, l__unnamed_cfstring_.552@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
Ltmp475:
	mov	x0, x20
	mov	x1, x28
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp476:
LBB9_38:
	mov	x0, x22
	bl	_objc_release
	ldr	x23, [sp, #40]                  ; 8-byte Folded Reload
	b	LBB9_49
LBB9_39:
Ltmp477:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB9_54
; %bb.40:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB9_38
LBB9_41:
Ltmp492:
	b	LBB9_53
LBB9_42:
Ltmp504:
	b	LBB9_53
LBB9_43:
Ltmp441:
	b	LBB9_53
LBB9_44:
Ltmp446:
	mov	x20, x23
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB9_54
; %bb.45:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x23, x20
	b	LBB9_10
LBB9_46:
Ltmp455:
	mov	x20, x23
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB9_54
; %bb.47:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x23, x20
LBB9_48:
	mov	w21, #0                         ; =0x0
	adrp	x8, _gLastError@PAGE
	ldr	x20, [x8, _gLastError@PAGEOFF]
Lloh415:
	adrp	x9, l__unnamed_cfstring_.535@PAGE
Lloh416:
	add	x9, x9, l__unnamed_cfstring_.535@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
LBB9_49:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
LBB9_50:
	mov	x0, x21
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	add	sp, sp, #160
	retab
LBB9_51:
Ltmp468:
	b	LBB9_53
LBB9_52:
Ltmp499:
LBB9_53:
	mov	x23, x0
LBB9_54:
	cmp	w1, #1
	b.ne	LBB9_58
; %bb.55:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh417:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh418:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh419:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh420:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp505:
	str	x20, [sp]
Lloh421:
	adrp	x2, l__unnamed_cfstring_.564@PAGE
Lloh422:
	add	x2, x2, l__unnamed_cfstring_.564@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp506:
; %bb.56:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x19, _gWin@PAGEOFF]
	str	xzr, [x19, _gWin@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gRoot@PAGE
	ldr	x0, [x8, _gRoot@PAGEOFF]
	str	xzr, [x8, _gRoot@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gRingLayers@PAGE
	ldr	x0, [x8, _gRingLayers@PAGEOFF]
	str	xzr, [x8, _gRingLayers@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gWindowShown@PAGE
	strb	wzr, [x8, _gWindowShown@PAGEOFF]
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB9_3
LBB9_57:
Ltmp507:
	mov	x23, x0
	bl	_objc_end_catch
LBB9_58:
	mov	x0, x23
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh344, Lloh345
	.loh AdrpLdrGotLdr	Lloh349, Lloh350, Lloh351
	.loh AdrpLdrGotLdr	Lloh346, Lloh347, Lloh348
	.loh AdrpAdd	Lloh352, Lloh353
	.loh AdrpLdr	Lloh354, Lloh355
	.loh AdrpLdr	Lloh358, Lloh359
	.loh AdrpAdrp	Lloh356, Lloh358
	.loh AdrpLdr	Lloh356, Lloh357
	.loh AdrpLdr	Lloh362, Lloh363
	.loh AdrpAdrp	Lloh360, Lloh362
	.loh AdrpLdr	Lloh360, Lloh361
	.loh AdrpLdr	Lloh364, Lloh365
	.loh AdrpLdr	Lloh366, Lloh367
	.loh AdrpLdr	Lloh371, Lloh372
	.loh AdrpLdrGotLdr	Lloh368, Lloh369, Lloh370
	.loh AdrpLdr	Lloh373, Lloh374
	.loh AdrpLdr	Lloh375, Lloh376
	.loh AdrpLdr	Lloh377, Lloh378
	.loh AdrpLdr	Lloh379, Lloh380
	.loh AdrpLdr	Lloh381, Lloh382
	.loh AdrpLdr	Lloh383, Lloh384
	.loh AdrpLdr	Lloh387, Lloh388
	.loh AdrpAdd	Lloh385, Lloh386
	.loh AdrpLdr	Lloh397, Lloh398
	.loh AdrpAdrp	Lloh395, Lloh397
	.loh AdrpLdr	Lloh395, Lloh396
	.loh AdrpAdrp	Lloh393, Lloh395
	.loh AdrpLdr	Lloh393, Lloh394
	.loh AdrpAdrp	Lloh391, Lloh393
	.loh AdrpLdr	Lloh391, Lloh392
	.loh AdrpAdrp	Lloh389, Lloh391
	.loh AdrpLdr	Lloh389, Lloh390
	.loh AdrpLdr	Lloh401, Lloh402
	.loh AdrpAdrp	Lloh399, Lloh401
	.loh AdrpLdr	Lloh399, Lloh400
	.loh AdrpLdrGotLdr	Lloh406, Lloh407, Lloh408
	.loh AdrpAdrp	Lloh404, Lloh405
	.loh AdrpAdrp	Lloh403, Lloh404
	.loh AdrpAdd	Lloh411, Lloh412
	.loh AdrpAdd	Lloh409, Lloh410
	.loh AdrpAdd	Lloh413, Lloh414
	.loh AdrpAdd	Lloh415, Lloh416
	.loh AdrpAdd	Lloh421, Lloh422
	.loh AdrpLdr	Lloh419, Lloh420
	.loh AdrpAdrp	Lloh417, Lloh419
	.loh AdrpLdr	Lloh417, Lloh418
Lfunc_end8:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table9:
Lexception8:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase8-Lttbaseref8
Lttbaseref8:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end8-Lcst_begin8
Lcst_begin8:
	.uleb128 Lfunc_begin8-Lfunc_begin8      ; >> Call Site 1 <<
	.uleb128 Ltmp439-Lfunc_begin8           ;   Call between Lfunc_begin8 and Ltmp439
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp439-Lfunc_begin8           ; >> Call Site 2 <<
	.uleb128 Ltmp440-Ltmp439                ;   Call between Ltmp439 and Ltmp440
	.uleb128 Ltmp441-Lfunc_begin8           ;     jumps to Ltmp441
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp442-Lfunc_begin8           ; >> Call Site 3 <<
	.uleb128 Ltmp445-Ltmp442                ;   Call between Ltmp442 and Ltmp445
	.uleb128 Ltmp446-Lfunc_begin8           ;     jumps to Ltmp446
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp447-Lfunc_begin8           ; >> Call Site 4 <<
	.uleb128 Ltmp454-Ltmp447                ;   Call between Ltmp447 and Ltmp454
	.uleb128 Ltmp455-Lfunc_begin8           ;     jumps to Ltmp455
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp454-Lfunc_begin8           ; >> Call Site 5 <<
	.uleb128 Ltmp456-Ltmp454                ;   Call between Ltmp454 and Ltmp456
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp456-Lfunc_begin8           ; >> Call Site 6 <<
	.uleb128 Ltmp459-Ltmp456                ;   Call between Ltmp456 and Ltmp459
	.uleb128 Ltmp468-Lfunc_begin8           ;     jumps to Ltmp468
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp459-Lfunc_begin8           ; >> Call Site 7 <<
	.uleb128 Ltmp460-Ltmp459                ;   Call between Ltmp459 and Ltmp460
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp460-Lfunc_begin8           ; >> Call Site 8 <<
	.uleb128 Ltmp467-Ltmp460                ;   Call between Ltmp460 and Ltmp467
	.uleb128 Ltmp468-Lfunc_begin8           ;     jumps to Ltmp468
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp469-Lfunc_begin8           ; >> Call Site 9 <<
	.uleb128 Ltmp481-Ltmp469                ;   Call between Ltmp469 and Ltmp481
	.uleb128 Ltmp499-Lfunc_begin8           ;     jumps to Ltmp499
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp481-Lfunc_begin8           ; >> Call Site 10 <<
	.uleb128 Ltmp482-Ltmp481                ;   Call between Ltmp481 and Ltmp482
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp482-Lfunc_begin8           ; >> Call Site 11 <<
	.uleb128 Ltmp489-Ltmp482                ;   Call between Ltmp482 and Ltmp489
	.uleb128 Ltmp499-Lfunc_begin8           ;     jumps to Ltmp499
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp489-Lfunc_begin8           ; >> Call Site 12 <<
	.uleb128 Ltmp490-Ltmp489                ;   Call between Ltmp489 and Ltmp490
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp490-Lfunc_begin8           ; >> Call Site 13 <<
	.uleb128 Ltmp491-Ltmp490                ;   Call between Ltmp490 and Ltmp491
	.uleb128 Ltmp492-Lfunc_begin8           ;     jumps to Ltmp492
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp493-Lfunc_begin8           ; >> Call Site 14 <<
	.uleb128 Ltmp494-Ltmp493                ;   Call between Ltmp493 and Ltmp494
	.uleb128 Ltmp499-Lfunc_begin8           ;     jumps to Ltmp499
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp494-Lfunc_begin8           ; >> Call Site 15 <<
	.uleb128 Ltmp495-Ltmp494                ;   Call between Ltmp494 and Ltmp495
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp495-Lfunc_begin8           ; >> Call Site 16 <<
	.uleb128 Ltmp496-Ltmp495                ;   Call between Ltmp495 and Ltmp496
	.uleb128 Ltmp499-Lfunc_begin8           ;     jumps to Ltmp499
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp496-Lfunc_begin8           ; >> Call Site 17 <<
	.uleb128 Ltmp497-Ltmp496                ;   Call between Ltmp496 and Ltmp497
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp497-Lfunc_begin8           ; >> Call Site 18 <<
	.uleb128 Ltmp498-Ltmp497                ;   Call between Ltmp497 and Ltmp498
	.uleb128 Ltmp499-Lfunc_begin8           ;     jumps to Ltmp499
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp498-Lfunc_begin8           ; >> Call Site 19 <<
	.uleb128 Ltmp500-Ltmp498                ;   Call between Ltmp498 and Ltmp500
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp500-Lfunc_begin8           ; >> Call Site 20 <<
	.uleb128 Ltmp503-Ltmp500                ;   Call between Ltmp500 and Ltmp503
	.uleb128 Ltmp504-Lfunc_begin8           ;     jumps to Ltmp504
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp503-Lfunc_begin8           ; >> Call Site 21 <<
	.uleb128 Ltmp475-Ltmp503                ;   Call between Ltmp503 and Ltmp475
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp475-Lfunc_begin8           ; >> Call Site 22 <<
	.uleb128 Ltmp476-Ltmp475                ;   Call between Ltmp475 and Ltmp476
	.uleb128 Ltmp477-Lfunc_begin8           ;     jumps to Ltmp477
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp476-Lfunc_begin8           ; >> Call Site 23 <<
	.uleb128 Ltmp505-Ltmp476                ;   Call between Ltmp476 and Ltmp505
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp505-Lfunc_begin8           ; >> Call Site 24 <<
	.uleb128 Ltmp506-Ltmp505                ;   Call between Ltmp505 and Ltmp506
	.uleb128 Ltmp507-Lfunc_begin8           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp506-Lfunc_begin8           ; >> Call Site 25 <<
	.uleb128 Lfunc_end8-Ltmp506             ;   Call between Ltmp506 and Lfunc_end8
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end8:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1926:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1926
Lttbase8:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_enter_failsafe
_tg_enter_failsafe:                     ; @tg_enter_failsafe
Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception9
; %bb.0:
	pacibsp
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x19, x0
	bl	_objc_retain
Lloh423:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.410@PAGE
Lloh424:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.410@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh425:
	adrp	x20, _gLock@PAGE
Lloh426:
	add	x20, x20, _gLock@PAGEOFF
	mov	x0, x20
	bl	_pthread_mutex_lock
Lloh427:
	adrp	x8, _gState@PAGE+2376
Lloh428:
	add	x8, x8, _gState@PAGEOFF+2376
	ldrb	w21, [x8, #128]
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, #128]
	str	wzr, [x8]
	strb	wzr, [x8, #4]
	ldr	w9, [x8, #8]
	add	w9, w9, #1
	str	w9, [x8, #8]
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
	mov	x0, x20
	bl	_pthread_mutex_unlock
	tbnz	w21, #0, LBB10_2
; %bb.1:
Lloh429:
	adrp	x8, l__unnamed_cfstring_.60@PAGE
Lloh430:
	add	x8, x8, l__unnamed_cfstring_.60@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
	str	x8, [sp]
Lloh431:
	adrp	x0, l__unnamed_cfstring_.590@PAGE
Lloh432:
	add	x0, x0, l__unnamed_cfstring_.590@PAGEOFF
	bl	_rl_log
LBB10_2:
Lloh433:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh434:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh435:
	ldr	w8, [x8]
Lloh436:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh437:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh438:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB10_4
; %bb.3:
	bl	_tg_retire_window_objects
	adrp	x8, _gWin@PAGE
	ldr	x0, [x8, _gWin@PAGEOFF]
	str	xzr, [x8, _gWin@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gRoot@PAGE
	ldr	x0, [x8, _gRoot@PAGEOFF]
	str	xzr, [x8, _gRoot@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gRingLayers@PAGE
	ldr	x0, [x8, _gRingLayers@PAGEOFF]
	str	xzr, [x8, _gRingLayers@PAGEOFF]
	bl	_objc_release
Lloh439:
	adrp	x8, _gWindowShown@PAGE
	strb	wzr, [x8, _gWindowShown@PAGEOFF]
Lloh440:
	adrp	x8, _gRingBroken@PAGE
	strb	wzr, [x8, _gRingBroken@PAGEOFF]
Lloh441:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh442:
	adrp	x8, _gWindowSBpid@PAGE
	str	xzr, [x8, _gWindowSBpid@PAGEOFF]
	b	LBB10_5
LBB10_4:
Ltmp508:
	mov	w0, #0                          ; =0x0
	bl	_tg_window_show
Ltmp509:
LBB10_5:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1927
	brk	#0xc471
Ltmp1927:
	b	_objc_release
LBB10_6:
Ltmp510:
	cmp	w1, #1
	b.ne	LBB10_8
; %bb.7:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB10_5
LBB10_8:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh427, Lloh428
	.loh AdrpAdd	Lloh425, Lloh426
	.loh AdrpLdr	Lloh423, Lloh424
	.loh AdrpAdd	Lloh431, Lloh432
	.loh AdrpAdd	Lloh429, Lloh430
	.loh AdrpLdrGotLdr	Lloh436, Lloh437, Lloh438
	.loh AdrpLdrGotLdr	Lloh433, Lloh434, Lloh435
	.loh AdrpAdrp	Lloh441, Lloh442
	.loh AdrpAdrp	Lloh440, Lloh441
	.loh AdrpAdrp	Lloh439, Lloh440
Lfunc_end9:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table10:
Lexception9:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase9-Lttbaseref9
Lttbaseref9:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end9-Lcst_begin9
Lcst_begin9:
	.uleb128 Lfunc_begin9-Lfunc_begin9      ; >> Call Site 1 <<
	.uleb128 Ltmp508-Lfunc_begin9           ;   Call between Lfunc_begin9 and Ltmp508
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp508-Lfunc_begin9           ; >> Call Site 2 <<
	.uleb128 Ltmp509-Ltmp508                ;   Call between Ltmp508 and Ltmp509
	.uleb128 Ltmp510-Lfunc_begin9           ;     jumps to Ltmp510
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp509-Lfunc_begin9           ; >> Call Site 3 <<
	.uleb128 Lfunc_end9-Ltmp509             ;   Call between Ltmp509 and Lfunc_end9
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end9:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1928:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1928
Lttbase9:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_window_show
_tg_window_show:                        ; @tg_window_show
Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception10
; %bb.0:
	pacibsp
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x8, x0
	adrp	x21, _gWin@PAGE
	ldr	x0, [x21, _gWin@PAGEOFF]
	adrp	x20, _gRoot@PAGE
	ldr	x9, [x20, _gRoot@PAGEOFF]
	cmp	x0, #0
	ccmp	x9, #0, #4, ne
	b.eq	LBB11_13
; %bb.1:
	cbz	w8, LBB11_7
; %bb.2:
Lloh443:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.546@PAGE
Lloh444:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.546@PAGEOFF]
Ltmp519:
	mov	x1, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp520:
; %bb.3:
	ldr	x0, [x20, _gRoot@PAGEOFF]
Ltmp521:
	mov	x1, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp522:
; %bb.4:
	adrp	x19, _gWindowShown@PAGE
	ldrb	w8, [x19, _gWindowShown@PAGEOFF]
	tbnz	w8, #0, LBB11_13
; %bb.5:
	ldr	x0, [x21, _gWin@PAGEOFF]
Lloh445:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.548@PAGE
Lloh446:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.548@PAGEOFF]
Ltmp523:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp524:
; %bb.6:
	mov	w8, #1                          ; =0x1
	strb	w8, [x19, _gWindowShown@PAGEOFF]
Lloh447:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh448:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh449:
	ldr	d0, [x8]
	fmov	d1, #12.00000000
	fadd	d0, d0, d1
Ltmp525:
	str	d0, [sp]
Lloh450:
	adrp	x0, l__unnamed_cfstring_.593@PAGE
Lloh451:
	add	x0, x0, l__unnamed_cfstring_.593@PAGEOFF
	bl	_rl_log
Ltmp526:
	b	LBB11_13
LBB11_7:
	adrp	x19, _gWindowShown@PAGE
	ldrb	w8, [x19, _gWindowShown@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB11_11
; %bb.8:
Lloh452:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.548@PAGE
Lloh453:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.548@PAGEOFF]
Ltmp511:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp512:
; %bb.9:
	strb	wzr, [x19, _gWindowShown@PAGEOFF]
Ltmp513:
Lloh454:
	adrp	x0, l__unnamed_cfstring_.596@PAGE
Lloh455:
	add	x0, x0, l__unnamed_cfstring_.596@PAGEOFF
	bl	_rl_log
Ltmp514:
; %bb.10:
	ldr	x0, [x21, _gWin@PAGEOFF]
LBB11_11:
Lloh456:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.546@PAGE
Lloh457:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.546@PAGEOFF]
Ltmp515:
	mov	x1, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp516:
; %bb.12:
	ldr	x0, [x20, _gRoot@PAGEOFF]
Ltmp517:
	mov	x1, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp518:
LBB11_13:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
LBB11_14:
Ltmp527:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB11_18
; %bb.15:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh458:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh459:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh460:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh461:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp528:
	str	x19, [sp]
Lloh462:
	adrp	x2, l__unnamed_cfstring_.599@PAGE
Lloh463:
	add	x2, x2, l__unnamed_cfstring_.599@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp529:
; %bb.16:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	adrp	x8, _gWindowShown@PAGE
	strb	wzr, [x8, _gWindowShown@PAGEOFF]
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1929
	brk	#0xc471
Ltmp1929:
	b	_objc_end_catch
LBB11_17:
Ltmp530:
	mov	x19, x0
	bl	_objc_end_catch
LBB11_18:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh443, Lloh444
	.loh AdrpLdr	Lloh445, Lloh446
	.loh AdrpAdd	Lloh450, Lloh451
	.loh AdrpLdrGotLdr	Lloh447, Lloh448, Lloh449
	.loh AdrpLdr	Lloh452, Lloh453
	.loh AdrpAdd	Lloh454, Lloh455
	.loh AdrpLdr	Lloh456, Lloh457
	.loh AdrpAdd	Lloh462, Lloh463
	.loh AdrpLdr	Lloh460, Lloh461
	.loh AdrpAdrp	Lloh458, Lloh460
	.loh AdrpLdr	Lloh458, Lloh459
Lfunc_end10:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table11:
Lexception10:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase10-Lttbaseref10
Lttbaseref10:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end10-Lcst_begin10
Lcst_begin10:
	.uleb128 Ltmp519-Lfunc_begin10          ; >> Call Site 1 <<
	.uleb128 Ltmp518-Ltmp519                ;   Call between Ltmp519 and Ltmp518
	.uleb128 Ltmp527-Lfunc_begin10          ;     jumps to Ltmp527
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp518-Lfunc_begin10          ; >> Call Site 2 <<
	.uleb128 Ltmp528-Ltmp518                ;   Call between Ltmp518 and Ltmp528
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp528-Lfunc_begin10          ; >> Call Site 3 <<
	.uleb128 Ltmp529-Ltmp528                ;   Call between Ltmp528 and Ltmp529
	.uleb128 Ltmp530-Lfunc_begin10          ;     jumps to Ltmp530
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp529-Lfunc_begin10          ; >> Call Site 4 <<
	.uleb128 Lfunc_end10-Ltmp529            ;   Call between Ltmp529 and Lfunc_end10
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end10:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1930:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1930
Lttbase10:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_start_timer
_tg_start_timer:                        ; @tg_start_timer
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	adrp	x21, _gTimerStarted@PAGE
	ldrb	w8, [x21, _gTimerStarted@PAGEOFF]
	tbz	w8, #0, LBB12_2
; %bb.1:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB12_2:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh464:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh465:
	ldr	x0, [x0, __dispatch_source_type_timer@GOTPAGEOFF]
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, x20
	bl	_dispatch_source_create
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
	cbz	x19, LBB12_4
; %bb.3:
	mov	x0, #0                          ; =0x0
	mov	w1, #25856                      ; =0x6500
	movk	w1, #7629, lsl #16
	bl	_dispatch_time
	mov	x1, x0
	mov	x0, x19
	mov	w2, #25856                      ; =0x6500
	movk	w2, #7629, lsl #16
	mov	w3, #61568                      ; =0xf080
	movk	w3, #762, lsl #16
	bl	_dispatch_source_set_timer
Lloh466:
	adrp	x0, ___block_literal_global.604@PAGE
Lloh467:
	add	x0, x0, ___block_literal_global.604@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	_jinsb_timer_handler
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_dispatch_resume
	mov	x0, x19
	bl	_objc_retain
	adrp	x8, _gTimer@PAGE
	ldr	x0, [x8, _gTimer@PAGEOFF]
	str	x19, [x8, _gTimer@PAGEOFF]
	bl	_objc_release
	mov	w8, #1                          ; =0x1
	strb	w8, [x21, _gTimerStarted@PAGEOFF]
	b	LBB12_5
LBB12_4:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh468:
	adrp	x9, l__unnamed_cfstring_.602@PAGE
Lloh469:
	add	x9, x9, l__unnamed_cfstring_.602@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
LBB12_5:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1931
	brk	#0xc471
Ltmp1931:
	b	_objc_release
	.loh AdrpLdrGot	Lloh464, Lloh465
	.loh AdrpAdd	Lloh466, Lloh467
	.loh AdrpAdd	Lloh468, Lloh469
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tg_schedule_rings
_tg_schedule_rings:                     ; @tg_schedule_rings
	.cfi_startproc
; %bb.0:
	adrp	x8, _gRingUpdatePending@PAGE
	ldrb	w9, [x8, _gRingUpdatePending@PAGEOFF]
	tbz	w9, #0, LBB13_2
; %bb.1:
	ret
LBB13_2:
	pacibsp
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gRingUpdatePending@PAGEOFF]
	mov	x0, #0                          ; =0x0
	mov	w1, #34560                      ; =0x8700
	movk	w1, #915, lsl #16
	bl	_dispatch_time
	mov	x19, x0
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh470:
	adrp	x0, ___block_literal_global.615@PAGE
Lloh471:
	add	x0, x0, ___block_literal_global.615@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	bl	_dispatch_after
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1932
	brk	#0xc471
Ltmp1932:
	b	_objc_release
	.loh AdrpAdd	Lloh470, Lloh471
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __touchguard_start_recording_block_invoke
___touchguard_start_recording_block_invoke: ; @__touchguard_start_recording_block_invoke
Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception11
; %bb.0:
	pacibsp
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
Ltmp531:
Lloh472:
	adrp	x0, _gLock@PAGE
Lloh473:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp532:
; %bb.1:
	adrp	x8, _gState@PAGE+2380
	ldrb	w8, [x8, _gState@PAGEOFF+2380]
	cmp	w8, #1
	b.ne	LBB14_3
; %bb.2:
Lloh474:
	adrp	x8, _gState@PAGE+2384
Lloh475:
	ldr	w8, [x8, _gState@PAGEOFF+2384]
	ldr	w9, [x19, #40]
	cmp	w8, w9
	cset	w20, eq
	b	LBB14_4
LBB14_3:
	mov	w20, #0                         ; =0x0
LBB14_4:
Ltmp533:
Lloh476:
	adrp	x0, _gLock@PAGE
Lloh477:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp534:
; %bb.5:
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	and	w8, w20, w8
	cmp	w8, #1
	b.ne	LBB14_8
; %bb.6:
	ldr	d0, [x19, #32]
Ltmp535:
	str	d0, [sp]
Lloh478:
	adrp	x0, l__unnamed_cfstring_.42@PAGE
Lloh479:
	add	x0, x0, l__unnamed_cfstring_.42@PAGEOFF
	bl	_rl_log
Ltmp536:
; %bb.7:
Ltmp537:
	mov	w0, #1                          ; =0x1
	bl	_touchguard_stop_recording
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp538:
LBB14_8:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB14_9:
Ltmp539:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB14_14
; %bb.10:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh480:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh481:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh482:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh483:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp540:
	str	x19, [sp]
Lloh484:
	adrp	x2, l__unnamed_cfstring_.45@PAGE
Lloh485:
	add	x2, x2, l__unnamed_cfstring_.45@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp541:
; %bb.11:
Ltmp542:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp543:
; %bb.12:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1933
	brk	#0xc471
Ltmp1933:
	b	_objc_end_catch
LBB14_13:
Ltmp544:
	mov	x19, x0
	bl	_objc_end_catch
LBB14_14:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh472, Lloh473
	.loh AdrpLdr	Lloh474, Lloh475
	.loh AdrpAdd	Lloh476, Lloh477
	.loh AdrpAdd	Lloh478, Lloh479
	.loh AdrpAdd	Lloh484, Lloh485
	.loh AdrpLdr	Lloh482, Lloh483
	.loh AdrpAdrp	Lloh480, Lloh482
	.loh AdrpLdr	Lloh480, Lloh481
Lfunc_end11:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table14:
Lexception11:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase11-Lttbaseref11
Lttbaseref11:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end11-Lcst_begin11
Lcst_begin11:
	.uleb128 Ltmp531-Lfunc_begin11          ; >> Call Site 1 <<
	.uleb128 Ltmp538-Ltmp531                ;   Call between Ltmp531 and Ltmp538
	.uleb128 Ltmp539-Lfunc_begin11          ;     jumps to Ltmp539
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp538-Lfunc_begin11          ; >> Call Site 2 <<
	.uleb128 Ltmp540-Ltmp538                ;   Call between Ltmp538 and Ltmp540
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp540-Lfunc_begin11          ; >> Call Site 3 <<
	.uleb128 Ltmp543-Ltmp540                ;   Call between Ltmp540 and Ltmp543
	.uleb128 Ltmp544-Lfunc_begin11          ;     jumps to Ltmp544
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp543-Lfunc_begin11          ; >> Call Site 4 <<
	.uleb128 Lfunc_end11-Ltmp543            ;   Call between Ltmp543 and Lfunc_end11
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end11:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1934:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1934
Lttbase11:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_stop_recording      ; -- Begin function touchguard_stop_recording
	.p2align	2
_touchguard_stop_recording:             ; @touchguard_stop_recording
Lfunc_begin12:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception12
; %bb.0:
	pacibsp
	stp	d13, d12, [sp, #-144]!          ; 16-byte Folded Spill
	stp	d11, d10, [sp, #16]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #48]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #64]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #80]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
	add	x29, sp, #128
	sub	sp, sp, #3264
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	.cfi_offset b12, -136
	.cfi_offset b13, -144
Lloh486:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh487:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh488:
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB15_10
; %bb.1:
Ltmp545:
	mov	x23, x0
	bl	_tg_check_failures
Ltmp546:
; %bb.2:
Ltmp547:
	bl	_tg_drop_stale_window_if_needed
Ltmp548:
; %bb.3:
Ltmp550:
Lloh489:
	adrp	x0, _gLock@PAGE
Lloh490:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp551:
; %bb.4:
Lloh491:
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Lloh492:
	adrp	x8, _gState@PAGE+2376
Lloh493:
	add	x8, x8, _gState@PAGEOFF+2376
	ldrb	w25, [x8, #4]
	strb	wzr, [x8, #4]
	ldr	w9, [x8, #8]
	add	w9, w9, #1
	str	w9, [x8, #8]
	ldr	w8, [x8]
	cmp	w8, #2
	b.ne	LBB15_6
; %bb.5:
	adrp	x8, _gState@PAGE+2376
	str	wzr, [x8, _gState@PAGEOFF+2376]
LBB15_6:
	str	xzr, [sp, #112]                 ; 8-byte Folded Spill
	mov	x22, #0                         ; =0x0
	adrp	x24, _gPointCount@PAGE
	ldr	w19, [x24, _gPointCount@PAGEOFF]
Lloh494:
	adrp	x8, _gState@PAGE+2408
Lloh495:
	add	x8, x8, _gState@PAGEOFF+2408
	ldp	d11, d12, [x8]
	cmp	w19, #1
	b.lt	LBB15_12
; %bb.7:
Lloh496:
	adrp	x8, _gPoints@PAGE
Lloh497:
	ldr	x21, [x8, _gPoints@PAGEOFF]
	cbz	x21, LBB15_12
; %bb.8:
	lsl	x20, x19, #4
	mov	x0, x20
	bl	_malloc
	mov	x22, x0
	cbz	x0, LBB15_11
; %bb.9:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	_memcpy
                                        ; kill: def $w19 killed $w19 killed $x19 def $x19
	str	x19, [sp, #112]                 ; 8-byte Folded Spill
	b	LBB15_12
LBB15_10:
Lloh498:
	adrp	x23, l__unnamed_nsdictionary_@PAGE
Lloh499:
	add	x23, x23, l__unnamed_nsdictionary_@PAGEOFF
	b	LBB15_74
LBB15_11:
	str	xzr, [sp, #112]                 ; 8-byte Folded Spill
LBB15_12:
	str	wzr, [x24, _gPointCount@PAGEOFF]
Lloh500:
	adrp	x8, _gState@PAGE+2
Lloh501:
	add	x8, x8, _gState@PAGEOFF+2
	ldur	d8, [x8, #14]
	ldur	d10, [x8, #22]
	ldur	d9, [x8, #30]
	ldrb	w8, [x8]
	str	x8, [sp, #104]                  ; 8-byte Folded Spill
Ltmp553:
Lloh502:
	adrp	x0, _gLock@PAGE
Lloh503:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp554:
; %bb.13:
	add	x0, sp, #2608
	mov	w1, #640                        ; =0x280
	bl	_bzero
	mov	w21, #0                         ; =0x0
	cbz	w23, LBB15_22
; %bb.14:
	ldr	x20, [sp, #112]                 ; 8-byte Folded Reload
	cbz	x22, LBB15_23
; %bb.15:
	cbz	w20, LBB15_23
; %bb.16:
	fcvtzs	w2, d10
Ltmp556:
	add	x4, sp, #2608
	mov	x0, x22
	mov	x1, x20
	mov.16b	v0, v8
	mov	w3, #16                         ; =0x10
	mov	w5, #16                         ; =0x10
	bl	_tg_cluster_points
Ltmp557:
; %bb.17:
	cmp	w0, #1
	b.lt	LBB15_21
; %bb.18:
	mov	x21, x0
	mov	w19, w0
	add	x8, sp, #2608
	add	x24, x8, #32
	mov	x8, #4639833516098453504        ; =0x4064000000000000
	fmov	d10, x8
LBB15_19:                               ; =>This Inner Loop Header: Depth=1
	ldur	d0, [x24, #-8]
Ltmp559:
	fmov	d2, #6.00000000
	mov.16b	v1, v9
	mov.16b	v3, v10
	bl	_tg_candidate_radius
Ltmp560:
; %bb.20:                               ;   in Loop: Header=BB15_19 Depth=1
	str	d0, [x24], #40
	subs	x19, x19, #1
	b.ne	LBB15_19
	b	LBB15_23
LBB15_21:
	str	w0, [sp, #124]                  ; 4-byte Folded Spill
	b	LBB15_24
LBB15_22:
	ldr	x20, [sp, #112]                 ; 8-byte Folded Reload
LBB15_23:
	str	w21, [sp, #124]                 ; 4-byte Folded Spill
	cbz	x22, LBB15_25
LBB15_24:
	mov	x0, x22
	bl	_free
LBB15_25:
	fcvtzs	w22, d12
	cmp	w20, #0
	csinc	w8, w25, wzr, eq
	cbz	w23, LBB15_41
; %bb.26:
	cbz	w8, LBB15_41
; %bb.27:
Lloh504:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.62@PAGE
Lloh505:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.62@PAGEOFF]
Lloh506:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh507:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
Ltmp568:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp569:
; %bb.28:
	mov	x23, x0
Lloh508:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh509:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
Ltmp570:
	bl	_objc_msgSend
Ltmp571:
; %bb.29:
Ltmp572:
	mov.16b	v10, v0
	mov	x0, x23
	bl	_objc_release
Ltmp573:
; %bb.30:
Ltmp574:
Lloh510:
	adrp	x0, _gLock@PAGE
Lloh511:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp575:
; %bb.31:
	mov	w8, #40                         ; =0x28
	ldr	w19, [sp, #124]                 ; 4-byte Folded Reload
	smull	x2, w19, w8
Lloh512:
	adrp	x27, _gState@PAGE+1584
Lloh513:
	add	x27, x27, _gState@PAGEOFF+1584
	add	x1, sp, #2608
	mov	x0, x27
	mov	w3, #928                        ; =0x3a0
	bl	___memcpy_chk
	mov	w23, #0                         ; =0x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x27, #640]
	stp	q0, q0, [x27, #672]
	stp	q0, q0, [x27, #704]
	stp	q0, q0, [x27, #736]
	str	w19, [x27, #768]
	str	d10, [x27, #776]
	str	w20, [x27, #784]
	str	wzr, [x27, #788]
	ldr	x9, [sp, #104]                  ; 8-byte Folded Reload
	cbz	w9, LBB15_35
; %bb.32:
	cmp	w19, #1
	b.lt	LBB15_35
; %bb.33:
Ltmp576:
Lloh514:
	adrp	x2, _gState@PAGE+2224
Lloh515:
	add	x2, x2, _gState@PAGEOFF+2224
	add	x0, sp, #2608
	add	x3, x2, #64
	ldr	w1, [sp, #124]                  ; 4-byte Folded Reload
	mov.16b	v0, v9
	mov.16b	v1, v8
	bl	_tg_merge_candidates_locked
Ltmp577:
; %bb.34:
	mov	x23, x0
	adrp	x8, _gState@PAGE+2372
	str	w0, [x8, _gState@PAGEOFF+2372]
LBB15_35:
	adrp	x19, _gState@PAGE+1576
	ldr	w8, [x19, _gState@PAGEOFF+1576]
	str	w8, [sp, #100]                  ; 4-byte Folded Spill
Ltmp578:
Lloh516:
	adrp	x0, _gLock@PAGE
Lloh517:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp579:
; %bb.36:
Ltmp581:
Lloh518:
	adrp	x0, _gLock@PAGE
Lloh519:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp582:
; %bb.37:
	ldr	w8, [x19, _gState@PAGEOFF+1576]
	cmp	w8, #64
	mov	w9, #64                         ; =0x40
	csel	w21, w8, w9, lt
	cmp	w8, #0
	b.le	LBB15_39
; %bb.38:
	add	w8, w21, w21, lsl #1
	lsl	w2, w8, #3
Lloh520:
	adrp	x1, _gState@PAGE+40
Lloh521:
	add	x1, x1, _gState@PAGEOFF+40
	add	x0, sp, #1072
	mov	w3, #1536                       ; =0x600
	bl	___memcpy_chk
LBB15_39:
Lloh522:
	adrp	x8, _gState@PAGE+2352
Lloh523:
	ldr	w26, [x8, _gState@PAGEOFF+2352]
	cmp	w26, #1
	b.lt	LBB15_46
; %bb.40:
	add	x8, x26, x26, lsl #2
	lsl	x2, x8, #3
	add	x0, sp, #432
	mov	x1, x27
	mov	w3, #640                        ; =0x280
	bl	___memcpy_chk
	lsl	x24, x26, #2
	add	x0, sp, #368
	add	x1, x27, #640
	mov	x2, x24
	mov	w3, #64                         ; =0x40
	bl	___memcpy_chk
	add	x0, sp, #304
	add	x1, x27, #704
	mov	x2, x24
	mov	w3, #64                         ; =0x40
	bl	___memcpy_chk
	b	LBB15_47
LBB15_41:
	cbz	w25, LBB15_43
; %bb.42:
Ltmp562:
	mov	x8, x20
	stp	x8, x22, [sp]
Lloh524:
	adrp	x0, l__unnamed_cfstring_.83@PAGE
Lloh525:
	add	x0, x0, l__unnamed_cfstring_.83@PAGEOFF
	bl	_rl_log
Ltmp563:
LBB15_43:
Ltmp564:
Lloh526:
	adrp	x0, _gLock@PAGE
Lloh527:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp565:
; %bb.44:
Lloh528:
	adrp	x8, _gState@PAGE+1576
Lloh529:
	add	x8, x8, _gState@PAGEOFF+1576
	ldr	w9, [x8]
	str	w9, [sp, #100]                  ; 4-byte Folded Spill
	ldr	w8, [x8, #776]
	cmp	w23, #0
	ldr	w9, [sp, #124]                  ; 4-byte Folded Reload
	csel	w9, w8, w9, ne
	str	w9, [sp, #124]                  ; 4-byte Folded Spill
Ltmp566:
Lloh530:
	adrp	x0, _gLock@PAGE
Lloh531:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp567:
; %bb.45:
	mov	w23, #0                         ; =0x0
	b	LBB15_58
LBB15_46:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #400]
	stp	q0, q0, [sp, #368]
	stp	q0, q0, [sp, #304]
	stp	q0, q0, [sp, #336]
LBB15_47:
Lloh532:
	adrp	x8, _gState@PAGE+2360
Lloh533:
	add	x8, x8, _gState@PAGEOFF+2360
	ldr	d8, [x8]
	ldp	w28, w20, [x8, #8]
Ltmp583:
Lloh534:
	adrp	x0, _gLock@PAGE
Lloh535:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp584:
; %bb.48:
Ltmp585:
	add	x0, sp, #1072
	mov	x1, x21
	bl	_tg_circles_json
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp586:
; %bb.49:
Ltmp587:
	mov	x24, x0
Lloh536:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh537:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh538:
	adrp	x1, l__unnamed_cfstring_.69@PAGE
Lloh539:
	add	x1, x1, l__unnamed_cfstring_.69@PAGEOFF
	mov	x2, x24
	bl	_prefs_set
Ltmp588:
; %bb.50:
Ltmp589:
	mov	x0, x24
	bl	_objc_release
Ltmp590:
; %bb.51:
Ltmp591:
	add	x0, sp, #432
	add	x1, sp, #368
	add	x2, sp, #304
	mov	x3, x26
	mov.16b	v0, v8
	mov	x4, x28
	mov	x5, x20
	bl	_tg_detect_json
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp592:
; %bb.52:
Ltmp593:
	mov	x24, x0
Lloh540:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh541:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh542:
	adrp	x1, l__unnamed_cfstring_.72@PAGE
Lloh543:
	add	x1, x1, l__unnamed_cfstring_.72@PAGEOFF
	mov	x2, x24
	bl	_prefs_set
Ltmp594:
; %bb.53:
Ltmp595:
	mov	x0, x24
	bl	_objc_release
Ltmp596:
; %bb.54:
	stp	x20, x22, [sp, #72]             ; 16-byte Folded Spill
	stp	w23, w25, [sp, #92]             ; 8-byte Folded Spill
	mov	x9, #0                          ; =0x0
	bic	w24, w26, w26, asr #31
	add	x8, sp, #432
	add	x8, x8, #16
	add	x19, sp, #368
	add	x22, sp, #304
Lloh544:
	adrp	x23, l_.str.76@PAGE
Lloh545:
	add	x23, x23, l_.str.76@PAGEOFF
Lloh546:
	adrp	x25, l_.str.77@PAGE
Lloh547:
	add	x25, x25, l_.str.77@PAGEOFF
Lloh548:
	adrp	x28, l__unnamed_cfstring_.75@PAGE
Lloh549:
	add	x28, x28, l__unnamed_cfstring_.75@PAGEOFF
LBB15_55:                               ; =>This Inner Loop Header: Depth=1
	cmp	x24, x9
	b.eq	LBB15_57
; %bb.56:                               ;   in Loop: Header=BB15_55 Depth=1
	add	x27, x9, #1
	ldur	q0, [x8, #-16]
	ldp	d2, d1, [x8, #8]
	add	x10, x19, x9, lsl #2
	add	x9, x22, x9, lsl #2
	ldr	w9, [x9]
	cmp	w9, #0
	csel	x9, x25, x23, eq
	add	x20, x8, #40
	ldr	w10, [x10]
	ldr	w8, [x8]
Ltmp597:
	stp	x10, x9, [sp, #48]
	stp	d1, d2, [sp, #32]
	str	q0, [sp, #16]
	stp	x27, x8, [sp]
	mov	x0, x28
	bl	_rl_log
Ltmp598:
	mov	x8, x20
	mov	x9, x27
	b	LBB15_55
LBB15_57:
Ltmp600:
	ldp	x8, x20, [sp, #104]             ; 16-byte Folded Reload
	stp	x21, x8, [sp, #32]
	ldp	x8, x22, [sp, #72]              ; 16-byte Folded Reload
	stp	x26, x8, [sp, #16]
	stp	x20, x22, [sp]
Lloh550:
	adrp	x0, l__unnamed_cfstring_.80@PAGE
Lloh551:
	add	x0, x0, l__unnamed_cfstring_.80@PAGEOFF
	bl	_rl_log
Ltmp601:
	ldp	w23, w25, [sp, #92]             ; 8-byte Folded Reload
LBB15_58:
Ltmp603:
	mov	w0, #0                          ; =0x0
	bl	_tg_apply_state
Ltmp604:
; %bb.59:
Lloh552:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh553:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh554:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh555:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh556:
	adrp	x10, l__unnamed_cfstring_.86@PAGE
Lloh557:
	add	x10, x10, l__unnamed_cfstring_.86@PAGEOFF
	stp	x8, x10, [sp, #160]
Lloh558:
	adrp	x8, ___kCFBooleanFalse@GOTPAGE
Lloh559:
	ldr	x8, [x8, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh560:
	adrp	x10, l__unnamed_cfstring_.89@PAGE
Lloh561:
	add	x10, x10, l__unnamed_cfstring_.89@PAGEOFF
	stp	x9, x8, [sp, #232]
	str	x10, [sp, #176]
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh562:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh563:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.92@PAGEOFF]
Ltmp605:
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp606:
; %bb.60:
	mov	x19, x0
	str	x0, [sp, #248]
Lloh564:
	adrp	x8, l__unnamed_cfstring_.95@PAGE
Lloh565:
	add	x8, x8, l__unnamed_cfstring_.95@PAGEOFF
	str	x8, [sp, #184]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh566:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh567:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Ltmp607:
	mov	x1, x26
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp608:
; %bb.61:
	mov	x20, x0
	str	x0, [sp, #256]
Lloh568:
	adrp	x8, l__unnamed_cfstring_.100@PAGE
Lloh569:
	add	x8, x8, l__unnamed_cfstring_.100@PAGEOFF
	str	x8, [sp, #192]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp609:
	mov	x1, x26
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp610:
; %bb.62:
	mov	x22, x0
	str	x0, [sp, #264]
Lloh570:
	adrp	x8, l__unnamed_cfstring_.103@PAGE
Lloh571:
	add	x8, x8, l__unnamed_cfstring_.103@PAGEOFF
	str	x8, [sp, #200]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp611:
	mov	x1, x26
	ldr	w2, [sp, #124]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp612:
; %bb.63:
	mov	x21, x0
	str	x0, [sp, #272]
Lloh572:
	adrp	x8, l__unnamed_cfstring_.106@PAGE
Lloh573:
	add	x8, x8, l__unnamed_cfstring_.106@PAGEOFF
	str	x8, [sp, #208]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp613:
	mov	x1, x26
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp614:
; %bb.64:
	mov	x25, x0
	str	x0, [sp, #280]
Lloh574:
	adrp	x8, l__unnamed_cfstring_.109@PAGE
Lloh575:
	add	x8, x8, l__unnamed_cfstring_.109@PAGEOFF
	str	x8, [sp, #216]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp615:
	mov	x1, x26
	ldr	w2, [sp, #100]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp616:
; %bb.65:
	mov	x24, x0
	str	x0, [sp, #288]
Lloh576:
	adrp	x8, l__unnamed_cfstring_.112@PAGE
Lloh577:
	add	x8, x8, l__unnamed_cfstring_.112@PAGEOFF
	str	x8, [sp, #224]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	fcvtzs	x2, d11
Lloh578:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.114@PAGE
Lloh579:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.114@PAGEOFF]
Ltmp617:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp618:
; %bb.66:
	mov	x26, x0
	str	x0, [sp, #296]
Lloh580:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh581:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh582:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh583:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp619:
	add	x2, sp, #232
	add	x3, sp, #160
	mov	w4, #9                          ; =0x9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp620:
; %bb.67:
Ltmp637:
	mov	x23, x0
	mov	x0, x26
	bl	_objc_release
Ltmp638:
; %bb.68:
Ltmp639:
	mov	x0, x24
	bl	_objc_release
Ltmp640:
; %bb.69:
Ltmp641:
	mov	x0, x25
	bl	_objc_release
Ltmp642:
; %bb.70:
Ltmp643:
	mov	x0, x21
	bl	_objc_release
Ltmp644:
; %bb.71:
Ltmp645:
	mov	x0, x22
	bl	_objc_release
Ltmp646:
; %bb.72:
Ltmp647:
	mov	x0, x20
	bl	_objc_release
Ltmp648:
; %bb.73:
Ltmp649:
	mov	x0, x19
	bl	_objc_release
Ltmp650:
LBB15_74:
	ldur	x8, [x29, #-144]
Lloh584:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh585:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh586:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB15_76
; %bb.75:
	mov	x0, x23
	add	sp, sp, #3264
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #16]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp], #144            ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1935
	brk	#0xc471
Ltmp1935:
	b	_objc_autoreleaseReturnValue
LBB15_76:
	bl	___stack_chk_fail
LBB15_77:
Ltmp558:
	b	LBB15_87
LBB15_78:
Ltmp555:
	b	LBB15_87
LBB15_79:
Ltmp552:
	b	LBB15_87
LBB15_80:
Ltmp549:
	mov	x19, x0
	cbnz	w1, LBB15_88
	b	LBB15_99
LBB15_81:
Ltmp580:
	b	LBB15_85
LBB15_82:
Ltmp602:
	b	LBB15_85
LBB15_83:
Ltmp561:
	b	LBB15_87
LBB15_84:
Ltmp621:
LBB15_85:
	mov	x19, x0
	b	LBB15_88
LBB15_86:
Ltmp599:
LBB15_87:
	mov	x19, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
LBB15_88:
	cmp	w1, #1
	b.ne	LBB15_99
; %bb.89:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh587:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh588:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp622:
	str	x19, [sp]
Lloh589:
	adrp	x2, l__unnamed_cfstring_.120@PAGE
Lloh590:
	add	x2, x2, l__unnamed_cfstring_.120@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp623:
; %bb.90:
Ltmp624:
	mov	x21, x0
	bl	_tg_enter_failsafe
Ltmp625:
; %bb.91:
Ltmp626:
	mov	x0, x21
	bl	_objc_release
Ltmp627:
; %bb.92:
Lloh591:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh592:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh593:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh594:
	ldr	x10, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh595:
	adrp	x9, l__unnamed_cfstring_.60@PAGE
Lloh596:
	add	x9, x9, l__unnamed_cfstring_.60@PAGEOFF
	str	x8, [sp, #128]
	stp	x9, x10, [sp, #136]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp628:
	str	x19, [sp]
Lloh597:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh598:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp629:
; %bb.93:
	mov	x20, x0
	str	x0, [sp, #152]
Lloh599:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh600:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh601:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh602:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp630:
	add	x2, sp, #144
	add	x3, sp, #128
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp631:
; %bb.94:
Ltmp633:
	mov	x23, x0
	mov	x0, x20
	bl	_objc_release
Ltmp634:
; %bb.95:
Ltmp635:
	mov	x0, x19
	bl	_objc_release
Ltmp636:
; %bb.96:
	bl	_objc_end_catch
	b	LBB15_74
LBB15_97:
Ltmp632:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB15_99
LBB15_98:
Ltmp651:
	mov	x19, x0
LBB15_99:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh486, Lloh487, Lloh488
	.loh AdrpAdd	Lloh489, Lloh490
	.loh AdrpAdd	Lloh492, Lloh493
	.loh AdrpAdrp	Lloh491, Lloh492
	.loh AdrpAdd	Lloh494, Lloh495
	.loh AdrpLdr	Lloh496, Lloh497
	.loh AdrpAdd	Lloh498, Lloh499
	.loh AdrpAdd	Lloh502, Lloh503
	.loh AdrpAdd	Lloh500, Lloh501
	.loh AdrpLdr	Lloh506, Lloh507
	.loh AdrpAdrp	Lloh504, Lloh506
	.loh AdrpLdr	Lloh504, Lloh505
	.loh AdrpLdr	Lloh508, Lloh509
	.loh AdrpAdd	Lloh510, Lloh511
	.loh AdrpAdd	Lloh512, Lloh513
	.loh AdrpAdd	Lloh514, Lloh515
	.loh AdrpAdd	Lloh516, Lloh517
	.loh AdrpAdd	Lloh518, Lloh519
	.loh AdrpAdd	Lloh520, Lloh521
	.loh AdrpLdr	Lloh522, Lloh523
	.loh AdrpAdd	Lloh524, Lloh525
	.loh AdrpAdd	Lloh526, Lloh527
	.loh AdrpAdd	Lloh530, Lloh531
	.loh AdrpAdd	Lloh528, Lloh529
	.loh AdrpAdd	Lloh534, Lloh535
	.loh AdrpAdd	Lloh532, Lloh533
	.loh AdrpAdd	Lloh538, Lloh539
	.loh AdrpAdd	Lloh536, Lloh537
	.loh AdrpAdd	Lloh542, Lloh543
	.loh AdrpAdd	Lloh540, Lloh541
	.loh AdrpAdd	Lloh548, Lloh549
	.loh AdrpAdd	Lloh546, Lloh547
	.loh AdrpAdd	Lloh544, Lloh545
	.loh AdrpAdd	Lloh550, Lloh551
	.loh AdrpLdr	Lloh562, Lloh563
	.loh AdrpAdd	Lloh560, Lloh561
	.loh AdrpLdrGot	Lloh558, Lloh559
	.loh AdrpAdd	Lloh556, Lloh557
	.loh AdrpLdrGot	Lloh554, Lloh555
	.loh AdrpAdd	Lloh552, Lloh553
	.loh AdrpLdr	Lloh566, Lloh567
	.loh AdrpAdd	Lloh564, Lloh565
	.loh AdrpAdd	Lloh568, Lloh569
	.loh AdrpAdd	Lloh570, Lloh571
	.loh AdrpAdd	Lloh572, Lloh573
	.loh AdrpAdd	Lloh574, Lloh575
	.loh AdrpLdr	Lloh578, Lloh579
	.loh AdrpAdd	Lloh576, Lloh577
	.loh AdrpLdr	Lloh582, Lloh583
	.loh AdrpAdrp	Lloh580, Lloh582
	.loh AdrpLdr	Lloh580, Lloh581
	.loh AdrpLdrGotLdr	Lloh584, Lloh585, Lloh586
	.loh AdrpAdd	Lloh589, Lloh590
	.loh AdrpLdr	Lloh587, Lloh588
	.loh AdrpAdd	Lloh597, Lloh598
	.loh AdrpAdd	Lloh595, Lloh596
	.loh AdrpAdrp	Lloh593, Lloh595
	.loh AdrpLdrGot	Lloh593, Lloh594
	.loh AdrpAdd	Lloh591, Lloh592
	.loh AdrpLdr	Lloh601, Lloh602
	.loh AdrpAdrp	Lloh599, Lloh601
	.loh AdrpLdr	Lloh599, Lloh600
Lfunc_end12:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table15:
Lexception12:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase12-Lttbaseref12
Lttbaseref12:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end12-Lcst_begin12
Lcst_begin12:
	.uleb128 Ltmp545-Lfunc_begin12          ; >> Call Site 1 <<
	.uleb128 Ltmp548-Ltmp545                ;   Call between Ltmp545 and Ltmp548
	.uleb128 Ltmp549-Lfunc_begin12          ;     jumps to Ltmp549
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp550-Lfunc_begin12          ; >> Call Site 2 <<
	.uleb128 Ltmp551-Ltmp550                ;   Call between Ltmp550 and Ltmp551
	.uleb128 Ltmp552-Lfunc_begin12          ;     jumps to Ltmp552
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp551-Lfunc_begin12          ; >> Call Site 3 <<
	.uleb128 Ltmp553-Ltmp551                ;   Call between Ltmp551 and Ltmp553
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp553-Lfunc_begin12          ; >> Call Site 4 <<
	.uleb128 Ltmp554-Ltmp553                ;   Call between Ltmp553 and Ltmp554
	.uleb128 Ltmp555-Lfunc_begin12          ;     jumps to Ltmp555
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp554-Lfunc_begin12          ; >> Call Site 5 <<
	.uleb128 Ltmp556-Ltmp554                ;   Call between Ltmp554 and Ltmp556
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp556-Lfunc_begin12          ; >> Call Site 6 <<
	.uleb128 Ltmp557-Ltmp556                ;   Call between Ltmp556 and Ltmp557
	.uleb128 Ltmp558-Lfunc_begin12          ;     jumps to Ltmp558
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp559-Lfunc_begin12          ; >> Call Site 7 <<
	.uleb128 Ltmp560-Ltmp559                ;   Call between Ltmp559 and Ltmp560
	.uleb128 Ltmp561-Lfunc_begin12          ;     jumps to Ltmp561
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp568-Lfunc_begin12          ; >> Call Site 8 <<
	.uleb128 Ltmp571-Ltmp568                ;   Call between Ltmp568 and Ltmp571
	.uleb128 Ltmp580-Lfunc_begin12          ;     jumps to Ltmp580
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp572-Lfunc_begin12          ; >> Call Site 9 <<
	.uleb128 Ltmp573-Ltmp572                ;   Call between Ltmp572 and Ltmp573
	.uleb128 Ltmp651-Lfunc_begin12          ;     jumps to Ltmp651
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp574-Lfunc_begin12          ; >> Call Site 10 <<
	.uleb128 Ltmp579-Ltmp574                ;   Call between Ltmp574 and Ltmp579
	.uleb128 Ltmp580-Lfunc_begin12          ;     jumps to Ltmp580
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp581-Lfunc_begin12          ; >> Call Site 11 <<
	.uleb128 Ltmp582-Ltmp581                ;   Call between Ltmp581 and Ltmp582
	.uleb128 Ltmp602-Lfunc_begin12          ;     jumps to Ltmp602
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp562-Lfunc_begin12          ; >> Call Site 12 <<
	.uleb128 Ltmp567-Ltmp562                ;   Call between Ltmp562 and Ltmp567
	.uleb128 Ltmp621-Lfunc_begin12          ;     jumps to Ltmp621
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp583-Lfunc_begin12          ; >> Call Site 13 <<
	.uleb128 Ltmp588-Ltmp583                ;   Call between Ltmp583 and Ltmp588
	.uleb128 Ltmp602-Lfunc_begin12          ;     jumps to Ltmp602
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp589-Lfunc_begin12          ; >> Call Site 14 <<
	.uleb128 Ltmp590-Ltmp589                ;   Call between Ltmp589 and Ltmp590
	.uleb128 Ltmp651-Lfunc_begin12          ;     jumps to Ltmp651
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp591-Lfunc_begin12          ; >> Call Site 15 <<
	.uleb128 Ltmp594-Ltmp591                ;   Call between Ltmp591 and Ltmp594
	.uleb128 Ltmp602-Lfunc_begin12          ;     jumps to Ltmp602
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp595-Lfunc_begin12          ; >> Call Site 16 <<
	.uleb128 Ltmp596-Ltmp595                ;   Call between Ltmp595 and Ltmp596
	.uleb128 Ltmp651-Lfunc_begin12          ;     jumps to Ltmp651
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp597-Lfunc_begin12          ; >> Call Site 17 <<
	.uleb128 Ltmp598-Ltmp597                ;   Call between Ltmp597 and Ltmp598
	.uleb128 Ltmp599-Lfunc_begin12          ;     jumps to Ltmp599
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp600-Lfunc_begin12          ; >> Call Site 18 <<
	.uleb128 Ltmp601-Ltmp600                ;   Call between Ltmp600 and Ltmp601
	.uleb128 Ltmp602-Lfunc_begin12          ;     jumps to Ltmp602
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp603-Lfunc_begin12          ; >> Call Site 19 <<
	.uleb128 Ltmp620-Ltmp603                ;   Call between Ltmp603 and Ltmp620
	.uleb128 Ltmp621-Lfunc_begin12          ;     jumps to Ltmp621
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp637-Lfunc_begin12          ; >> Call Site 20 <<
	.uleb128 Ltmp650-Ltmp637                ;   Call between Ltmp637 and Ltmp650
	.uleb128 Ltmp651-Lfunc_begin12          ;     jumps to Ltmp651
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp650-Lfunc_begin12          ; >> Call Site 21 <<
	.uleb128 Ltmp622-Ltmp650                ;   Call between Ltmp650 and Ltmp622
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp622-Lfunc_begin12          ; >> Call Site 22 <<
	.uleb128 Ltmp625-Ltmp622                ;   Call between Ltmp622 and Ltmp625
	.uleb128 Ltmp632-Lfunc_begin12          ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp626-Lfunc_begin12          ; >> Call Site 23 <<
	.uleb128 Ltmp627-Ltmp626                ;   Call between Ltmp626 and Ltmp627
	.uleb128 Ltmp651-Lfunc_begin12          ;     jumps to Ltmp651
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp628-Lfunc_begin12          ; >> Call Site 24 <<
	.uleb128 Ltmp631-Ltmp628                ;   Call between Ltmp628 and Ltmp631
	.uleb128 Ltmp632-Lfunc_begin12          ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp633-Lfunc_begin12          ; >> Call Site 25 <<
	.uleb128 Ltmp636-Ltmp633                ;   Call between Ltmp633 and Ltmp636
	.uleb128 Ltmp651-Lfunc_begin12          ;     jumps to Ltmp651
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp636-Lfunc_begin12          ; >> Call Site 26 <<
	.uleb128 Lfunc_end12-Ltmp636            ;   Call between Ltmp636 and Lfunc_end12
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end12:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1936:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1936
Lttbase12:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_check_failures
_tg_check_failures:                     ; @tg_check_failures
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
Lloh603:
	adrp	x8, __MergedGlobals@PAGE
Lloh604:
	add	x8, x8, __MergedGlobals@PAGEOFF
	add	x9, x8, #4
	swpal	wzr, w9, [x9]
	ldar	w20, [x8]
	cmp	w9, #0
	ccmp	w20, #1, #0, eq
	b.lt	LBB16_2
; %bb.1:
Lloh605:
	adrp	x19, _gLock@PAGE
Lloh606:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
	adrp	x8, _gState@PAGE+2504
	ldrb	w21, [x8, _gState@PAGEOFF+2504]
	mov	x0, x19
	bl	_pthread_mutex_unlock
	tbz	w21, #0, LBB16_3
LBB16_2:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
LBB16_3:
Lloh607:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh608:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh609:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh610:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	str	x20, [sp]
Lloh611:
	adrp	x2, l__unnamed_cfstring_.663@PAGE
Lloh612:
	add	x2, x2, l__unnamed_cfstring_.663@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	_tg_enter_failsafe
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1937
	brk	#0xc471
Ltmp1937:
	b	_objc_release
	.loh AdrpAdd	Lloh603, Lloh604
	.loh AdrpAdd	Lloh605, Lloh606
	.loh AdrpAdd	Lloh611, Lloh612
	.loh AdrpLdr	Lloh609, Lloh610
	.loh AdrpAdrp	Lloh607, Lloh609
	.loh AdrpLdr	Lloh607, Lloh608
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tg_merge_candidates_locked
_tg_merge_candidates_locked:            ; @tg_merge_candidates_locked
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #160
	stp	d11, d10, [sp, #32]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #48]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #64]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #80]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #96]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #112]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #144]            ; 16-byte Folded Spill
	add	x29, sp, #144
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	mov	x19, x3
	mov	x20, x2
	mov.16b	v8, v0
	mov	x21, x0
	mov	x23, #0                         ; =0x0
	mov	w22, #0                         ; =0x0
	fmov	d0, #12.00000000
	fmaxnm	d0, d1, d0
	fmul	d10, d0, d0
	mov	w24, w1
	mov	x8, #4639833516098453504        ; =0x4064000000000000
	fmov	d9, x8
Lloh613:
	adrp	x25, _gState@PAGE+2424
Lloh614:
	add	x25, x25, _gState@PAGEOFF+2424
	fmov	d11, #1.00000000
	adrp	x26, _gState@PAGE+1576
LBB17_1:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB17_6 Depth 2
	add	x8, x23, x23, lsl #2
	add	x27, x21, x8, lsl #3
	ldr	d0, [x27, #24]
	fmov	d2, #6.00000000
	mov.16b	v1, v8
	mov.16b	v3, v9
	bl	_tg_candidate_radius
	ldr	q1, [x27]
	str	q1, [sp]
	str	d0, [sp, #16]
	ldr	w8, [x25]
	ldp	d0, d1, [x25, #16]
	cmp	w8, #0
	fccmp	d0, d11, #4, ne
	fccmp	d1, d11, #4, gt
	b.gt	LBB17_3
; %bb.2:                                ;   in Loop: Header=BB17_1 Depth=1
	mov	x0, sp
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	b	LBB17_4
LBB17_3:                                ;   in Loop: Header=BB17_1 Depth=1
	mov	x0, sp
LBB17_4:                                ;   in Loop: Header=BB17_1 Depth=1
	bl	_tg_validate_circle
	ldr	w8, [x26, _gState@PAGEOFF+1576]
	cmp	w8, #1
	b.lt	LBB17_8
; %bb.5:                                ;   in Loop: Header=BB17_1 Depth=1
	mov	x28, #0                         ; =0x0
Lloh615:
	adrp	x27, _gState@PAGE+48
Lloh616:
	add	x27, x27, _gState@PAGEOFF+48
LBB17_6:                                ;   Parent Loop BB17_1 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldp	d0, d1, [sp]
	ldp	d2, d3, [x27, #-8]
	bl	_tg_dist2
	fcmp	d0, d10
	cset	w8, ls
	b.ls	LBB17_19
; %bb.7:                                ;   in Loop: Header=BB17_6 Depth=2
	add	x27, x27, #24
	add	x28, x28, #1
	ldrsw	x9, [x26, _gState@PAGEOFF+1576]
	cmp	x28, x9
	b.lt	LBB17_6
	b	LBB17_9
LBB17_8:                                ;   in Loop: Header=BB17_1 Depth=1
	mov	w8, #0                          ; =0x0
LBB17_9:                                ;   in Loop: Header=BB17_1 Depth=1
	mov	w9, #0                          ; =0x0
	cbz	x20, LBB17_11
LBB17_10:                               ;   in Loop: Header=BB17_1 Depth=1
	str	wzr, [x20, x23, lsl #2]
LBB17_11:                               ;   in Loop: Header=BB17_1 Depth=1
	cbz	x19, LBB17_13
; %bb.12:                               ;   in Loop: Header=BB17_1 Depth=1
	str	w9, [x19, x23, lsl #2]
LBB17_13:                               ;   in Loop: Header=BB17_1 Depth=1
	tbnz	w8, #0, LBB17_18
; %bb.14:                               ;   in Loop: Header=BB17_1 Depth=1
	ldrsw	x8, [x26, _gState@PAGEOFF+1576]
	cmp	w8, #63
	b.gt	LBB17_18
; %bb.15:                               ;   in Loop: Header=BB17_1 Depth=1
	add	w9, w8, #1
Lloh617:
	adrp	x10, _gState@PAGE+40
Lloh618:
	add	x10, x10, _gState@PAGEOFF+40
	str	w9, [x10, #1536]
	add	x8, x8, x8, lsl #1
	add	x8, x10, x8, lsl #3
	ldr	q0, [sp]
	str	q0, [x8]
	ldr	x9, [sp, #16]
	str	x9, [x8, #16]
	cbz	x20, LBB17_17
; %bb.16:                               ;   in Loop: Header=BB17_1 Depth=1
	mov	w8, #1                          ; =0x1
	str	w8, [x20, x23, lsl #2]
LBB17_17:                               ;   in Loop: Header=BB17_1 Depth=1
	add	w22, w22, #1
LBB17_18:                               ;   in Loop: Header=BB17_1 Depth=1
	add	x23, x23, #1
	cmp	x23, x24
	b.ne	LBB17_1
	b	LBB17_20
LBB17_19:                               ;   in Loop: Header=BB17_1 Depth=1
	mov	w9, #1                          ; =0x1
	cbnz	x20, LBB17_10
	b	LBB17_11
LBB17_20:
	mov	x0, x22
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #160
	retab
	.loh AdrpAdd	Lloh613, Lloh614
	.loh AdrpAdd	Lloh615, Lloh616
	.loh AdrpAdd	Lloh617, Lloh618
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tg_circles_json
_tg_circles_json:                       ; @tg_circles_json
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #192
	stp	d11, d10, [sp, #64]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #80]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #96]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #112]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #128]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #144]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #160]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #176]            ; 16-byte Folded Spill
	add	x29, sp, #176
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	mov	x20, x1
	mov	x23, x0
Lloh619:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh620:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh621:
	ldr	x8, [x8]
	str	x8, [sp, #56]
Lloh622:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGE
Lloh623:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGEOFF]
Lloh624:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.326@PAGE
Lloh625:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.326@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp]                        ; 8-byte Folded Spill
	cmp	w20, #1
	b.lt	LBB18_3
; %bb.1:
	cmp	w20, #64
	mov	w8, #64                         ; =0x40
	csel	w27, w20, w8, lo
Lloh626:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.243@PAGE
Lloh627:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.243@PAGEOFF]
Lloh628:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh629:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Lloh630:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.340@PAGE
Lloh631:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	add	x28, x23, #16
	fmov	d10, #10.00000000
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
LBB18_2:                                ; =>This Inner Loop Header: Depth=1
	ldp	d0, d1, [x28, #-16]
	fmul	d0, d0, d10
	frinta	d0, d0
	fdiv	d0, d0, d10
	fmul	d1, d1, d10
	frinta	d1, d1
	fdiv	d8, d1, d10
	ldr	d1, [x28], #24
	fmul	d1, d1, d10
	frinta	d1, d1
Lloh632:
	adrp	x8, l__unnamed_cfstring_.332@PAGE
Lloh633:
	add	x8, x8, l__unnamed_cfstring_.332@PAGEOFF
	str	x8, [sp, #8]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	fdiv	d9, d1, d10
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #32]
Lloh634:
	adrp	x8, l__unnamed_cfstring_.335@PAGE
Lloh635:
	add	x8, x8, l__unnamed_cfstring_.335@PAGEOFF
	str	x8, [sp, #16]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	mov	x1, x20
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #40]
Lloh636:
	adrp	x8, l__unnamed_cfstring_.338@PAGE
Lloh637:
	add	x8, x8, l__unnamed_cfstring_.338@PAGEOFF
	str	x8, [sp, #24]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	mov	x1, x20
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #48]
Lloh638:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh639:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
	add	x2, sp, #32
	add	x3, sp, #8
	mov	x1, x21
	mov	w4, #3                          ; =0x3
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x0, [sp]                        ; 8-byte Folded Reload
	mov	x1, x22
	mov	x2, x26
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	subs	x27, x27, #1
	b.ne	LBB18_2
LBB18_3:
Lloh640:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.516@PAGE
Lloh641:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.516@PAGEOFF]
Lloh642:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.665@PAGE
Lloh643:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.665@PAGEOFF]
	ldr	x19, [sp]                       ; 8-byte Folded Reload
	mov	x2, x19
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh644:
	adrp	x20, l__unnamed_cfstring_.510@PAGE
Lloh645:
	add	x20, x20, l__unnamed_cfstring_.510@PAGEOFF
	cbz	x0, LBB18_5
; %bb.4:
Lloh646:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh647:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_alloc
Lloh648:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.667@PAGE
Lloh649:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.667@PAGEOFF]
	mov	x2, x21
	mov	w3, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x22, x0
	cmp	x0, #0
	csel	x20, x20, x0, eq
	mov	x0, x20
	bl	_objc_retain
	mov	x0, x22
	bl	_objc_release
LBB18_5:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldr	x8, [sp, #56]
Lloh650:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh651:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh652:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB18_7
; %bb.6:
	mov	x0, x20
	ldp	x29, x30, [sp, #176]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #160]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #144]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #128]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #112]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #96]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #80]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #192
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1938
	brk	#0xc471
Ltmp1938:
	b	_objc_autoreleaseReturnValue
LBB18_7:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh624, Lloh625
	.loh AdrpAdrp	Lloh622, Lloh624
	.loh AdrpLdr	Lloh622, Lloh623
	.loh AdrpLdrGotLdr	Lloh619, Lloh620, Lloh621
	.loh AdrpLdr	Lloh630, Lloh631
	.loh AdrpAdrp	Lloh628, Lloh630
	.loh AdrpLdr	Lloh628, Lloh629
	.loh AdrpAdrp	Lloh626, Lloh628
	.loh AdrpLdr	Lloh626, Lloh627
	.loh AdrpLdr	Lloh638, Lloh639
	.loh AdrpAdd	Lloh636, Lloh637
	.loh AdrpAdd	Lloh634, Lloh635
	.loh AdrpAdd	Lloh632, Lloh633
	.loh AdrpAdd	Lloh644, Lloh645
	.loh AdrpLdr	Lloh642, Lloh643
	.loh AdrpAdrp	Lloh640, Lloh642
	.loh AdrpLdr	Lloh640, Lloh641
	.loh AdrpLdr	Lloh648, Lloh649
	.loh AdrpLdr	Lloh646, Lloh647
	.loh AdrpLdrGotLdr	Lloh650, Lloh651, Lloh652
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tg_detect_json
_tg_detect_json:                        ; @tg_detect_json
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #416
	stp	d13, d12, [sp, #272]            ; 16-byte Folded Spill
	stp	d11, d10, [sp, #288]            ; 16-byte Folded Spill
	stp	d9, d8, [sp, #304]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #320]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #336]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #352]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #368]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #384]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #400]            ; 16-byte Folded Spill
	add	x29, sp, #400
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	.cfi_offset b12, -136
	.cfi_offset b13, -144
	stp	w4, w5, [sp]                    ; 8-byte Folded Spill
	mov.16b	v8, v0
	mov	x20, x3
	mov	x22, x2
	mov	x25, x1
	mov	x19, x0
Lloh653:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh654:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh655:
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
Lloh656:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGE
Lloh657:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGEOFF]
Lloh658:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.326@PAGE
Lloh659:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.326@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Lloh660:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.243@PAGE
Lloh661:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.243@PAGEOFF]
Lloh662:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh663:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Lloh664:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh665:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
	adrp	x28, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh666:
	adrp	x27, l__unnamed_cfstring_.106@PAGE
Lloh667:
	add	x27, x27, l__unnamed_cfstring_.106@PAGEOFF
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
	cmp	w20, #1
	b.lt	LBB19_3
; %bb.1:
	cmp	w20, #16
	mov	w8, #16                         ; =0x10
	csel	w9, w20, w8, lo
Lloh668:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.340@PAGE
Lloh669:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	stp	x8, x21, [sp, #8]               ; 16-byte Folded Spill
	add	x20, x19, #16
	fmov	d12, #10.00000000
LBB19_2:                                ; =>This Inner Loop Header: Depth=1
	str	x9, [sp, #72]                   ; 8-byte Folded Spill
	ldp	d0, d1, [x20, #-16]
	fmul	d0, d0, d12
	frinta	d0, d0
	fdiv	d0, d0, d12
	fmul	d1, d1, d12
	frinta	d1, d1
	fdiv	d9, d1, d12
	ldp	d2, d1, [x20, #8]
	fmul	d1, d1, d12
	frinta	d1, d1
	fdiv	d10, d1, d12
	fmul	d1, d2, d12
	frinta	d1, d1
Lloh670:
	adrp	x8, l__unnamed_cfstring_.332@PAGE
Lloh671:
	add	x8, x8, l__unnamed_cfstring_.332@PAGEOFF
	str	x8, [sp, #144]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	fdiv	d11, d1, d12
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]                   ; 8-byte Folded Spill
	str	x0, [sp, #200]
Lloh672:
	adrp	x8, l__unnamed_cfstring_.335@PAGE
Lloh673:
	add	x8, x8, l__unnamed_cfstring_.335@PAGEOFF
	str	x8, [sp, #152]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	mov	x1, x21
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
	str	x0, [sp, #208]
Lloh674:
	adrp	x8, l__unnamed_cfstring_.338@PAGE
Lloh675:
	add	x8, x8, l__unnamed_cfstring_.338@PAGEOFF
	str	x8, [sp, #160]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	mov	x1, x21
	mov.16b	v0, v10
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	str	x0, [sp, #216]
Lloh676:
	adrp	x8, l__unnamed_cfstring_.346@PAGE
Lloh677:
	add	x8, x8, l__unnamed_cfstring_.346@PAGEOFF
	str	x8, [sp, #168]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	w2, [x20], #40
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	str	x0, [sp, #224]
Lloh678:
	adrp	x8, l__unnamed_cfstring_.349@PAGE
Lloh679:
	add	x8, x8, l__unnamed_cfstring_.349@PAGEOFF
	str	x8, [sp, #176]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	mov	x1, x21
	mov.16b	v0, v11
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
	str	x0, [sp, #232]
	str	x27, [sp, #184]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	w8, [x25], #4
	cmp	w8, #0
	cset	w2, ne
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #240]
Lloh680:
	adrp	x8, l__unnamed_cfstring_.352@PAGE
Lloh681:
	add	x8, x8, l__unnamed_cfstring_.352@PAGEOFF
	str	x8, [sp, #192]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	w8, [x22], #4
	cmp	w8, #0
	cset	w2, ne
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x28
	mov	x28, x22
	mov	x22, x23
	mov	x23, x0
	str	x0, [sp, #248]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
	add	x2, sp, #200
	add	x3, sp, #144
	mov	x1, x26
	mov	w4, #7                          ; =0x7
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x25
	mov	x25, x24
	mov	x24, x26
	mov	x26, x0
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	x2, x26
	bl	_objc_msgSend
	mov	x0, x26
	mov	x26, x24
	mov	x24, x25
	mov	x25, x19
	bl	_objc_release
	mov	x0, x23
	mov	x23, x22
	mov	x22, x28
	mov	x28, x21
	ldr	x21, [sp, #16]                  ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x27
Lloh682:
	adrp	x27, l__unnamed_cfstring_.106@PAGE
Lloh683:
	add	x27, x27, l__unnamed_cfstring_.106@PAGEOFF
	bl	_objc_release
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x9, [sp, #72]                   ; 8-byte Folded Reload
	subs	x9, x9, #1
	b.ne	LBB19_2
LBB19_3:
Lloh684:
	adrp	x8, l__unnamed_cfstring_.288@PAGE
Lloh685:
	add	x8, x8, l__unnamed_cfstring_.288@PAGEOFF
	str	x8, [sp, #80]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	mov	x1, x21
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #112]
Lloh686:
	adrp	x8, l__unnamed_cfstring_.95@PAGE
Lloh687:
	add	x8, x8, l__unnamed_cfstring_.95@PAGEOFF
	str	x8, [sp, #88]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	mov	x1, x23
	ldr	w2, [sp]                        ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #120]
	str	x27, [sp, #96]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	mov	x1, x23
	ldr	w2, [sp, #4]                    ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh688:
	adrp	x8, l__unnamed_cfstring_.103@PAGE
Lloh689:
	add	x8, x8, l__unnamed_cfstring_.103@PAGEOFF
	str	x8, [sp, #104]
	ldr	x23, [sp, #24]                  ; 8-byte Folded Reload
	stp	x0, x23, [sp, #128]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
	add	x2, sp, #112
	add	x3, sp, #80
	mov	x1, x26
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
Lloh690:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.516@PAGE
Lloh691:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.516@PAGEOFF]
Lloh692:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.665@PAGE
Lloh693:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.665@PAGEOFF]
	mov	x2, x19
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh694:
	adrp	x20, l__unnamed_cfstring_.365@PAGE
Lloh695:
	add	x20, x20, l__unnamed_cfstring_.365@PAGEOFF
	cbz	x0, LBB19_5
; %bb.4:
Lloh696:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh697:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_alloc
Lloh698:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.667@PAGE
Lloh699:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.667@PAGEOFF]
	mov	x2, x21
	mov	w3, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x22, x0
	cmp	x0, #0
	csel	x20, x20, x0, eq
	mov	x0, x20
	bl	_objc_retain
	mov	x0, x22
	bl	_objc_release
LBB19_5:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	ldur	x8, [x29, #-144]
Lloh700:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh701:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh702:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB19_7
; %bb.6:
	mov	x0, x20
	ldp	x29, x30, [sp, #400]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #384]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #368]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #352]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #336]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #320]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #304]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #288]            ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #272]            ; 16-byte Folded Reload
	add	sp, sp, #416
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1939
	brk	#0xc471
Ltmp1939:
	b	_objc_autoreleaseReturnValue
LBB19_7:
	bl	___stack_chk_fail
	.loh AdrpAdd	Lloh666, Lloh667
	.loh AdrpLdr	Lloh664, Lloh665
	.loh AdrpAdrp	Lloh662, Lloh664
	.loh AdrpLdr	Lloh662, Lloh663
	.loh AdrpAdrp	Lloh660, Lloh662
	.loh AdrpLdr	Lloh660, Lloh661
	.loh AdrpLdr	Lloh658, Lloh659
	.loh AdrpAdrp	Lloh656, Lloh658
	.loh AdrpLdr	Lloh656, Lloh657
	.loh AdrpLdrGotLdr	Lloh653, Lloh654, Lloh655
	.loh AdrpLdr	Lloh668, Lloh669
	.loh AdrpAdd	Lloh682, Lloh683
	.loh AdrpAdd	Lloh680, Lloh681
	.loh AdrpAdd	Lloh678, Lloh679
	.loh AdrpAdd	Lloh676, Lloh677
	.loh AdrpAdd	Lloh674, Lloh675
	.loh AdrpAdd	Lloh672, Lloh673
	.loh AdrpAdd	Lloh670, Lloh671
	.loh AdrpAdd	Lloh694, Lloh695
	.loh AdrpLdr	Lloh692, Lloh693
	.loh AdrpAdrp	Lloh690, Lloh692
	.loh AdrpLdr	Lloh690, Lloh691
	.loh AdrpAdd	Lloh688, Lloh689
	.loh AdrpAdd	Lloh686, Lloh687
	.loh AdrpAdd	Lloh684, Lloh685
	.loh AdrpLdr	Lloh698, Lloh699
	.loh AdrpLdr	Lloh696, Lloh697
	.loh AdrpLdrGotLdr	Lloh700, Lloh701, Lloh702
	.cfi_endproc
                                        ; -- End function
	.globl	_touchguard_apply_detection_to_circles ; -- Begin function touchguard_apply_detection_to_circles
	.p2align	2
_touchguard_apply_detection_to_circles: ; @touchguard_apply_detection_to_circles
Lfunc_begin13:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception13
; %bb.0:
	pacibsp
	stp	d9, d8, [sp, #-96]!             ; 16-byte Folded Spill
	stp	x28, x27, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	sub	sp, sp, #3104
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w27, -72
	.cfi_offset w28, -80
	.cfi_offset b8, -88
	.cfi_offset b9, -96
Lloh703:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh704:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh705:
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB20_39
; %bb.1:
Ltmp652:
	bl	_tg_check_failures
Ltmp653:
; %bb.2:
Ltmp654:
	bl	_tg_drop_stale_window_if_needed
Ltmp655:
; %bb.3:
Ltmp657:
Lloh706:
	adrp	x0, _gLock@PAGE
Lloh707:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp658:
; %bb.4:
Lloh708:
	adrp	x8, _gState@PAGE+16
Lloh709:
	add	x8, x8, _gState@PAGEOFF+16
	ldr	d8, [x8, #16]
	ldr	d9, [x8]
	ldr	w19, [x8, #2336]
	cmp	w19, #16
	mov	w8, #16                         ; =0x10
	csel	w20, w19, w8, lt
	cmp	w19, #0
	b.le	LBB20_6
; %bb.5:
	add	w8, w20, w20, lsl #2
	lsl	w2, w8, #3
Lloh710:
	adrp	x1, _gState@PAGE+1584
Lloh711:
	add	x1, x1, _gState@PAGEOFF+1584
	add	x0, sp, #2456
	mov	w3, #640                        ; =0x280
	bl	___memcpy_chk
LBB20_6:
Ltmp659:
Lloh712:
	adrp	x0, _gLock@PAGE
Lloh713:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp660:
; %bb.7:
	cmp	w19, #1
	b.lt	LBB20_39
; %bb.8:
	movi.2d	v0, #0000000000000000
	str	q0, [sp, #2384]
	str	q0, [sp, #2400]
	str	q0, [sp, #2416]
	str	q0, [sp, #2432]
	str	q0, [sp, #2320]
	str	q0, [sp, #2336]
	str	q0, [sp, #2352]
	str	q0, [sp, #2368]
Ltmp662:
Lloh714:
	adrp	x0, _gLock@PAGE
Lloh715:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp663:
; %bb.9:
Ltmp664:
	add	x0, sp, #2456
	add	x2, sp, #2384
	add	x3, sp, #2320
	mov	x1, x20
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_merge_candidates_locked
Ltmp665:
; %bb.10:
	mov	x19, x0
	adrp	x23, _gState@PAGE+2352
	ldr	w8, [x23, _gState@PAGEOFF+2352]
	cmp	w8, w20
	b.ne	LBB20_14
; %bb.11:
	lsl	w22, w20, #2
Lloh716:
	adrp	x21, _gState@PAGE+2224
Lloh717:
	add	x21, x21, _gState@PAGEOFF+2224
	add	x1, sp, #2384
	mov	x0, x21
	mov	x2, x22
	mov	w3, #288                        ; =0x120
	bl	___memcpy_chk
	add	x0, x21, #64
	add	x1, sp, #2320
	mov	x2, x22
	mov	w3, #224                        ; =0xe0
	bl	___memcpy_chk
	mov	w8, #0                          ; =0x0
LBB20_12:                               ; =>This Inner Loop Header: Depth=1
	ldr	w9, [x21], #4
	cmp	w9, #0
	cinc	w8, w8, ne
	subs	x20, x20, #1
	b.ne	LBB20_12
; %bb.13:
	adrp	x9, _gState@PAGE+2372
	str	w8, [x9, _gState@PAGEOFF+2372]
LBB20_14:
Lloh718:
	adrp	x8, _gState@PAGE+1576
Lloh719:
	ldr	w8, [x8, _gState@PAGEOFF+1576]
	cmp	w8, #64
	mov	w9, #64                         ; =0x40
	csel	w20, w8, w9, lt
	cmp	w8, #1
	b.lt	LBB20_16
; %bb.15:
	add	w8, w20, w20, lsl #1
	lsl	w2, w8, #3
Lloh720:
	adrp	x1, _gState@PAGE+40
Lloh721:
	add	x1, x1, _gState@PAGEOFF+40
	add	x0, sp, #784
	mov	w3, #1536                       ; =0x600
	bl	___memcpy_chk
LBB20_16:
	ldr	w21, [x23, _gState@PAGEOFF+2352]
	cmp	w21, #1
	b.lt	LBB20_18
; %bb.17:
	add	x8, x21, x21, lsl #2
	lsl	x2, x8, #3
Lloh722:
	adrp	x22, _gState@PAGE+1584
Lloh723:
	add	x22, x22, _gState@PAGEOFF+1584
	add	x0, sp, #144
	mov	x1, x22
	mov	w3, #640                        ; =0x280
	bl	___memcpy_chk
	lsl	x23, x21, #2
	add	x0, sp, #80
	add	x1, x22, #640
	mov	x2, x23
	mov	w3, #64                         ; =0x40
	bl	___memcpy_chk
	add	x0, sp, #16
	add	x1, x22, #704
	mov	x2, x23
	mov	w3, #64                         ; =0x40
	bl	___memcpy_chk
	b	LBB20_19
LBB20_18:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
LBB20_19:
Lloh724:
	adrp	x8, _gState@PAGE+2360
Lloh725:
	add	x8, x8, _gState@PAGEOFF+2360
	ldr	d8, [x8]
	ldp	w22, w23, [x8, #8]
Ltmp666:
Lloh726:
	adrp	x0, _gLock@PAGE
Lloh727:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp667:
; %bb.20:
Ltmp668:
	add	x0, sp, #784
	mov	x1, x20
	bl	_tg_circles_json
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp669:
; %bb.21:
Ltmp670:
	mov	x24, x0
Lloh728:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh729:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh730:
	adrp	x1, l__unnamed_cfstring_.69@PAGE
Lloh731:
	add	x1, x1, l__unnamed_cfstring_.69@PAGEOFF
	mov	x2, x24
	bl	_prefs_set
Ltmp671:
; %bb.22:
Ltmp672:
	mov	x0, x24
	bl	_objc_release
Ltmp673:
; %bb.23:
Ltmp674:
	add	x0, sp, #144
	add	x1, sp, #80
	add	x2, sp, #16
	mov	x3, x21
	mov.16b	v0, v8
	mov	x4, x22
	mov	x5, x23
	bl	_tg_detect_json
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp675:
; %bb.24:
Ltmp676:
	mov	x21, x0
Lloh732:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh733:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh734:
	adrp	x1, l__unnamed_cfstring_.72@PAGE
Lloh735:
	add	x1, x1, l__unnamed_cfstring_.72@PAGEOFF
	mov	x2, x21
	bl	_prefs_set
Ltmp677:
; %bb.25:
Ltmp678:
	mov	x0, x21
	bl	_objc_release
Ltmp679:
; %bb.26:
Ltmp680:
	mov	w0, #0                          ; =0x0
	bl	_tg_apply_state
Ltmp681:
; %bb.27:
Ltmp682:
	stp	x19, x20, [sp]
Lloh736:
	adrp	x0, l__unnamed_cfstring_.123@PAGE
Lloh737:
	add	x0, x0, l__unnamed_cfstring_.123@PAGEOFF
	bl	_rl_log
Ltmp683:
; %bb.28:
                                        ; kill: def $w19 killed $w19 killed $x19 def $x19
	sxtw	x0, w19
	b	LBB20_40
LBB20_29:
Ltmp661:
	b	LBB20_32
LBB20_30:
Ltmp656:
	mov	x19, x0
	cbnz	w1, LBB20_33
	b	LBB20_45
LBB20_31:
Ltmp684:
LBB20_32:
	mov	x19, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
LBB20_33:
	cmp	w1, #1
	b.ne	LBB20_45
; %bb.34:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh738:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh739:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh740:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh741:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp685:
	str	x19, [sp]
Lloh742:
	adrp	x2, l__unnamed_cfstring_.126@PAGE
Lloh743:
	add	x2, x2, l__unnamed_cfstring_.126@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp686:
; %bb.35:
Ltmp687:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp688:
; %bb.36:
Ltmp690:
	mov	x0, x20
	bl	_objc_release
Ltmp691:
; %bb.37:
Ltmp692:
	mov	x0, x19
	bl	_objc_release
Ltmp693:
; %bb.38:
	bl	_objc_end_catch
LBB20_39:
	mov	x0, #0                          ; =0x0
LBB20_40:
	ldur	x8, [x29, #-88]
Lloh744:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh745:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh746:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB20_42
; %bb.41:
	add	sp, sp, #3104
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #96               ; 16-byte Folded Reload
	retab
LBB20_42:
	bl	___stack_chk_fail
LBB20_43:
Ltmp689:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB20_45
LBB20_44:
Ltmp694:
	mov	x19, x0
LBB20_45:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh703, Lloh704, Lloh705
	.loh AdrpAdd	Lloh706, Lloh707
	.loh AdrpAdd	Lloh708, Lloh709
	.loh AdrpAdd	Lloh710, Lloh711
	.loh AdrpAdd	Lloh712, Lloh713
	.loh AdrpAdd	Lloh714, Lloh715
	.loh AdrpAdd	Lloh716, Lloh717
	.loh AdrpLdr	Lloh718, Lloh719
	.loh AdrpAdd	Lloh720, Lloh721
	.loh AdrpAdd	Lloh722, Lloh723
	.loh AdrpAdd	Lloh726, Lloh727
	.loh AdrpAdd	Lloh724, Lloh725
	.loh AdrpAdd	Lloh730, Lloh731
	.loh AdrpAdd	Lloh728, Lloh729
	.loh AdrpAdd	Lloh734, Lloh735
	.loh AdrpAdd	Lloh732, Lloh733
	.loh AdrpAdd	Lloh736, Lloh737
	.loh AdrpAdd	Lloh742, Lloh743
	.loh AdrpLdr	Lloh740, Lloh741
	.loh AdrpAdrp	Lloh738, Lloh740
	.loh AdrpLdr	Lloh738, Lloh739
	.loh AdrpLdrGotLdr	Lloh744, Lloh745, Lloh746
Lfunc_end13:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table20:
Lexception13:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase13-Lttbaseref13
Lttbaseref13:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end13-Lcst_begin13
Lcst_begin13:
	.uleb128 Ltmp652-Lfunc_begin13          ; >> Call Site 1 <<
	.uleb128 Ltmp655-Ltmp652                ;   Call between Ltmp652 and Ltmp655
	.uleb128 Ltmp656-Lfunc_begin13          ;     jumps to Ltmp656
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp657-Lfunc_begin13          ; >> Call Site 2 <<
	.uleb128 Ltmp660-Ltmp657                ;   Call between Ltmp657 and Ltmp660
	.uleb128 Ltmp661-Lfunc_begin13          ;     jumps to Ltmp661
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp662-Lfunc_begin13          ; >> Call Site 3 <<
	.uleb128 Ltmp671-Ltmp662                ;   Call between Ltmp662 and Ltmp671
	.uleb128 Ltmp684-Lfunc_begin13          ;     jumps to Ltmp684
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp672-Lfunc_begin13          ; >> Call Site 4 <<
	.uleb128 Ltmp673-Ltmp672                ;   Call between Ltmp672 and Ltmp673
	.uleb128 Ltmp694-Lfunc_begin13          ;     jumps to Ltmp694
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp674-Lfunc_begin13          ; >> Call Site 5 <<
	.uleb128 Ltmp677-Ltmp674                ;   Call between Ltmp674 and Ltmp677
	.uleb128 Ltmp684-Lfunc_begin13          ;     jumps to Ltmp684
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp678-Lfunc_begin13          ; >> Call Site 6 <<
	.uleb128 Ltmp679-Ltmp678                ;   Call between Ltmp678 and Ltmp679
	.uleb128 Ltmp694-Lfunc_begin13          ;     jumps to Ltmp694
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp680-Lfunc_begin13          ; >> Call Site 7 <<
	.uleb128 Ltmp683-Ltmp680                ;   Call between Ltmp680 and Ltmp683
	.uleb128 Ltmp684-Lfunc_begin13          ;     jumps to Ltmp684
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp683-Lfunc_begin13          ; >> Call Site 8 <<
	.uleb128 Ltmp685-Ltmp683                ;   Call between Ltmp683 and Ltmp685
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp685-Lfunc_begin13          ; >> Call Site 9 <<
	.uleb128 Ltmp688-Ltmp685                ;   Call between Ltmp685 and Ltmp688
	.uleb128 Ltmp689-Lfunc_begin13          ;     jumps to Ltmp689
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp690-Lfunc_begin13          ; >> Call Site 10 <<
	.uleb128 Ltmp693-Ltmp690                ;   Call between Ltmp690 and Ltmp693
	.uleb128 Ltmp694-Lfunc_begin13          ;     jumps to Ltmp694
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp693-Lfunc_begin13          ; >> Call Site 11 <<
	.uleb128 Lfunc_end13-Ltmp693            ;   Call between Ltmp693 and Lfunc_end13
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end13:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1940:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1940
Lttbase13:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_add_circle          ; -- Begin function touchguard_add_circle
	.p2align	2
_touchguard_add_circle:                 ; @touchguard_add_circle
Lfunc_begin14:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception14
; %bb.0:
	pacibsp
	sub	sp, sp, #160
	stp	d11, d10, [sp, #64]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #80]               ; 16-byte Folded Spill
	stp	x24, x23, [sp, #96]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #112]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #144]            ; 16-byte Folded Spill
	add	x29, sp, #144
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset b8, -72
	.cfi_offset b9, -80
	.cfi_offset b10, -88
	.cfi_offset b11, -96
	mov	x19, x0
	mov.16b	v8, v2
	mov.16b	v9, v1
	mov.16b	v10, v0
	adrp	x8, _gInstalled@PAGE
	cbz	x0, LBB21_3
; %bb.1:
	str	xzr, [x19]
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbnz	w8, #0, LBB21_4
; %bb.2:
	mov	w20, #0                         ; =0x0
Lloh747:
	adrp	x8, l__unnamed_cfstring_.12@PAGE
Lloh748:
	add	x8, x8, l__unnamed_cfstring_.12@PAGEOFF
	b	LBB21_20
LBB21_3:
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB21_35
LBB21_4:
	mov.16b	v0, v10
	mov.16b	v1, v9
	bl	_tg_point_valid
	fmov	x8, d8
	and	x8, x8, #0x7fffffffffffffff
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x8, x9
	b.gt	LBB21_18
; %bb.5:
	cbz	w0, LBB21_18
; %bb.6:
Ltmp695:
	bl	_tg_check_failures
Ltmp696:
; %bb.7:
Ltmp697:
	bl	_tg_drop_stale_window_if_needed
Ltmp698:
; %bb.8:
	stp	d10, d9, [sp, #40]
	str	d8, [sp, #56]
Ltmp700:
Lloh749:
	adrp	x0, _gLock@PAGE
Lloh750:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp701:
; %bb.9:
Lloh751:
	adrp	x8, _gState@PAGE+2424
Lloh752:
	add	x8, x8, _gState@PAGEOFF+2424
	ldr	w9, [x8]
	cmp	w9, #0
	movi.2d	v1, #0000000000000000
	ldp	d0, d2, [x8, #16]
	fcsel	d0, d1, d0, eq
	fcsel	d1, d1, d2, eq
Ltmp703:
	add	x0, sp, #40
	bl	_tg_validate_circle
Ltmp704:
; %bb.10:
	adrp	x21, _gState@PAGE+1576
	ldrsw	x22, [x21, _gState@PAGEOFF+1576]
	cmp	x22, #64
	cset	w20, lt
	cmp	w22, #64
	b.ge	LBB21_12
; %bb.11:
	add	w8, w22, #1
Lloh753:
	adrp	x9, _gState@PAGE+40
Lloh754:
	add	x9, x9, _gState@PAGEOFF+40
	str	w8, [x9, #1536]
	add	x8, x22, x22, lsl #1
	add	x8, x9, x8, lsl #3
	ldur	q0, [sp, #40]
	str	q0, [x8]
	ldr	x9, [sp, #56]
	str	x9, [x8, #16]
LBB21_12:
Ltmp705:
Lloh755:
	adrp	x0, _gLock@PAGE
Lloh756:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp706:
; %bb.13:
	cmp	w22, #64
	b.ge	LBB21_21
; %bb.14:
Ltmp709:
	bl	_tg_persist_circles_and_apply
Ltmp710:
; %bb.15:
Ltmp712:
Lloh757:
	adrp	x0, _gLock@PAGE
Lloh758:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp713:
; %bb.16:
	ldr	w21, [x21, _gState@PAGEOFF+1576]
Ltmp714:
Lloh759:
	adrp	x0, _gLock@PAGE
Lloh760:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp715:
; %bb.17:
	sub	w8, w21, #1
	ldur	q0, [sp, #40]
	ldr	d1, [sp, #56]
Ltmp716:
	str	x21, [sp, #32]
	str	d1, [sp, #24]
	stur	q0, [sp, #8]
	str	x8, [sp]
Lloh761:
	adrp	x0, l__unnamed_cfstring_.135@PAGE
Lloh762:
	add	x0, x0, l__unnamed_cfstring_.135@PAGEOFF
	bl	_rl_log
Ltmp717:
	b	LBB21_36
LBB21_18:
	cbz	x19, LBB21_35
; %bb.19:
	mov	w20, #0                         ; =0x0
Lloh763:
	adrp	x8, l__unnamed_cfstring_.129@PAGE
Lloh764:
	add	x8, x8, l__unnamed_cfstring_.129@PAGEOFF
LBB21_20:
	str	x8, [x19]
	b	LBB21_36
LBB21_21:
	cbz	x19, LBB21_36
; %bb.22:
Lloh765:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh766:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh767:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh768:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp707:
	mov	w8, #64                         ; =0x40
	str	x8, [sp]
Lloh769:
	adrp	x2, l__unnamed_cfstring_.132@PAGE
Lloh770:
	add	x2, x2, l__unnamed_cfstring_.132@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp708:
; %bb.23:
	bl	_objc_autorelease
	str	x0, [x19]
	b	LBB21_36
LBB21_24:
Ltmp702:
	b	LBB21_28
LBB21_25:
Ltmp718:
	b	LBB21_28
LBB21_26:
Ltmp699:
	b	LBB21_28
LBB21_27:
Ltmp711:
LBB21_28:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB21_38
; %bb.29:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh771:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh772:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp719:
	str	x20, [sp]
Lloh773:
	adrp	x2, l__unnamed_cfstring_.138@PAGE
Lloh774:
	add	x2, x2, l__unnamed_cfstring_.138@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp720:
; %bb.30:
Ltmp721:
	mov	x22, x0
	bl	_tg_enter_failsafe
Ltmp722:
; %bb.31:
	mov	x0, x22
	bl	_objc_release
	cbz	x19, LBB21_34
; %bb.32:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp723:
	str	x20, [sp]
Lloh775:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh776:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp724:
; %bb.33:
	bl	_objc_autorelease
	str	x0, [x19]
LBB21_34:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
LBB21_35:
	mov	w20, #0                         ; =0x0
LBB21_36:
	mov	x0, x20
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #80]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #160
	retab
LBB21_37:
Ltmp725:
	mov	x20, x0
	bl	_objc_end_catch
LBB21_38:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh747, Lloh748
	.loh AdrpAdd	Lloh749, Lloh750
	.loh AdrpAdd	Lloh751, Lloh752
	.loh AdrpAdd	Lloh753, Lloh754
	.loh AdrpAdd	Lloh755, Lloh756
	.loh AdrpAdd	Lloh757, Lloh758
	.loh AdrpAdd	Lloh759, Lloh760
	.loh AdrpAdd	Lloh761, Lloh762
	.loh AdrpAdd	Lloh763, Lloh764
	.loh AdrpAdd	Lloh769, Lloh770
	.loh AdrpLdr	Lloh767, Lloh768
	.loh AdrpAdrp	Lloh765, Lloh767
	.loh AdrpLdr	Lloh765, Lloh766
	.loh AdrpAdd	Lloh773, Lloh774
	.loh AdrpLdr	Lloh771, Lloh772
	.loh AdrpAdd	Lloh775, Lloh776
Lfunc_end14:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table21:
Lexception14:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase14-Lttbaseref14
Lttbaseref14:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end14-Lcst_begin14
Lcst_begin14:
	.uleb128 Lfunc_begin14-Lfunc_begin14    ; >> Call Site 1 <<
	.uleb128 Ltmp695-Lfunc_begin14          ;   Call between Lfunc_begin14 and Ltmp695
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp695-Lfunc_begin14          ; >> Call Site 2 <<
	.uleb128 Ltmp698-Ltmp695                ;   Call between Ltmp695 and Ltmp698
	.uleb128 Ltmp699-Lfunc_begin14          ;     jumps to Ltmp699
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp700-Lfunc_begin14          ; >> Call Site 3 <<
	.uleb128 Ltmp701-Ltmp700                ;   Call between Ltmp700 and Ltmp701
	.uleb128 Ltmp702-Lfunc_begin14          ;     jumps to Ltmp702
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp703-Lfunc_begin14          ; >> Call Site 4 <<
	.uleb128 Ltmp710-Ltmp703                ;   Call between Ltmp703 and Ltmp710
	.uleb128 Ltmp711-Lfunc_begin14          ;     jumps to Ltmp711
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp712-Lfunc_begin14          ; >> Call Site 5 <<
	.uleb128 Ltmp717-Ltmp712                ;   Call between Ltmp712 and Ltmp717
	.uleb128 Ltmp718-Lfunc_begin14          ;     jumps to Ltmp718
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp707-Lfunc_begin14          ; >> Call Site 6 <<
	.uleb128 Ltmp708-Ltmp707                ;   Call between Ltmp707 and Ltmp708
	.uleb128 Ltmp711-Lfunc_begin14          ;     jumps to Ltmp711
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp708-Lfunc_begin14          ; >> Call Site 7 <<
	.uleb128 Ltmp719-Ltmp708                ;   Call between Ltmp708 and Ltmp719
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp719-Lfunc_begin14          ; >> Call Site 8 <<
	.uleb128 Ltmp722-Ltmp719                ;   Call between Ltmp719 and Ltmp722
	.uleb128 Ltmp725-Lfunc_begin14          ;     jumps to Ltmp725
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp722-Lfunc_begin14          ; >> Call Site 9 <<
	.uleb128 Ltmp723-Ltmp722                ;   Call between Ltmp722 and Ltmp723
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp723-Lfunc_begin14          ; >> Call Site 10 <<
	.uleb128 Ltmp724-Ltmp723                ;   Call between Ltmp723 and Ltmp724
	.uleb128 Ltmp725-Lfunc_begin14          ;     jumps to Ltmp725
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp724-Lfunc_begin14          ; >> Call Site 11 <<
	.uleb128 Lfunc_end14-Ltmp724            ;   Call between Ltmp724 and Lfunc_end14
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end14:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1941:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1941
Lttbase14:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_persist_circles_and_apply
_tg_persist_circles_and_apply:          ; @tg_persist_circles_and_apply
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	sub	sp, sp, #1552
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
Lloh777:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh778:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh779:
	ldr	x8, [x8]
	stur	x8, [x29, #-24]
Lloh780:
	adrp	x0, _gLock@PAGE
Lloh781:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Lloh782:
	adrp	x8, _gState@PAGE+1576
Lloh783:
	ldr	w8, [x8, _gState@PAGEOFF+1576]
	cmp	w8, #64
	mov	w9, #64                         ; =0x40
	csel	w19, w8, w9, lt
	cmp	w8, #1
	b.lt	LBB22_2
; %bb.1:
	add	w8, w19, w19, lsl #1
	lsl	w2, w8, #3
Lloh784:
	adrp	x1, _gState@PAGE+40
Lloh785:
	add	x1, x1, _gState@PAGEOFF+40
	add	x0, sp, #8
	mov	w3, #1536                       ; =0x600
	bl	___memcpy_chk
LBB22_2:
Lloh786:
	adrp	x0, _gLock@PAGE
Lloh787:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	add	x0, sp, #8
	mov	x1, x19
	bl	_tg_circles_json
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh788:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh789:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh790:
	adrp	x1, l__unnamed_cfstring_.69@PAGE
Lloh791:
	add	x1, x1, l__unnamed_cfstring_.69@PAGEOFF
	mov	x2, x19
	bl	_prefs_set
	mov	x0, x19
	bl	_objc_release
	mov	w0, #0                          ; =0x0
	bl	_tg_apply_state
	ldur	x8, [x29, #-24]
Lloh792:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh793:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh794:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB22_4
; %bb.3:
	add	sp, sp, #1552
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
LBB22_4:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh782, Lloh783
	.loh AdrpAdd	Lloh780, Lloh781
	.loh AdrpLdrGotLdr	Lloh777, Lloh778, Lloh779
	.loh AdrpAdd	Lloh784, Lloh785
	.loh AdrpLdrGotLdr	Lloh792, Lloh793, Lloh794
	.loh AdrpAdd	Lloh790, Lloh791
	.loh AdrpAdd	Lloh788, Lloh789
	.loh AdrpAdd	Lloh786, Lloh787
	.cfi_endproc
                                        ; -- End function
	.globl	_touchguard_update_circle       ; -- Begin function touchguard_update_circle
	.p2align	2
_touchguard_update_circle:              ; @touchguard_update_circle
Lfunc_begin15:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception15
; %bb.0:
	pacibsp
	sub	sp, sp, #128
	stp	d11, d10, [sp, #32]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #48]               ; 16-byte Folded Spill
	stp	x24, x23, [sp, #64]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset b8, -72
	.cfi_offset b9, -80
	.cfi_offset b10, -88
	.cfi_offset b11, -96
	mov	x19, x1
	mov.16b	v8, v2
	mov.16b	v9, v1
	mov.16b	v10, v0
	mov	x20, x0
	adrp	x8, _gInstalled@PAGE
	cbz	x1, LBB23_3
; %bb.1:
	str	xzr, [x19]
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbnz	w8, #0, LBB23_4
; %bb.2:
	mov	w21, #0                         ; =0x0
Lloh795:
	adrp	x8, l__unnamed_cfstring_.12@PAGE
Lloh796:
	add	x8, x8, l__unnamed_cfstring_.12@PAGEOFF
	b	LBB23_17
LBB23_3:
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB23_31
LBB23_4:
	mov.16b	v0, v10
	mov.16b	v1, v9
	bl	_tg_point_valid
	fmov	x8, d8
	and	x8, x8, #0x7fffffffffffffff
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x8, x9
	b.gt	LBB23_15
; %bb.5:
	cbz	w0, LBB23_15
; %bb.6:
Ltmp726:
	bl	_tg_check_failures
Ltmp727:
; %bb.7:
Ltmp728:
	bl	_tg_drop_stale_window_if_needed
Ltmp729:
; %bb.8:
	stp	d10, d9, [sp, #8]
	str	d8, [sp, #24]
Ltmp731:
Lloh797:
	adrp	x0, _gLock@PAGE
Lloh798:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp732:
; %bb.9:
	cmn	x20, #1
Lloh799:
	adrp	x8, _gState@PAGE+1576
Lloh800:
	ldr	w8, [x8, _gState@PAGEOFF+1576]
	sxtw	x8, w8
	ccmp	x20, x8, #0, gt
	cset	w21, lt
	b.ge	LBB23_12
; %bb.10:
Lloh801:
	adrp	x8, _gState@PAGE+2424
Lloh802:
	add	x8, x8, _gState@PAGEOFF+2424
	ldr	w9, [x8]
	cmp	w9, #0
	movi.2d	v1, #0000000000000000
	ldp	d0, d2, [x8, #16]
	fcsel	d0, d1, d0, eq
	fcsel	d1, d1, d2, eq
Ltmp733:
	add	x0, sp, #8
	bl	_tg_validate_circle
Ltmp734:
; %bb.11:
Lloh803:
	adrp	x8, _gState@PAGE+40
Lloh804:
	add	x8, x8, _gState@PAGEOFF+40
	add	x9, x20, x20, lsl #1
	add	x8, x8, x9, lsl #3
	ldur	q0, [sp, #8]
	str	q0, [x8]
	ldr	x9, [sp, #24]
	str	x9, [x8, #16]
LBB23_12:
Ltmp736:
Lloh805:
	adrp	x0, _gLock@PAGE
Lloh806:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp737:
; %bb.13:
	tbz	w21, #0, LBB23_18
; %bb.14:
Ltmp740:
	bl	_tg_persist_circles_and_apply
Ltmp741:
	b	LBB23_32
LBB23_15:
	cbz	x19, LBB23_31
; %bb.16:
	mov	w21, #0                         ; =0x0
Lloh807:
	adrp	x8, l__unnamed_cfstring_.129@PAGE
Lloh808:
	add	x8, x8, l__unnamed_cfstring_.129@PAGEOFF
LBB23_17:
	str	x8, [x19]
	b	LBB23_32
LBB23_18:
	cbz	x19, LBB23_32
; %bb.19:
Lloh809:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh810:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh811:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh812:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp738:
	str	x20, [sp]
Lloh813:
	adrp	x2, l__unnamed_cfstring_.141@PAGE
Lloh814:
	add	x2, x2, l__unnamed_cfstring_.141@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp739:
; %bb.20:
	bl	_objc_autorelease
	str	x0, [x19]
	b	LBB23_32
LBB23_21:
Ltmp735:
	b	LBB23_24
LBB23_22:
Ltmp730:
	b	LBB23_24
LBB23_23:
Ltmp742:
LBB23_24:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB23_34
; %bb.25:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh815:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh816:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp743:
	str	x20, [sp]
Lloh817:
	adrp	x2, l__unnamed_cfstring_.144@PAGE
Lloh818:
	add	x2, x2, l__unnamed_cfstring_.144@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp744:
; %bb.26:
Ltmp745:
	mov	x22, x0
	bl	_tg_enter_failsafe
Ltmp746:
; %bb.27:
	mov	x0, x22
	bl	_objc_release
	cbz	x19, LBB23_30
; %bb.28:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp747:
	str	x20, [sp]
Lloh819:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh820:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp748:
; %bb.29:
	bl	_objc_autorelease
	str	x0, [x19]
LBB23_30:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
LBB23_31:
	mov	w21, #0                         ; =0x0
LBB23_32:
	mov	x0, x21
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #128
	retab
LBB23_33:
Ltmp749:
	mov	x20, x0
	bl	_objc_end_catch
LBB23_34:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh795, Lloh796
	.loh AdrpAdd	Lloh797, Lloh798
	.loh AdrpLdr	Lloh799, Lloh800
	.loh AdrpAdd	Lloh801, Lloh802
	.loh AdrpAdd	Lloh803, Lloh804
	.loh AdrpAdd	Lloh805, Lloh806
	.loh AdrpAdd	Lloh807, Lloh808
	.loh AdrpAdd	Lloh813, Lloh814
	.loh AdrpLdr	Lloh811, Lloh812
	.loh AdrpAdrp	Lloh809, Lloh811
	.loh AdrpLdr	Lloh809, Lloh810
	.loh AdrpAdd	Lloh817, Lloh818
	.loh AdrpLdr	Lloh815, Lloh816
	.loh AdrpAdd	Lloh819, Lloh820
Lfunc_end15:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table23:
Lexception15:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase15-Lttbaseref15
Lttbaseref15:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end15-Lcst_begin15
Lcst_begin15:
	.uleb128 Lfunc_begin15-Lfunc_begin15    ; >> Call Site 1 <<
	.uleb128 Ltmp726-Lfunc_begin15          ;   Call between Lfunc_begin15 and Ltmp726
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp726-Lfunc_begin15          ; >> Call Site 2 <<
	.uleb128 Ltmp729-Ltmp726                ;   Call between Ltmp726 and Ltmp729
	.uleb128 Ltmp730-Lfunc_begin15          ;     jumps to Ltmp730
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp731-Lfunc_begin15          ; >> Call Site 3 <<
	.uleb128 Ltmp732-Ltmp731                ;   Call between Ltmp731 and Ltmp732
	.uleb128 Ltmp742-Lfunc_begin15          ;     jumps to Ltmp742
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp733-Lfunc_begin15          ; >> Call Site 4 <<
	.uleb128 Ltmp734-Ltmp733                ;   Call between Ltmp733 and Ltmp734
	.uleb128 Ltmp735-Lfunc_begin15          ;     jumps to Ltmp735
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp736-Lfunc_begin15          ; >> Call Site 5 <<
	.uleb128 Ltmp739-Ltmp736                ;   Call between Ltmp736 and Ltmp739
	.uleb128 Ltmp742-Lfunc_begin15          ;     jumps to Ltmp742
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp739-Lfunc_begin15          ; >> Call Site 6 <<
	.uleb128 Ltmp743-Ltmp739                ;   Call between Ltmp739 and Ltmp743
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp743-Lfunc_begin15          ; >> Call Site 7 <<
	.uleb128 Ltmp746-Ltmp743                ;   Call between Ltmp743 and Ltmp746
	.uleb128 Ltmp749-Lfunc_begin15          ;     jumps to Ltmp749
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp746-Lfunc_begin15          ; >> Call Site 8 <<
	.uleb128 Ltmp747-Ltmp746                ;   Call between Ltmp746 and Ltmp747
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp747-Lfunc_begin15          ; >> Call Site 9 <<
	.uleb128 Ltmp748-Ltmp747                ;   Call between Ltmp747 and Ltmp748
	.uleb128 Ltmp749-Lfunc_begin15          ;     jumps to Ltmp749
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp748-Lfunc_begin15          ; >> Call Site 10 <<
	.uleb128 Lfunc_end15-Ltmp748            ;   Call between Ltmp748 and Lfunc_end15
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end15:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1942:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1942
Lttbase15:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_remove_circle       ; -- Begin function touchguard_remove_circle
	.p2align	2
_touchguard_remove_circle:              ; @touchguard_remove_circle
Lfunc_begin16:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception16
; %bb.0:
	pacibsp
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB24_21
; %bb.1:
Ltmp750:
	mov	x19, x0
	bl	_tg_check_failures
Ltmp751:
; %bb.2:
Ltmp752:
	bl	_tg_drop_stale_window_if_needed
Ltmp753:
; %bb.3:
Ltmp755:
Lloh821:
	adrp	x0, _gLock@PAGE
Lloh822:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp756:
; %bb.4:
	cmn	x19, #1
	adrp	x8, _gState@PAGE+1576
	ldr	w12, [x8, _gState@PAGEOFF+1576]
	sxtw	x9, w12
	ccmp	x19, x9, #0, gt
	cset	w20, lt
	b.ge	LBB24_9
; %bb.5:
	add	w11, w19, #1
	cmp	w11, w12
	b.ge	LBB24_8
; %bb.6:
Lloh823:
	adrp	x9, _gState@PAGE
Lloh824:
	add	x9, x9, _gState@PAGEOFF
	mov	w10, #24                        ; =0x18
	umaddl	x9, w11, w10, x9
	add	x9, x9, #40
Lloh825:
	adrp	x10, _gState@PAGE+40
Lloh826:
	add	x10, x10, _gState@PAGEOFF+40
	mov	x13, x19
LBB24_7:                                ; =>This Inner Loop Header: Depth=1
	mov	w12, w13
	lsl	x12, x12, #1
	add	x12, x12, w13, uxtw
	add	x12, x10, x12, lsl #3
	ldr	q0, [x9]
	ldr	x13, [x9, #16]
	str	x13, [x12, #16]
	str	q0, [x12]
	mov	x13, x11
	add	x11, x11, #1
	ldr	w12, [x10, #1536]
	add	x9, x9, #24
	cmp	w12, w11
	b.gt	LBB24_7
LBB24_8:
	sub	w21, w12, #1
	str	w21, [x8, _gState@PAGEOFF+1576]
	b	LBB24_10
LBB24_9:
	mov	w21, #0                         ; =0x0
LBB24_10:
Ltmp757:
Lloh827:
	adrp	x0, _gLock@PAGE
Lloh828:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp758:
; %bb.11:
	cbz	w20, LBB24_21
; %bb.12:
Ltmp759:
	bl	_tg_persist_circles_and_apply
Ltmp760:
; %bb.13:
Ltmp761:
	stp	x19, x21, [sp]
Lloh829:
	adrp	x0, l__unnamed_cfstring_.147@PAGE
Lloh830:
	add	x0, x0, l__unnamed_cfstring_.147@PAGEOFF
	bl	_rl_log
Ltmp762:
; %bb.14:
	mov	w0, #1                          ; =0x1
	b	LBB24_22
LBB24_15:
Ltmp754:
	b	LBB24_17
LBB24_16:
Ltmp763:
LBB24_17:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB24_24
; %bb.18:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh831:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh832:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh833:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh834:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp764:
	str	x19, [sp]
Lloh835:
	adrp	x2, l__unnamed_cfstring_.150@PAGE
Lloh836:
	add	x2, x2, l__unnamed_cfstring_.150@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp765:
; %bb.19:
Ltmp766:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp767:
; %bb.20:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
LBB24_21:
	mov	w0, #0                          ; =0x0
LBB24_22:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
LBB24_23:
Ltmp768:
	mov	x19, x0
	bl	_objc_end_catch
LBB24_24:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh821, Lloh822
	.loh AdrpAdd	Lloh825, Lloh826
	.loh AdrpAdd	Lloh823, Lloh824
	.loh AdrpAdd	Lloh827, Lloh828
	.loh AdrpAdd	Lloh829, Lloh830
	.loh AdrpAdd	Lloh835, Lloh836
	.loh AdrpLdr	Lloh833, Lloh834
	.loh AdrpAdrp	Lloh831, Lloh833
	.loh AdrpLdr	Lloh831, Lloh832
Lfunc_end16:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table24:
Lexception16:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase16-Lttbaseref16
Lttbaseref16:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end16-Lcst_begin16
Lcst_begin16:
	.uleb128 Ltmp750-Lfunc_begin16          ; >> Call Site 1 <<
	.uleb128 Ltmp753-Ltmp750                ;   Call between Ltmp750 and Ltmp753
	.uleb128 Ltmp754-Lfunc_begin16          ;     jumps to Ltmp754
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp755-Lfunc_begin16          ; >> Call Site 2 <<
	.uleb128 Ltmp762-Ltmp755                ;   Call between Ltmp755 and Ltmp762
	.uleb128 Ltmp763-Lfunc_begin16          ;     jumps to Ltmp763
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp762-Lfunc_begin16          ; >> Call Site 3 <<
	.uleb128 Ltmp764-Ltmp762                ;   Call between Ltmp762 and Ltmp764
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp764-Lfunc_begin16          ; >> Call Site 4 <<
	.uleb128 Ltmp767-Ltmp764                ;   Call between Ltmp764 and Ltmp767
	.uleb128 Ltmp768-Lfunc_begin16          ;     jumps to Ltmp768
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp767-Lfunc_begin16          ; >> Call Site 5 <<
	.uleb128 Lfunc_end16-Ltmp767            ;   Call between Ltmp767 and Lfunc_end16
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end16:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1943:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1943
Lttbase16:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_clear_circles       ; -- Begin function touchguard_clear_circles
	.p2align	2
_touchguard_clear_circles:              ; @touchguard_clear_circles
Lfunc_begin17:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception17
; %bb.0:
	pacibsp
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB25_13
; %bb.1:
Ltmp769:
	bl	_tg_check_failures
Ltmp770:
; %bb.2:
Ltmp771:
	bl	_tg_drop_stale_window_if_needed
Ltmp772:
; %bb.3:
Ltmp774:
Lloh837:
	adrp	x0, _gLock@PAGE
Lloh838:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp775:
; %bb.4:
	adrp	x8, _gState@PAGE+1576
	ldrsw	x19, [x8, _gState@PAGEOFF+1576]
	str	wzr, [x8, _gState@PAGEOFF+1576]
Ltmp776:
Lloh839:
	adrp	x0, _gLock@PAGE
Lloh840:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp777:
; %bb.5:
Ltmp778:
	bl	_tg_persist_circles_and_apply
Ltmp779:
; %bb.6:
Ltmp780:
	str	x19, [sp]
Lloh841:
	adrp	x0, l__unnamed_cfstring_.153@PAGE
Lloh842:
	add	x0, x0, l__unnamed_cfstring_.153@PAGEOFF
	bl	_rl_log
Ltmp781:
	b	LBB25_14
LBB25_7:
Ltmp773:
	b	LBB25_9
LBB25_8:
Ltmp782:
LBB25_9:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB25_16
; %bb.10:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh843:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh844:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh845:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh846:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp783:
	str	x19, [sp]
Lloh847:
	adrp	x2, l__unnamed_cfstring_.156@PAGE
Lloh848:
	add	x2, x2, l__unnamed_cfstring_.156@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp784:
; %bb.11:
Ltmp785:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp786:
; %bb.12:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
LBB25_13:
	mov	x19, #0                         ; =0x0
LBB25_14:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB25_15:
Ltmp787:
	mov	x19, x0
	bl	_objc_end_catch
LBB25_16:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh837, Lloh838
	.loh AdrpAdd	Lloh839, Lloh840
	.loh AdrpAdd	Lloh841, Lloh842
	.loh AdrpAdd	Lloh847, Lloh848
	.loh AdrpLdr	Lloh845, Lloh846
	.loh AdrpAdrp	Lloh843, Lloh845
	.loh AdrpLdr	Lloh843, Lloh844
Lfunc_end17:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table25:
Lexception17:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase17-Lttbaseref17
Lttbaseref17:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end17-Lcst_begin17
Lcst_begin17:
	.uleb128 Ltmp769-Lfunc_begin17          ; >> Call Site 1 <<
	.uleb128 Ltmp772-Ltmp769                ;   Call between Ltmp769 and Ltmp772
	.uleb128 Ltmp773-Lfunc_begin17          ;     jumps to Ltmp773
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp774-Lfunc_begin17          ; >> Call Site 2 <<
	.uleb128 Ltmp781-Ltmp774                ;   Call between Ltmp774 and Ltmp781
	.uleb128 Ltmp782-Lfunc_begin17          ;     jumps to Ltmp782
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp781-Lfunc_begin17          ; >> Call Site 3 <<
	.uleb128 Ltmp783-Ltmp781                ;   Call between Ltmp781 and Ltmp783
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp783-Lfunc_begin17          ; >> Call Site 4 <<
	.uleb128 Ltmp786-Ltmp783                ;   Call between Ltmp783 and Ltmp786
	.uleb128 Ltmp787-Lfunc_begin17          ;     jumps to Ltmp787
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp786-Lfunc_begin17          ; >> Call Site 5 <<
	.uleb128 Lfunc_end17-Ltmp786            ;   Call between Ltmp786 and Lfunc_end17
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end17:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1944:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1944
Lttbase17:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_refresh             ; -- Begin function touchguard_refresh
	.p2align	2
_touchguard_refresh:                    ; @touchguard_refresh
Lfunc_begin18:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception18
; %bb.0:
	pacibsp
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB26_3
; %bb.1:
	adrp	x8, _gPrefEnabledValid@PAGE
	strb	wzr, [x8, _gPrefEnabledValid@PAGEOFF]
Ltmp788:
	bl	_tg_drop_stale_window_if_needed
Ltmp789:
; %bb.2:
Ltmp790:
	mov	w0, #1                          ; =0x1
	bl	_tg_apply_state
Ltmp791:
LBB26_3:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB26_4:
Ltmp792:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB26_9
; %bb.5:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh849:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh850:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh851:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh852:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp793:
	str	x19, [sp]
Lloh853:
	adrp	x2, l__unnamed_cfstring_.159@PAGE
Lloh854:
	add	x2, x2, l__unnamed_cfstring_.159@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp794:
; %bb.6:
Ltmp795:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp796:
; %bb.7:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1945
	brk	#0xc471
Ltmp1945:
	b	_objc_end_catch
LBB26_8:
Ltmp797:
	mov	x19, x0
	bl	_objc_end_catch
LBB26_9:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh853, Lloh854
	.loh AdrpLdr	Lloh851, Lloh852
	.loh AdrpAdrp	Lloh849, Lloh851
	.loh AdrpLdr	Lloh849, Lloh850
Lfunc_end18:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table26:
Lexception18:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase18-Lttbaseref18
Lttbaseref18:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end18-Lcst_begin18
Lcst_begin18:
	.uleb128 Ltmp788-Lfunc_begin18          ; >> Call Site 1 <<
	.uleb128 Ltmp791-Ltmp788                ;   Call between Ltmp788 and Ltmp791
	.uleb128 Ltmp792-Lfunc_begin18          ;     jumps to Ltmp792
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp791-Lfunc_begin18          ; >> Call Site 2 <<
	.uleb128 Ltmp793-Ltmp791                ;   Call between Ltmp791 and Ltmp793
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp793-Lfunc_begin18          ; >> Call Site 3 <<
	.uleb128 Ltmp796-Ltmp793                ;   Call between Ltmp793 and Ltmp796
	.uleb128 Ltmp797-Lfunc_begin18          ;     jumps to Ltmp797
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp796-Lfunc_begin18          ; >> Call Site 4 <<
	.uleb128 Lfunc_end18-Ltmp796            ;   Call between Ltmp796 and Lfunc_end18
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end18:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1946:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1946
Lttbase18:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_status              ; -- Begin function touchguard_status
	.p2align	2
_touchguard_status:                     ; @touchguard_status
Lfunc_begin19:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception19
; %bb.0:
	pacibsp
	stp	d15, d14, [sp, #-160]!          ; 16-byte Folded Spill
	stp	d13, d12, [sp, #16]             ; 16-byte Folded Spill
	stp	d11, d10, [sp, #32]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #48]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #64]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #80]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #96]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #112]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #144]            ; 16-byte Folded Spill
	add	x29, sp, #144
	sub	sp, sp, #3776
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	.cfi_offset b12, -136
	.cfi_offset b13, -144
	.cfi_offset b14, -152
	.cfi_offset b15, -160
Lloh855:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh856:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh857:
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB27_3
; %bb.1:
Lloh858:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh859:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh860:
	ldr	w8, [x8]
Lloh861:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh862:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh863:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB27_8
; %bb.2:
Ltmp808:
	bl	_tg_validate_bridge_generation
Ltmp809:
	b	LBB27_13
LBB27_3:
Lloh864:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh865:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
	str	x8, [sp, #3024]
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh866:
	adrp	x21, _g_rl_ready@GOTPAGE
Lloh867:
	ldr	x21, [x21, _g_rl_ready@GOTPAGEOFF]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	w8, [x21]
	cmp	w8, #0
	cset	w2, ne
Lloh868:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh869:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh870:
	adrp	x8, l__unnamed_cfstring_.162@PAGE
Lloh871:
	add	x8, x8, l__unnamed_cfstring_.162@PAGEOFF
Lloh872:
	adrp	x9, l__unnamed_cfstring_@PAGE
Lloh873:
	add	x9, x9, l__unnamed_cfstring_@PAGEOFF
	str	x0, [sp, #3392]
	str	x9, [sp, #3400]
Lloh874:
	adrp	x9, l__unnamed_cfstring_.165@PAGE
Lloh875:
	add	x9, x9, l__unnamed_cfstring_.165@PAGEOFF
	str	x8, [sp, #3032]
	str	x9, [sp, #3040]
Lloh876:
	adrp	x8, l__unnamed_cfstring_.168@PAGE
Lloh877:
	add	x8, x8, l__unnamed_cfstring_.168@PAGEOFF
Lloh878:
	adrp	x9, l__unnamed_cfstring_.171@PAGE
Lloh879:
	add	x9, x9, l__unnamed_cfstring_.171@PAGEOFF
Lloh880:
	adrp	x23, ___kCFBooleanFalse@GOTPAGE
Lloh881:
	ldr	x23, [x23, ___kCFBooleanFalse@GOTPAGEOFF]
	str	x8, [sp, #3408]
	str	x23, [sp, #3416]
Lloh882:
	adrp	x8, l__unnamed_cfstring_.174@PAGE
Lloh883:
	add	x8, x8, l__unnamed_cfstring_.174@PAGEOFF
	str	x9, [sp, #3048]
	str	x8, [sp, #3056]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	w8, [x21]
	cmp	w8, #0
Lloh884:
	adrp	x8, _g_inj_ready@GOTPAGE
Lloh885:
	ldr	x8, [x8, _g_inj_ready@GOTPAGEOFF]
Lloh886:
	ldr	w8, [x8]
	ccmp	w8, #0, #4, ne
	cset	w2, ne
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh887:
	adrp	x8, l__unnamed_cfstring_.177@PAGE
Lloh888:
	add	x8, x8, l__unnamed_cfstring_.177@PAGEOFF
	str	x0, [sp, #3424]
	str	x23, [sp, #3432]
Lloh889:
	adrp	x9, l__unnamed_cfstring_.180@PAGE
Lloh890:
	add	x9, x9, l__unnamed_cfstring_.180@PAGEOFF
	str	x8, [sp, #3064]
	str	x9, [sp, #3072]
Lloh891:
	adrp	x8, l__unnamed_cfstring_.183@PAGE
Lloh892:
	add	x8, x8, l__unnamed_cfstring_.183@PAGEOFF
Lloh893:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh894:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
	str	x23, [sp, #3440]
	str	x9, [sp, #3448]
Lloh895:
	adrp	x9, l__unnamed_cfstring_.186@PAGE
Lloh896:
	add	x9, x9, l__unnamed_cfstring_.186@PAGEOFF
	str	x8, [sp, #3080]
	str	x9, [sp, #3088]
Lloh897:
	adrp	x8, l__unnamed_cfstring_.189@PAGE
Lloh898:
	add	x8, x8, l__unnamed_cfstring_.189@PAGEOFF
Lloh899:
	adrp	x9, l__unnamed_cfstring_.192@PAGE
Lloh900:
	add	x9, x9, l__unnamed_cfstring_.192@PAGEOFF
	str	x8, [sp, #3456]
	str	x23, [sp, #3464]
Lloh901:
	adrp	x8, l__unnamed_cfstring_.86@PAGE
Lloh902:
	add	x8, x8, l__unnamed_cfstring_.86@PAGEOFF
	str	x9, [sp, #3096]
	str	x8, [sp, #3104]
Lloh903:
	adrp	x8, l__unnamed_cfstring_.195@PAGE
Lloh904:
	add	x8, x8, l__unnamed_cfstring_.195@PAGEOFF
Lloh905:
	adrp	x9, l__unnamed_nsconstantintegernumber_@PAGE
Lloh906:
	add	x9, x9, l__unnamed_nsconstantintegernumber_@PAGEOFF
	str	x23, [sp, #3472]
	str	x9, [sp, #3480]
Lloh907:
	adrp	x9, l__unnamed_cfstring_.199@PAGE
Lloh908:
	add	x9, x9, l__unnamed_cfstring_.199@PAGEOFF
	str	x8, [sp, #3112]
	str	x9, [sp, #3120]
Lloh909:
	adrp	x8, l__unnamed_nsconstantintegernumber_.201@PAGE
Lloh910:
	add	x8, x8, l__unnamed_nsconstantintegernumber_.201@PAGEOFF
Lloh911:
	adrp	x9, l__unnamed_cfstring_.204@PAGE
Lloh912:
	add	x9, x9, l__unnamed_cfstring_.204@PAGEOFF
Lloh913:
	adrp	x10, l__unnamed_nsconstantintegernumber_.206@PAGE
Lloh914:
	add	x10, x10, l__unnamed_nsconstantintegernumber_.206@PAGEOFF
	str	x8, [sp, #3488]
	str	x10, [sp, #3496]
Lloh915:
	adrp	x10, l__unnamed_cfstring_.209@PAGE
Lloh916:
	add	x10, x10, l__unnamed_cfstring_.209@PAGEOFF
	str	x9, [sp, #3128]
	str	x10, [sp, #3136]
Lloh917:
	adrp	x9, l__unnamed_cfstring_.212@PAGE
Lloh918:
	add	x9, x9, l__unnamed_cfstring_.212@PAGEOFF
Lloh919:
	adrp	x25, l__unnamed_nsconstantintegernumber_.214@PAGE
Lloh920:
	add	x25, x25, l__unnamed_nsconstantintegernumber_.214@PAGEOFF
	str	x8, [sp, #3504]
	str	x25, [sp, #3512]
Lloh921:
	adrp	x8, l__unnamed_cfstring_.217@PAGE
Lloh922:
	add	x8, x8, l__unnamed_cfstring_.217@PAGEOFF
	str	x9, [sp, #3144]
	str	x8, [sp, #3152]
Lloh923:
	adrp	x8, l__unnamed_cfstring_.220@PAGE
Lloh924:
	add	x8, x8, l__unnamed_cfstring_.220@PAGEOFF
	str	x25, [sp, #3520]
	str	x25, [sp, #3528]
Lloh925:
	adrp	x9, l__unnamed_cfstring_.223@PAGE
Lloh926:
	add	x9, x9, l__unnamed_cfstring_.223@PAGEOFF
	str	x8, [sp, #3160]
	str	x9, [sp, #3168]
Lloh927:
	adrp	x8, l__unnamed_cfstring_.226@PAGE
Lloh928:
	add	x8, x8, l__unnamed_cfstring_.226@PAGEOFF
	str	x25, [sp, #3536]
	str	x25, [sp, #3544]
Lloh929:
	adrp	x9, l__unnamed_cfstring_.229@PAGE
Lloh930:
	add	x9, x9, l__unnamed_cfstring_.229@PAGEOFF
	str	x8, [sp, #3176]
	str	x9, [sp, #3184]
Lloh931:
	adrp	x8, l__unnamed_cfstring_.232@PAGE
Lloh932:
	add	x8, x8, l__unnamed_cfstring_.232@PAGEOFF
	str	x23, [sp, #3552]
	str	x23, [sp, #3560]
Lloh933:
	adrp	x9, l__unnamed_cfstring_.235@PAGE
Lloh934:
	add	x9, x9, l__unnamed_cfstring_.235@PAGEOFF
	str	x8, [sp, #3192]
	str	x9, [sp, #3200]
Lloh935:
	adrp	x8, l__unnamed_cfstring_.238@PAGE
Lloh936:
	add	x8, x8, l__unnamed_cfstring_.238@PAGEOFF
	str	x8, [sp, #3568]
Lloh937:
	adrp	x8, l__unnamed_cfstring_.241@PAGE
Lloh938:
	add	x8, x8, l__unnamed_cfstring_.241@PAGEOFF
	str	x8, [sp, #3208]
Lloh939:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh940:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh941:
	ldr	d8, [x8]
	fmov	d0, #12.00000000
	fadd	d0, d8, d0
Lloh942:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.243@PAGE
Lloh943:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.243@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #3576]
Lloh944:
	adrp	x8, l__unnamed_cfstring_.246@PAGE
Lloh945:
	add	x8, x8, l__unnamed_cfstring_.246@PAGEOFF
	str	x8, [sp, #3216]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	fmov	d0, #5.00000000
	fadd	d0, d8, d0
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh946:
	adrp	x8, l__unnamed_cfstring_.39@PAGE
Lloh947:
	add	x8, x8, l__unnamed_cfstring_.39@PAGEOFF
	str	x0, [sp, #3584]
	str	x8, [sp, #3592]
Lloh948:
	adrp	x8, l__unnamed_cfstring_.249@PAGE
Lloh949:
	add	x8, x8, l__unnamed_cfstring_.249@PAGEOFF
Lloh950:
	adrp	x9, l__unnamed_cfstring_.252@PAGE
Lloh951:
	add	x9, x9, l__unnamed_cfstring_.252@PAGEOFF
	str	x8, [sp, #3224]
	str	x9, [sp, #3232]
Lloh952:
	adrp	x8, l__unnamed_cfstring_.255@PAGE
Lloh953:
	add	x8, x8, l__unnamed_cfstring_.255@PAGEOFF
Lloh954:
	adrp	x9, l__unnamed_cfstring_.258@PAGE
Lloh955:
	add	x9, x9, l__unnamed_cfstring_.258@PAGEOFF
	str	x25, [sp, #3600]
	str	x25, [sp, #3608]
	str	x8, [sp, #3240]
	str	x9, [sp, #3248]
Lloh956:
	adrp	x8, l__unnamed_cfstring_.261@PAGE
Lloh957:
	add	x8, x8, l__unnamed_cfstring_.261@PAGEOFF
	str	x25, [sp, #3616]
	str	x25, [sp, #3624]
Lloh958:
	adrp	x9, l__unnamed_cfstring_.264@PAGE
Lloh959:
	add	x9, x9, l__unnamed_cfstring_.264@PAGEOFF
Lloh960:
	adrp	x10, l__unnamed_cfstring_.267@PAGE
Lloh961:
	add	x10, x10, l__unnamed_cfstring_.267@PAGEOFF
	str	x8, [sp, #3256]
	str	x9, [sp, #3264]
	str	x25, [sp, #3632]
	str	x23, [sp, #3640]
Lloh962:
	adrp	x8, l__unnamed_cfstring_.270@PAGE
Lloh963:
	add	x8, x8, l__unnamed_cfstring_.270@PAGEOFF
	str	x10, [sp, #3272]
	str	x8, [sp, #3280]
Lloh964:
	adrp	x8, l__unnamed_cfstring_.273@PAGE
Lloh965:
	add	x8, x8, l__unnamed_cfstring_.273@PAGEOFF
Lloh966:
	adrp	x9, l__unnamed_cfstring_.276@PAGE
Lloh967:
	add	x9, x9, l__unnamed_cfstring_.276@PAGEOFF
	str	x25, [sp, #3648]
	str	x25, [sp, #3656]
	str	x8, [sp, #3288]
	str	x9, [sp, #3296]
Lloh968:
	adrp	x8, l__unnamed_cfstring_.279@PAGE
Lloh969:
	add	x8, x8, l__unnamed_cfstring_.279@PAGEOFF
	str	x25, [sp, #3664]
	str	x25, [sp, #3672]
Lloh970:
	adrp	x9, l__unnamed_cfstring_.69@PAGE
Lloh971:
	add	x9, x9, l__unnamed_cfstring_.69@PAGEOFF
Lloh972:
	adrp	x10, ___NSArray0__struct@GOTPAGE
Lloh973:
	ldr	x10, [x10, ___NSArray0__struct@GOTPAGEOFF]
	str	x8, [sp, #3304]
	str	x9, [sp, #3312]
Lloh974:
	adrp	x8, l__unnamed_cfstring_.282@PAGE
Lloh975:
	add	x8, x8, l__unnamed_cfstring_.282@PAGEOFF
Lloh976:
	adrp	x9, l__unnamed_cfstring_.285@PAGE
Lloh977:
	add	x9, x9, l__unnamed_cfstring_.285@PAGEOFF
	str	x8, [sp, #3320]
	str	x9, [sp, #3328]
Lloh978:
	adrp	x8, l__unnamed_nsdictionary_.292@PAGE
Lloh979:
	add	x8, x8, l__unnamed_nsdictionary_.292@PAGEOFF
Lloh980:
	adrp	x9, l__unnamed_cfstring_.295@PAGE
Lloh981:
	add	x9, x9, l__unnamed_cfstring_.295@PAGEOFF
	str	x10, [sp, #3680]
	str	x25, [sp, #3688]
	str	x8, [sp, #3696]
	str	x10, [sp, #3704]
Lloh982:
	adrp	x8, l__unnamed_cfstring_.298@PAGE
Lloh983:
	add	x8, x8, l__unnamed_cfstring_.298@PAGEOFF
	str	x9, [sp, #3336]
	str	x8, [sp, #3344]
Lloh984:
	adrp	x8, l__unnamed_cfstring_.301@PAGE
Lloh985:
	add	x8, x8, l__unnamed_cfstring_.301@PAGEOFF
Lloh986:
	adrp	x9, l__unnamed_cfstring_.12@PAGE
Lloh987:
	add	x9, x9, l__unnamed_cfstring_.12@PAGEOFF
	str	x23, [sp, #3712]
	str	x9, [sp, #3720]
Lloh988:
	adrp	x9, l__unnamed_cfstring_.304@PAGE
Lloh989:
	add	x9, x9, l__unnamed_cfstring_.304@PAGEOFF
Lloh990:
	adrp	x10, l__unnamed_cfstring_.307@PAGE
Lloh991:
	add	x10, x10, l__unnamed_cfstring_.307@PAGEOFF
	str	x8, [sp, #3352]
	str	x9, [sp, #3360]
	str	x25, [sp, #3728]
	str	x23, [sp, #3736]
Lloh992:
	adrp	x8, l__unnamed_cfstring_.310@PAGE
Lloh993:
	add	x8, x8, l__unnamed_cfstring_.310@PAGEOFF
	str	x10, [sp, #3368]
	str	x8, [sp, #3376]
Lloh994:
	adrp	x8, l__unnamed_cfstring_.313@PAGE
Lloh995:
	add	x8, x8, l__unnamed_cfstring_.313@PAGEOFF
	str	x8, [sp, #3384]
Lloh996:
	adrp	x8, l__unnamed_nsdictionary_.323@PAGE
Lloh997:
	add	x8, x8, l__unnamed_nsdictionary_.323@PAGEOFF
	str	x23, [sp, #3744]
	str	x8, [sp, #3752]
Lloh998:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh999:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1000:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1001:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp798:
	add	x2, sp, #3392
	add	x3, sp, #3024
	mov	w4, #46                         ; =0x2e
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp799:
; %bb.4:
Ltmp800:
	mov	x24, x0
	mov	x0, x22
	bl	_objc_release
Ltmp801:
; %bb.5:
Ltmp802:
	mov	x0, x21
	bl	_objc_release
Ltmp803:
; %bb.6:
Ltmp804:
	mov	x0, x20
	bl	_objc_release
Ltmp805:
; %bb.7:
Ltmp806:
	mov	x0, x19
	bl	_objc_release
Ltmp807:
	b	LBB27_215
LBB27_8:
Ltmp810:
	bl	_tg_check_failures
Ltmp811:
; %bb.9:
Ltmp812:
	bl	_tg_validate_bridge_generation
Ltmp813:
; %bb.10:
Ltmp814:
	bl	_tg_refresh_geometry
Ltmp815:
; %bb.11:
	cmp	w0, #1
	b.lt	LBB27_13
; %bb.12:
Ltmp816:
	bl	_tg_schedule_rings
Ltmp817:
LBB27_13:
Ltmp819:
Lloh1002:
	adrp	x0, _gLock@PAGE
Lloh1003:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp820:
; %bb.14:
Lloh1004:
	adrp	x8, _gState@PAGE
Lloh1005:
	add	x8, x8, _gState@PAGEOFF
	ldrb	w10, [x8]
	ldrb	w9, [x8, #1]
	stp	w9, w10, [sp, #120]             ; 8-byte Folded Spill
	ldrb	w9, [x8, #2]
	str	w9, [sp, #116]                  ; 4-byte Folded Spill
	ldp	d9, d8, [x8, #8]
	ldp	d15, d13, [x8, #24]
	ldr	d10, [x8, #2360]
	ldr	w26, [x8, #2368]
	ldr	w25, [x8, #2372]
	ldr	w10, [x8, #2376]
	ldrb	w9, [x8, #2380]
	stp	w10, w9, [sp, #144]             ; 8-byte Folded Spill
	ldr	d14, [x8, #2392]
	ldr	d12, [x8, #2400]
	ldr	d11, [x8, #2408]
	ldr	d0, [x8, #2416]
	str	d0, [sp, #104]                  ; 8-byte Folded Spill
	ldr	w24, [x8, #2424]
	ldr	w9, [x8, #2428]
	str	w9, [sp, #128]                  ; 4-byte Folded Spill
	ldr	w9, [x8, #2432]
	str	w9, [sp, #140]                  ; 4-byte Folded Spill
	ldr	d1, [x8, #2440]
	ldr	d0, [x8, #2448]
	stp	d0, d1, [sp, #80]               ; 16-byte Folded Spill
	ldr	d1, [x8, #2456]
	ldr	d0, [x8, #2464]
	stp	d0, d1, [sp, #64]               ; 16-byte Folded Spill
	ldr	d1, [x8, #2472]
	ldr	d0, [x8, #2480]
	stp	d0, d1, [sp, #40]               ; 16-byte Folded Spill
	ldr	d1, [x8, #2488]
	ldr	w21, [x8, #1576]
	cmp	w21, #64
	ldr	d0, [x8, #2496]
	stp	d0, d1, [sp, #24]               ; 16-byte Folded Spill
	mov	w9, #64                         ; =0x40
	csel	w23, w21, w9, lt
	ldrb	w22, [x8, #2504]
	cmp	w21, #0
	b.le	LBB27_16
; %bb.15:
	add	w8, w23, w23, lsl #1
	lsl	w2, w8, #3
Lloh1006:
	adrp	x1, _gState@PAGE+40
Lloh1007:
	add	x1, x1, _gState@PAGEOFF+40
	add	x0, sp, #1488
	mov	w3, #1536                       ; =0x600
	bl	___memcpy_chk
LBB27_16:
Lloh1008:
	adrp	x8, _gState@PAGE+2352
Lloh1009:
	ldr	w9, [x8, _gState@PAGEOFF+2352]
	cmp	w9, #16
	mov	w8, #16                         ; =0x10
	csel	w8, w9, w8, lt
	str	w9, [sp, #216]                  ; 4-byte Folded Spill
	cmp	w9, #1
	str	x8, [sp, #168]                  ; 8-byte Folded Spill
	b.lt	LBB27_18
; %bb.17:
	ubfiz	x19, x8, #2, #32
	add	x8, x19, w8, uxtw
	lsl	x2, x8, #3
Lloh1010:
	adrp	x20, _gState@PAGE+1584
Lloh1011:
	add	x20, x20, _gState@PAGEOFF+1584
	add	x0, sp, #848
	mov	x1, x20
	mov	w3, #640                        ; =0x280
	bl	___memcpy_chk
	add	x0, sp, #784
	add	x1, x20, #640
	mov	x2, x19
	mov	w3, #64                         ; =0x40
	bl	___memcpy_chk
	add	x0, sp, #720
	add	x1, x20, #704
	mov	x2, x19
	mov	w3, #64                         ; =0x40
	bl	___memcpy_chk
	b	LBB27_19
LBB27_18:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #816]
	stp	q0, q0, [sp, #784]
	stp	q0, q0, [sp, #720]
	stp	q0, q0, [sp, #752]
LBB27_19:
Lloh1012:
	adrp	x8, _gPointCount@PAGE
Lloh1013:
	ldr	w8, [x8, _gPointCount@PAGEOFF]
	str	w8, [sp, #100]                  ; 4-byte Folded Spill
Ltmp821:
Lloh1014:
	adrp	x0, _gLock@PAGE
Lloh1015:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp822:
; %bb.20:
Ltmp824:
	bl	_CACurrentMediaTime
Ltmp825:
; %bb.21:
	str	w24, [sp, #60]                  ; 4-byte Folded Spill
	str	x23, [sp, #176]                 ; 8-byte Folded Spill
	str	w22, [sp, #20]                  ; 4-byte Folded Spill
	fsub	d1, d0, d14
	ldr	w8, [sp, #148]                  ; 4-byte Folded Reload
	tst	w8, #0x1
	movi.2d	v2, #0000000000000000
	fcsel	d1, d1, d2, ne
	fsub	d0, d12, d0
	fcsel	d0, d0, d2, ne
	fcmp	d1, #0.0
	fcsel	d14, d2, d1, mi
	fcmp	d0, #0.0
	fcsel	d12, d2, d0, mi
Lloh1016:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGE
Lloh1017:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGEOFF]
Lloh1018:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.326@PAGE
Lloh1019:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.326@PAGEOFF]
Ltmp827:
	str	x1, [sp, #208]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]                  ; 8-byte Folded Spill
Ltmp828:
; %bb.22:
	stp	w25, w26, [sp, #132]            ; 8-byte Folded Spill
	cmp	w21, #1
	b.lt	LBB27_36
; %bb.23:
	mov	x19, #0                         ; =0x0
Lloh1020:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh1021:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Lloh1022:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.243@PAGE
Lloh1023:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.243@PAGEOFF]
Lloh1024:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1025:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
	stp	x8, x9, [sp, #224]              ; 16-byte Folded Spill
Lloh1026:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.340@PAGE
Lloh1027:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	add	x8, sp, #1488
	add	x21, x8, #16
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
LBB27_24:                               ; =>This Inner Loop Header: Depth=1
Lloh1028:
	adrp	x8, l__unnamed_cfstring_.329@PAGE
Lloh1029:
	add	x8, x8, l__unnamed_cfstring_.329@PAGEOFF
	str	x8, [sp, #656]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp830:
	ldr	x1, [sp, #232]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp831:
; %bb.25:                               ;   in Loop: Header=BB27_24 Depth=1
	mov	x25, x0
	str	x0, [sp, #688]
Lloh1030:
	adrp	x8, l__unnamed_cfstring_.332@PAGE
Lloh1031:
	add	x8, x8, l__unnamed_cfstring_.332@PAGEOFF
	str	x8, [sp, #664]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldur	d0, [x21, #-16]
Ltmp832:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp833:
; %bb.26:                               ;   in Loop: Header=BB27_24 Depth=1
	mov	x26, x0
	str	x0, [sp, #696]
Lloh1032:
	adrp	x8, l__unnamed_cfstring_.335@PAGE
Lloh1033:
	add	x8, x8, l__unnamed_cfstring_.335@PAGEOFF
	str	x8, [sp, #672]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldur	d0, [x21, #-8]
Ltmp834:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp835:
; %bb.27:                               ;   in Loop: Header=BB27_24 Depth=1
	mov	x27, x0
	str	x0, [sp, #704]
Lloh1034:
	adrp	x8, l__unnamed_cfstring_.338@PAGE
Lloh1035:
	add	x8, x8, l__unnamed_cfstring_.338@PAGEOFF
	str	x8, [sp, #680]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [x21], #24
Ltmp836:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp837:
; %bb.28:                               ;   in Loop: Header=BB27_24 Depth=1
	mov	x28, x0
	str	x0, [sp, #712]
Lloh1036:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1037:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Ltmp838:
	add	x2, sp, #688
	add	x3, sp, #656
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp839:
; %bb.29:                               ;   in Loop: Header=BB27_24 Depth=1
Ltmp840:
	mov	x20, x0
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	mov	x1, x24
	mov	x2, x20
	bl	_objc_msgSend
Ltmp841:
; %bb.30:                               ;   in Loop: Header=BB27_24 Depth=1
Ltmp843:
	mov	x0, x20
	bl	_objc_release
Ltmp844:
; %bb.31:                               ;   in Loop: Header=BB27_24 Depth=1
Ltmp845:
	mov	x0, x28
	bl	_objc_release
Ltmp846:
; %bb.32:                               ;   in Loop: Header=BB27_24 Depth=1
Ltmp847:
	mov	x0, x27
	bl	_objc_release
Ltmp848:
; %bb.33:                               ;   in Loop: Header=BB27_24 Depth=1
Ltmp849:
	mov	x0, x26
	bl	_objc_release
Ltmp850:
; %bb.34:                               ;   in Loop: Header=BB27_24 Depth=1
Ltmp851:
	mov	x0, x25
	bl	_objc_release
Ltmp852:
; %bb.35:                               ;   in Loop: Header=BB27_24 Depth=1
	add	x19, x19, #1
	ldr	x8, [sp, #176]                  ; 8-byte Folded Reload
	cmp	x8, x19
	b.ne	LBB27_24
LBB27_36:
Lloh1038:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGE
Lloh1039:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGEOFF]
Ltmp853:
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]                  ; 8-byte Folded Spill
Ltmp854:
; %bb.37:
Lloh1040:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.243@PAGE
Lloh1041:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.243@PAGEOFF]
	str	x8, [sp, #224]                  ; 8-byte Folded Spill
	ldr	w8, [sp, #216]                  ; 4-byte Folded Reload
	cmp	w8, #1
	b.lt	LBB27_61
; %bb.38:
	mov	x28, #0                         ; =0x0
Lloh1042:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh1043:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
	str	x8, [sp, #232]                  ; 8-byte Folded Spill
Lloh1044:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1045:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
	add	x8, sp, #848
	add	x24, x8, #16
Lloh1046:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.340@PAGE
Lloh1047:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	stp	x8, x9, [sp, #152]              ; 16-byte Folded Spill
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
LBB27_39:                               ; =>This Inner Loop Header: Depth=1
Lloh1048:
	adrp	x8, l__unnamed_cfstring_.329@PAGE
Lloh1049:
	add	x8, x8, l__unnamed_cfstring_.329@PAGEOFF
	str	x8, [sp, #512]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp856:
	ldr	x1, [sp, #232]                  ; 8-byte Folded Reload
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
Ltmp857:
; %bb.40:                               ;   in Loop: Header=BB27_39 Depth=1
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
	str	x8, [sp, #584]
Lloh1050:
	adrp	x8, l__unnamed_cfstring_.343@PAGE
Lloh1051:
	add	x8, x8, l__unnamed_cfstring_.343@PAGEOFF
	str	x8, [sp, #520]
	add	x2, x28, #1
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp858:
	ldr	x1, [sp, #232]                  ; 8-byte Folded Reload
	str	x2, [sp, #200]                  ; 8-byte Folded Spill
                                        ; kill: def $w2 killed $w2 killed $x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]                  ; 8-byte Folded Spill
Ltmp859:
; %bb.41:                               ;   in Loop: Header=BB27_39 Depth=1
	ldr	x8, [sp, #208]                  ; 8-byte Folded Reload
	str	x8, [sp, #592]
Lloh1052:
	adrp	x8, l__unnamed_cfstring_.332@PAGE
Lloh1053:
	add	x8, x8, l__unnamed_cfstring_.332@PAGEOFF
	str	x8, [sp, #528]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldur	d0, [x24, #-16]
Ltmp860:
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp861:
; %bb.42:                               ;   in Loop: Header=BB27_39 Depth=1
	mov	x19, x0
	str	x0, [sp, #600]
Lloh1054:
	adrp	x8, l__unnamed_cfstring_.335@PAGE
Lloh1055:
	add	x8, x8, l__unnamed_cfstring_.335@PAGEOFF
	str	x8, [sp, #536]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldur	d0, [x24, #-8]
Ltmp862:
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp863:
; %bb.43:                               ;   in Loop: Header=BB27_39 Depth=1
	mov	x22, x0
	str	x0, [sp, #608]
Lloh1056:
	adrp	x8, l__unnamed_cfstring_.338@PAGE
Lloh1057:
	add	x8, x8, l__unnamed_cfstring_.338@PAGEOFF
	str	x8, [sp, #544]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [x24, #16]
Ltmp864:
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp865:
; %bb.44:                               ;   in Loop: Header=BB27_39 Depth=1
	mov	x26, x0
	str	x0, [sp, #616]
Lloh1058:
	adrp	x8, l__unnamed_cfstring_.346@PAGE
Lloh1059:
	add	x8, x8, l__unnamed_cfstring_.346@PAGEOFF
	str	x8, [sp, #552]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	w2, [x24]
Ltmp866:
	ldr	x1, [sp, #232]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp867:
; %bb.45:                               ;   in Loop: Header=BB27_39 Depth=1
	mov	x27, x0
	str	x0, [sp, #624]
Lloh1060:
	adrp	x8, l__unnamed_cfstring_.349@PAGE
Lloh1061:
	add	x8, x8, l__unnamed_cfstring_.349@PAGEOFF
	str	x8, [sp, #560]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [x24, #8]
Ltmp868:
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp869:
; %bb.46:                               ;   in Loop: Header=BB27_39 Depth=1
	mov	x25, x0
	str	x0, [sp, #632]
Lloh1062:
	adrp	x8, l__unnamed_cfstring_.106@PAGE
Lloh1063:
	add	x8, x8, l__unnamed_cfstring_.106@PAGEOFF
	str	x8, [sp, #568]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	add	x8, sp, #784
	add	x8, x8, x28, lsl #2
	ldr	w8, [x8]
	cmp	w8, #0
	cset	w2, ne
Ltmp870:
	ldr	x1, [sp, #232]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp871:
; %bb.47:                               ;   in Loop: Header=BB27_39 Depth=1
	mov	x23, x0
	str	x0, [sp, #640]
Lloh1064:
	adrp	x8, l__unnamed_cfstring_.352@PAGE
Lloh1065:
	add	x8, x8, l__unnamed_cfstring_.352@PAGEOFF
	str	x8, [sp, #576]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	add	x8, sp, #720
	add	x8, x8, x28, lsl #2
	ldr	w8, [x8]
	cmp	w8, #0
	cset	w2, ne
Ltmp872:
	ldr	x1, [sp, #232]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp873:
; %bb.48:                               ;   in Loop: Header=BB27_39 Depth=1
	mov	x28, x0
	str	x0, [sp, #648]
Lloh1066:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1067:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Ltmp874:
	add	x2, sp, #584
	add	x3, sp, #512
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	mov	w4, #9                          ; =0x9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp875:
; %bb.49:                               ;   in Loop: Header=BB27_39 Depth=1
Ltmp876:
	mov	x20, x0
	ldr	x0, [sp, #192]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
Ltmp877:
; %bb.50:                               ;   in Loop: Header=BB27_39 Depth=1
Ltmp879:
	mov	x0, x20
	bl	_objc_release
Ltmp880:
; %bb.51:                               ;   in Loop: Header=BB27_39 Depth=1
Ltmp881:
	mov	x0, x28
	bl	_objc_release
Ltmp882:
; %bb.52:                               ;   in Loop: Header=BB27_39 Depth=1
Ltmp883:
	mov	x0, x23
	bl	_objc_release
Ltmp884:
; %bb.53:                               ;   in Loop: Header=BB27_39 Depth=1
Ltmp885:
	mov	x0, x25
	bl	_objc_release
Ltmp886:
; %bb.54:                               ;   in Loop: Header=BB27_39 Depth=1
Ltmp887:
	mov	x0, x27
	bl	_objc_release
Ltmp888:
; %bb.55:                               ;   in Loop: Header=BB27_39 Depth=1
Ltmp889:
	mov	x0, x26
	bl	_objc_release
Ltmp890:
; %bb.56:                               ;   in Loop: Header=BB27_39 Depth=1
Ltmp891:
	mov	x0, x22
	bl	_objc_release
Ltmp892:
; %bb.57:                               ;   in Loop: Header=BB27_39 Depth=1
Ltmp893:
	mov	x0, x19
	bl	_objc_release
Ltmp894:
; %bb.58:                               ;   in Loop: Header=BB27_39 Depth=1
Ltmp895:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp896:
; %bb.59:                               ;   in Loop: Header=BB27_39 Depth=1
Ltmp897:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp898:
; %bb.60:                               ;   in Loop: Header=BB27_39 Depth=1
	add	x24, x24, #40
	ldr	x9, [sp, #200]                  ; 8-byte Folded Reload
	mov	x28, x9
	ldr	x8, [sp, #168]                  ; 8-byte Folded Reload
	cmp	x8, x9
	b.ne	LBB27_39
LBB27_61:
Lloh1068:
	adrp	x8, l__unnamed_cfstring_.189@PAGE
Lloh1069:
	add	x8, x8, l__unnamed_cfstring_.189@PAGEOFF
Lloh1070:
	adrp	x9, l__unnamed_cfstring_.355@PAGE
Lloh1071:
	add	x9, x9, l__unnamed_cfstring_.355@PAGEOFF
	ldr	w10, [sp, #144]                 ; 4-byte Folded Reload
	cmp	w10, #1
	csel	x8, x9, x8, eq
Lloh1072:
	adrp	x9, l__unnamed_cfstring_.86@PAGE
Lloh1073:
	add	x9, x9, l__unnamed_cfstring_.86@PAGEOFF
	cmp	w10, #2
	csel	x0, x9, x8, eq
	str	x0, [sp, #232]                  ; 8-byte Folded Spill
	bl	_objc_retain
Lloh1074:
	adrp	x8, l__unnamed_cfstring_.288@PAGE
Lloh1075:
	add	x8, x8, l__unnamed_cfstring_.288@PAGEOFF
	str	x8, [sp, #448]
	adrp	x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp899:
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	mov.16b	v0, v10
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp900:
; %bb.62:
	mov	x19, x0
	str	x0, [sp, #480]
Lloh1076:
	adrp	x8, l__unnamed_cfstring_.95@PAGE
Lloh1077:
	add	x8, x8, l__unnamed_cfstring_.95@PAGEOFF
	str	x8, [sp, #456]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1078:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh1079:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Ltmp901:
	mov	x1, x27
	ldr	w2, [sp, #136]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp902:
; %bb.63:
	mov	x20, x0
	str	x0, [sp, #488]
Lloh1080:
	adrp	x8, l__unnamed_cfstring_.106@PAGE
Lloh1081:
	add	x8, x8, l__unnamed_cfstring_.106@PAGEOFF
	str	x8, [sp, #464]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp903:
	mov	x1, x27
	ldr	w2, [sp, #132]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp904:
; %bb.64:
	mov	x21, x0
Lloh1082:
	adrp	x8, l__unnamed_cfstring_.103@PAGE
Lloh1083:
	add	x8, x8, l__unnamed_cfstring_.103@PAGEOFF
	str	x8, [sp, #472]
	ldr	x8, [sp, #192]                  ; 8-byte Folded Reload
	stp	x0, x8, [sp, #496]
Lloh1084:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1085:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1086:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1087:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp905:
	add	x2, sp, #480
	add	x3, sp, #448
	str	x1, [sp, #200]                  ; 8-byte Folded Spill
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]                  ; 8-byte Folded Spill
Ltmp906:
; %bb.65:
Ltmp908:
	mov	x0, x21
	bl	_objc_release
Ltmp909:
; %bb.66:
Ltmp910:
	mov	x0, x20
	bl	_objc_release
Ltmp911:
; %bb.67:
Ltmp912:
	mov	x0, x19
	bl	_objc_release
Ltmp913:
; %bb.68:
Lloh1088:
	adrp	x8, l__unnamed_cfstring_.39@PAGE
Lloh1089:
	add	x8, x8, l__unnamed_cfstring_.39@PAGEOFF
Lloh1090:
	adrp	x9, l__unnamed_cfstring_.36@PAGE
Lloh1091:
	add	x9, x9, l__unnamed_cfstring_.36@PAGEOFF
	ldr	w10, [sp, #128]                 ; 4-byte Folded Reload
	cmp	w10, #1
	csel	x0, x9, x8, eq
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
	bl	_objc_retain
Lloh1092:
	adrp	x8, _gRingLayers@PAGE
Lloh1093:
	ldr	x0, [x8, _gRingLayers@PAGEOFF]
	cbz	x0, LBB27_71
; %bb.69:
Lloh1094:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.357@PAGE
Lloh1095:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.357@PAGEOFF]
Ltmp914:
	bl	_objc_msgSend
Ltmp915:
; %bb.70:
	mov	x21, x0
	b	LBB27_72
LBB27_71:
	mov	x21, #0                         ; =0x0
LBB27_72:
Lloh1096:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.358@PAGE
Lloh1097:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.358@PAGEOFF]
Lloh1098:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.360@PAGE
Lloh1099:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.360@PAGEOFF]
Ltmp917:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp918:
; %bb.73:
	mov	x24, x0
Lloh1100:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.362@PAGE
Lloh1101:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.362@PAGEOFF]
Ltmp919:
Lloh1102:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh1103:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh1104:
	adrp	x3, l__unnamed_cfstring_.57@PAGE
Lloh1105:
	add	x3, x3, l__unnamed_cfstring_.57@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
Ltmp920:
; %bb.74:
Ltmp921:
Lloh1106:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh1107:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
Lloh1108:
	adrp	x3, l__unnamed_cfstring_.162@PAGE
Lloh1109:
	add	x3, x3, l__unnamed_cfstring_.162@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	bl	_objc_msgSend
Ltmp922:
; %bb.75:
Ltmp923:
Lloh1110:
	adrp	x2, l__unnamed_cfstring_.168@PAGE
Lloh1111:
	add	x2, x2, l__unnamed_cfstring_.168@PAGEOFF
Lloh1112:
	adrp	x3, l__unnamed_cfstring_.165@PAGE
Lloh1113:
	add	x3, x3, l__unnamed_cfstring_.165@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	bl	_objc_msgSend
Ltmp924:
; %bb.76:
Ltmp925:
Lloh1114:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh1115:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh1116:
	adrp	x3, l__unnamed_cfstring_.171@PAGE
Lloh1117:
	add	x3, x3, l__unnamed_cfstring_.171@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	bl	_objc_msgSend
Ltmp926:
; %bb.77:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1118:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1119:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1120:
	ldr	w8, [x8]
	cmp	w8, #0
Lloh1121:
	adrp	x8, _g_inj_ready@GOTPAGE
Lloh1122:
	ldr	x8, [x8, _g_inj_ready@GOTPAGEOFF]
Lloh1123:
	ldr	w8, [x8]
	ccmp	w8, #0, #4, ne
	cset	w2, ne
Ltmp927:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp928:
; %bb.78:
Ltmp929:
	mov	x19, x0
Lloh1124:
	adrp	x3, l__unnamed_cfstring_.174@PAGE
Lloh1125:
	add	x3, x3, l__unnamed_cfstring_.174@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp930:
; %bb.79:
Ltmp931:
	mov	x0, x19
	bl	_objc_release
Ltmp932:
; %bb.80:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1126:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh1127:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.92@PAGEOFF]
Ltmp933:
	ldr	w8, [sp, #124]                  ; 4-byte Folded Reload
	and	w2, w8, #0x1
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp934:
; %bb.81:
Ltmp935:
	mov	x19, x0
Lloh1128:
	adrp	x3, l__unnamed_cfstring_.177@PAGE
Lloh1129:
	add	x3, x3, l__unnamed_cfstring_.177@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp936:
; %bb.82:
Ltmp937:
	mov	x0, x19
	bl	_objc_release
Ltmp938:
; %bb.83:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp939:
	ldr	w8, [sp, #120]                  ; 4-byte Folded Reload
	and	w2, w8, #0x1
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp940:
; %bb.84:
Ltmp941:
	mov	x19, x0
Lloh1130:
	adrp	x3, l__unnamed_cfstring_.180@PAGE
Lloh1131:
	add	x3, x3, l__unnamed_cfstring_.180@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp942:
; %bb.85:
Ltmp943:
	mov	x0, x19
	bl	_objc_release
Ltmp944:
; %bb.86:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp945:
	ldr	w8, [sp, #116]                  ; 4-byte Folded Reload
	and	w2, w8, #0x1
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp946:
; %bb.87:
Ltmp947:
	mov	x19, x0
Lloh1132:
	adrp	x3, l__unnamed_cfstring_.183@PAGE
Lloh1133:
	add	x3, x3, l__unnamed_cfstring_.183@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp948:
; %bb.88:
Ltmp949:
	mov	x0, x19
	bl	_objc_release
Ltmp950:
; %bb.89:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp951:
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp952:
; %bb.90:
Ltmp953:
	mov	x19, x0
Lloh1134:
	adrp	x3, l__unnamed_cfstring_.195@PAGE
Lloh1135:
	add	x3, x3, l__unnamed_cfstring_.195@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp954:
; %bb.91:
Ltmp955:
	mov	x0, x19
	bl	_objc_release
Ltmp956:
; %bb.92:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp957:
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp958:
; %bb.93:
Ltmp959:
	mov	x19, x0
Lloh1136:
	adrp	x3, l__unnamed_cfstring_.199@PAGE
Lloh1137:
	add	x3, x3, l__unnamed_cfstring_.199@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp960:
; %bb.94:
Ltmp961:
	mov	x0, x19
	bl	_objc_release
Ltmp962:
; %bb.95:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp963:
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	mov.16b	v0, v15
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp964:
; %bb.96:
Ltmp965:
	mov	x19, x0
Lloh1138:
	adrp	x3, l__unnamed_cfstring_.204@PAGE
Lloh1139:
	add	x3, x3, l__unnamed_cfstring_.204@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp966:
; %bb.97:
Ltmp967:
	mov	x0, x19
	bl	_objc_release
Ltmp968:
; %bb.98:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp969:
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	mov.16b	v0, v13
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp970:
; %bb.99:
Ltmp971:
	mov	x19, x0
Lloh1140:
	adrp	x3, l__unnamed_cfstring_.209@PAGE
Lloh1141:
	add	x3, x3, l__unnamed_cfstring_.209@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp972:
; %bb.100:
Ltmp973:
	mov	x0, x19
	bl	_objc_release
Ltmp974:
; %bb.101:
Ltmp975:
Lloh1142:
	adrp	x3, l__unnamed_cfstring_.186@PAGE
Lloh1143:
	add	x3, x3, l__unnamed_cfstring_.186@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	ldr	x2, [sp, #232]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp976:
; %bb.102:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	w8, [sp, #144]                  ; 4-byte Folded Reload
	cmp	w8, #0
	cset	w2, ne
Ltmp977:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp978:
; %bb.103:
Ltmp979:
	mov	x19, x0
Lloh1144:
	adrp	x25, l__unnamed_cfstring_.192@PAGE
Lloh1145:
	add	x25, x25, l__unnamed_cfstring_.192@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	mov	x3, x25
	bl	_objc_msgSend
Ltmp980:
; %bb.104:
Ltmp981:
	mov	x0, x19
	bl	_objc_release
Ltmp982:
; %bb.105:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp983:
	ldr	w8, [sp, #148]                  ; 4-byte Folded Reload
	and	w2, w8, #0x1
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp984:
; %bb.106:
Ltmp985:
	mov	x19, x0
Lloh1146:
	adrp	x3, l__unnamed_cfstring_.86@PAGE
Lloh1147:
	add	x3, x3, l__unnamed_cfstring_.86@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp986:
; %bb.107:
Ltmp987:
	mov	x0, x19
	bl	_objc_release
Ltmp988:
; %bb.108:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp989:
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	mov.16b	v0, v14
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp990:
; %bb.109:
Ltmp991:
	mov	x19, x0
Lloh1148:
	adrp	x3, l__unnamed_cfstring_.212@PAGE
Lloh1149:
	add	x3, x3, l__unnamed_cfstring_.212@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp992:
; %bb.110:
Ltmp993:
	mov	x0, x19
	bl	_objc_release
Ltmp994:
; %bb.111:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp995:
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	mov.16b	v0, v12
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp996:
; %bb.112:
Ltmp997:
	mov	x19, x0
Lloh1150:
	adrp	x3, l__unnamed_cfstring_.217@PAGE
Lloh1151:
	add	x3, x3, l__unnamed_cfstring_.217@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp998:
; %bb.113:
Ltmp999:
	mov	x0, x19
	bl	_objc_release
Ltmp1000:
; %bb.114:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	fcvtzs	x2, d11
Lloh1152:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.114@PAGE
Lloh1153:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.114@PAGEOFF]
Ltmp1001:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1002:
; %bb.115:
Ltmp1003:
	mov	x19, x0
Lloh1154:
	adrp	x3, l__unnamed_cfstring_.220@PAGE
Lloh1155:
	add	x3, x3, l__unnamed_cfstring_.220@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1004:
; %bb.116:
Ltmp1005:
	mov	x0, x19
	bl	_objc_release
Ltmp1006:
; %bb.117:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [sp, #104]                  ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1007:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1008:
; %bb.118:
Ltmp1009:
	mov	x19, x0
Lloh1156:
	adrp	x3, l__unnamed_cfstring_.223@PAGE
Lloh1157:
	add	x3, x3, l__unnamed_cfstring_.223@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1010:
; %bb.119:
Ltmp1011:
	mov	x0, x19
	bl	_objc_release
Ltmp1012:
; %bb.120:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1013:
	mov	x1, x27
	ldr	w2, [sp, #100]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1014:
; %bb.121:
Ltmp1015:
	mov	x19, x0
Lloh1158:
	adrp	x3, l__unnamed_cfstring_.226@PAGE
Lloh1159:
	add	x3, x3, l__unnamed_cfstring_.226@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1016:
; %bb.122:
Ltmp1017:
	mov	x0, x19
	bl	_objc_release
Ltmp1018:
; %bb.123:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	adrp	x8, _gWindowShown@PAGE
	ldrb	w2, [x8, _gWindowShown@PAGEOFF]
Ltmp1019:
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1020:
; %bb.124:
Ltmp1021:
	mov	x19, x0
Lloh1160:
	adrp	x3, l__unnamed_cfstring_.229@PAGE
Lloh1161:
	add	x3, x3, l__unnamed_cfstring_.229@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1022:
; %bb.125:
Ltmp1023:
	mov	x0, x19
	bl	_objc_release
Ltmp1024:
; %bb.126:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1162:
	adrp	x8, _gWin@PAGE
Lloh1163:
	ldr	x8, [x8, _gWin@PAGEOFF]
	cmp	x8, #0
	cset	w2, ne
Ltmp1025:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1026:
; %bb.127:
Ltmp1027:
	mov	x19, x0
Lloh1164:
	adrp	x3, l__unnamed_cfstring_.232@PAGE
Lloh1165:
	add	x3, x3, l__unnamed_cfstring_.232@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1028:
; %bb.128:
Ltmp1029:
	mov	x0, x19
	bl	_objc_release
Ltmp1030:
; %bb.129:
Ltmp1031:
Lloh1166:
	adrp	x2, l__unnamed_cfstring_.238@PAGE
Lloh1167:
	add	x2, x2, l__unnamed_cfstring_.238@PAGEOFF
Lloh1168:
	adrp	x3, l__unnamed_cfstring_.235@PAGE
Lloh1169:
	add	x3, x3, l__unnamed_cfstring_.235@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1032:
; %bb.130:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1170:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh1171:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh1172:
	ldr	d8, [x8]
	fmov	d0, #12.00000000
	fadd	d0, d8, d0
Ltmp1033:
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1034:
; %bb.131:
Ltmp1035:
	mov	x19, x0
Lloh1173:
	adrp	x3, l__unnamed_cfstring_.241@PAGE
Lloh1174:
	add	x3, x3, l__unnamed_cfstring_.241@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1036:
; %bb.132:
Ltmp1037:
	mov	x0, x19
	bl	_objc_release
Ltmp1038:
; %bb.133:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	fmov	d0, #5.00000000
	fadd	d0, d8, d0
Ltmp1039:
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1040:
; %bb.134:
Ltmp1041:
	mov	x19, x0
Lloh1175:
	adrp	x3, l__unnamed_cfstring_.246@PAGE
Lloh1176:
	add	x3, x3, l__unnamed_cfstring_.246@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1042:
; %bb.135:
Ltmp1043:
	mov	x0, x19
	bl	_objc_release
Ltmp1044:
; %bb.136:
Ltmp1045:
Lloh1177:
	adrp	x3, l__unnamed_cfstring_.249@PAGE
Lloh1178:
	add	x3, x3, l__unnamed_cfstring_.249@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	ldr	x2, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1046:
; %bb.137:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1047:
	mov	x1, x27
	ldr	w2, [sp, #140]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1048:
; %bb.138:
Ltmp1049:
	mov	x19, x0
Lloh1179:
	adrp	x3, l__unnamed_cfstring_.252@PAGE
Lloh1180:
	add	x3, x3, l__unnamed_cfstring_.252@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1050:
; %bb.139:
Ltmp1051:
	mov	x0, x19
	bl	_objc_release
Ltmp1052:
; %bb.140:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1053:
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1054:
; %bb.141:
Ltmp1055:
	mov	x19, x0
Lloh1181:
	adrp	x3, l__unnamed_cfstring_.255@PAGE
Lloh1182:
	add	x3, x3, l__unnamed_cfstring_.255@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1056:
; %bb.142:
Ltmp1057:
	mov	x0, x19
	bl	_objc_release
Ltmp1058:
; %bb.143:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1059:
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1060:
; %bb.144:
Ltmp1061:
	mov	x19, x0
Lloh1183:
	adrp	x3, l__unnamed_cfstring_.258@PAGE
Lloh1184:
	add	x3, x3, l__unnamed_cfstring_.258@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1062:
; %bb.145:
Ltmp1063:
	mov	x0, x19
	bl	_objc_release
Ltmp1064:
; %bb.146:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1065:
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1066:
; %bb.147:
Ltmp1067:
	mov	x19, x0
Lloh1185:
	adrp	x3, l__unnamed_cfstring_.261@PAGE
Lloh1186:
	add	x3, x3, l__unnamed_cfstring_.261@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1068:
; %bb.148:
Ltmp1069:
	mov	x0, x19
	bl	_objc_release
Ltmp1070:
; %bb.149:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1071:
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1072:
; %bb.150:
Ltmp1073:
	mov	x19, x0
Lloh1187:
	adrp	x3, l__unnamed_cfstring_.264@PAGE
Lloh1188:
	add	x3, x3, l__unnamed_cfstring_.264@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1074:
; %bb.151:
Ltmp1075:
	mov	x0, x19
	bl	_objc_release
Ltmp1076:
; %bb.152:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	w8, [sp, #60]                   ; 4-byte Folded Reload
	cmp	w8, #0
	cset	w2, ne
Ltmp1077:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1078:
; %bb.153:
Ltmp1079:
	mov	x19, x0
Lloh1189:
	adrp	x3, l__unnamed_cfstring_.267@PAGE
Lloh1190:
	add	x3, x3, l__unnamed_cfstring_.267@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1080:
; %bb.154:
Ltmp1081:
	mov	x0, x19
	bl	_objc_release
Ltmp1082:
; %bb.155:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [sp, #48]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1083:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1084:
; %bb.156:
Ltmp1085:
	mov	x19, x0
Lloh1191:
	adrp	x3, l__unnamed_cfstring_.270@PAGE
Lloh1192:
	add	x3, x3, l__unnamed_cfstring_.270@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1086:
; %bb.157:
Ltmp1087:
	mov	x0, x19
	bl	_objc_release
Ltmp1088:
; %bb.158:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [sp, #40]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1089:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1090:
; %bb.159:
Ltmp1091:
	mov	x19, x0
Lloh1193:
	adrp	x3, l__unnamed_cfstring_.273@PAGE
Lloh1194:
	add	x3, x3, l__unnamed_cfstring_.273@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1092:
; %bb.160:
Ltmp1093:
	mov	x0, x19
	bl	_objc_release
Ltmp1094:
; %bb.161:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [sp, #32]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1095:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1096:
; %bb.162:
Ltmp1097:
	mov	x19, x0
Lloh1195:
	adrp	x3, l__unnamed_cfstring_.276@PAGE
Lloh1196:
	add	x3, x3, l__unnamed_cfstring_.276@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1098:
; %bb.163:
Ltmp1099:
	mov	x0, x19
	bl	_objc_release
Ltmp1100:
; %bb.164:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [sp, #24]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1101:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1102:
; %bb.165:
Ltmp1103:
	mov	x19, x0
Lloh1197:
	adrp	x3, l__unnamed_cfstring_.279@PAGE
Lloh1198:
	add	x3, x3, l__unnamed_cfstring_.279@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1104:
; %bb.166:
Ltmp1105:
	mov	x0, x19
	bl	_objc_release
Ltmp1106:
; %bb.167:
Ltmp1107:
Lloh1199:
	adrp	x3, l__unnamed_cfstring_.69@PAGE
Lloh1200:
	add	x3, x3, l__unnamed_cfstring_.69@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	ldr	x2, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1108:
; %bb.168:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1109:
	mov	x1, x27
	ldr	x2, [sp, #176]                  ; 8-byte Folded Reload
                                        ; kill: def $w2 killed $w2 killed $x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1110:
; %bb.169:
Ltmp1111:
	mov	x19, x0
Lloh1201:
	adrp	x3, l__unnamed_cfstring_.282@PAGE
Lloh1202:
	add	x3, x3, l__unnamed_cfstring_.282@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1112:
; %bb.170:
Ltmp1113:
	mov	x0, x19
	bl	_objc_release
Ltmp1114:
; %bb.171:
Ltmp1115:
Lloh1203:
	adrp	x3, l__unnamed_cfstring_.285@PAGE
Lloh1204:
	add	x3, x3, l__unnamed_cfstring_.285@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	ldr	x2, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1116:
; %bb.172:
Ltmp1117:
Lloh1205:
	adrp	x3, l__unnamed_cfstring_.295@PAGE
Lloh1206:
	add	x3, x3, l__unnamed_cfstring_.295@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	ldr	x2, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1118:
; %bb.173:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1119:
	ldr	w8, [sp, #20]                   ; 4-byte Folded Reload
	and	w2, w8, #0x1
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1120:
; %bb.174:
Ltmp1121:
	mov	x19, x0
Lloh1207:
	adrp	x3, l__unnamed_cfstring_.298@PAGE
Lloh1208:
	add	x3, x3, l__unnamed_cfstring_.298@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1122:
; %bb.175:
Ltmp1123:
	mov	x0, x19
	bl	_objc_release
Ltmp1124:
; %bb.176:
Lloh1209:
	adrp	x8, _gLastError@PAGE
Lloh1210:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh1211:
	adrp	x9, l__unnamed_cfstring_.365@PAGE
Lloh1212:
	add	x9, x9, l__unnamed_cfstring_.365@PAGEOFF
	cmp	x8, #0
	csel	x2, x9, x8, eq
Ltmp1125:
Lloh1213:
	adrp	x3, l__unnamed_cfstring_.301@PAGE
Lloh1214:
	add	x3, x3, l__unnamed_cfstring_.301@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1126:
; %bb.177:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1215:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.367@PAGE
Lloh1216:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.367@PAGEOFF]
Ltmp1127:
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1128:
; %bb.178:
Ltmp1129:
	mov	x19, x0
Lloh1217:
	adrp	x3, l__unnamed_cfstring_.304@PAGE
Lloh1218:
	add	x3, x3, l__unnamed_cfstring_.304@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1130:
; %bb.179:
Ltmp1131:
	mov	x0, x19
	bl	_objc_release
Ltmp1132:
; %bb.180:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	adrp	x8, _gRingBroken@PAGE
	ldrb	w2, [x8, _gRingBroken@PAGEOFF]
Ltmp1133:
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1134:
; %bb.181:
Ltmp1135:
	mov	x19, x0
Lloh1219:
	adrp	x3, l__unnamed_cfstring_.307@PAGE
Lloh1220:
	add	x3, x3, l__unnamed_cfstring_.307@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1136:
; %bb.182:
Ltmp1137:
	mov	x0, x19
	bl	_objc_release
Ltmp1138:
; %bb.183:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	adrp	x8, _gTimerStarted@PAGE
	ldrb	w2, [x8, _gTimerStarted@PAGEOFF]
Ltmp1139:
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1140:
; %bb.184:
Ltmp1141:
	mov	x19, x0
Lloh1221:
	adrp	x3, l__unnamed_cfstring_.310@PAGE
Lloh1222:
	add	x3, x3, l__unnamed_cfstring_.310@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1142:
; %bb.185:
Ltmp1143:
	mov	x0, x19
	bl	_objc_release
Ltmp1144:
; %bb.186:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	adrp	x8, _gScriptOwned@PAGE
	ldrb	w2, [x8, _gScriptOwned@PAGEOFF]
Ltmp1145:
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1146:
; %bb.187:
Ltmp1147:
	mov	x19, x0
Lloh1223:
	adrp	x3, l__unnamed_cfstring_.370@PAGE
Lloh1224:
	add	x3, x3, l__unnamed_cfstring_.370@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1148:
; %bb.188:
Ltmp1149:
	mov	x0, x19
	bl	_objc_release
Ltmp1150:
; %bb.189:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	adrp	x8, _gPrimitiveRecording@PAGE
	ldrb	w2, [x8, _gPrimitiveRecording@PAGEOFF]
Ltmp1151:
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1152:
; %bb.190:
Ltmp1153:
	mov	x19, x0
Lloh1225:
	adrp	x3, l__unnamed_cfstring_.373@PAGE
Lloh1226:
	add	x3, x3, l__unnamed_cfstring_.373@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1154:
; %bb.191:
Ltmp1155:
	mov	x0, x19
	bl	_objc_release
Ltmp1156:
; %bb.192:
Ltmp1157:
Lloh1227:
	adrp	x2, l__unnamed_cfstring_.376@PAGE
Lloh1228:
	add	x2, x2, l__unnamed_cfstring_.376@PAGEOFF
Lloh1229:
	adrp	x3, l__unnamed_cfstring_.379@PAGE
Lloh1230:
	add	x3, x3, l__unnamed_cfstring_.379@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1158:
; %bb.193:
Lloh1231:
	adrp	x8, l__unnamed_cfstring_.382@PAGE
Lloh1232:
	add	x8, x8, l__unnamed_cfstring_.382@PAGEOFF
	str	x8, [sp, #320]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1233:
	adrp	x8, _gDetectRawDevice@PAGE
Lloh1234:
	ldr	w2, [x8, _gDetectRawDevice@PAGEOFF]
Ltmp1159:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1160:
; %bb.194:
	mov	x22, x0
	str	x0, [sp, #384]
Lloh1235:
	adrp	x8, l__unnamed_cfstring_.385@PAGE
Lloh1236:
	add	x8, x8, l__unnamed_cfstring_.385@PAGEOFF
	str	x8, [sp, #328]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1237:
	adrp	x8, _gDetectRawUI@PAGE
Lloh1238:
	ldr	w2, [x8, _gDetectRawUI@PAGEOFF]
Ltmp1161:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1162:
; %bb.195:
	mov	x19, x0
	str	x0, [sp, #392]
Lloh1239:
	adrp	x8, l__unnamed_cfstring_.388@PAGE
Lloh1240:
	add	x8, x8, l__unnamed_cfstring_.388@PAGEOFF
	str	x8, [sp, #336]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1241:
	adrp	x8, _gDetectRawScene@PAGE
Lloh1242:
	ldr	w2, [x8, _gDetectRawScene@PAGEOFF]
Ltmp1163:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1164:
; %bb.196:
	mov	x21, x0
	str	x0, [sp, #400]
	str	x25, [sp, #344]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1243:
	adrp	x8, _gDetectRawActive@PAGE
Lloh1244:
	ldr	w2, [x8, _gDetectRawActive@PAGEOFF]
Ltmp1165:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1166:
; %bb.197:
	mov	x23, x0
	str	x0, [sp, #408]
Lloh1245:
	adrp	x8, l__unnamed_cfstring_.391@PAGE
Lloh1246:
	add	x8, x8, l__unnamed_cfstring_.391@PAGEOFF
	str	x8, [sp, #352]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1247:
	adrp	x8, _gDetectRawFBS@PAGE
Lloh1248:
	ldr	w2, [x8, _gDetectRawFBS@PAGEOFF]
Ltmp1167:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1168:
; %bb.198:
	mov	x25, x0
	str	x0, [sp, #416]
Lloh1249:
	adrp	x8, l__unnamed_cfstring_.252@PAGE
Lloh1250:
	add	x8, x8, l__unnamed_cfstring_.252@PAGEOFF
	str	x8, [sp, #360]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1251:
	adrp	x8, _gDetectedRotation@PAGE
Lloh1252:
	ldr	w2, [x8, _gDetectedRotation@PAGEOFF]
Ltmp1169:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1170:
; %bb.199:
	mov	x28, x0
Lloh1253:
	adrp	x8, l__unnamed_cfstring_.316@PAGE
Lloh1254:
	add	x8, x8, l__unnamed_cfstring_.316@PAGEOFF
Lloh1255:
	adrp	x9, _gRotationSource@PAGE
Lloh1256:
	ldr	x9, [x9, _gRotationSource@PAGEOFF]
Lloh1257:
	adrp	x10, l__unnamed_cfstring_.9@PAGE
Lloh1258:
	add	x10, x10, l__unnamed_cfstring_.9@PAGEOFF
	cmp	x9, #0
	csel	x9, x10, x9, eq
	stp	x0, x9, [sp, #424]
Lloh1259:
	adrp	x9, l__unnamed_cfstring_.319@PAGE
Lloh1260:
	add	x9, x9, l__unnamed_cfstring_.319@PAGEOFF
	stp	x8, x9, [sp, #368]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1171:
	mov	x1, x27
	ldr	w2, [sp, #140]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1172:
; %bb.200:
	mov	x27, x0
	str	x0, [sp, #440]
Lloh1261:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1262:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Ltmp1173:
	add	x2, sp, #384
	add	x3, sp, #320
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	mov	w4, #8                          ; =0x8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1174:
; %bb.201:
Ltmp1175:
	mov	x26, x0
Lloh1263:
	adrp	x3, l__unnamed_cfstring_.313@PAGE
Lloh1264:
	add	x3, x3, l__unnamed_cfstring_.313@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x26
	bl	_objc_msgSend
Ltmp1176:
; %bb.202:
Ltmp1191:
	mov	x0, x26
	bl	_objc_release
Ltmp1192:
; %bb.203:
Ltmp1193:
	mov	x0, x27
	bl	_objc_release
Ltmp1194:
; %bb.204:
Ltmp1195:
	mov	x0, x28
	bl	_objc_release
Ltmp1196:
; %bb.205:
Ltmp1197:
	mov	x0, x25
	bl	_objc_release
Ltmp1198:
; %bb.206:
Ltmp1199:
	mov	x0, x23
	bl	_objc_release
Ltmp1200:
; %bb.207:
Ltmp1201:
	mov	x0, x21
	bl	_objc_release
Ltmp1202:
; %bb.208:
Ltmp1203:
	mov	x0, x19
	bl	_objc_release
Ltmp1204:
; %bb.209:
Ltmp1205:
	mov	x0, x22
	bl	_objc_release
Ltmp1206:
; %bb.210:
Ltmp1207:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1208:
; %bb.211:
Ltmp1209:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1210:
; %bb.212:
Ltmp1211:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1212:
; %bb.213:
Ltmp1213:
	ldr	x0, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1214:
; %bb.214:
Ltmp1215:
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1216:
LBB27_215:
	ldur	x8, [x29, #-160]
Lloh1265:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1266:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1267:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB27_217
; %bb.216:
	mov	x0, x24
	add	sp, sp, #3776
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #32]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #16]             ; 16-byte Folded Reload
	ldp	d15, d14, [sp], #160            ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1947
	brk	#0xc471
Ltmp1947:
	b	_objc_autoreleaseReturnValue
LBB27_217:
	bl	___stack_chk_fail
LBB27_218:
Ltmp916:
	b	LBB27_227
LBB27_219:
Ltmp855:
	b	LBB27_227
LBB27_220:
Ltmp829:
	b	LBB27_227
LBB27_221:
Ltmp826:
	b	LBB27_227
LBB27_222:
Ltmp823:
	b	LBB27_227
LBB27_223:
Ltmp818:
	mov	x19, x0
	cbnz	w1, LBB27_230
	b	LBB27_240
LBB27_224:
Ltmp907:
	b	LBB27_227
LBB27_225:
Ltmp1177:
	b	LBB27_229
LBB27_226:
Ltmp842:
LBB27_227:
	mov	x19, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
	b	LBB27_230
LBB27_228:
Ltmp878:
LBB27_229:
	mov	x19, x0
LBB27_230:
	cmp	w1, #1
	b.ne	LBB27_240
; %bb.231:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1268:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh1269:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh1270:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1271:
	ldr	x9, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1272:
	adrp	x10, l__unnamed_cfstring_.162@PAGE
Lloh1273:
	add	x10, x10, l__unnamed_cfstring_.162@PAGEOFF
	stp	x8, x10, [sp, #240]
Lloh1274:
	adrp	x8, l__unnamed_cfstring_@PAGE
Lloh1275:
	add	x8, x8, l__unnamed_cfstring_@PAGEOFF
Lloh1276:
	adrp	x10, l__unnamed_cfstring_.171@PAGE
Lloh1277:
	add	x10, x10, l__unnamed_cfstring_.171@PAGEOFF
	stp	x9, x8, [sp, #280]
Lloh1278:
	adrp	x8, ___kCFBooleanTrue@GOTPAGE
Lloh1279:
	ldr	x8, [x8, ___kCFBooleanTrue@GOTPAGEOFF]
	str	x8, [sp, #296]
Lloh1280:
	adrp	x8, l__unnamed_cfstring_.60@PAGE
Lloh1281:
	add	x8, x8, l__unnamed_cfstring_.60@PAGEOFF
	stp	x10, x8, [sp, #256]
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1282:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1283:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1178:
	str	x19, [sp]
Lloh1284:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh1285:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1179:
; %bb.232:
	mov	x20, x0
	str	x0, [sp, #304]
Lloh1286:
	adrp	x8, l__unnamed_cfstring_.301@PAGE
Lloh1287:
	add	x8, x8, l__unnamed_cfstring_.301@PAGEOFF
	str	x8, [sp, #272]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp1180:
	str	x19, [sp]
Lloh1288:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh1289:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1181:
; %bb.233:
	mov	x21, x0
	str	x0, [sp, #312]
Lloh1290:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1291:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1292:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1293:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp1182:
	add	x2, sp, #280
	add	x3, sp, #240
	mov	w4, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1183:
; %bb.234:
Ltmp1185:
	mov	x24, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1186:
; %bb.235:
Ltmp1187:
	mov	x0, x20
	bl	_objc_release
Ltmp1188:
; %bb.236:
Ltmp1189:
	mov	x0, x19
	bl	_objc_release
Ltmp1190:
; %bb.237:
	bl	_objc_end_catch
	b	LBB27_215
LBB27_238:
Ltmp1184:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB27_240
LBB27_239:
Ltmp1217:
	mov	x19, x0
LBB27_240:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh855, Lloh856, Lloh857
	.loh AdrpLdrGotLdr	Lloh861, Lloh862, Lloh863
	.loh AdrpLdrGotLdr	Lloh858, Lloh859, Lloh860
	.loh AdrpLdr	Lloh1000, Lloh1001
	.loh AdrpAdrp	Lloh998, Lloh1000
	.loh AdrpLdr	Lloh998, Lloh999
	.loh AdrpAdd	Lloh996, Lloh997
	.loh AdrpAdd	Lloh994, Lloh995
	.loh AdrpAdd	Lloh992, Lloh993
	.loh AdrpAdd	Lloh990, Lloh991
	.loh AdrpAdd	Lloh988, Lloh989
	.loh AdrpAdd	Lloh986, Lloh987
	.loh AdrpAdd	Lloh984, Lloh985
	.loh AdrpAdd	Lloh982, Lloh983
	.loh AdrpAdd	Lloh980, Lloh981
	.loh AdrpAdd	Lloh978, Lloh979
	.loh AdrpAdd	Lloh976, Lloh977
	.loh AdrpAdd	Lloh974, Lloh975
	.loh AdrpLdrGot	Lloh972, Lloh973
	.loh AdrpAdd	Lloh970, Lloh971
	.loh AdrpAdd	Lloh968, Lloh969
	.loh AdrpAdd	Lloh966, Lloh967
	.loh AdrpAdd	Lloh964, Lloh965
	.loh AdrpAdd	Lloh962, Lloh963
	.loh AdrpAdd	Lloh960, Lloh961
	.loh AdrpAdd	Lloh958, Lloh959
	.loh AdrpAdd	Lloh956, Lloh957
	.loh AdrpAdd	Lloh954, Lloh955
	.loh AdrpAdd	Lloh952, Lloh953
	.loh AdrpAdd	Lloh950, Lloh951
	.loh AdrpAdd	Lloh948, Lloh949
	.loh AdrpAdd	Lloh946, Lloh947
	.loh AdrpAdd	Lloh944, Lloh945
	.loh AdrpLdr	Lloh942, Lloh943
	.loh AdrpLdrGotLdr	Lloh939, Lloh940, Lloh941
	.loh AdrpAdd	Lloh937, Lloh938
	.loh AdrpAdd	Lloh935, Lloh936
	.loh AdrpAdd	Lloh933, Lloh934
	.loh AdrpAdd	Lloh931, Lloh932
	.loh AdrpAdd	Lloh929, Lloh930
	.loh AdrpAdd	Lloh927, Lloh928
	.loh AdrpAdd	Lloh925, Lloh926
	.loh AdrpAdd	Lloh923, Lloh924
	.loh AdrpAdd	Lloh921, Lloh922
	.loh AdrpAdd	Lloh919, Lloh920
	.loh AdrpAdd	Lloh917, Lloh918
	.loh AdrpAdd	Lloh915, Lloh916
	.loh AdrpAdd	Lloh913, Lloh914
	.loh AdrpAdd	Lloh911, Lloh912
	.loh AdrpAdd	Lloh909, Lloh910
	.loh AdrpAdd	Lloh907, Lloh908
	.loh AdrpAdd	Lloh905, Lloh906
	.loh AdrpAdd	Lloh903, Lloh904
	.loh AdrpAdd	Lloh901, Lloh902
	.loh AdrpAdd	Lloh899, Lloh900
	.loh AdrpAdd	Lloh897, Lloh898
	.loh AdrpAdd	Lloh895, Lloh896
	.loh AdrpLdrGot	Lloh893, Lloh894
	.loh AdrpAdd	Lloh891, Lloh892
	.loh AdrpAdd	Lloh889, Lloh890
	.loh AdrpAdd	Lloh887, Lloh888
	.loh AdrpLdrGotLdr	Lloh884, Lloh885, Lloh886
	.loh AdrpAdd	Lloh882, Lloh883
	.loh AdrpLdrGot	Lloh880, Lloh881
	.loh AdrpAdd	Lloh878, Lloh879
	.loh AdrpAdd	Lloh876, Lloh877
	.loh AdrpAdd	Lloh874, Lloh875
	.loh AdrpAdd	Lloh872, Lloh873
	.loh AdrpAdd	Lloh870, Lloh871
	.loh AdrpLdr	Lloh868, Lloh869
	.loh AdrpLdrGot	Lloh866, Lloh867
	.loh AdrpAdd	Lloh864, Lloh865
	.loh AdrpAdd	Lloh1002, Lloh1003
	.loh AdrpAdd	Lloh1004, Lloh1005
	.loh AdrpAdd	Lloh1006, Lloh1007
	.loh AdrpLdr	Lloh1008, Lloh1009
	.loh AdrpAdd	Lloh1010, Lloh1011
	.loh AdrpAdd	Lloh1014, Lloh1015
	.loh AdrpLdr	Lloh1012, Lloh1013
	.loh AdrpLdr	Lloh1018, Lloh1019
	.loh AdrpAdrp	Lloh1016, Lloh1018
	.loh AdrpLdr	Lloh1016, Lloh1017
	.loh AdrpLdr	Lloh1026, Lloh1027
	.loh AdrpLdr	Lloh1024, Lloh1025
	.loh AdrpAdrp	Lloh1022, Lloh1024
	.loh AdrpLdr	Lloh1022, Lloh1023
	.loh AdrpAdrp	Lloh1020, Lloh1022
	.loh AdrpLdr	Lloh1020, Lloh1021
	.loh AdrpAdd	Lloh1028, Lloh1029
	.loh AdrpAdd	Lloh1030, Lloh1031
	.loh AdrpAdd	Lloh1032, Lloh1033
	.loh AdrpAdd	Lloh1034, Lloh1035
	.loh AdrpLdr	Lloh1036, Lloh1037
	.loh AdrpLdr	Lloh1038, Lloh1039
	.loh AdrpLdr	Lloh1040, Lloh1041
	.loh AdrpLdr	Lloh1046, Lloh1047
	.loh AdrpLdr	Lloh1044, Lloh1045
	.loh AdrpLdr	Lloh1042, Lloh1043
	.loh AdrpAdd	Lloh1048, Lloh1049
	.loh AdrpAdd	Lloh1050, Lloh1051
	.loh AdrpAdd	Lloh1052, Lloh1053
	.loh AdrpAdd	Lloh1054, Lloh1055
	.loh AdrpAdd	Lloh1056, Lloh1057
	.loh AdrpAdd	Lloh1058, Lloh1059
	.loh AdrpAdd	Lloh1060, Lloh1061
	.loh AdrpAdd	Lloh1062, Lloh1063
	.loh AdrpAdd	Lloh1064, Lloh1065
	.loh AdrpLdr	Lloh1066, Lloh1067
	.loh AdrpAdd	Lloh1074, Lloh1075
	.loh AdrpAdd	Lloh1072, Lloh1073
	.loh AdrpAdd	Lloh1070, Lloh1071
	.loh AdrpAdd	Lloh1068, Lloh1069
	.loh AdrpLdr	Lloh1078, Lloh1079
	.loh AdrpAdd	Lloh1076, Lloh1077
	.loh AdrpAdd	Lloh1080, Lloh1081
	.loh AdrpLdr	Lloh1086, Lloh1087
	.loh AdrpAdrp	Lloh1084, Lloh1086
	.loh AdrpLdr	Lloh1084, Lloh1085
	.loh AdrpAdd	Lloh1082, Lloh1083
	.loh AdrpLdr	Lloh1092, Lloh1093
	.loh AdrpAdd	Lloh1090, Lloh1091
	.loh AdrpAdd	Lloh1088, Lloh1089
	.loh AdrpLdr	Lloh1094, Lloh1095
	.loh AdrpLdr	Lloh1098, Lloh1099
	.loh AdrpAdrp	Lloh1096, Lloh1098
	.loh AdrpLdr	Lloh1096, Lloh1097
	.loh AdrpAdd	Lloh1104, Lloh1105
	.loh AdrpLdrGot	Lloh1102, Lloh1103
	.loh AdrpLdr	Lloh1100, Lloh1101
	.loh AdrpAdd	Lloh1108, Lloh1109
	.loh AdrpAdd	Lloh1106, Lloh1107
	.loh AdrpAdd	Lloh1112, Lloh1113
	.loh AdrpAdd	Lloh1110, Lloh1111
	.loh AdrpAdd	Lloh1116, Lloh1117
	.loh AdrpLdrGot	Lloh1114, Lloh1115
	.loh AdrpLdrGotLdr	Lloh1121, Lloh1122, Lloh1123
	.loh AdrpLdrGotLdr	Lloh1118, Lloh1119, Lloh1120
	.loh AdrpAdd	Lloh1124, Lloh1125
	.loh AdrpLdr	Lloh1126, Lloh1127
	.loh AdrpAdd	Lloh1128, Lloh1129
	.loh AdrpAdd	Lloh1130, Lloh1131
	.loh AdrpAdd	Lloh1132, Lloh1133
	.loh AdrpAdd	Lloh1134, Lloh1135
	.loh AdrpAdd	Lloh1136, Lloh1137
	.loh AdrpAdd	Lloh1138, Lloh1139
	.loh AdrpAdd	Lloh1140, Lloh1141
	.loh AdrpAdd	Lloh1142, Lloh1143
	.loh AdrpAdd	Lloh1144, Lloh1145
	.loh AdrpAdd	Lloh1146, Lloh1147
	.loh AdrpAdd	Lloh1148, Lloh1149
	.loh AdrpAdd	Lloh1150, Lloh1151
	.loh AdrpLdr	Lloh1152, Lloh1153
	.loh AdrpAdd	Lloh1154, Lloh1155
	.loh AdrpAdd	Lloh1156, Lloh1157
	.loh AdrpAdd	Lloh1158, Lloh1159
	.loh AdrpAdd	Lloh1160, Lloh1161
	.loh AdrpLdr	Lloh1162, Lloh1163
	.loh AdrpAdd	Lloh1164, Lloh1165
	.loh AdrpAdd	Lloh1168, Lloh1169
	.loh AdrpAdd	Lloh1166, Lloh1167
	.loh AdrpLdrGotLdr	Lloh1170, Lloh1171, Lloh1172
	.loh AdrpAdd	Lloh1173, Lloh1174
	.loh AdrpAdd	Lloh1175, Lloh1176
	.loh AdrpAdd	Lloh1177, Lloh1178
	.loh AdrpAdd	Lloh1179, Lloh1180
	.loh AdrpAdd	Lloh1181, Lloh1182
	.loh AdrpAdd	Lloh1183, Lloh1184
	.loh AdrpAdd	Lloh1185, Lloh1186
	.loh AdrpAdd	Lloh1187, Lloh1188
	.loh AdrpAdd	Lloh1189, Lloh1190
	.loh AdrpAdd	Lloh1191, Lloh1192
	.loh AdrpAdd	Lloh1193, Lloh1194
	.loh AdrpAdd	Lloh1195, Lloh1196
	.loh AdrpAdd	Lloh1197, Lloh1198
	.loh AdrpAdd	Lloh1199, Lloh1200
	.loh AdrpAdd	Lloh1201, Lloh1202
	.loh AdrpAdd	Lloh1203, Lloh1204
	.loh AdrpAdd	Lloh1205, Lloh1206
	.loh AdrpAdd	Lloh1207, Lloh1208
	.loh AdrpAdd	Lloh1213, Lloh1214
	.loh AdrpAdd	Lloh1211, Lloh1212
	.loh AdrpLdr	Lloh1209, Lloh1210
	.loh AdrpLdr	Lloh1215, Lloh1216
	.loh AdrpAdd	Lloh1217, Lloh1218
	.loh AdrpAdd	Lloh1219, Lloh1220
	.loh AdrpAdd	Lloh1221, Lloh1222
	.loh AdrpAdd	Lloh1223, Lloh1224
	.loh AdrpAdd	Lloh1225, Lloh1226
	.loh AdrpAdd	Lloh1229, Lloh1230
	.loh AdrpAdd	Lloh1227, Lloh1228
	.loh AdrpLdr	Lloh1233, Lloh1234
	.loh AdrpAdd	Lloh1231, Lloh1232
	.loh AdrpLdr	Lloh1237, Lloh1238
	.loh AdrpAdd	Lloh1235, Lloh1236
	.loh AdrpLdr	Lloh1241, Lloh1242
	.loh AdrpAdd	Lloh1239, Lloh1240
	.loh AdrpLdr	Lloh1243, Lloh1244
	.loh AdrpLdr	Lloh1247, Lloh1248
	.loh AdrpAdd	Lloh1245, Lloh1246
	.loh AdrpLdr	Lloh1251, Lloh1252
	.loh AdrpAdd	Lloh1249, Lloh1250
	.loh AdrpAdd	Lloh1259, Lloh1260
	.loh AdrpAdd	Lloh1257, Lloh1258
	.loh AdrpLdr	Lloh1255, Lloh1256
	.loh AdrpAdd	Lloh1253, Lloh1254
	.loh AdrpLdr	Lloh1261, Lloh1262
	.loh AdrpAdd	Lloh1263, Lloh1264
	.loh AdrpLdrGotLdr	Lloh1265, Lloh1266, Lloh1267
	.loh AdrpAdd	Lloh1284, Lloh1285
	.loh AdrpLdr	Lloh1282, Lloh1283
	.loh AdrpAdd	Lloh1280, Lloh1281
	.loh AdrpLdrGot	Lloh1278, Lloh1279
	.loh AdrpAdd	Lloh1276, Lloh1277
	.loh AdrpAdd	Lloh1274, Lloh1275
	.loh AdrpAdd	Lloh1272, Lloh1273
	.loh AdrpLdrGot	Lloh1270, Lloh1271
	.loh AdrpAdd	Lloh1268, Lloh1269
	.loh AdrpAdd	Lloh1288, Lloh1289
	.loh AdrpAdd	Lloh1286, Lloh1287
	.loh AdrpLdr	Lloh1292, Lloh1293
	.loh AdrpAdrp	Lloh1290, Lloh1292
	.loh AdrpLdr	Lloh1290, Lloh1291
Lfunc_end19:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table27:
Lexception19:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase19-Lttbaseref19
Lttbaseref19:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end19-Lcst_begin19
Lcst_begin19:
	.uleb128 Ltmp808-Lfunc_begin19          ; >> Call Site 1 <<
	.uleb128 Ltmp809-Ltmp808                ;   Call between Ltmp808 and Ltmp809
	.uleb128 Ltmp818-Lfunc_begin19          ;     jumps to Ltmp818
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp809-Lfunc_begin19          ; >> Call Site 2 <<
	.uleb128 Ltmp798-Ltmp809                ;   Call between Ltmp809 and Ltmp798
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp798-Lfunc_begin19          ; >> Call Site 3 <<
	.uleb128 Ltmp807-Ltmp798                ;   Call between Ltmp798 and Ltmp807
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp810-Lfunc_begin19          ; >> Call Site 4 <<
	.uleb128 Ltmp817-Ltmp810                ;   Call between Ltmp810 and Ltmp817
	.uleb128 Ltmp818-Lfunc_begin19          ;     jumps to Ltmp818
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp819-Lfunc_begin19          ; >> Call Site 5 <<
	.uleb128 Ltmp822-Ltmp819                ;   Call between Ltmp819 and Ltmp822
	.uleb128 Ltmp823-Lfunc_begin19          ;     jumps to Ltmp823
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp824-Lfunc_begin19          ; >> Call Site 6 <<
	.uleb128 Ltmp825-Ltmp824                ;   Call between Ltmp824 and Ltmp825
	.uleb128 Ltmp826-Lfunc_begin19          ;     jumps to Ltmp826
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp827-Lfunc_begin19          ; >> Call Site 7 <<
	.uleb128 Ltmp828-Ltmp827                ;   Call between Ltmp827 and Ltmp828
	.uleb128 Ltmp829-Lfunc_begin19          ;     jumps to Ltmp829
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp830-Lfunc_begin19          ; >> Call Site 8 <<
	.uleb128 Ltmp841-Ltmp830                ;   Call between Ltmp830 and Ltmp841
	.uleb128 Ltmp842-Lfunc_begin19          ;     jumps to Ltmp842
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp843-Lfunc_begin19          ; >> Call Site 9 <<
	.uleb128 Ltmp852-Ltmp843                ;   Call between Ltmp843 and Ltmp852
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp853-Lfunc_begin19          ; >> Call Site 10 <<
	.uleb128 Ltmp854-Ltmp853                ;   Call between Ltmp853 and Ltmp854
	.uleb128 Ltmp855-Lfunc_begin19          ;     jumps to Ltmp855
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp856-Lfunc_begin19          ; >> Call Site 11 <<
	.uleb128 Ltmp877-Ltmp856                ;   Call between Ltmp856 and Ltmp877
	.uleb128 Ltmp878-Lfunc_begin19          ;     jumps to Ltmp878
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp879-Lfunc_begin19          ; >> Call Site 12 <<
	.uleb128 Ltmp898-Ltmp879                ;   Call between Ltmp879 and Ltmp898
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp898-Lfunc_begin19          ; >> Call Site 13 <<
	.uleb128 Ltmp899-Ltmp898                ;   Call between Ltmp898 and Ltmp899
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp899-Lfunc_begin19          ; >> Call Site 14 <<
	.uleb128 Ltmp906-Ltmp899                ;   Call between Ltmp899 and Ltmp906
	.uleb128 Ltmp907-Lfunc_begin19          ;     jumps to Ltmp907
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp908-Lfunc_begin19          ; >> Call Site 15 <<
	.uleb128 Ltmp913-Ltmp908                ;   Call between Ltmp908 and Ltmp913
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp913-Lfunc_begin19          ; >> Call Site 16 <<
	.uleb128 Ltmp914-Ltmp913                ;   Call between Ltmp913 and Ltmp914
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp914-Lfunc_begin19          ; >> Call Site 17 <<
	.uleb128 Ltmp915-Ltmp914                ;   Call between Ltmp914 and Ltmp915
	.uleb128 Ltmp916-Lfunc_begin19          ;     jumps to Ltmp916
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp917-Lfunc_begin19          ; >> Call Site 18 <<
	.uleb128 Ltmp930-Ltmp917                ;   Call between Ltmp917 and Ltmp930
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp931-Lfunc_begin19          ; >> Call Site 19 <<
	.uleb128 Ltmp932-Ltmp931                ;   Call between Ltmp931 and Ltmp932
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp933-Lfunc_begin19          ; >> Call Site 20 <<
	.uleb128 Ltmp936-Ltmp933                ;   Call between Ltmp933 and Ltmp936
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp937-Lfunc_begin19          ; >> Call Site 21 <<
	.uleb128 Ltmp938-Ltmp937                ;   Call between Ltmp937 and Ltmp938
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp939-Lfunc_begin19          ; >> Call Site 22 <<
	.uleb128 Ltmp942-Ltmp939                ;   Call between Ltmp939 and Ltmp942
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp943-Lfunc_begin19          ; >> Call Site 23 <<
	.uleb128 Ltmp944-Ltmp943                ;   Call between Ltmp943 and Ltmp944
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp945-Lfunc_begin19          ; >> Call Site 24 <<
	.uleb128 Ltmp948-Ltmp945                ;   Call between Ltmp945 and Ltmp948
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp949-Lfunc_begin19          ; >> Call Site 25 <<
	.uleb128 Ltmp950-Ltmp949                ;   Call between Ltmp949 and Ltmp950
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp951-Lfunc_begin19          ; >> Call Site 26 <<
	.uleb128 Ltmp954-Ltmp951                ;   Call between Ltmp951 and Ltmp954
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp955-Lfunc_begin19          ; >> Call Site 27 <<
	.uleb128 Ltmp956-Ltmp955                ;   Call between Ltmp955 and Ltmp956
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp957-Lfunc_begin19          ; >> Call Site 28 <<
	.uleb128 Ltmp960-Ltmp957                ;   Call between Ltmp957 and Ltmp960
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp961-Lfunc_begin19          ; >> Call Site 29 <<
	.uleb128 Ltmp962-Ltmp961                ;   Call between Ltmp961 and Ltmp962
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp963-Lfunc_begin19          ; >> Call Site 30 <<
	.uleb128 Ltmp966-Ltmp963                ;   Call between Ltmp963 and Ltmp966
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp967-Lfunc_begin19          ; >> Call Site 31 <<
	.uleb128 Ltmp968-Ltmp967                ;   Call between Ltmp967 and Ltmp968
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp969-Lfunc_begin19          ; >> Call Site 32 <<
	.uleb128 Ltmp972-Ltmp969                ;   Call between Ltmp969 and Ltmp972
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp973-Lfunc_begin19          ; >> Call Site 33 <<
	.uleb128 Ltmp974-Ltmp973                ;   Call between Ltmp973 and Ltmp974
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp975-Lfunc_begin19          ; >> Call Site 34 <<
	.uleb128 Ltmp980-Ltmp975                ;   Call between Ltmp975 and Ltmp980
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp981-Lfunc_begin19          ; >> Call Site 35 <<
	.uleb128 Ltmp982-Ltmp981                ;   Call between Ltmp981 and Ltmp982
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp983-Lfunc_begin19          ; >> Call Site 36 <<
	.uleb128 Ltmp986-Ltmp983                ;   Call between Ltmp983 and Ltmp986
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp987-Lfunc_begin19          ; >> Call Site 37 <<
	.uleb128 Ltmp988-Ltmp987                ;   Call between Ltmp987 and Ltmp988
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp989-Lfunc_begin19          ; >> Call Site 38 <<
	.uleb128 Ltmp992-Ltmp989                ;   Call between Ltmp989 and Ltmp992
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp993-Lfunc_begin19          ; >> Call Site 39 <<
	.uleb128 Ltmp994-Ltmp993                ;   Call between Ltmp993 and Ltmp994
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp995-Lfunc_begin19          ; >> Call Site 40 <<
	.uleb128 Ltmp998-Ltmp995                ;   Call between Ltmp995 and Ltmp998
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp999-Lfunc_begin19          ; >> Call Site 41 <<
	.uleb128 Ltmp1000-Ltmp999               ;   Call between Ltmp999 and Ltmp1000
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1001-Lfunc_begin19         ; >> Call Site 42 <<
	.uleb128 Ltmp1004-Ltmp1001              ;   Call between Ltmp1001 and Ltmp1004
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1005-Lfunc_begin19         ; >> Call Site 43 <<
	.uleb128 Ltmp1006-Ltmp1005              ;   Call between Ltmp1005 and Ltmp1006
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1007-Lfunc_begin19         ; >> Call Site 44 <<
	.uleb128 Ltmp1010-Ltmp1007              ;   Call between Ltmp1007 and Ltmp1010
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1011-Lfunc_begin19         ; >> Call Site 45 <<
	.uleb128 Ltmp1012-Ltmp1011              ;   Call between Ltmp1011 and Ltmp1012
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1013-Lfunc_begin19         ; >> Call Site 46 <<
	.uleb128 Ltmp1016-Ltmp1013              ;   Call between Ltmp1013 and Ltmp1016
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1017-Lfunc_begin19         ; >> Call Site 47 <<
	.uleb128 Ltmp1018-Ltmp1017              ;   Call between Ltmp1017 and Ltmp1018
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1019-Lfunc_begin19         ; >> Call Site 48 <<
	.uleb128 Ltmp1022-Ltmp1019              ;   Call between Ltmp1019 and Ltmp1022
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1023-Lfunc_begin19         ; >> Call Site 49 <<
	.uleb128 Ltmp1024-Ltmp1023              ;   Call between Ltmp1023 and Ltmp1024
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1025-Lfunc_begin19         ; >> Call Site 50 <<
	.uleb128 Ltmp1028-Ltmp1025              ;   Call between Ltmp1025 and Ltmp1028
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1029-Lfunc_begin19         ; >> Call Site 51 <<
	.uleb128 Ltmp1030-Ltmp1029              ;   Call between Ltmp1029 and Ltmp1030
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1031-Lfunc_begin19         ; >> Call Site 52 <<
	.uleb128 Ltmp1036-Ltmp1031              ;   Call between Ltmp1031 and Ltmp1036
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1037-Lfunc_begin19         ; >> Call Site 53 <<
	.uleb128 Ltmp1038-Ltmp1037              ;   Call between Ltmp1037 and Ltmp1038
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1039-Lfunc_begin19         ; >> Call Site 54 <<
	.uleb128 Ltmp1042-Ltmp1039              ;   Call between Ltmp1039 and Ltmp1042
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1043-Lfunc_begin19         ; >> Call Site 55 <<
	.uleb128 Ltmp1044-Ltmp1043              ;   Call between Ltmp1043 and Ltmp1044
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1045-Lfunc_begin19         ; >> Call Site 56 <<
	.uleb128 Ltmp1050-Ltmp1045              ;   Call between Ltmp1045 and Ltmp1050
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1051-Lfunc_begin19         ; >> Call Site 57 <<
	.uleb128 Ltmp1052-Ltmp1051              ;   Call between Ltmp1051 and Ltmp1052
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1053-Lfunc_begin19         ; >> Call Site 58 <<
	.uleb128 Ltmp1056-Ltmp1053              ;   Call between Ltmp1053 and Ltmp1056
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1057-Lfunc_begin19         ; >> Call Site 59 <<
	.uleb128 Ltmp1058-Ltmp1057              ;   Call between Ltmp1057 and Ltmp1058
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1059-Lfunc_begin19         ; >> Call Site 60 <<
	.uleb128 Ltmp1062-Ltmp1059              ;   Call between Ltmp1059 and Ltmp1062
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1063-Lfunc_begin19         ; >> Call Site 61 <<
	.uleb128 Ltmp1064-Ltmp1063              ;   Call between Ltmp1063 and Ltmp1064
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1065-Lfunc_begin19         ; >> Call Site 62 <<
	.uleb128 Ltmp1068-Ltmp1065              ;   Call between Ltmp1065 and Ltmp1068
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1069-Lfunc_begin19         ; >> Call Site 63 <<
	.uleb128 Ltmp1070-Ltmp1069              ;   Call between Ltmp1069 and Ltmp1070
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1071-Lfunc_begin19         ; >> Call Site 64 <<
	.uleb128 Ltmp1074-Ltmp1071              ;   Call between Ltmp1071 and Ltmp1074
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1075-Lfunc_begin19         ; >> Call Site 65 <<
	.uleb128 Ltmp1076-Ltmp1075              ;   Call between Ltmp1075 and Ltmp1076
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1077-Lfunc_begin19         ; >> Call Site 66 <<
	.uleb128 Ltmp1080-Ltmp1077              ;   Call between Ltmp1077 and Ltmp1080
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1081-Lfunc_begin19         ; >> Call Site 67 <<
	.uleb128 Ltmp1082-Ltmp1081              ;   Call between Ltmp1081 and Ltmp1082
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1083-Lfunc_begin19         ; >> Call Site 68 <<
	.uleb128 Ltmp1086-Ltmp1083              ;   Call between Ltmp1083 and Ltmp1086
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1087-Lfunc_begin19         ; >> Call Site 69 <<
	.uleb128 Ltmp1088-Ltmp1087              ;   Call between Ltmp1087 and Ltmp1088
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1089-Lfunc_begin19         ; >> Call Site 70 <<
	.uleb128 Ltmp1092-Ltmp1089              ;   Call between Ltmp1089 and Ltmp1092
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1093-Lfunc_begin19         ; >> Call Site 71 <<
	.uleb128 Ltmp1094-Ltmp1093              ;   Call between Ltmp1093 and Ltmp1094
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1095-Lfunc_begin19         ; >> Call Site 72 <<
	.uleb128 Ltmp1098-Ltmp1095              ;   Call between Ltmp1095 and Ltmp1098
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1099-Lfunc_begin19         ; >> Call Site 73 <<
	.uleb128 Ltmp1100-Ltmp1099              ;   Call between Ltmp1099 and Ltmp1100
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1101-Lfunc_begin19         ; >> Call Site 74 <<
	.uleb128 Ltmp1104-Ltmp1101              ;   Call between Ltmp1101 and Ltmp1104
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1105-Lfunc_begin19         ; >> Call Site 75 <<
	.uleb128 Ltmp1106-Ltmp1105              ;   Call between Ltmp1105 and Ltmp1106
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1107-Lfunc_begin19         ; >> Call Site 76 <<
	.uleb128 Ltmp1112-Ltmp1107              ;   Call between Ltmp1107 and Ltmp1112
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1113-Lfunc_begin19         ; >> Call Site 77 <<
	.uleb128 Ltmp1114-Ltmp1113              ;   Call between Ltmp1113 and Ltmp1114
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1115-Lfunc_begin19         ; >> Call Site 78 <<
	.uleb128 Ltmp1122-Ltmp1115              ;   Call between Ltmp1115 and Ltmp1122
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1123-Lfunc_begin19         ; >> Call Site 79 <<
	.uleb128 Ltmp1124-Ltmp1123              ;   Call between Ltmp1123 and Ltmp1124
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1125-Lfunc_begin19         ; >> Call Site 80 <<
	.uleb128 Ltmp1130-Ltmp1125              ;   Call between Ltmp1125 and Ltmp1130
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1131-Lfunc_begin19         ; >> Call Site 81 <<
	.uleb128 Ltmp1132-Ltmp1131              ;   Call between Ltmp1131 and Ltmp1132
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1133-Lfunc_begin19         ; >> Call Site 82 <<
	.uleb128 Ltmp1136-Ltmp1133              ;   Call between Ltmp1133 and Ltmp1136
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1137-Lfunc_begin19         ; >> Call Site 83 <<
	.uleb128 Ltmp1138-Ltmp1137              ;   Call between Ltmp1137 and Ltmp1138
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1139-Lfunc_begin19         ; >> Call Site 84 <<
	.uleb128 Ltmp1142-Ltmp1139              ;   Call between Ltmp1139 and Ltmp1142
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1143-Lfunc_begin19         ; >> Call Site 85 <<
	.uleb128 Ltmp1144-Ltmp1143              ;   Call between Ltmp1143 and Ltmp1144
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1145-Lfunc_begin19         ; >> Call Site 86 <<
	.uleb128 Ltmp1148-Ltmp1145              ;   Call between Ltmp1145 and Ltmp1148
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1149-Lfunc_begin19         ; >> Call Site 87 <<
	.uleb128 Ltmp1150-Ltmp1149              ;   Call between Ltmp1149 and Ltmp1150
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1151-Lfunc_begin19         ; >> Call Site 88 <<
	.uleb128 Ltmp1154-Ltmp1151              ;   Call between Ltmp1151 and Ltmp1154
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1155-Lfunc_begin19         ; >> Call Site 89 <<
	.uleb128 Ltmp1156-Ltmp1155              ;   Call between Ltmp1155 and Ltmp1156
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1157-Lfunc_begin19         ; >> Call Site 90 <<
	.uleb128 Ltmp1176-Ltmp1157              ;   Call between Ltmp1157 and Ltmp1176
	.uleb128 Ltmp1177-Lfunc_begin19         ;     jumps to Ltmp1177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1191-Lfunc_begin19         ; >> Call Site 91 <<
	.uleb128 Ltmp1216-Ltmp1191              ;   Call between Ltmp1191 and Ltmp1216
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1216-Lfunc_begin19         ; >> Call Site 92 <<
	.uleb128 Ltmp1178-Ltmp1216              ;   Call between Ltmp1216 and Ltmp1178
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1178-Lfunc_begin19         ; >> Call Site 93 <<
	.uleb128 Ltmp1183-Ltmp1178              ;   Call between Ltmp1178 and Ltmp1183
	.uleb128 Ltmp1184-Lfunc_begin19         ;     jumps to Ltmp1184
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1185-Lfunc_begin19         ; >> Call Site 94 <<
	.uleb128 Ltmp1190-Ltmp1185              ;   Call between Ltmp1185 and Ltmp1190
	.uleb128 Ltmp1217-Lfunc_begin19         ;     jumps to Ltmp1217
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1190-Lfunc_begin19         ; >> Call Site 95 <<
	.uleb128 Lfunc_end19-Ltmp1190           ;   Call between Ltmp1190 and Lfunc_end19
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end19:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1948:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1948
Lttbase19:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_validate_bridge_generation
_tg_validate_bridge_generation:         ; @tg_validate_bridge_generation
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
Lloh1294:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1295:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1296:
	ldr	w8, [x8]
Lloh1297:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1298:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1299:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB28_2
; %bb.1:
Lloh1300:
	adrp	x19, _gLock@PAGE
Lloh1301:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh1302:
	adrp	x8, _gState@PAGE+2376
Lloh1303:
	add	x8, x8, _gState@PAGEOFF+2376
	str	wzr, [x8]
	strb	wzr, [x8, #4]
	mov	x0, x19
	bl	_pthread_mutex_unlock
	bl	_tg_forget_window
	adrp	x8, _gAppliedSBpid@PAGE
	str	xzr, [x8, _gAppliedSBpid@PAGEOFF]
	b	LBB28_3
LBB28_2:
Lloh1304:
	adrp	x8, _gAppliedSBpid@PAGE
Lloh1305:
	ldr	x8, [x8, _gAppliedSBpid@PAGEOFF]
Lloh1306:
	adrp	x9, _g_inj_sbpid@GOTPAGE
Lloh1307:
	ldr	x9, [x9, _g_inj_sbpid@GOTPAGEOFF]
Lloh1308:
	ldr	x9, [x9]
	cmp	x8, x9
	b.ne	LBB28_4
LBB28_3:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
LBB28_4:
	bl	_tg_drop_stale_window_if_needed
	mov	w0, #1                          ; =0x1
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1949
	brk	#0xc471
Ltmp1949:
	b	_tg_apply_state
	.loh AdrpLdrGotLdr	Lloh1297, Lloh1298, Lloh1299
	.loh AdrpLdrGotLdr	Lloh1294, Lloh1295, Lloh1296
	.loh AdrpAdd	Lloh1302, Lloh1303
	.loh AdrpAdd	Lloh1300, Lloh1301
	.loh AdrpLdrGotLdr	Lloh1306, Lloh1307, Lloh1308
	.loh AdrpLdr	Lloh1304, Lloh1305
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tg_refresh_geometry
lCPI29_0:
	.quad	0x408b500000000000              ; double 874
lCPI29_1:
	.quad	0x4079200000000000              ; double 402
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_tg_refresh_geometry:                   ; @tg_refresh_geometry
Lfunc_begin20:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception20
; %bb.0:
	pacibsp
	stp	d13, d12, [sp, #-144]!          ; 16-byte Folded Spill
	stp	d11, d10, [sp, #16]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #48]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #64]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #80]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
	add	x29, sp, #128
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	.cfi_offset b12, -136
	.cfi_offset b13, -144
Lloh1309:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1310:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1311:
	ldr	w8, [x8]
Lloh1312:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1313:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1314:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB29_2
; %bb.1:
	mov	w20, #-1                        ; =0xffffffff
	b	LBB29_85
LBB29_2:
Lloh1315:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.526@PAGE
Lloh1316:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.526@PAGEOFF]
Lloh1317:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.528@PAGE
Lloh1318:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.528@PAGEOFF]
Ltmp1218:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1219:
; %bb.3:
	mov	x19, x0
Lloh1319:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.530@PAGE
Lloh1320:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.530@PAGEOFF]
Ltmp1220:
	bl	_objc_msgSend
Ltmp1221:
; %bb.4:
	mov.16b	v8, v2
	mov.16b	v9, v3
	mov	x0, x19
	bl	_objc_release
	fmov	d0, #1.00000000
	fcmp	d8, d0
	cset	w8, gt
	fcmp	d9, d0
	cset	w9, gt
	fcmp	d8, d9
	fcsel	d1, d8, d9, mi
	fcsel	d2, d9, d8, mi
	tst	w8, w9
	movi.2d	v3, #0000000000000000
	fcsel	d8, d2, d3, ne
	fcsel	d9, d1, d3, ne
	fcmp	d9, d0
	fccmp	d8, d0, #0, hi
	b.hi	LBB29_6
LBB29_5:
Lloh1321:
	adrp	x19, _gLock@PAGE
Lloh1322:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh1323:
	adrp	x8, _gState@PAGE+2424
Lloh1324:
	add	x8, x8, _gState@PAGEOFF+2424
	ldr	w9, [x8]
	ldp	d0, d1, [x8, #16]
	cmp	w9, #0
	movi.2d	v2, #0000000000000000
	fcsel	d9, d2, d0, eq
	fcsel	d8, d2, d1, eq
	mov	x0, x19
	bl	_pthread_mutex_unlock
	fmov	d0, #1.00000000
	fcmp	d9, d0
	cset	w8, gt
	fcmp	d8, d0
	cset	w9, gt
	tst	w8, w9
Lloh1325:
	adrp	x8, lCPI29_0@PAGE
Lloh1326:
	ldr	d0, [x8, lCPI29_0@PAGEOFF]
	fcsel	d8, d8, d0, ne
Lloh1327:
	adrp	x8, lCPI29_1@PAGE
Lloh1328:
	ldr	d0, [x8, lCPI29_1@PAGEOFF]
	fcsel	d9, d9, d0, ne
LBB29_6:
Lloh1329:
	adrp	x8, _gWin@PAGE
Lloh1330:
	ldr	x0, [x8, _gWin@PAGEOFF]
	movi.2d	v12, #0000000000000000
	cbz	x0, LBB29_9
; %bb.7:
Lloh1331:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.530@PAGE
Lloh1332:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.530@PAGEOFF]
Ltmp1223:
	bl	_objc_msgSend
Ltmp1224:
; %bb.8:
	mov.16b	v11, v2
	mov.16b	v10, v3
	fmov	d2, #1.00000000
	fcmp	d11, d2
	fccmp	d3, d2, #4, gt
	b.gt	LBB29_10
LBB29_9:
	mov	w26, #0                         ; =0x0
	mov	w19, #0                         ; =0x0
	movi.2d	v10, #0000000000000000
	b	LBB29_11
LBB29_10:
Lloh1333:
	adrp	x8, _gBounds@PAGE
Lloh1334:
	add	x8, x8, _gBounds@PAGEOFF
	stp	d0, d1, [x8]
	stp	d11, d10, [x8, #16]
	mov.16b	v0, v11
	mov.16b	v1, v10
	mov.16b	v2, v9
	mov.16b	v3, v8
	bl	_tg_window_mode
	mov	x19, x0
	mov	w26, #1                         ; =0x1
	mov.16b	v12, v11
LBB29_11:
	bl	_CACurrentMediaTime
	adrp	x27, _gHaveRotation@PAGE
	ldrb	w9, [x27, _gHaveRotation@PAGEOFF]
	adrp	x8, _gLastOrientPoll@PAGE
	cmp	w9, #1
	b.ne	LBB29_14
; %bb.12:
	ldr	d1, [x8, _gLastOrientPoll@PAGEOFF]
	fsub	d1, d0, d1
	fmov	d2, #0.25000000
	fcmp	d1, d2
	b.pl	LBB29_14
; %bb.13:
Lloh1335:
	adrp	x8, _gDetectedRotation@PAGE
Lloh1336:
	ldr	w21, [x8, _gDetectedRotation@PAGEOFF]
	b	LBB29_65
LBB29_14:
	str	d0, [x8, _gLastOrientPoll@PAGEOFF]
	adrp	x8, _gOrientNotifStarted@PAGE
	ldrb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh1337:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.670@PAGE
Lloh1338:
	ldr	x20, [x10, _OBJC_SELECTOR_REFERENCES_.670@PAGEOFF]
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.668@PAGE
	tbnz	w9, #0, LBB29_18
; %bb.15:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.668@PAGEOFF]
Ltmp1226:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1227:
; %bb.16:
	mov	x21, x0
Lloh1339:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.672@PAGE
Lloh1340:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.672@PAGEOFF]
Ltmp1228:
	bl	_objc_msgSend
Ltmp1229:
; %bb.17:
	mov	x0, x21
	bl	_objc_release
LBB29_18:
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.668@PAGEOFF]
Ltmp1231:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1232:
; %bb.19:
	mov	x21, x0
Lloh1341:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.674@PAGE
Lloh1342:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.674@PAGEOFF]
Ltmp1233:
	bl	_objc_msgSend
Ltmp1234:
; %bb.20:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
LBB29_21:
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.565@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.565@PAGEOFF]
Lloh1343:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.567@PAGE
Lloh1344:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.567@PAGEOFF]
Ltmp1236:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1237:
; %bb.22:
	mov	x23, x0
Lloh1345:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.676@PAGE
Lloh1346:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.676@PAGEOFF]
Ltmp1238:
	bl	_objc_msgSend
Ltmp1239:
; %bb.23:
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
LBB29_24:
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.565@PAGEOFF]
Ltmp1241:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1242:
; %bb.25:
	mov	x23, x0
	cbz	x0, LBB29_30
; %bb.26:
Lloh1347:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.678@PAGE
Lloh1348:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.678@PAGEOFF]
Ltmp1243:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp1244:
; %bb.27:
	tbz	w0, #0, LBB29_30
; %bb.28:
Ltmp1245:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_msgSend
Ltmp1246:
; %bb.29:
	mov	x22, x0
	b	LBB29_31
LBB29_30:
	mov	w22, #0                         ; =0x0
LBB29_31:
	mov	x0, x23
	bl	_objc_release
LBB29_32:
Ltmp1248:
Lloh1349:
	adrp	x0, l__unnamed_cfstring_.681@PAGE
Lloh1350:
	add	x0, x0, l__unnamed_cfstring_.681@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp1249:
; %bb.33:
	cbz	x0, LBB29_50
; %bb.34:
Ltmp1251:
	bl	_objc_alloc_init
Ltmp1252:
; %bb.35:
	mov	x24, x0
	cbz	x0, LBB29_40
; %bb.36:
Lloh1351:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.678@PAGE
Lloh1352:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.678@PAGEOFF]
Ltmp1253:
	mov	x0, x24
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp1254:
; %bb.37:
	tbz	w0, #0, LBB29_40
; %bb.38:
Ltmp1255:
	mov	x0, x24
	mov	x1, x23
	bl	_objc_msgSend
Ltmp1256:
; %bb.39:
	mov	x23, x0
	b	LBB29_41
LBB29_40:
	mov	w23, #0                         ; =0x0
LBB29_41:
	mov	x0, x24
	bl	_objc_release
	b	LBB29_51
LBB29_42:
Ltmp1225:
	cmp	w1, #1
	b.ne	LBB29_100
; %bb.43:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB29_9
LBB29_44:
Ltmp1230:
	cmp	w1, #1
	b.ne	LBB29_100
; %bb.45:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB29_18
LBB29_46:
Ltmp1250:
	b	LBB29_48
LBB29_47:
Ltmp1257:
LBB29_48:
	cmp	w1, #1
	b.ne	LBB29_100
; %bb.49:
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB29_50:
	mov	w23, #0                         ; =0x0
LBB29_51:
Ltmp1258:
	bl	_tg_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1259:
; %bb.52:
	mov	x25, x0
	cbz	x0, LBB29_55
; %bb.53:
Lloh1353:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.683@PAGE
Lloh1354:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.683@PAGEOFF]
Ltmp1260:
	mov	x0, x25
	bl	_objc_msgSend
Ltmp1261:
; %bb.54:
	mov	x24, x0
	b	LBB29_56
LBB29_55:
	mov	w24, #0                         ; =0x0
LBB29_56:
	mov	x0, x25
	bl	_objc_release
LBB29_57:
Lloh1355:
	adrp	x8, _gDetectRawDevice@PAGE
	str	w20, [x8, _gDetectRawDevice@PAGEOFF]
Lloh1356:
	adrp	x8, _gDetectRawUI@PAGE
	adrp	x9, _gDetectRawScene@PAGE
	str	w21, [x8, _gDetectRawUI@PAGEOFF]
	str	w24, [x9, _gDetectRawScene@PAGEOFF]
Lloh1357:
	adrp	x8, _gDetectRawActive@PAGE
	str	w22, [x8, _gDetectRawActive@PAGEOFF]
	adrp	x10, _gDetectRawFBS@PAGE
	sub	w9, w22, #1
Lloh1358:
	adrp	x8, l__unnamed_cfstring_.192@PAGE
Lloh1359:
	add	x8, x8, l__unnamed_cfstring_.192@PAGEOFF
	adrp	x22, _gDetectedRotation@PAGE
	str	w23, [x10, _gDetectRawFBS@PAGEOFF]
	adrp	x25, _gRotationSource@PAGE
	cmp	w9, #4
	b.lo	LBB29_61
; %bb.58:
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
	sub	w9, w20, #1
Lloh1360:
	adrp	x8, l__unnamed_cfstring_.382@PAGE
Lloh1361:
	add	x8, x8, l__unnamed_cfstring_.382@PAGEOFF
	cmp	w9, #4
	b.lo	LBB29_61
; %bb.59:
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
	sub	w9, w23, #1
Lloh1362:
	adrp	x8, l__unnamed_cfstring_.391@PAGE
Lloh1363:
	add	x8, x8, l__unnamed_cfstring_.391@PAGEOFF
	cmp	w9, #4
	b.lo	LBB29_61
; %bb.60:
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
	sub	w9, w24, #1
Lloh1364:
	adrp	x8, l__unnamed_cfstring_.388@PAGE
Lloh1365:
	add	x8, x8, l__unnamed_cfstring_.388@PAGEOFF
	cmp	w9, #4
	b.hs	LBB29_86
LBB29_61:
Lloh1366:
	adrp	x10, l_switch.table.tg_refresh_geometry.695@PAGE
Lloh1367:
	add	x10, x10, l_switch.table.tg_refresh_geometry.695@PAGEOFF
	ldr	w21, [x10, w9, uxtw #2]
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
LBB29_62:
	str	w21, [x22, _gDetectedRotation@PAGEOFF]
	mov	w8, #1                          ; =0x1
	strb	w8, [x27, _gHaveRotation@PAGEOFF]
	cmp	w21, #270
	b.eq	LBB29_64
; %bb.63:
	cmp	w21, #90
	b.ne	LBB29_65
LBB29_64:
	adrp	x8, _gLastLandscapeRotation@PAGE
	str	w21, [x8, _gLastLandscapeRotation@PAGEOFF]
LBB29_65:
	cmp	w19, #1
	b.ne	LBB29_69
; %bb.66:
	cmp	w21, #90
	b.eq	LBB29_69
; %bb.67:
	cmp	w21, #270
	b.eq	LBB29_69
; %bb.68:
Lloh1368:
	adrp	x8, _gLastLandscapeRotation@PAGE
Lloh1369:
	ldr	w21, [x8, _gLastLandscapeRotation@PAGEOFF]
LBB29_69:
Lloh1370:
	adrp	x0, _gLock@PAGE
Lloh1371:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Lloh1372:
	adrp	x8, _gState@PAGE+2424
Lloh1373:
	add	x8, x8, _gState@PAGEOFF+2424
	ldr	w9, [x8]
	cbz	w9, LBB29_76
; %bb.70:
	ldr	w9, [x8, #4]
	cmp	w9, w19
	b.ne	LBB29_76
; %bb.71:
	ldr	w9, [x8, #8]
	cmp	w9, w21
	b.ne	LBB29_76
; %bb.72:
Lloh1374:
	adrp	x9, _gState@PAGE+2440
Lloh1375:
	ldr	d0, [x9, _gState@PAGEOFF+2440]
	fabd	d1, d0, d9
	fmov	d0, #0.50000000
	fcmp	d1, d0
	b.gt	LBB29_76
; %bb.73:
Lloh1376:
	adrp	x9, _gState@PAGE+2448
Lloh1377:
	ldr	d1, [x9, _gState@PAGEOFF+2448]
	fabd	d1, d1, d8
	fcmp	d1, d0
	b.gt	LBB29_76
; %bb.74:
Lloh1378:
	adrp	x9, _gState@PAGE+2456
Lloh1379:
	ldr	d1, [x9, _gState@PAGEOFF+2456]
	cmp	w26, #0
	movi.2d	v0, #0000000000000000
	fcsel	d11, d12, d0, ne
	fabd	d2, d1, d11
	fmov	d1, #0.50000000
	fcmp	d2, d1
	b.gt	LBB29_76
; %bb.75:
Lloh1380:
	adrp	x9, _gState@PAGE+2464
Lloh1381:
	ldr	d2, [x9, _gState@PAGEOFF+2464]
	cmp	w26, #0
	fcsel	d13, d10, d0, ne
	fabd	d0, d2, d13
	fcmp	d0, d1
	b.le	LBB29_89
LBB29_76:
	cmp	w26, #0
	movi.2d	v0, #0000000000000000
	fcsel	d11, d12, d0, ne
	fcsel	d13, d10, d0, ne
	mov	w20, #1                         ; =0x1
LBB29_77:
	mov	w22, #1                         ; =0x1
	stp	d9, d8, [x8, #16]
	stp	w22, w19, [x8]
	str	w21, [x8, #8]
	stp	d11, d13, [x8, #32]
Lloh1382:
	adrp	x0, _gLock@PAGE
Lloh1383:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	adrp	x9, _gGeomStampValid@PAGE
	ldrb	w15, [x9, _gGeomStampValid@PAGEOFF]
	adrp	x10, _gGeomStampMode@PAGE
	adrp	x11, _gGeomStampRot@PAGE
	adrp	x12, _gGeomStampNatW@PAGE
	adrp	x13, _gGeomStampNatH@PAGE
	adrp	x14, _gGeomStampWinW@PAGE
	adrp	x8, _gGeomStampWinH@PAGE
	cmp	w15, #1
	b.ne	LBB29_84
; %bb.78:
	ldr	w15, [x10, _gGeomStampMode@PAGEOFF]
	cmp	w15, w19
	b.ne	LBB29_84
; %bb.79:
	ldr	w15, [x11, _gGeomStampRot@PAGEOFF]
	cmp	w15, w21
	b.ne	LBB29_84
; %bb.80:
	ldr	d0, [x12, _gGeomStampNatW@PAGEOFF]
	fabd	d1, d0, d9
	fmov	d0, #0.50000000
	fcmp	d1, d0
	b.gt	LBB29_84
; %bb.81:
	ldr	d1, [x13, _gGeomStampNatH@PAGEOFF]
	fabd	d1, d1, d8
	fcmp	d1, d0
	b.gt	LBB29_84
; %bb.82:
	ldr	d0, [x14, _gGeomStampWinW@PAGEOFF]
	fabd	d1, d0, d11
	fmov	d0, #0.50000000
	fcmp	d1, d0
	b.gt	LBB29_84
; %bb.83:
	ldr	d1, [x8, _gGeomStampWinH@PAGEOFF]
	fabd	d1, d1, d13
	fcmp	d1, d0
	b.le	LBB29_85
LBB29_84:
	strb	w22, [x9, _gGeomStampValid@PAGEOFF]
	str	w19, [x10, _gGeomStampMode@PAGEOFF]
	str	w21, [x11, _gGeomStampRot@PAGEOFF]
	str	d9, [x12, _gGeomStampNatW@PAGEOFF]
	str	d8, [x13, _gGeomStampNatH@PAGEOFF]
	str	d11, [x14, _gGeomStampWinW@PAGEOFF]
	mov	w20, #1                         ; =0x1
	str	d13, [x8, _gGeomStampWinH@PAGEOFF]
LBB29_85:
	mov	x0, x20
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #16]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp], #144            ; 16-byte Folded Reload
	retab
LBB29_86:
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
	ldrb	w8, [x27, _gHaveRotation@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB29_88
; %bb.87:
	ldr	w21, [x22, _gDetectedRotation@PAGEOFF]
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
Lloh1384:
	adrp	x8, l__unnamed_cfstring_.686@PAGE
Lloh1385:
	add	x8, x8, l__unnamed_cfstring_.686@PAGEOFF
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
	tbz	w21, #31, LBB29_62
LBB29_88:
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
Lloh1386:
	adrp	x8, l__unnamed_cfstring_.9@PAGE
Lloh1387:
	add	x8, x8, l__unnamed_cfstring_.9@PAGEOFF
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
	mov	w21, #0                         ; =0x0
	str	wzr, [x22, _gDetectedRotation@PAGEOFF]
	mov	w8, #1                          ; =0x1
	strb	w8, [x27, _gHaveRotation@PAGEOFF]
	b	LBB29_65
LBB29_89:
	mov	w20, #0                         ; =0x0
	b	LBB29_77
LBB29_90:
Ltmp1262:
	cmp	w1, #1
	b.ne	LBB29_100
; %bb.91:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w24, #0                         ; =0x0
	b	LBB29_57
LBB29_92:
Ltmp1247:
	cmp	w1, #1
	b.ne	LBB29_100
; %bb.93:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w22, #0                         ; =0x0
	b	LBB29_32
LBB29_94:
Ltmp1240:
	cmp	w1, #1
	b.ne	LBB29_100
; %bb.95:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w21, #0                         ; =0x0
	b	LBB29_24
LBB29_96:
Ltmp1235:
	cmp	w1, #1
	b.ne	LBB29_100
; %bb.97:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w20, #0                         ; =0x0
	b	LBB29_21
LBB29_98:
Ltmp1222:
	cmp	w1, #1
	b.ne	LBB29_100
; %bb.99:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB29_5
LBB29_100:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1312, Lloh1313, Lloh1314
	.loh AdrpLdrGotLdr	Lloh1309, Lloh1310, Lloh1311
	.loh AdrpLdr	Lloh1317, Lloh1318
	.loh AdrpAdrp	Lloh1315, Lloh1317
	.loh AdrpLdr	Lloh1315, Lloh1316
	.loh AdrpLdr	Lloh1319, Lloh1320
	.loh AdrpLdr	Lloh1327, Lloh1328
	.loh AdrpAdrp	Lloh1325, Lloh1327
	.loh AdrpLdr	Lloh1325, Lloh1326
	.loh AdrpAdd	Lloh1323, Lloh1324
	.loh AdrpAdd	Lloh1321, Lloh1322
	.loh AdrpLdr	Lloh1329, Lloh1330
	.loh AdrpLdr	Lloh1331, Lloh1332
	.loh AdrpAdd	Lloh1333, Lloh1334
	.loh AdrpLdr	Lloh1335, Lloh1336
	.loh AdrpLdr	Lloh1337, Lloh1338
	.loh AdrpLdr	Lloh1339, Lloh1340
	.loh AdrpLdr	Lloh1341, Lloh1342
	.loh AdrpLdr	Lloh1343, Lloh1344
	.loh AdrpLdr	Lloh1345, Lloh1346
	.loh AdrpLdr	Lloh1347, Lloh1348
	.loh AdrpAdd	Lloh1349, Lloh1350
	.loh AdrpLdr	Lloh1351, Lloh1352
	.loh AdrpLdr	Lloh1353, Lloh1354
	.loh AdrpAdd	Lloh1358, Lloh1359
	.loh AdrpAdrp	Lloh1357, Lloh1358
	.loh AdrpAdrp	Lloh1356, Lloh1357
	.loh AdrpAdrp	Lloh1355, Lloh1356
	.loh AdrpAdd	Lloh1360, Lloh1361
	.loh AdrpAdd	Lloh1362, Lloh1363
	.loh AdrpAdd	Lloh1364, Lloh1365
	.loh AdrpAdd	Lloh1366, Lloh1367
	.loh AdrpLdr	Lloh1368, Lloh1369
	.loh AdrpAdd	Lloh1372, Lloh1373
	.loh AdrpAdd	Lloh1370, Lloh1371
	.loh AdrpLdr	Lloh1374, Lloh1375
	.loh AdrpLdr	Lloh1376, Lloh1377
	.loh AdrpLdr	Lloh1378, Lloh1379
	.loh AdrpLdr	Lloh1380, Lloh1381
	.loh AdrpAdd	Lloh1382, Lloh1383
	.loh AdrpAdd	Lloh1384, Lloh1385
	.loh AdrpAdd	Lloh1386, Lloh1387
Lfunc_end20:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table29:
Lexception20:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase20-Lttbaseref20
Lttbaseref20:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end20-Lcst_begin20
Lcst_begin20:
	.uleb128 Ltmp1218-Lfunc_begin20         ; >> Call Site 1 <<
	.uleb128 Ltmp1221-Ltmp1218              ;   Call between Ltmp1218 and Ltmp1221
	.uleb128 Ltmp1222-Lfunc_begin20         ;     jumps to Ltmp1222
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1221-Lfunc_begin20         ; >> Call Site 2 <<
	.uleb128 Ltmp1223-Ltmp1221              ;   Call between Ltmp1221 and Ltmp1223
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1223-Lfunc_begin20         ; >> Call Site 3 <<
	.uleb128 Ltmp1224-Ltmp1223              ;   Call between Ltmp1223 and Ltmp1224
	.uleb128 Ltmp1225-Lfunc_begin20         ;     jumps to Ltmp1225
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1224-Lfunc_begin20         ; >> Call Site 4 <<
	.uleb128 Ltmp1226-Ltmp1224              ;   Call between Ltmp1224 and Ltmp1226
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1226-Lfunc_begin20         ; >> Call Site 5 <<
	.uleb128 Ltmp1229-Ltmp1226              ;   Call between Ltmp1226 and Ltmp1229
	.uleb128 Ltmp1230-Lfunc_begin20         ;     jumps to Ltmp1230
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1229-Lfunc_begin20         ; >> Call Site 6 <<
	.uleb128 Ltmp1231-Ltmp1229              ;   Call between Ltmp1229 and Ltmp1231
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1231-Lfunc_begin20         ; >> Call Site 7 <<
	.uleb128 Ltmp1234-Ltmp1231              ;   Call between Ltmp1231 and Ltmp1234
	.uleb128 Ltmp1235-Lfunc_begin20         ;     jumps to Ltmp1235
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1234-Lfunc_begin20         ; >> Call Site 8 <<
	.uleb128 Ltmp1236-Ltmp1234              ;   Call between Ltmp1234 and Ltmp1236
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1236-Lfunc_begin20         ; >> Call Site 9 <<
	.uleb128 Ltmp1239-Ltmp1236              ;   Call between Ltmp1236 and Ltmp1239
	.uleb128 Ltmp1240-Lfunc_begin20         ;     jumps to Ltmp1240
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1239-Lfunc_begin20         ; >> Call Site 10 <<
	.uleb128 Ltmp1241-Ltmp1239              ;   Call between Ltmp1239 and Ltmp1241
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1241-Lfunc_begin20         ; >> Call Site 11 <<
	.uleb128 Ltmp1246-Ltmp1241              ;   Call between Ltmp1241 and Ltmp1246
	.uleb128 Ltmp1247-Lfunc_begin20         ;     jumps to Ltmp1247
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1246-Lfunc_begin20         ; >> Call Site 12 <<
	.uleb128 Ltmp1248-Ltmp1246              ;   Call between Ltmp1246 and Ltmp1248
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1248-Lfunc_begin20         ; >> Call Site 13 <<
	.uleb128 Ltmp1249-Ltmp1248              ;   Call between Ltmp1248 and Ltmp1249
	.uleb128 Ltmp1250-Lfunc_begin20         ;     jumps to Ltmp1250
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1251-Lfunc_begin20         ; >> Call Site 14 <<
	.uleb128 Ltmp1256-Ltmp1251              ;   Call between Ltmp1251 and Ltmp1256
	.uleb128 Ltmp1257-Lfunc_begin20         ;     jumps to Ltmp1257
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1256-Lfunc_begin20         ; >> Call Site 15 <<
	.uleb128 Ltmp1258-Ltmp1256              ;   Call between Ltmp1256 and Ltmp1258
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1258-Lfunc_begin20         ; >> Call Site 16 <<
	.uleb128 Ltmp1261-Ltmp1258              ;   Call between Ltmp1258 and Ltmp1261
	.uleb128 Ltmp1262-Lfunc_begin20         ;     jumps to Ltmp1262
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1261-Lfunc_begin20         ; >> Call Site 17 <<
	.uleb128 Lfunc_end20-Ltmp1261           ;   Call between Ltmp1261 and Lfunc_end20
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end20:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1950:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1950
Lttbase20:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_primitive_available ; -- Begin function touchguard_primitive_available
	.p2align	2
_touchguard_primitive_available:        ; @touchguard_primitive_available
	.cfi_startproc
; %bb.0:
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
Lloh1388:
	adrp	x9, _g_rl_ready@GOTPAGE
Lloh1389:
	ldr	x9, [x9, _g_rl_ready@GOTPAGEOFF]
Lloh1390:
	ldr	w9, [x9]
	cmp	w8, #1
	ccmp	w9, #0, #4, eq
	b.ne	LBB30_2
; %bb.1:
	mov	w0, #0                          ; =0x0
	ret
LBB30_2:
Lloh1391:
	adrp	x8, _g_inj_ready@GOTPAGE
Lloh1392:
	ldr	x8, [x8, _g_inj_ready@GOTPAGEOFF]
Lloh1393:
	ldr	w8, [x8]
	cmp	w8, #0
	cset	w0, ne
	ret
	.loh AdrpLdrGotLdr	Lloh1388, Lloh1389, Lloh1390
	.loh AdrpLdrGotLdr	Lloh1391, Lloh1392, Lloh1393
	.cfi_endproc
                                        ; -- End function
	.globl	_touchguard_primitive_configure ; -- Begin function touchguard_primitive_configure
	.p2align	2
_touchguard_primitive_configure:        ; @touchguard_primitive_configure
Lfunc_begin21:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception21
; %bb.0:
	pacibsp
	stp	d11, d10, [sp, #-128]!          ; 16-byte Folded Spill
	stp	d9, d8, [sp, #16]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #32]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #48]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #64]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
	sub	sp, sp, #1840
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	mov	x19, x1
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
Lloh1394:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1395:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1396:
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	bl	_objc_retain
	mov	x0, x19
	bl	_objc_retain
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB31_3
; %bb.1:
Lloh1397:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1398:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1399:
	ldr	w8, [x8]
Lloh1400:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1401:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1402:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB31_4
; %bb.2:
	str	x19, [sp, #48]                  ; 8-byte Folded Spill
Lloh1403:
	adrp	x21, l__unnamed_nsdictionary_.399@PAGE
Lloh1404:
	add	x21, x21, l__unnamed_nsdictionary_.399@PAGEOFF
	b	LBB31_87
LBB31_3:
	str	x19, [sp, #48]                  ; 8-byte Folded Spill
Lloh1405:
	adrp	x21, l__unnamed_nsdictionary_.395@PAGE
Lloh1406:
	add	x21, x21, l__unnamed_nsdictionary_.395@PAGEOFF
	b	LBB31_87
LBB31_4:
Lloh1407:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1408:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Ltmp1263:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1264:
; %bb.5:
Ltmp1265:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp1266:
; %bb.6:
	tbnz	w0, #0, LBB31_8
; %bb.7:
	mov	x0, x19
	bl	_objc_release
Lloh1409:
	adrp	x19, ___NSDictionary0__struct@GOTPAGE
Lloh1410:
	ldr	x19, [x19, ___NSDictionary0__struct@GOTPAGEOFF]
LBB31_8:
Lloh1411:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.401@PAGE
Lloh1412:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.401@PAGEOFF]
Ltmp1268:
Lloh1413:
	adrp	x2, l__unnamed_cfstring_.177@PAGE
Lloh1414:
	add	x2, x2, l__unnamed_cfstring_.177@PAGEOFF
	str	x19, [sp, #48]                  ; 8-byte Folded Spill
	mov	x0, x19
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1269:
; %bb.9:
	mov	x21, x0
Lloh1415:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.403@PAGE
Lloh1416:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.403@PAGEOFF]
Ltmp1270:
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
Ltmp1271:
; %bb.10:
	tbz	w0, #0, LBB31_14
; %bb.11:
Ltmp1272:
Lloh1417:
	adrp	x2, l__unnamed_cfstring_.177@PAGE
Lloh1418:
	add	x2, x2, l__unnamed_cfstring_.177@PAGEOFF
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1273:
; %bb.12:
Ltmp1274:
	mov	x22, x0
	mov	x1, x19
	bl	_objc_msgSend
	str	w0, [sp, #28]                   ; 4-byte Folded Spill
Ltmp1275:
; %bb.13:
	mov	x0, x22
	bl	_objc_release
	b	LBB31_15
LBB31_14:
	str	wzr, [sp, #28]                  ; 4-byte Folded Spill
LBB31_15:
	mov	x0, x21
	bl	_objc_release
Ltmp1277:
Lloh1419:
	adrp	x2, l__unnamed_cfstring_.180@PAGE
Lloh1420:
	add	x2, x2, l__unnamed_cfstring_.180@PAGEOFF
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1278:
; %bb.16:
Ltmp1279:
	mov	x21, x0
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
Ltmp1280:
; %bb.17:
	tbz	w0, #0, LBB31_21
; %bb.18:
Ltmp1281:
Lloh1421:
	adrp	x2, l__unnamed_cfstring_.180@PAGE
Lloh1422:
	add	x2, x2, l__unnamed_cfstring_.180@PAGEOFF
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1282:
; %bb.19:
Ltmp1283:
	mov	x22, x0
	mov	x1, x19
	bl	_objc_msgSend
Ltmp1284:
; %bb.20:
	str	w0, [sp, #24]                   ; 4-byte Folded Spill
	mov	x0, x22
	bl	_objc_release
	b	LBB31_22
LBB31_21:
	str	wzr, [sp, #24]                  ; 4-byte Folded Spill
LBB31_22:
	mov	x0, x21
	bl	_objc_release
Ltmp1286:
Lloh1423:
	adrp	x2, l__unnamed_cfstring_.69@PAGE
Lloh1424:
	add	x2, x2, l__unnamed_cfstring_.69@PAGEOFF
	ldr	x20, [sp, #48]                  ; 8-byte Folded Reload
	mov	x0, x20
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1287:
; %bb.23:
	mov	x19, x0
Lloh1425:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.404@PAGE
Lloh1426:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.404@PAGEOFF]
Ltmp1288:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1289:
; %bb.24:
Ltmp1290:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp1291:
; %bb.25:
	tbz	w0, #0, LBB31_28
; %bb.26:
Ltmp1292:
Lloh1427:
	adrp	x2, l__unnamed_cfstring_.69@PAGE
Lloh1428:
	add	x2, x2, l__unnamed_cfstring_.69@PAGEOFF
	mov	x0, x20
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1293:
; %bb.27:
	mov	x20, x0
	b	LBB31_29
LBB31_28:
Lloh1429:
	adrp	x20, ___NSArray0__struct@GOTPAGE
Lloh1430:
	ldr	x20, [x20, ___NSArray0__struct@GOTPAGEOFF]
LBB31_29:
	mov	x0, x19
	bl	_objc_release
	add	x0, sp, #288
	mov	w1, #1536                       ; =0x600
	bl	_bzero
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
	mov	x0, x20
	bl	_objc_retain
Lloh1431:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.406@PAGE
Lloh1432:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.406@PAGEOFF]
Ltmp1295:
	add	x2, sp, #64
	add	x3, sp, #160
	mov	x0, x20
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1296:
; %bb.30:
	mov	x26, x0
	str	x20, [sp, #56]                  ; 8-byte Folded Spill
	mov	w21, #0                         ; =0x0
	cbz	x0, LBB31_66
; %bb.31:
	ldr	x8, [sp, #80]
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.408@PAGE
	ldr	x20, [x8]
LBB31_32:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB31_33 Depth 2
	mov	x22, #0                         ; =0x0
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.408@PAGEOFF]
	str	x8, [sp, #32]                   ; 8-byte Folded Spill
LBB31_33:                               ;   Parent Loop BB31_32 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	LBB31_35
; %bb.34:                               ;   in Loop: Header=BB31_33 Depth=2
Ltmp1298:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp1299:
LBB31_35:                               ;   in Loop: Header=BB31_33 Depth=2
	cmp	w21, #63
	b.gt	LBB31_66
; %bb.36:                               ;   in Loop: Header=BB31_33 Depth=2
	ldr	x8, [sp, #72]
	add	x8, x8, x22, lsl #3
	ldr	x25, [x8]
Lloh1433:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1434:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Ltmp1300:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1301:
; %bb.37:                               ;   in Loop: Header=BB31_33 Depth=2
Ltmp1302:
	mov	x0, x25
	bl	_objc_opt_isKindOfClass
Ltmp1303:
; %bb.38:                               ;   in Loop: Header=BB31_33 Depth=2
	tbz	w0, #0, LBB31_63
; %bb.39:                               ;   in Loop: Header=BB31_33 Depth=2
	mov	x0, x25
	bl	_objc_retain
Ltmp1305:
	mov	x0, x25
	mov	x1, x24
Lloh1435:
	adrp	x2, l__unnamed_cfstring_.332@PAGE
Lloh1436:
	add	x2, x2, l__unnamed_cfstring_.332@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1306:
; %bb.40:                               ;   in Loop: Header=BB31_33 Depth=2
Ltmp1308:
	mov	x19, x0
	mov	x0, x25
	mov	x1, x24
Lloh1437:
	adrp	x2, l__unnamed_cfstring_.335@PAGE
Lloh1438:
	add	x2, x2, l__unnamed_cfstring_.335@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1309:
; %bb.41:                               ;   in Loop: Header=BB31_33 Depth=2
Ltmp1311:
	mov	x27, x0
	mov	x0, x25
	mov	x1, x24
Lloh1439:
	adrp	x2, l__unnamed_cfstring_.338@PAGE
Lloh1440:
	add	x2, x2, l__unnamed_cfstring_.338@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1312:
; %bb.42:                               ;   in Loop: Header=BB31_33 Depth=2
	mov	x28, x0
Lloh1441:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh1442:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1313:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1314:
; %bb.43:                               ;   in Loop: Header=BB31_33 Depth=2
Ltmp1315:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp1316:
; %bb.44:                               ;   in Loop: Header=BB31_33 Depth=2
	tbz	w0, #0, LBB31_59
; %bb.45:                               ;   in Loop: Header=BB31_33 Depth=2
Lloh1443:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh1444:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1317:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1318:
; %bb.46:                               ;   in Loop: Header=BB31_33 Depth=2
Ltmp1319:
	mov	x0, x27
	bl	_objc_opt_isKindOfClass
Ltmp1320:
; %bb.47:                               ;   in Loop: Header=BB31_33 Depth=2
	tbz	w0, #0, LBB31_59
; %bb.48:                               ;   in Loop: Header=BB31_33 Depth=2
Ltmp1322:
	mov	x0, x19
	ldr	x23, [sp, #32]                  ; 8-byte Folded Reload
	mov	x1, x23
	bl	_objc_msgSend
Ltmp1323:
; %bb.49:                               ;   in Loop: Header=BB31_33 Depth=2
Ltmp1325:
	mov.16b	v8, v0
	mov	x0, x27
	mov	x1, x23
	bl	_objc_msgSend
Ltmp1326:
; %bb.50:                               ;   in Loop: Header=BB31_33 Depth=2
	mov.16b	v9, v0
Lloh1445:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh1446:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1328:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1329:
; %bb.51:                               ;   in Loop: Header=BB31_33 Depth=2
Ltmp1330:
	mov	x0, x28
	bl	_objc_opt_isKindOfClass
Ltmp1331:
; %bb.52:                               ;   in Loop: Header=BB31_33 Depth=2
	fmov	d10, #24.00000000
	tbz	w0, #0, LBB31_55
; %bb.53:                               ;   in Loop: Header=BB31_33 Depth=2
Ltmp1332:
	mov	x0, x28
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1333:
; %bb.54:                               ;   in Loop: Header=BB31_33 Depth=2
	mov.16b	v10, v0
LBB31_55:                               ;   in Loop: Header=BB31_33 Depth=2
Ltmp1334:
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_point_valid
Ltmp1335:
; %bb.56:                               ;   in Loop: Header=BB31_33 Depth=2
	fmov	x8, d10
	and	x8, x8, #0x7fffffffffffffff
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x8, x9
	cset	w8, gt
	cbz	w0, LBB31_59
; %bb.57:                               ;   in Loop: Header=BB31_33 Depth=2
	tbnz	w8, #0, LBB31_59
; %bb.58:                               ;   in Loop: Header=BB31_33 Depth=2
	mov	w8, #24                         ; =0x18
	add	x9, sp, #288
	smaddl	x8, w21, w8, x9
	stp	d8, d9, [x8]
	str	d10, [x8, #16]
	add	w21, w21, #1
LBB31_59:                               ;   in Loop: Header=BB31_33 Depth=2
Ltmp1337:
	mov	x0, x28
	bl	_objc_release
Ltmp1338:
; %bb.60:                               ;   in Loop: Header=BB31_33 Depth=2
Ltmp1339:
	mov	x0, x27
	bl	_objc_release
Ltmp1340:
; %bb.61:                               ;   in Loop: Header=BB31_33 Depth=2
Ltmp1341:
	mov	x0, x19
	bl	_objc_release
Ltmp1342:
; %bb.62:                               ;   in Loop: Header=BB31_33 Depth=2
Ltmp1343:
	mov	x0, x25
	bl	_objc_release
Ltmp1344:
LBB31_63:                               ;   in Loop: Header=BB31_33 Depth=2
	add	x22, x22, #1
	cmp	x26, x22
	b.ne	LBB31_33
; %bb.64:                               ;   in Loop: Header=BB31_32 Depth=1
Ltmp1345:
	add	x2, sp, #64
	add	x3, sp, #160
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1346:
; %bb.65:                               ;   in Loop: Header=BB31_32 Depth=1
	mov	x26, x0
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.408@PAGE
	cbnz	x0, LBB31_32
LBB31_66:
Ltmp1348:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1349:
; %bb.67:
Ltmp1350:
	bl	_tg_check_failures
Ltmp1351:
; %bb.68:
Lloh1447:
	adrp	x8, __MergedGlobals@PAGE
Lloh1448:
	add	x8, x8, __MergedGlobals@PAGEOFF
	add	x9, x8, #4
	stlr	wzr, [x9]
	stlr	wzr, [x8]
Ltmp1352:
Lloh1449:
	adrp	x0, _gLock@PAGE
Lloh1450:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1353:
; %bb.69:
	adrp	x8, _gState@PAGE+2504
	strb	wzr, [x8, _gState@PAGEOFF+2504]
Ltmp1354:
Lloh1451:
	adrp	x0, _gLock@PAGE
Lloh1452:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1355:
; %bb.70:
Ltmp1356:
	bl	_tg_drop_stale_window_if_needed
Ltmp1357:
; %bb.71:
Ltmp1358:
	bl	_tg_refresh_geometry
Ltmp1359:
; %bb.72:
Ltmp1360:
Lloh1453:
	adrp	x0, _gLock@PAGE
Lloh1454:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1361:
; %bb.73:
Lloh1455:
	adrp	x8, _gState@PAGE+2424
Lloh1456:
	add	x8, x8, _gState@PAGEOFF+2424
	ldr	w9, [x8]
	cmp	w9, #0
	movi.2d	v0, #0000000000000000
	ldp	d1, d2, [x8, #16]
	fcsel	d8, d0, d1, eq
	fcsel	d9, d0, d2, eq
	cmp	w21, #1
	b.lt	LBB31_77
; %bb.74:
	mov	w20, w21
	add	x19, sp, #288
LBB31_75:                               ; =>This Inner Loop Header: Depth=1
Ltmp1363:
	mov	x0, x19
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_validate_circle
Ltmp1364:
; %bb.76:                               ;   in Loop: Header=BB31_75 Depth=1
	add	x19, x19, #24
	subs	x20, x20, #1
	b.ne	LBB31_75
LBB31_77:
	adrp	x8, _gScriptOwned@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gScriptOwned@PAGEOFF]
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	cbz	x0, LBB31_79
; %bb.78:
Lloh1457:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.410@PAGE
Lloh1458:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.410@PAGEOFF]
Ltmp1366:
	bl	_objc_msgSend
Ltmp1367:
	b	LBB31_80
LBB31_79:
Lloh1459:
	adrp	x0, l__unnamed_cfstring_.365@PAGE
Lloh1460:
	add	x0, x0, l__unnamed_cfstring_.365@PAGEOFF
LBB31_80:
	cmp	w21, #0
	cset	w19, gt
	adrp	x9, _gScriptOwner@PAGE
	ldr	x8, [x9, _gScriptOwner@PAGEOFF]
	str	x0, [x9, _gScriptOwner@PAGEOFF]
Ltmp1368:
	mov	x0, x8
	bl	_objc_release
Ltmp1369:
; %bb.81:
Lloh1461:
	adrp	x8, _gState@PAGE
Lloh1462:
	add	x8, x8, _gState@PAGEOFF
	ldp	w9, w10, [sp, #24]              ; 8-byte Folded Reload
	strb	w10, [x8]
	strb	w9, [x8, #1]
	cbz	w19, LBB31_83
; %bb.82:
	mov	w8, #24                         ; =0x18
	umull	x2, w21, w8
Lloh1463:
	adrp	x0, _gState@PAGE+40
Lloh1464:
	add	x0, x0, _gState@PAGEOFF+40
	add	x1, sp, #288
	mov	w3, #2472                       ; =0x9a8
	bl	___memcpy_chk
LBB31_83:
	adrp	x8, _gState@PAGE+1576
	str	w21, [x8, _gState@PAGEOFF+1576]
Ltmp1370:
Lloh1465:
	adrp	x0, _gLock@PAGE
Lloh1466:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1371:
; %bb.84:
Ltmp1372:
	bl	_tg_apply_effective_state
Ltmp1373:
; %bb.85:
Ltmp1374:
	bl	_touchguard_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1375:
; %bb.86:
Ltmp1392:
	mov	x21, x0
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1393:
LBB31_87:
Ltmp1394:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1395:
; %bb.88:
Ltmp1396:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1397:
; %bb.89:
	ldur	x8, [x29, #-128]
Lloh1467:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1468:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1469:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB31_91
; %bb.90:
	mov	x0, x21
	add	sp, sp, #1840
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp], #128            ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1951
	brk	#0xc471
Ltmp1951:
	b	_objc_autoreleaseReturnValue
LBB31_91:
	bl	___stack_chk_fail
LBB31_92:
Ltmp1347:
	b	LBB31_109
LBB31_93:
Ltmp1297:
	b	LBB31_109
LBB31_94:
Ltmp1267:
	str	x19, [sp, #48]                  ; 8-byte Folded Spill
	mov	x19, x0
	cbnz	w1, LBB31_110
	b	LBB31_121
LBB31_95:
Ltmp1327:
	b	LBB31_109
LBB31_96:
Ltmp1324:
	b	LBB31_109
LBB31_97:
Ltmp1285:
	b	LBB31_107
LBB31_98:
Ltmp1276:
	b	LBB31_107
LBB31_99:
Ltmp1294:
	b	LBB31_107
LBB31_100:
Ltmp1376:
	b	LBB31_107
LBB31_101:
Ltmp1362:
	b	LBB31_107
LBB31_102:
Ltmp1336:
	b	LBB31_107
LBB31_103:
Ltmp1307:
	b	LBB31_109
LBB31_104:
Ltmp1310:
	b	LBB31_109
LBB31_105:
Ltmp1365:
	b	LBB31_109
LBB31_106:
Ltmp1321:
LBB31_107:
	mov	x19, x0
	b	LBB31_110
LBB31_108:
Ltmp1304:
LBB31_109:
	mov	x19, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
LBB31_110:
	cmp	w1, #1
	b.ne	LBB31_121
; %bb.111:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1470:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1471:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1377:
	str	x19, [sp]
Lloh1472:
	adrp	x2, l__unnamed_cfstring_.413@PAGE
Lloh1473:
	add	x2, x2, l__unnamed_cfstring_.413@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1378:
; %bb.112:
Ltmp1379:
	mov	x22, x0
	bl	_tg_enter_failsafe
Ltmp1380:
; %bb.113:
Ltmp1381:
	mov	x0, x22
	bl	_objc_release
Ltmp1382:
; %bb.114:
Lloh1474:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh1475:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh1476:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1477:
	ldr	x10, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1478:
	adrp	x9, l__unnamed_cfstring_.60@PAGE
Lloh1479:
	add	x9, x9, l__unnamed_cfstring_.60@PAGEOFF
	str	x8, [sp, #128]
	stp	x9, x10, [sp, #136]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp1383:
	str	x19, [sp]
Lloh1480:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh1481:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1384:
; %bb.115:
	mov	x22, x0
	str	x0, [sp, #152]
Lloh1482:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1483:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1484:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1485:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp1385:
	add	x2, sp, #144
	add	x3, sp, #128
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1386:
; %bb.116:
Ltmp1388:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Ltmp1389:
; %bb.117:
Ltmp1390:
	mov	x0, x19
	bl	_objc_release
Ltmp1391:
; %bb.118:
	bl	_objc_end_catch
	b	LBB31_87
LBB31_119:
Ltmp1387:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB31_121
LBB31_120:
Ltmp1398:
	mov	x19, x0
LBB31_121:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1394, Lloh1395, Lloh1396
	.loh AdrpLdrGotLdr	Lloh1400, Lloh1401, Lloh1402
	.loh AdrpLdrGotLdr	Lloh1397, Lloh1398, Lloh1399
	.loh AdrpAdd	Lloh1403, Lloh1404
	.loh AdrpAdd	Lloh1405, Lloh1406
	.loh AdrpLdr	Lloh1407, Lloh1408
	.loh AdrpLdrGot	Lloh1409, Lloh1410
	.loh AdrpAdd	Lloh1413, Lloh1414
	.loh AdrpLdr	Lloh1411, Lloh1412
	.loh AdrpLdr	Lloh1415, Lloh1416
	.loh AdrpAdd	Lloh1417, Lloh1418
	.loh AdrpAdd	Lloh1419, Lloh1420
	.loh AdrpAdd	Lloh1421, Lloh1422
	.loh AdrpAdd	Lloh1423, Lloh1424
	.loh AdrpLdr	Lloh1425, Lloh1426
	.loh AdrpAdd	Lloh1427, Lloh1428
	.loh AdrpLdrGot	Lloh1429, Lloh1430
	.loh AdrpLdr	Lloh1431, Lloh1432
	.loh AdrpLdr	Lloh1433, Lloh1434
	.loh AdrpAdd	Lloh1435, Lloh1436
	.loh AdrpAdd	Lloh1437, Lloh1438
	.loh AdrpAdd	Lloh1439, Lloh1440
	.loh AdrpLdr	Lloh1441, Lloh1442
	.loh AdrpLdr	Lloh1443, Lloh1444
	.loh AdrpLdr	Lloh1445, Lloh1446
	.loh AdrpAdd	Lloh1449, Lloh1450
	.loh AdrpAdd	Lloh1447, Lloh1448
	.loh AdrpAdd	Lloh1451, Lloh1452
	.loh AdrpAdd	Lloh1453, Lloh1454
	.loh AdrpAdd	Lloh1455, Lloh1456
	.loh AdrpLdr	Lloh1457, Lloh1458
	.loh AdrpAdd	Lloh1459, Lloh1460
	.loh AdrpAdd	Lloh1461, Lloh1462
	.loh AdrpAdd	Lloh1463, Lloh1464
	.loh AdrpAdd	Lloh1465, Lloh1466
	.loh AdrpLdrGotLdr	Lloh1467, Lloh1468, Lloh1469
	.loh AdrpAdd	Lloh1472, Lloh1473
	.loh AdrpLdr	Lloh1470, Lloh1471
	.loh AdrpAdd	Lloh1480, Lloh1481
	.loh AdrpAdd	Lloh1478, Lloh1479
	.loh AdrpAdrp	Lloh1476, Lloh1478
	.loh AdrpLdrGot	Lloh1476, Lloh1477
	.loh AdrpAdd	Lloh1474, Lloh1475
	.loh AdrpLdr	Lloh1484, Lloh1485
	.loh AdrpAdrp	Lloh1482, Lloh1484
	.loh AdrpLdr	Lloh1482, Lloh1483
Lfunc_end21:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table31:
Lexception21:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase21-Lttbaseref21
Lttbaseref21:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end21-Lcst_begin21
Lcst_begin21:
	.uleb128 Lfunc_begin21-Lfunc_begin21    ; >> Call Site 1 <<
	.uleb128 Ltmp1263-Lfunc_begin21         ;   Call between Lfunc_begin21 and Ltmp1263
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1263-Lfunc_begin21         ; >> Call Site 2 <<
	.uleb128 Ltmp1266-Ltmp1263              ;   Call between Ltmp1263 and Ltmp1266
	.uleb128 Ltmp1267-Lfunc_begin21         ;     jumps to Ltmp1267
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1266-Lfunc_begin21         ; >> Call Site 3 <<
	.uleb128 Ltmp1268-Ltmp1266              ;   Call between Ltmp1266 and Ltmp1268
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1268-Lfunc_begin21         ; >> Call Site 4 <<
	.uleb128 Ltmp1275-Ltmp1268              ;   Call between Ltmp1268 and Ltmp1275
	.uleb128 Ltmp1276-Lfunc_begin21         ;     jumps to Ltmp1276
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1275-Lfunc_begin21         ; >> Call Site 5 <<
	.uleb128 Ltmp1277-Ltmp1275              ;   Call between Ltmp1275 and Ltmp1277
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1277-Lfunc_begin21         ; >> Call Site 6 <<
	.uleb128 Ltmp1284-Ltmp1277              ;   Call between Ltmp1277 and Ltmp1284
	.uleb128 Ltmp1285-Lfunc_begin21         ;     jumps to Ltmp1285
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1284-Lfunc_begin21         ; >> Call Site 7 <<
	.uleb128 Ltmp1286-Ltmp1284              ;   Call between Ltmp1284 and Ltmp1286
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1286-Lfunc_begin21         ; >> Call Site 8 <<
	.uleb128 Ltmp1293-Ltmp1286              ;   Call between Ltmp1286 and Ltmp1293
	.uleb128 Ltmp1294-Lfunc_begin21         ;     jumps to Ltmp1294
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1293-Lfunc_begin21         ; >> Call Site 9 <<
	.uleb128 Ltmp1295-Ltmp1293              ;   Call between Ltmp1293 and Ltmp1295
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1295-Lfunc_begin21         ; >> Call Site 10 <<
	.uleb128 Ltmp1296-Ltmp1295              ;   Call between Ltmp1295 and Ltmp1296
	.uleb128 Ltmp1297-Lfunc_begin21         ;     jumps to Ltmp1297
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1298-Lfunc_begin21         ; >> Call Site 11 <<
	.uleb128 Ltmp1303-Ltmp1298              ;   Call between Ltmp1298 and Ltmp1303
	.uleb128 Ltmp1304-Lfunc_begin21         ;     jumps to Ltmp1304
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1303-Lfunc_begin21         ; >> Call Site 12 <<
	.uleb128 Ltmp1305-Ltmp1303              ;   Call between Ltmp1303 and Ltmp1305
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1305-Lfunc_begin21         ; >> Call Site 13 <<
	.uleb128 Ltmp1306-Ltmp1305              ;   Call between Ltmp1305 and Ltmp1306
	.uleb128 Ltmp1307-Lfunc_begin21         ;     jumps to Ltmp1307
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1308-Lfunc_begin21         ; >> Call Site 14 <<
	.uleb128 Ltmp1309-Ltmp1308              ;   Call between Ltmp1308 and Ltmp1309
	.uleb128 Ltmp1310-Lfunc_begin21         ;     jumps to Ltmp1310
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1311-Lfunc_begin21         ; >> Call Site 15 <<
	.uleb128 Ltmp1320-Ltmp1311              ;   Call between Ltmp1311 and Ltmp1320
	.uleb128 Ltmp1321-Lfunc_begin21         ;     jumps to Ltmp1321
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1322-Lfunc_begin21         ; >> Call Site 16 <<
	.uleb128 Ltmp1323-Ltmp1322              ;   Call between Ltmp1322 and Ltmp1323
	.uleb128 Ltmp1324-Lfunc_begin21         ;     jumps to Ltmp1324
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1325-Lfunc_begin21         ; >> Call Site 17 <<
	.uleb128 Ltmp1326-Ltmp1325              ;   Call between Ltmp1325 and Ltmp1326
	.uleb128 Ltmp1327-Lfunc_begin21         ;     jumps to Ltmp1327
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1328-Lfunc_begin21         ; >> Call Site 18 <<
	.uleb128 Ltmp1335-Ltmp1328              ;   Call between Ltmp1328 and Ltmp1335
	.uleb128 Ltmp1336-Lfunc_begin21         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1337-Lfunc_begin21         ; >> Call Site 19 <<
	.uleb128 Ltmp1344-Ltmp1337              ;   Call between Ltmp1337 and Ltmp1344
	.uleb128 Ltmp1398-Lfunc_begin21         ;     jumps to Ltmp1398
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1345-Lfunc_begin21         ; >> Call Site 20 <<
	.uleb128 Ltmp1346-Ltmp1345              ;   Call between Ltmp1345 and Ltmp1346
	.uleb128 Ltmp1347-Lfunc_begin21         ;     jumps to Ltmp1347
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1348-Lfunc_begin21         ; >> Call Site 21 <<
	.uleb128 Ltmp1349-Ltmp1348              ;   Call between Ltmp1348 and Ltmp1349
	.uleb128 Ltmp1398-Lfunc_begin21         ;     jumps to Ltmp1398
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1350-Lfunc_begin21         ; >> Call Site 22 <<
	.uleb128 Ltmp1361-Ltmp1350              ;   Call between Ltmp1350 and Ltmp1361
	.uleb128 Ltmp1362-Lfunc_begin21         ;     jumps to Ltmp1362
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1363-Lfunc_begin21         ; >> Call Site 23 <<
	.uleb128 Ltmp1364-Ltmp1363              ;   Call between Ltmp1363 and Ltmp1364
	.uleb128 Ltmp1365-Lfunc_begin21         ;     jumps to Ltmp1365
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1366-Lfunc_begin21         ; >> Call Site 24 <<
	.uleb128 Ltmp1367-Ltmp1366              ;   Call between Ltmp1366 and Ltmp1367
	.uleb128 Ltmp1376-Lfunc_begin21         ;     jumps to Ltmp1376
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1368-Lfunc_begin21         ; >> Call Site 25 <<
	.uleb128 Ltmp1369-Ltmp1368              ;   Call between Ltmp1368 and Ltmp1369
	.uleb128 Ltmp1398-Lfunc_begin21         ;     jumps to Ltmp1398
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1370-Lfunc_begin21         ; >> Call Site 26 <<
	.uleb128 Ltmp1375-Ltmp1370              ;   Call between Ltmp1370 and Ltmp1375
	.uleb128 Ltmp1376-Lfunc_begin21         ;     jumps to Ltmp1376
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1392-Lfunc_begin21         ; >> Call Site 27 <<
	.uleb128 Ltmp1397-Ltmp1392              ;   Call between Ltmp1392 and Ltmp1397
	.uleb128 Ltmp1398-Lfunc_begin21         ;     jumps to Ltmp1398
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1397-Lfunc_begin21         ; >> Call Site 28 <<
	.uleb128 Ltmp1377-Ltmp1397              ;   Call between Ltmp1397 and Ltmp1377
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1377-Lfunc_begin21         ; >> Call Site 29 <<
	.uleb128 Ltmp1380-Ltmp1377              ;   Call between Ltmp1377 and Ltmp1380
	.uleb128 Ltmp1387-Lfunc_begin21         ;     jumps to Ltmp1387
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1381-Lfunc_begin21         ; >> Call Site 30 <<
	.uleb128 Ltmp1382-Ltmp1381              ;   Call between Ltmp1381 and Ltmp1382
	.uleb128 Ltmp1398-Lfunc_begin21         ;     jumps to Ltmp1398
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1383-Lfunc_begin21         ; >> Call Site 31 <<
	.uleb128 Ltmp1386-Ltmp1383              ;   Call between Ltmp1383 and Ltmp1386
	.uleb128 Ltmp1387-Lfunc_begin21         ;     jumps to Ltmp1387
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1388-Lfunc_begin21         ; >> Call Site 32 <<
	.uleb128 Ltmp1391-Ltmp1388              ;   Call between Ltmp1388 and Ltmp1391
	.uleb128 Ltmp1398-Lfunc_begin21         ;     jumps to Ltmp1398
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1391-Lfunc_begin21         ; >> Call Site 33 <<
	.uleb128 Lfunc_end21-Ltmp1391           ;   Call between Ltmp1391 and Lfunc_end21
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end21:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1952:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1952
Lttbase21:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_apply_effective_state
_tg_apply_effective_state:              ; @tg_apply_effective_state
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
Lloh1486:
	adrp	x0, _gLock@PAGE
Lloh1487:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Lloh1488:
	adrp	x8, _gState@PAGE+2380
Lloh1489:
	add	x8, x8, _gState@PAGEOFF+2380
	ldrb	w9, [x8, #124]
	cmp	w9, #0
	mov	w10, #2                         ; =0x2
	csel	w19, wzr, w10, ne
	tbnz	w9, #0, LBB32_3
; %bb.1:
	ldrb	w8, [x8]
	tbnz	w8, #0, LBB32_3
; %bb.2:
Lloh1490:
	adrp	x8, _gState@PAGE
Lloh1491:
	add	x8, x8, _gState@PAGEOFF
	ldrb	w9, [x8]
	ldr	w8, [x8, #1576]
	cmp	w8, #0
	csel	w19, wzr, w9, le
LBB32_3:
	adrp	x8, _gState@PAGE+2376
	str	w19, [x8, _gState@PAGEOFF+2376]
Lloh1492:
	adrp	x0, _gLock@PAGE
Lloh1493:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	mov	x0, x19
	bl	_tg_sync_window
	bl	_tg_schedule_rings
Lloh1494:
	adrp	x8, _g_inj_sbpid@GOTPAGE
Lloh1495:
	ldr	x8, [x8, _g_inj_sbpid@GOTPAGEOFF]
Lloh1496:
	ldr	x8, [x8]
	adrp	x9, _gAppliedSBpid@PAGE
	str	x8, [x9, _gAppliedSBpid@PAGEOFF]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh1488, Lloh1489
	.loh AdrpAdd	Lloh1486, Lloh1487
	.loh AdrpAdd	Lloh1490, Lloh1491
	.loh AdrpLdrGotLdr	Lloh1494, Lloh1495, Lloh1496
	.loh AdrpAdd	Lloh1492, Lloh1493
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function touchguard_primitive_start_recording
lCPI33_0:
	.quad	0x4082c00000000000              ; double 600
lCPI33_1:
	.quad	0x41cdcd6500000000              ; double 1.0E+9
lCPI33_2:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_primitive_start_recording
	.p2align	2
_touchguard_primitive_start_recording:  ; @touchguard_primitive_start_recording
Lfunc_begin22:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception22
; %bb.0:
	pacibsp
	sub	sp, sp, #304
	stp	d9, d8, [sp, #224]              ; 16-byte Folded Spill
	stp	x24, x23, [sp, #240]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #256]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #272]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #288]            ; 16-byte Folded Spill
	add	x29, sp, #288
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset b8, -72
	.cfi_offset b9, -80
Lloh1497:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1498:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1499:
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB33_3
; %bb.1:
Lloh1500:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1501:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1502:
	ldr	w8, [x8]
Lloh1503:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1504:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1505:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB33_6
; %bb.2:
Lloh1506:
	adrp	x20, l__unnamed_nsdictionary_.424@PAGE
Lloh1507:
	add	x20, x20, l__unnamed_nsdictionary_.424@PAGEOFF
	b	LBB33_4
LBB33_3:
Lloh1508:
	adrp	x20, l__unnamed_nsdictionary_.417@PAGE
Lloh1509:
	add	x20, x20, l__unnamed_nsdictionary_.417@PAGEOFF
LBB33_4:
	ldur	x8, [x29, #-72]
Lloh1510:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1511:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1512:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB33_39
; %bb.5:
	mov	x0, x20
	ldp	x29, x30, [sp, #288]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #272]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #256]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #240]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #224]              ; 16-byte Folded Reload
	add	sp, sp, #304
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1953
	brk	#0xc471
Ltmp1953:
	b	_objc_autoreleaseReturnValue
LBB33_6:
Ltmp1399:
	mov.16b	v8, v0
	bl	_tg_check_failures
Ltmp1400:
; %bb.7:
Ltmp1401:
	bl	_tg_drop_stale_window_if_needed
Ltmp1402:
; %bb.8:
	fmov	x8, d8
	and	x9, x8, #0x7fffffffffffffff
	mov	x10, #-4503599627370496         ; =0xfff0000000000000
	add	x9, x9, x10
	lsr	x9, x9, #53
	sub	x10, x8, #1
	cmn	x8, #1
	mov	w8, #1023                       ; =0x3ff
	ccmp	x9, x8, #2, gt
	mov	x8, #4503599627370495           ; =0xfffffffffffff
	ccmp	x10, x8, #0, hs
	frinta	d0, d8
	mov	x8, #4633641066610819072        ; =0x404e000000000000
	fmov	d1, x8
	fcsel	d0, d0, d1, lo
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
Lloh1513:
	adrp	x9, lCPI33_0@PAGE
Lloh1514:
	ldr	d1, [x9, lCPI33_0@PAGEOFF]
	fcmp	d0, d1
	fcsel	d1, d1, d0, gt
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x8, x9
	fmov	d2, #5.00000000
	fccmp	d0, d2, #8, le
	fcsel	d8, d2, d1, mi
Ltmp1404:
Lloh1515:
	adrp	x0, _gLock@PAGE
Lloh1516:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1405:
; %bb.9:
	adrp	x19, _gPoints@PAGE
	ldr	x8, [x19, _gPoints@PAGEOFF]
	cbnz	x8, LBB33_11
; %bb.10:
	mov	w0, #8192                       ; =0x2000
	mov	w1, #16                         ; =0x10
	bl	_calloc
	str	x0, [x19, _gPoints@PAGEOFF]
	cbz	x0, LBB33_38
LBB33_11:
Lloh1517:
	adrp	x8, _gPointCount@PAGE
	str	wzr, [x8, _gPointCount@PAGEOFF]
Lloh1518:
	adrp	x8, _gState@PAGE+2380
Lloh1519:
	add	x8, x8, _gState@PAGEOFF+2380
	stur	xzr, [x8, #36]
	stur	xzr, [x8, #28]
	mov	w9, #1                          ; =0x1
	strb	w9, [x8]
Ltmp1406:
	bl	_CACurrentMediaTime
Ltmp1407:
; %bb.12:
Lloh1520:
	adrp	x8, _gState@PAGE+2376
Lloh1521:
	add	x8, x8, _gState@PAGEOFF+2376
	fadd	d1, d8, d0
	stp	d0, d1, [x8, #16]
	ldr	w9, [x8, #8]
	add	w21, w9, #1
	str	w21, [x8, #8]
	ldrb	w9, [x8, #128]
	cmp	w9, #0
	mov	w10, #2                         ; =0x2
	csel	w10, wzr, w10, ne
	str	w10, [x8]
	eor	w20, w9, #0x1
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	w20, [x8, _gPrimitiveRecording@PAGEOFF]
LBB33_13:
Ltmp1408:
Lloh1522:
	adrp	x0, _gLock@PAGE
Lloh1523:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1409:
; %bb.14:
	ldr	x8, [x19, _gPoints@PAGEOFF]
	cbz	x8, LBB33_29
; %bb.15:
	tbz	w20, #0, LBB33_30
; %bb.16:
Ltmp1416:
	bl	_tg_window_ensure
Ltmp1417:
; %bb.17:
	tbz	w0, #0, LBB33_33
; %bb.18:
Ltmp1426:
	mov	w0, #1                          ; =0x1
	bl	_tg_window_show
Ltmp1427:
; %bb.19:
Ltmp1428:
	bl	_tg_start_timer
Ltmp1429:
; %bb.20:
Ltmp1430:
	bl	_tg_schedule_rings
Ltmp1431:
; %bb.21:
	adrp	x22, _gScriptOwner@PAGE
	ldr	x8, [x22, _gScriptOwner@PAGEOFF]
Lloh1524:
	adrp	x23, l__unnamed_cfstring_.365@PAGE
Lloh1525:
	add	x23, x23, l__unnamed_cfstring_.365@PAGEOFF
	cmp	x8, #0
	csel	x8, x23, x8, eq
Ltmp1432:
	str	x8, [sp, #8]
	str	d8, [sp]
Lloh1526:
	adrp	x0, l__unnamed_cfstring_.434@PAGE
Lloh1527:
	add	x0, x0, l__unnamed_cfstring_.434@PAGEOFF
	bl	_rl_log
Ltmp1433:
; %bb.22:
Lloh1528:
	adrp	x8, lCPI33_1@PAGE
Lloh1529:
	ldr	d0, [x8, lCPI33_1@PAGEOFF]
	fmul	d0, d8, d0
	fcvtzs	x1, d0
	mov	x0, #0                          ; =0x0
	bl	_dispatch_time
	mov	x20, x0
Ltmp1434:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1435:
; %bb.23:
	mov	x19, x0
	add	x8, sp, #24
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #24]
Lloh1530:
	adrp	x9, lCPI33_2@PAGE
Lloh1531:
	ldr	d0, [x9, lCPI33_2@PAGEOFF]
	str	d0, [sp, #32]
	add	x8, x8, #16
Lloh1532:
	adrp	x9, "___block_descriptor_44_e5_v8?0l"@PAGE
Lloh1533:
	add	x9, x9, "___block_descriptor_44_e5_v8?0l"@PAGEOFF
	adrp	x16, ___touchguard_primitive_start_recording_block_invoke@PAGE
	add	x16, x16, ___touchguard_primitive_start_recording_block_invoke@PAGEOFF
	pacia	x16, x8
	stp	x16, x9, [sp, #40]
	str	w21, [sp, #64]
	str	d8, [sp, #56]
Ltmp1436:
	add	x0, sp, #24
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1437:
; %bb.24:
	mov	x21, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	bl	_dispatch_after
Ltmp1438:
	mov	x0, x21
	bl	_objc_release
Ltmp1439:
; %bb.25:
Ltmp1440:
	mov	x0, x19
	bl	_objc_release
Ltmp1441:
; %bb.26:
Lloh1534:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh1535:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh1536:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh1537:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
	str	x9, [sp, #128]
Lloh1538:
	adrp	x9, l__unnamed_cfstring_.443@PAGE
Lloh1539:
	add	x9, x9, l__unnamed_cfstring_.443@PAGEOFF
	stp	x8, x9, [sp, #104]
Lloh1540:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh1541:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1542:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.243@PAGE
Lloh1543:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.243@PAGEOFF]
Ltmp1442:
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1443:
; %bb.27:
	mov	x19, x0
Lloh1544:
	adrp	x8, l__unnamed_cfstring_.446@PAGE
Lloh1545:
	add	x8, x8, l__unnamed_cfstring_.446@PAGEOFF
	str	x8, [sp, #120]
	ldr	x8, [x22, _gScriptOwner@PAGEOFF]
	cmp	x8, #0
	csel	x8, x23, x8, eq
	stp	x0, x8, [sp, #136]
Lloh1546:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1547:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1548:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1549:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp1444:
	add	x2, sp, #128
	add	x3, sp, #104
	mov	w4, #3                          ; =0x3
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1445:
; %bb.28:
Ltmp1466:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
Ltmp1467:
	b	LBB33_4
LBB33_29:
Lloh1550:
	adrp	x20, l__unnamed_nsdictionary_.428@PAGE
Lloh1551:
	add	x20, x20, l__unnamed_nsdictionary_.428@PAGEOFF
	b	LBB33_4
LBB33_30:
Ltmp1410:
Lloh1552:
	adrp	x0, _gLock@PAGE
Lloh1553:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1411:
; %bb.31:
Lloh1554:
	adrp	x8, _gState@PAGE+2376
Lloh1555:
	add	x8, x8, _gState@PAGEOFF+2376
	strb	wzr, [x8, #4]
	ldr	w9, [x8, #8]
	add	w9, w9, #1
	str	w9, [x8, #8]
	str	wzr, [x8]
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Ltmp1412:
Lloh1556:
	adrp	x0, _gLock@PAGE
Lloh1557:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1413:
; %bb.32:
Lloh1558:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh1559:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh1560:
	adrp	x9, l__unnamed_cfstring_.60@PAGE
Lloh1561:
	add	x9, x9, l__unnamed_cfstring_.60@PAGEOFF
	stp	x8, x9, [x29, #-104]
Lloh1562:
	adrp	x8, _gLastError@PAGE
Lloh1563:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh1564:
	adrp	x9, l__unnamed_cfstring_.431@PAGE
Lloh1565:
	add	x9, x9, l__unnamed_cfstring_.431@PAGEOFF
	cmp	x8, #0
	csel	x8, x9, x8, eq
Lloh1566:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1567:
	ldr	x9, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
	stp	x9, x8, [x29, #-88]
Lloh1568:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1569:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1570:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1571:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp1414:
	sub	x2, x29, #88
	sub	x3, x29, #104
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1415:
	b	LBB33_37
LBB33_33:
Ltmp1418:
Lloh1572:
	adrp	x0, _gLock@PAGE
Lloh1573:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1419:
; %bb.34:
Lloh1574:
	adrp	x8, _gState@PAGE+2376
Lloh1575:
	add	x8, x8, _gState@PAGEOFF+2376
	strb	wzr, [x8, #4]
	ldr	w9, [x8, #8]
	add	w9, w9, #1
	str	w9, [x8, #8]
	str	wzr, [x8]
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Ltmp1420:
Lloh1576:
	adrp	x0, _gLock@PAGE
Lloh1577:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1421:
; %bb.35:
	adrp	x19, _gLastError@PAGE
	ldr	x8, [x19, _gLastError@PAGEOFF]
Lloh1578:
	adrp	x9, l__unnamed_cfstring_.27@PAGE
Lloh1579:
	add	x9, x9, l__unnamed_cfstring_.27@PAGEOFF
	cmp	x8, #0
	csel	x0, x9, x8, eq
Ltmp1422:
	bl	_tg_enter_failsafe
Ltmp1423:
; %bb.36:
Lloh1580:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh1581:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh1582:
	adrp	x9, l__unnamed_cfstring_.60@PAGE
Lloh1583:
	add	x9, x9, l__unnamed_cfstring_.60@PAGEOFF
	stp	x8, x9, [x29, #-136]
	ldr	x8, [x19, _gLastError@PAGEOFF]
Lloh1584:
	adrp	x9, l__unnamed_cfstring_.30@PAGE
Lloh1585:
	add	x9, x9, l__unnamed_cfstring_.30@PAGEOFF
	cmp	x8, #0
	csel	x8, x9, x8, eq
Lloh1586:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1587:
	ldr	x9, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
	stp	x9, x8, [x29, #-120]
Lloh1588:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1589:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1590:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1591:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp1424:
	sub	x2, x29, #120
	sub	x3, x29, #136
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1425:
LBB33_37:
	mov	x20, x0
	b	LBB33_4
LBB33_38:
	mov	w21, #0                         ; =0x0
	mov	w20, #0                         ; =0x0
	b	LBB33_13
LBB33_39:
	bl	___stack_chk_fail
LBB33_40:
Ltmp1403:
	mov	x19, x0
	cbnz	w1, LBB33_42
	b	LBB33_55
LBB33_41:
Ltmp1446:
	mov	x19, x0
LBB33_42:
	cmp	w1, #1
	b.ne	LBB33_55
; %bb.43:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Ltmp1447:
Lloh1592:
	adrp	x0, _gLock@PAGE
Lloh1593:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1448:
; %bb.44:
Lloh1594:
	adrp	x8, _gState@PAGE+2376
Lloh1595:
	add	x8, x8, _gState@PAGEOFF+2376
	strb	wzr, [x8, #4]
	str	wzr, [x8]
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Ltmp1449:
Lloh1596:
	adrp	x0, _gLock@PAGE
Lloh1597:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1450:
; %bb.45:
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1598:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1599:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1451:
	str	x19, [sp]
Lloh1600:
	adrp	x2, l__unnamed_cfstring_.449@PAGE
Lloh1601:
	add	x2, x2, l__unnamed_cfstring_.449@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1452:
; %bb.46:
Ltmp1453:
	mov	x21, x0
	bl	_tg_enter_failsafe
Ltmp1454:
; %bb.47:
Ltmp1455:
	mov	x0, x21
	bl	_objc_release
Ltmp1456:
; %bb.48:
Lloh1602:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh1603:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh1604:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1605:
	ldr	x10, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1606:
	adrp	x9, l__unnamed_cfstring_.60@PAGE
Lloh1607:
	add	x9, x9, l__unnamed_cfstring_.60@PAGEOFF
	str	x8, [sp, #72]
	stp	x9, x10, [sp, #80]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp1457:
	str	x19, [sp]
Lloh1608:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh1609:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1458:
; %bb.49:
	mov	x21, x0
	str	x0, [sp, #96]
Lloh1610:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1611:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1612:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1613:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp1459:
	add	x2, sp, #88
	add	x3, sp, #72
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1460:
; %bb.50:
Ltmp1462:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1463:
; %bb.51:
Ltmp1464:
	mov	x0, x19
	bl	_objc_release
Ltmp1465:
; %bb.52:
	bl	_objc_end_catch
	b	LBB33_4
LBB33_53:
Ltmp1461:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB33_55
LBB33_54:
Ltmp1468:
	mov	x19, x0
LBB33_55:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1497, Lloh1498, Lloh1499
	.loh AdrpLdrGotLdr	Lloh1503, Lloh1504, Lloh1505
	.loh AdrpLdrGotLdr	Lloh1500, Lloh1501, Lloh1502
	.loh AdrpAdd	Lloh1506, Lloh1507
	.loh AdrpAdd	Lloh1508, Lloh1509
	.loh AdrpLdrGotLdr	Lloh1510, Lloh1511, Lloh1512
	.loh AdrpAdd	Lloh1515, Lloh1516
	.loh AdrpLdr	Lloh1513, Lloh1514
	.loh AdrpAdd	Lloh1518, Lloh1519
	.loh AdrpAdrp	Lloh1517, Lloh1518
	.loh AdrpAdd	Lloh1520, Lloh1521
	.loh AdrpAdd	Lloh1522, Lloh1523
	.loh AdrpAdd	Lloh1526, Lloh1527
	.loh AdrpAdd	Lloh1524, Lloh1525
	.loh AdrpLdr	Lloh1528, Lloh1529
	.loh AdrpAdd	Lloh1532, Lloh1533
	.loh AdrpAdrp	Lloh1530, Lloh1532
	.loh AdrpLdr	Lloh1530, Lloh1531
	.loh AdrpLdr	Lloh1542, Lloh1543
	.loh AdrpAdrp	Lloh1540, Lloh1542
	.loh AdrpLdr	Lloh1540, Lloh1541
	.loh AdrpAdd	Lloh1538, Lloh1539
	.loh AdrpLdrGot	Lloh1536, Lloh1537
	.loh AdrpAdd	Lloh1534, Lloh1535
	.loh AdrpLdr	Lloh1548, Lloh1549
	.loh AdrpAdrp	Lloh1546, Lloh1548
	.loh AdrpLdr	Lloh1546, Lloh1547
	.loh AdrpAdd	Lloh1544, Lloh1545
	.loh AdrpAdd	Lloh1550, Lloh1551
	.loh AdrpAdd	Lloh1552, Lloh1553
	.loh AdrpAdd	Lloh1556, Lloh1557
	.loh AdrpAdd	Lloh1554, Lloh1555
	.loh AdrpLdr	Lloh1570, Lloh1571
	.loh AdrpAdrp	Lloh1568, Lloh1570
	.loh AdrpLdr	Lloh1568, Lloh1569
	.loh AdrpLdrGot	Lloh1566, Lloh1567
	.loh AdrpAdd	Lloh1564, Lloh1565
	.loh AdrpLdr	Lloh1562, Lloh1563
	.loh AdrpAdd	Lloh1560, Lloh1561
	.loh AdrpAdd	Lloh1558, Lloh1559
	.loh AdrpAdd	Lloh1572, Lloh1573
	.loh AdrpAdd	Lloh1576, Lloh1577
	.loh AdrpAdd	Lloh1574, Lloh1575
	.loh AdrpAdd	Lloh1578, Lloh1579
	.loh AdrpLdr	Lloh1590, Lloh1591
	.loh AdrpAdrp	Lloh1588, Lloh1590
	.loh AdrpLdr	Lloh1588, Lloh1589
	.loh AdrpLdrGot	Lloh1586, Lloh1587
	.loh AdrpAdd	Lloh1584, Lloh1585
	.loh AdrpAdd	Lloh1582, Lloh1583
	.loh AdrpAdd	Lloh1580, Lloh1581
	.loh AdrpAdd	Lloh1592, Lloh1593
	.loh AdrpAdd	Lloh1596, Lloh1597
	.loh AdrpAdd	Lloh1594, Lloh1595
	.loh AdrpAdd	Lloh1600, Lloh1601
	.loh AdrpLdr	Lloh1598, Lloh1599
	.loh AdrpAdd	Lloh1608, Lloh1609
	.loh AdrpAdd	Lloh1606, Lloh1607
	.loh AdrpAdrp	Lloh1604, Lloh1606
	.loh AdrpLdrGot	Lloh1604, Lloh1605
	.loh AdrpAdd	Lloh1602, Lloh1603
	.loh AdrpLdr	Lloh1612, Lloh1613
	.loh AdrpAdrp	Lloh1610, Lloh1612
	.loh AdrpLdr	Lloh1610, Lloh1611
Lfunc_end22:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table33:
Lexception22:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase22-Lttbaseref22
Lttbaseref22:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end22-Lcst_begin22
Lcst_begin22:
	.uleb128 Lfunc_begin22-Lfunc_begin22    ; >> Call Site 1 <<
	.uleb128 Ltmp1399-Lfunc_begin22         ;   Call between Lfunc_begin22 and Ltmp1399
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1399-Lfunc_begin22         ; >> Call Site 2 <<
	.uleb128 Ltmp1402-Ltmp1399              ;   Call between Ltmp1399 and Ltmp1402
	.uleb128 Ltmp1403-Lfunc_begin22         ;     jumps to Ltmp1403
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1404-Lfunc_begin22         ; >> Call Site 3 <<
	.uleb128 Ltmp1437-Ltmp1404              ;   Call between Ltmp1404 and Ltmp1437
	.uleb128 Ltmp1446-Lfunc_begin22         ;     jumps to Ltmp1446
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1438-Lfunc_begin22         ; >> Call Site 4 <<
	.uleb128 Ltmp1441-Ltmp1438              ;   Call between Ltmp1438 and Ltmp1441
	.uleb128 Ltmp1468-Lfunc_begin22         ;     jumps to Ltmp1468
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1442-Lfunc_begin22         ; >> Call Site 5 <<
	.uleb128 Ltmp1445-Ltmp1442              ;   Call between Ltmp1442 and Ltmp1445
	.uleb128 Ltmp1446-Lfunc_begin22         ;     jumps to Ltmp1446
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1466-Lfunc_begin22         ; >> Call Site 6 <<
	.uleb128 Ltmp1467-Ltmp1466              ;   Call between Ltmp1466 and Ltmp1467
	.uleb128 Ltmp1468-Lfunc_begin22         ;     jumps to Ltmp1468
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1410-Lfunc_begin22         ; >> Call Site 7 <<
	.uleb128 Ltmp1425-Ltmp1410              ;   Call between Ltmp1410 and Ltmp1425
	.uleb128 Ltmp1446-Lfunc_begin22         ;     jumps to Ltmp1446
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1425-Lfunc_begin22         ; >> Call Site 8 <<
	.uleb128 Ltmp1447-Ltmp1425              ;   Call between Ltmp1425 and Ltmp1447
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1447-Lfunc_begin22         ; >> Call Site 9 <<
	.uleb128 Ltmp1454-Ltmp1447              ;   Call between Ltmp1447 and Ltmp1454
	.uleb128 Ltmp1461-Lfunc_begin22         ;     jumps to Ltmp1461
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1455-Lfunc_begin22         ; >> Call Site 10 <<
	.uleb128 Ltmp1456-Ltmp1455              ;   Call between Ltmp1455 and Ltmp1456
	.uleb128 Ltmp1468-Lfunc_begin22         ;     jumps to Ltmp1468
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1457-Lfunc_begin22         ; >> Call Site 11 <<
	.uleb128 Ltmp1460-Ltmp1457              ;   Call between Ltmp1457 and Ltmp1460
	.uleb128 Ltmp1461-Lfunc_begin22         ;     jumps to Ltmp1461
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1462-Lfunc_begin22         ; >> Call Site 12 <<
	.uleb128 Ltmp1465-Ltmp1462              ;   Call between Ltmp1462 and Ltmp1465
	.uleb128 Ltmp1468-Lfunc_begin22         ;     jumps to Ltmp1468
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1465-Lfunc_begin22         ; >> Call Site 13 <<
	.uleb128 Lfunc_end22-Ltmp1465           ;   Call between Ltmp1465 and Lfunc_end22
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end22:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1954:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1954
Lttbase22:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __touchguard_primitive_start_recording_block_invoke
___touchguard_primitive_start_recording_block_invoke: ; @__touchguard_primitive_start_recording_block_invoke
Lfunc_begin23:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception23
; %bb.0:
	pacibsp
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
Ltmp1469:
Lloh1614:
	adrp	x0, _gLock@PAGE
Lloh1615:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1470:
; %bb.1:
	adrp	x8, _gState@PAGE+2380
	ldrb	w8, [x8, _gState@PAGEOFF+2380]
	cmp	w8, #1
	b.ne	LBB34_4
; %bb.2:
Lloh1616:
	adrp	x8, _gState@PAGE+2384
Lloh1617:
	ldr	w8, [x8, _gState@PAGEOFF+2384]
	ldr	w9, [x19, #40]
	cmp	w8, w9
	b.ne	LBB34_4
; %bb.3:
	adrp	x8, _gPrimitiveRecording@PAGE
	ldrb	w20, [x8, _gPrimitiveRecording@PAGEOFF]
	b	LBB34_5
LBB34_4:
	mov	w20, #0                         ; =0x0
LBB34_5:
Ltmp1471:
Lloh1618:
	adrp	x0, _gLock@PAGE
Lloh1619:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1472:
; %bb.6:
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	and	w8, w20, w8
	tbz	w8, #0, LBB34_9
; %bb.7:
	ldr	d0, [x19, #32]
Ltmp1473:
	str	d0, [sp]
Lloh1620:
	adrp	x0, l__unnamed_cfstring_.437@PAGE
Lloh1621:
	add	x0, x0, l__unnamed_cfstring_.437@PAGEOFF
	bl	_rl_log
Ltmp1474:
; %bb.8:
Ltmp1475:
	bl	_touchguard_primitive_stop_recording
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp1476:
LBB34_9:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB34_10:
Ltmp1477:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB34_15
; %bb.11:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1622:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1623:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1624:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1625:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1478:
	str	x19, [sp]
Lloh1626:
	adrp	x2, l__unnamed_cfstring_.440@PAGE
Lloh1627:
	add	x2, x2, l__unnamed_cfstring_.440@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1479:
; %bb.12:
Ltmp1480:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp1481:
; %bb.13:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1955
	brk	#0xc471
Ltmp1955:
	b	_objc_end_catch
LBB34_14:
Ltmp1482:
	mov	x19, x0
	bl	_objc_end_catch
LBB34_15:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1614, Lloh1615
	.loh AdrpLdr	Lloh1616, Lloh1617
	.loh AdrpAdd	Lloh1618, Lloh1619
	.loh AdrpAdd	Lloh1620, Lloh1621
	.loh AdrpAdd	Lloh1626, Lloh1627
	.loh AdrpLdr	Lloh1624, Lloh1625
	.loh AdrpAdrp	Lloh1622, Lloh1624
	.loh AdrpLdr	Lloh1622, Lloh1623
Lfunc_end23:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table34:
Lexception23:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase23-Lttbaseref23
Lttbaseref23:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end23-Lcst_begin23
Lcst_begin23:
	.uleb128 Ltmp1469-Lfunc_begin23         ; >> Call Site 1 <<
	.uleb128 Ltmp1476-Ltmp1469              ;   Call between Ltmp1469 and Ltmp1476
	.uleb128 Ltmp1477-Lfunc_begin23         ;     jumps to Ltmp1477
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1476-Lfunc_begin23         ; >> Call Site 2 <<
	.uleb128 Ltmp1478-Ltmp1476              ;   Call between Ltmp1476 and Ltmp1478
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1478-Lfunc_begin23         ; >> Call Site 3 <<
	.uleb128 Ltmp1481-Ltmp1478              ;   Call between Ltmp1478 and Ltmp1481
	.uleb128 Ltmp1482-Lfunc_begin23         ;     jumps to Ltmp1482
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1481-Lfunc_begin23         ; >> Call Site 4 <<
	.uleb128 Lfunc_end23-Ltmp1481           ;   Call between Ltmp1481 and Lfunc_end23
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end23:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1956:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1956
Lttbase23:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_primitive_stop_recording ; -- Begin function touchguard_primitive_stop_recording
	.p2align	2
_touchguard_primitive_stop_recording:   ; @touchguard_primitive_stop_recording
Lfunc_begin24:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception24
; %bb.0:
	pacibsp
	sub	sp, sp, #208
	stp	d9, d8, [sp, #128]              ; 16-byte Folded Spill
	stp	x24, x23, [sp, #144]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #160]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #176]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #192]            ; 16-byte Folded Spill
	add	x29, sp, #192
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset b8, -72
	.cfi_offset b9, -80
Lloh1628:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1629:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1630:
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB35_15
; %bb.1:
Ltmp1483:
	bl	_tg_check_failures
Ltmp1484:
; %bb.2:
Ltmp1485:
	bl	_tg_drop_stale_window_if_needed
Ltmp1486:
; %bb.3:
Ltmp1488:
Lloh1631:
	adrp	x0, _gLock@PAGE
Lloh1632:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1489:
; %bb.4:
Lloh1633:
	adrp	x8, _gState@PAGE+2380
Lloh1634:
	add	x8, x8, _gState@PAGEOFF+2380
	ldrb	w19, [x8]
	strb	wzr, [x8]
	ldr	w9, [x8, #4]
	add	w9, w9, #1
	str	w9, [x8, #4]
Lloh1635:
	adrp	x9, _gPrimitiveRecording@PAGE
	strb	wzr, [x9, _gPrimitiveRecording@PAGEOFF]
Lloh1636:
	adrp	x9, _gPointCount@PAGE
Lloh1637:
	ldr	w20, [x9, _gPointCount@PAGEOFF]
	ldur	d9, [x8, #36]
	ldur	d8, [x8, #28]
Ltmp1490:
Lloh1638:
	adrp	x0, _gLock@PAGE
Lloh1639:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1491:
; %bb.5:
Ltmp1492:
	bl	_tg_apply_effective_state
Ltmp1493:
; %bb.6:
Lloh1640:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh1641:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh1642:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh1643:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
	str	x9, [sp, #80]
Lloh1644:
	adrp	x9, l__unnamed_cfstring_.89@PAGE
Lloh1645:
	add	x9, x9, l__unnamed_cfstring_.89@PAGEOFF
	stp	x8, x9, [sp, #40]
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1646:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh1647:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.92@PAGEOFF]
Ltmp1494:
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1495:
; %bb.7:
	mov	x19, x0
	str	x0, [sp, #88]
Lloh1648:
	adrp	x8, l__unnamed_cfstring_.95@PAGE
Lloh1649:
	add	x8, x8, l__unnamed_cfstring_.95@PAGEOFF
	str	x8, [sp, #56]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1650:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh1651:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Ltmp1496:
	mov	x1, x21
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1497:
; %bb.8:
	mov	x20, x0
	fcvtzs	w2, d9
	str	x0, [sp, #96]
Lloh1652:
	adrp	x8, l__unnamed_cfstring_.100@PAGE
Lloh1653:
	add	x8, x8, l__unnamed_cfstring_.100@PAGEOFF
	str	x8, [sp, #64]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1498:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1499:
; %bb.9:
	mov	x22, x0
	str	x0, [sp, #104]
Lloh1654:
	adrp	x8, l__unnamed_cfstring_.456@PAGE
Lloh1655:
	add	x8, x8, l__unnamed_cfstring_.456@PAGEOFF
	str	x8, [sp, #72]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	fcvtzs	x2, d8
Lloh1656:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.114@PAGE
Lloh1657:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.114@PAGEOFF]
Ltmp1500:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1501:
; %bb.10:
	mov	x23, x0
	str	x0, [sp, #112]
Lloh1658:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1659:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1660:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1661:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp1502:
	add	x2, sp, #80
	add	x3, sp, #40
	mov	w4, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1503:
; %bb.11:
Ltmp1520:
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
Ltmp1521:
; %bb.12:
Ltmp1522:
	mov	x0, x22
	bl	_objc_release
Ltmp1523:
; %bb.13:
Ltmp1524:
	mov	x0, x20
	bl	_objc_release
Ltmp1525:
; %bb.14:
Ltmp1526:
	mov	x0, x19
	bl	_objc_release
Ltmp1527:
	b	LBB35_16
LBB35_15:
Lloh1662:
	adrp	x21, l__unnamed_nsdictionary_.453@PAGE
Lloh1663:
	add	x21, x21, l__unnamed_nsdictionary_.453@PAGEOFF
LBB35_16:
	ldur	x8, [x29, #-72]
Lloh1664:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1665:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1666:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB35_18
; %bb.17:
	mov	x0, x21
	ldp	x29, x30, [sp, #192]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #176]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #160]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #144]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #128]              ; 16-byte Folded Reload
	add	sp, sp, #208
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1957
	brk	#0xc471
Ltmp1957:
	b	_objc_autoreleaseReturnValue
LBB35_18:
	bl	___stack_chk_fail
LBB35_19:
Ltmp1487:
	mov	x19, x0
	cbnz	w1, LBB35_21
	b	LBB35_32
LBB35_20:
Ltmp1504:
	mov	x19, x0
LBB35_21:
	cmp	w1, #1
	b.ne	LBB35_32
; %bb.22:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1667:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1668:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1505:
	str	x19, [sp]
Lloh1669:
	adrp	x2, l__unnamed_cfstring_.459@PAGE
Lloh1670:
	add	x2, x2, l__unnamed_cfstring_.459@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1506:
; %bb.23:
Ltmp1507:
	mov	x21, x0
	bl	_tg_enter_failsafe
Ltmp1508:
; %bb.24:
Ltmp1509:
	mov	x0, x21
	bl	_objc_release
Ltmp1510:
; %bb.25:
Lloh1671:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh1672:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh1673:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1674:
	ldr	x10, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1675:
	adrp	x9, l__unnamed_cfstring_.60@PAGE
Lloh1676:
	add	x9, x9, l__unnamed_cfstring_.60@PAGEOFF
	stp	x9, x10, [sp, #16]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp1511:
	stp	x19, x8, [sp]
Lloh1677:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh1678:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1512:
; %bb.26:
	mov	x20, x0
	str	x0, [sp, #32]
Lloh1679:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1680:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1681:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1682:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp1513:
	add	x2, sp, #24
	add	x3, sp, #8
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1514:
; %bb.27:
Ltmp1516:
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
Ltmp1517:
; %bb.28:
Ltmp1518:
	mov	x0, x19
	bl	_objc_release
Ltmp1519:
; %bb.29:
	bl	_objc_end_catch
	b	LBB35_16
LBB35_30:
Ltmp1515:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB35_32
LBB35_31:
Ltmp1528:
	mov	x19, x0
LBB35_32:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1628, Lloh1629, Lloh1630
	.loh AdrpAdd	Lloh1631, Lloh1632
	.loh AdrpAdd	Lloh1638, Lloh1639
	.loh AdrpLdr	Lloh1636, Lloh1637
	.loh AdrpAdrp	Lloh1635, Lloh1636
	.loh AdrpAdd	Lloh1633, Lloh1634
	.loh AdrpLdr	Lloh1646, Lloh1647
	.loh AdrpAdd	Lloh1644, Lloh1645
	.loh AdrpLdrGot	Lloh1642, Lloh1643
	.loh AdrpAdd	Lloh1640, Lloh1641
	.loh AdrpLdr	Lloh1650, Lloh1651
	.loh AdrpAdd	Lloh1648, Lloh1649
	.loh AdrpAdd	Lloh1652, Lloh1653
	.loh AdrpLdr	Lloh1656, Lloh1657
	.loh AdrpAdd	Lloh1654, Lloh1655
	.loh AdrpLdr	Lloh1660, Lloh1661
	.loh AdrpAdrp	Lloh1658, Lloh1660
	.loh AdrpLdr	Lloh1658, Lloh1659
	.loh AdrpAdd	Lloh1662, Lloh1663
	.loh AdrpLdrGotLdr	Lloh1664, Lloh1665, Lloh1666
	.loh AdrpAdd	Lloh1669, Lloh1670
	.loh AdrpLdr	Lloh1667, Lloh1668
	.loh AdrpAdd	Lloh1677, Lloh1678
	.loh AdrpAdd	Lloh1675, Lloh1676
	.loh AdrpAdrp	Lloh1673, Lloh1675
	.loh AdrpLdrGot	Lloh1673, Lloh1674
	.loh AdrpAdd	Lloh1671, Lloh1672
	.loh AdrpLdr	Lloh1681, Lloh1682
	.loh AdrpAdrp	Lloh1679, Lloh1681
	.loh AdrpLdr	Lloh1679, Lloh1680
Lfunc_end24:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table35:
Lexception24:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase24-Lttbaseref24
Lttbaseref24:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end24-Lcst_begin24
Lcst_begin24:
	.uleb128 Ltmp1483-Lfunc_begin24         ; >> Call Site 1 <<
	.uleb128 Ltmp1486-Ltmp1483              ;   Call between Ltmp1483 and Ltmp1486
	.uleb128 Ltmp1487-Lfunc_begin24         ;     jumps to Ltmp1487
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1488-Lfunc_begin24         ; >> Call Site 2 <<
	.uleb128 Ltmp1503-Ltmp1488              ;   Call between Ltmp1488 and Ltmp1503
	.uleb128 Ltmp1504-Lfunc_begin24         ;     jumps to Ltmp1504
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1520-Lfunc_begin24         ; >> Call Site 3 <<
	.uleb128 Ltmp1527-Ltmp1520              ;   Call between Ltmp1520 and Ltmp1527
	.uleb128 Ltmp1528-Lfunc_begin24         ;     jumps to Ltmp1528
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1527-Lfunc_begin24         ; >> Call Site 4 <<
	.uleb128 Ltmp1505-Ltmp1527              ;   Call between Ltmp1527 and Ltmp1505
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1505-Lfunc_begin24         ; >> Call Site 5 <<
	.uleb128 Ltmp1508-Ltmp1505              ;   Call between Ltmp1505 and Ltmp1508
	.uleb128 Ltmp1515-Lfunc_begin24         ;     jumps to Ltmp1515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1509-Lfunc_begin24         ; >> Call Site 6 <<
	.uleb128 Ltmp1510-Ltmp1509              ;   Call between Ltmp1509 and Ltmp1510
	.uleb128 Ltmp1528-Lfunc_begin24         ;     jumps to Ltmp1528
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1511-Lfunc_begin24         ; >> Call Site 7 <<
	.uleb128 Ltmp1514-Ltmp1511              ;   Call between Ltmp1511 and Ltmp1514
	.uleb128 Ltmp1515-Lfunc_begin24         ;     jumps to Ltmp1515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1516-Lfunc_begin24         ; >> Call Site 8 <<
	.uleb128 Ltmp1519-Ltmp1516              ;   Call between Ltmp1516 and Ltmp1519
	.uleb128 Ltmp1528-Lfunc_begin24         ;     jumps to Ltmp1528
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1519-Lfunc_begin24         ; >> Call Site 9 <<
	.uleb128 Lfunc_end24-Ltmp1519           ;   Call between Ltmp1519 and Lfunc_end24
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end24:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1958:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1958
Lttbase24:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_primitive_take_points ; -- Begin function touchguard_primitive_take_points
	.p2align	2
_touchguard_primitive_take_points:      ; @touchguard_primitive_take_points
Lfunc_begin25:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception25
; %bb.0:
	pacibsp
	sub	sp, sp, #240
	stp	d9, d8, [sp, #128]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #144]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #160]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #176]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #192]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #208]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #224]            ; 16-byte Folded Spill
	add	x29, sp, #224
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
Lloh1683:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1684:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1685:
	ldr	x8, [x8]
	stur	x8, [x29, #-104]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB36_4
; %bb.1:
Ltmp1529:
Lloh1686:
	adrp	x0, _gLock@PAGE
Lloh1687:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1530:
; %bb.2:
	adrp	x23, _gPointCount@PAGE
	ldr	w20, [x23, _gPointCount@PAGEOFF]
Lloh1688:
	adrp	x8, _gState@PAGE+2408
Lloh1689:
	add	x8, x8, _gState@PAGEOFF+2408
	ldp	d8, d9, [x8]
Lloh1690:
	adrp	x8, _gPoints@PAGE
Lloh1691:
	ldr	x19, [x8, _gPoints@PAGEOFF]
	cmp	w20, #1
	ccmp	x19, #0, #4, ge
	b.ne	LBB36_5
; %bb.3:
	mov	w20, #0                         ; =0x0
	mov	x21, #0                         ; =0x0
	b	LBB36_8
LBB36_4:
Lloh1692:
	adrp	x21, l__unnamed_nsdictionary_.463@PAGE
Lloh1693:
	add	x21, x21, l__unnamed_nsdictionary_.463@PAGEOFF
	b	LBB36_27
LBB36_5:
	lsl	x22, x20, #4
	mov	x0, x22
	bl	_malloc
	mov	x21, x0
	cbz	x0, LBB36_7
; %bb.6:
	mov	x0, x21
	mov	x1, x19
	mov	x2, x22
	bl	_memcpy
	b	LBB36_8
LBB36_7:
	mov	w20, #0                         ; =0x0
LBB36_8:
	str	wzr, [x23, _gPointCount@PAGEOFF]
Ltmp1531:
Lloh1694:
	adrp	x0, _gLock@PAGE
Lloh1695:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1532:
; %bb.9:
Lloh1696:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGE
Lloh1697:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGEOFF]
	lsl	w2, w20, #1
Lloh1698:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.465@PAGE
Lloh1699:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.465@PAGEOFF]
Ltmp1534:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1535:
; %bb.10:
	mov	x19, x0
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
	cbz	w20, LBB36_17
; %bb.11:
Lloh1700:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.243@PAGE
Lloh1701:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.243@PAGEOFF]
Lloh1702:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.340@PAGE
Lloh1703:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	mov	w26, w20
	add	x27, x21, #8
LBB36_12:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldur	d0, [x27, #-8]
Ltmp1536:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1537:
; %bb.13:                               ;   in Loop: Header=BB36_12 Depth=1
Ltmp1538:
	mov	x24, x0
	mov	x0, x19
	mov	x1, x23
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1539:
; %bb.14:                               ;   in Loop: Header=BB36_12 Depth=1
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [x27], #16
Ltmp1540:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1541:
; %bb.15:                               ;   in Loop: Header=BB36_12 Depth=1
Ltmp1542:
	mov	x24, x0
	mov	x0, x19
	mov	x1, x23
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1543:
; %bb.16:                               ;   in Loop: Header=BB36_12 Depth=1
	mov	x0, x24
	bl	_objc_release
	subs	x26, x26, #1
	b.ne	LBB36_12
	b	LBB36_18
LBB36_17:
	cbz	x21, LBB36_19
LBB36_18:
	mov	x0, x21
	bl	_free
LBB36_19:
Lloh1704:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh1705:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh1706:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh1707:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh1708:
	adrp	x10, l__unnamed_cfstring_.346@PAGE
Lloh1709:
	add	x10, x10, l__unnamed_cfstring_.346@PAGEOFF
	str	x9, [sp, #80]
	stp	x8, x10, [sp, #40]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1710:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh1711:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Ltmp1545:
	mov	x1, x21
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1546:
; %bb.20:
	mov	x20, x0
	fcvtzs	w2, d9
	str	x0, [sp, #88]
Lloh1712:
	adrp	x8, l__unnamed_cfstring_.100@PAGE
Lloh1713:
	add	x8, x8, l__unnamed_cfstring_.100@PAGEOFF
	str	x8, [sp, #56]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1547:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1548:
; %bb.21:
	mov	x22, x0
	str	x0, [sp, #96]
Lloh1714:
	adrp	x8, l__unnamed_cfstring_.456@PAGE
Lloh1715:
	add	x8, x8, l__unnamed_cfstring_.456@PAGEOFF
	str	x8, [sp, #64]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	fcvtzs	x2, d8
Lloh1716:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.114@PAGE
Lloh1717:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.114@PAGEOFF]
Ltmp1549:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1550:
; %bb.22:
	mov	x23, x0
Lloh1718:
	adrp	x8, l__unnamed_cfstring_.95@PAGE
Lloh1719:
	add	x8, x8, l__unnamed_cfstring_.95@PAGEOFF
	str	x8, [sp, #72]
	stp	x0, x19, [sp, #104]
Lloh1720:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1721:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1722:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1723:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp1551:
	add	x2, sp, #80
	add	x3, sp, #40
	mov	w4, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1552:
; %bb.23:
Ltmp1563:
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
Ltmp1564:
; %bb.24:
Ltmp1565:
	mov	x0, x22
	bl	_objc_release
Ltmp1566:
; %bb.25:
Ltmp1567:
	mov	x0, x20
	bl	_objc_release
Ltmp1568:
; %bb.26:
Ltmp1569:
	mov	x0, x19
	bl	_objc_release
Ltmp1570:
LBB36_27:
	ldur	x8, [x29, #-104]
Lloh1724:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1725:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1726:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB36_29
; %bb.28:
	mov	x0, x21
	ldp	x29, x30, [sp, #224]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #208]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #192]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #176]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #160]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #144]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #128]              ; 16-byte Folded Reload
	add	sp, sp, #240
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1959
	brk	#0xc471
Ltmp1959:
	b	_objc_autoreleaseReturnValue
LBB36_29:
	bl	___stack_chk_fail
LBB36_30:
Ltmp1533:
	b	LBB36_33
LBB36_31:
Ltmp1553:
	b	LBB36_33
LBB36_32:
Ltmp1544:
LBB36_33:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB36_41
; %bb.34:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1727:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh1728:
	add	x11, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh1729:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1730:
	ldr	x10, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1731:
	adrp	x9, l__unnamed_cfstring_.60@PAGE
Lloh1732:
	add	x9, x9, l__unnamed_cfstring_.60@PAGEOFF
	stp	x9, x10, [sp, #16]
Lloh1733:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1734:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1735:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1736:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1554:
	stp	x19, x11, [sp]
Lloh1737:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh1738:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1555:
; %bb.35:
	mov	x20, x0
	str	x0, [sp, #32]
Lloh1739:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1740:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1741:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1742:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp1556:
	add	x2, sp, #24
	add	x3, sp, #8
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1557:
; %bb.36:
Ltmp1559:
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
Ltmp1560:
; %bb.37:
Ltmp1561:
	mov	x0, x19
	bl	_objc_release
Ltmp1562:
; %bb.38:
	bl	_objc_end_catch
	b	LBB36_27
LBB36_39:
Ltmp1558:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB36_41
LBB36_40:
Ltmp1571:
	mov	x19, x0
LBB36_41:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1683, Lloh1684, Lloh1685
	.loh AdrpAdd	Lloh1686, Lloh1687
	.loh AdrpLdr	Lloh1690, Lloh1691
	.loh AdrpAdd	Lloh1688, Lloh1689
	.loh AdrpAdd	Lloh1692, Lloh1693
	.loh AdrpAdd	Lloh1694, Lloh1695
	.loh AdrpLdr	Lloh1698, Lloh1699
	.loh AdrpAdrp	Lloh1696, Lloh1698
	.loh AdrpLdr	Lloh1696, Lloh1697
	.loh AdrpLdr	Lloh1702, Lloh1703
	.loh AdrpAdrp	Lloh1700, Lloh1702
	.loh AdrpLdr	Lloh1700, Lloh1701
	.loh AdrpLdr	Lloh1710, Lloh1711
	.loh AdrpAdd	Lloh1708, Lloh1709
	.loh AdrpLdrGot	Lloh1706, Lloh1707
	.loh AdrpAdd	Lloh1704, Lloh1705
	.loh AdrpAdd	Lloh1712, Lloh1713
	.loh AdrpLdr	Lloh1716, Lloh1717
	.loh AdrpAdd	Lloh1714, Lloh1715
	.loh AdrpLdr	Lloh1722, Lloh1723
	.loh AdrpAdrp	Lloh1720, Lloh1722
	.loh AdrpLdr	Lloh1720, Lloh1721
	.loh AdrpAdd	Lloh1718, Lloh1719
	.loh AdrpLdrGotLdr	Lloh1724, Lloh1725, Lloh1726
	.loh AdrpAdd	Lloh1737, Lloh1738
	.loh AdrpLdr	Lloh1735, Lloh1736
	.loh AdrpAdrp	Lloh1733, Lloh1735
	.loh AdrpLdr	Lloh1733, Lloh1734
	.loh AdrpAdd	Lloh1731, Lloh1732
	.loh AdrpAdrp	Lloh1729, Lloh1731
	.loh AdrpLdrGot	Lloh1729, Lloh1730
	.loh AdrpAdrp	Lloh1727, Lloh1733
	.loh AdrpAdd	Lloh1727, Lloh1728
	.loh AdrpLdr	Lloh1741, Lloh1742
	.loh AdrpAdrp	Lloh1739, Lloh1741
	.loh AdrpLdr	Lloh1739, Lloh1740
Lfunc_end25:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table36:
Lexception25:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase25-Lttbaseref25
Lttbaseref25:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end25-Lcst_begin25
Lcst_begin25:
	.uleb128 Ltmp1529-Lfunc_begin25         ; >> Call Site 1 <<
	.uleb128 Ltmp1530-Ltmp1529              ;   Call between Ltmp1529 and Ltmp1530
	.uleb128 Ltmp1533-Lfunc_begin25         ;     jumps to Ltmp1533
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1530-Lfunc_begin25         ; >> Call Site 2 <<
	.uleb128 Ltmp1531-Ltmp1530              ;   Call between Ltmp1530 and Ltmp1531
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1531-Lfunc_begin25         ; >> Call Site 3 <<
	.uleb128 Ltmp1532-Ltmp1531              ;   Call between Ltmp1531 and Ltmp1532
	.uleb128 Ltmp1533-Lfunc_begin25         ;     jumps to Ltmp1533
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1534-Lfunc_begin25         ; >> Call Site 4 <<
	.uleb128 Ltmp1535-Ltmp1534              ;   Call between Ltmp1534 and Ltmp1535
	.uleb128 Ltmp1553-Lfunc_begin25         ;     jumps to Ltmp1553
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1536-Lfunc_begin25         ; >> Call Site 5 <<
	.uleb128 Ltmp1539-Ltmp1536              ;   Call between Ltmp1536 and Ltmp1539
	.uleb128 Ltmp1544-Lfunc_begin25         ;     jumps to Ltmp1544
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1539-Lfunc_begin25         ; >> Call Site 6 <<
	.uleb128 Ltmp1540-Ltmp1539              ;   Call between Ltmp1539 and Ltmp1540
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1540-Lfunc_begin25         ; >> Call Site 7 <<
	.uleb128 Ltmp1543-Ltmp1540              ;   Call between Ltmp1540 and Ltmp1543
	.uleb128 Ltmp1544-Lfunc_begin25         ;     jumps to Ltmp1544
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1543-Lfunc_begin25         ; >> Call Site 8 <<
	.uleb128 Ltmp1545-Ltmp1543              ;   Call between Ltmp1543 and Ltmp1545
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1545-Lfunc_begin25         ; >> Call Site 9 <<
	.uleb128 Ltmp1552-Ltmp1545              ;   Call between Ltmp1545 and Ltmp1552
	.uleb128 Ltmp1553-Lfunc_begin25         ;     jumps to Ltmp1553
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1563-Lfunc_begin25         ; >> Call Site 10 <<
	.uleb128 Ltmp1570-Ltmp1563              ;   Call between Ltmp1563 and Ltmp1570
	.uleb128 Ltmp1571-Lfunc_begin25         ;     jumps to Ltmp1571
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1570-Lfunc_begin25         ; >> Call Site 11 <<
	.uleb128 Ltmp1554-Ltmp1570              ;   Call between Ltmp1570 and Ltmp1554
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1554-Lfunc_begin25         ; >> Call Site 12 <<
	.uleb128 Ltmp1557-Ltmp1554              ;   Call between Ltmp1554 and Ltmp1557
	.uleb128 Ltmp1558-Lfunc_begin25         ;     jumps to Ltmp1558
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1559-Lfunc_begin25         ; >> Call Site 13 <<
	.uleb128 Ltmp1562-Ltmp1559              ;   Call between Ltmp1559 and Ltmp1562
	.uleb128 Ltmp1571-Lfunc_begin25         ;     jumps to Ltmp1571
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1562-Lfunc_begin25         ; >> Call Site 14 <<
	.uleb128 Lfunc_end25-Ltmp1562           ;   Call between Ltmp1562 and Lfunc_end25
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end25:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1960:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1960
Lttbase25:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_primitive_release   ; -- Begin function touchguard_primitive_release
	.p2align	2
_touchguard_primitive_release:          ; @touchguard_primitive_release
Lfunc_begin26:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception26
; %bb.0:
	pacibsp
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x19, x0
	bl	_objc_retain
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB37_16
; %bb.1:
Ltmp1572:
Lloh1743:
	adrp	x0, _gLock@PAGE
Lloh1744:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1573:
; %bb.2:
	adrp	x21, _gScriptOwned@PAGE
	ldrb	w8, [x21, _gScriptOwned@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB37_8
; %bb.3:
	cbz	x19, LBB37_9
; %bb.4:
	adrp	x20, _gScriptOwner@PAGE
	ldr	x0, [x20, _gScriptOwner@PAGEOFF]
Lloh1745:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.467@PAGE
Lloh1746:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.467@PAGEOFF]
Ltmp1574:
	bl	_objc_msgSend
Ltmp1575:
; %bb.5:
	cbz	x0, LBB37_9
; %bb.6:
	ldr	x0, [x20, _gScriptOwner@PAGEOFF]
Lloh1747:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.469@PAGE
Lloh1748:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.469@PAGEOFF]
Ltmp1576:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1577:
; %bb.7:
	mov	x20, x0
	b	LBB37_10
LBB37_8:
	mov	w20, #0                         ; =0x0
	b	LBB37_10
LBB37_9:
	mov	w20, #1                         ; =0x1
LBB37_10:
Ltmp1578:
Lloh1749:
	adrp	x0, _gLock@PAGE
Lloh1750:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1579:
; %bb.11:
	tbz	w20, #0, LBB37_16
; %bb.12:
Ltmp1580:
Lloh1751:
	adrp	x0, _gLock@PAGE
Lloh1752:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1581:
; %bb.13:
	strb	wzr, [x21, _gScriptOwned@PAGEOFF]
	adrp	x8, _gScriptOwner@PAGE
	ldr	x0, [x8, _gScriptOwner@PAGEOFF]
	str	xzr, [x8, _gScriptOwner@PAGEOFF]
	bl	_objc_release
Lloh1753:
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Lloh1754:
	adrp	x8, _gState@PAGE+2380
Lloh1755:
	add	x8, x8, _gState@PAGEOFF+2380
	strb	wzr, [x8]
	ldr	w9, [x8, #4]
	add	w9, w9, #1
	str	w9, [x8, #4]
Ltmp1582:
Lloh1756:
	adrp	x0, _gLock@PAGE
Lloh1757:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1583:
; %bb.14:
Lloh1758:
	adrp	x8, l__unnamed_cfstring_.475@PAGE
Lloh1759:
	add	x8, x8, l__unnamed_cfstring_.475@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
Ltmp1584:
	str	x8, [sp]
Lloh1760:
	adrp	x0, l__unnamed_cfstring_.472@PAGE
Lloh1761:
	add	x0, x0, l__unnamed_cfstring_.472@PAGEOFF
	bl	_rl_log
Ltmp1585:
; %bb.15:
Ltmp1586:
	mov	w0, #1                          ; =0x1
	bl	_tg_apply_state
Ltmp1587:
LBB37_16:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1961
	brk	#0xc471
Ltmp1961:
	b	_objc_release
LBB37_17:
Ltmp1588:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB37_22
; %bb.18:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh1762:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1763:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1764:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1765:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1589:
	str	x20, [sp]
Lloh1766:
	adrp	x2, l__unnamed_cfstring_.478@PAGE
Lloh1767:
	add	x2, x2, l__unnamed_cfstring_.478@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1590:
; %bb.19:
Ltmp1591:
	mov	x21, x0
	bl	_tg_enter_failsafe
Ltmp1592:
; %bb.20:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB37_16
LBB37_21:
Ltmp1593:
	mov	x20, x0
	bl	_objc_end_catch
LBB37_22:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1743, Lloh1744
	.loh AdrpLdr	Lloh1745, Lloh1746
	.loh AdrpLdr	Lloh1747, Lloh1748
	.loh AdrpAdd	Lloh1749, Lloh1750
	.loh AdrpAdd	Lloh1751, Lloh1752
	.loh AdrpAdd	Lloh1756, Lloh1757
	.loh AdrpAdd	Lloh1754, Lloh1755
	.loh AdrpAdrp	Lloh1753, Lloh1754
	.loh AdrpAdd	Lloh1760, Lloh1761
	.loh AdrpAdd	Lloh1758, Lloh1759
	.loh AdrpAdd	Lloh1766, Lloh1767
	.loh AdrpLdr	Lloh1764, Lloh1765
	.loh AdrpAdrp	Lloh1762, Lloh1764
	.loh AdrpLdr	Lloh1762, Lloh1763
Lfunc_end26:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table37:
Lexception26:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase26-Lttbaseref26
Lttbaseref26:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end26-Lcst_begin26
Lcst_begin26:
	.uleb128 Lfunc_begin26-Lfunc_begin26    ; >> Call Site 1 <<
	.uleb128 Ltmp1572-Lfunc_begin26         ;   Call between Lfunc_begin26 and Ltmp1572
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1572-Lfunc_begin26         ; >> Call Site 2 <<
	.uleb128 Ltmp1581-Ltmp1572              ;   Call between Ltmp1572 and Ltmp1581
	.uleb128 Ltmp1588-Lfunc_begin26         ;     jumps to Ltmp1588
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1581-Lfunc_begin26         ; >> Call Site 3 <<
	.uleb128 Ltmp1582-Ltmp1581              ;   Call between Ltmp1581 and Ltmp1582
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1582-Lfunc_begin26         ; >> Call Site 4 <<
	.uleb128 Ltmp1587-Ltmp1582              ;   Call between Ltmp1582 and Ltmp1587
	.uleb128 Ltmp1588-Lfunc_begin26         ;     jumps to Ltmp1588
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1587-Lfunc_begin26         ; >> Call Site 5 <<
	.uleb128 Ltmp1589-Ltmp1587              ;   Call between Ltmp1587 and Ltmp1589
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1589-Lfunc_begin26         ; >> Call Site 6 <<
	.uleb128 Ltmp1592-Ltmp1589              ;   Call between Ltmp1589 and Ltmp1592
	.uleb128 Ltmp1593-Lfunc_begin26         ;     jumps to Ltmp1593
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1592-Lfunc_begin26         ; >> Call Site 7 <<
	.uleb128 Lfunc_end26-Ltmp1592           ;   Call between Ltmp1592 and Lfunc_end26
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end26:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1962:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1962
Lttbase26:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function touchguard_ctor
_touchguard_ctor:                       ; @touchguard_ctor
Lfunc_begin27:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception27
; %bb.0:
	pacibsp
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
Lloh1768:
	adrp	x8, _gInstalled@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gInstalled@PAGEOFF]
Lloh1769:
	adrp	x8, _gTimerStarted@PAGE
	strb	wzr, [x8, _gTimerStarted@PAGEOFF]
	adrp	x19, _gTimer@PAGE
	ldr	x0, [x19, _gTimer@PAGEOFF]
	cbz	x0, LBB38_2
; %bb.1:
	bl	_dispatch_source_cancel
	ldr	x0, [x19, _gTimer@PAGEOFF]
	str	xzr, [x19, _gTimer@PAGEOFF]
	bl	_objc_release
LBB38_2:
	adrp	x8, _gWin@PAGE
	ldr	x0, [x8, _gWin@PAGEOFF]
	str	xzr, [x8, _gWin@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gRoot@PAGE
	ldr	x0, [x8, _gRoot@PAGEOFF]
	str	xzr, [x8, _gRoot@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gRingLayers@PAGE
	ldr	x0, [x8, _gRingLayers@PAGEOFF]
	str	xzr, [x8, _gRingLayers@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gClearColor@PAGE
	ldr	x0, [x8, _gClearColor@PAGEOFF]
	str	xzr, [x8, _gClearColor@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gRingColor@PAGE
	ldr	x0, [x8, _gRingColor@PAGEOFF]
	str	xzr, [x8, _gRingColor@PAGEOFF]
	bl	_objc_release
Lloh1770:
	adrp	x8, _gRingBroken@PAGE
	strb	wzr, [x8, _gRingBroken@PAGEOFF]
Lloh1771:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh1772:
	adrp	x8, _gWindowShown@PAGE
Lloh1773:
	adrp	x9, _CGRectZero@GOTPAGE
Lloh1774:
	ldr	x9, [x9, _CGRectZero@GOTPAGEOFF]
Lloh1775:
	adrp	x10, _gBounds@PAGE
Lloh1776:
	add	x10, x10, _gBounds@PAGEOFF
	strb	wzr, [x8, _gWindowShown@PAGEOFF]
	ldp	q0, q1, [x9]
	stp	q0, q1, [x10]
Lloh1777:
	adrp	x8, _gOrientNotifStarted@PAGE
	strb	wzr, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh1778:
	adrp	x8, _gHaveRotation@PAGE
	strb	wzr, [x8, _gHaveRotation@PAGEOFF]
Lloh1779:
	adrp	x8, _gLastOrientPoll@PAGE
	str	xzr, [x8, _gLastOrientPoll@PAGEOFF]
Lloh1780:
	adrp	x8, _gDetectedRotation@PAGE
	str	wzr, [x8, _gDetectedRotation@PAGEOFF]
Lloh1781:
	adrp	x8, _gRotationSource@PAGE
	ldr	x0, [x8, _gRotationSource@PAGEOFF]
Lloh1782:
	adrp	x9, l__unnamed_cfstring_.9@PAGE
Lloh1783:
	add	x9, x9, l__unnamed_cfstring_.9@PAGEOFF
	str	x9, [x8, _gRotationSource@PAGEOFF]
	bl	_objc_release
Lloh1784:
	adrp	x8, _gLastLandscapeRotation@PAGE
	mov	w9, #90                         ; =0x5a
	str	w9, [x8, _gLastLandscapeRotation@PAGEOFF]
Lloh1785:
	adrp	x8, _gDetectRawFBS@PAGE
	str	wzr, [x8, _gDetectRawFBS@PAGEOFF]
Lloh1786:
	adrp	x8, _gDetectRawActive@PAGE
	str	wzr, [x8, _gDetectRawActive@PAGEOFF]
Lloh1787:
	adrp	x8, _gDetectRawScene@PAGE
	str	wzr, [x8, _gDetectRawScene@PAGEOFF]
Lloh1788:
	adrp	x8, _gDetectRawUI@PAGE
	str	wzr, [x8, _gDetectRawUI@PAGEOFF]
Lloh1789:
	adrp	x8, _gDetectRawDevice@PAGE
	str	wzr, [x8, _gDetectRawDevice@PAGEOFF]
Lloh1790:
	adrp	x8, _gGeomStampValid@PAGE
	strb	wzr, [x8, _gGeomStampValid@PAGEOFF]
Lloh1791:
	adrp	x8, _gGeomStampMode@PAGE
	mov	w9, #-1                         ; =0xffffffff
	str	w9, [x8, _gGeomStampMode@PAGEOFF]
Lloh1792:
	adrp	x8, _gGeomStampRot@PAGE
	str	w9, [x8, _gGeomStampRot@PAGEOFF]
Lloh1793:
	adrp	x8, _gWindowSBpid@PAGE
	str	xzr, [x8, _gWindowSBpid@PAGEOFF]
Lloh1794:
	adrp	x8, _gAppliedSBpid@PAGE
	str	xzr, [x8, _gAppliedSBpid@PAGEOFF]
Lloh1795:
	adrp	x8, _gPrefEnabledValid@PAGE
	strb	wzr, [x8, _gPrefEnabledValid@PAGEOFF]
Lloh1796:
	adrp	x8, _gLastPrefEnabled@PAGE
	strb	wzr, [x8, _gLastPrefEnabled@PAGEOFF]
Lloh1797:
	adrp	x8, _gScriptOwned@PAGE
	strb	wzr, [x8, _gScriptOwned@PAGEOFF]
Lloh1798:
	adrp	x8, _gScriptOwner@PAGE
	ldr	x0, [x8, _gScriptOwner@PAGEOFF]
	str	xzr, [x8, _gScriptOwner@PAGEOFF]
	bl	_objc_release
Lloh1799:
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Lloh1800:
	adrp	x8, __MergedGlobals@PAGE
Lloh1801:
	add	x8, x8, __MergedGlobals@PAGEOFF
	add	x9, x8, #4
	stlr	wzr, [x9]
	stlr	wzr, [x8]
Ltmp1594:
Lloh1802:
	adrp	x0, _gLock@PAGE
Lloh1803:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1595:
; %bb.3:
Lloh1804:
	adrp	x8, _gState@PAGE+2376
Lloh1805:
	add	x8, x8, _gState@PAGEOFF+2376
	str	wzr, [x8]
	strb	wzr, [x8, #4]
	ldr	w9, [x8, #8]
	add	w9, w9, #1
	str	w9, [x8, #8]
	stp	xzr, xzr, [x8, #32]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x8, #96]
	strb	wzr, [x8, #128]
	adrp	x8, _gPointCount@PAGE
	str	wzr, [x8, _gPointCount@PAGEOFF]
Ltmp1596:
Lloh1806:
	adrp	x0, _gLock@PAGE
Lloh1807:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1597:
; %bb.4:
Lloh1808:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh1809:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh1810:
	ldr	d0, [x8]
	fmov	d1, #12.00000000
	fadd	d0, d0, d1
Lloh1811:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1812:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1813:
	ldr	w8, [x8]
Ltmp1598:
	str	x8, [sp, #8]
	str	d0, [sp]
Lloh1814:
	adrp	x0, l__unnamed_cfstring_.481@PAGE
Lloh1815:
	add	x0, x0, l__unnamed_cfstring_.481@PAGEOFF
	bl	_rl_log
Ltmp1599:
; %bb.5:
Ltmp1600:
Lloh1816:
	adrp	x0, l_.str.482@PAGE
Lloh1817:
	add	x0, x0, l_.str.482@PAGEOFF
Lloh1818:
	adrp	x1, ___block_literal_global@PAGE
Lloh1819:
	add	x1, x1, ___block_literal_global@PAGEOFF
	bl	_rl_pref_changed
Ltmp1601:
; %bb.6:
Ltmp1602:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1603:
; %bb.7:
Ltmp1604:
	mov	x19, x0
Lloh1820:
	adrp	x0, ___block_literal_global.484@PAGE
Lloh1821:
	add	x0, x0, ___block_literal_global.484@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1605:
; %bb.8:
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	_dispatch_async
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1963
	brk	#0xc471
Ltmp1963:
	b	_objc_release
LBB38_9:
Ltmp1606:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB38_14
; %bb.10:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1822:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1823:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1824:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1825:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1607:
	str	x19, [sp]
Lloh1826:
	adrp	x2, l__unnamed_cfstring_.496@PAGE
Lloh1827:
	add	x2, x2, l__unnamed_cfstring_.496@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1608:
; %bb.11:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp1609:
	str	x19, [sp]
Lloh1828:
	adrp	x0, l__unnamed_cfstring_.499@PAGE
Lloh1829:
	add	x0, x0, l__unnamed_cfstring_.499@PAGEOFF
	bl	_rl_log
Ltmp1610:
; %bb.12:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1964
	brk	#0xc471
Ltmp1964:
	b	_objc_end_catch
LBB38_13:
Ltmp1611:
	mov	x19, x0
	bl	_objc_end_catch
LBB38_14:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdrp	Lloh1768, Lloh1769
	.loh AdrpAdd	Lloh1802, Lloh1803
	.loh AdrpAdd	Lloh1800, Lloh1801
	.loh AdrpAdrp	Lloh1799, Lloh1800
	.loh AdrpAdrp	Lloh1797, Lloh1798
	.loh AdrpAdrp	Lloh1796, Lloh1797
	.loh AdrpAdrp	Lloh1795, Lloh1796
	.loh AdrpAdrp	Lloh1794, Lloh1795
	.loh AdrpAdrp	Lloh1793, Lloh1794
	.loh AdrpAdrp	Lloh1792, Lloh1793
	.loh AdrpAdrp	Lloh1791, Lloh1792
	.loh AdrpAdrp	Lloh1790, Lloh1791
	.loh AdrpAdrp	Lloh1789, Lloh1790
	.loh AdrpAdrp	Lloh1788, Lloh1789
	.loh AdrpAdrp	Lloh1787, Lloh1788
	.loh AdrpAdrp	Lloh1786, Lloh1787
	.loh AdrpAdrp	Lloh1785, Lloh1786
	.loh AdrpAdrp	Lloh1784, Lloh1785
	.loh AdrpAdd	Lloh1782, Lloh1783
	.loh AdrpAdrp	Lloh1780, Lloh1781
	.loh AdrpAdrp	Lloh1779, Lloh1780
	.loh AdrpAdrp	Lloh1778, Lloh1779
	.loh AdrpAdrp	Lloh1777, Lloh1778
	.loh AdrpAdd	Lloh1775, Lloh1776
	.loh AdrpLdrGot	Lloh1773, Lloh1774
	.loh AdrpAdrp	Lloh1772, Lloh1777
	.loh AdrpAdrp	Lloh1771, Lloh1772
	.loh AdrpAdrp	Lloh1770, Lloh1771
	.loh AdrpAdd	Lloh1806, Lloh1807
	.loh AdrpAdd	Lloh1804, Lloh1805
	.loh AdrpAdd	Lloh1814, Lloh1815
	.loh AdrpLdrGotLdr	Lloh1811, Lloh1812, Lloh1813
	.loh AdrpLdrGotLdr	Lloh1808, Lloh1809, Lloh1810
	.loh AdrpAdd	Lloh1818, Lloh1819
	.loh AdrpAdd	Lloh1816, Lloh1817
	.loh AdrpAdd	Lloh1820, Lloh1821
	.loh AdrpAdd	Lloh1826, Lloh1827
	.loh AdrpLdr	Lloh1824, Lloh1825
	.loh AdrpAdrp	Lloh1822, Lloh1824
	.loh AdrpLdr	Lloh1822, Lloh1823
	.loh AdrpAdd	Lloh1828, Lloh1829
Lfunc_end27:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table38:
Lexception27:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase27-Lttbaseref27
Lttbaseref27:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end27-Lcst_begin27
Lcst_begin27:
	.uleb128 Lfunc_begin27-Lfunc_begin27    ; >> Call Site 1 <<
	.uleb128 Ltmp1594-Lfunc_begin27         ;   Call between Lfunc_begin27 and Ltmp1594
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1594-Lfunc_begin27         ; >> Call Site 2 <<
	.uleb128 Ltmp1605-Ltmp1594              ;   Call between Ltmp1594 and Ltmp1605
	.uleb128 Ltmp1606-Lfunc_begin27         ;     jumps to Ltmp1606
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1605-Lfunc_begin27         ; >> Call Site 3 <<
	.uleb128 Ltmp1607-Ltmp1605              ;   Call between Ltmp1605 and Ltmp1607
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1607-Lfunc_begin27         ; >> Call Site 4 <<
	.uleb128 Ltmp1608-Ltmp1607              ;   Call between Ltmp1607 and Ltmp1608
	.uleb128 Ltmp1611-Lfunc_begin27         ;     jumps to Ltmp1611
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1608-Lfunc_begin27         ; >> Call Site 5 <<
	.uleb128 Ltmp1609-Ltmp1608              ;   Call between Ltmp1608 and Ltmp1609
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1609-Lfunc_begin27         ; >> Call Site 6 <<
	.uleb128 Ltmp1610-Ltmp1609              ;   Call between Ltmp1609 and Ltmp1610
	.uleb128 Ltmp1611-Lfunc_begin27         ;     jumps to Ltmp1611
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1610-Lfunc_begin27         ; >> Call Site 7 <<
	.uleb128 Lfunc_end27-Ltmp1610           ;   Call between Ltmp1610 and Lfunc_end27
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end27:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1965:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1965
Lttbase27:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __touchguard_ctor_block_invoke
___touchguard_ctor_block_invoke:        ; @__touchguard_ctor_block_invoke
Lfunc_begin28:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception28
; %bb.0:
	pacibsp
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB39_10
; %bb.1:
Ltmp1612:
Lloh1830:
	adrp	x0, l__unnamed_cfstring_.177@PAGE
Lloh1831:
	add	x0, x0, l__unnamed_cfstring_.177@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_tg_pref_bool
Ltmp1613:
; %bb.2:
	mov	x19, x0
	adrp	x8, _gPrefEnabledValid@PAGE
	ldrb	w9, [x8, _gPrefEnabledValid@PAGEOFF]
	adrp	x10, _gLastPrefEnabled@PAGE
	ldrb	w11, [x10, _gLastPrefEnabled@PAGEOFF]
	cmp	w9, #0
	csel	w21, w11, w0, ne
	strb	w0, [x10, _gLastPrefEnabled@PAGEOFF]
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gPrefEnabledValid@PAGEOFF]
Ltmp1615:
Lloh1832:
	adrp	x0, _gLock@PAGE
Lloh1833:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1616:
; %bb.3:
	adrp	x20, _gState@PAGE+2504
	ldrb	w22, [x20, _gState@PAGEOFF+2504]
Ltmp1617:
Lloh1834:
	adrp	x0, _gLock@PAGE
Lloh1835:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1618:
; %bb.4:
	cbz	w22, LBB39_9
; %bb.5:
	and	w8, w19, w21
	tbnz	w8, #0, LBB39_9
; %bb.6:
Lloh1836:
	adrp	x8, __MergedGlobals@PAGE
Lloh1837:
	add	x8, x8, __MergedGlobals@PAGEOFF
	add	x9, x8, #4
	stlr	wzr, [x9]
	stlr	wzr, [x8]
Ltmp1619:
Lloh1838:
	adrp	x0, _gLock@PAGE
Lloh1839:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1620:
; %bb.7:
	strb	wzr, [x20, _gState@PAGEOFF+2504]
Ltmp1621:
Lloh1840:
	adrp	x0, _gLock@PAGE
Lloh1841:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1622:
; %bb.8:
Ltmp1623:
Lloh1842:
	adrp	x0, l__unnamed_cfstring_.689@PAGE
Lloh1843:
	add	x0, x0, l__unnamed_cfstring_.689@PAGEOFF
	bl	_rl_log
Ltmp1624:
LBB39_9:
Ltmp1625:
	mov	w0, #1                          ; =0x1
	bl	_tg_apply_state
Ltmp1626:
LBB39_10:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
LBB39_11:
Ltmp1614:
	b	LBB39_13
LBB39_12:
Ltmp1627:
LBB39_13:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB39_18
; %bb.14:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1844:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1845:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1846:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1847:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1628:
	str	x19, [sp]
Lloh1848:
	adrp	x2, l__unnamed_cfstring_.692@PAGE
Lloh1849:
	add	x2, x2, l__unnamed_cfstring_.692@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1629:
; %bb.15:
Ltmp1630:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp1631:
; %bb.16:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1966
	brk	#0xc471
Ltmp1966:
	b	_objc_end_catch
LBB39_17:
Ltmp1632:
	mov	x19, x0
	bl	_objc_end_catch
LBB39_18:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1830, Lloh1831
	.loh AdrpAdd	Lloh1832, Lloh1833
	.loh AdrpAdd	Lloh1834, Lloh1835
	.loh AdrpAdd	Lloh1838, Lloh1839
	.loh AdrpAdd	Lloh1836, Lloh1837
	.loh AdrpAdd	Lloh1840, Lloh1841
	.loh AdrpAdd	Lloh1842, Lloh1843
	.loh AdrpAdd	Lloh1848, Lloh1849
	.loh AdrpLdr	Lloh1846, Lloh1847
	.loh AdrpAdrp	Lloh1844, Lloh1846
	.loh AdrpLdr	Lloh1844, Lloh1845
Lfunc_end28:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table39:
Lexception28:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase28-Lttbaseref28
Lttbaseref28:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end28-Lcst_begin28
Lcst_begin28:
	.uleb128 Ltmp1612-Lfunc_begin28         ; >> Call Site 1 <<
	.uleb128 Ltmp1613-Ltmp1612              ;   Call between Ltmp1612 and Ltmp1613
	.uleb128 Ltmp1614-Lfunc_begin28         ;     jumps to Ltmp1614
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1615-Lfunc_begin28         ; >> Call Site 2 <<
	.uleb128 Ltmp1626-Ltmp1615              ;   Call between Ltmp1615 and Ltmp1626
	.uleb128 Ltmp1627-Lfunc_begin28         ;     jumps to Ltmp1627
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1626-Lfunc_begin28         ; >> Call Site 3 <<
	.uleb128 Ltmp1628-Ltmp1626              ;   Call between Ltmp1626 and Ltmp1628
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1628-Lfunc_begin28         ; >> Call Site 4 <<
	.uleb128 Ltmp1631-Ltmp1628              ;   Call between Ltmp1628 and Ltmp1631
	.uleb128 Ltmp1632-Lfunc_begin28         ;     jumps to Ltmp1632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1631-Lfunc_begin28         ; >> Call Site 5 <<
	.uleb128 Lfunc_end28-Ltmp1631           ;   Call between Ltmp1631 and Lfunc_end28
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end28:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1967:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1967
Lttbase28:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __touchguard_ctor_block_invoke_2
___touchguard_ctor_block_invoke_2:      ; @__touchguard_ctor_block_invoke_2
Lfunc_begin29:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception29
; %bb.0:
	pacibsp
	sub	sp, sp, #112
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB40_7
; %bb.1:
Ltmp1633:
	bl	_tg_start_timer
Ltmp1634:
; %bb.2:
Ltmp1635:
	bl	_tg_drop_stale_window_if_needed
Ltmp1636:
; %bb.3:
Ltmp1637:
	mov	w0, #1                          ; =0x1
	bl	_tg_apply_state
Ltmp1638:
; %bb.4:
Ltmp1640:
Lloh1850:
	adrp	x0, _gLock@PAGE
Lloh1851:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1641:
; %bb.5:
Lloh1852:
	adrp	x8, _gState@PAGE
Lloh1853:
	add	x8, x8, _gState@PAGEOFF
	ldr	w19, [x8, #2376]
	ldr	w20, [x8, #1576]
	ldrb	w21, [x8]
	ldrb	w23, [x8, #2504]
	ldrb	w22, [x8, #2380]
Ltmp1642:
Lloh1854:
	adrp	x0, _gLock@PAGE
Lloh1855:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1643:
; %bb.6:
	adrp	x8, _gWindowShown@PAGE
	ldrb	w8, [x8, _gWindowShown@PAGEOFF]
Ltmp1644:
	stp	x23, x8, [sp, #32]
	stp	x21, x22, [sp, #16]
	stp	x19, x20, [sp]
Lloh1856:
	adrp	x0, l__unnamed_cfstring_.487@PAGE
Lloh1857:
	add	x0, x0, l__unnamed_cfstring_.487@PAGEOFF
	bl	_rl_log
Ltmp1645:
LBB40_7:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
LBB40_8:
Ltmp1646:
	b	LBB40_10
LBB40_9:
Ltmp1639:
LBB40_10:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB40_15
; %bb.11:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1858:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1859:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1860:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1861:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1647:
	str	x19, [sp]
Lloh1862:
	adrp	x2, l__unnamed_cfstring_.490@PAGE
Lloh1863:
	add	x2, x2, l__unnamed_cfstring_.490@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1648:
; %bb.12:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp1649:
	str	x19, [sp]
Lloh1864:
	adrp	x0, l__unnamed_cfstring_.493@PAGE
Lloh1865:
	add	x0, x0, l__unnamed_cfstring_.493@PAGEOFF
	bl	_rl_log
Ltmp1650:
; %bb.13:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #112
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1968
	brk	#0xc471
Ltmp1968:
	b	_objc_end_catch
LBB40_14:
Ltmp1651:
	mov	x19, x0
	bl	_objc_end_catch
LBB40_15:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1850, Lloh1851
	.loh AdrpAdd	Lloh1854, Lloh1855
	.loh AdrpAdd	Lloh1852, Lloh1853
	.loh AdrpAdd	Lloh1856, Lloh1857
	.loh AdrpAdd	Lloh1862, Lloh1863
	.loh AdrpLdr	Lloh1860, Lloh1861
	.loh AdrpAdrp	Lloh1858, Lloh1860
	.loh AdrpLdr	Lloh1858, Lloh1859
	.loh AdrpAdd	Lloh1864, Lloh1865
Lfunc_end29:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table40:
Lexception29:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase29-Lttbaseref29
Lttbaseref29:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end29-Lcst_begin29
Lcst_begin29:
	.uleb128 Ltmp1633-Lfunc_begin29         ; >> Call Site 1 <<
	.uleb128 Ltmp1638-Ltmp1633              ;   Call between Ltmp1633 and Ltmp1638
	.uleb128 Ltmp1639-Lfunc_begin29         ;     jumps to Ltmp1639
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1640-Lfunc_begin29         ; >> Call Site 2 <<
	.uleb128 Ltmp1645-Ltmp1640              ;   Call between Ltmp1640 and Ltmp1645
	.uleb128 Ltmp1646-Lfunc_begin29         ;     jumps to Ltmp1646
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1645-Lfunc_begin29         ; >> Call Site 3 <<
	.uleb128 Ltmp1647-Ltmp1645              ;   Call between Ltmp1645 and Ltmp1647
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1647-Lfunc_begin29         ; >> Call Site 4 <<
	.uleb128 Ltmp1648-Ltmp1647              ;   Call between Ltmp1647 and Ltmp1648
	.uleb128 Ltmp1651-Lfunc_begin29         ;     jumps to Ltmp1651
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1648-Lfunc_begin29         ; >> Call Site 5 <<
	.uleb128 Ltmp1649-Ltmp1648              ;   Call between Ltmp1648 and Ltmp1649
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1649-Lfunc_begin29         ; >> Call Site 6 <<
	.uleb128 Ltmp1650-Ltmp1649              ;   Call between Ltmp1649 and Ltmp1650
	.uleb128 Ltmp1651-Lfunc_begin29         ;     jumps to Ltmp1651
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1650-Lfunc_begin29         ; >> Call Site 7 <<
	.uleb128 Lfunc_end29-Ltmp1650           ;   Call between Ltmp1650 and Lfunc_end29
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end29:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1969:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1969
Lttbase29:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_forget_window
_tg_forget_window:                      ; @tg_forget_window
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_tg_retire_window_objects
	adrp	x8, _gWin@PAGE
	ldr	x0, [x8, _gWin@PAGEOFF]
	str	xzr, [x8, _gWin@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gRoot@PAGE
	ldr	x0, [x8, _gRoot@PAGEOFF]
	str	xzr, [x8, _gRoot@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gRingLayers@PAGE
	ldr	x0, [x8, _gRingLayers@PAGEOFF]
	str	xzr, [x8, _gRingLayers@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gClearColor@PAGE
	ldr	x0, [x8, _gClearColor@PAGEOFF]
	str	xzr, [x8, _gClearColor@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gRingColor@PAGE
	ldr	x0, [x8, _gRingColor@PAGEOFF]
	str	xzr, [x8, _gRingColor@PAGEOFF]
	bl	_objc_release
Lloh1866:
	adrp	x8, _gWindowShown@PAGE
	strb	wzr, [x8, _gWindowShown@PAGEOFF]
Lloh1867:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh1868:
	adrp	x8, _gRingBroken@PAGE
	strb	wzr, [x8, _gRingBroken@PAGEOFF]
Lloh1869:
	adrp	x8, _gGeomStampValid@PAGE
	strb	wzr, [x8, _gGeomStampValid@PAGEOFF]
Lloh1870:
	adrp	x8, _CGRectZero@GOTPAGE
Lloh1871:
	ldr	x8, [x8, _CGRectZero@GOTPAGEOFF]
Lloh1872:
	adrp	x9, _gBounds@PAGE
Lloh1873:
	add	x9, x9, _gBounds@PAGEOFF
	ldp	q0, q1, [x8]
	stp	q0, q1, [x9]
	adrp	x8, _gWindowSBpid@PAGE
	str	xzr, [x8, _gWindowSBpid@PAGEOFF]
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh1872, Lloh1873
	.loh AdrpLdrGot	Lloh1870, Lloh1871
	.loh AdrpAdrp	Lloh1869, Lloh1870
	.loh AdrpAdrp	Lloh1868, Lloh1869
	.loh AdrpAdrp	Lloh1867, Lloh1868
	.loh AdrpAdrp	Lloh1866, Lloh1867
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tg_retire_window_objects
_tg_retire_window_objects:              ; @tg_retire_window_objects
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	adrp	x19, _gRetiredProxies@PAGE
	ldr	x8, [x19, _gRetiredProxies@PAGEOFF]
	cbnz	x8, LBB42_2
; %bb.1:
Lloh1874:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGE
Lloh1875:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGEOFF]
Lloh1876:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.326@PAGE
Lloh1877:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.326@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, _gRetiredProxies@PAGEOFF]
	str	x0, [x19, _gRetiredProxies@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
LBB42_2:
Lloh1878:
	adrp	x8, _gWin@PAGE
Lloh1879:
	ldr	x2, [x8, _gWin@PAGEOFF]
	adrp	x20, _OBJC_SELECTOR_REFERENCES_.340@PAGE
	cbz	x2, LBB42_4
; %bb.3:
	ldr	x0, [x19, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x20, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	bl	_objc_msgSend
LBB42_4:
Lloh1880:
	adrp	x8, _gRoot@PAGE
Lloh1881:
	ldr	x2, [x8, _gRoot@PAGEOFF]
	cbz	x2, LBB42_6
; %bb.5:
	ldr	x0, [x19, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x20, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	bl	_objc_msgSend
LBB42_6:
	adrp	x21, _gRingLayers@PAGE
	ldr	x0, [x21, _gRingLayers@PAGEOFF]
Lloh1882:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.357@PAGE
Lloh1883:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.357@PAGEOFF]
	bl	_objc_msgSend
	cbz	x0, LBB42_8
; %bb.7:
	ldr	x0, [x19, _gRetiredProxies@PAGEOFF]
	ldr	x2, [x21, _gRingLayers@PAGEOFF]
Lloh1884:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.507@PAGE
Lloh1885:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.507@PAGEOFF]
	bl	_objc_msgSend
LBB42_8:
Lloh1886:
	adrp	x8, _gClearColor@PAGE
Lloh1887:
	ldr	x2, [x8, _gClearColor@PAGEOFF]
	cbz	x2, LBB42_10
; %bb.9:
	ldr	x0, [x19, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x20, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	bl	_objc_msgSend
LBB42_10:
Lloh1888:
	adrp	x8, _gRingColor@PAGE
Lloh1889:
	ldr	x2, [x8, _gRingColor@PAGEOFF]
	cbz	x2, LBB42_12
; %bb.11:
	ldr	x0, [x19, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x20, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1970
	brk	#0xc471
Ltmp1970:
	b	_objc_msgSend
LBB42_12:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh1876, Lloh1877
	.loh AdrpAdrp	Lloh1874, Lloh1876
	.loh AdrpLdr	Lloh1874, Lloh1875
	.loh AdrpLdr	Lloh1878, Lloh1879
	.loh AdrpLdr	Lloh1880, Lloh1881
	.loh AdrpLdr	Lloh1882, Lloh1883
	.loh AdrpLdr	Lloh1884, Lloh1885
	.loh AdrpLdr	Lloh1886, Lloh1887
	.loh AdrpLdr	Lloh1888, Lloh1889
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tg_pref_bool
_tg_pref_bool:                          ; @tg_pref_bool
Lfunc_begin30:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception30
; %bb.0:
	pacibsp
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x19, x1
	mov	x20, x0
	bl	_objc_retain
Ltmp1652:
Lloh1890:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1891:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	mov	x1, x20
	bl	_prefs_get
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1653:
; %bb.1:
	mov	x21, x0
Lloh1892:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.403@PAGE
Lloh1893:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.403@PAGEOFF]
Ltmp1654:
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp1655:
; %bb.2:
	tbz	w0, #0, LBB43_5
; %bb.3:
Ltmp1656:
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
Ltmp1657:
; %bb.4:
	mov	x19, x0
LBB43_5:
	mov	x0, x21
	bl	_objc_release
LBB43_6:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB43_7:
Ltmp1658:
	cmp	w1, #1
	b.ne	LBB43_9
; %bb.8:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB43_6
LBB43_9:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1890, Lloh1891
	.loh AdrpLdr	Lloh1892, Lloh1893
Lfunc_end30:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table43:
Lexception30:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase30-Lttbaseref30
Lttbaseref30:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end30-Lcst_begin30
Lcst_begin30:
	.uleb128 Lfunc_begin30-Lfunc_begin30    ; >> Call Site 1 <<
	.uleb128 Ltmp1652-Lfunc_begin30         ;   Call between Lfunc_begin30 and Ltmp1652
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1652-Lfunc_begin30         ; >> Call Site 2 <<
	.uleb128 Ltmp1657-Ltmp1652              ;   Call between Ltmp1652 and Ltmp1657
	.uleb128 Ltmp1658-Lfunc_begin30         ;     jumps to Ltmp1658
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1657-Lfunc_begin30         ; >> Call Site 3 <<
	.uleb128 Lfunc_end30-Ltmp1657           ;   Call between Ltmp1657 and Lfunc_end30
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end30:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1971:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1971
Lttbase30:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_pref_double
_tg_pref_double:                        ; @tg_pref_double
Lfunc_begin31:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception31
; %bb.0:
	pacibsp
	stp	d9, d8, [sp, #-64]!             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset b8, -56
	.cfi_offset b9, -64
	mov.16b	v8, v0
	mov	x19, x0
	bl	_objc_retain
Ltmp1659:
Lloh1894:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1895:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	mov	x1, x19
	bl	_prefs_get
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1660:
; %bb.1:
	mov	x20, x0
Lloh1896:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.408@PAGE
Lloh1897:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.408@PAGEOFF]
Ltmp1661:
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp1662:
; %bb.2:
	tbz	w0, #0, LBB44_5
; %bb.3:
Ltmp1664:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp1665:
; %bb.4:
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
	mov	x9, #9218868437227405312        ; =0x7ff0000000000000
	cmp	x8, x9
	fcsel	d8, d0, d8, lt
LBB44_5:
	mov	x0, x20
	bl	_objc_release
LBB44_6:
	mov	x0, x19
	bl	_objc_release
	mov.16b	v0, v8
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #64               ; 16-byte Folded Reload
	retab
LBB44_7:
Ltmp1666:
	b	LBB44_9
LBB44_8:
Ltmp1663:
LBB44_9:
	cmp	w1, #1
	b.ne	LBB44_11
; %bb.10:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB44_6
LBB44_11:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1894, Lloh1895
	.loh AdrpLdr	Lloh1896, Lloh1897
Lfunc_end31:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table44:
Lexception31:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase31-Lttbaseref31
Lttbaseref31:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end31-Lcst_begin31
Lcst_begin31:
	.uleb128 Lfunc_begin31-Lfunc_begin31    ; >> Call Site 1 <<
	.uleb128 Ltmp1659-Lfunc_begin31         ;   Call between Lfunc_begin31 and Ltmp1659
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1659-Lfunc_begin31         ; >> Call Site 2 <<
	.uleb128 Ltmp1662-Ltmp1659              ;   Call between Ltmp1659 and Ltmp1662
	.uleb128 Ltmp1663-Lfunc_begin31         ;     jumps to Ltmp1663
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1664-Lfunc_begin31         ; >> Call Site 3 <<
	.uleb128 Ltmp1665-Ltmp1664              ;   Call between Ltmp1664 and Ltmp1665
	.uleb128 Ltmp1666-Lfunc_begin31         ;     jumps to Ltmp1666
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1665-Lfunc_begin31         ; >> Call Site 4 <<
	.uleb128 Lfunc_end31-Ltmp1665           ;   Call between Ltmp1665 and Lfunc_end31
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end31:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1972:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1972
Lttbase31:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_pref_string
_tg_pref_string:                        ; @tg_pref_string
Lfunc_begin32:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception32
; %bb.0:
	pacibsp
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x20, x1
	mov	x19, x0
	bl	_objc_retain
	mov	x0, x20
	bl	_objc_retain
Ltmp1667:
Lloh1898:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1899:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	mov	x1, x19
	bl	_prefs_get
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1668:
; %bb.1:
	mov	x21, x0
Lloh1900:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1901:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp1669:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1670:
; %bb.2:
Ltmp1671:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp1672:
; %bb.3:
	tbz	w0, #0, LBB45_5
; %bb.4:
	mov	x0, x21
	bl	_objc_retain
	mov	x22, x21
	b	LBB45_11
LBB45_5:
Lloh1902:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh1903:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1673:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1674:
; %bb.6:
Ltmp1675:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp1676:
; %bb.7:
	tbz	w0, #0, LBB45_10
; %bb.8:
Lloh1904:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.520@PAGE
Lloh1905:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.520@PAGEOFF]
Ltmp1677:
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1678:
; %bb.9:
	mov	x22, x0
	b	LBB45_11
LBB45_10:
	mov	x0, x20
	bl	_objc_retain
	mov	x22, x20
LBB45_11:
	mov	x0, x21
	bl	_objc_release
LBB45_12:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1973
	brk	#0xc471
Ltmp1973:
	b	_objc_autoreleaseReturnValue
LBB45_13:
Ltmp1679:
	cmp	w1, #1
	b.ne	LBB45_15
; %bb.14:
	bl	_objc_begin_catch
	mov	x0, x20
	bl	_objc_retain
	bl	_objc_end_catch
	mov	x22, x20
	b	LBB45_12
LBB45_15:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1898, Lloh1899
	.loh AdrpLdr	Lloh1900, Lloh1901
	.loh AdrpLdr	Lloh1902, Lloh1903
	.loh AdrpLdr	Lloh1904, Lloh1905
Lfunc_end32:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table45:
Lexception32:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase32-Lttbaseref32
Lttbaseref32:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end32-Lcst_begin32
Lcst_begin32:
	.uleb128 Lfunc_begin32-Lfunc_begin32    ; >> Call Site 1 <<
	.uleb128 Ltmp1667-Lfunc_begin32         ;   Call between Lfunc_begin32 and Ltmp1667
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1667-Lfunc_begin32         ; >> Call Site 2 <<
	.uleb128 Ltmp1672-Ltmp1667              ;   Call between Ltmp1667 and Ltmp1672
	.uleb128 Ltmp1679-Lfunc_begin32         ;     jumps to Ltmp1679
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1672-Lfunc_begin32         ; >> Call Site 3 <<
	.uleb128 Ltmp1673-Ltmp1672              ;   Call between Ltmp1672 and Ltmp1673
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1673-Lfunc_begin32         ; >> Call Site 4 <<
	.uleb128 Ltmp1678-Ltmp1673              ;   Call between Ltmp1673 and Ltmp1678
	.uleb128 Ltmp1679-Lfunc_begin32         ;     jumps to Ltmp1679
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1678-Lfunc_begin32         ; >> Call Site 5 <<
	.uleb128 Lfunc_end32-Ltmp1678           ;   Call between Ltmp1678 and Lfunc_end32
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end32:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1974:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1974
Lttbase32:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_sync_window
_tg_sync_window:                        ; @tg_sync_window
	.cfi_startproc
; %bb.0:
	cbz	w0, LBB46_4
; %bb.1:
Lloh1906:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1907:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1908:
	ldr	w8, [x8]
Lloh1909:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1910:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1911:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB46_4
; %bb.2:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_tg_window_ensure
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	tbz	w0, #0, LBB46_5
; %bb.3:
	mov	w0, #1                          ; =0x1
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1975
	brk	#0xc471
Ltmp1975:
	b	_tg_window_show
LBB46_4:
	mov	w0, #0                          ; =0x0
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1976
	brk	#0xc471
Ltmp1976:
	b	_tg_window_show
LBB46_5:
Lloh1912:
	adrp	x8, _gLastError@PAGE
Lloh1913:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh1914:
	adrp	x9, l__unnamed_cfstring_.30@PAGE
Lloh1915:
	add	x9, x9, l__unnamed_cfstring_.30@PAGEOFF
	cmp	x8, #0
	csel	x0, x9, x8, eq
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1977
	brk	#0xc471
Ltmp1977:
	b	_tg_enter_failsafe
	.loh AdrpLdrGotLdr	Lloh1909, Lloh1910, Lloh1911
	.loh AdrpLdrGotLdr	Lloh1906, Lloh1907, Lloh1908
	.loh AdrpAdd	Lloh1914, Lloh1915
	.loh AdrpLdr	Lloh1912, Lloh1913
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tg_active_scene
_tg_active_scene:                       ; @tg_active_scene
Lfunc_begin33:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception33
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	sub	sp, sp, #432
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
Lloh1916:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1917:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1918:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh1919:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.565@PAGE
Lloh1920:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.565@PAGEOFF]
Lloh1921:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.567@PAGE
Lloh1922:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.567@PAGEOFF]
Ltmp1680:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1681:
; %bb.1:
Ltmp1682:
	mov	x19, x0
Lloh1923:
	adrp	x0, l__unnamed_cfstring_.570@PAGE
Lloh1924:
	add	x0, x0, l__unnamed_cfstring_.570@PAGEOFF
	bl	_NSSelectorFromString
	mov	x1, x0
Ltmp1683:
; %bb.2:
Ltmp1684:
	mov	x0, x19
	bl	_objc_opt_respondsToSelector
Ltmp1685:
; %bb.3:
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.406@PAGE
	str	x19, [sp, #8]                   ; 8-byte Folded Spill
	tbz	w0, #0, LBB47_26
; %bb.4:
Ltmp1687:
Lloh1925:
	adrp	x0, l__unnamed_cfstring_.570@PAGE
Lloh1926:
	add	x0, x0, l__unnamed_cfstring_.570@PAGEOFF
	bl	_NSSelectorFromString
Ltmp1688:
; %bb.5:
	mov	x2, x0
Lloh1927:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.572@PAGE
Lloh1928:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.572@PAGEOFF]
Ltmp1689:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1690:
; %bb.6:
	mov	x28, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_.406@PAGEOFF]
Ltmp1692:
Lloh1929:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh1930:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1693:
; %bb.7:
	mov	x24, x0
	cbz	x0, LBB47_24
; %bb.8:
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
Lloh1931:
	adrp	x25, l__unnamed_nsarray_@PAGE
Lloh1932:
	add	x25, x25, l__unnamed_nsarray_@PAGEOFF
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGE
LBB47_9:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB47_10 Depth 2
	mov	x27, #0                         ; =0x0
LBB47_10:                               ;   Parent Loop BB47_9 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB47_12
; %bb.11:                               ;   in Loop: Header=BB47_10 Depth=2
Ltmp1695:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp1696:
LBB47_12:                               ;   in Loop: Header=BB47_10 Depth=2
	ldr	x8, [sp, #104]
	add	x8, x8, x27, lsl #3
	ldr	x0, [x8]
Ltmp1698:
	bl	_NSSelectorFromString
Ltmp1699:
; %bb.13:                               ;   in Loop: Header=BB47_10 Depth=2
	cbz	x28, LBB47_21
; %bb.14:                               ;   in Loop: Header=BB47_10 Depth=2
Ltmp1700:
	mov	x21, x0
	mov	x0, x28
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp1701:
; %bb.15:                               ;   in Loop: Header=BB47_10 Depth=2
	tbz	w0, #0, LBB47_21
; %bb.16:                               ;   in Loop: Header=BB47_10 Depth=2
Ltmp1703:
	mov	x0, x28
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1704:
; %bb.17:                               ;   in Loop: Header=BB47_10 Depth=2
	mov	x21, x0
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGEOFF]
Ltmp1705:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1706:
; %bb.18:                               ;   in Loop: Header=BB47_10 Depth=2
Ltmp1707:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp1708:
; %bb.19:                               ;   in Loop: Header=BB47_10 Depth=2
	tbnz	w0, #0, LBB47_50
; %bb.20:                               ;   in Loop: Header=BB47_10 Depth=2
Ltmp1710:
	mov	x0, x21
	bl	_objc_release
Ltmp1711:
LBB47_21:                               ;   in Loop: Header=BB47_10 Depth=2
	add	x27, x27, #1
	cmp	x24, x27
	b.ne	LBB47_10
; %bb.22:                               ;   in Loop: Header=BB47_9 Depth=1
Ltmp1712:
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x25
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1713:
; %bb.23:                               ;   in Loop: Header=BB47_9 Depth=1
	mov	x24, x0
	cbnz	x0, LBB47_9
LBB47_24:
Ltmp1715:
	mov	x0, x28
	bl	_objc_release
Ltmp1716:
; %bb.25:
	ldr	x19, [sp, #8]                   ; 8-byte Folded Reload
LBB47_26:
Ltmp1717:
Lloh1933:
	adrp	x0, l__unnamed_cfstring_.583@PAGE
Lloh1934:
	add	x0, x0, l__unnamed_cfstring_.583@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp1718:
; %bb.27:
	mov	x22, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh1935:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.585@PAGE
Lloh1936:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.585@PAGEOFF]
Ltmp1720:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1721:
; %bb.28:
	mov	x28, x0
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.406@PAGEOFF]
Ltmp1722:
	add	x2, sp, #32
	add	x3, sp, #160
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1723:
; %bb.29:
	mov	x24, x0
	cbz	x0, LBB47_49
; %bb.30:
	mov	x21, x28
	str	xzr, [sp, #24]                  ; 8-byte Folded Spill
	ldr	x8, [sp, #48]
	ldr	x28, [x8]
	mov	x23, #-1                        ; =0xffffffffffffffff
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGE
LBB47_31:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB47_32 Depth 2
	mov	x20, #0                         ; =0x0
Lloh1937:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.587@PAGE
Lloh1938:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.587@PAGEOFF]
LBB47_32:                               ;   Parent Loop BB47_31 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB47_34
; %bb.33:                               ;   in Loop: Header=BB47_32 Depth=2
Ltmp1725:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp1726:
LBB47_34:                               ;   in Loop: Header=BB47_32 Depth=2
	ldr	x8, [sp, #40]
	add	x8, x8, x20, lsl #3
	ldr	x26, [x8]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGEOFF]
Ltmp1727:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1728:
; %bb.35:                               ;   in Loop: Header=BB47_32 Depth=2
Ltmp1729:
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
Ltmp1730:
; %bb.36:                               ;   in Loop: Header=BB47_32 Depth=2
	tbz	w0, #0, LBB47_45
; %bb.37:                               ;   in Loop: Header=BB47_32 Depth=2
	cbz	x22, LBB47_40
; %bb.38:                               ;   in Loop: Header=BB47_32 Depth=2
Ltmp1732:
	mov	x0, x26
	mov	x1, x22
	bl	_objc_opt_isKindOfClass
Ltmp1733:
; %bb.39:                               ;   in Loop: Header=BB47_32 Depth=2
	mov	x27, x0
	b	LBB47_41
LBB47_40:                               ;   in Loop: Header=BB47_32 Depth=2
	mov	w27, #0                         ; =0x0
LBB47_41:                               ;   in Loop: Header=BB47_32 Depth=2
Ltmp1734:
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
Ltmp1735:
; %bb.42:                               ;   in Loop: Header=BB47_32 Depth=2
	tst	w27, #0x1
	mov	w8, #2                          ; =0x2
	csel	x8, x8, xzr, ne
	cmp	x0, #0
	cinc	x27, x8, eq
	cmp	x27, x23
	b.le	LBB47_45
; %bb.43:                               ;   in Loop: Header=BB47_32 Depth=2
	mov	x0, x26
	bl	_objc_retain
Ltmp1737:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1738:
; %bb.44:                               ;   in Loop: Header=BB47_32 Depth=2
	str	x26, [sp, #24]                  ; 8-byte Folded Spill
	mov	x23, x27
LBB47_45:                               ;   in Loop: Header=BB47_32 Depth=2
	add	x20, x20, #1
	cmp	x24, x20
	b.ne	LBB47_32
; %bb.46:                               ;   in Loop: Header=BB47_31 Depth=1
Ltmp1739:
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x21
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1740:
; %bb.47:                               ;   in Loop: Header=BB47_31 Depth=1
	mov	x24, x0
	cbnz	x0, LBB47_31
; %bb.48:
	mov	x28, x21
	ldr	x21, [sp, #24]                  ; 8-byte Folded Reload
	b	LBB47_50
LBB47_49:
	mov	x21, #0                         ; =0x0
LBB47_50:
Ltmp1742:
	mov	x0, x28
	bl	_objc_release
Ltmp1743:
; %bb.51:
Ltmp1744:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1745:
LBB47_52:
	ldur	x8, [x29, #-96]
Lloh1939:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1940:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1941:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB47_54
; %bb.53:
	mov	x0, x21
	add	sp, sp, #432
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1978
	brk	#0xc471
Ltmp1978:
	b	_objc_autoreleaseReturnValue
LBB47_54:
	bl	___stack_chk_fail
LBB47_55:
Ltmp1694:
	b	LBB47_69
LBB47_56:
Ltmp1719:
	b	LBB47_69
LBB47_57:
Ltmp1714:
	b	LBB47_69
LBB47_58:
Ltmp1691:
	b	LBB47_69
LBB47_59:
Ltmp1724:
	b	LBB47_69
LBB47_60:
Ltmp1686:
	b	LBB47_69
LBB47_61:
Ltmp1741:
	b	LBB47_69
LBB47_62:
Ltmp1697:
	b	LBB47_69
LBB47_63:
Ltmp1709:
	b	LBB47_69
LBB47_64:
Ltmp1702:
	b	LBB47_69
LBB47_65:
Ltmp1746:
LBB47_66:
	bl	__Unwind_Resume
LBB47_67:
Ltmp1736:
	b	LBB47_69
LBB47_68:
Ltmp1731:
LBB47_69:
	cmp	w1, #1
	b.ne	LBB47_66
; %bb.70:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB47_52
	.loh AdrpLdr	Lloh1921, Lloh1922
	.loh AdrpAdrp	Lloh1919, Lloh1921
	.loh AdrpLdr	Lloh1919, Lloh1920
	.loh AdrpLdrGotLdr	Lloh1916, Lloh1917, Lloh1918
	.loh AdrpAdd	Lloh1923, Lloh1924
	.loh AdrpAdd	Lloh1925, Lloh1926
	.loh AdrpLdr	Lloh1927, Lloh1928
	.loh AdrpAdd	Lloh1929, Lloh1930
	.loh AdrpAdd	Lloh1931, Lloh1932
	.loh AdrpAdd	Lloh1933, Lloh1934
	.loh AdrpLdr	Lloh1935, Lloh1936
	.loh AdrpLdr	Lloh1937, Lloh1938
	.loh AdrpLdrGotLdr	Lloh1939, Lloh1940, Lloh1941
Lfunc_end33:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table47:
Lexception33:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase33-Lttbaseref33
Lttbaseref33:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end33-Lcst_begin33
Lcst_begin33:
	.uleb128 Ltmp1680-Lfunc_begin33         ; >> Call Site 1 <<
	.uleb128 Ltmp1685-Ltmp1680              ;   Call between Ltmp1680 and Ltmp1685
	.uleb128 Ltmp1686-Lfunc_begin33         ;     jumps to Ltmp1686
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1687-Lfunc_begin33         ; >> Call Site 2 <<
	.uleb128 Ltmp1690-Ltmp1687              ;   Call between Ltmp1687 and Ltmp1690
	.uleb128 Ltmp1691-Lfunc_begin33         ;     jumps to Ltmp1691
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1692-Lfunc_begin33         ; >> Call Site 3 <<
	.uleb128 Ltmp1693-Ltmp1692              ;   Call between Ltmp1692 and Ltmp1693
	.uleb128 Ltmp1694-Lfunc_begin33         ;     jumps to Ltmp1694
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1695-Lfunc_begin33         ; >> Call Site 4 <<
	.uleb128 Ltmp1696-Ltmp1695              ;   Call between Ltmp1695 and Ltmp1696
	.uleb128 Ltmp1697-Lfunc_begin33         ;     jumps to Ltmp1697
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1698-Lfunc_begin33         ; >> Call Site 5 <<
	.uleb128 Ltmp1701-Ltmp1698              ;   Call between Ltmp1698 and Ltmp1701
	.uleb128 Ltmp1702-Lfunc_begin33         ;     jumps to Ltmp1702
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1703-Lfunc_begin33         ; >> Call Site 6 <<
	.uleb128 Ltmp1708-Ltmp1703              ;   Call between Ltmp1703 and Ltmp1708
	.uleb128 Ltmp1709-Lfunc_begin33         ;     jumps to Ltmp1709
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1710-Lfunc_begin33         ; >> Call Site 7 <<
	.uleb128 Ltmp1711-Ltmp1710              ;   Call between Ltmp1710 and Ltmp1711
	.uleb128 Ltmp1746-Lfunc_begin33         ;     jumps to Ltmp1746
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1712-Lfunc_begin33         ; >> Call Site 8 <<
	.uleb128 Ltmp1713-Ltmp1712              ;   Call between Ltmp1712 and Ltmp1713
	.uleb128 Ltmp1714-Lfunc_begin33         ;     jumps to Ltmp1714
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1715-Lfunc_begin33         ; >> Call Site 9 <<
	.uleb128 Ltmp1716-Ltmp1715              ;   Call between Ltmp1715 and Ltmp1716
	.uleb128 Ltmp1746-Lfunc_begin33         ;     jumps to Ltmp1746
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1717-Lfunc_begin33         ; >> Call Site 10 <<
	.uleb128 Ltmp1718-Ltmp1717              ;   Call between Ltmp1717 and Ltmp1718
	.uleb128 Ltmp1719-Lfunc_begin33         ;     jumps to Ltmp1719
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1720-Lfunc_begin33         ; >> Call Site 11 <<
	.uleb128 Ltmp1723-Ltmp1720              ;   Call between Ltmp1720 and Ltmp1723
	.uleb128 Ltmp1724-Lfunc_begin33         ;     jumps to Ltmp1724
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1725-Lfunc_begin33         ; >> Call Site 12 <<
	.uleb128 Ltmp1730-Ltmp1725              ;   Call between Ltmp1725 and Ltmp1730
	.uleb128 Ltmp1731-Lfunc_begin33         ;     jumps to Ltmp1731
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1732-Lfunc_begin33         ; >> Call Site 13 <<
	.uleb128 Ltmp1735-Ltmp1732              ;   Call between Ltmp1732 and Ltmp1735
	.uleb128 Ltmp1736-Lfunc_begin33         ;     jumps to Ltmp1736
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1735-Lfunc_begin33         ; >> Call Site 14 <<
	.uleb128 Ltmp1737-Ltmp1735              ;   Call between Ltmp1735 and Ltmp1737
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1737-Lfunc_begin33         ; >> Call Site 15 <<
	.uleb128 Ltmp1738-Ltmp1737              ;   Call between Ltmp1737 and Ltmp1738
	.uleb128 Ltmp1746-Lfunc_begin33         ;     jumps to Ltmp1746
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1739-Lfunc_begin33         ; >> Call Site 16 <<
	.uleb128 Ltmp1740-Ltmp1739              ;   Call between Ltmp1739 and Ltmp1740
	.uleb128 Ltmp1741-Lfunc_begin33         ;     jumps to Ltmp1741
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1742-Lfunc_begin33         ; >> Call Site 17 <<
	.uleb128 Ltmp1745-Ltmp1742              ;   Call between Ltmp1742 and Ltmp1745
	.uleb128 Ltmp1746-Lfunc_begin33         ;     jumps to Ltmp1746
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1745-Lfunc_begin33         ; >> Call Site 18 <<
	.uleb128 Lfunc_end33-Ltmp1745           ;   Call between Ltmp1745 and Lfunc_end33
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end33:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1979:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1979
Lttbase33:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __tg_start_timer_block_invoke
___tg_start_timer_block_invoke:         ; @__tg_start_timer_block_invoke
Lfunc_begin34:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception34
; %bb.0:
	pacibsp
	sub	sp, sp, #80
	stp	d9, d8, [sp, #16]               ; 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset b8, -56
	.cfi_offset b9, -64
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB48_23
; %bb.1:
Lloh1942:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1943:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1944:
	ldr	w8, [x8]
Lloh1945:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1946:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1947:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB48_6
; %bb.2:
Ltmp1773:
Lloh1948:
	adrp	x0, _gLock@PAGE
Lloh1949:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1774:
; %bb.3:
Lloh1950:
	adrp	x8, _gState@PAGE+2376
Lloh1951:
	add	x8, x8, _gState@PAGEOFF+2376
	str	wzr, [x8]
	strb	wzr, [x8, #4]
Ltmp1775:
Lloh1952:
	adrp	x0, _gLock@PAGE
Lloh1953:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1776:
; %bb.4:
Ltmp1777:
	bl	_tg_forget_window
Ltmp1778:
; %bb.5:
	adrp	x8, _gAppliedSBpid@PAGE
	str	xzr, [x8, _gAppliedSBpid@PAGEOFF]
	b	LBB48_23
LBB48_6:
Lloh1954:
	adrp	x8, _gAppliedSBpid@PAGE
Lloh1955:
	ldr	x8, [x8, _gAppliedSBpid@PAGEOFF]
Lloh1956:
	adrp	x9, _g_inj_sbpid@GOTPAGE
Lloh1957:
	ldr	x9, [x9, _g_inj_sbpid@GOTPAGEOFF]
Lloh1958:
	ldr	x9, [x9]
	cmp	x8, x9
	b.ne	LBB48_21
; %bb.7:
Ltmp1751:
	bl	_tg_check_failures
Ltmp1752:
; %bb.8:
Ltmp1753:
Lloh1959:
	adrp	x0, _gLock@PAGE
Lloh1960:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1754:
; %bb.9:
Lloh1961:
	adrp	x8, _gState@PAGE+2376
Lloh1962:
	add	x8, x8, _gState@PAGEOFF+2376
	ldrb	w19, [x8, #4]
	ldr	d8, [x8, #24]
	ldrb	w20, [x8, #128]
	ldr	w21, [x8]
Ltmp1755:
Lloh1963:
	adrp	x0, _gLock@PAGE
Lloh1964:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1756:
; %bb.10:
	cmp	w21, #0
	cset	w8, ne
	cbnz	w20, LBB48_23
; %bb.11:
	orr	w8, w8, w19
	tbz	w8, #0, LBB48_23
; %bb.12:
Ltmp1757:
	bl	_tg_refresh_geometry
Ltmp1758:
; %bb.13:
	cmp	w0, #1
	b.lt	LBB48_15
; %bb.14:
Ltmp1759:
	bl	_tg_schedule_rings
Ltmp1760:
LBB48_15:
	cbz	w19, LBB48_23
; %bb.16:
Ltmp1762:
	bl	_CACurrentMediaTime
Ltmp1763:
; %bb.17:
	fmov	d1, #0.25000000
	fadd	d1, d8, d1
	fcmp	d0, d1
	b.lt	LBB48_23
; %bb.18:
	adrp	x8, _gPrimitiveRecording@PAGE
	ldrb	w8, [x8, _gPrimitiveRecording@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB48_24
; %bb.19:
Ltmp1768:
Lloh1965:
	adrp	x0, l__unnamed_cfstring_.607@PAGE
Lloh1966:
	add	x0, x0, l__unnamed_cfstring_.607@PAGEOFF
	bl	_rl_log
Ltmp1769:
; %bb.20:
Ltmp1770:
	bl	_touchguard_primitive_stop_recording
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp1771:
	b	LBB48_23
LBB48_21:
Ltmp1747:
	bl	_tg_drop_stale_window_if_needed
Ltmp1748:
; %bb.22:
Ltmp1749:
	mov	w0, #1                          ; =0x1
	bl	_tg_apply_state
Ltmp1750:
LBB48_23:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #80
	retab
LBB48_24:
Ltmp1764:
Lloh1967:
	adrp	x0, l__unnamed_cfstring_.610@PAGE
Lloh1968:
	add	x0, x0, l__unnamed_cfstring_.610@PAGEOFF
	bl	_rl_log
Ltmp1765:
; %bb.25:
Ltmp1766:
	mov	w0, #1                          ; =0x1
	bl	_touchguard_stop_recording
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp1767:
	b	LBB48_23
LBB48_26:
Ltmp1772:
	b	LBB48_29
LBB48_27:
Ltmp1761:
	b	LBB48_29
LBB48_28:
Ltmp1779:
LBB48_29:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB48_34
; %bb.30:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1969:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1970:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1971:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1972:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1780:
	str	x19, [sp]
Lloh1973:
	adrp	x2, l__unnamed_cfstring_.613@PAGE
Lloh1974:
	add	x2, x2, l__unnamed_cfstring_.613@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1781:
; %bb.31:
Ltmp1782:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp1783:
; %bb.32:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1980
	brk	#0xc471
Ltmp1980:
	b	_objc_end_catch
LBB48_33:
Ltmp1784:
	mov	x19, x0
	bl	_objc_end_catch
LBB48_34:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1945, Lloh1946, Lloh1947
	.loh AdrpLdrGotLdr	Lloh1942, Lloh1943, Lloh1944
	.loh AdrpAdd	Lloh1948, Lloh1949
	.loh AdrpAdd	Lloh1952, Lloh1953
	.loh AdrpAdd	Lloh1950, Lloh1951
	.loh AdrpLdrGotLdr	Lloh1956, Lloh1957, Lloh1958
	.loh AdrpLdr	Lloh1954, Lloh1955
	.loh AdrpAdd	Lloh1959, Lloh1960
	.loh AdrpAdd	Lloh1963, Lloh1964
	.loh AdrpAdd	Lloh1961, Lloh1962
	.loh AdrpAdd	Lloh1965, Lloh1966
	.loh AdrpAdd	Lloh1967, Lloh1968
	.loh AdrpAdd	Lloh1973, Lloh1974
	.loh AdrpLdr	Lloh1971, Lloh1972
	.loh AdrpAdrp	Lloh1969, Lloh1971
	.loh AdrpLdr	Lloh1969, Lloh1970
Lfunc_end34:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table48:
Lexception34:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase34-Lttbaseref34
Lttbaseref34:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end34-Lcst_begin34
Lcst_begin34:
	.uleb128 Ltmp1773-Lfunc_begin34         ; >> Call Site 1 <<
	.uleb128 Ltmp1752-Ltmp1773              ;   Call between Ltmp1773 and Ltmp1752
	.uleb128 Ltmp1779-Lfunc_begin34         ;     jumps to Ltmp1779
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1753-Lfunc_begin34         ; >> Call Site 2 <<
	.uleb128 Ltmp1760-Ltmp1753              ;   Call between Ltmp1753 and Ltmp1760
	.uleb128 Ltmp1761-Lfunc_begin34         ;     jumps to Ltmp1761
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1762-Lfunc_begin34         ; >> Call Site 3 <<
	.uleb128 Ltmp1771-Ltmp1762              ;   Call between Ltmp1762 and Ltmp1771
	.uleb128 Ltmp1772-Lfunc_begin34         ;     jumps to Ltmp1772
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1747-Lfunc_begin34         ; >> Call Site 4 <<
	.uleb128 Ltmp1750-Ltmp1747              ;   Call between Ltmp1747 and Ltmp1750
	.uleb128 Ltmp1779-Lfunc_begin34         ;     jumps to Ltmp1779
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1764-Lfunc_begin34         ; >> Call Site 5 <<
	.uleb128 Ltmp1767-Ltmp1764              ;   Call between Ltmp1764 and Ltmp1767
	.uleb128 Ltmp1772-Lfunc_begin34         ;     jumps to Ltmp1772
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1767-Lfunc_begin34         ; >> Call Site 6 <<
	.uleb128 Ltmp1780-Ltmp1767              ;   Call between Ltmp1767 and Ltmp1780
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1780-Lfunc_begin34         ; >> Call Site 7 <<
	.uleb128 Ltmp1783-Ltmp1780              ;   Call between Ltmp1780 and Ltmp1783
	.uleb128 Ltmp1784-Lfunc_begin34         ;     jumps to Ltmp1784
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1783-Lfunc_begin34         ; >> Call Site 8 <<
	.uleb128 Lfunc_end34-Ltmp1783           ;   Call between Ltmp1783 and Lfunc_end34
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end34:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1981:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1981
Lttbase34:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __tg_schedule_rings_block_invoke
___tg_schedule_rings_block_invoke:      ; @__tg_schedule_rings_block_invoke
Lfunc_begin35:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception35
; %bb.0:
	pacibsp
	stp	d13, d12, [sp, #-144]!          ; 16-byte Folded Spill
	stp	d11, d10, [sp, #16]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #48]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #64]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #80]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
	add	x29, sp, #128
	sub	sp, sp, #1856
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	.cfi_offset b12, -136
	.cfi_offset b13, -144
Lloh1975:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1976:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1977:
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
Lloh1978:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh1979:
	adrp	x8, _gRoot@PAGE
Lloh1980:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cbz	x8, LBB49_68
; %bb.1:
Ltmp1785:
Lloh1981:
	adrp	x0, _gLock@PAGE
Lloh1982:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1786:
; %bb.2:
Lloh1983:
	adrp	x8, _gState@PAGE+1576
Lloh1984:
	ldr	w20, [x8, _gState@PAGEOFF+1576]
	cmp	w20, #64
	mov	w8, #64                         ; =0x40
	csel	w19, w20, w8, lt
	cmp	w20, #1
	b.lt	LBB49_4
; %bb.3:
	add	w8, w19, w19, lsl #1
	lsl	w2, w8, #3
Lloh1985:
	adrp	x1, _gState@PAGE+40
Lloh1986:
	add	x1, x1, _gState@PAGEOFF+40
	add	x0, sp, #304
	mov	w3, #1536                       ; =0x600
	bl	___memcpy_chk
LBB49_4:
Lloh1987:
	adrp	x8, _gState@PAGE+1
Lloh1988:
	add	x8, x8, _gState@PAGEOFF+1
	ldrb	w22, [x8], #-1
	ldr	w21, [x8, #2376]
	ldr	w9, [x8, #2428]
	str	w9, [sp, #108]                  ; 4-byte Folded Spill
	ldr	w9, [x8, #2432]
	str	w9, [sp, #44]                   ; 4-byte Folded Spill
	ldr	d8, [x8, #2440]
	ldr	d9, [x8, #2448]
	ldr	d11, [x8, #2456]
	ldr	d10, [x8, #2464]
Ltmp1787:
Lloh1989:
	adrp	x0, _gLock@PAGE
Lloh1990:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1788:
; %bb.5:
	adrp	x28, _gRingLayers@PAGE
	ldr	x8, [x28, _gRingLayers@PAGEOFF]
	cbnz	x8, LBB49_8
; %bb.6:
Lloh1991:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGE
Lloh1992:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGEOFF]
Lloh1993:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.326@PAGE
Lloh1994:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.326@PAGEOFF]
Ltmp1789:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1790:
; %bb.7:
	ldr	x8, [x28, _gRingLayers@PAGEOFF]
	str	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp1792:
	mov	x0, x8
	bl	_objc_release
Ltmp1793:
LBB49_8:
Lloh1995:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.622@PAGE
Lloh1996:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.622@PAGEOFF]
Lloh1997:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.624@PAGE
Lloh1998:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.624@PAGEOFF]
	cbz	w20, LBB49_44
; %bb.9:
	adrp	x8, _gWindowShown@PAGE
	ldrb	w8, [x8, _gWindowShown@PAGEOFF]
	cbz	w8, LBB49_44
; %bb.10:
	tbz	w22, #0, LBB49_44
; %bb.11:
	adrp	x8, _gRingBroken@PAGE
	ldrb	w8, [x8, _gRingBroken@PAGEOFF]
	tbnz	w8, #0, LBB49_44
; %bb.12:
	cbz	w21, LBB49_44
; %bb.13:
Ltmp1794:
	bl	_objc_msgSend
Ltmp1795:
; %bb.14:
Lloh1999:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.622@PAGE
Lloh2000:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.622@PAGEOFF]
Lloh2001:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.626@PAGE
Lloh2002:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.626@PAGEOFF]
Ltmp1796:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1797:
; %bb.15:
Lloh2003:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.357@PAGE
Lloh2004:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.357@PAGEOFF]
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.630@PAGE
	cmp	w20, #1
	b.lt	LBB49_58
; %bb.16:
	mov	x22, #0                         ; =0x0
Lloh2005:
	adrp	x8, _gBounds@PAGE+16
Lloh2006:
	add	x8, x8, _gBounds@PAGEOFF+16
	fmov	d0, #1.00000000
	ldp	d2, d1, [x8]
	fcmp	d10, d0
	fcsel	d10, d10, d1, gt
Lloh2007:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.633@PAGE
Lloh2008:
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.633@PAGEOFF]
Lloh2009:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.635@PAGE
Lloh2010:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.635@PAGEOFF]
Lloh2011:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.637@PAGE
Lloh2012:
	ldr	x11, [x8, _OBJC_SELECTOR_REFERENCES_.637@PAGEOFF]
	fcmp	d11, d0
	fcsel	d11, d11, d2, gt
Lloh2013:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.340@PAGE
Lloh2014:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	stp	x8, x11, [sp, #16]              ; 16-byte Folded Spill
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.630@PAGEOFF]
	str	x8, [sp, #32]                   ; 8-byte Folded Spill
Lloh2015:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.640@PAGE
Lloh2016:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.640@PAGEOFF]
	stp	x8, x10, [sp, #88]              ; 16-byte Folded Spill
Lloh2017:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.642@PAGE
Lloh2018:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.642@PAGEOFF]
Lloh2019:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.644@PAGE
Lloh2020:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.644@PAGEOFF]
	stp	x8, x9, [sp, #72]               ; 16-byte Folded Spill
Lloh2021:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.646@PAGE
Lloh2022:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.646@PAGEOFF]
Lloh2023:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.648@PAGE
Lloh2024:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.648@PAGEOFF]
Lloh2025:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.650@PAGE
Lloh2026:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.650@PAGEOFF]
	stp	x8, x9, [sp, #56]               ; 16-byte Folded Spill
Lloh2027:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.652@PAGE
Lloh2028:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.652@PAGEOFF]
	str	x8, [sp, #48]                   ; 8-byte Folded Spill
Lloh2029:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.548@PAGE
	add	x9, sp, #304
	add	x23, x9, #16
Lloh2030:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.548@PAGEOFF]
LBB49_17:                               ; =>This Inner Loop Header: Depth=1
	ldp	d2, d3, [x23, #-16]
	str	d2, [sp, #176]
	str	d3, [sp, #112]
	ldr	w8, [sp, #108]                  ; 4-byte Folded Reload
	cmp	w8, #1
	b.ne	LBB49_19
; %bb.18:                               ;   in Loop: Header=BB49_17 Depth=1
Ltmp1799:
	add	x1, sp, #176
	add	x2, sp, #112
	ldr	w0, [sp, #44]                   ; 4-byte Folded Reload
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_natural_to_logical
Ltmp1800:
LBB49_19:                               ;   in Loop: Header=BB49_17 Depth=1
	ldr	d12, [x23]
	ldr	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp1802:
	mov	x1, x21
	bl	_objc_msgSend
Ltmp1803:
; %bb.20:                               ;   in Loop: Header=BB49_17 Depth=1
	cmp	x22, x0
	b.hs	LBB49_23
; %bb.21:                               ;   in Loop: Header=BB49_17 Depth=1
	ldr	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp1816:
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1817:
; %bb.22:                               ;   in Loop: Header=BB49_17 Depth=1
	mov	x25, x0
	b	LBB49_29
LBB49_23:                               ;   in Loop: Header=BB49_17 Depth=1
Lloh2031:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.631@PAGE
Lloh2032:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.631@PAGEOFF]
Ltmp1804:
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1805:
; %bb.24:                               ;   in Loop: Header=BB49_17 Depth=1
Ltmp1806:
	mov	x25, x0
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x1, x24
	mov.16b	v2, v11
	mov.16b	v3, v10
	bl	_objc_msgSend
Ltmp1807:
; %bb.25:                               ;   in Loop: Header=BB49_17 Depth=1
Lloh2033:
	adrp	x8, _gRoot@PAGE
Lloh2034:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp1808:
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1809:
; %bb.26:                               ;   in Loop: Header=BB49_17 Depth=1
Ltmp1810:
	mov	x27, x0
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	x2, x25
	bl	_objc_msgSend
Ltmp1811:
; %bb.27:                               ;   in Loop: Header=BB49_17 Depth=1
Ltmp1812:
	mov	x0, x27
	bl	_objc_release
Ltmp1813:
; %bb.28:                               ;   in Loop: Header=BB49_17 Depth=1
	ldr	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp1814:
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	x2, x25
	bl	_objc_msgSend
Ltmp1815:
LBB49_29:                               ;   in Loop: Header=BB49_17 Depth=1
Ltmp1818:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x25
	mov	x1, x24
	mov.16b	v2, v11
	mov.16b	v3, v10
	bl	_objc_msgSend
Ltmp1819:
; %bb.30:                               ;   in Loop: Header=BB49_17 Depth=1
Lloh2035:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.638@PAGE
Lloh2036:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.638@PAGEOFF]
	ldr	d0, [sp, #176]
	fsub	d0, d0, d12
	ldr	d1, [sp, #112]
	fsub	d1, d1, d12
	fadd	d2, d12, d12
Ltmp1821:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	mov.16b	v3, v2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1822:
; %bb.31:                               ;   in Loop: Header=BB49_17 Depth=1
Ltmp1823:
	mov	x27, x0
	bl	_objc_retainAutorelease
Ltmp1824:
; %bb.32:                               ;   in Loop: Header=BB49_17 Depth=1
Ltmp1825:
	mov	x0, x27
	ldr	x1, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1826:
; %bb.33:                               ;   in Loop: Header=BB49_17 Depth=1
Ltmp1827:
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1828:
; %bb.34:                               ;   in Loop: Header=BB49_17 Depth=1
Lloh2037:
	adrp	x8, _gClearColor@PAGE
Lloh2038:
	ldr	x0, [x8, _gClearColor@PAGEOFF]
Ltmp1829:
	mov	x1, x26
	bl	_objc_msgSend
Ltmp1830:
; %bb.35:                               ;   in Loop: Header=BB49_17 Depth=1
Ltmp1831:
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1832:
; %bb.36:                               ;   in Loop: Header=BB49_17 Depth=1
Lloh2039:
	adrp	x8, _gRingColor@PAGE
Lloh2040:
	ldr	x0, [x8, _gRingColor@PAGEOFF]
Ltmp1833:
	mov	x1, x26
	bl	_objc_msgSend
Ltmp1834:
; %bb.37:                               ;   in Loop: Header=BB49_17 Depth=1
Ltmp1835:
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1836:
; %bb.38:                               ;   in Loop: Header=BB49_17 Depth=1
Ltmp1837:
	fmov	d0, #2.00000000
	mov	x0, x25
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1838:
; %bb.39:                               ;   in Loop: Header=BB49_17 Depth=1
Ltmp1839:
	mov	x0, x25
	mov	x1, x20
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1840:
; %bb.40:                               ;   in Loop: Header=BB49_17 Depth=1
Ltmp1842:
	mov	x0, x27
	bl	_objc_release
Ltmp1843:
; %bb.41:                               ;   in Loop: Header=BB49_17 Depth=1
Ltmp1844:
	mov	x0, x25
	bl	_objc_release
Ltmp1845:
; %bb.42:                               ;   in Loop: Header=BB49_17 Depth=1
	add	x22, x22, #1
	add	x23, x23, #24
	cmp	x19, x22
	b.ne	LBB49_17
; %bb.43:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.630@PAGE
	b	LBB49_59
LBB49_44:
Ltmp1886:
	bl	_objc_msgSend
Ltmp1887:
; %bb.45:
Lloh2041:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.622@PAGE
Lloh2042:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.622@PAGEOFF]
Lloh2043:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.626@PAGE
Lloh2044:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.626@PAGEOFF]
Ltmp1888:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1889:
; %bb.46:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	ldr	x19, [x28, _gRingLayers@PAGEOFF]
	mov	x0, x19
	bl	_objc_retain
Lloh2045:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.406@PAGE
Lloh2046:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.406@PAGEOFF]
Ltmp1890:
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1891:
; %bb.47:
	mov	x21, x0
	cbz	x0, LBB49_56
; %bb.48:
	ldr	x8, [sp, #128]
	ldr	x23, [x8]
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.548@PAGE
LBB49_49:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB49_50 Depth 2
	mov	x25, #0                         ; =0x0
	ldr	x22, [x24, _OBJC_SELECTOR_REFERENCES_.548@PAGEOFF]
LBB49_50:                               ;   Parent Loop BB49_49 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	LBB49_52
; %bb.51:                               ;   in Loop: Header=BB49_50 Depth=2
Ltmp1893:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp1894:
LBB49_52:                               ;   in Loop: Header=BB49_50 Depth=2
	ldr	x8, [sp, #120]
	add	x8, x8, x25, lsl #3
	ldr	x0, [x8]
Ltmp1895:
	mov	x1, x22
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1896:
; %bb.53:                               ;   in Loop: Header=BB49_50 Depth=2
	add	x25, x25, #1
	cmp	x21, x25
	b.ne	LBB49_50
; %bb.54:                               ;   in Loop: Header=BB49_49 Depth=1
Ltmp1898:
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1899:
; %bb.55:                               ;   in Loop: Header=BB49_49 Depth=1
	mov	x21, x0
	cbnz	x0, LBB49_49
LBB49_56:
Ltmp1901:
	mov	x0, x19
	bl	_objc_release
Ltmp1902:
; %bb.57:
Lloh2047:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.622@PAGE
Lloh2048:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.622@PAGEOFF]
Lloh2049:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.628@PAGE
Lloh2050:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.628@PAGEOFF]
Ltmp1903:
	bl	_objc_msgSend
Ltmp1904:
	b	LBB49_68
LBB49_58:
	mov	x19, #0                         ; =0x0
LBB49_59:
	ldr	x20, [x9, _OBJC_SELECTOR_REFERENCES_.630@PAGEOFF]
Lloh2051:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.548@PAGE
Lloh2052:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.548@PAGEOFF]
LBB49_60:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp1846:
	mov	x1, x21
	bl	_objc_msgSend
Ltmp1847:
; %bb.61:                               ;   in Loop: Header=BB49_60 Depth=1
	cmp	x19, x0
	b.hs	LBB49_66
; %bb.62:                               ;   in Loop: Header=BB49_60 Depth=1
	ldr	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp1854:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1855:
; %bb.63:                               ;   in Loop: Header=BB49_60 Depth=1
Ltmp1856:
	mov	x23, x0
	mov	x1, x22
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1857:
; %bb.64:                               ;   in Loop: Header=BB49_60 Depth=1
Ltmp1884:
	mov	x0, x23
	bl	_objc_release
Ltmp1885:
; %bb.65:                               ;   in Loop: Header=BB49_60 Depth=1
	add	x19, x19, #1
	b	LBB49_60
LBB49_66:
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.622@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.622@PAGEOFF]
Lloh2053:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.628@PAGE
Lloh2054:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.628@PAGEOFF]
Ltmp1848:
	bl	_objc_msgSend
Ltmp1849:
; %bb.67:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.622@PAGEOFF]
Lloh2055:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.654@PAGE
Lloh2056:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.654@PAGEOFF]
Ltmp1851:
	bl	_objc_msgSend
Ltmp1852:
LBB49_68:
	ldur	x8, [x29, #-144]
Lloh2057:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2058:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2059:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB49_70
; %bb.69:
	add	sp, sp, #1856
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #16]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp], #144            ; 16-byte Folded Reload
	retab
LBB49_70:
	bl	___stack_chk_fail
LBB49_71:
Ltmp1853:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB49_79
	b	LBB49_115
LBB49_72:
Ltmp1850:
	b	LBB49_78
LBB49_73:
Ltmp1892:
	b	LBB49_113
LBB49_74:
Ltmp1798:
	b	LBB49_78
LBB49_75:
Ltmp1905:
	mov	x21, x1
	mov	x20, x0
	b	LBB49_114
LBB49_76:
Ltmp1791:
	mov	x20, x0
	cbnz	w1, LBB49_117
	b	LBB49_125
LBB49_77:
Ltmp1801:
LBB49_78:
	mov	x20, x0
LBB49_79:
	mov	x21, x1
	b	LBB49_85
LBB49_80:
Ltmp1900:
	b	LBB49_113
LBB49_81:
Ltmp1858:
	b	LBB49_84
LBB49_82:
Ltmp1820:
	b	LBB49_84
LBB49_83:
Ltmp1841:
LBB49_84:
	mov	x21, x1
	mov	x20, x0
LBB49_85:
	cmp	w21, #1
	b.ne	LBB49_116
; %bb.86:
	mov	w24, #1                         ; =0x1
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2060:
	adrp	x8, _gRingBroken@PAGE
	strb	w24, [x8, _gRingBroken@PAGEOFF]
Lloh2061:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2062:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2063:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh2064:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1859:
	str	x19, [sp]
Lloh2065:
	adrp	x2, l__unnamed_cfstring_.657@PAGE
Lloh2066:
	add	x2, x2, l__unnamed_cfstring_.657@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1860:
; %bb.87:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
Ltmp1861:
	mov	x0, x8
	bl	_objc_release
Ltmp1862:
; %bb.88:
Ltmp1863:
	str	x19, [sp]
Lloh2067:
	adrp	x0, l__unnamed_cfstring_.660@PAGE
Lloh2068:
	add	x0, x0, l__unnamed_cfstring_.660@PAGEOFF
	bl	_rl_log
Ltmp1864:
; %bb.89:
Lloh2069:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.622@PAGE
Lloh2070:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.622@PAGEOFF]
Lloh2071:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.628@PAGE
Lloh2072:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.628@PAGEOFF]
Ltmp1866:
	bl	_objc_msgSend
Ltmp1867:
LBB49_90:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	ldr	x20, [x28, _gRingLayers@PAGEOFF]
	mov	x0, x20
	bl	_objc_retain
Lloh2073:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.406@PAGE
Lloh2074:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.406@PAGEOFF]
Ltmp1869:
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1870:
; %bb.91:
	mov	x22, x0
	cbz	x0, LBB49_100
; %bb.92:
	ldr	x8, [sp, #128]
	ldr	x25, [x8]
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.548@PAGE
LBB49_93:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB49_94 Depth 2
	mov	x27, #0                         ; =0x0
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_.548@PAGEOFF]
LBB49_94:                               ;   Parent Loop BB49_93 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	LBB49_96
; %bb.95:                               ;   in Loop: Header=BB49_94 Depth=2
Ltmp1872:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp1873:
LBB49_96:                               ;   in Loop: Header=BB49_94 Depth=2
	ldr	x8, [sp, #120]
	add	x8, x8, x27, lsl #3
	ldr	x0, [x8]
Ltmp1874:
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1875:
; %bb.97:                               ;   in Loop: Header=BB49_94 Depth=2
	add	x27, x27, #1
	cmp	x22, x27
	b.ne	LBB49_94
; %bb.98:                               ;   in Loop: Header=BB49_93 Depth=1
Ltmp1877:
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1878:
; %bb.99:                               ;   in Loop: Header=BB49_93 Depth=1
	mov	x22, x0
	cbnz	x0, LBB49_93
LBB49_100:
Ltmp1880:
	mov	x0, x20
	bl	_objc_release
Ltmp1881:
LBB49_101:
Ltmp1882:
	mov	x0, x19
	bl	_objc_release
Ltmp1883:
	b	LBB49_122
LBB49_102:
Ltmp1871:
	b	LBB49_109
LBB49_103:
Ltmp1868:
	mov	x20, x0
	cmp	w1, w24
	b.ne	LBB49_106
; %bb.104:
	mov	x0, x20
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB49_90
LBB49_105:
Ltmp1865:
	mov	x20, x0
LBB49_106:
	mov	x21, x1
	b	LBB49_111
LBB49_107:
Ltmp1879:
	b	LBB49_109
LBB49_108:
Ltmp1876:
LBB49_109:
	mov	x20, x0
	mov	x21, x1
	cmp	w1, w24
	b.ne	LBB49_111
; %bb.110:
	mov	x0, x20
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB49_101
LBB49_111:
	bl	_objc_end_catch
	b	LBB49_116
LBB49_112:
Ltmp1897:
LBB49_113:
	mov	x20, x0
	mov	x21, x1
LBB49_114:
	cmp	w21, #1
	b.ne	LBB49_116
LBB49_115:
	mov	x0, x20
	bl	_objc_begin_catch
	b	LBB49_122
LBB49_116:
	mov	x1, x21
LBB49_117:
	cmp	w1, #1
	b.ne	LBB49_125
; %bb.118:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2075:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh2076:
	adrp	x8, _gRingBroken@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gRingBroken@PAGEOFF]
Lloh2077:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2078:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2079:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh2080:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1906:
	str	x19, [sp]
Lloh2081:
	adrp	x2, l__unnamed_cfstring_.618@PAGE
Lloh2082:
	add	x2, x2, l__unnamed_cfstring_.618@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1907:
; %bb.119:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
Ltmp1908:
	mov	x0, x8
	bl	_objc_release
Ltmp1909:
; %bb.120:
Ltmp1910:
	str	x19, [sp]
Lloh2083:
	adrp	x0, l__unnamed_cfstring_.621@PAGE
Lloh2084:
	add	x0, x0, l__unnamed_cfstring_.621@PAGEOFF
	bl	_rl_log
Ltmp1911:
; %bb.121:
Ltmp1913:
	mov	x0, x19
	bl	_objc_release
Ltmp1914:
LBB49_122:
	bl	_objc_end_catch
	b	LBB49_68
LBB49_123:
Ltmp1912:
	mov	x20, x0
	bl	_objc_end_catch
	b	LBB49_125
LBB49_124:
Ltmp1915:
	mov	x20, x0
LBB49_125:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1979, Lloh1980
	.loh AdrpAdrp	Lloh1978, Lloh1979
	.loh AdrpLdrGotLdr	Lloh1975, Lloh1976, Lloh1977
	.loh AdrpAdd	Lloh1981, Lloh1982
	.loh AdrpLdr	Lloh1983, Lloh1984
	.loh AdrpAdd	Lloh1985, Lloh1986
	.loh AdrpAdd	Lloh1989, Lloh1990
	.loh AdrpAdd	Lloh1987, Lloh1988
	.loh AdrpLdr	Lloh1993, Lloh1994
	.loh AdrpAdrp	Lloh1991, Lloh1993
	.loh AdrpLdr	Lloh1991, Lloh1992
	.loh AdrpLdr	Lloh1997, Lloh1998
	.loh AdrpAdrp	Lloh1995, Lloh1997
	.loh AdrpLdr	Lloh1995, Lloh1996
	.loh AdrpLdr	Lloh2001, Lloh2002
	.loh AdrpAdrp	Lloh1999, Lloh2001
	.loh AdrpLdr	Lloh1999, Lloh2000
	.loh AdrpLdr	Lloh2003, Lloh2004
	.loh AdrpLdr	Lloh2029, Lloh2030
	.loh AdrpLdr	Lloh2027, Lloh2028
	.loh AdrpLdr	Lloh2025, Lloh2026
	.loh AdrpAdrp	Lloh2023, Lloh2025
	.loh AdrpLdr	Lloh2023, Lloh2024
	.loh AdrpAdrp	Lloh2021, Lloh2023
	.loh AdrpLdr	Lloh2021, Lloh2022
	.loh AdrpLdr	Lloh2019, Lloh2020
	.loh AdrpAdrp	Lloh2017, Lloh2019
	.loh AdrpLdr	Lloh2017, Lloh2018
	.loh AdrpLdr	Lloh2015, Lloh2016
	.loh AdrpLdr	Lloh2013, Lloh2014
	.loh AdrpAdrp	Lloh2011, Lloh2013
	.loh AdrpLdr	Lloh2011, Lloh2012
	.loh AdrpAdrp	Lloh2009, Lloh2011
	.loh AdrpLdr	Lloh2009, Lloh2010
	.loh AdrpAdrp	Lloh2007, Lloh2009
	.loh AdrpLdr	Lloh2007, Lloh2008
	.loh AdrpAdd	Lloh2005, Lloh2006
	.loh AdrpLdr	Lloh2031, Lloh2032
	.loh AdrpLdr	Lloh2033, Lloh2034
	.loh AdrpLdr	Lloh2035, Lloh2036
	.loh AdrpLdr	Lloh2037, Lloh2038
	.loh AdrpLdr	Lloh2039, Lloh2040
	.loh AdrpLdr	Lloh2043, Lloh2044
	.loh AdrpAdrp	Lloh2041, Lloh2043
	.loh AdrpLdr	Lloh2041, Lloh2042
	.loh AdrpLdr	Lloh2045, Lloh2046
	.loh AdrpLdr	Lloh2049, Lloh2050
	.loh AdrpAdrp	Lloh2047, Lloh2049
	.loh AdrpLdr	Lloh2047, Lloh2048
	.loh AdrpLdr	Lloh2051, Lloh2052
	.loh AdrpLdr	Lloh2053, Lloh2054
	.loh AdrpLdr	Lloh2055, Lloh2056
	.loh AdrpLdrGotLdr	Lloh2057, Lloh2058, Lloh2059
	.loh AdrpAdd	Lloh2065, Lloh2066
	.loh AdrpLdr	Lloh2063, Lloh2064
	.loh AdrpAdrp	Lloh2061, Lloh2063
	.loh AdrpLdr	Lloh2061, Lloh2062
	.loh AdrpAdrp	Lloh2060, Lloh2061
	.loh AdrpAdd	Lloh2067, Lloh2068
	.loh AdrpLdr	Lloh2071, Lloh2072
	.loh AdrpAdrp	Lloh2069, Lloh2071
	.loh AdrpLdr	Lloh2069, Lloh2070
	.loh AdrpLdr	Lloh2073, Lloh2074
	.loh AdrpAdd	Lloh2081, Lloh2082
	.loh AdrpLdr	Lloh2079, Lloh2080
	.loh AdrpAdrp	Lloh2077, Lloh2079
	.loh AdrpLdr	Lloh2077, Lloh2078
	.loh AdrpAdrp	Lloh2076, Lloh2077
	.loh AdrpAdrp	Lloh2075, Lloh2076
	.loh AdrpAdd	Lloh2083, Lloh2084
Lfunc_end35:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table49:
Lexception35:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase35-Lttbaseref35
Lttbaseref35:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end35-Lcst_begin35
Lcst_begin35:
	.uleb128 Ltmp1785-Lfunc_begin35         ; >> Call Site 1 <<
	.uleb128 Ltmp1790-Ltmp1785              ;   Call between Ltmp1785 and Ltmp1790
	.uleb128 Ltmp1791-Lfunc_begin35         ;     jumps to Ltmp1791
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1792-Lfunc_begin35         ; >> Call Site 2 <<
	.uleb128 Ltmp1793-Ltmp1792              ;   Call between Ltmp1792 and Ltmp1793
	.uleb128 Ltmp1915-Lfunc_begin35         ;     jumps to Ltmp1915
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1794-Lfunc_begin35         ; >> Call Site 3 <<
	.uleb128 Ltmp1797-Ltmp1794              ;   Call between Ltmp1794 and Ltmp1797
	.uleb128 Ltmp1798-Lfunc_begin35         ;     jumps to Ltmp1798
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1799-Lfunc_begin35         ; >> Call Site 4 <<
	.uleb128 Ltmp1800-Ltmp1799              ;   Call between Ltmp1799 and Ltmp1800
	.uleb128 Ltmp1801-Lfunc_begin35         ;     jumps to Ltmp1801
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1802-Lfunc_begin35         ; >> Call Site 5 <<
	.uleb128 Ltmp1811-Ltmp1802              ;   Call between Ltmp1802 and Ltmp1811
	.uleb128 Ltmp1820-Lfunc_begin35         ;     jumps to Ltmp1820
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1812-Lfunc_begin35         ; >> Call Site 6 <<
	.uleb128 Ltmp1813-Ltmp1812              ;   Call between Ltmp1812 and Ltmp1813
	.uleb128 Ltmp1915-Lfunc_begin35         ;     jumps to Ltmp1915
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1814-Lfunc_begin35         ; >> Call Site 7 <<
	.uleb128 Ltmp1819-Ltmp1814              ;   Call between Ltmp1814 and Ltmp1819
	.uleb128 Ltmp1820-Lfunc_begin35         ;     jumps to Ltmp1820
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1821-Lfunc_begin35         ; >> Call Site 8 <<
	.uleb128 Ltmp1822-Ltmp1821              ;   Call between Ltmp1821 and Ltmp1822
	.uleb128 Ltmp1841-Lfunc_begin35         ;     jumps to Ltmp1841
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1823-Lfunc_begin35         ; >> Call Site 9 <<
	.uleb128 Ltmp1824-Ltmp1823              ;   Call between Ltmp1823 and Ltmp1824
	.uleb128 Ltmp1915-Lfunc_begin35         ;     jumps to Ltmp1915
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1825-Lfunc_begin35         ; >> Call Site 10 <<
	.uleb128 Ltmp1840-Ltmp1825              ;   Call between Ltmp1825 and Ltmp1840
	.uleb128 Ltmp1841-Lfunc_begin35         ;     jumps to Ltmp1841
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1842-Lfunc_begin35         ; >> Call Site 11 <<
	.uleb128 Ltmp1845-Ltmp1842              ;   Call between Ltmp1842 and Ltmp1845
	.uleb128 Ltmp1915-Lfunc_begin35         ;     jumps to Ltmp1915
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1886-Lfunc_begin35         ; >> Call Site 12 <<
	.uleb128 Ltmp1889-Ltmp1886              ;   Call between Ltmp1886 and Ltmp1889
	.uleb128 Ltmp1905-Lfunc_begin35         ;     jumps to Ltmp1905
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1889-Lfunc_begin35         ; >> Call Site 13 <<
	.uleb128 Ltmp1890-Ltmp1889              ;   Call between Ltmp1889 and Ltmp1890
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1890-Lfunc_begin35         ; >> Call Site 14 <<
	.uleb128 Ltmp1891-Ltmp1890              ;   Call between Ltmp1890 and Ltmp1891
	.uleb128 Ltmp1892-Lfunc_begin35         ;     jumps to Ltmp1892
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1893-Lfunc_begin35         ; >> Call Site 15 <<
	.uleb128 Ltmp1896-Ltmp1893              ;   Call between Ltmp1893 and Ltmp1896
	.uleb128 Ltmp1897-Lfunc_begin35         ;     jumps to Ltmp1897
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1898-Lfunc_begin35         ; >> Call Site 16 <<
	.uleb128 Ltmp1899-Ltmp1898              ;   Call between Ltmp1898 and Ltmp1899
	.uleb128 Ltmp1900-Lfunc_begin35         ;     jumps to Ltmp1900
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1901-Lfunc_begin35         ; >> Call Site 17 <<
	.uleb128 Ltmp1902-Ltmp1901              ;   Call between Ltmp1901 and Ltmp1902
	.uleb128 Ltmp1915-Lfunc_begin35         ;     jumps to Ltmp1915
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1903-Lfunc_begin35         ; >> Call Site 18 <<
	.uleb128 Ltmp1904-Ltmp1903              ;   Call between Ltmp1903 and Ltmp1904
	.uleb128 Ltmp1905-Lfunc_begin35         ;     jumps to Ltmp1905
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1846-Lfunc_begin35         ; >> Call Site 19 <<
	.uleb128 Ltmp1857-Ltmp1846              ;   Call between Ltmp1846 and Ltmp1857
	.uleb128 Ltmp1858-Lfunc_begin35         ;     jumps to Ltmp1858
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1884-Lfunc_begin35         ; >> Call Site 20 <<
	.uleb128 Ltmp1885-Ltmp1884              ;   Call between Ltmp1884 and Ltmp1885
	.uleb128 Ltmp1915-Lfunc_begin35         ;     jumps to Ltmp1915
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1848-Lfunc_begin35         ; >> Call Site 21 <<
	.uleb128 Ltmp1849-Ltmp1848              ;   Call between Ltmp1848 and Ltmp1849
	.uleb128 Ltmp1850-Lfunc_begin35         ;     jumps to Ltmp1850
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1851-Lfunc_begin35         ; >> Call Site 22 <<
	.uleb128 Ltmp1852-Ltmp1851              ;   Call between Ltmp1851 and Ltmp1852
	.uleb128 Ltmp1853-Lfunc_begin35         ;     jumps to Ltmp1853
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1852-Lfunc_begin35         ; >> Call Site 23 <<
	.uleb128 Ltmp1859-Ltmp1852              ;   Call between Ltmp1852 and Ltmp1859
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1859-Lfunc_begin35         ; >> Call Site 24 <<
	.uleb128 Ltmp1860-Ltmp1859              ;   Call between Ltmp1859 and Ltmp1860
	.uleb128 Ltmp1865-Lfunc_begin35         ;     jumps to Ltmp1865
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1861-Lfunc_begin35         ; >> Call Site 25 <<
	.uleb128 Ltmp1862-Ltmp1861              ;   Call between Ltmp1861 and Ltmp1862
	.uleb128 Ltmp1915-Lfunc_begin35         ;     jumps to Ltmp1915
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1863-Lfunc_begin35         ; >> Call Site 26 <<
	.uleb128 Ltmp1864-Ltmp1863              ;   Call between Ltmp1863 and Ltmp1864
	.uleb128 Ltmp1865-Lfunc_begin35         ;     jumps to Ltmp1865
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1866-Lfunc_begin35         ; >> Call Site 27 <<
	.uleb128 Ltmp1867-Ltmp1866              ;   Call between Ltmp1866 and Ltmp1867
	.uleb128 Ltmp1868-Lfunc_begin35         ;     jumps to Ltmp1868
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1867-Lfunc_begin35         ; >> Call Site 28 <<
	.uleb128 Ltmp1869-Ltmp1867              ;   Call between Ltmp1867 and Ltmp1869
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1869-Lfunc_begin35         ; >> Call Site 29 <<
	.uleb128 Ltmp1870-Ltmp1869              ;   Call between Ltmp1869 and Ltmp1870
	.uleb128 Ltmp1871-Lfunc_begin35         ;     jumps to Ltmp1871
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1872-Lfunc_begin35         ; >> Call Site 30 <<
	.uleb128 Ltmp1875-Ltmp1872              ;   Call between Ltmp1872 and Ltmp1875
	.uleb128 Ltmp1876-Lfunc_begin35         ;     jumps to Ltmp1876
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1877-Lfunc_begin35         ; >> Call Site 31 <<
	.uleb128 Ltmp1878-Ltmp1877              ;   Call between Ltmp1877 and Ltmp1878
	.uleb128 Ltmp1879-Lfunc_begin35         ;     jumps to Ltmp1879
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1880-Lfunc_begin35         ; >> Call Site 32 <<
	.uleb128 Ltmp1883-Ltmp1880              ;   Call between Ltmp1880 and Ltmp1883
	.uleb128 Ltmp1915-Lfunc_begin35         ;     jumps to Ltmp1915
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1883-Lfunc_begin35         ; >> Call Site 33 <<
	.uleb128 Ltmp1906-Ltmp1883              ;   Call between Ltmp1883 and Ltmp1906
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1906-Lfunc_begin35         ; >> Call Site 34 <<
	.uleb128 Ltmp1907-Ltmp1906              ;   Call between Ltmp1906 and Ltmp1907
	.uleb128 Ltmp1912-Lfunc_begin35         ;     jumps to Ltmp1912
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1908-Lfunc_begin35         ; >> Call Site 35 <<
	.uleb128 Ltmp1909-Ltmp1908              ;   Call between Ltmp1908 and Ltmp1909
	.uleb128 Ltmp1915-Lfunc_begin35         ;     jumps to Ltmp1915
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1910-Lfunc_begin35         ; >> Call Site 36 <<
	.uleb128 Ltmp1911-Ltmp1910              ;   Call between Ltmp1910 and Ltmp1911
	.uleb128 Ltmp1912-Lfunc_begin35         ;     jumps to Ltmp1912
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1913-Lfunc_begin35         ; >> Call Site 37 <<
	.uleb128 Ltmp1914-Ltmp1913              ;   Call between Ltmp1913 and Ltmp1914
	.uleb128 Ltmp1915-Lfunc_begin35         ;     jumps to Ltmp1915
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1914-Lfunc_begin35         ; >> Call Site 38 <<
	.uleb128 Lfunc_end35-Ltmp1914           ;   Call between Ltmp1914 and Lfunc_end35
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end35:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1982:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1982
Lttbase35:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[TouchGuardWindow hitTest:withEvent:].cold.1
"-[TouchGuardWindow hitTest:withEvent:].cold.1": ; @"\01-[TouchGuardWindow hitTest:withEvent:].cold.1"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_objc_begin_catch
	bl	_OUTLINED_FUNCTION_0
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1983
	brk	#0xc471
Ltmp1983:
	b	_objc_end_catch
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[TouchGuardWindow pointInside:withEvent:].cold.1
"-[TouchGuardWindow pointInside:withEvent:].cold.1": ; @"\01-[TouchGuardWindow pointInside:withEvent:].cold.1"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_objc_begin_catch
	bl	_OUTLINED_FUNCTION_0
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1984
	brk	#0xc471
Ltmp1984:
	b	_objc_end_catch
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[TouchGuardRootView pointInside:withEvent:].cold.1
"-[TouchGuardRootView pointInside:withEvent:].cold.1": ; @"\01-[TouchGuardRootView pointInside:withEvent:].cold.1"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_objc_begin_catch
	bl	_OUTLINED_FUNCTION_0
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1985
	brk	#0xc471
Ltmp1985:
	b	_objc_end_catch
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[TouchGuardRootView hitTest:withEvent:].cold.1
"-[TouchGuardRootView hitTest:withEvent:].cold.1": ; @"\01-[TouchGuardRootView hitTest:withEvent:].cold.1"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_objc_begin_catch
	bl	_OUTLINED_FUNCTION_0
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1986
	brk	#0xc471
Ltmp1986:
	b	_objc_end_catch
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function OUTLINED_FUNCTION_0
_OUTLINED_FUNCTION_0:                   ; @OUTLINED_FUNCTION_0 Function
	.cfi_startproc
; %bb.0:
	adrp	x8, __MergedGlobals@PAGE
	add	x8, x8, __MergedGlobals@PAGEOFF
	mov	w9, #1                          ; =0x1
	ldaddal	w9, w10, [x8]
	add	x8, x8, #4
	stlr	w9, [x8]
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"TouchGuard"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	10                              ; 0xa

	.section	__DATA,__const
	.globl	_kTouchGuardTweakIdentifier     ; @kTouchGuardTweakIdentifier
	.p2align	3, 0x0
_kTouchGuardTweakIdentifier:
	.quad	l__unnamed_cfstring_

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_:                     ; @OBJC_CLASS_NAME_
	.asciz	"TouchGuardWindow"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_TouchGuardWindow"
__OBJC_METACLASS_RO_$_TouchGuardWindow:
	.long	129                             ; 0x81
	.long	40                              ; 0x28
	.long	40                              ; 0x28
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_METACLASS_$_TouchGuardWindow ; @"OBJC_METACLASS_$_TouchGuardWindow"
	.p2align	3, 0x0
_OBJC_METACLASS_$_TouchGuardWindow:
	.quad	_OBJC_METACLASS_$_NSProxy@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_TouchGuardWindow@AUTH(da,25080,addr)

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_:                  ; @OBJC_METH_VAR_NAME_
	.asciz	"hitTest:withEvent:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_:                  ; @OBJC_METH_VAR_TYPE_
	.asciz	"@40@0:8{CGPoint=dd}16@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1:                ; @OBJC_METH_VAR_NAME_.1
	.asciz	"pointInside:withEvent:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.2:                ; @OBJC_METH_VAR_TYPE_.2
	.asciz	"B40@0:8{CGPoint=dd}16@32"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_TouchGuardWindow"
__OBJC_$_INSTANCE_METHODS_TouchGuardWindow:
	.long	24                              ; 0x18
	.long	2                               ; 0x2
	.quad	l_OBJC_METH_VAR_NAME_
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[TouchGuardWindow hitTest:withEvent:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.1
	.quad	l_OBJC_METH_VAR_TYPE_.2
	.quad	"-[TouchGuardWindow pointInside:withEvent:]"@AUTH(ia,0,addr)

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_TouchGuardWindow"
__OBJC_CLASS_RO_$_TouchGuardWindow:
	.long	128                             ; 0x80
	.long	8                               ; 0x8
	.long	8                               ; 0x8
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_
	.quad	__OBJC_$_INSTANCE_METHODS_TouchGuardWindow@AUTH(da,49936,addr)
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_TouchGuardWindow  ; @"OBJC_CLASS_$_TouchGuardWindow"
	.p2align	3, 0x0
_OBJC_CLASS_$_TouchGuardWindow:
	.quad	_OBJC_METACLASS_$_TouchGuardWindow@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_TouchGuardWindow@AUTH(da,25080,addr)

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_.3:                   ; @OBJC_CLASS_NAME_.3
	.asciz	"TouchGuardRootView"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_TouchGuardRootView"
__OBJC_METACLASS_RO_$_TouchGuardRootView:
	.long	129                             ; 0x81
	.long	40                              ; 0x28
	.long	40                              ; 0x28
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.3
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_METACLASS_$_TouchGuardRootView ; @"OBJC_METACLASS_$_TouchGuardRootView"
	.p2align	3, 0x0
_OBJC_METACLASS_$_TouchGuardRootView:
	.quad	_OBJC_METACLASS_$_NSProxy@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_TouchGuardRootView@AUTH(da,25080,addr)

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.5:                ; @OBJC_METH_VAR_NAME_.5
	.asciz	"touchesBegan:withEvent:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.6:                ; @OBJC_METH_VAR_TYPE_.6
	.asciz	"v32@0:8@16@24"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_TouchGuardRootView"
__OBJC_$_INSTANCE_METHODS_TouchGuardRootView:
	.long	24                              ; 0x18
	.long	3                               ; 0x3
	.quad	l_OBJC_METH_VAR_NAME_.1
	.quad	l_OBJC_METH_VAR_TYPE_.2
	.quad	"-[TouchGuardRootView pointInside:withEvent:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[TouchGuardRootView hitTest:withEvent:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.5
	.quad	l_OBJC_METH_VAR_TYPE_.6
	.quad	"-[TouchGuardRootView touchesBegan:withEvent:]"@AUTH(ia,0,addr)

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_TouchGuardRootView"
__OBJC_CLASS_RO_$_TouchGuardRootView:
	.long	128                             ; 0x80
	.long	8                               ; 0x8
	.long	8                               ; 0x8
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.3
	.quad	__OBJC_$_INSTANCE_METHODS_TouchGuardRootView@AUTH(da,49936,addr)
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_TouchGuardRootView ; @"OBJC_CLASS_$_TouchGuardRootView"
	.p2align	3, 0x0
_OBJC_CLASS_$_TouchGuardRootView:
	.quad	_OBJC_METACLASS_$_TouchGuardRootView@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_TouchGuardRootView@AUTH(da,25080,addr)

	.section	__TEXT,__cstring,cstring_literals
l_.str.8:                               ; @.str.8
	.asciz	"none"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.9
l__unnamed_cfstring_.9:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.8
	.quad	4                               ; 0x4

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @gRotationSource
_gRotationSource:
	.quad	l__unnamed_cfstring_.9

.zerofill __DATA,__bss,_gInstalled,1,0  ; @gInstalled
	.section	__TEXT,__cstring,cstring_literals
l_.str.11:                              ; @.str.11
	.asciz	"TouchGuard tweak is not loaded (enable its switch in Tweaks and Inject)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.12
l__unnamed_cfstring_.12:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.11
	.quad	71                              ; 0x47

	.section	__TEXT,__cstring,cstring_literals
l_.str.14:                              ; @.str.14
	.asciz	"not injected: tap Inject on the Log tab first"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.15
l__unnamed_cfstring_.15:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.14
	.quad	45                              ; 0x2d

.zerofill __DATA,__bss,_gScriptOwned,1,0 ; @gScriptOwned
.zerofill __DATA,__bss,_gScriptOwner,8,3 ; @gScriptOwner
.zerofill __DATA,__bss,_gPrimitiveRecording,1,0 ; @gPrimitiveRecording
.zerofill __DATA,__bss,_gPrefEnabledValid,1,0 ; @gPrefEnabledValid
	.section	__TEXT,__cstring,cstring_literals
l_.str.17:                              ; @.str.17
	.asciz	"TouchGuard tweak is not loaded"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.18
l__unnamed_cfstring_.18:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.17
	.quad	30                              ; 0x1e

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @gLock
_gLock:
	.quad	850045863                       ; 0x32aaaba7
	.space	56

.zerofill __DATA,__bss,_gState,2512,3   ; @gState
.zerofill __DATA,__bss,_gPoints,8,3     ; @gPoints
.zerofill __DATA,__bss,_gPointCount,4,2 ; @gPointCount
	.section	__TEXT,__cstring,cstring_literals
l_.str.20:                              ; @.str.20
	.asciz	"out of memory for the recording buffer"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.21
l__unnamed_cfstring_.21:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.20
	.quad	38                              ; 0x26

.zerofill __DATA,__bss,_gLastError,8,3  ; @gLastError
	.section	__TEXT,__cstring,cstring_literals
l_.str.23:                              ; @.str.23
	.asciz	"TouchGuard is in failsafe (change a setting to reset)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.24
l__unnamed_cfstring_.24:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.23
	.quad	53                              ; 0x35

	.section	__TEXT,__cstring,cstring_literals
l_.str.26:                              ; @.str.26
	.asciz	"window setup failed during recording"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.27
l__unnamed_cfstring_.27:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.26
	.quad	36                              ; 0x24

	.section	__TEXT,__cstring,cstring_literals
l_.str.29:                              ; @.str.29
	.asciz	"window setup failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.30
l__unnamed_cfstring_.30:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.29
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.32:                              ; @.str.32
	.asciz	"[touchguard] recording start: seconds=%.0f natural=%.0fx%.0f rotation=%d windowMode=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.33
l__unnamed_cfstring_.33:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.32
	.quad	86                              ; 0x56

	.section	__TEXT,__cstring,cstring_literals
l_.str.35:                              ; @.str.35
	.asciz	"rotated"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.36
l__unnamed_cfstring_.36:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.35
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.38:                              ; @.str.38
	.asciz	"natural"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.39
l__unnamed_cfstring_.39:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.38
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.41:                              ; @.str.41
	.asciz	"[touchguard] recording auto-stop after %.0f s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.42
l__unnamed_cfstring_.42:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.41
	.quad	45                              ; 0x2d

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_NSString

	.section	__TEXT,__cstring,cstring_literals
l_.str.44:                              ; @.str.44
	.asciz	"auto stop: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.45
l__unnamed_cfstring_.45:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.44
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.46:               ; @OBJC_METH_VAR_NAME_.46
	.asciz	"stringWithFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_.46

	.section	__TEXT,__cstring,cstring_literals
l_.str.47:                              ; @.str.47
	.asciz	"v8@?0"

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_.48:                  ; @OBJC_CLASS_NAME_.48
	.space	1

	.private_extern	"___block_descriptor_44_e5_v8?0l" ; @"__block_descriptor_44_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_44_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_44_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_44_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	44                              ; 0x2c
	.quad	l_.str.47
	.quad	l_OBJC_CLASS_NAME_.48

	.section	__TEXT,__cstring,cstring_literals
l_.str.50:                              ; @.str.50
	.asciz	"start recording: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.51
l__unnamed_cfstring_.51:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.50
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.53:                              ; @.str.53
	.asciz	"%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.54
l__unnamed_cfstring_.54:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.53
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.56:                              ; @.str.56
	.asciz	"ok"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.57
l__unnamed_cfstring_.57:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.56
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.59:                              ; @.str.59
	.asciz	"error"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.60
l__unnamed_cfstring_.60:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.59
	.quad	5                               ; 0x5

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_cfstring_.60
	.quad	l__unnamed_cfstring_.57

	.p2align	3, 0x0                          ; @_unnamed_array_storage.61
__unnamed_array_storage.61:
	.quad	l__unnamed_cfstring_.12
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_
l__unnamed_nsdictionary_:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage
	.quad	__unnamed_array_storage.61

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.62"
_OBJC_CLASSLIST_REFERENCES_$_.62:
	.quad	_OBJC_CLASS_$_NSDate

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.63:               ; @OBJC_METH_VAR_NAME_.63
	.asciz	"date"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.64
_OBJC_SELECTOR_REFERENCES_.64:
	.quad	l_OBJC_METH_VAR_NAME_.63

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.65:               ; @OBJC_METH_VAR_NAME_.65
	.asciz	"timeIntervalSince1970"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.66
_OBJC_SELECTOR_REFERENCES_.66:
	.quad	l_OBJC_METH_VAR_NAME_.65

	.section	__TEXT,__cstring,cstring_literals
l_.str.68:                              ; @.str.68
	.asciz	"circles"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.69
l__unnamed_cfstring_.69:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.68
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.71:                              ; @.str.71
	.asciz	"lastDetect"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.72
l__unnamed_cfstring_.72:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.71
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.74:                              ; @.str.74
	.asciz	"[touchguard] detect #%d count=%d x=%.1f y=%.1f r=%.1f spread=%.1f added=%d%s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.75
l__unnamed_cfstring_.75:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.74
	.quad	76                              ; 0x4c

	.section	__TEXT,__cstring,cstring_literals
l_.str.76:                              ; @.str.76
	.asciz	" (existing circle)"

l_.str.77:                              ; @.str.77
	.space	1

l_.str.79:                              ; @.str.79
	.asciz	"[touchguard] recording stop: points=%d dropped=%d clusters=%d added=%d totalCircles=%d autoAdd=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.80
l__unnamed_cfstring_.80:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.79
	.quad	97                              ; 0x61

	.section	__TEXT,__cstring,cstring_literals
l_.str.82:                              ; @.str.82
	.asciz	"[touchguard] recording stopped without analysis: points=%d dropped=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.83
l__unnamed_cfstring_.83:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.82
	.quad	69                              ; 0x45

	.section	__TEXT,__cstring,cstring_literals
l_.str.85:                              ; @.str.85
	.asciz	"recording"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.86
l__unnamed_cfstring_.86:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.85
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.88:                              ; @.str.88
	.asciz	"wasRecording"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.89
l__unnamed_cfstring_.89:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.88
	.quad	12                              ; 0xc

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.90"
_OBJC_CLASSLIST_REFERENCES_$_.90:
	.quad	_OBJC_CLASS_$_NSNumber

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.91:               ; @OBJC_METH_VAR_NAME_.91
	.asciz	"numberWithBool:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.92
_OBJC_SELECTOR_REFERENCES_.92:
	.quad	l_OBJC_METH_VAR_NAME_.91

	.section	__TEXT,__cstring,cstring_literals
l_.str.94:                              ; @.str.94
	.asciz	"points"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.95
l__unnamed_cfstring_.95:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.94
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.96:               ; @OBJC_METH_VAR_NAME_.96
	.asciz	"numberWithInt:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.97
_OBJC_SELECTOR_REFERENCES_.97:
	.quad	l_OBJC_METH_VAR_NAME_.96

	.section	__TEXT,__cstring,cstring_literals
l_.str.99:                              ; @.str.99
	.asciz	"dropped"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.100
l__unnamed_cfstring_.100:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.99
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.102:                             ; @.str.102
	.asciz	"clusters"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.103
l__unnamed_cfstring_.103:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.102
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.105:                             ; @.str.105
	.asciz	"added"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.106
l__unnamed_cfstring_.106:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.105
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.108:                             ; @.str.108
	.asciz	"totalCircles"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.109
l__unnamed_cfstring_.109:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.108
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.111:                             ; @.str.111
	.asciz	"recordedTotal"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.112
l__unnamed_cfstring_.112:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.111
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.113:              ; @OBJC_METH_VAR_NAME_.113
	.asciz	"numberWithLongLong:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.114
_OBJC_SELECTOR_REFERENCES_.114:
	.quad	l_OBJC_METH_VAR_NAME_.113

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.115"
_OBJC_CLASSLIST_REFERENCES_$_.115:
	.quad	_OBJC_CLASS_$_NSDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.116:              ; @OBJC_METH_VAR_NAME_.116
	.asciz	"dictionaryWithObjects:forKeys:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.117
_OBJC_SELECTOR_REFERENCES_.117:
	.quad	l_OBJC_METH_VAR_NAME_.116

	.section	__TEXT,__cstring,cstring_literals
l_.str.119:                             ; @.str.119
	.asciz	"stop recording: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.120
l__unnamed_cfstring_.120:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.119
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.122:                             ; @.str.122
	.asciz	"[touchguard] apply detection: added=%d totalCircles=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.123
l__unnamed_cfstring_.123:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.122
	.quad	54                              ; 0x36

	.section	__TEXT,__cstring,cstring_literals
l_.str.125:                             ; @.str.125
	.asciz	"apply detection: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.126
l__unnamed_cfstring_.126:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.125
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.128:                             ; @.str.128
	.asciz	"x, y and r must be finite numbers"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.129
l__unnamed_cfstring_.129:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.128
	.quad	33                              ; 0x21

	.section	__TEXT,__cstring,cstring_literals
l_.str.131:                             ; @.str.131
	.asciz	"too many circles (max %d)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.132
l__unnamed_cfstring_.132:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.131
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.134:                             ; @.str.134
	.asciz	"[touchguard] circle added: index=%d x=%.1f y=%.1f r=%.1f total=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.135
l__unnamed_cfstring_.135:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.134
	.quad	65                              ; 0x41

	.section	__TEXT,__cstring,cstring_literals
l_.str.137:                             ; @.str.137
	.asciz	"add circle: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.138
l__unnamed_cfstring_.138:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.137
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.140:                             ; @.str.140
	.asciz	"no circle at index %ld"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.141
l__unnamed_cfstring_.141:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.140
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.143:                             ; @.str.143
	.asciz	"update circle: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.144
l__unnamed_cfstring_.144:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.143
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.146:                             ; @.str.146
	.asciz	"[touchguard] circle removed: index=%ld total=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.147
l__unnamed_cfstring_.147:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.146
	.quad	47                              ; 0x2f

	.section	__TEXT,__cstring,cstring_literals
l_.str.149:                             ; @.str.149
	.asciz	"remove circle: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.150
l__unnamed_cfstring_.150:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.149
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.152:                             ; @.str.152
	.asciz	"[touchguard] circles cleared: removed=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.153
l__unnamed_cfstring_.153:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.152
	.quad	40                              ; 0x28

	.section	__TEXT,__cstring,cstring_literals
l_.str.155:                             ; @.str.155
	.asciz	"clear circles: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.156
l__unnamed_cfstring_.156:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.155
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.158:                             ; @.str.158
	.asciz	"refresh: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.159
l__unnamed_cfstring_.159:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.158
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.161:                             ; @.str.161
	.asciz	"tweak"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.162
l__unnamed_cfstring_.162:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.161
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.164:                             ; @.str.164
	.asciz	"displayName"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.165
l__unnamed_cfstring_.165:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.164
	.quad	11                              ; 0xb

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.167
l_.str.167:
	.short	12479                           ; 0x30bf
	.short	12483                           ; 0x30c3
	.short	12481                           ; 0x30c1
	.short	12496                           ; 0x30d0
	.short	12464                           ; 0x30b0
	.short	36974                           ; 0x906e
	.short	26029                           ; 0x65ad
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.168
l__unnamed_cfstring_.168:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.167
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.170:                             ; @.str.170
	.asciz	"installed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.171
l__unnamed_cfstring_.171:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.170
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.173:                             ; @.str.173
	.asciz	"injected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.174
l__unnamed_cfstring_.174:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.173
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.176:                             ; @.str.176
	.asciz	"enabled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.177
l__unnamed_cfstring_.177:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.176
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.179:                             ; @.str.179
	.asciz	"debugRings"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.180
l__unnamed_cfstring_.180:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.179
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.182:                             ; @.str.182
	.asciz	"autoAdd"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.183
l__unnamed_cfstring_.183:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.182
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.185:                             ; @.str.185
	.asciz	"mode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.186
l__unnamed_cfstring_.186:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.185
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.188:                             ; @.str.188
	.asciz	"off"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.189
l__unnamed_cfstring_.189:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.188
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.191:                             ; @.str.191
	.asciz	"active"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.192
l__unnamed_cfstring_.192:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.191
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.194:                             ; @.str.194
	.asciz	"recordSeconds"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.195
l__unnamed_cfstring_.195:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.194
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.196:                             ; @.str.196
	.asciz	"i"

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_
l__unnamed_nsconstantintegernumber_:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.196
	.quad	45                              ; 0x2d

	.section	__TEXT,__cstring,cstring_literals
l_.str.198:                             ; @.str.198
	.asciz	"clusterRadius"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.199
l__unnamed_cfstring_.199:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.198
	.quad	13                              ; 0xd

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.201
l__unnamed_nsconstantintegernumber_.201:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.196
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.203:                             ; @.str.203
	.asciz	"minCount"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.204
l__unnamed_cfstring_.204:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.203
	.quad	8                               ; 0x8

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.206
l__unnamed_nsconstantintegernumber_.206:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.196
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.208:                             ; @.str.208
	.asciz	"circleRadius"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.209
l__unnamed_cfstring_.209:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.208
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.211:                             ; @.str.211
	.asciz	"recordElapsed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.212
l__unnamed_cfstring_.212:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.211
	.quad	13                              ; 0xd

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.214
l__unnamed_nsconstantintegernumber_.214:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.196
	.quad	0                               ; 0x0

	.section	__TEXT,__cstring,cstring_literals
l_.str.216:                             ; @.str.216
	.asciz	"recordRemaining"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.217
l__unnamed_cfstring_.217:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.216
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.219:                             ; @.str.219
	.asciz	"recordedTouches"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.220
l__unnamed_cfstring_.220:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.219
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.222:                             ; @.str.222
	.asciz	"recordedDropped"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.223
l__unnamed_cfstring_.223:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.222
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.225:                             ; @.str.225
	.asciz	"recordBuffered"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.226
l__unnamed_cfstring_.226:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.225
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.228:                             ; @.str.228
	.asciz	"windowShown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.229
l__unnamed_cfstring_.229:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.228
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.231:                             ; @.str.231
	.asciz	"windowExists"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.232
l__unnamed_cfstring_.232:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.231
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.234:                             ; @.str.234
	.asciz	"windowClass"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.235
l__unnamed_cfstring_.235:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.234
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.237:                             ; @.str.237
	.asciz	"TouchGuardWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.238
l__unnamed_cfstring_.238:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.237
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.240:                             ; @.str.240
	.asciz	"windowLevel"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.241
l__unnamed_cfstring_.241:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.240
	.quad	11                              ; 0xb

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.242:              ; @OBJC_METH_VAR_NAME_.242
	.asciz	"numberWithDouble:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.243
_OBJC_SELECTOR_REFERENCES_.243:
	.quad	l_OBJC_METH_VAR_NAME_.242

	.section	__TEXT,__cstring,cstring_literals
l_.str.245:                             ; @.str.245
	.asciz	"espOverlayLevel"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.246
l__unnamed_cfstring_.246:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.245
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.248:                             ; @.str.248
	.asciz	"windowMode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.249
l__unnamed_cfstring_.249:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.248
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.251:                             ; @.str.251
	.asciz	"rotation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.252
l__unnamed_cfstring_.252:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.251
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.254:                             ; @.str.254
	.asciz	"naturalWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.255
l__unnamed_cfstring_.255:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.254
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.257:                             ; @.str.257
	.asciz	"naturalHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.258
l__unnamed_cfstring_.258:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.257
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.260:                             ; @.str.260
	.asciz	"windowWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.261
l__unnamed_cfstring_.261:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.260
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.263:                             ; @.str.263
	.asciz	"windowHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.264
l__unnamed_cfstring_.264:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.263
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.266:                             ; @.str.266
	.asciz	"geometryKnown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.267
l__unnamed_cfstring_.267:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.266
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.269:                             ; @.str.269
	.asciz	"hitTests"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.270
l__unnamed_cfstring_.270:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.269
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.272:                             ; @.str.272
	.asciz	"hitAbsorb"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.273
l__unnamed_cfstring_.273:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.272
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.275:                             ; @.str.275
	.asciz	"hitPass"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.276
l__unnamed_cfstring_.276:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.275
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.278:                             ; @.str.278
	.asciz	"blockedTouches"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.279
l__unnamed_cfstring_.279:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.278
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.281:                             ; @.str.281
	.asciz	"circleCount"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.282
l__unnamed_cfstring_.282:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.281
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.284:                             ; @.str.284
	.asciz	"detection"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.285
l__unnamed_cfstring_.285:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.284
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.287:                             ; @.str.287
	.asciz	"at"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.288
l__unnamed_cfstring_.288:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.287
	.quad	2                               ; 0x2

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.290
__unnamed_array_storage.290:
	.quad	l__unnamed_cfstring_.106
	.quad	l__unnamed_cfstring_.288
	.quad	l__unnamed_cfstring_.103
	.quad	l__unnamed_cfstring_.95

	.p2align	3, 0x0                          ; @_unnamed_array_storage.291
__unnamed_array_storage.291:
	.quad	l__unnamed_nsconstantintegernumber_.214
	.quad	l__unnamed_nsconstantintegernumber_.214
	.quad	___NSArray0__struct
	.quad	l__unnamed_nsconstantintegernumber_.214

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.292
l__unnamed_nsdictionary_.292:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	4                               ; 0x4
	.quad	__unnamed_array_storage.290
	.quad	__unnamed_array_storage.291

	.section	__TEXT,__cstring,cstring_literals
l_.str.294:                             ; @.str.294
	.asciz	"lastDetectClusters"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.295
l__unnamed_cfstring_.295:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.294
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.297:                             ; @.str.297
	.asciz	"failsafe"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.298
l__unnamed_cfstring_.298:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.297
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.300:                             ; @.str.300
	.asciz	"lastError"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.301
l__unnamed_cfstring_.301:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.300
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.303:                             ; @.str.303
	.asciz	"ringLayers"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.304
l__unnamed_cfstring_.304:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.303
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.306:                             ; @.str.306
	.asciz	"ringBroken"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.307
l__unnamed_cfstring_.307:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.306
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.309:                             ; @.str.309
	.asciz	"timerRunning"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.310
l__unnamed_cfstring_.310:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.309
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.312:                             ; @.str.312
	.asciz	"orientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.313
l__unnamed_cfstring_.313:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.312
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.315:                             ; @.str.315
	.asciz	"source"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.316
l__unnamed_cfstring_.316:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.315
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.318:                             ; @.str.318
	.asciz	"effective"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.319
l__unnamed_cfstring_.319:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.318
	.quad	9                               ; 0x9

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.321
__unnamed_array_storage.321:
	.quad	l__unnamed_cfstring_.319
	.quad	l__unnamed_cfstring_.252
	.quad	l__unnamed_cfstring_.316

	.p2align	3, 0x0                          ; @_unnamed_array_storage.322
__unnamed_array_storage.322:
	.quad	l__unnamed_nsconstantintegernumber_.214
	.quad	l__unnamed_nsconstantintegernumber_.214
	.quad	l__unnamed_cfstring_.9

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.323
l__unnamed_nsdictionary_.323:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	3                               ; 0x3
	.quad	__unnamed_array_storage.321
	.quad	__unnamed_array_storage.322

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.324"
_OBJC_CLASSLIST_REFERENCES_$_.324:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.325:              ; @OBJC_METH_VAR_NAME_.325
	.asciz	"array"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.326
_OBJC_SELECTOR_REFERENCES_.326:
	.quad	l_OBJC_METH_VAR_NAME_.325

	.section	__TEXT,__cstring,cstring_literals
l_.str.328:                             ; @.str.328
	.asciz	"index"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.329
l__unnamed_cfstring_.329:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.328
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.331:                             ; @.str.331
	.asciz	"x"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.332
l__unnamed_cfstring_.332:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.331
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.334:                             ; @.str.334
	.asciz	"y"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.335
l__unnamed_cfstring_.335:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.334
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.337:                             ; @.str.337
	.asciz	"r"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.338
l__unnamed_cfstring_.338:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.337
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.339:              ; @OBJC_METH_VAR_NAME_.339
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.340
_OBJC_SELECTOR_REFERENCES_.340:
	.quad	l_OBJC_METH_VAR_NAME_.339

	.section	__TEXT,__cstring,cstring_literals
l_.str.342:                             ; @.str.342
	.asciz	"rank"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.343
l__unnamed_cfstring_.343:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.342
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.345:                             ; @.str.345
	.asciz	"count"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.346
l__unnamed_cfstring_.346:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.345
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.348:                             ; @.str.348
	.asciz	"spread"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.349
l__unnamed_cfstring_.349:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.348
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.351:                             ; @.str.351
	.asciz	"exists"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.352
l__unnamed_cfstring_.352:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.351
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.354:                             ; @.str.354
	.asciz	"blocking"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.355
l__unnamed_cfstring_.355:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.354
	.quad	8                               ; 0x8

.zerofill __DATA,__bss,_gRingLayers,8,3 ; @gRingLayers
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.356:              ; @OBJC_METH_VAR_NAME_.356
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.357
_OBJC_SELECTOR_REFERENCES_.357:
	.quad	l_OBJC_METH_VAR_NAME_.356

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.358"
_OBJC_CLASSLIST_REFERENCES_$_.358:
	.quad	_OBJC_CLASS_$_NSMutableDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.359:              ; @OBJC_METH_VAR_NAME_.359
	.asciz	"dictionary"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.360
_OBJC_SELECTOR_REFERENCES_.360:
	.quad	l_OBJC_METH_VAR_NAME_.359

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.361:              ; @OBJC_METH_VAR_NAME_.361
	.asciz	"setObject:forKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.362
_OBJC_SELECTOR_REFERENCES_.362:
	.quad	l_OBJC_METH_VAR_NAME_.361

.zerofill __DATA,__bss,_gWindowShown,1,0 ; @gWindowShown
.zerofill __DATA,__bss,_gWin,8,3        ; @gWin
	.section	__TEXT,__cstring,cstring_literals
l_.str.364:                             ; @.str.364
	.space	1

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.365
l__unnamed_cfstring_.365:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.364
	.quad	0                               ; 0x0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.366:              ; @OBJC_METH_VAR_NAME_.366
	.asciz	"numberWithInteger:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.367
_OBJC_SELECTOR_REFERENCES_.367:
	.quad	l_OBJC_METH_VAR_NAME_.366

.zerofill __DATA,__bss,_gRingBroken,1,0 ; @gRingBroken
.zerofill __DATA,__bss,_gTimerStarted,1,0 ; @gTimerStarted
	.section	__TEXT,__cstring,cstring_literals
l_.str.369:                             ; @.str.369
	.asciz	"scriptOwned"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.370
l__unnamed_cfstring_.370:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.369
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.372:                             ; @.str.372
	.asciz	"primitiveRecording"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.373
l__unnamed_cfstring_.373:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.372
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.375:                             ; @.str.375
	.asciz	"[touchguard]"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.376
l__unnamed_cfstring_.376:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.375
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.378:                             ; @.str.378
	.asciz	"tag"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.379
l__unnamed_cfstring_.379:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.378
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.381:                             ; @.str.381
	.asciz	"device"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.382
l__unnamed_cfstring_.382:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.381
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gDetectRawDevice,4,2 ; @gDetectRawDevice
	.section	__TEXT,__cstring,cstring_literals
l_.str.384:                             ; @.str.384
	.asciz	"statusBar"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.385
l__unnamed_cfstring_.385:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.384
	.quad	9                               ; 0x9

.zerofill __DATA,__bss,_gDetectRawUI,4,2 ; @gDetectRawUI
	.section	__TEXT,__cstring,cstring_literals
l_.str.387:                             ; @.str.387
	.asciz	"scene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.388
l__unnamed_cfstring_.388:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.387
	.quad	5                               ; 0x5

.zerofill __DATA,__bss,_gDetectRawScene,4,2 ; @gDetectRawScene
.zerofill __DATA,__bss,_gDetectRawActive,4,2 ; @gDetectRawActive
	.section	__TEXT,__cstring,cstring_literals
l_.str.390:                             ; @.str.390
	.asciz	"fbs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.391
l__unnamed_cfstring_.391:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.390
	.quad	3                               ; 0x3

.zerofill __DATA,__bss,_gDetectRawFBS,4,2 ; @gDetectRawFBS
.zerofill __DATA,__bss,_gDetectedRotation,4,2 ; @gDetectedRotation
	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.393
__unnamed_array_storage.393:
	.quad	l__unnamed_cfstring_.60
	.quad	l__unnamed_cfstring_.57

	.p2align	3, 0x0                          ; @_unnamed_array_storage.394
__unnamed_array_storage.394:
	.quad	l__unnamed_cfstring_.12
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.395
l__unnamed_nsdictionary_.395:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.393
	.quad	__unnamed_array_storage.394

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.397
__unnamed_array_storage.397:
	.quad	l__unnamed_cfstring_.60
	.quad	l__unnamed_cfstring_.57

	.p2align	3, 0x0                          ; @_unnamed_array_storage.398
__unnamed_array_storage.398:
	.quad	l__unnamed_cfstring_.15
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.399
l__unnamed_nsdictionary_.399:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.397
	.quad	__unnamed_array_storage.398

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.400:              ; @OBJC_METH_VAR_NAME_.400
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.401
_OBJC_SELECTOR_REFERENCES_.401:
	.quad	l_OBJC_METH_VAR_NAME_.400

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.402:              ; @OBJC_METH_VAR_NAME_.402
	.asciz	"boolValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.403
_OBJC_SELECTOR_REFERENCES_.403:
	.quad	l_OBJC_METH_VAR_NAME_.402

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.404"
_OBJC_CLASSLIST_REFERENCES_$_.404:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.405:              ; @OBJC_METH_VAR_NAME_.405
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.406
_OBJC_SELECTOR_REFERENCES_.406:
	.quad	l_OBJC_METH_VAR_NAME_.405

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.407:              ; @OBJC_METH_VAR_NAME_.407
	.asciz	"doubleValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.408
_OBJC_SELECTOR_REFERENCES_.408:
	.quad	l_OBJC_METH_VAR_NAME_.407

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.409:              ; @OBJC_METH_VAR_NAME_.409
	.asciz	"copy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.410
_OBJC_SELECTOR_REFERENCES_.410:
	.quad	l_OBJC_METH_VAR_NAME_.409

	.section	__TEXT,__cstring,cstring_literals
l_.str.412:                             ; @.str.412
	.asciz	"script configure: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.413
l__unnamed_cfstring_.413:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.412
	.quad	20                              ; 0x14

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.415
__unnamed_array_storage.415:
	.quad	l__unnamed_cfstring_.60
	.quad	l__unnamed_cfstring_.57

	.p2align	3, 0x0                          ; @_unnamed_array_storage.416
__unnamed_array_storage.416:
	.quad	l__unnamed_cfstring_.18
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.417
l__unnamed_nsdictionary_.417:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.415
	.quad	__unnamed_array_storage.416

	.section	__TEXT,__cstring,cstring_literals
l_.str.419:                             ; @.str.419
	.asciz	"not injected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.420
l__unnamed_cfstring_.420:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.419
	.quad	12                              ; 0xc

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.422
__unnamed_array_storage.422:
	.quad	l__unnamed_cfstring_.60
	.quad	l__unnamed_cfstring_.57

	.p2align	3, 0x0                          ; @_unnamed_array_storage.423
__unnamed_array_storage.423:
	.quad	l__unnamed_cfstring_.420
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.424
l__unnamed_nsdictionary_.424:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.422
	.quad	__unnamed_array_storage.423

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.426
__unnamed_array_storage.426:
	.quad	l__unnamed_cfstring_.60
	.quad	l__unnamed_cfstring_.57

	.p2align	3, 0x0                          ; @_unnamed_array_storage.427
__unnamed_array_storage.427:
	.quad	l__unnamed_cfstring_.21
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.428
l__unnamed_nsdictionary_.428:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.426
	.quad	__unnamed_array_storage.427

	.section	__TEXT,__cstring,cstring_literals
l_.str.430:                             ; @.str.430
	.asciz	"TouchGuard is in failsafe (reconfigure to reset)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.431
l__unnamed_cfstring_.431:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.430
	.quad	48                              ; 0x30

	.section	__TEXT,__cstring,cstring_literals
l_.str.433:                             ; @.str.433
	.asciz	"[touchguard] script capture start: seconds=%.0f owner=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.434
l__unnamed_cfstring_.434:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.433
	.quad	56                              ; 0x38

	.section	__TEXT,__cstring,cstring_literals
l_.str.436:                             ; @.str.436
	.asciz	"[touchguard] script capture auto-stop after %.0f s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.437
l__unnamed_cfstring_.437:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.436
	.quad	50                              ; 0x32

	.section	__TEXT,__cstring,cstring_literals
l_.str.439:                             ; @.str.439
	.asciz	"script auto stop: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.440
l__unnamed_cfstring_.440:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.439
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.442:                             ; @.str.442
	.asciz	"seconds"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.443
l__unnamed_cfstring_.443:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.442
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.445:                             ; @.str.445
	.asciz	"owner"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.446
l__unnamed_cfstring_.446:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.445
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.448:                             ; @.str.448
	.asciz	"script start recording: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.449
l__unnamed_cfstring_.449:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.448
	.quad	26                              ; 0x1a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.451
__unnamed_array_storage.451:
	.quad	l__unnamed_cfstring_.60
	.quad	l__unnamed_cfstring_.57

	.p2align	3, 0x0                          ; @_unnamed_array_storage.452
__unnamed_array_storage.452:
	.quad	l__unnamed_cfstring_.18
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.453
l__unnamed_nsdictionary_.453:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.451
	.quad	__unnamed_array_storage.452

	.section	__TEXT,__cstring,cstring_literals
l_.str.455:                             ; @.str.455
	.asciz	"total"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.456
l__unnamed_cfstring_.456:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.455
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.458:                             ; @.str.458
	.asciz	"script stop recording: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.459
l__unnamed_cfstring_.459:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.458
	.quad	25                              ; 0x19

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.461
__unnamed_array_storage.461:
	.quad	l__unnamed_cfstring_.60
	.quad	l__unnamed_cfstring_.57

	.p2align	3, 0x0                          ; @_unnamed_array_storage.462
__unnamed_array_storage.462:
	.quad	l__unnamed_cfstring_.18
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.463
l__unnamed_nsdictionary_.463:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.461
	.quad	__unnamed_array_storage.462

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.464:              ; @OBJC_METH_VAR_NAME_.464
	.asciz	"arrayWithCapacity:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.465
_OBJC_SELECTOR_REFERENCES_.465:
	.quad	l_OBJC_METH_VAR_NAME_.464

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.466:              ; @OBJC_METH_VAR_NAME_.466
	.asciz	"length"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.467
_OBJC_SELECTOR_REFERENCES_.467:
	.quad	l_OBJC_METH_VAR_NAME_.466

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.468:              ; @OBJC_METH_VAR_NAME_.468
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.469
_OBJC_SELECTOR_REFERENCES_.469:
	.quad	l_OBJC_METH_VAR_NAME_.468

	.section	__TEXT,__cstring,cstring_literals
l_.str.471:                             ; @.str.471
	.asciz	"[touchguard] script primitive released by %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.472
l__unnamed_cfstring_.472:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.471
	.quad	44                              ; 0x2c

	.section	__TEXT,__cstring,cstring_literals
l_.str.474:                             ; @.str.474
	.asciz	"?"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.475
l__unnamed_cfstring_.475:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.474
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.477:                             ; @.str.477
	.asciz	"script release: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.478
l__unnamed_cfstring_.478:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.477
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.480:                             ; @.str.480
	.asciz	"[touchguard] TouchGuard tweak loaded (tweak=TouchGuard prefix=[touchguard] windowLevel=%.0f prefs=pref.TouchGuard.* g_rl_ready=%d)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.481
l__unnamed_cfstring_.481:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.480
	.quad	130                             ; 0x82

	.section	__TEXT,__cstring,cstring_literals
l_.str.482:                             ; @.str.482
	.asciz	"TouchGuard"

	.private_extern	"___block_descriptor_32_e5_v8?0l" ; @"__block_descriptor_32_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_32_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.47
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___touchguard_ctor_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.p2align	3, 0x0                          ; @__block_literal_global.484
___block_literal_global.484:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___touchguard_ctor_block_invoke_2@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.486:                             ; @.str.486
	.asciz	"[touchguard] ready: mode=%d circles=%d enabled=%d recording=%d failsafe=%d windowShown=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.487
l__unnamed_cfstring_.487:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.486
	.quad	89                              ; 0x59

	.section	__TEXT,__cstring,cstring_literals
l_.str.489:                             ; @.str.489
	.asciz	"init: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.490
l__unnamed_cfstring_.490:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.489
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.492:                             ; @.str.492
	.asciz	"[touchguard] initial apply exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.493
l__unnamed_cfstring_.493:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.492
	.quad	40                              ; 0x28

	.section	__TEXT,__cstring,cstring_literals
l_.str.495:                             ; @.str.495
	.asciz	"ctor: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.496
l__unnamed_cfstring_.496:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.495
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.498:                             ; @.str.498
	.asciz	"[touchguard] constructor exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.499
l__unnamed_cfstring_.499:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.498
	.quad	38                              ; 0x26

.zerofill __DATA,__bss,_gRoot,8,3       ; @gRoot
.zerofill __DATA,__bss,_gClearColor,8,3 ; @gClearColor
.zerofill __DATA,__bss,_gRingColor,8,3  ; @gRingColor
.zerofill __DATA,__bss,_gTimer,8,3      ; @gTimer
.zerofill __DATA,__bss,_gRetiredProxies,8,3 ; @gRetiredProxies
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.500"
_OBJC_CLASSLIST_REFERENCES_$_.500:
	.quad	_OBJC_CLASS_$_NSSet

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.501:              ; @OBJC_METH_VAR_NAME_.501
	.asciz	"locationInView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.502
_OBJC_SELECTOR_REFERENCES_.502:
	.quad	l_OBJC_METH_VAR_NAME_.501

.zerofill __DATA,__bss,_gWindowSBpid,8,3 ; @gWindowSBpid
	.section	__TEXT,__cstring,cstring_literals
l_.str.504:                             ; @.str.504
	.asciz	"[touchguard] SpringBoard changed (pid %llu -> %llu): dropping stale window references"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.505
l__unnamed_cfstring_.505:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.504
	.quad	85                              ; 0x55

.zerofill __DATA,__bss,_gOrientNotifStarted,1,0 ; @gOrientNotifStarted
.zerofill __DATA,__bss,_gHaveRotation,1,0 ; @gHaveRotation
.zerofill __DATA,__bss,_gLastOrientPoll,8,3 ; @gLastOrientPoll
.zerofill __DATA,__bss,_gRingUpdatePending,1,0 ; @gRingUpdatePending
.zerofill __DATA,__bss,_gGeomStampValid,1,0 ; @gGeomStampValid
.zerofill __DATA,__bss,_gBounds,32,3    ; @gBounds
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.506:              ; @OBJC_METH_VAR_NAME_.506
	.asciz	"addObjectsFromArray:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.507
_OBJC_SELECTOR_REFERENCES_.507:
	.quad	l_OBJC_METH_VAR_NAME_.506

.zerofill __DATA,__bss,_gAppliedSBpid,8,3 ; @gAppliedSBpid
	.section	__TEXT,__cstring,cstring_literals
l_.str.509:                             ; @.str.509
	.asciz	"[]"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.510
l__unnamed_cfstring_.510:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.509
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.512:                             ; @.str.512
	.asciz	"apply state: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.513
l__unnamed_cfstring_.513:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.512
	.quad	15                              ; 0xf

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.514:              ; @OBJC_METH_VAR_NAME_.514
	.asciz	"dataUsingEncoding:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.515
_OBJC_SELECTOR_REFERENCES_.515:
	.quad	l_OBJC_METH_VAR_NAME_.514

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.516"
_OBJC_CLASSLIST_REFERENCES_$_.516:
	.quad	_OBJC_CLASS_$_NSJSONSerialization

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.517:              ; @OBJC_METH_VAR_NAME_.517
	.asciz	"JSONObjectWithData:options:error:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.518
_OBJC_SELECTOR_REFERENCES_.518:
	.quad	l_OBJC_METH_VAR_NAME_.517

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_
l__unnamed_nsconstantdoublenumber_:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x4038000000000000              ; double 24

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.519:              ; @OBJC_METH_VAR_NAME_.519
	.asciz	"stringValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.520
_OBJC_SELECTOR_REFERENCES_.520:
	.quad	l_OBJC_METH_VAR_NAME_.519

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.521:              ; @OBJC_METH_VAR_NAME_.521
	.asciz	"intValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.522
_OBJC_SELECTOR_REFERENCES_.522:
	.quad	l_OBJC_METH_VAR_NAME_.521

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.523"
_OBJC_CLASSLIST_REFERENCES_$_.523:
	.quad	_OBJC_CLASS_$_TouchGuardWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.524:              ; @OBJC_METH_VAR_NAME_.524
	.asciz	"initWithWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.525
_OBJC_SELECTOR_REFERENCES_.525:
	.quad	l_OBJC_METH_VAR_NAME_.524

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.526"
_OBJC_CLASSLIST_REFERENCES_$_.526:
	.quad	_OBJC_CLASS_$_UIScreen

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.527:              ; @OBJC_METH_VAR_NAME_.527
	.asciz	"mainScreen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.528
_OBJC_SELECTOR_REFERENCES_.528:
	.quad	l_OBJC_METH_VAR_NAME_.527

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.529:              ; @OBJC_METH_VAR_NAME_.529
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.530
_OBJC_SELECTOR_REFERENCES_.530:
	.quad	l_OBJC_METH_VAR_NAME_.529

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.531:              ; @OBJC_METH_VAR_NAME_.531
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.532
_OBJC_SELECTOR_REFERENCES_.532:
	.quad	l_OBJC_METH_VAR_NAME_.531

	.section	__TEXT,__cstring,cstring_literals
l_.str.534:                             ; @.str.534
	.asciz	"TouchGuard window could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.535
l__unnamed_cfstring_.535:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.534
	.quad	38                              ; 0x26

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.536"
_OBJC_CLASSLIST_REFERENCES_$_.536:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.537:              ; @OBJC_METH_VAR_NAME_.537
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.538
_OBJC_SELECTOR_REFERENCES_.538:
	.quad	l_OBJC_METH_VAR_NAME_.537

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.539:              ; @OBJC_METH_VAR_NAME_.539
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.540
_OBJC_SELECTOR_REFERENCES_.540:
	.quad	l_OBJC_METH_VAR_NAME_.539

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.541:              ; @OBJC_METH_VAR_NAME_.541
	.asciz	"setOpaque:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.542
_OBJC_SELECTOR_REFERENCES_.542:
	.quad	l_OBJC_METH_VAR_NAME_.541

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.543:              ; @OBJC_METH_VAR_NAME_.543
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.544
_OBJC_SELECTOR_REFERENCES_.544:
	.quad	l_OBJC_METH_VAR_NAME_.543

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.545:              ; @OBJC_METH_VAR_NAME_.545
	.asciz	"setUserInteractionEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.546
_OBJC_SELECTOR_REFERENCES_.546:
	.quad	l_OBJC_METH_VAR_NAME_.545

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.547:              ; @OBJC_METH_VAR_NAME_.547
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.548
_OBJC_SELECTOR_REFERENCES_.548:
	.quad	l_OBJC_METH_VAR_NAME_.547

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.549"
_OBJC_CLASSLIST_REFERENCES_$_.549:
	.quad	_OBJC_CLASS_$_TouchGuardRootView

	.section	__TEXT,__cstring,cstring_literals
l_.str.551:                             ; @.str.551
	.asciz	"TouchGuard root view could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.552
l__unnamed_cfstring_.552:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.551
	.quad	41                              ; 0x29

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.553:              ; @OBJC_METH_VAR_NAME_.553
	.asciz	"setAutoresizingMask:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.554
_OBJC_SELECTOR_REFERENCES_.554:
	.quad	l_OBJC_METH_VAR_NAME_.553

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.555:              ; @OBJC_METH_VAR_NAME_.555
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.556
_OBJC_SELECTOR_REFERENCES_.556:
	.quad	l_OBJC_METH_VAR_NAME_.555

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.557:              ; @OBJC_METH_VAR_NAME_.557
	.asciz	"colorWithRed:green:blue:alpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.558
_OBJC_SELECTOR_REFERENCES_.558:
	.quad	l_OBJC_METH_VAR_NAME_.557

	.section	__TEXT,__cstring,cstring_literals
l_.str.560:                             ; @.str.560
	.asciz	"[touchguard] window created: class=TouchGuardWindow level=%.0f bounds=%.0fx%.0f geometryChanged=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.561
l__unnamed_cfstring_.561:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.560
	.quad	98                              ; 0x62

	.section	__TEXT,__cstring,cstring_literals
l_.str.563:                             ; @.str.563
	.asciz	"window: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.564
l__unnamed_cfstring_.564:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.563
	.quad	10                              ; 0xa

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.565"
_OBJC_CLASSLIST_REFERENCES_$_.565:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.566:              ; @OBJC_METH_VAR_NAME_.566
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.567
_OBJC_SELECTOR_REFERENCES_.567:
	.quad	l_OBJC_METH_VAR_NAME_.566

	.section	__TEXT,__cstring,cstring_literals
l_.str.569:                             ; @.str.569
	.asciz	"windowSceneManager"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.570
l__unnamed_cfstring_.570:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.569
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.571:              ; @OBJC_METH_VAR_NAME_.571
	.asciz	"performSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.572
_OBJC_SELECTOR_REFERENCES_.572:
	.quad	l_OBJC_METH_VAR_NAME_.571

	.section	__TEXT,__cstring,cstring_literals
l_.str.574:                             ; @.str.574
	.asciz	"activeDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.575
l__unnamed_cfstring_.575:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.574
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.577:                             ; @.str.577
	.asciz	"embeddedDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.578
l__unnamed_cfstring_.578:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.577
	.quad	26                              ; 0x1a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.579
__unnamed_array_storage.579:
	.quad	l__unnamed_cfstring_.575
	.quad	l__unnamed_cfstring_.578

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.579

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.580"
_OBJC_CLASSLIST_REFERENCES_$_.580:
	.quad	_OBJC_CLASS_$_UIWindowScene

	.section	__TEXT,__cstring,cstring_literals
l_.str.582:                             ; @.str.582
	.asciz	"SBWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.583
l__unnamed_cfstring_.583:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.582
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.584:              ; @OBJC_METH_VAR_NAME_.584
	.asciz	"connectedScenes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.585
_OBJC_SELECTOR_REFERENCES_.585:
	.quad	l_OBJC_METH_VAR_NAME_.584

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.586:              ; @OBJC_METH_VAR_NAME_.586
	.asciz	"activationState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.587
_OBJC_SELECTOR_REFERENCES_.587:
	.quad	l_OBJC_METH_VAR_NAME_.586

	.section	__TEXT,__cstring,cstring_literals
l_.str.589:                             ; @.str.589
	.asciz	"[touchguard] FAILSAFE: %@ -> blocking window disabled (pass-through)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.590
l__unnamed_cfstring_.590:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.589
	.quad	68                              ; 0x44

	.section	__TEXT,__cstring,cstring_literals
l_.str.592:                             ; @.str.592
	.asciz	"[touchguard] window shown: level=%.0f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.593
l__unnamed_cfstring_.593:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.592
	.quad	37                              ; 0x25

	.section	__TEXT,__cstring,cstring_literals
l_.str.595:                             ; @.str.595
	.asciz	"[touchguard] window hidden (complete pass-through)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.596
l__unnamed_cfstring_.596:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.595
	.quad	50                              ; 0x32

	.section	__TEXT,__cstring,cstring_literals
l_.str.598:                             ; @.str.598
	.asciz	"window show/hide: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.599
l__unnamed_cfstring_.599:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.598
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.601:                             ; @.str.601
	.asciz	"TouchGuard timer could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.602
l__unnamed_cfstring_.602:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.601
	.quad	37                              ; 0x25

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.604
___block_literal_global.604:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tg_start_timer_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.606:                             ; @.str.606
	.asciz	"[touchguard] script capture deadline reached (auto-stop)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.607
l__unnamed_cfstring_.607:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.606
	.quad	56                              ; 0x38

	.section	__TEXT,__cstring,cstring_literals
l_.str.609:                             ; @.str.609
	.asciz	"[touchguard] recording deadline reached (auto-stop)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.610
l__unnamed_cfstring_.610:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.609
	.quad	51                              ; 0x33

	.section	__TEXT,__cstring,cstring_literals
l_.str.612:                             ; @.str.612
	.asciz	"timer: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.613
l__unnamed_cfstring_.613:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.612
	.quad	9                               ; 0x9

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.615
___block_literal_global.615:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tg_schedule_rings_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.617:                             ; @.str.617
	.asciz	"rings: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.618
l__unnamed_cfstring_.618:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.617
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.620:                             ; @.str.620
	.asciz	"[touchguard] ring update exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.621
l__unnamed_cfstring_.621:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.620
	.quad	38                              ; 0x26

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.622"
_OBJC_CLASSLIST_REFERENCES_$_.622:
	.quad	_OBJC_CLASS_$_CATransaction

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.623:              ; @OBJC_METH_VAR_NAME_.623
	.asciz	"begin"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.624
_OBJC_SELECTOR_REFERENCES_.624:
	.quad	l_OBJC_METH_VAR_NAME_.623

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.625:              ; @OBJC_METH_VAR_NAME_.625
	.asciz	"setDisableActions:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.626
_OBJC_SELECTOR_REFERENCES_.626:
	.quad	l_OBJC_METH_VAR_NAME_.625

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.627:              ; @OBJC_METH_VAR_NAME_.627
	.asciz	"commit"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.628
_OBJC_SELECTOR_REFERENCES_.628:
	.quad	l_OBJC_METH_VAR_NAME_.627

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.629:              ; @OBJC_METH_VAR_NAME_.629
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.630
_OBJC_SELECTOR_REFERENCES_.630:
	.quad	l_OBJC_METH_VAR_NAME_.629

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.631"
_OBJC_CLASSLIST_REFERENCES_$_.631:
	.quad	_OBJC_CLASS_$_CAShapeLayer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.632:              ; @OBJC_METH_VAR_NAME_.632
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.633
_OBJC_SELECTOR_REFERENCES_.633:
	.quad	l_OBJC_METH_VAR_NAME_.632

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.634:              ; @OBJC_METH_VAR_NAME_.634
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.635
_OBJC_SELECTOR_REFERENCES_.635:
	.quad	l_OBJC_METH_VAR_NAME_.634

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.636:              ; @OBJC_METH_VAR_NAME_.636
	.asciz	"addSublayer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.637
_OBJC_SELECTOR_REFERENCES_.637:
	.quad	l_OBJC_METH_VAR_NAME_.636

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.638"
_OBJC_CLASSLIST_REFERENCES_$_.638:
	.quad	_OBJC_CLASS_$_UIBezierPath

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.639:              ; @OBJC_METH_VAR_NAME_.639
	.asciz	"bezierPathWithOvalInRect:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.640
_OBJC_SELECTOR_REFERENCES_.640:
	.quad	l_OBJC_METH_VAR_NAME_.639

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.641:              ; @OBJC_METH_VAR_NAME_.641
	.asciz	"CGPath"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.642
_OBJC_SELECTOR_REFERENCES_.642:
	.quad	l_OBJC_METH_VAR_NAME_.641

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.643:              ; @OBJC_METH_VAR_NAME_.643
	.asciz	"setPath:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.644
_OBJC_SELECTOR_REFERENCES_.644:
	.quad	l_OBJC_METH_VAR_NAME_.643

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.645:              ; @OBJC_METH_VAR_NAME_.645
	.asciz	"CGColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.646
_OBJC_SELECTOR_REFERENCES_.646:
	.quad	l_OBJC_METH_VAR_NAME_.645

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.647:              ; @OBJC_METH_VAR_NAME_.647
	.asciz	"setFillColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.648
_OBJC_SELECTOR_REFERENCES_.648:
	.quad	l_OBJC_METH_VAR_NAME_.647

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.649:              ; @OBJC_METH_VAR_NAME_.649
	.asciz	"setStrokeColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.650
_OBJC_SELECTOR_REFERENCES_.650:
	.quad	l_OBJC_METH_VAR_NAME_.649

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.651:              ; @OBJC_METH_VAR_NAME_.651
	.asciz	"setLineWidth:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.652
_OBJC_SELECTOR_REFERENCES_.652:
	.quad	l_OBJC_METH_VAR_NAME_.651

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.653:              ; @OBJC_METH_VAR_NAME_.653
	.asciz	"flush"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.654
_OBJC_SELECTOR_REFERENCES_.654:
	.quad	l_OBJC_METH_VAR_NAME_.653

	.section	__TEXT,__cstring,cstring_literals
l_.str.656:                             ; @.str.656
	.asciz	"debug rings: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.657
l__unnamed_cfstring_.657:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.656
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.659:                             ; @.str.659
	.asciz	"[touchguard] debug rings disabled after error: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.660
l__unnamed_cfstring_.660:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.659
	.quad	49                              ; 0x31

	.section	__TEXT,__cstring,cstring_literals
l_.str.662:                             ; @.str.662
	.asciz	"hit-test/touch handler failure (failures=%d)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.663
l__unnamed_cfstring_.663:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.662
	.quad	44                              ; 0x2c

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.664:              ; @OBJC_METH_VAR_NAME_.664
	.asciz	"dataWithJSONObject:options:error:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.665
_OBJC_SELECTOR_REFERENCES_.665:
	.quad	l_OBJC_METH_VAR_NAME_.664

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.666:              ; @OBJC_METH_VAR_NAME_.666
	.asciz	"initWithData:encoding:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.667
_OBJC_SELECTOR_REFERENCES_.667:
	.quad	l_OBJC_METH_VAR_NAME_.666

	.section	__DATA,__data
	.p2align	2, 0x0                          ; @gLastLandscapeRotation
_gLastLandscapeRotation:
	.long	90                              ; 0x5a

	.p2align	2, 0x0                          ; @gGeomStampMode
_gGeomStampMode:
	.long	4294967295                      ; 0xffffffff

	.p2align	2, 0x0                          ; @gGeomStampRot
_gGeomStampRot:
	.long	4294967295                      ; 0xffffffff

.zerofill __DATA,__bss,_gGeomStampNatW,8,3 ; @gGeomStampNatW
.zerofill __DATA,__bss,_gGeomStampNatH,8,3 ; @gGeomStampNatH
.zerofill __DATA,__bss,_gGeomStampWinW,8,3 ; @gGeomStampWinW
.zerofill __DATA,__bss,_gGeomStampWinH,8,3 ; @gGeomStampWinH
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.668"
_OBJC_CLASSLIST_REFERENCES_$_.668:
	.quad	_OBJC_CLASS_$_UIDevice

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.669:              ; @OBJC_METH_VAR_NAME_.669
	.asciz	"currentDevice"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.670
_OBJC_SELECTOR_REFERENCES_.670:
	.quad	l_OBJC_METH_VAR_NAME_.669

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.671:              ; @OBJC_METH_VAR_NAME_.671
	.asciz	"beginGeneratingDeviceOrientationNotifications"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.672
_OBJC_SELECTOR_REFERENCES_.672:
	.quad	l_OBJC_METH_VAR_NAME_.671

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.673:              ; @OBJC_METH_VAR_NAME_.673
	.asciz	"orientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.674
_OBJC_SELECTOR_REFERENCES_.674:
	.quad	l_OBJC_METH_VAR_NAME_.673

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.675:              ; @OBJC_METH_VAR_NAME_.675
	.asciz	"statusBarOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.676
_OBJC_SELECTOR_REFERENCES_.676:
	.quad	l_OBJC_METH_VAR_NAME_.675

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.677:              ; @OBJC_METH_VAR_NAME_.677
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.678
_OBJC_SELECTOR_REFERENCES_.678:
	.quad	l_OBJC_METH_VAR_NAME_.677

	.section	__TEXT,__cstring,cstring_literals
l_.str.680:                             ; @.str.680
	.asciz	"FBSOrientationObserver"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.681
l__unnamed_cfstring_.681:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.680
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.682:              ; @OBJC_METH_VAR_NAME_.682
	.asciz	"interfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.683
_OBJC_SELECTOR_REFERENCES_.683:
	.quad	l_OBJC_METH_VAR_NAME_.682

	.section	__TEXT,__cstring,cstring_literals
l_.str.685:                             ; @.str.685
	.asciz	"last"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.686
l__unnamed_cfstring_.686:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.685
	.quad	4                               ; 0x4

.zerofill __DATA,__bss,_gLastPrefEnabled,1,0 ; @gLastPrefEnabled
	.section	__TEXT,__cstring,cstring_literals
l_.str.688:                             ; @.str.688
	.asciz	"[touchguard] failsafe cleared by settings change"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.689
l__unnamed_cfstring_.689:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.688
	.quad	48                              ; 0x30

	.section	__TEXT,__cstring,cstring_literals
l_.str.691:                             ; @.str.691
	.asciz	"prefs handler: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.692
l__unnamed_cfstring_.692:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.691
	.quad	17                              ; 0x11

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_TouchGuardWindow
	.quad	_OBJC_CLASS_$_TouchGuardRootView

	.section	__DATA,__rl_ctors,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_tweak_name
	.quad	_touchguard_ctor
	.section	__TEXT,__literal16,16byte_literals
	.p2align	2, 0x0                          ; @switch.table.tg_refresh_geometry.695
l_switch.table.tg_refresh_geometry.695:
	.long	0                               ; 0x0
	.long	180                             ; 0xb4
	.long	90                              ; 0x5a
	.long	270                             ; 0x10e

.zerofill __DATA,__bss,__MergedGlobals,8,2 ; @_MergedGlobals
	.linker_option "-framework", "UIKit"
	.linker_option "-framework", "FileProvider"
	.linker_option "-framework", "UserNotifications"
	.linker_option "-framework", "Symbols"
	.linker_option "-framework", "CoreText"
	.linker_option "-framework", "CoreImage"
	.linker_option "-framework", "ImageIO"
	.linker_option "-framework", "UIUtilities"
	.linker_option "-framework", "QuartzCore"
	.linker_option "-framework", "CoreVideo"
	.linker_option "-framework", "OpenGLES"
	.linker_option "-framework", "Metal"
	.linker_option "-framework", "IOSurface"
	.linker_option "-framework", "CoreGraphics"
	.linker_option "-framework", "Foundation"
	.linker_option "-framework", "CFNetwork"
	.linker_option "-framework", "Security"
	.linker_option "-framework", "CoreFoundation"
	.section	__DATA,__objc_imageinfo,regular,no_dead_strip
L_OBJC_IMAGE_INFO:
	.long	0
	.long	80

	.section	__TEXT,__cstring,cstring_literals
l_rl_tweak_name:
	.asciz	"TouchGuard"
	.section	__TEXT,__cstring,cstring_literals
l_rl_cn_0:
	.asciz	"TouchGuardWindow"
l_rl_sn_0:
	.asciz	"UIWindow"
l_rl_cn_1:
	.asciz	"TouchGuardRootView"
l_rl_sn_1:
	.asciz	"UIView"
	.section	__DATA,__rl_classes,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_cn_0
	.quad	l_rl_sn_0
	.quad	_OBJC_CLASS_$_TouchGuardWindow
	.quad	l_rl_cn_1
	.quad	l_rl_sn_1
	.quad	_OBJC_CLASS_$_TouchGuardRootView
.subsections_via_symbols
