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
	tbz	x16, #62, Ltmp2195
	brk	#0xc471
Ltmp2195:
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
Ltmp2196:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2196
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
	sub	sp, sp, #112
	stp	d11, d10, [sp, #48]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #64]               ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset b8, -40
	.cfi_offset b9, -48
	.cfi_offset b10, -56
	.cfi_offset b11, -64
	mov.16b	v9, v1
	mov.16b	v8, v0
Lloh2:
	adrp	x0, _gLock@PAGE
Lloh3:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_trylock
	cbnz	w0, LBB1_12
; %bb.1:
Lloh4:
	adrp	x9, _gState@PAGE+2376
Lloh5:
	add	x9, x9, _gState@PAGEOFF+2376
	ldr	w8, [x9]
	ldr	d0, [x9, #96]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x9, #96]
	cmp	w8, #1
	b.eq	LBB1_6
; %bb.2:
	cmp	w8, #2
	b.ne	LBB1_10
; %bb.3:
	adrp	x8, _gState@PAGE+2380
	ldrb	w8, [x8, _gState@PAGEOFF+2380]
	cmp	w8, #1
	b.ne	LBB1_14
; %bb.4:
	adrp	x8, _gState@PAGE+2577
	ldrb	w19, [x8, _gState@PAGEOFF+2577]
Ltmp8:
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov	w0, #1                          ; =0x1
	bl	_tg_record_locked
Ltmp9:
; %bb.5:
	cmp	w0, #1
	cset	w8, ne
	orr	w20, w8, w19
Lloh6:
	adrp	x8, _gState@PAGE+2552
Lloh7:
	add	x8, x8, _gState@PAGEOFF+2552
	ldp	d0, d1, [x8]
	tst	w20, #0x1
	movi.2d	v2, #0000000000000000
	fcsel	d11, d2, d1, ne
	fcsel	d10, d2, d0, ne
	mov	w19, #1                         ; =0x1
	b	LBB1_16
LBB1_6:
	stp	d9, d8, [sp, #32]
Lloh8:
	adrp	x8, _gState@PAGE+2428
Lloh9:
	add	x8, x8, _gState@PAGEOFF+2428
	ldp	w0, w1, [x8]
	ldur	d0, [x8, #12]
	ldur	d1, [x8, #20]
Ltmp3:
	add	x2, sp, #40
	add	x3, sp, #32
	mov.16b	v2, v8
	mov.16b	v3, v9
	bl	_tg_window_to_natural
Ltmp4:
; %bb.7:
Lloh10:
	adrp	x0, _gState@PAGE+40
Lloh11:
	add	x0, x0, _gState@PAGEOFF+40
	ldr	w1, [x0, #1536]
	ldp	d1, d0, [sp, #32]
Ltmp5:
	bl	_tg_hit_any
Ltmp6:
; %bb.8:
	mov	x19, x0
	cbz	w0, LBB1_10
; %bb.9:
	movi.2d	v10, #0000000000000000
	b	LBB1_15
LBB1_10:
	adrp	x8, _gState@PAGE+2488
	ldr	d0, [x8, _gState@PAGEOFF+2488]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2488]
LBB1_11:
Lloh12:
	adrp	x0, _gLock@PAGE
Lloh13:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
LBB1_12:
	mov	w19, #0                         ; =0x0
LBB1_13:
	mov	x0, x19
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #64]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
LBB1_14:
	movi.2d	v10, #0000000000000000
	mov	w19, #1                         ; =0x1
LBB1_15:
	mov	w20, #1                         ; =0x1
	movi.2d	v11, #0000000000000000
LBB1_16:
	adrp	x8, _gState@PAGE+2480
	ldr	d0, [x8, _gState@PAGEOFF+2480]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2480]
Lloh14:
	adrp	x0, _gLock@PAGE
Lloh15:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	tbnz	w20, #0, LBB1_13
; %bb.17:
	stp	d10, d11, [sp, #16]
	stp	d8, d9, [sp]
Lloh16:
	adrp	x0, l__unnamed_cfstring_.551@PAGE
Lloh17:
	add	x0, x0, l__unnamed_cfstring_.551@PAGEOFF
	bl	_rl_log
	b	LBB1_13
LBB1_18:
Ltmp10:
	b	LBB1_20
LBB1_19:
Ltmp7:
LBB1_20:
	cmp	w1, #1
	b.ne	LBB1_22
; %bb.21:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB1_11
LBB1_22:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2, Lloh3
	.loh AdrpAdd	Lloh4, Lloh5
	.loh AdrpAdd	Lloh6, Lloh7
	.loh AdrpAdd	Lloh8, Lloh9
	.loh AdrpAdd	Lloh10, Lloh11
	.loh AdrpAdd	Lloh12, Lloh13
	.loh AdrpAdd	Lloh14, Lloh15
	.loh AdrpAdd	Lloh16, Lloh17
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
	.uleb128 Ltmp8-Lfunc_begin1             ;   Call between Lfunc_begin1 and Ltmp8
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp8-Lfunc_begin1             ; >> Call Site 2 <<
	.uleb128 Ltmp9-Ltmp8                    ;   Call between Ltmp8 and Ltmp9
	.uleb128 Ltmp10-Lfunc_begin1            ;     jumps to Ltmp10
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp3-Lfunc_begin1             ; >> Call Site 3 <<
	.uleb128 Ltmp6-Ltmp3                    ;   Call between Ltmp3 and Ltmp6
	.uleb128 Ltmp7-Lfunc_begin1             ;     jumps to Ltmp7
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp6-Lfunc_begin1             ; >> Call Site 4 <<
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
Ltmp2197:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2197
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
Ltmp11:
	mov.16b	v0, v9
	mov.16b	v1, v8
	bl	_tg_hit_test_point
Ltmp12:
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
Ltmp13:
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
	.uleb128 Ltmp11-Lfunc_begin2            ;   Call between Lfunc_begin2 and Ltmp11
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp11-Lfunc_begin2            ; >> Call Site 2 <<
	.uleb128 Ltmp12-Ltmp11                  ;   Call between Ltmp11 and Ltmp12
	.uleb128 Ltmp13-Lfunc_begin2            ;     jumps to Ltmp13
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp12-Lfunc_begin2            ; >> Call Site 3 <<
	.uleb128 Lfunc_end2-Ltmp12              ;   Call between Ltmp12 and Lfunc_end2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end2:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2198:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2198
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
Ltmp14:
	mov.16b	v0, v9
	mov.16b	v1, v8
	bl	_tg_hit_test_point
Ltmp15:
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
Ltmp16:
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
	.uleb128 Ltmp14-Lfunc_begin3            ;   Call between Lfunc_begin3 and Ltmp14
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp14-Lfunc_begin3            ; >> Call Site 2 <<
	.uleb128 Ltmp15-Ltmp14                  ;   Call between Ltmp14 and Ltmp15
	.uleb128 Ltmp16-Lfunc_begin3            ;     jumps to Ltmp16
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp15-Lfunc_begin3            ; >> Call Site 3 <<
	.uleb128 Lfunc_end3-Ltmp15              ;   Call between Ltmp15 and Lfunc_end3
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end3:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2199:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2199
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
Ltmp17:
	mov.16b	v0, v9
	mov.16b	v1, v8
	bl	_tg_hit_test_point
Ltmp18:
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
	tbz	x16, #62, Ltmp2200
	brk	#0xc471
Ltmp2200:
	b	_objc_autoreleaseReturnValue
LBB4_3:
Ltmp19:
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
	.uleb128 Ltmp17-Lfunc_begin4            ;   Call between Lfunc_begin4 and Ltmp17
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp17-Lfunc_begin4            ; >> Call Site 2 <<
	.uleb128 Ltmp18-Ltmp17                  ;   Call between Ltmp17 and Ltmp18
	.uleb128 Ltmp19-Lfunc_begin4            ;     jumps to Ltmp19
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp18-Lfunc_begin4            ; >> Call Site 3 <<
	.uleb128 Lfunc_end4-Ltmp18              ;   Call between Ltmp18 and Lfunc_end4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end4:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2201:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2201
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
	sub	sp, sp, #352
	stp	d9, d8, [sp, #240]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #256]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #272]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #288]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #304]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #320]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #336]            ; 16-byte Folded Spill
	add	x29, sp, #336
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
	mov	x20, x3
	mov	x19, x2
Lloh18:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh19:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh20:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x2
	bl	_objc_retain
	str	x20, [sp, #16]                  ; 8-byte Folded Spill
	mov	x0, x20
	bl	_objc_retain
	mov	x0, x19
	bl	_objc_retain
Ltmp20:
Lloh21:
	adrp	x0, _gLock@PAGE
Lloh22:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_trylock
Ltmp21:
; %bb.1:
	cbnz	w0, LBB5_33
; %bb.2:
Lloh23:
	adrp	x8, _gState@PAGE+2376
Lloh24:
	add	x8, x8, _gState@PAGEOFF+2376
	ldrb	w9, [x8, #4]
	ldr	w8, [x8]
Lloh25:
	adrp	x10, _gPoints@PAGE
Lloh26:
	ldr	x10, [x10, _gPoints@PAGEOFF]
	cmp	w9, #1
	ccmp	w8, #2, #0, eq
	ccmp	x10, #0, #4, eq
	b.ne	LBB5_4
; %bb.3:
	adrp	x8, _gState@PAGE+2496
	ldr	d0, [x8, _gState@PAGEOFF+2496]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2496]
Ltmp22:
Lloh27:
	adrp	x0, _gLock@PAGE
Lloh28:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp23:
	b	LBB5_33
LBB5_4:
	adrp	x8, _gState@PAGE+2544
	ldr	d0, [x8, _gState@PAGEOFF+2544]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2544]
Ltmp24:
Lloh29:
	adrp	x0, _gLock@PAGE
Lloh30:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp25:
; %bb.5:
Lloh31:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.552@PAGE
Lloh32:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.552@PAGEOFF]
Ltmp26:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp27:
; %bb.6:
Ltmp28:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp29:
; %bb.7:
	tbnz	w0, #0, LBB5_11
; %bb.8:
Lloh33:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.444@PAGE
Lloh34:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.444@PAGEOFF]
Ltmp30:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp31:
; %bb.9:
Ltmp32:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp33:
; %bb.10:
	tbz	w0, #0, LBB5_33
LBB5_11:
Lloh35:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.357@PAGE
Lloh36:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.357@PAGEOFF]
Ltmp34:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp35:
; %bb.12:
	cmp	x0, #1
	b.lt	LBB5_33
; %bb.13:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	mov	x0, x19
	bl	_objc_retain
Lloh37:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.446@PAGE
Lloh38:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.446@PAGEOFF]
Ltmp36:
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x19
	str	x1, [sp, #8]                    ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp37:
; %bb.14:
	mov	x22, x0
	cbz	x0, LBB5_32
; %bb.15:
	ldr	x8, [sp, #48]
Lloh39:
	adrp	x23, _gLock@PAGE
Lloh40:
	add	x23, x23, _gLock@PAGEOFF
Lloh41:
	adrp	x26, _gState@PAGE+2416
Lloh42:
	add	x26, x26, _gState@PAGEOFF+2416
	ldr	x27, [x8]
	fmov	d8, #1.00000000
Lloh43:
	adrp	x24, l__unnamed_cfstring_.555@PAGE
Lloh44:
	add	x24, x24, l__unnamed_cfstring_.555@PAGEOFF
	mov	w20, #1                         ; =0x1
LBB5_16:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB5_17 Depth 2
	mov	x21, #0                         ; =0x0
LBB5_17:                                ;   Parent Loop BB5_16 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	LBB5_19
; %bb.18:                               ;   in Loop: Header=BB5_17 Depth=2
Ltmp39:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp40:
LBB5_19:                                ;   in Loop: Header=BB5_17 Depth=2
	ldr	x8, [sp, #40]
	add	x8, x8, x21, lsl #3
	ldr	x25, [x8]
	mov	x0, x25
	bl	_objc_retain
	strb	wzr, [sp, #31]
Ltmp42:
	add	x1, sp, #31
	mov	x0, x25
	bl	_tg_touch_window_point
Ltmp43:
; %bb.20:                               ;   in Loop: Header=BB5_17 Depth=2
	ldrb	w8, [sp, #31]
	tbz	w8, #0, LBB5_22
; %bb.21:                               ;   in Loop: Header=BB5_17 Depth=2
Ltmp51:
	mov	w0, #2                          ; =0x2
	bl	_tg_record_window_point
Ltmp52:
	b	LBB5_28
LBB5_22:                                ;   in Loop: Header=BB5_17 Depth=2
Ltmp44:
	mov	x0, x23
	bl	_pthread_mutex_lock
Ltmp45:
; %bb.23:                               ;   in Loop: Header=BB5_17 Depth=2
	ldr	d0, [x26]
	fadd	d0, d0, d8
	str	d0, [x26]
	ldrb	w28, [x26, #162]
	tbnz	w28, #0, LBB5_25
; %bb.24:                               ;   in Loop: Header=BB5_17 Depth=2
	adrp	x8, _gState@PAGE+2578
	strb	w20, [x8, _gState@PAGEOFF+2578]
LBB5_25:                                ;   in Loop: Header=BB5_17 Depth=2
Ltmp46:
	mov	x0, x23
	bl	_pthread_mutex_unlock
Ltmp47:
; %bb.26:                               ;   in Loop: Header=BB5_17 Depth=2
	tbnz	w28, #0, LBB5_28
; %bb.27:                               ;   in Loop: Header=BB5_17 Depth=2
Ltmp48:
	mov	x0, x24
	bl	_rl_log
Ltmp49:
LBB5_28:                                ;   in Loop: Header=BB5_17 Depth=2
Ltmp61:
	mov	x0, x25
	bl	_objc_release
Ltmp62:
; %bb.29:                               ;   in Loop: Header=BB5_17 Depth=2
	add	x21, x21, #1
	cmp	x22, x21
	b.ne	LBB5_17
; %bb.30:                               ;   in Loop: Header=BB5_16 Depth=1
Ltmp63:
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x19
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp64:
; %bb.31:                               ;   in Loop: Header=BB5_16 Depth=1
	mov	x22, x0
	cbnz	x0, LBB5_16
LBB5_32:
Ltmp66:
	mov	x0, x19
	bl	_objc_release
Ltmp67:
LBB5_33:
Ltmp68:
	mov	x0, x19
	bl	_objc_release
Ltmp69:
LBB5_34:
Ltmp70:
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp71:
; %bb.35:
Ltmp72:
	mov	x0, x19
	bl	_objc_release
Ltmp73:
; %bb.36:
	ldur	x8, [x29, #-112]
Lloh45:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh46:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh47:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB5_38
; %bb.37:
	ldp	x29, x30, [sp, #336]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #320]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #304]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #288]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #272]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #256]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #240]              ; 16-byte Folded Reload
	add	sp, sp, #352
	retab
LBB5_38:
	bl	___stack_chk_fail
LBB5_39:
Ltmp65:
	b	LBB5_42
LBB5_40:
Ltmp38:
	mov	x21, x0
	cbnz	w1, LBB5_51
	b	LBB5_54
LBB5_41:
Ltmp41:
LBB5_42:
	mov	x8, x1
	mov	x21, x0
	cbnz	w8, LBB5_51
	b	LBB5_54
LBB5_43:
Ltmp50:
	b	LBB5_45
LBB5_44:
Ltmp53:
LBB5_45:
	mov	x21, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
	cmp	w1, #1
	b.ne	LBB5_51
; %bb.46:
	mov	x0, x21
	bl	_objc_begin_catch
	mov	x21, x0
	bl	_objc_retain
Ltmp54:
Lloh48:
	adrp	x0, _gLock@PAGE
Lloh49:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp55:
; %bb.47:
	adrp	x8, _gState@PAGE+2416
	ldr	d0, [x8, _gState@PAGEOFF+2416]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2416]
Ltmp56:
Lloh50:
	adrp	x0, _gLock@PAGE
Lloh51:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp57:
; %bb.48:
Ltmp59:
	mov	x0, x21
	bl	_objc_release
Ltmp60:
; %bb.49:
	bl	_objc_end_catch
	b	LBB5_32
LBB5_50:
Ltmp58:
	mov	x22, x1
	mov	x21, x0
	bl	_objc_end_catch
	mov	x1, x22
LBB5_51:
	cmp	w1, #1
	b.ne	LBB5_54
; %bb.52:
	mov	x0, x21
	bl	_objc_begin_catch
Lloh52:
	adrp	x8, __MergedGlobals@PAGE
Lloh53:
	add	x8, x8, __MergedGlobals@PAGEOFF
	mov	w9, #1                          ; =0x1
	ldaddal	w9, w10, [x8]
	add	x8, x8, #4
	stlr	w9, [x8]
	bl	_objc_end_catch
	b	LBB5_34
LBB5_53:
Ltmp74:
	mov	x21, x0
LBB5_54:
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh21, Lloh22
	.loh AdrpLdrGotLdr	Lloh18, Lloh19, Lloh20
	.loh AdrpLdr	Lloh25, Lloh26
	.loh AdrpAdd	Lloh23, Lloh24
	.loh AdrpAdd	Lloh27, Lloh28
	.loh AdrpAdd	Lloh29, Lloh30
	.loh AdrpLdr	Lloh31, Lloh32
	.loh AdrpLdr	Lloh33, Lloh34
	.loh AdrpLdr	Lloh35, Lloh36
	.loh AdrpLdr	Lloh37, Lloh38
	.loh AdrpAdd	Lloh43, Lloh44
	.loh AdrpAdd	Lloh41, Lloh42
	.loh AdrpAdd	Lloh39, Lloh40
	.loh AdrpLdrGotLdr	Lloh45, Lloh46, Lloh47
	.loh AdrpAdd	Lloh48, Lloh49
	.loh AdrpAdd	Lloh50, Lloh51
	.loh AdrpAdd	Lloh52, Lloh53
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
	.uleb128 Ltmp20-Lfunc_begin5            ;   Call between Lfunc_begin5 and Ltmp20
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp20-Lfunc_begin5            ; >> Call Site 2 <<
	.uleb128 Ltmp35-Ltmp20                  ;   Call between Ltmp20 and Ltmp35
	.uleb128 Ltmp38-Lfunc_begin5            ;     jumps to Ltmp38
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp35-Lfunc_begin5            ; >> Call Site 3 <<
	.uleb128 Ltmp36-Ltmp35                  ;   Call between Ltmp35 and Ltmp36
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp36-Lfunc_begin5            ; >> Call Site 4 <<
	.uleb128 Ltmp37-Ltmp36                  ;   Call between Ltmp36 and Ltmp37
	.uleb128 Ltmp38-Lfunc_begin5            ;     jumps to Ltmp38
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp39-Lfunc_begin5            ; >> Call Site 5 <<
	.uleb128 Ltmp40-Ltmp39                  ;   Call between Ltmp39 and Ltmp40
	.uleb128 Ltmp41-Lfunc_begin5            ;     jumps to Ltmp41
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp40-Lfunc_begin5            ; >> Call Site 6 <<
	.uleb128 Ltmp42-Ltmp40                  ;   Call between Ltmp40 and Ltmp42
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp42-Lfunc_begin5            ; >> Call Site 7 <<
	.uleb128 Ltmp52-Ltmp42                  ;   Call between Ltmp42 and Ltmp52
	.uleb128 Ltmp53-Lfunc_begin5            ;     jumps to Ltmp53
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp44-Lfunc_begin5            ; >> Call Site 8 <<
	.uleb128 Ltmp49-Ltmp44                  ;   Call between Ltmp44 and Ltmp49
	.uleb128 Ltmp50-Lfunc_begin5            ;     jumps to Ltmp50
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp61-Lfunc_begin5            ; >> Call Site 9 <<
	.uleb128 Ltmp62-Ltmp61                  ;   Call between Ltmp61 and Ltmp62
	.uleb128 Ltmp74-Lfunc_begin5            ;     jumps to Ltmp74
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp63-Lfunc_begin5            ; >> Call Site 10 <<
	.uleb128 Ltmp64-Ltmp63                  ;   Call between Ltmp63 and Ltmp64
	.uleb128 Ltmp65-Lfunc_begin5            ;     jumps to Ltmp65
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp66-Lfunc_begin5            ; >> Call Site 11 <<
	.uleb128 Ltmp73-Ltmp66                  ;   Call between Ltmp66 and Ltmp73
	.uleb128 Ltmp74-Lfunc_begin5            ;     jumps to Ltmp74
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp73-Lfunc_begin5            ; >> Call Site 12 <<
	.uleb128 Ltmp54-Ltmp73                  ;   Call between Ltmp73 and Ltmp54
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp54-Lfunc_begin5            ; >> Call Site 13 <<
	.uleb128 Ltmp57-Ltmp54                  ;   Call between Ltmp54 and Ltmp57
	.uleb128 Ltmp58-Lfunc_begin5            ;     jumps to Ltmp58
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp59-Lfunc_begin5            ; >> Call Site 14 <<
	.uleb128 Ltmp60-Ltmp59                  ;   Call between Ltmp59 and Ltmp60
	.uleb128 Ltmp74-Lfunc_begin5            ;     jumps to Ltmp74
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp60-Lfunc_begin5            ; >> Call Site 15 <<
	.uleb128 Lfunc_end5-Ltmp60              ;   Call between Ltmp60 and Lfunc_end5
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
Ltmp2202:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2202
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
	sub	sp, sp, #224
	stp	d11, d10, [sp, #128]            ; 16-byte Folded Spill
	stp	d9, d8, [sp, #144]              ; 16-byte Folded Spill
	stp	x24, x23, [sp, #160]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #176]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #192]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #208]            ; 16-byte Folded Spill
	add	x29, sp, #208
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
	tbz	w8, #0, LBB6_31
; %bb.2:
Lloh54:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh55:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh56:
	ldr	w8, [x8]
Lloh57:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh58:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh59:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB6_6
; %bb.3:
	mov	w0, #0                          ; =0x0
Lloh60:
	adrp	x8, l__unnamed_cfstring_.15@PAGE
Lloh61:
	add	x8, x8, l__unnamed_cfstring_.15@PAGEOFF
	b	LBB6_32
LBB6_4:
	ldrb	w8, [x20, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB6_60
; %bb.5:
Lloh62:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh63:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh64:
	ldr	w8, [x8]
Lloh65:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh66:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh67:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB6_60
LBB6_6:
Lloh68:
	adrp	x8, __MergedGlobals@PAGE
Lloh69:
	add	x8, x8, __MergedGlobals@PAGEOFF
	add	x9, x8, #4
	stlr	wzr, [x9]
	stlr	wzr, [x8]
Ltmp75:
Lloh70:
	adrp	x0, _gLock@PAGE
Lloh71:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp76:
; %bb.7:
	adrp	x8, _gState@PAGE+2579
	strb	wzr, [x8, _gState@PAGEOFF+2579]
Ltmp77:
Lloh72:
	adrp	x0, _gLock@PAGE
Lloh73:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp78:
; %bb.8:
Lloh74:
	adrp	x8, _gScriptOwned@PAGE
	strb	wzr, [x8, _gScriptOwned@PAGEOFF]
Lloh75:
	adrp	x8, _gScriptOwner@PAGE
	ldr	x0, [x8, _gScriptOwner@PAGEOFF]
	str	xzr, [x8, _gScriptOwner@PAGEOFF]
	bl	_objc_release
Lloh76:
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Lloh77:
	adrp	x8, _gPrefEnabledValid@PAGE
	strb	wzr, [x8, _gPrefEnabledValid@PAGEOFF]
Ltmp79:
	bl	_tg_drop_stale_window_if_needed
Ltmp80:
; %bb.9:
Ltmp81:
	mov	w0, #1                          ; =0x1
	bl	_tg_apply_state
Ltmp82:
; %bb.10:
	ldrb	w8, [x20, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB6_33
; %bb.11:
Ltmp84:
Lloh78:
	adrp	x0, _gLock@PAGE
Lloh79:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp85:
; %bb.12:
Lloh80:
	adrp	x8, _gState@PAGE+8
Lloh81:
	ldr	d0, [x8, _gState@PAGEOFF+8]
	frinta	d0, d0
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
Lloh82:
	adrp	x9, lCPI6_0@PAGE
Lloh83:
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
	cbz	x0, LBB6_47
LBB6_14:
Lloh84:
	adrp	x8, _gPointCount@PAGE
	str	wzr, [x8, _gPointCount@PAGEOFF]
Lloh85:
	adrp	x8, _gState@PAGE+2380
Lloh86:
	add	x8, x8, _gState@PAGEOFF+2380
	strh	wzr, [x8, #196]
	strb	wzr, [x8, #198]
	stur	xzr, [x8, #36]
	stur	xzr, [x8, #28]
	movi.2d	v0, #0000000000000000
	stur	q0, [x8, #92]
	stur	q0, [x8, #108]
	stur	q0, [x8, #124]
	stur	q0, [x8, #140]
	stur	q0, [x8, #156]
	mov	w9, #1                          ; =0x1
	strb	w9, [x8]
Ltmp86:
	bl	_CACurrentMediaTime
Ltmp87:
; %bb.15:
Lloh87:
	adrp	x8, _gState@PAGE+2376
Lloh88:
	add	x8, x8, _gState@PAGEOFF+2376
	fadd	d1, d8, d0
	stp	d0, d1, [x8, #16]
	ldr	w9, [x8, #8]
	add	w22, w9, #1
	str	w22, [x8, #8]
	ldrb	w9, [x8, #203]
	cmp	w9, #0
	mov	w10, #2                         ; =0x2
	csel	w10, wzr, w10, ne
	str	w10, [x8]
	eor	w21, w9, #0x1
LBB6_16:
Ltmp88:
Lloh89:
	adrp	x0, _gLock@PAGE
Lloh90:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp89:
; %bb.17:
	ldr	x8, [x20, _gPoints@PAGEOFF]
	cbz	x8, LBB6_35
; %bb.18:
	tbz	w21, #0, LBB6_37
; %bb.19:
Ltmp94:
	bl	_tg_window_ensure
Ltmp95:
; %bb.20:
	tbz	w0, #0, LBB6_41
; %bb.21:
Ltmp102:
	mov	w0, #1                          ; =0x1
	bl	_tg_window_show
Ltmp103:
; %bb.22:
Ltmp104:
	bl	_tg_start_timer
Ltmp105:
; %bb.23:
Ltmp106:
	bl	_tg_schedule_rings
Ltmp107:
; %bb.24:
Ltmp108:
	mov	w0, #1                          ; =0x1
	bl	_tg_send_event_set_active
Ltmp109:
; %bb.25:
Ltmp111:
Lloh91:
	adrp	x0, _gLock@PAGE
Lloh92:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp112:
; %bb.26:
Lloh93:
	adrp	x8, _gState@PAGE+2428
Lloh94:
	add	x8, x8, _gState@PAGEOFF+2428
	ldur	d9, [x8, #12]
	ldur	d10, [x8, #20]
	ldp	w21, w20, [x8]
Ltmp113:
Lloh95:
	adrp	x0, _gLock@PAGE
Lloh96:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp114:
; %bb.27:
Lloh97:
	adrp	x8, l__unnamed_cfstring_.39@PAGE
Lloh98:
	add	x8, x8, l__unnamed_cfstring_.39@PAGEOFF
Lloh99:
	adrp	x9, l__unnamed_cfstring_.36@PAGE
Lloh100:
	add	x9, x9, l__unnamed_cfstring_.36@PAGEOFF
	cmp	w21, #1
	csel	x8, x9, x8, eq
	adrp	x9, _gWindowShown@PAGE
	ldrb	w9, [x9, _gWindowShown@PAGEOFF]
Lloh101:
	adrp	x10, _gBounds@PAGE+16
Lloh102:
	add	x10, x10, _gBounds@PAGEOFF+16
	ldp	d0, d1, [x10]
	adrp	x10, _gSendEventInstalled@PAGE
	ldrb	w10, [x10, _gSendEventInstalled@PAGEOFF]
Lloh103:
	adrp	x11, _gSendEventActive@PAGE
Lloh104:
	add	x11, x11, _gSendEventActive@PAGEOFF
	ldar	w11, [x11]
	cmp	w11, #0
	cset	w11, ne
Ltmp115:
	stp	d0, d1, [sp, #48]
	stp	x8, x9, [sp, #32]
	str	x20, [sp, #24]
	stp	d9, d10, [sp, #8]
	str	d8, [sp]
Lloh105:
	adrp	x0, l__unnamed_cfstring_.33@PAGE
Lloh106:
	add	x0, x0, l__unnamed_cfstring_.33@PAGEOFF
	stp	x10, x11, [sp, #64]
	bl	_rl_log
Ltmp116:
; %bb.28:
Lloh107:
	adrp	x8, lCPI6_1@PAGE
Lloh108:
	ldr	d0, [x8, lCPI6_1@PAGEOFF]
	fmul	d0, d8, d0
	fcvtzs	x1, d0
	mov	x0, #0                          ; =0x0
	bl	_dispatch_time
	mov	x21, x0
Ltmp117:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp118:
; %bb.29:
	mov	x20, x0
	add	x8, sp, #80
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #80]
Lloh109:
	adrp	x9, lCPI6_2@PAGE
Lloh110:
	ldr	d0, [x9, lCPI6_2@PAGEOFF]
	str	d0, [sp, #88]
	add	x8, x8, #16
Lloh111:
	adrp	x9, "___block_descriptor_44_e5_v8?0l"@PAGE
Lloh112:
	add	x9, x9, "___block_descriptor_44_e5_v8?0l"@PAGEOFF
	adrp	x16, ___touchguard_start_recording_block_invoke@PAGE
	add	x16, x16, ___touchguard_start_recording_block_invoke@PAGEOFF
	pacia	x16, x8
	stp	x16, x9, [sp, #96]
	str	w22, [sp, #120]
	str	d8, [sp, #112]
Ltmp119:
	add	x0, sp, #80
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp120:
; %bb.30:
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
	b	LBB6_61
LBB6_31:
	mov	w0, #0                          ; =0x0
Lloh113:
	adrp	x8, l__unnamed_cfstring_.12@PAGE
Lloh114:
	add	x8, x8, l__unnamed_cfstring_.12@PAGEOFF
LBB6_32:
	str	x8, [x19]
	b	LBB6_61
LBB6_33:
	cbz	x19, LBB6_60
; %bb.34:
	mov	w0, #0                          ; =0x0
Lloh115:
	adrp	x8, l__unnamed_cfstring_.18@PAGE
Lloh116:
	add	x8, x8, l__unnamed_cfstring_.18@PAGEOFF
	b	LBB6_32
LBB6_35:
	cbz	x19, LBB6_60
; %bb.36:
	mov	w0, #0                          ; =0x0
Lloh117:
	adrp	x8, l__unnamed_cfstring_.21@PAGE
Lloh118:
	add	x8, x8, l__unnamed_cfstring_.21@PAGEOFF
	b	LBB6_32
LBB6_37:
Ltmp90:
Lloh119:
	adrp	x0, _gLock@PAGE
Lloh120:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp91:
; %bb.38:
Lloh121:
	adrp	x8, _gState@PAGE+2376
Lloh122:
	add	x8, x8, _gState@PAGEOFF+2376
	strb	wzr, [x8, #4]
	ldr	w9, [x8, #8]
	add	w9, w9, #1
	str	w9, [x8, #8]
	str	wzr, [x8]
Ltmp92:
Lloh123:
	adrp	x0, _gLock@PAGE
Lloh124:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp93:
; %bb.39:
	cbz	x19, LBB6_60
; %bb.40:
Lloh125:
	adrp	x8, _gLastError@PAGE
Lloh126:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh127:
	adrp	x9, l__unnamed_cfstring_.24@PAGE
Lloh128:
	add	x9, x9, l__unnamed_cfstring_.24@PAGEOFF
	b	LBB6_46
LBB6_41:
Ltmp96:
Lloh129:
	adrp	x0, _gLock@PAGE
Lloh130:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp97:
; %bb.42:
Lloh131:
	adrp	x8, _gState@PAGE+2376
Lloh132:
	add	x8, x8, _gState@PAGEOFF+2376
	strb	wzr, [x8, #4]
	ldr	w9, [x8, #8]
	add	w9, w9, #1
	str	w9, [x8, #8]
	str	wzr, [x8]
Ltmp98:
Lloh133:
	adrp	x0, _gLock@PAGE
Lloh134:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp99:
; %bb.43:
	adrp	x20, _gLastError@PAGE
	ldr	x8, [x20, _gLastError@PAGEOFF]
Lloh135:
	adrp	x9, l__unnamed_cfstring_.27@PAGE
Lloh136:
	add	x9, x9, l__unnamed_cfstring_.27@PAGEOFF
	cmp	x8, #0
	csel	x0, x9, x8, eq
Ltmp100:
	bl	_tg_enter_failsafe
Ltmp101:
; %bb.44:
	cbz	x19, LBB6_60
; %bb.45:
	ldr	x8, [x20, _gLastError@PAGEOFF]
Lloh137:
	adrp	x9, l__unnamed_cfstring_.30@PAGE
Lloh138:
	add	x9, x9, l__unnamed_cfstring_.30@PAGEOFF
LBB6_46:
	cmp	x8, #0
	csel	x20, x9, x8, eq
	mov	x0, x20
	bl	_objc_retainAutorelease
	mov	w0, #0                          ; =0x0
	str	x20, [x19]
	b	LBB6_61
LBB6_47:
	mov	w22, #0                         ; =0x0
	mov	w21, #0                         ; =0x0
	b	LBB6_16
LBB6_48:
Ltmp121:
	b	LBB6_51
LBB6_49:
Ltmp110:
	b	LBB6_51
LBB6_50:
Ltmp83:
LBB6_51:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB6_63
; %bb.52:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Ltmp122:
Lloh139:
	adrp	x0, _gLock@PAGE
Lloh140:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp123:
; %bb.53:
Lloh141:
	adrp	x8, _gState@PAGE+2376
Lloh142:
	add	x8, x8, _gState@PAGEOFF+2376
	strb	wzr, [x8, #4]
	str	wzr, [x8]
Ltmp124:
Lloh143:
	adrp	x0, _gLock@PAGE
Lloh144:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp125:
; %bb.54:
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh145:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh146:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp126:
	str	x20, [sp]
Lloh147:
	adrp	x2, l__unnamed_cfstring_.51@PAGE
Lloh148:
	add	x2, x2, l__unnamed_cfstring_.51@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp127:
; %bb.55:
Ltmp128:
	mov	x22, x0
	bl	_tg_enter_failsafe
Ltmp129:
; %bb.56:
	mov	x0, x22
	bl	_objc_release
	cbz	x19, LBB6_59
; %bb.57:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp130:
	str	x20, [sp]
Lloh149:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh150:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp131:
; %bb.58:
	bl	_objc_autorelease
	str	x0, [x19]
LBB6_59:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
LBB6_60:
	mov	w0, #0                          ; =0x0
LBB6_61:
	ldp	x29, x30, [sp, #208]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #192]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #176]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #160]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #144]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #128]            ; 16-byte Folded Reload
	add	sp, sp, #224
	retab
LBB6_62:
Ltmp132:
	mov	x20, x0
	bl	_objc_end_catch
LBB6_63:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh57, Lloh58, Lloh59
	.loh AdrpLdrGotLdr	Lloh54, Lloh55, Lloh56
	.loh AdrpAdd	Lloh60, Lloh61
	.loh AdrpLdrGotLdr	Lloh65, Lloh66, Lloh67
	.loh AdrpLdrGotLdr	Lloh62, Lloh63, Lloh64
	.loh AdrpAdd	Lloh70, Lloh71
	.loh AdrpAdd	Lloh68, Lloh69
	.loh AdrpAdd	Lloh72, Lloh73
	.loh AdrpAdrp	Lloh76, Lloh77
	.loh AdrpAdrp	Lloh74, Lloh75
	.loh AdrpAdd	Lloh78, Lloh79
	.loh AdrpLdr	Lloh82, Lloh83
	.loh AdrpLdr	Lloh80, Lloh81
	.loh AdrpAdd	Lloh85, Lloh86
	.loh AdrpAdrp	Lloh84, Lloh85
	.loh AdrpAdd	Lloh87, Lloh88
	.loh AdrpAdd	Lloh89, Lloh90
	.loh AdrpAdd	Lloh91, Lloh92
	.loh AdrpAdd	Lloh95, Lloh96
	.loh AdrpAdd	Lloh93, Lloh94
	.loh AdrpAdd	Lloh105, Lloh106
	.loh AdrpAdd	Lloh103, Lloh104
	.loh AdrpAdd	Lloh101, Lloh102
	.loh AdrpAdd	Lloh99, Lloh100
	.loh AdrpAdd	Lloh97, Lloh98
	.loh AdrpLdr	Lloh107, Lloh108
	.loh AdrpAdd	Lloh111, Lloh112
	.loh AdrpAdrp	Lloh109, Lloh111
	.loh AdrpLdr	Lloh109, Lloh110
	.loh AdrpAdd	Lloh113, Lloh114
	.loh AdrpAdd	Lloh115, Lloh116
	.loh AdrpAdd	Lloh117, Lloh118
	.loh AdrpAdd	Lloh119, Lloh120
	.loh AdrpAdd	Lloh123, Lloh124
	.loh AdrpAdd	Lloh121, Lloh122
	.loh AdrpAdd	Lloh127, Lloh128
	.loh AdrpLdr	Lloh125, Lloh126
	.loh AdrpAdd	Lloh129, Lloh130
	.loh AdrpAdd	Lloh133, Lloh134
	.loh AdrpAdd	Lloh131, Lloh132
	.loh AdrpAdd	Lloh135, Lloh136
	.loh AdrpAdd	Lloh137, Lloh138
	.loh AdrpAdd	Lloh139, Lloh140
	.loh AdrpAdd	Lloh143, Lloh144
	.loh AdrpAdd	Lloh141, Lloh142
	.loh AdrpAdd	Lloh147, Lloh148
	.loh AdrpLdr	Lloh145, Lloh146
	.loh AdrpAdd	Lloh149, Lloh150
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
	.uleb128 Ltmp75-Lfunc_begin6            ; >> Call Site 1 <<
	.uleb128 Ltmp78-Ltmp75                  ;   Call between Ltmp75 and Ltmp78
	.uleb128 Ltmp83-Lfunc_begin6            ;     jumps to Ltmp83
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp78-Lfunc_begin6            ; >> Call Site 2 <<
	.uleb128 Ltmp79-Ltmp78                  ;   Call between Ltmp78 and Ltmp79
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp79-Lfunc_begin6            ; >> Call Site 3 <<
	.uleb128 Ltmp82-Ltmp79                  ;   Call between Ltmp79 and Ltmp82
	.uleb128 Ltmp83-Lfunc_begin6            ;     jumps to Ltmp83
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp84-Lfunc_begin6            ; >> Call Site 4 <<
	.uleb128 Ltmp109-Ltmp84                 ;   Call between Ltmp84 and Ltmp109
	.uleb128 Ltmp110-Lfunc_begin6           ;     jumps to Ltmp110
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp111-Lfunc_begin6           ; >> Call Site 5 <<
	.uleb128 Ltmp120-Ltmp111                ;   Call between Ltmp111 and Ltmp120
	.uleb128 Ltmp121-Lfunc_begin6           ;     jumps to Ltmp121
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp120-Lfunc_begin6           ; >> Call Site 6 <<
	.uleb128 Ltmp90-Ltmp120                 ;   Call between Ltmp120 and Ltmp90
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp90-Lfunc_begin6            ; >> Call Site 7 <<
	.uleb128 Ltmp101-Ltmp90                 ;   Call between Ltmp90 and Ltmp101
	.uleb128 Ltmp110-Lfunc_begin6           ;     jumps to Ltmp110
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp101-Lfunc_begin6           ; >> Call Site 8 <<
	.uleb128 Ltmp122-Ltmp101                ;   Call between Ltmp101 and Ltmp122
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp122-Lfunc_begin6           ; >> Call Site 9 <<
	.uleb128 Ltmp129-Ltmp122                ;   Call between Ltmp122 and Ltmp129
	.uleb128 Ltmp132-Lfunc_begin6           ;     jumps to Ltmp132
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp129-Lfunc_begin6           ; >> Call Site 10 <<
	.uleb128 Ltmp130-Ltmp129                ;   Call between Ltmp129 and Ltmp130
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp130-Lfunc_begin6           ; >> Call Site 11 <<
	.uleb128 Ltmp131-Ltmp130                ;   Call between Ltmp130 and Ltmp131
	.uleb128 Ltmp132-Lfunc_begin6           ;     jumps to Ltmp132
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp131-Lfunc_begin6           ; >> Call Site 12 <<
	.uleb128 Lfunc_end6-Ltmp131             ;   Call between Ltmp131 and Lfunc_end6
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
Ltmp2203:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2203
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
Lloh151:
	adrp	x9, _g_inj_sbpid@GOTPAGE
Lloh152:
	ldr	x9, [x9, _g_inj_sbpid@GOTPAGEOFF]
Lloh153:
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
Lloh154:
	adrp	x0, l__unnamed_cfstring_.569@PAGE
Lloh155:
	add	x0, x0, l__unnamed_cfstring_.569@PAGEOFF
	bl	_rl_log
	bl	_tg_forget_window
Lloh156:
	adrp	x8, _gOrientNotifStarted@PAGE
	strb	wzr, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh157:
	adrp	x8, _gHaveRotation@PAGE
	strb	wzr, [x8, _gHaveRotation@PAGEOFF]
Lloh158:
	adrp	x8, _gLastOrientPoll@PAGE
	str	xzr, [x8, _gLastOrientPoll@PAGEOFF]
Lloh159:
	adrp	x8, _gDetectedRotation@PAGE
	str	wzr, [x8, _gDetectedRotation@PAGEOFF]
Lloh160:
	adrp	x8, _gRotationSource@PAGE
	ldr	x0, [x8, _gRotationSource@PAGEOFF]
Lloh161:
	adrp	x9, l__unnamed_cfstring_.9@PAGE
Lloh162:
	add	x9, x9, l__unnamed_cfstring_.9@PAGEOFF
	str	x9, [x8, _gRotationSource@PAGEOFF]
	bl	_objc_release
Lloh163:
	adrp	x0, _gLock@PAGE
Lloh164:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
	adrp	x8, _gState@PAGE+2380
	ldrb	w8, [x8, _gState@PAGEOFF+2380]
	cmp	w8, #1
	b.ne	LBB7_3
; %bb.2:
Lloh165:
	adrp	x8, _gState@PAGE+2380
Lloh166:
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
Lloh167:
	adrp	x0, _gLock@PAGE
Lloh168:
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
	.loh AdrpLdrGotLdr	Lloh151, Lloh152, Lloh153
	.loh AdrpAdd	Lloh163, Lloh164
	.loh AdrpAdd	Lloh161, Lloh162
	.loh AdrpAdrp	Lloh159, Lloh160
	.loh AdrpAdrp	Lloh158, Lloh159
	.loh AdrpAdrp	Lloh157, Lloh158
	.loh AdrpAdrp	Lloh156, Lloh157
	.loh AdrpAdd	Lloh154, Lloh155
	.loh AdrpAdd	Lloh165, Lloh166
	.loh AdrpAdd	Lloh167, Lloh168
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
Lloh169:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh170:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh171:
	ldr	x8, [x8]
	stur	x8, [x29, #-168]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB8_216
; %bb.1:
Lloh172:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh173:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh174:
	ldr	w8, [x8]
Lloh175:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh176:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh177:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB8_6
; %bb.2:
Ltmp429:
Lloh178:
	adrp	x0, _gLock@PAGE
Lloh179:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp430:
; %bb.3:
Lloh180:
	adrp	x8, _gState@PAGE+2376
Lloh181:
	add	x8, x8, _gState@PAGEOFF+2376
	str	wzr, [x8]
	strb	wzr, [x8, #4]
Ltmp431:
Lloh182:
	adrp	x0, _gLock@PAGE
Lloh183:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp432:
; %bb.4:
Ltmp433:
	bl	_tg_forget_window
Ltmp434:
; %bb.5:
	adrp	x8, _gAppliedSBpid@PAGE
	str	xzr, [x8, _gAppliedSBpid@PAGEOFF]
	b	LBB8_216
LBB8_6:
Ltmp133:
	mov	x20, x0
	bl	_tg_check_failures
Ltmp134:
; %bb.7:
Ltmp135:
	bl	_tg_drop_stale_window_if_needed
Ltmp136:
; %bb.8:
	adrp	x8, _gScriptOwned@PAGE
	ldrb	w8, [x8, _gScriptOwned@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB8_11
; %bb.9:
Ltmp425:
	bl	_tg_refresh_geometry
Ltmp426:
; %bb.10:
Ltmp427:
	bl	_tg_apply_effective_state
Ltmp428:
	b	LBB8_216
LBB8_11:
Ltmp137:
Lloh184:
	adrp	x0, l__unnamed_cfstring_.177@PAGE
Lloh185:
	add	x0, x0, l__unnamed_cfstring_.177@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_tg_pref_bool
	str	w0, [sp, #200]                  ; 4-byte Folded Spill
Ltmp138:
; %bb.12:
Ltmp140:
Lloh186:
	adrp	x0, l__unnamed_cfstring_.180@PAGE
Lloh187:
	add	x0, x0, l__unnamed_cfstring_.180@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_tg_pref_bool
Ltmp141:
; %bb.13:
Ltmp143:
	mov	x21, x0
Lloh188:
	adrp	x0, l__unnamed_cfstring_.183@PAGE
Lloh189:
	add	x0, x0, l__unnamed_cfstring_.183@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_tg_pref_bool
Ltmp144:
; %bb.14:
Ltmp146:
	str	w0, [sp, #196]                  ; 4-byte Folded Spill
Lloh190:
	adrp	x0, l__unnamed_cfstring_.195@PAGE
Lloh191:
	add	x0, x0, l__unnamed_cfstring_.195@PAGEOFF
Lloh192:
	adrp	x8, lCPI8_0@PAGE
Lloh193:
	ldr	d0, [x8, lCPI8_0@PAGEOFF]
	bl	_tg_pref_double
Ltmp147:
; %bb.15:
	frinta	d0, d0
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
Lloh194:
	adrp	x9, lCPI8_1@PAGE
Lloh195:
	ldr	d1, [x9, lCPI8_1@PAGEOFF]
	fcmp	d0, d1
	fcsel	d1, d1, d0, gt
	mov	x19, #9218868437227405311       ; =0x7fefffffffffffff
	cmp	x8, x19
	fmov	d2, #5.00000000
	fccmp	d0, d2, #8, le
	fcsel	d14, d2, d1, mi
Ltmp149:
Lloh196:
	adrp	x0, l__unnamed_cfstring_.199@PAGE
Lloh197:
	add	x0, x0, l__unnamed_cfstring_.199@PAGEOFF
	fmov	d0, #24.00000000
	bl	_tg_pref_double
Ltmp150:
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
Ltmp152:
Lloh198:
	adrp	x0, l__unnamed_cfstring_.204@PAGE
Lloh199:
	add	x0, x0, l__unnamed_cfstring_.204@PAGEOFF
	fmov	d0, #3.00000000
	bl	_tg_pref_double
Ltmp153:
; %bb.17:
	str	w21, [sp, #180]                 ; 4-byte Folded Spill
	frinta	d0, d0
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
Lloh200:
	adrp	x9, lCPI8_2@PAGE
Lloh201:
	ldr	d1, [x9, lCPI8_2@PAGEOFF]
	fcmp	d0, d1
	fcsel	d1, d1, d0, gt
	cmp	x8, x19
	fccmp	d0, d8, #8, le
	fcsel	d15, d8, d1, mi
Ltmp155:
Lloh202:
	adrp	x0, l__unnamed_cfstring_.209@PAGE
Lloh203:
	add	x0, x0, l__unnamed_cfstring_.209@PAGEOFF
	fmov	d0, #24.00000000
	bl	_tg_pref_double
Ltmp156:
; %bb.18:
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
Lloh204:
	adrp	x9, lCPI8_3@PAGE
Lloh205:
	ldr	d1, [x9, lCPI8_3@PAGEOFF]
	fcmp	d0, d1
	fcsel	d1, d1, d0, gt
	cmp	x8, x19
	fmov	d2, #2.00000000
	fccmp	d0, d2, #8, le
	fcsel	d13, d2, d1, mi
Ltmp157:
	bl	_tg_refresh_geometry
Ltmp158:
; %bb.19:
Ltmp160:
Lloh206:
	adrp	x0, _gLock@PAGE
Lloh207:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp161:
; %bb.20:
Lloh208:
	adrp	x8, _gState@PAGE+2424
Lloh209:
	add	x8, x8, _gState@PAGEOFF+2424
	ldr	w21, [x8]
	ldp	d8, d9, [x8, #16]
Ltmp162:
Lloh210:
	adrp	x0, _gLock@PAGE
Lloh211:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp163:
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
Ltmp165:
Lloh212:
	adrp	x0, l__unnamed_cfstring_.69@PAGE
Lloh213:
	add	x0, x0, l__unnamed_cfstring_.69@PAGEOFF
Lloh214:
	adrp	x1, l__unnamed_cfstring_.574@PAGE
Lloh215:
	add	x1, x1, l__unnamed_cfstring_.574@PAGEOFF
	bl	_tg_pref_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp166:
; %bb.23:
	mov	x23, x0
	bl	_objc_retain
Lloh216:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh217:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp167:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp168:
; %bb.24:
Ltmp169:
	mov	x0, x23
	bl	_objc_opt_isKindOfClass
Ltmp170:
; %bb.25:
	tbz	w0, #0, LBB8_74
; %bb.26:
Lloh218:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.516@PAGE
Lloh219:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.516@PAGEOFF]
Ltmp171:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp172:
; %bb.27:
	cbz	x0, LBB8_74
; %bb.28:
Lloh220:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.579@PAGE
Lloh221:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.579@PAGEOFF]
Ltmp173:
	mov	x0, x23
	mov	w2, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
Ltmp174:
; %bb.29:
	ldr	x2, [sp, #216]                  ; 8-byte Folded Reload
	cbz	x2, LBB8_75
; %bb.30:
Lloh222:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGE
Lloh223:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGEOFF]
Lloh224:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.582@PAGE
Lloh225:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.582@PAGEOFF]
Ltmp175:
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]                  ; 8-byte Folded Spill
Ltmp176:
LBB8_31:
Lloh226:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.444@PAGE
Lloh227:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.444@PAGEOFF]
Ltmp178:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp179:
; %bb.32:
Ltmp180:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp181:
; %bb.33:
	tbz	w0, #0, LBB8_76
; %bb.34:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #256]
	ldr	x19, [sp, #224]                 ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
Lloh228:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.446@PAGE
Lloh229:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.446@PAGEOFF]
Ltmp182:
	add	x2, sp, #256
	add	x3, sp, #2632
	mov	x0, x19
	str	x1, [sp, #168]                  ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp183:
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.441@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.448@PAGE
	movi.2d	v0, #0000000000000000
	fcsel	d8, d8, d0, ne
	fcsel	d9, d9, d0, ne
LBB8_37:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB8_38 Depth 2
	mov	x25, #0                         ; =0x0
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.441@PAGEOFF]
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.448@PAGEOFF]
	str	x8, [sp, #208]                  ; 8-byte Folded Spill
LBB8_38:                                ;   Parent Loop BB8_37 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	LBB8_40
; %bb.39:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp184:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp185:
LBB8_40:                                ;   in Loop: Header=BB8_38 Depth=2
	ldr	w8, [sp, #204]                  ; 4-byte Folded Reload
	cmp	w8, #63
	b.gt	LBB8_78
; %bb.41:                               ;   in Loop: Header=BB8_38 Depth=2
	ldr	x8, [sp, #264]
	add	x8, x8, x25, lsl #3
	ldr	x22, [x8]
Lloh230:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh231:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Ltmp186:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp187:
; %bb.42:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp188:
	mov	x0, x22
	bl	_objc_opt_isKindOfClass
Ltmp189:
; %bb.43:                               ;   in Loop: Header=BB8_38 Depth=2
	tbz	w0, #0, LBB8_70
; %bb.44:                               ;   in Loop: Header=BB8_38 Depth=2
	mov	x0, x22
	bl	_objc_retain
Ltmp190:
	mov	x0, x22
	mov	x1, x28
Lloh232:
	adrp	x2, l__unnamed_cfstring_.332@PAGE
Lloh233:
	add	x2, x2, l__unnamed_cfstring_.332@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp191:
; %bb.45:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp192:
	mov	x26, x0
	mov	x0, x22
	mov	x1, x28
Lloh234:
	adrp	x2, l__unnamed_cfstring_.335@PAGE
Lloh235:
	add	x2, x2, l__unnamed_cfstring_.335@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp193:
; %bb.46:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp194:
	mov	x27, x0
	mov	x0, x22
	mov	x1, x28
Lloh236:
	adrp	x2, l__unnamed_cfstring_.338@PAGE
Lloh237:
	add	x2, x2, l__unnamed_cfstring_.338@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp195:
; %bb.47:                               ;   in Loop: Header=BB8_38 Depth=2
	mov	x24, x0
Lloh238:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh239:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp196:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp197:
; %bb.48:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp198:
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
Ltmp199:
; %bb.49:                               ;   in Loop: Header=BB8_38 Depth=2
	tbz	w0, #0, LBB8_66
; %bb.50:                               ;   in Loop: Header=BB8_38 Depth=2
Lloh240:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh241:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp200:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp201:
; %bb.51:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp202:
	mov	x0, x27
	bl	_objc_opt_isKindOfClass
Ltmp203:
; %bb.52:                               ;   in Loop: Header=BB8_38 Depth=2
	tbz	w0, #0, LBB8_66
; %bb.53:                               ;   in Loop: Header=BB8_38 Depth=2
Lloh242:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh243:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp204:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp205:
; %bb.54:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp206:
	mov	x0, x24
	bl	_objc_opt_isKindOfClass
Ltmp207:
; %bb.55:                               ;   in Loop: Header=BB8_38 Depth=2
	tbnz	w0, #0, LBB8_58
; %bb.56:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp208:
	mov	x0, x24
	bl	_objc_release
Ltmp209:
; %bb.57:                               ;   in Loop: Header=BB8_38 Depth=2
Lloh244:
	adrp	x24, l__unnamed_nsconstantdoublenumber_@PAGE
Lloh245:
	add	x24, x24, l__unnamed_nsconstantdoublenumber_@PAGEOFF
LBB8_58:                                ;   in Loop: Header=BB8_38 Depth=2
Ltmp210:
	mov	x0, x26
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp211:
; %bb.59:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp212:
	mov.16b	v10, v0
	mov	x0, x27
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp213:
; %bb.60:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp214:
	mov.16b	v11, v0
	mov	x0, x24
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp215:
; %bb.61:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp216:
	mov.16b	v12, v0
	mov.16b	v0, v10
	mov.16b	v1, v11
	bl	_tg_point_valid
Ltmp217:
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
Ltmp218:
	add	x0, sp, #232
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_validate_circle
Ltmp219:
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
Ltmp221:
	mov	x0, x24
	bl	_objc_release
Ltmp222:
; %bb.67:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp223:
	mov	x0, x27
	bl	_objc_release
Ltmp224:
; %bb.68:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp225:
	mov	x0, x26
	bl	_objc_release
Ltmp226:
; %bb.69:                               ;   in Loop: Header=BB8_38 Depth=2
Ltmp227:
	mov	x0, x22
	bl	_objc_release
Ltmp228:
LBB8_70:                                ;   in Loop: Header=BB8_38 Depth=2
	add	x25, x25, #1
	cmp	x19, x25
	b.ne	LBB8_38
; %bb.71:                               ;   in Loop: Header=BB8_37 Depth=1
Ltmp229:
	add	x2, sp, #256
	add	x3, sp, #2632
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp230:
; %bb.72:                               ;   in Loop: Header=BB8_37 Depth=1
	mov	x19, x0
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.441@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.448@PAGE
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
Ltmp232:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp233:
LBB8_79:
Ltmp234:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp235:
LBB8_80:
Ltmp236:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp237:
LBB8_81:
Ltmp238:
	mov	x0, x23
	bl	_objc_release
Ltmp239:
; %bb.82:
Ltmp240:
	mov	x0, x23
	bl	_objc_release
Ltmp241:
; %bb.83:
Ltmp242:
Lloh246:
	adrp	x0, l__unnamed_cfstring_.72@PAGE
Lloh247:
	add	x0, x0, l__unnamed_cfstring_.72@PAGEOFF
Lloh248:
	adrp	x1, l__unnamed_cfstring_.405@PAGE
Lloh249:
	add	x1, x1, l__unnamed_cfstring_.405@PAGEOFF
	bl	_tg_pref_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]                  ; 8-byte Folded Spill
Ltmp243:
; %bb.84:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_retain
Lloh250:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh251:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp244:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp245:
; %bb.85:
Ltmp246:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp247:
; %bb.86:
	movi.2d	v8, #0000000000000000
	tbz	w0, #0, LBB8_100
; %bb.87:
Lloh252:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.516@PAGE
Lloh253:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.516@PAGEOFF]
Ltmp248:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp249:
; %bb.88:
	cbz	x0, LBB8_100
; %bb.89:
Lloh254:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.579@PAGE
Lloh255:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.579@PAGEOFF]
Ltmp250:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	mov	w2, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]                  ; 8-byte Folded Spill
Ltmp251:
; %bb.90:
	ldr	x2, [sp, #136]                  ; 8-byte Folded Reload
	cbz	x2, LBB8_101
; %bb.91:
Lloh256:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGE
Lloh257:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGEOFF]
Lloh258:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.582@PAGE
Lloh259:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.582@PAGEOFF]
Ltmp252:
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
Ltmp253:
LBB8_92:
Lloh260:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh261:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Ltmp255:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp256:
; %bb.93:
Ltmp257:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp258:
; %bb.94:
	tbz	w0, #0, LBB8_102
; %bb.95:
	ldr	x19, [sp, #144]                 ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
Lloh262:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.441@PAGE
Lloh263:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.441@PAGEOFF]
Ltmp259:
Lloh264:
	adrp	x2, l__unnamed_cfstring_.103@PAGE
Lloh265:
	add	x2, x2, l__unnamed_cfstring_.103@PAGEOFF
	mov	x0, x19
	str	x1, [sp, #216]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp260:
; %bb.96:
	mov	x19, x0
Lloh266:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.444@PAGE
Lloh267:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.444@PAGEOFF]
Ltmp261:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp262:
; %bb.97:
Ltmp263:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp264:
; %bb.98:
	tbz	w0, #0, LBB8_103
; %bb.99:
Ltmp265:
Lloh268:
	adrp	x2, l__unnamed_cfstring_.103@PAGE
Lloh269:
	add	x2, x2, l__unnamed_cfstring_.103@PAGEOFF
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]                  ; 8-byte Folded Spill
Ltmp266:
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
Ltmp267:
	mov	x0, x19
	bl	_objc_release
Ltmp268:
; %bb.105:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #256]
	ldr	x19, [sp, #152]                 ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
Lloh270:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.446@PAGE
Lloh271:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.446@PAGEOFF]
Ltmp269:
	add	x2, sp, #256
	add	x3, sp, #2632
	mov	x0, x19
	str	x1, [sp, #8]                    ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp270:
; %bb.106:
	cbz	x0, LBB8_170
; %bb.107:
	str	xzr, [sp, #208]                 ; 8-byte Folded Spill
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	stp	x0, x8, [sp, #160]              ; 16-byte Folded Spill
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.443@PAGE
	movi.2d	v0, #0xffffffffffffffff
	fneg.2d	v1, v0
	mov	x8, #9218868437227405312        ; =0x7ff0000000000000
	dup.2d	v0, x8
	stp	q0, q1, [sp, #32]               ; 32-byte Folded Spill
Lloh272:
	adrp	x8, lCPI8_4@PAGE
Lloh273:
	ldr	q0, [x8, lCPI8_4@PAGEOFF]
	str	q0, [sp, #16]                   ; 16-byte Folded Spill
LBB8_108:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB8_109 Depth 2
	mov	x26, #0                         ; =0x0
Lloh274:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.448@PAGE
Lloh275:
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.448@PAGEOFF]
Lloh276:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.586@PAGE
Lloh277:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.586@PAGEOFF]
	str	x8, [sp, #72]                   ; 8-byte Folded Spill
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.443@PAGEOFF]
	stp	x8, x10, [sp, #120]             ; 16-byte Folded Spill
LBB8_109:                               ;   Parent Loop BB8_108 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	ldr	x9, [sp, #168]                  ; 8-byte Folded Reload
	cmp	x8, x9
	b.eq	LBB8_111
; %bb.110:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp271:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp272:
LBB8_111:                               ;   in Loop: Header=BB8_109 Depth=2
	ldr	x8, [sp, #208]                  ; 8-byte Folded Reload
	cmp	w8, #15
	b.gt	LBB8_171
; %bb.112:                              ;   in Loop: Header=BB8_109 Depth=2
	ldr	x8, [sp, #264]
	add	x8, x8, x26, lsl #3
	ldr	x25, [x8]
Lloh278:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh279:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Ltmp273:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp274:
; %bb.113:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp275:
	mov	x0, x25
	bl	_objc_opt_isKindOfClass
Ltmp276:
; %bb.114:                              ;   in Loop: Header=BB8_109 Depth=2
	tbz	w0, #0, LBB8_167
; %bb.115:                              ;   in Loop: Header=BB8_109 Depth=2
	mov	x0, x25
	bl	_objc_retain
Ltmp277:
	mov	x0, x25
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
Lloh280:
	adrp	x2, l__unnamed_cfstring_.332@PAGE
Lloh281:
	add	x2, x2, l__unnamed_cfstring_.332@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp278:
; %bb.116:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp279:
	mov	x24, x0
	mov	x0, x25
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
Lloh282:
	adrp	x2, l__unnamed_cfstring_.335@PAGE
Lloh283:
	add	x2, x2, l__unnamed_cfstring_.335@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp280:
; %bb.117:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp281:
	mov	x27, x0
	mov	x0, x25
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
Lloh284:
	adrp	x2, l__unnamed_cfstring_.338@PAGE
Lloh285:
	add	x2, x2, l__unnamed_cfstring_.338@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp282:
; %bb.118:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp283:
	mov	x21, x0
	mov	x0, x25
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
Lloh286:
	adrp	x2, l__unnamed_cfstring_.346@PAGE
Lloh287:
	add	x2, x2, l__unnamed_cfstring_.346@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp284:
; %bb.119:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp285:
	mov	x22, x0
	mov	x0, x25
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
Lloh288:
	adrp	x2, l__unnamed_cfstring_.349@PAGE
Lloh289:
	add	x2, x2, l__unnamed_cfstring_.349@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp286:
; %bb.120:                              ;   in Loop: Header=BB8_109 Depth=2
	mov	x19, x0
Lloh290:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh291:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp287:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp288:
; %bb.121:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp289:
	mov	x0, x24
	bl	_objc_opt_isKindOfClass
Ltmp290:
; %bb.122:                              ;   in Loop: Header=BB8_109 Depth=2
	tbz	w0, #0, LBB8_161
; %bb.123:                              ;   in Loop: Header=BB8_109 Depth=2
Lloh292:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh293:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp291:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp292:
; %bb.124:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp293:
	mov	x0, x27
	bl	_objc_opt_isKindOfClass
Ltmp294:
; %bb.125:                              ;   in Loop: Header=BB8_109 Depth=2
	tbz	w0, #0, LBB8_161
; %bb.126:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp295:
	mov	x0, x24
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp296:
; %bb.127:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp297:
	mov.16b	v8, v0
	mov	x0, x27
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp298:
; %bb.128:                              ;   in Loop: Header=BB8_109 Depth=2
	mov.16b	v9, v0
Lloh294:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh295:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp299:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp300:
; %bb.129:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp301:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp302:
; %bb.130:                              ;   in Loop: Header=BB8_109 Depth=2
	fmov	d0, #24.00000000
	str	q0, [sp, #96]                   ; 16-byte Folded Spill
	tbz	w0, #0, LBB8_132
; %bb.131:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp303:
	mov	x0, x21
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
                                        ; kill: def $d0 killed $d0 def $q0
	str	q0, [sp, #96]                   ; 16-byte Folded Spill
Ltmp304:
LBB8_132:                               ;   in Loop: Header=BB8_109 Depth=2
Lloh296:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh297:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp305:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp306:
; %bb.133:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp307:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp308:
; %bb.134:                              ;   in Loop: Header=BB8_109 Depth=2
	movi.2d	v0, #0000000000000000
	str	q0, [sp, #80]                   ; 16-byte Folded Spill
	tbz	w0, #0, LBB8_136
; %bb.135:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp309:
	mov	x0, x19
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
                                        ; kill: def $d0 killed $d0 def $q0
	str	q0, [sp, #80]                   ; 16-byte Folded Spill
Ltmp310:
LBB8_136:                               ;   in Loop: Header=BB8_109 Depth=2
Lloh298:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh299:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp311:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp312:
; %bb.137:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp313:
	mov	x0, x22
	bl	_objc_opt_isKindOfClass
Ltmp314:
; %bb.138:                              ;   in Loop: Header=BB8_109 Depth=2
	tbz	w0, #0, LBB8_141
; %bb.139:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp315:
	mov	x0, x22
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp316:
; %bb.140:                              ;   in Loop: Header=BB8_109 Depth=2
	mov	x28, x0
	b	LBB8_142
LBB8_141:                               ;   in Loop: Header=BB8_109 Depth=2
	mov	w28, #0                         ; =0x0
LBB8_142:                               ;   in Loop: Header=BB8_109 Depth=2
Ltmp317:
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_point_valid
Ltmp318:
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
Ltmp319:
	mov	x0, x25
Lloh300:
	adrp	x2, l__unnamed_cfstring_.106@PAGE
Lloh301:
	add	x2, x2, l__unnamed_cfstring_.106@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp320:
; %bb.145:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp321:
	mov	x28, x0
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_opt_respondsToSelector
Ltmp322:
; %bb.146:                              ;   in Loop: Header=BB8_109 Depth=2
	ldr	x8, [sp, #208]                  ; 8-byte Folded Reload
	sxtw	x9, w8
	str	x9, [sp, #96]                   ; 8-byte Folded Spill
	tbz	w0, #0, LBB8_150
; %bb.147:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp323:
	mov	x0, x25
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
Lloh302:
	adrp	x2, l__unnamed_cfstring_.106@PAGE
Lloh303:
	add	x2, x2, l__unnamed_cfstring_.106@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp324:
; %bb.148:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp325:
	mov	x23, x0
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp326:
; %bb.149:                              ;   in Loop: Header=BB8_109 Depth=2
	add	x8, sp, #384
	ldr	x9, [sp, #96]                   ; 8-byte Folded Reload
	add	x8, x8, x9, lsl #2
	str	w0, [x8]
Ltmp327:
	mov	x0, x23
	bl	_objc_release
Ltmp328:
	b	LBB8_151
LBB8_150:                               ;   in Loop: Header=BB8_109 Depth=2
	add	x8, sp, #384
	add	x8, x8, x9, lsl #2
	str	wzr, [x8]
LBB8_151:                               ;   in Loop: Header=BB8_109 Depth=2
Ltmp329:
	mov	x0, x28
	bl	_objc_release
Ltmp330:
; %bb.152:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp331:
	mov	x0, x25
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
Lloh304:
	adrp	x2, l__unnamed_cfstring_.352@PAGE
Lloh305:
	add	x2, x2, l__unnamed_cfstring_.352@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp332:
; %bb.153:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp333:
	mov	x28, x0
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_opt_respondsToSelector
Ltmp334:
; %bb.154:                              ;   in Loop: Header=BB8_109 Depth=2
	tbz	w0, #0, LBB8_158
; %bb.155:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp335:
	mov	x0, x25
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
Lloh306:
	adrp	x2, l__unnamed_cfstring_.352@PAGE
Lloh307:
	add	x2, x2, l__unnamed_cfstring_.352@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp336:
; %bb.156:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp337:
	mov	x23, x0
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp338:
; %bb.157:                              ;   in Loop: Header=BB8_109 Depth=2
	add	x8, sp, #320
	ldr	x9, [sp, #96]                   ; 8-byte Folded Reload
	add	x8, x8, x9, lsl #2
	str	w0, [x8]
Ltmp340:
	mov	x0, x23
	bl	_objc_release
Ltmp341:
	b	LBB8_159
LBB8_158:                               ;   in Loop: Header=BB8_109 Depth=2
	add	x8, sp, #320
	ldr	x9, [sp, #96]                   ; 8-byte Folded Reload
	add	x8, x8, x9, lsl #2
	str	wzr, [x8]
LBB8_159:                               ;   in Loop: Header=BB8_109 Depth=2
Ltmp342:
	mov	x0, x28
	bl	_objc_release
Ltmp343:
; %bb.160:                              ;   in Loop: Header=BB8_109 Depth=2
	ldr	x8, [sp, #208]                  ; 8-byte Folded Reload
	add	w8, w8, #1
	str	x8, [sp, #208]                  ; 8-byte Folded Spill
LBB8_161:                               ;   in Loop: Header=BB8_109 Depth=2
Ltmp344:
	mov	x0, x19
	bl	_objc_release
Ltmp345:
; %bb.162:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp346:
	mov	x0, x22
	bl	_objc_release
Ltmp347:
; %bb.163:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp348:
	mov	x0, x21
	bl	_objc_release
Ltmp349:
; %bb.164:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp350:
	mov	x0, x27
	bl	_objc_release
Ltmp351:
; %bb.165:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp352:
	mov	x0, x24
	bl	_objc_release
Ltmp353:
; %bb.166:                              ;   in Loop: Header=BB8_109 Depth=2
Ltmp354:
	mov	x0, x25
	bl	_objc_release
Ltmp355:
LBB8_167:                               ;   in Loop: Header=BB8_109 Depth=2
	add	x26, x26, #1
	ldr	x8, [sp, #160]                  ; 8-byte Folded Reload
	cmp	x8, x26
	b.ne	LBB8_109
; %bb.168:                              ;   in Loop: Header=BB8_108 Depth=1
Ltmp356:
	add	x2, sp, #256
	add	x3, sp, #2632
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp357:
; %bb.169:                              ;   in Loop: Header=BB8_108 Depth=1
	str	x0, [sp, #160]                  ; 8-byte Folded Spill
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.443@PAGE
	cbnz	x0, LBB8_108
	b	LBB8_171
LBB8_170:
	str	xzr, [sp, #208]                 ; 8-byte Folded Spill
LBB8_171:
Ltmp359:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp360:
; %bb.172:
Ltmp361:
Lloh308:
	adrp	x2, l__unnamed_cfstring_.288@PAGE
Lloh309:
	add	x2, x2, l__unnamed_cfstring_.288@PAGEOFF
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp362:
; %bb.173:
	mov	x19, x0
Lloh310:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh311:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp363:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp364:
; %bb.174:
Ltmp365:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp366:
; %bb.175:
	movi.2d	v8, #0000000000000000
	tbz	w0, #0, LBB8_179
; %bb.176:
Ltmp367:
Lloh312:
	adrp	x2, l__unnamed_cfstring_.288@PAGE
Lloh313:
	add	x2, x2, l__unnamed_cfstring_.288@PAGEOFF
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp368:
; %bb.177:
	mov	x21, x0
Lloh314:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.448@PAGE
Lloh315:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.448@PAGEOFF]
Ltmp369:
	bl	_objc_msgSend
Ltmp370:
; %bb.178:
Ltmp371:
	mov.16b	v8, v0
	mov	x0, x21
	bl	_objc_release
Ltmp372:
LBB8_179:
Ltmp373:
	mov	x0, x19
	bl	_objc_release
Ltmp374:
; %bb.180:
Ltmp375:
Lloh316:
	adrp	x2, l__unnamed_cfstring_.95@PAGE
Lloh317:
	add	x2, x2, l__unnamed_cfstring_.95@PAGEOFF
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp376:
; %bb.181:
	mov	x21, x0
Lloh318:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh319:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp377:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp378:
; %bb.182:
Ltmp379:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp380:
; %bb.183:
	tbz	w0, #0, LBB8_187
; %bb.184:
Ltmp381:
Lloh320:
	adrp	x2, l__unnamed_cfstring_.95@PAGE
Lloh321:
	add	x2, x2, l__unnamed_cfstring_.95@PAGEOFF
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp382:
; %bb.185:
	mov	x22, x0
Lloh322:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.586@PAGE
Lloh323:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.586@PAGEOFF]
Ltmp383:
	bl	_objc_msgSend
Ltmp384:
; %bb.186:
Ltmp385:
	mov	x19, x0
	mov	x0, x22
	bl	_objc_release
Ltmp386:
	b	LBB8_188
LBB8_187:
	mov	w19, #0                         ; =0x0
LBB8_188:
Ltmp387:
	mov	x0, x21
	bl	_objc_release
Ltmp388:
; %bb.189:
Ltmp389:
Lloh324:
	adrp	x2, l__unnamed_cfstring_.106@PAGE
Lloh325:
	add	x2, x2, l__unnamed_cfstring_.106@PAGEOFF
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp390:
; %bb.190:
	mov	x22, x0
Lloh326:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh327:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp391:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp392:
; %bb.191:
Ltmp393:
	mov	x0, x22
	bl	_objc_opt_isKindOfClass
Ltmp394:
; %bb.192:
	tbz	w0, #0, LBB8_196
; %bb.193:
Ltmp395:
Lloh328:
	adrp	x2, l__unnamed_cfstring_.106@PAGE
Lloh329:
	add	x2, x2, l__unnamed_cfstring_.106@PAGEOFF
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp396:
; %bb.194:
	mov	x23, x0
Lloh330:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.586@PAGE
Lloh331:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.586@PAGEOFF]
Ltmp397:
	bl	_objc_msgSend
Ltmp398:
; %bb.195:
Ltmp399:
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
Ltmp400:
	b	LBB8_197
LBB8_196:
	mov	w21, #0                         ; =0x0
LBB8_197:
Ltmp401:
	mov	x0, x22
	bl	_objc_release
Ltmp402:
; %bb.198:
Ltmp403:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp404:
; %bb.199:
Ltmp405:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp406:
LBB8_200:
Ltmp407:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp408:
LBB8_201:
Ltmp409:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp410:
LBB8_202:
Ltmp411:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp412:
; %bb.203:
Ltmp413:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp414:
LBB8_204:
Ltmp415:
Lloh332:
	adrp	x0, _gLock@PAGE
Lloh333:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp416:
; %bb.205:
Lloh334:
	adrp	x8, _gState@PAGE
Lloh335:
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
Lloh336:
	adrp	x20, _gState@PAGE+40
Lloh337:
	add	x20, x20, _gState@PAGEOFF+40
	add	x1, sp, #1096
	mov	x0, x20
	mov	w3, #2544                       ; =0x9f0
	bl	___memcpy_chk
	str	w22, [x20, #1536]
	ldr	x23, [sp, #208]                 ; 8-byte Folded Reload
	mov	x8, x23
	sbfiz	x22, x8, #2, #32
	add	x8, x22, w23, sxtw
	lsl	x2, x8, #3
	add	x0, x20, #1544
	add	x1, sp, #456
	mov	w3, #1000                       ; =0x3e8
	bl	___memcpy_chk
	add	x0, x20, #2184
	add	x1, sp, #384
	mov	x2, x22
	mov	w3, #360                        ; =0x168
	bl	___memcpy_chk
	add	x0, x20, #2248
	add	x1, sp, #320
	mov	x2, x22
	mov	w3, #296                        ; =0x128
	bl	___memcpy_chk
	str	w23, [x20, #2312]
	str	d8, [x20, #2320]
	str	w19, [x20, #2328]
	str	w21, [x20, #2332]
LBB8_207:
	adrp	x8, _gState@PAGE+2579
	ldrb	w8, [x8, _gState@PAGEOFF+2579]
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
Lloh338:
	adrp	x8, _gState@PAGE+1576
Lloh339:
	ldr	w8, [x8, _gState@PAGEOFF+1576]
	cmp	w8, #0
	ldr	w8, [sp, #200]                  ; 4-byte Folded Reload
	csel	w19, wzr, w8, le
LBB8_212:
	adrp	x8, _gState@PAGE+2376
	str	w19, [x8, _gState@PAGEOFF+2376]
Ltmp418:
Lloh340:
	adrp	x0, _gLock@PAGE
Lloh341:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp419:
; %bb.213:
Ltmp420:
	mov	x0, x19
	bl	_tg_sync_window
Ltmp421:
; %bb.214:
Ltmp422:
	bl	_tg_schedule_rings
Ltmp423:
; %bb.215:
Lloh342:
	adrp	x8, _g_inj_sbpid@GOTPAGE
Lloh343:
	ldr	x8, [x8, _g_inj_sbpid@GOTPAGEOFF]
Lloh344:
	ldr	x8, [x8]
	adrp	x9, _gAppliedSBpid@PAGE
	str	x8, [x9, _gAppliedSBpid@PAGEOFF]
LBB8_216:
	ldur	x8, [x29, #-168]
Lloh345:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh346:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh347:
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
Ltmp358:
	b	LBB8_237
LBB8_220:
Ltmp231:
	b	LBB8_237
LBB8_221:
Ltmp254:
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
Ltmp177:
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
Ltmp154:
	b	LBB8_237
LBB8_226:
Ltmp151:
	b	LBB8_237
LBB8_227:
Ltmp148:
	b	LBB8_237
LBB8_228:
Ltmp145:
	b	LBB8_237
LBB8_229:
Ltmp142:
	b	LBB8_237
LBB8_230:
Ltmp139:
	b	LBB8_237
LBB8_231:
Ltmp164:
	b	LBB8_237
LBB8_232:
Ltmp159:
	b	LBB8_237
LBB8_233:
Ltmp424:
	b	LBB8_237
LBB8_234:
Ltmp220:
	b	LBB8_237
LBB8_235:
Ltmp417:
	b	LBB8_237
LBB8_236:
Ltmp339:
LBB8_237:
	mov	x19, x0
LBB8_238:
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
	b	LBB8_240
LBB8_239:
Ltmp435:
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
Lloh348:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh349:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh350:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh351:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp436:
	str	x19, [sp]
Lloh352:
	adrp	x2, l__unnamed_cfstring_.577@PAGE
Lloh353:
	add	x2, x2, l__unnamed_cfstring_.577@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp437:
; %bb.242:
Ltmp438:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp439:
; %bb.243:
Ltmp441:
	mov	x0, x20
	bl	_objc_release
Ltmp442:
; %bb.244:
Ltmp443:
	mov	x0, x19
	bl	_objc_release
Ltmp444:
; %bb.245:
	bl	_objc_end_catch
	b	LBB8_216
LBB8_246:
Ltmp440:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB8_248
LBB8_247:
Ltmp445:
	mov	x19, x0
LBB8_248:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh169, Lloh170, Lloh171
	.loh AdrpLdrGotLdr	Lloh175, Lloh176, Lloh177
	.loh AdrpLdrGotLdr	Lloh172, Lloh173, Lloh174
	.loh AdrpAdd	Lloh178, Lloh179
	.loh AdrpAdd	Lloh182, Lloh183
	.loh AdrpAdd	Lloh180, Lloh181
	.loh AdrpAdd	Lloh184, Lloh185
	.loh AdrpAdd	Lloh186, Lloh187
	.loh AdrpAdd	Lloh188, Lloh189
	.loh AdrpLdr	Lloh192, Lloh193
	.loh AdrpAdd	Lloh190, Lloh191
	.loh AdrpAdd	Lloh196, Lloh197
	.loh AdrpLdr	Lloh194, Lloh195
	.loh AdrpAdd	Lloh198, Lloh199
	.loh AdrpAdd	Lloh202, Lloh203
	.loh AdrpLdr	Lloh200, Lloh201
	.loh AdrpLdr	Lloh204, Lloh205
	.loh AdrpAdd	Lloh206, Lloh207
	.loh AdrpAdd	Lloh210, Lloh211
	.loh AdrpAdd	Lloh208, Lloh209
	.loh AdrpAdd	Lloh214, Lloh215
	.loh AdrpAdd	Lloh212, Lloh213
	.loh AdrpLdr	Lloh216, Lloh217
	.loh AdrpLdr	Lloh218, Lloh219
	.loh AdrpLdr	Lloh220, Lloh221
	.loh AdrpLdr	Lloh224, Lloh225
	.loh AdrpAdrp	Lloh222, Lloh224
	.loh AdrpLdr	Lloh222, Lloh223
	.loh AdrpLdr	Lloh226, Lloh227
	.loh AdrpLdr	Lloh228, Lloh229
	.loh AdrpLdr	Lloh230, Lloh231
	.loh AdrpAdd	Lloh232, Lloh233
	.loh AdrpAdd	Lloh234, Lloh235
	.loh AdrpAdd	Lloh236, Lloh237
	.loh AdrpLdr	Lloh238, Lloh239
	.loh AdrpLdr	Lloh240, Lloh241
	.loh AdrpLdr	Lloh242, Lloh243
	.loh AdrpAdd	Lloh244, Lloh245
	.loh AdrpAdd	Lloh248, Lloh249
	.loh AdrpAdd	Lloh246, Lloh247
	.loh AdrpLdr	Lloh250, Lloh251
	.loh AdrpLdr	Lloh252, Lloh253
	.loh AdrpLdr	Lloh254, Lloh255
	.loh AdrpLdr	Lloh258, Lloh259
	.loh AdrpAdrp	Lloh256, Lloh258
	.loh AdrpLdr	Lloh256, Lloh257
	.loh AdrpLdr	Lloh260, Lloh261
	.loh AdrpAdd	Lloh264, Lloh265
	.loh AdrpLdr	Lloh262, Lloh263
	.loh AdrpLdr	Lloh266, Lloh267
	.loh AdrpAdd	Lloh268, Lloh269
	.loh AdrpLdr	Lloh270, Lloh271
	.loh AdrpLdr	Lloh272, Lloh273
	.loh AdrpLdr	Lloh276, Lloh277
	.loh AdrpAdrp	Lloh274, Lloh276
	.loh AdrpLdr	Lloh274, Lloh275
	.loh AdrpLdr	Lloh278, Lloh279
	.loh AdrpAdd	Lloh280, Lloh281
	.loh AdrpAdd	Lloh282, Lloh283
	.loh AdrpAdd	Lloh284, Lloh285
	.loh AdrpAdd	Lloh286, Lloh287
	.loh AdrpAdd	Lloh288, Lloh289
	.loh AdrpLdr	Lloh290, Lloh291
	.loh AdrpLdr	Lloh292, Lloh293
	.loh AdrpLdr	Lloh294, Lloh295
	.loh AdrpLdr	Lloh296, Lloh297
	.loh AdrpLdr	Lloh298, Lloh299
	.loh AdrpAdd	Lloh300, Lloh301
	.loh AdrpAdd	Lloh302, Lloh303
	.loh AdrpAdd	Lloh304, Lloh305
	.loh AdrpAdd	Lloh306, Lloh307
	.loh AdrpAdd	Lloh308, Lloh309
	.loh AdrpLdr	Lloh310, Lloh311
	.loh AdrpAdd	Lloh312, Lloh313
	.loh AdrpLdr	Lloh314, Lloh315
	.loh AdrpAdd	Lloh316, Lloh317
	.loh AdrpLdr	Lloh318, Lloh319
	.loh AdrpAdd	Lloh320, Lloh321
	.loh AdrpLdr	Lloh322, Lloh323
	.loh AdrpAdd	Lloh324, Lloh325
	.loh AdrpLdr	Lloh326, Lloh327
	.loh AdrpAdd	Lloh328, Lloh329
	.loh AdrpLdr	Lloh330, Lloh331
	.loh AdrpAdd	Lloh332, Lloh333
	.loh AdrpAdd	Lloh334, Lloh335
	.loh AdrpAdd	Lloh336, Lloh337
	.loh AdrpLdr	Lloh338, Lloh339
	.loh AdrpAdd	Lloh340, Lloh341
	.loh AdrpLdrGotLdr	Lloh342, Lloh343, Lloh344
	.loh AdrpLdrGotLdr	Lloh345, Lloh346, Lloh347
	.loh AdrpAdd	Lloh352, Lloh353
	.loh AdrpLdr	Lloh350, Lloh351
	.loh AdrpAdrp	Lloh348, Lloh350
	.loh AdrpLdr	Lloh348, Lloh349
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
	.uleb128 Ltmp429-Lfunc_begin7           ; >> Call Site 1 <<
	.uleb128 Ltmp428-Ltmp429                ;   Call between Ltmp429 and Ltmp428
	.uleb128 Ltmp435-Lfunc_begin7           ;     jumps to Ltmp435
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp137-Lfunc_begin7           ; >> Call Site 2 <<
	.uleb128 Ltmp138-Ltmp137                ;   Call between Ltmp137 and Ltmp138
	.uleb128 Ltmp139-Lfunc_begin7           ;     jumps to Ltmp139
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp140-Lfunc_begin7           ; >> Call Site 3 <<
	.uleb128 Ltmp141-Ltmp140                ;   Call between Ltmp140 and Ltmp141
	.uleb128 Ltmp142-Lfunc_begin7           ;     jumps to Ltmp142
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp143-Lfunc_begin7           ; >> Call Site 4 <<
	.uleb128 Ltmp144-Ltmp143                ;   Call between Ltmp143 and Ltmp144
	.uleb128 Ltmp145-Lfunc_begin7           ;     jumps to Ltmp145
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp146-Lfunc_begin7           ; >> Call Site 5 <<
	.uleb128 Ltmp147-Ltmp146                ;   Call between Ltmp146 and Ltmp147
	.uleb128 Ltmp148-Lfunc_begin7           ;     jumps to Ltmp148
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp149-Lfunc_begin7           ; >> Call Site 6 <<
	.uleb128 Ltmp150-Ltmp149                ;   Call between Ltmp149 and Ltmp150
	.uleb128 Ltmp151-Lfunc_begin7           ;     jumps to Ltmp151
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp152-Lfunc_begin7           ; >> Call Site 7 <<
	.uleb128 Ltmp153-Ltmp152                ;   Call between Ltmp152 and Ltmp153
	.uleb128 Ltmp154-Lfunc_begin7           ;     jumps to Ltmp154
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp155-Lfunc_begin7           ; >> Call Site 8 <<
	.uleb128 Ltmp158-Ltmp155                ;   Call between Ltmp155 and Ltmp158
	.uleb128 Ltmp159-Lfunc_begin7           ;     jumps to Ltmp159
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp160-Lfunc_begin7           ; >> Call Site 9 <<
	.uleb128 Ltmp163-Ltmp160                ;   Call between Ltmp160 and Ltmp163
	.uleb128 Ltmp164-Lfunc_begin7           ;     jumps to Ltmp164
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp163-Lfunc_begin7           ; >> Call Site 10 <<
	.uleb128 Ltmp165-Ltmp163                ;   Call between Ltmp163 and Ltmp165
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp165-Lfunc_begin7           ; >> Call Site 11 <<
	.uleb128 Ltmp166-Ltmp165                ;   Call between Ltmp165 and Ltmp166
	.uleb128 Ltmp417-Lfunc_begin7           ;     jumps to Ltmp417
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp166-Lfunc_begin7           ; >> Call Site 12 <<
	.uleb128 Ltmp167-Ltmp166                ;   Call between Ltmp166 and Ltmp167
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp167-Lfunc_begin7           ; >> Call Site 13 <<
	.uleb128 Ltmp174-Ltmp167                ;   Call between Ltmp167 and Ltmp174
	.uleb128 Ltmp417-Lfunc_begin7           ;     jumps to Ltmp417
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp175-Lfunc_begin7           ; >> Call Site 14 <<
	.uleb128 Ltmp176-Ltmp175                ;   Call between Ltmp175 and Ltmp176
	.uleb128 Ltmp177-Lfunc_begin7           ;     jumps to Ltmp177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp178-Lfunc_begin7           ; >> Call Site 15 <<
	.uleb128 Ltmp181-Ltmp178                ;   Call between Ltmp178 and Ltmp181
	.uleb128 Ltmp417-Lfunc_begin7           ;     jumps to Ltmp417
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp181-Lfunc_begin7           ; >> Call Site 16 <<
	.uleb128 Ltmp182-Ltmp181                ;   Call between Ltmp181 and Ltmp182
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp182-Lfunc_begin7           ; >> Call Site 17 <<
	.uleb128 Ltmp183-Ltmp182                ;   Call between Ltmp182 and Ltmp183
	.uleb128 Ltmp417-Lfunc_begin7           ;     jumps to Ltmp417
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp184-Lfunc_begin7           ; >> Call Site 18 <<
	.uleb128 Ltmp189-Ltmp184                ;   Call between Ltmp184 and Ltmp189
	.uleb128 Ltmp220-Lfunc_begin7           ;     jumps to Ltmp220
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp189-Lfunc_begin7           ; >> Call Site 19 <<
	.uleb128 Ltmp190-Ltmp189                ;   Call between Ltmp189 and Ltmp190
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp190-Lfunc_begin7           ; >> Call Site 20 <<
	.uleb128 Ltmp207-Ltmp190                ;   Call between Ltmp190 and Ltmp207
	.uleb128 Ltmp220-Lfunc_begin7           ;     jumps to Ltmp220
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp208-Lfunc_begin7           ; >> Call Site 21 <<
	.uleb128 Ltmp209-Ltmp208                ;   Call between Ltmp208 and Ltmp209
	.uleb128 Ltmp445-Lfunc_begin7           ;     jumps to Ltmp445
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp210-Lfunc_begin7           ; >> Call Site 22 <<
	.uleb128 Ltmp219-Ltmp210                ;   Call between Ltmp210 and Ltmp219
	.uleb128 Ltmp220-Lfunc_begin7           ;     jumps to Ltmp220
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp221-Lfunc_begin7           ; >> Call Site 23 <<
	.uleb128 Ltmp228-Ltmp221                ;   Call between Ltmp221 and Ltmp228
	.uleb128 Ltmp445-Lfunc_begin7           ;     jumps to Ltmp445
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp229-Lfunc_begin7           ; >> Call Site 24 <<
	.uleb128 Ltmp230-Ltmp229                ;   Call between Ltmp229 and Ltmp230
	.uleb128 Ltmp231-Lfunc_begin7           ;     jumps to Ltmp231
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp232-Lfunc_begin7           ; >> Call Site 25 <<
	.uleb128 Ltmp241-Ltmp232                ;   Call between Ltmp232 and Ltmp241
	.uleb128 Ltmp445-Lfunc_begin7           ;     jumps to Ltmp445
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp242-Lfunc_begin7           ; >> Call Site 26 <<
	.uleb128 Ltmp243-Ltmp242                ;   Call between Ltmp242 and Ltmp243
	.uleb128 Ltmp417-Lfunc_begin7           ;     jumps to Ltmp417
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp243-Lfunc_begin7           ; >> Call Site 27 <<
	.uleb128 Ltmp244-Ltmp243                ;   Call between Ltmp243 and Ltmp244
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp244-Lfunc_begin7           ; >> Call Site 28 <<
	.uleb128 Ltmp251-Ltmp244                ;   Call between Ltmp244 and Ltmp251
	.uleb128 Ltmp417-Lfunc_begin7           ;     jumps to Ltmp417
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp252-Lfunc_begin7           ; >> Call Site 29 <<
	.uleb128 Ltmp253-Ltmp252                ;   Call between Ltmp252 and Ltmp253
	.uleb128 Ltmp254-Lfunc_begin7           ;     jumps to Ltmp254
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp255-Lfunc_begin7           ; >> Call Site 30 <<
	.uleb128 Ltmp258-Ltmp255                ;   Call between Ltmp255 and Ltmp258
	.uleb128 Ltmp417-Lfunc_begin7           ;     jumps to Ltmp417
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp258-Lfunc_begin7           ; >> Call Site 31 <<
	.uleb128 Ltmp259-Ltmp258                ;   Call between Ltmp258 and Ltmp259
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp259-Lfunc_begin7           ; >> Call Site 32 <<
	.uleb128 Ltmp266-Ltmp259                ;   Call between Ltmp259 and Ltmp266
	.uleb128 Ltmp417-Lfunc_begin7           ;     jumps to Ltmp417
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp267-Lfunc_begin7           ; >> Call Site 33 <<
	.uleb128 Ltmp268-Ltmp267                ;   Call between Ltmp267 and Ltmp268
	.uleb128 Ltmp445-Lfunc_begin7           ;     jumps to Ltmp445
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp268-Lfunc_begin7           ; >> Call Site 34 <<
	.uleb128 Ltmp269-Ltmp268                ;   Call between Ltmp268 and Ltmp269
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp269-Lfunc_begin7           ; >> Call Site 35 <<
	.uleb128 Ltmp270-Ltmp269                ;   Call between Ltmp269 and Ltmp270
	.uleb128 Ltmp417-Lfunc_begin7           ;     jumps to Ltmp417
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp271-Lfunc_begin7           ; >> Call Site 36 <<
	.uleb128 Ltmp276-Ltmp271                ;   Call between Ltmp271 and Ltmp276
	.uleb128 Ltmp339-Lfunc_begin7           ;     jumps to Ltmp339
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp276-Lfunc_begin7           ; >> Call Site 37 <<
	.uleb128 Ltmp277-Ltmp276                ;   Call between Ltmp276 and Ltmp277
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp277-Lfunc_begin7           ; >> Call Site 38 <<
	.uleb128 Ltmp326-Ltmp277                ;   Call between Ltmp277 and Ltmp326
	.uleb128 Ltmp339-Lfunc_begin7           ;     jumps to Ltmp339
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp327-Lfunc_begin7           ; >> Call Site 39 <<
	.uleb128 Ltmp330-Ltmp327                ;   Call between Ltmp327 and Ltmp330
	.uleb128 Ltmp445-Lfunc_begin7           ;     jumps to Ltmp445
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp331-Lfunc_begin7           ; >> Call Site 40 <<
	.uleb128 Ltmp338-Ltmp331                ;   Call between Ltmp331 and Ltmp338
	.uleb128 Ltmp339-Lfunc_begin7           ;     jumps to Ltmp339
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp340-Lfunc_begin7           ; >> Call Site 41 <<
	.uleb128 Ltmp355-Ltmp340                ;   Call between Ltmp340 and Ltmp355
	.uleb128 Ltmp445-Lfunc_begin7           ;     jumps to Ltmp445
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp356-Lfunc_begin7           ; >> Call Site 42 <<
	.uleb128 Ltmp357-Ltmp356                ;   Call between Ltmp356 and Ltmp357
	.uleb128 Ltmp358-Lfunc_begin7           ;     jumps to Ltmp358
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp359-Lfunc_begin7           ; >> Call Site 43 <<
	.uleb128 Ltmp360-Ltmp359                ;   Call between Ltmp359 and Ltmp360
	.uleb128 Ltmp445-Lfunc_begin7           ;     jumps to Ltmp445
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp361-Lfunc_begin7           ; >> Call Site 44 <<
	.uleb128 Ltmp370-Ltmp361                ;   Call between Ltmp361 and Ltmp370
	.uleb128 Ltmp417-Lfunc_begin7           ;     jumps to Ltmp417
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp371-Lfunc_begin7           ; >> Call Site 45 <<
	.uleb128 Ltmp374-Ltmp371                ;   Call between Ltmp371 and Ltmp374
	.uleb128 Ltmp445-Lfunc_begin7           ;     jumps to Ltmp445
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp375-Lfunc_begin7           ; >> Call Site 46 <<
	.uleb128 Ltmp384-Ltmp375                ;   Call between Ltmp375 and Ltmp384
	.uleb128 Ltmp417-Lfunc_begin7           ;     jumps to Ltmp417
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp385-Lfunc_begin7           ; >> Call Site 47 <<
	.uleb128 Ltmp388-Ltmp385                ;   Call between Ltmp385 and Ltmp388
	.uleb128 Ltmp445-Lfunc_begin7           ;     jumps to Ltmp445
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp389-Lfunc_begin7           ; >> Call Site 48 <<
	.uleb128 Ltmp398-Ltmp389                ;   Call between Ltmp389 and Ltmp398
	.uleb128 Ltmp417-Lfunc_begin7           ;     jumps to Ltmp417
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp399-Lfunc_begin7           ; >> Call Site 49 <<
	.uleb128 Ltmp414-Ltmp399                ;   Call between Ltmp399 and Ltmp414
	.uleb128 Ltmp445-Lfunc_begin7           ;     jumps to Ltmp445
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp415-Lfunc_begin7           ; >> Call Site 50 <<
	.uleb128 Ltmp416-Ltmp415                ;   Call between Ltmp415 and Ltmp416
	.uleb128 Ltmp417-Lfunc_begin7           ;     jumps to Ltmp417
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp418-Lfunc_begin7           ; >> Call Site 51 <<
	.uleb128 Ltmp423-Ltmp418                ;   Call between Ltmp418 and Ltmp423
	.uleb128 Ltmp424-Lfunc_begin7           ;     jumps to Ltmp424
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp423-Lfunc_begin7           ; >> Call Site 52 <<
	.uleb128 Ltmp436-Ltmp423                ;   Call between Ltmp423 and Ltmp436
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp436-Lfunc_begin7           ; >> Call Site 53 <<
	.uleb128 Ltmp439-Ltmp436                ;   Call between Ltmp436 and Ltmp439
	.uleb128 Ltmp440-Lfunc_begin7           ;     jumps to Ltmp440
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp441-Lfunc_begin7           ; >> Call Site 54 <<
	.uleb128 Ltmp444-Ltmp441                ;   Call between Ltmp441 and Ltmp444
	.uleb128 Ltmp445-Lfunc_begin7           ;     jumps to Ltmp445
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp444-Lfunc_begin7           ; >> Call Site 55 <<
	.uleb128 Lfunc_end7-Ltmp444             ;   Call between Ltmp444 and Lfunc_end7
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
Ltmp2204:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2204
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
Lloh354:
	adrp	x9, _gRoot@PAGE
Lloh355:
	ldr	x9, [x9, _gRoot@PAGEOFF]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	b.ne	LBB9_4
; %bb.1:
Lloh356:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh357:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh358:
	ldr	w8, [x8]
Lloh359:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh360:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh361:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB9_5
; %bb.2:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh362:
	adrp	x9, l__unnamed_cfstring_.460@PAGE
Lloh363:
	add	x9, x9, l__unnamed_cfstring_.460@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
LBB9_3:
	mov	w21, #0                         ; =0x0
	b	LBB9_50
LBB9_4:
	mov	w21, #1                         ; =0x1
	b	LBB9_50
LBB9_5:
Ltmp446:
	bl	_tg_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp447:
; %bb.6:
	mov	x23, x0
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.587@PAGE
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.594@PAGE
	adrp	x22, _OBJC_SELECTOR_REFERENCES_.596@PAGE
	cbz	x0, LBB9_10
; %bb.7:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.587@PAGEOFF]
Ltmp449:
	bl	_objc_alloc
Ltmp450:
; %bb.8:
Lloh364:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.589@PAGE
Lloh365:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.589@PAGEOFF]
Ltmp451:
	mov	x2, x23
	bl	_objc_msgSend
Ltmp452:
; %bb.9:
	mov	x20, x0
	cbnz	x0, LBB9_15
LBB9_10:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.587@PAGEOFF]
Ltmp454:
	bl	_objc_alloc
Ltmp455:
; %bb.11:
	mov	x20, x0
Lloh366:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.590@PAGE
Lloh367:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.590@PAGEOFF]
Lloh368:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.592@PAGE
Lloh369:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.592@PAGEOFF]
Ltmp456:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp457:
; %bb.12:
	mov	x21, x0
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.594@PAGEOFF]
Ltmp458:
	bl	_objc_msgSend
Ltmp459:
; %bb.13:
	ldr	x1, [x22, _OBJC_SELECTOR_REFERENCES_.596@PAGEOFF]
Ltmp460:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp461:
; %bb.14:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
	cbz	x20, LBB9_48
LBB9_15:
	str	x23, [sp, #40]                  ; 8-byte Folded Spill
Lloh370:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.600@PAGE
Lloh371:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.600@PAGEOFF]
Lloh372:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.602@PAGE
Lloh373:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.602@PAGEOFF]
Ltmp463:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp464:
; %bb.16:
	mov	x21, x0
Lloh374:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.604@PAGE
Lloh375:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.604@PAGEOFF]
Ltmp465:
	mov	x0, x20
	mov	x1, x25
	mov	x2, x21
	bl	_objc_msgSend
Ltmp466:
; %bb.17:
	mov	x0, x21
	bl	_objc_release
Lloh376:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.606@PAGE
Lloh377:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.606@PAGEOFF]
Ltmp467:
	mov	x0, x20
	mov	x1, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp468:
; %bb.18:
Lloh378:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh379:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh380:
	ldr	d0, [x8]
	fmov	d1, #12.00000000
	fadd	d8, d0, d1
Lloh381:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.608@PAGE
Lloh382:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.608@PAGEOFF]
Ltmp469:
	mov	x0, x20
	mov.16b	v0, v8
	bl	_objc_msgSend
Ltmp470:
; %bb.19:
Lloh383:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.610@PAGE
Lloh384:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.610@PAGEOFF]
Ltmp471:
	mov	x0, x20
	mov	x1, x27
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp472:
; %bb.20:
Lloh385:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.612@PAGE
Lloh386:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.612@PAGEOFF]
Ltmp473:
	mov	x0, x20
	mov	x1, x28
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp474:
; %bb.21:
Lloh387:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.613@PAGE
Lloh388:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.613@PAGEOFF]
Ltmp476:
	bl	_objc_alloc
Ltmp477:
; %bb.22:
	mov	x21, x0
	ldr	x24, [x24, _OBJC_SELECTOR_REFERENCES_.594@PAGEOFF]
Ltmp478:
	mov	x0, x20
	mov	x1, x24
	bl	_objc_msgSend
Ltmp479:
; %bb.23:
	ldr	x1, [x22, _OBJC_SELECTOR_REFERENCES_.596@PAGEOFF]
Ltmp480:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp481:
; %bb.24:
	mov	x22, x0
	cmp	x0, #0
	cset	w21, ne
	cbz	x0, LBB9_37
; %bb.25:
Lloh389:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.600@PAGE
Lloh390:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.600@PAGEOFF]
Ltmp485:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp486:
; %bb.26:
Ltmp487:
	mov	x28, x0
	mov	x0, x22
	mov	x1, x25
	mov	x2, x28
	bl	_objc_msgSend
Ltmp488:
; %bb.27:
	mov	x0, x28
	bl	_objc_release
Ltmp489:
	mov	x0, x22
	mov	x1, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp490:
; %bb.28:
Ltmp491:
	mov	x0, x22
	mov	x1, x27
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp492:
; %bb.29:
Lloh391:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.618@PAGE
Lloh392:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.618@PAGEOFF]
Ltmp493:
	mov	x0, x22
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp494:
; %bb.30:
Lloh393:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.620@PAGE
Lloh394:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.620@PAGEOFF]
Ltmp495:
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
Ltmp496:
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
Ltmp497:
	mov	x0, x20
	mov	x1, x24
	bl	_objc_msgSend
Ltmp498:
; %bb.32:
Lloh395:
	adrp	x8, _gBounds@PAGE
Lloh396:
	add	x8, x8, _gBounds@PAGEOFF
	stp	d0, d1, [x8]
	stp	d2, d3, [x8, #16]
Lloh397:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.600@PAGE
Lloh398:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.600@PAGEOFF]
Ltmp500:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp501:
; %bb.33:
	adrp	x9, _gClearColor@PAGE
	ldr	x8, [x9, _gClearColor@PAGEOFF]
	str	x0, [x9, _gClearColor@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh399:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.600@PAGE
Lloh400:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.600@PAGEOFF]
Lloh401:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.622@PAGE
Lloh402:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.622@PAGEOFF]
Ltmp502:
Lloh403:
	adrp	x8, lCPI9_0@PAGE
Lloh404:
	ldr	d0, [x8, lCPI9_0@PAGEOFF]
Lloh405:
	adrp	x8, lCPI9_1@PAGE
Lloh406:
	ldr	d2, [x8, lCPI9_1@PAGEOFF]
Lloh407:
	adrp	x8, lCPI9_2@PAGE
Lloh408:
	ldr	d1, [x8, lCPI9_2@PAGEOFF]
	mov.16b	v3, v1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp503:
; %bb.34:
	adrp	x9, _gRingColor@PAGE
	ldr	x8, [x9, _gRingColor@PAGEOFF]
	str	x0, [x9, _gRingColor@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh409:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGE
Lloh410:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGEOFF]
Lloh411:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.326@PAGE
Lloh412:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.326@PAGEOFF]
Ltmp504:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp505:
; %bb.35:
	adrp	x9, _gRingLayers@PAGE
	ldr	x8, [x9, _gRingLayers@PAGEOFF]
	str	x0, [x9, _gRingLayers@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh413:
	adrp	x8, _gRingBroken@PAGE
	strb	wzr, [x8, _gRingBroken@PAGEOFF]
Lloh414:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh415:
	adrp	x8, _gWindowShown@PAGE
Lloh416:
	adrp	x9, _g_inj_sbpid@GOTPAGE
Lloh417:
	ldr	x9, [x9, _g_inj_sbpid@GOTPAGEOFF]
	strb	wzr, [x8, _gWindowShown@PAGEOFF]
Lloh418:
	ldr	x8, [x9]
	adrp	x9, _gWindowSBpid@PAGE
	str	x8, [x9, _gWindowSBpid@PAGEOFF]
	adrp	x8, _gGeomStampValid@PAGE
	strb	wzr, [x8, _gGeomStampValid@PAGEOFF]
Ltmp507:
	bl	_tg_refresh_geometry
                                        ; kill: def $w0 killed $w0 def $x0
Ltmp508:
; %bb.36:
Lloh419:
	adrp	x8, _gBounds@PAGE+16
Lloh420:
	add	x8, x8, _gBounds@PAGEOFF+16
	ldp	d0, d1, [x8]
Ltmp509:
	str	x0, [sp, #24]
	stp	d0, d1, [sp, #8]
	str	d8, [sp]
Lloh421:
	adrp	x0, l__unnamed_cfstring_.625@PAGE
Lloh422:
	add	x0, x0, l__unnamed_cfstring_.625@PAGEOFF
	bl	_rl_log
Ltmp510:
	b	LBB9_38
LBB9_37:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh423:
	adrp	x9, l__unnamed_cfstring_.616@PAGE
Lloh424:
	add	x9, x9, l__unnamed_cfstring_.616@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
Ltmp482:
	mov	x0, x20
	mov	x1, x28
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp483:
LBB9_38:
	mov	x0, x22
	bl	_objc_release
	ldr	x23, [sp, #40]                  ; 8-byte Folded Reload
	b	LBB9_49
LBB9_39:
Ltmp484:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB9_54
; %bb.40:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB9_38
LBB9_41:
Ltmp499:
	b	LBB9_53
LBB9_42:
Ltmp511:
	b	LBB9_53
LBB9_43:
Ltmp448:
	b	LBB9_53
LBB9_44:
Ltmp453:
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
Ltmp462:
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
Lloh425:
	adrp	x9, l__unnamed_cfstring_.599@PAGE
Lloh426:
	add	x9, x9, l__unnamed_cfstring_.599@PAGEOFF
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
Ltmp475:
	b	LBB9_53
LBB9_52:
Ltmp506:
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
Lloh427:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh428:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh429:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh430:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp512:
	str	x20, [sp]
Lloh431:
	adrp	x2, l__unnamed_cfstring_.628@PAGE
Lloh432:
	add	x2, x2, l__unnamed_cfstring_.628@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp513:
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
Ltmp514:
	mov	x23, x0
	bl	_objc_end_catch
LBB9_58:
	mov	x0, x23
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh354, Lloh355
	.loh AdrpLdrGotLdr	Lloh359, Lloh360, Lloh361
	.loh AdrpLdrGotLdr	Lloh356, Lloh357, Lloh358
	.loh AdrpAdd	Lloh362, Lloh363
	.loh AdrpLdr	Lloh364, Lloh365
	.loh AdrpLdr	Lloh368, Lloh369
	.loh AdrpAdrp	Lloh366, Lloh368
	.loh AdrpLdr	Lloh366, Lloh367
	.loh AdrpLdr	Lloh372, Lloh373
	.loh AdrpAdrp	Lloh370, Lloh372
	.loh AdrpLdr	Lloh370, Lloh371
	.loh AdrpLdr	Lloh374, Lloh375
	.loh AdrpLdr	Lloh376, Lloh377
	.loh AdrpLdr	Lloh381, Lloh382
	.loh AdrpLdrGotLdr	Lloh378, Lloh379, Lloh380
	.loh AdrpLdr	Lloh383, Lloh384
	.loh AdrpLdr	Lloh385, Lloh386
	.loh AdrpLdr	Lloh387, Lloh388
	.loh AdrpLdr	Lloh389, Lloh390
	.loh AdrpLdr	Lloh391, Lloh392
	.loh AdrpLdr	Lloh393, Lloh394
	.loh AdrpLdr	Lloh397, Lloh398
	.loh AdrpAdd	Lloh395, Lloh396
	.loh AdrpLdr	Lloh407, Lloh408
	.loh AdrpAdrp	Lloh405, Lloh407
	.loh AdrpLdr	Lloh405, Lloh406
	.loh AdrpAdrp	Lloh403, Lloh405
	.loh AdrpLdr	Lloh403, Lloh404
	.loh AdrpAdrp	Lloh401, Lloh403
	.loh AdrpLdr	Lloh401, Lloh402
	.loh AdrpAdrp	Lloh399, Lloh401
	.loh AdrpLdr	Lloh399, Lloh400
	.loh AdrpLdr	Lloh411, Lloh412
	.loh AdrpAdrp	Lloh409, Lloh411
	.loh AdrpLdr	Lloh409, Lloh410
	.loh AdrpLdrGotLdr	Lloh416, Lloh417, Lloh418
	.loh AdrpAdrp	Lloh414, Lloh415
	.loh AdrpAdrp	Lloh413, Lloh414
	.loh AdrpAdd	Lloh421, Lloh422
	.loh AdrpAdd	Lloh419, Lloh420
	.loh AdrpAdd	Lloh423, Lloh424
	.loh AdrpAdd	Lloh425, Lloh426
	.loh AdrpAdd	Lloh431, Lloh432
	.loh AdrpLdr	Lloh429, Lloh430
	.loh AdrpAdrp	Lloh427, Lloh429
	.loh AdrpLdr	Lloh427, Lloh428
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
	.uleb128 Ltmp446-Lfunc_begin8           ;   Call between Lfunc_begin8 and Ltmp446
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp446-Lfunc_begin8           ; >> Call Site 2 <<
	.uleb128 Ltmp447-Ltmp446                ;   Call between Ltmp446 and Ltmp447
	.uleb128 Ltmp448-Lfunc_begin8           ;     jumps to Ltmp448
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp449-Lfunc_begin8           ; >> Call Site 3 <<
	.uleb128 Ltmp452-Ltmp449                ;   Call between Ltmp449 and Ltmp452
	.uleb128 Ltmp453-Lfunc_begin8           ;     jumps to Ltmp453
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp454-Lfunc_begin8           ; >> Call Site 4 <<
	.uleb128 Ltmp461-Ltmp454                ;   Call between Ltmp454 and Ltmp461
	.uleb128 Ltmp462-Lfunc_begin8           ;     jumps to Ltmp462
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp461-Lfunc_begin8           ; >> Call Site 5 <<
	.uleb128 Ltmp463-Ltmp461                ;   Call between Ltmp461 and Ltmp463
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp463-Lfunc_begin8           ; >> Call Site 6 <<
	.uleb128 Ltmp466-Ltmp463                ;   Call between Ltmp463 and Ltmp466
	.uleb128 Ltmp475-Lfunc_begin8           ;     jumps to Ltmp475
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp466-Lfunc_begin8           ; >> Call Site 7 <<
	.uleb128 Ltmp467-Ltmp466                ;   Call between Ltmp466 and Ltmp467
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp467-Lfunc_begin8           ; >> Call Site 8 <<
	.uleb128 Ltmp474-Ltmp467                ;   Call between Ltmp467 and Ltmp474
	.uleb128 Ltmp475-Lfunc_begin8           ;     jumps to Ltmp475
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp476-Lfunc_begin8           ; >> Call Site 9 <<
	.uleb128 Ltmp488-Ltmp476                ;   Call between Ltmp476 and Ltmp488
	.uleb128 Ltmp506-Lfunc_begin8           ;     jumps to Ltmp506
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp488-Lfunc_begin8           ; >> Call Site 10 <<
	.uleb128 Ltmp489-Ltmp488                ;   Call between Ltmp488 and Ltmp489
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp489-Lfunc_begin8           ; >> Call Site 11 <<
	.uleb128 Ltmp496-Ltmp489                ;   Call between Ltmp489 and Ltmp496
	.uleb128 Ltmp506-Lfunc_begin8           ;     jumps to Ltmp506
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp496-Lfunc_begin8           ; >> Call Site 12 <<
	.uleb128 Ltmp497-Ltmp496                ;   Call between Ltmp496 and Ltmp497
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp497-Lfunc_begin8           ; >> Call Site 13 <<
	.uleb128 Ltmp498-Ltmp497                ;   Call between Ltmp497 and Ltmp498
	.uleb128 Ltmp499-Lfunc_begin8           ;     jumps to Ltmp499
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp500-Lfunc_begin8           ; >> Call Site 14 <<
	.uleb128 Ltmp501-Ltmp500                ;   Call between Ltmp500 and Ltmp501
	.uleb128 Ltmp506-Lfunc_begin8           ;     jumps to Ltmp506
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp501-Lfunc_begin8           ; >> Call Site 15 <<
	.uleb128 Ltmp502-Ltmp501                ;   Call between Ltmp501 and Ltmp502
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp502-Lfunc_begin8           ; >> Call Site 16 <<
	.uleb128 Ltmp503-Ltmp502                ;   Call between Ltmp502 and Ltmp503
	.uleb128 Ltmp506-Lfunc_begin8           ;     jumps to Ltmp506
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp503-Lfunc_begin8           ; >> Call Site 17 <<
	.uleb128 Ltmp504-Ltmp503                ;   Call between Ltmp503 and Ltmp504
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp504-Lfunc_begin8           ; >> Call Site 18 <<
	.uleb128 Ltmp505-Ltmp504                ;   Call between Ltmp504 and Ltmp505
	.uleb128 Ltmp506-Lfunc_begin8           ;     jumps to Ltmp506
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp505-Lfunc_begin8           ; >> Call Site 19 <<
	.uleb128 Ltmp507-Ltmp505                ;   Call between Ltmp505 and Ltmp507
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp507-Lfunc_begin8           ; >> Call Site 20 <<
	.uleb128 Ltmp510-Ltmp507                ;   Call between Ltmp507 and Ltmp510
	.uleb128 Ltmp511-Lfunc_begin8           ;     jumps to Ltmp511
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp510-Lfunc_begin8           ; >> Call Site 21 <<
	.uleb128 Ltmp482-Ltmp510                ;   Call between Ltmp510 and Ltmp482
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp482-Lfunc_begin8           ; >> Call Site 22 <<
	.uleb128 Ltmp483-Ltmp482                ;   Call between Ltmp482 and Ltmp483
	.uleb128 Ltmp484-Lfunc_begin8           ;     jumps to Ltmp484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp483-Lfunc_begin8           ; >> Call Site 23 <<
	.uleb128 Ltmp512-Ltmp483                ;   Call between Ltmp483 and Ltmp512
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp512-Lfunc_begin8           ; >> Call Site 24 <<
	.uleb128 Ltmp513-Ltmp512                ;   Call between Ltmp512 and Ltmp513
	.uleb128 Ltmp514-Lfunc_begin8           ;     jumps to Ltmp514
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp513-Lfunc_begin8           ; >> Call Site 25 <<
	.uleb128 Lfunc_end8-Ltmp513             ;   Call between Ltmp513 and Lfunc_end8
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
Ltmp2205:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2205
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
Lloh433:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.450@PAGE
Lloh434:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.450@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh435:
	adrp	x20, _gLock@PAGE
Lloh436:
	add	x20, x20, _gLock@PAGEOFF
	mov	x0, x20
	bl	_pthread_mutex_lock
Lloh437:
	adrp	x8, _gState@PAGE+2376
Lloh438:
	add	x8, x8, _gState@PAGEOFF+2376
	ldrb	w21, [x8, #203]
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, #203]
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
Lloh439:
	adrp	x8, l__unnamed_cfstring_.60@PAGE
Lloh440:
	add	x8, x8, l__unnamed_cfstring_.60@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
	str	x8, [sp]
Lloh441:
	adrp	x0, l__unnamed_cfstring_.654@PAGE
Lloh442:
	add	x0, x0, l__unnamed_cfstring_.654@PAGEOFF
	bl	_rl_log
LBB10_2:
Lloh443:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh444:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh445:
	ldr	w8, [x8]
Lloh446:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh447:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh448:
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
Lloh449:
	adrp	x8, _gWindowShown@PAGE
	strb	wzr, [x8, _gWindowShown@PAGEOFF]
Lloh450:
	adrp	x8, _gRingBroken@PAGE
	strb	wzr, [x8, _gRingBroken@PAGEOFF]
Lloh451:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh452:
	adrp	x8, _gWindowSBpid@PAGE
	str	xzr, [x8, _gWindowSBpid@PAGEOFF]
Lloh453:
	adrp	x8, _gSendEventActive@PAGE
Lloh454:
	add	x8, x8, _gSendEventActive@PAGEOFF
	stlr	wzr, [x8]
Lloh455:
	adrp	x8, _gSendEventInstalled@PAGE
	strb	wzr, [x8, _gSendEventInstalled@PAGEOFF]
Lloh456:
	adrp	x8, _gSendEventConfirmed@PAGE
	strb	wzr, [x8, _gSendEventConfirmed@PAGEOFF]
Lloh457:
	adrp	x8, _gSendEventAppClass@PAGE
	str	xzr, [x8, _gSendEventAppClass@PAGEOFF]
Lloh458:
	adrp	x8, _gSendEventSelRemote@PAGE
	str	xzr, [x8, _gSendEventSelRemote@PAGEOFF]
Lloh459:
	adrp	x8, _gSendEventOrigIMP@PAGE
	str	xzr, [x8, _gSendEventOrigIMP@PAGEOFF]
Lloh460:
	adrp	x8, _gSendEventHookIMP@PAGE
	str	xzr, [x8, _gSendEventHookIMP@PAGEOFF]
Lloh461:
	adrp	x8, _gSendEventOrigFn@PAGE
	str	xzr, [x8, _gSendEventOrigFn@PAGEOFF]
	b	LBB10_7
LBB10_4:
Ltmp515:
	mov	w0, #0                          ; =0x0
	bl	_tg_window_show
Ltmp516:
LBB10_5:
	adrp	x8, _gSendEventInstalled@PAGE
	ldrb	w8, [x8, _gSendEventInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB10_7
; %bb.6:
Ltmp518:
	mov	w0, #0                          ; =0x0
	bl	_tg_send_event_set_active
Ltmp519:
LBB10_7:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2206
	brk	#0xc471
Ltmp2206:
	b	_objc_release
LBB10_8:
Ltmp520:
	cmp	w1, #1
	b.ne	LBB10_12
; %bb.9:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB10_7
LBB10_10:
Ltmp517:
	cmp	w1, #1
	b.ne	LBB10_12
; %bb.11:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB10_5
LBB10_12:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh437, Lloh438
	.loh AdrpAdd	Lloh435, Lloh436
	.loh AdrpLdr	Lloh433, Lloh434
	.loh AdrpAdd	Lloh441, Lloh442
	.loh AdrpAdd	Lloh439, Lloh440
	.loh AdrpLdrGotLdr	Lloh446, Lloh447, Lloh448
	.loh AdrpLdrGotLdr	Lloh443, Lloh444, Lloh445
	.loh AdrpAdrp	Lloh460, Lloh461
	.loh AdrpAdrp	Lloh459, Lloh460
	.loh AdrpAdrp	Lloh458, Lloh459
	.loh AdrpAdrp	Lloh457, Lloh458
	.loh AdrpAdrp	Lloh456, Lloh457
	.loh AdrpAdrp	Lloh455, Lloh456
	.loh AdrpAdd	Lloh453, Lloh454
	.loh AdrpAdrp	Lloh452, Lloh453
	.loh AdrpAdrp	Lloh451, Lloh452
	.loh AdrpAdrp	Lloh450, Lloh451
	.loh AdrpAdrp	Lloh449, Lloh450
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
	.uleb128 Ltmp515-Lfunc_begin9           ;   Call between Lfunc_begin9 and Ltmp515
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp515-Lfunc_begin9           ; >> Call Site 2 <<
	.uleb128 Ltmp516-Ltmp515                ;   Call between Ltmp515 and Ltmp516
	.uleb128 Ltmp517-Lfunc_begin9           ;     jumps to Ltmp517
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp518-Lfunc_begin9           ; >> Call Site 3 <<
	.uleb128 Ltmp519-Ltmp518                ;   Call between Ltmp518 and Ltmp519
	.uleb128 Ltmp520-Lfunc_begin9           ;     jumps to Ltmp520
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp519-Lfunc_begin9           ; >> Call Site 4 <<
	.uleb128 Lfunc_end9-Ltmp519             ;   Call between Ltmp519 and Lfunc_end9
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
Ltmp2207:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2207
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
Lloh462:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.610@PAGE
Lloh463:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.610@PAGEOFF]
Ltmp529:
	mov	x1, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp530:
; %bb.3:
	ldr	x0, [x20, _gRoot@PAGEOFF]
Ltmp531:
	mov	x1, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp532:
; %bb.4:
	adrp	x19, _gWindowShown@PAGE
	ldrb	w8, [x19, _gWindowShown@PAGEOFF]
	tbnz	w8, #0, LBB11_13
; %bb.5:
	ldr	x0, [x21, _gWin@PAGEOFF]
Lloh464:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.612@PAGE
Lloh465:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.612@PAGEOFF]
Ltmp533:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp534:
; %bb.6:
	mov	w8, #1                          ; =0x1
	strb	w8, [x19, _gWindowShown@PAGEOFF]
Lloh466:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh467:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh468:
	ldr	d0, [x8]
	fmov	d1, #12.00000000
	fadd	d0, d0, d1
Ltmp535:
	str	d0, [sp]
Lloh469:
	adrp	x0, l__unnamed_cfstring_.657@PAGE
Lloh470:
	add	x0, x0, l__unnamed_cfstring_.657@PAGEOFF
	bl	_rl_log
Ltmp536:
	b	LBB11_13
LBB11_7:
	adrp	x19, _gWindowShown@PAGE
	ldrb	w8, [x19, _gWindowShown@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB11_11
; %bb.8:
Lloh471:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.612@PAGE
Lloh472:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.612@PAGEOFF]
Ltmp521:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp522:
; %bb.9:
	strb	wzr, [x19, _gWindowShown@PAGEOFF]
Ltmp523:
Lloh473:
	adrp	x0, l__unnamed_cfstring_.660@PAGE
Lloh474:
	add	x0, x0, l__unnamed_cfstring_.660@PAGEOFF
	bl	_rl_log
Ltmp524:
; %bb.10:
	ldr	x0, [x21, _gWin@PAGEOFF]
LBB11_11:
Lloh475:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.610@PAGE
Lloh476:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.610@PAGEOFF]
Ltmp525:
	mov	x1, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp526:
; %bb.12:
	ldr	x0, [x20, _gRoot@PAGEOFF]
Ltmp527:
	mov	x1, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp528:
LBB11_13:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
LBB11_14:
Ltmp537:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB11_18
; %bb.15:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh477:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh478:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh479:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh480:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp538:
	str	x19, [sp]
Lloh481:
	adrp	x2, l__unnamed_cfstring_.663@PAGE
Lloh482:
	add	x2, x2, l__unnamed_cfstring_.663@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp539:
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
	tbz	x16, #62, Ltmp2208
	brk	#0xc471
Ltmp2208:
	b	_objc_end_catch
LBB11_17:
Ltmp540:
	mov	x19, x0
	bl	_objc_end_catch
LBB11_18:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh462, Lloh463
	.loh AdrpLdr	Lloh464, Lloh465
	.loh AdrpAdd	Lloh469, Lloh470
	.loh AdrpLdrGotLdr	Lloh466, Lloh467, Lloh468
	.loh AdrpLdr	Lloh471, Lloh472
	.loh AdrpAdd	Lloh473, Lloh474
	.loh AdrpLdr	Lloh475, Lloh476
	.loh AdrpAdd	Lloh481, Lloh482
	.loh AdrpLdr	Lloh479, Lloh480
	.loh AdrpAdrp	Lloh477, Lloh479
	.loh AdrpLdr	Lloh477, Lloh478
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
	.uleb128 Ltmp529-Lfunc_begin10          ; >> Call Site 1 <<
	.uleb128 Ltmp528-Ltmp529                ;   Call between Ltmp529 and Ltmp528
	.uleb128 Ltmp537-Lfunc_begin10          ;     jumps to Ltmp537
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp528-Lfunc_begin10          ; >> Call Site 2 <<
	.uleb128 Ltmp538-Ltmp528                ;   Call between Ltmp528 and Ltmp538
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp538-Lfunc_begin10          ; >> Call Site 3 <<
	.uleb128 Ltmp539-Ltmp538                ;   Call between Ltmp538 and Ltmp539
	.uleb128 Ltmp540-Lfunc_begin10          ;     jumps to Ltmp540
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp539-Lfunc_begin10          ; >> Call Site 4 <<
	.uleb128 Lfunc_end10-Ltmp539            ;   Call between Ltmp539 and Lfunc_end10
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end10:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2209:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2209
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
Lloh483:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh484:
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
Lloh485:
	adrp	x0, ___block_literal_global.668@PAGE
Lloh486:
	add	x0, x0, ___block_literal_global.668@PAGEOFF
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
Lloh487:
	adrp	x9, l__unnamed_cfstring_.666@PAGE
Lloh488:
	add	x9, x9, l__unnamed_cfstring_.666@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
LBB12_5:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2210
	brk	#0xc471
Ltmp2210:
	b	_objc_release
	.loh AdrpLdrGot	Lloh483, Lloh484
	.loh AdrpAdd	Lloh485, Lloh486
	.loh AdrpAdd	Lloh487, Lloh488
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
Lloh489:
	adrp	x0, ___block_literal_global.679@PAGE
Lloh490:
	add	x0, x0, ___block_literal_global.679@PAGEOFF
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
	tbz	x16, #62, Ltmp2211
	brk	#0xc471
Ltmp2211:
	b	_objc_release
	.loh AdrpAdd	Lloh489, Lloh490
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tg_send_event_set_active
_tg_send_event_set_active:              ; @tg_send_event_set_active
Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception11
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
	b.ne	LBB14_53
; %bb.1:
Lloh491:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh492:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh493:
	ldr	w8, [x8]
Lloh494:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh495:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh496:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	adrp	x22, _gSendEventInstalled@PAGE
	b.ne	LBB14_5
; %bb.2:
	cbnz	w0, LBB14_53
; %bb.3:
	ldrb	w8, [x22, _gSendEventInstalled@PAGEOFF]
	cbz	w8, LBB14_53
; %bb.4:
Lloh497:
	adrp	x8, _gSendEventActive@PAGE
Lloh498:
	add	x8, x8, _gSendEventActive@PAGEOFF
	stlr	wzr, [x8]
	strb	wzr, [x22, _gSendEventInstalled@PAGEOFF]
Lloh499:
	adrp	x8, _gSendEventConfirmed@PAGE
	strb	wzr, [x8, _gSendEventConfirmed@PAGEOFF]
Lloh500:
	adrp	x8, _gSendEventAppClass@PAGE
	str	xzr, [x8, _gSendEventAppClass@PAGEOFF]
Lloh501:
	adrp	x8, _gSendEventSelRemote@PAGE
	str	xzr, [x8, _gSendEventSelRemote@PAGEOFF]
Lloh502:
	adrp	x8, _gSendEventOrigIMP@PAGE
	str	xzr, [x8, _gSendEventOrigIMP@PAGEOFF]
Lloh503:
	adrp	x8, _gSendEventHookIMP@PAGE
	str	xzr, [x8, _gSendEventHookIMP@PAGEOFF]
Lloh504:
	adrp	x8, _gSendEventOrigFn@PAGE
	str	xzr, [x8, _gSendEventOrigFn@PAGEOFF]
	b	LBB14_53
LBB14_5:
	ldrb	w8, [x22, _gSendEventInstalled@PAGEOFF]
	cbz	w0, LBB14_13
; %bb.6:
	tbz	w8, #0, LBB14_21
LBB14_7:
Lloh505:
	adrp	x22, _gSendEventActive@PAGE
Lloh506:
	add	x22, x22, _gSendEventActive@PAGEOFF
	mov	w8, #1                          ; =0x1
	stlr	w8, [x22]
Lloh507:
	adrp	x8, _gSendEventHookIMP@PAGE
Lloh508:
	ldr	x21, [x8, _gSendEventHookIMP@PAGEOFF]
	adrp	x20, _gSendEventAppClass@PAGE
	ldr	x19, [x20, _gSendEventAppClass@PAGEOFF]
	adrp	x23, _gSendEventSelRemote@PAGE
	ldr	x24, [x23, _gSendEventSelRemote@PAGEOFF]
Ltmp588:
Lloh509:
	adrp	x0, l_.str.753@PAGE
Lloh510:
	add	x0, x0, l_.str.753@PAGEOFF
	bl	_rl_cstr
Ltmp589:
; %bb.8:
Ltmp590:
	stp	x21, x0, [sp, #16]
	stp	x19, x24, [sp]
Lloh511:
	adrp	x0, l_.str.752@PAGE
Lloh512:
	add	x0, x0, l_.str.752@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp591:
; %bb.9:
	mov	x19, x0
	ldr	x8, [x20, _gSendEventAppClass@PAGEOFF]
	ldr	x9, [x23, _gSendEventSelRemote@PAGEOFF]
Ltmp593:
	stp	x8, x9, [sp]
Lloh513:
	adrp	x0, l_.str.733@PAGE
Lloh514:
	add	x0, x0, l_.str.733@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp594:
; %bb.10:
	cbz	x0, LBB14_33
; %bb.11:
Ltmp596:
	str	x0, [sp]
Lloh515:
	adrp	x0, l_.str.734@PAGE
Lloh516:
	add	x0, x0, l_.str.734@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp597:
; %bb.12:
	mov	x20, x0
	b	LBB14_34
LBB14_13:
Lloh517:
	adrp	x9, _gSendEventActive@PAGE
Lloh518:
	add	x9, x9, _gSendEventActive@PAGEOFF
	stlr	wzr, [x9]
	cbz	w8, LBB14_53
; %bb.14:
	adrp	x21, _gSendEventAppClass@PAGE
	ldr	x19, [x21, _gSendEventAppClass@PAGEOFF]
	adrp	x22, _gSendEventSelRemote@PAGE
	ldr	x23, [x22, _gSendEventSelRemote@PAGEOFF]
	adrp	x20, _gSendEventOrigIMP@PAGE
	ldr	x24, [x20, _gSendEventOrigIMP@PAGEOFF]
Ltmp541:
Lloh519:
	adrp	x0, l_.str.753@PAGE
Lloh520:
	add	x0, x0, l_.str.753@PAGEOFF
	bl	_rl_cstr
Ltmp542:
; %bb.15:
Ltmp543:
	stp	x24, x0, [sp, #16]
	stp	x19, x23, [sp]
Lloh521:
	adrp	x0, l_.str.752@PAGE
Lloh522:
	add	x0, x0, l_.str.752@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp544:
; %bb.16:
	mov	x19, x0
	ldr	x8, [x21, _gSendEventAppClass@PAGEOFF]
	ldr	x9, [x22, _gSendEventSelRemote@PAGEOFF]
Ltmp546:
	stp	x8, x9, [sp]
Lloh523:
	adrp	x0, l_.str.733@PAGE
Lloh524:
	add	x0, x0, l_.str.733@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp547:
; %bb.17:
	cbz	x0, LBB14_19
; %bb.18:
Ltmp549:
	str	x0, [sp]
Lloh525:
	adrp	x0, l_.str.734@PAGE
Lloh526:
	add	x0, x0, l_.str.734@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp550:
LBB14_19:
	ldr	x8, [x20, _gSendEventOrigIMP@PAGEOFF]
	cmp	x0, x8
	cset	w9, eq
	adrp	x10, _gSendEventConfirmed@PAGE
	strb	w9, [x10, _gSendEventConfirmed@PAGEOFF]
	b.ne	LBB14_32
; %bb.20:
Ltmp553:
Lloh527:
	adrp	x0, l__unnamed_cfstring_.768@PAGE
Lloh528:
	add	x0, x0, l__unnamed_cfstring_.768@PAGEOFF
	bl	_rl_log
Ltmp554:
	b	LBB14_53
LBB14_21:
Ltmp556:
Lloh529:
	adrp	x0, l__unnamed_cfstring_.727@PAGE
Lloh530:
	add	x0, x0, l__unnamed_cfstring_.727@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp557:
; %bb.22:
Ltmp559:
	mov	x20, x0
Lloh531:
	adrp	x0, l_.str.728@PAGE
Lloh532:
	add	x0, x0, l_.str.728@PAGEOFF
	bl	_rl_class
Ltmp560:
; %bb.23:
Ltmp562:
	mov	x19, x0
Lloh533:
	adrp	x0, l_.str.729@PAGE
Lloh534:
	add	x0, x0, l_.str.729@PAGEOFF
	bl	_rl_sel
Ltmp563:
; %bb.24:
	cbz	x20, LBB14_31
; %bb.25:
	cbz	x19, LBB14_31
; %bb.26:
	mov	x21, x0
	cbz	x0, LBB14_31
; %bb.27:
Lloh535:
	adrp	x8, _gSendEventAppClass@PAGE
	str	x19, [x8, _gSendEventAppClass@PAGEOFF]
Lloh536:
	adrp	x8, _gSendEventSelRemote@PAGE
	str	x21, [x8, _gSendEventSelRemote@PAGEOFF]
Ltmp567:
	stp	x19, x21, [sp]
Lloh537:
	adrp	x0, l_.str.733@PAGE
Lloh538:
	add	x0, x0, l_.str.733@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp568:
; %bb.28:
	cbz	x0, LBB14_37
; %bb.29:
Ltmp569:
	str	x0, [sp]
Lloh539:
	adrp	x0, l_.str.734@PAGE
Lloh540:
	add	x0, x0, l_.str.734@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp570:
; %bb.30:
	adrp	x8, _gSendEventOrigIMP@PAGE
	str	x0, [x8, _gSendEventOrigIMP@PAGEOFF]
	b	LBB14_38
LBB14_31:
Ltmp564:
Lloh541:
	adrp	x0, l__unnamed_cfstring_.732@PAGE
Lloh542:
	add	x0, x0, l__unnamed_cfstring_.732@PAGEOFF
	bl	_rl_log
Ltmp565:
	b	LBB14_53
LBB14_32:
Ltmp551:
	stp	x0, x8, [sp, #8]
	str	x19, [sp]
Lloh543:
	adrp	x0, l__unnamed_cfstring_.765@PAGE
Lloh544:
	add	x0, x0, l__unnamed_cfstring_.765@PAGEOFF
	bl	_rl_log
Ltmp552:
	b	LBB14_53
LBB14_33:
	mov	x20, #0                         ; =0x0
LBB14_34:
	cmp	x20, x21
	cset	w8, eq
	adrp	x9, _gSendEventConfirmed@PAGE
	strb	w8, [x9, _gSendEventConfirmed@PAGEOFF]
	b.ne	LBB14_36
; %bb.35:
Ltmp600:
Lloh545:
	adrp	x0, l__unnamed_cfstring_.762@PAGE
Lloh546:
	add	x0, x0, l__unnamed_cfstring_.762@PAGEOFF
	bl	_rl_log
Ltmp601:
	b	LBB14_53
LBB14_36:
	stlr	wzr, [x22]
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh547:
	adrp	x9, l__unnamed_cfstring_.756@PAGE
Lloh548:
	add	x9, x9, l__unnamed_cfstring_.756@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
Ltmp598:
	stp	x20, x21, [sp, #8]
	str	x19, [sp]
Lloh549:
	adrp	x0, l__unnamed_cfstring_.759@PAGE
Lloh550:
	add	x0, x0, l__unnamed_cfstring_.759@PAGEOFF
	bl	_rl_log
Ltmp599:
	b	LBB14_53
LBB14_37:
Lloh551:
	adrp	x8, _gSendEventOrigIMP@PAGE
Lloh552:
	ldr	x0, [x8, _gSendEventOrigIMP@PAGEOFF]
LBB14_38:
	cbz	x0, LBB14_48
; %bb.39:
	str	xzr, [sp, #40]
Lloh553:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.739@PAGE
Lloh554:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.739@PAGEOFF]
Ltmp571:
	adrp	x16, _tg_send_event_hook@PAGE
	add	x16, x16, _tg_send_event_hook@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #40
	mov	x0, x20
	bl	_MSHookMessageEx
Ltmp572:
; %bb.40:
	ldr	x8, [sp, #40]
	cbz	x8, LBB14_49
; %bb.41:
	adrp	x9, _gSendEventOrigFn@PAGE
	str	x8, [x9, _gSendEventOrigFn@PAGEOFF]
Ltmp573:
	stp	x19, x21, [sp]
Lloh555:
	adrp	x0, l_.str.733@PAGE
Lloh556:
	add	x0, x0, l_.str.733@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp574:
; %bb.42:
	adrp	x19, _gSendEventHookIMP@PAGE
	cbz	x0, LBB14_50
; %bb.43:
Ltmp575:
	str	x0, [sp]
Lloh557:
	adrp	x0, l_.str.734@PAGE
Lloh558:
	add	x0, x0, l_.str.734@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp576:
; %bb.44:
	str	x0, [x19, _gSendEventHookIMP@PAGEOFF]
	cbz	x0, LBB14_51
; %bb.45:
Lloh559:
	adrp	x8, _gSendEventOrigIMP@PAGE
Lloh560:
	ldr	x8, [x8, _gSendEventOrigIMP@PAGEOFF]
	cmp	x0, x8
	b.eq	LBB14_51
; %bb.46:
	mov	w9, #1                          ; =0x1
	strb	w9, [x22, _gSendEventInstalled@PAGEOFF]
Ltmp577:
	stp	x8, x0, [sp]
Lloh561:
	adrp	x0, l__unnamed_cfstring_.751@PAGE
Lloh562:
	add	x0, x0, l__unnamed_cfstring_.751@PAGEOFF
	bl	_rl_log
Ltmp578:
; %bb.47:
	ldrb	w8, [x22, _gSendEventInstalled@PAGEOFF]
	cmp	w8, #1
	b.eq	LBB14_7
	b	LBB14_53
LBB14_48:
Ltmp585:
Lloh563:
	adrp	x0, l__unnamed_cfstring_.737@PAGE
Lloh564:
	add	x0, x0, l__unnamed_cfstring_.737@PAGEOFF
	bl	_rl_log
Ltmp586:
	b	LBB14_53
LBB14_49:
Ltmp582:
Lloh565:
	adrp	x0, l__unnamed_cfstring_.742@PAGE
Lloh566:
	add	x0, x0, l__unnamed_cfstring_.742@PAGEOFF
	bl	_rl_log
Ltmp583:
	b	LBB14_53
LBB14_50:
	str	xzr, [x19, _gSendEventHookIMP@PAGEOFF]
LBB14_51:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh567:
	adrp	x9, l__unnamed_cfstring_.745@PAGE
Lloh568:
	add	x9, x9, l__unnamed_cfstring_.745@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
Lloh569:
	adrp	x8, _gSendEventOrigIMP@PAGE
Lloh570:
	ldr	x8, [x8, _gSendEventOrigIMP@PAGEOFF]
	ldr	x9, [x19, _gSendEventHookIMP@PAGEOFF]
Ltmp579:
	stp	x8, x9, [sp]
Lloh571:
	adrp	x0, l__unnamed_cfstring_.748@PAGE
Lloh572:
	add	x0, x0, l__unnamed_cfstring_.748@PAGEOFF
	bl	_rl_log
Ltmp580:
; %bb.52:
	str	xzr, [x19, _gSendEventHookIMP@PAGEOFF]
LBB14_53:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
LBB14_54:
Ltmp584:
	b	LBB14_66
LBB14_55:
Ltmp581:
	b	LBB14_66
LBB14_56:
Ltmp587:
	b	LBB14_66
LBB14_57:
Ltmp548:
	b	LBB14_66
LBB14_58:
Ltmp561:
	b	LBB14_66
LBB14_59:
Ltmp558:
	b	LBB14_66
LBB14_60:
Ltmp595:
	b	LBB14_66
LBB14_61:
Ltmp566:
	b	LBB14_66
LBB14_62:
Ltmp555:
	b	LBB14_66
LBB14_63:
Ltmp602:
	b	LBB14_66
LBB14_64:
Ltmp545:
	b	LBB14_66
LBB14_65:
Ltmp592:
LBB14_66:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB14_71
; %bb.67:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh573:
	adrp	x8, _gSendEventActive@PAGE
Lloh574:
	add	x8, x8, _gSendEventActive@PAGEOFF
	stlr	wzr, [x8]
Lloh575:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh576:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh577:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh578:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp603:
	str	x19, [sp]
Lloh579:
	adrp	x2, l__unnamed_cfstring_.771@PAGE
Lloh580:
	add	x2, x2, l__unnamed_cfstring_.771@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp604:
; %bb.68:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp605:
	str	x19, [sp]
Lloh581:
	adrp	x0, l__unnamed_cfstring_.774@PAGE
Lloh582:
	add	x0, x0, l__unnamed_cfstring_.774@PAGEOFF
	bl	_rl_log
Ltmp606:
; %bb.69:
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB14_53
LBB14_70:
Ltmp607:
	mov	x19, x0
	bl	_objc_end_catch
LBB14_71:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh494, Lloh495, Lloh496
	.loh AdrpLdrGotLdr	Lloh491, Lloh492, Lloh493
	.loh AdrpAdrp	Lloh503, Lloh504
	.loh AdrpAdrp	Lloh502, Lloh503
	.loh AdrpAdrp	Lloh501, Lloh502
	.loh AdrpAdrp	Lloh500, Lloh501
	.loh AdrpAdrp	Lloh499, Lloh500
	.loh AdrpAdd	Lloh497, Lloh498
	.loh AdrpAdd	Lloh509, Lloh510
	.loh AdrpLdr	Lloh507, Lloh508
	.loh AdrpAdd	Lloh505, Lloh506
	.loh AdrpAdd	Lloh511, Lloh512
	.loh AdrpAdd	Lloh513, Lloh514
	.loh AdrpAdd	Lloh515, Lloh516
	.loh AdrpAdd	Lloh517, Lloh518
	.loh AdrpAdd	Lloh519, Lloh520
	.loh AdrpAdd	Lloh521, Lloh522
	.loh AdrpAdd	Lloh523, Lloh524
	.loh AdrpAdd	Lloh525, Lloh526
	.loh AdrpAdd	Lloh527, Lloh528
	.loh AdrpAdd	Lloh529, Lloh530
	.loh AdrpAdd	Lloh531, Lloh532
	.loh AdrpAdd	Lloh533, Lloh534
	.loh AdrpAdd	Lloh537, Lloh538
	.loh AdrpAdrp	Lloh535, Lloh536
	.loh AdrpAdd	Lloh539, Lloh540
	.loh AdrpAdd	Lloh541, Lloh542
	.loh AdrpAdd	Lloh543, Lloh544
	.loh AdrpAdd	Lloh545, Lloh546
	.loh AdrpAdd	Lloh549, Lloh550
	.loh AdrpAdd	Lloh547, Lloh548
	.loh AdrpLdr	Lloh551, Lloh552
	.loh AdrpLdr	Lloh553, Lloh554
	.loh AdrpAdd	Lloh555, Lloh556
	.loh AdrpAdd	Lloh557, Lloh558
	.loh AdrpLdr	Lloh559, Lloh560
	.loh AdrpAdd	Lloh561, Lloh562
	.loh AdrpAdd	Lloh563, Lloh564
	.loh AdrpAdd	Lloh565, Lloh566
	.loh AdrpAdd	Lloh571, Lloh572
	.loh AdrpLdr	Lloh569, Lloh570
	.loh AdrpAdd	Lloh567, Lloh568
	.loh AdrpAdd	Lloh579, Lloh580
	.loh AdrpLdr	Lloh577, Lloh578
	.loh AdrpAdrp	Lloh575, Lloh577
	.loh AdrpLdr	Lloh575, Lloh576
	.loh AdrpAdd	Lloh573, Lloh574
	.loh AdrpAdd	Lloh581, Lloh582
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
	.uleb128 Ltmp588-Lfunc_begin11          ; >> Call Site 1 <<
	.uleb128 Ltmp591-Ltmp588                ;   Call between Ltmp588 and Ltmp591
	.uleb128 Ltmp592-Lfunc_begin11          ;     jumps to Ltmp592
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp593-Lfunc_begin11          ; >> Call Site 2 <<
	.uleb128 Ltmp594-Ltmp593                ;   Call between Ltmp593 and Ltmp594
	.uleb128 Ltmp595-Lfunc_begin11          ;     jumps to Ltmp595
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp596-Lfunc_begin11          ; >> Call Site 3 <<
	.uleb128 Ltmp597-Ltmp596                ;   Call between Ltmp596 and Ltmp597
	.uleb128 Ltmp602-Lfunc_begin11          ;     jumps to Ltmp602
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp541-Lfunc_begin11          ; >> Call Site 4 <<
	.uleb128 Ltmp544-Ltmp541                ;   Call between Ltmp541 and Ltmp544
	.uleb128 Ltmp545-Lfunc_begin11          ;     jumps to Ltmp545
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp546-Lfunc_begin11          ; >> Call Site 5 <<
	.uleb128 Ltmp547-Ltmp546                ;   Call between Ltmp546 and Ltmp547
	.uleb128 Ltmp548-Lfunc_begin11          ;     jumps to Ltmp548
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp549-Lfunc_begin11          ; >> Call Site 6 <<
	.uleb128 Ltmp554-Ltmp549                ;   Call between Ltmp549 and Ltmp554
	.uleb128 Ltmp555-Lfunc_begin11          ;     jumps to Ltmp555
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp556-Lfunc_begin11          ; >> Call Site 7 <<
	.uleb128 Ltmp557-Ltmp556                ;   Call between Ltmp556 and Ltmp557
	.uleb128 Ltmp558-Lfunc_begin11          ;     jumps to Ltmp558
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp559-Lfunc_begin11          ; >> Call Site 8 <<
	.uleb128 Ltmp560-Ltmp559                ;   Call between Ltmp559 and Ltmp560
	.uleb128 Ltmp561-Lfunc_begin11          ;     jumps to Ltmp561
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp562-Lfunc_begin11          ; >> Call Site 9 <<
	.uleb128 Ltmp563-Ltmp562                ;   Call between Ltmp562 and Ltmp563
	.uleb128 Ltmp566-Lfunc_begin11          ;     jumps to Ltmp566
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp567-Lfunc_begin11          ; >> Call Site 10 <<
	.uleb128 Ltmp570-Ltmp567                ;   Call between Ltmp567 and Ltmp570
	.uleb128 Ltmp587-Lfunc_begin11          ;     jumps to Ltmp587
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp564-Lfunc_begin11          ; >> Call Site 11 <<
	.uleb128 Ltmp565-Ltmp564                ;   Call between Ltmp564 and Ltmp565
	.uleb128 Ltmp566-Lfunc_begin11          ;     jumps to Ltmp566
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp551-Lfunc_begin11          ; >> Call Site 12 <<
	.uleb128 Ltmp552-Ltmp551                ;   Call between Ltmp551 and Ltmp552
	.uleb128 Ltmp555-Lfunc_begin11          ;     jumps to Ltmp555
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp600-Lfunc_begin11          ; >> Call Site 13 <<
	.uleb128 Ltmp601-Ltmp600                ;   Call between Ltmp600 and Ltmp601
	.uleb128 Ltmp602-Lfunc_begin11          ;     jumps to Ltmp602
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp601-Lfunc_begin11          ; >> Call Site 14 <<
	.uleb128 Ltmp598-Ltmp601                ;   Call between Ltmp601 and Ltmp598
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp598-Lfunc_begin11          ; >> Call Site 15 <<
	.uleb128 Ltmp599-Ltmp598                ;   Call between Ltmp598 and Ltmp599
	.uleb128 Ltmp602-Lfunc_begin11          ;     jumps to Ltmp602
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp571-Lfunc_begin11          ; >> Call Site 16 <<
	.uleb128 Ltmp572-Ltmp571                ;   Call between Ltmp571 and Ltmp572
	.uleb128 Ltmp584-Lfunc_begin11          ;     jumps to Ltmp584
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp573-Lfunc_begin11          ; >> Call Site 17 <<
	.uleb128 Ltmp578-Ltmp573                ;   Call between Ltmp573 and Ltmp578
	.uleb128 Ltmp581-Lfunc_begin11          ;     jumps to Ltmp581
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp585-Lfunc_begin11          ; >> Call Site 18 <<
	.uleb128 Ltmp586-Ltmp585                ;   Call between Ltmp585 and Ltmp586
	.uleb128 Ltmp587-Lfunc_begin11          ;     jumps to Ltmp587
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp582-Lfunc_begin11          ; >> Call Site 19 <<
	.uleb128 Ltmp583-Ltmp582                ;   Call between Ltmp582 and Ltmp583
	.uleb128 Ltmp584-Lfunc_begin11          ;     jumps to Ltmp584
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp583-Lfunc_begin11          ; >> Call Site 20 <<
	.uleb128 Ltmp579-Ltmp583                ;   Call between Ltmp583 and Ltmp579
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp579-Lfunc_begin11          ; >> Call Site 21 <<
	.uleb128 Ltmp580-Ltmp579                ;   Call between Ltmp579 and Ltmp580
	.uleb128 Ltmp581-Lfunc_begin11          ;     jumps to Ltmp581
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp580-Lfunc_begin11          ; >> Call Site 22 <<
	.uleb128 Ltmp603-Ltmp580                ;   Call between Ltmp580 and Ltmp603
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp603-Lfunc_begin11          ; >> Call Site 23 <<
	.uleb128 Ltmp604-Ltmp603                ;   Call between Ltmp603 and Ltmp604
	.uleb128 Ltmp607-Lfunc_begin11          ;     jumps to Ltmp607
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp604-Lfunc_begin11          ; >> Call Site 24 <<
	.uleb128 Ltmp605-Ltmp604                ;   Call between Ltmp604 and Ltmp605
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp605-Lfunc_begin11          ; >> Call Site 25 <<
	.uleb128 Ltmp606-Ltmp605                ;   Call between Ltmp605 and Ltmp606
	.uleb128 Ltmp607-Lfunc_begin11          ;     jumps to Ltmp607
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp606-Lfunc_begin11          ; >> Call Site 26 <<
	.uleb128 Lfunc_end11-Ltmp606            ;   Call between Ltmp606 and Lfunc_end11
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
Ltmp2212:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2212
Lttbase11:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __touchguard_start_recording_block_invoke
___touchguard_start_recording_block_invoke: ; @__touchguard_start_recording_block_invoke
Lfunc_begin12:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception12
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
Ltmp608:
Lloh583:
	adrp	x0, _gLock@PAGE
Lloh584:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp609:
; %bb.1:
	adrp	x8, _gState@PAGE+2380
	ldrb	w8, [x8, _gState@PAGEOFF+2380]
	cmp	w8, #1
	b.ne	LBB15_3
; %bb.2:
Lloh585:
	adrp	x8, _gState@PAGE+2384
Lloh586:
	ldr	w8, [x8, _gState@PAGEOFF+2384]
	ldr	w9, [x19, #40]
	cmp	w8, w9
	cset	w20, eq
	b	LBB15_4
LBB15_3:
	mov	w20, #0                         ; =0x0
LBB15_4:
Ltmp610:
Lloh587:
	adrp	x0, _gLock@PAGE
Lloh588:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp611:
; %bb.5:
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	and	w8, w20, w8
	cmp	w8, #1
	b.ne	LBB15_8
; %bb.6:
	ldr	d0, [x19, #32]
Ltmp612:
	str	d0, [sp]
Lloh589:
	adrp	x0, l__unnamed_cfstring_.42@PAGE
Lloh590:
	add	x0, x0, l__unnamed_cfstring_.42@PAGEOFF
	bl	_rl_log
Ltmp613:
; %bb.7:
Ltmp614:
	mov	w0, #1                          ; =0x1
	bl	_touchguard_stop_recording
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp615:
LBB15_8:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB15_9:
Ltmp616:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB15_14
; %bb.10:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh591:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh592:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh593:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh594:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp617:
	str	x19, [sp]
Lloh595:
	adrp	x2, l__unnamed_cfstring_.45@PAGE
Lloh596:
	add	x2, x2, l__unnamed_cfstring_.45@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp618:
; %bb.11:
Ltmp619:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp620:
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
	tbz	x16, #62, Ltmp2213
	brk	#0xc471
Ltmp2213:
	b	_objc_end_catch
LBB15_13:
Ltmp621:
	mov	x19, x0
	bl	_objc_end_catch
LBB15_14:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh583, Lloh584
	.loh AdrpLdr	Lloh585, Lloh586
	.loh AdrpAdd	Lloh587, Lloh588
	.loh AdrpAdd	Lloh589, Lloh590
	.loh AdrpAdd	Lloh595, Lloh596
	.loh AdrpLdr	Lloh593, Lloh594
	.loh AdrpAdrp	Lloh591, Lloh593
	.loh AdrpLdr	Lloh591, Lloh592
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
	.uleb128 Ltmp608-Lfunc_begin12          ; >> Call Site 1 <<
	.uleb128 Ltmp615-Ltmp608                ;   Call between Ltmp608 and Ltmp615
	.uleb128 Ltmp616-Lfunc_begin12          ;     jumps to Ltmp616
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp615-Lfunc_begin12          ; >> Call Site 2 <<
	.uleb128 Ltmp617-Ltmp615                ;   Call between Ltmp615 and Ltmp617
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp617-Lfunc_begin12          ; >> Call Site 3 <<
	.uleb128 Ltmp620-Ltmp617                ;   Call between Ltmp617 and Ltmp620
	.uleb128 Ltmp621-Lfunc_begin12          ;     jumps to Ltmp621
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp620-Lfunc_begin12          ; >> Call Site 4 <<
	.uleb128 Lfunc_end12-Ltmp620            ;   Call between Ltmp620 and Lfunc_end12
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
Ltmp2214:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2214
Lttbase12:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_stop_recording      ; -- Begin function touchguard_stop_recording
	.p2align	2
_touchguard_stop_recording:             ; @touchguard_stop_recording
Lfunc_begin13:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception13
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
	sub	sp, sp, #3360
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
Lloh597:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh598:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh599:
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB16_11
; %bb.1:
Ltmp622:
	mov	x23, x0
	bl	_tg_check_failures
Ltmp623:
; %bb.2:
Ltmp624:
	bl	_tg_drop_stale_window_if_needed
Ltmp625:
; %bb.3:
Ltmp626:
	mov	w0, #0                          ; =0x0
	bl	_tg_send_event_set_active
Ltmp627:
; %bb.4:
Ltmp629:
Lloh600:
	adrp	x0, _gLock@PAGE
Lloh601:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp630:
; %bb.5:
Lloh602:
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Lloh603:
	adrp	x8, _gState@PAGE+2376
Lloh604:
	add	x8, x8, _gState@PAGEOFF+2376
	ldrb	w25, [x8, #4]
	strb	wzr, [x8, #4]
	ldr	w9, [x8, #8]
	add	w9, w9, #1
	str	w9, [x8, #8]
	ldr	w8, [x8]
	cmp	w8, #2
	b.ne	LBB16_7
; %bb.6:
	adrp	x8, _gState@PAGE+2376
	str	wzr, [x8, _gState@PAGEOFF+2376]
LBB16_7:
	str	xzr, [sp, #216]                 ; 8-byte Folded Spill
	mov	x22, #0                         ; =0x0
Lloh605:
	adrp	x8, _gState@PAGE+2408
Lloh606:
	add	x8, x8, _gState@PAGEOFF+2408
	ldp	d0, d11, [x8]
	str	d0, [sp, #200]                  ; 8-byte Folded Spill
	adrp	x24, _gPointCount@PAGE
	ldp	d1, d0, [x8, #64]
	stp	d0, d1, [sp, #176]              ; 16-byte Folded Spill
	ldp	d1, d0, [x8, #88]
	stp	d0, d1, [sp, #160]              ; 16-byte Folded Spill
	ldp	d0, d12, [x8, #104]
	str	d0, [sp, #152]                  ; 8-byte Folded Spill
	ldp	d13, d15, [x8, #120]
	ldr	d14, [x8, #136]
	ldr	w19, [x24, _gPointCount@PAGEOFF]
	cmp	w19, #1
	b.lt	LBB16_13
; %bb.8:
Lloh607:
	adrp	x8, _gPoints@PAGE
Lloh608:
	ldr	x21, [x8, _gPoints@PAGEOFF]
	cbz	x21, LBB16_13
; %bb.9:
	lsl	x20, x19, #4
	mov	x0, x20
	bl	_malloc
	mov	x22, x0
	cbz	x0, LBB16_12
; %bb.10:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	_memcpy
                                        ; kill: def $w19 killed $w19 killed $x19 def $x19
	str	x19, [sp, #216]                 ; 8-byte Folded Spill
	b	LBB16_13
LBB16_11:
Lloh609:
	adrp	x23, l__unnamed_nsdictionary_@PAGE
Lloh610:
	add	x23, x23, l__unnamed_nsdictionary_@PAGEOFF
	b	LBB16_73
LBB16_12:
	str	xzr, [sp, #216]                 ; 8-byte Folded Spill
LBB16_13:
	str	wzr, [x24, _gPointCount@PAGEOFF]
Lloh611:
	adrp	x8, _gState@PAGE+2
Lloh612:
	add	x8, x8, _gState@PAGEOFF+2
	ldur	d8, [x8, #14]
	ldur	d10, [x8, #22]
	ldur	d9, [x8, #30]
	ldrb	w8, [x8]
	str	x8, [sp, #208]                  ; 8-byte Folded Spill
Ltmp632:
Lloh613:
	adrp	x0, _gLock@PAGE
Lloh614:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp633:
; %bb.14:
	add	x0, sp, #2704
	mov	w1, #640                        ; =0x280
	bl	_bzero
	mov	w21, #0                         ; =0x0
	cbz	w23, LBB16_22
; %bb.15:
	cbz	x22, LBB16_22
; %bb.16:
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
	cbz	w8, LBB16_22
; %bb.17:
	fcvtzs	w2, d10
Ltmp635:
	add	x4, sp, #2704
	mov	x0, x22
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
                                        ; kill: def $w1 killed $w1 killed $x1
	mov.16b	v0, v8
	mov	w3, #16                         ; =0x10
	mov	w5, #16                         ; =0x10
	bl	_tg_cluster_points
Ltmp636:
; %bb.18:
	mov	x21, x0
	cmp	w0, #1
	b.lt	LBB16_23
; %bb.19:
	mov	w19, w21
	add	x8, sp, #2704
	add	x24, x8, #32
	mov	x8, #4639833516098453504        ; =0x4064000000000000
	fmov	d10, x8
LBB16_20:                               ; =>This Inner Loop Header: Depth=1
	ldur	d0, [x24, #-8]
Ltmp638:
	fmov	d2, #6.00000000
	mov.16b	v1, v9
	mov.16b	v3, v10
	bl	_tg_candidate_radius
Ltmp639:
; %bb.21:                               ;   in Loop: Header=BB16_20 Depth=1
	str	d0, [x24], #40
	subs	x19, x19, #1
	b.ne	LBB16_20
LBB16_22:
	cbz	x22, LBB16_24
LBB16_23:
	mov	x0, x22
	bl	_free
LBB16_24:
	fcvtzs	w22, d11
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
	cmp	w8, #0
	csinc	w8, w25, wzr, eq
	cbz	w23, LBB16_40
; %bb.25:
	cbz	w8, LBB16_40
; %bb.26:
Lloh615:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.62@PAGE
Lloh616:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.62@PAGEOFF]
Lloh617:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh618:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
Ltmp647:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp648:
; %bb.27:
	mov	x23, x0
Lloh619:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh620:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
Ltmp649:
	bl	_objc_msgSend
Ltmp650:
; %bb.28:
Ltmp651:
	mov.16b	v10, v0
	mov	x0, x23
	bl	_objc_release
Ltmp652:
; %bb.29:
Ltmp653:
Lloh621:
	adrp	x0, _gLock@PAGE
Lloh622:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp654:
; %bb.30:
	mov	w8, #40                         ; =0x28
	smull	x2, w21, w8
Lloh623:
	adrp	x27, _gState@PAGE+1584
Lloh624:
	add	x27, x27, _gState@PAGEOFF+1584
	add	x1, sp, #2704
	mov	x0, x27
	mov	w3, #1000                       ; =0x3e8
	bl	___memcpy_chk
	mov	w20, #0                         ; =0x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x27, #640]
	stp	q0, q0, [x27, #672]
	stp	q0, q0, [x27, #704]
	stp	q0, q0, [x27, #736]
	str	w21, [x27, #768]
	str	d10, [x27, #776]
	ldp	x8, x9, [sp, #208]              ; 16-byte Folded Reload
	str	w9, [x27, #784]
	str	wzr, [x27, #788]
	cbz	w8, LBB16_34
; %bb.31:
	cmp	w21, #1
	b.lt	LBB16_34
; %bb.32:
Ltmp655:
Lloh625:
	adrp	x2, _gState@PAGE+2224
Lloh626:
	add	x2, x2, _gState@PAGEOFF+2224
	add	x0, sp, #2704
	add	x3, x2, #64
	mov	x1, x21
	mov.16b	v0, v9
	mov.16b	v1, v8
	bl	_tg_merge_candidates_locked
Ltmp656:
; %bb.33:
	mov	x20, x0
	adrp	x8, _gState@PAGE+2372
	str	w0, [x8, _gState@PAGEOFF+2372]
LBB16_34:
	adrp	x19, _gState@PAGE+1576
	ldr	w8, [x19, _gState@PAGEOFF+1576]
	str	w8, [sp, #196]                  ; 4-byte Folded Spill
Ltmp657:
Lloh627:
	adrp	x0, _gLock@PAGE
Lloh628:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp658:
; %bb.35:
Ltmp660:
Lloh629:
	adrp	x0, _gLock@PAGE
Lloh630:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp661:
; %bb.36:
	ldr	w8, [x19, _gState@PAGEOFF+1576]
	cmp	w8, #64
	mov	w9, #64                         ; =0x40
	csel	w19, w8, w9, lt
	cmp	w8, #0
	b.le	LBB16_38
; %bb.37:
	add	w8, w19, w19, lsl #1
	lsl	w2, w8, #3
Lloh631:
	adrp	x1, _gState@PAGE+40
Lloh632:
	add	x1, x1, _gState@PAGEOFF+40
	add	x0, sp, #1168
	mov	w3, #1536                       ; =0x600
	bl	___memcpy_chk
LBB16_38:
Lloh633:
	adrp	x8, _gState@PAGE+2352
Lloh634:
	ldr	w26, [x8, _gState@PAGEOFF+2352]
	cmp	w26, #1
	b.lt	LBB16_45
; %bb.39:
	add	x8, x26, x26, lsl #2
	lsl	x2, x8, #3
	add	x0, sp, #528
	mov	x1, x27
	mov	w3, #640                        ; =0x280
	bl	___memcpy_chk
	lsl	x24, x26, #2
	add	x0, sp, #464
	add	x1, x27, #640
	mov	x2, x24
	mov	w3, #64                         ; =0x40
	bl	___memcpy_chk
	add	x0, sp, #400
	add	x1, x27, #704
	mov	x2, x24
	mov	w3, #64                         ; =0x40
	bl	___memcpy_chk
	b	LBB16_46
LBB16_40:
	cbz	w25, LBB16_42
; %bb.41:
Ltmp641:
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
                                        ; kill: def $w8 killed $w8 killed $x8 def $x8
	stp	x8, x22, [sp]
Lloh635:
	adrp	x0, l__unnamed_cfstring_.83@PAGE
Lloh636:
	add	x0, x0, l__unnamed_cfstring_.83@PAGEOFF
	bl	_rl_log
Ltmp642:
LBB16_42:
Ltmp643:
Lloh637:
	adrp	x0, _gLock@PAGE
Lloh638:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp644:
; %bb.43:
Lloh639:
	adrp	x8, _gState@PAGE+1576
Lloh640:
	add	x8, x8, _gState@PAGEOFF+1576
	ldr	w9, [x8]
	str	w9, [sp, #196]                  ; 4-byte Folded Spill
	ldr	w8, [x8, #776]
	cmp	w23, #0
	csel	w21, w8, w21, ne
Ltmp645:
Lloh641:
	adrp	x0, _gLock@PAGE
Lloh642:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp646:
; %bb.44:
	mov	w23, #0                         ; =0x0
	b	LBB16_57
LBB16_45:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #496]
	stp	q0, q0, [sp, #464]
	stp	q0, q0, [sp, #400]
	stp	q0, q0, [sp, #432]
LBB16_46:
Lloh643:
	adrp	x8, _gState@PAGE+2360
Lloh644:
	add	x8, x8, _gState@PAGEOFF+2360
	ldr	d8, [x8]
	ldp	w28, w23, [x8, #8]
Ltmp662:
Lloh645:
	adrp	x0, _gLock@PAGE
Lloh646:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp663:
; %bb.47:
Ltmp664:
	add	x0, sp, #1168
	mov	x1, x19
	bl	_tg_circles_json
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp665:
; %bb.48:
Ltmp666:
	mov	x24, x0
Lloh647:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh648:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh649:
	adrp	x1, l__unnamed_cfstring_.69@PAGE
Lloh650:
	add	x1, x1, l__unnamed_cfstring_.69@PAGEOFF
	mov	x2, x24
	bl	_prefs_set
Ltmp667:
; %bb.49:
Ltmp668:
	mov	x0, x24
	bl	_objc_release
Ltmp669:
; %bb.50:
Ltmp670:
	add	x0, sp, #528
	add	x1, sp, #464
	add	x2, sp, #400
	mov	x3, x26
	mov.16b	v0, v8
	mov	x4, x28
	mov	x5, x23
	bl	_tg_detect_json
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp671:
; %bb.51:
Ltmp672:
	mov	x24, x0
Lloh651:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh652:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh653:
	adrp	x1, l__unnamed_cfstring_.72@PAGE
Lloh654:
	add	x1, x1, l__unnamed_cfstring_.72@PAGEOFF
	mov	x2, x24
	bl	_prefs_set
Ltmp673:
; %bb.52:
Ltmp674:
	mov	x0, x24
	bl	_objc_release
Ltmp675:
; %bb.53:
	str	x23, [sp, #120]                 ; 8-byte Folded Spill
	stp	w21, w20, [sp, #128]            ; 8-byte Folded Spill
	mov	x21, x19
	str	x22, [sp, #136]                 ; 8-byte Folded Spill
	str	w25, [sp, #148]                 ; 4-byte Folded Spill
	mov	x9, #0                          ; =0x0
	bic	w24, w26, w26, asr #31
	add	x8, sp, #528
	add	x8, x8, #16
	add	x19, sp, #464
	add	x22, sp, #400
Lloh655:
	adrp	x23, l_.str.76@PAGE
Lloh656:
	add	x23, x23, l_.str.76@PAGEOFF
Lloh657:
	adrp	x25, l_.str.77@PAGE
Lloh658:
	add	x25, x25, l_.str.77@PAGEOFF
Lloh659:
	adrp	x28, l__unnamed_cfstring_.75@PAGE
Lloh660:
	add	x28, x28, l__unnamed_cfstring_.75@PAGEOFF
LBB16_54:                               ; =>This Inner Loop Header: Depth=1
	cmp	x24, x9
	b.eq	LBB16_56
; %bb.55:                               ;   in Loop: Header=BB16_54 Depth=1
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
Ltmp676:
	stp	x10, x9, [sp, #48]
	stp	d1, d2, [sp, #32]
	str	q0, [sp, #16]
	stp	x27, x8, [sp]
	mov	x0, x28
	bl	_rl_log
Ltmp677:
	mov	x8, x20
	mov	x9, x27
	b	LBB16_54
LBB16_56:
	fcvtzs	w8, d15
Ltmp679:
	stp	d13, d12, [sp, #104]
	ldp	d1, d2, [sp, #152]              ; 16-byte Folded Reload
	stp	d14, d1, [sp, #88]
	ldp	d1, d3, [sp, #168]              ; 16-byte Folded Reload
	stp	d1, d2, [sp, #72]
	ldr	d0, [sp, #184]                  ; 8-byte Folded Reload
	stp	d0, d3, [sp, #56]
	ldr	x9, [sp, #208]                  ; 8-byte Folded Reload
	stp	x21, x9, [sp, #40]
	ldr	x9, [sp, #120]                  ; 8-byte Folded Reload
	stp	x26, x9, [sp, #24]
Lloh661:
	adrp	x0, l__unnamed_cfstring_.80@PAGE
Lloh662:
	add	x0, x0, l__unnamed_cfstring_.80@PAGEOFF
	ldr	x22, [sp, #136]                 ; 8-byte Folded Reload
	stp	x22, x8, [sp, #8]
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
	str	x8, [sp]
	bl	_rl_log
Ltmp680:
	ldr	w25, [sp, #148]                 ; 4-byte Folded Reload
	ldp	w21, w23, [sp, #128]            ; 8-byte Folded Reload
LBB16_57:
Ltmp682:
	mov	w0, #0                          ; =0x0
	bl	_tg_apply_state
Ltmp683:
; %bb.58:
Lloh663:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh664:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh665:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh666:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh667:
	adrp	x10, l__unnamed_cfstring_.86@PAGE
Lloh668:
	add	x10, x10, l__unnamed_cfstring_.86@PAGEOFF
	stp	x8, x10, [sp, #256]
Lloh669:
	adrp	x8, ___kCFBooleanFalse@GOTPAGE
Lloh670:
	ldr	x8, [x8, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh671:
	adrp	x10, l__unnamed_cfstring_.89@PAGE
Lloh672:
	add	x10, x10, l__unnamed_cfstring_.89@PAGEOFF
	stp	x9, x8, [sp, #328]
	str	x10, [sp, #272]
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh673:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh674:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.92@PAGEOFF]
Ltmp684:
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp685:
; %bb.59:
	mov	x19, x0
	str	x0, [sp, #344]
Lloh675:
	adrp	x8, l__unnamed_cfstring_.95@PAGE
Lloh676:
	add	x8, x8, l__unnamed_cfstring_.95@PAGEOFF
	str	x8, [sp, #280]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh677:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh678:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Ltmp686:
	mov	x1, x26
	ldr	x2, [sp, #216]                  ; 8-byte Folded Reload
                                        ; kill: def $w2 killed $w2 killed $x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp687:
; %bb.60:
	mov	x20, x0
	str	x0, [sp, #352]
Lloh679:
	adrp	x8, l__unnamed_cfstring_.100@PAGE
Lloh680:
	add	x8, x8, l__unnamed_cfstring_.100@PAGEOFF
	str	x8, [sp, #288]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp688:
	mov	x1, x26
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp689:
; %bb.61:
	mov	x22, x0
	str	x0, [sp, #360]
Lloh681:
	adrp	x8, l__unnamed_cfstring_.103@PAGE
Lloh682:
	add	x8, x8, l__unnamed_cfstring_.103@PAGEOFF
	str	x8, [sp, #296]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp690:
	mov	x1, x26
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp691:
; %bb.62:
	mov	x21, x0
	str	x0, [sp, #368]
Lloh683:
	adrp	x8, l__unnamed_cfstring_.106@PAGE
Lloh684:
	add	x8, x8, l__unnamed_cfstring_.106@PAGEOFF
	str	x8, [sp, #304]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp692:
	mov	x1, x26
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp693:
; %bb.63:
	mov	x25, x0
	str	x0, [sp, #376]
Lloh685:
	adrp	x8, l__unnamed_cfstring_.109@PAGE
Lloh686:
	add	x8, x8, l__unnamed_cfstring_.109@PAGEOFF
	str	x8, [sp, #312]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp694:
	mov	x1, x26
	ldr	w2, [sp, #196]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp695:
; %bb.64:
	mov	x24, x0
	str	x0, [sp, #384]
Lloh687:
	adrp	x8, l__unnamed_cfstring_.112@PAGE
Lloh688:
	add	x8, x8, l__unnamed_cfstring_.112@PAGEOFF
	str	x8, [sp, #320]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [sp, #200]                  ; 8-byte Folded Reload
	fcvtzs	x2, d0
Lloh689:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.114@PAGE
Lloh690:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.114@PAGEOFF]
Ltmp696:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp697:
; %bb.65:
	mov	x26, x0
	str	x0, [sp, #392]
Lloh691:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh692:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh693:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh694:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp698:
	add	x2, sp, #328
	add	x3, sp, #256
	mov	w4, #9                          ; =0x9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp699:
; %bb.66:
Ltmp716:
	mov	x23, x0
	mov	x0, x26
	bl	_objc_release
Ltmp717:
; %bb.67:
Ltmp718:
	mov	x0, x24
	bl	_objc_release
Ltmp719:
; %bb.68:
Ltmp720:
	mov	x0, x25
	bl	_objc_release
Ltmp721:
; %bb.69:
Ltmp722:
	mov	x0, x21
	bl	_objc_release
Ltmp723:
; %bb.70:
Ltmp724:
	mov	x0, x22
	bl	_objc_release
Ltmp725:
; %bb.71:
Ltmp726:
	mov	x0, x20
	bl	_objc_release
Ltmp727:
; %bb.72:
Ltmp728:
	mov	x0, x19
	bl	_objc_release
Ltmp729:
LBB16_73:
	ldur	x8, [x29, #-160]
Lloh695:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh696:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh697:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB16_75
; %bb.74:
	mov	x0, x23
	add	sp, sp, #3360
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
	tbz	x16, #62, Ltmp2215
	brk	#0xc471
Ltmp2215:
	b	_objc_autoreleaseReturnValue
LBB16_75:
	bl	___stack_chk_fail
LBB16_76:
Ltmp637:
	b	LBB16_86
LBB16_77:
Ltmp634:
	b	LBB16_86
LBB16_78:
Ltmp631:
	b	LBB16_86
LBB16_79:
Ltmp659:
	b	LBB16_84
LBB16_80:
Ltmp628:
	mov	x19, x0
	cbnz	w1, LBB16_87
	b	LBB16_98
LBB16_81:
Ltmp681:
	b	LBB16_84
LBB16_82:
Ltmp640:
	b	LBB16_86
LBB16_83:
Ltmp700:
LBB16_84:
	mov	x19, x0
	b	LBB16_87
LBB16_85:
Ltmp678:
LBB16_86:
	mov	x19, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
LBB16_87:
	cmp	w1, #1
	b.ne	LBB16_98
; %bb.88:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh698:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh699:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp701:
	str	x19, [sp]
Lloh700:
	adrp	x2, l__unnamed_cfstring_.120@PAGE
Lloh701:
	add	x2, x2, l__unnamed_cfstring_.120@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp702:
; %bb.89:
Ltmp703:
	mov	x21, x0
	bl	_tg_enter_failsafe
Ltmp704:
; %bb.90:
Ltmp705:
	mov	x0, x21
	bl	_objc_release
Ltmp706:
; %bb.91:
Lloh702:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh703:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh704:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh705:
	ldr	x10, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh706:
	adrp	x9, l__unnamed_cfstring_.60@PAGE
Lloh707:
	add	x9, x9, l__unnamed_cfstring_.60@PAGEOFF
	str	x8, [sp, #224]
	stp	x9, x10, [sp, #232]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp707:
	str	x19, [sp]
Lloh708:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh709:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp708:
; %bb.92:
	mov	x20, x0
	str	x0, [sp, #248]
Lloh710:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh711:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh712:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh713:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp709:
	add	x2, sp, #240
	add	x3, sp, #224
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp710:
; %bb.93:
Ltmp712:
	mov	x23, x0
	mov	x0, x20
	bl	_objc_release
Ltmp713:
; %bb.94:
Ltmp714:
	mov	x0, x19
	bl	_objc_release
Ltmp715:
; %bb.95:
	bl	_objc_end_catch
	b	LBB16_73
LBB16_96:
Ltmp711:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB16_98
LBB16_97:
Ltmp730:
	mov	x19, x0
LBB16_98:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh597, Lloh598, Lloh599
	.loh AdrpAdd	Lloh600, Lloh601
	.loh AdrpAdd	Lloh603, Lloh604
	.loh AdrpAdrp	Lloh602, Lloh603
	.loh AdrpAdd	Lloh605, Lloh606
	.loh AdrpLdr	Lloh607, Lloh608
	.loh AdrpAdd	Lloh609, Lloh610
	.loh AdrpAdd	Lloh613, Lloh614
	.loh AdrpAdd	Lloh611, Lloh612
	.loh AdrpLdr	Lloh617, Lloh618
	.loh AdrpAdrp	Lloh615, Lloh617
	.loh AdrpLdr	Lloh615, Lloh616
	.loh AdrpLdr	Lloh619, Lloh620
	.loh AdrpAdd	Lloh621, Lloh622
	.loh AdrpAdd	Lloh623, Lloh624
	.loh AdrpAdd	Lloh625, Lloh626
	.loh AdrpAdd	Lloh627, Lloh628
	.loh AdrpAdd	Lloh629, Lloh630
	.loh AdrpAdd	Lloh631, Lloh632
	.loh AdrpLdr	Lloh633, Lloh634
	.loh AdrpAdd	Lloh635, Lloh636
	.loh AdrpAdd	Lloh637, Lloh638
	.loh AdrpAdd	Lloh641, Lloh642
	.loh AdrpAdd	Lloh639, Lloh640
	.loh AdrpAdd	Lloh645, Lloh646
	.loh AdrpAdd	Lloh643, Lloh644
	.loh AdrpAdd	Lloh649, Lloh650
	.loh AdrpAdd	Lloh647, Lloh648
	.loh AdrpAdd	Lloh653, Lloh654
	.loh AdrpAdd	Lloh651, Lloh652
	.loh AdrpAdd	Lloh659, Lloh660
	.loh AdrpAdd	Lloh657, Lloh658
	.loh AdrpAdd	Lloh655, Lloh656
	.loh AdrpAdd	Lloh661, Lloh662
	.loh AdrpLdr	Lloh673, Lloh674
	.loh AdrpAdd	Lloh671, Lloh672
	.loh AdrpLdrGot	Lloh669, Lloh670
	.loh AdrpAdd	Lloh667, Lloh668
	.loh AdrpLdrGot	Lloh665, Lloh666
	.loh AdrpAdd	Lloh663, Lloh664
	.loh AdrpLdr	Lloh677, Lloh678
	.loh AdrpAdd	Lloh675, Lloh676
	.loh AdrpAdd	Lloh679, Lloh680
	.loh AdrpAdd	Lloh681, Lloh682
	.loh AdrpAdd	Lloh683, Lloh684
	.loh AdrpAdd	Lloh685, Lloh686
	.loh AdrpLdr	Lloh689, Lloh690
	.loh AdrpAdd	Lloh687, Lloh688
	.loh AdrpLdr	Lloh693, Lloh694
	.loh AdrpAdrp	Lloh691, Lloh693
	.loh AdrpLdr	Lloh691, Lloh692
	.loh AdrpLdrGotLdr	Lloh695, Lloh696, Lloh697
	.loh AdrpAdd	Lloh700, Lloh701
	.loh AdrpLdr	Lloh698, Lloh699
	.loh AdrpAdd	Lloh708, Lloh709
	.loh AdrpAdd	Lloh706, Lloh707
	.loh AdrpAdrp	Lloh704, Lloh706
	.loh AdrpLdrGot	Lloh704, Lloh705
	.loh AdrpAdd	Lloh702, Lloh703
	.loh AdrpLdr	Lloh712, Lloh713
	.loh AdrpAdrp	Lloh710, Lloh712
	.loh AdrpLdr	Lloh710, Lloh711
Lfunc_end13:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table16:
Lexception13:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase13-Lttbaseref13
Lttbaseref13:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end13-Lcst_begin13
Lcst_begin13:
	.uleb128 Ltmp622-Lfunc_begin13          ; >> Call Site 1 <<
	.uleb128 Ltmp627-Ltmp622                ;   Call between Ltmp622 and Ltmp627
	.uleb128 Ltmp628-Lfunc_begin13          ;     jumps to Ltmp628
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp629-Lfunc_begin13          ; >> Call Site 2 <<
	.uleb128 Ltmp630-Ltmp629                ;   Call between Ltmp629 and Ltmp630
	.uleb128 Ltmp631-Lfunc_begin13          ;     jumps to Ltmp631
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp630-Lfunc_begin13          ; >> Call Site 3 <<
	.uleb128 Ltmp632-Ltmp630                ;   Call between Ltmp630 and Ltmp632
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp632-Lfunc_begin13          ; >> Call Site 4 <<
	.uleb128 Ltmp633-Ltmp632                ;   Call between Ltmp632 and Ltmp633
	.uleb128 Ltmp634-Lfunc_begin13          ;     jumps to Ltmp634
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp633-Lfunc_begin13          ; >> Call Site 5 <<
	.uleb128 Ltmp635-Ltmp633                ;   Call between Ltmp633 and Ltmp635
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp635-Lfunc_begin13          ; >> Call Site 6 <<
	.uleb128 Ltmp636-Ltmp635                ;   Call between Ltmp635 and Ltmp636
	.uleb128 Ltmp637-Lfunc_begin13          ;     jumps to Ltmp637
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp638-Lfunc_begin13          ; >> Call Site 7 <<
	.uleb128 Ltmp639-Ltmp638                ;   Call between Ltmp638 and Ltmp639
	.uleb128 Ltmp640-Lfunc_begin13          ;     jumps to Ltmp640
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp647-Lfunc_begin13          ; >> Call Site 8 <<
	.uleb128 Ltmp650-Ltmp647                ;   Call between Ltmp647 and Ltmp650
	.uleb128 Ltmp659-Lfunc_begin13          ;     jumps to Ltmp659
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp651-Lfunc_begin13          ; >> Call Site 9 <<
	.uleb128 Ltmp652-Ltmp651                ;   Call between Ltmp651 and Ltmp652
	.uleb128 Ltmp730-Lfunc_begin13          ;     jumps to Ltmp730
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp653-Lfunc_begin13          ; >> Call Site 10 <<
	.uleb128 Ltmp658-Ltmp653                ;   Call between Ltmp653 and Ltmp658
	.uleb128 Ltmp659-Lfunc_begin13          ;     jumps to Ltmp659
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp660-Lfunc_begin13          ; >> Call Site 11 <<
	.uleb128 Ltmp661-Ltmp660                ;   Call between Ltmp660 and Ltmp661
	.uleb128 Ltmp681-Lfunc_begin13          ;     jumps to Ltmp681
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp641-Lfunc_begin13          ; >> Call Site 12 <<
	.uleb128 Ltmp646-Ltmp641                ;   Call between Ltmp641 and Ltmp646
	.uleb128 Ltmp700-Lfunc_begin13          ;     jumps to Ltmp700
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp662-Lfunc_begin13          ; >> Call Site 13 <<
	.uleb128 Ltmp667-Ltmp662                ;   Call between Ltmp662 and Ltmp667
	.uleb128 Ltmp681-Lfunc_begin13          ;     jumps to Ltmp681
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp668-Lfunc_begin13          ; >> Call Site 14 <<
	.uleb128 Ltmp669-Ltmp668                ;   Call between Ltmp668 and Ltmp669
	.uleb128 Ltmp730-Lfunc_begin13          ;     jumps to Ltmp730
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp670-Lfunc_begin13          ; >> Call Site 15 <<
	.uleb128 Ltmp673-Ltmp670                ;   Call between Ltmp670 and Ltmp673
	.uleb128 Ltmp681-Lfunc_begin13          ;     jumps to Ltmp681
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp674-Lfunc_begin13          ; >> Call Site 16 <<
	.uleb128 Ltmp675-Ltmp674                ;   Call between Ltmp674 and Ltmp675
	.uleb128 Ltmp730-Lfunc_begin13          ;     jumps to Ltmp730
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp676-Lfunc_begin13          ; >> Call Site 17 <<
	.uleb128 Ltmp677-Ltmp676                ;   Call between Ltmp676 and Ltmp677
	.uleb128 Ltmp678-Lfunc_begin13          ;     jumps to Ltmp678
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp679-Lfunc_begin13          ; >> Call Site 18 <<
	.uleb128 Ltmp680-Ltmp679                ;   Call between Ltmp679 and Ltmp680
	.uleb128 Ltmp681-Lfunc_begin13          ;     jumps to Ltmp681
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp682-Lfunc_begin13          ; >> Call Site 19 <<
	.uleb128 Ltmp699-Ltmp682                ;   Call between Ltmp682 and Ltmp699
	.uleb128 Ltmp700-Lfunc_begin13          ;     jumps to Ltmp700
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp716-Lfunc_begin13          ; >> Call Site 20 <<
	.uleb128 Ltmp729-Ltmp716                ;   Call between Ltmp716 and Ltmp729
	.uleb128 Ltmp730-Lfunc_begin13          ;     jumps to Ltmp730
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp729-Lfunc_begin13          ; >> Call Site 21 <<
	.uleb128 Ltmp701-Ltmp729                ;   Call between Ltmp729 and Ltmp701
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp701-Lfunc_begin13          ; >> Call Site 22 <<
	.uleb128 Ltmp704-Ltmp701                ;   Call between Ltmp701 and Ltmp704
	.uleb128 Ltmp711-Lfunc_begin13          ;     jumps to Ltmp711
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp705-Lfunc_begin13          ; >> Call Site 23 <<
	.uleb128 Ltmp706-Ltmp705                ;   Call between Ltmp705 and Ltmp706
	.uleb128 Ltmp730-Lfunc_begin13          ;     jumps to Ltmp730
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp707-Lfunc_begin13          ; >> Call Site 24 <<
	.uleb128 Ltmp710-Ltmp707                ;   Call between Ltmp707 and Ltmp710
	.uleb128 Ltmp711-Lfunc_begin13          ;     jumps to Ltmp711
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp712-Lfunc_begin13          ; >> Call Site 25 <<
	.uleb128 Ltmp715-Ltmp712                ;   Call between Ltmp712 and Ltmp715
	.uleb128 Ltmp730-Lfunc_begin13          ;     jumps to Ltmp730
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp715-Lfunc_begin13          ; >> Call Site 26 <<
	.uleb128 Lfunc_end13-Ltmp715            ;   Call between Ltmp715 and Lfunc_end13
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
Ltmp2216:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2216
Lttbase13:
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
Lloh714:
	adrp	x8, __MergedGlobals@PAGE
Lloh715:
	add	x8, x8, __MergedGlobals@PAGEOFF
	add	x9, x8, #4
	swpal	wzr, w9, [x9]
	ldar	w20, [x8]
	cmp	w9, #0
	ccmp	w20, #1, #0, eq
	b.lt	LBB17_2
; %bb.1:
Lloh716:
	adrp	x19, _gLock@PAGE
Lloh717:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
	adrp	x8, _gState@PAGE+2579
	ldrb	w21, [x8, _gState@PAGEOFF+2579]
	mov	x0, x19
	bl	_pthread_mutex_unlock
	tbz	w21, #0, LBB17_3
LBB17_2:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
LBB17_3:
Lloh718:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh719:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh720:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh721:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	str	x20, [sp]
Lloh722:
	adrp	x2, l__unnamed_cfstring_.785@PAGE
Lloh723:
	add	x2, x2, l__unnamed_cfstring_.785@PAGEOFF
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
	tbz	x16, #62, Ltmp2217
	brk	#0xc471
Ltmp2217:
	b	_objc_release
	.loh AdrpAdd	Lloh714, Lloh715
	.loh AdrpAdd	Lloh716, Lloh717
	.loh AdrpAdd	Lloh722, Lloh723
	.loh AdrpLdr	Lloh720, Lloh721
	.loh AdrpAdrp	Lloh718, Lloh720
	.loh AdrpLdr	Lloh718, Lloh719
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
Lloh724:
	adrp	x25, _gState@PAGE+2424
Lloh725:
	add	x25, x25, _gState@PAGEOFF+2424
	fmov	d11, #1.00000000
	adrp	x26, _gState@PAGE+1576
LBB18_1:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB18_6 Depth 2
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
	b.gt	LBB18_3
; %bb.2:                                ;   in Loop: Header=BB18_1 Depth=1
	mov	x0, sp
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	b	LBB18_4
LBB18_3:                                ;   in Loop: Header=BB18_1 Depth=1
	mov	x0, sp
LBB18_4:                                ;   in Loop: Header=BB18_1 Depth=1
	bl	_tg_validate_circle
	ldr	w8, [x26, _gState@PAGEOFF+1576]
	cmp	w8, #1
	b.lt	LBB18_8
; %bb.5:                                ;   in Loop: Header=BB18_1 Depth=1
	mov	x28, #0                         ; =0x0
Lloh726:
	adrp	x27, _gState@PAGE+48
Lloh727:
	add	x27, x27, _gState@PAGEOFF+48
LBB18_6:                                ;   Parent Loop BB18_1 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldp	d0, d1, [sp]
	ldp	d2, d3, [x27, #-8]
	bl	_tg_dist2
	fcmp	d0, d10
	cset	w8, ls
	b.ls	LBB18_19
; %bb.7:                                ;   in Loop: Header=BB18_6 Depth=2
	add	x27, x27, #24
	add	x28, x28, #1
	ldrsw	x9, [x26, _gState@PAGEOFF+1576]
	cmp	x28, x9
	b.lt	LBB18_6
	b	LBB18_9
LBB18_8:                                ;   in Loop: Header=BB18_1 Depth=1
	mov	w8, #0                          ; =0x0
LBB18_9:                                ;   in Loop: Header=BB18_1 Depth=1
	mov	w9, #0                          ; =0x0
	cbz	x20, LBB18_11
LBB18_10:                               ;   in Loop: Header=BB18_1 Depth=1
	str	wzr, [x20, x23, lsl #2]
LBB18_11:                               ;   in Loop: Header=BB18_1 Depth=1
	cbz	x19, LBB18_13
; %bb.12:                               ;   in Loop: Header=BB18_1 Depth=1
	str	w9, [x19, x23, lsl #2]
LBB18_13:                               ;   in Loop: Header=BB18_1 Depth=1
	tbnz	w8, #0, LBB18_18
; %bb.14:                               ;   in Loop: Header=BB18_1 Depth=1
	ldrsw	x8, [x26, _gState@PAGEOFF+1576]
	cmp	w8, #63
	b.gt	LBB18_18
; %bb.15:                               ;   in Loop: Header=BB18_1 Depth=1
	add	w9, w8, #1
Lloh728:
	adrp	x10, _gState@PAGE+40
Lloh729:
	add	x10, x10, _gState@PAGEOFF+40
	str	w9, [x10, #1536]
	add	x8, x8, x8, lsl #1
	add	x8, x10, x8, lsl #3
	ldr	q0, [sp]
	str	q0, [x8]
	ldr	x9, [sp, #16]
	str	x9, [x8, #16]
	cbz	x20, LBB18_17
; %bb.16:                               ;   in Loop: Header=BB18_1 Depth=1
	mov	w8, #1                          ; =0x1
	str	w8, [x20, x23, lsl #2]
LBB18_17:                               ;   in Loop: Header=BB18_1 Depth=1
	add	w22, w22, #1
LBB18_18:                               ;   in Loop: Header=BB18_1 Depth=1
	add	x23, x23, #1
	cmp	x23, x24
	b.ne	LBB18_1
	b	LBB18_20
LBB18_19:                               ;   in Loop: Header=BB18_1 Depth=1
	mov	w9, #1                          ; =0x1
	cbnz	x20, LBB18_10
	b	LBB18_11
LBB18_20:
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
	.loh AdrpAdd	Lloh724, Lloh725
	.loh AdrpAdd	Lloh726, Lloh727
	.loh AdrpAdd	Lloh728, Lloh729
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
Lloh730:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh731:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh732:
	ldr	x8, [x8]
	str	x8, [sp, #56]
Lloh733:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGE
Lloh734:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGEOFF]
Lloh735:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.326@PAGE
Lloh736:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.326@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp]                        ; 8-byte Folded Spill
	cmp	w20, #1
	b.lt	LBB19_3
; %bb.1:
	cmp	w20, #64
	mov	w8, #64                         ; =0x40
	csel	w27, w20, w8, lo
Lloh737:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.243@PAGE
Lloh738:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.243@PAGEOFF]
Lloh739:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh740:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Lloh741:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.340@PAGE
Lloh742:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	add	x28, x23, #16
	fmov	d10, #10.00000000
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
LBB19_2:                                ; =>This Inner Loop Header: Depth=1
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
Lloh743:
	adrp	x8, l__unnamed_cfstring_.332@PAGE
Lloh744:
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
Lloh745:
	adrp	x8, l__unnamed_cfstring_.335@PAGE
Lloh746:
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
Lloh747:
	adrp	x8, l__unnamed_cfstring_.338@PAGE
Lloh748:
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
Lloh749:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh750:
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
	b.ne	LBB19_2
LBB19_3:
Lloh751:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGE
Lloh752:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGEOFF]
Lloh753:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.787@PAGE
Lloh754:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.787@PAGEOFF]
	ldr	x19, [sp]                       ; 8-byte Folded Reload
	mov	x2, x19
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh755:
	adrp	x20, l__unnamed_cfstring_.574@PAGE
Lloh756:
	add	x20, x20, l__unnamed_cfstring_.574@PAGEOFF
	cbz	x0, LBB19_5
; %bb.4:
Lloh757:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh758:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_alloc
Lloh759:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.789@PAGE
Lloh760:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.789@PAGEOFF]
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
	ldr	x8, [sp, #56]
Lloh761:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh762:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh763:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB19_7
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
	tbz	x16, #62, Ltmp2218
	brk	#0xc471
Ltmp2218:
	b	_objc_autoreleaseReturnValue
LBB19_7:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh735, Lloh736
	.loh AdrpAdrp	Lloh733, Lloh735
	.loh AdrpLdr	Lloh733, Lloh734
	.loh AdrpLdrGotLdr	Lloh730, Lloh731, Lloh732
	.loh AdrpLdr	Lloh741, Lloh742
	.loh AdrpAdrp	Lloh739, Lloh741
	.loh AdrpLdr	Lloh739, Lloh740
	.loh AdrpAdrp	Lloh737, Lloh739
	.loh AdrpLdr	Lloh737, Lloh738
	.loh AdrpLdr	Lloh749, Lloh750
	.loh AdrpAdd	Lloh747, Lloh748
	.loh AdrpAdd	Lloh745, Lloh746
	.loh AdrpAdd	Lloh743, Lloh744
	.loh AdrpAdd	Lloh755, Lloh756
	.loh AdrpLdr	Lloh753, Lloh754
	.loh AdrpAdrp	Lloh751, Lloh753
	.loh AdrpLdr	Lloh751, Lloh752
	.loh AdrpLdr	Lloh759, Lloh760
	.loh AdrpLdr	Lloh757, Lloh758
	.loh AdrpLdrGotLdr	Lloh761, Lloh762, Lloh763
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
Lloh764:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh765:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh766:
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
Lloh767:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGE
Lloh768:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGEOFF]
Lloh769:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.326@PAGE
Lloh770:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.326@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Lloh771:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.243@PAGE
Lloh772:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.243@PAGEOFF]
Lloh773:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh774:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Lloh775:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh776:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
	adrp	x28, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh777:
	adrp	x27, l__unnamed_cfstring_.106@PAGE
Lloh778:
	add	x27, x27, l__unnamed_cfstring_.106@PAGEOFF
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
	cmp	w20, #1
	b.lt	LBB20_3
; %bb.1:
	cmp	w20, #16
	mov	w8, #16                         ; =0x10
	csel	w9, w20, w8, lo
Lloh779:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.340@PAGE
Lloh780:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	stp	x8, x21, [sp, #8]               ; 16-byte Folded Spill
	add	x20, x19, #16
	fmov	d12, #10.00000000
LBB20_2:                                ; =>This Inner Loop Header: Depth=1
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
Lloh781:
	adrp	x8, l__unnamed_cfstring_.332@PAGE
Lloh782:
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
Lloh783:
	adrp	x8, l__unnamed_cfstring_.335@PAGE
Lloh784:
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
Lloh785:
	adrp	x8, l__unnamed_cfstring_.338@PAGE
Lloh786:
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
Lloh787:
	adrp	x8, l__unnamed_cfstring_.346@PAGE
Lloh788:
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
Lloh789:
	adrp	x8, l__unnamed_cfstring_.349@PAGE
Lloh790:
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
Lloh791:
	adrp	x8, l__unnamed_cfstring_.352@PAGE
Lloh792:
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
Lloh793:
	adrp	x27, l__unnamed_cfstring_.106@PAGE
Lloh794:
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
	b.ne	LBB20_2
LBB20_3:
Lloh795:
	adrp	x8, l__unnamed_cfstring_.288@PAGE
Lloh796:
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
Lloh797:
	adrp	x8, l__unnamed_cfstring_.95@PAGE
Lloh798:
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
Lloh799:
	adrp	x8, l__unnamed_cfstring_.103@PAGE
Lloh800:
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
Lloh801:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGE
Lloh802:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGEOFF]
Lloh803:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.787@PAGE
Lloh804:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.787@PAGEOFF]
	mov	x2, x19
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh805:
	adrp	x20, l__unnamed_cfstring_.405@PAGE
Lloh806:
	add	x20, x20, l__unnamed_cfstring_.405@PAGEOFF
	cbz	x0, LBB20_5
; %bb.4:
Lloh807:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh808:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_alloc
Lloh809:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.789@PAGE
Lloh810:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.789@PAGEOFF]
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
LBB20_5:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	ldur	x8, [x29, #-144]
Lloh811:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh812:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh813:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB20_7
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
	tbz	x16, #62, Ltmp2219
	brk	#0xc471
Ltmp2219:
	b	_objc_autoreleaseReturnValue
LBB20_7:
	bl	___stack_chk_fail
	.loh AdrpAdd	Lloh777, Lloh778
	.loh AdrpLdr	Lloh775, Lloh776
	.loh AdrpAdrp	Lloh773, Lloh775
	.loh AdrpLdr	Lloh773, Lloh774
	.loh AdrpAdrp	Lloh771, Lloh773
	.loh AdrpLdr	Lloh771, Lloh772
	.loh AdrpLdr	Lloh769, Lloh770
	.loh AdrpAdrp	Lloh767, Lloh769
	.loh AdrpLdr	Lloh767, Lloh768
	.loh AdrpLdrGotLdr	Lloh764, Lloh765, Lloh766
	.loh AdrpLdr	Lloh779, Lloh780
	.loh AdrpAdd	Lloh793, Lloh794
	.loh AdrpAdd	Lloh791, Lloh792
	.loh AdrpAdd	Lloh789, Lloh790
	.loh AdrpAdd	Lloh787, Lloh788
	.loh AdrpAdd	Lloh785, Lloh786
	.loh AdrpAdd	Lloh783, Lloh784
	.loh AdrpAdd	Lloh781, Lloh782
	.loh AdrpAdd	Lloh805, Lloh806
	.loh AdrpLdr	Lloh803, Lloh804
	.loh AdrpAdrp	Lloh801, Lloh803
	.loh AdrpLdr	Lloh801, Lloh802
	.loh AdrpAdd	Lloh799, Lloh800
	.loh AdrpAdd	Lloh797, Lloh798
	.loh AdrpAdd	Lloh795, Lloh796
	.loh AdrpLdr	Lloh809, Lloh810
	.loh AdrpLdr	Lloh807, Lloh808
	.loh AdrpLdrGotLdr	Lloh811, Lloh812, Lloh813
	.cfi_endproc
                                        ; -- End function
	.globl	_touchguard_apply_detection_to_circles ; -- Begin function touchguard_apply_detection_to_circles
	.p2align	2
_touchguard_apply_detection_to_circles: ; @touchguard_apply_detection_to_circles
Lfunc_begin14:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception14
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
Lloh814:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh815:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh816:
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB21_39
; %bb.1:
Ltmp731:
	bl	_tg_check_failures
Ltmp732:
; %bb.2:
Ltmp733:
	bl	_tg_drop_stale_window_if_needed
Ltmp734:
; %bb.3:
Ltmp736:
Lloh817:
	adrp	x0, _gLock@PAGE
Lloh818:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp737:
; %bb.4:
Lloh819:
	adrp	x8, _gState@PAGE+16
Lloh820:
	add	x8, x8, _gState@PAGEOFF+16
	ldr	d8, [x8, #16]
	ldr	d9, [x8]
	ldr	w19, [x8, #2336]
	cmp	w19, #16
	mov	w8, #16                         ; =0x10
	csel	w20, w19, w8, lt
	cmp	w19, #0
	b.le	LBB21_6
; %bb.5:
	add	w8, w20, w20, lsl #2
	lsl	w2, w8, #3
Lloh821:
	adrp	x1, _gState@PAGE+1584
Lloh822:
	add	x1, x1, _gState@PAGEOFF+1584
	add	x0, sp, #2456
	mov	w3, #640                        ; =0x280
	bl	___memcpy_chk
LBB21_6:
Ltmp738:
Lloh823:
	adrp	x0, _gLock@PAGE
Lloh824:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp739:
; %bb.7:
	cmp	w19, #1
	b.lt	LBB21_39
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
Ltmp741:
Lloh825:
	adrp	x0, _gLock@PAGE
Lloh826:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp742:
; %bb.9:
Ltmp743:
	add	x0, sp, #2456
	add	x2, sp, #2384
	add	x3, sp, #2320
	mov	x1, x20
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_merge_candidates_locked
Ltmp744:
; %bb.10:
	mov	x19, x0
	adrp	x23, _gState@PAGE+2352
	ldr	w8, [x23, _gState@PAGEOFF+2352]
	cmp	w8, w20
	b.ne	LBB21_14
; %bb.11:
	lsl	w22, w20, #2
Lloh827:
	adrp	x21, _gState@PAGE+2224
Lloh828:
	add	x21, x21, _gState@PAGEOFF+2224
	add	x1, sp, #2384
	mov	x0, x21
	mov	x2, x22
	mov	w3, #360                        ; =0x168
	bl	___memcpy_chk
	add	x0, x21, #64
	add	x1, sp, #2320
	mov	x2, x22
	mov	w3, #296                        ; =0x128
	bl	___memcpy_chk
	mov	w8, #0                          ; =0x0
LBB21_12:                               ; =>This Inner Loop Header: Depth=1
	ldr	w9, [x21], #4
	cmp	w9, #0
	cinc	w8, w8, ne
	subs	x20, x20, #1
	b.ne	LBB21_12
; %bb.13:
	adrp	x9, _gState@PAGE+2372
	str	w8, [x9, _gState@PAGEOFF+2372]
LBB21_14:
Lloh829:
	adrp	x8, _gState@PAGE+1576
Lloh830:
	ldr	w8, [x8, _gState@PAGEOFF+1576]
	cmp	w8, #64
	mov	w9, #64                         ; =0x40
	csel	w20, w8, w9, lt
	cmp	w8, #1
	b.lt	LBB21_16
; %bb.15:
	add	w8, w20, w20, lsl #1
	lsl	w2, w8, #3
Lloh831:
	adrp	x1, _gState@PAGE+40
Lloh832:
	add	x1, x1, _gState@PAGEOFF+40
	add	x0, sp, #784
	mov	w3, #1536                       ; =0x600
	bl	___memcpy_chk
LBB21_16:
	ldr	w21, [x23, _gState@PAGEOFF+2352]
	cmp	w21, #1
	b.lt	LBB21_18
; %bb.17:
	add	x8, x21, x21, lsl #2
	lsl	x2, x8, #3
Lloh833:
	adrp	x22, _gState@PAGE+1584
Lloh834:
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
	b	LBB21_19
LBB21_18:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
LBB21_19:
Lloh835:
	adrp	x8, _gState@PAGE+2360
Lloh836:
	add	x8, x8, _gState@PAGEOFF+2360
	ldr	d8, [x8]
	ldp	w22, w23, [x8, #8]
Ltmp745:
Lloh837:
	adrp	x0, _gLock@PAGE
Lloh838:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp746:
; %bb.20:
Ltmp747:
	add	x0, sp, #784
	mov	x1, x20
	bl	_tg_circles_json
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp748:
; %bb.21:
Ltmp749:
	mov	x24, x0
Lloh839:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh840:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh841:
	adrp	x1, l__unnamed_cfstring_.69@PAGE
Lloh842:
	add	x1, x1, l__unnamed_cfstring_.69@PAGEOFF
	mov	x2, x24
	bl	_prefs_set
Ltmp750:
; %bb.22:
Ltmp751:
	mov	x0, x24
	bl	_objc_release
Ltmp752:
; %bb.23:
Ltmp753:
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
Ltmp754:
; %bb.24:
Ltmp755:
	mov	x21, x0
Lloh843:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh844:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh845:
	adrp	x1, l__unnamed_cfstring_.72@PAGE
Lloh846:
	add	x1, x1, l__unnamed_cfstring_.72@PAGEOFF
	mov	x2, x21
	bl	_prefs_set
Ltmp756:
; %bb.25:
Ltmp757:
	mov	x0, x21
	bl	_objc_release
Ltmp758:
; %bb.26:
Ltmp759:
	mov	w0, #0                          ; =0x0
	bl	_tg_apply_state
Ltmp760:
; %bb.27:
Ltmp761:
	stp	x19, x20, [sp]
Lloh847:
	adrp	x0, l__unnamed_cfstring_.123@PAGE
Lloh848:
	add	x0, x0, l__unnamed_cfstring_.123@PAGEOFF
	bl	_rl_log
Ltmp762:
; %bb.28:
                                        ; kill: def $w19 killed $w19 killed $x19 def $x19
	sxtw	x0, w19
	b	LBB21_40
LBB21_29:
Ltmp740:
	b	LBB21_32
LBB21_30:
Ltmp735:
	mov	x19, x0
	cbnz	w1, LBB21_33
	b	LBB21_45
LBB21_31:
Ltmp763:
LBB21_32:
	mov	x19, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
LBB21_33:
	cmp	w1, #1
	b.ne	LBB21_45
; %bb.34:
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
Ltmp764:
	str	x19, [sp]
Lloh853:
	adrp	x2, l__unnamed_cfstring_.126@PAGE
Lloh854:
	add	x2, x2, l__unnamed_cfstring_.126@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp765:
; %bb.35:
Ltmp766:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp767:
; %bb.36:
Ltmp769:
	mov	x0, x20
	bl	_objc_release
Ltmp770:
; %bb.37:
Ltmp771:
	mov	x0, x19
	bl	_objc_release
Ltmp772:
; %bb.38:
	bl	_objc_end_catch
LBB21_39:
	mov	x0, #0                          ; =0x0
LBB21_40:
	ldur	x8, [x29, #-88]
Lloh855:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh856:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh857:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB21_42
; %bb.41:
	add	sp, sp, #3104
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #96               ; 16-byte Folded Reload
	retab
LBB21_42:
	bl	___stack_chk_fail
LBB21_43:
Ltmp768:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB21_45
LBB21_44:
Ltmp773:
	mov	x19, x0
LBB21_45:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh814, Lloh815, Lloh816
	.loh AdrpAdd	Lloh817, Lloh818
	.loh AdrpAdd	Lloh819, Lloh820
	.loh AdrpAdd	Lloh821, Lloh822
	.loh AdrpAdd	Lloh823, Lloh824
	.loh AdrpAdd	Lloh825, Lloh826
	.loh AdrpAdd	Lloh827, Lloh828
	.loh AdrpLdr	Lloh829, Lloh830
	.loh AdrpAdd	Lloh831, Lloh832
	.loh AdrpAdd	Lloh833, Lloh834
	.loh AdrpAdd	Lloh837, Lloh838
	.loh AdrpAdd	Lloh835, Lloh836
	.loh AdrpAdd	Lloh841, Lloh842
	.loh AdrpAdd	Lloh839, Lloh840
	.loh AdrpAdd	Lloh845, Lloh846
	.loh AdrpAdd	Lloh843, Lloh844
	.loh AdrpAdd	Lloh847, Lloh848
	.loh AdrpAdd	Lloh853, Lloh854
	.loh AdrpLdr	Lloh851, Lloh852
	.loh AdrpAdrp	Lloh849, Lloh851
	.loh AdrpLdr	Lloh849, Lloh850
	.loh AdrpLdrGotLdr	Lloh855, Lloh856, Lloh857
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
	.uleb128 Ltmp731-Lfunc_begin14          ; >> Call Site 1 <<
	.uleb128 Ltmp734-Ltmp731                ;   Call between Ltmp731 and Ltmp734
	.uleb128 Ltmp735-Lfunc_begin14          ;     jumps to Ltmp735
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp736-Lfunc_begin14          ; >> Call Site 2 <<
	.uleb128 Ltmp739-Ltmp736                ;   Call between Ltmp736 and Ltmp739
	.uleb128 Ltmp740-Lfunc_begin14          ;     jumps to Ltmp740
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp741-Lfunc_begin14          ; >> Call Site 3 <<
	.uleb128 Ltmp750-Ltmp741                ;   Call between Ltmp741 and Ltmp750
	.uleb128 Ltmp763-Lfunc_begin14          ;     jumps to Ltmp763
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp751-Lfunc_begin14          ; >> Call Site 4 <<
	.uleb128 Ltmp752-Ltmp751                ;   Call between Ltmp751 and Ltmp752
	.uleb128 Ltmp773-Lfunc_begin14          ;     jumps to Ltmp773
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp753-Lfunc_begin14          ; >> Call Site 5 <<
	.uleb128 Ltmp756-Ltmp753                ;   Call between Ltmp753 and Ltmp756
	.uleb128 Ltmp763-Lfunc_begin14          ;     jumps to Ltmp763
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp757-Lfunc_begin14          ; >> Call Site 6 <<
	.uleb128 Ltmp758-Ltmp757                ;   Call between Ltmp757 and Ltmp758
	.uleb128 Ltmp773-Lfunc_begin14          ;     jumps to Ltmp773
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp759-Lfunc_begin14          ; >> Call Site 7 <<
	.uleb128 Ltmp762-Ltmp759                ;   Call between Ltmp759 and Ltmp762
	.uleb128 Ltmp763-Lfunc_begin14          ;     jumps to Ltmp763
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp762-Lfunc_begin14          ; >> Call Site 8 <<
	.uleb128 Ltmp764-Ltmp762                ;   Call between Ltmp762 and Ltmp764
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp764-Lfunc_begin14          ; >> Call Site 9 <<
	.uleb128 Ltmp767-Ltmp764                ;   Call between Ltmp764 and Ltmp767
	.uleb128 Ltmp768-Lfunc_begin14          ;     jumps to Ltmp768
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp769-Lfunc_begin14          ; >> Call Site 10 <<
	.uleb128 Ltmp772-Ltmp769                ;   Call between Ltmp769 and Ltmp772
	.uleb128 Ltmp773-Lfunc_begin14          ;     jumps to Ltmp773
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp772-Lfunc_begin14          ; >> Call Site 11 <<
	.uleb128 Lfunc_end14-Ltmp772            ;   Call between Ltmp772 and Lfunc_end14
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
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2220:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2220
Lttbase14:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_add_circle          ; -- Begin function touchguard_add_circle
	.p2align	2
_touchguard_add_circle:                 ; @touchguard_add_circle
Lfunc_begin15:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception15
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
	cbz	x0, LBB22_3
; %bb.1:
	str	xzr, [x19]
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbnz	w8, #0, LBB22_4
; %bb.2:
	mov	w20, #0                         ; =0x0
Lloh858:
	adrp	x8, l__unnamed_cfstring_.12@PAGE
Lloh859:
	add	x8, x8, l__unnamed_cfstring_.12@PAGEOFF
	b	LBB22_20
LBB22_3:
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB22_35
LBB22_4:
	mov.16b	v0, v10
	mov.16b	v1, v9
	bl	_tg_point_valid
	fmov	x8, d8
	and	x8, x8, #0x7fffffffffffffff
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x8, x9
	b.gt	LBB22_18
; %bb.5:
	cbz	w0, LBB22_18
; %bb.6:
Ltmp774:
	bl	_tg_check_failures
Ltmp775:
; %bb.7:
Ltmp776:
	bl	_tg_drop_stale_window_if_needed
Ltmp777:
; %bb.8:
	stp	d10, d9, [sp, #40]
	str	d8, [sp, #56]
Ltmp779:
Lloh860:
	adrp	x0, _gLock@PAGE
Lloh861:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp780:
; %bb.9:
Lloh862:
	adrp	x8, _gState@PAGE+2424
Lloh863:
	add	x8, x8, _gState@PAGEOFF+2424
	ldr	w9, [x8]
	cmp	w9, #0
	movi.2d	v1, #0000000000000000
	ldp	d0, d2, [x8, #16]
	fcsel	d0, d1, d0, eq
	fcsel	d1, d1, d2, eq
Ltmp782:
	add	x0, sp, #40
	bl	_tg_validate_circle
Ltmp783:
; %bb.10:
	adrp	x21, _gState@PAGE+1576
	ldrsw	x22, [x21, _gState@PAGEOFF+1576]
	cmp	x22, #64
	cset	w20, lt
	cmp	w22, #64
	b.ge	LBB22_12
; %bb.11:
	add	w8, w22, #1
Lloh864:
	adrp	x9, _gState@PAGE+40
Lloh865:
	add	x9, x9, _gState@PAGEOFF+40
	str	w8, [x9, #1536]
	add	x8, x22, x22, lsl #1
	add	x8, x9, x8, lsl #3
	ldur	q0, [sp, #40]
	str	q0, [x8]
	ldr	x9, [sp, #56]
	str	x9, [x8, #16]
LBB22_12:
Ltmp784:
Lloh866:
	adrp	x0, _gLock@PAGE
Lloh867:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp785:
; %bb.13:
	cmp	w22, #64
	b.ge	LBB22_21
; %bb.14:
Ltmp788:
	bl	_tg_persist_circles_and_apply
Ltmp789:
; %bb.15:
Ltmp791:
Lloh868:
	adrp	x0, _gLock@PAGE
Lloh869:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp792:
; %bb.16:
	ldr	w21, [x21, _gState@PAGEOFF+1576]
Ltmp793:
Lloh870:
	adrp	x0, _gLock@PAGE
Lloh871:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp794:
; %bb.17:
	sub	w8, w21, #1
	ldur	q0, [sp, #40]
	ldr	d1, [sp, #56]
Ltmp795:
	str	x21, [sp, #32]
	str	d1, [sp, #24]
	stur	q0, [sp, #8]
	str	x8, [sp]
Lloh872:
	adrp	x0, l__unnamed_cfstring_.135@PAGE
Lloh873:
	add	x0, x0, l__unnamed_cfstring_.135@PAGEOFF
	bl	_rl_log
Ltmp796:
	b	LBB22_36
LBB22_18:
	cbz	x19, LBB22_35
; %bb.19:
	mov	w20, #0                         ; =0x0
Lloh874:
	adrp	x8, l__unnamed_cfstring_.129@PAGE
Lloh875:
	add	x8, x8, l__unnamed_cfstring_.129@PAGEOFF
LBB22_20:
	str	x8, [x19]
	b	LBB22_36
LBB22_21:
	cbz	x19, LBB22_36
; %bb.22:
Lloh876:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh877:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh878:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh879:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp786:
	mov	w8, #64                         ; =0x40
	str	x8, [sp]
Lloh880:
	adrp	x2, l__unnamed_cfstring_.132@PAGE
Lloh881:
	add	x2, x2, l__unnamed_cfstring_.132@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp787:
; %bb.23:
	bl	_objc_autorelease
	str	x0, [x19]
	b	LBB22_36
LBB22_24:
Ltmp781:
	b	LBB22_28
LBB22_25:
Ltmp797:
	b	LBB22_28
LBB22_26:
Ltmp778:
	b	LBB22_28
LBB22_27:
Ltmp790:
LBB22_28:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB22_38
; %bb.29:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh882:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh883:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp798:
	str	x20, [sp]
Lloh884:
	adrp	x2, l__unnamed_cfstring_.138@PAGE
Lloh885:
	add	x2, x2, l__unnamed_cfstring_.138@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp799:
; %bb.30:
Ltmp800:
	mov	x22, x0
	bl	_tg_enter_failsafe
Ltmp801:
; %bb.31:
	mov	x0, x22
	bl	_objc_release
	cbz	x19, LBB22_34
; %bb.32:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp802:
	str	x20, [sp]
Lloh886:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh887:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp803:
; %bb.33:
	bl	_objc_autorelease
	str	x0, [x19]
LBB22_34:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
LBB22_35:
	mov	w20, #0                         ; =0x0
LBB22_36:
	mov	x0, x20
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #80]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #160
	retab
LBB22_37:
Ltmp804:
	mov	x20, x0
	bl	_objc_end_catch
LBB22_38:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh858, Lloh859
	.loh AdrpAdd	Lloh860, Lloh861
	.loh AdrpAdd	Lloh862, Lloh863
	.loh AdrpAdd	Lloh864, Lloh865
	.loh AdrpAdd	Lloh866, Lloh867
	.loh AdrpAdd	Lloh868, Lloh869
	.loh AdrpAdd	Lloh870, Lloh871
	.loh AdrpAdd	Lloh872, Lloh873
	.loh AdrpAdd	Lloh874, Lloh875
	.loh AdrpAdd	Lloh880, Lloh881
	.loh AdrpLdr	Lloh878, Lloh879
	.loh AdrpAdrp	Lloh876, Lloh878
	.loh AdrpLdr	Lloh876, Lloh877
	.loh AdrpAdd	Lloh884, Lloh885
	.loh AdrpLdr	Lloh882, Lloh883
	.loh AdrpAdd	Lloh886, Lloh887
Lfunc_end15:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table22:
Lexception15:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase15-Lttbaseref15
Lttbaseref15:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end15-Lcst_begin15
Lcst_begin15:
	.uleb128 Lfunc_begin15-Lfunc_begin15    ; >> Call Site 1 <<
	.uleb128 Ltmp774-Lfunc_begin15          ;   Call between Lfunc_begin15 and Ltmp774
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp774-Lfunc_begin15          ; >> Call Site 2 <<
	.uleb128 Ltmp777-Ltmp774                ;   Call between Ltmp774 and Ltmp777
	.uleb128 Ltmp778-Lfunc_begin15          ;     jumps to Ltmp778
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp779-Lfunc_begin15          ; >> Call Site 3 <<
	.uleb128 Ltmp780-Ltmp779                ;   Call between Ltmp779 and Ltmp780
	.uleb128 Ltmp781-Lfunc_begin15          ;     jumps to Ltmp781
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp782-Lfunc_begin15          ; >> Call Site 4 <<
	.uleb128 Ltmp789-Ltmp782                ;   Call between Ltmp782 and Ltmp789
	.uleb128 Ltmp790-Lfunc_begin15          ;     jumps to Ltmp790
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp791-Lfunc_begin15          ; >> Call Site 5 <<
	.uleb128 Ltmp796-Ltmp791                ;   Call between Ltmp791 and Ltmp796
	.uleb128 Ltmp797-Lfunc_begin15          ;     jumps to Ltmp797
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp786-Lfunc_begin15          ; >> Call Site 6 <<
	.uleb128 Ltmp787-Ltmp786                ;   Call between Ltmp786 and Ltmp787
	.uleb128 Ltmp790-Lfunc_begin15          ;     jumps to Ltmp790
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp787-Lfunc_begin15          ; >> Call Site 7 <<
	.uleb128 Ltmp798-Ltmp787                ;   Call between Ltmp787 and Ltmp798
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp798-Lfunc_begin15          ; >> Call Site 8 <<
	.uleb128 Ltmp801-Ltmp798                ;   Call between Ltmp798 and Ltmp801
	.uleb128 Ltmp804-Lfunc_begin15          ;     jumps to Ltmp804
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp801-Lfunc_begin15          ; >> Call Site 9 <<
	.uleb128 Ltmp802-Ltmp801                ;   Call between Ltmp801 and Ltmp802
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp802-Lfunc_begin15          ; >> Call Site 10 <<
	.uleb128 Ltmp803-Ltmp802                ;   Call between Ltmp802 and Ltmp803
	.uleb128 Ltmp804-Lfunc_begin15          ;     jumps to Ltmp804
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp803-Lfunc_begin15          ; >> Call Site 11 <<
	.uleb128 Lfunc_end15-Ltmp803            ;   Call between Ltmp803 and Lfunc_end15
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
Ltmp2221:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2221
Lttbase15:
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
Lloh888:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh889:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh890:
	ldr	x8, [x8]
	stur	x8, [x29, #-24]
Lloh891:
	adrp	x0, _gLock@PAGE
Lloh892:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Lloh893:
	adrp	x8, _gState@PAGE+1576
Lloh894:
	ldr	w8, [x8, _gState@PAGEOFF+1576]
	cmp	w8, #64
	mov	w9, #64                         ; =0x40
	csel	w19, w8, w9, lt
	cmp	w8, #1
	b.lt	LBB23_2
; %bb.1:
	add	w8, w19, w19, lsl #1
	lsl	w2, w8, #3
Lloh895:
	adrp	x1, _gState@PAGE+40
Lloh896:
	add	x1, x1, _gState@PAGEOFF+40
	add	x0, sp, #8
	mov	w3, #1536                       ; =0x600
	bl	___memcpy_chk
LBB23_2:
Lloh897:
	adrp	x0, _gLock@PAGE
Lloh898:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	add	x0, sp, #8
	mov	x1, x19
	bl	_tg_circles_json
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh899:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh900:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh901:
	adrp	x1, l__unnamed_cfstring_.69@PAGE
Lloh902:
	add	x1, x1, l__unnamed_cfstring_.69@PAGEOFF
	mov	x2, x19
	bl	_prefs_set
	mov	x0, x19
	bl	_objc_release
	mov	w0, #0                          ; =0x0
	bl	_tg_apply_state
	ldur	x8, [x29, #-24]
Lloh903:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh904:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh905:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB23_4
; %bb.3:
	add	sp, sp, #1552
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
LBB23_4:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh893, Lloh894
	.loh AdrpAdd	Lloh891, Lloh892
	.loh AdrpLdrGotLdr	Lloh888, Lloh889, Lloh890
	.loh AdrpAdd	Lloh895, Lloh896
	.loh AdrpLdrGotLdr	Lloh903, Lloh904, Lloh905
	.loh AdrpAdd	Lloh901, Lloh902
	.loh AdrpAdd	Lloh899, Lloh900
	.loh AdrpAdd	Lloh897, Lloh898
	.cfi_endproc
                                        ; -- End function
	.globl	_touchguard_update_circle       ; -- Begin function touchguard_update_circle
	.p2align	2
_touchguard_update_circle:              ; @touchguard_update_circle
Lfunc_begin16:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception16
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
	cbz	x1, LBB24_3
; %bb.1:
	str	xzr, [x19]
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbnz	w8, #0, LBB24_4
; %bb.2:
	mov	w21, #0                         ; =0x0
Lloh906:
	adrp	x8, l__unnamed_cfstring_.12@PAGE
Lloh907:
	add	x8, x8, l__unnamed_cfstring_.12@PAGEOFF
	b	LBB24_17
LBB24_3:
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB24_31
LBB24_4:
	mov.16b	v0, v10
	mov.16b	v1, v9
	bl	_tg_point_valid
	fmov	x8, d8
	and	x8, x8, #0x7fffffffffffffff
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x8, x9
	b.gt	LBB24_15
; %bb.5:
	cbz	w0, LBB24_15
; %bb.6:
Ltmp805:
	bl	_tg_check_failures
Ltmp806:
; %bb.7:
Ltmp807:
	bl	_tg_drop_stale_window_if_needed
Ltmp808:
; %bb.8:
	stp	d10, d9, [sp, #8]
	str	d8, [sp, #24]
Ltmp810:
Lloh908:
	adrp	x0, _gLock@PAGE
Lloh909:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp811:
; %bb.9:
	cmn	x20, #1
Lloh910:
	adrp	x8, _gState@PAGE+1576
Lloh911:
	ldr	w8, [x8, _gState@PAGEOFF+1576]
	sxtw	x8, w8
	ccmp	x20, x8, #0, gt
	cset	w21, lt
	b.ge	LBB24_12
; %bb.10:
Lloh912:
	adrp	x8, _gState@PAGE+2424
Lloh913:
	add	x8, x8, _gState@PAGEOFF+2424
	ldr	w9, [x8]
	cmp	w9, #0
	movi.2d	v1, #0000000000000000
	ldp	d0, d2, [x8, #16]
	fcsel	d0, d1, d0, eq
	fcsel	d1, d1, d2, eq
Ltmp812:
	add	x0, sp, #8
	bl	_tg_validate_circle
Ltmp813:
; %bb.11:
Lloh914:
	adrp	x8, _gState@PAGE+40
Lloh915:
	add	x8, x8, _gState@PAGEOFF+40
	add	x9, x20, x20, lsl #1
	add	x8, x8, x9, lsl #3
	ldur	q0, [sp, #8]
	str	q0, [x8]
	ldr	x9, [sp, #24]
	str	x9, [x8, #16]
LBB24_12:
Ltmp815:
Lloh916:
	adrp	x0, _gLock@PAGE
Lloh917:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp816:
; %bb.13:
	tbz	w21, #0, LBB24_18
; %bb.14:
Ltmp819:
	bl	_tg_persist_circles_and_apply
Ltmp820:
	b	LBB24_32
LBB24_15:
	cbz	x19, LBB24_31
; %bb.16:
	mov	w21, #0                         ; =0x0
Lloh918:
	adrp	x8, l__unnamed_cfstring_.129@PAGE
Lloh919:
	add	x8, x8, l__unnamed_cfstring_.129@PAGEOFF
LBB24_17:
	str	x8, [x19]
	b	LBB24_32
LBB24_18:
	cbz	x19, LBB24_32
; %bb.19:
Lloh920:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh921:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh922:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh923:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp817:
	str	x20, [sp]
Lloh924:
	adrp	x2, l__unnamed_cfstring_.141@PAGE
Lloh925:
	add	x2, x2, l__unnamed_cfstring_.141@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp818:
; %bb.20:
	bl	_objc_autorelease
	str	x0, [x19]
	b	LBB24_32
LBB24_21:
Ltmp814:
	b	LBB24_24
LBB24_22:
Ltmp809:
	b	LBB24_24
LBB24_23:
Ltmp821:
LBB24_24:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB24_34
; %bb.25:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh926:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh927:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp822:
	str	x20, [sp]
Lloh928:
	adrp	x2, l__unnamed_cfstring_.144@PAGE
Lloh929:
	add	x2, x2, l__unnamed_cfstring_.144@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp823:
; %bb.26:
Ltmp824:
	mov	x22, x0
	bl	_tg_enter_failsafe
Ltmp825:
; %bb.27:
	mov	x0, x22
	bl	_objc_release
	cbz	x19, LBB24_30
; %bb.28:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp826:
	str	x20, [sp]
Lloh930:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh931:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp827:
; %bb.29:
	bl	_objc_autorelease
	str	x0, [x19]
LBB24_30:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
LBB24_31:
	mov	w21, #0                         ; =0x0
LBB24_32:
	mov	x0, x21
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #128
	retab
LBB24_33:
Ltmp828:
	mov	x20, x0
	bl	_objc_end_catch
LBB24_34:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh906, Lloh907
	.loh AdrpAdd	Lloh908, Lloh909
	.loh AdrpLdr	Lloh910, Lloh911
	.loh AdrpAdd	Lloh912, Lloh913
	.loh AdrpAdd	Lloh914, Lloh915
	.loh AdrpAdd	Lloh916, Lloh917
	.loh AdrpAdd	Lloh918, Lloh919
	.loh AdrpAdd	Lloh924, Lloh925
	.loh AdrpLdr	Lloh922, Lloh923
	.loh AdrpAdrp	Lloh920, Lloh922
	.loh AdrpLdr	Lloh920, Lloh921
	.loh AdrpAdd	Lloh928, Lloh929
	.loh AdrpLdr	Lloh926, Lloh927
	.loh AdrpAdd	Lloh930, Lloh931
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
	.uleb128 Lfunc_begin16-Lfunc_begin16    ; >> Call Site 1 <<
	.uleb128 Ltmp805-Lfunc_begin16          ;   Call between Lfunc_begin16 and Ltmp805
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp805-Lfunc_begin16          ; >> Call Site 2 <<
	.uleb128 Ltmp808-Ltmp805                ;   Call between Ltmp805 and Ltmp808
	.uleb128 Ltmp809-Lfunc_begin16          ;     jumps to Ltmp809
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp810-Lfunc_begin16          ; >> Call Site 3 <<
	.uleb128 Ltmp811-Ltmp810                ;   Call between Ltmp810 and Ltmp811
	.uleb128 Ltmp821-Lfunc_begin16          ;     jumps to Ltmp821
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp812-Lfunc_begin16          ; >> Call Site 4 <<
	.uleb128 Ltmp813-Ltmp812                ;   Call between Ltmp812 and Ltmp813
	.uleb128 Ltmp814-Lfunc_begin16          ;     jumps to Ltmp814
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp815-Lfunc_begin16          ; >> Call Site 5 <<
	.uleb128 Ltmp818-Ltmp815                ;   Call between Ltmp815 and Ltmp818
	.uleb128 Ltmp821-Lfunc_begin16          ;     jumps to Ltmp821
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp818-Lfunc_begin16          ; >> Call Site 6 <<
	.uleb128 Ltmp822-Ltmp818                ;   Call between Ltmp818 and Ltmp822
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp822-Lfunc_begin16          ; >> Call Site 7 <<
	.uleb128 Ltmp825-Ltmp822                ;   Call between Ltmp822 and Ltmp825
	.uleb128 Ltmp828-Lfunc_begin16          ;     jumps to Ltmp828
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp825-Lfunc_begin16          ; >> Call Site 8 <<
	.uleb128 Ltmp826-Ltmp825                ;   Call between Ltmp825 and Ltmp826
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp826-Lfunc_begin16          ; >> Call Site 9 <<
	.uleb128 Ltmp827-Ltmp826                ;   Call between Ltmp826 and Ltmp827
	.uleb128 Ltmp828-Lfunc_begin16          ;     jumps to Ltmp828
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp827-Lfunc_begin16          ; >> Call Site 10 <<
	.uleb128 Lfunc_end16-Ltmp827            ;   Call between Ltmp827 and Lfunc_end16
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
Ltmp2222:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2222
Lttbase16:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_remove_circle       ; -- Begin function touchguard_remove_circle
	.p2align	2
_touchguard_remove_circle:              ; @touchguard_remove_circle
Lfunc_begin17:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception17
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
	b.ne	LBB25_21
; %bb.1:
Ltmp829:
	mov	x19, x0
	bl	_tg_check_failures
Ltmp830:
; %bb.2:
Ltmp831:
	bl	_tg_drop_stale_window_if_needed
Ltmp832:
; %bb.3:
Ltmp834:
Lloh932:
	adrp	x0, _gLock@PAGE
Lloh933:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp835:
; %bb.4:
	cmn	x19, #1
	adrp	x8, _gState@PAGE+1576
	ldr	w12, [x8, _gState@PAGEOFF+1576]
	sxtw	x9, w12
	ccmp	x19, x9, #0, gt
	cset	w20, lt
	b.ge	LBB25_9
; %bb.5:
	add	w11, w19, #1
	cmp	w11, w12
	b.ge	LBB25_8
; %bb.6:
Lloh934:
	adrp	x9, _gState@PAGE
Lloh935:
	add	x9, x9, _gState@PAGEOFF
	mov	w10, #24                        ; =0x18
	umaddl	x9, w11, w10, x9
	add	x9, x9, #40
Lloh936:
	adrp	x10, _gState@PAGE+40
Lloh937:
	add	x10, x10, _gState@PAGEOFF+40
	mov	x13, x19
LBB25_7:                                ; =>This Inner Loop Header: Depth=1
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
	b.gt	LBB25_7
LBB25_8:
	sub	w21, w12, #1
	str	w21, [x8, _gState@PAGEOFF+1576]
	b	LBB25_10
LBB25_9:
	mov	w21, #0                         ; =0x0
LBB25_10:
Ltmp836:
Lloh938:
	adrp	x0, _gLock@PAGE
Lloh939:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp837:
; %bb.11:
	cbz	w20, LBB25_21
; %bb.12:
Ltmp838:
	bl	_tg_persist_circles_and_apply
Ltmp839:
; %bb.13:
Ltmp840:
	stp	x19, x21, [sp]
Lloh940:
	adrp	x0, l__unnamed_cfstring_.147@PAGE
Lloh941:
	add	x0, x0, l__unnamed_cfstring_.147@PAGEOFF
	bl	_rl_log
Ltmp841:
; %bb.14:
	mov	w0, #1                          ; =0x1
	b	LBB25_22
LBB25_15:
Ltmp833:
	b	LBB25_17
LBB25_16:
Ltmp842:
LBB25_17:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB25_24
; %bb.18:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh942:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh943:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh944:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh945:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp843:
	str	x19, [sp]
Lloh946:
	adrp	x2, l__unnamed_cfstring_.150@PAGE
Lloh947:
	add	x2, x2, l__unnamed_cfstring_.150@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp844:
; %bb.19:
Ltmp845:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp846:
; %bb.20:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
LBB25_21:
	mov	w0, #0                          ; =0x0
LBB25_22:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
LBB25_23:
Ltmp847:
	mov	x19, x0
	bl	_objc_end_catch
LBB25_24:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh932, Lloh933
	.loh AdrpAdd	Lloh936, Lloh937
	.loh AdrpAdd	Lloh934, Lloh935
	.loh AdrpAdd	Lloh938, Lloh939
	.loh AdrpAdd	Lloh940, Lloh941
	.loh AdrpAdd	Lloh946, Lloh947
	.loh AdrpLdr	Lloh944, Lloh945
	.loh AdrpAdrp	Lloh942, Lloh944
	.loh AdrpLdr	Lloh942, Lloh943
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
	.uleb128 Ltmp829-Lfunc_begin17          ; >> Call Site 1 <<
	.uleb128 Ltmp832-Ltmp829                ;   Call between Ltmp829 and Ltmp832
	.uleb128 Ltmp833-Lfunc_begin17          ;     jumps to Ltmp833
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp834-Lfunc_begin17          ; >> Call Site 2 <<
	.uleb128 Ltmp841-Ltmp834                ;   Call between Ltmp834 and Ltmp841
	.uleb128 Ltmp842-Lfunc_begin17          ;     jumps to Ltmp842
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp841-Lfunc_begin17          ; >> Call Site 3 <<
	.uleb128 Ltmp843-Ltmp841                ;   Call between Ltmp841 and Ltmp843
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp843-Lfunc_begin17          ; >> Call Site 4 <<
	.uleb128 Ltmp846-Ltmp843                ;   Call between Ltmp843 and Ltmp846
	.uleb128 Ltmp847-Lfunc_begin17          ;     jumps to Ltmp847
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp846-Lfunc_begin17          ; >> Call Site 5 <<
	.uleb128 Lfunc_end17-Ltmp846            ;   Call between Ltmp846 and Lfunc_end17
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
Ltmp2223:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2223
Lttbase17:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_clear_circles       ; -- Begin function touchguard_clear_circles
	.p2align	2
_touchguard_clear_circles:              ; @touchguard_clear_circles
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
	b.ne	LBB26_13
; %bb.1:
Ltmp848:
	bl	_tg_check_failures
Ltmp849:
; %bb.2:
Ltmp850:
	bl	_tg_drop_stale_window_if_needed
Ltmp851:
; %bb.3:
Ltmp853:
Lloh948:
	adrp	x0, _gLock@PAGE
Lloh949:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp854:
; %bb.4:
	adrp	x8, _gState@PAGE+1576
	ldrsw	x19, [x8, _gState@PAGEOFF+1576]
	str	wzr, [x8, _gState@PAGEOFF+1576]
Ltmp855:
Lloh950:
	adrp	x0, _gLock@PAGE
Lloh951:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp856:
; %bb.5:
Ltmp857:
	bl	_tg_persist_circles_and_apply
Ltmp858:
; %bb.6:
Ltmp859:
	str	x19, [sp]
Lloh952:
	adrp	x0, l__unnamed_cfstring_.153@PAGE
Lloh953:
	add	x0, x0, l__unnamed_cfstring_.153@PAGEOFF
	bl	_rl_log
Ltmp860:
	b	LBB26_14
LBB26_7:
Ltmp852:
	b	LBB26_9
LBB26_8:
Ltmp861:
LBB26_9:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB26_16
; %bb.10:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh954:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh955:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh956:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh957:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp862:
	str	x19, [sp]
Lloh958:
	adrp	x2, l__unnamed_cfstring_.156@PAGE
Lloh959:
	add	x2, x2, l__unnamed_cfstring_.156@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp863:
; %bb.11:
Ltmp864:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp865:
; %bb.12:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
LBB26_13:
	mov	x19, #0                         ; =0x0
LBB26_14:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB26_15:
Ltmp866:
	mov	x19, x0
	bl	_objc_end_catch
LBB26_16:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh948, Lloh949
	.loh AdrpAdd	Lloh950, Lloh951
	.loh AdrpAdd	Lloh952, Lloh953
	.loh AdrpAdd	Lloh958, Lloh959
	.loh AdrpLdr	Lloh956, Lloh957
	.loh AdrpAdrp	Lloh954, Lloh956
	.loh AdrpLdr	Lloh954, Lloh955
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
	.uleb128 Ltmp848-Lfunc_begin18          ; >> Call Site 1 <<
	.uleb128 Ltmp851-Ltmp848                ;   Call between Ltmp848 and Ltmp851
	.uleb128 Ltmp852-Lfunc_begin18          ;     jumps to Ltmp852
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp853-Lfunc_begin18          ; >> Call Site 2 <<
	.uleb128 Ltmp860-Ltmp853                ;   Call between Ltmp853 and Ltmp860
	.uleb128 Ltmp861-Lfunc_begin18          ;     jumps to Ltmp861
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp860-Lfunc_begin18          ; >> Call Site 3 <<
	.uleb128 Ltmp862-Ltmp860                ;   Call between Ltmp860 and Ltmp862
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp862-Lfunc_begin18          ; >> Call Site 4 <<
	.uleb128 Ltmp865-Ltmp862                ;   Call between Ltmp862 and Ltmp865
	.uleb128 Ltmp866-Lfunc_begin18          ;     jumps to Ltmp866
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp865-Lfunc_begin18          ; >> Call Site 5 <<
	.uleb128 Lfunc_end18-Ltmp865            ;   Call between Ltmp865 and Lfunc_end18
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end18:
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
Ltmp2224:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2224
Lttbase18:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_refresh             ; -- Begin function touchguard_refresh
	.p2align	2
_touchguard_refresh:                    ; @touchguard_refresh
Lfunc_begin19:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception19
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
	b.ne	LBB27_3
; %bb.1:
	adrp	x8, _gPrefEnabledValid@PAGE
	strb	wzr, [x8, _gPrefEnabledValid@PAGEOFF]
Ltmp867:
	bl	_tg_drop_stale_window_if_needed
Ltmp868:
; %bb.2:
Ltmp869:
	mov	w0, #1                          ; =0x1
	bl	_tg_apply_state
Ltmp870:
LBB27_3:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB27_4:
Ltmp871:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB27_9
; %bb.5:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh960:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh961:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh962:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh963:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp872:
	str	x19, [sp]
Lloh964:
	adrp	x2, l__unnamed_cfstring_.159@PAGE
Lloh965:
	add	x2, x2, l__unnamed_cfstring_.159@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp873:
; %bb.6:
Ltmp874:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp875:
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
	tbz	x16, #62, Ltmp2225
	brk	#0xc471
Ltmp2225:
	b	_objc_end_catch
LBB27_8:
Ltmp876:
	mov	x19, x0
	bl	_objc_end_catch
LBB27_9:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh964, Lloh965
	.loh AdrpLdr	Lloh962, Lloh963
	.loh AdrpAdrp	Lloh960, Lloh962
	.loh AdrpLdr	Lloh960, Lloh961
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
	.uleb128 Ltmp867-Lfunc_begin19          ; >> Call Site 1 <<
	.uleb128 Ltmp870-Ltmp867                ;   Call between Ltmp867 and Ltmp870
	.uleb128 Ltmp871-Lfunc_begin19          ;     jumps to Ltmp871
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp870-Lfunc_begin19          ; >> Call Site 2 <<
	.uleb128 Ltmp872-Ltmp870                ;   Call between Ltmp870 and Ltmp872
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp872-Lfunc_begin19          ; >> Call Site 3 <<
	.uleb128 Ltmp875-Ltmp872                ;   Call between Ltmp872 and Ltmp875
	.uleb128 Ltmp876-Lfunc_begin19          ;     jumps to Ltmp876
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp875-Lfunc_begin19          ; >> Call Site 4 <<
	.uleb128 Lfunc_end19-Ltmp875            ;   Call between Ltmp875 and Lfunc_end19
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end19:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2226:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2226
Lttbase19:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_status              ; -- Begin function touchguard_status
	.p2align	2
_touchguard_status:                     ; @touchguard_status
Lfunc_begin20:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception20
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
	sub	sp, sp, #3824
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
Lloh966:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh967:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh968:
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB28_3
; %bb.1:
Lloh969:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh970:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh971:
	ldr	w8, [x8]
Lloh972:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh973:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh974:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB28_8
; %bb.2:
Ltmp887:
	bl	_tg_validate_bridge_generation
Ltmp888:
	b	LBB28_13
LBB28_3:
Lloh975:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh976:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
	str	x8, [sp, #3072]
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh977:
	adrp	x21, _g_rl_ready@GOTPAGE
Lloh978:
	ldr	x21, [x21, _g_rl_ready@GOTPAGEOFF]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	w8, [x21]
	cmp	w8, #0
	cset	w2, ne
Lloh979:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh980:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh981:
	adrp	x8, l__unnamed_cfstring_.162@PAGE
Lloh982:
	add	x8, x8, l__unnamed_cfstring_.162@PAGEOFF
Lloh983:
	adrp	x9, l__unnamed_cfstring_@PAGE
Lloh984:
	add	x9, x9, l__unnamed_cfstring_@PAGEOFF
	str	x0, [sp, #3440]
	str	x9, [sp, #3448]
Lloh985:
	adrp	x9, l__unnamed_cfstring_.165@PAGE
Lloh986:
	add	x9, x9, l__unnamed_cfstring_.165@PAGEOFF
	str	x8, [sp, #3080]
	str	x9, [sp, #3088]
Lloh987:
	adrp	x8, l__unnamed_cfstring_.168@PAGE
Lloh988:
	add	x8, x8, l__unnamed_cfstring_.168@PAGEOFF
Lloh989:
	adrp	x9, l__unnamed_cfstring_.171@PAGE
Lloh990:
	add	x9, x9, l__unnamed_cfstring_.171@PAGEOFF
Lloh991:
	adrp	x23, ___kCFBooleanFalse@GOTPAGE
Lloh992:
	ldr	x23, [x23, ___kCFBooleanFalse@GOTPAGEOFF]
	str	x8, [sp, #3456]
	str	x23, [sp, #3464]
Lloh993:
	adrp	x8, l__unnamed_cfstring_.174@PAGE
Lloh994:
	add	x8, x8, l__unnamed_cfstring_.174@PAGEOFF
	str	x9, [sp, #3096]
	str	x8, [sp, #3104]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	w8, [x21]
	cmp	w8, #0
Lloh995:
	adrp	x8, _g_inj_ready@GOTPAGE
Lloh996:
	ldr	x8, [x8, _g_inj_ready@GOTPAGEOFF]
Lloh997:
	ldr	w8, [x8]
	ccmp	w8, #0, #4, ne
	cset	w2, ne
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh998:
	adrp	x8, l__unnamed_cfstring_.177@PAGE
Lloh999:
	add	x8, x8, l__unnamed_cfstring_.177@PAGEOFF
	str	x0, [sp, #3472]
	str	x23, [sp, #3480]
Lloh1000:
	adrp	x9, l__unnamed_cfstring_.180@PAGE
Lloh1001:
	add	x9, x9, l__unnamed_cfstring_.180@PAGEOFF
	str	x8, [sp, #3112]
	str	x9, [sp, #3120]
Lloh1002:
	adrp	x8, l__unnamed_cfstring_.183@PAGE
Lloh1003:
	add	x8, x8, l__unnamed_cfstring_.183@PAGEOFF
Lloh1004:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh1005:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
	str	x23, [sp, #3488]
	str	x9, [sp, #3496]
Lloh1006:
	adrp	x9, l__unnamed_cfstring_.186@PAGE
Lloh1007:
	add	x9, x9, l__unnamed_cfstring_.186@PAGEOFF
	str	x8, [sp, #3128]
	str	x9, [sp, #3136]
Lloh1008:
	adrp	x8, l__unnamed_cfstring_.189@PAGE
Lloh1009:
	add	x8, x8, l__unnamed_cfstring_.189@PAGEOFF
Lloh1010:
	adrp	x9, l__unnamed_cfstring_.192@PAGE
Lloh1011:
	add	x9, x9, l__unnamed_cfstring_.192@PAGEOFF
	str	x8, [sp, #3504]
	str	x23, [sp, #3512]
Lloh1012:
	adrp	x8, l__unnamed_cfstring_.86@PAGE
Lloh1013:
	add	x8, x8, l__unnamed_cfstring_.86@PAGEOFF
	str	x9, [sp, #3144]
	str	x8, [sp, #3152]
Lloh1014:
	adrp	x8, l__unnamed_cfstring_.195@PAGE
Lloh1015:
	add	x8, x8, l__unnamed_cfstring_.195@PAGEOFF
Lloh1016:
	adrp	x9, l__unnamed_nsconstantintegernumber_@PAGE
Lloh1017:
	add	x9, x9, l__unnamed_nsconstantintegernumber_@PAGEOFF
	str	x23, [sp, #3520]
	str	x9, [sp, #3528]
Lloh1018:
	adrp	x9, l__unnamed_cfstring_.199@PAGE
Lloh1019:
	add	x9, x9, l__unnamed_cfstring_.199@PAGEOFF
	str	x8, [sp, #3160]
	str	x9, [sp, #3168]
Lloh1020:
	adrp	x8, l__unnamed_nsconstantintegernumber_.201@PAGE
Lloh1021:
	add	x8, x8, l__unnamed_nsconstantintegernumber_.201@PAGEOFF
Lloh1022:
	adrp	x9, l__unnamed_cfstring_.204@PAGE
Lloh1023:
	add	x9, x9, l__unnamed_cfstring_.204@PAGEOFF
Lloh1024:
	adrp	x10, l__unnamed_nsconstantintegernumber_.206@PAGE
Lloh1025:
	add	x10, x10, l__unnamed_nsconstantintegernumber_.206@PAGEOFF
	str	x8, [sp, #3536]
	str	x10, [sp, #3544]
Lloh1026:
	adrp	x10, l__unnamed_cfstring_.209@PAGE
Lloh1027:
	add	x10, x10, l__unnamed_cfstring_.209@PAGEOFF
	str	x9, [sp, #3176]
	str	x10, [sp, #3184]
Lloh1028:
	adrp	x9, l__unnamed_cfstring_.212@PAGE
Lloh1029:
	add	x9, x9, l__unnamed_cfstring_.212@PAGEOFF
Lloh1030:
	adrp	x25, l__unnamed_nsconstantintegernumber_.214@PAGE
Lloh1031:
	add	x25, x25, l__unnamed_nsconstantintegernumber_.214@PAGEOFF
	str	x8, [sp, #3552]
	str	x25, [sp, #3560]
Lloh1032:
	adrp	x8, l__unnamed_cfstring_.217@PAGE
Lloh1033:
	add	x8, x8, l__unnamed_cfstring_.217@PAGEOFF
	str	x9, [sp, #3192]
	str	x8, [sp, #3200]
Lloh1034:
	adrp	x8, l__unnamed_cfstring_.220@PAGE
Lloh1035:
	add	x8, x8, l__unnamed_cfstring_.220@PAGEOFF
	str	x25, [sp, #3568]
	str	x25, [sp, #3576]
Lloh1036:
	adrp	x9, l__unnamed_cfstring_.223@PAGE
Lloh1037:
	add	x9, x9, l__unnamed_cfstring_.223@PAGEOFF
	str	x8, [sp, #3208]
	str	x9, [sp, #3216]
Lloh1038:
	adrp	x8, l__unnamed_cfstring_.226@PAGE
Lloh1039:
	add	x8, x8, l__unnamed_cfstring_.226@PAGEOFF
	str	x25, [sp, #3584]
	str	x25, [sp, #3592]
Lloh1040:
	adrp	x9, l__unnamed_cfstring_.229@PAGE
Lloh1041:
	add	x9, x9, l__unnamed_cfstring_.229@PAGEOFF
	str	x8, [sp, #3224]
	str	x9, [sp, #3232]
Lloh1042:
	adrp	x8, l__unnamed_cfstring_.232@PAGE
Lloh1043:
	add	x8, x8, l__unnamed_cfstring_.232@PAGEOFF
	str	x23, [sp, #3600]
	str	x23, [sp, #3608]
Lloh1044:
	adrp	x9, l__unnamed_cfstring_.235@PAGE
Lloh1045:
	add	x9, x9, l__unnamed_cfstring_.235@PAGEOFF
	str	x8, [sp, #3240]
	str	x9, [sp, #3248]
Lloh1046:
	adrp	x8, l__unnamed_cfstring_.238@PAGE
Lloh1047:
	add	x8, x8, l__unnamed_cfstring_.238@PAGEOFF
	str	x8, [sp, #3616]
Lloh1048:
	adrp	x8, l__unnamed_cfstring_.241@PAGE
Lloh1049:
	add	x8, x8, l__unnamed_cfstring_.241@PAGEOFF
	str	x8, [sp, #3256]
Lloh1050:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh1051:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1052:
	ldr	d8, [x8]
	fmov	d0, #12.00000000
	fadd	d0, d8, d0
Lloh1053:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.243@PAGE
Lloh1054:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.243@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #3624]
Lloh1055:
	adrp	x8, l__unnamed_cfstring_.246@PAGE
Lloh1056:
	add	x8, x8, l__unnamed_cfstring_.246@PAGEOFF
	str	x8, [sp, #3264]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	fmov	d0, #5.00000000
	fadd	d0, d8, d0
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh1057:
	adrp	x8, l__unnamed_cfstring_.39@PAGE
Lloh1058:
	add	x8, x8, l__unnamed_cfstring_.39@PAGEOFF
	str	x0, [sp, #3632]
	str	x8, [sp, #3640]
Lloh1059:
	adrp	x8, l__unnamed_cfstring_.249@PAGE
Lloh1060:
	add	x8, x8, l__unnamed_cfstring_.249@PAGEOFF
Lloh1061:
	adrp	x9, l__unnamed_cfstring_.252@PAGE
Lloh1062:
	add	x9, x9, l__unnamed_cfstring_.252@PAGEOFF
	str	x8, [sp, #3272]
	str	x9, [sp, #3280]
Lloh1063:
	adrp	x8, l__unnamed_cfstring_.255@PAGE
Lloh1064:
	add	x8, x8, l__unnamed_cfstring_.255@PAGEOFF
Lloh1065:
	adrp	x9, l__unnamed_cfstring_.258@PAGE
Lloh1066:
	add	x9, x9, l__unnamed_cfstring_.258@PAGEOFF
	str	x25, [sp, #3648]
	str	x25, [sp, #3656]
	str	x8, [sp, #3288]
	str	x9, [sp, #3296]
Lloh1067:
	adrp	x8, l__unnamed_cfstring_.261@PAGE
Lloh1068:
	add	x8, x8, l__unnamed_cfstring_.261@PAGEOFF
	str	x25, [sp, #3664]
	str	x25, [sp, #3672]
Lloh1069:
	adrp	x9, l__unnamed_cfstring_.264@PAGE
Lloh1070:
	add	x9, x9, l__unnamed_cfstring_.264@PAGEOFF
Lloh1071:
	adrp	x10, l__unnamed_cfstring_.267@PAGE
Lloh1072:
	add	x10, x10, l__unnamed_cfstring_.267@PAGEOFF
	str	x8, [sp, #3304]
	str	x9, [sp, #3312]
	str	x25, [sp, #3680]
	str	x23, [sp, #3688]
Lloh1073:
	adrp	x8, l__unnamed_cfstring_.270@PAGE
Lloh1074:
	add	x8, x8, l__unnamed_cfstring_.270@PAGEOFF
	str	x10, [sp, #3320]
	str	x8, [sp, #3328]
Lloh1075:
	adrp	x8, l__unnamed_cfstring_.273@PAGE
Lloh1076:
	add	x8, x8, l__unnamed_cfstring_.273@PAGEOFF
Lloh1077:
	adrp	x9, l__unnamed_cfstring_.276@PAGE
Lloh1078:
	add	x9, x9, l__unnamed_cfstring_.276@PAGEOFF
	str	x25, [sp, #3696]
	str	x25, [sp, #3704]
	str	x8, [sp, #3336]
	str	x9, [sp, #3344]
Lloh1079:
	adrp	x8, l__unnamed_cfstring_.279@PAGE
Lloh1080:
	add	x8, x8, l__unnamed_cfstring_.279@PAGEOFF
	str	x25, [sp, #3712]
	str	x25, [sp, #3720]
Lloh1081:
	adrp	x9, l__unnamed_cfstring_.69@PAGE
Lloh1082:
	add	x9, x9, l__unnamed_cfstring_.69@PAGEOFF
Lloh1083:
	adrp	x10, ___NSArray0__struct@GOTPAGE
Lloh1084:
	ldr	x10, [x10, ___NSArray0__struct@GOTPAGEOFF]
	str	x8, [sp, #3352]
	str	x9, [sp, #3360]
Lloh1085:
	adrp	x8, l__unnamed_cfstring_.282@PAGE
Lloh1086:
	add	x8, x8, l__unnamed_cfstring_.282@PAGEOFF
Lloh1087:
	adrp	x9, l__unnamed_cfstring_.285@PAGE
Lloh1088:
	add	x9, x9, l__unnamed_cfstring_.285@PAGEOFF
	str	x8, [sp, #3368]
	str	x9, [sp, #3376]
Lloh1089:
	adrp	x8, l__unnamed_nsdictionary_.292@PAGE
Lloh1090:
	add	x8, x8, l__unnamed_nsdictionary_.292@PAGEOFF
Lloh1091:
	adrp	x9, l__unnamed_cfstring_.295@PAGE
Lloh1092:
	add	x9, x9, l__unnamed_cfstring_.295@PAGEOFF
	str	x10, [sp, #3728]
	str	x25, [sp, #3736]
	str	x8, [sp, #3744]
	str	x10, [sp, #3752]
Lloh1093:
	adrp	x8, l__unnamed_cfstring_.298@PAGE
Lloh1094:
	add	x8, x8, l__unnamed_cfstring_.298@PAGEOFF
	str	x9, [sp, #3384]
	str	x8, [sp, #3392]
Lloh1095:
	adrp	x8, l__unnamed_cfstring_.301@PAGE
Lloh1096:
	add	x8, x8, l__unnamed_cfstring_.301@PAGEOFF
Lloh1097:
	adrp	x9, l__unnamed_cfstring_.12@PAGE
Lloh1098:
	add	x9, x9, l__unnamed_cfstring_.12@PAGEOFF
	str	x23, [sp, #3760]
	str	x9, [sp, #3768]
Lloh1099:
	adrp	x9, l__unnamed_cfstring_.304@PAGE
Lloh1100:
	add	x9, x9, l__unnamed_cfstring_.304@PAGEOFF
Lloh1101:
	adrp	x10, l__unnamed_cfstring_.307@PAGE
Lloh1102:
	add	x10, x10, l__unnamed_cfstring_.307@PAGEOFF
	str	x8, [sp, #3400]
	str	x9, [sp, #3408]
	str	x25, [sp, #3776]
	str	x23, [sp, #3784]
Lloh1103:
	adrp	x8, l__unnamed_cfstring_.310@PAGE
Lloh1104:
	add	x8, x8, l__unnamed_cfstring_.310@PAGEOFF
	str	x10, [sp, #3416]
	str	x8, [sp, #3424]
Lloh1105:
	adrp	x8, l__unnamed_cfstring_.313@PAGE
Lloh1106:
	add	x8, x8, l__unnamed_cfstring_.313@PAGEOFF
	str	x8, [sp, #3432]
Lloh1107:
	adrp	x8, l__unnamed_nsdictionary_.323@PAGE
Lloh1108:
	add	x8, x8, l__unnamed_nsdictionary_.323@PAGEOFF
	str	x23, [sp, #3792]
	str	x8, [sp, #3800]
Lloh1109:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1110:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1111:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1112:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp877:
	add	x2, sp, #3440
	add	x3, sp, #3072
	mov	w4, #46                         ; =0x2e
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp878:
; %bb.4:
Ltmp879:
	mov	x27, x0
	mov	x0, x22
	bl	_objc_release
Ltmp880:
; %bb.5:
Ltmp881:
	mov	x0, x21
	bl	_objc_release
Ltmp882:
; %bb.6:
Ltmp883:
	mov	x0, x20
	bl	_objc_release
Ltmp884:
; %bb.7:
Ltmp885:
	mov	x0, x19
	bl	_objc_release
Ltmp886:
	b	LBB28_262
LBB28_8:
Ltmp889:
	bl	_tg_check_failures
Ltmp890:
; %bb.9:
Ltmp891:
	bl	_tg_validate_bridge_generation
Ltmp892:
; %bb.10:
Ltmp893:
	bl	_tg_refresh_geometry
Ltmp894:
; %bb.11:
	cmp	w0, #1
	b.lt	LBB28_13
; %bb.12:
Ltmp895:
	bl	_tg_schedule_rings
Ltmp896:
LBB28_13:
Ltmp898:
Lloh1113:
	adrp	x0, _gLock@PAGE
Lloh1114:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp899:
; %bb.14:
Lloh1115:
	adrp	x8, _gState@PAGE
Lloh1116:
	add	x8, x8, _gState@PAGEOFF
	ldrb	w10, [x8]
	ldrb	w9, [x8, #1]
	stp	w9, w10, [sp, #172]             ; 8-byte Folded Spill
	ldrb	w9, [x8, #2]
	str	w9, [sp, #168]                  ; 4-byte Folded Spill
	ldp	d9, d8, [x8, #8]
	ldp	d15, d13, [x8, #24]
	ldr	d10, [x8, #2360]
	ldr	w27, [x8, #2368]
	ldr	w26, [x8, #2372]
	ldr	w10, [x8, #2376]
	ldrb	w25, [x8, #2380]
	ldr	d14, [x8, #2392]
	ldr	d12, [x8, #2400]
	ldr	d11, [x8, #2408]
	ldr	d0, [x8, #2416]
	str	d0, [sp, #152]                  ; 8-byte Folded Spill
	ldr	w24, [x8, #2424]
	ldr	w9, [x8, #2428]
	str	w9, [sp, #180]                  ; 4-byte Folded Spill
	ldr	w9, [x8, #2432]
	stp	w9, w10, [sp, #192]             ; 8-byte Folded Spill
	ldr	d1, [x8, #2440]
	ldr	d0, [x8, #2448]
	stp	d0, d1, [sp, #120]              ; 16-byte Folded Spill
	ldr	d1, [x8, #2456]
	ldr	d0, [x8, #2464]
	stp	d0, d1, [sp, #104]              ; 16-byte Folded Spill
	ldr	d1, [x8, #2472]
	ldr	d0, [x8, #2480]
	stp	d0, d1, [sp, #80]               ; 16-byte Folded Spill
	ldr	d1, [x8, #2488]
	ldr	d0, [x8, #2496]
	stp	d0, d1, [sp, #64]               ; 16-byte Folded Spill
	ldr	d1, [x8, #2504]
	ldr	d2, [x8, #2512]
	ldr	d0, [x8, #2520]
	str	d0, [sp, #24]                   ; 8-byte Folded Spill
	ldr	d0, [x8, #2528]
	stp	d0, d2, [sp, #32]               ; 16-byte Folded Spill
	ldr	d0, [x8, #2536]
	str	d0, [sp, #144]                  ; 8-byte Folded Spill
	ldr	w21, [x8, #1576]
	cmp	w21, #64
	ldr	d0, [x8, #2544]
	stp	d0, d1, [sp, #48]               ; 16-byte Folded Spill
	mov	w9, #64                         ; =0x40
	csel	w23, w21, w9, lt
	ldrb	w22, [x8, #2579]
	cmp	w21, #0
	b.le	LBB28_16
; %bb.15:
	add	w8, w23, w23, lsl #1
	lsl	w2, w8, #3
Lloh1117:
	adrp	x1, _gState@PAGE+40
Lloh1118:
	add	x1, x1, _gState@PAGEOFF+40
	add	x0, sp, #1536
	mov	w3, #1536                       ; =0x600
	bl	___memcpy_chk
LBB28_16:
Lloh1119:
	adrp	x8, _gState@PAGE+2352
Lloh1120:
	ldr	w9, [x8, _gState@PAGEOFF+2352]
	cmp	w9, #16
	mov	w8, #16                         ; =0x10
	csel	w8, w9, w8, lt
	str	w9, [sp, #264]                  ; 4-byte Folded Spill
	cmp	w9, #1
	str	x8, [sp, #216]                  ; 8-byte Folded Spill
	b.lt	LBB28_18
; %bb.17:
	ubfiz	x19, x8, #2, #32
	add	x8, x19, w8, uxtw
	lsl	x2, x8, #3
Lloh1121:
	adrp	x20, _gState@PAGE+1584
Lloh1122:
	add	x20, x20, _gState@PAGEOFF+1584
	add	x0, sp, #896
	mov	x1, x20
	mov	w3, #640                        ; =0x280
	bl	___memcpy_chk
	add	x0, sp, #832
	add	x1, x20, #640
	mov	x2, x19
	mov	w3, #64                         ; =0x40
	bl	___memcpy_chk
	add	x0, sp, #768
	add	x1, x20, #704
	mov	x2, x19
	mov	w3, #64                         ; =0x40
	bl	___memcpy_chk
	b	LBB28_19
LBB28_18:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #864]
	stp	q0, q0, [sp, #832]
	stp	q0, q0, [sp, #768]
	stp	q0, q0, [sp, #800]
LBB28_19:
Lloh1123:
	adrp	x8, _gPointCount@PAGE
Lloh1124:
	ldr	w19, [x8, _gPointCount@PAGEOFF]
Ltmp900:
Lloh1125:
	adrp	x0, _gLock@PAGE
Lloh1126:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp901:
; %bb.20:
Ltmp903:
	bl	_CACurrentMediaTime
Ltmp904:
; %bb.21:
	str	w19, [sp, #140]                 ; 4-byte Folded Spill
	str	w24, [sp, #100]                 ; 4-byte Folded Spill
	str	x23, [sp, #224]                 ; 8-byte Folded Spill
	str	w22, [sp, #20]                  ; 4-byte Folded Spill
	fsub	d1, d0, d14
	str	w25, [sp, #164]                 ; 4-byte Folded Spill
	tst	w25, #0x1
	movi.2d	v2, #0000000000000000
	fcsel	d1, d1, d2, ne
	fsub	d0, d12, d0
	fcsel	d0, d0, d2, ne
	fcmp	d1, #0.0
	fcsel	d14, d2, d1, mi
	fcmp	d0, #0.0
	fcsel	d12, d2, d0, mi
Lloh1127:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGE
Lloh1128:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGEOFF]
Lloh1129:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.326@PAGE
Lloh1130:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.326@PAGEOFF]
Ltmp906:
	str	x1, [sp, #256]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]                  ; 8-byte Folded Spill
Ltmp907:
; %bb.22:
	stp	w26, w27, [sp, #184]            ; 8-byte Folded Spill
	cmp	w21, #1
	b.lt	LBB28_36
; %bb.23:
	mov	x19, #0                         ; =0x0
Lloh1131:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh1132:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Lloh1133:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.243@PAGE
Lloh1134:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.243@PAGEOFF]
Lloh1135:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1136:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
	stp	x8, x9, [sp, #272]              ; 16-byte Folded Spill
Lloh1137:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.340@PAGE
Lloh1138:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	add	x8, sp, #1536
	add	x21, x8, #16
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
LBB28_24:                               ; =>This Inner Loop Header: Depth=1
Lloh1139:
	adrp	x8, l__unnamed_cfstring_.329@PAGE
Lloh1140:
	add	x8, x8, l__unnamed_cfstring_.329@PAGEOFF
	str	x8, [sp, #704]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp909:
	ldr	x1, [sp, #280]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp910:
; %bb.25:                               ;   in Loop: Header=BB28_24 Depth=1
	mov	x25, x0
	str	x0, [sp, #736]
Lloh1141:
	adrp	x8, l__unnamed_cfstring_.332@PAGE
Lloh1142:
	add	x8, x8, l__unnamed_cfstring_.332@PAGEOFF
	str	x8, [sp, #712]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldur	d0, [x21, #-16]
Ltmp911:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp912:
; %bb.26:                               ;   in Loop: Header=BB28_24 Depth=1
	mov	x26, x0
	str	x0, [sp, #744]
Lloh1143:
	adrp	x8, l__unnamed_cfstring_.335@PAGE
Lloh1144:
	add	x8, x8, l__unnamed_cfstring_.335@PAGEOFF
	str	x8, [sp, #720]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldur	d0, [x21, #-8]
Ltmp913:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp914:
; %bb.27:                               ;   in Loop: Header=BB28_24 Depth=1
	mov	x27, x0
	str	x0, [sp, #752]
Lloh1145:
	adrp	x8, l__unnamed_cfstring_.338@PAGE
Lloh1146:
	add	x8, x8, l__unnamed_cfstring_.338@PAGEOFF
	str	x8, [sp, #728]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [x21], #24
Ltmp915:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp916:
; %bb.28:                               ;   in Loop: Header=BB28_24 Depth=1
	mov	x28, x0
	str	x0, [sp, #760]
Lloh1147:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1148:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Ltmp917:
	add	x2, sp, #736
	add	x3, sp, #704
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp918:
; %bb.29:                               ;   in Loop: Header=BB28_24 Depth=1
Ltmp919:
	mov	x20, x0
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	mov	x1, x24
	mov	x2, x20
	bl	_objc_msgSend
Ltmp920:
; %bb.30:                               ;   in Loop: Header=BB28_24 Depth=1
Ltmp922:
	mov	x0, x20
	bl	_objc_release
Ltmp923:
; %bb.31:                               ;   in Loop: Header=BB28_24 Depth=1
Ltmp924:
	mov	x0, x28
	bl	_objc_release
Ltmp925:
; %bb.32:                               ;   in Loop: Header=BB28_24 Depth=1
Ltmp926:
	mov	x0, x27
	bl	_objc_release
Ltmp927:
; %bb.33:                               ;   in Loop: Header=BB28_24 Depth=1
Ltmp928:
	mov	x0, x26
	bl	_objc_release
Ltmp929:
; %bb.34:                               ;   in Loop: Header=BB28_24 Depth=1
Ltmp930:
	mov	x0, x25
	bl	_objc_release
Ltmp931:
; %bb.35:                               ;   in Loop: Header=BB28_24 Depth=1
	add	x19, x19, #1
	ldr	x8, [sp, #224]                  ; 8-byte Folded Reload
	cmp	x8, x19
	b.ne	LBB28_24
LBB28_36:
Lloh1149:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGE
Lloh1150:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGEOFF]
Ltmp932:
	ldr	x1, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #240]                  ; 8-byte Folded Spill
Ltmp933:
; %bb.37:
Lloh1151:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.243@PAGE
Lloh1152:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.243@PAGEOFF]
	str	x8, [sp, #272]                  ; 8-byte Folded Spill
	ldr	w8, [sp, #264]                  ; 4-byte Folded Reload
	cmp	w8, #1
	b.lt	LBB28_61
; %bb.38:
	mov	x27, #0                         ; =0x0
Lloh1153:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh1154:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
	str	x8, [sp, #280]                  ; 8-byte Folded Spill
Lloh1155:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1156:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
	add	x8, sp, #896
	add	x23, x8, #16
Lloh1157:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.340@PAGE
Lloh1158:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	stp	x8, x9, [sp, #200]              ; 16-byte Folded Spill
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
LBB28_39:                               ; =>This Inner Loop Header: Depth=1
Lloh1159:
	adrp	x8, l__unnamed_cfstring_.329@PAGE
Lloh1160:
	add	x8, x8, l__unnamed_cfstring_.329@PAGEOFF
	str	x8, [sp, #560]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp935:
	ldr	x1, [sp, #280]                  ; 8-byte Folded Reload
	mov	x2, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]                  ; 8-byte Folded Spill
Ltmp936:
; %bb.40:                               ;   in Loop: Header=BB28_39 Depth=1
	ldr	x8, [sp, #264]                  ; 8-byte Folded Reload
	str	x8, [sp, #632]
Lloh1161:
	adrp	x8, l__unnamed_cfstring_.343@PAGE
Lloh1162:
	add	x8, x8, l__unnamed_cfstring_.343@PAGEOFF
	str	x8, [sp, #568]
	add	x2, x27, #1
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp937:
	ldr	x1, [sp, #280]                  ; 8-byte Folded Reload
	str	x2, [sp, #248]                  ; 8-byte Folded Spill
                                        ; kill: def $w2 killed $w2 killed $x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]                  ; 8-byte Folded Spill
Ltmp938:
; %bb.41:                               ;   in Loop: Header=BB28_39 Depth=1
	ldr	x8, [sp, #256]                  ; 8-byte Folded Reload
	str	x8, [sp, #640]
Lloh1163:
	adrp	x8, l__unnamed_cfstring_.332@PAGE
Lloh1164:
	add	x8, x8, l__unnamed_cfstring_.332@PAGEOFF
	str	x8, [sp, #576]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldur	d0, [x23, #-16]
Ltmp939:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp940:
; %bb.42:                               ;   in Loop: Header=BB28_39 Depth=1
	mov	x19, x0
	str	x0, [sp, #648]
Lloh1165:
	adrp	x8, l__unnamed_cfstring_.335@PAGE
Lloh1166:
	add	x8, x8, l__unnamed_cfstring_.335@PAGEOFF
	str	x8, [sp, #584]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldur	d0, [x23, #-8]
Ltmp941:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp942:
; %bb.43:                               ;   in Loop: Header=BB28_39 Depth=1
	mov	x22, x0
	str	x0, [sp, #656]
Lloh1167:
	adrp	x8, l__unnamed_cfstring_.338@PAGE
Lloh1168:
	add	x8, x8, l__unnamed_cfstring_.338@PAGEOFF
	str	x8, [sp, #592]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [x23, #16]
Ltmp943:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp944:
; %bb.44:                               ;   in Loop: Header=BB28_39 Depth=1
	mov	x28, x0
	str	x0, [sp, #664]
Lloh1169:
	adrp	x8, l__unnamed_cfstring_.346@PAGE
Lloh1170:
	add	x8, x8, l__unnamed_cfstring_.346@PAGEOFF
	str	x8, [sp, #600]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	w2, [x23]
Ltmp945:
	ldr	x1, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp946:
; %bb.45:                               ;   in Loop: Header=BB28_39 Depth=1
	mov	x25, x0
	str	x0, [sp, #672]
Lloh1171:
	adrp	x8, l__unnamed_cfstring_.349@PAGE
Lloh1172:
	add	x8, x8, l__unnamed_cfstring_.349@PAGEOFF
	str	x8, [sp, #608]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [x23, #8]
Ltmp947:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp948:
; %bb.46:                               ;   in Loop: Header=BB28_39 Depth=1
	mov	x26, x0
	str	x0, [sp, #680]
Lloh1173:
	adrp	x8, l__unnamed_cfstring_.106@PAGE
Lloh1174:
	add	x8, x8, l__unnamed_cfstring_.106@PAGEOFF
	str	x8, [sp, #616]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	add	x8, sp, #832
	add	x8, x8, x27, lsl #2
	ldr	w8, [x8]
	cmp	w8, #0
	cset	w2, ne
Ltmp949:
	ldr	x1, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp950:
; %bb.47:                               ;   in Loop: Header=BB28_39 Depth=1
	mov	x24, x0
	str	x0, [sp, #688]
Lloh1175:
	adrp	x8, l__unnamed_cfstring_.352@PAGE
Lloh1176:
	add	x8, x8, l__unnamed_cfstring_.352@PAGEOFF
	str	x8, [sp, #624]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	add	x8, sp, #768
	add	x8, x8, x27, lsl #2
	ldr	w8, [x8]
	cmp	w8, #0
	cset	w2, ne
Ltmp951:
	ldr	x1, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp952:
; %bb.48:                               ;   in Loop: Header=BB28_39 Depth=1
	mov	x27, x0
	str	x0, [sp, #696]
Lloh1177:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1178:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Ltmp953:
	add	x2, sp, #632
	add	x3, sp, #560
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	mov	w4, #9                          ; =0x9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp954:
; %bb.49:                               ;   in Loop: Header=BB28_39 Depth=1
Ltmp955:
	mov	x20, x0
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
Ltmp956:
; %bb.50:                               ;   in Loop: Header=BB28_39 Depth=1
Ltmp958:
	mov	x0, x20
	bl	_objc_release
Ltmp959:
; %bb.51:                               ;   in Loop: Header=BB28_39 Depth=1
Ltmp960:
	mov	x0, x27
	bl	_objc_release
Ltmp961:
; %bb.52:                               ;   in Loop: Header=BB28_39 Depth=1
Ltmp962:
	mov	x0, x24
	bl	_objc_release
Ltmp963:
; %bb.53:                               ;   in Loop: Header=BB28_39 Depth=1
Ltmp964:
	mov	x0, x26
	bl	_objc_release
Ltmp965:
; %bb.54:                               ;   in Loop: Header=BB28_39 Depth=1
Ltmp966:
	mov	x0, x25
	bl	_objc_release
Ltmp967:
; %bb.55:                               ;   in Loop: Header=BB28_39 Depth=1
Ltmp968:
	mov	x0, x28
	bl	_objc_release
Ltmp969:
; %bb.56:                               ;   in Loop: Header=BB28_39 Depth=1
Ltmp970:
	mov	x0, x22
	bl	_objc_release
Ltmp971:
; %bb.57:                               ;   in Loop: Header=BB28_39 Depth=1
Ltmp972:
	mov	x0, x19
	bl	_objc_release
Ltmp973:
; %bb.58:                               ;   in Loop: Header=BB28_39 Depth=1
Ltmp974:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp975:
; %bb.59:                               ;   in Loop: Header=BB28_39 Depth=1
Ltmp976:
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp977:
; %bb.60:                               ;   in Loop: Header=BB28_39 Depth=1
	add	x23, x23, #40
	ldr	x9, [sp, #248]                  ; 8-byte Folded Reload
	mov	x27, x9
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
	cmp	x8, x9
	b.ne	LBB28_39
LBB28_61:
Lloh1179:
	adrp	x8, l__unnamed_cfstring_.189@PAGE
Lloh1180:
	add	x8, x8, l__unnamed_cfstring_.189@PAGEOFF
Lloh1181:
	adrp	x9, l__unnamed_cfstring_.355@PAGE
Lloh1182:
	add	x9, x9, l__unnamed_cfstring_.355@PAGEOFF
	ldr	w10, [sp, #196]                 ; 4-byte Folded Reload
	cmp	w10, #1
	csel	x8, x9, x8, eq
Lloh1183:
	adrp	x9, l__unnamed_cfstring_.86@PAGE
Lloh1184:
	add	x9, x9, l__unnamed_cfstring_.86@PAGEOFF
	cmp	w10, #2
	csel	x0, x9, x8, eq
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
	bl	_objc_retain
Lloh1185:
	adrp	x8, l__unnamed_cfstring_.288@PAGE
Lloh1186:
	add	x8, x8, l__unnamed_cfstring_.288@PAGEOFF
	str	x8, [sp, #496]
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp978:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	mov.16b	v0, v10
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp979:
; %bb.62:
	mov	x19, x0
	str	x0, [sp, #528]
Lloh1187:
	adrp	x8, l__unnamed_cfstring_.95@PAGE
Lloh1188:
	add	x8, x8, l__unnamed_cfstring_.95@PAGEOFF
	str	x8, [sp, #504]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1189:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh1190:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Ltmp980:
	mov	x1, x26
	ldr	w2, [sp, #188]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp981:
; %bb.63:
	mov	x20, x0
	str	x0, [sp, #536]
Lloh1191:
	adrp	x8, l__unnamed_cfstring_.106@PAGE
Lloh1192:
	add	x8, x8, l__unnamed_cfstring_.106@PAGEOFF
	str	x8, [sp, #512]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp982:
	mov	x1, x26
	ldr	w2, [sp, #184]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp983:
; %bb.64:
	mov	x21, x0
Lloh1193:
	adrp	x8, l__unnamed_cfstring_.103@PAGE
Lloh1194:
	add	x8, x8, l__unnamed_cfstring_.103@PAGEOFF
	str	x8, [sp, #520]
	str	x0, [sp, #544]
	ldr	x8, [sp, #240]                  ; 8-byte Folded Reload
	str	x8, [sp, #552]
Lloh1195:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1196:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1197:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1198:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp984:
	add	x2, sp, #528
	add	x3, sp, #496
	str	x1, [sp, #208]                  ; 8-byte Folded Spill
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]                  ; 8-byte Folded Spill
Ltmp985:
; %bb.65:
Ltmp987:
	mov	x0, x21
	bl	_objc_release
Ltmp988:
; %bb.66:
Ltmp989:
	mov	x0, x20
	bl	_objc_release
Ltmp990:
; %bb.67:
Ltmp991:
	mov	x0, x19
	bl	_objc_release
Ltmp992:
; %bb.68:
Lloh1199:
	adrp	x8, l__unnamed_cfstring_.39@PAGE
Lloh1200:
	add	x8, x8, l__unnamed_cfstring_.39@PAGEOFF
Lloh1201:
	adrp	x9, l__unnamed_cfstring_.36@PAGE
Lloh1202:
	add	x9, x9, l__unnamed_cfstring_.36@PAGEOFF
	ldr	w10, [sp, #180]                 ; 4-byte Folded Reload
	cmp	w10, #1
	csel	x0, x9, x8, eq
	str	x0, [sp, #264]                  ; 8-byte Folded Spill
	bl	_objc_retain
Lloh1203:
	adrp	x8, _gRingLayers@PAGE
Lloh1204:
	ldr	x0, [x8, _gRingLayers@PAGEOFF]
	cbz	x0, LBB28_71
; %bb.69:
Lloh1205:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.357@PAGE
Lloh1206:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.357@PAGEOFF]
Ltmp993:
	bl	_objc_msgSend
Ltmp994:
; %bb.70:
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
	b	LBB28_72
LBB28_71:
	str	xzr, [sp, #216]                 ; 8-byte Folded Spill
LBB28_72:
	adrp	x21, _gWin@PAGE
	ldr	x0, [x21, _gWin@PAGEOFF]
	adrp	x20, _OBJC_SELECTOR_REFERENCES_.361@PAGE
	cbz	x0, LBB28_76
; %bb.73:
Lloh1207:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.359@PAGE
Lloh1208:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.359@PAGEOFF]
	mov	w22, #1                         ; =0x1
Ltmp996:
	bl	_objc_msgSend
Ltmp997:
; %bb.74:
	mov	x28, x0
	ldr	x0, [x21, _gWin@PAGEOFF]
	ldr	x1, [x20, _OBJC_SELECTOR_REFERENCES_.361@PAGEOFF]
Ltmp998:
	mov	x22, x28
	bl	_objc_msgSend
Ltmp999:
; %bb.75:
	mov	x22, x0
	b	LBB28_77
LBB28_76:
	mov	w22, #0                         ; =0x0
	mov	w28, #1                         ; =0x1
LBB28_77:
Lloh1209:
	adrp	x8, _gRoot@PAGE
Lloh1210:
	ldr	x0, [x8, _gRoot@PAGEOFF]
	cbz	x0, LBB28_82
; %bb.78:
	ldr	x1, [x20, _OBJC_SELECTOR_REFERENCES_.361@PAGEOFF]
Ltmp1001:
	bl	_objc_msgSend
Ltmp1002:
; %bb.79:
	str	w0, [sp, #248]                  ; 4-byte Folded Spill
	b	LBB28_83
LBB28_80:
Ltmp1003:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB28_279
; %bb.81:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB28_82:
	str	wzr, [sp, #248]                 ; 4-byte Folded Spill
LBB28_83:
Lloh1211:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.362@PAGE
Lloh1212:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.362@PAGEOFF]
Lloh1213:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.364@PAGE
Lloh1214:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.364@PAGEOFF]
Ltmp1004:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1005:
; %bb.84:
	mov	x27, x0
Lloh1215:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.366@PAGE
Lloh1216:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.366@PAGEOFF]
Ltmp1006:
Lloh1217:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh1218:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh1219:
	adrp	x3, l__unnamed_cfstring_.57@PAGE
Lloh1220:
	add	x3, x3, l__unnamed_cfstring_.57@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1007:
; %bb.85:
Ltmp1008:
Lloh1221:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh1222:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
Lloh1223:
	adrp	x3, l__unnamed_cfstring_.162@PAGE
Lloh1224:
	add	x3, x3, l__unnamed_cfstring_.162@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1009:
; %bb.86:
Ltmp1010:
Lloh1225:
	adrp	x2, l__unnamed_cfstring_.168@PAGE
Lloh1226:
	add	x2, x2, l__unnamed_cfstring_.168@PAGEOFF
Lloh1227:
	adrp	x3, l__unnamed_cfstring_.165@PAGE
Lloh1228:
	add	x3, x3, l__unnamed_cfstring_.165@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1011:
; %bb.87:
Ltmp1012:
Lloh1229:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh1230:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh1231:
	adrp	x3, l__unnamed_cfstring_.171@PAGE
Lloh1232:
	add	x3, x3, l__unnamed_cfstring_.171@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1013:
; %bb.88:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1233:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1234:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1235:
	ldr	w8, [x8]
	cmp	w8, #0
Lloh1236:
	adrp	x8, _g_inj_ready@GOTPAGE
Lloh1237:
	ldr	x8, [x8, _g_inj_ready@GOTPAGEOFF]
Lloh1238:
	ldr	w8, [x8]
	ccmp	w8, #0, #4, ne
	cset	w2, ne
Ltmp1014:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1015:
; %bb.89:
Ltmp1016:
	mov	x19, x0
Lloh1239:
	adrp	x3, l__unnamed_cfstring_.174@PAGE
Lloh1240:
	add	x3, x3, l__unnamed_cfstring_.174@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1017:
; %bb.90:
Ltmp1018:
	mov	x0, x19
	bl	_objc_release
Ltmp1019:
; %bb.91:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1241:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh1242:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.92@PAGEOFF]
Ltmp1020:
	ldr	w8, [sp, #176]                  ; 4-byte Folded Reload
	and	w2, w8, #0x1
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1021:
; %bb.92:
Ltmp1022:
	mov	x19, x0
Lloh1243:
	adrp	x3, l__unnamed_cfstring_.177@PAGE
Lloh1244:
	add	x3, x3, l__unnamed_cfstring_.177@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1023:
; %bb.93:
Ltmp1024:
	mov	x0, x19
	bl	_objc_release
Ltmp1025:
; %bb.94:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1026:
	ldr	w8, [sp, #172]                  ; 4-byte Folded Reload
	and	w2, w8, #0x1
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1027:
; %bb.95:
Ltmp1028:
	mov	x19, x0
Lloh1245:
	adrp	x3, l__unnamed_cfstring_.180@PAGE
Lloh1246:
	add	x3, x3, l__unnamed_cfstring_.180@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1029:
; %bb.96:
Ltmp1030:
	mov	x0, x19
	bl	_objc_release
Ltmp1031:
; %bb.97:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1032:
	ldr	w8, [sp, #168]                  ; 4-byte Folded Reload
	and	w2, w8, #0x1
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1033:
; %bb.98:
Ltmp1034:
	mov	x19, x0
Lloh1247:
	adrp	x3, l__unnamed_cfstring_.183@PAGE
Lloh1248:
	add	x3, x3, l__unnamed_cfstring_.183@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1035:
; %bb.99:
Ltmp1036:
	mov	x0, x19
	bl	_objc_release
Ltmp1037:
; %bb.100:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1038:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1039:
; %bb.101:
Ltmp1040:
	mov	x19, x0
Lloh1249:
	adrp	x3, l__unnamed_cfstring_.195@PAGE
Lloh1250:
	add	x3, x3, l__unnamed_cfstring_.195@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1041:
; %bb.102:
Ltmp1042:
	mov	x0, x19
	bl	_objc_release
Ltmp1043:
; %bb.103:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1044:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1045:
; %bb.104:
Ltmp1046:
	mov	x19, x0
Lloh1251:
	adrp	x3, l__unnamed_cfstring_.199@PAGE
Lloh1252:
	add	x3, x3, l__unnamed_cfstring_.199@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1047:
; %bb.105:
Ltmp1048:
	mov	x0, x19
	bl	_objc_release
Ltmp1049:
; %bb.106:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1050:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	mov.16b	v0, v15
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1051:
; %bb.107:
Ltmp1052:
	mov	x19, x0
Lloh1253:
	adrp	x3, l__unnamed_cfstring_.204@PAGE
Lloh1254:
	add	x3, x3, l__unnamed_cfstring_.204@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1053:
; %bb.108:
Ltmp1054:
	mov	x0, x19
	bl	_objc_release
Ltmp1055:
; %bb.109:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1056:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	mov.16b	v0, v13
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1057:
; %bb.110:
Ltmp1058:
	mov	x19, x0
Lloh1255:
	adrp	x3, l__unnamed_cfstring_.209@PAGE
Lloh1256:
	add	x3, x3, l__unnamed_cfstring_.209@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1059:
; %bb.111:
Ltmp1060:
	mov	x0, x19
	bl	_objc_release
Ltmp1061:
; %bb.112:
Ltmp1062:
Lloh1257:
	adrp	x3, l__unnamed_cfstring_.186@PAGE
Lloh1258:
	add	x3, x3, l__unnamed_cfstring_.186@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	ldr	x2, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1063:
; %bb.113:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	w8, [sp, #196]                  ; 4-byte Folded Reload
	cmp	w8, #0
	cset	w2, ne
Ltmp1064:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1065:
; %bb.114:
Ltmp1066:
	mov	x19, x0
Lloh1259:
	adrp	x3, l__unnamed_cfstring_.192@PAGE
Lloh1260:
	add	x3, x3, l__unnamed_cfstring_.192@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1067:
; %bb.115:
Ltmp1068:
	mov	x0, x19
	bl	_objc_release
Ltmp1069:
; %bb.116:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1070:
	ldr	w8, [sp, #164]                  ; 4-byte Folded Reload
	and	w2, w8, #0x1
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1071:
; %bb.117:
Ltmp1072:
	mov	x19, x0
Lloh1261:
	adrp	x3, l__unnamed_cfstring_.86@PAGE
Lloh1262:
	add	x3, x3, l__unnamed_cfstring_.86@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1073:
; %bb.118:
Ltmp1074:
	mov	x0, x19
	bl	_objc_release
Ltmp1075:
; %bb.119:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1076:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	mov.16b	v0, v14
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1077:
; %bb.120:
Ltmp1078:
	mov	x19, x0
Lloh1263:
	adrp	x3, l__unnamed_cfstring_.212@PAGE
Lloh1264:
	add	x3, x3, l__unnamed_cfstring_.212@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1079:
; %bb.121:
Ltmp1080:
	mov	x0, x19
	bl	_objc_release
Ltmp1081:
; %bb.122:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1082:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	mov.16b	v0, v12
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1083:
; %bb.123:
Ltmp1084:
	mov	x19, x0
Lloh1265:
	adrp	x3, l__unnamed_cfstring_.217@PAGE
Lloh1266:
	add	x3, x3, l__unnamed_cfstring_.217@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1085:
; %bb.124:
Ltmp1086:
	mov	x0, x19
	bl	_objc_release
Ltmp1087:
; %bb.125:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	fcvtzs	x2, d11
Lloh1267:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.114@PAGE
Lloh1268:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.114@PAGEOFF]
Ltmp1088:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1089:
; %bb.126:
Ltmp1090:
	mov	x19, x0
Lloh1269:
	adrp	x3, l__unnamed_cfstring_.220@PAGE
Lloh1270:
	add	x3, x3, l__unnamed_cfstring_.220@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1091:
; %bb.127:
Ltmp1092:
	mov	x0, x19
	bl	_objc_release
Ltmp1093:
; %bb.128:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [sp, #152]                  ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1094:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1095:
; %bb.129:
Ltmp1096:
	mov	x19, x0
Lloh1271:
	adrp	x3, l__unnamed_cfstring_.223@PAGE
Lloh1272:
	add	x3, x3, l__unnamed_cfstring_.223@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1097:
; %bb.130:
Ltmp1098:
	mov	x0, x19
	bl	_objc_release
Ltmp1099:
; %bb.131:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [sp, #144]                  ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1100:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1101:
; %bb.132:
Ltmp1102:
	mov	x19, x0
Lloh1273:
	adrp	x3, l__unnamed_cfstring_.369@PAGE
Lloh1274:
	add	x3, x3, l__unnamed_cfstring_.369@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1103:
; %bb.133:
Ltmp1104:
	mov	x0, x19
	bl	_objc_release
Ltmp1105:
; %bb.134:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1106:
	mov	x1, x26
	ldr	w2, [sp, #140]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1107:
; %bb.135:
Ltmp1108:
	mov	x19, x0
Lloh1275:
	adrp	x3, l__unnamed_cfstring_.226@PAGE
Lloh1276:
	add	x3, x3, l__unnamed_cfstring_.226@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1109:
; %bb.136:
Ltmp1110:
	mov	x0, x19
	bl	_objc_release
Ltmp1111:
; %bb.137:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	adrp	x8, _gWindowShown@PAGE
	ldrb	w2, [x8, _gWindowShown@PAGEOFF]
Ltmp1112:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1113:
; %bb.138:
Ltmp1114:
	mov	x19, x0
Lloh1277:
	adrp	x3, l__unnamed_cfstring_.229@PAGE
Lloh1278:
	add	x3, x3, l__unnamed_cfstring_.229@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1115:
; %bb.139:
Ltmp1116:
	mov	x0, x19
	bl	_objc_release
Ltmp1117:
; %bb.140:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	x8, [x21, _gWin@PAGEOFF]
	cmp	x8, #0
	cset	w2, ne
Ltmp1118:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1119:
; %bb.141:
Ltmp1120:
	mov	x19, x0
Lloh1279:
	adrp	x3, l__unnamed_cfstring_.232@PAGE
Lloh1280:
	add	x3, x3, l__unnamed_cfstring_.232@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1121:
; %bb.142:
Ltmp1122:
	mov	x0, x19
	bl	_objc_release
Ltmp1123:
; %bb.143:
Ltmp1124:
Lloh1281:
	adrp	x2, l__unnamed_cfstring_.238@PAGE
Lloh1282:
	add	x2, x2, l__unnamed_cfstring_.238@PAGEOFF
Lloh1283:
	adrp	x3, l__unnamed_cfstring_.235@PAGE
Lloh1284:
	add	x3, x3, l__unnamed_cfstring_.235@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1125:
; %bb.144:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1285:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh1286:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh1287:
	ldr	d8, [x8]
	fmov	d0, #12.00000000
	fadd	d0, d8, d0
Ltmp1126:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1127:
; %bb.145:
Ltmp1128:
	mov	x19, x0
Lloh1288:
	adrp	x3, l__unnamed_cfstring_.241@PAGE
Lloh1289:
	add	x3, x3, l__unnamed_cfstring_.241@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1129:
; %bb.146:
Ltmp1130:
	mov	x0, x19
	bl	_objc_release
Ltmp1131:
; %bb.147:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	fmov	d0, #5.00000000
	fadd	d0, d8, d0
Ltmp1132:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1133:
; %bb.148:
Ltmp1134:
	mov	x19, x0
Lloh1290:
	adrp	x3, l__unnamed_cfstring_.246@PAGE
Lloh1291:
	add	x3, x3, l__unnamed_cfstring_.246@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1135:
; %bb.149:
Ltmp1136:
	mov	x0, x19
	bl	_objc_release
Ltmp1137:
; %bb.150:
Ltmp1138:
Lloh1292:
	adrp	x3, l__unnamed_cfstring_.249@PAGE
Lloh1293:
	add	x3, x3, l__unnamed_cfstring_.249@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	ldr	x2, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1139:
; %bb.151:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1140:
	mov	x1, x26
	ldr	w2, [sp, #192]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1141:
; %bb.152:
Ltmp1142:
	mov	x19, x0
Lloh1294:
	adrp	x3, l__unnamed_cfstring_.252@PAGE
Lloh1295:
	add	x3, x3, l__unnamed_cfstring_.252@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1143:
; %bb.153:
Ltmp1144:
	mov	x0, x19
	bl	_objc_release
Ltmp1145:
; %bb.154:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1146:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1147:
; %bb.155:
Ltmp1148:
	mov	x19, x0
Lloh1296:
	adrp	x3, l__unnamed_cfstring_.255@PAGE
Lloh1297:
	add	x3, x3, l__unnamed_cfstring_.255@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1149:
; %bb.156:
Ltmp1150:
	mov	x0, x19
	bl	_objc_release
Ltmp1151:
; %bb.157:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1152:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1153:
; %bb.158:
Ltmp1154:
	mov	x19, x0
Lloh1298:
	adrp	x3, l__unnamed_cfstring_.258@PAGE
Lloh1299:
	add	x3, x3, l__unnamed_cfstring_.258@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1155:
; %bb.159:
Ltmp1156:
	mov	x0, x19
	bl	_objc_release
Ltmp1157:
; %bb.160:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1158:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1159:
; %bb.161:
Ltmp1160:
	mov	x19, x0
Lloh1300:
	adrp	x3, l__unnamed_cfstring_.261@PAGE
Lloh1301:
	add	x3, x3, l__unnamed_cfstring_.261@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1161:
; %bb.162:
Ltmp1162:
	mov	x0, x19
	bl	_objc_release
Ltmp1163:
; %bb.163:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1164:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1165:
; %bb.164:
Ltmp1166:
	mov	x19, x0
Lloh1302:
	adrp	x3, l__unnamed_cfstring_.264@PAGE
Lloh1303:
	add	x3, x3, l__unnamed_cfstring_.264@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1167:
; %bb.165:
Ltmp1168:
	mov	x0, x19
	bl	_objc_release
Ltmp1169:
; %bb.166:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	w8, [sp, #100]                  ; 4-byte Folded Reload
	cmp	w8, #0
	cset	w2, ne
Ltmp1170:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1171:
; %bb.167:
Ltmp1172:
	mov	x19, x0
Lloh1304:
	adrp	x3, l__unnamed_cfstring_.267@PAGE
Lloh1305:
	add	x3, x3, l__unnamed_cfstring_.267@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1173:
; %bb.168:
Ltmp1174:
	mov	x0, x19
	bl	_objc_release
Ltmp1175:
; %bb.169:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [sp, #88]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1176:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1177:
; %bb.170:
Ltmp1178:
	mov	x19, x0
Lloh1306:
	adrp	x3, l__unnamed_cfstring_.270@PAGE
Lloh1307:
	add	x3, x3, l__unnamed_cfstring_.270@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1179:
; %bb.171:
Ltmp1180:
	mov	x0, x19
	bl	_objc_release
Ltmp1181:
; %bb.172:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [sp, #80]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1182:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1183:
; %bb.173:
Ltmp1184:
	mov	x19, x0
Lloh1308:
	adrp	x3, l__unnamed_cfstring_.273@PAGE
Lloh1309:
	add	x3, x3, l__unnamed_cfstring_.273@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1185:
; %bb.174:
Ltmp1186:
	mov	x0, x19
	bl	_objc_release
Ltmp1187:
; %bb.175:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [sp, #72]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1188:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1189:
; %bb.176:
Ltmp1190:
	mov	x19, x0
Lloh1310:
	adrp	x3, l__unnamed_cfstring_.276@PAGE
Lloh1311:
	add	x3, x3, l__unnamed_cfstring_.276@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1191:
; %bb.177:
Ltmp1192:
	mov	x0, x19
	bl	_objc_release
Ltmp1193:
; %bb.178:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [sp, #64]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1194:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1195:
; %bb.179:
Ltmp1196:
	mov	x19, x0
Lloh1312:
	adrp	x3, l__unnamed_cfstring_.279@PAGE
Lloh1313:
	add	x3, x3, l__unnamed_cfstring_.279@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1197:
; %bb.180:
Ltmp1198:
	mov	x0, x19
	bl	_objc_release
Ltmp1199:
; %bb.181:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [sp, #56]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1200:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1201:
; %bb.182:
Ltmp1202:
	mov	x19, x0
Lloh1314:
	adrp	x3, l__unnamed_cfstring_.372@PAGE
Lloh1315:
	add	x3, x3, l__unnamed_cfstring_.372@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1203:
; %bb.183:
Ltmp1204:
	mov	x0, x19
	bl	_objc_release
Ltmp1205:
; %bb.184:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [sp, #48]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1206:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1207:
; %bb.185:
Ltmp1208:
	mov	x19, x0
Lloh1316:
	adrp	x3, l__unnamed_cfstring_.375@PAGE
Lloh1317:
	add	x3, x3, l__unnamed_cfstring_.375@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1209:
; %bb.186:
Ltmp1210:
	mov	x0, x19
	bl	_objc_release
Ltmp1211:
; %bb.187:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [sp, #40]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1212:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1213:
; %bb.188:
Ltmp1214:
	mov	x19, x0
Lloh1318:
	adrp	x3, l__unnamed_cfstring_.378@PAGE
Lloh1319:
	add	x3, x3, l__unnamed_cfstring_.378@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1215:
; %bb.189:
Ltmp1216:
	mov	x0, x19
	bl	_objc_release
Ltmp1217:
; %bb.190:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [sp, #32]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1218:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1219:
; %bb.191:
Ltmp1220:
	mov	x19, x0
Lloh1320:
	adrp	x3, l__unnamed_cfstring_.381@PAGE
Lloh1321:
	add	x3, x3, l__unnamed_cfstring_.381@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1221:
; %bb.192:
Ltmp1222:
	mov	x0, x19
	bl	_objc_release
Ltmp1223:
; %bb.193:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [sp, #24]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1224:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1225:
; %bb.194:
Ltmp1226:
	mov	x19, x0
Lloh1322:
	adrp	x3, l__unnamed_cfstring_.384@PAGE
Lloh1323:
	add	x3, x3, l__unnamed_cfstring_.384@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1227:
; %bb.195:
Ltmp1228:
	mov	x0, x19
	bl	_objc_release
Ltmp1229:
; %bb.196:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	adrp	x8, _gSendEventInstalled@PAGE
	ldrb	w2, [x8, _gSendEventInstalled@PAGEOFF]
Ltmp1230:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1231:
; %bb.197:
Ltmp1232:
	mov	x19, x0
Lloh1324:
	adrp	x3, l__unnamed_cfstring_.387@PAGE
Lloh1325:
	add	x3, x3, l__unnamed_cfstring_.387@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1233:
; %bb.198:
Ltmp1234:
	mov	x0, x19
	bl	_objc_release
Ltmp1235:
; %bb.199:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1326:
	adrp	x8, _gSendEventActive@PAGE
Lloh1327:
	add	x8, x8, _gSendEventActive@PAGEOFF
	ldar	w8, [x8]
	cmp	w8, #0
	cset	w2, ne
Ltmp1236:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1237:
; %bb.200:
Ltmp1238:
	mov	x19, x0
Lloh1328:
	adrp	x3, l__unnamed_cfstring_.390@PAGE
Lloh1329:
	add	x3, x3, l__unnamed_cfstring_.390@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1239:
; %bb.201:
Ltmp1240:
	mov	x0, x19
	bl	_objc_release
Ltmp1241:
; %bb.202:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	adrp	x8, _gSendEventConfirmed@PAGE
	ldrb	w2, [x8, _gSendEventConfirmed@PAGEOFF]
Ltmp1242:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1243:
; %bb.203:
Ltmp1244:
	mov	x19, x0
Lloh1330:
	adrp	x3, l__unnamed_cfstring_.393@PAGE
Lloh1331:
	add	x3, x3, l__unnamed_cfstring_.393@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1245:
; %bb.204:
Ltmp1246:
	mov	x0, x19
	bl	_objc_release
Ltmp1247:
; %bb.205:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1248:
	mov	x1, x24
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1249:
; %bb.206:
Ltmp1250:
	mov	x19, x0
Lloh1332:
	adrp	x3, l__unnamed_cfstring_.396@PAGE
Lloh1333:
	add	x3, x3, l__unnamed_cfstring_.396@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1251:
; %bb.207:
Ltmp1252:
	mov	x0, x19
	bl	_objc_release
Ltmp1253:
; %bb.208:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1254:
	mov	x1, x24
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1255:
; %bb.209:
Ltmp1256:
	mov	x19, x0
Lloh1334:
	adrp	x3, l__unnamed_cfstring_.399@PAGE
Lloh1335:
	add	x3, x3, l__unnamed_cfstring_.399@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1257:
; %bb.210:
Ltmp1258:
	mov	x0, x19
	bl	_objc_release
Ltmp1259:
; %bb.211:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1260:
	mov	x1, x24
	ldr	w2, [sp, #248]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1261:
; %bb.212:
Ltmp1262:
	mov	x19, x0
Lloh1336:
	adrp	x3, l__unnamed_cfstring_.402@PAGE
Lloh1337:
	add	x3, x3, l__unnamed_cfstring_.402@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1263:
; %bb.213:
Ltmp1264:
	mov	x0, x19
	bl	_objc_release
Ltmp1265:
; %bb.214:
Ltmp1266:
Lloh1338:
	adrp	x3, l__unnamed_cfstring_.69@PAGE
Lloh1339:
	add	x3, x3, l__unnamed_cfstring_.69@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	ldr	x2, [sp, #232]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1267:
; %bb.215:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1268:
	mov	x1, x26
	ldr	x2, [sp, #224]                  ; 8-byte Folded Reload
                                        ; kill: def $w2 killed $w2 killed $x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1269:
; %bb.216:
Ltmp1270:
	mov	x19, x0
Lloh1340:
	adrp	x3, l__unnamed_cfstring_.282@PAGE
Lloh1341:
	add	x3, x3, l__unnamed_cfstring_.282@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1271:
; %bb.217:
Ltmp1272:
	mov	x0, x19
	bl	_objc_release
Ltmp1273:
; %bb.218:
Ltmp1274:
Lloh1342:
	adrp	x3, l__unnamed_cfstring_.285@PAGE
Lloh1343:
	add	x3, x3, l__unnamed_cfstring_.285@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	ldr	x2, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1275:
; %bb.219:
Ltmp1276:
Lloh1344:
	adrp	x3, l__unnamed_cfstring_.295@PAGE
Lloh1345:
	add	x3, x3, l__unnamed_cfstring_.295@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	ldr	x2, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1277:
; %bb.220:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1278:
	ldr	w8, [sp, #20]                   ; 4-byte Folded Reload
	and	w2, w8, #0x1
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1279:
; %bb.221:
Ltmp1280:
	mov	x19, x0
Lloh1346:
	adrp	x3, l__unnamed_cfstring_.298@PAGE
Lloh1347:
	add	x3, x3, l__unnamed_cfstring_.298@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1281:
; %bb.222:
Ltmp1282:
	mov	x0, x19
	bl	_objc_release
Ltmp1283:
; %bb.223:
Lloh1348:
	adrp	x8, _gLastError@PAGE
Lloh1349:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh1350:
	adrp	x9, l__unnamed_cfstring_.405@PAGE
Lloh1351:
	add	x9, x9, l__unnamed_cfstring_.405@PAGEOFF
	cmp	x8, #0
	csel	x2, x9, x8, eq
Ltmp1284:
Lloh1352:
	adrp	x3, l__unnamed_cfstring_.301@PAGE
Lloh1353:
	add	x3, x3, l__unnamed_cfstring_.301@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1285:
; %bb.224:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1354:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.407@PAGE
Lloh1355:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.407@PAGEOFF]
Ltmp1286:
	ldr	x2, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1287:
; %bb.225:
Ltmp1288:
	mov	x19, x0
Lloh1356:
	adrp	x3, l__unnamed_cfstring_.304@PAGE
Lloh1357:
	add	x3, x3, l__unnamed_cfstring_.304@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1289:
; %bb.226:
Ltmp1290:
	mov	x0, x19
	bl	_objc_release
Ltmp1291:
; %bb.227:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	adrp	x8, _gRingBroken@PAGE
	ldrb	w2, [x8, _gRingBroken@PAGEOFF]
Ltmp1292:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1293:
; %bb.228:
Ltmp1294:
	mov	x19, x0
Lloh1358:
	adrp	x3, l__unnamed_cfstring_.307@PAGE
Lloh1359:
	add	x3, x3, l__unnamed_cfstring_.307@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1295:
; %bb.229:
Ltmp1296:
	mov	x0, x19
	bl	_objc_release
Ltmp1297:
; %bb.230:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	adrp	x8, _gTimerStarted@PAGE
	ldrb	w2, [x8, _gTimerStarted@PAGEOFF]
Ltmp1298:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1299:
; %bb.231:
Ltmp1300:
	mov	x19, x0
Lloh1360:
	adrp	x3, l__unnamed_cfstring_.310@PAGE
Lloh1361:
	add	x3, x3, l__unnamed_cfstring_.310@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1301:
; %bb.232:
Ltmp1302:
	mov	x0, x19
	bl	_objc_release
Ltmp1303:
; %bb.233:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	adrp	x8, _gScriptOwned@PAGE
	ldrb	w2, [x8, _gScriptOwned@PAGEOFF]
Ltmp1304:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1305:
; %bb.234:
Ltmp1306:
	mov	x19, x0
Lloh1362:
	adrp	x3, l__unnamed_cfstring_.410@PAGE
Lloh1363:
	add	x3, x3, l__unnamed_cfstring_.410@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1307:
; %bb.235:
Ltmp1308:
	mov	x0, x19
	bl	_objc_release
Ltmp1309:
; %bb.236:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	adrp	x8, _gPrimitiveRecording@PAGE
	ldrb	w2, [x8, _gPrimitiveRecording@PAGEOFF]
Ltmp1310:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1311:
; %bb.237:
Ltmp1312:
	mov	x19, x0
Lloh1364:
	adrp	x3, l__unnamed_cfstring_.413@PAGE
Lloh1365:
	add	x3, x3, l__unnamed_cfstring_.413@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1313:
; %bb.238:
Ltmp1314:
	mov	x0, x19
	bl	_objc_release
Ltmp1315:
; %bb.239:
Ltmp1316:
Lloh1366:
	adrp	x2, l__unnamed_cfstring_.416@PAGE
Lloh1367:
	add	x2, x2, l__unnamed_cfstring_.416@PAGEOFF
Lloh1368:
	adrp	x3, l__unnamed_cfstring_.419@PAGE
Lloh1369:
	add	x3, x3, l__unnamed_cfstring_.419@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1317:
; %bb.240:
Lloh1370:
	adrp	x8, l__unnamed_cfstring_.422@PAGE
Lloh1371:
	add	x8, x8, l__unnamed_cfstring_.422@PAGEOFF
	str	x8, [sp, #368]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1372:
	adrp	x8, _gDetectRawDevice@PAGE
Lloh1373:
	ldr	w2, [x8, _gDetectRawDevice@PAGEOFF]
Ltmp1318:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1319:
; %bb.241:
	mov	x22, x0
	str	x0, [sp, #432]
Lloh1374:
	adrp	x8, l__unnamed_cfstring_.425@PAGE
Lloh1375:
	add	x8, x8, l__unnamed_cfstring_.425@PAGEOFF
	str	x8, [sp, #376]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1376:
	adrp	x8, _gDetectRawUI@PAGE
Lloh1377:
	ldr	w2, [x8, _gDetectRawUI@PAGEOFF]
Ltmp1320:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1321:
; %bb.242:
	mov	x19, x0
	str	x0, [sp, #440]
Lloh1378:
	adrp	x8, l__unnamed_cfstring_.428@PAGE
Lloh1379:
	add	x8, x8, l__unnamed_cfstring_.428@PAGEOFF
	str	x8, [sp, #384]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1380:
	adrp	x8, _gDetectRawScene@PAGE
Lloh1381:
	ldr	w2, [x8, _gDetectRawScene@PAGEOFF]
Ltmp1322:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1323:
; %bb.243:
	mov	x21, x0
	str	x0, [sp, #448]
Lloh1382:
	adrp	x8, l__unnamed_cfstring_.192@PAGE
Lloh1383:
	add	x8, x8, l__unnamed_cfstring_.192@PAGEOFF
	str	x8, [sp, #392]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1384:
	adrp	x8, _gDetectRawActive@PAGE
Lloh1385:
	ldr	w2, [x8, _gDetectRawActive@PAGEOFF]
Ltmp1324:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1325:
; %bb.244:
	mov	x23, x0
	str	x0, [sp, #456]
Lloh1386:
	adrp	x8, l__unnamed_cfstring_.431@PAGE
Lloh1387:
	add	x8, x8, l__unnamed_cfstring_.431@PAGEOFF
	str	x8, [sp, #400]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1388:
	adrp	x8, _gDetectRawFBS@PAGE
Lloh1389:
	ldr	w2, [x8, _gDetectRawFBS@PAGEOFF]
Ltmp1326:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1327:
; %bb.245:
	mov	x24, x0
	str	x0, [sp, #464]
Lloh1390:
	adrp	x8, l__unnamed_cfstring_.252@PAGE
Lloh1391:
	add	x8, x8, l__unnamed_cfstring_.252@PAGEOFF
	str	x8, [sp, #408]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1392:
	adrp	x8, _gDetectedRotation@PAGE
Lloh1393:
	ldr	w2, [x8, _gDetectedRotation@PAGEOFF]
Ltmp1328:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1329:
; %bb.246:
	mov	x28, x0
Lloh1394:
	adrp	x8, l__unnamed_cfstring_.316@PAGE
Lloh1395:
	add	x8, x8, l__unnamed_cfstring_.316@PAGEOFF
Lloh1396:
	adrp	x9, _gRotationSource@PAGE
Lloh1397:
	ldr	x9, [x9, _gRotationSource@PAGEOFF]
Lloh1398:
	adrp	x10, l__unnamed_cfstring_.9@PAGE
Lloh1399:
	add	x10, x10, l__unnamed_cfstring_.9@PAGEOFF
	cmp	x9, #0
	csel	x9, x10, x9, eq
	stp	x0, x9, [sp, #472]
Lloh1400:
	adrp	x9, l__unnamed_cfstring_.319@PAGE
Lloh1401:
	add	x9, x9, l__unnamed_cfstring_.319@PAGEOFF
	stp	x8, x9, [sp, #416]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1330:
	mov	x1, x26
	ldr	w2, [sp, #192]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1331:
; %bb.247:
	mov	x26, x0
	str	x0, [sp, #488]
Lloh1402:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1403:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Ltmp1332:
	add	x2, sp, #432
	add	x3, sp, #368
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	mov	w4, #8                          ; =0x8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1333:
; %bb.248:
Ltmp1334:
	mov	x25, x0
Lloh1404:
	adrp	x3, l__unnamed_cfstring_.313@PAGE
Lloh1405:
	add	x3, x3, l__unnamed_cfstring_.313@PAGEOFF
	mov	x0, x27
	mov	x1, x20
	mov	x2, x25
	bl	_objc_msgSend
Ltmp1335:
; %bb.249:
Ltmp1350:
	mov	x0, x25
	bl	_objc_release
Ltmp1351:
; %bb.250:
Ltmp1352:
	mov	x0, x26
	bl	_objc_release
Ltmp1353:
; %bb.251:
Ltmp1354:
	mov	x0, x28
	bl	_objc_release
Ltmp1355:
; %bb.252:
Ltmp1356:
	mov	x0, x24
	bl	_objc_release
Ltmp1357:
; %bb.253:
Ltmp1358:
	mov	x0, x23
	bl	_objc_release
Ltmp1359:
; %bb.254:
Ltmp1360:
	mov	x0, x21
	bl	_objc_release
Ltmp1361:
; %bb.255:
Ltmp1362:
	mov	x0, x19
	bl	_objc_release
Ltmp1363:
; %bb.256:
Ltmp1364:
	mov	x0, x22
	bl	_objc_release
Ltmp1365:
; %bb.257:
Ltmp1366:
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1367:
; %bb.258:
Ltmp1368:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1369:
; %bb.259:
Ltmp1370:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1371:
; %bb.260:
Ltmp1372:
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1373:
; %bb.261:
Ltmp1374:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1375:
LBB28_262:
	ldur	x8, [x29, #-160]
Lloh1406:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1407:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1408:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB28_264
; %bb.263:
	mov	x0, x27
	add	sp, sp, #3824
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
	tbz	x16, #62, Ltmp2227
	brk	#0xc471
Ltmp2227:
	b	_objc_autoreleaseReturnValue
LBB28_264:
	bl	___stack_chk_fail
LBB28_265:
Ltmp995:
	b	LBB28_269
LBB28_266:
Ltmp934:
	b	LBB28_269
LBB28_267:
Ltmp908:
	b	LBB28_269
LBB28_268:
Ltmp905:
LBB28_269:
	mov	x19, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
	b	LBB28_279
LBB28_270:
Ltmp1000:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB28_279
; %bb.271:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x28, x22
	mov	w22, #0                         ; =0x0
	b	LBB28_77
LBB28_272:
Ltmp902:
	b	LBB28_278
LBB28_273:
Ltmp897:
	mov	x19, x0
	cbnz	w1, LBB28_279
	b	LBB28_289
LBB28_274:
Ltmp986:
	b	LBB28_278
LBB28_275:
Ltmp1336:
	b	LBB28_278
LBB28_276:
Ltmp921:
	b	LBB28_278
LBB28_277:
Ltmp957:
LBB28_278:
	mov	x19, x0
LBB28_279:
	cmp	w1, #1
	b.ne	LBB28_289
; %bb.280:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1409:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh1410:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh1411:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1412:
	ldr	x9, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1413:
	adrp	x10, l__unnamed_cfstring_.162@PAGE
Lloh1414:
	add	x10, x10, l__unnamed_cfstring_.162@PAGEOFF
	stp	x8, x10, [sp, #288]
Lloh1415:
	adrp	x8, l__unnamed_cfstring_@PAGE
Lloh1416:
	add	x8, x8, l__unnamed_cfstring_@PAGEOFF
Lloh1417:
	adrp	x10, l__unnamed_cfstring_.171@PAGE
Lloh1418:
	add	x10, x10, l__unnamed_cfstring_.171@PAGEOFF
	stp	x9, x8, [sp, #328]
Lloh1419:
	adrp	x8, ___kCFBooleanTrue@GOTPAGE
Lloh1420:
	ldr	x8, [x8, ___kCFBooleanTrue@GOTPAGEOFF]
	str	x8, [sp, #344]
Lloh1421:
	adrp	x8, l__unnamed_cfstring_.60@PAGE
Lloh1422:
	add	x8, x8, l__unnamed_cfstring_.60@PAGEOFF
	stp	x10, x8, [sp, #304]
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1423:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1424:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1337:
	str	x19, [sp]
Lloh1425:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh1426:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1338:
; %bb.281:
	mov	x20, x0
	str	x0, [sp, #352]
Lloh1427:
	adrp	x8, l__unnamed_cfstring_.301@PAGE
Lloh1428:
	add	x8, x8, l__unnamed_cfstring_.301@PAGEOFF
	str	x8, [sp, #320]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp1339:
	str	x19, [sp]
Lloh1429:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh1430:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1340:
; %bb.282:
	mov	x21, x0
	str	x0, [sp, #360]
Lloh1431:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1432:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1433:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1434:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp1341:
	add	x2, sp, #328
	add	x3, sp, #288
	mov	w4, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1342:
; %bb.283:
Ltmp1344:
	mov	x27, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1345:
; %bb.284:
Ltmp1346:
	mov	x0, x20
	bl	_objc_release
Ltmp1347:
; %bb.285:
Ltmp1348:
	mov	x0, x19
	bl	_objc_release
Ltmp1349:
; %bb.286:
	bl	_objc_end_catch
	b	LBB28_262
LBB28_287:
Ltmp1343:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB28_289
LBB28_288:
Ltmp1376:
	mov	x19, x0
LBB28_289:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh966, Lloh967, Lloh968
	.loh AdrpLdrGotLdr	Lloh972, Lloh973, Lloh974
	.loh AdrpLdrGotLdr	Lloh969, Lloh970, Lloh971
	.loh AdrpLdr	Lloh1111, Lloh1112
	.loh AdrpAdrp	Lloh1109, Lloh1111
	.loh AdrpLdr	Lloh1109, Lloh1110
	.loh AdrpAdd	Lloh1107, Lloh1108
	.loh AdrpAdd	Lloh1105, Lloh1106
	.loh AdrpAdd	Lloh1103, Lloh1104
	.loh AdrpAdd	Lloh1101, Lloh1102
	.loh AdrpAdd	Lloh1099, Lloh1100
	.loh AdrpAdd	Lloh1097, Lloh1098
	.loh AdrpAdd	Lloh1095, Lloh1096
	.loh AdrpAdd	Lloh1093, Lloh1094
	.loh AdrpAdd	Lloh1091, Lloh1092
	.loh AdrpAdd	Lloh1089, Lloh1090
	.loh AdrpAdd	Lloh1087, Lloh1088
	.loh AdrpAdd	Lloh1085, Lloh1086
	.loh AdrpLdrGot	Lloh1083, Lloh1084
	.loh AdrpAdd	Lloh1081, Lloh1082
	.loh AdrpAdd	Lloh1079, Lloh1080
	.loh AdrpAdd	Lloh1077, Lloh1078
	.loh AdrpAdd	Lloh1075, Lloh1076
	.loh AdrpAdd	Lloh1073, Lloh1074
	.loh AdrpAdd	Lloh1071, Lloh1072
	.loh AdrpAdd	Lloh1069, Lloh1070
	.loh AdrpAdd	Lloh1067, Lloh1068
	.loh AdrpAdd	Lloh1065, Lloh1066
	.loh AdrpAdd	Lloh1063, Lloh1064
	.loh AdrpAdd	Lloh1061, Lloh1062
	.loh AdrpAdd	Lloh1059, Lloh1060
	.loh AdrpAdd	Lloh1057, Lloh1058
	.loh AdrpAdd	Lloh1055, Lloh1056
	.loh AdrpLdr	Lloh1053, Lloh1054
	.loh AdrpLdrGotLdr	Lloh1050, Lloh1051, Lloh1052
	.loh AdrpAdd	Lloh1048, Lloh1049
	.loh AdrpAdd	Lloh1046, Lloh1047
	.loh AdrpAdd	Lloh1044, Lloh1045
	.loh AdrpAdd	Lloh1042, Lloh1043
	.loh AdrpAdd	Lloh1040, Lloh1041
	.loh AdrpAdd	Lloh1038, Lloh1039
	.loh AdrpAdd	Lloh1036, Lloh1037
	.loh AdrpAdd	Lloh1034, Lloh1035
	.loh AdrpAdd	Lloh1032, Lloh1033
	.loh AdrpAdd	Lloh1030, Lloh1031
	.loh AdrpAdd	Lloh1028, Lloh1029
	.loh AdrpAdd	Lloh1026, Lloh1027
	.loh AdrpAdd	Lloh1024, Lloh1025
	.loh AdrpAdd	Lloh1022, Lloh1023
	.loh AdrpAdd	Lloh1020, Lloh1021
	.loh AdrpAdd	Lloh1018, Lloh1019
	.loh AdrpAdd	Lloh1016, Lloh1017
	.loh AdrpAdd	Lloh1014, Lloh1015
	.loh AdrpAdd	Lloh1012, Lloh1013
	.loh AdrpAdd	Lloh1010, Lloh1011
	.loh AdrpAdd	Lloh1008, Lloh1009
	.loh AdrpAdd	Lloh1006, Lloh1007
	.loh AdrpLdrGot	Lloh1004, Lloh1005
	.loh AdrpAdd	Lloh1002, Lloh1003
	.loh AdrpAdd	Lloh1000, Lloh1001
	.loh AdrpAdd	Lloh998, Lloh999
	.loh AdrpLdrGotLdr	Lloh995, Lloh996, Lloh997
	.loh AdrpAdd	Lloh993, Lloh994
	.loh AdrpLdrGot	Lloh991, Lloh992
	.loh AdrpAdd	Lloh989, Lloh990
	.loh AdrpAdd	Lloh987, Lloh988
	.loh AdrpAdd	Lloh985, Lloh986
	.loh AdrpAdd	Lloh983, Lloh984
	.loh AdrpAdd	Lloh981, Lloh982
	.loh AdrpLdr	Lloh979, Lloh980
	.loh AdrpLdrGot	Lloh977, Lloh978
	.loh AdrpAdd	Lloh975, Lloh976
	.loh AdrpAdd	Lloh1113, Lloh1114
	.loh AdrpAdd	Lloh1115, Lloh1116
	.loh AdrpAdd	Lloh1117, Lloh1118
	.loh AdrpLdr	Lloh1119, Lloh1120
	.loh AdrpAdd	Lloh1121, Lloh1122
	.loh AdrpAdd	Lloh1125, Lloh1126
	.loh AdrpLdr	Lloh1123, Lloh1124
	.loh AdrpLdr	Lloh1129, Lloh1130
	.loh AdrpAdrp	Lloh1127, Lloh1129
	.loh AdrpLdr	Lloh1127, Lloh1128
	.loh AdrpLdr	Lloh1137, Lloh1138
	.loh AdrpLdr	Lloh1135, Lloh1136
	.loh AdrpAdrp	Lloh1133, Lloh1135
	.loh AdrpLdr	Lloh1133, Lloh1134
	.loh AdrpAdrp	Lloh1131, Lloh1133
	.loh AdrpLdr	Lloh1131, Lloh1132
	.loh AdrpAdd	Lloh1139, Lloh1140
	.loh AdrpAdd	Lloh1141, Lloh1142
	.loh AdrpAdd	Lloh1143, Lloh1144
	.loh AdrpAdd	Lloh1145, Lloh1146
	.loh AdrpLdr	Lloh1147, Lloh1148
	.loh AdrpLdr	Lloh1149, Lloh1150
	.loh AdrpLdr	Lloh1151, Lloh1152
	.loh AdrpLdr	Lloh1157, Lloh1158
	.loh AdrpLdr	Lloh1155, Lloh1156
	.loh AdrpLdr	Lloh1153, Lloh1154
	.loh AdrpAdd	Lloh1159, Lloh1160
	.loh AdrpAdd	Lloh1161, Lloh1162
	.loh AdrpAdd	Lloh1163, Lloh1164
	.loh AdrpAdd	Lloh1165, Lloh1166
	.loh AdrpAdd	Lloh1167, Lloh1168
	.loh AdrpAdd	Lloh1169, Lloh1170
	.loh AdrpAdd	Lloh1171, Lloh1172
	.loh AdrpAdd	Lloh1173, Lloh1174
	.loh AdrpAdd	Lloh1175, Lloh1176
	.loh AdrpLdr	Lloh1177, Lloh1178
	.loh AdrpAdd	Lloh1185, Lloh1186
	.loh AdrpAdd	Lloh1183, Lloh1184
	.loh AdrpAdd	Lloh1181, Lloh1182
	.loh AdrpAdd	Lloh1179, Lloh1180
	.loh AdrpLdr	Lloh1189, Lloh1190
	.loh AdrpAdd	Lloh1187, Lloh1188
	.loh AdrpAdd	Lloh1191, Lloh1192
	.loh AdrpLdr	Lloh1197, Lloh1198
	.loh AdrpAdrp	Lloh1195, Lloh1197
	.loh AdrpLdr	Lloh1195, Lloh1196
	.loh AdrpAdd	Lloh1193, Lloh1194
	.loh AdrpLdr	Lloh1203, Lloh1204
	.loh AdrpAdd	Lloh1201, Lloh1202
	.loh AdrpAdd	Lloh1199, Lloh1200
	.loh AdrpLdr	Lloh1205, Lloh1206
	.loh AdrpLdr	Lloh1207, Lloh1208
	.loh AdrpLdr	Lloh1209, Lloh1210
	.loh AdrpLdr	Lloh1213, Lloh1214
	.loh AdrpAdrp	Lloh1211, Lloh1213
	.loh AdrpLdr	Lloh1211, Lloh1212
	.loh AdrpAdd	Lloh1219, Lloh1220
	.loh AdrpLdrGot	Lloh1217, Lloh1218
	.loh AdrpLdr	Lloh1215, Lloh1216
	.loh AdrpAdd	Lloh1223, Lloh1224
	.loh AdrpAdd	Lloh1221, Lloh1222
	.loh AdrpAdd	Lloh1227, Lloh1228
	.loh AdrpAdd	Lloh1225, Lloh1226
	.loh AdrpAdd	Lloh1231, Lloh1232
	.loh AdrpLdrGot	Lloh1229, Lloh1230
	.loh AdrpLdrGotLdr	Lloh1236, Lloh1237, Lloh1238
	.loh AdrpLdrGotLdr	Lloh1233, Lloh1234, Lloh1235
	.loh AdrpAdd	Lloh1239, Lloh1240
	.loh AdrpLdr	Lloh1241, Lloh1242
	.loh AdrpAdd	Lloh1243, Lloh1244
	.loh AdrpAdd	Lloh1245, Lloh1246
	.loh AdrpAdd	Lloh1247, Lloh1248
	.loh AdrpAdd	Lloh1249, Lloh1250
	.loh AdrpAdd	Lloh1251, Lloh1252
	.loh AdrpAdd	Lloh1253, Lloh1254
	.loh AdrpAdd	Lloh1255, Lloh1256
	.loh AdrpAdd	Lloh1257, Lloh1258
	.loh AdrpAdd	Lloh1259, Lloh1260
	.loh AdrpAdd	Lloh1261, Lloh1262
	.loh AdrpAdd	Lloh1263, Lloh1264
	.loh AdrpAdd	Lloh1265, Lloh1266
	.loh AdrpLdr	Lloh1267, Lloh1268
	.loh AdrpAdd	Lloh1269, Lloh1270
	.loh AdrpAdd	Lloh1271, Lloh1272
	.loh AdrpAdd	Lloh1273, Lloh1274
	.loh AdrpAdd	Lloh1275, Lloh1276
	.loh AdrpAdd	Lloh1277, Lloh1278
	.loh AdrpAdd	Lloh1279, Lloh1280
	.loh AdrpAdd	Lloh1283, Lloh1284
	.loh AdrpAdd	Lloh1281, Lloh1282
	.loh AdrpLdrGotLdr	Lloh1285, Lloh1286, Lloh1287
	.loh AdrpAdd	Lloh1288, Lloh1289
	.loh AdrpAdd	Lloh1290, Lloh1291
	.loh AdrpAdd	Lloh1292, Lloh1293
	.loh AdrpAdd	Lloh1294, Lloh1295
	.loh AdrpAdd	Lloh1296, Lloh1297
	.loh AdrpAdd	Lloh1298, Lloh1299
	.loh AdrpAdd	Lloh1300, Lloh1301
	.loh AdrpAdd	Lloh1302, Lloh1303
	.loh AdrpAdd	Lloh1304, Lloh1305
	.loh AdrpAdd	Lloh1306, Lloh1307
	.loh AdrpAdd	Lloh1308, Lloh1309
	.loh AdrpAdd	Lloh1310, Lloh1311
	.loh AdrpAdd	Lloh1312, Lloh1313
	.loh AdrpAdd	Lloh1314, Lloh1315
	.loh AdrpAdd	Lloh1316, Lloh1317
	.loh AdrpAdd	Lloh1318, Lloh1319
	.loh AdrpAdd	Lloh1320, Lloh1321
	.loh AdrpAdd	Lloh1322, Lloh1323
	.loh AdrpAdd	Lloh1324, Lloh1325
	.loh AdrpAdd	Lloh1326, Lloh1327
	.loh AdrpAdd	Lloh1328, Lloh1329
	.loh AdrpAdd	Lloh1330, Lloh1331
	.loh AdrpAdd	Lloh1332, Lloh1333
	.loh AdrpAdd	Lloh1334, Lloh1335
	.loh AdrpAdd	Lloh1336, Lloh1337
	.loh AdrpAdd	Lloh1338, Lloh1339
	.loh AdrpAdd	Lloh1340, Lloh1341
	.loh AdrpAdd	Lloh1342, Lloh1343
	.loh AdrpAdd	Lloh1344, Lloh1345
	.loh AdrpAdd	Lloh1346, Lloh1347
	.loh AdrpAdd	Lloh1352, Lloh1353
	.loh AdrpAdd	Lloh1350, Lloh1351
	.loh AdrpLdr	Lloh1348, Lloh1349
	.loh AdrpLdr	Lloh1354, Lloh1355
	.loh AdrpAdd	Lloh1356, Lloh1357
	.loh AdrpAdd	Lloh1358, Lloh1359
	.loh AdrpAdd	Lloh1360, Lloh1361
	.loh AdrpAdd	Lloh1362, Lloh1363
	.loh AdrpAdd	Lloh1364, Lloh1365
	.loh AdrpAdd	Lloh1368, Lloh1369
	.loh AdrpAdd	Lloh1366, Lloh1367
	.loh AdrpLdr	Lloh1372, Lloh1373
	.loh AdrpAdd	Lloh1370, Lloh1371
	.loh AdrpLdr	Lloh1376, Lloh1377
	.loh AdrpAdd	Lloh1374, Lloh1375
	.loh AdrpLdr	Lloh1380, Lloh1381
	.loh AdrpAdd	Lloh1378, Lloh1379
	.loh AdrpLdr	Lloh1384, Lloh1385
	.loh AdrpAdd	Lloh1382, Lloh1383
	.loh AdrpLdr	Lloh1388, Lloh1389
	.loh AdrpAdd	Lloh1386, Lloh1387
	.loh AdrpLdr	Lloh1392, Lloh1393
	.loh AdrpAdd	Lloh1390, Lloh1391
	.loh AdrpAdd	Lloh1400, Lloh1401
	.loh AdrpAdd	Lloh1398, Lloh1399
	.loh AdrpLdr	Lloh1396, Lloh1397
	.loh AdrpAdd	Lloh1394, Lloh1395
	.loh AdrpLdr	Lloh1402, Lloh1403
	.loh AdrpAdd	Lloh1404, Lloh1405
	.loh AdrpLdrGotLdr	Lloh1406, Lloh1407, Lloh1408
	.loh AdrpAdd	Lloh1425, Lloh1426
	.loh AdrpLdr	Lloh1423, Lloh1424
	.loh AdrpAdd	Lloh1421, Lloh1422
	.loh AdrpLdrGot	Lloh1419, Lloh1420
	.loh AdrpAdd	Lloh1417, Lloh1418
	.loh AdrpAdd	Lloh1415, Lloh1416
	.loh AdrpAdd	Lloh1413, Lloh1414
	.loh AdrpLdrGot	Lloh1411, Lloh1412
	.loh AdrpAdd	Lloh1409, Lloh1410
	.loh AdrpAdd	Lloh1429, Lloh1430
	.loh AdrpAdd	Lloh1427, Lloh1428
	.loh AdrpLdr	Lloh1433, Lloh1434
	.loh AdrpAdrp	Lloh1431, Lloh1433
	.loh AdrpLdr	Lloh1431, Lloh1432
Lfunc_end20:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table28:
Lexception20:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase20-Lttbaseref20
Lttbaseref20:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end20-Lcst_begin20
Lcst_begin20:
	.uleb128 Ltmp887-Lfunc_begin20          ; >> Call Site 1 <<
	.uleb128 Ltmp888-Ltmp887                ;   Call between Ltmp887 and Ltmp888
	.uleb128 Ltmp897-Lfunc_begin20          ;     jumps to Ltmp897
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp888-Lfunc_begin20          ; >> Call Site 2 <<
	.uleb128 Ltmp877-Ltmp888                ;   Call between Ltmp888 and Ltmp877
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp877-Lfunc_begin20          ; >> Call Site 3 <<
	.uleb128 Ltmp886-Ltmp877                ;   Call between Ltmp877 and Ltmp886
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp889-Lfunc_begin20          ; >> Call Site 4 <<
	.uleb128 Ltmp896-Ltmp889                ;   Call between Ltmp889 and Ltmp896
	.uleb128 Ltmp897-Lfunc_begin20          ;     jumps to Ltmp897
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp898-Lfunc_begin20          ; >> Call Site 5 <<
	.uleb128 Ltmp901-Ltmp898                ;   Call between Ltmp898 and Ltmp901
	.uleb128 Ltmp902-Lfunc_begin20          ;     jumps to Ltmp902
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp903-Lfunc_begin20          ; >> Call Site 6 <<
	.uleb128 Ltmp904-Ltmp903                ;   Call between Ltmp903 and Ltmp904
	.uleb128 Ltmp905-Lfunc_begin20          ;     jumps to Ltmp905
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp906-Lfunc_begin20          ; >> Call Site 7 <<
	.uleb128 Ltmp907-Ltmp906                ;   Call between Ltmp906 and Ltmp907
	.uleb128 Ltmp908-Lfunc_begin20          ;     jumps to Ltmp908
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp909-Lfunc_begin20          ; >> Call Site 8 <<
	.uleb128 Ltmp920-Ltmp909                ;   Call between Ltmp909 and Ltmp920
	.uleb128 Ltmp921-Lfunc_begin20          ;     jumps to Ltmp921
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp922-Lfunc_begin20          ; >> Call Site 9 <<
	.uleb128 Ltmp931-Ltmp922                ;   Call between Ltmp922 and Ltmp931
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp932-Lfunc_begin20          ; >> Call Site 10 <<
	.uleb128 Ltmp933-Ltmp932                ;   Call between Ltmp932 and Ltmp933
	.uleb128 Ltmp934-Lfunc_begin20          ;     jumps to Ltmp934
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp935-Lfunc_begin20          ; >> Call Site 11 <<
	.uleb128 Ltmp956-Ltmp935                ;   Call between Ltmp935 and Ltmp956
	.uleb128 Ltmp957-Lfunc_begin20          ;     jumps to Ltmp957
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp958-Lfunc_begin20          ; >> Call Site 12 <<
	.uleb128 Ltmp977-Ltmp958                ;   Call between Ltmp958 and Ltmp977
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp977-Lfunc_begin20          ; >> Call Site 13 <<
	.uleb128 Ltmp978-Ltmp977                ;   Call between Ltmp977 and Ltmp978
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp978-Lfunc_begin20          ; >> Call Site 14 <<
	.uleb128 Ltmp985-Ltmp978                ;   Call between Ltmp978 and Ltmp985
	.uleb128 Ltmp986-Lfunc_begin20          ;     jumps to Ltmp986
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp987-Lfunc_begin20          ; >> Call Site 15 <<
	.uleb128 Ltmp992-Ltmp987                ;   Call between Ltmp987 and Ltmp992
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp992-Lfunc_begin20          ; >> Call Site 16 <<
	.uleb128 Ltmp993-Ltmp992                ;   Call between Ltmp992 and Ltmp993
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp993-Lfunc_begin20          ; >> Call Site 17 <<
	.uleb128 Ltmp994-Ltmp993                ;   Call between Ltmp993 and Ltmp994
	.uleb128 Ltmp995-Lfunc_begin20          ;     jumps to Ltmp995
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp996-Lfunc_begin20          ; >> Call Site 18 <<
	.uleb128 Ltmp999-Ltmp996                ;   Call between Ltmp996 and Ltmp999
	.uleb128 Ltmp1000-Lfunc_begin20         ;     jumps to Ltmp1000
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1001-Lfunc_begin20         ; >> Call Site 19 <<
	.uleb128 Ltmp1002-Ltmp1001              ;   Call between Ltmp1001 and Ltmp1002
	.uleb128 Ltmp1003-Lfunc_begin20         ;     jumps to Ltmp1003
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1002-Lfunc_begin20         ; >> Call Site 20 <<
	.uleb128 Ltmp1004-Ltmp1002              ;   Call between Ltmp1002 and Ltmp1004
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1004-Lfunc_begin20         ; >> Call Site 21 <<
	.uleb128 Ltmp1017-Ltmp1004              ;   Call between Ltmp1004 and Ltmp1017
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1018-Lfunc_begin20         ; >> Call Site 22 <<
	.uleb128 Ltmp1019-Ltmp1018              ;   Call between Ltmp1018 and Ltmp1019
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1020-Lfunc_begin20         ; >> Call Site 23 <<
	.uleb128 Ltmp1023-Ltmp1020              ;   Call between Ltmp1020 and Ltmp1023
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1024-Lfunc_begin20         ; >> Call Site 24 <<
	.uleb128 Ltmp1025-Ltmp1024              ;   Call between Ltmp1024 and Ltmp1025
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1026-Lfunc_begin20         ; >> Call Site 25 <<
	.uleb128 Ltmp1029-Ltmp1026              ;   Call between Ltmp1026 and Ltmp1029
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1030-Lfunc_begin20         ; >> Call Site 26 <<
	.uleb128 Ltmp1031-Ltmp1030              ;   Call between Ltmp1030 and Ltmp1031
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1032-Lfunc_begin20         ; >> Call Site 27 <<
	.uleb128 Ltmp1035-Ltmp1032              ;   Call between Ltmp1032 and Ltmp1035
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1036-Lfunc_begin20         ; >> Call Site 28 <<
	.uleb128 Ltmp1037-Ltmp1036              ;   Call between Ltmp1036 and Ltmp1037
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1038-Lfunc_begin20         ; >> Call Site 29 <<
	.uleb128 Ltmp1041-Ltmp1038              ;   Call between Ltmp1038 and Ltmp1041
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1042-Lfunc_begin20         ; >> Call Site 30 <<
	.uleb128 Ltmp1043-Ltmp1042              ;   Call between Ltmp1042 and Ltmp1043
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1044-Lfunc_begin20         ; >> Call Site 31 <<
	.uleb128 Ltmp1047-Ltmp1044              ;   Call between Ltmp1044 and Ltmp1047
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1048-Lfunc_begin20         ; >> Call Site 32 <<
	.uleb128 Ltmp1049-Ltmp1048              ;   Call between Ltmp1048 and Ltmp1049
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1050-Lfunc_begin20         ; >> Call Site 33 <<
	.uleb128 Ltmp1053-Ltmp1050              ;   Call between Ltmp1050 and Ltmp1053
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1054-Lfunc_begin20         ; >> Call Site 34 <<
	.uleb128 Ltmp1055-Ltmp1054              ;   Call between Ltmp1054 and Ltmp1055
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1056-Lfunc_begin20         ; >> Call Site 35 <<
	.uleb128 Ltmp1059-Ltmp1056              ;   Call between Ltmp1056 and Ltmp1059
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1060-Lfunc_begin20         ; >> Call Site 36 <<
	.uleb128 Ltmp1061-Ltmp1060              ;   Call between Ltmp1060 and Ltmp1061
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1062-Lfunc_begin20         ; >> Call Site 37 <<
	.uleb128 Ltmp1067-Ltmp1062              ;   Call between Ltmp1062 and Ltmp1067
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1068-Lfunc_begin20         ; >> Call Site 38 <<
	.uleb128 Ltmp1069-Ltmp1068              ;   Call between Ltmp1068 and Ltmp1069
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1070-Lfunc_begin20         ; >> Call Site 39 <<
	.uleb128 Ltmp1073-Ltmp1070              ;   Call between Ltmp1070 and Ltmp1073
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1074-Lfunc_begin20         ; >> Call Site 40 <<
	.uleb128 Ltmp1075-Ltmp1074              ;   Call between Ltmp1074 and Ltmp1075
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1076-Lfunc_begin20         ; >> Call Site 41 <<
	.uleb128 Ltmp1079-Ltmp1076              ;   Call between Ltmp1076 and Ltmp1079
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1080-Lfunc_begin20         ; >> Call Site 42 <<
	.uleb128 Ltmp1081-Ltmp1080              ;   Call between Ltmp1080 and Ltmp1081
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1082-Lfunc_begin20         ; >> Call Site 43 <<
	.uleb128 Ltmp1085-Ltmp1082              ;   Call between Ltmp1082 and Ltmp1085
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1086-Lfunc_begin20         ; >> Call Site 44 <<
	.uleb128 Ltmp1087-Ltmp1086              ;   Call between Ltmp1086 and Ltmp1087
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1088-Lfunc_begin20         ; >> Call Site 45 <<
	.uleb128 Ltmp1091-Ltmp1088              ;   Call between Ltmp1088 and Ltmp1091
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1092-Lfunc_begin20         ; >> Call Site 46 <<
	.uleb128 Ltmp1093-Ltmp1092              ;   Call between Ltmp1092 and Ltmp1093
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1094-Lfunc_begin20         ; >> Call Site 47 <<
	.uleb128 Ltmp1097-Ltmp1094              ;   Call between Ltmp1094 and Ltmp1097
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1098-Lfunc_begin20         ; >> Call Site 48 <<
	.uleb128 Ltmp1099-Ltmp1098              ;   Call between Ltmp1098 and Ltmp1099
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1100-Lfunc_begin20         ; >> Call Site 49 <<
	.uleb128 Ltmp1103-Ltmp1100              ;   Call between Ltmp1100 and Ltmp1103
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1104-Lfunc_begin20         ; >> Call Site 50 <<
	.uleb128 Ltmp1105-Ltmp1104              ;   Call between Ltmp1104 and Ltmp1105
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1106-Lfunc_begin20         ; >> Call Site 51 <<
	.uleb128 Ltmp1109-Ltmp1106              ;   Call between Ltmp1106 and Ltmp1109
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1110-Lfunc_begin20         ; >> Call Site 52 <<
	.uleb128 Ltmp1111-Ltmp1110              ;   Call between Ltmp1110 and Ltmp1111
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1112-Lfunc_begin20         ; >> Call Site 53 <<
	.uleb128 Ltmp1115-Ltmp1112              ;   Call between Ltmp1112 and Ltmp1115
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1116-Lfunc_begin20         ; >> Call Site 54 <<
	.uleb128 Ltmp1117-Ltmp1116              ;   Call between Ltmp1116 and Ltmp1117
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1118-Lfunc_begin20         ; >> Call Site 55 <<
	.uleb128 Ltmp1121-Ltmp1118              ;   Call between Ltmp1118 and Ltmp1121
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1122-Lfunc_begin20         ; >> Call Site 56 <<
	.uleb128 Ltmp1123-Ltmp1122              ;   Call between Ltmp1122 and Ltmp1123
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1124-Lfunc_begin20         ; >> Call Site 57 <<
	.uleb128 Ltmp1129-Ltmp1124              ;   Call between Ltmp1124 and Ltmp1129
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1130-Lfunc_begin20         ; >> Call Site 58 <<
	.uleb128 Ltmp1131-Ltmp1130              ;   Call between Ltmp1130 and Ltmp1131
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1132-Lfunc_begin20         ; >> Call Site 59 <<
	.uleb128 Ltmp1135-Ltmp1132              ;   Call between Ltmp1132 and Ltmp1135
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1136-Lfunc_begin20         ; >> Call Site 60 <<
	.uleb128 Ltmp1137-Ltmp1136              ;   Call between Ltmp1136 and Ltmp1137
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1138-Lfunc_begin20         ; >> Call Site 61 <<
	.uleb128 Ltmp1143-Ltmp1138              ;   Call between Ltmp1138 and Ltmp1143
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1144-Lfunc_begin20         ; >> Call Site 62 <<
	.uleb128 Ltmp1145-Ltmp1144              ;   Call between Ltmp1144 and Ltmp1145
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1146-Lfunc_begin20         ; >> Call Site 63 <<
	.uleb128 Ltmp1149-Ltmp1146              ;   Call between Ltmp1146 and Ltmp1149
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1150-Lfunc_begin20         ; >> Call Site 64 <<
	.uleb128 Ltmp1151-Ltmp1150              ;   Call between Ltmp1150 and Ltmp1151
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1152-Lfunc_begin20         ; >> Call Site 65 <<
	.uleb128 Ltmp1155-Ltmp1152              ;   Call between Ltmp1152 and Ltmp1155
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1156-Lfunc_begin20         ; >> Call Site 66 <<
	.uleb128 Ltmp1157-Ltmp1156              ;   Call between Ltmp1156 and Ltmp1157
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1158-Lfunc_begin20         ; >> Call Site 67 <<
	.uleb128 Ltmp1161-Ltmp1158              ;   Call between Ltmp1158 and Ltmp1161
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1162-Lfunc_begin20         ; >> Call Site 68 <<
	.uleb128 Ltmp1163-Ltmp1162              ;   Call between Ltmp1162 and Ltmp1163
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1164-Lfunc_begin20         ; >> Call Site 69 <<
	.uleb128 Ltmp1167-Ltmp1164              ;   Call between Ltmp1164 and Ltmp1167
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1168-Lfunc_begin20         ; >> Call Site 70 <<
	.uleb128 Ltmp1169-Ltmp1168              ;   Call between Ltmp1168 and Ltmp1169
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1170-Lfunc_begin20         ; >> Call Site 71 <<
	.uleb128 Ltmp1173-Ltmp1170              ;   Call between Ltmp1170 and Ltmp1173
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1174-Lfunc_begin20         ; >> Call Site 72 <<
	.uleb128 Ltmp1175-Ltmp1174              ;   Call between Ltmp1174 and Ltmp1175
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1176-Lfunc_begin20         ; >> Call Site 73 <<
	.uleb128 Ltmp1179-Ltmp1176              ;   Call between Ltmp1176 and Ltmp1179
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1180-Lfunc_begin20         ; >> Call Site 74 <<
	.uleb128 Ltmp1181-Ltmp1180              ;   Call between Ltmp1180 and Ltmp1181
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1182-Lfunc_begin20         ; >> Call Site 75 <<
	.uleb128 Ltmp1185-Ltmp1182              ;   Call between Ltmp1182 and Ltmp1185
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1186-Lfunc_begin20         ; >> Call Site 76 <<
	.uleb128 Ltmp1187-Ltmp1186              ;   Call between Ltmp1186 and Ltmp1187
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1188-Lfunc_begin20         ; >> Call Site 77 <<
	.uleb128 Ltmp1191-Ltmp1188              ;   Call between Ltmp1188 and Ltmp1191
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1192-Lfunc_begin20         ; >> Call Site 78 <<
	.uleb128 Ltmp1193-Ltmp1192              ;   Call between Ltmp1192 and Ltmp1193
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1194-Lfunc_begin20         ; >> Call Site 79 <<
	.uleb128 Ltmp1197-Ltmp1194              ;   Call between Ltmp1194 and Ltmp1197
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1198-Lfunc_begin20         ; >> Call Site 80 <<
	.uleb128 Ltmp1199-Ltmp1198              ;   Call between Ltmp1198 and Ltmp1199
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1200-Lfunc_begin20         ; >> Call Site 81 <<
	.uleb128 Ltmp1203-Ltmp1200              ;   Call between Ltmp1200 and Ltmp1203
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1204-Lfunc_begin20         ; >> Call Site 82 <<
	.uleb128 Ltmp1205-Ltmp1204              ;   Call between Ltmp1204 and Ltmp1205
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1206-Lfunc_begin20         ; >> Call Site 83 <<
	.uleb128 Ltmp1209-Ltmp1206              ;   Call between Ltmp1206 and Ltmp1209
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1210-Lfunc_begin20         ; >> Call Site 84 <<
	.uleb128 Ltmp1211-Ltmp1210              ;   Call between Ltmp1210 and Ltmp1211
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1212-Lfunc_begin20         ; >> Call Site 85 <<
	.uleb128 Ltmp1215-Ltmp1212              ;   Call between Ltmp1212 and Ltmp1215
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1216-Lfunc_begin20         ; >> Call Site 86 <<
	.uleb128 Ltmp1217-Ltmp1216              ;   Call between Ltmp1216 and Ltmp1217
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1218-Lfunc_begin20         ; >> Call Site 87 <<
	.uleb128 Ltmp1221-Ltmp1218              ;   Call between Ltmp1218 and Ltmp1221
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1222-Lfunc_begin20         ; >> Call Site 88 <<
	.uleb128 Ltmp1223-Ltmp1222              ;   Call between Ltmp1222 and Ltmp1223
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1224-Lfunc_begin20         ; >> Call Site 89 <<
	.uleb128 Ltmp1227-Ltmp1224              ;   Call between Ltmp1224 and Ltmp1227
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1228-Lfunc_begin20         ; >> Call Site 90 <<
	.uleb128 Ltmp1229-Ltmp1228              ;   Call between Ltmp1228 and Ltmp1229
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1230-Lfunc_begin20         ; >> Call Site 91 <<
	.uleb128 Ltmp1233-Ltmp1230              ;   Call between Ltmp1230 and Ltmp1233
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1234-Lfunc_begin20         ; >> Call Site 92 <<
	.uleb128 Ltmp1235-Ltmp1234              ;   Call between Ltmp1234 and Ltmp1235
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1236-Lfunc_begin20         ; >> Call Site 93 <<
	.uleb128 Ltmp1239-Ltmp1236              ;   Call between Ltmp1236 and Ltmp1239
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1240-Lfunc_begin20         ; >> Call Site 94 <<
	.uleb128 Ltmp1241-Ltmp1240              ;   Call between Ltmp1240 and Ltmp1241
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1242-Lfunc_begin20         ; >> Call Site 95 <<
	.uleb128 Ltmp1245-Ltmp1242              ;   Call between Ltmp1242 and Ltmp1245
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1246-Lfunc_begin20         ; >> Call Site 96 <<
	.uleb128 Ltmp1247-Ltmp1246              ;   Call between Ltmp1246 and Ltmp1247
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1248-Lfunc_begin20         ; >> Call Site 97 <<
	.uleb128 Ltmp1251-Ltmp1248              ;   Call between Ltmp1248 and Ltmp1251
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1252-Lfunc_begin20         ; >> Call Site 98 <<
	.uleb128 Ltmp1253-Ltmp1252              ;   Call between Ltmp1252 and Ltmp1253
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1254-Lfunc_begin20         ; >> Call Site 99 <<
	.uleb128 Ltmp1257-Ltmp1254              ;   Call between Ltmp1254 and Ltmp1257
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1258-Lfunc_begin20         ; >> Call Site 100 <<
	.uleb128 Ltmp1259-Ltmp1258              ;   Call between Ltmp1258 and Ltmp1259
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1260-Lfunc_begin20         ; >> Call Site 101 <<
	.uleb128 Ltmp1263-Ltmp1260              ;   Call between Ltmp1260 and Ltmp1263
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1264-Lfunc_begin20         ; >> Call Site 102 <<
	.uleb128 Ltmp1265-Ltmp1264              ;   Call between Ltmp1264 and Ltmp1265
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1266-Lfunc_begin20         ; >> Call Site 103 <<
	.uleb128 Ltmp1271-Ltmp1266              ;   Call between Ltmp1266 and Ltmp1271
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1272-Lfunc_begin20         ; >> Call Site 104 <<
	.uleb128 Ltmp1273-Ltmp1272              ;   Call between Ltmp1272 and Ltmp1273
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1274-Lfunc_begin20         ; >> Call Site 105 <<
	.uleb128 Ltmp1281-Ltmp1274              ;   Call between Ltmp1274 and Ltmp1281
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1282-Lfunc_begin20         ; >> Call Site 106 <<
	.uleb128 Ltmp1283-Ltmp1282              ;   Call between Ltmp1282 and Ltmp1283
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1284-Lfunc_begin20         ; >> Call Site 107 <<
	.uleb128 Ltmp1289-Ltmp1284              ;   Call between Ltmp1284 and Ltmp1289
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1290-Lfunc_begin20         ; >> Call Site 108 <<
	.uleb128 Ltmp1291-Ltmp1290              ;   Call between Ltmp1290 and Ltmp1291
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1292-Lfunc_begin20         ; >> Call Site 109 <<
	.uleb128 Ltmp1295-Ltmp1292              ;   Call between Ltmp1292 and Ltmp1295
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1296-Lfunc_begin20         ; >> Call Site 110 <<
	.uleb128 Ltmp1297-Ltmp1296              ;   Call between Ltmp1296 and Ltmp1297
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1298-Lfunc_begin20         ; >> Call Site 111 <<
	.uleb128 Ltmp1301-Ltmp1298              ;   Call between Ltmp1298 and Ltmp1301
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1302-Lfunc_begin20         ; >> Call Site 112 <<
	.uleb128 Ltmp1303-Ltmp1302              ;   Call between Ltmp1302 and Ltmp1303
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1304-Lfunc_begin20         ; >> Call Site 113 <<
	.uleb128 Ltmp1307-Ltmp1304              ;   Call between Ltmp1304 and Ltmp1307
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1308-Lfunc_begin20         ; >> Call Site 114 <<
	.uleb128 Ltmp1309-Ltmp1308              ;   Call between Ltmp1308 and Ltmp1309
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1310-Lfunc_begin20         ; >> Call Site 115 <<
	.uleb128 Ltmp1313-Ltmp1310              ;   Call between Ltmp1310 and Ltmp1313
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1314-Lfunc_begin20         ; >> Call Site 116 <<
	.uleb128 Ltmp1315-Ltmp1314              ;   Call between Ltmp1314 and Ltmp1315
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1316-Lfunc_begin20         ; >> Call Site 117 <<
	.uleb128 Ltmp1335-Ltmp1316              ;   Call between Ltmp1316 and Ltmp1335
	.uleb128 Ltmp1336-Lfunc_begin20         ;     jumps to Ltmp1336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1350-Lfunc_begin20         ; >> Call Site 118 <<
	.uleb128 Ltmp1375-Ltmp1350              ;   Call between Ltmp1350 and Ltmp1375
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1375-Lfunc_begin20         ; >> Call Site 119 <<
	.uleb128 Ltmp1337-Ltmp1375              ;   Call between Ltmp1375 and Ltmp1337
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1337-Lfunc_begin20         ; >> Call Site 120 <<
	.uleb128 Ltmp1342-Ltmp1337              ;   Call between Ltmp1337 and Ltmp1342
	.uleb128 Ltmp1343-Lfunc_begin20         ;     jumps to Ltmp1343
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1344-Lfunc_begin20         ; >> Call Site 121 <<
	.uleb128 Ltmp1349-Ltmp1344              ;   Call between Ltmp1344 and Ltmp1349
	.uleb128 Ltmp1376-Lfunc_begin20         ;     jumps to Ltmp1376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1349-Lfunc_begin20         ; >> Call Site 122 <<
	.uleb128 Lfunc_end20-Ltmp1349           ;   Call between Ltmp1349 and Lfunc_end20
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
Ltmp2228:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2228
Lttbase20:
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
Lloh1435:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1436:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1437:
	ldr	w8, [x8]
Lloh1438:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1439:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1440:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB29_2
; %bb.1:
Lloh1441:
	adrp	x19, _gLock@PAGE
Lloh1442:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh1443:
	adrp	x8, _gState@PAGE+2376
Lloh1444:
	add	x8, x8, _gState@PAGEOFF+2376
	str	wzr, [x8]
	strb	wzr, [x8, #4]
	mov	x0, x19
	bl	_pthread_mutex_unlock
	bl	_tg_forget_window
	adrp	x8, _gAppliedSBpid@PAGE
	str	xzr, [x8, _gAppliedSBpid@PAGEOFF]
	b	LBB29_3
LBB29_2:
Lloh1445:
	adrp	x8, _gAppliedSBpid@PAGE
Lloh1446:
	ldr	x8, [x8, _gAppliedSBpid@PAGEOFF]
Lloh1447:
	adrp	x9, _g_inj_sbpid@GOTPAGE
Lloh1448:
	ldr	x9, [x9, _g_inj_sbpid@GOTPAGEOFF]
Lloh1449:
	ldr	x9, [x9]
	cmp	x8, x9
	b.ne	LBB29_4
LBB29_3:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
LBB29_4:
	bl	_tg_drop_stale_window_if_needed
	mov	w0, #1                          ; =0x1
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2229
	brk	#0xc471
Ltmp2229:
	b	_tg_apply_state
	.loh AdrpLdrGotLdr	Lloh1438, Lloh1439, Lloh1440
	.loh AdrpLdrGotLdr	Lloh1435, Lloh1436, Lloh1437
	.loh AdrpAdd	Lloh1443, Lloh1444
	.loh AdrpAdd	Lloh1441, Lloh1442
	.loh AdrpLdrGotLdr	Lloh1447, Lloh1448, Lloh1449
	.loh AdrpLdr	Lloh1445, Lloh1446
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tg_refresh_geometry
lCPI30_0:
	.quad	0x408b500000000000              ; double 874
lCPI30_1:
	.quad	0x4079200000000000              ; double 402
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_tg_refresh_geometry:                   ; @tg_refresh_geometry
Lfunc_begin21:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception21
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
Lloh1450:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1451:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1452:
	ldr	w8, [x8]
Lloh1453:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1454:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1455:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB30_2
; %bb.1:
	mov	w20, #-1                        ; =0xffffffff
	b	LBB30_85
LBB30_2:
Lloh1456:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.590@PAGE
Lloh1457:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.590@PAGEOFF]
Lloh1458:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.592@PAGE
Lloh1459:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.592@PAGEOFF]
Ltmp1377:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1378:
; %bb.3:
	mov	x19, x0
Lloh1460:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.594@PAGE
Lloh1461:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.594@PAGEOFF]
Ltmp1379:
	bl	_objc_msgSend
Ltmp1380:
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
	b.hi	LBB30_6
LBB30_5:
Lloh1462:
	adrp	x19, _gLock@PAGE
Lloh1463:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh1464:
	adrp	x8, _gState@PAGE+2424
Lloh1465:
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
Lloh1466:
	adrp	x8, lCPI30_0@PAGE
Lloh1467:
	ldr	d0, [x8, lCPI30_0@PAGEOFF]
	fcsel	d8, d8, d0, ne
Lloh1468:
	adrp	x8, lCPI30_1@PAGE
Lloh1469:
	ldr	d0, [x8, lCPI30_1@PAGEOFF]
	fcsel	d9, d9, d0, ne
LBB30_6:
Lloh1470:
	adrp	x8, _gWin@PAGE
Lloh1471:
	ldr	x0, [x8, _gWin@PAGEOFF]
	movi.2d	v12, #0000000000000000
	cbz	x0, LBB30_9
; %bb.7:
Lloh1472:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.594@PAGE
Lloh1473:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.594@PAGEOFF]
Ltmp1382:
	bl	_objc_msgSend
Ltmp1383:
; %bb.8:
	mov.16b	v11, v2
	mov.16b	v10, v3
	fmov	d2, #1.00000000
	fcmp	d11, d2
	fccmp	d3, d2, #4, gt
	b.gt	LBB30_10
LBB30_9:
	mov	w26, #0                         ; =0x0
	mov	w19, #0                         ; =0x0
	movi.2d	v10, #0000000000000000
	b	LBB30_11
LBB30_10:
Lloh1474:
	adrp	x8, _gBounds@PAGE
Lloh1475:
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
LBB30_11:
	bl	_CACurrentMediaTime
	adrp	x27, _gHaveRotation@PAGE
	ldrb	w9, [x27, _gHaveRotation@PAGEOFF]
	adrp	x8, _gLastOrientPoll@PAGE
	cmp	w9, #1
	b.ne	LBB30_14
; %bb.12:
	ldr	d1, [x8, _gLastOrientPoll@PAGEOFF]
	fsub	d1, d0, d1
	fmov	d2, #0.25000000
	fcmp	d1, d2
	b.pl	LBB30_14
; %bb.13:
Lloh1476:
	adrp	x8, _gDetectedRotation@PAGE
Lloh1477:
	ldr	w21, [x8, _gDetectedRotation@PAGEOFF]
	b	LBB30_65
LBB30_14:
	str	d0, [x8, _gLastOrientPoll@PAGEOFF]
	adrp	x8, _gOrientNotifStarted@PAGE
	ldrb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh1478:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.792@PAGE
Lloh1479:
	ldr	x20, [x10, _OBJC_SELECTOR_REFERENCES_.792@PAGEOFF]
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.790@PAGE
	tbnz	w9, #0, LBB30_18
; %bb.15:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.790@PAGEOFF]
Ltmp1385:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1386:
; %bb.16:
	mov	x21, x0
Lloh1480:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.794@PAGE
Lloh1481:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.794@PAGEOFF]
Ltmp1387:
	bl	_objc_msgSend
Ltmp1388:
; %bb.17:
	mov	x0, x21
	bl	_objc_release
LBB30_18:
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.790@PAGEOFF]
Ltmp1390:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1391:
; %bb.19:
	mov	x21, x0
Lloh1482:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.796@PAGE
Lloh1483:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.796@PAGEOFF]
Ltmp1392:
	bl	_objc_msgSend
Ltmp1393:
; %bb.20:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
LBB30_21:
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.629@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.629@PAGEOFF]
Lloh1484:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.631@PAGE
Lloh1485:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.631@PAGEOFF]
Ltmp1395:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1396:
; %bb.22:
	mov	x23, x0
Lloh1486:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.798@PAGE
Lloh1487:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.798@PAGEOFF]
Ltmp1397:
	bl	_objc_msgSend
Ltmp1398:
; %bb.23:
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
LBB30_24:
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.629@PAGEOFF]
Ltmp1400:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1401:
; %bb.25:
	mov	x23, x0
	cbz	x0, LBB30_30
; %bb.26:
Lloh1488:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.800@PAGE
Lloh1489:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.800@PAGEOFF]
Ltmp1402:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp1403:
; %bb.27:
	tbz	w0, #0, LBB30_30
; %bb.28:
Ltmp1404:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_msgSend
Ltmp1405:
; %bb.29:
	mov	x22, x0
	b	LBB30_31
LBB30_30:
	mov	w22, #0                         ; =0x0
LBB30_31:
	mov	x0, x23
	bl	_objc_release
LBB30_32:
Ltmp1407:
Lloh1490:
	adrp	x0, l__unnamed_cfstring_.803@PAGE
Lloh1491:
	add	x0, x0, l__unnamed_cfstring_.803@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp1408:
; %bb.33:
	cbz	x0, LBB30_50
; %bb.34:
Ltmp1410:
	bl	_objc_alloc_init
Ltmp1411:
; %bb.35:
	mov	x24, x0
	cbz	x0, LBB30_40
; %bb.36:
Lloh1492:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.800@PAGE
Lloh1493:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.800@PAGEOFF]
Ltmp1412:
	mov	x0, x24
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp1413:
; %bb.37:
	tbz	w0, #0, LBB30_40
; %bb.38:
Ltmp1414:
	mov	x0, x24
	mov	x1, x23
	bl	_objc_msgSend
Ltmp1415:
; %bb.39:
	mov	x23, x0
	b	LBB30_41
LBB30_40:
	mov	w23, #0                         ; =0x0
LBB30_41:
	mov	x0, x24
	bl	_objc_release
	b	LBB30_51
LBB30_42:
Ltmp1384:
	cmp	w1, #1
	b.ne	LBB30_100
; %bb.43:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB30_9
LBB30_44:
Ltmp1389:
	cmp	w1, #1
	b.ne	LBB30_100
; %bb.45:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB30_18
LBB30_46:
Ltmp1409:
	b	LBB30_48
LBB30_47:
Ltmp1416:
LBB30_48:
	cmp	w1, #1
	b.ne	LBB30_100
; %bb.49:
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB30_50:
	mov	w23, #0                         ; =0x0
LBB30_51:
Ltmp1417:
	bl	_tg_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1418:
; %bb.52:
	mov	x25, x0
	cbz	x0, LBB30_55
; %bb.53:
Lloh1494:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.805@PAGE
Lloh1495:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.805@PAGEOFF]
Ltmp1419:
	mov	x0, x25
	bl	_objc_msgSend
Ltmp1420:
; %bb.54:
	mov	x24, x0
	b	LBB30_56
LBB30_55:
	mov	w24, #0                         ; =0x0
LBB30_56:
	mov	x0, x25
	bl	_objc_release
LBB30_57:
Lloh1496:
	adrp	x8, _gDetectRawDevice@PAGE
	str	w20, [x8, _gDetectRawDevice@PAGEOFF]
Lloh1497:
	adrp	x8, _gDetectRawUI@PAGE
	adrp	x9, _gDetectRawScene@PAGE
	str	w21, [x8, _gDetectRawUI@PAGEOFF]
	str	w24, [x9, _gDetectRawScene@PAGEOFF]
Lloh1498:
	adrp	x8, _gDetectRawActive@PAGE
	str	w22, [x8, _gDetectRawActive@PAGEOFF]
	adrp	x10, _gDetectRawFBS@PAGE
	sub	w9, w22, #1
Lloh1499:
	adrp	x8, l__unnamed_cfstring_.192@PAGE
Lloh1500:
	add	x8, x8, l__unnamed_cfstring_.192@PAGEOFF
	adrp	x22, _gDetectedRotation@PAGE
	str	w23, [x10, _gDetectRawFBS@PAGEOFF]
	adrp	x25, _gRotationSource@PAGE
	cmp	w9, #4
	b.lo	LBB30_61
; %bb.58:
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
	sub	w9, w20, #1
Lloh1501:
	adrp	x8, l__unnamed_cfstring_.422@PAGE
Lloh1502:
	add	x8, x8, l__unnamed_cfstring_.422@PAGEOFF
	cmp	w9, #4
	b.lo	LBB30_61
; %bb.59:
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
	sub	w9, w23, #1
Lloh1503:
	adrp	x8, l__unnamed_cfstring_.431@PAGE
Lloh1504:
	add	x8, x8, l__unnamed_cfstring_.431@PAGEOFF
	cmp	w9, #4
	b.lo	LBB30_61
; %bb.60:
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
	sub	w9, w24, #1
Lloh1505:
	adrp	x8, l__unnamed_cfstring_.428@PAGE
Lloh1506:
	add	x8, x8, l__unnamed_cfstring_.428@PAGEOFF
	cmp	w9, #4
	b.hs	LBB30_86
LBB30_61:
Lloh1507:
	adrp	x10, l_switch.table.tg_refresh_geometry.817@PAGE
Lloh1508:
	add	x10, x10, l_switch.table.tg_refresh_geometry.817@PAGEOFF
	ldr	w21, [x10, w9, uxtw #2]
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
LBB30_62:
	str	w21, [x22, _gDetectedRotation@PAGEOFF]
	mov	w8, #1                          ; =0x1
	strb	w8, [x27, _gHaveRotation@PAGEOFF]
	cmp	w21, #270
	b.eq	LBB30_64
; %bb.63:
	cmp	w21, #90
	b.ne	LBB30_65
LBB30_64:
	adrp	x8, _gLastLandscapeRotation@PAGE
	str	w21, [x8, _gLastLandscapeRotation@PAGEOFF]
LBB30_65:
	cmp	w19, #1
	b.ne	LBB30_69
; %bb.66:
	cmp	w21, #90
	b.eq	LBB30_69
; %bb.67:
	cmp	w21, #270
	b.eq	LBB30_69
; %bb.68:
Lloh1509:
	adrp	x8, _gLastLandscapeRotation@PAGE
Lloh1510:
	ldr	w21, [x8, _gLastLandscapeRotation@PAGEOFF]
LBB30_69:
Lloh1511:
	adrp	x0, _gLock@PAGE
Lloh1512:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Lloh1513:
	adrp	x8, _gState@PAGE+2424
Lloh1514:
	add	x8, x8, _gState@PAGEOFF+2424
	ldr	w9, [x8]
	cbz	w9, LBB30_76
; %bb.70:
	ldr	w9, [x8, #4]
	cmp	w9, w19
	b.ne	LBB30_76
; %bb.71:
	ldr	w9, [x8, #8]
	cmp	w9, w21
	b.ne	LBB30_76
; %bb.72:
Lloh1515:
	adrp	x9, _gState@PAGE+2440
Lloh1516:
	ldr	d0, [x9, _gState@PAGEOFF+2440]
	fabd	d1, d0, d9
	fmov	d0, #0.50000000
	fcmp	d1, d0
	b.gt	LBB30_76
; %bb.73:
Lloh1517:
	adrp	x9, _gState@PAGE+2448
Lloh1518:
	ldr	d1, [x9, _gState@PAGEOFF+2448]
	fabd	d1, d1, d8
	fcmp	d1, d0
	b.gt	LBB30_76
; %bb.74:
Lloh1519:
	adrp	x9, _gState@PAGE+2456
Lloh1520:
	ldr	d1, [x9, _gState@PAGEOFF+2456]
	cmp	w26, #0
	movi.2d	v0, #0000000000000000
	fcsel	d11, d12, d0, ne
	fabd	d2, d1, d11
	fmov	d1, #0.50000000
	fcmp	d2, d1
	b.gt	LBB30_76
; %bb.75:
Lloh1521:
	adrp	x9, _gState@PAGE+2464
Lloh1522:
	ldr	d2, [x9, _gState@PAGEOFF+2464]
	cmp	w26, #0
	fcsel	d13, d10, d0, ne
	fabd	d0, d2, d13
	fcmp	d0, d1
	b.le	LBB30_89
LBB30_76:
	cmp	w26, #0
	movi.2d	v0, #0000000000000000
	fcsel	d11, d12, d0, ne
	fcsel	d13, d10, d0, ne
	mov	w20, #1                         ; =0x1
LBB30_77:
	mov	w22, #1                         ; =0x1
	stp	d9, d8, [x8, #16]
	stp	w22, w19, [x8]
	str	w21, [x8, #8]
	stp	d11, d13, [x8, #32]
Lloh1523:
	adrp	x0, _gLock@PAGE
Lloh1524:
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
	b.ne	LBB30_84
; %bb.78:
	ldr	w15, [x10, _gGeomStampMode@PAGEOFF]
	cmp	w15, w19
	b.ne	LBB30_84
; %bb.79:
	ldr	w15, [x11, _gGeomStampRot@PAGEOFF]
	cmp	w15, w21
	b.ne	LBB30_84
; %bb.80:
	ldr	d0, [x12, _gGeomStampNatW@PAGEOFF]
	fabd	d1, d0, d9
	fmov	d0, #0.50000000
	fcmp	d1, d0
	b.gt	LBB30_84
; %bb.81:
	ldr	d1, [x13, _gGeomStampNatH@PAGEOFF]
	fabd	d1, d1, d8
	fcmp	d1, d0
	b.gt	LBB30_84
; %bb.82:
	ldr	d0, [x14, _gGeomStampWinW@PAGEOFF]
	fabd	d1, d0, d11
	fmov	d0, #0.50000000
	fcmp	d1, d0
	b.gt	LBB30_84
; %bb.83:
	ldr	d1, [x8, _gGeomStampWinH@PAGEOFF]
	fabd	d1, d1, d13
	fcmp	d1, d0
	b.le	LBB30_85
LBB30_84:
	strb	w22, [x9, _gGeomStampValid@PAGEOFF]
	str	w19, [x10, _gGeomStampMode@PAGEOFF]
	str	w21, [x11, _gGeomStampRot@PAGEOFF]
	str	d9, [x12, _gGeomStampNatW@PAGEOFF]
	str	d8, [x13, _gGeomStampNatH@PAGEOFF]
	str	d11, [x14, _gGeomStampWinW@PAGEOFF]
	mov	w20, #1                         ; =0x1
	str	d13, [x8, _gGeomStampWinH@PAGEOFF]
LBB30_85:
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
LBB30_86:
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
	ldrb	w8, [x27, _gHaveRotation@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB30_88
; %bb.87:
	ldr	w21, [x22, _gDetectedRotation@PAGEOFF]
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
Lloh1525:
	adrp	x8, l__unnamed_cfstring_.808@PAGE
Lloh1526:
	add	x8, x8, l__unnamed_cfstring_.808@PAGEOFF
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
	tbz	w21, #31, LBB30_62
LBB30_88:
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
Lloh1527:
	adrp	x8, l__unnamed_cfstring_.9@PAGE
Lloh1528:
	add	x8, x8, l__unnamed_cfstring_.9@PAGEOFF
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
	mov	w21, #0                         ; =0x0
	str	wzr, [x22, _gDetectedRotation@PAGEOFF]
	mov	w8, #1                          ; =0x1
	strb	w8, [x27, _gHaveRotation@PAGEOFF]
	b	LBB30_65
LBB30_89:
	mov	w20, #0                         ; =0x0
	b	LBB30_77
LBB30_90:
Ltmp1421:
	cmp	w1, #1
	b.ne	LBB30_100
; %bb.91:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w24, #0                         ; =0x0
	b	LBB30_57
LBB30_92:
Ltmp1406:
	cmp	w1, #1
	b.ne	LBB30_100
; %bb.93:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w22, #0                         ; =0x0
	b	LBB30_32
LBB30_94:
Ltmp1399:
	cmp	w1, #1
	b.ne	LBB30_100
; %bb.95:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w21, #0                         ; =0x0
	b	LBB30_24
LBB30_96:
Ltmp1394:
	cmp	w1, #1
	b.ne	LBB30_100
; %bb.97:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w20, #0                         ; =0x0
	b	LBB30_21
LBB30_98:
Ltmp1381:
	cmp	w1, #1
	b.ne	LBB30_100
; %bb.99:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB30_5
LBB30_100:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1453, Lloh1454, Lloh1455
	.loh AdrpLdrGotLdr	Lloh1450, Lloh1451, Lloh1452
	.loh AdrpLdr	Lloh1458, Lloh1459
	.loh AdrpAdrp	Lloh1456, Lloh1458
	.loh AdrpLdr	Lloh1456, Lloh1457
	.loh AdrpLdr	Lloh1460, Lloh1461
	.loh AdrpLdr	Lloh1468, Lloh1469
	.loh AdrpAdrp	Lloh1466, Lloh1468
	.loh AdrpLdr	Lloh1466, Lloh1467
	.loh AdrpAdd	Lloh1464, Lloh1465
	.loh AdrpAdd	Lloh1462, Lloh1463
	.loh AdrpLdr	Lloh1470, Lloh1471
	.loh AdrpLdr	Lloh1472, Lloh1473
	.loh AdrpAdd	Lloh1474, Lloh1475
	.loh AdrpLdr	Lloh1476, Lloh1477
	.loh AdrpLdr	Lloh1478, Lloh1479
	.loh AdrpLdr	Lloh1480, Lloh1481
	.loh AdrpLdr	Lloh1482, Lloh1483
	.loh AdrpLdr	Lloh1484, Lloh1485
	.loh AdrpLdr	Lloh1486, Lloh1487
	.loh AdrpLdr	Lloh1488, Lloh1489
	.loh AdrpAdd	Lloh1490, Lloh1491
	.loh AdrpLdr	Lloh1492, Lloh1493
	.loh AdrpLdr	Lloh1494, Lloh1495
	.loh AdrpAdd	Lloh1499, Lloh1500
	.loh AdrpAdrp	Lloh1498, Lloh1499
	.loh AdrpAdrp	Lloh1497, Lloh1498
	.loh AdrpAdrp	Lloh1496, Lloh1497
	.loh AdrpAdd	Lloh1501, Lloh1502
	.loh AdrpAdd	Lloh1503, Lloh1504
	.loh AdrpAdd	Lloh1505, Lloh1506
	.loh AdrpAdd	Lloh1507, Lloh1508
	.loh AdrpLdr	Lloh1509, Lloh1510
	.loh AdrpAdd	Lloh1513, Lloh1514
	.loh AdrpAdd	Lloh1511, Lloh1512
	.loh AdrpLdr	Lloh1515, Lloh1516
	.loh AdrpLdr	Lloh1517, Lloh1518
	.loh AdrpLdr	Lloh1519, Lloh1520
	.loh AdrpLdr	Lloh1521, Lloh1522
	.loh AdrpAdd	Lloh1523, Lloh1524
	.loh AdrpAdd	Lloh1525, Lloh1526
	.loh AdrpAdd	Lloh1527, Lloh1528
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
	.uleb128 Ltmp1377-Lfunc_begin21         ; >> Call Site 1 <<
	.uleb128 Ltmp1380-Ltmp1377              ;   Call between Ltmp1377 and Ltmp1380
	.uleb128 Ltmp1381-Lfunc_begin21         ;     jumps to Ltmp1381
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1380-Lfunc_begin21         ; >> Call Site 2 <<
	.uleb128 Ltmp1382-Ltmp1380              ;   Call between Ltmp1380 and Ltmp1382
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1382-Lfunc_begin21         ; >> Call Site 3 <<
	.uleb128 Ltmp1383-Ltmp1382              ;   Call between Ltmp1382 and Ltmp1383
	.uleb128 Ltmp1384-Lfunc_begin21         ;     jumps to Ltmp1384
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1383-Lfunc_begin21         ; >> Call Site 4 <<
	.uleb128 Ltmp1385-Ltmp1383              ;   Call between Ltmp1383 and Ltmp1385
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1385-Lfunc_begin21         ; >> Call Site 5 <<
	.uleb128 Ltmp1388-Ltmp1385              ;   Call between Ltmp1385 and Ltmp1388
	.uleb128 Ltmp1389-Lfunc_begin21         ;     jumps to Ltmp1389
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1388-Lfunc_begin21         ; >> Call Site 6 <<
	.uleb128 Ltmp1390-Ltmp1388              ;   Call between Ltmp1388 and Ltmp1390
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1390-Lfunc_begin21         ; >> Call Site 7 <<
	.uleb128 Ltmp1393-Ltmp1390              ;   Call between Ltmp1390 and Ltmp1393
	.uleb128 Ltmp1394-Lfunc_begin21         ;     jumps to Ltmp1394
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1393-Lfunc_begin21         ; >> Call Site 8 <<
	.uleb128 Ltmp1395-Ltmp1393              ;   Call between Ltmp1393 and Ltmp1395
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1395-Lfunc_begin21         ; >> Call Site 9 <<
	.uleb128 Ltmp1398-Ltmp1395              ;   Call between Ltmp1395 and Ltmp1398
	.uleb128 Ltmp1399-Lfunc_begin21         ;     jumps to Ltmp1399
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1398-Lfunc_begin21         ; >> Call Site 10 <<
	.uleb128 Ltmp1400-Ltmp1398              ;   Call between Ltmp1398 and Ltmp1400
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1400-Lfunc_begin21         ; >> Call Site 11 <<
	.uleb128 Ltmp1405-Ltmp1400              ;   Call between Ltmp1400 and Ltmp1405
	.uleb128 Ltmp1406-Lfunc_begin21         ;     jumps to Ltmp1406
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1405-Lfunc_begin21         ; >> Call Site 12 <<
	.uleb128 Ltmp1407-Ltmp1405              ;   Call between Ltmp1405 and Ltmp1407
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1407-Lfunc_begin21         ; >> Call Site 13 <<
	.uleb128 Ltmp1408-Ltmp1407              ;   Call between Ltmp1407 and Ltmp1408
	.uleb128 Ltmp1409-Lfunc_begin21         ;     jumps to Ltmp1409
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1410-Lfunc_begin21         ; >> Call Site 14 <<
	.uleb128 Ltmp1415-Ltmp1410              ;   Call between Ltmp1410 and Ltmp1415
	.uleb128 Ltmp1416-Lfunc_begin21         ;     jumps to Ltmp1416
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1415-Lfunc_begin21         ; >> Call Site 15 <<
	.uleb128 Ltmp1417-Ltmp1415              ;   Call between Ltmp1415 and Ltmp1417
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1417-Lfunc_begin21         ; >> Call Site 16 <<
	.uleb128 Ltmp1420-Ltmp1417              ;   Call between Ltmp1417 and Ltmp1420
	.uleb128 Ltmp1421-Lfunc_begin21         ;     jumps to Ltmp1421
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1420-Lfunc_begin21         ; >> Call Site 17 <<
	.uleb128 Lfunc_end21-Ltmp1420           ;   Call between Ltmp1420 and Lfunc_end21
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
Ltmp2230:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2230
Lttbase21:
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
Lloh1529:
	adrp	x9, _g_rl_ready@GOTPAGE
Lloh1530:
	ldr	x9, [x9, _g_rl_ready@GOTPAGEOFF]
Lloh1531:
	ldr	w9, [x9]
	cmp	w8, #1
	ccmp	w9, #0, #4, eq
	b.ne	LBB31_2
; %bb.1:
	mov	w0, #0                          ; =0x0
	ret
LBB31_2:
Lloh1532:
	adrp	x8, _g_inj_ready@GOTPAGE
Lloh1533:
	ldr	x8, [x8, _g_inj_ready@GOTPAGEOFF]
Lloh1534:
	ldr	w8, [x8]
	cmp	w8, #0
	cset	w0, ne
	ret
	.loh AdrpLdrGotLdr	Lloh1529, Lloh1530, Lloh1531
	.loh AdrpLdrGotLdr	Lloh1532, Lloh1533, Lloh1534
	.cfi_endproc
                                        ; -- End function
	.globl	_touchguard_primitive_configure ; -- Begin function touchguard_primitive_configure
	.p2align	2
_touchguard_primitive_configure:        ; @touchguard_primitive_configure
Lfunc_begin22:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception22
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
Lloh1535:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1536:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1537:
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	bl	_objc_retain
	mov	x0, x19
	bl	_objc_retain
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB32_3
; %bb.1:
Lloh1538:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1539:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1540:
	ldr	w8, [x8]
Lloh1541:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1542:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1543:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB32_4
; %bb.2:
	str	x19, [sp, #48]                  ; 8-byte Folded Spill
Lloh1544:
	adrp	x21, l__unnamed_nsdictionary_.439@PAGE
Lloh1545:
	add	x21, x21, l__unnamed_nsdictionary_.439@PAGEOFF
	b	LBB32_87
LBB32_3:
	str	x19, [sp, #48]                  ; 8-byte Folded Spill
Lloh1546:
	adrp	x21, l__unnamed_nsdictionary_.435@PAGE
Lloh1547:
	add	x21, x21, l__unnamed_nsdictionary_.435@PAGEOFF
	b	LBB32_87
LBB32_4:
Lloh1548:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1549:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Ltmp1422:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1423:
; %bb.5:
Ltmp1424:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp1425:
; %bb.6:
	tbnz	w0, #0, LBB32_8
; %bb.7:
	mov	x0, x19
	bl	_objc_release
Lloh1550:
	adrp	x19, ___NSDictionary0__struct@GOTPAGE
Lloh1551:
	ldr	x19, [x19, ___NSDictionary0__struct@GOTPAGEOFF]
LBB32_8:
Lloh1552:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.441@PAGE
Lloh1553:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.441@PAGEOFF]
Ltmp1427:
Lloh1554:
	adrp	x2, l__unnamed_cfstring_.177@PAGE
Lloh1555:
	add	x2, x2, l__unnamed_cfstring_.177@PAGEOFF
	str	x19, [sp, #48]                  ; 8-byte Folded Spill
	mov	x0, x19
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1428:
; %bb.9:
	mov	x21, x0
Lloh1556:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.443@PAGE
Lloh1557:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.443@PAGEOFF]
Ltmp1429:
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
Ltmp1430:
; %bb.10:
	tbz	w0, #0, LBB32_14
; %bb.11:
Ltmp1431:
Lloh1558:
	adrp	x2, l__unnamed_cfstring_.177@PAGE
Lloh1559:
	add	x2, x2, l__unnamed_cfstring_.177@PAGEOFF
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1432:
; %bb.12:
Ltmp1433:
	mov	x22, x0
	mov	x1, x19
	bl	_objc_msgSend
	str	w0, [sp, #28]                   ; 4-byte Folded Spill
Ltmp1434:
; %bb.13:
	mov	x0, x22
	bl	_objc_release
	b	LBB32_15
LBB32_14:
	str	wzr, [sp, #28]                  ; 4-byte Folded Spill
LBB32_15:
	mov	x0, x21
	bl	_objc_release
Ltmp1436:
Lloh1560:
	adrp	x2, l__unnamed_cfstring_.180@PAGE
Lloh1561:
	add	x2, x2, l__unnamed_cfstring_.180@PAGEOFF
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1437:
; %bb.16:
Ltmp1438:
	mov	x21, x0
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
Ltmp1439:
; %bb.17:
	tbz	w0, #0, LBB32_21
; %bb.18:
Ltmp1440:
Lloh1562:
	adrp	x2, l__unnamed_cfstring_.180@PAGE
Lloh1563:
	add	x2, x2, l__unnamed_cfstring_.180@PAGEOFF
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1441:
; %bb.19:
Ltmp1442:
	mov	x22, x0
	mov	x1, x19
	bl	_objc_msgSend
Ltmp1443:
; %bb.20:
	str	w0, [sp, #24]                   ; 4-byte Folded Spill
	mov	x0, x22
	bl	_objc_release
	b	LBB32_22
LBB32_21:
	str	wzr, [sp, #24]                  ; 4-byte Folded Spill
LBB32_22:
	mov	x0, x21
	bl	_objc_release
Ltmp1445:
Lloh1564:
	adrp	x2, l__unnamed_cfstring_.69@PAGE
Lloh1565:
	add	x2, x2, l__unnamed_cfstring_.69@PAGEOFF
	ldr	x20, [sp, #48]                  ; 8-byte Folded Reload
	mov	x0, x20
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1446:
; %bb.23:
	mov	x19, x0
Lloh1566:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.444@PAGE
Lloh1567:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.444@PAGEOFF]
Ltmp1447:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1448:
; %bb.24:
Ltmp1449:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp1450:
; %bb.25:
	tbz	w0, #0, LBB32_28
; %bb.26:
Ltmp1451:
Lloh1568:
	adrp	x2, l__unnamed_cfstring_.69@PAGE
Lloh1569:
	add	x2, x2, l__unnamed_cfstring_.69@PAGEOFF
	mov	x0, x20
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1452:
; %bb.27:
	mov	x20, x0
	b	LBB32_29
LBB32_28:
Lloh1570:
	adrp	x20, ___NSArray0__struct@GOTPAGE
Lloh1571:
	ldr	x20, [x20, ___NSArray0__struct@GOTPAGEOFF]
LBB32_29:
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
Lloh1572:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.446@PAGE
Lloh1573:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.446@PAGEOFF]
Ltmp1454:
	add	x2, sp, #64
	add	x3, sp, #160
	mov	x0, x20
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1455:
; %bb.30:
	mov	x26, x0
	str	x20, [sp, #56]                  ; 8-byte Folded Spill
	mov	w21, #0                         ; =0x0
	cbz	x0, LBB32_66
; %bb.31:
	ldr	x8, [sp, #80]
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.448@PAGE
	ldr	x20, [x8]
LBB32_32:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB32_33 Depth 2
	mov	x22, #0                         ; =0x0
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.448@PAGEOFF]
	str	x8, [sp, #32]                   ; 8-byte Folded Spill
LBB32_33:                               ;   Parent Loop BB32_32 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	LBB32_35
; %bb.34:                               ;   in Loop: Header=BB32_33 Depth=2
Ltmp1457:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp1458:
LBB32_35:                               ;   in Loop: Header=BB32_33 Depth=2
	cmp	w21, #63
	b.gt	LBB32_66
; %bb.36:                               ;   in Loop: Header=BB32_33 Depth=2
	ldr	x8, [sp, #72]
	add	x8, x8, x22, lsl #3
	ldr	x25, [x8]
Lloh1574:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1575:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Ltmp1459:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1460:
; %bb.37:                               ;   in Loop: Header=BB32_33 Depth=2
Ltmp1461:
	mov	x0, x25
	bl	_objc_opt_isKindOfClass
Ltmp1462:
; %bb.38:                               ;   in Loop: Header=BB32_33 Depth=2
	tbz	w0, #0, LBB32_63
; %bb.39:                               ;   in Loop: Header=BB32_33 Depth=2
	mov	x0, x25
	bl	_objc_retain
Ltmp1464:
	mov	x0, x25
	mov	x1, x24
Lloh1576:
	adrp	x2, l__unnamed_cfstring_.332@PAGE
Lloh1577:
	add	x2, x2, l__unnamed_cfstring_.332@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1465:
; %bb.40:                               ;   in Loop: Header=BB32_33 Depth=2
Ltmp1467:
	mov	x19, x0
	mov	x0, x25
	mov	x1, x24
Lloh1578:
	adrp	x2, l__unnamed_cfstring_.335@PAGE
Lloh1579:
	add	x2, x2, l__unnamed_cfstring_.335@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1468:
; %bb.41:                               ;   in Loop: Header=BB32_33 Depth=2
Ltmp1470:
	mov	x27, x0
	mov	x0, x25
	mov	x1, x24
Lloh1580:
	adrp	x2, l__unnamed_cfstring_.338@PAGE
Lloh1581:
	add	x2, x2, l__unnamed_cfstring_.338@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1471:
; %bb.42:                               ;   in Loop: Header=BB32_33 Depth=2
	mov	x28, x0
Lloh1582:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh1583:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1472:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1473:
; %bb.43:                               ;   in Loop: Header=BB32_33 Depth=2
Ltmp1474:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp1475:
; %bb.44:                               ;   in Loop: Header=BB32_33 Depth=2
	tbz	w0, #0, LBB32_59
; %bb.45:                               ;   in Loop: Header=BB32_33 Depth=2
Lloh1584:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh1585:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1476:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1477:
; %bb.46:                               ;   in Loop: Header=BB32_33 Depth=2
Ltmp1478:
	mov	x0, x27
	bl	_objc_opt_isKindOfClass
Ltmp1479:
; %bb.47:                               ;   in Loop: Header=BB32_33 Depth=2
	tbz	w0, #0, LBB32_59
; %bb.48:                               ;   in Loop: Header=BB32_33 Depth=2
Ltmp1481:
	mov	x0, x19
	ldr	x23, [sp, #32]                  ; 8-byte Folded Reload
	mov	x1, x23
	bl	_objc_msgSend
Ltmp1482:
; %bb.49:                               ;   in Loop: Header=BB32_33 Depth=2
Ltmp1484:
	mov.16b	v8, v0
	mov	x0, x27
	mov	x1, x23
	bl	_objc_msgSend
Ltmp1485:
; %bb.50:                               ;   in Loop: Header=BB32_33 Depth=2
	mov.16b	v9, v0
Lloh1586:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh1587:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1487:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1488:
; %bb.51:                               ;   in Loop: Header=BB32_33 Depth=2
Ltmp1489:
	mov	x0, x28
	bl	_objc_opt_isKindOfClass
Ltmp1490:
; %bb.52:                               ;   in Loop: Header=BB32_33 Depth=2
	fmov	d10, #24.00000000
	tbz	w0, #0, LBB32_55
; %bb.53:                               ;   in Loop: Header=BB32_33 Depth=2
Ltmp1491:
	mov	x0, x28
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1492:
; %bb.54:                               ;   in Loop: Header=BB32_33 Depth=2
	mov.16b	v10, v0
LBB32_55:                               ;   in Loop: Header=BB32_33 Depth=2
Ltmp1493:
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_point_valid
Ltmp1494:
; %bb.56:                               ;   in Loop: Header=BB32_33 Depth=2
	fmov	x8, d10
	and	x8, x8, #0x7fffffffffffffff
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x8, x9
	cset	w8, gt
	cbz	w0, LBB32_59
; %bb.57:                               ;   in Loop: Header=BB32_33 Depth=2
	tbnz	w8, #0, LBB32_59
; %bb.58:                               ;   in Loop: Header=BB32_33 Depth=2
	mov	w8, #24                         ; =0x18
	add	x9, sp, #288
	smaddl	x8, w21, w8, x9
	stp	d8, d9, [x8]
	str	d10, [x8, #16]
	add	w21, w21, #1
LBB32_59:                               ;   in Loop: Header=BB32_33 Depth=2
Ltmp1496:
	mov	x0, x28
	bl	_objc_release
Ltmp1497:
; %bb.60:                               ;   in Loop: Header=BB32_33 Depth=2
Ltmp1498:
	mov	x0, x27
	bl	_objc_release
Ltmp1499:
; %bb.61:                               ;   in Loop: Header=BB32_33 Depth=2
Ltmp1500:
	mov	x0, x19
	bl	_objc_release
Ltmp1501:
; %bb.62:                               ;   in Loop: Header=BB32_33 Depth=2
Ltmp1502:
	mov	x0, x25
	bl	_objc_release
Ltmp1503:
LBB32_63:                               ;   in Loop: Header=BB32_33 Depth=2
	add	x22, x22, #1
	cmp	x26, x22
	b.ne	LBB32_33
; %bb.64:                               ;   in Loop: Header=BB32_32 Depth=1
Ltmp1504:
	add	x2, sp, #64
	add	x3, sp, #160
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1505:
; %bb.65:                               ;   in Loop: Header=BB32_32 Depth=1
	mov	x26, x0
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.448@PAGE
	cbnz	x0, LBB32_32
LBB32_66:
Ltmp1507:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1508:
; %bb.67:
Ltmp1509:
	bl	_tg_check_failures
Ltmp1510:
; %bb.68:
Lloh1588:
	adrp	x8, __MergedGlobals@PAGE
Lloh1589:
	add	x8, x8, __MergedGlobals@PAGEOFF
	add	x9, x8, #4
	stlr	wzr, [x9]
	stlr	wzr, [x8]
Ltmp1511:
Lloh1590:
	adrp	x0, _gLock@PAGE
Lloh1591:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1512:
; %bb.69:
	adrp	x8, _gState@PAGE+2579
	strb	wzr, [x8, _gState@PAGEOFF+2579]
Ltmp1513:
Lloh1592:
	adrp	x0, _gLock@PAGE
Lloh1593:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1514:
; %bb.70:
Ltmp1515:
	bl	_tg_drop_stale_window_if_needed
Ltmp1516:
; %bb.71:
Ltmp1517:
	bl	_tg_refresh_geometry
Ltmp1518:
; %bb.72:
Ltmp1519:
Lloh1594:
	adrp	x0, _gLock@PAGE
Lloh1595:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1520:
; %bb.73:
Lloh1596:
	adrp	x8, _gState@PAGE+2424
Lloh1597:
	add	x8, x8, _gState@PAGEOFF+2424
	ldr	w9, [x8]
	cmp	w9, #0
	movi.2d	v0, #0000000000000000
	ldp	d1, d2, [x8, #16]
	fcsel	d8, d0, d1, eq
	fcsel	d9, d0, d2, eq
	cmp	w21, #1
	b.lt	LBB32_77
; %bb.74:
	mov	w20, w21
	add	x19, sp, #288
LBB32_75:                               ; =>This Inner Loop Header: Depth=1
Ltmp1522:
	mov	x0, x19
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_validate_circle
Ltmp1523:
; %bb.76:                               ;   in Loop: Header=BB32_75 Depth=1
	add	x19, x19, #24
	subs	x20, x20, #1
	b.ne	LBB32_75
LBB32_77:
	adrp	x8, _gScriptOwned@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gScriptOwned@PAGEOFF]
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	cbz	x0, LBB32_79
; %bb.78:
Lloh1598:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.450@PAGE
Lloh1599:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.450@PAGEOFF]
Ltmp1525:
	bl	_objc_msgSend
Ltmp1526:
	b	LBB32_80
LBB32_79:
Lloh1600:
	adrp	x0, l__unnamed_cfstring_.405@PAGE
Lloh1601:
	add	x0, x0, l__unnamed_cfstring_.405@PAGEOFF
LBB32_80:
	cmp	w21, #0
	cset	w19, gt
	adrp	x9, _gScriptOwner@PAGE
	ldr	x8, [x9, _gScriptOwner@PAGEOFF]
	str	x0, [x9, _gScriptOwner@PAGEOFF]
Ltmp1527:
	mov	x0, x8
	bl	_objc_release
Ltmp1528:
; %bb.81:
Lloh1602:
	adrp	x8, _gState@PAGE
Lloh1603:
	add	x8, x8, _gState@PAGEOFF
	ldp	w9, w10, [sp, #24]              ; 8-byte Folded Reload
	strb	w10, [x8]
	strb	w9, [x8, #1]
	cbz	w19, LBB32_83
; %bb.82:
	mov	w8, #24                         ; =0x18
	umull	x2, w21, w8
Lloh1604:
	adrp	x0, _gState@PAGE+40
Lloh1605:
	add	x0, x0, _gState@PAGEOFF+40
	add	x1, sp, #288
	mov	w3, #2544                       ; =0x9f0
	bl	___memcpy_chk
LBB32_83:
	adrp	x8, _gState@PAGE+1576
	str	w21, [x8, _gState@PAGEOFF+1576]
Ltmp1529:
Lloh1606:
	adrp	x0, _gLock@PAGE
Lloh1607:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1530:
; %bb.84:
Ltmp1531:
	bl	_tg_apply_effective_state
Ltmp1532:
; %bb.85:
Ltmp1533:
	bl	_touchguard_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1534:
; %bb.86:
Ltmp1551:
	mov	x21, x0
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1552:
LBB32_87:
Ltmp1553:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1554:
; %bb.88:
Ltmp1555:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1556:
; %bb.89:
	ldur	x8, [x29, #-128]
Lloh1608:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1609:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1610:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB32_91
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
	tbz	x16, #62, Ltmp2231
	brk	#0xc471
Ltmp2231:
	b	_objc_autoreleaseReturnValue
LBB32_91:
	bl	___stack_chk_fail
LBB32_92:
Ltmp1506:
	b	LBB32_109
LBB32_93:
Ltmp1456:
	b	LBB32_109
LBB32_94:
Ltmp1426:
	str	x19, [sp, #48]                  ; 8-byte Folded Spill
	mov	x19, x0
	cbnz	w1, LBB32_110
	b	LBB32_121
LBB32_95:
Ltmp1486:
	b	LBB32_109
LBB32_96:
Ltmp1483:
	b	LBB32_109
LBB32_97:
Ltmp1444:
	b	LBB32_107
LBB32_98:
Ltmp1435:
	b	LBB32_107
LBB32_99:
Ltmp1453:
	b	LBB32_107
LBB32_100:
Ltmp1535:
	b	LBB32_107
LBB32_101:
Ltmp1521:
	b	LBB32_107
LBB32_102:
Ltmp1495:
	b	LBB32_107
LBB32_103:
Ltmp1466:
	b	LBB32_109
LBB32_104:
Ltmp1469:
	b	LBB32_109
LBB32_105:
Ltmp1524:
	b	LBB32_109
LBB32_106:
Ltmp1480:
LBB32_107:
	mov	x19, x0
	b	LBB32_110
LBB32_108:
Ltmp1463:
LBB32_109:
	mov	x19, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
LBB32_110:
	cmp	w1, #1
	b.ne	LBB32_121
; %bb.111:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1611:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1612:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1536:
	str	x19, [sp]
Lloh1613:
	adrp	x2, l__unnamed_cfstring_.453@PAGE
Lloh1614:
	add	x2, x2, l__unnamed_cfstring_.453@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1537:
; %bb.112:
Ltmp1538:
	mov	x22, x0
	bl	_tg_enter_failsafe
Ltmp1539:
; %bb.113:
Ltmp1540:
	mov	x0, x22
	bl	_objc_release
Ltmp1541:
; %bb.114:
Lloh1615:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh1616:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh1617:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1618:
	ldr	x10, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1619:
	adrp	x9, l__unnamed_cfstring_.60@PAGE
Lloh1620:
	add	x9, x9, l__unnamed_cfstring_.60@PAGEOFF
	str	x8, [sp, #128]
	stp	x9, x10, [sp, #136]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp1542:
	str	x19, [sp]
Lloh1621:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh1622:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1543:
; %bb.115:
	mov	x22, x0
	str	x0, [sp, #152]
Lloh1623:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1624:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1625:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1626:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp1544:
	add	x2, sp, #144
	add	x3, sp, #128
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1545:
; %bb.116:
Ltmp1547:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Ltmp1548:
; %bb.117:
Ltmp1549:
	mov	x0, x19
	bl	_objc_release
Ltmp1550:
; %bb.118:
	bl	_objc_end_catch
	b	LBB32_87
LBB32_119:
Ltmp1546:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB32_121
LBB32_120:
Ltmp1557:
	mov	x19, x0
LBB32_121:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1535, Lloh1536, Lloh1537
	.loh AdrpLdrGotLdr	Lloh1541, Lloh1542, Lloh1543
	.loh AdrpLdrGotLdr	Lloh1538, Lloh1539, Lloh1540
	.loh AdrpAdd	Lloh1544, Lloh1545
	.loh AdrpAdd	Lloh1546, Lloh1547
	.loh AdrpLdr	Lloh1548, Lloh1549
	.loh AdrpLdrGot	Lloh1550, Lloh1551
	.loh AdrpAdd	Lloh1554, Lloh1555
	.loh AdrpLdr	Lloh1552, Lloh1553
	.loh AdrpLdr	Lloh1556, Lloh1557
	.loh AdrpAdd	Lloh1558, Lloh1559
	.loh AdrpAdd	Lloh1560, Lloh1561
	.loh AdrpAdd	Lloh1562, Lloh1563
	.loh AdrpAdd	Lloh1564, Lloh1565
	.loh AdrpLdr	Lloh1566, Lloh1567
	.loh AdrpAdd	Lloh1568, Lloh1569
	.loh AdrpLdrGot	Lloh1570, Lloh1571
	.loh AdrpLdr	Lloh1572, Lloh1573
	.loh AdrpLdr	Lloh1574, Lloh1575
	.loh AdrpAdd	Lloh1576, Lloh1577
	.loh AdrpAdd	Lloh1578, Lloh1579
	.loh AdrpAdd	Lloh1580, Lloh1581
	.loh AdrpLdr	Lloh1582, Lloh1583
	.loh AdrpLdr	Lloh1584, Lloh1585
	.loh AdrpLdr	Lloh1586, Lloh1587
	.loh AdrpAdd	Lloh1590, Lloh1591
	.loh AdrpAdd	Lloh1588, Lloh1589
	.loh AdrpAdd	Lloh1592, Lloh1593
	.loh AdrpAdd	Lloh1594, Lloh1595
	.loh AdrpAdd	Lloh1596, Lloh1597
	.loh AdrpLdr	Lloh1598, Lloh1599
	.loh AdrpAdd	Lloh1600, Lloh1601
	.loh AdrpAdd	Lloh1602, Lloh1603
	.loh AdrpAdd	Lloh1604, Lloh1605
	.loh AdrpAdd	Lloh1606, Lloh1607
	.loh AdrpLdrGotLdr	Lloh1608, Lloh1609, Lloh1610
	.loh AdrpAdd	Lloh1613, Lloh1614
	.loh AdrpLdr	Lloh1611, Lloh1612
	.loh AdrpAdd	Lloh1621, Lloh1622
	.loh AdrpAdd	Lloh1619, Lloh1620
	.loh AdrpAdrp	Lloh1617, Lloh1619
	.loh AdrpLdrGot	Lloh1617, Lloh1618
	.loh AdrpAdd	Lloh1615, Lloh1616
	.loh AdrpLdr	Lloh1625, Lloh1626
	.loh AdrpAdrp	Lloh1623, Lloh1625
	.loh AdrpLdr	Lloh1623, Lloh1624
Lfunc_end22:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table32:
Lexception22:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase22-Lttbaseref22
Lttbaseref22:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end22-Lcst_begin22
Lcst_begin22:
	.uleb128 Lfunc_begin22-Lfunc_begin22    ; >> Call Site 1 <<
	.uleb128 Ltmp1422-Lfunc_begin22         ;   Call between Lfunc_begin22 and Ltmp1422
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1422-Lfunc_begin22         ; >> Call Site 2 <<
	.uleb128 Ltmp1425-Ltmp1422              ;   Call between Ltmp1422 and Ltmp1425
	.uleb128 Ltmp1426-Lfunc_begin22         ;     jumps to Ltmp1426
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1425-Lfunc_begin22         ; >> Call Site 3 <<
	.uleb128 Ltmp1427-Ltmp1425              ;   Call between Ltmp1425 and Ltmp1427
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1427-Lfunc_begin22         ; >> Call Site 4 <<
	.uleb128 Ltmp1434-Ltmp1427              ;   Call between Ltmp1427 and Ltmp1434
	.uleb128 Ltmp1435-Lfunc_begin22         ;     jumps to Ltmp1435
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1434-Lfunc_begin22         ; >> Call Site 5 <<
	.uleb128 Ltmp1436-Ltmp1434              ;   Call between Ltmp1434 and Ltmp1436
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1436-Lfunc_begin22         ; >> Call Site 6 <<
	.uleb128 Ltmp1443-Ltmp1436              ;   Call between Ltmp1436 and Ltmp1443
	.uleb128 Ltmp1444-Lfunc_begin22         ;     jumps to Ltmp1444
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1443-Lfunc_begin22         ; >> Call Site 7 <<
	.uleb128 Ltmp1445-Ltmp1443              ;   Call between Ltmp1443 and Ltmp1445
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1445-Lfunc_begin22         ; >> Call Site 8 <<
	.uleb128 Ltmp1452-Ltmp1445              ;   Call between Ltmp1445 and Ltmp1452
	.uleb128 Ltmp1453-Lfunc_begin22         ;     jumps to Ltmp1453
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1452-Lfunc_begin22         ; >> Call Site 9 <<
	.uleb128 Ltmp1454-Ltmp1452              ;   Call between Ltmp1452 and Ltmp1454
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1454-Lfunc_begin22         ; >> Call Site 10 <<
	.uleb128 Ltmp1455-Ltmp1454              ;   Call between Ltmp1454 and Ltmp1455
	.uleb128 Ltmp1456-Lfunc_begin22         ;     jumps to Ltmp1456
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1457-Lfunc_begin22         ; >> Call Site 11 <<
	.uleb128 Ltmp1462-Ltmp1457              ;   Call between Ltmp1457 and Ltmp1462
	.uleb128 Ltmp1463-Lfunc_begin22         ;     jumps to Ltmp1463
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1462-Lfunc_begin22         ; >> Call Site 12 <<
	.uleb128 Ltmp1464-Ltmp1462              ;   Call between Ltmp1462 and Ltmp1464
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1464-Lfunc_begin22         ; >> Call Site 13 <<
	.uleb128 Ltmp1465-Ltmp1464              ;   Call between Ltmp1464 and Ltmp1465
	.uleb128 Ltmp1466-Lfunc_begin22         ;     jumps to Ltmp1466
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1467-Lfunc_begin22         ; >> Call Site 14 <<
	.uleb128 Ltmp1468-Ltmp1467              ;   Call between Ltmp1467 and Ltmp1468
	.uleb128 Ltmp1469-Lfunc_begin22         ;     jumps to Ltmp1469
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1470-Lfunc_begin22         ; >> Call Site 15 <<
	.uleb128 Ltmp1479-Ltmp1470              ;   Call between Ltmp1470 and Ltmp1479
	.uleb128 Ltmp1480-Lfunc_begin22         ;     jumps to Ltmp1480
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1481-Lfunc_begin22         ; >> Call Site 16 <<
	.uleb128 Ltmp1482-Ltmp1481              ;   Call between Ltmp1481 and Ltmp1482
	.uleb128 Ltmp1483-Lfunc_begin22         ;     jumps to Ltmp1483
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1484-Lfunc_begin22         ; >> Call Site 17 <<
	.uleb128 Ltmp1485-Ltmp1484              ;   Call between Ltmp1484 and Ltmp1485
	.uleb128 Ltmp1486-Lfunc_begin22         ;     jumps to Ltmp1486
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1487-Lfunc_begin22         ; >> Call Site 18 <<
	.uleb128 Ltmp1494-Ltmp1487              ;   Call between Ltmp1487 and Ltmp1494
	.uleb128 Ltmp1495-Lfunc_begin22         ;     jumps to Ltmp1495
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1496-Lfunc_begin22         ; >> Call Site 19 <<
	.uleb128 Ltmp1503-Ltmp1496              ;   Call between Ltmp1496 and Ltmp1503
	.uleb128 Ltmp1557-Lfunc_begin22         ;     jumps to Ltmp1557
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1504-Lfunc_begin22         ; >> Call Site 20 <<
	.uleb128 Ltmp1505-Ltmp1504              ;   Call between Ltmp1504 and Ltmp1505
	.uleb128 Ltmp1506-Lfunc_begin22         ;     jumps to Ltmp1506
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1507-Lfunc_begin22         ; >> Call Site 21 <<
	.uleb128 Ltmp1508-Ltmp1507              ;   Call between Ltmp1507 and Ltmp1508
	.uleb128 Ltmp1557-Lfunc_begin22         ;     jumps to Ltmp1557
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1509-Lfunc_begin22         ; >> Call Site 22 <<
	.uleb128 Ltmp1520-Ltmp1509              ;   Call between Ltmp1509 and Ltmp1520
	.uleb128 Ltmp1521-Lfunc_begin22         ;     jumps to Ltmp1521
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1522-Lfunc_begin22         ; >> Call Site 23 <<
	.uleb128 Ltmp1523-Ltmp1522              ;   Call between Ltmp1522 and Ltmp1523
	.uleb128 Ltmp1524-Lfunc_begin22         ;     jumps to Ltmp1524
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1525-Lfunc_begin22         ; >> Call Site 24 <<
	.uleb128 Ltmp1526-Ltmp1525              ;   Call between Ltmp1525 and Ltmp1526
	.uleb128 Ltmp1535-Lfunc_begin22         ;     jumps to Ltmp1535
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1527-Lfunc_begin22         ; >> Call Site 25 <<
	.uleb128 Ltmp1528-Ltmp1527              ;   Call between Ltmp1527 and Ltmp1528
	.uleb128 Ltmp1557-Lfunc_begin22         ;     jumps to Ltmp1557
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1529-Lfunc_begin22         ; >> Call Site 26 <<
	.uleb128 Ltmp1534-Ltmp1529              ;   Call between Ltmp1529 and Ltmp1534
	.uleb128 Ltmp1535-Lfunc_begin22         ;     jumps to Ltmp1535
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1551-Lfunc_begin22         ; >> Call Site 27 <<
	.uleb128 Ltmp1556-Ltmp1551              ;   Call between Ltmp1551 and Ltmp1556
	.uleb128 Ltmp1557-Lfunc_begin22         ;     jumps to Ltmp1557
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1556-Lfunc_begin22         ; >> Call Site 28 <<
	.uleb128 Ltmp1536-Ltmp1556              ;   Call between Ltmp1556 and Ltmp1536
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1536-Lfunc_begin22         ; >> Call Site 29 <<
	.uleb128 Ltmp1539-Ltmp1536              ;   Call between Ltmp1536 and Ltmp1539
	.uleb128 Ltmp1546-Lfunc_begin22         ;     jumps to Ltmp1546
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1540-Lfunc_begin22         ; >> Call Site 30 <<
	.uleb128 Ltmp1541-Ltmp1540              ;   Call between Ltmp1540 and Ltmp1541
	.uleb128 Ltmp1557-Lfunc_begin22         ;     jumps to Ltmp1557
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1542-Lfunc_begin22         ; >> Call Site 31 <<
	.uleb128 Ltmp1545-Ltmp1542              ;   Call between Ltmp1542 and Ltmp1545
	.uleb128 Ltmp1546-Lfunc_begin22         ;     jumps to Ltmp1546
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1547-Lfunc_begin22         ; >> Call Site 32 <<
	.uleb128 Ltmp1550-Ltmp1547              ;   Call between Ltmp1547 and Ltmp1550
	.uleb128 Ltmp1557-Lfunc_begin22         ;     jumps to Ltmp1557
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1550-Lfunc_begin22         ; >> Call Site 33 <<
	.uleb128 Lfunc_end22-Ltmp1550           ;   Call between Ltmp1550 and Lfunc_end22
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
Ltmp2232:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2232
Lttbase22:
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
Lloh1627:
	adrp	x0, _gLock@PAGE
Lloh1628:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
	adrp	x8, _gState@PAGE+2579
	ldrb	w8, [x8, _gState@PAGEOFF+2579]
	tbz	w8, #0, LBB33_2
; %bb.1:
	mov	w19, #0                         ; =0x0
	b	LBB33_5
LBB33_2:
	adrp	x8, _gState@PAGE+2380
	ldrb	w8, [x8, _gState@PAGEOFF+2380]
	tbz	w8, #0, LBB33_4
; %bb.3:
	adrp	x8, _gState@PAGE+2376
	mov	w19, #2                         ; =0x2
	str	w19, [x8, _gState@PAGEOFF+2376]
Lloh1629:
	adrp	x0, _gLock@PAGE
Lloh1630:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	b	LBB33_7
LBB33_4:
Lloh1631:
	adrp	x8, _gState@PAGE
Lloh1632:
	add	x8, x8, _gState@PAGEOFF
	ldrb	w9, [x8]
	ldr	w8, [x8, #1576]
	cmp	w8, #0
	csel	w19, wzr, w9, le
LBB33_5:
	adrp	x8, _gState@PAGE+2376
	str	w19, [x8, _gState@PAGEOFF+2376]
Lloh1633:
	adrp	x0, _gLock@PAGE
Lloh1634:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Lloh1635:
	adrp	x8, _gSendEventActive@PAGE
Lloh1636:
	add	x8, x8, _gSendEventActive@PAGEOFF
	ldar	w8, [x8]
	cbz	w8, LBB33_7
; %bb.6:
	mov	w0, #0                          ; =0x0
	bl	_tg_send_event_set_active
LBB33_7:
	mov	x0, x19
	bl	_tg_sync_window
	bl	_tg_schedule_rings
Lloh1637:
	adrp	x8, _g_inj_sbpid@GOTPAGE
Lloh1638:
	ldr	x8, [x8, _g_inj_sbpid@GOTPAGEOFF]
Lloh1639:
	ldr	x8, [x8]
	adrp	x9, _gAppliedSBpid@PAGE
	str	x8, [x9, _gAppliedSBpid@PAGEOFF]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh1627, Lloh1628
	.loh AdrpAdd	Lloh1629, Lloh1630
	.loh AdrpAdd	Lloh1631, Lloh1632
	.loh AdrpAdd	Lloh1635, Lloh1636
	.loh AdrpAdd	Lloh1633, Lloh1634
	.loh AdrpLdrGotLdr	Lloh1637, Lloh1638, Lloh1639
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function touchguard_primitive_start_recording
lCPI34_0:
	.quad	0x4082c00000000000              ; double 600
lCPI34_1:
	.quad	0x41cdcd6500000000              ; double 1.0E+9
lCPI34_2:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_primitive_start_recording
	.p2align	2
_touchguard_primitive_start_recording:  ; @touchguard_primitive_start_recording
Lfunc_begin23:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception23
; %bb.0:
	pacibsp
	sub	sp, sp, #336
	stp	d9, d8, [sp, #256]              ; 16-byte Folded Spill
	stp	x24, x23, [sp, #272]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #288]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #304]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #320]            ; 16-byte Folded Spill
	add	x29, sp, #320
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
Lloh1640:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1641:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1642:
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB34_3
; %bb.1:
Lloh1643:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1644:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1645:
	ldr	w8, [x8]
Lloh1646:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1647:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1648:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB34_6
; %bb.2:
Lloh1649:
	adrp	x20, l__unnamed_nsdictionary_.464@PAGE
Lloh1650:
	add	x20, x20, l__unnamed_nsdictionary_.464@PAGEOFF
	b	LBB34_4
LBB34_3:
Lloh1651:
	adrp	x20, l__unnamed_nsdictionary_.457@PAGE
Lloh1652:
	add	x20, x20, l__unnamed_nsdictionary_.457@PAGEOFF
LBB34_4:
	ldur	x8, [x29, #-72]
Lloh1653:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1654:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1655:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB34_40
; %bb.5:
	mov	x0, x20
	ldp	x29, x30, [sp, #320]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #304]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #288]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #272]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #256]              ; 16-byte Folded Reload
	add	sp, sp, #336
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2233
	brk	#0xc471
Ltmp2233:
	b	_objc_autoreleaseReturnValue
LBB34_6:
Ltmp1558:
	mov.16b	v8, v0
	bl	_tg_check_failures
Ltmp1559:
; %bb.7:
Ltmp1560:
	bl	_tg_drop_stale_window_if_needed
Ltmp1561:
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
Lloh1656:
	adrp	x9, lCPI34_0@PAGE
Lloh1657:
	ldr	d1, [x9, lCPI34_0@PAGEOFF]
	fcmp	d0, d1
	fcsel	d1, d1, d0, gt
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x8, x9
	fmov	d2, #5.00000000
	fccmp	d0, d2, #8, le
	fcsel	d8, d2, d1, mi
Ltmp1563:
Lloh1658:
	adrp	x0, _gLock@PAGE
Lloh1659:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1564:
; %bb.9:
	adrp	x19, _gPoints@PAGE
	ldr	x8, [x19, _gPoints@PAGEOFF]
	cbnz	x8, LBB34_11
; %bb.10:
	mov	w0, #8192                       ; =0x2000
	mov	w1, #16                         ; =0x10
	bl	_calloc
	str	x0, [x19, _gPoints@PAGEOFF]
	cbz	x0, LBB34_39
LBB34_11:
Lloh1660:
	adrp	x8, _gPointCount@PAGE
	str	wzr, [x8, _gPointCount@PAGEOFF]
Lloh1661:
	adrp	x8, _gState@PAGE+2380
Lloh1662:
	add	x8, x8, _gState@PAGEOFF+2380
	strh	wzr, [x8, #196]
	strb	wzr, [x8, #198]
	stur	xzr, [x8, #36]
	stur	xzr, [x8, #28]
	movi.2d	v0, #0000000000000000
	stur	q0, [x8, #92]
	stur	q0, [x8, #108]
	stur	q0, [x8, #124]
	stur	q0, [x8, #140]
	stur	q0, [x8, #156]
	mov	w9, #1                          ; =0x1
	strb	w9, [x8]
Ltmp1565:
	bl	_CACurrentMediaTime
Ltmp1566:
; %bb.12:
Lloh1663:
	adrp	x8, _gState@PAGE+2376
Lloh1664:
	add	x8, x8, _gState@PAGEOFF+2376
	fadd	d1, d8, d0
	stp	d0, d1, [x8, #16]
	ldr	w9, [x8, #8]
	add	w21, w9, #1
	str	w21, [x8, #8]
	ldrb	w9, [x8, #203]
	cmp	w9, #0
	mov	w10, #2                         ; =0x2
	csel	w10, wzr, w10, ne
	str	w10, [x8]
	eor	w20, w9, #0x1
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	w20, [x8, _gPrimitiveRecording@PAGEOFF]
LBB34_13:
Ltmp1567:
Lloh1665:
	adrp	x0, _gLock@PAGE
Lloh1666:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1568:
; %bb.14:
	ldr	x8, [x19, _gPoints@PAGEOFF]
	cbz	x8, LBB34_30
; %bb.15:
	tbz	w20, #0, LBB34_31
; %bb.16:
Ltmp1575:
	bl	_tg_window_ensure
Ltmp1576:
; %bb.17:
	tbz	w0, #0, LBB34_34
; %bb.18:
Ltmp1585:
	mov	w0, #1                          ; =0x1
	bl	_tg_window_show
Ltmp1586:
; %bb.19:
Ltmp1587:
	bl	_tg_start_timer
Ltmp1588:
; %bb.20:
Ltmp1589:
	bl	_tg_schedule_rings
Ltmp1590:
; %bb.21:
Ltmp1591:
	mov	w0, #1                          ; =0x1
	bl	_tg_send_event_set_active
Ltmp1592:
; %bb.22:
	adrp	x22, _gScriptOwner@PAGE
	ldr	x8, [x22, _gScriptOwner@PAGEOFF]
Lloh1667:
	adrp	x23, l__unnamed_cfstring_.405@PAGE
Lloh1668:
	add	x23, x23, l__unnamed_cfstring_.405@PAGEOFF
	cmp	x8, #0
	csel	x8, x23, x8, eq
	adrp	x9, _gWindowShown@PAGE
	ldrb	w9, [x9, _gWindowShown@PAGEOFF]
Lloh1669:
	adrp	x10, _gBounds@PAGE+16
Lloh1670:
	add	x10, x10, _gBounds@PAGEOFF+16
	ldp	d0, d1, [x10]
	adrp	x10, _gSendEventInstalled@PAGE
	ldrb	w10, [x10, _gSendEventInstalled@PAGEOFF]
Lloh1671:
	adrp	x11, _gSendEventActive@PAGE
Lloh1672:
	add	x11, x11, _gSendEventActive@PAGEOFF
	ldar	w11, [x11]
	cmp	w11, #0
	cset	w11, ne
Ltmp1593:
	stp	d0, d1, [sp, #24]
	stp	x8, x9, [sp, #8]
	str	d8, [sp]
Lloh1673:
	adrp	x0, l__unnamed_cfstring_.474@PAGE
Lloh1674:
	add	x0, x0, l__unnamed_cfstring_.474@PAGEOFF
	stp	x10, x11, [sp, #40]
	bl	_rl_log
Ltmp1594:
; %bb.23:
Lloh1675:
	adrp	x8, lCPI34_1@PAGE
Lloh1676:
	ldr	d0, [x8, lCPI34_1@PAGEOFF]
	fmul	d0, d8, d0
	fcvtzs	x1, d0
	mov	x0, #0                          ; =0x0
	bl	_dispatch_time
	mov	x20, x0
Ltmp1595:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1596:
; %bb.24:
	mov	x19, x0
	add	x8, sp, #56
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #56]
Lloh1677:
	adrp	x9, lCPI34_2@PAGE
Lloh1678:
	ldr	d0, [x9, lCPI34_2@PAGEOFF]
	str	d0, [sp, #64]
	add	x8, x8, #16
Lloh1679:
	adrp	x9, "___block_descriptor_44_e5_v8?0l"@PAGE
Lloh1680:
	add	x9, x9, "___block_descriptor_44_e5_v8?0l"@PAGEOFF
	adrp	x16, ___touchguard_primitive_start_recording_block_invoke@PAGE
	add	x16, x16, ___touchguard_primitive_start_recording_block_invoke@PAGEOFF
	pacia	x16, x8
	stp	x16, x9, [sp, #72]
	str	w21, [sp, #96]
	str	d8, [sp, #88]
Ltmp1597:
	add	x0, sp, #56
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1598:
; %bb.25:
	mov	x21, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	bl	_dispatch_after
Ltmp1599:
	mov	x0, x21
	bl	_objc_release
Ltmp1600:
; %bb.26:
Ltmp1601:
	mov	x0, x19
	bl	_objc_release
Ltmp1602:
; %bb.27:
Lloh1681:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh1682:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh1683:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh1684:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
	str	x9, [sp, #160]
Lloh1685:
	adrp	x9, l__unnamed_cfstring_.483@PAGE
Lloh1686:
	add	x9, x9, l__unnamed_cfstring_.483@PAGEOFF
	stp	x8, x9, [sp, #136]
Lloh1687:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh1688:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1689:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.243@PAGE
Lloh1690:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.243@PAGEOFF]
Ltmp1603:
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1604:
; %bb.28:
	mov	x19, x0
Lloh1691:
	adrp	x8, l__unnamed_cfstring_.486@PAGE
Lloh1692:
	add	x8, x8, l__unnamed_cfstring_.486@PAGEOFF
	str	x8, [sp, #152]
	ldr	x8, [x22, _gScriptOwner@PAGEOFF]
	cmp	x8, #0
	csel	x8, x23, x8, eq
	stp	x0, x8, [sp, #168]
Lloh1693:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1694:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1695:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1696:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp1605:
	add	x2, sp, #160
	add	x3, sp, #136
	mov	w4, #3                          ; =0x3
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1606:
; %bb.29:
Ltmp1627:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
Ltmp1628:
	b	LBB34_4
LBB34_30:
Lloh1697:
	adrp	x20, l__unnamed_nsdictionary_.468@PAGE
Lloh1698:
	add	x20, x20, l__unnamed_nsdictionary_.468@PAGEOFF
	b	LBB34_4
LBB34_31:
Ltmp1569:
Lloh1699:
	adrp	x0, _gLock@PAGE
Lloh1700:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1570:
; %bb.32:
Lloh1701:
	adrp	x8, _gState@PAGE+2376
Lloh1702:
	add	x8, x8, _gState@PAGEOFF+2376
	strb	wzr, [x8, #4]
	ldr	w9, [x8, #8]
	add	w9, w9, #1
	str	w9, [x8, #8]
	str	wzr, [x8]
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Ltmp1571:
Lloh1703:
	adrp	x0, _gLock@PAGE
Lloh1704:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1572:
; %bb.33:
Lloh1705:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh1706:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh1707:
	adrp	x9, l__unnamed_cfstring_.60@PAGE
Lloh1708:
	add	x9, x9, l__unnamed_cfstring_.60@PAGEOFF
	stp	x8, x9, [x29, #-104]
Lloh1709:
	adrp	x8, _gLastError@PAGE
Lloh1710:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh1711:
	adrp	x9, l__unnamed_cfstring_.471@PAGE
Lloh1712:
	add	x9, x9, l__unnamed_cfstring_.471@PAGEOFF
	cmp	x8, #0
	csel	x8, x9, x8, eq
Lloh1713:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1714:
	ldr	x9, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
	stp	x9, x8, [x29, #-88]
Lloh1715:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1716:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1717:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1718:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp1573:
	sub	x2, x29, #88
	sub	x3, x29, #104
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1574:
	b	LBB34_38
LBB34_34:
Ltmp1577:
Lloh1719:
	adrp	x0, _gLock@PAGE
Lloh1720:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1578:
; %bb.35:
Lloh1721:
	adrp	x8, _gState@PAGE+2376
Lloh1722:
	add	x8, x8, _gState@PAGEOFF+2376
	strb	wzr, [x8, #4]
	ldr	w9, [x8, #8]
	add	w9, w9, #1
	str	w9, [x8, #8]
	str	wzr, [x8]
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Ltmp1579:
Lloh1723:
	adrp	x0, _gLock@PAGE
Lloh1724:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1580:
; %bb.36:
	adrp	x19, _gLastError@PAGE
	ldr	x8, [x19, _gLastError@PAGEOFF]
Lloh1725:
	adrp	x9, l__unnamed_cfstring_.27@PAGE
Lloh1726:
	add	x9, x9, l__unnamed_cfstring_.27@PAGEOFF
	cmp	x8, #0
	csel	x0, x9, x8, eq
Ltmp1581:
	bl	_tg_enter_failsafe
Ltmp1582:
; %bb.37:
Lloh1727:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh1728:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh1729:
	adrp	x9, l__unnamed_cfstring_.60@PAGE
Lloh1730:
	add	x9, x9, l__unnamed_cfstring_.60@PAGEOFF
	stp	x8, x9, [x29, #-136]
	ldr	x8, [x19, _gLastError@PAGEOFF]
Lloh1731:
	adrp	x9, l__unnamed_cfstring_.30@PAGE
Lloh1732:
	add	x9, x9, l__unnamed_cfstring_.30@PAGEOFF
	cmp	x8, #0
	csel	x8, x9, x8, eq
Lloh1733:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1734:
	ldr	x9, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
	stp	x9, x8, [x29, #-120]
Lloh1735:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1736:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1737:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1738:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp1583:
	sub	x2, x29, #120
	sub	x3, x29, #136
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1584:
LBB34_38:
	mov	x20, x0
	b	LBB34_4
LBB34_39:
	mov	w21, #0                         ; =0x0
	mov	w20, #0                         ; =0x0
	b	LBB34_13
LBB34_40:
	bl	___stack_chk_fail
LBB34_41:
Ltmp1562:
	mov	x19, x0
	cbnz	w1, LBB34_43
	b	LBB34_56
LBB34_42:
Ltmp1607:
	mov	x19, x0
LBB34_43:
	cmp	w1, #1
	b.ne	LBB34_56
; %bb.44:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Ltmp1608:
Lloh1739:
	adrp	x0, _gLock@PAGE
Lloh1740:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1609:
; %bb.45:
Lloh1741:
	adrp	x8, _gState@PAGE+2376
Lloh1742:
	add	x8, x8, _gState@PAGEOFF+2376
	strb	wzr, [x8, #4]
	str	wzr, [x8]
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Ltmp1610:
Lloh1743:
	adrp	x0, _gLock@PAGE
Lloh1744:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1611:
; %bb.46:
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1745:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1746:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1612:
	str	x19, [sp]
Lloh1747:
	adrp	x2, l__unnamed_cfstring_.489@PAGE
Lloh1748:
	add	x2, x2, l__unnamed_cfstring_.489@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1613:
; %bb.47:
Ltmp1614:
	mov	x21, x0
	bl	_tg_enter_failsafe
Ltmp1615:
; %bb.48:
Ltmp1616:
	mov	x0, x21
	bl	_objc_release
Ltmp1617:
; %bb.49:
Lloh1749:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh1750:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh1751:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1752:
	ldr	x10, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1753:
	adrp	x9, l__unnamed_cfstring_.60@PAGE
Lloh1754:
	add	x9, x9, l__unnamed_cfstring_.60@PAGEOFF
	str	x8, [sp, #104]
	stp	x9, x10, [sp, #112]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp1618:
	str	x19, [sp]
Lloh1755:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh1756:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1619:
; %bb.50:
	mov	x21, x0
	str	x0, [sp, #128]
Lloh1757:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1758:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1759:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1760:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp1620:
	add	x2, sp, #120
	add	x3, sp, #104
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1621:
; %bb.51:
Ltmp1623:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1624:
; %bb.52:
Ltmp1625:
	mov	x0, x19
	bl	_objc_release
Ltmp1626:
; %bb.53:
	bl	_objc_end_catch
	b	LBB34_4
LBB34_54:
Ltmp1622:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB34_56
LBB34_55:
Ltmp1629:
	mov	x19, x0
LBB34_56:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1640, Lloh1641, Lloh1642
	.loh AdrpLdrGotLdr	Lloh1646, Lloh1647, Lloh1648
	.loh AdrpLdrGotLdr	Lloh1643, Lloh1644, Lloh1645
	.loh AdrpAdd	Lloh1649, Lloh1650
	.loh AdrpAdd	Lloh1651, Lloh1652
	.loh AdrpLdrGotLdr	Lloh1653, Lloh1654, Lloh1655
	.loh AdrpAdd	Lloh1658, Lloh1659
	.loh AdrpLdr	Lloh1656, Lloh1657
	.loh AdrpAdd	Lloh1661, Lloh1662
	.loh AdrpAdrp	Lloh1660, Lloh1661
	.loh AdrpAdd	Lloh1663, Lloh1664
	.loh AdrpAdd	Lloh1665, Lloh1666
	.loh AdrpAdd	Lloh1673, Lloh1674
	.loh AdrpAdd	Lloh1671, Lloh1672
	.loh AdrpAdd	Lloh1669, Lloh1670
	.loh AdrpAdd	Lloh1667, Lloh1668
	.loh AdrpLdr	Lloh1675, Lloh1676
	.loh AdrpAdd	Lloh1679, Lloh1680
	.loh AdrpAdrp	Lloh1677, Lloh1679
	.loh AdrpLdr	Lloh1677, Lloh1678
	.loh AdrpLdr	Lloh1689, Lloh1690
	.loh AdrpAdrp	Lloh1687, Lloh1689
	.loh AdrpLdr	Lloh1687, Lloh1688
	.loh AdrpAdd	Lloh1685, Lloh1686
	.loh AdrpLdrGot	Lloh1683, Lloh1684
	.loh AdrpAdd	Lloh1681, Lloh1682
	.loh AdrpLdr	Lloh1695, Lloh1696
	.loh AdrpAdrp	Lloh1693, Lloh1695
	.loh AdrpLdr	Lloh1693, Lloh1694
	.loh AdrpAdd	Lloh1691, Lloh1692
	.loh AdrpAdd	Lloh1697, Lloh1698
	.loh AdrpAdd	Lloh1699, Lloh1700
	.loh AdrpAdd	Lloh1703, Lloh1704
	.loh AdrpAdd	Lloh1701, Lloh1702
	.loh AdrpLdr	Lloh1717, Lloh1718
	.loh AdrpAdrp	Lloh1715, Lloh1717
	.loh AdrpLdr	Lloh1715, Lloh1716
	.loh AdrpLdrGot	Lloh1713, Lloh1714
	.loh AdrpAdd	Lloh1711, Lloh1712
	.loh AdrpLdr	Lloh1709, Lloh1710
	.loh AdrpAdd	Lloh1707, Lloh1708
	.loh AdrpAdd	Lloh1705, Lloh1706
	.loh AdrpAdd	Lloh1719, Lloh1720
	.loh AdrpAdd	Lloh1723, Lloh1724
	.loh AdrpAdd	Lloh1721, Lloh1722
	.loh AdrpAdd	Lloh1725, Lloh1726
	.loh AdrpLdr	Lloh1737, Lloh1738
	.loh AdrpAdrp	Lloh1735, Lloh1737
	.loh AdrpLdr	Lloh1735, Lloh1736
	.loh AdrpLdrGot	Lloh1733, Lloh1734
	.loh AdrpAdd	Lloh1731, Lloh1732
	.loh AdrpAdd	Lloh1729, Lloh1730
	.loh AdrpAdd	Lloh1727, Lloh1728
	.loh AdrpAdd	Lloh1739, Lloh1740
	.loh AdrpAdd	Lloh1743, Lloh1744
	.loh AdrpAdd	Lloh1741, Lloh1742
	.loh AdrpAdd	Lloh1747, Lloh1748
	.loh AdrpLdr	Lloh1745, Lloh1746
	.loh AdrpAdd	Lloh1755, Lloh1756
	.loh AdrpAdd	Lloh1753, Lloh1754
	.loh AdrpAdrp	Lloh1751, Lloh1753
	.loh AdrpLdrGot	Lloh1751, Lloh1752
	.loh AdrpAdd	Lloh1749, Lloh1750
	.loh AdrpLdr	Lloh1759, Lloh1760
	.loh AdrpAdrp	Lloh1757, Lloh1759
	.loh AdrpLdr	Lloh1757, Lloh1758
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
	.uleb128 Lfunc_begin23-Lfunc_begin23    ; >> Call Site 1 <<
	.uleb128 Ltmp1558-Lfunc_begin23         ;   Call between Lfunc_begin23 and Ltmp1558
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1558-Lfunc_begin23         ; >> Call Site 2 <<
	.uleb128 Ltmp1561-Ltmp1558              ;   Call between Ltmp1558 and Ltmp1561
	.uleb128 Ltmp1562-Lfunc_begin23         ;     jumps to Ltmp1562
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1563-Lfunc_begin23         ; >> Call Site 3 <<
	.uleb128 Ltmp1598-Ltmp1563              ;   Call between Ltmp1563 and Ltmp1598
	.uleb128 Ltmp1607-Lfunc_begin23         ;     jumps to Ltmp1607
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1599-Lfunc_begin23         ; >> Call Site 4 <<
	.uleb128 Ltmp1602-Ltmp1599              ;   Call between Ltmp1599 and Ltmp1602
	.uleb128 Ltmp1629-Lfunc_begin23         ;     jumps to Ltmp1629
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1603-Lfunc_begin23         ; >> Call Site 5 <<
	.uleb128 Ltmp1606-Ltmp1603              ;   Call between Ltmp1603 and Ltmp1606
	.uleb128 Ltmp1607-Lfunc_begin23         ;     jumps to Ltmp1607
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1627-Lfunc_begin23         ; >> Call Site 6 <<
	.uleb128 Ltmp1628-Ltmp1627              ;   Call between Ltmp1627 and Ltmp1628
	.uleb128 Ltmp1629-Lfunc_begin23         ;     jumps to Ltmp1629
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1569-Lfunc_begin23         ; >> Call Site 7 <<
	.uleb128 Ltmp1584-Ltmp1569              ;   Call between Ltmp1569 and Ltmp1584
	.uleb128 Ltmp1607-Lfunc_begin23         ;     jumps to Ltmp1607
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1584-Lfunc_begin23         ; >> Call Site 8 <<
	.uleb128 Ltmp1608-Ltmp1584              ;   Call between Ltmp1584 and Ltmp1608
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1608-Lfunc_begin23         ; >> Call Site 9 <<
	.uleb128 Ltmp1615-Ltmp1608              ;   Call between Ltmp1608 and Ltmp1615
	.uleb128 Ltmp1622-Lfunc_begin23         ;     jumps to Ltmp1622
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1616-Lfunc_begin23         ; >> Call Site 10 <<
	.uleb128 Ltmp1617-Ltmp1616              ;   Call between Ltmp1616 and Ltmp1617
	.uleb128 Ltmp1629-Lfunc_begin23         ;     jumps to Ltmp1629
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1618-Lfunc_begin23         ; >> Call Site 11 <<
	.uleb128 Ltmp1621-Ltmp1618              ;   Call between Ltmp1618 and Ltmp1621
	.uleb128 Ltmp1622-Lfunc_begin23         ;     jumps to Ltmp1622
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1623-Lfunc_begin23         ; >> Call Site 12 <<
	.uleb128 Ltmp1626-Ltmp1623              ;   Call between Ltmp1623 and Ltmp1626
	.uleb128 Ltmp1629-Lfunc_begin23         ;     jumps to Ltmp1629
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1626-Lfunc_begin23         ; >> Call Site 13 <<
	.uleb128 Lfunc_end23-Ltmp1626           ;   Call between Ltmp1626 and Lfunc_end23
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
Ltmp2234:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2234
Lttbase23:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __touchguard_primitive_start_recording_block_invoke
___touchguard_primitive_start_recording_block_invoke: ; @__touchguard_primitive_start_recording_block_invoke
Lfunc_begin24:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception24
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
Ltmp1630:
Lloh1761:
	adrp	x0, _gLock@PAGE
Lloh1762:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1631:
; %bb.1:
	adrp	x8, _gState@PAGE+2380
	ldrb	w8, [x8, _gState@PAGEOFF+2380]
	cmp	w8, #1
	b.ne	LBB35_4
; %bb.2:
Lloh1763:
	adrp	x8, _gState@PAGE+2384
Lloh1764:
	ldr	w8, [x8, _gState@PAGEOFF+2384]
	ldr	w9, [x19, #40]
	cmp	w8, w9
	b.ne	LBB35_4
; %bb.3:
	adrp	x8, _gPrimitiveRecording@PAGE
	ldrb	w20, [x8, _gPrimitiveRecording@PAGEOFF]
	b	LBB35_5
LBB35_4:
	mov	w20, #0                         ; =0x0
LBB35_5:
Ltmp1632:
Lloh1765:
	adrp	x0, _gLock@PAGE
Lloh1766:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1633:
; %bb.6:
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	and	w8, w20, w8
	tbz	w8, #0, LBB35_9
; %bb.7:
	ldr	d0, [x19, #32]
Ltmp1634:
	str	d0, [sp]
Lloh1767:
	adrp	x0, l__unnamed_cfstring_.477@PAGE
Lloh1768:
	add	x0, x0, l__unnamed_cfstring_.477@PAGEOFF
	bl	_rl_log
Ltmp1635:
; %bb.8:
Ltmp1636:
	bl	_touchguard_primitive_stop_recording
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp1637:
LBB35_9:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB35_10:
Ltmp1638:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB35_15
; %bb.11:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1769:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1770:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1771:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1772:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1639:
	str	x19, [sp]
Lloh1773:
	adrp	x2, l__unnamed_cfstring_.480@PAGE
Lloh1774:
	add	x2, x2, l__unnamed_cfstring_.480@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1640:
; %bb.12:
Ltmp1641:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp1642:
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
	tbz	x16, #62, Ltmp2235
	brk	#0xc471
Ltmp2235:
	b	_objc_end_catch
LBB35_14:
Ltmp1643:
	mov	x19, x0
	bl	_objc_end_catch
LBB35_15:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1761, Lloh1762
	.loh AdrpLdr	Lloh1763, Lloh1764
	.loh AdrpAdd	Lloh1765, Lloh1766
	.loh AdrpAdd	Lloh1767, Lloh1768
	.loh AdrpAdd	Lloh1773, Lloh1774
	.loh AdrpLdr	Lloh1771, Lloh1772
	.loh AdrpAdrp	Lloh1769, Lloh1771
	.loh AdrpLdr	Lloh1769, Lloh1770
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
	.uleb128 Ltmp1630-Lfunc_begin24         ; >> Call Site 1 <<
	.uleb128 Ltmp1637-Ltmp1630              ;   Call between Ltmp1630 and Ltmp1637
	.uleb128 Ltmp1638-Lfunc_begin24         ;     jumps to Ltmp1638
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1637-Lfunc_begin24         ; >> Call Site 2 <<
	.uleb128 Ltmp1639-Ltmp1637              ;   Call between Ltmp1637 and Ltmp1639
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1639-Lfunc_begin24         ; >> Call Site 3 <<
	.uleb128 Ltmp1642-Ltmp1639              ;   Call between Ltmp1639 and Ltmp1642
	.uleb128 Ltmp1643-Lfunc_begin24         ;     jumps to Ltmp1643
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1642-Lfunc_begin24         ; >> Call Site 4 <<
	.uleb128 Lfunc_end24-Ltmp1642           ;   Call between Ltmp1642 and Lfunc_end24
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
Ltmp2236:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2236
Lttbase24:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_primitive_stop_recording ; -- Begin function touchguard_primitive_stop_recording
	.p2align	2
_touchguard_primitive_stop_recording:   ; @touchguard_primitive_stop_recording
Lfunc_begin25:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception25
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
	sub	sp, sp, #416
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
Lloh1775:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1776:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1777:
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB36_35
; %bb.1:
Ltmp1644:
	bl	_tg_check_failures
Ltmp1645:
; %bb.2:
Ltmp1646:
	bl	_tg_drop_stale_window_if_needed
Ltmp1647:
; %bb.3:
Ltmp1648:
	mov	w0, #0                          ; =0x0
	bl	_tg_send_event_set_active
Ltmp1649:
; %bb.4:
Ltmp1651:
Lloh1778:
	adrp	x0, _gLock@PAGE
Lloh1779:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1652:
; %bb.5:
Lloh1780:
	adrp	x8, _gState@PAGE+2380
Lloh1781:
	add	x8, x8, _gState@PAGEOFF+2380
	ldrb	w20, [x8]
	strb	wzr, [x8]
	ldr	w9, [x8, #4]
	add	w9, w9, #1
	str	w9, [x8, #4]
Lloh1782:
	adrp	x9, _gPrimitiveRecording@PAGE
	strb	wzr, [x9, _gPrimitiveRecording@PAGEOFF]
Lloh1783:
	adrp	x9, _gPointCount@PAGE
Lloh1784:
	ldr	w19, [x9, _gPointCount@PAGEOFF]
	ldur	d10, [x8, #36]
	ldur	d9, [x8, #28]
	ldur	d15, [x8, #92]
	ldur	d14, [x8, #100]
	ldur	d13, [x8, #116]
	ldur	d12, [x8, #124]
	ldur	d1, [x8, #132]
	ldur	d0, [x8, #140]
	str	d0, [sp, #120]                  ; 8-byte Folded Spill
	ldur	d0, [x8, #148]
	stp	d0, d1, [sp, #128]              ; 16-byte Folded Spill
	ldur	d8, [x8, #156]
	ldur	d11, [x8, #164]
Ltmp1653:
Lloh1785:
	adrp	x0, _gLock@PAGE
Lloh1786:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1654:
; %bb.6:
	fcvtzs	w21, d10
	fcvtzs	w8, d8
Ltmp1655:
	ldp	d1, d0, [sp, #120]              ; 16-byte Folded Reload
	stp	d0, d1, [sp, #72]
	ldr	d0, [sp, #136]                  ; 8-byte Folded Reload
	stp	d11, d0, [sp, #56]
	stp	d13, d12, [sp, #40]
	stp	d15, d14, [sp, #24]
	stp	x21, x8, [sp, #8]
Lloh1787:
	adrp	x0, l__unnamed_cfstring_.496@PAGE
Lloh1788:
	add	x0, x0, l__unnamed_cfstring_.496@PAGEOFF
	str	x19, [sp]
	bl	_rl_log
Ltmp1656:
; %bb.7:
Ltmp1657:
	bl	_tg_apply_effective_state
Ltmp1658:
; %bb.8:
Lloh1789:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh1790:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh1791:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh1792:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
	str	x9, [sp, #288]
Lloh1793:
	adrp	x9, l__unnamed_cfstring_.89@PAGE
Lloh1794:
	add	x9, x9, l__unnamed_cfstring_.89@PAGEOFF
	stp	x8, x9, [sp, #176]
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1795:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh1796:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.92@PAGEOFF]
Ltmp1659:
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]                  ; 8-byte Folded Spill
Ltmp1660:
; %bb.9:
	ldr	x8, [sp, #112]                  ; 8-byte Folded Reload
	str	x8, [sp, #296]
Lloh1797:
	adrp	x8, l__unnamed_cfstring_.95@PAGE
Lloh1798:
	add	x8, x8, l__unnamed_cfstring_.95@PAGEOFF
	str	x8, [sp, #192]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1799:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh1800:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Ltmp1661:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
Ltmp1662:
; %bb.10:
	ldr	x8, [sp, #104]                  ; 8-byte Folded Reload
	str	x8, [sp, #304]
Lloh1801:
	adrp	x8, l__unnamed_cfstring_.100@PAGE
Lloh1802:
	add	x8, x8, l__unnamed_cfstring_.100@PAGEOFF
	str	x8, [sp, #200]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1663:
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]                   ; 8-byte Folded Spill
Ltmp1664:
; %bb.11:
	ldr	x8, [sp, #96]                   ; 8-byte Folded Reload
	str	x8, [sp, #312]
Lloh1803:
	adrp	x8, l__unnamed_cfstring_.499@PAGE
Lloh1804:
	add	x8, x8, l__unnamed_cfstring_.499@PAGEOFF
	str	x8, [sp, #208]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	fcvtzs	x2, d9
Lloh1805:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.114@PAGE
Lloh1806:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.114@PAGEOFF]
Ltmp1665:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
Ltmp1666:
; %bb.12:
	ldr	x8, [sp, #88]                   ; 8-byte Folded Reload
	str	x8, [sp, #320]
Lloh1807:
	adrp	x8, l__unnamed_cfstring_.502@PAGE
Lloh1808:
	add	x8, x8, l__unnamed_cfstring_.502@PAGEOFF
	str	x8, [sp, #216]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	fcvtzs	x2, d8
Ltmp1667:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1668:
; %bb.13:
	mov	x23, x0
	str	x0, [sp, #328]
Lloh1809:
	adrp	x8, l__unnamed_cfstring_.270@PAGE
Lloh1810:
	add	x8, x8, l__unnamed_cfstring_.270@PAGEOFF
	str	x8, [sp, #224]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	fcvtzs	x2, d15
Ltmp1669:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1670:
; %bb.14:
	mov	x24, x0
	str	x0, [sp, #336]
Lloh1811:
	adrp	x8, l__unnamed_cfstring_.273@PAGE
Lloh1812:
	add	x8, x8, l__unnamed_cfstring_.273@PAGEOFF
	str	x8, [sp, #232]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	fcvtzs	x2, d14
Ltmp1671:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1672:
; %bb.15:
	mov	x25, x0
	str	x0, [sp, #344]
Lloh1813:
	adrp	x8, l__unnamed_cfstring_.505@PAGE
Lloh1814:
	add	x8, x8, l__unnamed_cfstring_.505@PAGEOFF
	str	x8, [sp, #240]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	fcvtzs	x2, d13
Ltmp1673:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1674:
; %bb.16:
	mov	x27, x0
	str	x0, [sp, #352]
Lloh1815:
	adrp	x8, l__unnamed_cfstring_.372@PAGE
Lloh1816:
	add	x8, x8, l__unnamed_cfstring_.372@PAGEOFF
	str	x8, [sp, #248]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	fcvtzs	x2, d12
Ltmp1675:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1676:
; %bb.17:
	mov	x28, x0
	str	x0, [sp, #360]
Lloh1817:
	adrp	x8, l__unnamed_cfstring_.375@PAGE
Lloh1818:
	add	x8, x8, l__unnamed_cfstring_.375@PAGEOFF
	str	x8, [sp, #256]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	fcvtzs	x2, d11
Ltmp1677:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1678:
; %bb.18:
	mov	x19, x0
	str	x0, [sp, #368]
Lloh1819:
	adrp	x8, l__unnamed_cfstring_.378@PAGE
Lloh1820:
	add	x8, x8, l__unnamed_cfstring_.378@PAGEOFF
	str	x8, [sp, #264]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [sp, #136]                  ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1679:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1680:
; %bb.19:
	mov	x20, x0
	str	x0, [sp, #376]
Lloh1821:
	adrp	x8, l__unnamed_cfstring_.381@PAGE
Lloh1822:
	add	x8, x8, l__unnamed_cfstring_.381@PAGEOFF
	str	x8, [sp, #272]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [sp, #128]                  ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1681:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1682:
; %bb.20:
	mov	x21, x0
	str	x0, [sp, #384]
Lloh1823:
	adrp	x8, l__unnamed_cfstring_.384@PAGE
Lloh1824:
	add	x8, x8, l__unnamed_cfstring_.384@PAGEOFF
	str	x8, [sp, #280]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [sp, #120]                  ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1683:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1684:
; %bb.21:
	mov	x22, x0
	str	x0, [sp, #392]
Lloh1825:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1826:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1827:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1828:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp1685:
	add	x2, sp, #288
	add	x3, sp, #176
	mov	w4, #14                         ; =0xe
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1686:
; %bb.22:
Ltmp1703:
	mov	x26, x0
	mov	x0, x22
	bl	_objc_release
Ltmp1704:
; %bb.23:
Ltmp1705:
	mov	x0, x21
	bl	_objc_release
Ltmp1706:
; %bb.24:
Ltmp1707:
	mov	x0, x20
	bl	_objc_release
Ltmp1708:
; %bb.25:
Ltmp1709:
	mov	x0, x19
	bl	_objc_release
Ltmp1710:
; %bb.26:
Ltmp1711:
	mov	x0, x28
	bl	_objc_release
Ltmp1712:
; %bb.27:
Ltmp1713:
	mov	x0, x27
	bl	_objc_release
Ltmp1714:
; %bb.28:
Ltmp1715:
	mov	x0, x25
	bl	_objc_release
Ltmp1716:
; %bb.29:
Ltmp1717:
	mov	x0, x24
	bl	_objc_release
Ltmp1718:
; %bb.30:
Ltmp1719:
	mov	x0, x23
	bl	_objc_release
Ltmp1720:
; %bb.31:
Ltmp1721:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1722:
; %bb.32:
Ltmp1723:
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1724:
; %bb.33:
Ltmp1725:
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1726:
; %bb.34:
Ltmp1727:
	ldr	x0, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1728:
	b	LBB36_36
LBB36_35:
Lloh1829:
	adrp	x26, l__unnamed_nsdictionary_.493@PAGE
Lloh1830:
	add	x26, x26, l__unnamed_nsdictionary_.493@PAGEOFF
LBB36_36:
	ldur	x8, [x29, #-160]
Lloh1831:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1832:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1833:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB36_38
; %bb.37:
	mov	x0, x26
	add	sp, sp, #416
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
	tbz	x16, #62, Ltmp2237
	brk	#0xc471
Ltmp2237:
	b	_objc_autoreleaseReturnValue
LBB36_38:
	bl	___stack_chk_fail
LBB36_39:
Ltmp1650:
	mov	x19, x0
	cbnz	w1, LBB36_41
	b	LBB36_52
LBB36_40:
Ltmp1687:
	mov	x19, x0
LBB36_41:
	cmp	w1, #1
	b.ne	LBB36_52
; %bb.42:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1834:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1835:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1688:
	str	x19, [sp]
Lloh1836:
	adrp	x2, l__unnamed_cfstring_.508@PAGE
Lloh1837:
	add	x2, x2, l__unnamed_cfstring_.508@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1689:
; %bb.43:
Ltmp1690:
	mov	x21, x0
	bl	_tg_enter_failsafe
Ltmp1691:
; %bb.44:
Ltmp1692:
	mov	x0, x21
	bl	_objc_release
Ltmp1693:
; %bb.45:
Lloh1838:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh1839:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh1840:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1841:
	ldr	x10, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1842:
	adrp	x9, l__unnamed_cfstring_.60@PAGE
Lloh1843:
	add	x9, x9, l__unnamed_cfstring_.60@PAGEOFF
	str	x8, [sp, #144]
	stp	x9, x10, [sp, #152]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp1694:
	str	x19, [sp]
Lloh1844:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh1845:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1695:
; %bb.46:
	mov	x20, x0
	str	x0, [sp, #168]
Lloh1846:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1847:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1848:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1849:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp1696:
	add	x2, sp, #160
	add	x3, sp, #144
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1697:
; %bb.47:
Ltmp1699:
	mov	x26, x0
	mov	x0, x20
	bl	_objc_release
Ltmp1700:
; %bb.48:
Ltmp1701:
	mov	x0, x19
	bl	_objc_release
Ltmp1702:
; %bb.49:
	bl	_objc_end_catch
	b	LBB36_36
LBB36_50:
Ltmp1698:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB36_52
LBB36_51:
Ltmp1729:
	mov	x19, x0
LBB36_52:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1775, Lloh1776, Lloh1777
	.loh AdrpAdd	Lloh1778, Lloh1779
	.loh AdrpAdd	Lloh1785, Lloh1786
	.loh AdrpLdr	Lloh1783, Lloh1784
	.loh AdrpAdrp	Lloh1782, Lloh1783
	.loh AdrpAdd	Lloh1780, Lloh1781
	.loh AdrpAdd	Lloh1787, Lloh1788
	.loh AdrpLdr	Lloh1795, Lloh1796
	.loh AdrpAdd	Lloh1793, Lloh1794
	.loh AdrpLdrGot	Lloh1791, Lloh1792
	.loh AdrpAdd	Lloh1789, Lloh1790
	.loh AdrpLdr	Lloh1799, Lloh1800
	.loh AdrpAdd	Lloh1797, Lloh1798
	.loh AdrpAdd	Lloh1801, Lloh1802
	.loh AdrpLdr	Lloh1805, Lloh1806
	.loh AdrpAdd	Lloh1803, Lloh1804
	.loh AdrpAdd	Lloh1807, Lloh1808
	.loh AdrpAdd	Lloh1809, Lloh1810
	.loh AdrpAdd	Lloh1811, Lloh1812
	.loh AdrpAdd	Lloh1813, Lloh1814
	.loh AdrpAdd	Lloh1815, Lloh1816
	.loh AdrpAdd	Lloh1817, Lloh1818
	.loh AdrpAdd	Lloh1819, Lloh1820
	.loh AdrpAdd	Lloh1821, Lloh1822
	.loh AdrpAdd	Lloh1823, Lloh1824
	.loh AdrpLdr	Lloh1827, Lloh1828
	.loh AdrpAdrp	Lloh1825, Lloh1827
	.loh AdrpLdr	Lloh1825, Lloh1826
	.loh AdrpAdd	Lloh1829, Lloh1830
	.loh AdrpLdrGotLdr	Lloh1831, Lloh1832, Lloh1833
	.loh AdrpAdd	Lloh1836, Lloh1837
	.loh AdrpLdr	Lloh1834, Lloh1835
	.loh AdrpAdd	Lloh1844, Lloh1845
	.loh AdrpAdd	Lloh1842, Lloh1843
	.loh AdrpAdrp	Lloh1840, Lloh1842
	.loh AdrpLdrGot	Lloh1840, Lloh1841
	.loh AdrpAdd	Lloh1838, Lloh1839
	.loh AdrpLdr	Lloh1848, Lloh1849
	.loh AdrpAdrp	Lloh1846, Lloh1848
	.loh AdrpLdr	Lloh1846, Lloh1847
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
	.uleb128 Ltmp1644-Lfunc_begin25         ; >> Call Site 1 <<
	.uleb128 Ltmp1649-Ltmp1644              ;   Call between Ltmp1644 and Ltmp1649
	.uleb128 Ltmp1650-Lfunc_begin25         ;     jumps to Ltmp1650
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1651-Lfunc_begin25         ; >> Call Site 2 <<
	.uleb128 Ltmp1686-Ltmp1651              ;   Call between Ltmp1651 and Ltmp1686
	.uleb128 Ltmp1687-Lfunc_begin25         ;     jumps to Ltmp1687
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1703-Lfunc_begin25         ; >> Call Site 3 <<
	.uleb128 Ltmp1728-Ltmp1703              ;   Call between Ltmp1703 and Ltmp1728
	.uleb128 Ltmp1729-Lfunc_begin25         ;     jumps to Ltmp1729
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1728-Lfunc_begin25         ; >> Call Site 4 <<
	.uleb128 Ltmp1688-Ltmp1728              ;   Call between Ltmp1728 and Ltmp1688
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1688-Lfunc_begin25         ; >> Call Site 5 <<
	.uleb128 Ltmp1691-Ltmp1688              ;   Call between Ltmp1688 and Ltmp1691
	.uleb128 Ltmp1698-Lfunc_begin25         ;     jumps to Ltmp1698
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1692-Lfunc_begin25         ; >> Call Site 6 <<
	.uleb128 Ltmp1693-Ltmp1692              ;   Call between Ltmp1692 and Ltmp1693
	.uleb128 Ltmp1729-Lfunc_begin25         ;     jumps to Ltmp1729
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1694-Lfunc_begin25         ; >> Call Site 7 <<
	.uleb128 Ltmp1697-Ltmp1694              ;   Call between Ltmp1694 and Ltmp1697
	.uleb128 Ltmp1698-Lfunc_begin25         ;     jumps to Ltmp1698
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1699-Lfunc_begin25         ; >> Call Site 8 <<
	.uleb128 Ltmp1702-Ltmp1699              ;   Call between Ltmp1699 and Ltmp1702
	.uleb128 Ltmp1729-Lfunc_begin25         ;     jumps to Ltmp1729
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1702-Lfunc_begin25         ; >> Call Site 9 <<
	.uleb128 Lfunc_end25-Ltmp1702           ;   Call between Ltmp1702 and Lfunc_end25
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
Ltmp2238:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2238
Lttbase25:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_primitive_take_points ; -- Begin function touchguard_primitive_take_points
	.p2align	2
_touchguard_primitive_take_points:      ; @touchguard_primitive_take_points
Lfunc_begin26:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception26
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
Lloh1850:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1851:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1852:
	ldr	x8, [x8]
	stur	x8, [x29, #-104]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB37_4
; %bb.1:
Ltmp1730:
Lloh1853:
	adrp	x0, _gLock@PAGE
Lloh1854:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1731:
; %bb.2:
	adrp	x23, _gPointCount@PAGE
	ldr	w20, [x23, _gPointCount@PAGEOFF]
Lloh1855:
	adrp	x8, _gState@PAGE+2408
Lloh1856:
	add	x8, x8, _gState@PAGEOFF+2408
	ldp	d8, d9, [x8]
Lloh1857:
	adrp	x8, _gPoints@PAGE
Lloh1858:
	ldr	x19, [x8, _gPoints@PAGEOFF]
	cmp	w20, #1
	ccmp	x19, #0, #4, ge
	b.ne	LBB37_5
; %bb.3:
	mov	w20, #0                         ; =0x0
	mov	x21, #0                         ; =0x0
	b	LBB37_8
LBB37_4:
Lloh1859:
	adrp	x21, l__unnamed_nsdictionary_.512@PAGE
Lloh1860:
	add	x21, x21, l__unnamed_nsdictionary_.512@PAGEOFF
	b	LBB37_27
LBB37_5:
	lsl	x22, x20, #4
	mov	x0, x22
	bl	_malloc
	mov	x21, x0
	cbz	x0, LBB37_7
; %bb.6:
	mov	x0, x21
	mov	x1, x19
	mov	x2, x22
	bl	_memcpy
	b	LBB37_8
LBB37_7:
	mov	w20, #0                         ; =0x0
LBB37_8:
	str	wzr, [x23, _gPointCount@PAGEOFF]
Ltmp1732:
Lloh1861:
	adrp	x0, _gLock@PAGE
Lloh1862:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1733:
; %bb.9:
Lloh1863:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGE
Lloh1864:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGEOFF]
	lsl	w2, w20, #1
Lloh1865:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.514@PAGE
Lloh1866:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.514@PAGEOFF]
Ltmp1735:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1736:
; %bb.10:
	mov	x19, x0
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
	cbz	w20, LBB37_17
; %bb.11:
Lloh1867:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.243@PAGE
Lloh1868:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.243@PAGEOFF]
Lloh1869:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.340@PAGE
Lloh1870:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	mov	w26, w20
	add	x27, x21, #8
LBB37_12:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldur	d0, [x27, #-8]
Ltmp1737:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1738:
; %bb.13:                               ;   in Loop: Header=BB37_12 Depth=1
Ltmp1739:
	mov	x24, x0
	mov	x0, x19
	mov	x1, x23
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1740:
; %bb.14:                               ;   in Loop: Header=BB37_12 Depth=1
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	ldr	d0, [x27], #16
Ltmp1741:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1742:
; %bb.15:                               ;   in Loop: Header=BB37_12 Depth=1
Ltmp1743:
	mov	x24, x0
	mov	x0, x19
	mov	x1, x23
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1744:
; %bb.16:                               ;   in Loop: Header=BB37_12 Depth=1
	mov	x0, x24
	bl	_objc_release
	subs	x26, x26, #1
	b.ne	LBB37_12
	b	LBB37_18
LBB37_17:
	cbz	x21, LBB37_19
LBB37_18:
	mov	x0, x21
	bl	_free
LBB37_19:
Lloh1871:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh1872:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh1873:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh1874:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh1875:
	adrp	x10, l__unnamed_cfstring_.346@PAGE
Lloh1876:
	add	x10, x10, l__unnamed_cfstring_.346@PAGEOFF
	str	x9, [sp, #80]
	stp	x8, x10, [sp, #40]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1877:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh1878:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Ltmp1746:
	mov	x1, x21
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1747:
; %bb.20:
	mov	x20, x0
	fcvtzs	w2, d9
	str	x0, [sp, #88]
Lloh1879:
	adrp	x8, l__unnamed_cfstring_.100@PAGE
Lloh1880:
	add	x8, x8, l__unnamed_cfstring_.100@PAGEOFF
	str	x8, [sp, #56]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1748:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1749:
; %bb.21:
	mov	x22, x0
	str	x0, [sp, #96]
Lloh1881:
	adrp	x8, l__unnamed_cfstring_.499@PAGE
Lloh1882:
	add	x8, x8, l__unnamed_cfstring_.499@PAGEOFF
	str	x8, [sp, #64]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	fcvtzs	x2, d8
Lloh1883:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.114@PAGE
Lloh1884:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.114@PAGEOFF]
Ltmp1750:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1751:
; %bb.22:
	mov	x23, x0
Lloh1885:
	adrp	x8, l__unnamed_cfstring_.95@PAGE
Lloh1886:
	add	x8, x8, l__unnamed_cfstring_.95@PAGEOFF
	str	x8, [sp, #72]
	stp	x0, x19, [sp, #104]
Lloh1887:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1888:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1889:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1890:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp1752:
	add	x2, sp, #80
	add	x3, sp, #40
	mov	w4, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1753:
; %bb.23:
Ltmp1764:
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
Ltmp1765:
; %bb.24:
Ltmp1766:
	mov	x0, x22
	bl	_objc_release
Ltmp1767:
; %bb.25:
Ltmp1768:
	mov	x0, x20
	bl	_objc_release
Ltmp1769:
; %bb.26:
Ltmp1770:
	mov	x0, x19
	bl	_objc_release
Ltmp1771:
LBB37_27:
	ldur	x8, [x29, #-104]
Lloh1891:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1892:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1893:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB37_29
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
	tbz	x16, #62, Ltmp2239
	brk	#0xc471
Ltmp2239:
	b	_objc_autoreleaseReturnValue
LBB37_29:
	bl	___stack_chk_fail
LBB37_30:
Ltmp1734:
	b	LBB37_33
LBB37_31:
Ltmp1754:
	b	LBB37_33
LBB37_32:
Ltmp1745:
LBB37_33:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB37_41
; %bb.34:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1894:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh1895:
	add	x11, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh1896:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1897:
	ldr	x10, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1898:
	adrp	x9, l__unnamed_cfstring_.60@PAGE
Lloh1899:
	add	x9, x9, l__unnamed_cfstring_.60@PAGEOFF
	stp	x9, x10, [sp, #16]
Lloh1900:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1901:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1902:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1903:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1755:
	stp	x19, x11, [sp]
Lloh1904:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh1905:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1756:
; %bb.35:
	mov	x20, x0
	str	x0, [sp, #32]
Lloh1906:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGE
Lloh1907:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.115@PAGEOFF]
Lloh1908:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh1909:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp1757:
	add	x2, sp, #24
	add	x3, sp, #8
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1758:
; %bb.36:
Ltmp1760:
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
Ltmp1761:
; %bb.37:
Ltmp1762:
	mov	x0, x19
	bl	_objc_release
Ltmp1763:
; %bb.38:
	bl	_objc_end_catch
	b	LBB37_27
LBB37_39:
Ltmp1759:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB37_41
LBB37_40:
Ltmp1772:
	mov	x19, x0
LBB37_41:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1850, Lloh1851, Lloh1852
	.loh AdrpAdd	Lloh1853, Lloh1854
	.loh AdrpLdr	Lloh1857, Lloh1858
	.loh AdrpAdd	Lloh1855, Lloh1856
	.loh AdrpAdd	Lloh1859, Lloh1860
	.loh AdrpAdd	Lloh1861, Lloh1862
	.loh AdrpLdr	Lloh1865, Lloh1866
	.loh AdrpAdrp	Lloh1863, Lloh1865
	.loh AdrpLdr	Lloh1863, Lloh1864
	.loh AdrpLdr	Lloh1869, Lloh1870
	.loh AdrpAdrp	Lloh1867, Lloh1869
	.loh AdrpLdr	Lloh1867, Lloh1868
	.loh AdrpLdr	Lloh1877, Lloh1878
	.loh AdrpAdd	Lloh1875, Lloh1876
	.loh AdrpLdrGot	Lloh1873, Lloh1874
	.loh AdrpAdd	Lloh1871, Lloh1872
	.loh AdrpAdd	Lloh1879, Lloh1880
	.loh AdrpLdr	Lloh1883, Lloh1884
	.loh AdrpAdd	Lloh1881, Lloh1882
	.loh AdrpLdr	Lloh1889, Lloh1890
	.loh AdrpAdrp	Lloh1887, Lloh1889
	.loh AdrpLdr	Lloh1887, Lloh1888
	.loh AdrpAdd	Lloh1885, Lloh1886
	.loh AdrpLdrGotLdr	Lloh1891, Lloh1892, Lloh1893
	.loh AdrpAdd	Lloh1904, Lloh1905
	.loh AdrpLdr	Lloh1902, Lloh1903
	.loh AdrpAdrp	Lloh1900, Lloh1902
	.loh AdrpLdr	Lloh1900, Lloh1901
	.loh AdrpAdd	Lloh1898, Lloh1899
	.loh AdrpAdrp	Lloh1896, Lloh1898
	.loh AdrpLdrGot	Lloh1896, Lloh1897
	.loh AdrpAdrp	Lloh1894, Lloh1900
	.loh AdrpAdd	Lloh1894, Lloh1895
	.loh AdrpLdr	Lloh1908, Lloh1909
	.loh AdrpAdrp	Lloh1906, Lloh1908
	.loh AdrpLdr	Lloh1906, Lloh1907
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
	.uleb128 Ltmp1730-Lfunc_begin26         ; >> Call Site 1 <<
	.uleb128 Ltmp1731-Ltmp1730              ;   Call between Ltmp1730 and Ltmp1731
	.uleb128 Ltmp1734-Lfunc_begin26         ;     jumps to Ltmp1734
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1731-Lfunc_begin26         ; >> Call Site 2 <<
	.uleb128 Ltmp1732-Ltmp1731              ;   Call between Ltmp1731 and Ltmp1732
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1732-Lfunc_begin26         ; >> Call Site 3 <<
	.uleb128 Ltmp1733-Ltmp1732              ;   Call between Ltmp1732 and Ltmp1733
	.uleb128 Ltmp1734-Lfunc_begin26         ;     jumps to Ltmp1734
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1735-Lfunc_begin26         ; >> Call Site 4 <<
	.uleb128 Ltmp1736-Ltmp1735              ;   Call between Ltmp1735 and Ltmp1736
	.uleb128 Ltmp1754-Lfunc_begin26         ;     jumps to Ltmp1754
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1737-Lfunc_begin26         ; >> Call Site 5 <<
	.uleb128 Ltmp1740-Ltmp1737              ;   Call between Ltmp1737 and Ltmp1740
	.uleb128 Ltmp1745-Lfunc_begin26         ;     jumps to Ltmp1745
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1740-Lfunc_begin26         ; >> Call Site 6 <<
	.uleb128 Ltmp1741-Ltmp1740              ;   Call between Ltmp1740 and Ltmp1741
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1741-Lfunc_begin26         ; >> Call Site 7 <<
	.uleb128 Ltmp1744-Ltmp1741              ;   Call between Ltmp1741 and Ltmp1744
	.uleb128 Ltmp1745-Lfunc_begin26         ;     jumps to Ltmp1745
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1744-Lfunc_begin26         ; >> Call Site 8 <<
	.uleb128 Ltmp1746-Ltmp1744              ;   Call between Ltmp1744 and Ltmp1746
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1746-Lfunc_begin26         ; >> Call Site 9 <<
	.uleb128 Ltmp1753-Ltmp1746              ;   Call between Ltmp1746 and Ltmp1753
	.uleb128 Ltmp1754-Lfunc_begin26         ;     jumps to Ltmp1754
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1764-Lfunc_begin26         ; >> Call Site 10 <<
	.uleb128 Ltmp1771-Ltmp1764              ;   Call between Ltmp1764 and Ltmp1771
	.uleb128 Ltmp1772-Lfunc_begin26         ;     jumps to Ltmp1772
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1771-Lfunc_begin26         ; >> Call Site 11 <<
	.uleb128 Ltmp1755-Ltmp1771              ;   Call between Ltmp1771 and Ltmp1755
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1755-Lfunc_begin26         ; >> Call Site 12 <<
	.uleb128 Ltmp1758-Ltmp1755              ;   Call between Ltmp1755 and Ltmp1758
	.uleb128 Ltmp1759-Lfunc_begin26         ;     jumps to Ltmp1759
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1760-Lfunc_begin26         ; >> Call Site 13 <<
	.uleb128 Ltmp1763-Ltmp1760              ;   Call between Ltmp1760 and Ltmp1763
	.uleb128 Ltmp1772-Lfunc_begin26         ;     jumps to Ltmp1772
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1763-Lfunc_begin26         ; >> Call Site 14 <<
	.uleb128 Lfunc_end26-Ltmp1763           ;   Call between Ltmp1763 and Lfunc_end26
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
Ltmp2240:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2240
Lttbase26:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_primitive_release   ; -- Begin function touchguard_primitive_release
	.p2align	2
_touchguard_primitive_release:          ; @touchguard_primitive_release
Lfunc_begin27:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception27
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
	b.ne	LBB38_18
; %bb.1:
Ltmp1773:
Lloh1910:
	adrp	x0, _gLock@PAGE
Lloh1911:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1774:
; %bb.2:
	adrp	x21, _gScriptOwned@PAGE
	ldrb	w8, [x21, _gScriptOwned@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB38_8
; %bb.3:
	cbz	x19, LBB38_9
; %bb.4:
	adrp	x20, _gScriptOwner@PAGE
	ldr	x0, [x20, _gScriptOwner@PAGEOFF]
Lloh1912:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.516@PAGE
Lloh1913:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.516@PAGEOFF]
Ltmp1775:
	bl	_objc_msgSend
Ltmp1776:
; %bb.5:
	cbz	x0, LBB38_9
; %bb.6:
	ldr	x0, [x20, _gScriptOwner@PAGEOFF]
Lloh1914:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.518@PAGE
Lloh1915:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.518@PAGEOFF]
Ltmp1777:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1778:
; %bb.7:
	mov	x20, x0
	b	LBB38_10
LBB38_8:
	mov	w20, #0                         ; =0x0
	b	LBB38_10
LBB38_9:
	mov	w20, #1                         ; =0x1
LBB38_10:
Ltmp1779:
Lloh1916:
	adrp	x0, _gLock@PAGE
Lloh1917:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1780:
; %bb.11:
	tbz	w20, #0, LBB38_18
; %bb.12:
Ltmp1781:
Lloh1918:
	adrp	x0, _gLock@PAGE
Lloh1919:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1782:
; %bb.13:
	strb	wzr, [x21, _gScriptOwned@PAGEOFF]
	adrp	x8, _gScriptOwner@PAGE
	ldr	x0, [x8, _gScriptOwner@PAGEOFF]
	str	xzr, [x8, _gScriptOwner@PAGEOFF]
	bl	_objc_release
Lloh1920:
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Lloh1921:
	adrp	x8, _gState@PAGE+2380
Lloh1922:
	add	x8, x8, _gState@PAGEOFF+2380
	strb	wzr, [x8]
	ldr	w9, [x8, #4]
	add	w9, w9, #1
	str	w9, [x8, #4]
Ltmp1783:
Lloh1923:
	adrp	x0, _gLock@PAGE
Lloh1924:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1784:
; %bb.14:
Lloh1925:
	adrp	x8, _gSendEventActive@PAGE
Lloh1926:
	add	x8, x8, _gSendEventActive@PAGEOFF
	ldar	w8, [x8]
	cbz	w8, LBB38_16
; %bb.15:
Ltmp1785:
	mov	w0, #0                          ; =0x0
	bl	_tg_send_event_set_active
Ltmp1786:
LBB38_16:
Lloh1927:
	adrp	x8, l__unnamed_cfstring_.524@PAGE
Lloh1928:
	add	x8, x8, l__unnamed_cfstring_.524@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
Ltmp1787:
	str	x8, [sp]
Lloh1929:
	adrp	x0, l__unnamed_cfstring_.521@PAGE
Lloh1930:
	add	x0, x0, l__unnamed_cfstring_.521@PAGEOFF
	bl	_rl_log
Ltmp1788:
; %bb.17:
Ltmp1789:
	mov	w0, #1                          ; =0x1
	bl	_tg_apply_state
Ltmp1790:
LBB38_18:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2241
	brk	#0xc471
Ltmp2241:
	b	_objc_release
LBB38_19:
Ltmp1791:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB38_24
; %bb.20:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh1931:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1932:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1933:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1934:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1792:
	str	x20, [sp]
Lloh1935:
	adrp	x2, l__unnamed_cfstring_.527@PAGE
Lloh1936:
	add	x2, x2, l__unnamed_cfstring_.527@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1793:
; %bb.21:
Ltmp1794:
	mov	x21, x0
	bl	_tg_enter_failsafe
Ltmp1795:
; %bb.22:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB38_18
LBB38_23:
Ltmp1796:
	mov	x20, x0
	bl	_objc_end_catch
LBB38_24:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1910, Lloh1911
	.loh AdrpLdr	Lloh1912, Lloh1913
	.loh AdrpLdr	Lloh1914, Lloh1915
	.loh AdrpAdd	Lloh1916, Lloh1917
	.loh AdrpAdd	Lloh1918, Lloh1919
	.loh AdrpAdd	Lloh1923, Lloh1924
	.loh AdrpAdd	Lloh1921, Lloh1922
	.loh AdrpAdrp	Lloh1920, Lloh1921
	.loh AdrpAdd	Lloh1925, Lloh1926
	.loh AdrpAdd	Lloh1929, Lloh1930
	.loh AdrpAdd	Lloh1927, Lloh1928
	.loh AdrpAdd	Lloh1935, Lloh1936
	.loh AdrpLdr	Lloh1933, Lloh1934
	.loh AdrpAdrp	Lloh1931, Lloh1933
	.loh AdrpLdr	Lloh1931, Lloh1932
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
	.uleb128 Ltmp1773-Lfunc_begin27         ;   Call between Lfunc_begin27 and Ltmp1773
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1773-Lfunc_begin27         ; >> Call Site 2 <<
	.uleb128 Ltmp1782-Ltmp1773              ;   Call between Ltmp1773 and Ltmp1782
	.uleb128 Ltmp1791-Lfunc_begin27         ;     jumps to Ltmp1791
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1782-Lfunc_begin27         ; >> Call Site 3 <<
	.uleb128 Ltmp1783-Ltmp1782              ;   Call between Ltmp1782 and Ltmp1783
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1783-Lfunc_begin27         ; >> Call Site 4 <<
	.uleb128 Ltmp1790-Ltmp1783              ;   Call between Ltmp1783 and Ltmp1790
	.uleb128 Ltmp1791-Lfunc_begin27         ;     jumps to Ltmp1791
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1790-Lfunc_begin27         ; >> Call Site 5 <<
	.uleb128 Ltmp1792-Ltmp1790              ;   Call between Ltmp1790 and Ltmp1792
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1792-Lfunc_begin27         ; >> Call Site 6 <<
	.uleb128 Ltmp1795-Ltmp1792              ;   Call between Ltmp1792 and Ltmp1795
	.uleb128 Ltmp1796-Lfunc_begin27         ;     jumps to Ltmp1796
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1795-Lfunc_begin27         ; >> Call Site 7 <<
	.uleb128 Lfunc_end27-Ltmp1795           ;   Call between Ltmp1795 and Lfunc_end27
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
Ltmp2242:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2242
Lttbase27:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function touchguard_ctor
_touchguard_ctor:                       ; @touchguard_ctor
Lfunc_begin28:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception28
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
Lloh1937:
	adrp	x8, _gInstalled@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gInstalled@PAGEOFF]
Lloh1938:
	adrp	x8, _gTimerStarted@PAGE
	strb	wzr, [x8, _gTimerStarted@PAGEOFF]
	adrp	x19, _gTimer@PAGE
	ldr	x0, [x19, _gTimer@PAGEOFF]
	cbz	x0, LBB39_2
; %bb.1:
	bl	_dispatch_source_cancel
	ldr	x0, [x19, _gTimer@PAGEOFF]
	str	xzr, [x19, _gTimer@PAGEOFF]
	bl	_objc_release
LBB39_2:
Lloh1939:
	adrp	x8, _gSendEventActive@PAGE
Lloh1940:
	add	x8, x8, _gSendEventActive@PAGEOFF
	stlr	wzr, [x8]
Lloh1941:
	adrp	x8, _gSendEventInstalled@PAGE
	strb	wzr, [x8, _gSendEventInstalled@PAGEOFF]
Lloh1942:
	adrp	x8, _gSendEventConfirmed@PAGE
	strb	wzr, [x8, _gSendEventConfirmed@PAGEOFF]
Lloh1943:
	adrp	x8, _gSendEventAppClass@PAGE
	str	xzr, [x8, _gSendEventAppClass@PAGEOFF]
Lloh1944:
	adrp	x8, _gSendEventSelRemote@PAGE
	str	xzr, [x8, _gSendEventSelRemote@PAGEOFF]
Lloh1945:
	adrp	x8, _gSendEventOrigIMP@PAGE
	str	xzr, [x8, _gSendEventOrigIMP@PAGEOFF]
Lloh1946:
	adrp	x8, _gSendEventHookIMP@PAGE
	str	xzr, [x8, _gSendEventHookIMP@PAGEOFF]
Lloh1947:
	adrp	x8, _gSendEventOrigFn@PAGE
	str	xzr, [x8, _gSendEventOrigFn@PAGEOFF]
Lloh1948:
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
Lloh1949:
	adrp	x8, _gRingBroken@PAGE
	strb	wzr, [x8, _gRingBroken@PAGEOFF]
Lloh1950:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh1951:
	adrp	x8, _gWindowShown@PAGE
Lloh1952:
	adrp	x9, _CGRectZero@GOTPAGE
Lloh1953:
	ldr	x9, [x9, _CGRectZero@GOTPAGEOFF]
Lloh1954:
	adrp	x10, _gBounds@PAGE
Lloh1955:
	add	x10, x10, _gBounds@PAGEOFF
	strb	wzr, [x8, _gWindowShown@PAGEOFF]
	ldp	q0, q1, [x9]
	stp	q0, q1, [x10]
Lloh1956:
	adrp	x8, _gOrientNotifStarted@PAGE
	strb	wzr, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh1957:
	adrp	x8, _gHaveRotation@PAGE
	strb	wzr, [x8, _gHaveRotation@PAGEOFF]
Lloh1958:
	adrp	x8, _gLastOrientPoll@PAGE
	str	xzr, [x8, _gLastOrientPoll@PAGEOFF]
Lloh1959:
	adrp	x8, _gDetectedRotation@PAGE
	str	wzr, [x8, _gDetectedRotation@PAGEOFF]
Lloh1960:
	adrp	x8, _gRotationSource@PAGE
	ldr	x0, [x8, _gRotationSource@PAGEOFF]
Lloh1961:
	adrp	x9, l__unnamed_cfstring_.9@PAGE
Lloh1962:
	add	x9, x9, l__unnamed_cfstring_.9@PAGEOFF
	str	x9, [x8, _gRotationSource@PAGEOFF]
	bl	_objc_release
Lloh1963:
	adrp	x8, _gLastLandscapeRotation@PAGE
	mov	w9, #90                         ; =0x5a
	str	w9, [x8, _gLastLandscapeRotation@PAGEOFF]
Lloh1964:
	adrp	x8, _gDetectRawFBS@PAGE
	str	wzr, [x8, _gDetectRawFBS@PAGEOFF]
Lloh1965:
	adrp	x8, _gDetectRawActive@PAGE
	str	wzr, [x8, _gDetectRawActive@PAGEOFF]
Lloh1966:
	adrp	x8, _gDetectRawScene@PAGE
	str	wzr, [x8, _gDetectRawScene@PAGEOFF]
Lloh1967:
	adrp	x8, _gDetectRawUI@PAGE
	str	wzr, [x8, _gDetectRawUI@PAGEOFF]
Lloh1968:
	adrp	x8, _gDetectRawDevice@PAGE
	str	wzr, [x8, _gDetectRawDevice@PAGEOFF]
Lloh1969:
	adrp	x8, _gGeomStampValid@PAGE
	strb	wzr, [x8, _gGeomStampValid@PAGEOFF]
Lloh1970:
	adrp	x8, _gGeomStampMode@PAGE
	mov	w9, #-1                         ; =0xffffffff
	str	w9, [x8, _gGeomStampMode@PAGEOFF]
Lloh1971:
	adrp	x8, _gGeomStampRot@PAGE
	str	w9, [x8, _gGeomStampRot@PAGEOFF]
Lloh1972:
	adrp	x8, _gWindowSBpid@PAGE
	str	xzr, [x8, _gWindowSBpid@PAGEOFF]
Lloh1973:
	adrp	x8, _gAppliedSBpid@PAGE
	str	xzr, [x8, _gAppliedSBpid@PAGEOFF]
Lloh1974:
	adrp	x8, _gPrefEnabledValid@PAGE
	strb	wzr, [x8, _gPrefEnabledValid@PAGEOFF]
Lloh1975:
	adrp	x8, _gLastPrefEnabled@PAGE
	strb	wzr, [x8, _gLastPrefEnabled@PAGEOFF]
Lloh1976:
	adrp	x8, _gScriptOwned@PAGE
	strb	wzr, [x8, _gScriptOwned@PAGEOFF]
Lloh1977:
	adrp	x8, _gScriptOwner@PAGE
	ldr	x0, [x8, _gScriptOwner@PAGEOFF]
	str	xzr, [x8, _gScriptOwner@PAGEOFF]
	bl	_objc_release
Lloh1978:
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Lloh1979:
	adrp	x8, __MergedGlobals@PAGE
Lloh1980:
	add	x8, x8, __MergedGlobals@PAGEOFF
	add	x9, x8, #4
	stlr	wzr, [x9]
	stlr	wzr, [x8]
Ltmp1797:
Lloh1981:
	adrp	x0, _gLock@PAGE
Lloh1982:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1798:
; %bb.3:
Lloh1983:
	adrp	x8, _gState@PAGE+2376
Lloh1984:
	add	x8, x8, _gState@PAGEOFF+2376
	str	wzr, [x8]
	strb	wzr, [x8, #4]
	ldr	w9, [x8, #8]
	add	w9, w9, #1
	str	w9, [x8, #8]
	stp	xzr, xzr, [x8, #32]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x8, #96]
	stp	q0, q0, [x8, #128]
	stp	q0, q0, [x8, #160]
	stur	q0, [x8, #188]
	adrp	x8, _gPointCount@PAGE
	str	wzr, [x8, _gPointCount@PAGEOFF]
Ltmp1799:
Lloh1985:
	adrp	x0, _gLock@PAGE
Lloh1986:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1800:
; %bb.4:
Lloh1987:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh1988:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh1989:
	ldr	d0, [x8]
	fmov	d1, #12.00000000
	fadd	d0, d0, d1
Lloh1990:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1991:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1992:
	ldr	w8, [x8]
Ltmp1801:
	str	x8, [sp, #8]
	str	d0, [sp]
Lloh1993:
	adrp	x0, l__unnamed_cfstring_.530@PAGE
Lloh1994:
	add	x0, x0, l__unnamed_cfstring_.530@PAGEOFF
	bl	_rl_log
Ltmp1802:
; %bb.5:
Ltmp1803:
Lloh1995:
	adrp	x0, l_.str.531@PAGE
Lloh1996:
	add	x0, x0, l_.str.531@PAGEOFF
Lloh1997:
	adrp	x1, ___block_literal_global@PAGE
Lloh1998:
	add	x1, x1, ___block_literal_global@PAGEOFF
	bl	_rl_pref_changed
Ltmp1804:
; %bb.6:
Ltmp1805:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1806:
; %bb.7:
Ltmp1807:
	mov	x19, x0
Lloh1999:
	adrp	x0, ___block_literal_global.533@PAGE
Lloh2000:
	add	x0, x0, ___block_literal_global.533@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1808:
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
	tbz	x16, #62, Ltmp2243
	brk	#0xc471
Ltmp2243:
	b	_objc_release
LBB39_9:
Ltmp1809:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB39_14
; %bb.10:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2001:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2002:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2003:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh2004:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1810:
	str	x19, [sp]
Lloh2005:
	adrp	x2, l__unnamed_cfstring_.545@PAGE
Lloh2006:
	add	x2, x2, l__unnamed_cfstring_.545@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1811:
; %bb.11:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp1812:
	str	x19, [sp]
Lloh2007:
	adrp	x0, l__unnamed_cfstring_.548@PAGE
Lloh2008:
	add	x0, x0, l__unnamed_cfstring_.548@PAGEOFF
	bl	_rl_log
Ltmp1813:
; %bb.12:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2244
	brk	#0xc471
Ltmp2244:
	b	_objc_end_catch
LBB39_13:
Ltmp1814:
	mov	x19, x0
	bl	_objc_end_catch
LBB39_14:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdrp	Lloh1937, Lloh1938
	.loh AdrpAdd	Lloh1981, Lloh1982
	.loh AdrpAdd	Lloh1979, Lloh1980
	.loh AdrpAdrp	Lloh1978, Lloh1979
	.loh AdrpAdrp	Lloh1976, Lloh1977
	.loh AdrpAdrp	Lloh1975, Lloh1976
	.loh AdrpAdrp	Lloh1974, Lloh1975
	.loh AdrpAdrp	Lloh1973, Lloh1974
	.loh AdrpAdrp	Lloh1972, Lloh1973
	.loh AdrpAdrp	Lloh1971, Lloh1972
	.loh AdrpAdrp	Lloh1970, Lloh1971
	.loh AdrpAdrp	Lloh1969, Lloh1970
	.loh AdrpAdrp	Lloh1968, Lloh1969
	.loh AdrpAdrp	Lloh1967, Lloh1968
	.loh AdrpAdrp	Lloh1966, Lloh1967
	.loh AdrpAdrp	Lloh1965, Lloh1966
	.loh AdrpAdrp	Lloh1964, Lloh1965
	.loh AdrpAdrp	Lloh1963, Lloh1964
	.loh AdrpAdd	Lloh1961, Lloh1962
	.loh AdrpAdrp	Lloh1959, Lloh1960
	.loh AdrpAdrp	Lloh1958, Lloh1959
	.loh AdrpAdrp	Lloh1957, Lloh1958
	.loh AdrpAdrp	Lloh1956, Lloh1957
	.loh AdrpAdd	Lloh1954, Lloh1955
	.loh AdrpLdrGot	Lloh1952, Lloh1953
	.loh AdrpAdrp	Lloh1951, Lloh1956
	.loh AdrpAdrp	Lloh1950, Lloh1951
	.loh AdrpAdrp	Lloh1949, Lloh1950
	.loh AdrpAdrp	Lloh1947, Lloh1948
	.loh AdrpAdrp	Lloh1946, Lloh1947
	.loh AdrpAdrp	Lloh1945, Lloh1946
	.loh AdrpAdrp	Lloh1944, Lloh1945
	.loh AdrpAdrp	Lloh1943, Lloh1944
	.loh AdrpAdrp	Lloh1942, Lloh1943
	.loh AdrpAdrp	Lloh1941, Lloh1942
	.loh AdrpAdd	Lloh1939, Lloh1940
	.loh AdrpAdd	Lloh1985, Lloh1986
	.loh AdrpAdd	Lloh1983, Lloh1984
	.loh AdrpAdd	Lloh1993, Lloh1994
	.loh AdrpLdrGotLdr	Lloh1990, Lloh1991, Lloh1992
	.loh AdrpLdrGotLdr	Lloh1987, Lloh1988, Lloh1989
	.loh AdrpAdd	Lloh1997, Lloh1998
	.loh AdrpAdd	Lloh1995, Lloh1996
	.loh AdrpAdd	Lloh1999, Lloh2000
	.loh AdrpAdd	Lloh2005, Lloh2006
	.loh AdrpLdr	Lloh2003, Lloh2004
	.loh AdrpAdrp	Lloh2001, Lloh2003
	.loh AdrpLdr	Lloh2001, Lloh2002
	.loh AdrpAdd	Lloh2007, Lloh2008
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
	.uleb128 Lfunc_begin28-Lfunc_begin28    ; >> Call Site 1 <<
	.uleb128 Ltmp1797-Lfunc_begin28         ;   Call between Lfunc_begin28 and Ltmp1797
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1797-Lfunc_begin28         ; >> Call Site 2 <<
	.uleb128 Ltmp1808-Ltmp1797              ;   Call between Ltmp1797 and Ltmp1808
	.uleb128 Ltmp1809-Lfunc_begin28         ;     jumps to Ltmp1809
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1808-Lfunc_begin28         ; >> Call Site 3 <<
	.uleb128 Ltmp1810-Ltmp1808              ;   Call between Ltmp1808 and Ltmp1810
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1810-Lfunc_begin28         ; >> Call Site 4 <<
	.uleb128 Ltmp1811-Ltmp1810              ;   Call between Ltmp1810 and Ltmp1811
	.uleb128 Ltmp1814-Lfunc_begin28         ;     jumps to Ltmp1814
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1811-Lfunc_begin28         ; >> Call Site 5 <<
	.uleb128 Ltmp1812-Ltmp1811              ;   Call between Ltmp1811 and Ltmp1812
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1812-Lfunc_begin28         ; >> Call Site 6 <<
	.uleb128 Ltmp1813-Ltmp1812              ;   Call between Ltmp1812 and Ltmp1813
	.uleb128 Ltmp1814-Lfunc_begin28         ;     jumps to Ltmp1814
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1813-Lfunc_begin28         ; >> Call Site 7 <<
	.uleb128 Lfunc_end28-Ltmp1813           ;   Call between Ltmp1813 and Lfunc_end28
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end28:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2245:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2245
Lttbase28:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __touchguard_ctor_block_invoke
___touchguard_ctor_block_invoke:        ; @__touchguard_ctor_block_invoke
Lfunc_begin29:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception29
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
	b.ne	LBB40_10
; %bb.1:
Ltmp1815:
Lloh2009:
	adrp	x0, l__unnamed_cfstring_.177@PAGE
Lloh2010:
	add	x0, x0, l__unnamed_cfstring_.177@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_tg_pref_bool
Ltmp1816:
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
Ltmp1818:
Lloh2011:
	adrp	x0, _gLock@PAGE
Lloh2012:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1819:
; %bb.3:
	adrp	x20, _gState@PAGE+2579
	ldrb	w22, [x20, _gState@PAGEOFF+2579]
Ltmp1820:
Lloh2013:
	adrp	x0, _gLock@PAGE
Lloh2014:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1821:
; %bb.4:
	cbz	w22, LBB40_9
; %bb.5:
	and	w8, w19, w21
	tbnz	w8, #0, LBB40_9
; %bb.6:
Lloh2015:
	adrp	x8, __MergedGlobals@PAGE
Lloh2016:
	add	x8, x8, __MergedGlobals@PAGEOFF
	add	x9, x8, #4
	stlr	wzr, [x9]
	stlr	wzr, [x8]
Ltmp1822:
Lloh2017:
	adrp	x0, _gLock@PAGE
Lloh2018:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1823:
; %bb.7:
	strb	wzr, [x20, _gState@PAGEOFF+2579]
Ltmp1824:
Lloh2019:
	adrp	x0, _gLock@PAGE
Lloh2020:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1825:
; %bb.8:
Ltmp1826:
Lloh2021:
	adrp	x0, l__unnamed_cfstring_.811@PAGE
Lloh2022:
	add	x0, x0, l__unnamed_cfstring_.811@PAGEOFF
	bl	_rl_log
Ltmp1827:
LBB40_9:
Ltmp1828:
	mov	w0, #1                          ; =0x1
	bl	_tg_apply_state
Ltmp1829:
LBB40_10:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
LBB40_11:
Ltmp1817:
	b	LBB40_13
LBB40_12:
Ltmp1830:
LBB40_13:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB40_18
; %bb.14:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2023:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2024:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2025:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh2026:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1831:
	str	x19, [sp]
Lloh2027:
	adrp	x2, l__unnamed_cfstring_.814@PAGE
Lloh2028:
	add	x2, x2, l__unnamed_cfstring_.814@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1832:
; %bb.15:
Ltmp1833:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp1834:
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
	tbz	x16, #62, Ltmp2246
	brk	#0xc471
Ltmp2246:
	b	_objc_end_catch
LBB40_17:
Ltmp1835:
	mov	x19, x0
	bl	_objc_end_catch
LBB40_18:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2009, Lloh2010
	.loh AdrpAdd	Lloh2011, Lloh2012
	.loh AdrpAdd	Lloh2013, Lloh2014
	.loh AdrpAdd	Lloh2017, Lloh2018
	.loh AdrpAdd	Lloh2015, Lloh2016
	.loh AdrpAdd	Lloh2019, Lloh2020
	.loh AdrpAdd	Lloh2021, Lloh2022
	.loh AdrpAdd	Lloh2027, Lloh2028
	.loh AdrpLdr	Lloh2025, Lloh2026
	.loh AdrpAdrp	Lloh2023, Lloh2025
	.loh AdrpLdr	Lloh2023, Lloh2024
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
	.uleb128 Ltmp1815-Lfunc_begin29         ; >> Call Site 1 <<
	.uleb128 Ltmp1816-Ltmp1815              ;   Call between Ltmp1815 and Ltmp1816
	.uleb128 Ltmp1817-Lfunc_begin29         ;     jumps to Ltmp1817
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1818-Lfunc_begin29         ; >> Call Site 2 <<
	.uleb128 Ltmp1829-Ltmp1818              ;   Call between Ltmp1818 and Ltmp1829
	.uleb128 Ltmp1830-Lfunc_begin29         ;     jumps to Ltmp1830
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1829-Lfunc_begin29         ; >> Call Site 3 <<
	.uleb128 Ltmp1831-Ltmp1829              ;   Call between Ltmp1829 and Ltmp1831
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1831-Lfunc_begin29         ; >> Call Site 4 <<
	.uleb128 Ltmp1834-Ltmp1831              ;   Call between Ltmp1831 and Ltmp1834
	.uleb128 Ltmp1835-Lfunc_begin29         ;     jumps to Ltmp1835
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1834-Lfunc_begin29         ; >> Call Site 5 <<
	.uleb128 Lfunc_end29-Ltmp1834           ;   Call between Ltmp1834 and Lfunc_end29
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
Ltmp2247:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2247
Lttbase29:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __touchguard_ctor_block_invoke_2
___touchguard_ctor_block_invoke_2:      ; @__touchguard_ctor_block_invoke_2
Lfunc_begin30:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception30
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
	b.ne	LBB41_7
; %bb.1:
Ltmp1836:
	bl	_tg_start_timer
Ltmp1837:
; %bb.2:
Ltmp1838:
	bl	_tg_drop_stale_window_if_needed
Ltmp1839:
; %bb.3:
Ltmp1840:
	mov	w0, #1                          ; =0x1
	bl	_tg_apply_state
Ltmp1841:
; %bb.4:
Ltmp1843:
Lloh2029:
	adrp	x0, _gLock@PAGE
Lloh2030:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1844:
; %bb.5:
Lloh2031:
	adrp	x8, _gState@PAGE
Lloh2032:
	add	x8, x8, _gState@PAGEOFF
	ldr	w19, [x8, #2376]
	ldr	w20, [x8, #1576]
	ldrb	w21, [x8]
	ldrb	w23, [x8, #2579]
	ldrb	w22, [x8, #2380]
Ltmp1845:
Lloh2033:
	adrp	x0, _gLock@PAGE
Lloh2034:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1846:
; %bb.6:
	adrp	x8, _gWindowShown@PAGE
	ldrb	w8, [x8, _gWindowShown@PAGEOFF]
Ltmp1847:
	stp	x23, x8, [sp, #32]
	stp	x21, x22, [sp, #16]
	stp	x19, x20, [sp]
Lloh2035:
	adrp	x0, l__unnamed_cfstring_.536@PAGE
Lloh2036:
	add	x0, x0, l__unnamed_cfstring_.536@PAGEOFF
	bl	_rl_log
Ltmp1848:
LBB41_7:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
LBB41_8:
Ltmp1849:
	b	LBB41_10
LBB41_9:
Ltmp1842:
LBB41_10:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB41_15
; %bb.11:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2037:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2038:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2039:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh2040:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1850:
	str	x19, [sp]
Lloh2041:
	adrp	x2, l__unnamed_cfstring_.539@PAGE
Lloh2042:
	add	x2, x2, l__unnamed_cfstring_.539@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1851:
; %bb.12:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp1852:
	str	x19, [sp]
Lloh2043:
	adrp	x0, l__unnamed_cfstring_.542@PAGE
Lloh2044:
	add	x0, x0, l__unnamed_cfstring_.542@PAGEOFF
	bl	_rl_log
Ltmp1853:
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
	tbz	x16, #62, Ltmp2248
	brk	#0xc471
Ltmp2248:
	b	_objc_end_catch
LBB41_14:
Ltmp1854:
	mov	x19, x0
	bl	_objc_end_catch
LBB41_15:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2029, Lloh2030
	.loh AdrpAdd	Lloh2033, Lloh2034
	.loh AdrpAdd	Lloh2031, Lloh2032
	.loh AdrpAdd	Lloh2035, Lloh2036
	.loh AdrpAdd	Lloh2041, Lloh2042
	.loh AdrpLdr	Lloh2039, Lloh2040
	.loh AdrpAdrp	Lloh2037, Lloh2039
	.loh AdrpLdr	Lloh2037, Lloh2038
	.loh AdrpAdd	Lloh2043, Lloh2044
Lfunc_end30:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table41:
Lexception30:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase30-Lttbaseref30
Lttbaseref30:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end30-Lcst_begin30
Lcst_begin30:
	.uleb128 Ltmp1836-Lfunc_begin30         ; >> Call Site 1 <<
	.uleb128 Ltmp1841-Ltmp1836              ;   Call between Ltmp1836 and Ltmp1841
	.uleb128 Ltmp1842-Lfunc_begin30         ;     jumps to Ltmp1842
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1843-Lfunc_begin30         ; >> Call Site 2 <<
	.uleb128 Ltmp1848-Ltmp1843              ;   Call between Ltmp1843 and Ltmp1848
	.uleb128 Ltmp1849-Lfunc_begin30         ;     jumps to Ltmp1849
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1848-Lfunc_begin30         ; >> Call Site 3 <<
	.uleb128 Ltmp1850-Ltmp1848              ;   Call between Ltmp1848 and Ltmp1850
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1850-Lfunc_begin30         ; >> Call Site 4 <<
	.uleb128 Ltmp1851-Ltmp1850              ;   Call between Ltmp1850 and Ltmp1851
	.uleb128 Ltmp1854-Lfunc_begin30         ;     jumps to Ltmp1854
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1851-Lfunc_begin30         ; >> Call Site 5 <<
	.uleb128 Ltmp1852-Ltmp1851              ;   Call between Ltmp1851 and Ltmp1852
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1852-Lfunc_begin30         ; >> Call Site 6 <<
	.uleb128 Ltmp1853-Ltmp1852              ;   Call between Ltmp1852 and Ltmp1853
	.uleb128 Ltmp1854-Lfunc_begin30         ;     jumps to Ltmp1854
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1853-Lfunc_begin30         ; >> Call Site 7 <<
	.uleb128 Lfunc_end30-Ltmp1853           ;   Call between Ltmp1853 and Lfunc_end30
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
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2249:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2249
Lttbase30:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tg_record_locked
lCPI42_0:
	.quad	0x3fa999999999999a              ; double 0.050000000000000003
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_tg_record_locked:                      ; @tg_record_locked
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #64
	stp	d9, d8, [sp, #16]               ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset b8, -40
	.cfi_offset b9, -48
Lloh2045:
	adrp	x8, _gState@PAGE+2376
Lloh2046:
	add	x8, x8, _gState@PAGEOFF+2376
	ldrb	w9, [x8, #4]
	ldr	w8, [x8]
	adrp	x20, _gPoints@PAGE
	ldr	x10, [x20, _gPoints@PAGEOFF]
	cmp	w9, #1
	ccmp	w8, #2, #0, eq
	ccmp	x10, #0, #4, eq
	b.ne	LBB42_2
; %bb.1:
	mov	w0, #-2                         ; =0xfffffffe
	b	LBB42_15
LBB42_2:
	mov	x19, x0
	mov.16b	v3, v1
	mov.16b	v2, v0
	stp	d1, d0, [sp]
Lloh2047:
	adrp	x8, _gState@PAGE+2428
Lloh2048:
	add	x8, x8, _gState@PAGEOFF+2428
	ldp	w0, w1, [x8]
	ldur	d0, [x8, #12]
	ldur	d1, [x8, #20]
	add	x2, sp, #8
	mov	x3, sp
	bl	_tg_window_to_natural
	ldp	d1, d0, [sp]
	bl	_tg_point_valid
	cbz	w0, LBB42_14
; %bb.3:
Lloh2049:
	adrp	x8, _gState@PAGE+2424
Lloh2050:
	add	x8, x8, _gState@PAGEOFF+2424
	ldr	w9, [x8]
	cbz	w9, LBB42_9
; %bb.4:
	ldp	d2, d0, [x8, #16]
	fmov	d4, #1.00000000
	fcmp	d2, d4
	fccmp	d0, d4, #4, gt
	b.le	LBB42_9
; %bb.5:
	ldr	d3, [sp, #8]
	fmov	d5, #-1.00000000
	fcmp	d3, d5
	b.mi	LBB42_13
; %bb.6:
	ldr	d1, [sp]
	fcmp	d1, d5
	b.mi	LBB42_13
; %bb.7:
	fadd	d5, d2, d4
	fadd	d4, d0, d4
	fcmp	d3, d5
	fccmp	d1, d4, #0, le
	b.gt	LBB42_13
; %bb.8:
	fmov	x8, d3
	and	x9, x8, #0x7fffffffffffffff
	sub	x10, x9, #1
	mov	x11, #4503599627370495          ; =0xfffffffffffff
	cmp	x10, x11
	cset	w10, lo
	mov	x12, #-4503599627370496         ; =0xfff0000000000000
	add	x13, x9, x12
	lsr	x13, x13, #53
	cmp	x13, #1023
	cset	w13, lo
	cmp	x8, #0
	csel	w13, wzr, w13, ge
	csel	w10, wzr, w10, ge
	mov	x14, #9218868437227405312       ; =0x7ff0000000000000
	cmp	x8, x14
	csinc	w8, w10, wzr, ne
	cmp	x9, x14
	csinc	w8, w8, wzr, le
	orr	w8, w8, w13
	fcmp	d3, d2
	fcsel	d2, d2, d3, gt
	cmp	w8, #0
	movi.2d	v3, #0000000000000000
	fcsel	d2, d3, d2, ne
	str	d2, [sp, #8]
	fmov	x8, d1
	and	x9, x8, #0x7fffffffffffffff
	sub	x10, x9, #1
	cmp	x10, x11
	cset	w10, lo
	add	x11, x9, x12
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
	fcsel	d0, d3, d0, ne
	str	d0, [sp]
LBB42_9:
	bl	_CACurrentMediaTime
	mov.16b	v8, v0
	adrp	x8, _gState@PAGE+2576
	ldrb	w8, [x8, _gState@PAGEOFF+2576]
	cmp	w8, #1
	b.ne	LBB42_12
; %bb.10:
Lloh2051:
	adrp	x8, _gState@PAGE+2552
Lloh2052:
	add	x8, x8, _gState@PAGEOFF+2552
	ldp	d0, d1, [x8]
	ldr	d2, [x8, #16]
	ldp	d5, d4, [sp]
Lloh2053:
	adrp	x8, lCPI42_0@PAGE
Lloh2054:
	ldr	d6, [x8, lCPI42_0@PAGEOFF]
	fmov	d7, #3.00000000
	mov.16b	v3, v8
	bl	_tg_is_duplicate_point
	cbz	w0, LBB42_12
; %bb.11:
	adrp	x8, _gState@PAGE+2536
	ldr	d0, [x8, _gState@PAGEOFF+2536]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2536]
	mov	w0, #-1                         ; =0xffffffff
	b	LBB42_15
LBB42_12:
	adrp	x8, _gPointCount@PAGE
	ldrsw	x9, [x8, _gPointCount@PAGEOFF]
	cmp	w9, #2, lsl #12                 ; =8192
	b.lt	LBB42_16
LBB42_13:
	mov	w0, #0                          ; =0x0
LBB42_14:
	adrp	x8, _gState@PAGE+2416
	ldr	d0, [x8, _gState@PAGEOFF+2416]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2416]
LBB42_15:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
LBB42_16:
	ldr	d0, [sp, #8]
	ldr	x10, [x20, _gPoints@PAGEOFF]
	add	x10, x10, x9, lsl #4
	str	d0, [x10]
	ldr	d1, [sp]
	str	d1, [x10, #8]
	add	w9, w9, #1
Lloh2055:
	adrp	x10, _gState@PAGE+2408
Lloh2056:
	add	x10, x10, _gState@PAGEOFF+2408
	str	w9, [x8, _gPointCount@PAGEOFF]
	ldr	d2, [x10]
	fmov	d0, #1.00000000
	fadd	d2, d2, d0
	str	d2, [x10]
	ldr	d2, [sp, #8]
	stp	d2, d1, [x10, #144]
	str	d8, [x10, #160]
	mov	w8, #1                          ; =0x1
	strb	w8, [x10, #168]
	cmp	w19, #2
	b.eq	LBB42_19
; %bb.17:
	cmp	w19, #1
	b.ne	LBB42_20
; %bb.18:
	adrp	x8, _gState@PAGE+2504
	ldr	d0, [x8, _gState@PAGEOFF+2504]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2504]
	b	LBB42_21
LBB42_19:
	adrp	x8, _gState@PAGE+2512
	ldr	d1, [x8, _gState@PAGEOFF+2512]
	fadd	d0, d1, d0
	str	d0, [x8, _gState@PAGEOFF+2512]
	b	LBB42_21
LBB42_20:
	adrp	x8, _gState@PAGE+2520
	ldr	d0, [x8, _gState@PAGEOFF+2520]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2520]
LBB42_21:
	adrp	x8, _gState@PAGE+2577
	ldrb	w9, [x8, _gState@PAGEOFF+2577]
	mov	w0, #1                          ; =0x1
	tbnz	w9, #0, LBB42_15
; %bb.22:
	strb	w0, [x8, _gState@PAGEOFF+2577]
	b	LBB42_15
	.loh AdrpAdd	Lloh2045, Lloh2046
	.loh AdrpAdd	Lloh2047, Lloh2048
	.loh AdrpAdd	Lloh2049, Lloh2050
	.loh AdrpLdr	Lloh2053, Lloh2054
	.loh AdrpAdd	Lloh2051, Lloh2052
	.loh AdrpAdd	Lloh2055, Lloh2056
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tg_touch_window_point
_tg_touch_window_point:                 ; @tg_touch_window_point
Lfunc_begin31:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception31
; %bb.0:
	pacibsp
	stp	d11, d10, [sp, #-64]!           ; 16-byte Folded Spill
	stp	d9, d8, [sp, #16]               ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset b8, -40
	.cfi_offset b9, -48
	.cfi_offset b10, -56
	.cfi_offset b11, -64
	mov	x20, x1
	mov	x19, x0
	bl	_objc_retain
Lloh2057:
	adrp	x8, _CGPointZero@GOTPAGE
Lloh2058:
	ldr	x8, [x8, _CGPointZero@GOTPAGEOFF]
	ldp	d10, d11, [x8]
Lloh2059:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.557@PAGE
Lloh2060:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.557@PAGEOFF]
Ltmp1855:
	mov	x0, x19
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1856:
; %bb.1:
	mov.16b	v9, v0
	mov.16b	v8, v1
	fmov	x8, d8
	fmov	x9, d9
	and	x9, x9, #0x7fffffffffffffff
	and	x8, x8, #0x7fffffffffffffff
	mov	x10, #9218868437227405311       ; =0x7fefffffffffffff
	cmp	x8, x10
	cset	w8, gt
	cmp	x9, x10
	b.gt	LBB43_6
; %bb.2:
	tbnz	w8, #0, LBB43_6
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB43_8
LBB43_4:
Ltmp1857:
	cmp	w1, #1
	b.ne	LBB43_11
; %bb.5:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov.16b	v8, v11
	mov.16b	v9, v10
LBB43_6:
Lloh2061:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.559@PAGE
Lloh2062:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.559@PAGEOFF]
Ltmp1858:
	mov	x0, x19
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1859:
; %bb.7:
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	fmov	x10, d1
	and	x10, x10, #0x7fffffffffffffff
	mov	x11, #9218868437227405312       ; =0x7ff0000000000000
	cmp	x10, x11
	cset	w10, lt
	cmp	x8, x9
	csel	w8, wzr, w10, gt
	mov.16b	v9, v0
	mov.16b	v8, v1
LBB43_8:
	strb	w8, [x20]
	mov	x0, x19
	bl	_objc_release
	mov.16b	v0, v9
	mov.16b	v1, v8
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp], #64             ; 16-byte Folded Reload
	retab
LBB43_9:
Ltmp1860:
	cmp	w1, #1
	b.ne	LBB43_11
; %bb.10:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w8, #0                          ; =0x0
	b	LBB43_8
LBB43_11:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh2059, Lloh2060
	.loh AdrpLdrGot	Lloh2057, Lloh2058
	.loh AdrpLdr	Lloh2061, Lloh2062
Lfunc_end31:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table43:
Lexception31:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase31-Lttbaseref31
Lttbaseref31:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end31-Lcst_begin31
Lcst_begin31:
	.uleb128 Lfunc_begin31-Lfunc_begin31    ; >> Call Site 1 <<
	.uleb128 Ltmp1855-Lfunc_begin31         ;   Call between Lfunc_begin31 and Ltmp1855
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1855-Lfunc_begin31         ; >> Call Site 2 <<
	.uleb128 Ltmp1856-Ltmp1855              ;   Call between Ltmp1855 and Ltmp1856
	.uleb128 Ltmp1857-Lfunc_begin31         ;     jumps to Ltmp1857
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1856-Lfunc_begin31         ; >> Call Site 3 <<
	.uleb128 Ltmp1858-Ltmp1856              ;   Call between Ltmp1856 and Ltmp1858
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1858-Lfunc_begin31         ; >> Call Site 4 <<
	.uleb128 Ltmp1859-Ltmp1858              ;   Call between Ltmp1858 and Ltmp1859
	.uleb128 Ltmp1860-Lfunc_begin31         ;     jumps to Ltmp1860
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1859-Lfunc_begin31         ; >> Call Site 5 <<
	.uleb128 Lfunc_end31-Ltmp1859           ;   Call between Ltmp1859 and Lfunc_end31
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
Ltmp2250:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2250
Lttbase31:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_record_window_point
_tg_record_window_point:                ; @tg_record_window_point
Lfunc_begin32:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception32
; %bb.0:
	pacibsp
	sub	sp, sp, #128
	stp	d11, d10, [sp, #48]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #64]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -56
	.cfi_offset b9, -64
	.cfi_offset b10, -72
	.cfi_offset b11, -80
	mov	x19, x0
	mov.16b	v9, v1
	mov.16b	v8, v0
Lloh2063:
	adrp	x0, _gLock@PAGE
Lloh2064:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_trylock
	cbnz	w0, LBB44_5
; %bb.1:
	adrp	x8, _gState@PAGE+2577
	ldrb	w21, [x8, _gState@PAGEOFF+2577]
Ltmp1861:
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov	x0, x19
	bl	_tg_record_locked
Ltmp1862:
; %bb.2:
	mov	x20, x0
Lloh2065:
	adrp	x8, _gState@PAGE+2552
Lloh2066:
	add	x8, x8, _gState@PAGEOFF+2552
	ldp	d10, d11, [x8]
Lloh2067:
	adrp	x0, _gLock@PAGE
Lloh2068:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	cmp	w20, #1
	b.ne	LBB44_5
; %bb.3:
	tbnz	w21, #0, LBB44_5
; %bb.4:
Lloh2069:
	adrp	x8, l_.str.564@PAGE
Lloh2070:
	add	x8, x8, l_.str.564@PAGEOFF
Lloh2071:
	adrp	x9, l_.str.565@PAGE
Lloh2072:
	add	x9, x9, l_.str.565@PAGEOFF
	cmp	w19, #3
	csel	x8, x9, x8, eq
	stp	d10, d11, [sp, #24]
	stp	d8, d9, [sp, #8]
	str	x8, [sp]
Lloh2073:
	adrp	x0, l__unnamed_cfstring_.562@PAGE
Lloh2074:
	add	x0, x0, l__unnamed_cfstring_.562@PAGEOFF
	bl	_rl_log
LBB44_5:
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #64]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #128
	retab
LBB44_6:
Ltmp1863:
	cmp	w1, #1
	b.ne	LBB44_8
; %bb.7:
                                        ; kill: def $w1 killed $w1 killed $x1
	bl	_tg_record_window_point.cold.1
	b	LBB44_5
LBB44_8:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2063, Lloh2064
	.loh AdrpAdd	Lloh2067, Lloh2068
	.loh AdrpAdd	Lloh2065, Lloh2066
	.loh AdrpAdd	Lloh2073, Lloh2074
	.loh AdrpAdd	Lloh2071, Lloh2072
	.loh AdrpAdd	Lloh2069, Lloh2070
Lfunc_end32:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table44:
Lexception32:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase32-Lttbaseref32
Lttbaseref32:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end32-Lcst_begin32
Lcst_begin32:
	.uleb128 Lfunc_begin32-Lfunc_begin32    ; >> Call Site 1 <<
	.uleb128 Ltmp1861-Lfunc_begin32         ;   Call between Lfunc_begin32 and Ltmp1861
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1861-Lfunc_begin32         ; >> Call Site 2 <<
	.uleb128 Ltmp1862-Ltmp1861              ;   Call between Ltmp1861 and Ltmp1862
	.uleb128 Ltmp1863-Lfunc_begin32         ;     jumps to Ltmp1863
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1862-Lfunc_begin32         ; >> Call Site 3 <<
	.uleb128 Lfunc_end32-Ltmp1862           ;   Call between Ltmp1862 and Lfunc_end32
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
Ltmp2251:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2251
Lttbase32:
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
Lloh2075:
	adrp	x8, _gSendEventActive@PAGE
Lloh2076:
	add	x8, x8, _gSendEventActive@PAGEOFF
	stlr	wzr, [x8]
Lloh2077:
	adrp	x8, _gSendEventInstalled@PAGE
	strb	wzr, [x8, _gSendEventInstalled@PAGEOFF]
Lloh2078:
	adrp	x8, _gSendEventConfirmed@PAGE
	strb	wzr, [x8, _gSendEventConfirmed@PAGEOFF]
Lloh2079:
	adrp	x8, _gSendEventAppClass@PAGE
	str	xzr, [x8, _gSendEventAppClass@PAGEOFF]
Lloh2080:
	adrp	x8, _gSendEventSelRemote@PAGE
	str	xzr, [x8, _gSendEventSelRemote@PAGEOFF]
Lloh2081:
	adrp	x8, _gSendEventOrigIMP@PAGE
	str	xzr, [x8, _gSendEventOrigIMP@PAGEOFF]
Lloh2082:
	adrp	x8, _gSendEventHookIMP@PAGE
	str	xzr, [x8, _gSendEventHookIMP@PAGEOFF]
Lloh2083:
	adrp	x8, _gSendEventOrigFn@PAGE
	str	xzr, [x8, _gSendEventOrigFn@PAGEOFF]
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
Lloh2084:
	adrp	x8, _gWindowShown@PAGE
	strb	wzr, [x8, _gWindowShown@PAGEOFF]
Lloh2085:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh2086:
	adrp	x8, _gRingBroken@PAGE
	strb	wzr, [x8, _gRingBroken@PAGEOFF]
Lloh2087:
	adrp	x8, _gGeomStampValid@PAGE
	strb	wzr, [x8, _gGeomStampValid@PAGEOFF]
Lloh2088:
	adrp	x8, _CGRectZero@GOTPAGE
Lloh2089:
	ldr	x8, [x8, _CGRectZero@GOTPAGEOFF]
Lloh2090:
	adrp	x9, _gBounds@PAGE
Lloh2091:
	add	x9, x9, _gBounds@PAGEOFF
	ldp	q0, q1, [x8]
	stp	q0, q1, [x9]
	adrp	x8, _gWindowSBpid@PAGE
	str	xzr, [x8, _gWindowSBpid@PAGEOFF]
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh2090, Lloh2091
	.loh AdrpLdrGot	Lloh2088, Lloh2089
	.loh AdrpAdrp	Lloh2087, Lloh2088
	.loh AdrpAdrp	Lloh2086, Lloh2087
	.loh AdrpAdrp	Lloh2085, Lloh2086
	.loh AdrpAdrp	Lloh2084, Lloh2085
	.loh AdrpAdrp	Lloh2082, Lloh2083
	.loh AdrpAdrp	Lloh2081, Lloh2082
	.loh AdrpAdrp	Lloh2080, Lloh2081
	.loh AdrpAdrp	Lloh2079, Lloh2080
	.loh AdrpAdrp	Lloh2078, Lloh2079
	.loh AdrpAdrp	Lloh2077, Lloh2078
	.loh AdrpAdd	Lloh2075, Lloh2076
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
	cbnz	x8, LBB46_2
; %bb.1:
Lloh2092:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGE
Lloh2093:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGEOFF]
Lloh2094:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.326@PAGE
Lloh2095:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.326@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, _gRetiredProxies@PAGEOFF]
	str	x0, [x19, _gRetiredProxies@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
LBB46_2:
Lloh2096:
	adrp	x8, _gWin@PAGE
Lloh2097:
	ldr	x2, [x8, _gWin@PAGEOFF]
	adrp	x20, _OBJC_SELECTOR_REFERENCES_.340@PAGE
	cbz	x2, LBB46_4
; %bb.3:
	ldr	x0, [x19, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x20, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	bl	_objc_msgSend
LBB46_4:
Lloh2098:
	adrp	x8, _gRoot@PAGE
Lloh2099:
	ldr	x2, [x8, _gRoot@PAGEOFF]
	cbz	x2, LBB46_6
; %bb.5:
	ldr	x0, [x19, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x20, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	bl	_objc_msgSend
LBB46_6:
	adrp	x21, _gRingLayers@PAGE
	ldr	x0, [x21, _gRingLayers@PAGEOFF]
Lloh2100:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.357@PAGE
Lloh2101:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.357@PAGEOFF]
	bl	_objc_msgSend
	cbz	x0, LBB46_8
; %bb.7:
	ldr	x0, [x19, _gRetiredProxies@PAGEOFF]
	ldr	x2, [x21, _gRingLayers@PAGEOFF]
Lloh2102:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.571@PAGE
Lloh2103:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.571@PAGEOFF]
	bl	_objc_msgSend
LBB46_8:
Lloh2104:
	adrp	x8, _gClearColor@PAGE
Lloh2105:
	ldr	x2, [x8, _gClearColor@PAGEOFF]
	cbz	x2, LBB46_10
; %bb.9:
	ldr	x0, [x19, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x20, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	bl	_objc_msgSend
LBB46_10:
Lloh2106:
	adrp	x8, _gRingColor@PAGE
Lloh2107:
	ldr	x2, [x8, _gRingColor@PAGEOFF]
	cbz	x2, LBB46_12
; %bb.11:
	ldr	x0, [x19, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x20, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2252
	brk	#0xc471
Ltmp2252:
	b	_objc_msgSend
LBB46_12:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh2094, Lloh2095
	.loh AdrpAdrp	Lloh2092, Lloh2094
	.loh AdrpLdr	Lloh2092, Lloh2093
	.loh AdrpLdr	Lloh2096, Lloh2097
	.loh AdrpLdr	Lloh2098, Lloh2099
	.loh AdrpLdr	Lloh2100, Lloh2101
	.loh AdrpLdr	Lloh2102, Lloh2103
	.loh AdrpLdr	Lloh2104, Lloh2105
	.loh AdrpLdr	Lloh2106, Lloh2107
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tg_pref_bool
_tg_pref_bool:                          ; @tg_pref_bool
Lfunc_begin33:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception33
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
Ltmp1864:
Lloh2108:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh2109:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	mov	x1, x20
	bl	_prefs_get
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1865:
; %bb.1:
	mov	x21, x0
Lloh2110:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.443@PAGE
Lloh2111:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.443@PAGEOFF]
Ltmp1866:
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp1867:
; %bb.2:
	tbz	w0, #0, LBB47_5
; %bb.3:
Ltmp1868:
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
Ltmp1869:
; %bb.4:
	mov	x19, x0
LBB47_5:
	mov	x0, x21
	bl	_objc_release
LBB47_6:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB47_7:
Ltmp1870:
	cmp	w1, #1
	b.ne	LBB47_9
; %bb.8:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB47_6
LBB47_9:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2108, Lloh2109
	.loh AdrpLdr	Lloh2110, Lloh2111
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
	.uleb128 Lfunc_begin33-Lfunc_begin33    ; >> Call Site 1 <<
	.uleb128 Ltmp1864-Lfunc_begin33         ;   Call between Lfunc_begin33 and Ltmp1864
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1864-Lfunc_begin33         ; >> Call Site 2 <<
	.uleb128 Ltmp1869-Ltmp1864              ;   Call between Ltmp1864 and Ltmp1869
	.uleb128 Ltmp1870-Lfunc_begin33         ;     jumps to Ltmp1870
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1869-Lfunc_begin33         ; >> Call Site 3 <<
	.uleb128 Lfunc_end33-Ltmp1869           ;   Call between Ltmp1869 and Lfunc_end33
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
Ltmp2253:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2253
Lttbase33:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_pref_double
_tg_pref_double:                        ; @tg_pref_double
Lfunc_begin34:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception34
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
Ltmp1871:
Lloh2112:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh2113:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	mov	x1, x19
	bl	_prefs_get
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1872:
; %bb.1:
	mov	x20, x0
Lloh2114:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.448@PAGE
Lloh2115:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.448@PAGEOFF]
Ltmp1873:
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp1874:
; %bb.2:
	tbz	w0, #0, LBB48_5
; %bb.3:
Ltmp1876:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp1877:
; %bb.4:
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
	mov	x9, #9218868437227405312        ; =0x7ff0000000000000
	cmp	x8, x9
	fcsel	d8, d0, d8, lt
LBB48_5:
	mov	x0, x20
	bl	_objc_release
LBB48_6:
	mov	x0, x19
	bl	_objc_release
	mov.16b	v0, v8
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #64               ; 16-byte Folded Reload
	retab
LBB48_7:
Ltmp1878:
	b	LBB48_9
LBB48_8:
Ltmp1875:
LBB48_9:
	cmp	w1, #1
	b.ne	LBB48_11
; %bb.10:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB48_6
LBB48_11:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2112, Lloh2113
	.loh AdrpLdr	Lloh2114, Lloh2115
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
	.uleb128 Lfunc_begin34-Lfunc_begin34    ; >> Call Site 1 <<
	.uleb128 Ltmp1871-Lfunc_begin34         ;   Call between Lfunc_begin34 and Ltmp1871
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1871-Lfunc_begin34         ; >> Call Site 2 <<
	.uleb128 Ltmp1874-Ltmp1871              ;   Call between Ltmp1871 and Ltmp1874
	.uleb128 Ltmp1875-Lfunc_begin34         ;     jumps to Ltmp1875
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1876-Lfunc_begin34         ; >> Call Site 3 <<
	.uleb128 Ltmp1877-Ltmp1876              ;   Call between Ltmp1876 and Ltmp1877
	.uleb128 Ltmp1878-Lfunc_begin34         ;     jumps to Ltmp1878
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1877-Lfunc_begin34         ; >> Call Site 4 <<
	.uleb128 Lfunc_end34-Ltmp1877           ;   Call between Ltmp1877 and Lfunc_end34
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
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2254:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2254
Lttbase34:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_pref_string
_tg_pref_string:                        ; @tg_pref_string
Lfunc_begin35:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception35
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
Ltmp1879:
Lloh2116:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh2117:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	mov	x1, x19
	bl	_prefs_get
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1880:
; %bb.1:
	mov	x21, x0
Lloh2118:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2119:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp1881:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1882:
; %bb.2:
Ltmp1883:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp1884:
; %bb.3:
	tbz	w0, #0, LBB49_5
; %bb.4:
	mov	x0, x21
	bl	_objc_retain
	mov	x22, x21
	b	LBB49_11
LBB49_5:
Lloh2120:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh2121:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1885:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1886:
; %bb.6:
Ltmp1887:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp1888:
; %bb.7:
	tbz	w0, #0, LBB49_10
; %bb.8:
Lloh2122:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.584@PAGE
Lloh2123:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.584@PAGEOFF]
Ltmp1889:
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1890:
; %bb.9:
	mov	x22, x0
	b	LBB49_11
LBB49_10:
	mov	x0, x20
	bl	_objc_retain
	mov	x22, x20
LBB49_11:
	mov	x0, x21
	bl	_objc_release
LBB49_12:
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
	tbz	x16, #62, Ltmp2255
	brk	#0xc471
Ltmp2255:
	b	_objc_autoreleaseReturnValue
LBB49_13:
Ltmp1891:
	cmp	w1, #1
	b.ne	LBB49_15
; %bb.14:
	bl	_objc_begin_catch
	mov	x0, x20
	bl	_objc_retain
	bl	_objc_end_catch
	mov	x22, x20
	b	LBB49_12
LBB49_15:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2116, Lloh2117
	.loh AdrpLdr	Lloh2118, Lloh2119
	.loh AdrpLdr	Lloh2120, Lloh2121
	.loh AdrpLdr	Lloh2122, Lloh2123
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
	.uleb128 Lfunc_begin35-Lfunc_begin35    ; >> Call Site 1 <<
	.uleb128 Ltmp1879-Lfunc_begin35         ;   Call between Lfunc_begin35 and Ltmp1879
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1879-Lfunc_begin35         ; >> Call Site 2 <<
	.uleb128 Ltmp1884-Ltmp1879              ;   Call between Ltmp1879 and Ltmp1884
	.uleb128 Ltmp1891-Lfunc_begin35         ;     jumps to Ltmp1891
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1884-Lfunc_begin35         ; >> Call Site 3 <<
	.uleb128 Ltmp1885-Ltmp1884              ;   Call between Ltmp1884 and Ltmp1885
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1885-Lfunc_begin35         ; >> Call Site 4 <<
	.uleb128 Ltmp1890-Ltmp1885              ;   Call between Ltmp1885 and Ltmp1890
	.uleb128 Ltmp1891-Lfunc_begin35         ;     jumps to Ltmp1891
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1890-Lfunc_begin35         ; >> Call Site 5 <<
	.uleb128 Lfunc_end35-Ltmp1890           ;   Call between Ltmp1890 and Lfunc_end35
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
Ltmp2256:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2256
Lttbase35:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_sync_window
_tg_sync_window:                        ; @tg_sync_window
	.cfi_startproc
; %bb.0:
	cbz	w0, LBB50_4
; %bb.1:
Lloh2124:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh2125:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh2126:
	ldr	w8, [x8]
Lloh2127:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh2128:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh2129:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB50_4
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
	tbz	w0, #0, LBB50_5
; %bb.3:
	mov	w0, #1                          ; =0x1
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2257
	brk	#0xc471
Ltmp2257:
	b	_tg_window_show
LBB50_4:
	mov	w0, #0                          ; =0x0
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2258
	brk	#0xc471
Ltmp2258:
	b	_tg_window_show
LBB50_5:
Lloh2130:
	adrp	x8, _gLastError@PAGE
Lloh2131:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh2132:
	adrp	x9, l__unnamed_cfstring_.30@PAGE
Lloh2133:
	add	x9, x9, l__unnamed_cfstring_.30@PAGEOFF
	cmp	x8, #0
	csel	x0, x9, x8, eq
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2259
	brk	#0xc471
Ltmp2259:
	b	_tg_enter_failsafe
	.loh AdrpLdrGotLdr	Lloh2127, Lloh2128, Lloh2129
	.loh AdrpLdrGotLdr	Lloh2124, Lloh2125, Lloh2126
	.loh AdrpAdd	Lloh2132, Lloh2133
	.loh AdrpLdr	Lloh2130, Lloh2131
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tg_active_scene
_tg_active_scene:                       ; @tg_active_scene
Lfunc_begin36:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception36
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
Lloh2134:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2135:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2136:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh2137:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.629@PAGE
Lloh2138:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.629@PAGEOFF]
Lloh2139:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.631@PAGE
Lloh2140:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.631@PAGEOFF]
Ltmp1892:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1893:
; %bb.1:
Ltmp1894:
	mov	x19, x0
Lloh2141:
	adrp	x0, l__unnamed_cfstring_.634@PAGE
Lloh2142:
	add	x0, x0, l__unnamed_cfstring_.634@PAGEOFF
	bl	_NSSelectorFromString
	mov	x1, x0
Ltmp1895:
; %bb.2:
Ltmp1896:
	mov	x0, x19
	bl	_objc_opt_respondsToSelector
Ltmp1897:
; %bb.3:
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.446@PAGE
	str	x19, [sp, #8]                   ; 8-byte Folded Spill
	tbz	w0, #0, LBB51_26
; %bb.4:
Ltmp1899:
Lloh2143:
	adrp	x0, l__unnamed_cfstring_.634@PAGE
Lloh2144:
	add	x0, x0, l__unnamed_cfstring_.634@PAGEOFF
	bl	_NSSelectorFromString
Ltmp1900:
; %bb.5:
	mov	x2, x0
Lloh2145:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.636@PAGE
Lloh2146:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.636@PAGEOFF]
Ltmp1901:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1902:
; %bb.6:
	mov	x28, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_.446@PAGEOFF]
Ltmp1904:
Lloh2147:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh2148:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1905:
; %bb.7:
	mov	x24, x0
	cbz	x0, LBB51_24
; %bb.8:
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
Lloh2149:
	adrp	x25, l__unnamed_nsarray_@PAGE
Lloh2150:
	add	x25, x25, l__unnamed_nsarray_@PAGEOFF
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.644@PAGE
LBB51_9:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB51_10 Depth 2
	mov	x27, #0                         ; =0x0
LBB51_10:                               ;   Parent Loop BB51_9 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB51_12
; %bb.11:                               ;   in Loop: Header=BB51_10 Depth=2
Ltmp1907:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp1908:
LBB51_12:                               ;   in Loop: Header=BB51_10 Depth=2
	ldr	x8, [sp, #104]
	add	x8, x8, x27, lsl #3
	ldr	x0, [x8]
Ltmp1910:
	bl	_NSSelectorFromString
Ltmp1911:
; %bb.13:                               ;   in Loop: Header=BB51_10 Depth=2
	cbz	x28, LBB51_21
; %bb.14:                               ;   in Loop: Header=BB51_10 Depth=2
Ltmp1912:
	mov	x21, x0
	mov	x0, x28
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp1913:
; %bb.15:                               ;   in Loop: Header=BB51_10 Depth=2
	tbz	w0, #0, LBB51_21
; %bb.16:                               ;   in Loop: Header=BB51_10 Depth=2
Ltmp1915:
	mov	x0, x28
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1916:
; %bb.17:                               ;   in Loop: Header=BB51_10 Depth=2
	mov	x21, x0
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.644@PAGEOFF]
Ltmp1917:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1918:
; %bb.18:                               ;   in Loop: Header=BB51_10 Depth=2
Ltmp1919:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp1920:
; %bb.19:                               ;   in Loop: Header=BB51_10 Depth=2
	tbnz	w0, #0, LBB51_50
; %bb.20:                               ;   in Loop: Header=BB51_10 Depth=2
Ltmp1922:
	mov	x0, x21
	bl	_objc_release
Ltmp1923:
LBB51_21:                               ;   in Loop: Header=BB51_10 Depth=2
	add	x27, x27, #1
	cmp	x24, x27
	b.ne	LBB51_10
; %bb.22:                               ;   in Loop: Header=BB51_9 Depth=1
Ltmp1924:
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x25
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1925:
; %bb.23:                               ;   in Loop: Header=BB51_9 Depth=1
	mov	x24, x0
	cbnz	x0, LBB51_9
LBB51_24:
Ltmp1927:
	mov	x0, x28
	bl	_objc_release
Ltmp1928:
; %bb.25:
	ldr	x19, [sp, #8]                   ; 8-byte Folded Reload
LBB51_26:
Ltmp1929:
Lloh2151:
	adrp	x0, l__unnamed_cfstring_.647@PAGE
Lloh2152:
	add	x0, x0, l__unnamed_cfstring_.647@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp1930:
; %bb.27:
	mov	x22, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh2153:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.649@PAGE
Lloh2154:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.649@PAGEOFF]
Ltmp1932:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1933:
; %bb.28:
	mov	x28, x0
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.446@PAGEOFF]
Ltmp1934:
	add	x2, sp, #32
	add	x3, sp, #160
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1935:
; %bb.29:
	mov	x24, x0
	cbz	x0, LBB51_49
; %bb.30:
	mov	x21, x28
	str	xzr, [sp, #24]                  ; 8-byte Folded Spill
	ldr	x8, [sp, #48]
	ldr	x28, [x8]
	mov	x23, #-1                        ; =0xffffffffffffffff
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.644@PAGE
LBB51_31:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB51_32 Depth 2
	mov	x20, #0                         ; =0x0
Lloh2155:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.651@PAGE
Lloh2156:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.651@PAGEOFF]
LBB51_32:                               ;   Parent Loop BB51_31 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB51_34
; %bb.33:                               ;   in Loop: Header=BB51_32 Depth=2
Ltmp1937:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp1938:
LBB51_34:                               ;   in Loop: Header=BB51_32 Depth=2
	ldr	x8, [sp, #40]
	add	x8, x8, x20, lsl #3
	ldr	x26, [x8]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.644@PAGEOFF]
Ltmp1939:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1940:
; %bb.35:                               ;   in Loop: Header=BB51_32 Depth=2
Ltmp1941:
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
Ltmp1942:
; %bb.36:                               ;   in Loop: Header=BB51_32 Depth=2
	tbz	w0, #0, LBB51_45
; %bb.37:                               ;   in Loop: Header=BB51_32 Depth=2
	cbz	x22, LBB51_40
; %bb.38:                               ;   in Loop: Header=BB51_32 Depth=2
Ltmp1944:
	mov	x0, x26
	mov	x1, x22
	bl	_objc_opt_isKindOfClass
Ltmp1945:
; %bb.39:                               ;   in Loop: Header=BB51_32 Depth=2
	mov	x27, x0
	b	LBB51_41
LBB51_40:                               ;   in Loop: Header=BB51_32 Depth=2
	mov	w27, #0                         ; =0x0
LBB51_41:                               ;   in Loop: Header=BB51_32 Depth=2
Ltmp1946:
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
Ltmp1947:
; %bb.42:                               ;   in Loop: Header=BB51_32 Depth=2
	tst	w27, #0x1
	mov	w8, #2                          ; =0x2
	csel	x8, x8, xzr, ne
	cmp	x0, #0
	cinc	x27, x8, eq
	cmp	x27, x23
	b.le	LBB51_45
; %bb.43:                               ;   in Loop: Header=BB51_32 Depth=2
	mov	x0, x26
	bl	_objc_retain
Ltmp1949:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1950:
; %bb.44:                               ;   in Loop: Header=BB51_32 Depth=2
	str	x26, [sp, #24]                  ; 8-byte Folded Spill
	mov	x23, x27
LBB51_45:                               ;   in Loop: Header=BB51_32 Depth=2
	add	x20, x20, #1
	cmp	x24, x20
	b.ne	LBB51_32
; %bb.46:                               ;   in Loop: Header=BB51_31 Depth=1
Ltmp1951:
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x21
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1952:
; %bb.47:                               ;   in Loop: Header=BB51_31 Depth=1
	mov	x24, x0
	cbnz	x0, LBB51_31
; %bb.48:
	mov	x28, x21
	ldr	x21, [sp, #24]                  ; 8-byte Folded Reload
	b	LBB51_50
LBB51_49:
	mov	x21, #0                         ; =0x0
LBB51_50:
Ltmp1954:
	mov	x0, x28
	bl	_objc_release
Ltmp1955:
; %bb.51:
Ltmp1956:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1957:
LBB51_52:
	ldur	x8, [x29, #-96]
Lloh2157:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2158:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2159:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB51_54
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
	tbz	x16, #62, Ltmp2260
	brk	#0xc471
Ltmp2260:
	b	_objc_autoreleaseReturnValue
LBB51_54:
	bl	___stack_chk_fail
LBB51_55:
Ltmp1906:
	b	LBB51_69
LBB51_56:
Ltmp1931:
	b	LBB51_69
LBB51_57:
Ltmp1926:
	b	LBB51_69
LBB51_58:
Ltmp1903:
	b	LBB51_69
LBB51_59:
Ltmp1936:
	b	LBB51_69
LBB51_60:
Ltmp1898:
	b	LBB51_69
LBB51_61:
Ltmp1953:
	b	LBB51_69
LBB51_62:
Ltmp1909:
	b	LBB51_69
LBB51_63:
Ltmp1921:
	b	LBB51_69
LBB51_64:
Ltmp1914:
	b	LBB51_69
LBB51_65:
Ltmp1958:
LBB51_66:
	bl	__Unwind_Resume
LBB51_67:
Ltmp1948:
	b	LBB51_69
LBB51_68:
Ltmp1943:
LBB51_69:
	cmp	w1, #1
	b.ne	LBB51_66
; %bb.70:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB51_52
	.loh AdrpLdr	Lloh2139, Lloh2140
	.loh AdrpAdrp	Lloh2137, Lloh2139
	.loh AdrpLdr	Lloh2137, Lloh2138
	.loh AdrpLdrGotLdr	Lloh2134, Lloh2135, Lloh2136
	.loh AdrpAdd	Lloh2141, Lloh2142
	.loh AdrpAdd	Lloh2143, Lloh2144
	.loh AdrpLdr	Lloh2145, Lloh2146
	.loh AdrpAdd	Lloh2147, Lloh2148
	.loh AdrpAdd	Lloh2149, Lloh2150
	.loh AdrpAdd	Lloh2151, Lloh2152
	.loh AdrpLdr	Lloh2153, Lloh2154
	.loh AdrpLdr	Lloh2155, Lloh2156
	.loh AdrpLdrGotLdr	Lloh2157, Lloh2158, Lloh2159
Lfunc_end36:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table51:
Lexception36:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase36-Lttbaseref36
Lttbaseref36:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end36-Lcst_begin36
Lcst_begin36:
	.uleb128 Ltmp1892-Lfunc_begin36         ; >> Call Site 1 <<
	.uleb128 Ltmp1897-Ltmp1892              ;   Call between Ltmp1892 and Ltmp1897
	.uleb128 Ltmp1898-Lfunc_begin36         ;     jumps to Ltmp1898
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1899-Lfunc_begin36         ; >> Call Site 2 <<
	.uleb128 Ltmp1902-Ltmp1899              ;   Call between Ltmp1899 and Ltmp1902
	.uleb128 Ltmp1903-Lfunc_begin36         ;     jumps to Ltmp1903
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1904-Lfunc_begin36         ; >> Call Site 3 <<
	.uleb128 Ltmp1905-Ltmp1904              ;   Call between Ltmp1904 and Ltmp1905
	.uleb128 Ltmp1906-Lfunc_begin36         ;     jumps to Ltmp1906
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1907-Lfunc_begin36         ; >> Call Site 4 <<
	.uleb128 Ltmp1908-Ltmp1907              ;   Call between Ltmp1907 and Ltmp1908
	.uleb128 Ltmp1909-Lfunc_begin36         ;     jumps to Ltmp1909
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1910-Lfunc_begin36         ; >> Call Site 5 <<
	.uleb128 Ltmp1913-Ltmp1910              ;   Call between Ltmp1910 and Ltmp1913
	.uleb128 Ltmp1914-Lfunc_begin36         ;     jumps to Ltmp1914
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1915-Lfunc_begin36         ; >> Call Site 6 <<
	.uleb128 Ltmp1920-Ltmp1915              ;   Call between Ltmp1915 and Ltmp1920
	.uleb128 Ltmp1921-Lfunc_begin36         ;     jumps to Ltmp1921
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1922-Lfunc_begin36         ; >> Call Site 7 <<
	.uleb128 Ltmp1923-Ltmp1922              ;   Call between Ltmp1922 and Ltmp1923
	.uleb128 Ltmp1958-Lfunc_begin36         ;     jumps to Ltmp1958
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1924-Lfunc_begin36         ; >> Call Site 8 <<
	.uleb128 Ltmp1925-Ltmp1924              ;   Call between Ltmp1924 and Ltmp1925
	.uleb128 Ltmp1926-Lfunc_begin36         ;     jumps to Ltmp1926
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1927-Lfunc_begin36         ; >> Call Site 9 <<
	.uleb128 Ltmp1928-Ltmp1927              ;   Call between Ltmp1927 and Ltmp1928
	.uleb128 Ltmp1958-Lfunc_begin36         ;     jumps to Ltmp1958
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1929-Lfunc_begin36         ; >> Call Site 10 <<
	.uleb128 Ltmp1930-Ltmp1929              ;   Call between Ltmp1929 and Ltmp1930
	.uleb128 Ltmp1931-Lfunc_begin36         ;     jumps to Ltmp1931
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1932-Lfunc_begin36         ; >> Call Site 11 <<
	.uleb128 Ltmp1935-Ltmp1932              ;   Call between Ltmp1932 and Ltmp1935
	.uleb128 Ltmp1936-Lfunc_begin36         ;     jumps to Ltmp1936
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1937-Lfunc_begin36         ; >> Call Site 12 <<
	.uleb128 Ltmp1942-Ltmp1937              ;   Call between Ltmp1937 and Ltmp1942
	.uleb128 Ltmp1943-Lfunc_begin36         ;     jumps to Ltmp1943
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1944-Lfunc_begin36         ; >> Call Site 13 <<
	.uleb128 Ltmp1947-Ltmp1944              ;   Call between Ltmp1944 and Ltmp1947
	.uleb128 Ltmp1948-Lfunc_begin36         ;     jumps to Ltmp1948
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1947-Lfunc_begin36         ; >> Call Site 14 <<
	.uleb128 Ltmp1949-Ltmp1947              ;   Call between Ltmp1947 and Ltmp1949
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1949-Lfunc_begin36         ; >> Call Site 15 <<
	.uleb128 Ltmp1950-Ltmp1949              ;   Call between Ltmp1949 and Ltmp1950
	.uleb128 Ltmp1958-Lfunc_begin36         ;     jumps to Ltmp1958
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1951-Lfunc_begin36         ; >> Call Site 16 <<
	.uleb128 Ltmp1952-Ltmp1951              ;   Call between Ltmp1951 and Ltmp1952
	.uleb128 Ltmp1953-Lfunc_begin36         ;     jumps to Ltmp1953
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1954-Lfunc_begin36         ; >> Call Site 17 <<
	.uleb128 Ltmp1957-Ltmp1954              ;   Call between Ltmp1954 and Ltmp1957
	.uleb128 Ltmp1958-Lfunc_begin36         ;     jumps to Ltmp1958
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1957-Lfunc_begin36         ; >> Call Site 18 <<
	.uleb128 Lfunc_end36-Ltmp1957           ;   Call between Ltmp1957 and Lfunc_end36
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end36:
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
Ltmp2261:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2261
Lttbase36:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __tg_start_timer_block_invoke
___tg_start_timer_block_invoke:         ; @__tg_start_timer_block_invoke
Lfunc_begin37:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception37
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
	b.ne	LBB52_23
; %bb.1:
Lloh2160:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh2161:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh2162:
	ldr	w8, [x8]
Lloh2163:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh2164:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh2165:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB52_6
; %bb.2:
Ltmp1985:
Lloh2166:
	adrp	x0, _gLock@PAGE
Lloh2167:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1986:
; %bb.3:
Lloh2168:
	adrp	x8, _gState@PAGE+2376
Lloh2169:
	add	x8, x8, _gState@PAGEOFF+2376
	str	wzr, [x8]
	strb	wzr, [x8, #4]
Ltmp1987:
Lloh2170:
	adrp	x0, _gLock@PAGE
Lloh2171:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1988:
; %bb.4:
Ltmp1989:
	bl	_tg_forget_window
Ltmp1990:
; %bb.5:
	adrp	x8, _gAppliedSBpid@PAGE
	str	xzr, [x8, _gAppliedSBpid@PAGEOFF]
	b	LBB52_23
LBB52_6:
Lloh2172:
	adrp	x8, _gAppliedSBpid@PAGE
Lloh2173:
	ldr	x8, [x8, _gAppliedSBpid@PAGEOFF]
Lloh2174:
	adrp	x9, _g_inj_sbpid@GOTPAGE
Lloh2175:
	ldr	x9, [x9, _g_inj_sbpid@GOTPAGEOFF]
Lloh2176:
	ldr	x9, [x9]
	cmp	x8, x9
	b.ne	LBB52_21
; %bb.7:
Ltmp1963:
	bl	_tg_check_failures
Ltmp1964:
; %bb.8:
Ltmp1965:
Lloh2177:
	adrp	x0, _gLock@PAGE
Lloh2178:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1966:
; %bb.9:
Lloh2179:
	adrp	x8, _gState@PAGE+2376
Lloh2180:
	add	x8, x8, _gState@PAGEOFF+2376
	ldrb	w19, [x8, #4]
	ldr	d8, [x8, #24]
	ldrb	w20, [x8, #203]
	ldr	w21, [x8]
Ltmp1967:
Lloh2181:
	adrp	x0, _gLock@PAGE
Lloh2182:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1968:
; %bb.10:
	cmp	w21, #0
	cset	w8, ne
	cbnz	w20, LBB52_23
; %bb.11:
	orr	w8, w8, w19
	tbz	w8, #0, LBB52_23
; %bb.12:
Ltmp1969:
	bl	_tg_refresh_geometry
Ltmp1970:
; %bb.13:
	cmp	w0, #1
	b.lt	LBB52_15
; %bb.14:
Ltmp1971:
	bl	_tg_schedule_rings
Ltmp1972:
LBB52_15:
	cbz	w19, LBB52_23
; %bb.16:
Ltmp1974:
	bl	_CACurrentMediaTime
Ltmp1975:
; %bb.17:
	fmov	d1, #0.25000000
	fadd	d1, d8, d1
	fcmp	d0, d1
	b.lt	LBB52_23
; %bb.18:
	adrp	x8, _gPrimitiveRecording@PAGE
	ldrb	w8, [x8, _gPrimitiveRecording@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB52_24
; %bb.19:
Ltmp1980:
Lloh2183:
	adrp	x0, l__unnamed_cfstring_.671@PAGE
Lloh2184:
	add	x0, x0, l__unnamed_cfstring_.671@PAGEOFF
	bl	_rl_log
Ltmp1981:
; %bb.20:
Ltmp1982:
	bl	_touchguard_primitive_stop_recording
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp1983:
	b	LBB52_23
LBB52_21:
Ltmp1959:
	bl	_tg_drop_stale_window_if_needed
Ltmp1960:
; %bb.22:
Ltmp1961:
	mov	w0, #1                          ; =0x1
	bl	_tg_apply_state
Ltmp1962:
LBB52_23:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #80
	retab
LBB52_24:
Ltmp1976:
Lloh2185:
	adrp	x0, l__unnamed_cfstring_.674@PAGE
Lloh2186:
	add	x0, x0, l__unnamed_cfstring_.674@PAGEOFF
	bl	_rl_log
Ltmp1977:
; %bb.25:
Ltmp1978:
	mov	w0, #1                          ; =0x1
	bl	_touchguard_stop_recording
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp1979:
	b	LBB52_23
LBB52_26:
Ltmp1984:
	b	LBB52_29
LBB52_27:
Ltmp1973:
	b	LBB52_29
LBB52_28:
Ltmp1991:
LBB52_29:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB52_34
; %bb.30:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2187:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2188:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2189:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh2190:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1992:
	str	x19, [sp]
Lloh2191:
	adrp	x2, l__unnamed_cfstring_.677@PAGE
Lloh2192:
	add	x2, x2, l__unnamed_cfstring_.677@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1993:
; %bb.31:
Ltmp1994:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp1995:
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
	tbz	x16, #62, Ltmp2262
	brk	#0xc471
Ltmp2262:
	b	_objc_end_catch
LBB52_33:
Ltmp1996:
	mov	x19, x0
	bl	_objc_end_catch
LBB52_34:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh2163, Lloh2164, Lloh2165
	.loh AdrpLdrGotLdr	Lloh2160, Lloh2161, Lloh2162
	.loh AdrpAdd	Lloh2166, Lloh2167
	.loh AdrpAdd	Lloh2170, Lloh2171
	.loh AdrpAdd	Lloh2168, Lloh2169
	.loh AdrpLdrGotLdr	Lloh2174, Lloh2175, Lloh2176
	.loh AdrpLdr	Lloh2172, Lloh2173
	.loh AdrpAdd	Lloh2177, Lloh2178
	.loh AdrpAdd	Lloh2181, Lloh2182
	.loh AdrpAdd	Lloh2179, Lloh2180
	.loh AdrpAdd	Lloh2183, Lloh2184
	.loh AdrpAdd	Lloh2185, Lloh2186
	.loh AdrpAdd	Lloh2191, Lloh2192
	.loh AdrpLdr	Lloh2189, Lloh2190
	.loh AdrpAdrp	Lloh2187, Lloh2189
	.loh AdrpLdr	Lloh2187, Lloh2188
Lfunc_end37:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table52:
Lexception37:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase37-Lttbaseref37
Lttbaseref37:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end37-Lcst_begin37
Lcst_begin37:
	.uleb128 Ltmp1985-Lfunc_begin37         ; >> Call Site 1 <<
	.uleb128 Ltmp1964-Ltmp1985              ;   Call between Ltmp1985 and Ltmp1964
	.uleb128 Ltmp1991-Lfunc_begin37         ;     jumps to Ltmp1991
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1965-Lfunc_begin37         ; >> Call Site 2 <<
	.uleb128 Ltmp1972-Ltmp1965              ;   Call between Ltmp1965 and Ltmp1972
	.uleb128 Ltmp1973-Lfunc_begin37         ;     jumps to Ltmp1973
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1974-Lfunc_begin37         ; >> Call Site 3 <<
	.uleb128 Ltmp1983-Ltmp1974              ;   Call between Ltmp1974 and Ltmp1983
	.uleb128 Ltmp1984-Lfunc_begin37         ;     jumps to Ltmp1984
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1959-Lfunc_begin37         ; >> Call Site 4 <<
	.uleb128 Ltmp1962-Ltmp1959              ;   Call between Ltmp1959 and Ltmp1962
	.uleb128 Ltmp1991-Lfunc_begin37         ;     jumps to Ltmp1991
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1976-Lfunc_begin37         ; >> Call Site 5 <<
	.uleb128 Ltmp1979-Ltmp1976              ;   Call between Ltmp1976 and Ltmp1979
	.uleb128 Ltmp1984-Lfunc_begin37         ;     jumps to Ltmp1984
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1979-Lfunc_begin37         ; >> Call Site 6 <<
	.uleb128 Ltmp1992-Ltmp1979              ;   Call between Ltmp1979 and Ltmp1992
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1992-Lfunc_begin37         ; >> Call Site 7 <<
	.uleb128 Ltmp1995-Ltmp1992              ;   Call between Ltmp1992 and Ltmp1995
	.uleb128 Ltmp1996-Lfunc_begin37         ;     jumps to Ltmp1996
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1995-Lfunc_begin37         ; >> Call Site 8 <<
	.uleb128 Lfunc_end37-Ltmp1995           ;   Call between Ltmp1995 and Lfunc_end37
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end37:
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
Ltmp2263:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2263
Lttbase37:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __tg_schedule_rings_block_invoke
___tg_schedule_rings_block_invoke:      ; @__tg_schedule_rings_block_invoke
Lfunc_begin38:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception38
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
Lloh2193:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2194:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2195:
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
Lloh2196:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh2197:
	adrp	x8, _gRoot@PAGE
Lloh2198:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cbz	x8, LBB53_68
; %bb.1:
Ltmp1997:
Lloh2199:
	adrp	x0, _gLock@PAGE
Lloh2200:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1998:
; %bb.2:
Lloh2201:
	adrp	x8, _gState@PAGE+1576
Lloh2202:
	ldr	w20, [x8, _gState@PAGEOFF+1576]
	cmp	w20, #64
	mov	w8, #64                         ; =0x40
	csel	w19, w20, w8, lt
	cmp	w20, #1
	b.lt	LBB53_4
; %bb.3:
	add	w8, w19, w19, lsl #1
	lsl	w2, w8, #3
Lloh2203:
	adrp	x1, _gState@PAGE+40
Lloh2204:
	add	x1, x1, _gState@PAGEOFF+40
	add	x0, sp, #304
	mov	w3, #1536                       ; =0x600
	bl	___memcpy_chk
LBB53_4:
Lloh2205:
	adrp	x8, _gState@PAGE+1
Lloh2206:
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
Ltmp1999:
Lloh2207:
	adrp	x0, _gLock@PAGE
Lloh2208:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp2000:
; %bb.5:
	adrp	x28, _gRingLayers@PAGE
	ldr	x8, [x28, _gRingLayers@PAGEOFF]
	cbnz	x8, LBB53_8
; %bb.6:
Lloh2209:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGE
Lloh2210:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.324@PAGEOFF]
Lloh2211:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.326@PAGE
Lloh2212:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.326@PAGEOFF]
Ltmp2001:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2002:
; %bb.7:
	ldr	x8, [x28, _gRingLayers@PAGEOFF]
	str	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp2004:
	mov	x0, x8
	bl	_objc_release
Ltmp2005:
LBB53_8:
Lloh2213:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.686@PAGE
Lloh2214:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.686@PAGEOFF]
Lloh2215:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.688@PAGE
Lloh2216:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.688@PAGEOFF]
	cbz	w20, LBB53_44
; %bb.9:
	adrp	x8, _gWindowShown@PAGE
	ldrb	w8, [x8, _gWindowShown@PAGEOFF]
	cbz	w8, LBB53_44
; %bb.10:
	tbz	w22, #0, LBB53_44
; %bb.11:
	adrp	x8, _gRingBroken@PAGE
	ldrb	w8, [x8, _gRingBroken@PAGEOFF]
	tbnz	w8, #0, LBB53_44
; %bb.12:
	cbz	w21, LBB53_44
; %bb.13:
Ltmp2006:
	bl	_objc_msgSend
Ltmp2007:
; %bb.14:
Lloh2217:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.686@PAGE
Lloh2218:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.686@PAGEOFF]
Lloh2219:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.690@PAGE
Lloh2220:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.690@PAGEOFF]
Ltmp2008:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2009:
; %bb.15:
Lloh2221:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.357@PAGE
Lloh2222:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.357@PAGEOFF]
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.694@PAGE
	cmp	w20, #1
	b.lt	LBB53_58
; %bb.16:
	mov	x22, #0                         ; =0x0
Lloh2223:
	adrp	x8, _gBounds@PAGE+16
Lloh2224:
	add	x8, x8, _gBounds@PAGEOFF+16
	fmov	d0, #1.00000000
	ldp	d2, d1, [x8]
	fcmp	d10, d0
	fcsel	d10, d10, d1, gt
Lloh2225:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.697@PAGE
Lloh2226:
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.697@PAGEOFF]
Lloh2227:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.699@PAGE
Lloh2228:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.699@PAGEOFF]
Lloh2229:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.701@PAGE
Lloh2230:
	ldr	x11, [x8, _OBJC_SELECTOR_REFERENCES_.701@PAGEOFF]
	fcmp	d11, d0
	fcsel	d11, d11, d2, gt
Lloh2231:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.340@PAGE
Lloh2232:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	stp	x8, x11, [sp, #16]              ; 16-byte Folded Spill
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.694@PAGEOFF]
	str	x8, [sp, #32]                   ; 8-byte Folded Spill
Lloh2233:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.704@PAGE
Lloh2234:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.704@PAGEOFF]
	stp	x8, x10, [sp, #88]              ; 16-byte Folded Spill
Lloh2235:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.706@PAGE
Lloh2236:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.706@PAGEOFF]
Lloh2237:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.708@PAGE
Lloh2238:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.708@PAGEOFF]
	stp	x8, x9, [sp, #72]               ; 16-byte Folded Spill
Lloh2239:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.710@PAGE
Lloh2240:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.710@PAGEOFF]
Lloh2241:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.712@PAGE
Lloh2242:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.712@PAGEOFF]
Lloh2243:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.714@PAGE
Lloh2244:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.714@PAGEOFF]
	stp	x8, x9, [sp, #56]               ; 16-byte Folded Spill
Lloh2245:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.716@PAGE
Lloh2246:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.716@PAGEOFF]
	str	x8, [sp, #48]                   ; 8-byte Folded Spill
Lloh2247:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.612@PAGE
	add	x9, sp, #304
	add	x23, x9, #16
Lloh2248:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.612@PAGEOFF]
LBB53_17:                               ; =>This Inner Loop Header: Depth=1
	ldp	d2, d3, [x23, #-16]
	str	d2, [sp, #176]
	str	d3, [sp, #112]
	ldr	w8, [sp, #108]                  ; 4-byte Folded Reload
	cmp	w8, #1
	b.ne	LBB53_19
; %bb.18:                               ;   in Loop: Header=BB53_17 Depth=1
Ltmp2011:
	add	x1, sp, #176
	add	x2, sp, #112
	ldr	w0, [sp, #44]                   ; 4-byte Folded Reload
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_natural_to_logical
Ltmp2012:
LBB53_19:                               ;   in Loop: Header=BB53_17 Depth=1
	ldr	d12, [x23]
	ldr	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp2014:
	mov	x1, x21
	bl	_objc_msgSend
Ltmp2015:
; %bb.20:                               ;   in Loop: Header=BB53_17 Depth=1
	cmp	x22, x0
	b.hs	LBB53_23
; %bb.21:                               ;   in Loop: Header=BB53_17 Depth=1
	ldr	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp2028:
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2029:
; %bb.22:                               ;   in Loop: Header=BB53_17 Depth=1
	mov	x25, x0
	b	LBB53_29
LBB53_23:                               ;   in Loop: Header=BB53_17 Depth=1
Lloh2249:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.695@PAGE
Lloh2250:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.695@PAGEOFF]
Ltmp2016:
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2017:
; %bb.24:                               ;   in Loop: Header=BB53_17 Depth=1
Ltmp2018:
	mov	x25, x0
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x1, x24
	mov.16b	v2, v11
	mov.16b	v3, v10
	bl	_objc_msgSend
Ltmp2019:
; %bb.25:                               ;   in Loop: Header=BB53_17 Depth=1
Lloh2251:
	adrp	x8, _gRoot@PAGE
Lloh2252:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp2020:
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2021:
; %bb.26:                               ;   in Loop: Header=BB53_17 Depth=1
Ltmp2022:
	mov	x27, x0
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	x2, x25
	bl	_objc_msgSend
Ltmp2023:
; %bb.27:                               ;   in Loop: Header=BB53_17 Depth=1
Ltmp2024:
	mov	x0, x27
	bl	_objc_release
Ltmp2025:
; %bb.28:                               ;   in Loop: Header=BB53_17 Depth=1
	ldr	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp2026:
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	x2, x25
	bl	_objc_msgSend
Ltmp2027:
LBB53_29:                               ;   in Loop: Header=BB53_17 Depth=1
Ltmp2030:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x25
	mov	x1, x24
	mov.16b	v2, v11
	mov.16b	v3, v10
	bl	_objc_msgSend
Ltmp2031:
; %bb.30:                               ;   in Loop: Header=BB53_17 Depth=1
Lloh2253:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.702@PAGE
Lloh2254:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.702@PAGEOFF]
	ldr	d0, [sp, #176]
	fsub	d0, d0, d12
	ldr	d1, [sp, #112]
	fsub	d1, d1, d12
	fadd	d2, d12, d12
Ltmp2033:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	mov.16b	v3, v2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2034:
; %bb.31:                               ;   in Loop: Header=BB53_17 Depth=1
Ltmp2035:
	mov	x27, x0
	bl	_objc_retainAutorelease
Ltmp2036:
; %bb.32:                               ;   in Loop: Header=BB53_17 Depth=1
Ltmp2037:
	mov	x0, x27
	ldr	x1, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2038:
; %bb.33:                               ;   in Loop: Header=BB53_17 Depth=1
Ltmp2039:
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2040:
; %bb.34:                               ;   in Loop: Header=BB53_17 Depth=1
Lloh2255:
	adrp	x8, _gClearColor@PAGE
Lloh2256:
	ldr	x0, [x8, _gClearColor@PAGEOFF]
Ltmp2041:
	mov	x1, x26
	bl	_objc_msgSend
Ltmp2042:
; %bb.35:                               ;   in Loop: Header=BB53_17 Depth=1
Ltmp2043:
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2044:
; %bb.36:                               ;   in Loop: Header=BB53_17 Depth=1
Lloh2257:
	adrp	x8, _gRingColor@PAGE
Lloh2258:
	ldr	x0, [x8, _gRingColor@PAGEOFF]
Ltmp2045:
	mov	x1, x26
	bl	_objc_msgSend
Ltmp2046:
; %bb.37:                               ;   in Loop: Header=BB53_17 Depth=1
Ltmp2047:
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2048:
; %bb.38:                               ;   in Loop: Header=BB53_17 Depth=1
Ltmp2049:
	fmov	d0, #2.00000000
	mov	x0, x25
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2050:
; %bb.39:                               ;   in Loop: Header=BB53_17 Depth=1
Ltmp2051:
	mov	x0, x25
	mov	x1, x20
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2052:
; %bb.40:                               ;   in Loop: Header=BB53_17 Depth=1
Ltmp2054:
	mov	x0, x27
	bl	_objc_release
Ltmp2055:
; %bb.41:                               ;   in Loop: Header=BB53_17 Depth=1
Ltmp2056:
	mov	x0, x25
	bl	_objc_release
Ltmp2057:
; %bb.42:                               ;   in Loop: Header=BB53_17 Depth=1
	add	x22, x22, #1
	add	x23, x23, #24
	cmp	x19, x22
	b.ne	LBB53_17
; %bb.43:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.694@PAGE
	b	LBB53_59
LBB53_44:
Ltmp2098:
	bl	_objc_msgSend
Ltmp2099:
; %bb.45:
Lloh2259:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.686@PAGE
Lloh2260:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.686@PAGEOFF]
Lloh2261:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.690@PAGE
Lloh2262:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.690@PAGEOFF]
Ltmp2100:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2101:
; %bb.46:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	ldr	x19, [x28, _gRingLayers@PAGEOFF]
	mov	x0, x19
	bl	_objc_retain
Lloh2263:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.446@PAGE
Lloh2264:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.446@PAGEOFF]
Ltmp2102:
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2103:
; %bb.47:
	mov	x21, x0
	cbz	x0, LBB53_56
; %bb.48:
	ldr	x8, [sp, #128]
	ldr	x23, [x8]
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.612@PAGE
LBB53_49:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB53_50 Depth 2
	mov	x25, #0                         ; =0x0
	ldr	x22, [x24, _OBJC_SELECTOR_REFERENCES_.612@PAGEOFF]
LBB53_50:                               ;   Parent Loop BB53_49 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	LBB53_52
; %bb.51:                               ;   in Loop: Header=BB53_50 Depth=2
Ltmp2105:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp2106:
LBB53_52:                               ;   in Loop: Header=BB53_50 Depth=2
	ldr	x8, [sp, #120]
	add	x8, x8, x25, lsl #3
	ldr	x0, [x8]
Ltmp2107:
	mov	x1, x22
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2108:
; %bb.53:                               ;   in Loop: Header=BB53_50 Depth=2
	add	x25, x25, #1
	cmp	x21, x25
	b.ne	LBB53_50
; %bb.54:                               ;   in Loop: Header=BB53_49 Depth=1
Ltmp2110:
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2111:
; %bb.55:                               ;   in Loop: Header=BB53_49 Depth=1
	mov	x21, x0
	cbnz	x0, LBB53_49
LBB53_56:
Ltmp2113:
	mov	x0, x19
	bl	_objc_release
Ltmp2114:
; %bb.57:
Lloh2265:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.686@PAGE
Lloh2266:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.686@PAGEOFF]
Lloh2267:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.692@PAGE
Lloh2268:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.692@PAGEOFF]
Ltmp2115:
	bl	_objc_msgSend
Ltmp2116:
	b	LBB53_68
LBB53_58:
	mov	x19, #0                         ; =0x0
LBB53_59:
	ldr	x20, [x9, _OBJC_SELECTOR_REFERENCES_.694@PAGEOFF]
Lloh2269:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.612@PAGE
Lloh2270:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.612@PAGEOFF]
LBB53_60:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp2058:
	mov	x1, x21
	bl	_objc_msgSend
Ltmp2059:
; %bb.61:                               ;   in Loop: Header=BB53_60 Depth=1
	cmp	x19, x0
	b.hs	LBB53_66
; %bb.62:                               ;   in Loop: Header=BB53_60 Depth=1
	ldr	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp2066:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2067:
; %bb.63:                               ;   in Loop: Header=BB53_60 Depth=1
Ltmp2068:
	mov	x23, x0
	mov	x1, x22
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2069:
; %bb.64:                               ;   in Loop: Header=BB53_60 Depth=1
Ltmp2096:
	mov	x0, x23
	bl	_objc_release
Ltmp2097:
; %bb.65:                               ;   in Loop: Header=BB53_60 Depth=1
	add	x19, x19, #1
	b	LBB53_60
LBB53_66:
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.686@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.686@PAGEOFF]
Lloh2271:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.692@PAGE
Lloh2272:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.692@PAGEOFF]
Ltmp2060:
	bl	_objc_msgSend
Ltmp2061:
; %bb.67:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.686@PAGEOFF]
Lloh2273:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.718@PAGE
Lloh2274:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.718@PAGEOFF]
Ltmp2063:
	bl	_objc_msgSend
Ltmp2064:
LBB53_68:
	ldur	x8, [x29, #-144]
Lloh2275:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2276:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2277:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB53_70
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
LBB53_70:
	bl	___stack_chk_fail
LBB53_71:
Ltmp2065:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB53_79
	b	LBB53_115
LBB53_72:
Ltmp2062:
	b	LBB53_78
LBB53_73:
Ltmp2104:
	b	LBB53_113
LBB53_74:
Ltmp2010:
	b	LBB53_78
LBB53_75:
Ltmp2117:
	mov	x21, x1
	mov	x20, x0
	b	LBB53_114
LBB53_76:
Ltmp2003:
	mov	x20, x0
	cbnz	w1, LBB53_117
	b	LBB53_125
LBB53_77:
Ltmp2013:
LBB53_78:
	mov	x20, x0
LBB53_79:
	mov	x21, x1
	b	LBB53_85
LBB53_80:
Ltmp2112:
	b	LBB53_113
LBB53_81:
Ltmp2070:
	b	LBB53_84
LBB53_82:
Ltmp2032:
	b	LBB53_84
LBB53_83:
Ltmp2053:
LBB53_84:
	mov	x21, x1
	mov	x20, x0
LBB53_85:
	cmp	w21, #1
	b.ne	LBB53_116
; %bb.86:
	mov	w24, #1                         ; =0x1
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2278:
	adrp	x8, _gRingBroken@PAGE
	strb	w24, [x8, _gRingBroken@PAGEOFF]
Lloh2279:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2280:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2281:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh2282:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp2071:
	str	x19, [sp]
Lloh2283:
	adrp	x2, l__unnamed_cfstring_.721@PAGE
Lloh2284:
	add	x2, x2, l__unnamed_cfstring_.721@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2072:
; %bb.87:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
Ltmp2073:
	mov	x0, x8
	bl	_objc_release
Ltmp2074:
; %bb.88:
Ltmp2075:
	str	x19, [sp]
Lloh2285:
	adrp	x0, l__unnamed_cfstring_.724@PAGE
Lloh2286:
	add	x0, x0, l__unnamed_cfstring_.724@PAGEOFF
	bl	_rl_log
Ltmp2076:
; %bb.89:
Lloh2287:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.686@PAGE
Lloh2288:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.686@PAGEOFF]
Lloh2289:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.692@PAGE
Lloh2290:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.692@PAGEOFF]
Ltmp2078:
	bl	_objc_msgSend
Ltmp2079:
LBB53_90:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	ldr	x20, [x28, _gRingLayers@PAGEOFF]
	mov	x0, x20
	bl	_objc_retain
Lloh2291:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.446@PAGE
Lloh2292:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.446@PAGEOFF]
Ltmp2081:
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2082:
; %bb.91:
	mov	x22, x0
	cbz	x0, LBB53_100
; %bb.92:
	ldr	x8, [sp, #128]
	ldr	x25, [x8]
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.612@PAGE
LBB53_93:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB53_94 Depth 2
	mov	x27, #0                         ; =0x0
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_.612@PAGEOFF]
LBB53_94:                               ;   Parent Loop BB53_93 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	LBB53_96
; %bb.95:                               ;   in Loop: Header=BB53_94 Depth=2
Ltmp2084:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp2085:
LBB53_96:                               ;   in Loop: Header=BB53_94 Depth=2
	ldr	x8, [sp, #120]
	add	x8, x8, x27, lsl #3
	ldr	x0, [x8]
Ltmp2086:
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2087:
; %bb.97:                               ;   in Loop: Header=BB53_94 Depth=2
	add	x27, x27, #1
	cmp	x22, x27
	b.ne	LBB53_94
; %bb.98:                               ;   in Loop: Header=BB53_93 Depth=1
Ltmp2089:
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2090:
; %bb.99:                               ;   in Loop: Header=BB53_93 Depth=1
	mov	x22, x0
	cbnz	x0, LBB53_93
LBB53_100:
Ltmp2092:
	mov	x0, x20
	bl	_objc_release
Ltmp2093:
LBB53_101:
Ltmp2094:
	mov	x0, x19
	bl	_objc_release
Ltmp2095:
	b	LBB53_122
LBB53_102:
Ltmp2083:
	b	LBB53_109
LBB53_103:
Ltmp2080:
	mov	x20, x0
	cmp	w1, w24
	b.ne	LBB53_106
; %bb.104:
	mov	x0, x20
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB53_90
LBB53_105:
Ltmp2077:
	mov	x20, x0
LBB53_106:
	mov	x21, x1
	b	LBB53_111
LBB53_107:
Ltmp2091:
	b	LBB53_109
LBB53_108:
Ltmp2088:
LBB53_109:
	mov	x20, x0
	mov	x21, x1
	cmp	w1, w24
	b.ne	LBB53_111
; %bb.110:
	mov	x0, x20
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB53_101
LBB53_111:
	bl	_objc_end_catch
	b	LBB53_116
LBB53_112:
Ltmp2109:
LBB53_113:
	mov	x20, x0
	mov	x21, x1
LBB53_114:
	cmp	w21, #1
	b.ne	LBB53_116
LBB53_115:
	mov	x0, x20
	bl	_objc_begin_catch
	b	LBB53_122
LBB53_116:
	mov	x1, x21
LBB53_117:
	cmp	w1, #1
	b.ne	LBB53_125
; %bb.118:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2293:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh2294:
	adrp	x8, _gRingBroken@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gRingBroken@PAGEOFF]
Lloh2295:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2296:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2297:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh2298:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp2118:
	str	x19, [sp]
Lloh2299:
	adrp	x2, l__unnamed_cfstring_.682@PAGE
Lloh2300:
	add	x2, x2, l__unnamed_cfstring_.682@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2119:
; %bb.119:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
Ltmp2120:
	mov	x0, x8
	bl	_objc_release
Ltmp2121:
; %bb.120:
Ltmp2122:
	str	x19, [sp]
Lloh2301:
	adrp	x0, l__unnamed_cfstring_.685@PAGE
Lloh2302:
	add	x0, x0, l__unnamed_cfstring_.685@PAGEOFF
	bl	_rl_log
Ltmp2123:
; %bb.121:
Ltmp2125:
	mov	x0, x19
	bl	_objc_release
Ltmp2126:
LBB53_122:
	bl	_objc_end_catch
	b	LBB53_68
LBB53_123:
Ltmp2124:
	mov	x20, x0
	bl	_objc_end_catch
	b	LBB53_125
LBB53_124:
Ltmp2127:
	mov	x20, x0
LBB53_125:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh2197, Lloh2198
	.loh AdrpAdrp	Lloh2196, Lloh2197
	.loh AdrpLdrGotLdr	Lloh2193, Lloh2194, Lloh2195
	.loh AdrpAdd	Lloh2199, Lloh2200
	.loh AdrpLdr	Lloh2201, Lloh2202
	.loh AdrpAdd	Lloh2203, Lloh2204
	.loh AdrpAdd	Lloh2207, Lloh2208
	.loh AdrpAdd	Lloh2205, Lloh2206
	.loh AdrpLdr	Lloh2211, Lloh2212
	.loh AdrpAdrp	Lloh2209, Lloh2211
	.loh AdrpLdr	Lloh2209, Lloh2210
	.loh AdrpLdr	Lloh2215, Lloh2216
	.loh AdrpAdrp	Lloh2213, Lloh2215
	.loh AdrpLdr	Lloh2213, Lloh2214
	.loh AdrpLdr	Lloh2219, Lloh2220
	.loh AdrpAdrp	Lloh2217, Lloh2219
	.loh AdrpLdr	Lloh2217, Lloh2218
	.loh AdrpLdr	Lloh2221, Lloh2222
	.loh AdrpLdr	Lloh2247, Lloh2248
	.loh AdrpLdr	Lloh2245, Lloh2246
	.loh AdrpLdr	Lloh2243, Lloh2244
	.loh AdrpAdrp	Lloh2241, Lloh2243
	.loh AdrpLdr	Lloh2241, Lloh2242
	.loh AdrpAdrp	Lloh2239, Lloh2241
	.loh AdrpLdr	Lloh2239, Lloh2240
	.loh AdrpLdr	Lloh2237, Lloh2238
	.loh AdrpAdrp	Lloh2235, Lloh2237
	.loh AdrpLdr	Lloh2235, Lloh2236
	.loh AdrpLdr	Lloh2233, Lloh2234
	.loh AdrpLdr	Lloh2231, Lloh2232
	.loh AdrpAdrp	Lloh2229, Lloh2231
	.loh AdrpLdr	Lloh2229, Lloh2230
	.loh AdrpAdrp	Lloh2227, Lloh2229
	.loh AdrpLdr	Lloh2227, Lloh2228
	.loh AdrpAdrp	Lloh2225, Lloh2227
	.loh AdrpLdr	Lloh2225, Lloh2226
	.loh AdrpAdd	Lloh2223, Lloh2224
	.loh AdrpLdr	Lloh2249, Lloh2250
	.loh AdrpLdr	Lloh2251, Lloh2252
	.loh AdrpLdr	Lloh2253, Lloh2254
	.loh AdrpLdr	Lloh2255, Lloh2256
	.loh AdrpLdr	Lloh2257, Lloh2258
	.loh AdrpLdr	Lloh2261, Lloh2262
	.loh AdrpAdrp	Lloh2259, Lloh2261
	.loh AdrpLdr	Lloh2259, Lloh2260
	.loh AdrpLdr	Lloh2263, Lloh2264
	.loh AdrpLdr	Lloh2267, Lloh2268
	.loh AdrpAdrp	Lloh2265, Lloh2267
	.loh AdrpLdr	Lloh2265, Lloh2266
	.loh AdrpLdr	Lloh2269, Lloh2270
	.loh AdrpLdr	Lloh2271, Lloh2272
	.loh AdrpLdr	Lloh2273, Lloh2274
	.loh AdrpLdrGotLdr	Lloh2275, Lloh2276, Lloh2277
	.loh AdrpAdd	Lloh2283, Lloh2284
	.loh AdrpLdr	Lloh2281, Lloh2282
	.loh AdrpAdrp	Lloh2279, Lloh2281
	.loh AdrpLdr	Lloh2279, Lloh2280
	.loh AdrpAdrp	Lloh2278, Lloh2279
	.loh AdrpAdd	Lloh2285, Lloh2286
	.loh AdrpLdr	Lloh2289, Lloh2290
	.loh AdrpAdrp	Lloh2287, Lloh2289
	.loh AdrpLdr	Lloh2287, Lloh2288
	.loh AdrpLdr	Lloh2291, Lloh2292
	.loh AdrpAdd	Lloh2299, Lloh2300
	.loh AdrpLdr	Lloh2297, Lloh2298
	.loh AdrpAdrp	Lloh2295, Lloh2297
	.loh AdrpLdr	Lloh2295, Lloh2296
	.loh AdrpAdrp	Lloh2294, Lloh2295
	.loh AdrpAdrp	Lloh2293, Lloh2294
	.loh AdrpAdd	Lloh2301, Lloh2302
Lfunc_end38:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table53:
Lexception38:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase38-Lttbaseref38
Lttbaseref38:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end38-Lcst_begin38
Lcst_begin38:
	.uleb128 Ltmp1997-Lfunc_begin38         ; >> Call Site 1 <<
	.uleb128 Ltmp2002-Ltmp1997              ;   Call between Ltmp1997 and Ltmp2002
	.uleb128 Ltmp2003-Lfunc_begin38         ;     jumps to Ltmp2003
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2004-Lfunc_begin38         ; >> Call Site 2 <<
	.uleb128 Ltmp2005-Ltmp2004              ;   Call between Ltmp2004 and Ltmp2005
	.uleb128 Ltmp2127-Lfunc_begin38         ;     jumps to Ltmp2127
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2006-Lfunc_begin38         ; >> Call Site 3 <<
	.uleb128 Ltmp2009-Ltmp2006              ;   Call between Ltmp2006 and Ltmp2009
	.uleb128 Ltmp2010-Lfunc_begin38         ;     jumps to Ltmp2010
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2011-Lfunc_begin38         ; >> Call Site 4 <<
	.uleb128 Ltmp2012-Ltmp2011              ;   Call between Ltmp2011 and Ltmp2012
	.uleb128 Ltmp2013-Lfunc_begin38         ;     jumps to Ltmp2013
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2014-Lfunc_begin38         ; >> Call Site 5 <<
	.uleb128 Ltmp2023-Ltmp2014              ;   Call between Ltmp2014 and Ltmp2023
	.uleb128 Ltmp2032-Lfunc_begin38         ;     jumps to Ltmp2032
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2024-Lfunc_begin38         ; >> Call Site 6 <<
	.uleb128 Ltmp2025-Ltmp2024              ;   Call between Ltmp2024 and Ltmp2025
	.uleb128 Ltmp2127-Lfunc_begin38         ;     jumps to Ltmp2127
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2026-Lfunc_begin38         ; >> Call Site 7 <<
	.uleb128 Ltmp2031-Ltmp2026              ;   Call between Ltmp2026 and Ltmp2031
	.uleb128 Ltmp2032-Lfunc_begin38         ;     jumps to Ltmp2032
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2033-Lfunc_begin38         ; >> Call Site 8 <<
	.uleb128 Ltmp2034-Ltmp2033              ;   Call between Ltmp2033 and Ltmp2034
	.uleb128 Ltmp2053-Lfunc_begin38         ;     jumps to Ltmp2053
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2035-Lfunc_begin38         ; >> Call Site 9 <<
	.uleb128 Ltmp2036-Ltmp2035              ;   Call between Ltmp2035 and Ltmp2036
	.uleb128 Ltmp2127-Lfunc_begin38         ;     jumps to Ltmp2127
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2037-Lfunc_begin38         ; >> Call Site 10 <<
	.uleb128 Ltmp2052-Ltmp2037              ;   Call between Ltmp2037 and Ltmp2052
	.uleb128 Ltmp2053-Lfunc_begin38         ;     jumps to Ltmp2053
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2054-Lfunc_begin38         ; >> Call Site 11 <<
	.uleb128 Ltmp2057-Ltmp2054              ;   Call between Ltmp2054 and Ltmp2057
	.uleb128 Ltmp2127-Lfunc_begin38         ;     jumps to Ltmp2127
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2098-Lfunc_begin38         ; >> Call Site 12 <<
	.uleb128 Ltmp2101-Ltmp2098              ;   Call between Ltmp2098 and Ltmp2101
	.uleb128 Ltmp2117-Lfunc_begin38         ;     jumps to Ltmp2117
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2101-Lfunc_begin38         ; >> Call Site 13 <<
	.uleb128 Ltmp2102-Ltmp2101              ;   Call between Ltmp2101 and Ltmp2102
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2102-Lfunc_begin38         ; >> Call Site 14 <<
	.uleb128 Ltmp2103-Ltmp2102              ;   Call between Ltmp2102 and Ltmp2103
	.uleb128 Ltmp2104-Lfunc_begin38         ;     jumps to Ltmp2104
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2105-Lfunc_begin38         ; >> Call Site 15 <<
	.uleb128 Ltmp2108-Ltmp2105              ;   Call between Ltmp2105 and Ltmp2108
	.uleb128 Ltmp2109-Lfunc_begin38         ;     jumps to Ltmp2109
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2110-Lfunc_begin38         ; >> Call Site 16 <<
	.uleb128 Ltmp2111-Ltmp2110              ;   Call between Ltmp2110 and Ltmp2111
	.uleb128 Ltmp2112-Lfunc_begin38         ;     jumps to Ltmp2112
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2113-Lfunc_begin38         ; >> Call Site 17 <<
	.uleb128 Ltmp2114-Ltmp2113              ;   Call between Ltmp2113 and Ltmp2114
	.uleb128 Ltmp2127-Lfunc_begin38         ;     jumps to Ltmp2127
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2115-Lfunc_begin38         ; >> Call Site 18 <<
	.uleb128 Ltmp2116-Ltmp2115              ;   Call between Ltmp2115 and Ltmp2116
	.uleb128 Ltmp2117-Lfunc_begin38         ;     jumps to Ltmp2117
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2058-Lfunc_begin38         ; >> Call Site 19 <<
	.uleb128 Ltmp2069-Ltmp2058              ;   Call between Ltmp2058 and Ltmp2069
	.uleb128 Ltmp2070-Lfunc_begin38         ;     jumps to Ltmp2070
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2096-Lfunc_begin38         ; >> Call Site 20 <<
	.uleb128 Ltmp2097-Ltmp2096              ;   Call between Ltmp2096 and Ltmp2097
	.uleb128 Ltmp2127-Lfunc_begin38         ;     jumps to Ltmp2127
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2060-Lfunc_begin38         ; >> Call Site 21 <<
	.uleb128 Ltmp2061-Ltmp2060              ;   Call between Ltmp2060 and Ltmp2061
	.uleb128 Ltmp2062-Lfunc_begin38         ;     jumps to Ltmp2062
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2063-Lfunc_begin38         ; >> Call Site 22 <<
	.uleb128 Ltmp2064-Ltmp2063              ;   Call between Ltmp2063 and Ltmp2064
	.uleb128 Ltmp2065-Lfunc_begin38         ;     jumps to Ltmp2065
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2064-Lfunc_begin38         ; >> Call Site 23 <<
	.uleb128 Ltmp2071-Ltmp2064              ;   Call between Ltmp2064 and Ltmp2071
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2071-Lfunc_begin38         ; >> Call Site 24 <<
	.uleb128 Ltmp2072-Ltmp2071              ;   Call between Ltmp2071 and Ltmp2072
	.uleb128 Ltmp2077-Lfunc_begin38         ;     jumps to Ltmp2077
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2073-Lfunc_begin38         ; >> Call Site 25 <<
	.uleb128 Ltmp2074-Ltmp2073              ;   Call between Ltmp2073 and Ltmp2074
	.uleb128 Ltmp2127-Lfunc_begin38         ;     jumps to Ltmp2127
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2075-Lfunc_begin38         ; >> Call Site 26 <<
	.uleb128 Ltmp2076-Ltmp2075              ;   Call between Ltmp2075 and Ltmp2076
	.uleb128 Ltmp2077-Lfunc_begin38         ;     jumps to Ltmp2077
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2078-Lfunc_begin38         ; >> Call Site 27 <<
	.uleb128 Ltmp2079-Ltmp2078              ;   Call between Ltmp2078 and Ltmp2079
	.uleb128 Ltmp2080-Lfunc_begin38         ;     jumps to Ltmp2080
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2079-Lfunc_begin38         ; >> Call Site 28 <<
	.uleb128 Ltmp2081-Ltmp2079              ;   Call between Ltmp2079 and Ltmp2081
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2081-Lfunc_begin38         ; >> Call Site 29 <<
	.uleb128 Ltmp2082-Ltmp2081              ;   Call between Ltmp2081 and Ltmp2082
	.uleb128 Ltmp2083-Lfunc_begin38         ;     jumps to Ltmp2083
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2084-Lfunc_begin38         ; >> Call Site 30 <<
	.uleb128 Ltmp2087-Ltmp2084              ;   Call between Ltmp2084 and Ltmp2087
	.uleb128 Ltmp2088-Lfunc_begin38         ;     jumps to Ltmp2088
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2089-Lfunc_begin38         ; >> Call Site 31 <<
	.uleb128 Ltmp2090-Ltmp2089              ;   Call between Ltmp2089 and Ltmp2090
	.uleb128 Ltmp2091-Lfunc_begin38         ;     jumps to Ltmp2091
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2092-Lfunc_begin38         ; >> Call Site 32 <<
	.uleb128 Ltmp2095-Ltmp2092              ;   Call between Ltmp2092 and Ltmp2095
	.uleb128 Ltmp2127-Lfunc_begin38         ;     jumps to Ltmp2127
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2095-Lfunc_begin38         ; >> Call Site 33 <<
	.uleb128 Ltmp2118-Ltmp2095              ;   Call between Ltmp2095 and Ltmp2118
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2118-Lfunc_begin38         ; >> Call Site 34 <<
	.uleb128 Ltmp2119-Ltmp2118              ;   Call between Ltmp2118 and Ltmp2119
	.uleb128 Ltmp2124-Lfunc_begin38         ;     jumps to Ltmp2124
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2120-Lfunc_begin38         ; >> Call Site 35 <<
	.uleb128 Ltmp2121-Ltmp2120              ;   Call between Ltmp2120 and Ltmp2121
	.uleb128 Ltmp2127-Lfunc_begin38         ;     jumps to Ltmp2127
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2122-Lfunc_begin38         ; >> Call Site 36 <<
	.uleb128 Ltmp2123-Ltmp2122              ;   Call between Ltmp2122 and Ltmp2123
	.uleb128 Ltmp2124-Lfunc_begin38         ;     jumps to Ltmp2124
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2125-Lfunc_begin38         ; >> Call Site 37 <<
	.uleb128 Ltmp2126-Ltmp2125              ;   Call between Ltmp2125 and Ltmp2126
	.uleb128 Ltmp2127-Lfunc_begin38         ;     jumps to Ltmp2127
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2126-Lfunc_begin38         ; >> Call Site 38 <<
	.uleb128 Lfunc_end38-Ltmp2126           ;   Call between Ltmp2126 and Lfunc_end38
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end38:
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
Ltmp2264:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2264
Lttbase38:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_send_event_hook
_tg_send_event_hook:                    ; @tg_send_event_hook
Lfunc_begin39:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception39
; %bb.0:
	pacibsp
	sub	sp, sp, #352
	stp	d9, d8, [sp, #240]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #256]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #272]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #288]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #304]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #320]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #336]            ; 16-byte Folded Spill
	add	x29, sp, #336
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
	mov	x20, x2
	mov	x21, x1
Lloh2303:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2304:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2305:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
	bl	_objc_retain
	mov	x0, x20
	bl	_objc_retain
Lloh2306:
	adrp	x8, _gSendEventActive@PAGE
Lloh2307:
	add	x8, x8, _gSendEventActive@PAGEOFF
	ldar	w8, [x8]
	cbz	x20, LBB54_4
; %bb.1:
	cbz	w8, LBB54_4
; %bb.2:
Lloh2308:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.776@PAGE
Lloh2309:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.776@PAGEOFF]
Ltmp2128:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp2129:
; %bb.3:
	cbz	x0, LBB54_6
LBB54_4:
Lloh2310:
	adrp	x8, _gSendEventOrigFn@PAGE
Lloh2311:
	ldr	x8, [x8, _gSendEventOrigFn@PAGEOFF]
	cbz	x8, LBB54_44
; %bb.5:
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	mov	x1, x21
	mov	x2, x20
	blraaz	x8
	b	LBB54_44
LBB54_6:
Lloh2312:
	adrp	x21, _gLock@PAGE
Lloh2313:
	add	x21, x21, _gLock@PAGEOFF
	mov	x0, x21
	bl	_pthread_mutex_lock
	adrp	x8, _gState@PAGE+2528
	ldr	d0, [x8, _gState@PAGEOFF+2528]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2528]
	mov	x0, x21
	bl	_pthread_mutex_unlock
	mov	x0, x20
	bl	_objc_retain
Lloh2314:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.778@PAGE
Lloh2315:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.778@PAGEOFF]
Ltmp2131:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2132:
; %bb.7:
	cbz	x0, LBB54_41
; %bb.8:
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
Lloh2316:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.552@PAGE
Lloh2317:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.552@PAGEOFF]
Ltmp2134:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp2135:
; %bb.9:
Ltmp2136:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp2137:
; %bb.10:
	tbz	w0, #0, LBB54_13
; %bb.11:
Lloh2318:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.780@PAGE
Lloh2319:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.780@PAGEOFF]
Ltmp2142:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2143:
; %bb.12:
	mov	x22, x0
	cbnz	x0, LBB54_17
	b	LBB54_36
LBB54_13:
Lloh2320:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.444@PAGE
Lloh2321:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.444@PAGEOFF]
Ltmp2138:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp2139:
; %bb.14:
Ltmp2140:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp2141:
; %bb.15:
	tbz	w0, #0, LBB54_36
; %bb.16:
	ldr	x22, [sp, #8]                   ; 8-byte Folded Reload
	mov	x0, x22
	bl	_objc_retain
LBB54_17:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	mov	x0, x22
	bl	_objc_retain
Lloh2322:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.446@PAGE
Lloh2323:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.446@PAGEOFF]
Ltmp2144:
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2145:
; %bb.18:
	mov	x24, x0
	cbz	x0, LBB54_34
; %bb.19:
	ldr	x8, [sp, #48]
	ldr	x28, [x8]
Lloh2324:
	adrp	x25, _gLock@PAGE
Lloh2325:
	add	x25, x25, _gLock@PAGEOFF
	adrp	x21, _gState@PAGE+2416
	fmov	d8, #1.00000000
LBB54_20:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB54_21 Depth 2
	mov	x19, #0                         ; =0x0
Lloh2326:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.782@PAGE
Lloh2327:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.782@PAGEOFF]
LBB54_21:                               ;   Parent Loop BB54_20 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB54_23
; %bb.22:                               ;   in Loop: Header=BB54_21 Depth=2
Ltmp2146:
	mov	x0, x22
	bl	_objc_enumerationMutation
Ltmp2147:
LBB54_23:                               ;   in Loop: Header=BB54_21 Depth=2
	ldr	x8, [sp, #40]
	add	x8, x8, x19, lsl #3
	ldr	x27, [x8]
	mov	x0, x27
	bl	_objc_retain
Ltmp2149:
	mov	x0, x27
	mov	x1, x26
	bl	_objc_msgSend
Ltmp2150:
; %bb.24:                               ;   in Loop: Header=BB54_21 Depth=2
	cbnz	x0, LBB54_30
; %bb.25:                               ;   in Loop: Header=BB54_21 Depth=2
	strb	wzr, [sp, #31]
Ltmp2152:
	add	x1, sp, #31
	mov	x0, x27
	bl	_tg_touch_window_point
Ltmp2153:
; %bb.26:                               ;   in Loop: Header=BB54_21 Depth=2
	ldrb	w8, [sp, #31]
	tbz	w8, #0, LBB54_28
; %bb.27:                               ;   in Loop: Header=BB54_21 Depth=2
Ltmp2158:
	mov	w0, #3                          ; =0x3
	bl	_tg_record_window_point
Ltmp2159:
	b	LBB54_30
LBB54_28:                               ;   in Loop: Header=BB54_21 Depth=2
Ltmp2154:
	mov	x0, x25
	bl	_pthread_mutex_lock
Ltmp2155:
; %bb.29:                               ;   in Loop: Header=BB54_21 Depth=2
	ldr	d0, [x21, _gState@PAGEOFF+2416]
	fadd	d0, d0, d8
	str	d0, [x21, _gState@PAGEOFF+2416]
Ltmp2156:
	mov	x0, x25
	bl	_pthread_mutex_unlock
Ltmp2157:
LBB54_30:                               ;   in Loop: Header=BB54_21 Depth=2
Ltmp2161:
	mov	x0, x27
	bl	_objc_release
Ltmp2162:
; %bb.31:                               ;   in Loop: Header=BB54_21 Depth=2
	add	x19, x19, #1
	cmp	x24, x19
	b.ne	LBB54_21
; %bb.32:                               ;   in Loop: Header=BB54_20 Depth=1
Ltmp2163:
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2164:
; %bb.33:                               ;   in Loop: Header=BB54_20 Depth=1
	mov	x24, x0
	cbnz	x0, LBB54_20
LBB54_34:
Ltmp2166:
	mov	x0, x22
	bl	_objc_release
Ltmp2167:
; %bb.35:
Ltmp2168:
	mov	x0, x22
	bl	_objc_release
Ltmp2169:
	b	LBB54_38
LBB54_36:
Ltmp2170:
Lloh2328:
	adrp	x0, _gLock@PAGE
Lloh2329:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp2171:
; %bb.37:
	adrp	x8, _gState@PAGE+2416
	ldr	d0, [x8, _gState@PAGEOFF+2416]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2416]
Ltmp2172:
Lloh2330:
	adrp	x0, _gLock@PAGE
Lloh2331:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp2173:
LBB54_38:
Ltmp2174:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp2175:
	b	LBB54_43
LBB54_39:
Ltmp2133:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB54_59
; %bb.40:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB54_41:
Ltmp2176:
Lloh2332:
	adrp	x0, _gLock@PAGE
Lloh2333:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp2177:
; %bb.42:
	adrp	x8, _gState@PAGE+2416
	ldr	d0, [x8, _gState@PAGEOFF+2416]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2416]
Ltmp2178:
Lloh2334:
	adrp	x0, _gLock@PAGE
Lloh2335:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp2179:
LBB54_43:
Ltmp2188:
	mov	x0, x20
	bl	_objc_release
Ltmp2189:
LBB54_44:
Ltmp2190:
	mov	x0, x20
	bl	_objc_release
Ltmp2191:
; %bb.45:
Ltmp2192:
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp2193:
; %bb.46:
	ldur	x8, [x29, #-112]
Lloh2336:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2337:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2338:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB54_48
; %bb.47:
	ldp	x29, x30, [sp, #336]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #320]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #304]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #288]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #272]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #256]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #240]              ; 16-byte Folded Reload
	add	sp, sp, #352
	retab
LBB54_48:
	bl	___stack_chk_fail
LBB54_49:
Ltmp2130:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB54_66
; %bb.50:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB54_4
LBB54_51:
Ltmp2180:
	b	LBB54_54
LBB54_52:
Ltmp2165:
	b	LBB54_54
LBB54_53:
Ltmp2148:
LBB54_54:
	mov	x23, x0
	b	LBB54_59
LBB54_55:
Ltmp2160:
	b	LBB54_57
LBB54_56:
Ltmp2151:
LBB54_57:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB54_59
; %bb.58:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB54_34
LBB54_59:
	cmp	w1, #1
	b.ne	LBB54_66
; %bb.60:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x21, x0
	bl	_objc_retain
Ltmp2181:
Lloh2339:
	adrp	x0, _gLock@PAGE
Lloh2340:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp2182:
; %bb.61:
	adrp	x8, _gState@PAGE+2416
	ldr	d0, [x8, _gState@PAGEOFF+2416]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2416]
Ltmp2183:
Lloh2341:
	adrp	x0, _gLock@PAGE
Lloh2342:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp2184:
; %bb.62:
Ltmp2186:
	mov	x0, x21
	bl	_objc_release
Ltmp2187:
; %bb.63:
	bl	_objc_end_catch
	b	LBB54_44
LBB54_64:
Ltmp2185:
	mov	x23, x0
	bl	_objc_end_catch
	b	LBB54_66
LBB54_65:
Ltmp2194:
	mov	x23, x0
LBB54_66:
	mov	x0, x23
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2306, Lloh2307
	.loh AdrpLdrGotLdr	Lloh2303, Lloh2304, Lloh2305
	.loh AdrpLdr	Lloh2308, Lloh2309
	.loh AdrpLdr	Lloh2310, Lloh2311
	.loh AdrpLdr	Lloh2314, Lloh2315
	.loh AdrpAdd	Lloh2312, Lloh2313
	.loh AdrpLdr	Lloh2316, Lloh2317
	.loh AdrpLdr	Lloh2318, Lloh2319
	.loh AdrpLdr	Lloh2320, Lloh2321
	.loh AdrpLdr	Lloh2322, Lloh2323
	.loh AdrpAdd	Lloh2324, Lloh2325
	.loh AdrpLdr	Lloh2326, Lloh2327
	.loh AdrpAdd	Lloh2328, Lloh2329
	.loh AdrpAdd	Lloh2330, Lloh2331
	.loh AdrpAdd	Lloh2332, Lloh2333
	.loh AdrpAdd	Lloh2334, Lloh2335
	.loh AdrpLdrGotLdr	Lloh2336, Lloh2337, Lloh2338
	.loh AdrpAdd	Lloh2339, Lloh2340
	.loh AdrpAdd	Lloh2341, Lloh2342
Lfunc_end39:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table54:
Lexception39:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase39-Lttbaseref39
Lttbaseref39:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end39-Lcst_begin39
Lcst_begin39:
	.uleb128 Lfunc_begin39-Lfunc_begin39    ; >> Call Site 1 <<
	.uleb128 Ltmp2128-Lfunc_begin39         ;   Call between Lfunc_begin39 and Ltmp2128
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2128-Lfunc_begin39         ; >> Call Site 2 <<
	.uleb128 Ltmp2129-Ltmp2128              ;   Call between Ltmp2128 and Ltmp2129
	.uleb128 Ltmp2130-Lfunc_begin39         ;     jumps to Ltmp2130
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2129-Lfunc_begin39         ; >> Call Site 3 <<
	.uleb128 Ltmp2131-Ltmp2129              ;   Call between Ltmp2129 and Ltmp2131
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2131-Lfunc_begin39         ; >> Call Site 4 <<
	.uleb128 Ltmp2132-Ltmp2131              ;   Call between Ltmp2131 and Ltmp2132
	.uleb128 Ltmp2133-Lfunc_begin39         ;     jumps to Ltmp2133
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2134-Lfunc_begin39         ; >> Call Site 5 <<
	.uleb128 Ltmp2141-Ltmp2134              ;   Call between Ltmp2134 and Ltmp2141
	.uleb128 Ltmp2180-Lfunc_begin39         ;     jumps to Ltmp2180
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2141-Lfunc_begin39         ; >> Call Site 6 <<
	.uleb128 Ltmp2144-Ltmp2141              ;   Call between Ltmp2141 and Ltmp2144
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2144-Lfunc_begin39         ; >> Call Site 7 <<
	.uleb128 Ltmp2145-Ltmp2144              ;   Call between Ltmp2144 and Ltmp2145
	.uleb128 Ltmp2180-Lfunc_begin39         ;     jumps to Ltmp2180
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2146-Lfunc_begin39         ; >> Call Site 8 <<
	.uleb128 Ltmp2147-Ltmp2146              ;   Call between Ltmp2146 and Ltmp2147
	.uleb128 Ltmp2148-Lfunc_begin39         ;     jumps to Ltmp2148
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2147-Lfunc_begin39         ; >> Call Site 9 <<
	.uleb128 Ltmp2149-Ltmp2147              ;   Call between Ltmp2147 and Ltmp2149
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2149-Lfunc_begin39         ; >> Call Site 10 <<
	.uleb128 Ltmp2150-Ltmp2149              ;   Call between Ltmp2149 and Ltmp2150
	.uleb128 Ltmp2151-Lfunc_begin39         ;     jumps to Ltmp2151
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2152-Lfunc_begin39         ; >> Call Site 11 <<
	.uleb128 Ltmp2157-Ltmp2152              ;   Call between Ltmp2152 and Ltmp2157
	.uleb128 Ltmp2160-Lfunc_begin39         ;     jumps to Ltmp2160
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2161-Lfunc_begin39         ; >> Call Site 12 <<
	.uleb128 Ltmp2162-Ltmp2161              ;   Call between Ltmp2161 and Ltmp2162
	.uleb128 Ltmp2194-Lfunc_begin39         ;     jumps to Ltmp2194
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2163-Lfunc_begin39         ; >> Call Site 13 <<
	.uleb128 Ltmp2164-Ltmp2163              ;   Call between Ltmp2163 and Ltmp2164
	.uleb128 Ltmp2165-Lfunc_begin39         ;     jumps to Ltmp2165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2166-Lfunc_begin39         ; >> Call Site 14 <<
	.uleb128 Ltmp2169-Ltmp2166              ;   Call between Ltmp2166 and Ltmp2169
	.uleb128 Ltmp2194-Lfunc_begin39         ;     jumps to Ltmp2194
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2170-Lfunc_begin39         ; >> Call Site 15 <<
	.uleb128 Ltmp2173-Ltmp2170              ;   Call between Ltmp2170 and Ltmp2173
	.uleb128 Ltmp2180-Lfunc_begin39         ;     jumps to Ltmp2180
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2174-Lfunc_begin39         ; >> Call Site 16 <<
	.uleb128 Ltmp2175-Ltmp2174              ;   Call between Ltmp2174 and Ltmp2175
	.uleb128 Ltmp2194-Lfunc_begin39         ;     jumps to Ltmp2194
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2175-Lfunc_begin39         ; >> Call Site 17 <<
	.uleb128 Ltmp2176-Ltmp2175              ;   Call between Ltmp2175 and Ltmp2176
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2176-Lfunc_begin39         ; >> Call Site 18 <<
	.uleb128 Ltmp2179-Ltmp2176              ;   Call between Ltmp2176 and Ltmp2179
	.uleb128 Ltmp2180-Lfunc_begin39         ;     jumps to Ltmp2180
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2188-Lfunc_begin39         ; >> Call Site 19 <<
	.uleb128 Ltmp2193-Ltmp2188              ;   Call between Ltmp2188 and Ltmp2193
	.uleb128 Ltmp2194-Lfunc_begin39         ;     jumps to Ltmp2194
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2193-Lfunc_begin39         ; >> Call Site 20 <<
	.uleb128 Ltmp2181-Ltmp2193              ;   Call between Ltmp2193 and Ltmp2181
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2181-Lfunc_begin39         ; >> Call Site 21 <<
	.uleb128 Ltmp2184-Ltmp2181              ;   Call between Ltmp2181 and Ltmp2184
	.uleb128 Ltmp2185-Lfunc_begin39         ;     jumps to Ltmp2185
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2186-Lfunc_begin39         ; >> Call Site 22 <<
	.uleb128 Ltmp2187-Ltmp2186              ;   Call between Ltmp2186 and Ltmp2187
	.uleb128 Ltmp2194-Lfunc_begin39         ;     jumps to Ltmp2194
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2187-Lfunc_begin39         ; >> Call Site 23 <<
	.uleb128 Lfunc_end39-Ltmp2187           ;   Call between Ltmp2187 and Lfunc_end39
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end39:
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
Ltmp2265:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2265
Lttbase39:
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
	tbz	x16, #62, Ltmp2266
	brk	#0xc471
Ltmp2266:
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
	tbz	x16, #62, Ltmp2267
	brk	#0xc471
Ltmp2267:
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
	tbz	x16, #62, Ltmp2268
	brk	#0xc471
Ltmp2268:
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
	tbz	x16, #62, Ltmp2269
	brk	#0xc471
Ltmp2269:
	b	_objc_end_catch
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tg_record_window_point.cold.1
_tg_record_window_point.cold.1:         ; @tg_record_window_point.cold.1
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_objc_begin_catch
	adrp	x8, _gState@PAGE+2416
	ldr	d0, [x8, _gState@PAGEOFF+2416]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2416]
	bl	_objc_end_catch
Lloh2343:
	adrp	x0, _gLock@PAGE
Lloh2344:
	add	x0, x0, _gLock@PAGEOFF
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2270
	brk	#0xc471
Ltmp2270:
	b	_pthread_mutex_unlock
	.loh AdrpAdd	Lloh2343, Lloh2344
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

.zerofill __DATA,__bss,_gState,2584,3   ; @gState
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
	.asciz	"[touchguard] recording start: seconds=%.0f natural=%.0fx%.0f rotation=%d windowMode=%@ windowShown=%d windowBounds=%.0fx%.0f sendEventHook=%d/%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.33
l__unnamed_cfstring_.33:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.32
	.quad	144                             ; 0x90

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

.zerofill __DATA,__bss,_gWindowShown,1,0 ; @gWindowShown
.zerofill __DATA,__bss,_gBounds,32,3    ; @gBounds
.zerofill __DATA,__bss,_gSendEventInstalled,1,0 ; @gSendEventInstalled
.zerofill __DATA,__bss,_gSendEventActive,4,2 ; @gSendEventActive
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
	.asciz	"[touchguard] recording stop: points=%d dropped=%d duplicates=%d clusters=%d added=%d totalCircles=%d autoAdd=%d hitTests=%.0f hitAbsorb=%.0f blocked=%.0f hitRec=%.0f touchCb=%.0f touchRec=%.0f sendEvents=%.0f sendRec=%.0f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.80
l__unnamed_cfstring_.80:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.79
	.quad	221                             ; 0xdd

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

.zerofill __DATA,__bss,_gWin,8,3        ; @gWin
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.358:              ; @OBJC_METH_VAR_NAME_.358
	.asciz	"isHidden"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.359
_OBJC_SELECTOR_REFERENCES_.359:
	.quad	l_OBJC_METH_VAR_NAME_.358

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.360:              ; @OBJC_METH_VAR_NAME_.360
	.asciz	"isUserInteractionEnabled"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.361
_OBJC_SELECTOR_REFERENCES_.361:
	.quad	l_OBJC_METH_VAR_NAME_.360

.zerofill __DATA,__bss,_gRoot,8,3       ; @gRoot
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.362"
_OBJC_CLASSLIST_REFERENCES_$_.362:
	.quad	_OBJC_CLASS_$_NSMutableDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.363:              ; @OBJC_METH_VAR_NAME_.363
	.asciz	"dictionary"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.364
_OBJC_SELECTOR_REFERENCES_.364:
	.quad	l_OBJC_METH_VAR_NAME_.363

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.365:              ; @OBJC_METH_VAR_NAME_.365
	.asciz	"setObject:forKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.366
_OBJC_SELECTOR_REFERENCES_.366:
	.quad	l_OBJC_METH_VAR_NAME_.365

	.section	__TEXT,__cstring,cstring_literals
l_.str.368:                             ; @.str.368
	.asciz	"recordedDuplicates"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.369
l__unnamed_cfstring_.369:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.368
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.371:                             ; @.str.371
	.asciz	"hitRecorded"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.372
l__unnamed_cfstring_.372:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.371
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.374:                             ; @.str.374
	.asciz	"touchCallbacks"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.375
l__unnamed_cfstring_.375:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.374
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.377:                             ; @.str.377
	.asciz	"touchRecorded"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.378
l__unnamed_cfstring_.378:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.377
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.380:                             ; @.str.380
	.asciz	"sendEventEvents"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.381
l__unnamed_cfstring_.381:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.380
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.383:                             ; @.str.383
	.asciz	"sendEventRecorded"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.384
l__unnamed_cfstring_.384:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.383
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.386:                             ; @.str.386
	.asciz	"sendEventHookInstalled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.387
l__unnamed_cfstring_.387:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.386
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.389:                             ; @.str.389
	.asciz	"sendEventHookActive"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.390
l__unnamed_cfstring_.390:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.389
	.quad	19                              ; 0x13

.zerofill __DATA,__bss,_gSendEventConfirmed,1,0 ; @gSendEventConfirmed
	.section	__TEXT,__cstring,cstring_literals
l_.str.392:                             ; @.str.392
	.asciz	"sendEventHookConfirmed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.393
l__unnamed_cfstring_.393:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.392
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.395:                             ; @.str.395
	.asciz	"windowHidden"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.396
l__unnamed_cfstring_.396:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.395
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.398:                             ; @.str.398
	.asciz	"windowUserInteractionEnabled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.399
l__unnamed_cfstring_.399:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.398
	.quad	28                              ; 0x1c

	.section	__TEXT,__cstring,cstring_literals
l_.str.401:                             ; @.str.401
	.asciz	"rootUserInteractionEnabled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.402
l__unnamed_cfstring_.402:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.401
	.quad	26                              ; 0x1a

	.section	__TEXT,__cstring,cstring_literals
l_.str.404:                             ; @.str.404
	.space	1

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.405
l__unnamed_cfstring_.405:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.404
	.quad	0                               ; 0x0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.406:              ; @OBJC_METH_VAR_NAME_.406
	.asciz	"numberWithInteger:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.407
_OBJC_SELECTOR_REFERENCES_.407:
	.quad	l_OBJC_METH_VAR_NAME_.406

.zerofill __DATA,__bss,_gRingBroken,1,0 ; @gRingBroken
.zerofill __DATA,__bss,_gTimerStarted,1,0 ; @gTimerStarted
	.section	__TEXT,__cstring,cstring_literals
l_.str.409:                             ; @.str.409
	.asciz	"scriptOwned"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.410
l__unnamed_cfstring_.410:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.409
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.412:                             ; @.str.412
	.asciz	"primitiveRecording"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.413
l__unnamed_cfstring_.413:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.412
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.415:                             ; @.str.415
	.asciz	"[touchguard]"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.416
l__unnamed_cfstring_.416:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.415
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.418:                             ; @.str.418
	.asciz	"tag"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.419
l__unnamed_cfstring_.419:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.418
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.421:                             ; @.str.421
	.asciz	"device"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.422
l__unnamed_cfstring_.422:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.421
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gDetectRawDevice,4,2 ; @gDetectRawDevice
	.section	__TEXT,__cstring,cstring_literals
l_.str.424:                             ; @.str.424
	.asciz	"statusBar"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.425
l__unnamed_cfstring_.425:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.424
	.quad	9                               ; 0x9

.zerofill __DATA,__bss,_gDetectRawUI,4,2 ; @gDetectRawUI
	.section	__TEXT,__cstring,cstring_literals
l_.str.427:                             ; @.str.427
	.asciz	"scene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.428
l__unnamed_cfstring_.428:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.427
	.quad	5                               ; 0x5

.zerofill __DATA,__bss,_gDetectRawScene,4,2 ; @gDetectRawScene
.zerofill __DATA,__bss,_gDetectRawActive,4,2 ; @gDetectRawActive
	.section	__TEXT,__cstring,cstring_literals
l_.str.430:                             ; @.str.430
	.asciz	"fbs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.431
l__unnamed_cfstring_.431:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.430
	.quad	3                               ; 0x3

.zerofill __DATA,__bss,_gDetectRawFBS,4,2 ; @gDetectRawFBS
.zerofill __DATA,__bss,_gDetectedRotation,4,2 ; @gDetectedRotation
	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.433
__unnamed_array_storage.433:
	.quad	l__unnamed_cfstring_.60
	.quad	l__unnamed_cfstring_.57

	.p2align	3, 0x0                          ; @_unnamed_array_storage.434
__unnamed_array_storage.434:
	.quad	l__unnamed_cfstring_.12
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.435
l__unnamed_nsdictionary_.435:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.433
	.quad	__unnamed_array_storage.434

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.437
__unnamed_array_storage.437:
	.quad	l__unnamed_cfstring_.60
	.quad	l__unnamed_cfstring_.57

	.p2align	3, 0x0                          ; @_unnamed_array_storage.438
__unnamed_array_storage.438:
	.quad	l__unnamed_cfstring_.15
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.439
l__unnamed_nsdictionary_.439:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.437
	.quad	__unnamed_array_storage.438

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.440:              ; @OBJC_METH_VAR_NAME_.440
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.441
_OBJC_SELECTOR_REFERENCES_.441:
	.quad	l_OBJC_METH_VAR_NAME_.440

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.442:              ; @OBJC_METH_VAR_NAME_.442
	.asciz	"boolValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.443
_OBJC_SELECTOR_REFERENCES_.443:
	.quad	l_OBJC_METH_VAR_NAME_.442

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.444"
_OBJC_CLASSLIST_REFERENCES_$_.444:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.445:              ; @OBJC_METH_VAR_NAME_.445
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.446
_OBJC_SELECTOR_REFERENCES_.446:
	.quad	l_OBJC_METH_VAR_NAME_.445

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.447:              ; @OBJC_METH_VAR_NAME_.447
	.asciz	"doubleValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.448
_OBJC_SELECTOR_REFERENCES_.448:
	.quad	l_OBJC_METH_VAR_NAME_.447

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.449:              ; @OBJC_METH_VAR_NAME_.449
	.asciz	"copy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.450
_OBJC_SELECTOR_REFERENCES_.450:
	.quad	l_OBJC_METH_VAR_NAME_.449

	.section	__TEXT,__cstring,cstring_literals
l_.str.452:                             ; @.str.452
	.asciz	"script configure: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.453
l__unnamed_cfstring_.453:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.452
	.quad	20                              ; 0x14

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.455
__unnamed_array_storage.455:
	.quad	l__unnamed_cfstring_.60
	.quad	l__unnamed_cfstring_.57

	.p2align	3, 0x0                          ; @_unnamed_array_storage.456
__unnamed_array_storage.456:
	.quad	l__unnamed_cfstring_.18
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.457
l__unnamed_nsdictionary_.457:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.455
	.quad	__unnamed_array_storage.456

	.section	__TEXT,__cstring,cstring_literals
l_.str.459:                             ; @.str.459
	.asciz	"not injected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.460
l__unnamed_cfstring_.460:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.459
	.quad	12                              ; 0xc

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.462
__unnamed_array_storage.462:
	.quad	l__unnamed_cfstring_.60
	.quad	l__unnamed_cfstring_.57

	.p2align	3, 0x0                          ; @_unnamed_array_storage.463
__unnamed_array_storage.463:
	.quad	l__unnamed_cfstring_.460
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.464
l__unnamed_nsdictionary_.464:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.462
	.quad	__unnamed_array_storage.463

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.466
__unnamed_array_storage.466:
	.quad	l__unnamed_cfstring_.60
	.quad	l__unnamed_cfstring_.57

	.p2align	3, 0x0                          ; @_unnamed_array_storage.467
__unnamed_array_storage.467:
	.quad	l__unnamed_cfstring_.21
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.468
l__unnamed_nsdictionary_.468:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.466
	.quad	__unnamed_array_storage.467

	.section	__TEXT,__cstring,cstring_literals
l_.str.470:                             ; @.str.470
	.asciz	"TouchGuard is in failsafe (reconfigure to reset)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.471
l__unnamed_cfstring_.471:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.470
	.quad	48                              ; 0x30

	.section	__TEXT,__cstring,cstring_literals
l_.str.473:                             ; @.str.473
	.asciz	"[touchguard] script capture start: seconds=%.0f owner=%@ windowShown=%d windowBounds=%.0fx%.0f sendEventHook=%d/%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.474
l__unnamed_cfstring_.474:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.473
	.quad	114                             ; 0x72

	.section	__TEXT,__cstring,cstring_literals
l_.str.476:                             ; @.str.476
	.asciz	"[touchguard] script capture auto-stop after %.0f s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.477
l__unnamed_cfstring_.477:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.476
	.quad	50                              ; 0x32

	.section	__TEXT,__cstring,cstring_literals
l_.str.479:                             ; @.str.479
	.asciz	"script auto stop: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.480
l__unnamed_cfstring_.480:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.479
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.482:                             ; @.str.482
	.asciz	"seconds"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.483
l__unnamed_cfstring_.483:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.482
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.485:                             ; @.str.485
	.asciz	"owner"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.486
l__unnamed_cfstring_.486:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.485
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.488:                             ; @.str.488
	.asciz	"script start recording: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.489
l__unnamed_cfstring_.489:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.488
	.quad	26                              ; 0x1a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.491
__unnamed_array_storage.491:
	.quad	l__unnamed_cfstring_.60
	.quad	l__unnamed_cfstring_.57

	.p2align	3, 0x0                          ; @_unnamed_array_storage.492
__unnamed_array_storage.492:
	.quad	l__unnamed_cfstring_.18
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.493
l__unnamed_nsdictionary_.493:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.491
	.quad	__unnamed_array_storage.492

	.section	__TEXT,__cstring,cstring_literals
l_.str.495:                             ; @.str.495
	.asciz	"[touchguard] script capture stop: points=%d dropped=%d duplicates=%d hitTests=%.0f hitAbsorb=%.0f blocked=%.0f hitRec=%.0f touchCb=%.0f touchRec=%.0f sendEvents=%.0f sendRec=%.0f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.496
l__unnamed_cfstring_.496:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.495
	.quad	178                             ; 0xb2

	.section	__TEXT,__cstring,cstring_literals
l_.str.498:                             ; @.str.498
	.asciz	"total"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.499
l__unnamed_cfstring_.499:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.498
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.501:                             ; @.str.501
	.asciz	"duplicates"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.502
l__unnamed_cfstring_.502:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.501
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.504:                             ; @.str.504
	.asciz	"blocked"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.505
l__unnamed_cfstring_.505:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.504
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.507:                             ; @.str.507
	.asciz	"script stop recording: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.508
l__unnamed_cfstring_.508:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.507
	.quad	25                              ; 0x19

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.510
__unnamed_array_storage.510:
	.quad	l__unnamed_cfstring_.60
	.quad	l__unnamed_cfstring_.57

	.p2align	3, 0x0                          ; @_unnamed_array_storage.511
__unnamed_array_storage.511:
	.quad	l__unnamed_cfstring_.18
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.512
l__unnamed_nsdictionary_.512:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.510
	.quad	__unnamed_array_storage.511

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.513:              ; @OBJC_METH_VAR_NAME_.513
	.asciz	"arrayWithCapacity:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.514
_OBJC_SELECTOR_REFERENCES_.514:
	.quad	l_OBJC_METH_VAR_NAME_.513

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.515:              ; @OBJC_METH_VAR_NAME_.515
	.asciz	"length"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.516
_OBJC_SELECTOR_REFERENCES_.516:
	.quad	l_OBJC_METH_VAR_NAME_.515

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.517:              ; @OBJC_METH_VAR_NAME_.517
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.518
_OBJC_SELECTOR_REFERENCES_.518:
	.quad	l_OBJC_METH_VAR_NAME_.517

	.section	__TEXT,__cstring,cstring_literals
l_.str.520:                             ; @.str.520
	.asciz	"[touchguard] script primitive released by %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.521
l__unnamed_cfstring_.521:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.520
	.quad	44                              ; 0x2c

	.section	__TEXT,__cstring,cstring_literals
l_.str.523:                             ; @.str.523
	.asciz	"?"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.524
l__unnamed_cfstring_.524:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.523
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.526:                             ; @.str.526
	.asciz	"script release: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.527
l__unnamed_cfstring_.527:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.526
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.529:                             ; @.str.529
	.asciz	"[touchguard] TouchGuard tweak loaded (tweak=TouchGuard prefix=[touchguard] windowLevel=%.0f prefs=pref.TouchGuard.* g_rl_ready=%d)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.530
l__unnamed_cfstring_.530:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.529
	.quad	130                             ; 0x82

	.section	__TEXT,__cstring,cstring_literals
l_.str.531:                             ; @.str.531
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

	.p2align	3, 0x0                          ; @__block_literal_global.533
___block_literal_global.533:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___touchguard_ctor_block_invoke_2@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.535:                             ; @.str.535
	.asciz	"[touchguard] ready: mode=%d circles=%d enabled=%d recording=%d failsafe=%d windowShown=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.536
l__unnamed_cfstring_.536:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.535
	.quad	89                              ; 0x59

	.section	__TEXT,__cstring,cstring_literals
l_.str.538:                             ; @.str.538
	.asciz	"init: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.539
l__unnamed_cfstring_.539:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.538
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.541:                             ; @.str.541
	.asciz	"[touchguard] initial apply exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.542
l__unnamed_cfstring_.542:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.541
	.quad	40                              ; 0x28

	.section	__TEXT,__cstring,cstring_literals
l_.str.544:                             ; @.str.544
	.asciz	"ctor: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.545
l__unnamed_cfstring_.545:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.544
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.547:                             ; @.str.547
	.asciz	"[touchguard] constructor exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.548
l__unnamed_cfstring_.548:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.547
	.quad	38                              ; 0x26

.zerofill __DATA,__bss,_gClearColor,8,3 ; @gClearColor
.zerofill __DATA,__bss,_gRingColor,8,3  ; @gRingColor
.zerofill __DATA,__bss,_gTimer,8,3      ; @gTimer
.zerofill __DATA,__bss,_gRetiredProxies,8,3 ; @gRetiredProxies
	.section	__TEXT,__cstring,cstring_literals
l_.str.550:                             ; @.str.550
	.asciz	"[touchguard] first touch recorded: source=hitTest window=(%.1f,%.1f) natural=(%.1f,%.1f)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.551
l__unnamed_cfstring_.551:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.550
	.quad	88                              ; 0x58

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.552"
_OBJC_CLASSLIST_REFERENCES_$_.552:
	.quad	_OBJC_CLASS_$_NSSet

	.section	__TEXT,__cstring,cstring_literals
l_.str.554:                             ; @.str.554
	.asciz	"[touchguard] touch coordinate unavailable (locationInView/preciseLocationInView failed)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.555
l__unnamed_cfstring_.555:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.554
	.quad	87                              ; 0x57

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.556:              ; @OBJC_METH_VAR_NAME_.556
	.asciz	"locationInView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.557
_OBJC_SELECTOR_REFERENCES_.557:
	.quad	l_OBJC_METH_VAR_NAME_.556

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.558:              ; @OBJC_METH_VAR_NAME_.558
	.asciz	"preciseLocationInView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.559
_OBJC_SELECTOR_REFERENCES_.559:
	.quad	l_OBJC_METH_VAR_NAME_.558

	.section	__TEXT,__cstring,cstring_literals
l_.str.561:                             ; @.str.561
	.asciz	"[touchguard] first touch recorded: source=%s window=(%.1f,%.1f) natural=(%.1f,%.1f)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.562
l__unnamed_cfstring_.562:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.561
	.quad	83                              ; 0x53

	.section	__TEXT,__cstring,cstring_literals
l_.str.564:                             ; @.str.564
	.asciz	"touchesBegan"

l_.str.565:                             ; @.str.565
	.asciz	"sendEvent"

.zerofill __DATA,__bss,_gWindowSBpid,8,3 ; @gWindowSBpid
l_.str.568:                             ; @.str.568
	.asciz	"[touchguard] SpringBoard changed (pid %llu -> %llu): dropping stale window references"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.569
l__unnamed_cfstring_.569:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.568
	.quad	85                              ; 0x55

.zerofill __DATA,__bss,_gOrientNotifStarted,1,0 ; @gOrientNotifStarted
.zerofill __DATA,__bss,_gHaveRotation,1,0 ; @gHaveRotation
.zerofill __DATA,__bss,_gLastOrientPoll,8,3 ; @gLastOrientPoll
.zerofill __DATA,__bss,_gRingUpdatePending,1,0 ; @gRingUpdatePending
.zerofill __DATA,__bss,_gGeomStampValid,1,0 ; @gGeomStampValid
.zerofill __DATA,__bss,_gSendEventAppClass,8,3 ; @gSendEventAppClass
.zerofill __DATA,__bss,_gSendEventSelRemote,8,3 ; @gSendEventSelRemote
.zerofill __DATA,__bss,_gSendEventOrigIMP,8,3 ; @gSendEventOrigIMP
.zerofill __DATA,__bss,_gSendEventHookIMP,8,3 ; @gSendEventHookIMP
.zerofill __DATA,__bss,_gSendEventOrigFn,8,3 ; @gSendEventOrigFn
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.570:              ; @OBJC_METH_VAR_NAME_.570
	.asciz	"addObjectsFromArray:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.571
_OBJC_SELECTOR_REFERENCES_.571:
	.quad	l_OBJC_METH_VAR_NAME_.570

.zerofill __DATA,__bss,_gAppliedSBpid,8,3 ; @gAppliedSBpid
	.section	__TEXT,__cstring,cstring_literals
l_.str.573:                             ; @.str.573
	.asciz	"[]"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.574
l__unnamed_cfstring_.574:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.573
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.576:                             ; @.str.576
	.asciz	"apply state: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.577
l__unnamed_cfstring_.577:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.576
	.quad	15                              ; 0xf

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.578:              ; @OBJC_METH_VAR_NAME_.578
	.asciz	"dataUsingEncoding:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.579
_OBJC_SELECTOR_REFERENCES_.579:
	.quad	l_OBJC_METH_VAR_NAME_.578

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.580"
_OBJC_CLASSLIST_REFERENCES_$_.580:
	.quad	_OBJC_CLASS_$_NSJSONSerialization

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.581:              ; @OBJC_METH_VAR_NAME_.581
	.asciz	"JSONObjectWithData:options:error:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.582
_OBJC_SELECTOR_REFERENCES_.582:
	.quad	l_OBJC_METH_VAR_NAME_.581

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_
l__unnamed_nsconstantdoublenumber_:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x4038000000000000              ; double 24

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.583:              ; @OBJC_METH_VAR_NAME_.583
	.asciz	"stringValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.584
_OBJC_SELECTOR_REFERENCES_.584:
	.quad	l_OBJC_METH_VAR_NAME_.583

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.585:              ; @OBJC_METH_VAR_NAME_.585
	.asciz	"intValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.586
_OBJC_SELECTOR_REFERENCES_.586:
	.quad	l_OBJC_METH_VAR_NAME_.585

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.587"
_OBJC_CLASSLIST_REFERENCES_$_.587:
	.quad	_OBJC_CLASS_$_TouchGuardWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.588:              ; @OBJC_METH_VAR_NAME_.588
	.asciz	"initWithWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.589
_OBJC_SELECTOR_REFERENCES_.589:
	.quad	l_OBJC_METH_VAR_NAME_.588

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.590"
_OBJC_CLASSLIST_REFERENCES_$_.590:
	.quad	_OBJC_CLASS_$_UIScreen

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.591:              ; @OBJC_METH_VAR_NAME_.591
	.asciz	"mainScreen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.592
_OBJC_SELECTOR_REFERENCES_.592:
	.quad	l_OBJC_METH_VAR_NAME_.591

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.593:              ; @OBJC_METH_VAR_NAME_.593
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.594
_OBJC_SELECTOR_REFERENCES_.594:
	.quad	l_OBJC_METH_VAR_NAME_.593

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.595:              ; @OBJC_METH_VAR_NAME_.595
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.596
_OBJC_SELECTOR_REFERENCES_.596:
	.quad	l_OBJC_METH_VAR_NAME_.595

	.section	__TEXT,__cstring,cstring_literals
l_.str.598:                             ; @.str.598
	.asciz	"TouchGuard window could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.599
l__unnamed_cfstring_.599:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.598
	.quad	38                              ; 0x26

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.600"
_OBJC_CLASSLIST_REFERENCES_$_.600:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.601:              ; @OBJC_METH_VAR_NAME_.601
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.602
_OBJC_SELECTOR_REFERENCES_.602:
	.quad	l_OBJC_METH_VAR_NAME_.601

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.603:              ; @OBJC_METH_VAR_NAME_.603
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.604
_OBJC_SELECTOR_REFERENCES_.604:
	.quad	l_OBJC_METH_VAR_NAME_.603

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.605:              ; @OBJC_METH_VAR_NAME_.605
	.asciz	"setOpaque:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.606
_OBJC_SELECTOR_REFERENCES_.606:
	.quad	l_OBJC_METH_VAR_NAME_.605

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.607:              ; @OBJC_METH_VAR_NAME_.607
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.608
_OBJC_SELECTOR_REFERENCES_.608:
	.quad	l_OBJC_METH_VAR_NAME_.607

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.609:              ; @OBJC_METH_VAR_NAME_.609
	.asciz	"setUserInteractionEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.610
_OBJC_SELECTOR_REFERENCES_.610:
	.quad	l_OBJC_METH_VAR_NAME_.609

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.611:              ; @OBJC_METH_VAR_NAME_.611
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.612
_OBJC_SELECTOR_REFERENCES_.612:
	.quad	l_OBJC_METH_VAR_NAME_.611

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.613"
_OBJC_CLASSLIST_REFERENCES_$_.613:
	.quad	_OBJC_CLASS_$_TouchGuardRootView

	.section	__TEXT,__cstring,cstring_literals
l_.str.615:                             ; @.str.615
	.asciz	"TouchGuard root view could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.616
l__unnamed_cfstring_.616:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.615
	.quad	41                              ; 0x29

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.617:              ; @OBJC_METH_VAR_NAME_.617
	.asciz	"setAutoresizingMask:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.618
_OBJC_SELECTOR_REFERENCES_.618:
	.quad	l_OBJC_METH_VAR_NAME_.617

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.619:              ; @OBJC_METH_VAR_NAME_.619
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.620
_OBJC_SELECTOR_REFERENCES_.620:
	.quad	l_OBJC_METH_VAR_NAME_.619

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.621:              ; @OBJC_METH_VAR_NAME_.621
	.asciz	"colorWithRed:green:blue:alpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.622
_OBJC_SELECTOR_REFERENCES_.622:
	.quad	l_OBJC_METH_VAR_NAME_.621

	.section	__TEXT,__cstring,cstring_literals
l_.str.624:                             ; @.str.624
	.asciz	"[touchguard] window created: class=TouchGuardWindow level=%.0f bounds=%.0fx%.0f geometryChanged=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.625
l__unnamed_cfstring_.625:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.624
	.quad	98                              ; 0x62

	.section	__TEXT,__cstring,cstring_literals
l_.str.627:                             ; @.str.627
	.asciz	"window: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.628
l__unnamed_cfstring_.628:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.627
	.quad	10                              ; 0xa

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.629"
_OBJC_CLASSLIST_REFERENCES_$_.629:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.630:              ; @OBJC_METH_VAR_NAME_.630
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.631
_OBJC_SELECTOR_REFERENCES_.631:
	.quad	l_OBJC_METH_VAR_NAME_.630

	.section	__TEXT,__cstring,cstring_literals
l_.str.633:                             ; @.str.633
	.asciz	"windowSceneManager"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.634
l__unnamed_cfstring_.634:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.633
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.635:              ; @OBJC_METH_VAR_NAME_.635
	.asciz	"performSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.636
_OBJC_SELECTOR_REFERENCES_.636:
	.quad	l_OBJC_METH_VAR_NAME_.635

	.section	__TEXT,__cstring,cstring_literals
l_.str.638:                             ; @.str.638
	.asciz	"activeDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.639
l__unnamed_cfstring_.639:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.638
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.641:                             ; @.str.641
	.asciz	"embeddedDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.642
l__unnamed_cfstring_.642:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.641
	.quad	26                              ; 0x1a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.643
__unnamed_array_storage.643:
	.quad	l__unnamed_cfstring_.639
	.quad	l__unnamed_cfstring_.642

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.643

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.644"
_OBJC_CLASSLIST_REFERENCES_$_.644:
	.quad	_OBJC_CLASS_$_UIWindowScene

	.section	__TEXT,__cstring,cstring_literals
l_.str.646:                             ; @.str.646
	.asciz	"SBWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.647
l__unnamed_cfstring_.647:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.646
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.648:              ; @OBJC_METH_VAR_NAME_.648
	.asciz	"connectedScenes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.649
_OBJC_SELECTOR_REFERENCES_.649:
	.quad	l_OBJC_METH_VAR_NAME_.648

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.650:              ; @OBJC_METH_VAR_NAME_.650
	.asciz	"activationState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.651
_OBJC_SELECTOR_REFERENCES_.651:
	.quad	l_OBJC_METH_VAR_NAME_.650

	.section	__TEXT,__cstring,cstring_literals
l_.str.653:                             ; @.str.653
	.asciz	"[touchguard] FAILSAFE: %@ -> blocking window disabled (pass-through)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.654
l__unnamed_cfstring_.654:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.653
	.quad	68                              ; 0x44

	.section	__TEXT,__cstring,cstring_literals
l_.str.656:                             ; @.str.656
	.asciz	"[touchguard] window shown: level=%.0f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.657
l__unnamed_cfstring_.657:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.656
	.quad	37                              ; 0x25

	.section	__TEXT,__cstring,cstring_literals
l_.str.659:                             ; @.str.659
	.asciz	"[touchguard] window hidden (complete pass-through)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.660
l__unnamed_cfstring_.660:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.659
	.quad	50                              ; 0x32

	.section	__TEXT,__cstring,cstring_literals
l_.str.662:                             ; @.str.662
	.asciz	"window show/hide: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.663
l__unnamed_cfstring_.663:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.662
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.665:                             ; @.str.665
	.asciz	"TouchGuard timer could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.666
l__unnamed_cfstring_.666:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.665
	.quad	37                              ; 0x25

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.668
___block_literal_global.668:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tg_start_timer_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.670:                             ; @.str.670
	.asciz	"[touchguard] script capture deadline reached (auto-stop)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.671
l__unnamed_cfstring_.671:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.670
	.quad	56                              ; 0x38

	.section	__TEXT,__cstring,cstring_literals
l_.str.673:                             ; @.str.673
	.asciz	"[touchguard] recording deadline reached (auto-stop)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.674
l__unnamed_cfstring_.674:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.673
	.quad	51                              ; 0x33

	.section	__TEXT,__cstring,cstring_literals
l_.str.676:                             ; @.str.676
	.asciz	"timer: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.677
l__unnamed_cfstring_.677:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.676
	.quad	9                               ; 0x9

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.679
___block_literal_global.679:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tg_schedule_rings_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.681:                             ; @.str.681
	.asciz	"rings: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.682
l__unnamed_cfstring_.682:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.681
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.684:                             ; @.str.684
	.asciz	"[touchguard] ring update exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.685
l__unnamed_cfstring_.685:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.684
	.quad	38                              ; 0x26

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.686"
_OBJC_CLASSLIST_REFERENCES_$_.686:
	.quad	_OBJC_CLASS_$_CATransaction

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.687:              ; @OBJC_METH_VAR_NAME_.687
	.asciz	"begin"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.688
_OBJC_SELECTOR_REFERENCES_.688:
	.quad	l_OBJC_METH_VAR_NAME_.687

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.689:              ; @OBJC_METH_VAR_NAME_.689
	.asciz	"setDisableActions:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.690
_OBJC_SELECTOR_REFERENCES_.690:
	.quad	l_OBJC_METH_VAR_NAME_.689

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.691:              ; @OBJC_METH_VAR_NAME_.691
	.asciz	"commit"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.692
_OBJC_SELECTOR_REFERENCES_.692:
	.quad	l_OBJC_METH_VAR_NAME_.691

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.693:              ; @OBJC_METH_VAR_NAME_.693
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.694
_OBJC_SELECTOR_REFERENCES_.694:
	.quad	l_OBJC_METH_VAR_NAME_.693

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.695"
_OBJC_CLASSLIST_REFERENCES_$_.695:
	.quad	_OBJC_CLASS_$_CAShapeLayer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.696:              ; @OBJC_METH_VAR_NAME_.696
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.697
_OBJC_SELECTOR_REFERENCES_.697:
	.quad	l_OBJC_METH_VAR_NAME_.696

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.698:              ; @OBJC_METH_VAR_NAME_.698
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.699
_OBJC_SELECTOR_REFERENCES_.699:
	.quad	l_OBJC_METH_VAR_NAME_.698

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.700:              ; @OBJC_METH_VAR_NAME_.700
	.asciz	"addSublayer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.701
_OBJC_SELECTOR_REFERENCES_.701:
	.quad	l_OBJC_METH_VAR_NAME_.700

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.702"
_OBJC_CLASSLIST_REFERENCES_$_.702:
	.quad	_OBJC_CLASS_$_UIBezierPath

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.703:              ; @OBJC_METH_VAR_NAME_.703
	.asciz	"bezierPathWithOvalInRect:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.704
_OBJC_SELECTOR_REFERENCES_.704:
	.quad	l_OBJC_METH_VAR_NAME_.703

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.705:              ; @OBJC_METH_VAR_NAME_.705
	.asciz	"CGPath"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.706
_OBJC_SELECTOR_REFERENCES_.706:
	.quad	l_OBJC_METH_VAR_NAME_.705

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.707:              ; @OBJC_METH_VAR_NAME_.707
	.asciz	"setPath:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.708
_OBJC_SELECTOR_REFERENCES_.708:
	.quad	l_OBJC_METH_VAR_NAME_.707

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.709:              ; @OBJC_METH_VAR_NAME_.709
	.asciz	"CGColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.710
_OBJC_SELECTOR_REFERENCES_.710:
	.quad	l_OBJC_METH_VAR_NAME_.709

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.711:              ; @OBJC_METH_VAR_NAME_.711
	.asciz	"setFillColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.712
_OBJC_SELECTOR_REFERENCES_.712:
	.quad	l_OBJC_METH_VAR_NAME_.711

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.713:              ; @OBJC_METH_VAR_NAME_.713
	.asciz	"setStrokeColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.714
_OBJC_SELECTOR_REFERENCES_.714:
	.quad	l_OBJC_METH_VAR_NAME_.713

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.715:              ; @OBJC_METH_VAR_NAME_.715
	.asciz	"setLineWidth:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.716
_OBJC_SELECTOR_REFERENCES_.716:
	.quad	l_OBJC_METH_VAR_NAME_.715

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.717:              ; @OBJC_METH_VAR_NAME_.717
	.asciz	"flush"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.718
_OBJC_SELECTOR_REFERENCES_.718:
	.quad	l_OBJC_METH_VAR_NAME_.717

	.section	__TEXT,__cstring,cstring_literals
l_.str.720:                             ; @.str.720
	.asciz	"debug rings: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.721
l__unnamed_cfstring_.721:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.720
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.723:                             ; @.str.723
	.asciz	"[touchguard] debug rings disabled after error: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.724
l__unnamed_cfstring_.724:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.723
	.quad	49                              ; 0x31

	.section	__TEXT,__cstring,cstring_literals
l_.str.726:                             ; @.str.726
	.asciz	"UIApplication"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.727
l__unnamed_cfstring_.727:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.726
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.728:                             ; @.str.728
	.asciz	"UIApplication"

l_.str.729:                             ; @.str.729
	.asciz	"sendEvent:"

l_.str.731:                             ; @.str.731
	.asciz	"[touchguard] sendEvent hook unavailable (UIApplication/sendEvent: not found)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.732
l__unnamed_cfstring_.732:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.731
	.quad	76                              ; 0x4c

	.section	__TEXT,__cstring,cstring_literals
l_.str.733:                             ; @.str.733
	.asciz	"class_getInstanceMethod"

l_.str.734:                             ; @.str.734
	.asciz	"method_getImplementation"

l_.str.736:                             ; @.str.736
	.asciz	"[touchguard] sendEvent hook unavailable (no original IMP)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.737
l__unnamed_cfstring_.737:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.736
	.quad	57                              ; 0x39

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.738:              ; @OBJC_METH_VAR_NAME_.738
	.asciz	"sendEvent:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.739
_OBJC_SELECTOR_REFERENCES_.739:
	.quad	l_OBJC_METH_VAR_NAME_.738

	.section	__TEXT,__cstring,cstring_literals
l_.str.741:                             ; @.str.741
	.asciz	"[touchguard] sendEvent hook install failed (MSHookMessageEx returned no original)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.742
l__unnamed_cfstring_.742:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.741
	.quad	81                              ; 0x51

	.section	__TEXT,__cstring,cstring_literals
l_.str.744:                             ; @.str.744
	.asciz	"sendEvent hook install did not replace the method IMP (see [HOOK] log)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.745
l__unnamed_cfstring_.745:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.744
	.quad	70                              ; 0x46

	.section	__TEXT,__cstring,cstring_literals
l_.str.747:                             ; @.str.747
	.asciz	"[touchguard] sendEvent hook install failed: method IMP unchanged (orig=0x%llx cur=0x%llx) - see [HOOK] log"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.748
l__unnamed_cfstring_.748:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.747
	.quad	106                             ; 0x6a

	.section	__TEXT,__cstring,cstring_literals
l_.str.750:                             ; @.str.750
	.asciz	"[touchguard] SpringBoard UIApplication sendEvent: observation hook installed (orig=0x%llx gate=0x%llx)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.751
l__unnamed_cfstring_.751:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.750
	.quad	102                             ; 0x66

	.section	__TEXT,__cstring,cstring_literals
l_.str.752:                             ; @.str.752
	.asciz	"class_replaceMethod"

l_.str.753:                             ; @.str.753
	.asciz	"v24@0:8@16"

l_.str.755:                             ; @.str.755
	.asciz	"sendEvent hook could not be enabled (class_replaceMethod verification failed)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.756
l__unnamed_cfstring_.756:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.755
	.quad	77                              ; 0x4d

	.section	__TEXT,__cstring,cstring_literals
l_.str.758:                             ; @.str.758
	.asciz	"[touchguard] sendEvent hook enable failed: prev=0x%llx cur=0x%llx target=0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.759
l__unnamed_cfstring_.759:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.758
	.quad	79                              ; 0x4f

	.section	__TEXT,__cstring,cstring_literals
l_.str.761:                             ; @.str.761
	.asciz	"[touchguard] sendEvent observation enabled for recording (events are swallowed until stop)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.762
l__unnamed_cfstring_.762:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.761
	.quad	90                              ; 0x5a

	.section	__TEXT,__cstring,cstring_literals
l_.str.764:                             ; @.str.764
	.asciz	"[touchguard] sendEvent hook disable verification failed: prev=0x%llx cur=0x%llx orig=0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.765
l__unnamed_cfstring_.765:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.764
	.quad	91                              ; 0x5b

	.section	__TEXT,__cstring,cstring_literals
l_.str.767:                             ; @.str.767
	.asciz	"[touchguard] sendEvent observation disabled (original IMP restored)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.768
l__unnamed_cfstring_.768:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.767
	.quad	67                              ; 0x43

	.section	__TEXT,__cstring,cstring_literals
l_.str.770:                             ; @.str.770
	.asciz	"sendEvent hook: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.771
l__unnamed_cfstring_.771:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.770
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.773:                             ; @.str.773
	.asciz	"[touchguard] sendEvent hook error: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.774
l__unnamed_cfstring_.774:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.773
	.quad	37                              ; 0x25

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.775:              ; @OBJC_METH_VAR_NAME_.775
	.asciz	"type"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.776
_OBJC_SELECTOR_REFERENCES_.776:
	.quad	l_OBJC_METH_VAR_NAME_.775

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.777:              ; @OBJC_METH_VAR_NAME_.777
	.asciz	"allTouches"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.778
_OBJC_SELECTOR_REFERENCES_.778:
	.quad	l_OBJC_METH_VAR_NAME_.777

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.779:              ; @OBJC_METH_VAR_NAME_.779
	.asciz	"allObjects"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.780
_OBJC_SELECTOR_REFERENCES_.780:
	.quad	l_OBJC_METH_VAR_NAME_.779

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.781:              ; @OBJC_METH_VAR_NAME_.781
	.asciz	"phase"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.782
_OBJC_SELECTOR_REFERENCES_.782:
	.quad	l_OBJC_METH_VAR_NAME_.781

	.section	__TEXT,__cstring,cstring_literals
l_.str.784:                             ; @.str.784
	.asciz	"hit-test/touch handler failure (failures=%d)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.785
l__unnamed_cfstring_.785:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.784
	.quad	44                              ; 0x2c

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.786:              ; @OBJC_METH_VAR_NAME_.786
	.asciz	"dataWithJSONObject:options:error:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.787
_OBJC_SELECTOR_REFERENCES_.787:
	.quad	l_OBJC_METH_VAR_NAME_.786

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.788:              ; @OBJC_METH_VAR_NAME_.788
	.asciz	"initWithData:encoding:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.789
_OBJC_SELECTOR_REFERENCES_.789:
	.quad	l_OBJC_METH_VAR_NAME_.788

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
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.790"
_OBJC_CLASSLIST_REFERENCES_$_.790:
	.quad	_OBJC_CLASS_$_UIDevice

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.791:              ; @OBJC_METH_VAR_NAME_.791
	.asciz	"currentDevice"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.792
_OBJC_SELECTOR_REFERENCES_.792:
	.quad	l_OBJC_METH_VAR_NAME_.791

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.793:              ; @OBJC_METH_VAR_NAME_.793
	.asciz	"beginGeneratingDeviceOrientationNotifications"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.794
_OBJC_SELECTOR_REFERENCES_.794:
	.quad	l_OBJC_METH_VAR_NAME_.793

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.795:              ; @OBJC_METH_VAR_NAME_.795
	.asciz	"orientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.796
_OBJC_SELECTOR_REFERENCES_.796:
	.quad	l_OBJC_METH_VAR_NAME_.795

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.797:              ; @OBJC_METH_VAR_NAME_.797
	.asciz	"statusBarOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.798
_OBJC_SELECTOR_REFERENCES_.798:
	.quad	l_OBJC_METH_VAR_NAME_.797

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.799:              ; @OBJC_METH_VAR_NAME_.799
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.800
_OBJC_SELECTOR_REFERENCES_.800:
	.quad	l_OBJC_METH_VAR_NAME_.799

	.section	__TEXT,__cstring,cstring_literals
l_.str.802:                             ; @.str.802
	.asciz	"FBSOrientationObserver"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.803
l__unnamed_cfstring_.803:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.802
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.804:              ; @OBJC_METH_VAR_NAME_.804
	.asciz	"interfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.805
_OBJC_SELECTOR_REFERENCES_.805:
	.quad	l_OBJC_METH_VAR_NAME_.804

	.section	__TEXT,__cstring,cstring_literals
l_.str.807:                             ; @.str.807
	.asciz	"last"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.808
l__unnamed_cfstring_.808:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.807
	.quad	4                               ; 0x4

.zerofill __DATA,__bss,_gLastPrefEnabled,1,0 ; @gLastPrefEnabled
	.section	__TEXT,__cstring,cstring_literals
l_.str.810:                             ; @.str.810
	.asciz	"[touchguard] failsafe cleared by settings change"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.811
l__unnamed_cfstring_.811:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.810
	.quad	48                              ; 0x30

	.section	__TEXT,__cstring,cstring_literals
l_.str.813:                             ; @.str.813
	.asciz	"prefs handler: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.814
l__unnamed_cfstring_.814:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.813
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
	.p2align	2, 0x0                          ; @switch.table.tg_refresh_geometry.817
l_switch.table.tg_refresh_geometry.817:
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
