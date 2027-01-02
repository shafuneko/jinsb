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
	tbz	x16, #62, Ltmp2628
	brk	#0xc471
Ltmp2628:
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
Ltmp2629:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2629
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
	adrp	x0, l__unnamed_cfstring_.607@PAGE
Lloh15:
	add	x0, x0, l__unnamed_cfstring_.607@PAGEOFF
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
Ltmp2630:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2630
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
Ltmp2631:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2631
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
	tbz	x16, #62, Ltmp2632
	brk	#0xc471
Ltmp2632:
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
Ltmp2633:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2633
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
	tbz	x16, #62, Ltmp2634
	brk	#0xc471
Ltmp2634:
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
Ltmp2635:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2635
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
	tbz	x16, #62, Ltmp2636
	brk	#0xc471
Ltmp2636:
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
Ltmp2637:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2637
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
	tbz	x16, #62, Ltmp2638
	brk	#0xc471
Ltmp2638:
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
Ltmp2639:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2639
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
Ltmp2640:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2640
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
	tbz	x16, #62, Ltmp2641
	brk	#0xc471
Ltmp2641:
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
Ltmp2642:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2642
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
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.608@PAGE
Lloh56:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.608@PAGEOFF]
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
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.500@PAGE
Lloh58:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.500@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.502@PAGE
Lloh62:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.502@PAGEOFF]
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
	adrp	x24, l__unnamed_cfstring_.611@PAGE
Lloh68:
	add	x24, x24, l__unnamed_cfstring_.611@PAGEOFF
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
Ltmp2643:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2643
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
Ltmp2644:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2644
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
	adrp	x0, l__unnamed_cfstring_.625@PAGE
Lloh179:
	add	x0, x0, l__unnamed_cfstring_.625@PAGEOFF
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
	adrp	x1, l__unnamed_cfstring_.630@PAGE
Lloh239:
	add	x1, x1, l__unnamed_cfstring_.630@PAGEOFF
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.572@PAGE
Lloh243:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.572@PAGEOFF]
Ltmp188:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp189:
; %bb.27:
	cbz	x0, LBB13_74
; %bb.28:
Lloh244:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.635@PAGE
Lloh245:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.635@PAGEOFF]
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
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.636@PAGE
Lloh247:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.636@PAGEOFF]
Lloh248:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.638@PAGE
Lloh249:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.638@PAGEOFF]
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
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.500@PAGE
Lloh251:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.500@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.502@PAGE
Lloh253:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.502@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.497@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.504@PAGE
	movi.2d	v0, #0000000000000000
	fcsel	d8, d8, d0, ne
	fcsel	d9, d9, d0, ne
LBB13_37:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB13_38 Depth 2
	mov	x25, #0                         ; =0x0
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.497@PAGEOFF]
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.504@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.497@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.504@PAGE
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
	adrp	x1, l__unnamed_cfstring_.463@PAGE
Lloh273:
	add	x1, x1, l__unnamed_cfstring_.463@PAGEOFF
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.572@PAGE
Lloh277:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.572@PAGEOFF]
Ltmp265:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp266:
; %bb.88:
	cbz	x0, LBB13_100
; %bb.89:
Lloh278:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.635@PAGE
Lloh279:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.635@PAGEOFF]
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
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.636@PAGE
Lloh281:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.636@PAGEOFF]
Lloh282:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.638@PAGE
Lloh283:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.638@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.497@PAGE
Lloh287:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.497@PAGEOFF]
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
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.500@PAGE
Lloh291:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.500@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.502@PAGE
Lloh295:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.502@PAGEOFF]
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
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.499@PAGE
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.504@PAGE
Lloh299:
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.504@PAGEOFF]
Lloh300:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.642@PAGE
Lloh301:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.642@PAGEOFF]
	str	x8, [sp, #72]                   ; 8-byte Folded Spill
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.499@PAGEOFF]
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
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.499@PAGE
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.504@PAGE
Lloh339:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.504@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.642@PAGE
Lloh347:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.642@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.642@PAGE
Lloh355:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.642@PAGEOFF]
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
	adrp	x2, l__unnamed_cfstring_.633@PAGE
Lloh377:
	add	x2, x2, l__unnamed_cfstring_.633@PAGEOFF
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
Ltmp2645:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2645
Lttbase11:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tg_window_ensure
lCPI14_0:
	.quad	0x3fb1eb851eb851ec              ; double 0.070000000000000007
lCPI14_1:
	.quad	0x3fb70a3d70a3d70a              ; double 0.089999999999999996
lCPI14_2:
	.quad	0x3fe999999999999a              ; double 0.80000000000000004
lCPI14_3:
	.quad	0x3fe3333333333333              ; double 0.59999999999999998
lCPI14_4:
	.quad	0x408f400000000000              ; double 1000
lCPI14_5:
	.quad	0x3fb999999999999a              ; double 0.10000000000000001
lCPI14_6:
	.quad	0x3fe199999999999a              ; double 0.55000000000000004
lCPI14_7:
	.quad	0x3fee666666666666              ; double 0.94999999999999996
lCPI14_8:
	.quad	0x3fc70a3d70a3d70a              ; double 0.17999999999999999
lCPI14_9:
	.quad	0x3f947ae147ae147b              ; double 0.02
lCPI14_10:
	.quad	0x3fceb851eb851eb8              ; double 0.23999999999999999
lCPI14_11:
	.quad	0x3f847ae147ae147b              ; double 0.01
lCPI14_12:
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
	sub	sp, sp, #176
	stp	d9, d8, [sp, #64]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #80]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #96]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #112]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #128]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #144]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #160]            ; 16-byte Folded Spill
	add	x29, sp, #160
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
	adrp	x9, l__unnamed_cfstring_.516@PAGE
Lloh389:
	add	x9, x9, l__unnamed_cfstring_.516@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
LBB14_3:
	mov	w21, #0                         ; =0x0
	b	LBB14_80
LBB14_4:
	mov	w21, #1                         ; =0x1
	b	LBB14_80
LBB14_5:
Ltmp463:
	bl	_tg_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp464:
; %bb.6:
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.643@PAGE
	adrp	x23, _OBJC_SELECTOR_REFERENCES_@PAGE
	adrp	x22, _OBJC_SELECTOR_REFERENCES_.650@PAGE
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
	cbz	x0, LBB14_10
; %bb.7:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.643@PAGEOFF]
Ltmp466:
	bl	_objc_alloc
Ltmp467:
; %bb.8:
Lloh390:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.645@PAGE
Lloh391:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.645@PAGEOFF]
Ltmp468:
	ldr	x2, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp469:
; %bb.9:
	mov	x20, x0
	cbnz	x0, LBB14_15
LBB14_10:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.643@PAGEOFF]
Ltmp471:
	bl	_objc_alloc
Ltmp472:
; %bb.11:
	mov	x19, x0
Lloh392:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.646@PAGE
Lloh393:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.646@PAGEOFF]
Lloh394:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.648@PAGE
Lloh395:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.648@PAGEOFF]
Ltmp473:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp474:
; %bb.12:
	mov	x21, x0
	ldr	x1, [x23, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp475:
	bl	_objc_msgSend
Ltmp476:
; %bb.13:
	ldr	x1, [x22, _OBJC_SELECTOR_REFERENCES_.650@PAGEOFF]
Ltmp477:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp478:
; %bb.14:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
	cbz	x20, LBB14_78
LBB14_15:
Lloh396:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGE
Lloh397:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGEOFF]
Lloh398:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.656@PAGE
Lloh399:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.656@PAGEOFF]
Ltmp480:
	str	x1, [sp, #48]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp481:
; %bb.16:
	mov	x19, x0
Lloh400:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.658@PAGE
Lloh401:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.658@PAGEOFF]
Ltmp482:
	mov	x0, x20
	mov	x1, x26
	mov	x2, x19
	bl	_objc_msgSend
Ltmp483:
; %bb.17:
	mov	x0, x19
	bl	_objc_release
Lloh402:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.660@PAGE
Lloh403:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.660@PAGEOFF]
Ltmp484:
	mov	x0, x20
	mov	x1, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp485:
; %bb.18:
Lloh404:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh405:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh406:
	ldr	d0, [x8]
	fmov	d1, #12.00000000
	fadd	d8, d0, d1
Lloh407:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.662@PAGE
Lloh408:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.662@PAGEOFF]
Ltmp486:
	mov	x0, x20
	mov.16b	v0, v8
	bl	_objc_msgSend
Ltmp487:
; %bb.19:
Lloh409:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.664@PAGE
Lloh410:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.664@PAGEOFF]
Ltmp488:
	mov	x0, x20
	mov	x1, x28
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp489:
; %bb.20:
Lloh411:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.666@PAGE
Lloh412:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.666@PAGEOFF]
Ltmp490:
	mov	x0, x20
	mov	x1, x27
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp491:
; %bb.21:
Lloh413:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.667@PAGE
Lloh414:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.667@PAGEOFF]
Ltmp493:
	bl	_objc_alloc
Ltmp494:
; %bb.22:
	mov	x21, x0
	ldr	x25, [x23, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp495:
	mov	x0, x20
	mov	x1, x25
	bl	_objc_msgSend
Ltmp496:
; %bb.23:
	ldr	x23, [x22, _OBJC_SELECTOR_REFERENCES_.650@PAGEOFF]
Ltmp497:
	mov	x0, x21
	mov	x1, x23
	bl	_objc_msgSend
Ltmp498:
; %bb.24:
	mov	x22, x0
	cmp	x0, #0
	cset	w21, ne
	cbz	x0, LBB14_67
; %bb.25:
Lloh415:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGE
Lloh416:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGEOFF]
Ltmp502:
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp503:
; %bb.26:
Ltmp504:
	mov	x24, x0
	mov	x0, x22
	mov	x1, x26
	mov	x2, x24
	bl	_objc_msgSend
Ltmp505:
; %bb.27:
	mov	x0, x24
	bl	_objc_release
Ltmp506:
	mov	x0, x22
	mov	x1, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp507:
; %bb.28:
Ltmp508:
	mov	x0, x22
	mov	x1, x28
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp509:
; %bb.29:
Lloh417:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.672@PAGE
Lloh418:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.672@PAGEOFF]
Ltmp510:
	mov	x0, x22
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp511:
; %bb.30:
Lloh419:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.674@PAGE
Lloh420:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.674@PAGEOFF]
Ltmp512:
	mov	x0, x20
	mov	x1, x19
	mov	x2, x22
	bl	_objc_msgSend
Ltmp513:
; %bb.31:
	str	x25, [sp, #40]                  ; 8-byte Folded Spill
Lloh421:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.675@PAGE
Lloh422:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.675@PAGEOFF]
Ltmp515:
	bl	_objc_alloc
Ltmp516:
; %bb.32:
Ltmp517:
	mov	x8, #4644337115725824000        ; =0x4074000000000000
	fmov	d2, x8
	mov	x8, #4629700416936869888        ; =0x4040000000000000
	fmov	d3, x8
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x1, x23
	bl	_objc_msgSend
Ltmp518:
; %bb.33:
	mov	x23, x0
Lloh423:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGE
Lloh424:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGEOFF]
Lloh425:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.677@PAGE
Lloh426:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.677@PAGEOFF]
Ltmp519:
Lloh427:
	adrp	x8, lCPI14_0@PAGE
Lloh428:
	ldr	d0, [x8, lCPI14_0@PAGEOFF]
Lloh429:
	adrp	x8, lCPI14_1@PAGE
Lloh430:
	ldr	d2, [x8, lCPI14_1@PAGEOFF]
Lloh431:
	adrp	x8, lCPI14_2@PAGE
Lloh432:
	ldr	d3, [x8, lCPI14_2@PAGEOFF]
	mov	x1, x25
	mov.16b	v1, v0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp520:
; %bb.34:
Ltmp521:
	mov	x24, x0
	mov	x0, x23
	mov	x1, x26
	mov	x2, x24
	bl	_objc_msgSend
Ltmp522:
; %bb.35:
	mov	x0, x24
	bl	_objc_release
Lloh433:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGE
Lloh434:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGEOFF]
Lloh435:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.679@PAGE
Lloh436:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.679@PAGEOFF]
Ltmp523:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp524:
; %bb.36:
	mov	x24, x0
Lloh437:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.681@PAGE
Lloh438:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.681@PAGEOFF]
Ltmp525:
	mov	x0, x23
	mov	x2, x24
	bl	_objc_msgSend
Ltmp526:
; %bb.37:
	mov	x0, x24
	bl	_objc_release
Lloh439:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.682@PAGE
Lloh440:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.682@PAGEOFF]
Lloh441:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.684@PAGE
Lloh442:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.684@PAGEOFF]
Ltmp527:
	fmov	d0, #13.00000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp528:
; %bb.38:
	mov	x24, x0
Lloh443:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.686@PAGE
Lloh444:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.686@PAGEOFF]
Ltmp529:
	mov	x0, x23
	mov	x2, x24
	bl	_objc_msgSend
Ltmp530:
; %bb.39:
	mov	x0, x24
	bl	_objc_release
Lloh445:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.688@PAGE
Lloh446:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.688@PAGEOFF]
Ltmp531:
	mov	x0, x23
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp532:
; %bb.40:
Lloh447:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.690@PAGE
Lloh448:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.690@PAGEOFF]
Ltmp533:
	mov	x0, x23
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp534:
; %bb.41:
Lloh449:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.692@PAGE
Lloh450:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.692@PAGEOFF]
Ltmp535:
	mov	x0, x23
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp536:
; %bb.42:
Lloh451:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.694@PAGE
Lloh452:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.694@PAGEOFF]
Ltmp537:
Lloh453:
	adrp	x8, lCPI14_3@PAGE
Lloh454:
	ldr	d0, [x8, lCPI14_3@PAGEOFF]
	mov	x0, x23
	bl	_objc_msgSend
Ltmp538:
; %bb.43:
Lloh455:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.696@PAGE
Lloh456:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.696@PAGEOFF]
Ltmp539:
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp540:
; %bb.44:
	mov	x24, x0
Lloh457:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.698@PAGE
Lloh458:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.698@PAGEOFF]
Ltmp541:
	fmov	d0, #16.00000000
	bl	_objc_msgSend
Ltmp542:
; %bb.45:
	mov	x0, x24
	bl	_objc_release
Ltmp543:
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp544:
; %bb.46:
	mov	x24, x0
Lloh459:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.700@PAGE
Lloh460:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.700@PAGEOFF]
Ltmp545:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp546:
; %bb.47:
	mov	x0, x24
	bl	_objc_release
Ltmp547:
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp548:
; %bb.48:
	mov	x24, x0
Lloh461:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.702@PAGE
Lloh462:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.702@PAGEOFF]
Ltmp549:
Lloh463:
	adrp	x8, lCPI14_4@PAGE
Lloh464:
	ldr	d0, [x8, lCPI14_4@PAGEOFF]
	bl	_objc_msgSend
Ltmp550:
; %bb.49:
	mov	x0, x24
	bl	_objc_release
Ltmp551:
	mov	x0, x23
	mov	x1, x28
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp552:
; %bb.50:
Ltmp553:
	mov	x0, x23
	mov	x1, x27
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp554:
; %bb.51:
Lloh465:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.707@PAGE
Lloh466:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.707@PAGEOFF]
Ltmp555:
Lloh467:
	adrp	x2, l__unnamed_cfstring_.705@PAGE
Lloh468:
	add	x2, x2, l__unnamed_cfstring_.705@PAGEOFF
	mov	x0, x23
	bl	_objc_msgSend
Ltmp556:
; %bb.52:
Ltmp557:
	mov	x0, x22
	mov	x1, x19
	mov	x2, x23
	bl	_objc_msgSend
Ltmp558:
; %bb.53:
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
	mov	x0, x23
	bl	_objc_retain
	adrp	x8, _gRecordBadge@PAGE
	ldr	x0, [x8, _gRecordBadge@PAGEOFF]
	str	x23, [x8, _gRecordBadge@PAGEOFF]
	bl	_objc_release
Ltmp559:
	mov	x0, x20
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp560:
; %bb.54:
Lloh469:
	adrp	x8, _gBounds@PAGE
Lloh470:
	add	x8, x8, _gBounds@PAGEOFF
	stp	d0, d1, [x8]
	stp	d2, d3, [x8, #16]
Lloh471:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGE
Lloh472:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGEOFF]
Ltmp562:
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp563:
; %bb.55:
	adrp	x9, _gClearColor@PAGE
	ldr	x8, [x9, _gClearColor@PAGEOFF]
	str	x0, [x9, _gClearColor@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh473:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGE
Lloh474:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGEOFF]
Ltmp564:
Lloh475:
	adrp	x8, lCPI14_5@PAGE
Lloh476:
	ldr	d0, [x8, lCPI14_5@PAGEOFF]
Lloh477:
	adrp	x8, lCPI14_6@PAGE
Lloh478:
	ldr	d2, [x8, lCPI14_6@PAGEOFF]
Lloh479:
	adrp	x8, lCPI14_7@PAGE
Lloh480:
	ldr	d1, [x8, lCPI14_7@PAGEOFF]
	mov	x1, x25
	mov.16b	v3, v1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp565:
; %bb.56:
	adrp	x9, _gRingColor@PAGE
	ldr	x8, [x9, _gRingColor@PAGEOFF]
	str	x0, [x9, _gRingColor@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh481:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGE
Lloh482:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGEOFF]
Ltmp566:
Lloh483:
	adrp	x8, lCPI14_8@PAGE
Lloh484:
	ldr	d9, [x8, lCPI14_8@PAGEOFF]
Lloh485:
	adrp	x8, lCPI14_9@PAGE
Lloh486:
	ldr	d3, [x8, lCPI14_9@PAGEOFF]
	fmov	d0, #1.00000000
	mov	x1, x25
	mov.16b	v1, v9
	mov.16b	v2, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp567:
; %bb.57:
	adrp	x9, _gFillColor@PAGE
	ldr	x8, [x9, _gFillColor@PAGEOFF]
	str	x0, [x9, _gFillColor@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh487:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGE
Lloh488:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGEOFF]
Ltmp568:
Lloh489:
	adrp	x8, lCPI14_10@PAGE
Lloh490:
	ldr	d3, [x8, lCPI14_10@PAGEOFF]
	fmov	d0, #1.00000000
	mov	x1, x25
	mov.16b	v1, v9
	mov.16b	v2, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp569:
; %bb.58:
	adrp	x9, _gFillColorDebug@PAGE
	ldr	x8, [x9, _gFillColorDebug@PAGEOFF]
	str	x0, [x9, _gFillColorDebug@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh491:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGE
Lloh492:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGEOFF]
Ltmp570:
Lloh493:
	adrp	x8, lCPI14_11@PAGE
Lloh494:
	ldr	d3, [x8, lCPI14_11@PAGEOFF]
	fmov	d0, #1.00000000
	mov	x1, x25
	mov.16b	v1, v9
	mov.16b	v2, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp571:
; %bb.59:
	adrp	x9, _gFillViewTint@PAGE
	ldr	x8, [x9, _gFillViewTint@PAGEOFF]
	str	x0, [x9, _gFillViewTint@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh495:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGE
Lloh496:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGEOFF]
Ltmp572:
Lloh497:
	adrp	x8, lCPI14_12@PAGE
Lloh498:
	ldr	d3, [x8, lCPI14_12@PAGEOFF]
	fmov	d0, #1.00000000
	mov	x1, x25
	mov.16b	v1, v9
	mov.16b	v2, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp573:
; %bb.60:
	adrp	x9, _gFillViewTintDebug@PAGE
	ldr	x8, [x9, _gFillViewTintDebug@PAGEOFF]
	str	x0, [x9, _gFillViewTintDebug@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Lloh499:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.337@PAGE
Lloh500:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.337@PAGEOFF]
Ltmp574:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp575:
; %bb.61:
	adrp	x9, _gRingLayers@PAGE
	ldr	x8, [x9, _gRingLayers@PAGEOFF]
	str	x0, [x9, _gRingLayers@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Ltmp576:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp577:
; %bb.62:
	adrp	x9, _gBlockWindows@PAGE
	ldr	x8, [x9, _gBlockWindows@PAGEOFF]
	str	x0, [x9, _gBlockWindows@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Ltmp578:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp579:
; %bb.63:
	adrp	x9, _gBlockFills@PAGE
	ldr	x8, [x9, _gBlockFills@PAGEOFF]
	str	x0, [x9, _gBlockFills@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Ltmp580:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp581:
; %bb.64:
	adrp	x9, _gBlockLayers@PAGE
	ldr	x8, [x9, _gBlockLayers@PAGEOFF]
	str	x0, [x9, _gBlockLayers@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh501:
	adrp	x8, _gBlockerShownCount@PAGE
	str	wzr, [x8, _gBlockerShownCount@PAGEOFF]
Lloh502:
	adrp	x8, _gRingBroken@PAGE
	strb	wzr, [x8, _gRingBroken@PAGEOFF]
Lloh503:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh504:
	adrp	x8, _gWindowShown@PAGE
Lloh505:
	adrp	x9, _g_inj_sbpid@GOTPAGE
Lloh506:
	ldr	x9, [x9, _g_inj_sbpid@GOTPAGEOFF]
	strb	wzr, [x8, _gWindowShown@PAGEOFF]
Lloh507:
	ldr	x8, [x9]
	adrp	x9, _gWindowSBpid@PAGE
	str	x8, [x9, _gWindowSBpid@PAGEOFF]
	adrp	x8, _gGeomStampValid@PAGE
	strb	wzr, [x8, _gGeomStampValid@PAGEOFF]
Ltmp583:
	bl	_tg_refresh_geometry
                                        ; kill: def $w0 killed $w0 def $x0
Ltmp584:
; %bb.65:
Lloh508:
	adrp	x8, _gBounds@PAGE+16
Lloh509:
	add	x8, x8, _gBounds@PAGEOFF+16
	ldp	d0, d1, [x8]
Ltmp585:
	str	d8, [sp, #32]
	str	x0, [sp, #24]
	stp	d0, d1, [sp, #8]
	str	d8, [sp]
Lloh510:
	adrp	x0, l__unnamed_cfstring_.710@PAGE
Lloh511:
	add	x0, x0, l__unnamed_cfstring_.710@PAGEOFF
	bl	_rl_log
Ltmp586:
; %bb.66:
	mov	x0, x23
	bl	_objc_release
	b	LBB14_68
LBB14_67:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh512:
	adrp	x9, l__unnamed_cfstring_.670@PAGE
Lloh513:
	add	x9, x9, l__unnamed_cfstring_.670@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
Ltmp499:
	mov	x0, x20
	mov	x1, x27
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp500:
LBB14_68:
	mov	x0, x22
	bl	_objc_release
	b	LBB14_79
LBB14_69:
Ltmp501:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB14_85
; %bb.70:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB14_68
LBB14_71:
Ltmp561:
	b	LBB14_84
LBB14_72:
Ltmp587:
	b	LBB14_84
LBB14_73:
Ltmp465:
	b	LBB14_84
LBB14_74:
Ltmp470:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB14_85
; %bb.75:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB14_10
LBB14_76:
Ltmp479:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB14_85
; %bb.77:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB14_78:
	mov	w21, #0                         ; =0x0
	adrp	x8, _gLastError@PAGE
	ldr	x20, [x8, _gLastError@PAGEOFF]
Lloh514:
	adrp	x9, l__unnamed_cfstring_.653@PAGE
Lloh515:
	add	x9, x9, l__unnamed_cfstring_.653@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
LBB14_79:
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
LBB14_80:
	mov	x0, x21
	ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #96]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #80]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #64]               ; 16-byte Folded Reload
	add	sp, sp, #176
	retab
LBB14_81:
Ltmp492:
	b	LBB14_84
LBB14_82:
Ltmp514:
	b	LBB14_84
LBB14_83:
Ltmp582:
LBB14_84:
	mov	x19, x0
LBB14_85:
	cmp	w1, #1
	b.ne	LBB14_89
; %bb.86:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh516:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh517:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh518:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh519:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp588:
	str	x19, [sp]
Lloh520:
	adrp	x2, l__unnamed_cfstring_.713@PAGE
Lloh521:
	add	x2, x2, l__unnamed_cfstring_.713@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp589:
; %bb.87:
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
	adrp	x8, _gRecordBadge@PAGE
	ldr	x0, [x8, _gRecordBadge@PAGEOFF]
	str	xzr, [x8, _gRecordBadge@PAGEOFF]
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
Lloh522:
	adrp	x8, _gBlockerShownCount@PAGE
	str	wzr, [x8, _gBlockerShownCount@PAGEOFF]
Lloh523:
	adrp	x8, _gWindowShown@PAGE
	strb	wzr, [x8, _gWindowShown@PAGEOFF]
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB14_3
LBB14_88:
Ltmp590:
	mov	x19, x0
	bl	_objc_end_catch
LBB14_89:
	mov	x0, x19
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
	.loh AdrpLdr	Lloh398, Lloh399
	.loh AdrpAdrp	Lloh396, Lloh398
	.loh AdrpLdr	Lloh396, Lloh397
	.loh AdrpLdr	Lloh400, Lloh401
	.loh AdrpLdr	Lloh402, Lloh403
	.loh AdrpLdr	Lloh407, Lloh408
	.loh AdrpLdrGotLdr	Lloh404, Lloh405, Lloh406
	.loh AdrpLdr	Lloh409, Lloh410
	.loh AdrpLdr	Lloh411, Lloh412
	.loh AdrpLdr	Lloh413, Lloh414
	.loh AdrpLdr	Lloh415, Lloh416
	.loh AdrpLdr	Lloh417, Lloh418
	.loh AdrpLdr	Lloh419, Lloh420
	.loh AdrpLdr	Lloh421, Lloh422
	.loh AdrpLdr	Lloh431, Lloh432
	.loh AdrpAdrp	Lloh429, Lloh431
	.loh AdrpLdr	Lloh429, Lloh430
	.loh AdrpAdrp	Lloh427, Lloh429
	.loh AdrpLdr	Lloh427, Lloh428
	.loh AdrpAdrp	Lloh425, Lloh427
	.loh AdrpLdr	Lloh425, Lloh426
	.loh AdrpAdrp	Lloh423, Lloh425
	.loh AdrpLdr	Lloh423, Lloh424
	.loh AdrpLdr	Lloh435, Lloh436
	.loh AdrpAdrp	Lloh433, Lloh435
	.loh AdrpLdr	Lloh433, Lloh434
	.loh AdrpLdr	Lloh437, Lloh438
	.loh AdrpLdr	Lloh441, Lloh442
	.loh AdrpAdrp	Lloh439, Lloh441
	.loh AdrpLdr	Lloh439, Lloh440
	.loh AdrpLdr	Lloh443, Lloh444
	.loh AdrpLdr	Lloh445, Lloh446
	.loh AdrpLdr	Lloh447, Lloh448
	.loh AdrpLdr	Lloh449, Lloh450
	.loh AdrpLdr	Lloh453, Lloh454
	.loh AdrpAdrp	Lloh451, Lloh453
	.loh AdrpLdr	Lloh451, Lloh452
	.loh AdrpLdr	Lloh455, Lloh456
	.loh AdrpLdr	Lloh457, Lloh458
	.loh AdrpLdr	Lloh459, Lloh460
	.loh AdrpLdr	Lloh463, Lloh464
	.loh AdrpAdrp	Lloh461, Lloh463
	.loh AdrpLdr	Lloh461, Lloh462
	.loh AdrpAdd	Lloh467, Lloh468
	.loh AdrpLdr	Lloh465, Lloh466
	.loh AdrpLdr	Lloh471, Lloh472
	.loh AdrpAdd	Lloh469, Lloh470
	.loh AdrpLdr	Lloh479, Lloh480
	.loh AdrpAdrp	Lloh477, Lloh479
	.loh AdrpLdr	Lloh477, Lloh478
	.loh AdrpAdrp	Lloh475, Lloh477
	.loh AdrpLdr	Lloh475, Lloh476
	.loh AdrpAdrp	Lloh473, Lloh475
	.loh AdrpLdr	Lloh473, Lloh474
	.loh AdrpLdr	Lloh485, Lloh486
	.loh AdrpAdrp	Lloh483, Lloh485
	.loh AdrpLdr	Lloh483, Lloh484
	.loh AdrpAdrp	Lloh481, Lloh483
	.loh AdrpLdr	Lloh481, Lloh482
	.loh AdrpLdr	Lloh489, Lloh490
	.loh AdrpAdrp	Lloh487, Lloh489
	.loh AdrpLdr	Lloh487, Lloh488
	.loh AdrpLdr	Lloh493, Lloh494
	.loh AdrpAdrp	Lloh491, Lloh493
	.loh AdrpLdr	Lloh491, Lloh492
	.loh AdrpLdr	Lloh497, Lloh498
	.loh AdrpAdrp	Lloh495, Lloh497
	.loh AdrpLdr	Lloh495, Lloh496
	.loh AdrpLdr	Lloh499, Lloh500
	.loh AdrpLdrGotLdr	Lloh505, Lloh506, Lloh507
	.loh AdrpAdrp	Lloh503, Lloh504
	.loh AdrpAdrp	Lloh502, Lloh503
	.loh AdrpAdrp	Lloh501, Lloh502
	.loh AdrpAdd	Lloh510, Lloh511
	.loh AdrpAdd	Lloh508, Lloh509
	.loh AdrpAdd	Lloh512, Lloh513
	.loh AdrpAdd	Lloh514, Lloh515
	.loh AdrpAdd	Lloh520, Lloh521
	.loh AdrpLdr	Lloh518, Lloh519
	.loh AdrpAdrp	Lloh516, Lloh518
	.loh AdrpLdr	Lloh516, Lloh517
	.loh AdrpAdrp	Lloh522, Lloh523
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
	.uleb128 Ltmp514-Lfunc_begin12          ;     jumps to Ltmp514
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp505-Lfunc_begin12          ; >> Call Site 10 <<
	.uleb128 Ltmp506-Ltmp505                ;   Call between Ltmp505 and Ltmp506
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp506-Lfunc_begin12          ; >> Call Site 11 <<
	.uleb128 Ltmp513-Ltmp506                ;   Call between Ltmp506 and Ltmp513
	.uleb128 Ltmp514-Lfunc_begin12          ;     jumps to Ltmp514
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp515-Lfunc_begin12          ; >> Call Site 12 <<
	.uleb128 Ltmp522-Ltmp515                ;   Call between Ltmp515 and Ltmp522
	.uleb128 Ltmp582-Lfunc_begin12          ;     jumps to Ltmp582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp522-Lfunc_begin12          ; >> Call Site 13 <<
	.uleb128 Ltmp523-Ltmp522                ;   Call between Ltmp522 and Ltmp523
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp523-Lfunc_begin12          ; >> Call Site 14 <<
	.uleb128 Ltmp526-Ltmp523                ;   Call between Ltmp523 and Ltmp526
	.uleb128 Ltmp582-Lfunc_begin12          ;     jumps to Ltmp582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp526-Lfunc_begin12          ; >> Call Site 15 <<
	.uleb128 Ltmp527-Ltmp526                ;   Call between Ltmp526 and Ltmp527
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp527-Lfunc_begin12          ; >> Call Site 16 <<
	.uleb128 Ltmp530-Ltmp527                ;   Call between Ltmp527 and Ltmp530
	.uleb128 Ltmp582-Lfunc_begin12          ;     jumps to Ltmp582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp530-Lfunc_begin12          ; >> Call Site 17 <<
	.uleb128 Ltmp531-Ltmp530                ;   Call between Ltmp530 and Ltmp531
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp531-Lfunc_begin12          ; >> Call Site 18 <<
	.uleb128 Ltmp542-Ltmp531                ;   Call between Ltmp531 and Ltmp542
	.uleb128 Ltmp582-Lfunc_begin12          ;     jumps to Ltmp582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp542-Lfunc_begin12          ; >> Call Site 19 <<
	.uleb128 Ltmp543-Ltmp542                ;   Call between Ltmp542 and Ltmp543
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp543-Lfunc_begin12          ; >> Call Site 20 <<
	.uleb128 Ltmp546-Ltmp543                ;   Call between Ltmp543 and Ltmp546
	.uleb128 Ltmp582-Lfunc_begin12          ;     jumps to Ltmp582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp546-Lfunc_begin12          ; >> Call Site 21 <<
	.uleb128 Ltmp547-Ltmp546                ;   Call between Ltmp546 and Ltmp547
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp547-Lfunc_begin12          ; >> Call Site 22 <<
	.uleb128 Ltmp550-Ltmp547                ;   Call between Ltmp547 and Ltmp550
	.uleb128 Ltmp582-Lfunc_begin12          ;     jumps to Ltmp582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp550-Lfunc_begin12          ; >> Call Site 23 <<
	.uleb128 Ltmp551-Ltmp550                ;   Call between Ltmp550 and Ltmp551
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp551-Lfunc_begin12          ; >> Call Site 24 <<
	.uleb128 Ltmp558-Ltmp551                ;   Call between Ltmp551 and Ltmp558
	.uleb128 Ltmp582-Lfunc_begin12          ;     jumps to Ltmp582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp558-Lfunc_begin12          ; >> Call Site 25 <<
	.uleb128 Ltmp559-Ltmp558                ;   Call between Ltmp558 and Ltmp559
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp559-Lfunc_begin12          ; >> Call Site 26 <<
	.uleb128 Ltmp560-Ltmp559                ;   Call between Ltmp559 and Ltmp560
	.uleb128 Ltmp561-Lfunc_begin12          ;     jumps to Ltmp561
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp562-Lfunc_begin12          ; >> Call Site 27 <<
	.uleb128 Ltmp563-Ltmp562                ;   Call between Ltmp562 and Ltmp563
	.uleb128 Ltmp582-Lfunc_begin12          ;     jumps to Ltmp582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp563-Lfunc_begin12          ; >> Call Site 28 <<
	.uleb128 Ltmp564-Ltmp563                ;   Call between Ltmp563 and Ltmp564
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp564-Lfunc_begin12          ; >> Call Site 29 <<
	.uleb128 Ltmp565-Ltmp564                ;   Call between Ltmp564 and Ltmp565
	.uleb128 Ltmp582-Lfunc_begin12          ;     jumps to Ltmp582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp565-Lfunc_begin12          ; >> Call Site 30 <<
	.uleb128 Ltmp566-Ltmp565                ;   Call between Ltmp565 and Ltmp566
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp566-Lfunc_begin12          ; >> Call Site 31 <<
	.uleb128 Ltmp567-Ltmp566                ;   Call between Ltmp566 and Ltmp567
	.uleb128 Ltmp582-Lfunc_begin12          ;     jumps to Ltmp582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp567-Lfunc_begin12          ; >> Call Site 32 <<
	.uleb128 Ltmp568-Ltmp567                ;   Call between Ltmp567 and Ltmp568
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp568-Lfunc_begin12          ; >> Call Site 33 <<
	.uleb128 Ltmp569-Ltmp568                ;   Call between Ltmp568 and Ltmp569
	.uleb128 Ltmp582-Lfunc_begin12          ;     jumps to Ltmp582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp569-Lfunc_begin12          ; >> Call Site 34 <<
	.uleb128 Ltmp570-Ltmp569                ;   Call between Ltmp569 and Ltmp570
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp570-Lfunc_begin12          ; >> Call Site 35 <<
	.uleb128 Ltmp571-Ltmp570                ;   Call between Ltmp570 and Ltmp571
	.uleb128 Ltmp582-Lfunc_begin12          ;     jumps to Ltmp582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp571-Lfunc_begin12          ; >> Call Site 36 <<
	.uleb128 Ltmp572-Ltmp571                ;   Call between Ltmp571 and Ltmp572
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp572-Lfunc_begin12          ; >> Call Site 37 <<
	.uleb128 Ltmp573-Ltmp572                ;   Call between Ltmp572 and Ltmp573
	.uleb128 Ltmp582-Lfunc_begin12          ;     jumps to Ltmp582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp573-Lfunc_begin12          ; >> Call Site 38 <<
	.uleb128 Ltmp574-Ltmp573                ;   Call between Ltmp573 and Ltmp574
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp574-Lfunc_begin12          ; >> Call Site 39 <<
	.uleb128 Ltmp575-Ltmp574                ;   Call between Ltmp574 and Ltmp575
	.uleb128 Ltmp582-Lfunc_begin12          ;     jumps to Ltmp582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp575-Lfunc_begin12          ; >> Call Site 40 <<
	.uleb128 Ltmp576-Ltmp575                ;   Call between Ltmp575 and Ltmp576
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp576-Lfunc_begin12          ; >> Call Site 41 <<
	.uleb128 Ltmp577-Ltmp576                ;   Call between Ltmp576 and Ltmp577
	.uleb128 Ltmp582-Lfunc_begin12          ;     jumps to Ltmp582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp577-Lfunc_begin12          ; >> Call Site 42 <<
	.uleb128 Ltmp578-Ltmp577                ;   Call between Ltmp577 and Ltmp578
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp578-Lfunc_begin12          ; >> Call Site 43 <<
	.uleb128 Ltmp579-Ltmp578                ;   Call between Ltmp578 and Ltmp579
	.uleb128 Ltmp582-Lfunc_begin12          ;     jumps to Ltmp582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp579-Lfunc_begin12          ; >> Call Site 44 <<
	.uleb128 Ltmp580-Ltmp579                ;   Call between Ltmp579 and Ltmp580
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp580-Lfunc_begin12          ; >> Call Site 45 <<
	.uleb128 Ltmp581-Ltmp580                ;   Call between Ltmp580 and Ltmp581
	.uleb128 Ltmp582-Lfunc_begin12          ;     jumps to Ltmp582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp581-Lfunc_begin12          ; >> Call Site 46 <<
	.uleb128 Ltmp583-Ltmp581                ;   Call between Ltmp581 and Ltmp583
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp583-Lfunc_begin12          ; >> Call Site 47 <<
	.uleb128 Ltmp586-Ltmp583                ;   Call between Ltmp583 and Ltmp586
	.uleb128 Ltmp587-Lfunc_begin12          ;     jumps to Ltmp587
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp586-Lfunc_begin12          ; >> Call Site 48 <<
	.uleb128 Ltmp499-Ltmp586                ;   Call between Ltmp586 and Ltmp499
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp499-Lfunc_begin12          ; >> Call Site 49 <<
	.uleb128 Ltmp500-Ltmp499                ;   Call between Ltmp499 and Ltmp500
	.uleb128 Ltmp501-Lfunc_begin12          ;     jumps to Ltmp501
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp500-Lfunc_begin12          ; >> Call Site 50 <<
	.uleb128 Ltmp588-Ltmp500                ;   Call between Ltmp500 and Ltmp588
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp588-Lfunc_begin12          ; >> Call Site 51 <<
	.uleb128 Ltmp589-Ltmp588                ;   Call between Ltmp588 and Ltmp589
	.uleb128 Ltmp590-Lfunc_begin12          ;     jumps to Ltmp590
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp589-Lfunc_begin12          ; >> Call Site 52 <<
	.uleb128 Lfunc_end12-Ltmp589            ;   Call between Ltmp589 and Lfunc_end12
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
Ltmp2646:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2646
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
Lloh524:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.506@PAGE
Lloh525:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.506@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh526:
	adrp	x20, _gLock@PAGE
Lloh527:
	add	x20, x20, _gLock@PAGEOFF
	mov	x0, x20
	bl	_pthread_mutex_lock
Lloh528:
	adrp	x8, _gState@PAGE+2376
Lloh529:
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
Lloh530:
	adrp	x8, l__unnamed_cfstring_.71@PAGE
Lloh531:
	add	x8, x8, l__unnamed_cfstring_.71@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
	str	x8, [sp]
Lloh532:
	adrp	x0, l__unnamed_cfstring_.739@PAGE
Lloh533:
	add	x0, x0, l__unnamed_cfstring_.739@PAGEOFF
	bl	_rl_log
LBB15_2:
Lloh534:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh535:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh536:
	ldr	w8, [x8]
Lloh537:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh538:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh539:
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
	adrp	x8, _gRecordBadge@PAGE
	ldr	x0, [x8, _gRecordBadge@PAGEOFF]
	str	xzr, [x8, _gRecordBadge@PAGEOFF]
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
Lloh540:
	adrp	x8, _gBlockerShownCount@PAGE
	str	wzr, [x8, _gBlockerShownCount@PAGEOFF]
Lloh541:
	adrp	x8, _gWindowShown@PAGE
	strb	wzr, [x8, _gWindowShown@PAGEOFF]
Lloh542:
	adrp	x8, _gRingBroken@PAGE
	strb	wzr, [x8, _gRingBroken@PAGEOFF]
Lloh543:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh544:
	adrp	x8, _gWindowSBpid@PAGE
	str	xzr, [x8, _gWindowSBpid@PAGEOFF]
Lloh545:
	adrp	x8, _gSendEventActive@PAGE
Lloh546:
	add	x8, x8, _gSendEventActive@PAGEOFF
	stlr	wzr, [x8]
Lloh547:
	adrp	x8, _gSendEventInstalled@PAGE
	strb	wzr, [x8, _gSendEventInstalled@PAGEOFF]
Lloh548:
	adrp	x8, _gSendEventConfirmed@PAGE
	strb	wzr, [x8, _gSendEventConfirmed@PAGEOFF]
Lloh549:
	adrp	x8, _gSendEventAppClass@PAGE
	str	xzr, [x8, _gSendEventAppClass@PAGEOFF]
Lloh550:
	adrp	x8, _gSendEventSelRemote@PAGE
	str	xzr, [x8, _gSendEventSelRemote@PAGEOFF]
Lloh551:
	adrp	x8, _gSendEventOrigIMP@PAGE
	str	xzr, [x8, _gSendEventOrigIMP@PAGEOFF]
Lloh552:
	adrp	x8, _gSendEventHookIMP@PAGE
	str	xzr, [x8, _gSendEventHookIMP@PAGEOFF]
Lloh553:
	adrp	x8, _gSendEventOrigFn@PAGE
	str	xzr, [x8, _gSendEventOrigFn@PAGEOFF]
	b	LBB15_7
LBB15_4:
Ltmp591:
	mov	w0, #0                          ; =0x0
	bl	_tg_window_show
Ltmp592:
LBB15_5:
	adrp	x8, _gSendEventInstalled@PAGE
	ldrb	w8, [x8, _gSendEventInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB15_7
; %bb.6:
Ltmp594:
	mov	w0, #0                          ; =0x0
	bl	_tg_send_event_set_active
Ltmp595:
LBB15_7:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2647
	brk	#0xc471
Ltmp2647:
	b	_objc_release
LBB15_8:
Ltmp596:
	cmp	w1, #1
	b.ne	LBB15_12
; %bb.9:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB15_7
LBB15_10:
Ltmp593:
	cmp	w1, #1
	b.ne	LBB15_12
; %bb.11:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB15_5
LBB15_12:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh528, Lloh529
	.loh AdrpAdd	Lloh526, Lloh527
	.loh AdrpLdr	Lloh524, Lloh525
	.loh AdrpAdd	Lloh532, Lloh533
	.loh AdrpAdd	Lloh530, Lloh531
	.loh AdrpLdrGotLdr	Lloh537, Lloh538, Lloh539
	.loh AdrpLdrGotLdr	Lloh534, Lloh535, Lloh536
	.loh AdrpAdrp	Lloh552, Lloh553
	.loh AdrpAdrp	Lloh551, Lloh552
	.loh AdrpAdrp	Lloh550, Lloh551
	.loh AdrpAdrp	Lloh549, Lloh550
	.loh AdrpAdrp	Lloh548, Lloh549
	.loh AdrpAdrp	Lloh547, Lloh548
	.loh AdrpAdd	Lloh545, Lloh546
	.loh AdrpAdrp	Lloh544, Lloh545
	.loh AdrpAdrp	Lloh543, Lloh544
	.loh AdrpAdrp	Lloh542, Lloh543
	.loh AdrpAdrp	Lloh541, Lloh542
	.loh AdrpAdrp	Lloh540, Lloh541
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
	.uleb128 Ltmp591-Lfunc_begin13          ;   Call between Lfunc_begin13 and Ltmp591
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp591-Lfunc_begin13          ; >> Call Site 2 <<
	.uleb128 Ltmp592-Ltmp591                ;   Call between Ltmp591 and Ltmp592
	.uleb128 Ltmp593-Lfunc_begin13          ;     jumps to Ltmp593
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp594-Lfunc_begin13          ; >> Call Site 3 <<
	.uleb128 Ltmp595-Ltmp594                ;   Call between Ltmp594 and Ltmp595
	.uleb128 Ltmp596-Lfunc_begin13          ;     jumps to Ltmp596
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp595-Lfunc_begin13          ; >> Call Site 4 <<
	.uleb128 Lfunc_end13-Ltmp595            ;   Call between Ltmp595 and Lfunc_end13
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
Ltmp2648:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2648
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
	b.eq	LBB16_17
; %bb.1:
	cbz	w8, LBB16_9
; %bb.2:
Ltmp605:
Lloh554:
	adrp	x0, _gLock@PAGE
Lloh555:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp606:
; %bb.3:
Lloh556:
	adrp	x8, _gState@PAGE+2376
Lloh557:
	ldr	w22, [x8, _gState@PAGEOFF+2376]
Ltmp607:
Lloh558:
	adrp	x0, _gLock@PAGE
Lloh559:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp608:
; %bb.4:
	cmp	w22, #2
	cset	w2, eq
	ldr	x0, [x21, _gWin@PAGEOFF]
Lloh560:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.664@PAGE
Lloh561:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.664@PAGEOFF]
Ltmp610:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp611:
; %bb.5:
	cmp	w22, #2
	cset	w2, eq
	ldr	x0, [x20, _gRoot@PAGEOFF]
Ltmp612:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp613:
; %bb.6:
	adrp	x19, _gWindowShown@PAGE
	ldrb	w8, [x19, _gWindowShown@PAGEOFF]
	tbnz	w8, #0, LBB16_15
; %bb.7:
	ldr	x0, [x21, _gWin@PAGEOFF]
Lloh562:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.666@PAGE
Lloh563:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.666@PAGEOFF]
Ltmp614:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp615:
; %bb.8:
	cmp	w22, #2
	cset	w8, ne
	mov	w9, #1                          ; =0x1
	strb	w9, [x19, _gWindowShown@PAGEOFF]
Lloh564:
	adrp	x9, _UIWindowLevelAlert@GOTPAGE
Lloh565:
	ldr	x9, [x9, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh566:
	ldr	d0, [x9]
	fmov	d1, #12.00000000
	fadd	d0, d0, d1
Ltmp616:
	str	d0, [sp, #16]
	str	x8, [sp, #8]
	str	d0, [sp]
Lloh567:
	adrp	x0, l__unnamed_cfstring_.742@PAGE
Lloh568:
	add	x0, x0, l__unnamed_cfstring_.742@PAGEOFF
	bl	_rl_log
Ltmp617:
	b	LBB16_15
LBB16_9:
	adrp	x19, _gWindowShown@PAGE
	ldrb	w8, [x19, _gWindowShown@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB16_13
; %bb.10:
Lloh569:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.666@PAGE
Lloh570:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.666@PAGEOFF]
Ltmp597:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp598:
; %bb.11:
	strb	wzr, [x19, _gWindowShown@PAGEOFF]
Ltmp599:
Lloh571:
	adrp	x0, l__unnamed_cfstring_.745@PAGE
Lloh572:
	add	x0, x0, l__unnamed_cfstring_.745@PAGEOFF
	bl	_rl_log
Ltmp600:
; %bb.12:
	ldr	x0, [x21, _gWin@PAGEOFF]
LBB16_13:
Lloh573:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.664@PAGE
Lloh574:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.664@PAGEOFF]
Ltmp601:
	mov	x1, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp602:
; %bb.14:
	ldr	x0, [x20, _gRoot@PAGEOFF]
Ltmp603:
	mov	x1, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp604:
LBB16_15:
Ltmp619:
	bl	_tg_update_blockers_now
Ltmp620:
LBB16_16:
Ltmp627:
	bl	_tg_sync_record_badge
Ltmp628:
LBB16_17:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #80
	retab
LBB16_18:
Ltmp621:
	mov	x20, x1
	mov	x19, x0
	cmp	w20, #1
	b.ne	LBB16_27
; %bb.19:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh575:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh576:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh577:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh578:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp622:
	str	x19, [sp]
Lloh579:
	adrp	x2, l__unnamed_cfstring_.748@PAGE
Lloh580:
	add	x2, x2, l__unnamed_cfstring_.748@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp623:
; %bb.20:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp624:
	str	x19, [sp]
Lloh581:
	adrp	x0, l__unnamed_cfstring_.751@PAGE
Lloh582:
	add	x0, x0, l__unnamed_cfstring_.751@PAGEOFF
	bl	_rl_log
Ltmp625:
; %bb.21:
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB16_16
LBB16_22:
Ltmp626:
	mov	x20, x1
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB16_27
LBB16_23:
Ltmp609:
	b	LBB16_26
LBB16_24:
Ltmp618:
	b	LBB16_26
LBB16_25:
Ltmp629:
LBB16_26:
	mov	x20, x1
	mov	x19, x0
LBB16_27:
	cmp	w20, #1
	b.ne	LBB16_36
; %bb.28:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh583:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh584:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh585:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh586:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp630:
	str	x20, [sp]
Lloh587:
	adrp	x2, l__unnamed_cfstring_.754@PAGE
Lloh588:
	add	x2, x2, l__unnamed_cfstring_.754@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp631:
; %bb.29:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh589:
	adrp	x8, _gWindowShown@PAGE
	strb	wzr, [x8, _gWindowShown@PAGEOFF]
Lloh590:
	adrp	x8, _gRecordBadge@PAGE
Lloh591:
	ldr	x0, [x8, _gRecordBadge@PAGEOFF]
	cbz	x0, LBB16_31
; %bb.30:
	mov	w21, #1                         ; =0x1
Lloh592:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.666@PAGE
Lloh593:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.666@PAGEOFF]
Ltmp633:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp634:
LBB16_31:
	mov	x0, x20
	bl	_objc_release
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2649
	brk	#0xc471
Ltmp2649:
	b	_objc_end_catch
LBB16_32:
Ltmp635:
	mov	x19, x0
	cmp	w1, w21
	b.ne	LBB16_35
; %bb.33:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB16_31
LBB16_34:
Ltmp632:
	mov	x19, x0
LBB16_35:
	bl	_objc_end_catch
LBB16_36:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh554, Lloh555
	.loh AdrpAdd	Lloh558, Lloh559
	.loh AdrpLdr	Lloh556, Lloh557
	.loh AdrpLdr	Lloh560, Lloh561
	.loh AdrpLdr	Lloh562, Lloh563
	.loh AdrpAdd	Lloh567, Lloh568
	.loh AdrpLdrGotLdr	Lloh564, Lloh565, Lloh566
	.loh AdrpLdr	Lloh569, Lloh570
	.loh AdrpAdd	Lloh571, Lloh572
	.loh AdrpLdr	Lloh573, Lloh574
	.loh AdrpAdd	Lloh579, Lloh580
	.loh AdrpLdr	Lloh577, Lloh578
	.loh AdrpAdrp	Lloh575, Lloh577
	.loh AdrpLdr	Lloh575, Lloh576
	.loh AdrpAdd	Lloh581, Lloh582
	.loh AdrpAdd	Lloh587, Lloh588
	.loh AdrpLdr	Lloh585, Lloh586
	.loh AdrpAdrp	Lloh583, Lloh585
	.loh AdrpLdr	Lloh583, Lloh584
	.loh AdrpLdr	Lloh590, Lloh591
	.loh AdrpAdrp	Lloh589, Lloh590
	.loh AdrpLdr	Lloh592, Lloh593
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
	.uleb128 Ltmp605-Lfunc_begin14          ; >> Call Site 1 <<
	.uleb128 Ltmp608-Ltmp605                ;   Call between Ltmp605 and Ltmp608
	.uleb128 Ltmp609-Lfunc_begin14          ;     jumps to Ltmp609
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp610-Lfunc_begin14          ; >> Call Site 2 <<
	.uleb128 Ltmp617-Ltmp610                ;   Call between Ltmp610 and Ltmp617
	.uleb128 Ltmp618-Lfunc_begin14          ;     jumps to Ltmp618
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp597-Lfunc_begin14          ; >> Call Site 3 <<
	.uleb128 Ltmp604-Ltmp597                ;   Call between Ltmp597 and Ltmp604
	.uleb128 Ltmp629-Lfunc_begin14          ;     jumps to Ltmp629
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp619-Lfunc_begin14          ; >> Call Site 4 <<
	.uleb128 Ltmp620-Ltmp619                ;   Call between Ltmp619 and Ltmp620
	.uleb128 Ltmp621-Lfunc_begin14          ;     jumps to Ltmp621
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp627-Lfunc_begin14          ; >> Call Site 5 <<
	.uleb128 Ltmp628-Ltmp627                ;   Call between Ltmp627 and Ltmp628
	.uleb128 Ltmp629-Lfunc_begin14          ;     jumps to Ltmp629
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp628-Lfunc_begin14          ; >> Call Site 6 <<
	.uleb128 Ltmp622-Ltmp628                ;   Call between Ltmp628 and Ltmp622
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp622-Lfunc_begin14          ; >> Call Site 7 <<
	.uleb128 Ltmp623-Ltmp622                ;   Call between Ltmp622 and Ltmp623
	.uleb128 Ltmp626-Lfunc_begin14          ;     jumps to Ltmp626
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp623-Lfunc_begin14          ; >> Call Site 8 <<
	.uleb128 Ltmp624-Ltmp623                ;   Call between Ltmp623 and Ltmp624
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp624-Lfunc_begin14          ; >> Call Site 9 <<
	.uleb128 Ltmp625-Ltmp624                ;   Call between Ltmp624 and Ltmp625
	.uleb128 Ltmp626-Lfunc_begin14          ;     jumps to Ltmp626
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp625-Lfunc_begin14          ; >> Call Site 10 <<
	.uleb128 Ltmp630-Ltmp625                ;   Call between Ltmp625 and Ltmp630
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp630-Lfunc_begin14          ; >> Call Site 11 <<
	.uleb128 Ltmp631-Ltmp630                ;   Call between Ltmp630 and Ltmp631
	.uleb128 Ltmp632-Lfunc_begin14          ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp631-Lfunc_begin14          ; >> Call Site 12 <<
	.uleb128 Ltmp633-Ltmp631                ;   Call between Ltmp631 and Ltmp633
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp633-Lfunc_begin14          ; >> Call Site 13 <<
	.uleb128 Ltmp634-Ltmp633                ;   Call between Ltmp633 and Ltmp634
	.uleb128 Ltmp635-Lfunc_begin14          ;     jumps to Ltmp635
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp634-Lfunc_begin14          ; >> Call Site 14 <<
	.uleb128 Lfunc_end14-Ltmp634            ;   Call between Ltmp634 and Lfunc_end14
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
Ltmp2650:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2650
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
Lloh594:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh595:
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
Lloh596:
	adrp	x0, ___block_literal_global.817@PAGE
Lloh597:
	add	x0, x0, ___block_literal_global.817@PAGEOFF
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
Lloh598:
	adrp	x9, l__unnamed_cfstring_.815@PAGE
Lloh599:
	add	x9, x9, l__unnamed_cfstring_.815@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
LBB17_5:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2651
	brk	#0xc471
Ltmp2651:
	b	_objc_release
	.loh AdrpLdrGot	Lloh594, Lloh595
	.loh AdrpAdd	Lloh596, Lloh597
	.loh AdrpAdd	Lloh598, Lloh599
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
Lloh600:
	adrp	x0, ___block_literal_global.828@PAGE
Lloh601:
	add	x0, x0, ___block_literal_global.828@PAGEOFF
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
	tbz	x16, #62, Ltmp2652
	brk	#0xc471
Ltmp2652:
	b	_objc_release
	.loh AdrpAdd	Lloh600, Lloh601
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
Lloh602:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh603:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh604:
	ldr	w8, [x8]
Lloh605:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh606:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh607:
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
Lloh608:
	adrp	x8, _gSendEventActive@PAGE
Lloh609:
	add	x8, x8, _gSendEventActive@PAGEOFF
	stlr	wzr, [x8]
	strb	wzr, [x22, _gSendEventInstalled@PAGEOFF]
Lloh610:
	adrp	x8, _gSendEventConfirmed@PAGE
	strb	wzr, [x8, _gSendEventConfirmed@PAGEOFF]
Lloh611:
	adrp	x8, _gSendEventAppClass@PAGE
	str	xzr, [x8, _gSendEventAppClass@PAGEOFF]
Lloh612:
	adrp	x8, _gSendEventSelRemote@PAGE
	str	xzr, [x8, _gSendEventSelRemote@PAGEOFF]
Lloh613:
	adrp	x8, _gSendEventOrigIMP@PAGE
	str	xzr, [x8, _gSendEventOrigIMP@PAGEOFF]
Lloh614:
	adrp	x8, _gSendEventHookIMP@PAGE
	str	xzr, [x8, _gSendEventHookIMP@PAGEOFF]
Lloh615:
	adrp	x8, _gSendEventOrigFn@PAGE
	str	xzr, [x8, _gSendEventOrigFn@PAGEOFF]
	b	LBB19_53
LBB19_5:
	ldrb	w8, [x22, _gSendEventInstalled@PAGEOFF]
	cbz	w0, LBB19_13
; %bb.6:
	tbz	w8, #0, LBB19_21
LBB19_7:
Lloh616:
	adrp	x22, _gSendEventActive@PAGE
Lloh617:
	add	x22, x22, _gSendEventActive@PAGEOFF
	mov	w8, #1                          ; =0x1
	stlr	w8, [x22]
Lloh618:
	adrp	x8, _gSendEventHookIMP@PAGE
Lloh619:
	ldr	x21, [x8, _gSendEventHookIMP@PAGEOFF]
	adrp	x20, _gSendEventAppClass@PAGE
	ldr	x19, [x20, _gSendEventAppClass@PAGEOFF]
	adrp	x23, _gSendEventSelRemote@PAGE
	ldr	x24, [x23, _gSendEventSelRemote@PAGEOFF]
Ltmp683:
Lloh620:
	adrp	x0, l_.str.869@PAGE
Lloh621:
	add	x0, x0, l_.str.869@PAGEOFF
	bl	_rl_cstr
Ltmp684:
; %bb.8:
Ltmp685:
	stp	x21, x0, [sp, #16]
	stp	x19, x24, [sp]
Lloh622:
	adrp	x0, l_.str.868@PAGE
Lloh623:
	add	x0, x0, l_.str.868@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp686:
; %bb.9:
	mov	x19, x0
	ldr	x8, [x20, _gSendEventAppClass@PAGEOFF]
	ldr	x9, [x23, _gSendEventSelRemote@PAGEOFF]
Ltmp688:
	stp	x8, x9, [sp]
Lloh624:
	adrp	x0, l_.str.849@PAGE
Lloh625:
	add	x0, x0, l_.str.849@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp689:
; %bb.10:
	cbz	x0, LBB19_33
; %bb.11:
Ltmp691:
	str	x0, [sp]
Lloh626:
	adrp	x0, l_.str.850@PAGE
Lloh627:
	add	x0, x0, l_.str.850@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp692:
; %bb.12:
	mov	x20, x0
	b	LBB19_34
LBB19_13:
Lloh628:
	adrp	x9, _gSendEventActive@PAGE
Lloh629:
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
Ltmp636:
Lloh630:
	adrp	x0, l_.str.869@PAGE
Lloh631:
	add	x0, x0, l_.str.869@PAGEOFF
	bl	_rl_cstr
Ltmp637:
; %bb.15:
Ltmp638:
	stp	x24, x0, [sp, #16]
	stp	x19, x23, [sp]
Lloh632:
	adrp	x0, l_.str.868@PAGE
Lloh633:
	add	x0, x0, l_.str.868@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp639:
; %bb.16:
	mov	x19, x0
	ldr	x8, [x21, _gSendEventAppClass@PAGEOFF]
	ldr	x9, [x22, _gSendEventSelRemote@PAGEOFF]
Ltmp641:
	stp	x8, x9, [sp]
Lloh634:
	adrp	x0, l_.str.849@PAGE
Lloh635:
	add	x0, x0, l_.str.849@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp642:
; %bb.17:
	cbz	x0, LBB19_19
; %bb.18:
Ltmp644:
	str	x0, [sp]
Lloh636:
	adrp	x0, l_.str.850@PAGE
Lloh637:
	add	x0, x0, l_.str.850@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp645:
LBB19_19:
	ldr	x8, [x20, _gSendEventOrigIMP@PAGEOFF]
	cmp	x0, x8
	cset	w9, eq
	adrp	x10, _gSendEventConfirmed@PAGE
	strb	w9, [x10, _gSendEventConfirmed@PAGEOFF]
	b.ne	LBB19_32
; %bb.20:
Ltmp648:
Lloh638:
	adrp	x0, l__unnamed_cfstring_.884@PAGE
Lloh639:
	add	x0, x0, l__unnamed_cfstring_.884@PAGEOFF
	bl	_rl_log
Ltmp649:
	b	LBB19_53
LBB19_21:
Ltmp651:
Lloh640:
	adrp	x0, l__unnamed_cfstring_.843@PAGE
Lloh641:
	add	x0, x0, l__unnamed_cfstring_.843@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp652:
; %bb.22:
Ltmp654:
	mov	x20, x0
Lloh642:
	adrp	x0, l_.str.844@PAGE
Lloh643:
	add	x0, x0, l_.str.844@PAGEOFF
	bl	_rl_class
Ltmp655:
; %bb.23:
Ltmp657:
	mov	x19, x0
Lloh644:
	adrp	x0, l_.str.845@PAGE
Lloh645:
	add	x0, x0, l_.str.845@PAGEOFF
	bl	_rl_sel
Ltmp658:
; %bb.24:
	cbz	x20, LBB19_31
; %bb.25:
	cbz	x19, LBB19_31
; %bb.26:
	mov	x21, x0
	cbz	x0, LBB19_31
; %bb.27:
Lloh646:
	adrp	x8, _gSendEventAppClass@PAGE
	str	x19, [x8, _gSendEventAppClass@PAGEOFF]
Lloh647:
	adrp	x8, _gSendEventSelRemote@PAGE
	str	x21, [x8, _gSendEventSelRemote@PAGEOFF]
Ltmp662:
	stp	x19, x21, [sp]
Lloh648:
	adrp	x0, l_.str.849@PAGE
Lloh649:
	add	x0, x0, l_.str.849@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp663:
; %bb.28:
	cbz	x0, LBB19_37
; %bb.29:
Ltmp664:
	str	x0, [sp]
Lloh650:
	adrp	x0, l_.str.850@PAGE
Lloh651:
	add	x0, x0, l_.str.850@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp665:
; %bb.30:
	adrp	x8, _gSendEventOrigIMP@PAGE
	str	x0, [x8, _gSendEventOrigIMP@PAGEOFF]
	b	LBB19_38
LBB19_31:
Ltmp659:
Lloh652:
	adrp	x0, l__unnamed_cfstring_.848@PAGE
Lloh653:
	add	x0, x0, l__unnamed_cfstring_.848@PAGEOFF
	bl	_rl_log
Ltmp660:
	b	LBB19_53
LBB19_32:
Ltmp646:
	stp	x0, x8, [sp, #8]
	str	x19, [sp]
Lloh654:
	adrp	x0, l__unnamed_cfstring_.881@PAGE
Lloh655:
	add	x0, x0, l__unnamed_cfstring_.881@PAGEOFF
	bl	_rl_log
Ltmp647:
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
Ltmp695:
Lloh656:
	adrp	x0, l__unnamed_cfstring_.878@PAGE
Lloh657:
	add	x0, x0, l__unnamed_cfstring_.878@PAGEOFF
	bl	_rl_log
Ltmp696:
	b	LBB19_53
LBB19_36:
	stlr	wzr, [x22]
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh658:
	adrp	x9, l__unnamed_cfstring_.872@PAGE
Lloh659:
	add	x9, x9, l__unnamed_cfstring_.872@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
Ltmp693:
	stp	x20, x21, [sp, #8]
	str	x19, [sp]
Lloh660:
	adrp	x0, l__unnamed_cfstring_.875@PAGE
Lloh661:
	add	x0, x0, l__unnamed_cfstring_.875@PAGEOFF
	bl	_rl_log
Ltmp694:
	b	LBB19_53
LBB19_37:
Lloh662:
	adrp	x8, _gSendEventOrigIMP@PAGE
Lloh663:
	ldr	x0, [x8, _gSendEventOrigIMP@PAGEOFF]
LBB19_38:
	cbz	x0, LBB19_48
; %bb.39:
	str	xzr, [sp, #40]
Lloh664:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.855@PAGE
Lloh665:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.855@PAGEOFF]
Ltmp666:
	adrp	x16, _tg_send_event_hook@PAGE
	add	x16, x16, _tg_send_event_hook@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #40
	mov	x0, x20
	bl	_MSHookMessageEx
Ltmp667:
; %bb.40:
	ldr	x8, [sp, #40]
	cbz	x8, LBB19_49
; %bb.41:
	adrp	x9, _gSendEventOrigFn@PAGE
	str	x8, [x9, _gSendEventOrigFn@PAGEOFF]
Ltmp668:
	stp	x19, x21, [sp]
Lloh666:
	adrp	x0, l_.str.849@PAGE
Lloh667:
	add	x0, x0, l_.str.849@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp669:
; %bb.42:
	adrp	x19, _gSendEventHookIMP@PAGE
	cbz	x0, LBB19_50
; %bb.43:
Ltmp670:
	str	x0, [sp]
Lloh668:
	adrp	x0, l_.str.850@PAGE
Lloh669:
	add	x0, x0, l_.str.850@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp671:
; %bb.44:
	str	x0, [x19, _gSendEventHookIMP@PAGEOFF]
	cbz	x0, LBB19_51
; %bb.45:
Lloh670:
	adrp	x8, _gSendEventOrigIMP@PAGE
Lloh671:
	ldr	x8, [x8, _gSendEventOrigIMP@PAGEOFF]
	cmp	x0, x8
	b.eq	LBB19_51
; %bb.46:
	mov	w9, #1                          ; =0x1
	strb	w9, [x22, _gSendEventInstalled@PAGEOFF]
Ltmp672:
	stp	x8, x0, [sp]
Lloh672:
	adrp	x0, l__unnamed_cfstring_.867@PAGE
Lloh673:
	add	x0, x0, l__unnamed_cfstring_.867@PAGEOFF
	bl	_rl_log
Ltmp673:
; %bb.47:
	ldrb	w8, [x22, _gSendEventInstalled@PAGEOFF]
	cmp	w8, #1
	b.eq	LBB19_7
	b	LBB19_53
LBB19_48:
Ltmp680:
Lloh674:
	adrp	x0, l__unnamed_cfstring_.853@PAGE
Lloh675:
	add	x0, x0, l__unnamed_cfstring_.853@PAGEOFF
	bl	_rl_log
Ltmp681:
	b	LBB19_53
LBB19_49:
Ltmp677:
Lloh676:
	adrp	x0, l__unnamed_cfstring_.858@PAGE
Lloh677:
	add	x0, x0, l__unnamed_cfstring_.858@PAGEOFF
	bl	_rl_log
Ltmp678:
	b	LBB19_53
LBB19_50:
	str	xzr, [x19, _gSendEventHookIMP@PAGEOFF]
LBB19_51:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh678:
	adrp	x9, l__unnamed_cfstring_.861@PAGE
Lloh679:
	add	x9, x9, l__unnamed_cfstring_.861@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
Lloh680:
	adrp	x8, _gSendEventOrigIMP@PAGE
Lloh681:
	ldr	x8, [x8, _gSendEventOrigIMP@PAGEOFF]
	ldr	x9, [x19, _gSendEventHookIMP@PAGEOFF]
Ltmp674:
	stp	x8, x9, [sp]
Lloh682:
	adrp	x0, l__unnamed_cfstring_.864@PAGE
Lloh683:
	add	x0, x0, l__unnamed_cfstring_.864@PAGEOFF
	bl	_rl_log
Ltmp675:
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
Ltmp679:
	b	LBB19_66
LBB19_55:
Ltmp676:
	b	LBB19_66
LBB19_56:
Ltmp682:
	b	LBB19_66
LBB19_57:
Ltmp643:
	b	LBB19_66
LBB19_58:
Ltmp656:
	b	LBB19_66
LBB19_59:
Ltmp653:
	b	LBB19_66
LBB19_60:
Ltmp690:
	b	LBB19_66
LBB19_61:
Ltmp661:
	b	LBB19_66
LBB19_62:
Ltmp650:
	b	LBB19_66
LBB19_63:
Ltmp697:
	b	LBB19_66
LBB19_64:
Ltmp640:
	b	LBB19_66
LBB19_65:
Ltmp687:
LBB19_66:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB19_71
; %bb.67:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh684:
	adrp	x8, _gSendEventActive@PAGE
Lloh685:
	add	x8, x8, _gSendEventActive@PAGEOFF
	stlr	wzr, [x8]
Lloh686:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh687:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh688:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh689:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp698:
	str	x19, [sp]
Lloh690:
	adrp	x2, l__unnamed_cfstring_.887@PAGE
Lloh691:
	add	x2, x2, l__unnamed_cfstring_.887@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp699:
; %bb.68:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp700:
	str	x19, [sp]
Lloh692:
	adrp	x0, l__unnamed_cfstring_.890@PAGE
Lloh693:
	add	x0, x0, l__unnamed_cfstring_.890@PAGEOFF
	bl	_rl_log
Ltmp701:
; %bb.69:
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB19_53
LBB19_70:
Ltmp702:
	mov	x19, x0
	bl	_objc_end_catch
LBB19_71:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh605, Lloh606, Lloh607
	.loh AdrpLdrGotLdr	Lloh602, Lloh603, Lloh604
	.loh AdrpAdrp	Lloh614, Lloh615
	.loh AdrpAdrp	Lloh613, Lloh614
	.loh AdrpAdrp	Lloh612, Lloh613
	.loh AdrpAdrp	Lloh611, Lloh612
	.loh AdrpAdrp	Lloh610, Lloh611
	.loh AdrpAdd	Lloh608, Lloh609
	.loh AdrpAdd	Lloh620, Lloh621
	.loh AdrpLdr	Lloh618, Lloh619
	.loh AdrpAdd	Lloh616, Lloh617
	.loh AdrpAdd	Lloh622, Lloh623
	.loh AdrpAdd	Lloh624, Lloh625
	.loh AdrpAdd	Lloh626, Lloh627
	.loh AdrpAdd	Lloh628, Lloh629
	.loh AdrpAdd	Lloh630, Lloh631
	.loh AdrpAdd	Lloh632, Lloh633
	.loh AdrpAdd	Lloh634, Lloh635
	.loh AdrpAdd	Lloh636, Lloh637
	.loh AdrpAdd	Lloh638, Lloh639
	.loh AdrpAdd	Lloh640, Lloh641
	.loh AdrpAdd	Lloh642, Lloh643
	.loh AdrpAdd	Lloh644, Lloh645
	.loh AdrpAdd	Lloh648, Lloh649
	.loh AdrpAdrp	Lloh646, Lloh647
	.loh AdrpAdd	Lloh650, Lloh651
	.loh AdrpAdd	Lloh652, Lloh653
	.loh AdrpAdd	Lloh654, Lloh655
	.loh AdrpAdd	Lloh656, Lloh657
	.loh AdrpAdd	Lloh660, Lloh661
	.loh AdrpAdd	Lloh658, Lloh659
	.loh AdrpLdr	Lloh662, Lloh663
	.loh AdrpLdr	Lloh664, Lloh665
	.loh AdrpAdd	Lloh666, Lloh667
	.loh AdrpAdd	Lloh668, Lloh669
	.loh AdrpLdr	Lloh670, Lloh671
	.loh AdrpAdd	Lloh672, Lloh673
	.loh AdrpAdd	Lloh674, Lloh675
	.loh AdrpAdd	Lloh676, Lloh677
	.loh AdrpAdd	Lloh682, Lloh683
	.loh AdrpLdr	Lloh680, Lloh681
	.loh AdrpAdd	Lloh678, Lloh679
	.loh AdrpAdd	Lloh690, Lloh691
	.loh AdrpLdr	Lloh688, Lloh689
	.loh AdrpAdrp	Lloh686, Lloh688
	.loh AdrpLdr	Lloh686, Lloh687
	.loh AdrpAdd	Lloh684, Lloh685
	.loh AdrpAdd	Lloh692, Lloh693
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
	.uleb128 Ltmp683-Lfunc_begin15          ; >> Call Site 1 <<
	.uleb128 Ltmp686-Ltmp683                ;   Call between Ltmp683 and Ltmp686
	.uleb128 Ltmp687-Lfunc_begin15          ;     jumps to Ltmp687
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp688-Lfunc_begin15          ; >> Call Site 2 <<
	.uleb128 Ltmp689-Ltmp688                ;   Call between Ltmp688 and Ltmp689
	.uleb128 Ltmp690-Lfunc_begin15          ;     jumps to Ltmp690
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp691-Lfunc_begin15          ; >> Call Site 3 <<
	.uleb128 Ltmp692-Ltmp691                ;   Call between Ltmp691 and Ltmp692
	.uleb128 Ltmp697-Lfunc_begin15          ;     jumps to Ltmp697
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp636-Lfunc_begin15          ; >> Call Site 4 <<
	.uleb128 Ltmp639-Ltmp636                ;   Call between Ltmp636 and Ltmp639
	.uleb128 Ltmp640-Lfunc_begin15          ;     jumps to Ltmp640
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp641-Lfunc_begin15          ; >> Call Site 5 <<
	.uleb128 Ltmp642-Ltmp641                ;   Call between Ltmp641 and Ltmp642
	.uleb128 Ltmp643-Lfunc_begin15          ;     jumps to Ltmp643
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp644-Lfunc_begin15          ; >> Call Site 6 <<
	.uleb128 Ltmp649-Ltmp644                ;   Call between Ltmp644 and Ltmp649
	.uleb128 Ltmp650-Lfunc_begin15          ;     jumps to Ltmp650
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp651-Lfunc_begin15          ; >> Call Site 7 <<
	.uleb128 Ltmp652-Ltmp651                ;   Call between Ltmp651 and Ltmp652
	.uleb128 Ltmp653-Lfunc_begin15          ;     jumps to Ltmp653
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp654-Lfunc_begin15          ; >> Call Site 8 <<
	.uleb128 Ltmp655-Ltmp654                ;   Call between Ltmp654 and Ltmp655
	.uleb128 Ltmp656-Lfunc_begin15          ;     jumps to Ltmp656
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp657-Lfunc_begin15          ; >> Call Site 9 <<
	.uleb128 Ltmp658-Ltmp657                ;   Call between Ltmp657 and Ltmp658
	.uleb128 Ltmp661-Lfunc_begin15          ;     jumps to Ltmp661
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp662-Lfunc_begin15          ; >> Call Site 10 <<
	.uleb128 Ltmp665-Ltmp662                ;   Call between Ltmp662 and Ltmp665
	.uleb128 Ltmp682-Lfunc_begin15          ;     jumps to Ltmp682
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp659-Lfunc_begin15          ; >> Call Site 11 <<
	.uleb128 Ltmp660-Ltmp659                ;   Call between Ltmp659 and Ltmp660
	.uleb128 Ltmp661-Lfunc_begin15          ;     jumps to Ltmp661
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp646-Lfunc_begin15          ; >> Call Site 12 <<
	.uleb128 Ltmp647-Ltmp646                ;   Call between Ltmp646 and Ltmp647
	.uleb128 Ltmp650-Lfunc_begin15          ;     jumps to Ltmp650
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp695-Lfunc_begin15          ; >> Call Site 13 <<
	.uleb128 Ltmp696-Ltmp695                ;   Call between Ltmp695 and Ltmp696
	.uleb128 Ltmp697-Lfunc_begin15          ;     jumps to Ltmp697
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp696-Lfunc_begin15          ; >> Call Site 14 <<
	.uleb128 Ltmp693-Ltmp696                ;   Call between Ltmp696 and Ltmp693
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp693-Lfunc_begin15          ; >> Call Site 15 <<
	.uleb128 Ltmp694-Ltmp693                ;   Call between Ltmp693 and Ltmp694
	.uleb128 Ltmp697-Lfunc_begin15          ;     jumps to Ltmp697
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp666-Lfunc_begin15          ; >> Call Site 16 <<
	.uleb128 Ltmp667-Ltmp666                ;   Call between Ltmp666 and Ltmp667
	.uleb128 Ltmp679-Lfunc_begin15          ;     jumps to Ltmp679
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp668-Lfunc_begin15          ; >> Call Site 17 <<
	.uleb128 Ltmp673-Ltmp668                ;   Call between Ltmp668 and Ltmp673
	.uleb128 Ltmp676-Lfunc_begin15          ;     jumps to Ltmp676
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp680-Lfunc_begin15          ; >> Call Site 18 <<
	.uleb128 Ltmp681-Ltmp680                ;   Call between Ltmp680 and Ltmp681
	.uleb128 Ltmp682-Lfunc_begin15          ;     jumps to Ltmp682
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp677-Lfunc_begin15          ; >> Call Site 19 <<
	.uleb128 Ltmp678-Ltmp677                ;   Call between Ltmp677 and Ltmp678
	.uleb128 Ltmp679-Lfunc_begin15          ;     jumps to Ltmp679
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp678-Lfunc_begin15          ; >> Call Site 20 <<
	.uleb128 Ltmp674-Ltmp678                ;   Call between Ltmp678 and Ltmp674
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp674-Lfunc_begin15          ; >> Call Site 21 <<
	.uleb128 Ltmp675-Ltmp674                ;   Call between Ltmp674 and Ltmp675
	.uleb128 Ltmp676-Lfunc_begin15          ;     jumps to Ltmp676
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp675-Lfunc_begin15          ; >> Call Site 22 <<
	.uleb128 Ltmp698-Ltmp675                ;   Call between Ltmp675 and Ltmp698
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp698-Lfunc_begin15          ; >> Call Site 23 <<
	.uleb128 Ltmp699-Ltmp698                ;   Call between Ltmp698 and Ltmp699
	.uleb128 Ltmp702-Lfunc_begin15          ;     jumps to Ltmp702
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp699-Lfunc_begin15          ; >> Call Site 24 <<
	.uleb128 Ltmp700-Ltmp699                ;   Call between Ltmp699 and Ltmp700
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp700-Lfunc_begin15          ; >> Call Site 25 <<
	.uleb128 Ltmp701-Ltmp700                ;   Call between Ltmp700 and Ltmp701
	.uleb128 Ltmp702-Lfunc_begin15          ;     jumps to Ltmp702
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp701-Lfunc_begin15          ; >> Call Site 26 <<
	.uleb128 Lfunc_end15-Ltmp701            ;   Call between Ltmp701 and Lfunc_end15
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
Ltmp2653:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2653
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
Ltmp703:
Lloh694:
	adrp	x0, _gLock@PAGE
Lloh695:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp704:
; %bb.1:
	adrp	x8, _gState@PAGE+2380
	ldrb	w8, [x8, _gState@PAGEOFF+2380]
	cmp	w8, #1
	b.ne	LBB20_3
; %bb.2:
Lloh696:
	adrp	x8, _gState@PAGE+2384
Lloh697:
	ldr	w8, [x8, _gState@PAGEOFF+2384]
	ldr	w9, [x19, #40]
	cmp	w8, w9
	cset	w20, eq
	b	LBB20_4
LBB20_3:
	mov	w20, #0                         ; =0x0
LBB20_4:
Ltmp705:
Lloh698:
	adrp	x0, _gLock@PAGE
Lloh699:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp706:
; %bb.5:
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	and	w8, w20, w8
	cmp	w8, #1
	b.ne	LBB20_8
; %bb.6:
	ldr	d0, [x19, #32]
Ltmp707:
	str	d0, [sp]
Lloh700:
	adrp	x0, l__unnamed_cfstring_.52@PAGE
Lloh701:
	add	x0, x0, l__unnamed_cfstring_.52@PAGEOFF
	bl	_rl_log
Ltmp708:
; %bb.7:
Ltmp709:
	mov	w0, #1                          ; =0x1
	bl	_touchguard_stop_recording
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp710:
LBB20_8:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB20_9:
Ltmp711:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB20_14
; %bb.10:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh702:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh703:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh704:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh705:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp712:
	str	x19, [sp]
Lloh706:
	adrp	x2, l__unnamed_cfstring_.55@PAGE
Lloh707:
	add	x2, x2, l__unnamed_cfstring_.55@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp713:
; %bb.11:
Ltmp714:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp715:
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
	tbz	x16, #62, Ltmp2654
	brk	#0xc471
Ltmp2654:
	b	_objc_end_catch
LBB20_13:
Ltmp716:
	mov	x19, x0
	bl	_objc_end_catch
LBB20_14:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh694, Lloh695
	.loh AdrpLdr	Lloh696, Lloh697
	.loh AdrpAdd	Lloh698, Lloh699
	.loh AdrpAdd	Lloh700, Lloh701
	.loh AdrpAdd	Lloh706, Lloh707
	.loh AdrpLdr	Lloh704, Lloh705
	.loh AdrpAdrp	Lloh702, Lloh704
	.loh AdrpLdr	Lloh702, Lloh703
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
	.uleb128 Ltmp703-Lfunc_begin16          ; >> Call Site 1 <<
	.uleb128 Ltmp710-Ltmp703                ;   Call between Ltmp703 and Ltmp710
	.uleb128 Ltmp711-Lfunc_begin16          ;     jumps to Ltmp711
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp710-Lfunc_begin16          ; >> Call Site 2 <<
	.uleb128 Ltmp712-Ltmp710                ;   Call between Ltmp710 and Ltmp712
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp712-Lfunc_begin16          ; >> Call Site 3 <<
	.uleb128 Ltmp715-Ltmp712                ;   Call between Ltmp712 and Ltmp715
	.uleb128 Ltmp716-Lfunc_begin16          ;     jumps to Ltmp716
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp715-Lfunc_begin16          ; >> Call Site 4 <<
	.uleb128 Lfunc_end16-Ltmp715            ;   Call between Ltmp715 and Lfunc_end16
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
Ltmp2655:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2655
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
Lloh708:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh709:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh710:
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB21_11
; %bb.1:
Ltmp717:
	mov	x23, x0
	bl	_tg_check_failures
Ltmp718:
; %bb.2:
Ltmp719:
	bl	_tg_drop_stale_window_if_needed
Ltmp720:
; %bb.3:
Ltmp721:
	mov	w0, #0                          ; =0x0
	bl	_tg_send_event_set_active
Ltmp722:
; %bb.4:
Ltmp724:
Lloh711:
	adrp	x0, _gLock@PAGE
Lloh712:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp725:
; %bb.5:
Lloh713:
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Lloh714:
	adrp	x8, _gState@PAGE+2376
Lloh715:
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
Lloh716:
	adrp	x8, _gState@PAGE+2408
Lloh717:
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
Lloh718:
	adrp	x8, _gPoints@PAGE
Lloh719:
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
Lloh720:
	adrp	x23, l__unnamed_nsdictionary_@PAGE
Lloh721:
	add	x23, x23, l__unnamed_nsdictionary_@PAGEOFF
	b	LBB21_73
LBB21_12:
	str	xzr, [sp, #216]                 ; 8-byte Folded Spill
LBB21_13:
	str	wzr, [x24, _gPointCount@PAGEOFF]
Lloh722:
	adrp	x8, _gState@PAGE+2
Lloh723:
	add	x8, x8, _gState@PAGEOFF+2
	ldur	d8, [x8, #14]
	ldur	d10, [x8, #22]
	ldur	d9, [x8, #30]
	ldrb	w8, [x8]
	str	x8, [sp, #208]                  ; 8-byte Folded Spill
Ltmp727:
Lloh724:
	adrp	x0, _gLock@PAGE
Lloh725:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp728:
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
Ltmp730:
	add	x4, sp, #2704
	mov	x0, x22
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
                                        ; kill: def $w1 killed $w1 killed $x1
	mov.16b	v0, v8
	mov	w3, #16                         ; =0x10
	mov	w5, #16                         ; =0x10
	bl	_tg_cluster_points
Ltmp731:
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
Ltmp733:
	fmov	d2, #6.00000000
	mov.16b	v1, v9
	mov.16b	v3, v10
	bl	_tg_candidate_radius
Ltmp734:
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
Lloh726:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.73@PAGE
Lloh727:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.73@PAGEOFF]
Lloh728:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.75@PAGE
Lloh729:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.75@PAGEOFF]
Ltmp742:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp743:
; %bb.27:
	mov	x23, x0
Lloh730:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh731:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
Ltmp744:
	bl	_objc_msgSend
Ltmp745:
; %bb.28:
Ltmp746:
	mov.16b	v10, v0
	mov	x0, x23
	bl	_objc_release
Ltmp747:
; %bb.29:
Ltmp748:
Lloh732:
	adrp	x0, _gLock@PAGE
Lloh733:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp749:
; %bb.30:
	mov	w8, #40                         ; =0x28
	smull	x2, w21, w8
Lloh734:
	adrp	x27, _gState@PAGE+1584
Lloh735:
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
Ltmp750:
Lloh736:
	adrp	x2, _gState@PAGE+2224
Lloh737:
	add	x2, x2, _gState@PAGEOFF+2224
	add	x0, sp, #2704
	add	x3, x2, #64
	mov	x1, x21
	mov.16b	v0, v9
	mov.16b	v1, v8
	bl	_tg_merge_candidates_locked
Ltmp751:
; %bb.33:
	mov	x20, x0
	adrp	x8, _gState@PAGE+2372
	str	w0, [x8, _gState@PAGEOFF+2372]
LBB21_34:
	adrp	x19, _gState@PAGE+1576
	ldr	w8, [x19, _gState@PAGEOFF+1576]
	str	w8, [sp, #196]                  ; 4-byte Folded Spill
Ltmp752:
Lloh738:
	adrp	x0, _gLock@PAGE
Lloh739:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp753:
; %bb.35:
Ltmp755:
Lloh740:
	adrp	x0, _gLock@PAGE
Lloh741:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp756:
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
Lloh742:
	adrp	x1, _gState@PAGE+40
Lloh743:
	add	x1, x1, _gState@PAGEOFF+40
	add	x0, sp, #1168
	mov	w3, #1536                       ; =0x600
	bl	___memcpy_chk
LBB21_38:
Lloh744:
	adrp	x8, _gState@PAGE+2352
Lloh745:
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
Ltmp736:
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
                                        ; kill: def $w8 killed $w8 killed $x8 def $x8
	stp	x8, x22, [sp]
Lloh746:
	adrp	x0, l__unnamed_cfstring_.94@PAGE
Lloh747:
	add	x0, x0, l__unnamed_cfstring_.94@PAGEOFF
	bl	_rl_log
Ltmp737:
LBB21_42:
Ltmp738:
Lloh748:
	adrp	x0, _gLock@PAGE
Lloh749:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp739:
; %bb.43:
Lloh750:
	adrp	x8, _gState@PAGE+1576
Lloh751:
	add	x8, x8, _gState@PAGEOFF+1576
	ldr	w9, [x8]
	str	w9, [sp, #196]                  ; 4-byte Folded Spill
	ldr	w8, [x8, #776]
	cmp	w23, #0
	csel	w21, w8, w21, ne
Ltmp740:
Lloh752:
	adrp	x0, _gLock@PAGE
Lloh753:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp741:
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
Lloh754:
	adrp	x8, _gState@PAGE+2360
Lloh755:
	add	x8, x8, _gState@PAGEOFF+2360
	ldr	d8, [x8]
	ldp	w28, w23, [x8, #8]
Ltmp757:
Lloh756:
	adrp	x0, _gLock@PAGE
Lloh757:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp758:
; %bb.47:
Ltmp759:
	add	x0, sp, #1168
	mov	x1, x19
	bl	_tg_circles_json
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp760:
; %bb.48:
Ltmp761:
	mov	x24, x0
Lloh758:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh759:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh760:
	adrp	x1, l__unnamed_cfstring_.80@PAGE
Lloh761:
	add	x1, x1, l__unnamed_cfstring_.80@PAGEOFF
	mov	x2, x24
	bl	_prefs_set
Ltmp762:
; %bb.49:
Ltmp763:
	mov	x0, x24
	bl	_objc_release
Ltmp764:
; %bb.50:
Ltmp765:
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
Ltmp766:
; %bb.51:
Ltmp767:
	mov	x24, x0
Lloh762:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh763:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh764:
	adrp	x1, l__unnamed_cfstring_.83@PAGE
Lloh765:
	add	x1, x1, l__unnamed_cfstring_.83@PAGEOFF
	mov	x2, x24
	bl	_prefs_set
Ltmp768:
; %bb.52:
Ltmp769:
	mov	x0, x24
	bl	_objc_release
Ltmp770:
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
Lloh766:
	adrp	x23, l_.str.87@PAGE
Lloh767:
	add	x23, x23, l_.str.87@PAGEOFF
Lloh768:
	adrp	x25, l_.str.88@PAGE
Lloh769:
	add	x25, x25, l_.str.88@PAGEOFF
Lloh770:
	adrp	x28, l__unnamed_cfstring_.86@PAGE
Lloh771:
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
Ltmp771:
	stp	x10, x9, [sp, #48]
	stp	d1, d2, [sp, #32]
	str	q0, [sp, #16]
	stp	x27, x8, [sp]
	mov	x0, x28
	bl	_rl_log
Ltmp772:
	mov	x8, x20
	mov	x9, x27
	b	LBB21_54
LBB21_56:
	fcvtzs	w8, d15
Ltmp774:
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
Lloh772:
	adrp	x0, l__unnamed_cfstring_.91@PAGE
Lloh773:
	add	x0, x0, l__unnamed_cfstring_.91@PAGEOFF
	ldr	x22, [sp, #136]                 ; 8-byte Folded Reload
	stp	x22, x8, [sp, #8]
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
	str	x8, [sp]
	bl	_rl_log
Ltmp775:
	ldr	w25, [sp, #148]                 ; 4-byte Folded Reload
	ldp	w21, w23, [sp, #128]            ; 8-byte Folded Reload
LBB21_57:
Ltmp777:
	mov	w0, #0                          ; =0x0
	bl	_tg_apply_state
Ltmp778:
; %bb.58:
Lloh774:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh775:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
Lloh776:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh777:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh778:
	adrp	x10, l__unnamed_cfstring_.97@PAGE
Lloh779:
	add	x10, x10, l__unnamed_cfstring_.97@PAGEOFF
	stp	x8, x10, [sp, #256]
Lloh780:
	adrp	x8, ___kCFBooleanFalse@GOTPAGE
Lloh781:
	ldr	x8, [x8, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh782:
	adrp	x10, l__unnamed_cfstring_.100@PAGE
Lloh783:
	add	x10, x10, l__unnamed_cfstring_.100@PAGEOFF
	stp	x9, x8, [sp, #328]
	str	x10, [sp, #272]
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh784:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh785:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
Ltmp779:
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp780:
; %bb.59:
	mov	x19, x0
	str	x0, [sp, #344]
Lloh786:
	adrp	x8, l__unnamed_cfstring_.106@PAGE
Lloh787:
	add	x8, x8, l__unnamed_cfstring_.106@PAGEOFF
	str	x8, [sp, #280]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh788:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh789:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
Ltmp781:
	mov	x1, x26
	ldr	x2, [sp, #216]                  ; 8-byte Folded Reload
                                        ; kill: def $w2 killed $w2 killed $x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp782:
; %bb.60:
	mov	x20, x0
	str	x0, [sp, #352]
Lloh790:
	adrp	x8, l__unnamed_cfstring_.111@PAGE
Lloh791:
	add	x8, x8, l__unnamed_cfstring_.111@PAGEOFF
	str	x8, [sp, #288]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp783:
	mov	x1, x26
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp784:
; %bb.61:
	mov	x22, x0
	str	x0, [sp, #360]
Lloh792:
	adrp	x8, l__unnamed_cfstring_.114@PAGE
Lloh793:
	add	x8, x8, l__unnamed_cfstring_.114@PAGEOFF
	str	x8, [sp, #296]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp785:
	mov	x1, x26
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp786:
; %bb.62:
	mov	x21, x0
	str	x0, [sp, #368]
Lloh794:
	adrp	x8, l__unnamed_cfstring_.117@PAGE
Lloh795:
	add	x8, x8, l__unnamed_cfstring_.117@PAGEOFF
	str	x8, [sp, #304]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp787:
	mov	x1, x26
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp788:
; %bb.63:
	mov	x25, x0
	str	x0, [sp, #376]
Lloh796:
	adrp	x8, l__unnamed_cfstring_.120@PAGE
Lloh797:
	add	x8, x8, l__unnamed_cfstring_.120@PAGEOFF
	str	x8, [sp, #312]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp789:
	mov	x1, x26
	ldr	w2, [sp, #196]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp790:
; %bb.64:
	mov	x24, x0
	str	x0, [sp, #384]
Lloh798:
	adrp	x8, l__unnamed_cfstring_.123@PAGE
Lloh799:
	add	x8, x8, l__unnamed_cfstring_.123@PAGEOFF
	str	x8, [sp, #320]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #200]                  ; 8-byte Folded Reload
	fcvtzs	x2, d0
Lloh800:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.125@PAGE
Lloh801:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.125@PAGEOFF]
Ltmp791:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp792:
; %bb.65:
	mov	x26, x0
	str	x0, [sp, #392]
Lloh802:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh803:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh804:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh805:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp793:
	add	x2, sp, #328
	add	x3, sp, #256
	mov	w4, #9                          ; =0x9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp794:
; %bb.66:
Ltmp811:
	mov	x23, x0
	mov	x0, x26
	bl	_objc_release
Ltmp812:
; %bb.67:
Ltmp813:
	mov	x0, x24
	bl	_objc_release
Ltmp814:
; %bb.68:
Ltmp815:
	mov	x0, x25
	bl	_objc_release
Ltmp816:
; %bb.69:
Ltmp817:
	mov	x0, x21
	bl	_objc_release
Ltmp818:
; %bb.70:
Ltmp819:
	mov	x0, x22
	bl	_objc_release
Ltmp820:
; %bb.71:
Ltmp821:
	mov	x0, x20
	bl	_objc_release
Ltmp822:
; %bb.72:
Ltmp823:
	mov	x0, x19
	bl	_objc_release
Ltmp824:
LBB21_73:
	ldur	x8, [x29, #-160]
Lloh806:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh807:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh808:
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
	tbz	x16, #62, Ltmp2656
	brk	#0xc471
Ltmp2656:
	b	_objc_autoreleaseReturnValue
LBB21_75:
	bl	___stack_chk_fail
LBB21_76:
Ltmp732:
	b	LBB21_86
LBB21_77:
Ltmp729:
	b	LBB21_86
LBB21_78:
Ltmp726:
	b	LBB21_86
LBB21_79:
Ltmp754:
	b	LBB21_84
LBB21_80:
Ltmp723:
	mov	x19, x0
	cbnz	w1, LBB21_87
	b	LBB21_98
LBB21_81:
Ltmp776:
	b	LBB21_84
LBB21_82:
Ltmp735:
	b	LBB21_86
LBB21_83:
Ltmp795:
LBB21_84:
	mov	x19, x0
	b	LBB21_87
LBB21_85:
Ltmp773:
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
Lloh809:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh810:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp796:
	str	x19, [sp]
Lloh811:
	adrp	x2, l__unnamed_cfstring_.131@PAGE
Lloh812:
	add	x2, x2, l__unnamed_cfstring_.131@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp797:
; %bb.89:
Ltmp798:
	mov	x21, x0
	bl	_tg_enter_failsafe
Ltmp799:
; %bb.90:
Ltmp800:
	mov	x0, x21
	bl	_objc_release
Ltmp801:
; %bb.91:
Lloh813:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh814:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
Lloh815:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh816:
	ldr	x10, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh817:
	adrp	x9, l__unnamed_cfstring_.71@PAGE
Lloh818:
	add	x9, x9, l__unnamed_cfstring_.71@PAGEOFF
	str	x8, [sp, #224]
	stp	x9, x10, [sp, #232]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp802:
	str	x19, [sp]
Lloh819:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh820:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp803:
; %bb.92:
	mov	x20, x0
	str	x0, [sp, #248]
Lloh821:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh822:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh823:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh824:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp804:
	add	x2, sp, #240
	add	x3, sp, #224
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp805:
; %bb.93:
Ltmp807:
	mov	x23, x0
	mov	x0, x20
	bl	_objc_release
Ltmp808:
; %bb.94:
Ltmp809:
	mov	x0, x19
	bl	_objc_release
Ltmp810:
; %bb.95:
	bl	_objc_end_catch
	b	LBB21_73
LBB21_96:
Ltmp806:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB21_98
LBB21_97:
Ltmp825:
	mov	x19, x0
LBB21_98:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh708, Lloh709, Lloh710
	.loh AdrpAdd	Lloh711, Lloh712
	.loh AdrpAdd	Lloh714, Lloh715
	.loh AdrpAdrp	Lloh713, Lloh714
	.loh AdrpAdd	Lloh716, Lloh717
	.loh AdrpLdr	Lloh718, Lloh719
	.loh AdrpAdd	Lloh720, Lloh721
	.loh AdrpAdd	Lloh724, Lloh725
	.loh AdrpAdd	Lloh722, Lloh723
	.loh AdrpLdr	Lloh728, Lloh729
	.loh AdrpAdrp	Lloh726, Lloh728
	.loh AdrpLdr	Lloh726, Lloh727
	.loh AdrpLdr	Lloh730, Lloh731
	.loh AdrpAdd	Lloh732, Lloh733
	.loh AdrpAdd	Lloh734, Lloh735
	.loh AdrpAdd	Lloh736, Lloh737
	.loh AdrpAdd	Lloh738, Lloh739
	.loh AdrpAdd	Lloh740, Lloh741
	.loh AdrpAdd	Lloh742, Lloh743
	.loh AdrpLdr	Lloh744, Lloh745
	.loh AdrpAdd	Lloh746, Lloh747
	.loh AdrpAdd	Lloh748, Lloh749
	.loh AdrpAdd	Lloh752, Lloh753
	.loh AdrpAdd	Lloh750, Lloh751
	.loh AdrpAdd	Lloh756, Lloh757
	.loh AdrpAdd	Lloh754, Lloh755
	.loh AdrpAdd	Lloh760, Lloh761
	.loh AdrpAdd	Lloh758, Lloh759
	.loh AdrpAdd	Lloh764, Lloh765
	.loh AdrpAdd	Lloh762, Lloh763
	.loh AdrpAdd	Lloh770, Lloh771
	.loh AdrpAdd	Lloh768, Lloh769
	.loh AdrpAdd	Lloh766, Lloh767
	.loh AdrpAdd	Lloh772, Lloh773
	.loh AdrpLdr	Lloh784, Lloh785
	.loh AdrpAdd	Lloh782, Lloh783
	.loh AdrpLdrGot	Lloh780, Lloh781
	.loh AdrpAdd	Lloh778, Lloh779
	.loh AdrpLdrGot	Lloh776, Lloh777
	.loh AdrpAdd	Lloh774, Lloh775
	.loh AdrpLdr	Lloh788, Lloh789
	.loh AdrpAdd	Lloh786, Lloh787
	.loh AdrpAdd	Lloh790, Lloh791
	.loh AdrpAdd	Lloh792, Lloh793
	.loh AdrpAdd	Lloh794, Lloh795
	.loh AdrpAdd	Lloh796, Lloh797
	.loh AdrpLdr	Lloh800, Lloh801
	.loh AdrpAdd	Lloh798, Lloh799
	.loh AdrpLdr	Lloh804, Lloh805
	.loh AdrpAdrp	Lloh802, Lloh804
	.loh AdrpLdr	Lloh802, Lloh803
	.loh AdrpLdrGotLdr	Lloh806, Lloh807, Lloh808
	.loh AdrpAdd	Lloh811, Lloh812
	.loh AdrpLdr	Lloh809, Lloh810
	.loh AdrpAdd	Lloh819, Lloh820
	.loh AdrpAdd	Lloh817, Lloh818
	.loh AdrpAdrp	Lloh815, Lloh817
	.loh AdrpLdrGot	Lloh815, Lloh816
	.loh AdrpAdd	Lloh813, Lloh814
	.loh AdrpLdr	Lloh823, Lloh824
	.loh AdrpAdrp	Lloh821, Lloh823
	.loh AdrpLdr	Lloh821, Lloh822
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
	.uleb128 Ltmp717-Lfunc_begin17          ; >> Call Site 1 <<
	.uleb128 Ltmp722-Ltmp717                ;   Call between Ltmp717 and Ltmp722
	.uleb128 Ltmp723-Lfunc_begin17          ;     jumps to Ltmp723
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp724-Lfunc_begin17          ; >> Call Site 2 <<
	.uleb128 Ltmp725-Ltmp724                ;   Call between Ltmp724 and Ltmp725
	.uleb128 Ltmp726-Lfunc_begin17          ;     jumps to Ltmp726
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp725-Lfunc_begin17          ; >> Call Site 3 <<
	.uleb128 Ltmp727-Ltmp725                ;   Call between Ltmp725 and Ltmp727
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp727-Lfunc_begin17          ; >> Call Site 4 <<
	.uleb128 Ltmp728-Ltmp727                ;   Call between Ltmp727 and Ltmp728
	.uleb128 Ltmp729-Lfunc_begin17          ;     jumps to Ltmp729
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp728-Lfunc_begin17          ; >> Call Site 5 <<
	.uleb128 Ltmp730-Ltmp728                ;   Call between Ltmp728 and Ltmp730
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp730-Lfunc_begin17          ; >> Call Site 6 <<
	.uleb128 Ltmp731-Ltmp730                ;   Call between Ltmp730 and Ltmp731
	.uleb128 Ltmp732-Lfunc_begin17          ;     jumps to Ltmp732
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp733-Lfunc_begin17          ; >> Call Site 7 <<
	.uleb128 Ltmp734-Ltmp733                ;   Call between Ltmp733 and Ltmp734
	.uleb128 Ltmp735-Lfunc_begin17          ;     jumps to Ltmp735
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp742-Lfunc_begin17          ; >> Call Site 8 <<
	.uleb128 Ltmp745-Ltmp742                ;   Call between Ltmp742 and Ltmp745
	.uleb128 Ltmp754-Lfunc_begin17          ;     jumps to Ltmp754
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp746-Lfunc_begin17          ; >> Call Site 9 <<
	.uleb128 Ltmp747-Ltmp746                ;   Call between Ltmp746 and Ltmp747
	.uleb128 Ltmp825-Lfunc_begin17          ;     jumps to Ltmp825
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp748-Lfunc_begin17          ; >> Call Site 10 <<
	.uleb128 Ltmp753-Ltmp748                ;   Call between Ltmp748 and Ltmp753
	.uleb128 Ltmp754-Lfunc_begin17          ;     jumps to Ltmp754
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp755-Lfunc_begin17          ; >> Call Site 11 <<
	.uleb128 Ltmp756-Ltmp755                ;   Call between Ltmp755 and Ltmp756
	.uleb128 Ltmp776-Lfunc_begin17          ;     jumps to Ltmp776
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp736-Lfunc_begin17          ; >> Call Site 12 <<
	.uleb128 Ltmp741-Ltmp736                ;   Call between Ltmp736 and Ltmp741
	.uleb128 Ltmp795-Lfunc_begin17          ;     jumps to Ltmp795
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp757-Lfunc_begin17          ; >> Call Site 13 <<
	.uleb128 Ltmp762-Ltmp757                ;   Call between Ltmp757 and Ltmp762
	.uleb128 Ltmp776-Lfunc_begin17          ;     jumps to Ltmp776
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp763-Lfunc_begin17          ; >> Call Site 14 <<
	.uleb128 Ltmp764-Ltmp763                ;   Call between Ltmp763 and Ltmp764
	.uleb128 Ltmp825-Lfunc_begin17          ;     jumps to Ltmp825
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp765-Lfunc_begin17          ; >> Call Site 15 <<
	.uleb128 Ltmp768-Ltmp765                ;   Call between Ltmp765 and Ltmp768
	.uleb128 Ltmp776-Lfunc_begin17          ;     jumps to Ltmp776
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp769-Lfunc_begin17          ; >> Call Site 16 <<
	.uleb128 Ltmp770-Ltmp769                ;   Call between Ltmp769 and Ltmp770
	.uleb128 Ltmp825-Lfunc_begin17          ;     jumps to Ltmp825
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp771-Lfunc_begin17          ; >> Call Site 17 <<
	.uleb128 Ltmp772-Ltmp771                ;   Call between Ltmp771 and Ltmp772
	.uleb128 Ltmp773-Lfunc_begin17          ;     jumps to Ltmp773
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp774-Lfunc_begin17          ; >> Call Site 18 <<
	.uleb128 Ltmp775-Ltmp774                ;   Call between Ltmp774 and Ltmp775
	.uleb128 Ltmp776-Lfunc_begin17          ;     jumps to Ltmp776
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp777-Lfunc_begin17          ; >> Call Site 19 <<
	.uleb128 Ltmp794-Ltmp777                ;   Call between Ltmp777 and Ltmp794
	.uleb128 Ltmp795-Lfunc_begin17          ;     jumps to Ltmp795
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp811-Lfunc_begin17          ; >> Call Site 20 <<
	.uleb128 Ltmp824-Ltmp811                ;   Call between Ltmp811 and Ltmp824
	.uleb128 Ltmp825-Lfunc_begin17          ;     jumps to Ltmp825
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp824-Lfunc_begin17          ; >> Call Site 21 <<
	.uleb128 Ltmp796-Ltmp824                ;   Call between Ltmp824 and Ltmp796
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp796-Lfunc_begin17          ; >> Call Site 22 <<
	.uleb128 Ltmp799-Ltmp796                ;   Call between Ltmp796 and Ltmp799
	.uleb128 Ltmp806-Lfunc_begin17          ;     jumps to Ltmp806
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp800-Lfunc_begin17          ; >> Call Site 23 <<
	.uleb128 Ltmp801-Ltmp800                ;   Call between Ltmp800 and Ltmp801
	.uleb128 Ltmp825-Lfunc_begin17          ;     jumps to Ltmp825
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp802-Lfunc_begin17          ; >> Call Site 24 <<
	.uleb128 Ltmp805-Ltmp802                ;   Call between Ltmp802 and Ltmp805
	.uleb128 Ltmp806-Lfunc_begin17          ;     jumps to Ltmp806
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp807-Lfunc_begin17          ; >> Call Site 25 <<
	.uleb128 Ltmp810-Ltmp807                ;   Call between Ltmp807 and Ltmp810
	.uleb128 Ltmp825-Lfunc_begin17          ;     jumps to Ltmp825
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp810-Lfunc_begin17          ; >> Call Site 26 <<
	.uleb128 Lfunc_end17-Ltmp810            ;   Call between Ltmp810 and Lfunc_end17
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
Ltmp2657:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2657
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
Lloh825:
	adrp	x8, __MergedGlobals@PAGE
Lloh826:
	add	x8, x8, __MergedGlobals@PAGEOFF
	add	x9, x8, #4
	swpal	wzr, w9, [x9]
	ldar	w20, [x8]
	cmp	w9, #0
	ccmp	w20, #1, #0, eq
	b.lt	LBB22_2
; %bb.1:
Lloh827:
	adrp	x19, _gLock@PAGE
Lloh828:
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
Lloh829:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh830:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh831:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh832:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
	str	x20, [sp]
Lloh833:
	adrp	x2, l__unnamed_cfstring_.901@PAGE
Lloh834:
	add	x2, x2, l__unnamed_cfstring_.901@PAGEOFF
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
	tbz	x16, #62, Ltmp2658
	brk	#0xc471
Ltmp2658:
	b	_objc_release
	.loh AdrpAdd	Lloh825, Lloh826
	.loh AdrpAdd	Lloh827, Lloh828
	.loh AdrpAdd	Lloh833, Lloh834
	.loh AdrpLdr	Lloh831, Lloh832
	.loh AdrpAdrp	Lloh829, Lloh831
	.loh AdrpLdr	Lloh829, Lloh830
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
Lloh835:
	adrp	x25, _gState@PAGE+2424
Lloh836:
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
Lloh837:
	adrp	x27, _gState@PAGE+48
Lloh838:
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
Lloh839:
	adrp	x10, _gState@PAGE+40
Lloh840:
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
	.loh AdrpAdd	Lloh835, Lloh836
	.loh AdrpAdd	Lloh837, Lloh838
	.loh AdrpAdd	Lloh839, Lloh840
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
Lloh841:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh842:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh843:
	ldr	x8, [x8]
	str	x8, [sp, #56]
Lloh844:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh845:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Lloh846:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.337@PAGE
Lloh847:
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
Lloh848:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.254@PAGE
Lloh849:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.254@PAGEOFF]
Lloh850:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh851:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Lloh852:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.351@PAGE
Lloh853:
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
Lloh854:
	adrp	x8, l__unnamed_cfstring_.343@PAGE
Lloh855:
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
Lloh856:
	adrp	x8, l__unnamed_cfstring_.346@PAGE
Lloh857:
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
Lloh858:
	adrp	x8, l__unnamed_cfstring_.349@PAGE
Lloh859:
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
Lloh860:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh861:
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
Lloh862:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.636@PAGE
Lloh863:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.636@PAGEOFF]
Lloh864:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.903@PAGE
Lloh865:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.903@PAGEOFF]
	ldr	x19, [sp]                       ; 8-byte Folded Reload
	mov	x2, x19
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh866:
	adrp	x20, l__unnamed_cfstring_.630@PAGE
Lloh867:
	add	x20, x20, l__unnamed_cfstring_.630@PAGEOFF
	cbz	x0, LBB24_5
; %bb.4:
Lloh868:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh869:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_alloc
Lloh870:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.905@PAGE
Lloh871:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.905@PAGEOFF]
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
Lloh872:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh873:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh874:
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
	tbz	x16, #62, Ltmp2659
	brk	#0xc471
Ltmp2659:
	b	_objc_autoreleaseReturnValue
LBB24_7:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh846, Lloh847
	.loh AdrpAdrp	Lloh844, Lloh846
	.loh AdrpLdr	Lloh844, Lloh845
	.loh AdrpLdrGotLdr	Lloh841, Lloh842, Lloh843
	.loh AdrpLdr	Lloh852, Lloh853
	.loh AdrpAdrp	Lloh850, Lloh852
	.loh AdrpLdr	Lloh850, Lloh851
	.loh AdrpAdrp	Lloh848, Lloh850
	.loh AdrpLdr	Lloh848, Lloh849
	.loh AdrpLdr	Lloh860, Lloh861
	.loh AdrpAdd	Lloh858, Lloh859
	.loh AdrpAdd	Lloh856, Lloh857
	.loh AdrpAdd	Lloh854, Lloh855
	.loh AdrpAdd	Lloh866, Lloh867
	.loh AdrpLdr	Lloh864, Lloh865
	.loh AdrpAdrp	Lloh862, Lloh864
	.loh AdrpLdr	Lloh862, Lloh863
	.loh AdrpLdr	Lloh870, Lloh871
	.loh AdrpLdr	Lloh868, Lloh869
	.loh AdrpLdrGotLdr	Lloh872, Lloh873, Lloh874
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
Lloh875:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh876:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh877:
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
Lloh878:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh879:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Lloh880:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.337@PAGE
Lloh881:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.337@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Lloh882:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.254@PAGE
Lloh883:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.254@PAGEOFF]
Lloh884:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh885:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
Lloh886:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh887:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
	adrp	x28, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh888:
	adrp	x27, l__unnamed_cfstring_.117@PAGE
Lloh889:
	add	x27, x27, l__unnamed_cfstring_.117@PAGEOFF
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
	cmp	w20, #1
	b.lt	LBB25_3
; %bb.1:
	cmp	w20, #16
	mov	w8, #16                         ; =0x10
	csel	w9, w20, w8, lo
Lloh890:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.351@PAGE
Lloh891:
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
Lloh892:
	adrp	x8, l__unnamed_cfstring_.343@PAGE
Lloh893:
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
Lloh894:
	adrp	x8, l__unnamed_cfstring_.346@PAGE
Lloh895:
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
Lloh896:
	adrp	x8, l__unnamed_cfstring_.349@PAGE
Lloh897:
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
Lloh898:
	adrp	x8, l__unnamed_cfstring_.357@PAGE
Lloh899:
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
Lloh900:
	adrp	x8, l__unnamed_cfstring_.360@PAGE
Lloh901:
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
Lloh902:
	adrp	x8, l__unnamed_cfstring_.363@PAGE
Lloh903:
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
Lloh904:
	adrp	x27, l__unnamed_cfstring_.117@PAGE
Lloh905:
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
Lloh906:
	adrp	x8, l__unnamed_cfstring_.299@PAGE
Lloh907:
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
Lloh908:
	adrp	x8, l__unnamed_cfstring_.106@PAGE
Lloh909:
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
Lloh910:
	adrp	x8, l__unnamed_cfstring_.114@PAGE
Lloh911:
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
Lloh912:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.636@PAGE
Lloh913:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.636@PAGEOFF]
Lloh914:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.903@PAGE
Lloh915:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.903@PAGEOFF]
	mov	x2, x19
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh916:
	adrp	x20, l__unnamed_cfstring_.463@PAGE
Lloh917:
	add	x20, x20, l__unnamed_cfstring_.463@PAGEOFF
	cbz	x0, LBB25_5
; %bb.4:
Lloh918:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh919:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_alloc
Lloh920:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.905@PAGE
Lloh921:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.905@PAGEOFF]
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
Lloh922:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh923:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh924:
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
	tbz	x16, #62, Ltmp2660
	brk	#0xc471
Ltmp2660:
	b	_objc_autoreleaseReturnValue
LBB25_7:
	bl	___stack_chk_fail
	.loh AdrpAdd	Lloh888, Lloh889
	.loh AdrpLdr	Lloh886, Lloh887
	.loh AdrpAdrp	Lloh884, Lloh886
	.loh AdrpLdr	Lloh884, Lloh885
	.loh AdrpAdrp	Lloh882, Lloh884
	.loh AdrpLdr	Lloh882, Lloh883
	.loh AdrpLdr	Lloh880, Lloh881
	.loh AdrpAdrp	Lloh878, Lloh880
	.loh AdrpLdr	Lloh878, Lloh879
	.loh AdrpLdrGotLdr	Lloh875, Lloh876, Lloh877
	.loh AdrpLdr	Lloh890, Lloh891
	.loh AdrpAdd	Lloh904, Lloh905
	.loh AdrpAdd	Lloh902, Lloh903
	.loh AdrpAdd	Lloh900, Lloh901
	.loh AdrpAdd	Lloh898, Lloh899
	.loh AdrpAdd	Lloh896, Lloh897
	.loh AdrpAdd	Lloh894, Lloh895
	.loh AdrpAdd	Lloh892, Lloh893
	.loh AdrpAdd	Lloh916, Lloh917
	.loh AdrpLdr	Lloh914, Lloh915
	.loh AdrpAdrp	Lloh912, Lloh914
	.loh AdrpLdr	Lloh912, Lloh913
	.loh AdrpAdd	Lloh910, Lloh911
	.loh AdrpAdd	Lloh908, Lloh909
	.loh AdrpAdd	Lloh906, Lloh907
	.loh AdrpLdr	Lloh920, Lloh921
	.loh AdrpLdr	Lloh918, Lloh919
	.loh AdrpLdrGotLdr	Lloh922, Lloh923, Lloh924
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
Lloh925:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh926:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh927:
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB26_39
; %bb.1:
Ltmp826:
	bl	_tg_check_failures
Ltmp827:
; %bb.2:
Ltmp828:
	bl	_tg_drop_stale_window_if_needed
Ltmp829:
; %bb.3:
Ltmp831:
Lloh928:
	adrp	x0, _gLock@PAGE
Lloh929:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp832:
; %bb.4:
Lloh930:
	adrp	x8, _gState@PAGE+16
Lloh931:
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
Lloh932:
	adrp	x1, _gState@PAGE+1584
Lloh933:
	add	x1, x1, _gState@PAGEOFF+1584
	add	x0, sp, #2456
	mov	w3, #640                        ; =0x280
	bl	___memcpy_chk
LBB26_6:
Ltmp833:
Lloh934:
	adrp	x0, _gLock@PAGE
Lloh935:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp834:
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
Ltmp836:
Lloh936:
	adrp	x0, _gLock@PAGE
Lloh937:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp837:
; %bb.9:
Ltmp838:
	add	x0, sp, #2456
	add	x2, sp, #2384
	add	x3, sp, #2320
	mov	x1, x20
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_merge_candidates_locked
Ltmp839:
; %bb.10:
	mov	x19, x0
	adrp	x23, _gState@PAGE+2352
	ldr	w8, [x23, _gState@PAGEOFF+2352]
	cmp	w8, w20
	b.ne	LBB26_14
; %bb.11:
	lsl	w22, w20, #2
Lloh938:
	adrp	x21, _gState@PAGE+2224
Lloh939:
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
Lloh940:
	adrp	x8, _gState@PAGE+1576
Lloh941:
	ldr	w8, [x8, _gState@PAGEOFF+1576]
	cmp	w8, #64
	mov	w9, #64                         ; =0x40
	csel	w20, w8, w9, lt
	cmp	w8, #1
	b.lt	LBB26_16
; %bb.15:
	add	w8, w20, w20, lsl #1
	lsl	w2, w8, #3
Lloh942:
	adrp	x1, _gState@PAGE+40
Lloh943:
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
Lloh944:
	adrp	x22, _gState@PAGE+1584
Lloh945:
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
Lloh946:
	adrp	x8, _gState@PAGE+2360
Lloh947:
	add	x8, x8, _gState@PAGEOFF+2360
	ldr	d8, [x8]
	ldp	w22, w23, [x8, #8]
Ltmp840:
Lloh948:
	adrp	x0, _gLock@PAGE
Lloh949:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp841:
; %bb.20:
Ltmp842:
	add	x0, sp, #784
	mov	x1, x20
	bl	_tg_circles_json
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp843:
; %bb.21:
Ltmp844:
	mov	x24, x0
Lloh950:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh951:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh952:
	adrp	x1, l__unnamed_cfstring_.80@PAGE
Lloh953:
	add	x1, x1, l__unnamed_cfstring_.80@PAGEOFF
	mov	x2, x24
	bl	_prefs_set
Ltmp845:
; %bb.22:
Ltmp846:
	mov	x0, x24
	bl	_objc_release
Ltmp847:
; %bb.23:
Ltmp848:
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
Ltmp849:
; %bb.24:
Ltmp850:
	mov	x21, x0
Lloh954:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh955:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh956:
	adrp	x1, l__unnamed_cfstring_.83@PAGE
Lloh957:
	add	x1, x1, l__unnamed_cfstring_.83@PAGEOFF
	mov	x2, x21
	bl	_prefs_set
Ltmp851:
; %bb.25:
Ltmp852:
	mov	x0, x21
	bl	_objc_release
Ltmp853:
; %bb.26:
Ltmp854:
	mov	w0, #0                          ; =0x0
	bl	_tg_apply_state
Ltmp855:
; %bb.27:
Ltmp856:
	stp	x19, x20, [sp]
Lloh958:
	adrp	x0, l__unnamed_cfstring_.134@PAGE
Lloh959:
	add	x0, x0, l__unnamed_cfstring_.134@PAGEOFF
	bl	_rl_log
Ltmp857:
; %bb.28:
                                        ; kill: def $w19 killed $w19 killed $x19 def $x19
	sxtw	x0, w19
	b	LBB26_40
LBB26_29:
Ltmp835:
	b	LBB26_32
LBB26_30:
Ltmp830:
	mov	x19, x0
	cbnz	w1, LBB26_33
	b	LBB26_45
LBB26_31:
Ltmp858:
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
Lloh960:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh961:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh962:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh963:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp859:
	str	x19, [sp]
Lloh964:
	adrp	x2, l__unnamed_cfstring_.137@PAGE
Lloh965:
	add	x2, x2, l__unnamed_cfstring_.137@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp860:
; %bb.35:
Ltmp861:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp862:
; %bb.36:
Ltmp864:
	mov	x0, x20
	bl	_objc_release
Ltmp865:
; %bb.37:
Ltmp866:
	mov	x0, x19
	bl	_objc_release
Ltmp867:
; %bb.38:
	bl	_objc_end_catch
LBB26_39:
	mov	x0, #0                          ; =0x0
LBB26_40:
	ldur	x8, [x29, #-88]
Lloh966:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh967:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh968:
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
Ltmp863:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB26_45
LBB26_44:
Ltmp868:
	mov	x19, x0
LBB26_45:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh925, Lloh926, Lloh927
	.loh AdrpAdd	Lloh928, Lloh929
	.loh AdrpAdd	Lloh930, Lloh931
	.loh AdrpAdd	Lloh932, Lloh933
	.loh AdrpAdd	Lloh934, Lloh935
	.loh AdrpAdd	Lloh936, Lloh937
	.loh AdrpAdd	Lloh938, Lloh939
	.loh AdrpLdr	Lloh940, Lloh941
	.loh AdrpAdd	Lloh942, Lloh943
	.loh AdrpAdd	Lloh944, Lloh945
	.loh AdrpAdd	Lloh948, Lloh949
	.loh AdrpAdd	Lloh946, Lloh947
	.loh AdrpAdd	Lloh952, Lloh953
	.loh AdrpAdd	Lloh950, Lloh951
	.loh AdrpAdd	Lloh956, Lloh957
	.loh AdrpAdd	Lloh954, Lloh955
	.loh AdrpAdd	Lloh958, Lloh959
	.loh AdrpAdd	Lloh964, Lloh965
	.loh AdrpLdr	Lloh962, Lloh963
	.loh AdrpAdrp	Lloh960, Lloh962
	.loh AdrpLdr	Lloh960, Lloh961
	.loh AdrpLdrGotLdr	Lloh966, Lloh967, Lloh968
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
	.uleb128 Ltmp826-Lfunc_begin18          ; >> Call Site 1 <<
	.uleb128 Ltmp829-Ltmp826                ;   Call between Ltmp826 and Ltmp829
	.uleb128 Ltmp830-Lfunc_begin18          ;     jumps to Ltmp830
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp831-Lfunc_begin18          ; >> Call Site 2 <<
	.uleb128 Ltmp834-Ltmp831                ;   Call between Ltmp831 and Ltmp834
	.uleb128 Ltmp835-Lfunc_begin18          ;     jumps to Ltmp835
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp836-Lfunc_begin18          ; >> Call Site 3 <<
	.uleb128 Ltmp845-Ltmp836                ;   Call between Ltmp836 and Ltmp845
	.uleb128 Ltmp858-Lfunc_begin18          ;     jumps to Ltmp858
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp846-Lfunc_begin18          ; >> Call Site 4 <<
	.uleb128 Ltmp847-Ltmp846                ;   Call between Ltmp846 and Ltmp847
	.uleb128 Ltmp868-Lfunc_begin18          ;     jumps to Ltmp868
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp848-Lfunc_begin18          ; >> Call Site 5 <<
	.uleb128 Ltmp851-Ltmp848                ;   Call between Ltmp848 and Ltmp851
	.uleb128 Ltmp858-Lfunc_begin18          ;     jumps to Ltmp858
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp852-Lfunc_begin18          ; >> Call Site 6 <<
	.uleb128 Ltmp853-Ltmp852                ;   Call between Ltmp852 and Ltmp853
	.uleb128 Ltmp868-Lfunc_begin18          ;     jumps to Ltmp868
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp854-Lfunc_begin18          ; >> Call Site 7 <<
	.uleb128 Ltmp857-Ltmp854                ;   Call between Ltmp854 and Ltmp857
	.uleb128 Ltmp858-Lfunc_begin18          ;     jumps to Ltmp858
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp857-Lfunc_begin18          ; >> Call Site 8 <<
	.uleb128 Ltmp859-Ltmp857                ;   Call between Ltmp857 and Ltmp859
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp859-Lfunc_begin18          ; >> Call Site 9 <<
	.uleb128 Ltmp862-Ltmp859                ;   Call between Ltmp859 and Ltmp862
	.uleb128 Ltmp863-Lfunc_begin18          ;     jumps to Ltmp863
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp864-Lfunc_begin18          ; >> Call Site 10 <<
	.uleb128 Ltmp867-Ltmp864                ;   Call between Ltmp864 and Ltmp867
	.uleb128 Ltmp868-Lfunc_begin18          ;     jumps to Ltmp868
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp867-Lfunc_begin18          ; >> Call Site 11 <<
	.uleb128 Lfunc_end18-Ltmp867            ;   Call between Ltmp867 and Lfunc_end18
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
Ltmp2661:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2661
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
Lloh969:
	adrp	x8, l__unnamed_cfstring_.22@PAGE
Lloh970:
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
Ltmp869:
	bl	_tg_check_failures
Ltmp870:
; %bb.7:
Ltmp871:
	bl	_tg_drop_stale_window_if_needed
Ltmp872:
; %bb.8:
	stp	d10, d9, [sp, #40]
	str	d8, [sp, #56]
Ltmp874:
Lloh971:
	adrp	x0, _gLock@PAGE
Lloh972:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp875:
; %bb.9:
Lloh973:
	adrp	x8, _gState@PAGE+2424
Lloh974:
	add	x8, x8, _gState@PAGEOFF+2424
	ldr	w9, [x8]
	cmp	w9, #0
	movi.2d	v1, #0000000000000000
	ldp	d0, d2, [x8, #16]
	fcsel	d0, d1, d0, eq
	fcsel	d1, d1, d2, eq
Ltmp877:
	add	x0, sp, #40
	bl	_tg_validate_circle
Ltmp878:
; %bb.10:
	adrp	x21, _gState@PAGE+1576
	ldrsw	x22, [x21, _gState@PAGEOFF+1576]
	cmp	x22, #64
	cset	w20, lt
	cmp	w22, #64
	b.ge	LBB27_12
; %bb.11:
	add	w8, w22, #1
Lloh975:
	adrp	x9, _gState@PAGE+40
Lloh976:
	add	x9, x9, _gState@PAGEOFF+40
	str	w8, [x9, #1536]
	add	x8, x22, x22, lsl #1
	add	x8, x9, x8, lsl #3
	ldur	q0, [sp, #40]
	str	q0, [x8]
	ldr	x9, [sp, #56]
	str	x9, [x8, #16]
LBB27_12:
Ltmp879:
Lloh977:
	adrp	x0, _gLock@PAGE
Lloh978:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp880:
; %bb.13:
	cmp	w22, #64
	b.ge	LBB27_21
; %bb.14:
Ltmp883:
	bl	_tg_persist_circles_and_apply
Ltmp884:
; %bb.15:
Ltmp886:
Lloh979:
	adrp	x0, _gLock@PAGE
Lloh980:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp887:
; %bb.16:
	ldr	w21, [x21, _gState@PAGEOFF+1576]
Ltmp888:
Lloh981:
	adrp	x0, _gLock@PAGE
Lloh982:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp889:
; %bb.17:
	sub	w8, w21, #1
	ldur	q0, [sp, #40]
	ldr	d1, [sp, #56]
Ltmp890:
	str	x21, [sp, #32]
	str	d1, [sp, #24]
	stur	q0, [sp, #8]
	str	x8, [sp]
Lloh983:
	adrp	x0, l__unnamed_cfstring_.146@PAGE
Lloh984:
	add	x0, x0, l__unnamed_cfstring_.146@PAGEOFF
	bl	_rl_log
Ltmp891:
	b	LBB27_36
LBB27_18:
	cbz	x19, LBB27_35
; %bb.19:
	mov	w20, #0                         ; =0x0
Lloh985:
	adrp	x8, l__unnamed_cfstring_.140@PAGE
Lloh986:
	add	x8, x8, l__unnamed_cfstring_.140@PAGEOFF
LBB27_20:
	str	x8, [x19]
	b	LBB27_36
LBB27_21:
	cbz	x19, LBB27_36
; %bb.22:
Lloh987:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh988:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh989:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh990:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp881:
	mov	w8, #64                         ; =0x40
	str	x8, [sp]
Lloh991:
	adrp	x2, l__unnamed_cfstring_.143@PAGE
Lloh992:
	add	x2, x2, l__unnamed_cfstring_.143@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp882:
; %bb.23:
	bl	_objc_autorelease
	str	x0, [x19]
	b	LBB27_36
LBB27_24:
Ltmp876:
	b	LBB27_28
LBB27_25:
Ltmp892:
	b	LBB27_28
LBB27_26:
Ltmp873:
	b	LBB27_28
LBB27_27:
Ltmp885:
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
Lloh993:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh994:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp893:
	str	x20, [sp]
Lloh995:
	adrp	x2, l__unnamed_cfstring_.149@PAGE
Lloh996:
	add	x2, x2, l__unnamed_cfstring_.149@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp894:
; %bb.30:
Ltmp895:
	mov	x22, x0
	bl	_tg_enter_failsafe
Ltmp896:
; %bb.31:
	mov	x0, x22
	bl	_objc_release
	cbz	x19, LBB27_34
; %bb.32:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp897:
	str	x20, [sp]
Lloh997:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh998:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp898:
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
Ltmp899:
	mov	x20, x0
	bl	_objc_end_catch
LBB27_38:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh969, Lloh970
	.loh AdrpAdd	Lloh971, Lloh972
	.loh AdrpAdd	Lloh973, Lloh974
	.loh AdrpAdd	Lloh975, Lloh976
	.loh AdrpAdd	Lloh977, Lloh978
	.loh AdrpAdd	Lloh979, Lloh980
	.loh AdrpAdd	Lloh981, Lloh982
	.loh AdrpAdd	Lloh983, Lloh984
	.loh AdrpAdd	Lloh985, Lloh986
	.loh AdrpAdd	Lloh991, Lloh992
	.loh AdrpLdr	Lloh989, Lloh990
	.loh AdrpAdrp	Lloh987, Lloh989
	.loh AdrpLdr	Lloh987, Lloh988
	.loh AdrpAdd	Lloh995, Lloh996
	.loh AdrpLdr	Lloh993, Lloh994
	.loh AdrpAdd	Lloh997, Lloh998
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
	.uleb128 Ltmp869-Lfunc_begin19          ;   Call between Lfunc_begin19 and Ltmp869
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp869-Lfunc_begin19          ; >> Call Site 2 <<
	.uleb128 Ltmp872-Ltmp869                ;   Call between Ltmp869 and Ltmp872
	.uleb128 Ltmp873-Lfunc_begin19          ;     jumps to Ltmp873
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp874-Lfunc_begin19          ; >> Call Site 3 <<
	.uleb128 Ltmp875-Ltmp874                ;   Call between Ltmp874 and Ltmp875
	.uleb128 Ltmp876-Lfunc_begin19          ;     jumps to Ltmp876
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp877-Lfunc_begin19          ; >> Call Site 4 <<
	.uleb128 Ltmp884-Ltmp877                ;   Call between Ltmp877 and Ltmp884
	.uleb128 Ltmp885-Lfunc_begin19          ;     jumps to Ltmp885
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp886-Lfunc_begin19          ; >> Call Site 5 <<
	.uleb128 Ltmp891-Ltmp886                ;   Call between Ltmp886 and Ltmp891
	.uleb128 Ltmp892-Lfunc_begin19          ;     jumps to Ltmp892
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp881-Lfunc_begin19          ; >> Call Site 6 <<
	.uleb128 Ltmp882-Ltmp881                ;   Call between Ltmp881 and Ltmp882
	.uleb128 Ltmp885-Lfunc_begin19          ;     jumps to Ltmp885
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp882-Lfunc_begin19          ; >> Call Site 7 <<
	.uleb128 Ltmp893-Ltmp882                ;   Call between Ltmp882 and Ltmp893
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp893-Lfunc_begin19          ; >> Call Site 8 <<
	.uleb128 Ltmp896-Ltmp893                ;   Call between Ltmp893 and Ltmp896
	.uleb128 Ltmp899-Lfunc_begin19          ;     jumps to Ltmp899
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp896-Lfunc_begin19          ; >> Call Site 9 <<
	.uleb128 Ltmp897-Ltmp896                ;   Call between Ltmp896 and Ltmp897
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp897-Lfunc_begin19          ; >> Call Site 10 <<
	.uleb128 Ltmp898-Ltmp897                ;   Call between Ltmp897 and Ltmp898
	.uleb128 Ltmp899-Lfunc_begin19          ;     jumps to Ltmp899
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp898-Lfunc_begin19          ; >> Call Site 11 <<
	.uleb128 Lfunc_end19-Ltmp898            ;   Call between Ltmp898 and Lfunc_end19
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
Ltmp2662:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2662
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
Lloh999:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1000:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1001:
	ldr	x8, [x8]
	stur	x8, [x29, #-24]
Lloh1002:
	adrp	x0, _gLock@PAGE
Lloh1003:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Lloh1004:
	adrp	x8, _gState@PAGE+1576
Lloh1005:
	ldr	w8, [x8, _gState@PAGEOFF+1576]
	cmp	w8, #64
	mov	w9, #64                         ; =0x40
	csel	w19, w8, w9, lt
	cmp	w8, #1
	b.lt	LBB28_2
; %bb.1:
	add	w8, w19, w19, lsl #1
	lsl	w2, w8, #3
Lloh1006:
	adrp	x1, _gState@PAGE+40
Lloh1007:
	add	x1, x1, _gState@PAGEOFF+40
	add	x0, sp, #8
	mov	w3, #1536                       ; =0x600
	bl	___memcpy_chk
LBB28_2:
Lloh1008:
	adrp	x0, _gLock@PAGE
Lloh1009:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	add	x0, sp, #8
	mov	x1, x19
	bl	_tg_circles_json
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh1010:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1011:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1012:
	adrp	x1, l__unnamed_cfstring_.80@PAGE
Lloh1013:
	add	x1, x1, l__unnamed_cfstring_.80@PAGEOFF
	mov	x2, x19
	bl	_prefs_set
	mov	x0, x19
	bl	_objc_release
	mov	w0, #0                          ; =0x0
	bl	_tg_apply_state
	ldur	x8, [x29, #-24]
Lloh1014:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1015:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1016:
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
	.loh AdrpLdr	Lloh1004, Lloh1005
	.loh AdrpAdd	Lloh1002, Lloh1003
	.loh AdrpLdrGotLdr	Lloh999, Lloh1000, Lloh1001
	.loh AdrpAdd	Lloh1006, Lloh1007
	.loh AdrpLdrGotLdr	Lloh1014, Lloh1015, Lloh1016
	.loh AdrpAdd	Lloh1012, Lloh1013
	.loh AdrpAdd	Lloh1010, Lloh1011
	.loh AdrpAdd	Lloh1008, Lloh1009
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
Lloh1017:
	adrp	x8, l__unnamed_cfstring_.22@PAGE
Lloh1018:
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
Ltmp900:
	bl	_tg_check_failures
Ltmp901:
; %bb.7:
Ltmp902:
	bl	_tg_drop_stale_window_if_needed
Ltmp903:
; %bb.8:
	stp	d10, d9, [sp, #8]
	str	d8, [sp, #24]
Ltmp905:
Lloh1019:
	adrp	x0, _gLock@PAGE
Lloh1020:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp906:
; %bb.9:
	cmn	x20, #1
Lloh1021:
	adrp	x8, _gState@PAGE+1576
Lloh1022:
	ldr	w8, [x8, _gState@PAGEOFF+1576]
	sxtw	x8, w8
	ccmp	x20, x8, #0, gt
	cset	w21, lt
	b.ge	LBB29_12
; %bb.10:
Lloh1023:
	adrp	x8, _gState@PAGE+2424
Lloh1024:
	add	x8, x8, _gState@PAGEOFF+2424
	ldr	w9, [x8]
	cmp	w9, #0
	movi.2d	v1, #0000000000000000
	ldp	d0, d2, [x8, #16]
	fcsel	d0, d1, d0, eq
	fcsel	d1, d1, d2, eq
Ltmp907:
	add	x0, sp, #8
	bl	_tg_validate_circle
Ltmp908:
; %bb.11:
Lloh1025:
	adrp	x8, _gState@PAGE+40
Lloh1026:
	add	x8, x8, _gState@PAGEOFF+40
	add	x9, x20, x20, lsl #1
	add	x8, x8, x9, lsl #3
	ldur	q0, [sp, #8]
	str	q0, [x8]
	ldr	x9, [sp, #24]
	str	x9, [x8, #16]
LBB29_12:
Ltmp910:
Lloh1027:
	adrp	x0, _gLock@PAGE
Lloh1028:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp911:
; %bb.13:
	tbz	w21, #0, LBB29_18
; %bb.14:
Ltmp914:
	bl	_tg_persist_circles_and_apply
Ltmp915:
	b	LBB29_32
LBB29_15:
	cbz	x19, LBB29_31
; %bb.16:
	mov	w21, #0                         ; =0x0
Lloh1029:
	adrp	x8, l__unnamed_cfstring_.140@PAGE
Lloh1030:
	add	x8, x8, l__unnamed_cfstring_.140@PAGEOFF
LBB29_17:
	str	x8, [x19]
	b	LBB29_32
LBB29_18:
	cbz	x19, LBB29_32
; %bb.19:
Lloh1031:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1032:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1033:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh1034:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp912:
	str	x20, [sp]
Lloh1035:
	adrp	x2, l__unnamed_cfstring_.152@PAGE
Lloh1036:
	add	x2, x2, l__unnamed_cfstring_.152@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp913:
; %bb.20:
	bl	_objc_autorelease
	str	x0, [x19]
	b	LBB29_32
LBB29_21:
Ltmp909:
	b	LBB29_24
LBB29_22:
Ltmp904:
	b	LBB29_24
LBB29_23:
Ltmp916:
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
Lloh1037:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh1038:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp917:
	str	x20, [sp]
Lloh1039:
	adrp	x2, l__unnamed_cfstring_.155@PAGE
Lloh1040:
	add	x2, x2, l__unnamed_cfstring_.155@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp918:
; %bb.26:
Ltmp919:
	mov	x22, x0
	bl	_tg_enter_failsafe
Ltmp920:
; %bb.27:
	mov	x0, x22
	bl	_objc_release
	cbz	x19, LBB29_30
; %bb.28:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp921:
	str	x20, [sp]
Lloh1041:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh1042:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp922:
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
Ltmp923:
	mov	x20, x0
	bl	_objc_end_catch
LBB29_34:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1017, Lloh1018
	.loh AdrpAdd	Lloh1019, Lloh1020
	.loh AdrpLdr	Lloh1021, Lloh1022
	.loh AdrpAdd	Lloh1023, Lloh1024
	.loh AdrpAdd	Lloh1025, Lloh1026
	.loh AdrpAdd	Lloh1027, Lloh1028
	.loh AdrpAdd	Lloh1029, Lloh1030
	.loh AdrpAdd	Lloh1035, Lloh1036
	.loh AdrpLdr	Lloh1033, Lloh1034
	.loh AdrpAdrp	Lloh1031, Lloh1033
	.loh AdrpLdr	Lloh1031, Lloh1032
	.loh AdrpAdd	Lloh1039, Lloh1040
	.loh AdrpLdr	Lloh1037, Lloh1038
	.loh AdrpAdd	Lloh1041, Lloh1042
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
	.uleb128 Ltmp900-Lfunc_begin20          ;   Call between Lfunc_begin20 and Ltmp900
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp900-Lfunc_begin20          ; >> Call Site 2 <<
	.uleb128 Ltmp903-Ltmp900                ;   Call between Ltmp900 and Ltmp903
	.uleb128 Ltmp904-Lfunc_begin20          ;     jumps to Ltmp904
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp905-Lfunc_begin20          ; >> Call Site 3 <<
	.uleb128 Ltmp906-Ltmp905                ;   Call between Ltmp905 and Ltmp906
	.uleb128 Ltmp916-Lfunc_begin20          ;     jumps to Ltmp916
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp907-Lfunc_begin20          ; >> Call Site 4 <<
	.uleb128 Ltmp908-Ltmp907                ;   Call between Ltmp907 and Ltmp908
	.uleb128 Ltmp909-Lfunc_begin20          ;     jumps to Ltmp909
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp910-Lfunc_begin20          ; >> Call Site 5 <<
	.uleb128 Ltmp913-Ltmp910                ;   Call between Ltmp910 and Ltmp913
	.uleb128 Ltmp916-Lfunc_begin20          ;     jumps to Ltmp916
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp913-Lfunc_begin20          ; >> Call Site 6 <<
	.uleb128 Ltmp917-Ltmp913                ;   Call between Ltmp913 and Ltmp917
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp917-Lfunc_begin20          ; >> Call Site 7 <<
	.uleb128 Ltmp920-Ltmp917                ;   Call between Ltmp917 and Ltmp920
	.uleb128 Ltmp923-Lfunc_begin20          ;     jumps to Ltmp923
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp920-Lfunc_begin20          ; >> Call Site 8 <<
	.uleb128 Ltmp921-Ltmp920                ;   Call between Ltmp920 and Ltmp921
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp921-Lfunc_begin20          ; >> Call Site 9 <<
	.uleb128 Ltmp922-Ltmp921                ;   Call between Ltmp921 and Ltmp922
	.uleb128 Ltmp923-Lfunc_begin20          ;     jumps to Ltmp923
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp922-Lfunc_begin20          ; >> Call Site 10 <<
	.uleb128 Lfunc_end20-Ltmp922            ;   Call between Ltmp922 and Lfunc_end20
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
Ltmp2663:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2663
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
Ltmp924:
	mov	x19, x0
	bl	_tg_check_failures
Ltmp925:
; %bb.2:
Ltmp926:
	bl	_tg_drop_stale_window_if_needed
Ltmp927:
; %bb.3:
Ltmp929:
Lloh1043:
	adrp	x0, _gLock@PAGE
Lloh1044:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp930:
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
Lloh1045:
	adrp	x9, _gState@PAGE
Lloh1046:
	add	x9, x9, _gState@PAGEOFF
	mov	w10, #24                        ; =0x18
	umaddl	x9, w11, w10, x9
	add	x9, x9, #40
Lloh1047:
	adrp	x10, _gState@PAGE+40
Lloh1048:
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
Ltmp931:
Lloh1049:
	adrp	x0, _gLock@PAGE
Lloh1050:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp932:
; %bb.11:
	cbz	w20, LBB30_21
; %bb.12:
Ltmp933:
	bl	_tg_persist_circles_and_apply
Ltmp934:
; %bb.13:
Ltmp935:
	stp	x19, x21, [sp]
Lloh1051:
	adrp	x0, l__unnamed_cfstring_.158@PAGE
Lloh1052:
	add	x0, x0, l__unnamed_cfstring_.158@PAGEOFF
	bl	_rl_log
Ltmp936:
; %bb.14:
	mov	w0, #1                          ; =0x1
	b	LBB30_22
LBB30_15:
Ltmp928:
	b	LBB30_17
LBB30_16:
Ltmp937:
LBB30_17:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB30_24
; %bb.18:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1053:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1054:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1055:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh1056:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp938:
	str	x19, [sp]
Lloh1057:
	adrp	x2, l__unnamed_cfstring_.161@PAGE
Lloh1058:
	add	x2, x2, l__unnamed_cfstring_.161@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp939:
; %bb.19:
Ltmp940:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp941:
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
Ltmp942:
	mov	x19, x0
	bl	_objc_end_catch
LBB30_24:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1043, Lloh1044
	.loh AdrpAdd	Lloh1047, Lloh1048
	.loh AdrpAdd	Lloh1045, Lloh1046
	.loh AdrpAdd	Lloh1049, Lloh1050
	.loh AdrpAdd	Lloh1051, Lloh1052
	.loh AdrpAdd	Lloh1057, Lloh1058
	.loh AdrpLdr	Lloh1055, Lloh1056
	.loh AdrpAdrp	Lloh1053, Lloh1055
	.loh AdrpLdr	Lloh1053, Lloh1054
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
	.uleb128 Ltmp924-Lfunc_begin21          ; >> Call Site 1 <<
	.uleb128 Ltmp927-Ltmp924                ;   Call between Ltmp924 and Ltmp927
	.uleb128 Ltmp928-Lfunc_begin21          ;     jumps to Ltmp928
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp929-Lfunc_begin21          ; >> Call Site 2 <<
	.uleb128 Ltmp936-Ltmp929                ;   Call between Ltmp929 and Ltmp936
	.uleb128 Ltmp937-Lfunc_begin21          ;     jumps to Ltmp937
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp936-Lfunc_begin21          ; >> Call Site 3 <<
	.uleb128 Ltmp938-Ltmp936                ;   Call between Ltmp936 and Ltmp938
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp938-Lfunc_begin21          ; >> Call Site 4 <<
	.uleb128 Ltmp941-Ltmp938                ;   Call between Ltmp938 and Ltmp941
	.uleb128 Ltmp942-Lfunc_begin21          ;     jumps to Ltmp942
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp941-Lfunc_begin21          ; >> Call Site 5 <<
	.uleb128 Lfunc_end21-Ltmp941            ;   Call between Ltmp941 and Lfunc_end21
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
Ltmp2664:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2664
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
Ltmp943:
	bl	_tg_check_failures
Ltmp944:
; %bb.2:
Ltmp945:
	bl	_tg_drop_stale_window_if_needed
Ltmp946:
; %bb.3:
Ltmp948:
Lloh1059:
	adrp	x0, _gLock@PAGE
Lloh1060:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp949:
; %bb.4:
	adrp	x8, _gState@PAGE+1576
	ldrsw	x19, [x8, _gState@PAGEOFF+1576]
	str	wzr, [x8, _gState@PAGEOFF+1576]
Ltmp950:
Lloh1061:
	adrp	x0, _gLock@PAGE
Lloh1062:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp951:
; %bb.5:
Ltmp952:
	bl	_tg_persist_circles_and_apply
Ltmp953:
; %bb.6:
Ltmp954:
	str	x19, [sp]
Lloh1063:
	adrp	x0, l__unnamed_cfstring_.164@PAGE
Lloh1064:
	add	x0, x0, l__unnamed_cfstring_.164@PAGEOFF
	bl	_rl_log
Ltmp955:
	b	LBB31_14
LBB31_7:
Ltmp947:
	b	LBB31_9
LBB31_8:
Ltmp956:
LBB31_9:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB31_16
; %bb.10:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1065:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1066:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1067:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh1068:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp957:
	str	x19, [sp]
Lloh1069:
	adrp	x2, l__unnamed_cfstring_.167@PAGE
Lloh1070:
	add	x2, x2, l__unnamed_cfstring_.167@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp958:
; %bb.11:
Ltmp959:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp960:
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
Ltmp961:
	mov	x19, x0
	bl	_objc_end_catch
LBB31_16:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1059, Lloh1060
	.loh AdrpAdd	Lloh1061, Lloh1062
	.loh AdrpAdd	Lloh1063, Lloh1064
	.loh AdrpAdd	Lloh1069, Lloh1070
	.loh AdrpLdr	Lloh1067, Lloh1068
	.loh AdrpAdrp	Lloh1065, Lloh1067
	.loh AdrpLdr	Lloh1065, Lloh1066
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
	.uleb128 Ltmp943-Lfunc_begin22          ; >> Call Site 1 <<
	.uleb128 Ltmp946-Ltmp943                ;   Call between Ltmp943 and Ltmp946
	.uleb128 Ltmp947-Lfunc_begin22          ;     jumps to Ltmp947
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp948-Lfunc_begin22          ; >> Call Site 2 <<
	.uleb128 Ltmp955-Ltmp948                ;   Call between Ltmp948 and Ltmp955
	.uleb128 Ltmp956-Lfunc_begin22          ;     jumps to Ltmp956
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp955-Lfunc_begin22          ; >> Call Site 3 <<
	.uleb128 Ltmp957-Ltmp955                ;   Call between Ltmp955 and Ltmp957
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp957-Lfunc_begin22          ; >> Call Site 4 <<
	.uleb128 Ltmp960-Ltmp957                ;   Call between Ltmp957 and Ltmp960
	.uleb128 Ltmp961-Lfunc_begin22          ;     jumps to Ltmp961
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp960-Lfunc_begin22          ; >> Call Site 5 <<
	.uleb128 Lfunc_end22-Ltmp960            ;   Call between Ltmp960 and Lfunc_end22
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
Ltmp2665:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2665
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
Ltmp962:
	bl	_tg_drop_stale_window_if_needed
Ltmp963:
; %bb.2:
Ltmp964:
	mov	w0, #1                          ; =0x1
	bl	_tg_apply_state
Ltmp965:
LBB32_3:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB32_4:
Ltmp966:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB32_9
; %bb.5:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1071:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1072:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1073:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh1074:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp967:
	str	x19, [sp]
Lloh1075:
	adrp	x2, l__unnamed_cfstring_.170@PAGE
Lloh1076:
	add	x2, x2, l__unnamed_cfstring_.170@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp968:
; %bb.6:
Ltmp969:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp970:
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
	tbz	x16, #62, Ltmp2666
	brk	#0xc471
Ltmp2666:
	b	_objc_end_catch
LBB32_8:
Ltmp971:
	mov	x19, x0
	bl	_objc_end_catch
LBB32_9:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1075, Lloh1076
	.loh AdrpLdr	Lloh1073, Lloh1074
	.loh AdrpAdrp	Lloh1071, Lloh1073
	.loh AdrpLdr	Lloh1071, Lloh1072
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
	.uleb128 Ltmp962-Lfunc_begin23          ; >> Call Site 1 <<
	.uleb128 Ltmp965-Ltmp962                ;   Call between Ltmp962 and Ltmp965
	.uleb128 Ltmp966-Lfunc_begin23          ;     jumps to Ltmp966
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp965-Lfunc_begin23          ; >> Call Site 2 <<
	.uleb128 Ltmp967-Ltmp965                ;   Call between Ltmp965 and Ltmp967
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp967-Lfunc_begin23          ; >> Call Site 3 <<
	.uleb128 Ltmp970-Ltmp967                ;   Call between Ltmp967 and Ltmp970
	.uleb128 Ltmp971-Lfunc_begin23          ;     jumps to Ltmp971
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp970-Lfunc_begin23          ; >> Call Site 4 <<
	.uleb128 Lfunc_end23-Ltmp970            ;   Call between Ltmp970 and Lfunc_end23
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end23:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2667:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2667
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
Lloh1077:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1078:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1079:
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB33_3
; %bb.1:
Lloh1080:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1081:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1082:
	ldr	w8, [x8]
Lloh1083:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1084:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1085:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB33_8
; %bb.2:
Ltmp982:
	bl	_tg_validate_bridge_generation
Ltmp983:
	b	LBB33_13
LBB33_3:
Lloh1086:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh1087:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
	str	x8, [sp, #3088]
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh1088:
	adrp	x21, _g_rl_ready@GOTPAGE
Lloh1089:
	ldr	x21, [x21, _g_rl_ready@GOTPAGEOFF]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	w8, [x21]
	cmp	w8, #0
	cset	w2, ne
Lloh1090:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh1091:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh1092:
	adrp	x8, l__unnamed_cfstring_.173@PAGE
Lloh1093:
	add	x8, x8, l__unnamed_cfstring_.173@PAGEOFF
Lloh1094:
	adrp	x9, l__unnamed_cfstring_@PAGE
Lloh1095:
	add	x9, x9, l__unnamed_cfstring_@PAGEOFF
	str	x0, [sp, #3456]
	str	x9, [sp, #3464]
Lloh1096:
	adrp	x9, l__unnamed_cfstring_.176@PAGE
Lloh1097:
	add	x9, x9, l__unnamed_cfstring_.176@PAGEOFF
	str	x8, [sp, #3096]
	str	x9, [sp, #3104]
Lloh1098:
	adrp	x8, l__unnamed_cfstring_.179@PAGE
Lloh1099:
	add	x8, x8, l__unnamed_cfstring_.179@PAGEOFF
Lloh1100:
	adrp	x9, l__unnamed_cfstring_.182@PAGE
Lloh1101:
	add	x9, x9, l__unnamed_cfstring_.182@PAGEOFF
Lloh1102:
	adrp	x23, ___kCFBooleanFalse@GOTPAGE
Lloh1103:
	ldr	x23, [x23, ___kCFBooleanFalse@GOTPAGEOFF]
	str	x8, [sp, #3472]
	str	x23, [sp, #3480]
Lloh1104:
	adrp	x8, l__unnamed_cfstring_.185@PAGE
Lloh1105:
	add	x8, x8, l__unnamed_cfstring_.185@PAGEOFF
	str	x9, [sp, #3112]
	str	x8, [sp, #3120]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	w8, [x21]
	cmp	w8, #0
Lloh1106:
	adrp	x8, _g_inj_ready@GOTPAGE
Lloh1107:
	ldr	x8, [x8, _g_inj_ready@GOTPAGEOFF]
Lloh1108:
	ldr	w8, [x8]
	ccmp	w8, #0, #4, ne
	cset	w2, ne
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh1109:
	adrp	x8, l__unnamed_cfstring_.188@PAGE
Lloh1110:
	add	x8, x8, l__unnamed_cfstring_.188@PAGEOFF
	str	x0, [sp, #3488]
	str	x23, [sp, #3496]
Lloh1111:
	adrp	x9, l__unnamed_cfstring_.191@PAGE
Lloh1112:
	add	x9, x9, l__unnamed_cfstring_.191@PAGEOFF
	str	x8, [sp, #3128]
	str	x9, [sp, #3136]
Lloh1113:
	adrp	x8, l__unnamed_cfstring_.194@PAGE
Lloh1114:
	add	x8, x8, l__unnamed_cfstring_.194@PAGEOFF
Lloh1115:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh1116:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
	str	x23, [sp, #3504]
	str	x9, [sp, #3512]
Lloh1117:
	adrp	x9, l__unnamed_cfstring_.197@PAGE
Lloh1118:
	add	x9, x9, l__unnamed_cfstring_.197@PAGEOFF
	str	x8, [sp, #3144]
	str	x9, [sp, #3152]
Lloh1119:
	adrp	x8, l__unnamed_cfstring_.200@PAGE
Lloh1120:
	add	x8, x8, l__unnamed_cfstring_.200@PAGEOFF
Lloh1121:
	adrp	x9, l__unnamed_cfstring_.203@PAGE
Lloh1122:
	add	x9, x9, l__unnamed_cfstring_.203@PAGEOFF
	str	x8, [sp, #3520]
	str	x23, [sp, #3528]
Lloh1123:
	adrp	x8, l__unnamed_cfstring_.97@PAGE
Lloh1124:
	add	x8, x8, l__unnamed_cfstring_.97@PAGEOFF
	str	x9, [sp, #3160]
	str	x8, [sp, #3168]
Lloh1125:
	adrp	x8, l__unnamed_cfstring_.206@PAGE
Lloh1126:
	add	x8, x8, l__unnamed_cfstring_.206@PAGEOFF
Lloh1127:
	adrp	x9, l__unnamed_nsconstantintegernumber_@PAGE
Lloh1128:
	add	x9, x9, l__unnamed_nsconstantintegernumber_@PAGEOFF
	str	x23, [sp, #3536]
	str	x9, [sp, #3544]
Lloh1129:
	adrp	x9, l__unnamed_cfstring_.210@PAGE
Lloh1130:
	add	x9, x9, l__unnamed_cfstring_.210@PAGEOFF
	str	x8, [sp, #3176]
	str	x9, [sp, #3184]
Lloh1131:
	adrp	x8, l__unnamed_nsconstantintegernumber_.212@PAGE
Lloh1132:
	add	x8, x8, l__unnamed_nsconstantintegernumber_.212@PAGEOFF
Lloh1133:
	adrp	x9, l__unnamed_cfstring_.215@PAGE
Lloh1134:
	add	x9, x9, l__unnamed_cfstring_.215@PAGEOFF
Lloh1135:
	adrp	x10, l__unnamed_nsconstantintegernumber_.217@PAGE
Lloh1136:
	add	x10, x10, l__unnamed_nsconstantintegernumber_.217@PAGEOFF
	str	x8, [sp, #3552]
	str	x10, [sp, #3560]
Lloh1137:
	adrp	x10, l__unnamed_cfstring_.220@PAGE
Lloh1138:
	add	x10, x10, l__unnamed_cfstring_.220@PAGEOFF
	str	x9, [sp, #3192]
	str	x10, [sp, #3200]
Lloh1139:
	adrp	x9, l__unnamed_cfstring_.223@PAGE
Lloh1140:
	add	x9, x9, l__unnamed_cfstring_.223@PAGEOFF
Lloh1141:
	adrp	x25, l__unnamed_nsconstantintegernumber_.225@PAGE
Lloh1142:
	add	x25, x25, l__unnamed_nsconstantintegernumber_.225@PAGEOFF
	str	x8, [sp, #3568]
	str	x25, [sp, #3576]
Lloh1143:
	adrp	x8, l__unnamed_cfstring_.228@PAGE
Lloh1144:
	add	x8, x8, l__unnamed_cfstring_.228@PAGEOFF
	str	x9, [sp, #3208]
	str	x8, [sp, #3216]
Lloh1145:
	adrp	x8, l__unnamed_cfstring_.231@PAGE
Lloh1146:
	add	x8, x8, l__unnamed_cfstring_.231@PAGEOFF
	str	x25, [sp, #3584]
	str	x25, [sp, #3592]
Lloh1147:
	adrp	x9, l__unnamed_cfstring_.234@PAGE
Lloh1148:
	add	x9, x9, l__unnamed_cfstring_.234@PAGEOFF
	str	x8, [sp, #3224]
	str	x9, [sp, #3232]
Lloh1149:
	adrp	x8, l__unnamed_cfstring_.237@PAGE
Lloh1150:
	add	x8, x8, l__unnamed_cfstring_.237@PAGEOFF
	str	x25, [sp, #3600]
	str	x25, [sp, #3608]
Lloh1151:
	adrp	x9, l__unnamed_cfstring_.240@PAGE
Lloh1152:
	add	x9, x9, l__unnamed_cfstring_.240@PAGEOFF
	str	x8, [sp, #3240]
	str	x9, [sp, #3248]
Lloh1153:
	adrp	x8, l__unnamed_cfstring_.243@PAGE
Lloh1154:
	add	x8, x8, l__unnamed_cfstring_.243@PAGEOFF
	str	x23, [sp, #3616]
	str	x23, [sp, #3624]
Lloh1155:
	adrp	x9, l__unnamed_cfstring_.246@PAGE
Lloh1156:
	add	x9, x9, l__unnamed_cfstring_.246@PAGEOFF
	str	x8, [sp, #3256]
	str	x9, [sp, #3264]
Lloh1157:
	adrp	x8, l__unnamed_cfstring_.249@PAGE
Lloh1158:
	add	x8, x8, l__unnamed_cfstring_.249@PAGEOFF
	str	x8, [sp, #3632]
Lloh1159:
	adrp	x8, l__unnamed_cfstring_.252@PAGE
Lloh1160:
	add	x8, x8, l__unnamed_cfstring_.252@PAGEOFF
	str	x8, [sp, #3272]
Lloh1161:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh1162:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1163:
	ldr	d8, [x8]
	fmov	d0, #12.00000000
	fadd	d0, d8, d0
Lloh1164:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.254@PAGE
Lloh1165:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.254@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #3640]
Lloh1166:
	adrp	x8, l__unnamed_cfstring_.257@PAGE
Lloh1167:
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
Lloh1168:
	adrp	x8, l__unnamed_cfstring_.49@PAGE
Lloh1169:
	add	x8, x8, l__unnamed_cfstring_.49@PAGEOFF
	str	x0, [sp, #3648]
	str	x8, [sp, #3656]
Lloh1170:
	adrp	x8, l__unnamed_cfstring_.260@PAGE
Lloh1171:
	add	x8, x8, l__unnamed_cfstring_.260@PAGEOFF
Lloh1172:
	adrp	x9, l__unnamed_cfstring_.263@PAGE
Lloh1173:
	add	x9, x9, l__unnamed_cfstring_.263@PAGEOFF
	str	x8, [sp, #3288]
	str	x9, [sp, #3296]
Lloh1174:
	adrp	x8, l__unnamed_cfstring_.266@PAGE
Lloh1175:
	add	x8, x8, l__unnamed_cfstring_.266@PAGEOFF
Lloh1176:
	adrp	x9, l__unnamed_cfstring_.269@PAGE
Lloh1177:
	add	x9, x9, l__unnamed_cfstring_.269@PAGEOFF
	str	x25, [sp, #3664]
	str	x25, [sp, #3672]
	str	x8, [sp, #3304]
	str	x9, [sp, #3312]
Lloh1178:
	adrp	x8, l__unnamed_cfstring_.272@PAGE
Lloh1179:
	add	x8, x8, l__unnamed_cfstring_.272@PAGEOFF
	str	x25, [sp, #3680]
	str	x25, [sp, #3688]
Lloh1180:
	adrp	x9, l__unnamed_cfstring_.275@PAGE
Lloh1181:
	add	x9, x9, l__unnamed_cfstring_.275@PAGEOFF
Lloh1182:
	adrp	x10, l__unnamed_cfstring_.278@PAGE
Lloh1183:
	add	x10, x10, l__unnamed_cfstring_.278@PAGEOFF
	str	x8, [sp, #3320]
	str	x9, [sp, #3328]
	str	x25, [sp, #3696]
	str	x23, [sp, #3704]
Lloh1184:
	adrp	x8, l__unnamed_cfstring_.281@PAGE
Lloh1185:
	add	x8, x8, l__unnamed_cfstring_.281@PAGEOFF
	str	x10, [sp, #3336]
	str	x8, [sp, #3344]
Lloh1186:
	adrp	x8, l__unnamed_cfstring_.284@PAGE
Lloh1187:
	add	x8, x8, l__unnamed_cfstring_.284@PAGEOFF
Lloh1188:
	adrp	x9, l__unnamed_cfstring_.287@PAGE
Lloh1189:
	add	x9, x9, l__unnamed_cfstring_.287@PAGEOFF
	str	x25, [sp, #3712]
	str	x25, [sp, #3720]
	str	x8, [sp, #3352]
	str	x9, [sp, #3360]
Lloh1190:
	adrp	x8, l__unnamed_cfstring_.290@PAGE
Lloh1191:
	add	x8, x8, l__unnamed_cfstring_.290@PAGEOFF
	str	x25, [sp, #3728]
	str	x25, [sp, #3736]
Lloh1192:
	adrp	x9, l__unnamed_cfstring_.80@PAGE
Lloh1193:
	add	x9, x9, l__unnamed_cfstring_.80@PAGEOFF
Lloh1194:
	adrp	x10, ___NSArray0__struct@GOTPAGE
Lloh1195:
	ldr	x10, [x10, ___NSArray0__struct@GOTPAGEOFF]
	str	x8, [sp, #3368]
	str	x9, [sp, #3376]
Lloh1196:
	adrp	x8, l__unnamed_cfstring_.293@PAGE
Lloh1197:
	add	x8, x8, l__unnamed_cfstring_.293@PAGEOFF
Lloh1198:
	adrp	x9, l__unnamed_cfstring_.296@PAGE
Lloh1199:
	add	x9, x9, l__unnamed_cfstring_.296@PAGEOFF
	str	x8, [sp, #3384]
	str	x9, [sp, #3392]
Lloh1200:
	adrp	x8, l__unnamed_nsdictionary_.303@PAGE
Lloh1201:
	add	x8, x8, l__unnamed_nsdictionary_.303@PAGEOFF
Lloh1202:
	adrp	x9, l__unnamed_cfstring_.306@PAGE
Lloh1203:
	add	x9, x9, l__unnamed_cfstring_.306@PAGEOFF
	str	x10, [sp, #3744]
	str	x25, [sp, #3752]
	str	x8, [sp, #3760]
	str	x10, [sp, #3768]
Lloh1204:
	adrp	x8, l__unnamed_cfstring_.309@PAGE
Lloh1205:
	add	x8, x8, l__unnamed_cfstring_.309@PAGEOFF
	str	x9, [sp, #3400]
	str	x8, [sp, #3408]
Lloh1206:
	adrp	x8, l__unnamed_cfstring_.312@PAGE
Lloh1207:
	add	x8, x8, l__unnamed_cfstring_.312@PAGEOFF
Lloh1208:
	adrp	x9, l__unnamed_cfstring_.22@PAGE
Lloh1209:
	add	x9, x9, l__unnamed_cfstring_.22@PAGEOFF
	str	x23, [sp, #3776]
	str	x9, [sp, #3784]
Lloh1210:
	adrp	x9, l__unnamed_cfstring_.315@PAGE
Lloh1211:
	add	x9, x9, l__unnamed_cfstring_.315@PAGEOFF
Lloh1212:
	adrp	x10, l__unnamed_cfstring_.318@PAGE
Lloh1213:
	add	x10, x10, l__unnamed_cfstring_.318@PAGEOFF
	str	x8, [sp, #3416]
	str	x9, [sp, #3424]
	str	x25, [sp, #3792]
	str	x23, [sp, #3800]
Lloh1214:
	adrp	x8, l__unnamed_cfstring_.321@PAGE
Lloh1215:
	add	x8, x8, l__unnamed_cfstring_.321@PAGEOFF
	str	x10, [sp, #3432]
	str	x8, [sp, #3440]
Lloh1216:
	adrp	x8, l__unnamed_cfstring_.324@PAGE
Lloh1217:
	add	x8, x8, l__unnamed_cfstring_.324@PAGEOFF
	str	x8, [sp, #3448]
Lloh1218:
	adrp	x8, l__unnamed_nsdictionary_.334@PAGE
Lloh1219:
	add	x8, x8, l__unnamed_nsdictionary_.334@PAGEOFF
	str	x23, [sp, #3808]
	str	x8, [sp, #3816]
Lloh1220:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1221:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh1222:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh1223:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp972:
	add	x2, sp, #3456
	add	x3, sp, #3088
	mov	w4, #46                         ; =0x2e
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp973:
; %bb.4:
Ltmp974:
	mov	x28, x0
	mov	x0, x22
	bl	_objc_release
Ltmp975:
; %bb.5:
Ltmp976:
	mov	x0, x21
	bl	_objc_release
Ltmp977:
; %bb.6:
Ltmp978:
	mov	x0, x20
	bl	_objc_release
Ltmp979:
; %bb.7:
Ltmp980:
	mov	x0, x19
	bl	_objc_release
Ltmp981:
	b	LBB33_292
LBB33_8:
Ltmp984:
	bl	_tg_check_failures
Ltmp985:
; %bb.9:
Ltmp986:
	bl	_tg_validate_bridge_generation
Ltmp987:
; %bb.10:
Ltmp988:
	bl	_tg_refresh_geometry
Ltmp989:
; %bb.11:
	cmp	w0, #1
	b.lt	LBB33_13
; %bb.12:
Ltmp990:
	bl	_tg_schedule_rings
Ltmp991:
LBB33_13:
Ltmp993:
Lloh1224:
	adrp	x0, _gLock@PAGE
Lloh1225:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp994:
; %bb.14:
Lloh1226:
	adrp	x8, _gState@PAGE
Lloh1227:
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
Lloh1228:
	adrp	x1, _gState@PAGE+40
Lloh1229:
	add	x1, x1, _gState@PAGEOFF+40
	add	x0, sp, #1552
	mov	w3, #1536                       ; =0x600
	bl	___memcpy_chk
LBB33_16:
Lloh1230:
	adrp	x8, _gState@PAGE+2352
Lloh1231:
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
Lloh1232:
	adrp	x20, _gState@PAGE+1584
Lloh1233:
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
Lloh1234:
	adrp	x8, _gPointCount@PAGE
Lloh1235:
	ldr	w19, [x8, _gPointCount@PAGEOFF]
Ltmp995:
Lloh1236:
	adrp	x0, _gLock@PAGE
Lloh1237:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp996:
; %bb.20:
Ltmp998:
	bl	_CACurrentMediaTime
Ltmp999:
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
Lloh1238:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh1239:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Lloh1240:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.337@PAGE
Lloh1241:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.337@PAGEOFF]
Ltmp1001:
	str	x1, [sp, #272]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]                  ; 8-byte Folded Spill
Ltmp1002:
; %bb.22:
	str	w26, [sp, #200]                 ; 4-byte Folded Spill
	str	w25, [sp, #192]                 ; 4-byte Folded Spill
	cmp	w21, #1
	b.lt	LBB33_36
; %bb.23:
	mov	x19, #0                         ; =0x0
Lloh1242:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh1243:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
Lloh1244:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.254@PAGE
Lloh1245:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.254@PAGEOFF]
Lloh1246:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh1247:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
	stp	x8, x9, [sp, #288]              ; 16-byte Folded Spill
Lloh1248:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.351@PAGE
Lloh1249:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	add	x8, sp, #1552
	add	x21, x8, #16
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
LBB33_24:                               ; =>This Inner Loop Header: Depth=1
Lloh1250:
	adrp	x8, l__unnamed_cfstring_.340@PAGE
Lloh1251:
	add	x8, x8, l__unnamed_cfstring_.340@PAGEOFF
	str	x8, [sp, #720]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1004:
	ldr	x1, [sp, #296]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1005:
; %bb.25:                               ;   in Loop: Header=BB33_24 Depth=1
	mov	x25, x0
	str	x0, [sp, #752]
Lloh1252:
	adrp	x8, l__unnamed_cfstring_.343@PAGE
Lloh1253:
	add	x8, x8, l__unnamed_cfstring_.343@PAGEOFF
	str	x8, [sp, #728]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldur	d0, [x21, #-16]
Ltmp1006:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1007:
; %bb.26:                               ;   in Loop: Header=BB33_24 Depth=1
	mov	x26, x0
	str	x0, [sp, #760]
Lloh1254:
	adrp	x8, l__unnamed_cfstring_.346@PAGE
Lloh1255:
	add	x8, x8, l__unnamed_cfstring_.346@PAGEOFF
	str	x8, [sp, #736]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldur	d0, [x21, #-8]
Ltmp1008:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1009:
; %bb.27:                               ;   in Loop: Header=BB33_24 Depth=1
	mov	x27, x0
	str	x0, [sp, #768]
Lloh1256:
	adrp	x8, l__unnamed_cfstring_.349@PAGE
Lloh1257:
	add	x8, x8, l__unnamed_cfstring_.349@PAGEOFF
	str	x8, [sp, #744]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [x21], #24
Ltmp1010:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1011:
; %bb.28:                               ;   in Loop: Header=BB33_24 Depth=1
	mov	x28, x0
	str	x0, [sp, #776]
Lloh1258:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1259:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Ltmp1012:
	add	x2, sp, #752
	add	x3, sp, #720
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1013:
; %bb.29:                               ;   in Loop: Header=BB33_24 Depth=1
Ltmp1014:
	mov	x20, x0
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	mov	x1, x24
	mov	x2, x20
	bl	_objc_msgSend
Ltmp1015:
; %bb.30:                               ;   in Loop: Header=BB33_24 Depth=1
Ltmp1017:
	mov	x0, x20
	bl	_objc_release
Ltmp1018:
; %bb.31:                               ;   in Loop: Header=BB33_24 Depth=1
Ltmp1019:
	mov	x0, x28
	bl	_objc_release
Ltmp1020:
; %bb.32:                               ;   in Loop: Header=BB33_24 Depth=1
Ltmp1021:
	mov	x0, x27
	bl	_objc_release
Ltmp1022:
; %bb.33:                               ;   in Loop: Header=BB33_24 Depth=1
Ltmp1023:
	mov	x0, x26
	bl	_objc_release
Ltmp1024:
; %bb.34:                               ;   in Loop: Header=BB33_24 Depth=1
Ltmp1025:
	mov	x0, x25
	bl	_objc_release
Ltmp1026:
; %bb.35:                               ;   in Loop: Header=BB33_24 Depth=1
	add	x19, x19, #1
	ldr	x8, [sp, #240]                  ; 8-byte Folded Reload
	cmp	x8, x19
	b.ne	LBB33_24
LBB33_36:
Lloh1260:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh1261:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Ltmp1027:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]                  ; 8-byte Folded Spill
Ltmp1028:
; %bb.37:
Lloh1262:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.254@PAGE
Lloh1263:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.254@PAGEOFF]
	str	x8, [sp, #288]                  ; 8-byte Folded Spill
	ldr	w8, [sp, #280]                  ; 4-byte Folded Reload
	cmp	w8, #1
	b.lt	LBB33_61
; %bb.38:
	mov	x28, #0                         ; =0x0
Lloh1264:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh1265:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
	str	x8, [sp, #296]                  ; 8-byte Folded Spill
Lloh1266:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh1267:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
	add	x8, sp, #912
	add	x23, x8, #16
Lloh1268:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.351@PAGE
Lloh1269:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	stp	x8, x9, [sp, #216]              ; 16-byte Folded Spill
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
LBB33_39:                               ; =>This Inner Loop Header: Depth=1
Lloh1270:
	adrp	x8, l__unnamed_cfstring_.340@PAGE
Lloh1271:
	add	x8, x8, l__unnamed_cfstring_.340@PAGEOFF
	str	x8, [sp, #576]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1030:
	ldr	x1, [sp, #296]                  ; 8-byte Folded Reload
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
Ltmp1031:
; %bb.40:                               ;   in Loop: Header=BB33_39 Depth=1
	ldr	x8, [sp, #280]                  ; 8-byte Folded Reload
	str	x8, [sp, #648]
Lloh1272:
	adrp	x8, l__unnamed_cfstring_.354@PAGE
Lloh1273:
	add	x8, x8, l__unnamed_cfstring_.354@PAGEOFF
	str	x8, [sp, #584]
	add	x2, x28, #1
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1032:
	ldr	x1, [sp, #296]                  ; 8-byte Folded Reload
	str	x2, [sp, #264]                  ; 8-byte Folded Spill
                                        ; kill: def $w2 killed $w2 killed $x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]                  ; 8-byte Folded Spill
Ltmp1033:
; %bb.41:                               ;   in Loop: Header=BB33_39 Depth=1
	ldr	x8, [sp, #272]                  ; 8-byte Folded Reload
	str	x8, [sp, #656]
Lloh1274:
	adrp	x8, l__unnamed_cfstring_.343@PAGE
Lloh1275:
	add	x8, x8, l__unnamed_cfstring_.343@PAGEOFF
	str	x8, [sp, #592]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldur	d0, [x23, #-16]
Ltmp1034:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1035:
; %bb.42:                               ;   in Loop: Header=BB33_39 Depth=1
	mov	x19, x0
	str	x0, [sp, #664]
Lloh1276:
	adrp	x8, l__unnamed_cfstring_.346@PAGE
Lloh1277:
	add	x8, x8, l__unnamed_cfstring_.346@PAGEOFF
	str	x8, [sp, #600]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldur	d0, [x23, #-8]
Ltmp1036:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1037:
; %bb.43:                               ;   in Loop: Header=BB33_39 Depth=1
	mov	x22, x0
	str	x0, [sp, #672]
Lloh1278:
	adrp	x8, l__unnamed_cfstring_.349@PAGE
Lloh1279:
	add	x8, x8, l__unnamed_cfstring_.349@PAGEOFF
	str	x8, [sp, #608]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [x23, #16]
Ltmp1038:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1039:
; %bb.44:                               ;   in Loop: Header=BB33_39 Depth=1
	mov	x27, x0
	str	x0, [sp, #680]
Lloh1280:
	adrp	x8, l__unnamed_cfstring_.357@PAGE
Lloh1281:
	add	x8, x8, l__unnamed_cfstring_.357@PAGEOFF
	str	x8, [sp, #616]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	w2, [x23]
Ltmp1040:
	ldr	x1, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1041:
; %bb.45:                               ;   in Loop: Header=BB33_39 Depth=1
	mov	x25, x0
	str	x0, [sp, #688]
Lloh1282:
	adrp	x8, l__unnamed_cfstring_.360@PAGE
Lloh1283:
	add	x8, x8, l__unnamed_cfstring_.360@PAGEOFF
	str	x8, [sp, #624]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [x23, #8]
Ltmp1042:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1043:
; %bb.46:                               ;   in Loop: Header=BB33_39 Depth=1
	mov	x26, x0
	str	x0, [sp, #696]
Lloh1284:
	adrp	x8, l__unnamed_cfstring_.117@PAGE
Lloh1285:
	add	x8, x8, l__unnamed_cfstring_.117@PAGEOFF
	str	x8, [sp, #632]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	add	x8, sp, #848
	add	x8, x8, x28, lsl #2
	ldr	w8, [x8]
	cmp	w8, #0
	cset	w2, ne
Ltmp1044:
	ldr	x1, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1045:
; %bb.47:                               ;   in Loop: Header=BB33_39 Depth=1
	mov	x24, x0
	str	x0, [sp, #704]
Lloh1286:
	adrp	x8, l__unnamed_cfstring_.363@PAGE
Lloh1287:
	add	x8, x8, l__unnamed_cfstring_.363@PAGEOFF
	str	x8, [sp, #640]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	add	x8, sp, #784
	add	x8, x8, x28, lsl #2
	ldr	w8, [x8]
	cmp	w8, #0
	cset	w2, ne
Ltmp1046:
	ldr	x1, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1047:
; %bb.48:                               ;   in Loop: Header=BB33_39 Depth=1
	mov	x28, x0
	str	x0, [sp, #712]
Lloh1288:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1289:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Ltmp1048:
	add	x2, sp, #648
	add	x3, sp, #576
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	mov	w4, #9                          ; =0x9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1049:
; %bb.49:                               ;   in Loop: Header=BB33_39 Depth=1
Ltmp1050:
	mov	x20, x0
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
Ltmp1051:
; %bb.50:                               ;   in Loop: Header=BB33_39 Depth=1
Ltmp1053:
	mov	x0, x20
	bl	_objc_release
Ltmp1054:
; %bb.51:                               ;   in Loop: Header=BB33_39 Depth=1
Ltmp1055:
	mov	x0, x28
	bl	_objc_release
Ltmp1056:
; %bb.52:                               ;   in Loop: Header=BB33_39 Depth=1
Ltmp1057:
	mov	x0, x24
	bl	_objc_release
Ltmp1058:
; %bb.53:                               ;   in Loop: Header=BB33_39 Depth=1
Ltmp1059:
	mov	x0, x26
	bl	_objc_release
Ltmp1060:
; %bb.54:                               ;   in Loop: Header=BB33_39 Depth=1
Ltmp1061:
	mov	x0, x25
	bl	_objc_release
Ltmp1062:
; %bb.55:                               ;   in Loop: Header=BB33_39 Depth=1
Ltmp1063:
	mov	x0, x27
	bl	_objc_release
Ltmp1064:
; %bb.56:                               ;   in Loop: Header=BB33_39 Depth=1
Ltmp1065:
	mov	x0, x22
	bl	_objc_release
Ltmp1066:
; %bb.57:                               ;   in Loop: Header=BB33_39 Depth=1
Ltmp1067:
	mov	x0, x19
	bl	_objc_release
Ltmp1068:
; %bb.58:                               ;   in Loop: Header=BB33_39 Depth=1
Ltmp1069:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1070:
; %bb.59:                               ;   in Loop: Header=BB33_39 Depth=1
Ltmp1071:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1072:
; %bb.60:                               ;   in Loop: Header=BB33_39 Depth=1
	add	x23, x23, #40
	ldr	x9, [sp, #264]                  ; 8-byte Folded Reload
	mov	x28, x9
	ldr	x8, [sp, #232]                  ; 8-byte Folded Reload
	cmp	x8, x9
	b.ne	LBB33_39
LBB33_61:
Lloh1290:
	adrp	x8, l__unnamed_cfstring_.200@PAGE
Lloh1291:
	add	x8, x8, l__unnamed_cfstring_.200@PAGEOFF
Lloh1292:
	adrp	x9, l__unnamed_cfstring_.366@PAGE
Lloh1293:
	add	x9, x9, l__unnamed_cfstring_.366@PAGEOFF
	ldr	w10, [sp, #212]                 ; 4-byte Folded Reload
	cmp	w10, #1
	csel	x8, x9, x8, eq
Lloh1294:
	adrp	x9, l__unnamed_cfstring_.97@PAGE
Lloh1295:
	add	x9, x9, l__unnamed_cfstring_.97@PAGEOFF
	cmp	w10, #2
	csel	x0, x9, x8, eq
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
	bl	_objc_retain
Lloh1296:
	adrp	x8, l__unnamed_cfstring_.299@PAGE
Lloh1297:
	add	x8, x8, l__unnamed_cfstring_.299@PAGEOFF
	str	x8, [sp, #512]
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1073:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	mov.16b	v0, v10
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1074:
; %bb.62:
	mov	x19, x0
	str	x0, [sp, #544]
Lloh1298:
	adrp	x8, l__unnamed_cfstring_.106@PAGE
Lloh1299:
	add	x8, x8, l__unnamed_cfstring_.106@PAGEOFF
	str	x8, [sp, #520]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1300:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh1301:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
Ltmp1075:
	mov	x1, x26
	ldr	w2, [sp, #200]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1076:
; %bb.63:
	mov	x20, x0
	str	x0, [sp, #552]
Lloh1302:
	adrp	x8, l__unnamed_cfstring_.117@PAGE
Lloh1303:
	add	x8, x8, l__unnamed_cfstring_.117@PAGEOFF
	str	x8, [sp, #528]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1077:
	mov	x1, x26
	ldr	w2, [sp, #192]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1078:
; %bb.64:
	mov	x21, x0
Lloh1304:
	adrp	x8, l__unnamed_cfstring_.114@PAGE
Lloh1305:
	add	x8, x8, l__unnamed_cfstring_.114@PAGEOFF
	str	x8, [sp, #536]
	str	x0, [sp, #560]
	ldr	x8, [sp, #256]                  ; 8-byte Folded Reload
	str	x8, [sp, #568]
Lloh1306:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1307:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh1308:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh1309:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp1079:
	add	x2, sp, #544
	add	x3, sp, #512
	str	x1, [sp, #192]                  ; 8-byte Folded Spill
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]                  ; 8-byte Folded Spill
Ltmp1080:
; %bb.65:
Ltmp1082:
	mov	x0, x21
	bl	_objc_release
Ltmp1083:
; %bb.66:
Ltmp1084:
	mov	x0, x20
	bl	_objc_release
Ltmp1085:
; %bb.67:
Ltmp1086:
	mov	x0, x19
	bl	_objc_release
Ltmp1087:
; %bb.68:
Lloh1310:
	adrp	x8, l__unnamed_cfstring_.49@PAGE
Lloh1311:
	add	x8, x8, l__unnamed_cfstring_.49@PAGEOFF
Lloh1312:
	adrp	x9, l__unnamed_cfstring_.46@PAGE
Lloh1313:
	add	x9, x9, l__unnamed_cfstring_.46@PAGEOFF
	ldr	w10, [sp, #188]                 ; 4-byte Folded Reload
	cmp	w10, #1
	csel	x0, x9, x8, eq
	str	x0, [sp, #272]                  ; 8-byte Folded Spill
	bl	_objc_retain
Lloh1314:
	adrp	x8, _gRingLayers@PAGE
Lloh1315:
	ldr	x0, [x8, _gRingLayers@PAGEOFF]
	adrp	x19, _OBJC_SELECTOR_REFERENCES_.368@PAGE
	cbz	x0, LBB33_71
; %bb.69:
	ldr	x1, [x19, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
Ltmp1088:
	bl	_objc_msgSend
Ltmp1089:
; %bb.70:
	mov	x22, x0
	b	LBB33_72
LBB33_71:
	mov	x22, #0                         ; =0x0
LBB33_72:
Lloh1316:
	adrp	x8, _gBlockWindows@PAGE
Lloh1317:
	ldr	x0, [x8, _gBlockWindows@PAGEOFF]
	cbz	x0, LBB33_75
; %bb.73:
	ldr	x1, [x19, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
Ltmp1091:
	bl	_objc_msgSend
Ltmp1092:
; %bb.74:
	str	x0, [sp, #232]                  ; 8-byte Folded Spill
	b	LBB33_76
LBB33_75:
	str	xzr, [sp, #232]                 ; 8-byte Folded Spill
LBB33_76:
Lloh1318:
	adrp	x8, _gBlockerShownCount@PAGE
Lloh1319:
	ldrsw	x8, [x8, _gBlockerShownCount@PAGEOFF]
	str	x8, [sp, #280]                  ; 8-byte Folded Spill
	adrp	x21, _gWin@PAGE
	ldr	x0, [x21, _gWin@PAGEOFF]
	adrp	x20, _OBJC_SELECTOR_REFERENCES_.372@PAGE
	cbz	x0, LBB33_81
; %bb.77:
	mov	x23, x22
Lloh1320:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.370@PAGE
Lloh1321:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
	mov	w22, #1                         ; =0x1
Ltmp1094:
	bl	_objc_msgSend
Ltmp1095:
; %bb.78:
	mov	x19, x0
	ldr	x0, [x21, _gWin@PAGEOFF]
	ldr	x1, [x20, _OBJC_SELECTOR_REFERENCES_.372@PAGEOFF]
Ltmp1096:
	mov	x22, x19
	bl	_objc_msgSend
Ltmp1097:
; %bb.79:
	str	w0, [sp, #216]                  ; 4-byte Folded Spill
LBB33_80:
	mov	x22, x23
	b	LBB33_82
LBB33_81:
	str	wzr, [sp, #216]                 ; 4-byte Folded Spill
	mov	w19, #1                         ; =0x1
LBB33_82:
Lloh1322:
	adrp	x8, _gRoot@PAGE
Lloh1323:
	ldr	x0, [x8, _gRoot@PAGEOFF]
	str	w19, [sp, #224]                 ; 4-byte Folded Spill
	cbz	x0, LBB33_87
; %bb.83:
	ldr	x1, [x20, _OBJC_SELECTOR_REFERENCES_.372@PAGEOFF]
Ltmp1099:
	bl	_objc_msgSend
Ltmp1100:
; %bb.84:
	str	w0, [sp, #200]                  ; 4-byte Folded Spill
	b	LBB33_88
LBB33_85:
Ltmp1101:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB33_310
; %bb.86:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB33_87:
	str	wzr, [sp, #200]                 ; 4-byte Folded Spill
LBB33_88:
Lloh1324:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.373@PAGE
Lloh1325:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.373@PAGEOFF]
Lloh1326:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.375@PAGE
Lloh1327:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.375@PAGEOFF]
Ltmp1102:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1103:
; %bb.89:
	mov	x28, x0
Lloh1328:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.377@PAGE
Lloh1329:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
Ltmp1104:
Lloh1330:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh1331:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh1332:
	adrp	x3, l__unnamed_cfstring_.68@PAGE
Lloh1333:
	add	x3, x3, l__unnamed_cfstring_.68@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1105:
; %bb.90:
Ltmp1106:
Lloh1334:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh1335:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
Lloh1336:
	adrp	x3, l__unnamed_cfstring_.173@PAGE
Lloh1337:
	add	x3, x3, l__unnamed_cfstring_.173@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1107:
; %bb.91:
Ltmp1108:
Lloh1338:
	adrp	x2, l__unnamed_cfstring_.179@PAGE
Lloh1339:
	add	x2, x2, l__unnamed_cfstring_.179@PAGEOFF
Lloh1340:
	adrp	x3, l__unnamed_cfstring_.176@PAGE
Lloh1341:
	add	x3, x3, l__unnamed_cfstring_.176@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1109:
; %bb.92:
Ltmp1110:
Lloh1342:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh1343:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh1344:
	adrp	x3, l__unnamed_cfstring_.182@PAGE
Lloh1345:
	add	x3, x3, l__unnamed_cfstring_.182@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1111:
; %bb.93:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1346:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1347:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1348:
	ldr	w8, [x8]
	cmp	w8, #0
Lloh1349:
	adrp	x8, _g_inj_ready@GOTPAGE
Lloh1350:
	ldr	x8, [x8, _g_inj_ready@GOTPAGEOFF]
Lloh1351:
	ldr	w8, [x8]
	ccmp	w8, #0, #4, ne
	cset	w2, ne
Ltmp1112:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1113:
; %bb.94:
Ltmp1114:
	mov	x19, x0
Lloh1352:
	adrp	x3, l__unnamed_cfstring_.185@PAGE
Lloh1353:
	add	x3, x3, l__unnamed_cfstring_.185@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1115:
; %bb.95:
Ltmp1116:
	mov	x0, x19
	bl	_objc_release
Ltmp1117:
; %bb.96:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1354:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh1355:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
Ltmp1118:
	ldr	w8, [sp, #184]                  ; 4-byte Folded Reload
	and	w2, w8, #0x1
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1119:
; %bb.97:
Ltmp1120:
	mov	x19, x0
Lloh1356:
	adrp	x3, l__unnamed_cfstring_.188@PAGE
Lloh1357:
	add	x3, x3, l__unnamed_cfstring_.188@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1121:
; %bb.98:
Ltmp1122:
	mov	x0, x19
	bl	_objc_release
Ltmp1123:
; %bb.99:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1124:
	ldr	w8, [sp, #180]                  ; 4-byte Folded Reload
	and	w2, w8, #0x1
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1125:
; %bb.100:
Ltmp1126:
	mov	x19, x0
Lloh1358:
	adrp	x3, l__unnamed_cfstring_.191@PAGE
Lloh1359:
	add	x3, x3, l__unnamed_cfstring_.191@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1127:
; %bb.101:
Ltmp1128:
	mov	x0, x19
	bl	_objc_release
Ltmp1129:
; %bb.102:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1130:
	ldr	w8, [sp, #176]                  ; 4-byte Folded Reload
	and	w2, w8, #0x1
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1131:
; %bb.103:
Ltmp1132:
	mov	x19, x0
Lloh1360:
	adrp	x3, l__unnamed_cfstring_.194@PAGE
Lloh1361:
	add	x3, x3, l__unnamed_cfstring_.194@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1133:
; %bb.104:
Ltmp1134:
	mov	x0, x19
	bl	_objc_release
Ltmp1135:
; %bb.105:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1136:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1137:
; %bb.106:
Ltmp1138:
	mov	x19, x0
Lloh1362:
	adrp	x3, l__unnamed_cfstring_.206@PAGE
Lloh1363:
	add	x3, x3, l__unnamed_cfstring_.206@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1139:
; %bb.107:
Ltmp1140:
	mov	x0, x19
	bl	_objc_release
Ltmp1141:
; %bb.108:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1142:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1143:
; %bb.109:
Ltmp1144:
	mov	x19, x0
Lloh1364:
	adrp	x3, l__unnamed_cfstring_.210@PAGE
Lloh1365:
	add	x3, x3, l__unnamed_cfstring_.210@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1145:
; %bb.110:
Ltmp1146:
	mov	x0, x19
	bl	_objc_release
Ltmp1147:
; %bb.111:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1148:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	mov.16b	v0, v15
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1149:
; %bb.112:
Ltmp1150:
	mov	x19, x0
Lloh1366:
	adrp	x3, l__unnamed_cfstring_.215@PAGE
Lloh1367:
	add	x3, x3, l__unnamed_cfstring_.215@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1151:
; %bb.113:
Ltmp1152:
	mov	x0, x19
	bl	_objc_release
Ltmp1153:
; %bb.114:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1154:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	mov.16b	v0, v13
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1155:
; %bb.115:
Ltmp1156:
	mov	x19, x0
Lloh1368:
	adrp	x3, l__unnamed_cfstring_.220@PAGE
Lloh1369:
	add	x3, x3, l__unnamed_cfstring_.220@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1157:
; %bb.116:
Ltmp1158:
	mov	x0, x19
	bl	_objc_release
Ltmp1159:
; %bb.117:
Ltmp1160:
Lloh1370:
	adrp	x3, l__unnamed_cfstring_.197@PAGE
Lloh1371:
	add	x3, x3, l__unnamed_cfstring_.197@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	ldr	x2, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1161:
; %bb.118:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	w8, [sp, #212]                  ; 4-byte Folded Reload
	cmp	w8, #0
	cset	w2, ne
Ltmp1162:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1163:
; %bb.119:
Ltmp1164:
	mov	x19, x0
Lloh1372:
	adrp	x3, l__unnamed_cfstring_.203@PAGE
Lloh1373:
	add	x3, x3, l__unnamed_cfstring_.203@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1165:
; %bb.120:
Ltmp1166:
	mov	x0, x19
	bl	_objc_release
Ltmp1167:
; %bb.121:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1168:
	ldr	w8, [sp, #172]                  ; 4-byte Folded Reload
	and	w2, w8, #0x1
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1169:
; %bb.122:
Ltmp1170:
	mov	x19, x0
Lloh1374:
	adrp	x3, l__unnamed_cfstring_.97@PAGE
Lloh1375:
	add	x3, x3, l__unnamed_cfstring_.97@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1171:
; %bb.123:
Ltmp1172:
	mov	x0, x19
	bl	_objc_release
Ltmp1173:
; %bb.124:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1174:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	mov.16b	v0, v14
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1175:
; %bb.125:
Ltmp1176:
	mov	x19, x0
Lloh1376:
	adrp	x3, l__unnamed_cfstring_.223@PAGE
Lloh1377:
	add	x3, x3, l__unnamed_cfstring_.223@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1177:
; %bb.126:
Ltmp1178:
	mov	x0, x19
	bl	_objc_release
Ltmp1179:
; %bb.127:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1180:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	mov.16b	v0, v12
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1181:
; %bb.128:
Ltmp1182:
	mov	x19, x0
Lloh1378:
	adrp	x3, l__unnamed_cfstring_.228@PAGE
Lloh1379:
	add	x3, x3, l__unnamed_cfstring_.228@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1183:
; %bb.129:
Ltmp1184:
	mov	x0, x19
	bl	_objc_release
Ltmp1185:
; %bb.130:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	fcvtzs	x2, d11
Lloh1380:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.125@PAGE
Lloh1381:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.125@PAGEOFF]
Ltmp1186:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1187:
; %bb.131:
Ltmp1188:
	mov	x19, x0
Lloh1382:
	adrp	x3, l__unnamed_cfstring_.231@PAGE
Lloh1383:
	add	x3, x3, l__unnamed_cfstring_.231@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1189:
; %bb.132:
Ltmp1190:
	mov	x0, x19
	bl	_objc_release
Ltmp1191:
; %bb.133:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #160]                  ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1192:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1193:
; %bb.134:
Ltmp1194:
	mov	x19, x0
Lloh1384:
	adrp	x3, l__unnamed_cfstring_.234@PAGE
Lloh1385:
	add	x3, x3, l__unnamed_cfstring_.234@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1195:
; %bb.135:
Ltmp1196:
	mov	x0, x19
	bl	_objc_release
Ltmp1197:
; %bb.136:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #152]                  ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1198:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1199:
; %bb.137:
Ltmp1200:
	mov	x19, x0
Lloh1386:
	adrp	x3, l__unnamed_cfstring_.380@PAGE
Lloh1387:
	add	x3, x3, l__unnamed_cfstring_.380@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1201:
; %bb.138:
Ltmp1202:
	mov	x0, x19
	bl	_objc_release
Ltmp1203:
; %bb.139:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1204:
	mov	x1, x26
	ldr	w2, [sp, #148]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1205:
; %bb.140:
Ltmp1206:
	mov	x19, x0
Lloh1388:
	adrp	x3, l__unnamed_cfstring_.237@PAGE
Lloh1389:
	add	x3, x3, l__unnamed_cfstring_.237@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1207:
; %bb.141:
Ltmp1208:
	mov	x0, x19
	bl	_objc_release
Ltmp1209:
; %bb.142:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	adrp	x8, _gWindowShown@PAGE
	ldrb	w2, [x8, _gWindowShown@PAGEOFF]
Ltmp1210:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1211:
; %bb.143:
Ltmp1212:
	mov	x19, x0
Lloh1390:
	adrp	x3, l__unnamed_cfstring_.240@PAGE
Lloh1391:
	add	x3, x3, l__unnamed_cfstring_.240@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1213:
; %bb.144:
Ltmp1214:
	mov	x0, x19
	bl	_objc_release
Ltmp1215:
; %bb.145:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	x8, [x21, _gWin@PAGEOFF]
	cmp	x8, #0
	cset	w2, ne
Ltmp1216:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1217:
; %bb.146:
Ltmp1218:
	mov	x19, x0
Lloh1392:
	adrp	x3, l__unnamed_cfstring_.243@PAGE
Lloh1393:
	add	x3, x3, l__unnamed_cfstring_.243@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1219:
; %bb.147:
Ltmp1220:
	mov	x0, x19
	bl	_objc_release
Ltmp1221:
; %bb.148:
Ltmp1222:
Lloh1394:
	adrp	x2, l__unnamed_cfstring_.249@PAGE
Lloh1395:
	add	x2, x2, l__unnamed_cfstring_.249@PAGEOFF
Lloh1396:
	adrp	x3, l__unnamed_cfstring_.246@PAGE
Lloh1397:
	add	x3, x3, l__unnamed_cfstring_.246@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1223:
; %bb.149:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1398:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh1399:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh1400:
	ldr	d9, [x8]
	fmov	d0, #12.00000000
	fadd	d8, d9, d0
Ltmp1224:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1225:
; %bb.150:
Ltmp1226:
	mov	x19, x0
Lloh1401:
	adrp	x3, l__unnamed_cfstring_.252@PAGE
Lloh1402:
	add	x3, x3, l__unnamed_cfstring_.252@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1227:
; %bb.151:
Ltmp1228:
	mov	x0, x19
	bl	_objc_release
Ltmp1229:
; %bb.152:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	fmov	d0, #5.00000000
	fadd	d0, d9, d0
Ltmp1230:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1231:
; %bb.153:
Ltmp1232:
	mov	x19, x0
Lloh1403:
	adrp	x3, l__unnamed_cfstring_.257@PAGE
Lloh1404:
	add	x3, x3, l__unnamed_cfstring_.257@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1233:
; %bb.154:
Ltmp1234:
	mov	x0, x19
	bl	_objc_release
Ltmp1235:
; %bb.155:
Ltmp1236:
Lloh1405:
	adrp	x3, l__unnamed_cfstring_.260@PAGE
Lloh1406:
	add	x3, x3, l__unnamed_cfstring_.260@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	ldr	x2, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1237:
; %bb.156:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1238:
	mov	x1, x26
	ldr	w2, [sp, #208]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1239:
; %bb.157:
Ltmp1240:
	mov	x19, x0
Lloh1407:
	adrp	x3, l__unnamed_cfstring_.263@PAGE
Lloh1408:
	add	x3, x3, l__unnamed_cfstring_.263@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1241:
; %bb.158:
Ltmp1242:
	mov	x0, x19
	bl	_objc_release
Ltmp1243:
; %bb.159:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1244:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1245:
; %bb.160:
Ltmp1246:
	mov	x19, x0
Lloh1409:
	adrp	x3, l__unnamed_cfstring_.266@PAGE
Lloh1410:
	add	x3, x3, l__unnamed_cfstring_.266@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1247:
; %bb.161:
Ltmp1248:
	mov	x0, x19
	bl	_objc_release
Ltmp1249:
; %bb.162:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1250:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1251:
; %bb.163:
Ltmp1252:
	mov	x19, x0
Lloh1411:
	adrp	x3, l__unnamed_cfstring_.269@PAGE
Lloh1412:
	add	x3, x3, l__unnamed_cfstring_.269@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1253:
; %bb.164:
Ltmp1254:
	mov	x0, x19
	bl	_objc_release
Ltmp1255:
; %bb.165:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1256:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1257:
; %bb.166:
Ltmp1258:
	mov	x19, x0
Lloh1413:
	adrp	x3, l__unnamed_cfstring_.272@PAGE
Lloh1414:
	add	x3, x3, l__unnamed_cfstring_.272@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1259:
; %bb.167:
Ltmp1260:
	mov	x0, x19
	bl	_objc_release
Ltmp1261:
; %bb.168:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1262:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1263:
; %bb.169:
Ltmp1264:
	mov	x19, x0
Lloh1415:
	adrp	x3, l__unnamed_cfstring_.275@PAGE
Lloh1416:
	add	x3, x3, l__unnamed_cfstring_.275@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1265:
; %bb.170:
Ltmp1266:
	mov	x0, x19
	bl	_objc_release
Ltmp1267:
; %bb.171:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	w8, [sp, #108]                  ; 4-byte Folded Reload
	cmp	w8, #0
	cset	w2, ne
Ltmp1268:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1269:
; %bb.172:
Ltmp1270:
	mov	x19, x0
Lloh1417:
	adrp	x3, l__unnamed_cfstring_.278@PAGE
Lloh1418:
	add	x3, x3, l__unnamed_cfstring_.278@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1271:
; %bb.173:
Ltmp1272:
	mov	x0, x19
	bl	_objc_release
Ltmp1273:
; %bb.174:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #96]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1274:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1275:
; %bb.175:
Ltmp1276:
	mov	x19, x0
Lloh1419:
	adrp	x3, l__unnamed_cfstring_.281@PAGE
Lloh1420:
	add	x3, x3, l__unnamed_cfstring_.281@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1277:
; %bb.176:
Ltmp1278:
	mov	x0, x19
	bl	_objc_release
Ltmp1279:
; %bb.177:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #88]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1280:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1281:
; %bb.178:
Ltmp1282:
	mov	x19, x0
Lloh1421:
	adrp	x3, l__unnamed_cfstring_.284@PAGE
Lloh1422:
	add	x3, x3, l__unnamed_cfstring_.284@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1283:
; %bb.179:
Ltmp1284:
	mov	x0, x19
	bl	_objc_release
Ltmp1285:
; %bb.180:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #80]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1286:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1287:
; %bb.181:
Ltmp1288:
	mov	x19, x0
Lloh1423:
	adrp	x3, l__unnamed_cfstring_.287@PAGE
Lloh1424:
	add	x3, x3, l__unnamed_cfstring_.287@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1289:
; %bb.182:
Ltmp1290:
	mov	x0, x19
	bl	_objc_release
Ltmp1291:
; %bb.183:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #72]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1292:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1293:
; %bb.184:
Ltmp1294:
	mov	x19, x0
Lloh1425:
	adrp	x3, l__unnamed_cfstring_.290@PAGE
Lloh1426:
	add	x3, x3, l__unnamed_cfstring_.290@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1295:
; %bb.185:
Ltmp1296:
	mov	x0, x19
	bl	_objc_release
Ltmp1297:
; %bb.186:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #64]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1298:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1299:
; %bb.187:
Ltmp1300:
	mov	x19, x0
Lloh1427:
	adrp	x3, l__unnamed_cfstring_.383@PAGE
Lloh1428:
	add	x3, x3, l__unnamed_cfstring_.383@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1301:
; %bb.188:
Ltmp1302:
	mov	x0, x19
	bl	_objc_release
Ltmp1303:
; %bb.189:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #56]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1304:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1305:
; %bb.190:
Ltmp1306:
	mov	x19, x0
Lloh1429:
	adrp	x3, l__unnamed_cfstring_.386@PAGE
Lloh1430:
	add	x3, x3, l__unnamed_cfstring_.386@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1307:
; %bb.191:
Ltmp1308:
	mov	x0, x19
	bl	_objc_release
Ltmp1309:
; %bb.192:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1431:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.388@PAGE
Lloh1432:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.388@PAGEOFF]
Ltmp1310:
	mov	x1, x23
	ldr	x2, [sp, #232]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1311:
; %bb.193:
Ltmp1312:
	mov	x19, x0
Lloh1433:
	adrp	x3, l__unnamed_cfstring_.391@PAGE
Lloh1434:
	add	x3, x3, l__unnamed_cfstring_.391@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1313:
; %bb.194:
Ltmp1314:
	mov	x0, x19
	bl	_objc_release
Ltmp1315:
; %bb.195:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1316:
	mov	x1, x23
	ldr	x2, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1317:
; %bb.196:
Ltmp1318:
	mov	x19, x0
Lloh1435:
	adrp	x3, l__unnamed_cfstring_.394@PAGE
Lloh1436:
	add	x3, x3, l__unnamed_cfstring_.394@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1319:
; %bb.197:
Ltmp1320:
	mov	x0, x19
	bl	_objc_release
Ltmp1321:
; %bb.198:
Ltmp1322:
Lloh1437:
	adrp	x2, l__unnamed_cfstring_.397@PAGE
Lloh1438:
	add	x2, x2, l__unnamed_cfstring_.397@PAGEOFF
Lloh1439:
	adrp	x3, l__unnamed_cfstring_.400@PAGE
Lloh1440:
	add	x3, x3, l__unnamed_cfstring_.400@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1323:
; %bb.199:
Ltmp1324:
Lloh1441:
	adrp	x2, l__unnamed_cfstring_.403@PAGE
Lloh1442:
	add	x2, x2, l__unnamed_cfstring_.403@PAGEOFF
Lloh1443:
	adrp	x3, l__unnamed_cfstring_.406@PAGE
Lloh1444:
	add	x3, x3, l__unnamed_cfstring_.406@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1325:
; %bb.200:
Ltmp1326:
Lloh1445:
	adrp	x2, l__unnamed_cfstring_.409@PAGE
Lloh1446:
	add	x2, x2, l__unnamed_cfstring_.409@PAGEOFF
Lloh1447:
	adrp	x3, l__unnamed_cfstring_.412@PAGE
Lloh1448:
	add	x3, x3, l__unnamed_cfstring_.412@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1327:
; %bb.201:
Ltmp1328:
Lloh1449:
	adrp	x2, l__unnamed_cfstring_.415@PAGE
Lloh1450:
	add	x2, x2, l__unnamed_cfstring_.415@PAGEOFF
Lloh1451:
	adrp	x3, l__unnamed_cfstring_.418@PAGE
Lloh1452:
	add	x3, x3, l__unnamed_cfstring_.418@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1329:
; %bb.202:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1330:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1331:
; %bb.203:
Ltmp1332:
	mov	x19, x0
Lloh1453:
	adrp	x3, l__unnamed_cfstring_.421@PAGE
Lloh1454:
	add	x3, x3, l__unnamed_cfstring_.421@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1333:
; %bb.204:
Ltmp1334:
	mov	x0, x19
	bl	_objc_release
Ltmp1335:
; %bb.205:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	w8, [sp, #212]                  ; 4-byte Folded Reload
	cmp	w8, #1
	cset	w8, eq
	ldr	x9, [sp, #280]                  ; 8-byte Folded Reload
	cmp	w9, #0
	ldr	w9, [sp, #204]                  ; 4-byte Folded Reload
	bic	w8, w8, w9
	csel	w2, wzr, w8, le
Ltmp1336:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1337:
; %bb.206:
Ltmp1338:
	mov	x19, x0
Lloh1455:
	adrp	x3, l__unnamed_cfstring_.424@PAGE
Lloh1456:
	add	x3, x3, l__unnamed_cfstring_.424@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1339:
; %bb.207:
	ldr	w8, [sp, #212]                  ; 4-byte Folded Reload
	cmp	w8, #1
	cset	w21, eq
Ltmp1340:
	mov	x0, x19
	bl	_objc_release
Ltmp1341:
; %bb.208:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1342:
	mov	x1, x26
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1343:
; %bb.209:
Ltmp1344:
	mov	x19, x0
Lloh1457:
	adrp	x3, l__unnamed_cfstring_.427@PAGE
Lloh1458:
	add	x3, x3, l__unnamed_cfstring_.427@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1345:
; %bb.210:
Ltmp1346:
	mov	x0, x19
	bl	_objc_release
Ltmp1347:
; %bb.211:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #48]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1348:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1349:
; %bb.212:
Ltmp1350:
	mov	x19, x0
Lloh1459:
	adrp	x3, l__unnamed_cfstring_.430@PAGE
Lloh1460:
	add	x3, x3, l__unnamed_cfstring_.430@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1351:
; %bb.213:
Ltmp1352:
	mov	x0, x19
	bl	_objc_release
Ltmp1353:
; %bb.214:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #40]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1354:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1355:
; %bb.215:
Ltmp1356:
	mov	x19, x0
Lloh1461:
	adrp	x3, l__unnamed_cfstring_.433@PAGE
Lloh1462:
	add	x3, x3, l__unnamed_cfstring_.433@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1357:
; %bb.216:
Ltmp1358:
	mov	x0, x19
	bl	_objc_release
Ltmp1359:
; %bb.217:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #32]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1360:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1361:
; %bb.218:
Ltmp1362:
	mov	x19, x0
Lloh1463:
	adrp	x3, l__unnamed_cfstring_.436@PAGE
Lloh1464:
	add	x3, x3, l__unnamed_cfstring_.436@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1363:
; %bb.219:
Ltmp1364:
	mov	x0, x19
	bl	_objc_release
Ltmp1365:
; %bb.220:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #24]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1366:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1367:
; %bb.221:
Ltmp1368:
	mov	x19, x0
Lloh1465:
	adrp	x3, l__unnamed_cfstring_.439@PAGE
Lloh1466:
	add	x3, x3, l__unnamed_cfstring_.439@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1369:
; %bb.222:
Ltmp1370:
	mov	x0, x19
	bl	_objc_release
Ltmp1371:
; %bb.223:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #16]                   ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1372:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1373:
; %bb.224:
Ltmp1374:
	mov	x19, x0
Lloh1467:
	adrp	x3, l__unnamed_cfstring_.442@PAGE
Lloh1468:
	add	x3, x3, l__unnamed_cfstring_.442@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1375:
; %bb.225:
Ltmp1376:
	mov	x0, x19
	bl	_objc_release
Ltmp1377:
; %bb.226:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	adrp	x8, _gSendEventInstalled@PAGE
	ldrb	w2, [x8, _gSendEventInstalled@PAGEOFF]
Ltmp1378:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1379:
; %bb.227:
Ltmp1380:
	mov	x19, x0
Lloh1469:
	adrp	x3, l__unnamed_cfstring_.445@PAGE
Lloh1470:
	add	x3, x3, l__unnamed_cfstring_.445@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1381:
; %bb.228:
Ltmp1382:
	mov	x0, x19
	bl	_objc_release
Ltmp1383:
; %bb.229:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1471:
	adrp	x8, _gSendEventActive@PAGE
Lloh1472:
	add	x8, x8, _gSendEventActive@PAGEOFF
	ldar	w8, [x8]
	cmp	w8, #0
	cset	w2, ne
Ltmp1384:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1385:
; %bb.230:
Ltmp1386:
	mov	x19, x0
Lloh1473:
	adrp	x3, l__unnamed_cfstring_.448@PAGE
Lloh1474:
	add	x3, x3, l__unnamed_cfstring_.448@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1387:
; %bb.231:
Ltmp1388:
	mov	x0, x19
	bl	_objc_release
Ltmp1389:
; %bb.232:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	adrp	x8, _gSendEventConfirmed@PAGE
	ldrb	w2, [x8, _gSendEventConfirmed@PAGEOFF]
Ltmp1390:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1391:
; %bb.233:
Ltmp1392:
	mov	x19, x0
Lloh1475:
	adrp	x3, l__unnamed_cfstring_.451@PAGE
Lloh1476:
	add	x3, x3, l__unnamed_cfstring_.451@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1393:
; %bb.234:
Ltmp1394:
	mov	x0, x19
	bl	_objc_release
Ltmp1395:
; %bb.235:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1396:
	mov	x1, x24
	ldr	w2, [sp, #224]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1397:
; %bb.236:
Ltmp1398:
	mov	x19, x0
Lloh1477:
	adrp	x3, l__unnamed_cfstring_.454@PAGE
Lloh1478:
	add	x3, x3, l__unnamed_cfstring_.454@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1399:
; %bb.237:
Ltmp1400:
	mov	x0, x19
	bl	_objc_release
Ltmp1401:
; %bb.238:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1402:
	mov	x1, x24
	ldr	w2, [sp, #216]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1403:
; %bb.239:
Ltmp1404:
	mov	x19, x0
Lloh1479:
	adrp	x3, l__unnamed_cfstring_.457@PAGE
Lloh1480:
	add	x3, x3, l__unnamed_cfstring_.457@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1405:
; %bb.240:
Ltmp1406:
	mov	x0, x19
	bl	_objc_release
Ltmp1407:
; %bb.241:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1408:
	mov	x1, x24
	ldr	w2, [sp, #200]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1409:
; %bb.242:
Ltmp1410:
	mov	x19, x0
Lloh1481:
	adrp	x3, l__unnamed_cfstring_.460@PAGE
Lloh1482:
	add	x3, x3, l__unnamed_cfstring_.460@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1411:
; %bb.243:
Ltmp1412:
	mov	x0, x19
	bl	_objc_release
Ltmp1413:
; %bb.244:
Ltmp1414:
Lloh1483:
	adrp	x3, l__unnamed_cfstring_.80@PAGE
Lloh1484:
	add	x3, x3, l__unnamed_cfstring_.80@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	ldr	x2, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1415:
; %bb.245:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1416:
	mov	x1, x26
	ldr	x2, [sp, #240]                  ; 8-byte Folded Reload
                                        ; kill: def $w2 killed $w2 killed $x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1417:
; %bb.246:
Ltmp1418:
	mov	x19, x0
Lloh1485:
	adrp	x3, l__unnamed_cfstring_.293@PAGE
Lloh1486:
	add	x3, x3, l__unnamed_cfstring_.293@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1419:
; %bb.247:
Ltmp1420:
	mov	x0, x19
	bl	_objc_release
Ltmp1421:
; %bb.248:
Ltmp1422:
Lloh1487:
	adrp	x3, l__unnamed_cfstring_.296@PAGE
Lloh1488:
	add	x3, x3, l__unnamed_cfstring_.296@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	ldr	x2, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1423:
; %bb.249:
Ltmp1424:
Lloh1489:
	adrp	x3, l__unnamed_cfstring_.306@PAGE
Lloh1490:
	add	x3, x3, l__unnamed_cfstring_.306@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	ldr	x2, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1425:
; %bb.250:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1426:
	ldr	w8, [sp, #204]                  ; 4-byte Folded Reload
	and	w2, w8, #0x1
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1427:
; %bb.251:
Ltmp1428:
	mov	x19, x0
Lloh1491:
	adrp	x3, l__unnamed_cfstring_.309@PAGE
Lloh1492:
	add	x3, x3, l__unnamed_cfstring_.309@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1429:
; %bb.252:
Ltmp1430:
	mov	x0, x19
	bl	_objc_release
Ltmp1431:
; %bb.253:
Lloh1493:
	adrp	x8, _gLastError@PAGE
Lloh1494:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh1495:
	adrp	x9, l__unnamed_cfstring_.463@PAGE
Lloh1496:
	add	x9, x9, l__unnamed_cfstring_.463@PAGEOFF
	cmp	x8, #0
	csel	x2, x9, x8, eq
Ltmp1432:
Lloh1497:
	adrp	x3, l__unnamed_cfstring_.312@PAGE
Lloh1498:
	add	x3, x3, l__unnamed_cfstring_.312@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1433:
; %bb.254:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1434:
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1435:
; %bb.255:
Ltmp1436:
	mov	x19, x0
Lloh1499:
	adrp	x3, l__unnamed_cfstring_.315@PAGE
Lloh1500:
	add	x3, x3, l__unnamed_cfstring_.315@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1437:
; %bb.256:
Ltmp1438:
	mov	x0, x19
	bl	_objc_release
Ltmp1439:
; %bb.257:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	adrp	x8, _gRingBroken@PAGE
	ldrb	w2, [x8, _gRingBroken@PAGEOFF]
Ltmp1440:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1441:
; %bb.258:
Ltmp1442:
	mov	x19, x0
Lloh1501:
	adrp	x3, l__unnamed_cfstring_.318@PAGE
Lloh1502:
	add	x3, x3, l__unnamed_cfstring_.318@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1443:
; %bb.259:
Ltmp1444:
	mov	x0, x19
	bl	_objc_release
Ltmp1445:
; %bb.260:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	adrp	x8, _gTimerStarted@PAGE
	ldrb	w2, [x8, _gTimerStarted@PAGEOFF]
Ltmp1446:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1447:
; %bb.261:
Ltmp1448:
	mov	x19, x0
Lloh1503:
	adrp	x3, l__unnamed_cfstring_.321@PAGE
Lloh1504:
	add	x3, x3, l__unnamed_cfstring_.321@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1449:
; %bb.262:
Ltmp1450:
	mov	x0, x19
	bl	_objc_release
Ltmp1451:
; %bb.263:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	adrp	x8, _gScriptOwned@PAGE
	ldrb	w2, [x8, _gScriptOwned@PAGEOFF]
Ltmp1452:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1453:
; %bb.264:
Ltmp1454:
	mov	x19, x0
Lloh1505:
	adrp	x3, l__unnamed_cfstring_.466@PAGE
Lloh1506:
	add	x3, x3, l__unnamed_cfstring_.466@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1455:
; %bb.265:
Ltmp1456:
	mov	x0, x19
	bl	_objc_release
Ltmp1457:
; %bb.266:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	adrp	x8, _gPrimitiveRecording@PAGE
	ldrb	w2, [x8, _gPrimitiveRecording@PAGEOFF]
Ltmp1458:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1459:
; %bb.267:
Ltmp1460:
	mov	x19, x0
Lloh1507:
	adrp	x3, l__unnamed_cfstring_.469@PAGE
Lloh1508:
	add	x3, x3, l__unnamed_cfstring_.469@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1461:
; %bb.268:
Ltmp1462:
	mov	x0, x19
	bl	_objc_release
Ltmp1463:
; %bb.269:
Ltmp1464:
Lloh1509:
	adrp	x2, l__unnamed_cfstring_.472@PAGE
Lloh1510:
	add	x2, x2, l__unnamed_cfstring_.472@PAGEOFF
Lloh1511:
	adrp	x3, l__unnamed_cfstring_.475@PAGE
Lloh1512:
	add	x3, x3, l__unnamed_cfstring_.475@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1465:
; %bb.270:
Lloh1513:
	adrp	x8, l__unnamed_cfstring_.478@PAGE
Lloh1514:
	add	x8, x8, l__unnamed_cfstring_.478@PAGEOFF
	str	x8, [sp, #384]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1515:
	adrp	x8, _gDetectRawDevice@PAGE
Lloh1516:
	ldr	w2, [x8, _gDetectRawDevice@PAGEOFF]
Ltmp1466:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1467:
; %bb.271:
	mov	x22, x0
	str	x0, [sp, #448]
Lloh1517:
	adrp	x8, l__unnamed_cfstring_.481@PAGE
Lloh1518:
	add	x8, x8, l__unnamed_cfstring_.481@PAGEOFF
	str	x8, [sp, #392]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1519:
	adrp	x8, _gDetectRawUI@PAGE
Lloh1520:
	ldr	w2, [x8, _gDetectRawUI@PAGEOFF]
Ltmp1468:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1469:
; %bb.272:
	mov	x19, x0
	str	x0, [sp, #456]
Lloh1521:
	adrp	x8, l__unnamed_cfstring_.484@PAGE
Lloh1522:
	add	x8, x8, l__unnamed_cfstring_.484@PAGEOFF
	str	x8, [sp, #400]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1523:
	adrp	x8, _gDetectRawScene@PAGE
Lloh1524:
	ldr	w2, [x8, _gDetectRawScene@PAGEOFF]
Ltmp1470:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1471:
; %bb.273:
	mov	x21, x0
	str	x0, [sp, #464]
Lloh1525:
	adrp	x8, l__unnamed_cfstring_.203@PAGE
Lloh1526:
	add	x8, x8, l__unnamed_cfstring_.203@PAGEOFF
	str	x8, [sp, #408]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1527:
	adrp	x8, _gDetectRawActive@PAGE
Lloh1528:
	ldr	w2, [x8, _gDetectRawActive@PAGEOFF]
Ltmp1472:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1473:
; %bb.274:
	mov	x23, x0
	str	x0, [sp, #472]
Lloh1529:
	adrp	x8, l__unnamed_cfstring_.487@PAGE
Lloh1530:
	add	x8, x8, l__unnamed_cfstring_.487@PAGEOFF
	str	x8, [sp, #416]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1531:
	adrp	x8, _gDetectRawFBS@PAGE
Lloh1532:
	ldr	w2, [x8, _gDetectRawFBS@PAGEOFF]
Ltmp1474:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1475:
; %bb.275:
	mov	x24, x0
	str	x0, [sp, #480]
Lloh1533:
	adrp	x8, l__unnamed_cfstring_.263@PAGE
Lloh1534:
	add	x8, x8, l__unnamed_cfstring_.263@PAGEOFF
	str	x8, [sp, #424]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1535:
	adrp	x8, _gDetectedRotation@PAGE
Lloh1536:
	ldr	w2, [x8, _gDetectedRotation@PAGEOFF]
Ltmp1476:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1477:
; %bb.276:
	mov	x25, x0
Lloh1537:
	adrp	x8, l__unnamed_cfstring_.327@PAGE
Lloh1538:
	add	x8, x8, l__unnamed_cfstring_.327@PAGEOFF
Lloh1539:
	adrp	x9, _gRotationSource@PAGE
Lloh1540:
	ldr	x9, [x9, _gRotationSource@PAGEOFF]
Lloh1541:
	adrp	x10, l__unnamed_cfstring_.19@PAGE
Lloh1542:
	add	x10, x10, l__unnamed_cfstring_.19@PAGEOFF
	cmp	x9, #0
	csel	x9, x10, x9, eq
	stp	x0, x9, [sp, #488]
Lloh1543:
	adrp	x9, l__unnamed_cfstring_.330@PAGE
Lloh1544:
	add	x9, x9, l__unnamed_cfstring_.330@PAGEOFF
	stp	x8, x9, [sp, #432]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1478:
	mov	x1, x26
	ldr	w2, [sp, #208]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1479:
; %bb.277:
	mov	x26, x0
	str	x0, [sp, #504]
Lloh1545:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1546:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Ltmp1480:
	add	x2, sp, #448
	add	x3, sp, #384
	ldr	x1, [sp, #192]                  ; 8-byte Folded Reload
	mov	w4, #8                          ; =0x8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1481:
; %bb.278:
Ltmp1482:
	mov	x27, x0
Lloh1547:
	adrp	x3, l__unnamed_cfstring_.324@PAGE
Lloh1548:
	add	x3, x3, l__unnamed_cfstring_.324@PAGEOFF
	mov	x0, x28
	mov	x1, x20
	mov	x2, x27
	bl	_objc_msgSend
Ltmp1483:
; %bb.279:
Ltmp1498:
	mov	x0, x27
	bl	_objc_release
Ltmp1499:
; %bb.280:
Ltmp1500:
	mov	x0, x26
	bl	_objc_release
Ltmp1501:
; %bb.281:
Ltmp1502:
	mov	x0, x25
	bl	_objc_release
Ltmp1503:
; %bb.282:
Ltmp1504:
	mov	x0, x24
	bl	_objc_release
Ltmp1505:
; %bb.283:
Ltmp1506:
	mov	x0, x23
	bl	_objc_release
Ltmp1507:
; %bb.284:
Ltmp1508:
	mov	x0, x21
	bl	_objc_release
Ltmp1509:
; %bb.285:
Ltmp1510:
	mov	x0, x19
	bl	_objc_release
Ltmp1511:
; %bb.286:
Ltmp1512:
	mov	x0, x22
	bl	_objc_release
Ltmp1513:
; %bb.287:
Ltmp1514:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1515:
; %bb.288:
Ltmp1516:
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1517:
; %bb.289:
Ltmp1518:
	ldr	x0, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1519:
; %bb.290:
Ltmp1520:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1521:
; %bb.291:
Ltmp1522:
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1523:
LBB33_292:
	ldur	x8, [x29, #-160]
Lloh1549:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1550:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1551:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB33_294
; %bb.293:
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
	tbz	x16, #62, Ltmp2668
	brk	#0xc471
Ltmp2668:
	b	_objc_autoreleaseReturnValue
LBB33_294:
	bl	___stack_chk_fail
LBB33_295:
Ltmp1093:
	b	LBB33_300
LBB33_296:
Ltmp1090:
	b	LBB33_300
LBB33_297:
Ltmp1029:
	b	LBB33_300
LBB33_298:
Ltmp1003:
	b	LBB33_300
LBB33_299:
Ltmp1000:
LBB33_300:
	mov	x19, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
	b	LBB33_310
LBB33_301:
Ltmp1098:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB33_310
; %bb.302:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
	str	wzr, [sp, #216]                 ; 4-byte Folded Spill
	mov	x19, x22
	b	LBB33_80
LBB33_303:
Ltmp997:
	b	LBB33_309
LBB33_304:
Ltmp992:
	mov	x19, x0
	cbnz	w1, LBB33_310
	b	LBB33_320
LBB33_305:
Ltmp1081:
	b	LBB33_309
LBB33_306:
Ltmp1016:
	b	LBB33_309
LBB33_307:
Ltmp1484:
	b	LBB33_309
LBB33_308:
Ltmp1052:
LBB33_309:
	mov	x19, x0
LBB33_310:
	cmp	w1, #1
	b.ne	LBB33_320
; %bb.311:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1552:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh1553:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
Lloh1554:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1555:
	ldr	x9, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1556:
	adrp	x10, l__unnamed_cfstring_.173@PAGE
Lloh1557:
	add	x10, x10, l__unnamed_cfstring_.173@PAGEOFF
	stp	x8, x10, [sp, #304]
Lloh1558:
	adrp	x8, l__unnamed_cfstring_@PAGE
Lloh1559:
	add	x8, x8, l__unnamed_cfstring_@PAGEOFF
Lloh1560:
	adrp	x10, l__unnamed_cfstring_.182@PAGE
Lloh1561:
	add	x10, x10, l__unnamed_cfstring_.182@PAGEOFF
	stp	x9, x8, [sp, #344]
Lloh1562:
	adrp	x8, ___kCFBooleanTrue@GOTPAGE
Lloh1563:
	ldr	x8, [x8, ___kCFBooleanTrue@GOTPAGEOFF]
	str	x8, [sp, #360]
Lloh1564:
	adrp	x8, l__unnamed_cfstring_.71@PAGE
Lloh1565:
	add	x8, x8, l__unnamed_cfstring_.71@PAGEOFF
	stp	x10, x8, [sp, #320]
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1566:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh1567:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp1485:
	str	x19, [sp]
Lloh1568:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh1569:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1486:
; %bb.312:
	mov	x20, x0
	str	x0, [sp, #368]
Lloh1570:
	adrp	x8, l__unnamed_cfstring_.312@PAGE
Lloh1571:
	add	x8, x8, l__unnamed_cfstring_.312@PAGEOFF
	str	x8, [sp, #336]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp1487:
	str	x19, [sp]
Lloh1572:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh1573:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1488:
; %bb.313:
	mov	x21, x0
	str	x0, [sp, #376]
Lloh1574:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1575:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh1576:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh1577:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp1489:
	add	x2, sp, #344
	add	x3, sp, #304
	mov	w4, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1490:
; %bb.314:
Ltmp1492:
	mov	x28, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1493:
; %bb.315:
Ltmp1494:
	mov	x0, x20
	bl	_objc_release
Ltmp1495:
; %bb.316:
Ltmp1496:
	mov	x0, x19
	bl	_objc_release
Ltmp1497:
; %bb.317:
	bl	_objc_end_catch
	b	LBB33_292
LBB33_318:
Ltmp1491:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB33_320
LBB33_319:
Ltmp1524:
	mov	x19, x0
LBB33_320:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1077, Lloh1078, Lloh1079
	.loh AdrpLdrGotLdr	Lloh1083, Lloh1084, Lloh1085
	.loh AdrpLdrGotLdr	Lloh1080, Lloh1081, Lloh1082
	.loh AdrpLdr	Lloh1222, Lloh1223
	.loh AdrpAdrp	Lloh1220, Lloh1222
	.loh AdrpLdr	Lloh1220, Lloh1221
	.loh AdrpAdd	Lloh1218, Lloh1219
	.loh AdrpAdd	Lloh1216, Lloh1217
	.loh AdrpAdd	Lloh1214, Lloh1215
	.loh AdrpAdd	Lloh1212, Lloh1213
	.loh AdrpAdd	Lloh1210, Lloh1211
	.loh AdrpAdd	Lloh1208, Lloh1209
	.loh AdrpAdd	Lloh1206, Lloh1207
	.loh AdrpAdd	Lloh1204, Lloh1205
	.loh AdrpAdd	Lloh1202, Lloh1203
	.loh AdrpAdd	Lloh1200, Lloh1201
	.loh AdrpAdd	Lloh1198, Lloh1199
	.loh AdrpAdd	Lloh1196, Lloh1197
	.loh AdrpLdrGot	Lloh1194, Lloh1195
	.loh AdrpAdd	Lloh1192, Lloh1193
	.loh AdrpAdd	Lloh1190, Lloh1191
	.loh AdrpAdd	Lloh1188, Lloh1189
	.loh AdrpAdd	Lloh1186, Lloh1187
	.loh AdrpAdd	Lloh1184, Lloh1185
	.loh AdrpAdd	Lloh1182, Lloh1183
	.loh AdrpAdd	Lloh1180, Lloh1181
	.loh AdrpAdd	Lloh1178, Lloh1179
	.loh AdrpAdd	Lloh1176, Lloh1177
	.loh AdrpAdd	Lloh1174, Lloh1175
	.loh AdrpAdd	Lloh1172, Lloh1173
	.loh AdrpAdd	Lloh1170, Lloh1171
	.loh AdrpAdd	Lloh1168, Lloh1169
	.loh AdrpAdd	Lloh1166, Lloh1167
	.loh AdrpLdr	Lloh1164, Lloh1165
	.loh AdrpLdrGotLdr	Lloh1161, Lloh1162, Lloh1163
	.loh AdrpAdd	Lloh1159, Lloh1160
	.loh AdrpAdd	Lloh1157, Lloh1158
	.loh AdrpAdd	Lloh1155, Lloh1156
	.loh AdrpAdd	Lloh1153, Lloh1154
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
	.loh AdrpAdd	Lloh1127, Lloh1128
	.loh AdrpAdd	Lloh1125, Lloh1126
	.loh AdrpAdd	Lloh1123, Lloh1124
	.loh AdrpAdd	Lloh1121, Lloh1122
	.loh AdrpAdd	Lloh1119, Lloh1120
	.loh AdrpAdd	Lloh1117, Lloh1118
	.loh AdrpLdrGot	Lloh1115, Lloh1116
	.loh AdrpAdd	Lloh1113, Lloh1114
	.loh AdrpAdd	Lloh1111, Lloh1112
	.loh AdrpAdd	Lloh1109, Lloh1110
	.loh AdrpLdrGotLdr	Lloh1106, Lloh1107, Lloh1108
	.loh AdrpAdd	Lloh1104, Lloh1105
	.loh AdrpLdrGot	Lloh1102, Lloh1103
	.loh AdrpAdd	Lloh1100, Lloh1101
	.loh AdrpAdd	Lloh1098, Lloh1099
	.loh AdrpAdd	Lloh1096, Lloh1097
	.loh AdrpAdd	Lloh1094, Lloh1095
	.loh AdrpAdd	Lloh1092, Lloh1093
	.loh AdrpLdr	Lloh1090, Lloh1091
	.loh AdrpLdrGot	Lloh1088, Lloh1089
	.loh AdrpAdd	Lloh1086, Lloh1087
	.loh AdrpAdd	Lloh1224, Lloh1225
	.loh AdrpAdd	Lloh1226, Lloh1227
	.loh AdrpAdd	Lloh1228, Lloh1229
	.loh AdrpLdr	Lloh1230, Lloh1231
	.loh AdrpAdd	Lloh1232, Lloh1233
	.loh AdrpAdd	Lloh1236, Lloh1237
	.loh AdrpLdr	Lloh1234, Lloh1235
	.loh AdrpLdr	Lloh1240, Lloh1241
	.loh AdrpAdrp	Lloh1238, Lloh1240
	.loh AdrpLdr	Lloh1238, Lloh1239
	.loh AdrpLdr	Lloh1248, Lloh1249
	.loh AdrpLdr	Lloh1246, Lloh1247
	.loh AdrpAdrp	Lloh1244, Lloh1246
	.loh AdrpLdr	Lloh1244, Lloh1245
	.loh AdrpAdrp	Lloh1242, Lloh1244
	.loh AdrpLdr	Lloh1242, Lloh1243
	.loh AdrpAdd	Lloh1250, Lloh1251
	.loh AdrpAdd	Lloh1252, Lloh1253
	.loh AdrpAdd	Lloh1254, Lloh1255
	.loh AdrpAdd	Lloh1256, Lloh1257
	.loh AdrpLdr	Lloh1258, Lloh1259
	.loh AdrpLdr	Lloh1260, Lloh1261
	.loh AdrpLdr	Lloh1262, Lloh1263
	.loh AdrpLdr	Lloh1268, Lloh1269
	.loh AdrpLdr	Lloh1266, Lloh1267
	.loh AdrpLdr	Lloh1264, Lloh1265
	.loh AdrpAdd	Lloh1270, Lloh1271
	.loh AdrpAdd	Lloh1272, Lloh1273
	.loh AdrpAdd	Lloh1274, Lloh1275
	.loh AdrpAdd	Lloh1276, Lloh1277
	.loh AdrpAdd	Lloh1278, Lloh1279
	.loh AdrpAdd	Lloh1280, Lloh1281
	.loh AdrpAdd	Lloh1282, Lloh1283
	.loh AdrpAdd	Lloh1284, Lloh1285
	.loh AdrpAdd	Lloh1286, Lloh1287
	.loh AdrpLdr	Lloh1288, Lloh1289
	.loh AdrpAdd	Lloh1296, Lloh1297
	.loh AdrpAdd	Lloh1294, Lloh1295
	.loh AdrpAdd	Lloh1292, Lloh1293
	.loh AdrpAdd	Lloh1290, Lloh1291
	.loh AdrpLdr	Lloh1300, Lloh1301
	.loh AdrpAdd	Lloh1298, Lloh1299
	.loh AdrpAdd	Lloh1302, Lloh1303
	.loh AdrpLdr	Lloh1308, Lloh1309
	.loh AdrpAdrp	Lloh1306, Lloh1308
	.loh AdrpLdr	Lloh1306, Lloh1307
	.loh AdrpAdd	Lloh1304, Lloh1305
	.loh AdrpLdr	Lloh1314, Lloh1315
	.loh AdrpAdd	Lloh1312, Lloh1313
	.loh AdrpAdd	Lloh1310, Lloh1311
	.loh AdrpLdr	Lloh1316, Lloh1317
	.loh AdrpLdr	Lloh1318, Lloh1319
	.loh AdrpLdr	Lloh1320, Lloh1321
	.loh AdrpLdr	Lloh1322, Lloh1323
	.loh AdrpLdr	Lloh1326, Lloh1327
	.loh AdrpAdrp	Lloh1324, Lloh1326
	.loh AdrpLdr	Lloh1324, Lloh1325
	.loh AdrpAdd	Lloh1332, Lloh1333
	.loh AdrpLdrGot	Lloh1330, Lloh1331
	.loh AdrpLdr	Lloh1328, Lloh1329
	.loh AdrpAdd	Lloh1336, Lloh1337
	.loh AdrpAdd	Lloh1334, Lloh1335
	.loh AdrpAdd	Lloh1340, Lloh1341
	.loh AdrpAdd	Lloh1338, Lloh1339
	.loh AdrpAdd	Lloh1344, Lloh1345
	.loh AdrpLdrGot	Lloh1342, Lloh1343
	.loh AdrpLdrGotLdr	Lloh1349, Lloh1350, Lloh1351
	.loh AdrpLdrGotLdr	Lloh1346, Lloh1347, Lloh1348
	.loh AdrpAdd	Lloh1352, Lloh1353
	.loh AdrpLdr	Lloh1354, Lloh1355
	.loh AdrpAdd	Lloh1356, Lloh1357
	.loh AdrpAdd	Lloh1358, Lloh1359
	.loh AdrpAdd	Lloh1360, Lloh1361
	.loh AdrpAdd	Lloh1362, Lloh1363
	.loh AdrpAdd	Lloh1364, Lloh1365
	.loh AdrpAdd	Lloh1366, Lloh1367
	.loh AdrpAdd	Lloh1368, Lloh1369
	.loh AdrpAdd	Lloh1370, Lloh1371
	.loh AdrpAdd	Lloh1372, Lloh1373
	.loh AdrpAdd	Lloh1374, Lloh1375
	.loh AdrpAdd	Lloh1376, Lloh1377
	.loh AdrpAdd	Lloh1378, Lloh1379
	.loh AdrpLdr	Lloh1380, Lloh1381
	.loh AdrpAdd	Lloh1382, Lloh1383
	.loh AdrpAdd	Lloh1384, Lloh1385
	.loh AdrpAdd	Lloh1386, Lloh1387
	.loh AdrpAdd	Lloh1388, Lloh1389
	.loh AdrpAdd	Lloh1390, Lloh1391
	.loh AdrpAdd	Lloh1392, Lloh1393
	.loh AdrpAdd	Lloh1396, Lloh1397
	.loh AdrpAdd	Lloh1394, Lloh1395
	.loh AdrpLdrGotLdr	Lloh1398, Lloh1399, Lloh1400
	.loh AdrpAdd	Lloh1401, Lloh1402
	.loh AdrpAdd	Lloh1403, Lloh1404
	.loh AdrpAdd	Lloh1405, Lloh1406
	.loh AdrpAdd	Lloh1407, Lloh1408
	.loh AdrpAdd	Lloh1409, Lloh1410
	.loh AdrpAdd	Lloh1411, Lloh1412
	.loh AdrpAdd	Lloh1413, Lloh1414
	.loh AdrpAdd	Lloh1415, Lloh1416
	.loh AdrpAdd	Lloh1417, Lloh1418
	.loh AdrpAdd	Lloh1419, Lloh1420
	.loh AdrpAdd	Lloh1421, Lloh1422
	.loh AdrpAdd	Lloh1423, Lloh1424
	.loh AdrpAdd	Lloh1425, Lloh1426
	.loh AdrpAdd	Lloh1427, Lloh1428
	.loh AdrpAdd	Lloh1429, Lloh1430
	.loh AdrpLdr	Lloh1431, Lloh1432
	.loh AdrpAdd	Lloh1433, Lloh1434
	.loh AdrpAdd	Lloh1435, Lloh1436
	.loh AdrpAdd	Lloh1439, Lloh1440
	.loh AdrpAdd	Lloh1437, Lloh1438
	.loh AdrpAdd	Lloh1443, Lloh1444
	.loh AdrpAdd	Lloh1441, Lloh1442
	.loh AdrpAdd	Lloh1447, Lloh1448
	.loh AdrpAdd	Lloh1445, Lloh1446
	.loh AdrpAdd	Lloh1451, Lloh1452
	.loh AdrpAdd	Lloh1449, Lloh1450
	.loh AdrpAdd	Lloh1453, Lloh1454
	.loh AdrpAdd	Lloh1455, Lloh1456
	.loh AdrpAdd	Lloh1457, Lloh1458
	.loh AdrpAdd	Lloh1459, Lloh1460
	.loh AdrpAdd	Lloh1461, Lloh1462
	.loh AdrpAdd	Lloh1463, Lloh1464
	.loh AdrpAdd	Lloh1465, Lloh1466
	.loh AdrpAdd	Lloh1467, Lloh1468
	.loh AdrpAdd	Lloh1469, Lloh1470
	.loh AdrpAdd	Lloh1471, Lloh1472
	.loh AdrpAdd	Lloh1473, Lloh1474
	.loh AdrpAdd	Lloh1475, Lloh1476
	.loh AdrpAdd	Lloh1477, Lloh1478
	.loh AdrpAdd	Lloh1479, Lloh1480
	.loh AdrpAdd	Lloh1481, Lloh1482
	.loh AdrpAdd	Lloh1483, Lloh1484
	.loh AdrpAdd	Lloh1485, Lloh1486
	.loh AdrpAdd	Lloh1487, Lloh1488
	.loh AdrpAdd	Lloh1489, Lloh1490
	.loh AdrpAdd	Lloh1491, Lloh1492
	.loh AdrpAdd	Lloh1497, Lloh1498
	.loh AdrpAdd	Lloh1495, Lloh1496
	.loh AdrpLdr	Lloh1493, Lloh1494
	.loh AdrpAdd	Lloh1499, Lloh1500
	.loh AdrpAdd	Lloh1501, Lloh1502
	.loh AdrpAdd	Lloh1503, Lloh1504
	.loh AdrpAdd	Lloh1505, Lloh1506
	.loh AdrpAdd	Lloh1507, Lloh1508
	.loh AdrpAdd	Lloh1511, Lloh1512
	.loh AdrpAdd	Lloh1509, Lloh1510
	.loh AdrpLdr	Lloh1515, Lloh1516
	.loh AdrpAdd	Lloh1513, Lloh1514
	.loh AdrpLdr	Lloh1519, Lloh1520
	.loh AdrpAdd	Lloh1517, Lloh1518
	.loh AdrpLdr	Lloh1523, Lloh1524
	.loh AdrpAdd	Lloh1521, Lloh1522
	.loh AdrpLdr	Lloh1527, Lloh1528
	.loh AdrpAdd	Lloh1525, Lloh1526
	.loh AdrpLdr	Lloh1531, Lloh1532
	.loh AdrpAdd	Lloh1529, Lloh1530
	.loh AdrpLdr	Lloh1535, Lloh1536
	.loh AdrpAdd	Lloh1533, Lloh1534
	.loh AdrpAdd	Lloh1543, Lloh1544
	.loh AdrpAdd	Lloh1541, Lloh1542
	.loh AdrpLdr	Lloh1539, Lloh1540
	.loh AdrpAdd	Lloh1537, Lloh1538
	.loh AdrpLdr	Lloh1545, Lloh1546
	.loh AdrpAdd	Lloh1547, Lloh1548
	.loh AdrpLdrGotLdr	Lloh1549, Lloh1550, Lloh1551
	.loh AdrpAdd	Lloh1568, Lloh1569
	.loh AdrpLdr	Lloh1566, Lloh1567
	.loh AdrpAdd	Lloh1564, Lloh1565
	.loh AdrpLdrGot	Lloh1562, Lloh1563
	.loh AdrpAdd	Lloh1560, Lloh1561
	.loh AdrpAdd	Lloh1558, Lloh1559
	.loh AdrpAdd	Lloh1556, Lloh1557
	.loh AdrpLdrGot	Lloh1554, Lloh1555
	.loh AdrpAdd	Lloh1552, Lloh1553
	.loh AdrpAdd	Lloh1572, Lloh1573
	.loh AdrpAdd	Lloh1570, Lloh1571
	.loh AdrpLdr	Lloh1576, Lloh1577
	.loh AdrpAdrp	Lloh1574, Lloh1576
	.loh AdrpLdr	Lloh1574, Lloh1575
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
	.uleb128 Ltmp982-Lfunc_begin24          ; >> Call Site 1 <<
	.uleb128 Ltmp983-Ltmp982                ;   Call between Ltmp982 and Ltmp983
	.uleb128 Ltmp992-Lfunc_begin24          ;     jumps to Ltmp992
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp983-Lfunc_begin24          ; >> Call Site 2 <<
	.uleb128 Ltmp972-Ltmp983                ;   Call between Ltmp983 and Ltmp972
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp972-Lfunc_begin24          ; >> Call Site 3 <<
	.uleb128 Ltmp981-Ltmp972                ;   Call between Ltmp972 and Ltmp981
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp984-Lfunc_begin24          ; >> Call Site 4 <<
	.uleb128 Ltmp991-Ltmp984                ;   Call between Ltmp984 and Ltmp991
	.uleb128 Ltmp992-Lfunc_begin24          ;     jumps to Ltmp992
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp993-Lfunc_begin24          ; >> Call Site 5 <<
	.uleb128 Ltmp996-Ltmp993                ;   Call between Ltmp993 and Ltmp996
	.uleb128 Ltmp997-Lfunc_begin24          ;     jumps to Ltmp997
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp998-Lfunc_begin24          ; >> Call Site 6 <<
	.uleb128 Ltmp999-Ltmp998                ;   Call between Ltmp998 and Ltmp999
	.uleb128 Ltmp1000-Lfunc_begin24         ;     jumps to Ltmp1000
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1001-Lfunc_begin24         ; >> Call Site 7 <<
	.uleb128 Ltmp1002-Ltmp1001              ;   Call between Ltmp1001 and Ltmp1002
	.uleb128 Ltmp1003-Lfunc_begin24         ;     jumps to Ltmp1003
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1004-Lfunc_begin24         ; >> Call Site 8 <<
	.uleb128 Ltmp1015-Ltmp1004              ;   Call between Ltmp1004 and Ltmp1015
	.uleb128 Ltmp1016-Lfunc_begin24         ;     jumps to Ltmp1016
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1017-Lfunc_begin24         ; >> Call Site 9 <<
	.uleb128 Ltmp1026-Ltmp1017              ;   Call between Ltmp1017 and Ltmp1026
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1027-Lfunc_begin24         ; >> Call Site 10 <<
	.uleb128 Ltmp1028-Ltmp1027              ;   Call between Ltmp1027 and Ltmp1028
	.uleb128 Ltmp1029-Lfunc_begin24         ;     jumps to Ltmp1029
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1030-Lfunc_begin24         ; >> Call Site 11 <<
	.uleb128 Ltmp1051-Ltmp1030              ;   Call between Ltmp1030 and Ltmp1051
	.uleb128 Ltmp1052-Lfunc_begin24         ;     jumps to Ltmp1052
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1053-Lfunc_begin24         ; >> Call Site 12 <<
	.uleb128 Ltmp1072-Ltmp1053              ;   Call between Ltmp1053 and Ltmp1072
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1072-Lfunc_begin24         ; >> Call Site 13 <<
	.uleb128 Ltmp1073-Ltmp1072              ;   Call between Ltmp1072 and Ltmp1073
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1073-Lfunc_begin24         ; >> Call Site 14 <<
	.uleb128 Ltmp1080-Ltmp1073              ;   Call between Ltmp1073 and Ltmp1080
	.uleb128 Ltmp1081-Lfunc_begin24         ;     jumps to Ltmp1081
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1082-Lfunc_begin24         ; >> Call Site 15 <<
	.uleb128 Ltmp1087-Ltmp1082              ;   Call between Ltmp1082 and Ltmp1087
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1087-Lfunc_begin24         ; >> Call Site 16 <<
	.uleb128 Ltmp1088-Ltmp1087              ;   Call between Ltmp1087 and Ltmp1088
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1088-Lfunc_begin24         ; >> Call Site 17 <<
	.uleb128 Ltmp1089-Ltmp1088              ;   Call between Ltmp1088 and Ltmp1089
	.uleb128 Ltmp1090-Lfunc_begin24         ;     jumps to Ltmp1090
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1091-Lfunc_begin24         ; >> Call Site 18 <<
	.uleb128 Ltmp1092-Ltmp1091              ;   Call between Ltmp1091 and Ltmp1092
	.uleb128 Ltmp1093-Lfunc_begin24         ;     jumps to Ltmp1093
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1094-Lfunc_begin24         ; >> Call Site 19 <<
	.uleb128 Ltmp1097-Ltmp1094              ;   Call between Ltmp1094 and Ltmp1097
	.uleb128 Ltmp1098-Lfunc_begin24         ;     jumps to Ltmp1098
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1099-Lfunc_begin24         ; >> Call Site 20 <<
	.uleb128 Ltmp1100-Ltmp1099              ;   Call between Ltmp1099 and Ltmp1100
	.uleb128 Ltmp1101-Lfunc_begin24         ;     jumps to Ltmp1101
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1100-Lfunc_begin24         ; >> Call Site 21 <<
	.uleb128 Ltmp1102-Ltmp1100              ;   Call between Ltmp1100 and Ltmp1102
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1102-Lfunc_begin24         ; >> Call Site 22 <<
	.uleb128 Ltmp1115-Ltmp1102              ;   Call between Ltmp1102 and Ltmp1115
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1116-Lfunc_begin24         ; >> Call Site 23 <<
	.uleb128 Ltmp1117-Ltmp1116              ;   Call between Ltmp1116 and Ltmp1117
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1118-Lfunc_begin24         ; >> Call Site 24 <<
	.uleb128 Ltmp1121-Ltmp1118              ;   Call between Ltmp1118 and Ltmp1121
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1122-Lfunc_begin24         ; >> Call Site 25 <<
	.uleb128 Ltmp1123-Ltmp1122              ;   Call between Ltmp1122 and Ltmp1123
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1124-Lfunc_begin24         ; >> Call Site 26 <<
	.uleb128 Ltmp1127-Ltmp1124              ;   Call between Ltmp1124 and Ltmp1127
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1128-Lfunc_begin24         ; >> Call Site 27 <<
	.uleb128 Ltmp1129-Ltmp1128              ;   Call between Ltmp1128 and Ltmp1129
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1130-Lfunc_begin24         ; >> Call Site 28 <<
	.uleb128 Ltmp1133-Ltmp1130              ;   Call between Ltmp1130 and Ltmp1133
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1134-Lfunc_begin24         ; >> Call Site 29 <<
	.uleb128 Ltmp1135-Ltmp1134              ;   Call between Ltmp1134 and Ltmp1135
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1136-Lfunc_begin24         ; >> Call Site 30 <<
	.uleb128 Ltmp1139-Ltmp1136              ;   Call between Ltmp1136 and Ltmp1139
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1140-Lfunc_begin24         ; >> Call Site 31 <<
	.uleb128 Ltmp1141-Ltmp1140              ;   Call between Ltmp1140 and Ltmp1141
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1142-Lfunc_begin24         ; >> Call Site 32 <<
	.uleb128 Ltmp1145-Ltmp1142              ;   Call between Ltmp1142 and Ltmp1145
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1146-Lfunc_begin24         ; >> Call Site 33 <<
	.uleb128 Ltmp1147-Ltmp1146              ;   Call between Ltmp1146 and Ltmp1147
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1148-Lfunc_begin24         ; >> Call Site 34 <<
	.uleb128 Ltmp1151-Ltmp1148              ;   Call between Ltmp1148 and Ltmp1151
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1152-Lfunc_begin24         ; >> Call Site 35 <<
	.uleb128 Ltmp1153-Ltmp1152              ;   Call between Ltmp1152 and Ltmp1153
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1154-Lfunc_begin24         ; >> Call Site 36 <<
	.uleb128 Ltmp1157-Ltmp1154              ;   Call between Ltmp1154 and Ltmp1157
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1158-Lfunc_begin24         ; >> Call Site 37 <<
	.uleb128 Ltmp1159-Ltmp1158              ;   Call between Ltmp1158 and Ltmp1159
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1160-Lfunc_begin24         ; >> Call Site 38 <<
	.uleb128 Ltmp1165-Ltmp1160              ;   Call between Ltmp1160 and Ltmp1165
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1166-Lfunc_begin24         ; >> Call Site 39 <<
	.uleb128 Ltmp1167-Ltmp1166              ;   Call between Ltmp1166 and Ltmp1167
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1168-Lfunc_begin24         ; >> Call Site 40 <<
	.uleb128 Ltmp1171-Ltmp1168              ;   Call between Ltmp1168 and Ltmp1171
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1172-Lfunc_begin24         ; >> Call Site 41 <<
	.uleb128 Ltmp1173-Ltmp1172              ;   Call between Ltmp1172 and Ltmp1173
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1174-Lfunc_begin24         ; >> Call Site 42 <<
	.uleb128 Ltmp1177-Ltmp1174              ;   Call between Ltmp1174 and Ltmp1177
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1178-Lfunc_begin24         ; >> Call Site 43 <<
	.uleb128 Ltmp1179-Ltmp1178              ;   Call between Ltmp1178 and Ltmp1179
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1180-Lfunc_begin24         ; >> Call Site 44 <<
	.uleb128 Ltmp1183-Ltmp1180              ;   Call between Ltmp1180 and Ltmp1183
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1184-Lfunc_begin24         ; >> Call Site 45 <<
	.uleb128 Ltmp1185-Ltmp1184              ;   Call between Ltmp1184 and Ltmp1185
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1186-Lfunc_begin24         ; >> Call Site 46 <<
	.uleb128 Ltmp1189-Ltmp1186              ;   Call between Ltmp1186 and Ltmp1189
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1190-Lfunc_begin24         ; >> Call Site 47 <<
	.uleb128 Ltmp1191-Ltmp1190              ;   Call between Ltmp1190 and Ltmp1191
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1192-Lfunc_begin24         ; >> Call Site 48 <<
	.uleb128 Ltmp1195-Ltmp1192              ;   Call between Ltmp1192 and Ltmp1195
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1196-Lfunc_begin24         ; >> Call Site 49 <<
	.uleb128 Ltmp1197-Ltmp1196              ;   Call between Ltmp1196 and Ltmp1197
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1198-Lfunc_begin24         ; >> Call Site 50 <<
	.uleb128 Ltmp1201-Ltmp1198              ;   Call between Ltmp1198 and Ltmp1201
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1202-Lfunc_begin24         ; >> Call Site 51 <<
	.uleb128 Ltmp1203-Ltmp1202              ;   Call between Ltmp1202 and Ltmp1203
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1204-Lfunc_begin24         ; >> Call Site 52 <<
	.uleb128 Ltmp1207-Ltmp1204              ;   Call between Ltmp1204 and Ltmp1207
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1208-Lfunc_begin24         ; >> Call Site 53 <<
	.uleb128 Ltmp1209-Ltmp1208              ;   Call between Ltmp1208 and Ltmp1209
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1210-Lfunc_begin24         ; >> Call Site 54 <<
	.uleb128 Ltmp1213-Ltmp1210              ;   Call between Ltmp1210 and Ltmp1213
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1214-Lfunc_begin24         ; >> Call Site 55 <<
	.uleb128 Ltmp1215-Ltmp1214              ;   Call between Ltmp1214 and Ltmp1215
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1216-Lfunc_begin24         ; >> Call Site 56 <<
	.uleb128 Ltmp1219-Ltmp1216              ;   Call between Ltmp1216 and Ltmp1219
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1220-Lfunc_begin24         ; >> Call Site 57 <<
	.uleb128 Ltmp1221-Ltmp1220              ;   Call between Ltmp1220 and Ltmp1221
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1222-Lfunc_begin24         ; >> Call Site 58 <<
	.uleb128 Ltmp1227-Ltmp1222              ;   Call between Ltmp1222 and Ltmp1227
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1228-Lfunc_begin24         ; >> Call Site 59 <<
	.uleb128 Ltmp1229-Ltmp1228              ;   Call between Ltmp1228 and Ltmp1229
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1230-Lfunc_begin24         ; >> Call Site 60 <<
	.uleb128 Ltmp1233-Ltmp1230              ;   Call between Ltmp1230 and Ltmp1233
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1234-Lfunc_begin24         ; >> Call Site 61 <<
	.uleb128 Ltmp1235-Ltmp1234              ;   Call between Ltmp1234 and Ltmp1235
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1236-Lfunc_begin24         ; >> Call Site 62 <<
	.uleb128 Ltmp1241-Ltmp1236              ;   Call between Ltmp1236 and Ltmp1241
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1242-Lfunc_begin24         ; >> Call Site 63 <<
	.uleb128 Ltmp1243-Ltmp1242              ;   Call between Ltmp1242 and Ltmp1243
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1244-Lfunc_begin24         ; >> Call Site 64 <<
	.uleb128 Ltmp1247-Ltmp1244              ;   Call between Ltmp1244 and Ltmp1247
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1248-Lfunc_begin24         ; >> Call Site 65 <<
	.uleb128 Ltmp1249-Ltmp1248              ;   Call between Ltmp1248 and Ltmp1249
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1250-Lfunc_begin24         ; >> Call Site 66 <<
	.uleb128 Ltmp1253-Ltmp1250              ;   Call between Ltmp1250 and Ltmp1253
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1254-Lfunc_begin24         ; >> Call Site 67 <<
	.uleb128 Ltmp1255-Ltmp1254              ;   Call between Ltmp1254 and Ltmp1255
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1256-Lfunc_begin24         ; >> Call Site 68 <<
	.uleb128 Ltmp1259-Ltmp1256              ;   Call between Ltmp1256 and Ltmp1259
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1260-Lfunc_begin24         ; >> Call Site 69 <<
	.uleb128 Ltmp1261-Ltmp1260              ;   Call between Ltmp1260 and Ltmp1261
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1262-Lfunc_begin24         ; >> Call Site 70 <<
	.uleb128 Ltmp1265-Ltmp1262              ;   Call between Ltmp1262 and Ltmp1265
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1266-Lfunc_begin24         ; >> Call Site 71 <<
	.uleb128 Ltmp1267-Ltmp1266              ;   Call between Ltmp1266 and Ltmp1267
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1268-Lfunc_begin24         ; >> Call Site 72 <<
	.uleb128 Ltmp1271-Ltmp1268              ;   Call between Ltmp1268 and Ltmp1271
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1272-Lfunc_begin24         ; >> Call Site 73 <<
	.uleb128 Ltmp1273-Ltmp1272              ;   Call between Ltmp1272 and Ltmp1273
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1274-Lfunc_begin24         ; >> Call Site 74 <<
	.uleb128 Ltmp1277-Ltmp1274              ;   Call between Ltmp1274 and Ltmp1277
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1278-Lfunc_begin24         ; >> Call Site 75 <<
	.uleb128 Ltmp1279-Ltmp1278              ;   Call between Ltmp1278 and Ltmp1279
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1280-Lfunc_begin24         ; >> Call Site 76 <<
	.uleb128 Ltmp1283-Ltmp1280              ;   Call between Ltmp1280 and Ltmp1283
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1284-Lfunc_begin24         ; >> Call Site 77 <<
	.uleb128 Ltmp1285-Ltmp1284              ;   Call between Ltmp1284 and Ltmp1285
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1286-Lfunc_begin24         ; >> Call Site 78 <<
	.uleb128 Ltmp1289-Ltmp1286              ;   Call between Ltmp1286 and Ltmp1289
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1290-Lfunc_begin24         ; >> Call Site 79 <<
	.uleb128 Ltmp1291-Ltmp1290              ;   Call between Ltmp1290 and Ltmp1291
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1292-Lfunc_begin24         ; >> Call Site 80 <<
	.uleb128 Ltmp1295-Ltmp1292              ;   Call between Ltmp1292 and Ltmp1295
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1296-Lfunc_begin24         ; >> Call Site 81 <<
	.uleb128 Ltmp1297-Ltmp1296              ;   Call between Ltmp1296 and Ltmp1297
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1298-Lfunc_begin24         ; >> Call Site 82 <<
	.uleb128 Ltmp1301-Ltmp1298              ;   Call between Ltmp1298 and Ltmp1301
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1302-Lfunc_begin24         ; >> Call Site 83 <<
	.uleb128 Ltmp1303-Ltmp1302              ;   Call between Ltmp1302 and Ltmp1303
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1304-Lfunc_begin24         ; >> Call Site 84 <<
	.uleb128 Ltmp1307-Ltmp1304              ;   Call between Ltmp1304 and Ltmp1307
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1308-Lfunc_begin24         ; >> Call Site 85 <<
	.uleb128 Ltmp1309-Ltmp1308              ;   Call between Ltmp1308 and Ltmp1309
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1310-Lfunc_begin24         ; >> Call Site 86 <<
	.uleb128 Ltmp1313-Ltmp1310              ;   Call between Ltmp1310 and Ltmp1313
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1314-Lfunc_begin24         ; >> Call Site 87 <<
	.uleb128 Ltmp1315-Ltmp1314              ;   Call between Ltmp1314 and Ltmp1315
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1316-Lfunc_begin24         ; >> Call Site 88 <<
	.uleb128 Ltmp1319-Ltmp1316              ;   Call between Ltmp1316 and Ltmp1319
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1320-Lfunc_begin24         ; >> Call Site 89 <<
	.uleb128 Ltmp1321-Ltmp1320              ;   Call between Ltmp1320 and Ltmp1321
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1322-Lfunc_begin24         ; >> Call Site 90 <<
	.uleb128 Ltmp1333-Ltmp1322              ;   Call between Ltmp1322 and Ltmp1333
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1334-Lfunc_begin24         ; >> Call Site 91 <<
	.uleb128 Ltmp1335-Ltmp1334              ;   Call between Ltmp1334 and Ltmp1335
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1336-Lfunc_begin24         ; >> Call Site 92 <<
	.uleb128 Ltmp1339-Ltmp1336              ;   Call between Ltmp1336 and Ltmp1339
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1340-Lfunc_begin24         ; >> Call Site 93 <<
	.uleb128 Ltmp1341-Ltmp1340              ;   Call between Ltmp1340 and Ltmp1341
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1342-Lfunc_begin24         ; >> Call Site 94 <<
	.uleb128 Ltmp1345-Ltmp1342              ;   Call between Ltmp1342 and Ltmp1345
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1346-Lfunc_begin24         ; >> Call Site 95 <<
	.uleb128 Ltmp1347-Ltmp1346              ;   Call between Ltmp1346 and Ltmp1347
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1348-Lfunc_begin24         ; >> Call Site 96 <<
	.uleb128 Ltmp1351-Ltmp1348              ;   Call between Ltmp1348 and Ltmp1351
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1352-Lfunc_begin24         ; >> Call Site 97 <<
	.uleb128 Ltmp1353-Ltmp1352              ;   Call between Ltmp1352 and Ltmp1353
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1354-Lfunc_begin24         ; >> Call Site 98 <<
	.uleb128 Ltmp1357-Ltmp1354              ;   Call between Ltmp1354 and Ltmp1357
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1358-Lfunc_begin24         ; >> Call Site 99 <<
	.uleb128 Ltmp1359-Ltmp1358              ;   Call between Ltmp1358 and Ltmp1359
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1360-Lfunc_begin24         ; >> Call Site 100 <<
	.uleb128 Ltmp1363-Ltmp1360              ;   Call between Ltmp1360 and Ltmp1363
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1364-Lfunc_begin24         ; >> Call Site 101 <<
	.uleb128 Ltmp1365-Ltmp1364              ;   Call between Ltmp1364 and Ltmp1365
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1366-Lfunc_begin24         ; >> Call Site 102 <<
	.uleb128 Ltmp1369-Ltmp1366              ;   Call between Ltmp1366 and Ltmp1369
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1370-Lfunc_begin24         ; >> Call Site 103 <<
	.uleb128 Ltmp1371-Ltmp1370              ;   Call between Ltmp1370 and Ltmp1371
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1372-Lfunc_begin24         ; >> Call Site 104 <<
	.uleb128 Ltmp1375-Ltmp1372              ;   Call between Ltmp1372 and Ltmp1375
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1376-Lfunc_begin24         ; >> Call Site 105 <<
	.uleb128 Ltmp1377-Ltmp1376              ;   Call between Ltmp1376 and Ltmp1377
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1378-Lfunc_begin24         ; >> Call Site 106 <<
	.uleb128 Ltmp1381-Ltmp1378              ;   Call between Ltmp1378 and Ltmp1381
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1382-Lfunc_begin24         ; >> Call Site 107 <<
	.uleb128 Ltmp1383-Ltmp1382              ;   Call between Ltmp1382 and Ltmp1383
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1384-Lfunc_begin24         ; >> Call Site 108 <<
	.uleb128 Ltmp1387-Ltmp1384              ;   Call between Ltmp1384 and Ltmp1387
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1388-Lfunc_begin24         ; >> Call Site 109 <<
	.uleb128 Ltmp1389-Ltmp1388              ;   Call between Ltmp1388 and Ltmp1389
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1390-Lfunc_begin24         ; >> Call Site 110 <<
	.uleb128 Ltmp1393-Ltmp1390              ;   Call between Ltmp1390 and Ltmp1393
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1394-Lfunc_begin24         ; >> Call Site 111 <<
	.uleb128 Ltmp1395-Ltmp1394              ;   Call between Ltmp1394 and Ltmp1395
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1396-Lfunc_begin24         ; >> Call Site 112 <<
	.uleb128 Ltmp1399-Ltmp1396              ;   Call between Ltmp1396 and Ltmp1399
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1400-Lfunc_begin24         ; >> Call Site 113 <<
	.uleb128 Ltmp1401-Ltmp1400              ;   Call between Ltmp1400 and Ltmp1401
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1402-Lfunc_begin24         ; >> Call Site 114 <<
	.uleb128 Ltmp1405-Ltmp1402              ;   Call between Ltmp1402 and Ltmp1405
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1406-Lfunc_begin24         ; >> Call Site 115 <<
	.uleb128 Ltmp1407-Ltmp1406              ;   Call between Ltmp1406 and Ltmp1407
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1408-Lfunc_begin24         ; >> Call Site 116 <<
	.uleb128 Ltmp1411-Ltmp1408              ;   Call between Ltmp1408 and Ltmp1411
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1412-Lfunc_begin24         ; >> Call Site 117 <<
	.uleb128 Ltmp1413-Ltmp1412              ;   Call between Ltmp1412 and Ltmp1413
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1414-Lfunc_begin24         ; >> Call Site 118 <<
	.uleb128 Ltmp1419-Ltmp1414              ;   Call between Ltmp1414 and Ltmp1419
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1420-Lfunc_begin24         ; >> Call Site 119 <<
	.uleb128 Ltmp1421-Ltmp1420              ;   Call between Ltmp1420 and Ltmp1421
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1422-Lfunc_begin24         ; >> Call Site 120 <<
	.uleb128 Ltmp1429-Ltmp1422              ;   Call between Ltmp1422 and Ltmp1429
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1430-Lfunc_begin24         ; >> Call Site 121 <<
	.uleb128 Ltmp1431-Ltmp1430              ;   Call between Ltmp1430 and Ltmp1431
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1432-Lfunc_begin24         ; >> Call Site 122 <<
	.uleb128 Ltmp1437-Ltmp1432              ;   Call between Ltmp1432 and Ltmp1437
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1438-Lfunc_begin24         ; >> Call Site 123 <<
	.uleb128 Ltmp1439-Ltmp1438              ;   Call between Ltmp1438 and Ltmp1439
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1440-Lfunc_begin24         ; >> Call Site 124 <<
	.uleb128 Ltmp1443-Ltmp1440              ;   Call between Ltmp1440 and Ltmp1443
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1444-Lfunc_begin24         ; >> Call Site 125 <<
	.uleb128 Ltmp1445-Ltmp1444              ;   Call between Ltmp1444 and Ltmp1445
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1446-Lfunc_begin24         ; >> Call Site 126 <<
	.uleb128 Ltmp1449-Ltmp1446              ;   Call between Ltmp1446 and Ltmp1449
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1450-Lfunc_begin24         ; >> Call Site 127 <<
	.uleb128 Ltmp1451-Ltmp1450              ;   Call between Ltmp1450 and Ltmp1451
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1452-Lfunc_begin24         ; >> Call Site 128 <<
	.uleb128 Ltmp1455-Ltmp1452              ;   Call between Ltmp1452 and Ltmp1455
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1456-Lfunc_begin24         ; >> Call Site 129 <<
	.uleb128 Ltmp1457-Ltmp1456              ;   Call between Ltmp1456 and Ltmp1457
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1458-Lfunc_begin24         ; >> Call Site 130 <<
	.uleb128 Ltmp1461-Ltmp1458              ;   Call between Ltmp1458 and Ltmp1461
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1462-Lfunc_begin24         ; >> Call Site 131 <<
	.uleb128 Ltmp1463-Ltmp1462              ;   Call between Ltmp1462 and Ltmp1463
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1464-Lfunc_begin24         ; >> Call Site 132 <<
	.uleb128 Ltmp1483-Ltmp1464              ;   Call between Ltmp1464 and Ltmp1483
	.uleb128 Ltmp1484-Lfunc_begin24         ;     jumps to Ltmp1484
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1498-Lfunc_begin24         ; >> Call Site 133 <<
	.uleb128 Ltmp1523-Ltmp1498              ;   Call between Ltmp1498 and Ltmp1523
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1523-Lfunc_begin24         ; >> Call Site 134 <<
	.uleb128 Ltmp1485-Ltmp1523              ;   Call between Ltmp1523 and Ltmp1485
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1485-Lfunc_begin24         ; >> Call Site 135 <<
	.uleb128 Ltmp1490-Ltmp1485              ;   Call between Ltmp1485 and Ltmp1490
	.uleb128 Ltmp1491-Lfunc_begin24         ;     jumps to Ltmp1491
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1492-Lfunc_begin24         ; >> Call Site 136 <<
	.uleb128 Ltmp1497-Ltmp1492              ;   Call between Ltmp1492 and Ltmp1497
	.uleb128 Ltmp1524-Lfunc_begin24         ;     jumps to Ltmp1524
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1497-Lfunc_begin24         ; >> Call Site 137 <<
	.uleb128 Lfunc_end24-Ltmp1497           ;   Call between Ltmp1497 and Lfunc_end24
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
Ltmp2669:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2669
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
Lloh1578:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1579:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1580:
	ldr	w8, [x8]
Lloh1581:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1582:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1583:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB34_2
; %bb.1:
Lloh1584:
	adrp	x19, _gLock@PAGE
Lloh1585:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh1586:
	adrp	x8, _gState@PAGE+2376
Lloh1587:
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
Lloh1588:
	adrp	x8, _gAppliedSBpid@PAGE
Lloh1589:
	ldr	x8, [x8, _gAppliedSBpid@PAGEOFF]
Lloh1590:
	adrp	x9, _g_inj_sbpid@GOTPAGE
Lloh1591:
	ldr	x9, [x9, _g_inj_sbpid@GOTPAGEOFF]
Lloh1592:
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
	tbz	x16, #62, Ltmp2670
	brk	#0xc471
Ltmp2670:
	b	_tg_apply_state
	.loh AdrpLdrGotLdr	Lloh1581, Lloh1582, Lloh1583
	.loh AdrpLdrGotLdr	Lloh1578, Lloh1579, Lloh1580
	.loh AdrpAdd	Lloh1586, Lloh1587
	.loh AdrpAdd	Lloh1584, Lloh1585
	.loh AdrpLdrGotLdr	Lloh1590, Lloh1591, Lloh1592
	.loh AdrpLdr	Lloh1588, Lloh1589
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
Lloh1593:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1594:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1595:
	ldr	w8, [x8]
Lloh1596:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1597:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1598:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB35_2
; %bb.1:
	mov	w20, #-1                        ; =0xffffffff
	b	LBB35_85
LBB35_2:
Lloh1599:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.646@PAGE
Lloh1600:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.646@PAGEOFF]
Lloh1601:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.648@PAGE
Lloh1602:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.648@PAGEOFF]
Ltmp1525:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1526:
; %bb.3:
	mov	x19, x0
Lloh1603:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1604:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1527:
	bl	_objc_msgSend
Ltmp1528:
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
Lloh1605:
	adrp	x19, _gLock@PAGE
Lloh1606:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh1607:
	adrp	x8, _gState@PAGE+2424
Lloh1608:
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
Lloh1609:
	adrp	x8, lCPI35_0@PAGE
Lloh1610:
	ldr	d0, [x8, lCPI35_0@PAGEOFF]
	fcsel	d8, d8, d0, ne
Lloh1611:
	adrp	x8, lCPI35_1@PAGE
Lloh1612:
	ldr	d0, [x8, lCPI35_1@PAGEOFF]
	fcsel	d9, d9, d0, ne
LBB35_6:
Lloh1613:
	adrp	x8, _gWin@PAGE
Lloh1614:
	ldr	x0, [x8, _gWin@PAGEOFF]
	movi.2d	v12, #0000000000000000
	cbz	x0, LBB35_9
; %bb.7:
Lloh1615:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1616:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1530:
	bl	_objc_msgSend
Ltmp1531:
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
Lloh1617:
	adrp	x8, _gBounds@PAGE
Lloh1618:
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
Lloh1619:
	adrp	x8, _gDetectedRotation@PAGE
Lloh1620:
	ldr	w21, [x8, _gDetectedRotation@PAGEOFF]
	b	LBB35_65
LBB35_14:
	str	d0, [x8, _gLastOrientPoll@PAGEOFF]
	adrp	x8, _gOrientNotifStarted@PAGE
	ldrb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh1621:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.908@PAGE
Lloh1622:
	ldr	x20, [x10, _OBJC_SELECTOR_REFERENCES_.908@PAGEOFF]
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.906@PAGE
	tbnz	w9, #0, LBB35_18
; %bb.15:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.906@PAGEOFF]
Ltmp1533:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1534:
; %bb.16:
	mov	x21, x0
Lloh1623:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.910@PAGE
Lloh1624:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.910@PAGEOFF]
Ltmp1535:
	bl	_objc_msgSend
Ltmp1536:
; %bb.17:
	mov	x0, x21
	bl	_objc_release
LBB35_18:
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.906@PAGEOFF]
Ltmp1538:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1539:
; %bb.19:
	mov	x21, x0
Lloh1625:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.912@PAGE
Lloh1626:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.912@PAGEOFF]
Ltmp1540:
	bl	_objc_msgSend
Ltmp1541:
; %bb.20:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
LBB35_21:
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.714@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.714@PAGEOFF]
Lloh1627:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.716@PAGE
Lloh1628:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.716@PAGEOFF]
Ltmp1543:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1544:
; %bb.22:
	mov	x23, x0
Lloh1629:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.914@PAGE
Lloh1630:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.914@PAGEOFF]
Ltmp1545:
	bl	_objc_msgSend
Ltmp1546:
; %bb.23:
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
LBB35_24:
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.714@PAGEOFF]
Ltmp1548:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1549:
; %bb.25:
	mov	x23, x0
	cbz	x0, LBB35_30
; %bb.26:
Lloh1631:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.916@PAGE
Lloh1632:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.916@PAGEOFF]
Ltmp1550:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp1551:
; %bb.27:
	tbz	w0, #0, LBB35_30
; %bb.28:
Ltmp1552:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_msgSend
Ltmp1553:
; %bb.29:
	mov	x22, x0
	b	LBB35_31
LBB35_30:
	mov	w22, #0                         ; =0x0
LBB35_31:
	mov	x0, x23
	bl	_objc_release
LBB35_32:
Ltmp1555:
Lloh1633:
	adrp	x0, l__unnamed_cfstring_.919@PAGE
Lloh1634:
	add	x0, x0, l__unnamed_cfstring_.919@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp1556:
; %bb.33:
	cbz	x0, LBB35_50
; %bb.34:
Ltmp1558:
	bl	_objc_alloc_init
Ltmp1559:
; %bb.35:
	mov	x24, x0
	cbz	x0, LBB35_40
; %bb.36:
Lloh1635:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.916@PAGE
Lloh1636:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.916@PAGEOFF]
Ltmp1560:
	mov	x0, x24
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp1561:
; %bb.37:
	tbz	w0, #0, LBB35_40
; %bb.38:
Ltmp1562:
	mov	x0, x24
	mov	x1, x23
	bl	_objc_msgSend
Ltmp1563:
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
Ltmp1532:
	cmp	w1, #1
	b.ne	LBB35_100
; %bb.43:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB35_9
LBB35_44:
Ltmp1537:
	cmp	w1, #1
	b.ne	LBB35_100
; %bb.45:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB35_18
LBB35_46:
Ltmp1557:
	b	LBB35_48
LBB35_47:
Ltmp1564:
LBB35_48:
	cmp	w1, #1
	b.ne	LBB35_100
; %bb.49:
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB35_50:
	mov	w23, #0                         ; =0x0
LBB35_51:
Ltmp1565:
	bl	_tg_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1566:
; %bb.52:
	mov	x25, x0
	cbz	x0, LBB35_55
; %bb.53:
Lloh1637:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.921@PAGE
Lloh1638:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.921@PAGEOFF]
Ltmp1567:
	mov	x0, x25
	bl	_objc_msgSend
Ltmp1568:
; %bb.54:
	mov	x24, x0
	b	LBB35_56
LBB35_55:
	mov	w24, #0                         ; =0x0
LBB35_56:
	mov	x0, x25
	bl	_objc_release
LBB35_57:
Lloh1639:
	adrp	x8, _gDetectRawDevice@PAGE
	str	w20, [x8, _gDetectRawDevice@PAGEOFF]
Lloh1640:
	adrp	x8, _gDetectRawUI@PAGE
	adrp	x9, _gDetectRawScene@PAGE
	str	w21, [x8, _gDetectRawUI@PAGEOFF]
	str	w24, [x9, _gDetectRawScene@PAGEOFF]
Lloh1641:
	adrp	x8, _gDetectRawActive@PAGE
	str	w22, [x8, _gDetectRawActive@PAGEOFF]
	adrp	x10, _gDetectRawFBS@PAGE
	sub	w9, w22, #1
Lloh1642:
	adrp	x8, l__unnamed_cfstring_.203@PAGE
Lloh1643:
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
Lloh1644:
	adrp	x8, l__unnamed_cfstring_.478@PAGE
Lloh1645:
	add	x8, x8, l__unnamed_cfstring_.478@PAGEOFF
	cmp	w9, #4
	b.lo	LBB35_61
; %bb.59:
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
	sub	w9, w23, #1
Lloh1646:
	adrp	x8, l__unnamed_cfstring_.487@PAGE
Lloh1647:
	add	x8, x8, l__unnamed_cfstring_.487@PAGEOFF
	cmp	w9, #4
	b.lo	LBB35_61
; %bb.60:
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
	sub	w9, w24, #1
Lloh1648:
	adrp	x8, l__unnamed_cfstring_.484@PAGE
Lloh1649:
	add	x8, x8, l__unnamed_cfstring_.484@PAGEOFF
	cmp	w9, #4
	b.hs	LBB35_86
LBB35_61:
Lloh1650:
	adrp	x10, l_switch.table.tg_refresh_geometry.933@PAGE
Lloh1651:
	add	x10, x10, l_switch.table.tg_refresh_geometry.933@PAGEOFF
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
Lloh1652:
	adrp	x8, _gLastLandscapeRotation@PAGE
Lloh1653:
	ldr	w21, [x8, _gLastLandscapeRotation@PAGEOFF]
LBB35_69:
Lloh1654:
	adrp	x0, _gLock@PAGE
Lloh1655:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Lloh1656:
	adrp	x8, _gState@PAGE+2424
Lloh1657:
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
Lloh1658:
	adrp	x9, _gState@PAGE+2440
Lloh1659:
	ldr	d0, [x9, _gState@PAGEOFF+2440]
	fabd	d1, d0, d9
	fmov	d0, #0.50000000
	fcmp	d1, d0
	b.gt	LBB35_76
; %bb.73:
Lloh1660:
	adrp	x9, _gState@PAGE+2448
Lloh1661:
	ldr	d1, [x9, _gState@PAGEOFF+2448]
	fabd	d1, d1, d8
	fcmp	d1, d0
	b.gt	LBB35_76
; %bb.74:
Lloh1662:
	adrp	x9, _gState@PAGE+2456
Lloh1663:
	ldr	d1, [x9, _gState@PAGEOFF+2456]
	cmp	w26, #0
	movi.2d	v0, #0000000000000000
	fcsel	d11, d12, d0, ne
	fabd	d2, d1, d11
	fmov	d1, #0.50000000
	fcmp	d2, d1
	b.gt	LBB35_76
; %bb.75:
Lloh1664:
	adrp	x9, _gState@PAGE+2464
Lloh1665:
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
Lloh1666:
	adrp	x0, _gLock@PAGE
Lloh1667:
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
Lloh1668:
	adrp	x8, l__unnamed_cfstring_.924@PAGE
Lloh1669:
	add	x8, x8, l__unnamed_cfstring_.924@PAGEOFF
	str	x8, [x25, _gRotationSource@PAGEOFF]
	bl	_objc_release
	tbz	w21, #31, LBB35_62
LBB35_88:
	ldr	x0, [x25, _gRotationSource@PAGEOFF]
Lloh1670:
	adrp	x8, l__unnamed_cfstring_.19@PAGE
Lloh1671:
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
Ltmp1569:
	cmp	w1, #1
	b.ne	LBB35_100
; %bb.91:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w24, #0                         ; =0x0
	b	LBB35_57
LBB35_92:
Ltmp1554:
	cmp	w1, #1
	b.ne	LBB35_100
; %bb.93:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w22, #0                         ; =0x0
	b	LBB35_32
LBB35_94:
Ltmp1547:
	cmp	w1, #1
	b.ne	LBB35_100
; %bb.95:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w21, #0                         ; =0x0
	b	LBB35_24
LBB35_96:
Ltmp1542:
	cmp	w1, #1
	b.ne	LBB35_100
; %bb.97:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w20, #0                         ; =0x0
	b	LBB35_21
LBB35_98:
Ltmp1529:
	cmp	w1, #1
	b.ne	LBB35_100
; %bb.99:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB35_5
LBB35_100:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1596, Lloh1597, Lloh1598
	.loh AdrpLdrGotLdr	Lloh1593, Lloh1594, Lloh1595
	.loh AdrpLdr	Lloh1601, Lloh1602
	.loh AdrpAdrp	Lloh1599, Lloh1601
	.loh AdrpLdr	Lloh1599, Lloh1600
	.loh AdrpLdr	Lloh1603, Lloh1604
	.loh AdrpLdr	Lloh1611, Lloh1612
	.loh AdrpAdrp	Lloh1609, Lloh1611
	.loh AdrpLdr	Lloh1609, Lloh1610
	.loh AdrpAdd	Lloh1607, Lloh1608
	.loh AdrpAdd	Lloh1605, Lloh1606
	.loh AdrpLdr	Lloh1613, Lloh1614
	.loh AdrpLdr	Lloh1615, Lloh1616
	.loh AdrpAdd	Lloh1617, Lloh1618
	.loh AdrpLdr	Lloh1619, Lloh1620
	.loh AdrpLdr	Lloh1621, Lloh1622
	.loh AdrpLdr	Lloh1623, Lloh1624
	.loh AdrpLdr	Lloh1625, Lloh1626
	.loh AdrpLdr	Lloh1627, Lloh1628
	.loh AdrpLdr	Lloh1629, Lloh1630
	.loh AdrpLdr	Lloh1631, Lloh1632
	.loh AdrpAdd	Lloh1633, Lloh1634
	.loh AdrpLdr	Lloh1635, Lloh1636
	.loh AdrpLdr	Lloh1637, Lloh1638
	.loh AdrpAdd	Lloh1642, Lloh1643
	.loh AdrpAdrp	Lloh1641, Lloh1642
	.loh AdrpAdrp	Lloh1640, Lloh1641
	.loh AdrpAdrp	Lloh1639, Lloh1640
	.loh AdrpAdd	Lloh1644, Lloh1645
	.loh AdrpAdd	Lloh1646, Lloh1647
	.loh AdrpAdd	Lloh1648, Lloh1649
	.loh AdrpAdd	Lloh1650, Lloh1651
	.loh AdrpLdr	Lloh1652, Lloh1653
	.loh AdrpAdd	Lloh1656, Lloh1657
	.loh AdrpAdd	Lloh1654, Lloh1655
	.loh AdrpLdr	Lloh1658, Lloh1659
	.loh AdrpLdr	Lloh1660, Lloh1661
	.loh AdrpLdr	Lloh1662, Lloh1663
	.loh AdrpLdr	Lloh1664, Lloh1665
	.loh AdrpAdd	Lloh1666, Lloh1667
	.loh AdrpAdd	Lloh1668, Lloh1669
	.loh AdrpAdd	Lloh1670, Lloh1671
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
	.uleb128 Ltmp1525-Lfunc_begin25         ; >> Call Site 1 <<
	.uleb128 Ltmp1528-Ltmp1525              ;   Call between Ltmp1525 and Ltmp1528
	.uleb128 Ltmp1529-Lfunc_begin25         ;     jumps to Ltmp1529
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1528-Lfunc_begin25         ; >> Call Site 2 <<
	.uleb128 Ltmp1530-Ltmp1528              ;   Call between Ltmp1528 and Ltmp1530
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1530-Lfunc_begin25         ; >> Call Site 3 <<
	.uleb128 Ltmp1531-Ltmp1530              ;   Call between Ltmp1530 and Ltmp1531
	.uleb128 Ltmp1532-Lfunc_begin25         ;     jumps to Ltmp1532
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1531-Lfunc_begin25         ; >> Call Site 4 <<
	.uleb128 Ltmp1533-Ltmp1531              ;   Call between Ltmp1531 and Ltmp1533
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1533-Lfunc_begin25         ; >> Call Site 5 <<
	.uleb128 Ltmp1536-Ltmp1533              ;   Call between Ltmp1533 and Ltmp1536
	.uleb128 Ltmp1537-Lfunc_begin25         ;     jumps to Ltmp1537
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1536-Lfunc_begin25         ; >> Call Site 6 <<
	.uleb128 Ltmp1538-Ltmp1536              ;   Call between Ltmp1536 and Ltmp1538
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1538-Lfunc_begin25         ; >> Call Site 7 <<
	.uleb128 Ltmp1541-Ltmp1538              ;   Call between Ltmp1538 and Ltmp1541
	.uleb128 Ltmp1542-Lfunc_begin25         ;     jumps to Ltmp1542
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1541-Lfunc_begin25         ; >> Call Site 8 <<
	.uleb128 Ltmp1543-Ltmp1541              ;   Call between Ltmp1541 and Ltmp1543
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1543-Lfunc_begin25         ; >> Call Site 9 <<
	.uleb128 Ltmp1546-Ltmp1543              ;   Call between Ltmp1543 and Ltmp1546
	.uleb128 Ltmp1547-Lfunc_begin25         ;     jumps to Ltmp1547
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1546-Lfunc_begin25         ; >> Call Site 10 <<
	.uleb128 Ltmp1548-Ltmp1546              ;   Call between Ltmp1546 and Ltmp1548
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1548-Lfunc_begin25         ; >> Call Site 11 <<
	.uleb128 Ltmp1553-Ltmp1548              ;   Call between Ltmp1548 and Ltmp1553
	.uleb128 Ltmp1554-Lfunc_begin25         ;     jumps to Ltmp1554
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1553-Lfunc_begin25         ; >> Call Site 12 <<
	.uleb128 Ltmp1555-Ltmp1553              ;   Call between Ltmp1553 and Ltmp1555
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1555-Lfunc_begin25         ; >> Call Site 13 <<
	.uleb128 Ltmp1556-Ltmp1555              ;   Call between Ltmp1555 and Ltmp1556
	.uleb128 Ltmp1557-Lfunc_begin25         ;     jumps to Ltmp1557
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1558-Lfunc_begin25         ; >> Call Site 14 <<
	.uleb128 Ltmp1563-Ltmp1558              ;   Call between Ltmp1558 and Ltmp1563
	.uleb128 Ltmp1564-Lfunc_begin25         ;     jumps to Ltmp1564
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1563-Lfunc_begin25         ; >> Call Site 15 <<
	.uleb128 Ltmp1565-Ltmp1563              ;   Call between Ltmp1563 and Ltmp1565
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1565-Lfunc_begin25         ; >> Call Site 16 <<
	.uleb128 Ltmp1568-Ltmp1565              ;   Call between Ltmp1565 and Ltmp1568
	.uleb128 Ltmp1569-Lfunc_begin25         ;     jumps to Ltmp1569
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1568-Lfunc_begin25         ; >> Call Site 17 <<
	.uleb128 Lfunc_end25-Ltmp1568           ;   Call between Ltmp1568 and Lfunc_end25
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
Ltmp2671:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2671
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
Lloh1672:
	adrp	x9, _g_rl_ready@GOTPAGE
Lloh1673:
	ldr	x9, [x9, _g_rl_ready@GOTPAGEOFF]
Lloh1674:
	ldr	w9, [x9]
	cmp	w8, #1
	ccmp	w9, #0, #4, eq
	b.ne	LBB36_2
; %bb.1:
	mov	w0, #0                          ; =0x0
	ret
LBB36_2:
Lloh1675:
	adrp	x8, _g_inj_ready@GOTPAGE
Lloh1676:
	ldr	x8, [x8, _g_inj_ready@GOTPAGEOFF]
Lloh1677:
	ldr	w8, [x8]
	cmp	w8, #0
	cset	w0, ne
	ret
	.loh AdrpLdrGotLdr	Lloh1672, Lloh1673, Lloh1674
	.loh AdrpLdrGotLdr	Lloh1675, Lloh1676, Lloh1677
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
Lloh1678:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1679:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1680:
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
Lloh1681:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1682:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1683:
	ldr	w8, [x8]
Lloh1684:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1685:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1686:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB37_4
; %bb.2:
	str	x19, [sp, #48]                  ; 8-byte Folded Spill
Lloh1687:
	adrp	x21, l__unnamed_nsdictionary_.495@PAGE
Lloh1688:
	add	x21, x21, l__unnamed_nsdictionary_.495@PAGEOFF
	b	LBB37_87
LBB37_3:
	str	x19, [sp, #48]                  ; 8-byte Folded Spill
Lloh1689:
	adrp	x21, l__unnamed_nsdictionary_.491@PAGE
Lloh1690:
	add	x21, x21, l__unnamed_nsdictionary_.491@PAGEOFF
	b	LBB37_87
LBB37_4:
Lloh1691:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1692:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Ltmp1570:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1571:
; %bb.5:
Ltmp1572:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp1573:
; %bb.6:
	tbnz	w0, #0, LBB37_8
; %bb.7:
	mov	x0, x19
	bl	_objc_release
Lloh1693:
	adrp	x19, ___NSDictionary0__struct@GOTPAGE
Lloh1694:
	ldr	x19, [x19, ___NSDictionary0__struct@GOTPAGEOFF]
LBB37_8:
Lloh1695:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.497@PAGE
Lloh1696:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.497@PAGEOFF]
Ltmp1575:
Lloh1697:
	adrp	x2, l__unnamed_cfstring_.188@PAGE
Lloh1698:
	add	x2, x2, l__unnamed_cfstring_.188@PAGEOFF
	str	x19, [sp, #48]                  ; 8-byte Folded Spill
	mov	x0, x19
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1576:
; %bb.9:
	mov	x21, x0
Lloh1699:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.499@PAGE
Lloh1700:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.499@PAGEOFF]
Ltmp1577:
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
Ltmp1578:
; %bb.10:
	tbz	w0, #0, LBB37_14
; %bb.11:
Ltmp1579:
Lloh1701:
	adrp	x2, l__unnamed_cfstring_.188@PAGE
Lloh1702:
	add	x2, x2, l__unnamed_cfstring_.188@PAGEOFF
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1580:
; %bb.12:
Ltmp1581:
	mov	x22, x0
	mov	x1, x19
	bl	_objc_msgSend
	str	w0, [sp, #28]                   ; 4-byte Folded Spill
Ltmp1582:
; %bb.13:
	mov	x0, x22
	bl	_objc_release
	b	LBB37_15
LBB37_14:
	str	wzr, [sp, #28]                  ; 4-byte Folded Spill
LBB37_15:
	mov	x0, x21
	bl	_objc_release
Ltmp1584:
Lloh1703:
	adrp	x2, l__unnamed_cfstring_.191@PAGE
Lloh1704:
	add	x2, x2, l__unnamed_cfstring_.191@PAGEOFF
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1585:
; %bb.16:
Ltmp1586:
	mov	x21, x0
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
Ltmp1587:
; %bb.17:
	tbz	w0, #0, LBB37_21
; %bb.18:
Ltmp1588:
Lloh1705:
	adrp	x2, l__unnamed_cfstring_.191@PAGE
Lloh1706:
	add	x2, x2, l__unnamed_cfstring_.191@PAGEOFF
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1589:
; %bb.19:
Ltmp1590:
	mov	x22, x0
	mov	x1, x19
	bl	_objc_msgSend
Ltmp1591:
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
Ltmp1593:
Lloh1707:
	adrp	x2, l__unnamed_cfstring_.80@PAGE
Lloh1708:
	add	x2, x2, l__unnamed_cfstring_.80@PAGEOFF
	ldr	x20, [sp, #48]                  ; 8-byte Folded Reload
	mov	x0, x20
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1594:
; %bb.23:
	mov	x19, x0
Lloh1709:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.500@PAGE
Lloh1710:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.500@PAGEOFF]
Ltmp1595:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1596:
; %bb.24:
Ltmp1597:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp1598:
; %bb.25:
	tbz	w0, #0, LBB37_28
; %bb.26:
Ltmp1599:
Lloh1711:
	adrp	x2, l__unnamed_cfstring_.80@PAGE
Lloh1712:
	add	x2, x2, l__unnamed_cfstring_.80@PAGEOFF
	mov	x0, x20
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1600:
; %bb.27:
	mov	x20, x0
	b	LBB37_29
LBB37_28:
Lloh1713:
	adrp	x20, ___NSArray0__struct@GOTPAGE
Lloh1714:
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
Lloh1715:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.502@PAGE
Lloh1716:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.502@PAGEOFF]
Ltmp1602:
	add	x2, sp, #64
	add	x3, sp, #160
	mov	x0, x20
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1603:
; %bb.30:
	mov	x26, x0
	str	x20, [sp, #56]                  ; 8-byte Folded Spill
	mov	w21, #0                         ; =0x0
	cbz	x0, LBB37_66
; %bb.31:
	ldr	x8, [sp, #80]
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.504@PAGE
	ldr	x20, [x8]
LBB37_32:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB37_33 Depth 2
	mov	x22, #0                         ; =0x0
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.504@PAGEOFF]
	str	x8, [sp, #32]                   ; 8-byte Folded Spill
LBB37_33:                               ;   Parent Loop BB37_32 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	LBB37_35
; %bb.34:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1605:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp1606:
LBB37_35:                               ;   in Loop: Header=BB37_33 Depth=2
	cmp	w21, #63
	b.gt	LBB37_66
; %bb.36:                               ;   in Loop: Header=BB37_33 Depth=2
	ldr	x8, [sp, #72]
	add	x8, x8, x22, lsl #3
	ldr	x25, [x8]
Lloh1717:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1718:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Ltmp1607:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1608:
; %bb.37:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1609:
	mov	x0, x25
	bl	_objc_opt_isKindOfClass
Ltmp1610:
; %bb.38:                               ;   in Loop: Header=BB37_33 Depth=2
	tbz	w0, #0, LBB37_63
; %bb.39:                               ;   in Loop: Header=BB37_33 Depth=2
	mov	x0, x25
	bl	_objc_retain
Ltmp1612:
	mov	x0, x25
	mov	x1, x24
Lloh1719:
	adrp	x2, l__unnamed_cfstring_.343@PAGE
Lloh1720:
	add	x2, x2, l__unnamed_cfstring_.343@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1613:
; %bb.40:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1615:
	mov	x19, x0
	mov	x0, x25
	mov	x1, x24
Lloh1721:
	adrp	x2, l__unnamed_cfstring_.346@PAGE
Lloh1722:
	add	x2, x2, l__unnamed_cfstring_.346@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1616:
; %bb.41:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1618:
	mov	x27, x0
	mov	x0, x25
	mov	x1, x24
Lloh1723:
	adrp	x2, l__unnamed_cfstring_.349@PAGE
Lloh1724:
	add	x2, x2, l__unnamed_cfstring_.349@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1619:
; %bb.42:                               ;   in Loop: Header=BB37_33 Depth=2
	mov	x28, x0
Lloh1725:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh1726:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1620:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1621:
; %bb.43:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1622:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp1623:
; %bb.44:                               ;   in Loop: Header=BB37_33 Depth=2
	tbz	w0, #0, LBB37_59
; %bb.45:                               ;   in Loop: Header=BB37_33 Depth=2
Lloh1727:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh1728:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1624:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1625:
; %bb.46:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1626:
	mov	x0, x27
	bl	_objc_opt_isKindOfClass
Ltmp1627:
; %bb.47:                               ;   in Loop: Header=BB37_33 Depth=2
	tbz	w0, #0, LBB37_59
; %bb.48:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1629:
	mov	x0, x19
	ldr	x23, [sp, #32]                  ; 8-byte Folded Reload
	mov	x1, x23
	bl	_objc_msgSend
Ltmp1630:
; %bb.49:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1632:
	mov.16b	v8, v0
	mov	x0, x27
	mov	x1, x23
	bl	_objc_msgSend
Ltmp1633:
; %bb.50:                               ;   in Loop: Header=BB37_33 Depth=2
	mov.16b	v9, v0
Lloh1729:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh1730:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1635:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1636:
; %bb.51:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1637:
	mov	x0, x28
	bl	_objc_opt_isKindOfClass
Ltmp1638:
; %bb.52:                               ;   in Loop: Header=BB37_33 Depth=2
	fmov	d10, #24.00000000
	tbz	w0, #0, LBB37_55
; %bb.53:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1639:
	mov	x0, x28
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1640:
; %bb.54:                               ;   in Loop: Header=BB37_33 Depth=2
	mov.16b	v10, v0
LBB37_55:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1641:
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_point_valid
Ltmp1642:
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
Ltmp1644:
	mov	x0, x28
	bl	_objc_release
Ltmp1645:
; %bb.60:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1646:
	mov	x0, x27
	bl	_objc_release
Ltmp1647:
; %bb.61:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1648:
	mov	x0, x19
	bl	_objc_release
Ltmp1649:
; %bb.62:                               ;   in Loop: Header=BB37_33 Depth=2
Ltmp1650:
	mov	x0, x25
	bl	_objc_release
Ltmp1651:
LBB37_63:                               ;   in Loop: Header=BB37_33 Depth=2
	add	x22, x22, #1
	cmp	x26, x22
	b.ne	LBB37_33
; %bb.64:                               ;   in Loop: Header=BB37_32 Depth=1
Ltmp1652:
	add	x2, sp, #64
	add	x3, sp, #160
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1653:
; %bb.65:                               ;   in Loop: Header=BB37_32 Depth=1
	mov	x26, x0
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.504@PAGE
	cbnz	x0, LBB37_32
LBB37_66:
Ltmp1655:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1656:
; %bb.67:
Ltmp1657:
	bl	_tg_check_failures
Ltmp1658:
; %bb.68:
Lloh1731:
	adrp	x8, __MergedGlobals@PAGE
Lloh1732:
	add	x8, x8, __MergedGlobals@PAGEOFF
	add	x9, x8, #4
	stlr	wzr, [x9]
	stlr	wzr, [x8]
Ltmp1659:
Lloh1733:
	adrp	x0, _gLock@PAGE
Lloh1734:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1660:
; %bb.69:
	adrp	x8, _gState@PAGE+2595
	strb	wzr, [x8, _gState@PAGEOFF+2595]
Ltmp1661:
Lloh1735:
	adrp	x0, _gLock@PAGE
Lloh1736:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1662:
; %bb.70:
Ltmp1663:
	bl	_tg_drop_stale_window_if_needed
Ltmp1664:
; %bb.71:
Ltmp1665:
	bl	_tg_refresh_geometry
Ltmp1666:
; %bb.72:
Ltmp1667:
Lloh1737:
	adrp	x0, _gLock@PAGE
Lloh1738:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1668:
; %bb.73:
Lloh1739:
	adrp	x8, _gState@PAGE+2424
Lloh1740:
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
Ltmp1670:
	mov	x0, x19
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_validate_circle
Ltmp1671:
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
Lloh1741:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.506@PAGE
Lloh1742:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.506@PAGEOFF]
Ltmp1673:
	bl	_objc_msgSend
Ltmp1674:
	b	LBB37_80
LBB37_79:
Lloh1743:
	adrp	x0, l__unnamed_cfstring_.463@PAGE
Lloh1744:
	add	x0, x0, l__unnamed_cfstring_.463@PAGEOFF
LBB37_80:
	cmp	w21, #0
	cset	w19, gt
	adrp	x9, _gScriptOwner@PAGE
	ldr	x8, [x9, _gScriptOwner@PAGEOFF]
	str	x0, [x9, _gScriptOwner@PAGEOFF]
Ltmp1675:
	mov	x0, x8
	bl	_objc_release
Ltmp1676:
; %bb.81:
Lloh1745:
	adrp	x8, _gState@PAGE
Lloh1746:
	add	x8, x8, _gState@PAGEOFF
	ldp	w9, w10, [sp, #24]              ; 8-byte Folded Reload
	strb	w10, [x8]
	strb	w9, [x8, #1]
	cbz	w19, LBB37_83
; %bb.82:
	mov	w8, #24                         ; =0x18
	umull	x2, w21, w8
Lloh1747:
	adrp	x0, _gState@PAGE+40
Lloh1748:
	add	x0, x0, _gState@PAGEOFF+40
	add	x1, sp, #288
	mov	w3, #2560                       ; =0xa00
	bl	___memcpy_chk
LBB37_83:
	adrp	x8, _gState@PAGE+1576
	str	w21, [x8, _gState@PAGEOFF+1576]
Ltmp1677:
Lloh1749:
	adrp	x0, _gLock@PAGE
Lloh1750:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1678:
; %bb.84:
Ltmp1679:
	bl	_tg_apply_effective_state
Ltmp1680:
; %bb.85:
Ltmp1681:
	bl	_touchguard_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1682:
; %bb.86:
Ltmp1699:
	mov	x21, x0
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1700:
LBB37_87:
Ltmp1701:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1702:
; %bb.88:
Ltmp1703:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1704:
; %bb.89:
	ldur	x8, [x29, #-128]
Lloh1751:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1752:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1753:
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
	tbz	x16, #62, Ltmp2672
	brk	#0xc471
Ltmp2672:
	b	_objc_autoreleaseReturnValue
LBB37_91:
	bl	___stack_chk_fail
LBB37_92:
Ltmp1654:
	b	LBB37_109
LBB37_93:
Ltmp1604:
	b	LBB37_109
LBB37_94:
Ltmp1574:
	str	x19, [sp, #48]                  ; 8-byte Folded Spill
	mov	x19, x0
	cbnz	w1, LBB37_110
	b	LBB37_121
LBB37_95:
Ltmp1634:
	b	LBB37_109
LBB37_96:
Ltmp1631:
	b	LBB37_109
LBB37_97:
Ltmp1592:
	b	LBB37_107
LBB37_98:
Ltmp1583:
	b	LBB37_107
LBB37_99:
Ltmp1601:
	b	LBB37_107
LBB37_100:
Ltmp1683:
	b	LBB37_107
LBB37_101:
Ltmp1669:
	b	LBB37_107
LBB37_102:
Ltmp1643:
	b	LBB37_107
LBB37_103:
Ltmp1614:
	b	LBB37_109
LBB37_104:
Ltmp1617:
	b	LBB37_109
LBB37_105:
Ltmp1672:
	b	LBB37_109
LBB37_106:
Ltmp1628:
LBB37_107:
	mov	x19, x0
	b	LBB37_110
LBB37_108:
Ltmp1611:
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
Lloh1754:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh1755:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp1684:
	str	x19, [sp]
Lloh1756:
	adrp	x2, l__unnamed_cfstring_.509@PAGE
Lloh1757:
	add	x2, x2, l__unnamed_cfstring_.509@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1685:
; %bb.112:
Ltmp1686:
	mov	x22, x0
	bl	_tg_enter_failsafe
Ltmp1687:
; %bb.113:
Ltmp1688:
	mov	x0, x22
	bl	_objc_release
Ltmp1689:
; %bb.114:
Lloh1758:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh1759:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
Lloh1760:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1761:
	ldr	x10, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1762:
	adrp	x9, l__unnamed_cfstring_.71@PAGE
Lloh1763:
	add	x9, x9, l__unnamed_cfstring_.71@PAGEOFF
	str	x8, [sp, #128]
	stp	x9, x10, [sp, #136]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp1690:
	str	x19, [sp]
Lloh1764:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh1765:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1691:
; %bb.115:
	mov	x22, x0
	str	x0, [sp, #152]
Lloh1766:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1767:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh1768:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh1769:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp1692:
	add	x2, sp, #144
	add	x3, sp, #128
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1693:
; %bb.116:
Ltmp1695:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Ltmp1696:
; %bb.117:
Ltmp1697:
	mov	x0, x19
	bl	_objc_release
Ltmp1698:
; %bb.118:
	bl	_objc_end_catch
	b	LBB37_87
LBB37_119:
Ltmp1694:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB37_121
LBB37_120:
Ltmp1705:
	mov	x19, x0
LBB37_121:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1678, Lloh1679, Lloh1680
	.loh AdrpLdrGotLdr	Lloh1684, Lloh1685, Lloh1686
	.loh AdrpLdrGotLdr	Lloh1681, Lloh1682, Lloh1683
	.loh AdrpAdd	Lloh1687, Lloh1688
	.loh AdrpAdd	Lloh1689, Lloh1690
	.loh AdrpLdr	Lloh1691, Lloh1692
	.loh AdrpLdrGot	Lloh1693, Lloh1694
	.loh AdrpAdd	Lloh1697, Lloh1698
	.loh AdrpLdr	Lloh1695, Lloh1696
	.loh AdrpLdr	Lloh1699, Lloh1700
	.loh AdrpAdd	Lloh1701, Lloh1702
	.loh AdrpAdd	Lloh1703, Lloh1704
	.loh AdrpAdd	Lloh1705, Lloh1706
	.loh AdrpAdd	Lloh1707, Lloh1708
	.loh AdrpLdr	Lloh1709, Lloh1710
	.loh AdrpAdd	Lloh1711, Lloh1712
	.loh AdrpLdrGot	Lloh1713, Lloh1714
	.loh AdrpLdr	Lloh1715, Lloh1716
	.loh AdrpLdr	Lloh1717, Lloh1718
	.loh AdrpAdd	Lloh1719, Lloh1720
	.loh AdrpAdd	Lloh1721, Lloh1722
	.loh AdrpAdd	Lloh1723, Lloh1724
	.loh AdrpLdr	Lloh1725, Lloh1726
	.loh AdrpLdr	Lloh1727, Lloh1728
	.loh AdrpLdr	Lloh1729, Lloh1730
	.loh AdrpAdd	Lloh1733, Lloh1734
	.loh AdrpAdd	Lloh1731, Lloh1732
	.loh AdrpAdd	Lloh1735, Lloh1736
	.loh AdrpAdd	Lloh1737, Lloh1738
	.loh AdrpAdd	Lloh1739, Lloh1740
	.loh AdrpLdr	Lloh1741, Lloh1742
	.loh AdrpAdd	Lloh1743, Lloh1744
	.loh AdrpAdd	Lloh1745, Lloh1746
	.loh AdrpAdd	Lloh1747, Lloh1748
	.loh AdrpAdd	Lloh1749, Lloh1750
	.loh AdrpLdrGotLdr	Lloh1751, Lloh1752, Lloh1753
	.loh AdrpAdd	Lloh1756, Lloh1757
	.loh AdrpLdr	Lloh1754, Lloh1755
	.loh AdrpAdd	Lloh1764, Lloh1765
	.loh AdrpAdd	Lloh1762, Lloh1763
	.loh AdrpAdrp	Lloh1760, Lloh1762
	.loh AdrpLdrGot	Lloh1760, Lloh1761
	.loh AdrpAdd	Lloh1758, Lloh1759
	.loh AdrpLdr	Lloh1768, Lloh1769
	.loh AdrpAdrp	Lloh1766, Lloh1768
	.loh AdrpLdr	Lloh1766, Lloh1767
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
	.uleb128 Ltmp1570-Lfunc_begin26         ;   Call between Lfunc_begin26 and Ltmp1570
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1570-Lfunc_begin26         ; >> Call Site 2 <<
	.uleb128 Ltmp1573-Ltmp1570              ;   Call between Ltmp1570 and Ltmp1573
	.uleb128 Ltmp1574-Lfunc_begin26         ;     jumps to Ltmp1574
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1573-Lfunc_begin26         ; >> Call Site 3 <<
	.uleb128 Ltmp1575-Ltmp1573              ;   Call between Ltmp1573 and Ltmp1575
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1575-Lfunc_begin26         ; >> Call Site 4 <<
	.uleb128 Ltmp1582-Ltmp1575              ;   Call between Ltmp1575 and Ltmp1582
	.uleb128 Ltmp1583-Lfunc_begin26         ;     jumps to Ltmp1583
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1582-Lfunc_begin26         ; >> Call Site 5 <<
	.uleb128 Ltmp1584-Ltmp1582              ;   Call between Ltmp1582 and Ltmp1584
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1584-Lfunc_begin26         ; >> Call Site 6 <<
	.uleb128 Ltmp1591-Ltmp1584              ;   Call between Ltmp1584 and Ltmp1591
	.uleb128 Ltmp1592-Lfunc_begin26         ;     jumps to Ltmp1592
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1591-Lfunc_begin26         ; >> Call Site 7 <<
	.uleb128 Ltmp1593-Ltmp1591              ;   Call between Ltmp1591 and Ltmp1593
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1593-Lfunc_begin26         ; >> Call Site 8 <<
	.uleb128 Ltmp1600-Ltmp1593              ;   Call between Ltmp1593 and Ltmp1600
	.uleb128 Ltmp1601-Lfunc_begin26         ;     jumps to Ltmp1601
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1600-Lfunc_begin26         ; >> Call Site 9 <<
	.uleb128 Ltmp1602-Ltmp1600              ;   Call between Ltmp1600 and Ltmp1602
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1602-Lfunc_begin26         ; >> Call Site 10 <<
	.uleb128 Ltmp1603-Ltmp1602              ;   Call between Ltmp1602 and Ltmp1603
	.uleb128 Ltmp1604-Lfunc_begin26         ;     jumps to Ltmp1604
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1605-Lfunc_begin26         ; >> Call Site 11 <<
	.uleb128 Ltmp1610-Ltmp1605              ;   Call between Ltmp1605 and Ltmp1610
	.uleb128 Ltmp1611-Lfunc_begin26         ;     jumps to Ltmp1611
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1610-Lfunc_begin26         ; >> Call Site 12 <<
	.uleb128 Ltmp1612-Ltmp1610              ;   Call between Ltmp1610 and Ltmp1612
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1612-Lfunc_begin26         ; >> Call Site 13 <<
	.uleb128 Ltmp1613-Ltmp1612              ;   Call between Ltmp1612 and Ltmp1613
	.uleb128 Ltmp1614-Lfunc_begin26         ;     jumps to Ltmp1614
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1615-Lfunc_begin26         ; >> Call Site 14 <<
	.uleb128 Ltmp1616-Ltmp1615              ;   Call between Ltmp1615 and Ltmp1616
	.uleb128 Ltmp1617-Lfunc_begin26         ;     jumps to Ltmp1617
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1618-Lfunc_begin26         ; >> Call Site 15 <<
	.uleb128 Ltmp1627-Ltmp1618              ;   Call between Ltmp1618 and Ltmp1627
	.uleb128 Ltmp1628-Lfunc_begin26         ;     jumps to Ltmp1628
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1629-Lfunc_begin26         ; >> Call Site 16 <<
	.uleb128 Ltmp1630-Ltmp1629              ;   Call between Ltmp1629 and Ltmp1630
	.uleb128 Ltmp1631-Lfunc_begin26         ;     jumps to Ltmp1631
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1632-Lfunc_begin26         ; >> Call Site 17 <<
	.uleb128 Ltmp1633-Ltmp1632              ;   Call between Ltmp1632 and Ltmp1633
	.uleb128 Ltmp1634-Lfunc_begin26         ;     jumps to Ltmp1634
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1635-Lfunc_begin26         ; >> Call Site 18 <<
	.uleb128 Ltmp1642-Ltmp1635              ;   Call between Ltmp1635 and Ltmp1642
	.uleb128 Ltmp1643-Lfunc_begin26         ;     jumps to Ltmp1643
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1644-Lfunc_begin26         ; >> Call Site 19 <<
	.uleb128 Ltmp1651-Ltmp1644              ;   Call between Ltmp1644 and Ltmp1651
	.uleb128 Ltmp1705-Lfunc_begin26         ;     jumps to Ltmp1705
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1652-Lfunc_begin26         ; >> Call Site 20 <<
	.uleb128 Ltmp1653-Ltmp1652              ;   Call between Ltmp1652 and Ltmp1653
	.uleb128 Ltmp1654-Lfunc_begin26         ;     jumps to Ltmp1654
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1655-Lfunc_begin26         ; >> Call Site 21 <<
	.uleb128 Ltmp1656-Ltmp1655              ;   Call between Ltmp1655 and Ltmp1656
	.uleb128 Ltmp1705-Lfunc_begin26         ;     jumps to Ltmp1705
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1657-Lfunc_begin26         ; >> Call Site 22 <<
	.uleb128 Ltmp1668-Ltmp1657              ;   Call between Ltmp1657 and Ltmp1668
	.uleb128 Ltmp1669-Lfunc_begin26         ;     jumps to Ltmp1669
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1670-Lfunc_begin26         ; >> Call Site 23 <<
	.uleb128 Ltmp1671-Ltmp1670              ;   Call between Ltmp1670 and Ltmp1671
	.uleb128 Ltmp1672-Lfunc_begin26         ;     jumps to Ltmp1672
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1673-Lfunc_begin26         ; >> Call Site 24 <<
	.uleb128 Ltmp1674-Ltmp1673              ;   Call between Ltmp1673 and Ltmp1674
	.uleb128 Ltmp1683-Lfunc_begin26         ;     jumps to Ltmp1683
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1675-Lfunc_begin26         ; >> Call Site 25 <<
	.uleb128 Ltmp1676-Ltmp1675              ;   Call between Ltmp1675 and Ltmp1676
	.uleb128 Ltmp1705-Lfunc_begin26         ;     jumps to Ltmp1705
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1677-Lfunc_begin26         ; >> Call Site 26 <<
	.uleb128 Ltmp1682-Ltmp1677              ;   Call between Ltmp1677 and Ltmp1682
	.uleb128 Ltmp1683-Lfunc_begin26         ;     jumps to Ltmp1683
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1699-Lfunc_begin26         ; >> Call Site 27 <<
	.uleb128 Ltmp1704-Ltmp1699              ;   Call between Ltmp1699 and Ltmp1704
	.uleb128 Ltmp1705-Lfunc_begin26         ;     jumps to Ltmp1705
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1704-Lfunc_begin26         ; >> Call Site 28 <<
	.uleb128 Ltmp1684-Ltmp1704              ;   Call between Ltmp1704 and Ltmp1684
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1684-Lfunc_begin26         ; >> Call Site 29 <<
	.uleb128 Ltmp1687-Ltmp1684              ;   Call between Ltmp1684 and Ltmp1687
	.uleb128 Ltmp1694-Lfunc_begin26         ;     jumps to Ltmp1694
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1688-Lfunc_begin26         ; >> Call Site 30 <<
	.uleb128 Ltmp1689-Ltmp1688              ;   Call between Ltmp1688 and Ltmp1689
	.uleb128 Ltmp1705-Lfunc_begin26         ;     jumps to Ltmp1705
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1690-Lfunc_begin26         ; >> Call Site 31 <<
	.uleb128 Ltmp1693-Ltmp1690              ;   Call between Ltmp1690 and Ltmp1693
	.uleb128 Ltmp1694-Lfunc_begin26         ;     jumps to Ltmp1694
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1695-Lfunc_begin26         ; >> Call Site 32 <<
	.uleb128 Ltmp1698-Ltmp1695              ;   Call between Ltmp1695 and Ltmp1698
	.uleb128 Ltmp1705-Lfunc_begin26         ;     jumps to Ltmp1705
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1698-Lfunc_begin26         ; >> Call Site 33 <<
	.uleb128 Lfunc_end26-Ltmp1698           ;   Call between Ltmp1698 and Lfunc_end26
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
Ltmp2673:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2673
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
Lloh1770:
	adrp	x0, _gLock@PAGE
Lloh1771:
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
Lloh1772:
	adrp	x0, _gLock@PAGE
Lloh1773:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	b	LBB38_7
LBB38_4:
Lloh1774:
	adrp	x8, _gState@PAGE
Lloh1775:
	add	x8, x8, _gState@PAGEOFF
	ldrb	w9, [x8]
	ldr	w8, [x8, #1576]
	cmp	w8, #0
	csel	w19, wzr, w9, le
LBB38_5:
	adrp	x8, _gState@PAGE+2376
	str	w19, [x8, _gState@PAGEOFF+2376]
Lloh1776:
	adrp	x0, _gLock@PAGE
Lloh1777:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Lloh1778:
	adrp	x8, _gSendEventActive@PAGE
Lloh1779:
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
Lloh1780:
	adrp	x8, _g_inj_sbpid@GOTPAGE
Lloh1781:
	ldr	x8, [x8, _g_inj_sbpid@GOTPAGEOFF]
Lloh1782:
	ldr	x8, [x8]
	adrp	x9, _gAppliedSBpid@PAGE
	str	x8, [x9, _gAppliedSBpid@PAGEOFF]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh1770, Lloh1771
	.loh AdrpAdd	Lloh1772, Lloh1773
	.loh AdrpAdd	Lloh1774, Lloh1775
	.loh AdrpAdd	Lloh1778, Lloh1779
	.loh AdrpAdd	Lloh1776, Lloh1777
	.loh AdrpLdrGotLdr	Lloh1780, Lloh1781, Lloh1782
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
Lloh1783:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1784:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1785:
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB39_3
; %bb.1:
Lloh1786:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1787:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1788:
	ldr	w8, [x8]
Lloh1789:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1790:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1791:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB39_6
; %bb.2:
Lloh1792:
	adrp	x20, l__unnamed_nsdictionary_.520@PAGE
Lloh1793:
	add	x20, x20, l__unnamed_nsdictionary_.520@PAGEOFF
	b	LBB39_4
LBB39_3:
Lloh1794:
	adrp	x20, l__unnamed_nsdictionary_.513@PAGE
Lloh1795:
	add	x20, x20, l__unnamed_nsdictionary_.513@PAGEOFF
LBB39_4:
	ldur	x8, [x29, #-72]
Lloh1796:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1797:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1798:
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
	tbz	x16, #62, Ltmp2674
	brk	#0xc471
Ltmp2674:
	b	_objc_autoreleaseReturnValue
LBB39_6:
Ltmp1706:
	mov.16b	v8, v0
	bl	_tg_check_failures
Ltmp1707:
; %bb.7:
Ltmp1708:
	bl	_tg_drop_stale_window_if_needed
Ltmp1709:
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
Lloh1799:
	adrp	x9, lCPI39_0@PAGE
Lloh1800:
	ldr	d1, [x9, lCPI39_0@PAGEOFF]
	fcmp	d0, d1
	fcsel	d1, d1, d0, gt
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x8, x9
	fmov	d2, #5.00000000
	fccmp	d0, d2, #8, le
	fcsel	d8, d2, d1, mi
Ltmp1711:
Lloh1801:
	adrp	x0, _gLock@PAGE
Lloh1802:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1712:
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
Lloh1803:
	adrp	x8, _gPointCount@PAGE
	str	wzr, [x8, _gPointCount@PAGEOFF]
Lloh1804:
	adrp	x8, _gState@PAGE+2380
Lloh1805:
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
Ltmp1713:
	bl	_CACurrentMediaTime
Ltmp1714:
; %bb.12:
Lloh1806:
	adrp	x8, _gState@PAGE+2376
Lloh1807:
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
Ltmp1715:
Lloh1808:
	adrp	x0, _gLock@PAGE
Lloh1809:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1716:
; %bb.14:
	ldr	x8, [x19, _gPoints@PAGEOFF]
	cbz	x8, LBB39_30
; %bb.15:
	tbz	w20, #0, LBB39_31
; %bb.16:
Ltmp1723:
	bl	_tg_window_ensure
Ltmp1724:
; %bb.17:
	tbz	w0, #0, LBB39_34
; %bb.18:
Ltmp1733:
	mov	w0, #1                          ; =0x1
	bl	_tg_window_show
Ltmp1734:
; %bb.19:
Ltmp1735:
	bl	_tg_start_timer
Ltmp1736:
; %bb.20:
Ltmp1737:
	bl	_tg_schedule_rings
Ltmp1738:
; %bb.21:
Ltmp1739:
	mov	w0, #1                          ; =0x1
	bl	_tg_send_event_set_active
Ltmp1740:
; %bb.22:
	adrp	x22, _gScriptOwner@PAGE
	ldr	x8, [x22, _gScriptOwner@PAGEOFF]
Lloh1810:
	adrp	x23, l__unnamed_cfstring_.463@PAGE
Lloh1811:
	add	x23, x23, l__unnamed_cfstring_.463@PAGEOFF
	cmp	x8, #0
	csel	x8, x23, x8, eq
	adrp	x9, _gWindowShown@PAGE
	ldrb	w9, [x9, _gWindowShown@PAGEOFF]
Lloh1812:
	adrp	x10, _gBounds@PAGE+16
Lloh1813:
	add	x10, x10, _gBounds@PAGEOFF+16
	ldp	d0, d1, [x10]
	adrp	x10, _gSendEventInstalled@PAGE
	ldrb	w10, [x10, _gSendEventInstalled@PAGEOFF]
Lloh1814:
	adrp	x11, _gSendEventActive@PAGE
Lloh1815:
	add	x11, x11, _gSendEventActive@PAGEOFF
	ldar	w11, [x11]
	cmp	w11, #0
	cset	w11, ne
Ltmp1741:
	stp	d0, d1, [sp, #24]
	stp	x8, x9, [sp, #8]
	str	d8, [sp]
Lloh1816:
	adrp	x0, l__unnamed_cfstring_.530@PAGE
Lloh1817:
	add	x0, x0, l__unnamed_cfstring_.530@PAGEOFF
	stp	x10, x11, [sp, #40]
	bl	_rl_log
Ltmp1742:
; %bb.23:
Lloh1818:
	adrp	x8, lCPI39_1@PAGE
Lloh1819:
	ldr	d0, [x8, lCPI39_1@PAGEOFF]
	fmul	d0, d8, d0
	fcvtzs	x1, d0
	mov	x0, #0                          ; =0x0
	bl	_dispatch_time
	mov	x20, x0
Ltmp1743:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1744:
; %bb.24:
	mov	x19, x0
	add	x8, sp, #56
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #56]
Lloh1820:
	adrp	x9, lCPI39_2@PAGE
Lloh1821:
	ldr	d0, [x9, lCPI39_2@PAGEOFF]
	str	d0, [sp, #64]
	add	x8, x8, #16
Lloh1822:
	adrp	x9, "___block_descriptor_44_e5_v8?0l"@PAGE
Lloh1823:
	add	x9, x9, "___block_descriptor_44_e5_v8?0l"@PAGEOFF
	adrp	x16, ___touchguard_primitive_start_recording_block_invoke@PAGE
	add	x16, x16, ___touchguard_primitive_start_recording_block_invoke@PAGEOFF
	pacia	x16, x8
	stp	x16, x9, [sp, #72]
	str	w21, [sp, #96]
	str	d8, [sp, #88]
Ltmp1745:
	add	x0, sp, #56
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1746:
; %bb.25:
	mov	x21, x0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	bl	_dispatch_after
Ltmp1747:
	mov	x0, x21
	bl	_objc_release
Ltmp1748:
; %bb.26:
Ltmp1749:
	mov	x0, x19
	bl	_objc_release
Ltmp1750:
; %bb.27:
Lloh1824:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh1825:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
Lloh1826:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh1827:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
	str	x9, [sp, #160]
Lloh1828:
	adrp	x9, l__unnamed_cfstring_.539@PAGE
Lloh1829:
	add	x9, x9, l__unnamed_cfstring_.539@PAGEOFF
	stp	x8, x9, [sp, #136]
Lloh1830:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh1831:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1832:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.254@PAGE
Lloh1833:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.254@PAGEOFF]
Ltmp1751:
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1752:
; %bb.28:
	mov	x19, x0
Lloh1834:
	adrp	x8, l__unnamed_cfstring_.542@PAGE
Lloh1835:
	add	x8, x8, l__unnamed_cfstring_.542@PAGEOFF
	str	x8, [sp, #152]
	ldr	x8, [x22, _gScriptOwner@PAGEOFF]
	cmp	x8, #0
	csel	x8, x23, x8, eq
	stp	x0, x8, [sp, #168]
Lloh1836:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1837:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh1838:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh1839:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp1753:
	add	x2, sp, #160
	add	x3, sp, #136
	mov	w4, #3                          ; =0x3
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1754:
; %bb.29:
Ltmp1775:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
Ltmp1776:
	b	LBB39_4
LBB39_30:
Lloh1840:
	adrp	x20, l__unnamed_nsdictionary_.524@PAGE
Lloh1841:
	add	x20, x20, l__unnamed_nsdictionary_.524@PAGEOFF
	b	LBB39_4
LBB39_31:
Ltmp1717:
Lloh1842:
	adrp	x0, _gLock@PAGE
Lloh1843:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1718:
; %bb.32:
Lloh1844:
	adrp	x8, _gState@PAGE+2376
Lloh1845:
	add	x8, x8, _gState@PAGEOFF+2376
	strb	wzr, [x8, #4]
	ldr	w9, [x8, #8]
	add	w9, w9, #1
	str	w9, [x8, #8]
	str	wzr, [x8]
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Ltmp1719:
Lloh1846:
	adrp	x0, _gLock@PAGE
Lloh1847:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1720:
; %bb.33:
Lloh1848:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh1849:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
Lloh1850:
	adrp	x9, l__unnamed_cfstring_.71@PAGE
Lloh1851:
	add	x9, x9, l__unnamed_cfstring_.71@PAGEOFF
	stp	x8, x9, [x29, #-104]
Lloh1852:
	adrp	x8, _gLastError@PAGE
Lloh1853:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh1854:
	adrp	x9, l__unnamed_cfstring_.527@PAGE
Lloh1855:
	add	x9, x9, l__unnamed_cfstring_.527@PAGEOFF
	cmp	x8, #0
	csel	x8, x9, x8, eq
Lloh1856:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1857:
	ldr	x9, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
	stp	x9, x8, [x29, #-88]
Lloh1858:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1859:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh1860:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh1861:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp1721:
	sub	x2, x29, #88
	sub	x3, x29, #104
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1722:
	b	LBB39_38
LBB39_34:
Ltmp1725:
Lloh1862:
	adrp	x0, _gLock@PAGE
Lloh1863:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1726:
; %bb.35:
Lloh1864:
	adrp	x8, _gState@PAGE+2376
Lloh1865:
	add	x8, x8, _gState@PAGEOFF+2376
	strb	wzr, [x8, #4]
	ldr	w9, [x8, #8]
	add	w9, w9, #1
	str	w9, [x8, #8]
	str	wzr, [x8]
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Ltmp1727:
Lloh1866:
	adrp	x0, _gLock@PAGE
Lloh1867:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1728:
; %bb.36:
	adrp	x19, _gLastError@PAGE
	ldr	x8, [x19, _gLastError@PAGEOFF]
Lloh1868:
	adrp	x9, l__unnamed_cfstring_.37@PAGE
Lloh1869:
	add	x9, x9, l__unnamed_cfstring_.37@PAGEOFF
	cmp	x8, #0
	csel	x0, x9, x8, eq
Ltmp1729:
	bl	_tg_enter_failsafe
Ltmp1730:
; %bb.37:
Lloh1870:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh1871:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
Lloh1872:
	adrp	x9, l__unnamed_cfstring_.71@PAGE
Lloh1873:
	add	x9, x9, l__unnamed_cfstring_.71@PAGEOFF
	stp	x8, x9, [x29, #-136]
	ldr	x8, [x19, _gLastError@PAGEOFF]
Lloh1874:
	adrp	x9, l__unnamed_cfstring_.40@PAGE
Lloh1875:
	add	x9, x9, l__unnamed_cfstring_.40@PAGEOFF
	cmp	x8, #0
	csel	x8, x9, x8, eq
Lloh1876:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1877:
	ldr	x9, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
	stp	x9, x8, [x29, #-120]
Lloh1878:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1879:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh1880:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh1881:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp1731:
	sub	x2, x29, #120
	sub	x3, x29, #136
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1732:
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
Ltmp1710:
	mov	x19, x0
	cbnz	w1, LBB39_43
	b	LBB39_56
LBB39_42:
Ltmp1755:
	mov	x19, x0
LBB39_43:
	cmp	w1, #1
	b.ne	LBB39_56
; %bb.44:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Ltmp1756:
Lloh1882:
	adrp	x0, _gLock@PAGE
Lloh1883:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1757:
; %bb.45:
Lloh1884:
	adrp	x8, _gState@PAGE+2376
Lloh1885:
	add	x8, x8, _gState@PAGEOFF+2376
	strb	wzr, [x8, #4]
	str	wzr, [x8]
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Ltmp1758:
Lloh1886:
	adrp	x0, _gLock@PAGE
Lloh1887:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1759:
; %bb.46:
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1888:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh1889:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp1760:
	str	x19, [sp]
Lloh1890:
	adrp	x2, l__unnamed_cfstring_.545@PAGE
Lloh1891:
	add	x2, x2, l__unnamed_cfstring_.545@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1761:
; %bb.47:
Ltmp1762:
	mov	x21, x0
	bl	_tg_enter_failsafe
Ltmp1763:
; %bb.48:
Ltmp1764:
	mov	x0, x21
	bl	_objc_release
Ltmp1765:
; %bb.49:
Lloh1892:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh1893:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
Lloh1894:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1895:
	ldr	x10, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1896:
	adrp	x9, l__unnamed_cfstring_.71@PAGE
Lloh1897:
	add	x9, x9, l__unnamed_cfstring_.71@PAGEOFF
	str	x8, [sp, #104]
	stp	x9, x10, [sp, #112]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp1766:
	str	x19, [sp]
Lloh1898:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh1899:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1767:
; %bb.50:
	mov	x21, x0
	str	x0, [sp, #128]
Lloh1900:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1901:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh1902:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh1903:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp1768:
	add	x2, sp, #120
	add	x3, sp, #104
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1769:
; %bb.51:
Ltmp1771:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1772:
; %bb.52:
Ltmp1773:
	mov	x0, x19
	bl	_objc_release
Ltmp1774:
; %bb.53:
	bl	_objc_end_catch
	b	LBB39_4
LBB39_54:
Ltmp1770:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB39_56
LBB39_55:
Ltmp1777:
	mov	x19, x0
LBB39_56:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1783, Lloh1784, Lloh1785
	.loh AdrpLdrGotLdr	Lloh1789, Lloh1790, Lloh1791
	.loh AdrpLdrGotLdr	Lloh1786, Lloh1787, Lloh1788
	.loh AdrpAdd	Lloh1792, Lloh1793
	.loh AdrpAdd	Lloh1794, Lloh1795
	.loh AdrpLdrGotLdr	Lloh1796, Lloh1797, Lloh1798
	.loh AdrpAdd	Lloh1801, Lloh1802
	.loh AdrpLdr	Lloh1799, Lloh1800
	.loh AdrpAdd	Lloh1804, Lloh1805
	.loh AdrpAdrp	Lloh1803, Lloh1804
	.loh AdrpAdd	Lloh1806, Lloh1807
	.loh AdrpAdd	Lloh1808, Lloh1809
	.loh AdrpAdd	Lloh1816, Lloh1817
	.loh AdrpAdd	Lloh1814, Lloh1815
	.loh AdrpAdd	Lloh1812, Lloh1813
	.loh AdrpAdd	Lloh1810, Lloh1811
	.loh AdrpLdr	Lloh1818, Lloh1819
	.loh AdrpAdd	Lloh1822, Lloh1823
	.loh AdrpAdrp	Lloh1820, Lloh1822
	.loh AdrpLdr	Lloh1820, Lloh1821
	.loh AdrpLdr	Lloh1832, Lloh1833
	.loh AdrpAdrp	Lloh1830, Lloh1832
	.loh AdrpLdr	Lloh1830, Lloh1831
	.loh AdrpAdd	Lloh1828, Lloh1829
	.loh AdrpLdrGot	Lloh1826, Lloh1827
	.loh AdrpAdd	Lloh1824, Lloh1825
	.loh AdrpLdr	Lloh1838, Lloh1839
	.loh AdrpAdrp	Lloh1836, Lloh1838
	.loh AdrpLdr	Lloh1836, Lloh1837
	.loh AdrpAdd	Lloh1834, Lloh1835
	.loh AdrpAdd	Lloh1840, Lloh1841
	.loh AdrpAdd	Lloh1842, Lloh1843
	.loh AdrpAdd	Lloh1846, Lloh1847
	.loh AdrpAdd	Lloh1844, Lloh1845
	.loh AdrpLdr	Lloh1860, Lloh1861
	.loh AdrpAdrp	Lloh1858, Lloh1860
	.loh AdrpLdr	Lloh1858, Lloh1859
	.loh AdrpLdrGot	Lloh1856, Lloh1857
	.loh AdrpAdd	Lloh1854, Lloh1855
	.loh AdrpLdr	Lloh1852, Lloh1853
	.loh AdrpAdd	Lloh1850, Lloh1851
	.loh AdrpAdd	Lloh1848, Lloh1849
	.loh AdrpAdd	Lloh1862, Lloh1863
	.loh AdrpAdd	Lloh1866, Lloh1867
	.loh AdrpAdd	Lloh1864, Lloh1865
	.loh AdrpAdd	Lloh1868, Lloh1869
	.loh AdrpLdr	Lloh1880, Lloh1881
	.loh AdrpAdrp	Lloh1878, Lloh1880
	.loh AdrpLdr	Lloh1878, Lloh1879
	.loh AdrpLdrGot	Lloh1876, Lloh1877
	.loh AdrpAdd	Lloh1874, Lloh1875
	.loh AdrpAdd	Lloh1872, Lloh1873
	.loh AdrpAdd	Lloh1870, Lloh1871
	.loh AdrpAdd	Lloh1882, Lloh1883
	.loh AdrpAdd	Lloh1886, Lloh1887
	.loh AdrpAdd	Lloh1884, Lloh1885
	.loh AdrpAdd	Lloh1890, Lloh1891
	.loh AdrpLdr	Lloh1888, Lloh1889
	.loh AdrpAdd	Lloh1898, Lloh1899
	.loh AdrpAdd	Lloh1896, Lloh1897
	.loh AdrpAdrp	Lloh1894, Lloh1896
	.loh AdrpLdrGot	Lloh1894, Lloh1895
	.loh AdrpAdd	Lloh1892, Lloh1893
	.loh AdrpLdr	Lloh1902, Lloh1903
	.loh AdrpAdrp	Lloh1900, Lloh1902
	.loh AdrpLdr	Lloh1900, Lloh1901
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
	.uleb128 Ltmp1706-Lfunc_begin27         ;   Call between Lfunc_begin27 and Ltmp1706
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1706-Lfunc_begin27         ; >> Call Site 2 <<
	.uleb128 Ltmp1709-Ltmp1706              ;   Call between Ltmp1706 and Ltmp1709
	.uleb128 Ltmp1710-Lfunc_begin27         ;     jumps to Ltmp1710
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1711-Lfunc_begin27         ; >> Call Site 3 <<
	.uleb128 Ltmp1746-Ltmp1711              ;   Call between Ltmp1711 and Ltmp1746
	.uleb128 Ltmp1755-Lfunc_begin27         ;     jumps to Ltmp1755
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1747-Lfunc_begin27         ; >> Call Site 4 <<
	.uleb128 Ltmp1750-Ltmp1747              ;   Call between Ltmp1747 and Ltmp1750
	.uleb128 Ltmp1777-Lfunc_begin27         ;     jumps to Ltmp1777
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1751-Lfunc_begin27         ; >> Call Site 5 <<
	.uleb128 Ltmp1754-Ltmp1751              ;   Call between Ltmp1751 and Ltmp1754
	.uleb128 Ltmp1755-Lfunc_begin27         ;     jumps to Ltmp1755
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1775-Lfunc_begin27         ; >> Call Site 6 <<
	.uleb128 Ltmp1776-Ltmp1775              ;   Call between Ltmp1775 and Ltmp1776
	.uleb128 Ltmp1777-Lfunc_begin27         ;     jumps to Ltmp1777
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1717-Lfunc_begin27         ; >> Call Site 7 <<
	.uleb128 Ltmp1732-Ltmp1717              ;   Call between Ltmp1717 and Ltmp1732
	.uleb128 Ltmp1755-Lfunc_begin27         ;     jumps to Ltmp1755
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1732-Lfunc_begin27         ; >> Call Site 8 <<
	.uleb128 Ltmp1756-Ltmp1732              ;   Call between Ltmp1732 and Ltmp1756
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1756-Lfunc_begin27         ; >> Call Site 9 <<
	.uleb128 Ltmp1763-Ltmp1756              ;   Call between Ltmp1756 and Ltmp1763
	.uleb128 Ltmp1770-Lfunc_begin27         ;     jumps to Ltmp1770
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1764-Lfunc_begin27         ; >> Call Site 10 <<
	.uleb128 Ltmp1765-Ltmp1764              ;   Call between Ltmp1764 and Ltmp1765
	.uleb128 Ltmp1777-Lfunc_begin27         ;     jumps to Ltmp1777
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1766-Lfunc_begin27         ; >> Call Site 11 <<
	.uleb128 Ltmp1769-Ltmp1766              ;   Call between Ltmp1766 and Ltmp1769
	.uleb128 Ltmp1770-Lfunc_begin27         ;     jumps to Ltmp1770
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1771-Lfunc_begin27         ; >> Call Site 12 <<
	.uleb128 Ltmp1774-Ltmp1771              ;   Call between Ltmp1771 and Ltmp1774
	.uleb128 Ltmp1777-Lfunc_begin27         ;     jumps to Ltmp1777
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1774-Lfunc_begin27         ; >> Call Site 13 <<
	.uleb128 Lfunc_end27-Ltmp1774           ;   Call between Ltmp1774 and Lfunc_end27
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
Ltmp2675:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2675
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
Ltmp1778:
Lloh1904:
	adrp	x0, _gLock@PAGE
Lloh1905:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1779:
; %bb.1:
	adrp	x8, _gState@PAGE+2380
	ldrb	w8, [x8, _gState@PAGEOFF+2380]
	cmp	w8, #1
	b.ne	LBB40_4
; %bb.2:
Lloh1906:
	adrp	x8, _gState@PAGE+2384
Lloh1907:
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
Ltmp1780:
Lloh1908:
	adrp	x0, _gLock@PAGE
Lloh1909:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1781:
; %bb.6:
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	and	w8, w20, w8
	tbz	w8, #0, LBB40_9
; %bb.7:
	ldr	d0, [x19, #32]
Ltmp1782:
	str	d0, [sp]
Lloh1910:
	adrp	x0, l__unnamed_cfstring_.533@PAGE
Lloh1911:
	add	x0, x0, l__unnamed_cfstring_.533@PAGEOFF
	bl	_rl_log
Ltmp1783:
; %bb.8:
Ltmp1784:
	bl	_touchguard_primitive_stop_recording
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp1785:
LBB40_9:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB40_10:
Ltmp1786:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB40_15
; %bb.11:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1912:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1913:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1914:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh1915:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp1787:
	str	x19, [sp]
Lloh1916:
	adrp	x2, l__unnamed_cfstring_.536@PAGE
Lloh1917:
	add	x2, x2, l__unnamed_cfstring_.536@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1788:
; %bb.12:
Ltmp1789:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp1790:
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
	tbz	x16, #62, Ltmp2676
	brk	#0xc471
Ltmp2676:
	b	_objc_end_catch
LBB40_14:
Ltmp1791:
	mov	x19, x0
	bl	_objc_end_catch
LBB40_15:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1904, Lloh1905
	.loh AdrpLdr	Lloh1906, Lloh1907
	.loh AdrpAdd	Lloh1908, Lloh1909
	.loh AdrpAdd	Lloh1910, Lloh1911
	.loh AdrpAdd	Lloh1916, Lloh1917
	.loh AdrpLdr	Lloh1914, Lloh1915
	.loh AdrpAdrp	Lloh1912, Lloh1914
	.loh AdrpLdr	Lloh1912, Lloh1913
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
	.uleb128 Ltmp1778-Lfunc_begin28         ; >> Call Site 1 <<
	.uleb128 Ltmp1785-Ltmp1778              ;   Call between Ltmp1778 and Ltmp1785
	.uleb128 Ltmp1786-Lfunc_begin28         ;     jumps to Ltmp1786
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1785-Lfunc_begin28         ; >> Call Site 2 <<
	.uleb128 Ltmp1787-Ltmp1785              ;   Call between Ltmp1785 and Ltmp1787
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1787-Lfunc_begin28         ; >> Call Site 3 <<
	.uleb128 Ltmp1790-Ltmp1787              ;   Call between Ltmp1787 and Ltmp1790
	.uleb128 Ltmp1791-Lfunc_begin28         ;     jumps to Ltmp1791
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1790-Lfunc_begin28         ; >> Call Site 4 <<
	.uleb128 Lfunc_end28-Ltmp1790           ;   Call between Ltmp1790 and Lfunc_end28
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
Ltmp2677:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2677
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
Lloh1918:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1919:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1920:
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB41_35
; %bb.1:
Ltmp1792:
	bl	_tg_check_failures
Ltmp1793:
; %bb.2:
Ltmp1794:
	bl	_tg_drop_stale_window_if_needed
Ltmp1795:
; %bb.3:
Ltmp1796:
	mov	w0, #0                          ; =0x0
	bl	_tg_send_event_set_active
Ltmp1797:
; %bb.4:
Ltmp1799:
Lloh1921:
	adrp	x0, _gLock@PAGE
Lloh1922:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1800:
; %bb.5:
Lloh1923:
	adrp	x8, _gState@PAGE+2380
Lloh1924:
	add	x8, x8, _gState@PAGEOFF+2380
	ldrb	w20, [x8]
	strb	wzr, [x8]
	ldr	w9, [x8, #4]
	add	w9, w9, #1
	str	w9, [x8, #4]
Lloh1925:
	adrp	x9, _gPrimitiveRecording@PAGE
	strb	wzr, [x9, _gPrimitiveRecording@PAGEOFF]
Lloh1926:
	adrp	x9, _gPointCount@PAGE
Lloh1927:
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
Ltmp1801:
Lloh1928:
	adrp	x0, _gLock@PAGE
Lloh1929:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1802:
; %bb.6:
	fcvtzs	w21, d10
	fcvtzs	w8, d8
Ltmp1803:
	ldp	d1, d0, [sp, #120]              ; 16-byte Folded Reload
	stp	d0, d1, [sp, #72]
	ldr	d0, [sp, #136]                  ; 8-byte Folded Reload
	stp	d11, d0, [sp, #56]
	stp	d13, d12, [sp, #40]
	stp	d15, d14, [sp, #24]
	stp	x21, x8, [sp, #8]
Lloh1930:
	adrp	x0, l__unnamed_cfstring_.552@PAGE
Lloh1931:
	add	x0, x0, l__unnamed_cfstring_.552@PAGEOFF
	str	x19, [sp]
	bl	_rl_log
Ltmp1804:
; %bb.7:
Ltmp1805:
	bl	_tg_apply_effective_state
Ltmp1806:
; %bb.8:
Lloh1932:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh1933:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
Lloh1934:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh1935:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
	str	x9, [sp, #288]
Lloh1936:
	adrp	x9, l__unnamed_cfstring_.100@PAGE
Lloh1937:
	add	x9, x9, l__unnamed_cfstring_.100@PAGEOFF
	stp	x8, x9, [sp, #176]
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1938:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh1939:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
Ltmp1807:
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]                  ; 8-byte Folded Spill
Ltmp1808:
; %bb.9:
	ldr	x8, [sp, #112]                  ; 8-byte Folded Reload
	str	x8, [sp, #296]
Lloh1940:
	adrp	x8, l__unnamed_cfstring_.106@PAGE
Lloh1941:
	add	x8, x8, l__unnamed_cfstring_.106@PAGEOFF
	str	x8, [sp, #192]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh1942:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh1943:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
Ltmp1809:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
Ltmp1810:
; %bb.10:
	ldr	x8, [sp, #104]                  ; 8-byte Folded Reload
	str	x8, [sp, #304]
Lloh1944:
	adrp	x8, l__unnamed_cfstring_.111@PAGE
Lloh1945:
	add	x8, x8, l__unnamed_cfstring_.111@PAGEOFF
	str	x8, [sp, #200]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1811:
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]                   ; 8-byte Folded Spill
Ltmp1812:
; %bb.11:
	ldr	x8, [sp, #96]                   ; 8-byte Folded Reload
	str	x8, [sp, #312]
Lloh1946:
	adrp	x8, l__unnamed_cfstring_.555@PAGE
Lloh1947:
	add	x8, x8, l__unnamed_cfstring_.555@PAGEOFF
	str	x8, [sp, #208]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	fcvtzs	x2, d9
Lloh1948:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.125@PAGE
Lloh1949:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.125@PAGEOFF]
Ltmp1813:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
Ltmp1814:
; %bb.12:
	ldr	x8, [sp, #88]                   ; 8-byte Folded Reload
	str	x8, [sp, #320]
Lloh1950:
	adrp	x8, l__unnamed_cfstring_.558@PAGE
Lloh1951:
	add	x8, x8, l__unnamed_cfstring_.558@PAGEOFF
	str	x8, [sp, #216]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	fcvtzs	x2, d8
Ltmp1815:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1816:
; %bb.13:
	mov	x23, x0
	str	x0, [sp, #328]
Lloh1952:
	adrp	x8, l__unnamed_cfstring_.281@PAGE
Lloh1953:
	add	x8, x8, l__unnamed_cfstring_.281@PAGEOFF
	str	x8, [sp, #224]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	fcvtzs	x2, d15
Ltmp1817:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1818:
; %bb.14:
	mov	x24, x0
	str	x0, [sp, #336]
Lloh1954:
	adrp	x8, l__unnamed_cfstring_.284@PAGE
Lloh1955:
	add	x8, x8, l__unnamed_cfstring_.284@PAGEOFF
	str	x8, [sp, #232]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	fcvtzs	x2, d14
Ltmp1819:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1820:
; %bb.15:
	mov	x25, x0
	str	x0, [sp, #344]
Lloh1956:
	adrp	x8, l__unnamed_cfstring_.561@PAGE
Lloh1957:
	add	x8, x8, l__unnamed_cfstring_.561@PAGEOFF
	str	x8, [sp, #240]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	fcvtzs	x2, d13
Ltmp1821:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1822:
; %bb.16:
	mov	x27, x0
	str	x0, [sp, #352]
Lloh1958:
	adrp	x8, l__unnamed_cfstring_.430@PAGE
Lloh1959:
	add	x8, x8, l__unnamed_cfstring_.430@PAGEOFF
	str	x8, [sp, #248]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	fcvtzs	x2, d12
Ltmp1823:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1824:
; %bb.17:
	mov	x28, x0
	str	x0, [sp, #360]
Lloh1960:
	adrp	x8, l__unnamed_cfstring_.433@PAGE
Lloh1961:
	add	x8, x8, l__unnamed_cfstring_.433@PAGEOFF
	str	x8, [sp, #256]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	fcvtzs	x2, d11
Ltmp1825:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1826:
; %bb.18:
	mov	x19, x0
	str	x0, [sp, #368]
Lloh1962:
	adrp	x8, l__unnamed_cfstring_.436@PAGE
Lloh1963:
	add	x8, x8, l__unnamed_cfstring_.436@PAGEOFF
	str	x8, [sp, #264]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #136]                  ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1827:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1828:
; %bb.19:
	mov	x20, x0
	str	x0, [sp, #376]
Lloh1964:
	adrp	x8, l__unnamed_cfstring_.439@PAGE
Lloh1965:
	add	x8, x8, l__unnamed_cfstring_.439@PAGEOFF
	str	x8, [sp, #272]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #128]                  ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1829:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1830:
; %bb.20:
	mov	x21, x0
	str	x0, [sp, #384]
Lloh1966:
	adrp	x8, l__unnamed_cfstring_.442@PAGE
Lloh1967:
	add	x8, x8, l__unnamed_cfstring_.442@PAGEOFF
	str	x8, [sp, #280]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [sp, #120]                  ; 8-byte Folded Reload
	fcvtzs	x2, d0
Ltmp1831:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1832:
; %bb.21:
	mov	x22, x0
	str	x0, [sp, #392]
Lloh1968:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1969:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh1970:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh1971:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp1833:
	add	x2, sp, #288
	add	x3, sp, #176
	mov	w4, #14                         ; =0xe
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1834:
; %bb.22:
Ltmp1851:
	mov	x26, x0
	mov	x0, x22
	bl	_objc_release
Ltmp1852:
; %bb.23:
Ltmp1853:
	mov	x0, x21
	bl	_objc_release
Ltmp1854:
; %bb.24:
Ltmp1855:
	mov	x0, x20
	bl	_objc_release
Ltmp1856:
; %bb.25:
Ltmp1857:
	mov	x0, x19
	bl	_objc_release
Ltmp1858:
; %bb.26:
Ltmp1859:
	mov	x0, x28
	bl	_objc_release
Ltmp1860:
; %bb.27:
Ltmp1861:
	mov	x0, x27
	bl	_objc_release
Ltmp1862:
; %bb.28:
Ltmp1863:
	mov	x0, x25
	bl	_objc_release
Ltmp1864:
; %bb.29:
Ltmp1865:
	mov	x0, x24
	bl	_objc_release
Ltmp1866:
; %bb.30:
Ltmp1867:
	mov	x0, x23
	bl	_objc_release
Ltmp1868:
; %bb.31:
Ltmp1869:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1870:
; %bb.32:
Ltmp1871:
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1872:
; %bb.33:
Ltmp1873:
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1874:
; %bb.34:
Ltmp1875:
	ldr	x0, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1876:
	b	LBB41_36
LBB41_35:
Lloh1972:
	adrp	x26, l__unnamed_nsdictionary_.549@PAGE
Lloh1973:
	add	x26, x26, l__unnamed_nsdictionary_.549@PAGEOFF
LBB41_36:
	ldur	x8, [x29, #-160]
Lloh1974:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1975:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1976:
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
	tbz	x16, #62, Ltmp2678
	brk	#0xc471
Ltmp2678:
	b	_objc_autoreleaseReturnValue
LBB41_38:
	bl	___stack_chk_fail
LBB41_39:
Ltmp1798:
	mov	x19, x0
	cbnz	w1, LBB41_41
	b	LBB41_52
LBB41_40:
Ltmp1835:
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
Lloh1977:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh1978:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp1836:
	str	x19, [sp]
Lloh1979:
	adrp	x2, l__unnamed_cfstring_.564@PAGE
Lloh1980:
	add	x2, x2, l__unnamed_cfstring_.564@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1837:
; %bb.43:
Ltmp1838:
	mov	x21, x0
	bl	_tg_enter_failsafe
Ltmp1839:
; %bb.44:
Ltmp1840:
	mov	x0, x21
	bl	_objc_release
Ltmp1841:
; %bb.45:
Lloh1981:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh1982:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
Lloh1983:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1984:
	ldr	x10, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1985:
	adrp	x9, l__unnamed_cfstring_.71@PAGE
Lloh1986:
	add	x9, x9, l__unnamed_cfstring_.71@PAGEOFF
	str	x8, [sp, #144]
	stp	x9, x10, [sp, #152]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp1842:
	str	x19, [sp]
Lloh1987:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh1988:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1843:
; %bb.46:
	mov	x20, x0
	str	x0, [sp, #168]
Lloh1989:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh1990:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh1991:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh1992:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp1844:
	add	x2, sp, #160
	add	x3, sp, #144
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1845:
; %bb.47:
Ltmp1847:
	mov	x26, x0
	mov	x0, x20
	bl	_objc_release
Ltmp1848:
; %bb.48:
Ltmp1849:
	mov	x0, x19
	bl	_objc_release
Ltmp1850:
; %bb.49:
	bl	_objc_end_catch
	b	LBB41_36
LBB41_50:
Ltmp1846:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB41_52
LBB41_51:
Ltmp1877:
	mov	x19, x0
LBB41_52:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1918, Lloh1919, Lloh1920
	.loh AdrpAdd	Lloh1921, Lloh1922
	.loh AdrpAdd	Lloh1928, Lloh1929
	.loh AdrpLdr	Lloh1926, Lloh1927
	.loh AdrpAdrp	Lloh1925, Lloh1926
	.loh AdrpAdd	Lloh1923, Lloh1924
	.loh AdrpAdd	Lloh1930, Lloh1931
	.loh AdrpLdr	Lloh1938, Lloh1939
	.loh AdrpAdd	Lloh1936, Lloh1937
	.loh AdrpLdrGot	Lloh1934, Lloh1935
	.loh AdrpAdd	Lloh1932, Lloh1933
	.loh AdrpLdr	Lloh1942, Lloh1943
	.loh AdrpAdd	Lloh1940, Lloh1941
	.loh AdrpAdd	Lloh1944, Lloh1945
	.loh AdrpLdr	Lloh1948, Lloh1949
	.loh AdrpAdd	Lloh1946, Lloh1947
	.loh AdrpAdd	Lloh1950, Lloh1951
	.loh AdrpAdd	Lloh1952, Lloh1953
	.loh AdrpAdd	Lloh1954, Lloh1955
	.loh AdrpAdd	Lloh1956, Lloh1957
	.loh AdrpAdd	Lloh1958, Lloh1959
	.loh AdrpAdd	Lloh1960, Lloh1961
	.loh AdrpAdd	Lloh1962, Lloh1963
	.loh AdrpAdd	Lloh1964, Lloh1965
	.loh AdrpAdd	Lloh1966, Lloh1967
	.loh AdrpLdr	Lloh1970, Lloh1971
	.loh AdrpAdrp	Lloh1968, Lloh1970
	.loh AdrpLdr	Lloh1968, Lloh1969
	.loh AdrpAdd	Lloh1972, Lloh1973
	.loh AdrpLdrGotLdr	Lloh1974, Lloh1975, Lloh1976
	.loh AdrpAdd	Lloh1979, Lloh1980
	.loh AdrpLdr	Lloh1977, Lloh1978
	.loh AdrpAdd	Lloh1987, Lloh1988
	.loh AdrpAdd	Lloh1985, Lloh1986
	.loh AdrpAdrp	Lloh1983, Lloh1985
	.loh AdrpLdrGot	Lloh1983, Lloh1984
	.loh AdrpAdd	Lloh1981, Lloh1982
	.loh AdrpLdr	Lloh1991, Lloh1992
	.loh AdrpAdrp	Lloh1989, Lloh1991
	.loh AdrpLdr	Lloh1989, Lloh1990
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
	.uleb128 Ltmp1792-Lfunc_begin29         ; >> Call Site 1 <<
	.uleb128 Ltmp1797-Ltmp1792              ;   Call between Ltmp1792 and Ltmp1797
	.uleb128 Ltmp1798-Lfunc_begin29         ;     jumps to Ltmp1798
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1799-Lfunc_begin29         ; >> Call Site 2 <<
	.uleb128 Ltmp1834-Ltmp1799              ;   Call between Ltmp1799 and Ltmp1834
	.uleb128 Ltmp1835-Lfunc_begin29         ;     jumps to Ltmp1835
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1851-Lfunc_begin29         ; >> Call Site 3 <<
	.uleb128 Ltmp1876-Ltmp1851              ;   Call between Ltmp1851 and Ltmp1876
	.uleb128 Ltmp1877-Lfunc_begin29         ;     jumps to Ltmp1877
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1876-Lfunc_begin29         ; >> Call Site 4 <<
	.uleb128 Ltmp1836-Ltmp1876              ;   Call between Ltmp1876 and Ltmp1836
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1836-Lfunc_begin29         ; >> Call Site 5 <<
	.uleb128 Ltmp1839-Ltmp1836              ;   Call between Ltmp1836 and Ltmp1839
	.uleb128 Ltmp1846-Lfunc_begin29         ;     jumps to Ltmp1846
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1840-Lfunc_begin29         ; >> Call Site 6 <<
	.uleb128 Ltmp1841-Ltmp1840              ;   Call between Ltmp1840 and Ltmp1841
	.uleb128 Ltmp1877-Lfunc_begin29         ;     jumps to Ltmp1877
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1842-Lfunc_begin29         ; >> Call Site 7 <<
	.uleb128 Ltmp1845-Ltmp1842              ;   Call between Ltmp1842 and Ltmp1845
	.uleb128 Ltmp1846-Lfunc_begin29         ;     jumps to Ltmp1846
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1847-Lfunc_begin29         ; >> Call Site 8 <<
	.uleb128 Ltmp1850-Ltmp1847              ;   Call between Ltmp1847 and Ltmp1850
	.uleb128 Ltmp1877-Lfunc_begin29         ;     jumps to Ltmp1877
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1850-Lfunc_begin29         ; >> Call Site 9 <<
	.uleb128 Lfunc_end29-Ltmp1850           ;   Call between Ltmp1850 and Lfunc_end29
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
Ltmp2679:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2679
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
Lloh1993:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1994:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1995:
	ldr	x8, [x8]
	stur	x8, [x29, #-104]
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB42_4
; %bb.1:
Ltmp1878:
Lloh1996:
	adrp	x0, _gLock@PAGE
Lloh1997:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1879:
; %bb.2:
	adrp	x23, _gPointCount@PAGE
	ldr	w20, [x23, _gPointCount@PAGEOFF]
Lloh1998:
	adrp	x8, _gState@PAGE+2408
Lloh1999:
	add	x8, x8, _gState@PAGEOFF+2408
	ldp	d8, d9, [x8]
Lloh2000:
	adrp	x8, _gPoints@PAGE
Lloh2001:
	ldr	x19, [x8, _gPoints@PAGEOFF]
	cmp	w20, #1
	ccmp	x19, #0, #4, ge
	b.ne	LBB42_5
; %bb.3:
	mov	w20, #0                         ; =0x0
	mov	x21, #0                         ; =0x0
	b	LBB42_8
LBB42_4:
Lloh2002:
	adrp	x21, l__unnamed_nsdictionary_.568@PAGE
Lloh2003:
	add	x21, x21, l__unnamed_nsdictionary_.568@PAGEOFF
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
Ltmp1880:
Lloh2004:
	adrp	x0, _gLock@PAGE
Lloh2005:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1881:
; %bb.9:
Lloh2006:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh2007:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
	lsl	w2, w20, #1
Lloh2008:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.570@PAGE
Lloh2009:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.570@PAGEOFF]
Ltmp1883:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1884:
; %bb.10:
	mov	x19, x0
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
	cbz	w20, LBB42_17
; %bb.11:
Lloh2010:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.254@PAGE
Lloh2011:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.254@PAGEOFF]
Lloh2012:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.351@PAGE
Lloh2013:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	mov	w26, w20
	add	x27, x21, #8
LBB42_12:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldur	d0, [x27, #-8]
Ltmp1885:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1886:
; %bb.13:                               ;   in Loop: Header=BB42_12 Depth=1
Ltmp1887:
	mov	x24, x0
	mov	x0, x19
	mov	x1, x23
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1888:
; %bb.14:                               ;   in Loop: Header=BB42_12 Depth=1
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	ldr	d0, [x27], #16
Ltmp1889:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1890:
; %bb.15:                               ;   in Loop: Header=BB42_12 Depth=1
Ltmp1891:
	mov	x24, x0
	mov	x0, x19
	mov	x1, x23
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1892:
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
Lloh2014:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh2015:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
Lloh2016:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh2017:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh2018:
	adrp	x10, l__unnamed_cfstring_.357@PAGE
Lloh2019:
	add	x10, x10, l__unnamed_cfstring_.357@PAGEOFF
	str	x9, [sp, #80]
	stp	x8, x10, [sp, #40]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh2020:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh2021:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
Ltmp1894:
	mov	x1, x21
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1895:
; %bb.20:
	mov	x20, x0
	fcvtzs	w2, d9
	str	x0, [sp, #88]
Lloh2022:
	adrp	x8, l__unnamed_cfstring_.111@PAGE
Lloh2023:
	add	x8, x8, l__unnamed_cfstring_.111@PAGEOFF
	str	x8, [sp, #56]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp1896:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1897:
; %bb.21:
	mov	x22, x0
	str	x0, [sp, #96]
Lloh2024:
	adrp	x8, l__unnamed_cfstring_.555@PAGE
Lloh2025:
	add	x8, x8, l__unnamed_cfstring_.555@PAGEOFF
	str	x8, [sp, #64]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
	fcvtzs	x2, d8
Lloh2026:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.125@PAGE
Lloh2027:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.125@PAGEOFF]
Ltmp1898:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1899:
; %bb.22:
	mov	x23, x0
Lloh2028:
	adrp	x8, l__unnamed_cfstring_.106@PAGE
Lloh2029:
	add	x8, x8, l__unnamed_cfstring_.106@PAGEOFF
	str	x8, [sp, #72]
	stp	x0, x19, [sp, #104]
Lloh2030:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh2031:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh2032:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh2033:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp1900:
	add	x2, sp, #80
	add	x3, sp, #40
	mov	w4, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1901:
; %bb.23:
Ltmp1912:
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
Ltmp1913:
; %bb.24:
Ltmp1914:
	mov	x0, x22
	bl	_objc_release
Ltmp1915:
; %bb.25:
Ltmp1916:
	mov	x0, x20
	bl	_objc_release
Ltmp1917:
; %bb.26:
Ltmp1918:
	mov	x0, x19
	bl	_objc_release
Ltmp1919:
LBB42_27:
	ldur	x8, [x29, #-104]
Lloh2034:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2035:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2036:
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
	tbz	x16, #62, Ltmp2680
	brk	#0xc471
Ltmp2680:
	b	_objc_autoreleaseReturnValue
LBB42_29:
	bl	___stack_chk_fail
LBB42_30:
Ltmp1882:
	b	LBB42_33
LBB42_31:
Ltmp1902:
	b	LBB42_33
LBB42_32:
Ltmp1893:
LBB42_33:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB42_41
; %bb.34:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2037:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh2038:
	add	x11, x8, l__unnamed_cfstring_.68@PAGEOFF
Lloh2039:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh2040:
	ldr	x10, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh2041:
	adrp	x9, l__unnamed_cfstring_.71@PAGE
Lloh2042:
	add	x9, x9, l__unnamed_cfstring_.71@PAGEOFF
	stp	x9, x10, [sp, #16]
Lloh2043:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2044:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2045:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh2046:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp1903:
	stp	x19, x11, [sp]
Lloh2047:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh2048:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1904:
; %bb.35:
	mov	x20, x0
	str	x0, [sp, #32]
Lloh2049:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh2050:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh2051:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh2052:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Ltmp1905:
	add	x2, sp, #24
	add	x3, sp, #8
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1906:
; %bb.36:
Ltmp1908:
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
Ltmp1909:
; %bb.37:
Ltmp1910:
	mov	x0, x19
	bl	_objc_release
Ltmp1911:
; %bb.38:
	bl	_objc_end_catch
	b	LBB42_27
LBB42_39:
Ltmp1907:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB42_41
LBB42_40:
Ltmp1920:
	mov	x19, x0
LBB42_41:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1993, Lloh1994, Lloh1995
	.loh AdrpAdd	Lloh1996, Lloh1997
	.loh AdrpLdr	Lloh2000, Lloh2001
	.loh AdrpAdd	Lloh1998, Lloh1999
	.loh AdrpAdd	Lloh2002, Lloh2003
	.loh AdrpAdd	Lloh2004, Lloh2005
	.loh AdrpLdr	Lloh2008, Lloh2009
	.loh AdrpAdrp	Lloh2006, Lloh2008
	.loh AdrpLdr	Lloh2006, Lloh2007
	.loh AdrpLdr	Lloh2012, Lloh2013
	.loh AdrpAdrp	Lloh2010, Lloh2012
	.loh AdrpLdr	Lloh2010, Lloh2011
	.loh AdrpLdr	Lloh2020, Lloh2021
	.loh AdrpAdd	Lloh2018, Lloh2019
	.loh AdrpLdrGot	Lloh2016, Lloh2017
	.loh AdrpAdd	Lloh2014, Lloh2015
	.loh AdrpAdd	Lloh2022, Lloh2023
	.loh AdrpLdr	Lloh2026, Lloh2027
	.loh AdrpAdd	Lloh2024, Lloh2025
	.loh AdrpLdr	Lloh2032, Lloh2033
	.loh AdrpAdrp	Lloh2030, Lloh2032
	.loh AdrpLdr	Lloh2030, Lloh2031
	.loh AdrpAdd	Lloh2028, Lloh2029
	.loh AdrpLdrGotLdr	Lloh2034, Lloh2035, Lloh2036
	.loh AdrpAdd	Lloh2047, Lloh2048
	.loh AdrpLdr	Lloh2045, Lloh2046
	.loh AdrpAdrp	Lloh2043, Lloh2045
	.loh AdrpLdr	Lloh2043, Lloh2044
	.loh AdrpAdd	Lloh2041, Lloh2042
	.loh AdrpAdrp	Lloh2039, Lloh2041
	.loh AdrpLdrGot	Lloh2039, Lloh2040
	.loh AdrpAdrp	Lloh2037, Lloh2043
	.loh AdrpAdd	Lloh2037, Lloh2038
	.loh AdrpLdr	Lloh2051, Lloh2052
	.loh AdrpAdrp	Lloh2049, Lloh2051
	.loh AdrpLdr	Lloh2049, Lloh2050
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
	.uleb128 Ltmp1878-Lfunc_begin30         ; >> Call Site 1 <<
	.uleb128 Ltmp1879-Ltmp1878              ;   Call between Ltmp1878 and Ltmp1879
	.uleb128 Ltmp1882-Lfunc_begin30         ;     jumps to Ltmp1882
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1879-Lfunc_begin30         ; >> Call Site 2 <<
	.uleb128 Ltmp1880-Ltmp1879              ;   Call between Ltmp1879 and Ltmp1880
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1880-Lfunc_begin30         ; >> Call Site 3 <<
	.uleb128 Ltmp1881-Ltmp1880              ;   Call between Ltmp1880 and Ltmp1881
	.uleb128 Ltmp1882-Lfunc_begin30         ;     jumps to Ltmp1882
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1883-Lfunc_begin30         ; >> Call Site 4 <<
	.uleb128 Ltmp1884-Ltmp1883              ;   Call between Ltmp1883 and Ltmp1884
	.uleb128 Ltmp1902-Lfunc_begin30         ;     jumps to Ltmp1902
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1885-Lfunc_begin30         ; >> Call Site 5 <<
	.uleb128 Ltmp1888-Ltmp1885              ;   Call between Ltmp1885 and Ltmp1888
	.uleb128 Ltmp1893-Lfunc_begin30         ;     jumps to Ltmp1893
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1888-Lfunc_begin30         ; >> Call Site 6 <<
	.uleb128 Ltmp1889-Ltmp1888              ;   Call between Ltmp1888 and Ltmp1889
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1889-Lfunc_begin30         ; >> Call Site 7 <<
	.uleb128 Ltmp1892-Ltmp1889              ;   Call between Ltmp1889 and Ltmp1892
	.uleb128 Ltmp1893-Lfunc_begin30         ;     jumps to Ltmp1893
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1892-Lfunc_begin30         ; >> Call Site 8 <<
	.uleb128 Ltmp1894-Ltmp1892              ;   Call between Ltmp1892 and Ltmp1894
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1894-Lfunc_begin30         ; >> Call Site 9 <<
	.uleb128 Ltmp1901-Ltmp1894              ;   Call between Ltmp1894 and Ltmp1901
	.uleb128 Ltmp1902-Lfunc_begin30         ;     jumps to Ltmp1902
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1912-Lfunc_begin30         ; >> Call Site 10 <<
	.uleb128 Ltmp1919-Ltmp1912              ;   Call between Ltmp1912 and Ltmp1919
	.uleb128 Ltmp1920-Lfunc_begin30         ;     jumps to Ltmp1920
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1919-Lfunc_begin30         ; >> Call Site 11 <<
	.uleb128 Ltmp1903-Ltmp1919              ;   Call between Ltmp1919 and Ltmp1903
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1903-Lfunc_begin30         ; >> Call Site 12 <<
	.uleb128 Ltmp1906-Ltmp1903              ;   Call between Ltmp1903 and Ltmp1906
	.uleb128 Ltmp1907-Lfunc_begin30         ;     jumps to Ltmp1907
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1908-Lfunc_begin30         ; >> Call Site 13 <<
	.uleb128 Ltmp1911-Ltmp1908              ;   Call between Ltmp1908 and Ltmp1911
	.uleb128 Ltmp1920-Lfunc_begin30         ;     jumps to Ltmp1920
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1911-Lfunc_begin30         ; >> Call Site 14 <<
	.uleb128 Lfunc_end30-Ltmp1911           ;   Call between Ltmp1911 and Lfunc_end30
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
Ltmp2681:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2681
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
Ltmp1921:
Lloh2053:
	adrp	x0, _gLock@PAGE
Lloh2054:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1922:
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
Lloh2055:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.572@PAGE
Lloh2056:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.572@PAGEOFF]
Ltmp1923:
	bl	_objc_msgSend
Ltmp1924:
; %bb.5:
	cbz	x0, LBB43_9
; %bb.6:
	ldr	x0, [x20, _gScriptOwner@PAGEOFF]
Lloh2057:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.574@PAGE
Lloh2058:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.574@PAGEOFF]
Ltmp1925:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1926:
; %bb.7:
	mov	x20, x0
	b	LBB43_10
LBB43_8:
	mov	w20, #0                         ; =0x0
	b	LBB43_10
LBB43_9:
	mov	w20, #1                         ; =0x1
LBB43_10:
Ltmp1927:
Lloh2059:
	adrp	x0, _gLock@PAGE
Lloh2060:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1928:
; %bb.11:
	tbz	w20, #0, LBB43_18
; %bb.12:
Ltmp1929:
Lloh2061:
	adrp	x0, _gLock@PAGE
Lloh2062:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1930:
; %bb.13:
	strb	wzr, [x21, _gScriptOwned@PAGEOFF]
	adrp	x8, _gScriptOwner@PAGE
	ldr	x0, [x8, _gScriptOwner@PAGEOFF]
	str	xzr, [x8, _gScriptOwner@PAGEOFF]
	bl	_objc_release
Lloh2063:
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Lloh2064:
	adrp	x8, _gState@PAGE+2380
Lloh2065:
	add	x8, x8, _gState@PAGEOFF+2380
	strb	wzr, [x8]
	ldr	w9, [x8, #4]
	add	w9, w9, #1
	str	w9, [x8, #4]
Ltmp1931:
Lloh2066:
	adrp	x0, _gLock@PAGE
Lloh2067:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1932:
; %bb.14:
Lloh2068:
	adrp	x8, _gSendEventActive@PAGE
Lloh2069:
	add	x8, x8, _gSendEventActive@PAGEOFF
	ldar	w8, [x8]
	cbz	w8, LBB43_16
; %bb.15:
Ltmp1933:
	mov	w0, #0                          ; =0x0
	bl	_tg_send_event_set_active
Ltmp1934:
LBB43_16:
Lloh2070:
	adrp	x8, l__unnamed_cfstring_.580@PAGE
Lloh2071:
	add	x8, x8, l__unnamed_cfstring_.580@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
Ltmp1935:
	str	x8, [sp]
Lloh2072:
	adrp	x0, l__unnamed_cfstring_.577@PAGE
Lloh2073:
	add	x0, x0, l__unnamed_cfstring_.577@PAGEOFF
	bl	_rl_log
Ltmp1936:
; %bb.17:
Ltmp1937:
	mov	w0, #1                          ; =0x1
	bl	_tg_apply_state
Ltmp1938:
LBB43_18:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2682
	brk	#0xc471
Ltmp2682:
	b	_objc_release
LBB43_19:
Ltmp1939:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB43_24
; %bb.20:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh2074:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2075:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2076:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh2077:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp1940:
	str	x20, [sp]
Lloh2078:
	adrp	x2, l__unnamed_cfstring_.583@PAGE
Lloh2079:
	add	x2, x2, l__unnamed_cfstring_.583@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1941:
; %bb.21:
Ltmp1942:
	mov	x21, x0
	bl	_tg_enter_failsafe
Ltmp1943:
; %bb.22:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB43_18
LBB43_23:
Ltmp1944:
	mov	x20, x0
	bl	_objc_end_catch
LBB43_24:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2053, Lloh2054
	.loh AdrpLdr	Lloh2055, Lloh2056
	.loh AdrpLdr	Lloh2057, Lloh2058
	.loh AdrpAdd	Lloh2059, Lloh2060
	.loh AdrpAdd	Lloh2061, Lloh2062
	.loh AdrpAdd	Lloh2066, Lloh2067
	.loh AdrpAdd	Lloh2064, Lloh2065
	.loh AdrpAdrp	Lloh2063, Lloh2064
	.loh AdrpAdd	Lloh2068, Lloh2069
	.loh AdrpAdd	Lloh2072, Lloh2073
	.loh AdrpAdd	Lloh2070, Lloh2071
	.loh AdrpAdd	Lloh2078, Lloh2079
	.loh AdrpLdr	Lloh2076, Lloh2077
	.loh AdrpAdrp	Lloh2074, Lloh2076
	.loh AdrpLdr	Lloh2074, Lloh2075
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
	.uleb128 Ltmp1921-Lfunc_begin31         ;   Call between Lfunc_begin31 and Ltmp1921
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1921-Lfunc_begin31         ; >> Call Site 2 <<
	.uleb128 Ltmp1930-Ltmp1921              ;   Call between Ltmp1921 and Ltmp1930
	.uleb128 Ltmp1939-Lfunc_begin31         ;     jumps to Ltmp1939
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1930-Lfunc_begin31         ; >> Call Site 3 <<
	.uleb128 Ltmp1931-Ltmp1930              ;   Call between Ltmp1930 and Ltmp1931
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1931-Lfunc_begin31         ; >> Call Site 4 <<
	.uleb128 Ltmp1938-Ltmp1931              ;   Call between Ltmp1931 and Ltmp1938
	.uleb128 Ltmp1939-Lfunc_begin31         ;     jumps to Ltmp1939
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1938-Lfunc_begin31         ; >> Call Site 5 <<
	.uleb128 Ltmp1940-Ltmp1938              ;   Call between Ltmp1938 and Ltmp1940
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1940-Lfunc_begin31         ; >> Call Site 6 <<
	.uleb128 Ltmp1943-Ltmp1940              ;   Call between Ltmp1940 and Ltmp1943
	.uleb128 Ltmp1944-Lfunc_begin31         ;     jumps to Ltmp1944
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1943-Lfunc_begin31         ; >> Call Site 7 <<
	.uleb128 Lfunc_end31-Ltmp1943           ;   Call between Ltmp1943 and Lfunc_end31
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
Ltmp2683:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2683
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
Lloh2080:
	adrp	x8, _gInstalled@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gInstalled@PAGEOFF]
Lloh2081:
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
Lloh2082:
	adrp	x8, _gSendEventActive@PAGE
Lloh2083:
	add	x8, x8, _gSendEventActive@PAGEOFF
	stlr	wzr, [x8]
Lloh2084:
	adrp	x8, _gSendEventInstalled@PAGE
	strb	wzr, [x8, _gSendEventInstalled@PAGEOFF]
Lloh2085:
	adrp	x8, _gSendEventConfirmed@PAGE
	strb	wzr, [x8, _gSendEventConfirmed@PAGEOFF]
Lloh2086:
	adrp	x8, _gSendEventAppClass@PAGE
	str	xzr, [x8, _gSendEventAppClass@PAGEOFF]
Lloh2087:
	adrp	x8, _gSendEventSelRemote@PAGE
	str	xzr, [x8, _gSendEventSelRemote@PAGEOFF]
Lloh2088:
	adrp	x8, _gSendEventOrigIMP@PAGE
	str	xzr, [x8, _gSendEventOrigIMP@PAGEOFF]
Lloh2089:
	adrp	x8, _gSendEventHookIMP@PAGE
	str	xzr, [x8, _gSendEventHookIMP@PAGEOFF]
Lloh2090:
	adrp	x8, _gSendEventOrigFn@PAGE
	str	xzr, [x8, _gSendEventOrigFn@PAGEOFF]
Lloh2091:
	adrp	x8, _gWin@PAGE
	ldr	x0, [x8, _gWin@PAGEOFF]
	str	xzr, [x8, _gWin@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gRoot@PAGE
	ldr	x0, [x8, _gRoot@PAGEOFF]
	str	xzr, [x8, _gRoot@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gRecordBadge@PAGE
	ldr	x0, [x8, _gRecordBadge@PAGEOFF]
	str	xzr, [x8, _gRecordBadge@PAGEOFF]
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
Lloh2092:
	adrp	x8, _gBlockerShownCount@PAGE
	str	wzr, [x8, _gBlockerShownCount@PAGEOFF]
Lloh2093:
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
Lloh2094:
	adrp	x8, _gRingBroken@PAGE
	strb	wzr, [x8, _gRingBroken@PAGEOFF]
Lloh2095:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh2096:
	adrp	x8, _gWindowShown@PAGE
Lloh2097:
	adrp	x9, _CGRectZero@GOTPAGE
Lloh2098:
	ldr	x9, [x9, _CGRectZero@GOTPAGEOFF]
Lloh2099:
	adrp	x10, _gBounds@PAGE
Lloh2100:
	add	x10, x10, _gBounds@PAGEOFF
	strb	wzr, [x8, _gWindowShown@PAGEOFF]
	ldp	q0, q1, [x9]
	stp	q0, q1, [x10]
Lloh2101:
	adrp	x8, _gOrientNotifStarted@PAGE
	strb	wzr, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh2102:
	adrp	x8, _gHaveRotation@PAGE
	strb	wzr, [x8, _gHaveRotation@PAGEOFF]
Lloh2103:
	adrp	x8, _gLastOrientPoll@PAGE
	str	xzr, [x8, _gLastOrientPoll@PAGEOFF]
Lloh2104:
	adrp	x8, _gDetectedRotation@PAGE
	str	wzr, [x8, _gDetectedRotation@PAGEOFF]
Lloh2105:
	adrp	x8, _gRotationSource@PAGE
	ldr	x0, [x8, _gRotationSource@PAGEOFF]
Lloh2106:
	adrp	x9, l__unnamed_cfstring_.19@PAGE
Lloh2107:
	add	x9, x9, l__unnamed_cfstring_.19@PAGEOFF
	str	x9, [x8, _gRotationSource@PAGEOFF]
	bl	_objc_release
Lloh2108:
	adrp	x8, _gLastLandscapeRotation@PAGE
	mov	w9, #90                         ; =0x5a
	str	w9, [x8, _gLastLandscapeRotation@PAGEOFF]
Lloh2109:
	adrp	x8, _gDetectRawFBS@PAGE
	str	wzr, [x8, _gDetectRawFBS@PAGEOFF]
Lloh2110:
	adrp	x8, _gDetectRawActive@PAGE
	str	wzr, [x8, _gDetectRawActive@PAGEOFF]
Lloh2111:
	adrp	x8, _gDetectRawScene@PAGE
	str	wzr, [x8, _gDetectRawScene@PAGEOFF]
Lloh2112:
	adrp	x8, _gDetectRawUI@PAGE
	str	wzr, [x8, _gDetectRawUI@PAGEOFF]
Lloh2113:
	adrp	x8, _gDetectRawDevice@PAGE
	str	wzr, [x8, _gDetectRawDevice@PAGEOFF]
Lloh2114:
	adrp	x8, _gGeomStampValid@PAGE
	strb	wzr, [x8, _gGeomStampValid@PAGEOFF]
Lloh2115:
	adrp	x8, _gGeomStampMode@PAGE
	mov	w9, #-1                         ; =0xffffffff
	str	w9, [x8, _gGeomStampMode@PAGEOFF]
Lloh2116:
	adrp	x8, _gGeomStampRot@PAGE
	str	w9, [x8, _gGeomStampRot@PAGEOFF]
Lloh2117:
	adrp	x8, _gWindowSBpid@PAGE
	str	xzr, [x8, _gWindowSBpid@PAGEOFF]
Lloh2118:
	adrp	x8, _gAppliedSBpid@PAGE
	str	xzr, [x8, _gAppliedSBpid@PAGEOFF]
Lloh2119:
	adrp	x8, _gPrefEnabledValid@PAGE
	strb	wzr, [x8, _gPrefEnabledValid@PAGEOFF]
Lloh2120:
	adrp	x8, _gLastPrefEnabled@PAGE
	strb	wzr, [x8, _gLastPrefEnabled@PAGEOFF]
Lloh2121:
	adrp	x8, _gScriptOwned@PAGE
	strb	wzr, [x8, _gScriptOwned@PAGEOFF]
Lloh2122:
	adrp	x8, _gScriptOwner@PAGE
	ldr	x0, [x8, _gScriptOwner@PAGEOFF]
	str	xzr, [x8, _gScriptOwner@PAGEOFF]
	bl	_objc_release
Lloh2123:
	adrp	x8, _gPrimitiveRecording@PAGE
	strb	wzr, [x8, _gPrimitiveRecording@PAGEOFF]
Lloh2124:
	adrp	x8, __MergedGlobals@PAGE
Lloh2125:
	add	x8, x8, __MergedGlobals@PAGEOFF
	add	x9, x8, #4
	stlr	wzr, [x9]
	stlr	wzr, [x8]
Ltmp1945:
Lloh2126:
	adrp	x0, _gLock@PAGE
Lloh2127:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1946:
; %bb.3:
Lloh2128:
	adrp	x8, _gState@PAGE+2376
Lloh2129:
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
Ltmp1947:
Lloh2130:
	adrp	x0, _gLock@PAGE
Lloh2131:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1948:
; %bb.4:
Lloh2132:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh2133:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh2134:
	ldr	d0, [x8]
	fmov	d1, #12.00000000
	fadd	d0, d0, d1
Lloh2135:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh2136:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh2137:
	ldr	w8, [x8]
Ltmp1949:
	str	x8, [sp, #8]
	str	d0, [sp]
Lloh2138:
	adrp	x0, l__unnamed_cfstring_.586@PAGE
Lloh2139:
	add	x0, x0, l__unnamed_cfstring_.586@PAGEOFF
	bl	_rl_log
Ltmp1950:
; %bb.5:
Ltmp1951:
Lloh2140:
	adrp	x0, l_.str.587@PAGE
Lloh2141:
	add	x0, x0, l_.str.587@PAGEOFF
Lloh2142:
	adrp	x1, ___block_literal_global@PAGE
Lloh2143:
	add	x1, x1, ___block_literal_global@PAGEOFF
	bl	_rl_pref_changed
Ltmp1952:
; %bb.6:
Ltmp1953:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1954:
; %bb.7:
Ltmp1955:
	mov	x19, x0
Lloh2144:
	adrp	x0, ___block_literal_global.589@PAGE
Lloh2145:
	add	x0, x0, ___block_literal_global.589@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1956:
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
	tbz	x16, #62, Ltmp2684
	brk	#0xc471
Ltmp2684:
	b	_objc_release
LBB44_9:
Ltmp1957:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB44_14
; %bb.10:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2146:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2147:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2148:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh2149:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp1958:
	str	x19, [sp]
Lloh2150:
	adrp	x2, l__unnamed_cfstring_.601@PAGE
Lloh2151:
	add	x2, x2, l__unnamed_cfstring_.601@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1959:
; %bb.11:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp1960:
	str	x19, [sp]
Lloh2152:
	adrp	x0, l__unnamed_cfstring_.604@PAGE
Lloh2153:
	add	x0, x0, l__unnamed_cfstring_.604@PAGEOFF
	bl	_rl_log
Ltmp1961:
; %bb.12:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2685
	brk	#0xc471
Ltmp2685:
	b	_objc_end_catch
LBB44_13:
Ltmp1962:
	mov	x19, x0
	bl	_objc_end_catch
LBB44_14:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdrp	Lloh2080, Lloh2081
	.loh AdrpAdd	Lloh2126, Lloh2127
	.loh AdrpAdd	Lloh2124, Lloh2125
	.loh AdrpAdrp	Lloh2123, Lloh2124
	.loh AdrpAdrp	Lloh2121, Lloh2122
	.loh AdrpAdrp	Lloh2120, Lloh2121
	.loh AdrpAdrp	Lloh2119, Lloh2120
	.loh AdrpAdrp	Lloh2118, Lloh2119
	.loh AdrpAdrp	Lloh2117, Lloh2118
	.loh AdrpAdrp	Lloh2116, Lloh2117
	.loh AdrpAdrp	Lloh2115, Lloh2116
	.loh AdrpAdrp	Lloh2114, Lloh2115
	.loh AdrpAdrp	Lloh2113, Lloh2114
	.loh AdrpAdrp	Lloh2112, Lloh2113
	.loh AdrpAdrp	Lloh2111, Lloh2112
	.loh AdrpAdrp	Lloh2110, Lloh2111
	.loh AdrpAdrp	Lloh2109, Lloh2110
	.loh AdrpAdrp	Lloh2108, Lloh2109
	.loh AdrpAdd	Lloh2106, Lloh2107
	.loh AdrpAdrp	Lloh2104, Lloh2105
	.loh AdrpAdrp	Lloh2103, Lloh2104
	.loh AdrpAdrp	Lloh2102, Lloh2103
	.loh AdrpAdrp	Lloh2101, Lloh2102
	.loh AdrpAdd	Lloh2099, Lloh2100
	.loh AdrpLdrGot	Lloh2097, Lloh2098
	.loh AdrpAdrp	Lloh2096, Lloh2101
	.loh AdrpAdrp	Lloh2095, Lloh2096
	.loh AdrpAdrp	Lloh2094, Lloh2095
	.loh AdrpAdrp	Lloh2092, Lloh2093
	.loh AdrpAdrp	Lloh2090, Lloh2091
	.loh AdrpAdrp	Lloh2089, Lloh2090
	.loh AdrpAdrp	Lloh2088, Lloh2089
	.loh AdrpAdrp	Lloh2087, Lloh2088
	.loh AdrpAdrp	Lloh2086, Lloh2087
	.loh AdrpAdrp	Lloh2085, Lloh2086
	.loh AdrpAdrp	Lloh2084, Lloh2085
	.loh AdrpAdd	Lloh2082, Lloh2083
	.loh AdrpAdd	Lloh2130, Lloh2131
	.loh AdrpAdd	Lloh2128, Lloh2129
	.loh AdrpAdd	Lloh2138, Lloh2139
	.loh AdrpLdrGotLdr	Lloh2135, Lloh2136, Lloh2137
	.loh AdrpLdrGotLdr	Lloh2132, Lloh2133, Lloh2134
	.loh AdrpAdd	Lloh2142, Lloh2143
	.loh AdrpAdd	Lloh2140, Lloh2141
	.loh AdrpAdd	Lloh2144, Lloh2145
	.loh AdrpAdd	Lloh2150, Lloh2151
	.loh AdrpLdr	Lloh2148, Lloh2149
	.loh AdrpAdrp	Lloh2146, Lloh2148
	.loh AdrpLdr	Lloh2146, Lloh2147
	.loh AdrpAdd	Lloh2152, Lloh2153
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
	.uleb128 Ltmp1945-Lfunc_begin32         ;   Call between Lfunc_begin32 and Ltmp1945
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1945-Lfunc_begin32         ; >> Call Site 2 <<
	.uleb128 Ltmp1956-Ltmp1945              ;   Call between Ltmp1945 and Ltmp1956
	.uleb128 Ltmp1957-Lfunc_begin32         ;     jumps to Ltmp1957
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1956-Lfunc_begin32         ; >> Call Site 3 <<
	.uleb128 Ltmp1958-Ltmp1956              ;   Call between Ltmp1956 and Ltmp1958
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1958-Lfunc_begin32         ; >> Call Site 4 <<
	.uleb128 Ltmp1959-Ltmp1958              ;   Call between Ltmp1958 and Ltmp1959
	.uleb128 Ltmp1962-Lfunc_begin32         ;     jumps to Ltmp1962
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1959-Lfunc_begin32         ; >> Call Site 5 <<
	.uleb128 Ltmp1960-Ltmp1959              ;   Call between Ltmp1959 and Ltmp1960
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1960-Lfunc_begin32         ; >> Call Site 6 <<
	.uleb128 Ltmp1961-Ltmp1960              ;   Call between Ltmp1960 and Ltmp1961
	.uleb128 Ltmp1962-Lfunc_begin32         ;     jumps to Ltmp1962
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1961-Lfunc_begin32         ; >> Call Site 7 <<
	.uleb128 Lfunc_end32-Ltmp1961           ;   Call between Ltmp1961 and Lfunc_end32
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end32:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2686:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2686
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
Ltmp1963:
Lloh2154:
	adrp	x0, l__unnamed_cfstring_.188@PAGE
Lloh2155:
	add	x0, x0, l__unnamed_cfstring_.188@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_tg_pref_bool
Ltmp1964:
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
Ltmp1966:
Lloh2156:
	adrp	x0, _gLock@PAGE
Lloh2157:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1967:
; %bb.3:
	adrp	x20, _gState@PAGE+2595
	ldrb	w22, [x20, _gState@PAGEOFF+2595]
Ltmp1968:
Lloh2158:
	adrp	x0, _gLock@PAGE
Lloh2159:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1969:
; %bb.4:
	cbz	w22, LBB45_9
; %bb.5:
	and	w8, w19, w21
	tbnz	w8, #0, LBB45_9
; %bb.6:
Lloh2160:
	adrp	x8, __MergedGlobals@PAGE
Lloh2161:
	add	x8, x8, __MergedGlobals@PAGEOFF
	add	x9, x8, #4
	stlr	wzr, [x9]
	stlr	wzr, [x8]
Ltmp1970:
Lloh2162:
	adrp	x0, _gLock@PAGE
Lloh2163:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1971:
; %bb.7:
	strb	wzr, [x20, _gState@PAGEOFF+2595]
Ltmp1972:
Lloh2164:
	adrp	x0, _gLock@PAGE
Lloh2165:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1973:
; %bb.8:
Ltmp1974:
Lloh2166:
	adrp	x0, l__unnamed_cfstring_.927@PAGE
Lloh2167:
	add	x0, x0, l__unnamed_cfstring_.927@PAGEOFF
	bl	_rl_log
Ltmp1975:
LBB45_9:
Ltmp1976:
	mov	w0, #1                          ; =0x1
	bl	_tg_apply_state
Ltmp1977:
LBB45_10:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
LBB45_11:
Ltmp1965:
	b	LBB45_13
LBB45_12:
Ltmp1978:
LBB45_13:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB45_18
; %bb.14:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2168:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2169:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2170:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh2171:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp1979:
	str	x19, [sp]
Lloh2172:
	adrp	x2, l__unnamed_cfstring_.930@PAGE
Lloh2173:
	add	x2, x2, l__unnamed_cfstring_.930@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1980:
; %bb.15:
Ltmp1981:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp1982:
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
	tbz	x16, #62, Ltmp2687
	brk	#0xc471
Ltmp2687:
	b	_objc_end_catch
LBB45_17:
Ltmp1983:
	mov	x19, x0
	bl	_objc_end_catch
LBB45_18:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2154, Lloh2155
	.loh AdrpAdd	Lloh2156, Lloh2157
	.loh AdrpAdd	Lloh2158, Lloh2159
	.loh AdrpAdd	Lloh2162, Lloh2163
	.loh AdrpAdd	Lloh2160, Lloh2161
	.loh AdrpAdd	Lloh2164, Lloh2165
	.loh AdrpAdd	Lloh2166, Lloh2167
	.loh AdrpAdd	Lloh2172, Lloh2173
	.loh AdrpLdr	Lloh2170, Lloh2171
	.loh AdrpAdrp	Lloh2168, Lloh2170
	.loh AdrpLdr	Lloh2168, Lloh2169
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
	.uleb128 Ltmp1963-Lfunc_begin33         ; >> Call Site 1 <<
	.uleb128 Ltmp1964-Ltmp1963              ;   Call between Ltmp1963 and Ltmp1964
	.uleb128 Ltmp1965-Lfunc_begin33         ;     jumps to Ltmp1965
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1966-Lfunc_begin33         ; >> Call Site 2 <<
	.uleb128 Ltmp1977-Ltmp1966              ;   Call between Ltmp1966 and Ltmp1977
	.uleb128 Ltmp1978-Lfunc_begin33         ;     jumps to Ltmp1978
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1977-Lfunc_begin33         ; >> Call Site 3 <<
	.uleb128 Ltmp1979-Ltmp1977              ;   Call between Ltmp1977 and Ltmp1979
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1979-Lfunc_begin33         ; >> Call Site 4 <<
	.uleb128 Ltmp1982-Ltmp1979              ;   Call between Ltmp1979 and Ltmp1982
	.uleb128 Ltmp1983-Lfunc_begin33         ;     jumps to Ltmp1983
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1982-Lfunc_begin33         ; >> Call Site 5 <<
	.uleb128 Lfunc_end33-Ltmp1982           ;   Call between Ltmp1982 and Lfunc_end33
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
Ltmp2688:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2688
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
Ltmp1984:
	bl	_tg_start_timer
Ltmp1985:
; %bb.2:
Ltmp1986:
	bl	_tg_drop_stale_window_if_needed
Ltmp1987:
; %bb.3:
Ltmp1988:
	mov	w0, #1                          ; =0x1
	bl	_tg_apply_state
Ltmp1989:
; %bb.4:
Ltmp1991:
Lloh2174:
	adrp	x0, _gLock@PAGE
Lloh2175:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1992:
; %bb.5:
Lloh2176:
	adrp	x8, _gState@PAGE
Lloh2177:
	add	x8, x8, _gState@PAGEOFF
	ldr	w19, [x8, #2376]
	ldr	w20, [x8, #1576]
	ldrb	w21, [x8]
	ldrb	w23, [x8, #2595]
	ldrb	w22, [x8, #2380]
Ltmp1993:
Lloh2178:
	adrp	x0, _gLock@PAGE
Lloh2179:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1994:
; %bb.6:
	adrp	x8, _gWindowShown@PAGE
	ldrb	w8, [x8, _gWindowShown@PAGEOFF]
Ltmp1995:
	stp	x23, x8, [sp, #32]
	stp	x21, x22, [sp, #16]
	stp	x19, x20, [sp]
Lloh2180:
	adrp	x0, l__unnamed_cfstring_.592@PAGE
Lloh2181:
	add	x0, x0, l__unnamed_cfstring_.592@PAGEOFF
	bl	_rl_log
Ltmp1996:
LBB46_7:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
LBB46_8:
Ltmp1997:
	b	LBB46_10
LBB46_9:
Ltmp1990:
LBB46_10:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB46_15
; %bb.11:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2182:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2183:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2184:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh2185:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp1998:
	str	x19, [sp]
Lloh2186:
	adrp	x2, l__unnamed_cfstring_.595@PAGE
Lloh2187:
	add	x2, x2, l__unnamed_cfstring_.595@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1999:
; %bb.12:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp2000:
	str	x19, [sp]
Lloh2188:
	adrp	x0, l__unnamed_cfstring_.598@PAGE
Lloh2189:
	add	x0, x0, l__unnamed_cfstring_.598@PAGEOFF
	bl	_rl_log
Ltmp2001:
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
	tbz	x16, #62, Ltmp2689
	brk	#0xc471
Ltmp2689:
	b	_objc_end_catch
LBB46_14:
Ltmp2002:
	mov	x19, x0
	bl	_objc_end_catch
LBB46_15:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2174, Lloh2175
	.loh AdrpAdd	Lloh2178, Lloh2179
	.loh AdrpAdd	Lloh2176, Lloh2177
	.loh AdrpAdd	Lloh2180, Lloh2181
	.loh AdrpAdd	Lloh2186, Lloh2187
	.loh AdrpLdr	Lloh2184, Lloh2185
	.loh AdrpAdrp	Lloh2182, Lloh2184
	.loh AdrpLdr	Lloh2182, Lloh2183
	.loh AdrpAdd	Lloh2188, Lloh2189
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
	.uleb128 Ltmp1984-Lfunc_begin34         ; >> Call Site 1 <<
	.uleb128 Ltmp1989-Ltmp1984              ;   Call between Ltmp1984 and Ltmp1989
	.uleb128 Ltmp1990-Lfunc_begin34         ;     jumps to Ltmp1990
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1991-Lfunc_begin34         ; >> Call Site 2 <<
	.uleb128 Ltmp1996-Ltmp1991              ;   Call between Ltmp1991 and Ltmp1996
	.uleb128 Ltmp1997-Lfunc_begin34         ;     jumps to Ltmp1997
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1996-Lfunc_begin34         ; >> Call Site 3 <<
	.uleb128 Ltmp1998-Ltmp1996              ;   Call between Ltmp1996 and Ltmp1998
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1998-Lfunc_begin34         ; >> Call Site 4 <<
	.uleb128 Ltmp1999-Ltmp1998              ;   Call between Ltmp1998 and Ltmp1999
	.uleb128 Ltmp2002-Lfunc_begin34         ;     jumps to Ltmp2002
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1999-Lfunc_begin34         ; >> Call Site 5 <<
	.uleb128 Ltmp2000-Ltmp1999              ;   Call between Ltmp1999 and Ltmp2000
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2000-Lfunc_begin34         ; >> Call Site 6 <<
	.uleb128 Ltmp2001-Ltmp2000              ;   Call between Ltmp2000 and Ltmp2001
	.uleb128 Ltmp2002-Lfunc_begin34         ;     jumps to Ltmp2002
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2001-Lfunc_begin34         ; >> Call Site 7 <<
	.uleb128 Lfunc_end34-Ltmp2001           ;   Call between Ltmp2001 and Lfunc_end34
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
Ltmp2690:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2690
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
Lloh2190:
	adrp	x8, _gState@PAGE+2376
Lloh2191:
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
Lloh2192:
	adrp	x8, _gState@PAGE+2428
Lloh2193:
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
Lloh2194:
	adrp	x8, _gState@PAGE+2424
Lloh2195:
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
Lloh2196:
	adrp	x8, _gState@PAGE+2568
Lloh2197:
	add	x8, x8, _gState@PAGEOFF+2568
	ldp	d0, d1, [x8]
	ldr	d2, [x8, #16]
	ldp	d5, d4, [sp]
Lloh2198:
	adrp	x8, lCPI47_0@PAGE
Lloh2199:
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
Lloh2200:
	adrp	x10, _gState@PAGE+2408
Lloh2201:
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
	.loh AdrpAdd	Lloh2190, Lloh2191
	.loh AdrpAdd	Lloh2192, Lloh2193
	.loh AdrpAdd	Lloh2194, Lloh2195
	.loh AdrpLdr	Lloh2198, Lloh2199
	.loh AdrpAdd	Lloh2196, Lloh2197
	.loh AdrpAdd	Lloh2200, Lloh2201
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
Lloh2202:
	adrp	x8, _CGPointZero@GOTPAGE
Lloh2203:
	ldr	x8, [x8, _CGPointZero@GOTPAGEOFF]
	ldp	d10, d11, [x8]
Lloh2204:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.613@PAGE
Lloh2205:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.613@PAGEOFF]
Ltmp2003:
	mov	x0, x19
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2004:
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
Ltmp2005:
	cmp	w1, #1
	b.ne	LBB48_11
; %bb.5:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov.16b	v8, v11
	mov.16b	v9, v10
LBB48_6:
Lloh2206:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.615@PAGE
Lloh2207:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.615@PAGEOFF]
Ltmp2006:
	mov	x0, x19
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2007:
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
Ltmp2008:
	cmp	w1, #1
	b.ne	LBB48_11
; %bb.10:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w8, #0                          ; =0x0
	b	LBB48_8
LBB48_11:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh2204, Lloh2205
	.loh AdrpLdrGot	Lloh2202, Lloh2203
	.loh AdrpLdr	Lloh2206, Lloh2207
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
	.uleb128 Ltmp2003-Lfunc_begin35         ;   Call between Lfunc_begin35 and Ltmp2003
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2003-Lfunc_begin35         ; >> Call Site 2 <<
	.uleb128 Ltmp2004-Ltmp2003              ;   Call between Ltmp2003 and Ltmp2004
	.uleb128 Ltmp2005-Lfunc_begin35         ;     jumps to Ltmp2005
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2004-Lfunc_begin35         ; >> Call Site 3 <<
	.uleb128 Ltmp2006-Ltmp2004              ;   Call between Ltmp2004 and Ltmp2006
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2006-Lfunc_begin35         ; >> Call Site 4 <<
	.uleb128 Ltmp2007-Ltmp2006              ;   Call between Ltmp2006 and Ltmp2007
	.uleb128 Ltmp2008-Lfunc_begin35         ;     jumps to Ltmp2008
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2007-Lfunc_begin35         ; >> Call Site 5 <<
	.uleb128 Lfunc_end35-Ltmp2007           ;   Call between Ltmp2007 and Lfunc_end35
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
Ltmp2691:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2691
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
Lloh2208:
	adrp	x0, _gLock@PAGE
Lloh2209:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_trylock
	cbnz	w0, LBB49_5
; %bb.1:
	adrp	x8, _gState@PAGE+2593
	ldrb	w21, [x8, _gState@PAGEOFF+2593]
Ltmp2009:
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov	x0, x19
	bl	_tg_record_locked
Ltmp2010:
; %bb.2:
	mov	x20, x0
Lloh2210:
	adrp	x8, _gState@PAGE+2568
Lloh2211:
	add	x8, x8, _gState@PAGEOFF+2568
	ldp	d10, d11, [x8]
Lloh2212:
	adrp	x0, _gLock@PAGE
Lloh2213:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	cmp	w20, #1
	b.ne	LBB49_5
; %bb.3:
	tbnz	w21, #0, LBB49_5
; %bb.4:
Lloh2214:
	adrp	x8, l_.str.620@PAGE
Lloh2215:
	add	x8, x8, l_.str.620@PAGEOFF
Lloh2216:
	adrp	x9, l_.str.621@PAGE
Lloh2217:
	add	x9, x9, l_.str.621@PAGEOFF
	cmp	w19, #3
	csel	x8, x9, x8, eq
	stp	d10, d11, [sp, #24]
	stp	d8, d9, [sp, #8]
	str	x8, [sp]
Lloh2218:
	adrp	x0, l__unnamed_cfstring_.618@PAGE
Lloh2219:
	add	x0, x0, l__unnamed_cfstring_.618@PAGEOFF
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
Ltmp2011:
	cmp	w1, #1
	b.ne	LBB49_8
; %bb.7:
                                        ; kill: def $w1 killed $w1 killed $x1
	bl	_tg_record_window_point.cold.1
	b	LBB49_5
LBB49_8:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2208, Lloh2209
	.loh AdrpAdd	Lloh2212, Lloh2213
	.loh AdrpAdd	Lloh2210, Lloh2211
	.loh AdrpAdd	Lloh2218, Lloh2219
	.loh AdrpAdd	Lloh2216, Lloh2217
	.loh AdrpAdd	Lloh2214, Lloh2215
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
	.uleb128 Ltmp2009-Lfunc_begin36         ;   Call between Lfunc_begin36 and Ltmp2009
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2009-Lfunc_begin36         ; >> Call Site 2 <<
	.uleb128 Ltmp2010-Ltmp2009              ;   Call between Ltmp2009 and Ltmp2010
	.uleb128 Ltmp2011-Lfunc_begin36         ;     jumps to Ltmp2011
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2010-Lfunc_begin36         ; >> Call Site 3 <<
	.uleb128 Lfunc_end36-Ltmp2010           ;   Call between Ltmp2010 and Lfunc_end36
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
Ltmp2692:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2692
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
Lloh2220:
	adrp	x8, _gSendEventActive@PAGE
Lloh2221:
	add	x8, x8, _gSendEventActive@PAGEOFF
	stlr	wzr, [x8]
Lloh2222:
	adrp	x8, _gSendEventInstalled@PAGE
	strb	wzr, [x8, _gSendEventInstalled@PAGEOFF]
Lloh2223:
	adrp	x8, _gSendEventConfirmed@PAGE
	strb	wzr, [x8, _gSendEventConfirmed@PAGEOFF]
Lloh2224:
	adrp	x8, _gSendEventAppClass@PAGE
	str	xzr, [x8, _gSendEventAppClass@PAGEOFF]
Lloh2225:
	adrp	x8, _gSendEventSelRemote@PAGE
	str	xzr, [x8, _gSendEventSelRemote@PAGEOFF]
Lloh2226:
	adrp	x8, _gSendEventOrigIMP@PAGE
	str	xzr, [x8, _gSendEventOrigIMP@PAGEOFF]
Lloh2227:
	adrp	x8, _gSendEventHookIMP@PAGE
	str	xzr, [x8, _gSendEventHookIMP@PAGEOFF]
Lloh2228:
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
	adrp	x8, _gRecordBadge@PAGE
	ldr	x0, [x8, _gRecordBadge@PAGEOFF]
	str	xzr, [x8, _gRecordBadge@PAGEOFF]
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
Lloh2229:
	adrp	x8, _gBlockerShownCount@PAGE
	str	wzr, [x8, _gBlockerShownCount@PAGEOFF]
Lloh2230:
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
Lloh2231:
	adrp	x8, _gWindowShown@PAGE
	strb	wzr, [x8, _gWindowShown@PAGEOFF]
Lloh2232:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh2233:
	adrp	x8, _gRingBroken@PAGE
	strb	wzr, [x8, _gRingBroken@PAGEOFF]
Lloh2234:
	adrp	x8, _gGeomStampValid@PAGE
	strb	wzr, [x8, _gGeomStampValid@PAGEOFF]
Lloh2235:
	adrp	x8, _CGRectZero@GOTPAGE
Lloh2236:
	ldr	x8, [x8, _CGRectZero@GOTPAGEOFF]
Lloh2237:
	adrp	x9, _gBounds@PAGE
Lloh2238:
	add	x9, x9, _gBounds@PAGEOFF
	ldp	q0, q1, [x8]
	stp	q0, q1, [x9]
	adrp	x8, _gWindowSBpid@PAGE
	str	xzr, [x8, _gWindowSBpid@PAGEOFF]
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh2237, Lloh2238
	.loh AdrpLdrGot	Lloh2235, Lloh2236
	.loh AdrpAdrp	Lloh2234, Lloh2235
	.loh AdrpAdrp	Lloh2233, Lloh2234
	.loh AdrpAdrp	Lloh2232, Lloh2233
	.loh AdrpAdrp	Lloh2231, Lloh2232
	.loh AdrpAdrp	Lloh2229, Lloh2230
	.loh AdrpAdrp	Lloh2227, Lloh2228
	.loh AdrpAdrp	Lloh2226, Lloh2227
	.loh AdrpAdrp	Lloh2225, Lloh2226
	.loh AdrpAdrp	Lloh2224, Lloh2225
	.loh AdrpAdrp	Lloh2223, Lloh2224
	.loh AdrpAdrp	Lloh2222, Lloh2223
	.loh AdrpAdd	Lloh2220, Lloh2221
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
Lloh2239:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh2240:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Lloh2241:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.337@PAGE
Lloh2242:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.337@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, _gRetiredProxies@PAGEOFF]
	str	x0, [x20, _gRetiredProxies@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
LBB51_2:
Lloh2243:
	adrp	x8, _gWin@PAGE
Lloh2244:
	ldr	x2, [x8, _gWin@PAGEOFF]
	adrp	x21, _OBJC_SELECTOR_REFERENCES_.351@PAGE
	cbz	x2, LBB51_4
; %bb.3:
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	bl	_objc_msgSend
LBB51_4:
Lloh2245:
	adrp	x8, _gRoot@PAGE
Lloh2246:
	ldr	x2, [x8, _gRoot@PAGEOFF]
	cbz	x2, LBB51_6
; %bb.5:
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	bl	_objc_msgSend
LBB51_6:
Lloh2247:
	adrp	x8, _gRecordBadge@PAGE
Lloh2248:
	ldr	x2, [x8, _gRecordBadge@PAGEOFF]
	cbz	x2, LBB51_8
; %bb.7:
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	bl	_objc_msgSend
LBB51_8:
	adrp	x23, _gRingLayers@PAGE
	ldr	x0, [x23, _gRingLayers@PAGEOFF]
Lloh2249:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh2250:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	adrp	x22, _OBJC_SELECTOR_REFERENCES_.627@PAGE
	cbz	x0, LBB51_10
; %bb.9:
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
	ldr	x2, [x23, _gRingLayers@PAGEOFF]
	ldr	x1, [x22, _OBJC_SELECTOR_REFERENCES_.627@PAGEOFF]
	bl	_objc_msgSend
LBB51_10:
	adrp	x23, _gBlockWindows@PAGE
	ldr	x0, [x23, _gBlockWindows@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	cbz	x0, LBB51_12
; %bb.11:
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
	ldr	x2, [x23, _gBlockWindows@PAGEOFF]
	ldr	x1, [x22, _OBJC_SELECTOR_REFERENCES_.627@PAGEOFF]
	bl	_objc_msgSend
LBB51_12:
	adrp	x23, _gBlockFills@PAGE
	ldr	x0, [x23, _gBlockFills@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	cbz	x0, LBB51_14
; %bb.13:
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
	ldr	x2, [x23, _gBlockFills@PAGEOFF]
	ldr	x1, [x22, _OBJC_SELECTOR_REFERENCES_.627@PAGEOFF]
	bl	_objc_msgSend
LBB51_14:
	adrp	x23, _gBlockLayers@PAGE
	ldr	x0, [x23, _gBlockLayers@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	cbz	x0, LBB51_16
; %bb.15:
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
	ldr	x2, [x23, _gBlockLayers@PAGEOFF]
	ldr	x1, [x22, _OBJC_SELECTOR_REFERENCES_.627@PAGEOFF]
	bl	_objc_msgSend
LBB51_16:
Lloh2251:
	adrp	x8, _gClearColor@PAGE
Lloh2252:
	ldr	x2, [x8, _gClearColor@PAGEOFF]
	cbz	x2, LBB51_18
; %bb.17:
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	bl	_objc_msgSend
LBB51_18:
Lloh2253:
	adrp	x8, _gRingColor@PAGE
Lloh2254:
	ldr	x2, [x8, _gRingColor@PAGEOFF]
	cbz	x2, LBB51_20
; %bb.19:
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	bl	_objc_msgSend
LBB51_20:
Lloh2255:
	adrp	x8, _gFillColor@PAGE
Lloh2256:
	ldr	x2, [x8, _gFillColor@PAGEOFF]
	cbz	x2, LBB51_22
; %bb.21:
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	bl	_objc_msgSend
LBB51_22:
Lloh2257:
	adrp	x8, _gFillColorDebug@PAGE
Lloh2258:
	ldr	x2, [x8, _gFillColorDebug@PAGEOFF]
	cbz	x2, LBB51_24
; %bb.23:
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	bl	_objc_msgSend
LBB51_24:
Lloh2259:
	adrp	x8, _gFillViewTint@PAGE
Lloh2260:
	ldr	x2, [x8, _gFillViewTint@PAGEOFF]
	cbz	x2, LBB51_26
; %bb.25:
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	bl	_objc_msgSend
LBB51_26:
Lloh2261:
	adrp	x8, _gFillViewTintDebug@PAGE
Lloh2262:
	ldr	x2, [x8, _gFillViewTintDebug@PAGEOFF]
	cbz	x2, LBB51_28
; %bb.27:
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2693
	brk	#0xc471
Ltmp2693:
	b	_objc_msgSend
LBB51_28:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh2241, Lloh2242
	.loh AdrpAdrp	Lloh2239, Lloh2241
	.loh AdrpLdr	Lloh2239, Lloh2240
	.loh AdrpLdr	Lloh2243, Lloh2244
	.loh AdrpLdr	Lloh2245, Lloh2246
	.loh AdrpLdr	Lloh2247, Lloh2248
	.loh AdrpLdr	Lloh2249, Lloh2250
	.loh AdrpLdr	Lloh2251, Lloh2252
	.loh AdrpLdr	Lloh2253, Lloh2254
	.loh AdrpLdr	Lloh2255, Lloh2256
	.loh AdrpLdr	Lloh2257, Lloh2258
	.loh AdrpLdr	Lloh2259, Lloh2260
	.loh AdrpLdr	Lloh2261, Lloh2262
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
Ltmp2012:
Lloh2263:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh2264:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	mov	x1, x20
	bl	_prefs_get
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2013:
; %bb.1:
	mov	x21, x0
Lloh2265:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.499@PAGE
Lloh2266:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.499@PAGEOFF]
Ltmp2014:
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp2015:
; %bb.2:
	tbz	w0, #0, LBB52_5
; %bb.3:
Ltmp2016:
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
Ltmp2017:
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
Ltmp2018:
	cmp	w1, #1
	b.ne	LBB52_9
; %bb.8:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB52_6
LBB52_9:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2263, Lloh2264
	.loh AdrpLdr	Lloh2265, Lloh2266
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
	.uleb128 Ltmp2012-Lfunc_begin37         ;   Call between Lfunc_begin37 and Ltmp2012
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2012-Lfunc_begin37         ; >> Call Site 2 <<
	.uleb128 Ltmp2017-Ltmp2012              ;   Call between Ltmp2012 and Ltmp2017
	.uleb128 Ltmp2018-Lfunc_begin37         ;     jumps to Ltmp2018
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2017-Lfunc_begin37         ; >> Call Site 3 <<
	.uleb128 Lfunc_end37-Ltmp2017           ;   Call between Ltmp2017 and Lfunc_end37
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
Ltmp2694:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2694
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
Ltmp2019:
Lloh2267:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh2268:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	mov	x1, x19
	bl	_prefs_get
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2020:
; %bb.1:
	mov	x20, x0
Lloh2269:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.504@PAGE
Lloh2270:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.504@PAGEOFF]
Ltmp2021:
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp2022:
; %bb.2:
	tbz	w0, #0, LBB53_5
; %bb.3:
Ltmp2024:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp2025:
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
Ltmp2026:
	b	LBB53_9
LBB53_8:
Ltmp2023:
LBB53_9:
	cmp	w1, #1
	b.ne	LBB53_11
; %bb.10:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB53_6
LBB53_11:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2267, Lloh2268
	.loh AdrpLdr	Lloh2269, Lloh2270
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
	.uleb128 Ltmp2019-Lfunc_begin38         ;   Call between Lfunc_begin38 and Ltmp2019
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2019-Lfunc_begin38         ; >> Call Site 2 <<
	.uleb128 Ltmp2022-Ltmp2019              ;   Call between Ltmp2019 and Ltmp2022
	.uleb128 Ltmp2023-Lfunc_begin38         ;     jumps to Ltmp2023
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2024-Lfunc_begin38         ; >> Call Site 3 <<
	.uleb128 Ltmp2025-Ltmp2024              ;   Call between Ltmp2024 and Ltmp2025
	.uleb128 Ltmp2026-Lfunc_begin38         ;     jumps to Ltmp2026
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2025-Lfunc_begin38         ; >> Call Site 4 <<
	.uleb128 Lfunc_end38-Ltmp2025           ;   Call between Ltmp2025 and Lfunc_end38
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
Ltmp2695:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2695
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
Ltmp2027:
Lloh2271:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh2272:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	mov	x1, x19
	bl	_prefs_get
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2028:
; %bb.1:
	mov	x21, x0
Lloh2273:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2274:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp2029:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp2030:
; %bb.2:
Ltmp2031:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp2032:
; %bb.3:
	tbz	w0, #0, LBB54_5
; %bb.4:
	mov	x0, x21
	bl	_objc_retain
	mov	x22, x21
	b	LBB54_11
LBB54_5:
Lloh2275:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh2276:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp2033:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp2034:
; %bb.6:
Ltmp2035:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp2036:
; %bb.7:
	tbz	w0, #0, LBB54_10
; %bb.8:
Lloh2277:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.640@PAGE
Lloh2278:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.640@PAGEOFF]
Ltmp2037:
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2038:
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
	tbz	x16, #62, Ltmp2696
	brk	#0xc471
Ltmp2696:
	b	_objc_autoreleaseReturnValue
LBB54_13:
Ltmp2039:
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
	.loh AdrpAdd	Lloh2271, Lloh2272
	.loh AdrpLdr	Lloh2273, Lloh2274
	.loh AdrpLdr	Lloh2275, Lloh2276
	.loh AdrpLdr	Lloh2277, Lloh2278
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
	.uleb128 Ltmp2027-Lfunc_begin39         ;   Call between Lfunc_begin39 and Ltmp2027
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2027-Lfunc_begin39         ; >> Call Site 2 <<
	.uleb128 Ltmp2032-Ltmp2027              ;   Call between Ltmp2027 and Ltmp2032
	.uleb128 Ltmp2039-Lfunc_begin39         ;     jumps to Ltmp2039
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2032-Lfunc_begin39         ; >> Call Site 3 <<
	.uleb128 Ltmp2033-Ltmp2032              ;   Call between Ltmp2032 and Ltmp2033
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2033-Lfunc_begin39         ; >> Call Site 4 <<
	.uleb128 Ltmp2038-Ltmp2033              ;   Call between Ltmp2033 and Ltmp2038
	.uleb128 Ltmp2039-Lfunc_begin39         ;     jumps to Ltmp2039
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2038-Lfunc_begin39         ; >> Call Site 5 <<
	.uleb128 Lfunc_end39-Ltmp2038           ;   Call between Ltmp2038 and Lfunc_end39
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
Ltmp2697:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2697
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
Lloh2279:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh2280:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh2281:
	ldr	w8, [x8]
Lloh2282:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh2283:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh2284:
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
	tbz	x16, #62, Ltmp2698
	brk	#0xc471
Ltmp2698:
	b	_tg_window_show
LBB55_4:
	mov	w0, #0                          ; =0x0
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2699
	brk	#0xc471
Ltmp2699:
	b	_tg_window_show
LBB55_5:
Lloh2285:
	adrp	x8, _gLastError@PAGE
Lloh2286:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh2287:
	adrp	x9, l__unnamed_cfstring_.40@PAGE
Lloh2288:
	add	x9, x9, l__unnamed_cfstring_.40@PAGEOFF
	cmp	x8, #0
	csel	x0, x9, x8, eq
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2700
	brk	#0xc471
Ltmp2700:
	b	_tg_enter_failsafe
	.loh AdrpLdrGotLdr	Lloh2282, Lloh2283, Lloh2284
	.loh AdrpLdrGotLdr	Lloh2279, Lloh2280, Lloh2281
	.loh AdrpAdd	Lloh2287, Lloh2288
	.loh AdrpLdr	Lloh2285, Lloh2286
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
Lloh2289:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2290:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2291:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh2292:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.714@PAGE
Lloh2293:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.714@PAGEOFF]
Lloh2294:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.716@PAGE
Lloh2295:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.716@PAGEOFF]
Ltmp2040:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2041:
; %bb.1:
Ltmp2042:
	mov	x19, x0
Lloh2296:
	adrp	x0, l__unnamed_cfstring_.719@PAGE
Lloh2297:
	add	x0, x0, l__unnamed_cfstring_.719@PAGEOFF
	bl	_NSSelectorFromString
	mov	x1, x0
Ltmp2043:
; %bb.2:
Ltmp2044:
	mov	x0, x19
	bl	_objc_opt_respondsToSelector
Ltmp2045:
; %bb.3:
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.502@PAGE
	str	x19, [sp, #8]                   ; 8-byte Folded Spill
	tbz	w0, #0, LBB56_26
; %bb.4:
Ltmp2047:
Lloh2298:
	adrp	x0, l__unnamed_cfstring_.719@PAGE
Lloh2299:
	add	x0, x0, l__unnamed_cfstring_.719@PAGEOFF
	bl	_NSSelectorFromString
Ltmp2048:
; %bb.5:
	mov	x2, x0
Lloh2300:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.721@PAGE
Lloh2301:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.721@PAGEOFF]
Ltmp2049:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2050:
; %bb.6:
	mov	x28, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_.502@PAGEOFF]
Ltmp2052:
Lloh2302:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh2303:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2053:
; %bb.7:
	mov	x24, x0
	cbz	x0, LBB56_24
; %bb.8:
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
Lloh2304:
	adrp	x25, l__unnamed_nsarray_@PAGE
Lloh2305:
	add	x25, x25, l__unnamed_nsarray_@PAGEOFF
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.729@PAGE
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
Ltmp2055:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp2056:
LBB56_12:                               ;   in Loop: Header=BB56_10 Depth=2
	ldr	x8, [sp, #104]
	add	x8, x8, x27, lsl #3
	ldr	x0, [x8]
Ltmp2058:
	bl	_NSSelectorFromString
Ltmp2059:
; %bb.13:                               ;   in Loop: Header=BB56_10 Depth=2
	cbz	x28, LBB56_21
; %bb.14:                               ;   in Loop: Header=BB56_10 Depth=2
Ltmp2060:
	mov	x21, x0
	mov	x0, x28
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp2061:
; %bb.15:                               ;   in Loop: Header=BB56_10 Depth=2
	tbz	w0, #0, LBB56_21
; %bb.16:                               ;   in Loop: Header=BB56_10 Depth=2
Ltmp2063:
	mov	x0, x28
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2064:
; %bb.17:                               ;   in Loop: Header=BB56_10 Depth=2
	mov	x21, x0
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.729@PAGEOFF]
Ltmp2065:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp2066:
; %bb.18:                               ;   in Loop: Header=BB56_10 Depth=2
Ltmp2067:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp2068:
; %bb.19:                               ;   in Loop: Header=BB56_10 Depth=2
	tbnz	w0, #0, LBB56_50
; %bb.20:                               ;   in Loop: Header=BB56_10 Depth=2
Ltmp2070:
	mov	x0, x21
	bl	_objc_release
Ltmp2071:
LBB56_21:                               ;   in Loop: Header=BB56_10 Depth=2
	add	x27, x27, #1
	cmp	x24, x27
	b.ne	LBB56_10
; %bb.22:                               ;   in Loop: Header=BB56_9 Depth=1
Ltmp2072:
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x25
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2073:
; %bb.23:                               ;   in Loop: Header=BB56_9 Depth=1
	mov	x24, x0
	cbnz	x0, LBB56_9
LBB56_24:
Ltmp2075:
	mov	x0, x28
	bl	_objc_release
Ltmp2076:
; %bb.25:
	ldr	x19, [sp, #8]                   ; 8-byte Folded Reload
LBB56_26:
Ltmp2077:
Lloh2306:
	adrp	x0, l__unnamed_cfstring_.732@PAGE
Lloh2307:
	add	x0, x0, l__unnamed_cfstring_.732@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp2078:
; %bb.27:
	mov	x22, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh2308:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.734@PAGE
Lloh2309:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.734@PAGEOFF]
Ltmp2080:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2081:
; %bb.28:
	mov	x28, x0
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.502@PAGEOFF]
Ltmp2082:
	add	x2, sp, #32
	add	x3, sp, #160
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2083:
; %bb.29:
	mov	x24, x0
	cbz	x0, LBB56_49
; %bb.30:
	mov	x21, x28
	str	xzr, [sp, #24]                  ; 8-byte Folded Spill
	ldr	x8, [sp, #48]
	ldr	x28, [x8]
	mov	x23, #-1                        ; =0xffffffffffffffff
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.729@PAGE
LBB56_31:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB56_32 Depth 2
	mov	x20, #0                         ; =0x0
Lloh2310:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.736@PAGE
Lloh2311:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.736@PAGEOFF]
LBB56_32:                               ;   Parent Loop BB56_31 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB56_34
; %bb.33:                               ;   in Loop: Header=BB56_32 Depth=2
Ltmp2085:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp2086:
LBB56_34:                               ;   in Loop: Header=BB56_32 Depth=2
	ldr	x8, [sp, #40]
	add	x8, x8, x20, lsl #3
	ldr	x26, [x8]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.729@PAGEOFF]
Ltmp2087:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp2088:
; %bb.35:                               ;   in Loop: Header=BB56_32 Depth=2
Ltmp2089:
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
Ltmp2090:
; %bb.36:                               ;   in Loop: Header=BB56_32 Depth=2
	tbz	w0, #0, LBB56_45
; %bb.37:                               ;   in Loop: Header=BB56_32 Depth=2
	cbz	x22, LBB56_40
; %bb.38:                               ;   in Loop: Header=BB56_32 Depth=2
Ltmp2092:
	mov	x0, x26
	mov	x1, x22
	bl	_objc_opt_isKindOfClass
Ltmp2093:
; %bb.39:                               ;   in Loop: Header=BB56_32 Depth=2
	mov	x27, x0
	b	LBB56_41
LBB56_40:                               ;   in Loop: Header=BB56_32 Depth=2
	mov	w27, #0                         ; =0x0
LBB56_41:                               ;   in Loop: Header=BB56_32 Depth=2
Ltmp2094:
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
Ltmp2095:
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
Ltmp2097:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp2098:
; %bb.44:                               ;   in Loop: Header=BB56_32 Depth=2
	str	x26, [sp, #24]                  ; 8-byte Folded Spill
	mov	x23, x27
LBB56_45:                               ;   in Loop: Header=BB56_32 Depth=2
	add	x20, x20, #1
	cmp	x24, x20
	b.ne	LBB56_32
; %bb.46:                               ;   in Loop: Header=BB56_31 Depth=1
Ltmp2099:
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x21
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2100:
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
Ltmp2102:
	mov	x0, x28
	bl	_objc_release
Ltmp2103:
; %bb.51:
Ltmp2104:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp2105:
LBB56_52:
	ldur	x8, [x29, #-96]
Lloh2312:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2313:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2314:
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
	tbz	x16, #62, Ltmp2701
	brk	#0xc471
Ltmp2701:
	b	_objc_autoreleaseReturnValue
LBB56_54:
	bl	___stack_chk_fail
LBB56_55:
Ltmp2054:
	b	LBB56_69
LBB56_56:
Ltmp2079:
	b	LBB56_69
LBB56_57:
Ltmp2074:
	b	LBB56_69
LBB56_58:
Ltmp2051:
	b	LBB56_69
LBB56_59:
Ltmp2084:
	b	LBB56_69
LBB56_60:
Ltmp2046:
	b	LBB56_69
LBB56_61:
Ltmp2101:
	b	LBB56_69
LBB56_62:
Ltmp2057:
	b	LBB56_69
LBB56_63:
Ltmp2069:
	b	LBB56_69
LBB56_64:
Ltmp2062:
	b	LBB56_69
LBB56_65:
Ltmp2106:
LBB56_66:
	bl	__Unwind_Resume
LBB56_67:
Ltmp2096:
	b	LBB56_69
LBB56_68:
Ltmp2091:
LBB56_69:
	cmp	w1, #1
	b.ne	LBB56_66
; %bb.70:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB56_52
	.loh AdrpLdr	Lloh2294, Lloh2295
	.loh AdrpAdrp	Lloh2292, Lloh2294
	.loh AdrpLdr	Lloh2292, Lloh2293
	.loh AdrpLdrGotLdr	Lloh2289, Lloh2290, Lloh2291
	.loh AdrpAdd	Lloh2296, Lloh2297
	.loh AdrpAdd	Lloh2298, Lloh2299
	.loh AdrpLdr	Lloh2300, Lloh2301
	.loh AdrpAdd	Lloh2302, Lloh2303
	.loh AdrpAdd	Lloh2304, Lloh2305
	.loh AdrpAdd	Lloh2306, Lloh2307
	.loh AdrpLdr	Lloh2308, Lloh2309
	.loh AdrpLdr	Lloh2310, Lloh2311
	.loh AdrpLdrGotLdr	Lloh2312, Lloh2313, Lloh2314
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
	.uleb128 Ltmp2040-Lfunc_begin40         ; >> Call Site 1 <<
	.uleb128 Ltmp2045-Ltmp2040              ;   Call between Ltmp2040 and Ltmp2045
	.uleb128 Ltmp2046-Lfunc_begin40         ;     jumps to Ltmp2046
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2047-Lfunc_begin40         ; >> Call Site 2 <<
	.uleb128 Ltmp2050-Ltmp2047              ;   Call between Ltmp2047 and Ltmp2050
	.uleb128 Ltmp2051-Lfunc_begin40         ;     jumps to Ltmp2051
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2052-Lfunc_begin40         ; >> Call Site 3 <<
	.uleb128 Ltmp2053-Ltmp2052              ;   Call between Ltmp2052 and Ltmp2053
	.uleb128 Ltmp2054-Lfunc_begin40         ;     jumps to Ltmp2054
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2055-Lfunc_begin40         ; >> Call Site 4 <<
	.uleb128 Ltmp2056-Ltmp2055              ;   Call between Ltmp2055 and Ltmp2056
	.uleb128 Ltmp2057-Lfunc_begin40         ;     jumps to Ltmp2057
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2058-Lfunc_begin40         ; >> Call Site 5 <<
	.uleb128 Ltmp2061-Ltmp2058              ;   Call between Ltmp2058 and Ltmp2061
	.uleb128 Ltmp2062-Lfunc_begin40         ;     jumps to Ltmp2062
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2063-Lfunc_begin40         ; >> Call Site 6 <<
	.uleb128 Ltmp2068-Ltmp2063              ;   Call between Ltmp2063 and Ltmp2068
	.uleb128 Ltmp2069-Lfunc_begin40         ;     jumps to Ltmp2069
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2070-Lfunc_begin40         ; >> Call Site 7 <<
	.uleb128 Ltmp2071-Ltmp2070              ;   Call between Ltmp2070 and Ltmp2071
	.uleb128 Ltmp2106-Lfunc_begin40         ;     jumps to Ltmp2106
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2072-Lfunc_begin40         ; >> Call Site 8 <<
	.uleb128 Ltmp2073-Ltmp2072              ;   Call between Ltmp2072 and Ltmp2073
	.uleb128 Ltmp2074-Lfunc_begin40         ;     jumps to Ltmp2074
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2075-Lfunc_begin40         ; >> Call Site 9 <<
	.uleb128 Ltmp2076-Ltmp2075              ;   Call between Ltmp2075 and Ltmp2076
	.uleb128 Ltmp2106-Lfunc_begin40         ;     jumps to Ltmp2106
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2077-Lfunc_begin40         ; >> Call Site 10 <<
	.uleb128 Ltmp2078-Ltmp2077              ;   Call between Ltmp2077 and Ltmp2078
	.uleb128 Ltmp2079-Lfunc_begin40         ;     jumps to Ltmp2079
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2080-Lfunc_begin40         ; >> Call Site 11 <<
	.uleb128 Ltmp2083-Ltmp2080              ;   Call between Ltmp2080 and Ltmp2083
	.uleb128 Ltmp2084-Lfunc_begin40         ;     jumps to Ltmp2084
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2085-Lfunc_begin40         ; >> Call Site 12 <<
	.uleb128 Ltmp2090-Ltmp2085              ;   Call between Ltmp2085 and Ltmp2090
	.uleb128 Ltmp2091-Lfunc_begin40         ;     jumps to Ltmp2091
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2092-Lfunc_begin40         ; >> Call Site 13 <<
	.uleb128 Ltmp2095-Ltmp2092              ;   Call between Ltmp2092 and Ltmp2095
	.uleb128 Ltmp2096-Lfunc_begin40         ;     jumps to Ltmp2096
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2095-Lfunc_begin40         ; >> Call Site 14 <<
	.uleb128 Ltmp2097-Ltmp2095              ;   Call between Ltmp2095 and Ltmp2097
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2097-Lfunc_begin40         ; >> Call Site 15 <<
	.uleb128 Ltmp2098-Ltmp2097              ;   Call between Ltmp2097 and Ltmp2098
	.uleb128 Ltmp2106-Lfunc_begin40         ;     jumps to Ltmp2106
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2099-Lfunc_begin40         ; >> Call Site 16 <<
	.uleb128 Ltmp2100-Ltmp2099              ;   Call between Ltmp2099 and Ltmp2100
	.uleb128 Ltmp2101-Lfunc_begin40         ;     jumps to Ltmp2101
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2102-Lfunc_begin40         ; >> Call Site 17 <<
	.uleb128 Ltmp2105-Ltmp2102              ;   Call between Ltmp2102 and Ltmp2105
	.uleb128 Ltmp2106-Lfunc_begin40         ;     jumps to Ltmp2106
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2105-Lfunc_begin40         ; >> Call Site 18 <<
	.uleb128 Lfunc_end40-Ltmp2105           ;   Call between Ltmp2105 and Lfunc_end40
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
Ltmp2702:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2702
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
Lloh2315:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2316:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2317:
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
Lloh2318:
	adrp	x8, _gWin@PAGE
Lloh2319:
	ldr	x8, [x8, _gWin@PAGEOFF]
Lloh2320:
	adrp	x9, _gRoot@PAGE
Lloh2321:
	ldr	x9, [x9, _gRoot@PAGEOFF]
Lloh2322:
	adrp	x10, _g_rl_ready@GOTPAGE
Lloh2323:
	ldr	x10, [x10, _g_rl_ready@GOTPAGEOFF]
Lloh2324:
	adrp	x11, _g_inj_ready@GOTPAGE
Lloh2325:
	ldr	x11, [x11, _g_inj_ready@GOTPAGEOFF]
Lloh2326:
	ldr	w10, [x10]
Lloh2327:
	ldr	w11, [x11]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	ccmp	w10, #0, #4, ne
	ccmp	w11, #0, #4, ne
	b.eq	LBB57_157
; %bb.1:
Lloh2328:
	adrp	x0, _gLock@PAGE
Lloh2329:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Lloh2330:
	adrp	x8, _gState@PAGE+1576
Lloh2331:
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
Lloh2332:
	adrp	x1, _gState@PAGE+40
Lloh2333:
	add	x1, x1, _gState@PAGEOFF+40
	add	x0, sp, #224
	mov	w3, #1536                       ; =0x600
	bl	___memcpy_chk
LBB57_3:
Lloh2334:
	adrp	x8, _gState@PAGE+1
Lloh2335:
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
Ltmp2107:
Lloh2336:
	adrp	x0, _gLock@PAGE
Lloh2337:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp2108:
; %bb.4:
Lloh2338:
	adrp	x8, _gBlockWindows@PAGE
Lloh2339:
	ldr	x8, [x8, _gBlockWindows@PAGEOFF]
	cbnz	x8, LBB57_7
; %bb.5:
Lloh2340:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh2341:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Lloh2342:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.337@PAGE
Lloh2343:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.337@PAGEOFF]
Ltmp2109:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2110:
; %bb.6:
	adrp	x9, _gBlockWindows@PAGE
	ldr	x8, [x9, _gBlockWindows@PAGEOFF]
	str	x0, [x9, _gBlockWindows@PAGEOFF]
Ltmp2111:
	mov	x0, x8
	bl	_objc_release
Ltmp2112:
LBB57_7:
Lloh2344:
	adrp	x8, _gBlockFills@PAGE
Lloh2345:
	ldr	x8, [x8, _gBlockFills@PAGEOFF]
	cbnz	x8, LBB57_10
; %bb.8:
Lloh2346:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh2347:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Lloh2348:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.337@PAGE
Lloh2349:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.337@PAGEOFF]
Ltmp2113:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2114:
; %bb.9:
	adrp	x9, _gBlockFills@PAGE
	ldr	x8, [x9, _gBlockFills@PAGEOFF]
	str	x0, [x9, _gBlockFills@PAGEOFF]
Ltmp2115:
	mov	x0, x8
	bl	_objc_release
Ltmp2116:
LBB57_10:
Lloh2350:
	adrp	x8, _gBlockLayers@PAGE
Lloh2351:
	ldr	x8, [x8, _gBlockLayers@PAGEOFF]
	cbnz	x8, LBB57_13
; %bb.11:
Lloh2352:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh2353:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Lloh2354:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.337@PAGE
Lloh2355:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.337@PAGEOFF]
Ltmp2117:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2118:
; %bb.12:
	adrp	x9, _gBlockLayers@PAGE
	ldr	x8, [x9, _gBlockLayers@PAGEOFF]
	str	x0, [x9, _gBlockLayers@PAGEOFF]
Ltmp2119:
	mov	x0, x8
	bl	_objc_release
Ltmp2120:
LBB57_13:
Lloh2356:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh2357:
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
Lloh2358:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.645@PAGE
Lloh2359:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.645@PAGEOFF]
Lloh2360:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.650@PAGE
Lloh2361:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.650@PAGEOFF]
	str	x8, [sp, #128]                  ; 8-byte Folded Spill
Lloh2362:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.766@PAGE
Lloh2363:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.766@PAGEOFF]
	stp	x8, x9, [sp, #16]               ; 16-byte Folded Spill
Lloh2364:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.656@PAGE
Lloh2365:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.656@PAGEOFF]
	str	x8, [sp, #112]                  ; 8-byte Folded Spill
Lloh2366:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.658@PAGE
Lloh2367:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.658@PAGEOFF]
	str	x8, [sp, #152]                  ; 8-byte Folded Spill
Lloh2368:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.660@PAGE
Lloh2369:
	adrp	x9, _UIWindowLevelAlert@GOTPAGE
Lloh2370:
	ldr	x9, [x9, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh2371:
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.660@PAGEOFF]
Lloh2372:
	ldr	d0, [x9]
	fmov	d1, #12.00000000
	fadd	d10, d0, d1
Lloh2373:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.662@PAGE
Lloh2374:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.662@PAGEOFF]
Lloh2375:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.664@PAGE
Lloh2376:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.664@PAGEOFF]
	stp	x8, x10, [sp, #136]             ; 16-byte Folded Spill
Lloh2377:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.666@PAGE
Lloh2378:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.666@PAGEOFF]
	stp	x8, x9, [sp, #96]               ; 16-byte Folded Spill
Lloh2379:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.677@PAGE
Lloh2380:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.772@PAGE
Lloh2381:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.677@PAGEOFF]
	str	x8, [sp, #40]                   ; 8-byte Folded Spill
Lloh2382:
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.772@PAGEOFF]
	str	x8, [sp, #88]                   ; 8-byte Folded Spill
Lloh2383:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.672@PAGE
Lloh2384:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.674@PAGE
Lloh2385:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.696@PAGE
Lloh2386:
	adrp	x11, _OBJC_SELECTOR_REFERENCES_.775@PAGE
Lloh2387:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.672@PAGEOFF]
	str	x8, [sp, #80]                   ; 8-byte Folded Spill
Lloh2388:
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.674@PAGEOFF]
	str	x8, [sp, #72]                   ; 8-byte Folded Spill
Lloh2389:
	ldr	x21, [x10, _OBJC_SELECTOR_REFERENCES_.696@PAGEOFF]
Lloh2390:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.777@PAGE
Lloh2391:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.779@PAGE
Lloh2392:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.779@PAGEOFF]
	str	x8, [sp, #48]                   ; 8-byte Folded Spill
Lloh2393:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.351@PAGE
Lloh2394:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
Lloh2395:
	adrp	x8, lCPI57_0@PAGE
Lloh2396:
	ldr	d11, [x8, lCPI57_0@PAGEOFF]
Lloh2397:
	adrp	x8, lCPI57_2@PAGE
Lloh2398:
	ldr	d13, [x8, lCPI57_2@PAGEOFF]
Lloh2399:
	adrp	x8, lCPI57_1@PAGE
Lloh2400:
	ldr	d12, [x8, lCPI57_1@PAGEOFF]
Lloh2401:
	ldr	x10, [x11, _OBJC_SELECTOR_REFERENCES_.775@PAGEOFF]
                                        ; implicit-def: $x25
                                        ; implicit-def: $x19
Lloh2402:
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.777@PAGEOFF]
	stp	x8, x10, [sp, #56]              ; 16-byte Folded Spill
LBB57_18:                               ; =>This Inner Loop Header: Depth=1
Lloh2403:
	adrp	x8, _gBlockWindows@PAGE
Lloh2404:
	ldr	x0, [x8, _gBlockWindows@PAGEOFF]
Ltmp2136:
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2137:
; %bb.19:                               ;   in Loop: Header=BB57_18 Depth=1
	cmp	w20, w0
	b.le	LBB57_89
; %bb.20:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2241:
	bl	_tg_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2242:
; %bb.21:                               ;   in Loop: Header=BB57_18 Depth=1
	mov	x26, x0
	cbz	x0, LBB57_25
; %bb.22:                               ;   in Loop: Header=BB57_18 Depth=1
Lloh2405:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.757@PAGE
Lloh2406:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.757@PAGEOFF]
Ltmp2244:
	bl	_objc_alloc
Ltmp2245:
; %bb.23:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2246:
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	x2, x26
	bl	_objc_msgSend
Ltmp2247:
; %bb.24:                               ;   in Loop: Header=BB57_18 Depth=1
	mov	x24, x0
	cbnz	x0, LBB57_30
LBB57_25:                               ;   in Loop: Header=BB57_18 Depth=1
Lloh2407:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.757@PAGE
Lloh2408:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.757@PAGEOFF]
Ltmp2249:
	bl	_objc_alloc
Ltmp2250:
; %bb.26:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2251:
	mov	x8, #4636737291354636288        ; =0x4059000000000000
	fmov	d2, x8
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	mov.16b	v3, v2
	bl	_objc_msgSend
Ltmp2252:
; %bb.27:                               ;   in Loop: Header=BB57_18 Depth=1
	mov	x24, x0
	cbnz	x0, LBB57_30
LBB57_28:                               ;   in Loop: Header=BB57_18 Depth=1
Lloh2409:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.758@PAGE
Lloh2410:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.758@PAGEOFF]
Ltmp2254:
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
Lloh2411:
	adrp	x2, l__unnamed_cfstring_.761@PAGE
Lloh2412:
	add	x2, x2, l__unnamed_cfstring_.761@PAGEOFF
Lloh2413:
	adrp	x3, l__unnamed_cfstring_.764@PAGE
Lloh2414:
	add	x3, x3, l__unnamed_cfstring_.764@PAGEOFF
	bl	_objc_msgSend
Ltmp2255:
; %bb.29:                               ;   in Loop: Header=BB57_18 Depth=1
	mov	x24, #0                         ; =0x0
LBB57_30:                               ;   in Loop: Header=BB57_18 Depth=1
Lloh2415:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGE
Lloh2416:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGEOFF]
Ltmp2256:
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2257:
; %bb.31:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2258:
	mov	x27, x0
	mov	x0, x24
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	mov	x2, x27
	bl	_objc_msgSend
Ltmp2259:
; %bb.32:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2260:
	mov	x0, x27
	bl	_objc_release
Ltmp2261:
; %bb.33:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2262:
	mov	x0, x24
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2263:
; %bb.34:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2264:
	mov	x0, x24
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	mov.16b	v0, v10
	bl	_objc_msgSend
Ltmp2265:
; %bb.35:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2266:
	mov	x0, x24
	ldr	x1, [sp, #136]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2267:
; %bb.36:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2268:
	mov	x0, x24
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2269:
; %bb.37:                               ;   in Loop: Header=BB57_18 Depth=1
Lloh2417:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.767@PAGE
Lloh2418:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.767@PAGEOFF]
Ltmp2271:
	bl	_objc_alloc
Ltmp2272:
; %bb.38:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2273:
	mov	x8, #4636737291354636288        ; =0x4059000000000000
	fmov	d2, x8
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	mov.16b	v3, v2
	bl	_objc_msgSend
Ltmp2274:
; %bb.39:                               ;   in Loop: Header=BB57_18 Depth=1
	mov	x27, x0
	cbnz	x0, LBB57_41
; %bb.40:                               ;   in Loop: Header=BB57_18 Depth=1
Lloh2419:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.758@PAGE
Lloh2420:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.758@PAGEOFF]
Ltmp2275:
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
Lloh2421:
	adrp	x2, l__unnamed_cfstring_.761@PAGE
Lloh2422:
	add	x2, x2, l__unnamed_cfstring_.761@PAGEOFF
Lloh2423:
	adrp	x3, l__unnamed_cfstring_.770@PAGE
Lloh2424:
	add	x3, x3, l__unnamed_cfstring_.770@PAGEOFF
	bl	_objc_msgSend
Ltmp2276:
LBB57_41:                               ;   in Loop: Header=BB57_18 Depth=1
Lloh2425:
	adrp	x8, _gFillViewTint@PAGE
Lloh2426:
	ldr	x22, [x8, _gFillViewTint@PAGEOFF]
	mov	x2, x22
	cbnz	x22, LBB57_44
; %bb.42:                               ;   in Loop: Header=BB57_18 Depth=1
Lloh2427:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGE
Lloh2428:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGEOFF]
Ltmp2277:
	fmov	d0, #1.00000000
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov.16b	v1, v11
	mov.16b	v2, v11
	mov.16b	v3, v13
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2278:
; %bb.43:                               ;   in Loop: Header=BB57_18 Depth=1
	mov	x19, x0
	mov	x2, x0
LBB57_44:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2279:
	mov	x0, x27
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2280:
; %bb.45:                               ;   in Loop: Header=BB57_18 Depth=1
	cbnz	x22, LBB57_47
; %bb.46:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2281:
	mov	x0, x19
	bl	_objc_release
Ltmp2282:
LBB57_47:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2283:
	mov	x0, x27
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2284:
; %bb.48:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2285:
	mov	x0, x27
	ldr	x1, [sp, #136]                  ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2286:
; %bb.49:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2287:
	fmov	d0, #1.00000000
	mov	x0, x27
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2288:
; %bb.50:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2289:
	mov	x0, x27
	ldr	x1, [sp, #80]                   ; 8-byte Folded Reload
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp2290:
; %bb.51:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2291:
	mov	x0, x24
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	mov	x2, x27
	bl	_objc_msgSend
Ltmp2292:
; %bb.52:                               ;   in Loop: Header=BB57_18 Depth=1
Lloh2429:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.773@PAGE
Lloh2430:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.773@PAGEOFF]
Ltmp2294:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2295:
; %bb.53:                               ;   in Loop: Header=BB57_18 Depth=1
	mov	x28, x0
Lloh2431:
	adrp	x8, _gFillColor@PAGE
Lloh2432:
	ldr	x22, [x8, _gFillColor@PAGEOFF]
	mov	x0, x22
	cbnz	x22, LBB57_56
; %bb.54:                               ;   in Loop: Header=BB57_18 Depth=1
Lloh2433:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGE
Lloh2434:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGEOFF]
Ltmp2296:
	fmov	d0, #1.00000000
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov.16b	v1, v11
	mov.16b	v2, v11
	mov.16b	v3, v12
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2297:
; %bb.55:                               ;   in Loop: Header=BB57_18 Depth=1
	mov	x25, x0
LBB57_56:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2298:
	bl	_objc_retainAutorelease
Ltmp2299:
; %bb.57:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2300:
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2301:
; %bb.58:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2302:
	mov	x2, x0
	mov	x0, x28
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2303:
; %bb.59:                               ;   in Loop: Header=BB57_18 Depth=1
	cbnz	x22, LBB57_61
; %bb.60:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2304:
	mov	x0, x25
	bl	_objc_release
Ltmp2305:
LBB57_61:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2306:
	mov	x0, x27
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2307:
; %bb.62:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2308:
	mov	x22, x0
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	mov	x2, x28
	bl	_objc_msgSend
Ltmp2309:
; %bb.63:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2310:
	mov	x0, x22
	bl	_objc_release
Ltmp2311:
; %bb.64:                               ;   in Loop: Header=BB57_18 Depth=1
Lloh2435:
	adrp	x8, _gBlockWindows@PAGE
Lloh2436:
	ldr	x0, [x8, _gBlockWindows@PAGEOFF]
Ltmp2312:
	mov	x1, x23
	mov	x2, x24
	bl	_objc_msgSend
Ltmp2313:
; %bb.65:                               ;   in Loop: Header=BB57_18 Depth=1
Lloh2437:
	adrp	x8, _gBlockFills@PAGE
Lloh2438:
	ldr	x0, [x8, _gBlockFills@PAGEOFF]
Ltmp2314:
	mov	x1, x23
	mov	x2, x27
	bl	_objc_msgSend
Ltmp2315:
; %bb.66:                               ;   in Loop: Header=BB57_18 Depth=1
Lloh2439:
	adrp	x8, _gBlockLayers@PAGE
Lloh2440:
	ldr	x0, [x8, _gBlockLayers@PAGEOFF]
Ltmp2316:
	mov	x1, x23
	mov	x2, x28
	bl	_objc_msgSend
Ltmp2317:
; %bb.67:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2345:
	mov	x0, x28
	bl	_objc_release
Ltmp2346:
; %bb.68:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2347:
	mov	x0, x27
	bl	_objc_release
Ltmp2348:
; %bb.69:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2349:
	mov	x0, x24
	bl	_objc_release
Ltmp2350:
; %bb.70:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2351:
	mov	x0, x26
	bl	_objc_release
Ltmp2352:
	b	LBB57_18
LBB57_71:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2253:
	mov	x24, x0
	cmp	w1, #1
	b.ne	LBB57_178
; %bb.72:                               ;   in Loop: Header=BB57_18 Depth=1
	mov	x0, x24
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB57_28
LBB57_73:                               ;   in Loop: Header=BB57_18 Depth=1
Ltmp2248:
	mov	x24, x0
	cmp	w1, #1
	b.ne	LBB57_178
; %bb.74:                               ;   in Loop: Header=BB57_18 Depth=1
	mov	x0, x24
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB57_25
LBB57_75:
Lloh2441:
	adrp	x8, _gBlockWindows@PAGE
Lloh2442:
	ldr	x0, [x8, _gBlockWindows@PAGEOFF]
Ltmp2121:
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2122:
; %bb.76:
	cbz	x0, LBB57_88
; %bb.77:
	mov	x19, #0                         ; =0x0
Lloh2443:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.756@PAGE
Lloh2444:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.756@PAGEOFF]
Lloh2445:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.664@PAGE
Lloh2446:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.664@PAGEOFF]
Lloh2447:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.370@PAGE
Lloh2448:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
Lloh2449:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.666@PAGE
Lloh2450:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.666@PAGEOFF]
LBB57_78:                               ; =>This Inner Loop Header: Depth=1
Lloh2451:
	adrp	x8, _gBlockWindows@PAGE
Lloh2452:
	ldr	x0, [x8, _gBlockWindows@PAGEOFF]
Ltmp2123:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2124:
; %bb.79:                               ;   in Loop: Header=BB57_78 Depth=1
Ltmp2125:
	mov	x24, x0
	mov	x1, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2126:
; %bb.80:                               ;   in Loop: Header=BB57_78 Depth=1
Ltmp2127:
	mov	x0, x24
	mov	x1, x22
	bl	_objc_msgSend
Ltmp2128:
; %bb.81:                               ;   in Loop: Header=BB57_78 Depth=1
	tbnz	w0, #0, LBB57_83
; %bb.82:                               ;   in Loop: Header=BB57_78 Depth=1
Ltmp2129:
	mov	x0, x24
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2130:
LBB57_83:                               ;   in Loop: Header=BB57_78 Depth=1
Ltmp2132:
	mov	x0, x24
	bl	_objc_release
Ltmp2133:
LBB57_84:                               ;   in Loop: Header=BB57_78 Depth=1
Lloh2453:
	adrp	x8, _gBlockWindows@PAGE
Lloh2454:
	ldr	x0, [x8, _gBlockWindows@PAGEOFF]
Ltmp2134:
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2135:
; %bb.85:                               ;   in Loop: Header=BB57_78 Depth=1
	add	x19, x19, #1
	cmp	x19, x0
	b.hs	LBB57_88
	b	LBB57_78
LBB57_86:                               ;   in Loop: Header=BB57_78 Depth=1
Ltmp2131:
	mov	x24, x0
	cmp	w1, #1
	b.ne	LBB57_207
; %bb.87:                               ;   in Loop: Header=BB57_78 Depth=1
	mov	x0, x24
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB57_84
LBB57_88:
	mov	w19, #0                         ; =0x0
	b	LBB57_156
LBB57_89:
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.780@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.780@PAGEOFF]
Lloh2455:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.782@PAGE
Lloh2456:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.782@PAGEOFF]
Ltmp2139:
	mov	w21, #0                         ; =0x0
	bl	_objc_msgSend
Ltmp2140:
; %bb.90:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.780@PAGEOFF]
Lloh2457:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.784@PAGE
Lloh2458:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.784@PAGEOFF]
Ltmp2141:
	mov	w21, #0                         ; =0x0
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2142:
; %bb.91:
	ldr	w8, [sp, #12]                   ; 4-byte Folded Reload
	cmp	w8, #1
	b.lt	LBB57_142
; %bb.92:
	mov	x19, #0                         ; =0x0
	str	wzr, [sp, #136]                 ; 4-byte Folded Spill
Lloh2459:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.756@PAGE
Lloh2460:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.756@PAGEOFF]
Lloh2461:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.662@PAGE
Lloh2462:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.662@PAGEOFF]
Lloh2463:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.786@PAGE
Lloh2464:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.786@PAGEOFF]
Lloh2465:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.658@PAGE
Lloh2466:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.658@PAGEOFF]
	stp	x8, x9, [sp, #96]               ; 16-byte Folded Spill
Lloh2467:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.664@PAGE
Lloh2468:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.664@PAGEOFF]
Lloh2469:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.772@PAGE
Lloh2470:
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.772@PAGEOFF]
Lloh2471:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.666@PAGE
Lloh2472:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.666@PAGEOFF]
	stp	x9, x8, [sp, #144]              ; 16-byte Folded Spill
Lloh2473:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.700@PAGE
Lloh2474:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.700@PAGEOFF]
	stp	x8, x10, [sp, #80]              ; 16-byte Folded Spill
Lloh2475:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.789@PAGE
Lloh2476:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.789@PAGEOFF]
Lloh2477:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.791@PAGE
Lloh2478:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.791@PAGEOFF]
	stp	x8, x9, [sp, #64]               ; 16-byte Folded Spill
Lloh2479:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.793@PAGE
Lloh2480:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.793@PAGEOFF]
	str	x8, [sp, #56]                   ; 8-byte Folded Spill
Lloh2481:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.795@PAGE
Lloh2482:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.677@PAGE
Lloh2483:
	ldr	x9, [x9, _OBJC_SELECTOR_REFERENCES_.677@PAGEOFF]
	str	x9, [sp, #16]                   ; 8-byte Folded Spill
	ldr	w9, [sp, #124]                  ; 4-byte Folded Reload
	cmp	w9, #0
	movi.2d	v0, #0000000000000000
	fmov	d1, #2.00000000
	fcsel	d13, d1, d0, ne
Lloh2484:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.797@PAGE
Lloh2485:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.775@PAGE
Lloh2486:
	ldr	x10, [x10, _OBJC_SELECTOR_REFERENCES_.775@PAGEOFF]
	str	x10, [sp, #128]                 ; 8-byte Folded Spill
Lloh2487:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.370@PAGE
	add	x22, sp, #224
Lloh2488:
	adrp	x11, _OBJC_SELECTOR_REFERENCES_.777@PAGE
Lloh2489:
	ldr	x11, [x11, _OBJC_SELECTOR_REFERENCES_.777@PAGEOFF]
Lloh2490:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.795@PAGEOFF]
	stp	x8, x11, [sp, #40]              ; 16-byte Folded Spill
Lloh2491:
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.797@PAGEOFF]
	str	x8, [sp, #24]                   ; 8-byte Folded Spill
Lloh2492:
	ldr	x8, [x10, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
	str	x8, [sp, #112]                  ; 8-byte Folded Spill
LBB57_93:                               ; =>This Inner Loop Header: Depth=1
Lloh2493:
	adrp	x8, _gBlockWindows@PAGE
Lloh2494:
	ldr	x0, [x8, _gBlockWindows@PAGEOFF]
Ltmp2143:
	mov	x1, x21
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2144:
; %bb.94:                               ;   in Loop: Header=BB57_93 Depth=1
	mov	x24, x0
Lloh2495:
	adrp	x8, _gBlockFills@PAGE
Lloh2496:
	ldr	x0, [x8, _gBlockFills@PAGEOFF]
Ltmp2146:
	mov	x1, x21
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2147:
; %bb.95:                               ;   in Loop: Header=BB57_93 Depth=1
	mov	x26, x0
Lloh2497:
	adrp	x8, _gBlockLayers@PAGE
Lloh2498:
	ldr	x0, [x8, _gBlockLayers@PAGEOFF]
Ltmp2149:
	mov	x1, x21
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2150:
; %bb.96:                               ;   in Loop: Header=BB57_93 Depth=1
Ltmp2152:
	mov	x28, x0
	add	x3, sp, #168
	mov	x0, x22
	ldp	w2, w1, [sp, #32]               ; 8-byte Folded Reload
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_blocker_rect
Ltmp2153:
; %bb.97:                               ;   in Loop: Header=BB57_93 Depth=1
	cbz	w0, LBB57_103
; %bb.98:                               ;   in Loop: Header=BB57_93 Depth=1
Ltmp2154:
	mov	x0, x24
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	mov.16b	v0, v10
	bl	_objc_msgSend
Ltmp2155:
; %bb.99:                               ;   in Loop: Header=BB57_93 Depth=1
	ldp	d0, d1, [sp, #168]
	ldp	d2, d3, [sp, #184]
Ltmp2156:
	mov	x0, x24
	mov	x1, x23
	bl	_objc_msgSend
Ltmp2157:
; %bb.100:                              ;   in Loop: Header=BB57_93 Depth=1
	ldp	d2, d3, [sp, #184]
Ltmp2158:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x26
	mov	x1, x23
	bl	_objc_msgSend
Ltmp2159:
; %bb.101:                              ;   in Loop: Header=BB57_93 Depth=1
	ldr	w8, [sp, #124]                  ; 4-byte Folded Reload
	cbz	w8, LBB57_107
; %bb.102:                              ;   in Loop: Header=BB57_93 Depth=1
Lloh2499:
	adrp	x8, _gFillViewTintDebug@PAGE
Lloh2500:
	ldr	x8, [x8, _gFillViewTintDebug@PAGEOFF]
Lloh2501:
	adrp	x9, _gFillViewTint@PAGE
Lloh2502:
	ldr	x9, [x9, _gFillViewTint@PAGEOFF]
	cmp	x8, #0
	csel	x2, x9, x8, eq
	b	LBB57_108
LBB57_103:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2208:
	mov	x0, x24
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2209:
; %bb.104:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2210:
	mov	x0, x24
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2211:
; %bb.105:                              ;   in Loop: Header=BB57_93 Depth=1
	tbnz	w0, #0, LBB57_136
; %bb.106:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2212:
	mov	x0, x24
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2213:
	b	LBB57_136
LBB57_107:                              ;   in Loop: Header=BB57_93 Depth=1
Lloh2503:
	adrp	x8, _gFillViewTint@PAGE
Lloh2504:
	ldr	x2, [x8, _gFillViewTint@PAGEOFF]
LBB57_108:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2160:
	mov	x0, x26
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2161:
; %bb.109:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2162:
	mov	x0, x26
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2163:
; %bb.110:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2164:
	fmov	d0, #1.00000000
	mov	x0, x26
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2165:
; %bb.111:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2166:
	mov	x0, x26
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2167:
; %bb.112:                              ;   in Loop: Header=BB57_93 Depth=1
	ldp	d2, d3, [sp, #184]
Ltmp2168:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x28
	mov	x1, x23
	bl	_objc_msgSend
Ltmp2169:
; %bb.113:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2170:
	mov	x0, x28
	ldr	x1, [sp, #80]                   ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2171:
; %bb.114:                              ;   in Loop: Header=BB57_93 Depth=1
Lloh2505:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.787@PAGE
Lloh2506:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.787@PAGEOFF]
	ldp	d1, d2, [sp, #208]
	ldr	d0, [sp, #200]
	fsub	d0, d0, d2
	fsub	d1, d1, d2
	fadd	d2, d2, d2
Ltmp2172:
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	mov.16b	v3, v2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2173:
; %bb.115:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2174:
	mov	x25, x0
	bl	_objc_retainAutorelease
Ltmp2175:
; %bb.116:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2176:
	mov	x0, x25
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2177:
; %bb.117:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2178:
	mov	x2, x0
	mov	x0, x28
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2179:
; %bb.118:                              ;   in Loop: Header=BB57_93 Depth=1
	ldr	w8, [sp, #124]                  ; 4-byte Folded Reload
	cbz	w8, LBB57_120
; %bb.119:                              ;   in Loop: Header=BB57_93 Depth=1
Lloh2507:
	adrp	x8, _gFillColorDebug@PAGE
Lloh2508:
	ldr	x8, [x8, _gFillColorDebug@PAGEOFF]
Lloh2509:
	adrp	x9, _gFillColor@PAGE
Lloh2510:
	ldr	x9, [x9, _gFillColor@PAGEOFF]
	cmp	x8, #0
	csel	x27, x9, x8, eq
	b	LBB57_121
LBB57_120:                              ;   in Loop: Header=BB57_93 Depth=1
Lloh2511:
	adrp	x8, _gFillColor@PAGE
Lloh2512:
	ldr	x27, [x8, _gFillColor@PAGEOFF]
	cbz	x27, LBB57_140
LBB57_121:                              ;   in Loop: Header=BB57_93 Depth=1
	mov	x0, x27
	bl	_objc_retain
LBB57_122:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2183:
	mov	x0, x27
	bl	_objc_retainAutorelease
Ltmp2184:
; %bb.123:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2185:
	mov	x0, x27
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2186:
; %bb.124:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2187:
	mov	x2, x0
	mov	x0, x28
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2188:
; %bb.125:                              ;   in Loop: Header=BB57_93 Depth=1
	ldr	w8, [sp, #124]                  ; 4-byte Folded Reload
	cmp	w8, #0
Lloh2513:
	adrp	x8, _gRingColor@PAGE
Lloh2514:
	add	x8, x8, _gRingColor@PAGEOFF
Lloh2515:
	adrp	x9, _gClearColor@PAGE
Lloh2516:
	add	x9, x9, _gClearColor@PAGEOFF
	csel	x8, x8, x9, ne
	ldr	x0, [x8]
Ltmp2189:
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2190:
; %bb.126:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2191:
	mov	x2, x0
	mov	x0, x28
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2192:
; %bb.127:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2193:
	mov	x0, x28
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov.16b	v0, v13
	bl	_objc_msgSend
Ltmp2194:
; %bb.128:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2195:
	mov	x0, x28
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2196:
; %bb.129:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2197:
	mov	x0, x24
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2198:
; %bb.130:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2199:
	mov	x0, x24
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2200:
; %bb.131:                              ;   in Loop: Header=BB57_93 Depth=1
	cbz	w0, LBB57_133
; %bb.132:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2201:
	mov	x0, x24
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2202:
LBB57_133:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2204:
	mov	x0, x27
	bl	_objc_release
Ltmp2205:
; %bb.134:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2206:
	mov	x0, x25
	bl	_objc_release
Ltmp2207:
; %bb.135:                              ;   in Loop: Header=BB57_93 Depth=1
	ldr	w8, [sp, #136]                  ; 4-byte Folded Reload
	add	w8, w8, #1
	str	w8, [sp, #136]                  ; 4-byte Folded Spill
LBB57_136:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2215:
	mov	x0, x28
	bl	_objc_release
Ltmp2216:
; %bb.137:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2217:
	mov	x0, x26
	bl	_objc_release
Ltmp2218:
; %bb.138:                              ;   in Loop: Header=BB57_93 Depth=1
Ltmp2219:
	mov	x0, x24
	bl	_objc_release
Ltmp2220:
; %bb.139:                              ;   in Loop: Header=BB57_93 Depth=1
	add	x19, x19, #1
	add	x22, x22, #24
	cmp	x20, x19
	b.eq	LBB57_143
	b	LBB57_93
LBB57_140:                              ;   in Loop: Header=BB57_93 Depth=1
Lloh2517:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGE
Lloh2518:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGEOFF]
Ltmp2181:
	fmov	d0, #1.00000000
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov.16b	v1, v11
	mov.16b	v2, v11
	mov.16b	v3, v12
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2182:
; %bb.141:                              ;   in Loop: Header=BB57_93 Depth=1
	mov	x27, x0
	b	LBB57_122
LBB57_142:
	str	wzr, [sp, #136]                 ; 4-byte Folded Spill
LBB57_143:
Lloh2519:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.756@PAGE
Lloh2520:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.756@PAGEOFF]
Lloh2521:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.664@PAGE
Lloh2522:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.664@PAGEOFF]
Lloh2523:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.370@PAGE
Lloh2524:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
Lloh2525:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.666@PAGE
Lloh2526:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.666@PAGEOFF]
LBB57_144:                              ; =>This Inner Loop Header: Depth=1
Lloh2527:
	adrp	x8, _gBlockWindows@PAGE
Lloh2528:
	ldr	x0, [x8, _gBlockWindows@PAGEOFF]
Ltmp2221:
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2222:
; %bb.145:                              ;   in Loop: Header=BB57_144 Depth=1
	cmp	x20, x0
	b.hs	LBB57_153
; %bb.146:                              ;   in Loop: Header=BB57_144 Depth=1
Lloh2529:
	adrp	x8, _gBlockWindows@PAGE
Lloh2530:
	ldr	x0, [x8, _gBlockWindows@PAGEOFF]
Ltmp2230:
	mov	x1, x19
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2231:
; %bb.147:                              ;   in Loop: Header=BB57_144 Depth=1
Ltmp2232:
	mov	x24, x0
	mov	x1, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2233:
; %bb.148:                              ;   in Loop: Header=BB57_144 Depth=1
Ltmp2234:
	mov	x0, x24
	mov	x1, x22
	bl	_objc_msgSend
Ltmp2235:
; %bb.149:                              ;   in Loop: Header=BB57_144 Depth=1
	tbnz	w0, #0, LBB57_151
; %bb.150:                              ;   in Loop: Header=BB57_144 Depth=1
Ltmp2236:
	mov	x0, x24
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2237:
LBB57_151:                              ;   in Loop: Header=BB57_144 Depth=1
Ltmp2239:
	mov	x0, x24
	bl	_objc_release
Ltmp2240:
; %bb.152:                              ;   in Loop: Header=BB57_144 Depth=1
	add	x20, x20, #1
	b	LBB57_144
LBB57_153:
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.780@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.780@PAGEOFF]
Lloh2531:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.799@PAGE
Lloh2532:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.799@PAGEOFF]
	mov	w21, #1                         ; =0x1
Ltmp2224:
	bl	_objc_msgSend
Ltmp2225:
; %bb.154:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.780@PAGEOFF]
Lloh2533:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.801@PAGE
Lloh2534:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.801@PAGEOFF]
Ltmp2227:
	bl	_objc_msgSend
Ltmp2228:
; %bb.155:
	ldr	w19, [sp, #136]                 ; 4-byte Folded Reload
LBB57_156:
	adrp	x8, _gBlockerShownCount@PAGE
	str	w19, [x8, _gBlockerShownCount@PAGEOFF]
LBB57_157:
	ldur	x8, [x29, #-144]
Lloh2535:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2536:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2537:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB57_159
; %bb.158:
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
LBB57_159:
	bl	___stack_chk_fail
LBB57_160:
Ltmp2229:
	mov	x24, x0
	cmp	w1, #1
	b.ne	LBB57_178
; %bb.161:
	mov	x0, x24
	bl	_objc_begin_catch
	ldr	w19, [sp, #136]                 ; 4-byte Folded Reload
	b	LBB57_199
LBB57_162:
Ltmp2226:
	mov	x24, x0
	b	LBB57_179
LBB57_163:
Ltmp2145:
	b	LBB57_173
LBB57_164:
Ltmp2148:
	b	LBB57_173
LBB57_165:
Ltmp2151:
	b	LBB57_173
LBB57_166:
Ltmp2243:
	b	LBB57_177
LBB57_167:
Ltmp2223:
	b	LBB57_173
LBB57_168:
Ltmp2138:
	b	LBB57_177
LBB57_169:
Ltmp2180:
	b	LBB57_173
LBB57_170:
Ltmp2238:
	b	LBB57_173
LBB57_171:
Ltmp2203:
	b	LBB57_173
LBB57_172:
Ltmp2214:
LBB57_173:
	mov	x24, x0
	mov	w21, #1                         ; =0x1
	b	LBB57_179
LBB57_174:
Ltmp2270:
	b	LBB57_177
LBB57_175:
Ltmp2318:
	b	LBB57_177
LBB57_176:
Ltmp2293:
LBB57_177:
	mov	x24, x0
LBB57_178:
	mov	w21, #0                         ; =0x0
LBB57_179:
	cmp	w1, #1
	b.ne	LBB57_207
; %bb.180:
	mov	w26, #1                         ; =0x1
	mov	x0, x24
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
	cbz	w21, LBB57_182
; %bb.181:
Lloh2538:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.780@PAGE
Lloh2539:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.780@PAGEOFF]
Lloh2540:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.799@PAGE
Lloh2541:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.799@PAGEOFF]
Ltmp2319:
	bl	_objc_msgSend
Ltmp2320:
LBB57_182:
Lloh2542:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2543:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2544:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh2545:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp2322:
	str	x19, [sp]
Lloh2546:
	adrp	x2, l__unnamed_cfstring_.804@PAGE
Lloh2547:
	add	x2, x2, l__unnamed_cfstring_.804@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2323:
; %bb.183:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
Ltmp2324:
	mov	x0, x8
	bl	_objc_release
Ltmp2325:
; %bb.184:
Ltmp2326:
	str	x19, [sp]
Lloh2548:
	adrp	x0, l__unnamed_cfstring_.807@PAGE
Lloh2549:
	add	x0, x0, l__unnamed_cfstring_.807@PAGEOFF
	bl	_rl_log
Ltmp2327:
; %bb.185:
	mov	x20, #0                         ; =0x0
Lloh2550:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.756@PAGE
Lloh2551:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.756@PAGEOFF]
Lloh2552:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.664@PAGE
Lloh2553:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.664@PAGEOFF]
Lloh2554:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.370@PAGE
Lloh2555:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
Lloh2556:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.666@PAGE
Lloh2557:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.666@PAGEOFF]
LBB57_186:                              ; =>This Inner Loop Header: Depth=1
Lloh2558:
	adrp	x8, _gBlockWindows@PAGE
Lloh2559:
	ldr	x0, [x8, _gBlockWindows@PAGEOFF]
Ltmp2329:
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2330:
; %bb.187:                              ;   in Loop: Header=BB57_186 Depth=1
	cmp	x20, x0
	b.hs	LBB57_197
; %bb.188:                              ;   in Loop: Header=BB57_186 Depth=1
Lloh2560:
	adrp	x8, _gBlockWindows@PAGE
Lloh2561:
	ldr	x0, [x8, _gBlockWindows@PAGEOFF]
Ltmp2334:
	mov	x1, x21
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2335:
; %bb.189:                              ;   in Loop: Header=BB57_186 Depth=1
Ltmp2336:
	mov	x24, x0
	mov	x1, x22
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2337:
; %bb.190:                              ;   in Loop: Header=BB57_186 Depth=1
Ltmp2338:
	mov	x0, x24
	mov	x1, x23
	bl	_objc_msgSend
Ltmp2339:
; %bb.191:                              ;   in Loop: Header=BB57_186 Depth=1
	tbnz	w0, #0, LBB57_193
; %bb.192:                              ;   in Loop: Header=BB57_186 Depth=1
Ltmp2340:
	mov	x0, x24
	mov	x1, x25
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2341:
LBB57_193:                              ;   in Loop: Header=BB57_186 Depth=1
Ltmp2343:
	mov	x0, x24
	bl	_objc_release
Ltmp2344:
LBB57_194:                              ;   in Loop: Header=BB57_186 Depth=1
	add	x20, x20, #1
	b	LBB57_186
LBB57_195:                              ;   in Loop: Header=BB57_186 Depth=1
Ltmp2342:
	mov	x24, x0
	cmp	w1, w26
	b.ne	LBB57_205
; %bb.196:                              ;   in Loop: Header=BB57_186 Depth=1
	mov	x0, x24
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB57_194
LBB57_197:
Ltmp2332:
	mov	x0, x19
	bl	_objc_release
Ltmp2333:
; %bb.198:
	mov	w19, #0                         ; =0x0
LBB57_199:
	bl	_objc_end_catch
	b	LBB57_156
LBB57_200:
Ltmp2321:
	mov	x24, x0
	cmp	w1, w26
	b.ne	LBB57_205
; %bb.201:
	mov	x0, x24
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB57_182
LBB57_202:
Ltmp2328:
	b	LBB57_204
LBB57_203:
Ltmp2331:
LBB57_204:
	mov	x24, x0
LBB57_205:
	bl	_objc_end_catch
	b	LBB57_207
LBB57_206:
Ltmp2353:
	mov	x24, x0
LBB57_207:
	mov	x0, x24
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh2324, Lloh2325, Lloh2327
	.loh AdrpLdrGotLdr	Lloh2322, Lloh2323, Lloh2326
	.loh AdrpLdr	Lloh2320, Lloh2321
	.loh AdrpLdr	Lloh2318, Lloh2319
	.loh AdrpLdrGotLdr	Lloh2315, Lloh2316, Lloh2317
	.loh AdrpLdr	Lloh2330, Lloh2331
	.loh AdrpAdd	Lloh2328, Lloh2329
	.loh AdrpAdd	Lloh2332, Lloh2333
	.loh AdrpAdd	Lloh2336, Lloh2337
	.loh AdrpAdd	Lloh2334, Lloh2335
	.loh AdrpLdr	Lloh2338, Lloh2339
	.loh AdrpLdr	Lloh2342, Lloh2343
	.loh AdrpAdrp	Lloh2340, Lloh2342
	.loh AdrpLdr	Lloh2340, Lloh2341
	.loh AdrpLdr	Lloh2344, Lloh2345
	.loh AdrpLdr	Lloh2348, Lloh2349
	.loh AdrpAdrp	Lloh2346, Lloh2348
	.loh AdrpLdr	Lloh2346, Lloh2347
	.loh AdrpLdr	Lloh2350, Lloh2351
	.loh AdrpLdr	Lloh2354, Lloh2355
	.loh AdrpAdrp	Lloh2352, Lloh2354
	.loh AdrpLdr	Lloh2352, Lloh2353
	.loh AdrpLdr	Lloh2356, Lloh2357
	.loh AdrpLdr	Lloh2399, Lloh2400
	.loh AdrpAdrp	Lloh2397, Lloh2399
	.loh AdrpLdr	Lloh2397, Lloh2398
	.loh AdrpAdrp	Lloh2395, Lloh2397
	.loh AdrpLdr	Lloh2395, Lloh2396
	.loh AdrpAdrp	Lloh2393, Lloh2395
	.loh AdrpLdr	Lloh2393, Lloh2394
	.loh AdrpLdr	Lloh2391, Lloh2392
	.loh AdrpLdr	Lloh2390, Lloh2402
	.loh AdrpLdr	Lloh2386, Lloh2401
	.loh AdrpLdr	Lloh2385, Lloh2389
	.loh AdrpAdrp	Lloh2384, Lloh2390
	.loh AdrpLdr	Lloh2384, Lloh2388
	.loh AdrpLdr	Lloh2383, Lloh2387
	.loh AdrpAdrp	Lloh2380, Lloh2384
	.loh AdrpLdr	Lloh2380, Lloh2382
	.loh AdrpLdr	Lloh2379, Lloh2381
	.loh AdrpLdr	Lloh2377, Lloh2378
	.loh AdrpLdr	Lloh2375, Lloh2376
	.loh AdrpAdrp	Lloh2373, Lloh2375
	.loh AdrpLdr	Lloh2373, Lloh2374
	.loh AdrpLdrGotLdr	Lloh2369, Lloh2370, Lloh2372
	.loh AdrpAdrp	Lloh2368, Lloh2373
	.loh AdrpLdr	Lloh2368, Lloh2371
	.loh AdrpLdr	Lloh2366, Lloh2367
	.loh AdrpLdr	Lloh2364, Lloh2365
	.loh AdrpLdr	Lloh2362, Lloh2363
	.loh AdrpLdr	Lloh2360, Lloh2361
	.loh AdrpAdrp	Lloh2358, Lloh2360
	.loh AdrpLdr	Lloh2358, Lloh2359
	.loh AdrpLdr	Lloh2403, Lloh2404
	.loh AdrpLdr	Lloh2405, Lloh2406
	.loh AdrpLdr	Lloh2407, Lloh2408
	.loh AdrpAdd	Lloh2413, Lloh2414
	.loh AdrpAdd	Lloh2411, Lloh2412
	.loh AdrpLdr	Lloh2409, Lloh2410
	.loh AdrpLdr	Lloh2415, Lloh2416
	.loh AdrpLdr	Lloh2417, Lloh2418
	.loh AdrpAdd	Lloh2423, Lloh2424
	.loh AdrpAdd	Lloh2421, Lloh2422
	.loh AdrpLdr	Lloh2419, Lloh2420
	.loh AdrpLdr	Lloh2425, Lloh2426
	.loh AdrpLdr	Lloh2427, Lloh2428
	.loh AdrpLdr	Lloh2429, Lloh2430
	.loh AdrpLdr	Lloh2431, Lloh2432
	.loh AdrpLdr	Lloh2433, Lloh2434
	.loh AdrpLdr	Lloh2435, Lloh2436
	.loh AdrpLdr	Lloh2437, Lloh2438
	.loh AdrpLdr	Lloh2439, Lloh2440
	.loh AdrpLdr	Lloh2441, Lloh2442
	.loh AdrpLdr	Lloh2449, Lloh2450
	.loh AdrpAdrp	Lloh2447, Lloh2449
	.loh AdrpLdr	Lloh2447, Lloh2448
	.loh AdrpAdrp	Lloh2445, Lloh2447
	.loh AdrpLdr	Lloh2445, Lloh2446
	.loh AdrpAdrp	Lloh2443, Lloh2445
	.loh AdrpLdr	Lloh2443, Lloh2444
	.loh AdrpLdr	Lloh2451, Lloh2452
	.loh AdrpLdr	Lloh2453, Lloh2454
	.loh AdrpLdr	Lloh2455, Lloh2456
	.loh AdrpLdr	Lloh2457, Lloh2458
	.loh AdrpLdr	Lloh2488, Lloh2489
	.loh AdrpLdr	Lloh2487, Lloh2492
	.loh AdrpLdr	Lloh2485, Lloh2486
	.loh AdrpLdr	Lloh2484, Lloh2491
	.loh AdrpLdr	Lloh2482, Lloh2483
	.loh AdrpLdr	Lloh2481, Lloh2490
	.loh AdrpLdr	Lloh2479, Lloh2480
	.loh AdrpLdr	Lloh2477, Lloh2478
	.loh AdrpAdrp	Lloh2475, Lloh2477
	.loh AdrpLdr	Lloh2475, Lloh2476
	.loh AdrpLdr	Lloh2473, Lloh2474
	.loh AdrpLdr	Lloh2471, Lloh2472
	.loh AdrpAdrp	Lloh2469, Lloh2471
	.loh AdrpLdr	Lloh2469, Lloh2470
	.loh AdrpAdrp	Lloh2467, Lloh2469
	.loh AdrpLdr	Lloh2467, Lloh2468
	.loh AdrpLdr	Lloh2465, Lloh2466
	.loh AdrpAdrp	Lloh2463, Lloh2465
	.loh AdrpLdr	Lloh2463, Lloh2464
	.loh AdrpAdrp	Lloh2461, Lloh2463
	.loh AdrpLdr	Lloh2461, Lloh2462
	.loh AdrpAdrp	Lloh2459, Lloh2461
	.loh AdrpLdr	Lloh2459, Lloh2460
	.loh AdrpLdr	Lloh2493, Lloh2494
	.loh AdrpLdr	Lloh2495, Lloh2496
	.loh AdrpLdr	Lloh2497, Lloh2498
	.loh AdrpLdr	Lloh2501, Lloh2502
	.loh AdrpLdr	Lloh2499, Lloh2500
	.loh AdrpLdr	Lloh2503, Lloh2504
	.loh AdrpLdr	Lloh2505, Lloh2506
	.loh AdrpLdr	Lloh2509, Lloh2510
	.loh AdrpLdr	Lloh2507, Lloh2508
	.loh AdrpLdr	Lloh2511, Lloh2512
	.loh AdrpAdd	Lloh2515, Lloh2516
	.loh AdrpAdd	Lloh2513, Lloh2514
	.loh AdrpLdr	Lloh2517, Lloh2518
	.loh AdrpLdr	Lloh2525, Lloh2526
	.loh AdrpAdrp	Lloh2523, Lloh2525
	.loh AdrpLdr	Lloh2523, Lloh2524
	.loh AdrpAdrp	Lloh2521, Lloh2523
	.loh AdrpLdr	Lloh2521, Lloh2522
	.loh AdrpAdrp	Lloh2519, Lloh2521
	.loh AdrpLdr	Lloh2519, Lloh2520
	.loh AdrpLdr	Lloh2527, Lloh2528
	.loh AdrpLdr	Lloh2529, Lloh2530
	.loh AdrpLdr	Lloh2531, Lloh2532
	.loh AdrpLdr	Lloh2533, Lloh2534
	.loh AdrpLdrGotLdr	Lloh2535, Lloh2536, Lloh2537
	.loh AdrpLdr	Lloh2540, Lloh2541
	.loh AdrpAdrp	Lloh2538, Lloh2540
	.loh AdrpLdr	Lloh2538, Lloh2539
	.loh AdrpAdd	Lloh2546, Lloh2547
	.loh AdrpLdr	Lloh2544, Lloh2545
	.loh AdrpAdrp	Lloh2542, Lloh2544
	.loh AdrpLdr	Lloh2542, Lloh2543
	.loh AdrpAdd	Lloh2548, Lloh2549
	.loh AdrpLdr	Lloh2556, Lloh2557
	.loh AdrpAdrp	Lloh2554, Lloh2556
	.loh AdrpLdr	Lloh2554, Lloh2555
	.loh AdrpAdrp	Lloh2552, Lloh2554
	.loh AdrpLdr	Lloh2552, Lloh2553
	.loh AdrpAdrp	Lloh2550, Lloh2552
	.loh AdrpLdr	Lloh2550, Lloh2551
	.loh AdrpLdr	Lloh2558, Lloh2559
	.loh AdrpLdr	Lloh2560, Lloh2561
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
	.uleb128 Ltmp2107-Lfunc_begin41         ;   Call between Lfunc_begin41 and Ltmp2107
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2107-Lfunc_begin41         ; >> Call Site 2 <<
	.uleb128 Ltmp2120-Ltmp2107              ;   Call between Ltmp2107 and Ltmp2120
	.uleb128 Ltmp2353-Lfunc_begin41         ;     jumps to Ltmp2353
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2136-Lfunc_begin41         ; >> Call Site 3 <<
	.uleb128 Ltmp2137-Ltmp2136              ;   Call between Ltmp2136 and Ltmp2137
	.uleb128 Ltmp2138-Lfunc_begin41         ;     jumps to Ltmp2138
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2241-Lfunc_begin41         ; >> Call Site 4 <<
	.uleb128 Ltmp2242-Ltmp2241              ;   Call between Ltmp2241 and Ltmp2242
	.uleb128 Ltmp2243-Lfunc_begin41         ;     jumps to Ltmp2243
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2244-Lfunc_begin41         ; >> Call Site 5 <<
	.uleb128 Ltmp2247-Ltmp2244              ;   Call between Ltmp2244 and Ltmp2247
	.uleb128 Ltmp2248-Lfunc_begin41         ;     jumps to Ltmp2248
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2249-Lfunc_begin41         ; >> Call Site 6 <<
	.uleb128 Ltmp2252-Ltmp2249              ;   Call between Ltmp2249 and Ltmp2252
	.uleb128 Ltmp2253-Lfunc_begin41         ;     jumps to Ltmp2253
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2254-Lfunc_begin41         ; >> Call Site 7 <<
	.uleb128 Ltmp2259-Ltmp2254              ;   Call between Ltmp2254 and Ltmp2259
	.uleb128 Ltmp2270-Lfunc_begin41         ;     jumps to Ltmp2270
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2260-Lfunc_begin41         ; >> Call Site 8 <<
	.uleb128 Ltmp2261-Ltmp2260              ;   Call between Ltmp2260 and Ltmp2261
	.uleb128 Ltmp2353-Lfunc_begin41         ;     jumps to Ltmp2353
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2262-Lfunc_begin41         ; >> Call Site 9 <<
	.uleb128 Ltmp2269-Ltmp2262              ;   Call between Ltmp2262 and Ltmp2269
	.uleb128 Ltmp2270-Lfunc_begin41         ;     jumps to Ltmp2270
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2271-Lfunc_begin41         ; >> Call Site 10 <<
	.uleb128 Ltmp2280-Ltmp2271              ;   Call between Ltmp2271 and Ltmp2280
	.uleb128 Ltmp2293-Lfunc_begin41         ;     jumps to Ltmp2293
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2281-Lfunc_begin41         ; >> Call Site 11 <<
	.uleb128 Ltmp2282-Ltmp2281              ;   Call between Ltmp2281 and Ltmp2282
	.uleb128 Ltmp2353-Lfunc_begin41         ;     jumps to Ltmp2353
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2283-Lfunc_begin41         ; >> Call Site 12 <<
	.uleb128 Ltmp2292-Ltmp2283              ;   Call between Ltmp2283 and Ltmp2292
	.uleb128 Ltmp2293-Lfunc_begin41         ;     jumps to Ltmp2293
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2294-Lfunc_begin41         ; >> Call Site 13 <<
	.uleb128 Ltmp2297-Ltmp2294              ;   Call between Ltmp2294 and Ltmp2297
	.uleb128 Ltmp2318-Lfunc_begin41         ;     jumps to Ltmp2318
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2298-Lfunc_begin41         ; >> Call Site 14 <<
	.uleb128 Ltmp2299-Ltmp2298              ;   Call between Ltmp2298 and Ltmp2299
	.uleb128 Ltmp2353-Lfunc_begin41         ;     jumps to Ltmp2353
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2300-Lfunc_begin41         ; >> Call Site 15 <<
	.uleb128 Ltmp2303-Ltmp2300              ;   Call between Ltmp2300 and Ltmp2303
	.uleb128 Ltmp2318-Lfunc_begin41         ;     jumps to Ltmp2318
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2304-Lfunc_begin41         ; >> Call Site 16 <<
	.uleb128 Ltmp2305-Ltmp2304              ;   Call between Ltmp2304 and Ltmp2305
	.uleb128 Ltmp2353-Lfunc_begin41         ;     jumps to Ltmp2353
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2306-Lfunc_begin41         ; >> Call Site 17 <<
	.uleb128 Ltmp2309-Ltmp2306              ;   Call between Ltmp2306 and Ltmp2309
	.uleb128 Ltmp2318-Lfunc_begin41         ;     jumps to Ltmp2318
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2310-Lfunc_begin41         ; >> Call Site 18 <<
	.uleb128 Ltmp2311-Ltmp2310              ;   Call between Ltmp2310 and Ltmp2311
	.uleb128 Ltmp2353-Lfunc_begin41         ;     jumps to Ltmp2353
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2312-Lfunc_begin41         ; >> Call Site 19 <<
	.uleb128 Ltmp2317-Ltmp2312              ;   Call between Ltmp2312 and Ltmp2317
	.uleb128 Ltmp2318-Lfunc_begin41         ;     jumps to Ltmp2318
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2345-Lfunc_begin41         ; >> Call Site 20 <<
	.uleb128 Ltmp2352-Ltmp2345              ;   Call between Ltmp2345 and Ltmp2352
	.uleb128 Ltmp2353-Lfunc_begin41         ;     jumps to Ltmp2353
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2352-Lfunc_begin41         ; >> Call Site 21 <<
	.uleb128 Ltmp2121-Ltmp2352              ;   Call between Ltmp2352 and Ltmp2121
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2121-Lfunc_begin41         ; >> Call Site 22 <<
	.uleb128 Ltmp2122-Ltmp2121              ;   Call between Ltmp2121 and Ltmp2122
	.uleb128 Ltmp2353-Lfunc_begin41         ;     jumps to Ltmp2353
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2123-Lfunc_begin41         ; >> Call Site 23 <<
	.uleb128 Ltmp2130-Ltmp2123              ;   Call between Ltmp2123 and Ltmp2130
	.uleb128 Ltmp2131-Lfunc_begin41         ;     jumps to Ltmp2131
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2132-Lfunc_begin41         ; >> Call Site 24 <<
	.uleb128 Ltmp2135-Ltmp2132              ;   Call between Ltmp2132 and Ltmp2135
	.uleb128 Ltmp2353-Lfunc_begin41         ;     jumps to Ltmp2353
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2135-Lfunc_begin41         ; >> Call Site 25 <<
	.uleb128 Ltmp2139-Ltmp2135              ;   Call between Ltmp2135 and Ltmp2139
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2139-Lfunc_begin41         ; >> Call Site 26 <<
	.uleb128 Ltmp2142-Ltmp2139              ;   Call between Ltmp2139 and Ltmp2142
	.uleb128 Ltmp2226-Lfunc_begin41         ;     jumps to Ltmp2226
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2143-Lfunc_begin41         ; >> Call Site 27 <<
	.uleb128 Ltmp2144-Ltmp2143              ;   Call between Ltmp2143 and Ltmp2144
	.uleb128 Ltmp2145-Lfunc_begin41         ;     jumps to Ltmp2145
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2146-Lfunc_begin41         ; >> Call Site 28 <<
	.uleb128 Ltmp2147-Ltmp2146              ;   Call between Ltmp2146 and Ltmp2147
	.uleb128 Ltmp2148-Lfunc_begin41         ;     jumps to Ltmp2148
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2149-Lfunc_begin41         ; >> Call Site 29 <<
	.uleb128 Ltmp2150-Ltmp2149              ;   Call between Ltmp2149 and Ltmp2150
	.uleb128 Ltmp2151-Lfunc_begin41         ;     jumps to Ltmp2151
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2152-Lfunc_begin41         ; >> Call Site 30 <<
	.uleb128 Ltmp2171-Ltmp2152              ;   Call between Ltmp2152 and Ltmp2171
	.uleb128 Ltmp2214-Lfunc_begin41         ;     jumps to Ltmp2214
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2172-Lfunc_begin41         ; >> Call Site 31 <<
	.uleb128 Ltmp2173-Ltmp2172              ;   Call between Ltmp2172 and Ltmp2173
	.uleb128 Ltmp2180-Lfunc_begin41         ;     jumps to Ltmp2180
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2174-Lfunc_begin41         ; >> Call Site 32 <<
	.uleb128 Ltmp2175-Ltmp2174              ;   Call between Ltmp2174 and Ltmp2175
	.uleb128 Ltmp2353-Lfunc_begin41         ;     jumps to Ltmp2353
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2176-Lfunc_begin41         ; >> Call Site 33 <<
	.uleb128 Ltmp2179-Ltmp2176              ;   Call between Ltmp2176 and Ltmp2179
	.uleb128 Ltmp2180-Lfunc_begin41         ;     jumps to Ltmp2180
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2179-Lfunc_begin41         ; >> Call Site 34 <<
	.uleb128 Ltmp2183-Ltmp2179              ;   Call between Ltmp2179 and Ltmp2183
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2183-Lfunc_begin41         ; >> Call Site 35 <<
	.uleb128 Ltmp2184-Ltmp2183              ;   Call between Ltmp2183 and Ltmp2184
	.uleb128 Ltmp2353-Lfunc_begin41         ;     jumps to Ltmp2353
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2185-Lfunc_begin41         ; >> Call Site 36 <<
	.uleb128 Ltmp2202-Ltmp2185              ;   Call between Ltmp2185 and Ltmp2202
	.uleb128 Ltmp2203-Lfunc_begin41         ;     jumps to Ltmp2203
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2204-Lfunc_begin41         ; >> Call Site 37 <<
	.uleb128 Ltmp2220-Ltmp2204              ;   Call between Ltmp2204 and Ltmp2220
	.uleb128 Ltmp2353-Lfunc_begin41         ;     jumps to Ltmp2353
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2181-Lfunc_begin41         ; >> Call Site 38 <<
	.uleb128 Ltmp2182-Ltmp2181              ;   Call between Ltmp2181 and Ltmp2182
	.uleb128 Ltmp2203-Lfunc_begin41         ;     jumps to Ltmp2203
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2221-Lfunc_begin41         ; >> Call Site 39 <<
	.uleb128 Ltmp2222-Ltmp2221              ;   Call between Ltmp2221 and Ltmp2222
	.uleb128 Ltmp2223-Lfunc_begin41         ;     jumps to Ltmp2223
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2230-Lfunc_begin41         ; >> Call Site 40 <<
	.uleb128 Ltmp2237-Ltmp2230              ;   Call between Ltmp2230 and Ltmp2237
	.uleb128 Ltmp2238-Lfunc_begin41         ;     jumps to Ltmp2238
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2239-Lfunc_begin41         ; >> Call Site 41 <<
	.uleb128 Ltmp2240-Ltmp2239              ;   Call between Ltmp2239 and Ltmp2240
	.uleb128 Ltmp2353-Lfunc_begin41         ;     jumps to Ltmp2353
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2224-Lfunc_begin41         ; >> Call Site 42 <<
	.uleb128 Ltmp2225-Ltmp2224              ;   Call between Ltmp2224 and Ltmp2225
	.uleb128 Ltmp2226-Lfunc_begin41         ;     jumps to Ltmp2226
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2227-Lfunc_begin41         ; >> Call Site 43 <<
	.uleb128 Ltmp2228-Ltmp2227              ;   Call between Ltmp2227 and Ltmp2228
	.uleb128 Ltmp2229-Lfunc_begin41         ;     jumps to Ltmp2229
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2228-Lfunc_begin41         ; >> Call Site 44 <<
	.uleb128 Ltmp2319-Ltmp2228              ;   Call between Ltmp2228 and Ltmp2319
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2319-Lfunc_begin41         ; >> Call Site 45 <<
	.uleb128 Ltmp2320-Ltmp2319              ;   Call between Ltmp2319 and Ltmp2320
	.uleb128 Ltmp2321-Lfunc_begin41         ;     jumps to Ltmp2321
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2322-Lfunc_begin41         ; >> Call Site 46 <<
	.uleb128 Ltmp2323-Ltmp2322              ;   Call between Ltmp2322 and Ltmp2323
	.uleb128 Ltmp2328-Lfunc_begin41         ;     jumps to Ltmp2328
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2324-Lfunc_begin41         ; >> Call Site 47 <<
	.uleb128 Ltmp2325-Ltmp2324              ;   Call between Ltmp2324 and Ltmp2325
	.uleb128 Ltmp2353-Lfunc_begin41         ;     jumps to Ltmp2353
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2326-Lfunc_begin41         ; >> Call Site 48 <<
	.uleb128 Ltmp2327-Ltmp2326              ;   Call between Ltmp2326 and Ltmp2327
	.uleb128 Ltmp2328-Lfunc_begin41         ;     jumps to Ltmp2328
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2329-Lfunc_begin41         ; >> Call Site 49 <<
	.uleb128 Ltmp2330-Ltmp2329              ;   Call between Ltmp2329 and Ltmp2330
	.uleb128 Ltmp2331-Lfunc_begin41         ;     jumps to Ltmp2331
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2334-Lfunc_begin41         ; >> Call Site 50 <<
	.uleb128 Ltmp2341-Ltmp2334              ;   Call between Ltmp2334 and Ltmp2341
	.uleb128 Ltmp2342-Lfunc_begin41         ;     jumps to Ltmp2342
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2343-Lfunc_begin41         ; >> Call Site 51 <<
	.uleb128 Ltmp2344-Ltmp2343              ;   Call between Ltmp2343 and Ltmp2344
	.uleb128 Ltmp2353-Lfunc_begin41         ;     jumps to Ltmp2353
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2344-Lfunc_begin41         ; >> Call Site 52 <<
	.uleb128 Ltmp2332-Ltmp2344              ;   Call between Ltmp2344 and Ltmp2332
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2332-Lfunc_begin41         ; >> Call Site 53 <<
	.uleb128 Ltmp2333-Ltmp2332              ;   Call between Ltmp2332 and Ltmp2333
	.uleb128 Ltmp2353-Lfunc_begin41         ;     jumps to Ltmp2353
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2333-Lfunc_begin41         ; >> Call Site 54 <<
	.uleb128 Lfunc_end41-Ltmp2333           ;   Call between Ltmp2333 and Lfunc_end41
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
Ltmp2703:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2703
Lttbase41:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tg_sync_record_badge
lCPI58_0:
	.quad	0x407a400000000000              ; double 420
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_tg_sync_record_badge:                  ; @tg_sync_record_badge
Lfunc_begin42:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception42
; %bb.0:
	pacibsp
	sub	sp, sp, #96
	stp	d9, d8, [sp, #16]               ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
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
Lloh2562:
	adrp	x8, _gWin@PAGE
Lloh2563:
	ldr	x8, [x8, _gWin@PAGEOFF]
	adrp	x21, _gRoot@PAGE
	ldr	x9, [x21, _gRoot@PAGEOFF]
	adrp	x20, _gRecordBadge@PAGE
	ldr	x10, [x20, _gRecordBadge@PAGEOFF]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	ccmp	x10, #0, #4, ne
	b.eq	LBB58_17
; %bb.1:
Lloh2564:
	adrp	x19, _gLock@PAGE
Lloh2565:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh2566:
	adrp	x8, _gState@PAGE+2376
Lloh2567:
	add	x8, x8, _gState@PAGEOFF+2376
	ldrb	w23, [x8, #4]
	ldr	w24, [x8]
	ldr	d8, [x8, #24]
	ldrb	w22, [x8, #219]
	mov	x0, x19
	bl	_pthread_mutex_unlock
	cmp	w23, #1
	ccmp	w24, #2, #0, eq
	b.ne	LBB58_14
; %bb.2:
	tbnz	w22, #0, LBB58_14
; %bb.3:
	adrp	x8, _gWindowShown@PAGE
	ldrb	w8, [x8, _gWindowShown@PAGEOFF]
	tbz	w8, #0, LBB58_14
; %bb.4:
Ltmp2359:
	bl	_CACurrentMediaTime
Ltmp2360:
; %bb.5:
	fsub	d0, d8, d0
	fcvtps	w8, d0
	bic	w8, w8, w8, asr #31
Lloh2568:
	adrp	x9, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2569:
	ldr	x0, [x9, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2570:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh2571:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp2361:
	str	x8, [sp]
Lloh2572:
	adrp	x2, l__unnamed_cfstring_.810@PAGE
Lloh2573:
	add	x2, x2, l__unnamed_cfstring_.810@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2362:
; %bb.6:
	mov	x19, x0
	ldr	x0, [x20, _gRecordBadge@PAGEOFF]
Lloh2574:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.707@PAGE
Lloh2575:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.707@PAGEOFF]
Ltmp2363:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp2364:
; %bb.7:
	mov	x0, x19
	bl	_objc_release
	ldr	x0, [x21, _gRoot@PAGEOFF]
Lloh2576:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh2577:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp2366:
	bl	_objc_msgSend
Ltmp2367:
; %bb.8:
	fminnm	d0, d2, d3
Lloh2578:
	adrp	x8, _gBounds@PAGE+16
Lloh2579:
	ldr	d1, [x8, _gBounds@PAGEOFF+16]
	fmov	d3, #1.00000000
	fcmp	d0, d3
	fcsel	d8, d1, d2, ls
	ldr	x0, [x21, _gRoot@PAGEOFF]
Lloh2580:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.812@PAGE
Lloh2581:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.812@PAGEOFF]
Ltmp2369:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp2370:
; %bb.9:
	fmov	d1, #28.00000000
	fcmp	d0, #0.0
	b.le	LBB58_12
; %bb.10:
	ldr	x0, [x21, _gRoot@PAGEOFF]
Ltmp2372:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp2373:
; %bb.11:
	fmov	d1, #6.00000000
	fadd	d1, d0, d1
LBB58_12:
	fmov	d0, #-24.00000000
	fadd	d0, d8, d0
	mov	x8, #4641240890982006784        ; =0x4069000000000000
	fmov	d2, x8
	fmaxnm	d0, d0, d2
Lloh2582:
	adrp	x8, lCPI58_0@PAGE
Lloh2583:
	ldr	d2, [x8, lCPI58_0@PAGEOFF]
	fminnm	d2, d0, d2
	fsub	d0, d8, d2
	fmov	d3, #0.50000000
	fmul	d0, d0, d3
	ldr	x0, [x20, _gRecordBadge@PAGEOFF]
Lloh2584:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.786@PAGE
Lloh2585:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.786@PAGEOFF]
Ltmp2375:
	mov	x8, #4629700416936869888        ; =0x4040000000000000
	fmov	d3, x8
	bl	_objc_msgSend
Ltmp2376:
; %bb.13:
	ldr	x0, [x20, _gRecordBadge@PAGEOFF]
Lloh2586:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.666@PAGE
Lloh2587:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.666@PAGEOFF]
Ltmp2377:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2378:
	b	LBB58_17
LBB58_14:
	ldr	x0, [x20, _gRecordBadge@PAGEOFF]
Lloh2588:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.370@PAGE
Lloh2589:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
Ltmp2354:
	bl	_objc_msgSend
Ltmp2355:
; %bb.15:
	tbnz	w0, #0, LBB58_17
; %bb.16:
	ldr	x0, [x20, _gRecordBadge@PAGEOFF]
Lloh2590:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.666@PAGE
Lloh2591:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.666@PAGEOFF]
Ltmp2356:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2357:
LBB58_17:
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #96
	retab
LBB58_18:
Ltmp2374:
	b	LBB58_20
LBB58_19:
Ltmp2371:
LBB58_20:
	cmp	w1, #1
	b.ne	LBB58_26
; %bb.21:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	fmov	d1, #28.00000000
	b	LBB58_12
LBB58_22:
Ltmp2368:
	b	LBB58_26
LBB58_23:
Ltmp2358:
	b	LBB58_26
LBB58_24:
Ltmp2379:
	b	LBB58_26
LBB58_25:
Ltmp2365:
LBB58_26:
	cmp	w1, #1
	b.ne	LBB58_28
; %bb.27:
	bl	_objc_begin_catch
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #96
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2704
	brk	#0xc471
Ltmp2704:
	b	_objc_end_catch
LBB58_28:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh2562, Lloh2563
	.loh AdrpAdd	Lloh2566, Lloh2567
	.loh AdrpAdd	Lloh2564, Lloh2565
	.loh AdrpAdd	Lloh2572, Lloh2573
	.loh AdrpLdr	Lloh2570, Lloh2571
	.loh AdrpAdrp	Lloh2568, Lloh2570
	.loh AdrpLdr	Lloh2568, Lloh2569
	.loh AdrpLdr	Lloh2574, Lloh2575
	.loh AdrpLdr	Lloh2576, Lloh2577
	.loh AdrpLdr	Lloh2580, Lloh2581
	.loh AdrpAdrp	Lloh2578, Lloh2580
	.loh AdrpLdr	Lloh2578, Lloh2579
	.loh AdrpLdr	Lloh2584, Lloh2585
	.loh AdrpAdrp	Lloh2582, Lloh2584
	.loh AdrpLdr	Lloh2582, Lloh2583
	.loh AdrpLdr	Lloh2586, Lloh2587
	.loh AdrpLdr	Lloh2588, Lloh2589
	.loh AdrpLdr	Lloh2590, Lloh2591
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
	.uleb128 Lfunc_begin42-Lfunc_begin42    ; >> Call Site 1 <<
	.uleb128 Ltmp2359-Lfunc_begin42         ;   Call between Lfunc_begin42 and Ltmp2359
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2359-Lfunc_begin42         ; >> Call Site 2 <<
	.uleb128 Ltmp2364-Ltmp2359              ;   Call between Ltmp2359 and Ltmp2364
	.uleb128 Ltmp2365-Lfunc_begin42         ;     jumps to Ltmp2365
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2364-Lfunc_begin42         ; >> Call Site 3 <<
	.uleb128 Ltmp2366-Ltmp2364              ;   Call between Ltmp2364 and Ltmp2366
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2366-Lfunc_begin42         ; >> Call Site 4 <<
	.uleb128 Ltmp2367-Ltmp2366              ;   Call between Ltmp2366 and Ltmp2367
	.uleb128 Ltmp2368-Lfunc_begin42         ;     jumps to Ltmp2368
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2369-Lfunc_begin42         ; >> Call Site 5 <<
	.uleb128 Ltmp2370-Ltmp2369              ;   Call between Ltmp2369 and Ltmp2370
	.uleb128 Ltmp2371-Lfunc_begin42         ;     jumps to Ltmp2371
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2372-Lfunc_begin42         ; >> Call Site 6 <<
	.uleb128 Ltmp2373-Ltmp2372              ;   Call between Ltmp2372 and Ltmp2373
	.uleb128 Ltmp2374-Lfunc_begin42         ;     jumps to Ltmp2374
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2375-Lfunc_begin42         ; >> Call Site 7 <<
	.uleb128 Ltmp2378-Ltmp2375              ;   Call between Ltmp2375 and Ltmp2378
	.uleb128 Ltmp2379-Lfunc_begin42         ;     jumps to Ltmp2379
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2354-Lfunc_begin42         ; >> Call Site 8 <<
	.uleb128 Ltmp2357-Ltmp2354              ;   Call between Ltmp2354 and Ltmp2357
	.uleb128 Ltmp2358-Lfunc_begin42         ;     jumps to Ltmp2358
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2357-Lfunc_begin42         ; >> Call Site 9 <<
	.uleb128 Lfunc_end42-Ltmp2357           ;   Call between Ltmp2357 and Lfunc_end42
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
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2705:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2705
Lttbase42:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __tg_start_timer_block_invoke
___tg_start_timer_block_invoke:         ; @__tg_start_timer_block_invoke
Lfunc_begin43:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception43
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
	b.ne	LBB59_24
; %bb.1:
Lloh2592:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh2593:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh2594:
	ldr	w8, [x8]
Lloh2595:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh2596:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh2597:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB59_6
; %bb.2:
Ltmp2408:
Lloh2598:
	adrp	x0, _gLock@PAGE
Lloh2599:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp2409:
; %bb.3:
Lloh2600:
	adrp	x8, _gState@PAGE+2376
Lloh2601:
	add	x8, x8, _gState@PAGEOFF+2376
	str	wzr, [x8]
	strb	wzr, [x8, #4]
Ltmp2410:
Lloh2602:
	adrp	x0, _gLock@PAGE
Lloh2603:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp2411:
; %bb.4:
Ltmp2412:
	bl	_tg_forget_window
Ltmp2413:
; %bb.5:
	adrp	x8, _gAppliedSBpid@PAGE
	str	xzr, [x8, _gAppliedSBpid@PAGEOFF]
	b	LBB59_24
LBB59_6:
Lloh2604:
	adrp	x8, _gAppliedSBpid@PAGE
Lloh2605:
	ldr	x8, [x8, _gAppliedSBpid@PAGEOFF]
Lloh2606:
	adrp	x9, _g_inj_sbpid@GOTPAGE
Lloh2607:
	ldr	x9, [x9, _g_inj_sbpid@GOTPAGEOFF]
Lloh2608:
	ldr	x9, [x9]
	cmp	x8, x9
	b.ne	LBB59_22
; %bb.7:
Ltmp2384:
	bl	_tg_check_failures
Ltmp2385:
; %bb.8:
Ltmp2386:
Lloh2609:
	adrp	x0, _gLock@PAGE
Lloh2610:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp2387:
; %bb.9:
Lloh2611:
	adrp	x8, _gState@PAGE+2376
Lloh2612:
	add	x8, x8, _gState@PAGEOFF+2376
	ldrb	w19, [x8, #4]
	ldr	d8, [x8, #24]
	ldrb	w20, [x8, #219]
	ldr	w21, [x8]
Ltmp2388:
Lloh2613:
	adrp	x0, _gLock@PAGE
Lloh2614:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp2389:
; %bb.10:
Ltmp2390:
	bl	_tg_sync_record_badge
Ltmp2391:
; %bb.11:
	cmp	w21, #0
	cset	w8, ne
	cbnz	w20, LBB59_24
; %bb.12:
	orr	w8, w8, w19
	tbz	w8, #0, LBB59_24
; %bb.13:
Ltmp2392:
	bl	_tg_refresh_geometry
Ltmp2393:
; %bb.14:
	cmp	w0, #1
	b.lt	LBB59_16
; %bb.15:
Ltmp2394:
	bl	_tg_schedule_rings
Ltmp2395:
LBB59_16:
	cbz	w19, LBB59_24
; %bb.17:
Ltmp2397:
	bl	_CACurrentMediaTime
Ltmp2398:
; %bb.18:
	fmov	d1, #0.25000000
	fadd	d1, d8, d1
	fcmp	d0, d1
	b.lt	LBB59_24
; %bb.19:
	adrp	x8, _gPrimitiveRecording@PAGE
	ldrb	w8, [x8, _gPrimitiveRecording@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB59_25
; %bb.20:
Ltmp2403:
Lloh2615:
	adrp	x0, l__unnamed_cfstring_.820@PAGE
Lloh2616:
	add	x0, x0, l__unnamed_cfstring_.820@PAGEOFF
	bl	_rl_log
Ltmp2404:
; %bb.21:
Ltmp2405:
	bl	_touchguard_primitive_stop_recording
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp2406:
	b	LBB59_24
LBB59_22:
Ltmp2380:
	bl	_tg_drop_stale_window_if_needed
Ltmp2381:
; %bb.23:
Ltmp2382:
	mov	w0, #1                          ; =0x1
	bl	_tg_apply_state
Ltmp2383:
LBB59_24:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #80
	retab
LBB59_25:
Ltmp2399:
Lloh2617:
	adrp	x0, l__unnamed_cfstring_.823@PAGE
Lloh2618:
	add	x0, x0, l__unnamed_cfstring_.823@PAGEOFF
	bl	_rl_log
Ltmp2400:
; %bb.26:
Ltmp2401:
	mov	w0, #1                          ; =0x1
	bl	_touchguard_stop_recording
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp2402:
	b	LBB59_24
LBB59_27:
Ltmp2407:
	b	LBB59_30
LBB59_28:
Ltmp2396:
	b	LBB59_30
LBB59_29:
Ltmp2414:
LBB59_30:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB59_35
; %bb.31:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2619:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2620:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2621:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh2622:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp2415:
	str	x19, [sp]
Lloh2623:
	adrp	x2, l__unnamed_cfstring_.826@PAGE
Lloh2624:
	add	x2, x2, l__unnamed_cfstring_.826@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2416:
; %bb.32:
Ltmp2417:
	mov	x20, x0
	bl	_tg_enter_failsafe
Ltmp2418:
; %bb.33:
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
	tbz	x16, #62, Ltmp2706
	brk	#0xc471
Ltmp2706:
	b	_objc_end_catch
LBB59_34:
Ltmp2419:
	mov	x19, x0
	bl	_objc_end_catch
LBB59_35:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh2595, Lloh2596, Lloh2597
	.loh AdrpLdrGotLdr	Lloh2592, Lloh2593, Lloh2594
	.loh AdrpAdd	Lloh2598, Lloh2599
	.loh AdrpAdd	Lloh2602, Lloh2603
	.loh AdrpAdd	Lloh2600, Lloh2601
	.loh AdrpLdrGotLdr	Lloh2606, Lloh2607, Lloh2608
	.loh AdrpLdr	Lloh2604, Lloh2605
	.loh AdrpAdd	Lloh2609, Lloh2610
	.loh AdrpAdd	Lloh2613, Lloh2614
	.loh AdrpAdd	Lloh2611, Lloh2612
	.loh AdrpAdd	Lloh2615, Lloh2616
	.loh AdrpAdd	Lloh2617, Lloh2618
	.loh AdrpAdd	Lloh2623, Lloh2624
	.loh AdrpLdr	Lloh2621, Lloh2622
	.loh AdrpAdrp	Lloh2619, Lloh2621
	.loh AdrpLdr	Lloh2619, Lloh2620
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
	.uleb128 Ltmp2408-Lfunc_begin43         ; >> Call Site 1 <<
	.uleb128 Ltmp2385-Ltmp2408              ;   Call between Ltmp2408 and Ltmp2385
	.uleb128 Ltmp2414-Lfunc_begin43         ;     jumps to Ltmp2414
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp2386-Lfunc_begin43         ; >> Call Site 2 <<
	.uleb128 Ltmp2395-Ltmp2386              ;   Call between Ltmp2386 and Ltmp2395
	.uleb128 Ltmp2396-Lfunc_begin43         ;     jumps to Ltmp2396
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2397-Lfunc_begin43         ; >> Call Site 3 <<
	.uleb128 Ltmp2406-Ltmp2397              ;   Call between Ltmp2397 and Ltmp2406
	.uleb128 Ltmp2407-Lfunc_begin43         ;     jumps to Ltmp2407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2380-Lfunc_begin43         ; >> Call Site 4 <<
	.uleb128 Ltmp2383-Ltmp2380              ;   Call between Ltmp2380 and Ltmp2383
	.uleb128 Ltmp2414-Lfunc_begin43         ;     jumps to Ltmp2414
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp2399-Lfunc_begin43         ; >> Call Site 5 <<
	.uleb128 Ltmp2402-Ltmp2399              ;   Call between Ltmp2399 and Ltmp2402
	.uleb128 Ltmp2407-Lfunc_begin43         ;     jumps to Ltmp2407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2402-Lfunc_begin43         ; >> Call Site 6 <<
	.uleb128 Ltmp2415-Ltmp2402              ;   Call between Ltmp2402 and Ltmp2415
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2415-Lfunc_begin43         ; >> Call Site 7 <<
	.uleb128 Ltmp2418-Ltmp2415              ;   Call between Ltmp2415 and Ltmp2418
	.uleb128 Ltmp2419-Lfunc_begin43         ;     jumps to Ltmp2419
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2418-Lfunc_begin43         ; >> Call Site 8 <<
	.uleb128 Lfunc_end43-Ltmp2418           ;   Call between Ltmp2418 and Lfunc_end43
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
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2707:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2707
Lttbase43:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __tg_schedule_rings_block_invoke
___tg_schedule_rings_block_invoke:      ; @__tg_schedule_rings_block_invoke
Lfunc_begin44:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception44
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
Lloh2625:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2626:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2627:
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
Lloh2628:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh2629:
	adrp	x8, _gRoot@PAGE
Lloh2630:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cbz	x8, LBB60_70
; %bb.1:
Ltmp2420:
	bl	_tg_update_blockers_now
Ltmp2421:
LBB60_2:
Ltmp2428:
Lloh2631:
	adrp	x0, _gLock@PAGE
Lloh2632:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp2429:
; %bb.3:
Lloh2633:
	adrp	x8, _gState@PAGE+1576
Lloh2634:
	ldr	w20, [x8, _gState@PAGEOFF+1576]
	cmp	w20, #64
	mov	w8, #64                         ; =0x40
	csel	w19, w20, w8, lt
	cmp	w20, #0
	b.le	LBB60_5
; %bb.4:
	add	w8, w19, w19, lsl #1
	lsl	w2, w8, #3
Lloh2635:
	adrp	x1, _gState@PAGE+40
Lloh2636:
	add	x1, x1, _gState@PAGEOFF+40
	add	x0, sp, #304
	mov	w3, #1536                       ; =0x600
	bl	___memcpy_chk
LBB60_5:
Lloh2637:
	adrp	x8, _gState@PAGE+1
Lloh2638:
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
Ltmp2430:
Lloh2639:
	adrp	x0, _gLock@PAGE
Lloh2640:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp2431:
; %bb.6:
	adrp	x28, _gRingLayers@PAGE
	ldr	x8, [x28, _gRingLayers@PAGEOFF]
	cbnz	x8, LBB60_9
; %bb.7:
Lloh2641:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGE
Lloh2642:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.335@PAGEOFF]
Lloh2643:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.337@PAGE
Lloh2644:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.337@PAGEOFF]
Ltmp2432:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2433:
; %bb.8:
	ldr	x8, [x28, _gRingLayers@PAGEOFF]
	str	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp2435:
	mov	x0, x8
	bl	_objc_release
Ltmp2436:
LBB60_9:
Lloh2645:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.780@PAGE
Lloh2646:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.780@PAGEOFF]
Lloh2647:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.782@PAGE
Lloh2648:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.782@PAGEOFF]
	cbz	w20, LBB60_46
; %bb.10:
	adrp	x8, _gWindowShown@PAGE
	ldrb	w8, [x8, _gWindowShown@PAGEOFF]
	cbz	w8, LBB60_46
; %bb.11:
	tbz	w22, #0, LBB60_46
; %bb.12:
	adrp	x8, _gRingBroken@PAGE
	ldrb	w8, [x8, _gRingBroken@PAGEOFF]
	tbnz	w8, #0, LBB60_46
; %bb.13:
	cbz	w21, LBB60_46
; %bb.14:
Ltmp2437:
	bl	_objc_msgSend
Ltmp2438:
; %bb.15:
Lloh2649:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.780@PAGE
Lloh2650:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.780@PAGEOFF]
Lloh2651:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.784@PAGE
Lloh2652:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.784@PAGEOFF]
Ltmp2439:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2440:
; %bb.16:
Lloh2653:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh2654:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.756@PAGE
	cmp	w20, #1
	b.lt	LBB60_60
; %bb.17:
	mov	x22, #0                         ; =0x0
Lloh2655:
	adrp	x8, _gBounds@PAGE+16
Lloh2656:
	add	x8, x8, _gBounds@PAGEOFF+16
	fmov	d0, #1.00000000
	ldp	d2, d1, [x8]
	fcmp	d10, d0
	fcsel	d10, d10, d1, gt
Lloh2657:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.696@PAGE
Lloh2658:
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.696@PAGEOFF]
Lloh2659:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.786@PAGE
Lloh2660:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.786@PAGEOFF]
Lloh2661:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.779@PAGE
Lloh2662:
	ldr	x11, [x8, _OBJC_SELECTOR_REFERENCES_.779@PAGEOFF]
	fcmp	d11, d0
	fcsel	d11, d11, d2, gt
Lloh2663:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.351@PAGE
Lloh2664:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	stp	x8, x11, [sp, #16]              ; 16-byte Folded Spill
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.756@PAGEOFF]
	str	x8, [sp, #32]                   ; 8-byte Folded Spill
Lloh2665:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.789@PAGE
Lloh2666:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.789@PAGEOFF]
	stp	x8, x10, [sp, #88]              ; 16-byte Folded Spill
Lloh2667:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.791@PAGE
Lloh2668:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.791@PAGEOFF]
Lloh2669:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.793@PAGE
Lloh2670:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.793@PAGEOFF]
	stp	x8, x9, [sp, #72]               ; 16-byte Folded Spill
Lloh2671:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.775@PAGE
Lloh2672:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.775@PAGEOFF]
Lloh2673:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.777@PAGE
Lloh2674:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.777@PAGEOFF]
Lloh2675:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.795@PAGE
Lloh2676:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.795@PAGEOFF]
	stp	x8, x9, [sp, #56]               ; 16-byte Folded Spill
Lloh2677:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.797@PAGE
Lloh2678:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.797@PAGEOFF]
	str	x8, [sp, #48]                   ; 8-byte Folded Spill
Lloh2679:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.666@PAGE
	add	x9, sp, #304
	add	x23, x9, #16
Lloh2680:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.666@PAGEOFF]
LBB60_18:                               ; =>This Inner Loop Header: Depth=1
	ldp	d2, d3, [x23, #-16]
	str	d2, [sp, #176]
	str	d3, [sp, #112]
	ldr	w8, [sp, #108]                  ; 4-byte Folded Reload
	cmp	w8, #1
	b.ne	LBB60_20
; %bb.19:                               ;   in Loop: Header=BB60_18 Depth=1
Ltmp2442:
	add	x1, sp, #176
	add	x2, sp, #112
	ldr	w0, [sp, #44]                   ; 4-byte Folded Reload
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_tg_natural_to_logical
Ltmp2443:
LBB60_20:                               ;   in Loop: Header=BB60_18 Depth=1
	ldr	d12, [x23]
	ldr	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp2445:
	mov	x1, x21
	bl	_objc_msgSend
Ltmp2446:
; %bb.21:                               ;   in Loop: Header=BB60_18 Depth=1
	cmp	x22, x0
	b.hs	LBB60_24
; %bb.22:                               ;   in Loop: Header=BB60_18 Depth=1
	ldr	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp2459:
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2460:
; %bb.23:                               ;   in Loop: Header=BB60_18 Depth=1
	mov	x25, x0
	b	LBB60_30
LBB60_24:                               ;   in Loop: Header=BB60_18 Depth=1
Lloh2681:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.773@PAGE
Lloh2682:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.773@PAGEOFF]
Ltmp2447:
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2448:
; %bb.25:                               ;   in Loop: Header=BB60_18 Depth=1
Ltmp2449:
	mov	x25, x0
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x1, x24
	mov.16b	v2, v11
	mov.16b	v3, v10
	bl	_objc_msgSend
Ltmp2450:
; %bb.26:                               ;   in Loop: Header=BB60_18 Depth=1
Lloh2683:
	adrp	x8, _gRoot@PAGE
Lloh2684:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp2451:
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2452:
; %bb.27:                               ;   in Loop: Header=BB60_18 Depth=1
Ltmp2453:
	mov	x27, x0
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	x2, x25
	bl	_objc_msgSend
Ltmp2454:
; %bb.28:                               ;   in Loop: Header=BB60_18 Depth=1
Ltmp2455:
	mov	x0, x27
	bl	_objc_release
Ltmp2456:
; %bb.29:                               ;   in Loop: Header=BB60_18 Depth=1
	ldr	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp2457:
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	x2, x25
	bl	_objc_msgSend
Ltmp2458:
LBB60_30:                               ;   in Loop: Header=BB60_18 Depth=1
Ltmp2461:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x25
	mov	x1, x24
	mov.16b	v2, v11
	mov.16b	v3, v10
	bl	_objc_msgSend
Ltmp2462:
; %bb.31:                               ;   in Loop: Header=BB60_18 Depth=1
	ldr	d0, [sp, #176]
	fsub	d0, d0, d12
	ldr	d1, [sp, #112]
	fsub	d1, d1, d12
	fadd	d2, d12, d12
Lloh2685:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.787@PAGE
Lloh2686:
	ldr	x27, [x8, _OBJC_CLASSLIST_REFERENCES_$_.787@PAGEOFF]
Ltmp2464:
	fmov	d4, #1.00000000
	fmov	d5, #1.00000000
	mov.16b	v3, v2
	bl	_CGRectInset
Ltmp2465:
; %bb.32:                               ;   in Loop: Header=BB60_18 Depth=1
Ltmp2466:
	mov	x0, x27
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2467:
; %bb.33:                               ;   in Loop: Header=BB60_18 Depth=1
Ltmp2468:
	mov	x27, x0
	bl	_objc_retainAutorelease
Ltmp2469:
; %bb.34:                               ;   in Loop: Header=BB60_18 Depth=1
Ltmp2470:
	mov	x0, x27
	ldr	x1, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2471:
; %bb.35:                               ;   in Loop: Header=BB60_18 Depth=1
Ltmp2472:
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2473:
; %bb.36:                               ;   in Loop: Header=BB60_18 Depth=1
Lloh2687:
	adrp	x8, _gClearColor@PAGE
Lloh2688:
	ldr	x0, [x8, _gClearColor@PAGEOFF]
Ltmp2474:
	mov	x1, x26
	bl	_objc_msgSend
Ltmp2475:
; %bb.37:                               ;   in Loop: Header=BB60_18 Depth=1
Ltmp2476:
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2477:
; %bb.38:                               ;   in Loop: Header=BB60_18 Depth=1
Lloh2689:
	adrp	x8, _gRingColor@PAGE
Lloh2690:
	ldr	x0, [x8, _gRingColor@PAGEOFF]
Ltmp2478:
	mov	x1, x26
	bl	_objc_msgSend
Ltmp2479:
; %bb.39:                               ;   in Loop: Header=BB60_18 Depth=1
Ltmp2480:
	mov	x2, x0
	mov	x0, x25
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2481:
; %bb.40:                               ;   in Loop: Header=BB60_18 Depth=1
Ltmp2482:
	fmov	d0, #2.00000000
	mov	x0, x25
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp2483:
; %bb.41:                               ;   in Loop: Header=BB60_18 Depth=1
Ltmp2484:
	mov	x0, x25
	mov	x1, x20
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2485:
; %bb.42:                               ;   in Loop: Header=BB60_18 Depth=1
Ltmp2487:
	mov	x0, x27
	bl	_objc_release
Ltmp2488:
; %bb.43:                               ;   in Loop: Header=BB60_18 Depth=1
Ltmp2489:
	mov	x0, x25
	bl	_objc_release
Ltmp2490:
; %bb.44:                               ;   in Loop: Header=BB60_18 Depth=1
	add	x22, x22, #1
	add	x23, x23, #24
	cmp	x19, x22
	b.ne	LBB60_18
; %bb.45:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.756@PAGE
	b	LBB60_61
LBB60_46:
Ltmp2531:
	bl	_objc_msgSend
Ltmp2532:
; %bb.47:
Lloh2691:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.780@PAGE
Lloh2692:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.780@PAGEOFF]
Lloh2693:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.784@PAGE
Lloh2694:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.784@PAGEOFF]
Ltmp2533:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2534:
; %bb.48:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	ldr	x19, [x28, _gRingLayers@PAGEOFF]
	mov	x0, x19
	bl	_objc_retain
Lloh2695:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.502@PAGE
Lloh2696:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.502@PAGEOFF]
Ltmp2535:
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2536:
; %bb.49:
	mov	x21, x0
	cbz	x0, LBB60_58
; %bb.50:
	ldr	x8, [sp, #128]
	ldr	x23, [x8]
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.666@PAGE
LBB60_51:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB60_52 Depth 2
	mov	x25, #0                         ; =0x0
	ldr	x22, [x24, _OBJC_SELECTOR_REFERENCES_.666@PAGEOFF]
LBB60_52:                               ;   Parent Loop BB60_51 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	LBB60_54
; %bb.53:                               ;   in Loop: Header=BB60_52 Depth=2
Ltmp2538:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp2539:
LBB60_54:                               ;   in Loop: Header=BB60_52 Depth=2
	ldr	x8, [sp, #120]
	add	x8, x8, x25, lsl #3
	ldr	x0, [x8]
Ltmp2540:
	mov	x1, x22
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2541:
; %bb.55:                               ;   in Loop: Header=BB60_52 Depth=2
	add	x25, x25, #1
	cmp	x21, x25
	b.ne	LBB60_52
; %bb.56:                               ;   in Loop: Header=BB60_51 Depth=1
Ltmp2543:
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2544:
; %bb.57:                               ;   in Loop: Header=BB60_51 Depth=1
	mov	x21, x0
	cbnz	x0, LBB60_51
LBB60_58:
Ltmp2546:
	mov	x0, x19
	bl	_objc_release
Ltmp2547:
; %bb.59:
Lloh2697:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.780@PAGE
Lloh2698:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.780@PAGEOFF]
Lloh2699:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.799@PAGE
Lloh2700:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.799@PAGEOFF]
Ltmp2548:
	bl	_objc_msgSend
Ltmp2549:
	b	LBB60_70
LBB60_60:
	mov	x19, #0                         ; =0x0
LBB60_61:
	ldr	x20, [x9, _OBJC_SELECTOR_REFERENCES_.756@PAGEOFF]
Lloh2701:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.666@PAGE
Lloh2702:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.666@PAGEOFF]
LBB60_62:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp2491:
	mov	x1, x21
	bl	_objc_msgSend
Ltmp2492:
; %bb.63:                               ;   in Loop: Header=BB60_62 Depth=1
	cmp	x19, x0
	b.hs	LBB60_68
; %bb.64:                               ;   in Loop: Header=BB60_62 Depth=1
	ldr	x0, [x28, _gRingLayers@PAGEOFF]
Ltmp2499:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2500:
; %bb.65:                               ;   in Loop: Header=BB60_62 Depth=1
Ltmp2501:
	mov	x23, x0
	mov	x1, x22
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2502:
; %bb.66:                               ;   in Loop: Header=BB60_62 Depth=1
Ltmp2529:
	mov	x0, x23
	bl	_objc_release
Ltmp2530:
; %bb.67:                               ;   in Loop: Header=BB60_62 Depth=1
	add	x19, x19, #1
	b	LBB60_62
LBB60_68:
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.780@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.780@PAGEOFF]
Lloh2703:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.799@PAGE
Lloh2704:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.799@PAGEOFF]
Ltmp2493:
	bl	_objc_msgSend
Ltmp2494:
; %bb.69:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.780@PAGEOFF]
Lloh2705:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.801@PAGE
Lloh2706:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.801@PAGEOFF]
Ltmp2496:
	bl	_objc_msgSend
Ltmp2497:
LBB60_70:
	ldur	x8, [x29, #-144]
Lloh2707:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2708:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2709:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB60_72
; %bb.71:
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
LBB60_72:
	bl	___stack_chk_fail
LBB60_73:
Ltmp2498:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB60_87
	b	LBB60_123
LBB60_74:
Ltmp2495:
	b	LBB60_86
LBB60_75:
Ltmp2537:
	b	LBB60_121
LBB60_76:
Ltmp2441:
	b	LBB60_86
LBB60_77:
Ltmp2422:
	mov	x20, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
	cbz	w1, LBB60_133
; %bb.78:
	cmp	w1, #1
	b.ne	LBB60_125
; %bb.79:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2710:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2711:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2712:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh2713:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp2423:
	str	x19, [sp]
Lloh2714:
	adrp	x2, l__unnamed_cfstring_.748@PAGE
Lloh2715:
	add	x2, x2, l__unnamed_cfstring_.748@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2424:
; %bb.80:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp2425:
	str	x19, [sp]
Lloh2716:
	adrp	x0, l__unnamed_cfstring_.751@PAGE
Lloh2717:
	add	x0, x0, l__unnamed_cfstring_.751@PAGEOFF
	bl	_rl_log
Ltmp2426:
; %bb.81:
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB60_2
LBB60_82:
Ltmp2427:
	mov	x19, x1
	mov	x20, x0
	bl	_objc_end_catch
	mov	x1, x19
	b	LBB60_125
LBB60_83:
Ltmp2550:
	mov	x21, x1
	mov	x20, x0
	b	LBB60_122
LBB60_84:
Ltmp2434:
	mov	x20, x0
	cbnz	w1, LBB60_125
	b	LBB60_133
LBB60_85:
Ltmp2444:
LBB60_86:
	mov	x20, x0
LBB60_87:
	mov	x21, x1
	b	LBB60_93
LBB60_88:
Ltmp2545:
	b	LBB60_121
LBB60_89:
Ltmp2503:
	b	LBB60_92
LBB60_90:
Ltmp2463:
	b	LBB60_92
LBB60_91:
Ltmp2486:
LBB60_92:
	mov	x21, x1
	mov	x20, x0
LBB60_93:
	cmp	w21, #1
	b.ne	LBB60_124
; %bb.94:
	mov	w24, #1                         ; =0x1
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2718:
	adrp	x8, _gRingBroken@PAGE
	strb	w24, [x8, _gRingBroken@PAGEOFF]
Lloh2719:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2720:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2721:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh2722:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp2504:
	str	x19, [sp]
Lloh2723:
	adrp	x2, l__unnamed_cfstring_.837@PAGE
Lloh2724:
	add	x2, x2, l__unnamed_cfstring_.837@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2505:
; %bb.95:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
Ltmp2506:
	mov	x0, x8
	bl	_objc_release
Ltmp2507:
; %bb.96:
Ltmp2508:
	str	x19, [sp]
Lloh2725:
	adrp	x0, l__unnamed_cfstring_.840@PAGE
Lloh2726:
	add	x0, x0, l__unnamed_cfstring_.840@PAGEOFF
	bl	_rl_log
Ltmp2509:
; %bb.97:
Lloh2727:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.780@PAGE
Lloh2728:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.780@PAGEOFF]
Lloh2729:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.799@PAGE
Lloh2730:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.799@PAGEOFF]
Ltmp2511:
	bl	_objc_msgSend
Ltmp2512:
LBB60_98:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	ldr	x20, [x28, _gRingLayers@PAGEOFF]
	mov	x0, x20
	bl	_objc_retain
Lloh2731:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.502@PAGE
Lloh2732:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.502@PAGEOFF]
Ltmp2514:
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2515:
; %bb.99:
	mov	x22, x0
	cbz	x0, LBB60_108
; %bb.100:
	ldr	x8, [sp, #128]
	ldr	x25, [x8]
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.666@PAGE
LBB60_101:                              ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB60_102 Depth 2
	mov	x27, #0                         ; =0x0
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_.666@PAGEOFF]
LBB60_102:                              ;   Parent Loop BB60_101 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	LBB60_104
; %bb.103:                              ;   in Loop: Header=BB60_102 Depth=2
Ltmp2517:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp2518:
LBB60_104:                              ;   in Loop: Header=BB60_102 Depth=2
	ldr	x8, [sp, #120]
	add	x8, x8, x27, lsl #3
	ldr	x0, [x8]
Ltmp2519:
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2520:
; %bb.105:                              ;   in Loop: Header=BB60_102 Depth=2
	add	x27, x27, #1
	cmp	x22, x27
	b.ne	LBB60_102
; %bb.106:                              ;   in Loop: Header=BB60_101 Depth=1
Ltmp2522:
	add	x2, sp, #112
	add	x3, sp, #176
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2523:
; %bb.107:                              ;   in Loop: Header=BB60_101 Depth=1
	mov	x22, x0
	cbnz	x0, LBB60_101
LBB60_108:
Ltmp2525:
	mov	x0, x20
	bl	_objc_release
Ltmp2526:
LBB60_109:
Ltmp2527:
	mov	x0, x19
	bl	_objc_release
Ltmp2528:
	b	LBB60_130
LBB60_110:
Ltmp2516:
	b	LBB60_117
LBB60_111:
Ltmp2513:
	mov	x20, x0
	cmp	w1, w24
	b.ne	LBB60_114
; %bb.112:
	mov	x0, x20
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB60_98
LBB60_113:
Ltmp2510:
	mov	x20, x0
LBB60_114:
	mov	x21, x1
	b	LBB60_119
LBB60_115:
Ltmp2524:
	b	LBB60_117
LBB60_116:
Ltmp2521:
LBB60_117:
	mov	x20, x0
	mov	x21, x1
	cmp	w1, w24
	b.ne	LBB60_119
; %bb.118:
	mov	x0, x20
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB60_109
LBB60_119:
	bl	_objc_end_catch
	b	LBB60_124
LBB60_120:
Ltmp2542:
LBB60_121:
	mov	x20, x0
	mov	x21, x1
LBB60_122:
	cmp	w21, #1
	b.ne	LBB60_124
LBB60_123:
	mov	x0, x20
	bl	_objc_begin_catch
	b	LBB60_130
LBB60_124:
	mov	x1, x21
LBB60_125:
	cmp	w1, #1
	b.ne	LBB60_133
; %bb.126:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2733:
	adrp	x8, _gRingUpdatePending@PAGE
	strb	wzr, [x8, _gRingUpdatePending@PAGEOFF]
Lloh2734:
	adrp	x8, _gRingBroken@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gRingBroken@PAGEOFF]
Lloh2735:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2736:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2737:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh2738:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Ltmp2551:
	str	x19, [sp]
Lloh2739:
	adrp	x2, l__unnamed_cfstring_.831@PAGE
Lloh2740:
	add	x2, x2, l__unnamed_cfstring_.831@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2552:
; %bb.127:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
Ltmp2553:
	mov	x0, x8
	bl	_objc_release
Ltmp2554:
; %bb.128:
Ltmp2555:
	str	x19, [sp]
Lloh2741:
	adrp	x0, l__unnamed_cfstring_.834@PAGE
Lloh2742:
	add	x0, x0, l__unnamed_cfstring_.834@PAGEOFF
	bl	_rl_log
Ltmp2556:
; %bb.129:
Ltmp2558:
	mov	x0, x19
	bl	_objc_release
Ltmp2559:
LBB60_130:
	bl	_objc_end_catch
	b	LBB60_70
LBB60_131:
Ltmp2557:
	mov	x20, x0
	bl	_objc_end_catch
	b	LBB60_133
LBB60_132:
Ltmp2560:
	mov	x20, x0
LBB60_133:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh2629, Lloh2630
	.loh AdrpAdrp	Lloh2628, Lloh2629
	.loh AdrpLdrGotLdr	Lloh2625, Lloh2626, Lloh2627
	.loh AdrpAdd	Lloh2631, Lloh2632
	.loh AdrpLdr	Lloh2633, Lloh2634
	.loh AdrpAdd	Lloh2635, Lloh2636
	.loh AdrpAdd	Lloh2639, Lloh2640
	.loh AdrpAdd	Lloh2637, Lloh2638
	.loh AdrpLdr	Lloh2643, Lloh2644
	.loh AdrpAdrp	Lloh2641, Lloh2643
	.loh AdrpLdr	Lloh2641, Lloh2642
	.loh AdrpLdr	Lloh2647, Lloh2648
	.loh AdrpAdrp	Lloh2645, Lloh2647
	.loh AdrpLdr	Lloh2645, Lloh2646
	.loh AdrpLdr	Lloh2651, Lloh2652
	.loh AdrpAdrp	Lloh2649, Lloh2651
	.loh AdrpLdr	Lloh2649, Lloh2650
	.loh AdrpLdr	Lloh2653, Lloh2654
	.loh AdrpLdr	Lloh2679, Lloh2680
	.loh AdrpLdr	Lloh2677, Lloh2678
	.loh AdrpLdr	Lloh2675, Lloh2676
	.loh AdrpAdrp	Lloh2673, Lloh2675
	.loh AdrpLdr	Lloh2673, Lloh2674
	.loh AdrpAdrp	Lloh2671, Lloh2673
	.loh AdrpLdr	Lloh2671, Lloh2672
	.loh AdrpLdr	Lloh2669, Lloh2670
	.loh AdrpAdrp	Lloh2667, Lloh2669
	.loh AdrpLdr	Lloh2667, Lloh2668
	.loh AdrpLdr	Lloh2665, Lloh2666
	.loh AdrpLdr	Lloh2663, Lloh2664
	.loh AdrpAdrp	Lloh2661, Lloh2663
	.loh AdrpLdr	Lloh2661, Lloh2662
	.loh AdrpAdrp	Lloh2659, Lloh2661
	.loh AdrpLdr	Lloh2659, Lloh2660
	.loh AdrpAdrp	Lloh2657, Lloh2659
	.loh AdrpLdr	Lloh2657, Lloh2658
	.loh AdrpAdd	Lloh2655, Lloh2656
	.loh AdrpLdr	Lloh2681, Lloh2682
	.loh AdrpLdr	Lloh2683, Lloh2684
	.loh AdrpLdr	Lloh2685, Lloh2686
	.loh AdrpLdr	Lloh2687, Lloh2688
	.loh AdrpLdr	Lloh2689, Lloh2690
	.loh AdrpLdr	Lloh2693, Lloh2694
	.loh AdrpAdrp	Lloh2691, Lloh2693
	.loh AdrpLdr	Lloh2691, Lloh2692
	.loh AdrpLdr	Lloh2695, Lloh2696
	.loh AdrpLdr	Lloh2699, Lloh2700
	.loh AdrpAdrp	Lloh2697, Lloh2699
	.loh AdrpLdr	Lloh2697, Lloh2698
	.loh AdrpLdr	Lloh2701, Lloh2702
	.loh AdrpLdr	Lloh2703, Lloh2704
	.loh AdrpLdr	Lloh2705, Lloh2706
	.loh AdrpLdrGotLdr	Lloh2707, Lloh2708, Lloh2709
	.loh AdrpAdd	Lloh2714, Lloh2715
	.loh AdrpLdr	Lloh2712, Lloh2713
	.loh AdrpAdrp	Lloh2710, Lloh2712
	.loh AdrpLdr	Lloh2710, Lloh2711
	.loh AdrpAdd	Lloh2716, Lloh2717
	.loh AdrpAdd	Lloh2723, Lloh2724
	.loh AdrpLdr	Lloh2721, Lloh2722
	.loh AdrpAdrp	Lloh2719, Lloh2721
	.loh AdrpLdr	Lloh2719, Lloh2720
	.loh AdrpAdrp	Lloh2718, Lloh2719
	.loh AdrpAdd	Lloh2725, Lloh2726
	.loh AdrpLdr	Lloh2729, Lloh2730
	.loh AdrpAdrp	Lloh2727, Lloh2729
	.loh AdrpLdr	Lloh2727, Lloh2728
	.loh AdrpLdr	Lloh2731, Lloh2732
	.loh AdrpAdd	Lloh2739, Lloh2740
	.loh AdrpLdr	Lloh2737, Lloh2738
	.loh AdrpAdrp	Lloh2735, Lloh2737
	.loh AdrpLdr	Lloh2735, Lloh2736
	.loh AdrpAdrp	Lloh2734, Lloh2735
	.loh AdrpAdrp	Lloh2733, Lloh2734
	.loh AdrpAdd	Lloh2741, Lloh2742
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
	.uleb128 Ltmp2420-Lfunc_begin44         ; >> Call Site 1 <<
	.uleb128 Ltmp2421-Ltmp2420              ;   Call between Ltmp2420 and Ltmp2421
	.uleb128 Ltmp2422-Lfunc_begin44         ;     jumps to Ltmp2422
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2428-Lfunc_begin44         ; >> Call Site 2 <<
	.uleb128 Ltmp2433-Ltmp2428              ;   Call between Ltmp2428 and Ltmp2433
	.uleb128 Ltmp2434-Lfunc_begin44         ;     jumps to Ltmp2434
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2435-Lfunc_begin44         ; >> Call Site 3 <<
	.uleb128 Ltmp2436-Ltmp2435              ;   Call between Ltmp2435 and Ltmp2436
	.uleb128 Ltmp2560-Lfunc_begin44         ;     jumps to Ltmp2560
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2437-Lfunc_begin44         ; >> Call Site 4 <<
	.uleb128 Ltmp2440-Ltmp2437              ;   Call between Ltmp2437 and Ltmp2440
	.uleb128 Ltmp2441-Lfunc_begin44         ;     jumps to Ltmp2441
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2442-Lfunc_begin44         ; >> Call Site 5 <<
	.uleb128 Ltmp2443-Ltmp2442              ;   Call between Ltmp2442 and Ltmp2443
	.uleb128 Ltmp2444-Lfunc_begin44         ;     jumps to Ltmp2444
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2445-Lfunc_begin44         ; >> Call Site 6 <<
	.uleb128 Ltmp2454-Ltmp2445              ;   Call between Ltmp2445 and Ltmp2454
	.uleb128 Ltmp2463-Lfunc_begin44         ;     jumps to Ltmp2463
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2455-Lfunc_begin44         ; >> Call Site 7 <<
	.uleb128 Ltmp2456-Ltmp2455              ;   Call between Ltmp2455 and Ltmp2456
	.uleb128 Ltmp2560-Lfunc_begin44         ;     jumps to Ltmp2560
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2457-Lfunc_begin44         ; >> Call Site 8 <<
	.uleb128 Ltmp2462-Ltmp2457              ;   Call between Ltmp2457 and Ltmp2462
	.uleb128 Ltmp2463-Lfunc_begin44         ;     jumps to Ltmp2463
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2464-Lfunc_begin44         ; >> Call Site 9 <<
	.uleb128 Ltmp2467-Ltmp2464              ;   Call between Ltmp2464 and Ltmp2467
	.uleb128 Ltmp2486-Lfunc_begin44         ;     jumps to Ltmp2486
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2468-Lfunc_begin44         ; >> Call Site 10 <<
	.uleb128 Ltmp2469-Ltmp2468              ;   Call between Ltmp2468 and Ltmp2469
	.uleb128 Ltmp2560-Lfunc_begin44         ;     jumps to Ltmp2560
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2470-Lfunc_begin44         ; >> Call Site 11 <<
	.uleb128 Ltmp2485-Ltmp2470              ;   Call between Ltmp2470 and Ltmp2485
	.uleb128 Ltmp2486-Lfunc_begin44         ;     jumps to Ltmp2486
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2487-Lfunc_begin44         ; >> Call Site 12 <<
	.uleb128 Ltmp2490-Ltmp2487              ;   Call between Ltmp2487 and Ltmp2490
	.uleb128 Ltmp2560-Lfunc_begin44         ;     jumps to Ltmp2560
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2531-Lfunc_begin44         ; >> Call Site 13 <<
	.uleb128 Ltmp2534-Ltmp2531              ;   Call between Ltmp2531 and Ltmp2534
	.uleb128 Ltmp2550-Lfunc_begin44         ;     jumps to Ltmp2550
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2534-Lfunc_begin44         ; >> Call Site 14 <<
	.uleb128 Ltmp2535-Ltmp2534              ;   Call between Ltmp2534 and Ltmp2535
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2535-Lfunc_begin44         ; >> Call Site 15 <<
	.uleb128 Ltmp2536-Ltmp2535              ;   Call between Ltmp2535 and Ltmp2536
	.uleb128 Ltmp2537-Lfunc_begin44         ;     jumps to Ltmp2537
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2538-Lfunc_begin44         ; >> Call Site 16 <<
	.uleb128 Ltmp2541-Ltmp2538              ;   Call between Ltmp2538 and Ltmp2541
	.uleb128 Ltmp2542-Lfunc_begin44         ;     jumps to Ltmp2542
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2543-Lfunc_begin44         ; >> Call Site 17 <<
	.uleb128 Ltmp2544-Ltmp2543              ;   Call between Ltmp2543 and Ltmp2544
	.uleb128 Ltmp2545-Lfunc_begin44         ;     jumps to Ltmp2545
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2546-Lfunc_begin44         ; >> Call Site 18 <<
	.uleb128 Ltmp2547-Ltmp2546              ;   Call between Ltmp2546 and Ltmp2547
	.uleb128 Ltmp2560-Lfunc_begin44         ;     jumps to Ltmp2560
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2548-Lfunc_begin44         ; >> Call Site 19 <<
	.uleb128 Ltmp2549-Ltmp2548              ;   Call between Ltmp2548 and Ltmp2549
	.uleb128 Ltmp2550-Lfunc_begin44         ;     jumps to Ltmp2550
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2491-Lfunc_begin44         ; >> Call Site 20 <<
	.uleb128 Ltmp2502-Ltmp2491              ;   Call between Ltmp2491 and Ltmp2502
	.uleb128 Ltmp2503-Lfunc_begin44         ;     jumps to Ltmp2503
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2529-Lfunc_begin44         ; >> Call Site 21 <<
	.uleb128 Ltmp2530-Ltmp2529              ;   Call between Ltmp2529 and Ltmp2530
	.uleb128 Ltmp2560-Lfunc_begin44         ;     jumps to Ltmp2560
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2493-Lfunc_begin44         ; >> Call Site 22 <<
	.uleb128 Ltmp2494-Ltmp2493              ;   Call between Ltmp2493 and Ltmp2494
	.uleb128 Ltmp2495-Lfunc_begin44         ;     jumps to Ltmp2495
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2496-Lfunc_begin44         ; >> Call Site 23 <<
	.uleb128 Ltmp2497-Ltmp2496              ;   Call between Ltmp2496 and Ltmp2497
	.uleb128 Ltmp2498-Lfunc_begin44         ;     jumps to Ltmp2498
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2497-Lfunc_begin44         ; >> Call Site 24 <<
	.uleb128 Ltmp2423-Ltmp2497              ;   Call between Ltmp2497 and Ltmp2423
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2423-Lfunc_begin44         ; >> Call Site 25 <<
	.uleb128 Ltmp2424-Ltmp2423              ;   Call between Ltmp2423 and Ltmp2424
	.uleb128 Ltmp2427-Lfunc_begin44         ;     jumps to Ltmp2427
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2424-Lfunc_begin44         ; >> Call Site 26 <<
	.uleb128 Ltmp2425-Ltmp2424              ;   Call between Ltmp2424 and Ltmp2425
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2425-Lfunc_begin44         ; >> Call Site 27 <<
	.uleb128 Ltmp2426-Ltmp2425              ;   Call between Ltmp2425 and Ltmp2426
	.uleb128 Ltmp2427-Lfunc_begin44         ;     jumps to Ltmp2427
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2426-Lfunc_begin44         ; >> Call Site 28 <<
	.uleb128 Ltmp2504-Ltmp2426              ;   Call between Ltmp2426 and Ltmp2504
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2504-Lfunc_begin44         ; >> Call Site 29 <<
	.uleb128 Ltmp2505-Ltmp2504              ;   Call between Ltmp2504 and Ltmp2505
	.uleb128 Ltmp2510-Lfunc_begin44         ;     jumps to Ltmp2510
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2506-Lfunc_begin44         ; >> Call Site 30 <<
	.uleb128 Ltmp2507-Ltmp2506              ;   Call between Ltmp2506 and Ltmp2507
	.uleb128 Ltmp2560-Lfunc_begin44         ;     jumps to Ltmp2560
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2508-Lfunc_begin44         ; >> Call Site 31 <<
	.uleb128 Ltmp2509-Ltmp2508              ;   Call between Ltmp2508 and Ltmp2509
	.uleb128 Ltmp2510-Lfunc_begin44         ;     jumps to Ltmp2510
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2511-Lfunc_begin44         ; >> Call Site 32 <<
	.uleb128 Ltmp2512-Ltmp2511              ;   Call between Ltmp2511 and Ltmp2512
	.uleb128 Ltmp2513-Lfunc_begin44         ;     jumps to Ltmp2513
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2512-Lfunc_begin44         ; >> Call Site 33 <<
	.uleb128 Ltmp2514-Ltmp2512              ;   Call between Ltmp2512 and Ltmp2514
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2514-Lfunc_begin44         ; >> Call Site 34 <<
	.uleb128 Ltmp2515-Ltmp2514              ;   Call between Ltmp2514 and Ltmp2515
	.uleb128 Ltmp2516-Lfunc_begin44         ;     jumps to Ltmp2516
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2517-Lfunc_begin44         ; >> Call Site 35 <<
	.uleb128 Ltmp2520-Ltmp2517              ;   Call between Ltmp2517 and Ltmp2520
	.uleb128 Ltmp2521-Lfunc_begin44         ;     jumps to Ltmp2521
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2522-Lfunc_begin44         ; >> Call Site 36 <<
	.uleb128 Ltmp2523-Ltmp2522              ;   Call between Ltmp2522 and Ltmp2523
	.uleb128 Ltmp2524-Lfunc_begin44         ;     jumps to Ltmp2524
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2525-Lfunc_begin44         ; >> Call Site 37 <<
	.uleb128 Ltmp2528-Ltmp2525              ;   Call between Ltmp2525 and Ltmp2528
	.uleb128 Ltmp2560-Lfunc_begin44         ;     jumps to Ltmp2560
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2528-Lfunc_begin44         ; >> Call Site 38 <<
	.uleb128 Ltmp2551-Ltmp2528              ;   Call between Ltmp2528 and Ltmp2551
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2551-Lfunc_begin44         ; >> Call Site 39 <<
	.uleb128 Ltmp2552-Ltmp2551              ;   Call between Ltmp2551 and Ltmp2552
	.uleb128 Ltmp2557-Lfunc_begin44         ;     jumps to Ltmp2557
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2553-Lfunc_begin44         ; >> Call Site 40 <<
	.uleb128 Ltmp2554-Ltmp2553              ;   Call between Ltmp2553 and Ltmp2554
	.uleb128 Ltmp2560-Lfunc_begin44         ;     jumps to Ltmp2560
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2555-Lfunc_begin44         ; >> Call Site 41 <<
	.uleb128 Ltmp2556-Ltmp2555              ;   Call between Ltmp2555 and Ltmp2556
	.uleb128 Ltmp2557-Lfunc_begin44         ;     jumps to Ltmp2557
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2558-Lfunc_begin44         ; >> Call Site 42 <<
	.uleb128 Ltmp2559-Ltmp2558              ;   Call between Ltmp2558 and Ltmp2559
	.uleb128 Ltmp2560-Lfunc_begin44         ;     jumps to Ltmp2560
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2559-Lfunc_begin44         ; >> Call Site 43 <<
	.uleb128 Lfunc_end44-Ltmp2559           ;   Call between Ltmp2559 and Lfunc_end44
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
Ltmp2708:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2708
Lttbase44:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tg_send_event_hook
_tg_send_event_hook:                    ; @tg_send_event_hook
Lfunc_begin45:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception45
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
Lloh2743:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2744:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2745:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
	bl	_objc_retain
	mov	x0, x20
	bl	_objc_retain
Lloh2746:
	adrp	x8, _gSendEventActive@PAGE
Lloh2747:
	add	x8, x8, _gSendEventActive@PAGEOFF
	ldar	w8, [x8]
	cbz	x20, LBB61_4
; %bb.1:
	cbz	w8, LBB61_4
; %bb.2:
Lloh2748:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.892@PAGE
Lloh2749:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.892@PAGEOFF]
Ltmp2561:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp2562:
; %bb.3:
	cbz	x0, LBB61_6
LBB61_4:
Lloh2750:
	adrp	x8, _gSendEventOrigFn@PAGE
Lloh2751:
	ldr	x8, [x8, _gSendEventOrigFn@PAGEOFF]
	cbz	x8, LBB61_44
; %bb.5:
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	mov	x1, x21
	mov	x2, x20
	blraaz	x8
	b	LBB61_44
LBB61_6:
Lloh2752:
	adrp	x21, _gLock@PAGE
Lloh2753:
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
Lloh2754:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.894@PAGE
Lloh2755:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.894@PAGEOFF]
Ltmp2564:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2565:
; %bb.7:
	cbz	x0, LBB61_41
; %bb.8:
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
Lloh2756:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.608@PAGE
Lloh2757:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.608@PAGEOFF]
Ltmp2567:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp2568:
; %bb.9:
Ltmp2569:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp2570:
; %bb.10:
	tbz	w0, #0, LBB61_13
; %bb.11:
Lloh2758:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.896@PAGE
Lloh2759:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.896@PAGEOFF]
Ltmp2575:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2576:
; %bb.12:
	mov	x22, x0
	cbnz	x0, LBB61_17
	b	LBB61_36
LBB61_13:
Lloh2760:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.500@PAGE
Lloh2761:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.500@PAGEOFF]
Ltmp2571:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp2572:
; %bb.14:
Ltmp2573:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp2574:
; %bb.15:
	tbz	w0, #0, LBB61_36
; %bb.16:
	ldr	x22, [sp, #8]                   ; 8-byte Folded Reload
	mov	x0, x22
	bl	_objc_retain
LBB61_17:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	mov	x0, x22
	bl	_objc_retain
Lloh2762:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.502@PAGE
Lloh2763:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.502@PAGEOFF]
Ltmp2577:
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2578:
; %bb.18:
	mov	x24, x0
	cbz	x0, LBB61_34
; %bb.19:
	ldr	x8, [sp, #48]
	ldr	x28, [x8]
Lloh2764:
	adrp	x25, _gLock@PAGE
Lloh2765:
	add	x25, x25, _gLock@PAGEOFF
	adrp	x21, _gState@PAGE+2416
	fmov	d8, #1.00000000
LBB61_20:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB61_21 Depth 2
	mov	x19, #0                         ; =0x0
Lloh2766:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.898@PAGE
Lloh2767:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.898@PAGEOFF]
LBB61_21:                               ;   Parent Loop BB61_20 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB61_23
; %bb.22:                               ;   in Loop: Header=BB61_21 Depth=2
Ltmp2579:
	mov	x0, x22
	bl	_objc_enumerationMutation
Ltmp2580:
LBB61_23:                               ;   in Loop: Header=BB61_21 Depth=2
	ldr	x8, [sp, #40]
	add	x8, x8, x19, lsl #3
	ldr	x27, [x8]
	mov	x0, x27
	bl	_objc_retain
Ltmp2582:
	mov	x0, x27
	mov	x1, x26
	bl	_objc_msgSend
Ltmp2583:
; %bb.24:                               ;   in Loop: Header=BB61_21 Depth=2
	cbnz	x0, LBB61_30
; %bb.25:                               ;   in Loop: Header=BB61_21 Depth=2
	strb	wzr, [sp, #31]
Ltmp2585:
	add	x1, sp, #31
	mov	x0, x27
	bl	_tg_touch_window_point
Ltmp2586:
; %bb.26:                               ;   in Loop: Header=BB61_21 Depth=2
	ldrb	w8, [sp, #31]
	tbz	w8, #0, LBB61_28
; %bb.27:                               ;   in Loop: Header=BB61_21 Depth=2
Ltmp2591:
	mov	w0, #3                          ; =0x3
	bl	_tg_record_window_point
Ltmp2592:
	b	LBB61_30
LBB61_28:                               ;   in Loop: Header=BB61_21 Depth=2
Ltmp2587:
	mov	x0, x25
	bl	_pthread_mutex_lock
Ltmp2588:
; %bb.29:                               ;   in Loop: Header=BB61_21 Depth=2
	ldr	d0, [x21, _gState@PAGEOFF+2416]
	fadd	d0, d0, d8
	str	d0, [x21, _gState@PAGEOFF+2416]
Ltmp2589:
	mov	x0, x25
	bl	_pthread_mutex_unlock
Ltmp2590:
LBB61_30:                               ;   in Loop: Header=BB61_21 Depth=2
Ltmp2594:
	mov	x0, x27
	bl	_objc_release
Ltmp2595:
; %bb.31:                               ;   in Loop: Header=BB61_21 Depth=2
	add	x19, x19, #1
	cmp	x24, x19
	b.ne	LBB61_21
; %bb.32:                               ;   in Loop: Header=BB61_20 Depth=1
Ltmp2596:
	add	x2, sp, #32
	add	x3, sp, #96
	mov	x0, x22
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2597:
; %bb.33:                               ;   in Loop: Header=BB61_20 Depth=1
	mov	x24, x0
	cbnz	x0, LBB61_20
LBB61_34:
Ltmp2599:
	mov	x0, x22
	bl	_objc_release
Ltmp2600:
; %bb.35:
Ltmp2601:
	mov	x0, x22
	bl	_objc_release
Ltmp2602:
	b	LBB61_38
LBB61_36:
Ltmp2603:
Lloh2768:
	adrp	x0, _gLock@PAGE
Lloh2769:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp2604:
; %bb.37:
	adrp	x8, _gState@PAGE+2416
	ldr	d0, [x8, _gState@PAGEOFF+2416]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2416]
Ltmp2605:
Lloh2770:
	adrp	x0, _gLock@PAGE
Lloh2771:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp2606:
LBB61_38:
Ltmp2607:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp2608:
	b	LBB61_43
LBB61_39:
Ltmp2566:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB61_59
; %bb.40:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB61_41:
Ltmp2609:
Lloh2772:
	adrp	x0, _gLock@PAGE
Lloh2773:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp2610:
; %bb.42:
	adrp	x8, _gState@PAGE+2416
	ldr	d0, [x8, _gState@PAGEOFF+2416]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2416]
Ltmp2611:
Lloh2774:
	adrp	x0, _gLock@PAGE
Lloh2775:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp2612:
LBB61_43:
Ltmp2621:
	mov	x0, x20
	bl	_objc_release
Ltmp2622:
LBB61_44:
Ltmp2623:
	mov	x0, x20
	bl	_objc_release
Ltmp2624:
; %bb.45:
Ltmp2625:
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp2626:
; %bb.46:
	ldur	x8, [x29, #-112]
Lloh2776:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2777:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2778:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB61_48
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
LBB61_48:
	bl	___stack_chk_fail
LBB61_49:
Ltmp2563:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB61_66
; %bb.50:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB61_4
LBB61_51:
Ltmp2613:
	b	LBB61_54
LBB61_52:
Ltmp2598:
	b	LBB61_54
LBB61_53:
Ltmp2581:
LBB61_54:
	mov	x23, x0
	b	LBB61_59
LBB61_55:
Ltmp2593:
	b	LBB61_57
LBB61_56:
Ltmp2584:
LBB61_57:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB61_59
; %bb.58:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB61_34
LBB61_59:
	cmp	w1, #1
	b.ne	LBB61_66
; %bb.60:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x21, x0
	bl	_objc_retain
Ltmp2614:
Lloh2779:
	adrp	x0, _gLock@PAGE
Lloh2780:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp2615:
; %bb.61:
	adrp	x8, _gState@PAGE+2416
	ldr	d0, [x8, _gState@PAGEOFF+2416]
	fmov	d1, #1.00000000
	fadd	d0, d0, d1
	str	d0, [x8, _gState@PAGEOFF+2416]
Ltmp2616:
Lloh2781:
	adrp	x0, _gLock@PAGE
Lloh2782:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp2617:
; %bb.62:
Ltmp2619:
	mov	x0, x21
	bl	_objc_release
Ltmp2620:
; %bb.63:
	bl	_objc_end_catch
	b	LBB61_44
LBB61_64:
Ltmp2618:
	mov	x23, x0
	bl	_objc_end_catch
	b	LBB61_66
LBB61_65:
Ltmp2627:
	mov	x23, x0
LBB61_66:
	mov	x0, x23
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2746, Lloh2747
	.loh AdrpLdrGotLdr	Lloh2743, Lloh2744, Lloh2745
	.loh AdrpLdr	Lloh2748, Lloh2749
	.loh AdrpLdr	Lloh2750, Lloh2751
	.loh AdrpLdr	Lloh2754, Lloh2755
	.loh AdrpAdd	Lloh2752, Lloh2753
	.loh AdrpLdr	Lloh2756, Lloh2757
	.loh AdrpLdr	Lloh2758, Lloh2759
	.loh AdrpLdr	Lloh2760, Lloh2761
	.loh AdrpLdr	Lloh2762, Lloh2763
	.loh AdrpAdd	Lloh2764, Lloh2765
	.loh AdrpLdr	Lloh2766, Lloh2767
	.loh AdrpAdd	Lloh2768, Lloh2769
	.loh AdrpAdd	Lloh2770, Lloh2771
	.loh AdrpAdd	Lloh2772, Lloh2773
	.loh AdrpAdd	Lloh2774, Lloh2775
	.loh AdrpLdrGotLdr	Lloh2776, Lloh2777, Lloh2778
	.loh AdrpAdd	Lloh2779, Lloh2780
	.loh AdrpAdd	Lloh2781, Lloh2782
Lfunc_end45:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table61:
Lexception45:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase45-Lttbaseref45
Lttbaseref45:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end45-Lcst_begin45
Lcst_begin45:
	.uleb128 Lfunc_begin45-Lfunc_begin45    ; >> Call Site 1 <<
	.uleb128 Ltmp2561-Lfunc_begin45         ;   Call between Lfunc_begin45 and Ltmp2561
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2561-Lfunc_begin45         ; >> Call Site 2 <<
	.uleb128 Ltmp2562-Ltmp2561              ;   Call between Ltmp2561 and Ltmp2562
	.uleb128 Ltmp2563-Lfunc_begin45         ;     jumps to Ltmp2563
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2562-Lfunc_begin45         ; >> Call Site 3 <<
	.uleb128 Ltmp2564-Ltmp2562              ;   Call between Ltmp2562 and Ltmp2564
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2564-Lfunc_begin45         ; >> Call Site 4 <<
	.uleb128 Ltmp2565-Ltmp2564              ;   Call between Ltmp2564 and Ltmp2565
	.uleb128 Ltmp2566-Lfunc_begin45         ;     jumps to Ltmp2566
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2567-Lfunc_begin45         ; >> Call Site 5 <<
	.uleb128 Ltmp2574-Ltmp2567              ;   Call between Ltmp2567 and Ltmp2574
	.uleb128 Ltmp2613-Lfunc_begin45         ;     jumps to Ltmp2613
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2574-Lfunc_begin45         ; >> Call Site 6 <<
	.uleb128 Ltmp2577-Ltmp2574              ;   Call between Ltmp2574 and Ltmp2577
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2577-Lfunc_begin45         ; >> Call Site 7 <<
	.uleb128 Ltmp2578-Ltmp2577              ;   Call between Ltmp2577 and Ltmp2578
	.uleb128 Ltmp2613-Lfunc_begin45         ;     jumps to Ltmp2613
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2579-Lfunc_begin45         ; >> Call Site 8 <<
	.uleb128 Ltmp2580-Ltmp2579              ;   Call between Ltmp2579 and Ltmp2580
	.uleb128 Ltmp2581-Lfunc_begin45         ;     jumps to Ltmp2581
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2580-Lfunc_begin45         ; >> Call Site 9 <<
	.uleb128 Ltmp2582-Ltmp2580              ;   Call between Ltmp2580 and Ltmp2582
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2582-Lfunc_begin45         ; >> Call Site 10 <<
	.uleb128 Ltmp2583-Ltmp2582              ;   Call between Ltmp2582 and Ltmp2583
	.uleb128 Ltmp2584-Lfunc_begin45         ;     jumps to Ltmp2584
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2585-Lfunc_begin45         ; >> Call Site 11 <<
	.uleb128 Ltmp2590-Ltmp2585              ;   Call between Ltmp2585 and Ltmp2590
	.uleb128 Ltmp2593-Lfunc_begin45         ;     jumps to Ltmp2593
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2594-Lfunc_begin45         ; >> Call Site 12 <<
	.uleb128 Ltmp2595-Ltmp2594              ;   Call between Ltmp2594 and Ltmp2595
	.uleb128 Ltmp2627-Lfunc_begin45         ;     jumps to Ltmp2627
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2596-Lfunc_begin45         ; >> Call Site 13 <<
	.uleb128 Ltmp2597-Ltmp2596              ;   Call between Ltmp2596 and Ltmp2597
	.uleb128 Ltmp2598-Lfunc_begin45         ;     jumps to Ltmp2598
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2599-Lfunc_begin45         ; >> Call Site 14 <<
	.uleb128 Ltmp2602-Ltmp2599              ;   Call between Ltmp2599 and Ltmp2602
	.uleb128 Ltmp2627-Lfunc_begin45         ;     jumps to Ltmp2627
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2603-Lfunc_begin45         ; >> Call Site 15 <<
	.uleb128 Ltmp2606-Ltmp2603              ;   Call between Ltmp2603 and Ltmp2606
	.uleb128 Ltmp2613-Lfunc_begin45         ;     jumps to Ltmp2613
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2607-Lfunc_begin45         ; >> Call Site 16 <<
	.uleb128 Ltmp2608-Ltmp2607              ;   Call between Ltmp2607 and Ltmp2608
	.uleb128 Ltmp2627-Lfunc_begin45         ;     jumps to Ltmp2627
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2608-Lfunc_begin45         ; >> Call Site 17 <<
	.uleb128 Ltmp2609-Ltmp2608              ;   Call between Ltmp2608 and Ltmp2609
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2609-Lfunc_begin45         ; >> Call Site 18 <<
	.uleb128 Ltmp2612-Ltmp2609              ;   Call between Ltmp2609 and Ltmp2612
	.uleb128 Ltmp2613-Lfunc_begin45         ;     jumps to Ltmp2613
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2621-Lfunc_begin45         ; >> Call Site 19 <<
	.uleb128 Ltmp2626-Ltmp2621              ;   Call between Ltmp2621 and Ltmp2626
	.uleb128 Ltmp2627-Lfunc_begin45         ;     jumps to Ltmp2627
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2626-Lfunc_begin45         ; >> Call Site 20 <<
	.uleb128 Ltmp2614-Ltmp2626              ;   Call between Ltmp2626 and Ltmp2614
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2614-Lfunc_begin45         ; >> Call Site 21 <<
	.uleb128 Ltmp2617-Ltmp2614              ;   Call between Ltmp2614 and Ltmp2617
	.uleb128 Ltmp2618-Lfunc_begin45         ;     jumps to Ltmp2618
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2619-Lfunc_begin45         ; >> Call Site 22 <<
	.uleb128 Ltmp2620-Ltmp2619              ;   Call between Ltmp2619 and Ltmp2620
	.uleb128 Ltmp2627-Lfunc_begin45         ;     jumps to Ltmp2627
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2620-Lfunc_begin45         ; >> Call Site 23 <<
	.uleb128 Lfunc_end45-Ltmp2620           ;   Call between Ltmp2620 and Lfunc_end45
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end45:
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
Ltmp2709:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2709
Lttbase45:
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
	tbz	x16, #62, Ltmp2710
	brk	#0xc471
Ltmp2710:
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
	tbz	x16, #62, Ltmp2711
	brk	#0xc471
Ltmp2711:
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
	tbz	x16, #62, Ltmp2712
	brk	#0xc471
Ltmp2712:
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
	tbz	x16, #62, Ltmp2713
	brk	#0xc471
Ltmp2713:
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
Lloh2783:
	adrp	x0, _gLock@PAGE
Lloh2784:
	add	x0, x0, _gLock@PAGEOFF
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2714
	brk	#0xc471
Ltmp2714:
	b	_pthread_mutex_unlock
	.loh AdrpAdd	Lloh2783, Lloh2784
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
	.asciz	" (existing square)"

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
	.asciz	"filled-square"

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
	.asciz	"square"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.415
l__unnamed_cfstring_.415:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.414
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.417:                             ; @.str.417
	.asciz	"blockerShape"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.418
l__unnamed_cfstring_.418:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.417
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.420:                             ; @.str.420
	.asciz	"blockerLevel"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.421
l__unnamed_cfstring_.421:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.420
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.423:                             ; @.str.423
	.asciz	"blockerActive"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.424
l__unnamed_cfstring_.424:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.423
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.426:                             ; @.str.426
	.asciz	"windowPassive"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.427
l__unnamed_cfstring_.427:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.426
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.429:                             ; @.str.429
	.asciz	"hitRecorded"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.430
l__unnamed_cfstring_.430:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.429
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.432:                             ; @.str.432
	.asciz	"touchCallbacks"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.433
l__unnamed_cfstring_.433:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.432
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.435:                             ; @.str.435
	.asciz	"touchRecorded"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.436
l__unnamed_cfstring_.436:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.435
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.438:                             ; @.str.438
	.asciz	"sendEventEvents"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.439
l__unnamed_cfstring_.439:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.438
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.441:                             ; @.str.441
	.asciz	"sendEventRecorded"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.442
l__unnamed_cfstring_.442:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.441
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.444:                             ; @.str.444
	.asciz	"sendEventHookInstalled"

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
	.asciz	"sendEventHookActive"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.448
l__unnamed_cfstring_.448:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.447
	.quad	19                              ; 0x13

.zerofill __DATA,__bss,_gSendEventConfirmed,1,0 ; @gSendEventConfirmed
	.section	__TEXT,__cstring,cstring_literals
l_.str.450:                             ; @.str.450
	.asciz	"sendEventHookConfirmed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.451
l__unnamed_cfstring_.451:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.450
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.453:                             ; @.str.453
	.asciz	"windowHidden"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.454
l__unnamed_cfstring_.454:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.453
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.456:                             ; @.str.456
	.asciz	"windowUserInteractionEnabled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.457
l__unnamed_cfstring_.457:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.456
	.quad	28                              ; 0x1c

	.section	__TEXT,__cstring,cstring_literals
l_.str.459:                             ; @.str.459
	.asciz	"rootUserInteractionEnabled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.460
l__unnamed_cfstring_.460:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.459
	.quad	26                              ; 0x1a

	.section	__TEXT,__cstring,cstring_literals
l_.str.462:                             ; @.str.462
	.space	1

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.463
l__unnamed_cfstring_.463:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.462
	.quad	0                               ; 0x0

.zerofill __DATA,__bss,_gRingBroken,1,0 ; @gRingBroken
.zerofill __DATA,__bss,_gTimerStarted,1,0 ; @gTimerStarted
	.section	__TEXT,__cstring,cstring_literals
l_.str.465:                             ; @.str.465
	.asciz	"scriptOwned"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.466
l__unnamed_cfstring_.466:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.465
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.468:                             ; @.str.468
	.asciz	"primitiveRecording"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.469
l__unnamed_cfstring_.469:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.468
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.471:                             ; @.str.471
	.asciz	"[touchguard]"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.472
l__unnamed_cfstring_.472:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.471
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.474:                             ; @.str.474
	.asciz	"tag"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.475
l__unnamed_cfstring_.475:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.474
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.477:                             ; @.str.477
	.asciz	"device"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.478
l__unnamed_cfstring_.478:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.477
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gDetectRawDevice,4,2 ; @gDetectRawDevice
	.section	__TEXT,__cstring,cstring_literals
l_.str.480:                             ; @.str.480
	.asciz	"statusBar"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.481
l__unnamed_cfstring_.481:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.480
	.quad	9                               ; 0x9

.zerofill __DATA,__bss,_gDetectRawUI,4,2 ; @gDetectRawUI
	.section	__TEXT,__cstring,cstring_literals
l_.str.483:                             ; @.str.483
	.asciz	"scene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.484
l__unnamed_cfstring_.484:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.483
	.quad	5                               ; 0x5

.zerofill __DATA,__bss,_gDetectRawScene,4,2 ; @gDetectRawScene
.zerofill __DATA,__bss,_gDetectRawActive,4,2 ; @gDetectRawActive
	.section	__TEXT,__cstring,cstring_literals
l_.str.486:                             ; @.str.486
	.asciz	"fbs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.487
l__unnamed_cfstring_.487:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.486
	.quad	3                               ; 0x3

.zerofill __DATA,__bss,_gDetectRawFBS,4,2 ; @gDetectRawFBS
.zerofill __DATA,__bss,_gDetectedRotation,4,2 ; @gDetectedRotation
	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.489
__unnamed_array_storage.489:
	.quad	l__unnamed_cfstring_.71
	.quad	l__unnamed_cfstring_.68

	.p2align	3, 0x0                          ; @_unnamed_array_storage.490
__unnamed_array_storage.490:
	.quad	l__unnamed_cfstring_.22
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.491
l__unnamed_nsdictionary_.491:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.489
	.quad	__unnamed_array_storage.490

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.493
__unnamed_array_storage.493:
	.quad	l__unnamed_cfstring_.71
	.quad	l__unnamed_cfstring_.68

	.p2align	3, 0x0                          ; @_unnamed_array_storage.494
__unnamed_array_storage.494:
	.quad	l__unnamed_cfstring_.25
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.495
l__unnamed_nsdictionary_.495:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.493
	.quad	__unnamed_array_storage.494

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.496:              ; @OBJC_METH_VAR_NAME_.496
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.497
_OBJC_SELECTOR_REFERENCES_.497:
	.quad	l_OBJC_METH_VAR_NAME_.496

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.498:              ; @OBJC_METH_VAR_NAME_.498
	.asciz	"boolValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.499
_OBJC_SELECTOR_REFERENCES_.499:
	.quad	l_OBJC_METH_VAR_NAME_.498

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.500"
_OBJC_CLASSLIST_REFERENCES_$_.500:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.501:              ; @OBJC_METH_VAR_NAME_.501
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.502
_OBJC_SELECTOR_REFERENCES_.502:
	.quad	l_OBJC_METH_VAR_NAME_.501

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.503:              ; @OBJC_METH_VAR_NAME_.503
	.asciz	"doubleValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.504
_OBJC_SELECTOR_REFERENCES_.504:
	.quad	l_OBJC_METH_VAR_NAME_.503

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.505:              ; @OBJC_METH_VAR_NAME_.505
	.asciz	"copy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.506
_OBJC_SELECTOR_REFERENCES_.506:
	.quad	l_OBJC_METH_VAR_NAME_.505

	.section	__TEXT,__cstring,cstring_literals
l_.str.508:                             ; @.str.508
	.asciz	"script configure: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.509
l__unnamed_cfstring_.509:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.508
	.quad	20                              ; 0x14

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.511
__unnamed_array_storage.511:
	.quad	l__unnamed_cfstring_.71
	.quad	l__unnamed_cfstring_.68

	.p2align	3, 0x0                          ; @_unnamed_array_storage.512
__unnamed_array_storage.512:
	.quad	l__unnamed_cfstring_.28
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.513
l__unnamed_nsdictionary_.513:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.511
	.quad	__unnamed_array_storage.512

	.section	__TEXT,__cstring,cstring_literals
l_.str.515:                             ; @.str.515
	.asciz	"not injected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.516
l__unnamed_cfstring_.516:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.515
	.quad	12                              ; 0xc

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.518
__unnamed_array_storage.518:
	.quad	l__unnamed_cfstring_.71
	.quad	l__unnamed_cfstring_.68

	.p2align	3, 0x0                          ; @_unnamed_array_storage.519
__unnamed_array_storage.519:
	.quad	l__unnamed_cfstring_.516
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.520
l__unnamed_nsdictionary_.520:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.518
	.quad	__unnamed_array_storage.519

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.522
__unnamed_array_storage.522:
	.quad	l__unnamed_cfstring_.71
	.quad	l__unnamed_cfstring_.68

	.p2align	3, 0x0                          ; @_unnamed_array_storage.523
__unnamed_array_storage.523:
	.quad	l__unnamed_cfstring_.31
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.524
l__unnamed_nsdictionary_.524:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.522
	.quad	__unnamed_array_storage.523

	.section	__TEXT,__cstring,cstring_literals
l_.str.526:                             ; @.str.526
	.asciz	"TouchGuard is in failsafe (reconfigure to reset)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.527
l__unnamed_cfstring_.527:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.526
	.quad	48                              ; 0x30

	.section	__TEXT,__cstring,cstring_literals
l_.str.529:                             ; @.str.529
	.asciz	"[touchguard] script capture start: seconds=%.0f owner=%@ windowShown=%d windowBounds=%.0fx%.0f sendEventHook=%d/%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.530
l__unnamed_cfstring_.530:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.529
	.quad	114                             ; 0x72

	.section	__TEXT,__cstring,cstring_literals
l_.str.532:                             ; @.str.532
	.asciz	"[touchguard] script capture auto-stop after %.0f s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.533
l__unnamed_cfstring_.533:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.532
	.quad	50                              ; 0x32

	.section	__TEXT,__cstring,cstring_literals
l_.str.535:                             ; @.str.535
	.asciz	"script auto stop: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.536
l__unnamed_cfstring_.536:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.535
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.538:                             ; @.str.538
	.asciz	"seconds"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.539
l__unnamed_cfstring_.539:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.538
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.541:                             ; @.str.541
	.asciz	"owner"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.542
l__unnamed_cfstring_.542:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.541
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.544:                             ; @.str.544
	.asciz	"script start recording: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.545
l__unnamed_cfstring_.545:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.544
	.quad	26                              ; 0x1a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.547
__unnamed_array_storage.547:
	.quad	l__unnamed_cfstring_.71
	.quad	l__unnamed_cfstring_.68

	.p2align	3, 0x0                          ; @_unnamed_array_storage.548
__unnamed_array_storage.548:
	.quad	l__unnamed_cfstring_.28
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.549
l__unnamed_nsdictionary_.549:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.547
	.quad	__unnamed_array_storage.548

	.section	__TEXT,__cstring,cstring_literals
l_.str.551:                             ; @.str.551
	.asciz	"[touchguard] script capture stop: points=%d dropped=%d duplicates=%d hitTests=%.0f hitAbsorb=%.0f blocked=%.0f hitRec=%.0f touchCb=%.0f touchRec=%.0f sendEvents=%.0f sendRec=%.0f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.552
l__unnamed_cfstring_.552:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.551
	.quad	178                             ; 0xb2

	.section	__TEXT,__cstring,cstring_literals
l_.str.554:                             ; @.str.554
	.asciz	"total"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.555
l__unnamed_cfstring_.555:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.554
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.557:                             ; @.str.557
	.asciz	"duplicates"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.558
l__unnamed_cfstring_.558:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.557
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.560:                             ; @.str.560
	.asciz	"blocked"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.561
l__unnamed_cfstring_.561:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.560
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.563:                             ; @.str.563
	.asciz	"script stop recording: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.564
l__unnamed_cfstring_.564:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.563
	.quad	25                              ; 0x19

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.566
__unnamed_array_storage.566:
	.quad	l__unnamed_cfstring_.71
	.quad	l__unnamed_cfstring_.68

	.p2align	3, 0x0                          ; @_unnamed_array_storage.567
__unnamed_array_storage.567:
	.quad	l__unnamed_cfstring_.28
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.568
l__unnamed_nsdictionary_.568:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.566
	.quad	__unnamed_array_storage.567

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.569:              ; @OBJC_METH_VAR_NAME_.569
	.asciz	"arrayWithCapacity:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.570
_OBJC_SELECTOR_REFERENCES_.570:
	.quad	l_OBJC_METH_VAR_NAME_.569

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.571:              ; @OBJC_METH_VAR_NAME_.571
	.asciz	"length"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.572
_OBJC_SELECTOR_REFERENCES_.572:
	.quad	l_OBJC_METH_VAR_NAME_.571

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.573:              ; @OBJC_METH_VAR_NAME_.573
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.574
_OBJC_SELECTOR_REFERENCES_.574:
	.quad	l_OBJC_METH_VAR_NAME_.573

	.section	__TEXT,__cstring,cstring_literals
l_.str.576:                             ; @.str.576
	.asciz	"[touchguard] script primitive released by %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.577
l__unnamed_cfstring_.577:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.576
	.quad	44                              ; 0x2c

	.section	__TEXT,__cstring,cstring_literals
l_.str.579:                             ; @.str.579
	.asciz	"?"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.580
l__unnamed_cfstring_.580:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.579
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.582:                             ; @.str.582
	.asciz	"script release: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.583
l__unnamed_cfstring_.583:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.582
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.585:                             ; @.str.585
	.asciz	"[touchguard] TouchGuard tweak loaded (tweak=TouchGuard prefix=[touchguard] windowLevel=%.0f prefs=pref.TouchGuard.* g_rl_ready=%d)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.586
l__unnamed_cfstring_.586:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.585
	.quad	130                             ; 0x82

	.section	__TEXT,__cstring,cstring_literals
l_.str.587:                             ; @.str.587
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

	.p2align	3, 0x0                          ; @__block_literal_global.589
___block_literal_global.589:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___touchguard_ctor_block_invoke_2@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.591:                             ; @.str.591
	.asciz	"[touchguard] ready: mode=%d circles=%d enabled=%d recording=%d failsafe=%d windowShown=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.592
l__unnamed_cfstring_.592:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.591
	.quad	89                              ; 0x59

	.section	__TEXT,__cstring,cstring_literals
l_.str.594:                             ; @.str.594
	.asciz	"init: %@"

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
	.asciz	"[touchguard] initial apply exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.598
l__unnamed_cfstring_.598:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.597
	.quad	40                              ; 0x28

	.section	__TEXT,__cstring,cstring_literals
l_.str.600:                             ; @.str.600
	.asciz	"ctor: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.601
l__unnamed_cfstring_.601:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.600
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.603:                             ; @.str.603
	.asciz	"[touchguard] constructor exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.604
l__unnamed_cfstring_.604:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.603
	.quad	38                              ; 0x26

.zerofill __DATA,__bss,_gRecordBadge,8,3 ; @gRecordBadge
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
l_.str.606:                             ; @.str.606
	.asciz	"[touchguard] first touch recorded: source=hitTest window=(%.1f,%.1f) natural=(%.1f,%.1f)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.607
l__unnamed_cfstring_.607:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.606
	.quad	88                              ; 0x58

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.608"
_OBJC_CLASSLIST_REFERENCES_$_.608:
	.quad	_OBJC_CLASS_$_NSSet

	.section	__TEXT,__cstring,cstring_literals
l_.str.610:                             ; @.str.610
	.asciz	"[touchguard] touch coordinate unavailable (locationInView/preciseLocationInView failed)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.611
l__unnamed_cfstring_.611:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.610
	.quad	87                              ; 0x57

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.612:              ; @OBJC_METH_VAR_NAME_.612
	.asciz	"locationInView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.613
_OBJC_SELECTOR_REFERENCES_.613:
	.quad	l_OBJC_METH_VAR_NAME_.612

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.614:              ; @OBJC_METH_VAR_NAME_.614
	.asciz	"preciseLocationInView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.615
_OBJC_SELECTOR_REFERENCES_.615:
	.quad	l_OBJC_METH_VAR_NAME_.614

	.section	__TEXT,__cstring,cstring_literals
l_.str.617:                             ; @.str.617
	.asciz	"[touchguard] first touch recorded: source=%s window=(%.1f,%.1f) natural=(%.1f,%.1f)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.618
l__unnamed_cfstring_.618:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.617
	.quad	83                              ; 0x53

	.section	__TEXT,__cstring,cstring_literals
l_.str.620:                             ; @.str.620
	.asciz	"touchesBegan"

l_.str.621:                             ; @.str.621
	.asciz	"sendEvent"

.zerofill __DATA,__bss,_gWindowSBpid,8,3 ; @gWindowSBpid
l_.str.624:                             ; @.str.624
	.asciz	"[touchguard] SpringBoard changed (pid %llu -> %llu): dropping stale window references"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.625
l__unnamed_cfstring_.625:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.624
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
l_OBJC_METH_VAR_NAME_.626:              ; @OBJC_METH_VAR_NAME_.626
	.asciz	"addObjectsFromArray:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.627
_OBJC_SELECTOR_REFERENCES_.627:
	.quad	l_OBJC_METH_VAR_NAME_.626

.zerofill __DATA,__bss,_gAppliedSBpid,8,3 ; @gAppliedSBpid
	.section	__TEXT,__cstring,cstring_literals
l_.str.629:                             ; @.str.629
	.asciz	"[]"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.630
l__unnamed_cfstring_.630:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.629
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.632:                             ; @.str.632
	.asciz	"apply state: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.633
l__unnamed_cfstring_.633:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.632
	.quad	15                              ; 0xf

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.634:              ; @OBJC_METH_VAR_NAME_.634
	.asciz	"dataUsingEncoding:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.635
_OBJC_SELECTOR_REFERENCES_.635:
	.quad	l_OBJC_METH_VAR_NAME_.634

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.636"
_OBJC_CLASSLIST_REFERENCES_$_.636:
	.quad	_OBJC_CLASS_$_NSJSONSerialization

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.637:              ; @OBJC_METH_VAR_NAME_.637
	.asciz	"JSONObjectWithData:options:error:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.638
_OBJC_SELECTOR_REFERENCES_.638:
	.quad	l_OBJC_METH_VAR_NAME_.637

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_
l__unnamed_nsconstantdoublenumber_:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x4038000000000000              ; double 24

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.639:              ; @OBJC_METH_VAR_NAME_.639
	.asciz	"stringValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.640
_OBJC_SELECTOR_REFERENCES_.640:
	.quad	l_OBJC_METH_VAR_NAME_.639

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.641:              ; @OBJC_METH_VAR_NAME_.641
	.asciz	"intValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.642
_OBJC_SELECTOR_REFERENCES_.642:
	.quad	l_OBJC_METH_VAR_NAME_.641

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.643"
_OBJC_CLASSLIST_REFERENCES_$_.643:
	.quad	_OBJC_CLASS_$_TouchGuardWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.644:              ; @OBJC_METH_VAR_NAME_.644
	.asciz	"initWithWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.645
_OBJC_SELECTOR_REFERENCES_.645:
	.quad	l_OBJC_METH_VAR_NAME_.644

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.646"
_OBJC_CLASSLIST_REFERENCES_$_.646:
	.quad	_OBJC_CLASS_$_UIScreen

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.647:              ; @OBJC_METH_VAR_NAME_.647
	.asciz	"mainScreen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.648
_OBJC_SELECTOR_REFERENCES_.648:
	.quad	l_OBJC_METH_VAR_NAME_.647

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.649:              ; @OBJC_METH_VAR_NAME_.649
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.650
_OBJC_SELECTOR_REFERENCES_.650:
	.quad	l_OBJC_METH_VAR_NAME_.649

	.section	__TEXT,__cstring,cstring_literals
l_.str.652:                             ; @.str.652
	.asciz	"TouchGuard window could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.653
l__unnamed_cfstring_.653:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.652
	.quad	38                              ; 0x26

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.654"
_OBJC_CLASSLIST_REFERENCES_$_.654:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.655:              ; @OBJC_METH_VAR_NAME_.655
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.656
_OBJC_SELECTOR_REFERENCES_.656:
	.quad	l_OBJC_METH_VAR_NAME_.655

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.657:              ; @OBJC_METH_VAR_NAME_.657
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.658
_OBJC_SELECTOR_REFERENCES_.658:
	.quad	l_OBJC_METH_VAR_NAME_.657

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.659:              ; @OBJC_METH_VAR_NAME_.659
	.asciz	"setOpaque:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.660
_OBJC_SELECTOR_REFERENCES_.660:
	.quad	l_OBJC_METH_VAR_NAME_.659

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.661:              ; @OBJC_METH_VAR_NAME_.661
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.662
_OBJC_SELECTOR_REFERENCES_.662:
	.quad	l_OBJC_METH_VAR_NAME_.661

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.663:              ; @OBJC_METH_VAR_NAME_.663
	.asciz	"setUserInteractionEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.664
_OBJC_SELECTOR_REFERENCES_.664:
	.quad	l_OBJC_METH_VAR_NAME_.663

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.665:              ; @OBJC_METH_VAR_NAME_.665
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.666
_OBJC_SELECTOR_REFERENCES_.666:
	.quad	l_OBJC_METH_VAR_NAME_.665

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.667"
_OBJC_CLASSLIST_REFERENCES_$_.667:
	.quad	_OBJC_CLASS_$_TouchGuardRootView

	.section	__TEXT,__cstring,cstring_literals
l_.str.669:                             ; @.str.669
	.asciz	"TouchGuard root view could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.670
l__unnamed_cfstring_.670:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.669
	.quad	41                              ; 0x29

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.671:              ; @OBJC_METH_VAR_NAME_.671
	.asciz	"setAutoresizingMask:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.672
_OBJC_SELECTOR_REFERENCES_.672:
	.quad	l_OBJC_METH_VAR_NAME_.671

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.673:              ; @OBJC_METH_VAR_NAME_.673
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.674
_OBJC_SELECTOR_REFERENCES_.674:
	.quad	l_OBJC_METH_VAR_NAME_.673

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.675"
_OBJC_CLASSLIST_REFERENCES_$_.675:
	.quad	_OBJC_CLASS_$_UILabel

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.676:              ; @OBJC_METH_VAR_NAME_.676
	.asciz	"colorWithRed:green:blue:alpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.677
_OBJC_SELECTOR_REFERENCES_.677:
	.quad	l_OBJC_METH_VAR_NAME_.676

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.678:              ; @OBJC_METH_VAR_NAME_.678
	.asciz	"whiteColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.679
_OBJC_SELECTOR_REFERENCES_.679:
	.quad	l_OBJC_METH_VAR_NAME_.678

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.680:              ; @OBJC_METH_VAR_NAME_.680
	.asciz	"setTextColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.681
_OBJC_SELECTOR_REFERENCES_.681:
	.quad	l_OBJC_METH_VAR_NAME_.680

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.682"
_OBJC_CLASSLIST_REFERENCES_$_.682:
	.quad	_OBJC_CLASS_$_UIFont

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.683:              ; @OBJC_METH_VAR_NAME_.683
	.asciz	"boldSystemFontOfSize:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.684
_OBJC_SELECTOR_REFERENCES_.684:
	.quad	l_OBJC_METH_VAR_NAME_.683

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.685:              ; @OBJC_METH_VAR_NAME_.685
	.asciz	"setFont:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.686
_OBJC_SELECTOR_REFERENCES_.686:
	.quad	l_OBJC_METH_VAR_NAME_.685

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.687:              ; @OBJC_METH_VAR_NAME_.687
	.asciz	"setTextAlignment:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.688
_OBJC_SELECTOR_REFERENCES_.688:
	.quad	l_OBJC_METH_VAR_NAME_.687

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.689:              ; @OBJC_METH_VAR_NAME_.689
	.asciz	"setNumberOfLines:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.690
_OBJC_SELECTOR_REFERENCES_.690:
	.quad	l_OBJC_METH_VAR_NAME_.689

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.691:              ; @OBJC_METH_VAR_NAME_.691
	.asciz	"setAdjustsFontSizeToFitWidth:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.692
_OBJC_SELECTOR_REFERENCES_.692:
	.quad	l_OBJC_METH_VAR_NAME_.691

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.693:              ; @OBJC_METH_VAR_NAME_.693
	.asciz	"setMinimumScaleFactor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.694
_OBJC_SELECTOR_REFERENCES_.694:
	.quad	l_OBJC_METH_VAR_NAME_.693

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.695:              ; @OBJC_METH_VAR_NAME_.695
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.696
_OBJC_SELECTOR_REFERENCES_.696:
	.quad	l_OBJC_METH_VAR_NAME_.695

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.697:              ; @OBJC_METH_VAR_NAME_.697
	.asciz	"setCornerRadius:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.698
_OBJC_SELECTOR_REFERENCES_.698:
	.quad	l_OBJC_METH_VAR_NAME_.697

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.699:              ; @OBJC_METH_VAR_NAME_.699
	.asciz	"setMasksToBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.700
_OBJC_SELECTOR_REFERENCES_.700:
	.quad	l_OBJC_METH_VAR_NAME_.699

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.701:              ; @OBJC_METH_VAR_NAME_.701
	.asciz	"setZPosition:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.702
_OBJC_SELECTOR_REFERENCES_.702:
	.quad	l_OBJC_METH_VAR_NAME_.701

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.704
l_.str.704:
	.short	9679                            ; 0x25cf
	.short	32                              ; 0x20
	.short	12524                           ; 0x30ec
	.short	12467                           ; 0x30b3
	.short	12540                           ; 0x30fc
	.short	12487                           ; 0x30c7
	.short	12451                           ; 0x30a3
	.short	12531                           ; 0x30f3
	.short	12464                           ; 0x30b0
	.short	20013                           ; 0x4e2d
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.705
l__unnamed_cfstring_.705:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.704
	.quad	10                              ; 0xa

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.706:              ; @OBJC_METH_VAR_NAME_.706
	.asciz	"setText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.707
_OBJC_SELECTOR_REFERENCES_.707:
	.quad	l_OBJC_METH_VAR_NAME_.706

	.section	__TEXT,__cstring,cstring_literals
l_.str.709:                             ; @.str.709
	.asciz	"[touchguard] window created: class=TouchGuardWindow level=%.0f bounds=%.0fx%.0f geometryChanged=%d blockerClass=TouchGuardBlockWindow fillClass=TouchGuardFillView level=%.0f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.710
l__unnamed_cfstring_.710:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.709
	.quad	173                             ; 0xad

	.section	__TEXT,__cstring,cstring_literals
l_.str.712:                             ; @.str.712
	.asciz	"window: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.713
l__unnamed_cfstring_.713:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.712
	.quad	10                              ; 0xa

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.714"
_OBJC_CLASSLIST_REFERENCES_$_.714:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.715:              ; @OBJC_METH_VAR_NAME_.715
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.716
_OBJC_SELECTOR_REFERENCES_.716:
	.quad	l_OBJC_METH_VAR_NAME_.715

	.section	__TEXT,__cstring,cstring_literals
l_.str.718:                             ; @.str.718
	.asciz	"windowSceneManager"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.719
l__unnamed_cfstring_.719:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.718
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.720:              ; @OBJC_METH_VAR_NAME_.720
	.asciz	"performSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.721
_OBJC_SELECTOR_REFERENCES_.721:
	.quad	l_OBJC_METH_VAR_NAME_.720

	.section	__TEXT,__cstring,cstring_literals
l_.str.723:                             ; @.str.723
	.asciz	"activeDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.724
l__unnamed_cfstring_.724:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.723
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.726:                             ; @.str.726
	.asciz	"embeddedDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.727
l__unnamed_cfstring_.727:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.726
	.quad	26                              ; 0x1a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.728
__unnamed_array_storage.728:
	.quad	l__unnamed_cfstring_.724
	.quad	l__unnamed_cfstring_.727

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.728

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.729"
_OBJC_CLASSLIST_REFERENCES_$_.729:
	.quad	_OBJC_CLASS_$_UIWindowScene

	.section	__TEXT,__cstring,cstring_literals
l_.str.731:                             ; @.str.731
	.asciz	"SBWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.732
l__unnamed_cfstring_.732:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.731
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.733:              ; @OBJC_METH_VAR_NAME_.733
	.asciz	"connectedScenes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.734
_OBJC_SELECTOR_REFERENCES_.734:
	.quad	l_OBJC_METH_VAR_NAME_.733

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.735:              ; @OBJC_METH_VAR_NAME_.735
	.asciz	"activationState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.736
_OBJC_SELECTOR_REFERENCES_.736:
	.quad	l_OBJC_METH_VAR_NAME_.735

	.section	__TEXT,__cstring,cstring_literals
l_.str.738:                             ; @.str.738
	.asciz	"[touchguard] FAILSAFE: %@ -> blocking window disabled (pass-through)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.739
l__unnamed_cfstring_.739:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.738
	.quad	68                              ; 0x44

	.section	__TEXT,__cstring,cstring_literals
l_.str.741:                             ; @.str.741
	.asciz	"[touchguard] window shown: class=TouchGuardWindow level=%.0f passive=%d (filled blockers level=%.0f)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.742
l__unnamed_cfstring_.742:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.741
	.quad	100                             ; 0x64

	.section	__TEXT,__cstring,cstring_literals
l_.str.744:                             ; @.str.744
	.asciz	"[touchguard] window hidden (complete pass-through)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.745
l__unnamed_cfstring_.745:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.744
	.quad	50                              ; 0x32

	.section	__TEXT,__cstring,cstring_literals
l_.str.747:                             ; @.str.747
	.asciz	"blockers: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.748
l__unnamed_cfstring_.748:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.747
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.750:                             ; @.str.750
	.asciz	"[touchguard] blocker update exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.751
l__unnamed_cfstring_.751:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.750
	.quad	41                              ; 0x29

	.section	__TEXT,__cstring,cstring_literals
l_.str.753:                             ; @.str.753
	.asciz	"window show/hide: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.754
l__unnamed_cfstring_.754:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.753
	.quad	20                              ; 0x14

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.755:              ; @OBJC_METH_VAR_NAME_.755
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.756
_OBJC_SELECTOR_REFERENCES_.756:
	.quad	l_OBJC_METH_VAR_NAME_.755

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.757"
_OBJC_CLASSLIST_REFERENCES_$_.757:
	.quad	_OBJC_CLASS_$_TouchGuardBlockWindow

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.758"
_OBJC_CLASSLIST_REFERENCES_$_.758:
	.quad	_OBJC_CLASS_$_NSException

	.section	__TEXT,__cstring,cstring_literals
l_.str.760:                             ; @.str.760
	.asciz	"TouchGuardBlocker"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.761
l__unnamed_cfstring_.761:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.760
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.763:                             ; @.str.763
	.asciz	"blocker window could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.764
l__unnamed_cfstring_.764:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.763
	.quad	35                              ; 0x23

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.765:              ; @OBJC_METH_VAR_NAME_.765
	.asciz	"raise:format:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.766
_OBJC_SELECTOR_REFERENCES_.766:
	.quad	l_OBJC_METH_VAR_NAME_.765

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.767"
_OBJC_CLASSLIST_REFERENCES_$_.767:
	.quad	_OBJC_CLASS_$_TouchGuardFillView

	.section	__TEXT,__cstring,cstring_literals
l_.str.769:                             ; @.str.769
	.asciz	"fill view could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.770
l__unnamed_cfstring_.770:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.769
	.quad	30                              ; 0x1e

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.771:              ; @OBJC_METH_VAR_NAME_.771
	.asciz	"setAlpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.772
_OBJC_SELECTOR_REFERENCES_.772:
	.quad	l_OBJC_METH_VAR_NAME_.771

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.773"
_OBJC_CLASSLIST_REFERENCES_$_.773:
	.quad	_OBJC_CLASS_$_CAShapeLayer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.774:              ; @OBJC_METH_VAR_NAME_.774
	.asciz	"CGColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.775
_OBJC_SELECTOR_REFERENCES_.775:
	.quad	l_OBJC_METH_VAR_NAME_.774

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.776:              ; @OBJC_METH_VAR_NAME_.776
	.asciz	"setFillColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.777
_OBJC_SELECTOR_REFERENCES_.777:
	.quad	l_OBJC_METH_VAR_NAME_.776

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.778:              ; @OBJC_METH_VAR_NAME_.778
	.asciz	"addSublayer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.779
_OBJC_SELECTOR_REFERENCES_.779:
	.quad	l_OBJC_METH_VAR_NAME_.778

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.780"
_OBJC_CLASSLIST_REFERENCES_$_.780:
	.quad	_OBJC_CLASS_$_CATransaction

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.781:              ; @OBJC_METH_VAR_NAME_.781
	.asciz	"begin"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.782
_OBJC_SELECTOR_REFERENCES_.782:
	.quad	l_OBJC_METH_VAR_NAME_.781

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.783:              ; @OBJC_METH_VAR_NAME_.783
	.asciz	"setDisableActions:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.784
_OBJC_SELECTOR_REFERENCES_.784:
	.quad	l_OBJC_METH_VAR_NAME_.783

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.785:              ; @OBJC_METH_VAR_NAME_.785
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.786
_OBJC_SELECTOR_REFERENCES_.786:
	.quad	l_OBJC_METH_VAR_NAME_.785

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.787"
_OBJC_CLASSLIST_REFERENCES_$_.787:
	.quad	_OBJC_CLASS_$_UIBezierPath

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.788:              ; @OBJC_METH_VAR_NAME_.788
	.asciz	"bezierPathWithRect:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.789
_OBJC_SELECTOR_REFERENCES_.789:
	.quad	l_OBJC_METH_VAR_NAME_.788

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.790:              ; @OBJC_METH_VAR_NAME_.790
	.asciz	"CGPath"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.791
_OBJC_SELECTOR_REFERENCES_.791:
	.quad	l_OBJC_METH_VAR_NAME_.790

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.792:              ; @OBJC_METH_VAR_NAME_.792
	.asciz	"setPath:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.793
_OBJC_SELECTOR_REFERENCES_.793:
	.quad	l_OBJC_METH_VAR_NAME_.792

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.794:              ; @OBJC_METH_VAR_NAME_.794
	.asciz	"setStrokeColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.795
_OBJC_SELECTOR_REFERENCES_.795:
	.quad	l_OBJC_METH_VAR_NAME_.794

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.796:              ; @OBJC_METH_VAR_NAME_.796
	.asciz	"setLineWidth:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.797
_OBJC_SELECTOR_REFERENCES_.797:
	.quad	l_OBJC_METH_VAR_NAME_.796

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.798:              ; @OBJC_METH_VAR_NAME_.798
	.asciz	"commit"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.799
_OBJC_SELECTOR_REFERENCES_.799:
	.quad	l_OBJC_METH_VAR_NAME_.798

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.800:              ; @OBJC_METH_VAR_NAME_.800
	.asciz	"flush"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.801
_OBJC_SELECTOR_REFERENCES_.801:
	.quad	l_OBJC_METH_VAR_NAME_.800

	.section	__TEXT,__cstring,cstring_literals
l_.str.803:                             ; @.str.803
	.asciz	"filled blockers: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.804
l__unnamed_cfstring_.804:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.803
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.806:                             ; @.str.806
	.asciz	"[touchguard] filled blocker setup failed -> pass-through: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.807
l__unnamed_cfstring_.807:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.806
	.quad	60                              ; 0x3c

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.809
l_.str.809:
	.short	9679                            ; 0x25cf
	.short	32                              ; 0x20
	.short	12524                           ; 0x30ec
	.short	12467                           ; 0x30b3
	.short	12540                           ; 0x30fc
	.short	12487                           ; 0x30c7
	.short	12451                           ; 0x30a3
	.short	12531                           ; 0x30f3
	.short	12464                           ; 0x30b0
	.short	20013                           ; 0x4e2d
	.short	32                              ; 0x20
	.short	27531                           ; 0x6b8b
	.short	12426                           ; 0x308a
	.short	32                              ; 0x20
	.short	37                              ; 0x25
	.short	100                             ; 0x64
	.short	32                              ; 0x20
	.short	31186                           ; 0x79d2
	.short	65288                           ; 0xff08
	.short	30011                           ; 0x753b
	.short	38754                           ; 0x9762
	.short	12479                           ; 0x30bf
	.short	12483                           ; 0x30c3
	.short	12503                           ; 0x30d7
	.short	12399                           ; 0x306f
	.short	35352                           ; 0x8a18
	.short	37682                           ; 0x9332
	.short	12373                           ; 0x3055
	.short	12428                           ; 0x308c
	.short	12414                           ; 0x307e
	.short	12377                           ; 0x3059
	.short	65289                           ; 0xff09
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.810
l__unnamed_cfstring_.810:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.809
	.quad	32                              ; 0x20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.811:              ; @OBJC_METH_VAR_NAME_.811
	.asciz	"safeAreaInsets"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.812
_OBJC_SELECTOR_REFERENCES_.812:
	.quad	l_OBJC_METH_VAR_NAME_.811

	.section	__TEXT,__cstring,cstring_literals
l_.str.814:                             ; @.str.814
	.asciz	"TouchGuard timer could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.815
l__unnamed_cfstring_.815:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.814
	.quad	37                              ; 0x25

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.817
___block_literal_global.817:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tg_start_timer_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.819:                             ; @.str.819
	.asciz	"[touchguard] script capture deadline reached (auto-stop)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.820
l__unnamed_cfstring_.820:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.819
	.quad	56                              ; 0x38

	.section	__TEXT,__cstring,cstring_literals
l_.str.822:                             ; @.str.822
	.asciz	"[touchguard] recording deadline reached (auto-stop)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.823
l__unnamed_cfstring_.823:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.822
	.quad	51                              ; 0x33

	.section	__TEXT,__cstring,cstring_literals
l_.str.825:                             ; @.str.825
	.asciz	"timer: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.826
l__unnamed_cfstring_.826:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.825
	.quad	9                               ; 0x9

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.828
___block_literal_global.828:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tg_schedule_rings_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.830:                             ; @.str.830
	.asciz	"rings: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.831
l__unnamed_cfstring_.831:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.830
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.833:                             ; @.str.833
	.asciz	"[touchguard] ring update exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.834
l__unnamed_cfstring_.834:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.833
	.quad	38                              ; 0x26

	.section	__TEXT,__cstring,cstring_literals
l_.str.836:                             ; @.str.836
	.asciz	"debug rings: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.837
l__unnamed_cfstring_.837:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.836
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.839:                             ; @.str.839
	.asciz	"[touchguard] debug rings disabled after error: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.840
l__unnamed_cfstring_.840:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.839
	.quad	49                              ; 0x31

	.section	__TEXT,__cstring,cstring_literals
l_.str.842:                             ; @.str.842
	.asciz	"UIApplication"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.843
l__unnamed_cfstring_.843:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.842
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.844:                             ; @.str.844
	.asciz	"UIApplication"

l_.str.845:                             ; @.str.845
	.asciz	"sendEvent:"

l_.str.847:                             ; @.str.847
	.asciz	"[touchguard] sendEvent hook unavailable (UIApplication/sendEvent: not found)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.848
l__unnamed_cfstring_.848:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.847
	.quad	76                              ; 0x4c

	.section	__TEXT,__cstring,cstring_literals
l_.str.849:                             ; @.str.849
	.asciz	"class_getInstanceMethod"

l_.str.850:                             ; @.str.850
	.asciz	"method_getImplementation"

l_.str.852:                             ; @.str.852
	.asciz	"[touchguard] sendEvent hook unavailable (no original IMP)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.853
l__unnamed_cfstring_.853:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.852
	.quad	57                              ; 0x39

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.854:              ; @OBJC_METH_VAR_NAME_.854
	.asciz	"sendEvent:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.855
_OBJC_SELECTOR_REFERENCES_.855:
	.quad	l_OBJC_METH_VAR_NAME_.854

	.section	__TEXT,__cstring,cstring_literals
l_.str.857:                             ; @.str.857
	.asciz	"[touchguard] sendEvent hook install failed (MSHookMessageEx returned no original)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.858
l__unnamed_cfstring_.858:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.857
	.quad	81                              ; 0x51

	.section	__TEXT,__cstring,cstring_literals
l_.str.860:                             ; @.str.860
	.asciz	"sendEvent hook install did not replace the method IMP (see [HOOK] log)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.861
l__unnamed_cfstring_.861:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.860
	.quad	70                              ; 0x46

	.section	__TEXT,__cstring,cstring_literals
l_.str.863:                             ; @.str.863
	.asciz	"[touchguard] sendEvent hook install failed: method IMP unchanged (orig=0x%llx cur=0x%llx) - see [HOOK] log"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.864
l__unnamed_cfstring_.864:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.863
	.quad	106                             ; 0x6a

	.section	__TEXT,__cstring,cstring_literals
l_.str.866:                             ; @.str.866
	.asciz	"[touchguard] SpringBoard UIApplication sendEvent: observation hook installed (orig=0x%llx gate=0x%llx)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.867
l__unnamed_cfstring_.867:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.866
	.quad	102                             ; 0x66

	.section	__TEXT,__cstring,cstring_literals
l_.str.868:                             ; @.str.868
	.asciz	"class_replaceMethod"

l_.str.869:                             ; @.str.869
	.asciz	"v24@0:8@16"

l_.str.871:                             ; @.str.871
	.asciz	"sendEvent hook could not be enabled (class_replaceMethod verification failed)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.872
l__unnamed_cfstring_.872:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.871
	.quad	77                              ; 0x4d

	.section	__TEXT,__cstring,cstring_literals
l_.str.874:                             ; @.str.874
	.asciz	"[touchguard] sendEvent hook enable failed: prev=0x%llx cur=0x%llx target=0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.875
l__unnamed_cfstring_.875:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.874
	.quad	79                              ; 0x4f

	.section	__TEXT,__cstring,cstring_literals
l_.str.877:                             ; @.str.877
	.asciz	"[touchguard] sendEvent observation enabled for recording (events are swallowed until stop)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.878
l__unnamed_cfstring_.878:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.877
	.quad	90                              ; 0x5a

	.section	__TEXT,__cstring,cstring_literals
l_.str.880:                             ; @.str.880
	.asciz	"[touchguard] sendEvent hook disable verification failed: prev=0x%llx cur=0x%llx orig=0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.881
l__unnamed_cfstring_.881:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.880
	.quad	91                              ; 0x5b

	.section	__TEXT,__cstring,cstring_literals
l_.str.883:                             ; @.str.883
	.asciz	"[touchguard] sendEvent observation disabled (original IMP restored)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.884
l__unnamed_cfstring_.884:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.883
	.quad	67                              ; 0x43

	.section	__TEXT,__cstring,cstring_literals
l_.str.886:                             ; @.str.886
	.asciz	"sendEvent hook: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.887
l__unnamed_cfstring_.887:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.886
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.889:                             ; @.str.889
	.asciz	"[touchguard] sendEvent hook error: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.890
l__unnamed_cfstring_.890:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.889
	.quad	37                              ; 0x25

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.891:              ; @OBJC_METH_VAR_NAME_.891
	.asciz	"type"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.892
_OBJC_SELECTOR_REFERENCES_.892:
	.quad	l_OBJC_METH_VAR_NAME_.891

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.893:              ; @OBJC_METH_VAR_NAME_.893
	.asciz	"allTouches"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.894
_OBJC_SELECTOR_REFERENCES_.894:
	.quad	l_OBJC_METH_VAR_NAME_.893

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.895:              ; @OBJC_METH_VAR_NAME_.895
	.asciz	"allObjects"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.896
_OBJC_SELECTOR_REFERENCES_.896:
	.quad	l_OBJC_METH_VAR_NAME_.895

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.897:              ; @OBJC_METH_VAR_NAME_.897
	.asciz	"phase"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.898
_OBJC_SELECTOR_REFERENCES_.898:
	.quad	l_OBJC_METH_VAR_NAME_.897

	.section	__TEXT,__cstring,cstring_literals
l_.str.900:                             ; @.str.900
	.asciz	"hit-test/touch handler failure (failures=%d)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.901
l__unnamed_cfstring_.901:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.900
	.quad	44                              ; 0x2c

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.902:              ; @OBJC_METH_VAR_NAME_.902
	.asciz	"dataWithJSONObject:options:error:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.903
_OBJC_SELECTOR_REFERENCES_.903:
	.quad	l_OBJC_METH_VAR_NAME_.902

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.904:              ; @OBJC_METH_VAR_NAME_.904
	.asciz	"initWithData:encoding:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.905
_OBJC_SELECTOR_REFERENCES_.905:
	.quad	l_OBJC_METH_VAR_NAME_.904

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
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.906"
_OBJC_CLASSLIST_REFERENCES_$_.906:
	.quad	_OBJC_CLASS_$_UIDevice

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.907:              ; @OBJC_METH_VAR_NAME_.907
	.asciz	"currentDevice"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.908
_OBJC_SELECTOR_REFERENCES_.908:
	.quad	l_OBJC_METH_VAR_NAME_.907

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.909:              ; @OBJC_METH_VAR_NAME_.909
	.asciz	"beginGeneratingDeviceOrientationNotifications"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.910
_OBJC_SELECTOR_REFERENCES_.910:
	.quad	l_OBJC_METH_VAR_NAME_.909

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.911:              ; @OBJC_METH_VAR_NAME_.911
	.asciz	"orientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.912
_OBJC_SELECTOR_REFERENCES_.912:
	.quad	l_OBJC_METH_VAR_NAME_.911

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.913:              ; @OBJC_METH_VAR_NAME_.913
	.asciz	"statusBarOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.914
_OBJC_SELECTOR_REFERENCES_.914:
	.quad	l_OBJC_METH_VAR_NAME_.913

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.915:              ; @OBJC_METH_VAR_NAME_.915
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.916
_OBJC_SELECTOR_REFERENCES_.916:
	.quad	l_OBJC_METH_VAR_NAME_.915

	.section	__TEXT,__cstring,cstring_literals
l_.str.918:                             ; @.str.918
	.asciz	"FBSOrientationObserver"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.919
l__unnamed_cfstring_.919:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.918
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.920:              ; @OBJC_METH_VAR_NAME_.920
	.asciz	"interfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.921
_OBJC_SELECTOR_REFERENCES_.921:
	.quad	l_OBJC_METH_VAR_NAME_.920

	.section	__TEXT,__cstring,cstring_literals
l_.str.923:                             ; @.str.923
	.asciz	"last"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.924
l__unnamed_cfstring_.924:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.923
	.quad	4                               ; 0x4

.zerofill __DATA,__bss,_gLastPrefEnabled,1,0 ; @gLastPrefEnabled
	.section	__TEXT,__cstring,cstring_literals
l_.str.926:                             ; @.str.926
	.asciz	"[touchguard] failsafe cleared by settings change"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.927
l__unnamed_cfstring_.927:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.926
	.quad	48                              ; 0x30

	.section	__TEXT,__cstring,cstring_literals
l_.str.929:                             ; @.str.929
	.asciz	"prefs handler: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.930
l__unnamed_cfstring_.930:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.929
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
	.p2align	2, 0x0                          ; @switch.table.tg_refresh_geometry.933
l_switch.table.tg_refresh_geometry.933:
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
