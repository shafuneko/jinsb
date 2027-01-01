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
	tbz	x16, #62, Ltmp1569
	brk	#0xc471
Ltmp1569:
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
Ltmp1570:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1570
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
Ltmp1571:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1571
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
Ltmp1572:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1572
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
Ltmp1573:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1573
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
	tbz	x16, #62, Ltmp1574
	brk	#0xc471
Ltmp1574:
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
Ltmp1575:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1575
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
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.407@PAGE
Lloh24:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.407@PAGEOFF]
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
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.408@PAGE
Lloh26:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.408@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.410@PAGE
Lloh30:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.410@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.412@PAGE
Lloh36:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.412@PAGEOFF]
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
Ltmp1576:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1576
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
Lloh68:
	adrp	x0, _gLock@PAGE
Lloh69:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp80:
; %bb.12:
Lloh70:
	adrp	x8, _gState@PAGE+8
Lloh71:
	ldr	d0, [x8, _gState@PAGEOFF+8]
	frinta	d0, d0
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
Lloh72:
	adrp	x9, lCPI6_0@PAGE
Lloh73:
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
Lloh74:
	adrp	x8, _gPointCount@PAGE
	str	wzr, [x8, _gPointCount@PAGEOFF]
Lloh75:
	adrp	x8, _gState@PAGE+2380
