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
	tbz	x16, #62, Ltmp2544
	brk	#0xc471
Ltmp2544:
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
Ltmp2545:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2545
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
	stp	d13, d12, [sp, #32]             ; 16-byte Folded Spill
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
	.cfi_offset b12, -72
	.cfi_offset b13, -80
	mov.16b	v9, v1
	mov.16b	v8, v0
Lloh2:
	adrp	x0, _gLock@PAGE
Lloh3:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_trylock
	cbnz	w0, LBB1_8
; %bb.1:
Lloh4:
	adrp	x8, _gState@PAGE+2376
Lloh5:
	ldr	w8, [x8, _gState@PAGEOFF+2376]
	cmp	w8, #2
	b.ne	LBB1_7
; %bb.2:
Lloh6:
	adrp	x8, _gState@PAGE+2380
Lloh7:
	add	x8, x8, _gState@PAGEOFF+2380
	ldur	d0, [x8, #92]
	fmov	d11, #1.00000000
	fadd	d0, d0, d11
	stur	d0, [x8, #92]
	ldrb	w8, [x8]
	movi.2d	v10, #0000000000000000
	cmp	w8, #1
	b.ne	LBB1_10
; %bb.3:
	adrp	x8, _gState@PAGE+2593
	ldrb	w19, [x8, _gState@PAGEOFF+2593]
Ltmp6:
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov	w0, #1                          ; =0x1
	bl	_tg_record_locked
Ltmp7:
; %bb.4:
	cmp	w0, #1
	b.ne	LBB1_10
; %bb.5:
	tbnz	w19, #0, LBB1_10
; %bb.6:
	mov	w19, #0                         ; =0x0
Lloh8:
	adrp	x8, _gState@PAGE+2568
Lloh9:
	add	x8, x8, _gState@PAGEOFF+2568
	ldp	d12, d10, [x8]
	b	LBB1_11
LBB1_7:
Ltmp3:
Lloh10:
	adrp	x0, _gLock@PAGE
Lloh11:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp4:
LBB1_8:
	mov	w0, #0                          ; =0x0
LBB1_9:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #64]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #48]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
LBB1_10:
	mov	w19, #1                         ; =0x1
	movi.2d	v12, #0000000000000000
LBB1_11:
	adrp	x8, _gState@PAGE+2480
	ldr	d0, [x8, _gState@PAGEOFF+2480]
	fadd	d0, d0, d11
	str	d0, [x8, _gState@PAGEOFF+2480]
Lloh12:
	adrp	x0, _gLock@PAGE
Lloh13:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	tbnz	w19, #0, LBB1_13
; %bb.12:
	stp	d12, d10, [sp, #16]
	stp	d8, d9, [sp]
Lloh14:
	adrp	x0, l__unnamed_cfstring_.601@PAGE
Lloh15:
	add	x0, x0, l__unnamed_cfstring_.601@PAGEOFF
	bl	_rl_log
LBB1_13:
	mov	w0, #1                          ; =0x1
	b	LBB1_9
LBB1_14:
Ltmp8:
	b	LBB1_16
LBB1_15:
Ltmp5:
LBB1_16:
	cmp	w1, #1
	b.ne	LBB1_18
; %bb.17:
	bl	_objc_begin_catch
	bl	_objc_end_catch
Lloh16:
	adrp	x0, _gLock@PAGE
Lloh17:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	b	LBB1_8
LBB1_18:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2, Lloh3
	.loh AdrpLdr	Lloh4, Lloh5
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
	.uleb128 Ltmp6-Lfunc_begin1             ;   Call between Lfunc_begin1 and Ltmp6
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp6-Lfunc_begin1             ; >> Call Site 2 <<
	.uleb128 Ltmp7-Ltmp6                    ;   Call between Ltmp6 and Ltmp7
	.uleb128 Ltmp8-Lfunc_begin1             ;     jumps to Ltmp8
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp3-Lfunc_begin1             ; >> Call Site 3 <<
	.uleb128 Ltmp4-Ltmp3                    ;   Call between Ltmp3 and Ltmp4
	.uleb128 Ltmp5-Lfunc_begin1             ;     jumps to Ltmp5
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp4-Lfunc_begin1             ; >> Call Site 4 <<
	.uleb128 Lfunc_end1-Ltmp4               ;   Call between Ltmp4 and Lfunc_end1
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
Ltmp2546:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2546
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
Ltmp9:
	mov.16b	v0, v9
	mov.16b	v1, v8
	bl	_tg_hit_test_point
Ltmp10:
; %bb.1:
	mov	x20, x0
LBB2_2:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #48               ; 16-byte Folded Reload
	retab
LBB2_3:
Ltmp11:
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
	.uleb128 Ltmp9-Lfunc_begin2             ;   Call between Lfunc_begin2 and Ltmp9
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp9-Lfunc_begin2             ; >> Call Site 2 <<
	.uleb128 Ltmp10-Ltmp9                   ;   Call between Ltmp9 and Ltmp10
	.uleb128 Ltmp11-Lfunc_begin2            ;     jumps to Ltmp11
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp10-Lfunc_begin2            ; >> Call Site 3 <<
	.uleb128 Lfunc_end2-Ltmp10              ;   Call between Ltmp10 and Lfunc_end2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end2:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2547:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2547
Lttbase2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[TouchGuardBlockWindow hitTest:withEvent:]
"-[TouchGuardBlockWindow hitTest:withEvent:]": ; @"\01-[TouchGuardBlockWindow hitTest:withEvent:]"
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception3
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
	mov	x19, x2
	mov.16b	v8, v1
	mov.16b	v9, v0
	mov	x20, x0
	mov	x0, x2
	bl	_objc_retain
Lloh18:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh19:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp12:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp13:
; %bb.1:
Ltmp14:
	fmov	d4, #3.00000000
	mov.16b	v0, v9
	mov.16b	v1, v8
	bl	_tg_block_local_hit
Ltmp15:
; %bb.2:
	cbz	w0, LBB3_9
; %bb.3:
Lloh20:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGE
Lloh21:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGEOFF]
	stp	x20, x8, [sp]
Lloh22:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.4@PAGE
Lloh23:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.4@PAGEOFF]
Ltmp17:
	mov	x0, sp
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov	x2, x19
	bl	_objc_msgSendSuper2
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp18:
; %bb.4:
	mov	x21, x0
	cmp	x0, x20
	csel	x20, xzr, x0, eq
	mov	x0, x20
	bl	_objc_retain
	mov	x0, x21
	bl	_objc_release
	b	LBB3_10
LBB3_5:
Ltmp19:
	b	LBB3_7
LBB3_6:
Ltmp16:
LBB3_7:
	cmp	w1, #1
	b.ne	LBB3_11
; %bb.8:
	bl	_objc_begin_catch
Lloh24:
	adrp	x8, __MergedGlobals@PAGE
Lloh25:
	add	x8, x8, __MergedGlobals@PAGEOFF
	mov	w9, #1                          ; =0x1
	ldaddal	w9, w10, [x8]
	add	x8, x8, #4
	stlr	w9, [x8]
	bl	_objc_end_catch
LBB3_9:
	mov	x20, #0                         ; =0x0
LBB3_10:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2548
	brk	#0xc471
Ltmp2548:
	b	_objc_autoreleaseReturnValue
LBB3_11:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh18, Lloh19
	.loh AdrpLdr	Lloh22, Lloh23
	.loh AdrpLdr	Lloh20, Lloh21
	.loh AdrpAdd	Lloh24, Lloh25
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
	.uleb128 Ltmp12-Lfunc_begin3            ;   Call between Lfunc_begin3 and Ltmp12
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp12-Lfunc_begin3            ; >> Call Site 2 <<
	.uleb128 Ltmp15-Ltmp12                  ;   Call between Ltmp12 and Ltmp15
	.uleb128 Ltmp16-Lfunc_begin3            ;     jumps to Ltmp16
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp17-Lfunc_begin3            ; >> Call Site 3 <<
	.uleb128 Ltmp18-Ltmp17                  ;   Call between Ltmp17 and Ltmp18
	.uleb128 Ltmp19-Lfunc_begin3            ;     jumps to Ltmp19
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp18-Lfunc_begin3            ; >> Call Site 4 <<
	.uleb128 Lfunc_end3-Ltmp18              ;   Call between Ltmp18 and Lfunc_end3
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end3:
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
Ltmp2549:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2549
Lttbase3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[TouchGuardBlockWindow touchesBegan:withEvent:]
"-[TouchGuardBlockWindow touchesBegan:withEvent:]": ; @"\01-[TouchGuardBlockWindow touchesBegan:withEvent:]"
Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception4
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
	mov	x20, x3
	mov	x19, x2
	mov	x0, x2
	bl	_objc_retain
	mov	x0, x20
	bl	_objc_retain
Ltmp20:
	bl	_tg_blocker_count_touch
Ltmp21:
LBB4_1:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2550
	brk	#0xc471
Ltmp2550:
	b	_objc_release
LBB4_2:
Ltmp22:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB4_1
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
	.uleb128 Ltmp20-Lfunc_begin4            ;   Call between Lfunc_begin4 and Ltmp20
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp20-Lfunc_begin4            ; >> Call Site 2 <<
	.uleb128 Ltmp21-Ltmp20                  ;   Call between Ltmp20 and Ltmp21
	.uleb128 Ltmp22-Lfunc_begin4            ;     jumps to Ltmp22
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp21-Lfunc_begin4            ; >> Call Site 3 <<
	.uleb128 Lfunc_end4-Ltmp21              ;   Call between Ltmp21 and Lfunc_end4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end4:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2551:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2551
Lttbase4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_blocker_count_touch
_tg_blocker_count_touch:                ; @tg_blocker_count_touch
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh26:
	adrp	x0, _gLock@PAGE
Lloh27:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_trylock
	cbz	w0, LBB5_2
; %bb.1:
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
LBB5_2:
Lloh28:
	adrp	x8, _gState@PAGE+2376
Lloh29:
	ldr	w8, [x8, _gState@PAGEOFF+2376]
	cmp	w8, #1
	b.ne	LBB5_4
; %bb.3:
Lloh30:
	adrp	x8, _gState@PAGE+2496
Lloh31:
	add	x8, x8, _gState@PAGEOFF+2496
	ldr	d0, [x8]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8]
	ldr	d0, [x8, #16]
	fadd	d0, d0, d1
	str	d0, [x8, #16]
LBB5_4:
Lloh32:
	adrp	x0, _gLock@PAGE
Lloh33:
	add	x0, x0, _gLock@PAGEOFF
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2552
	brk	#0xc471
Ltmp2552:
	b	_pthread_mutex_unlock
	.loh AdrpAdd	Lloh26, Lloh27
	.loh AdrpLdr	Lloh28, Lloh29
	.loh AdrpAdd	Lloh30, Lloh31
	.loh AdrpAdd	Lloh32, Lloh33
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[TouchGuardFillView hitTest:withEvent:]
"-[TouchGuardFillView hitTest:withEvent:]": ; @"\01-[TouchGuardFillView hitTest:withEvent:]"
Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception5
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
	mov	x20, x2
	mov	x19, x0
	mov	x0, x2
	bl	_objc_retain
Ltmp23:
Lloh34:
	adrp	x0, _gLock@PAGE
Lloh35:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_trylock
Ltmp24:
; %bb.1:
	cbnz	w0, LBB6_5
; %bb.2:
Lloh36:
	adrp	x8, _gState@PAGE+2376
Lloh37:
	ldr	w8, [x8, _gState@PAGEOFF+2376]
	cmp	w8, #1
	b.ne	LBB6_4
; %bb.3:
Lloh38:
	adrp	x8, _gState@PAGE+2472
Lloh39:
	add	x8, x8, _gState@PAGEOFF+2472
	ldr	q0, [x8]
	fmov.2d	v1, #1.00000000
	fadd.2d	v0, v0, v1
	str	q0, [x8]
	ldr	d0, [x8, #32]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, #32]
LBB6_4:
Ltmp25:
Lloh40:
	adrp	x0, _gLock@PAGE
Lloh41:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp26:
LBB6_5:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
LBB6_6:
Ltmp27:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB6_5
	.loh AdrpAdd	Lloh34, Lloh35
	.loh AdrpLdr	Lloh36, Lloh37
	.loh AdrpAdd	Lloh38, Lloh39
	.loh AdrpAdd	Lloh40, Lloh41
Lfunc_end5:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table6:
Lexception5:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase5-Lttbaseref5
Lttbaseref5:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end5-Lcst_begin5
Lcst_begin5:
	.uleb128 Lfunc_begin5-Lfunc_begin5      ; >> Call Site 1 <<
	.uleb128 Ltmp23-Lfunc_begin5            ;   Call between Lfunc_begin5 and Ltmp23
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp23-Lfunc_begin5            ; >> Call Site 2 <<
	.uleb128 Ltmp26-Ltmp23                  ;   Call between Ltmp23 and Ltmp26
	.uleb128 Ltmp27-Lfunc_begin5            ;     jumps to Ltmp27
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp26-Lfunc_begin5            ; >> Call Site 3 <<
	.uleb128 Lfunc_end5-Ltmp26              ;   Call between Ltmp26 and Lfunc_end5
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end5:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2553:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2553
Lttbase5:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[TouchGuardFillView touchesBegan:withEvent:]
"-[TouchGuardFillView touchesBegan:withEvent:]": ; @"\01-[TouchGuardFillView touchesBegan:withEvent:]"
Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception6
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
	mov	x20, x3
	mov	x19, x2
	mov	x0, x2
	bl	_objc_retain
	mov	x0, x20
	bl	_objc_retain
Ltmp28:
	bl	_tg_blocker_count_touch
Ltmp29:
LBB7_1:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2554
	brk	#0xc471
Ltmp2554:
	b	_objc_release
LBB7_2:
Ltmp30:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB7_1
Lfunc_end6:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table7:
Lexception6:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase6-Lttbaseref6
Lttbaseref6:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end6-Lcst_begin6
Lcst_begin6:
	.uleb128 Lfunc_begin6-Lfunc_begin6      ; >> Call Site 1 <<
	.uleb128 Ltmp28-Lfunc_begin6            ;   Call between Lfunc_begin6 and Ltmp28
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp28-Lfunc_begin6            ; >> Call Site 2 <<
	.uleb128 Ltmp29-Ltmp28                  ;   Call between Ltmp28 and Ltmp29
	.uleb128 Ltmp30-Lfunc_begin6            ;     jumps to Ltmp30
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp29-Lfunc_begin6            ; >> Call Site 3 <<
	.uleb128 Lfunc_end6-Ltmp29              ;   Call between Ltmp29 and Lfunc_end6
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end6:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2555:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2555
Lttbase6:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[TouchGuardRootView pointInside:withEvent:]
"-[TouchGuardRootView pointInside:withEvent:]": ; @"\01-[TouchGuardRootView pointInside:withEvent:]"
Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception7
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
Ltmp31:
	mov.16b	v0, v9
	mov.16b	v1, v8
	bl	_tg_hit_test_point
Ltmp32:
; %bb.1:
	mov	x20, x0
LBB8_2:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #48               ; 16-byte Folded Reload
	retab
LBB8_3:
Ltmp33:
                                        ; kill: def $w1 killed $w1 killed $x1
	bl	"-[TouchGuardRootView pointInside:withEvent:].cold.1"
	mov	w20, #0                         ; =0x0
	b	LBB8_2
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
	.uleb128 Lfunc_begin7-Lfunc_begin7      ; >> Call Site 1 <<
	.uleb128 Ltmp31-Lfunc_begin7            ;   Call between Lfunc_begin7 and Ltmp31
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp31-Lfunc_begin7            ; >> Call Site 2 <<
	.uleb128 Ltmp32-Ltmp31                  ;   Call between Ltmp31 and Ltmp32
	.uleb128 Ltmp33-Lfunc_begin7            ;     jumps to Ltmp33
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp32-Lfunc_begin7            ; >> Call Site 3 <<
	.uleb128 Lfunc_end7-Ltmp32              ;   Call between Ltmp32 and Lfunc_end7
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end7:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2556:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2556
Lttbase7:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[TouchGuardRootView hitTest:withEvent:]
"-[TouchGuardRootView hitTest:withEvent:]": ; @"\01-[TouchGuardRootView hitTest:withEvent:]"
Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception8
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
Ltmp34:
	mov.16b	v0, v9
	mov.16b	v1, v8
	bl	_tg_hit_test_point
Ltmp35:
; %bb.1:
	cmp	w0, #0
	csel	x20, xzr, x20, eq
	mov	x0, x20
	bl	_objc_retain
LBB9_2:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #48               ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2557
	brk	#0xc471
Ltmp2557:
	b	_objc_autoreleaseReturnValue
LBB9_3:
Ltmp36:
                                        ; kill: def $w1 killed $w1 killed $x1
	bl	"-[TouchGuardRootView hitTest:withEvent:].cold.1"
	mov	x20, #0                         ; =0x0
	b	LBB9_2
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
	.uleb128 Ltmp34-Lfunc_begin8            ;   Call between Lfunc_begin8 and Ltmp34
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp34-Lfunc_begin8            ; >> Call Site 2 <<
	.uleb128 Ltmp35-Ltmp34                  ;   Call between Ltmp34 and Ltmp35
	.uleb128 Ltmp36-Lfunc_begin8            ;     jumps to Ltmp36
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp35-Lfunc_begin8            ; >> Call Site 3 <<
	.uleb128 Lfunc_end8-Ltmp35              ;   Call between Ltmp35 and Lfunc_end8
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end8:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2558:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2558
Lttbase8:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[TouchGuardRootView touchesBegan:withEvent:]
"-[TouchGuardRootView touchesBegan:withEvent:]": ; @"\01-[TouchGuardRootView touchesBegan:withEvent:]"
Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception9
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
Lloh42:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh43:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh44:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x2
	bl	_objc_retain
	str	x20, [sp, #16]                  ; 8-byte Folded Spill
	mov	x0, x20
	bl	_objc_retain
	mov	x0, x19
	bl	_objc_retain
Ltmp37:
Lloh45:
	adrp	x0, _gLock@PAGE
Lloh46:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_trylock
Ltmp38:
; %bb.1:
	cbnz	w0, LBB10_33
; %bb.2:
Lloh47:
	adrp	x8, _gState@PAGE+2376
Lloh48:
	add	x8, x8, _gState@PAGEOFF+2376
	ldrb	w9, [x8, #4]
	ldr	w8, [x8]
Lloh49:
	adrp	x10, _gPoints@PAGE
Lloh50:
	ldr	x10, [x10, _gPoints@PAGEOFF]
	cmp	w9, #1
	ccmp	w8, #2, #0, eq
	ccmp	x10, #0, #4, eq
	b.ne	LBB10_4
; %bb.3:
	adrp	x8, _gState@PAGE+2496
	ldr	d0, [x8, _gState@PAGEOFF+2496]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2496]
Ltmp39:
Lloh51:
	adrp	x0, _gLock@PAGE
Lloh52:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp40:
	b	LBB10_33
LBB10_4:
	adrp	x8, _gState@PAGE+2560
	ldr	d0, [x8, _gState@PAGEOFF+2560]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2560]
Ltmp41:
Lloh53:
	adrp	x0, _gLock@PAGE
Lloh54:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp42:
; %bb.5:
Lloh55:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.602@PAGE
Lloh56:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.602@PAGEOFF]
Ltmp43:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp44:
; %bb.6:
Ltmp45:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp46:
; %bb.7:
	tbnz	w0, #0, LBB10_11
; %bb.8:
Lloh57:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.494@PAGE
Lloh58:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.494@PAGEOFF]
Ltmp47:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp48:
; %bb.9:
Ltmp49:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp50:
; %bb.10:
	tbz	w0, #0, LBB10_33
LBB10_11:
Lloh59:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh60:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
Ltmp51:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp52:
; %bb.12:
	cmp	x0, #1
	b.lt	LBB10_33
; %bb.13:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	mov	x0, x19
	bl	_objc_retain
Lloh61:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.496@PAGE
Lloh62:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.496@PAGEOFF]
Ltmp53:
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x19
	str	x1, [sp, #8]                    ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp54:
; %bb.14:
	mov	x22, x0
	cbz	x0, LBB10_32
; %bb.15:
	ldr	x8, [sp, #48]
Lloh63:
	adrp	x23, _gLock@PAGE
Lloh64:
	add	x23, x23, _gLock@PAGEOFF
Lloh65:
	adrp	x26, _gState@PAGE+2416
Lloh66:
	add	x26, x26, _gState@PAGEOFF+2416
	ldr	x27, [x8]
	fmov	d8, #1.00000000
Lloh67:
	adrp	x24, l__unnamed_cfstring_.605@PAGE
Lloh68:
	add	x24, x24, l__unnamed_cfstring_.605@PAGEOFF
	mov	w20, #1                         ; =0x1
LBB10_16:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB10_17 Depth 2
	mov	x21, #0                         ; =0x0
LBB10_17:                               ;   Parent Loop BB10_16 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	LBB10_19
; %bb.18:                               ;   in Loop: Header=BB10_17 Depth=2
Ltmp56:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp57:
LBB10_19:                               ;   in Loop: Header=BB10_17 Depth=2
	ldr	x8, [sp, #40]
	add	x8, x8, x21, lsl #3
	ldr	x25, [x8]
	mov	x0, x25
	bl	_objc_retain
	strb	wzr, [sp, #31]
Ltmp59:
	add	x1, sp, #31
	mov	x0, x25
	bl	_tg_touch_window_point
Ltmp60:
; %bb.20:                               ;   in Loop: Header=BB10_17 Depth=2
	ldrb	w8, [sp, #31]
	tbz	w8, #0, LBB10_22
; %bb.21:                               ;   in Loop: Header=BB10_17 Depth=2
Ltmp68:
	mov	w0, #2                          ; =0x2
	bl	_tg_record_window_point
Ltmp69:
	b	LBB10_28
LBB10_22:                               ;   in Loop: Header=BB10_17 Depth=2
Ltmp61:
	mov	x0, x23
	bl	_pthread_mutex_lock
Ltmp62:
; %bb.23:                               ;   in Loop: Header=BB10_17 Depth=2
	ldr	d0, [x26]
	fadd	d0, d0, d8
	str	d0, [x26]
	ldrb	w28, [x26, #178]
	tbnz	w28, #0, LBB10_25
; %bb.24:                               ;   in Loop: Header=BB10_17 Depth=2
	adrp	x8, _gState@PAGE+2594
	strb	w20, [x8, _gState@PAGEOFF+2594]
LBB10_25:                               ;   in Loop: Header=BB10_17 Depth=2
Ltmp63:
	mov	x0, x23
	bl	_pthread_mutex_unlock
Ltmp64:
; %bb.26:                               ;   in Loop: Header=BB10_17 Depth=2
	tbnz	w28, #0, LBB10_28
; %bb.27:                               ;   in Loop: Header=BB10_17 Depth=2
Ltmp65:
	mov	x0, x24
	bl	_rl_log
Ltmp66:
LBB10_28:                               ;   in Loop: Header=BB10_17 Depth=2
Ltmp78:
	mov	x0, x25
	bl	_objc_release
Ltmp79:
; %bb.29:                               ;   in Loop: Header=BB10_17 Depth=2
	add	x21, x21, #1
	cmp	x22, x21
	b.ne	LBB10_17
; %bb.30:                               ;   in Loop: Header=BB10_16 Depth=1
Ltmp80:
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x19
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp81:
; %bb.31:                               ;   in Loop: Header=BB10_16 Depth=1
	mov	x22, x0
	cbnz	x0, LBB10_16
LBB10_32:
Ltmp83:
	mov	x0, x19
	bl	_objc_release
Ltmp84:
LBB10_33:
Ltmp85:
	mov	x0, x19
	bl	_objc_release
Ltmp86:
LBB10_34:
Ltmp87:
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp88:
; %bb.35:
Ltmp89:
	mov	x0, x19
	bl	_objc_release
Ltmp90:
; %bb.36:
	ldur	x8, [x29, #-112]
Lloh69:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh70:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh71:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB10_38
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
LBB10_38:
	bl	___stack_chk_fail
LBB10_39:
Ltmp82:
	b	LBB10_42
LBB10_40:
Ltmp55:
	mov	x21, x0
	cbnz	w1, LBB10_51
	b	LBB10_54
LBB10_41:
Ltmp58:
LBB10_42:
	mov	x8, x1
	mov	x21, x0
	cbnz	w8, LBB10_51
	b	LBB10_54
LBB10_43:
Ltmp67:
	b	LBB10_45
LBB10_44:
Ltmp70:
LBB10_45:
	mov	x21, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
	cmp	w1, #1
	b.ne	LBB10_51
; %bb.46:
	mov	x0, x21
	bl	_objc_begin_catch
	mov	x21, x0
	bl	_objc_retain
Ltmp71:
Lloh72:
	adrp	x0, _gLock@PAGE
Lloh73:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp72:
; %bb.47:
	adrp	x8, _gState@PAGE+2416
	ldr	d0, [x8, _gState@PAGEOFF+2416]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2416]
Ltmp73:
Lloh74:
	adrp	x0, _gLock@PAGE
Lloh75:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp74:
; %bb.48:
Ltmp76:
	mov	x0, x21
	bl	_objc_release
Ltmp77:
; %bb.49:
	bl	_objc_end_catch
	b	LBB10_32
LBB10_50:
Ltmp75:
	mov	x22, x1
	mov	x21, x0
	bl	_objc_end_catch
	mov	x1, x22
LBB10_51:
	cmp	w1, #1
	b.ne	LBB10_54
; %bb.52:
	mov	x0, x21
	bl	_objc_begin_catch
Lloh76:
	adrp	x8, __MergedGlobals@PAGE
Lloh77:
	add	x8, x8, __MergedGlobals@PAGEOFF
	mov	w9, #1                          ; =0x1
	ldaddal	w9, w10, [x8]
	add	x8, x8, #4
	stlr	w9, [x8]
	bl	_objc_end_catch
	b	LBB10_34
LBB10_53:
Ltmp91:
	mov	x21, x0
LBB10_54:
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh45, Lloh46
	.loh AdrpLdrGotLdr	Lloh42, Lloh43, Lloh44
	.loh AdrpLdr	Lloh49, Lloh50
	.loh AdrpAdd	Lloh47, Lloh48
	.loh AdrpAdd	Lloh51, Lloh52
	.loh AdrpAdd	Lloh53, Lloh54
	.loh AdrpLdr	Lloh55, Lloh56
	.loh AdrpLdr	Lloh57, Lloh58
	.loh AdrpLdr	Lloh59, Lloh60
	.loh AdrpLdr	Lloh61, Lloh62
	.loh AdrpAdd	Lloh67, Lloh68
	.loh AdrpAdd	Lloh65, Lloh66
	.loh AdrpAdd	Lloh63, Lloh64
	.loh AdrpLdrGotLdr	Lloh69, Lloh70, Lloh71
	.loh AdrpAdd	Lloh72, Lloh73
	.loh AdrpAdd	Lloh74, Lloh75
	.loh AdrpAdd	Lloh76, Lloh77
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
	.uleb128 Ltmp37-Lfunc_begin9            ;   Call between Lfunc_begin9 and Ltmp37
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp37-Lfunc_begin9            ; >> Call Site 2 <<
	.uleb128 Ltmp52-Ltmp37                  ;   Call between Ltmp37 and Ltmp52
	.uleb128 Ltmp55-Lfunc_begin9            ;     jumps to Ltmp55
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp52-Lfunc_begin9            ; >> Call Site 3 <<
	.uleb128 Ltmp53-Ltmp52                  ;   Call between Ltmp52 and Ltmp53
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp53-Lfunc_begin9            ; >> Call Site 4 <<
	.uleb128 Ltmp54-Ltmp53                  ;   Call between Ltmp53 and Ltmp54
	.uleb128 Ltmp55-Lfunc_begin9            ;     jumps to Ltmp55
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp56-Lfunc_begin9            ; >> Call Site 5 <<
	.uleb128 Ltmp57-Ltmp56                  ;   Call between Ltmp56 and Ltmp57
	.uleb128 Ltmp58-Lfunc_begin9            ;     jumps to Ltmp58
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp57-Lfunc_begin9            ; >> Call Site 6 <<
	.uleb128 Ltmp59-Ltmp57                  ;   Call between Ltmp57 and Ltmp59
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp59-Lfunc_begin9            ; >> Call Site 7 <<
	.uleb128 Ltmp69-Ltmp59                  ;   Call between Ltmp59 and Ltmp69
	.uleb128 Ltmp70-Lfunc_begin9            ;     jumps to Ltmp70
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp61-Lfunc_begin9            ; >> Call Site 8 <<
	.uleb128 Ltmp66-Ltmp61                  ;   Call between Ltmp61 and Ltmp66
	.uleb128 Ltmp67-Lfunc_begin9            ;     jumps to Ltmp67
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp78-Lfunc_begin9            ; >> Call Site 9 <<
	.uleb128 Ltmp79-Ltmp78                  ;   Call between Ltmp78 and Ltmp79
	.uleb128 Ltmp91-Lfunc_begin9            ;     jumps to Ltmp91
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp80-Lfunc_begin9            ; >> Call Site 10 <<
	.uleb128 Ltmp81-Ltmp80                  ;   Call between Ltmp80 and Ltmp81
	.uleb128 Ltmp82-Lfunc_begin9            ;     jumps to Ltmp82
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp83-Lfunc_begin9            ; >> Call Site 11 <<
	.uleb128 Ltmp90-Ltmp83                  ;   Call between Ltmp83 and Ltmp90
	.uleb128 Ltmp91-Lfunc_begin9            ;     jumps to Ltmp91
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp90-Lfunc_begin9            ; >> Call Site 12 <<
	.uleb128 Ltmp71-Ltmp90                  ;   Call between Ltmp90 and Ltmp71
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp71-Lfunc_begin9            ; >> Call Site 13 <<
	.uleb128 Ltmp74-Ltmp71                  ;   Call between Ltmp71 and Ltmp74
	.uleb128 Ltmp75-Lfunc_begin9            ;     jumps to Ltmp75
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp76-Lfunc_begin9            ; >> Call Site 14 <<
	.uleb128 Ltmp77-Ltmp76                  ;   Call between Ltmp76 and Ltmp77
	.uleb128 Ltmp91-Lfunc_begin9            ;     jumps to Ltmp91
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp77-Lfunc_begin9            ; >> Call Site 15 <<
	.uleb128 Lfunc_end9-Ltmp77              ;   Call between Ltmp77 and Lfunc_end9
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
Ltmp2559:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2559
Lttbase9:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function touchguard_start_recording
lCPI11_0:
	.quad	0x4082c00000000000              ; double 600
lCPI11_1:
	.quad	0x41cdcd6500000000              ; double 1.0E+9
lCPI11_2:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_start_recording
	.p2align	2
_touchguard_start_recording:            ; @touchguard_start_recording
Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception10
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
	cbz	x0, LBB11_4
; %bb.1:
	str	xzr, [x19]
	ldrb	w8, [x20, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB11_31
; %bb.2:
Lloh78:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh79:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh80:
	ldr	w8, [x8]
Lloh81:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh82:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh83:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB11_6
; %bb.3:
	mov	w0, #0                          ; =0x0
Lloh84:
	adrp	x8, l__unnamed_cfstring_.25@PAGE
Lloh85:
	add	x8, x8, l__unnamed_cfstring_.25@PAGEOFF
	b	LBB11_32
LBB11_4:
	ldrb	w8, [x20, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB11_60
; %bb.5:
Lloh86:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh87:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh88:
	ldr	w8, [x8]
Lloh89:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh90:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh91:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB11_60
LBB11_6:
Lloh92:
	adrp	x8, __MergedGlobals@PAGE
Lloh93:
	add	x8, x8, __MergedGlobals@PAGEOFF
	add	x9, x8, #4
	stlr	wzr, [x9]
	stlr	wzr, [x8]
Ltmp92:
Lloh94:
	adrp	x0, _gLock@PAGE
Lloh95:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp93:
; %bb.7:
	adrp	x8, _gState@PAGE+2595
	strb	wzr, [x8, _gState@PAGEOFF+2595]
Ltmp94:
Lloh96:
	adrp	x0, _gLock@PAGE
Lloh97:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp95:
; %bb.8:
Lloh98:
	adrp	x8, _gScriptOwned@PAGE
	strb	wzr, [x8, _gScriptOwned@PAGEOFF]
Lloh99:
	adrp	x8, _gScriptOwner@PAGE
	ldr	x0, [x8, _gScriptOwner@PAGEOFF]
	str	xzr, [x8, _gScriptOwner@PAGEOFF]
	bl	_objc_release
Lloh100:
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Lloh101:
	adrp	x8, _gPrefEnabledValid@PAGE
	strb	wzr, [x8, _gPrefEnabledValid@PAGEOFF]
Ltmp96:
	bl	_tg_drop_stale_window_if_needed
Ltmp97:
; %bb.9:
Ltmp98:
	mov	w0, #1                          ; =0x1
	bl	_tg_apply_state
Ltmp99:
; %bb.10:
	ldrb	w8, [x20, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB11_33
; %bb.11:
Ltmp101:
Lloh102:
	adrp	x0, _gLock@PAGE
Lloh103:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp102:
; %bb.12:
Lloh104:
	adrp	x8, _gState@PAGE+8
Lloh105:
	ldr	d0, [x8, _gState@PAGEOFF+8]
	frinta	d0, d0
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
Lloh106:
	adrp	x9, lCPI11_0@PAGE
Lloh107:
	ldr	d1, [x9, lCPI11_0@PAGEOFF]
	fcmp	d0, d1
	fcsel	d1, d1, d0, gt
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x8, x9
	fmov	d2, #5.00000000
	fccmp	d0, d2, #8, le
	fcsel	d8, d2, d1, mi
	adrp	x20, _gPoints@PAGE
	ldr	x8, [x20, _gPoints@PAGEOFF]
	cbnz	x8, LBB11_14
; %bb.13:
	mov	w0, #8192                       ; =0x2000
	mov	w1, #16                         ; =0x10
	bl	_calloc
	str	x0, [x20, _gPoints@PAGEOFF]
	cbz	x0, LBB11_47
LBB11_14:
Lloh108:
	adrp	x8, _gPointCount@PAGE
	str	wzr, [x8, _gPointCount@PAGEOFF]
Lloh109:
	adrp	x8, _gState@PAGE+2380
Lloh110:
	add	x8, x8, _gState@PAGEOFF+2380
	strh	wzr, [x8, #212]
	strb	wzr, [x8, #214]
	stur	xzr, [x8, #36]
	stur	xzr, [x8, #28]
	movi.2d	v0, #0000000000000000
	stur	q0, [x8, #92]
	stur	q0, [x8, #108]
	stur	q0, [x8, #124]
	stur	q0, [x8, #140]
	stur	q0, [x8, #156]
	stur	q0, [x8, #172]
	mov	w9, #1                          ; =0x1
	strb	w9, [x8]
Ltmp103:
	bl	_CACurrentMediaTime
Ltmp104:
; %bb.15:
Lloh111:
	adrp	x8, _gState@PAGE+2376
Lloh112:
	add	x8, x8, _gState@PAGEOFF+2376
	fadd	d1, d8, d0
	stp	d0, d1, [x8, #16]
	ldr	w9, [x8, #8]
	add	w22, w9, #1
	str	w22, [x8, #8]
	ldrb	w9, [x8, #219]
	cmp	w9, #0
	mov	w10, #2                         ; =0x2
	csel	w10, wzr, w10, ne
	str	w10, [x8]
	eor	w21, w9, #0x1
LBB11_16:
Ltmp105:
Lloh113:
	adrp	x0, _gLock@PAGE
Lloh114:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp106:
; %bb.17:
	ldr	x8, [x20, _gPoints@PAGEOFF]
	cbz	x8, LBB11_35
; %bb.18:
	tbz	w21, #0, LBB11_37
; %bb.19:
Ltmp111:
	bl	_tg_window_ensure
Ltmp112:
; %bb.20:
	tbz	w0, #0, LBB11_41
; %bb.21:
Ltmp119:
	mov	w0, #1                          ; =0x1
	bl	_tg_window_show
Ltmp120:
; %bb.22:
Ltmp121:
	bl	_tg_start_timer
Ltmp122:
; %bb.23:
Ltmp123:
	bl	_tg_schedule_rings
Ltmp124:
; %bb.24:
Ltmp125:
	mov	w0, #1                          ; =0x1
	bl	_tg_send_event_set_active
Ltmp126:
; %bb.25:
Ltmp128:
Lloh115:
	adrp	x0, _gLock@PAGE
Lloh116:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp129:
; %bb.26:
Lloh117:
	adrp	x8, _gState@PAGE+2428
Lloh118:
	add	x8, x8, _gState@PAGEOFF+2428
	ldur	d9, [x8, #12]
	ldur	d10, [x8, #20]
	ldp	w21, w20, [x8]
Ltmp130:
Lloh119:
	adrp	x0, _gLock@PAGE
Lloh120:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp131:
; %bb.27:
Lloh121:
	adrp	x8, l__unnamed_cfstring_.49@PAGE
Lloh122:
	add	x8, x8, l__unnamed_cfstring_.49@PAGEOFF
Lloh123:
	adrp	x9, l__unnamed_cfstring_.46@PAGE
Lloh124:
	add	x9, x9, l__unnamed_cfstring_.46@PAGEOFF
	cmp	w21, #1
	csel	x8, x9, x8, eq
	adrp	x9, _gWindowShown@PAGE
	ldrb	w9, [x9, _gWindowShown@PAGEOFF]
Lloh125:
	adrp	x10, _gBounds@PAGE+16
Lloh126:
	add	x10, x10, _gBounds@PAGEOFF+16
	ldp	d0, d1, [x10]
	adrp	x10, _gSendEventInstalled@PAGE
	ldrb	w10, [x10, _gSendEventInstalled@PAGEOFF]
Lloh127:
	adrp	x11, _gSendEventActive@PAGE
Lloh128:
	add	x11, x11, _gSendEventActive@PAGEOFF
	ldar	w11, [x11]
	cmp	w11, #0
	cset	w11, ne
Ltmp132:
	stp	d0, d1, [sp, #48]
	stp	x8, x9, [sp, #32]
	str	x20, [sp, #24]
	stp	d9, d10, [sp, #8]
	str	d8, [sp]
Lloh129:
	adrp	x0, l__unnamed_cfstring_.43@PAGE
Lloh130:
	add	x0, x0, l__unnamed_cfstring_.43@PAGEOFF
	stp	x10, x11, [sp, #64]
	bl	_rl_log
Ltmp133:
; %bb.28:
Lloh131:
	adrp	x8, lCPI11_1@PAGE
Lloh132:
	ldr	d0, [x8, lCPI11_1@PAGEOFF]
	fmul	d0, d8, d0
	fcvtzs	x1, d0
	mov	x0, #0                          ; =0x0
	bl	_dispatch_time
	mov	x21, x0
Ltmp134:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp135:
; %bb.29:
	mov	x20, x0
	add	x8, sp, #80
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #80]
Lloh133:
	adrp	x9, lCPI11_2@PAGE
Lloh134:
	ldr	d0, [x9, lCPI11_2@PAGEOFF]
	str	d0, [sp, #88]
	add	x8, x8, #16
Lloh135:
	adrp	x9, "___block_descriptor_44_e5_v8?0l"@PAGE
Lloh136:
	add	x9, x9, "___block_descriptor_44_e5_v8?0l"@PAGEOFF
	adrp	x16, ___touchguard_start_recording_block_invoke@PAGE
	add	x16, x16, ___touchguard_start_recording_block_invoke@PAGEOFF
	pacia	x16, x8
	stp	x16, x9, [sp, #96]
	str	w22, [sp, #120]
	str	d8, [sp, #112]
Ltmp136:
	add	x0, sp, #80
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp137:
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
	b	LBB11_61
LBB11_31:
	mov	w0, #0                          ; =0x0
Lloh137:
	adrp	x8, l__unnamed_cfstring_.22@PAGE
Lloh138:
	add	x8, x8, l__unnamed_cfstring_.22@PAGEOFF
LBB11_32:
	str	x8, [x19]
	b	LBB11_61
LBB11_33:
	cbz	x19, LBB11_60
; %bb.34:
	mov	w0, #0                          ; =0x0
Lloh139:
	adrp	x8, l__unnamed_cfstring_.28@PAGE
Lloh140:
	add	x8, x8, l__unnamed_cfstring_.28@PAGEOFF
	b	LBB11_32
LBB11_35:
	cbz	x19, LBB11_60
; %bb.36:
	mov	w0, #0                          ; =0x0
Lloh141:
	adrp	x8, l__unnamed_cfstring_.31@PAGE
Lloh142:
	add	x8, x8, l__unnamed_cfstring_.31@PAGEOFF
	b	LBB11_32
LBB11_37:
Ltmp107:
Lloh143:
	adrp	x0, _gLock@PAGE
Lloh144:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp108:
; %bb.38:
Lloh145:
	adrp	x8, _gState@PAGE+2376
Lloh146:
	add	x8, x8, _gState@PAGEOFF+2376
	strb	wzr, [x8, #4]
	ldr	w9, [x8, #8]
	add	w9, w9, #1
	str	w9, [x8, #8]
	str	wzr, [x8]
Ltmp109:
Lloh147:
	adrp	x0, _gLock@PAGE
Lloh148:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp110:
; %bb.39:
	cbz	x19, LBB11_60
; %bb.40:
Lloh149:
	adrp	x8, _gLastError@PAGE
Lloh150:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh151:
	adrp	x9, l__unnamed_cfstring_.34@PAGE
Lloh152:
	add	x9, x9, l__unnamed_cfstring_.34@PAGEOFF
	b	LBB11_46
LBB11_41:
Ltmp113:
Lloh153:
	adrp	x0, _gLock@PAGE
Lloh154:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp114:
; %bb.42:
Lloh155:
	adrp	x8, _gState@PAGE+2376
Lloh156:
	add	x8, x8, _gState@PAGEOFF+2376
	strb	wzr, [x8, #4]
	ldr	w9, [x8, #8]
	add	w9, w9, #1
	str	w9, [x8, #8]
	str	wzr, [x8]
Ltmp115:
Lloh157:
	adrp	x0, _gLock@PAGE
Lloh158:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp116:
; %bb.43:
	adrp	x20, _gLastError@PAGE
	ldr	x8, [x20, _gLastError@PAGEOFF]
Lloh159:
	adrp	x9, l__unnamed_cfstring_.37@PAGE
Lloh160:
	add	x9, x9, l__unnamed_cfstring_.37@PAGEOFF
	cmp	x8, #0
	csel	x0, x9, x8, eq
Ltmp117:
	bl	_tg_enter_failsafe
Ltmp118:
; %bb.44:
	cbz	x19, LBB11_60
; %bb.45:
	ldr	x8, [x20, _gLastError@PAGEOFF]
Lloh161:
	adrp	x9, l__unnamed_cfstring_.40@PAGE
Lloh162:
	add	x9, x9, l__unnamed_cfstring_.40@PAGEOFF
LBB11_46:
	cmp	x8, #0
	csel	x20, x9, x8, eq
	mov	x0, x20
	bl	_objc_retainAutorelease
	mov	w0, #0                          ; =0x0
	str	x20, [x19]
	b	LBB11_61
LBB11_47:
	mov	w22, #0                         ; =0x0
	mov	w21, #0                         ; =0x0
	b	LBB11_16
LBB11_48:
Ltmp138:
	b	LBB11_51
LBB11_49:
Ltmp127:
	b	LBB11_51
LBB11_50:
Ltmp100:
LBB11_51:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB11_63
; %bb.52:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Ltmp139:
Lloh163:
	adrp	x0, _gLock@PAGE
Lloh164:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp140:
; %bb.53:
Lloh165:
	adrp	x8, _gState@PAGE+2376
Lloh166:
	add	x8, x8, _gState@PAGEOFF+2376
	strb	wzr, [x8, #4]
	str	wzr, [x8]
Ltmp141:
Lloh167:
	adrp	x0, _gLock@PAGE
Lloh168:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp142:
; %bb.54:
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh169:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh170:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp143:
	str	x20, [sp]
Lloh171:
	adrp	x2, l__unnamed_cfstring_.62@PAGE
Lloh172:
	add	x2, x2, l__unnamed_cfstring_.62@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp144:
; %bb.55:
Ltmp145:
	mov	x22, x0
	bl	_tg_enter_failsafe
Ltmp146:
; %bb.56:
	mov	x0, x22
	bl	_objc_release
	cbz	x19, LBB11_59
; %bb.57:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp147:
	str	x20, [sp]
Lloh173:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh174:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp148:
; %bb.58:
	bl	_objc_autorelease
	str	x0, [x19]
LBB11_59:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
LBB11_60:
	mov	w0, #0                          ; =0x0
LBB11_61:
	ldp	x29, x30, [sp, #208]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #192]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #176]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #160]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #144]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #128]            ; 16-byte Folded Reload
	add	sp, sp, #224
	retab
LBB11_62:
Ltmp149:
	mov	x20, x0
	bl	_objc_end_catch
LBB11_63:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh81, Lloh82, Lloh83
	.loh AdrpLdrGotLdr	Lloh78, Lloh79, Lloh80
	.loh AdrpAdd	Lloh84, Lloh85
	.loh AdrpLdrGotLdr	Lloh89, Lloh90, Lloh91
	.loh AdrpLdrGotLdr	Lloh86, Lloh87, Lloh88
	.loh AdrpAdd	Lloh94, Lloh95
	.loh AdrpAdd	Lloh92, Lloh93
	.loh AdrpAdd	Lloh96, Lloh97
	.loh AdrpAdrp	Lloh100, Lloh101
	.loh AdrpAdrp	Lloh98, Lloh99
	.loh AdrpAdd	Lloh102, Lloh103
	.loh AdrpLdr	Lloh106, Lloh107
	.loh AdrpLdr	Lloh104, Lloh105
	.loh AdrpAdd	Lloh109, Lloh110
	.loh AdrpAdrp	Lloh108, Lloh109
	.loh AdrpAdd	Lloh111, Lloh112
	.loh AdrpAdd	Lloh113, Lloh114
	.loh AdrpAdd	Lloh115, Lloh116
	.loh AdrpAdd	Lloh119, Lloh120
	.loh AdrpAdd	Lloh117, Lloh118
	.loh AdrpAdd	Lloh129, Lloh130
	.loh AdrpAdd	Lloh127, Lloh128
	.loh AdrpAdd	Lloh125, Lloh126
	.loh AdrpAdd	Lloh123, Lloh124
	.loh AdrpAdd	Lloh121, Lloh122
	.loh AdrpLdr	Lloh131, Lloh132
	.loh AdrpAdd	Lloh135, Lloh136
	.loh AdrpAdrp	Lloh133, Lloh135
	.loh AdrpLdr	Lloh133, Lloh134
	.loh AdrpAdd	Lloh137, Lloh138
	.loh AdrpAdd	Lloh139, Lloh140
	.loh AdrpAdd	Lloh141, Lloh142
	.loh AdrpAdd	Lloh143, Lloh144
	.loh AdrpAdd	Lloh147, Lloh148
	.loh AdrpAdd	Lloh145, Lloh146
	.loh AdrpAdd	Lloh151, Lloh152
	.loh AdrpLdr	Lloh149, Lloh150
	.loh AdrpAdd	Lloh153, Lloh154
	.loh AdrpAdd	Lloh157, Lloh158
	.loh AdrpAdd	Lloh155, Lloh156
	.loh AdrpAdd	Lloh159, Lloh160
	.loh AdrpAdd	Lloh161, Lloh162
	.loh AdrpAdd	Lloh163, Lloh164
	.loh AdrpAdd	Lloh167, Lloh168
	.loh AdrpAdd	Lloh165, Lloh166
	.loh AdrpAdd	Lloh171, Lloh172
	.loh AdrpLdr	Lloh169, Lloh170
	.loh AdrpAdd	Lloh173, Lloh174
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
	.uleb128 Ltmp92-Lfunc_begin10           ; >> Call Site 1 <<
	.uleb128 Ltmp95-Ltmp92                  ;   Call between Ltmp92 and Ltmp95
	.uleb128 Ltmp100-Lfunc_begin10          ;     jumps to Ltmp100
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp95-Lfunc_begin10           ; >> Call Site 2 <<
	.uleb128 Ltmp96-Ltmp95                  ;   Call between Ltmp95 and Ltmp96
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp96-Lfunc_begin10           ; >> Call Site 3 <<
	.uleb128 Ltmp99-Ltmp96                  ;   Call between Ltmp96 and Ltmp99
	.uleb128 Ltmp100-Lfunc_begin10          ;     jumps to Ltmp100
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp101-Lfunc_begin10          ; >> Call Site 4 <<
	.uleb128 Ltmp126-Ltmp101                ;   Call between Ltmp101 and Ltmp126
	.uleb128 Ltmp127-Lfunc_begin10          ;     jumps to Ltmp127
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp128-Lfunc_begin10          ; >> Call Site 5 <<
	.uleb128 Ltmp137-Ltmp128                ;   Call between Ltmp128 and Ltmp137
	.uleb128 Ltmp138-Lfunc_begin10          ;     jumps to Ltmp138
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp137-Lfunc_begin10          ; >> Call Site 6 <<
	.uleb128 Ltmp107-Ltmp137                ;   Call between Ltmp137 and Ltmp107
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp107-Lfunc_begin10          ; >> Call Site 7 <<
	.uleb128 Ltmp118-Ltmp107                ;   Call between Ltmp107 and Ltmp118
	.uleb128 Ltmp127-Lfunc_begin10          ;     jumps to Ltmp127
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp118-Lfunc_begin10          ; >> Call Site 8 <<
	.uleb128 Ltmp139-Ltmp118                ;   Call between Ltmp118 and Ltmp139
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp139-Lfunc_begin10          ; >> Call Site 9 <<
	.uleb128 Ltmp146-Ltmp139                ;   Call between Ltmp139 and Ltmp146
	.uleb128 Ltmp149-Lfunc_begin10          ;     jumps to Ltmp149
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp146-Lfunc_begin10          ; >> Call Site 10 <<
	.uleb128 Ltmp147-Ltmp146                ;   Call between Ltmp146 and Ltmp147
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp147-Lfunc_begin10          ; >> Call Site 11 <<
	.uleb128 Ltmp148-Ltmp147                ;   Call between Ltmp147 and Ltmp148
	.uleb128 Ltmp149-Lfunc_begin10          ;     jumps to Ltmp149
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp148-Lfunc_begin10          ; >> Call Site 12 <<
	.uleb128 Lfunc_end10-Ltmp148            ;   Call between Ltmp148 and Lfunc_end10
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end10:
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
Ltmp2560:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2560
Lttbase10:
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
Lloh175:
	adrp	x9, _g_inj_sbpid@GOTPAGE
Lloh176:
	ldr	x9, [x9, _g_inj_sbpid@GOTPAGEOFF]
Lloh177:
	ldr	x9, [x9]
	adrp	x19, _gWindowSBpid@PAGE
	ldr	x10, [x19, _gWindowSBpid@PAGEOFF]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	ccmp	x10, #0, #4, ne
	ccmp	x10, x9, #4, ne
	b.eq	LBB12_4
; %bb.1:
	stp	x10, x9, [sp]
Lloh178:
	adrp	x0, l__unnamed_cfstring_.619@PAGE
Lloh179:
	add	x0, x0, l__unnamed_cfstring_.619@PAGEOFF
	bl	_rl_log
	bl	_tg_forget_window
Lloh180:
	adrp	x8, _gOrientNotifStarted@PAGE
	strb	wzr, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh181:
	adrp	x8, _gHaveRotation@PAGE
	strb	wzr, [x8, _gHaveRotation@PAGEOFF]
Lloh182:
	adrp	x8, _gLastOrientPoll@PAGE
	str	xzr, [x8, _gLastOrientPoll@PAGEOFF]
Lloh183:
	adrp	x8, _gDetectedRotation@PAGE
	str	wzr, [x8, _gDetectedRotation@PAGEOFF]
Lloh184:
	adrp	x8, _gRotationSource@PAGE
	ldr	x0, [x8, _gRotationSource@PAGEOFF]
Lloh185:
	adrp	x9, l__unnamed_cfstring_.19@PAGE
Lloh186:
	add	x9, x9, l__unnamed_cfstring_.19@PAGEOFF
	str	x9, [x8, _gRotationSource@PAGEOFF]
	bl	_objc_release
Lloh187:
	adrp	x0, _gLock@PAGE
Lloh188:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
	adrp	x8, _gState@PAGE+2380
	ldrb	w8, [x8, _gState@PAGEOFF+2380]
	cmp	w8, #1
	b.ne	LBB12_3
; %bb.2:
Lloh189:
	adrp	x8, _gState@PAGE+2380
Lloh190:
	add	x8, x8, _gState@PAGEOFF+2380
	strb	wzr, [x8]
	ldr	w9, [x8, #4]
	add	w9, w9, #1
	str	w9, [x8, #4]
	adrp	x8, _gPointCount@PAGE
	str	wzr, [x8, _gPointCount@PAGEOFF]
LBB12_3:
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Lloh191:
	adrp	x0, _gLock@PAGE
Lloh192:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	ldr	x8, [x20, _gWin@PAGEOFF]
LBB12_4:
	cbnz	x8, LBB12_6
; %bb.5:
	str	xzr, [x19, _gWindowSBpid@PAGEOFF]
LBB12_6:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
	.loh AdrpLdrGotLdr	Lloh175, Lloh176, Lloh177
	.loh AdrpAdd	Lloh187, Lloh188
	.loh AdrpAdd	Lloh185, Lloh186
	.loh AdrpAdrp	Lloh183, Lloh184
	.loh AdrpAdrp	Lloh182, Lloh183
	.loh AdrpAdrp	Lloh181, Lloh182
	.loh AdrpAdrp	Lloh180, Lloh181
	.loh AdrpAdd	Lloh178, Lloh179
	.loh AdrpAdd	Lloh189, Lloh190
	.loh AdrpAdd	Lloh191, Lloh192
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tg_apply_state
lCPI13_0:
	.quad	0x4046800000000000              ; double 45
lCPI13_1:
	.quad	0x4082c00000000000              ; double 600
lCPI13_2:
	.quad	0x408f400000000000              ; double 1000
lCPI13_3:
	.quad	0x4072c00000000000              ; double 300
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0
lCPI13_4:
	.quad	0x0000000000000000              ; double 0
	.quad	0x4038000000000000              ; double 24
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_tg_apply_state:                        ; @tg_apply_state
Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception11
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
Lloh193:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh194:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh195:
	ldr	x8, [x8]
	stur	x8, [x29, #-168]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB13_216
; %bb.1:
Lloh196:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh197:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh198:
	ldr	w8, [x8]
Lloh199:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh200:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh201:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB13_6
; %bb.2:
Ltmp446:
Lloh202:
	adrp	x0, _gLock@PAGE
Lloh203:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp447:
; %bb.3:
Lloh204:
	adrp	x8, _gState@PAGE+2376
Lloh205:
	add	x8, x8, _gState@PAGEOFF+2376
	str	wzr, [x8]
	strb	wzr, [x8, #4]
Ltmp448:
Lloh206:
	adrp	x0, _gLock@PAGE
Lloh207:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp449:
; %bb.4:
Ltmp450:
	bl	_tg_forget_window
Ltmp451:
; %bb.5:
	adrp	x8, _gAppliedSBpid@PAGE
	str	xzr, [x8, _gAppliedSBpid@PAGEOFF]
	b	LBB13_216
LBB13_6:
Ltmp150:
	mov	x20, x0
	bl	_tg_check_failures
Ltmp151:
; %bb.7:
Ltmp152:
	bl	_tg_drop_stale_window_if_needed
Ltmp153:
; %bb.8:
	adrp	x8, _gScriptOwned@PAGE
	ldrb	w8, [x8, _gScriptOwned@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB13_11
; %bb.9:
Ltmp442:
	bl	_tg_refresh_geometry
Ltmp443:
; %bb.10:
Ltmp444:
	bl	_tg_apply_effective_state
Ltmp445:
	b	LBB13_216
LBB13_11:
Ltmp154:
Lloh208:
	adrp	x0, l__unnamed_cfstring_.188@PAGE
Lloh209:
	add	x0, x0, l__unnamed_cfstring_.188@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_tg_pref_bool
	str	w0, [sp, #200]                  ; 4-byte Folded Spill
Ltmp155:
; %bb.12:
Ltmp157:
Lloh210:
	adrp	x0, l__unnamed_cfstring_.191@PAGE
Lloh211:
	add	x0, x0, l__unnamed_cfstring_.191@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_tg_pref_bool
Ltmp158:
; %bb.13:
Ltmp160:
	mov	x21, x0
Lloh212:
	adrp	x0, l__unnamed_cfstring_.194@PAGE
Lloh213:
	add	x0, x0, l__unnamed_cfstring_.194@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_tg_pref_bool
Ltmp161:
; %bb.14:
Ltmp163:
	str	w0, [sp, #196]                  ; 4-byte Folded Spill
Lloh214:
	adrp	x0, l__unnamed_cfstring_.206@PAGE
Lloh215:
	add	x0, x0, l__unnamed_cfstring_.206@PAGEOFF
Lloh216:
	adrp	x8, lCPI13_0@PAGE
Lloh217:
	ldr	d0, [x8, lCPI13_0@PAGEOFF]
	bl	_tg_pref_double
Ltmp164:
; %bb.15:
	frinta	d0, d0
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
Lloh218:
	adrp	x9, lCPI13_1@PAGE
Lloh219:
	ldr	d1, [x9, lCPI13_1@PAGEOFF]
	fcmp	d0, d1
	fcsel	d1, d1, d0, gt
	mov	x19, #9218868437227405311       ; =0x7fefffffffffffff
	cmp	x8, x19
	fmov	d2, #5.00000000
	fccmp	d0, d2, #8, le
	fcsel	d14, d2, d1, mi
Ltmp166:
Lloh220:
	adrp	x0, l__unnamed_cfstring_.210@PAGE
Lloh221:
	add	x0, x0, l__unnamed_cfstring_.210@PAGEOFF
	fmov	d0, #24.00000000
	bl	_tg_pref_double
Ltmp167:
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
Ltmp169:
Lloh222:
	adrp	x0, l__unnamed_cfstring_.215@PAGE
Lloh223:
	add	x0, x0, l__unnamed_cfstring_.215@PAGEOFF
	fmov	d0, #3.00000000
	bl	_tg_pref_double
Ltmp170:
; %bb.17:
	str	w21, [sp, #180]                 ; 4-byte Folded Spill
	frinta	d0, d0
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
Lloh224:
	adrp	x9, lCPI13_2@PAGE
Lloh225:
	ldr	d1, [x9, lCPI13_2@PAGEOFF]
	fcmp	d0, d1
	fcsel	d1, d1, d0, gt
	cmp	x8, x19
	fccmp	d0, d8, #8, le
	fcsel	d15, d8, d1, mi
Ltmp172:
Lloh226:
	adrp	x0, l__unnamed_cfstring_.220@PAGE
Lloh227:
	add	x0, x0, l__unnamed_cfstring_.220@PAGEOFF
	fmov	d0, #24.00000000
	bl	_tg_pref_double
Ltmp173:
; %bb.18:
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
Lloh228:
	adrp	x9, lCPI13_3@PAGE
Lloh229:
	ldr	d1, [x9, lCPI13_3@PAGEOFF]
	fcmp	d0, d1
	fcsel	d1, d1, d0, gt
	cmp	x8, x19
	fmov	d2, #2.00000000
	fccmp	d0, d2, #8, le
	fcsel	d13, d2, d1, mi
Ltmp174:
	bl	_tg_refresh_geometry
Ltmp175:
; %bb.19:
Ltmp177:
Lloh230:
	adrp	x0, _gLock@PAGE
Lloh231:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp178:
; %bb.20:
Lloh232:
	adrp	x8, _gState@PAGE+2424
Lloh233:
	add	x8, x8, _gState@PAGEOFF+2424
	ldr	w21, [x8]
	ldp	d8, d9, [x8, #16]
Ltmp179:
Lloh234:
	adrp	x0, _gLock@PAGE
Lloh235:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp180:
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
	cbz	w20, LBB13_73
; %bb.22:
Ltmp182:
Lloh236:
	adrp	x0, l__unnamed_cfstring_.80@PAGE
Lloh237:
	add	x0, x0, l__unnamed_cfstring_.80@PAGEOFF
Lloh238:
	adrp	x1, l__unnamed_cfstring_.624@PAGE
Lloh239:
	add	x1, x1, l__unnamed_cfstring_.624@PAGEOFF
	bl	_tg_pref_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp183:
; %bb.23:
	mov	x23, x0
	bl	_objc_retain
Lloh240:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh241:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp184:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp185:
; %bb.24:
Ltmp186:
	mov	x0, x23
	bl	_objc_opt_isKindOfClass
Ltmp187:
; %bb.25:
	tbz	w0, #0, LBB13_74
; %bb.26:
Lloh242:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.566@PAGE
Lloh243:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.566@PAGEOFF]
Ltmp188:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp189:
; %bb.27:
	cbz	x0, LBB13_74
; %bb.28:
Lloh244:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.629@PAGE
Lloh245:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.629@PAGEOFF]
Ltmp190:
	mov	x0, x23
	mov	w2, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
Ltmp191:
; %bb.29:
	ldr	x2, [sp, #216]                  ; 8-byte Folded Reload
	cbz	x2, LBB13_75
; %bb.30:
Lloh246:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.630@PAGE
Lloh247:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.630@PAGEOFF]
Lloh248:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.632@PAGE
Lloh249:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.632@PAGEOFF]
Ltmp192:
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]                  ; 8-byte Folded Spill
Ltmp193:
LBB13_31:
Lloh250:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.494@PAGE
Lloh251:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.494@PAGEOFF]
Ltmp195:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp196:
; %bb.32:
Ltmp197:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp198:
; %bb.33:
	tbz	w0, #0, LBB13_76
; %bb.34:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #256]
	ldr	x19, [sp, #224]                 ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
Lloh252:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.496@PAGE
Lloh253:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.496@PAGEOFF]
Ltmp199:
	add	x2, sp, #256
	add	x3, sp, #2632
	mov	x0, x19
	str	x1, [sp, #168]                  ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp200:
; %bb.35:
	mov	x19, x0
	cbz	x0, LBB13_77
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.491@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.498@PAGE
	movi.2d	v0, #0000000000000000
	fcsel	d8, d8, d0, ne
	fcsel	d9, d9, d0, ne
LBB13_37:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB13_38 Depth 2
	mov	x25, #0                         ; =0x0
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.491@PAGEOFF]
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.498@PAGEOFF]
	str	x8, [sp, #208]                  ; 8-byte Folded Spill
LBB13_38:                               ;   Parent Loop BB13_37 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	LBB13_40
; %bb.39:                               ;   in Loop: Header=BB13_38 Depth=2
Ltmp201:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp202:
LBB13_40:                               ;   in Loop: Header=BB13_38 Depth=2
	ldr	w8, [sp, #204]                  ; 4-byte Folded Reload
	cmp	w8, #63
	b.gt	LBB13_78
; %bb.41:                               ;   in Loop: Header=BB13_38 Depth=2
	ldr	x8, [sp, #264]
	add	x8, x8, x25, lsl #3
	ldr	x22, [x8]
Lloh254:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh255:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Ltmp203:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp204:
; %bb.42:                               ;   in Loop: Header=BB13_38 Depth=2
Ltmp205:
	mov	x0, x22
	bl	_objc_opt_isKindOfClass
Ltmp206:
; %bb.43:                               ;   in Loop: Header=BB13_38 Depth=2
	tbz	w0, #0, LBB13_70
; %bb.44:                               ;   in Loop: Header=BB13_38 Depth=2
	mov	x0, x22
	bl	_objc_retain
Ltmp207:
	mov	x0, x22
	mov	x1, x28
Lloh256:
	adrp	x2, l__unnamed_cfstring_.343@PAGE
Lloh257:
	add	x2, x2, l__unnamed_cfstring_.343@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp208:
; %bb.45:                               ;   in Loop: Header=BB13_38 Depth=2
Ltmp209:
	mov	x26, x0
	mov	x0, x22
	mov	x1, x28
Lloh258:
	adrp	x2, l__unnamed_cfstring_.346@PAGE
Lloh259:
	add	x2, x2, l__unnamed_cfstring_.346@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp210:
; %bb.46:                               ;   in Loop: Header=BB13_38 Depth=2
Ltmp211:
	mov	x27, x0
	mov	x0, x22
	mov	x1, x28
Lloh260:
	adrp	x2, l__unnamed_cfstring_.349@PAGE
Lloh261:
	add	x2, x2, l__unnamed_cfstring_.349@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp212:
; %bb.47:                               ;   in Loop: Header=BB13_38 Depth=2
	mov	x24, x0
Lloh262:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh263:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp213:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp214:
; %bb.48:                               ;   in Loop: Header=BB13_38 Depth=2
Ltmp215:
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
Ltmp216:
; %bb.49:                               ;   in Loop: Header=BB13_38 Depth=2
	tbz	w0, #0, LBB13_66
; %bb.50:                               ;   in Loop: Header=BB13_38 Depth=2
Lloh264:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh265:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp217:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp218:
; %bb.51:                               ;   in Loop: Header=BB13_38 Depth=2
Ltmp219:
	mov	x0, x27
	bl	_objc_opt_isKindOfClass
Ltmp220:
; %bb.52:                               ;   in Loop: Header=BB13_38 Depth=2
	tbz	w0, #0, LBB13_66
; %bb.53:                               ;   in Loop: Header=BB13_38 Depth=2
Lloh266:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh267:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp221:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp222:
; %bb.54:                               ;   in Loop: Header=BB13_38 Depth=2
Ltmp223:
	mov	x0, x24
	bl	_objc_opt_isKindOfClass
Ltmp224:
; %bb.55:                               ;   in Loop: Header=BB13_38 Depth=2
	tbnz	w0, #0, LBB13_58
; %bb.56:                               ;   in Loop: Header=BB13_38 Depth=2
Ltmp225:
	mov	x0, x24
	bl	_objc_release
Ltmp226:
; %bb.57:                               ;   in Loop: Header=BB13_38 Depth=2
Lloh268:
	adrp	x24, l__unnamed_nsconstantdoublenumber_@PAGE
Lloh269:
	add	x24, x24, l__unnamed_nsconstantdoublenumber_@PAGEOFF
LBB13_58:                               ;   in Loop: Header=BB13_38 Depth=2
Ltmp227:
	mov	x0, x26
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp228:
; %bb.59:                               ;   in Loop: Header=BB13_38 Depth=2
Ltmp229:
	mov.16b	v10, v0
	mov	x0, x27
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp230:
; %bb.60:                               ;   in Loop: Header=BB13_38 Depth=2
Ltmp231:
	mov.16b	v11, v0
	mov	x0, x24
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp232:
; %bb.61:                               ;   in Loop: Header=BB13_38 Depth=2
Ltmp233:
	mov.16b	v12, v0
	mov.16b	v0, v10
	mov.16b	v1, v11
	bl	_tg_point_valid
Ltmp234:
; %bb.62:                               ;   in Loop: Header=BB13_38 Depth=2
	fmov	x8, d12
	and	x8, x8, #0x7fffffffffffffff
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x8, x9
	cset	w8, gt
	cbz	w0, LBB13_66
; %bb.63:                               ;   in Loop: Header=BB13_38 Depth=2
	tbnz	w8, #0, LBB13_66
; %bb.64:                               ;   in Loop: Header=BB13_38 Depth=2
	stp	d10, d11, [sp, #232]
	str	d12, [sp, #248]
Ltmp235:
	add	x0, sp, #232
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_validate_circle
Ltmp236:
; %bb.65:                               ;   in Loop: Header=BB13_38 Depth=2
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
LBB13_66:                               ;   in Loop: Header=BB13_38 Depth=2
Ltmp238:
	mov	x0, x24
	bl	_objc_release
Ltmp239:
; %bb.67:                               ;   in Loop: Header=BB13_38 Depth=2
Ltmp240:
	mov	x0, x27
	bl	_objc_release
Ltmp241:
; %bb.68:                               ;   in Loop: Header=BB13_38 Depth=2
Ltmp242:
	mov	x0, x26
	bl	_objc_release
Ltmp243:
; %bb.69:                               ;   in Loop: Header=BB13_38 Depth=2
Ltmp244:
	mov	x0, x22
	bl	_objc_release
Ltmp245:
LBB13_70:                               ;   in Loop: Header=BB13_38 Depth=2
	add	x25, x25, #1
	cmp	x19, x25
	b.ne	LBB13_38
; %bb.71:                               ;   in Loop: Header=BB13_37 Depth=1
Ltmp246:
	add	x2, sp, #256
	add	x3, sp, #2632
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp247:
; %bb.72:                               ;   in Loop: Header=BB13_37 Depth=1
	mov	x19, x0
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.491@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.498@PAGE
	cbnz	x0, LBB13_37
	b	LBB13_78
LBB13_73:
	str	xzr, [sp, #208]                 ; 8-byte Folded Spill
	mov	w21, #0                         ; =0x0
	mov	w19, #0                         ; =0x0
	str	wzr, [sp, #204]                 ; 4-byte Folded Spill
	movi.2d	v8, #0000000000000000
	b	LBB13_204
LBB13_74:
	str	wzr, [sp, #204]                 ; 4-byte Folded Spill
	b	LBB13_81
LBB13_75:
	str	wzr, [sp, #204]                 ; 4-byte Folded Spill
	b	LBB13_80
LBB13_76:
	str	wzr, [sp, #204]                 ; 4-byte Folded Spill
	b	LBB13_79
LBB13_77:
	str	wzr, [sp, #204]                 ; 4-byte Folded Spill
LBB13_78:
Ltmp249:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp250:
LBB13_79:
Ltmp251:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp252:
LBB13_80:
Ltmp253:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp254:
LBB13_81:
Ltmp255:
	mov	x0, x23
	bl	_objc_release
Ltmp256:
; %bb.82:
Ltmp257:
	mov	x0, x23
	bl	_objc_release
Ltmp258:
; %bb.83:
Ltmp259:
Lloh270:
	adrp	x0, l__unnamed_cfstring_.83@PAGE
Lloh271:
	add	x0, x0, l__unnamed_cfstring_.83@PAGEOFF
Lloh272:
	adrp	x1, l__unnamed_cfstring_.457@PAGE
Lloh273:
	add	x1, x1, l__unnamed_cfstring_.457@PAGEOFF
	bl	_tg_pref_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]                  ; 8-byte Folded Spill
Ltmp260:
; %bb.84:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_retain
Lloh274:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh275:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp261:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp262:
; %bb.85:
Ltmp263:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp264:
; %bb.86:
	movi.2d	v8, #0000000000000000
	tbz	w0, #0, LBB13_100
; %bb.87:
Lloh276:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.566@PAGE
Lloh277:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.566@PAGEOFF]
Ltmp265:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp266:
; %bb.88:
	cbz	x0, LBB13_100
; %bb.89:
Lloh278:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.629@PAGE
Lloh279:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.629@PAGEOFF]
Ltmp267:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	mov	w2, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]                  ; 8-byte Folded Spill
Ltmp268:
; %bb.90:
	ldr	x2, [sp, #136]                  ; 8-byte Folded Reload
	cbz	x2, LBB13_101
; %bb.91:
Lloh280:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.630@PAGE
Lloh281:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.630@PAGEOFF]
Lloh282:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.632@PAGE
Lloh283:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.632@PAGEOFF]
Ltmp269:
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
Ltmp270:
LBB13_92:
Lloh284:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh285:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Ltmp272:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp273:
; %bb.93:
Ltmp274:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp275:
; %bb.94:
	tbz	w0, #0, LBB13_102
; %bb.95:
	ldr	x19, [sp, #144]                 ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
Lloh286:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.491@PAGE
Lloh287:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.491@PAGEOFF]
Ltmp276:
Lloh288:
	adrp	x2, l__unnamed_cfstring_.114@PAGE
Lloh289:
	add	x2, x2, l__unnamed_cfstring_.114@PAGEOFF
	mov	x0, x19
	str	x1, [sp, #216]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp277:
; %bb.96:
	mov	x19, x0
Lloh290:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.494@PAGE
Lloh291:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.494@PAGEOFF]
Ltmp278:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp279:
; %bb.97:
Ltmp280:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp281:
; %bb.98:
	tbz	w0, #0, LBB13_103
; %bb.99:
Ltmp282:
Lloh292:
	adrp	x2, l__unnamed_cfstring_.114@PAGE
Lloh293:
	add	x2, x2, l__unnamed_cfstring_.114@PAGEOFF
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]                  ; 8-byte Folded Spill
Ltmp283:
	b	LBB13_104
LBB13_100:
	str	xzr, [sp, #208]                 ; 8-byte Folded Spill
	mov	w21, #0                         ; =0x0
	mov	w19, #0                         ; =0x0
	b	LBB13_202
LBB13_101:
	str	xzr, [sp, #208]                 ; 8-byte Folded Spill
	mov	w21, #0                         ; =0x0
	mov	w19, #0                         ; =0x0
	b	LBB13_201
LBB13_102:
	str	xzr, [sp, #208]                 ; 8-byte Folded Spill
	mov	w21, #0                         ; =0x0
	mov	w19, #0                         ; =0x0
	movi.2d	v8, #0000000000000000
	b	LBB13_200
LBB13_103:
	str	xzr, [sp, #152]                 ; 8-byte Folded Spill
LBB13_104:
Ltmp284:
	mov	x0, x19
	bl	_objc_release
Ltmp285:
; %bb.105:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #256]
	ldr	x19, [sp, #152]                 ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
Lloh294:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.496@PAGE
Lloh295:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.496@PAGEOFF]
Ltmp286:
	add	x2, sp, #256
	add	x3, sp, #2632
	mov	x0, x19
	str	x1, [sp, #8]                    ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp287:
; %bb.106:
	cbz	x0, LBB13_170
; %bb.107:
	str	xzr, [sp, #208]                 ; 8-byte Folded Spill
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	stp	x0, x8, [sp, #160]              ; 16-byte Folded Spill
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.493@PAGE
	movi.2d	v0, #0xffffffffffffffff
	fneg.2d	v1, v0
	mov	x8, #9218868437227405312        ; =0x7ff0000000000000
	dup.2d	v0, x8
	stp	q0, q1, [sp, #32]               ; 32-byte Folded Spill
Lloh296:
	adrp	x8, lCPI13_4@PAGE
Lloh297:
	ldr	q0, [x8, lCPI13_4@PAGEOFF]
	str	q0, [sp, #16]                   ; 16-byte Folded Spill
LBB13_108:                              ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB13_109 Depth 2
	mov	x26, #0                         ; =0x0
Lloh298:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.498@PAGE
Lloh299:
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.498@PAGEOFF]
Lloh300:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.636@PAGE
Lloh301:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.636@PAGEOFF]
	str	x8, [sp, #72]                   ; 8-byte Folded Spill
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.493@PAGEOFF]
	stp	x8, x10, [sp, #120]             ; 16-byte Folded Spill
LBB13_109:                              ;   Parent Loop BB13_108 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	ldr	x9, [sp, #168]                  ; 8-byte Folded Reload
	cmp	x8, x9
	b.eq	LBB13_111
; %bb.110:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp288:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp289:
LBB13_111:                              ;   in Loop: Header=BB13_109 Depth=2
	ldr	x8, [sp, #208]                  ; 8-byte Folded Reload
	cmp	w8, #15
	b.gt	LBB13_171
; %bb.112:                              ;   in Loop: Header=BB13_109 Depth=2
	ldr	x8, [sp, #264]
	add	x8, x8, x26, lsl #3
	ldr	x25, [x8]
Lloh302:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh303:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Ltmp290:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp291:
; %bb.113:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp292:
	mov	x0, x25
	bl	_objc_opt_isKindOfClass
Ltmp293:
; %bb.114:                              ;   in Loop: Header=BB13_109 Depth=2
	tbz	w0, #0, LBB13_167
; %bb.115:                              ;   in Loop: Header=BB13_109 Depth=2
	mov	x0, x25
	bl	_objc_retain
Ltmp294:
	mov	x0, x25
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
Lloh304:
	adrp	x2, l__unnamed_cfstring_.343@PAGE
Lloh305:
	add	x2, x2, l__unnamed_cfstring_.343@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp295:
; %bb.116:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp296:
	mov	x24, x0
	mov	x0, x25
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
Lloh306:
	adrp	x2, l__unnamed_cfstring_.346@PAGE
Lloh307:
	add	x2, x2, l__unnamed_cfstring_.346@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp297:
; %bb.117:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp298:
	mov	x27, x0
	mov	x0, x25
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
Lloh308:
	adrp	x2, l__unnamed_cfstring_.349@PAGE
Lloh309:
	add	x2, x2, l__unnamed_cfstring_.349@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp299:
; %bb.118:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp300:
	mov	x21, x0
	mov	x0, x25
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
Lloh310:
	adrp	x2, l__unnamed_cfstring_.357@PAGE
Lloh311:
	add	x2, x2, l__unnamed_cfstring_.357@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp301:
; %bb.119:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp302:
	mov	x22, x0
	mov	x0, x25
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
Lloh312:
	adrp	x2, l__unnamed_cfstring_.360@PAGE
Lloh313:
	add	x2, x2, l__unnamed_cfstring_.360@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp303:
; %bb.120:                              ;   in Loop: Header=BB13_109 Depth=2
	mov	x19, x0
Lloh314:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh315:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp304:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp305:
; %bb.121:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp306:
	mov	x0, x24
	bl	_objc_opt_isKindOfClass
Ltmp307:
; %bb.122:                              ;   in Loop: Header=BB13_109 Depth=2
	tbz	w0, #0, LBB13_161
; %bb.123:                              ;   in Loop: Header=BB13_109 Depth=2
Lloh316:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh317:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp308:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp309:
; %bb.124:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp310:
	mov	x0, x27
	bl	_objc_opt_isKindOfClass
Ltmp311:
; %bb.125:                              ;   in Loop: Header=BB13_109 Depth=2
	tbz	w0, #0, LBB13_161
; %bb.126:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp312:
	mov	x0, x24
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp313:
; %bb.127:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp314:
	mov.16b	v8, v0
	mov	x0, x27
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp315:
; %bb.128:                              ;   in Loop: Header=BB13_109 Depth=2
	mov.16b	v9, v0
Lloh318:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh319:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp316:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp317:
; %bb.129:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp318:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp319:
; %bb.130:                              ;   in Loop: Header=BB13_109 Depth=2
	fmov	d0, #24.00000000
	str	q0, [sp, #96]                   ; 16-byte Folded Spill
	tbz	w0, #0, LBB13_132
; %bb.131:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp320:
	mov	x0, x21
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
                                        ; kill: def $d0 killed $d0 def $q0
	str	q0, [sp, #96]                   ; 16-byte Folded Spill
Ltmp321:
LBB13_132:                              ;   in Loop: Header=BB13_109 Depth=2
Lloh320:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh321:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp322:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp323:
; %bb.133:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp324:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp325:
; %bb.134:                              ;   in Loop: Header=BB13_109 Depth=2
	movi.2d	v0, #0000000000000000
	str	q0, [sp, #80]                   ; 16-byte Folded Spill
	tbz	w0, #0, LBB13_136
; %bb.135:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp326:
	mov	x0, x19
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
                                        ; kill: def $d0 killed $d0 def $q0
	str	q0, [sp, #80]                   ; 16-byte Folded Spill
Ltmp327:
LBB13_136:                              ;   in Loop: Header=BB13_109 Depth=2
Lloh322:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh323:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp328:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp329:
; %bb.137:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp330:
	mov	x0, x22
	bl	_objc_opt_isKindOfClass
Ltmp331:
; %bb.138:                              ;   in Loop: Header=BB13_109 Depth=2
	tbz	w0, #0, LBB13_141
; %bb.139:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp332:
	mov	x0, x22
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp333:
; %bb.140:                              ;   in Loop: Header=BB13_109 Depth=2
	mov	x28, x0
	b	LBB13_142
LBB13_141:                              ;   in Loop: Header=BB13_109 Depth=2
	mov	w28, #0                         ; =0x0
LBB13_142:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp334:
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_point_valid
Ltmp335:
; %bb.143:                              ;   in Loop: Header=BB13_109 Depth=2
	cbz	w0, LBB13_161
; %bb.144:                              ;   in Loop: Header=BB13_109 Depth=2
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
Ltmp336:
	mov	x0, x25
Lloh324:
	adrp	x2, l__unnamed_cfstring_.117@PAGE
Lloh325:
	add	x2, x2, l__unnamed_cfstring_.117@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp337:
; %bb.145:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp338:
	mov	x28, x0
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_opt_respondsToSelector
Ltmp339:
; %bb.146:                              ;   in Loop: Header=BB13_109 Depth=2
	ldr	x8, [sp, #208]                  ; 8-byte Folded Reload
	sxtw	x9, w8
	str	x9, [sp, #96]                   ; 8-byte Folded Spill
	tbz	w0, #0, LBB13_150
; %bb.147:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp340:
	mov	x0, x25
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
Lloh326:
	adrp	x2, l__unnamed_cfstring_.117@PAGE
Lloh327:
	add	x2, x2, l__unnamed_cfstring_.117@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp341:
; %bb.148:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp342:
	mov	x23, x0
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp343:
; %bb.149:                              ;   in Loop: Header=BB13_109 Depth=2
	add	x8, sp, #384
	ldr	x9, [sp, #96]                   ; 8-byte Folded Reload
	add	x8, x8, x9, lsl #2
	str	w0, [x8]
Ltmp344:
	mov	x0, x23
	bl	_objc_release
Ltmp345:
	b	LBB13_151
LBB13_150:                              ;   in Loop: Header=BB13_109 Depth=2
	add	x8, sp, #384
	add	x8, x8, x9, lsl #2
	str	wzr, [x8]
LBB13_151:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp346:
	mov	x0, x28
	bl	_objc_release
Ltmp347:
; %bb.152:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp348:
	mov	x0, x25
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
Lloh328:
	adrp	x2, l__unnamed_cfstring_.363@PAGE
Lloh329:
	add	x2, x2, l__unnamed_cfstring_.363@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp349:
; %bb.153:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp350:
	mov	x28, x0
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_opt_respondsToSelector
Ltmp351:
; %bb.154:                              ;   in Loop: Header=BB13_109 Depth=2
	tbz	w0, #0, LBB13_158
; %bb.155:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp352:
	mov	x0, x25
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
Lloh330:
	adrp	x2, l__unnamed_cfstring_.363@PAGE
Lloh331:
	add	x2, x2, l__unnamed_cfstring_.363@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp353:
; %bb.156:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp354:
	mov	x23, x0
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp355:
; %bb.157:                              ;   in Loop: Header=BB13_109 Depth=2
	add	x8, sp, #320
	ldr	x9, [sp, #96]                   ; 8-byte Folded Reload
	add	x8, x8, x9, lsl #2
	str	w0, [x8]
Ltmp357:
	mov	x0, x23
	bl	_objc_release
Ltmp358:
	b	LBB13_159
LBB13_158:                              ;   in Loop: Header=BB13_109 Depth=2
	add	x8, sp, #320
	ldr	x9, [sp, #96]                   ; 8-byte Folded Reload
	add	x8, x8, x9, lsl #2
	str	wzr, [x8]
LBB13_159:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp359:
	mov	x0, x28
	bl	_objc_release
Ltmp360:
; %bb.160:                              ;   in Loop: Header=BB13_109 Depth=2
	ldr	x8, [sp, #208]                  ; 8-byte Folded Reload
	add	w8, w8, #1
	str	x8, [sp, #208]                  ; 8-byte Folded Spill
LBB13_161:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp361:
	mov	x0, x19
	bl	_objc_release
Ltmp362:
; %bb.162:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp363:
	mov	x0, x22
	bl	_objc_release
Ltmp364:
; %bb.163:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp365:
	mov	x0, x21
	bl	_objc_release
Ltmp366:
; %bb.164:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp367:
	mov	x0, x27
	bl	_objc_release
Ltmp368:
; %bb.165:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp369:
	mov	x0, x24
	bl	_objc_release
Ltmp370:
; %bb.166:                              ;   in Loop: Header=BB13_109 Depth=2
Ltmp371:
	mov	x0, x25
	bl	_objc_release
Ltmp372:
LBB13_167:                              ;   in Loop: Header=BB13_109 Depth=2
	add	x26, x26, #1
	ldr	x8, [sp, #160]                  ; 8-byte Folded Reload
	cmp	x8, x26
	b.ne	LBB13_109
; %bb.168:                              ;   in Loop: Header=BB13_108 Depth=1
Ltmp373:
	add	x2, sp, #256
	add	x3, sp, #2632
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp374:
; %bb.169:                              ;   in Loop: Header=BB13_108 Depth=1
	str	x0, [sp, #160]                  ; 8-byte Folded Spill
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.493@PAGE
	cbnz	x0, LBB13_108
	b	LBB13_171
LBB13_170:
	str	xzr, [sp, #208]                 ; 8-byte Folded Spill
LBB13_171:
Ltmp376:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp377:
; %bb.172:
Ltmp378:
Lloh332:
	adrp	x2, l__unnamed_cfstring_.299@PAGE
Lloh333:
	add	x2, x2, l__unnamed_cfstring_.299@PAGEOFF
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp379:
; %bb.173:
	mov	x19, x0
Lloh334:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh335:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp380:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp381:
; %bb.174:
Ltmp382:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp383:
; %bb.175:
	movi.2d	v8, #0000000000000000
	tbz	w0, #0, LBB13_179
; %bb.176:
Ltmp384:
Lloh336:
	adrp	x2, l__unnamed_cfstring_.299@PAGE
Lloh337:
	add	x2, x2, l__unnamed_cfstring_.299@PAGEOFF
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp385:
; %bb.177:
	mov	x21, x0
Lloh338:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.498@PAGE
Lloh339:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.498@PAGEOFF]
Ltmp386:
	bl	_objc_msgSend
Ltmp387:
; %bb.178:
Ltmp388:
	mov.16b	v8, v0
	mov	x0, x21
	bl	_objc_release
Ltmp389:
LBB13_179:
Ltmp390:
	mov	x0, x19
	bl	_objc_release
Ltmp391:
; %bb.180:
Ltmp392:
Lloh340:
	adrp	x2, l__unnamed_cfstring_.106@PAGE
Lloh341:
	add	x2, x2, l__unnamed_cfstring_.106@PAGEOFF
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp393:
; %bb.181:
	mov	x21, x0
Lloh342:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh343:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp394:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp395:
; %bb.182:
Ltmp396:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp397:
; %bb.183:
	tbz	w0, #0, LBB13_187
; %bb.184:
Ltmp398:
Lloh344:
	adrp	x2, l__unnamed_cfstring_.106@PAGE
Lloh345:
	add	x2, x2, l__unnamed_cfstring_.106@PAGEOFF
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp399:
; %bb.185:
	mov	x22, x0
Lloh346:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.636@PAGE
Lloh347:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.636@PAGEOFF]
Ltmp400:
	bl	_objc_msgSend
Ltmp401:
; %bb.186:
Ltmp402:
	mov	x19, x0
	mov	x0, x22
	bl	_objc_release
Ltmp403:
	b	LBB13_188
LBB13_187:
	mov	w19, #0                         ; =0x0
LBB13_188:
Ltmp404:
	mov	x0, x21
	bl	_objc_release
Ltmp405:
; %bb.189:
Ltmp406:
Lloh348:
	adrp	x2, l__unnamed_cfstring_.117@PAGE
Lloh349:
	add	x2, x2, l__unnamed_cfstring_.117@PAGEOFF
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp407:
; %bb.190:
	mov	x22, x0
Lloh350:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh351:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp408:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp409:
; %bb.191:
Ltmp410:
	mov	x0, x22
	bl	_objc_opt_isKindOfClass
Ltmp411:
; %bb.192:
	tbz	w0, #0, LBB13_196
; %bb.193:
Ltmp412:
Lloh352:
	adrp	x2, l__unnamed_cfstring_.117@PAGE
Lloh353:
	add	x2, x2, l__unnamed_cfstring_.117@PAGEOFF
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp413:
; %bb.194:
	mov	x23, x0
Lloh354:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.636@PAGE
Lloh355:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.636@PAGEOFF]
Ltmp414:
	bl	_objc_msgSend
Ltmp415:
; %bb.195:
Ltmp416:
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
Ltmp417:
	b	LBB13_197
LBB13_196:
	mov	w21, #0                         ; =0x0
LBB13_197:
Ltmp418:
	mov	x0, x22
	bl	_objc_release
Ltmp419:
; %bb.198:
Ltmp420:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp421:
; %bb.199:
Ltmp422:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp423:
LBB13_200:
Ltmp424:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp425:
LBB13_201:
Ltmp426:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp427:
LBB13_202:
Ltmp428:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp429:
; %bb.203:
Ltmp430:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp431:
LBB13_204:
Ltmp432:
Lloh356:
	adrp	x0, _gLock@PAGE
Lloh357:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp433:
; %bb.205:
Lloh358:
	adrp	x8, _gState@PAGE
Lloh359:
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
	cbz	w20, LBB13_207
; %bb.206:
	mov	w8, #24                         ; =0x18
	ldr	w22, [sp, #204]                 ; 4-byte Folded Reload
	smull	x2, w22, w8
Lloh360:
	adrp	x20, _gState@PAGE+40
Lloh361:
	add	x20, x20, _gState@PAGEOFF+40
	add	x1, sp, #1096
	mov	x0, x20
	mov	w3, #2560                       ; =0xa00
	bl	___memcpy_chk
	str	w22, [x20, #1536]
	ldr	x23, [sp, #208]                 ; 8-byte Folded Reload
	mov	x8, x23
	sbfiz	x22, x8, #2, #32
	add	x8, x22, w23, sxtw
	lsl	x2, x8, #3
	add	x0, x20, #1544
	add	x1, sp, #456
	mov	w3, #1016                       ; =0x3f8
	bl	___memcpy_chk
	add	x0, x20, #2184
	add	x1, sp, #384
	mov	x2, x22
	mov	w3, #376                        ; =0x178
	bl	___memcpy_chk
	add	x0, x20, #2248
	add	x1, sp, #320
	mov	x2, x22
	mov	w3, #312                        ; =0x138
	bl	___memcpy_chk
	str	w23, [x20, #2312]
	str	d8, [x20, #2320]
	str	w19, [x20, #2328]
	str	w21, [x20, #2332]
LBB13_207:
	adrp	x8, _gState@PAGE+2595
	ldrb	w8, [x8, _gState@PAGEOFF+2595]
	tbz	w8, #0, LBB13_209
; %bb.208:
	mov	w19, #0                         ; =0x0
	b	LBB13_212
LBB13_209:
	adrp	x8, _gState@PAGE+2380
	ldrb	w8, [x8, _gState@PAGEOFF+2380]
	tbz	w8, #0, LBB13_211
; %bb.210:
	mov	w19, #2                         ; =0x2
	b	LBB13_212
LBB13_211:
Lloh362:
	adrp	x8, _gState@PAGE+1576
Lloh363:
	ldr	w8, [x8, _gState@PAGEOFF+1576]
	cmp	w8, #0
	ldr	w8, [sp, #200]                  ; 4-byte Folded Reload
	csel	w19, wzr, w8, le
LBB13_212:
	adrp	x8, _gState@PAGE+2376
	str	w19, [x8, _gState@PAGEOFF+2376]
Ltmp435:
Lloh364:
	adrp	x0, _gLock@PAGE
Lloh365:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp436:
; %bb.213:
Ltmp437:
	mov	x0, x19
	bl	_tg_sync_window
Ltmp438:
; %bb.214:
Ltmp439:
	bl	_tg_schedule_rings
Ltmp440:
; %bb.215:
Lloh366:
	adrp	x8, _g_inj_sbpid@GOTPAGE
Lloh367:
	ldr	x8, [x8, _g_inj_sbpid@GOTPAGEOFF]
Lloh368:
	ldr	x8, [x8]
	adrp	x9, _gAppliedSBpid@PAGE
	str	x8, [x9, _gAppliedSBpid@PAGEOFF]
LBB13_216:
	ldur	x8, [x29, #-168]
Lloh369:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh370:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh371:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB13_218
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
LBB13_218:
	bl	___stack_chk_fail
LBB13_219:
Ltmp375:
	b	LBB13_237
LBB13_220:
Ltmp248:
	b	LBB13_237
LBB13_221:
Ltmp271:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB13_238
; %bb.222:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
	str	xzr, [sp, #144]                 ; 8-byte Folded Spill
	b	LBB13_92
LBB13_223:
Ltmp194:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB13_238
; %bb.224:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
	str	xzr, [sp, #224]                 ; 8-byte Folded Spill
	b	LBB13_31
LBB13_225:
Ltmp171:
	b	LBB13_237
LBB13_226:
Ltmp168:
	b	LBB13_237
LBB13_227:
Ltmp165:
	b	LBB13_237
LBB13_228:
Ltmp162:
	b	LBB13_237
LBB13_229:
Ltmp159:
	b	LBB13_237
LBB13_230:
Ltmp156:
	b	LBB13_237
LBB13_231:
Ltmp181:
	b	LBB13_237
LBB13_232:
Ltmp176:
	b	LBB13_237
LBB13_233:
Ltmp441:
	b	LBB13_237
LBB13_234:
Ltmp237:
	b	LBB13_237
LBB13_235:
Ltmp434:
	b	LBB13_237
LBB13_236:
Ltmp356:
LBB13_237:
	mov	x19, x0
LBB13_238:
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
	b	LBB13_240
LBB13_239:
Ltmp452:
	mov	x19, x0
	cbz	w1, LBB13_248
LBB13_240:
	cmp	w1, #1
	b.ne	LBB13_248
; %bb.241:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh372:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh373:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh374:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh375:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp453:
	str	x19, [sp]
Lloh376:
	adrp	x2, l__unnamed_cfstring_.627@PAGE
Lloh377:
	add	x2, x2, l__unnamed_cfstring_.627@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp454:
; %bb.242:
Ltmp455:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp456:
; %bb.243:
Ltmp458:
	mov	x0, x20
	bl	_objc_release
Ltmp459:
; %bb.244:
Ltmp460:
	mov	x0, x19
	bl	_objc_release
Ltmp461:
; %bb.245:
	bl	_objc_end_catch
	b	LBB13_216
LBB13_246:
Ltmp457:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB13_248
LBB13_247:
Ltmp462:
	mov	x19, x0
LBB13_248:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh193, Lloh194, Lloh195
	.loh AdrpLdrGotLdr	Lloh199, Lloh200, Lloh201
	.loh AdrpLdrGotLdr	Lloh196, Lloh197, Lloh198
	.loh AdrpAdd	Lloh202, Lloh203
	.loh AdrpAdd	Lloh206, Lloh207
	.loh AdrpAdd	Lloh204, Lloh205
	.loh AdrpAdd	Lloh208, Lloh209
	.loh AdrpAdd	Lloh210, Lloh211
	.loh AdrpAdd	Lloh212, Lloh213
	.loh AdrpLdr	Lloh216, Lloh217
	.loh AdrpAdd	Lloh214, Lloh215
	.loh AdrpAdd	Lloh220, Lloh221
	.loh AdrpLdr	Lloh218, Lloh219
	.loh AdrpAdd	Lloh222, Lloh223
	.loh AdrpAdd	Lloh226, Lloh227
	.loh AdrpLdr	Lloh224, Lloh225
	.loh AdrpLdr	Lloh228, Lloh229
	.loh AdrpAdd	Lloh230, Lloh231
	.loh AdrpAdd	Lloh234, Lloh235
	.loh AdrpAdd	Lloh232, Lloh233
	.loh AdrpAdd	Lloh238, Lloh239
	.loh AdrpAdd	Lloh236, Lloh237
	.loh AdrpLdr	Lloh240, Lloh241
	.loh AdrpLdr	Lloh242, Lloh243
	.loh AdrpLdr	Lloh244, Lloh245
	.loh AdrpLdr	Lloh248, Lloh249
	.loh AdrpAdrp	Lloh246, Lloh248
	.loh AdrpLdr	Lloh246, Lloh247
	.loh AdrpLdr	Lloh250, Lloh251
	.loh AdrpLdr	Lloh252, Lloh253
	.loh AdrpLdr	Lloh254, Lloh255
	.loh AdrpAdd	Lloh256, Lloh257
	.loh AdrpAdd	Lloh258, Lloh259
	.loh AdrpAdd	Lloh260, Lloh261
	.loh AdrpLdr	Lloh262, Lloh263
	.loh AdrpLdr	Lloh264, Lloh265
	.loh AdrpLdr	Lloh266, Lloh267
	.loh AdrpAdd	Lloh268, Lloh269
	.loh AdrpAdd	Lloh272, Lloh273
	.loh AdrpAdd	Lloh270, Lloh271
	.loh AdrpLdr	Lloh274, Lloh275
	.loh AdrpLdr	Lloh276, Lloh277
	.loh AdrpLdr	Lloh278, Lloh279
	.loh AdrpLdr	Lloh282, Lloh283
	.loh AdrpAdrp	Lloh280, Lloh282
	.loh AdrpLdr	Lloh280, Lloh281
	.loh AdrpLdr	Lloh284, Lloh285
	.loh AdrpAdd	Lloh288, Lloh289
	.loh AdrpLdr	Lloh286, Lloh287
	.loh AdrpLdr	Lloh290, Lloh291
	.loh AdrpAdd	Lloh292, Lloh293
	.loh AdrpLdr	Lloh294, Lloh295
	.loh AdrpLdr	Lloh296, Lloh297
	.loh AdrpLdr	Lloh300, Lloh301
	.loh AdrpAdrp	Lloh298, Lloh300
	.loh AdrpLdr	Lloh298, Lloh299
	.loh AdrpLdr	Lloh302, Lloh303
	.loh AdrpAdd	Lloh304, Lloh305
	.loh AdrpAdd	Lloh306, Lloh307
	.loh AdrpAdd	Lloh308, Lloh309
	.loh AdrpAdd	Lloh310, Lloh311
	.loh AdrpAdd	Lloh312, Lloh313
	.loh AdrpLdr	Lloh314, Lloh315
	.loh AdrpLdr	Lloh316, Lloh317
	.loh AdrpLdr	Lloh318, Lloh319
	.loh AdrpLdr	Lloh320, Lloh321
	.loh AdrpLdr	Lloh322, Lloh323
	.loh AdrpAdd	Lloh324, Lloh325
	.loh AdrpAdd	Lloh326, Lloh327
	.loh AdrpAdd	Lloh328, Lloh329
	.loh AdrpAdd	Lloh330, Lloh331
	.loh AdrpAdd	Lloh332, Lloh333
	.loh AdrpLdr	Lloh334, Lloh335
	.loh AdrpAdd	Lloh336, Lloh337
	.loh AdrpLdr	Lloh338, Lloh339
	.loh AdrpAdd	Lloh340, Lloh341
	.loh AdrpLdr	Lloh342, Lloh343
	.loh AdrpAdd	Lloh344, Lloh345
	.loh AdrpLdr	Lloh346, Lloh347
	.loh AdrpAdd	Lloh348, Lloh349
	.loh AdrpLdr	Lloh350, Lloh351
	.loh AdrpAdd	Lloh352, Lloh353
	.loh AdrpLdr	Lloh354, Lloh355
	.loh AdrpAdd	Lloh356, Lloh357
	.loh AdrpAdd	Lloh358, Lloh359
	.loh AdrpAdd	Lloh360, Lloh361
	.loh AdrpLdr	Lloh362, Lloh363
	.loh AdrpAdd	Lloh364, Lloh365
	.loh AdrpLdrGotLdr	Lloh366, Lloh367, Lloh368
	.loh AdrpLdrGotLdr	Lloh369, Lloh370, Lloh371
	.loh AdrpAdd	Lloh376, Lloh377
	.loh AdrpLdr	Lloh374, Lloh375
	.loh AdrpAdrp	Lloh372, Lloh374
	.loh AdrpLdr	Lloh372, Lloh373
Lfunc_end11:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table13:
Lexception11:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase11-Lttbaseref11
Lttbaseref11:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end11-Lcst_begin11
Lcst_begin11:
	.uleb128 Ltmp446-Lfunc_begin11          ; >> Call Site 1 <<
	.uleb128 Ltmp445-Ltmp446                ;   Call between Ltmp446 and Ltmp445
	.uleb128 Ltmp452-Lfunc_begin11          ;     jumps to Ltmp452
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp154-Lfunc_begin11          ; >> Call Site 2 <<
	.uleb128 Ltmp155-Ltmp154                ;   Call between Ltmp154 and Ltmp155
	.uleb128 Ltmp156-Lfunc_begin11          ;     jumps to Ltmp156
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp157-Lfunc_begin11          ; >> Call Site 3 <<
	.uleb128 Ltmp158-Ltmp157                ;   Call between Ltmp157 and Ltmp158
	.uleb128 Ltmp159-Lfunc_begin11          ;     jumps to Ltmp159
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp160-Lfunc_begin11          ; >> Call Site 4 <<
	.uleb128 Ltmp161-Ltmp160                ;   Call between Ltmp160 and Ltmp161
	.uleb128 Ltmp162-Lfunc_begin11          ;     jumps to Ltmp162
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp163-Lfunc_begin11          ; >> Call Site 5 <<
	.uleb128 Ltmp164-Ltmp163                ;   Call between Ltmp163 and Ltmp164
	.uleb128 Ltmp165-Lfunc_begin11          ;     jumps to Ltmp165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp166-Lfunc_begin11          ; >> Call Site 6 <<
	.uleb128 Ltmp167-Ltmp166                ;   Call between Ltmp166 and Ltmp167
	.uleb128 Ltmp168-Lfunc_begin11          ;     jumps to Ltmp168
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp169-Lfunc_begin11          ; >> Call Site 7 <<
	.uleb128 Ltmp170-Ltmp169                ;   Call between Ltmp169 and Ltmp170
	.uleb128 Ltmp171-Lfunc_begin11          ;     jumps to Ltmp171
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp172-Lfunc_begin11          ; >> Call Site 8 <<
	.uleb128 Ltmp175-Ltmp172                ;   Call between Ltmp172 and Ltmp175
	.uleb128 Ltmp176-Lfunc_begin11          ;     jumps to Ltmp176
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp177-Lfunc_begin11          ; >> Call Site 9 <<
	.uleb128 Ltmp180-Ltmp177                ;   Call between Ltmp177 and Ltmp180
	.uleb128 Ltmp181-Lfunc_begin11          ;     jumps to Ltmp181
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp180-Lfunc_begin11          ; >> Call Site 10 <<
	.uleb128 Ltmp182-Ltmp180                ;   Call between Ltmp180 and Ltmp182
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp182-Lfunc_begin11          ; >> Call Site 11 <<
	.uleb128 Ltmp183-Ltmp182                ;   Call between Ltmp182 and Ltmp183
	.uleb128 Ltmp434-Lfunc_begin11          ;     jumps to Ltmp434
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp183-Lfunc_begin11          ; >> Call Site 12 <<
	.uleb128 Ltmp184-Ltmp183                ;   Call between Ltmp183 and Ltmp184
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp184-Lfunc_begin11          ; >> Call Site 13 <<
	.uleb128 Ltmp191-Ltmp184                ;   Call between Ltmp184 and Ltmp191
	.uleb128 Ltmp434-Lfunc_begin11          ;     jumps to Ltmp434
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp192-Lfunc_begin11          ; >> Call Site 14 <<
	.uleb128 Ltmp193-Ltmp192                ;   Call between Ltmp192 and Ltmp193
	.uleb128 Ltmp194-Lfunc_begin11          ;     jumps to Ltmp194
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp195-Lfunc_begin11          ; >> Call Site 15 <<
	.uleb128 Ltmp198-Ltmp195                ;   Call between Ltmp195 and Ltmp198
	.uleb128 Ltmp434-Lfunc_begin11          ;     jumps to Ltmp434
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp198-Lfunc_begin11          ; >> Call Site 16 <<
	.uleb128 Ltmp199-Ltmp198                ;   Call between Ltmp198 and Ltmp199
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp199-Lfunc_begin11          ; >> Call Site 17 <<
	.uleb128 Ltmp200-Ltmp199                ;   Call between Ltmp199 and Ltmp200
	.uleb128 Ltmp434-Lfunc_begin11          ;     jumps to Ltmp434
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp201-Lfunc_begin11          ; >> Call Site 18 <<
	.uleb128 Ltmp206-Ltmp201                ;   Call between Ltmp201 and Ltmp206
	.uleb128 Ltmp237-Lfunc_begin11          ;     jumps to Ltmp237
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp206-Lfunc_begin11          ; >> Call Site 19 <<
	.uleb128 Ltmp207-Ltmp206                ;   Call between Ltmp206 and Ltmp207
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp207-Lfunc_begin11          ; >> Call Site 20 <<
	.uleb128 Ltmp224-Ltmp207                ;   Call between Ltmp207 and Ltmp224
	.uleb128 Ltmp237-Lfunc_begin11          ;     jumps to Ltmp237
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp225-Lfunc_begin11          ; >> Call Site 21 <<
	.uleb128 Ltmp226-Ltmp225                ;   Call between Ltmp225 and Ltmp226
	.uleb128 Ltmp462-Lfunc_begin11          ;     jumps to Ltmp462
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp227-Lfunc_begin11          ; >> Call Site 22 <<
	.uleb128 Ltmp236-Ltmp227                ;   Call between Ltmp227 and Ltmp236
	.uleb128 Ltmp237-Lfunc_begin11          ;     jumps to Ltmp237
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp238-Lfunc_begin11          ; >> Call Site 23 <<
	.uleb128 Ltmp245-Ltmp238                ;   Call between Ltmp238 and Ltmp245
	.uleb128 Ltmp462-Lfunc_begin11          ;     jumps to Ltmp462
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp246-Lfunc_begin11          ; >> Call Site 24 <<
	.uleb128 Ltmp247-Ltmp246                ;   Call between Ltmp246 and Ltmp247
	.uleb128 Ltmp248-Lfunc_begin11          ;     jumps to Ltmp248
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp249-Lfunc_begin11          ; >> Call Site 25 <<
	.uleb128 Ltmp258-Ltmp249                ;   Call between Ltmp249 and Ltmp258
	.uleb128 Ltmp462-Lfunc_begin11          ;     jumps to Ltmp462
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp259-Lfunc_begin11          ; >> Call Site 26 <<
	.uleb128 Ltmp260-Ltmp259                ;   Call between Ltmp259 and Ltmp260
	.uleb128 Ltmp434-Lfunc_begin11          ;     jumps to Ltmp434
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp260-Lfunc_begin11          ; >> Call Site 27 <<
	.uleb128 Ltmp261-Ltmp260                ;   Call between Ltmp260 and Ltmp261
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp261-Lfunc_begin11          ; >> Call Site 28 <<
	.uleb128 Ltmp268-Ltmp261                ;   Call between Ltmp261 and Ltmp268
	.uleb128 Ltmp434-Lfunc_begin11          ;     jumps to Ltmp434
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp269-Lfunc_begin11          ; >> Call Site 29 <<
	.uleb128 Ltmp270-Ltmp269                ;   Call between Ltmp269 and Ltmp270
	.uleb128 Ltmp271-Lfunc_begin11          ;     jumps to Ltmp271
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp272-Lfunc_begin11          ; >> Call Site 30 <<
	.uleb128 Ltmp275-Ltmp272                ;   Call between Ltmp272 and Ltmp275
	.uleb128 Ltmp434-Lfunc_begin11          ;     jumps to Ltmp434
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp275-Lfunc_begin11          ; >> Call Site 31 <<
	.uleb128 Ltmp276-Ltmp275                ;   Call between Ltmp275 and Ltmp276
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp276-Lfunc_begin11          ; >> Call Site 32 <<
	.uleb128 Ltmp283-Ltmp276                ;   Call between Ltmp276 and Ltmp283
	.uleb128 Ltmp434-Lfunc_begin11          ;     jumps to Ltmp434
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp284-Lfunc_begin11          ; >> Call Site 33 <<
	.uleb128 Ltmp285-Ltmp284                ;   Call between Ltmp284 and Ltmp285
	.uleb128 Ltmp462-Lfunc_begin11          ;     jumps to Ltmp462
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp285-Lfunc_begin11          ; >> Call Site 34 <<
	.uleb128 Ltmp286-Ltmp285                ;   Call between Ltmp285 and Ltmp286
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp286-Lfunc_begin11          ; >> Call Site 35 <<
	.uleb128 Ltmp287-Ltmp286                ;   Call between Ltmp286 and Ltmp287
	.uleb128 Ltmp434-Lfunc_begin11          ;     jumps to Ltmp434
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp288-Lfunc_begin11          ; >> Call Site 36 <<
	.uleb128 Ltmp293-Ltmp288                ;   Call between Ltmp288 and Ltmp293
	.uleb128 Ltmp356-Lfunc_begin11          ;     jumps to Ltmp356
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp293-Lfunc_begin11          ; >> Call Site 37 <<
	.uleb128 Ltmp294-Ltmp293                ;   Call between Ltmp293 and Ltmp294
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp294-Lfunc_begin11          ; >> Call Site 38 <<
	.uleb128 Ltmp343-Ltmp294                ;   Call between Ltmp294 and Ltmp343
	.uleb128 Ltmp356-Lfunc_begin11          ;     jumps to Ltmp356
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp344-Lfunc_begin11          ; >> Call Site 39 <<
	.uleb128 Ltmp347-Ltmp344                ;   Call between Ltmp344 and Ltmp347
	.uleb128 Ltmp462-Lfunc_begin11          ;     jumps to Ltmp462
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp348-Lfunc_begin11          ; >> Call Site 40 <<
	.uleb128 Ltmp355-Ltmp348                ;   Call between Ltmp348 and Ltmp355
	.uleb128 Ltmp356-Lfunc_begin11          ;     jumps to Ltmp356
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp357-Lfunc_begin11          ; >> Call Site 41 <<
	.uleb128 Ltmp372-Ltmp357                ;   Call between Ltmp357 and Ltmp372
	.uleb128 Ltmp462-Lfunc_begin11          ;     jumps to Ltmp462
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp373-Lfunc_begin11          ; >> Call Site 42 <<
	.uleb128 Ltmp374-Ltmp373                ;   Call between Ltmp373 and Ltmp374
	.uleb128 Ltmp375-Lfunc_begin11          ;     jumps to Ltmp375
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp376-Lfunc_begin11          ; >> Call Site 43 <<
	.uleb128 Ltmp377-Ltmp376                ;   Call between Ltmp376 and Ltmp377
	.uleb128 Ltmp462-Lfunc_begin11          ;     jumps to Ltmp462
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp378-Lfunc_begin11          ; >> Call Site 44 <<
	.uleb128 Ltmp387-Ltmp378                ;   Call between Ltmp378 and Ltmp387
	.uleb128 Ltmp434-Lfunc_begin11          ;     jumps to Ltmp434
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp388-Lfunc_begin11          ; >> Call Site 45 <<
	.uleb128 Ltmp391-Ltmp388                ;   Call between Ltmp388 and Ltmp391
	.uleb128 Ltmp462-Lfunc_begin11          ;     jumps to Ltmp462
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp392-Lfunc_begin11          ; >> Call Site 46 <<
	.uleb128 Ltmp401-Ltmp392                ;   Call between Ltmp392 and Ltmp401
	.uleb128 Ltmp434-Lfunc_begin11          ;     jumps to Ltmp434
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp402-Lfunc_begin11          ; >> Call Site 47 <<
	.uleb128 Ltmp405-Ltmp402                ;   Call between Ltmp402 and Ltmp405
	.uleb128 Ltmp462-Lfunc_begin11          ;     jumps to Ltmp462
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp406-Lfunc_begin11          ; >> Call Site 48 <<
	.uleb128 Ltmp415-Ltmp406                ;   Call between Ltmp406 and Ltmp415
	.uleb128 Ltmp434-Lfunc_begin11          ;     jumps to Ltmp434
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp416-Lfunc_begin11          ; >> Call Site 49 <<
	.uleb128 Ltmp431-Ltmp416                ;   Call between Ltmp416 and Ltmp431
	.uleb128 Ltmp462-Lfunc_begin11          ;     jumps to Ltmp462
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp432-Lfunc_begin11          ; >> Call Site 50 <<
	.uleb128 Ltmp433-Ltmp432                ;   Call between Ltmp432 and Ltmp433
	.uleb128 Ltmp434-Lfunc_begin11          ;     jumps to Ltmp434
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp435-Lfunc_begin11          ; >> Call Site 51 <<
	.uleb128 Ltmp440-Ltmp435                ;   Call between Ltmp435 and Ltmp440
	.uleb128 Ltmp441-Lfunc_begin11          ;     jumps to Ltmp441
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp440-Lfunc_begin11          ; >> Call Site 52 <<
	.uleb128 Ltmp453-Ltmp440                ;   Call between Ltmp440 and Ltmp453
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp453-Lfunc_begin11          ; >> Call Site 53 <<
	.uleb128 Ltmp456-Ltmp453                ;   Call between Ltmp453 and Ltmp456
	.uleb128 Ltmp457-Lfunc_begin11          ;     jumps to Ltmp457
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp458-Lfunc_begin11          ; >> Call Site 54 <<
	.uleb128 Ltmp461-Ltmp458                ;   Call between Ltmp458 and Ltmp461
	.uleb128 Ltmp462-Lfunc_begin11          ;     jumps to Ltmp462
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp461-Lfunc_begin11          ; >> Call Site 55 <<
	.uleb128 Lfunc_end11-Ltmp461            ;   Call between Ltmp461 and Lfunc_end11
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
Ltmp2561:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2561
Lttbase11:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tg_window_ensure
lCPI14_0:
	.quad	0x3fb999999999999a              ; double 0.10000000000000001
lCPI14_1:
	.quad	0x3fe199999999999a              ; double 0.55000000000000004
lCPI14_2:
	.quad	0x3fee666666666666              ; double 0.94999999999999996
lCPI14_3:
	.quad	0x3fc70a3d70a3d70a              ; double 0.17999999999999999
lCPI14_4:
	.quad	0x3f947ae147ae147b              ; double 0.02
lCPI14_5:
	.quad	0x3fceb851eb851eb8              ; double 0.23999999999999999
lCPI14_6:
	.quad	0x3f847ae147ae147b              ; double 0.01
lCPI14_7:
	.quad	0x3fa999999999999a              ; double 0.050000000000000003
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_tg_window_ensure:                      ; @tg_window_ensure
Lfunc_begin12:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception12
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
Lloh378:
	adrp	x8, _gWin@PAGE
Lloh379:
	ldr	x8, [x8, _gWin@PAGEOFF]
Lloh380:
	adrp	x9, _gRoot@PAGE
Lloh381:
	ldr	x9, [x9, _gRoot@PAGEOFF]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	b.ne	LBB14_4
; %bb.1:
Lloh382:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh383:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh384:
	ldr	w8, [x8]
Lloh385:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh386:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh387:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB14_5
; %bb.2:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh388:
	adrp	x9, l__unnamed_cfstring_.510@PAGE
Lloh389:
	add	x9, x9, l__unnamed_cfstring_.510@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
LBB14_3:
	mov	w21, #0                         ; =0x0
	b	LBB14_57
LBB14_4:
	mov	w21, #1                         ; =0x1
	b	LBB14_57
LBB14_5:
Ltmp463:
	bl	_tg_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp464:
; %bb.6:
	mov	x23, x0
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.637@PAGE
	adrp	x24, _OBJC_SELECTOR_REFERENCES_@PAGE
	adrp	x22, _OBJC_SELECTOR_REFERENCES_.644@PAGE
	cbz	x0, LBB14_10
; %bb.7:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.637@PAGEOFF]
Ltmp466:
	bl	_objc_alloc
Ltmp467:
; %bb.8:
Lloh390:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.639@PAGE
Lloh391:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.639@PAGEOFF]
Ltmp468:
	mov	x2, x23
	bl	_objc_msgSend
Ltmp469:
; %bb.9:
	mov	x20, x0
	cbnz	x0, LBB14_15
LBB14_10:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.637@PAGEOFF]
Ltmp471:
	bl	_objc_alloc
Ltmp472:
; %bb.11:
	mov	x20, x0
Lloh392:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.640@PAGE
Lloh393:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.640@PAGEOFF]
Lloh394:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.642@PAGE
Lloh395:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.642@PAGEOFF]
Ltmp473:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp474:
; %bb.12:
	mov	x21, x0
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp475:
	bl	_objc_msgSend
Ltmp476:
; %bb.13:
	ldr	x1, [x22, _OBJC_SELECTOR_REFERENCES_.644@PAGEOFF]
Ltmp477:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp478:
; %bb.14:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
	cbz	x20, LBB14_55
LBB14_15:
	str	x23, [sp, #40]                  ; 8-byte Folded Spill
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.648@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.648@PAGEOFF]
Lloh396:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.650@PAGE
Lloh397:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.650@PAGEOFF]
Ltmp480:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp481:
; %bb.16:
	mov	x21, x0
Lloh398:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.652@PAGE
Lloh399:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.652@PAGEOFF]
Ltmp482:
	mov	x0, x20
	mov	x1, x25
	mov	x2, x21
	bl	_objc_msgSend
Ltmp483:
; %bb.17:
	mov	x0, x21
	bl	_objc_release
Lloh400:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.654@PAGE
Lloh401:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.654@PAGEOFF]
Ltmp484:
	mov	x0, x20
	mov	x1, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp485:
; %bb.18:
Lloh402:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh403:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh404:
	ldr	d0, [x8]
	fmov	d1, #12.00000000
	fadd	d8, d0, d1
Lloh405:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.656@PAGE
Lloh406:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.656@PAGEOFF]
Ltmp486:
	mov	x0, x20
	mov.16b	v0, v8
	bl	_objc_msgSend
Ltmp487:
; %bb.19:
Lloh407:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.658@PAGE
Lloh408:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.658@PAGEOFF]
Ltmp488:
	mov	x0, x20
	mov	x1, x27
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp489:
; %bb.20:
Lloh409:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.660@PAGE
Lloh410:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.660@PAGEOFF]
Ltmp490:
	mov	x0, x20
	mov	x1, x28
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp491:
; %bb.21:
Lloh411:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.661@PAGE
Lloh412:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.661@PAGEOFF]
Ltmp493:
	bl	_objc_alloc
Ltmp494:
; %bb.22:
	mov	x21, x0
	ldr	x24, [x24, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp495:
	mov	x0, x20
	mov	x1, x24
	bl	_objc_msgSend
Ltmp496:
; %bb.23:
	ldr	x1, [x22, _OBJC_SELECTOR_REFERENCES_.644@PAGEOFF]
Ltmp497:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp498:
; %bb.24:
	mov	x22, x0
	cmp	x0, #0
	cset	w21, ne
	cbz	x0, LBB14_44
; %bb.25:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.648@PAGEOFF]
Ltmp502:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp503:
; %bb.26:
Ltmp504:
	mov	x28, x0
	mov	x0, x22
	mov	x1, x25
	mov	x2, x28
	bl	_objc_msgSend
Ltmp505:
; %bb.27:
	mov	x0, x28
	bl	_objc_release
Ltmp506:
	mov	x0, x22
	mov	x1, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp507:
; %bb.28:
Ltmp508:
	mov	x0, x22
	mov	x1, x27
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp509:
; %bb.29:
Lloh413:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.666@PAGE
Lloh414:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.666@PAGEOFF]
Ltmp510:
	mov	x0, x22
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp511:
; %bb.30:
Lloh415:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.668@PAGE
Lloh416:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.668@PAGEOFF]
Ltmp512:
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
Ltmp513:
; %bb.31:
	mov	x0, x20
	bl	_objc_retain
	adrp	x8, _gWin@PAGE
	ldr	x0, [x8, _gWin@PAGEOFF]
	str	x20, [x8, _gWin@PAGEOFF]
	bl	_objc_release
	mov	x0, x22
	bl	_objc_retain
	adrp	x8, _gRoot@PAGE
	ldr	x0, [x8, _gRoot@PAGEOFF]
	str	x22, [x8, _gRoot@PAGEOFF]
	bl	_objc_release
Ltmp514:
	mov	x0, x20
	mov	x1, x24
	bl	_objc_msgSend
Ltmp515:
; %bb.32:
Lloh417:
	adrp	x8, _gBounds@PAGE
Lloh418:
	add	x8, x8, _gBounds@PAGEOFF
	stp	d0, d1, [x8]
	stp	d2, d3, [x8, #16]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.648@PAGEOFF]
Ltmp517:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp518:
; %bb.33:
	adrp	x9, _gClearColor@PAGE
	ldr	x8, [x9, _gClearColor@PAGEOFF]
	str	x0, [x9, _gClearColor@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.648@PAGEOFF]
Lloh419:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.670@PAGE
Lloh420:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.670@PAGEOFF]
Ltmp519:
Lloh421:
	adrp	x8, lCPI14_0@PAGE
Lloh422:
	ldr	d0, [x8, lCPI14_0@PAGEOFF]
Lloh423:
	adrp	x8, lCPI14_1@PAGE
Lloh424:
	ldr	d2, [x8, lCPI14_1@PAGEOFF]
Lloh425:
	adrp	x8, lCPI14_2@PAGE
Lloh426:
	ldr	d1, [x8, lCPI14_2@PAGEOFF]
	mov	x1, x23
	mov.16b	v3, v1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp520:
; %bb.34:
	adrp	x9, _gRingColor@PAGE
	ldr	x8, [x9, _gRingColor@PAGEOFF]
	str	x0, [x9, _gRingColor@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.648@PAGEOFF]
Ltmp521:
Lloh427:
	adrp	x8, lCPI14_3@PAGE
Lloh428:
	ldr	d9, [x8, lCPI14_3@PAGEOFF]
Lloh429:
	adrp	x8, lCPI14_4@PAGE
Lloh430:
	ldr	d3, [x8, lCPI14_4@PAGEOFF]
	fmov	d0, #1.00000000
	mov	x1, x23
	mov.16b	v1, v9
	mov.16b	v2, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp522:
; %bb.35:
	adrp	x9, _gFillColor@PAGE
	ldr	x8, [x9, _gFillColor@PAGEOFF]
	str	x0, [x9, _gFillColor@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.648@PAGEOFF]
Ltmp523:
Lloh431:
	adrp	x8, lCPI14_5@PAGE
Lloh432:
	ldr	d3, [x8, lCPI14_5@PAGEOFF]
	fmov	d0, #1.00000000
	mov	x1, x23
	mov.16b	v1, v9
	mov.16b	v2, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp524:
; %bb.36:
	adrp	x9, _gFillColorDebug@PAGE
	ldr	x8, [x9, _gFillColorDebug@PAGEOFF]
	str	x0, [x9, _gFillColorDebug@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.648@PAGEOFF]
Ltmp525:
Lloh433:
	adrp	x8, lCPI14_6@PAGE
Lloh434:
	ldr	d3, [x8, lCPI14_6@PAGEOFF]
	fmov	d0, #1.00000000
	mov	x1, x23
	mov.16b	v1, v9
	mov.16b	v2, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp526:
; %bb.37:
	adrp	x9, _gFillViewTint@PAGE
	ldr	x8, [x9, _gFillViewTint@PAGEOFF]
	str	x0, [x9, _gFillViewTint@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.648@PAGEOFF]
Ltmp527:
Lloh435:
	adrp	x8, lCPI14_7@PAGE
Lloh436:
	ldr	d3, [x8, lCPI14_7@PAGEOFF]
	fmov	d0, #1.00000000
	mov	x1, x23
	mov.16b	v1, v9
	mov.16b	v2, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp528:
; %bb.38:
	adrp	x9, _gFillViewTintDebug@PAGE
	ldr	x8, [x9, _gFillViewTintDebug@PAGEOFF]
	str	x0, [x9, _gFillViewTintDebug@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Lloh437:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.337@PAGE
Lloh438:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.337@PAGEOFF]
Ltmp529:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp530:
; %bb.39:
	adrp	x9, _gRingLayers@PAGE
	ldr	x8, [x9, _gRingLayers@PAGEOFF]
	str	x0, [x9, _gRingLayers@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Ltmp531:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp532:
; %bb.40:
	adrp	x9, _gBlockWindows@PAGE
	ldr	x8, [x9, _gBlockWindows@PAGEOFF]
	str	x0, [x9, _gBlockWindows@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Ltmp533:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp534:
; %bb.41:
	adrp	x9, _gBlockFills@PAGE
	ldr	x8, [x9, _gBlockFills@PAGEOFF]
	str	x0, [x9, _gBlockFills@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Ltmp535:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp536:
; %bb.42:
	adrp	x9, _gBlockLayers@PAGE
	ldr	x8, [x9, _gBlockLayers@PAGEOFF]
	str	x0, [x9, _gBlockLayers@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh439:
	adrp	x8, _gBlockerShownCount@PAGE
	str	wzr, [x8, _gBlockerShownCount@PAGEOFF]
Lloh440:
	adrp	x8, _gRingBroken@PAGE
	strb	wzr, [x8, _gRingBroken@PAGEOFF]
Lloh441:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh442:
	adrp	x8, _gWindowShown@PAGE
Lloh443:
	adrp	x9, _g_inj_sbpid@GOTPAGE
Lloh444:
	ldr	x9, [x9, _g_inj_sbpid@GOTPAGEOFF]
	strb	wzr, [x8, _gWindowShown@PAGEOFF]
Lloh445:
	ldr	x8, [x9]
	adrp	x9, _gWindowSBpid@PAGE
	str	x8, [x9, _gWindowSBpid@PAGEOFF]
	adrp	x8, _gGeomStampValid@PAGE
	strb	wzr, [x8, _gGeomStampValid@PAGEOFF]
Ltmp538:
	bl	_tg_refresh_geometry
                                        ; kill: def $w0 killed $w0 def $x0
Ltmp539:
; %bb.43:
Lloh446:
	adrp	x8, _gBounds@PAGE+16
Lloh447:
	add	x8, x8, _gBounds@PAGEOFF+16
	ldp	d0, d1, [x8]
Ltmp540:
	str	d8, [sp, #32]
	str	x0, [sp, #24]
	stp	d0, d1, [sp, #8]
	str	d8, [sp]
Lloh448:
	adrp	x0, l__unnamed_cfstring_.673@PAGE
Lloh449:
	add	x0, x0, l__unnamed_cfstring_.673@PAGEOFF
	bl	_rl_log
Ltmp541:
	b	LBB14_45
LBB14_44:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh450:
	adrp	x9, l__unnamed_cfstring_.664@PAGE
Lloh451:
	add	x9, x9, l__unnamed_cfstring_.664@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
Ltmp499:
	mov	x0, x20
	mov	x1, x28
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp500:
LBB14_45:
	mov	x0, x22
	bl	_objc_release
	ldr	x23, [sp, #40]                  ; 8-byte Folded Reload
	b	LBB14_56
LBB14_46:
Ltmp501:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB14_61
; %bb.47:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB14_45
LBB14_48:
Ltmp516:
	b	LBB14_60
LBB14_49:
Ltmp542:
	b	LBB14_60
LBB14_50:
Ltmp465:
	b	LBB14_60
LBB14_51:
Ltmp470:
	mov	x20, x23
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB14_61
; %bb.52:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x23, x20
	b	LBB14_10
LBB14_53:
Ltmp479:
	mov	x19, x23
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB14_61
; %bb.54:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x23, x19
LBB14_55:
	mov	w21, #0                         ; =0x0
	adrp	x8, _gLastError@PAGE
	ldr	x20, [x8, _gLastError@PAGEOFF]
Lloh452:
	adrp	x9, l__unnamed_cfstring_.647@PAGE
Lloh453:
	add	x9, x9, l__unnamed_cfstring_.647@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
LBB14_56:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
LBB14_57:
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
LBB14_58:
Ltmp492:
	b	LBB14_60
LBB14_59:
Ltmp537:
LBB14_60:
	mov	x23, x0
LBB14_61:
	cmp	w1, #1
	b.ne	LBB14_65
; %bb.62:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh454:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh455:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh456:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh457:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp543:
	str	x20, [sp]
Lloh458:
	adrp	x2, l__unnamed_cfstring_.676@PAGE
Lloh459:
	add	x2, x2, l__unnamed_cfstring_.676@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp544:
; %bb.63:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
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
	adrp	x8, _gBlockWindows@PAGE
	ldr	x0, [x8, _gBlockWindows@PAGEOFF]
	str	xzr, [x8, _gBlockWindows@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gBlockFills@PAGE
	ldr	x0, [x8, _gBlockFills@PAGEOFF]
	str	xzr, [x8, _gBlockFills@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gBlockLayers@PAGE
	ldr	x0, [x8, _gBlockLayers@PAGEOFF]
	str	xzr, [x8, _gBlockLayers@PAGEOFF]
	bl	_objc_release
Lloh460:
	adrp	x8, _gBlockerShownCount@PAGE
	str	wzr, [x8, _gBlockerShownCount@PAGEOFF]
Lloh461:
	adrp	x8, _gWindowShown@PAGE
	strb	wzr, [x8, _gWindowShown@PAGEOFF]
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB14_3
LBB14_64:
Ltmp545:
	mov	x23, x0
	bl	_objc_end_catch
LBB14_65:
	mov	x0, x23
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh380, Lloh381
	.loh AdrpLdr	Lloh378, Lloh379
	.loh AdrpLdrGotLdr	Lloh385, Lloh386, Lloh387
	.loh AdrpLdrGotLdr	Lloh382, Lloh383, Lloh384
	.loh AdrpAdd	Lloh388, Lloh389
	.loh AdrpLdr	Lloh390, Lloh391
	.loh AdrpLdr	Lloh394, Lloh395
	.loh AdrpAdrp	Lloh392, Lloh394
	.loh AdrpLdr	Lloh392, Lloh393
	.loh AdrpLdr	Lloh396, Lloh397
	.loh AdrpLdr	Lloh398, Lloh399
	.loh AdrpLdr	Lloh400, Lloh401
	.loh AdrpLdr	Lloh405, Lloh406
	.loh AdrpLdrGotLdr	Lloh402, Lloh403, Lloh404
	.loh AdrpLdr	Lloh407, Lloh408
	.loh AdrpLdr	Lloh409, Lloh410
	.loh AdrpLdr	Lloh411, Lloh412
	.loh AdrpLdr	Lloh413, Lloh414
	.loh AdrpLdr	Lloh415, Lloh416
	.loh AdrpAdd	Lloh417, Lloh418
	.loh AdrpLdr	Lloh425, Lloh426
	.loh AdrpAdrp	Lloh423, Lloh425
	.loh AdrpLdr	Lloh423, Lloh424
	.loh AdrpAdrp	Lloh421, Lloh423
	.loh AdrpLdr	Lloh421, Lloh422
	.loh AdrpAdrp	Lloh419, Lloh421
	.loh AdrpLdr	Lloh419, Lloh420
	.loh AdrpLdr	Lloh429, Lloh430
	.loh AdrpAdrp	Lloh427, Lloh429
	.loh AdrpLdr	Lloh427, Lloh428
	.loh AdrpLdr	Lloh431, Lloh432
	.loh AdrpLdr	Lloh433, Lloh434
	.loh AdrpLdr	Lloh435, Lloh436
	.loh AdrpLdr	Lloh437, Lloh438
	.loh AdrpLdrGotLdr	Lloh443, Lloh444, Lloh445
	.loh AdrpAdrp	Lloh441, Lloh442
	.loh AdrpAdrp	Lloh440, Lloh441
	.loh AdrpAdrp	Lloh439, Lloh440
	.loh AdrpAdd	Lloh448, Lloh449
	.loh AdrpAdd	Lloh446, Lloh447
	.loh AdrpAdd	Lloh450, Lloh451
	.loh AdrpAdd	Lloh452, Lloh453
	.loh AdrpAdd	Lloh458, Lloh459
	.loh AdrpLdr	Lloh456, Lloh457
	.loh AdrpAdrp	Lloh454, Lloh456
	.loh AdrpLdr	Lloh454, Lloh455
	.loh AdrpAdrp	Lloh460, Lloh461
Lfunc_end12:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table14:
Lexception12:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase12-Lttbaseref12
Lttbaseref12:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end12-Lcst_begin12
Lcst_begin12:
	.uleb128 Lfunc_begin12-Lfunc_begin12    ; >> Call Site 1 <<
	.uleb128 Ltmp463-Lfunc_begin12          ;   Call between Lfunc_begin12 and Ltmp463
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp463-Lfunc_begin12          ; >> Call Site 2 <<
	.uleb128 Ltmp464-Ltmp463                ;   Call between Ltmp463 and Ltmp464
	.uleb128 Ltmp465-Lfunc_begin12          ;     jumps to Ltmp465
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp466-Lfunc_begin12          ; >> Call Site 3 <<
	.uleb128 Ltmp469-Ltmp466                ;   Call between Ltmp466 and Ltmp469
	.uleb128 Ltmp470-Lfunc_begin12          ;     jumps to Ltmp470
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp471-Lfunc_begin12          ; >> Call Site 4 <<
	.uleb128 Ltmp478-Ltmp471                ;   Call between Ltmp471 and Ltmp478
	.uleb128 Ltmp479-Lfunc_begin12          ;     jumps to Ltmp479
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp478-Lfunc_begin12          ; >> Call Site 5 <<
	.uleb128 Ltmp480-Ltmp478                ;   Call between Ltmp478 and Ltmp480
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp480-Lfunc_begin12          ; >> Call Site 6 <<
	.uleb128 Ltmp483-Ltmp480                ;   Call between Ltmp480 and Ltmp483
	.uleb128 Ltmp492-Lfunc_begin12          ;     jumps to Ltmp492
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp483-Lfunc_begin12          ; >> Call Site 7 <<
	.uleb128 Ltmp484-Ltmp483                ;   Call between Ltmp483 and Ltmp484
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp484-Lfunc_begin12          ; >> Call Site 8 <<
	.uleb128 Ltmp491-Ltmp484                ;   Call between Ltmp484 and Ltmp491
	.uleb128 Ltmp492-Lfunc_begin12          ;     jumps to Ltmp492
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp493-Lfunc_begin12          ; >> Call Site 9 <<
	.uleb128 Ltmp505-Ltmp493                ;   Call between Ltmp493 and Ltmp505
	.uleb128 Ltmp537-Lfunc_begin12          ;     jumps to Ltmp537
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp505-Lfunc_begin12          ; >> Call Site 10 <<
	.uleb128 Ltmp506-Ltmp505                ;   Call between Ltmp505 and Ltmp506
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp506-Lfunc_begin12          ; >> Call Site 11 <<
	.uleb128 Ltmp513-Ltmp506                ;   Call between Ltmp506 and Ltmp513
	.uleb128 Ltmp537-Lfunc_begin12          ;     jumps to Ltmp537
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp513-Lfunc_begin12          ; >> Call Site 12 <<
	.uleb128 Ltmp514-Ltmp513                ;   Call between Ltmp513 and Ltmp514
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp514-Lfunc_begin12          ; >> Call Site 13 <<
	.uleb128 Ltmp515-Ltmp514                ;   Call between Ltmp514 and Ltmp515
	.uleb128 Ltmp516-Lfunc_begin12          ;     jumps to Ltmp516
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp517-Lfunc_begin12          ; >> Call Site 14 <<
	.uleb128 Ltmp518-Ltmp517                ;   Call between Ltmp517 and Ltmp518
	.uleb128 Ltmp537-Lfunc_begin12          ;     jumps to Ltmp537
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp518-Lfunc_begin12          ; >> Call Site 15 <<
	.uleb128 Ltmp519-Ltmp518                ;   Call between Ltmp518 and Ltmp519
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp519-Lfunc_begin12          ; >> Call Site 16 <<
	.uleb128 Ltmp520-Ltmp519                ;   Call between Ltmp519 and Ltmp520
	.uleb128 Ltmp537-Lfunc_begin12          ;     jumps to Ltmp537
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp520-Lfunc_begin12          ; >> Call Site 17 <<
	.uleb128 Ltmp521-Ltmp520                ;   Call between Ltmp520 and Ltmp521
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp521-Lfunc_begin12          ; >> Call Site 18 <<
	.uleb128 Ltmp522-Ltmp521                ;   Call between Ltmp521 and Ltmp522
	.uleb128 Ltmp537-Lfunc_begin12          ;     jumps to Ltmp537
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp522-Lfunc_begin12          ; >> Call Site 19 <<
	.uleb128 Ltmp523-Ltmp522                ;   Call between Ltmp522 and Ltmp523
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp523-Lfunc_begin12          ; >> Call Site 20 <<
	.uleb128 Ltmp524-Ltmp523                ;   Call between Ltmp523 and Ltmp524
	.uleb128 Ltmp537-Lfunc_begin12          ;     jumps to Ltmp537
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp524-Lfunc_begin12          ; >> Call Site 21 <<
	.uleb128 Ltmp525-Ltmp524                ;   Call between Ltmp524 and Ltmp525
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp525-Lfunc_begin12          ; >> Call Site 22 <<
	.uleb128 Ltmp526-Ltmp525                ;   Call between Ltmp525 and Ltmp526
	.uleb128 Ltmp537-Lfunc_begin12          ;     jumps to Ltmp537
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp526-Lfunc_begin12          ; >> Call Site 23 <<
	.uleb128 Ltmp527-Ltmp526                ;   Call between Ltmp526 and Ltmp527
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp527-Lfunc_begin12          ; >> Call Site 24 <<
	.uleb128 Ltmp528-Ltmp527                ;   Call between Ltmp527 and Ltmp528
	.uleb128 Ltmp537-Lfunc_begin12          ;     jumps to Ltmp537
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp528-Lfunc_begin12          ; >> Call Site 25 <<
	.uleb128 Ltmp529-Ltmp528                ;   Call between Ltmp528 and Ltmp529
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp529-Lfunc_begin12          ; >> Call Site 26 <<
	.uleb128 Ltmp530-Ltmp529                ;   Call between Ltmp529 and Ltmp530
	.uleb128 Ltmp537-Lfunc_begin12          ;     jumps to Ltmp537
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp530-Lfunc_begin12          ; >> Call Site 27 <<
	.uleb128 Ltmp531-Ltmp530                ;   Call between Ltmp530 and Ltmp531
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp531-Lfunc_begin12          ; >> Call Site 28 <<
	.uleb128 Ltmp532-Ltmp531                ;   Call between Ltmp531 and Ltmp532
	.uleb128 Ltmp537-Lfunc_begin12          ;     jumps to Ltmp537
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp532-Lfunc_begin12          ; >> Call Site 29 <<
	.uleb128 Ltmp533-Ltmp532                ;   Call between Ltmp532 and Ltmp533
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp533-Lfunc_begin12          ; >> Call Site 30 <<
	.uleb128 Ltmp534-Ltmp533                ;   Call between Ltmp533 and Ltmp534
	.uleb128 Ltmp537-Lfunc_begin12          ;     jumps to Ltmp537
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp534-Lfunc_begin12          ; >> Call Site 31 <<
	.uleb128 Ltmp535-Ltmp534                ;   Call between Ltmp534 and Ltmp535
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp535-Lfunc_begin12          ; >> Call Site 32 <<
	.uleb128 Ltmp536-Ltmp535                ;   Call between Ltmp535 and Ltmp536
	.uleb128 Ltmp537-Lfunc_begin12          ;     jumps to Ltmp537
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp536-Lfunc_begin12          ; >> Call Site 33 <<
	.uleb128 Ltmp538-Ltmp536                ;   Call between Ltmp536 and Ltmp538
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp538-Lfunc_begin12          ; >> Call Site 34 <<
	.uleb128 Ltmp541-Ltmp538                ;   Call between Ltmp538 and Ltmp541
	.uleb128 Ltmp542-Lfunc_begin12          ;     jumps to Ltmp542
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp541-Lfunc_begin12          ; >> Call Site 35 <<
	.uleb128 Ltmp499-Ltmp541                ;   Call between Ltmp541 and Ltmp499
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp499-Lfunc_begin12          ; >> Call Site 36 <<
	.uleb128 Ltmp500-Ltmp499                ;   Call between Ltmp499 and Ltmp500
	.uleb128 Ltmp501-Lfunc_begin12          ;     jumps to Ltmp501
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp500-Lfunc_begin12          ; >> Call Site 37 <<
	.uleb128 Ltmp543-Ltmp500                ;   Call between Ltmp500 and Ltmp543
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp543-Lfunc_begin12          ; >> Call Site 38 <<
	.uleb128 Ltmp544-Ltmp543                ;   Call between Ltmp543 and Ltmp544
	.uleb128 Ltmp545-Lfunc_begin12          ;     jumps to Ltmp545
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp544-Lfunc_begin12          ; >> Call Site 39 <<
	.uleb128 Lfunc_end12-Ltmp544            ;   Call between Ltmp544 and Lfunc_end12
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
Ltmp2562:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2562
Lttbase12:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_enter_failsafe
_tg_enter_failsafe:                     ; @tg_enter_failsafe
Lfunc_begin13:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception13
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
Lloh462:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.500@PAGE
Lloh463:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.500@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh464:
	adrp	x20, _gLock@PAGE
Lloh465:
	add	x20, x20, _gLock@PAGEOFF
	mov	x0, x20
	bl	_pthread_mutex_lock
Lloh466:
	adrp	x8, _gState@PAGE+2376
Lloh467:
	add	x8, x8, _gState@PAGEOFF+2376
	ldrb	w21, [x8, #219]
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, #219]
	str	wzr, [x8]
	strb	wzr, [x8, #4]
	ldr	w9, [x8, #8]
	add	w9, w9, #1
	str	w9, [x8, #8]
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
	mov	x0, x20
	bl	_pthread_mutex_unlock
	tbnz	w21, #0, LBB15_2
; %bb.1:
Lloh468:
	adrp	x8, l__unnamed_cfstring_.71@PAGE
Lloh469:
	add	x8, x8, l__unnamed_cfstring_.71@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
	str	x8, [sp]
Lloh470:
	adrp	x0, l__unnamed_cfstring_.702@PAGE
Lloh471:
	add	x0, x0, l__unnamed_cfstring_.702@PAGEOFF
	bl	_rl_log
LBB15_2:
Lloh472:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh473:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh474:
	ldr	w8, [x8]
Lloh475:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh476:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh477:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB15_4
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
	adrp	x8, _gBlockWindows@PAGE
	ldr	x0, [x8, _gBlockWindows@PAGEOFF]
	str	xzr, [x8, _gBlockWindows@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gBlockFills@PAGE
	ldr	x0, [x8, _gBlockFills@PAGEOFF]
	str	xzr, [x8, _gBlockFills@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gBlockLayers@PAGE
	ldr	x0, [x8, _gBlockLayers@PAGEOFF]
	str	xzr, [x8, _gBlockLayers@PAGEOFF]
	bl	_objc_release
Lloh478:
	adrp	x8, _gBlockerShownCount@PAGE
	str	wzr, [x8, _gBlockerShownCount@PAGEOFF]
Lloh479:
	adrp	x8, _gWindowShown@PAGE
	strb	wzr, [x8, _gWindowShown@PAGEOFF]
Lloh480:
	adrp	x8, _gRingBroken@PAGE
	strb	wzr, [x8, _gRingBroken@PAGEOFF]
Lloh481:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh482:
	adrp	x8, _gWindowSBpid@PAGE
	str	xzr, [x8, _gWindowSBpid@PAGEOFF]
Lloh483:
	adrp	x8, _gSendEventActive@PAGE
Lloh484:
	add	x8, x8, _gSendEventActive@PAGEOFF
	stlr	wzr, [x8]
Lloh485:
	adrp	x8, _gSendEventInstalled@PAGE
	strb	wzr, [x8, _gSendEventInstalled@PAGEOFF]
Lloh486:
	adrp	x8, _gSendEventConfirmed@PAGE
	strb	wzr, [x8, _gSendEventConfirmed@PAGEOFF]
Lloh487:
	adrp	x8, _gSendEventAppClass@PAGE
	str	xzr, [x8, _gSendEventAppClass@PAGEOFF]
Lloh488:
	adrp	x8, _gSendEventSelRemote@PAGE
	str	xzr, [x8, _gSendEventSelRemote@PAGEOFF]
Lloh489:
	adrp	x8, _gSendEventOrigIMP@PAGE
	str	xzr, [x8, _gSendEventOrigIMP@PAGEOFF]
Lloh490:
	adrp	x8, _gSendEventHookIMP@PAGE
	str	xzr, [x8, _gSendEventHookIMP@PAGEOFF]
Lloh491:
	adrp	x8, _gSendEventOrigFn@PAGE
	str	xzr, [x8, _gSendEventOrigFn@PAGEOFF]
	b	LBB15_7
LBB15_4:
Ltmp546:
	mov	w0, #0                          ; =0x0
	bl	_tg_window_show
Ltmp547:
LBB15_5:
	adrp	x8, _gSendEventInstalled@PAGE
	ldrb	w8, [x8, _gSendEventInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB15_7
; %bb.6:
Ltmp549:
	mov	w0, #0                          ; =0x0
	bl	_tg_send_event_set_active
Ltmp550:
LBB15_7:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2563
	brk	#0xc471
Ltmp2563:
	b	_objc_release
LBB15_8:
Ltmp551:
	cmp	w1, #1
	b.ne	LBB15_12
; %bb.9:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB15_7
LBB15_10:
Ltmp548:
	cmp	w1, #1
	b.ne	LBB15_12
; %bb.11:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB15_5
LBB15_12:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh466, Lloh467
	.loh AdrpAdd	Lloh464, Lloh465
	.loh AdrpLdr	Lloh462, Lloh463
	.loh AdrpAdd	Lloh470, Lloh471
	.loh AdrpAdd	Lloh468, Lloh469
	.loh AdrpLdrGotLdr	Lloh475, Lloh476, Lloh477
	.loh AdrpLdrGotLdr	Lloh472, Lloh473, Lloh474
	.loh AdrpAdrp	Lloh490, Lloh491
	.loh AdrpAdrp	Lloh489, Lloh490
	.loh AdrpAdrp	Lloh488, Lloh489
	.loh AdrpAdrp	Lloh487, Lloh488
	.loh AdrpAdrp	Lloh486, Lloh487
	.loh AdrpAdrp	Lloh485, Lloh486
	.loh AdrpAdd	Lloh483, Lloh484
	.loh AdrpAdrp	Lloh482, Lloh483
	.loh AdrpAdrp	Lloh481, Lloh482
	.loh AdrpAdrp	Lloh480, Lloh481
	.loh AdrpAdrp	Lloh479, Lloh480
	.loh AdrpAdrp	Lloh478, Lloh479
Lfunc_end13:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table15:
Lexception13:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase13-Lttbaseref13
Lttbaseref13:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end13-Lcst_begin13
Lcst_begin13:
	.uleb128 Lfunc_begin13-Lfunc_begin13    ; >> Call Site 1 <<
	.uleb128 Ltmp546-Lfunc_begin13          ;   Call between Lfunc_begin13 and Ltmp546
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp546-Lfunc_begin13          ; >> Call Site 2 <<
	.uleb128 Ltmp547-Ltmp546                ;   Call between Ltmp546 and Ltmp547
	.uleb128 Ltmp548-Lfunc_begin13          ;     jumps to Ltmp548
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp549-Lfunc_begin13          ; >> Call Site 3 <<
	.uleb128 Ltmp550-Ltmp549                ;   Call between Ltmp549 and Ltmp550
	.uleb128 Ltmp551-Lfunc_begin13          ;     jumps to Ltmp551
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp550-Lfunc_begin13          ; >> Call Site 4 <<
	.uleb128 Lfunc_end13-Ltmp550            ;   Call between Ltmp550 and Lfunc_end13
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
Ltmp2564:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2564
Lttbase13:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_window_show
_tg_window_show:                        ; @tg_window_show
Lfunc_begin14:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception14
; %bb.0:
	pacibsp
	sub	sp, sp, #80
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
	mov	x8, x0
	adrp	x21, _gWin@PAGE
	ldr	x0, [x21, _gWin@PAGEOFF]
	adrp	x20, _gRoot@PAGE
	ldr	x9, [x20, _gRoot@PAGEOFF]
	cmp	x0, #0
	ccmp	x9, #0, #4, ne
	b.eq	LBB16_16
; %bb.1:
	cbz	w8, LBB16_9
; %bb.2:
Ltmp561:
Lloh492:
	adrp	x0, _gLock@PAGE
Lloh493:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp562:
; %bb.3:
Lloh494:
	adrp	x8, _gState@PAGE+2376
Lloh495:
	ldr	w22, [x8, _gState@PAGEOFF+2376]
Ltmp563:
Lloh496:
	adrp	x0, _gLock@PAGE
Lloh497:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp564:
; %bb.4:
	cmp	w22, #2
	cset	w2, eq
	ldr	x0, [x21, _gWin@PAGEOFF]
Lloh498:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.658@PAGE
Lloh499:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.658@PAGEOFF]
Ltmp566:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp567:
; %bb.5:
	cmp	w22, #2
	cset	w2, eq
	ldr	x0, [x20, _gRoot@PAGEOFF]
Ltmp568:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp569:
; %bb.6:
	adrp	x19, _gWindowShown@PAGE
	ldrb	w8, [x19, _gWindowShown@PAGEOFF]
	tbnz	w8, #0, LBB16_15
; %bb.7:
	ldr	x0, [x21, _gWin@PAGEOFF]
Lloh500:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.660@PAGE
Lloh501:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.660@PAGEOFF]
Ltmp570:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp571:
; %bb.8:
	cmp	w22, #2
	cset	w8, ne
	mov	w9, #1                          ; =0x1
	strb	w9, [x19, _gWindowShown@PAGEOFF]
Lloh502:
	adrp	x9, _UIWindowLevelAlert@GOTPAGE
Lloh503:
	ldr	x9, [x9, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh504:
	ldr	d0, [x9]
	fmov	d1, #12.00000000
	fadd	d0, d0, d1
Ltmp572:
	str	d0, [sp, #16]
	str	x8, [sp, #8]
	str	d0, [sp]
Lloh505:
	adrp	x0, l__unnamed_cfstring_.705@PAGE
Lloh506:
	add	x0, x0, l__unnamed_cfstring_.705@PAGEOFF
	bl	_rl_log
Ltmp573:
	b	LBB16_15
LBB16_9:
	adrp	x19, _gWindowShown@PAGE
	ldrb	w8, [x19, _gWindowShown@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB16_13
; %bb.10:
Lloh507:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.660@PAGE
Lloh508:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.660@PAGEOFF]
Ltmp552:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp553:
; %bb.11:
	strb	wzr, [x19, _gWindowShown@PAGEOFF]
Ltmp554:
Lloh509:
	adrp	x0, l__unnamed_cfstring_.708@PAGE
Lloh510:
	add	x0, x0, l__unnamed_cfstring_.708@PAGEOFF
	bl	_rl_log
Ltmp555:
; %bb.12:
	ldr	x0, [x21, _gWin@PAGEOFF]
LBB16_13:
Lloh511:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.658@PAGE
Lloh512:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.658@PAGEOFF]
Ltmp556:
	mov	x1, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp557:
; %bb.14:
	ldr	x0, [x20, _gRoot@PAGEOFF]
Ltmp558:
	mov	x1, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp559:
LBB16_15:
Ltmp575:
	bl	_tg_update_blockers_now
Ltmp576:
LBB16_16:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #80
	retab
LBB16_17:
Ltmp577:
	mov	x20, x1
	mov	x19, x0
	cmp	w20, #1
	b.ne	LBB16_25
; %bb.18:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh513:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh514:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh515:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh516:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp578:
	str	x19, [sp]
Lloh517:
	adrp	x2, l__unnamed_cfstring_.711@PAGE
Lloh518:
	add	x2, x2, l__unnamed_cfstring_.711@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp579:
; %bb.19:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp580:
	str	x19, [sp]
Lloh519:
	adrp	x0, l__unnamed_cfstring_.714@PAGE
Lloh520:
	add	x0, x0, l__unnamed_cfstring_.714@PAGEOFF
	bl	_rl_log
Ltmp581:
	b	LBB16_28
LBB16_20:
Ltmp582:
	mov	x20, x1
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB16_25
LBB16_21:
Ltmp565:
	b	LBB16_24
LBB16_22:
Ltmp574:
	b	LBB16_24
LBB16_23:
Ltmp560:
LBB16_24:
	mov	x20, x1
	mov	x19, x0
LBB16_25:
	cmp	w20, #1
	b.ne	LBB16_30
; %bb.26:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh521:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh522:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh523:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh524:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp583:
	str	x19, [sp]
Lloh525:
	adrp	x2, l__unnamed_cfstring_.717@PAGE
Lloh526:
	add	x2, x2, l__unnamed_cfstring_.717@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp584:
; %bb.27:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	adrp	x8, _gWindowShown@PAGE
	strb	wzr, [x8, _gWindowShown@PAGEOFF]
LBB16_28:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2565
	brk	#0xc471
Ltmp2565:
	b	_objc_end_catch
LBB16_29:
Ltmp585:
	mov	x19, x0
	bl	_objc_end_catch
LBB16_30:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh492, Lloh493
	.loh AdrpAdd	Lloh496, Lloh497
	.loh AdrpLdr	Lloh494, Lloh495
	.loh AdrpLdr	Lloh498, Lloh499
	.loh AdrpLdr	Lloh500, Lloh501
	.loh AdrpAdd	Lloh505, Lloh506
	.loh AdrpLdrGotLdr	Lloh502, Lloh503, Lloh504
	.loh AdrpLdr	Lloh507, Lloh508
	.loh AdrpAdd	Lloh509, Lloh510
	.loh AdrpLdr	Lloh511, Lloh512
	.loh AdrpAdd	Lloh517, Lloh518
	.loh AdrpLdr	Lloh515, Lloh516
	.loh AdrpAdrp	Lloh513, Lloh515
	.loh AdrpLdr	Lloh513, Lloh514
	.loh AdrpAdd	Lloh519, Lloh520
	.loh AdrpAdd	Lloh525, Lloh526
	.loh AdrpLdr	Lloh523, Lloh524
	.loh AdrpAdrp	Lloh521, Lloh523
	.loh AdrpLdr	Lloh521, Lloh522
Lfunc_end14:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table16:
Lexception14:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase14-Lttbaseref14
Lttbaseref14:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end14-Lcst_begin14
Lcst_begin14:
	.uleb128 Ltmp561-Lfunc_begin14          ; >> Call Site 1 <<
	.uleb128 Ltmp564-Ltmp561                ;   Call between Ltmp561 and Ltmp564
	.uleb128 Ltmp565-Lfunc_begin14          ;     jumps to Ltmp565
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp566-Lfunc_begin14          ; >> Call Site 2 <<
	.uleb128 Ltmp573-Ltmp566                ;   Call between Ltmp566 and Ltmp573
	.uleb128 Ltmp574-Lfunc_begin14          ;     jumps to Ltmp574
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp552-Lfunc_begin14          ; >> Call Site 3 <<
	.uleb128 Ltmp559-Ltmp552                ;   Call between Ltmp552 and Ltmp559
	.uleb128 Ltmp560-Lfunc_begin14          ;     jumps to Ltmp560
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp575-Lfunc_begin14          ; >> Call Site 4 <<
	.uleb128 Ltmp576-Ltmp575                ;   Call between Ltmp575 and Ltmp576
	.uleb128 Ltmp577-Lfunc_begin14          ;     jumps to Ltmp577
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp576-Lfunc_begin14          ; >> Call Site 5 <<
	.uleb128 Ltmp578-Ltmp576                ;   Call between Ltmp576 and Ltmp578
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp578-Lfunc_begin14          ; >> Call Site 6 <<
	.uleb128 Ltmp579-Ltmp578                ;   Call between Ltmp578 and Ltmp579
	.uleb128 Ltmp582-Lfunc_begin14          ;     jumps to Ltmp582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp579-Lfunc_begin14          ; >> Call Site 7 <<
	.uleb128 Ltmp580-Ltmp579                ;   Call between Ltmp579 and Ltmp580
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp580-Lfunc_begin14          ; >> Call Site 8 <<
	.uleb128 Ltmp581-Ltmp580                ;   Call between Ltmp580 and Ltmp581
	.uleb128 Ltmp582-Lfunc_begin14          ;     jumps to Ltmp582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp581-Lfunc_begin14          ; >> Call Site 9 <<
	.uleb128 Ltmp583-Ltmp581                ;   Call between Ltmp581 and Ltmp583
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp583-Lfunc_begin14          ; >> Call Site 10 <<
	.uleb128 Ltmp584-Ltmp583                ;   Call between Ltmp583 and Ltmp584
	.uleb128 Ltmp585-Lfunc_begin14          ;     jumps to Ltmp585
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp584-Lfunc_begin14          ; >> Call Site 11 <<
	.uleb128 Lfunc_end14-Ltmp584            ;   Call between Ltmp584 and Lfunc_end14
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
Ltmp2566:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2566
Lttbase14:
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
	tbz	w8, #0, LBB17_2
; %bb.1:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB17_2:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh527:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh528:
	ldr	x0, [x0, __dispatch_source_type_timer@GOTPAGEOFF]
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, x20
	bl	_dispatch_source_create
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
	cbz	x19, LBB17_4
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
Lloh529:
	adrp	x0, ___block_literal_global.777@PAGE
Lloh530:
	add	x0, x0, ___block_literal_global.777@PAGEOFF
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
	b	LBB17_5
LBB17_4:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh531:
	adrp	x9, l__unnamed_cfstring_.775@PAGE
Lloh532:
	add	x9, x9, l__unnamed_cfstring_.775@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
LBB17_5:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2567
	brk	#0xc471
Ltmp2567:
	b	_objc_release
	.loh AdrpLdrGot	Lloh527, Lloh528
	.loh AdrpAdd	Lloh529, Lloh530
	.loh AdrpAdd	Lloh531, Lloh532
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tg_schedule_rings
_tg_schedule_rings:                     ; @tg_schedule_rings
	.cfi_startproc
; %bb.0:
	adrp	x8, _gRingUpdatePending@PAGE
	ldrb	w9, [x8, _gRingUpdatePending@PAGEOFF]
	tbz	w9, #0, LBB18_2
; %bb.1:
	ret
LBB18_2:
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
Lloh533:
	adrp	x0, ___block_literal_global.788@PAGE
Lloh534:
	add	x0, x0, ___block_literal_global.788@PAGEOFF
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
	tbz	x16, #62, Ltmp2568
	brk	#0xc471
Ltmp2568:
	b	_objc_release
	.loh AdrpAdd	Lloh533, Lloh534
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tg_send_event_set_active
_tg_send_event_set_active:              ; @tg_send_event_set_active
Lfunc_begin15:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception15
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
	b.ne	LBB19_53
; %bb.1:
Lloh535:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh536:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh537:
	ldr	w8, [x8]
Lloh538:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh539:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh540:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	adrp	x22, _gSendEventInstalled@PAGE
	b.ne	LBB19_5
; %bb.2:
	cbnz	w0, LBB19_53
; %bb.3:
	ldrb	w8, [x22, _gSendEventInstalled@PAGEOFF]
	cbz	w8, LBB19_53
; %bb.4:
Lloh541:
	adrp	x8, _gSendEventActive@PAGE
Lloh542:
	add	x8, x8, _gSendEventActive@PAGEOFF
	stlr	wzr, [x8]
	strb	wzr, [x22, _gSendEventInstalled@PAGEOFF]
Lloh543:
	adrp	x8, _gSendEventConfirmed@PAGE
	strb	wzr, [x8, _gSendEventConfirmed@PAGEOFF]
Lloh544:
	adrp	x8, _gSendEventAppClass@PAGE
	str	xzr, [x8, _gSendEventAppClass@PAGEOFF]
Lloh545:
	adrp	x8, _gSendEventSelRemote@PAGE
	str	xzr, [x8, _gSendEventSelRemote@PAGEOFF]
Lloh546:
	adrp	x8, _gSendEventOrigIMP@PAGE
	str	xzr, [x8, _gSendEventOrigIMP@PAGEOFF]
Lloh547:
	adrp	x8, _gSendEventHookIMP@PAGE
	str	xzr, [x8, _gSendEventHookIMP@PAGEOFF]
Lloh548:
	adrp	x8, _gSendEventOrigFn@PAGE
	str	xzr, [x8, _gSendEventOrigFn@PAGEOFF]
	b	LBB19_53
LBB19_5:
	ldrb	w8, [x22, _gSendEventInstalled@PAGEOFF]
	cbz	w0, LBB19_13
; %bb.6:
	tbz	w8, #0, LBB19_21
LBB19_7:
Lloh549:
	adrp	x22, _gSendEventActive@PAGE
Lloh550:
	add	x22, x22, _gSendEventActive@PAGEOFF
	mov	w8, #1                          ; =0x1
	stlr	w8, [x22]
Lloh551:
	adrp	x8, _gSendEventHookIMP@PAGE
Lloh552:
	ldr	x21, [x8, _gSendEventHookIMP@PAGEOFF]
	adrp	x20, _gSendEventAppClass@PAGE
	ldr	x19, [x20, _gSendEventAppClass@PAGEOFF]
	adrp	x23, _gSendEventSelRemote@PAGE
	ldr	x24, [x23, _gSendEventSelRemote@PAGEOFF]
Ltmp633:
Lloh553:
	adrp	x0, l_.str.829@PAGE
Lloh554:
	add	x0, x0, l_.str.829@PAGEOFF
	bl	_rl_cstr
Ltmp634:
; %bb.8:
Ltmp635:
	stp	x21, x0, [sp, #16]
	stp	x19, x24, [sp]
Lloh555:
	adrp	x0, l_.str.828@PAGE
Lloh556:
	add	x0, x0, l_.str.828@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp636:
; %bb.9:
	mov	x19, x0
	ldr	x8, [x20, _gSendEventAppClass@PAGEOFF]
	ldr	x9, [x23, _gSendEventSelRemote@PAGEOFF]
Ltmp638:
	stp	x8, x9, [sp]
Lloh557:
	adrp	x0, l_.str.809@PAGE
Lloh558:
	add	x0, x0, l_.str.809@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp639:
; %bb.10:
	cbz	x0, LBB19_33
; %bb.11:
Ltmp641:
	str	x0, [sp]
Lloh559:
	adrp	x0, l_.str.810@PAGE
Lloh560:
	add	x0, x0, l_.str.810@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp642:
; %bb.12:
	mov	x20, x0
	b	LBB19_34
LBB19_13:
Lloh561:
	adrp	x9, _gSendEventActive@PAGE
Lloh562:
	add	x9, x9, _gSendEventActive@PAGEOFF
	stlr	wzr, [x9]
	cbz	w8, LBB19_53
; %bb.14:
	adrp	x21, _gSendEventAppClass@PAGE
	ldr	x19, [x21, _gSendEventAppClass@PAGEOFF]
	adrp	x22, _gSendEventSelRemote@PAGE
	ldr	x23, [x22, _gSendEventSelRemote@PAGEOFF]
	adrp	x20, _gSendEventOrigIMP@PAGE
	ldr	x24, [x20, _gSendEventOrigIMP@PAGEOFF]
Ltmp586:
Lloh563:
	adrp	x0, l_.str.829@PAGE
Lloh564:
	add	x0, x0, l_.str.829@PAGEOFF
	bl	_rl_cstr
Ltmp587:
; %bb.15:
Ltmp588:
	stp	x24, x0, [sp, #16]
	stp	x19, x23, [sp]
Lloh565:
	adrp	x0, l_.str.828@PAGE
Lloh566:
	add	x0, x0, l_.str.828@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp589:
; %bb.16:
	mov	x19, x0
	ldr	x8, [x21, _gSendEventAppClass@PAGEOFF]
	ldr	x9, [x22, _gSendEventSelRemote@PAGEOFF]
Ltmp591:
	stp	x8, x9, [sp]
Lloh567:
	adrp	x0, l_.str.809@PAGE
Lloh568:
	add	x0, x0, l_.str.809@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp592:
; %bb.17:
	cbz	x0, LBB19_19
; %bb.18:
Ltmp594:
	str	x0, [sp]
Lloh569:
	adrp	x0, l_.str.810@PAGE
Lloh570:
	add	x0, x0, l_.str.810@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp595:
LBB19_19:
	ldr	x8, [x20, _gSendEventOrigIMP@PAGEOFF]
	cmp	x0, x8
	cset	w9, eq
	adrp	x10, _gSendEventConfirmed@PAGE
	strb	w9, [x10, _gSendEventConfirmed@PAGEOFF]
	b.ne	LBB19_32
; %bb.20:
Ltmp598:
Lloh571:
	adrp	x0, l__unnamed_cfstring_.844@PAGE
Lloh572:
	add	x0, x0, l__unnamed_cfstring_.844@PAGEOFF
	bl	_rl_log
Ltmp599:
	b	LBB19_53
LBB19_21:
Ltmp601:
Lloh573:
	adrp	x0, l__unnamed_cfstring_.803@PAGE
Lloh574:
	add	x0, x0, l__unnamed_cfstring_.803@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp602:
; %bb.22:
Ltmp604:
	mov	x20, x0
Lloh575:
	adrp	x0, l_.str.804@PAGE
Lloh576:
	add	x0, x0, l_.str.804@PAGEOFF
	bl	_rl_class
Ltmp605:
; %bb.23:
Ltmp607:
	mov	x19, x0
Lloh577:
	adrp	x0, l_.str.805@PAGE
Lloh578:
	add	x0, x0, l_.str.805@PAGEOFF
	bl	_rl_sel
Ltmp608:
; %bb.24:
	cbz	x20, LBB19_31
; %bb.25:
	cbz	x19, LBB19_31
; %bb.26:
	mov	x21, x0
	cbz	x0, LBB19_31
; %bb.27:
Lloh579:
	adrp	x8, _gSendEventAppClass@PAGE
	str	x19, [x8, _gSendEventAppClass@PAGEOFF]
Lloh580:
	adrp	x8, _gSendEventSelRemote@PAGE
	str	x21, [x8, _gSendEventSelRemote@PAGEOFF]
Ltmp612:
	stp	x19, x21, [sp]
Lloh581:
	adrp	x0, l_.str.809@PAGE
Lloh582:
	add	x0, x0, l_.str.809@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp613:
; %bb.28:
	cbz	x0, LBB19_37
; %bb.29:
Ltmp614:
	str	x0, [sp]
Lloh583:
	adrp	x0, l_.str.810@PAGE
Lloh584:
	add	x0, x0, l_.str.810@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp615:
; %bb.30:
	adrp	x8, _gSendEventOrigIMP@PAGE
	str	x0, [x8, _gSendEventOrigIMP@PAGEOFF]
	b	LBB19_38
LBB19_31:
Ltmp609:
Lloh585:
	adrp	x0, l__unnamed_cfstring_.808@PAGE
Lloh586:
	add	x0, x0, l__unnamed_cfstring_.808@PAGEOFF
	bl	_rl_log
Ltmp610:
	b	LBB19_53
LBB19_32:
Ltmp596:
	stp	x0, x8, [sp, #8]
	str	x19, [sp]
Lloh587:
	adrp	x0, l__unnamed_cfstring_.841@PAGE
Lloh588:
	add	x0, x0, l__unnamed_cfstring_.841@PAGEOFF
	bl	_rl_log
Ltmp597:
	b	LBB19_53
LBB19_33:
	mov	x20, #0                         ; =0x0
LBB19_34:
	cmp	x20, x21
	cset	w8, eq
	adrp	x9, _gSendEventConfirmed@PAGE
	strb	w8, [x9, _gSendEventConfirmed@PAGEOFF]
	b.ne	LBB19_36
; %bb.35:
Ltmp645:
Lloh589:
	adrp	x0, l__unnamed_cfstring_.838@PAGE
Lloh590:
	add	x0, x0, l__unnamed_cfstring_.838@PAGEOFF
	bl	_rl_log
Ltmp646:
	b	LBB19_53
LBB19_36:
	stlr	wzr, [x22]
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh591:
	adrp	x9, l__unnamed_cfstring_.832@PAGE
Lloh592:
	add	x9, x9, l__unnamed_cfstring_.832@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
Ltmp643:
	stp	x20, x21, [sp, #8]
	str	x19, [sp]
Lloh593:
	adrp	x0, l__unnamed_cfstring_.835@PAGE
Lloh594:
	add	x0, x0, l__unnamed_cfstring_.835@PAGEOFF
	bl	_rl_log
Ltmp644:
	b	LBB19_53
LBB19_37:
Lloh595:
	adrp	x8, _gSendEventOrigIMP@PAGE
Lloh596:
	ldr	x0, [x8, _gSendEventOrigIMP@PAGEOFF]
LBB19_38:
	cbz	x0, LBB19_48
; %bb.39:
	str	xzr, [sp, #40]
Lloh597:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.815@PAGE
Lloh598:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.815@PAGEOFF]
Ltmp616:
	adrp	x16, _tg_send_event_hook@PAGE
	add	x16, x16, _tg_send_event_hook@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #40
	mov	x0, x20
	bl	_MSHookMessageEx
Ltmp617:
; %bb.40:
	ldr	x8, [sp, #40]
	cbz	x8, LBB19_49
; %bb.41:
	adrp	x9, _gSendEventOrigFn@PAGE
	str	x8, [x9, _gSendEventOrigFn@PAGEOFF]
Ltmp618:
	stp	x19, x21, [sp]
Lloh599:
	adrp	x0, l_.str.809@PAGE
Lloh600:
	add	x0, x0, l_.str.809@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp619:
; %bb.42:
	adrp	x19, _gSendEventHookIMP@PAGE
	cbz	x0, LBB19_50
; %bb.43:
Ltmp620:
	str	x0, [sp]
Lloh601:
	adrp	x0, l_.str.810@PAGE
Lloh602:
	add	x0, x0, l_.str.810@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp621:
; %bb.44:
	str	x0, [x19, _gSendEventHookIMP@PAGEOFF]
	cbz	x0, LBB19_51
; %bb.45:
Lloh603:
	adrp	x8, _gSendEventOrigIMP@PAGE
Lloh604:
	ldr	x8, [x8, _gSendEventOrigIMP@PAGEOFF]
	cmp	x0, x8
	b.eq	LBB19_51
; %bb.46:
	mov	w9, #1                          ; =0x1
	strb	w9, [x22, _gSendEventInstalled@PAGEOFF]
Ltmp622:
	stp	x8, x0, [sp]
Lloh605:
	adrp	x0, l__unnamed_cfstring_.827@PAGE
Lloh606:
	add	x0, x0, l__unnamed_cfstring_.827@PAGEOFF
	bl	_rl_log
Ltmp623:
; %bb.47:
	ldrb	w8, [x22, _gSendEventInstalled@PAGEOFF]
	cmp	w8, #1
	b.eq	LBB19_7
	b	LBB19_53
LBB19_48:
Ltmp630:
Lloh607:
	adrp	x0, l__unnamed_cfstring_.813@PAGE
Lloh608:
	add	x0, x0, l__unnamed_cfstring_.813@PAGEOFF
	bl	_rl_log
Ltmp631:
	b	LBB19_53
LBB19_49:
Ltmp627:
Lloh609:
	adrp	x0, l__unnamed_cfstring_.818@PAGE
Lloh610:
	add	x0, x0, l__unnamed_cfstring_.818@PAGEOFF
	bl	_rl_log
Ltmp628:
	b	LBB19_53
LBB19_50:
	str	xzr, [x19, _gSendEventHookIMP@PAGEOFF]
LBB19_51:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh611:
	adrp	x9, l__unnamed_cfstring_.821@PAGE
Lloh612:
	add	x9, x9, l__unnamed_cfstring_.821@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
Lloh613:
	adrp	x8, _gSendEventOrigIMP@PAGE
Lloh614:
	ldr	x8, [x8, _gSendEventOrigIMP@PAGEOFF]
	ldr	x9, [x19, _gSendEventHookIMP@PAGEOFF]
Ltmp624:
	stp	x8, x9, [sp]
Lloh615:
	adrp	x0, l__unnamed_cfstring_.824@PAGE
Lloh616:
	add	x0, x0, l__unnamed_cfstring_.824@PAGEOFF
	bl	_rl_log
Ltmp625:
; %bb.52:
	str	xzr, [x19, _gSendEventHookIMP@PAGEOFF]
LBB19_53:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
LBB19_54:
Ltmp629:
	b	LBB19_66
LBB19_55:
Ltmp626:
	b	LBB19_66
LBB19_56:
Ltmp632:
	b	LBB19_66
LBB19_57:
Ltmp593:
	b	LBB19_66
LBB19_58:
Ltmp606:
	b	LBB19_66
LBB19_59:
Ltmp603:
	b	LBB19_66
LBB19_60:
Ltmp640:
	b	LBB19_66
LBB19_61:
Ltmp611:
	b	LBB19_66
LBB19_62:
Ltmp600:
	b	LBB19_66
LBB19_63:
Ltmp647:
	b	LBB19_66
LBB19_64:
Ltmp590:
	b	LBB19_66
LBB19_65:
Ltmp637:
LBB19_66:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB19_71
; %bb.67:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh617:
	adrp	x8, _gSendEventActive@PAGE
Lloh618:
	add	x8, x8, _gSendEventActive@PAGEOFF
	stlr	wzr, [x8]
Lloh619:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh620:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh621:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh622:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp648:
	str	x19, [sp]
Lloh623:
	adrp	x2, l__unnamed_cfstring_.847@PAGE
Lloh624:
	add	x2, x2, l__unnamed_cfstring_.847@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp649:
; %bb.68:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp650:
	str	x19, [sp]
Lloh625:
	adrp	x0, l__unnamed_cfstring_.850@PAGE
Lloh626:
	add	x0, x0, l__unnamed_cfstring_.850@PAGEOFF
	bl	_rl_log
Ltmp651:
; %bb.69:
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB19_53
LBB19_70:
Ltmp652:
	mov	x19, x0
	bl	_objc_end_catch
LBB19_71:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh538, Lloh539, Lloh540
	.loh AdrpLdrGotLdr	Lloh535, Lloh536, Lloh537
	.loh AdrpAdrp	Lloh547, Lloh548
	.loh AdrpAdrp	Lloh546, Lloh547
	.loh AdrpAdrp	Lloh545, Lloh546
	.loh AdrpAdrp	Lloh544, Lloh545
	.loh AdrpAdrp	Lloh543, Lloh544
	.loh AdrpAdd	Lloh541, Lloh542
	.loh AdrpAdd	Lloh553, Lloh554
	.loh AdrpLdr	Lloh551, Lloh552
	.loh AdrpAdd	Lloh549, Lloh550
	.loh AdrpAdd	Lloh555, Lloh556
	.loh AdrpAdd	Lloh557, Lloh558
	.loh AdrpAdd	Lloh559, Lloh560
	.loh AdrpAdd	Lloh561, Lloh562
	.loh AdrpAdd	Lloh563, Lloh564
	.loh AdrpAdd	Lloh565, Lloh566
	.loh AdrpAdd	Lloh567, Lloh568
	.loh AdrpAdd	Lloh569, Lloh570
	.loh AdrpAdd	Lloh571, Lloh572
	.loh AdrpAdd	Lloh573, Lloh574
	.loh AdrpAdd	Lloh575, Lloh576
	.loh AdrpAdd	Lloh577, Lloh578
	.loh AdrpAdd	Lloh581, Lloh582
	.loh AdrpAdrp	Lloh579, Lloh580
	.loh AdrpAdd	Lloh583, Lloh584
	.loh AdrpAdd	Lloh585, Lloh586
	.loh AdrpAdd	Lloh587, Lloh588
	.loh AdrpAdd	Lloh589, Lloh590
	.loh AdrpAdd	Lloh593, Lloh594
	.loh AdrpAdd	Lloh591, Lloh592
	.loh AdrpLdr	Lloh595, Lloh596
	.loh AdrpLdr	Lloh597, Lloh598
	.loh AdrpAdd	Lloh599, Lloh600
	.loh AdrpAdd	Lloh601, Lloh602
	.loh AdrpLdr	Lloh603, Lloh604
	.loh AdrpAdd	Lloh605, Lloh606
	.loh AdrpAdd	Lloh607, Lloh608
	.loh AdrpAdd	Lloh609, Lloh610
	.loh AdrpAdd	Lloh615, Lloh616
	.loh AdrpLdr	Lloh613, Lloh614
	.loh AdrpAdd	Lloh611, Lloh612
	.loh AdrpAdd	Lloh623, Lloh624
	.loh AdrpLdr	Lloh621, Lloh622
	.loh AdrpAdrp	Lloh619, Lloh621
	.loh AdrpLdr	Lloh619, Lloh620
	.loh AdrpAdd	Lloh617, Lloh618
	.loh AdrpAdd	Lloh625, Lloh626
Lfunc_end15:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table19:
Lexception15:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase15-Lttbaseref15
Lttbaseref15:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end15-Lcst_begin15
Lcst_begin15:
	.uleb128 Ltmp633-Lfunc_begin15          ; >> Call Site 1 <<
	.uleb128 Ltmp636-Ltmp633                ;   Call between Ltmp633 and Ltmp636
	.uleb128 Ltmp637-Lfunc_begin15          ;     jumps to Ltmp637
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp638-Lfunc_begin15          ; >> Call Site 2 <<
	.uleb128 Ltmp639-Ltmp638                ;   Call between Ltmp638 and Ltmp639
	.uleb128 Ltmp640-Lfunc_begin15          ;     jumps to Ltmp640
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp641-Lfunc_begin15          ; >> Call Site 3 <<
	.uleb128 Ltmp642-Ltmp641                ;   Call between Ltmp641 and Ltmp642
	.uleb128 Ltmp647-Lfunc_begin15          ;     jumps to Ltmp647
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp586-Lfunc_begin15          ; >> Call Site 4 <<
	.uleb128 Ltmp589-Ltmp586                ;   Call between Ltmp586 and Ltmp589
	.uleb128 Ltmp590-Lfunc_begin15          ;     jumps to Ltmp590
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp591-Lfunc_begin15          ; >> Call Site 5 <<
	.uleb128 Ltmp592-Ltmp591                ;   Call between Ltmp591 and Ltmp592
	.uleb128 Ltmp593-Lfunc_begin15          ;     jumps to Ltmp593
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp594-Lfunc_begin15          ; >> Call Site 6 <<
	.uleb128 Ltmp599-Ltmp594                ;   Call between Ltmp594 and Ltmp599
	.uleb128 Ltmp600-Lfunc_begin15          ;     jumps to Ltmp600
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp601-Lfunc_begin15          ; >> Call Site 7 <<
	.uleb128 Ltmp602-Ltmp601                ;   Call between Ltmp601 and Ltmp602
	.uleb128 Ltmp603-Lfunc_begin15          ;     jumps to Ltmp603
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp604-Lfunc_begin15          ; >> Call Site 8 <<
	.uleb128 Ltmp605-Ltmp604                ;   Call between Ltmp604 and Ltmp605
	.uleb128 Ltmp606-Lfunc_begin15          ;     jumps to Ltmp606
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp607-Lfunc_begin15          ; >> Call Site 9 <<
	.uleb128 Ltmp608-Ltmp607                ;   Call between Ltmp607 and Ltmp608
	.uleb128 Ltmp611-Lfunc_begin15          ;     jumps to Ltmp611
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp612-Lfunc_begin15          ; >> Call Site 10 <<
	.uleb128 Ltmp615-Ltmp612                ;   Call between Ltmp612 and Ltmp615
	.uleb128 Ltmp632-Lfunc_begin15          ;     jumps to Ltmp632
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp609-Lfunc_begin15          ; >> Call Site 11 <<
	.uleb128 Ltmp610-Ltmp609                ;   Call between Ltmp609 and Ltmp610
	.uleb128 Ltmp611-Lfunc_begin15          ;     jumps to Ltmp611
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp596-Lfunc_begin15          ; >> Call Site 12 <<
	.uleb128 Ltmp597-Ltmp596                ;   Call between Ltmp596 and Ltmp597
	.uleb128 Ltmp600-Lfunc_begin15          ;     jumps to Ltmp600
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp645-Lfunc_begin15          ; >> Call Site 13 <<
	.uleb128 Ltmp646-Ltmp645                ;   Call between Ltmp645 and Ltmp646
	.uleb128 Ltmp647-Lfunc_begin15          ;     jumps to Ltmp647
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp646-Lfunc_begin15          ; >> Call Site 14 <<
	.uleb128 Ltmp643-Ltmp646                ;   Call between Ltmp646 and Ltmp643
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp643-Lfunc_begin15          ; >> Call Site 15 <<
	.uleb128 Ltmp644-Ltmp643                ;   Call between Ltmp643 and Ltmp644
	.uleb128 Ltmp647-Lfunc_begin15          ;     jumps to Ltmp647
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp616-Lfunc_begin15          ; >> Call Site 16 <<
	.uleb128 Ltmp617-Ltmp616                ;   Call between Ltmp616 and Ltmp617
	.uleb128 Ltmp629-Lfunc_begin15          ;     jumps to Ltmp629
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp618-Lfunc_begin15          ; >> Call Site 17 <<
	.uleb128 Ltmp623-Ltmp618                ;   Call between Ltmp618 and Ltmp623
	.uleb128 Ltmp626-Lfunc_begin15          ;     jumps to Ltmp626
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp630-Lfunc_begin15          ; >> Call Site 18 <<
	.uleb128 Ltmp631-Ltmp630                ;   Call between Ltmp630 and Ltmp631
	.uleb128 Ltmp632-Lfunc_begin15          ;     jumps to Ltmp632
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp627-Lfunc_begin15          ; >> Call Site 19 <<
	.uleb128 Ltmp628-Ltmp627                ;   Call between Ltmp627 and Ltmp628
	.uleb128 Ltmp629-Lfunc_begin15          ;     jumps to Ltmp629
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp628-Lfunc_begin15          ; >> Call Site 20 <<
	.uleb128 Ltmp624-Ltmp628                ;   Call between Ltmp628 and Ltmp624
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp624-Lfunc_begin15          ; >> Call Site 21 <<
	.uleb128 Ltmp625-Ltmp624                ;   Call between Ltmp624 and Ltmp625
	.uleb128 Ltmp626-Lfunc_begin15          ;     jumps to Ltmp626
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp625-Lfunc_begin15          ; >> Call Site 22 <<
	.uleb128 Ltmp648-Ltmp625                ;   Call between Ltmp625 and Ltmp648
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp648-Lfunc_begin15          ; >> Call Site 23 <<
	.uleb128 Ltmp649-Ltmp648                ;   Call between Ltmp648 and Ltmp649
	.uleb128 Ltmp652-Lfunc_begin15          ;     jumps to Ltmp652
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp649-Lfunc_begin15          ; >> Call Site 24 <<
	.uleb128 Ltmp650-Ltmp649                ;   Call between Ltmp649 and Ltmp650
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp650-Lfunc_begin15          ; >> Call Site 25 <<
	.uleb128 Ltmp651-Ltmp650                ;   Call between Ltmp650 and Ltmp651
	.uleb128 Ltmp652-Lfunc_begin15          ;     jumps to Ltmp652
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp651-Lfunc_begin15          ; >> Call Site 26 <<
	.uleb128 Lfunc_end15-Ltmp651            ;   Call between Ltmp651 and Lfunc_end15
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
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2569:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2569
Lttbase15:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __touchguard_start_recording_block_invoke
___touchguard_start_recording_block_invoke: ; @__touchguard_start_recording_block_invoke
Lfunc_begin16:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception16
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
Ltmp653:
Lloh627:
	adrp	x0, _gLock@PAGE
Lloh628:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp654:
; %bb.1:
	adrp	x8, _gState@PAGE+2380
	ldrb	w8, [x8, _gState@PAGEOFF+2380]
	cmp	w8, #1
	b.ne	LBB20_3
; %bb.2:
Lloh629:
	adrp	x8, _gState@PAGE+2384
Lloh630:
	ldr	w8, [x8, _gState@PAGEOFF+2384]
	ldr	w9, [x19, #40]
	cmp	w8, w9
	cset	w20, eq
	b	LBB20_4
LBB20_3:
	mov	w20, #0                         ; =0x0
LBB20_4:
Ltmp655:
Lloh631:
	adrp	x0, _gLock@PAGE
Lloh632:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp656:
; %bb.5:
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	and	w8, w20, w8
	cmp	w8, #1
	b.ne	LBB20_8
; %bb.6:
	ldr	d0, [x19, #32]
Ltmp657:
	str	d0, [sp]
Lloh633:
	adrp	x0, l__unnamed_cfstring_.52@PAGE
Lloh634:
	add	x0, x0, l__unnamed_cfstring_.52@PAGEOFF
	bl	_rl_log
Ltmp658:
; %bb.7:
Ltmp659:
	mov	w0, #1                          ; =0x1
	bl	_touchguard_stop_recording
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp660:
LBB20_8:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB20_9:
Ltmp661:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB20_14
; %bb.10:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh635:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh636:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh637:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh638:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp662:
	str	x19, [sp]
Lloh639:
	adrp	x2, l__unnamed_cfstring_.55@PAGE
Lloh640:
	add	x2, x2, l__unnamed_cfstring_.55@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp663:
; %bb.11:
Ltmp664:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp665:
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
	tbz	x16, #62, Ltmp2570
	brk	#0xc471
Ltmp2570:
	b	_objc_end_catch
LBB20_13:
Ltmp666:
	mov	x19, x0
	bl	_objc_end_catch
LBB20_14:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh627, Lloh628
	.loh AdrpLdr	Lloh629, Lloh630
	.loh AdrpAdd	Lloh631, Lloh632
	.loh AdrpAdd	Lloh633, Lloh634
	.loh AdrpAdd	Lloh639, Lloh640
	.loh AdrpLdr	Lloh637, Lloh638
	.loh AdrpAdrp	Lloh635, Lloh637
	.loh AdrpLdr	Lloh635, Lloh636
Lfunc_end16:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table20:
Lexception16:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase16-Lttbaseref16
Lttbaseref16:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end16-Lcst_begin16
Lcst_begin16:
	.uleb128 Ltmp653-Lfunc_begin16          ; >> Call Site 1 <<
	.uleb128 Ltmp660-Ltmp653                ;   Call between Ltmp653 and Ltmp660
	.uleb128 Ltmp661-Lfunc_begin16          ;     jumps to Ltmp661
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp660-Lfunc_begin16          ; >> Call Site 2 <<
	.uleb128 Ltmp662-Ltmp660                ;   Call between Ltmp660 and Ltmp662
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp662-Lfunc_begin16          ; >> Call Site 3 <<
	.uleb128 Ltmp665-Ltmp662                ;   Call between Ltmp662 and Ltmp665
	.uleb128 Ltmp666-Lfunc_begin16          ;     jumps to Ltmp666
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp665-Lfunc_begin16          ; >> Call Site 4 <<
	.uleb128 Lfunc_end16-Ltmp665            ;   Call between Ltmp665 and Lfunc_end16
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
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2571:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2571
Lttbase16:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_stop_recording      ; -- Begin function touchguard_stop_recording
	.p2align	2
_touchguard_stop_recording:             ; @touchguard_stop_recording
Lfunc_begin17:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception17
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
Lloh641:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh642:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh643:
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB21_11
; %bb.1:
Ltmp667:
	mov	x23, x0
	bl	_tg_check_failures
Ltmp668:
; %bb.2:
Ltmp669:
	bl	_tg_drop_stale_window_if_needed
Ltmp670:
; %bb.3:
Ltmp671:
	mov	w0, #0                          ; =0x0
	bl	_tg_send_event_set_active
Ltmp672:
; %bb.4:
Ltmp674:
Lloh644:
	adrp	x0, _gLock@PAGE
Lloh645:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp675:
; %bb.5:
Lloh646:
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Lloh647:
	adrp	x8, _gState@PAGE+2376
Lloh648:
	add	x8, x8, _gState@PAGEOFF+2376
	ldrb	w25, [x8, #4]
	strb	wzr, [x8, #4]
	ldr	w9, [x8, #8]
	add	w9, w9, #1
	str	w9, [x8, #8]
	ldr	w8, [x8]
	cmp	w8, #2
	b.ne	LBB21_7
; %bb.6:
	adrp	x8, _gState@PAGE+2376
	str	wzr, [x8, _gState@PAGEOFF+2376]
LBB21_7:
	str	xzr, [sp, #216]                 ; 8-byte Folded Spill
	mov	x22, #0                         ; =0x0
Lloh649:
	adrp	x8, _gState@PAGE+2408
Lloh650:
	add	x8, x8, _gState@PAGEOFF+2408
	ldp	d0, d11, [x8]
	str	d0, [sp, #200]                  ; 8-byte Folded Spill
	adrp	x24, _gPointCount@PAGE
	ldp	d1, d0, [x8, #64]
	stp	d0, d1, [sp, #176]              ; 16-byte Folded Spill
	ldr	d1, [x8, #88]
	ldp	d2, d0, [x8, #112]
	stp	d2, d1, [sp, #160]              ; 16-byte Folded Spill
	str	d0, [sp, #152]                  ; 8-byte Folded Spill
	ldp	d12, d13, [x8, #128]
	ldp	d15, d14, [x8, #144]
	ldr	w19, [x24, _gPointCount@PAGEOFF]
	cmp	w19, #1
	b.lt	LBB21_13
; %bb.8:
Lloh651:
	adrp	x8, _gPoints@PAGE
Lloh652:
	ldr	x21, [x8, _gPoints@PAGEOFF]
	cbz	x21, LBB21_13
; %bb.9:
	lsl	x20, x19, #4
	mov	x0, x20
	bl	_malloc
	mov	x22, x0
	cbz	x0, LBB21_12
; %bb.10:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	_memcpy
                                        ; kill: def $w19 killed $w19 killed $x19 def $x19
	str	x19, [sp, #216]                 ; 8-byte Folded Spill
	b	LBB21_13
LBB21_11:
Lloh653:
	adrp	x23, l__unnamed_nsdictionary_@PAGE
Lloh654:
	add	x23, x23, l__unnamed_nsdictionary_@PAGEOFF
	b	LBB21_73
LBB21_12:
	str	xzr, [sp, #216]                 ; 8-byte Folded Spill
LBB21_13:
	str	wzr, [x24, _gPointCount@PAGEOFF]
Lloh655:
	adrp	x8, _gState@PAGE+2
Lloh656:
	add	x8, x8, _gState@PAGEOFF+2
	ldur	d8, [x8, #14]
	ldur	d10, [x8, #22]
	ldur	d9, [x8, #30]
	ldrb	w8, [x8]
	str	x8, [sp, #208]                  ; 8-byte Folded Spill
Ltmp677:
Lloh657:
	adrp	x0, _gLock@PAGE
Lloh658:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp678:
; %bb.14:
	add	x0, sp, #2704
	mov	w1, #640                        ; =0x280
	bl	_bzero
	mov	w21, #0                         ; =0x0
	cbz	w23, LBB21_22
; %bb.15:
	cbz	x22, LBB21_22
; %bb.16:
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
	cbz	w8, LBB21_22
; %bb.17:
	fcvtzs	w2, d10
Ltmp680:
	add	x4, sp, #2704
	mov	x0, x22
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
                                        ; kill: def $w1 killed $w1 killed $x1
	mov.16b	v0, v8
	mov	w3, #16                         ; =0x10
	mov	w5, #16                         ; =0x10
	bl	_tg_cluster_points
Ltmp681:
; %bb.18:
	mov	x21, x0
	cmp	w0, #1
	b.lt	LBB21_23
; %bb.19:
	mov	w19, w21
	add	x8, sp, #2704
	add	x24, x8, #32
	mov	x8, #4639833516098453504        ; =0x4064000000000000
	fmov	d10, x8
LBB21_20:                               ; =>This Inner Loop Header: Depth=1
	ldur	d0, [x24, #-8]
Ltmp683:
	fmov	d2, #6.00000000
	mov.16b	v1, v9
	mov.16b	v3, v10
	bl	_tg_candidate_radius
Ltmp684:
; %bb.21:                               ;   in Loop: Header=BB21_20 Depth=1
	str	d0, [x24], #40
	subs	x19, x19, #1
	b.ne	LBB21_20
LBB21_22:
	cbz	x22, LBB21_24
LBB21_23:
	mov	x0, x22
	bl	_free
LBB21_24:
	fcvtzs	w22, d11
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
	cmp	w8, #0
	csinc	w8, w25, wzr, eq
	cbz	w23, LBB21_40
; %bb.25:
	cbz	w8, LBB21_40
; %bb.26:
Lloh659:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.73@PAGE
Lloh660:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.73@PAGEOFF]
Lloh661:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.75@PAGE
Lloh662:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.75@PAGEOFF]
Ltmp692:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp693:
; %bb.27:
	mov	x23, x0
Lloh663:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh664:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
Ltmp694:
	bl	_objc_msgSend
Ltmp695:
; %bb.28:
Ltmp696:
	mov.16b	v10, v0
	mov	x0, x23
	bl	_objc_release
Ltmp697:
; %bb.29:
Ltmp698:
Lloh665:
	adrp	x0, _gLock@PAGE
Lloh666:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp699:
; %bb.30:
	mov	w8, #40                         ; =0x28
	smull	x2, w21, w8
Lloh667:
	adrp	x27, _gState@PAGE+1584
Lloh668:
	add	x27, x27, _gState@PAGEOFF+1584
	add	x1, sp, #2704
	mov	x0, x27
	mov	w3, #1016                       ; =0x3f8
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
	cbz	w8, LBB21_34
; %bb.31:
	cmp	w21, #1
	b.lt	LBB21_34
; %bb.32:
Ltmp700:
Lloh669:
	adrp	x2, _gState@PAGE+2224
Lloh670:
	add	x2, x2, _gState@PAGEOFF+2224
	add	x0, sp, #2704
	add	x3, x2, #64
	mov	x1, x21
	mov.16b	v0, v9
	mov.16b	v1, v8
	bl	_tg_merge_candidates_locked
Ltmp701:
; %bb.33:
	mov	x20, x0
	adrp	x8, _gState@PAGE+2372
	str	w0, [x8, _gState@PAGEOFF+2372]
LBB21_34:
	adrp	x19, _gState@PAGE+1576
	ldr	w8, [x19, _gState@PAGEOFF+1576]
	str	w8, [sp, #196]                  ; 4-byte Folded Spill
Ltmp702:
Lloh671:
	adrp	x0, _gLock@PAGE
Lloh672:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp703:
; %bb.35:
Ltmp705:
Lloh673:
	adrp	x0, _gLock@PAGE
Lloh674:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp706:
; %bb.36:
	ldr	w8, [x19, _gState@PAGEOFF+1576]
	cmp	w8, #64
	mov	w9, #64                         ; =0x40
	csel	w19, w8, w9, lt
	cmp	w8, #0
	b.le	LBB21_38
; %bb.37:
	add	w8, w19, w19, lsl #1
	lsl	w2, w8, #3
Lloh675:
	adrp	x1, _gState@PAGE+40
Lloh676:
	add	x1, x1, _gState@PAGEOFF+40
	add	x0, sp, #1168
	mov	w3, #1536                       ; =0x600
	bl	___memcpy_chk
LBB21_38:
Lloh677:
	adrp	x8, _gState@PAGE+2352
Lloh678:
	ldr	w26, [x8, _gState@PAGEOFF+2352]
	cmp	w26, #1
	b.lt	LBB21_45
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
	b	LBB21_46
LBB21_40:
	cbz	w25, LBB21_42
; %bb.41:
Ltmp686:
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
                                        ; kill: def $w8 killed $w8 killed $x8 def $x8
	stp	x8, x22, [sp]
Lloh679:
	adrp	x0, l__unnamed_cfstring_.94@PAGE
Lloh680:
	add	x0, x0, l__unnamed_cfstring_.94@PAGEOFF
	bl	_rl_log
Ltmp687:
LBB21_42:
Ltmp688:
Lloh681:
	adrp	x0, _gLock@PAGE
Lloh682:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp689:
; %bb.43:
Lloh683:
	adrp	x8, _gState@PAGE+1576
Lloh684:
	add	x8, x8, _gState@PAGEOFF+1576
	ldr	w9, [x8]
	str	w9, [sp, #196]                  ; 4-byte Folded Spill
	ldr	w8, [x8, #776]
	cmp	w23, #0
	csel	w21, w8, w21, ne
Ltmp690:
Lloh685:
	adrp	x0, _gLock@PAGE
Lloh686:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp691:
; %bb.44:
	mov	w23, #0                         ; =0x0
	b	LBB21_57
LBB21_45:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #496]
	stp	q0, q0, [sp, #464]
	stp	q0, q0, [sp, #400]
	stp	q0, q0, [sp, #432]
LBB21_46:
Lloh687:
	adrp	x8, _gState@PAGE+2360
Lloh688:
	add	x8, x8, _gState@PAGEOFF+2360
	ldr	d8, [x8]
	ldp	w28, w23, [x8, #8]
Ltmp707:
Lloh689:
	adrp	x0, _gLock@PAGE
Lloh690:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp708:
; %bb.47:
Ltmp709:
	add	x0, sp, #1168
	mov	x1, x19
	bl	_tg_circles_json
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp710:
; %bb.48:
Ltmp711:
	mov	x24, x0
Lloh691:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh692:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh693:
	adrp	x1, l__unnamed_cfstring_.80@PAGE
Lloh694:
	add	x1, x1, l__unnamed_cfstring_.80@PAGEOFF
	mov	x2, x24
	bl	_prefs_set
Ltmp712:
; %bb.49:
Ltmp713:
	mov	x0, x24
	bl	_objc_release
Ltmp714:
; %bb.50:
Ltmp715:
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
Ltmp716:
; %bb.51:
Ltmp717:
	mov	x24, x0
Lloh695:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh696:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh697:
	adrp	x1, l__unnamed_cfstring_.83@PAGE
Lloh698:
	add	x1, x1, l__unnamed_cfstring_.83@PAGEOFF
	mov	x2, x24
	bl	_prefs_set
Ltmp718:
; %bb.52:
Ltmp719:
	mov	x0, x24
	bl	_objc_release
Ltmp720:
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
Lloh699:
	adrp	x23, l_.str.87@PAGE
Lloh700:
	add	x23, x23, l_.str.87@PAGEOFF
Lloh701:
	adrp	x25, l_.str.88@PAGE
Lloh702:
	add	x25, x25, l_.str.88@PAGEOFF
Lloh703:
	adrp	x28, l__unnamed_cfstring_.86@PAGE
Lloh704:
	add	x28, x28, l__unnamed_cfstring_.86@PAGEOFF
LBB21_54:                               ; =>This Inner Loop Header: Depth=1
	cmp	x24, x9
	b.eq	LBB21_56
; %bb.55:                               ;   in Loop: Header=BB21_54 Depth=1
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
Ltmp721:
	stp	x10, x9, [sp, #48]
	stp	d1, d2, [sp, #32]
	str	q0, [sp, #16]
	stp	x27, x8, [sp]
	mov	x0, x28
	bl	_rl_log
Ltmp722:
	mov	x8, x20
	mov	x9, x27
	b	LBB21_54
LBB21_56:
	fcvtzs	w8, d15
Ltmp724:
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
Lloh705:
	adrp	x0, l__unnamed_cfstring_.91@PAGE
Lloh706:
	add	x0, x0, l__unnamed_cfstring_.91@PAGEOFF
	ldr	x22, [sp, #136]                 ; 8-byte Folded Reload
	stp	x22, x8, [sp, #8]
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
	str	x8, [sp]
	bl	_rl_log
Ltmp725:
	ldr	w25, [sp, #148]                 ; 4-byte Folded Reload
	ldp	w21, w23, [sp, #128]            ; 8-byte Folded Reload
LBB21_57:
Ltmp727:
	mov	w0, #0                          ; =0x0
	bl	_tg_apply_state
Ltmp728:
; %bb.58:
Lloh707:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh708:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
Lloh709:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh710:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh711:
	adrp	x10, l__unnamed_cfstring_.97@PAGE
Lloh712:
	add	x10, x10, l__unnamed_cfstring_.97@PAGEOFF
	stp	x8, x10, [sp, #256]
Lloh713:
	adrp	x8, ___kCFBooleanFalse@GOTPAGE
Lloh714:
	ldr	x8, [x8, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh715:
	adrp	x10, l__unnamed_cfstring_.100@PAGE
Lloh716:
	add	x10, x10, l__unnamed_cfstring_.100@PAGEOFF
	stp	x9, x8, [sp, #328]
	str	x10, [sp, #272]
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh717:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh718:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
Ltmp729:
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp730:
; %bb.59:
	mov	x19, x0
	str	x0, [sp, #344]
Lloh719:
	adrp	x8, l__unnamed_cfstring_.106@PAGE
Lloh720:
	add	x8, x8, l__unnamed_cfstring_.106@PAGEOFF
	str	x8, [sp, #280]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh721:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh722:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
Ltmp731:
	mov	x1, x26
	ldr	x2, [sp, #216]                  ; 8-byte Folded Reload
                                        ; kill: def $w2 killed $w2 killed $x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp732:
; %bb.60:
	mov	x20, x0
	str	x0, [sp, #352]
Lloh723:
	adrp	x8, l__unnamed_cfstring_.111@PAGE
Lloh724:
	add	x8, x8, l__unnamed_cfstring_.111@PAGEOFF
	str	x8, [sp, #288]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp733:
	mov	x1, x26
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp734:
; %bb.61:
	mov	x22, x0
	str	x0, [sp, #360]
Lloh725:
	adrp	x8, l__unnamed_cfstring_.114@PAGE
Lloh726:
	add	x8, x8, l__unnamed_cfstring_.114@PAGEOFF
	str	x8, [sp, #296]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp735:
	mov	x1, x26
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp736:
; %bb.62:
	mov	x21, x0
	str	x0, [sp, #368]
Lloh727:
	adrp	x8, l__unnamed_cfstring_.117@PAGE
Lloh728:
	add	x8, x8, l__unnamed_cfstring_.117@PAGEOFF
	str	x8, [sp, #304]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp737:
	mov	x1, x26
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp738:
; %bb.63:
	mov	x25, x0
	str	x0, [sp, #376]
Lloh729:
	adrp	x8, l__unnamed_cfstring_.120@PAGE
Lloh730:
	add	x8, x8, l__unnamed_cfstring_.120@PAGEOFF
	str	x8, [sp, #312]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp739:
	mov	x1, x26
	ldr	w2, [sp, #196]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp740:
; %bb.64:
	mov	x24, x0
	str	x0, [sp, #384]
Lloh731:
	adrp	x8, l__unnamed_cfstring_.123@PAGE
Lloh732:
	add	x8, x8, l__unnamed_cfstring_.123@PAGEOFF
	str	x8, [sp, #320]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #200]                  ; 8-byte Folded Reload
	fcvtzs	x2, d0
Lloh733:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.125@PAGE
Lloh734:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.125@PAGEOFF]
Ltmp741:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp742:
; %bb.65:
	mov	x26, x0
	str	x0, [sp, #392]
Lloh735:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh736:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh737:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh738:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp743:
	add	x2, sp, #328
	add	x3, sp, #256
	mov	w4, #9                          ; =0x9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp744:
; %bb.66:
Ltmp761:
	mov	x23, x0
	mov	x0, x26
	bl	_objc_release
Ltmp762:
; %bb.67:
Ltmp763:
	mov	x0, x24
	bl	_objc_release
Ltmp764:
; %bb.68:
Ltmp765:
	mov	x0, x25
	bl	_objc_release
Ltmp766:
; %bb.69:
Ltmp767:
	mov	x0, x21
	bl	_objc_release
Ltmp768:
; %bb.70:
Ltmp769:
	mov	x0, x22
	bl	_objc_release
Ltmp770:
; %bb.71:
Ltmp771:
	mov	x0, x20
	bl	_objc_release
Ltmp772:
; %bb.72:
Ltmp773:
	mov	x0, x19
	bl	_objc_release
Ltmp774:
LBB21_73:
	ldur	x8, [x29, #-160]
Lloh739:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh740:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh741:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB21_75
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
	tbz	x16, #62, Ltmp2572
	brk	#0xc471
Ltmp2572:
	b	_objc_autoreleaseReturnValue
LBB21_75:
	bl	___stack_chk_fail
LBB21_76:
Ltmp682:
	b	LBB21_86
LBB21_77:
Ltmp679:
	b	LBB21_86
LBB21_78:
Ltmp676:
	b	LBB21_86
LBB21_79:
Ltmp704:
	b	LBB21_84
LBB21_80:
Ltmp673:
	mov	x19, x0
	cbnz	w1, LBB21_87
	b	LBB21_98
LBB21_81:
Ltmp726:
	b	LBB21_84
LBB21_82:
Ltmp685:
	b	LBB21_86
LBB21_83:
Ltmp745:
LBB21_84:
	mov	x19, x0
	b	LBB21_87
LBB21_85:
Ltmp723:
LBB21_86:
	mov	x19, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
LBB21_87:
	cmp	w1, #1
	b.ne	LBB21_98
; %bb.88:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh742:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh743:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp746:
	str	x19, [sp]
Lloh744:
	adrp	x2, l__unnamed_cfstring_.131@PAGE
Lloh745:
	add	x2, x2, l__unnamed_cfstring_.131@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp747:
; %bb.89:
Ltmp748:
	mov	x21, x0
	bl	_tg_enter_failsafe
Ltmp749:
; %bb.90:
Ltmp750:
	mov	x0, x21
	bl	_objc_release
Ltmp751:
; %bb.91:
Lloh746:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh747:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
Lloh748:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh749:
	ldr	x10, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh750:
	adrp	x9, l__unnamed_cfstring_.71@PAGE
Lloh751:
	add	x9, x9, l__unnamed_cfstring_.71@PAGEOFF
	str	x8, [sp, #224]
	stp	x9, x10, [sp, #232]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp752:
	str	x19, [sp]
Lloh752:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh753:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp753:
; %bb.92:
	mov	x20, x0
	str	x0, [sp, #248]
Lloh754:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh755:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh756:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh757:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp754:
	add	x2, sp, #240
	add	x3, sp, #224
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp755:
; %bb.93:
Ltmp757:
	mov	x23, x0
	mov	x0, x20
	bl	_objc_release
Ltmp758:
; %bb.94:
Ltmp759:
	mov	x0, x19
	bl	_objc_release
Ltmp760:
; %bb.95:
	bl	_objc_end_catch
	b	LBB21_73
LBB21_96:
Ltmp756:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB21_98
LBB21_97:
Ltmp775:
	mov	x19, x0
LBB21_98:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh641, Lloh642, Lloh643
	.loh AdrpAdd	Lloh644, Lloh645
	.loh AdrpAdd	Lloh647, Lloh648
	.loh AdrpAdrp	Lloh646, Lloh647
	.loh AdrpAdd	Lloh649, Lloh650
	.loh AdrpLdr	Lloh651, Lloh652
	.loh AdrpAdd	Lloh653, Lloh654
	.loh AdrpAdd	Lloh657, Lloh658
	.loh AdrpAdd	Lloh655, Lloh656
	.loh AdrpLdr	Lloh661, Lloh662
	.loh AdrpAdrp	Lloh659, Lloh661
	.loh AdrpLdr	Lloh659, Lloh660
	.loh AdrpLdr	Lloh663, Lloh664
	.loh AdrpAdd	Lloh665, Lloh666
	.loh AdrpAdd	Lloh667, Lloh668
	.loh AdrpAdd	Lloh669, Lloh670
	.loh AdrpAdd	Lloh671, Lloh672
	.loh AdrpAdd	Lloh673, Lloh674
	.loh AdrpAdd	Lloh675, Lloh676
	.loh AdrpLdr	Lloh677, Lloh678
	.loh AdrpAdd	Lloh679, Lloh680
	.loh AdrpAdd	Lloh681, Lloh682
	.loh AdrpAdd	Lloh685, Lloh686
	.loh AdrpAdd	Lloh683, Lloh684
	.loh AdrpAdd	Lloh689, Lloh690
	.loh AdrpAdd	Lloh687, Lloh688
	.loh AdrpAdd	Lloh693, Lloh694
	.loh AdrpAdd	Lloh691, Lloh692
	.loh AdrpAdd	Lloh697, Lloh698
	.loh AdrpAdd	Lloh695, Lloh696
	.loh AdrpAdd	Lloh703, Lloh704
	.loh AdrpAdd	Lloh701, Lloh702
	.loh AdrpAdd	Lloh699, Lloh700
	.loh AdrpAdd	Lloh705, Lloh706
	.loh AdrpLdr	Lloh717, Lloh718
	.loh AdrpAdd	Lloh715, Lloh716
	.loh AdrpLdrGot	Lloh713, Lloh714
	.loh AdrpAdd	Lloh711, Lloh712
	.loh AdrpLdrGot	Lloh709, Lloh710
	.loh AdrpAdd	Lloh707, Lloh708
	.loh AdrpLdr	Lloh721, Lloh722
	.loh AdrpAdd	Lloh719, Lloh720
	.loh AdrpAdd	Lloh723, Lloh724
	.loh AdrpAdd	Lloh725, Lloh726
	.loh AdrpAdd	Lloh727, Lloh728
	.loh AdrpAdd	Lloh729, Lloh730
	.loh AdrpLdr	Lloh733, Lloh734
	.loh AdrpAdd	Lloh731, Lloh732
	.loh AdrpLdr	Lloh737, Lloh738
	.loh AdrpAdrp	Lloh735, Lloh737
	.loh AdrpLdr	Lloh735, Lloh736
	.loh AdrpLdrGotLdr	Lloh739, Lloh740, Lloh741
	.loh AdrpAdd	Lloh744, Lloh745
	.loh AdrpLdr	Lloh742, Lloh743
	.loh AdrpAdd	Lloh752, Lloh753
	.loh AdrpAdd	Lloh750, Lloh751
	.loh AdrpAdrp	Lloh748, Lloh750
	.loh AdrpLdrGot	Lloh748, Lloh749
	.loh AdrpAdd	Lloh746, Lloh747
	.loh AdrpLdr	Lloh756, Lloh757
	.loh AdrpAdrp	Lloh754, Lloh756
	.loh AdrpLdr	Lloh754, Lloh755
Lfunc_end17:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table21:
Lexception17:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase17-Lttbaseref17
Lttbaseref17:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end17-Lcst_begin17
Lcst_begin17:
	.uleb128 Ltmp667-Lfunc_begin17          ; >> Call Site 1 <<
	.uleb128 Ltmp672-Ltmp667                ;   Call between Ltmp667 and Ltmp672
	.uleb128 Ltmp673-Lfunc_begin17          ;     jumps to Ltmp673
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp674-Lfunc_begin17          ; >> Call Site 2 <<
	.uleb128 Ltmp675-Ltmp674                ;   Call between Ltmp674 and Ltmp675
	.uleb128 Ltmp676-Lfunc_begin17          ;     jumps to Ltmp676
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp675-Lfunc_begin17          ; >> Call Site 3 <<
	.uleb128 Ltmp677-Ltmp675                ;   Call between Ltmp675 and Ltmp677
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp677-Lfunc_begin17          ; >> Call Site 4 <<
	.uleb128 Ltmp678-Ltmp677                ;   Call between Ltmp677 and Ltmp678
	.uleb128 Ltmp679-Lfunc_begin17          ;     jumps to Ltmp679
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp678-Lfunc_begin17          ; >> Call Site 5 <<
	.uleb128 Ltmp680-Ltmp678                ;   Call between Ltmp678 and Ltmp680
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp680-Lfunc_begin17          ; >> Call Site 6 <<
	.uleb128 Ltmp681-Ltmp680                ;   Call between Ltmp680 and Ltmp681
	.uleb128 Ltmp682-Lfunc_begin17          ;     jumps to Ltmp682
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp683-Lfunc_begin17          ; >> Call Site 7 <<
	.uleb128 Ltmp684-Ltmp683                ;   Call between Ltmp683 and Ltmp684
	.uleb128 Ltmp685-Lfunc_begin17          ;     jumps to Ltmp685
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp692-Lfunc_begin17          ; >> Call Site 8 <<
	.uleb128 Ltmp695-Ltmp692                ;   Call between Ltmp692 and Ltmp695
	.uleb128 Ltmp704-Lfunc_begin17          ;     jumps to Ltmp704
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp696-Lfunc_begin17          ; >> Call Site 9 <<
	.uleb128 Ltmp697-Ltmp696                ;   Call between Ltmp696 and Ltmp697
	.uleb128 Ltmp775-Lfunc_begin17          ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp698-Lfunc_begin17          ; >> Call Site 10 <<
	.uleb128 Ltmp703-Ltmp698                ;   Call between Ltmp698 and Ltmp703
	.uleb128 Ltmp704-Lfunc_begin17          ;     jumps to Ltmp704
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp705-Lfunc_begin17          ; >> Call Site 11 <<
	.uleb128 Ltmp706-Ltmp705                ;   Call between Ltmp705 and Ltmp706
	.uleb128 Ltmp726-Lfunc_begin17          ;     jumps to Ltmp726
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp686-Lfunc_begin17          ; >> Call Site 12 <<
	.uleb128 Ltmp691-Ltmp686                ;   Call between Ltmp686 and Ltmp691
	.uleb128 Ltmp745-Lfunc_begin17          ;     jumps to Ltmp745
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp707-Lfunc_begin17          ; >> Call Site 13 <<
	.uleb128 Ltmp712-Ltmp707                ;   Call between Ltmp707 and Ltmp712
	.uleb128 Ltmp726-Lfunc_begin17          ;     jumps to Ltmp726
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp713-Lfunc_begin17          ; >> Call Site 14 <<
	.uleb128 Ltmp714-Ltmp713                ;   Call between Ltmp713 and Ltmp714
	.uleb128 Ltmp775-Lfunc_begin17          ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp715-Lfunc_begin17          ; >> Call Site 15 <<
	.uleb128 Ltmp718-Ltmp715                ;   Call between Ltmp715 and Ltmp718
	.uleb128 Ltmp726-Lfunc_begin17          ;     jumps to Ltmp726
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp719-Lfunc_begin17          ; >> Call Site 16 <<
	.uleb128 Ltmp720-Ltmp719                ;   Call between Ltmp719 and Ltmp720
	.uleb128 Ltmp775-Lfunc_begin17          ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp721-Lfunc_begin17          ; >> Call Site 17 <<
	.uleb128 Ltmp722-Ltmp721                ;   Call between Ltmp721 and Ltmp722
	.uleb128 Ltmp723-Lfunc_begin17          ;     jumps to Ltmp723
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp724-Lfunc_begin17          ; >> Call Site 18 <<
	.uleb128 Ltmp725-Ltmp724                ;   Call between Ltmp724 and Ltmp725
	.uleb128 Ltmp726-Lfunc_begin17          ;     jumps to Ltmp726
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp727-Lfunc_begin17          ; >> Call Site 19 <<
	.uleb128 Ltmp744-Ltmp727                ;   Call between Ltmp727 and Ltmp744
	.uleb128 Ltmp745-Lfunc_begin17          ;     jumps to Ltmp745
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp761-Lfunc_begin17          ; >> Call Site 20 <<
	.uleb128 Ltmp774-Ltmp761                ;   Call between Ltmp761 and Ltmp774
	.uleb128 Ltmp775-Lfunc_begin17          ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp774-Lfunc_begin17          ; >> Call Site 21 <<
	.uleb128 Ltmp746-Ltmp774                ;   Call between Ltmp774 and Ltmp746
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp746-Lfunc_begin17          ; >> Call Site 22 <<
	.uleb128 Ltmp749-Ltmp746                ;   Call between Ltmp746 and Ltmp749
	.uleb128 Ltmp756-Lfunc_begin17          ;     jumps to Ltmp756
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp750-Lfunc_begin17          ; >> Call Site 23 <<
	.uleb128 Ltmp751-Ltmp750                ;   Call between Ltmp750 and Ltmp751
	.uleb128 Ltmp775-Lfunc_begin17          ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp752-Lfunc_begin17          ; >> Call Site 24 <<
	.uleb128 Ltmp755-Ltmp752                ;   Call between Ltmp752 and Ltmp755
	.uleb128 Ltmp756-Lfunc_begin17          ;     jumps to Ltmp756
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp757-Lfunc_begin17          ; >> Call Site 25 <<
	.uleb128 Ltmp760-Ltmp757                ;   Call between Ltmp757 and Ltmp760
	.uleb128 Ltmp775-Lfunc_begin17          ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp760-Lfunc_begin17          ; >> Call Site 26 <<
	.uleb128 Lfunc_end17-Ltmp760            ;   Call between Ltmp760 and Lfunc_end17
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
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2573:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2573
Lttbase17:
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
Lloh758:
	adrp	x8, __MergedGlobals@PAGE
Lloh759:
	add	x8, x8, __MergedGlobals@PAGEOFF
	add	x9, x8, #4
	swpal	wzr, w9, [x9]
	ldar	w20, [x8]
	cmp	w9, #0
	ccmp	w20, #1, #0, eq
	b.lt	LBB22_2
; %bb.1:
Lloh760:
	adrp	x19, _gLock@PAGE
Lloh761:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
	adrp	x8, _gState@PAGE+2595
	ldrb	w21, [x8, _gState@PAGEOFF+2595]
	mov	x0, x19
	bl	_pthread_mutex_unlock
	tbz	w21, #0, LBB22_3
LBB22_2:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
LBB22_3:
Lloh762:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh763:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh764:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh765:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
	str	x20, [sp]
Lloh766:
	adrp	x2, l__unnamed_cfstring_.861@PAGE
Lloh767:
	add	x2, x2, l__unnamed_cfstring_.861@PAGEOFF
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
	tbz	x16, #62, Ltmp2574
	brk	#0xc471
Ltmp2574:
	b	_objc_release
	.loh AdrpAdd	Lloh758, Lloh759
	.loh AdrpAdd	Lloh760, Lloh761
	.loh AdrpAdd	Lloh766, Lloh767
	.loh AdrpLdr	Lloh764, Lloh765
	.loh AdrpAdrp	Lloh762, Lloh764
	.loh AdrpLdr	Lloh762, Lloh763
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
Lloh768:
	adrp	x25, _gState@PAGE+2424
Lloh769:
	add	x25, x25, _gState@PAGEOFF+2424
	fmov	d11, #1.00000000
	adrp	x26, _gState@PAGE+1576
LBB23_1:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB23_6 Depth 2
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
	b.gt	LBB23_3
; %bb.2:                                ;   in Loop: Header=BB23_1 Depth=1
	mov	x0, sp
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	b	LBB23_4
LBB23_3:                                ;   in Loop: Header=BB23_1 Depth=1
	mov	x0, sp
LBB23_4:                                ;   in Loop: Header=BB23_1 Depth=1
	bl	_tg_validate_circle
	ldr	w8, [x26, _gState@PAGEOFF+1576]
	cmp	w8, #1
	b.lt	LBB23_8
; %bb.5:                                ;   in Loop: Header=BB23_1 Depth=1
	mov	x28, #0                         ; =0x0
Lloh770:
	adrp	x27, _gState@PAGE+48
Lloh771:
	add	x27, x27, _gState@PAGEOFF+48
LBB23_6:                                ;   Parent Loop BB23_1 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldp	d0, d1, [sp]
	ldp	d2, d3, [x27, #-8]
	bl	_tg_dist2
	fcmp	d0, d10
	cset	w8, ls
	b.ls	LBB23_19
; %bb.7:                                ;   in Loop: Header=BB23_6 Depth=2
	add	x27, x27, #24
	add	x28, x28, #1
	ldrsw	x9, [x26, _gState@PAGEOFF+1576]
	cmp	x28, x9
	b.lt	LBB23_6
	b	LBB23_9
LBB23_8:                                ;   in Loop: Header=BB23_1 Depth=1
	mov	w8, #0                          ; =0x0
LBB23_9:                                ;   in Loop: Header=BB23_1 Depth=1
	mov	w9, #0                          ; =0x0
	cbz	x20, LBB23_11
LBB23_10:                               ;   in Loop: Header=BB23_1 Depth=1
	str	wzr, [x20, x23, lsl #2]
LBB23_11:                               ;   in Loop: Header=BB23_1 Depth=1
	cbz	x19, LBB23_13
; %bb.12:                               ;   in Loop: Header=BB23_1 Depth=1
	str	w9, [x19, x23, lsl #2]
LBB23_13:                               ;   in Loop: Header=BB23_1 Depth=1
	tbnz	w8, #0, LBB23_18
; %bb.14:                               ;   in Loop: Header=BB23_1 Depth=1
	ldrsw	x8, [x26, _gState@PAGEOFF+1576]
	cmp	w8, #63
	b.gt	LBB23_18
; %bb.15:                               ;   in Loop: Header=BB23_1 Depth=1
	add	w9, w8, #1
Lloh772:
	adrp	x10, _gState@PAGE+40
Lloh773:
	add	x10, x10, _gState@PAGEOFF+40
	str	w9, [x10, #1536]
	add	x8, x8, x8, lsl #1
	add	x8, x10, x8, lsl #3
	ldr	q0, [sp]
	str	q0, [x8]
	ldr	x9, [sp, #16]
	str	x9, [x8, #16]
	cbz	x20, LBB23_17
; %bb.16:                               ;   in Loop: Header=BB23_1 Depth=1
	mov	w8, #1                          ; =0x1
	str	w8, [x20, x23, lsl #2]
LBB23_17:                               ;   in Loop: Header=BB23_1 Depth=1
	add	w22, w22, #1
LBB23_18:                               ;   in Loop: Header=BB23_1 Depth=1
	add	x23, x23, #1
	cmp	x23, x24
	b.ne	LBB23_1
	b	LBB23_20
LBB23_19:                               ;   in Loop: Header=BB23_1 Depth=1
	mov	w9, #1                          ; =0x1
	cbnz	x20, LBB23_10
	b	LBB23_11
LBB23_20:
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
	.loh AdrpAdd	Lloh768, Lloh769
	.loh AdrpAdd	Lloh770, Lloh771
	.loh AdrpAdd	Lloh772, Lloh773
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
Lloh774:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh775:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh776:
	ldr	x8, [x8]
	str	x8, [sp, #56]
Lloh777:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh778:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Lloh779:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.337@PAGE
Lloh780:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.337@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp]                        ; 8-byte Folded Spill
	cmp	w20, #1
	b.lt	LBB24_3
; %bb.1:
	cmp	w20, #64
	mov	w8, #64                         ; =0x40
	csel	w27, w20, w8, lo
Lloh781:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.254@PAGE
Lloh782:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.254@PAGEOFF]
Lloh783:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh784:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Lloh785:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.351@PAGE
Lloh786:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	add	x28, x23, #16
	fmov	d10, #10.00000000
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
LBB24_2:                                ; =>This Inner Loop Header: Depth=1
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
Lloh787:
	adrp	x8, l__unnamed_cfstring_.343@PAGE
Lloh788:
	add	x8, x8, l__unnamed_cfstring_.343@PAGEOFF
	str	x8, [sp, #8]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	fdiv	d9, d1, d10
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #32]
Lloh789:
	adrp	x8, l__unnamed_cfstring_.346@PAGE
Lloh790:
	add	x8, x8, l__unnamed_cfstring_.346@PAGEOFF
	str	x8, [sp, #16]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	mov	x1, x20
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #40]
Lloh791:
	adrp	x8, l__unnamed_cfstring_.349@PAGE
Lloh792:
	add	x8, x8, l__unnamed_cfstring_.349@PAGEOFF
	str	x8, [sp, #24]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	mov	x1, x20
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #48]
Lloh793:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh794:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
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
	b.ne	LBB24_2
LBB24_3:
Lloh795:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.630@PAGE
Lloh796:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.630@PAGEOFF]
Lloh797:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.863@PAGE
Lloh798:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.863@PAGEOFF]
	ldr	x19, [sp]                       ; 8-byte Folded Reload
	mov	x2, x19
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh799:
	adrp	x20, l__unnamed_cfstring_.624@PAGE
Lloh800:
	add	x20, x20, l__unnamed_cfstring_.624@PAGEOFF
	cbz	x0, LBB24_5
; %bb.4:
Lloh801:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh802:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_alloc
Lloh803:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.865@PAGE
Lloh804:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.865@PAGEOFF]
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
LBB24_5:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldr	x8, [sp, #56]
Lloh805:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh806:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh807:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB24_7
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
	tbz	x16, #62, Ltmp2575
	brk	#0xc471
Ltmp2575:
	b	_objc_autoreleaseReturnValue
LBB24_7:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh779, Lloh780
	.loh AdrpAdrp	Lloh777, Lloh779
	.loh AdrpLdr	Lloh777, Lloh778
	.loh AdrpLdrGotLdr	Lloh774, Lloh775, Lloh776
	.loh AdrpLdr	Lloh785, Lloh786
	.loh AdrpAdrp	Lloh783, Lloh785
	.loh AdrpLdr	Lloh783, Lloh784
	.loh AdrpAdrp	Lloh781, Lloh783
	.loh AdrpLdr	Lloh781, Lloh782
	.loh AdrpLdr	Lloh793, Lloh794
	.loh AdrpAdd	Lloh791, Lloh792
	.loh AdrpAdd	Lloh789, Lloh790
	.loh AdrpAdd	Lloh787, Lloh788
	.loh AdrpAdd	Lloh799, Lloh800
	.loh AdrpLdr	Lloh797, Lloh798
	.loh AdrpAdrp	Lloh795, Lloh797
	.loh AdrpLdr	Lloh795, Lloh796
	.loh AdrpLdr	Lloh803, Lloh804
	.loh AdrpLdr	Lloh801, Lloh802
	.loh AdrpLdrGotLdr	Lloh805, Lloh806, Lloh807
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
Lloh808:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh809:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh810:
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
Lloh811:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh812:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Lloh813:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.337@PAGE
Lloh814:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.337@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Lloh815:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.254@PAGE
Lloh816:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.254@PAGEOFF]
Lloh817:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh818:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
Lloh819:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh820:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
	adrp	x28, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh821:
	adrp	x27, l__unnamed_cfstring_.117@PAGE
Lloh822:
	add	x27, x27, l__unnamed_cfstring_.117@PAGEOFF
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
	cmp	w20, #1
	b.lt	LBB25_3
; %bb.1:
	cmp	w20, #16
	mov	w8, #16                         ; =0x10
	csel	w9, w20, w8, lo
Lloh823:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.351@PAGE
Lloh824:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	stp	x8, x21, [sp, #8]               ; 16-byte Folded Spill
	add	x20, x19, #16
	fmov	d12, #10.00000000
LBB25_2:                                ; =>This Inner Loop Header: Depth=1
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
Lloh825:
	adrp	x8, l__unnamed_cfstring_.343@PAGE
Lloh826:
	add	x8, x8, l__unnamed_cfstring_.343@PAGEOFF
	str	x8, [sp, #144]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	fdiv	d11, d1, d12
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]                   ; 8-byte Folded Spill
	str	x0, [sp, #200]
Lloh827:
	adrp	x8, l__unnamed_cfstring_.346@PAGE
Lloh828:
	add	x8, x8, l__unnamed_cfstring_.346@PAGEOFF
	str	x8, [sp, #152]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	mov	x1, x21
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
	str	x0, [sp, #208]
Lloh829:
	adrp	x8, l__unnamed_cfstring_.349@PAGE
Lloh830:
	add	x8, x8, l__unnamed_cfstring_.349@PAGEOFF
	str	x8, [sp, #160]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	mov	x1, x21
	mov.16b	v0, v10
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	str	x0, [sp, #216]
Lloh831:
	adrp	x8, l__unnamed_cfstring_.357@PAGE
Lloh832:
	add	x8, x8, l__unnamed_cfstring_.357@PAGEOFF
	str	x8, [sp, #168]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	w2, [x20], #40
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	str	x0, [sp, #224]
Lloh833:
	adrp	x8, l__unnamed_cfstring_.360@PAGE
Lloh834:
	add	x8, x8, l__unnamed_cfstring_.360@PAGEOFF
	str	x8, [sp, #176]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	mov	x1, x21
	mov.16b	v0, v11
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
	str	x0, [sp, #232]
	str	x27, [sp, #184]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	w8, [x25], #4
	cmp	w8, #0
	cset	w2, ne
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #240]
Lloh835:
	adrp	x8, l__unnamed_cfstring_.363@PAGE
Lloh836:
	add	x8, x8, l__unnamed_cfstring_.363@PAGEOFF
	str	x8, [sp, #192]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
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
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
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
Lloh837:
	adrp	x27, l__unnamed_cfstring_.117@PAGE
Lloh838:
	add	x27, x27, l__unnamed_cfstring_.117@PAGEOFF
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
	b.ne	LBB25_2
LBB25_3:
Lloh839:
	adrp	x8, l__unnamed_cfstring_.299@PAGE
Lloh840:
	add	x8, x8, l__unnamed_cfstring_.299@PAGEOFF
	str	x8, [sp, #80]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	mov	x1, x21
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #112]
Lloh841:
	adrp	x8, l__unnamed_cfstring_.106@PAGE
Lloh842:
	add	x8, x8, l__unnamed_cfstring_.106@PAGEOFF
	str	x8, [sp, #88]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	mov	x1, x23
	ldr	w2, [sp]                        ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #120]
	str	x27, [sp, #96]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	mov	x1, x23
	ldr	w2, [sp, #4]                    ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh843:
	adrp	x8, l__unnamed_cfstring_.114@PAGE
Lloh844:
	add	x8, x8, l__unnamed_cfstring_.114@PAGEOFF
	str	x8, [sp, #104]
	ldr	x23, [sp, #24]                  ; 8-byte Folded Reload
	stp	x0, x23, [sp, #128]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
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
Lloh845:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.630@PAGE
Lloh846:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.630@PAGEOFF]
Lloh847:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.863@PAGE
Lloh848:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.863@PAGEOFF]
	mov	x2, x19
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh849:
	adrp	x20, l__unnamed_cfstring_.457@PAGE
Lloh850:
	add	x20, x20, l__unnamed_cfstring_.457@PAGEOFF
	cbz	x0, LBB25_5
; %bb.4:
Lloh851:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh852:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_alloc
Lloh853:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.865@PAGE
Lloh854:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.865@PAGEOFF]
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
LBB25_5:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	ldur	x8, [x29, #-144]
Lloh855:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh856:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh857:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB25_7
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
	tbz	x16, #62, Ltmp2576
	brk	#0xc471
Ltmp2576:
	b	_objc_autoreleaseReturnValue
LBB25_7:
	bl	___stack_chk_fail
	.loh AdrpAdd	Lloh821, Lloh822
	.loh AdrpLdr	Lloh819, Lloh820
	.loh AdrpAdrp	Lloh817, Lloh819
	.loh AdrpLdr	Lloh817, Lloh818
	.loh AdrpAdrp	Lloh815, Lloh817
	.loh AdrpLdr	Lloh815, Lloh816
	.loh AdrpLdr	Lloh813, Lloh814
	.loh AdrpAdrp	Lloh811, Lloh813
	.loh AdrpLdr	Lloh811, Lloh812
	.loh AdrpLdrGotLdr	Lloh808, Lloh809, Lloh810
	.loh AdrpLdr	Lloh823, Lloh824
	.loh AdrpAdd	Lloh837, Lloh838
	.loh AdrpAdd	Lloh835, Lloh836
	.loh AdrpAdd	Lloh833, Lloh834
	.loh AdrpAdd	Lloh831, Lloh832
	.loh AdrpAdd	Lloh829, Lloh830
	.loh AdrpAdd	Lloh827, Lloh828
	.loh AdrpAdd	Lloh825, Lloh826
	.loh AdrpAdd	Lloh849, Lloh850
	.loh AdrpLdr	Lloh847, Lloh848
	.loh AdrpAdrp	Lloh845, Lloh847
	.loh AdrpLdr	Lloh845, Lloh846
	.loh AdrpAdd	Lloh843, Lloh844
	.loh AdrpAdd	Lloh841, Lloh842
	.loh AdrpAdd	Lloh839, Lloh840
	.loh AdrpLdr	Lloh853, Lloh854
	.loh AdrpLdr	Lloh851, Lloh852
	.loh AdrpLdrGotLdr	Lloh855, Lloh856, Lloh857
	.cfi_endproc
                                        ; -- End function
	.globl	_touchguard_apply_detection_to_circles ; -- Begin function touchguard_apply_detection_to_circles
	.p2align	2
_touchguard_apply_detection_to_circles: ; @touchguard_apply_detection_to_circles
Lfunc_begin18:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception18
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
Lloh858:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh859:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh860:
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB26_39
; %bb.1:
Ltmp776:
	bl	_tg_check_failures
Ltmp777:
; %bb.2:
Ltmp778:
	bl	_tg_drop_stale_window_if_needed
Ltmp779:
; %bb.3:
Ltmp781:
Lloh861:
	adrp	x0, _gLock@PAGE
Lloh862:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp782:
; %bb.4:
Lloh863:
	adrp	x8, _gState@PAGE+16
Lloh864:
	add	x8, x8, _gState@PAGEOFF+16
	ldr	d8, [x8, #16]
	ldr	d9, [x8]
	ldr	w19, [x8, #2336]
	cmp	w19, #16
	mov	w8, #16                         ; =0x10
	csel	w20, w19, w8, lt
	cmp	w19, #0
	b.le	LBB26_6
; %bb.5:
	add	w8, w20, w20, lsl #2
	lsl	w2, w8, #3
Lloh865:
	adrp	x1, _gState@PAGE+1584
Lloh866:
	add	x1, x1, _gState@PAGEOFF+1584
	add	x0, sp, #2456
	mov	w3, #640                        ; =0x280
	bl	___memcpy_chk
LBB26_6:
Ltmp783:
Lloh867:
	adrp	x0, _gLock@PAGE
Lloh868:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp784:
; %bb.7:
	cmp	w19, #1
	b.lt	LBB26_39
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
Ltmp786:
Lloh869:
	adrp	x0, _gLock@PAGE
Lloh870:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp787:
; %bb.9:
Ltmp788:
	add	x0, sp, #2456
	add	x2, sp, #2384
	add	x3, sp, #2320
	mov	x1, x20
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_merge_candidates_locked
Ltmp789:
; %bb.10:
	mov	x19, x0
	adrp	x23, _gState@PAGE+2352
	ldr	w8, [x23, _gState@PAGEOFF+2352]
	cmp	w8, w20
	b.ne	LBB26_14
; %bb.11:
	lsl	w22, w20, #2
Lloh871:
	adrp	x21, _gState@PAGE+2224
Lloh872:
	add	x21, x21, _gState@PAGEOFF+2224
	add	x1, sp, #2384
	mov	x0, x21
	mov	x2, x22
	mov	w3, #376                        ; =0x178
	bl	___memcpy_chk
	add	x0, x21, #64
	add	x1, sp, #2320
	mov	x2, x22
	mov	w3, #312                        ; =0x138
	bl	___memcpy_chk
	mov	w8, #0                          ; =0x0
LBB26_12:                               ; =>This Inner Loop Header: Depth=1
	ldr	w9, [x21], #4
	cmp	w9, #0
	cinc	w8, w8, ne
	subs	x20, x20, #1
	b.ne	LBB26_12
; %bb.13:
	adrp	x9, _gState@PAGE+2372
	str	w8, [x9, _gState@PAGEOFF+2372]
LBB26_14:
Lloh873:
	adrp	x8, _gState@PAGE+1576
Lloh874:
	ldr	w8, [x8, _gState@PAGEOFF+1576]
	cmp	w8, #64
	mov	w9, #64                         ; =0x40
	csel	w20, w8, w9, lt
	cmp	w8, #1
	b.lt	LBB26_16
; %bb.15:
	add	w8, w20, w20, lsl #1
	lsl	w2, w8, #3
Lloh875:
	adrp	x1, _gState@PAGE+40
Lloh876:
	add	x1, x1, _gState@PAGEOFF+40
	add	x0, sp, #784
	mov	w3, #1536                       ; =0x600
	bl	___memcpy_chk
LBB26_16:
	ldr	w21, [x23, _gState@PAGEOFF+2352]
	cmp	w21, #1
	b.lt	LBB26_18
; %bb.17:
	add	x8, x21, x21, lsl #2
	lsl	x2, x8, #3
Lloh877:
	adrp	x22, _gState@PAGE+1584
Lloh878:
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
	b	LBB26_19
LBB26_18:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #16]
	stp	q0, q0, [sp, #48]
LBB26_19:
Lloh879:
	adrp	x8, _gState@PAGE+2360
Lloh880:
	add	x8, x8, _gState@PAGEOFF+2360
	ldr	d8, [x8]
	ldp	w22, w23, [x8, #8]
Ltmp790:
Lloh881:
	adrp	x0, _gLock@PAGE
Lloh882:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp791:
; %bb.20:
Ltmp792:
	add	x0, sp, #784
	mov	x1, x20
	bl	_tg_circles_json
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp793:
; %bb.21:
Ltmp794:
	mov	x24, x0
Lloh883:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh884:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh885:
	adrp	x1, l__unnamed_cfstring_.80@PAGE
Lloh886:
	add	x1, x1, l__unnamed_cfstring_.80@PAGEOFF
	mov	x2, x24
	bl	_prefs_set
Ltmp795:
; %bb.22:
Ltmp796:
	mov	x0, x24
	bl	_objc_release
Ltmp797:
; %bb.23:
Ltmp798:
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
Ltmp799:
; %bb.24:
Ltmp800:
	mov	x21, x0
Lloh887:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh888:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh889:
	adrp	x1, l__unnamed_cfstring_.83@PAGE
Lloh890:
	add	x1, x1, l__unnamed_cfstring_.83@PAGEOFF
	mov	x2, x21
	bl	_prefs_set
Ltmp801:
; %bb.25:
Ltmp802:
	mov	x0, x21
	bl	_objc_release
Ltmp803:
; %bb.26:
Ltmp804:
	mov	w0, #0                          ; =0x0
	bl	_tg_apply_state
Ltmp805:
; %bb.27:
Ltmp806:
	stp	x19, x20, [sp]
Lloh891:
	adrp	x0, l__unnamed_cfstring_.134@PAGE
Lloh892:
	add	x0, x0, l__unnamed_cfstring_.134@PAGEOFF
	bl	_rl_log
Ltmp807:
; %bb.28:
                                        ; kill: def $w19 killed $w19 killed $x19 def $x19
	sxtw	x0, w19
	b	LBB26_40
LBB26_29:
Ltmp785:
	b	LBB26_32
LBB26_30:
Ltmp780:
	mov	x19, x0
	cbnz	w1, LBB26_33
	b	LBB26_45
LBB26_31:
Ltmp808:
LBB26_32:
	mov	x19, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
LBB26_33:
	cmp	w1, #1
	b.ne	LBB26_45
; %bb.34:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh893:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh894:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh895:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh896:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp809:
	str	x19, [sp]
Lloh897:
	adrp	x2, l__unnamed_cfstring_.137@PAGE
Lloh898:
	add	x2, x2, l__unnamed_cfstring_.137@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp810:
; %bb.35:
Ltmp811:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp812:
; %bb.36:
Ltmp814:
	mov	x0, x20
	bl	_objc_release
Ltmp815:
; %bb.37:
Ltmp816:
	mov	x0, x19
	bl	_objc_release
Ltmp817:
; %bb.38:
	bl	_objc_end_catch
LBB26_39:
	mov	x0, #0                          ; =0x0
LBB26_40:
	ldur	x8, [x29, #-88]
Lloh899:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh900:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh901:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB26_42
; %bb.41:
	add	sp, sp, #3104
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #96               ; 16-byte Folded Reload
	retab
LBB26_42:
	bl	___stack_chk_fail
LBB26_43:
Ltmp813:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB26_45
LBB26_44:
Ltmp818:
	mov	x19, x0
LBB26_45:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh858, Lloh859, Lloh860
	.loh AdrpAdd	Lloh861, Lloh862
	.loh AdrpAdd	Lloh863, Lloh864
	.loh AdrpAdd	Lloh865, Lloh866
	.loh AdrpAdd	Lloh867, Lloh868
	.loh AdrpAdd	Lloh869, Lloh870
	.loh AdrpAdd	Lloh871, Lloh872
	.loh AdrpLdr	Lloh873, Lloh874
	.loh AdrpAdd	Lloh875, Lloh876
	.loh AdrpAdd	Lloh877, Lloh878
	.loh AdrpAdd	Lloh881, Lloh882
	.loh AdrpAdd	Lloh879, Lloh880
	.loh AdrpAdd	Lloh885, Lloh886
	.loh AdrpAdd	Lloh883, Lloh884
	.loh AdrpAdd	Lloh889, Lloh890
	.loh AdrpAdd	Lloh887, Lloh888
	.loh AdrpAdd	Lloh891, Lloh892
	.loh AdrpAdd	Lloh897, Lloh898
	.loh AdrpLdr	Lloh895, Lloh896
	.loh AdrpAdrp	Lloh893, Lloh895
	.loh AdrpLdr	Lloh893, Lloh894
	.loh AdrpLdrGotLdr	Lloh899, Lloh900, Lloh901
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
	.uleb128 Ltmp776-Lfunc_begin18          ; >> Call Site 1 <<
	.uleb128 Ltmp779-Ltmp776                ;   Call between Ltmp776 and Ltmp779
	.uleb128 Ltmp780-Lfunc_begin18          ;     jumps to Ltmp780
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp781-Lfunc_begin18          ; >> Call Site 2 <<
	.uleb128 Ltmp784-Ltmp781                ;   Call between Ltmp781 and Ltmp784
	.uleb128 Ltmp785-Lfunc_begin18          ;     jumps to Ltmp785
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp786-Lfunc_begin18          ; >> Call Site 3 <<
	.uleb128 Ltmp795-Ltmp786                ;   Call between Ltmp786 and Ltmp795
	.uleb128 Ltmp808-Lfunc_begin18          ;     jumps to Ltmp808
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp796-Lfunc_begin18          ; >> Call Site 4 <<
	.uleb128 Ltmp797-Ltmp796                ;   Call between Ltmp796 and Ltmp797
	.uleb128 Ltmp818-Lfunc_begin18          ;     jumps to Ltmp818
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp798-Lfunc_begin18          ; >> Call Site 5 <<
	.uleb128 Ltmp801-Ltmp798                ;   Call between Ltmp798 and Ltmp801
	.uleb128 Ltmp808-Lfunc_begin18          ;     jumps to Ltmp808
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp802-Lfunc_begin18          ; >> Call Site 6 <<
	.uleb128 Ltmp803-Ltmp802                ;   Call between Ltmp802 and Ltmp803
	.uleb128 Ltmp818-Lfunc_begin18          ;     jumps to Ltmp818
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp804-Lfunc_begin18          ; >> Call Site 7 <<
	.uleb128 Ltmp807-Ltmp804                ;   Call between Ltmp804 and Ltmp807
	.uleb128 Ltmp808-Lfunc_begin18          ;     jumps to Ltmp808
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp807-Lfunc_begin18          ; >> Call Site 8 <<
	.uleb128 Ltmp809-Ltmp807                ;   Call between Ltmp807 and Ltmp809
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp809-Lfunc_begin18          ; >> Call Site 9 <<
	.uleb128 Ltmp812-Ltmp809                ;   Call between Ltmp809 and Ltmp812
	.uleb128 Ltmp813-Lfunc_begin18          ;     jumps to Ltmp813
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp814-Lfunc_begin18          ; >> Call Site 10 <<
	.uleb128 Ltmp817-Ltmp814                ;   Call between Ltmp814 and Ltmp817
	.uleb128 Ltmp818-Lfunc_begin18          ;     jumps to Ltmp818
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp817-Lfunc_begin18          ; >> Call Site 11 <<
	.uleb128 Lfunc_end18-Ltmp817            ;   Call between Ltmp817 and Lfunc_end18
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
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2577:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2577
Lttbase18:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_add_circle          ; -- Begin function touchguard_add_circle
	.p2align	2
_touchguard_add_circle:                 ; @touchguard_add_circle
Lfunc_begin19:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception19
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
	cbz	x0, LBB27_3
; %bb.1:
	str	xzr, [x19]
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbnz	w8, #0, LBB27_4
; %bb.2:
	mov	w20, #0                         ; =0x0
Lloh902:
	adrp	x8, l__unnamed_cfstring_.22@PAGE
Lloh903:
	add	x8, x8, l__unnamed_cfstring_.22@PAGEOFF
	b	LBB27_20
LBB27_3:
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB27_35
LBB27_4:
	mov.16b	v0, v10
	mov.16b	v1, v9
	bl	_tg_point_valid
	fmov	x8, d8
	and	x8, x8, #0x7fffffffffffffff
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x8, x9
	b.gt	LBB27_18
; %bb.5:
	cbz	w0, LBB27_18
; %bb.6:
Ltmp819:
	bl	_tg_check_failures
Ltmp820:
; %bb.7:
Ltmp821:
	bl	_tg_drop_stale_window_if_needed
Ltmp822:
; %bb.8:
	stp	d10, d9, [sp, #40]
	str	d8, [sp, #56]
Ltmp824:
Lloh904:
	adrp	x0, _gLock@PAGE
Lloh905:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp825:
; %bb.9:
Lloh906:
	adrp	x8, _gState@PAGE+2424
Lloh907:
	add	x8, x8, _gState@PAGEOFF+2424
	ldr	w9, [x8]
	cmp	w9, #0
	movi.2d	v1, #0000000000000000
	ldp	d0, d2, [x8, #16]
	fcsel	d0, d1, d0, eq
	fcsel	d1, d1, d2, eq
Ltmp827:
	add	x0, sp, #40
	bl	_tg_validate_circle
Ltmp828:
; %bb.10:
	adrp	x21, _gState@PAGE+1576
	ldrsw	x22, [x21, _gState@PAGEOFF+1576]
	cmp	x22, #64
	cset	w20, lt
	cmp	w22, #64
	b.ge	LBB27_12
; %bb.11:
	add	w8, w22, #1
Lloh908:
	adrp	x9, _gState@PAGE+40
Lloh909:
	add	x9, x9, _gState@PAGEOFF+40
	str	w8, [x9, #1536]
	add	x8, x22, x22, lsl #1
	add	x8, x9, x8, lsl #3
	ldur	q0, [sp, #40]
	str	q0, [x8]
	ldr	x9, [sp, #56]
	str	x9, [x8, #16]
LBB27_12:
Ltmp829:
Lloh910:
	adrp	x0, _gLock@PAGE
Lloh911:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp830:
; %bb.13:
	cmp	w22, #64
	b.ge	LBB27_21
; %bb.14:
Ltmp833:
	bl	_tg_persist_circles_and_apply
Ltmp834:
; %bb.15:
Ltmp836:
Lloh912:
	adrp	x0, _gLock@PAGE
Lloh913:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp837:
; %bb.16:
	ldr	w21, [x21, _gState@PAGEOFF+1576]
Ltmp838:
Lloh914:
	adrp	x0, _gLock@PAGE
Lloh915:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp839:
; %bb.17:
	sub	w8, w21, #1
	ldur	q0, [sp, #40]
	ldr	d1, [sp, #56]
Ltmp840:
	str	x21, [sp, #32]
	str	d1, [sp, #24]
	stur	q0, [sp, #8]
	str	x8, [sp]
Lloh916:
	adrp	x0, l__unnamed_cfstring_.146@PAGE
Lloh917:
	add	x0, x0, l__unnamed_cfstring_.146@PAGEOFF
	bl	_rl_log
Ltmp841:
	b	LBB27_36
LBB27_18:
	cbz	x19, LBB27_35
; %bb.19:
	mov	w20, #0                         ; =0x0
Lloh918:
	adrp	x8, l__unnamed_cfstring_.140@PAGE
Lloh919:
	add	x8, x8, l__unnamed_cfstring_.140@PAGEOFF
LBB27_20:
	str	x8, [x19]
	b	LBB27_36
LBB27_21:
	cbz	x19, LBB27_36
; %bb.22:
Lloh920:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh921:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh922:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh923:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp831:
	mov	w8, #64                         ; =0x40
	str	x8, [sp]
Lloh924:
	adrp	x2, l__unnamed_cfstring_.143@PAGE
Lloh925:
	add	x2, x2, l__unnamed_cfstring_.143@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp832:
; %bb.23:
	bl	_objc_autorelease
	str	x0, [x19]
	b	LBB27_36
LBB27_24:
Ltmp826:
	b	LBB27_28
LBB27_25:
Ltmp842:
	b	LBB27_28
LBB27_26:
Ltmp823:
	b	LBB27_28
LBB27_27:
Ltmp835:
LBB27_28:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB27_38
; %bb.29:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh926:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh927:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp843:
	str	x20, [sp]
Lloh928:
	adrp	x2, l__unnamed_cfstring_.149@PAGE
Lloh929:
	add	x2, x2, l__unnamed_cfstring_.149@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp844:
; %bb.30:
Ltmp845:
	mov	x22, x0
	bl	_tg_enter_failsafe
Ltmp846:
; %bb.31:
	mov	x0, x22
	bl	_objc_release
	cbz	x19, LBB27_34
; %bb.32:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp847:
	str	x20, [sp]
Lloh930:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh931:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp848:
; %bb.33:
	bl	_objc_autorelease
	str	x0, [x19]
LBB27_34:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
LBB27_35:
	mov	w20, #0                         ; =0x0
LBB27_36:
	mov	x0, x20
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #80]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #160
	retab
LBB27_37:
Ltmp849:
	mov	x20, x0
	bl	_objc_end_catch
LBB27_38:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh902, Lloh903
	.loh AdrpAdd	Lloh904, Lloh905
	.loh AdrpAdd	Lloh906, Lloh907
	.loh AdrpAdd	Lloh908, Lloh909
	.loh AdrpAdd	Lloh910, Lloh911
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
	.uleb128 Lfunc_begin19-Lfunc_begin19    ; >> Call Site 1 <<
	.uleb128 Ltmp819-Lfunc_begin19          ;   Call between Lfunc_begin19 and Ltmp819
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp819-Lfunc_begin19          ; >> Call Site 2 <<
	.uleb128 Ltmp822-Ltmp819                ;   Call between Ltmp819 and Ltmp822
	.uleb128 Ltmp823-Lfunc_begin19          ;     jumps to Ltmp823
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp824-Lfunc_begin19          ; >> Call Site 3 <<
	.uleb128 Ltmp825-Ltmp824                ;   Call between Ltmp824 and Ltmp825
	.uleb128 Ltmp826-Lfunc_begin19          ;     jumps to Ltmp826
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp827-Lfunc_begin19          ; >> Call Site 4 <<
	.uleb128 Ltmp834-Ltmp827                ;   Call between Ltmp827 and Ltmp834
	.uleb128 Ltmp835-Lfunc_begin19          ;     jumps to Ltmp835
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp836-Lfunc_begin19          ; >> Call Site 5 <<
	.uleb128 Ltmp841-Ltmp836                ;   Call between Ltmp836 and Ltmp841
	.uleb128 Ltmp842-Lfunc_begin19          ;     jumps to Ltmp842
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp831-Lfunc_begin19          ; >> Call Site 6 <<
	.uleb128 Ltmp832-Ltmp831                ;   Call between Ltmp831 and Ltmp832
	.uleb128 Ltmp835-Lfunc_begin19          ;     jumps to Ltmp835
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp832-Lfunc_begin19          ; >> Call Site 7 <<
	.uleb128 Ltmp843-Ltmp832                ;   Call between Ltmp832 and Ltmp843
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp843-Lfunc_begin19          ; >> Call Site 8 <<
	.uleb128 Ltmp846-Ltmp843                ;   Call between Ltmp843 and Ltmp846
	.uleb128 Ltmp849-Lfunc_begin19          ;     jumps to Ltmp849
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp846-Lfunc_begin19          ; >> Call Site 9 <<
	.uleb128 Ltmp847-Ltmp846                ;   Call between Ltmp846 and Ltmp847
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp847-Lfunc_begin19          ; >> Call Site 10 <<
	.uleb128 Ltmp848-Ltmp847                ;   Call between Ltmp847 and Ltmp848
	.uleb128 Ltmp849-Lfunc_begin19          ;     jumps to Ltmp849
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp848-Lfunc_begin19          ; >> Call Site 11 <<
	.uleb128 Lfunc_end19-Ltmp848            ;   Call between Ltmp848 and Lfunc_end19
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
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2578:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2578
Lttbase19:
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
Lloh932:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh933:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh934:
	ldr	x8, [x8]
	stur	x8, [x29, #-24]
Lloh935:
	adrp	x0, _gLock@PAGE
Lloh936:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Lloh937:
	adrp	x8, _gState@PAGE+1576
Lloh938:
	ldr	w8, [x8, _gState@PAGEOFF+1576]
	cmp	w8, #64
	mov	w9, #64                         ; =0x40
	csel	w19, w8, w9, lt
	cmp	w8, #1
	b.lt	LBB28_2
; %bb.1:
	add	w8, w19, w19, lsl #1
	lsl	w2, w8, #3
Lloh939:
	adrp	x1, _gState@PAGE+40
Lloh940:
	add	x1, x1, _gState@PAGEOFF+40
	add	x0, sp, #8
	mov	w3, #1536                       ; =0x600
	bl	___memcpy_chk
LBB28_2:
Lloh941:
	adrp	x0, _gLock@PAGE
Lloh942:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	add	x0, sp, #8
	mov	x1, x19
	bl	_tg_circles_json
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh943:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh944:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh945:
	adrp	x1, l__unnamed_cfstring_.80@PAGE
Lloh946:
	add	x1, x1, l__unnamed_cfstring_.80@PAGEOFF
	mov	x2, x19
	bl	_prefs_set
	mov	x0, x19
	bl	_objc_release
	mov	w0, #0                          ; =0x0
	bl	_tg_apply_state
	ldur	x8, [x29, #-24]
Lloh947:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh948:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh949:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB28_4
; %bb.3:
	add	sp, sp, #1552
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
LBB28_4:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh937, Lloh938
	.loh AdrpAdd	Lloh935, Lloh936
	.loh AdrpLdrGotLdr	Lloh932, Lloh933, Lloh934
	.loh AdrpAdd	Lloh939, Lloh940
	.loh AdrpLdrGotLdr	Lloh947, Lloh948, Lloh949
	.loh AdrpAdd	Lloh945, Lloh946
	.loh AdrpAdd	Lloh943, Lloh944
	.loh AdrpAdd	Lloh941, Lloh942
	.cfi_endproc
                                        ; -- End function
	.globl	_touchguard_update_circle       ; -- Begin function touchguard_update_circle
	.p2align	2
_touchguard_update_circle:              ; @touchguard_update_circle
Lfunc_begin20:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception20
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
	cbz	x1, LBB29_3
; %bb.1:
	str	xzr, [x19]
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbnz	w8, #0, LBB29_4
; %bb.2:
	mov	w21, #0                         ; =0x0
Lloh950:
	adrp	x8, l__unnamed_cfstring_.22@PAGE
Lloh951:
	add	x8, x8, l__unnamed_cfstring_.22@PAGEOFF
	b	LBB29_17
LBB29_3:
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB29_31
LBB29_4:
	mov.16b	v0, v10
	mov.16b	v1, v9
	bl	_tg_point_valid
	fmov	x8, d8
	and	x8, x8, #0x7fffffffffffffff
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x8, x9
	b.gt	LBB29_15
; %bb.5:
	cbz	w0, LBB29_15
; %bb.6:
Ltmp850:
	bl	_tg_check_failures
Ltmp851:
; %bb.7:
Ltmp852:
	bl	_tg_drop_stale_window_if_needed
Ltmp853:
; %bb.8:
	stp	d10, d9, [sp, #8]
	str	d8, [sp, #24]
Ltmp855:
Lloh952:
	adrp	x0, _gLock@PAGE
Lloh953:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp856:
; %bb.9:
	cmn	x20, #1
Lloh954:
	adrp	x8, _gState@PAGE+1576
Lloh955:
	ldr	w8, [x8, _gState@PAGEOFF+1576]
	sxtw	x8, w8
	ccmp	x20, x8, #0, gt
	cset	w21, lt
	b.ge	LBB29_12
; %bb.10:
Lloh956:
	adrp	x8, _gState@PAGE+2424
Lloh957:
	add	x8, x8, _gState@PAGEOFF+2424
	ldr	w9, [x8]
	cmp	w9, #0
	movi.2d	v1, #0000000000000000
	ldp	d0, d2, [x8, #16]
	fcsel	d0, d1, d0, eq
	fcsel	d1, d1, d2, eq
Ltmp857:
	add	x0, sp, #8
	bl	_tg_validate_circle
Ltmp858:
; %bb.11:
Lloh958:
	adrp	x8, _gState@PAGE+40
Lloh959:
	add	x8, x8, _gState@PAGEOFF+40
	add	x9, x20, x20, lsl #1
	add	x8, x8, x9, lsl #3
	ldur	q0, [sp, #8]
	str	q0, [x8]
	ldr	x9, [sp, #24]
	str	x9, [x8, #16]
LBB29_12:
Ltmp860:
Lloh960:
	adrp	x0, _gLock@PAGE
Lloh961:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp861:
; %bb.13:
	tbz	w21, #0, LBB29_18
; %bb.14:
Ltmp864:
	bl	_tg_persist_circles_and_apply
Ltmp865:
	b	LBB29_32
LBB29_15:
	cbz	x19, LBB29_31
; %bb.16:
	mov	w21, #0                         ; =0x0
Lloh962:
	adrp	x8, l__unnamed_cfstring_.140@PAGE
Lloh963:
	add	x8, x8, l__unnamed_cfstring_.140@PAGEOFF
LBB29_17:
	str	x8, [x19]
	b	LBB29_32
LBB29_18:
	cbz	x19, LBB29_32
; %bb.19:
Lloh964:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh965:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh966:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh967:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp862:
	str	x20, [sp]
Lloh968:
	adrp	x2, l__unnamed_cfstring_.152@PAGE
Lloh969:
	add	x2, x2, l__unnamed_cfstring_.152@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp863:
; %bb.20:
	bl	_objc_autorelease
	str	x0, [x19]
	b	LBB29_32
LBB29_21:
Ltmp859:
	b	LBB29_24
LBB29_22:
Ltmp854:
	b	LBB29_24
LBB29_23:
Ltmp866:
LBB29_24:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB29_34
; %bb.25:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh970:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh971:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp867:
	str	x20, [sp]
Lloh972:
	adrp	x2, l__unnamed_cfstring_.155@PAGE
Lloh973:
	add	x2, x2, l__unnamed_cfstring_.155@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp868:
; %bb.26:
Ltmp869:
	mov	x22, x0
	bl	_tg_enter_failsafe
Ltmp870:
; %bb.27:
	mov	x0, x22
	bl	_objc_release
	cbz	x19, LBB29_30
; %bb.28:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp871:
	str	x20, [sp]
Lloh974:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh975:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp872:
; %bb.29:
	bl	_objc_autorelease
	str	x0, [x19]
LBB29_30:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
LBB29_31:
	mov	w21, #0                         ; =0x0
LBB29_32:
	mov	x0, x21
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #128
	retab
LBB29_33:
Ltmp873:
	mov	x20, x0
	bl	_objc_end_catch
LBB29_34:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh950, Lloh951
	.loh AdrpAdd	Lloh952, Lloh953
	.loh AdrpLdr	Lloh954, Lloh955
	.loh AdrpAdd	Lloh956, Lloh957
	.loh AdrpAdd	Lloh958, Lloh959
	.loh AdrpAdd	Lloh960, Lloh961
	.loh AdrpAdd	Lloh962, Lloh963
	.loh AdrpAdd	Lloh968, Lloh969
	.loh AdrpLdr	Lloh966, Lloh967
	.loh AdrpAdrp	Lloh964, Lloh966
	.loh AdrpLdr	Lloh964, Lloh965
	.loh AdrpAdd	Lloh972, Lloh973
	.loh AdrpLdr	Lloh970, Lloh971
	.loh AdrpAdd	Lloh974, Lloh975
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
	.uleb128 Lfunc_begin20-Lfunc_begin20    ; >> Call Site 1 <<
	.uleb128 Ltmp850-Lfunc_begin20          ;   Call between Lfunc_begin20 and Ltmp850
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp850-Lfunc_begin20          ; >> Call Site 2 <<
	.uleb128 Ltmp853-Ltmp850                ;   Call between Ltmp850 and Ltmp853
	.uleb128 Ltmp854-Lfunc_begin20          ;     jumps to Ltmp854
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp855-Lfunc_begin20          ; >> Call Site 3 <<
	.uleb128 Ltmp856-Ltmp855                ;   Call between Ltmp855 and Ltmp856
	.uleb128 Ltmp866-Lfunc_begin20          ;     jumps to Ltmp866
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp857-Lfunc_begin20          ; >> Call Site 4 <<
	.uleb128 Ltmp858-Ltmp857                ;   Call between Ltmp857 and Ltmp858
	.uleb128 Ltmp859-Lfunc_begin20          ;     jumps to Ltmp859
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp860-Lfunc_begin20          ; >> Call Site 5 <<
	.uleb128 Ltmp863-Ltmp860                ;   Call between Ltmp860 and Ltmp863
	.uleb128 Ltmp866-Lfunc_begin20          ;     jumps to Ltmp866
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp863-Lfunc_begin20          ; >> Call Site 6 <<
	.uleb128 Ltmp867-Ltmp863                ;   Call between Ltmp863 and Ltmp867
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp867-Lfunc_begin20          ; >> Call Site 7 <<
	.uleb128 Ltmp870-Ltmp867                ;   Call between Ltmp867 and Ltmp870
	.uleb128 Ltmp873-Lfunc_begin20          ;     jumps to Ltmp873
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp870-Lfunc_begin20          ; >> Call Site 8 <<
	.uleb128 Ltmp871-Ltmp870                ;   Call between Ltmp870 and Ltmp871
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp871-Lfunc_begin20          ; >> Call Site 9 <<
	.uleb128 Ltmp872-Ltmp871                ;   Call between Ltmp871 and Ltmp872
	.uleb128 Ltmp873-Lfunc_begin20          ;     jumps to Ltmp873
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp872-Lfunc_begin20          ; >> Call Site 10 <<
	.uleb128 Lfunc_end20-Ltmp872            ;   Call between Ltmp872 and Lfunc_end20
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
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2579:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2579
Lttbase20:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_remove_circle       ; -- Begin function touchguard_remove_circle
	.p2align	2
_touchguard_remove_circle:              ; @touchguard_remove_circle
Lfunc_begin21:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception21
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
	b.ne	LBB30_21
; %bb.1:
Ltmp874:
	mov	x19, x0
	bl	_tg_check_failures
Ltmp875:
; %bb.2:
Ltmp876:
	bl	_tg_drop_stale_window_if_needed
Ltmp877:
; %bb.3:
Ltmp879:
Lloh976:
	adrp	x0, _gLock@PAGE
Lloh977:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp880:
; %bb.4:
	cmn	x19, #1
	adrp	x8, _gState@PAGE+1576
	ldr	w12, [x8, _gState@PAGEOFF+1576]
	sxtw	x9, w12
	ccmp	x19, x9, #0, gt
	cset	w20, lt
	b.ge	LBB30_9
; %bb.5:
	add	w11, w19, #1
	cmp	w11, w12
	b.ge	LBB30_8
; %bb.6:
Lloh978:
	adrp	x9, _gState@PAGE
Lloh979:
	add	x9, x9, _gState@PAGEOFF
	mov	w10, #24                        ; =0x18
	umaddl	x9, w11, w10, x9
	add	x9, x9, #40
Lloh980:
	adrp	x10, _gState@PAGE+40
Lloh981:
	add	x10, x10, _gState@PAGEOFF+40
	mov	x13, x19
LBB30_7:                                ; =>This Inner Loop Header: Depth=1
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
	b.gt	LBB30_7
LBB30_8:
	sub	w21, w12, #1
	str	w21, [x8, _gState@PAGEOFF+1576]
	b	LBB30_10
LBB30_9:
	mov	w21, #0                         ; =0x0
LBB30_10:
Ltmp881:
Lloh982:
	adrp	x0, _gLock@PAGE
Lloh983:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp882:
; %bb.11:
	cbz	w20, LBB30_21
; %bb.12:
Ltmp883:
	bl	_tg_persist_circles_and_apply
Ltmp884:
; %bb.13:
Ltmp885:
	stp	x19, x21, [sp]
Lloh984:
	adrp	x0, l__unnamed_cfstring_.158@PAGE
Lloh985:
	add	x0, x0, l__unnamed_cfstring_.158@PAGEOFF
	bl	_rl_log
Ltmp886:
; %bb.14:
	mov	w0, #1                          ; =0x1
	b	LBB30_22
LBB30_15:
Ltmp878:
	b	LBB30_17
LBB30_16:
Ltmp887:
LBB30_17:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB30_24
; %bb.18:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh986:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh987:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh988:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh989:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp888:
	str	x19, [sp]
Lloh990:
	adrp	x2, l__unnamed_cfstring_.161@PAGE
Lloh991:
	add	x2, x2, l__unnamed_cfstring_.161@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp889:
; %bb.19:
Ltmp890:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp891:
; %bb.20:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
LBB30_21:
	mov	w0, #0                          ; =0x0
LBB30_22:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
LBB30_23:
Ltmp892:
	mov	x19, x0
	bl	_objc_end_catch
LBB30_24:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh976, Lloh977
	.loh AdrpAdd	Lloh980, Lloh981
	.loh AdrpAdd	Lloh978, Lloh979
	.loh AdrpAdd	Lloh982, Lloh983
	.loh AdrpAdd	Lloh984, Lloh985
	.loh AdrpAdd	Lloh990, Lloh991
	.loh AdrpLdr	Lloh988, Lloh989
	.loh AdrpAdrp	Lloh986, Lloh988
	.loh AdrpLdr	Lloh986, Lloh987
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
	.uleb128 Ltmp874-Lfunc_begin21          ; >> Call Site 1 <<
	.uleb128 Ltmp877-Ltmp874                ;   Call between Ltmp874 and Ltmp877
	.uleb128 Ltmp878-Lfunc_begin21          ;     jumps to Ltmp878
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp879-Lfunc_begin21          ; >> Call Site 2 <<
	.uleb128 Ltmp886-Ltmp879                ;   Call between Ltmp879 and Ltmp886
	.uleb128 Ltmp887-Lfunc_begin21          ;     jumps to Ltmp887
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp886-Lfunc_begin21          ; >> Call Site 3 <<
	.uleb128 Ltmp888-Ltmp886                ;   Call between Ltmp886 and Ltmp888
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp888-Lfunc_begin21          ; >> Call Site 4 <<
	.uleb128 Ltmp891-Ltmp888                ;   Call between Ltmp888 and Ltmp891
	.uleb128 Ltmp892-Lfunc_begin21          ;     jumps to Ltmp892
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp891-Lfunc_begin21          ; >> Call Site 5 <<
	.uleb128 Lfunc_end21-Ltmp891            ;   Call between Ltmp891 and Lfunc_end21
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
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2580:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2580
Lttbase21:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_clear_circles       ; -- Begin function touchguard_clear_circles
	.p2align	2
_touchguard_clear_circles:              ; @touchguard_clear_circles
Lfunc_begin22:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception22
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
	b.ne	LBB31_13
; %bb.1:
Ltmp893:
	bl	_tg_check_failures
Ltmp894:
; %bb.2:
Ltmp895:
	bl	_tg_drop_stale_window_if_needed
Ltmp896:
; %bb.3:
Ltmp898:
Lloh992:
	adrp	x0, _gLock@PAGE
Lloh993:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp899:
; %bb.4:
	adrp	x8, _gState@PAGE+1576
	ldrsw	x19, [x8, _gState@PAGEOFF+1576]
	str	wzr, [x8, _gState@PAGEOFF+1576]
Ltmp900:
Lloh994:
	adrp	x0, _gLock@PAGE
Lloh995:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp901:
; %bb.5:
Ltmp902:
	bl	_tg_persist_circles_and_apply
Ltmp903:
; %bb.6:
Ltmp904:
	str	x19, [sp]
Lloh996:
	adrp	x0, l__unnamed_cfstring_.164@PAGE
Lloh997:
	add	x0, x0, l__unnamed_cfstring_.164@PAGEOFF
	bl	_rl_log
Ltmp905:
	b	LBB31_14
LBB31_7:
Ltmp897:
	b	LBB31_9
LBB31_8:
Ltmp906:
LBB31_9:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB31_16
; %bb.10:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh998:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh999:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1000:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh1001:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp907:
	str	x19, [sp]
Lloh1002:
	adrp	x2, l__unnamed_cfstring_.167@PAGE
Lloh1003:
	add	x2, x2, l__unnamed_cfstring_.167@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp908:
; %bb.11:
Ltmp909:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp910:
; %bb.12:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
LBB31_13:
	mov	x19, #0                         ; =0x0
LBB31_14:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB31_15:
Ltmp911:
	mov	x19, x0
	bl	_objc_end_catch
LBB31_16:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh992, Lloh993
	.loh AdrpAdd	Lloh994, Lloh995
	.loh AdrpAdd	Lloh996, Lloh997
	.loh AdrpAdd	Lloh1002, Lloh1003
	.loh AdrpLdr	Lloh1000, Lloh1001
	.loh AdrpAdrp	Lloh998, Lloh1000
	.loh AdrpLdr	Lloh998, Lloh999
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
	.uleb128 Ltmp893-Lfunc_begin22          ; >> Call Site 1 <<
	.uleb128 Ltmp896-Ltmp893                ;   Call between Ltmp893 and Ltmp896
	.uleb128 Ltmp897-Lfunc_begin22          ;     jumps to Ltmp897
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp898-Lfunc_begin22          ; >> Call Site 2 <<
	.uleb128 Ltmp905-Ltmp898                ;   Call between Ltmp898 and Ltmp905
	.uleb128 Ltmp906-Lfunc_begin22          ;     jumps to Ltmp906
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp905-Lfunc_begin22          ; >> Call Site 3 <<
	.uleb128 Ltmp907-Ltmp905                ;   Call between Ltmp905 and Ltmp907
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp907-Lfunc_begin22          ; >> Call Site 4 <<
	.uleb128 Ltmp910-Ltmp907                ;   Call between Ltmp907 and Ltmp910
	.uleb128 Ltmp911-Lfunc_begin22          ;     jumps to Ltmp911
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp910-Lfunc_begin22          ; >> Call Site 5 <<
	.uleb128 Lfunc_end22-Ltmp910            ;   Call between Ltmp910 and Lfunc_end22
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
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2581:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2581
Lttbase22:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_refresh             ; -- Begin function touchguard_refresh
	.p2align	2
_touchguard_refresh:                    ; @touchguard_refresh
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
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB32_3
; %bb.1:
	adrp	x8, _gPrefEnabledValid@PAGE
	strb	wzr, [x8, _gPrefEnabledValid@PAGEOFF]
Ltmp912:
	bl	_tg_drop_stale_window_if_needed
Ltmp913:
; %bb.2:
Ltmp914:
	mov	w0, #1                          ; =0x1
	bl	_tg_apply_state
Ltmp915:
LBB32_3:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB32_4:
Ltmp916:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB32_9
; %bb.5:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1004:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1005:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1006:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh1007:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp917:
	str	x19, [sp]
Lloh1008:
	adrp	x2, l__unnamed_cfstring_.170@PAGE
Lloh1009:
	add	x2, x2, l__unnamed_cfstring_.170@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp918:
; %bb.6:
Ltmp919:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp920:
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
	tbz	x16, #62, Ltmp2582
	brk	#0xc471
Ltmp2582:
	b	_objc_end_catch
LBB32_8:
Ltmp921:
	mov	x19, x0
	bl	_objc_end_catch
LBB32_9:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1008, Lloh1009
	.loh AdrpLdr	Lloh1006, Lloh1007
	.loh AdrpAdrp	Lloh1004, Lloh1006
	.loh AdrpLdr	Lloh1004, Lloh1005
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
	.uleb128 Ltmp912-Lfunc_begin23          ; >> Call Site 1 <<
	.uleb128 Ltmp915-Ltmp912                ;   Call between Ltmp912 and Ltmp915
	.uleb128 Ltmp916-Lfunc_begin23          ;     jumps to Ltmp916
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp915-Lfunc_begin23          ; >> Call Site 2 <<
	.uleb128 Ltmp917-Ltmp915                ;   Call between Ltmp915 and Ltmp917
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp917-Lfunc_begin23          ; >> Call Site 3 <<
	.uleb128 Ltmp920-Ltmp917                ;   Call between Ltmp917 and Ltmp920
	.uleb128 Ltmp921-Lfunc_begin23          ;     jumps to Ltmp921
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp920-Lfunc_begin23          ; >> Call Site 4 <<
	.uleb128 Lfunc_end23-Ltmp920            ;   Call between Ltmp920 and Lfunc_end23
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end23:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2583:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2583
Lttbase23:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_status              ; -- Begin function touchguard_status
	.p2align	2
_touchguard_status:                     ; @touchguard_status
Lfunc_begin24:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception24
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
	sub	sp, sp, #3840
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
Lloh1010:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1011:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1012:
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB33_3
; %bb.1:
Lloh1013:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1014:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1015:
	ldr	w8, [x8]
Lloh1016:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1017:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1018:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB33_8
; %bb.2:
Ltmp932:
	bl	_tg_validate_bridge_generation
Ltmp933:
	b	LBB33_13
LBB33_3:
Lloh1019:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh1020:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
	str	x8, [sp, #3088]
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh1021:
	adrp	x21, _g_rl_ready@GOTPAGE
Lloh1022:
	ldr	x21, [x21, _g_rl_ready@GOTPAGEOFF]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	w8, [x21]
	cmp	w8, #0
	cset	w2, ne
Lloh1023:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh1024:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh1025:
	adrp	x8, l__unnamed_cfstring_.173@PAGE
Lloh1026:
	add	x8, x8, l__unnamed_cfstring_.173@PAGEOFF
Lloh1027:
	adrp	x9, l__unnamed_cfstring_@PAGE
Lloh1028:
	add	x9, x9, l__unnamed_cfstring_@PAGEOFF
	str	x0, [sp, #3456]
	str	x9, [sp, #3464]
Lloh1029:
	adrp	x9, l__unnamed_cfstring_.176@PAGE
Lloh1030:
	add	x9, x9, l__unnamed_cfstring_.176@PAGEOFF
	str	x8, [sp, #3096]
	str	x9, [sp, #3104]
Lloh1031:
	adrp	x8, l__unnamed_cfstring_.179@PAGE
Lloh1032:
	add	x8, x8, l__unnamed_cfstring_.179@PAGEOFF
Lloh1033:
	adrp	x9, l__unnamed_cfstring_.182@PAGE
Lloh1034:
	add	x9, x9, l__unnamed_cfstring_.182@PAGEOFF
Lloh1035:
	adrp	x23, ___kCFBooleanFalse@GOTPAGE
Lloh1036:
	ldr	x23, [x23, ___kCFBooleanFalse@GOTPAGEOFF]
	str	x8, [sp, #3472]
	str	x23, [sp, #3480]
Lloh1037:
	adrp	x8, l__unnamed_cfstring_.185@PAGE
Lloh1038:
	add	x8, x8, l__unnamed_cfstring_.185@PAGEOFF
	str	x9, [sp, #3112]
	str	x8, [sp, #3120]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	w8, [x21]
	cmp	w8, #0
Lloh1039:
	adrp	x8, _g_inj_ready@GOTPAGE
Lloh1040:
	ldr	x8, [x8, _g_inj_ready@GOTPAGEOFF]
Lloh1041:
	ldr	w8, [x8]
	ccmp	w8, #0, #4, ne
	cset	w2, ne
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh1042:
	adrp	x8, l__unnamed_cfstring_.188@PAGE
Lloh1043:
	add	x8, x8, l__unnamed_cfstring_.188@PAGEOFF
	str	x0, [sp, #3488]
	str	x23, [sp, #3496]
Lloh1044:
	adrp	x9, l__unnamed_cfstring_.191@PAGE
Lloh1045:
	add	x9, x9, l__unnamed_cfstring_.191@PAGEOFF
	str	x8, [sp, #3128]
	str	x9, [sp, #3136]
Lloh1046:
	adrp	x8, l__unnamed_cfstring_.194@PAGE
Lloh1047:
	add	x8, x8, l__unnamed_cfstring_.194@PAGEOFF
Lloh1048:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh1049:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
	str	x23, [sp, #3504]
	str	x9, [sp, #3512]
Lloh1050:
	adrp	x9, l__unnamed_cfstring_.197@PAGE
Lloh1051:
	add	x9, x9, l__unnamed_cfstring_.197@PAGEOFF
	str	x8, [sp, #3144]
	str	x9, [sp, #3152]
Lloh1052:
	adrp	x8, l__unnamed_cfstring_.200@PAGE
Lloh1053:
	add	x8, x8, l__unnamed_cfstring_.200@PAGEOFF
Lloh1054:
	adrp	x9, l__unnamed_cfstring_.203@PAGE
Lloh1055:
	add	x9, x9, l__unnamed_cfstring_.203@PAGEOFF
	str	x8, [sp, #3520]
	str	x23, [sp, #3528]
Lloh1056:
	adrp	x8, l__unnamed_cfstring_.97@PAGE
Lloh1057:
	add	x8, x8, l__unnamed_cfstring_.97@PAGEOFF
	str	x9, [sp, #3160]
	str	x8, [sp, #3168]
Lloh1058:
	adrp	x8, l__unnamed_cfstring_.206@PAGE
Lloh1059:
	add	x8, x8, l__unnamed_cfstring_.206@PAGEOFF
Lloh1060:
	adrp	x9, l__unnamed_nsconstantintegernumber_@PAGE
Lloh1061:
	add	x9, x9, l__unnamed_nsconstantintegernumber_@PAGEOFF
	str	x23, [sp, #3536]
	str	x9, [sp, #3544]
Lloh1062:
	adrp	x9, l__unnamed_cfstring_.210@PAGE
Lloh1063:
	add	x9, x9, l__unnamed_cfstring_.210@PAGEOFF
	str	x8, [sp, #3176]
	str	x9, [sp, #3184]
Lloh1064:
	adrp	x8, l__unnamed_nsconstantintegernumber_.212@PAGE
Lloh1065:
	add	x8, x8, l__unnamed_nsconstantintegernumber_.212@PAGEOFF
Lloh1066:
	adrp	x9, l__unnamed_cfstring_.215@PAGE
Lloh1067:
	add	x9, x9, l__unnamed_cfstring_.215@PAGEOFF
Lloh1068:
	adrp	x10, l__unnamed_nsconstantintegernumber_.217@PAGE
Lloh1069:
	add	x10, x10, l__unnamed_nsconstantintegernumber_.217@PAGEOFF
	str	x8, [sp, #3552]
	str	x10, [sp, #3560]
Lloh1070:
	adrp	x10, l__unnamed_cfstring_.220@PAGE
Lloh1071:
	add	x10, x10, l__unnamed_cfstring_.220@PAGEOFF
	str	x9, [sp, #3192]
	str	x10, [sp, #3200]
Lloh1072:
	adrp	x9, l__unnamed_cfstring_.223@PAGE
Lloh1073:
	add	x9, x9, l__unnamed_cfstring_.223@PAGEOFF
Lloh1074:
	adrp	x25, l__unnamed_nsconstantintegernumber_.225@PAGE
Lloh1075:
	add	x25, x25, l__unnamed_nsconstantintegernumber_.225@PAGEOFF
	str	x8, [sp, #3568]
	str	x25, [sp, #3576]
Lloh1076:
	adrp	x8, l__unnamed_cfstring_.228@PAGE
Lloh1077:
	add	x8, x8, l__unnamed_cfstring_.228@PAGEOFF
	str	x9, [sp, #3208]
	str	x8, [sp, #3216]
Lloh1078:
	adrp	x8, l__unnamed_cfstring_.231@PAGE
Lloh1079:
	add	x8, x8, l__unnamed_cfstring_.231@PAGEOFF
	str	x25, [sp, #3584]
	str	x25, [sp, #3592]
Lloh1080:
	adrp	x9, l__unnamed_cfstring_.234@PAGE
Lloh1081:
	add	x9, x9, l__unnamed_cfstring_.234@PAGEOFF
	str	x8, [sp, #3224]
	str	x9, [sp, #3232]
Lloh1082:
	adrp	x8, l__unnamed_cfstring_.237@PAGE
Lloh1083:
	add	x8, x8, l__unnamed_cfstring_.237@PAGEOFF
	str	x25, [sp, #3600]
	str	x25, [sp, #3608]
Lloh1084:
	adrp	x9, l__unnamed_cfstring_.240@PAGE
Lloh1085:
	add	x9, x9, l__unnamed_cfstring_.240@PAGEOFF
	str	x8, [sp, #3240]
	str	x9, [sp, #3248]
Lloh1086:
	adrp	x8, l__unnamed_cfstring_.243@PAGE
Lloh1087:
	add	x8, x8, l__unnamed_cfstring_.243@PAGEOFF
	str	x23, [sp, #3616]
	str	x23, [sp, #3624]
Lloh1088:
	adrp	x9, l__unnamed_cfstring_.246@PAGE
Lloh1089:
	add	x9, x9, l__unnamed_cfstring_.246@PAGEOFF
	str	x8, [sp, #3256]
	str	x9, [sp, #3264]
Lloh1090:
	adrp	x8, l__unnamed_cfstring_.249@PAGE
Lloh1091:
	add	x8, x8, l__unnamed_cfstring_.249@PAGEOFF
	str	x8, [sp, #3632]
Lloh1092:
	adrp	x8, l__unnamed_cfstring_.252@PAGE
Lloh1093:
	add	x8, x8, l__unnamed_cfstring_.252@PAGEOFF
	str	x8, [sp, #3272]
Lloh1094:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh1095:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1096:
	ldr	d8, [x8]
	fmov	d0, #12.00000000
	fadd	d0, d8, d0
Lloh1097:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.254@PAGE
Lloh1098:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.254@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #3640]
Lloh1099:
	adrp	x8, l__unnamed_cfstring_.257@PAGE
Lloh1100:
	add	x8, x8, l__unnamed_cfstring_.257@PAGEOFF
	str	x8, [sp, #3280]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	fmov	d0, #5.00000000
	fadd	d0, d8, d0
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh1101:
	adrp	x8, l__unnamed_cfstring_.49@PAGE
Lloh1102:
	add	x8, x8, l__unnamed_cfstring_.49@PAGEOFF
	str	x0, [sp, #3648]
	str	x8, [sp, #3656]
Lloh1103:
	adrp	x8, l__unnamed_cfstring_.260@PAGE
Lloh1104:
	add	x8, x8, l__unnamed_cfstring_.260@PAGEOFF
Lloh1105:
	adrp	x9, l__unnamed_cfstring_.263@PAGE
Lloh1106:
	add	x9, x9, l__unnamed_cfstring_.263@PAGEOFF
	str	x8, [sp, #3288]
	str	x9, [sp, #3296]
Lloh1107:
	adrp	x8, l__unnamed_cfstring_.266@PAGE
Lloh1108:
	add	x8, x8, l__unnamed_cfstring_.266@PAGEOFF
Lloh1109:
	adrp	x9, l__unnamed_cfstring_.269@PAGE
Lloh1110:
	add	x9, x9, l__unnamed_cfstring_.269@PAGEOFF
	str	x25, [sp, #3664]
	str	x25, [sp, #3672]
	str	x8, [sp, #3304]
	str	x9, [sp, #3312]
Lloh1111:
	adrp	x8, l__unnamed_cfstring_.272@PAGE
Lloh1112:
	add	x8, x8, l__unnamed_cfstring_.272@PAGEOFF
	str	x25, [sp, #3680]
	str	x25, [sp, #3688]
Lloh1113:
	adrp	x9, l__unnamed_cfstring_.275@PAGE
Lloh1114:
	add	x9, x9, l__unnamed_cfstring_.275@PAGEOFF
Lloh1115:
	adrp	x10, l__unnamed_cfstring_.278@PAGE
Lloh1116:
	add	x10, x10, l__unnamed_cfstring_.278@PAGEOFF
	str	x8, [sp, #3320]
	str	x9, [sp, #3328]
	str	x25, [sp, #3696]
	str	x23, [sp, #3704]
Lloh1117:
	adrp	x8, l__unnamed_cfstring_.281@PAGE
Lloh1118:
	add	x8, x8, l__unnamed_cfstring_.281@PAGEOFF
	str	x10, [sp, #3336]
	str	x8, [sp, #3344]
Lloh1119:
	adrp	x8, l__unnamed_cfstring_.284@PAGE
Lloh1120:
	add	x8, x8, l__unnamed_cfstring_.284@PAGEOFF
Lloh1121:
	adrp	x9, l__unnamed_cfstring_.287@PAGE
Lloh1122:
	add	x9, x9, l__unnamed_cfstring_.287@PAGEOFF
	str	x25, [sp, #3712]
	str	x25, [sp, #3720]
	str	x8, [sp, #3352]
	str	x9, [sp, #3360]
Lloh1123:
	adrp	x8, l__unnamed_cfstring_.290@PAGE
Lloh1124:
	add	x8, x8, l__unnamed_cfstring_.290@PAGEOFF
	str	x25, [sp, #3728]
	str	x25, [sp, #3736]
Lloh1125:
	adrp	x9, l__unnamed_cfstring_.80@PAGE
Lloh1126:
	add	x9, x9, l__unnamed_cfstring_.80@PAGEOFF
Lloh1127:
	adrp	x10, ___NSArray0__struct@GOTPAGE
Lloh1128:
	ldr	x10, [x10, ___NSArray0__struct@GOTPAGEOFF]
	str	x8, [sp, #3368]
	str	x9, [sp, #3376]
Lloh1129:
	adrp	x8, l__unnamed_cfstring_.293@PAGE
Lloh1130:
	add	x8, x8, l__unnamed_cfstring_.293@PAGEOFF
Lloh1131:
	adrp	x9, l__unnamed_cfstring_.296@PAGE
Lloh1132:
	add	x9, x9, l__unnamed_cfstring_.296@PAGEOFF
	str	x8, [sp, #3384]
	str	x9, [sp, #3392]
Lloh1133:
	adrp	x8, l__unnamed_nsdictionary_.303@PAGE
Lloh1134:
	add	x8, x8, l__unnamed_nsdictionary_.303@PAGEOFF
Lloh1135:
	adrp	x9, l__unnamed_cfstring_.306@PAGE
Lloh1136:
	add	x9, x9, l__unnamed_cfstring_.306@PAGEOFF
	str	x10, [sp, #3744]
	str	x25, [sp, #3752]
	str	x8, [sp, #3760]
	str	x10, [sp, #3768]
Lloh1137:
	adrp	x8, l__unnamed_cfstring_.309@PAGE
Lloh1138:
	add	x8, x8, l__unnamed_cfstring_.309@PAGEOFF
	str	x9, [sp, #3400]
	str	x8, [sp, #3408]
Lloh1139:
	adrp	x8, l__unnamed_cfstring_.312@PAGE
Lloh1140:
	add	x8, x8, l__unnamed_cfstring_.312@PAGEOFF
Lloh1141:
	adrp	x9, l__unnamed_cfstring_.22@PAGE
Lloh1142:
	add	x9, x9, l__unnamed_cfstring_.22@PAGEOFF
	str	x23, [sp, #3776]
	str	x9, [sp, #3784]
Lloh1143:
	adrp	x9, l__unnamed_cfstring_.315@PAGE
Lloh1144:
	add	x9, x9, l__unnamed_cfstring_.315@PAGEOFF
Lloh1145:
	adrp	x10, l__unnamed_cfstring_.318@PAGE
Lloh1146:
	add	x10, x10, l__unnamed_cfstring_.318@PAGEOFF
	str	x8, [sp, #3416]
	str	x9, [sp, #3424]
	str	x25, [sp, #3792]
	str	x23, [sp, #3800]
Lloh1147:
	adrp	x8, l__unnamed_cfstring_.321@PAGE
Lloh1148:
	add	x8, x8, l__unnamed_cfstring_.321@PAGEOFF
	str	x10, [sp, #3432]
	str	x8, [sp, #3440]
Lloh1149:
	adrp	x8, l__unnamed_cfstring_.324@PAGE
Lloh1150:
	add	x8, x8, l__unnamed_cfstring_.324@PAGEOFF
	str	x8, [sp, #3448]
Lloh1151:
	adrp	x8, l__unnamed_nsdictionary_.334@PAGE
Lloh1152:
	add	x8, x8, l__unnamed_nsdictionary_.334@PAGEOFF
	str	x23, [sp, #3808]
	str	x8, [sp, #3816]
Lloh1153:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1154:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh1155:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh1156:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp922:
	add	x2, sp, #3456
	add	x3, sp, #3088
	mov	w4, #46                         ; =0x2e
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp923:
; %bb.4:
Ltmp924:
	mov	x28, x0
	mov	x0, x22
	bl	_objc_release
Ltmp925:
; %bb.5:
Ltmp926:
	mov	x0, x21
	bl	_objc_release
Ltmp927:
; %bb.6:
Ltmp928:
	mov	x0, x20
	bl	_objc_release
Ltmp929:
; %bb.7:
Ltmp930:
	mov	x0, x19
	bl	_objc_release
Ltmp931:
	b	LBB33_291
LBB33_8:
Ltmp934:
	bl	_tg_check_failures
Ltmp935:
; %bb.9:
Ltmp936:
	bl	_tg_validate_bridge_generation
Ltmp937:
; %bb.10:
Ltmp938:
	bl	_tg_refresh_geometry
Ltmp939:
; %bb.11:
	cmp	w0, #1
	b.lt	LBB33_13
; %bb.12:
Ltmp940:
	bl	_tg_schedule_rings
Ltmp941:
LBB33_13:
Ltmp943:
Lloh1157:
	adrp	x0, _gLock@PAGE
Lloh1158:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp944:
; %bb.14:
Lloh1159:
	adrp	x8, _gState@PAGE
Lloh1160:
	add	x8, x8, _gState@PAGEOFF
	ldrb	w10, [x8]
	ldrb	w9, [x8, #1]
	stp	w9, w10, [sp, #180]             ; 8-byte Folded Spill
	ldrb	w9, [x8, #2]
	str	w9, [sp, #176]                  ; 4-byte Folded Spill
	ldp	d9, d8, [x8, #8]
	ldp	d15, d13, [x8, #24]
	ldr	d10, [x8, #2360]
	ldr	w26, [x8, #2368]
	ldr	w25, [x8, #2372]
	ldr	w10, [x8, #2376]
	ldrb	w24, [x8, #2380]
	ldr	d14, [x8, #2392]
	ldr	d12, [x8, #2400]
	ldr	d11, [x8, #2408]
	ldr	d0, [x8, #2416]
	str	d0, [sp, #160]                  ; 8-byte Folded Spill
	ldr	w23, [x8, #2424]
	ldr	w9, [x8, #2428]
	str	w9, [sp, #188]                  ; 4-byte Folded Spill
	ldr	w9, [x8, #2432]
	stp	w9, w10, [sp, #208]             ; 8-byte Folded Spill
	ldr	d1, [x8, #2440]
	ldr	d0, [x8, #2448]
	stp	d0, d1, [sp, #128]              ; 16-byte Folded Spill
	ldr	d1, [x8, #2456]
	ldr	d0, [x8, #2464]
	stp	d0, d1, [sp, #112]              ; 16-byte Folded Spill
	ldr	d1, [x8, #2472]
	ldr	d0, [x8, #2480]
	stp	d0, d1, [sp, #88]               ; 16-byte Folded Spill
	ldr	d1, [x8, #2488]
	ldr	d0, [x8, #2496]
	stp	d0, d1, [sp, #72]               ; 16-byte Folded Spill
	ldr	d1, [x8, #2504]
	ldr	d0, [x8, #2512]
	stp	d0, d1, [sp, #56]               ; 16-byte Folded Spill
	ldr	d1, [x8, #2520]
	ldr	d2, [x8, #2528]
	ldr	d0, [x8, #2536]
	str	d0, [sp, #16]                   ; 8-byte Folded Spill
	ldr	d0, [x8, #2544]
	stp	d0, d2, [sp, #24]               ; 16-byte Folded Spill
	ldr	d0, [x8, #2552]
	str	d0, [sp, #152]                  ; 8-byte Folded Spill
	ldr	w21, [x8, #1576]
	cmp	w21, #64
	ldr	d0, [x8, #2560]
	stp	d0, d1, [sp, #40]               ; 16-byte Folded Spill
	mov	w9, #64                         ; =0x40
	csel	w22, w21, w9, lt
	ldrb	w8, [x8, #2595]
	str	w8, [sp, #204]                  ; 4-byte Folded Spill
	cmp	w21, #0
	b.le	LBB33_16
; %bb.15:
	add	w8, w22, w22, lsl #1
	lsl	w2, w8, #3
Lloh1161:
	adrp	x1, _gState@PAGE+40
Lloh1162:
	add	x1, x1, _gState@PAGEOFF+40
	add	x0, sp, #1552
	mov	w3, #1536                       ; =0x600
	bl	___memcpy_chk
LBB33_16:
Lloh1163:
	adrp	x8, _gState@PAGE+2352
Lloh1164:
	ldr	w9, [x8, _gState@PAGEOFF+2352]
	cmp	w9, #16
	mov	w8, #16                         ; =0x10
	csel	w8, w9, w8, lt
	str	w9, [sp, #280]                  ; 4-byte Folded Spill
	cmp	w9, #1
	str	x8, [sp, #232]                  ; 8-byte Folded Spill
	b.lt	LBB33_18
; %bb.17:
	ubfiz	x19, x8, #2, #32
	add	x8, x19, w8, uxtw
	lsl	x2, x8, #3
Lloh1165:
	adrp	x20, _gState@PAGE+1584
Lloh1166:
	add	x20, x20, _gState@PAGEOFF+1584
	add	x0, sp, #912
	mov	x1, x20
	mov	w3, #640                        ; =0x280
	bl	___memcpy_chk
	add	x0, sp, #848
	add	x1, x20, #640
	mov	x2, x19
	mov	w3, #64                         ; =0x40
	bl	___memcpy_chk
	add	x0, sp, #784
	add	x1, x20, #704
	mov	x2, x19
	mov	w3, #64                         ; =0x40
	bl	___memcpy_chk
	b	LBB33_19
LBB33_18:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #880]
	stp	q0, q0, [sp, #848]
	stp	q0, q0, [sp, #784]
	stp	q0, q0, [sp, #816]
LBB33_19:
Lloh1167:
	adrp	x8, _gPointCount@PAGE
Lloh1168:
	ldr	w19, [x8, _gPointCount@PAGEOFF]
Ltmp945:
Lloh1169:
	adrp	x0, _gLock@PAGE
Lloh1170:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp946:
; %bb.20:
Ltmp948:
	bl	_CACurrentMediaTime
Ltmp949:
; %bb.21:
	str	w19, [sp, #148]                 ; 4-byte Folded Spill
	str	w23, [sp, #108]                 ; 4-byte Folded Spill
	str	x22, [sp, #240]                 ; 8-byte Folded Spill
	fsub	d1, d0, d14
	str	w24, [sp, #172]                 ; 4-byte Folded Spill
	tst	w24, #0x1
	movi.2d	v2, #0000000000000000
	fcsel	d1, d1, d2, ne
	fsub	d0, d12, d0
	fcsel	d0, d0, d2, ne
	fcmp	d1, #0.0
	fcsel	d14, d2, d1, mi
	fcmp	d0, #0.0
	fcsel	d12, d2, d0, mi
Lloh1171:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh1172:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Lloh1173:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.337@PAGE
Lloh1174:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.337@PAGEOFF]
Ltmp951:
	str	x1, [sp, #272]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]                  ; 8-byte Folded Spill
Ltmp952:
; %bb.22:
	str	w26, [sp, #200]                 ; 4-byte Folded Spill
	str	w25, [sp, #192]                 ; 4-byte Folded Spill
	cmp	w21, #1
	b.lt	LBB33_36
; %bb.23:
	mov	x19, #0                         ; =0x0
Lloh1175:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh1176:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
Lloh1177:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.254@PAGE
Lloh1178:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.254@PAGEOFF]
Lloh1179:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh1180:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
	stp	x8, x9, [sp, #288]              ; 16-byte Folded Spill
Lloh1181:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.351@PAGE
Lloh1182:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	add	x8, sp, #1552
	add	x21, x8, #16
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
LBB33_24:                               ; =>This Inner Loop Header: Depth=1
Lloh1183:
	adrp	x8, l__unnamed_cfstring_.340@PAGE
Lloh1184:
	add	x8, x8, l__unnamed_cfstring_.340@PAGEOFF
	str	x8, [sp, #720]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp954:
	ldr	x1, [sp, #296]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp955:
; %bb.25:                               ;   in Loop: Header=BB33_24 Depth=1
	mov	x25, x0
	str	x0, [sp, #752]
Lloh1185:
	adrp	x8, l__unnamed_cfstring_.343@PAGE
Lloh1186:
	add	x8, x8, l__unnamed_cfstring_.343@PAGEOFF
	str	x8, [sp, #728]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldur	d0, [x21, #-16]
Ltmp956:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp957:
; %bb.26:                               ;   in Loop: Header=BB33_24 Depth=1
	mov	x26, x0
	str	x0, [sp, #760]
Lloh1187:
	adrp	x8, l__unnamed_cfstring_.346@PAGE
Lloh1188:
	add	x8, x8, l__unnamed_cfstring_.346@PAGEOFF
	str	x8, [sp, #736]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldur	d0, [x21, #-8]
Ltmp958:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp959:
; %bb.27:                               ;   in Loop: Header=BB33_24 Depth=1
	mov	x27, x0
	str	x0, [sp, #768]
Lloh1189:
	adrp	x8, l__unnamed_cfstring_.349@PAGE
Lloh1190:
	add	x8, x8, l__unnamed_cfstring_.349@PAGEOFF
	str	x8, [sp, #744]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [x21], #24
Ltmp960:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp961:
; %bb.28:                               ;   in Loop: Header=BB33_24 Depth=1
	mov	x28, x0
	str	x0, [sp, #776]
Lloh1191:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1192:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Ltmp962:
	add	x2, sp, #752
	add	x3, sp, #720
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp963:
; %bb.29:                               ;   in Loop: Header=BB33_24 Depth=1
Ltmp964:
	mov	x20, x0
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	mov	x1, x24
	mov	x2, x20
	bl	_objc_msgSend
Ltmp965:
; %bb.30:                               ;   in Loop: Header=BB33_24 Depth=1
Ltmp967:
	mov	x0, x20
	bl	_objc_release
Ltmp968:
; %bb.31:                               ;   in Loop: Header=BB33_24 Depth=1
Ltmp969:
	mov	x0, x28
	bl	_objc_release
Ltmp970:
; %bb.32:                               ;   in Loop: Header=BB33_24 Depth=1
Ltmp971:
	mov	x0, x27
	bl	_objc_release
Ltmp972:
; %bb.33:                               ;   in Loop: Header=BB33_24 Depth=1
Ltmp973:
	mov	x0, x26
	bl	_objc_release
Ltmp974:
; %bb.34:                               ;   in Loop: Header=BB33_24 Depth=1
Ltmp975:
	mov	x0, x25
	bl	_objc_release
Ltmp976:
; %bb.35:                               ;   in Loop: Header=BB33_24 Depth=1
	add	x19, x19, #1
	ldr	x8, [sp, #240]                  ; 8-byte Folded Reload
	cmp	x8, x19
	b.ne	LBB33_24
LBB33_36:
Lloh1193:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh1194:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Ltmp977:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]                  ; 8-byte Folded Spill
Ltmp978:
; %bb.37:
Lloh1195:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.254@PAGE
Lloh1196:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.254@PAGEOFF]
	str	x8, [sp, #288]                  ; 8-byte Folded Spill
	ldr	w8, [sp, #280]                  ; 4-byte Folded Reload
	cmp	w8, #1
	b.lt	LBB33_61
; %bb.38:
	mov	x28, #0                         ; =0x0
Lloh1197:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh1198:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
	str	x8, [sp, #296]                  ; 8-byte Folded Spill
Lloh1199:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh1200:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
	add	x8, sp, #912
	add	x23, x8, #16
Lloh1201:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.351@PAGE
Lloh1202:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	stp	x8, x9, [sp, #216]              ; 16-byte Folded Spill
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
LBB33_39:                               ; =>This Inner Loop Header: Depth=1
Lloh1203:
	adrp	x8, l__unnamed_cfstring_.340@PAGE
Lloh1204:
	add	x8, x8, l__unnamed_cfstring_.340@PAGEOFF
	str	x8, [sp, #576]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp980:
	ldr	x1, [sp, #296]                  ; 8-byte Folded Reload
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
Ltmp981:
; %bb.40:                               ;   in Loop: Header=BB33_39 Depth=1
	ldr	x8, [sp, #280]                  ; 8-byte Folded Reload
	str	x8, [sp, #648]
Lloh1205:
	adrp	x8, l__unnamed_cfstring_.354@PAGE
Lloh1206:
	add	x8, x8, l__unnamed_cfstring_.354@PAGEOFF
	str	x8, [sp, #584]
	add	x2, x28, #1
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp982:
	ldr	x1, [sp, #296]                  ; 8-byte Folded Reload
	str	x2, [sp, #264]                  ; 8-byte Folded Spill
                                        ; kill: def $w2 killed $w2 killed $x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]                  ; 8-byte Folded Spill
Ltmp983:
; %bb.41:                               ;   in Loop: Header=BB33_39 Depth=1
	ldr	x8, [sp, #272]                  ; 8-byte Folded Reload
	str	x8, [sp, #656]
Lloh1207:
	adrp	x8, l__unnamed_cfstring_.343@PAGE
Lloh1208:
	add	x8, x8, l__unnamed_cfstring_.343@PAGEOFF
	str	x8, [sp, #592]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldur	d0, [x23, #-16]
Ltmp984:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp985:
; %bb.42:                               ;   in Loop: Header=BB33_39 Depth=1
	mov	x19, x0
	str	x0, [sp, #664]
Lloh1209:
	adrp	x8, l__unnamed_cfstring_.346@PAGE
Lloh1210:
	add	x8, x8, l__unnamed_cfstring_.346@PAGEOFF
	str	x8, [sp, #600]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldur	d0, [x23, #-8]
Ltmp986:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp987:
; %bb.43:                               ;   in Loop: Header=BB33_39 Depth=1
	mov	x22, x0
	str	x0, [sp, #672]
Lloh1211:
	adrp	x8, l__unnamed_cfstring_.349@PAGE
Lloh1212:
	add	x8, x8, l__unnamed_cfstring_.349@PAGEOFF
	str	x8, [sp, #608]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [x23, #16]
Ltmp988:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp989:
; %bb.44:                               ;   in Loop: Header=BB33_39 Depth=1
	mov	x27, x0
	str	x0, [sp, #680]
Lloh1213:
	adrp	x8, l__unnamed_cfstring_.357@PAGE
Lloh1214:
	add	x8, x8, l__unnamed_cfstring_.357@PAGEOFF
	str	x8, [sp, #616]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	w2, [x23]
Ltmp990:
	ldr	x1, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp991:
; %bb.45:                               ;   in Loop: Header=BB33_39 Depth=1
	mov	x25, x0
	str	x0, [sp, #688]
Lloh1215:
	adrp	x8, l__unnamed_cfstring_.360@PAGE
Lloh1216:
	add	x8, x8, l__unnamed_cfstring_.360@PAGEOFF
	str	x8, [sp, #624]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [x23, #8]
Ltmp992:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp993:
; %bb.46:                               ;   in Loop: Header=BB33_39 Depth=1
	mov	x26, x0
	str	x0, [sp, #696]
Lloh1217:
	adrp	x8, l__unnamed_cfstring_.117@PAGE
Lloh1218:
	add	x8, x8, l__unnamed_cfstring_.117@PAGEOFF
	str	x8, [sp, #632]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	add	x8, sp, #848
	add	x8, x8, x28, lsl #2
	ldr	w8, [x8]
	cmp	w8, #0
	cset	w2, ne
Ltmp994:
	ldr	x1, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp995:
; %bb.47:                               ;   in Loop: Header=BB33_39 Depth=1
	mov	x24, x0
	str	x0, [sp, #704]
Lloh1219:
	adrp	x8, l__unnamed_cfstring_.363@PAGE
Lloh1220:
	add	x8, x8, l__unnamed_cfstring_.363@PAGEOFF
	str	x8, [sp, #640]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	add	x8, sp, #784
	add	x8, x8, x28, lsl #2
	ldr	w8, [x8]
	cmp	w8, #0
	cset	w2, ne
Ltmp996:
	ldr	x1, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp997:
; %bb.48:                               ;   in Loop: Header=BB33_39 Depth=1
	mov	x28, x0
	str	x0, [sp, #712]
Lloh1221:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1222:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Ltmp998:
	add	x2, sp, #648
	add	x3, sp, #576
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	mov	w4, #9                          ; =0x9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp999:
; %bb.49:                               ;   in Loop: Header=BB33_39 Depth=1
Ltmp1000:
	mov	x20, x0
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
Ltmp1001:
; %bb.50:                               ;   in Loop: Header=BB33_39 Depth=1
Ltmp1003:
	mov	x0, x20
	bl	_objc_release
Ltmp1004:
; %bb.51:                               ;   in Loop: Header=BB33_39 Depth=1
Ltmp1005:
	mov	x0, x28
	bl	_objc_release
Ltmp1006:
; %bb.52:                               ;   in Loop: Header=BB33_39 Depth=1
Ltmp1007:
	mov	x0, x24
	bl	_objc_release
Ltmp1008:
; %bb.53:                               ;   in Loop: Header=BB33_39 Depth=1
Ltmp1009:
	mov	x0, x26
	bl	_objc_release
Ltmp1010:
; %bb.54:                               ;   in Loop: Header=BB33_39 Depth=1
Ltmp1011:
	mov	x0, x25
	bl	_objc_release
Ltmp1012:
; %bb.55:                               ;   in Loop: Header=BB33_39 Depth=1
Ltmp1013:
	mov	x0, x27
	bl	_objc_release
Ltmp1014:
; %bb.56:                               ;   in Loop: Header=BB33_39 Depth=1
Ltmp1015:
	mov	x0, x22
	bl	_objc_release
Ltmp1016:
; %bb.57:                               ;   in Loop: Header=BB33_39 Depth=1
Ltmp1017:
	mov	x0, x19
	bl	_objc_release
Ltmp1018:
; %bb.58:                               ;   in Loop: Header=BB33_39 Depth=1
Ltmp1019:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1020:
; %bb.59:                               ;   in Loop: Header=BB33_39 Depth=1
Ltmp1021:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1022:
; %bb.60:                               ;   in Loop: Header=BB33_39 Depth=1
	add	x23, x23, #40
	ldr	x9, [sp, #264]                  ; 8-byte Folded Reload
	mov	x28, x9
	ldr	x8, [sp, #232]                  ; 8-byte Folded Reload
	cmp	x8, x9
	b.ne	LBB33_39
LBB33_61:
Lloh1223:
	adrp	x8, l__unnamed_cfstring_.200@PAGE
Lloh1224:
	add	x8, x8, l__unnamed_cfstring_.200@PAGEOFF
Lloh1225:
	adrp	x9, l__unnamed_cfstring_.366@PAGE
Lloh1226:
	add	x9, x9, l__unnamed_cfstring_.366@PAGEOFF
	ldr	w10, [sp, #212]                 ; 4-byte Folded Reload
	cmp	w10, #1
	csel	x8, x9, x8, eq
Lloh1227:
	adrp	x9, l__unnamed_cfstring_.97@PAGE
Lloh1228:
	add	x9, x9, l__unnamed_cfstring_.97@PAGEOFF
	cmp	w10, #2
	csel	x0, x9, x8, eq
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
	bl	_objc_retain
Lloh1229:
	adrp	x8, l__unnamed_cfstring_.299@PAGE
Lloh1230:
	add	x8, x8, l__unnamed_cfstring_.299@PAGEOFF
	str	x8, [sp, #512]
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1023:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	mov.16b	v0, v10
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1024:
; %bb.62:
	mov	x19, x0
	str	x0, [sp, #544]
Lloh1231:
	adrp	x8, l__unnamed_cfstring_.106@PAGE
Lloh1232:
	add	x8, x8, l__unnamed_cfstring_.106@PAGEOFF
	str	x8, [sp, #520]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1233:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh1234:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
Ltmp1025:
	mov	x1, x26
	ldr	w2, [sp, #200]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1026:
; %bb.63:
	mov	x20, x0
	str	x0, [sp, #552]
Lloh1235:
	adrp	x8, l__unnamed_cfstring_.117@PAGE
Lloh1236:
	add	x8, x8, l__unnamed_cfstring_.117@PAGEOFF
	str	x8, [sp, #528]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1027:
	mov	x1, x26
	ldr	w2, [sp, #192]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1028:
; %bb.64:
	mov	x21, x0
Lloh1237:
	adrp	x8, l__unnamed_cfstring_.114@PAGE
Lloh1238:
	add	x8, x8, l__unnamed_cfstring_.114@PAGEOFF
	str	x8, [sp, #536]
	str	x0, [sp, #560]
	ldr	x8, [sp, #256]                  ; 8-byte Folded Reload
	str	x8, [sp, #568]
Lloh1239:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1240:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh1241:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh1242:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp1029:
	add	x2, sp, #544
	add	x3, sp, #512
	str	x1, [sp, #192]                  ; 8-byte Folded Spill
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]                  ; 8-byte Folded Spill
Ltmp1030:
; %bb.65:
Ltmp1032:
	mov	x0, x21
	bl	_objc_release
Ltmp1033:
; %bb.66:
Ltmp1034:
	mov	x0, x20
	bl	_objc_release
Ltmp1035:
; %bb.67:
Ltmp1036:
	mov	x0, x19
	bl	_objc_release
Ltmp1037:
; %bb.68:
Lloh1243:
	adrp	x8, l__unnamed_cfstring_.49@PAGE
Lloh1244:
	add	x8, x8, l__unnamed_cfstring_.49@PAGEOFF
Lloh1245:
	adrp	x9, l__unnamed_cfstring_.46@PAGE
Lloh1246:
	add	x9, x9, l__unnamed_cfstring_.46@PAGEOFF
	ldr	w10, [sp, #188]                 ; 4-byte Folded Reload
	cmp	w10, #1
	csel	x0, x9, x8, eq
	str	x0, [sp, #272]                  ; 8-byte Folded Spill
	bl	_objc_retain
Lloh1247:
	adrp	x8, _gRingLayers@PAGE
Lloh1248:
	ldr	x0, [x8, _gRingLayers@PAGEOFF]
	adrp	x19, _OBJC_SELECTOR_REFERENCES_.368@PAGE
	cbz	x0, LBB33_71
; %bb.69:
	ldr	x1, [x19, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
Ltmp1038:
	bl	_objc_msgSend
Ltmp1039:
; %bb.70:
	mov	x22, x0
	b	LBB33_72
LBB33_71:
	mov	x22, #0                         ; =0x0
LBB33_72:
Lloh1249:
	adrp	x8, _gBlockWindows@PAGE
Lloh1250:
	ldr	x0, [x8, _gBlockWindows@PAGEOFF]
	cbz	x0, LBB33_75
; %bb.73:
	ldr	x1, [x19, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
Ltmp1041:
	bl	_objc_msgSend
Ltmp1042:
; %bb.74:
	str	x0, [sp, #232]                  ; 8-byte Folded Spill
	b	LBB33_76
LBB33_75:
	str	xzr, [sp, #232]                 ; 8-byte Folded Spill
LBB33_76:
Lloh1251:
	adrp	x8, _gBlockerShownCount@PAGE
Lloh1252:
	ldrsw	x8, [x8, _gBlockerShownCount@PAGEOFF]
	str	x8, [sp, #280]                  ; 8-byte Folded Spill
	adrp	x21, _gWin@PAGE
	ldr	x0, [x21, _gWin@PAGEOFF]
	adrp	x20, _OBJC_SELECTOR_REFERENCES_.372@PAGE
	cbz	x0, LBB33_81
; %bb.77:
	mov	x23, x22
Lloh1253:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.370@PAGE
Lloh1254:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
	mov	w22, #1                         ; =0x1
Ltmp1044:
	bl	_objc_msgSend
Ltmp1045:
; %bb.78:
	mov	x19, x0
	ldr	x0, [x21, _gWin@PAGEOFF]
	ldr	x1, [x20, _OBJC_SELECTOR_REFERENCES_.372@PAGEOFF]
Ltmp1046:
	mov	x22, x19
	bl	_objc_msgSend
Ltmp1047:
; %bb.79:
	str	w0, [sp, #216]                  ; 4-byte Folded Spill
LBB33_80:
	mov	x22, x23
	b	LBB33_82
LBB33_81:
	str	wzr, [sp, #216]                 ; 4-byte Folded Spill
	mov	w19, #1                         ; =0x1
LBB33_82:
Lloh1255:
	adrp	x8, _gRoot@PAGE
Lloh1256:
	ldr	x0, [x8, _gRoot@PAGEOFF]
	str	w19, [sp, #224]                 ; 4-byte Folded Spill
	cbz	x0, LBB33_87
; %bb.83:
	ldr	x1, [x20, _OBJC_SELECTOR_REFERENCES_.372@PAGEOFF]
Ltmp1049:
	bl	_objc_msgSend
Ltmp1050:
; %bb.84:
	str	w0, [sp, #200]                  ; 4-byte Folded Spill
	b	LBB33_88
LBB33_85:
Ltmp1051:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB33_309
; %bb.86:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB33_87:
	str	wzr, [sp, #200]                 ; 4-byte Folded Spill
LBB33_88:
Lloh1257:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.373@PAGE
Lloh1258:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.373@PAGEOFF]
Lloh1259:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.375@PAGE
Lloh1260:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.375@PAGEOFF]
Ltmp1052:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1053:
; %bb.89:
	mov	x28, x0
Lloh1261:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.377@PAGE
Lloh1262:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
Ltmp1054:
Lloh1263:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh1264:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh1265:
	adrp	x3, l__unnamed_cfstring_.68@PAGE
Lloh1266:
	add	x3, x3, l__unnamed_cfstring_.68@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1055:
; %bb.90:
Ltmp1056:
Lloh1267:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh1268:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
Lloh1269:
	adrp	x3, l__unnamed_cfstring_.173@PAGE
Lloh1270:
	add	x3, x3, l__unnamed_cfstring_.173@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1057:
; %bb.91:
Ltmp1058:
Lloh1271:
	adrp	x2, l__unnamed_cfstring_.179@PAGE
Lloh1272:
	add	x2, x2, l__unnamed_cfstring_.179@PAGEOFF
Lloh1273:
	adrp	x3, l__unnamed_cfstring_.176@PAGE
Lloh1274:
	add	x3, x3, l__unnamed_cfstring_.176@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1059:
; %bb.92:
Ltmp1060:
Lloh1275:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh1276:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh1277:
	adrp	x3, l__unnamed_cfstring_.182@PAGE
Lloh1278:
	add	x3, x3, l__unnamed_cfstring_.182@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1061:
; %bb.93:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1279:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1280:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1281:
	ldr	w8, [x8]
	cmp	w8, #0
Lloh1282:
	adrp	x8, _g_inj_ready@GOTPAGE
Lloh1283:
	ldr	x8, [x8, _g_inj_ready@GOTPAGEOFF]
Lloh1284:
	ldr	w8, [x8]
	ccmp	w8, #0, #4, ne
	cset	w2, ne
Ltmp1062:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1063:
; %bb.94:
Ltmp1064:
	mov	x19, x0
Lloh1285:
	adrp	x3, l__unnamed_cfstring_.185@PAGE
Lloh1286:
	add	x3, x3, l__unnamed_cfstring_.185@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1065:
; %bb.95:
Ltmp1066:
	mov	x0, x19
	bl	_objc_release
Ltmp1067:
; %bb.96:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1287:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh1288:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
Ltmp1068:
	ldr	w8, [sp, #184]                  ; 4-byte Folded Reload
	and	w2, w8, #0x1
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1069:
; %bb.97:
Ltmp1070:
	mov	x19, x0
Lloh1289:
	adrp	x3, l__unnamed_cfstring_.188@PAGE
Lloh1290:
	add	x3, x3, l__unnamed_cfstring_.188@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1071:
; %bb.98:
Ltmp1072:
	mov	x0, x19
	bl	_objc_release
Ltmp1073:
; %bb.99:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1074:
	ldr	w8, [sp, #180]                  ; 4-byte Folded Reload
	and	w2, w8, #0x1
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1075:
; %bb.100:
Ltmp1076:
	mov	x19, x0
Lloh1291:
	adrp	x3, l__unnamed_cfstring_.191@PAGE
Lloh1292:
	add	x3, x3, l__unnamed_cfstring_.191@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1077:
; %bb.101:
Ltmp1078:
	mov	x0, x19
	bl	_objc_release
Ltmp1079:
; %bb.102:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1080:
	ldr	w8, [sp, #176]                  ; 4-byte Folded Reload
	and	w2, w8, #0x1
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1081:
; %bb.103:
Ltmp1082:
	mov	x19, x0
Lloh1293:
	adrp	x3, l__unnamed_cfstring_.194@PAGE
Lloh1294:
	add	x3, x3, l__unnamed_cfstring_.194@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1083:
; %bb.104:
Ltmp1084:
	mov	x0, x19
	bl	_objc_release
Ltmp1085:
; %bb.105:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1086:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1087:
; %bb.106:
Ltmp1088:
	mov	x19, x0
Lloh1295:
	adrp	x3, l__unnamed_cfstring_.206@PAGE
Lloh1296:
	add	x3, x3, l__unnamed_cfstring_.206@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1089:
; %bb.107:
Ltmp1090:
	mov	x0, x19
	bl	_objc_release
Ltmp1091:
; %bb.108:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1092:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1093:
; %bb.109:
Ltmp1094:
	mov	x19, x0
Lloh1297:
	adrp	x3, l__unnamed_cfstring_.210@PAGE
Lloh1298:
	add	x3, x3, l__unnamed_cfstring_.210@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1095:
; %bb.110:
Ltmp1096:
	mov	x0, x19
	bl	_objc_release
Ltmp1097:
; %bb.111:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1098:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	mov.16b	v0, v15
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1099:
; %bb.112:
Ltmp1100:
	mov	x19, x0
Lloh1299:
	adrp	x3, l__unnamed_cfstring_.215@PAGE
Lloh1300:
	add	x3, x3, l__unnamed_cfstring_.215@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1101:
; %bb.113:
Ltmp1102:
	mov	x0, x19
	bl	_objc_release
Ltmp1103:
; %bb.114:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1104:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	mov.16b	v0, v13
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1105:
; %bb.115:
Ltmp1106:
	mov	x19, x0
Lloh1301:
	adrp	x3, l__unnamed_cfstring_.220@PAGE
Lloh1302:
	add	x3, x3, l__unnamed_cfstring_.220@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1107:
; %bb.116:
Ltmp1108:
	mov	x0, x19
	bl	_objc_release
Ltmp1109:
; %bb.117:
Ltmp1110:
Lloh1303:
	adrp	x3, l__unnamed_cfstring_.197@PAGE
Lloh1304:
	add	x3, x3, l__unnamed_cfstring_.197@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	ldr	x2, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1111:
; %bb.118:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	w8, [sp, #212]                  ; 4-byte Folded Reload
	cmp	w8, #0
	cset	w2, ne
Ltmp1112:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1113:
; %bb.119:
Ltmp1114:
	mov	x19, x0
Lloh1305:
	adrp	x3, l__unnamed_cfstring_.203@PAGE
Lloh1306:
	add	x3, x3, l__unnamed_cfstring_.203@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1115:
; %bb.120:
Ltmp1116:
	mov	x0, x19
	bl	_objc_release
Ltmp1117:
; %bb.121:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1118:
	ldr	w8, [sp, #172]                  ; 4-byte Folded Reload
	and	w2, w8, #0x1
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1119:
; %bb.122:
Ltmp1120:
	mov	x19, x0
Lloh1307:
	adrp	x3, l__unnamed_cfstring_.97@PAGE
Lloh1308:
	add	x3, x3, l__unnamed_cfstring_.97@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1121:
; %bb.123:
Ltmp1122:
	mov	x0, x19
	bl	_objc_release
Ltmp1123:
; %bb.124:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1124:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	mov.16b	v0, v14
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1125:
; %bb.125:
Ltmp1126:
	mov	x19, x0
Lloh1309:
	adrp	x3, l__unnamed_cfstring_.223@PAGE
Lloh1310:
	add	x3, x3, l__unnamed_cfstring_.223@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1127:
; %bb.126:
Ltmp1128:
	mov	x0, x19
	bl	_objc_release
Ltmp1129:
; %bb.127:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1130:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	mov.16b	v0, v12
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1131:
; %bb.128:
Ltmp1132:
	mov	x19, x0
Lloh1311:
	adrp	x3, l__unnamed_cfstring_.228@PAGE
Lloh1312:
	add	x3, x3, l__unnamed_cfstring_.228@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1133:
; %bb.129:
Ltmp1134:
	mov	x0, x19
	bl	_objc_release
Ltmp1135:
; %bb.130:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	fcvtzs	x2, d11
Lloh1313:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.125@PAGE
Lloh1314:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.125@PAGEOFF]
Ltmp1136:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1137:
; %bb.131:
Ltmp1138:
	mov	x19, x0
Lloh1315:
	adrp	x3, l__unnamed_cfstring_.231@PAGE
Lloh1316:
	add	x3, x3, l__unnamed_cfstring_.231@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1139:
; %bb.132:
Ltmp1140:
	mov	x0, x19
	bl	_objc_release
Ltmp1141:
; %bb.133:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #160]                  ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1142:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1143:
; %bb.134:
Ltmp1144:
	mov	x19, x0
Lloh1317:
	adrp	x3, l__unnamed_cfstring_.234@PAGE
Lloh1318:
	add	x3, x3, l__unnamed_cfstring_.234@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1145:
; %bb.135:
Ltmp1146:
	mov	x0, x19
	bl	_objc_release
Ltmp1147:
; %bb.136:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #152]                  ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1148:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1149:
; %bb.137:
Ltmp1150:
	mov	x19, x0
Lloh1319:
	adrp	x3, l__unnamed_cfstring_.380@PAGE
Lloh1320:
	add	x3, x3, l__unnamed_cfstring_.380@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1151:
; %bb.138:
Ltmp1152:
	mov	x0, x19
	bl	_objc_release
Ltmp1153:
; %bb.139:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1154:
	mov	x1, x26
	ldr	w2, [sp, #148]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1155:
; %bb.140:
Ltmp1156:
	mov	x19, x0
Lloh1321:
	adrp	x3, l__unnamed_cfstring_.237@PAGE
Lloh1322:
	add	x3, x3, l__unnamed_cfstring_.237@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1157:
; %bb.141:
Ltmp1158:
	mov	x0, x19
	bl	_objc_release
Ltmp1159:
; %bb.142:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	adrp	x8, _gWindowShown@PAGE
	ldrb	w2, [x8, _gWindowShown@PAGEOFF]
Ltmp1160:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1161:
; %bb.143:
Ltmp1162:
	mov	x19, x0
Lloh1323:
	adrp	x3, l__unnamed_cfstring_.240@PAGE
Lloh1324:
	add	x3, x3, l__unnamed_cfstring_.240@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1163:
; %bb.144:
Ltmp1164:
	mov	x0, x19
	bl	_objc_release
Ltmp1165:
; %bb.145:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	x8, [x21, _gWin@PAGEOFF]
	cmp	x8, #0
	cset	w2, ne
Ltmp1166:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1167:
; %bb.146:
Ltmp1168:
	mov	x19, x0
Lloh1325:
	adrp	x3, l__unnamed_cfstring_.243@PAGE
Lloh1326:
	add	x3, x3, l__unnamed_cfstring_.243@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1169:
; %bb.147:
Ltmp1170:
	mov	x0, x19
	bl	_objc_release
Ltmp1171:
; %bb.148:
Ltmp1172:
Lloh1327:
	adrp	x2, l__unnamed_cfstring_.249@PAGE
Lloh1328:
	add	x2, x2, l__unnamed_cfstring_.249@PAGEOFF
Lloh1329:
	adrp	x3, l__unnamed_cfstring_.246@PAGE
Lloh1330:
	add	x3, x3, l__unnamed_cfstring_.246@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1173:
; %bb.149:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1331:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh1332:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh1333:
	ldr	d9, [x8]
	fmov	d0, #12.00000000
	fadd	d8, d9, d0
Ltmp1174:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1175:
; %bb.150:
Ltmp1176:
	mov	x19, x0
Lloh1334:
	adrp	x3, l__unnamed_cfstring_.252@PAGE
Lloh1335:
	add	x3, x3, l__unnamed_cfstring_.252@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1177:
; %bb.151:
Ltmp1178:
	mov	x0, x19
	bl	_objc_release
Ltmp1179:
; %bb.152:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	fmov	d0, #5.00000000
	fadd	d0, d9, d0
Ltmp1180:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1181:
; %bb.153:
Ltmp1182:
	mov	x19, x0
Lloh1336:
	adrp	x3, l__unnamed_cfstring_.257@PAGE
Lloh1337:
	add	x3, x3, l__unnamed_cfstring_.257@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1183:
; %bb.154:
Ltmp1184:
	mov	x0, x19
	bl	_objc_release
Ltmp1185:
; %bb.155:
Ltmp1186:
Lloh1338:
	adrp	x3, l__unnamed_cfstring_.260@PAGE
Lloh1339:
	add	x3, x3, l__unnamed_cfstring_.260@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	ldr	x2, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1187:
; %bb.156:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1188:
	mov	x1, x26
	ldr	w2, [sp, #208]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1189:
; %bb.157:
Ltmp1190:
	mov	x19, x0
Lloh1340:
	adrp	x3, l__unnamed_cfstring_.263@PAGE
Lloh1341:
	add	x3, x3, l__unnamed_cfstring_.263@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1191:
; %bb.158:
Ltmp1192:
	mov	x0, x19
	bl	_objc_release
Ltmp1193:
; %bb.159:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1194:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1195:
; %bb.160:
Ltmp1196:
	mov	x19, x0
Lloh1342:
	adrp	x3, l__unnamed_cfstring_.266@PAGE
Lloh1343:
	add	x3, x3, l__unnamed_cfstring_.266@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1197:
; %bb.161:
Ltmp1198:
	mov	x0, x19
	bl	_objc_release
Ltmp1199:
; %bb.162:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1200:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1201:
; %bb.163:
Ltmp1202:
	mov	x19, x0
Lloh1344:
	adrp	x3, l__unnamed_cfstring_.269@PAGE
Lloh1345:
	add	x3, x3, l__unnamed_cfstring_.269@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1203:
; %bb.164:
Ltmp1204:
	mov	x0, x19
	bl	_objc_release
Ltmp1205:
; %bb.165:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1206:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1207:
; %bb.166:
Ltmp1208:
	mov	x19, x0
Lloh1346:
	adrp	x3, l__unnamed_cfstring_.272@PAGE
Lloh1347:
	add	x3, x3, l__unnamed_cfstring_.272@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1209:
; %bb.167:
Ltmp1210:
	mov	x0, x19
	bl	_objc_release
Ltmp1211:
; %bb.168:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1212:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1213:
; %bb.169:
Ltmp1214:
	mov	x19, x0
Lloh1348:
	adrp	x3, l__unnamed_cfstring_.275@PAGE
Lloh1349:
	add	x3, x3, l__unnamed_cfstring_.275@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1215:
; %bb.170:
Ltmp1216:
	mov	x0, x19
	bl	_objc_release
Ltmp1217:
; %bb.171:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	w8, [sp, #108]                  ; 4-byte Folded Reload
	cmp	w8, #0
	cset	w2, ne
Ltmp1218:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1219:
; %bb.172:
Ltmp1220:
	mov	x19, x0
Lloh1350:
	adrp	x3, l__unnamed_cfstring_.278@PAGE
Lloh1351:
	add	x3, x3, l__unnamed_cfstring_.278@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1221:
; %bb.173:
Ltmp1222:
	mov	x0, x19
	bl	_objc_release
Ltmp1223:
; %bb.174:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #96]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1224:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1225:
; %bb.175:
Ltmp1226:
	mov	x19, x0
Lloh1352:
	adrp	x3, l__unnamed_cfstring_.281@PAGE
Lloh1353:
	add	x3, x3, l__unnamed_cfstring_.281@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1227:
; %bb.176:
Ltmp1228:
	mov	x0, x19
	bl	_objc_release
Ltmp1229:
; %bb.177:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #88]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1230:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1231:
; %bb.178:
Ltmp1232:
	mov	x19, x0
Lloh1354:
	adrp	x3, l__unnamed_cfstring_.284@PAGE
Lloh1355:
	add	x3, x3, l__unnamed_cfstring_.284@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1233:
; %bb.179:
Ltmp1234:
	mov	x0, x19
	bl	_objc_release
Ltmp1235:
; %bb.180:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #80]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1236:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1237:
; %bb.181:
Ltmp1238:
	mov	x19, x0
Lloh1356:
	adrp	x3, l__unnamed_cfstring_.287@PAGE
Lloh1357:
	add	x3, x3, l__unnamed_cfstring_.287@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1239:
; %bb.182:
Ltmp1240:
	mov	x0, x19
	bl	_objc_release
Ltmp1241:
; %bb.183:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #72]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1242:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1243:
; %bb.184:
Ltmp1244:
	mov	x19, x0
Lloh1358:
	adrp	x3, l__unnamed_cfstring_.290@PAGE
Lloh1359:
	add	x3, x3, l__unnamed_cfstring_.290@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1245:
; %bb.185:
Ltmp1246:
	mov	x0, x19
	bl	_objc_release
Ltmp1247:
; %bb.186:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #64]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1248:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1249:
; %bb.187:
Ltmp1250:
	mov	x19, x0
Lloh1360:
	adrp	x3, l__unnamed_cfstring_.383@PAGE
Lloh1361:
	add	x3, x3, l__unnamed_cfstring_.383@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1251:
; %bb.188:
Ltmp1252:
	mov	x0, x19
	bl	_objc_release
Ltmp1253:
; %bb.189:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #56]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1254:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1255:
; %bb.190:
Ltmp1256:
	mov	x19, x0
Lloh1362:
	adrp	x3, l__unnamed_cfstring_.386@PAGE
Lloh1363:
	add	x3, x3, l__unnamed_cfstring_.386@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1257:
; %bb.191:
Ltmp1258:
	mov	x0, x19
	bl	_objc_release
Ltmp1259:
; %bb.192:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1364:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.388@PAGE
Lloh1365:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.388@PAGEOFF]
Ltmp1260:
	mov	x1, x23
	ldr	x2, [sp, #232]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1261:
; %bb.193:
Ltmp1262:
	mov	x19, x0
Lloh1366:
	adrp	x3, l__unnamed_cfstring_.391@PAGE
Lloh1367:
	add	x3, x3, l__unnamed_cfstring_.391@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1263:
; %bb.194:
Ltmp1264:
	mov	x0, x19
	bl	_objc_release
Ltmp1265:
; %bb.195:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1266:
	mov	x1, x23
	ldr	x2, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1267:
; %bb.196:
Ltmp1268:
	mov	x19, x0
Lloh1368:
	adrp	x3, l__unnamed_cfstring_.394@PAGE
Lloh1369:
	add	x3, x3, l__unnamed_cfstring_.394@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1269:
; %bb.197:
Ltmp1270:
	mov	x0, x19
	bl	_objc_release
Ltmp1271:
; %bb.198:
Ltmp1272:
Lloh1370:
	adrp	x2, l__unnamed_cfstring_.397@PAGE
Lloh1371:
	add	x2, x2, l__unnamed_cfstring_.397@PAGEOFF
Lloh1372:
	adrp	x3, l__unnamed_cfstring_.400@PAGE
Lloh1373:
	add	x3, x3, l__unnamed_cfstring_.400@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1273:
; %bb.199:
Ltmp1274:
Lloh1374:
	adrp	x2, l__unnamed_cfstring_.403@PAGE
Lloh1375:
	add	x2, x2, l__unnamed_cfstring_.403@PAGEOFF
Lloh1376:
	adrp	x3, l__unnamed_cfstring_.406@PAGE
Lloh1377:
	add	x3, x3, l__unnamed_cfstring_.406@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1275:
; %bb.200:
Ltmp1276:
Lloh1378:
	adrp	x2, l__unnamed_cfstring_.409@PAGE
Lloh1379:
	add	x2, x2, l__unnamed_cfstring_.409@PAGEOFF
Lloh1380:
	adrp	x3, l__unnamed_cfstring_.412@PAGE
Lloh1381:
	add	x3, x3, l__unnamed_cfstring_.412@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1277:
; %bb.201:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1278:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1279:
; %bb.202:
Ltmp1280:
	mov	x19, x0
Lloh1382:
	adrp	x3, l__unnamed_cfstring_.415@PAGE
Lloh1383:
	add	x3, x3, l__unnamed_cfstring_.415@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1281:
; %bb.203:
Ltmp1282:
	mov	x0, x19
	bl	_objc_release
Ltmp1283:
; %bb.204:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	w8, [sp, #212]                  ; 4-byte Folded Reload
	cmp	w8, #1
	cset	w8, eq
	ldr	x9, [sp, #280]                  ; 8-byte Folded Reload
	cmp	w9, #0
	ldr	w9, [sp, #204]                  ; 4-byte Folded Reload
	bic	w8, w8, w9
	csel	w2, wzr, w8, le
Ltmp1284:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1285:
; %bb.205:
Ltmp1286:
	mov	x19, x0
Lloh1384:
	adrp	x3, l__unnamed_cfstring_.418@PAGE
Lloh1385:
	add	x3, x3, l__unnamed_cfstring_.418@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1287:
; %bb.206:
	ldr	w8, [sp, #212]                  ; 4-byte Folded Reload
	cmp	w8, #1
	cset	w21, eq
Ltmp1288:
	mov	x0, x19
	bl	_objc_release
Ltmp1289:
; %bb.207:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1290:
	mov	x1, x26
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1291:
; %bb.208:
Ltmp1292:
	mov	x19, x0
Lloh1386:
	adrp	x3, l__unnamed_cfstring_.421@PAGE
Lloh1387:
	add	x3, x3, l__unnamed_cfstring_.421@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1293:
; %bb.209:
Ltmp1294:
	mov	x0, x19
	bl	_objc_release
Ltmp1295:
; %bb.210:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #48]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1296:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1297:
; %bb.211:
Ltmp1298:
	mov	x19, x0
Lloh1388:
	adrp	x3, l__unnamed_cfstring_.424@PAGE
Lloh1389:
	add	x3, x3, l__unnamed_cfstring_.424@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1299:
; %bb.212:
Ltmp1300:
	mov	x0, x19
	bl	_objc_release
Ltmp1301:
; %bb.213:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #40]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1302:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1303:
; %bb.214:
Ltmp1304:
	mov	x19, x0
Lloh1390:
	adrp	x3, l__unnamed_cfstring_.427@PAGE
Lloh1391:
	add	x3, x3, l__unnamed_cfstring_.427@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1305:
; %bb.215:
Ltmp1306:
	mov	x0, x19
	bl	_objc_release
Ltmp1307:
; %bb.216:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #32]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1308:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1309:
; %bb.217:
Ltmp1310:
	mov	x19, x0
Lloh1392:
	adrp	x3, l__unnamed_cfstring_.430@PAGE
Lloh1393:
	add	x3, x3, l__unnamed_cfstring_.430@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1311:
; %bb.218:
Ltmp1312:
	mov	x0, x19
	bl	_objc_release
Ltmp1313:
; %bb.219:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #24]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1314:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1315:
; %bb.220:
Ltmp1316:
	mov	x19, x0
Lloh1394:
	adrp	x3, l__unnamed_cfstring_.433@PAGE
Lloh1395:
	add	x3, x3, l__unnamed_cfstring_.433@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1317:
; %bb.221:
Ltmp1318:
	mov	x0, x19
	bl	_objc_release
Ltmp1319:
; %bb.222:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #16]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1320:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1321:
; %bb.223:
Ltmp1322:
	mov	x19, x0
Lloh1396:
	adrp	x3, l__unnamed_cfstring_.436@PAGE
Lloh1397:
	add	x3, x3, l__unnamed_cfstring_.436@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1323:
; %bb.224:
Ltmp1324:
	mov	x0, x19
	bl	_objc_release
Ltmp1325:
; %bb.225:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	adrp	x8, _gSendEventInstalled@PAGE
	ldrb	w2, [x8, _gSendEventInstalled@PAGEOFF]
Ltmp1326:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1327:
; %bb.226:
Ltmp1328:
	mov	x19, x0
Lloh1398:
	adrp	x3, l__unnamed_cfstring_.439@PAGE
Lloh1399:
	add	x3, x3, l__unnamed_cfstring_.439@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1329:
; %bb.227:
Ltmp1330:
	mov	x0, x19
	bl	_objc_release
Ltmp1331:
; %bb.228:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1400:
	adrp	x8, _gSendEventActive@PAGE
Lloh1401:
	add	x8, x8, _gSendEventActive@PAGEOFF
	ldar	w8, [x8]
	cmp	w8, #0
	cset	w2, ne
Ltmp1332:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1333:
; %bb.229:
Ltmp1334:
	mov	x19, x0
Lloh1402:
	adrp	x3, l__unnamed_cfstring_.442@PAGE
Lloh1403:
	add	x3, x3, l__unnamed_cfstring_.442@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1335:
; %bb.230:
Ltmp1336:
	mov	x0, x19
	bl	_objc_release
Ltmp1337:
; %bb.231:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	adrp	x8, _gSendEventConfirmed@PAGE
	ldrb	w2, [x8, _gSendEventConfirmed@PAGEOFF]
Ltmp1338:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1339:
; %bb.232:
Ltmp1340:
	mov	x19, x0
Lloh1404:
	adrp	x3, l__unnamed_cfstring_.445@PAGE
Lloh1405:
	add	x3, x3, l__unnamed_cfstring_.445@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1341:
; %bb.233:
Ltmp1342:
	mov	x0, x19
	bl	_objc_release
Ltmp1343:
; %bb.234:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1344:
	mov	x1, x24
	ldr	w2, [sp, #224]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1345:
; %bb.235:
Ltmp1346:
	mov	x19, x0
Lloh1406:
	adrp	x3, l__unnamed_cfstring_.448@PAGE
Lloh1407:
	add	x3, x3, l__unnamed_cfstring_.448@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1347:
; %bb.236:
Ltmp1348:
	mov	x0, x19
	bl	_objc_release
Ltmp1349:
; %bb.237:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1350:
	mov	x1, x24
	ldr	w2, [sp, #216]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1351:
; %bb.238:
Ltmp1352:
	mov	x19, x0
Lloh1408:
	adrp	x3, l__unnamed_cfstring_.451@PAGE
Lloh1409:
	add	x3, x3, l__unnamed_cfstring_.451@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1353:
; %bb.239:
Ltmp1354:
	mov	x0, x19
	bl	_objc_release
Ltmp1355:
; %bb.240:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1356:
	mov	x1, x24
	ldr	w2, [sp, #200]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1357:
; %bb.241:
Ltmp1358:
	mov	x19, x0
Lloh1410:
	adrp	x3, l__unnamed_cfstring_.454@PAGE
Lloh1411:
	add	x3, x3, l__unnamed_cfstring_.454@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1359:
; %bb.242:
Ltmp1360:
	mov	x0, x19
	bl	_objc_release
Ltmp1361:
; %bb.243:
Ltmp1362:
Lloh1412:
	adrp	x3, l__unnamed_cfstring_.80@PAGE
Lloh1413:
	add	x3, x3, l__unnamed_cfstring_.80@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	ldr	x2, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1363:
; %bb.244:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1364:
	mov	x1, x26
	ldr	x2, [sp, #240]                  ; 8-byte Folded Reload
                                        ; kill: def $w2 killed $w2 killed $x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1365:
; %bb.245:
Ltmp1366:
	mov	x19, x0
Lloh1414:
	adrp	x3, l__unnamed_cfstring_.293@PAGE
Lloh1415:
	add	x3, x3, l__unnamed_cfstring_.293@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1367:
; %bb.246:
Ltmp1368:
	mov	x0, x19
	bl	_objc_release
Ltmp1369:
; %bb.247:
Ltmp1370:
Lloh1416:
	adrp	x3, l__unnamed_cfstring_.296@PAGE
Lloh1417:
	add	x3, x3, l__unnamed_cfstring_.296@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	ldr	x2, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1371:
; %bb.248:
Ltmp1372:
Lloh1418:
	adrp	x3, l__unnamed_cfstring_.306@PAGE
Lloh1419:
	add	x3, x3, l__unnamed_cfstring_.306@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	ldr	x2, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1373:
; %bb.249:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1374:
	ldr	w8, [sp, #204]                  ; 4-byte Folded Reload
	and	w2, w8, #0x1
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1375:
; %bb.250:
Ltmp1376:
	mov	x19, x0
Lloh1420:
	adrp	x3, l__unnamed_cfstring_.309@PAGE
Lloh1421:
	add	x3, x3, l__unnamed_cfstring_.309@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1377:
; %bb.251:
Ltmp1378:
	mov	x0, x19
	bl	_objc_release
Ltmp1379:
; %bb.252:
Lloh1422:
	adrp	x8, _gLastError@PAGE
Lloh1423:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh1424:
	adrp	x9, l__unnamed_cfstring_.457@PAGE
Lloh1425:
	add	x9, x9, l__unnamed_cfstring_.457@PAGEOFF
	cmp	x8, #0
	csel	x2, x9, x8, eq
Ltmp1380:
Lloh1426:
	adrp	x3, l__unnamed_cfstring_.312@PAGE
Lloh1427:
	add	x3, x3, l__unnamed_cfstring_.312@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1381:
; %bb.253:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1382:
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1383:
; %bb.254:
Ltmp1384:
	mov	x19, x0
Lloh1428:
	adrp	x3, l__unnamed_cfstring_.315@PAGE
Lloh1429:
	add	x3, x3, l__unnamed_cfstring_.315@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1385:
; %bb.255:
Ltmp1386:
	mov	x0, x19
	bl	_objc_release
Ltmp1387:
; %bb.256:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	adrp	x8, _gRingBroken@PAGE
	ldrb	w2, [x8, _gRingBroken@PAGEOFF]
Ltmp1388:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1389:
; %bb.257:
Ltmp1390:
	mov	x19, x0
Lloh1430:
	adrp	x3, l__unnamed_cfstring_.318@PAGE
Lloh1431:
	add	x3, x3, l__unnamed_cfstring_.318@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1391:
; %bb.258:
Ltmp1392:
	mov	x0, x19
	bl	_objc_release
Ltmp1393:
; %bb.259:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	adrp	x8, _gTimerStarted@PAGE
	ldrb	w2, [x8, _gTimerStarted@PAGEOFF]
Ltmp1394:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1395:
; %bb.260:
Ltmp1396:
	mov	x19, x0
Lloh1432:
	adrp	x3, l__unnamed_cfstring_.321@PAGE
Lloh1433:
	add	x3, x3, l__unnamed_cfstring_.321@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1397:
; %bb.261:
Ltmp1398:
	mov	x0, x19
	bl	_objc_release
Ltmp1399:
; %bb.262:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	adrp	x8, _gScriptOwned@PAGE
	ldrb	w2, [x8, _gScriptOwned@PAGEOFF]
Ltmp1400:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1401:
; %bb.263:
Ltmp1402:
	mov	x19, x0
Lloh1434:
	adrp	x3, l__unnamed_cfstring_.460@PAGE
Lloh1435:
	add	x3, x3, l__unnamed_cfstring_.460@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1403:
; %bb.264:
Ltmp1404:
	mov	x0, x19
	bl	_objc_release
Ltmp1405:
; %bb.265:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	adrp	x8, _gPrimitiveRecording@PAGE
	ldrb	w2, [x8, _gPrimitiveRecording@PAGEOFF]
Ltmp1406:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1407:
; %bb.266:
Ltmp1408:
	mov	x19, x0
Lloh1436:
	adrp	x3, l__unnamed_cfstring_.463@PAGE
Lloh1437:
	add	x3, x3, l__unnamed_cfstring_.463@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1409:
; %bb.267:
Ltmp1410:
	mov	x0, x19
	bl	_objc_release
Ltmp1411:
; %bb.268:
Ltmp1412:
Lloh1438:
	adrp	x2, l__unnamed_cfstring_.466@PAGE
Lloh1439:
	add	x2, x2, l__unnamed_cfstring_.466@PAGEOFF
Lloh1440:
	adrp	x3, l__unnamed_cfstring_.469@PAGE
Lloh1441:
	add	x3, x3, l__unnamed_cfstring_.469@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1413:
; %bb.269:
Lloh1442:
	adrp	x8, l__unnamed_cfstring_.472@PAGE
Lloh1443:
	add	x8, x8, l__unnamed_cfstring_.472@PAGEOFF
	str	x8, [sp, #384]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1444:
	adrp	x8, _gDetectRawDevice@PAGE
Lloh1445:
	ldr	w2, [x8, _gDetectRawDevice@PAGEOFF]
Ltmp1414:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1415:
; %bb.270:
	mov	x22, x0
	str	x0, [sp, #448]
Lloh1446:
	adrp	x8, l__unnamed_cfstring_.475@PAGE
Lloh1447:
	add	x8, x8, l__unnamed_cfstring_.475@PAGEOFF
	str	x8, [sp, #392]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1448:
	adrp	x8, _gDetectRawUI@PAGE
Lloh1449:
	ldr	w2, [x8, _gDetectRawUI@PAGEOFF]
Ltmp1416:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1417:
; %bb.271:
	mov	x19, x0
	str	x0, [sp, #456]
Lloh1450:
	adrp	x8, l__unnamed_cfstring_.478@PAGE
Lloh1451:
	add	x8, x8, l__unnamed_cfstring_.478@PAGEOFF
	str	x8, [sp, #400]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1452:
	adrp	x8, _gDetectRawScene@PAGE
Lloh1453:
	ldr	w2, [x8, _gDetectRawScene@PAGEOFF]
Ltmp1418:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1419:
; %bb.272:
	mov	x21, x0
	str	x0, [sp, #464]
Lloh1454:
	adrp	x8, l__unnamed_cfstring_.203@PAGE
Lloh1455:
	add	x8, x8, l__unnamed_cfstring_.203@PAGEOFF
	str	x8, [sp, #408]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1456:
	adrp	x8, _gDetectRawActive@PAGE
Lloh1457:
	ldr	w2, [x8, _gDetectRawActive@PAGEOFF]
Ltmp1420:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1421:
; %bb.273:
	mov	x23, x0
	str	x0, [sp, #472]
Lloh1458:
	adrp	x8, l__unnamed_cfstring_.481@PAGE
Lloh1459:
	add	x8, x8, l__unnamed_cfstring_.481@PAGEOFF
	str	x8, [sp, #416]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1460:
	adrp	x8, _gDetectRawFBS@PAGE
Lloh1461:
	ldr	w2, [x8, _gDetectRawFBS@PAGEOFF]
Ltmp1422:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1423:
; %bb.274:
	mov	x24, x0
	str	x0, [sp, #480]
Lloh1462:
	adrp	x8, l__unnamed_cfstring_.263@PAGE
Lloh1463:
	add	x8, x8, l__unnamed_cfstring_.263@PAGEOFF
	str	x8, [sp, #424]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1464:
	adrp	x8, _gDetectedRotation@PAGE
Lloh1465:
	ldr	w2, [x8, _gDetectedRotation@PAGEOFF]
Ltmp1424:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1425:
; %bb.275:
	mov	x25, x0
Lloh1466:
	adrp	x8, l__unnamed_cfstring_.327@PAGE
Lloh1467:
	add	x8, x8, l__unnamed_cfstring_.327@PAGEOFF
Lloh1468:
	adrp	x9, _gRotationSource@PAGE
Lloh1469:
	ldr	x9, [x9, _gRotationSource@PAGEOFF]
Lloh1470:
	adrp	x10, l__unnamed_cfstring_.19@PAGE
Lloh1471:
	add	x10, x10, l__unnamed_cfstring_.19@PAGEOFF
	cmp	x9, #0
	csel	x9, x10, x9, eq
	stp	x0, x9, [sp, #488]
Lloh1472:
	adrp	x9, l__unnamed_cfstring_.330@PAGE
Lloh1473:
	add	x9, x9, l__unnamed_cfstring_.330@PAGEOFF
	stp	x8, x9, [sp, #432]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1426:
	mov	x1, x26
	ldr	w2, [sp, #208]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1427:
; %bb.276:
	mov	x26, x0
	str	x0, [sp, #504]
Lloh1474:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1475:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Ltmp1428:
	add	x2, sp, #448
	add	x3, sp, #384
	ldr	x1, [sp, #192]                  ; 8-byte Folded Reload
	mov	w4, #8                          ; =0x8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1429:
; %bb.277:
Ltmp1430:
	mov	x27, x0
Lloh1476:
	adrp	x3, l__unnamed_cfstring_.324@PAGE
Lloh1477:
	add	x3, x3, l__unnamed_cfstring_.324@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x27
	bl	_objc_msgSend
Ltmp1431:
; %bb.278:
Ltmp1446:
	mov	x0, x27
	bl	_objc_release
Ltmp1447:
; %bb.279:
Ltmp1448:
	mov	x0, x26
	bl	_objc_release
Ltmp1449:
; %bb.280:
Ltmp1450:
	mov	x0, x25
	bl	_objc_release
Ltmp1451:
; %bb.281:
Ltmp1452:
	mov	x0, x24
	bl	_objc_release
Ltmp1453:
; %bb.282:
Ltmp1454:
	mov	x0, x23
	bl	_objc_release
Ltmp1455:
; %bb.283:
Ltmp1456:
	mov	x0, x21
	bl	_objc_release
Ltmp1457:
; %bb.284:
Ltmp1458:
	mov	x0, x19
	bl	_objc_release
Ltmp1459:
; %bb.285:
Ltmp1460:
	mov	x0, x22
	bl	_objc_release
Ltmp1461:
; %bb.286:
Ltmp1462:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1463:
; %bb.287:
Ltmp1464:
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1465:
; %bb.288:
Ltmp1466:
	ldr	x0, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1467:
; %bb.289:
Ltmp1468:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1469:
; %bb.290:
Ltmp1470:
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1471:
LBB33_291:
	ldur	x8, [x29, #-160]
Lloh1478:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1479:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1480:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB33_293
; %bb.292:
	mov	x0, x28
	add	sp, sp, #3840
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
	tbz	x16, #62, Ltmp2584
	brk	#0xc471
Ltmp2584:
	b	_objc_autoreleaseReturnValue
LBB33_293:
	bl	___stack_chk_fail
LBB33_294:
Ltmp1043:
	b	LBB33_299
LBB33_295:
Ltmp1040:
	b	LBB33_299
LBB33_296:
Ltmp979:
	b	LBB33_299
LBB33_297:
Ltmp953:
	b	LBB33_299
LBB33_298:
Ltmp950:
LBB33_299:
	mov	x19, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
	b	LBB33_309
LBB33_300:
Ltmp1048:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB33_309
; %bb.301:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
	str	wzr, [sp, #216]                 ; 4-byte Folded Spill
	mov	x19, x22
	b	LBB33_80
LBB33_302:
Ltmp947:
	b	LBB33_308
LBB33_303:
Ltmp942:
	mov	x19, x0
	cbnz	w1, LBB33_309
	b	LBB33_319
LBB33_304:
Ltmp1031:
	b	LBB33_308
LBB33_305:
Ltmp966:
	b	LBB33_308
LBB33_306:
Ltmp1432:
	b	LBB33_308
LBB33_307:
Ltmp1002:
LBB33_308:
	mov	x19, x0
LBB33_309:
	cmp	w1, #1
	b.ne	LBB33_319
; %bb.310:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1481:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh1482:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
Lloh1483:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1484:
	ldr	x9, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1485:
	adrp	x10, l__unnamed_cfstring_.173@PAGE
Lloh1486:
	add	x10, x10, l__unnamed_cfstring_.173@PAGEOFF
	stp	x8, x10, [sp, #304]
Lloh1487:
	adrp	x8, l__unnamed_cfstring_@PAGE
Lloh1488:
	add	x8, x8, l__unnamed_cfstring_@PAGEOFF
Lloh1489:
	adrp	x10, l__unnamed_cfstring_.182@PAGE
Lloh1490:
	add	x10, x10, l__unnamed_cfstring_.182@PAGEOFF
	stp	x9, x8, [sp, #344]
Lloh1491:
	adrp	x8, ___kCFBooleanTrue@GOTPAGE
Lloh1492:
	ldr	x8, [x8, ___kCFBooleanTrue@GOTPAGEOFF]
	str	x8, [sp, #360]
Lloh1493:
	adrp	x8, l__unnamed_cfstring_.71@PAGE
Lloh1494:
	add	x8, x8, l__unnamed_cfstring_.71@PAGEOFF
	stp	x10, x8, [sp, #320]
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1495:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh1496:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp1433:
	str	x19, [sp]
Lloh1497:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh1498:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1434:
; %bb.311:
	mov	x20, x0
	str	x0, [sp, #368]
Lloh1499:
	adrp	x8, l__unnamed_cfstring_.312@PAGE
Lloh1500:
	add	x8, x8, l__unnamed_cfstring_.312@PAGEOFF
	str	x8, [sp, #336]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp1435:
	str	x19, [sp]
Lloh1501:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh1502:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1436:
; %bb.312:
	mov	x21, x0
	str	x0, [sp, #376]
Lloh1503:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1504:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh1505:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh1506:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp1437:
	add	x2, sp, #344
	add	x3, sp, #304
	mov	w4, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1438:
; %bb.313:
Ltmp1440:
	mov	x28, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1441:
; %bb.314:
Ltmp1442:
	mov	x0, x20
	bl	_objc_release
Ltmp1443:
; %bb.315:
Ltmp1444:
	mov	x0, x19
	bl	_objc_release
Ltmp1445:
; %bb.316:
	bl	_objc_end_catch
	b	LBB33_291
LBB33_317:
Ltmp1439:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB33_319
LBB33_318:
Ltmp1472:
	mov	x19, x0
LBB33_319:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1010, Lloh1011, Lloh1012
	.loh AdrpLdrGotLdr	Lloh1016, Lloh1017, Lloh1018
	.loh AdrpLdrGotLdr	Lloh1013, Lloh1014, Lloh1015
	.loh AdrpLdr	Lloh1155, Lloh1156
	.loh AdrpAdrp	Lloh1153, Lloh1155
	.loh AdrpLdr	Lloh1153, Lloh1154
	.loh AdrpAdd	Lloh1151, Lloh1152
	.loh AdrpAdd	Lloh1149, Lloh1150
	.loh AdrpAdd	Lloh1147, Lloh1148
	.loh AdrpAdd	Lloh1145, Lloh1146
	.loh AdrpAdd	Lloh1143, Lloh1144
	.loh AdrpAdd	Lloh1141, Lloh1142
	.loh AdrpAdd	Lloh1139, Lloh1140
	.loh AdrpAdd	Lloh1137, Lloh1138
	.loh AdrpAdd	Lloh1135, Lloh1136
	.loh AdrpAdd	Lloh1133, Lloh1134
	.loh AdrpAdd	Lloh1131, Lloh1132
	.loh AdrpAdd	Lloh1129, Lloh1130
	.loh AdrpLdrGot	Lloh1127, Lloh1128
	.loh AdrpAdd	Lloh1125, Lloh1126
	.loh AdrpAdd	Lloh1123, Lloh1124
	.loh AdrpAdd	Lloh1121, Lloh1122
	.loh AdrpAdd	Lloh1119, Lloh1120
	.loh AdrpAdd	Lloh1117, Lloh1118
	.loh AdrpAdd	Lloh1115, Lloh1116
	.loh AdrpAdd	Lloh1113, Lloh1114
	.loh AdrpAdd	Lloh1111, Lloh1112
	.loh AdrpAdd	Lloh1109, Lloh1110
	.loh AdrpAdd	Lloh1107, Lloh1108
	.loh AdrpAdd	Lloh1105, Lloh1106
	.loh AdrpAdd	Lloh1103, Lloh1104
	.loh AdrpAdd	Lloh1101, Lloh1102
	.loh AdrpAdd	Lloh1099, Lloh1100
	.loh AdrpLdr	Lloh1097, Lloh1098
	.loh AdrpLdrGotLdr	Lloh1094, Lloh1095, Lloh1096
	.loh AdrpAdd	Lloh1092, Lloh1093
	.loh AdrpAdd	Lloh1090, Lloh1091
	.loh AdrpAdd	Lloh1088, Lloh1089
	.loh AdrpAdd	Lloh1086, Lloh1087
	.loh AdrpAdd	Lloh1084, Lloh1085
	.loh AdrpAdd	Lloh1082, Lloh1083
	.loh AdrpAdd	Lloh1080, Lloh1081
	.loh AdrpAdd	Lloh1078, Lloh1079
	.loh AdrpAdd	Lloh1076, Lloh1077
	.loh AdrpAdd	Lloh1074, Lloh1075
	.loh AdrpAdd	Lloh1072, Lloh1073
	.loh AdrpAdd	Lloh1070, Lloh1071
	.loh AdrpAdd	Lloh1068, Lloh1069
	.loh AdrpAdd	Lloh1066, Lloh1067
	.loh AdrpAdd	Lloh1064, Lloh1065
	.loh AdrpAdd	Lloh1062, Lloh1063
	.loh AdrpAdd	Lloh1060, Lloh1061
	.loh AdrpAdd	Lloh1058, Lloh1059
	.loh AdrpAdd	Lloh1056, Lloh1057
	.loh AdrpAdd	Lloh1054, Lloh1055
	.loh AdrpAdd	Lloh1052, Lloh1053
	.loh AdrpAdd	Lloh1050, Lloh1051
	.loh AdrpLdrGot	Lloh1048, Lloh1049
	.loh AdrpAdd	Lloh1046, Lloh1047
	.loh AdrpAdd	Lloh1044, Lloh1045
	.loh AdrpAdd	Lloh1042, Lloh1043
	.loh AdrpLdrGotLdr	Lloh1039, Lloh1040, Lloh1041
	.loh AdrpAdd	Lloh1037, Lloh1038
	.loh AdrpLdrGot	Lloh1035, Lloh1036
	.loh AdrpAdd	Lloh1033, Lloh1034
	.loh AdrpAdd	Lloh1031, Lloh1032
	.loh AdrpAdd	Lloh1029, Lloh1030
	.loh AdrpAdd	Lloh1027, Lloh1028
	.loh AdrpAdd	Lloh1025, Lloh1026
	.loh AdrpLdr	Lloh1023, Lloh1024
	.loh AdrpLdrGot	Lloh1021, Lloh1022
	.loh AdrpAdd	Lloh1019, Lloh1020
	.loh AdrpAdd	Lloh1157, Lloh1158
	.loh AdrpAdd	Lloh1159, Lloh1160
	.loh AdrpAdd	Lloh1161, Lloh1162
	.loh AdrpLdr	Lloh1163, Lloh1164
	.loh AdrpAdd	Lloh1165, Lloh1166
	.loh AdrpAdd	Lloh1169, Lloh1170
	.loh AdrpLdr	Lloh1167, Lloh1168
	.loh AdrpLdr	Lloh1173, Lloh1174
	.loh AdrpAdrp	Lloh1171, Lloh1173
	.loh AdrpLdr	Lloh1171, Lloh1172
	.loh AdrpLdr	Lloh1181, Lloh1182
	.loh AdrpLdr	Lloh1179, Lloh1180
	.loh AdrpAdrp	Lloh1177, Lloh1179
	.loh AdrpLdr	Lloh1177, Lloh1178
	.loh AdrpAdrp	Lloh1175, Lloh1177
	.loh AdrpLdr	Lloh1175, Lloh1176
	.loh AdrpAdd	Lloh1183, Lloh1184
	.loh AdrpAdd	Lloh1185, Lloh1186
	.loh AdrpAdd	Lloh1187, Lloh1188
	.loh AdrpAdd	Lloh1189, Lloh1190
	.loh AdrpLdr	Lloh1191, Lloh1192
	.loh AdrpLdr	Lloh1193, Lloh1194
	.loh AdrpLdr	Lloh1195, Lloh1196
	.loh AdrpLdr	Lloh1201, Lloh1202
	.loh AdrpLdr	Lloh1199, Lloh1200
	.loh AdrpLdr	Lloh1197, Lloh1198
	.loh AdrpAdd	Lloh1203, Lloh1204
	.loh AdrpAdd	Lloh1205, Lloh1206
	.loh AdrpAdd	Lloh1207, Lloh1208
	.loh AdrpAdd	Lloh1209, Lloh1210
	.loh AdrpAdd	Lloh1211, Lloh1212
	.loh AdrpAdd	Lloh1213, Lloh1214
	.loh AdrpAdd	Lloh1215, Lloh1216
	.loh AdrpAdd	Lloh1217, Lloh1218
	.loh AdrpAdd	Lloh1219, Lloh1220
	.loh AdrpLdr	Lloh1221, Lloh1222
	.loh AdrpAdd	Lloh1229, Lloh1230
	.loh AdrpAdd	Lloh1227, Lloh1228
	.loh AdrpAdd	Lloh1225, Lloh1226
	.loh AdrpAdd	Lloh1223, Lloh1224
	.loh AdrpLdr	Lloh1233, Lloh1234
	.loh AdrpAdd	Lloh1231, Lloh1232
	.loh AdrpAdd	Lloh1235, Lloh1236
	.loh AdrpLdr	Lloh1241, Lloh1242
	.loh AdrpAdrp	Lloh1239, Lloh1241
	.loh AdrpLdr	Lloh1239, Lloh1240
	.loh AdrpAdd	Lloh1237, Lloh1238
	.loh AdrpLdr	Lloh1247, Lloh1248
	.loh AdrpAdd	Lloh1245, Lloh1246
	.loh AdrpAdd	Lloh1243, Lloh1244
	.loh AdrpLdr	Lloh1249, Lloh1250
	.loh AdrpLdr	Lloh1251, Lloh1252
	.loh AdrpLdr	Lloh1253, Lloh1254
	.loh AdrpLdr	Lloh1255, Lloh1256
	.loh AdrpLdr	Lloh1259, Lloh1260
	.loh AdrpAdrp	Lloh1257, Lloh1259
	.loh AdrpLdr	Lloh1257, Lloh1258
	.loh AdrpAdd	Lloh1265, Lloh1266
	.loh AdrpLdrGot	Lloh1263, Lloh1264
	.loh AdrpLdr	Lloh1261, Lloh1262
	.loh AdrpAdd	Lloh1269, Lloh1270
	.loh AdrpAdd	Lloh1267, Lloh1268
	.loh AdrpAdd	Lloh1273, Lloh1274
	.loh AdrpAdd	Lloh1271, Lloh1272
	.loh AdrpAdd	Lloh1277, Lloh1278
	.loh AdrpLdrGot	Lloh1275, Lloh1276
	.loh AdrpLdrGotLdr	Lloh1282, Lloh1283, Lloh1284
	.loh AdrpLdrGotLdr	Lloh1279, Lloh1280, Lloh1281
	.loh AdrpAdd	Lloh1285, Lloh1286
	.loh AdrpLdr	Lloh1287, Lloh1288
	.loh AdrpAdd	Lloh1289, Lloh1290
	.loh AdrpAdd	Lloh1291, Lloh1292
	.loh AdrpAdd	Lloh1293, Lloh1294
	.loh AdrpAdd	Lloh1295, Lloh1296
	.loh AdrpAdd	Lloh1297, Lloh1298
	.loh AdrpAdd	Lloh1299, Lloh1300
	.loh AdrpAdd	Lloh1301, Lloh1302
	.loh AdrpAdd	Lloh1303, Lloh1304
	.loh AdrpAdd	Lloh1305, Lloh1306
	.loh AdrpAdd	Lloh1307, Lloh1308
	.loh AdrpAdd	Lloh1309, Lloh1310
	.loh AdrpAdd	Lloh1311, Lloh1312
	.loh AdrpLdr	Lloh1313, Lloh1314
	.loh AdrpAdd	Lloh1315, Lloh1316
	.loh AdrpAdd	Lloh1317, Lloh1318
	.loh AdrpAdd	Lloh1319, Lloh1320
	.loh AdrpAdd	Lloh1321, Lloh1322
	.loh AdrpAdd	Lloh1323, Lloh1324
	.loh AdrpAdd	Lloh1325, Lloh1326
	.loh AdrpAdd	Lloh1329, Lloh1330
	.loh AdrpAdd	Lloh1327, Lloh1328
	.loh AdrpLdrGotLdr	Lloh1331, Lloh1332, Lloh1333
	.loh AdrpAdd	Lloh1334, Lloh1335
	.loh AdrpAdd	Lloh1336, Lloh1337
	.loh AdrpAdd	Lloh1338, Lloh1339
	.loh AdrpAdd	Lloh1340, Lloh1341
	.loh AdrpAdd	Lloh1342, Lloh1343
	.loh AdrpAdd	Lloh1344, Lloh1345
	.loh AdrpAdd	Lloh1346, Lloh1347
	.loh AdrpAdd	Lloh1348, Lloh1349
	.loh AdrpAdd	Lloh1350, Lloh1351
	.loh AdrpAdd	Lloh1352, Lloh1353
	.loh AdrpAdd	Lloh1354, Lloh1355
	.loh AdrpAdd	Lloh1356, Lloh1357
	.loh AdrpAdd	Lloh1358, Lloh1359
	.loh AdrpAdd	Lloh1360, Lloh1361
	.loh AdrpAdd	Lloh1362, Lloh1363
	.loh AdrpLdr	Lloh1364, Lloh1365
	.loh AdrpAdd	Lloh1366, Lloh1367
	.loh AdrpAdd	Lloh1368, Lloh1369
	.loh AdrpAdd	Lloh1372, Lloh1373
	.loh AdrpAdd	Lloh1370, Lloh1371
	.loh AdrpAdd	Lloh1376, Lloh1377
	.loh AdrpAdd	Lloh1374, Lloh1375
	.loh AdrpAdd	Lloh1380, Lloh1381
	.loh AdrpAdd	Lloh1378, Lloh1379
	.loh AdrpAdd	Lloh1382, Lloh1383
	.loh AdrpAdd	Lloh1384, Lloh1385
	.loh AdrpAdd	Lloh1386, Lloh1387
	.loh AdrpAdd	Lloh1388, Lloh1389
	.loh AdrpAdd	Lloh1390, Lloh1391
	.loh AdrpAdd	Lloh1392, Lloh1393
	.loh AdrpAdd	Lloh1394, Lloh1395
	.loh AdrpAdd	Lloh1396, Lloh1397
	.loh AdrpAdd	Lloh1398, Lloh1399
	.loh AdrpAdd	Lloh1400, Lloh1401
	.loh AdrpAdd	Lloh1402, Lloh1403
	.loh AdrpAdd	Lloh1404, Lloh1405
	.loh AdrpAdd	Lloh1406, Lloh1407
	.loh AdrpAdd	Lloh1408, Lloh1409
	.loh AdrpAdd	Lloh1410, Lloh1411
	.loh AdrpAdd	Lloh1412, Lloh1413
	.loh AdrpAdd	Lloh1414, Lloh1415
	.loh AdrpAdd	Lloh1416, Lloh1417
	.loh AdrpAdd	Lloh1418, Lloh1419
	.loh AdrpAdd	Lloh1420, Lloh1421
	.loh AdrpAdd	Lloh1426, Lloh1427
	.loh AdrpAdd	Lloh1424, Lloh1425
	.loh AdrpLdr	Lloh1422, Lloh1423
	.loh AdrpAdd	Lloh1428, Lloh1429
	.loh AdrpAdd	Lloh1430, Lloh1431
	.loh AdrpAdd	Lloh1432, Lloh1433
	.loh AdrpAdd	Lloh1434, Lloh1435
	.loh AdrpAdd	Lloh1436, Lloh1437
	.loh AdrpAdd	Lloh1440, Lloh1441
	.loh AdrpAdd	Lloh1438, Lloh1439
	.loh AdrpLdr	Lloh1444, Lloh1445
	.loh AdrpAdd	Lloh1442, Lloh1443
	.loh AdrpLdr	Lloh1448, Lloh1449
	.loh AdrpAdd	Lloh1446, Lloh1447
	.loh AdrpLdr	Lloh1452, Lloh1453
	.loh AdrpAdd	Lloh1450, Lloh1451
	.loh AdrpLdr	Lloh1456, Lloh1457
	.loh AdrpAdd	Lloh1454, Lloh1455
	.loh AdrpLdr	Lloh1460, Lloh1461
	.loh AdrpAdd	Lloh1458, Lloh1459
	.loh AdrpLdr	Lloh1464, Lloh1465
	.loh AdrpAdd	Lloh1462, Lloh1463
	.loh AdrpAdd	Lloh1472, Lloh1473
	.loh AdrpAdd	Lloh1470, Lloh1471
	.loh AdrpLdr	Lloh1468, Lloh1469
	.loh AdrpAdd	Lloh1466, Lloh1467
	.loh AdrpLdr	Lloh1474, Lloh1475
	.loh AdrpAdd	Lloh1476, Lloh1477
	.loh AdrpLdrGotLdr	Lloh1478, Lloh1479, Lloh1480
	.loh AdrpAdd	Lloh1497, Lloh1498
	.loh AdrpLdr	Lloh1495, Lloh1496
	.loh AdrpAdd	Lloh1493, Lloh1494
	.loh AdrpLdrGot	Lloh1491, Lloh1492
	.loh AdrpAdd	Lloh1489, Lloh1490
	.loh AdrpAdd	Lloh1487, Lloh1488
	.loh AdrpAdd	Lloh1485, Lloh1486
	.loh AdrpLdrGot	Lloh1483, Lloh1484
	.loh AdrpAdd	Lloh1481, Lloh1482
	.loh AdrpAdd	Lloh1501, Lloh1502
	.loh AdrpAdd	Lloh1499, Lloh1500
	.loh AdrpLdr	Lloh1505, Lloh1506
	.loh AdrpAdrp	Lloh1503, Lloh1505
	.loh AdrpLdr	Lloh1503, Lloh1504
Lfunc_end24:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table33:
Lexception24:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase24-Lttbaseref24
Lttbaseref24:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end24-Lcst_begin24
Lcst_begin24:
	.uleb128 Ltmp932-Lfunc_begin24          ; >> Call Site 1 <<
	.uleb128 Ltmp933-Ltmp932                ;   Call between Ltmp932 and Ltmp933
	.uleb128 Ltmp942-Lfunc_begin24          ;     jumps to Ltmp942
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp933-Lfunc_begin24          ; >> Call Site 2 <<
	.uleb128 Ltmp922-Ltmp933                ;   Call between Ltmp933 and Ltmp922
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp922-Lfunc_begin24          ; >> Call Site 3 <<
	.uleb128 Ltmp931-Ltmp922                ;   Call between Ltmp922 and Ltmp931
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp934-Lfunc_begin24          ; >> Call Site 4 <<
	.uleb128 Ltmp941-Ltmp934                ;   Call between Ltmp934 and Ltmp941
	.uleb128 Ltmp942-Lfunc_begin24          ;     jumps to Ltmp942
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp943-Lfunc_begin24          ; >> Call Site 5 <<
	.uleb128 Ltmp946-Ltmp943                ;   Call between Ltmp943 and Ltmp946
	.uleb128 Ltmp947-Lfunc_begin24          ;     jumps to Ltmp947
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp948-Lfunc_begin24          ; >> Call Site 6 <<
	.uleb128 Ltmp949-Ltmp948                ;   Call between Ltmp948 and Ltmp949
	.uleb128 Ltmp950-Lfunc_begin24          ;     jumps to Ltmp950
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp951-Lfunc_begin24          ; >> Call Site 7 <<
	.uleb128 Ltmp952-Ltmp951                ;   Call between Ltmp951 and Ltmp952
	.uleb128 Ltmp953-Lfunc_begin24          ;     jumps to Ltmp953
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp954-Lfunc_begin24          ; >> Call Site 8 <<
	.uleb128 Ltmp965-Ltmp954                ;   Call between Ltmp954 and Ltmp965
	.uleb128 Ltmp966-Lfunc_begin24          ;     jumps to Ltmp966
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp967-Lfunc_begin24          ; >> Call Site 9 <<
	.uleb128 Ltmp976-Ltmp967                ;   Call between Ltmp967 and Ltmp976
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp977-Lfunc_begin24          ; >> Call Site 10 <<
	.uleb128 Ltmp978-Ltmp977                ;   Call between Ltmp977 and Ltmp978
	.uleb128 Ltmp979-Lfunc_begin24          ;     jumps to Ltmp979
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp980-Lfunc_begin24          ; >> Call Site 11 <<
	.uleb128 Ltmp1001-Ltmp980               ;   Call between Ltmp980 and Ltmp1001
	.uleb128 Ltmp1002-Lfunc_begin24         ;     jumps to Ltmp1002
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1003-Lfunc_begin24         ; >> Call Site 12 <<
	.uleb128 Ltmp1022-Ltmp1003              ;   Call between Ltmp1003 and Ltmp1022
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1022-Lfunc_begin24         ; >> Call Site 13 <<
	.uleb128 Ltmp1023-Ltmp1022              ;   Call between Ltmp1022 and Ltmp1023
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1023-Lfunc_begin24         ; >> Call Site 14 <<
	.uleb128 Ltmp1030-Ltmp1023              ;   Call between Ltmp1023 and Ltmp1030
	.uleb128 Ltmp1031-Lfunc_begin24         ;     jumps to Ltmp1031
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1032-Lfunc_begin24         ; >> Call Site 15 <<
	.uleb128 Ltmp1037-Ltmp1032              ;   Call between Ltmp1032 and Ltmp1037
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1037-Lfunc_begin24         ; >> Call Site 16 <<
	.uleb128 Ltmp1038-Ltmp1037              ;   Call between Ltmp1037 and Ltmp1038
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1038-Lfunc_begin24         ; >> Call Site 17 <<
	.uleb128 Ltmp1039-Ltmp1038              ;   Call between Ltmp1038 and Ltmp1039
	.uleb128 Ltmp1040-Lfunc_begin24         ;     jumps to Ltmp1040
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1041-Lfunc_begin24         ; >> Call Site 18 <<
	.uleb128 Ltmp1042-Ltmp1041              ;   Call between Ltmp1041 and Ltmp1042
	.uleb128 Ltmp1043-Lfunc_begin24         ;     jumps to Ltmp1043
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1044-Lfunc_begin24         ; >> Call Site 19 <<
	.uleb128 Ltmp1047-Ltmp1044              ;   Call between Ltmp1044 and Ltmp1047
	.uleb128 Ltmp1048-Lfunc_begin24         ;     jumps to Ltmp1048
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1049-Lfunc_begin24         ; >> Call Site 20 <<
	.uleb128 Ltmp1050-Ltmp1049              ;   Call between Ltmp1049 and Ltmp1050
	.uleb128 Ltmp1051-Lfunc_begin24         ;     jumps to Ltmp1051
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1050-Lfunc_begin24         ; >> Call Site 21 <<
	.uleb128 Ltmp1052-Ltmp1050              ;   Call between Ltmp1050 and Ltmp1052
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1052-Lfunc_begin24         ; >> Call Site 22 <<
	.uleb128 Ltmp1065-Ltmp1052              ;   Call between Ltmp1052 and Ltmp1065
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1066-Lfunc_begin24         ; >> Call Site 23 <<
	.uleb128 Ltmp1067-Ltmp1066              ;   Call between Ltmp1066 and Ltmp1067
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1068-Lfunc_begin24         ; >> Call Site 24 <<
	.uleb128 Ltmp1071-Ltmp1068              ;   Call between Ltmp1068 and Ltmp1071
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1072-Lfunc_begin24         ; >> Call Site 25 <<
	.uleb128 Ltmp1073-Ltmp1072              ;   Call between Ltmp1072 and Ltmp1073
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1074-Lfunc_begin24         ; >> Call Site 26 <<
	.uleb128 Ltmp1077-Ltmp1074              ;   Call between Ltmp1074 and Ltmp1077
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1078-Lfunc_begin24         ; >> Call Site 27 <<
	.uleb128 Ltmp1079-Ltmp1078              ;   Call between Ltmp1078 and Ltmp1079
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1080-Lfunc_begin24         ; >> Call Site 28 <<
	.uleb128 Ltmp1083-Ltmp1080              ;   Call between Ltmp1080 and Ltmp1083
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1084-Lfunc_begin24         ; >> Call Site 29 <<
	.uleb128 Ltmp1085-Ltmp1084              ;   Call between Ltmp1084 and Ltmp1085
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1086-Lfunc_begin24         ; >> Call Site 30 <<
	.uleb128 Ltmp1089-Ltmp1086              ;   Call between Ltmp1086 and Ltmp1089
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1090-Lfunc_begin24         ; >> Call Site 31 <<
	.uleb128 Ltmp1091-Ltmp1090              ;   Call between Ltmp1090 and Ltmp1091
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1092-Lfunc_begin24         ; >> Call Site 32 <<
	.uleb128 Ltmp1095-Ltmp1092              ;   Call between Ltmp1092 and Ltmp1095
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1096-Lfunc_begin24         ; >> Call Site 33 <<
	.uleb128 Ltmp1097-Ltmp1096              ;   Call between Ltmp1096 and Ltmp1097
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1098-Lfunc_begin24         ; >> Call Site 34 <<
	.uleb128 Ltmp1101-Ltmp1098              ;   Call between Ltmp1098 and Ltmp1101
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1102-Lfunc_begin24         ; >> Call Site 35 <<
	.uleb128 Ltmp1103-Ltmp1102              ;   Call between Ltmp1102 and Ltmp1103
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1104-Lfunc_begin24         ; >> Call Site 36 <<
	.uleb128 Ltmp1107-Ltmp1104              ;   Call between Ltmp1104 and Ltmp1107
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1108-Lfunc_begin24         ; >> Call Site 37 <<
	.uleb128 Ltmp1109-Ltmp1108              ;   Call between Ltmp1108 and Ltmp1109
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1110-Lfunc_begin24         ; >> Call Site 38 <<
	.uleb128 Ltmp1115-Ltmp1110              ;   Call between Ltmp1110 and Ltmp1115
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1116-Lfunc_begin24         ; >> Call Site 39 <<
	.uleb128 Ltmp1117-Ltmp1116              ;   Call between Ltmp1116 and Ltmp1117
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1118-Lfunc_begin24         ; >> Call Site 40 <<
	.uleb128 Ltmp1121-Ltmp1118              ;   Call between Ltmp1118 and Ltmp1121
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1122-Lfunc_begin24         ; >> Call Site 41 <<
	.uleb128 Ltmp1123-Ltmp1122              ;   Call between Ltmp1122 and Ltmp1123
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1124-Lfunc_begin24         ; >> Call Site 42 <<
	.uleb128 Ltmp1127-Ltmp1124              ;   Call between Ltmp1124 and Ltmp1127
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1128-Lfunc_begin24         ; >> Call Site 43 <<
	.uleb128 Ltmp1129-Ltmp1128              ;   Call between Ltmp1128 and Ltmp1129
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1130-Lfunc_begin24         ; >> Call Site 44 <<
	.uleb128 Ltmp1133-Ltmp1130              ;   Call between Ltmp1130 and Ltmp1133
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1134-Lfunc_begin24         ; >> Call Site 45 <<
	.uleb128 Ltmp1135-Ltmp1134              ;   Call between Ltmp1134 and Ltmp1135
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1136-Lfunc_begin24         ; >> Call Site 46 <<
	.uleb128 Ltmp1139-Ltmp1136              ;   Call between Ltmp1136 and Ltmp1139
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1140-Lfunc_begin24         ; >> Call Site 47 <<
	.uleb128 Ltmp1141-Ltmp1140              ;   Call between Ltmp1140 and Ltmp1141
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1142-Lfunc_begin24         ; >> Call Site 48 <<
	.uleb128 Ltmp1145-Ltmp1142              ;   Call between Ltmp1142 and Ltmp1145
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1146-Lfunc_begin24         ; >> Call Site 49 <<
	.uleb128 Ltmp1147-Ltmp1146              ;   Call between Ltmp1146 and Ltmp1147
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1148-Lfunc_begin24         ; >> Call Site 50 <<
	.uleb128 Ltmp1151-Ltmp1148              ;   Call between Ltmp1148 and Ltmp1151
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1152-Lfunc_begin24         ; >> Call Site 51 <<
	.uleb128 Ltmp1153-Ltmp1152              ;   Call between Ltmp1152 and Ltmp1153
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1154-Lfunc_begin24         ; >> Call Site 52 <<
	.uleb128 Ltmp1157-Ltmp1154              ;   Call between Ltmp1154 and Ltmp1157
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1158-Lfunc_begin24         ; >> Call Site 53 <<
	.uleb128 Ltmp1159-Ltmp1158              ;   Call between Ltmp1158 and Ltmp1159
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1160-Lfunc_begin24         ; >> Call Site 54 <<
	.uleb128 Ltmp1163-Ltmp1160              ;   Call between Ltmp1160 and Ltmp1163
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1164-Lfunc_begin24         ; >> Call Site 55 <<
	.uleb128 Ltmp1165-Ltmp1164              ;   Call between Ltmp1164 and Ltmp1165
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1166-Lfunc_begin24         ; >> Call Site 56 <<
	.uleb128 Ltmp1169-Ltmp1166              ;   Call between Ltmp1166 and Ltmp1169
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1170-Lfunc_begin24         ; >> Call Site 57 <<
	.uleb128 Ltmp1171-Ltmp1170              ;   Call between Ltmp1170 and Ltmp1171
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1172-Lfunc_begin24         ; >> Call Site 58 <<
	.uleb128 Ltmp1177-Ltmp1172              ;   Call between Ltmp1172 and Ltmp1177
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1178-Lfunc_begin24         ; >> Call Site 59 <<
	.uleb128 Ltmp1179-Ltmp1178              ;   Call between Ltmp1178 and Ltmp1179
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1180-Lfunc_begin24         ; >> Call Site 60 <<
	.uleb128 Ltmp1183-Ltmp1180              ;   Call between Ltmp1180 and Ltmp1183
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1184-Lfunc_begin24         ; >> Call Site 61 <<
	.uleb128 Ltmp1185-Ltmp1184              ;   Call between Ltmp1184 and Ltmp1185
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1186-Lfunc_begin24         ; >> Call Site 62 <<
	.uleb128 Ltmp1191-Ltmp1186              ;   Call between Ltmp1186 and Ltmp1191
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1192-Lfunc_begin24         ; >> Call Site 63 <<
	.uleb128 Ltmp1193-Ltmp1192              ;   Call between Ltmp1192 and Ltmp1193
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1194-Lfunc_begin24         ; >> Call Site 64 <<
	.uleb128 Ltmp1197-Ltmp1194              ;   Call between Ltmp1194 and Ltmp1197
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1198-Lfunc_begin24         ; >> Call Site 65 <<
	.uleb128 Ltmp1199-Ltmp1198              ;   Call between Ltmp1198 and Ltmp1199
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1200-Lfunc_begin24         ; >> Call Site 66 <<
	.uleb128 Ltmp1203-Ltmp1200              ;   Call between Ltmp1200 and Ltmp1203
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1204-Lfunc_begin24         ; >> Call Site 67 <<
	.uleb128 Ltmp1205-Ltmp1204              ;   Call between Ltmp1204 and Ltmp1205
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1206-Lfunc_begin24         ; >> Call Site 68 <<
	.uleb128 Ltmp1209-Ltmp1206              ;   Call between Ltmp1206 and Ltmp1209
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1210-Lfunc_begin24         ; >> Call Site 69 <<
	.uleb128 Ltmp1211-Ltmp1210              ;   Call between Ltmp1210 and Ltmp1211
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1212-Lfunc_begin24         ; >> Call Site 70 <<
	.uleb128 Ltmp1215-Ltmp1212              ;   Call between Ltmp1212 and Ltmp1215
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1216-Lfunc_begin24         ; >> Call Site 71 <<
	.uleb128 Ltmp1217-Ltmp1216              ;   Call between Ltmp1216 and Ltmp1217
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1218-Lfunc_begin24         ; >> Call Site 72 <<
	.uleb128 Ltmp1221-Ltmp1218              ;   Call between Ltmp1218 and Ltmp1221
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1222-Lfunc_begin24         ; >> Call Site 73 <<
	.uleb128 Ltmp1223-Ltmp1222              ;   Call between Ltmp1222 and Ltmp1223
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1224-Lfunc_begin24         ; >> Call Site 74 <<
	.uleb128 Ltmp1227-Ltmp1224              ;   Call between Ltmp1224 and Ltmp1227
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1228-Lfunc_begin24         ; >> Call Site 75 <<
	.uleb128 Ltmp1229-Ltmp1228              ;   Call between Ltmp1228 and Ltmp1229
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1230-Lfunc_begin24         ; >> Call Site 76 <<
	.uleb128 Ltmp1233-Ltmp1230              ;   Call between Ltmp1230 and Ltmp1233
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1234-Lfunc_begin24         ; >> Call Site 77 <<
	.uleb128 Ltmp1235-Ltmp1234              ;   Call between Ltmp1234 and Ltmp1235
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1236-Lfunc_begin24         ; >> Call Site 78 <<
	.uleb128 Ltmp1239-Ltmp1236              ;   Call between Ltmp1236 and Ltmp1239
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1240-Lfunc_begin24         ; >> Call Site 79 <<
	.uleb128 Ltmp1241-Ltmp1240              ;   Call between Ltmp1240 and Ltmp1241
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1242-Lfunc_begin24         ; >> Call Site 80 <<
	.uleb128 Ltmp1245-Ltmp1242              ;   Call between Ltmp1242 and Ltmp1245
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1246-Lfunc_begin24         ; >> Call Site 81 <<
	.uleb128 Ltmp1247-Ltmp1246              ;   Call between Ltmp1246 and Ltmp1247
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1248-Lfunc_begin24         ; >> Call Site 82 <<
	.uleb128 Ltmp1251-Ltmp1248              ;   Call between Ltmp1248 and Ltmp1251
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1252-Lfunc_begin24         ; >> Call Site 83 <<
	.uleb128 Ltmp1253-Ltmp1252              ;   Call between Ltmp1252 and Ltmp1253
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1254-Lfunc_begin24         ; >> Call Site 84 <<
	.uleb128 Ltmp1257-Ltmp1254              ;   Call between Ltmp1254 and Ltmp1257
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1258-Lfunc_begin24         ; >> Call Site 85 <<
	.uleb128 Ltmp1259-Ltmp1258              ;   Call between Ltmp1258 and Ltmp1259
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1260-Lfunc_begin24         ; >> Call Site 86 <<
	.uleb128 Ltmp1263-Ltmp1260              ;   Call between Ltmp1260 and Ltmp1263
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1264-Lfunc_begin24         ; >> Call Site 87 <<
	.uleb128 Ltmp1265-Ltmp1264              ;   Call between Ltmp1264 and Ltmp1265
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1266-Lfunc_begin24         ; >> Call Site 88 <<
	.uleb128 Ltmp1269-Ltmp1266              ;   Call between Ltmp1266 and Ltmp1269
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1270-Lfunc_begin24         ; >> Call Site 89 <<
	.uleb128 Ltmp1271-Ltmp1270              ;   Call between Ltmp1270 and Ltmp1271
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1272-Lfunc_begin24         ; >> Call Site 90 <<
	.uleb128 Ltmp1281-Ltmp1272              ;   Call between Ltmp1272 and Ltmp1281
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1282-Lfunc_begin24         ; >> Call Site 91 <<
	.uleb128 Ltmp1283-Ltmp1282              ;   Call between Ltmp1282 and Ltmp1283
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1284-Lfunc_begin24         ; >> Call Site 92 <<
	.uleb128 Ltmp1287-Ltmp1284              ;   Call between Ltmp1284 and Ltmp1287
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1288-Lfunc_begin24         ; >> Call Site 93 <<
	.uleb128 Ltmp1289-Ltmp1288              ;   Call between Ltmp1288 and Ltmp1289
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1290-Lfunc_begin24         ; >> Call Site 94 <<
	.uleb128 Ltmp1293-Ltmp1290              ;   Call between Ltmp1290 and Ltmp1293
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1294-Lfunc_begin24         ; >> Call Site 95 <<
	.uleb128 Ltmp1295-Ltmp1294              ;   Call between Ltmp1294 and Ltmp1295
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1296-Lfunc_begin24         ; >> Call Site 96 <<
	.uleb128 Ltmp1299-Ltmp1296              ;   Call between Ltmp1296 and Ltmp1299
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1300-Lfunc_begin24         ; >> Call Site 97 <<
	.uleb128 Ltmp1301-Ltmp1300              ;   Call between Ltmp1300 and Ltmp1301
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1302-Lfunc_begin24         ; >> Call Site 98 <<
	.uleb128 Ltmp1305-Ltmp1302              ;   Call between Ltmp1302 and Ltmp1305
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1306-Lfunc_begin24         ; >> Call Site 99 <<
	.uleb128 Ltmp1307-Ltmp1306              ;   Call between Ltmp1306 and Ltmp1307
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1308-Lfunc_begin24         ; >> Call Site 100 <<
	.uleb128 Ltmp1311-Ltmp1308              ;   Call between Ltmp1308 and Ltmp1311
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1312-Lfunc_begin24         ; >> Call Site 101 <<
	.uleb128 Ltmp1313-Ltmp1312              ;   Call between Ltmp1312 and Ltmp1313
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1314-Lfunc_begin24         ; >> Call Site 102 <<
	.uleb128 Ltmp1317-Ltmp1314              ;   Call between Ltmp1314 and Ltmp1317
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1318-Lfunc_begin24         ; >> Call Site 103 <<
	.uleb128 Ltmp1319-Ltmp1318              ;   Call between Ltmp1318 and Ltmp1319
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1320-Lfunc_begin24         ; >> Call Site 104 <<
	.uleb128 Ltmp1323-Ltmp1320              ;   Call between Ltmp1320 and Ltmp1323
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1324-Lfunc_begin24         ; >> Call Site 105 <<
	.uleb128 Ltmp1325-Ltmp1324              ;   Call between Ltmp1324 and Ltmp1325
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1326-Lfunc_begin24         ; >> Call Site 106 <<
	.uleb128 Ltmp1329-Ltmp1326              ;   Call between Ltmp1326 and Ltmp1329
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1330-Lfunc_begin24         ; >> Call Site 107 <<
	.uleb128 Ltmp1331-Ltmp1330              ;   Call between Ltmp1330 and Ltmp1331
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1332-Lfunc_begin24         ; >> Call Site 108 <<
	.uleb128 Ltmp1335-Ltmp1332              ;   Call between Ltmp1332 and Ltmp1335
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1336-Lfunc_begin24         ; >> Call Site 109 <<
	.uleb128 Ltmp1337-Ltmp1336              ;   Call between Ltmp1336 and Ltmp1337
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1338-Lfunc_begin24         ; >> Call Site 110 <<
	.uleb128 Ltmp1341-Ltmp1338              ;   Call between Ltmp1338 and Ltmp1341
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1342-Lfunc_begin24         ; >> Call Site 111 <<
	.uleb128 Ltmp1343-Ltmp1342              ;   Call between Ltmp1342 and Ltmp1343
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1344-Lfunc_begin24         ; >> Call Site 112 <<
	.uleb128 Ltmp1347-Ltmp1344              ;   Call between Ltmp1344 and Ltmp1347
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1348-Lfunc_begin24         ; >> Call Site 113 <<
	.uleb128 Ltmp1349-Ltmp1348              ;   Call between Ltmp1348 and Ltmp1349
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1350-Lfunc_begin24         ; >> Call Site 114 <<
	.uleb128 Ltmp1353-Ltmp1350              ;   Call between Ltmp1350 and Ltmp1353
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1354-Lfunc_begin24         ; >> Call Site 115 <<
	.uleb128 Ltmp1355-Ltmp1354              ;   Call between Ltmp1354 and Ltmp1355
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1356-Lfunc_begin24         ; >> Call Site 116 <<
	.uleb128 Ltmp1359-Ltmp1356              ;   Call between Ltmp1356 and Ltmp1359
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1360-Lfunc_begin24         ; >> Call Site 117 <<
	.uleb128 Ltmp1361-Ltmp1360              ;   Call between Ltmp1360 and Ltmp1361
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1362-Lfunc_begin24         ; >> Call Site 118 <<
	.uleb128 Ltmp1367-Ltmp1362              ;   Call between Ltmp1362 and Ltmp1367
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1368-Lfunc_begin24         ; >> Call Site 119 <<
	.uleb128 Ltmp1369-Ltmp1368              ;   Call between Ltmp1368 and Ltmp1369
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1370-Lfunc_begin24         ; >> Call Site 120 <<
	.uleb128 Ltmp1377-Ltmp1370              ;   Call between Ltmp1370 and Ltmp1377
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1378-Lfunc_begin24         ; >> Call Site 121 <<
	.uleb128 Ltmp1379-Ltmp1378              ;   Call between Ltmp1378 and Ltmp1379
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1380-Lfunc_begin24         ; >> Call Site 122 <<
	.uleb128 Ltmp1385-Ltmp1380              ;   Call between Ltmp1380 and Ltmp1385
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1386-Lfunc_begin24         ; >> Call Site 123 <<
	.uleb128 Ltmp1387-Ltmp1386              ;   Call between Ltmp1386 and Ltmp1387
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1388-Lfunc_begin24         ; >> Call Site 124 <<
	.uleb128 Ltmp1391-Ltmp1388              ;   Call between Ltmp1388 and Ltmp1391
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1392-Lfunc_begin24         ; >> Call Site 125 <<
	.uleb128 Ltmp1393-Ltmp1392              ;   Call between Ltmp1392 and Ltmp1393
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1394-Lfunc_begin24         ; >> Call Site 126 <<
	.uleb128 Ltmp1397-Ltmp1394              ;   Call between Ltmp1394 and Ltmp1397
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1398-Lfunc_begin24         ; >> Call Site 127 <<
	.uleb128 Ltmp1399-Ltmp1398              ;   Call between Ltmp1398 and Ltmp1399
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1400-Lfunc_begin24         ; >> Call Site 128 <<
	.uleb128 Ltmp1403-Ltmp1400              ;   Call between Ltmp1400 and Ltmp1403
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1404-Lfunc_begin24         ; >> Call Site 129 <<
	.uleb128 Ltmp1405-Ltmp1404              ;   Call between Ltmp1404 and Ltmp1405
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1406-Lfunc_begin24         ; >> Call Site 130 <<
	.uleb128 Ltmp1409-Ltmp1406              ;   Call between Ltmp1406 and Ltmp1409
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1410-Lfunc_begin24         ; >> Call Site 131 <<
	.uleb128 Ltmp1411-Ltmp1410              ;   Call between Ltmp1410 and Ltmp1411
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1412-Lfunc_begin24         ; >> Call Site 132 <<
	.uleb128 Ltmp1431-Ltmp1412              ;   Call between Ltmp1412 and Ltmp1431
	.uleb128 Ltmp1432-Lfunc_begin24         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1446-Lfunc_begin24         ; >> Call Site 133 <<
	.uleb128 Ltmp1471-Ltmp1446              ;   Call between Ltmp1446 and Ltmp1471
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1471-Lfunc_begin24         ; >> Call Site 134 <<
	.uleb128 Ltmp1433-Ltmp1471              ;   Call between Ltmp1471 and Ltmp1433
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1433-Lfunc_begin24         ; >> Call Site 135 <<
	.uleb128 Ltmp1438-Ltmp1433              ;   Call between Ltmp1433 and Ltmp1438
	.uleb128 Ltmp1439-Lfunc_begin24         ;     jumps to Ltmp1439
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1440-Lfunc_begin24         ; >> Call Site 136 <<
	.uleb128 Ltmp1445-Ltmp1440              ;   Call between Ltmp1440 and Ltmp1445
	.uleb128 Ltmp1472-Lfunc_begin24         ;     jumps to Ltmp1472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1445-Lfunc_begin24         ; >> Call Site 137 <<
	.uleb128 Lfunc_end24-Ltmp1445           ;   Call between Ltmp1445 and Lfunc_end24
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
Ltmp2585:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2585
Lttbase24:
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
Lloh1507:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1508:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1509:
	ldr	w8, [x8]
Lloh1510:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1511:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1512:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB34_2
; %bb.1:
Lloh1513:
	adrp	x19, _gLock@PAGE
Lloh1514:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh1515:
	adrp	x8, _gState@PAGE+2376
Lloh1516:
	add	x8, x8, _gState@PAGEOFF+2376
	str	wzr, [x8]
	strb	wzr, [x8, #4]
	mov	x0, x19
	bl	_pthread_mutex_unlock
	bl	_tg_forget_window
	adrp	x8, _gAppliedSBpid@PAGE
	str	xzr, [x8, _gAppliedSBpid@PAGEOFF]
	b	LBB34_3
LBB34_2:
Lloh1517:
	adrp	x8, _gAppliedSBpid@PAGE
Lloh1518:
	ldr	x8, [x8, _gAppliedSBpid@PAGEOFF]
Lloh1519:
	adrp	x9, _g_inj_sbpid@GOTPAGE
Lloh1520:
	ldr	x9, [x9, _g_inj_sbpid@GOTPAGEOFF]
Lloh1521:
	ldr	x9, [x9]
	cmp	x8, x9
	b.ne	LBB34_4
LBB34_3:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
LBB34_4:
	bl	_tg_drop_stale_window_if_needed
	mov	w0, #1                          ; =0x1
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2586
	brk	#0xc471
Ltmp2586:
	b	_tg_apply_state
	.loh AdrpLdrGotLdr	Lloh1510, Lloh1511, Lloh1512
	.loh AdrpLdrGotLdr	Lloh1507, Lloh1508, Lloh1509
	.loh AdrpAdd	Lloh1515, Lloh1516
	.loh AdrpAdd	Lloh1513, Lloh1514
	.loh AdrpLdrGotLdr	Lloh1519, Lloh1520, Lloh1521
	.loh AdrpLdr	Lloh1517, Lloh1518
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tg_refresh_geometry
lCPI35_0:
	.quad	0x408b500000000000              ; double 874
lCPI35_1:
	.quad	0x4079200000000000              ; double 402
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_tg_refresh_geometry:                   ; @tg_refresh_geometry
Lfunc_begin25:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception25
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
Lloh1522:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1523:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1524:
	ldr	w8, [x8]
Lloh1525:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1526:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1527:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB35_2
; %bb.1:
	mov	w20, #-1                        ; =0xffffffff
	b	LBB35_85
LBB35_2:
Lloh1528:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.640@PAGE
Lloh1529:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.640@PAGEOFF]
Lloh1530:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.642@PAGE
Lloh1531:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.642@PAGEOFF]
Ltmp1473:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1474:
; %bb.3:
	mov	x19, x0
Lloh1532:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1533:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1475:
	bl	_objc_msgSend
Ltmp1476:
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
	b.hi	LBB35_6
LBB35_5:
Lloh1534:
	adrp	x19, _gLock@PAGE
Lloh1535:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh1536:
	adrp	x8, _gState@PAGE+2424
Lloh1537:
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
Lloh1538:
	adrp	x8, lCPI35_0@PAGE
Lloh1539:
	ldr	d0, [x8, lCPI35_0@PAGEOFF]
	fcsel	d8, d8, d0, ne
Lloh1540:
	adrp	x8, lCPI35_1@PAGE
Lloh1541:
	ldr	d0, [x8, lCPI35_1@PAGEOFF]
	fcsel	d9, d9, d0, ne
LBB35_6:
Lloh1542:
	adrp	x8, _gWin@PAGE
Lloh1543:
	ldr	x0, [x8, _gWin@PAGEOFF]
	movi.2d	v12, #0000000000000000
	cbz	x0, LBB35_9
; %bb.7:
Lloh1544:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1545:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1478:
	bl	_objc_msgSend
Ltmp1479:
; %bb.8:
	mov.16b	v11, v2
	mov.16b	v10, v3
	fmov	d2, #1.00000000
	fcmp	d11, d2
	fccmp	d3, d2, #4, gt
	b.gt	LBB35_10
LBB35_9:
	mov	w26, #0                         ; =0x0
	mov	w19, #0                         ; =0x0
	movi.2d	v10, #0000000000000000
	b	LBB35_11
LBB35_10:
Lloh1546:
	adrp	x8, _gBounds@PAGE
Lloh1547:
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
LBB35_11:
	bl	_CACurrentMediaTime
	adrp	x27, _gHaveRotation@PAGE
	ldrb	w9, [x27, _gHaveRotation@PAGEOFF]
	adrp	x8, _gLastOrientPoll@PAGE
	cmp	w9, #1
	b.ne	LBB35_14
; %bb.12:
	ldr	d1, [x8, _gLastOrientPoll@PAGEOFF]
	fsub	d1, d0, d1
	fmov	d2, #0.25000000
	fcmp	d1, d2
	b.pl	LBB35_14
; %bb.13:
Lloh1548:
	adrp	x8, _gDetectedRotation@PAGE
Lloh1549:
	ldr	w21, [x8, _gDetectedRotation@PAGEOFF]
	b	LBB35_65
LBB35_14:
	str	d0, [x8, _gLastOrientPoll@PAGEOFF]
	adrp	x8, _gOrientNotifStarted@PAGE
	ldrb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh1550:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.868@PAGE
Lloh1551:
	ldr	x20, [x10, _OBJC_SELECTOR_REFERENCES_.868@PAGEOFF]
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.866@PAGE
	tbnz	w9, #0, LBB35_18
; %bb.15:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.866@PAGEOFF]
Ltmp1481:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1482:
; %bb.16:
	mov	x21, x0
Lloh1552:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.870@PAGE
Lloh1553:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.870@PAGEOFF]
Ltmp1483:
	bl	_objc_msgSend
Ltmp1484:
; %bb.17:
	mov	x0, x21
	bl	_objc_release
LBB35_18:
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.866@PAGEOFF]
Ltmp1486:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1487:
; %bb.19:
	mov	x21, x0
Lloh1554:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.872@PAGE
Lloh1555:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.872@PAGEOFF]
Ltmp1488:
	bl	_objc_msgSend
Ltmp1489:
; %bb.20:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
LBB35_21:
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.677@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.677@PAGEOFF]
Lloh1556:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.679@PAGE
Lloh1557:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.679@PAGEOFF]
Ltmp1491:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1492:
; %bb.22:
	mov	x23, x0
Lloh1558:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.874@PAGE
Lloh1559:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.874@PAGEOFF]
Ltmp1493:
	bl	_objc_msgSend
Ltmp1494:
; %bb.23:
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
LBB35_24:
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.677@PAGEOFF]
Ltmp1496:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1497:
; %bb.25:
	mov	x23, x0
	cbz	x0, LBB35_30
; %bb.26:
Lloh1560:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.876@PAGE
Lloh1561:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.876@PAGEOFF]
Ltmp1498:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp1499:
; %bb.27:
	tbz	w0, #0, LBB35_30
; %bb.28:
Ltmp1500:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_msgSend
Ltmp1501:
; %bb.29:
	mov	x22, x0
	b	LBB35_31
LBB35_30:
	mov	w22, #0                         ; =0x0
LBB35_31:
	mov	x0, x23
	bl	_objc_release
LBB35_32:
Ltmp1503:
Lloh1562:
	adrp	x0, l__unnamed_cfstring_.879@PAGE
Lloh1563:
	add	x0, x0, l__unnamed_cfstring_.879@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp1504:
; %bb.33:
	cbz	x0, LBB35_50
; %bb.34:
Ltmp1506:
	bl	_objc_alloc_init
Ltmp1507:
; %bb.35:
	mov	x24, x0
	cbz	x0, LBB35_40
; %bb.36:
Lloh1564:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.876@PAGE
Lloh1565:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.876@PAGEOFF]
Ltmp1508:
	mov	x0, x24
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp1509:
; %bb.37:
	tbz	w0, #0, LBB35_40
; %bb.38:
Ltmp1510:
	mov	x0, x24
	mov	x1, x23
	bl	_objc_msgSend
Ltmp1511:
; %bb.39:
	mov	x23, x0
	b	LBB35_41
LBB35_40:
	mov	w23, #0                         ; =0x0
LBB35_41:
	mov	x0, x24
	bl	_objc_release
	b	LBB35_51
LBB35_42:
Ltmp1480:
	cmp	w1, #1
	b.ne	LBB35_100
; %bb.43:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB35_9
LBB35_44:
Ltmp1485:
	cmp	w1, #1
	b.ne	LBB35_100
; %bb.45:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB35_18
LBB35_46:
Ltmp1505:
	b	LBB35_48
LBB35_47:
Ltmp1512:
LBB35_48:
	cmp	w1, #1
	b.ne	LBB35_100
; %bb.49:
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB35_50:
	mov	w23, #0                         ; =0x0
LBB35_51:
Ltmp1513:
	bl	_tg_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1514:
; %bb.52:
	mov	x25, x0
	cbz	x0, LBB35_55
; %bb.53:
Lloh1566:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.881@PAGE
Lloh1567:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.881@PAGEOFF]
Ltmp1515:
	mov	x0, x25
	bl	_objc_msgSend
Ltmp1516:
; %bb.54:
	mov	x24, x0
	b	LBB35_56
LBB35_55:
	mov	w24, #0                         ; =0x0
LBB35_56:
	mov	x0, x25
	bl	_objc_release
LBB35_57:
Lloh1568:
	adrp	x8, _gDetectRawDevice@PAGE
	str	w20, [x8, _gDetectRawDevice@PAGEOFF]
Lloh1569:
	adrp	x8, _gDetectRawUI@PAGE
	adrp	x9, _gDetectRawScene@PAGE
	str	w21, [x8, _gDetectRawUI@PAGEOFF]
	str	w24, [x9, _gDetectRawScene@PAGEOFF]
Lloh1570:
	adrp	x8, _gDetectRawActive@PAGE
	str	w22, [x8, _gDetectRawActive@PAGEOFF]
	adrp	x10, _gDetectRawFBS@PAGE
	sub	w9, w22, #1
Lloh1571:
	adrp	x8, l__unnamed_cfstring_.203@PAGE
Lloh1572:
	add	x8, x8, l__unnamed_cfstring_.203@PAGEOFF
	adrp	x22, _gDetectedRotation@PAGE
	str	w23, [x10, _gDetectRawFBS@PAGEOFF]
	adrp	x25, _gRotationSource@PAGE
	cmp	w9, #4
	b.lo	LBB35_61
; %bb.58:
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
	sub	w9, w20, #1
Lloh1573:
	adrp	x8, l__unnamed_cfstring_.472@PAGE
Lloh1574:
	add	x8, x8, l__unnamed_cfstring_.472@PAGEOFF
	cmp	w9, #4
	b.lo	LBB35_61
; %bb.59:
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
	sub	w9, w23, #1
Lloh1575:
	adrp	x8, l__unnamed_cfstring_.481@PAGE
Lloh1576:
	add	x8, x8, l__unnamed_cfstring_.481@PAGEOFF
	cmp	w9, #4
	b.lo	LBB35_61
; %bb.60:
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
	sub	w9, w24, #1
Lloh1577:
	adrp	x8, l__unnamed_cfstring_.478@PAGE
Lloh1578:
	add	x8, x8, l__unnamed_cfstring_.478@PAGEOFF
	cmp	w9, #4
	b.hs	LBB35_86
LBB35_61:
Lloh1579:
	adrp	x10, l_switch.table.tg_refresh_geometry.893@PAGE
Lloh1580:
	add	x10, x10, l_switch.table.tg_refresh_geometry.893@PAGEOFF
	ldr	w21, [x10, w9, uxtw #2]
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
LBB35_62:
	str	w21, [x22, _gDetectedRotation@PAGEOFF]
	mov	w8, #1                          ; =0x1
	strb	w8, [x27, _gHaveRotation@PAGEOFF]
	cmp	w21, #270
	b.eq	LBB35_64
; %bb.63:
	cmp	w21, #90
	b.ne	LBB35_65
LBB35_64:
	adrp	x8, _gLastLandscapeRotation@PAGE
	str	w21, [x8, _gLastLandscapeRotation@PAGEOFF]
LBB35_65:
	cmp	w19, #1
	b.ne	LBB35_69
; %bb.66:
	cmp	w21, #90
	b.eq	LBB35_69
; %bb.67:
	cmp	w21, #270
	b.eq	LBB35_69
; %bb.68:
Lloh1581:
	adrp	x8, _gLastLandscapeRotation@PAGE
Lloh1582:
	ldr	w21, [x8, _gLastLandscapeRotation@PAGEOFF]
LBB35_69:
Lloh1583:
	adrp	x0, _gLock@PAGE
Lloh1584:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Lloh1585:
	adrp	x8, _gState@PAGE+2424
Lloh1586:
	add	x8, x8, _gState@PAGEOFF+2424
	ldr	w9, [x8]
	cbz	w9, LBB35_76
; %bb.70:
	ldr	w9, [x8, #4]
	cmp	w9, w19
	b.ne	LBB35_76
; %bb.71:
	ldr	w9, [x8, #8]
	cmp	w9, w21
	b.ne	LBB35_76
; %bb.72:
Lloh1587:
	adrp	x9, _gState@PAGE+2440
Lloh1588:
	ldr	d0, [x9, _gState@PAGEOFF+2440]
	fabd	d1, d0, d9
	fmov	d0, #0.50000000
	fcmp	d1, d0
	b.gt	LBB35_76
; %bb.73:
Lloh1589:
	adrp	x9, _gState@PAGE+2448
Lloh1590:
	ldr	d1, [x9, _gState@PAGEOFF+2448]
	fabd	d1, d1, d8
	fcmp	d1, d0
	b.gt	LBB35_76
; %bb.74:
Lloh1591:
	adrp	x9, _gState@PAGE+2456
Lloh1592:
	ldr	d1, [x9, _gState@PAGEOFF+2456]
	cmp	w26, #0
	movi.2d	v0, #0000000000000000
	fcsel	d11, d12, d0, ne
	fabd	d2, d1, d11
	fmov	d1, #0.50000000
	fcmp	d2, d1
	b.gt	LBB35_76
; %bb.75:
Lloh1593:
	adrp	x9, _gState@PAGE+2464
Lloh1594:
	ldr	d2, [x9, _gState@PAGEOFF+2464]
	cmp	w26, #0
	fcsel	d13, d10, d0, ne
	fabd	d0, d2, d13
	fcmp	d0, d1
	b.le	LBB35_89
LBB35_76:
	cmp	w26, #0
	movi.2d	v0, #0000000000000000
	fcsel	d11, d12, d0, ne
	fcsel	d13, d10, d0, ne
	mov	w20, #1                         ; =0x1
LBB35_77:
	mov	w22, #1                         ; =0x1
	stp	d9, d8, [x8, #16]
	stp	w22, w19, [x8]
	str	w21, [x8, #8]
	stp	d11, d13, [x8, #32]
Lloh1595:
	adrp	x0, _gLock@PAGE
Lloh1596:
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
	b.ne	LBB35_84
; %bb.78:
	ldr	w15, [x10, _gGeomStampMode@PAGEOFF]
	cmp	w15, w19
	b.ne	LBB35_84
; %bb.79:
	ldr	w15, [x11, _gGeomStampRot@PAGEOFF]
	cmp	w15, w21
	b.ne	LBB35_84
; %bb.80:
	ldr	d0, [x12, _gGeomStampNatW@PAGEOFF]
	fabd	d1, d0, d9
	fmov	d0, #0.50000000
	fcmp	d1, d0
	b.gt	LBB35_84
; %bb.81:
	ldr	d1, [x13, _gGeomStampNatH@PAGEOFF]
	fabd	d1, d1, d8
	fcmp	d1, d0
	b.gt	LBB35_84
; %bb.82:
	ldr	d0, [x14, _gGeomStampWinW@PAGEOFF]
	fabd	d1, d0, d11
	fmov	d0, #0.50000000
	fcmp	d1, d0
	b.gt	LBB35_84
; %bb.83:
	ldr	d1, [x8, _gGeomStampWinH@PAGEOFF]
	fabd	d1, d1, d13
	fcmp	d1, d0
	b.le	LBB35_85
LBB35_84:
	strb	w22, [x9, _gGeomStampValid@PAGEOFF]
	str	w19, [x10, _gGeomStampMode@PAGEOFF]
	str	w21, [x11, _gGeomStampRot@PAGEOFF]
	str	d9, [x12, _gGeomStampNatW@PAGEOFF]
	str	d8, [x13, _gGeomStampNatH@PAGEOFF]
	str	d11, [x14, _gGeomStampWinW@PAGEOFF]
	mov	w20, #1                         ; =0x1
	str	d13, [x8, _gGeomStampWinH@PAGEOFF]
LBB35_85:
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
LBB35_86:
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
	ldrb	w8, [x27, _gHaveRotation@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB35_88
; %bb.87:
	ldr	w21, [x22, _gDetectedRotation@PAGEOFF]
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
Lloh1597:
	adrp	x8, l__unnamed_cfstring_.884@PAGE
Lloh1598:
	add	x8, x8, l__unnamed_cfstring_.884@PAGEOFF
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
	tbz	w21, #31, LBB35_62
LBB35_88:
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
Lloh1599:
	adrp	x8, l__unnamed_cfstring_.19@PAGE
Lloh1600:
	add	x8, x8, l__unnamed_cfstring_.19@PAGEOFF
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
	mov	w21, #0                         ; =0x0
	str	wzr, [x22, _gDetectedRotation@PAGEOFF]
	mov	w8, #1                          ; =0x1
	strb	w8, [x27, _gHaveRotation@PAGEOFF]
	b	LBB35_65
LBB35_89:
	mov	w20, #0                         ; =0x0
	b	LBB35_77
LBB35_90:
Ltmp1517:
	cmp	w1, #1
	b.ne	LBB35_100
; %bb.91:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w24, #0                         ; =0x0
	b	LBB35_57
LBB35_92:
Ltmp1502:
	cmp	w1, #1
	b.ne	LBB35_100
; %bb.93:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w22, #0                         ; =0x0
	b	LBB35_32
LBB35_94:
Ltmp1495:
	cmp	w1, #1
	b.ne	LBB35_100
; %bb.95:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w21, #0                         ; =0x0
	b	LBB35_24
LBB35_96:
Ltmp1490:
	cmp	w1, #1
	b.ne	LBB35_100
; %bb.97:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w20, #0                         ; =0x0
	b	LBB35_21
LBB35_98:
Ltmp1477:
	cmp	w1, #1
	b.ne	LBB35_100
; %bb.99:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB35_5
LBB35_100:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1525, Lloh1526, Lloh1527
	.loh AdrpLdrGotLdr	Lloh1522, Lloh1523, Lloh1524
	.loh AdrpLdr	Lloh1530, Lloh1531
	.loh AdrpAdrp	Lloh1528, Lloh1530
	.loh AdrpLdr	Lloh1528, Lloh1529
	.loh AdrpLdr	Lloh1532, Lloh1533
	.loh AdrpLdr	Lloh1540, Lloh1541
	.loh AdrpAdrp	Lloh1538, Lloh1540
	.loh AdrpLdr	Lloh1538, Lloh1539
	.loh AdrpAdd	Lloh1536, Lloh1537
	.loh AdrpAdd	Lloh1534, Lloh1535
	.loh AdrpLdr	Lloh1542, Lloh1543
	.loh AdrpLdr	Lloh1544, Lloh1545
	.loh AdrpAdd	Lloh1546, Lloh1547
	.loh AdrpLdr	Lloh1548, Lloh1549
	.loh AdrpLdr	Lloh1550, Lloh1551
	.loh AdrpLdr	Lloh1552, Lloh1553
	.loh AdrpLdr	Lloh1554, Lloh1555
	.loh AdrpLdr	Lloh1556, Lloh1557
	.loh AdrpLdr	Lloh1558, Lloh1559
	.loh AdrpLdr	Lloh1560, Lloh1561
	.loh AdrpAdd	Lloh1562, Lloh1563
	.loh AdrpLdr	Lloh1564, Lloh1565
	.loh AdrpLdr	Lloh1566, Lloh1567
	.loh AdrpAdd	Lloh1571, Lloh1572
	.loh AdrpAdrp	Lloh1570, Lloh1571
	.loh AdrpAdrp	Lloh1569, Lloh1570
	.loh AdrpAdrp	Lloh1568, Lloh1569
	.loh AdrpAdd	Lloh1573, Lloh1574
	.loh AdrpAdd	Lloh1575, Lloh1576
	.loh AdrpAdd	Lloh1577, Lloh1578
	.loh AdrpAdd	Lloh1579, Lloh1580
	.loh AdrpLdr	Lloh1581, Lloh1582
	.loh AdrpAdd	Lloh1585, Lloh1586
	.loh AdrpAdd	Lloh1583, Lloh1584
	.loh AdrpLdr	Lloh1587, Lloh1588
	.loh AdrpLdr	Lloh1589, Lloh1590
	.loh AdrpLdr	Lloh1591, Lloh1592
	.loh AdrpLdr	Lloh1593, Lloh1594
	.loh AdrpAdd	Lloh1595, Lloh1596
	.loh AdrpAdd	Lloh1597, Lloh1598
	.loh AdrpAdd	Lloh1599, Lloh1600
Lfunc_end25:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table35:
Lexception25:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase25-Lttbaseref25
Lttbaseref25:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end25-Lcst_begin25
Lcst_begin25:
	.uleb128 Ltmp1473-Lfunc_begin25         ; >> Call Site 1 <<
	.uleb128 Ltmp1476-Ltmp1473              ;   Call between Ltmp1473 and Ltmp1476
	.uleb128 Ltmp1477-Lfunc_begin25         ;     jumps to Ltmp1477
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1476-Lfunc_begin25         ; >> Call Site 2 <<
	.uleb128 Ltmp1478-Ltmp1476              ;   Call between Ltmp1476 and Ltmp1478
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1478-Lfunc_begin25         ; >> Call Site 3 <<
	.uleb128 Ltmp1479-Ltmp1478              ;   Call between Ltmp1478 and Ltmp1479
	.uleb128 Ltmp1480-Lfunc_begin25         ;     jumps to Ltmp1480
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1479-Lfunc_begin25         ; >> Call Site 4 <<
	.uleb128 Ltmp1481-Ltmp1479              ;   Call between Ltmp1479 and Ltmp1481
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1481-Lfunc_begin25         ; >> Call Site 5 <<
	.uleb128 Ltmp1484-Ltmp1481              ;   Call between Ltmp1481 and Ltmp1484
	.uleb128 Ltmp1485-Lfunc_begin25         ;     jumps to Ltmp1485
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1484-Lfunc_begin25         ; >> Call Site 6 <<
	.uleb128 Ltmp1486-Ltmp1484              ;   Call between Ltmp1484 and Ltmp1486
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1486-Lfunc_begin25         ; >> Call Site 7 <<
	.uleb128 Ltmp1489-Ltmp1486              ;   Call between Ltmp1486 and Ltmp1489
	.uleb128 Ltmp1490-Lfunc_begin25         ;     jumps to Ltmp1490
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1489-Lfunc_begin25         ; >> Call Site 8 <<
	.uleb128 Ltmp1491-Ltmp1489              ;   Call between Ltmp1489 and Ltmp1491
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1491-Lfunc_begin25         ; >> Call Site 9 <<
	.uleb128 Ltmp1494-Ltmp1491              ;   Call between Ltmp1491 and Ltmp1494
	.uleb128 Ltmp1495-Lfunc_begin25         ;     jumps to Ltmp1495
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1494-Lfunc_begin25         ; >> Call Site 10 <<
	.uleb128 Ltmp1496-Ltmp1494              ;   Call between Ltmp1494 and Ltmp1496
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1496-Lfunc_begin25         ; >> Call Site 11 <<
	.uleb128 Ltmp1501-Ltmp1496              ;   Call between Ltmp1496 and Ltmp1501
	.uleb128 Ltmp1502-Lfunc_begin25         ;     jumps to Ltmp1502
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1501-Lfunc_begin25         ; >> Call Site 12 <<
	.uleb128 Ltmp1503-Ltmp1501              ;   Call between Ltmp1501 and Ltmp1503
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1503-Lfunc_begin25         ; >> Call Site 13 <<
	.uleb128 Ltmp1504-Ltmp1503              ;   Call between Ltmp1503 and Ltmp1504
	.uleb128 Ltmp1505-Lfunc_begin25         ;     jumps to Ltmp1505
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1506-Lfunc_begin25         ; >> Call Site 14 <<
	.uleb128 Ltmp1511-Ltmp1506              ;   Call between Ltmp1506 and Ltmp1511
	.uleb128 Ltmp1512-Lfunc_begin25         ;     jumps to Ltmp1512
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1511-Lfunc_begin25         ; >> Call Site 15 <<
	.uleb128 Ltmp1513-Ltmp1511              ;   Call between Ltmp1511 and Ltmp1513
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1513-Lfunc_begin25         ; >> Call Site 16 <<
	.uleb128 Ltmp1516-Ltmp1513              ;   Call between Ltmp1513 and Ltmp1516
	.uleb128 Ltmp1517-Lfunc_begin25         ;     jumps to Ltmp1517
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1516-Lfunc_begin25         ; >> Call Site 17 <<
	.uleb128 Lfunc_end25-Ltmp1516           ;   Call between Ltmp1516 and Lfunc_end25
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
Ltmp2587:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2587
Lttbase25:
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
Lloh1601:
	adrp	x9, _g_rl_ready@GOTPAGE
Lloh1602:
	ldr	x9, [x9, _g_rl_ready@GOTPAGEOFF]
Lloh1603:
	ldr	w9, [x9]
	cmp	w8, #1
	ccmp	w9, #0, #4, eq
	b.ne	LBB36_2
; %bb.1:
	mov	w0, #0                          ; =0x0
	ret
LBB36_2:
Lloh1604:
	adrp	x8, _g_inj_ready@GOTPAGE
Lloh1605:
	ldr	x8, [x8, _g_inj_ready@GOTPAGEOFF]
Lloh1606:
	ldr	w8, [x8]
	cmp	w8, #0
	cset	w0, ne
	ret
	.loh AdrpLdrGotLdr	Lloh1601, Lloh1602, Lloh1603
	.loh AdrpLdrGotLdr	Lloh1604, Lloh1605, Lloh1606
	.cfi_endproc
                                        ; -- End function
	.globl	_touchguard_primitive_configure ; -- Begin function touchguard_primitive_configure
	.p2align	2
_touchguard_primitive_configure:        ; @touchguard_primitive_configure
Lfunc_begin26:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception26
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
Lloh1607:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1608:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1609:
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	bl	_objc_retain
	mov	x0, x19
	bl	_objc_retain
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB37_3
; %bb.1:
Lloh1610:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1611:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1612:
	ldr	w8, [x8]
Lloh1613:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1614:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1615:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB37_4
; %bb.2:
	str	x19, [sp, #48]                  ; 8-byte Folded Spill
Lloh1616:
	adrp	x21, l__unnamed_nsdictionary_.489@PAGE
Lloh1617:
	add	x21, x21, l__unnamed_nsdictionary_.489@PAGEOFF
	b	LBB37_87
LBB37_3:
	str	x19, [sp, #48]                  ; 8-byte Folded Spill
Lloh1618:
	adrp	x21, l__unnamed_nsdictionary_.485@PAGE
Lloh1619:
	add	x21, x21, l__unnamed_nsdictionary_.485@PAGEOFF
	b	LBB37_87
LBB37_4:
Lloh1620:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1621:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Ltmp1518:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1519:
; %bb.5:
Ltmp1520:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp1521:
; %bb.6:
	tbnz	w0, #0, LBB37_8
; %bb.7:
	mov	x0, x19
	bl	_objc_release
Lloh1622:
	adrp	x19, ___NSDictionary0__struct@GOTPAGE
Lloh1623:
	ldr	x19, [x19, ___NSDictionary0__struct@GOTPAGEOFF]
LBB37_8:
Lloh1624:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.491@PAGE
Lloh1625:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.491@PAGEOFF]
Ltmp1523:
Lloh1626:
	adrp	x2, l__unnamed_cfstring_.188@PAGE
Lloh1627:
	add	x2, x2, l__unnamed_cfstring_.188@PAGEOFF
	str	x19, [sp, #48]                  ; 8-byte Folded Spill
	mov	x0, x19
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1524:
; %bb.9:
	mov	x21, x0
Lloh1628:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.493@PAGE
Lloh1629:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.493@PAGEOFF]
Ltmp1525:
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
Ltmp1526:
; %bb.10:
	tbz	w0, #0, LBB37_14
; %bb.11:
Ltmp1527:
Lloh1630:
	adrp	x2, l__unnamed_cfstring_.188@PAGE
Lloh1631:
	add	x2, x2, l__unnamed_cfstring_.188@PAGEOFF
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1528:
; %bb.12:
Ltmp1529:
	mov	x22, x0
	mov	x1, x19
	bl	_objc_msgSend
	str	w0, [sp, #28]                   ; 4-byte Folded Spill
Ltmp1530:
; %bb.13:
	mov	x0, x22
	bl	_objc_release
	b	LBB37_15
LBB37_14:
	str	wzr, [sp, #28]                  ; 4-byte Folded Spill
LBB37_15:
	mov	x0, x21
	bl	_objc_release
Ltmp1532:
Lloh1632:
	adrp	x2, l__unnamed_cfstring_.191@PAGE
Lloh1633:
	add	x2, x2, l__unnamed_cfstring_.191@PAGEOFF
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1533:
; %bb.16:
Ltmp1534:
	mov	x21, x0
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
Ltmp1535:
; %bb.17:
	tbz	w0, #0, LBB37_21
; %bb.18:
Ltmp1536:
Lloh1634:
	adrp	x2, l__unnamed_cfstring_.191@PAGE
Lloh1635:
	add	x2, x2, l__unnamed_cfstring_.191@PAGEOFF
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1537:
; %bb.19:
Ltmp1538:
	mov	x22, x0
	mov	x1, x19
	bl	_objc_msgSend
Ltmp1539:
; %bb.20:
	str	w0, [sp, #24]                   ; 4-byte Folded Spill
	mov	x0, x22
	bl	_objc_release
	b	LBB37_22
LBB37_21:
	str	wzr, [sp, #24]                  ; 4-byte Folded Spill
LBB37_22:
	mov	x0, x21
	bl	_objc_release
Ltmp1541:
Lloh1636:
	adrp	x2, l__unnamed_cfstring_.80@PAGE
Lloh1637:
	add	x2, x2, l__unnamed_cfstring_.80@PAGEOFF
	ldr	x20, [sp, #48]                  ; 8-byte Folded Reload
	mov	x0, x20
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1542:
; %bb.23:
	mov	x19, x0
Lloh1638:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.494@PAGE
Lloh1639:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.494@PAGEOFF]
Ltmp1543:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1544:
; %bb.24:
Ltmp1545:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp1546:
; %bb.25:
	tbz	w0, #0, LBB37_28
; %bb.26:
Ltmp1547:
Lloh1640:
	adrp	x2, l__unnamed_cfstring_.80@PAGE
Lloh1641:
	add	x2, x2, l__unnamed_cfstring_.80@PAGEOFF
	mov	x0, x20
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1548:
; %bb.27:
	mov	x20, x0
	b	LBB37_29
LBB37_28:
Lloh1642:
	adrp	x20, ___NSArray0__struct@GOTPAGE
Lloh1643:
	ldr	x20, [x20, ___NSArray0__struct@GOTPAGEOFF]
LBB37_29:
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
Lloh1644:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.496@PAGE
Lloh1645:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.496@PAGEOFF]
Ltmp1550:
	add	x2, sp, #64
	add	x3, sp, #160
	mov	x0, x20
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1551:
; %bb.30:
	mov	x26, x0
	str	x20, [sp, #56]                  ; 8-byte Folded Spill
	mov	w21, #0                         ; =0x0
	cbz	x0, LBB37_66
; %bb.31:
	ldr	x8, [sp, #80]
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.498@PAGE
	ldr	x20, [x8]
LBB37_32:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB37_33 Depth 2
	mov	x22, #0                         ; =0x0
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.498@PAGEOFF]
	str	x8, [sp, #32]                   ; 8-byte Folded Spill
LBB37_33:                               ;   Parent Loop BB37_32 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	LBB37_35
; %bb.34:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1553:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp1554:
LBB37_35:                               ;   in Loop: Header=BB37_33 Depth=2
	cmp	w21, #63
	b.gt	LBB37_66
; %bb.36:                               ;   in Loop: Header=BB37_33 Depth=2
	ldr	x8, [sp, #72]
	add	x8, x8, x22, lsl #3
	ldr	x25, [x8]
Lloh1646:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1647:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Ltmp1555:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1556:
; %bb.37:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1557:
	mov	x0, x25
	bl	_objc_opt_isKindOfClass
Ltmp1558:
; %bb.38:                               ;   in Loop: Header=BB37_33 Depth=2
	tbz	w0, #0, LBB37_63
; %bb.39:                               ;   in Loop: Header=BB37_33 Depth=2
	mov	x0, x25
	bl	_objc_retain
Ltmp1560:
	mov	x0, x25
	mov	x1, x24
Lloh1648:
	adrp	x2, l__unnamed_cfstring_.343@PAGE
Lloh1649:
	add	x2, x2, l__unnamed_cfstring_.343@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1561:
; %bb.40:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1563:
	mov	x19, x0
	mov	x0, x25
	mov	x1, x24
Lloh1650:
	adrp	x2, l__unnamed_cfstring_.346@PAGE
Lloh1651:
	add	x2, x2, l__unnamed_cfstring_.346@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1564:
; %bb.41:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1566:
	mov	x27, x0
	mov	x0, x25
	mov	x1, x24
Lloh1652:
	adrp	x2, l__unnamed_cfstring_.349@PAGE
Lloh1653:
	add	x2, x2, l__unnamed_cfstring_.349@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1567:
; %bb.42:                               ;   in Loop: Header=BB37_33 Depth=2
	mov	x28, x0
Lloh1654:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh1655:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1568:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1569:
; %bb.43:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1570:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp1571:
; %bb.44:                               ;   in Loop: Header=BB37_33 Depth=2
	tbz	w0, #0, LBB37_59
; %bb.45:                               ;   in Loop: Header=BB37_33 Depth=2
Lloh1656:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh1657:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1572:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1573:
; %bb.46:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1574:
	mov	x0, x27
	bl	_objc_opt_isKindOfClass
Ltmp1575:
; %bb.47:                               ;   in Loop: Header=BB37_33 Depth=2
	tbz	w0, #0, LBB37_59
; %bb.48:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1577:
	mov	x0, x19
	ldr	x23, [sp, #32]                  ; 8-byte Folded Reload
	mov	x1, x23
	bl	_objc_msgSend
Ltmp1578:
; %bb.49:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1580:
	mov.16b	v8, v0
	mov	x0, x27
	mov	x1, x23
	bl	_objc_msgSend
Ltmp1581:
; %bb.50:                               ;   in Loop: Header=BB37_33 Depth=2
	mov.16b	v9, v0
Lloh1658:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh1659:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1583:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1584:
; %bb.51:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1585:
	mov	x0, x28
	bl	_objc_opt_isKindOfClass
Ltmp1586:
; %bb.52:                               ;   in Loop: Header=BB37_33 Depth=2
	fmov	d10, #24.00000000
	tbz	w0, #0, LBB37_55
; %bb.53:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1587:
	mov	x0, x28
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1588:
; %bb.54:                               ;   in Loop: Header=BB37_33 Depth=2
	mov.16b	v10, v0
LBB37_55:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1589:
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_point_valid
Ltmp1590:
; %bb.56:                               ;   in Loop: Header=BB37_33 Depth=2
	fmov	x8, d10
	and	x8, x8, #0x7fffffffffffffff
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x8, x9
	cset	w8, gt
	cbz	w0, LBB37_59
; %bb.57:                               ;   in Loop: Header=BB37_33 Depth=2
	tbnz	w8, #0, LBB37_59
; %bb.58:                               ;   in Loop: Header=BB37_33 Depth=2
	mov	w8, #24                         ; =0x18
	add	x9, sp, #288
	smaddl	x8, w21, w8, x9
	stp	d8, d9, [x8]
	str	d10, [x8, #16]
	add	w21, w21, #1
LBB37_59:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1592:
	mov	x0, x28
	bl	_objc_release
Ltmp1593:
; %bb.60:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1594:
	mov	x0, x27
	bl	_objc_release
Ltmp1595:
; %bb.61:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1596:
	mov	x0, x19
	bl	_objc_release
Ltmp1597:
; %bb.62:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1598:
	mov	x0, x25
	bl	_objc_release
Ltmp1599:
LBB37_63:                               ;   in Loop: Header=BB37_33 Depth=2
	add	x22, x22, #1
	cmp	x26, x22
	b.ne	LBB37_33
; %bb.64:                               ;   in Loop: Header=BB37_32 Depth=1
Ltmp1600:
	add	x2, sp, #64
	add	x3, sp, #160
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1601:
; %bb.65:                               ;   in Loop: Header=BB37_32 Depth=1
	mov	x26, x0
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.498@PAGE
	cbnz	x0, LBB37_32
LBB37_66:
Ltmp1603:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1604:
; %bb.67:
Ltmp1605:
	bl	_tg_check_failures
Ltmp1606:
; %bb.68:
Lloh1660:
	adrp	x8, __MergedGlobals@PAGE
Lloh1661:
	add	x8, x8, __MergedGlobals@PAGEOFF
	add	x9, x8, #4
	stlr	wzr, [x9]
	stlr	wzr, [x8]
Ltmp1607:
Lloh1662:
	adrp	x0, _gLock@PAGE
Lloh1663:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1608:
; %bb.69:
	adrp	x8, _gState@PAGE+2595
	strb	wzr, [x8, _gState@PAGEOFF+2595]
Ltmp1609:
Lloh1664:
	adrp	x0, _gLock@PAGE
Lloh1665:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1610:
; %bb.70:
Ltmp1611:
	bl	_tg_drop_stale_window_if_needed
Ltmp1612:
; %bb.71:
Ltmp1613:
	bl	_tg_refresh_geometry
Ltmp1614:
; %bb.72:
Ltmp1615:
Lloh1666:
	adrp	x0, _gLock@PAGE
Lloh1667:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1616:
; %bb.73:
Lloh1668:
	adrp	x8, _gState@PAGE+2424
Lloh1669:
	add	x8, x8, _gState@PAGEOFF+2424
	ldr	w9, [x8]
	cmp	w9, #0
	movi.2d	v0, #0000000000000000
	ldp	d1, d2, [x8, #16]
	fcsel	d8, d0, d1, eq
	fcsel	d9, d0, d2, eq
	cmp	w21, #1
	b.lt	LBB37_77
; %bb.74:
	mov	w20, w21
	add	x19, sp, #288
LBB37_75:                               ; =>This Inner Loop Header: Depth=1
Ltmp1618:
	mov	x0, x19
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_validate_circle
Ltmp1619:
; %bb.76:                               ;   in Loop: Header=BB37_75 Depth=1
	add	x19, x19, #24
	subs	x20, x20, #1
	b.ne	LBB37_75
LBB37_77:
	adrp	x8, _gScriptOwned@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gScriptOwned@PAGEOFF]
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	cbz	x0, LBB37_79
; %bb.78:
Lloh1670:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.500@PAGE
Lloh1671:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.500@PAGEOFF]
Ltmp1621:
	bl	_objc_msgSend
Ltmp1622:
	b	LBB37_80
LBB37_79:
Lloh1672:
	adrp	x0, l__unnamed_cfstring_.457@PAGE
Lloh1673:
	add	x0, x0, l__unnamed_cfstring_.457@PAGEOFF
LBB37_80:
	cmp	w21, #0
	cset	w19, gt
	adrp	x9, _gScriptOwner@PAGE
	ldr	x8, [x9, _gScriptOwner@PAGEOFF]
	str	x0, [x9, _gScriptOwner@PAGEOFF]
Ltmp1623:
	mov	x0, x8
	bl	_objc_release
Ltmp1624:
; %bb.81:
Lloh1674:
	adrp	x8, _gState@PAGE
Lloh1675:
	add	x8, x8, _gState@PAGEOFF
	ldp	w9, w10, [sp, #24]              ; 8-byte Folded Reload
	strb	w10, [x8]
	strb	w9, [x8, #1]
	cbz	w19, LBB37_83
; %bb.82:
	mov	w8, #24                         ; =0x18
	umull	x2, w21, w8
Lloh1676:
	adrp	x0, _gState@PAGE+40
Lloh1677:
	add	x0, x0, _gState@PAGEOFF+40
	add	x1, sp, #288
	mov	w3, #2560                       ; =0xa00
	bl	___memcpy_chk
LBB37_83:
	adrp	x8, _gState@PAGE+1576
	str	w21, [x8, _gState@PAGEOFF+1576]
Ltmp1625:
Lloh1678:
	adrp	x0, _gLock@PAGE
Lloh1679:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1626:
; %bb.84:
Ltmp1627:
	bl	_tg_apply_effective_state
Ltmp1628:
; %bb.85:
Ltmp1629:
	bl	_touchguard_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1630:
; %bb.86:
Ltmp1647:
	mov	x21, x0
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1648:
LBB37_87:
Ltmp1649:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1650:
; %bb.88:
Ltmp1651:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1652:
; %bb.89:
	ldur	x8, [x29, #-128]
Lloh1680:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1681:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1682:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB37_91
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
	tbz	x16, #62, Ltmp2588
	brk	#0xc471
Ltmp2588:
	b	_objc_autoreleaseReturnValue
LBB37_91:
	bl	___stack_chk_fail
LBB37_92:
Ltmp1602:
	b	LBB37_109
LBB37_93:
Ltmp1552:
	b	LBB37_109
LBB37_94:
Ltmp1522:
	str	x19, [sp, #48]                  ; 8-byte Folded Spill
	mov	x19, x0
	cbnz	w1, LBB37_110
	b	LBB37_121
LBB37_95:
Ltmp1582:
	b	LBB37_109
LBB37_96:
Ltmp1579:
	b	LBB37_109
LBB37_97:
Ltmp1540:
	b	LBB37_107
LBB37_98:
Ltmp1531:
	b	LBB37_107
LBB37_99:
Ltmp1549:
	b	LBB37_107
LBB37_100:
Ltmp1631:
	b	LBB37_107
LBB37_101:
Ltmp1617:
	b	LBB37_107
LBB37_102:
Ltmp1591:
	b	LBB37_107
LBB37_103:
Ltmp1562:
	b	LBB37_109
LBB37_104:
Ltmp1565:
	b	LBB37_109
LBB37_105:
Ltmp1620:
	b	LBB37_109
LBB37_106:
Ltmp1576:
LBB37_107:
	mov	x19, x0
	b	LBB37_110
LBB37_108:
Ltmp1559:
LBB37_109:
	mov	x19, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
LBB37_110:
	cmp	w1, #1
	b.ne	LBB37_121
; %bb.111:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1683:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh1684:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp1632:
	str	x19, [sp]
Lloh1685:
	adrp	x2, l__unnamed_cfstring_.503@PAGE
Lloh1686:
	add	x2, x2, l__unnamed_cfstring_.503@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1633:
; %bb.112:
Ltmp1634:
	mov	x22, x0
	bl	_tg_enter_failsafe
Ltmp1635:
; %bb.113:
Ltmp1636:
	mov	x0, x22
	bl	_objc_release
Ltmp1637:
; %bb.114:
Lloh1687:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh1688:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
Lloh1689:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1690:
	ldr	x10, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1691:
	adrp	x9, l__unnamed_cfstring_.71@PAGE
Lloh1692:
	add	x9, x9, l__unnamed_cfstring_.71@PAGEOFF
	str	x8, [sp, #128]
	stp	x9, x10, [sp, #136]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp1638:
	str	x19, [sp]
Lloh1693:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh1694:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1639:
; %bb.115:
	mov	x22, x0
	str	x0, [sp, #152]
Lloh1695:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1696:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh1697:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh1698:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp1640:
	add	x2, sp, #144
	add	x3, sp, #128
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1641:
; %bb.116:
Ltmp1643:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Ltmp1644:
; %bb.117:
Ltmp1645:
	mov	x0, x19
	bl	_objc_release
Ltmp1646:
; %bb.118:
	bl	_objc_end_catch
	b	LBB37_87
LBB37_119:
Ltmp1642:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB37_121
LBB37_120:
Ltmp1653:
	mov	x19, x0
LBB37_121:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1607, Lloh1608, Lloh1609
	.loh AdrpLdrGotLdr	Lloh1613, Lloh1614, Lloh1615
	.loh AdrpLdrGotLdr	Lloh1610, Lloh1611, Lloh1612
	.loh AdrpAdd	Lloh1616, Lloh1617
	.loh AdrpAdd	Lloh1618, Lloh1619
	.loh AdrpLdr	Lloh1620, Lloh1621
	.loh AdrpLdrGot	Lloh1622, Lloh1623
	.loh AdrpAdd	Lloh1626, Lloh1627
	.loh AdrpLdr	Lloh1624, Lloh1625
	.loh AdrpLdr	Lloh1628, Lloh1629
	.loh AdrpAdd	Lloh1630, Lloh1631
	.loh AdrpAdd	Lloh1632, Lloh1633
	.loh AdrpAdd	Lloh1634, Lloh1635
	.loh AdrpAdd	Lloh1636, Lloh1637
	.loh AdrpLdr	Lloh1638, Lloh1639
	.loh AdrpAdd	Lloh1640, Lloh1641
	.loh AdrpLdrGot	Lloh1642, Lloh1643
	.loh AdrpLdr	Lloh1644, Lloh1645
	.loh AdrpLdr	Lloh1646, Lloh1647
	.loh AdrpAdd	Lloh1648, Lloh1649
	.loh AdrpAdd	Lloh1650, Lloh1651
	.loh AdrpAdd	Lloh1652, Lloh1653
	.loh AdrpLdr	Lloh1654, Lloh1655
	.loh AdrpLdr	Lloh1656, Lloh1657
	.loh AdrpLdr	Lloh1658, Lloh1659
	.loh AdrpAdd	Lloh1662, Lloh1663
	.loh AdrpAdd	Lloh1660, Lloh1661
	.loh AdrpAdd	Lloh1664, Lloh1665
	.loh AdrpAdd	Lloh1666, Lloh1667
	.loh AdrpAdd	Lloh1668, Lloh1669
	.loh AdrpLdr	Lloh1670, Lloh1671
	.loh AdrpAdd	Lloh1672, Lloh1673
	.loh AdrpAdd	Lloh1674, Lloh1675
	.loh AdrpAdd	Lloh1676, Lloh1677
	.loh AdrpAdd	Lloh1678, Lloh1679
	.loh AdrpLdrGotLdr	Lloh1680, Lloh1681, Lloh1682
	.loh AdrpAdd	Lloh1685, Lloh1686
	.loh AdrpLdr	Lloh1683, Lloh1684
	.loh AdrpAdd	Lloh1693, Lloh1694
	.loh AdrpAdd	Lloh1691, Lloh1692
	.loh AdrpAdrp	Lloh1689, Lloh1691
	.loh AdrpLdrGot	Lloh1689, Lloh1690
	.loh AdrpAdd	Lloh1687, Lloh1688
	.loh AdrpLdr	Lloh1697, Lloh1698
	.loh AdrpAdrp	Lloh1695, Lloh1697
	.loh AdrpLdr	Lloh1695, Lloh1696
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
	.uleb128 Ltmp1518-Lfunc_begin26         ;   Call between Lfunc_begin26 and Ltmp1518
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1518-Lfunc_begin26         ; >> Call Site 2 <<
	.uleb128 Ltmp1521-Ltmp1518              ;   Call between Ltmp1518 and Ltmp1521
	.uleb128 Ltmp1522-Lfunc_begin26         ;     jumps to Ltmp1522
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1521-Lfunc_begin26         ; >> Call Site 3 <<
	.uleb128 Ltmp1523-Ltmp1521              ;   Call between Ltmp1521 and Ltmp1523
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1523-Lfunc_begin26         ; >> Call Site 4 <<
	.uleb128 Ltmp1530-Ltmp1523              ;   Call between Ltmp1523 and Ltmp1530
	.uleb128 Ltmp1531-Lfunc_begin26         ;     jumps to Ltmp1531
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1530-Lfunc_begin26         ; >> Call Site 5 <<
	.uleb128 Ltmp1532-Ltmp1530              ;   Call between Ltmp1530 and Ltmp1532
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1532-Lfunc_begin26         ; >> Call Site 6 <<
	.uleb128 Ltmp1539-Ltmp1532              ;   Call between Ltmp1532 and Ltmp1539
	.uleb128 Ltmp1540-Lfunc_begin26         ;     jumps to Ltmp1540
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1539-Lfunc_begin26         ; >> Call Site 7 <<
	.uleb128 Ltmp1541-Ltmp1539              ;   Call between Ltmp1539 and Ltmp1541
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1541-Lfunc_begin26         ; >> Call Site 8 <<
	.uleb128 Ltmp1548-Ltmp1541              ;   Call between Ltmp1541 and Ltmp1548
	.uleb128 Ltmp1549-Lfunc_begin26         ;     jumps to Ltmp1549
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1548-Lfunc_begin26         ; >> Call Site 9 <<
	.uleb128 Ltmp1550-Ltmp1548              ;   Call between Ltmp1548 and Ltmp1550
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1550-Lfunc_begin26         ; >> Call Site 10 <<
	.uleb128 Ltmp1551-Ltmp1550              ;   Call between Ltmp1550 and Ltmp1551
	.uleb128 Ltmp1552-Lfunc_begin26         ;     jumps to Ltmp1552
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1553-Lfunc_begin26         ; >> Call Site 11 <<
	.uleb128 Ltmp1558-Ltmp1553              ;   Call between Ltmp1553 and Ltmp1558
	.uleb128 Ltmp1559-Lfunc_begin26         ;     jumps to Ltmp1559
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1558-Lfunc_begin26         ; >> Call Site 12 <<
	.uleb128 Ltmp1560-Ltmp1558              ;   Call between Ltmp1558 and Ltmp1560
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1560-Lfunc_begin26         ; >> Call Site 13 <<
	.uleb128 Ltmp1561-Ltmp1560              ;   Call between Ltmp1560 and Ltmp1561
	.uleb128 Ltmp1562-Lfunc_begin26         ;     jumps to Ltmp1562
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1563-Lfunc_begin26         ; >> Call Site 14 <<
	.uleb128 Ltmp1564-Ltmp1563              ;   Call between Ltmp1563 and Ltmp1564
	.uleb128 Ltmp1565-Lfunc_begin26         ;     jumps to Ltmp1565
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1566-Lfunc_begin26         ; >> Call Site 15 <<
	.uleb128 Ltmp1575-Ltmp1566              ;   Call between Ltmp1566 and Ltmp1575
	.uleb128 Ltmp1576-Lfunc_begin26         ;     jumps to Ltmp1576
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1577-Lfunc_begin26         ; >> Call Site 16 <<
	.uleb128 Ltmp1578-Ltmp1577              ;   Call between Ltmp1577 and Ltmp1578
	.uleb128 Ltmp1579-Lfunc_begin26         ;     jumps to Ltmp1579
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1580-Lfunc_begin26         ; >> Call Site 17 <<
	.uleb128 Ltmp1581-Ltmp1580              ;   Call between Ltmp1580 and Ltmp1581
	.uleb128 Ltmp1582-Lfunc_begin26         ;     jumps to Ltmp1582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1583-Lfunc_begin26         ; >> Call Site 18 <<
	.uleb128 Ltmp1590-Ltmp1583              ;   Call between Ltmp1583 and Ltmp1590
	.uleb128 Ltmp1591-Lfunc_begin26         ;     jumps to Ltmp1591
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1592-Lfunc_begin26         ; >> Call Site 19 <<
	.uleb128 Ltmp1599-Ltmp1592              ;   Call between Ltmp1592 and Ltmp1599
	.uleb128 Ltmp1653-Lfunc_begin26         ;     jumps to Ltmp1653
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1600-Lfunc_begin26         ; >> Call Site 20 <<
	.uleb128 Ltmp1601-Ltmp1600              ;   Call between Ltmp1600 and Ltmp1601
	.uleb128 Ltmp1602-Lfunc_begin26         ;     jumps to Ltmp1602
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1603-Lfunc_begin26         ; >> Call Site 21 <<
	.uleb128 Ltmp1604-Ltmp1603              ;   Call between Ltmp1603 and Ltmp1604
	.uleb128 Ltmp1653-Lfunc_begin26         ;     jumps to Ltmp1653
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1605-Lfunc_begin26         ; >> Call Site 22 <<
	.uleb128 Ltmp1616-Ltmp1605              ;   Call between Ltmp1605 and Ltmp1616
	.uleb128 Ltmp1617-Lfunc_begin26         ;     jumps to Ltmp1617
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1618-Lfunc_begin26         ; >> Call Site 23 <<
	.uleb128 Ltmp1619-Ltmp1618              ;   Call between Ltmp1618 and Ltmp1619
	.uleb128 Ltmp1620-Lfunc_begin26         ;     jumps to Ltmp1620
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1621-Lfunc_begin26         ; >> Call Site 24 <<
	.uleb128 Ltmp1622-Ltmp1621              ;   Call between Ltmp1621 and Ltmp1622
	.uleb128 Ltmp1631-Lfunc_begin26         ;     jumps to Ltmp1631
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1623-Lfunc_begin26         ; >> Call Site 25 <<
	.uleb128 Ltmp1624-Ltmp1623              ;   Call between Ltmp1623 and Ltmp1624
	.uleb128 Ltmp1653-Lfunc_begin26         ;     jumps to Ltmp1653
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1625-Lfunc_begin26         ; >> Call Site 26 <<
	.uleb128 Ltmp1630-Ltmp1625              ;   Call between Ltmp1625 and Ltmp1630
	.uleb128 Ltmp1631-Lfunc_begin26         ;     jumps to Ltmp1631
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1647-Lfunc_begin26         ; >> Call Site 27 <<
	.uleb128 Ltmp1652-Ltmp1647              ;   Call between Ltmp1647 and Ltmp1652
	.uleb128 Ltmp1653-Lfunc_begin26         ;     jumps to Ltmp1653
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1652-Lfunc_begin26         ; >> Call Site 28 <<
	.uleb128 Ltmp1632-Ltmp1652              ;   Call between Ltmp1652 and Ltmp1632
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1632-Lfunc_begin26         ; >> Call Site 29 <<
	.uleb128 Ltmp1635-Ltmp1632              ;   Call between Ltmp1632 and Ltmp1635
	.uleb128 Ltmp1642-Lfunc_begin26         ;     jumps to Ltmp1642
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1636-Lfunc_begin26         ; >> Call Site 30 <<
	.uleb128 Ltmp1637-Ltmp1636              ;   Call between Ltmp1636 and Ltmp1637
	.uleb128 Ltmp1653-Lfunc_begin26         ;     jumps to Ltmp1653
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1638-Lfunc_begin26         ; >> Call Site 31 <<
	.uleb128 Ltmp1641-Ltmp1638              ;   Call between Ltmp1638 and Ltmp1641
	.uleb128 Ltmp1642-Lfunc_begin26         ;     jumps to Ltmp1642
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1643-Lfunc_begin26         ; >> Call Site 32 <<
	.uleb128 Ltmp1646-Ltmp1643              ;   Call between Ltmp1643 and Ltmp1646
	.uleb128 Ltmp1653-Lfunc_begin26         ;     jumps to Ltmp1653
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1646-Lfunc_begin26         ; >> Call Site 33 <<
	.uleb128 Lfunc_end26-Ltmp1646           ;   Call between Ltmp1646 and Lfunc_end26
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
Ltmp2589:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2589
Lttbase26:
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
Lloh1699:
	adrp	x0, _gLock@PAGE
Lloh1700:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
	adrp	x8, _gState@PAGE+2595
	ldrb	w8, [x8, _gState@PAGEOFF+2595]
	tbz	w8, #0, LBB38_2
; %bb.1:
	mov	w19, #0                         ; =0x0
	b	LBB38_5
LBB38_2:
	adrp	x8, _gState@PAGE+2380
	ldrb	w8, [x8, _gState@PAGEOFF+2380]
	tbz	w8, #0, LBB38_4
; %bb.3:
	adrp	x8, _gState@PAGE+2376
	mov	w19, #2                         ; =0x2
	str	w19, [x8, _gState@PAGEOFF+2376]
Lloh1701:
	adrp	x0, _gLock@PAGE
Lloh1702:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	b	LBB38_7
LBB38_4:
Lloh1703:
	adrp	x8, _gState@PAGE
Lloh1704:
	add	x8, x8, _gState@PAGEOFF
	ldrb	w9, [x8]
	ldr	w8, [x8, #1576]
	cmp	w8, #0
	csel	w19, wzr, w9, le
LBB38_5:
	adrp	x8, _gState@PAGE+2376
	str	w19, [x8, _gState@PAGEOFF+2376]
Lloh1705:
	adrp	x0, _gLock@PAGE
Lloh1706:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Lloh1707:
	adrp	x8, _gSendEventActive@PAGE
Lloh1708:
	add	x8, x8, _gSendEventActive@PAGEOFF
	ldar	w8, [x8]
	cbz	w8, LBB38_7
; %bb.6:
	mov	w0, #0                          ; =0x0
	bl	_tg_send_event_set_active
LBB38_7:
	mov	x0, x19
	bl	_tg_sync_window
	bl	_tg_schedule_rings
Lloh1709:
	adrp	x8, _g_inj_sbpid@GOTPAGE
Lloh1710:
	ldr	x8, [x8, _g_inj_sbpid@GOTPAGEOFF]
Lloh1711:
	ldr	x8, [x8]
	adrp	x9, _gAppliedSBpid@PAGE
	str	x8, [x9, _gAppliedSBpid@PAGEOFF]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh1699, Lloh1700
	.loh AdrpAdd	Lloh1701, Lloh1702
	.loh AdrpAdd	Lloh1703, Lloh1704
	.loh AdrpAdd	Lloh1707, Lloh1708
	.loh AdrpAdd	Lloh1705, Lloh1706
	.loh AdrpLdrGotLdr	Lloh1709, Lloh1710, Lloh1711
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function touchguard_primitive_start_recording
lCPI39_0:
	.quad	0x4082c00000000000              ; double 600
lCPI39_1:
	.quad	0x41cdcd6500000000              ; double 1.0E+9
lCPI39_2:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_primitive_start_recording
	.p2align	2
_touchguard_primitive_start_recording:  ; @touchguard_primitive_start_recording
Lfunc_begin27:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception27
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
Lloh1712:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1713:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1714:
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB39_3
; %bb.1:
Lloh1715:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1716:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1717:
	ldr	w8, [x8]
Lloh1718:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1719:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1720:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB39_6
; %bb.2:
Lloh1721:
	adrp	x20, l__unnamed_nsdictionary_.514@PAGE
Lloh1722:
	add	x20, x20, l__unnamed_nsdictionary_.514@PAGEOFF
	b	LBB39_4
LBB39_3:
Lloh1723:
	adrp	x20, l__unnamed_nsdictionary_.507@PAGE
Lloh1724:
	add	x20, x20, l__unnamed_nsdictionary_.507@PAGEOFF
LBB39_4:
	ldur	x8, [x29, #-72]
Lloh1725:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1726:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1727:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB39_40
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
	tbz	x16, #62, Ltmp2590
	brk	#0xc471
Ltmp2590:
	b	_objc_autoreleaseReturnValue
LBB39_6:
Ltmp1654:
	mov.16b	v8, v0
	bl	_tg_check_failures
Ltmp1655:
; %bb.7:
Ltmp1656:
	bl	_tg_drop_stale_window_if_needed
Ltmp1657:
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
Lloh1728:
	adrp	x9, lCPI39_0@PAGE
Lloh1729:
	ldr	d1, [x9, lCPI39_0@PAGEOFF]
	fcmp	d0, d1
	fcsel	d1, d1, d0, gt
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x8, x9
	fmov	d2, #5.00000000
	fccmp	d0, d2, #8, le
	fcsel	d8, d2, d1, mi
Ltmp1659:
Lloh1730:
	adrp	x0, _gLock@PAGE
Lloh1731:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1660:
; %bb.9:
	adrp	x19, _gPoints@PAGE
	ldr	x8, [x19, _gPoints@PAGEOFF]
	cbnz	x8, LBB39_11
; %bb.10:
	mov	w0, #8192                       ; =0x2000
	mov	w1, #16                         ; =0x10
	bl	_calloc
	str	x0, [x19, _gPoints@PAGEOFF]
	cbz	x0, LBB39_39
LBB39_11:
Lloh1732:
	adrp	x8, _gPointCount@PAGE
	str	wzr, [x8, _gPointCount@PAGEOFF]
Lloh1733:
	adrp	x8, _gState@PAGE+2380
Lloh1734:
	add	x8, x8, _gState@PAGEOFF+2380
	strh	wzr, [x8, #212]
	strb	wzr, [x8, #214]
	stur	xzr, [x8, #36]
	stur	xzr, [x8, #28]
	movi.2d	v0, #0000000000000000
	stur	q0, [x8, #92]
	stur	q0, [x8, #108]
	stur	q0, [x8, #124]
	stur	q0, [x8, #140]
	stur	q0, [x8, #156]
	stur	q0, [x8, #172]
	mov	w9, #1                          ; =0x1
	strb	w9, [x8]
Ltmp1661:
	bl	_CACurrentMediaTime
Ltmp1662:
; %bb.12:
Lloh1735:
	adrp	x8, _gState@PAGE+2376
Lloh1736:
	add	x8, x8, _gState@PAGEOFF+2376
	fadd	d1, d8, d0
	stp	d0, d1, [x8, #16]
	ldr	w9, [x8, #8]
	add	w21, w9, #1
	str	w21, [x8, #8]
	ldrb	w9, [x8, #219]
	cmp	w9, #0
	mov	w10, #2                         ; =0x2
	csel	w10, wzr, w10, ne
	str	w10, [x8]
	eor	w20, w9, #0x1
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	w20, [x8, _gPrimitiveRecording@PAGEOFF]
LBB39_13:
Ltmp1663:
Lloh1737:
	adrp	x0, _gLock@PAGE
Lloh1738:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1664:
; %bb.14:
	ldr	x8, [x19, _gPoints@PAGEOFF]
	cbz	x8, LBB39_30
; %bb.15:
	tbz	w20, #0, LBB39_31
; %bb.16:
Ltmp1671:
	bl	_tg_window_ensure
Ltmp1672:
; %bb.17:
	tbz	w0, #0, LBB39_34
; %bb.18:
Ltmp1681:
	mov	w0, #1                          ; =0x1
	bl	_tg_window_show
Ltmp1682:
; %bb.19:
Ltmp1683:
	bl	_tg_start_timer
Ltmp1684:
; %bb.20:
Ltmp1685:
	bl	_tg_schedule_rings
Ltmp1686:
; %bb.21:
Ltmp1687:
	mov	w0, #1                          ; =0x1
	bl	_tg_send_event_set_active
Ltmp1688:
; %bb.22:
	adrp	x22, _gScriptOwner@PAGE
	ldr	x8, [x22, _gScriptOwner@PAGEOFF]
Lloh1739:
	adrp	x23, l__unnamed_cfstring_.457@PAGE
Lloh1740:
	add	x23, x23, l__unnamed_cfstring_.457@PAGEOFF
	cmp	x8, #0
	csel	x8, x23, x8, eq
	adrp	x9, _gWindowShown@PAGE
	ldrb	w9, [x9, _gWindowShown@PAGEOFF]
Lloh1741:
	adrp	x10, _gBounds@PAGE+16
Lloh1742:
	add	x10, x10, _gBounds@PAGEOFF+16
	ldp	d0, d1, [x10]
	adrp	x10, _gSendEventInstalled@PAGE
	ldrb	w10, [x10, _gSendEventInstalled@PAGEOFF]
Lloh1743:
	adrp	x11, _gSendEventActive@PAGE
Lloh1744:
	add	x11, x11, _gSendEventActive@PAGEOFF
	ldar	w11, [x11]
	cmp	w11, #0
	cset	w11, ne
Ltmp1689:
	stp	d0, d1, [sp, #24]
	stp	x8, x9, [sp, #8]
	str	d8, [sp]
Lloh1745:
	adrp	x0, l__unnamed_cfstring_.524@PAGE
Lloh1746:
	add	x0, x0, l__unnamed_cfstring_.524@PAGEOFF
	stp	x10, x11, [sp, #40]
	bl	_rl_log
Ltmp1690:
; %bb.23:
Lloh1747:
	adrp	x8, lCPI39_1@PAGE
Lloh1748:
	ldr	d0, [x8, lCPI39_1@PAGEOFF]
	fmul	d0, d8, d0
	fcvtzs	x1, d0
	mov	x0, #0                          ; =0x0
	bl	_dispatch_time
	mov	x20, x0
Ltmp1691:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1692:
; %bb.24:
	mov	x19, x0
	add	x8, sp, #56
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #56]
Lloh1749:
	adrp	x9, lCPI39_2@PAGE
Lloh1750:
	ldr	d0, [x9, lCPI39_2@PAGEOFF]
	str	d0, [sp, #64]
	add	x8, x8, #16
Lloh1751:
	adrp	x9, "___block_descriptor_44_e5_v8?0l"@PAGE
Lloh1752:
	add	x9, x9, "___block_descriptor_44_e5_v8?0l"@PAGEOFF
	adrp	x16, ___touchguard_primitive_start_recording_block_invoke@PAGE
	add	x16, x16, ___touchguard_primitive_start_recording_block_invoke@PAGEOFF
	pacia	x16, x8
	stp	x16, x9, [sp, #72]
	str	w21, [sp, #96]
	str	d8, [sp, #88]
Ltmp1693:
	add	x0, sp, #56
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1694:
; %bb.25:
	mov	x21, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	bl	_dispatch_after
Ltmp1695:
	mov	x0, x21
	bl	_objc_release
Ltmp1696:
; %bb.26:
Ltmp1697:
	mov	x0, x19
	bl	_objc_release
Ltmp1698:
; %bb.27:
Lloh1753:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh1754:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
Lloh1755:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh1756:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
	str	x9, [sp, #160]
Lloh1757:
	adrp	x9, l__unnamed_cfstring_.533@PAGE
Lloh1758:
	add	x9, x9, l__unnamed_cfstring_.533@PAGEOFF
	stp	x8, x9, [sp, #136]
Lloh1759:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh1760:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1761:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.254@PAGE
Lloh1762:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.254@PAGEOFF]
Ltmp1699:
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1700:
; %bb.28:
	mov	x19, x0
Lloh1763:
	adrp	x8, l__unnamed_cfstring_.536@PAGE
Lloh1764:
	add	x8, x8, l__unnamed_cfstring_.536@PAGEOFF
	str	x8, [sp, #152]
	ldr	x8, [x22, _gScriptOwner@PAGEOFF]
	cmp	x8, #0
	csel	x8, x23, x8, eq
	stp	x0, x8, [sp, #168]
Lloh1765:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1766:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh1767:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh1768:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp1701:
	add	x2, sp, #160
	add	x3, sp, #136
	mov	w4, #3                          ; =0x3
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1702:
; %bb.29:
Ltmp1723:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
Ltmp1724:
	b	LBB39_4
LBB39_30:
Lloh1769:
	adrp	x20, l__unnamed_nsdictionary_.518@PAGE
Lloh1770:
	add	x20, x20, l__unnamed_nsdictionary_.518@PAGEOFF
	b	LBB39_4
LBB39_31:
Ltmp1665:
Lloh1771:
	adrp	x0, _gLock@PAGE
Lloh1772:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1666:
; %bb.32:
Lloh1773:
	adrp	x8, _gState@PAGE+2376
Lloh1774:
	add	x8, x8, _gState@PAGEOFF+2376
	strb	wzr, [x8, #4]
	ldr	w9, [x8, #8]
	add	w9, w9, #1
	str	w9, [x8, #8]
	str	wzr, [x8]
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Ltmp1667:
Lloh1775:
	adrp	x0, _gLock@PAGE
Lloh1776:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1668:
; %bb.33:
Lloh1777:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh1778:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
Lloh1779:
	adrp	x9, l__unnamed_cfstring_.71@PAGE
Lloh1780:
	add	x9, x9, l__unnamed_cfstring_.71@PAGEOFF
	stp	x8, x9, [x29, #-104]
Lloh1781:
	adrp	x8, _gLastError@PAGE
Lloh1782:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh1783:
	adrp	x9, l__unnamed_cfstring_.521@PAGE
Lloh1784:
	add	x9, x9, l__unnamed_cfstring_.521@PAGEOFF
	cmp	x8, #0
	csel	x8, x9, x8, eq
Lloh1785:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1786:
	ldr	x9, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
	stp	x9, x8, [x29, #-88]
Lloh1787:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1788:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh1789:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh1790:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp1669:
	sub	x2, x29, #88
	sub	x3, x29, #104
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1670:
	b	LBB39_38
LBB39_34:
Ltmp1673:
Lloh1791:
	adrp	x0, _gLock@PAGE
Lloh1792:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1674:
; %bb.35:
Lloh1793:
	adrp	x8, _gState@PAGE+2376
Lloh1794:
	add	x8, x8, _gState@PAGEOFF+2376
	strb	wzr, [x8, #4]
	ldr	w9, [x8, #8]
	add	w9, w9, #1
	str	w9, [x8, #8]
	str	wzr, [x8]
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Ltmp1675:
Lloh1795:
	adrp	x0, _gLock@PAGE
Lloh1796:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1676:
; %bb.36:
	adrp	x19, _gLastError@PAGE
	ldr	x8, [x19, _gLastError@PAGEOFF]
Lloh1797:
	adrp	x9, l__unnamed_cfstring_.37@PAGE
Lloh1798:
	add	x9, x9, l__unnamed_cfstring_.37@PAGEOFF
	cmp	x8, #0
	csel	x0, x9, x8, eq
Ltmp1677:
	bl	_tg_enter_failsafe
Ltmp1678:
; %bb.37:
Lloh1799:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh1800:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
Lloh1801:
	adrp	x9, l__unnamed_cfstring_.71@PAGE
Lloh1802:
	add	x9, x9, l__unnamed_cfstring_.71@PAGEOFF
	stp	x8, x9, [x29, #-136]
	ldr	x8, [x19, _gLastError@PAGEOFF]
Lloh1803:
	adrp	x9, l__unnamed_cfstring_.40@PAGE
Lloh1804:
	add	x9, x9, l__unnamed_cfstring_.40@PAGEOFF
	cmp	x8, #0
	csel	x8, x9, x8, eq
Lloh1805:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1806:
	ldr	x9, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
	stp	x9, x8, [x29, #-120]
Lloh1807:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1808:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh1809:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh1810:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp1679:
	sub	x2, x29, #120
	sub	x3, x29, #136
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1680:
LBB39_38:
	mov	x20, x0
	b	LBB39_4
LBB39_39:
	mov	w21, #0                         ; =0x0
	mov	w20, #0                         ; =0x0
	b	LBB39_13
LBB39_40:
	bl	___stack_chk_fail
LBB39_41:
Ltmp1658:
	mov	x19, x0
	cbnz	w1, LBB39_43
	b	LBB39_56
LBB39_42:
Ltmp1703:
	mov	x19, x0
LBB39_43:
	cmp	w1, #1
	b.ne	LBB39_56
; %bb.44:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Ltmp1704:
Lloh1811:
	adrp	x0, _gLock@PAGE
Lloh1812:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1705:
; %bb.45:
Lloh1813:
	adrp	x8, _gState@PAGE+2376
Lloh1814:
	add	x8, x8, _gState@PAGEOFF+2376
	strb	wzr, [x8, #4]
	str	wzr, [x8]
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Ltmp1706:
Lloh1815:
	adrp	x0, _gLock@PAGE
Lloh1816:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1707:
; %bb.46:
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1817:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh1818:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp1708:
	str	x19, [sp]
Lloh1819:
	adrp	x2, l__unnamed_cfstring_.539@PAGE
Lloh1820:
	add	x2, x2, l__unnamed_cfstring_.539@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1709:
; %bb.47:
Ltmp1710:
	mov	x21, x0
	bl	_tg_enter_failsafe
Ltmp1711:
; %bb.48:
Ltmp1712:
	mov	x0, x21
	bl	_objc_release
Ltmp1713:
; %bb.49:
Lloh1821:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh1822:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
Lloh1823:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1824:
	ldr	x10, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1825:
	adrp	x9, l__unnamed_cfstring_.71@PAGE
Lloh1826:
	add	x9, x9, l__unnamed_cfstring_.71@PAGEOFF
	str	x8, [sp, #104]
	stp	x9, x10, [sp, #112]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp1714:
	str	x19, [sp]
Lloh1827:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh1828:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1715:
; %bb.50:
	mov	x21, x0
	str	x0, [sp, #128]
Lloh1829:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1830:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh1831:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh1832:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp1716:
	add	x2, sp, #120
	add	x3, sp, #104
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1717:
; %bb.51:
Ltmp1719:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1720:
; %bb.52:
Ltmp1721:
	mov	x0, x19
	bl	_objc_release
Ltmp1722:
; %bb.53:
	bl	_objc_end_catch
	b	LBB39_4
LBB39_54:
Ltmp1718:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB39_56
LBB39_55:
Ltmp1725:
	mov	x19, x0
LBB39_56:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1712, Lloh1713, Lloh1714
	.loh AdrpLdrGotLdr	Lloh1718, Lloh1719, Lloh1720
	.loh AdrpLdrGotLdr	Lloh1715, Lloh1716, Lloh1717
	.loh AdrpAdd	Lloh1721, Lloh1722
	.loh AdrpAdd	Lloh1723, Lloh1724
	.loh AdrpLdrGotLdr	Lloh1725, Lloh1726, Lloh1727
	.loh AdrpAdd	Lloh1730, Lloh1731
	.loh AdrpLdr	Lloh1728, Lloh1729
	.loh AdrpAdd	Lloh1733, Lloh1734
	.loh AdrpAdrp	Lloh1732, Lloh1733
	.loh AdrpAdd	Lloh1735, Lloh1736
	.loh AdrpAdd	Lloh1737, Lloh1738
	.loh AdrpAdd	Lloh1745, Lloh1746
	.loh AdrpAdd	Lloh1743, Lloh1744
	.loh AdrpAdd	Lloh1741, Lloh1742
	.loh AdrpAdd	Lloh1739, Lloh1740
	.loh AdrpLdr	Lloh1747, Lloh1748
	.loh AdrpAdd	Lloh1751, Lloh1752
	.loh AdrpAdrp	Lloh1749, Lloh1751
	.loh AdrpLdr	Lloh1749, Lloh1750
	.loh AdrpLdr	Lloh1761, Lloh1762
	.loh AdrpAdrp	Lloh1759, Lloh1761
	.loh AdrpLdr	Lloh1759, Lloh1760
	.loh AdrpAdd	Lloh1757, Lloh1758
	.loh AdrpLdrGot	Lloh1755, Lloh1756
	.loh AdrpAdd	Lloh1753, Lloh1754
	.loh AdrpLdr	Lloh1767, Lloh1768
	.loh AdrpAdrp	Lloh1765, Lloh1767
	.loh AdrpLdr	Lloh1765, Lloh1766
	.loh AdrpAdd	Lloh1763, Lloh1764
	.loh AdrpAdd	Lloh1769, Lloh1770
	.loh AdrpAdd	Lloh1771, Lloh1772
	.loh AdrpAdd	Lloh1775, Lloh1776
	.loh AdrpAdd	Lloh1773, Lloh1774
	.loh AdrpLdr	Lloh1789, Lloh1790
	.loh AdrpAdrp	Lloh1787, Lloh1789
	.loh AdrpLdr	Lloh1787, Lloh1788
	.loh AdrpLdrGot	Lloh1785, Lloh1786
	.loh AdrpAdd	Lloh1783, Lloh1784
	.loh AdrpLdr	Lloh1781, Lloh1782
	.loh AdrpAdd	Lloh1779, Lloh1780
	.loh AdrpAdd	Lloh1777, Lloh1778
	.loh AdrpAdd	Lloh1791, Lloh1792
	.loh AdrpAdd	Lloh1795, Lloh1796
	.loh AdrpAdd	Lloh1793, Lloh1794
	.loh AdrpAdd	Lloh1797, Lloh1798
	.loh AdrpLdr	Lloh1809, Lloh1810
	.loh AdrpAdrp	Lloh1807, Lloh1809
	.loh AdrpLdr	Lloh1807, Lloh1808
	.loh AdrpLdrGot	Lloh1805, Lloh1806
	.loh AdrpAdd	Lloh1803, Lloh1804
	.loh AdrpAdd	Lloh1801, Lloh1802
	.loh AdrpAdd	Lloh1799, Lloh1800
	.loh AdrpAdd	Lloh1811, Lloh1812
	.loh AdrpAdd	Lloh1815, Lloh1816
	.loh AdrpAdd	Lloh1813, Lloh1814
	.loh AdrpAdd	Lloh1819, Lloh1820
	.loh AdrpLdr	Lloh1817, Lloh1818
	.loh AdrpAdd	Lloh1827, Lloh1828
	.loh AdrpAdd	Lloh1825, Lloh1826
	.loh AdrpAdrp	Lloh1823, Lloh1825
	.loh AdrpLdrGot	Lloh1823, Lloh1824
	.loh AdrpAdd	Lloh1821, Lloh1822
	.loh AdrpLdr	Lloh1831, Lloh1832
	.loh AdrpAdrp	Lloh1829, Lloh1831
	.loh AdrpLdr	Lloh1829, Lloh1830
Lfunc_end27:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table39:
Lexception27:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase27-Lttbaseref27
Lttbaseref27:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end27-Lcst_begin27
Lcst_begin27:
	.uleb128 Lfunc_begin27-Lfunc_begin27    ; >> Call Site 1 <<
	.uleb128 Ltmp1654-Lfunc_begin27         ;   Call between Lfunc_begin27 and Ltmp1654
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1654-Lfunc_begin27         ; >> Call Site 2 <<
	.uleb128 Ltmp1657-Ltmp1654              ;   Call between Ltmp1654 and Ltmp1657
	.uleb128 Ltmp1658-Lfunc_begin27         ;     jumps to Ltmp1658
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1659-Lfunc_begin27         ; >> Call Site 3 <<
	.uleb128 Ltmp1694-Ltmp1659              ;   Call between Ltmp1659 and Ltmp1694
	.uleb128 Ltmp1703-Lfunc_begin27         ;     jumps to Ltmp1703
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1695-Lfunc_begin27         ; >> Call Site 4 <<
	.uleb128 Ltmp1698-Ltmp1695              ;   Call between Ltmp1695 and Ltmp1698
	.uleb128 Ltmp1725-Lfunc_begin27         ;     jumps to Ltmp1725
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1699-Lfunc_begin27         ; >> Call Site 5 <<
	.uleb128 Ltmp1702-Ltmp1699              ;   Call between Ltmp1699 and Ltmp1702
	.uleb128 Ltmp1703-Lfunc_begin27         ;     jumps to Ltmp1703
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1723-Lfunc_begin27         ; >> Call Site 6 <<
	.uleb128 Ltmp1724-Ltmp1723              ;   Call between Ltmp1723 and Ltmp1724
	.uleb128 Ltmp1725-Lfunc_begin27         ;     jumps to Ltmp1725
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1665-Lfunc_begin27         ; >> Call Site 7 <<
	.uleb128 Ltmp1680-Ltmp1665              ;   Call between Ltmp1665 and Ltmp1680
	.uleb128 Ltmp1703-Lfunc_begin27         ;     jumps to Ltmp1703
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1680-Lfunc_begin27         ; >> Call Site 8 <<
	.uleb128 Ltmp1704-Ltmp1680              ;   Call between Ltmp1680 and Ltmp1704
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1704-Lfunc_begin27         ; >> Call Site 9 <<
	.uleb128 Ltmp1711-Ltmp1704              ;   Call between Ltmp1704 and Ltmp1711
	.uleb128 Ltmp1718-Lfunc_begin27         ;     jumps to Ltmp1718
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1712-Lfunc_begin27         ; >> Call Site 10 <<
	.uleb128 Ltmp1713-Ltmp1712              ;   Call between Ltmp1712 and Ltmp1713
	.uleb128 Ltmp1725-Lfunc_begin27         ;     jumps to Ltmp1725
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1714-Lfunc_begin27         ; >> Call Site 11 <<
	.uleb128 Ltmp1717-Ltmp1714              ;   Call between Ltmp1714 and Ltmp1717
	.uleb128 Ltmp1718-Lfunc_begin27         ;     jumps to Ltmp1718
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1719-Lfunc_begin27         ; >> Call Site 12 <<
	.uleb128 Ltmp1722-Ltmp1719              ;   Call between Ltmp1719 and Ltmp1722
	.uleb128 Ltmp1725-Lfunc_begin27         ;     jumps to Ltmp1725
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1722-Lfunc_begin27         ; >> Call Site 13 <<
	.uleb128 Lfunc_end27-Ltmp1722           ;   Call between Ltmp1722 and Lfunc_end27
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
Ltmp2591:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2591
Lttbase27:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __touchguard_primitive_start_recording_block_invoke
___touchguard_primitive_start_recording_block_invoke: ; @__touchguard_primitive_start_recording_block_invoke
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
	mov	x19, x0
Ltmp1726:
Lloh1833:
	adrp	x0, _gLock@PAGE
Lloh1834:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1727:
; %bb.1:
	adrp	x8, _gState@PAGE+2380
	ldrb	w8, [x8, _gState@PAGEOFF+2380]
	cmp	w8, #1
	b.ne	LBB40_4
; %bb.2:
Lloh1835:
	adrp	x8, _gState@PAGE+2384
Lloh1836:
	ldr	w8, [x8, _gState@PAGEOFF+2384]
	ldr	w9, [x19, #40]
	cmp	w8, w9
	b.ne	LBB40_4
; %bb.3:
	adrp	x8, _gPrimitiveRecording@PAGE
	ldrb	w20, [x8, _gPrimitiveRecording@PAGEOFF]
	b	LBB40_5
LBB40_4:
	mov	w20, #0                         ; =0x0
LBB40_5:
Ltmp1728:
Lloh1837:
	adrp	x0, _gLock@PAGE
Lloh1838:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1729:
; %bb.6:
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	and	w8, w20, w8
	tbz	w8, #0, LBB40_9
; %bb.7:
	ldr	d0, [x19, #32]
Ltmp1730:
	str	d0, [sp]
Lloh1839:
	adrp	x0, l__unnamed_cfstring_.527@PAGE
Lloh1840:
	add	x0, x0, l__unnamed_cfstring_.527@PAGEOFF
	bl	_rl_log
Ltmp1731:
; %bb.8:
Ltmp1732:
	bl	_touchguard_primitive_stop_recording
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp1733:
LBB40_9:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB40_10:
Ltmp1734:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB40_15
; %bb.11:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1841:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1842:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1843:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh1844:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp1735:
	str	x19, [sp]
Lloh1845:
	adrp	x2, l__unnamed_cfstring_.530@PAGE
Lloh1846:
	add	x2, x2, l__unnamed_cfstring_.530@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1736:
; %bb.12:
Ltmp1737:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp1738:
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
	tbz	x16, #62, Ltmp2592
	brk	#0xc471
Ltmp2592:
	b	_objc_end_catch
LBB40_14:
Ltmp1739:
	mov	x19, x0
	bl	_objc_end_catch
LBB40_15:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1833, Lloh1834
	.loh AdrpLdr	Lloh1835, Lloh1836
	.loh AdrpAdd	Lloh1837, Lloh1838
	.loh AdrpAdd	Lloh1839, Lloh1840
	.loh AdrpAdd	Lloh1845, Lloh1846
	.loh AdrpLdr	Lloh1843, Lloh1844
	.loh AdrpAdrp	Lloh1841, Lloh1843
	.loh AdrpLdr	Lloh1841, Lloh1842
Lfunc_end28:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table40:
Lexception28:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase28-Lttbaseref28
Lttbaseref28:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end28-Lcst_begin28
Lcst_begin28:
	.uleb128 Ltmp1726-Lfunc_begin28         ; >> Call Site 1 <<
	.uleb128 Ltmp1733-Ltmp1726              ;   Call between Ltmp1726 and Ltmp1733
	.uleb128 Ltmp1734-Lfunc_begin28         ;     jumps to Ltmp1734
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1733-Lfunc_begin28         ; >> Call Site 2 <<
	.uleb128 Ltmp1735-Ltmp1733              ;   Call between Ltmp1733 and Ltmp1735
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1735-Lfunc_begin28         ; >> Call Site 3 <<
	.uleb128 Ltmp1738-Ltmp1735              ;   Call between Ltmp1735 and Ltmp1738
	.uleb128 Ltmp1739-Lfunc_begin28         ;     jumps to Ltmp1739
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1738-Lfunc_begin28         ; >> Call Site 4 <<
	.uleb128 Lfunc_end28-Ltmp1738           ;   Call between Ltmp1738 and Lfunc_end28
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
Ltmp2593:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2593
Lttbase28:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_primitive_stop_recording ; -- Begin function touchguard_primitive_stop_recording
	.p2align	2
_touchguard_primitive_stop_recording:   ; @touchguard_primitive_stop_recording
Lfunc_begin29:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception29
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
Lloh1847:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1848:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1849:
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB41_35
; %bb.1:
Ltmp1740:
	bl	_tg_check_failures
Ltmp1741:
; %bb.2:
Ltmp1742:
	bl	_tg_drop_stale_window_if_needed
Ltmp1743:
; %bb.3:
Ltmp1744:
	mov	w0, #0                          ; =0x0
	bl	_tg_send_event_set_active
Ltmp1745:
; %bb.4:
Ltmp1747:
Lloh1850:
	adrp	x0, _gLock@PAGE
Lloh1851:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1748:
; %bb.5:
Lloh1852:
	adrp	x8, _gState@PAGE+2380
Lloh1853:
	add	x8, x8, _gState@PAGEOFF+2380
	ldrb	w20, [x8]
	strb	wzr, [x8]
	ldr	w9, [x8, #4]
	add	w9, w9, #1
	str	w9, [x8, #4]
Lloh1854:
	adrp	x9, _gPrimitiveRecording@PAGE
	strb	wzr, [x9, _gPrimitiveRecording@PAGEOFF]
Lloh1855:
	adrp	x9, _gPointCount@PAGE
Lloh1856:
	ldr	w19, [x9, _gPointCount@PAGEOFF]
	ldur	d10, [x8, #36]
	ldur	d9, [x8, #28]
	ldur	d15, [x8, #92]
	ldur	d14, [x8, #100]
	ldur	d13, [x8, #116]
	ldur	d12, [x8, #140]
	ldur	d1, [x8, #148]
	ldur	d0, [x8, #156]
	str	d0, [sp, #120]                  ; 8-byte Folded Spill
	ldur	d0, [x8, #164]
	stp	d0, d1, [sp, #128]              ; 16-byte Folded Spill
	ldur	d8, [x8, #172]
	ldur	d11, [x8, #180]
Ltmp1749:
Lloh1857:
	adrp	x0, _gLock@PAGE
Lloh1858:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1750:
; %bb.6:
	fcvtzs	w21, d10
	fcvtzs	w8, d8
Ltmp1751:
	ldp	d1, d0, [sp, #120]              ; 16-byte Folded Reload
	stp	d0, d1, [sp, #72]
	ldr	d0, [sp, #136]                  ; 8-byte Folded Reload
	stp	d11, d0, [sp, #56]
	stp	d13, d12, [sp, #40]
	stp	d15, d14, [sp, #24]
	stp	x21, x8, [sp, #8]
Lloh1859:
	adrp	x0, l__unnamed_cfstring_.546@PAGE
Lloh1860:
	add	x0, x0, l__unnamed_cfstring_.546@PAGEOFF
	str	x19, [sp]
	bl	_rl_log
Ltmp1752:
; %bb.7:
Ltmp1753:
	bl	_tg_apply_effective_state
Ltmp1754:
; %bb.8:
Lloh1861:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh1862:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
Lloh1863:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh1864:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
	str	x9, [sp, #288]
Lloh1865:
	adrp	x9, l__unnamed_cfstring_.100@PAGE
Lloh1866:
	add	x9, x9, l__unnamed_cfstring_.100@PAGEOFF
	stp	x8, x9, [sp, #176]
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1867:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh1868:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
Ltmp1755:
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]                  ; 8-byte Folded Spill
Ltmp1756:
; %bb.9:
	ldr	x8, [sp, #112]                  ; 8-byte Folded Reload
	str	x8, [sp, #296]
Lloh1869:
	adrp	x8, l__unnamed_cfstring_.106@PAGE
Lloh1870:
	add	x8, x8, l__unnamed_cfstring_.106@PAGEOFF
	str	x8, [sp, #192]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1871:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh1872:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
Ltmp1757:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
Ltmp1758:
; %bb.10:
	ldr	x8, [sp, #104]                  ; 8-byte Folded Reload
	str	x8, [sp, #304]
Lloh1873:
	adrp	x8, l__unnamed_cfstring_.111@PAGE
Lloh1874:
	add	x8, x8, l__unnamed_cfstring_.111@PAGEOFF
	str	x8, [sp, #200]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1759:
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]                   ; 8-byte Folded Spill
Ltmp1760:
; %bb.11:
	ldr	x8, [sp, #96]                   ; 8-byte Folded Reload
	str	x8, [sp, #312]
Lloh1875:
	adrp	x8, l__unnamed_cfstring_.549@PAGE
Lloh1876:
	add	x8, x8, l__unnamed_cfstring_.549@PAGEOFF
	str	x8, [sp, #208]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	fcvtzs	x2, d9
Lloh1877:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.125@PAGE
Lloh1878:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.125@PAGEOFF]
Ltmp1761:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
Ltmp1762:
; %bb.12:
	ldr	x8, [sp, #88]                   ; 8-byte Folded Reload
	str	x8, [sp, #320]
Lloh1879:
	adrp	x8, l__unnamed_cfstring_.552@PAGE
Lloh1880:
	add	x8, x8, l__unnamed_cfstring_.552@PAGEOFF
	str	x8, [sp, #216]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	fcvtzs	x2, d8
Ltmp1763:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1764:
; %bb.13:
	mov	x23, x0
	str	x0, [sp, #328]
Lloh1881:
	adrp	x8, l__unnamed_cfstring_.281@PAGE
Lloh1882:
	add	x8, x8, l__unnamed_cfstring_.281@PAGEOFF
	str	x8, [sp, #224]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	fcvtzs	x2, d15
Ltmp1765:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1766:
; %bb.14:
	mov	x24, x0
	str	x0, [sp, #336]
Lloh1883:
	adrp	x8, l__unnamed_cfstring_.284@PAGE
Lloh1884:
	add	x8, x8, l__unnamed_cfstring_.284@PAGEOFF
	str	x8, [sp, #232]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	fcvtzs	x2, d14
Ltmp1767:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1768:
; %bb.15:
	mov	x25, x0
	str	x0, [sp, #344]
Lloh1885:
	adrp	x8, l__unnamed_cfstring_.555@PAGE
Lloh1886:
	add	x8, x8, l__unnamed_cfstring_.555@PAGEOFF
	str	x8, [sp, #240]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	fcvtzs	x2, d13
Ltmp1769:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1770:
; %bb.16:
	mov	x27, x0
	str	x0, [sp, #352]
Lloh1887:
	adrp	x8, l__unnamed_cfstring_.424@PAGE
Lloh1888:
	add	x8, x8, l__unnamed_cfstring_.424@PAGEOFF
	str	x8, [sp, #248]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	fcvtzs	x2, d12
Ltmp1771:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1772:
; %bb.17:
	mov	x28, x0
	str	x0, [sp, #360]
Lloh1889:
	adrp	x8, l__unnamed_cfstring_.427@PAGE
Lloh1890:
	add	x8, x8, l__unnamed_cfstring_.427@PAGEOFF
	str	x8, [sp, #256]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	fcvtzs	x2, d11
Ltmp1773:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1774:
; %bb.18:
	mov	x19, x0
	str	x0, [sp, #368]
Lloh1891:
	adrp	x8, l__unnamed_cfstring_.430@PAGE
Lloh1892:
	add	x8, x8, l__unnamed_cfstring_.430@PAGEOFF
	str	x8, [sp, #264]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #136]                  ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1775:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1776:
; %bb.19:
	mov	x20, x0
	str	x0, [sp, #376]
Lloh1893:
	adrp	x8, l__unnamed_cfstring_.433@PAGE
Lloh1894:
	add	x8, x8, l__unnamed_cfstring_.433@PAGEOFF
	str	x8, [sp, #272]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #128]                  ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1777:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1778:
; %bb.20:
	mov	x21, x0
	str	x0, [sp, #384]
Lloh1895:
	adrp	x8, l__unnamed_cfstring_.436@PAGE
Lloh1896:
	add	x8, x8, l__unnamed_cfstring_.436@PAGEOFF
	str	x8, [sp, #280]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #120]                  ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1779:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1780:
; %bb.21:
	mov	x22, x0
	str	x0, [sp, #392]
Lloh1897:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1898:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh1899:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh1900:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp1781:
	add	x2, sp, #288
	add	x3, sp, #176
	mov	w4, #14                         ; =0xe
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1782:
; %bb.22:
Ltmp1799:
	mov	x26, x0
	mov	x0, x22
	bl	_objc_release
Ltmp1800:
; %bb.23:
Ltmp1801:
	mov	x0, x21
	bl	_objc_release
Ltmp1802:
; %bb.24:
Ltmp1803:
	mov	x0, x20
	bl	_objc_release
Ltmp1804:
; %bb.25:
Ltmp1805:
	mov	x0, x19
	bl	_objc_release
Ltmp1806:
; %bb.26:
Ltmp1807:
	mov	x0, x28
	bl	_objc_release
Ltmp1808:
; %bb.27:
Ltmp1809:
	mov	x0, x27
	bl	_objc_release
Ltmp1810:
; %bb.28:
Ltmp1811:
	mov	x0, x25
	bl	_objc_release
Ltmp1812:
; %bb.29:
Ltmp1813:
	mov	x0, x24
	bl	_objc_release
Ltmp1814:
; %bb.30:
Ltmp1815:
	mov	x0, x23
	bl	_objc_release
Ltmp1816:
; %bb.31:
Ltmp1817:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1818:
; %bb.32:
Ltmp1819:
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1820:
; %bb.33:
Ltmp1821:
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1822:
; %bb.34:
Ltmp1823:
	ldr	x0, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1824:
	b	LBB41_36
LBB41_35:
Lloh1901:
	adrp	x26, l__unnamed_nsdictionary_.543@PAGE
Lloh1902:
	add	x26, x26, l__unnamed_nsdictionary_.543@PAGEOFF
LBB41_36:
	ldur	x8, [x29, #-160]
Lloh1903:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1904:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1905:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB41_38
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
	tbz	x16, #62, Ltmp2594
	brk	#0xc471
Ltmp2594:
	b	_objc_autoreleaseReturnValue
LBB41_38:
	bl	___stack_chk_fail
LBB41_39:
Ltmp1746:
	mov	x19, x0
	cbnz	w1, LBB41_41
	b	LBB41_52
LBB41_40:
Ltmp1783:
	mov	x19, x0
LBB41_41:
	cmp	w1, #1
	b.ne	LBB41_52
; %bb.42:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1906:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh1907:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp1784:
	str	x19, [sp]
Lloh1908:
	adrp	x2, l__unnamed_cfstring_.558@PAGE
Lloh1909:
	add	x2, x2, l__unnamed_cfstring_.558@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1785:
; %bb.43:
Ltmp1786:
	mov	x21, x0
	bl	_tg_enter_failsafe
Ltmp1787:
; %bb.44:
Ltmp1788:
	mov	x0, x21
	bl	_objc_release
Ltmp1789:
; %bb.45:
Lloh1910:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh1911:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
Lloh1912:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1913:
	ldr	x10, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1914:
	adrp	x9, l__unnamed_cfstring_.71@PAGE
Lloh1915:
	add	x9, x9, l__unnamed_cfstring_.71@PAGEOFF
	str	x8, [sp, #144]
	stp	x9, x10, [sp, #152]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp1790:
	str	x19, [sp]
Lloh1916:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh1917:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1791:
; %bb.46:
	mov	x20, x0
	str	x0, [sp, #168]
Lloh1918:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1919:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh1920:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh1921:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp1792:
	add	x2, sp, #160
	add	x3, sp, #144
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1793:
; %bb.47:
Ltmp1795:
	mov	x26, x0
	mov	x0, x20
	bl	_objc_release
Ltmp1796:
; %bb.48:
Ltmp1797:
	mov	x0, x19
	bl	_objc_release
Ltmp1798:
; %bb.49:
	bl	_objc_end_catch
	b	LBB41_36
LBB41_50:
Ltmp1794:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB41_52
LBB41_51:
Ltmp1825:
	mov	x19, x0
LBB41_52:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1847, Lloh1848, Lloh1849
	.loh AdrpAdd	Lloh1850, Lloh1851
	.loh AdrpAdd	Lloh1857, Lloh1858
	.loh AdrpLdr	Lloh1855, Lloh1856
	.loh AdrpAdrp	Lloh1854, Lloh1855
	.loh AdrpAdd	Lloh1852, Lloh1853
	.loh AdrpAdd	Lloh1859, Lloh1860
	.loh AdrpLdr	Lloh1867, Lloh1868
	.loh AdrpAdd	Lloh1865, Lloh1866
	.loh AdrpLdrGot	Lloh1863, Lloh1864
	.loh AdrpAdd	Lloh1861, Lloh1862
	.loh AdrpLdr	Lloh1871, Lloh1872
	.loh AdrpAdd	Lloh1869, Lloh1870
	.loh AdrpAdd	Lloh1873, Lloh1874
	.loh AdrpLdr	Lloh1877, Lloh1878
	.loh AdrpAdd	Lloh1875, Lloh1876
	.loh AdrpAdd	Lloh1879, Lloh1880
	.loh AdrpAdd	Lloh1881, Lloh1882
	.loh AdrpAdd	Lloh1883, Lloh1884
	.loh AdrpAdd	Lloh1885, Lloh1886
	.loh AdrpAdd	Lloh1887, Lloh1888
	.loh AdrpAdd	Lloh1889, Lloh1890
	.loh AdrpAdd	Lloh1891, Lloh1892
	.loh AdrpAdd	Lloh1893, Lloh1894
	.loh AdrpAdd	Lloh1895, Lloh1896
	.loh AdrpLdr	Lloh1899, Lloh1900
	.loh AdrpAdrp	Lloh1897, Lloh1899
	.loh AdrpLdr	Lloh1897, Lloh1898
	.loh AdrpAdd	Lloh1901, Lloh1902
	.loh AdrpLdrGotLdr	Lloh1903, Lloh1904, Lloh1905
	.loh AdrpAdd	Lloh1908, Lloh1909
	.loh AdrpLdr	Lloh1906, Lloh1907
	.loh AdrpAdd	Lloh1916, Lloh1917
	.loh AdrpAdd	Lloh1914, Lloh1915
	.loh AdrpAdrp	Lloh1912, Lloh1914
	.loh AdrpLdrGot	Lloh1912, Lloh1913
	.loh AdrpAdd	Lloh1910, Lloh1911
	.loh AdrpLdr	Lloh1920, Lloh1921
	.loh AdrpAdrp	Lloh1918, Lloh1920
	.loh AdrpLdr	Lloh1918, Lloh1919
Lfunc_end29:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table41:
Lexception29:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase29-Lttbaseref29
Lttbaseref29:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end29-Lcst_begin29
Lcst_begin29:
	.uleb128 Ltmp1740-Lfunc_begin29         ; >> Call Site 1 <<
	.uleb128 Ltmp1745-Ltmp1740              ;   Call between Ltmp1740 and Ltmp1745
	.uleb128 Ltmp1746-Lfunc_begin29         ;     jumps to Ltmp1746
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1747-Lfunc_begin29         ; >> Call Site 2 <<
	.uleb128 Ltmp1782-Ltmp1747              ;   Call between Ltmp1747 and Ltmp1782
	.uleb128 Ltmp1783-Lfunc_begin29         ;     jumps to Ltmp1783
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1799-Lfunc_begin29         ; >> Call Site 3 <<
	.uleb128 Ltmp1824-Ltmp1799              ;   Call between Ltmp1799 and Ltmp1824
	.uleb128 Ltmp1825-Lfunc_begin29         ;     jumps to Ltmp1825
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1824-Lfunc_begin29         ; >> Call Site 4 <<
	.uleb128 Ltmp1784-Ltmp1824              ;   Call between Ltmp1824 and Ltmp1784
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1784-Lfunc_begin29         ; >> Call Site 5 <<
	.uleb128 Ltmp1787-Ltmp1784              ;   Call between Ltmp1784 and Ltmp1787
	.uleb128 Ltmp1794-Lfunc_begin29         ;     jumps to Ltmp1794
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1788-Lfunc_begin29         ; >> Call Site 6 <<
	.uleb128 Ltmp1789-Ltmp1788              ;   Call between Ltmp1788 and Ltmp1789
	.uleb128 Ltmp1825-Lfunc_begin29         ;     jumps to Ltmp1825
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1790-Lfunc_begin29         ; >> Call Site 7 <<
	.uleb128 Ltmp1793-Ltmp1790              ;   Call between Ltmp1790 and Ltmp1793
	.uleb128 Ltmp1794-Lfunc_begin29         ;     jumps to Ltmp1794
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1795-Lfunc_begin29         ; >> Call Site 8 <<
	.uleb128 Ltmp1798-Ltmp1795              ;   Call between Ltmp1795 and Ltmp1798
	.uleb128 Ltmp1825-Lfunc_begin29         ;     jumps to Ltmp1825
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1798-Lfunc_begin29         ; >> Call Site 9 <<
	.uleb128 Lfunc_end29-Ltmp1798           ;   Call between Ltmp1798 and Lfunc_end29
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
Ltmp2595:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2595
Lttbase29:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_primitive_take_points ; -- Begin function touchguard_primitive_take_points
	.p2align	2
_touchguard_primitive_take_points:      ; @touchguard_primitive_take_points
Lfunc_begin30:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception30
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
Lloh1922:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1923:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1924:
	ldr	x8, [x8]
	stur	x8, [x29, #-104]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB42_4
; %bb.1:
Ltmp1826:
Lloh1925:
	adrp	x0, _gLock@PAGE
Lloh1926:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1827:
; %bb.2:
	adrp	x23, _gPointCount@PAGE
	ldr	w20, [x23, _gPointCount@PAGEOFF]
Lloh1927:
	adrp	x8, _gState@PAGE+2408
Lloh1928:
	add	x8, x8, _gState@PAGEOFF+2408
	ldp	d8, d9, [x8]
Lloh1929:
	adrp	x8, _gPoints@PAGE
Lloh1930:
	ldr	x19, [x8, _gPoints@PAGEOFF]
	cmp	w20, #1
	ccmp	x19, #0, #4, ge
	b.ne	LBB42_5
; %bb.3:
	mov	w20, #0                         ; =0x0
	mov	x21, #0                         ; =0x0
	b	LBB42_8
LBB42_4:
Lloh1931:
	adrp	x21, l__unnamed_nsdictionary_.562@PAGE
Lloh1932:
	add	x21, x21, l__unnamed_nsdictionary_.562@PAGEOFF
	b	LBB42_27
LBB42_5:
	lsl	x22, x20, #4
	mov	x0, x22
	bl	_malloc
	mov	x21, x0
	cbz	x0, LBB42_7
; %bb.6:
	mov	x0, x21
	mov	x1, x19
	mov	x2, x22
	bl	_memcpy
	b	LBB42_8
LBB42_7:
	mov	w20, #0                         ; =0x0
LBB42_8:
	str	wzr, [x23, _gPointCount@PAGEOFF]
Ltmp1828:
Lloh1933:
	adrp	x0, _gLock@PAGE
Lloh1934:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1829:
; %bb.9:
Lloh1935:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh1936:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
	lsl	w2, w20, #1
Lloh1937:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.564@PAGE
Lloh1938:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.564@PAGEOFF]
Ltmp1831:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1832:
; %bb.10:
	mov	x19, x0
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
	cbz	w20, LBB42_17
; %bb.11:
Lloh1939:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.254@PAGE
Lloh1940:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.254@PAGEOFF]
Lloh1941:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.351@PAGE
Lloh1942:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	mov	w26, w20
	add	x27, x21, #8
LBB42_12:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldur	d0, [x27, #-8]
Ltmp1833:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1834:
; %bb.13:                               ;   in Loop: Header=BB42_12 Depth=1
Ltmp1835:
	mov	x24, x0
	mov	x0, x19
	mov	x1, x23
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1836:
; %bb.14:                               ;   in Loop: Header=BB42_12 Depth=1
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [x27], #16
Ltmp1837:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1838:
; %bb.15:                               ;   in Loop: Header=BB42_12 Depth=1
Ltmp1839:
	mov	x24, x0
	mov	x0, x19
	mov	x1, x23
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1840:
; %bb.16:                               ;   in Loop: Header=BB42_12 Depth=1
	mov	x0, x24
	bl	_objc_release
	subs	x26, x26, #1
	b.ne	LBB42_12
	b	LBB42_18
LBB42_17:
	cbz	x21, LBB42_19
LBB42_18:
	mov	x0, x21
	bl	_free
LBB42_19:
Lloh1943:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh1944:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
Lloh1945:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh1946:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh1947:
	adrp	x10, l__unnamed_cfstring_.357@PAGE
Lloh1948:
	add	x10, x10, l__unnamed_cfstring_.357@PAGEOFF
	str	x9, [sp, #80]
	stp	x8, x10, [sp, #40]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1949:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh1950:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
Ltmp1842:
	mov	x1, x21
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1843:
; %bb.20:
	mov	x20, x0
	fcvtzs	w2, d9
	str	x0, [sp, #88]
Lloh1951:
	adrp	x8, l__unnamed_cfstring_.111@PAGE
Lloh1952:
	add	x8, x8, l__unnamed_cfstring_.111@PAGEOFF
	str	x8, [sp, #56]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1844:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1845:
; %bb.21:
	mov	x22, x0
	str	x0, [sp, #96]
Lloh1953:
	adrp	x8, l__unnamed_cfstring_.549@PAGE
Lloh1954:
	add	x8, x8, l__unnamed_cfstring_.549@PAGEOFF
	str	x8, [sp, #64]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	fcvtzs	x2, d8
Lloh1955:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.125@PAGE
Lloh1956:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.125@PAGEOFF]
Ltmp1846:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1847:
; %bb.22:
	mov	x23, x0
Lloh1957:
	adrp	x8, l__unnamed_cfstring_.106@PAGE
Lloh1958:
	add	x8, x8, l__unnamed_cfstring_.106@PAGEOFF
	str	x8, [sp, #72]
	stp	x0, x19, [sp, #104]
Lloh1959:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1960:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh1961:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh1962:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp1848:
	add	x2, sp, #80
	add	x3, sp, #40
	mov	w4, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1849:
; %bb.23:
Ltmp1860:
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
Ltmp1861:
; %bb.24:
Ltmp1862:
	mov	x0, x22
	bl	_objc_release
Ltmp1863:
; %bb.25:
Ltmp1864:
	mov	x0, x20
	bl	_objc_release
Ltmp1865:
; %bb.26:
Ltmp1866:
	mov	x0, x19
	bl	_objc_release
Ltmp1867:
LBB42_27:
	ldur	x8, [x29, #-104]
Lloh1963:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1964:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1965:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB42_29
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
	tbz	x16, #62, Ltmp2596
	brk	#0xc471
Ltmp2596:
	b	_objc_autoreleaseReturnValue
LBB42_29:
	bl	___stack_chk_fail
LBB42_30:
Ltmp1830:
	b	LBB42_33
LBB42_31:
Ltmp1850:
	b	LBB42_33
LBB42_32:
Ltmp1841:
LBB42_33:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB42_41
; %bb.34:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1966:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh1967:
	add	x11, x8, l__unnamed_cfstring_.68@PAGEOFF
Lloh1968:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1969:
	ldr	x10, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1970:
	adrp	x9, l__unnamed_cfstring_.71@PAGE
Lloh1971:
	add	x9, x9, l__unnamed_cfstring_.71@PAGEOFF
	stp	x9, x10, [sp, #16]
Lloh1972:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1973:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1974:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh1975:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp1851:
	stp	x19, x11, [sp]
Lloh1976:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh1977:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1852:
; %bb.35:
	mov	x20, x0
	str	x0, [sp, #32]
Lloh1978:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1979:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh1980:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh1981:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp1853:
	add	x2, sp, #24
	add	x3, sp, #8
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1854:
; %bb.36:
Ltmp1856:
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
Ltmp1857:
; %bb.37:
Ltmp1858:
	mov	x0, x19
	bl	_objc_release
Ltmp1859:
; %bb.38:
	bl	_objc_end_catch
	b	LBB42_27
LBB42_39:
Ltmp1855:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB42_41
LBB42_40:
Ltmp1868:
	mov	x19, x0
LBB42_41:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1922, Lloh1923, Lloh1924
	.loh AdrpAdd	Lloh1925, Lloh1926
	.loh AdrpLdr	Lloh1929, Lloh1930
	.loh AdrpAdd	Lloh1927, Lloh1928
	.loh AdrpAdd	Lloh1931, Lloh1932
	.loh AdrpAdd	Lloh1933, Lloh1934
	.loh AdrpLdr	Lloh1937, Lloh1938
	.loh AdrpAdrp	Lloh1935, Lloh1937
	.loh AdrpLdr	Lloh1935, Lloh1936
	.loh AdrpLdr	Lloh1941, Lloh1942
	.loh AdrpAdrp	Lloh1939, Lloh1941
	.loh AdrpLdr	Lloh1939, Lloh1940
	.loh AdrpLdr	Lloh1949, Lloh1950
	.loh AdrpAdd	Lloh1947, Lloh1948
	.loh AdrpLdrGot	Lloh1945, Lloh1946
	.loh AdrpAdd	Lloh1943, Lloh1944
	.loh AdrpAdd	Lloh1951, Lloh1952
	.loh AdrpLdr	Lloh1955, Lloh1956
	.loh AdrpAdd	Lloh1953, Lloh1954
	.loh AdrpLdr	Lloh1961, Lloh1962
	.loh AdrpAdrp	Lloh1959, Lloh1961
	.loh AdrpLdr	Lloh1959, Lloh1960
	.loh AdrpAdd	Lloh1957, Lloh1958
	.loh AdrpLdrGotLdr	Lloh1963, Lloh1964, Lloh1965
	.loh AdrpAdd	Lloh1976, Lloh1977
	.loh AdrpLdr	Lloh1974, Lloh1975
	.loh AdrpAdrp	Lloh1972, Lloh1974
	.loh AdrpLdr	Lloh1972, Lloh1973
	.loh AdrpAdd	Lloh1970, Lloh1971
	.loh AdrpAdrp	Lloh1968, Lloh1970
	.loh AdrpLdrGot	Lloh1968, Lloh1969
	.loh AdrpAdrp	Lloh1966, Lloh1972
	.loh AdrpAdd	Lloh1966, Lloh1967
	.loh AdrpLdr	Lloh1980, Lloh1981
	.loh AdrpAdrp	Lloh1978, Lloh1980
	.loh AdrpLdr	Lloh1978, Lloh1979
Lfunc_end30:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table42:
Lexception30:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase30-Lttbaseref30
Lttbaseref30:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end30-Lcst_begin30
Lcst_begin30:
	.uleb128 Ltmp1826-Lfunc_begin30         ; >> Call Site 1 <<
	.uleb128 Ltmp1827-Ltmp1826              ;   Call between Ltmp1826 and Ltmp1827
	.uleb128 Ltmp1830-Lfunc_begin30         ;     jumps to Ltmp1830
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1827-Lfunc_begin30         ; >> Call Site 2 <<
	.uleb128 Ltmp1828-Ltmp1827              ;   Call between Ltmp1827 and Ltmp1828
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1828-Lfunc_begin30         ; >> Call Site 3 <<
	.uleb128 Ltmp1829-Ltmp1828              ;   Call between Ltmp1828 and Ltmp1829
	.uleb128 Ltmp1830-Lfunc_begin30         ;     jumps to Ltmp1830
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1831-Lfunc_begin30         ; >> Call Site 4 <<
	.uleb128 Ltmp1832-Ltmp1831              ;   Call between Ltmp1831 and Ltmp1832
	.uleb128 Ltmp1850-Lfunc_begin30         ;     jumps to Ltmp1850
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1833-Lfunc_begin30         ; >> Call Site 5 <<
	.uleb128 Ltmp1836-Ltmp1833              ;   Call between Ltmp1833 and Ltmp1836
	.uleb128 Ltmp1841-Lfunc_begin30         ;     jumps to Ltmp1841
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1836-Lfunc_begin30         ; >> Call Site 6 <<
	.uleb128 Ltmp1837-Ltmp1836              ;   Call between Ltmp1836 and Ltmp1837
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1837-Lfunc_begin30         ; >> Call Site 7 <<
	.uleb128 Ltmp1840-Ltmp1837              ;   Call between Ltmp1837 and Ltmp1840
	.uleb128 Ltmp1841-Lfunc_begin30         ;     jumps to Ltmp1841
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1840-Lfunc_begin30         ; >> Call Site 8 <<
	.uleb128 Ltmp1842-Ltmp1840              ;   Call between Ltmp1840 and Ltmp1842
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1842-Lfunc_begin30         ; >> Call Site 9 <<
	.uleb128 Ltmp1849-Ltmp1842              ;   Call between Ltmp1842 and Ltmp1849
	.uleb128 Ltmp1850-Lfunc_begin30         ;     jumps to Ltmp1850
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1860-Lfunc_begin30         ; >> Call Site 10 <<
	.uleb128 Ltmp1867-Ltmp1860              ;   Call between Ltmp1860 and Ltmp1867
	.uleb128 Ltmp1868-Lfunc_begin30         ;     jumps to Ltmp1868
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1867-Lfunc_begin30         ; >> Call Site 11 <<
	.uleb128 Ltmp1851-Ltmp1867              ;   Call between Ltmp1867 and Ltmp1851
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1851-Lfunc_begin30         ; >> Call Site 12 <<
	.uleb128 Ltmp1854-Ltmp1851              ;   Call between Ltmp1851 and Ltmp1854
	.uleb128 Ltmp1855-Lfunc_begin30         ;     jumps to Ltmp1855
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1856-Lfunc_begin30         ; >> Call Site 13 <<
	.uleb128 Ltmp1859-Ltmp1856              ;   Call between Ltmp1856 and Ltmp1859
	.uleb128 Ltmp1868-Lfunc_begin30         ;     jumps to Ltmp1868
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1859-Lfunc_begin30         ; >> Call Site 14 <<
	.uleb128 Lfunc_end30-Ltmp1859           ;   Call between Ltmp1859 and Lfunc_end30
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
Ltmp2597:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2597
Lttbase30:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchguard_primitive_release   ; -- Begin function touchguard_primitive_release
	.p2align	2
_touchguard_primitive_release:          ; @touchguard_primitive_release
Lfunc_begin31:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception31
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
	b.ne	LBB43_18
; %bb.1:
Ltmp1869:
Lloh1982:
	adrp	x0, _gLock@PAGE
Lloh1983:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1870:
; %bb.2:
	adrp	x21, _gScriptOwned@PAGE
	ldrb	w8, [x21, _gScriptOwned@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB43_8
; %bb.3:
	cbz	x19, LBB43_9
; %bb.4:
	adrp	x20, _gScriptOwner@PAGE
	ldr	x0, [x20, _gScriptOwner@PAGEOFF]
Lloh1984:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.566@PAGE
Lloh1985:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.566@PAGEOFF]
Ltmp1871:
	bl	_objc_msgSend
Ltmp1872:
; %bb.5:
	cbz	x0, LBB43_9
; %bb.6:
	ldr	x0, [x20, _gScriptOwner@PAGEOFF]
Lloh1986:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.568@PAGE
Lloh1987:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.568@PAGEOFF]
Ltmp1873:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1874:
; %bb.7:
	mov	x20, x0
	b	LBB43_10
LBB43_8:
	mov	w20, #0                         ; =0x0
	b	LBB43_10
LBB43_9:
	mov	w20, #1                         ; =0x1
LBB43_10:
Ltmp1875:
Lloh1988:
	adrp	x0, _gLock@PAGE
Lloh1989:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1876:
; %bb.11:
	tbz	w20, #0, LBB43_18
; %bb.12:
Ltmp1877:
Lloh1990:
	adrp	x0, _gLock@PAGE
Lloh1991:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1878:
; %bb.13:
	strb	wzr, [x21, _gScriptOwned@PAGEOFF]
	adrp	x8, _gScriptOwner@PAGE
	ldr	x0, [x8, _gScriptOwner@PAGEOFF]
	str	xzr, [x8, _gScriptOwner@PAGEOFF]
	bl	_objc_release
Lloh1992:
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Lloh1993:
	adrp	x8, _gState@PAGE+2380
Lloh1994:
	add	x8, x8, _gState@PAGEOFF+2380
	strb	wzr, [x8]
	ldr	w9, [x8, #4]
	add	w9, w9, #1
	str	w9, [x8, #4]
Ltmp1879:
Lloh1995:
	adrp	x0, _gLock@PAGE
Lloh1996:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1880:
; %bb.14:
Lloh1997:
	adrp	x8, _gSendEventActive@PAGE
Lloh1998:
	add	x8, x8, _gSendEventActive@PAGEOFF
	ldar	w8, [x8]
	cbz	w8, LBB43_16
; %bb.15:
Ltmp1881:
	mov	w0, #0                          ; =0x0
	bl	_tg_send_event_set_active
Ltmp1882:
LBB43_16:
Lloh1999:
	adrp	x8, l__unnamed_cfstring_.574@PAGE
Lloh2000:
	add	x8, x8, l__unnamed_cfstring_.574@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
Ltmp1883:
	str	x8, [sp]
Lloh2001:
	adrp	x0, l__unnamed_cfstring_.571@PAGE
Lloh2002:
	add	x0, x0, l__unnamed_cfstring_.571@PAGEOFF
	bl	_rl_log
Ltmp1884:
; %bb.17:
Ltmp1885:
	mov	w0, #1                          ; =0x1
	bl	_tg_apply_state
Ltmp1886:
LBB43_18:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2598
	brk	#0xc471
Ltmp2598:
	b	_objc_release
LBB43_19:
Ltmp1887:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB43_24
; %bb.20:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh2003:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2004:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2005:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh2006:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp1888:
	str	x20, [sp]
Lloh2007:
	adrp	x2, l__unnamed_cfstring_.577@PAGE
Lloh2008:
	add	x2, x2, l__unnamed_cfstring_.577@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1889:
; %bb.21:
Ltmp1890:
	mov	x21, x0
	bl	_tg_enter_failsafe
Ltmp1891:
; %bb.22:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB43_18
LBB43_23:
Ltmp1892:
	mov	x20, x0
	bl	_objc_end_catch
LBB43_24:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1982, Lloh1983
	.loh AdrpLdr	Lloh1984, Lloh1985
	.loh AdrpLdr	Lloh1986, Lloh1987
	.loh AdrpAdd	Lloh1988, Lloh1989
	.loh AdrpAdd	Lloh1990, Lloh1991
	.loh AdrpAdd	Lloh1995, Lloh1996
	.loh AdrpAdd	Lloh1993, Lloh1994
	.loh AdrpAdrp	Lloh1992, Lloh1993
	.loh AdrpAdd	Lloh1997, Lloh1998
	.loh AdrpAdd	Lloh2001, Lloh2002
	.loh AdrpAdd	Lloh1999, Lloh2000
	.loh AdrpAdd	Lloh2007, Lloh2008
	.loh AdrpLdr	Lloh2005, Lloh2006
	.loh AdrpAdrp	Lloh2003, Lloh2005
	.loh AdrpLdr	Lloh2003, Lloh2004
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
	.uleb128 Ltmp1869-Lfunc_begin31         ;   Call between Lfunc_begin31 and Ltmp1869
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1869-Lfunc_begin31         ; >> Call Site 2 <<
	.uleb128 Ltmp1878-Ltmp1869              ;   Call between Ltmp1869 and Ltmp1878
	.uleb128 Ltmp1887-Lfunc_begin31         ;     jumps to Ltmp1887
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1878-Lfunc_begin31         ; >> Call Site 3 <<
	.uleb128 Ltmp1879-Ltmp1878              ;   Call between Ltmp1878 and Ltmp1879
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1879-Lfunc_begin31         ; >> Call Site 4 <<
	.uleb128 Ltmp1886-Ltmp1879              ;   Call between Ltmp1879 and Ltmp1886
	.uleb128 Ltmp1887-Lfunc_begin31         ;     jumps to Ltmp1887
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1886-Lfunc_begin31         ; >> Call Site 5 <<
	.uleb128 Ltmp1888-Ltmp1886              ;   Call between Ltmp1886 and Ltmp1888
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1888-Lfunc_begin31         ; >> Call Site 6 <<
	.uleb128 Ltmp1891-Ltmp1888              ;   Call between Ltmp1888 and Ltmp1891
	.uleb128 Ltmp1892-Lfunc_begin31         ;     jumps to Ltmp1892
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1891-Lfunc_begin31         ; >> Call Site 7 <<
	.uleb128 Lfunc_end31-Ltmp1891           ;   Call between Ltmp1891 and Lfunc_end31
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
Ltmp2599:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2599
Lttbase31:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function touchguard_ctor
_touchguard_ctor:                       ; @touchguard_ctor
Lfunc_begin32:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception32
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
Lloh2009:
	adrp	x8, _gInstalled@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gInstalled@PAGEOFF]
Lloh2010:
	adrp	x8, _gTimerStarted@PAGE
	strb	wzr, [x8, _gTimerStarted@PAGEOFF]
	adrp	x19, _gTimer@PAGE
	ldr	x0, [x19, _gTimer@PAGEOFF]
	cbz	x0, LBB44_2
; %bb.1:
	bl	_dispatch_source_cancel
	ldr	x0, [x19, _gTimer@PAGEOFF]
	str	xzr, [x19, _gTimer@PAGEOFF]
	bl	_objc_release
LBB44_2:
Lloh2011:
	adrp	x8, _gSendEventActive@PAGE
Lloh2012:
	add	x8, x8, _gSendEventActive@PAGEOFF
	stlr	wzr, [x8]
Lloh2013:
	adrp	x8, _gSendEventInstalled@PAGE
	strb	wzr, [x8, _gSendEventInstalled@PAGEOFF]
Lloh2014:
	adrp	x8, _gSendEventConfirmed@PAGE
	strb	wzr, [x8, _gSendEventConfirmed@PAGEOFF]
Lloh2015:
	adrp	x8, _gSendEventAppClass@PAGE
	str	xzr, [x8, _gSendEventAppClass@PAGEOFF]
Lloh2016:
	adrp	x8, _gSendEventSelRemote@PAGE
	str	xzr, [x8, _gSendEventSelRemote@PAGEOFF]
Lloh2017:
	adrp	x8, _gSendEventOrigIMP@PAGE
	str	xzr, [x8, _gSendEventOrigIMP@PAGEOFF]
Lloh2018:
	adrp	x8, _gSendEventHookIMP@PAGE
	str	xzr, [x8, _gSendEventHookIMP@PAGEOFF]
Lloh2019:
	adrp	x8, _gSendEventOrigFn@PAGE
	str	xzr, [x8, _gSendEventOrigFn@PAGEOFF]
Lloh2020:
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
	adrp	x8, _gBlockWindows@PAGE
	ldr	x0, [x8, _gBlockWindows@PAGEOFF]
	str	xzr, [x8, _gBlockWindows@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gBlockFills@PAGE
	ldr	x0, [x8, _gBlockFills@PAGEOFF]
	str	xzr, [x8, _gBlockFills@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gBlockLayers@PAGE
	ldr	x0, [x8, _gBlockLayers@PAGEOFF]
	str	xzr, [x8, _gBlockLayers@PAGEOFF]
	bl	_objc_release
Lloh2021:
	adrp	x8, _gBlockerShownCount@PAGE
	str	wzr, [x8, _gBlockerShownCount@PAGEOFF]
Lloh2022:
	adrp	x8, _gClearColor@PAGE
	ldr	x0, [x8, _gClearColor@PAGEOFF]
	str	xzr, [x8, _gClearColor@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gRingColor@PAGE
	ldr	x0, [x8, _gRingColor@PAGEOFF]
	str	xzr, [x8, _gRingColor@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gFillColor@PAGE
	ldr	x0, [x8, _gFillColor@PAGEOFF]
	str	xzr, [x8, _gFillColor@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gFillColorDebug@PAGE
	ldr	x0, [x8, _gFillColorDebug@PAGEOFF]
	str	xzr, [x8, _gFillColorDebug@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gFillViewTint@PAGE
	ldr	x0, [x8, _gFillViewTint@PAGEOFF]
	str	xzr, [x8, _gFillViewTint@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gFillViewTintDebug@PAGE
	ldr	x0, [x8, _gFillViewTintDebug@PAGEOFF]
	str	xzr, [x8, _gFillViewTintDebug@PAGEOFF]
	bl	_objc_release
Lloh2023:
	adrp	x8, _gRingBroken@PAGE
	strb	wzr, [x8, _gRingBroken@PAGEOFF]
Lloh2024:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh2025:
	adrp	x8, _gWindowShown@PAGE
Lloh2026:
	adrp	x9, _CGRectZero@GOTPAGE
Lloh2027:
	ldr	x9, [x9, _CGRectZero@GOTPAGEOFF]
Lloh2028:
	adrp	x10, _gBounds@PAGE
Lloh2029:
	add	x10, x10, _gBounds@PAGEOFF
	strb	wzr, [x8, _gWindowShown@PAGEOFF]
	ldp	q0, q1, [x9]
	stp	q0, q1, [x10]
Lloh2030:
	adrp	x8, _gOrientNotifStarted@PAGE
	strb	wzr, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh2031:
	adrp	x8, _gHaveRotation@PAGE
	strb	wzr, [x8, _gHaveRotation@PAGEOFF]
Lloh2032:
	adrp	x8, _gLastOrientPoll@PAGE
	str	xzr, [x8, _gLastOrientPoll@PAGEOFF]
Lloh2033:
	adrp	x8, _gDetectedRotation@PAGE
	str	wzr, [x8, _gDetectedRotation@PAGEOFF]
Lloh2034:
	adrp	x8, _gRotationSource@PAGE
	ldr	x0, [x8, _gRotationSource@PAGEOFF]
Lloh2035:
	adrp	x9, l__unnamed_cfstring_.19@PAGE
Lloh2036:
	add	x9, x9, l__unnamed_cfstring_.19@PAGEOFF
	str	x9, [x8, _gRotationSource@PAGEOFF]
	bl	_objc_release
Lloh2037:
	adrp	x8, _gLastLandscapeRotation@PAGE
	mov	w9, #90                         ; =0x5a
	str	w9, [x8, _gLastLandscapeRotation@PAGEOFF]
Lloh2038:
	adrp	x8, _gDetectRawFBS@PAGE
	str	wzr, [x8, _gDetectRawFBS@PAGEOFF]
Lloh2039:
	adrp	x8, _gDetectRawActive@PAGE
	str	wzr, [x8, _gDetectRawActive@PAGEOFF]
Lloh2040:
	adrp	x8, _gDetectRawScene@PAGE
	str	wzr, [x8, _gDetectRawScene@PAGEOFF]
Lloh2041:
	adrp	x8, _gDetectRawUI@PAGE
	str	wzr, [x8, _gDetectRawUI@PAGEOFF]
Lloh2042:
	adrp	x8, _gDetectRawDevice@PAGE
	str	wzr, [x8, _gDetectRawDevice@PAGEOFF]
Lloh2043:
	adrp	x8, _gGeomStampValid@PAGE
	strb	wzr, [x8, _gGeomStampValid@PAGEOFF]
Lloh2044:
	adrp	x8, _gGeomStampMode@PAGE
	mov	w9, #-1                         ; =0xffffffff
	str	w9, [x8, _gGeomStampMode@PAGEOFF]
Lloh2045:
	adrp	x8, _gGeomStampRot@PAGE
	str	w9, [x8, _gGeomStampRot@PAGEOFF]
Lloh2046:
	adrp	x8, _gWindowSBpid@PAGE
	str	xzr, [x8, _gWindowSBpid@PAGEOFF]
Lloh2047:
	adrp	x8, _gAppliedSBpid@PAGE
	str	xzr, [x8, _gAppliedSBpid@PAGEOFF]
Lloh2048:
	adrp	x8, _gPrefEnabledValid@PAGE
	strb	wzr, [x8, _gPrefEnabledValid@PAGEOFF]
Lloh2049:
	adrp	x8, _gLastPrefEnabled@PAGE
	strb	wzr, [x8, _gLastPrefEnabled@PAGEOFF]
Lloh2050:
	adrp	x8, _gScriptOwned@PAGE
	strb	wzr, [x8, _gScriptOwned@PAGEOFF]
Lloh2051:
	adrp	x8, _gScriptOwner@PAGE
	ldr	x0, [x8, _gScriptOwner@PAGEOFF]
	str	xzr, [x8, _gScriptOwner@PAGEOFF]
	bl	_objc_release
Lloh2052:
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Lloh2053:
	adrp	x8, __MergedGlobals@PAGE
Lloh2054:
	add	x8, x8, __MergedGlobals@PAGEOFF
	add	x9, x8, #4
	stlr	wzr, [x9]
	stlr	wzr, [x8]
Ltmp1893:
Lloh2055:
	adrp	x0, _gLock@PAGE
Lloh2056:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1894:
; %bb.3:
Lloh2057:
	adrp	x8, _gState@PAGE+2376
Lloh2058:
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
	str	q0, [x8, #192]
	stur	q0, [x8, #204]
	adrp	x8, _gPointCount@PAGE
	str	wzr, [x8, _gPointCount@PAGEOFF]
Ltmp1895:
Lloh2059:
	adrp	x0, _gLock@PAGE
Lloh2060:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1896:
; %bb.4:
Lloh2061:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh2062:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh2063:
	ldr	d0, [x8]
	fmov	d1, #12.00000000
	fadd	d0, d0, d1
Lloh2064:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh2065:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh2066:
	ldr	w8, [x8]
Ltmp1897:
	str	x8, [sp, #8]
	str	d0, [sp]
Lloh2067:
	adrp	x0, l__unnamed_cfstring_.580@PAGE
Lloh2068:
	add	x0, x0, l__unnamed_cfstring_.580@PAGEOFF
	bl	_rl_log
Ltmp1898:
; %bb.5:
Ltmp1899:
Lloh2069:
	adrp	x0, l_.str.581@PAGE
Lloh2070:
	add	x0, x0, l_.str.581@PAGEOFF
Lloh2071:
	adrp	x1, ___block_literal_global@PAGE
Lloh2072:
	add	x1, x1, ___block_literal_global@PAGEOFF
	bl	_rl_pref_changed
Ltmp1900:
; %bb.6:
Ltmp1901:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1902:
; %bb.7:
Ltmp1903:
	mov	x19, x0
Lloh2073:
	adrp	x0, ___block_literal_global.583@PAGE
Lloh2074:
	add	x0, x0, ___block_literal_global.583@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1904:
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
	tbz	x16, #62, Ltmp2600
	brk	#0xc471
Ltmp2600:
	b	_objc_release
LBB44_9:
Ltmp1905:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB44_14
; %bb.10:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2075:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2076:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2077:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh2078:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp1906:
	str	x19, [sp]
Lloh2079:
	adrp	x2, l__unnamed_cfstring_.595@PAGE
Lloh2080:
	add	x2, x2, l__unnamed_cfstring_.595@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1907:
; %bb.11:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp1908:
	str	x19, [sp]
Lloh2081:
	adrp	x0, l__unnamed_cfstring_.598@PAGE
Lloh2082:
	add	x0, x0, l__unnamed_cfstring_.598@PAGEOFF
	bl	_rl_log
Ltmp1909:
; %bb.12:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2601
	brk	#0xc471
Ltmp2601:
	b	_objc_end_catch
LBB44_13:
Ltmp1910:
	mov	x19, x0
	bl	_objc_end_catch
LBB44_14:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdrp	Lloh2009, Lloh2010
	.loh AdrpAdd	Lloh2055, Lloh2056
	.loh AdrpAdd	Lloh2053, Lloh2054
	.loh AdrpAdrp	Lloh2052, Lloh2053
	.loh AdrpAdrp	Lloh2050, Lloh2051
	.loh AdrpAdrp	Lloh2049, Lloh2050
	.loh AdrpAdrp	Lloh2048, Lloh2049
	.loh AdrpAdrp	Lloh2047, Lloh2048
	.loh AdrpAdrp	Lloh2046, Lloh2047
	.loh AdrpAdrp	Lloh2045, Lloh2046
	.loh AdrpAdrp	Lloh2044, Lloh2045
	.loh AdrpAdrp	Lloh2043, Lloh2044
	.loh AdrpAdrp	Lloh2042, Lloh2043
	.loh AdrpAdrp	Lloh2041, Lloh2042
	.loh AdrpAdrp	Lloh2040, Lloh2041
	.loh AdrpAdrp	Lloh2039, Lloh2040
	.loh AdrpAdrp	Lloh2038, Lloh2039
	.loh AdrpAdrp	Lloh2037, Lloh2038
	.loh AdrpAdd	Lloh2035, Lloh2036
	.loh AdrpAdrp	Lloh2033, Lloh2034
	.loh AdrpAdrp	Lloh2032, Lloh2033
	.loh AdrpAdrp	Lloh2031, Lloh2032
	.loh AdrpAdrp	Lloh2030, Lloh2031
	.loh AdrpAdd	Lloh2028, Lloh2029
	.loh AdrpLdrGot	Lloh2026, Lloh2027
	.loh AdrpAdrp	Lloh2025, Lloh2030
	.loh AdrpAdrp	Lloh2024, Lloh2025
	.loh AdrpAdrp	Lloh2023, Lloh2024
	.loh AdrpAdrp	Lloh2021, Lloh2022
	.loh AdrpAdrp	Lloh2019, Lloh2020
	.loh AdrpAdrp	Lloh2018, Lloh2019
	.loh AdrpAdrp	Lloh2017, Lloh2018
	.loh AdrpAdrp	Lloh2016, Lloh2017
	.loh AdrpAdrp	Lloh2015, Lloh2016
	.loh AdrpAdrp	Lloh2014, Lloh2015
	.loh AdrpAdrp	Lloh2013, Lloh2014
	.loh AdrpAdd	Lloh2011, Lloh2012
	.loh AdrpAdd	Lloh2059, Lloh2060
	.loh AdrpAdd	Lloh2057, Lloh2058
	.loh AdrpAdd	Lloh2067, Lloh2068
	.loh AdrpLdrGotLdr	Lloh2064, Lloh2065, Lloh2066
	.loh AdrpLdrGotLdr	Lloh2061, Lloh2062, Lloh2063
	.loh AdrpAdd	Lloh2071, Lloh2072
	.loh AdrpAdd	Lloh2069, Lloh2070
	.loh AdrpAdd	Lloh2073, Lloh2074
	.loh AdrpAdd	Lloh2079, Lloh2080
	.loh AdrpLdr	Lloh2077, Lloh2078
	.loh AdrpAdrp	Lloh2075, Lloh2077
	.loh AdrpLdr	Lloh2075, Lloh2076
	.loh AdrpAdd	Lloh2081, Lloh2082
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
	.uleb128 Ltmp1893-Lfunc_begin32         ;   Call between Lfunc_begin32 and Ltmp1893
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1893-Lfunc_begin32         ; >> Call Site 2 <<
	.uleb128 Ltmp1904-Ltmp1893              ;   Call between Ltmp1893 and Ltmp1904
	.uleb128 Ltmp1905-Lfunc_begin32         ;     jumps to Ltmp1905
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1904-Lfunc_begin32         ; >> Call Site 3 <<
	.uleb128 Ltmp1906-Ltmp1904              ;   Call between Ltmp1904 and Ltmp1906
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1906-Lfunc_begin32         ; >> Call Site 4 <<
	.uleb128 Ltmp1907-Ltmp1906              ;   Call between Ltmp1906 and Ltmp1907
	.uleb128 Ltmp1910-Lfunc_begin32         ;     jumps to Ltmp1910
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1907-Lfunc_begin32         ; >> Call Site 5 <<
	.uleb128 Ltmp1908-Ltmp1907              ;   Call between Ltmp1907 and Ltmp1908
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1908-Lfunc_begin32         ; >> Call Site 6 <<
	.uleb128 Ltmp1909-Ltmp1908              ;   Call between Ltmp1908 and Ltmp1909
	.uleb128 Ltmp1910-Lfunc_begin32         ;     jumps to Ltmp1910
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1909-Lfunc_begin32         ; >> Call Site 7 <<
	.uleb128 Lfunc_end32-Ltmp1909           ;   Call between Ltmp1909 and Lfunc_end32
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end32:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2602:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2602
Lttbase32:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __touchguard_ctor_block_invoke
___touchguard_ctor_block_invoke:        ; @__touchguard_ctor_block_invoke
Lfunc_begin33:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception33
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
	b.ne	LBB45_10
; %bb.1:
Ltmp1911:
Lloh2083:
	adrp	x0, l__unnamed_cfstring_.188@PAGE
Lloh2084:
	add	x0, x0, l__unnamed_cfstring_.188@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_tg_pref_bool
Ltmp1912:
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
Ltmp1914:
Lloh2085:
	adrp	x0, _gLock@PAGE
Lloh2086:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1915:
; %bb.3:
	adrp	x20, _gState@PAGE+2595
	ldrb	w22, [x20, _gState@PAGEOFF+2595]
Ltmp1916:
Lloh2087:
	adrp	x0, _gLock@PAGE
Lloh2088:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1917:
; %bb.4:
	cbz	w22, LBB45_9
; %bb.5:
	and	w8, w19, w21
	tbnz	w8, #0, LBB45_9
; %bb.6:
Lloh2089:
	adrp	x8, __MergedGlobals@PAGE
Lloh2090:
	add	x8, x8, __MergedGlobals@PAGEOFF
	add	x9, x8, #4
	stlr	wzr, [x9]
	stlr	wzr, [x8]
Ltmp1918:
Lloh2091:
	adrp	x0, _gLock@PAGE
Lloh2092:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1919:
; %bb.7:
	strb	wzr, [x20, _gState@PAGEOFF+2595]
Ltmp1920:
Lloh2093:
	adrp	x0, _gLock@PAGE
Lloh2094:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1921:
; %bb.8:
Ltmp1922:
Lloh2095:
	adrp	x0, l__unnamed_cfstring_.887@PAGE
Lloh2096:
	add	x0, x0, l__unnamed_cfstring_.887@PAGEOFF
	bl	_rl_log
Ltmp1923:
LBB45_9:
Ltmp1924:
	mov	w0, #1                          ; =0x1
	bl	_tg_apply_state
Ltmp1925:
LBB45_10:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
LBB45_11:
Ltmp1913:
	b	LBB45_13
LBB45_12:
Ltmp1926:
LBB45_13:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB45_18
; %bb.14:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2097:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2098:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2099:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh2100:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp1927:
	str	x19, [sp]
Lloh2101:
	adrp	x2, l__unnamed_cfstring_.890@PAGE
Lloh2102:
	add	x2, x2, l__unnamed_cfstring_.890@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1928:
; %bb.15:
Ltmp1929:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp1930:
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
	tbz	x16, #62, Ltmp2603
	brk	#0xc471
Ltmp2603:
	b	_objc_end_catch
LBB45_17:
Ltmp1931:
	mov	x19, x0
	bl	_objc_end_catch
LBB45_18:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2083, Lloh2084
	.loh AdrpAdd	Lloh2085, Lloh2086
	.loh AdrpAdd	Lloh2087, Lloh2088
	.loh AdrpAdd	Lloh2091, Lloh2092
	.loh AdrpAdd	Lloh2089, Lloh2090
	.loh AdrpAdd	Lloh2093, Lloh2094
	.loh AdrpAdd	Lloh2095, Lloh2096
	.loh AdrpAdd	Lloh2101, Lloh2102
	.loh AdrpLdr	Lloh2099, Lloh2100
	.loh AdrpAdrp	Lloh2097, Lloh2099
	.loh AdrpLdr	Lloh2097, Lloh2098
Lfunc_end33:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table45:
Lexception33:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase33-Lttbaseref33
Lttbaseref33:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end33-Lcst_begin33
Lcst_begin33:
	.uleb128 Ltmp1911-Lfunc_begin33         ; >> Call Site 1 <<
	.uleb128 Ltmp1912-Ltmp1911              ;   Call between Ltmp1911 and Ltmp1912
	.uleb128 Ltmp1913-Lfunc_begin33         ;     jumps to Ltmp1913
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1914-Lfunc_begin33         ; >> Call Site 2 <<
	.uleb128 Ltmp1925-Ltmp1914              ;   Call between Ltmp1914 and Ltmp1925
	.uleb128 Ltmp1926-Lfunc_begin33         ;     jumps to Ltmp1926
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1925-Lfunc_begin33         ; >> Call Site 3 <<
	.uleb128 Ltmp1927-Ltmp1925              ;   Call between Ltmp1925 and Ltmp1927
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1927-Lfunc_begin33         ; >> Call Site 4 <<
	.uleb128 Ltmp1930-Ltmp1927              ;   Call between Ltmp1927 and Ltmp1930
	.uleb128 Ltmp1931-Lfunc_begin33         ;     jumps to Ltmp1931
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1930-Lfunc_begin33         ; >> Call Site 5 <<
	.uleb128 Lfunc_end33-Ltmp1930           ;   Call between Ltmp1930 and Lfunc_end33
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
Ltmp2604:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2604
Lttbase33:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __touchguard_ctor_block_invoke_2
___touchguard_ctor_block_invoke_2:      ; @__touchguard_ctor_block_invoke_2
Lfunc_begin34:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception34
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
	b.ne	LBB46_7
; %bb.1:
Ltmp1932:
	bl	_tg_start_timer
Ltmp1933:
; %bb.2:
Ltmp1934:
	bl	_tg_drop_stale_window_if_needed
Ltmp1935:
; %bb.3:
Ltmp1936:
	mov	w0, #1                          ; =0x1
	bl	_tg_apply_state
Ltmp1937:
; %bb.4:
Ltmp1939:
Lloh2103:
	adrp	x0, _gLock@PAGE
Lloh2104:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1940:
; %bb.5:
Lloh2105:
	adrp	x8, _gState@PAGE
Lloh2106:
	add	x8, x8, _gState@PAGEOFF
	ldr	w19, [x8, #2376]
	ldr	w20, [x8, #1576]
	ldrb	w21, [x8]
	ldrb	w23, [x8, #2595]
	ldrb	w22, [x8, #2380]
Ltmp1941:
Lloh2107:
	adrp	x0, _gLock@PAGE
Lloh2108:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1942:
; %bb.6:
	adrp	x8, _gWindowShown@PAGE
	ldrb	w8, [x8, _gWindowShown@PAGEOFF]
Ltmp1943:
	stp	x23, x8, [sp, #32]
	stp	x21, x22, [sp, #16]
	stp	x19, x20, [sp]
Lloh2109:
	adrp	x0, l__unnamed_cfstring_.586@PAGE
Lloh2110:
	add	x0, x0, l__unnamed_cfstring_.586@PAGEOFF
	bl	_rl_log
Ltmp1944:
LBB46_7:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
LBB46_8:
Ltmp1945:
	b	LBB46_10
LBB46_9:
Ltmp1938:
LBB46_10:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB46_15
; %bb.11:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2111:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2112:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2113:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh2114:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp1946:
	str	x19, [sp]
Lloh2115:
	adrp	x2, l__unnamed_cfstring_.589@PAGE
Lloh2116:
	add	x2, x2, l__unnamed_cfstring_.589@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1947:
; %bb.12:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp1948:
	str	x19, [sp]
Lloh2117:
	adrp	x0, l__unnamed_cfstring_.592@PAGE
Lloh2118:
	add	x0, x0, l__unnamed_cfstring_.592@PAGEOFF
	bl	_rl_log
Ltmp1949:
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
	tbz	x16, #62, Ltmp2605
	brk	#0xc471
Ltmp2605:
	b	_objc_end_catch
LBB46_14:
Ltmp1950:
	mov	x19, x0
	bl	_objc_end_catch
LBB46_15:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2103, Lloh2104
	.loh AdrpAdd	Lloh2107, Lloh2108
	.loh AdrpAdd	Lloh2105, Lloh2106
	.loh AdrpAdd	Lloh2109, Lloh2110
	.loh AdrpAdd	Lloh2115, Lloh2116
	.loh AdrpLdr	Lloh2113, Lloh2114
	.loh AdrpAdrp	Lloh2111, Lloh2113
	.loh AdrpLdr	Lloh2111, Lloh2112
	.loh AdrpAdd	Lloh2117, Lloh2118
Lfunc_end34:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table46:
Lexception34:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase34-Lttbaseref34
Lttbaseref34:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end34-Lcst_begin34
Lcst_begin34:
	.uleb128 Ltmp1932-Lfunc_begin34         ; >> Call Site 1 <<
	.uleb128 Ltmp1937-Ltmp1932              ;   Call between Ltmp1932 and Ltmp1937
	.uleb128 Ltmp1938-Lfunc_begin34         ;     jumps to Ltmp1938
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1939-Lfunc_begin34         ; >> Call Site 2 <<
	.uleb128 Ltmp1944-Ltmp1939              ;   Call between Ltmp1939 and Ltmp1944
	.uleb128 Ltmp1945-Lfunc_begin34         ;     jumps to Ltmp1945
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1944-Lfunc_begin34         ; >> Call Site 3 <<
	.uleb128 Ltmp1946-Ltmp1944              ;   Call between Ltmp1944 and Ltmp1946
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1946-Lfunc_begin34         ; >> Call Site 4 <<
	.uleb128 Ltmp1947-Ltmp1946              ;   Call between Ltmp1946 and Ltmp1947
	.uleb128 Ltmp1950-Lfunc_begin34         ;     jumps to Ltmp1950
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1947-Lfunc_begin34         ; >> Call Site 5 <<
	.uleb128 Ltmp1948-Ltmp1947              ;   Call between Ltmp1947 and Ltmp1948
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1948-Lfunc_begin34         ; >> Call Site 6 <<
	.uleb128 Ltmp1949-Ltmp1948              ;   Call between Ltmp1948 and Ltmp1949
	.uleb128 Ltmp1950-Lfunc_begin34         ;     jumps to Ltmp1950
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1949-Lfunc_begin34         ; >> Call Site 7 <<
	.uleb128 Lfunc_end34-Ltmp1949           ;   Call between Ltmp1949 and Lfunc_end34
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
Ltmp2606:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2606
Lttbase34:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tg_record_locked
lCPI47_0:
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
Lloh2119:
	adrp	x8, _gState@PAGE+2376
Lloh2120:
	add	x8, x8, _gState@PAGEOFF+2376
	ldrb	w9, [x8, #4]
	ldr	w8, [x8]
	adrp	x20, _gPoints@PAGE
	ldr	x10, [x20, _gPoints@PAGEOFF]
	cmp	w9, #1
	ccmp	w8, #2, #0, eq
	ccmp	x10, #0, #4, eq
	b.ne	LBB47_2
; %bb.1:
	mov	w0, #-2                         ; =0xfffffffe
	b	LBB47_15
LBB47_2:
	mov	x19, x0
	mov.16b	v3, v1
	mov.16b	v2, v0
	stp	d1, d0, [sp]
Lloh2121:
	adrp	x8, _gState@PAGE+2428
Lloh2122:
	add	x8, x8, _gState@PAGEOFF+2428
	ldp	w0, w1, [x8]
	ldur	d0, [x8, #12]
	ldur	d1, [x8, #20]
	add	x2, sp, #8
	mov	x3, sp
	bl	_tg_window_to_natural
	ldp	d1, d0, [sp]
	bl	_tg_point_valid
	cbz	w0, LBB47_14
; %bb.3:
Lloh2123:
	adrp	x8, _gState@PAGE+2424
Lloh2124:
	add	x8, x8, _gState@PAGEOFF+2424
	ldr	w9, [x8]
	cbz	w9, LBB47_9
; %bb.4:
	ldp	d2, d0, [x8, #16]
	fmov	d4, #1.00000000
	fcmp	d2, d4
	fccmp	d0, d4, #4, gt
	b.le	LBB47_9
; %bb.5:
	ldr	d3, [sp, #8]
	fmov	d5, #-1.00000000
	fcmp	d3, d5
	b.mi	LBB47_13
; %bb.6:
	ldr	d1, [sp]
	fcmp	d1, d5
	b.mi	LBB47_13
; %bb.7:
	fadd	d5, d2, d4
	fadd	d4, d0, d4
	fcmp	d3, d5
	fccmp	d1, d4, #0, le
	b.gt	LBB47_13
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
LBB47_9:
	bl	_CACurrentMediaTime
	mov.16b	v8, v0
	adrp	x8, _gState@PAGE+2592
	ldrb	w8, [x8, _gState@PAGEOFF+2592]
	cmp	w8, #1
	b.ne	LBB47_12
; %bb.10:
Lloh2125:
	adrp	x8, _gState@PAGE+2568
Lloh2126:
	add	x8, x8, _gState@PAGEOFF+2568
	ldp	d0, d1, [x8]
	ldr	d2, [x8, #16]
	ldp	d5, d4, [sp]
Lloh2127:
	adrp	x8, lCPI47_0@PAGE
Lloh2128:
	ldr	d6, [x8, lCPI47_0@PAGEOFF]
	fmov	d7, #3.00000000
	mov.16b	v3, v8
	bl	_tg_is_duplicate_point
	cbz	w0, LBB47_12
; %bb.11:
	adrp	x8, _gState@PAGE+2552
	ldr	d0, [x8, _gState@PAGEOFF+2552]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2552]
	mov	w0, #-1                         ; =0xffffffff
	b	LBB47_15
LBB47_12:
	adrp	x8, _gPointCount@PAGE
	ldrsw	x9, [x8, _gPointCount@PAGEOFF]
	cmp	w9, #2, lsl #12                 ; =8192
	b.lt	LBB47_16
LBB47_13:
	mov	w0, #0                          ; =0x0
LBB47_14:
	adrp	x8, _gState@PAGE+2416
	ldr	d0, [x8, _gState@PAGEOFF+2416]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2416]
LBB47_15:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
LBB47_16:
	ldr	d0, [sp, #8]
	ldr	x10, [x20, _gPoints@PAGEOFF]
	add	x10, x10, x9, lsl #4
	str	d0, [x10]
	ldr	d1, [sp]
	str	d1, [x10, #8]
	add	w9, w9, #1
Lloh2129:
	adrp	x10, _gState@PAGE+2408
Lloh2130:
	add	x10, x10, _gState@PAGEOFF+2408
	str	w9, [x8, _gPointCount@PAGEOFF]
	ldr	d2, [x10]
	fmov	d0, #1.00000000
	fadd	d2, d2, d0
	str	d2, [x10]
	ldr	d2, [sp, #8]
	stp	d2, d1, [x10, #160]
	str	d8, [x10, #176]
	mov	w8, #1                          ; =0x1
	strb	w8, [x10, #184]
	cmp	w19, #2
	b.eq	LBB47_19
; %bb.17:
	cmp	w19, #1
	b.ne	LBB47_20
; %bb.18:
	adrp	x8, _gState@PAGE+2520
	ldr	d0, [x8, _gState@PAGEOFF+2520]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2520]
	b	LBB47_21
LBB47_19:
	adrp	x8, _gState@PAGE+2528
	ldr	d1, [x8, _gState@PAGEOFF+2528]
	fadd	d0, d1, d0
	str	d0, [x8, _gState@PAGEOFF+2528]
	b	LBB47_21
LBB47_20:
	adrp	x8, _gState@PAGE+2536
	ldr	d0, [x8, _gState@PAGEOFF+2536]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2536]
LBB47_21:
	adrp	x8, _gState@PAGE+2593
	ldrb	w9, [x8, _gState@PAGEOFF+2593]
	mov	w0, #1                          ; =0x1
	tbnz	w9, #0, LBB47_15
; %bb.22:
	strb	w0, [x8, _gState@PAGEOFF+2593]
	b	LBB47_15
	.loh AdrpAdd	Lloh2119, Lloh2120
	.loh AdrpAdd	Lloh2121, Lloh2122
	.loh AdrpAdd	Lloh2123, Lloh2124
	.loh AdrpLdr	Lloh2127, Lloh2128
	.loh AdrpAdd	Lloh2125, Lloh2126
	.loh AdrpAdd	Lloh2129, Lloh2130
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tg_touch_window_point
_tg_touch_window_point:                 ; @tg_touch_window_point
Lfunc_begin35:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception35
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
Lloh2131:
	adrp	x8, _CGPointZero@GOTPAGE
Lloh2132:
	ldr	x8, [x8, _CGPointZero@GOTPAGEOFF]
	ldp	d10, d11, [x8]
Lloh2133:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.607@PAGE
Lloh2134:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.607@PAGEOFF]
Ltmp1951:
	mov	x0, x19
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1952:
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
	b.gt	LBB48_6
; %bb.2:
	tbnz	w8, #0, LBB48_6
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB48_8
LBB48_4:
Ltmp1953:
	cmp	w1, #1
	b.ne	LBB48_11
; %bb.5:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov.16b	v8, v11
	mov.16b	v9, v10
LBB48_6:
Lloh2135:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.609@PAGE
Lloh2136:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.609@PAGEOFF]
Ltmp1954:
	mov	x0, x19
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1955:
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
LBB48_8:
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
LBB48_9:
Ltmp1956:
	cmp	w1, #1
	b.ne	LBB48_11
; %bb.10:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w8, #0                          ; =0x0
	b	LBB48_8
LBB48_11:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh2133, Lloh2134
	.loh AdrpLdrGot	Lloh2131, Lloh2132
	.loh AdrpLdr	Lloh2135, Lloh2136
Lfunc_end35:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table48:
Lexception35:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase35-Lttbaseref35
Lttbaseref35:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end35-Lcst_begin35
Lcst_begin35:
	.uleb128 Lfunc_begin35-Lfunc_begin35    ; >> Call Site 1 <<
	.uleb128 Ltmp1951-Lfunc_begin35         ;   Call between Lfunc_begin35 and Ltmp1951
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1951-Lfunc_begin35         ; >> Call Site 2 <<
	.uleb128 Ltmp1952-Ltmp1951              ;   Call between Ltmp1951 and Ltmp1952
	.uleb128 Ltmp1953-Lfunc_begin35         ;     jumps to Ltmp1953
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1952-Lfunc_begin35         ; >> Call Site 3 <<
	.uleb128 Ltmp1954-Ltmp1952              ;   Call between Ltmp1952 and Ltmp1954
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1954-Lfunc_begin35         ; >> Call Site 4 <<
	.uleb128 Ltmp1955-Ltmp1954              ;   Call between Ltmp1954 and Ltmp1955
	.uleb128 Ltmp1956-Lfunc_begin35         ;     jumps to Ltmp1956
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1955-Lfunc_begin35         ; >> Call Site 5 <<
	.uleb128 Lfunc_end35-Ltmp1955           ;   Call between Ltmp1955 and Lfunc_end35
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
Ltmp2607:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2607
Lttbase35:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_record_window_point
_tg_record_window_point:                ; @tg_record_window_point
Lfunc_begin36:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception36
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
Lloh2137:
	adrp	x0, _gLock@PAGE
Lloh2138:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_trylock
	cbnz	w0, LBB49_5
; %bb.1:
	adrp	x8, _gState@PAGE+2593
	ldrb	w21, [x8, _gState@PAGEOFF+2593]
Ltmp1957:
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov	x0, x19
	bl	_tg_record_locked
Ltmp1958:
; %bb.2:
	mov	x20, x0
Lloh2139:
	adrp	x8, _gState@PAGE+2568
Lloh2140:
	add	x8, x8, _gState@PAGEOFF+2568
	ldp	d10, d11, [x8]
Lloh2141:
	adrp	x0, _gLock@PAGE
Lloh2142:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	cmp	w20, #1
	b.ne	LBB49_5
; %bb.3:
	tbnz	w21, #0, LBB49_5
; %bb.4:
Lloh2143:
	adrp	x8, l_.str.614@PAGE
Lloh2144:
	add	x8, x8, l_.str.614@PAGEOFF
Lloh2145:
	adrp	x9, l_.str.615@PAGE
Lloh2146:
	add	x9, x9, l_.str.615@PAGEOFF
	cmp	w19, #3
	csel	x8, x9, x8, eq
	stp	d10, d11, [sp, #24]
	stp	d8, d9, [sp, #8]
	str	x8, [sp]
Lloh2147:
	adrp	x0, l__unnamed_cfstring_.612@PAGE
Lloh2148:
	add	x0, x0, l__unnamed_cfstring_.612@PAGEOFF
	bl	_rl_log
LBB49_5:
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #64]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #128
	retab
LBB49_6:
Ltmp1959:
	cmp	w1, #1
	b.ne	LBB49_8
; %bb.7:
                                        ; kill: def $w1 killed $w1 killed $x1
	bl	_tg_record_window_point.cold.1
	b	LBB49_5
LBB49_8:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2137, Lloh2138
	.loh AdrpAdd	Lloh2141, Lloh2142
	.loh AdrpAdd	Lloh2139, Lloh2140
	.loh AdrpAdd	Lloh2147, Lloh2148
	.loh AdrpAdd	Lloh2145, Lloh2146
	.loh AdrpAdd	Lloh2143, Lloh2144
Lfunc_end36:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table49:
Lexception36:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase36-Lttbaseref36
Lttbaseref36:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end36-Lcst_begin36
Lcst_begin36:
	.uleb128 Lfunc_begin36-Lfunc_begin36    ; >> Call Site 1 <<
	.uleb128 Ltmp1957-Lfunc_begin36         ;   Call between Lfunc_begin36 and Ltmp1957
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1957-Lfunc_begin36         ; >> Call Site 2 <<
	.uleb128 Ltmp1958-Ltmp1957              ;   Call between Ltmp1957 and Ltmp1958
	.uleb128 Ltmp1959-Lfunc_begin36         ;     jumps to Ltmp1959
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1958-Lfunc_begin36         ; >> Call Site 3 <<
	.uleb128 Lfunc_end36-Ltmp1958           ;   Call between Ltmp1958 and Lfunc_end36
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
Ltmp2608:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2608
Lttbase36:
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
Lloh2149:
	adrp	x8, _gSendEventActive@PAGE
Lloh2150:
	add	x8, x8, _gSendEventActive@PAGEOFF
	stlr	wzr, [x8]
Lloh2151:
	adrp	x8, _gSendEventInstalled@PAGE
	strb	wzr, [x8, _gSendEventInstalled@PAGEOFF]
Lloh2152:
	adrp	x8, _gSendEventConfirmed@PAGE
	strb	wzr, [x8, _gSendEventConfirmed@PAGEOFF]
Lloh2153:
	adrp	x8, _gSendEventAppClass@PAGE
	str	xzr, [x8, _gSendEventAppClass@PAGEOFF]
Lloh2154:
	adrp	x8, _gSendEventSelRemote@PAGE
	str	xzr, [x8, _gSendEventSelRemote@PAGEOFF]
Lloh2155:
	adrp	x8, _gSendEventOrigIMP@PAGE
	str	xzr, [x8, _gSendEventOrigIMP@PAGEOFF]
Lloh2156:
	adrp	x8, _gSendEventHookIMP@PAGE
	str	xzr, [x8, _gSendEventHookIMP@PAGEOFF]
Lloh2157:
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
	adrp	x8, _gBlockWindows@PAGE
	ldr	x0, [x8, _gBlockWindows@PAGEOFF]
	str	xzr, [x8, _gBlockWindows@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gBlockFills@PAGE
	ldr	x0, [x8, _gBlockFills@PAGEOFF]
	str	xzr, [x8, _gBlockFills@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gBlockLayers@PAGE
	ldr	x0, [x8, _gBlockLayers@PAGEOFF]
	str	xzr, [x8, _gBlockLayers@PAGEOFF]
	bl	_objc_release
Lloh2158:
	adrp	x8, _gBlockerShownCount@PAGE
	str	wzr, [x8, _gBlockerShownCount@PAGEOFF]
Lloh2159:
	adrp	x8, _gClearColor@PAGE
	ldr	x0, [x8, _gClearColor@PAGEOFF]
	str	xzr, [x8, _gClearColor@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gRingColor@PAGE
	ldr	x0, [x8, _gRingColor@PAGEOFF]
	str	xzr, [x8, _gRingColor@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gFillColor@PAGE
	ldr	x0, [x8, _gFillColor@PAGEOFF]
	str	xzr, [x8, _gFillColor@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gFillColorDebug@PAGE
	ldr	x0, [x8, _gFillColorDebug@PAGEOFF]
	str	xzr, [x8, _gFillColorDebug@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gFillViewTint@PAGE
	ldr	x0, [x8, _gFillViewTint@PAGEOFF]
	str	xzr, [x8, _gFillViewTint@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gFillViewTintDebug@PAGE
	ldr	x0, [x8, _gFillViewTintDebug@PAGEOFF]
	str	xzr, [x8, _gFillViewTintDebug@PAGEOFF]
	bl	_objc_release
Lloh2160:
	adrp	x8, _gWindowShown@PAGE
	strb	wzr, [x8, _gWindowShown@PAGEOFF]
Lloh2161:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh2162:
	adrp	x8, _gRingBroken@PAGE
	strb	wzr, [x8, _gRingBroken@PAGEOFF]
Lloh2163:
	adrp	x8, _gGeomStampValid@PAGE
	strb	wzr, [x8, _gGeomStampValid@PAGEOFF]
Lloh2164:
	adrp	x8, _CGRectZero@GOTPAGE
Lloh2165:
	ldr	x8, [x8, _CGRectZero@GOTPAGEOFF]
Lloh2166:
	adrp	x9, _gBounds@PAGE
Lloh2167:
	add	x9, x9, _gBounds@PAGEOFF
	ldp	q0, q1, [x8]
	stp	q0, q1, [x9]
	adrp	x8, _gWindowSBpid@PAGE
	str	xzr, [x8, _gWindowSBpid@PAGEOFF]
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh2166, Lloh2167
	.loh AdrpLdrGot	Lloh2164, Lloh2165
	.loh AdrpAdrp	Lloh2163, Lloh2164
	.loh AdrpAdrp	Lloh2162, Lloh2163
	.loh AdrpAdrp	Lloh2161, Lloh2162
	.loh AdrpAdrp	Lloh2160, Lloh2161
	.loh AdrpAdrp	Lloh2158, Lloh2159
	.loh AdrpAdrp	Lloh2156, Lloh2157
	.loh AdrpAdrp	Lloh2155, Lloh2156
	.loh AdrpAdrp	Lloh2154, Lloh2155
	.loh AdrpAdrp	Lloh2153, Lloh2154
	.loh AdrpAdrp	Lloh2152, Lloh2153
	.loh AdrpAdrp	Lloh2151, Lloh2152
	.loh AdrpAdd	Lloh2149, Lloh2150
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tg_retire_window_objects
_tg_retire_window_objects:              ; @tg_retire_window_objects
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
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
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	adrp	x20, _gRetiredProxies@PAGE
	ldr	x8, [x20, _gRetiredProxies@PAGEOFF]
	cbnz	x8, LBB51_2
; %bb.1:
Lloh2168:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh2169:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Lloh2170:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.337@PAGE
Lloh2171:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.337@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, _gRetiredProxies@PAGEOFF]
	str	x0, [x20, _gRetiredProxies@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
LBB51_2:
Lloh2172:
	adrp	x8, _gWin@PAGE
Lloh2173:
	ldr	x2, [x8, _gWin@PAGEOFF]
	adrp	x21, _OBJC_SELECTOR_REFERENCES_.351@PAGE
	cbz	x2, LBB51_4
; %bb.3:
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	bl	_objc_msgSend
LBB51_4:
Lloh2174:
	adrp	x8, _gRoot@PAGE
Lloh2175:
	ldr	x2, [x8, _gRoot@PAGEOFF]
	cbz	x2, LBB51_6
; %bb.5:
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	bl	_objc_msgSend
LBB51_6:
	adrp	x23, _gRingLayers@PAGE
	ldr	x0, [x23, _gRingLayers@PAGEOFF]
Lloh2176:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh2177:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	adrp	x22, _OBJC_SELECTOR_REFERENCES_.621@PAGE
	cbz	x0, LBB51_8
; %bb.7:
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
	ldr	x2, [x23, _gRingLayers@PAGEOFF]
	ldr	x1, [x22, _OBJC_SELECTOR_REFERENCES_.621@PAGEOFF]
	bl	_objc_msgSend
LBB51_8:
	adrp	x23, _gBlockWindows@PAGE
	ldr	x0, [x23, _gBlockWindows@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	cbz	x0, LBB51_10
; %bb.9:
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
	ldr	x2, [x23, _gBlockWindows@PAGEOFF]
	ldr	x1, [x22, _OBJC_SELECTOR_REFERENCES_.621@PAGEOFF]
	bl	_objc_msgSend
LBB51_10:
	adrp	x23, _gBlockFills@PAGE
	ldr	x0, [x23, _gBlockFills@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	cbz	x0, LBB51_12
; %bb.11:
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
	ldr	x2, [x23, _gBlockFills@PAGEOFF]
	ldr	x1, [x22, _OBJC_SELECTOR_REFERENCES_.621@PAGEOFF]
	bl	_objc_msgSend
LBB51_12:
	adrp	x23, _gBlockLayers@PAGE
	ldr	x0, [x23, _gBlockLayers@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	cbz	x0, LBB51_14
; %bb.13:
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
	ldr	x2, [x23, _gBlockLayers@PAGEOFF]
	ldr	x1, [x22, _OBJC_SELECTOR_REFERENCES_.621@PAGEOFF]
	bl	_objc_msgSend
LBB51_14:
Lloh2178:
	adrp	x8, _gClearColor@PAGE
Lloh2179:
	ldr	x2, [x8, _gClearColor@PAGEOFF]
	cbz	x2, LBB51_16
; %bb.15:
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	bl	_objc_msgSend
LBB51_16:
Lloh2180:
	adrp	x8, _gRingColor@PAGE
Lloh2181:
	ldr	x2, [x8, _gRingColor@PAGEOFF]
	cbz	x2, LBB51_18
; %bb.17:
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	bl	_objc_msgSend
LBB51_18:
Lloh2182:
	adrp	x8, _gFillColor@PAGE
Lloh2183:
	ldr	x2, [x8, _gFillColor@PAGEOFF]
	cbz	x2, LBB51_20
; %bb.19:
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	bl	_objc_msgSend
LBB51_20:
Lloh2184:
	adrp	x8, _gFillColorDebug@PAGE
Lloh2185:
	ldr	x2, [x8, _gFillColorDebug@PAGEOFF]
	cbz	x2, LBB51_22
; %bb.21:
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	bl	_objc_msgSend
LBB51_22:
Lloh2186:
	adrp	x8, _gFillViewTint@PAGE
Lloh2187:
	ldr	x2, [x8, _gFillViewTint@PAGEOFF]
	cbz	x2, LBB51_24
; %bb.23:
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	bl	_objc_msgSend
LBB51_24:
Lloh2188:
	adrp	x8, _gFillViewTintDebug@PAGE
Lloh2189:
	ldr	x2, [x8, _gFillViewTintDebug@PAGEOFF]
	cbz	x2, LBB51_26
; %bb.25:
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2609
	brk	#0xc471
Ltmp2609:
	b	_objc_msgSend
LBB51_26:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh2170, Lloh2171
	.loh AdrpAdrp	Lloh2168, Lloh2170
	.loh AdrpLdr	Lloh2168, Lloh2169
	.loh AdrpLdr	Lloh2172, Lloh2173
	.loh AdrpLdr	Lloh2174, Lloh2175
	.loh AdrpLdr	Lloh2176, Lloh2177
	.loh AdrpLdr	Lloh2178, Lloh2179
	.loh AdrpLdr	Lloh2180, Lloh2181
	.loh AdrpLdr	Lloh2182, Lloh2183
	.loh AdrpLdr	Lloh2184, Lloh2185
	.loh AdrpLdr	Lloh2186, Lloh2187
	.loh AdrpLdr	Lloh2188, Lloh2189
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tg_pref_bool
_tg_pref_bool:                          ; @tg_pref_bool
Lfunc_begin37:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception37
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
Ltmp1960:
Lloh2190:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh2191:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	mov	x1, x20
	bl	_prefs_get
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1961:
; %bb.1:
	mov	x21, x0
Lloh2192:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.493@PAGE
Lloh2193:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.493@PAGEOFF]
Ltmp1962:
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp1963:
; %bb.2:
	tbz	w0, #0, LBB52_5
; %bb.3:
Ltmp1964:
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
Ltmp1965:
; %bb.4:
	mov	x19, x0
LBB52_5:
	mov	x0, x21
	bl	_objc_release
LBB52_6:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB52_7:
Ltmp1966:
	cmp	w1, #1
	b.ne	LBB52_9
; %bb.8:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB52_6
LBB52_9:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2190, Lloh2191
	.loh AdrpLdr	Lloh2192, Lloh2193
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
	.uleb128 Lfunc_begin37-Lfunc_begin37    ; >> Call Site 1 <<
	.uleb128 Ltmp1960-Lfunc_begin37         ;   Call between Lfunc_begin37 and Ltmp1960
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1960-Lfunc_begin37         ; >> Call Site 2 <<
	.uleb128 Ltmp1965-Ltmp1960              ;   Call between Ltmp1960 and Ltmp1965
	.uleb128 Ltmp1966-Lfunc_begin37         ;     jumps to Ltmp1966
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1965-Lfunc_begin37         ; >> Call Site 3 <<
	.uleb128 Lfunc_end37-Ltmp1965           ;   Call between Ltmp1965 and Lfunc_end37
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
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2610:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2610
Lttbase37:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_pref_double
_tg_pref_double:                        ; @tg_pref_double
Lfunc_begin38:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception38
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
Ltmp1967:
Lloh2194:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh2195:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	mov	x1, x19
	bl	_prefs_get
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1968:
; %bb.1:
	mov	x20, x0
Lloh2196:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.498@PAGE
Lloh2197:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.498@PAGEOFF]
Ltmp1969:
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp1970:
; %bb.2:
	tbz	w0, #0, LBB53_5
; %bb.3:
Ltmp1972:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp1973:
; %bb.4:
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
	mov	x9, #9218868437227405312        ; =0x7ff0000000000000
	cmp	x8, x9
	fcsel	d8, d0, d8, lt
LBB53_5:
	mov	x0, x20
	bl	_objc_release
LBB53_6:
	mov	x0, x19
	bl	_objc_release
	mov.16b	v0, v8
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #64               ; 16-byte Folded Reload
	retab
LBB53_7:
Ltmp1974:
	b	LBB53_9
LBB53_8:
Ltmp1971:
LBB53_9:
	cmp	w1, #1
	b.ne	LBB53_11
; %bb.10:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB53_6
LBB53_11:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2194, Lloh2195
	.loh AdrpLdr	Lloh2196, Lloh2197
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
	.uleb128 Lfunc_begin38-Lfunc_begin38    ; >> Call Site 1 <<
	.uleb128 Ltmp1967-Lfunc_begin38         ;   Call between Lfunc_begin38 and Ltmp1967
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1967-Lfunc_begin38         ; >> Call Site 2 <<
	.uleb128 Ltmp1970-Ltmp1967              ;   Call between Ltmp1967 and Ltmp1970
	.uleb128 Ltmp1971-Lfunc_begin38         ;     jumps to Ltmp1971
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1972-Lfunc_begin38         ; >> Call Site 3 <<
	.uleb128 Ltmp1973-Ltmp1972              ;   Call between Ltmp1972 and Ltmp1973
	.uleb128 Ltmp1974-Lfunc_begin38         ;     jumps to Ltmp1974
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1973-Lfunc_begin38         ; >> Call Site 4 <<
	.uleb128 Lfunc_end38-Ltmp1973           ;   Call between Ltmp1973 and Lfunc_end38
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
Ltmp2611:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2611
Lttbase38:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_pref_string
_tg_pref_string:                        ; @tg_pref_string
Lfunc_begin39:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception39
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
Ltmp1975:
Lloh2198:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh2199:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	mov	x1, x19
	bl	_prefs_get
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1976:
; %bb.1:
	mov	x21, x0
Lloh2200:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2201:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp1977:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1978:
; %bb.2:
Ltmp1979:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp1980:
; %bb.3:
	tbz	w0, #0, LBB54_5
; %bb.4:
	mov	x0, x21
	bl	_objc_retain
	mov	x22, x21
	b	LBB54_11
LBB54_5:
Lloh2202:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh2203:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1981:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1982:
; %bb.6:
Ltmp1983:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp1984:
; %bb.7:
	tbz	w0, #0, LBB54_10
; %bb.8:
Lloh2204:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.634@PAGE
Lloh2205:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.634@PAGEOFF]
Ltmp1985:
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1986:
; %bb.9:
	mov	x22, x0
	b	LBB54_11
LBB54_10:
	mov	x0, x20
	bl	_objc_retain
	mov	x22, x20
LBB54_11:
	mov	x0, x21
	bl	_objc_release
LBB54_12:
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
	tbz	x16, #62, Ltmp2612
	brk	#0xc471
Ltmp2612:
	b	_objc_autoreleaseReturnValue
LBB54_13:
Ltmp1987:
	cmp	w1, #1
	b.ne	LBB54_15
; %bb.14:
	bl	_objc_begin_catch
	mov	x0, x20
	bl	_objc_retain
	bl	_objc_end_catch
	mov	x22, x20
	b	LBB54_12
LBB54_15:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2198, Lloh2199
	.loh AdrpLdr	Lloh2200, Lloh2201
	.loh AdrpLdr	Lloh2202, Lloh2203
	.loh AdrpLdr	Lloh2204, Lloh2205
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
	.uleb128 Ltmp1975-Lfunc_begin39         ;   Call between Lfunc_begin39 and Ltmp1975
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1975-Lfunc_begin39         ; >> Call Site 2 <<
	.uleb128 Ltmp1980-Ltmp1975              ;   Call between Ltmp1975 and Ltmp1980
	.uleb128 Ltmp1987-Lfunc_begin39         ;     jumps to Ltmp1987
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1980-Lfunc_begin39         ; >> Call Site 3 <<
	.uleb128 Ltmp1981-Ltmp1980              ;   Call between Ltmp1980 and Ltmp1981
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1981-Lfunc_begin39         ; >> Call Site 4 <<
	.uleb128 Ltmp1986-Ltmp1981              ;   Call between Ltmp1981 and Ltmp1986
	.uleb128 Ltmp1987-Lfunc_begin39         ;     jumps to Ltmp1987
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1986-Lfunc_begin39         ; >> Call Site 5 <<
	.uleb128 Lfunc_end39-Ltmp1986           ;   Call between Ltmp1986 and Lfunc_end39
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
Ltmp2613:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2613
Lttbase39:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_sync_window
_tg_sync_window:                        ; @tg_sync_window
	.cfi_startproc
; %bb.0:
	cbz	w0, LBB55_4
; %bb.1:
Lloh2206:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh2207:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh2208:
	ldr	w8, [x8]
Lloh2209:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh2210:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh2211:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB55_4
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
	tbz	w0, #0, LBB55_5
; %bb.3:
	mov	w0, #1                          ; =0x1
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2614
	brk	#0xc471
Ltmp2614:
	b	_tg_window_show
LBB55_4:
	mov	w0, #0                          ; =0x0
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2615
	brk	#0xc471
Ltmp2615:
	b	_tg_window_show
LBB55_5:
Lloh2212:
	adrp	x8, _gLastError@PAGE
Lloh2213:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh2214:
	adrp	x9, l__unnamed_cfstring_.40@PAGE
Lloh2215:
	add	x9, x9, l__unnamed_cfstring_.40@PAGEOFF
	cmp	x8, #0
	csel	x0, x9, x8, eq
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2616
	brk	#0xc471
Ltmp2616:
	b	_tg_enter_failsafe
	.loh AdrpLdrGotLdr	Lloh2209, Lloh2210, Lloh2211
	.loh AdrpLdrGotLdr	Lloh2206, Lloh2207, Lloh2208
	.loh AdrpAdd	Lloh2214, Lloh2215
	.loh AdrpLdr	Lloh2212, Lloh2213
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tg_active_scene
_tg_active_scene:                       ; @tg_active_scene
Lfunc_begin40:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception40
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
Lloh2216:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2217:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2218:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh2219:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.677@PAGE
Lloh2220:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.677@PAGEOFF]
Lloh2221:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.679@PAGE
Lloh2222:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.679@PAGEOFF]
Ltmp1988:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1989:
; %bb.1:
Ltmp1990:
	mov	x19, x0
Lloh2223:
	adrp	x0, l__unnamed_cfstring_.682@PAGE
Lloh2224:
	add	x0, x0, l__unnamed_cfstring_.682@PAGEOFF
	bl	_NSSelectorFromString
	mov	x1, x0
Ltmp1991:
; %bb.2:
Ltmp1992:
	mov	x0, x19
	bl	_objc_opt_respondsToSelector
Ltmp1993:
; %bb.3:
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.496@PAGE
	str	x19, [sp, #8]                   ; 8-byte Folded Spill
	tbz	w0, #0, LBB56_26
; %bb.4:
Ltmp1995:
Lloh2225:
	adrp	x0, l__unnamed_cfstring_.682@PAGE
Lloh2226:
	add	x0, x0, l__unnamed_cfstring_.682@PAGEOFF
	bl	_NSSelectorFromString
Ltmp1996:
; %bb.5:
	mov	x2, x0
Lloh2227:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.684@PAGE
Lloh2228:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.684@PAGEOFF]
Ltmp1997:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1998:
; %bb.6:
	mov	x28, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_.496@PAGEOFF]
Ltmp2000:
Lloh2229:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh2230:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2001:
; %bb.7:
	mov	x24, x0
	cbz	x0, LBB56_24
; %bb.8:
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
Lloh2231:
	adrp	x25, l__unnamed_nsarray_@PAGE
Lloh2232:
	add	x25, x25, l__unnamed_nsarray_@PAGEOFF
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.692@PAGE
LBB56_9:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB56_10 Depth 2
	mov	x27, #0                         ; =0x0
LBB56_10:                               ;   Parent Loop BB56_9 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB56_12
; %bb.11:                               ;   in Loop: Header=BB56_10 Depth=2
Ltmp2003:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp2004:
LBB56_12:                               ;   in Loop: Header=BB56_10 Depth=2
	ldr	x8, [sp, #104]
	add	x8, x8, x27, lsl #3
	ldr	x0, [x8]
Ltmp2006:
	bl	_NSSelectorFromString
Ltmp2007:
; %bb.13:                               ;   in Loop: Header=BB56_10 Depth=2
	cbz	x28, LBB56_21
; %bb.14:                               ;   in Loop: Header=BB56_10 Depth=2
Ltmp2008:
	mov	x21, x0
	mov	x0, x28
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp2009:
; %bb.15:                               ;   in Loop: Header=BB56_10 Depth=2
	tbz	w0, #0, LBB56_21
; %bb.16:                               ;   in Loop: Header=BB56_10 Depth=2
Ltmp2011:
	mov	x0, x28
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2012:
; %bb.17:                               ;   in Loop: Header=BB56_10 Depth=2
	mov	x21, x0
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.692@PAGEOFF]
Ltmp2013:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp2014:
; %bb.18:                               ;   in Loop: Header=BB56_10 Depth=2
Ltmp2015:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp2016:
; %bb.19:                               ;   in Loop: Header=BB56_10 Depth=2
	tbnz	w0, #0, LBB56_50
; %bb.20:                               ;   in Loop: Header=BB56_10 Depth=2
Ltmp2018:
	mov	x0, x21
	bl	_objc_release
Ltmp2019:
LBB56_21:                               ;   in Loop: Header=BB56_10 Depth=2
	add	x27, x27, #1
	cmp	x24, x27
	b.ne	LBB56_10
; %bb.22:                               ;   in Loop: Header=BB56_9 Depth=1
Ltmp2020:
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x25
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2021:
; %bb.23:                               ;   in Loop: Header=BB56_9 Depth=1
	mov	x24, x0
	cbnz	x0, LBB56_9
LBB56_24:
Ltmp2023:
	mov	x0, x28
	bl	_objc_release
Ltmp2024:
; %bb.25:
	ldr	x19, [sp, #8]                   ; 8-byte Folded Reload
LBB56_26:
Ltmp2025:
Lloh2233:
	adrp	x0, l__unnamed_cfstring_.695@PAGE
Lloh2234:
	add	x0, x0, l__unnamed_cfstring_.695@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp2026:
; %bb.27:
	mov	x22, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh2235:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.697@PAGE
Lloh2236:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.697@PAGEOFF]
Ltmp2028:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2029:
; %bb.28:
	mov	x28, x0
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.496@PAGEOFF]
Ltmp2030:
	add	x2, sp, #32
	add	x3, sp, #160
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2031:
; %bb.29:
	mov	x24, x0
	cbz	x0, LBB56_49
; %bb.30:
	mov	x21, x28
	str	xzr, [sp, #24]                  ; 8-byte Folded Spill
	ldr	x8, [sp, #48]
	ldr	x28, [x8]
	mov	x23, #-1                        ; =0xffffffffffffffff
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.692@PAGE
LBB56_31:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB56_32 Depth 2
	mov	x20, #0                         ; =0x0
Lloh2237:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.699@PAGE
Lloh2238:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.699@PAGEOFF]
LBB56_32:                               ;   Parent Loop BB56_31 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB56_34
; %bb.33:                               ;   in Loop: Header=BB56_32 Depth=2
Ltmp2033:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp2034:
LBB56_34:                               ;   in Loop: Header=BB56_32 Depth=2
	ldr	x8, [sp, #40]
	add	x8, x8, x20, lsl #3
	ldr	x26, [x8]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.692@PAGEOFF]
Ltmp2035:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp2036:
; %bb.35:                               ;   in Loop: Header=BB56_32 Depth=2
Ltmp2037:
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
Ltmp2038:
; %bb.36:                               ;   in Loop: Header=BB56_32 Depth=2
	tbz	w0, #0, LBB56_45
; %bb.37:                               ;   in Loop: Header=BB56_32 Depth=2
	cbz	x22, LBB56_40
; %bb.38:                               ;   in Loop: Header=BB56_32 Depth=2
Ltmp2040:
	mov	x0, x26
	mov	x1, x22
	bl	_objc_opt_isKindOfClass
Ltmp2041:
; %bb.39:                               ;   in Loop: Header=BB56_32 Depth=2
	mov	x27, x0
	b	LBB56_41
LBB56_40:                               ;   in Loop: Header=BB56_32 Depth=2
	mov	w27, #0                         ; =0x0
LBB56_41:                               ;   in Loop: Header=BB56_32 Depth=2
Ltmp2042:
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
Ltmp2043:
; %bb.42:                               ;   in Loop: Header=BB56_32 Depth=2
	tst	w27, #0x1
	mov	w8, #2                          ; =0x2
	csel	x8, x8, xzr, ne
	cmp	x0, #0
	cinc	x27, x8, eq
	cmp	x27, x23
	b.le	LBB56_45
; %bb.43:                               ;   in Loop: Header=BB56_32 Depth=2
	mov	x0, x26
	bl	_objc_retain
Ltmp2045:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp2046:
; %bb.44:                               ;   in Loop: Header=BB56_32 Depth=2
	str	x26, [sp, #24]                  ; 8-byte Folded Spill
	mov	x23, x27
LBB56_45:                               ;   in Loop: Header=BB56_32 Depth=2
	add	x20, x20, #1
	cmp	x24, x20
	b.ne	LBB56_32
; %bb.46:                               ;   in Loop: Header=BB56_31 Depth=1
Ltmp2047:
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x21
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2048:
; %bb.47:                               ;   in Loop: Header=BB56_31 Depth=1
	mov	x24, x0
	cbnz	x0, LBB56_31
; %bb.48:
	mov	x28, x21
	ldr	x21, [sp, #24]                  ; 8-byte Folded Reload
	b	LBB56_50
LBB56_49:
	mov	x21, #0                         ; =0x0
LBB56_50:
Ltmp2050:
	mov	x0, x28
	bl	_objc_release
Ltmp2051:
; %bb.51:
Ltmp2052:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp2053:
LBB56_52:
	ldur	x8, [x29, #-96]
Lloh2239:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2240:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2241:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB56_54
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
	tbz	x16, #62, Ltmp2617
	brk	#0xc471
Ltmp2617:
	b	_objc_autoreleaseReturnValue
LBB56_54:
	bl	___stack_chk_fail
LBB56_55:
Ltmp2002:
	b	LBB56_69
LBB56_56:
Ltmp2027:
	b	LBB56_69
LBB56_57:
Ltmp2022:
	b	LBB56_69
LBB56_58:
Ltmp1999:
	b	LBB56_69
LBB56_59:
Ltmp2032:
	b	LBB56_69
LBB56_60:
Ltmp1994:
	b	LBB56_69
LBB56_61:
Ltmp2049:
	b	LBB56_69
LBB56_62:
Ltmp2005:
	b	LBB56_69
LBB56_63:
Ltmp2017:
	b	LBB56_69
LBB56_64:
Ltmp2010:
	b	LBB56_69
LBB56_65:
Ltmp2054:
LBB56_66:
	bl	__Unwind_Resume
LBB56_67:
Ltmp2044:
	b	LBB56_69
LBB56_68:
Ltmp2039:
LBB56_69:
	cmp	w1, #1
	b.ne	LBB56_66
; %bb.70:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB56_52
	.loh AdrpLdr	Lloh2221, Lloh2222
	.loh AdrpAdrp	Lloh2219, Lloh2221
	.loh AdrpLdr	Lloh2219, Lloh2220
	.loh AdrpLdrGotLdr	Lloh2216, Lloh2217, Lloh2218
	.loh AdrpAdd	Lloh2223, Lloh2224
	.loh AdrpAdd	Lloh2225, Lloh2226
	.loh AdrpLdr	Lloh2227, Lloh2228
	.loh AdrpAdd	Lloh2229, Lloh2230
	.loh AdrpAdd	Lloh2231, Lloh2232
	.loh AdrpAdd	Lloh2233, Lloh2234
	.loh AdrpLdr	Lloh2235, Lloh2236
	.loh AdrpLdr	Lloh2237, Lloh2238
	.loh AdrpLdrGotLdr	Lloh2239, Lloh2240, Lloh2241
Lfunc_end40:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table56:
Lexception40:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase40-Lttbaseref40
Lttbaseref40:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end40-Lcst_begin40
Lcst_begin40:
	.uleb128 Ltmp1988-Lfunc_begin40         ; >> Call Site 1 <<
	.uleb128 Ltmp1993-Ltmp1988              ;   Call between Ltmp1988 and Ltmp1993
	.uleb128 Ltmp1994-Lfunc_begin40         ;     jumps to Ltmp1994
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1995-Lfunc_begin40         ; >> Call Site 2 <<
	.uleb128 Ltmp1998-Ltmp1995              ;   Call between Ltmp1995 and Ltmp1998
	.uleb128 Ltmp1999-Lfunc_begin40         ;     jumps to Ltmp1999
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2000-Lfunc_begin40         ; >> Call Site 3 <<
	.uleb128 Ltmp2001-Ltmp2000              ;   Call between Ltmp2000 and Ltmp2001
	.uleb128 Ltmp2002-Lfunc_begin40         ;     jumps to Ltmp2002
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2003-Lfunc_begin40         ; >> Call Site 4 <<
	.uleb128 Ltmp2004-Ltmp2003              ;   Call between Ltmp2003 and Ltmp2004
	.uleb128 Ltmp2005-Lfunc_begin40         ;     jumps to Ltmp2005
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2006-Lfunc_begin40         ; >> Call Site 5 <<
	.uleb128 Ltmp2009-Ltmp2006              ;   Call between Ltmp2006 and Ltmp2009
	.uleb128 Ltmp2010-Lfunc_begin40         ;     jumps to Ltmp2010
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2011-Lfunc_begin40         ; >> Call Site 6 <<
	.uleb128 Ltmp2016-Ltmp2011              ;   Call between Ltmp2011 and Ltmp2016
	.uleb128 Ltmp2017-Lfunc_begin40         ;     jumps to Ltmp2017
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2018-Lfunc_begin40         ; >> Call Site 7 <<
	.uleb128 Ltmp2019-Ltmp2018              ;   Call between Ltmp2018 and Ltmp2019
	.uleb128 Ltmp2054-Lfunc_begin40         ;     jumps to Ltmp2054
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2020-Lfunc_begin40         ; >> Call Site 8 <<
	.uleb128 Ltmp2021-Ltmp2020              ;   Call between Ltmp2020 and Ltmp2021
	.uleb128 Ltmp2022-Lfunc_begin40         ;     jumps to Ltmp2022
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2023-Lfunc_begin40         ; >> Call Site 9 <<
	.uleb128 Ltmp2024-Ltmp2023              ;   Call between Ltmp2023 and Ltmp2024
	.uleb128 Ltmp2054-Lfunc_begin40         ;     jumps to Ltmp2054
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2025-Lfunc_begin40         ; >> Call Site 10 <<
	.uleb128 Ltmp2026-Ltmp2025              ;   Call between Ltmp2025 and Ltmp2026
	.uleb128 Ltmp2027-Lfunc_begin40         ;     jumps to Ltmp2027
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2028-Lfunc_begin40         ; >> Call Site 11 <<
	.uleb128 Ltmp2031-Ltmp2028              ;   Call between Ltmp2028 and Ltmp2031
	.uleb128 Ltmp2032-Lfunc_begin40         ;     jumps to Ltmp2032
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2033-Lfunc_begin40         ; >> Call Site 12 <<
	.uleb128 Ltmp2038-Ltmp2033              ;   Call between Ltmp2033 and Ltmp2038
	.uleb128 Ltmp2039-Lfunc_begin40         ;     jumps to Ltmp2039
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2040-Lfunc_begin40         ; >> Call Site 13 <<
	.uleb128 Ltmp2043-Ltmp2040              ;   Call between Ltmp2040 and Ltmp2043
	.uleb128 Ltmp2044-Lfunc_begin40         ;     jumps to Ltmp2044
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2043-Lfunc_begin40         ; >> Call Site 14 <<
	.uleb128 Ltmp2045-Ltmp2043              ;   Call between Ltmp2043 and Ltmp2045
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2045-Lfunc_begin40         ; >> Call Site 15 <<
	.uleb128 Ltmp2046-Ltmp2045              ;   Call between Ltmp2045 and Ltmp2046
	.uleb128 Ltmp2054-Lfunc_begin40         ;     jumps to Ltmp2054
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2047-Lfunc_begin40         ; >> Call Site 16 <<
	.uleb128 Ltmp2048-Ltmp2047              ;   Call between Ltmp2047 and Ltmp2048
	.uleb128 Ltmp2049-Lfunc_begin40         ;     jumps to Ltmp2049
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2050-Lfunc_begin40         ; >> Call Site 17 <<
	.uleb128 Ltmp2053-Ltmp2050              ;   Call between Ltmp2050 and Ltmp2053
	.uleb128 Ltmp2054-Lfunc_begin40         ;     jumps to Ltmp2054
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2053-Lfunc_begin40         ; >> Call Site 18 <<
	.uleb128 Lfunc_end40-Ltmp2053           ;   Call between Ltmp2053 and Lfunc_end40
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end40:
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
Ltmp2618:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2618
Lttbase40:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tg_update_blockers_now
lCPI57_0:
	.quad	0x3fc70a3d70a3d70a              ; double 0.17999999999999999
lCPI57_1:
	.quad	0x3f947ae147ae147b              ; double 0.02
lCPI57_2:
	.quad	0x3f847ae147ae147b              ; double 0.01
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_tg_update_blockers_now:                ; @tg_update_blockers_now
Lfunc_begin41:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception41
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
	sub	sp, sp, #1776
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
Lloh2242:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2243:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2244:
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
Lloh2245:
	adrp	x8, _gWin@PAGE
Lloh2246:
	ldr	x8, [x8, _gWin@PAGEOFF]
Lloh2247:
	adrp	x9, _gRoot@PAGE
Lloh2248:
	ldr	x9, [x9, _gRoot@PAGEOFF]
Lloh2249:
	adrp	x10, _g_rl_ready@GOTPAGE
Lloh2250:
	ldr	x10, [x10, _g_rl_ready@GOTPAGEOFF]
Lloh2251:
	adrp	x11, _g_inj_ready@GOTPAGE
Lloh2252:
	ldr	x11, [x11, _g_inj_ready@GOTPAGEOFF]
Lloh2253:
	ldr	w10, [x10]
Lloh2254:
	ldr	w11, [x11]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	ccmp	w10, #0, #4, ne
	ccmp	w11, #0, #4, ne
	b.eq	LBB57_156
; %bb.1:
Lloh2255:
	adrp	x0, _gLock@PAGE
Lloh2256:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Lloh2257:
	adrp	x8, _gState@PAGE+1576
Lloh2258:
	ldr	w10, [x8, _gState@PAGEOFF+1576]
	bic	w8, w10, w10, asr #31
	cmp	w8, #64
	mov	w9, #64                         ; =0x40
	csel	w20, w8, w9, lt
	str	w10, [sp, #12]                  ; 4-byte Folded Spill
	cmp	w10, #1
	b.lt	LBB57_3
; %bb.2:
	add	w8, w20, w20, lsl #1
	lsl	w2, w8, #3
Lloh2259:
	adrp	x1, _gState@PAGE+40
Lloh2260:
	add	x1, x1, _gState@PAGEOFF+40
	add	x0, sp, #224
	mov	w3, #1536                       ; =0x600
	bl	___memcpy_chk
LBB57_3:
Lloh2261:
	adrp	x8, _gState@PAGE+1
Lloh2262:
	add	x8, x8, _gState@PAGEOFF+1
	sub	x9, x8, #1
	ldr	w21, [x9, #2376]
	ldrb	w10, [x8]
	str	w10, [sp, #124]                 ; 4-byte Folded Spill
	ldrb	w19, [x8, #2594]
	ldr	w10, [x9, #2428]
	ldr	w8, [x9, #2432]
	stp	w8, w10, [sp, #32]              ; 8-byte Folded Spill
	ldr	d8, [x9, #2440]
	ldr	d9, [x9, #2448]
Ltmp2055:
Lloh2263:
	adrp	x0, _gLock@PAGE
Lloh2264:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp2056:
; %bb.4:
Lloh2265:
	adrp	x8, _gBlockWindows@PAGE
Lloh2266:
	ldr	x8, [x8, _gBlockWindows@PAGEOFF]
	cbnz	x8, LBB57_7
; %bb.5:
Lloh2267:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh2268:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Lloh2269:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.337@PAGE
Lloh2270:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.337@PAGEOFF]
Ltmp2057:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2058:
; %bb.6:
	adrp	x9, _gBlockWindows@PAGE
	ldr	x8, [x9, _gBlockWindows@PAGEOFF]
	str	x0, [x9, _gBlockWindows@PAGEOFF]
Ltmp2059:
	mov	x0, x8
	bl	_objc_release
Ltmp2060:
LBB57_7:
Lloh2271:
	adrp	x8, _gBlockFills@PAGE
Lloh2272:
	ldr	x8, [x8, _gBlockFills@PAGEOFF]
	cbnz	x8, LBB57_10
; %bb.8:
Lloh2273:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh2274:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Lloh2275:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.337@PAGE
Lloh2276:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.337@PAGEOFF]
Ltmp2061:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2062:
; %bb.9:
	adrp	x9, _gBlockFills@PAGE
	ldr	x8, [x9, _gBlockFills@PAGEOFF]
	str	x0, [x9, _gBlockFills@PAGEOFF]
Ltmp2063:
	mov	x0, x8
	bl	_objc_release
Ltmp2064:
LBB57_10:
Lloh2277:
	adrp	x8, _gBlockLayers@PAGE
Lloh2278:
	ldr	x8, [x8, _gBlockLayers@PAGEOFF]
	cbnz	x8, LBB57_13
; %bb.11:
Lloh2279:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh2280:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Lloh2281:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.337@PAGE
Lloh2282:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.337@PAGEOFF]
Ltmp2065:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2066:
; %bb.12:
	adrp	x9, _gBlockLayers@PAGE
	ldr	x8, [x9, _gBlockLayers@PAGEOFF]
	str	x0, [x9, _gBlockLayers@PAGEOFF]
Ltmp2067:
	mov	x0, x8
	bl	_objc_release
Ltmp2068:
LBB57_13:
Lloh2283:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh2284:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
	str	x8, [sp, #160]                  ; 8-byte Folded Spill
	ldr	w8, [sp, #12]                   ; 4-byte Folded Reload
	cmp	w8, #1
	b.lt	LBB57_75
; %bb.14:
	cmp	w21, #1
	b.ne	LBB57_75
; %bb.15:
	cbnz	w19, LBB57_75
; %bb.16:
	adrp	x8, _gWindowShown@PAGE
	ldrb	w8, [x8, _gWindowShown@PAGEOFF]
	tbz	w8, #0, LBB57_75
; %bb.17:
Lloh2285:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.639@PAGE
Lloh2286:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.639@PAGEOFF]
Lloh2287:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.644@PAGE
Lloh2288:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.644@PAGEOFF]
	str	x8, [sp, #128]                  ; 8-byte Folded Spill
Lloh2289:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.729@PAGE
Lloh2290:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.729@PAGEOFF]
	stp	x8, x9, [sp, #16]               ; 16-byte Folded Spill
Lloh2291:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.650@PAGE
Lloh2292:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.650@PAGEOFF]
	str	x8, [sp, #112]                  ; 8-byte Folded Spill
Lloh2293:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.652@PAGE
Lloh2294:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.652@PAGEOFF]
	str	x8, [sp, #152]                  ; 8-byte Folded Spill
Lloh2295:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.654@PAGE
Lloh2296:
	adrp	x9, _UIWindowLevelAlert@GOTPAGE
Lloh2297:
	ldr	x9, [x9, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh2298:
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.654@PAGEOFF]
Lloh2299:
	ldr	d0, [x9]
	fmov	d1, #12.00000000
	fadd	d10, d0, d1
Lloh2300:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.656@PAGE
Lloh2301:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.656@PAGEOFF]
Lloh2302:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.658@PAGE
Lloh2303:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.658@PAGEOFF]
	stp	x8, x10, [sp, #136]             ; 16-byte Folded Spill
Lloh2304:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.660@PAGE
Lloh2305:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.660@PAGEOFF]
	stp	x8, x9, [sp, #96]               ; 16-byte Folded Spill
Lloh2306:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.670@PAGE
Lloh2307:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.735@PAGE
Lloh2308:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.670@PAGEOFF]
	str	x8, [sp, #40]                   ; 8-byte Folded Spill
Lloh2309:
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.735@PAGEOFF]
	str	x8, [sp, #88]                   ; 8-byte Folded Spill
Lloh2310:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.666@PAGE
Lloh2311:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.668@PAGE
Lloh2312:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.738@PAGE
Lloh2313:
	adrp	x11, _OBJC_SELECTOR_REFERENCES_.740@PAGE
Lloh2314:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.666@PAGEOFF]
	str	x8, [sp, #80]                   ; 8-byte Folded Spill
Lloh2315:
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.668@PAGEOFF]
	str	x8, [sp, #72]                   ; 8-byte Folded Spill
Lloh2316:
	ldr	x21, [x10, _OBJC_SELECTOR_REFERENCES_.738@PAGEOFF]
Lloh2317:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.742@PAGE
Lloh2318:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.744@PAGE
Lloh2319:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.744@PAGEOFF]
	str	x8, [sp, #48]                   ; 8-byte Folded Spill
Lloh2320:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.351@PAGE
Lloh2321:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
Lloh2322:
	adrp	x8, lCPI57_0@PAGE
Lloh2323:
	ldr	d11, [x8, lCPI57_0@PAGEOFF]
Lloh2324:
	adrp	x8, lCPI57_2@PAGE
Lloh2325:
	ldr	d13, [x8, lCPI57_2@PAGEOFF]
Lloh2326:
	adrp	x8, lCPI57_1@PAGE
Lloh2327:
	ldr	d12, [x8, lCPI57_1@PAGEOFF]
Lloh2328:
	ldr	x10, [x11, _OBJC_SELECTOR_REFERENCES_.740@PAGEOFF]
                                        ; implicit-def: $x25
                                        ; implicit-def: $x19
Lloh2329:
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.742@PAGEOFF]
	stp	x8, x10, [sp, #56]              ; 16-byte Folded Spill
LBB57_18:                               ; =>This Inner Loop Header: Depth=1
Lloh2330:
	adrp	x8, _gBlockWindows@PAGE
Lloh2331:
	ldr	x0, [x8, _gBlockWindows@PAGEOFF]
Ltmp2084:
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2085:
; %bb.19:                               ;   in Loop: Header=BB57_18 Depth=1
	cmp	w20, w0
	b.le	LBB57_89
; %bb.20:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2187:
	bl	_tg_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2188:
; %bb.21:                               ;   in Loop: Header=BB57_18 Depth=1
	mov	x26, x0
	cbz	x0, LBB57_25
; %bb.22:                               ;   in Loop: Header=BB57_18 Depth=1
Lloh2332:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.720@PAGE
Lloh2333:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.720@PAGEOFF]
Ltmp2190:
	bl	_objc_alloc
Ltmp2191:
; %bb.23:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2192:
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	x2, x26
	bl	_objc_msgSend
Ltmp2193:
; %bb.24:                               ;   in Loop: Header=BB57_18 Depth=1
	mov	x24, x0
	cbnz	x0, LBB57_30
LBB57_25:                               ;   in Loop: Header=BB57_18 Depth=1
Lloh2334:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.720@PAGE
Lloh2335:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.720@PAGEOFF]
Ltmp2195:
	bl	_objc_alloc
Ltmp2196:
; %bb.26:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2197:
	mov	x8, #4636737291354636288        ; =0x4059000000000000
	fmov	d2, x8
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	mov.16b	v3, v2
	bl	_objc_msgSend
Ltmp2198:
; %bb.27:                               ;   in Loop: Header=BB57_18 Depth=1
	mov	x24, x0
	cbnz	x0, LBB57_30
LBB57_28:                               ;   in Loop: Header=BB57_18 Depth=1
Lloh2336:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.721@PAGE
Lloh2337:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.721@PAGEOFF]
Ltmp2200:
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
Lloh2338:
	adrp	x2, l__unnamed_cfstring_.724@PAGE
Lloh2339:
	add	x2, x2, l__unnamed_cfstring_.724@PAGEOFF
Lloh2340:
	adrp	x3, l__unnamed_cfstring_.727@PAGE
Lloh2341:
	add	x3, x3, l__unnamed_cfstring_.727@PAGEOFF
	bl	_objc_msgSend
Ltmp2201:
; %bb.29:                               ;   in Loop: Header=BB57_18 Depth=1
	mov	x24, #0                         ; =0x0
LBB57_30:                               ;   in Loop: Header=BB57_18 Depth=1
Lloh2342:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.648@PAGE
Lloh2343:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.648@PAGEOFF]
Ltmp2202:
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2203:
; %bb.31:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2204:
	mov	x27, x0
	mov	x0, x24
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	mov	x2, x27
	bl	_objc_msgSend
Ltmp2205:
; %bb.32:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2206:
	mov	x0, x27
	bl	_objc_release
Ltmp2207:
; %bb.33:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2208:
	mov	x0, x24
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2209:
; %bb.34:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2210:
	mov	x0, x24
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	mov.16b	v0, v10
	bl	_objc_msgSend
Ltmp2211:
; %bb.35:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2212:
	mov	x0, x24
	ldr	x1, [sp, #136]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2213:
; %bb.36:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2214:
	mov	x0, x24
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2215:
; %bb.37:                               ;   in Loop: Header=BB57_18 Depth=1
Lloh2344:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.730@PAGE
Lloh2345:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.730@PAGEOFF]
Ltmp2217:
	bl	_objc_alloc
Ltmp2218:
; %bb.38:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2219:
	mov	x8, #4636737291354636288        ; =0x4059000000000000
	fmov	d2, x8
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	mov.16b	v3, v2
	bl	_objc_msgSend
Ltmp2220:
; %bb.39:                               ;   in Loop: Header=BB57_18 Depth=1
	mov	x27, x0
	cbnz	x0, LBB57_41
; %bb.40:                               ;   in Loop: Header=BB57_18 Depth=1
Lloh2346:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.721@PAGE
Lloh2347:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.721@PAGEOFF]
Ltmp2221:
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
Lloh2348:
	adrp	x2, l__unnamed_cfstring_.724@PAGE
Lloh2349:
	add	x2, x2, l__unnamed_cfstring_.724@PAGEOFF
Lloh2350:
	adrp	x3, l__unnamed_cfstring_.733@PAGE
Lloh2351:
	add	x3, x3, l__unnamed_cfstring_.733@PAGEOFF
	bl	_objc_msgSend
Ltmp2222:
LBB57_41:                               ;   in Loop: Header=BB57_18 Depth=1
Lloh2352:
	adrp	x8, _gFillViewTint@PAGE
Lloh2353:
	ldr	x22, [x8, _gFillViewTint@PAGEOFF]
	mov	x2, x22
	cbnz	x22, LBB57_44
; %bb.42:                               ;   in Loop: Header=BB57_18 Depth=1
Lloh2354:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.648@PAGE
Lloh2355:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.648@PAGEOFF]
Ltmp2223:
	fmov	d0, #1.00000000
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov.16b	v1, v11
	mov.16b	v2, v11
	mov.16b	v3, v13
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2224:
; %bb.43:                               ;   in Loop: Header=BB57_18 Depth=1
	mov	x19, x0
	mov	x2, x0
LBB57_44:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2225:
	mov	x0, x27
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2226:
; %bb.45:                               ;   in Loop: Header=BB57_18 Depth=1
	cbnz	x22, LBB57_47
; %bb.46:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2227:
	mov	x0, x19
	bl	_objc_release
Ltmp2228:
LBB57_47:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2229:
	mov	x0, x27
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2230:
; %bb.48:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2231:
	mov	x0, x27
	ldr	x1, [sp, #136]                  ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2232:
; %bb.49:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2233:
	fmov	d0, #1.00000000
	mov	x0, x27
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2234:
; %bb.50:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2235:
	mov	x0, x27
	ldr	x1, [sp, #80]                   ; 8-byte Folded Reload
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp2236:
; %bb.51:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2237:
	mov	x0, x24
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	mov	x2, x27
	bl	_objc_msgSend
Ltmp2238:
; %bb.52:                               ;   in Loop: Header=BB57_18 Depth=1
Lloh2356:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.736@PAGE
Lloh2357:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.736@PAGEOFF]
Ltmp2240:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2241:
; %bb.53:                               ;   in Loop: Header=BB57_18 Depth=1
	mov	x28, x0
Lloh2358:
	adrp	x8, _gFillColor@PAGE
Lloh2359:
	ldr	x22, [x8, _gFillColor@PAGEOFF]
	mov	x0, x22
	cbnz	x22, LBB57_56
; %bb.54:                               ;   in Loop: Header=BB57_18 Depth=1
Lloh2360:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.648@PAGE
Lloh2361:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.648@PAGEOFF]
Ltmp2242:
	fmov	d0, #1.00000000
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov.16b	v1, v11
	mov.16b	v2, v11
	mov.16b	v3, v12
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2243:
; %bb.55:                               ;   in Loop: Header=BB57_18 Depth=1
	mov	x25, x0
LBB57_56:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2244:
	bl	_objc_retainAutorelease
Ltmp2245:
; %bb.57:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2246:
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2247:
; %bb.58:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2248:
	mov	x2, x0
	mov	x0, x28
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2249:
; %bb.59:                               ;   in Loop: Header=BB57_18 Depth=1
	cbnz	x22, LBB57_61
; %bb.60:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2250:
	mov	x0, x25
	bl	_objc_release
Ltmp2251:
LBB57_61:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2252:
	mov	x0, x27
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2253:
; %bb.62:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2254:
	mov	x22, x0
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	mov	x2, x28
	bl	_objc_msgSend
Ltmp2255:
; %bb.63:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2256:
	mov	x0, x22
	bl	_objc_release
Ltmp2257:
; %bb.64:                               ;   in Loop: Header=BB57_18 Depth=1
Lloh2362:
	adrp	x8, _gBlockWindows@PAGE
Lloh2363:
	ldr	x0, [x8, _gBlockWindows@PAGEOFF]
Ltmp2258:
	mov	x1, x23
	mov	x2, x24
	bl	_objc_msgSend
Ltmp2259:
; %bb.65:                               ;   in Loop: Header=BB57_18 Depth=1
Lloh2364:
	adrp	x8, _gBlockFills@PAGE
Lloh2365:
	ldr	x0, [x8, _gBlockFills@PAGEOFF]
Ltmp2260:
	mov	x1, x23
	mov	x2, x27
	bl	_objc_msgSend
Ltmp2261:
; %bb.66:                               ;   in Loop: Header=BB57_18 Depth=1
Lloh2366:
	adrp	x8, _gBlockLayers@PAGE
Lloh2367:
	ldr	x0, [x8, _gBlockLayers@PAGEOFF]
Ltmp2262:
	mov	x1, x23
	mov	x2, x28
	bl	_objc_msgSend
Ltmp2263:
; %bb.67:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2291:
	mov	x0, x28
	bl	_objc_release
Ltmp2292:
; %bb.68:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2293:
	mov	x0, x27
	bl	_objc_release
Ltmp2294:
; %bb.69:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2295:
	mov	x0, x24
	bl	_objc_release
Ltmp2296:
; %bb.70:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2297:
	mov	x0, x26
	bl	_objc_release
Ltmp2298:
	b	LBB57_18
LBB57_71:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2199:
	mov	x24, x0
	cmp	w1, #1
	b.ne	LBB57_177
; %bb.72:                               ;   in Loop: Header=BB57_18 Depth=1
	mov	x0, x24
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB57_28
LBB57_73:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2194:
	mov	x24, x0
	cmp	w1, #1
	b.ne	LBB57_177
; %bb.74:                               ;   in Loop: Header=BB57_18 Depth=1
	mov	x0, x24
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB57_25
LBB57_75:
Lloh2368:
	adrp	x8, _gBlockWindows@PAGE
Lloh2369:
	ldr	x0, [x8, _gBlockWindows@PAGEOFF]
Ltmp2069:
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2070:
; %bb.76:
	cbz	x0, LBB57_88
; %bb.77:
	mov	x19, #0                         ; =0x0
Lloh2370:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.719@PAGE
Lloh2371:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.719@PAGEOFF]
Lloh2372:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.658@PAGE
Lloh2373:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.658@PAGEOFF]
Lloh2374:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.370@PAGE
Lloh2375:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
Lloh2376:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.660@PAGE
Lloh2377:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.660@PAGEOFF]
LBB57_78:                               ; =>This Inner Loop Header: Depth=1
Lloh2378:
	adrp	x8, _gBlockWindows@PAGE
Lloh2379:
	ldr	x0, [x8, _gBlockWindows@PAGEOFF]
Ltmp2071:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2072:
; %bb.79:                               ;   in Loop: Header=BB57_78 Depth=1
Ltmp2073:
	mov	x24, x0
	mov	x1, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2074:
; %bb.80:                               ;   in Loop: Header=BB57_78 Depth=1
Ltmp2075:
	mov	x0, x24
	mov	x1, x22
	bl	_objc_msgSend
Ltmp2076:
; %bb.81:                               ;   in Loop: Header=BB57_78 Depth=1
	tbnz	w0, #0, LBB57_83
; %bb.82:                               ;   in Loop: Header=BB57_78 Depth=1
Ltmp2077:
	mov	x0, x24
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2078:
LBB57_83:                               ;   in Loop: Header=BB57_78 Depth=1
Ltmp2080:
	mov	x0, x24
	bl	_objc_release
Ltmp2081:
LBB57_84:                               ;   in Loop: Header=BB57_78 Depth=1
Lloh2380:
	adrp	x8, _gBlockWindows@PAGE
Lloh2381:
	ldr	x0, [x8, _gBlockWindows@PAGEOFF]
Ltmp2082:
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2083:
; %bb.85:                               ;   in Loop: Header=BB57_78 Depth=1
	add	x19, x19, #1
	cmp	x19, x0
	b.hs	LBB57_88
	b	LBB57_78
LBB57_86:                               ;   in Loop: Header=BB57_78 Depth=1
Ltmp2079:
	mov	x24, x0
	cmp	w1, #1
	b.ne	LBB57_206
; %bb.87:                               ;   in Loop: Header=BB57_78 Depth=1
	mov	x0, x24
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB57_84
LBB57_88:
	mov	w19, #0                         ; =0x0
	b	LBB57_155
LBB57_89:
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.745@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.745@PAGEOFF]
Lloh2382:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.747@PAGE
Lloh2383:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.747@PAGEOFF]
Ltmp2087:
	mov	w21, #0                         ; =0x0
	bl	_objc_msgSend
Ltmp2088:
; %bb.90:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.745@PAGEOFF]
Lloh2384:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.749@PAGE
Lloh2385:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.749@PAGEOFF]
Ltmp2089:
	mov	w21, #0                         ; =0x0
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2090:
; %bb.91:
	ldr	w8, [sp, #12]                   ; 4-byte Folded Reload
	cmp	w8, #1
	b.lt	LBB57_141
; %bb.92:
	mov	x19, #0                         ; =0x0
	str	wzr, [sp, #136]                 ; 4-byte Folded Spill
Lloh2386:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.719@PAGE
Lloh2387:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.719@PAGEOFF]
Lloh2388:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.656@PAGE
Lloh2389:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.656@PAGEOFF]
Lloh2390:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.751@PAGE
Lloh2391:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.751@PAGEOFF]
Lloh2392:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.652@PAGE
Lloh2393:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.652@PAGEOFF]
	stp	x8, x9, [sp, #96]               ; 16-byte Folded Spill
Lloh2394:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.658@PAGE
Lloh2395:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.658@PAGEOFF]
Lloh2396:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.735@PAGE
Lloh2397:
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.735@PAGEOFF]
Lloh2398:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.660@PAGE
Lloh2399:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.660@PAGEOFF]
	stp	x9, x8, [sp, #144]              ; 16-byte Folded Spill
Lloh2400:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.754@PAGE
Lloh2401:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.754@PAGEOFF]
	stp	x8, x10, [sp, #80]              ; 16-byte Folded Spill
Lloh2402:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.756@PAGE
Lloh2403:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.756@PAGEOFF]
Lloh2404:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.758@PAGE
Lloh2405:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.758@PAGEOFF]
	stp	x8, x9, [sp, #64]               ; 16-byte Folded Spill
Lloh2406:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.760@PAGE
Lloh2407:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.670@PAGE
Lloh2408:
	ldr	x9, [x9, _OBJC_SELECTOR_REFERENCES_.670@PAGEOFF]
	str	x9, [sp, #24]                   ; 8-byte Folded Spill
	ldr	w9, [sp, #124]                  ; 4-byte Folded Reload
	cmp	w9, #0
	movi.2d	v0, #0000000000000000
	fmov	d1, #2.00000000
	fcsel	d13, d1, d0, ne
Lloh2409:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.762@PAGE
Lloh2410:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.740@PAGE
Lloh2411:
	ldr	x10, [x10, _OBJC_SELECTOR_REFERENCES_.740@PAGEOFF]
	str	x10, [sp, #128]                 ; 8-byte Folded Spill
Lloh2412:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.370@PAGE
	add	x28, sp, #224
Lloh2413:
	adrp	x11, _OBJC_SELECTOR_REFERENCES_.742@PAGE
Lloh2414:
	ldr	x11, [x11, _OBJC_SELECTOR_REFERENCES_.742@PAGEOFF]
Lloh2415:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.760@PAGEOFF]
	stp	x8, x11, [sp, #48]              ; 16-byte Folded Spill
Lloh2416:
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.762@PAGEOFF]
	str	x8, [sp, #40]                   ; 8-byte Folded Spill
Lloh2417:
	ldr	x8, [x10, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
	str	x8, [sp, #112]                  ; 8-byte Folded Spill
LBB57_93:                               ; =>This Inner Loop Header: Depth=1
Lloh2418:
	adrp	x8, _gBlockWindows@PAGE
Lloh2419:
	ldr	x0, [x8, _gBlockWindows@PAGEOFF]
Ltmp2091:
	mov	x1, x21
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2092:
; %bb.94:                               ;   in Loop: Header=BB57_93 Depth=1
	mov	x22, x0
Lloh2420:
	adrp	x8, _gBlockFills@PAGE
Lloh2421:
	ldr	x0, [x8, _gBlockFills@PAGEOFF]
Ltmp2094:
	mov	x1, x21
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2095:
; %bb.95:                               ;   in Loop: Header=BB57_93 Depth=1
	mov	x24, x0
Lloh2422:
	adrp	x8, _gBlockLayers@PAGE
Lloh2423:
	ldr	x0, [x8, _gBlockLayers@PAGEOFF]
Ltmp2097:
	mov	x1, x21
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2098:
; %bb.96:                               ;   in Loop: Header=BB57_93 Depth=1
Ltmp2100:
	mov	x26, x0
	fmov	d2, #3.00000000
	add	x3, sp, #168
	mov	x0, x28
	ldp	w2, w1, [sp, #32]               ; 8-byte Folded Reload
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_blocker_rect
Ltmp2101:
; %bb.97:                               ;   in Loop: Header=BB57_93 Depth=1
	cbz	w0, LBB57_103
; %bb.98:                               ;   in Loop: Header=BB57_93 Depth=1
Ltmp2102:
	mov	x0, x22
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	mov.16b	v0, v10
	bl	_objc_msgSend
Ltmp2103:
; %bb.99:                               ;   in Loop: Header=BB57_93 Depth=1
	ldp	d0, d1, [sp, #168]
	ldp	d2, d3, [sp, #184]
Ltmp2104:
	mov	x0, x22
	mov	x1, x23
	bl	_objc_msgSend
Ltmp2105:
; %bb.100:                              ;   in Loop: Header=BB57_93 Depth=1
	ldp	d2, d3, [sp, #184]
Ltmp2106:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x24
	mov	x1, x23
	bl	_objc_msgSend
Ltmp2107:
; %bb.101:                              ;   in Loop: Header=BB57_93 Depth=1
	ldr	w8, [sp, #124]                  ; 4-byte Folded Reload
	cbz	w8, LBB57_107
; %bb.102:                              ;   in Loop: Header=BB57_93 Depth=1
Lloh2424:
	adrp	x8, _gFillViewTintDebug@PAGE
Lloh2425:
	ldr	x8, [x8, _gFillViewTintDebug@PAGEOFF]
Lloh2426:
	adrp	x9, _gFillViewTint@PAGE
Lloh2427:
	ldr	x9, [x9, _gFillViewTint@PAGEOFF]
	cmp	x8, #0
	csel	x2, x9, x8, eq
	b	LBB57_108
LBB57_103:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2154:
	mov	x0, x22
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2155:
; %bb.104:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2156:
	mov	x0, x22
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2157:
; %bb.105:                              ;   in Loop: Header=BB57_93 Depth=1
	tbnz	w0, #0, LBB57_135
; %bb.106:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2158:
	mov	x0, x22
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2159:
	b	LBB57_135
LBB57_107:                              ;   in Loop: Header=BB57_93 Depth=1
Lloh2428:
	adrp	x8, _gFillViewTint@PAGE
Lloh2429:
	ldr	x2, [x8, _gFillViewTint@PAGEOFF]
LBB57_108:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2108:
	mov	x0, x24
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2109:
; %bb.109:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2110:
	mov	x0, x24
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2111:
; %bb.110:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2112:
	fmov	d0, #1.00000000
	mov	x0, x24
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2113:
; %bb.111:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2114:
	mov	x0, x24
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2115:
; %bb.112:                              ;   in Loop: Header=BB57_93 Depth=1
	ldp	d2, d3, [sp, #184]
Ltmp2116:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x26
	mov	x1, x23
	bl	_objc_msgSend
Ltmp2117:
; %bb.113:                              ;   in Loop: Header=BB57_93 Depth=1
Lloh2430:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.752@PAGE
Lloh2431:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.752@PAGEOFF]
	ldp	d1, d2, [sp, #208]
	ldr	d0, [sp, #200]
	fsub	d0, d0, d2
	fsub	d1, d1, d2
	fadd	d2, d2, d2
Ltmp2118:
	ldr	x1, [sp, #80]                   ; 8-byte Folded Reload
	mov.16b	v3, v2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2119:
; %bb.114:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2120:
	mov	x25, x0
	bl	_objc_retainAutorelease
Ltmp2121:
; %bb.115:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2122:
	mov	x0, x25
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2123:
; %bb.116:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2124:
	mov	x2, x0
	mov	x0, x26
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2125:
; %bb.117:                              ;   in Loop: Header=BB57_93 Depth=1
	ldr	w8, [sp, #124]                  ; 4-byte Folded Reload
	cbz	w8, LBB57_119
; %bb.118:                              ;   in Loop: Header=BB57_93 Depth=1
Lloh2432:
	adrp	x8, _gFillColorDebug@PAGE
Lloh2433:
	ldr	x8, [x8, _gFillColorDebug@PAGEOFF]
Lloh2434:
	adrp	x9, _gFillColor@PAGE
Lloh2435:
	ldr	x9, [x9, _gFillColor@PAGEOFF]
	cmp	x8, #0
	csel	x27, x9, x8, eq
	b	LBB57_120
LBB57_119:                              ;   in Loop: Header=BB57_93 Depth=1
Lloh2436:
	adrp	x8, _gFillColor@PAGE
Lloh2437:
	ldr	x27, [x8, _gFillColor@PAGEOFF]
	cbz	x27, LBB57_139
LBB57_120:                              ;   in Loop: Header=BB57_93 Depth=1
	mov	x0, x27
	bl	_objc_retain
LBB57_121:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2129:
	mov	x0, x27
	bl	_objc_retainAutorelease
Ltmp2130:
; %bb.122:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2131:
	mov	x0, x27
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2132:
; %bb.123:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2133:
	mov	x2, x0
	mov	x0, x26
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2134:
; %bb.124:                              ;   in Loop: Header=BB57_93 Depth=1
	ldr	w8, [sp, #124]                  ; 4-byte Folded Reload
	cmp	w8, #0
Lloh2438:
	adrp	x8, _gRingColor@PAGE
Lloh2439:
	add	x8, x8, _gRingColor@PAGEOFF
Lloh2440:
	adrp	x9, _gClearColor@PAGE
Lloh2441:
	add	x9, x9, _gClearColor@PAGEOFF
	csel	x8, x8, x9, ne
	ldr	x0, [x8]
Ltmp2135:
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2136:
; %bb.125:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2137:
	mov	x2, x0
	mov	x0, x26
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2138:
; %bb.126:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2139:
	mov	x0, x26
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov.16b	v0, v13
	bl	_objc_msgSend
Ltmp2140:
; %bb.127:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2141:
	mov	x0, x26
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2142:
; %bb.128:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2143:
	mov	x0, x22
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2144:
; %bb.129:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2145:
	mov	x0, x22
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2146:
; %bb.130:                              ;   in Loop: Header=BB57_93 Depth=1
	cbz	w0, LBB57_132
; %bb.131:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2147:
	mov	x0, x22
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2148:
LBB57_132:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2150:
	mov	x0, x27
	bl	_objc_release
Ltmp2151:
; %bb.133:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2152:
	mov	x0, x25
	bl	_objc_release
Ltmp2153:
; %bb.134:                              ;   in Loop: Header=BB57_93 Depth=1
	ldr	w8, [sp, #136]                  ; 4-byte Folded Reload
	add	w8, w8, #1
	str	w8, [sp, #136]                  ; 4-byte Folded Spill
LBB57_135:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2161:
	mov	x0, x26
	bl	_objc_release
Ltmp2162:
; %bb.136:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2163:
	mov	x0, x24
	bl	_objc_release
Ltmp2164:
; %bb.137:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2165:
	mov	x0, x22
	bl	_objc_release
Ltmp2166:
; %bb.138:                              ;   in Loop: Header=BB57_93 Depth=1
	add	x19, x19, #1
	add	x28, x28, #24
	cmp	x20, x19
	b.eq	LBB57_142
	b	LBB57_93
LBB57_139:                              ;   in Loop: Header=BB57_93 Depth=1
Lloh2442:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.648@PAGE
Lloh2443:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.648@PAGEOFF]
Ltmp2127:
	fmov	d0, #1.00000000
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov.16b	v1, v11
	mov.16b	v2, v11
	mov.16b	v3, v12
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2128:
; %bb.140:                              ;   in Loop: Header=BB57_93 Depth=1
	mov	x27, x0
	b	LBB57_121
LBB57_141:
	str	wzr, [sp, #136]                 ; 4-byte Folded Spill
LBB57_142:
Lloh2444:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.719@PAGE
Lloh2445:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.719@PAGEOFF]
Lloh2446:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.658@PAGE
Lloh2447:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.658@PAGEOFF]
Lloh2448:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.370@PAGE
Lloh2449:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
Lloh2450:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.660@PAGE
Lloh2451:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.660@PAGEOFF]
LBB57_143:                              ; =>This Inner Loop Header: Depth=1
Lloh2452:
	adrp	x8, _gBlockWindows@PAGE
Lloh2453:
	ldr	x0, [x8, _gBlockWindows@PAGEOFF]
Ltmp2167:
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2168:
; %bb.144:                              ;   in Loop: Header=BB57_143 Depth=1
	cmp	x20, x0
	b.hs	LBB57_152
; %bb.145:                              ;   in Loop: Header=BB57_143 Depth=1
Lloh2454:
	adrp	x8, _gBlockWindows@PAGE
Lloh2455:
	ldr	x0, [x8, _gBlockWindows@PAGEOFF]
Ltmp2176:
	mov	x1, x19
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2177:
; %bb.146:                              ;   in Loop: Header=BB57_143 Depth=1
Ltmp2178:
	mov	x24, x0
	mov	x1, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2179:
; %bb.147:                              ;   in Loop: Header=BB57_143 Depth=1
Ltmp2180:
	mov	x0, x24
	mov	x1, x22
	bl	_objc_msgSend
Ltmp2181:
; %bb.148:                              ;   in Loop: Header=BB57_143 Depth=1
	tbnz	w0, #0, LBB57_150
; %bb.149:                              ;   in Loop: Header=BB57_143 Depth=1
Ltmp2182:
	mov	x0, x24
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2183:
LBB57_150:                              ;   in Loop: Header=BB57_143 Depth=1
Ltmp2185:
	mov	x0, x24
	bl	_objc_release
Ltmp2186:
; %bb.151:                              ;   in Loop: Header=BB57_143 Depth=1
	add	x20, x20, #1
	b	LBB57_143
LBB57_152:
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.745@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.745@PAGEOFF]
Lloh2456:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.764@PAGE
Lloh2457:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.764@PAGEOFF]
	mov	w21, #1                         ; =0x1
Ltmp2170:
	bl	_objc_msgSend
Ltmp2171:
; %bb.153:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.745@PAGEOFF]
Lloh2458:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.766@PAGE
Lloh2459:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.766@PAGEOFF]
Ltmp2173:
	bl	_objc_msgSend
Ltmp2174:
; %bb.154:
	ldr	w19, [sp, #136]                 ; 4-byte Folded Reload
LBB57_155:
	adrp	x8, _gBlockerShownCount@PAGE
	str	w19, [x8, _gBlockerShownCount@PAGEOFF]
LBB57_156:
	ldur	x8, [x29, #-144]
Lloh2460:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2461:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2462:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB57_158
; %bb.157:
	add	sp, sp, #1776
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
LBB57_158:
	bl	___stack_chk_fail
LBB57_159:
Ltmp2175:
	mov	x24, x0
	cmp	w1, #1
	b.ne	LBB57_177
; %bb.160:
	mov	x0, x24
	bl	_objc_begin_catch
	ldr	w19, [sp, #136]                 ; 4-byte Folded Reload
	b	LBB57_198
LBB57_161:
Ltmp2172:
	mov	x24, x0
	b	LBB57_178
LBB57_162:
Ltmp2093:
	b	LBB57_172
LBB57_163:
Ltmp2096:
	b	LBB57_172
LBB57_164:
Ltmp2099:
	b	LBB57_172
LBB57_165:
Ltmp2189:
	b	LBB57_176
LBB57_166:
Ltmp2169:
	b	LBB57_172
LBB57_167:
Ltmp2086:
	b	LBB57_176
LBB57_168:
Ltmp2126:
	b	LBB57_172
LBB57_169:
Ltmp2184:
	b	LBB57_172
LBB57_170:
Ltmp2149:
	b	LBB57_172
LBB57_171:
Ltmp2160:
LBB57_172:
	mov	x24, x0
	mov	w21, #1                         ; =0x1
	b	LBB57_178
LBB57_173:
Ltmp2216:
	b	LBB57_176
LBB57_174:
Ltmp2264:
	b	LBB57_176
LBB57_175:
Ltmp2239:
LBB57_176:
	mov	x24, x0
LBB57_177:
	mov	w21, #0                         ; =0x0
LBB57_178:
	cmp	w1, #1
	b.ne	LBB57_206
; %bb.179:
	mov	w26, #1                         ; =0x1
	mov	x0, x24
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
	cbz	w21, LBB57_181
; %bb.180:
Lloh2463:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.745@PAGE
Lloh2464:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.745@PAGEOFF]
Lloh2465:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.764@PAGE
Lloh2466:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.764@PAGEOFF]
Ltmp2265:
	bl	_objc_msgSend
Ltmp2266:
LBB57_181:
Lloh2467:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2468:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2469:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh2470:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp2268:
	str	x19, [sp]
Lloh2471:
	adrp	x2, l__unnamed_cfstring_.769@PAGE
Lloh2472:
	add	x2, x2, l__unnamed_cfstring_.769@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2269:
; %bb.182:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
Ltmp2270:
	mov	x0, x8
	bl	_objc_release
Ltmp2271:
; %bb.183:
Ltmp2272:
	str	x19, [sp]
Lloh2473:
	adrp	x0, l__unnamed_cfstring_.772@PAGE
Lloh2474:
	add	x0, x0, l__unnamed_cfstring_.772@PAGEOFF
	bl	_rl_log
Ltmp2273:
; %bb.184:
	mov	x20, #0                         ; =0x0
Lloh2475:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.719@PAGE
Lloh2476:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.719@PAGEOFF]
Lloh2477:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.658@PAGE
Lloh2478:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.658@PAGEOFF]
Lloh2479:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.370@PAGE
Lloh2480:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
Lloh2481:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.660@PAGE
Lloh2482:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.660@PAGEOFF]
LBB57_185:                              ; =>This Inner Loop Header: Depth=1
Lloh2483:
	adrp	x8, _gBlockWindows@PAGE
Lloh2484:
	ldr	x0, [x8, _gBlockWindows@PAGEOFF]
Ltmp2275:
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2276:
; %bb.186:                              ;   in Loop: Header=BB57_185 Depth=1
	cmp	x20, x0
	b.hs	LBB57_196
; %bb.187:                              ;   in Loop: Header=BB57_185 Depth=1
Lloh2485:
	adrp	x8, _gBlockWindows@PAGE
Lloh2486:
	ldr	x0, [x8, _gBlockWindows@PAGEOFF]
Ltmp2280:
	mov	x1, x21
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2281:
; %bb.188:                              ;   in Loop: Header=BB57_185 Depth=1
Ltmp2282:
	mov	x24, x0
	mov	x1, x22
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2283:
; %bb.189:                              ;   in Loop: Header=BB57_185 Depth=1
Ltmp2284:
	mov	x0, x24
	mov	x1, x23
	bl	_objc_msgSend
Ltmp2285:
; %bb.190:                              ;   in Loop: Header=BB57_185 Depth=1
	tbnz	w0, #0, LBB57_192
; %bb.191:                              ;   in Loop: Header=BB57_185 Depth=1
Ltmp2286:
	mov	x0, x24
	mov	x1, x25
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2287:
LBB57_192:                              ;   in Loop: Header=BB57_185 Depth=1
Ltmp2289:
	mov	x0, x24
	bl	_objc_release
Ltmp2290:
LBB57_193:                              ;   in Loop: Header=BB57_185 Depth=1
	add	x20, x20, #1
	b	LBB57_185
LBB57_194:                              ;   in Loop: Header=BB57_185 Depth=1
Ltmp2288:
	mov	x24, x0
	cmp	w1, w26
	b.ne	LBB57_204
; %bb.195:                              ;   in Loop: Header=BB57_185 Depth=1
	mov	x0, x24
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB57_193
LBB57_196:
Ltmp2278:
	mov	x0, x19
	bl	_objc_release
Ltmp2279:
; %bb.197:
	mov	w19, #0                         ; =0x0
LBB57_198:
	bl	_objc_end_catch
	b	LBB57_155
LBB57_199:
Ltmp2267:
	mov	x24, x0
	cmp	w1, w26
	b.ne	LBB57_204
; %bb.200:
	mov	x0, x24
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB57_181
LBB57_201:
Ltmp2274:
	b	LBB57_203
LBB57_202:
Ltmp2277:
LBB57_203:
	mov	x24, x0
LBB57_204:
	bl	_objc_end_catch
	b	LBB57_206
LBB57_205:
Ltmp2299:
	mov	x24, x0
LBB57_206:
	mov	x0, x24
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh2251, Lloh2252, Lloh2254
	.loh AdrpLdrGotLdr	Lloh2249, Lloh2250, Lloh2253
	.loh AdrpLdr	Lloh2247, Lloh2248
	.loh AdrpLdr	Lloh2245, Lloh2246
	.loh AdrpLdrGotLdr	Lloh2242, Lloh2243, Lloh2244
	.loh AdrpLdr	Lloh2257, Lloh2258
	.loh AdrpAdd	Lloh2255, Lloh2256
	.loh AdrpAdd	Lloh2259, Lloh2260
	.loh AdrpAdd	Lloh2263, Lloh2264
	.loh AdrpAdd	Lloh2261, Lloh2262
	.loh AdrpLdr	Lloh2265, Lloh2266
	.loh AdrpLdr	Lloh2269, Lloh2270
	.loh AdrpAdrp	Lloh2267, Lloh2269
	.loh AdrpLdr	Lloh2267, Lloh2268
	.loh AdrpLdr	Lloh2271, Lloh2272
	.loh AdrpLdr	Lloh2275, Lloh2276
	.loh AdrpAdrp	Lloh2273, Lloh2275
	.loh AdrpLdr	Lloh2273, Lloh2274
	.loh AdrpLdr	Lloh2277, Lloh2278
	.loh AdrpLdr	Lloh2281, Lloh2282
	.loh AdrpAdrp	Lloh2279, Lloh2281
	.loh AdrpLdr	Lloh2279, Lloh2280
	.loh AdrpLdr	Lloh2283, Lloh2284
	.loh AdrpLdr	Lloh2326, Lloh2327
	.loh AdrpAdrp	Lloh2324, Lloh2326
	.loh AdrpLdr	Lloh2324, Lloh2325
	.loh AdrpAdrp	Lloh2322, Lloh2324
	.loh AdrpLdr	Lloh2322, Lloh2323
	.loh AdrpAdrp	Lloh2320, Lloh2322
	.loh AdrpLdr	Lloh2320, Lloh2321
	.loh AdrpLdr	Lloh2318, Lloh2319
	.loh AdrpLdr	Lloh2317, Lloh2329
	.loh AdrpLdr	Lloh2313, Lloh2328
	.loh AdrpLdr	Lloh2312, Lloh2316
	.loh AdrpAdrp	Lloh2311, Lloh2317
	.loh AdrpLdr	Lloh2311, Lloh2315
	.loh AdrpLdr	Lloh2310, Lloh2314
	.loh AdrpAdrp	Lloh2307, Lloh2311
	.loh AdrpLdr	Lloh2307, Lloh2309
	.loh AdrpLdr	Lloh2306, Lloh2308
	.loh AdrpLdr	Lloh2304, Lloh2305
	.loh AdrpLdr	Lloh2302, Lloh2303
	.loh AdrpAdrp	Lloh2300, Lloh2302
	.loh AdrpLdr	Lloh2300, Lloh2301
	.loh AdrpLdrGotLdr	Lloh2296, Lloh2297, Lloh2299
	.loh AdrpAdrp	Lloh2295, Lloh2300
	.loh AdrpLdr	Lloh2295, Lloh2298
	.loh AdrpLdr	Lloh2293, Lloh2294
	.loh AdrpLdr	Lloh2291, Lloh2292
	.loh AdrpLdr	Lloh2289, Lloh2290
	.loh AdrpLdr	Lloh2287, Lloh2288
	.loh AdrpAdrp	Lloh2285, Lloh2287
	.loh AdrpLdr	Lloh2285, Lloh2286
	.loh AdrpLdr	Lloh2330, Lloh2331
	.loh AdrpLdr	Lloh2332, Lloh2333
	.loh AdrpLdr	Lloh2334, Lloh2335
	.loh AdrpAdd	Lloh2340, Lloh2341
	.loh AdrpAdd	Lloh2338, Lloh2339
	.loh AdrpLdr	Lloh2336, Lloh2337
	.loh AdrpLdr	Lloh2342, Lloh2343
	.loh AdrpLdr	Lloh2344, Lloh2345
	.loh AdrpAdd	Lloh2350, Lloh2351
	.loh AdrpAdd	Lloh2348, Lloh2349
	.loh AdrpLdr	Lloh2346, Lloh2347
	.loh AdrpLdr	Lloh2352, Lloh2353
	.loh AdrpLdr	Lloh2354, Lloh2355
	.loh AdrpLdr	Lloh2356, Lloh2357
	.loh AdrpLdr	Lloh2358, Lloh2359
	.loh AdrpLdr	Lloh2360, Lloh2361
	.loh AdrpLdr	Lloh2362, Lloh2363
	.loh AdrpLdr	Lloh2364, Lloh2365
	.loh AdrpLdr	Lloh2366, Lloh2367
	.loh AdrpLdr	Lloh2368, Lloh2369
	.loh AdrpLdr	Lloh2376, Lloh2377
	.loh AdrpAdrp	Lloh2374, Lloh2376
	.loh AdrpLdr	Lloh2374, Lloh2375
	.loh AdrpAdrp	Lloh2372, Lloh2374
	.loh AdrpLdr	Lloh2372, Lloh2373
	.loh AdrpAdrp	Lloh2370, Lloh2372
	.loh AdrpLdr	Lloh2370, Lloh2371
	.loh AdrpLdr	Lloh2378, Lloh2379
	.loh AdrpLdr	Lloh2380, Lloh2381
	.loh AdrpLdr	Lloh2382, Lloh2383
	.loh AdrpLdr	Lloh2384, Lloh2385
	.loh AdrpLdr	Lloh2413, Lloh2414
	.loh AdrpLdr	Lloh2412, Lloh2417
	.loh AdrpLdr	Lloh2410, Lloh2411
	.loh AdrpLdr	Lloh2409, Lloh2416
	.loh AdrpLdr	Lloh2407, Lloh2408
	.loh AdrpLdr	Lloh2406, Lloh2415
	.loh AdrpLdr	Lloh2404, Lloh2405
	.loh AdrpAdrp	Lloh2402, Lloh2404
	.loh AdrpLdr	Lloh2402, Lloh2403
	.loh AdrpLdr	Lloh2400, Lloh2401
	.loh AdrpLdr	Lloh2398, Lloh2399
	.loh AdrpAdrp	Lloh2396, Lloh2398
	.loh AdrpLdr	Lloh2396, Lloh2397
	.loh AdrpAdrp	Lloh2394, Lloh2396
	.loh AdrpLdr	Lloh2394, Lloh2395
	.loh AdrpLdr	Lloh2392, Lloh2393
	.loh AdrpAdrp	Lloh2390, Lloh2392
	.loh AdrpLdr	Lloh2390, Lloh2391
	.loh AdrpAdrp	Lloh2388, Lloh2390
	.loh AdrpLdr	Lloh2388, Lloh2389
	.loh AdrpAdrp	Lloh2386, Lloh2388
	.loh AdrpLdr	Lloh2386, Lloh2387
	.loh AdrpLdr	Lloh2418, Lloh2419
	.loh AdrpLdr	Lloh2420, Lloh2421
	.loh AdrpLdr	Lloh2422, Lloh2423
	.loh AdrpLdr	Lloh2426, Lloh2427
	.loh AdrpLdr	Lloh2424, Lloh2425
	.loh AdrpLdr	Lloh2428, Lloh2429
	.loh AdrpLdr	Lloh2430, Lloh2431
	.loh AdrpLdr	Lloh2434, Lloh2435
	.loh AdrpLdr	Lloh2432, Lloh2433
	.loh AdrpLdr	Lloh2436, Lloh2437
	.loh AdrpAdd	Lloh2440, Lloh2441
	.loh AdrpAdd	Lloh2438, Lloh2439
	.loh AdrpLdr	Lloh2442, Lloh2443
	.loh AdrpLdr	Lloh2450, Lloh2451
	.loh AdrpAdrp	Lloh2448, Lloh2450
	.loh AdrpLdr	Lloh2448, Lloh2449
	.loh AdrpAdrp	Lloh2446, Lloh2448
	.loh AdrpLdr	Lloh2446, Lloh2447
	.loh AdrpAdrp	Lloh2444, Lloh2446
	.loh AdrpLdr	Lloh2444, Lloh2445
	.loh AdrpLdr	Lloh2452, Lloh2453
	.loh AdrpLdr	Lloh2454, Lloh2455
	.loh AdrpLdr	Lloh2456, Lloh2457
	.loh AdrpLdr	Lloh2458, Lloh2459
	.loh AdrpLdrGotLdr	Lloh2460, Lloh2461, Lloh2462
	.loh AdrpLdr	Lloh2465, Lloh2466
	.loh AdrpAdrp	Lloh2463, Lloh2465
	.loh AdrpLdr	Lloh2463, Lloh2464
	.loh AdrpAdd	Lloh2471, Lloh2472
	.loh AdrpLdr	Lloh2469, Lloh2470
	.loh AdrpAdrp	Lloh2467, Lloh2469
	.loh AdrpLdr	Lloh2467, Lloh2468
	.loh AdrpAdd	Lloh2473, Lloh2474
	.loh AdrpLdr	Lloh2481, Lloh2482
	.loh AdrpAdrp	Lloh2479, Lloh2481
	.loh AdrpLdr	Lloh2479, Lloh2480
	.loh AdrpAdrp	Lloh2477, Lloh2479
	.loh AdrpLdr	Lloh2477, Lloh2478
	.loh AdrpAdrp	Lloh2475, Lloh2477
	.loh AdrpLdr	Lloh2475, Lloh2476
	.loh AdrpLdr	Lloh2483, Lloh2484
	.loh AdrpLdr	Lloh2485, Lloh2486
Lfunc_end41:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table57:
Lexception41:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase41-Lttbaseref41
Lttbaseref41:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end41-Lcst_begin41
Lcst_begin41:
	.uleb128 Lfunc_begin41-Lfunc_begin41    ; >> Call Site 1 <<
	.uleb128 Ltmp2055-Lfunc_begin41         ;   Call between Lfunc_begin41 and Ltmp2055
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2055-Lfunc_begin41         ; >> Call Site 2 <<
	.uleb128 Ltmp2068-Ltmp2055              ;   Call between Ltmp2055 and Ltmp2068
	.uleb128 Ltmp2299-Lfunc_begin41         ;     jumps to Ltmp2299
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2084-Lfunc_begin41         ; >> Call Site 3 <<
	.uleb128 Ltmp2085-Ltmp2084              ;   Call between Ltmp2084 and Ltmp2085
	.uleb128 Ltmp2086-Lfunc_begin41         ;     jumps to Ltmp2086
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2187-Lfunc_begin41         ; >> Call Site 4 <<
	.uleb128 Ltmp2188-Ltmp2187              ;   Call between Ltmp2187 and Ltmp2188
	.uleb128 Ltmp2189-Lfunc_begin41         ;     jumps to Ltmp2189
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2190-Lfunc_begin41         ; >> Call Site 5 <<
	.uleb128 Ltmp2193-Ltmp2190              ;   Call between Ltmp2190 and Ltmp2193
	.uleb128 Ltmp2194-Lfunc_begin41         ;     jumps to Ltmp2194
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2195-Lfunc_begin41         ; >> Call Site 6 <<
	.uleb128 Ltmp2198-Ltmp2195              ;   Call between Ltmp2195 and Ltmp2198
	.uleb128 Ltmp2199-Lfunc_begin41         ;     jumps to Ltmp2199
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2200-Lfunc_begin41         ; >> Call Site 7 <<
	.uleb128 Ltmp2205-Ltmp2200              ;   Call between Ltmp2200 and Ltmp2205
	.uleb128 Ltmp2216-Lfunc_begin41         ;     jumps to Ltmp2216
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2206-Lfunc_begin41         ; >> Call Site 8 <<
	.uleb128 Ltmp2207-Ltmp2206              ;   Call between Ltmp2206 and Ltmp2207
	.uleb128 Ltmp2299-Lfunc_begin41         ;     jumps to Ltmp2299
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2208-Lfunc_begin41         ; >> Call Site 9 <<
	.uleb128 Ltmp2215-Ltmp2208              ;   Call between Ltmp2208 and Ltmp2215
	.uleb128 Ltmp2216-Lfunc_begin41         ;     jumps to Ltmp2216
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2217-Lfunc_begin41         ; >> Call Site 10 <<
	.uleb128 Ltmp2226-Ltmp2217              ;   Call between Ltmp2217 and Ltmp2226
	.uleb128 Ltmp2239-Lfunc_begin41         ;     jumps to Ltmp2239
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2227-Lfunc_begin41         ; >> Call Site 11 <<
	.uleb128 Ltmp2228-Ltmp2227              ;   Call between Ltmp2227 and Ltmp2228
	.uleb128 Ltmp2299-Lfunc_begin41         ;     jumps to Ltmp2299
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2229-Lfunc_begin41         ; >> Call Site 12 <<
	.uleb128 Ltmp2238-Ltmp2229              ;   Call between Ltmp2229 and Ltmp2238
	.uleb128 Ltmp2239-Lfunc_begin41         ;     jumps to Ltmp2239
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2240-Lfunc_begin41         ; >> Call Site 13 <<
	.uleb128 Ltmp2243-Ltmp2240              ;   Call between Ltmp2240 and Ltmp2243
	.uleb128 Ltmp2264-Lfunc_begin41         ;     jumps to Ltmp2264
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2244-Lfunc_begin41         ; >> Call Site 14 <<
	.uleb128 Ltmp2245-Ltmp2244              ;   Call between Ltmp2244 and Ltmp2245
	.uleb128 Ltmp2299-Lfunc_begin41         ;     jumps to Ltmp2299
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2246-Lfunc_begin41         ; >> Call Site 15 <<
	.uleb128 Ltmp2249-Ltmp2246              ;   Call between Ltmp2246 and Ltmp2249
	.uleb128 Ltmp2264-Lfunc_begin41         ;     jumps to Ltmp2264
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2250-Lfunc_begin41         ; >> Call Site 16 <<
	.uleb128 Ltmp2251-Ltmp2250              ;   Call between Ltmp2250 and Ltmp2251
	.uleb128 Ltmp2299-Lfunc_begin41         ;     jumps to Ltmp2299
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2252-Lfunc_begin41         ; >> Call Site 17 <<
	.uleb128 Ltmp2255-Ltmp2252              ;   Call between Ltmp2252 and Ltmp2255
	.uleb128 Ltmp2264-Lfunc_begin41         ;     jumps to Ltmp2264
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2256-Lfunc_begin41         ; >> Call Site 18 <<
	.uleb128 Ltmp2257-Ltmp2256              ;   Call between Ltmp2256 and Ltmp2257
	.uleb128 Ltmp2299-Lfunc_begin41         ;     jumps to Ltmp2299
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2258-Lfunc_begin41         ; >> Call Site 19 <<
	.uleb128 Ltmp2263-Ltmp2258              ;   Call between Ltmp2258 and Ltmp2263
	.uleb128 Ltmp2264-Lfunc_begin41         ;     jumps to Ltmp2264
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2291-Lfunc_begin41         ; >> Call Site 20 <<
	.uleb128 Ltmp2298-Ltmp2291              ;   Call between Ltmp2291 and Ltmp2298
	.uleb128 Ltmp2299-Lfunc_begin41         ;     jumps to Ltmp2299
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2298-Lfunc_begin41         ; >> Call Site 21 <<
	.uleb128 Ltmp2069-Ltmp2298              ;   Call between Ltmp2298 and Ltmp2069
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2069-Lfunc_begin41         ; >> Call Site 22 <<
	.uleb128 Ltmp2070-Ltmp2069              ;   Call between Ltmp2069 and Ltmp2070
	.uleb128 Ltmp2299-Lfunc_begin41         ;     jumps to Ltmp2299
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2071-Lfunc_begin41         ; >> Call Site 23 <<
	.uleb128 Ltmp2078-Ltmp2071              ;   Call between Ltmp2071 and Ltmp2078
	.uleb128 Ltmp2079-Lfunc_begin41         ;     jumps to Ltmp2079
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2080-Lfunc_begin41         ; >> Call Site 24 <<
	.uleb128 Ltmp2083-Ltmp2080              ;   Call between Ltmp2080 and Ltmp2083
	.uleb128 Ltmp2299-Lfunc_begin41         ;     jumps to Ltmp2299
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2083-Lfunc_begin41         ; >> Call Site 25 <<
	.uleb128 Ltmp2087-Ltmp2083              ;   Call between Ltmp2083 and Ltmp2087
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2087-Lfunc_begin41         ; >> Call Site 26 <<
	.uleb128 Ltmp2090-Ltmp2087              ;   Call between Ltmp2087 and Ltmp2090
	.uleb128 Ltmp2172-Lfunc_begin41         ;     jumps to Ltmp2172
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2091-Lfunc_begin41         ; >> Call Site 27 <<
	.uleb128 Ltmp2092-Ltmp2091              ;   Call between Ltmp2091 and Ltmp2092
	.uleb128 Ltmp2093-Lfunc_begin41         ;     jumps to Ltmp2093
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2094-Lfunc_begin41         ; >> Call Site 28 <<
	.uleb128 Ltmp2095-Ltmp2094              ;   Call between Ltmp2094 and Ltmp2095
	.uleb128 Ltmp2096-Lfunc_begin41         ;     jumps to Ltmp2096
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2097-Lfunc_begin41         ; >> Call Site 29 <<
	.uleb128 Ltmp2098-Ltmp2097              ;   Call between Ltmp2097 and Ltmp2098
	.uleb128 Ltmp2099-Lfunc_begin41         ;     jumps to Ltmp2099
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2100-Lfunc_begin41         ; >> Call Site 30 <<
	.uleb128 Ltmp2117-Ltmp2100              ;   Call between Ltmp2100 and Ltmp2117
	.uleb128 Ltmp2160-Lfunc_begin41         ;     jumps to Ltmp2160
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2118-Lfunc_begin41         ; >> Call Site 31 <<
	.uleb128 Ltmp2119-Ltmp2118              ;   Call between Ltmp2118 and Ltmp2119
	.uleb128 Ltmp2126-Lfunc_begin41         ;     jumps to Ltmp2126
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2120-Lfunc_begin41         ; >> Call Site 32 <<
	.uleb128 Ltmp2121-Ltmp2120              ;   Call between Ltmp2120 and Ltmp2121
	.uleb128 Ltmp2299-Lfunc_begin41         ;     jumps to Ltmp2299
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2122-Lfunc_begin41         ; >> Call Site 33 <<
	.uleb128 Ltmp2125-Ltmp2122              ;   Call between Ltmp2122 and Ltmp2125
	.uleb128 Ltmp2126-Lfunc_begin41         ;     jumps to Ltmp2126
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2125-Lfunc_begin41         ; >> Call Site 34 <<
	.uleb128 Ltmp2129-Ltmp2125              ;   Call between Ltmp2125 and Ltmp2129
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2129-Lfunc_begin41         ; >> Call Site 35 <<
	.uleb128 Ltmp2130-Ltmp2129              ;   Call between Ltmp2129 and Ltmp2130
	.uleb128 Ltmp2299-Lfunc_begin41         ;     jumps to Ltmp2299
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2131-Lfunc_begin41         ; >> Call Site 36 <<
	.uleb128 Ltmp2148-Ltmp2131              ;   Call between Ltmp2131 and Ltmp2148
	.uleb128 Ltmp2149-Lfunc_begin41         ;     jumps to Ltmp2149
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2150-Lfunc_begin41         ; >> Call Site 37 <<
	.uleb128 Ltmp2166-Ltmp2150              ;   Call between Ltmp2150 and Ltmp2166
	.uleb128 Ltmp2299-Lfunc_begin41         ;     jumps to Ltmp2299
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2127-Lfunc_begin41         ; >> Call Site 38 <<
	.uleb128 Ltmp2128-Ltmp2127              ;   Call between Ltmp2127 and Ltmp2128
	.uleb128 Ltmp2149-Lfunc_begin41         ;     jumps to Ltmp2149
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2167-Lfunc_begin41         ; >> Call Site 39 <<
	.uleb128 Ltmp2168-Ltmp2167              ;   Call between Ltmp2167 and Ltmp2168
	.uleb128 Ltmp2169-Lfunc_begin41         ;     jumps to Ltmp2169
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2176-Lfunc_begin41         ; >> Call Site 40 <<
	.uleb128 Ltmp2183-Ltmp2176              ;   Call between Ltmp2176 and Ltmp2183
	.uleb128 Ltmp2184-Lfunc_begin41         ;     jumps to Ltmp2184
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2185-Lfunc_begin41         ; >> Call Site 41 <<
	.uleb128 Ltmp2186-Ltmp2185              ;   Call between Ltmp2185 and Ltmp2186
	.uleb128 Ltmp2299-Lfunc_begin41         ;     jumps to Ltmp2299
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2170-Lfunc_begin41         ; >> Call Site 42 <<
	.uleb128 Ltmp2171-Ltmp2170              ;   Call between Ltmp2170 and Ltmp2171
	.uleb128 Ltmp2172-Lfunc_begin41         ;     jumps to Ltmp2172
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2173-Lfunc_begin41         ; >> Call Site 43 <<
	.uleb128 Ltmp2174-Ltmp2173              ;   Call between Ltmp2173 and Ltmp2174
	.uleb128 Ltmp2175-Lfunc_begin41         ;     jumps to Ltmp2175
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2174-Lfunc_begin41         ; >> Call Site 44 <<
	.uleb128 Ltmp2265-Ltmp2174              ;   Call between Ltmp2174 and Ltmp2265
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2265-Lfunc_begin41         ; >> Call Site 45 <<
	.uleb128 Ltmp2266-Ltmp2265              ;   Call between Ltmp2265 and Ltmp2266
	.uleb128 Ltmp2267-Lfunc_begin41         ;     jumps to Ltmp2267
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2268-Lfunc_begin41         ; >> Call Site 46 <<
	.uleb128 Ltmp2269-Ltmp2268              ;   Call between Ltmp2268 and Ltmp2269
	.uleb128 Ltmp2274-Lfunc_begin41         ;     jumps to Ltmp2274
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2270-Lfunc_begin41         ; >> Call Site 47 <<
	.uleb128 Ltmp2271-Ltmp2270              ;   Call between Ltmp2270 and Ltmp2271
	.uleb128 Ltmp2299-Lfunc_begin41         ;     jumps to Ltmp2299
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2272-Lfunc_begin41         ; >> Call Site 48 <<
	.uleb128 Ltmp2273-Ltmp2272              ;   Call between Ltmp2272 and Ltmp2273
	.uleb128 Ltmp2274-Lfunc_begin41         ;     jumps to Ltmp2274
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2275-Lfunc_begin41         ; >> Call Site 49 <<
	.uleb128 Ltmp2276-Ltmp2275              ;   Call between Ltmp2275 and Ltmp2276
	.uleb128 Ltmp2277-Lfunc_begin41         ;     jumps to Ltmp2277
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2280-Lfunc_begin41         ; >> Call Site 50 <<
	.uleb128 Ltmp2287-Ltmp2280              ;   Call between Ltmp2280 and Ltmp2287
	.uleb128 Ltmp2288-Lfunc_begin41         ;     jumps to Ltmp2288
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2289-Lfunc_begin41         ; >> Call Site 51 <<
	.uleb128 Ltmp2290-Ltmp2289              ;   Call between Ltmp2289 and Ltmp2290
	.uleb128 Ltmp2299-Lfunc_begin41         ;     jumps to Ltmp2299
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2290-Lfunc_begin41         ; >> Call Site 52 <<
	.uleb128 Ltmp2278-Ltmp2290              ;   Call between Ltmp2290 and Ltmp2278
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2278-Lfunc_begin41         ; >> Call Site 53 <<
	.uleb128 Ltmp2279-Ltmp2278              ;   Call between Ltmp2278 and Ltmp2279
	.uleb128 Ltmp2299-Lfunc_begin41         ;     jumps to Ltmp2299
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2279-Lfunc_begin41         ; >> Call Site 54 <<
	.uleb128 Lfunc_end41-Ltmp2279           ;   Call between Ltmp2279 and Lfunc_end41
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end41:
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
Ltmp2619:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2619
Lttbase41:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __tg_start_timer_block_invoke
___tg_start_timer_block_invoke:         ; @__tg_start_timer_block_invoke
Lfunc_begin42:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception42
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
	b.ne	LBB58_23
; %bb.1:
Lloh2487:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh2488:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh2489:
	ldr	w8, [x8]
Lloh2490:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh2491:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh2492:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB58_6
; %bb.2:
Ltmp2326:
Lloh2493:
	adrp	x0, _gLock@PAGE
Lloh2494:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp2327:
; %bb.3:
Lloh2495:
	adrp	x8, _gState@PAGE+2376
Lloh2496:
	add	x8, x8, _gState@PAGEOFF+2376
	str	wzr, [x8]
	strb	wzr, [x8, #4]
Ltmp2328:
Lloh2497:
	adrp	x0, _gLock@PAGE
Lloh2498:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp2329:
; %bb.4:
Ltmp2330:
	bl	_tg_forget_window
Ltmp2331:
; %bb.5:
	adrp	x8, _gAppliedSBpid@PAGE
	str	xzr, [x8, _gAppliedSBpid@PAGEOFF]
	b	LBB58_23
LBB58_6:
Lloh2499:
	adrp	x8, _gAppliedSBpid@PAGE
Lloh2500:
	ldr	x8, [x8, _gAppliedSBpid@PAGEOFF]
Lloh2501:
	adrp	x9, _g_inj_sbpid@GOTPAGE
Lloh2502:
	ldr	x9, [x9, _g_inj_sbpid@GOTPAGEOFF]
Lloh2503:
	ldr	x9, [x9]
	cmp	x8, x9
	b.ne	LBB58_21
; %bb.7:
Ltmp2304:
	bl	_tg_check_failures
Ltmp2305:
; %bb.8:
Ltmp2306:
Lloh2504:
	adrp	x0, _gLock@PAGE
Lloh2505:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp2307:
; %bb.9:
Lloh2506:
	adrp	x8, _gState@PAGE+2376
Lloh2507:
	add	x8, x8, _gState@PAGEOFF+2376
	ldrb	w19, [x8, #4]
	ldr	d8, [x8, #24]
	ldrb	w20, [x8, #219]
	ldr	w21, [x8]
Ltmp2308:
Lloh2508:
	adrp	x0, _gLock@PAGE
Lloh2509:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp2309:
; %bb.10:
	cmp	w21, #0
	cset	w8, ne
	cbnz	w20, LBB58_23
; %bb.11:
	orr	w8, w8, w19
	tbz	w8, #0, LBB58_23
; %bb.12:
Ltmp2310:
	bl	_tg_refresh_geometry
Ltmp2311:
; %bb.13:
	cmp	w0, #1
	b.lt	LBB58_15
; %bb.14:
Ltmp2312:
	bl	_tg_schedule_rings
Ltmp2313:
LBB58_15:
	cbz	w19, LBB58_23
; %bb.16:
Ltmp2315:
	bl	_CACurrentMediaTime
Ltmp2316:
; %bb.17:
	fmov	d1, #0.25000000
	fadd	d1, d8, d1
	fcmp	d0, d1
	b.lt	LBB58_23
; %bb.18:
	adrp	x8, _gPrimitiveRecording@PAGE
	ldrb	w8, [x8, _gPrimitiveRecording@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB58_24
; %bb.19:
Ltmp2321:
Lloh2510:
	adrp	x0, l__unnamed_cfstring_.780@PAGE
Lloh2511:
	add	x0, x0, l__unnamed_cfstring_.780@PAGEOFF
	bl	_rl_log
Ltmp2322:
; %bb.20:
Ltmp2323:
	bl	_touchguard_primitive_stop_recording
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp2324:
	b	LBB58_23
LBB58_21:
Ltmp2300:
	bl	_tg_drop_stale_window_if_needed
Ltmp2301:
; %bb.22:
Ltmp2302:
	mov	w0, #1                          ; =0x1
	bl	_tg_apply_state
Ltmp2303:
LBB58_23:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #80
	retab
LBB58_24:
Ltmp2317:
Lloh2512:
	adrp	x0, l__unnamed_cfstring_.783@PAGE
Lloh2513:
	add	x0, x0, l__unnamed_cfstring_.783@PAGEOFF
	bl	_rl_log
Ltmp2318:
; %bb.25:
Ltmp2319:
	mov	w0, #1                          ; =0x1
	bl	_touchguard_stop_recording
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp2320:
	b	LBB58_23
LBB58_26:
Ltmp2325:
	b	LBB58_29
LBB58_27:
Ltmp2314:
	b	LBB58_29
LBB58_28:
Ltmp2332:
LBB58_29:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB58_34
; %bb.30:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2514:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2515:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2516:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh2517:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp2333:
	str	x19, [sp]
Lloh2518:
	adrp	x2, l__unnamed_cfstring_.786@PAGE
Lloh2519:
	add	x2, x2, l__unnamed_cfstring_.786@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2334:
; %bb.31:
Ltmp2335:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp2336:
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
	tbz	x16, #62, Ltmp2620
	brk	#0xc471
Ltmp2620:
	b	_objc_end_catch
LBB58_33:
Ltmp2337:
	mov	x19, x0
	bl	_objc_end_catch
LBB58_34:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh2490, Lloh2491, Lloh2492
	.loh AdrpLdrGotLdr	Lloh2487, Lloh2488, Lloh2489
	.loh AdrpAdd	Lloh2493, Lloh2494
	.loh AdrpAdd	Lloh2497, Lloh2498
	.loh AdrpAdd	Lloh2495, Lloh2496
	.loh AdrpLdrGotLdr	Lloh2501, Lloh2502, Lloh2503
	.loh AdrpLdr	Lloh2499, Lloh2500
	.loh AdrpAdd	Lloh2504, Lloh2505
	.loh AdrpAdd	Lloh2508, Lloh2509
	.loh AdrpAdd	Lloh2506, Lloh2507
	.loh AdrpAdd	Lloh2510, Lloh2511
	.loh AdrpAdd	Lloh2512, Lloh2513
	.loh AdrpAdd	Lloh2518, Lloh2519
	.loh AdrpLdr	Lloh2516, Lloh2517
	.loh AdrpAdrp	Lloh2514, Lloh2516
	.loh AdrpLdr	Lloh2514, Lloh2515
Lfunc_end42:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table58:
Lexception42:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase42-Lttbaseref42
Lttbaseref42:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end42-Lcst_begin42
Lcst_begin42:
	.uleb128 Ltmp2326-Lfunc_begin42         ; >> Call Site 1 <<
	.uleb128 Ltmp2305-Ltmp2326              ;   Call between Ltmp2326 and Ltmp2305
	.uleb128 Ltmp2332-Lfunc_begin42         ;     jumps to Ltmp2332
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp2306-Lfunc_begin42         ; >> Call Site 2 <<
	.uleb128 Ltmp2313-Ltmp2306              ;   Call between Ltmp2306 and Ltmp2313
	.uleb128 Ltmp2314-Lfunc_begin42         ;     jumps to Ltmp2314
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2315-Lfunc_begin42         ; >> Call Site 3 <<
	.uleb128 Ltmp2324-Ltmp2315              ;   Call between Ltmp2315 and Ltmp2324
	.uleb128 Ltmp2325-Lfunc_begin42         ;     jumps to Ltmp2325
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2300-Lfunc_begin42         ; >> Call Site 4 <<
	.uleb128 Ltmp2303-Ltmp2300              ;   Call between Ltmp2300 and Ltmp2303
	.uleb128 Ltmp2332-Lfunc_begin42         ;     jumps to Ltmp2332
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp2317-Lfunc_begin42         ; >> Call Site 5 <<
	.uleb128 Ltmp2320-Ltmp2317              ;   Call between Ltmp2317 and Ltmp2320
	.uleb128 Ltmp2325-Lfunc_begin42         ;     jumps to Ltmp2325
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2320-Lfunc_begin42         ; >> Call Site 6 <<
	.uleb128 Ltmp2333-Ltmp2320              ;   Call between Ltmp2320 and Ltmp2333
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2333-Lfunc_begin42         ; >> Call Site 7 <<
	.uleb128 Ltmp2336-Ltmp2333              ;   Call between Ltmp2333 and Ltmp2336
	.uleb128 Ltmp2337-Lfunc_begin42         ;     jumps to Ltmp2337
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2336-Lfunc_begin42         ; >> Call Site 8 <<
	.uleb128 Lfunc_end42-Ltmp2336           ;   Call between Ltmp2336 and Lfunc_end42
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end42:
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
Ltmp2621:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2621
Lttbase42:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __tg_schedule_rings_block_invoke
___tg_schedule_rings_block_invoke:      ; @__tg_schedule_rings_block_invoke
Lfunc_begin43:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception43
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
Lloh2520:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2521:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2522:
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
Lloh2523:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh2524:
	adrp	x8, _gRoot@PAGE
Lloh2525:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cbz	x8, LBB59_69
; %bb.1:
Ltmp2338:
	bl	_tg_update_blockers_now
Ltmp2339:
LBB59_2:
Ltmp2346:
Lloh2526:
	adrp	x0, _gLock@PAGE
Lloh2527:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp2347:
; %bb.3:
Lloh2528:
	adrp	x8, _gState@PAGE+1576
Lloh2529:
	ldr	w20, [x8, _gState@PAGEOFF+1576]
	cmp	w20, #64
	mov	w8, #64                         ; =0x40
	csel	w19, w20, w8, lt
	cmp	w20, #0
	b.le	LBB59_5
; %bb.4:
	add	w8, w19, w19, lsl #1
	lsl	w2, w8, #3
Lloh2530:
	adrp	x1, _gState@PAGE+40
Lloh2531:
	add	x1, x1, _gState@PAGEOFF+40
	add	x0, sp, #304
	mov	w3, #1536                       ; =0x600
	bl	___memcpy_chk
LBB59_5:
Lloh2532:
	adrp	x8, _gState@PAGE+1
Lloh2533:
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
Ltmp2348:
Lloh2534:
	adrp	x0, _gLock@PAGE
Lloh2535:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp2349:
; %bb.6:
	adrp	x28, _gRingLayers@PAGE
	ldr	x8, [x28, _gRingLayers@PAGEOFF]
	cbnz	x8, LBB59_9
; %bb.7:
Lloh2536:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh2537:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Lloh2538:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.337@PAGE
Lloh2539:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.337@PAGEOFF]
Ltmp2350:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2351:
; %bb.8:
	ldr	x8, [x28, _gRingLayers@PAGEOFF]
	str	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp2353:
	mov	x0, x8
	bl	_objc_release
Ltmp2354:
LBB59_9:
Lloh2540:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.745@PAGE
Lloh2541:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.745@PAGEOFF]
Lloh2542:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.747@PAGE
Lloh2543:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.747@PAGEOFF]
	cbz	w20, LBB59_45
; %bb.10:
	adrp	x8, _gWindowShown@PAGE
	ldrb	w8, [x8, _gWindowShown@PAGEOFF]
	cbz	w8, LBB59_45
; %bb.11:
	tbz	w22, #0, LBB59_45
; %bb.12:
	adrp	x8, _gRingBroken@PAGE
	ldrb	w8, [x8, _gRingBroken@PAGEOFF]
	tbnz	w8, #0, LBB59_45
; %bb.13:
	cbz	w21, LBB59_45
; %bb.14:
Ltmp2355:
	bl	_objc_msgSend
Ltmp2356:
; %bb.15:
Lloh2544:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.745@PAGE
Lloh2545:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.745@PAGEOFF]
Lloh2546:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.749@PAGE
Lloh2547:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.749@PAGEOFF]
Ltmp2357:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2358:
; %bb.16:
Lloh2548:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh2549:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.719@PAGE
	cmp	w20, #1
	b.lt	LBB59_59
; %bb.17:
	mov	x22, #0                         ; =0x0
Lloh2550:
	adrp	x8, _gBounds@PAGE+16
Lloh2551:
	add	x8, x8, _gBounds@PAGEOFF+16
	fmov	d0, #1.00000000
	ldp	d2, d1, [x8]
	fcmp	d10, d0
	fcsel	d10, d10, d1, gt
Lloh2552:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.738@PAGE
Lloh2553:
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.738@PAGEOFF]
Lloh2554:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.751@PAGE
Lloh2555:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.751@PAGEOFF]
Lloh2556:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.744@PAGE
Lloh2557:
	ldr	x11, [x8, _OBJC_SELECTOR_REFERENCES_.744@PAGEOFF]
	fcmp	d11, d0
	fcsel	d11, d11, d2, gt
Lloh2558:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.351@PAGE
Lloh2559:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	stp	x8, x11, [sp, #16]              ; 16-byte Folded Spill
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.719@PAGEOFF]
	str	x8, [sp, #32]                   ; 8-byte Folded Spill
Lloh2560:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.754@PAGE
Lloh2561:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.754@PAGEOFF]
	stp	x8, x10, [sp, #88]              ; 16-byte Folded Spill
Lloh2562:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.756@PAGE
Lloh2563:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.756@PAGEOFF]
Lloh2564:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.758@PAGE
Lloh2565:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.758@PAGEOFF]
	stp	x8, x9, [sp, #72]               ; 16-byte Folded Spill
Lloh2566:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.740@PAGE
Lloh2567:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.740@PAGEOFF]
Lloh2568:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.742@PAGE
Lloh2569:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.742@PAGEOFF]
Lloh2570:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.760@PAGE
Lloh2571:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.760@PAGEOFF]
	stp	x8, x9, [sp, #56]               ; 16-byte Folded Spill
Lloh2572:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.762@PAGE
Lloh2573:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.762@PAGEOFF]
	str	x8, [sp, #48]                   ; 8-byte Folded Spill
Lloh2574:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.660@PAGE
	add	x9, sp, #304
	add	x23, x9, #16
Lloh2575:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.660@PAGEOFF]
LBB59_18:                               ; =>This Inner Loop Header: Depth=1
	ldp	d2, d3, [x23, #-16]
	str	d2, [sp, #176]
	str	d3, [sp, #112]
	ldr	w8, [sp, #108]                  ; 4-byte Folded Reload
	cmp	w8, #1
	b.ne	LBB59_20
; %bb.19:                               ;   in Loop: Header=BB59_18 Depth=1
Ltmp2360:
	add	x1, sp, #176
	add	x2, sp, #112
	ldr	w0, [sp, #44]                   ; 4-byte Folded Reload
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_natural_to_logical
Ltmp2361:
LBB59_20:                               ;   in Loop: Header=BB59_18 Depth=1
	ldr	d12, [x23]
	ldr	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp2363:
	mov	x1, x21
	bl	_objc_msgSend
Ltmp2364:
; %bb.21:                               ;   in Loop: Header=BB59_18 Depth=1
	cmp	x22, x0
	b.hs	LBB59_24
; %bb.22:                               ;   in Loop: Header=BB59_18 Depth=1
	ldr	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp2377:
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2378:
; %bb.23:                               ;   in Loop: Header=BB59_18 Depth=1
	mov	x25, x0
	b	LBB59_30
LBB59_24:                               ;   in Loop: Header=BB59_18 Depth=1
Lloh2576:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.736@PAGE
Lloh2577:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.736@PAGEOFF]
Ltmp2365:
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2366:
; %bb.25:                               ;   in Loop: Header=BB59_18 Depth=1
Ltmp2367:
	mov	x25, x0
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x1, x24
	mov.16b	v2, v11
	mov.16b	v3, v10
	bl	_objc_msgSend
Ltmp2368:
; %bb.26:                               ;   in Loop: Header=BB59_18 Depth=1
Lloh2578:
	adrp	x8, _gRoot@PAGE
Lloh2579:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp2369:
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2370:
; %bb.27:                               ;   in Loop: Header=BB59_18 Depth=1
Ltmp2371:
	mov	x27, x0
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	x2, x25
	bl	_objc_msgSend
Ltmp2372:
; %bb.28:                               ;   in Loop: Header=BB59_18 Depth=1
Ltmp2373:
	mov	x0, x27
	bl	_objc_release
Ltmp2374:
; %bb.29:                               ;   in Loop: Header=BB59_18 Depth=1
	ldr	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp2375:
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	x2, x25
	bl	_objc_msgSend
Ltmp2376:
LBB59_30:                               ;   in Loop: Header=BB59_18 Depth=1
Ltmp2379:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x25
	mov	x1, x24
	mov.16b	v2, v11
	mov.16b	v3, v10
	bl	_objc_msgSend
Ltmp2380:
; %bb.31:                               ;   in Loop: Header=BB59_18 Depth=1
Lloh2580:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.752@PAGE
Lloh2581:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.752@PAGEOFF]
	ldr	d0, [sp, #176]
	fsub	d0, d0, d12
	ldr	d1, [sp, #112]
	fsub	d1, d1, d12
	fadd	d2, d12, d12
Ltmp2382:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	mov.16b	v3, v2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2383:
; %bb.32:                               ;   in Loop: Header=BB59_18 Depth=1
Ltmp2384:
	mov	x27, x0
	bl	_objc_retainAutorelease
Ltmp2385:
; %bb.33:                               ;   in Loop: Header=BB59_18 Depth=1
Ltmp2386:
	mov	x0, x27
	ldr	x1, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2387:
; %bb.34:                               ;   in Loop: Header=BB59_18 Depth=1
Ltmp2388:
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2389:
; %bb.35:                               ;   in Loop: Header=BB59_18 Depth=1
Lloh2582:
	adrp	x8, _gClearColor@PAGE
Lloh2583:
	ldr	x0, [x8, _gClearColor@PAGEOFF]
Ltmp2390:
	mov	x1, x26
	bl	_objc_msgSend
Ltmp2391:
; %bb.36:                               ;   in Loop: Header=BB59_18 Depth=1
Ltmp2392:
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2393:
; %bb.37:                               ;   in Loop: Header=BB59_18 Depth=1
Lloh2584:
	adrp	x8, _gRingColor@PAGE
Lloh2585:
	ldr	x0, [x8, _gRingColor@PAGEOFF]
Ltmp2394:
	mov	x1, x26
	bl	_objc_msgSend
Ltmp2395:
; %bb.38:                               ;   in Loop: Header=BB59_18 Depth=1
Ltmp2396:
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2397:
; %bb.39:                               ;   in Loop: Header=BB59_18 Depth=1
Ltmp2398:
	fmov	d0, #2.00000000
	mov	x0, x25
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2399:
; %bb.40:                               ;   in Loop: Header=BB59_18 Depth=1
Ltmp2400:
	mov	x0, x25
	mov	x1, x20
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2401:
; %bb.41:                               ;   in Loop: Header=BB59_18 Depth=1
Ltmp2403:
	mov	x0, x27
	bl	_objc_release
Ltmp2404:
; %bb.42:                               ;   in Loop: Header=BB59_18 Depth=1
Ltmp2405:
	mov	x0, x25
	bl	_objc_release
Ltmp2406:
; %bb.43:                               ;   in Loop: Header=BB59_18 Depth=1
	add	x22, x22, #1
	add	x23, x23, #24
	cmp	x19, x22
	b.ne	LBB59_18
; %bb.44:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.719@PAGE
	b	LBB59_60
LBB59_45:
Ltmp2447:
	bl	_objc_msgSend
Ltmp2448:
; %bb.46:
Lloh2586:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.745@PAGE
Lloh2587:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.745@PAGEOFF]
Lloh2588:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.749@PAGE
Lloh2589:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.749@PAGEOFF]
Ltmp2449:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2450:
; %bb.47:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	ldr	x19, [x28, _gRingLayers@PAGEOFF]
	mov	x0, x19
	bl	_objc_retain
Lloh2590:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.496@PAGE
Lloh2591:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.496@PAGEOFF]
Ltmp2451:
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2452:
; %bb.48:
	mov	x21, x0
	cbz	x0, LBB59_57
; %bb.49:
	ldr	x8, [sp, #128]
	ldr	x23, [x8]
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.660@PAGE
LBB59_50:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB59_51 Depth 2
	mov	x25, #0                         ; =0x0
	ldr	x22, [x24, _OBJC_SELECTOR_REFERENCES_.660@PAGEOFF]
LBB59_51:                               ;   Parent Loop BB59_50 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	LBB59_53
; %bb.52:                               ;   in Loop: Header=BB59_51 Depth=2
Ltmp2454:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp2455:
LBB59_53:                               ;   in Loop: Header=BB59_51 Depth=2
	ldr	x8, [sp, #120]
	add	x8, x8, x25, lsl #3
	ldr	x0, [x8]
Ltmp2456:
	mov	x1, x22
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2457:
; %bb.54:                               ;   in Loop: Header=BB59_51 Depth=2
	add	x25, x25, #1
	cmp	x21, x25
	b.ne	LBB59_51
; %bb.55:                               ;   in Loop: Header=BB59_50 Depth=1
Ltmp2459:
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2460:
; %bb.56:                               ;   in Loop: Header=BB59_50 Depth=1
	mov	x21, x0
	cbnz	x0, LBB59_50
LBB59_57:
Ltmp2462:
	mov	x0, x19
	bl	_objc_release
Ltmp2463:
; %bb.58:
Lloh2592:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.745@PAGE
Lloh2593:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.745@PAGEOFF]
Lloh2594:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.764@PAGE
Lloh2595:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.764@PAGEOFF]
Ltmp2464:
	bl	_objc_msgSend
Ltmp2465:
	b	LBB59_69
LBB59_59:
	mov	x19, #0                         ; =0x0
LBB59_60:
	ldr	x20, [x9, _OBJC_SELECTOR_REFERENCES_.719@PAGEOFF]
Lloh2596:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.660@PAGE
Lloh2597:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.660@PAGEOFF]
LBB59_61:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp2407:
	mov	x1, x21
	bl	_objc_msgSend
Ltmp2408:
; %bb.62:                               ;   in Loop: Header=BB59_61 Depth=1
	cmp	x19, x0
	b.hs	LBB59_67
; %bb.63:                               ;   in Loop: Header=BB59_61 Depth=1
	ldr	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp2415:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2416:
; %bb.64:                               ;   in Loop: Header=BB59_61 Depth=1
Ltmp2417:
	mov	x23, x0
	mov	x1, x22
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2418:
; %bb.65:                               ;   in Loop: Header=BB59_61 Depth=1
Ltmp2445:
	mov	x0, x23
	bl	_objc_release
Ltmp2446:
; %bb.66:                               ;   in Loop: Header=BB59_61 Depth=1
	add	x19, x19, #1
	b	LBB59_61
LBB59_67:
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.745@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.745@PAGEOFF]
Lloh2598:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.764@PAGE
Lloh2599:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.764@PAGEOFF]
Ltmp2409:
	bl	_objc_msgSend
Ltmp2410:
; %bb.68:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.745@PAGEOFF]
Lloh2600:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.766@PAGE
Lloh2601:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.766@PAGEOFF]
Ltmp2412:
	bl	_objc_msgSend
Ltmp2413:
LBB59_69:
	ldur	x8, [x29, #-144]
Lloh2602:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2603:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2604:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB59_71
; %bb.70:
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
LBB59_71:
	bl	___stack_chk_fail
LBB59_72:
Ltmp2414:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB59_86
	b	LBB59_122
LBB59_73:
Ltmp2411:
	b	LBB59_85
LBB59_74:
Ltmp2453:
	b	LBB59_120
LBB59_75:
Ltmp2359:
	b	LBB59_85
LBB59_76:
Ltmp2340:
	mov	x20, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
	cbz	w1, LBB59_132
; %bb.77:
	cmp	w1, #1
	b.ne	LBB59_124
; %bb.78:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2605:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2606:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2607:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh2608:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp2341:
	str	x19, [sp]
Lloh2609:
	adrp	x2, l__unnamed_cfstring_.711@PAGE
Lloh2610:
	add	x2, x2, l__unnamed_cfstring_.711@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2342:
; %bb.79:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp2343:
	str	x19, [sp]
Lloh2611:
	adrp	x0, l__unnamed_cfstring_.714@PAGE
Lloh2612:
	add	x0, x0, l__unnamed_cfstring_.714@PAGEOFF
	bl	_rl_log
Ltmp2344:
; %bb.80:
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB59_2
LBB59_81:
Ltmp2345:
	mov	x19, x1
	mov	x20, x0
	bl	_objc_end_catch
	mov	x1, x19
	b	LBB59_124
LBB59_82:
Ltmp2466:
	mov	x21, x1
	mov	x20, x0
	b	LBB59_121
LBB59_83:
Ltmp2352:
	mov	x20, x0
	cbnz	w1, LBB59_124
	b	LBB59_132
LBB59_84:
Ltmp2362:
LBB59_85:
	mov	x20, x0
LBB59_86:
	mov	x21, x1
	b	LBB59_92
LBB59_87:
Ltmp2461:
	b	LBB59_120
LBB59_88:
Ltmp2419:
	b	LBB59_91
LBB59_89:
Ltmp2381:
	b	LBB59_91
LBB59_90:
Ltmp2402:
LBB59_91:
	mov	x21, x1
	mov	x20, x0
LBB59_92:
	cmp	w21, #1
	b.ne	LBB59_123
; %bb.93:
	mov	w24, #1                         ; =0x1
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2613:
	adrp	x8, _gRingBroken@PAGE
	strb	w24, [x8, _gRingBroken@PAGEOFF]
Lloh2614:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2615:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2616:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh2617:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp2420:
	str	x19, [sp]
Lloh2618:
	adrp	x2, l__unnamed_cfstring_.797@PAGE
Lloh2619:
	add	x2, x2, l__unnamed_cfstring_.797@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2421:
; %bb.94:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
Ltmp2422:
	mov	x0, x8
	bl	_objc_release
Ltmp2423:
; %bb.95:
Ltmp2424:
	str	x19, [sp]
Lloh2620:
	adrp	x0, l__unnamed_cfstring_.800@PAGE
Lloh2621:
	add	x0, x0, l__unnamed_cfstring_.800@PAGEOFF
	bl	_rl_log
Ltmp2425:
; %bb.96:
Lloh2622:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.745@PAGE
Lloh2623:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.745@PAGEOFF]
Lloh2624:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.764@PAGE
Lloh2625:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.764@PAGEOFF]
Ltmp2427:
	bl	_objc_msgSend
Ltmp2428:
LBB59_97:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	ldr	x20, [x28, _gRingLayers@PAGEOFF]
	mov	x0, x20
	bl	_objc_retain
Lloh2626:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.496@PAGE
Lloh2627:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.496@PAGEOFF]
Ltmp2430:
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2431:
; %bb.98:
	mov	x22, x0
	cbz	x0, LBB59_107
; %bb.99:
	ldr	x8, [sp, #128]
	ldr	x25, [x8]
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.660@PAGE
LBB59_100:                              ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB59_101 Depth 2
	mov	x27, #0                         ; =0x0
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_.660@PAGEOFF]
LBB59_101:                              ;   Parent Loop BB59_100 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	LBB59_103
; %bb.102:                              ;   in Loop: Header=BB59_101 Depth=2
Ltmp2433:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp2434:
LBB59_103:                              ;   in Loop: Header=BB59_101 Depth=2
	ldr	x8, [sp, #120]
	add	x8, x8, x27, lsl #3
	ldr	x0, [x8]
Ltmp2435:
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2436:
; %bb.104:                              ;   in Loop: Header=BB59_101 Depth=2
	add	x27, x27, #1
	cmp	x22, x27
	b.ne	LBB59_101
; %bb.105:                              ;   in Loop: Header=BB59_100 Depth=1
Ltmp2438:
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2439:
; %bb.106:                              ;   in Loop: Header=BB59_100 Depth=1
	mov	x22, x0
	cbnz	x0, LBB59_100
LBB59_107:
Ltmp2441:
	mov	x0, x20
	bl	_objc_release
Ltmp2442:
LBB59_108:
Ltmp2443:
	mov	x0, x19
	bl	_objc_release
Ltmp2444:
	b	LBB59_129
LBB59_109:
Ltmp2432:
	b	LBB59_116
LBB59_110:
Ltmp2429:
	mov	x20, x0
	cmp	w1, w24
	b.ne	LBB59_113
; %bb.111:
	mov	x0, x20
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB59_97
LBB59_112:
Ltmp2426:
	mov	x20, x0
LBB59_113:
	mov	x21, x1
	b	LBB59_118
LBB59_114:
Ltmp2440:
	b	LBB59_116
LBB59_115:
Ltmp2437:
LBB59_116:
	mov	x20, x0
	mov	x21, x1
	cmp	w1, w24
	b.ne	LBB59_118
; %bb.117:
	mov	x0, x20
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB59_108
LBB59_118:
	bl	_objc_end_catch
	b	LBB59_123
LBB59_119:
Ltmp2458:
LBB59_120:
	mov	x20, x0
	mov	x21, x1
LBB59_121:
	cmp	w21, #1
	b.ne	LBB59_123
LBB59_122:
	mov	x0, x20
	bl	_objc_begin_catch
	b	LBB59_129
LBB59_123:
	mov	x1, x21
LBB59_124:
	cmp	w1, #1
	b.ne	LBB59_132
; %bb.125:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2628:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh2629:
	adrp	x8, _gRingBroken@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gRingBroken@PAGEOFF]
Lloh2630:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2631:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2632:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh2633:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp2467:
	str	x19, [sp]
Lloh2634:
	adrp	x2, l__unnamed_cfstring_.791@PAGE
Lloh2635:
	add	x2, x2, l__unnamed_cfstring_.791@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2468:
; %bb.126:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
Ltmp2469:
	mov	x0, x8
	bl	_objc_release
Ltmp2470:
; %bb.127:
Ltmp2471:
	str	x19, [sp]
Lloh2636:
	adrp	x0, l__unnamed_cfstring_.794@PAGE
Lloh2637:
	add	x0, x0, l__unnamed_cfstring_.794@PAGEOFF
	bl	_rl_log
Ltmp2472:
; %bb.128:
Ltmp2474:
	mov	x0, x19
	bl	_objc_release
Ltmp2475:
LBB59_129:
	bl	_objc_end_catch
	b	LBB59_69
LBB59_130:
Ltmp2473:
	mov	x20, x0
	bl	_objc_end_catch
	b	LBB59_132
LBB59_131:
Ltmp2476:
	mov	x20, x0
LBB59_132:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh2524, Lloh2525
	.loh AdrpAdrp	Lloh2523, Lloh2524
	.loh AdrpLdrGotLdr	Lloh2520, Lloh2521, Lloh2522
	.loh AdrpAdd	Lloh2526, Lloh2527
	.loh AdrpLdr	Lloh2528, Lloh2529
	.loh AdrpAdd	Lloh2530, Lloh2531
	.loh AdrpAdd	Lloh2534, Lloh2535
	.loh AdrpAdd	Lloh2532, Lloh2533
	.loh AdrpLdr	Lloh2538, Lloh2539
	.loh AdrpAdrp	Lloh2536, Lloh2538
	.loh AdrpLdr	Lloh2536, Lloh2537
	.loh AdrpLdr	Lloh2542, Lloh2543
	.loh AdrpAdrp	Lloh2540, Lloh2542
	.loh AdrpLdr	Lloh2540, Lloh2541
	.loh AdrpLdr	Lloh2546, Lloh2547
	.loh AdrpAdrp	Lloh2544, Lloh2546
	.loh AdrpLdr	Lloh2544, Lloh2545
	.loh AdrpLdr	Lloh2548, Lloh2549
	.loh AdrpLdr	Lloh2574, Lloh2575
	.loh AdrpLdr	Lloh2572, Lloh2573
	.loh AdrpLdr	Lloh2570, Lloh2571
	.loh AdrpAdrp	Lloh2568, Lloh2570
	.loh AdrpLdr	Lloh2568, Lloh2569
	.loh AdrpAdrp	Lloh2566, Lloh2568
	.loh AdrpLdr	Lloh2566, Lloh2567
	.loh AdrpLdr	Lloh2564, Lloh2565
	.loh AdrpAdrp	Lloh2562, Lloh2564
	.loh AdrpLdr	Lloh2562, Lloh2563
	.loh AdrpLdr	Lloh2560, Lloh2561
	.loh AdrpLdr	Lloh2558, Lloh2559
	.loh AdrpAdrp	Lloh2556, Lloh2558
	.loh AdrpLdr	Lloh2556, Lloh2557
	.loh AdrpAdrp	Lloh2554, Lloh2556
	.loh AdrpLdr	Lloh2554, Lloh2555
	.loh AdrpAdrp	Lloh2552, Lloh2554
	.loh AdrpLdr	Lloh2552, Lloh2553
	.loh AdrpAdd	Lloh2550, Lloh2551
	.loh AdrpLdr	Lloh2576, Lloh2577
	.loh AdrpLdr	Lloh2578, Lloh2579
	.loh AdrpLdr	Lloh2580, Lloh2581
	.loh AdrpLdr	Lloh2582, Lloh2583
	.loh AdrpLdr	Lloh2584, Lloh2585
	.loh AdrpLdr	Lloh2588, Lloh2589
	.loh AdrpAdrp	Lloh2586, Lloh2588
	.loh AdrpLdr	Lloh2586, Lloh2587
	.loh AdrpLdr	Lloh2590, Lloh2591
	.loh AdrpLdr	Lloh2594, Lloh2595
	.loh AdrpAdrp	Lloh2592, Lloh2594
	.loh AdrpLdr	Lloh2592, Lloh2593
	.loh AdrpLdr	Lloh2596, Lloh2597
	.loh AdrpLdr	Lloh2598, Lloh2599
	.loh AdrpLdr	Lloh2600, Lloh2601
	.loh AdrpLdrGotLdr	Lloh2602, Lloh2603, Lloh2604
	.loh AdrpAdd	Lloh2609, Lloh2610
	.loh AdrpLdr	Lloh2607, Lloh2608
	.loh AdrpAdrp	Lloh2605, Lloh2607
	.loh AdrpLdr	Lloh2605, Lloh2606
	.loh AdrpAdd	Lloh2611, Lloh2612
	.loh AdrpAdd	Lloh2618, Lloh2619
	.loh AdrpLdr	Lloh2616, Lloh2617
	.loh AdrpAdrp	Lloh2614, Lloh2616
	.loh AdrpLdr	Lloh2614, Lloh2615
	.loh AdrpAdrp	Lloh2613, Lloh2614
	.loh AdrpAdd	Lloh2620, Lloh2621
	.loh AdrpLdr	Lloh2624, Lloh2625
	.loh AdrpAdrp	Lloh2622, Lloh2624
	.loh AdrpLdr	Lloh2622, Lloh2623
	.loh AdrpLdr	Lloh2626, Lloh2627
	.loh AdrpAdd	Lloh2634, Lloh2635
	.loh AdrpLdr	Lloh2632, Lloh2633
	.loh AdrpAdrp	Lloh2630, Lloh2632
	.loh AdrpLdr	Lloh2630, Lloh2631
	.loh AdrpAdrp	Lloh2629, Lloh2630
	.loh AdrpAdrp	Lloh2628, Lloh2629
	.loh AdrpAdd	Lloh2636, Lloh2637
Lfunc_end43:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table59:
Lexception43:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase43-Lttbaseref43
Lttbaseref43:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end43-Lcst_begin43
Lcst_begin43:
	.uleb128 Ltmp2338-Lfunc_begin43         ; >> Call Site 1 <<
	.uleb128 Ltmp2339-Ltmp2338              ;   Call between Ltmp2338 and Ltmp2339
	.uleb128 Ltmp2340-Lfunc_begin43         ;     jumps to Ltmp2340
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2346-Lfunc_begin43         ; >> Call Site 2 <<
	.uleb128 Ltmp2351-Ltmp2346              ;   Call between Ltmp2346 and Ltmp2351
	.uleb128 Ltmp2352-Lfunc_begin43         ;     jumps to Ltmp2352
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2353-Lfunc_begin43         ; >> Call Site 3 <<
	.uleb128 Ltmp2354-Ltmp2353              ;   Call between Ltmp2353 and Ltmp2354
	.uleb128 Ltmp2476-Lfunc_begin43         ;     jumps to Ltmp2476
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2355-Lfunc_begin43         ; >> Call Site 4 <<
	.uleb128 Ltmp2358-Ltmp2355              ;   Call between Ltmp2355 and Ltmp2358
	.uleb128 Ltmp2359-Lfunc_begin43         ;     jumps to Ltmp2359
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2360-Lfunc_begin43         ; >> Call Site 5 <<
	.uleb128 Ltmp2361-Ltmp2360              ;   Call between Ltmp2360 and Ltmp2361
	.uleb128 Ltmp2362-Lfunc_begin43         ;     jumps to Ltmp2362
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2363-Lfunc_begin43         ; >> Call Site 6 <<
	.uleb128 Ltmp2372-Ltmp2363              ;   Call between Ltmp2363 and Ltmp2372
	.uleb128 Ltmp2381-Lfunc_begin43         ;     jumps to Ltmp2381
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2373-Lfunc_begin43         ; >> Call Site 7 <<
	.uleb128 Ltmp2374-Ltmp2373              ;   Call between Ltmp2373 and Ltmp2374
	.uleb128 Ltmp2476-Lfunc_begin43         ;     jumps to Ltmp2476
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2375-Lfunc_begin43         ; >> Call Site 8 <<
	.uleb128 Ltmp2380-Ltmp2375              ;   Call between Ltmp2375 and Ltmp2380
	.uleb128 Ltmp2381-Lfunc_begin43         ;     jumps to Ltmp2381
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2382-Lfunc_begin43         ; >> Call Site 9 <<
	.uleb128 Ltmp2383-Ltmp2382              ;   Call between Ltmp2382 and Ltmp2383
	.uleb128 Ltmp2402-Lfunc_begin43         ;     jumps to Ltmp2402
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2384-Lfunc_begin43         ; >> Call Site 10 <<
	.uleb128 Ltmp2385-Ltmp2384              ;   Call between Ltmp2384 and Ltmp2385
	.uleb128 Ltmp2476-Lfunc_begin43         ;     jumps to Ltmp2476
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2386-Lfunc_begin43         ; >> Call Site 11 <<
	.uleb128 Ltmp2401-Ltmp2386              ;   Call between Ltmp2386 and Ltmp2401
	.uleb128 Ltmp2402-Lfunc_begin43         ;     jumps to Ltmp2402
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2403-Lfunc_begin43         ; >> Call Site 12 <<
	.uleb128 Ltmp2406-Ltmp2403              ;   Call between Ltmp2403 and Ltmp2406
	.uleb128 Ltmp2476-Lfunc_begin43         ;     jumps to Ltmp2476
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2447-Lfunc_begin43         ; >> Call Site 13 <<
	.uleb128 Ltmp2450-Ltmp2447              ;   Call between Ltmp2447 and Ltmp2450
	.uleb128 Ltmp2466-Lfunc_begin43         ;     jumps to Ltmp2466
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2450-Lfunc_begin43         ; >> Call Site 14 <<
	.uleb128 Ltmp2451-Ltmp2450              ;   Call between Ltmp2450 and Ltmp2451
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2451-Lfunc_begin43         ; >> Call Site 15 <<
	.uleb128 Ltmp2452-Ltmp2451              ;   Call between Ltmp2451 and Ltmp2452
	.uleb128 Ltmp2453-Lfunc_begin43         ;     jumps to Ltmp2453
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2454-Lfunc_begin43         ; >> Call Site 16 <<
	.uleb128 Ltmp2457-Ltmp2454              ;   Call between Ltmp2454 and Ltmp2457
	.uleb128 Ltmp2458-Lfunc_begin43         ;     jumps to Ltmp2458
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2459-Lfunc_begin43         ; >> Call Site 17 <<
	.uleb128 Ltmp2460-Ltmp2459              ;   Call between Ltmp2459 and Ltmp2460
	.uleb128 Ltmp2461-Lfunc_begin43         ;     jumps to Ltmp2461
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2462-Lfunc_begin43         ; >> Call Site 18 <<
	.uleb128 Ltmp2463-Ltmp2462              ;   Call between Ltmp2462 and Ltmp2463
	.uleb128 Ltmp2476-Lfunc_begin43         ;     jumps to Ltmp2476
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2464-Lfunc_begin43         ; >> Call Site 19 <<
	.uleb128 Ltmp2465-Ltmp2464              ;   Call between Ltmp2464 and Ltmp2465
	.uleb128 Ltmp2466-Lfunc_begin43         ;     jumps to Ltmp2466
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2407-Lfunc_begin43         ; >> Call Site 20 <<
	.uleb128 Ltmp2418-Ltmp2407              ;   Call between Ltmp2407 and Ltmp2418
	.uleb128 Ltmp2419-Lfunc_begin43         ;     jumps to Ltmp2419
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2445-Lfunc_begin43         ; >> Call Site 21 <<
	.uleb128 Ltmp2446-Ltmp2445              ;   Call between Ltmp2445 and Ltmp2446
	.uleb128 Ltmp2476-Lfunc_begin43         ;     jumps to Ltmp2476
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2409-Lfunc_begin43         ; >> Call Site 22 <<
	.uleb128 Ltmp2410-Ltmp2409              ;   Call between Ltmp2409 and Ltmp2410
	.uleb128 Ltmp2411-Lfunc_begin43         ;     jumps to Ltmp2411
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2412-Lfunc_begin43         ; >> Call Site 23 <<
	.uleb128 Ltmp2413-Ltmp2412              ;   Call between Ltmp2412 and Ltmp2413
	.uleb128 Ltmp2414-Lfunc_begin43         ;     jumps to Ltmp2414
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2413-Lfunc_begin43         ; >> Call Site 24 <<
	.uleb128 Ltmp2341-Ltmp2413              ;   Call between Ltmp2413 and Ltmp2341
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2341-Lfunc_begin43         ; >> Call Site 25 <<
	.uleb128 Ltmp2342-Ltmp2341              ;   Call between Ltmp2341 and Ltmp2342
	.uleb128 Ltmp2345-Lfunc_begin43         ;     jumps to Ltmp2345
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2342-Lfunc_begin43         ; >> Call Site 26 <<
	.uleb128 Ltmp2343-Ltmp2342              ;   Call between Ltmp2342 and Ltmp2343
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2343-Lfunc_begin43         ; >> Call Site 27 <<
	.uleb128 Ltmp2344-Ltmp2343              ;   Call between Ltmp2343 and Ltmp2344
	.uleb128 Ltmp2345-Lfunc_begin43         ;     jumps to Ltmp2345
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2344-Lfunc_begin43         ; >> Call Site 28 <<
	.uleb128 Ltmp2420-Ltmp2344              ;   Call between Ltmp2344 and Ltmp2420
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2420-Lfunc_begin43         ; >> Call Site 29 <<
	.uleb128 Ltmp2421-Ltmp2420              ;   Call between Ltmp2420 and Ltmp2421
	.uleb128 Ltmp2426-Lfunc_begin43         ;     jumps to Ltmp2426
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2422-Lfunc_begin43         ; >> Call Site 30 <<
	.uleb128 Ltmp2423-Ltmp2422              ;   Call between Ltmp2422 and Ltmp2423
	.uleb128 Ltmp2476-Lfunc_begin43         ;     jumps to Ltmp2476
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2424-Lfunc_begin43         ; >> Call Site 31 <<
	.uleb128 Ltmp2425-Ltmp2424              ;   Call between Ltmp2424 and Ltmp2425
	.uleb128 Ltmp2426-Lfunc_begin43         ;     jumps to Ltmp2426
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2427-Lfunc_begin43         ; >> Call Site 32 <<
	.uleb128 Ltmp2428-Ltmp2427              ;   Call between Ltmp2427 and Ltmp2428
	.uleb128 Ltmp2429-Lfunc_begin43         ;     jumps to Ltmp2429
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2428-Lfunc_begin43         ; >> Call Site 33 <<
	.uleb128 Ltmp2430-Ltmp2428              ;   Call between Ltmp2428 and Ltmp2430
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2430-Lfunc_begin43         ; >> Call Site 34 <<
	.uleb128 Ltmp2431-Ltmp2430              ;   Call between Ltmp2430 and Ltmp2431
	.uleb128 Ltmp2432-Lfunc_begin43         ;     jumps to Ltmp2432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2433-Lfunc_begin43         ; >> Call Site 35 <<
	.uleb128 Ltmp2436-Ltmp2433              ;   Call between Ltmp2433 and Ltmp2436
	.uleb128 Ltmp2437-Lfunc_begin43         ;     jumps to Ltmp2437
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2438-Lfunc_begin43         ; >> Call Site 36 <<
	.uleb128 Ltmp2439-Ltmp2438              ;   Call between Ltmp2438 and Ltmp2439
	.uleb128 Ltmp2440-Lfunc_begin43         ;     jumps to Ltmp2440
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2441-Lfunc_begin43         ; >> Call Site 37 <<
	.uleb128 Ltmp2444-Ltmp2441              ;   Call between Ltmp2441 and Ltmp2444
	.uleb128 Ltmp2476-Lfunc_begin43         ;     jumps to Ltmp2476
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2444-Lfunc_begin43         ; >> Call Site 38 <<
	.uleb128 Ltmp2467-Ltmp2444              ;   Call between Ltmp2444 and Ltmp2467
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2467-Lfunc_begin43         ; >> Call Site 39 <<
	.uleb128 Ltmp2468-Ltmp2467              ;   Call between Ltmp2467 and Ltmp2468
	.uleb128 Ltmp2473-Lfunc_begin43         ;     jumps to Ltmp2473
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2469-Lfunc_begin43         ; >> Call Site 40 <<
	.uleb128 Ltmp2470-Ltmp2469              ;   Call between Ltmp2469 and Ltmp2470
	.uleb128 Ltmp2476-Lfunc_begin43         ;     jumps to Ltmp2476
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2471-Lfunc_begin43         ; >> Call Site 41 <<
	.uleb128 Ltmp2472-Ltmp2471              ;   Call between Ltmp2471 and Ltmp2472
	.uleb128 Ltmp2473-Lfunc_begin43         ;     jumps to Ltmp2473
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2474-Lfunc_begin43         ; >> Call Site 42 <<
	.uleb128 Ltmp2475-Ltmp2474              ;   Call between Ltmp2474 and Ltmp2475
	.uleb128 Ltmp2476-Lfunc_begin43         ;     jumps to Ltmp2476
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2475-Lfunc_begin43         ; >> Call Site 43 <<
	.uleb128 Lfunc_end43-Ltmp2475           ;   Call between Ltmp2475 and Lfunc_end43
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end43:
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
Ltmp2622:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2622
Lttbase43:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_send_event_hook
_tg_send_event_hook:                    ; @tg_send_event_hook
Lfunc_begin44:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception44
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
Lloh2638:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2639:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2640:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
	bl	_objc_retain
	mov	x0, x20
	bl	_objc_retain
Lloh2641:
	adrp	x8, _gSendEventActive@PAGE
Lloh2642:
	add	x8, x8, _gSendEventActive@PAGEOFF
	ldar	w8, [x8]
	cbz	x20, LBB60_4
; %bb.1:
	cbz	w8, LBB60_4
; %bb.2:
Lloh2643:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.852@PAGE
Lloh2644:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.852@PAGEOFF]
Ltmp2477:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp2478:
; %bb.3:
	cbz	x0, LBB60_6
LBB60_4:
Lloh2645:
	adrp	x8, _gSendEventOrigFn@PAGE
Lloh2646:
	ldr	x8, [x8, _gSendEventOrigFn@PAGEOFF]
	cbz	x8, LBB60_44
; %bb.5:
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	mov	x1, x21
	mov	x2, x20
	blraaz	x8
	b	LBB60_44
LBB60_6:
Lloh2647:
	adrp	x21, _gLock@PAGE
Lloh2648:
	add	x21, x21, _gLock@PAGEOFF
	mov	x0, x21
	bl	_pthread_mutex_lock
	adrp	x8, _gState@PAGE+2544
	ldr	d0, [x8, _gState@PAGEOFF+2544]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2544]
	mov	x0, x21
	bl	_pthread_mutex_unlock
	mov	x0, x20
	bl	_objc_retain
Lloh2649:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.854@PAGE
Lloh2650:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.854@PAGEOFF]
Ltmp2480:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2481:
; %bb.7:
	cbz	x0, LBB60_41
; %bb.8:
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
Lloh2651:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.602@PAGE
Lloh2652:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.602@PAGEOFF]
Ltmp2483:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp2484:
; %bb.9:
Ltmp2485:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp2486:
; %bb.10:
	tbz	w0, #0, LBB60_13
; %bb.11:
Lloh2653:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.856@PAGE
Lloh2654:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.856@PAGEOFF]
Ltmp2491:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2492:
; %bb.12:
	mov	x22, x0
	cbnz	x0, LBB60_17
	b	LBB60_36
LBB60_13:
Lloh2655:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.494@PAGE
Lloh2656:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.494@PAGEOFF]
Ltmp2487:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp2488:
; %bb.14:
Ltmp2489:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp2490:
; %bb.15:
	tbz	w0, #0, LBB60_36
; %bb.16:
	ldr	x22, [sp, #8]                   ; 8-byte Folded Reload
	mov	x0, x22
	bl	_objc_retain
LBB60_17:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	mov	x0, x22
	bl	_objc_retain
Lloh2657:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.496@PAGE
Lloh2658:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.496@PAGEOFF]
Ltmp2493:
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2494:
; %bb.18:
	mov	x24, x0
	cbz	x0, LBB60_34
; %bb.19:
	ldr	x8, [sp, #48]
	ldr	x28, [x8]
Lloh2659:
	adrp	x25, _gLock@PAGE
Lloh2660:
	add	x25, x25, _gLock@PAGEOFF
	adrp	x21, _gState@PAGE+2416
	fmov	d8, #1.00000000
LBB60_20:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB60_21 Depth 2
	mov	x19, #0                         ; =0x0
Lloh2661:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.858@PAGE
Lloh2662:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.858@PAGEOFF]
LBB60_21:                               ;   Parent Loop BB60_20 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB60_23
; %bb.22:                               ;   in Loop: Header=BB60_21 Depth=2
Ltmp2495:
	mov	x0, x22
	bl	_objc_enumerationMutation
Ltmp2496:
LBB60_23:                               ;   in Loop: Header=BB60_21 Depth=2
	ldr	x8, [sp, #40]
	add	x8, x8, x19, lsl #3
	ldr	x27, [x8]
	mov	x0, x27
	bl	_objc_retain
Ltmp2498:
	mov	x0, x27
	mov	x1, x26
	bl	_objc_msgSend
Ltmp2499:
; %bb.24:                               ;   in Loop: Header=BB60_21 Depth=2
	cbnz	x0, LBB60_30
; %bb.25:                               ;   in Loop: Header=BB60_21 Depth=2
	strb	wzr, [sp, #31]
Ltmp2501:
	add	x1, sp, #31
	mov	x0, x27
	bl	_tg_touch_window_point
Ltmp2502:
; %bb.26:                               ;   in Loop: Header=BB60_21 Depth=2
	ldrb	w8, [sp, #31]
	tbz	w8, #0, LBB60_28
; %bb.27:                               ;   in Loop: Header=BB60_21 Depth=2
Ltmp2507:
	mov	w0, #3                          ; =0x3
	bl	_tg_record_window_point
Ltmp2508:
	b	LBB60_30
LBB60_28:                               ;   in Loop: Header=BB60_21 Depth=2
Ltmp2503:
	mov	x0, x25
	bl	_pthread_mutex_lock
Ltmp2504:
; %bb.29:                               ;   in Loop: Header=BB60_21 Depth=2
	ldr	d0, [x21, _gState@PAGEOFF+2416]
	fadd	d0, d0, d8
	str	d0, [x21, _gState@PAGEOFF+2416]
Ltmp2505:
	mov	x0, x25
	bl	_pthread_mutex_unlock
Ltmp2506:
LBB60_30:                               ;   in Loop: Header=BB60_21 Depth=2
Ltmp2510:
	mov	x0, x27
	bl	_objc_release
Ltmp2511:
; %bb.31:                               ;   in Loop: Header=BB60_21 Depth=2
	add	x19, x19, #1
	cmp	x24, x19
	b.ne	LBB60_21
; %bb.32:                               ;   in Loop: Header=BB60_20 Depth=1
Ltmp2512:
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2513:
; %bb.33:                               ;   in Loop: Header=BB60_20 Depth=1
	mov	x24, x0
	cbnz	x0, LBB60_20
LBB60_34:
Ltmp2515:
	mov	x0, x22
	bl	_objc_release
Ltmp2516:
; %bb.35:
Ltmp2517:
	mov	x0, x22
	bl	_objc_release
Ltmp2518:
	b	LBB60_38
LBB60_36:
Ltmp2519:
Lloh2663:
	adrp	x0, _gLock@PAGE
Lloh2664:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp2520:
; %bb.37:
	adrp	x8, _gState@PAGE+2416
	ldr	d0, [x8, _gState@PAGEOFF+2416]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2416]
Ltmp2521:
Lloh2665:
	adrp	x0, _gLock@PAGE
Lloh2666:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp2522:
LBB60_38:
Ltmp2523:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp2524:
	b	LBB60_43
LBB60_39:
Ltmp2482:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB60_59
; %bb.40:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB60_41:
Ltmp2525:
Lloh2667:
	adrp	x0, _gLock@PAGE
Lloh2668:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp2526:
; %bb.42:
	adrp	x8, _gState@PAGE+2416
	ldr	d0, [x8, _gState@PAGEOFF+2416]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2416]
Ltmp2527:
Lloh2669:
	adrp	x0, _gLock@PAGE
Lloh2670:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp2528:
LBB60_43:
Ltmp2537:
	mov	x0, x20
	bl	_objc_release
Ltmp2538:
LBB60_44:
Ltmp2539:
	mov	x0, x20
	bl	_objc_release
Ltmp2540:
; %bb.45:
Ltmp2541:
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp2542:
; %bb.46:
	ldur	x8, [x29, #-112]
Lloh2671:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2672:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2673:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB60_48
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
LBB60_48:
	bl	___stack_chk_fail
LBB60_49:
Ltmp2479:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB60_66
; %bb.50:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB60_4
LBB60_51:
Ltmp2529:
	b	LBB60_54
LBB60_52:
Ltmp2514:
	b	LBB60_54
LBB60_53:
Ltmp2497:
LBB60_54:
	mov	x23, x0
	b	LBB60_59
LBB60_55:
Ltmp2509:
	b	LBB60_57
LBB60_56:
Ltmp2500:
LBB60_57:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB60_59
; %bb.58:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB60_34
LBB60_59:
	cmp	w1, #1
	b.ne	LBB60_66
; %bb.60:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x21, x0
	bl	_objc_retain
Ltmp2530:
Lloh2674:
	adrp	x0, _gLock@PAGE
Lloh2675:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp2531:
; %bb.61:
	adrp	x8, _gState@PAGE+2416
	ldr	d0, [x8, _gState@PAGEOFF+2416]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2416]
Ltmp2532:
Lloh2676:
	adrp	x0, _gLock@PAGE
Lloh2677:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp2533:
; %bb.62:
Ltmp2535:
	mov	x0, x21
	bl	_objc_release
Ltmp2536:
; %bb.63:
	bl	_objc_end_catch
	b	LBB60_44
LBB60_64:
Ltmp2534:
	mov	x23, x0
	bl	_objc_end_catch
	b	LBB60_66
LBB60_65:
Ltmp2543:
	mov	x23, x0
LBB60_66:
	mov	x0, x23
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2641, Lloh2642
	.loh AdrpLdrGotLdr	Lloh2638, Lloh2639, Lloh2640
	.loh AdrpLdr	Lloh2643, Lloh2644
	.loh AdrpLdr	Lloh2645, Lloh2646
	.loh AdrpLdr	Lloh2649, Lloh2650
	.loh AdrpAdd	Lloh2647, Lloh2648
	.loh AdrpLdr	Lloh2651, Lloh2652
	.loh AdrpLdr	Lloh2653, Lloh2654
	.loh AdrpLdr	Lloh2655, Lloh2656
	.loh AdrpLdr	Lloh2657, Lloh2658
	.loh AdrpAdd	Lloh2659, Lloh2660
	.loh AdrpLdr	Lloh2661, Lloh2662
	.loh AdrpAdd	Lloh2663, Lloh2664
	.loh AdrpAdd	Lloh2665, Lloh2666
	.loh AdrpAdd	Lloh2667, Lloh2668
	.loh AdrpAdd	Lloh2669, Lloh2670
	.loh AdrpLdrGotLdr	Lloh2671, Lloh2672, Lloh2673
	.loh AdrpAdd	Lloh2674, Lloh2675
	.loh AdrpAdd	Lloh2676, Lloh2677
Lfunc_end44:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table60:
Lexception44:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase44-Lttbaseref44
Lttbaseref44:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end44-Lcst_begin44
Lcst_begin44:
	.uleb128 Lfunc_begin44-Lfunc_begin44    ; >> Call Site 1 <<
	.uleb128 Ltmp2477-Lfunc_begin44         ;   Call between Lfunc_begin44 and Ltmp2477
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2477-Lfunc_begin44         ; >> Call Site 2 <<
	.uleb128 Ltmp2478-Ltmp2477              ;   Call between Ltmp2477 and Ltmp2478
	.uleb128 Ltmp2479-Lfunc_begin44         ;     jumps to Ltmp2479
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2478-Lfunc_begin44         ; >> Call Site 3 <<
	.uleb128 Ltmp2480-Ltmp2478              ;   Call between Ltmp2478 and Ltmp2480
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2480-Lfunc_begin44         ; >> Call Site 4 <<
	.uleb128 Ltmp2481-Ltmp2480              ;   Call between Ltmp2480 and Ltmp2481
	.uleb128 Ltmp2482-Lfunc_begin44         ;     jumps to Ltmp2482
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2483-Lfunc_begin44         ; >> Call Site 5 <<
	.uleb128 Ltmp2490-Ltmp2483              ;   Call between Ltmp2483 and Ltmp2490
	.uleb128 Ltmp2529-Lfunc_begin44         ;     jumps to Ltmp2529
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2490-Lfunc_begin44         ; >> Call Site 6 <<
	.uleb128 Ltmp2493-Ltmp2490              ;   Call between Ltmp2490 and Ltmp2493
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2493-Lfunc_begin44         ; >> Call Site 7 <<
	.uleb128 Ltmp2494-Ltmp2493              ;   Call between Ltmp2493 and Ltmp2494
	.uleb128 Ltmp2529-Lfunc_begin44         ;     jumps to Ltmp2529
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2495-Lfunc_begin44         ; >> Call Site 8 <<
	.uleb128 Ltmp2496-Ltmp2495              ;   Call between Ltmp2495 and Ltmp2496
	.uleb128 Ltmp2497-Lfunc_begin44         ;     jumps to Ltmp2497
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2496-Lfunc_begin44         ; >> Call Site 9 <<
	.uleb128 Ltmp2498-Ltmp2496              ;   Call between Ltmp2496 and Ltmp2498
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2498-Lfunc_begin44         ; >> Call Site 10 <<
	.uleb128 Ltmp2499-Ltmp2498              ;   Call between Ltmp2498 and Ltmp2499
	.uleb128 Ltmp2500-Lfunc_begin44         ;     jumps to Ltmp2500
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2501-Lfunc_begin44         ; >> Call Site 11 <<
	.uleb128 Ltmp2506-Ltmp2501              ;   Call between Ltmp2501 and Ltmp2506
	.uleb128 Ltmp2509-Lfunc_begin44         ;     jumps to Ltmp2509
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2510-Lfunc_begin44         ; >> Call Site 12 <<
	.uleb128 Ltmp2511-Ltmp2510              ;   Call between Ltmp2510 and Ltmp2511
	.uleb128 Ltmp2543-Lfunc_begin44         ;     jumps to Ltmp2543
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2512-Lfunc_begin44         ; >> Call Site 13 <<
	.uleb128 Ltmp2513-Ltmp2512              ;   Call between Ltmp2512 and Ltmp2513
	.uleb128 Ltmp2514-Lfunc_begin44         ;     jumps to Ltmp2514
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2515-Lfunc_begin44         ; >> Call Site 14 <<
	.uleb128 Ltmp2518-Ltmp2515              ;   Call between Ltmp2515 and Ltmp2518
	.uleb128 Ltmp2543-Lfunc_begin44         ;     jumps to Ltmp2543
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2519-Lfunc_begin44         ; >> Call Site 15 <<
	.uleb128 Ltmp2522-Ltmp2519              ;   Call between Ltmp2519 and Ltmp2522
	.uleb128 Ltmp2529-Lfunc_begin44         ;     jumps to Ltmp2529
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2523-Lfunc_begin44         ; >> Call Site 16 <<
	.uleb128 Ltmp2524-Ltmp2523              ;   Call between Ltmp2523 and Ltmp2524
	.uleb128 Ltmp2543-Lfunc_begin44         ;     jumps to Ltmp2543
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2524-Lfunc_begin44         ; >> Call Site 17 <<
	.uleb128 Ltmp2525-Ltmp2524              ;   Call between Ltmp2524 and Ltmp2525
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2525-Lfunc_begin44         ; >> Call Site 18 <<
	.uleb128 Ltmp2528-Ltmp2525              ;   Call between Ltmp2525 and Ltmp2528
	.uleb128 Ltmp2529-Lfunc_begin44         ;     jumps to Ltmp2529
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2537-Lfunc_begin44         ; >> Call Site 19 <<
	.uleb128 Ltmp2542-Ltmp2537              ;   Call between Ltmp2537 and Ltmp2542
	.uleb128 Ltmp2543-Lfunc_begin44         ;     jumps to Ltmp2543
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2542-Lfunc_begin44         ; >> Call Site 20 <<
	.uleb128 Ltmp2530-Ltmp2542              ;   Call between Ltmp2542 and Ltmp2530
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2530-Lfunc_begin44         ; >> Call Site 21 <<
	.uleb128 Ltmp2533-Ltmp2530              ;   Call between Ltmp2530 and Ltmp2533
	.uleb128 Ltmp2534-Lfunc_begin44         ;     jumps to Ltmp2534
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2535-Lfunc_begin44         ; >> Call Site 22 <<
	.uleb128 Ltmp2536-Ltmp2535              ;   Call between Ltmp2535 and Ltmp2536
	.uleb128 Ltmp2543-Lfunc_begin44         ;     jumps to Ltmp2543
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2536-Lfunc_begin44         ; >> Call Site 23 <<
	.uleb128 Lfunc_end44-Ltmp2536           ;   Call between Ltmp2536 and Lfunc_end44
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end44:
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
Ltmp2623:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2623
Lttbase44:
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
	tbz	x16, #62, Ltmp2624
	brk	#0xc471
Ltmp2624:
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
	tbz	x16, #62, Ltmp2625
	brk	#0xc471
Ltmp2625:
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
	tbz	x16, #62, Ltmp2626
	brk	#0xc471
Ltmp2626:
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
	tbz	x16, #62, Ltmp2627
	brk	#0xc471
Ltmp2627:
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
Lloh2678:
	adrp	x0, _gLock@PAGE
Lloh2679:
	add	x0, x0, _gLock@PAGEOFF
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2628
	brk	#0xc471
Ltmp2628:
	b	_pthread_mutex_unlock
	.loh AdrpAdd	Lloh2678, Lloh2679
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

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.3:                ; @OBJC_METH_VAR_NAME_.3
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_.3

	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_TouchGuardBlockWindow ; @"OBJC_CLASS_$_TouchGuardBlockWindow"
	.p2align	3, 0x0
_OBJC_CLASS_$_TouchGuardBlockWindow:
	.quad	_OBJC_METACLASS_$_TouchGuardBlockWindow@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_TouchGuardBlockWindow@AUTH(da,25080,addr)

	.section	__DATA,__objc_superrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_SUP_REFS_$_"
l_OBJC_CLASSLIST_SUP_REFS_$_:
	.quad	_OBJC_CLASS_$_TouchGuardBlockWindow

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.4
_OBJC_SELECTOR_REFERENCES_.4:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_.5:                   ; @OBJC_CLASS_NAME_.5
	.asciz	"TouchGuardBlockWindow"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_TouchGuardBlockWindow"
__OBJC_METACLASS_RO_$_TouchGuardBlockWindow:
	.long	129                             ; 0x81
	.long	40                              ; 0x28
	.long	40                              ; 0x28
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.5
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_METACLASS_$_TouchGuardBlockWindow ; @"OBJC_METACLASS_$_TouchGuardBlockWindow"
	.p2align	3, 0x0
_OBJC_METACLASS_$_TouchGuardBlockWindow:
	.quad	_OBJC_METACLASS_$_NSProxy@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_TouchGuardBlockWindow@AUTH(da,25080,addr)

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.8:                ; @OBJC_METH_VAR_NAME_.8
	.asciz	"touchesBegan:withEvent:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.9:                ; @OBJC_METH_VAR_TYPE_.9
	.asciz	"v32@0:8@16@24"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_TouchGuardBlockWindow"
__OBJC_$_INSTANCE_METHODS_TouchGuardBlockWindow:
	.long	24                              ; 0x18
	.long	2                               ; 0x2
	.quad	l_OBJC_METH_VAR_NAME_
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[TouchGuardBlockWindow hitTest:withEvent:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.8
	.quad	l_OBJC_METH_VAR_TYPE_.9
	.quad	"-[TouchGuardBlockWindow touchesBegan:withEvent:]"@AUTH(ia,0,addr)

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_TouchGuardBlockWindow"
__OBJC_CLASS_RO_$_TouchGuardBlockWindow:
	.long	128                             ; 0x80
	.long	8                               ; 0x8
	.long	8                               ; 0x8
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.5
	.quad	__OBJC_$_INSTANCE_METHODS_TouchGuardBlockWindow@AUTH(da,49936,addr)
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_.11:                  ; @OBJC_CLASS_NAME_.11
	.asciz	"TouchGuardFillView"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_TouchGuardFillView"
__OBJC_METACLASS_RO_$_TouchGuardFillView:
	.long	129                             ; 0x81
	.long	40                              ; 0x28
	.long	40                              ; 0x28
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.11
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_METACLASS_$_TouchGuardFillView ; @"OBJC_METACLASS_$_TouchGuardFillView"
	.p2align	3, 0x0
_OBJC_METACLASS_$_TouchGuardFillView:
	.quad	_OBJC_METACLASS_$_NSProxy@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_TouchGuardFillView@AUTH(da,25080,addr)

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_TouchGuardFillView"
__OBJC_$_INSTANCE_METHODS_TouchGuardFillView:
	.long	24                              ; 0x18
	.long	2                               ; 0x2
	.quad	l_OBJC_METH_VAR_NAME_
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[TouchGuardFillView hitTest:withEvent:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.8
	.quad	l_OBJC_METH_VAR_TYPE_.9
	.quad	"-[TouchGuardFillView touchesBegan:withEvent:]"@AUTH(ia,0,addr)

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_TouchGuardFillView"
__OBJC_CLASS_RO_$_TouchGuardFillView:
	.long	128                             ; 0x80
	.long	8                               ; 0x8
	.long	8                               ; 0x8
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.11
	.quad	__OBJC_$_INSTANCE_METHODS_TouchGuardFillView@AUTH(da,49936,addr)
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_TouchGuardFillView ; @"OBJC_CLASS_$_TouchGuardFillView"
	.p2align	3, 0x0
_OBJC_CLASS_$_TouchGuardFillView:
	.quad	_OBJC_METACLASS_$_TouchGuardFillView@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_TouchGuardFillView@AUTH(da,25080,addr)

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_.13:                  ; @OBJC_CLASS_NAME_.13
	.asciz	"TouchGuardRootView"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_TouchGuardRootView"
__OBJC_METACLASS_RO_$_TouchGuardRootView:
	.long	129                             ; 0x81
	.long	40                              ; 0x28
	.long	40                              ; 0x28
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.13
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
	.quad	l_OBJC_METH_VAR_NAME_.8
	.quad	l_OBJC_METH_VAR_TYPE_.9
	.quad	"-[TouchGuardRootView touchesBegan:withEvent:]"@AUTH(ia,0,addr)

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_TouchGuardRootView"
__OBJC_CLASS_RO_$_TouchGuardRootView:
	.long	128                             ; 0x80
	.long	8                               ; 0x8
	.long	8                               ; 0x8
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.13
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
l_.str.18:                              ; @.str.18
	.asciz	"none"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.19
l__unnamed_cfstring_.19:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.18
	.quad	4                               ; 0x4

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @gRotationSource
_gRotationSource:
	.quad	l__unnamed_cfstring_.19

.zerofill __DATA,__bss,_gInstalled,1,0  ; @gInstalled
	.section	__TEXT,__cstring,cstring_literals
l_.str.21:                              ; @.str.21
	.asciz	"TouchGuard tweak is not loaded (enable its switch in Tweaks and Inject)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.22
l__unnamed_cfstring_.22:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.21
	.quad	71                              ; 0x47

	.section	__TEXT,__cstring,cstring_literals
l_.str.24:                              ; @.str.24
	.asciz	"not injected: tap Inject on the Log tab first"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.25
l__unnamed_cfstring_.25:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.24
	.quad	45                              ; 0x2d

.zerofill __DATA,__bss,_gScriptOwned,1,0 ; @gScriptOwned
.zerofill __DATA,__bss,_gScriptOwner,8,3 ; @gScriptOwner
.zerofill __DATA,__bss,_gPrimitiveRecording,1,0 ; @gPrimitiveRecording
.zerofill __DATA,__bss,_gPrefEnabledValid,1,0 ; @gPrefEnabledValid
	.section	__TEXT,__cstring,cstring_literals
l_.str.27:                              ; @.str.27
	.asciz	"TouchGuard tweak is not loaded"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.28
l__unnamed_cfstring_.28:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.27
	.quad	30                              ; 0x1e

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @gLock
_gLock:
	.quad	850045863                       ; 0x32aaaba7
	.space	56

.zerofill __DATA,__bss,_gState,2600,3   ; @gState
.zerofill __DATA,__bss,_gPoints,8,3     ; @gPoints
.zerofill __DATA,__bss,_gPointCount,4,2 ; @gPointCount
	.section	__TEXT,__cstring,cstring_literals
l_.str.30:                              ; @.str.30
	.asciz	"out of memory for the recording buffer"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.31
l__unnamed_cfstring_.31:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.30
	.quad	38                              ; 0x26

.zerofill __DATA,__bss,_gLastError,8,3  ; @gLastError
	.section	__TEXT,__cstring,cstring_literals
l_.str.33:                              ; @.str.33
	.asciz	"TouchGuard is in failsafe (change a setting to reset)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.34
l__unnamed_cfstring_.34:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.33
	.quad	53                              ; 0x35

	.section	__TEXT,__cstring,cstring_literals
l_.str.36:                              ; @.str.36
	.asciz	"window setup failed during recording"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.37
l__unnamed_cfstring_.37:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.36
	.quad	36                              ; 0x24

	.section	__TEXT,__cstring,cstring_literals
l_.str.39:                              ; @.str.39
	.asciz	"window setup failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.40
l__unnamed_cfstring_.40:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.39
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.42:                              ; @.str.42
	.asciz	"[touchguard] recording start: seconds=%.0f natural=%.0fx%.0f rotation=%d windowMode=%@ windowShown=%d windowBounds=%.0fx%.0f sendEventHook=%d/%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.43
l__unnamed_cfstring_.43:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.42
	.quad	144                             ; 0x90

	.section	__TEXT,__cstring,cstring_literals
l_.str.45:                              ; @.str.45
	.asciz	"rotated"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.46
l__unnamed_cfstring_.46:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.45
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.48:                              ; @.str.48
	.asciz	"natural"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.49
l__unnamed_cfstring_.49:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.48
	.quad	7                               ; 0x7

.zerofill __DATA,__bss,_gWindowShown,1,0 ; @gWindowShown
.zerofill __DATA,__bss,_gBounds,32,3    ; @gBounds
.zerofill __DATA,__bss,_gSendEventInstalled,1,0 ; @gSendEventInstalled
.zerofill __DATA,__bss,_gSendEventActive,4,2 ; @gSendEventActive
	.section	__TEXT,__cstring,cstring_literals
l_.str.51:                              ; @.str.51
	.asciz	"[touchguard] recording auto-stop after %.0f s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.52
l__unnamed_cfstring_.52:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.51
	.quad	45                              ; 0x2d

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_NSString

	.section	__TEXT,__cstring,cstring_literals
l_.str.54:                              ; @.str.54
	.asciz	"auto stop: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.55
l__unnamed_cfstring_.55:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.54
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.56:               ; @OBJC_METH_VAR_NAME_.56
	.asciz	"stringWithFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.57
_OBJC_SELECTOR_REFERENCES_.57:
	.quad	l_OBJC_METH_VAR_NAME_.56

	.section	__TEXT,__cstring,cstring_literals
l_.str.58:                              ; @.str.58
	.asciz	"v8@?0"

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_.59:                  ; @OBJC_CLASS_NAME_.59
	.space	1

	.private_extern	"___block_descriptor_44_e5_v8?0l" ; @"__block_descriptor_44_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_44_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_44_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_44_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	44                              ; 0x2c
	.quad	l_.str.58
	.quad	l_OBJC_CLASS_NAME_.59

	.section	__TEXT,__cstring,cstring_literals
l_.str.61:                              ; @.str.61
	.asciz	"start recording: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.62
l__unnamed_cfstring_.62:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.61
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.64:                              ; @.str.64
	.asciz	"%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.65
l__unnamed_cfstring_.65:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.64
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.67:                              ; @.str.67
	.asciz	"ok"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.68
l__unnamed_cfstring_.68:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.67
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.70:                              ; @.str.70
	.asciz	"error"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.71
l__unnamed_cfstring_.71:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.70
	.quad	5                               ; 0x5

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_cfstring_.71
	.quad	l__unnamed_cfstring_.68

	.p2align	3, 0x0                          ; @_unnamed_array_storage.72
__unnamed_array_storage.72:
	.quad	l__unnamed_cfstring_.22
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_
l__unnamed_nsdictionary_:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage
	.quad	__unnamed_array_storage.72

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.73"
_OBJC_CLASSLIST_REFERENCES_$_.73:
	.quad	_OBJC_CLASS_$_NSDate

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.74:               ; @OBJC_METH_VAR_NAME_.74
	.asciz	"date"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.75
_OBJC_SELECTOR_REFERENCES_.75:
	.quad	l_OBJC_METH_VAR_NAME_.74

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.76:               ; @OBJC_METH_VAR_NAME_.76
	.asciz	"timeIntervalSince1970"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.77
_OBJC_SELECTOR_REFERENCES_.77:
	.quad	l_OBJC_METH_VAR_NAME_.76

	.section	__TEXT,__cstring,cstring_literals
l_.str.79:                              ; @.str.79
	.asciz	"circles"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.80
l__unnamed_cfstring_.80:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.79
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.82:                              ; @.str.82
	.asciz	"lastDetect"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.83
l__unnamed_cfstring_.83:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.82
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.85:                              ; @.str.85
	.asciz	"[touchguard] detect #%d count=%d x=%.1f y=%.1f r=%.1f spread=%.1f added=%d%s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.86
l__unnamed_cfstring_.86:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.85
	.quad	76                              ; 0x4c

	.section	__TEXT,__cstring,cstring_literals
l_.str.87:                              ; @.str.87
	.asciz	" (existing circle)"

l_.str.88:                              ; @.str.88
	.space	1

l_.str.90:                              ; @.str.90
	.asciz	"[touchguard] recording stop: points=%d dropped=%d duplicates=%d clusters=%d added=%d totalCircles=%d autoAdd=%d hitTests=%.0f hitAbsorb=%.0f blocked=%.0f hitRec=%.0f touchCb=%.0f touchRec=%.0f sendEvents=%.0f sendRec=%.0f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.91
l__unnamed_cfstring_.91:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.90
	.quad	221                             ; 0xdd

	.section	__TEXT,__cstring,cstring_literals
l_.str.93:                              ; @.str.93
	.asciz	"[touchguard] recording stopped without analysis: points=%d dropped=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.94
l__unnamed_cfstring_.94:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.93
	.quad	69                              ; 0x45

	.section	__TEXT,__cstring,cstring_literals
l_.str.96:                              ; @.str.96
	.asciz	"recording"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.97
l__unnamed_cfstring_.97:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.96
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.99:                              ; @.str.99
	.asciz	"wasRecording"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.100
l__unnamed_cfstring_.100:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.99
	.quad	12                              ; 0xc

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.101"
_OBJC_CLASSLIST_REFERENCES_$_.101:
	.quad	_OBJC_CLASS_$_NSNumber

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.102:              ; @OBJC_METH_VAR_NAME_.102
	.asciz	"numberWithBool:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.103
_OBJC_SELECTOR_REFERENCES_.103:
	.quad	l_OBJC_METH_VAR_NAME_.102

	.section	__TEXT,__cstring,cstring_literals
l_.str.105:                             ; @.str.105
	.asciz	"points"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.106
l__unnamed_cfstring_.106:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.105
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.107:              ; @OBJC_METH_VAR_NAME_.107
	.asciz	"numberWithInt:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.108
_OBJC_SELECTOR_REFERENCES_.108:
	.quad	l_OBJC_METH_VAR_NAME_.107

	.section	__TEXT,__cstring,cstring_literals
l_.str.110:                             ; @.str.110
	.asciz	"dropped"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.111
l__unnamed_cfstring_.111:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.110
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.113:                             ; @.str.113
	.asciz	"clusters"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.114
l__unnamed_cfstring_.114:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.113
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.116:                             ; @.str.116
	.asciz	"added"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.117
l__unnamed_cfstring_.117:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.116
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.119:                             ; @.str.119
	.asciz	"totalCircles"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.120
l__unnamed_cfstring_.120:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.119
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.122:                             ; @.str.122
	.asciz	"recordedTotal"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.123
l__unnamed_cfstring_.123:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.122
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.124:              ; @OBJC_METH_VAR_NAME_.124
	.asciz	"numberWithLongLong:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.125
_OBJC_SELECTOR_REFERENCES_.125:
	.quad	l_OBJC_METH_VAR_NAME_.124

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.126"
_OBJC_CLASSLIST_REFERENCES_$_.126:
	.quad	_OBJC_CLASS_$_NSDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.127:              ; @OBJC_METH_VAR_NAME_.127
	.asciz	"dictionaryWithObjects:forKeys:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.128
_OBJC_SELECTOR_REFERENCES_.128:
	.quad	l_OBJC_METH_VAR_NAME_.127

	.section	__TEXT,__cstring,cstring_literals
l_.str.130:                             ; @.str.130
	.asciz	"stop recording: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.131
l__unnamed_cfstring_.131:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.130
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.133:                             ; @.str.133
	.asciz	"[touchguard] apply detection: added=%d totalCircles=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.134
l__unnamed_cfstring_.134:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.133
	.quad	54                              ; 0x36

	.section	__TEXT,__cstring,cstring_literals
l_.str.136:                             ; @.str.136
	.asciz	"apply detection: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.137
l__unnamed_cfstring_.137:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.136
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.139:                             ; @.str.139
	.asciz	"x, y and r must be finite numbers"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.140
l__unnamed_cfstring_.140:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.139
	.quad	33                              ; 0x21

	.section	__TEXT,__cstring,cstring_literals
l_.str.142:                             ; @.str.142
	.asciz	"too many circles (max %d)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.143
l__unnamed_cfstring_.143:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.142
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.145:                             ; @.str.145
	.asciz	"[touchguard] circle added: index=%d x=%.1f y=%.1f r=%.1f total=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.146
l__unnamed_cfstring_.146:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.145
	.quad	65                              ; 0x41

	.section	__TEXT,__cstring,cstring_literals
l_.str.148:                             ; @.str.148
	.asciz	"add circle: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.149
l__unnamed_cfstring_.149:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.148
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.151:                             ; @.str.151
	.asciz	"no circle at index %ld"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.152
l__unnamed_cfstring_.152:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.151
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.154:                             ; @.str.154
	.asciz	"update circle: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.155
l__unnamed_cfstring_.155:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.154
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.157:                             ; @.str.157
	.asciz	"[touchguard] circle removed: index=%ld total=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.158
l__unnamed_cfstring_.158:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.157
	.quad	47                              ; 0x2f

	.section	__TEXT,__cstring,cstring_literals
l_.str.160:                             ; @.str.160
	.asciz	"remove circle: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.161
l__unnamed_cfstring_.161:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.160
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.163:                             ; @.str.163
	.asciz	"[touchguard] circles cleared: removed=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.164
l__unnamed_cfstring_.164:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.163
	.quad	40                              ; 0x28

	.section	__TEXT,__cstring,cstring_literals
l_.str.166:                             ; @.str.166
	.asciz	"clear circles: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.167
l__unnamed_cfstring_.167:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.166
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.169:                             ; @.str.169
	.asciz	"refresh: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.170
l__unnamed_cfstring_.170:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.169
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.172:                             ; @.str.172
	.asciz	"tweak"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.173
l__unnamed_cfstring_.173:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.172
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.175:                             ; @.str.175
	.asciz	"displayName"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.176
l__unnamed_cfstring_.176:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.175
	.quad	11                              ; 0xb

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.178
l_.str.178:
	.short	12479                           ; 0x30bf
	.short	12483                           ; 0x30c3
	.short	12481                           ; 0x30c1
	.short	12496                           ; 0x30d0
	.short	12464                           ; 0x30b0
	.short	36974                           ; 0x906e
	.short	26029                           ; 0x65ad
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.179
l__unnamed_cfstring_.179:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.178
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.181:                             ; @.str.181
	.asciz	"installed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.182
l__unnamed_cfstring_.182:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.181
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.184:                             ; @.str.184
	.asciz	"injected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.185
l__unnamed_cfstring_.185:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.184
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.187:                             ; @.str.187
	.asciz	"enabled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.188
l__unnamed_cfstring_.188:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.187
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.190:                             ; @.str.190
	.asciz	"debugRings"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.191
l__unnamed_cfstring_.191:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.190
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.193:                             ; @.str.193
	.asciz	"autoAdd"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.194
l__unnamed_cfstring_.194:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.193
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.196:                             ; @.str.196
	.asciz	"mode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.197
l__unnamed_cfstring_.197:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.196
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.199:                             ; @.str.199
	.asciz	"off"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.200
l__unnamed_cfstring_.200:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.199
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.202:                             ; @.str.202
	.asciz	"active"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.203
l__unnamed_cfstring_.203:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.202
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.205:                             ; @.str.205
	.asciz	"recordSeconds"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.206
l__unnamed_cfstring_.206:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.205
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.207:                             ; @.str.207
	.asciz	"i"

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_
l__unnamed_nsconstantintegernumber_:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.207
	.quad	45                              ; 0x2d

	.section	__TEXT,__cstring,cstring_literals
l_.str.209:                             ; @.str.209
	.asciz	"clusterRadius"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.210
l__unnamed_cfstring_.210:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.209
	.quad	13                              ; 0xd

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.212
l__unnamed_nsconstantintegernumber_.212:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.207
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.214:                             ; @.str.214
	.asciz	"minCount"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.215
l__unnamed_cfstring_.215:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.214
	.quad	8                               ; 0x8

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.217
l__unnamed_nsconstantintegernumber_.217:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.207
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.219:                             ; @.str.219
	.asciz	"circleRadius"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.220
l__unnamed_cfstring_.220:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.219
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.222:                             ; @.str.222
	.asciz	"recordElapsed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.223
l__unnamed_cfstring_.223:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.222
	.quad	13                              ; 0xd

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.225
l__unnamed_nsconstantintegernumber_.225:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.207
	.quad	0                               ; 0x0

	.section	__TEXT,__cstring,cstring_literals
l_.str.227:                             ; @.str.227
	.asciz	"recordRemaining"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.228
l__unnamed_cfstring_.228:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.227
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.230:                             ; @.str.230
	.asciz	"recordedTouches"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.231
l__unnamed_cfstring_.231:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.230
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.233:                             ; @.str.233
	.asciz	"recordedDropped"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.234
l__unnamed_cfstring_.234:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.233
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.236:                             ; @.str.236
	.asciz	"recordBuffered"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.237
l__unnamed_cfstring_.237:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.236
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.239:                             ; @.str.239
	.asciz	"windowShown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.240
l__unnamed_cfstring_.240:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.239
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.242:                             ; @.str.242
	.asciz	"windowExists"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.243
l__unnamed_cfstring_.243:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.242
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.245:                             ; @.str.245
	.asciz	"windowClass"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.246
l__unnamed_cfstring_.246:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.245
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.248:                             ; @.str.248
	.asciz	"TouchGuardWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.249
l__unnamed_cfstring_.249:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.248
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.251:                             ; @.str.251
	.asciz	"windowLevel"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.252
l__unnamed_cfstring_.252:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.251
	.quad	11                              ; 0xb

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.253:              ; @OBJC_METH_VAR_NAME_.253
	.asciz	"numberWithDouble:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.254
_OBJC_SELECTOR_REFERENCES_.254:
	.quad	l_OBJC_METH_VAR_NAME_.253

	.section	__TEXT,__cstring,cstring_literals
l_.str.256:                             ; @.str.256
	.asciz	"espOverlayLevel"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.257
l__unnamed_cfstring_.257:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.256
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.259:                             ; @.str.259
	.asciz	"windowMode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.260
l__unnamed_cfstring_.260:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.259
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.262:                             ; @.str.262
	.asciz	"rotation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.263
l__unnamed_cfstring_.263:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.262
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.265:                             ; @.str.265
	.asciz	"naturalWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.266
l__unnamed_cfstring_.266:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.265
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.268:                             ; @.str.268
	.asciz	"naturalHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.269
l__unnamed_cfstring_.269:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.268
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.271:                             ; @.str.271
	.asciz	"windowWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.272
l__unnamed_cfstring_.272:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.271
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.274:                             ; @.str.274
	.asciz	"windowHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.275
l__unnamed_cfstring_.275:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.274
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.277:                             ; @.str.277
	.asciz	"geometryKnown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.278
l__unnamed_cfstring_.278:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.277
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.280:                             ; @.str.280
	.asciz	"hitTests"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.281
l__unnamed_cfstring_.281:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.280
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.283:                             ; @.str.283
	.asciz	"hitAbsorb"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.284
l__unnamed_cfstring_.284:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.283
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.286:                             ; @.str.286
	.asciz	"hitPass"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.287
l__unnamed_cfstring_.287:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.286
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.289:                             ; @.str.289
	.asciz	"blockedTouches"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.290
l__unnamed_cfstring_.290:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.289
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.292:                             ; @.str.292
	.asciz	"circleCount"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.293
l__unnamed_cfstring_.293:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.292
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.295:                             ; @.str.295
	.asciz	"detection"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.296
l__unnamed_cfstring_.296:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.295
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.298:                             ; @.str.298
	.asciz	"at"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.299
l__unnamed_cfstring_.299:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.298
	.quad	2                               ; 0x2

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.301
__unnamed_array_storage.301:
	.quad	l__unnamed_cfstring_.117
	.quad	l__unnamed_cfstring_.299
	.quad	l__unnamed_cfstring_.114
	.quad	l__unnamed_cfstring_.106

	.p2align	3, 0x0                          ; @_unnamed_array_storage.302
__unnamed_array_storage.302:
	.quad	l__unnamed_nsconstantintegernumber_.225
	.quad	l__unnamed_nsconstantintegernumber_.225
	.quad	___NSArray0__struct
	.quad	l__unnamed_nsconstantintegernumber_.225

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.303
l__unnamed_nsdictionary_.303:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	4                               ; 0x4
	.quad	__unnamed_array_storage.301
	.quad	__unnamed_array_storage.302

	.section	__TEXT,__cstring,cstring_literals
l_.str.305:                             ; @.str.305
	.asciz	"lastDetectClusters"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.306
l__unnamed_cfstring_.306:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.305
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.308:                             ; @.str.308
	.asciz	"failsafe"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.309
l__unnamed_cfstring_.309:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.308
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.311:                             ; @.str.311
	.asciz	"lastError"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.312
l__unnamed_cfstring_.312:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.311
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.314:                             ; @.str.314
	.asciz	"ringLayers"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.315
l__unnamed_cfstring_.315:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.314
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.317:                             ; @.str.317
	.asciz	"ringBroken"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.318
l__unnamed_cfstring_.318:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.317
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.320:                             ; @.str.320
	.asciz	"timerRunning"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.321
l__unnamed_cfstring_.321:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.320
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.323:                             ; @.str.323
	.asciz	"orientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.324
l__unnamed_cfstring_.324:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.323
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.326:                             ; @.str.326
	.asciz	"source"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.327
l__unnamed_cfstring_.327:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.326
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.329:                             ; @.str.329
	.asciz	"effective"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.330
l__unnamed_cfstring_.330:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.329
	.quad	9                               ; 0x9

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.332
__unnamed_array_storage.332:
	.quad	l__unnamed_cfstring_.330
	.quad	l__unnamed_cfstring_.263
	.quad	l__unnamed_cfstring_.327

	.p2align	3, 0x0                          ; @_unnamed_array_storage.333
__unnamed_array_storage.333:
	.quad	l__unnamed_nsconstantintegernumber_.225
	.quad	l__unnamed_nsconstantintegernumber_.225
	.quad	l__unnamed_cfstring_.19

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.334
l__unnamed_nsdictionary_.334:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	3                               ; 0x3
	.quad	__unnamed_array_storage.332
	.quad	__unnamed_array_storage.333

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.335"
_OBJC_CLASSLIST_REFERENCES_$_.335:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.336:              ; @OBJC_METH_VAR_NAME_.336
	.asciz	"array"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.337
_OBJC_SELECTOR_REFERENCES_.337:
	.quad	l_OBJC_METH_VAR_NAME_.336

	.section	__TEXT,__cstring,cstring_literals
l_.str.339:                             ; @.str.339
	.asciz	"index"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.340
l__unnamed_cfstring_.340:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.339
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.342:                             ; @.str.342
	.asciz	"x"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.343
l__unnamed_cfstring_.343:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.342
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.345:                             ; @.str.345
	.asciz	"y"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.346
l__unnamed_cfstring_.346:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.345
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.348:                             ; @.str.348
	.asciz	"r"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.349
l__unnamed_cfstring_.349:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.348
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.350:              ; @OBJC_METH_VAR_NAME_.350
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.351
_OBJC_SELECTOR_REFERENCES_.351:
	.quad	l_OBJC_METH_VAR_NAME_.350

	.section	__TEXT,__cstring,cstring_literals
l_.str.353:                             ; @.str.353
	.asciz	"rank"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.354
l__unnamed_cfstring_.354:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.353
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.356:                             ; @.str.356
	.asciz	"count"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.357
l__unnamed_cfstring_.357:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.356
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.359:                             ; @.str.359
	.asciz	"spread"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.360
l__unnamed_cfstring_.360:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.359
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.362:                             ; @.str.362
	.asciz	"exists"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.363
l__unnamed_cfstring_.363:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.362
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.365:                             ; @.str.365
	.asciz	"blocking"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.366
l__unnamed_cfstring_.366:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.365
	.quad	8                               ; 0x8

.zerofill __DATA,__bss,_gRingLayers,8,3 ; @gRingLayers
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.367:              ; @OBJC_METH_VAR_NAME_.367
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.368
_OBJC_SELECTOR_REFERENCES_.368:
	.quad	l_OBJC_METH_VAR_NAME_.367

.zerofill __DATA,__bss,_gBlockWindows,8,3 ; @gBlockWindows
.zerofill __DATA,__bss,_gBlockerShownCount,4,2 ; @gBlockerShownCount
.zerofill __DATA,__bss,_gWin,8,3        ; @gWin
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.369:              ; @OBJC_METH_VAR_NAME_.369
	.asciz	"isHidden"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.370
_OBJC_SELECTOR_REFERENCES_.370:
	.quad	l_OBJC_METH_VAR_NAME_.369

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.371:              ; @OBJC_METH_VAR_NAME_.371
	.asciz	"isUserInteractionEnabled"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.372
_OBJC_SELECTOR_REFERENCES_.372:
	.quad	l_OBJC_METH_VAR_NAME_.371

.zerofill __DATA,__bss,_gRoot,8,3       ; @gRoot
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.373"
_OBJC_CLASSLIST_REFERENCES_$_.373:
	.quad	_OBJC_CLASS_$_NSMutableDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.374:              ; @OBJC_METH_VAR_NAME_.374
	.asciz	"dictionary"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.375
_OBJC_SELECTOR_REFERENCES_.375:
	.quad	l_OBJC_METH_VAR_NAME_.374

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.376:              ; @OBJC_METH_VAR_NAME_.376
	.asciz	"setObject:forKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.377
_OBJC_SELECTOR_REFERENCES_.377:
	.quad	l_OBJC_METH_VAR_NAME_.376

	.section	__TEXT,__cstring,cstring_literals
l_.str.379:                             ; @.str.379
	.asciz	"recordedDuplicates"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.380
l__unnamed_cfstring_.380:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.379
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.382:                             ; @.str.382
	.asciz	"blockerHitTests"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.383
l__unnamed_cfstring_.383:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.382
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.385:                             ; @.str.385
	.asciz	"blockerTouches"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.386
l__unnamed_cfstring_.386:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.385
	.quad	14                              ; 0xe

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.387:              ; @OBJC_METH_VAR_NAME_.387
	.asciz	"numberWithInteger:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.388
_OBJC_SELECTOR_REFERENCES_.388:
	.quad	l_OBJC_METH_VAR_NAME_.387

	.section	__TEXT,__cstring,cstring_literals
l_.str.390:                             ; @.str.390
	.asciz	"blockerWindows"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.391
l__unnamed_cfstring_.391:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.390
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.393:                             ; @.str.393
	.asciz	"blockerWindowsShown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.394
l__unnamed_cfstring_.394:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.393
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.396:                             ; @.str.396
	.asciz	"TouchGuardBlockWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.397
l__unnamed_cfstring_.397:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.396
	.quad	21                              ; 0x15

	.section	__TEXT,__cstring,cstring_literals
l_.str.399:                             ; @.str.399
	.asciz	"blockerWindowClass"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.400
l__unnamed_cfstring_.400:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.399
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.402:                             ; @.str.402
	.asciz	"TouchGuardFillView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.403
l__unnamed_cfstring_.403:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.402
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.405:                             ; @.str.405
	.asciz	"blockerFillClass"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.406
l__unnamed_cfstring_.406:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.405
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.408:                             ; @.str.408
	.asciz	"filled-circle"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.409
l__unnamed_cfstring_.409:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.408
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.411:                             ; @.str.411
	.asciz	"blockerHitMode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.412
l__unnamed_cfstring_.412:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.411
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.414:                             ; @.str.414
	.asciz	"blockerLevel"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.415
l__unnamed_cfstring_.415:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.414
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.417:                             ; @.str.417
	.asciz	"blockerActive"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.418
l__unnamed_cfstring_.418:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.417
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.420:                             ; @.str.420
	.asciz	"windowPassive"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.421
l__unnamed_cfstring_.421:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.420
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.423:                             ; @.str.423
	.asciz	"hitRecorded"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.424
l__unnamed_cfstring_.424:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.423
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.426:                             ; @.str.426
	.asciz	"touchCallbacks"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.427
l__unnamed_cfstring_.427:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.426
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.429:                             ; @.str.429
	.asciz	"touchRecorded"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.430
l__unnamed_cfstring_.430:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.429
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.432:                             ; @.str.432
	.asciz	"sendEventEvents"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.433
l__unnamed_cfstring_.433:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.432
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.435:                             ; @.str.435
	.asciz	"sendEventRecorded"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.436
l__unnamed_cfstring_.436:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.435
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.438:                             ; @.str.438
	.asciz	"sendEventHookInstalled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.439
l__unnamed_cfstring_.439:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.438
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.441:                             ; @.str.441
	.asciz	"sendEventHookActive"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.442
l__unnamed_cfstring_.442:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.441
	.quad	19                              ; 0x13

.zerofill __DATA,__bss,_gSendEventConfirmed,1,0 ; @gSendEventConfirmed
	.section	__TEXT,__cstring,cstring_literals
l_.str.444:                             ; @.str.444
	.asciz	"sendEventHookConfirmed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.445
l__unnamed_cfstring_.445:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.444
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.447:                             ; @.str.447
	.asciz	"windowHidden"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.448
l__unnamed_cfstring_.448:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.447
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.450:                             ; @.str.450
	.asciz	"windowUserInteractionEnabled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.451
l__unnamed_cfstring_.451:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.450
	.quad	28                              ; 0x1c

	.section	__TEXT,__cstring,cstring_literals
l_.str.453:                             ; @.str.453
	.asciz	"rootUserInteractionEnabled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.454
l__unnamed_cfstring_.454:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.453
	.quad	26                              ; 0x1a

	.section	__TEXT,__cstring,cstring_literals
l_.str.456:                             ; @.str.456
	.space	1

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.457
l__unnamed_cfstring_.457:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.456
	.quad	0                               ; 0x0

.zerofill __DATA,__bss,_gRingBroken,1,0 ; @gRingBroken
.zerofill __DATA,__bss,_gTimerStarted,1,0 ; @gTimerStarted
	.section	__TEXT,__cstring,cstring_literals
l_.str.459:                             ; @.str.459
	.asciz	"scriptOwned"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.460
l__unnamed_cfstring_.460:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.459
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.462:                             ; @.str.462
	.asciz	"primitiveRecording"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.463
l__unnamed_cfstring_.463:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.462
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.465:                             ; @.str.465
	.asciz	"[touchguard]"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.466
l__unnamed_cfstring_.466:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.465
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.468:                             ; @.str.468
	.asciz	"tag"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.469
l__unnamed_cfstring_.469:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.468
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.471:                             ; @.str.471
	.asciz	"device"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.472
l__unnamed_cfstring_.472:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.471
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gDetectRawDevice,4,2 ; @gDetectRawDevice
	.section	__TEXT,__cstring,cstring_literals
l_.str.474:                             ; @.str.474
	.asciz	"statusBar"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.475
l__unnamed_cfstring_.475:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.474
	.quad	9                               ; 0x9

.zerofill __DATA,__bss,_gDetectRawUI,4,2 ; @gDetectRawUI
	.section	__TEXT,__cstring,cstring_literals
l_.str.477:                             ; @.str.477
	.asciz	"scene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.478
l__unnamed_cfstring_.478:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.477
	.quad	5                               ; 0x5

.zerofill __DATA,__bss,_gDetectRawScene,4,2 ; @gDetectRawScene
.zerofill __DATA,__bss,_gDetectRawActive,4,2 ; @gDetectRawActive
	.section	__TEXT,__cstring,cstring_literals
l_.str.480:                             ; @.str.480
	.asciz	"fbs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.481
l__unnamed_cfstring_.481:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.480
	.quad	3                               ; 0x3

.zerofill __DATA,__bss,_gDetectRawFBS,4,2 ; @gDetectRawFBS
.zerofill __DATA,__bss,_gDetectedRotation,4,2 ; @gDetectedRotation
	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.483
__unnamed_array_storage.483:
	.quad	l__unnamed_cfstring_.71
	.quad	l__unnamed_cfstring_.68

	.p2align	3, 0x0                          ; @_unnamed_array_storage.484
__unnamed_array_storage.484:
	.quad	l__unnamed_cfstring_.22
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.485
l__unnamed_nsdictionary_.485:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.483
	.quad	__unnamed_array_storage.484

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.487
__unnamed_array_storage.487:
	.quad	l__unnamed_cfstring_.71
	.quad	l__unnamed_cfstring_.68

	.p2align	3, 0x0                          ; @_unnamed_array_storage.488
__unnamed_array_storage.488:
	.quad	l__unnamed_cfstring_.25
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.489
l__unnamed_nsdictionary_.489:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.487
	.quad	__unnamed_array_storage.488

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.490:              ; @OBJC_METH_VAR_NAME_.490
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.491
_OBJC_SELECTOR_REFERENCES_.491:
	.quad	l_OBJC_METH_VAR_NAME_.490

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.492:              ; @OBJC_METH_VAR_NAME_.492
	.asciz	"boolValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.493
_OBJC_SELECTOR_REFERENCES_.493:
	.quad	l_OBJC_METH_VAR_NAME_.492

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.494"
_OBJC_CLASSLIST_REFERENCES_$_.494:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.495:              ; @OBJC_METH_VAR_NAME_.495
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.496
_OBJC_SELECTOR_REFERENCES_.496:
	.quad	l_OBJC_METH_VAR_NAME_.495

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.497:              ; @OBJC_METH_VAR_NAME_.497
	.asciz	"doubleValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.498
_OBJC_SELECTOR_REFERENCES_.498:
	.quad	l_OBJC_METH_VAR_NAME_.497

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.499:              ; @OBJC_METH_VAR_NAME_.499
	.asciz	"copy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.500
_OBJC_SELECTOR_REFERENCES_.500:
	.quad	l_OBJC_METH_VAR_NAME_.499

	.section	__TEXT,__cstring,cstring_literals
l_.str.502:                             ; @.str.502
	.asciz	"script configure: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.503
l__unnamed_cfstring_.503:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.502
	.quad	20                              ; 0x14

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.505
__unnamed_array_storage.505:
	.quad	l__unnamed_cfstring_.71
	.quad	l__unnamed_cfstring_.68

	.p2align	3, 0x0                          ; @_unnamed_array_storage.506
__unnamed_array_storage.506:
	.quad	l__unnamed_cfstring_.28
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.507
l__unnamed_nsdictionary_.507:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.505
	.quad	__unnamed_array_storage.506

	.section	__TEXT,__cstring,cstring_literals
l_.str.509:                             ; @.str.509
	.asciz	"not injected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.510
l__unnamed_cfstring_.510:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.509
	.quad	12                              ; 0xc

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.512
__unnamed_array_storage.512:
	.quad	l__unnamed_cfstring_.71
	.quad	l__unnamed_cfstring_.68

	.p2align	3, 0x0                          ; @_unnamed_array_storage.513
__unnamed_array_storage.513:
	.quad	l__unnamed_cfstring_.510
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.514
l__unnamed_nsdictionary_.514:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.512
	.quad	__unnamed_array_storage.513

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.516
__unnamed_array_storage.516:
	.quad	l__unnamed_cfstring_.71
	.quad	l__unnamed_cfstring_.68

	.p2align	3, 0x0                          ; @_unnamed_array_storage.517
__unnamed_array_storage.517:
	.quad	l__unnamed_cfstring_.31
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.518
l__unnamed_nsdictionary_.518:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.516
	.quad	__unnamed_array_storage.517

	.section	__TEXT,__cstring,cstring_literals
l_.str.520:                             ; @.str.520
	.asciz	"TouchGuard is in failsafe (reconfigure to reset)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.521
l__unnamed_cfstring_.521:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.520
	.quad	48                              ; 0x30

	.section	__TEXT,__cstring,cstring_literals
l_.str.523:                             ; @.str.523
	.asciz	"[touchguard] script capture start: seconds=%.0f owner=%@ windowShown=%d windowBounds=%.0fx%.0f sendEventHook=%d/%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.524
l__unnamed_cfstring_.524:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.523
	.quad	114                             ; 0x72

	.section	__TEXT,__cstring,cstring_literals
l_.str.526:                             ; @.str.526
	.asciz	"[touchguard] script capture auto-stop after %.0f s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.527
l__unnamed_cfstring_.527:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.526
	.quad	50                              ; 0x32

	.section	__TEXT,__cstring,cstring_literals
l_.str.529:                             ; @.str.529
	.asciz	"script auto stop: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.530
l__unnamed_cfstring_.530:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.529
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.532:                             ; @.str.532
	.asciz	"seconds"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.533
l__unnamed_cfstring_.533:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.532
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.535:                             ; @.str.535
	.asciz	"owner"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.536
l__unnamed_cfstring_.536:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.535
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.538:                             ; @.str.538
	.asciz	"script start recording: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.539
l__unnamed_cfstring_.539:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.538
	.quad	26                              ; 0x1a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.541
__unnamed_array_storage.541:
	.quad	l__unnamed_cfstring_.71
	.quad	l__unnamed_cfstring_.68

	.p2align	3, 0x0                          ; @_unnamed_array_storage.542
__unnamed_array_storage.542:
	.quad	l__unnamed_cfstring_.28
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.543
l__unnamed_nsdictionary_.543:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.541
	.quad	__unnamed_array_storage.542

	.section	__TEXT,__cstring,cstring_literals
l_.str.545:                             ; @.str.545
	.asciz	"[touchguard] script capture stop: points=%d dropped=%d duplicates=%d hitTests=%.0f hitAbsorb=%.0f blocked=%.0f hitRec=%.0f touchCb=%.0f touchRec=%.0f sendEvents=%.0f sendRec=%.0f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.546
l__unnamed_cfstring_.546:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.545
	.quad	178                             ; 0xb2

	.section	__TEXT,__cstring,cstring_literals
l_.str.548:                             ; @.str.548
	.asciz	"total"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.549
l__unnamed_cfstring_.549:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.548
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.551:                             ; @.str.551
	.asciz	"duplicates"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.552
l__unnamed_cfstring_.552:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.551
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.554:                             ; @.str.554
	.asciz	"blocked"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.555
l__unnamed_cfstring_.555:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.554
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.557:                             ; @.str.557
	.asciz	"script stop recording: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.558
l__unnamed_cfstring_.558:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.557
	.quad	25                              ; 0x19

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.560
__unnamed_array_storage.560:
	.quad	l__unnamed_cfstring_.71
	.quad	l__unnamed_cfstring_.68

	.p2align	3, 0x0                          ; @_unnamed_array_storage.561
__unnamed_array_storage.561:
	.quad	l__unnamed_cfstring_.28
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.562
l__unnamed_nsdictionary_.562:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.560
	.quad	__unnamed_array_storage.561

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.563:              ; @OBJC_METH_VAR_NAME_.563
	.asciz	"arrayWithCapacity:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.564
_OBJC_SELECTOR_REFERENCES_.564:
	.quad	l_OBJC_METH_VAR_NAME_.563

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.565:              ; @OBJC_METH_VAR_NAME_.565
	.asciz	"length"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.566
_OBJC_SELECTOR_REFERENCES_.566:
	.quad	l_OBJC_METH_VAR_NAME_.565

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.567:              ; @OBJC_METH_VAR_NAME_.567
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.568
_OBJC_SELECTOR_REFERENCES_.568:
	.quad	l_OBJC_METH_VAR_NAME_.567

	.section	__TEXT,__cstring,cstring_literals
l_.str.570:                             ; @.str.570
	.asciz	"[touchguard] script primitive released by %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.571
l__unnamed_cfstring_.571:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.570
	.quad	44                              ; 0x2c

	.section	__TEXT,__cstring,cstring_literals
l_.str.573:                             ; @.str.573
	.asciz	"?"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.574
l__unnamed_cfstring_.574:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.573
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.576:                             ; @.str.576
	.asciz	"script release: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.577
l__unnamed_cfstring_.577:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.576
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.579:                             ; @.str.579
	.asciz	"[touchguard] TouchGuard tweak loaded (tweak=TouchGuard prefix=[touchguard] windowLevel=%.0f prefs=pref.TouchGuard.* g_rl_ready=%d)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.580
l__unnamed_cfstring_.580:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.579
	.quad	130                             ; 0x82

	.section	__TEXT,__cstring,cstring_literals
l_.str.581:                             ; @.str.581
	.asciz	"TouchGuard"

	.private_extern	"___block_descriptor_32_e5_v8?0l" ; @"__block_descriptor_32_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_32_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.58
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___touchguard_ctor_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.p2align	3, 0x0                          ; @__block_literal_global.583
___block_literal_global.583:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___touchguard_ctor_block_invoke_2@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.585:                             ; @.str.585
	.asciz	"[touchguard] ready: mode=%d circles=%d enabled=%d recording=%d failsafe=%d windowShown=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.586
l__unnamed_cfstring_.586:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.585
	.quad	89                              ; 0x59

	.section	__TEXT,__cstring,cstring_literals
l_.str.588:                             ; @.str.588
	.asciz	"init: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.589
l__unnamed_cfstring_.589:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.588
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.591:                             ; @.str.591
	.asciz	"[touchguard] initial apply exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.592
l__unnamed_cfstring_.592:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.591
	.quad	40                              ; 0x28

	.section	__TEXT,__cstring,cstring_literals
l_.str.594:                             ; @.str.594
	.asciz	"ctor: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.595
l__unnamed_cfstring_.595:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.594
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.597:                             ; @.str.597
	.asciz	"[touchguard] constructor exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.598
l__unnamed_cfstring_.598:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.597
	.quad	38                              ; 0x26

.zerofill __DATA,__bss,_gBlockFills,8,3 ; @gBlockFills
.zerofill __DATA,__bss,_gBlockLayers,8,3 ; @gBlockLayers
.zerofill __DATA,__bss,_gClearColor,8,3 ; @gClearColor
.zerofill __DATA,__bss,_gRingColor,8,3  ; @gRingColor
.zerofill __DATA,__bss,_gFillColor,8,3  ; @gFillColor
.zerofill __DATA,__bss,_gFillColorDebug,8,3 ; @gFillColorDebug
.zerofill __DATA,__bss,_gFillViewTint,8,3 ; @gFillViewTint
.zerofill __DATA,__bss,_gFillViewTintDebug,8,3 ; @gFillViewTintDebug
.zerofill __DATA,__bss,_gTimer,8,3      ; @gTimer
.zerofill __DATA,__bss,_gRetiredProxies,8,3 ; @gRetiredProxies
	.section	__TEXT,__cstring,cstring_literals
l_.str.600:                             ; @.str.600
	.asciz	"[touchguard] first touch recorded: source=hitTest window=(%.1f,%.1f) natural=(%.1f,%.1f)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.601
l__unnamed_cfstring_.601:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.600
	.quad	88                              ; 0x58

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.602"
_OBJC_CLASSLIST_REFERENCES_$_.602:
	.quad	_OBJC_CLASS_$_NSSet

	.section	__TEXT,__cstring,cstring_literals
l_.str.604:                             ; @.str.604
	.asciz	"[touchguard] touch coordinate unavailable (locationInView/preciseLocationInView failed)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.605
l__unnamed_cfstring_.605:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.604
	.quad	87                              ; 0x57

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.606:              ; @OBJC_METH_VAR_NAME_.606
	.asciz	"locationInView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.607
_OBJC_SELECTOR_REFERENCES_.607:
	.quad	l_OBJC_METH_VAR_NAME_.606

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.608:              ; @OBJC_METH_VAR_NAME_.608
	.asciz	"preciseLocationInView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.609
_OBJC_SELECTOR_REFERENCES_.609:
	.quad	l_OBJC_METH_VAR_NAME_.608

	.section	__TEXT,__cstring,cstring_literals
l_.str.611:                             ; @.str.611
	.asciz	"[touchguard] first touch recorded: source=%s window=(%.1f,%.1f) natural=(%.1f,%.1f)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.612
l__unnamed_cfstring_.612:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.611
	.quad	83                              ; 0x53

	.section	__TEXT,__cstring,cstring_literals
l_.str.614:                             ; @.str.614
	.asciz	"touchesBegan"

l_.str.615:                             ; @.str.615
	.asciz	"sendEvent"

.zerofill __DATA,__bss,_gWindowSBpid,8,3 ; @gWindowSBpid
l_.str.618:                             ; @.str.618
	.asciz	"[touchguard] SpringBoard changed (pid %llu -> %llu): dropping stale window references"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.619
l__unnamed_cfstring_.619:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.618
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
l_OBJC_METH_VAR_NAME_.620:              ; @OBJC_METH_VAR_NAME_.620
	.asciz	"addObjectsFromArray:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.621
_OBJC_SELECTOR_REFERENCES_.621:
	.quad	l_OBJC_METH_VAR_NAME_.620

.zerofill __DATA,__bss,_gAppliedSBpid,8,3 ; @gAppliedSBpid
	.section	__TEXT,__cstring,cstring_literals
l_.str.623:                             ; @.str.623
	.asciz	"[]"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.624
l__unnamed_cfstring_.624:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.623
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.626:                             ; @.str.626
	.asciz	"apply state: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.627
l__unnamed_cfstring_.627:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.626
	.quad	15                              ; 0xf

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.628:              ; @OBJC_METH_VAR_NAME_.628
	.asciz	"dataUsingEncoding:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.629
_OBJC_SELECTOR_REFERENCES_.629:
	.quad	l_OBJC_METH_VAR_NAME_.628

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.630"
_OBJC_CLASSLIST_REFERENCES_$_.630:
	.quad	_OBJC_CLASS_$_NSJSONSerialization

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.631:              ; @OBJC_METH_VAR_NAME_.631
	.asciz	"JSONObjectWithData:options:error:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.632
_OBJC_SELECTOR_REFERENCES_.632:
	.quad	l_OBJC_METH_VAR_NAME_.631

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_
l__unnamed_nsconstantdoublenumber_:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x4038000000000000              ; double 24

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.633:              ; @OBJC_METH_VAR_NAME_.633
	.asciz	"stringValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.634
_OBJC_SELECTOR_REFERENCES_.634:
	.quad	l_OBJC_METH_VAR_NAME_.633

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.635:              ; @OBJC_METH_VAR_NAME_.635
	.asciz	"intValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.636
_OBJC_SELECTOR_REFERENCES_.636:
	.quad	l_OBJC_METH_VAR_NAME_.635

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.637"
_OBJC_CLASSLIST_REFERENCES_$_.637:
	.quad	_OBJC_CLASS_$_TouchGuardWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.638:              ; @OBJC_METH_VAR_NAME_.638
	.asciz	"initWithWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.639
_OBJC_SELECTOR_REFERENCES_.639:
	.quad	l_OBJC_METH_VAR_NAME_.638

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.640"
_OBJC_CLASSLIST_REFERENCES_$_.640:
	.quad	_OBJC_CLASS_$_UIScreen

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.641:              ; @OBJC_METH_VAR_NAME_.641
	.asciz	"mainScreen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.642
_OBJC_SELECTOR_REFERENCES_.642:
	.quad	l_OBJC_METH_VAR_NAME_.641

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.643:              ; @OBJC_METH_VAR_NAME_.643
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.644
_OBJC_SELECTOR_REFERENCES_.644:
	.quad	l_OBJC_METH_VAR_NAME_.643

	.section	__TEXT,__cstring,cstring_literals
l_.str.646:                             ; @.str.646
	.asciz	"TouchGuard window could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.647
l__unnamed_cfstring_.647:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.646
	.quad	38                              ; 0x26

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.648"
_OBJC_CLASSLIST_REFERENCES_$_.648:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.649:              ; @OBJC_METH_VAR_NAME_.649
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.650
_OBJC_SELECTOR_REFERENCES_.650:
	.quad	l_OBJC_METH_VAR_NAME_.649

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.651:              ; @OBJC_METH_VAR_NAME_.651
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.652
_OBJC_SELECTOR_REFERENCES_.652:
	.quad	l_OBJC_METH_VAR_NAME_.651

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.653:              ; @OBJC_METH_VAR_NAME_.653
	.asciz	"setOpaque:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.654
_OBJC_SELECTOR_REFERENCES_.654:
	.quad	l_OBJC_METH_VAR_NAME_.653

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.655:              ; @OBJC_METH_VAR_NAME_.655
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.656
_OBJC_SELECTOR_REFERENCES_.656:
	.quad	l_OBJC_METH_VAR_NAME_.655

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.657:              ; @OBJC_METH_VAR_NAME_.657
	.asciz	"setUserInteractionEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.658
_OBJC_SELECTOR_REFERENCES_.658:
	.quad	l_OBJC_METH_VAR_NAME_.657

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.659:              ; @OBJC_METH_VAR_NAME_.659
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.660
_OBJC_SELECTOR_REFERENCES_.660:
	.quad	l_OBJC_METH_VAR_NAME_.659

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.661"
_OBJC_CLASSLIST_REFERENCES_$_.661:
	.quad	_OBJC_CLASS_$_TouchGuardRootView

	.section	__TEXT,__cstring,cstring_literals
l_.str.663:                             ; @.str.663
	.asciz	"TouchGuard root view could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.664
l__unnamed_cfstring_.664:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.663
	.quad	41                              ; 0x29

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.665:              ; @OBJC_METH_VAR_NAME_.665
	.asciz	"setAutoresizingMask:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.666
_OBJC_SELECTOR_REFERENCES_.666:
	.quad	l_OBJC_METH_VAR_NAME_.665

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.667:              ; @OBJC_METH_VAR_NAME_.667
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.668
_OBJC_SELECTOR_REFERENCES_.668:
	.quad	l_OBJC_METH_VAR_NAME_.667

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.669:              ; @OBJC_METH_VAR_NAME_.669
	.asciz	"colorWithRed:green:blue:alpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.670
_OBJC_SELECTOR_REFERENCES_.670:
	.quad	l_OBJC_METH_VAR_NAME_.669

	.section	__TEXT,__cstring,cstring_literals
l_.str.672:                             ; @.str.672
	.asciz	"[touchguard] window created: class=TouchGuardWindow level=%.0f bounds=%.0fx%.0f geometryChanged=%d blockerClass=TouchGuardBlockWindow fillClass=TouchGuardFillView level=%.0f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.673
l__unnamed_cfstring_.673:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.672
	.quad	173                             ; 0xad

	.section	__TEXT,__cstring,cstring_literals
l_.str.675:                             ; @.str.675
	.asciz	"window: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.676
l__unnamed_cfstring_.676:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.675
	.quad	10                              ; 0xa

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.677"
_OBJC_CLASSLIST_REFERENCES_$_.677:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.678:              ; @OBJC_METH_VAR_NAME_.678
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.679
_OBJC_SELECTOR_REFERENCES_.679:
	.quad	l_OBJC_METH_VAR_NAME_.678

	.section	__TEXT,__cstring,cstring_literals
l_.str.681:                             ; @.str.681
	.asciz	"windowSceneManager"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.682
l__unnamed_cfstring_.682:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.681
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.683:              ; @OBJC_METH_VAR_NAME_.683
	.asciz	"performSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.684
_OBJC_SELECTOR_REFERENCES_.684:
	.quad	l_OBJC_METH_VAR_NAME_.683

	.section	__TEXT,__cstring,cstring_literals
l_.str.686:                             ; @.str.686
	.asciz	"activeDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.687
l__unnamed_cfstring_.687:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.686
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.689:                             ; @.str.689
	.asciz	"embeddedDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.690
l__unnamed_cfstring_.690:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.689
	.quad	26                              ; 0x1a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.691
__unnamed_array_storage.691:
	.quad	l__unnamed_cfstring_.687
	.quad	l__unnamed_cfstring_.690

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.691

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.692"
_OBJC_CLASSLIST_REFERENCES_$_.692:
	.quad	_OBJC_CLASS_$_UIWindowScene

	.section	__TEXT,__cstring,cstring_literals
l_.str.694:                             ; @.str.694
	.asciz	"SBWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.695
l__unnamed_cfstring_.695:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.694
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.696:              ; @OBJC_METH_VAR_NAME_.696
	.asciz	"connectedScenes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.697
_OBJC_SELECTOR_REFERENCES_.697:
	.quad	l_OBJC_METH_VAR_NAME_.696

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.698:              ; @OBJC_METH_VAR_NAME_.698
	.asciz	"activationState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.699
_OBJC_SELECTOR_REFERENCES_.699:
	.quad	l_OBJC_METH_VAR_NAME_.698

	.section	__TEXT,__cstring,cstring_literals
l_.str.701:                             ; @.str.701
	.asciz	"[touchguard] FAILSAFE: %@ -> blocking window disabled (pass-through)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.702
l__unnamed_cfstring_.702:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.701
	.quad	68                              ; 0x44

	.section	__TEXT,__cstring,cstring_literals
l_.str.704:                             ; @.str.704
	.asciz	"[touchguard] window shown: class=TouchGuardWindow level=%.0f passive=%d (filled blockers level=%.0f)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.705
l__unnamed_cfstring_.705:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.704
	.quad	100                             ; 0x64

	.section	__TEXT,__cstring,cstring_literals
l_.str.707:                             ; @.str.707
	.asciz	"[touchguard] window hidden (complete pass-through)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.708
l__unnamed_cfstring_.708:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.707
	.quad	50                              ; 0x32

	.section	__TEXT,__cstring,cstring_literals
l_.str.710:                             ; @.str.710
	.asciz	"blockers: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.711
l__unnamed_cfstring_.711:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.710
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.713:                             ; @.str.713
	.asciz	"[touchguard] blocker update exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.714
l__unnamed_cfstring_.714:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.713
	.quad	41                              ; 0x29

	.section	__TEXT,__cstring,cstring_literals
l_.str.716:                             ; @.str.716
	.asciz	"window show/hide: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.717
l__unnamed_cfstring_.717:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.716
	.quad	20                              ; 0x14

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.718:              ; @OBJC_METH_VAR_NAME_.718
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.719
_OBJC_SELECTOR_REFERENCES_.719:
	.quad	l_OBJC_METH_VAR_NAME_.718

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.720"
_OBJC_CLASSLIST_REFERENCES_$_.720:
	.quad	_OBJC_CLASS_$_TouchGuardBlockWindow

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.721"
_OBJC_CLASSLIST_REFERENCES_$_.721:
	.quad	_OBJC_CLASS_$_NSException

	.section	__TEXT,__cstring,cstring_literals
l_.str.723:                             ; @.str.723
	.asciz	"TouchGuardBlocker"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.724
l__unnamed_cfstring_.724:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.723
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.726:                             ; @.str.726
	.asciz	"blocker window could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.727
l__unnamed_cfstring_.727:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.726
	.quad	35                              ; 0x23

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.728:              ; @OBJC_METH_VAR_NAME_.728
	.asciz	"raise:format:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.729
_OBJC_SELECTOR_REFERENCES_.729:
	.quad	l_OBJC_METH_VAR_NAME_.728

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.730"
_OBJC_CLASSLIST_REFERENCES_$_.730:
	.quad	_OBJC_CLASS_$_TouchGuardFillView

	.section	__TEXT,__cstring,cstring_literals
l_.str.732:                             ; @.str.732
	.asciz	"fill view could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.733
l__unnamed_cfstring_.733:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.732
	.quad	30                              ; 0x1e

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.734:              ; @OBJC_METH_VAR_NAME_.734
	.asciz	"setAlpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.735
_OBJC_SELECTOR_REFERENCES_.735:
	.quad	l_OBJC_METH_VAR_NAME_.734

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.736"
_OBJC_CLASSLIST_REFERENCES_$_.736:
	.quad	_OBJC_CLASS_$_CAShapeLayer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.737:              ; @OBJC_METH_VAR_NAME_.737
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.738
_OBJC_SELECTOR_REFERENCES_.738:
	.quad	l_OBJC_METH_VAR_NAME_.737

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.739:              ; @OBJC_METH_VAR_NAME_.739
	.asciz	"CGColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.740
_OBJC_SELECTOR_REFERENCES_.740:
	.quad	l_OBJC_METH_VAR_NAME_.739

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.741:              ; @OBJC_METH_VAR_NAME_.741
	.asciz	"setFillColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.742
_OBJC_SELECTOR_REFERENCES_.742:
	.quad	l_OBJC_METH_VAR_NAME_.741

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.743:              ; @OBJC_METH_VAR_NAME_.743
	.asciz	"addSublayer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.744
_OBJC_SELECTOR_REFERENCES_.744:
	.quad	l_OBJC_METH_VAR_NAME_.743

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.745"
_OBJC_CLASSLIST_REFERENCES_$_.745:
	.quad	_OBJC_CLASS_$_CATransaction

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.746:              ; @OBJC_METH_VAR_NAME_.746
	.asciz	"begin"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.747
_OBJC_SELECTOR_REFERENCES_.747:
	.quad	l_OBJC_METH_VAR_NAME_.746

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.748:              ; @OBJC_METH_VAR_NAME_.748
	.asciz	"setDisableActions:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.749
_OBJC_SELECTOR_REFERENCES_.749:
	.quad	l_OBJC_METH_VAR_NAME_.748

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.750:              ; @OBJC_METH_VAR_NAME_.750
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.751
_OBJC_SELECTOR_REFERENCES_.751:
	.quad	l_OBJC_METH_VAR_NAME_.750

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.752"
_OBJC_CLASSLIST_REFERENCES_$_.752:
	.quad	_OBJC_CLASS_$_UIBezierPath

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.753:              ; @OBJC_METH_VAR_NAME_.753
	.asciz	"bezierPathWithOvalInRect:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.754
_OBJC_SELECTOR_REFERENCES_.754:
	.quad	l_OBJC_METH_VAR_NAME_.753

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.755:              ; @OBJC_METH_VAR_NAME_.755
	.asciz	"CGPath"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.756
_OBJC_SELECTOR_REFERENCES_.756:
	.quad	l_OBJC_METH_VAR_NAME_.755

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.757:              ; @OBJC_METH_VAR_NAME_.757
	.asciz	"setPath:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.758
_OBJC_SELECTOR_REFERENCES_.758:
	.quad	l_OBJC_METH_VAR_NAME_.757

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.759:              ; @OBJC_METH_VAR_NAME_.759
	.asciz	"setStrokeColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.760
_OBJC_SELECTOR_REFERENCES_.760:
	.quad	l_OBJC_METH_VAR_NAME_.759

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.761:              ; @OBJC_METH_VAR_NAME_.761
	.asciz	"setLineWidth:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.762
_OBJC_SELECTOR_REFERENCES_.762:
	.quad	l_OBJC_METH_VAR_NAME_.761

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.763:              ; @OBJC_METH_VAR_NAME_.763
	.asciz	"commit"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.764
_OBJC_SELECTOR_REFERENCES_.764:
	.quad	l_OBJC_METH_VAR_NAME_.763

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.765:              ; @OBJC_METH_VAR_NAME_.765
	.asciz	"flush"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.766
_OBJC_SELECTOR_REFERENCES_.766:
	.quad	l_OBJC_METH_VAR_NAME_.765

	.section	__TEXT,__cstring,cstring_literals
l_.str.768:                             ; @.str.768
	.asciz	"filled blockers: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.769
l__unnamed_cfstring_.769:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.768
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.771:                             ; @.str.771
	.asciz	"[touchguard] filled blocker setup failed -> pass-through: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.772
l__unnamed_cfstring_.772:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.771
	.quad	60                              ; 0x3c

	.section	__TEXT,__cstring,cstring_literals
l_.str.774:                             ; @.str.774
	.asciz	"TouchGuard timer could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.775
l__unnamed_cfstring_.775:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.774
	.quad	37                              ; 0x25

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.777
___block_literal_global.777:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tg_start_timer_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.779:                             ; @.str.779
	.asciz	"[touchguard] script capture deadline reached (auto-stop)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.780
l__unnamed_cfstring_.780:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.779
	.quad	56                              ; 0x38

	.section	__TEXT,__cstring,cstring_literals
l_.str.782:                             ; @.str.782
	.asciz	"[touchguard] recording deadline reached (auto-stop)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.783
l__unnamed_cfstring_.783:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.782
	.quad	51                              ; 0x33

	.section	__TEXT,__cstring,cstring_literals
l_.str.785:                             ; @.str.785
	.asciz	"timer: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.786
l__unnamed_cfstring_.786:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.785
	.quad	9                               ; 0x9

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.788
___block_literal_global.788:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tg_schedule_rings_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.790:                             ; @.str.790
	.asciz	"rings: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.791
l__unnamed_cfstring_.791:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.790
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.793:                             ; @.str.793
	.asciz	"[touchguard] ring update exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.794
l__unnamed_cfstring_.794:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.793
	.quad	38                              ; 0x26

	.section	__TEXT,__cstring,cstring_literals
l_.str.796:                             ; @.str.796
	.asciz	"debug rings: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.797
l__unnamed_cfstring_.797:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.796
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.799:                             ; @.str.799
	.asciz	"[touchguard] debug rings disabled after error: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.800
l__unnamed_cfstring_.800:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.799
	.quad	49                              ; 0x31

	.section	__TEXT,__cstring,cstring_literals
l_.str.802:                             ; @.str.802
	.asciz	"UIApplication"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.803
l__unnamed_cfstring_.803:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.802
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.804:                             ; @.str.804
	.asciz	"UIApplication"

l_.str.805:                             ; @.str.805
	.asciz	"sendEvent:"

l_.str.807:                             ; @.str.807
	.asciz	"[touchguard] sendEvent hook unavailable (UIApplication/sendEvent: not found)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.808
l__unnamed_cfstring_.808:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.807
	.quad	76                              ; 0x4c

	.section	__TEXT,__cstring,cstring_literals
l_.str.809:                             ; @.str.809
	.asciz	"class_getInstanceMethod"

l_.str.810:                             ; @.str.810
	.asciz	"method_getImplementation"

l_.str.812:                             ; @.str.812
	.asciz	"[touchguard] sendEvent hook unavailable (no original IMP)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.813
l__unnamed_cfstring_.813:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.812
	.quad	57                              ; 0x39

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.814:              ; @OBJC_METH_VAR_NAME_.814
	.asciz	"sendEvent:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.815
_OBJC_SELECTOR_REFERENCES_.815:
	.quad	l_OBJC_METH_VAR_NAME_.814

	.section	__TEXT,__cstring,cstring_literals
l_.str.817:                             ; @.str.817
	.asciz	"[touchguard] sendEvent hook install failed (MSHookMessageEx returned no original)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.818
l__unnamed_cfstring_.818:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.817
	.quad	81                              ; 0x51

	.section	__TEXT,__cstring,cstring_literals
l_.str.820:                             ; @.str.820
	.asciz	"sendEvent hook install did not replace the method IMP (see [HOOK] log)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.821
l__unnamed_cfstring_.821:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.820
	.quad	70                              ; 0x46

	.section	__TEXT,__cstring,cstring_literals
l_.str.823:                             ; @.str.823
	.asciz	"[touchguard] sendEvent hook install failed: method IMP unchanged (orig=0x%llx cur=0x%llx) - see [HOOK] log"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.824
l__unnamed_cfstring_.824:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.823
	.quad	106                             ; 0x6a

	.section	__TEXT,__cstring,cstring_literals
l_.str.826:                             ; @.str.826
	.asciz	"[touchguard] SpringBoard UIApplication sendEvent: observation hook installed (orig=0x%llx gate=0x%llx)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.827
l__unnamed_cfstring_.827:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.826
	.quad	102                             ; 0x66

	.section	__TEXT,__cstring,cstring_literals
l_.str.828:                             ; @.str.828
	.asciz	"class_replaceMethod"

l_.str.829:                             ; @.str.829
	.asciz	"v24@0:8@16"

l_.str.831:                             ; @.str.831
	.asciz	"sendEvent hook could not be enabled (class_replaceMethod verification failed)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.832
l__unnamed_cfstring_.832:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.831
	.quad	77                              ; 0x4d

	.section	__TEXT,__cstring,cstring_literals
l_.str.834:                             ; @.str.834
	.asciz	"[touchguard] sendEvent hook enable failed: prev=0x%llx cur=0x%llx target=0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.835
l__unnamed_cfstring_.835:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.834
	.quad	79                              ; 0x4f

	.section	__TEXT,__cstring,cstring_literals
l_.str.837:                             ; @.str.837
	.asciz	"[touchguard] sendEvent observation enabled for recording (events are swallowed until stop)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.838
l__unnamed_cfstring_.838:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.837
	.quad	90                              ; 0x5a

	.section	__TEXT,__cstring,cstring_literals
l_.str.840:                             ; @.str.840
	.asciz	"[touchguard] sendEvent hook disable verification failed: prev=0x%llx cur=0x%llx orig=0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.841
l__unnamed_cfstring_.841:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.840
	.quad	91                              ; 0x5b

	.section	__TEXT,__cstring,cstring_literals
l_.str.843:                             ; @.str.843
	.asciz	"[touchguard] sendEvent observation disabled (original IMP restored)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.844
l__unnamed_cfstring_.844:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.843
	.quad	67                              ; 0x43

	.section	__TEXT,__cstring,cstring_literals
l_.str.846:                             ; @.str.846
	.asciz	"sendEvent hook: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.847
l__unnamed_cfstring_.847:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.846
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.849:                             ; @.str.849
	.asciz	"[touchguard] sendEvent hook error: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.850
l__unnamed_cfstring_.850:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.849
	.quad	37                              ; 0x25

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.851:              ; @OBJC_METH_VAR_NAME_.851
	.asciz	"type"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.852
_OBJC_SELECTOR_REFERENCES_.852:
	.quad	l_OBJC_METH_VAR_NAME_.851

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.853:              ; @OBJC_METH_VAR_NAME_.853
	.asciz	"allTouches"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.854
_OBJC_SELECTOR_REFERENCES_.854:
	.quad	l_OBJC_METH_VAR_NAME_.853

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.855:              ; @OBJC_METH_VAR_NAME_.855
	.asciz	"allObjects"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.856
_OBJC_SELECTOR_REFERENCES_.856:
	.quad	l_OBJC_METH_VAR_NAME_.855

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.857:              ; @OBJC_METH_VAR_NAME_.857
	.asciz	"phase"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.858
_OBJC_SELECTOR_REFERENCES_.858:
	.quad	l_OBJC_METH_VAR_NAME_.857

	.section	__TEXT,__cstring,cstring_literals
l_.str.860:                             ; @.str.860
	.asciz	"hit-test/touch handler failure (failures=%d)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.861
l__unnamed_cfstring_.861:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.860
	.quad	44                              ; 0x2c

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.862:              ; @OBJC_METH_VAR_NAME_.862
	.asciz	"dataWithJSONObject:options:error:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.863
_OBJC_SELECTOR_REFERENCES_.863:
	.quad	l_OBJC_METH_VAR_NAME_.862

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.864:              ; @OBJC_METH_VAR_NAME_.864
	.asciz	"initWithData:encoding:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.865
_OBJC_SELECTOR_REFERENCES_.865:
	.quad	l_OBJC_METH_VAR_NAME_.864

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
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.866"
_OBJC_CLASSLIST_REFERENCES_$_.866:
	.quad	_OBJC_CLASS_$_UIDevice

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.867:              ; @OBJC_METH_VAR_NAME_.867
	.asciz	"currentDevice"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.868
_OBJC_SELECTOR_REFERENCES_.868:
	.quad	l_OBJC_METH_VAR_NAME_.867

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.869:              ; @OBJC_METH_VAR_NAME_.869
	.asciz	"beginGeneratingDeviceOrientationNotifications"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.870
_OBJC_SELECTOR_REFERENCES_.870:
	.quad	l_OBJC_METH_VAR_NAME_.869

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.871:              ; @OBJC_METH_VAR_NAME_.871
	.asciz	"orientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.872
_OBJC_SELECTOR_REFERENCES_.872:
	.quad	l_OBJC_METH_VAR_NAME_.871

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.873:              ; @OBJC_METH_VAR_NAME_.873
	.asciz	"statusBarOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.874
_OBJC_SELECTOR_REFERENCES_.874:
	.quad	l_OBJC_METH_VAR_NAME_.873

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.875:              ; @OBJC_METH_VAR_NAME_.875
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.876
_OBJC_SELECTOR_REFERENCES_.876:
	.quad	l_OBJC_METH_VAR_NAME_.875

	.section	__TEXT,__cstring,cstring_literals
l_.str.878:                             ; @.str.878
	.asciz	"FBSOrientationObserver"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.879
l__unnamed_cfstring_.879:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.878
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.880:              ; @OBJC_METH_VAR_NAME_.880
	.asciz	"interfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.881
_OBJC_SELECTOR_REFERENCES_.881:
	.quad	l_OBJC_METH_VAR_NAME_.880

	.section	__TEXT,__cstring,cstring_literals
l_.str.883:                             ; @.str.883
	.asciz	"last"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.884
l__unnamed_cfstring_.884:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.883
	.quad	4                               ; 0x4

.zerofill __DATA,__bss,_gLastPrefEnabled,1,0 ; @gLastPrefEnabled
	.section	__TEXT,__cstring,cstring_literals
l_.str.886:                             ; @.str.886
	.asciz	"[touchguard] failsafe cleared by settings change"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.887
l__unnamed_cfstring_.887:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.886
	.quad	48                              ; 0x30

	.section	__TEXT,__cstring,cstring_literals
l_.str.889:                             ; @.str.889
	.asciz	"prefs handler: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.890
l__unnamed_cfstring_.890:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.889
	.quad	17                              ; 0x11

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_TouchGuardWindow
	.quad	_OBJC_CLASS_$_TouchGuardBlockWindow
	.quad	_OBJC_CLASS_$_TouchGuardFillView
	.quad	_OBJC_CLASS_$_TouchGuardRootView

	.section	__DATA,__rl_ctors,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_tweak_name
	.quad	_touchguard_ctor
	.section	__TEXT,__literal16,16byte_literals
	.p2align	2, 0x0                          ; @switch.table.tg_refresh_geometry.893
l_switch.table.tg_refresh_geometry.893:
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
	.asciz	"TouchGuardBlockWindow"
l_rl_sn_1:
	.asciz	"UIWindow"
l_rl_cn_2:
	.asciz	"TouchGuardFillView"
l_rl_sn_2:
	.asciz	"UIView"
l_rl_cn_3:
	.asciz	"TouchGuardRootView"
l_rl_sn_3:
	.asciz	"UIView"
	.section	__DATA,__rl_classes,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_cn_0
	.quad	l_rl_sn_0
	.quad	_OBJC_CLASS_$_TouchGuardWindow
	.quad	l_rl_cn_1
	.quad	l_rl_sn_1
	.quad	_OBJC_CLASS_$_TouchGuardBlockWindow
	.quad	l_rl_cn_2
	.quad	l_rl_sn_2
	.quad	_OBJC_CLASS_$_TouchGuardFillView
	.quad	l_rl_cn_3
	.quad	l_rl_sn_3
	.quad	_OBJC_CLASS_$_TouchGuardRootView
.subsections_via_symbols