Lloh76:
	add	x8, x8, _gState@PAGEOFF+2380
	stur	xzr, [x8, #36]
	stur	xzr, [x8, #28]
	mov	w9, #1                          ; =0x1
	strb	w9, [x8]
Ltmp81:
	bl	_CACurrentMediaTime
Ltmp82:
; %bb.15:
Lloh77:
	adrp	x8, _gState@PAGE+2376
Lloh78:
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
Lloh79:
	adrp	x0, _gLock@PAGE
Lloh80:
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
Lloh81:
	adrp	x0, _gLock@PAGE
Lloh82:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp105:
; %bb.25:
Lloh83:
	adrp	x8, _gState@PAGE+2428
Lloh84:
	add	x8, x8, _gState@PAGEOFF+2428
	ldur	d9, [x8, #12]
	ldur	d10, [x8, #20]
	ldp	w21, w20, [x8]
Ltmp106:
Lloh85:
	adrp	x0, _gLock@PAGE
Lloh86:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp107:
; %bb.26:
Lloh87:
	adrp	x8, l__unnamed_cfstring_.39@PAGE
Lloh88:
	add	x8, x8, l__unnamed_cfstring_.39@PAGEOFF
Lloh89:
	adrp	x9, l__unnamed_cfstring_.36@PAGE
Lloh90:
	add	x9, x9, l__unnamed_cfstring_.36@PAGEOFF
	cmp	w21, #1
	csel	x8, x9, x8, eq
Ltmp108:
	stp	x20, x8, [sp, #24]
	stp	d9, d10, [sp, #8]
	str	d8, [sp]
Lloh91:
	adrp	x0, l__unnamed_cfstring_.33@PAGE
Lloh92:
	add	x0, x0, l__unnamed_cfstring_.33@PAGEOFF
	bl	_rl_log
Ltmp109:
; %bb.27:
Lloh93:
	adrp	x8, lCPI6_1@PAGE
Lloh94:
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
Lloh95:
	adrp	x9, lCPI6_2@PAGE
Lloh96:
	ldr	d0, [x9, lCPI6_2@PAGEOFF]
	str	d0, [sp, #56]
	add	x8, x8, #16
Lloh97:
	adrp	x9, "___block_descriptor_44_e5_v8?0l"@PAGE
Lloh98:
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
Lloh99:
	adrp	x8, l__unnamed_cfstring_.12@PAGE
Lloh100:
	add	x8, x8, l__unnamed_cfstring_.12@PAGEOFF
LBB6_31:
	str	x8, [x19]
	b	LBB6_60
LBB6_32:
	cbz	x19, LBB6_59
; %bb.33:
	mov	w0, #0                          ; =0x0
Lloh101:
	adrp	x8, l__unnamed_cfstring_.18@PAGE
Lloh102:
	add	x8, x8, l__unnamed_cfstring_.18@PAGEOFF
	b	LBB6_31
LBB6_34:
	cbz	x19, LBB6_59
; %bb.35:
	mov	w0, #0                          ; =0x0
Lloh103:
	adrp	x8, l__unnamed_cfstring_.21@PAGE
Lloh104:
	add	x8, x8, l__unnamed_cfstring_.21@PAGEOFF
	b	LBB6_31
LBB6_36:
Ltmp85:
Lloh105:
	adrp	x0, _gLock@PAGE
Lloh106:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp86:
; %bb.37:
Lloh107:
	adrp	x8, _gState@PAGE+2376
Lloh108:
	add	x8, x8, _gState@PAGEOFF+2376
	strb	wzr, [x8, #4]
	ldr	w9, [x8, #8]
	add	w9, w9, #1
	str	w9, [x8, #8]
	str	wzr, [x8]
Ltmp87:
Lloh109:
	adrp	x0, _gLock@PAGE
Lloh110:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp88:
; %bb.38:
	cbz	x19, LBB6_59
; %bb.39:
Lloh111:
	adrp	x8, _gLastError@PAGE
Lloh112:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh113:
	adrp	x9, l__unnamed_cfstring_.24@PAGE
Lloh114:
	add	x9, x9, l__unnamed_cfstring_.24@PAGEOFF
	b	LBB6_45
LBB6_40:
Ltmp91:
Lloh115:
	adrp	x0, _gLock@PAGE
Lloh116:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp92:
; %bb.41:
Lloh117:
	adrp	x8, _gState@PAGE+2376
Lloh118:
	add	x8, x8, _gState@PAGEOFF+2376
	strb	wzr, [x8, #4]
	ldr	w9, [x8, #8]
	add	w9, w9, #1
	str	w9, [x8, #8]
	str	wzr, [x8]
Ltmp93:
Lloh119:
	adrp	x0, _gLock@PAGE
Lloh120:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp94:
; %bb.42:
	adrp	x20, _gLastError@PAGE
	ldr	x8, [x20, _gLastError@PAGEOFF]
Lloh121:
	adrp	x9, l__unnamed_cfstring_.27@PAGE
Lloh122:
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
Lloh123:
	adrp	x9, l__unnamed_cfstring_.30@PAGE
Lloh124:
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
Lloh125:
	adrp	x0, _gLock@PAGE
Lloh126:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp116:
; %bb.52:
Lloh127:
	adrp	x8, _gState@PAGE+2376
Lloh128:
	add	x8, x8, _gState@PAGEOFF+2376
	strb	wzr, [x8, #4]
	str	wzr, [x8]
Ltmp117:
Lloh129:
	adrp	x0, _gLock@PAGE
Lloh130:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp118:
; %bb.53:
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh131:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh132:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp119:
	str	x20, [sp]
Lloh133:
	adrp	x2, l__unnamed_cfstring_.51@PAGE
Lloh134:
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
Lloh135:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh136:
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
	.loh AdrpAdd	Lloh68, Lloh69
	.loh AdrpLdr	Lloh72, Lloh73
	.loh AdrpLdr	Lloh70, Lloh71
	.loh AdrpAdd	Lloh75, Lloh76
	.loh AdrpAdrp	Lloh74, Lloh75
	.loh AdrpAdd	Lloh77, Lloh78
	.loh AdrpAdd	Lloh79, Lloh80
	.loh AdrpAdd	Lloh81, Lloh82
	.loh AdrpAdd	Lloh85, Lloh86
	.loh AdrpAdd	Lloh83, Lloh84
	.loh AdrpAdd	Lloh91, Lloh92
	.loh AdrpAdd	Lloh89, Lloh90
	.loh AdrpAdd	Lloh87, Lloh88
	.loh AdrpLdr	Lloh93, Lloh94
	.loh AdrpAdd	Lloh97, Lloh98
	.loh AdrpAdrp	Lloh95, Lloh97
	.loh AdrpLdr	Lloh95, Lloh96
	.loh AdrpAdd	Lloh99, Lloh100
	.loh AdrpAdd	Lloh101, Lloh102
	.loh AdrpAdd	Lloh103, Lloh104
	.loh AdrpAdd	Lloh105, Lloh106
	.loh AdrpAdd	Lloh109, Lloh110
	.loh AdrpAdd	Lloh107, Lloh108
	.loh AdrpAdd	Lloh113, Lloh114
	.loh AdrpLdr	Lloh111, Lloh112
	.loh AdrpAdd	Lloh115, Lloh116
	.loh AdrpAdd	Lloh119, Lloh120
	.loh AdrpAdd	Lloh117, Lloh118
	.loh AdrpAdd	Lloh121, Lloh122
	.loh AdrpAdd	Lloh123, Lloh124
	.loh AdrpAdd	Lloh125, Lloh126
	.loh AdrpAdd	Lloh129, Lloh130
	.loh AdrpAdd	Lloh127, Lloh128
	.loh AdrpAdd	Lloh133, Lloh134
	.loh AdrpLdr	Lloh131, Lloh132
	.loh AdrpAdd	Lloh135, Lloh136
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
	.uleb128 Ltmp77-Ltmp70                  ;   Call between Ltmp70 and Ltmp77
	.uleb128 Ltmp78-Lfunc_begin6            ;     jumps to Ltmp78
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp79-Lfunc_begin6            ; >> Call Site 2 <<
	.uleb128 Ltmp102-Ltmp79                 ;   Call between Ltmp79 and Ltmp102
	.uleb128 Ltmp103-Lfunc_begin6           ;     jumps to Ltmp103
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp104-Lfunc_begin6           ; >> Call Site 3 <<
	.uleb128 Ltmp113-Ltmp104                ;   Call between Ltmp104 and Ltmp113
	.uleb128 Ltmp114-Lfunc_begin6           ;     jumps to Ltmp114
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp113-Lfunc_begin6           ; >> Call Site 4 <<
	.uleb128 Ltmp85-Ltmp113                 ;   Call between Ltmp113 and Ltmp85
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp85-Lfunc_begin6            ; >> Call Site 5 <<
	.uleb128 Ltmp96-Ltmp85                  ;   Call between Ltmp85 and Ltmp96
	.uleb128 Ltmp103-Lfunc_begin6           ;     jumps to Ltmp103
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp96-Lfunc_begin6            ; >> Call Site 6 <<
	.uleb128 Ltmp115-Ltmp96                 ;   Call between Ltmp96 and Ltmp115
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp115-Lfunc_begin6           ; >> Call Site 7 <<
	.uleb128 Ltmp122-Ltmp115                ;   Call between Ltmp115 and Ltmp122
	.uleb128 Ltmp125-Lfunc_begin6           ;     jumps to Ltmp125
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp122-Lfunc_begin6           ; >> Call Site 8 <<
	.uleb128 Ltmp123-Ltmp122                ;   Call between Ltmp122 and Ltmp123
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp123-Lfunc_begin6           ; >> Call Site 9 <<
	.uleb128 Ltmp124-Ltmp123                ;   Call between Ltmp123 and Ltmp124
	.uleb128 Ltmp125-Lfunc_begin6           ;     jumps to Ltmp125
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp124-Lfunc_begin6           ; >> Call Site 10 <<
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
Ltmp1577:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1577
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
Lloh137:
	adrp	x9, _g_inj_sbpid@GOTPAGE
Lloh138:
	ldr	x9, [x9, _g_inj_sbpid@GOTPAGEOFF]
Lloh139:
	ldr	x9, [x9]
	adrp	x19, _gWindowSBpid@PAGE
	ldr	x10, [x19, _gWindowSBpid@PAGEOFF]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	ccmp	x10, #0, #4, ne
	ccmp	x10, x9, #4, ne
	b.eq	LBB7_2
; %bb.1:
	stp	x10, x9, [sp]
Lloh140:
	adrp	x0, l__unnamed_cfstring_.415@PAGE
Lloh141:
	add	x0, x0, l__unnamed_cfstring_.415@PAGEOFF
	bl	_rl_log
	bl	_tg_forget_window
Lloh142:
	adrp	x8, _gOrientNotifStarted@PAGE
	strb	wzr, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh143:
	adrp	x8, _gHaveRotation@PAGE
	strb	wzr, [x8, _gHaveRotation@PAGEOFF]
Lloh144:
	adrp	x8, _gLastOrientPoll@PAGE
	str	xzr, [x8, _gLastOrientPoll@PAGEOFF]
Lloh145:
	adrp	x8, _gDetectedRotation@PAGE
	str	wzr, [x8, _gDetectedRotation@PAGEOFF]
Lloh146:
	adrp	x8, _gRotationSource@PAGE
	ldr	x0, [x8, _gRotationSource@PAGEOFF]
Lloh147:
	adrp	x9, l__unnamed_cfstring_.9@PAGE
Lloh148:
	add	x9, x9, l__unnamed_cfstring_.9@PAGEOFF
	str	x9, [x8, _gRotationSource@PAGEOFF]
	bl	_objc_release
	ldr	x8, [x20, _gWin@PAGEOFF]
LBB7_2:
	cbnz	x8, LBB7_4
; %bb.3:
	str	xzr, [x19, _gWindowSBpid@PAGEOFF]
LBB7_4:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
	.loh AdrpLdrGotLdr	Lloh137, Lloh138, Lloh139
	.loh AdrpAdd	Lloh147, Lloh148
	.loh AdrpAdrp	Lloh145, Lloh146
	.loh AdrpAdrp	Lloh144, Lloh145
	.loh AdrpAdrp	Lloh143, Lloh144
	.loh AdrpAdrp	Lloh142, Lloh143
	.loh AdrpAdd	Lloh140, Lloh141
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
	sub	sp, sp, #2768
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
Lloh149:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh150:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh151:
	ldr	x8, [x8]
	stur	x8, [x29, #-168]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB8_217
; %bb.1:
Lloh152:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh153:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh154:
	ldr	w8, [x8]
Lloh155:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh156:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh157:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB8_6
; %bb.2:
Ltmp422:
Lloh158:
	adrp	x0, _gLock@PAGE
Lloh159:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp423:
; %bb.3:
Lloh160:
	adrp	x8, _gState@PAGE+2376
Lloh161:
	add	x8, x8, _gState@PAGEOFF+2376
	str	wzr, [x8]
	strb	wzr, [x8, #4]
Ltmp424:
Lloh162:
	adrp	x0, _gLock@PAGE
Lloh163:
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
	b	LBB8_217
LBB8_6:
Ltmp126:
	mov	x21, x0
	bl	_tg_check_failures
Ltmp127:
; %bb.7:
Ltmp128:
	bl	_tg_drop_stale_window_if_needed
Ltmp129:
; %bb.8:
Ltmp130:
Lloh164:
	adrp	x0, l__unnamed_cfstring_.177@PAGE
Lloh165:
	add	x0, x0, l__unnamed_cfstring_.177@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_tg_pref_bool
	str	w0, [sp, #192]                  ; 4-byte Folded Spill
Ltmp131:
; %bb.9:
Ltmp133:
Lloh166:
	adrp	x0, l__unnamed_cfstring_.180@PAGE
Lloh167:
	add	x0, x0, l__unnamed_cfstring_.180@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_tg_pref_bool
Ltmp134:
; %bb.10:
Ltmp136:
	mov	x22, x0
Lloh168:
	adrp	x0, l__unnamed_cfstring_.183@PAGE
Lloh169:
	add	x0, x0, l__unnamed_cfstring_.183@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_tg_pref_bool
Ltmp137:
; %bb.11:
Ltmp139:
	mov	x23, x0
Lloh170:
	adrp	x0, l__unnamed_cfstring_.195@PAGE
Lloh171:
	add	x0, x0, l__unnamed_cfstring_.195@PAGEOFF
Lloh172:
	adrp	x8, lCPI8_0@PAGE
Lloh173:
	ldr	d0, [x8, lCPI8_0@PAGEOFF]
	bl	_tg_pref_double
Ltmp140:
; %bb.12:
	frinta	d0, d0
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
Lloh174:
	adrp	x9, lCPI8_1@PAGE
Lloh175:
	ldr	d1, [x9, lCPI8_1@PAGEOFF]
	fcmp	d0, d1
	fcsel	d1, d1, d0, gt
	mov	x19, #9218868437227405311       ; =0x7fefffffffffffff
	cmp	x8, x19
	fmov	d2, #5.00000000
	fccmp	d0, d2, #8, le
	fcsel	d14, d2, d1, mi
Ltmp142:
Lloh176:
	adrp	x0, l__unnamed_cfstring_.199@PAGE
Lloh177:
	add	x0, x0, l__unnamed_cfstring_.199@PAGEOFF
	fmov	d0, #24.00000000
	bl	_tg_pref_double
Ltmp143:
; %bb.13:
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
Lloh178:
	adrp	x0, l__unnamed_cfstring_.204@PAGE
Lloh179:
	add	x0, x0, l__unnamed_cfstring_.204@PAGEOFF
	fmov	d0, #3.00000000
	bl	_tg_pref_double
Ltmp146:
; %bb.14:
	frinta	d0, d0
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
Lloh180:
	adrp	x9, lCPI8_2@PAGE
Lloh181:
	ldr	d1, [x9, lCPI8_2@PAGEOFF]
	fcmp	d0, d1
	fcsel	d1, d1, d0, gt
	cmp	x8, x19
	fccmp	d0, d8, #8, le
	fcsel	d15, d8, d1, mi
Ltmp148:
Lloh182:
	adrp	x0, l__unnamed_cfstring_.209@PAGE
Lloh183:
	add	x0, x0, l__unnamed_cfstring_.209@PAGEOFF
	fmov	d0, #24.00000000
	bl	_tg_pref_double
Ltmp149:
; %bb.15:
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
Lloh184:
	adrp	x9, lCPI8_3@PAGE
Lloh185:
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
; %bb.16:
Ltmp153:
Lloh186:
	adrp	x0, _gLock@PAGE
Lloh187:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp154:
; %bb.17:
Lloh188:
	adrp	x8, _gState@PAGE+2424
Lloh189:
	add	x8, x8, _gState@PAGEOFF+2424
	ldr	w20, [x8]
	ldp	d8, d9, [x8, #16]
Ltmp155:
Lloh190:
	adrp	x0, _gLock@PAGE
Lloh191:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp156:
; %bb.18:
	stp	w23, w22, [sp, #172]            ; 8-byte Folded Spill
	add	x19, sp, #304
	add	x0, sp, #1080
	mov	w1, #1536                       ; =0x600
	bl	_bzero
	add	x0, sp, #440
	mov	w1, #640                        ; =0x280
	bl	_bzero
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x19, #96]
	stp	q0, q0, [x19, #64]
	stp	q0, q0, [sp, #304]
	str	q0, [sp, #336]
	str	q0, [x19, #48]
	str	w21, [sp, #180]                 ; 4-byte Folded Spill
	cbz	w21, LBB8_71
; %bb.19:
Ltmp158:
Lloh192:
	adrp	x0, l__unnamed_cfstring_.69@PAGE
Lloh193:
	add	x0, x0, l__unnamed_cfstring_.69@PAGEOFF
Lloh194:
	adrp	x1, l__unnamed_cfstring_.420@PAGE
Lloh195:
	add	x1, x1, l__unnamed_cfstring_.420@PAGEOFF
	bl	_tg_pref_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp159:
; %bb.20:
	mov	x23, x0
	bl	_objc_retain
Lloh196:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh197:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp160:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp161:
; %bb.21:
Ltmp162:
	mov	x0, x23
	bl	_objc_opt_isKindOfClass
Ltmp163:
; %bb.22:
	tbz	w0, #0, LBB8_72
; %bb.23:
Lloh198:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.429@PAGE
Lloh199:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.429@PAGEOFF]
Ltmp164:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp165:
; %bb.24:
	cbz	x0, LBB8_72
; %bb.25:
Lloh200:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.431@PAGE
Lloh201:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.431@PAGEOFF]
Ltmp166:
	mov	x0, x23
	mov	w2, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]                  ; 8-byte Folded Spill
Ltmp167:
; %bb.26:
	ldr	x2, [sp, #208]                  ; 8-byte Folded Reload
	cbz	x2, LBB8_73
; %bb.27:
Lloh202:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.432@PAGE
Lloh203:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.432@PAGEOFF]
Lloh204:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.434@PAGE
Lloh205:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.434@PAGEOFF]
Ltmp168:
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp169:
; %bb.28:
	mov	x25, x0
LBB8_29:
Lloh206:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.408@PAGE
Lloh207:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.408@PAGEOFF]
Ltmp171:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp172:
; %bb.30:
Ltmp173:
	mov	x0, x25
	bl	_objc_opt_isKindOfClass
Ltmp174:
; %bb.31:
	tbz	w0, #0, LBB8_74
; %bb.32:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #272]
	stp	q0, q0, [sp, #240]
	mov	x0, x25
	bl	_objc_retain
Lloh208:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.410@PAGE
Lloh209:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.410@PAGEOFF]
Ltmp175:
	add	x2, sp, #240
	add	x3, sp, #2616
	mov	x0, x25
	str	x1, [sp, #160]                  ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp176:
; %bb.33:
	mov	x19, x0
	cbz	x0, LBB8_75
; %bb.34:
	str	wzr, [sp, #196]                 ; 4-byte Folded Spill
	cmp	w20, #0
	cset	w8, ne
	fmov	d0, #1.00000000
	fcmp	d8, d0
	cset	w9, gt
	fcmp	d9, d0
	csel	w9, wzr, w9, le
	ldr	x10, [sp, #256]
	ldr	x20, [x10]
	tst	w9, w8
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.436@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.427@PAGE
	movi.2d	v0, #0000000000000000
	fcsel	d8, d8, d0, ne
	fcsel	d9, d9, d0, ne
LBB8_35:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB8_36 Depth 2
	mov	x21, #0                         ; =0x0
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.436@PAGEOFF]
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.427@PAGEOFF]
	str	x8, [sp, #200]                  ; 8-byte Folded Spill
LBB8_36:                                ;   Parent Loop BB8_35 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #256]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	LBB8_38
; %bb.37:                               ;   in Loop: Header=BB8_36 Depth=2
Ltmp177:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp178:
LBB8_38:                                ;   in Loop: Header=BB8_36 Depth=2
	ldr	w8, [sp, #196]                  ; 4-byte Folded Reload
	cmp	w8, #63
	b.gt	LBB8_76
; %bb.39:                               ;   in Loop: Header=BB8_36 Depth=2
	ldr	x8, [sp, #248]
	add	x8, x8, x21, lsl #3
	ldr	x22, [x8]
Lloh210:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh211:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Ltmp179:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp180:
; %bb.40:                               ;   in Loop: Header=BB8_36 Depth=2
Ltmp181:
	mov	x0, x22
	bl	_objc_opt_isKindOfClass
Ltmp182:
; %bb.41:                               ;   in Loop: Header=BB8_36 Depth=2
	tbz	w0, #0, LBB8_68
; %bb.42:                               ;   in Loop: Header=BB8_36 Depth=2
	mov	x0, x22
	bl	_objc_retain
Ltmp183:
	mov	x0, x22
	mov	x1, x28
Lloh212:
	adrp	x2, l__unnamed_cfstring_.332@PAGE
Lloh213:
	add	x2, x2, l__unnamed_cfstring_.332@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp184:
; %bb.43:                               ;   in Loop: Header=BB8_36 Depth=2
Ltmp185:
	mov	x26, x0
	mov	x0, x22
	mov	x1, x28
Lloh214:
	adrp	x2, l__unnamed_cfstring_.335@PAGE
Lloh215:
	add	x2, x2, l__unnamed_cfstring_.335@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp186:
; %bb.44:                               ;   in Loop: Header=BB8_36 Depth=2
Ltmp187:
	mov	x27, x0
	mov	x0, x22
	mov	x1, x28
Lloh216:
	adrp	x2, l__unnamed_cfstring_.338@PAGE
Lloh217:
	add	x2, x2, l__unnamed_cfstring_.338@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp188:
; %bb.45:                               ;   in Loop: Header=BB8_36 Depth=2
	mov	x24, x0
Lloh218:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh219:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp189:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp190:
; %bb.46:                               ;   in Loop: Header=BB8_36 Depth=2
Ltmp191:
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
Ltmp192:
; %bb.47:                               ;   in Loop: Header=BB8_36 Depth=2
	tbz	w0, #0, LBB8_64
; %bb.48:                               ;   in Loop: Header=BB8_36 Depth=2
Lloh220:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh221:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp193:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp194:
; %bb.49:                               ;   in Loop: Header=BB8_36 Depth=2
Ltmp195:
	mov	x0, x27
	bl	_objc_opt_isKindOfClass
Ltmp196:
; %bb.50:                               ;   in Loop: Header=BB8_36 Depth=2
	tbz	w0, #0, LBB8_64
; %bb.51:                               ;   in Loop: Header=BB8_36 Depth=2
Lloh222:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh223:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp197:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp198:
; %bb.52:                               ;   in Loop: Header=BB8_36 Depth=2
Ltmp199:
	mov	x0, x24
	bl	_objc_opt_isKindOfClass
Ltmp200:
; %bb.53:                               ;   in Loop: Header=BB8_36 Depth=2
	tbnz	w0, #0, LBB8_56
; %bb.54:                               ;   in Loop: Header=BB8_36 Depth=2
Ltmp201:
	mov	x0, x24
	bl	_objc_release
Ltmp202:
; %bb.55:                               ;   in Loop: Header=BB8_36 Depth=2
Lloh224:
	adrp	x24, l__unnamed_nsconstantdoublenumber_@PAGE
Lloh225:
	add	x24, x24, l__unnamed_nsconstantdoublenumber_@PAGEOFF
LBB8_56:                                ;   in Loop: Header=BB8_36 Depth=2
Ltmp203:
	mov	x0, x26
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp204:
; %bb.57:                               ;   in Loop: Header=BB8_36 Depth=2
Ltmp205:
	mov.16b	v10, v0
	mov	x0, x27
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp206:
; %bb.58:                               ;   in Loop: Header=BB8_36 Depth=2
Ltmp207:
	mov.16b	v11, v0
	mov	x0, x24
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp208:
; %bb.59:                               ;   in Loop: Header=BB8_36 Depth=2
Ltmp209:
	mov.16b	v12, v0
	mov.16b	v0, v10
	mov.16b	v1, v11
	bl	_tg_point_valid
Ltmp210:
; %bb.60:                               ;   in Loop: Header=BB8_36 Depth=2
	fmov	x8, d12
	and	x8, x8, #0x7fffffffffffffff
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x8, x9
	cset	w8, gt
	cbz	w0, LBB8_64
; %bb.61:                               ;   in Loop: Header=BB8_36 Depth=2
	tbnz	w8, #0, LBB8_64
; %bb.62:                               ;   in Loop: Header=BB8_36 Depth=2
	stp	d10, d11, [sp, #216]
	str	d12, [sp, #232]
Ltmp211:
	add	x0, sp, #216
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_validate_circle
Ltmp212:
; %bb.63:                               ;   in Loop: Header=BB8_36 Depth=2
	ldr	w9, [sp, #196]                  ; 4-byte Folded Reload
	mov	w8, #24                         ; =0x18
	add	x10, sp, #1080
	smaddl	x8, w9, w8, x10
	add	w9, w9, #1
	ldur	q0, [sp, #216]
	str	q0, [x8]
	ldr	x10, [sp, #232]
	str	x10, [x8, #16]
	str	w9, [sp, #196]                  ; 4-byte Folded Spill
LBB8_64:                                ;   in Loop: Header=BB8_36 Depth=2
Ltmp214:
	mov	x0, x24
	bl	_objc_release
Ltmp215:
; %bb.65:                               ;   in Loop: Header=BB8_36 Depth=2
Ltmp216:
	mov	x0, x27
	bl	_objc_release
Ltmp217:
; %bb.66:                               ;   in Loop: Header=BB8_36 Depth=2
Ltmp218:
	mov	x0, x26
	bl	_objc_release
Ltmp219:
; %bb.67:                               ;   in Loop: Header=BB8_36 Depth=2
Ltmp220:
	mov	x0, x22
	bl	_objc_release
Ltmp221:
LBB8_68:                                ;   in Loop: Header=BB8_36 Depth=2
	add	x21, x21, #1
	cmp	x19, x21
	b.ne	LBB8_36
; %bb.69:                               ;   in Loop: Header=BB8_35 Depth=1
Ltmp222:
	add	x2, sp, #240
	add	x3, sp, #2616
	mov	x0, x25
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp223:
; %bb.70:                               ;   in Loop: Header=BB8_35 Depth=1
	mov	x19, x0
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.436@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.427@PAGE
	cbnz	x0, LBB8_35
	b	LBB8_76
LBB8_71:
	mov	w26, #0                         ; =0x0
	mov	w19, #0                         ; =0x0
	str	wzr, [sp, #196]                 ; 4-byte Folded Spill
	movi.2d	v8, #0000000000000000
	b	LBB8_201
LBB8_72:
	str	wzr, [sp, #196]                 ; 4-byte Folded Spill
	b	LBB8_79
LBB8_73:
	str	wzr, [sp, #196]                 ; 4-byte Folded Spill
	b	LBB8_78
LBB8_74:
	str	wzr, [sp, #196]                 ; 4-byte Folded Spill
	b	LBB8_77
LBB8_75:
	str	wzr, [sp, #196]                 ; 4-byte Folded Spill
LBB8_76:
Ltmp225:
	mov	x0, x25
	bl	_objc_release
Ltmp226:
LBB8_77:
Ltmp227:
	mov	x0, x25
	bl	_objc_release
Ltmp228:
LBB8_78:
Ltmp229:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp230:
LBB8_79:
Ltmp231:
	mov	x0, x23
	bl	_objc_release
Ltmp232:
; %bb.80:
Ltmp233:
	mov	x0, x23
	bl	_objc_release
Ltmp234:
; %bb.81:
Ltmp235:
Lloh226:
	adrp	x0, l__unnamed_cfstring_.72@PAGE
Lloh227:
	add	x0, x0, l__unnamed_cfstring_.72@PAGEOFF
Lloh228:
	adrp	x1, l__unnamed_cfstring_.365@PAGE
Lloh229:
	add	x1, x1, l__unnamed_cfstring_.365@PAGEOFF
	bl	_tg_pref_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]                  ; 8-byte Folded Spill
Ltmp236:
; %bb.82:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_retain
Lloh230:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh231:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp237:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp238:
; %bb.83:
Ltmp239:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp240:
; %bb.84:
	movi.2d	v8, #0000000000000000
	tbz	w0, #0, LBB8_98
; %bb.85:
Lloh232:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.429@PAGE
Lloh233:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.429@PAGEOFF]
Ltmp241:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp242:
; %bb.86:
	cbz	x0, LBB8_98
; %bb.87:
Lloh234:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.431@PAGE
Lloh235:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.431@PAGEOFF]
Ltmp243:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	mov	w2, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]                  ; 8-byte Folded Spill
Ltmp244:
; %bb.88:
	ldr	x2, [sp, #128]                  ; 8-byte Folded Reload
	cbz	x2, LBB8_99
; %bb.89:
Lloh236:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.432@PAGE
Lloh237:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.432@PAGEOFF]
Lloh238:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.434@PAGE
Lloh239:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.434@PAGEOFF]
Ltmp245:
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]                  ; 8-byte Folded Spill
Ltmp246:
LBB8_90:
Lloh240:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh241:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Ltmp248:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp249:
; %bb.91:
Ltmp250:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp251:
; %bb.92:
	tbz	w0, #0, LBB8_100
; %bb.93:
	ldr	x19, [sp, #136]                 ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
Lloh242:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.436@PAGE
Lloh243:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.436@PAGEOFF]
Ltmp252:
Lloh244:
	adrp	x2, l__unnamed_cfstring_.103@PAGE
Lloh245:
	add	x2, x2, l__unnamed_cfstring_.103@PAGEOFF
	mov	x0, x19
	str	x1, [sp, #200]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp253:
; %bb.94:
	mov	x19, x0
Lloh246:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.408@PAGE
Lloh247:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.408@PAGEOFF]
Ltmp254:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp255:
; %bb.95:
Ltmp256:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp257:
; %bb.96:
	tbz	w0, #0, LBB8_101
; %bb.97:
Ltmp258:
Lloh248:
	adrp	x2, l__unnamed_cfstring_.103@PAGE
Lloh249:
	add	x2, x2, l__unnamed_cfstring_.103@PAGEOFF
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
Ltmp259:
	b	LBB8_102
LBB8_98:
	mov	w26, #0                         ; =0x0
	mov	w21, #0                         ; =0x0
	mov	w19, #0                         ; =0x0
	b	LBB8_199
LBB8_99:
	mov	w26, #0                         ; =0x0
	mov	w21, #0                         ; =0x0
	mov	w19, #0                         ; =0x0
	b	LBB8_198
LBB8_100:
	mov	w26, #0                         ; =0x0
	mov	w21, #0                         ; =0x0
	mov	w19, #0                         ; =0x0
	movi.2d	v8, #0000000000000000
	b	LBB8_197
LBB8_101:
	str	xzr, [sp, #144]                 ; 8-byte Folded Spill
LBB8_102:
Ltmp260:
	mov	x0, x19
	bl	_objc_release
Ltmp261:
; %bb.103:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #272]
	stp	q0, q0, [sp, #240]
	ldr	x19, [sp, #144]                 ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
Lloh250:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.410@PAGE
Lloh251:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.410@PAGEOFF]
Ltmp262:
	add	x2, sp, #240
	add	x3, sp, #2616
	mov	x0, x19
	str	x1, [sp, #8]                    ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp263:
; %bb.104:
	mov	w26, #0                         ; =0x0
	cbz	x0, LBB8_168
; %bb.105:
	ldr	x8, [sp, #256]
	ldr	x8, [x8]
	str	x8, [sp, #160]                  ; 8-byte Folded Spill
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.425@PAGE
	movi.2d	v0, #0xffffffffffffffff
	fneg.2d	v1, v0
	mov	x8, #9218868437227405312        ; =0x7ff0000000000000
	dup.2d	v0, x8
	stp	q0, q1, [sp, #32]               ; 32-byte Folded Spill
Lloh252:
	adrp	x8, lCPI8_4@PAGE
Lloh253:
	ldr	q0, [x8, lCPI8_4@PAGEOFF]
	str	q0, [sp, #16]                   ; 16-byte Folded Spill
LBB8_106:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB8_107 Depth 2
	str	x0, [sp, #152]                  ; 8-byte Folded Spill
	mov	x20, #0                         ; =0x0
Lloh254:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.427@PAGE
Lloh255:
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.427@PAGEOFF]
Lloh256:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.440@PAGE
Lloh257:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.440@PAGEOFF]
	str	x8, [sp, #72]                   ; 8-byte Folded Spill
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.425@PAGEOFF]
	stp	x8, x10, [sp, #112]             ; 16-byte Folded Spill
LBB8_107:                               ;   Parent Loop BB8_106 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #256]
	ldr	x8, [x8]
	ldr	x9, [sp, #160]                  ; 8-byte Folded Reload
	cmp	x8, x9
	b.eq	LBB8_109
; %bb.108:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp264:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp265:
LBB8_109:                               ;   in Loop: Header=BB8_107 Depth=2
	cmp	w26, #15
	b.gt	LBB8_168
; %bb.110:                              ;   in Loop: Header=BB8_107 Depth=2
	ldr	x8, [sp, #248]
	add	x8, x8, x20, lsl #3
	ldr	x25, [x8]
Lloh258:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh259:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Ltmp266:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp267:
; %bb.111:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp268:
	mov	x0, x25
	bl	_objc_opt_isKindOfClass
Ltmp269:
; %bb.112:                              ;   in Loop: Header=BB8_107 Depth=2
	tbz	w0, #0, LBB8_165
; %bb.113:                              ;   in Loop: Header=BB8_107 Depth=2
	mov	x0, x25
	bl	_objc_retain
Ltmp270:
	mov	x0, x25
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
Lloh260:
	adrp	x2, l__unnamed_cfstring_.332@PAGE
Lloh261:
	add	x2, x2, l__unnamed_cfstring_.332@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp271:
; %bb.114:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp272:
	mov	x24, x0
	mov	x0, x25
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
Lloh262:
	adrp	x2, l__unnamed_cfstring_.335@PAGE
Lloh263:
	add	x2, x2, l__unnamed_cfstring_.335@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp273:
; %bb.115:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp274:
	mov	x27, x0
	mov	x0, x25
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
Lloh264:
	adrp	x2, l__unnamed_cfstring_.338@PAGE
Lloh265:
	add	x2, x2, l__unnamed_cfstring_.338@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp275:
; %bb.116:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp276:
	mov	x21, x0
	mov	x0, x25
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
Lloh266:
	adrp	x2, l__unnamed_cfstring_.346@PAGE
Lloh267:
	add	x2, x2, l__unnamed_cfstring_.346@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp277:
; %bb.117:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp278:
	mov	x22, x0
	mov	x0, x25
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
Lloh268:
	adrp	x2, l__unnamed_cfstring_.349@PAGE
Lloh269:
	add	x2, x2, l__unnamed_cfstring_.349@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp279:
; %bb.118:                              ;   in Loop: Header=BB8_107 Depth=2
	mov	x19, x0
Lloh270:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh271:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp280:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp281:
; %bb.119:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp282:
	mov	x0, x24
	bl	_objc_opt_isKindOfClass
Ltmp283:
; %bb.120:                              ;   in Loop: Header=BB8_107 Depth=2
	tbz	w0, #0, LBB8_159
; %bb.121:                              ;   in Loop: Header=BB8_107 Depth=2
Lloh272:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh273:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp284:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp285:
; %bb.122:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp286:
	mov	x0, x27
	bl	_objc_opt_isKindOfClass
Ltmp287:
; %bb.123:                              ;   in Loop: Header=BB8_107 Depth=2
	tbz	w0, #0, LBB8_159
; %bb.124:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp288:
	mov	x0, x24
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp289:
; %bb.125:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp290:
	mov.16b	v8, v0
	mov	x0, x27
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp291:
; %bb.126:                              ;   in Loop: Header=BB8_107 Depth=2
	mov.16b	v9, v0
Lloh274:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh275:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp292:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp293:
; %bb.127:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp294:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp295:
; %bb.128:                              ;   in Loop: Header=BB8_107 Depth=2
	fmov	d0, #24.00000000
	str	q0, [sp, #96]                   ; 16-byte Folded Spill
	tbz	w0, #0, LBB8_130
; %bb.129:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp296:
	mov	x0, x21
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
                                        ; kill: def $d0 killed $d0 def $q0
	str	q0, [sp, #96]                   ; 16-byte Folded Spill
Ltmp297:
LBB8_130:                               ;   in Loop: Header=BB8_107 Depth=2
Lloh276:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh277:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp298:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp299:
; %bb.131:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp300:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp301:
; %bb.132:                              ;   in Loop: Header=BB8_107 Depth=2
	movi.2d	v0, #0000000000000000
	str	q0, [sp, #80]                   ; 16-byte Folded Spill
	tbz	w0, #0, LBB8_134
; %bb.133:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp302:
	mov	x0, x19
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
                                        ; kill: def $d0 killed $d0 def $q0
	str	q0, [sp, #80]                   ; 16-byte Folded Spill
Ltmp303:
LBB8_134:                               ;   in Loop: Header=BB8_107 Depth=2
Lloh278:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh279:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp304:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp305:
; %bb.135:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp306:
	mov	x0, x22
	bl	_objc_opt_isKindOfClass
Ltmp307:
; %bb.136:                              ;   in Loop: Header=BB8_107 Depth=2
	tbz	w0, #0, LBB8_139
; %bb.137:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp308:
	mov	x0, x22
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp309:
; %bb.138:                              ;   in Loop: Header=BB8_107 Depth=2
	mov	x28, x0
	b	LBB8_140
LBB8_139:                               ;   in Loop: Header=BB8_107 Depth=2
	mov	w28, #0                         ; =0x0
LBB8_140:                               ;   in Loop: Header=BB8_107 Depth=2
Ltmp310:
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_point_valid
Ltmp311:
; %bb.141:                              ;   in Loop: Header=BB8_107 Depth=2
	cbz	w0, LBB8_159
; %bb.142:                              ;   in Loop: Header=BB8_107 Depth=2
	mov	w8, #40                         ; =0x28
	add	x9, sp, #440
	smaddl	x8, w26, w8, x9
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
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
Lloh280:
	adrp	x2, l__unnamed_cfstring_.106@PAGE
Lloh281:
	add	x2, x2, l__unnamed_cfstring_.106@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp313:
; %bb.143:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp314:
	mov	x28, x0
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_opt_respondsToSelector
Ltmp315:
; %bb.144:                              ;   in Loop: Header=BB8_107 Depth=2
	sxtw	x9, w26
	str	x9, [sp, #96]                   ; 8-byte Folded Spill
	tbz	w0, #0, LBB8_148
; %bb.145:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp316:
	mov	x0, x25
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
Lloh282:
	adrp	x2, l__unnamed_cfstring_.106@PAGE
Lloh283:
	add	x2, x2, l__unnamed_cfstring_.106@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp317:
; %bb.146:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp318:
	mov	x23, x0
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp319:
; %bb.147:                              ;   in Loop: Header=BB8_107 Depth=2
	add	x8, sp, #368
	ldr	x9, [sp, #96]                   ; 8-byte Folded Reload
	add	x8, x8, x9, lsl #2
	str	w0, [x8]
Ltmp320:
	mov	x0, x23
	bl	_objc_release
Ltmp321:
	b	LBB8_149
LBB8_148:                               ;   in Loop: Header=BB8_107 Depth=2
	add	x8, sp, #368
	add	x8, x8, x9, lsl #2
	str	wzr, [x8]
LBB8_149:                               ;   in Loop: Header=BB8_107 Depth=2
Ltmp322:
	mov	x0, x28
	bl	_objc_release
Ltmp323:
; %bb.150:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp324:
	mov	x0, x25
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
Lloh284:
	adrp	x2, l__unnamed_cfstring_.352@PAGE
Lloh285:
	add	x2, x2, l__unnamed_cfstring_.352@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp325:
; %bb.151:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp326:
	mov	x28, x0
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_opt_respondsToSelector
Ltmp327:
; %bb.152:                              ;   in Loop: Header=BB8_107 Depth=2
	tbz	w0, #0, LBB8_156
; %bb.153:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp328:
	mov	x0, x25
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
Lloh286:
	adrp	x2, l__unnamed_cfstring_.352@PAGE
Lloh287:
	add	x2, x2, l__unnamed_cfstring_.352@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp329:
; %bb.154:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp330:
	mov	x23, x0
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp331:
; %bb.155:                              ;   in Loop: Header=BB8_107 Depth=2
	add	x8, sp, #304
	ldr	x9, [sp, #96]                   ; 8-byte Folded Reload
	add	x8, x8, x9, lsl #2
	str	w0, [x8]
Ltmp333:
	mov	x0, x23
	bl	_objc_release
Ltmp334:
	b	LBB8_157
LBB8_156:                               ;   in Loop: Header=BB8_107 Depth=2
	add	x8, sp, #304
	ldr	x9, [sp, #96]                   ; 8-byte Folded Reload
	add	x8, x8, x9, lsl #2
	str	wzr, [x8]
LBB8_157:                               ;   in Loop: Header=BB8_107 Depth=2
Ltmp335:
	mov	x0, x28
	bl	_objc_release
Ltmp336:
; %bb.158:                              ;   in Loop: Header=BB8_107 Depth=2
	add	w26, w26, #1
LBB8_159:                               ;   in Loop: Header=BB8_107 Depth=2
Ltmp337:
	mov	x0, x19
	bl	_objc_release
Ltmp338:
; %bb.160:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp339:
	mov	x0, x22
	bl	_objc_release
Ltmp340:
; %bb.161:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp341:
	mov	x0, x21
	bl	_objc_release
Ltmp342:
; %bb.162:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp343:
	mov	x0, x27
	bl	_objc_release
Ltmp344:
; %bb.163:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp345:
	mov	x0, x24
	bl	_objc_release
Ltmp346:
; %bb.164:                              ;   in Loop: Header=BB8_107 Depth=2
Ltmp347:
	mov	x0, x25
	bl	_objc_release
Ltmp348:
LBB8_165:                               ;   in Loop: Header=BB8_107 Depth=2
	add	x20, x20, #1
	ldr	x8, [sp, #152]                  ; 8-byte Folded Reload
	cmp	x8, x20
	b.ne	LBB8_107
; %bb.166:                              ;   in Loop: Header=BB8_106 Depth=1
Ltmp349:
	add	x2, sp, #240
	add	x3, sp, #2616
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp350:
; %bb.167:                              ;   in Loop: Header=BB8_106 Depth=1
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.425@PAGE
	cbnz	x0, LBB8_106
LBB8_168:
Ltmp352:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp353:
; %bb.169:
Ltmp354:
Lloh288:
	adrp	x2, l__unnamed_cfstring_.288@PAGE
Lloh289:
	add	x2, x2, l__unnamed_cfstring_.288@PAGEOFF
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp355:
; %bb.170:
	mov	x19, x0
Lloh290:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh291:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp356:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp357:
; %bb.171:
Ltmp358:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp359:
; %bb.172:
	movi.2d	v8, #0000000000000000
	tbz	w0, #0, LBB8_176
; %bb.173:
Ltmp360:
Lloh292:
	adrp	x2, l__unnamed_cfstring_.288@PAGE
Lloh293:
	add	x2, x2, l__unnamed_cfstring_.288@PAGEOFF
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp361:
; %bb.174:
	mov	x21, x0
Lloh294:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.427@PAGE
Lloh295:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.427@PAGEOFF]
Ltmp362:
	bl	_objc_msgSend
Ltmp363:
; %bb.175:
Ltmp364:
	mov.16b	v8, v0
	mov	x0, x21
	bl	_objc_release
Ltmp365:
LBB8_176:
Ltmp366:
	mov	x0, x19
	bl	_objc_release
Ltmp367:
; %bb.177:
Ltmp368:
Lloh296:
	adrp	x2, l__unnamed_cfstring_.95@PAGE
Lloh297:
	add	x2, x2, l__unnamed_cfstring_.95@PAGEOFF
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp369:
; %bb.178:
	mov	x21, x0
Lloh298:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh299:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp370:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp371:
; %bb.179:
Ltmp372:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp373:
; %bb.180:
	tbz	w0, #0, LBB8_184
; %bb.181:
Ltmp374:
Lloh300:
	adrp	x2, l__unnamed_cfstring_.95@PAGE
Lloh301:
	add	x2, x2, l__unnamed_cfstring_.95@PAGEOFF
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp375:
; %bb.182:
	mov	x22, x0
Lloh302:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.440@PAGE
Lloh303:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.440@PAGEOFF]
Ltmp376:
	bl	_objc_msgSend
Ltmp377:
; %bb.183:
Ltmp378:
	mov	x19, x0
	mov	x0, x22
	bl	_objc_release
Ltmp379:
	b	LBB8_185
LBB8_184:
	mov	w19, #0                         ; =0x0
LBB8_185:
Ltmp380:
	mov	x0, x21
	bl	_objc_release
Ltmp381:
; %bb.186:
Ltmp382:
Lloh304:
	adrp	x2, l__unnamed_cfstring_.106@PAGE
Lloh305:
	add	x2, x2, l__unnamed_cfstring_.106@PAGEOFF
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp383:
; %bb.187:
	mov	x22, x0
Lloh306:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh307:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp384:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp385:
; %bb.188:
Ltmp386:
	mov	x0, x22
	bl	_objc_opt_isKindOfClass
Ltmp387:
; %bb.189:
	tbz	w0, #0, LBB8_193
; %bb.190:
Ltmp388:
Lloh308:
	adrp	x2, l__unnamed_cfstring_.106@PAGE
Lloh309:
	add	x2, x2, l__unnamed_cfstring_.106@PAGEOFF
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp389:
; %bb.191:
	mov	x23, x0
Lloh310:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.440@PAGE
Lloh311:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.440@PAGEOFF]
Ltmp390:
	bl	_objc_msgSend
Ltmp391:
; %bb.192:
Ltmp392:
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
Ltmp393:
	b	LBB8_194
LBB8_193:
	mov	w21, #0                         ; =0x0
LBB8_194:
Ltmp394:
	mov	x0, x22
	bl	_objc_release
Ltmp395:
; %bb.195:
Ltmp396:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp397:
; %bb.196:
Ltmp398:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp399:
LBB8_197:
Ltmp400:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp401:
LBB8_198:
Ltmp402:
	ldr	x0, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp403:
LBB8_199:
Ltmp404:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp405:
; %bb.200:
Ltmp406:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp407:
LBB8_201:
Ltmp408:
Lloh312:
	adrp	x0, _gLock@PAGE
Lloh313:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp409:
; %bb.202:
Lloh314:
	adrp	x8, _gState@PAGE
Lloh315:
	add	x8, x8, _gState@PAGEOFF
	ldr	w9, [sp, #192]                  ; 4-byte Folded Reload
	strb	w9, [x8]
	ldp	w9, w10, [sp, #172]             ; 8-byte Folded Reload
	strb	w10, [x8, #1]
	strb	w9, [x8, #2]
	ldr	d0, [sp, #184]                  ; 8-byte Folded Reload
	stp	d14, d0, [x8, #8]
	stp	d15, d13, [x8, #24]
	ldr	w8, [sp, #180]                  ; 4-byte Folded Reload
	cbz	w8, LBB8_204
; %bb.203:
	mov	w8, #24                         ; =0x18
	ldr	w22, [sp, #196]                 ; 4-byte Folded Reload
	smull	x2, w22, w8
Lloh316:
	adrp	x20, _gState@PAGE+40
Lloh317:
	add	x20, x20, _gState@PAGEOFF+40
	add	x1, sp, #1080
	mov	x0, x20
	mov	w3, #2472                       ; =0x9a8
	bl	___memcpy_chk
	str	w22, [x20, #1536]
	mov	x8, x26
	sbfiz	x22, x8, #2, #32
	add	x8, x22, w26, sxtw
	lsl	x2, x8, #3
	add	x0, x20, #1544
	add	x1, sp, #440
	mov	w3, #928                        ; =0x3a0
	bl	___memcpy_chk
	add	x0, x20, #2184
	add	x1, sp, #368
	mov	x2, x22
	mov	w3, #288                        ; =0x120
	bl	___memcpy_chk
	add	x0, x20, #2248
	add	x1, sp, #304
	mov	x2, x22
	mov	w3, #224                        ; =0xe0
	bl	___memcpy_chk
	str	w26, [x20, #2312]
	str	d8, [x20, #2320]
	str	w19, [x20, #2328]
	str	w21, [x20, #2332]
LBB8_204:
	adrp	x8, _gState@PAGE+2504
	ldrb	w8, [x8, _gState@PAGEOFF+2504]
	tbz	w8, #0, LBB8_206
; %bb.205:
	mov	w19, #0                         ; =0x0
Lloh318:
	adrp	x20, _g_rl_ready@GOTPAGE
Lloh319:
	ldr	x20, [x20, _g_rl_ready@GOTPAGEOFF]
Lloh320:
	adrp	x21, _g_inj_ready@GOTPAGE
Lloh321:
	ldr	x21, [x21, _g_inj_ready@GOTPAGEOFF]
	b	LBB8_209
LBB8_206:
	adrp	x8, _gState@PAGE+2380
	ldrb	w8, [x8, _gState@PAGEOFF+2380]
Lloh322:
	adrp	x20, _g_rl_ready@GOTPAGE
Lloh323:
	ldr	x20, [x20, _g_rl_ready@GOTPAGEOFF]
Lloh324:
	adrp	x21, _g_inj_ready@GOTPAGE
Lloh325:
	ldr	x21, [x21, _g_inj_ready@GOTPAGEOFF]
	tbz	w8, #0, LBB8_208
; %bb.207:
	mov	w19, #2                         ; =0x2
	b	LBB8_209
LBB8_208:
Lloh326:
	adrp	x8, _gState@PAGE+1576
Lloh327:
	ldr	w8, [x8, _gState@PAGEOFF+1576]
	cmp	w8, #0
	ldr	w8, [sp, #192]                  ; 4-byte Folded Reload
	csel	w19, wzr, w8, le
LBB8_209:
	adrp	x8, _gState@PAGE+2376
	str	w19, [x8, _gState@PAGEOFF+2376]
Ltmp411:
Lloh328:
	adrp	x0, _gLock@PAGE
Lloh329:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp412:
; %bb.210:
	cmp	w19, #0
	ldr	w8, [x20]
	ccmp	w8, #0, #4, ne
	ldr	w8, [x21]
	ccmp	w8, #0, #4, ne
	cset	w19, ne
	b.eq	LBB8_213
; %bb.211:
Ltmp413:
	bl	_tg_window_ensure
Ltmp414:
; %bb.212:
	tbz	w0, #0, LBB8_214
LBB8_213:
Ltmp417:
	mov	x0, x19
	bl	_tg_window_show
Ltmp418:
	b	LBB8_215
LBB8_214:
Lloh330:
	adrp	x8, _gLastError@PAGE
Lloh331:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh332:
	adrp	x9, l__unnamed_cfstring_.30@PAGE
Lloh333:
	add	x9, x9, l__unnamed_cfstring_.30@PAGEOFF
	cmp	x8, #0
	csel	x0, x9, x8, eq
Ltmp415:
	bl	_tg_enter_failsafe
Ltmp416:
LBB8_215:
Ltmp419:
	bl	_tg_schedule_rings
Ltmp420:
; %bb.216:
Lloh334:
	adrp	x8, _g_inj_sbpid@GOTPAGE
Lloh335:
	ldr	x8, [x8, _g_inj_sbpid@GOTPAGEOFF]
Lloh336:
	ldr	x8, [x8]
	adrp	x9, _gAppliedSBpid@PAGE
	str	x8, [x9, _gAppliedSBpid@PAGEOFF]
LBB8_217:
	ldur	x8, [x29, #-168]
Lloh337:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh338:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh339:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB8_219
; %bb.218:
	add	sp, sp, #2768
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
LBB8_219:
	bl	___stack_chk_fail
LBB8_220:
Ltmp351:
	b	LBB8_235
LBB8_221:
Ltmp224:
	b	LBB8_235
LBB8_222:
Ltmp247:
	mov	x19, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
	cmp	w1, #1
	b.ne	LBB8_241
; %bb.223:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
	str	xzr, [sp, #136]                 ; 8-byte Folded Spill
	b	LBB8_90
LBB8_224:
Ltmp170:
	mov	x19, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
	cmp	w1, #1
	b.ne	LBB8_241
; %bb.225:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x25, #0                         ; =0x0
	b	LBB8_29
LBB8_226:
Ltmp147:
	b	LBB8_235
LBB8_227:
Ltmp144:
	b	LBB8_235
LBB8_228:
Ltmp141:
	b	LBB8_235
LBB8_229:
Ltmp138:
	b	LBB8_235
LBB8_230:
Ltmp135:
	b	LBB8_235
LBB8_231:
Ltmp132:
	b	LBB8_235
LBB8_232:
Ltmp157:
	b	LBB8_235
LBB8_233:
Ltmp152:
	b	LBB8_235
LBB8_234:
Ltmp421:
LBB8_235:
	mov	x19, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
	b	LBB8_241
LBB8_236:
Ltmp428:
	mov	x19, x0
	cbnz	w1, LBB8_241
	b	LBB8_249
LBB8_237:
Ltmp213:
	b	LBB8_240
LBB8_238:
Ltmp410:
	b	LBB8_240
LBB8_239:
Ltmp332:
LBB8_240:
	mov	x19, x0
LBB8_241:
	cmp	w1, #1
	b.ne	LBB8_249
; %bb.242:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh340:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh341:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh342:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh343:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp429:
	str	x19, [sp]
Lloh344:
	adrp	x2, l__unnamed_cfstring_.423@PAGE
Lloh345:
	add	x2, x2, l__unnamed_cfstring_.423@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp430:
; %bb.243:
Ltmp431:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp432:
; %bb.244:
Ltmp434:
	mov	x0, x20
	bl	_objc_release
Ltmp435:
; %bb.245:
Ltmp436:
	mov	x0, x19
	bl	_objc_release
Ltmp437:
; %bb.246:
	bl	_objc_end_catch
	b	LBB8_217
LBB8_247:
Ltmp433:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB8_249
LBB8_248:
Ltmp438:
	mov	x19, x0
LBB8_249:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh149, Lloh150, Lloh151
	.loh AdrpLdrGotLdr	Lloh155, Lloh156, Lloh157
	.loh AdrpLdrGotLdr	Lloh152, Lloh153, Lloh154
	.loh AdrpAdd	Lloh158, Lloh159
	.loh AdrpAdd	Lloh162, Lloh163
	.loh AdrpAdd	Lloh160, Lloh161
	.loh AdrpAdd	Lloh164, Lloh165
	.loh AdrpAdd	Lloh166, Lloh167
	.loh AdrpAdd	Lloh168, Lloh169
	.loh AdrpLdr	Lloh172, Lloh173
	.loh AdrpAdd	Lloh170, Lloh171
	.loh AdrpAdd	Lloh176, Lloh177
	.loh AdrpLdr	Lloh174, Lloh175
	.loh AdrpAdd	Lloh178, Lloh179
	.loh AdrpAdd	Lloh182, Lloh183
	.loh AdrpLdr	Lloh180, Lloh181
	.loh AdrpLdr	Lloh184, Lloh185
	.loh AdrpAdd	Lloh186, Lloh187
	.loh AdrpAdd	Lloh190, Lloh191
	.loh AdrpAdd	Lloh188, Lloh189
	.loh AdrpAdd	Lloh194, Lloh195
	.loh AdrpAdd	Lloh192, Lloh193
	.loh AdrpLdr	Lloh196, Lloh197
	.loh AdrpLdr	Lloh198, Lloh199
	.loh AdrpLdr	Lloh200, Lloh201
	.loh AdrpLdr	Lloh204, Lloh205
	.loh AdrpAdrp	Lloh202, Lloh204
	.loh AdrpLdr	Lloh202, Lloh203
	.loh AdrpLdr	Lloh206, Lloh207
	.loh AdrpLdr	Lloh208, Lloh209
	.loh AdrpLdr	Lloh210, Lloh211
	.loh AdrpAdd	Lloh212, Lloh213
	.loh AdrpAdd	Lloh214, Lloh215
	.loh AdrpAdd	Lloh216, Lloh217
	.loh AdrpLdr	Lloh218, Lloh219
	.loh AdrpLdr	Lloh220, Lloh221
	.loh AdrpLdr	Lloh222, Lloh223
	.loh AdrpAdd	Lloh224, Lloh225
	.loh AdrpAdd	Lloh228, Lloh229
	.loh AdrpAdd	Lloh226, Lloh227
	.loh AdrpLdr	Lloh230, Lloh231
	.loh AdrpLdr	Lloh232, Lloh233
	.loh AdrpLdr	Lloh234, Lloh235
	.loh AdrpLdr	Lloh238, Lloh239
	.loh AdrpAdrp	Lloh236, Lloh238
	.loh AdrpLdr	Lloh236, Lloh237
	.loh AdrpLdr	Lloh240, Lloh241
	.loh AdrpAdd	Lloh244, Lloh245
	.loh AdrpLdr	Lloh242, Lloh243
	.loh AdrpLdr	Lloh246, Lloh247
	.loh AdrpAdd	Lloh248, Lloh249
	.loh AdrpLdr	Lloh250, Lloh251
	.loh AdrpLdr	Lloh252, Lloh253
	.loh AdrpLdr	Lloh256, Lloh257
	.loh AdrpAdrp	Lloh254, Lloh256
	.loh AdrpLdr	Lloh254, Lloh255
	.loh AdrpLdr	Lloh258, Lloh259
	.loh AdrpAdd	Lloh260, Lloh261
	.loh AdrpAdd	Lloh262, Lloh263
	.loh AdrpAdd	Lloh264, Lloh265
	.loh AdrpAdd	Lloh266, Lloh267
	.loh AdrpAdd	Lloh268, Lloh269
	.loh AdrpLdr	Lloh270, Lloh271
	.loh AdrpLdr	Lloh272, Lloh273
	.loh AdrpLdr	Lloh274, Lloh275
	.loh AdrpLdr	Lloh276, Lloh277
	.loh AdrpLdr	Lloh278, Lloh279
	.loh AdrpAdd	Lloh280, Lloh281
	.loh AdrpAdd	Lloh282, Lloh283
	.loh AdrpAdd	Lloh284, Lloh285
	.loh AdrpAdd	Lloh286, Lloh287
	.loh AdrpAdd	Lloh288, Lloh289
	.loh AdrpLdr	Lloh290, Lloh291
	.loh AdrpAdd	Lloh292, Lloh293
	.loh AdrpLdr	Lloh294, Lloh295
	.loh AdrpAdd	Lloh296, Lloh297
	.loh AdrpLdr	Lloh298, Lloh299
	.loh AdrpAdd	Lloh300, Lloh301
	.loh AdrpLdr	Lloh302, Lloh303
	.loh AdrpAdd	Lloh304, Lloh305
	.loh AdrpLdr	Lloh306, Lloh307
	.loh AdrpAdd	Lloh308, Lloh309
	.loh AdrpLdr	Lloh310, Lloh311
	.loh AdrpAdd	Lloh312, Lloh313
	.loh AdrpAdd	Lloh314, Lloh315
	.loh AdrpAdd	Lloh316, Lloh317
	.loh AdrpLdrGot	Lloh320, Lloh321
	.loh AdrpLdrGot	Lloh318, Lloh319
	.loh AdrpLdrGot	Lloh324, Lloh325
	.loh AdrpLdrGot	Lloh322, Lloh323
	.loh AdrpLdr	Lloh326, Lloh327
	.loh AdrpAdd	Lloh328, Lloh329
	.loh AdrpAdd	Lloh332, Lloh333
	.loh AdrpLdr	Lloh330, Lloh331
	.loh AdrpLdrGotLdr	Lloh334, Lloh335, Lloh336
	.loh AdrpLdrGotLdr	Lloh337, Lloh338, Lloh339
	.loh AdrpAdd	Lloh344, Lloh345
	.loh AdrpLdr	Lloh342, Lloh343
	.loh AdrpAdrp	Lloh340, Lloh342
	.loh AdrpLdr	Lloh340, Lloh341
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
	.uleb128 Ltmp129-Ltmp422                ;   Call between Ltmp422 and Ltmp129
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
	.uleb128 Ltmp420-Ltmp411                ;   Call between Ltmp411 and Ltmp420
	.uleb128 Ltmp421-Lfunc_begin7           ;     jumps to Ltmp421
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp420-Lfunc_begin7           ; >> Call Site 52 <<
	.uleb128 Ltmp429-Ltmp420                ;   Call between Ltmp420 and Ltmp429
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
Ltmp1578:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1578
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
Lloh346:
	adrp	x9, _gRoot@PAGE
Lloh347:
	ldr	x9, [x9, _gRoot@PAGEOFF]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	b.ne	LBB9_4
; %bb.1:
Lloh348:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh349:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh350:
	ldr	w8, [x8]
Lloh351:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh352:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh353:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB9_5
; %bb.2:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh354:
	adrp	x9, l__unnamed_cfstring_.443@PAGE
Lloh355:
	add	x9, x9, l__unnamed_cfstring_.443@PAGEOFF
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
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.444@PAGE
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.451@PAGE
	adrp	x22, _OBJC_SELECTOR_REFERENCES_.453@PAGE
	cbz	x0, LBB9_10
; %bb.7:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.444@PAGEOFF]
Ltmp442:
	bl	_objc_alloc
Ltmp443:
; %bb.8:
Lloh356:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.446@PAGE
Lloh357:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.446@PAGEOFF]
Ltmp444:
	mov	x2, x23
	bl	_objc_msgSend
Ltmp445:
; %bb.9:
	mov	x20, x0
	cbnz	x0, LBB9_15
LBB9_10:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.444@PAGEOFF]
Ltmp447:
	bl	_objc_alloc
Ltmp448:
; %bb.11:
	mov	x20, x0
Lloh358:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.447@PAGE
Lloh359:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.447@PAGEOFF]
Lloh360:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh361:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
Ltmp449:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp450:
; %bb.12:
	mov	x21, x0
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.451@PAGEOFF]
Ltmp451:
	bl	_objc_msgSend
Ltmp452:
; %bb.13:
	ldr	x1, [x22, _OBJC_SELECTOR_REFERENCES_.453@PAGEOFF]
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
Lloh362:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.457@PAGE
Lloh363:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.457@PAGEOFF]
Lloh364:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.459@PAGE
Lloh365:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.459@PAGEOFF]
Ltmp456:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp457:
; %bb.16:
	mov	x21, x0
Lloh366:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.461@PAGE
Lloh367:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.461@PAGEOFF]
Ltmp458:
	mov	x0, x20
	mov	x1, x25
	mov	x2, x21
	bl	_objc_msgSend
Ltmp459:
; %bb.17:
	mov	x0, x21
	bl	_objc_release
Lloh368:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.463@PAGE
Lloh369:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.463@PAGEOFF]
Ltmp460:
	mov	x0, x20
	mov	x1, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp461:
; %bb.18:
Lloh370:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh371:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh372:
	ldr	d0, [x8]
	fmov	d1, #12.00000000
	fadd	d8, d0, d1
Lloh373:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.465@PAGE
Lloh374:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.465@PAGEOFF]
Ltmp462:
	mov	x0, x20
	mov.16b	v0, v8
	bl	_objc_msgSend
Ltmp463:
; %bb.19:
Lloh375:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.467@PAGE
Lloh376:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.467@PAGEOFF]
Ltmp464:
	mov	x0, x20
	mov	x1, x27
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp465:
; %bb.20:
Lloh377:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.469@PAGE
Lloh378:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.469@PAGEOFF]
Ltmp466:
	mov	x0, x20
	mov	x1, x28
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp467:
; %bb.21:
Lloh379:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.470@PAGE
Lloh380:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.470@PAGEOFF]
Ltmp469:
	bl	_objc_alloc
Ltmp470:
; %bb.22:
	mov	x21, x0
	ldr	x24, [x24, _OBJC_SELECTOR_REFERENCES_.451@PAGEOFF]
Ltmp471:
	mov	x0, x20
	mov	x1, x24
	bl	_objc_msgSend
Ltmp472:
; %bb.23:
	ldr	x1, [x22, _OBJC_SELECTOR_REFERENCES_.453@PAGEOFF]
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
Lloh381:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.457@PAGE
Lloh382:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.457@PAGEOFF]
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
Lloh383:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.475@PAGE
Lloh384:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.475@PAGEOFF]
Ltmp486:
	mov	x0, x22
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp487:
; %bb.30:
Lloh385:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.477@PAGE
Lloh386:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.477@PAGEOFF]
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
Lloh387:
	adrp	x8, _gBounds@PAGE
Lloh388:
	add	x8, x8, _gBounds@PAGEOFF
	stp	d0, d1, [x8]
	stp	d2, d3, [x8, #16]
Lloh389:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.457@PAGE
Lloh390:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.457@PAGEOFF]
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
Lloh391:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.457@PAGE
Lloh392:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.457@PAGEOFF]
Lloh393:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.479@PAGE
Lloh394:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.479@PAGEOFF]
Ltmp495:
Lloh395:
	adrp	x8, lCPI9_0@PAGE
Lloh396:
	ldr	d0, [x8, lCPI9_0@PAGEOFF]
Lloh397:
	adrp	x8, lCPI9_1@PAGE
Lloh398:
	ldr	d2, [x8, lCPI9_1@PAGEOFF]
Lloh399:
	adrp	x8, lCPI9_2@PAGE
Lloh400:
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
Lloh401:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGE
Lloh402:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGEOFF]
Lloh403:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.326@PAGE
Lloh404:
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
Lloh405:
	adrp	x8, _gRingBroken@PAGE
	strb	wzr, [x8, _gRingBroken@PAGEOFF]
Lloh406:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh407:
	adrp	x8, _gWindowShown@PAGE
Lloh408:
	adrp	x9, _g_inj_sbpid@GOTPAGE
Lloh409:
	ldr	x9, [x9, _g_inj_sbpid@GOTPAGEOFF]
	strb	wzr, [x8, _gWindowShown@PAGEOFF]
Lloh410:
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
Lloh411:
	adrp	x8, _gBounds@PAGE+16
Lloh412:
	add	x8, x8, _gBounds@PAGEOFF+16
	ldp	d0, d1, [x8]
Ltmp502:
	str	x0, [sp, #24]
	stp	d0, d1, [sp, #8]
	str	d8, [sp]
Lloh413:
	adrp	x0, l__unnamed_cfstring_.482@PAGE
Lloh414:
	add	x0, x0, l__unnamed_cfstring_.482@PAGEOFF
	bl	_rl_log
Ltmp503:
	b	LBB9_38
LBB9_37:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh415:
	adrp	x9, l__unnamed_cfstring_.473@PAGE
Lloh416:
	add	x9, x9, l__unnamed_cfstring_.473@PAGEOFF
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
Lloh417:
	adrp	x9, l__unnamed_cfstring_.456@PAGE
Lloh418:
	add	x9, x9, l__unnamed_cfstring_.456@PAGEOFF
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
Lloh419:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh420:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh421:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh422:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp505:
	str	x20, [sp]
Lloh423:
	adrp	x2, l__unnamed_cfstring_.485@PAGE
Lloh424:
	add	x2, x2, l__unnamed_cfstring_.485@PAGEOFF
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
	.loh AdrpLdr	Lloh346, Lloh347
	.loh AdrpLdrGotLdr	Lloh351, Lloh352, Lloh353
	.loh AdrpLdrGotLdr	Lloh348, Lloh349, Lloh350
	.loh AdrpAdd	Lloh354, Lloh355
	.loh AdrpLdr	Lloh356, Lloh357
	.loh AdrpLdr	Lloh360, Lloh361
	.loh AdrpAdrp	Lloh358, Lloh360
	.loh AdrpLdr	Lloh358, Lloh359
	.loh AdrpLdr	Lloh364, Lloh365
	.loh AdrpAdrp	Lloh362, Lloh364
	.loh AdrpLdr	Lloh362, Lloh363
	.loh AdrpLdr	Lloh366, Lloh367
	.loh AdrpLdr	Lloh368, Lloh369
	.loh AdrpLdr	Lloh373, Lloh374
	.loh AdrpLdrGotLdr	Lloh370, Lloh371, Lloh372
	.loh AdrpLdr	Lloh375, Lloh376
	.loh AdrpLdr	Lloh377, Lloh378
	.loh AdrpLdr	Lloh379, Lloh380
	.loh AdrpLdr	Lloh381, Lloh382
	.loh AdrpLdr	Lloh383, Lloh384
	.loh AdrpLdr	Lloh385, Lloh386
	.loh AdrpLdr	Lloh389, Lloh390
	.loh AdrpAdd	Lloh387, Lloh388
	.loh AdrpLdr	Lloh399, Lloh400
	.loh AdrpAdrp	Lloh397, Lloh399
	.loh AdrpLdr	Lloh397, Lloh398
	.loh AdrpAdrp	Lloh395, Lloh397
	.loh AdrpLdr	Lloh395, Lloh396
	.loh AdrpAdrp	Lloh393, Lloh395
	.loh AdrpLdr	Lloh393, Lloh394
	.loh AdrpAdrp	Lloh391, Lloh393
	.loh AdrpLdr	Lloh391, Lloh392
	.loh AdrpLdr	Lloh403, Lloh404
	.loh AdrpAdrp	Lloh401, Lloh403
	.loh AdrpLdr	Lloh401, Lloh402
	.loh AdrpLdrGotLdr	Lloh408, Lloh409, Lloh410
	.loh AdrpAdrp	Lloh406, Lloh407
	.loh AdrpAdrp	Lloh405, Lloh406
	.loh AdrpAdd	Lloh413, Lloh414
	.loh AdrpAdd	Lloh411, Lloh412
	.loh AdrpAdd	Lloh415, Lloh416
	.loh AdrpAdd	Lloh417, Lloh418
	.loh AdrpAdd	Lloh423, Lloh424
	.loh AdrpLdr	Lloh421, Lloh422
	.loh AdrpAdrp	Lloh419, Lloh421
	.loh AdrpLdr	Lloh419, Lloh420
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
Ltmp1579:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1579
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
Lloh425:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.510@PAGE
Lloh426:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.510@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh427:
	adrp	x20, _gLock@PAGE
Lloh428:
	add	x20, x20, _gLock@PAGEOFF
	mov	x0, x20
	bl	_pthread_mutex_lock
Lloh429:
	adrp	x8, _gState@PAGE+2376
Lloh430:
	add	x8, x8, _gState@PAGEOFF+2376
	ldrb	w21, [x8, #128]
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, #128]
	str	wzr, [x8]
	strb	wzr, [x8, #4]
	ldr	w9, [x8, #8]
	add	w9, w9, #1
	str	w9, [x8, #8]
	mov	x0, x20
	bl	_pthread_mutex_unlock
	tbnz	w21, #0, LBB10_2
; %bb.1:
Lloh431:
	adrp	x8, l__unnamed_cfstring_.60@PAGE
Lloh432:
	add	x8, x8, l__unnamed_cfstring_.60@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
	str	x8, [sp]
Lloh433:
	adrp	x0, l__unnamed_cfstring_.513@PAGE
Lloh434:
	add	x0, x0, l__unnamed_cfstring_.513@PAGEOFF
	bl	_rl_log
LBB10_2:
Lloh435:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh436:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh437:
	ldr	w8, [x8]
Lloh438:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh439:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh440:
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
Lloh441:
	adrp	x8, _gWindowShown@PAGE
	strb	wzr, [x8, _gWindowShown@PAGEOFF]
Lloh442:
	adrp	x8, _gRingBroken@PAGE
	strb	wzr, [x8, _gRingBroken@PAGEOFF]
Lloh443:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh444:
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
	tbz	x16, #62, Ltmp1580
	brk	#0xc471
Ltmp1580:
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
	.loh AdrpAdd	Lloh429, Lloh430
	.loh AdrpAdd	Lloh427, Lloh428
	.loh AdrpLdr	Lloh425, Lloh426
	.loh AdrpAdd	Lloh433, Lloh434
	.loh AdrpAdd	Lloh431, Lloh432
	.loh AdrpLdrGotLdr	Lloh438, Lloh439, Lloh440
	.loh AdrpLdrGotLdr	Lloh435, Lloh436, Lloh437
	.loh AdrpAdrp	Lloh443, Lloh444
	.loh AdrpAdrp	Lloh442, Lloh443
	.loh AdrpAdrp	Lloh441, Lloh442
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
Ltmp1581:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1581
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
Lloh445:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.467@PAGE
Lloh446:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.467@PAGEOFF]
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
Lloh447:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.469@PAGE
Lloh448:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.469@PAGEOFF]
Ltmp523:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp524:
; %bb.6:
	mov	w8, #1                          ; =0x1
	strb	w8, [x19, _gWindowShown@PAGEOFF]
Lloh449:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh450:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh451:
	ldr	d0, [x8]
	fmov	d1, #12.00000000
	fadd	d0, d0, d1
Ltmp525:
	str	d0, [sp]
Lloh452:
	adrp	x0, l__unnamed_cfstring_.516@PAGE
Lloh453:
	add	x0, x0, l__unnamed_cfstring_.516@PAGEOFF
	bl	_rl_log
Ltmp526:
	b	LBB11_13
LBB11_7:
	adrp	x19, _gWindowShown@PAGE
	ldrb	w8, [x19, _gWindowShown@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB11_11
; %bb.8:
Lloh454:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.469@PAGE
Lloh455:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.469@PAGEOFF]
Ltmp511:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp512:
; %bb.9:
	strb	wzr, [x19, _gWindowShown@PAGEOFF]
Ltmp513:
Lloh456:
	adrp	x0, l__unnamed_cfstring_.519@PAGE
Lloh457:
	add	x0, x0, l__unnamed_cfstring_.519@PAGEOFF
	bl	_rl_log
Ltmp514:
; %bb.10:
	ldr	x0, [x21, _gWin@PAGEOFF]
LBB11_11:
Lloh458:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.467@PAGE
Lloh459:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.467@PAGEOFF]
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
Lloh460:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh461:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh462:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh463:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp528:
	str	x19, [sp]
Lloh464:
	adrp	x2, l__unnamed_cfstring_.522@PAGE
Lloh465:
	add	x2, x2, l__unnamed_cfstring_.522@PAGEOFF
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
	tbz	x16, #62, Ltmp1582
	brk	#0xc471
Ltmp1582:
	b	_objc_end_catch
LBB11_17:
Ltmp530:
	mov	x19, x0
	bl	_objc_end_catch
LBB11_18:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh445, Lloh446
	.loh AdrpLdr	Lloh447, Lloh448
	.loh AdrpAdd	Lloh452, Lloh453
	.loh AdrpLdrGotLdr	Lloh449, Lloh450, Lloh451
	.loh AdrpLdr	Lloh454, Lloh455
	.loh AdrpAdd	Lloh456, Lloh457
	.loh AdrpLdr	Lloh458, Lloh459
	.loh AdrpAdd	Lloh464, Lloh465
	.loh AdrpLdr	Lloh462, Lloh463
	.loh AdrpAdrp	Lloh460, Lloh462
	.loh AdrpLdr	Lloh460, Lloh461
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
Ltmp1583:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1583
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
Lloh466:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh467:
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
Lloh468:
	adrp	x0, ___block_literal_global.527@PAGE
Lloh469:
	add	x0, x0, ___block_literal_global.527@PAGEOFF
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
Lloh470:
	adrp	x9, l__unnamed_cfstring_.525@PAGE
Lloh471:
	add	x9, x9, l__unnamed_cfstring_.525@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
LBB12_5:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1584
	brk	#0xc471
Ltmp1584:
	b	_objc_release
	.loh AdrpLdrGot	Lloh466, Lloh467
	.loh AdrpAdd	Lloh468, Lloh469
	.loh AdrpAdd	Lloh470, Lloh471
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
Lloh472:
	adrp	x0, ___block_literal_global.535@PAGE
Lloh473:
	add	x0, x0, ___block_literal_global.535@PAGEOFF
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
	tbz	x16, #62, Ltmp1585
	brk	#0xc471
Ltmp1585:
	b	_objc_release
	.loh AdrpAdd	Lloh472, Lloh473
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
Lloh474:
	adrp	x0, _gLock@PAGE
Lloh475:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp532:
; %bb.1:
	adrp	x8, _gState@PAGE+2380
	ldrb	w8, [x8, _gState@PAGEOFF+2380]
	cmp	w8, #1
	b.ne	LBB14_3
; %bb.2:
Lloh476:
	adrp	x8, _gState@PAGE+2384
Lloh477:
	ldr	w8, [x8, _gState@PAGEOFF+2384]
	ldr	w9, [x19, #40]
	cmp	w8, w9
	cset	w20, eq
	b	LBB14_4
LBB14_3:
	mov	w20, #0                         ; =0x0
LBB14_4:
Ltmp533:
Lloh478:
	adrp	x0, _gLock@PAGE
Lloh479:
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
Lloh480:
	adrp	x0, l__unnamed_cfstring_.42@PAGE
Lloh481:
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
Lloh482:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh483:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh484:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh485:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp540:
	str	x19, [sp]
Lloh486:
	adrp	x2, l__unnamed_cfstring_.45@PAGE
Lloh487:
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
	tbz	x16, #62, Ltmp1586
	brk	#0xc471
Ltmp1586:
	b	_objc_end_catch
LBB14_13:
Ltmp544:
	mov	x19, x0
	bl	_objc_end_catch
LBB14_14:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh474, Lloh475
	.loh AdrpLdr	Lloh476, Lloh477
	.loh AdrpAdd	Lloh478, Lloh479
	.loh AdrpAdd	Lloh480, Lloh481
	.loh AdrpAdd	Lloh486, Lloh487
	.loh AdrpLdr	Lloh484, Lloh485
	.loh AdrpAdrp	Lloh482, Lloh484
	.loh AdrpLdr	Lloh482, Lloh483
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
Ltmp1587:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1587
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
Lloh488:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh489:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh490:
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
Lloh491:
	adrp	x0, _gLock@PAGE
Lloh492:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp551:
; %bb.4:
Lloh493:
	adrp	x8, _gState@PAGE+2376
Lloh494:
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
Lloh495:
	adrp	x8, _gState@PAGE+2408
Lloh496:
	add	x8, x8, _gState@PAGEOFF+2408
	ldp	d11, d12, [x8]
	cmp	w19, #1
	b.lt	LBB15_12
; %bb.7:
Lloh497:
	adrp	x8, _gPoints@PAGE
Lloh498:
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
Lloh499:
	adrp	x23, l__unnamed_nsdictionary_@PAGE
Lloh500:
	add	x23, x23, l__unnamed_nsdictionary_@PAGEOFF
	b	LBB15_74
LBB15_11:
	str	xzr, [sp, #112]                 ; 8-byte Folded Spill
LBB15_12:
	str	wzr, [x24, _gPointCount@PAGEOFF]
Lloh501:
	adrp	x8, _gState@PAGE+2
Lloh502:
	add	x8, x8, _gState@PAGEOFF+2
	ldur	d8, [x8, #14]
	ldur	d10, [x8, #22]
	ldur	d9, [x8, #30]
	ldrb	w8, [x8]
	str	x8, [sp, #104]                  ; 8-byte Folded Spill
Ltmp553:
Lloh503:
	adrp	x0, _gLock@PAGE
Lloh504:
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
Lloh505:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.62@PAGE
Lloh506:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.62@PAGEOFF]
Lloh507:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh508:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
Ltmp568:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp569:
; %bb.28:
	mov	x23, x0
Lloh509:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh510:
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
Lloh511:
	adrp	x0, _gLock@PAGE
Lloh512:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp575:
; %bb.31:
	mov	w8, #40                         ; =0x28
	ldr	w19, [sp, #124]                 ; 4-byte Folded Reload
	smull	x2, w19, w8
Lloh513:
	adrp	x27, _gState@PAGE+1584
Lloh514:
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
Lloh515:
	adrp	x2, _gState@PAGE+2224
Lloh516:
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
Lloh517:
	adrp	x0, _gLock@PAGE
Lloh518:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp579:
; %bb.36:
Ltmp581:
Lloh519:
	adrp	x0, _gLock@PAGE
Lloh520:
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
Lloh521:
	adrp	x1, _gState@PAGE+40
Lloh522:
	add	x1, x1, _gState@PAGEOFF+40
	add	x0, sp, #1072
	mov	w3, #1536                       ; =0x600
	bl	___memcpy_chk
LBB15_39:
Lloh523:
	adrp	x8, _gState@PAGE+2352
Lloh524:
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
Lloh525:
	adrp	x0, l__unnamed_cfstring_.83@PAGE
Lloh526:
	add	x0, x0, l__unnamed_cfstring_.83@PAGEOFF
	bl	_rl_log
Ltmp563:
LBB15_43:
Ltmp564:
Lloh527:
	adrp	x0, _gLock@PAGE
Lloh528:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp565:
; %bb.44:
Lloh529:
	adrp	x8, _gState@PAGE+1576
Lloh530:
	add	x8, x8, _gState@PAGEOFF+1576
	ldr	w9, [x8]
	str	w9, [sp, #100]                  ; 4-byte Folded Spill
	ldr	w8, [x8, #776]
	cmp	w23, #0
	ldr	w9, [sp, #124]                  ; 4-byte Folded Reload
	csel	w9, w8, w9, ne
	str	w9, [sp, #124]                  ; 4-byte Folded Spill
Ltmp566:
Lloh531:
	adrp	x0, _gLock@PAGE
Lloh532:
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
Lloh533:
	adrp	x8, _gState@PAGE+2360
Lloh534:
	add	x8, x8, _gState@PAGEOFF+2360
	ldr	d8, [x8]
	ldp	w28, w20, [x8, #8]
Ltmp583:
Lloh535:
	adrp	x0, _gLock@PAGE
Lloh536:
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
Lloh537:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh538:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh539:
	adrp	x1, l__unnamed_cfstring_.69@PAGE
Lloh540:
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
Lloh541:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh542:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh543:
	adrp	x1, l__unnamed_cfstring_.72@PAGE
Lloh544:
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
Lloh545:
	adrp	x23, l_.str.76@PAGE
Lloh546:
	add	x23, x23, l_.str.76@PAGEOFF
Lloh547:
	adrp	x25, l_.str.77@PAGE
Lloh548:
	add	x25, x25, l_.str.77@PAGEOFF
Lloh549:
	adrp	x28, l__unnamed_cfstring_.75@PAGE
Lloh550:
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
Lloh551:
	adrp	x0, l__unnamed_cfstring_.80@PAGE
Lloh552:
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
Lloh553:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh554:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh555:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh556:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh557:
	adrp	x10, l__unnamed_cfstring_.86@PAGE
Lloh558:
	add	x10, x10, l__unnamed_cfstring_.86@PAGEOFF
	stp	x8, x10, [sp, #160]
Lloh559:
	adrp	x8, ___kCFBooleanFalse@GOTPAGE
Lloh560:
	ldr	x8, [x8, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh561:
	adrp	x10, l__unnamed_cfstring_.89@PAGE
Lloh562:
	add	x10, x10, l__unnamed_cfstring_.89@PAGEOFF
	stp	x9, x8, [sp, #232]
	str	x10, [sp, #176]
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh563:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh564:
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
Lloh565:
	adrp	x8, l__unnamed_cfstring_.95@PAGE
Lloh566:
	add	x8, x8, l__unnamed_cfstring_.95@PAGEOFF
	str	x8, [sp, #184]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh567:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh568:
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
Lloh569:
	adrp	x8, l__unnamed_cfstring_.100@PAGE
Lloh570:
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
Lloh571:
	adrp	x8, l__unnamed_cfstring_.103@PAGE
Lloh572:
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
Lloh573:
	adrp	x8, l__unnamed_cfstring_.106@PAGE
Lloh574:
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
Lloh575:
	adrp	x8, l__unnamed_cfstring_.109@PAGE
Lloh576:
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
Lloh577:
	adrp	x8, l__unnamed_cfstring_.112@PAGE
Lloh578:
	add	x8, x8, l__unnamed_cfstring_.112@PAGEOFF
	str	x8, [sp, #224]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	fcvtzs	x2, d11
Lloh579:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.114@PAGE
Lloh580:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.114@PAGEOFF]
Ltmp617:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp618:
; %bb.66:
	mov	x26, x0
	str	x0, [sp, #296]
Lloh581:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh582:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh583:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh584:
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
Lloh585:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh586:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh587:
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
	tbz	x16, #62, Ltmp1588
	brk	#0xc471
Ltmp1588:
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
Lloh588:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh589:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp622:
	str	x19, [sp]
Lloh590:
	adrp	x2, l__unnamed_cfstring_.120@PAGE
Lloh591:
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
Lloh592:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh593:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh594:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh595:
	ldr	x10, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh596:
	adrp	x9, l__unnamed_cfstring_.60@PAGE
Lloh597:
	add	x9, x9, l__unnamed_cfstring_.60@PAGEOFF
	str	x8, [sp, #128]
	stp	x9, x10, [sp, #136]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp628:
	str	x19, [sp]
Lloh598:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh599:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp629:
; %bb.93:
	mov	x20, x0
	str	x0, [sp, #152]
Lloh600:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh601:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh602:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh603:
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
	.loh AdrpLdrGotLdr	Lloh488, Lloh489, Lloh490
	.loh AdrpAdd	Lloh491, Lloh492
	.loh AdrpAdd	Lloh493, Lloh494
	.loh AdrpAdd	Lloh495, Lloh496
	.loh AdrpLdr	Lloh497, Lloh498
	.loh AdrpAdd	Lloh499, Lloh500
	.loh AdrpAdd	Lloh503, Lloh504
	.loh AdrpAdd	Lloh501, Lloh502
	.loh AdrpLdr	Lloh507, Lloh508
	.loh AdrpAdrp	Lloh505, Lloh507
	.loh AdrpLdr	Lloh505, Lloh506
	.loh AdrpLdr	Lloh509, Lloh510
	.loh AdrpAdd	Lloh511, Lloh512
	.loh AdrpAdd	Lloh513, Lloh514
	.loh AdrpAdd	Lloh515, Lloh516
	.loh AdrpAdd	Lloh517, Lloh518
	.loh AdrpAdd	Lloh519, Lloh520
	.loh AdrpAdd	Lloh521, Lloh522
	.loh AdrpLdr	Lloh523, Lloh524
	.loh AdrpAdd	Lloh525, Lloh526
	.loh AdrpAdd	Lloh527, Lloh528
	.loh AdrpAdd	Lloh531, Lloh532
	.loh AdrpAdd	Lloh529, Lloh530
	.loh AdrpAdd	Lloh535, Lloh536
	.loh AdrpAdd	Lloh533, Lloh534
	.loh AdrpAdd	Lloh539, Lloh540
	.loh AdrpAdd	Lloh537, Lloh538
	.loh AdrpAdd	Lloh543, Lloh544
	.loh AdrpAdd	Lloh541, Lloh542
	.loh AdrpAdd	Lloh549, Lloh550
	.loh AdrpAdd	Lloh547, Lloh548
	.loh AdrpAdd	Lloh545, Lloh546
	.loh AdrpAdd	Lloh551, Lloh552
	.loh AdrpLdr	Lloh563, Lloh564
	.loh AdrpAdd	Lloh561, Lloh562
	.loh AdrpLdrGot	Lloh559, Lloh560
	.loh AdrpAdd	Lloh557, Lloh558
	.loh AdrpLdrGot	Lloh555, Lloh556
	.loh AdrpAdd	Lloh553, Lloh554
	.loh AdrpLdr	Lloh567, Lloh568
	.loh AdrpAdd	Lloh565, Lloh566
	.loh AdrpAdd	Lloh569, Lloh570
	.loh AdrpAdd	Lloh571, Lloh572
	.loh AdrpAdd	Lloh573, Lloh574
	.loh AdrpAdd	Lloh575, Lloh576
	.loh AdrpLdr	Lloh579, Lloh580
	.loh AdrpAdd	Lloh577, Lloh578
	.loh AdrpLdr	Lloh583, Lloh584
	.loh AdrpAdrp	Lloh581, Lloh583
	.loh AdrpLdr	Lloh581, Lloh582
	.loh AdrpLdrGotLdr	Lloh585, Lloh586, Lloh587
	.loh AdrpAdd	Lloh590, Lloh591
	.loh AdrpLdr	Lloh588, Lloh589
	.loh AdrpAdd	Lloh598, Lloh599
	.loh AdrpAdd	Lloh596, Lloh597
	.loh AdrpAdrp	Lloh594, Lloh596
	.loh AdrpLdrGot	Lloh594, Lloh595
	.loh AdrpAdd	Lloh592, Lloh593
	.loh AdrpLdr	Lloh602, Lloh603
	.loh AdrpAdrp	Lloh600, Lloh602
	.loh AdrpLdr	Lloh600, Lloh601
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
Ltmp1589:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1589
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
Lloh604:
	adrp	x8, __MergedGlobals@PAGE
Lloh605:
	add	x8, x8, __MergedGlobals@PAGEOFF
	add	x9, x8, #4
	swpal	wzr, w9, [x9]
	ldar	w20, [x8]
	cmp	w9, #0
	ccmp	w20, #1, #0, eq
	b.lt	LBB16_2
; %bb.1:
Lloh606:
	adrp	x19, _gLock@PAGE
Lloh607:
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
Lloh608:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh609:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh610:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh611:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	str	x20, [sp]
Lloh612:
	adrp	x2, l__unnamed_cfstring_.583@PAGE
Lloh613:
	add	x2, x2, l__unnamed_cfstring_.583@PAGEOFF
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
	tbz	x16, #62, Ltmp1590
	brk	#0xc471
Ltmp1590:
	b	_objc_release
	.loh AdrpAdd	Lloh604, Lloh605
	.loh AdrpAdd	Lloh606, Lloh607
	.loh AdrpAdd	Lloh612, Lloh613
	.loh AdrpLdr	Lloh610, Lloh611
	.loh AdrpAdrp	Lloh608, Lloh610
	.loh AdrpLdr	Lloh608, Lloh609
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
Lloh614:
	adrp	x25, _gState@PAGE+2424
Lloh615:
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
Lloh616:
	adrp	x27, _gState@PAGE+48
Lloh617:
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
Lloh618:
	adrp	x10, _gState@PAGE+40
Lloh619:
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
	.loh AdrpAdd	Lloh614, Lloh615
	.loh AdrpAdd	Lloh616, Lloh617
	.loh AdrpAdd	Lloh618, Lloh619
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
Lloh620:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh621:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh622:
	ldr	x8, [x8]
	str	x8, [sp, #56]
Lloh623:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGE
Lloh624:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGEOFF]
Lloh625:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.326@PAGE
Lloh626:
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
Lloh627:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.243@PAGE
Lloh628:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.243@PAGEOFF]
Lloh629:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh630:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Lloh631:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.340@PAGE
Lloh632:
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
Lloh633:
	adrp	x8, l__unnamed_cfstring_.332@PAGE
Lloh634:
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
Lloh635:
	adrp	x8, l__unnamed_cfstring_.335@PAGE
Lloh636:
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
Lloh637:
	adrp	x8, l__unnamed_cfstring_.338@PAGE
Lloh638:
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
Lloh639:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh640:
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
Lloh641:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.432@PAGE
Lloh642:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.432@PAGEOFF]
Lloh643:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.585@PAGE
Lloh644:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.585@PAGEOFF]
	ldr	x19, [sp]                       ; 8-byte Folded Reload
	mov	x2, x19
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh645:
	adrp	x20, l__unnamed_cfstring_.420@PAGE
Lloh646:
	add	x20, x20, l__unnamed_cfstring_.420@PAGEOFF
	cbz	x0, LBB18_5
; %bb.4:
Lloh647:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh648:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_alloc
Lloh649:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.587@PAGE
Lloh650:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.587@PAGEOFF]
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
Lloh651:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh652:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh653:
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
	tbz	x16, #62, Ltmp1591
	brk	#0xc471
Ltmp1591:
	b	_objc_autoreleaseReturnValue
LBB18_7:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh625, Lloh626
	.loh AdrpAdrp	Lloh623, Lloh625
	.loh AdrpLdr	Lloh623, Lloh624
	.loh AdrpLdrGotLdr	Lloh620, Lloh621, Lloh622
	.loh AdrpLdr	Lloh631, Lloh632
	.loh AdrpAdrp	Lloh629, Lloh631
	.loh AdrpLdr	Lloh629, Lloh630
	.loh AdrpAdrp	Lloh627, Lloh629
	.loh AdrpLdr	Lloh627, Lloh628
	.loh AdrpLdr	Lloh639, Lloh640
	.loh AdrpAdd	Lloh637, Lloh638
	.loh AdrpAdd	Lloh635, Lloh636
	.loh AdrpAdd	Lloh633, Lloh634
	.loh AdrpAdd	Lloh645, Lloh646
	.loh AdrpLdr	Lloh643, Lloh644
	.loh AdrpAdrp	Lloh641, Lloh643
	.loh AdrpLdr	Lloh641, Lloh642
	.loh AdrpLdr	Lloh649, Lloh650
	.loh AdrpLdr	Lloh647, Lloh648
	.loh AdrpLdrGotLdr	Lloh651, Lloh652, Lloh653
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
Lloh654:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh655:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh656:
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
Lloh657:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGE
Lloh658:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGEOFF]
Lloh659:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.326@PAGE
Lloh660:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.326@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Lloh661:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.243@PAGE
Lloh662:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.243@PAGEOFF]
Lloh663:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh664:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Lloh665:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh666:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
	adrp	x28, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh667:
	adrp	x27, l__unnamed_cfstring_.106@PAGE
Lloh668:
	add	x27, x27, l__unnamed_cfstring_.106@PAGEOFF
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
	cmp	w20, #1
	b.lt	LBB19_3
; %bb.1:
	cmp	w20, #16
	mov	w8, #16                         ; =0x10
	csel	w9, w20, w8, lo
Lloh669:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.340@PAGE
Lloh670:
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
Lloh671:
	adrp	x8, l__unnamed_cfstring_.332@PAGE
Lloh672:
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
Lloh673:
	adrp	x8, l__unnamed_cfstring_.335@PAGE
Lloh674:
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
Lloh675:
	adrp	x8, l__unnamed_cfstring_.338@PAGE
Lloh676:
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
Lloh677:
	adrp	x8, l__unnamed_cfstring_.346@PAGE
Lloh678:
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
Lloh679:
	adrp	x8, l__unnamed_cfstring_.349@PAGE
Lloh680:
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
Lloh681:
	adrp	x8, l__unnamed_cfstring_.352@PAGE
Lloh682:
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
Lloh683:
	adrp	x27, l__unnamed_cfstring_.106@PAGE
Lloh684:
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
Lloh685:
	adrp	x8, l__unnamed_cfstring_.288@PAGE
Lloh686:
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
Lloh687:
	adrp	x8, l__unnamed_cfstring_.95@PAGE
Lloh688:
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
Lloh689:
	adrp	x8, l__unnamed_cfstring_.103@PAGE
Lloh690:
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
Lloh691:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.432@PAGE
Lloh692:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.432@PAGEOFF]
Lloh693:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.585@PAGE
Lloh694:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.585@PAGEOFF]
	mov	x2, x19
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh695:
	adrp	x20, l__unnamed_cfstring_.365@PAGE
Lloh696:
	add	x20, x20, l__unnamed_cfstring_.365@PAGEOFF
	cbz	x0, LBB19_5
; %bb.4:
Lloh697:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh698:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_alloc
Lloh699:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.587@PAGE
Lloh700:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.587@PAGEOFF]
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
Lloh701:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh702:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh703:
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
	tbz	x16, #62, Ltmp1592
	brk	#0xc471
Ltmp1592:
	b	_objc_autoreleaseReturnValue
LBB19_7:
	bl	___stack_chk_fail
	.loh AdrpAdd	Lloh667, Lloh668
	.loh AdrpLdr	Lloh665, Lloh666
	.loh AdrpAdrp	Lloh663, Lloh665
	.loh AdrpLdr	Lloh663, Lloh664
	.loh AdrpAdrp	Lloh661, Lloh663
	.loh AdrpLdr	Lloh661, Lloh662
	.loh AdrpLdr	Lloh659, Lloh660
	.loh AdrpAdrp	Lloh657, Lloh659
	.loh AdrpLdr	Lloh657, Lloh658
	.loh AdrpLdrGotLdr	Lloh654, Lloh655, Lloh656
	.loh AdrpLdr	Lloh669, Lloh670
	.loh AdrpAdd	Lloh683, Lloh684
	.loh AdrpAdd	Lloh681, Lloh682
	.loh AdrpAdd	Lloh679, Lloh680
	.loh AdrpAdd	Lloh677, Lloh678
	.loh AdrpAdd	Lloh675, Lloh676
	.loh AdrpAdd	Lloh673, Lloh674
	.loh AdrpAdd	Lloh671, Lloh672
	.loh AdrpAdd	Lloh695, Lloh696
	.loh AdrpLdr	Lloh693, Lloh694
	.loh AdrpAdrp	Lloh691, Lloh693
	.loh AdrpLdr	Lloh691, Lloh692
	.loh AdrpAdd	Lloh689, Lloh690
	.loh AdrpAdd	Lloh687, Lloh688
	.loh AdrpAdd	Lloh685, Lloh686
	.loh AdrpLdr	Lloh699, Lloh700
	.loh AdrpLdr	Lloh697, Lloh698
	.loh AdrpLdrGotLdr	Lloh701, Lloh702, Lloh703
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
Lloh704:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh705:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh706:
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
Lloh707:
	adrp	x0, _gLock@PAGE
Lloh708:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp658:
; %bb.4:
Lloh709:
	adrp	x8, _gState@PAGE+16
Lloh710:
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
Lloh711:
	adrp	x1, _gState@PAGE+1584
Lloh712:
	add	x1, x1, _gState@PAGEOFF+1584
	add	x0, sp, #2456
	mov	w3, #640                        ; =0x280
	bl	___memcpy_chk
LBB20_6:
Ltmp659:
Lloh713:
	adrp	x0, _gLock@PAGE
Lloh714:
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
Lloh715:
	adrp	x0, _gLock@PAGE
Lloh716:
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
Lloh717:
	adrp	x21, _gState@PAGE+2224
Lloh718:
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
Lloh719:
	adrp	x8, _gState@PAGE+1576
Lloh720:
	ldr	w8, [x8, _gState@PAGEOFF+1576]
	cmp	w8, #64
	mov	w9, #64                         ; =0x40
	csel	w20, w8, w9, lt
	cmp	w8, #1
	b.lt	LBB20_16
; %bb.15:
	add	w8, w20, w20, lsl #1
	lsl	w2, w8, #3
Lloh721:
	adrp	x1, _gState@PAGE+40
Lloh722:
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
Lloh723:
	adrp	x22, _gState@PAGE+1584
Lloh724:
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
Lloh725:
	adrp	x8, _gState@PAGE+2360
Lloh726:
	add	x8, x8, _gState@PAGEOFF+2360
	ldr	d8, [x8]
	ldp	w22, w23, [x8, #8]
Ltmp666:
Lloh727:
	adrp	x0, _gLock@PAGE
Lloh728:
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
Lloh729:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh730:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh731:
	adrp	x1, l__unnamed_cfstring_.69@PAGE
Lloh732:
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
Lloh733:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh734:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh735:
	adrp	x1, l__unnamed_cfstring_.72@PAGE
Lloh736:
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
Lloh737:
	adrp	x0, l__unnamed_cfstring_.123@PAGE
Lloh738:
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
Lloh739:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh740:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh741:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh742:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp685:
	str	x19, [sp]
Lloh743:
	adrp	x2, l__unnamed_cfstring_.126@PAGE
Lloh744:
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
Lloh745:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh746:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh747:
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
	.loh AdrpLdrGotLdr	Lloh704, Lloh705, Lloh706
	.loh AdrpAdd	Lloh707, Lloh708
	.loh AdrpAdd	Lloh709, Lloh710
	.loh AdrpAdd	Lloh711, Lloh712
	.loh AdrpAdd	Lloh713, Lloh714
	.loh AdrpAdd	Lloh715, Lloh716
	.loh AdrpAdd	Lloh717, Lloh718
	.loh AdrpLdr	Lloh719, Lloh720
	.loh AdrpAdd	Lloh721, Lloh722
	.loh AdrpAdd	Lloh723, Lloh724
	.loh AdrpAdd	Lloh727, Lloh728
	.loh AdrpAdd	Lloh725, Lloh726
	.loh AdrpAdd	Lloh731, Lloh732
	.loh AdrpAdd	Lloh729, Lloh730
	.loh AdrpAdd	Lloh735, Lloh736
	.loh AdrpAdd	Lloh733, Lloh734
	.loh AdrpAdd	Lloh737, Lloh738
	.loh AdrpAdd	Lloh743, Lloh744
	.loh AdrpLdr	Lloh741, Lloh742
	.loh AdrpAdrp	Lloh739, Lloh741
	.loh AdrpLdr	Lloh739, Lloh740
	.loh AdrpLdrGotLdr	Lloh745, Lloh746, Lloh747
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
Ltmp1593:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1593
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
Lloh748:
	adrp	x8, l__unnamed_cfstring_.12@PAGE
Lloh749:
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
Lloh750:
	adrp	x0, _gLock@PAGE
Lloh751:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp701:
; %bb.9:
Lloh752:
	adrp	x8, _gState@PAGE+2424
Lloh753:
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
Lloh754:
	adrp	x9, _gState@PAGE+40
Lloh755:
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
Lloh756:
	adrp	x0, _gLock@PAGE
Lloh757:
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
Lloh758:
	adrp	x0, _gLock@PAGE
Lloh759:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp713:
; %bb.16:
	ldr	w21, [x21, _gState@PAGEOFF+1576]
Ltmp714:
Lloh760:
	adrp	x0, _gLock@PAGE
Lloh761:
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
Lloh762:
	adrp	x0, l__unnamed_cfstring_.135@PAGE
Lloh763:
	add	x0, x0, l__unnamed_cfstring_.135@PAGEOFF
	bl	_rl_log
Ltmp717:
	b	LBB21_36
LBB21_18:
	cbz	x19, LBB21_35
; %bb.19:
	mov	w20, #0                         ; =0x0
Lloh764:
	adrp	x8, l__unnamed_cfstring_.129@PAGE
Lloh765:
	add	x8, x8, l__unnamed_cfstring_.129@PAGEOFF
LBB21_20:
	str	x8, [x19]
	b	LBB21_36
LBB21_21:
	cbz	x19, LBB21_36
; %bb.22:
Lloh766:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh767:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh768:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh769:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp707:
	mov	w8, #64                         ; =0x40
	str	x8, [sp]
Lloh770:
	adrp	x2, l__unnamed_cfstring_.132@PAGE
Lloh771:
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
Lloh772:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh773:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp719:
	str	x20, [sp]
Lloh774:
	adrp	x2, l__unnamed_cfstring_.138@PAGE
Lloh775:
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
Lloh776:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh777:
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
	.loh AdrpAdd	Lloh748, Lloh749
	.loh AdrpAdd	Lloh750, Lloh751
	.loh AdrpAdd	Lloh752, Lloh753
	.loh AdrpAdd	Lloh754, Lloh755
	.loh AdrpAdd	Lloh756, Lloh757
	.loh AdrpAdd	Lloh758, Lloh759
	.loh AdrpAdd	Lloh760, Lloh761
	.loh AdrpAdd	Lloh762, Lloh763
	.loh AdrpAdd	Lloh764, Lloh765
	.loh AdrpAdd	Lloh770, Lloh771
	.loh AdrpLdr	Lloh768, Lloh769
	.loh AdrpAdrp	Lloh766, Lloh768
	.loh AdrpLdr	Lloh766, Lloh767
	.loh AdrpAdd	Lloh774, Lloh775
	.loh AdrpLdr	Lloh772, Lloh773
	.loh AdrpAdd	Lloh776, Lloh777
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
Ltmp1594:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1594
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
Lloh778:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh779:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh780:
	ldr	x8, [x8]
	stur	x8, [x29, #-24]
Lloh781:
	adrp	x0, _gLock@PAGE
Lloh782:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Lloh783:
	adrp	x8, _gState@PAGE+1576
Lloh784:
	ldr	w8, [x8, _gState@PAGEOFF+1576]
	cmp	w8, #64
	mov	w9, #64                         ; =0x40
	csel	w19, w8, w9, lt
	cmp	w8, #1
	b.lt	LBB22_2
; %bb.1:
	add	w8, w19, w19, lsl #1
	lsl	w2, w8, #3
Lloh785:
	adrp	x1, _gState@PAGE+40
Lloh786:
	add	x1, x1, _gState@PAGEOFF+40
	add	x0, sp, #8
	mov	w3, #1536                       ; =0x600
	bl	___memcpy_chk
LBB22_2:
Lloh787:
	adrp	x0, _gLock@PAGE
Lloh788:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	add	x0, sp, #8
	mov	x1, x19
	bl	_tg_circles_json
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh789:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh790:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh791:
	adrp	x1, l__unnamed_cfstring_.69@PAGE
Lloh792:
	add	x1, x1, l__unnamed_cfstring_.69@PAGEOFF
	mov	x2, x19
	bl	_prefs_set
	mov	x0, x19
	bl	_objc_release
	mov	w0, #0                          ; =0x0
	bl	_tg_apply_state
	ldur	x8, [x29, #-24]
Lloh793:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh794:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh795:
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
	.loh AdrpLdr	Lloh783, Lloh784
	.loh AdrpAdd	Lloh781, Lloh782
	.loh AdrpLdrGotLdr	Lloh778, Lloh779, Lloh780
	.loh AdrpAdd	Lloh785, Lloh786
	.loh AdrpLdrGotLdr	Lloh793, Lloh794, Lloh795
	.loh AdrpAdd	Lloh791, Lloh792
	.loh AdrpAdd	Lloh789, Lloh790
	.loh AdrpAdd	Lloh787, Lloh788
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
Lloh796:
	adrp	x8, l__unnamed_cfstring_.12@PAGE
Lloh797:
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
Lloh798:
	adrp	x0, _gLock@PAGE
Lloh799:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp732:
; %bb.9:
	cmn	x20, #1
Lloh800:
	adrp	x8, _gState@PAGE+1576
Lloh801:
	ldr	w8, [x8, _gState@PAGEOFF+1576]
	sxtw	x8, w8
	ccmp	x20, x8, #0, gt
	cset	w21, lt
	b.ge	LBB23_12
; %bb.10:
Lloh802:
	adrp	x8, _gState@PAGE+2424
Lloh803:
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
Lloh804:
	adrp	x8, _gState@PAGE+40
Lloh805:
	add	x8, x8, _gState@PAGEOFF+40
	add	x9, x20, x20, lsl #1
	add	x8, x8, x9, lsl #3
	ldur	q0, [sp, #8]
	str	q0, [x8]
	ldr	x9, [sp, #24]
	str	x9, [x8, #16]
LBB23_12:
Ltmp736:
Lloh806:
	adrp	x0, _gLock@PAGE
Lloh807:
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
Lloh808:
	adrp	x8, l__unnamed_cfstring_.129@PAGE
Lloh809:
	add	x8, x8, l__unnamed_cfstring_.129@PAGEOFF
LBB23_17:
	str	x8, [x19]
	b	LBB23_32
LBB23_18:
	cbz	x19, LBB23_32
; %bb.19:
Lloh810:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh811:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh812:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh813:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp738:
	str	x20, [sp]
Lloh814:
	adrp	x2, l__unnamed_cfstring_.141@PAGE
Lloh815:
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
Lloh816:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh817:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp743:
	str	x20, [sp]
Lloh818:
	adrp	x2, l__unnamed_cfstring_.144@PAGE
Lloh819:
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
Lloh820:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh821:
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
	.loh AdrpAdd	Lloh796, Lloh797
	.loh AdrpAdd	Lloh798, Lloh799
	.loh AdrpLdr	Lloh800, Lloh801
	.loh AdrpAdd	Lloh802, Lloh803
	.loh AdrpAdd	Lloh804, Lloh805
	.loh AdrpAdd	Lloh806, Lloh807
	.loh AdrpAdd	Lloh808, Lloh809
	.loh AdrpAdd	Lloh814, Lloh815
	.loh AdrpLdr	Lloh812, Lloh813
	.loh AdrpAdrp	Lloh810, Lloh812
	.loh AdrpLdr	Lloh810, Lloh811
	.loh AdrpAdd	Lloh818, Lloh819
	.loh AdrpLdr	Lloh816, Lloh817
	.loh AdrpAdd	Lloh820, Lloh821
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
Ltmp1595:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1595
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
Lloh822:
	adrp	x0, _gLock@PAGE
Lloh823:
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
Lloh824:
	adrp	x9, _gState@PAGE
Lloh825:
	add	x9, x9, _gState@PAGEOFF
	mov	w10, #24                        ; =0x18
	umaddl	x9, w11, w10, x9
	add	x9, x9, #40
Lloh826:
	adrp	x10, _gState@PAGE+40
Lloh827:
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
Lloh828:
	adrp	x0, _gLock@PAGE
Lloh829:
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
Lloh830:
	adrp	x0, l__unnamed_cfstring_.147@PAGE
Lloh831:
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
Lloh832:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh833:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh834:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh835:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp764:
	str	x19, [sp]
Lloh836:
	adrp	x2, l__unnamed_cfstring_.150@PAGE
Lloh837:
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
	.loh AdrpAdd	Lloh822, Lloh823
	.loh AdrpAdd	Lloh826, Lloh827
	.loh AdrpAdd	Lloh824, Lloh825
	.loh AdrpAdd	Lloh828, Lloh829
	.loh AdrpAdd	Lloh830, Lloh831
	.loh AdrpAdd	Lloh836, Lloh837
	.loh AdrpLdr	Lloh834, Lloh835
	.loh AdrpAdrp	Lloh832, Lloh834
	.loh AdrpLdr	Lloh832, Lloh833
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
Ltmp1596:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1596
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
Lloh838:
	adrp	x0, _gLock@PAGE
Lloh839:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp775:
; %bb.4:
	adrp	x8, _gState@PAGE+1576
	ldrsw	x19, [x8, _gState@PAGEOFF+1576]
	str	wzr, [x8, _gState@PAGEOFF+1576]
Ltmp776:
Lloh840:
	adrp	x0, _gLock@PAGE
Lloh841:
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
Lloh842:
	adrp	x0, l__unnamed_cfstring_.153@PAGE
Lloh843:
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
Lloh844:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh845:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh846:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh847:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp783:
	str	x19, [sp]
Lloh848:
	adrp	x2, l__unnamed_cfstring_.156@PAGE
Lloh849:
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
	.loh AdrpAdd	Lloh838, Lloh839
	.loh AdrpAdd	Lloh840, Lloh841
	.loh AdrpAdd	Lloh842, Lloh843
	.loh AdrpAdd	Lloh848, Lloh849
	.loh AdrpLdr	Lloh846, Lloh847
	.loh AdrpAdrp	Lloh844, Lloh846
	.loh AdrpLdr	Lloh844, Lloh845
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
Ltmp1597:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1597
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
Lloh850:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh851:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh852:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh853:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp793:
	str	x19, [sp]
Lloh854:
	adrp	x2, l__unnamed_cfstring_.159@PAGE
Lloh855:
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
	tbz	x16, #62, Ltmp1598
	brk	#0xc471
Ltmp1598:
	b	_objc_end_catch
LBB26_8:
Ltmp797:
	mov	x19, x0
	bl	_objc_end_catch
LBB26_9:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh854, Lloh855
	.loh AdrpLdr	Lloh852, Lloh853
	.loh AdrpAdrp	Lloh850, Lloh852
	.loh AdrpLdr	Lloh850, Lloh851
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
Ltmp1599:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1599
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
Lloh856:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh857:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh858:
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB27_3
; %bb.1:
Lloh859:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh860:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh861:
	ldr	w8, [x8]
Lloh862:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh863:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh864:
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
Lloh865:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh866:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
	str	x8, [sp, #3024]
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh867:
	adrp	x21, _g_rl_ready@GOTPAGE
Lloh868:
	ldr	x21, [x21, _g_rl_ready@GOTPAGEOFF]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	w8, [x21]
	cmp	w8, #0
	cset	w2, ne
Lloh869:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh870:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh871:
	adrp	x8, l__unnamed_cfstring_.162@PAGE
Lloh872:
	add	x8, x8, l__unnamed_cfstring_.162@PAGEOFF
Lloh873:
	adrp	x9, l__unnamed_cfstring_@PAGE
Lloh874:
	add	x9, x9, l__unnamed_cfstring_@PAGEOFF
	str	x0, [sp, #3392]
	str	x9, [sp, #3400]
Lloh875:
	adrp	x9, l__unnamed_cfstring_.165@PAGE
Lloh876:
	add	x9, x9, l__unnamed_cfstring_.165@PAGEOFF
	str	x8, [sp, #3032]
	str	x9, [sp, #3040]
Lloh877:
	adrp	x8, l__unnamed_cfstring_.168@PAGE
Lloh878:
	add	x8, x8, l__unnamed_cfstring_.168@PAGEOFF
Lloh879:
	adrp	x9, l__unnamed_cfstring_.171@PAGE
Lloh880:
	add	x9, x9, l__unnamed_cfstring_.171@PAGEOFF
Lloh881:
	adrp	x23, ___kCFBooleanFalse@GOTPAGE
Lloh882:
	ldr	x23, [x23, ___kCFBooleanFalse@GOTPAGEOFF]
	str	x8, [sp, #3408]
	str	x23, [sp, #3416]
Lloh883:
	adrp	x8, l__unnamed_cfstring_.174@PAGE
Lloh884:
	add	x8, x8, l__unnamed_cfstring_.174@PAGEOFF
	str	x9, [sp, #3048]
	str	x8, [sp, #3056]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	w8, [x21]
	cmp	w8, #0
Lloh885:
	adrp	x8, _g_inj_ready@GOTPAGE
Lloh886:
	ldr	x8, [x8, _g_inj_ready@GOTPAGEOFF]
Lloh887:
	ldr	w8, [x8]
	ccmp	w8, #0, #4, ne
	cset	w2, ne
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh888:
	adrp	x8, l__unnamed_cfstring_.177@PAGE
Lloh889:
	add	x8, x8, l__unnamed_cfstring_.177@PAGEOFF
	str	x0, [sp, #3424]
	str	x23, [sp, #3432]
Lloh890:
	adrp	x9, l__unnamed_cfstring_.180@PAGE
Lloh891:
	add	x9, x9, l__unnamed_cfstring_.180@PAGEOFF
	str	x8, [sp, #3064]
	str	x9, [sp, #3072]
Lloh892:
	adrp	x8, l__unnamed_cfstring_.183@PAGE
Lloh893:
	add	x8, x8, l__unnamed_cfstring_.183@PAGEOFF
Lloh894:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh895:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
	str	x23, [sp, #3440]
	str	x9, [sp, #3448]
Lloh896:
	adrp	x9, l__unnamed_cfstring_.186@PAGE
Lloh897:
	add	x9, x9, l__unnamed_cfstring_.186@PAGEOFF
	str	x8, [sp, #3080]
	str	x9, [sp, #3088]
Lloh898:
	adrp	x8, l__unnamed_cfstring_.189@PAGE
Lloh899:
	add	x8, x8, l__unnamed_cfstring_.189@PAGEOFF
Lloh900:
	adrp	x9, l__unnamed_cfstring_.192@PAGE
Lloh901:
	add	x9, x9, l__unnamed_cfstring_.192@PAGEOFF
	str	x8, [sp, #3456]
	str	x23, [sp, #3464]
Lloh902:
	adrp	x8, l__unnamed_cfstring_.86@PAGE
Lloh903:
	add	x8, x8, l__unnamed_cfstring_.86@PAGEOFF
	str	x9, [sp, #3096]
	str	x8, [sp, #3104]
Lloh904:
	adrp	x8, l__unnamed_cfstring_.195@PAGE
Lloh905:
	add	x8, x8, l__unnamed_cfstring_.195@PAGEOFF
Lloh906:
	adrp	x9, l__unnamed_nsconstantintegernumber_@PAGE
Lloh907:
	add	x9, x9, l__unnamed_nsconstantintegernumber_@PAGEOFF
	str	x23, [sp, #3472]
	str	x9, [sp, #3480]
Lloh908:
	adrp	x9, l__unnamed_cfstring_.199@PAGE
Lloh909:
	add	x9, x9, l__unnamed_cfstring_.199@PAGEOFF
	str	x8, [sp, #3112]
	str	x9, [sp, #3120]
Lloh910:
	adrp	x8, l__unnamed_nsconstantintegernumber_.201@PAGE
Lloh911:
	add	x8, x8, l__unnamed_nsconstantintegernumber_.201@PAGEOFF
Lloh912:
	adrp	x9, l__unnamed_cfstring_.204@PAGE
Lloh913:
	add	x9, x9, l__unnamed_cfstring_.204@PAGEOFF
Lloh914:
	adrp	x10, l__unnamed_nsconstantintegernumber_.206@PAGE
Lloh915:
	add	x10, x10, l__unnamed_nsconstantintegernumber_.206@PAGEOFF
	str	x8, [sp, #3488]
	str	x10, [sp, #3496]
Lloh916:
	adrp	x10, l__unnamed_cfstring_.209@PAGE
Lloh917:
	add	x10, x10, l__unnamed_cfstring_.209@PAGEOFF
	str	x9, [sp, #3128]
	str	x10, [sp, #3136]
Lloh918:
	adrp	x9, l__unnamed_cfstring_.212@PAGE
Lloh919:
	add	x9, x9, l__unnamed_cfstring_.212@PAGEOFF
Lloh920:
	adrp	x25, l__unnamed_nsconstantintegernumber_.214@PAGE
Lloh921:
	add	x25, x25, l__unnamed_nsconstantintegernumber_.214@PAGEOFF
	str	x8, [sp, #3504]
	str	x25, [sp, #3512]
Lloh922:
	adrp	x8, l__unnamed_cfstring_.217@PAGE
Lloh923:
	add	x8, x8, l__unnamed_cfstring_.217@PAGEOFF
	str	x9, [sp, #3144]
	str	x8, [sp, #3152]
Lloh924:
	adrp	x8, l__unnamed_cfstring_.220@PAGE
Lloh925:
	add	x8, x8, l__unnamed_cfstring_.220@PAGEOFF
	str	x25, [sp, #3520]
	str	x25, [sp, #3528]
Lloh926:
	adrp	x9, l__unnamed_cfstring_.223@PAGE
Lloh927:
	add	x9, x9, l__unnamed_cfstring_.223@PAGEOFF
	str	x8, [sp, #3160]
	str	x9, [sp, #3168]
Lloh928:
	adrp	x8, l__unnamed_cfstring_.226@PAGE
Lloh929:
	add	x8, x8, l__unnamed_cfstring_.226@PAGEOFF
	str	x25, [sp, #3536]
	str	x25, [sp, #3544]
Lloh930:
	adrp	x9, l__unnamed_cfstring_.229@PAGE
Lloh931:
	add	x9, x9, l__unnamed_cfstring_.229@PAGEOFF
	str	x8, [sp, #3176]
	str	x9, [sp, #3184]
Lloh932:
	adrp	x8, l__unnamed_cfstring_.232@PAGE
Lloh933:
	add	x8, x8, l__unnamed_cfstring_.232@PAGEOFF
	str	x23, [sp, #3552]
	str	x23, [sp, #3560]
Lloh934:
	adrp	x9, l__unnamed_cfstring_.235@PAGE
Lloh935:
	add	x9, x9, l__unnamed_cfstring_.235@PAGEOFF
	str	x8, [sp, #3192]
	str	x9, [sp, #3200]
Lloh936:
	adrp	x8, l__unnamed_cfstring_.238@PAGE
Lloh937:
	add	x8, x8, l__unnamed_cfstring_.238@PAGEOFF
	str	x8, [sp, #3568]
Lloh938:
	adrp	x8, l__unnamed_cfstring_.241@PAGE
Lloh939:
	add	x8, x8, l__unnamed_cfstring_.241@PAGEOFF
	str	x8, [sp, #3208]
Lloh940:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh941:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh942:
	ldr	d8, [x8]
	fmov	d0, #12.00000000
	fadd	d0, d8, d0
Lloh943:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.243@PAGE
Lloh944:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.243@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #3576]
Lloh945:
	adrp	x8, l__unnamed_cfstring_.246@PAGE
Lloh946:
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
Lloh947:
	adrp	x8, l__unnamed_cfstring_.39@PAGE
Lloh948:
	add	x8, x8, l__unnamed_cfstring_.39@PAGEOFF
	str	x0, [sp, #3584]
	str	x8, [sp, #3592]
Lloh949:
	adrp	x8, l__unnamed_cfstring_.249@PAGE
Lloh950:
	add	x8, x8, l__unnamed_cfstring_.249@PAGEOFF
Lloh951:
	adrp	x9, l__unnamed_cfstring_.252@PAGE
Lloh952:
	add	x9, x9, l__unnamed_cfstring_.252@PAGEOFF
	str	x8, [sp, #3224]
	str	x9, [sp, #3232]
Lloh953:
	adrp	x8, l__unnamed_cfstring_.255@PAGE
Lloh954:
	add	x8, x8, l__unnamed_cfstring_.255@PAGEOFF
Lloh955:
	adrp	x9, l__unnamed_cfstring_.258@PAGE
Lloh956:
	add	x9, x9, l__unnamed_cfstring_.258@PAGEOFF
	str	x25, [sp, #3600]
	str	x25, [sp, #3608]
	str	x8, [sp, #3240]
	str	x9, [sp, #3248]
Lloh957:
	adrp	x8, l__unnamed_cfstring_.261@PAGE
Lloh958:
	add	x8, x8, l__unnamed_cfstring_.261@PAGEOFF
	str	x25, [sp, #3616]
	str	x25, [sp, #3624]
Lloh959:
	adrp	x9, l__unnamed_cfstring_.264@PAGE
Lloh960:
	add	x9, x9, l__unnamed_cfstring_.264@PAGEOFF
Lloh961:
	adrp	x10, l__unnamed_cfstring_.267@PAGE
Lloh962:
	add	x10, x10, l__unnamed_cfstring_.267@PAGEOFF
	str	x8, [sp, #3256]
	str	x9, [sp, #3264]
	str	x25, [sp, #3632]
	str	x23, [sp, #3640]
Lloh963:
	adrp	x8, l__unnamed_cfstring_.270@PAGE
Lloh964:
	add	x8, x8, l__unnamed_cfstring_.270@PAGEOFF
	str	x10, [sp, #3272]
	str	x8, [sp, #3280]
Lloh965:
	adrp	x8, l__unnamed_cfstring_.273@PAGE
Lloh966:
	add	x8, x8, l__unnamed_cfstring_.273@PAGEOFF
Lloh967:
	adrp	x9, l__unnamed_cfstring_.276@PAGE
Lloh968:
	add	x9, x9, l__unnamed_cfstring_.276@PAGEOFF
	str	x25, [sp, #3648]
	str	x25, [sp, #3656]
	str	x8, [sp, #3288]
	str	x9, [sp, #3296]
Lloh969:
	adrp	x8, l__unnamed_cfstring_.279@PAGE
Lloh970:
	add	x8, x8, l__unnamed_cfstring_.279@PAGEOFF
	str	x25, [sp, #3664]
	str	x25, [sp, #3672]
Lloh971:
	adrp	x9, l__unnamed_cfstring_.69@PAGE
Lloh972:
	add	x9, x9, l__unnamed_cfstring_.69@PAGEOFF
Lloh973:
	adrp	x10, ___NSArray0__struct@GOTPAGE
Lloh974:
	ldr	x10, [x10, ___NSArray0__struct@GOTPAGEOFF]
	str	x8, [sp, #3304]
	str	x9, [sp, #3312]
Lloh975:
	adrp	x8, l__unnamed_cfstring_.282@PAGE
Lloh976:
	add	x8, x8, l__unnamed_cfstring_.282@PAGEOFF
Lloh977:
	adrp	x9, l__unnamed_cfstring_.285@PAGE
Lloh978:
	add	x9, x9, l__unnamed_cfstring_.285@PAGEOFF
	str	x8, [sp, #3320]
	str	x9, [sp, #3328]
Lloh979:
	adrp	x8, l__unnamed_nsdictionary_.292@PAGE
Lloh980:
	add	x8, x8, l__unnamed_nsdictionary_.292@PAGEOFF
Lloh981:
	adrp	x9, l__unnamed_cfstring_.295@PAGE
Lloh982:
	add	x9, x9, l__unnamed_cfstring_.295@PAGEOFF
	str	x10, [sp, #3680]
	str	x25, [sp, #3688]
	str	x8, [sp, #3696]
	str	x10, [sp, #3704]
Lloh983:
	adrp	x8, l__unnamed_cfstring_.298@PAGE
Lloh984:
	add	x8, x8, l__unnamed_cfstring_.298@PAGEOFF
	str	x9, [sp, #3336]
	str	x8, [sp, #3344]
Lloh985:
	adrp	x8, l__unnamed_cfstring_.301@PAGE
Lloh986:
	add	x8, x8, l__unnamed_cfstring_.301@PAGEOFF
Lloh987:
	adrp	x9, l__unnamed_cfstring_.12@PAGE
Lloh988:
	add	x9, x9, l__unnamed_cfstring_.12@PAGEOFF
	str	x23, [sp, #3712]
	str	x9, [sp, #3720]
Lloh989:
	adrp	x9, l__unnamed_cfstring_.304@PAGE
Lloh990:
	add	x9, x9, l__unnamed_cfstring_.304@PAGEOFF
Lloh991:
	adrp	x10, l__unnamed_cfstring_.307@PAGE
Lloh992:
	add	x10, x10, l__unnamed_cfstring_.307@PAGEOFF
	str	x8, [sp, #3352]
	str	x9, [sp, #3360]
	str	x25, [sp, #3728]
	str	x23, [sp, #3736]
Lloh993:
	adrp	x8, l__unnamed_cfstring_.310@PAGE
Lloh994:
	add	x8, x8, l__unnamed_cfstring_.310@PAGEOFF
	str	x10, [sp, #3368]
	str	x8, [sp, #3376]
Lloh995:
	adrp	x8, l__unnamed_cfstring_.313@PAGE
Lloh996:
	add	x8, x8, l__unnamed_cfstring_.313@PAGEOFF
	str	x8, [sp, #3384]
Lloh997:
	adrp	x8, l__unnamed_nsdictionary_.323@PAGE
Lloh998:
	add	x8, x8, l__unnamed_nsdictionary_.323@PAGEOFF
	str	x23, [sp, #3744]
	str	x8, [sp, #3752]
Lloh999:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1000:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1001:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1002:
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
	b	LBB27_209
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
Lloh1003:
	adrp	x0, _gLock@PAGE
Lloh1004:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp820:
; %bb.14:
Lloh1005:
	adrp	x8, _gState@PAGE
Lloh1006:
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
Lloh1007:
	adrp	x1, _gState@PAGE+40
Lloh1008:
	add	x1, x1, _gState@PAGEOFF+40
	add	x0, sp, #1488
	mov	w3, #1536                       ; =0x600
	bl	___memcpy_chk
LBB27_16:
Lloh1009:
	adrp	x8, _gState@PAGE+2352
Lloh1010:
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
Lloh1011:
	adrp	x20, _gState@PAGE+1584
Lloh1012:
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
Lloh1013:
	adrp	x8, _gPointCount@PAGE
Lloh1014:
	ldr	w8, [x8, _gPointCount@PAGEOFF]
	str	w8, [sp, #100]                  ; 4-byte Folded Spill
Ltmp821:
Lloh1015:
	adrp	x0, _gLock@PAGE
Lloh1016:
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
Lloh1017:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGE
Lloh1018:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGEOFF]
Lloh1019:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.326@PAGE
Lloh1020:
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
Lloh1021:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh1022:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Lloh1023:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.243@PAGE
Lloh1024:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.243@PAGEOFF]
Lloh1025:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1026:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
	stp	x8, x9, [sp, #224]              ; 16-byte Folded Spill
Lloh1027:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.340@PAGE
Lloh1028:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	add	x8, sp, #1488
	add	x21, x8, #16
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
LBB27_24:                               ; =>This Inner Loop Header: Depth=1
Lloh1029:
	adrp	x8, l__unnamed_cfstring_.329@PAGE
Lloh1030:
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
Lloh1031:
	adrp	x8, l__unnamed_cfstring_.332@PAGE
Lloh1032:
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
Lloh1033:
	adrp	x8, l__unnamed_cfstring_.335@PAGE
Lloh1034:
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
Lloh1035:
	adrp	x8, l__unnamed_cfstring_.338@PAGE
Lloh1036:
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
Lloh1037:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1038:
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
Lloh1039:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGE
Lloh1040:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGEOFF]
Ltmp853:
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]                  ; 8-byte Folded Spill
Ltmp854:
; %bb.37:
Lloh1041:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.243@PAGE
Lloh1042:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.243@PAGEOFF]
	str	x8, [sp, #224]                  ; 8-byte Folded Spill
	ldr	w8, [sp, #216]                  ; 4-byte Folded Reload
	cmp	w8, #1
	b.lt	LBB27_61
; %bb.38:
	mov	x28, #0                         ; =0x0
Lloh1043:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh1044:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
	str	x8, [sp, #232]                  ; 8-byte Folded Spill
Lloh1045:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1046:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
	add	x8, sp, #848
	add	x24, x8, #16
Lloh1047:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.340@PAGE
Lloh1048:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	stp	x8, x9, [sp, #152]              ; 16-byte Folded Spill
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
LBB27_39:                               ; =>This Inner Loop Header: Depth=1
Lloh1049:
	adrp	x8, l__unnamed_cfstring_.329@PAGE
Lloh1050:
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
Lloh1051:
	adrp	x8, l__unnamed_cfstring_.343@PAGE
Lloh1052:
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
Lloh1053:
	adrp	x8, l__unnamed_cfstring_.332@PAGE
Lloh1054:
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
Lloh1055:
	adrp	x8, l__unnamed_cfstring_.335@PAGE
Lloh1056:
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
Lloh1057:
	adrp	x8, l__unnamed_cfstring_.338@PAGE
Lloh1058:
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
Lloh1059:
	adrp	x8, l__unnamed_cfstring_.346@PAGE
Lloh1060:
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
Lloh1061:
	adrp	x8, l__unnamed_cfstring_.349@PAGE
Lloh1062:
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
Lloh1063:
	adrp	x8, l__unnamed_cfstring_.106@PAGE
Lloh1064:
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
Lloh1065:
	adrp	x8, l__unnamed_cfstring_.352@PAGE
Lloh1066:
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
Lloh1067:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1068:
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
Lloh1069:
	adrp	x8, l__unnamed_cfstring_.189@PAGE
Lloh1070:
	add	x8, x8, l__unnamed_cfstring_.189@PAGEOFF
Lloh1071:
	adrp	x9, l__unnamed_cfstring_.355@PAGE
Lloh1072:
	add	x9, x9, l__unnamed_cfstring_.355@PAGEOFF
	ldr	w10, [sp, #144]                 ; 4-byte Folded Reload
	cmp	w10, #1
	csel	x8, x9, x8, eq
Lloh1073:
	adrp	x9, l__unnamed_cfstring_.86@PAGE
Lloh1074:
	add	x9, x9, l__unnamed_cfstring_.86@PAGEOFF
	cmp	w10, #2
	csel	x0, x9, x8, eq
	str	x0, [sp, #232]                  ; 8-byte Folded Spill
	bl	_objc_retain
Lloh1075:
	adrp	x8, l__unnamed_cfstring_.288@PAGE
Lloh1076:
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
Lloh1077:
	adrp	x8, l__unnamed_cfstring_.95@PAGE
Lloh1078:
	add	x8, x8, l__unnamed_cfstring_.95@PAGEOFF
	str	x8, [sp, #456]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1079:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh1080:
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
Lloh1081:
	adrp	x8, l__unnamed_cfstring_.106@PAGE
Lloh1082:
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
Lloh1083:
	adrp	x8, l__unnamed_cfstring_.103@PAGE
Lloh1084:
	add	x8, x8, l__unnamed_cfstring_.103@PAGEOFF
	str	x8, [sp, #472]
	ldr	x8, [sp, #192]                  ; 8-byte Folded Reload
	stp	x0, x8, [sp, #496]
Lloh1085:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1086:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1087:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1088:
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
Lloh1089:
	adrp	x8, l__unnamed_cfstring_.39@PAGE
Lloh1090:
	add	x8, x8, l__unnamed_cfstring_.39@PAGEOFF
Lloh1091:
	adrp	x9, l__unnamed_cfstring_.36@PAGE
Lloh1092:
	add	x9, x9, l__unnamed_cfstring_.36@PAGEOFF
	ldr	w10, [sp, #128]                 ; 4-byte Folded Reload
	cmp	w10, #1
	csel	x0, x9, x8, eq
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
	bl	_objc_retain
Lloh1093:
	adrp	x8, _gRingLayers@PAGE
Lloh1094:
	ldr	x0, [x8, _gRingLayers@PAGEOFF]
	cbz	x0, LBB27_71
; %bb.69:
Lloh1095:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.357@PAGE
Lloh1096:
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
Lloh1097:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.358@PAGE
Lloh1098:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.358@PAGEOFF]
Lloh1099:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.360@PAGE
Lloh1100:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.360@PAGEOFF]
Ltmp917:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp918:
; %bb.73:
	mov	x24, x0
Lloh1101:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.362@PAGE
Lloh1102:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.362@PAGEOFF]
Ltmp919:
Lloh1103:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh1104:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh1105:
	adrp	x3, l__unnamed_cfstring_.57@PAGE
Lloh1106:
	add	x3, x3, l__unnamed_cfstring_.57@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
Ltmp920:
; %bb.74:
Ltmp921:
Lloh1107:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh1108:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
Lloh1109:
	adrp	x3, l__unnamed_cfstring_.162@PAGE
Lloh1110:
	add	x3, x3, l__unnamed_cfstring_.162@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	bl	_objc_msgSend
Ltmp922:
; %bb.75:
Ltmp923:
Lloh1111:
	adrp	x2, l__unnamed_cfstring_.168@PAGE
Lloh1112:
	add	x2, x2, l__unnamed_cfstring_.168@PAGEOFF
Lloh1113:
	adrp	x3, l__unnamed_cfstring_.165@PAGE
Lloh1114:
	add	x3, x3, l__unnamed_cfstring_.165@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	bl	_objc_msgSend
Ltmp924:
; %bb.76:
Ltmp925:
Lloh1115:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh1116:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh1117:
	adrp	x3, l__unnamed_cfstring_.171@PAGE
Lloh1118:
	add	x3, x3, l__unnamed_cfstring_.171@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	bl	_objc_msgSend
Ltmp926:
; %bb.77:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1119:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1120:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1121:
	ldr	w8, [x8]
	cmp	w8, #0
Lloh1122:
	adrp	x8, _g_inj_ready@GOTPAGE
Lloh1123:
	ldr	x8, [x8, _g_inj_ready@GOTPAGEOFF]
Lloh1124:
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
Lloh1125:
	adrp	x3, l__unnamed_cfstring_.174@PAGE
Lloh1126:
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
Lloh1127:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh1128:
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
Lloh1129:
	adrp	x3, l__unnamed_cfstring_.177@PAGE
Lloh1130:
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
Lloh1131:
	adrp	x3, l__unnamed_cfstring_.180@PAGE
Lloh1132:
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
Lloh1133:
	adrp	x3, l__unnamed_cfstring_.183@PAGE
Lloh1134:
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
Lloh1135:
	adrp	x3, l__unnamed_cfstring_.195@PAGE
Lloh1136:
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
Lloh1137:
	adrp	x3, l__unnamed_cfstring_.199@PAGE
Lloh1138:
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
Lloh1139:
	adrp	x3, l__unnamed_cfstring_.204@PAGE
Lloh1140:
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
Lloh1141:
	adrp	x3, l__unnamed_cfstring_.209@PAGE
Lloh1142:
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
Lloh1143:
	adrp	x3, l__unnamed_cfstring_.186@PAGE
Lloh1144:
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
Lloh1145:
	adrp	x25, l__unnamed_cfstring_.192@PAGE
Lloh1146:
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
Lloh1147:
	adrp	x3, l__unnamed_cfstring_.86@PAGE
Lloh1148:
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
Lloh1149:
	adrp	x3, l__unnamed_cfstring_.212@PAGE
Lloh1150:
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
Lloh1151:
	adrp	x3, l__unnamed_cfstring_.217@PAGE
Lloh1152:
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
Lloh1153:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.114@PAGE
Lloh1154:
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
Lloh1155:
	adrp	x3, l__unnamed_cfstring_.220@PAGE
Lloh1156:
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
Lloh1157:
	adrp	x3, l__unnamed_cfstring_.223@PAGE
Lloh1158:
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
Lloh1159:
	adrp	x3, l__unnamed_cfstring_.226@PAGE
Lloh1160:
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
Lloh1161:
	adrp	x3, l__unnamed_cfstring_.229@PAGE
Lloh1162:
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
Lloh1163:
	adrp	x8, _gWin@PAGE
Lloh1164:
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
Lloh1165:
	adrp	x3, l__unnamed_cfstring_.232@PAGE
Lloh1166:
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
Lloh1167:
	adrp	x2, l__unnamed_cfstring_.238@PAGE
Lloh1168:
	add	x2, x2, l__unnamed_cfstring_.238@PAGEOFF
Lloh1169:
	adrp	x3, l__unnamed_cfstring_.235@PAGE
Lloh1170:
	add	x3, x3, l__unnamed_cfstring_.235@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1032:
; %bb.130:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1171:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh1172:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh1173:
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
Lloh1174:
	adrp	x3, l__unnamed_cfstring_.241@PAGE
Lloh1175:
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
Lloh1176:
	adrp	x3, l__unnamed_cfstring_.246@PAGE
Lloh1177:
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
Lloh1178:
	adrp	x3, l__unnamed_cfstring_.249@PAGE
Lloh1179:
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
Lloh1180:
	adrp	x3, l__unnamed_cfstring_.252@PAGE
Lloh1181:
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
Lloh1182:
	adrp	x3, l__unnamed_cfstring_.255@PAGE
Lloh1183:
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
Lloh1184:
	adrp	x3, l__unnamed_cfstring_.258@PAGE
Lloh1185:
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
Lloh1186:
	adrp	x3, l__unnamed_cfstring_.261@PAGE
Lloh1187:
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
Lloh1188:
	adrp	x3, l__unnamed_cfstring_.264@PAGE
Lloh1189:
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
Lloh1190:
	adrp	x3, l__unnamed_cfstring_.267@PAGE
Lloh1191:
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
Lloh1192:
	adrp	x3, l__unnamed_cfstring_.270@PAGE
Lloh1193:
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
Lloh1194:
	adrp	x3, l__unnamed_cfstring_.273@PAGE
Lloh1195:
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
Lloh1196:
	adrp	x3, l__unnamed_cfstring_.276@PAGE
Lloh1197:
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
Lloh1198:
	adrp	x3, l__unnamed_cfstring_.279@PAGE
Lloh1199:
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
Lloh1200:
	adrp	x3, l__unnamed_cfstring_.69@PAGE
Lloh1201:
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
Lloh1202:
	adrp	x3, l__unnamed_cfstring_.282@PAGE
Lloh1203:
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
Lloh1204:
	adrp	x3, l__unnamed_cfstring_.285@PAGE
Lloh1205:
	add	x3, x3, l__unnamed_cfstring_.285@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	ldr	x2, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1116:
; %bb.172:
Ltmp1117:
Lloh1206:
	adrp	x3, l__unnamed_cfstring_.295@PAGE
Lloh1207:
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
Lloh1208:
	adrp	x3, l__unnamed_cfstring_.298@PAGE
Lloh1209:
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
Lloh1210:
	adrp	x8, _gLastError@PAGE
Lloh1211:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh1212:
	adrp	x9, l__unnamed_cfstring_.365@PAGE
Lloh1213:
	add	x9, x9, l__unnamed_cfstring_.365@PAGEOFF
	cmp	x8, #0
	csel	x2, x9, x8, eq
Ltmp1125:
Lloh1214:
	adrp	x3, l__unnamed_cfstring_.301@PAGE
Lloh1215:
	add	x3, x3, l__unnamed_cfstring_.301@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1126:
; %bb.177:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1216:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.367@PAGE
Lloh1217:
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
Lloh1218:
	adrp	x3, l__unnamed_cfstring_.304@PAGE
Lloh1219:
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
Lloh1220:
	adrp	x3, l__unnamed_cfstring_.307@PAGE
Lloh1221:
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
Lloh1222:
	adrp	x3, l__unnamed_cfstring_.310@PAGE
Lloh1223:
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
Ltmp1145:
Lloh1224:
	adrp	x2, l__unnamed_cfstring_.370@PAGE
Lloh1225:
	add	x2, x2, l__unnamed_cfstring_.370@PAGEOFF
Lloh1226:
	adrp	x3, l__unnamed_cfstring_.373@PAGE
Lloh1227:
	add	x3, x3, l__unnamed_cfstring_.373@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1146:
; %bb.187:
Lloh1228:
	adrp	x8, l__unnamed_cfstring_.376@PAGE
Lloh1229:
	add	x8, x8, l__unnamed_cfstring_.376@PAGEOFF
	str	x8, [sp, #320]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1230:
	adrp	x8, _gDetectRawDevice@PAGE
Lloh1231:
	ldr	w2, [x8, _gDetectRawDevice@PAGEOFF]
Ltmp1147:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1148:
; %bb.188:
	mov	x22, x0
	str	x0, [sp, #384]
Lloh1232:
	adrp	x8, l__unnamed_cfstring_.379@PAGE
Lloh1233:
	add	x8, x8, l__unnamed_cfstring_.379@PAGEOFF
	str	x8, [sp, #328]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1234:
	adrp	x8, _gDetectRawUI@PAGE
Lloh1235:
	ldr	w2, [x8, _gDetectRawUI@PAGEOFF]
Ltmp1149:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1150:
; %bb.189:
	mov	x19, x0
	str	x0, [sp, #392]
Lloh1236:
	adrp	x8, l__unnamed_cfstring_.382@PAGE
Lloh1237:
	add	x8, x8, l__unnamed_cfstring_.382@PAGEOFF
	str	x8, [sp, #336]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1238:
	adrp	x8, _gDetectRawScene@PAGE
Lloh1239:
	ldr	w2, [x8, _gDetectRawScene@PAGEOFF]
Ltmp1151:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1152:
; %bb.190:
	mov	x21, x0
	str	x0, [sp, #400]
	str	x25, [sp, #344]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1240:
	adrp	x8, _gDetectRawActive@PAGE
Lloh1241:
	ldr	w2, [x8, _gDetectRawActive@PAGEOFF]
Ltmp1153:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1154:
; %bb.191:
	mov	x23, x0
	str	x0, [sp, #408]
Lloh1242:
	adrp	x8, l__unnamed_cfstring_.385@PAGE
Lloh1243:
	add	x8, x8, l__unnamed_cfstring_.385@PAGEOFF
	str	x8, [sp, #352]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1244:
	adrp	x8, _gDetectRawFBS@PAGE
Lloh1245:
	ldr	w2, [x8, _gDetectRawFBS@PAGEOFF]
Ltmp1155:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1156:
; %bb.192:
	mov	x25, x0
	str	x0, [sp, #416]
Lloh1246:
	adrp	x8, l__unnamed_cfstring_.252@PAGE
Lloh1247:
	add	x8, x8, l__unnamed_cfstring_.252@PAGEOFF
	str	x8, [sp, #360]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1248:
	adrp	x8, _gDetectedRotation@PAGE
Lloh1249:
	ldr	w2, [x8, _gDetectedRotation@PAGEOFF]
Ltmp1157:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1158:
; %bb.193:
	mov	x28, x0
Lloh1250:
	adrp	x8, l__unnamed_cfstring_.316@PAGE
Lloh1251:
	add	x8, x8, l__unnamed_cfstring_.316@PAGEOFF
Lloh1252:
	adrp	x9, _gRotationSource@PAGE
Lloh1253:
	ldr	x9, [x9, _gRotationSource@PAGEOFF]
Lloh1254:
	adrp	x10, l__unnamed_cfstring_.9@PAGE
Lloh1255:
	add	x10, x10, l__unnamed_cfstring_.9@PAGEOFF
	cmp	x9, #0
	csel	x9, x10, x9, eq
	stp	x0, x9, [sp, #424]
Lloh1256:
	adrp	x9, l__unnamed_cfstring_.319@PAGE
Lloh1257:
	add	x9, x9, l__unnamed_cfstring_.319@PAGEOFF
	stp	x8, x9, [sp, #368]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1159:
	mov	x1, x27
	ldr	w2, [sp, #140]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1160:
; %bb.194:
	mov	x27, x0
	str	x0, [sp, #440]
Lloh1258:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1259:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Ltmp1161:
	add	x2, sp, #384
	add	x3, sp, #320
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	mov	w4, #8                          ; =0x8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1162:
; %bb.195:
Ltmp1163:
	mov	x26, x0
Lloh1260:
	adrp	x3, l__unnamed_cfstring_.313@PAGE
Lloh1261:
	add	x3, x3, l__unnamed_cfstring_.313@PAGEOFF
	mov	x0, x24
	mov	x1, x20
	mov	x2, x26
	bl	_objc_msgSend
Ltmp1164:
; %bb.196:
Ltmp1179:
	mov	x0, x26
	bl	_objc_release
Ltmp1180:
; %bb.197:
Ltmp1181:
	mov	x0, x27
	bl	_objc_release
Ltmp1182:
; %bb.198:
Ltmp1183:
	mov	x0, x28
	bl	_objc_release
Ltmp1184:
; %bb.199:
Ltmp1185:
	mov	x0, x25
	bl	_objc_release
Ltmp1186:
; %bb.200:
Ltmp1187:
	mov	x0, x23
	bl	_objc_release
Ltmp1188:
; %bb.201:
Ltmp1189:
	mov	x0, x21
	bl	_objc_release
Ltmp1190:
; %bb.202:
Ltmp1191:
	mov	x0, x19
	bl	_objc_release
Ltmp1192:
; %bb.203:
Ltmp1193:
	mov	x0, x22
	bl	_objc_release
Ltmp1194:
; %bb.204:
Ltmp1195:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1196:
; %bb.205:
Ltmp1197:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1198:
; %bb.206:
Ltmp1199:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1200:
; %bb.207:
Ltmp1201:
	ldr	x0, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1202:
; %bb.208:
Ltmp1203:
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1204:
LBB27_209:
	ldur	x8, [x29, #-160]
Lloh1262:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1263:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1264:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB27_211
; %bb.210:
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
	tbz	x16, #62, Ltmp1600
	brk	#0xc471
Ltmp1600:
	b	_objc_autoreleaseReturnValue
LBB27_211:
	bl	___stack_chk_fail
LBB27_212:
Ltmp916:
	b	LBB27_221
LBB27_213:
Ltmp855:
	b	LBB27_221
LBB27_214:
Ltmp829:
	b	LBB27_221
LBB27_215:
Ltmp826:
	b	LBB27_221
LBB27_216:
Ltmp823:
	b	LBB27_221
LBB27_217:
Ltmp818:
	mov	x19, x0
	cbnz	w1, LBB27_224
	b	LBB27_234
LBB27_218:
Ltmp907:
	b	LBB27_221
LBB27_219:
Ltmp1165:
	b	LBB27_223
LBB27_220:
Ltmp842:
LBB27_221:
	mov	x19, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
	b	LBB27_224
LBB27_222:
Ltmp878:
LBB27_223:
	mov	x19, x0
LBB27_224:
	cmp	w1, #1
	b.ne	LBB27_234
; %bb.225:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1265:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh1266:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh1267:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1268:
	ldr	x9, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1269:
	adrp	x10, l__unnamed_cfstring_.162@PAGE
Lloh1270:
	add	x10, x10, l__unnamed_cfstring_.162@PAGEOFF
	stp	x8, x10, [sp, #240]
Lloh1271:
	adrp	x8, l__unnamed_cfstring_@PAGE
Lloh1272:
	add	x8, x8, l__unnamed_cfstring_@PAGEOFF
Lloh1273:
	adrp	x10, l__unnamed_cfstring_.171@PAGE
Lloh1274:
	add	x10, x10, l__unnamed_cfstring_.171@PAGEOFF
	stp	x9, x8, [sp, #280]
Lloh1275:
	adrp	x8, ___kCFBooleanTrue@GOTPAGE
Lloh1276:
	ldr	x8, [x8, ___kCFBooleanTrue@GOTPAGEOFF]
	str	x8, [sp, #296]
Lloh1277:
	adrp	x8, l__unnamed_cfstring_.60@PAGE
Lloh1278:
	add	x8, x8, l__unnamed_cfstring_.60@PAGEOFF
	stp	x10, x8, [sp, #256]
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1279:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1280:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1166:
	str	x19, [sp]
Lloh1281:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh1282:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1167:
; %bb.226:
	mov	x20, x0
	str	x0, [sp, #304]
Lloh1283:
	adrp	x8, l__unnamed_cfstring_.301@PAGE
Lloh1284:
	add	x8, x8, l__unnamed_cfstring_.301@PAGEOFF
	str	x8, [sp, #272]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp1168:
	str	x19, [sp]
Lloh1285:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh1286:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1169:
; %bb.227:
	mov	x21, x0
	str	x0, [sp, #312]
Lloh1287:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1288:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1289:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1290:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp1170:
	add	x2, sp, #280
	add	x3, sp, #240
	mov	w4, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1171:
; %bb.228:
Ltmp1173:
	mov	x24, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1174:
; %bb.229:
Ltmp1175:
	mov	x0, x20
	bl	_objc_release
Ltmp1176:
; %bb.230:
Ltmp1177:
	mov	x0, x19
	bl	_objc_release
Ltmp1178:
; %bb.231:
	bl	_objc_end_catch
	b	LBB27_209
LBB27_232:
Ltmp1172:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB27_234
LBB27_233:
Ltmp1205:
	mov	x19, x0
LBB27_234:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh856, Lloh857, Lloh858
	.loh AdrpLdrGotLdr	Lloh862, Lloh863, Lloh864
	.loh AdrpLdrGotLdr	Lloh859, Lloh860, Lloh861
	.loh AdrpLdr	Lloh1001, Lloh1002
	.loh AdrpAdrp	Lloh999, Lloh1001
	.loh AdrpLdr	Lloh999, Lloh1000
	.loh AdrpAdd	Lloh997, Lloh998
	.loh AdrpAdd	Lloh995, Lloh996
	.loh AdrpAdd	Lloh993, Lloh994
	.loh AdrpAdd	Lloh991, Lloh992
	.loh AdrpAdd	Lloh989, Lloh990
	.loh AdrpAdd	Lloh987, Lloh988
	.loh AdrpAdd	Lloh985, Lloh986
	.loh AdrpAdd	Lloh983, Lloh984
	.loh AdrpAdd	Lloh981, Lloh982
	.loh AdrpAdd	Lloh979, Lloh980
	.loh AdrpAdd	Lloh977, Lloh978
	.loh AdrpAdd	Lloh975, Lloh976
	.loh AdrpLdrGot	Lloh973, Lloh974
	.loh AdrpAdd	Lloh971, Lloh972
	.loh AdrpAdd	Lloh969, Lloh970
	.loh AdrpAdd	Lloh967, Lloh968
	.loh AdrpAdd	Lloh965, Lloh966
	.loh AdrpAdd	Lloh963, Lloh964
	.loh AdrpAdd	Lloh961, Lloh962
	.loh AdrpAdd	Lloh959, Lloh960
	.loh AdrpAdd	Lloh957, Lloh958
	.loh AdrpAdd	Lloh955, Lloh956
	.loh AdrpAdd	Lloh953, Lloh954
	.loh AdrpAdd	Lloh951, Lloh952
	.loh AdrpAdd	Lloh949, Lloh950
	.loh AdrpAdd	Lloh947, Lloh948
	.loh AdrpAdd	Lloh945, Lloh946
	.loh AdrpLdr	Lloh943, Lloh944
	.loh AdrpLdrGotLdr	Lloh940, Lloh941, Lloh942
	.loh AdrpAdd	Lloh938, Lloh939
	.loh AdrpAdd	Lloh936, Lloh937
	.loh AdrpAdd	Lloh934, Lloh935
	.loh AdrpAdd	Lloh932, Lloh933
	.loh AdrpAdd	Lloh930, Lloh931
	.loh AdrpAdd	Lloh928, Lloh929
	.loh AdrpAdd	Lloh926, Lloh927
	.loh AdrpAdd	Lloh924, Lloh925
	.loh AdrpAdd	Lloh922, Lloh923
	.loh AdrpAdd	Lloh920, Lloh921
	.loh AdrpAdd	Lloh918, Lloh919
	.loh AdrpAdd	Lloh916, Lloh917
	.loh AdrpAdd	Lloh914, Lloh915
	.loh AdrpAdd	Lloh912, Lloh913
	.loh AdrpAdd	Lloh910, Lloh911
	.loh AdrpAdd	Lloh908, Lloh909
	.loh AdrpAdd	Lloh906, Lloh907
	.loh AdrpAdd	Lloh904, Lloh905
	.loh AdrpAdd	Lloh902, Lloh903
	.loh AdrpAdd	Lloh900, Lloh901
	.loh AdrpAdd	Lloh898, Lloh899
	.loh AdrpAdd	Lloh896, Lloh897
	.loh AdrpLdrGot	Lloh894, Lloh895
	.loh AdrpAdd	Lloh892, Lloh893
	.loh AdrpAdd	Lloh890, Lloh891
	.loh AdrpAdd	Lloh888, Lloh889
	.loh AdrpLdrGotLdr	Lloh885, Lloh886, Lloh887
	.loh AdrpAdd	Lloh883, Lloh884
	.loh AdrpLdrGot	Lloh881, Lloh882
	.loh AdrpAdd	Lloh879, Lloh880
	.loh AdrpAdd	Lloh877, Lloh878
	.loh AdrpAdd	Lloh875, Lloh876
	.loh AdrpAdd	Lloh873, Lloh874
	.loh AdrpAdd	Lloh871, Lloh872
	.loh AdrpLdr	Lloh869, Lloh870
	.loh AdrpLdrGot	Lloh867, Lloh868
	.loh AdrpAdd	Lloh865, Lloh866
	.loh AdrpAdd	Lloh1003, Lloh1004
	.loh AdrpAdd	Lloh1005, Lloh1006
	.loh AdrpAdd	Lloh1007, Lloh1008
	.loh AdrpLdr	Lloh1009, Lloh1010
	.loh AdrpAdd	Lloh1011, Lloh1012
	.loh AdrpAdd	Lloh1015, Lloh1016
	.loh AdrpLdr	Lloh1013, Lloh1014
	.loh AdrpLdr	Lloh1019, Lloh1020
	.loh AdrpAdrp	Lloh1017, Lloh1019
	.loh AdrpLdr	Lloh1017, Lloh1018
	.loh AdrpLdr	Lloh1027, Lloh1028
	.loh AdrpLdr	Lloh1025, Lloh1026
	.loh AdrpAdrp	Lloh1023, Lloh1025
	.loh AdrpLdr	Lloh1023, Lloh1024
	.loh AdrpAdrp	Lloh1021, Lloh1023
	.loh AdrpLdr	Lloh1021, Lloh1022
	.loh AdrpAdd	Lloh1029, Lloh1030
	.loh AdrpAdd	Lloh1031, Lloh1032
	.loh AdrpAdd	Lloh1033, Lloh1034
	.loh AdrpAdd	Lloh1035, Lloh1036
	.loh AdrpLdr	Lloh1037, Lloh1038
	.loh AdrpLdr	Lloh1039, Lloh1040
	.loh AdrpLdr	Lloh1041, Lloh1042
	.loh AdrpLdr	Lloh1047, Lloh1048
	.loh AdrpLdr	Lloh1045, Lloh1046
	.loh AdrpLdr	Lloh1043, Lloh1044
	.loh AdrpAdd	Lloh1049, Lloh1050
	.loh AdrpAdd	Lloh1051, Lloh1052
	.loh AdrpAdd	Lloh1053, Lloh1054
	.loh AdrpAdd	Lloh1055, Lloh1056
	.loh AdrpAdd	Lloh1057, Lloh1058
	.loh AdrpAdd	Lloh1059, Lloh1060
	.loh AdrpAdd	Lloh1061, Lloh1062
	.loh AdrpAdd	Lloh1063, Lloh1064
	.loh AdrpAdd	Lloh1065, Lloh1066
	.loh AdrpLdr	Lloh1067, Lloh1068
	.loh AdrpAdd	Lloh1075, Lloh1076
	.loh AdrpAdd	Lloh1073, Lloh1074
	.loh AdrpAdd	Lloh1071, Lloh1072
	.loh AdrpAdd	Lloh1069, Lloh1070
	.loh AdrpLdr	Lloh1079, Lloh1080
	.loh AdrpAdd	Lloh1077, Lloh1078
	.loh AdrpAdd	Lloh1081, Lloh1082
	.loh AdrpLdr	Lloh1087, Lloh1088
	.loh AdrpAdrp	Lloh1085, Lloh1087
	.loh AdrpLdr	Lloh1085, Lloh1086
	.loh AdrpAdd	Lloh1083, Lloh1084
	.loh AdrpLdr	Lloh1093, Lloh1094
	.loh AdrpAdd	Lloh1091, Lloh1092
	.loh AdrpAdd	Lloh1089, Lloh1090
	.loh AdrpLdr	Lloh1095, Lloh1096
	.loh AdrpLdr	Lloh1099, Lloh1100
	.loh AdrpAdrp	Lloh1097, Lloh1099
	.loh AdrpLdr	Lloh1097, Lloh1098
	.loh AdrpAdd	Lloh1105, Lloh1106
	.loh AdrpLdrGot	Lloh1103, Lloh1104
	.loh AdrpLdr	Lloh1101, Lloh1102
	.loh AdrpAdd	Lloh1109, Lloh1110
	.loh AdrpAdd	Lloh1107, Lloh1108
	.loh AdrpAdd	Lloh1113, Lloh1114
	.loh AdrpAdd	Lloh1111, Lloh1112
	.loh AdrpAdd	Lloh1117, Lloh1118
	.loh AdrpLdrGot	Lloh1115, Lloh1116
	.loh AdrpLdrGotLdr	Lloh1122, Lloh1123, Lloh1124
	.loh AdrpLdrGotLdr	Lloh1119, Lloh1120, Lloh1121
	.loh AdrpAdd	Lloh1125, Lloh1126
	.loh AdrpLdr	Lloh1127, Lloh1128
	.loh AdrpAdd	Lloh1129, Lloh1130
	.loh AdrpAdd	Lloh1131, Lloh1132
	.loh AdrpAdd	Lloh1133, Lloh1134
	.loh AdrpAdd	Lloh1135, Lloh1136
	.loh AdrpAdd	Lloh1137, Lloh1138
	.loh AdrpAdd	Lloh1139, Lloh1140
	.loh AdrpAdd	Lloh1141, Lloh1142
	.loh AdrpAdd	Lloh1143, Lloh1144
	.loh AdrpAdd	Lloh1145, Lloh1146
	.loh AdrpAdd	Lloh1147, Lloh1148
	.loh AdrpAdd	Lloh1149, Lloh1150
	.loh AdrpAdd	Lloh1151, Lloh1152
	.loh AdrpLdr	Lloh1153, Lloh1154
	.loh AdrpAdd	Lloh1155, Lloh1156
	.loh AdrpAdd	Lloh1157, Lloh1158
	.loh AdrpAdd	Lloh1159, Lloh1160
	.loh AdrpAdd	Lloh1161, Lloh1162
	.loh AdrpLdr	Lloh1163, Lloh1164
	.loh AdrpAdd	Lloh1165, Lloh1166
	.loh AdrpAdd	Lloh1169, Lloh1170
	.loh AdrpAdd	Lloh1167, Lloh1168
	.loh AdrpLdrGotLdr	Lloh1171, Lloh1172, Lloh1173
	.loh AdrpAdd	Lloh1174, Lloh1175
	.loh AdrpAdd	Lloh1176, Lloh1177
	.loh AdrpAdd	Lloh1178, Lloh1179
	.loh AdrpAdd	Lloh1180, Lloh1181
	.loh AdrpAdd	Lloh1182, Lloh1183
	.loh AdrpAdd	Lloh1184, Lloh1185
	.loh AdrpAdd	Lloh1186, Lloh1187
	.loh AdrpAdd	Lloh1188, Lloh1189
	.loh AdrpAdd	Lloh1190, Lloh1191
	.loh AdrpAdd	Lloh1192, Lloh1193
	.loh AdrpAdd	Lloh1194, Lloh1195
	.loh AdrpAdd	Lloh1196, Lloh1197
	.loh AdrpAdd	Lloh1198, Lloh1199
	.loh AdrpAdd	Lloh1200, Lloh1201
	.loh AdrpAdd	Lloh1202, Lloh1203
	.loh AdrpAdd	Lloh1204, Lloh1205
	.loh AdrpAdd	Lloh1206, Lloh1207
	.loh AdrpAdd	Lloh1208, Lloh1209
	.loh AdrpAdd	Lloh1214, Lloh1215
	.loh AdrpAdd	Lloh1212, Lloh1213
	.loh AdrpLdr	Lloh1210, Lloh1211
	.loh AdrpLdr	Lloh1216, Lloh1217
	.loh AdrpAdd	Lloh1218, Lloh1219
	.loh AdrpAdd	Lloh1220, Lloh1221
	.loh AdrpAdd	Lloh1222, Lloh1223
	.loh AdrpAdd	Lloh1226, Lloh1227
	.loh AdrpAdd	Lloh1224, Lloh1225
	.loh AdrpLdr	Lloh1230, Lloh1231
	.loh AdrpAdd	Lloh1228, Lloh1229
	.loh AdrpLdr	Lloh1234, Lloh1235
	.loh AdrpAdd	Lloh1232, Lloh1233
	.loh AdrpLdr	Lloh1238, Lloh1239
	.loh AdrpAdd	Lloh1236, Lloh1237
	.loh AdrpLdr	Lloh1240, Lloh1241
	.loh AdrpLdr	Lloh1244, Lloh1245
	.loh AdrpAdd	Lloh1242, Lloh1243
	.loh AdrpLdr	Lloh1248, Lloh1249
	.loh AdrpAdd	Lloh1246, Lloh1247
	.loh AdrpAdd	Lloh1256, Lloh1257
	.loh AdrpAdd	Lloh1254, Lloh1255
	.loh AdrpLdr	Lloh1252, Lloh1253
	.loh AdrpAdd	Lloh1250, Lloh1251
	.loh AdrpLdr	Lloh1258, Lloh1259
	.loh AdrpAdd	Lloh1260, Lloh1261
	.loh AdrpLdrGotLdr	Lloh1262, Lloh1263, Lloh1264
	.loh AdrpAdd	Lloh1281, Lloh1282
	.loh AdrpLdr	Lloh1279, Lloh1280
	.loh AdrpAdd	Lloh1277, Lloh1278
	.loh AdrpLdrGot	Lloh1275, Lloh1276
	.loh AdrpAdd	Lloh1273, Lloh1274
	.loh AdrpAdd	Lloh1271, Lloh1272
	.loh AdrpAdd	Lloh1269, Lloh1270
	.loh AdrpLdrGot	Lloh1267, Lloh1268
	.loh AdrpAdd	Lloh1265, Lloh1266
	.loh AdrpAdd	Lloh1285, Lloh1286
	.loh AdrpAdd	Lloh1283, Lloh1284
	.loh AdrpLdr	Lloh1289, Lloh1290
	.loh AdrpAdrp	Lloh1287, Lloh1289
	.loh AdrpLdr	Lloh1287, Lloh1288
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
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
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
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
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
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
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
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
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
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp931-Lfunc_begin19          ; >> Call Site 19 <<
	.uleb128 Ltmp932-Ltmp931                ;   Call between Ltmp931 and Ltmp932
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp933-Lfunc_begin19          ; >> Call Site 20 <<
	.uleb128 Ltmp936-Ltmp933                ;   Call between Ltmp933 and Ltmp936
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp937-Lfunc_begin19          ; >> Call Site 21 <<
	.uleb128 Ltmp938-Ltmp937                ;   Call between Ltmp937 and Ltmp938
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp939-Lfunc_begin19          ; >> Call Site 22 <<
	.uleb128 Ltmp942-Ltmp939                ;   Call between Ltmp939 and Ltmp942
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp943-Lfunc_begin19          ; >> Call Site 23 <<
	.uleb128 Ltmp944-Ltmp943                ;   Call between Ltmp943 and Ltmp944
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp945-Lfunc_begin19          ; >> Call Site 24 <<
	.uleb128 Ltmp948-Ltmp945                ;   Call between Ltmp945 and Ltmp948
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp949-Lfunc_begin19          ; >> Call Site 25 <<
	.uleb128 Ltmp950-Ltmp949                ;   Call between Ltmp949 and Ltmp950
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp951-Lfunc_begin19          ; >> Call Site 26 <<
	.uleb128 Ltmp954-Ltmp951                ;   Call between Ltmp951 and Ltmp954
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp955-Lfunc_begin19          ; >> Call Site 27 <<
	.uleb128 Ltmp956-Ltmp955                ;   Call between Ltmp955 and Ltmp956
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp957-Lfunc_begin19          ; >> Call Site 28 <<
	.uleb128 Ltmp960-Ltmp957                ;   Call between Ltmp957 and Ltmp960
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp961-Lfunc_begin19          ; >> Call Site 29 <<
	.uleb128 Ltmp962-Ltmp961                ;   Call between Ltmp961 and Ltmp962
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp963-Lfunc_begin19          ; >> Call Site 30 <<
	.uleb128 Ltmp966-Ltmp963                ;   Call between Ltmp963 and Ltmp966
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp967-Lfunc_begin19          ; >> Call Site 31 <<
	.uleb128 Ltmp968-Ltmp967                ;   Call between Ltmp967 and Ltmp968
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp969-Lfunc_begin19          ; >> Call Site 32 <<
	.uleb128 Ltmp972-Ltmp969                ;   Call between Ltmp969 and Ltmp972
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp973-Lfunc_begin19          ; >> Call Site 33 <<
	.uleb128 Ltmp974-Ltmp973                ;   Call between Ltmp973 and Ltmp974
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp975-Lfunc_begin19          ; >> Call Site 34 <<
	.uleb128 Ltmp980-Ltmp975                ;   Call between Ltmp975 and Ltmp980
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp981-Lfunc_begin19          ; >> Call Site 35 <<
	.uleb128 Ltmp982-Ltmp981                ;   Call between Ltmp981 and Ltmp982
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp983-Lfunc_begin19          ; >> Call Site 36 <<
	.uleb128 Ltmp986-Ltmp983                ;   Call between Ltmp983 and Ltmp986
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp987-Lfunc_begin19          ; >> Call Site 37 <<
	.uleb128 Ltmp988-Ltmp987                ;   Call between Ltmp987 and Ltmp988
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp989-Lfunc_begin19          ; >> Call Site 38 <<
	.uleb128 Ltmp992-Ltmp989                ;   Call between Ltmp989 and Ltmp992
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp993-Lfunc_begin19          ; >> Call Site 39 <<
	.uleb128 Ltmp994-Ltmp993                ;   Call between Ltmp993 and Ltmp994
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp995-Lfunc_begin19          ; >> Call Site 40 <<
	.uleb128 Ltmp998-Ltmp995                ;   Call between Ltmp995 and Ltmp998
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp999-Lfunc_begin19          ; >> Call Site 41 <<
	.uleb128 Ltmp1000-Ltmp999               ;   Call between Ltmp999 and Ltmp1000
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1001-Lfunc_begin19         ; >> Call Site 42 <<
	.uleb128 Ltmp1004-Ltmp1001              ;   Call between Ltmp1001 and Ltmp1004
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1005-Lfunc_begin19         ; >> Call Site 43 <<
	.uleb128 Ltmp1006-Ltmp1005              ;   Call between Ltmp1005 and Ltmp1006
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1007-Lfunc_begin19         ; >> Call Site 44 <<
	.uleb128 Ltmp1010-Ltmp1007              ;   Call between Ltmp1007 and Ltmp1010
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1011-Lfunc_begin19         ; >> Call Site 45 <<
	.uleb128 Ltmp1012-Ltmp1011              ;   Call between Ltmp1011 and Ltmp1012
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1013-Lfunc_begin19         ; >> Call Site 46 <<
	.uleb128 Ltmp1016-Ltmp1013              ;   Call between Ltmp1013 and Ltmp1016
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1017-Lfunc_begin19         ; >> Call Site 47 <<
	.uleb128 Ltmp1018-Ltmp1017              ;   Call between Ltmp1017 and Ltmp1018
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1019-Lfunc_begin19         ; >> Call Site 48 <<
	.uleb128 Ltmp1022-Ltmp1019              ;   Call between Ltmp1019 and Ltmp1022
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1023-Lfunc_begin19         ; >> Call Site 49 <<
	.uleb128 Ltmp1024-Ltmp1023              ;   Call between Ltmp1023 and Ltmp1024
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1025-Lfunc_begin19         ; >> Call Site 50 <<
	.uleb128 Ltmp1028-Ltmp1025              ;   Call between Ltmp1025 and Ltmp1028
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1029-Lfunc_begin19         ; >> Call Site 51 <<
	.uleb128 Ltmp1030-Ltmp1029              ;   Call between Ltmp1029 and Ltmp1030
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1031-Lfunc_begin19         ; >> Call Site 52 <<
	.uleb128 Ltmp1036-Ltmp1031              ;   Call between Ltmp1031 and Ltmp1036
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1037-Lfunc_begin19         ; >> Call Site 53 <<
	.uleb128 Ltmp1038-Ltmp1037              ;   Call between Ltmp1037 and Ltmp1038
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1039-Lfunc_begin19         ; >> Call Site 54 <<
	.uleb128 Ltmp1042-Ltmp1039              ;   Call between Ltmp1039 and Ltmp1042
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1043-Lfunc_begin19         ; >> Call Site 55 <<
	.uleb128 Ltmp1044-Ltmp1043              ;   Call between Ltmp1043 and Ltmp1044
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1045-Lfunc_begin19         ; >> Call Site 56 <<
	.uleb128 Ltmp1050-Ltmp1045              ;   Call between Ltmp1045 and Ltmp1050
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1051-Lfunc_begin19         ; >> Call Site 57 <<
	.uleb128 Ltmp1052-Ltmp1051              ;   Call between Ltmp1051 and Ltmp1052
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1053-Lfunc_begin19         ; >> Call Site 58 <<
	.uleb128 Ltmp1056-Ltmp1053              ;   Call between Ltmp1053 and Ltmp1056
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1057-Lfunc_begin19         ; >> Call Site 59 <<
	.uleb128 Ltmp1058-Ltmp1057              ;   Call between Ltmp1057 and Ltmp1058
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1059-Lfunc_begin19         ; >> Call Site 60 <<
	.uleb128 Ltmp1062-Ltmp1059              ;   Call between Ltmp1059 and Ltmp1062
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1063-Lfunc_begin19         ; >> Call Site 61 <<
	.uleb128 Ltmp1064-Ltmp1063              ;   Call between Ltmp1063 and Ltmp1064
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1065-Lfunc_begin19         ; >> Call Site 62 <<
	.uleb128 Ltmp1068-Ltmp1065              ;   Call between Ltmp1065 and Ltmp1068
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1069-Lfunc_begin19         ; >> Call Site 63 <<
	.uleb128 Ltmp1070-Ltmp1069              ;   Call between Ltmp1069 and Ltmp1070
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1071-Lfunc_begin19         ; >> Call Site 64 <<
	.uleb128 Ltmp1074-Ltmp1071              ;   Call between Ltmp1071 and Ltmp1074
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1075-Lfunc_begin19         ; >> Call Site 65 <<
	.uleb128 Ltmp1076-Ltmp1075              ;   Call between Ltmp1075 and Ltmp1076
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1077-Lfunc_begin19         ; >> Call Site 66 <<
	.uleb128 Ltmp1080-Ltmp1077              ;   Call between Ltmp1077 and Ltmp1080
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1081-Lfunc_begin19         ; >> Call Site 67 <<
	.uleb128 Ltmp1082-Ltmp1081              ;   Call between Ltmp1081 and Ltmp1082
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1083-Lfunc_begin19         ; >> Call Site 68 <<
	.uleb128 Ltmp1086-Ltmp1083              ;   Call between Ltmp1083 and Ltmp1086
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1087-Lfunc_begin19         ; >> Call Site 69 <<
	.uleb128 Ltmp1088-Ltmp1087              ;   Call between Ltmp1087 and Ltmp1088
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1089-Lfunc_begin19         ; >> Call Site 70 <<
	.uleb128 Ltmp1092-Ltmp1089              ;   Call between Ltmp1089 and Ltmp1092
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1093-Lfunc_begin19         ; >> Call Site 71 <<
	.uleb128 Ltmp1094-Ltmp1093              ;   Call between Ltmp1093 and Ltmp1094
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1095-Lfunc_begin19         ; >> Call Site 72 <<
	.uleb128 Ltmp1098-Ltmp1095              ;   Call between Ltmp1095 and Ltmp1098
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1099-Lfunc_begin19         ; >> Call Site 73 <<
	.uleb128 Ltmp1100-Ltmp1099              ;   Call between Ltmp1099 and Ltmp1100
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1101-Lfunc_begin19         ; >> Call Site 74 <<
	.uleb128 Ltmp1104-Ltmp1101              ;   Call between Ltmp1101 and Ltmp1104
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1105-Lfunc_begin19         ; >> Call Site 75 <<
	.uleb128 Ltmp1106-Ltmp1105              ;   Call between Ltmp1105 and Ltmp1106
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1107-Lfunc_begin19         ; >> Call Site 76 <<
	.uleb128 Ltmp1112-Ltmp1107              ;   Call between Ltmp1107 and Ltmp1112
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1113-Lfunc_begin19         ; >> Call Site 77 <<
	.uleb128 Ltmp1114-Ltmp1113              ;   Call between Ltmp1113 and Ltmp1114
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1115-Lfunc_begin19         ; >> Call Site 78 <<
	.uleb128 Ltmp1122-Ltmp1115              ;   Call between Ltmp1115 and Ltmp1122
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1123-Lfunc_begin19         ; >> Call Site 79 <<
	.uleb128 Ltmp1124-Ltmp1123              ;   Call between Ltmp1123 and Ltmp1124
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1125-Lfunc_begin19         ; >> Call Site 80 <<
	.uleb128 Ltmp1130-Ltmp1125              ;   Call between Ltmp1125 and Ltmp1130
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1131-Lfunc_begin19         ; >> Call Site 81 <<
	.uleb128 Ltmp1132-Ltmp1131              ;   Call between Ltmp1131 and Ltmp1132
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1133-Lfunc_begin19         ; >> Call Site 82 <<
	.uleb128 Ltmp1136-Ltmp1133              ;   Call between Ltmp1133 and Ltmp1136
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1137-Lfunc_begin19         ; >> Call Site 83 <<
	.uleb128 Ltmp1138-Ltmp1137              ;   Call between Ltmp1137 and Ltmp1138
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1139-Lfunc_begin19         ; >> Call Site 84 <<
	.uleb128 Ltmp1142-Ltmp1139              ;   Call between Ltmp1139 and Ltmp1142
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1143-Lfunc_begin19         ; >> Call Site 85 <<
	.uleb128 Ltmp1144-Ltmp1143              ;   Call between Ltmp1143 and Ltmp1144
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1145-Lfunc_begin19         ; >> Call Site 86 <<
	.uleb128 Ltmp1164-Ltmp1145              ;   Call between Ltmp1145 and Ltmp1164
	.uleb128 Ltmp1165-Lfunc_begin19         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1179-Lfunc_begin19         ; >> Call Site 87 <<
	.uleb128 Ltmp1204-Ltmp1179              ;   Call between Ltmp1179 and Ltmp1204
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1204-Lfunc_begin19         ; >> Call Site 88 <<
	.uleb128 Ltmp1166-Ltmp1204              ;   Call between Ltmp1204 and Ltmp1166
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1166-Lfunc_begin19         ; >> Call Site 89 <<
	.uleb128 Ltmp1171-Ltmp1166              ;   Call between Ltmp1166 and Ltmp1171
	.uleb128 Ltmp1172-Lfunc_begin19         ;     jumps to Ltmp1172
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1173-Lfunc_begin19         ; >> Call Site 90 <<
	.uleb128 Ltmp1178-Ltmp1173              ;   Call between Ltmp1173 and Ltmp1178
	.uleb128 Ltmp1205-Lfunc_begin19         ;     jumps to Ltmp1205
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1178-Lfunc_begin19         ; >> Call Site 91 <<
	.uleb128 Lfunc_end19-Ltmp1178           ;   Call between Ltmp1178 and Lfunc_end19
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
Ltmp1601:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1601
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
Lloh1291:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1292:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1293:
	ldr	w8, [x8]
Lloh1294:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1295:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1296:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB28_2
; %bb.1:
Lloh1297:
	adrp	x19, _gLock@PAGE
Lloh1298:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh1299:
	adrp	x8, _gState@PAGE+2376
Lloh1300:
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
Lloh1301:
	adrp	x8, _gAppliedSBpid@PAGE
Lloh1302:
	ldr	x8, [x8, _gAppliedSBpid@PAGEOFF]
Lloh1303:
	adrp	x9, _g_inj_sbpid@GOTPAGE
Lloh1304:
	ldr	x9, [x9, _g_inj_sbpid@GOTPAGEOFF]
Lloh1305:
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
	tbz	x16, #62, Ltmp1602
	brk	#0xc471
Ltmp1602:
	b	_tg_apply_state
	.loh AdrpLdrGotLdr	Lloh1294, Lloh1295, Lloh1296
	.loh AdrpLdrGotLdr	Lloh1291, Lloh1292, Lloh1293
	.loh AdrpAdd	Lloh1299, Lloh1300
	.loh AdrpAdd	Lloh1297, Lloh1298
	.loh AdrpLdrGotLdr	Lloh1303, Lloh1304, Lloh1305
	.loh AdrpLdr	Lloh1301, Lloh1302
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
Lloh1306:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1307:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1308:
	ldr	w8, [x8]
Lloh1309:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1310:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1311:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB29_2
; %bb.1:
	mov	w20, #-1                        ; =0xffffffff
	b	LBB29_85
LBB29_2:
Lloh1312:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.447@PAGE
Lloh1313:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.447@PAGEOFF]
Lloh1314:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh1315:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
Ltmp1206:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1207:
; %bb.3:
	mov	x19, x0
Lloh1316:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.451@PAGE
Lloh1317:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.451@PAGEOFF]
Ltmp1208:
	bl	_objc_msgSend
Ltmp1209:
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
Lloh1318:
	adrp	x19, _gLock@PAGE
Lloh1319:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh1320:
	adrp	x8, _gState@PAGE+2424
Lloh1321:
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
Lloh1322:
	adrp	x8, lCPI29_0@PAGE
Lloh1323:
	ldr	d0, [x8, lCPI29_0@PAGEOFF]
	fcsel	d8, d8, d0, ne
Lloh1324:
	adrp	x8, lCPI29_1@PAGE
Lloh1325:
	ldr	d0, [x8, lCPI29_1@PAGEOFF]
	fcsel	d9, d9, d0, ne
LBB29_6:
Lloh1326:
	adrp	x8, _gWin@PAGE
Lloh1327:
	ldr	x0, [x8, _gWin@PAGEOFF]
	movi.2d	v12, #0000000000000000
	cbz	x0, LBB29_9
; %bb.7:
Lloh1328:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.451@PAGE
Lloh1329:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.451@PAGEOFF]
Ltmp1211:
	bl	_objc_msgSend
Ltmp1212:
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
Lloh1330:
	adrp	x8, _gBounds@PAGE
Lloh1331:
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
Lloh1332:
	adrp	x8, _gDetectedRotation@PAGE
Lloh1333:
	ldr	w21, [x8, _gDetectedRotation@PAGEOFF]
	b	LBB29_65
LBB29_14:
	str	d0, [x8, _gLastOrientPoll@PAGEOFF]
	adrp	x8, _gOrientNotifStarted@PAGE
	ldrb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh1334:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.590@PAGE
Lloh1335:
	ldr	x20, [x10, _OBJC_SELECTOR_REFERENCES_.590@PAGEOFF]
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.588@PAGE
	tbnz	w9, #0, LBB29_18
; %bb.15:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.588@PAGEOFF]
Ltmp1214:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1215:
; %bb.16:
	mov	x21, x0
Lloh1336:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.592@PAGE
Lloh1337:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.592@PAGEOFF]
Ltmp1216:
	bl	_objc_msgSend
Ltmp1217:
; %bb.17:
	mov	x0, x21
	bl	_objc_release
LBB29_18:
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.588@PAGEOFF]
Ltmp1219:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1220:
; %bb.19:
	mov	x21, x0
Lloh1338:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.594@PAGE
Lloh1339:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.594@PAGEOFF]
Ltmp1221:
	bl	_objc_msgSend
Ltmp1222:
; %bb.20:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
LBB29_21:
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.486@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.486@PAGEOFF]
Lloh1340:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.488@PAGE
Lloh1341:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.488@PAGEOFF]
Ltmp1224:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1225:
; %bb.22:
	mov	x23, x0
Lloh1342:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.596@PAGE
Lloh1343:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.596@PAGEOFF]
Ltmp1226:
	bl	_objc_msgSend
Ltmp1227:
; %bb.23:
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
LBB29_24:
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.486@PAGEOFF]
Ltmp1229:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1230:
; %bb.25:
	mov	x23, x0
	cbz	x0, LBB29_30
; %bb.26:
Lloh1344:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.598@PAGE
Lloh1345:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.598@PAGEOFF]
Ltmp1231:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp1232:
; %bb.27:
	tbz	w0, #0, LBB29_30
; %bb.28:
Ltmp1233:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_msgSend
Ltmp1234:
; %bb.29:
	mov	x22, x0
	b	LBB29_31
LBB29_30:
	mov	w22, #0                         ; =0x0
LBB29_31:
	mov	x0, x23
	bl	_objc_release
LBB29_32:
Ltmp1236:
Lloh1346:
	adrp	x0, l__unnamed_cfstring_.601@PAGE
Lloh1347:
	add	x0, x0, l__unnamed_cfstring_.601@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp1237:
; %bb.33:
	cbz	x0, LBB29_50
; %bb.34:
Ltmp1239:
	bl	_objc_alloc_init
Ltmp1240:
; %bb.35:
	mov	x24, x0
	cbz	x0, LBB29_40
; %bb.36:
Lloh1348:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.598@PAGE
Lloh1349:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.598@PAGEOFF]
Ltmp1241:
	mov	x0, x24
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp1242:
; %bb.37:
	tbz	w0, #0, LBB29_40
; %bb.38:
Ltmp1243:
	mov	x0, x24
	mov	x1, x23
	bl	_objc_msgSend
Ltmp1244:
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
Ltmp1213:
	cmp	w1, #1
	b.ne	LBB29_100
; %bb.43:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB29_9
LBB29_44:
Ltmp1218:
	cmp	w1, #1
	b.ne	LBB29_100
; %bb.45:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB29_18
LBB29_46:
Ltmp1238:
	b	LBB29_48
LBB29_47:
Ltmp1245:
LBB29_48:
	cmp	w1, #1
	b.ne	LBB29_100
; %bb.49:
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB29_50:
	mov	w23, #0                         ; =0x0
LBB29_51:
Ltmp1246:
	bl	_tg_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1247:
; %bb.52:
	mov	x25, x0
	cbz	x0, LBB29_55
; %bb.53:
Lloh1350:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.603@PAGE
Lloh1351:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.603@PAGEOFF]
Ltmp1248:
	mov	x0, x25
	bl	_objc_msgSend
Ltmp1249:
; %bb.54:
	mov	x24, x0
	b	LBB29_56
LBB29_55:
	mov	w24, #0                         ; =0x0
LBB29_56:
	mov	x0, x25
	bl	_objc_release
LBB29_57:
Lloh1352:
	adrp	x8, _gDetectRawDevice@PAGE
	str	w20, [x8, _gDetectRawDevice@PAGEOFF]
Lloh1353:
	adrp	x8, _gDetectRawUI@PAGE
	adrp	x9, _gDetectRawScene@PAGE
	str	w21, [x8, _gDetectRawUI@PAGEOFF]
	str	w24, [x9, _gDetectRawScene@PAGEOFF]
Lloh1354:
	adrp	x8, _gDetectRawActive@PAGE
	str	w22, [x8, _gDetectRawActive@PAGEOFF]
	adrp	x10, _gDetectRawFBS@PAGE
	sub	w9, w22, #1
Lloh1355:
	adrp	x8, l__unnamed_cfstring_.192@PAGE
Lloh1356:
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
Lloh1357:
	adrp	x8, l__unnamed_cfstring_.376@PAGE
Lloh1358:
	add	x8, x8, l__unnamed_cfstring_.376@PAGEOFF
	cmp	w9, #4
	b.lo	LBB29_61
; %bb.59:
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
	sub	w9, w23, #1
Lloh1359:
	adrp	x8, l__unnamed_cfstring_.385@PAGE
Lloh1360:
	add	x8, x8, l__unnamed_cfstring_.385@PAGEOFF
	cmp	w9, #4
	b.lo	LBB29_61
; %bb.60:
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
	sub	w9, w24, #1
Lloh1361:
	adrp	x8, l__unnamed_cfstring_.382@PAGE
Lloh1362:
	add	x8, x8, l__unnamed_cfstring_.382@PAGEOFF
	cmp	w9, #4
	b.hs	LBB29_86
LBB29_61:
Lloh1363:
	adrp	x10, l_switch.table.tg_refresh_geometry.615@PAGE
Lloh1364:
	add	x10, x10, l_switch.table.tg_refresh_geometry.615@PAGEOFF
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
Lloh1365:
	adrp	x8, _gLastLandscapeRotation@PAGE
Lloh1366:
	ldr	w21, [x8, _gLastLandscapeRotation@PAGEOFF]
LBB29_69:
Lloh1367:
	adrp	x0, _gLock@PAGE
Lloh1368:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Lloh1369:
	adrp	x8, _gState@PAGE+2424
Lloh1370:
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
Lloh1371:
	adrp	x9, _gState@PAGE+2440
Lloh1372:
	ldr	d0, [x9, _gState@PAGEOFF+2440]
	fabd	d1, d0, d9
	fmov	d0, #0.50000000
	fcmp	d1, d0
	b.gt	LBB29_76
; %bb.73:
Lloh1373:
	adrp	x9, _gState@PAGE+2448
Lloh1374:
	ldr	d1, [x9, _gState@PAGEOFF+2448]
	fabd	d1, d1, d8
	fcmp	d1, d0
	b.gt	LBB29_76
; %bb.74:
Lloh1375:
	adrp	x9, _gState@PAGE+2456
Lloh1376:
	ldr	d1, [x9, _gState@PAGEOFF+2456]
	cmp	w26, #0
	movi.2d	v0, #0000000000000000
	fcsel	d11, d12, d0, ne
	fabd	d2, d1, d11
	fmov	d1, #0.50000000
	fcmp	d2, d1
	b.gt	LBB29_76
; %bb.75:
Lloh1377:
	adrp	x9, _gState@PAGE+2464
Lloh1378:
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
Lloh1379:
	adrp	x0, _gLock@PAGE
Lloh1380:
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
Lloh1381:
	adrp	x8, l__unnamed_cfstring_.606@PAGE
Lloh1382:
	add	x8, x8, l__unnamed_cfstring_.606@PAGEOFF
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
	tbz	w21, #31, LBB29_62
LBB29_88:
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
Lloh1383:
	adrp	x8, l__unnamed_cfstring_.9@PAGE
Lloh1384:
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
Ltmp1250:
	cmp	w1, #1
	b.ne	LBB29_100
; %bb.91:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w24, #0                         ; =0x0
	b	LBB29_57
LBB29_92:
Ltmp1235:
	cmp	w1, #1
	b.ne	LBB29_100
; %bb.93:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w22, #0                         ; =0x0
	b	LBB29_32
LBB29_94:
Ltmp1228:
	cmp	w1, #1
	b.ne	LBB29_100
; %bb.95:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w21, #0                         ; =0x0
	b	LBB29_24
LBB29_96:
Ltmp1223:
	cmp	w1, #1
	b.ne	LBB29_100
; %bb.97:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w20, #0                         ; =0x0
	b	LBB29_21
LBB29_98:
Ltmp1210:
	cmp	w1, #1
	b.ne	LBB29_100
; %bb.99:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB29_5
LBB29_100:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1309, Lloh1310, Lloh1311
	.loh AdrpLdrGotLdr	Lloh1306, Lloh1307, Lloh1308
	.loh AdrpLdr	Lloh1314, Lloh1315
	.loh AdrpAdrp	Lloh1312, Lloh1314
	.loh AdrpLdr	Lloh1312, Lloh1313
	.loh AdrpLdr	Lloh1316, Lloh1317
	.loh AdrpLdr	Lloh1324, Lloh1325
	.loh AdrpAdrp	Lloh1322, Lloh1324
	.loh AdrpLdr	Lloh1322, Lloh1323
	.loh AdrpAdd	Lloh1320, Lloh1321
	.loh AdrpAdd	Lloh1318, Lloh1319
	.loh AdrpLdr	Lloh1326, Lloh1327
	.loh AdrpLdr	Lloh1328, Lloh1329
	.loh AdrpAdd	Lloh1330, Lloh1331
	.loh AdrpLdr	Lloh1332, Lloh1333
	.loh AdrpLdr	Lloh1334, Lloh1335
	.loh AdrpLdr	Lloh1336, Lloh1337
	.loh AdrpLdr	Lloh1338, Lloh1339
	.loh AdrpLdr	Lloh1340, Lloh1341
	.loh AdrpLdr	Lloh1342, Lloh1343
	.loh AdrpLdr	Lloh1344, Lloh1345
	.loh AdrpAdd	Lloh1346, Lloh1347
	.loh AdrpLdr	Lloh1348, Lloh1349
	.loh AdrpLdr	Lloh1350, Lloh1351
	.loh AdrpAdd	Lloh1355, Lloh1356
	.loh AdrpAdrp	Lloh1354, Lloh1355
	.loh AdrpAdrp	Lloh1353, Lloh1354
	.loh AdrpAdrp	Lloh1352, Lloh1353
	.loh AdrpAdd	Lloh1357, Lloh1358
	.loh AdrpAdd	Lloh1359, Lloh1360
	.loh AdrpAdd	Lloh1361, Lloh1362
	.loh AdrpAdd	Lloh1363, Lloh1364
	.loh AdrpLdr	Lloh1365, Lloh1366
	.loh AdrpAdd	Lloh1369, Lloh1370
	.loh AdrpAdd	Lloh1367, Lloh1368
	.loh AdrpLdr	Lloh1371, Lloh1372
	.loh AdrpLdr	Lloh1373, Lloh1374
	.loh AdrpLdr	Lloh1375, Lloh1376
	.loh AdrpLdr	Lloh1377, Lloh1378
	.loh AdrpAdd	Lloh1379, Lloh1380
	.loh AdrpAdd	Lloh1381, Lloh1382
	.loh AdrpAdd	Lloh1383, Lloh1384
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
	.uleb128 Ltmp1206-Lfunc_begin20         ; >> Call Site 1 <<
	.uleb128 Ltmp1209-Ltmp1206              ;   Call between Ltmp1206 and Ltmp1209
	.uleb128 Ltmp1210-Lfunc_begin20         ;     jumps to Ltmp1210
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1209-Lfunc_begin20         ; >> Call Site 2 <<
	.uleb128 Ltmp1211-Ltmp1209              ;   Call between Ltmp1209 and Ltmp1211
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1211-Lfunc_begin20         ; >> Call Site 3 <<
	.uleb128 Ltmp1212-Ltmp1211              ;   Call between Ltmp1211 and Ltmp1212
	.uleb128 Ltmp1213-Lfunc_begin20         ;     jumps to Ltmp1213
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1212-Lfunc_begin20         ; >> Call Site 4 <<
	.uleb128 Ltmp1214-Ltmp1212              ;   Call between Ltmp1212 and Ltmp1214
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1214-Lfunc_begin20         ; >> Call Site 5 <<
	.uleb128 Ltmp1217-Ltmp1214              ;   Call between Ltmp1214 and Ltmp1217
	.uleb128 Ltmp1218-Lfunc_begin20         ;     jumps to Ltmp1218
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1217-Lfunc_begin20         ; >> Call Site 6 <<
	.uleb128 Ltmp1219-Ltmp1217              ;   Call between Ltmp1217 and Ltmp1219
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1219-Lfunc_begin20         ; >> Call Site 7 <<
	.uleb128 Ltmp1222-Ltmp1219              ;   Call between Ltmp1219 and Ltmp1222
	.uleb128 Ltmp1223-Lfunc_begin20         ;     jumps to Ltmp1223
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1222-Lfunc_begin20         ; >> Call Site 8 <<
	.uleb128 Ltmp1224-Ltmp1222              ;   Call between Ltmp1222 and Ltmp1224
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1224-Lfunc_begin20         ; >> Call Site 9 <<
	.uleb128 Ltmp1227-Ltmp1224              ;   Call between Ltmp1224 and Ltmp1227
	.uleb128 Ltmp1228-Lfunc_begin20         ;     jumps to Ltmp1228
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1227-Lfunc_begin20         ; >> Call Site 10 <<
	.uleb128 Ltmp1229-Ltmp1227              ;   Call between Ltmp1227 and Ltmp1229
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1229-Lfunc_begin20         ; >> Call Site 11 <<
	.uleb128 Ltmp1234-Ltmp1229              ;   Call between Ltmp1229 and Ltmp1234
	.uleb128 Ltmp1235-Lfunc_begin20         ;     jumps to Ltmp1235
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1234-Lfunc_begin20         ; >> Call Site 12 <<
	.uleb128 Ltmp1236-Ltmp1234              ;   Call between Ltmp1234 and Ltmp1236
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1236-Lfunc_begin20         ; >> Call Site 13 <<
	.uleb128 Ltmp1237-Ltmp1236              ;   Call between Ltmp1236 and Ltmp1237
	.uleb128 Ltmp1238-Lfunc_begin20         ;     jumps to Ltmp1238
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1239-Lfunc_begin20         ; >> Call Site 14 <<
	.uleb128 Ltmp1244-Ltmp1239              ;   Call between Ltmp1239 and Ltmp1244
	.uleb128 Ltmp1245-Lfunc_begin20         ;     jumps to Ltmp1245
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1244-Lfunc_begin20         ; >> Call Site 15 <<
	.uleb128 Ltmp1246-Ltmp1244              ;   Call between Ltmp1244 and Ltmp1246
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1246-Lfunc_begin20         ; >> Call Site 16 <<
	.uleb128 Ltmp1249-Ltmp1246              ;   Call between Ltmp1246 and Ltmp1249
	.uleb128 Ltmp1250-Lfunc_begin20         ;     jumps to Ltmp1250
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1249-Lfunc_begin20         ; >> Call Site 17 <<
	.uleb128 Lfunc_end20-Ltmp1249           ;   Call between Ltmp1249 and Lfunc_end20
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
Ltmp1603:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1603
Lttbase20:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function touchguard_ctor
_touchguard_ctor:                       ; @touchguard_ctor
Lfunc_begin21:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception21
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
Lloh1385:
	adrp	x8, _gInstalled@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gInstalled@PAGEOFF]
Lloh1386:
	adrp	x8, _gTimerStarted@PAGE
	strb	wzr, [x8, _gTimerStarted@PAGEOFF]
	adrp	x19, _gTimer@PAGE
	ldr	x0, [x19, _gTimer@PAGEOFF]
	cbz	x0, LBB30_2
; %bb.1:
	bl	_dispatch_source_cancel
	ldr	x0, [x19, _gTimer@PAGEOFF]
	str	xzr, [x19, _gTimer@PAGEOFF]
	bl	_objc_release
LBB30_2:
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
Lloh1387:
	adrp	x8, _gRingBroken@PAGE
	strb	wzr, [x8, _gRingBroken@PAGEOFF]
Lloh1388:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh1389:
	adrp	x8, _gWindowShown@PAGE
Lloh1390:
	adrp	x9, _CGRectZero@GOTPAGE
Lloh1391:
	ldr	x9, [x9, _CGRectZero@GOTPAGEOFF]
Lloh1392:
	adrp	x10, _gBounds@PAGE
Lloh1393:
	add	x10, x10, _gBounds@PAGEOFF
	strb	wzr, [x8, _gWindowShown@PAGEOFF]
	ldp	q0, q1, [x9]
	stp	q0, q1, [x10]
Lloh1394:
	adrp	x8, _gOrientNotifStarted@PAGE
	strb	wzr, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh1395:
	adrp	x8, _gHaveRotation@PAGE
	strb	wzr, [x8, _gHaveRotation@PAGEOFF]
Lloh1396:
	adrp	x8, _gLastOrientPoll@PAGE
	str	xzr, [x8, _gLastOrientPoll@PAGEOFF]
Lloh1397:
	adrp	x8, _gDetectedRotation@PAGE
	str	wzr, [x8, _gDetectedRotation@PAGEOFF]
Lloh1398:
	adrp	x8, _gRotationSource@PAGE
	ldr	x0, [x8, _gRotationSource@PAGEOFF]
Lloh1399:
	adrp	x9, l__unnamed_cfstring_.9@PAGE
Lloh1400:
	add	x9, x9, l__unnamed_cfstring_.9@PAGEOFF
	str	x9, [x8, _gRotationSource@PAGEOFF]
	bl	_objc_release
Lloh1401:
	adrp	x8, _gLastLandscapeRotation@PAGE
	mov	w9, #90                         ; =0x5a
	str	w9, [x8, _gLastLandscapeRotation@PAGEOFF]
Lloh1402:
	adrp	x8, _gDetectRawFBS@PAGE
	str	wzr, [x8, _gDetectRawFBS@PAGEOFF]
Lloh1403:
	adrp	x8, _gDetectRawActive@PAGE
	str	wzr, [x8, _gDetectRawActive@PAGEOFF]
Lloh1404:
	adrp	x8, _gDetectRawScene@PAGE
	str	wzr, [x8, _gDetectRawScene@PAGEOFF]
Lloh1405:
	adrp	x8, _gDetectRawUI@PAGE
	str	wzr, [x8, _gDetectRawUI@PAGEOFF]
Lloh1406:
	adrp	x8, _gDetectRawDevice@PAGE
	str	wzr, [x8, _gDetectRawDevice@PAGEOFF]
Lloh1407:
	adrp	x8, _gGeomStampValid@PAGE
	strb	wzr, [x8, _gGeomStampValid@PAGEOFF]
Lloh1408:
	adrp	x8, _gGeomStampMode@PAGE
	mov	w9, #-1                         ; =0xffffffff
	str	w9, [x8, _gGeomStampMode@PAGEOFF]
Lloh1409:
	adrp	x8, _gGeomStampRot@PAGE
	str	w9, [x8, _gGeomStampRot@PAGEOFF]
Lloh1410:
	adrp	x8, _gWindowSBpid@PAGE
	str	xzr, [x8, _gWindowSBpid@PAGEOFF]
Lloh1411:
	adrp	x8, _gAppliedSBpid@PAGE
	str	xzr, [x8, _gAppliedSBpid@PAGEOFF]
Lloh1412:
	adrp	x8, _gPrefEnabledValid@PAGE
	strb	wzr, [x8, _gPrefEnabledValid@PAGEOFF]
Lloh1413:
	adrp	x8, _gLastPrefEnabled@PAGE
	strb	wzr, [x8, _gLastPrefEnabled@PAGEOFF]
Lloh1414:
	adrp	x8, __MergedGlobals@PAGE
Lloh1415:
	add	x8, x8, __MergedGlobals@PAGEOFF
	add	x9, x8, #4
	stlr	wzr, [x9]
	stlr	wzr, [x8]
Ltmp1251:
Lloh1416:
	adrp	x0, _gLock@PAGE
Lloh1417:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1252:
; %bb.3:
Lloh1418:
	adrp	x8, _gState@PAGE+2376
Lloh1419:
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
Ltmp1253:
Lloh1420:
	adrp	x0, _gLock@PAGE
Lloh1421:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1254:
; %bb.4:
Lloh1422:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh1423:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh1424:
	ldr	d0, [x8]
	fmov	d1, #12.00000000
	fadd	d0, d0, d1
Lloh1425:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1426:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1427:
	ldr	w8, [x8]
Ltmp1255:
	str	x8, [sp, #8]
	str	d0, [sp]
Lloh1428:
	adrp	x0, l__unnamed_cfstring_.388@PAGE
Lloh1429:
	add	x0, x0, l__unnamed_cfstring_.388@PAGEOFF
	bl	_rl_log
Ltmp1256:
; %bb.5:
Ltmp1257:
Lloh1430:
	adrp	x0, l_.str.389@PAGE
Lloh1431:
	add	x0, x0, l_.str.389@PAGEOFF
Lloh1432:
	adrp	x1, ___block_literal_global@PAGE
Lloh1433:
	add	x1, x1, ___block_literal_global@PAGEOFF
	bl	_rl_pref_changed
Ltmp1258:
; %bb.6:
Ltmp1259:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1260:
; %bb.7:
Ltmp1261:
	mov	x19, x0
Lloh1434:
	adrp	x0, ___block_literal_global.391@PAGE
Lloh1435:
	add	x0, x0, ___block_literal_global.391@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1262:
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
	tbz	x16, #62, Ltmp1604
	brk	#0xc471
Ltmp1604:
	b	_objc_release
LBB30_9:
Ltmp1263:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB30_14
; %bb.10:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1436:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1437:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1438:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1439:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1264:
	str	x19, [sp]
Lloh1440:
	adrp	x2, l__unnamed_cfstring_.403@PAGE
Lloh1441:
	add	x2, x2, l__unnamed_cfstring_.403@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1265:
; %bb.11:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp1266:
	str	x19, [sp]
Lloh1442:
	adrp	x0, l__unnamed_cfstring_.406@PAGE
Lloh1443:
	add	x0, x0, l__unnamed_cfstring_.406@PAGEOFF
	bl	_rl_log
Ltmp1267:
; %bb.12:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1605
	brk	#0xc471
Ltmp1605:
	b	_objc_end_catch
LBB30_13:
Ltmp1268:
	mov	x19, x0
	bl	_objc_end_catch
LBB30_14:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdrp	Lloh1385, Lloh1386
	.loh AdrpAdd	Lloh1416, Lloh1417
	.loh AdrpAdd	Lloh1414, Lloh1415
	.loh AdrpAdrp	Lloh1413, Lloh1414
	.loh AdrpAdrp	Lloh1412, Lloh1413
	.loh AdrpAdrp	Lloh1411, Lloh1412
	.loh AdrpAdrp	Lloh1410, Lloh1411
	.loh AdrpAdrp	Lloh1409, Lloh1410
	.loh AdrpAdrp	Lloh1408, Lloh1409
	.loh AdrpAdrp	Lloh1407, Lloh1408
	.loh AdrpAdrp	Lloh1406, Lloh1407
	.loh AdrpAdrp	Lloh1405, Lloh1406
	.loh AdrpAdrp	Lloh1404, Lloh1405
	.loh AdrpAdrp	Lloh1403, Lloh1404
	.loh AdrpAdrp	Lloh1402, Lloh1403
	.loh AdrpAdrp	Lloh1401, Lloh1402
	.loh AdrpAdd	Lloh1399, Lloh1400
	.loh AdrpAdrp	Lloh1397, Lloh1398
	.loh AdrpAdrp	Lloh1396, Lloh1397
	.loh AdrpAdrp	Lloh1395, Lloh1396
	.loh AdrpAdrp	Lloh1394, Lloh1395
	.loh AdrpAdd	Lloh1392, Lloh1393
	.loh AdrpLdrGot	Lloh1390, Lloh1391
	.loh AdrpAdrp	Lloh1389, Lloh1394
	.loh AdrpAdrp	Lloh1388, Lloh1389
	.loh AdrpAdrp	Lloh1387, Lloh1388
	.loh AdrpAdd	Lloh1420, Lloh1421
	.loh AdrpAdd	Lloh1418, Lloh1419
	.loh AdrpAdd	Lloh1428, Lloh1429
	.loh AdrpLdrGotLdr	Lloh1425, Lloh1426, Lloh1427
	.loh AdrpLdrGotLdr	Lloh1422, Lloh1423, Lloh1424
	.loh AdrpAdd	Lloh1432, Lloh1433
	.loh AdrpAdd	Lloh1430, Lloh1431
	.loh AdrpAdd	Lloh1434, Lloh1435
	.loh AdrpAdd	Lloh1440, Lloh1441
	.loh AdrpLdr	Lloh1438, Lloh1439
	.loh AdrpAdrp	Lloh1436, Lloh1438
	.loh AdrpLdr	Lloh1436, Lloh1437
	.loh AdrpAdd	Lloh1442, Lloh1443
Lfunc_end21:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table30:
Lexception21:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase21-Lttbaseref21
Lttbaseref21:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end21-Lcst_begin21
Lcst_begin21:
	.uleb128 Lfunc_begin21-Lfunc_begin21    ; >> Call Site 1 <<
	.uleb128 Ltmp1251-Lfunc_begin21         ;   Call between Lfunc_begin21 and Ltmp1251
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1251-Lfunc_begin21         ; >> Call Site 2 <<
	.uleb128 Ltmp1262-Ltmp1251              ;   Call between Ltmp1251 and Ltmp1262
	.uleb128 Ltmp1263-Lfunc_begin21         ;     jumps to Ltmp1263
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1262-Lfunc_begin21         ; >> Call Site 3 <<
	.uleb128 Ltmp1264-Ltmp1262              ;   Call between Ltmp1262 and Ltmp1264
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1264-Lfunc_begin21         ; >> Call Site 4 <<
	.uleb128 Ltmp1265-Ltmp1264              ;   Call between Ltmp1264 and Ltmp1265
	.uleb128 Ltmp1268-Lfunc_begin21         ;     jumps to Ltmp1268
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1265-Lfunc_begin21         ; >> Call Site 5 <<
	.uleb128 Ltmp1266-Ltmp1265              ;   Call between Ltmp1265 and Ltmp1266
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1266-Lfunc_begin21         ; >> Call Site 6 <<
	.uleb128 Ltmp1267-Ltmp1266              ;   Call between Ltmp1266 and Ltmp1267
	.uleb128 Ltmp1268-Lfunc_begin21         ;     jumps to Ltmp1268
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1267-Lfunc_begin21         ; >> Call Site 7 <<
	.uleb128 Lfunc_end21-Ltmp1267           ;   Call between Ltmp1267 and Lfunc_end21
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end21:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1606:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1606
Lttbase21:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __touchguard_ctor_block_invoke
___touchguard_ctor_block_invoke:        ; @__touchguard_ctor_block_invoke
Lfunc_begin22:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception22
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
	b.ne	LBB31_10
; %bb.1:
Ltmp1269:
Lloh1444:
	adrp	x0, l__unnamed_cfstring_.177@PAGE
Lloh1445:
	add	x0, x0, l__unnamed_cfstring_.177@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_tg_pref_bool
Ltmp1270:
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
Ltmp1272:
Lloh1446:
	adrp	x0, _gLock@PAGE
Lloh1447:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1273:
; %bb.3:
	adrp	x20, _gState@PAGE+2504
	ldrb	w22, [x20, _gState@PAGEOFF+2504]
Ltmp1274:
Lloh1448:
	adrp	x0, _gLock@PAGE
Lloh1449:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1275:
; %bb.4:
	cbz	w22, LBB31_9
; %bb.5:
	and	w8, w19, w21
	tbnz	w8, #0, LBB31_9
; %bb.6:
Lloh1450:
	adrp	x8, __MergedGlobals@PAGE
Lloh1451:
	add	x8, x8, __MergedGlobals@PAGEOFF
	add	x9, x8, #4
	stlr	wzr, [x9]
	stlr	wzr, [x8]
Ltmp1276:
Lloh1452:
	adrp	x0, _gLock@PAGE
Lloh1453:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1277:
; %bb.7:
	strb	wzr, [x20, _gState@PAGEOFF+2504]
Ltmp1278:
Lloh1454:
	adrp	x0, _gLock@PAGE
Lloh1455:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1279:
; %bb.8:
Ltmp1280:
Lloh1456:
	adrp	x0, l__unnamed_cfstring_.609@PAGE
Lloh1457:
	add	x0, x0, l__unnamed_cfstring_.609@PAGEOFF
	bl	_rl_log
Ltmp1281:
LBB31_9:
Ltmp1282:
	mov	w0, #1                          ; =0x1
	bl	_tg_apply_state
Ltmp1283:
LBB31_10:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
LBB31_11:
Ltmp1271:
	b	LBB31_13
LBB31_12:
Ltmp1284:
LBB31_13:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB31_18
; %bb.14:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1458:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1459:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1460:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1461:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1285:
	str	x19, [sp]
Lloh1462:
	adrp	x2, l__unnamed_cfstring_.612@PAGE
Lloh1463:
	add	x2, x2, l__unnamed_cfstring_.612@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1286:
; %bb.15:
Ltmp1287:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp1288:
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
	tbz	x16, #62, Ltmp1607
	brk	#0xc471
Ltmp1607:
	b	_objc_end_catch
LBB31_17:
Ltmp1289:
	mov	x19, x0
	bl	_objc_end_catch
LBB31_18:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1444, Lloh1445
	.loh AdrpAdd	Lloh1446, Lloh1447
	.loh AdrpAdd	Lloh1448, Lloh1449
	.loh AdrpAdd	Lloh1452, Lloh1453
	.loh AdrpAdd	Lloh1450, Lloh1451
	.loh AdrpAdd	Lloh1454, Lloh1455
	.loh AdrpAdd	Lloh1456, Lloh1457
	.loh AdrpAdd	Lloh1462, Lloh1463
	.loh AdrpLdr	Lloh1460, Lloh1461
	.loh AdrpAdrp	Lloh1458, Lloh1460
	.loh AdrpLdr	Lloh1458, Lloh1459
Lfunc_end22:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table31:
Lexception22:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase22-Lttbaseref22
Lttbaseref22:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end22-Lcst_begin22
Lcst_begin22:
	.uleb128 Ltmp1269-Lfunc_begin22         ; >> Call Site 1 <<
	.uleb128 Ltmp1270-Ltmp1269              ;   Call between Ltmp1269 and Ltmp1270
	.uleb128 Ltmp1271-Lfunc_begin22         ;     jumps to Ltmp1271
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1272-Lfunc_begin22         ; >> Call Site 2 <<
	.uleb128 Ltmp1283-Ltmp1272              ;   Call between Ltmp1272 and Ltmp1283
	.uleb128 Ltmp1284-Lfunc_begin22         ;     jumps to Ltmp1284
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1283-Lfunc_begin22         ; >> Call Site 3 <<
	.uleb128 Ltmp1285-Ltmp1283              ;   Call between Ltmp1283 and Ltmp1285
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1285-Lfunc_begin22         ; >> Call Site 4 <<
	.uleb128 Ltmp1288-Ltmp1285              ;   Call between Ltmp1285 and Ltmp1288
	.uleb128 Ltmp1289-Lfunc_begin22         ;     jumps to Ltmp1289
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1288-Lfunc_begin22         ; >> Call Site 5 <<
	.uleb128 Lfunc_end22-Ltmp1288           ;   Call between Ltmp1288 and Lfunc_end22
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
Ltmp1608:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1608
Lttbase22:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __touchguard_ctor_block_invoke_2
___touchguard_ctor_block_invoke_2:      ; @__touchguard_ctor_block_invoke_2
Lfunc_begin23:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception23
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
	b.ne	LBB32_7
; %bb.1:
Ltmp1290:
	bl	_tg_start_timer
Ltmp1291:
; %bb.2:
Ltmp1292:
	bl	_tg_drop_stale_window_if_needed
Ltmp1293:
; %bb.3:
Ltmp1294:
	mov	w0, #1                          ; =0x1
	bl	_tg_apply_state
Ltmp1295:
; %bb.4:
Ltmp1297:
Lloh1464:
	adrp	x0, _gLock@PAGE
Lloh1465:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1298:
; %bb.5:
Lloh1466:
	adrp	x8, _gState@PAGE
Lloh1467:
	add	x8, x8, _gState@PAGEOFF
	ldr	w19, [x8, #2376]
	ldr	w20, [x8, #1576]
	ldrb	w21, [x8]
	ldrb	w23, [x8, #2504]
	ldrb	w22, [x8, #2380]
Ltmp1299:
Lloh1468:
	adrp	x0, _gLock@PAGE
Lloh1469:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1300:
; %bb.6:
	adrp	x8, _gWindowShown@PAGE
	ldrb	w8, [x8, _gWindowShown@PAGEOFF]
Ltmp1301:
	stp	x23, x8, [sp, #32]
	stp	x21, x22, [sp, #16]
	stp	x19, x20, [sp]
Lloh1470:
	adrp	x0, l__unnamed_cfstring_.394@PAGE
Lloh1471:
	add	x0, x0, l__unnamed_cfstring_.394@PAGEOFF
	bl	_rl_log
Ltmp1302:
LBB32_7:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
LBB32_8:
Ltmp1303:
	b	LBB32_10
LBB32_9:
Ltmp1296:
LBB32_10:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB32_15
; %bb.11:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1472:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1473:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1474:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1475:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1304:
	str	x19, [sp]
Lloh1476:
	adrp	x2, l__unnamed_cfstring_.397@PAGE
Lloh1477:
	add	x2, x2, l__unnamed_cfstring_.397@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1305:
; %bb.12:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp1306:
	str	x19, [sp]
Lloh1478:
	adrp	x0, l__unnamed_cfstring_.400@PAGE
Lloh1479:
	add	x0, x0, l__unnamed_cfstring_.400@PAGEOFF
	bl	_rl_log
Ltmp1307:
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
	tbz	x16, #62, Ltmp1609
	brk	#0xc471
Ltmp1609:
	b	_objc_end_catch
LBB32_14:
Ltmp1308:
	mov	x19, x0
	bl	_objc_end_catch
LBB32_15:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1464, Lloh1465
	.loh AdrpAdd	Lloh1468, Lloh1469
	.loh AdrpAdd	Lloh1466, Lloh1467
	.loh AdrpAdd	Lloh1470, Lloh1471
	.loh AdrpAdd	Lloh1476, Lloh1477
	.loh AdrpLdr	Lloh1474, Lloh1475
	.loh AdrpAdrp	Lloh1472, Lloh1474
	.loh AdrpLdr	Lloh1472, Lloh1473
	.loh AdrpAdd	Lloh1478, Lloh1479
Lfunc_end23:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table32:
Lexception23:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase23-Lttbaseref23
Lttbaseref23:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end23-Lcst_begin23
Lcst_begin23:
	.uleb128 Ltmp1290-Lfunc_begin23         ; >> Call Site 1 <<
	.uleb128 Ltmp1295-Ltmp1290              ;   Call between Ltmp1290 and Ltmp1295
	.uleb128 Ltmp1296-Lfunc_begin23         ;     jumps to Ltmp1296
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1297-Lfunc_begin23         ; >> Call Site 2 <<
	.uleb128 Ltmp1302-Ltmp1297              ;   Call between Ltmp1297 and Ltmp1302
	.uleb128 Ltmp1303-Lfunc_begin23         ;     jumps to Ltmp1303
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1302-Lfunc_begin23         ; >> Call Site 3 <<
	.uleb128 Ltmp1304-Ltmp1302              ;   Call between Ltmp1302 and Ltmp1304
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1304-Lfunc_begin23         ; >> Call Site 4 <<
	.uleb128 Ltmp1305-Ltmp1304              ;   Call between Ltmp1304 and Ltmp1305
	.uleb128 Ltmp1308-Lfunc_begin23         ;     jumps to Ltmp1308
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1305-Lfunc_begin23         ; >> Call Site 5 <<
	.uleb128 Ltmp1306-Ltmp1305              ;   Call between Ltmp1305 and Ltmp1306
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1306-Lfunc_begin23         ; >> Call Site 6 <<
	.uleb128 Ltmp1307-Ltmp1306              ;   Call between Ltmp1306 and Ltmp1307
	.uleb128 Ltmp1308-Lfunc_begin23         ;     jumps to Ltmp1308
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1307-Lfunc_begin23         ; >> Call Site 7 <<
	.uleb128 Lfunc_end23-Ltmp1307           ;   Call between Ltmp1307 and Lfunc_end23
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
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1610:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1610
Lttbase23:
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
Lloh1480:
	adrp	x8, _gWindowShown@PAGE
	strb	wzr, [x8, _gWindowShown@PAGEOFF]
Lloh1481:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh1482:
	adrp	x8, _gRingBroken@PAGE
	strb	wzr, [x8, _gRingBroken@PAGEOFF]
Lloh1483:
	adrp	x8, _gGeomStampValid@PAGE
	strb	wzr, [x8, _gGeomStampValid@PAGEOFF]
Lloh1484:
	adrp	x8, _CGRectZero@GOTPAGE
Lloh1485:
	ldr	x8, [x8, _CGRectZero@GOTPAGEOFF]
Lloh1486:
	adrp	x9, _gBounds@PAGE
Lloh1487:
	add	x9, x9, _gBounds@PAGEOFF
	ldp	q0, q1, [x8]
	stp	q0, q1, [x9]
	adrp	x8, _gWindowSBpid@PAGE
	str	xzr, [x8, _gWindowSBpid@PAGEOFF]
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh1486, Lloh1487
	.loh AdrpLdrGot	Lloh1484, Lloh1485
	.loh AdrpAdrp	Lloh1483, Lloh1484
	.loh AdrpAdrp	Lloh1482, Lloh1483
	.loh AdrpAdrp	Lloh1481, Lloh1482
	.loh AdrpAdrp	Lloh1480, Lloh1481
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
	cbnz	x8, LBB34_2
; %bb.1:
Lloh1488:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGE
Lloh1489:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGEOFF]
Lloh1490:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.326@PAGE
Lloh1491:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.326@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, _gRetiredProxies@PAGEOFF]
	str	x0, [x19, _gRetiredProxies@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
LBB34_2:
Lloh1492:
	adrp	x8, _gWin@PAGE
Lloh1493:
	ldr	x2, [x8, _gWin@PAGEOFF]
	adrp	x20, _OBJC_SELECTOR_REFERENCES_.340@PAGE
	cbz	x2, LBB34_4
; %bb.3:
	ldr	x0, [x19, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x20, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	bl	_objc_msgSend
LBB34_4:
Lloh1494:
	adrp	x8, _gRoot@PAGE
Lloh1495:
	ldr	x2, [x8, _gRoot@PAGEOFF]
	cbz	x2, LBB34_6
; %bb.5:
	ldr	x0, [x19, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x20, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	bl	_objc_msgSend
LBB34_6:
	adrp	x21, _gRingLayers@PAGE
	ldr	x0, [x21, _gRingLayers@PAGEOFF]
Lloh1496:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.357@PAGE
Lloh1497:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.357@PAGEOFF]
	bl	_objc_msgSend
	cbz	x0, LBB34_8
; %bb.7:
	ldr	x0, [x19, _gRetiredProxies@PAGEOFF]
	ldr	x2, [x21, _gRingLayers@PAGEOFF]
Lloh1498:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.417@PAGE
Lloh1499:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.417@PAGEOFF]
	bl	_objc_msgSend
LBB34_8:
Lloh1500:
	adrp	x8, _gClearColor@PAGE
Lloh1501:
	ldr	x2, [x8, _gClearColor@PAGEOFF]
	cbz	x2, LBB34_10
; %bb.9:
	ldr	x0, [x19, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x20, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	bl	_objc_msgSend
LBB34_10:
Lloh1502:
	adrp	x8, _gRingColor@PAGE
Lloh1503:
	ldr	x2, [x8, _gRingColor@PAGEOFF]
	cbz	x2, LBB34_12
; %bb.11:
	ldr	x0, [x19, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x20, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1611
	brk	#0xc471
Ltmp1611:
	b	_objc_msgSend
LBB34_12:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh1490, Lloh1491
	.loh AdrpAdrp	Lloh1488, Lloh1490
	.loh AdrpLdr	Lloh1488, Lloh1489
	.loh AdrpLdr	Lloh1492, Lloh1493
	.loh AdrpLdr	Lloh1494, Lloh1495
	.loh AdrpLdr	Lloh1496, Lloh1497
	.loh AdrpLdr	Lloh1498, Lloh1499
	.loh AdrpLdr	Lloh1500, Lloh1501
	.loh AdrpLdr	Lloh1502, Lloh1503
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tg_pref_bool
_tg_pref_bool:                          ; @tg_pref_bool
Lfunc_begin24:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception24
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
Ltmp1309:
Lloh1504:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1505:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	mov	x1, x20
	bl	_prefs_get
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1310:
; %bb.1:
	mov	x21, x0
Lloh1506:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.425@PAGE
Lloh1507:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.425@PAGEOFF]
Ltmp1311:
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp1312:
; %bb.2:
	tbz	w0, #0, LBB35_5
; %bb.3:
Ltmp1313:
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
Ltmp1314:
; %bb.4:
	mov	x19, x0
LBB35_5:
	mov	x0, x21
	bl	_objc_release
LBB35_6:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB35_7:
Ltmp1315:
	cmp	w1, #1
	b.ne	LBB35_9
; %bb.8:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB35_6
LBB35_9:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1504, Lloh1505
	.loh AdrpLdr	Lloh1506, Lloh1507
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
	.uleb128 Lfunc_begin24-Lfunc_begin24    ; >> Call Site 1 <<
	.uleb128 Ltmp1309-Lfunc_begin24         ;   Call between Lfunc_begin24 and Ltmp1309
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1309-Lfunc_begin24         ; >> Call Site 2 <<
	.uleb128 Ltmp1314-Ltmp1309              ;   Call between Ltmp1309 and Ltmp1314
	.uleb128 Ltmp1315-Lfunc_begin24         ;     jumps to Ltmp1315
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1314-Lfunc_begin24         ; >> Call Site 3 <<
	.uleb128 Lfunc_end24-Ltmp1314           ;   Call between Ltmp1314 and Lfunc_end24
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
Ltmp1612:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1612
Lttbase24:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_pref_double
_tg_pref_double:                        ; @tg_pref_double
Lfunc_begin25:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception25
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
Ltmp1316:
Lloh1508:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1509:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	mov	x1, x19
	bl	_prefs_get
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1317:
; %bb.1:
	mov	x20, x0
Lloh1510:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.427@PAGE
Lloh1511:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.427@PAGEOFF]
Ltmp1318:
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp1319:
; %bb.2:
	tbz	w0, #0, LBB36_5
; %bb.3:
Ltmp1321:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp1322:
; %bb.4:
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
	mov	x9, #9218868437227405312        ; =0x7ff0000000000000
	cmp	x8, x9
	fcsel	d8, d0, d8, lt
LBB36_5:
	mov	x0, x20
	bl	_objc_release
LBB36_6:
	mov	x0, x19
	bl	_objc_release
	mov.16b	v0, v8
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #64               ; 16-byte Folded Reload
	retab
LBB36_7:
Ltmp1323:
	b	LBB36_9
LBB36_8:
Ltmp1320:
LBB36_9:
	cmp	w1, #1
	b.ne	LBB36_11
; %bb.10:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB36_6
LBB36_11:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1508, Lloh1509
	.loh AdrpLdr	Lloh1510, Lloh1511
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
	.uleb128 Lfunc_begin25-Lfunc_begin25    ; >> Call Site 1 <<
	.uleb128 Ltmp1316-Lfunc_begin25         ;   Call between Lfunc_begin25 and Ltmp1316
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1316-Lfunc_begin25         ; >> Call Site 2 <<
	.uleb128 Ltmp1319-Ltmp1316              ;   Call between Ltmp1316 and Ltmp1319
	.uleb128 Ltmp1320-Lfunc_begin25         ;     jumps to Ltmp1320
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1321-Lfunc_begin25         ; >> Call Site 3 <<
	.uleb128 Ltmp1322-Ltmp1321              ;   Call between Ltmp1321 and Ltmp1322
	.uleb128 Ltmp1323-Lfunc_begin25         ;     jumps to Ltmp1323
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1322-Lfunc_begin25         ; >> Call Site 4 <<
	.uleb128 Lfunc_end25-Ltmp1322           ;   Call between Ltmp1322 and Lfunc_end25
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
Ltmp1613:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1613
Lttbase25:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_pref_string
_tg_pref_string:                        ; @tg_pref_string
Lfunc_begin26:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception26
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
Ltmp1324:
Lloh1512:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1513:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	mov	x1, x19
	bl	_prefs_get
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1325:
; %bb.1:
	mov	x21, x0
Lloh1514:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1515:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp1326:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1327:
; %bb.2:
Ltmp1328:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp1329:
; %bb.3:
	tbz	w0, #0, LBB37_5
; %bb.4:
	mov	x0, x21
	bl	_objc_retain
	mov	x22, x21
	b	LBB37_11
LBB37_5:
Lloh1516:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh1517:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1330:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1331:
; %bb.6:
Ltmp1332:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp1333:
; %bb.7:
	tbz	w0, #0, LBB37_10
; %bb.8:
Lloh1518:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.438@PAGE
Lloh1519:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.438@PAGEOFF]
Ltmp1334:
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1335:
; %bb.9:
	mov	x22, x0
	b	LBB37_11
LBB37_10:
	mov	x0, x20
	bl	_objc_retain
	mov	x22, x20
LBB37_11:
	mov	x0, x21
	bl	_objc_release
LBB37_12:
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
	tbz	x16, #62, Ltmp1614
	brk	#0xc471
Ltmp1614:
	b	_objc_autoreleaseReturnValue
LBB37_13:
Ltmp1336:
	cmp	w1, #1
	b.ne	LBB37_15
; %bb.14:
	bl	_objc_begin_catch
	mov	x0, x20
	bl	_objc_retain
	bl	_objc_end_catch
	mov	x22, x20
	b	LBB37_12
LBB37_15:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1512, Lloh1513
	.loh AdrpLdr	Lloh1514, Lloh1515
	.loh AdrpLdr	Lloh1516, Lloh1517
	.loh AdrpLdr	Lloh1518, Lloh1519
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
	.uleb128 Ltmp1324-Lfunc_begin26         ;   Call between Lfunc_begin26 and Ltmp1324
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1324-Lfunc_begin26         ; >> Call Site 2 <<
	.uleb128 Ltmp1329-Ltmp1324              ;   Call between Ltmp1324 and Ltmp1329
	.uleb128 Ltmp1336-Lfunc_begin26         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1329-Lfunc_begin26         ; >> Call Site 3 <<
	.uleb128 Ltmp1330-Ltmp1329              ;   Call between Ltmp1329 and Ltmp1330
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1330-Lfunc_begin26         ; >> Call Site 4 <<
	.uleb128 Ltmp1335-Ltmp1330              ;   Call between Ltmp1330 and Ltmp1335
	.uleb128 Ltmp1336-Lfunc_begin26         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1335-Lfunc_begin26         ; >> Call Site 5 <<
	.uleb128 Lfunc_end26-Ltmp1335           ;   Call between Ltmp1335 and Lfunc_end26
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
Ltmp1615:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1615
Lttbase26:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_active_scene
_tg_active_scene:                       ; @tg_active_scene
Lfunc_begin27:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception27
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
Lloh1520:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1521:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1522:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh1523:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.486@PAGE
Lloh1524:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.486@PAGEOFF]
Lloh1525:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.488@PAGE
Lloh1526:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.488@PAGEOFF]
Ltmp1337:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1338:
; %bb.1:
Ltmp1339:
	mov	x19, x0
Lloh1527:
	adrp	x0, l__unnamed_cfstring_.491@PAGE
Lloh1528:
	add	x0, x0, l__unnamed_cfstring_.491@PAGEOFF
	bl	_NSSelectorFromString
	mov	x1, x0
Ltmp1340:
; %bb.2:
Ltmp1341:
	mov	x0, x19
	bl	_objc_opt_respondsToSelector
Ltmp1342:
; %bb.3:
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.410@PAGE
	str	x19, [sp, #8]                   ; 8-byte Folded Spill
	tbz	w0, #0, LBB38_26
; %bb.4:
Ltmp1344:
Lloh1529:
	adrp	x0, l__unnamed_cfstring_.491@PAGE
Lloh1530:
	add	x0, x0, l__unnamed_cfstring_.491@PAGEOFF
	bl	_NSSelectorFromString
Ltmp1345:
; %bb.5:
	mov	x2, x0
Lloh1531:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.493@PAGE
Lloh1532:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.493@PAGEOFF]
Ltmp1346:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1347:
; %bb.6:
	mov	x28, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_.410@PAGEOFF]
Ltmp1349:
Lloh1533:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh1534:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1350:
; %bb.7:
	mov	x24, x0
	cbz	x0, LBB38_24
; %bb.8:
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
Lloh1535:
	adrp	x25, l__unnamed_nsarray_@PAGE
Lloh1536:
	add	x25, x25, l__unnamed_nsarray_@PAGEOFF
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.501@PAGE
LBB38_9:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB38_10 Depth 2
	mov	x27, #0                         ; =0x0
LBB38_10:                               ;   Parent Loop BB38_9 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB38_12
; %bb.11:                               ;   in Loop: Header=BB38_10 Depth=2
Ltmp1352:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp1353:
LBB38_12:                               ;   in Loop: Header=BB38_10 Depth=2
	ldr	x8, [sp, #104]
	add	x8, x8, x27, lsl #3
	ldr	x0, [x8]
Ltmp1355:
	bl	_NSSelectorFromString
Ltmp1356:
; %bb.13:                               ;   in Loop: Header=BB38_10 Depth=2
	cbz	x28, LBB38_21
; %bb.14:                               ;   in Loop: Header=BB38_10 Depth=2
Ltmp1357:
	mov	x21, x0
	mov	x0, x28
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp1358:
; %bb.15:                               ;   in Loop: Header=BB38_10 Depth=2
	tbz	w0, #0, LBB38_21
; %bb.16:                               ;   in Loop: Header=BB38_10 Depth=2
Ltmp1360:
	mov	x0, x28
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1361:
; %bb.17:                               ;   in Loop: Header=BB38_10 Depth=2
	mov	x21, x0
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.501@PAGEOFF]
Ltmp1362:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1363:
; %bb.18:                               ;   in Loop: Header=BB38_10 Depth=2
Ltmp1364:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp1365:
; %bb.19:                               ;   in Loop: Header=BB38_10 Depth=2
	tbnz	w0, #0, LBB38_50
; %bb.20:                               ;   in Loop: Header=BB38_10 Depth=2
Ltmp1367:
	mov	x0, x21
	bl	_objc_release
Ltmp1368:
LBB38_21:                               ;   in Loop: Header=BB38_10 Depth=2
	add	x27, x27, #1
	cmp	x24, x27
	b.ne	LBB38_10
; %bb.22:                               ;   in Loop: Header=BB38_9 Depth=1
Ltmp1369:
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x25
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1370:
; %bb.23:                               ;   in Loop: Header=BB38_9 Depth=1
	mov	x24, x0
	cbnz	x0, LBB38_9
LBB38_24:
Ltmp1372:
	mov	x0, x28
	bl	_objc_release
Ltmp1373:
; %bb.25:
	ldr	x19, [sp, #8]                   ; 8-byte Folded Reload
LBB38_26:
Ltmp1374:
Lloh1537:
	adrp	x0, l__unnamed_cfstring_.504@PAGE
Lloh1538:
	add	x0, x0, l__unnamed_cfstring_.504@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp1375:
; %bb.27:
	mov	x22, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh1539:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.506@PAGE
Lloh1540:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.506@PAGEOFF]
Ltmp1377:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1378:
; %bb.28:
	mov	x28, x0
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.410@PAGEOFF]
Ltmp1379:
	add	x2, sp, #32
	add	x3, sp, #160
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1380:
; %bb.29:
	mov	x24, x0
	cbz	x0, LBB38_49
; %bb.30:
	mov	x21, x28
	str	xzr, [sp, #24]                  ; 8-byte Folded Spill
	ldr	x8, [sp, #48]
	ldr	x28, [x8]
	mov	x23, #-1                        ; =0xffffffffffffffff
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.501@PAGE
LBB38_31:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB38_32 Depth 2
	mov	x20, #0                         ; =0x0
Lloh1541:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.508@PAGE
Lloh1542:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.508@PAGEOFF]
LBB38_32:                               ;   Parent Loop BB38_31 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB38_34
; %bb.33:                               ;   in Loop: Header=BB38_32 Depth=2
Ltmp1382:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp1383:
LBB38_34:                               ;   in Loop: Header=BB38_32 Depth=2
	ldr	x8, [sp, #40]
	add	x8, x8, x20, lsl #3
	ldr	x26, [x8]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.501@PAGEOFF]
Ltmp1384:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1385:
; %bb.35:                               ;   in Loop: Header=BB38_32 Depth=2
Ltmp1386:
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
Ltmp1387:
; %bb.36:                               ;   in Loop: Header=BB38_32 Depth=2
	tbz	w0, #0, LBB38_45
; %bb.37:                               ;   in Loop: Header=BB38_32 Depth=2
	cbz	x22, LBB38_40
; %bb.38:                               ;   in Loop: Header=BB38_32 Depth=2
Ltmp1389:
	mov	x0, x26
	mov	x1, x22
	bl	_objc_opt_isKindOfClass
Ltmp1390:
; %bb.39:                               ;   in Loop: Header=BB38_32 Depth=2
	mov	x27, x0
	b	LBB38_41
LBB38_40:                               ;   in Loop: Header=BB38_32 Depth=2
	mov	w27, #0                         ; =0x0
LBB38_41:                               ;   in Loop: Header=BB38_32 Depth=2
Ltmp1391:
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
Ltmp1392:
; %bb.42:                               ;   in Loop: Header=BB38_32 Depth=2
	tst	w27, #0x1
	mov	w8, #2                          ; =0x2
	csel	x8, x8, xzr, ne
	cmp	x0, #0
	cinc	x27, x8, eq
	cmp	x27, x23
	b.le	LBB38_45
; %bb.43:                               ;   in Loop: Header=BB38_32 Depth=2
	mov	x0, x26
	bl	_objc_retain
Ltmp1394:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1395:
; %bb.44:                               ;   in Loop: Header=BB38_32 Depth=2
	str	x26, [sp, #24]                  ; 8-byte Folded Spill
	mov	x23, x27
LBB38_45:                               ;   in Loop: Header=BB38_32 Depth=2
	add	x20, x20, #1
	cmp	x24, x20
	b.ne	LBB38_32
; %bb.46:                               ;   in Loop: Header=BB38_31 Depth=1
Ltmp1396:
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x21
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1397:
; %bb.47:                               ;   in Loop: Header=BB38_31 Depth=1
	mov	x24, x0
	cbnz	x0, LBB38_31
; %bb.48:
	mov	x28, x21
	ldr	x21, [sp, #24]                  ; 8-byte Folded Reload
	b	LBB38_50
LBB38_49:
	mov	x21, #0                         ; =0x0
LBB38_50:
Ltmp1399:
	mov	x0, x28
	bl	_objc_release
Ltmp1400:
; %bb.51:
Ltmp1401:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1402:
LBB38_52:
	ldur	x8, [x29, #-96]
Lloh1543:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1544:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1545:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB38_54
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
	tbz	x16, #62, Ltmp1616
	brk	#0xc471
Ltmp1616:
	b	_objc_autoreleaseReturnValue
LBB38_54:
	bl	___stack_chk_fail
LBB38_55:
Ltmp1351:
	b	LBB38_69
LBB38_56:
Ltmp1376:
	b	LBB38_69
LBB38_57:
Ltmp1371:
	b	LBB38_69
LBB38_58:
Ltmp1348:
	b	LBB38_69
LBB38_59:
Ltmp1381:
	b	LBB38_69
LBB38_60:
Ltmp1343:
	b	LBB38_69
LBB38_61:
Ltmp1398:
	b	LBB38_69
LBB38_62:
Ltmp1354:
	b	LBB38_69
LBB38_63:
Ltmp1366:
	b	LBB38_69
LBB38_64:
Ltmp1359:
	b	LBB38_69
LBB38_65:
Ltmp1403:
LBB38_66:
	bl	__Unwind_Resume
LBB38_67:
Ltmp1393:
	b	LBB38_69
LBB38_68:
Ltmp1388:
LBB38_69:
	cmp	w1, #1
	b.ne	LBB38_66
; %bb.70:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB38_52
	.loh AdrpLdr	Lloh1525, Lloh1526
	.loh AdrpAdrp	Lloh1523, Lloh1525
	.loh AdrpLdr	Lloh1523, Lloh1524
	.loh AdrpLdrGotLdr	Lloh1520, Lloh1521, Lloh1522
	.loh AdrpAdd	Lloh1527, Lloh1528
	.loh AdrpAdd	Lloh1529, Lloh1530
	.loh AdrpLdr	Lloh1531, Lloh1532
	.loh AdrpAdd	Lloh1533, Lloh1534
	.loh AdrpAdd	Lloh1535, Lloh1536
	.loh AdrpAdd	Lloh1537, Lloh1538
	.loh AdrpLdr	Lloh1539, Lloh1540
	.loh AdrpLdr	Lloh1541, Lloh1542
	.loh AdrpLdrGotLdr	Lloh1543, Lloh1544, Lloh1545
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
	.uleb128 Ltmp1337-Lfunc_begin27         ; >> Call Site 1 <<
	.uleb128 Ltmp1342-Ltmp1337              ;   Call between Ltmp1337 and Ltmp1342
	.uleb128 Ltmp1343-Lfunc_begin27         ;     jumps to Ltmp1343
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1344-Lfunc_begin27         ; >> Call Site 2 <<
	.uleb128 Ltmp1347-Ltmp1344              ;   Call between Ltmp1344 and Ltmp1347
	.uleb128 Ltmp1348-Lfunc_begin27         ;     jumps to Ltmp1348
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1349-Lfunc_begin27         ; >> Call Site 3 <<
	.uleb128 Ltmp1350-Ltmp1349              ;   Call between Ltmp1349 and Ltmp1350
	.uleb128 Ltmp1351-Lfunc_begin27         ;     jumps to Ltmp1351
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1352-Lfunc_begin27         ; >> Call Site 4 <<
	.uleb128 Ltmp1353-Ltmp1352              ;   Call between Ltmp1352 and Ltmp1353
	.uleb128 Ltmp1354-Lfunc_begin27         ;     jumps to Ltmp1354
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1355-Lfunc_begin27         ; >> Call Site 5 <<
	.uleb128 Ltmp1358-Ltmp1355              ;   Call between Ltmp1355 and Ltmp1358
	.uleb128 Ltmp1359-Lfunc_begin27         ;     jumps to Ltmp1359
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1360-Lfunc_begin27         ; >> Call Site 6 <<
	.uleb128 Ltmp1365-Ltmp1360              ;   Call between Ltmp1360 and Ltmp1365
	.uleb128 Ltmp1366-Lfunc_begin27         ;     jumps to Ltmp1366
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1367-Lfunc_begin27         ; >> Call Site 7 <<
	.uleb128 Ltmp1368-Ltmp1367              ;   Call between Ltmp1367 and Ltmp1368
	.uleb128 Ltmp1403-Lfunc_begin27         ;     jumps to Ltmp1403
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1369-Lfunc_begin27         ; >> Call Site 8 <<
	.uleb128 Ltmp1370-Ltmp1369              ;   Call between Ltmp1369 and Ltmp1370
	.uleb128 Ltmp1371-Lfunc_begin27         ;     jumps to Ltmp1371
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1372-Lfunc_begin27         ; >> Call Site 9 <<
	.uleb128 Ltmp1373-Ltmp1372              ;   Call between Ltmp1372 and Ltmp1373
	.uleb128 Ltmp1403-Lfunc_begin27         ;     jumps to Ltmp1403
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1374-Lfunc_begin27         ; >> Call Site 10 <<
	.uleb128 Ltmp1375-Ltmp1374              ;   Call between Ltmp1374 and Ltmp1375
	.uleb128 Ltmp1376-Lfunc_begin27         ;     jumps to Ltmp1376
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1377-Lfunc_begin27         ; >> Call Site 11 <<
	.uleb128 Ltmp1380-Ltmp1377              ;   Call between Ltmp1377 and Ltmp1380
	.uleb128 Ltmp1381-Lfunc_begin27         ;     jumps to Ltmp1381
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1382-Lfunc_begin27         ; >> Call Site 12 <<
	.uleb128 Ltmp1387-Ltmp1382              ;   Call between Ltmp1382 and Ltmp1387
	.uleb128 Ltmp1388-Lfunc_begin27         ;     jumps to Ltmp1388
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1389-Lfunc_begin27         ; >> Call Site 13 <<
	.uleb128 Ltmp1392-Ltmp1389              ;   Call between Ltmp1389 and Ltmp1392
	.uleb128 Ltmp1393-Lfunc_begin27         ;     jumps to Ltmp1393
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1392-Lfunc_begin27         ; >> Call Site 14 <<
	.uleb128 Ltmp1394-Ltmp1392              ;   Call between Ltmp1392 and Ltmp1394
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1394-Lfunc_begin27         ; >> Call Site 15 <<
	.uleb128 Ltmp1395-Ltmp1394              ;   Call between Ltmp1394 and Ltmp1395
	.uleb128 Ltmp1403-Lfunc_begin27         ;     jumps to Ltmp1403
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1396-Lfunc_begin27         ; >> Call Site 16 <<
	.uleb128 Ltmp1397-Ltmp1396              ;   Call between Ltmp1396 and Ltmp1397
	.uleb128 Ltmp1398-Lfunc_begin27         ;     jumps to Ltmp1398
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1399-Lfunc_begin27         ; >> Call Site 17 <<
	.uleb128 Ltmp1402-Ltmp1399              ;   Call between Ltmp1399 and Ltmp1402
	.uleb128 Ltmp1403-Lfunc_begin27         ;     jumps to Ltmp1403
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1402-Lfunc_begin27         ; >> Call Site 18 <<
	.uleb128 Lfunc_end27-Ltmp1402           ;   Call between Ltmp1402 and Lfunc_end27
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end27:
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
Ltmp1617:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1617
Lttbase27:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __tg_start_timer_block_invoke
___tg_start_timer_block_invoke:         ; @__tg_start_timer_block_invoke
Lfunc_begin28:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception28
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
	b.ne	LBB39_22
; %bb.1:
Lloh1546:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1547:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1548:
	ldr	w8, [x8]
Lloh1549:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1550:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1551:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB39_6
; %bb.2:
Ltmp1426:
Lloh1552:
	adrp	x0, _gLock@PAGE
Lloh1553:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1427:
; %bb.3:
Lloh1554:
	adrp	x8, _gState@PAGE+2376
Lloh1555:
	add	x8, x8, _gState@PAGEOFF+2376
	str	wzr, [x8]
	strb	wzr, [x8, #4]
Ltmp1428:
Lloh1556:
	adrp	x0, _gLock@PAGE
Lloh1557:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1429:
; %bb.4:
Ltmp1430:
	bl	_tg_forget_window
Ltmp1431:
; %bb.5:
	adrp	x8, _gAppliedSBpid@PAGE
	str	xzr, [x8, _gAppliedSBpid@PAGEOFF]
	b	LBB39_22
LBB39_6:
Lloh1558:
	adrp	x8, _gAppliedSBpid@PAGE
Lloh1559:
	ldr	x8, [x8, _gAppliedSBpid@PAGEOFF]
Lloh1560:
	adrp	x9, _g_inj_sbpid@GOTPAGE
Lloh1561:
	ldr	x9, [x9, _g_inj_sbpid@GOTPAGEOFF]
Lloh1562:
	ldr	x9, [x9]
	cmp	x8, x9
	b.ne	LBB39_20
; %bb.7:
Ltmp1408:
	bl	_tg_check_failures
Ltmp1409:
; %bb.8:
Ltmp1410:
Lloh1563:
	adrp	x0, _gLock@PAGE
Lloh1564:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1411:
; %bb.9:
Lloh1565:
	adrp	x8, _gState@PAGE+2376
Lloh1566:
	add	x8, x8, _gState@PAGEOFF+2376
	ldrb	w19, [x8, #4]
	ldr	d8, [x8, #24]
	ldrb	w20, [x8, #128]
	ldr	w21, [x8]
Ltmp1412:
Lloh1567:
	adrp	x0, _gLock@PAGE
Lloh1568:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1413:
; %bb.10:
	cmp	w21, #0
	cset	w8, ne
	cbnz	w20, LBB39_22
; %bb.11:
	orr	w8, w8, w19
	tbz	w8, #0, LBB39_22
; %bb.12:
Ltmp1414:
	bl	_tg_refresh_geometry
Ltmp1415:
; %bb.13:
	cmp	w0, #1
	b.lt	LBB39_15
; %bb.14:
Ltmp1416:
	bl	_tg_schedule_rings
Ltmp1417:
LBB39_15:
	cbz	w19, LBB39_22
; %bb.16:
Ltmp1419:
	bl	_CACurrentMediaTime
Ltmp1420:
; %bb.17:
	fmov	d1, #0.25000000
	fadd	d1, d8, d1
	fcmp	d0, d1
	b.lt	LBB39_22
; %bb.18:
Ltmp1421:
Lloh1569:
	adrp	x0, l__unnamed_cfstring_.530@PAGE
Lloh1570:
	add	x0, x0, l__unnamed_cfstring_.530@PAGEOFF
	bl	_rl_log
Ltmp1422:
; %bb.19:
Ltmp1423:
	mov	w0, #1                          ; =0x1
	bl	_touchguard_stop_recording
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp1424:
	b	LBB39_22
LBB39_20:
Ltmp1404:
	bl	_tg_drop_stale_window_if_needed
Ltmp1405:
; %bb.21:
Ltmp1406:
	mov	w0, #1                          ; =0x1
	bl	_tg_apply_state
Ltmp1407:
LBB39_22:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #80
	retab
LBB39_23:
Ltmp1425:
	b	LBB39_26
LBB39_24:
Ltmp1418:
	b	LBB39_26
LBB39_25:
Ltmp1432:
LBB39_26:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB39_31
; %bb.27:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1571:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1572:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1573:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1574:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1433:
	str	x19, [sp]
Lloh1575:
	adrp	x2, l__unnamed_cfstring_.533@PAGE
Lloh1576:
	add	x2, x2, l__unnamed_cfstring_.533@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1434:
; %bb.28:
Ltmp1435:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp1436:
; %bb.29:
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
	tbz	x16, #62, Ltmp1618
	brk	#0xc471
Ltmp1618:
	b	_objc_end_catch
LBB39_30:
Ltmp1437:
	mov	x19, x0
	bl	_objc_end_catch
LBB39_31:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1549, Lloh1550, Lloh1551
	.loh AdrpLdrGotLdr	Lloh1546, Lloh1547, Lloh1548
	.loh AdrpAdd	Lloh1552, Lloh1553
	.loh AdrpAdd	Lloh1556, Lloh1557
	.loh AdrpAdd	Lloh1554, Lloh1555
	.loh AdrpLdrGotLdr	Lloh1560, Lloh1561, Lloh1562
	.loh AdrpLdr	Lloh1558, Lloh1559
	.loh AdrpAdd	Lloh1563, Lloh1564
	.loh AdrpAdd	Lloh1567, Lloh1568
	.loh AdrpAdd	Lloh1565, Lloh1566
	.loh AdrpAdd	Lloh1569, Lloh1570
	.loh AdrpAdd	Lloh1575, Lloh1576
	.loh AdrpLdr	Lloh1573, Lloh1574
	.loh AdrpAdrp	Lloh1571, Lloh1573
	.loh AdrpLdr	Lloh1571, Lloh1572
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
	.uleb128 Ltmp1426-Lfunc_begin28         ; >> Call Site 1 <<
	.uleb128 Ltmp1409-Ltmp1426              ;   Call between Ltmp1426 and Ltmp1409
	.uleb128 Ltmp1432-Lfunc_begin28         ;     jumps to Ltmp1432
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1410-Lfunc_begin28         ; >> Call Site 2 <<
	.uleb128 Ltmp1417-Ltmp1410              ;   Call between Ltmp1410 and Ltmp1417
	.uleb128 Ltmp1418-Lfunc_begin28         ;     jumps to Ltmp1418
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1419-Lfunc_begin28         ; >> Call Site 3 <<
	.uleb128 Ltmp1424-Ltmp1419              ;   Call between Ltmp1419 and Ltmp1424
	.uleb128 Ltmp1425-Lfunc_begin28         ;     jumps to Ltmp1425
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1404-Lfunc_begin28         ; >> Call Site 4 <<
	.uleb128 Ltmp1407-Ltmp1404              ;   Call between Ltmp1404 and Ltmp1407
	.uleb128 Ltmp1432-Lfunc_begin28         ;     jumps to Ltmp1432
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1407-Lfunc_begin28         ; >> Call Site 5 <<
	.uleb128 Ltmp1433-Ltmp1407              ;   Call between Ltmp1407 and Ltmp1433
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1433-Lfunc_begin28         ; >> Call Site 6 <<
	.uleb128 Ltmp1436-Ltmp1433              ;   Call between Ltmp1433 and Ltmp1436
	.uleb128 Ltmp1437-Lfunc_begin28         ;     jumps to Ltmp1437
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1436-Lfunc_begin28         ; >> Call Site 7 <<
	.uleb128 Lfunc_end28-Ltmp1436           ;   Call between Ltmp1436 and Lfunc_end28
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
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1619:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1619
Lttbase28:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __tg_schedule_rings_block_invoke
___tg_schedule_rings_block_invoke:      ; @__tg_schedule_rings_block_invoke
Lfunc_begin29:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception29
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
Lloh1577:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1578:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1579:
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
Lloh1580:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh1581:
	adrp	x8, _gRoot@PAGE
Lloh1582:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cbz	x8, LBB40_68
; %bb.1:
Ltmp1438:
Lloh1583:
	adrp	x0, _gLock@PAGE
Lloh1584:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1439:
; %bb.2:
Lloh1585:
	adrp	x8, _gState@PAGE+1576
Lloh1586:
	ldr	w20, [x8, _gState@PAGEOFF+1576]
	cmp	w20, #64
	mov	w8, #64                         ; =0x40
	csel	w19, w20, w8, lt
	cmp	w20, #1
	b.lt	LBB40_4
; %bb.3:
	add	w8, w19, w19, lsl #1
	lsl	w2, w8, #3
Lloh1587:
	adrp	x1, _gState@PAGE+40
Lloh1588:
	add	x1, x1, _gState@PAGEOFF+40
	add	x0, sp, #304
	mov	w3, #1536                       ; =0x600
	bl	___memcpy_chk
LBB40_4:
Lloh1589:
	adrp	x8, _gState@PAGE+1
Lloh1590:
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
Ltmp1440:
Lloh1591:
	adrp	x0, _gLock@PAGE
Lloh1592:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1441:
; %bb.5:
	adrp	x28, _gRingLayers@PAGE
	ldr	x8, [x28, _gRingLayers@PAGEOFF]
	cbnz	x8, LBB40_8
; %bb.6:
Lloh1593:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGE
Lloh1594:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGEOFF]
Lloh1595:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.326@PAGE
Lloh1596:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.326@PAGEOFF]
Ltmp1442:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1443:
; %bb.7:
	ldr	x8, [x28, _gRingLayers@PAGEOFF]
	str	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp1445:
	mov	x0, x8
	bl	_objc_release
Ltmp1446:
LBB40_8:
Lloh1597:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.542@PAGE
Lloh1598:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.542@PAGEOFF]
Lloh1599:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.544@PAGE
Lloh1600:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.544@PAGEOFF]
	cbz	w20, LBB40_44
; %bb.9:
	adrp	x8, _gWindowShown@PAGE
	ldrb	w8, [x8, _gWindowShown@PAGEOFF]
	cbz	w8, LBB40_44
; %bb.10:
	tbz	w22, #0, LBB40_44
; %bb.11:
	adrp	x8, _gRingBroken@PAGE
	ldrb	w8, [x8, _gRingBroken@PAGEOFF]
	tbnz	w8, #0, LBB40_44
; %bb.12:
	cbz	w21, LBB40_44
; %bb.13:
Ltmp1447:
	bl	_objc_msgSend
Ltmp1448:
; %bb.14:
Lloh1601:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.542@PAGE
Lloh1602:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.542@PAGEOFF]
Lloh1603:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.546@PAGE
Lloh1604:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.546@PAGEOFF]
Ltmp1449:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1450:
; %bb.15:
Lloh1605:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.357@PAGE
Lloh1606:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.357@PAGEOFF]
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.550@PAGE
	cmp	w20, #1
	b.lt	LBB40_58
; %bb.16:
	mov	x22, #0                         ; =0x0
Lloh1607:
	adrp	x8, _gBounds@PAGE+16
Lloh1608:
	add	x8, x8, _gBounds@PAGEOFF+16
	fmov	d0, #1.00000000
	ldp	d2, d1, [x8]
	fcmp	d10, d0
	fcsel	d10, d10, d1, gt
Lloh1609:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.553@PAGE
Lloh1610:
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.553@PAGEOFF]
Lloh1611:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.555@PAGE
Lloh1612:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.555@PAGEOFF]
Lloh1613:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.557@PAGE
Lloh1614:
	ldr	x11, [x8, _OBJC_SELECTOR_REFERENCES_.557@PAGEOFF]
	fcmp	d11, d0
	fcsel	d11, d11, d2, gt
Lloh1615:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.340@PAGE
Lloh1616:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	stp	x8, x11, [sp, #16]              ; 16-byte Folded Spill
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.550@PAGEOFF]
	str	x8, [sp, #32]                   ; 8-byte Folded Spill
Lloh1617:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.560@PAGE
Lloh1618:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.560@PAGEOFF]
	stp	x8, x10, [sp, #88]              ; 16-byte Folded Spill
Lloh1619:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.562@PAGE
Lloh1620:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.562@PAGEOFF]
Lloh1621:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.564@PAGE
Lloh1622:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.564@PAGEOFF]
	stp	x8, x9, [sp, #72]               ; 16-byte Folded Spill
Lloh1623:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.566@PAGE
Lloh1624:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.566@PAGEOFF]
Lloh1625:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.568@PAGE
Lloh1626:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.568@PAGEOFF]
Lloh1627:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.570@PAGE
Lloh1628:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.570@PAGEOFF]
	stp	x8, x9, [sp, #56]               ; 16-byte Folded Spill
Lloh1629:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.572@PAGE
Lloh1630:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.572@PAGEOFF]
	str	x8, [sp, #48]                   ; 8-byte Folded Spill
Lloh1631:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.469@PAGE
	add	x9, sp, #304
	add	x23, x9, #16
Lloh1632:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.469@PAGEOFF]
LBB40_17:                               ; =>This Inner Loop Header: Depth=1
	ldp	d2, d3, [x23, #-16]
	str	d2, [sp, #176]
	str	d3, [sp, #112]
	ldr	w8, [sp, #108]                  ; 4-byte Folded Reload
	cmp	w8, #1
	b.ne	LBB40_19
; %bb.18:                               ;   in Loop: Header=BB40_17 Depth=1
Ltmp1452:
	add	x1, sp, #176
	add	x2, sp, #112
	ldr	w0, [sp, #44]                   ; 4-byte Folded Reload
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_natural_to_logical
Ltmp1453:
LBB40_19:                               ;   in Loop: Header=BB40_17 Depth=1
	ldr	d12, [x23]
	ldr	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp1455:
	mov	x1, x21
	bl	_objc_msgSend
Ltmp1456:
; %bb.20:                               ;   in Loop: Header=BB40_17 Depth=1
	cmp	x22, x0
	b.hs	LBB40_23
; %bb.21:                               ;   in Loop: Header=BB40_17 Depth=1
	ldr	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp1469:
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1470:
; %bb.22:                               ;   in Loop: Header=BB40_17 Depth=1
	mov	x25, x0
	b	LBB40_29
LBB40_23:                               ;   in Loop: Header=BB40_17 Depth=1
Lloh1633:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.551@PAGE
Lloh1634:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.551@PAGEOFF]
Ltmp1457:
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1458:
; %bb.24:                               ;   in Loop: Header=BB40_17 Depth=1
Ltmp1459:
	mov	x25, x0
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x1, x24
	mov.16b	v2, v11
	mov.16b	v3, v10
	bl	_objc_msgSend
Ltmp1460:
; %bb.25:                               ;   in Loop: Header=BB40_17 Depth=1
Lloh1635:
	adrp	x8, _gRoot@PAGE
Lloh1636:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp1461:
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1462:
; %bb.26:                               ;   in Loop: Header=BB40_17 Depth=1
Ltmp1463:
	mov	x27, x0
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	x2, x25
	bl	_objc_msgSend
Ltmp1464:
; %bb.27:                               ;   in Loop: Header=BB40_17 Depth=1
Ltmp1465:
	mov	x0, x27
	bl	_objc_release
Ltmp1466:
; %bb.28:                               ;   in Loop: Header=BB40_17 Depth=1
	ldr	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp1467:
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	x2, x25
	bl	_objc_msgSend
Ltmp1468:
LBB40_29:                               ;   in Loop: Header=BB40_17 Depth=1
Ltmp1471:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x25
	mov	x1, x24
	mov.16b	v2, v11
	mov.16b	v3, v10
	bl	_objc_msgSend
Ltmp1472:
; %bb.30:                               ;   in Loop: Header=BB40_17 Depth=1
Lloh1637:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.558@PAGE
Lloh1638:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.558@PAGEOFF]
	ldr	d0, [sp, #176]
	fsub	d0, d0, d12
	ldr	d1, [sp, #112]
	fsub	d1, d1, d12
	fadd	d2, d12, d12
Ltmp1474:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	mov.16b	v3, v2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1475:
; %bb.31:                               ;   in Loop: Header=BB40_17 Depth=1
Ltmp1476:
	mov	x27, x0
	bl	_objc_retainAutorelease
Ltmp1477:
; %bb.32:                               ;   in Loop: Header=BB40_17 Depth=1
Ltmp1478:
	mov	x0, x27
	ldr	x1, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1479:
; %bb.33:                               ;   in Loop: Header=BB40_17 Depth=1
Ltmp1480:
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1481:
; %bb.34:                               ;   in Loop: Header=BB40_17 Depth=1
Lloh1639:
	adrp	x8, _gClearColor@PAGE
Lloh1640:
	ldr	x0, [x8, _gClearColor@PAGEOFF]
Ltmp1482:
	mov	x1, x26
	bl	_objc_msgSend
Ltmp1483:
; %bb.35:                               ;   in Loop: Header=BB40_17 Depth=1
Ltmp1484:
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1485:
; %bb.36:                               ;   in Loop: Header=BB40_17 Depth=1
Lloh1641:
	adrp	x8, _gRingColor@PAGE
Lloh1642:
	ldr	x0, [x8, _gRingColor@PAGEOFF]
Ltmp1486:
	mov	x1, x26
	bl	_objc_msgSend
Ltmp1487:
; %bb.37:                               ;   in Loop: Header=BB40_17 Depth=1
Ltmp1488:
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1489:
; %bb.38:                               ;   in Loop: Header=BB40_17 Depth=1
Ltmp1490:
	fmov	d0, #2.00000000
	mov	x0, x25
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1491:
; %bb.39:                               ;   in Loop: Header=BB40_17 Depth=1
Ltmp1492:
	mov	x0, x25
	mov	x1, x20
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1493:
; %bb.40:                               ;   in Loop: Header=BB40_17 Depth=1
Ltmp1495:
	mov	x0, x27
	bl	_objc_release
Ltmp1496:
; %bb.41:                               ;   in Loop: Header=BB40_17 Depth=1
Ltmp1497:
	mov	x0, x25
	bl	_objc_release
Ltmp1498:
; %bb.42:                               ;   in Loop: Header=BB40_17 Depth=1
	add	x22, x22, #1
	add	x23, x23, #24
	cmp	x19, x22
	b.ne	LBB40_17
; %bb.43:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.550@PAGE
	b	LBB40_59
LBB40_44:
Ltmp1539:
	bl	_objc_msgSend
Ltmp1540:
; %bb.45:
Lloh1643:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.542@PAGE
Lloh1644:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.542@PAGEOFF]
Lloh1645:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.546@PAGE
Lloh1646:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.546@PAGEOFF]
Ltmp1541:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1542:
; %bb.46:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	ldr	x19, [x28, _gRingLayers@PAGEOFF]
	mov	x0, x19
	bl	_objc_retain
Lloh1647:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.410@PAGE
Lloh1648:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.410@PAGEOFF]
Ltmp1543:
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1544:
; %bb.47:
	mov	x21, x0
	cbz	x0, LBB40_56
; %bb.48:
	ldr	x8, [sp, #128]
	ldr	x23, [x8]
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.469@PAGE
LBB40_49:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB40_50 Depth 2
	mov	x25, #0                         ; =0x0
	ldr	x22, [x24, _OBJC_SELECTOR_REFERENCES_.469@PAGEOFF]
LBB40_50:                               ;   Parent Loop BB40_49 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	LBB40_52
; %bb.51:                               ;   in Loop: Header=BB40_50 Depth=2
Ltmp1546:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp1547:
LBB40_52:                               ;   in Loop: Header=BB40_50 Depth=2
	ldr	x8, [sp, #120]
	add	x8, x8, x25, lsl #3
	ldr	x0, [x8]
Ltmp1548:
	mov	x1, x22
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1549:
; %bb.53:                               ;   in Loop: Header=BB40_50 Depth=2
	add	x25, x25, #1
	cmp	x21, x25
	b.ne	LBB40_50
; %bb.54:                               ;   in Loop: Header=BB40_49 Depth=1
Ltmp1551:
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1552:
; %bb.55:                               ;   in Loop: Header=BB40_49 Depth=1
	mov	x21, x0
	cbnz	x0, LBB40_49
LBB40_56:
Ltmp1554:
	mov	x0, x19
	bl	_objc_release
Ltmp1555:
; %bb.57:
Lloh1649:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.542@PAGE
Lloh1650:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.542@PAGEOFF]
Lloh1651:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.548@PAGE
Lloh1652:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.548@PAGEOFF]
Ltmp1556:
	bl	_objc_msgSend
Ltmp1557:
	b	LBB40_68
LBB40_58:
	mov	x19, #0                         ; =0x0
LBB40_59:
	ldr	x20, [x9, _OBJC_SELECTOR_REFERENCES_.550@PAGEOFF]
Lloh1653:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.469@PAGE
Lloh1654:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.469@PAGEOFF]
LBB40_60:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp1499:
	mov	x1, x21
	bl	_objc_msgSend
Ltmp1500:
; %bb.61:                               ;   in Loop: Header=BB40_60 Depth=1
	cmp	x19, x0
	b.hs	LBB40_66
; %bb.62:                               ;   in Loop: Header=BB40_60 Depth=1
	ldr	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp1507:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1508:
; %bb.63:                               ;   in Loop: Header=BB40_60 Depth=1
Ltmp1509:
	mov	x23, x0
	mov	x1, x22
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1510:
; %bb.64:                               ;   in Loop: Header=BB40_60 Depth=1
Ltmp1537:
	mov	x0, x23
	bl	_objc_release
Ltmp1538:
; %bb.65:                               ;   in Loop: Header=BB40_60 Depth=1
	add	x19, x19, #1
	b	LBB40_60
LBB40_66:
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.542@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.542@PAGEOFF]
Lloh1655:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.548@PAGE
Lloh1656:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.548@PAGEOFF]
Ltmp1501:
	bl	_objc_msgSend
Ltmp1502:
; %bb.67:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.542@PAGEOFF]
Lloh1657:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.574@PAGE
Lloh1658:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.574@PAGEOFF]
Ltmp1504:
	bl	_objc_msgSend
Ltmp1505:
LBB40_68:
	ldur	x8, [x29, #-144]
Lloh1659:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1660:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1661:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB40_70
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
LBB40_70:
	bl	___stack_chk_fail
LBB40_71:
Ltmp1506:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB40_79
	b	LBB40_115
LBB40_72:
Ltmp1503:
	b	LBB40_78
LBB40_73:
Ltmp1545:
	b	LBB40_113
LBB40_74:
Ltmp1451:
	b	LBB40_78
LBB40_75:
Ltmp1558:
	mov	x21, x1
	mov	x20, x0
	b	LBB40_114
LBB40_76:
Ltmp1444:
	mov	x20, x0
	cbnz	w1, LBB40_117
	b	LBB40_125
LBB40_77:
Ltmp1454:
LBB40_78:
	mov	x20, x0
LBB40_79:
	mov	x21, x1
	b	LBB40_85
LBB40_80:
Ltmp1553:
	b	LBB40_113
LBB40_81:
Ltmp1511:
	b	LBB40_84
LBB40_82:
Ltmp1473:
	b	LBB40_84
LBB40_83:
Ltmp1494:
LBB40_84:
	mov	x21, x1
	mov	x20, x0
LBB40_85:
	cmp	w21, #1
	b.ne	LBB40_116
; %bb.86:
	mov	w24, #1                         ; =0x1
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1662:
	adrp	x8, _gRingBroken@PAGE
	strb	w24, [x8, _gRingBroken@PAGEOFF]
Lloh1663:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1664:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1665:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1666:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1512:
	str	x19, [sp]
Lloh1667:
	adrp	x2, l__unnamed_cfstring_.577@PAGE
Lloh1668:
	add	x2, x2, l__unnamed_cfstring_.577@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1513:
; %bb.87:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
Ltmp1514:
	mov	x0, x8
	bl	_objc_release
Ltmp1515:
; %bb.88:
Ltmp1516:
	str	x19, [sp]
Lloh1669:
	adrp	x0, l__unnamed_cfstring_.580@PAGE
Lloh1670:
	add	x0, x0, l__unnamed_cfstring_.580@PAGEOFF
	bl	_rl_log
Ltmp1517:
; %bb.89:
Lloh1671:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.542@PAGE
Lloh1672:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.542@PAGEOFF]
Lloh1673:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.548@PAGE
Lloh1674:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.548@PAGEOFF]
Ltmp1519:
	bl	_objc_msgSend
Ltmp1520:
LBB40_90:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	ldr	x20, [x28, _gRingLayers@PAGEOFF]
	mov	x0, x20
	bl	_objc_retain
Lloh1675:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.410@PAGE
Lloh1676:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.410@PAGEOFF]
Ltmp1522:
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1523:
; %bb.91:
	mov	x22, x0
	cbz	x0, LBB40_100
; %bb.92:
	ldr	x8, [sp, #128]
	ldr	x25, [x8]
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.469@PAGE
LBB40_93:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB40_94 Depth 2
	mov	x27, #0                         ; =0x0
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_.469@PAGEOFF]
LBB40_94:                               ;   Parent Loop BB40_93 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	LBB40_96
; %bb.95:                               ;   in Loop: Header=BB40_94 Depth=2
Ltmp1525:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp1526:
LBB40_96:                               ;   in Loop: Header=BB40_94 Depth=2
	ldr	x8, [sp, #120]
	add	x8, x8, x27, lsl #3
	ldr	x0, [x8]
Ltmp1527:
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1528:
; %bb.97:                               ;   in Loop: Header=BB40_94 Depth=2
	add	x27, x27, #1
	cmp	x22, x27
	b.ne	LBB40_94
; %bb.98:                               ;   in Loop: Header=BB40_93 Depth=1
Ltmp1530:
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1531:
; %bb.99:                               ;   in Loop: Header=BB40_93 Depth=1
	mov	x22, x0
	cbnz	x0, LBB40_93
LBB40_100:
Ltmp1533:
	mov	x0, x20
	bl	_objc_release
Ltmp1534:
LBB40_101:
Ltmp1535:
	mov	x0, x19
	bl	_objc_release
Ltmp1536:
	b	LBB40_122
LBB40_102:
Ltmp1524:
	b	LBB40_109
LBB40_103:
Ltmp1521:
	mov	x20, x0
	cmp	w1, w24
	b.ne	LBB40_106
; %bb.104:
	mov	x0, x20
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB40_90
LBB40_105:
Ltmp1518:
	mov	x20, x0
LBB40_106:
	mov	x21, x1
	b	LBB40_111
LBB40_107:
Ltmp1532:
	b	LBB40_109
LBB40_108:
Ltmp1529:
LBB40_109:
	mov	x20, x0
	mov	x21, x1
	cmp	w1, w24
	b.ne	LBB40_111
; %bb.110:
	mov	x0, x20
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB40_101
LBB40_111:
	bl	_objc_end_catch
	b	LBB40_116
LBB40_112:
Ltmp1550:
LBB40_113:
	mov	x20, x0
	mov	x21, x1
LBB40_114:
	cmp	w21, #1
	b.ne	LBB40_116
LBB40_115:
	mov	x0, x20
	bl	_objc_begin_catch
	b	LBB40_122
LBB40_116:
	mov	x1, x21
LBB40_117:
	cmp	w1, #1
	b.ne	LBB40_125
; %bb.118:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1677:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh1678:
	adrp	x8, _gRingBroken@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gRingBroken@PAGEOFF]
Lloh1679:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1680:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1681:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1682:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1559:
	str	x19, [sp]
Lloh1683:
	adrp	x2, l__unnamed_cfstring_.538@PAGE
Lloh1684:
	add	x2, x2, l__unnamed_cfstring_.538@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1560:
; %bb.119:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
Ltmp1561:
	mov	x0, x8
	bl	_objc_release
Ltmp1562:
; %bb.120:
Ltmp1563:
	str	x19, [sp]
Lloh1685:
	adrp	x0, l__unnamed_cfstring_.541@PAGE
Lloh1686:
	add	x0, x0, l__unnamed_cfstring_.541@PAGEOFF
	bl	_rl_log
Ltmp1564:
; %bb.121:
Ltmp1566:
	mov	x0, x19
	bl	_objc_release
Ltmp1567:
LBB40_122:
	bl	_objc_end_catch
	b	LBB40_68
LBB40_123:
Ltmp1565:
	mov	x20, x0
	bl	_objc_end_catch
	b	LBB40_125
LBB40_124:
Ltmp1568:
	mov	x20, x0
LBB40_125:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1581, Lloh1582
	.loh AdrpAdrp	Lloh1580, Lloh1581
	.loh AdrpLdrGotLdr	Lloh1577, Lloh1578, Lloh1579
	.loh AdrpAdd	Lloh1583, Lloh1584
	.loh AdrpLdr	Lloh1585, Lloh1586
	.loh AdrpAdd	Lloh1587, Lloh1588
	.loh AdrpAdd	Lloh1591, Lloh1592
	.loh AdrpAdd	Lloh1589, Lloh1590
	.loh AdrpLdr	Lloh1595, Lloh1596
	.loh AdrpAdrp	Lloh1593, Lloh1595
	.loh AdrpLdr	Lloh1593, Lloh1594
	.loh AdrpLdr	Lloh1599, Lloh1600
	.loh AdrpAdrp	Lloh1597, Lloh1599
	.loh AdrpLdr	Lloh1597, Lloh1598
	.loh AdrpLdr	Lloh1603, Lloh1604
	.loh AdrpAdrp	Lloh1601, Lloh1603
	.loh AdrpLdr	Lloh1601, Lloh1602
	.loh AdrpLdr	Lloh1605, Lloh1606
	.loh AdrpLdr	Lloh1631, Lloh1632
	.loh AdrpLdr	Lloh1629, Lloh1630
	.loh AdrpLdr	Lloh1627, Lloh1628
	.loh AdrpAdrp	Lloh1625, Lloh1627
	.loh AdrpLdr	Lloh1625, Lloh1626
	.loh AdrpAdrp	Lloh1623, Lloh1625
	.loh AdrpLdr	Lloh1623, Lloh1624
	.loh AdrpLdr	Lloh1621, Lloh1622
	.loh AdrpAdrp	Lloh1619, Lloh1621
	.loh AdrpLdr	Lloh1619, Lloh1620
	.loh AdrpLdr	Lloh1617, Lloh1618
	.loh AdrpLdr	Lloh1615, Lloh1616
	.loh AdrpAdrp	Lloh1613, Lloh1615
	.loh AdrpLdr	Lloh1613, Lloh1614
	.loh AdrpAdrp	Lloh1611, Lloh1613
	.loh AdrpLdr	Lloh1611, Lloh1612
	.loh AdrpAdrp	Lloh1609, Lloh1611
	.loh AdrpLdr	Lloh1609, Lloh1610
	.loh AdrpAdd	Lloh1607, Lloh1608
	.loh AdrpLdr	Lloh1633, Lloh1634
	.loh AdrpLdr	Lloh1635, Lloh1636
	.loh AdrpLdr	Lloh1637, Lloh1638
	.loh AdrpLdr	Lloh1639, Lloh1640
	.loh AdrpLdr	Lloh1641, Lloh1642
	.loh AdrpLdr	Lloh1645, Lloh1646
	.loh AdrpAdrp	Lloh1643, Lloh1645
	.loh AdrpLdr	Lloh1643, Lloh1644
	.loh AdrpLdr	Lloh1647, Lloh1648
	.loh AdrpLdr	Lloh1651, Lloh1652
	.loh AdrpAdrp	Lloh1649, Lloh1651
	.loh AdrpLdr	Lloh1649, Lloh1650
	.loh AdrpLdr	Lloh1653, Lloh1654
	.loh AdrpLdr	Lloh1655, Lloh1656
	.loh AdrpLdr	Lloh1657, Lloh1658
	.loh AdrpLdrGotLdr	Lloh1659, Lloh1660, Lloh1661
	.loh AdrpAdd	Lloh1667, Lloh1668
	.loh AdrpLdr	Lloh1665, Lloh1666
	.loh AdrpAdrp	Lloh1663, Lloh1665
	.loh AdrpLdr	Lloh1663, Lloh1664
	.loh AdrpAdrp	Lloh1662, Lloh1663
	.loh AdrpAdd	Lloh1669, Lloh1670
	.loh AdrpLdr	Lloh1673, Lloh1674
	.loh AdrpAdrp	Lloh1671, Lloh1673
	.loh AdrpLdr	Lloh1671, Lloh1672
	.loh AdrpLdr	Lloh1675, Lloh1676
	.loh AdrpAdd	Lloh1683, Lloh1684
	.loh AdrpLdr	Lloh1681, Lloh1682
	.loh AdrpAdrp	Lloh1679, Lloh1681
	.loh AdrpLdr	Lloh1679, Lloh1680
	.loh AdrpAdrp	Lloh1678, Lloh1679
	.loh AdrpAdrp	Lloh1677, Lloh1678
	.loh AdrpAdd	Lloh1685, Lloh1686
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
	.uleb128 Ltmp1438-Lfunc_begin29         ; >> Call Site 1 <<
	.uleb128 Ltmp1443-Ltmp1438              ;   Call between Ltmp1438 and Ltmp1443
	.uleb128 Ltmp1444-Lfunc_begin29         ;     jumps to Ltmp1444
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1445-Lfunc_begin29         ; >> Call Site 2 <<
	.uleb128 Ltmp1446-Ltmp1445              ;   Call between Ltmp1445 and Ltmp1446
	.uleb128 Ltmp1568-Lfunc_begin29         ;     jumps to Ltmp1568
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1447-Lfunc_begin29         ; >> Call Site 3 <<
	.uleb128 Ltmp1450-Ltmp1447              ;   Call between Ltmp1447 and Ltmp1450
	.uleb128 Ltmp1451-Lfunc_begin29         ;     jumps to Ltmp1451
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1452-Lfunc_begin29         ; >> Call Site 4 <<
	.uleb128 Ltmp1453-Ltmp1452              ;   Call between Ltmp1452 and Ltmp1453
	.uleb128 Ltmp1454-Lfunc_begin29         ;     jumps to Ltmp1454
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1455-Lfunc_begin29         ; >> Call Site 5 <<
	.uleb128 Ltmp1464-Ltmp1455              ;   Call between Ltmp1455 and Ltmp1464
	.uleb128 Ltmp1473-Lfunc_begin29         ;     jumps to Ltmp1473
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1465-Lfunc_begin29         ; >> Call Site 6 <<
	.uleb128 Ltmp1466-Ltmp1465              ;   Call between Ltmp1465 and Ltmp1466
	.uleb128 Ltmp1568-Lfunc_begin29         ;     jumps to Ltmp1568
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1467-Lfunc_begin29         ; >> Call Site 7 <<
	.uleb128 Ltmp1472-Ltmp1467              ;   Call between Ltmp1467 and Ltmp1472
	.uleb128 Ltmp1473-Lfunc_begin29         ;     jumps to Ltmp1473
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1474-Lfunc_begin29         ; >> Call Site 8 <<
	.uleb128 Ltmp1475-Ltmp1474              ;   Call between Ltmp1474 and Ltmp1475
	.uleb128 Ltmp1494-Lfunc_begin29         ;     jumps to Ltmp1494
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1476-Lfunc_begin29         ; >> Call Site 9 <<
	.uleb128 Ltmp1477-Ltmp1476              ;   Call between Ltmp1476 and Ltmp1477
	.uleb128 Ltmp1568-Lfunc_begin29         ;     jumps to Ltmp1568
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1478-Lfunc_begin29         ; >> Call Site 10 <<
	.uleb128 Ltmp1493-Ltmp1478              ;   Call between Ltmp1478 and Ltmp1493
	.uleb128 Ltmp1494-Lfunc_begin29         ;     jumps to Ltmp1494
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1495-Lfunc_begin29         ; >> Call Site 11 <<
	.uleb128 Ltmp1498-Ltmp1495              ;   Call between Ltmp1495 and Ltmp1498
	.uleb128 Ltmp1568-Lfunc_begin29         ;     jumps to Ltmp1568
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1539-Lfunc_begin29         ; >> Call Site 12 <<
	.uleb128 Ltmp1542-Ltmp1539              ;   Call between Ltmp1539 and Ltmp1542
	.uleb128 Ltmp1558-Lfunc_begin29         ;     jumps to Ltmp1558
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1542-Lfunc_begin29         ; >> Call Site 13 <<
	.uleb128 Ltmp1543-Ltmp1542              ;   Call between Ltmp1542 and Ltmp1543
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1543-Lfunc_begin29         ; >> Call Site 14 <<
	.uleb128 Ltmp1544-Ltmp1543              ;   Call between Ltmp1543 and Ltmp1544
	.uleb128 Ltmp1545-Lfunc_begin29         ;     jumps to Ltmp1545
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1546-Lfunc_begin29         ; >> Call Site 15 <<
	.uleb128 Ltmp1549-Ltmp1546              ;   Call between Ltmp1546 and Ltmp1549
	.uleb128 Ltmp1550-Lfunc_begin29         ;     jumps to Ltmp1550
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1551-Lfunc_begin29         ; >> Call Site 16 <<
	.uleb128 Ltmp1552-Ltmp1551              ;   Call between Ltmp1551 and Ltmp1552
	.uleb128 Ltmp1553-Lfunc_begin29         ;     jumps to Ltmp1553
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1554-Lfunc_begin29         ; >> Call Site 17 <<
	.uleb128 Ltmp1555-Ltmp1554              ;   Call between Ltmp1554 and Ltmp1555
	.uleb128 Ltmp1568-Lfunc_begin29         ;     jumps to Ltmp1568
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1556-Lfunc_begin29         ; >> Call Site 18 <<
	.uleb128 Ltmp1557-Ltmp1556              ;   Call between Ltmp1556 and Ltmp1557
	.uleb128 Ltmp1558-Lfunc_begin29         ;     jumps to Ltmp1558
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1499-Lfunc_begin29         ; >> Call Site 19 <<
	.uleb128 Ltmp1510-Ltmp1499              ;   Call between Ltmp1499 and Ltmp1510
	.uleb128 Ltmp1511-Lfunc_begin29         ;     jumps to Ltmp1511
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1537-Lfunc_begin29         ; >> Call Site 20 <<
	.uleb128 Ltmp1538-Ltmp1537              ;   Call between Ltmp1537 and Ltmp1538
	.uleb128 Ltmp1568-Lfunc_begin29         ;     jumps to Ltmp1568
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1501-Lfunc_begin29         ; >> Call Site 21 <<
	.uleb128 Ltmp1502-Ltmp1501              ;   Call between Ltmp1501 and Ltmp1502
	.uleb128 Ltmp1503-Lfunc_begin29         ;     jumps to Ltmp1503
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1504-Lfunc_begin29         ; >> Call Site 22 <<
	.uleb128 Ltmp1505-Ltmp1504              ;   Call between Ltmp1504 and Ltmp1505
	.uleb128 Ltmp1506-Lfunc_begin29         ;     jumps to Ltmp1506
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1505-Lfunc_begin29         ; >> Call Site 23 <<
	.uleb128 Ltmp1512-Ltmp1505              ;   Call between Ltmp1505 and Ltmp1512
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1512-Lfunc_begin29         ; >> Call Site 24 <<
	.uleb128 Ltmp1513-Ltmp1512              ;   Call between Ltmp1512 and Ltmp1513
	.uleb128 Ltmp1518-Lfunc_begin29         ;     jumps to Ltmp1518
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1514-Lfunc_begin29         ; >> Call Site 25 <<
	.uleb128 Ltmp1515-Ltmp1514              ;   Call between Ltmp1514 and Ltmp1515
	.uleb128 Ltmp1568-Lfunc_begin29         ;     jumps to Ltmp1568
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1516-Lfunc_begin29         ; >> Call Site 26 <<
	.uleb128 Ltmp1517-Ltmp1516              ;   Call between Ltmp1516 and Ltmp1517
	.uleb128 Ltmp1518-Lfunc_begin29         ;     jumps to Ltmp1518
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1519-Lfunc_begin29         ; >> Call Site 27 <<
	.uleb128 Ltmp1520-Ltmp1519              ;   Call between Ltmp1519 and Ltmp1520
	.uleb128 Ltmp1521-Lfunc_begin29         ;     jumps to Ltmp1521
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1520-Lfunc_begin29         ; >> Call Site 28 <<
	.uleb128 Ltmp1522-Ltmp1520              ;   Call between Ltmp1520 and Ltmp1522
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1522-Lfunc_begin29         ; >> Call Site 29 <<
	.uleb128 Ltmp1523-Ltmp1522              ;   Call between Ltmp1522 and Ltmp1523
	.uleb128 Ltmp1524-Lfunc_begin29         ;     jumps to Ltmp1524
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1525-Lfunc_begin29         ; >> Call Site 30 <<
	.uleb128 Ltmp1528-Ltmp1525              ;   Call between Ltmp1525 and Ltmp1528
	.uleb128 Ltmp1529-Lfunc_begin29         ;     jumps to Ltmp1529
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1530-Lfunc_begin29         ; >> Call Site 31 <<
	.uleb128 Ltmp1531-Ltmp1530              ;   Call between Ltmp1530 and Ltmp1531
	.uleb128 Ltmp1532-Lfunc_begin29         ;     jumps to Ltmp1532
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1533-Lfunc_begin29         ; >> Call Site 32 <<
	.uleb128 Ltmp1536-Ltmp1533              ;   Call between Ltmp1533 and Ltmp1536
	.uleb128 Ltmp1568-Lfunc_begin29         ;     jumps to Ltmp1568
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1536-Lfunc_begin29         ; >> Call Site 33 <<
	.uleb128 Ltmp1559-Ltmp1536              ;   Call between Ltmp1536 and Ltmp1559
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1559-Lfunc_begin29         ; >> Call Site 34 <<
	.uleb128 Ltmp1560-Ltmp1559              ;   Call between Ltmp1559 and Ltmp1560
	.uleb128 Ltmp1565-Lfunc_begin29         ;     jumps to Ltmp1565
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1561-Lfunc_begin29         ; >> Call Site 35 <<
	.uleb128 Ltmp1562-Ltmp1561              ;   Call between Ltmp1561 and Ltmp1562
	.uleb128 Ltmp1568-Lfunc_begin29         ;     jumps to Ltmp1568
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1563-Lfunc_begin29         ; >> Call Site 36 <<
	.uleb128 Ltmp1564-Ltmp1563              ;   Call between Ltmp1563 and Ltmp1564
	.uleb128 Ltmp1565-Lfunc_begin29         ;     jumps to Ltmp1565
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1566-Lfunc_begin29         ; >> Call Site 37 <<
	.uleb128 Ltmp1567-Ltmp1566              ;   Call between Ltmp1566 and Ltmp1567
	.uleb128 Ltmp1568-Lfunc_begin29         ;     jumps to Ltmp1568
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1567-Lfunc_begin29         ; >> Call Site 38 <<
	.uleb128 Lfunc_end29-Ltmp1567           ;   Call between Ltmp1567 and Lfunc_end29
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
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1620:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1620
Lttbase29:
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
	tbz	x16, #62, Ltmp1621
	brk	#0xc471
Ltmp1621:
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
	tbz	x16, #62, Ltmp1622
	brk	#0xc471
Ltmp1622:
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
	tbz	x16, #62, Ltmp1623
	brk	#0xc471
Ltmp1623:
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
	tbz	x16, #62, Ltmp1624
	brk	#0xc471
Ltmp1624:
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
	.asciz	"[touchguard]"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.370
l__unnamed_cfstring_.370:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.369
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.372:                             ; @.str.372
	.asciz	"tag"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.373
l__unnamed_cfstring_.373:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.372
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.375:                             ; @.str.375
	.asciz	"device"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.376
l__unnamed_cfstring_.376:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.375
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gDetectRawDevice,4,2 ; @gDetectRawDevice
	.section	__TEXT,__cstring,cstring_literals
l_.str.378:                             ; @.str.378
	.asciz	"statusBar"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.379
l__unnamed_cfstring_.379:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.378
	.quad	9                               ; 0x9

.zerofill __DATA,__bss,_gDetectRawUI,4,2 ; @gDetectRawUI
	.section	__TEXT,__cstring,cstring_literals
l_.str.381:                             ; @.str.381
	.asciz	"scene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.382
l__unnamed_cfstring_.382:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.381
	.quad	5                               ; 0x5

.zerofill __DATA,__bss,_gDetectRawScene,4,2 ; @gDetectRawScene
.zerofill __DATA,__bss,_gDetectRawActive,4,2 ; @gDetectRawActive
	.section	__TEXT,__cstring,cstring_literals
l_.str.384:                             ; @.str.384
	.asciz	"fbs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.385
l__unnamed_cfstring_.385:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.384
	.quad	3                               ; 0x3

.zerofill __DATA,__bss,_gDetectRawFBS,4,2 ; @gDetectRawFBS
.zerofill __DATA,__bss,_gDetectedRotation,4,2 ; @gDetectedRotation
	.section	__TEXT,__cstring,cstring_literals
l_.str.387:                             ; @.str.387
	.asciz	"[touchguard] TouchGuard tweak loaded (tweak=TouchGuard prefix=[touchguard] windowLevel=%.0f prefs=pref.TouchGuard.* g_rl_ready=%d)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.388
l__unnamed_cfstring_.388:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.387
	.quad	130                             ; 0x82

	.section	__TEXT,__cstring,cstring_literals
l_.str.389:                             ; @.str.389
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

	.p2align	3, 0x0                          ; @__block_literal_global.391
___block_literal_global.391:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___touchguard_ctor_block_invoke_2@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.393:                             ; @.str.393
	.asciz	"[touchguard] ready: mode=%d circles=%d enabled=%d recording=%d failsafe=%d windowShown=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.394
l__unnamed_cfstring_.394:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.393
	.quad	89                              ; 0x59

	.section	__TEXT,__cstring,cstring_literals
l_.str.396:                             ; @.str.396
	.asciz	"init: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.397
l__unnamed_cfstring_.397:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.396
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.399:                             ; @.str.399
	.asciz	"[touchguard] initial apply exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.400
l__unnamed_cfstring_.400:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.399
	.quad	40                              ; 0x28

	.section	__TEXT,__cstring,cstring_literals
l_.str.402:                             ; @.str.402
	.asciz	"ctor: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.403
l__unnamed_cfstring_.403:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.402
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.405:                             ; @.str.405
	.asciz	"[touchguard] constructor exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.406
l__unnamed_cfstring_.406:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.405
	.quad	38                              ; 0x26

.zerofill __DATA,__bss,_gRoot,8,3       ; @gRoot
.zerofill __DATA,__bss,_gClearColor,8,3 ; @gClearColor
.zerofill __DATA,__bss,_gRingColor,8,3  ; @gRingColor
.zerofill __DATA,__bss,_gTimer,8,3      ; @gTimer
.zerofill __DATA,__bss,_gRetiredProxies,8,3 ; @gRetiredProxies
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.407"
_OBJC_CLASSLIST_REFERENCES_$_.407:
	.quad	_OBJC_CLASS_$_NSSet

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.408"
_OBJC_CLASSLIST_REFERENCES_$_.408:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.409:              ; @OBJC_METH_VAR_NAME_.409
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.410
_OBJC_SELECTOR_REFERENCES_.410:
	.quad	l_OBJC_METH_VAR_NAME_.409

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.411:              ; @OBJC_METH_VAR_NAME_.411
	.asciz	"locationInView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.412
_OBJC_SELECTOR_REFERENCES_.412:
	.quad	l_OBJC_METH_VAR_NAME_.411

.zerofill __DATA,__bss,_gWindowSBpid,8,3 ; @gWindowSBpid
	.section	__TEXT,__cstring,cstring_literals
l_.str.414:                             ; @.str.414
	.asciz	"[touchguard] SpringBoard changed (pid %llu -> %llu): dropping stale window references"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.415
l__unnamed_cfstring_.415:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.414
	.quad	85                              ; 0x55

.zerofill __DATA,__bss,_gOrientNotifStarted,1,0 ; @gOrientNotifStarted
.zerofill __DATA,__bss,_gHaveRotation,1,0 ; @gHaveRotation
.zerofill __DATA,__bss,_gLastOrientPoll,8,3 ; @gLastOrientPoll
.zerofill __DATA,__bss,_gRingUpdatePending,1,0 ; @gRingUpdatePending
.zerofill __DATA,__bss,_gGeomStampValid,1,0 ; @gGeomStampValid
.zerofill __DATA,__bss,_gBounds,32,3    ; @gBounds
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.416:              ; @OBJC_METH_VAR_NAME_.416
	.asciz	"addObjectsFromArray:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.417
_OBJC_SELECTOR_REFERENCES_.417:
	.quad	l_OBJC_METH_VAR_NAME_.416

.zerofill __DATA,__bss,_gAppliedSBpid,8,3 ; @gAppliedSBpid
	.section	__TEXT,__cstring,cstring_literals
l_.str.419:                             ; @.str.419
	.asciz	"[]"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.420
l__unnamed_cfstring_.420:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.419
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.422:                             ; @.str.422
	.asciz	"apply state: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.423
l__unnamed_cfstring_.423:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.422
	.quad	15                              ; 0xf

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.424:              ; @OBJC_METH_VAR_NAME_.424
	.asciz	"boolValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.425
_OBJC_SELECTOR_REFERENCES_.425:
	.quad	l_OBJC_METH_VAR_NAME_.424

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.426:              ; @OBJC_METH_VAR_NAME_.426
	.asciz	"doubleValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.427
_OBJC_SELECTOR_REFERENCES_.427:
	.quad	l_OBJC_METH_VAR_NAME_.426

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.428:              ; @OBJC_METH_VAR_NAME_.428
	.asciz	"length"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.429
_OBJC_SELECTOR_REFERENCES_.429:
	.quad	l_OBJC_METH_VAR_NAME_.428

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.430:              ; @OBJC_METH_VAR_NAME_.430
	.asciz	"dataUsingEncoding:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.431
_OBJC_SELECTOR_REFERENCES_.431:
	.quad	l_OBJC_METH_VAR_NAME_.430

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.432"
_OBJC_CLASSLIST_REFERENCES_$_.432:
	.quad	_OBJC_CLASS_$_NSJSONSerialization

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.433:              ; @OBJC_METH_VAR_NAME_.433
	.asciz	"JSONObjectWithData:options:error:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.434
_OBJC_SELECTOR_REFERENCES_.434:
	.quad	l_OBJC_METH_VAR_NAME_.433

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.435:              ; @OBJC_METH_VAR_NAME_.435
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.436
_OBJC_SELECTOR_REFERENCES_.436:
	.quad	l_OBJC_METH_VAR_NAME_.435

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_
l__unnamed_nsconstantdoublenumber_:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x4038000000000000              ; double 24

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.437:              ; @OBJC_METH_VAR_NAME_.437
	.asciz	"stringValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.438
_OBJC_SELECTOR_REFERENCES_.438:
	.quad	l_OBJC_METH_VAR_NAME_.437

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.439:              ; @OBJC_METH_VAR_NAME_.439
	.asciz	"intValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.440
_OBJC_SELECTOR_REFERENCES_.440:
	.quad	l_OBJC_METH_VAR_NAME_.439

	.section	__TEXT,__cstring,cstring_literals
l_.str.442:                             ; @.str.442
	.asciz	"not injected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.443
l__unnamed_cfstring_.443:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.442
	.quad	12                              ; 0xc

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.444"
_OBJC_CLASSLIST_REFERENCES_$_.444:
	.quad	_OBJC_CLASS_$_TouchGuardWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.445:              ; @OBJC_METH_VAR_NAME_.445
	.asciz	"initWithWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.446
_OBJC_SELECTOR_REFERENCES_.446:
	.quad	l_OBJC_METH_VAR_NAME_.445

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.447"
_OBJC_CLASSLIST_REFERENCES_$_.447:
	.quad	_OBJC_CLASS_$_UIScreen

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.448:              ; @OBJC_METH_VAR_NAME_.448
	.asciz	"mainScreen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.449
_OBJC_SELECTOR_REFERENCES_.449:
	.quad	l_OBJC_METH_VAR_NAME_.448

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.450:              ; @OBJC_METH_VAR_NAME_.450
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.451
_OBJC_SELECTOR_REFERENCES_.451:
	.quad	l_OBJC_METH_VAR_NAME_.450

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.452:              ; @OBJC_METH_VAR_NAME_.452
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.453
_OBJC_SELECTOR_REFERENCES_.453:
	.quad	l_OBJC_METH_VAR_NAME_.452

	.section	__TEXT,__cstring,cstring_literals
l_.str.455:                             ; @.str.455
	.asciz	"TouchGuard window could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.456
l__unnamed_cfstring_.456:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.455
	.quad	38                              ; 0x26

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.457"
_OBJC_CLASSLIST_REFERENCES_$_.457:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.458:              ; @OBJC_METH_VAR_NAME_.458
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.459
_OBJC_SELECTOR_REFERENCES_.459:
	.quad	l_OBJC_METH_VAR_NAME_.458

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.460:              ; @OBJC_METH_VAR_NAME_.460
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.461
_OBJC_SELECTOR_REFERENCES_.461:
	.quad	l_OBJC_METH_VAR_NAME_.460

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.462:              ; @OBJC_METH_VAR_NAME_.462
	.asciz	"setOpaque:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.463
_OBJC_SELECTOR_REFERENCES_.463:
	.quad	l_OBJC_METH_VAR_NAME_.462

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.464:              ; @OBJC_METH_VAR_NAME_.464
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.465
_OBJC_SELECTOR_REFERENCES_.465:
	.quad	l_OBJC_METH_VAR_NAME_.464

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.466:              ; @OBJC_METH_VAR_NAME_.466
	.asciz	"setUserInteractionEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.467
_OBJC_SELECTOR_REFERENCES_.467:
	.quad	l_OBJC_METH_VAR_NAME_.466

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.468:              ; @OBJC_METH_VAR_NAME_.468
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.469
_OBJC_SELECTOR_REFERENCES_.469:
	.quad	l_OBJC_METH_VAR_NAME_.468

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.470"
_OBJC_CLASSLIST_REFERENCES_$_.470:
	.quad	_OBJC_CLASS_$_TouchGuardRootView

	.section	__TEXT,__cstring,cstring_literals
l_.str.472:                             ; @.str.472
	.asciz	"TouchGuard root view could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.473
l__unnamed_cfstring_.473:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.472
	.quad	41                              ; 0x29

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.474:              ; @OBJC_METH_VAR_NAME_.474
	.asciz	"setAutoresizingMask:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.475
_OBJC_SELECTOR_REFERENCES_.475:
	.quad	l_OBJC_METH_VAR_NAME_.474

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.476:              ; @OBJC_METH_VAR_NAME_.476
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.477
_OBJC_SELECTOR_REFERENCES_.477:
	.quad	l_OBJC_METH_VAR_NAME_.476

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.478:              ; @OBJC_METH_VAR_NAME_.478
	.asciz	"colorWithRed:green:blue:alpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.479
_OBJC_SELECTOR_REFERENCES_.479:
	.quad	l_OBJC_METH_VAR_NAME_.478

	.section	__TEXT,__cstring,cstring_literals
l_.str.481:                             ; @.str.481
	.asciz	"[touchguard] window created: class=TouchGuardWindow level=%.0f bounds=%.0fx%.0f geometryChanged=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.482
l__unnamed_cfstring_.482:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.481
	.quad	98                              ; 0x62

	.section	__TEXT,__cstring,cstring_literals
l_.str.484:                             ; @.str.484
	.asciz	"window: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.485
l__unnamed_cfstring_.485:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.484
	.quad	10                              ; 0xa

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.486"
_OBJC_CLASSLIST_REFERENCES_$_.486:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.487:              ; @OBJC_METH_VAR_NAME_.487
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.488
_OBJC_SELECTOR_REFERENCES_.488:
	.quad	l_OBJC_METH_VAR_NAME_.487

	.section	__TEXT,__cstring,cstring_literals
l_.str.490:                             ; @.str.490
	.asciz	"windowSceneManager"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.491
l__unnamed_cfstring_.491:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.490
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.492:              ; @OBJC_METH_VAR_NAME_.492
	.asciz	"performSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.493
_OBJC_SELECTOR_REFERENCES_.493:
	.quad	l_OBJC_METH_VAR_NAME_.492

	.section	__TEXT,__cstring,cstring_literals
l_.str.495:                             ; @.str.495
	.asciz	"activeDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.496
l__unnamed_cfstring_.496:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.495
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.498:                             ; @.str.498
	.asciz	"embeddedDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.499
l__unnamed_cfstring_.499:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.498
	.quad	26                              ; 0x1a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.500
__unnamed_array_storage.500:
	.quad	l__unnamed_cfstring_.496
	.quad	l__unnamed_cfstring_.499

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.500

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.501"
_OBJC_CLASSLIST_REFERENCES_$_.501:
	.quad	_OBJC_CLASS_$_UIWindowScene

	.section	__TEXT,__cstring,cstring_literals
l_.str.503:                             ; @.str.503
	.asciz	"SBWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.504
l__unnamed_cfstring_.504:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.503
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.505:              ; @OBJC_METH_VAR_NAME_.505
	.asciz	"connectedScenes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.506
_OBJC_SELECTOR_REFERENCES_.506:
	.quad	l_OBJC_METH_VAR_NAME_.505

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.507:              ; @OBJC_METH_VAR_NAME_.507
	.asciz	"activationState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.508
_OBJC_SELECTOR_REFERENCES_.508:
	.quad	l_OBJC_METH_VAR_NAME_.507

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.509:              ; @OBJC_METH_VAR_NAME_.509
	.asciz	"copy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.510
_OBJC_SELECTOR_REFERENCES_.510:
	.quad	l_OBJC_METH_VAR_NAME_.509

	.section	__TEXT,__cstring,cstring_literals
l_.str.512:                             ; @.str.512
	.asciz	"[touchguard] FAILSAFE: %@ -> blocking window disabled (pass-through)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.513
l__unnamed_cfstring_.513:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.512
	.quad	68                              ; 0x44

	.section	__TEXT,__cstring,cstring_literals
l_.str.515:                             ; @.str.515
	.asciz	"[touchguard] window shown: level=%.0f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.516
l__unnamed_cfstring_.516:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.515
	.quad	37                              ; 0x25

	.section	__TEXT,__cstring,cstring_literals
l_.str.518:                             ; @.str.518
	.asciz	"[touchguard] window hidden (complete pass-through)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.519
l__unnamed_cfstring_.519:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.518
	.quad	50                              ; 0x32

	.section	__TEXT,__cstring,cstring_literals
l_.str.521:                             ; @.str.521
	.asciz	"window show/hide: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.522
l__unnamed_cfstring_.522:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.521
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.524:                             ; @.str.524
	.asciz	"TouchGuard timer could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.525
l__unnamed_cfstring_.525:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.524
	.quad	37                              ; 0x25

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.527
___block_literal_global.527:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tg_start_timer_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.529:                             ; @.str.529
	.asciz	"[touchguard] recording deadline reached (auto-stop)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.530
l__unnamed_cfstring_.530:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.529
	.quad	51                              ; 0x33

	.section	__TEXT,__cstring,cstring_literals
l_.str.532:                             ; @.str.532
	.asciz	"timer: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.533
l__unnamed_cfstring_.533:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.532
	.quad	9                               ; 0x9

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.535
___block_literal_global.535:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tg_schedule_rings_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.537:                             ; @.str.537
	.asciz	"rings: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.538
l__unnamed_cfstring_.538:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.537
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.540:                             ; @.str.540
	.asciz	"[touchguard] ring update exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.541
l__unnamed_cfstring_.541:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.540
	.quad	38                              ; 0x26

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.542"
_OBJC_CLASSLIST_REFERENCES_$_.542:
	.quad	_OBJC_CLASS_$_CATransaction

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.543:              ; @OBJC_METH_VAR_NAME_.543
	.asciz	"begin"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.544
_OBJC_SELECTOR_REFERENCES_.544:
	.quad	l_OBJC_METH_VAR_NAME_.543

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.545:              ; @OBJC_METH_VAR_NAME_.545
	.asciz	"setDisableActions:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.546
_OBJC_SELECTOR_REFERENCES_.546:
	.quad	l_OBJC_METH_VAR_NAME_.545

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.547:              ; @OBJC_METH_VAR_NAME_.547
	.asciz	"commit"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.548
_OBJC_SELECTOR_REFERENCES_.548:
	.quad	l_OBJC_METH_VAR_NAME_.547

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.549:              ; @OBJC_METH_VAR_NAME_.549
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.550
_OBJC_SELECTOR_REFERENCES_.550:
	.quad	l_OBJC_METH_VAR_NAME_.549

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.551"
_OBJC_CLASSLIST_REFERENCES_$_.551:
	.quad	_OBJC_CLASS_$_CAShapeLayer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.552:              ; @OBJC_METH_VAR_NAME_.552
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.553
_OBJC_SELECTOR_REFERENCES_.553:
	.quad	l_OBJC_METH_VAR_NAME_.552

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.554:              ; @OBJC_METH_VAR_NAME_.554
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.555
_OBJC_SELECTOR_REFERENCES_.555:
	.quad	l_OBJC_METH_VAR_NAME_.554

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.556:              ; @OBJC_METH_VAR_NAME_.556
	.asciz	"addSublayer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.557
_OBJC_SELECTOR_REFERENCES_.557:
	.quad	l_OBJC_METH_VAR_NAME_.556

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.558"
_OBJC_CLASSLIST_REFERENCES_$_.558:
	.quad	_OBJC_CLASS_$_UIBezierPath

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.559:              ; @OBJC_METH_VAR_NAME_.559
	.asciz	"bezierPathWithOvalInRect:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.560
_OBJC_SELECTOR_REFERENCES_.560:
	.quad	l_OBJC_METH_VAR_NAME_.559

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.561:              ; @OBJC_METH_VAR_NAME_.561
	.asciz	"CGPath"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.562
_OBJC_SELECTOR_REFERENCES_.562:
	.quad	l_OBJC_METH_VAR_NAME_.561

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.563:              ; @OBJC_METH_VAR_NAME_.563
	.asciz	"setPath:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.564
_OBJC_SELECTOR_REFERENCES_.564:
	.quad	l_OBJC_METH_VAR_NAME_.563

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.565:              ; @OBJC_METH_VAR_NAME_.565
	.asciz	"CGColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.566
_OBJC_SELECTOR_REFERENCES_.566:
	.quad	l_OBJC_METH_VAR_NAME_.565

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.567:              ; @OBJC_METH_VAR_NAME_.567
	.asciz	"setFillColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.568
_OBJC_SELECTOR_REFERENCES_.568:
	.quad	l_OBJC_METH_VAR_NAME_.567

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.569:              ; @OBJC_METH_VAR_NAME_.569
	.asciz	"setStrokeColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.570
_OBJC_SELECTOR_REFERENCES_.570:
	.quad	l_OBJC_METH_VAR_NAME_.569

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.571:              ; @OBJC_METH_VAR_NAME_.571
	.asciz	"setLineWidth:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.572
_OBJC_SELECTOR_REFERENCES_.572:
	.quad	l_OBJC_METH_VAR_NAME_.571

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.573:              ; @OBJC_METH_VAR_NAME_.573
	.asciz	"flush"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.574
_OBJC_SELECTOR_REFERENCES_.574:
	.quad	l_OBJC_METH_VAR_NAME_.573

	.section	__TEXT,__cstring,cstring_literals
l_.str.576:                             ; @.str.576
	.asciz	"debug rings: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.577
l__unnamed_cfstring_.577:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.576
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.579:                             ; @.str.579
	.asciz	"[touchguard] debug rings disabled after error: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.580
l__unnamed_cfstring_.580:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.579
	.quad	49                              ; 0x31

	.section	__TEXT,__cstring,cstring_literals
l_.str.582:                             ; @.str.582
	.asciz	"hit-test/touch handler failure (failures=%d)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.583
l__unnamed_cfstring_.583:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.582
	.quad	44                              ; 0x2c

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.584:              ; @OBJC_METH_VAR_NAME_.584
	.asciz	"dataWithJSONObject:options:error:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.585
_OBJC_SELECTOR_REFERENCES_.585:
	.quad	l_OBJC_METH_VAR_NAME_.584

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.586:              ; @OBJC_METH_VAR_NAME_.586
	.asciz	"initWithData:encoding:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.587
_OBJC_SELECTOR_REFERENCES_.587:
	.quad	l_OBJC_METH_VAR_NAME_.586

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
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.588"
_OBJC_CLASSLIST_REFERENCES_$_.588:
	.quad	_OBJC_CLASS_$_UIDevice

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.589:              ; @OBJC_METH_VAR_NAME_.589
	.asciz	"currentDevice"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.590
_OBJC_SELECTOR_REFERENCES_.590:
	.quad	l_OBJC_METH_VAR_NAME_.589

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.591:              ; @OBJC_METH_VAR_NAME_.591
	.asciz	"beginGeneratingDeviceOrientationNotifications"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.592
_OBJC_SELECTOR_REFERENCES_.592:
	.quad	l_OBJC_METH_VAR_NAME_.591

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.593:              ; @OBJC_METH_VAR_NAME_.593
	.asciz	"orientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.594
_OBJC_SELECTOR_REFERENCES_.594:
	.quad	l_OBJC_METH_VAR_NAME_.593

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.595:              ; @OBJC_METH_VAR_NAME_.595
	.asciz	"statusBarOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.596
_OBJC_SELECTOR_REFERENCES_.596:
	.quad	l_OBJC_METH_VAR_NAME_.595

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.597:              ; @OBJC_METH_VAR_NAME_.597
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.598
_OBJC_SELECTOR_REFERENCES_.598:
	.quad	l_OBJC_METH_VAR_NAME_.597

	.section	__TEXT,__cstring,cstring_literals
l_.str.600:                             ; @.str.600
	.asciz	"FBSOrientationObserver"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.601
l__unnamed_cfstring_.601:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.600
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.602:              ; @OBJC_METH_VAR_NAME_.602
	.asciz	"interfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.603
_OBJC_SELECTOR_REFERENCES_.603:
	.quad	l_OBJC_METH_VAR_NAME_.602

	.section	__TEXT,__cstring,cstring_literals
l_.str.605:                             ; @.str.605
	.asciz	"last"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.606
l__unnamed_cfstring_.606:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.605
	.quad	4                               ; 0x4

.zerofill __DATA,__bss,_gLastPrefEnabled,1,0 ; @gLastPrefEnabled
	.section	__TEXT,__cstring,cstring_literals
l_.str.608:                             ; @.str.608
	.asciz	"[touchguard] failsafe cleared by settings change"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.609
l__unnamed_cfstring_.609:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.608
	.quad	48                              ; 0x30

	.section	__TEXT,__cstring,cstring_literals
l_.str.611:                             ; @.str.611
	.asciz	"prefs handler: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.612
l__unnamed_cfstring_.612:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.611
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
	.p2align	2, 0x0                          ; @switch.table.tg_refresh_geometry.615
l_switch.table.tg_refresh_geometry.615:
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
