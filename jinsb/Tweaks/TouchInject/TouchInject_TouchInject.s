	.build_version ios, 15, 0	sdk_version 26, 5
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[TouchInjectTestView touchesBegan:withEvent:]
"-[TouchInjectTestView touchesBegan:withEvent:]": ; @"\01-[TouchInjectTestView touchesBegan:withEvent:]"
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception0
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
Ltmp0:
	mov	x0, x19
	mov	w1, #0                          ; =0x0
	bl	_ti_test_touch
Ltmp1:
LBB0_1:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1995
	brk	#0xc471
Ltmp1995:
	b	_objc_release
LBB0_2:
Ltmp2:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB0_1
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
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Lfunc_end0-Ltmp1               ;   Call between Ltmp1 and Lfunc_end0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end0:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1996:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1996
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function ti_test_touch
_ti_test_touch:                         ; @ti_test_touch
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception1
; %bb.0:
	pacibsp
	sub	sp, sp, #416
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
	mov	x20, x1
	mov	x19, x0
Lloh0:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2:
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	bl	_objc_retain
Lloh3:
	adrp	x0, _gLock@PAGE
Lloh4:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_trylock
	cbnz	w0, LBB1_58
; %bb.1:
Lloh5:
	adrp	x8, _gState@PAGE
Lloh6:
	add	x8, x8, _gState@PAGEOFF
	ldp	d8, d9, [x8]
	ldr	w10, [x8, #16]
	ldp	w9, w21, [x8, #40]
	stp	w9, w10, [sp, #40]              ; 8-byte Folded Spill
Lloh7:
	adrp	x0, _gLock@PAGE
Lloh8:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	fmov	d0, #1.00000000
	fcmp	d8, d0
	fccmp	d9, d0, #4, gt
	ccmp	w21, #0, #4, gt
	b.eq	LBB1_58
; %bb.2:
Lloh9:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.365@PAGE
Lloh10:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.365@PAGEOFF]
Ltmp3:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp4:
; %bb.3:
Ltmp5:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp6:
; %bb.4:
	tbnz	w0, #0, LBB1_8
; %bb.5:
Lloh11:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.245@PAGE
Lloh12:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.245@PAGEOFF]
Ltmp7:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp8:
; %bb.6:
Ltmp9:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp10:
; %bb.7:
	tbz	w0, #0, LBB1_58
LBB1_8:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
	mov	x0, x19
	bl	_objc_retain
Lloh13:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.367@PAGE
Lloh14:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.367@PAGEOFF]
Ltmp12:
	add	x2, sp, #80
	add	x3, sp, #144
	mov	x0, x19
	str	x1, [sp, #32]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp13:
; %bb.9:
	mov	x24, x0
	cbz	x0, LBB1_39
; %bb.10:
	ldr	x8, [sp, #96]
	ldr	x28, [x8]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.369@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.371@PAGE
	mov	x22, #9218868437227405311       ; =0x7fefffffffffffff
	mov	x23, #9218868437227405312       ; =0x7ff0000000000000
LBB1_11:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB1_12 Depth 2
	mov	x21, #0                         ; =0x0
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.369@PAGEOFF]
	ldr	x26, [x9, _OBJC_SELECTOR_REFERENCES_.371@PAGEOFF]
LBB1_12:                                ;   Parent Loop BB1_11 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB1_14
; %bb.13:                               ;   in Loop: Header=BB1_12 Depth=2
Ltmp15:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp16:
LBB1_14:                                ;   in Loop: Header=BB1_12 Depth=2
	ldr	x8, [sp, #88]
	add	x8, x8, x21, lsl #3
	ldr	x27, [x8]
	mov	x0, x27
	bl	_objc_retain
Ltmp18:
	mov	x0, x27
	mov	x1, x25
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp19:
; %bb.15:                               ;   in Loop: Header=BB1_12 Depth=2
	mov.16b	v10, v0
	mov.16b	v11, v1
	fmov	x8, d11
	fmov	x9, d10
	and	x9, x9, #0x7fffffffffffffff
	and	x8, x8, #0x7fffffffffffffff
	cmp	x8, x22
	cset	w8, gt
	cmp	x9, x22
	b.gt	LBB1_17
; %bb.16:                               ;   in Loop: Header=BB1_12 Depth=2
	tbz	w8, #0, LBB1_32
LBB1_17:                                ;   in Loop: Header=BB1_12 Depth=2
Ltmp21:
	mov	x0, x27
	mov	x1, x26
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp22:
; %bb.18:                               ;   in Loop: Header=BB1_12 Depth=2
	mov.16b	v10, v0
	fmov	x8, d10
	and	x8, x8, #0x7fffffffffffffff
	cmp	x8, x22
	b.le	LBB1_20
LBB1_19:                                ;   in Loop: Header=BB1_12 Depth=2
Ltmp51:
	mov	x0, x27
	bl	_objc_release
Ltmp52:
	b	LBB1_22
LBB1_20:                                ;   in Loop: Header=BB1_12 Depth=2
	mov.16b	v11, v1
	fmov	x8, d11
	and	x8, x8, #0x7fffffffffffffff
	cmp	x8, x23
	b.lt	LBB1_32
; %bb.21:                               ;   in Loop: Header=BB1_12 Depth=2
Ltmp49:
	mov	x0, x27
	bl	_objc_release
Ltmp50:
LBB1_22:                                ;   in Loop: Header=BB1_12 Depth=2
	add	x21, x21, #1
	cmp	x24, x21
	b.ne	LBB1_12
	b	LBB1_29
LBB1_23:                                ;   in Loop: Header=BB1_12 Depth=2
Ltmp23:
	cmp	w1, #1
	b.ne	LBB1_27
; %bb.24:                               ;   in Loop: Header=BB1_12 Depth=2
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB1_19
LBB1_25:                                ;   in Loop: Header=BB1_12 Depth=2
Ltmp20:
	cmp	w1, #1
	b.ne	LBB1_27
; %bb.26:                               ;   in Loop: Header=BB1_12 Depth=2
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB1_17
LBB1_27:                                ;   in Loop: Header=BB1_12 Depth=2
	cmp	w1, #1
	b.ne	LBB1_68
; %bb.28:                               ;   in Loop: Header=BB1_12 Depth=2
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB1_22
LBB1_29:                                ;   in Loop: Header=BB1_11 Depth=1
Ltmp53:
	add	x2, sp, #80
	add	x3, sp, #144
	mov	x0, x19
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp54:
; %bb.30:                               ;   in Loop: Header=BB1_11 Depth=1
	mov	x24, x0
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.369@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.371@PAGE
	cbnz	x0, LBB1_11
; %bb.31:
Ltmp56:
	mov	x0, x19
	bl	_objc_release
Ltmp57:
	b	LBB1_58
LBB1_32:
Ltmp24:
	mov	x0, x27
	bl	_objc_release
Ltmp25:
; %bb.33:
Ltmp26:
	mov	x0, x19
	bl	_objc_release
Ltmp27:
; %bb.34:
	stp	xzr, xzr, [sp, #64]
	stp	xzr, xzr, [sp, #48]
Ltmp28:
	add	x2, sp, #72
	add	x3, sp, #64
	ldp	w0, w1, [sp, #40]               ; 8-byte Folded Reload
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_ti_window_to_natural
Ltmp29:
; %bb.35:
	ldp	d3, d2, [sp, #64]
Ltmp30:
	add	x1, sp, #56
	add	x2, sp, #48
	ldr	w0, [sp, #44]                   ; 4-byte Folded Reload
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_ti_natural_to_logical
Ltmp31:
; %bb.36:
Ltmp32:
Lloh15:
	adrp	x0, _gLock@PAGE
Lloh16:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_trylock
Ltmp33:
; %bb.37:
	cbz	w0, LBB1_40
; %bb.38:
	mov	x21, #0                         ; =0x0
	b	LBB1_48
LBB1_39:
Ltmp58:
	mov	x0, x19
	bl	_objc_release
Ltmp59:
	b	LBB1_58
LBB1_40:
Lloh17:
	adrp	x8, _gState@PAGE+352
Lloh18:
	add	x8, x8, _gState@PAGEOFF+352
	cmp	w20, #1
	b.gt	LBB1_43
; %bb.41:
	cbnz	w20, LBB1_45
; %bb.42:
	ldr	q0, [x8]
	mov	w9, #1                          ; =0x1
	dup.2d	v1, x9
	add.2d	v0, v0, v1
	str	q0, [x8]
	b	LBB1_47
LBB1_43:
	cmp	w20, #2
	b.ne	LBB1_46
; %bb.44:
	adrp	x9, _gState@PAGE+376
	ldr	x10, [x9, _gState@PAGEOFF+376]
	add	x10, x10, #1
	str	x10, [x9, _gState@PAGEOFF+376]
	b	LBB1_47
LBB1_45:
	adrp	x9, _gState@PAGE+368
	ldr	x10, [x9, _gState@PAGEOFF+368]
	add	x10, x10, #1
	str	x10, [x9, _gState@PAGEOFF+368]
	b	LBB1_47
LBB1_46:
	adrp	x9, _gState@PAGE+384
	ldr	x10, [x9, _gState@PAGEOFF+384]
	add	x10, x10, #1
	str	x10, [x9, _gState@PAGEOFF+384]
LBB1_47:
	stp	d10, d11, [x8, #40]
	ldp	d1, d0, [sp, #64]
	stp	d0, d1, [x8, #56]
	ldp	d1, d0, [sp, #48]
	stp	d0, d1, [x8, #72]
	mov	w9, #1                          ; =0x1
	stp	w20, w9, [x8, #88]
	ldr	x21, [x8]
Ltmp34:
Lloh19:
	adrp	x0, _gLock@PAGE
Lloh20:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp35:
LBB1_48:
	cmp	w20, #3
	b.eq	LBB1_50
; %bb.49:
	tbnz	w20, #0, LBB1_58
LBB1_50:
	ldp	d9, d8, [sp, #48]
Ltmp36:
Lloh21:
	adrp	x0, _gLock@PAGE
Lloh22:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_trylock
Ltmp37:
; %bb.51:
	cbnz	w0, LBB1_58
; %bb.52:
Lloh23:
	adrp	x8, _gTestLabel@PAGE
Lloh24:
	ldr	x20, [x8, _gTestLabel@PAGEOFF]
	mov	x0, x20
	bl	_objc_retain
Ltmp38:
Lloh25:
	adrp	x0, _gLock@PAGE
Lloh26:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp39:
; %bb.53:
	cbz	x20, LBB1_58
; %bb.54:
Lloh27:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh28:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Lloh29:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.131@PAGE
Lloh30:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.131@PAGEOFF]
Ltmp40:
	stp	d8, d9, [sp, #8]
	str	x21, [sp]
Lloh31:
	adrp	x2, l__unnamed_cfstring_.374@PAGE
Lloh32:
	add	x2, x2, l__unnamed_cfstring_.374@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp41:
; %bb.55:
	mov	x21, x0
Lloh33:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.376@PAGE
Lloh34:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.376@PAGEOFF]
Ltmp42:
	mov	x0, x20
	mov	x2, x21
	bl	_objc_msgSend
Ltmp43:
; %bb.56:
Ltmp45:
	mov	x0, x21
	bl	_objc_release
Ltmp46:
LBB1_57:
Ltmp47:
	mov	x0, x20
	bl	_objc_release
Ltmp48:
LBB1_58:
Ltmp60:
	mov	x0, x19
	bl	_objc_release
Ltmp61:
; %bb.59:
	ldur	x8, [x29, #-128]
Lloh35:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh36:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh37:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB1_61
; %bb.60:
	ldp	x29, x30, [sp, #400]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #384]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #368]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #352]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #336]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #320]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #304]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #288]            ; 16-byte Folded Reload
	add	sp, sp, #416
	retab
LBB1_61:
	bl	___stack_chk_fail
LBB1_62:
Ltmp44:
	cmp	w1, #1
	b.ne	LBB1_71
; %bb.63:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB1_57
LBB1_64:
Ltmp55:
	b	LBB1_68
LBB1_65:
Ltmp14:
	b	LBB1_68
LBB1_66:
Ltmp11:
	b	LBB1_68
LBB1_67:
Ltmp17:
LBB1_68:
	cmp	w1, #1
	b.ne	LBB1_71
; %bb.69:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB1_58
LBB1_70:
Ltmp62:
LBB1_71:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh3, Lloh4
	.loh AdrpLdrGotLdr	Lloh0, Lloh1, Lloh2
	.loh AdrpAdd	Lloh7, Lloh8
	.loh AdrpAdd	Lloh5, Lloh6
	.loh AdrpLdr	Lloh9, Lloh10
	.loh AdrpLdr	Lloh11, Lloh12
	.loh AdrpLdr	Lloh13, Lloh14
	.loh AdrpAdd	Lloh15, Lloh16
	.loh AdrpAdd	Lloh17, Lloh18
	.loh AdrpAdd	Lloh19, Lloh20
	.loh AdrpAdd	Lloh21, Lloh22
	.loh AdrpAdd	Lloh25, Lloh26
	.loh AdrpLdr	Lloh23, Lloh24
	.loh AdrpAdd	Lloh31, Lloh32
	.loh AdrpLdr	Lloh29, Lloh30
	.loh AdrpAdrp	Lloh27, Lloh29
	.loh AdrpLdr	Lloh27, Lloh28
	.loh AdrpLdr	Lloh33, Lloh34
	.loh AdrpLdrGotLdr	Lloh35, Lloh36, Lloh37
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
	.uleb128 Ltmp10-Ltmp3                   ;   Call between Ltmp3 and Ltmp10
	.uleb128 Ltmp11-Lfunc_begin1            ;     jumps to Ltmp11
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp10-Lfunc_begin1            ; >> Call Site 3 <<
	.uleb128 Ltmp12-Ltmp10                  ;   Call between Ltmp10 and Ltmp12
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp12-Lfunc_begin1            ; >> Call Site 4 <<
	.uleb128 Ltmp13-Ltmp12                  ;   Call between Ltmp12 and Ltmp13
	.uleb128 Ltmp14-Lfunc_begin1            ;     jumps to Ltmp14
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp15-Lfunc_begin1            ; >> Call Site 5 <<
	.uleb128 Ltmp16-Ltmp15                  ;   Call between Ltmp15 and Ltmp16
	.uleb128 Ltmp17-Lfunc_begin1            ;     jumps to Ltmp17
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp16-Lfunc_begin1            ; >> Call Site 6 <<
	.uleb128 Ltmp18-Ltmp16                  ;   Call between Ltmp16 and Ltmp18
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp18-Lfunc_begin1            ; >> Call Site 7 <<
	.uleb128 Ltmp19-Ltmp18                  ;   Call between Ltmp18 and Ltmp19
	.uleb128 Ltmp20-Lfunc_begin1            ;     jumps to Ltmp20
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp21-Lfunc_begin1            ; >> Call Site 8 <<
	.uleb128 Ltmp22-Ltmp21                  ;   Call between Ltmp21 and Ltmp22
	.uleb128 Ltmp23-Lfunc_begin1            ;     jumps to Ltmp23
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp51-Lfunc_begin1            ; >> Call Site 9 <<
	.uleb128 Ltmp50-Ltmp51                  ;   Call between Ltmp51 and Ltmp50
	.uleb128 Ltmp62-Lfunc_begin1            ;     jumps to Ltmp62
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp50-Lfunc_begin1            ; >> Call Site 10 <<
	.uleb128 Ltmp53-Ltmp50                  ;   Call between Ltmp50 and Ltmp53
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp53-Lfunc_begin1            ; >> Call Site 11 <<
	.uleb128 Ltmp54-Ltmp53                  ;   Call between Ltmp53 and Ltmp54
	.uleb128 Ltmp55-Lfunc_begin1            ;     jumps to Ltmp55
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp56-Lfunc_begin1            ; >> Call Site 12 <<
	.uleb128 Ltmp37-Ltmp56                  ;   Call between Ltmp56 and Ltmp37
	.uleb128 Ltmp62-Lfunc_begin1            ;     jumps to Ltmp62
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp37-Lfunc_begin1            ; >> Call Site 13 <<
	.uleb128 Ltmp38-Ltmp37                  ;   Call between Ltmp37 and Ltmp38
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp38-Lfunc_begin1            ; >> Call Site 14 <<
	.uleb128 Ltmp39-Ltmp38                  ;   Call between Ltmp38 and Ltmp39
	.uleb128 Ltmp62-Lfunc_begin1            ;     jumps to Ltmp62
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp40-Lfunc_begin1            ; >> Call Site 15 <<
	.uleb128 Ltmp43-Ltmp40                  ;   Call between Ltmp40 and Ltmp43
	.uleb128 Ltmp44-Lfunc_begin1            ;     jumps to Ltmp44
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp45-Lfunc_begin1            ; >> Call Site 16 <<
	.uleb128 Ltmp61-Ltmp45                  ;   Call between Ltmp45 and Ltmp61
	.uleb128 Ltmp62-Lfunc_begin1            ;     jumps to Ltmp62
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp61-Lfunc_begin1            ; >> Call Site 17 <<
	.uleb128 Lfunc_end1-Ltmp61              ;   Call between Ltmp61 and Lfunc_end1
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
Ltmp1997:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1997
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[TouchInjectTestView touchesMoved:withEvent:]
"-[TouchInjectTestView touchesMoved:withEvent:]": ; @"\01-[TouchInjectTestView touchesMoved:withEvent:]"
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception2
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
Ltmp63:
	mov	x0, x19
	mov	w1, #1                          ; =0x1
	bl	_ti_test_touch
Ltmp64:
LBB2_1:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1998
	brk	#0xc471
Ltmp1998:
	b	_objc_release
LBB2_2:
Ltmp65:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB2_1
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
	.uleb128 Ltmp63-Lfunc_begin2            ;   Call between Lfunc_begin2 and Ltmp63
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp63-Lfunc_begin2            ; >> Call Site 2 <<
	.uleb128 Ltmp64-Ltmp63                  ;   Call between Ltmp63 and Ltmp64
	.uleb128 Ltmp65-Lfunc_begin2            ;     jumps to Ltmp65
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp64-Lfunc_begin2            ; >> Call Site 3 <<
	.uleb128 Lfunc_end2-Ltmp64              ;   Call between Ltmp64 and Lfunc_end2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end2:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1999:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1999
Lttbase2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[TouchInjectTestView touchesEnded:withEvent:]
"-[TouchInjectTestView touchesEnded:withEvent:]": ; @"\01-[TouchInjectTestView touchesEnded:withEvent:]"
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception3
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
Ltmp66:
	mov	x0, x19
	mov	w1, #2                          ; =0x2
	bl	_ti_test_touch
Ltmp67:
LBB3_1:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2000
	brk	#0xc471
Ltmp2000:
	b	_objc_release
LBB3_2:
Ltmp68:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB3_1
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
	.uleb128 Ltmp66-Lfunc_begin3            ;   Call between Lfunc_begin3 and Ltmp66
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp66-Lfunc_begin3            ; >> Call Site 2 <<
	.uleb128 Ltmp67-Ltmp66                  ;   Call between Ltmp66 and Ltmp67
	.uleb128 Ltmp68-Lfunc_begin3            ;     jumps to Ltmp68
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp67-Lfunc_begin3            ; >> Call Site 3 <<
	.uleb128 Lfunc_end3-Ltmp67              ;   Call between Ltmp67 and Lfunc_end3
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end3:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2001:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2001
Lttbase3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[TouchInjectTestView touchesCancelled:withEvent:]
"-[TouchInjectTestView touchesCancelled:withEvent:]": ; @"\01-[TouchInjectTestView touchesCancelled:withEvent:]"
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
Ltmp69:
	mov	x0, x19
	mov	w1, #3                          ; =0x3
	bl	_ti_test_touch
Ltmp70:
LBB4_1:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2002
	brk	#0xc471
Ltmp2002:
	b	_objc_release
LBB4_2:
Ltmp71:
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
	.uleb128 Ltmp69-Lfunc_begin4            ;   Call between Lfunc_begin4 and Ltmp69
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp69-Lfunc_begin4            ; >> Call Site 2 <<
	.uleb128 Ltmp70-Ltmp69                  ;   Call between Ltmp69 and Ltmp70
	.uleb128 Ltmp71-Lfunc_begin4            ;     jumps to Ltmp71
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp70-Lfunc_begin4            ; >> Call Site 3 <<
	.uleb128 Lfunc_end4-Ltmp70              ;   Call between Ltmp70 and Lfunc_end4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end4:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2003:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2003
Lttbase4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchinject_status             ; -- Begin function touchinject_status
	.p2align	2
_touchinject_status:                    ; @touchinject_status
Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception5
; %bb.0:
	pacibsp
	stp	d9, d8, [sp, #-112]!            ; 16-byte Folded Spill
	stp	x28, x27, [sp, #16]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	sub	sp, sp, #832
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
Lloh38:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh39:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh40:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
Ltmp72:
	bl	_ti_drop_stale_test_window
Ltmp73:
; %bb.1:
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
Lloh41:
	adrp	x9, _g_rl_ready@GOTPAGE
Lloh42:
	ldr	x9, [x9, _g_rl_ready@GOTPAGEOFF]
Lloh43:
	ldr	w9, [x9]
Lloh44:
	adrp	x10, _g_inj_ready@GOTPAGE
Lloh45:
	ldr	x10, [x10, _g_inj_ready@GOTPAGEOFF]
Lloh46:
	ldr	w10, [x10]
	cmp	w8, #1
	ccmp	w9, #0, #4, eq
	ccmp	w10, #0, #4, ne
	b.eq	LBB5_5
; %bb.2:
Ltmp74:
	bl	_ti_refresh_geometry
Ltmp75:
; %bb.3:
Lloh47:
	adrp	x8, _gTestWin@PAGE
Lloh48:
	ldr	x8, [x8, _gTestWin@PAGEOFF]
	cbz	x8, LBB5_5
; %bb.4:
Ltmp76:
	bl	_ti_test_layout
Ltmp77:
LBB5_5:
Lloh49:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh50:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh51:
	ldr	w8, [x8]
Lloh52:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh53:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh54:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB5_7
; %bb.6:
Lloh55:
	adrp	x8, l__unnamed_nsdictionary_@PAGE
Lloh56:
	add	x8, x8, l__unnamed_nsdictionary_@PAGEOFF
	str	x8, [sp, #112]                  ; 8-byte Folded Spill
	b	LBB5_8
LBB5_7:
Ltmp79:
	mov	w0, #0                          ; =0x0
	bl	_ti_probe_capabilities
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]                  ; 8-byte Folded Spill
Ltmp80:
LBB5_8:
Lloh57:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh58:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh59:
	ldr	w8, [x8]
Lloh60:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh61:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh62:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB5_10
; %bb.9:
	mov	x21, #0                         ; =0x0
	mov	x20, #0                         ; =0x0
	b	LBB5_12
LBB5_10:
	str	xzr, [sp, #200]
Ltmp82:
	add	x0, sp, #200
	bl	_ti_effective_sender_id
Ltmp83:
; %bb.11:
	mov	x21, x0
	ldr	x20, [sp, #200]
	mov	x0, x20
	bl	_objc_retain
LBB5_12:
Lloh63:
	adrp	x8, _gSenderIdOverride@PAGE
Lloh64:
	ldr	x19, [x8, _gSenderIdOverride@PAGEOFF]
	cbz	x19, LBB5_14
; %bb.13:
	mov	x0, x20
	bl	_objc_release
Lloh65:
	adrp	x20, l__unnamed_cfstring_.27@PAGE
Lloh66:
	add	x20, x20, l__unnamed_cfstring_.27@PAGEOFF
	mov	x21, x19
LBB5_14:
	str	x21, [sp, #64]                  ; 8-byte Folded Spill
	str	x20, [sp, #96]                  ; 8-byte Folded Spill
Lloh67:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh68:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh69:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh70:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp85:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]                  ; 8-byte Folded Spill
Ltmp86:
; %bb.15:
Ltmp87:
Lloh71:
	adrp	x0, _gLock@PAGE
Lloh72:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp88:
; %bb.16:
	mov	x19, #0                         ; =0x0
Lloh73:
	adrp	x8, _gState@PAGE
Lloh74:
	add	x8, x8, _gState@PAGEOFF
	ldp	x10, x11, [x8, #48]
	ldr	x9, [x8, #64]
	stp	x9, x11, [sp, #24]              ; 16-byte Folded Spill
	ldp	x11, x9, [x8, #72]
	stp	x9, x11, [sp, #8]               ; 16-byte Folded Spill
	ldp	x11, x9, [x8, #88]
	stp	x11, x10, [sp, #80]             ; 16-byte Folded Spill
	str	x9, [sp, #72]                   ; 8-byte Folded Spill
Lloh75:
	adrp	x13, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh76:
	adrp	x11, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh77:
	adrp	x12, _OBJC_SELECTOR_REFERENCES_.48@PAGE
	ldp	d9, d8, [x8]
	add	x22, x8, #264
	add	x23, x8, #168
Lloh78:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.50@PAGE
	ldp	w10, w8, [x8, #16]
	str	w10, [sp, #104]                 ; 4-byte Folded Spill
	str	w8, [sp, #44]                   ; 4-byte Folded Spill
Lloh79:
	ldr	x20, [x13, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
Lloh80:
	ldr	x21, [x11, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
Lloh81:
	ldr	x10, [x12, _OBJC_SELECTOR_REFERENCES_.48@PAGEOFF]
Lloh82:
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
	stp	x8, x10, [sp, #168]             ; 16-byte Folded Spill
LBB5_17:                                ; =>This Inner Loop Header: Depth=1
	ldr	w8, [x22]
	cbnz	w8, LBB5_19
; %bb.18:                               ;   in Loop: Header=BB5_17 Depth=1
	ldur	w8, [x22, #-32]
	cbz	w8, LBB5_30
LBB5_19:                                ;   in Loop: Header=BB5_17 Depth=1
Lloh83:
	adrp	x8, l__unnamed_cfstring_.31@PAGE
Lloh84:
	add	x8, x8, l__unnamed_cfstring_.31@PAGEOFF
	stur	x8, [x29, #-176]
Lloh85:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh86:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp89:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp90:
; %bb.20:                               ;   in Loop: Header=BB5_17 Depth=1
	mov	x24, x0
	stur	x0, [x29, #-144]
Lloh87:
	adrp	x8, l__unnamed_cfstring_.37@PAGE
Lloh88:
	add	x8, x8, l__unnamed_cfstring_.37@PAGEOFF
	stur	x8, [x29, #-168]
Lloh89:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh90:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	ldr	w8, [x22]
	cmp	w8, #0
	cset	w2, ne
Ltmp91:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp92:
; %bb.21:                               ;   in Loop: Header=BB5_17 Depth=1
	mov	x25, x0
	stur	x0, [x29, #-136]
Lloh91:
	adrp	x8, l__unnamed_cfstring_.40@PAGE
Lloh92:
	add	x8, x8, l__unnamed_cfstring_.40@PAGEOFF
	stur	x8, [x29, #-160]
Lloh93:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh94:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	ldur	d0, [x23, #-64]
Ltmp93:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp94:
; %bb.22:                               ;   in Loop: Header=BB5_17 Depth=1
	mov	x26, x0
	stur	x0, [x29, #-128]
Lloh95:
	adrp	x8, l__unnamed_cfstring_.45@PAGE
Lloh96:
	add	x8, x8, l__unnamed_cfstring_.45@PAGEOFF
	stur	x8, [x29, #-152]
Lloh97:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh98:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	ldr	d0, [x23]
Ltmp95:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp96:
; %bb.23:                               ;   in Loop: Header=BB5_17 Depth=1
	mov	x27, x0
	stur	x0, [x29, #-120]
Lloh99:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
Lloh100:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
Ltmp97:
	sub	x2, x29, #144
	sub	x3, x29, #176
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp98:
; %bb.24:                               ;   in Loop: Header=BB5_17 Depth=1
Ltmp99:
	mov	x28, x0
	ldr	x0, [sp, #128]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
	mov	x2, x28
	bl	_objc_msgSend
Ltmp100:
; %bb.25:                               ;   in Loop: Header=BB5_17 Depth=1
Ltmp102:
	mov	x0, x28
	bl	_objc_release
Ltmp103:
; %bb.26:                               ;   in Loop: Header=BB5_17 Depth=1
Ltmp104:
	mov	x0, x27
	bl	_objc_release
Ltmp105:
; %bb.27:                               ;   in Loop: Header=BB5_17 Depth=1
Ltmp106:
	mov	x0, x26
	bl	_objc_release
Ltmp107:
; %bb.28:                               ;   in Loop: Header=BB5_17 Depth=1
Ltmp108:
	mov	x0, x25
	bl	_objc_release
Ltmp109:
; %bb.29:                               ;   in Loop: Header=BB5_17 Depth=1
Ltmp110:
	mov	x0, x24
	bl	_objc_release
Ltmp111:
LBB5_30:                                ;   in Loop: Header=BB5_17 Depth=1
	add	x19, x19, #1
	add	x22, x22, #4
	add	x23, x23, #8
	cmp	x19, #8
	b.ne	LBB5_17
; %bb.31:
Ltmp112:
Lloh101:
	adrp	x0, _gLock@PAGE
Lloh102:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp113:
; %bb.32:
	stp	xzr, xzr, [sp, #184]
Ltmp115:
	add	x1, sp, #192
	add	x2, sp, #184
	ldr	w0, [sp, #104]                  ; 4-byte Folded Reload
	mov.16b	v0, v9
	mov.16b	v1, v8
	bl	_ti_logical_size
Ltmp116:
; %bb.33:
Lloh103:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.51@PAGE
Lloh104:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.51@PAGEOFF]
Lloh105:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.53@PAGE
Lloh106:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.53@PAGEOFF]
Ltmp118:
	str	x1, [sp, #56]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
Ltmp119:
; %bb.34:
	mov	x23, #0                         ; =0x0
Lloh107:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.55@PAGE
Lloh108:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.55@PAGEOFF]
	str	x8, [sp, #136]                  ; 8-byte Folded Spill
Lloh109:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.58@PAGE
Lloh110:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.60@PAGE
Lloh111:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.58@PAGEOFF]
Lloh112:
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.60@PAGEOFF]
	str	x8, [sp, #120]                  ; 8-byte Folded Spill
Lloh113:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh114:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
Lloh115:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.65@PAGE
Lloh116:
	adrp	x21, l__unnamed_cfstring_.20@PAGE
Lloh117:
	add	x21, x21, l__unnamed_cfstring_.20@PAGEOFF
Lloh118:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.65@PAGEOFF]
Lloh119:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh120:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
	stp	x8, x9, [sp, #160]              ; 16-byte Folded Spill
Lloh121:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.48@PAGE
Lloh122:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.48@PAGEOFF]
	str	x8, [sp, #152]                  ; 8-byte Folded Spill
Lloh123:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh124:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
	str	x8, [sp, #176]                  ; 8-byte Folded Spill
LBB5_35:                                ; =>This Inner Loop Header: Depth=1
Lloh125:
	adrp	x8, _gApiAvailable@PAGE
Lloh126:
	add	x8, x8, _gApiAvailable@PAGEOFF
	add	x8, x8, x23
	ldrb	w24, [x8]
Lloh127:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh128:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh129:
	ldr	w8, [x8]
Lloh130:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh131:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh132:
	ldr	w9, [x9]
Lloh133:
	adrp	x10, _gProbeResult@PAGE
Lloh134:
	ldr	x0, [x10, _gProbeResult@PAGEOFF]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	ccmp	x0, #0, #4, ne
	b.eq	LBB5_53
; %bb.36:                               ;   in Loop: Header=BB5_35 Depth=1
Ltmp121:
	ldr	x1, [sp, #136]                  ; 8-byte Folded Reload
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp122:
; %bb.37:                               ;   in Loop: Header=BB5_35 Depth=1
	mov	x26, x0
Lloh135:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
Lloh136:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
Ltmp123:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp124:
; %bb.38:                               ;   in Loop: Header=BB5_35 Depth=1
Ltmp125:
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
Ltmp126:
; %bb.39:                               ;   in Loop: Header=BB5_35 Depth=1
	tbz	w0, #0, LBB5_52
; %bb.40:                               ;   in Loop: Header=BB5_35 Depth=1
Lloh137:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh138:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Ltmp127:
	mov	x0, x23
	bl	_ti_api_name
Ltmp128:
; %bb.41:                               ;   in Loop: Header=BB5_35 Depth=1
Ltmp129:
	mov	x2, x0
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp130:
; %bb.42:                               ;   in Loop: Header=BB5_35 Depth=1
Ltmp131:
	mov	x19, x0
	mov	x0, x26
	ldr	x1, [sp, #136]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp132:
; %bb.43:                               ;   in Loop: Header=BB5_35 Depth=1
	cmp	x0, #0
	cset	w25, eq
Ltmp133:
	bl	_objc_release
Ltmp134:
; %bb.44:                               ;   in Loop: Header=BB5_35 Depth=1
Ltmp135:
	mov	x0, x19
	bl	_objc_release
Ltmp136:
; %bb.45:                               ;   in Loop: Header=BB5_35 Depth=1
	tbnz	w25, #0, LBB5_52
; %bb.46:                               ;   in Loop: Header=BB5_35 Depth=1
Lloh139:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh140:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Ltmp137:
	mov	x0, x23
	bl	_ti_api_name
Ltmp138:
; %bb.47:                               ;   in Loop: Header=BB5_35 Depth=1
Ltmp139:
	mov	x2, x0
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp140:
; %bb.48:                               ;   in Loop: Header=BB5_35 Depth=1
Ltmp141:
	mov	x19, x0
	mov	x0, x26
	ldr	x1, [sp, #136]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp142:
; %bb.49:                               ;   in Loop: Header=BB5_35 Depth=1
Ltmp143:
	mov	x25, x0
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp144:
; %bb.50:                               ;   in Loop: Header=BB5_35 Depth=1
Ltmp146:
	mov	x24, x0
	mov	x0, x25
	bl	_objc_release
Ltmp147:
; %bb.51:                               ;   in Loop: Header=BB5_35 Depth=1
Ltmp148:
	mov	x0, x19
	bl	_objc_release
Ltmp149:
LBB5_52:                                ;   in Loop: Header=BB5_35 Depth=1
Ltmp150:
	mov	x0, x26
	bl	_objc_release
Ltmp151:
LBB5_53:                                ;   in Loop: Header=BB5_35 Depth=1
	stur	x21, [x29, #-240]
Lloh141:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh142:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp152:
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
	mov	x2, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp153:
; %bb.54:                               ;   in Loop: Header=BB5_35 Depth=1
	mov	x24, x0
	stur	x0, [x29, #-208]
Lloh143:
	adrp	x8, l__unnamed_cfstring_.63@PAGE
Lloh144:
	add	x8, x8, l__unnamed_cfstring_.63@PAGEOFF
	stur	x8, [x29, #-232]
Lloh145:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh146:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh147:
	adrp	x8, _gApiSends@PAGE
Lloh148:
	add	x8, x8, _gApiSends@PAGEOFF
	add	x8, x8, x23, lsl #3
	ldr	x2, [x8]
Ltmp154:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp155:
; %bb.55:                               ;   in Loop: Header=BB5_35 Depth=1
	mov	x26, x0
	stur	x0, [x29, #-200]
Lloh149:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh150:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
	stur	x8, [x29, #-224]
Lloh151:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh152:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh153:
	adrp	x8, _gApiFails@PAGE
Lloh154:
	add	x8, x8, _gApiFails@PAGEOFF
	add	x8, x8, x23, lsl #3
	ldr	x2, [x8]
Ltmp156:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp157:
; %bb.56:                               ;   in Loop: Header=BB5_35 Depth=1
	mov	x28, x0
	stur	x0, [x29, #-192]
Lloh155:
	adrp	x8, l__unnamed_cfstring_.71@PAGE
Lloh156:
	add	x8, x8, l__unnamed_cfstring_.71@PAGEOFF
	stur	x8, [x29, #-216]
Lloh157:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh158:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh159:
	adrp	x8, _gApiLastAt@PAGE
Lloh160:
	add	x8, x8, _gApiLastAt@PAGEOFF
	add	x8, x8, x23, lsl #3
	ldr	d0, [x8]
Ltmp158:
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp159:
; %bb.57:                               ;   in Loop: Header=BB5_35 Depth=1
	mov	x19, x0
	stur	x0, [x29, #-184]
Lloh161:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
Lloh162:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
Ltmp160:
	sub	x2, x29, #208
	sub	x3, x29, #240
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp161:
; %bb.58:                               ;   in Loop: Header=BB5_35 Depth=1
	mov	x27, x0
Lloh163:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh164:
	ldr	x25, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Ltmp162:
	mov	x0, x23
	bl	_ti_api_name
Ltmp163:
; %bb.59:                               ;   in Loop: Header=BB5_35 Depth=1
Ltmp164:
	mov	x2, x0
	mov	x0, x25
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp165:
; %bb.60:                               ;   in Loop: Header=BB5_35 Depth=1
Ltmp166:
	mov	x25, x0
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	mov	x2, x27
	mov	x3, x25
	bl	_objc_msgSend
Ltmp167:
; %bb.61:                               ;   in Loop: Header=BB5_35 Depth=1
Ltmp169:
	mov	x0, x25
	bl	_objc_release
Ltmp170:
; %bb.62:                               ;   in Loop: Header=BB5_35 Depth=1
Ltmp171:
	mov	x0, x27
	bl	_objc_release
Ltmp172:
; %bb.63:                               ;   in Loop: Header=BB5_35 Depth=1
Ltmp173:
	mov	x0, x19
	bl	_objc_release
Ltmp174:
; %bb.64:                               ;   in Loop: Header=BB5_35 Depth=1
Ltmp175:
	mov	x0, x28
	bl	_objc_release
Ltmp176:
; %bb.65:                               ;   in Loop: Header=BB5_35 Depth=1
Ltmp177:
	mov	x0, x26
	bl	_objc_release
Ltmp178:
; %bb.66:                               ;   in Loop: Header=BB5_35 Depth=1
Ltmp179:
	mov	x0, x24
	bl	_objc_release
Ltmp180:
; %bb.67:                               ;   in Loop: Header=BB5_35 Depth=1
	add	x23, x23, #1
	cmp	x23, #4
	b.ne	LBB5_35
; %bb.68:
Lloh165:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.51@PAGE
Lloh166:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.51@PAGEOFF]
Ltmp181:
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp182:
; %bb.69:
Ltmp183:
	mov	x23, x0
Lloh167:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh168:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh169:
	adrp	x3, l__unnamed_cfstring_.11@PAGE
Lloh170:
	add	x3, x3, l__unnamed_cfstring_.11@PAGEOFF
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp184:
; %bb.70:
Ltmp185:
Lloh171:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh172:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
Lloh173:
	adrp	x3, l__unnamed_cfstring_.76@PAGE
Lloh174:
	add	x3, x3, l__unnamed_cfstring_.76@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp186:
; %bb.71:
Ltmp187:
Lloh175:
	adrp	x2, l__unnamed_cfstring_.79@PAGE
Lloh176:
	add	x2, x2, l__unnamed_cfstring_.79@PAGEOFF
Lloh177:
	adrp	x3, l__unnamed_cfstring_.82@PAGE
Lloh178:
	add	x3, x3, l__unnamed_cfstring_.82@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp188:
; %bb.72:
Lloh179:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh180:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh181:
	adrp	x8, _gInstalled@PAGE
	ldrb	w2, [x8, _gInstalled@PAGEOFF]
Lloh182:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh183:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Ltmp189:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp190:
; %bb.73:
Ltmp191:
	mov	x19, x0
Lloh184:
	adrp	x3, l__unnamed_cfstring_.87@PAGE
Lloh185:
	add	x3, x3, l__unnamed_cfstring_.87@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp192:
; %bb.74:
Ltmp193:
	mov	x0, x19
	bl	_objc_release
Ltmp194:
; %bb.75:
Lloh186:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh187:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh188:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh189:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh190:
	ldr	w8, [x8]
	cmp	w8, #0
Lloh191:
	adrp	x8, _g_inj_ready@GOTPAGE
Lloh192:
	ldr	x8, [x8, _g_inj_ready@GOTPAGEOFF]
Lloh193:
	ldr	w8, [x8]
	ccmp	w8, #0, #4, ne
	cset	w2, ne
Ltmp195:
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp196:
; %bb.76:
Ltmp197:
	mov	x19, x0
Lloh194:
	adrp	x3, l__unnamed_cfstring_.90@PAGE
Lloh195:
	add	x3, x3, l__unnamed_cfstring_.90@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp198:
; %bb.77:
Ltmp199:
	mov	x0, x19
	bl	_objc_release
Ltmp200:
; %bb.78:
Ltmp201:
Lloh196:
	adrp	x2, l__unnamed_cfstring_.93@PAGE
Lloh197:
	add	x2, x2, l__unnamed_cfstring_.93@PAGEOFF
Lloh198:
	adrp	x3, l__unnamed_cfstring_.96@PAGE
Lloh199:
	add	x3, x3, l__unnamed_cfstring_.96@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp202:
; %bb.79:
Ltmp203:
Lloh200:
	adrp	x2, l__unnamed_cfstring_.99@PAGE
Lloh201:
	add	x2, x2, l__unnamed_cfstring_.99@PAGEOFF
Lloh202:
	adrp	x3, l__unnamed_cfstring_.102@PAGE
Lloh203:
	add	x3, x3, l__unnamed_cfstring_.102@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp204:
; %bb.80:
Ltmp205:
Lloh204:
	adrp	x2, l__unnamed_cfstring_.105@PAGE
Lloh205:
	add	x2, x2, l__unnamed_cfstring_.105@PAGEOFF
Lloh206:
	adrp	x3, l__unnamed_cfstring_.108@PAGE
Lloh207:
	add	x3, x3, l__unnamed_cfstring_.108@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp206:
; %bb.81:
	adrp	x24, _gLastGoodApi@PAGE
	ldr	w19, [x24, _gLastGoodApi@PAGEOFF]
	tbnz	w19, #31, LBB5_85
; %bb.82:
Lloh208:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh209:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Ltmp207:
	mov	x0, x19
	bl	_ti_api_name
Ltmp208:
; %bb.83:
Ltmp209:
	mov	x2, x0
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp210:
; %bb.84:
	mov	x21, x0
	b	LBB5_86
LBB5_85:
Lloh210:
	adrp	x21, l__unnamed_cfstring_.105@PAGE
Lloh211:
	add	x21, x21, l__unnamed_cfstring_.105@PAGEOFF
LBB5_86:
Ltmp211:
Lloh212:
	adrp	x3, l__unnamed_cfstring_.111@PAGE
Lloh213:
	add	x3, x3, l__unnamed_cfstring_.111@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	mov	x2, x21
	bl	_objc_msgSend
Ltmp212:
; %bb.87:
	tbnz	w19, #31, LBB5_89
; %bb.88:
Ltmp213:
	mov	x0, x21
	bl	_objc_release
Ltmp214:
LBB5_89:
	ldr	w19, [x24, _gLastGoodApi@PAGEOFF]
Lloh214:
	adrp	x24, l__unnamed_cfstring_.114@PAGE
Lloh215:
	add	x24, x24, l__unnamed_cfstring_.114@PAGEOFF
	tbnz	w19, #31, LBB5_93
; %bb.90:
Lloh216:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh217:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Ltmp215:
	mov	x0, x19
	bl	_ti_api_name
Ltmp216:
; %bb.91:
Ltmp217:
	mov	x2, x0
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp218:
; %bb.92:
	mov	x20, x0
	b	LBB5_94
LBB5_93:
	mov	x20, x24
LBB5_94:
Ltmp219:
Lloh218:
	adrp	x3, l__unnamed_cfstring_.117@PAGE
Lloh219:
	add	x3, x3, l__unnamed_cfstring_.117@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
Ltmp220:
; %bb.95:
	tbnz	w19, #31, LBB5_97
; %bb.96:
Ltmp221:
	mov	x0, x20
	bl	_objc_release
Ltmp222:
LBB5_97:
Lloh220:
	adrp	x8, _gLastCoords@PAGE
Lloh221:
	ldr	x8, [x8, _gLastCoords@PAGEOFF]
Lloh222:
	adrp	x9, ___NSDictionary0__struct@GOTPAGE
Lloh223:
	ldr	x9, [x9, ___NSDictionary0__struct@GOTPAGEOFF]
	cmp	x8, #0
	csel	x2, x9, x8, eq
Ltmp223:
Lloh224:
	adrp	x3, l__unnamed_cfstring_.120@PAGE
Lloh225:
	add	x3, x3, l__unnamed_cfstring_.120@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp224:
; %bb.98:
	adrp	x19, _gLastError@PAGE
	ldr	x8, [x19, _gLastError@PAGEOFF]
	cmp	x8, #0
	csel	x2, x24, x8, eq
Ltmp225:
Lloh226:
	adrp	x3, l__unnamed_cfstring_.14@PAGE
Lloh227:
	add	x3, x3, l__unnamed_cfstring_.14@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp226:
; %bb.99:
	ldr	x8, [x19, _gLastError@PAGEOFF]
	cmp	x8, #0
	csel	x2, x24, x8, eq
Ltmp227:
Lloh228:
	adrp	x3, l__unnamed_cfstring_.123@PAGE
Lloh229:
	add	x3, x3, l__unnamed_cfstring_.123@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp228:
; %bb.100:
Lloh230:
	adrp	x8, _gLastAction@PAGE
Lloh231:
	ldr	x8, [x8, _gLastAction@PAGEOFF]
	cmp	x8, #0
	csel	x2, x24, x8, eq
Ltmp229:
Lloh232:
	adrp	x3, l__unnamed_cfstring_.126@PAGE
Lloh233:
	add	x3, x3, l__unnamed_cfstring_.126@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp230:
; %bb.101:
Lloh234:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh235:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Lloh236:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.131@PAGE
Lloh237:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.131@PAGEOFF]
Ltmp231:
	ldr	x8, [sp, #64]                   ; 8-byte Folded Reload
	str	x8, [sp]
Lloh238:
	adrp	x2, l__unnamed_cfstring_.129@PAGE
Lloh239:
	add	x2, x2, l__unnamed_cfstring_.129@PAGEOFF
	str	x1, [sp, #48]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp232:
; %bb.102:
Ltmp233:
	mov	x19, x0
Lloh240:
	adrp	x3, l__unnamed_cfstring_.134@PAGE
Lloh241:
	add	x3, x3, l__unnamed_cfstring_.134@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp234:
; %bb.103:
Ltmp235:
	mov	x0, x19
	bl	_objc_release
Ltmp236:
; %bb.104:
	ldr	x8, [sp, #96]                   ; 8-byte Folded Reload
	cmp	x8, #0
	csel	x2, x24, x8, eq
Ltmp237:
Lloh242:
	adrp	x3, l__unnamed_cfstring_.137@PAGE
Lloh243:
	add	x3, x3, l__unnamed_cfstring_.137@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp238:
; %bb.105:
Lloh244:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh245:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Lloh246:
	adrp	x8, _gSenderIdOverride@PAGE
Lloh247:
	ldr	x8, [x8, _gSenderIdOverride@PAGEOFF]
Ltmp239:
	str	x8, [sp]
Lloh248:
	adrp	x2, l__unnamed_cfstring_.129@PAGE
Lloh249:
	add	x2, x2, l__unnamed_cfstring_.129@PAGEOFF
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp240:
; %bb.106:
Ltmp241:
	mov	x19, x0
Lloh250:
	adrp	x3, l__unnamed_cfstring_.140@PAGE
Lloh251:
	add	x3, x3, l__unnamed_cfstring_.140@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp242:
; %bb.107:
Ltmp243:
	mov	x0, x19
	bl	_objc_release
Ltmp244:
; %bb.108:
Ltmp245:
Lloh252:
	adrp	x3, l__unnamed_cfstring_.143@PAGE
Lloh253:
	add	x3, x3, l__unnamed_cfstring_.143@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp246:
; %bb.109:
Ltmp247:
Lloh254:
	adrp	x2, l__unnamed_cfstring_.23@PAGE
Lloh255:
	add	x2, x2, l__unnamed_cfstring_.23@PAGEOFF
	ldr	x0, [sp, #112]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp248:
; %bb.110:
	mov	x19, x0
Lloh256:
	adrp	x8, ___NSArray0__struct@GOTPAGE
Lloh257:
	ldr	x8, [x8, ___NSArray0__struct@GOTPAGEOFF]
	cmp	x0, #0
	csel	x2, x8, x0, eq
Ltmp249:
Lloh258:
	adrp	x3, l__unnamed_cfstring_.23@PAGE
Lloh259:
	add	x3, x3, l__unnamed_cfstring_.23@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp250:
; %bb.111:
Ltmp251:
	mov	x0, x19
	bl	_objc_release
Ltmp252:
; %bb.112:
Ltmp253:
Lloh260:
	adrp	x3, l__unnamed_cfstring_.146@PAGE
Lloh261:
	add	x3, x3, l__unnamed_cfstring_.146@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp254:
; %bb.113:
Lloh262:
	adrp	x8, l__unnamed_cfstring_.149@PAGE
Lloh263:
	add	x8, x8, l__unnamed_cfstring_.149@PAGEOFF
	str	x8, [sp, #496]
Lloh264:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh265:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp255:
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
	ldr	w2, [sp, #104]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]                  ; 8-byte Folded Spill
Ltmp256:
; %bb.114:
Lloh266:
	adrp	x8, l__unnamed_cfstring_.152@PAGE
Lloh267:
	add	x8, x8, l__unnamed_cfstring_.152@PAGEOFF
Lloh268:
	adrp	x9, _gRotationSource@PAGE
Lloh269:
	ldr	x9, [x9, _gRotationSource@PAGEOFF]
Lloh270:
	adrp	x10, l__unnamed_cfstring_.8@PAGE
Lloh271:
	add	x10, x10, l__unnamed_cfstring_.8@PAGEOFF
	cmp	x9, #0
	csel	x9, x10, x9, eq
	ldr	x10, [sp, #120]                 ; 8-byte Folded Reload
	str	x10, [sp, #592]
	str	x9, [sp, #600]
Lloh272:
	adrp	x9, l__unnamed_cfstring_.155@PAGE
Lloh273:
	add	x9, x9, l__unnamed_cfstring_.155@PAGEOFF
	stp	x8, x9, [sp, #504]
Lloh274:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh275:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp257:
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
Ltmp258:
; %bb.115:
	ldr	x8, [sp, #104]                  ; 8-byte Folded Reload
	str	x8, [sp, #608]
Lloh276:
	adrp	x8, l__unnamed_cfstring_.158@PAGE
Lloh277:
	add	x8, x8, l__unnamed_cfstring_.158@PAGEOFF
	str	x8, [sp, #520]
Lloh278:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh279:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp259:
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]                   ; 8-byte Folded Spill
Ltmp260:
; %bb.116:
	ldr	x8, [sp, #64]                   ; 8-byte Folded Reload
	str	x8, [sp, #616]
Lloh280:
	adrp	x8, l__unnamed_cfstring_.161@PAGE
Lloh281:
	add	x8, x8, l__unnamed_cfstring_.161@PAGEOFF
	str	x8, [sp, #528]
Lloh282:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh283:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	ldr	d0, [sp, #192]
Ltmp261:
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
Ltmp262:
; %bb.117:
	ldr	x8, [sp, #56]                   ; 8-byte Folded Reload
	str	x8, [sp, #624]
Lloh284:
	adrp	x8, l__unnamed_cfstring_.164@PAGE
Lloh285:
	add	x8, x8, l__unnamed_cfstring_.164@PAGEOFF
	str	x8, [sp, #536]
Lloh286:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh287:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	ldr	d0, [sp, #184]
Ltmp263:
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp264:
; %bb.118:
	mov	x25, x0
	str	x0, [sp, #632]
Lloh288:
	adrp	x8, l__unnamed_cfstring_.167@PAGE
Lloh289:
	add	x8, x8, l__unnamed_cfstring_.167@PAGEOFF
	str	x8, [sp, #544]
Lloh290:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh291:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	ldr	w8, [sp, #44]                   ; 4-byte Folded Reload
	cmp	w8, #0
	cset	w2, ne
Ltmp265:
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp266:
; %bb.119:
	mov	x21, x0
	str	x0, [sp, #640]
Lloh292:
	adrp	x8, l__unnamed_cfstring_.170@PAGE
Lloh293:
	add	x8, x8, l__unnamed_cfstring_.170@PAGEOFF
	str	x8, [sp, #552]
Lloh294:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh295:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh296:
	adrp	x8, _gDetectRawDevice@PAGE
Lloh297:
	ldr	w2, [x8, _gDetectRawDevice@PAGEOFF]
Ltmp267:
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp268:
; %bb.120:
	mov	x24, x0
	str	x0, [sp, #648]
Lloh298:
	adrp	x8, l__unnamed_cfstring_.173@PAGE
Lloh299:
	add	x8, x8, l__unnamed_cfstring_.173@PAGEOFF
	str	x8, [sp, #560]
Lloh300:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh301:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh302:
	adrp	x8, _gDetectRawUI@PAGE
Lloh303:
	ldr	w2, [x8, _gDetectRawUI@PAGEOFF]
Ltmp269:
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp270:
; %bb.121:
	mov	x26, x0
	str	x0, [sp, #656]
Lloh304:
	adrp	x8, l__unnamed_cfstring_.176@PAGE
Lloh305:
	add	x8, x8, l__unnamed_cfstring_.176@PAGEOFF
	str	x8, [sp, #568]
Lloh306:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh307:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh308:
	adrp	x8, _gDetectRawScene@PAGE
Lloh309:
	ldr	w2, [x8, _gDetectRawScene@PAGEOFF]
Ltmp271:
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp272:
; %bb.122:
	mov	x28, x0
	str	x0, [sp, #664]
Lloh310:
	adrp	x8, l__unnamed_cfstring_.37@PAGE
Lloh311:
	add	x8, x8, l__unnamed_cfstring_.37@PAGEOFF
	str	x8, [sp, #576]
Lloh312:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh313:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh314:
	adrp	x8, _gDetectRawActive@PAGE
Lloh315:
	ldr	w2, [x8, _gDetectRawActive@PAGEOFF]
Ltmp273:
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp274:
; %bb.123:
	mov	x19, x0
	str	x0, [sp, #672]
Lloh316:
	adrp	x8, l__unnamed_cfstring_.179@PAGE
Lloh317:
	add	x8, x8, l__unnamed_cfstring_.179@PAGEOFF
	str	x8, [sp, #584]
Lloh318:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh319:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh320:
	adrp	x8, _gDetectRawFBS@PAGE
Lloh321:
	ldr	w2, [x8, _gDetectRawFBS@PAGEOFF]
Ltmp275:
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp276:
; %bb.124:
	mov	x27, x0
	str	x0, [sp, #680]
Lloh322:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
Lloh323:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
Ltmp277:
	add	x2, sp, #592
	add	x3, sp, #496
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	mov	w4, #12                         ; =0xc
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp278:
; %bb.125:
Ltmp279:
	mov	x20, x0
Lloh324:
	adrp	x3, l__unnamed_cfstring_.182@PAGE
Lloh325:
	add	x3, x3, l__unnamed_cfstring_.182@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
Ltmp280:
; %bb.126:
Ltmp281:
	mov	x0, x20
	bl	_objc_release
Ltmp282:
; %bb.127:
Ltmp283:
	mov	x0, x27
	bl	_objc_release
Ltmp284:
; %bb.128:
Ltmp285:
	mov	x0, x19
	bl	_objc_release
Ltmp286:
; %bb.129:
Ltmp287:
	mov	x0, x28
	bl	_objc_release
Ltmp288:
; %bb.130:
Ltmp289:
	mov	x0, x26
	bl	_objc_release
Ltmp290:
; %bb.131:
Ltmp291:
	mov	x0, x24
	bl	_objc_release
Ltmp292:
; %bb.132:
Ltmp293:
	mov	x0, x21
	bl	_objc_release
Ltmp294:
; %bb.133:
Ltmp295:
	mov	x0, x25
	bl	_objc_release
Ltmp296:
; %bb.134:
Ltmp297:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp298:
; %bb.135:
Ltmp299:
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp300:
; %bb.136:
Ltmp301:
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp302:
; %bb.137:
Ltmp303:
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp304:
; %bb.138:
Lloh326:
	adrp	x8, l__unnamed_cfstring_.185@PAGE
Lloh327:
	add	x8, x8, l__unnamed_cfstring_.185@PAGEOFF
	str	x8, [sp, #384]
Lloh328:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh329:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp305:
	mov	x1, x22
	ldr	x2, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp306:
; %bb.139:
	mov	x19, x0
	str	x0, [sp, #440]
Lloh330:
	adrp	x8, l__unnamed_cfstring_.188@PAGE
Lloh331:
	add	x8, x8, l__unnamed_cfstring_.188@PAGEOFF
	str	x8, [sp, #392]
Lloh332:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh333:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp307:
	mov	x1, x22
	ldr	x2, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp308:
; %bb.140:
	mov	x20, x0
	str	x0, [sp, #448]
Lloh334:
	adrp	x8, l__unnamed_cfstring_.191@PAGE
Lloh335:
	add	x8, x8, l__unnamed_cfstring_.191@PAGEOFF
	str	x8, [sp, #400]
Lloh336:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh337:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp309:
	mov	x1, x22
	ldr	x2, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp310:
; %bb.141:
	mov	x21, x0
	str	x0, [sp, #456]
Lloh338:
	adrp	x8, l__unnamed_cfstring_.194@PAGE
Lloh339:
	add	x8, x8, l__unnamed_cfstring_.194@PAGEOFF
	str	x8, [sp, #408]
Lloh340:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh341:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp311:
	mov	x1, x22
	ldr	x2, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp312:
; %bb.142:
	mov	x24, x0
	str	x0, [sp, #464]
Lloh342:
	adrp	x8, l__unnamed_cfstring_.197@PAGE
Lloh343:
	add	x8, x8, l__unnamed_cfstring_.197@PAGEOFF
	str	x8, [sp, #416]
Lloh344:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh345:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp313:
	mov	x1, x22
	ldr	x2, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp314:
; %bb.143:
	mov	x25, x0
	str	x0, [sp, #472]
Lloh346:
	adrp	x8, l__unnamed_cfstring_.63@PAGE
Lloh347:
	add	x8, x8, l__unnamed_cfstring_.63@PAGEOFF
	str	x8, [sp, #424]
Lloh348:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh349:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp315:
	mov	x1, x22
	ldr	x2, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp316:
; %bb.144:
	mov	x26, x0
	str	x0, [sp, #480]
Lloh350:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh351:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
	str	x8, [sp, #432]
Lloh352:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh353:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp317:
	mov	x1, x22
	ldr	x2, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp318:
; %bb.145:
	mov	x27, x0
	str	x0, [sp, #488]
Lloh354:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
Lloh355:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
Ltmp319:
	add	x2, sp, #440
	add	x3, sp, #384
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	mov	w4, #7                          ; =0x7
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp320:
; %bb.146:
Ltmp321:
	mov	x28, x0
Lloh356:
	adrp	x3, l__unnamed_cfstring_.200@PAGE
Lloh357:
	add	x3, x3, l__unnamed_cfstring_.200@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	mov	x2, x28
	bl	_objc_msgSend
Ltmp322:
; %bb.147:
Ltmp323:
	mov	x0, x28
	bl	_objc_release
Ltmp324:
; %bb.148:
Ltmp325:
	mov	x0, x27
	bl	_objc_release
Ltmp326:
; %bb.149:
Ltmp327:
	mov	x0, x26
	bl	_objc_release
Ltmp328:
; %bb.150:
Ltmp329:
	mov	x0, x25
	bl	_objc_release
Ltmp330:
; %bb.151:
Ltmp331:
	mov	x0, x24
	bl	_objc_release
Ltmp332:
; %bb.152:
Ltmp333:
	mov	x0, x21
	bl	_objc_release
Ltmp334:
; %bb.153:
Ltmp335:
	mov	x0, x20
	bl	_objc_release
Ltmp336:
; %bb.154:
Ltmp337:
	mov	x0, x19
	bl	_objc_release
Ltmp338:
; %bb.155:
Lloh358:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh359:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp339:
	mov	x1, x22
	ldr	x2, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp340:
; %bb.156:
Ltmp341:
	mov	x19, x0
Lloh360:
	adrp	x3, l__unnamed_cfstring_.185@PAGE
Lloh361:
	add	x3, x3, l__unnamed_cfstring_.185@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp342:
; %bb.157:
Ltmp343:
	mov	x0, x19
	bl	_objc_release
Ltmp344:
; %bb.158:
Lloh362:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh363:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp345:
	mov	x1, x22
	ldr	x2, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp346:
; %bb.159:
Ltmp347:
	mov	x19, x0
Lloh364:
	adrp	x3, l__unnamed_cfstring_.63@PAGE
Lloh365:
	add	x3, x3, l__unnamed_cfstring_.63@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp348:
; %bb.160:
Ltmp349:
	mov	x0, x19
	bl	_objc_release
Ltmp350:
; %bb.161:
Lloh366:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh367:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp351:
	mov	x1, x22
	ldr	x2, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp352:
; %bb.162:
Ltmp353:
	mov	x19, x0
Lloh368:
	adrp	x3, l__unnamed_cfstring_.68@PAGE
Lloh369:
	add	x3, x3, l__unnamed_cfstring_.68@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp354:
; %bb.163:
Ltmp355:
	mov	x0, x19
	bl	_objc_release
Ltmp356:
; %bb.164:
Ltmp357:
Lloh370:
	adrp	x3, l__unnamed_cfstring_.203@PAGE
Lloh371:
	add	x3, x3, l__unnamed_cfstring_.203@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp358:
; %bb.165:
Ltmp359:
	bl	_ti_test_info
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp360:
; %bb.166:
Ltmp361:
	mov	x19, x0
Lloh372:
	adrp	x3, l__unnamed_cfstring_.206@PAGE
Lloh373:
	add	x3, x3, l__unnamed_cfstring_.206@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp362:
; %bb.167:
Ltmp363:
	mov	x0, x19
	bl	_objc_release
Ltmp364:
; %bb.168:
Lloh374:
	adrp	x8, l__unnamed_cfstring_.140@PAGE
Lloh375:
	add	x8, x8, l__unnamed_cfstring_.140@PAGEOFF
	str	x8, [sp, #336]
Lloh376:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh377:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Lloh378:
	adrp	x8, _gSenderIdOverride@PAGE
Lloh379:
	ldr	x8, [x8, _gSenderIdOverride@PAGEOFF]
Ltmp365:
	str	x8, [sp]
Lloh380:
	adrp	x2, l__unnamed_cfstring_.129@PAGE
Lloh381:
	add	x2, x2, l__unnamed_cfstring_.129@PAGEOFF
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp366:
; %bb.169:
	mov	x19, x0
Lloh382:
	adrp	x8, l__unnamed_cfstring_.209@PAGE
Lloh383:
	add	x8, x8, l__unnamed_cfstring_.209@PAGEOFF
Lloh384:
	adrp	x9, l__unnamed_nsconstantdoublenumber_@PAGE
Lloh385:
	add	x9, x9, l__unnamed_nsconstantdoublenumber_@PAGEOFF
	stp	x0, x9, [sp, #360]
Lloh386:
	adrp	x9, l__unnamed_cfstring_.212@PAGE
Lloh387:
	add	x9, x9, l__unnamed_cfstring_.212@PAGEOFF
	stp	x8, x9, [sp, #344]
Lloh388:
	adrp	x8, l__unnamed_nsconstantintegernumber_@PAGE
Lloh389:
	add	x8, x8, l__unnamed_nsconstantintegernumber_@PAGEOFF
	str	x8, [sp, #376]
Lloh390:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
Lloh391:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
Ltmp367:
	add	x2, sp, #360
	add	x3, sp, #336
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	mov	w4, #3                          ; =0x3
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp368:
; %bb.170:
Ltmp369:
	mov	x20, x0
Lloh392:
	adrp	x3, l__unnamed_cfstring_.216@PAGE
Lloh393:
	add	x3, x3, l__unnamed_cfstring_.216@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
Ltmp370:
; %bb.171:
Ltmp371:
	mov	x0, x20
	bl	_objc_release
Ltmp372:
; %bb.172:
Ltmp373:
	mov	x0, x19
	bl	_objc_release
Ltmp374:
; %bb.173:
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbnz	w8, #0, LBB5_178
; %bb.174:
Ltmp375:
Lloh394:
	adrp	x2, l__unnamed_cfstring_.219@PAGE
Lloh395:
	add	x2, x2, l__unnamed_cfstring_.219@PAGEOFF
Lloh396:
	adrp	x3, l__unnamed_cfstring_.123@PAGE
Lloh397:
	add	x3, x3, l__unnamed_cfstring_.123@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp376:
; %bb.175:
Ltmp377:
Lloh398:
	adrp	x2, l__unnamed_cfstring_.123@PAGE
Lloh399:
	add	x2, x2, l__unnamed_cfstring_.123@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp378:
; %bb.176:
Ltmp379:
	mov	x19, x0
Lloh400:
	adrp	x3, l__unnamed_cfstring_.14@PAGE
Lloh401:
	add	x3, x3, l__unnamed_cfstring_.14@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp380:
; %bb.177:
Ltmp395:
	mov	x0, x19
	bl	_objc_release
Ltmp396:
LBB5_178:
Ltmp397:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp398:
; %bb.179:
Ltmp399:
	ldr	x0, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp400:
; %bb.180:
Ltmp401:
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp402:
; %bb.181:
Ltmp403:
	ldr	x0, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp404:
LBB5_182:
	ldur	x8, [x29, #-112]
Lloh402:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh403:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh404:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB5_184
; %bb.183:
	mov	x0, x23
	add	sp, sp, #832
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #112              ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2004
	brk	#0xc471
Ltmp2004:
	b	_objc_autoreleaseReturnValue
LBB5_184:
	bl	___stack_chk_fail
LBB5_185:
Ltmp84:
	b	LBB5_191
LBB5_186:
Ltmp81:
	b	LBB5_191
LBB5_187:
Ltmp120:
	b	LBB5_191
LBB5_188:
Ltmp117:
	b	LBB5_191
LBB5_189:
Ltmp78:
	mov	x19, x0
	cbnz	w1, LBB5_197
	b	LBB5_207
LBB5_190:
Ltmp114:
LBB5_191:
	mov	x19, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
	b	LBB5_197
LBB5_192:
Ltmp381:
	b	LBB5_196
LBB5_193:
Ltmp145:
	b	LBB5_196
LBB5_194:
Ltmp101:
	b	LBB5_196
LBB5_195:
Ltmp168:
LBB5_196:
	mov	x19, x0
LBB5_197:
	cmp	w1, #1
	b.ne	LBB5_207
; %bb.198:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh405:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh406:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Lloh407:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.131@PAGE
Lloh408:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.131@PAGEOFF]
Ltmp382:
	str	x19, [sp]
Lloh409:
	adrp	x2, l__unnamed_cfstring_.222@PAGE
Lloh410:
	add	x2, x2, l__unnamed_cfstring_.222@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp383:
; %bb.199:
	mov	x20, x0
Lloh411:
	adrp	x8, l__unnamed_cfstring_.11@PAGE
Lloh412:
	add	x8, x8, l__unnamed_cfstring_.11@PAGEOFF
Lloh413:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh414:
	ldr	x9, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh415:
	adrp	x10, l__unnamed_cfstring_.76@PAGE
Lloh416:
	add	x10, x10, l__unnamed_cfstring_.76@PAGEOFF
Lloh417:
	adrp	x11, l__unnamed_cfstring_@PAGE
Lloh418:
	add	x11, x11, l__unnamed_cfstring_@PAGEOFF
	stp	x8, x10, [sp, #208]
	stp	x9, x11, [sp, #272]
Lloh419:
	adrp	x8, l__unnamed_cfstring_.87@PAGE
Lloh420:
	add	x8, x8, l__unnamed_cfstring_.87@PAGEOFF
	str	x8, [sp, #224]
Lloh421:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh422:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh423:
	adrp	x8, _gInstalled@PAGE
	ldrb	w2, [x8, _gInstalled@PAGEOFF]
Lloh424:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh425:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Ltmp384:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp385:
; %bb.200:
	mov	x21, x0
Lloh426:
	adrp	x8, ___NSDictionary0__struct@GOTPAGE
Lloh427:
	ldr	x8, [x8, ___NSDictionary0__struct@GOTPAGEOFF]
Lloh428:
	adrp	x9, l__unnamed_cfstring_.111@PAGE
Lloh429:
	add	x9, x9, l__unnamed_cfstring_.111@PAGEOFF
Lloh430:
	adrp	x10, l__unnamed_cfstring_.114@PAGE
Lloh431:
	add	x10, x10, l__unnamed_cfstring_.114@PAGEOFF
	stp	x0, x10, [sp, #288]
Lloh432:
	adrp	x10, l__unnamed_cfstring_.120@PAGE
Lloh433:
	add	x10, x10, l__unnamed_cfstring_.120@PAGEOFF
Lloh434:
	adrp	x11, l__unnamed_cfstring_.14@PAGE
Lloh435:
	add	x11, x11, l__unnamed_cfstring_.14@PAGEOFF
	stp	x9, x10, [sp, #232]
	stp	x8, x20, [sp, #304]
Lloh436:
	adrp	x8, l__unnamed_cfstring_.123@PAGE
Lloh437:
	add	x8, x8, l__unnamed_cfstring_.123@PAGEOFF
	stp	x11, x8, [sp, #248]
Lloh438:
	adrp	x8, l__unnamed_cfstring_.96@PAGE
Lloh439:
	add	x8, x8, l__unnamed_cfstring_.96@PAGEOFF
	str	x8, [sp, #264]
Lloh440:
	adrp	x8, l__unnamed_cfstring_.93@PAGE
Lloh441:
	add	x8, x8, l__unnamed_cfstring_.93@PAGEOFF
	stp	x20, x8, [sp, #320]
Lloh442:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
Lloh443:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
Lloh444:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.48@PAGE
Lloh445:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.48@PAGEOFF]
Ltmp386:
	add	x2, sp, #272
	add	x3, sp, #208
	mov	w4, #8                          ; =0x8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp387:
; %bb.201:
Ltmp389:
	mov	x23, x0
	mov	x0, x21
	bl	_objc_release
Ltmp390:
; %bb.202:
Ltmp391:
	mov	x0, x20
	bl	_objc_release
Ltmp392:
; %bb.203:
Ltmp393:
	mov	x0, x19
	bl	_objc_release
Ltmp394:
; %bb.204:
	bl	_objc_end_catch
	b	LBB5_182
LBB5_205:
Ltmp388:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB5_207
LBB5_206:
Ltmp405:
	mov	x19, x0
LBB5_207:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh38, Lloh39, Lloh40
	.loh AdrpLdrGotLdr	Lloh44, Lloh45, Lloh46
	.loh AdrpLdrGotLdr	Lloh41, Lloh42, Lloh43
	.loh AdrpLdr	Lloh47, Lloh48
	.loh AdrpLdrGotLdr	Lloh52, Lloh53, Lloh54
	.loh AdrpLdrGotLdr	Lloh49, Lloh50, Lloh51
	.loh AdrpAdd	Lloh55, Lloh56
	.loh AdrpLdrGotLdr	Lloh60, Lloh61, Lloh62
	.loh AdrpLdrGotLdr	Lloh57, Lloh58, Lloh59
	.loh AdrpLdr	Lloh63, Lloh64
	.loh AdrpAdd	Lloh65, Lloh66
	.loh AdrpLdr	Lloh69, Lloh70
	.loh AdrpAdrp	Lloh67, Lloh69
	.loh AdrpLdr	Lloh67, Lloh68
	.loh AdrpAdd	Lloh71, Lloh72
	.loh AdrpLdr	Lloh78, Lloh82
	.loh AdrpLdr	Lloh77, Lloh81
	.loh AdrpLdr	Lloh76, Lloh80
	.loh AdrpLdr	Lloh75, Lloh79
	.loh AdrpAdd	Lloh73, Lloh74
	.loh AdrpLdr	Lloh85, Lloh86
	.loh AdrpAdd	Lloh83, Lloh84
	.loh AdrpLdr	Lloh89, Lloh90
	.loh AdrpAdd	Lloh87, Lloh88
	.loh AdrpLdr	Lloh93, Lloh94
	.loh AdrpAdd	Lloh91, Lloh92
	.loh AdrpLdr	Lloh97, Lloh98
	.loh AdrpAdd	Lloh95, Lloh96
	.loh AdrpLdr	Lloh99, Lloh100
	.loh AdrpAdd	Lloh101, Lloh102
	.loh AdrpLdr	Lloh105, Lloh106
	.loh AdrpAdrp	Lloh103, Lloh105
	.loh AdrpLdr	Lloh103, Lloh104
	.loh AdrpLdr	Lloh123, Lloh124
	.loh AdrpLdr	Lloh121, Lloh122
	.loh AdrpLdr	Lloh119, Lloh120
	.loh AdrpAdd	Lloh116, Lloh117
	.loh AdrpAdrp	Lloh115, Lloh119
	.loh AdrpLdr	Lloh115, Lloh118
	.loh AdrpAdrp	Lloh113, Lloh115
	.loh AdrpLdr	Lloh113, Lloh114
	.loh AdrpLdr	Lloh110, Lloh112
	.loh AdrpLdr	Lloh109, Lloh111
	.loh AdrpLdr	Lloh107, Lloh108
	.loh AdrpLdr	Lloh133, Lloh134
	.loh AdrpLdrGotLdr	Lloh130, Lloh131, Lloh132
	.loh AdrpLdrGotLdr	Lloh127, Lloh128, Lloh129
	.loh AdrpAdd	Lloh125, Lloh126
	.loh AdrpLdr	Lloh135, Lloh136
	.loh AdrpLdr	Lloh137, Lloh138
	.loh AdrpLdr	Lloh139, Lloh140
	.loh AdrpLdr	Lloh141, Lloh142
	.loh AdrpAdd	Lloh147, Lloh148
	.loh AdrpAdrp	Lloh145, Lloh147
	.loh AdrpLdr	Lloh145, Lloh146
	.loh AdrpAdd	Lloh143, Lloh144
	.loh AdrpAdd	Lloh153, Lloh154
	.loh AdrpAdrp	Lloh151, Lloh153
	.loh AdrpLdr	Lloh151, Lloh152
	.loh AdrpAdd	Lloh149, Lloh150
	.loh AdrpAdd	Lloh159, Lloh160
	.loh AdrpAdrp	Lloh157, Lloh159
	.loh AdrpLdr	Lloh157, Lloh158
	.loh AdrpAdd	Lloh155, Lloh156
	.loh AdrpLdr	Lloh161, Lloh162
	.loh AdrpLdr	Lloh163, Lloh164
	.loh AdrpLdr	Lloh165, Lloh166
	.loh AdrpAdd	Lloh169, Lloh170
	.loh AdrpLdrGot	Lloh167, Lloh168
	.loh AdrpAdd	Lloh173, Lloh174
	.loh AdrpAdd	Lloh171, Lloh172
	.loh AdrpAdd	Lloh177, Lloh178
	.loh AdrpAdd	Lloh175, Lloh176
	.loh AdrpLdr	Lloh182, Lloh183
	.loh AdrpAdrp	Lloh181, Lloh182
	.loh AdrpAdrp	Lloh179, Lloh181
	.loh AdrpLdr	Lloh179, Lloh180
	.loh AdrpAdd	Lloh184, Lloh185
	.loh AdrpLdrGotLdr	Lloh191, Lloh192, Lloh193
	.loh AdrpLdrGotLdr	Lloh188, Lloh189, Lloh190
	.loh AdrpAdrp	Lloh186, Lloh188
	.loh AdrpLdr	Lloh186, Lloh187
	.loh AdrpAdd	Lloh194, Lloh195
	.loh AdrpAdd	Lloh198, Lloh199
	.loh AdrpAdd	Lloh196, Lloh197
	.loh AdrpAdd	Lloh202, Lloh203
	.loh AdrpAdd	Lloh200, Lloh201
	.loh AdrpAdd	Lloh206, Lloh207
	.loh AdrpAdd	Lloh204, Lloh205
	.loh AdrpLdr	Lloh208, Lloh209
	.loh AdrpAdd	Lloh210, Lloh211
	.loh AdrpAdd	Lloh212, Lloh213
	.loh AdrpAdd	Lloh214, Lloh215
	.loh AdrpLdr	Lloh216, Lloh217
	.loh AdrpAdd	Lloh218, Lloh219
	.loh AdrpAdd	Lloh224, Lloh225
	.loh AdrpLdrGot	Lloh222, Lloh223
	.loh AdrpLdr	Lloh220, Lloh221
	.loh AdrpAdd	Lloh226, Lloh227
	.loh AdrpAdd	Lloh228, Lloh229
	.loh AdrpAdd	Lloh232, Lloh233
	.loh AdrpLdr	Lloh230, Lloh231
	.loh AdrpAdd	Lloh238, Lloh239
	.loh AdrpLdr	Lloh236, Lloh237
	.loh AdrpAdrp	Lloh234, Lloh236
	.loh AdrpLdr	Lloh234, Lloh235
	.loh AdrpAdd	Lloh240, Lloh241
	.loh AdrpAdd	Lloh242, Lloh243
	.loh AdrpAdd	Lloh248, Lloh249
	.loh AdrpLdr	Lloh246, Lloh247
	.loh AdrpAdrp	Lloh244, Lloh246
	.loh AdrpLdr	Lloh244, Lloh245
	.loh AdrpAdd	Lloh250, Lloh251
	.loh AdrpAdd	Lloh252, Lloh253
	.loh AdrpAdd	Lloh254, Lloh255
	.loh AdrpAdd	Lloh258, Lloh259
	.loh AdrpLdrGot	Lloh256, Lloh257
	.loh AdrpAdd	Lloh260, Lloh261
	.loh AdrpLdr	Lloh264, Lloh265
	.loh AdrpAdd	Lloh262, Lloh263
	.loh AdrpLdr	Lloh274, Lloh275
	.loh AdrpAdd	Lloh272, Lloh273
	.loh AdrpAdd	Lloh270, Lloh271
	.loh AdrpLdr	Lloh268, Lloh269
	.loh AdrpAdd	Lloh266, Lloh267
	.loh AdrpLdr	Lloh278, Lloh279
	.loh AdrpAdd	Lloh276, Lloh277
	.loh AdrpLdr	Lloh282, Lloh283
	.loh AdrpAdd	Lloh280, Lloh281
	.loh AdrpLdr	Lloh286, Lloh287
	.loh AdrpAdd	Lloh284, Lloh285
	.loh AdrpLdr	Lloh290, Lloh291
	.loh AdrpAdd	Lloh288, Lloh289
	.loh AdrpLdr	Lloh296, Lloh297
	.loh AdrpAdrp	Lloh294, Lloh296
	.loh AdrpLdr	Lloh294, Lloh295
	.loh AdrpAdd	Lloh292, Lloh293
	.loh AdrpLdr	Lloh302, Lloh303
	.loh AdrpAdrp	Lloh300, Lloh302
	.loh AdrpLdr	Lloh300, Lloh301
	.loh AdrpAdd	Lloh298, Lloh299
	.loh AdrpLdr	Lloh308, Lloh309
	.loh AdrpAdrp	Lloh306, Lloh308
	.loh AdrpLdr	Lloh306, Lloh307
	.loh AdrpAdd	Lloh304, Lloh305
	.loh AdrpLdr	Lloh314, Lloh315
	.loh AdrpAdrp	Lloh312, Lloh314
	.loh AdrpLdr	Lloh312, Lloh313
	.loh AdrpAdd	Lloh310, Lloh311
	.loh AdrpLdr	Lloh320, Lloh321
	.loh AdrpAdrp	Lloh318, Lloh320
	.loh AdrpLdr	Lloh318, Lloh319
	.loh AdrpAdd	Lloh316, Lloh317
	.loh AdrpLdr	Lloh322, Lloh323
	.loh AdrpAdd	Lloh324, Lloh325
	.loh AdrpLdr	Lloh328, Lloh329
	.loh AdrpAdd	Lloh326, Lloh327
	.loh AdrpLdr	Lloh332, Lloh333
	.loh AdrpAdd	Lloh330, Lloh331
	.loh AdrpLdr	Lloh336, Lloh337
	.loh AdrpAdd	Lloh334, Lloh335
	.loh AdrpLdr	Lloh340, Lloh341
	.loh AdrpAdd	Lloh338, Lloh339
	.loh AdrpLdr	Lloh344, Lloh345
	.loh AdrpAdd	Lloh342, Lloh343
	.loh AdrpLdr	Lloh348, Lloh349
	.loh AdrpAdd	Lloh346, Lloh347
	.loh AdrpLdr	Lloh352, Lloh353
	.loh AdrpAdd	Lloh350, Lloh351
	.loh AdrpLdr	Lloh354, Lloh355
	.loh AdrpAdd	Lloh356, Lloh357
	.loh AdrpLdr	Lloh358, Lloh359
	.loh AdrpAdd	Lloh360, Lloh361
	.loh AdrpLdr	Lloh362, Lloh363
	.loh AdrpAdd	Lloh364, Lloh365
	.loh AdrpLdr	Lloh366, Lloh367
	.loh AdrpAdd	Lloh368, Lloh369
	.loh AdrpAdd	Lloh370, Lloh371
	.loh AdrpAdd	Lloh372, Lloh373
	.loh AdrpAdd	Lloh380, Lloh381
	.loh AdrpLdr	Lloh378, Lloh379
	.loh AdrpAdrp	Lloh376, Lloh378
	.loh AdrpLdr	Lloh376, Lloh377
	.loh AdrpAdd	Lloh374, Lloh375
	.loh AdrpLdr	Lloh390, Lloh391
	.loh AdrpAdd	Lloh388, Lloh389
	.loh AdrpAdd	Lloh386, Lloh387
	.loh AdrpAdd	Lloh384, Lloh385
	.loh AdrpAdd	Lloh382, Lloh383
	.loh AdrpAdd	Lloh392, Lloh393
	.loh AdrpAdd	Lloh396, Lloh397
	.loh AdrpAdd	Lloh394, Lloh395
	.loh AdrpAdd	Lloh398, Lloh399
	.loh AdrpAdd	Lloh400, Lloh401
	.loh AdrpLdrGotLdr	Lloh402, Lloh403, Lloh404
	.loh AdrpAdd	Lloh409, Lloh410
	.loh AdrpLdr	Lloh407, Lloh408
	.loh AdrpAdrp	Lloh405, Lloh407
	.loh AdrpLdr	Lloh405, Lloh406
	.loh AdrpLdr	Lloh424, Lloh425
	.loh AdrpAdrp	Lloh423, Lloh424
	.loh AdrpAdrp	Lloh421, Lloh423
	.loh AdrpLdr	Lloh421, Lloh422
	.loh AdrpAdd	Lloh419, Lloh420
	.loh AdrpAdd	Lloh417, Lloh418
	.loh AdrpAdd	Lloh415, Lloh416
	.loh AdrpLdrGot	Lloh413, Lloh414
	.loh AdrpAdd	Lloh411, Lloh412
	.loh AdrpLdr	Lloh444, Lloh445
	.loh AdrpAdrp	Lloh442, Lloh444
	.loh AdrpLdr	Lloh442, Lloh443
	.loh AdrpAdd	Lloh440, Lloh441
	.loh AdrpAdd	Lloh438, Lloh439
	.loh AdrpAdd	Lloh436, Lloh437
	.loh AdrpAdd	Lloh434, Lloh435
	.loh AdrpAdd	Lloh432, Lloh433
	.loh AdrpAdd	Lloh430, Lloh431
	.loh AdrpAdd	Lloh428, Lloh429
	.loh AdrpLdrGot	Lloh426, Lloh427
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
	.uleb128 Ltmp72-Lfunc_begin5            ; >> Call Site 1 <<
	.uleb128 Ltmp77-Ltmp72                  ;   Call between Ltmp72 and Ltmp77
	.uleb128 Ltmp78-Lfunc_begin5            ;     jumps to Ltmp78
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp79-Lfunc_begin5            ; >> Call Site 2 <<
	.uleb128 Ltmp80-Ltmp79                  ;   Call between Ltmp79 and Ltmp80
	.uleb128 Ltmp81-Lfunc_begin5            ;     jumps to Ltmp81
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp82-Lfunc_begin5            ; >> Call Site 3 <<
	.uleb128 Ltmp83-Ltmp82                  ;   Call between Ltmp82 and Ltmp83
	.uleb128 Ltmp84-Lfunc_begin5            ;     jumps to Ltmp84
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp83-Lfunc_begin5            ; >> Call Site 4 <<
	.uleb128 Ltmp85-Ltmp83                  ;   Call between Ltmp83 and Ltmp85
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp85-Lfunc_begin5            ; >> Call Site 5 <<
	.uleb128 Ltmp88-Ltmp85                  ;   Call between Ltmp85 and Ltmp88
	.uleb128 Ltmp114-Lfunc_begin5           ;     jumps to Ltmp114
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp89-Lfunc_begin5            ; >> Call Site 6 <<
	.uleb128 Ltmp100-Ltmp89                 ;   Call between Ltmp89 and Ltmp100
	.uleb128 Ltmp101-Lfunc_begin5           ;     jumps to Ltmp101
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp102-Lfunc_begin5           ; >> Call Site 7 <<
	.uleb128 Ltmp111-Ltmp102                ;   Call between Ltmp102 and Ltmp111
	.uleb128 Ltmp405-Lfunc_begin5           ;     jumps to Ltmp405
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp112-Lfunc_begin5           ; >> Call Site 8 <<
	.uleb128 Ltmp113-Ltmp112                ;   Call between Ltmp112 and Ltmp113
	.uleb128 Ltmp114-Lfunc_begin5           ;     jumps to Ltmp114
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp115-Lfunc_begin5           ; >> Call Site 9 <<
	.uleb128 Ltmp116-Ltmp115                ;   Call between Ltmp115 and Ltmp116
	.uleb128 Ltmp117-Lfunc_begin5           ;     jumps to Ltmp117
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp118-Lfunc_begin5           ; >> Call Site 10 <<
	.uleb128 Ltmp119-Ltmp118                ;   Call between Ltmp118 and Ltmp119
	.uleb128 Ltmp120-Lfunc_begin5           ;     jumps to Ltmp120
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp121-Lfunc_begin5           ; >> Call Site 11 <<
	.uleb128 Ltmp132-Ltmp121                ;   Call between Ltmp121 and Ltmp132
	.uleb128 Ltmp145-Lfunc_begin5           ;     jumps to Ltmp145
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp133-Lfunc_begin5           ; >> Call Site 12 <<
	.uleb128 Ltmp136-Ltmp133                ;   Call between Ltmp133 and Ltmp136
	.uleb128 Ltmp405-Lfunc_begin5           ;     jumps to Ltmp405
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp137-Lfunc_begin5           ; >> Call Site 13 <<
	.uleb128 Ltmp144-Ltmp137                ;   Call between Ltmp137 and Ltmp144
	.uleb128 Ltmp145-Lfunc_begin5           ;     jumps to Ltmp145
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp146-Lfunc_begin5           ; >> Call Site 14 <<
	.uleb128 Ltmp151-Ltmp146                ;   Call between Ltmp146 and Ltmp151
	.uleb128 Ltmp405-Lfunc_begin5           ;     jumps to Ltmp405
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp152-Lfunc_begin5           ; >> Call Site 15 <<
	.uleb128 Ltmp167-Ltmp152                ;   Call between Ltmp152 and Ltmp167
	.uleb128 Ltmp168-Lfunc_begin5           ;     jumps to Ltmp168
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp169-Lfunc_begin5           ; >> Call Site 16 <<
	.uleb128 Ltmp180-Ltmp169                ;   Call between Ltmp169 and Ltmp180
	.uleb128 Ltmp405-Lfunc_begin5           ;     jumps to Ltmp405
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp181-Lfunc_begin5           ; >> Call Site 17 <<
	.uleb128 Ltmp192-Ltmp181                ;   Call between Ltmp181 and Ltmp192
	.uleb128 Ltmp381-Lfunc_begin5           ;     jumps to Ltmp381
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp193-Lfunc_begin5           ; >> Call Site 18 <<
	.uleb128 Ltmp194-Ltmp193                ;   Call between Ltmp193 and Ltmp194
	.uleb128 Ltmp405-Lfunc_begin5           ;     jumps to Ltmp405
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp195-Lfunc_begin5           ; >> Call Site 19 <<
	.uleb128 Ltmp198-Ltmp195                ;   Call between Ltmp195 and Ltmp198
	.uleb128 Ltmp381-Lfunc_begin5           ;     jumps to Ltmp381
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp199-Lfunc_begin5           ; >> Call Site 20 <<
	.uleb128 Ltmp200-Ltmp199                ;   Call between Ltmp199 and Ltmp200
	.uleb128 Ltmp405-Lfunc_begin5           ;     jumps to Ltmp405
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp201-Lfunc_begin5           ; >> Call Site 21 <<
	.uleb128 Ltmp212-Ltmp201                ;   Call between Ltmp201 and Ltmp212
	.uleb128 Ltmp381-Lfunc_begin5           ;     jumps to Ltmp381
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp213-Lfunc_begin5           ; >> Call Site 22 <<
	.uleb128 Ltmp214-Ltmp213                ;   Call between Ltmp213 and Ltmp214
	.uleb128 Ltmp405-Lfunc_begin5           ;     jumps to Ltmp405
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp215-Lfunc_begin5           ; >> Call Site 23 <<
	.uleb128 Ltmp220-Ltmp215                ;   Call between Ltmp215 and Ltmp220
	.uleb128 Ltmp381-Lfunc_begin5           ;     jumps to Ltmp381
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp221-Lfunc_begin5           ; >> Call Site 24 <<
	.uleb128 Ltmp222-Ltmp221                ;   Call between Ltmp221 and Ltmp222
	.uleb128 Ltmp405-Lfunc_begin5           ;     jumps to Ltmp405
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp223-Lfunc_begin5           ; >> Call Site 25 <<
	.uleb128 Ltmp234-Ltmp223                ;   Call between Ltmp223 and Ltmp234
	.uleb128 Ltmp381-Lfunc_begin5           ;     jumps to Ltmp381
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp235-Lfunc_begin5           ; >> Call Site 26 <<
	.uleb128 Ltmp236-Ltmp235                ;   Call between Ltmp235 and Ltmp236
	.uleb128 Ltmp405-Lfunc_begin5           ;     jumps to Ltmp405
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp237-Lfunc_begin5           ; >> Call Site 27 <<
	.uleb128 Ltmp242-Ltmp237                ;   Call between Ltmp237 and Ltmp242
	.uleb128 Ltmp381-Lfunc_begin5           ;     jumps to Ltmp381
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp243-Lfunc_begin5           ; >> Call Site 28 <<
	.uleb128 Ltmp244-Ltmp243                ;   Call between Ltmp243 and Ltmp244
	.uleb128 Ltmp405-Lfunc_begin5           ;     jumps to Ltmp405
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp245-Lfunc_begin5           ; >> Call Site 29 <<
	.uleb128 Ltmp250-Ltmp245                ;   Call between Ltmp245 and Ltmp250
	.uleb128 Ltmp381-Lfunc_begin5           ;     jumps to Ltmp381
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp251-Lfunc_begin5           ; >> Call Site 30 <<
	.uleb128 Ltmp252-Ltmp251                ;   Call between Ltmp251 and Ltmp252
	.uleb128 Ltmp405-Lfunc_begin5           ;     jumps to Ltmp405
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp253-Lfunc_begin5           ; >> Call Site 31 <<
	.uleb128 Ltmp280-Ltmp253                ;   Call between Ltmp253 and Ltmp280
	.uleb128 Ltmp381-Lfunc_begin5           ;     jumps to Ltmp381
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp281-Lfunc_begin5           ; >> Call Site 32 <<
	.uleb128 Ltmp304-Ltmp281                ;   Call between Ltmp281 and Ltmp304
	.uleb128 Ltmp405-Lfunc_begin5           ;     jumps to Ltmp405
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp305-Lfunc_begin5           ; >> Call Site 33 <<
	.uleb128 Ltmp322-Ltmp305                ;   Call between Ltmp305 and Ltmp322
	.uleb128 Ltmp381-Lfunc_begin5           ;     jumps to Ltmp381
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp323-Lfunc_begin5           ; >> Call Site 34 <<
	.uleb128 Ltmp338-Ltmp323                ;   Call between Ltmp323 and Ltmp338
	.uleb128 Ltmp405-Lfunc_begin5           ;     jumps to Ltmp405
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp339-Lfunc_begin5           ; >> Call Site 35 <<
	.uleb128 Ltmp342-Ltmp339                ;   Call between Ltmp339 and Ltmp342
	.uleb128 Ltmp381-Lfunc_begin5           ;     jumps to Ltmp381
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp343-Lfunc_begin5           ; >> Call Site 36 <<
	.uleb128 Ltmp344-Ltmp343                ;   Call between Ltmp343 and Ltmp344
	.uleb128 Ltmp405-Lfunc_begin5           ;     jumps to Ltmp405
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp345-Lfunc_begin5           ; >> Call Site 37 <<
	.uleb128 Ltmp348-Ltmp345                ;   Call between Ltmp345 and Ltmp348
	.uleb128 Ltmp381-Lfunc_begin5           ;     jumps to Ltmp381
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp349-Lfunc_begin5           ; >> Call Site 38 <<
	.uleb128 Ltmp350-Ltmp349                ;   Call between Ltmp349 and Ltmp350
	.uleb128 Ltmp405-Lfunc_begin5           ;     jumps to Ltmp405
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp351-Lfunc_begin5           ; >> Call Site 39 <<
	.uleb128 Ltmp354-Ltmp351                ;   Call between Ltmp351 and Ltmp354
	.uleb128 Ltmp381-Lfunc_begin5           ;     jumps to Ltmp381
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp355-Lfunc_begin5           ; >> Call Site 40 <<
	.uleb128 Ltmp356-Ltmp355                ;   Call between Ltmp355 and Ltmp356
	.uleb128 Ltmp405-Lfunc_begin5           ;     jumps to Ltmp405
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp357-Lfunc_begin5           ; >> Call Site 41 <<
	.uleb128 Ltmp362-Ltmp357                ;   Call between Ltmp357 and Ltmp362
	.uleb128 Ltmp381-Lfunc_begin5           ;     jumps to Ltmp381
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp363-Lfunc_begin5           ; >> Call Site 42 <<
	.uleb128 Ltmp364-Ltmp363                ;   Call between Ltmp363 and Ltmp364
	.uleb128 Ltmp405-Lfunc_begin5           ;     jumps to Ltmp405
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp365-Lfunc_begin5           ; >> Call Site 43 <<
	.uleb128 Ltmp370-Ltmp365                ;   Call between Ltmp365 and Ltmp370
	.uleb128 Ltmp381-Lfunc_begin5           ;     jumps to Ltmp381
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp371-Lfunc_begin5           ; >> Call Site 44 <<
	.uleb128 Ltmp374-Ltmp371                ;   Call between Ltmp371 and Ltmp374
	.uleb128 Ltmp405-Lfunc_begin5           ;     jumps to Ltmp405
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp375-Lfunc_begin5           ; >> Call Site 45 <<
	.uleb128 Ltmp380-Ltmp375                ;   Call between Ltmp375 and Ltmp380
	.uleb128 Ltmp381-Lfunc_begin5           ;     jumps to Ltmp381
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp395-Lfunc_begin5           ; >> Call Site 46 <<
	.uleb128 Ltmp404-Ltmp395                ;   Call between Ltmp395 and Ltmp404
	.uleb128 Ltmp405-Lfunc_begin5           ;     jumps to Ltmp405
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp404-Lfunc_begin5           ; >> Call Site 47 <<
	.uleb128 Ltmp382-Ltmp404                ;   Call between Ltmp404 and Ltmp382
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp382-Lfunc_begin5           ; >> Call Site 48 <<
	.uleb128 Ltmp387-Ltmp382                ;   Call between Ltmp382 and Ltmp387
	.uleb128 Ltmp388-Lfunc_begin5           ;     jumps to Ltmp388
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp389-Lfunc_begin5           ; >> Call Site 49 <<
	.uleb128 Ltmp394-Ltmp389                ;   Call between Ltmp389 and Ltmp394
	.uleb128 Ltmp405-Lfunc_begin5           ;     jumps to Ltmp405
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp394-Lfunc_begin5           ; >> Call Site 50 <<
	.uleb128 Lfunc_end5-Ltmp394             ;   Call between Ltmp394 and Lfunc_end5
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
Ltmp2005:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2005
Lttbase5:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function ti_drop_stale_test_window
_ti_drop_stale_test_window:             ; @ti_drop_stale_test_window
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
	adrp	x19, _gTestWin@PAGE
	ldr	x8, [x19, _gTestWin@PAGEOFF]
Lloh446:
	adrp	x9, _gTestWindowSBpid@PAGE
Lloh447:
	adrp	x10, _g_inj_sbpid@GOTPAGE
Lloh448:
	ldr	x10, [x10, _g_inj_sbpid@GOTPAGEOFF]
Lloh449:
	ldr	x9, [x9, _gTestWindowSBpid@PAGEOFF]
Lloh450:
	ldr	x10, [x10]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	ccmp	x10, #0, #4, ne
	ccmp	x9, x10, #4, ne
	b.eq	LBB6_2
; %bb.1:
	stp	x9, x10, [sp]
Lloh451:
	adrp	x0, l__unnamed_cfstring_.379@PAGE
Lloh452:
	add	x0, x0, l__unnamed_cfstring_.379@PAGEOFF
	bl	_rl_log
	bl	_ti_test_window_retire
	ldr	x8, [x19, _gTestWin@PAGEOFF]
LBB6_2:
	cbz	x8, LBB6_5
; %bb.3:
Lloh453:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh454:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh455:
	ldr	w8, [x8]
Lloh456:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh457:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh458:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB6_5
; %bb.4:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2006
	brk	#0xc471
Ltmp2006:
	b	_ti_test_window_retire
LBB6_5:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
	.loh AdrpLdrGotLdr	Lloh447, Lloh448, Lloh450
	.loh AdrpLdr	Lloh446, Lloh449
	.loh AdrpAdd	Lloh451, Lloh452
	.loh AdrpLdrGotLdr	Lloh456, Lloh457, Lloh458
	.loh AdrpLdrGotLdr	Lloh453, Lloh454, Lloh455
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function ti_refresh_geometry
lCPI7_0:
	.quad	0x408b500000000000              ; double 874
lCPI7_1:
	.quad	0x4079200000000000              ; double 402
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_ti_refresh_geometry:                   ; @ti_refresh_geometry
Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception6
; %bb.0:
	pacibsp
	stp	d9, d8, [sp, #-96]!             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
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
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset b8, -88
	.cfi_offset b9, -96
Lloh459:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh460:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh461:
	ldr	w8, [x8]
Lloh462:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh463:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh464:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB7_2
; %bb.1:
	mov	w19, #-1                        ; =0xffffffff
	b	LBB7_59
LBB7_2:
Lloh465:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.380@PAGE
Lloh466:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.380@PAGEOFF]
Lloh467:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.382@PAGE
Lloh468:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.382@PAGEOFF]
Ltmp406:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp407:
; %bb.3:
	mov	x19, x0
Lloh469:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.384@PAGE
Lloh470:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.384@PAGEOFF]
Ltmp408:
	bl	_objc_msgSend
Ltmp409:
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
	b.hi	LBB7_6
LBB7_5:
Lloh471:
	adrp	x19, _gLock@PAGE
Lloh472:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh473:
	adrp	x8, _gState@PAGE
Lloh474:
	add	x8, x8, _gState@PAGEOFF
	ldr	w9, [x8, #20]
	ldp	d0, d1, [x8]
	cmp	w9, #0
	fcsel	d8, d8, d1, eq
	fcsel	d9, d9, d0, eq
	mov	x0, x19
	bl	_pthread_mutex_unlock
	fminnm	d0, d9, d8
	fmov	d1, #1.00000000
	fcmp	d0, d1
Lloh475:
	adrp	x8, lCPI7_0@PAGE
Lloh476:
	ldr	d0, [x8, lCPI7_0@PAGEOFF]
	fcsel	d8, d0, d8, ls
Lloh477:
	adrp	x8, lCPI7_1@PAGE
Lloh478:
	ldr	d0, [x8, lCPI7_1@PAGEOFF]
	fcsel	d9, d0, d9, ls
LBB7_6:
	bl	_CACurrentMediaTime
	adrp	x25, _gHaveRotation@PAGE
	ldrb	w9, [x25, _gHaveRotation@PAGEOFF]
	adrp	x8, _gLastOrientPoll@PAGE
	cmp	w9, #1
	b.ne	LBB7_9
; %bb.7:
	ldr	d1, [x8, _gLastOrientPoll@PAGEOFF]
	fsub	d1, d0, d1
	fmov	d2, #0.25000000
	fcmp	d1, d2
	b.pl	LBB7_9
; %bb.8:
Lloh479:
	adrp	x8, _gDetectedRotation@PAGE
Lloh480:
	ldr	w19, [x8, _gDetectedRotation@PAGEOFF]
	b	LBB7_57
LBB7_9:
	str	d0, [x8, _gLastOrientPoll@PAGEOFF]
	adrp	x8, _gOrientNotifStarted@PAGE
	ldrb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh481:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.387@PAGE
Lloh482:
	ldr	x19, [x10, _OBJC_SELECTOR_REFERENCES_.387@PAGEOFF]
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.385@PAGE
	tbnz	w9, #0, LBB7_13
; %bb.10:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.385@PAGEOFF]
Ltmp411:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp412:
; %bb.11:
	mov	x20, x0
Lloh483:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.389@PAGE
Lloh484:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.389@PAGEOFF]
Ltmp413:
	bl	_objc_msgSend
Ltmp414:
; %bb.12:
	mov	x0, x20
	bl	_objc_release
LBB7_13:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.385@PAGEOFF]
Ltmp416:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp417:
; %bb.14:
	mov	x20, x0
Lloh485:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.391@PAGE
Lloh486:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.391@PAGEOFF]
Ltmp418:
	bl	_objc_msgSend
Ltmp419:
; %bb.15:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
LBB7_16:
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.392@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.392@PAGEOFF]
Lloh487:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.394@PAGE
Lloh488:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.394@PAGEOFF]
Ltmp421:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp422:
; %bb.17:
	mov	x22, x0
Lloh489:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.396@PAGE
Lloh490:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.396@PAGEOFF]
Ltmp423:
	bl	_objc_msgSend
Ltmp424:
; %bb.18:
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
LBB7_19:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.392@PAGEOFF]
Ltmp426:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp427:
; %bb.20:
	mov	x22, x0
	cbz	x0, LBB7_25
; %bb.21:
Lloh491:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.398@PAGE
Lloh492:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.398@PAGEOFF]
Ltmp428:
	mov	x0, x22
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp429:
; %bb.22:
	tbz	w0, #0, LBB7_25
; %bb.23:
Ltmp430:
	mov	x0, x22
	mov	x1, x21
	bl	_objc_msgSend
Ltmp431:
; %bb.24:
	mov	x21, x0
	b	LBB7_26
LBB7_25:
	mov	w21, #0                         ; =0x0
LBB7_26:
	mov	x0, x22
	bl	_objc_release
LBB7_27:
Ltmp433:
Lloh493:
	adrp	x0, l__unnamed_cfstring_.401@PAGE
Lloh494:
	add	x0, x0, l__unnamed_cfstring_.401@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp434:
; %bb.28:
	cbz	x0, LBB7_43
; %bb.29:
Ltmp436:
	bl	_objc_alloc_init
Ltmp437:
; %bb.30:
	mov	x23, x0
	cbz	x0, LBB7_35
; %bb.31:
Lloh495:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.398@PAGE
Lloh496:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.398@PAGEOFF]
Ltmp438:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp439:
; %bb.32:
	tbz	w0, #0, LBB7_35
; %bb.33:
Ltmp440:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_msgSend
Ltmp441:
; %bb.34:
	mov	x22, x0
	b	LBB7_36
LBB7_35:
	mov	w22, #0                         ; =0x0
LBB7_36:
	mov	x0, x23
	bl	_objc_release
	b	LBB7_44
LBB7_37:
Ltmp415:
	cmp	w1, #1
	b.ne	LBB7_73
; %bb.38:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB7_13
LBB7_39:
Ltmp435:
	b	LBB7_41
LBB7_40:
Ltmp442:
LBB7_41:
	cmp	w1, #1
	b.ne	LBB7_73
; %bb.42:
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB7_43:
	mov	w22, #0                         ; =0x0
LBB7_44:
Ltmp443:
	bl	_ti_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp444:
; %bb.45:
	mov	x24, x0
	cbz	x0, LBB7_48
; %bb.46:
Lloh497:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.403@PAGE
Lloh498:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.403@PAGEOFF]
Ltmp445:
	mov	x0, x24
	bl	_objc_msgSend
Ltmp446:
; %bb.47:
	mov	x23, x0
	b	LBB7_49
LBB7_48:
	mov	w23, #0                         ; =0x0
LBB7_49:
	mov	x0, x24
	bl	_objc_release
LBB7_50:
Lloh499:
	adrp	x8, _gDetectRawDevice@PAGE
	str	w19, [x8, _gDetectRawDevice@PAGEOFF]
Lloh500:
	adrp	x8, _gDetectRawUI@PAGE
	adrp	x9, _gDetectRawScene@PAGE
	str	w20, [x8, _gDetectRawUI@PAGEOFF]
	str	w23, [x9, _gDetectRawScene@PAGEOFF]
Lloh501:
	adrp	x8, _gDetectRawActive@PAGE
	str	w21, [x8, _gDetectRawActive@PAGEOFF]
	adrp	x10, _gDetectRawFBS@PAGE
	sub	w9, w21, #1
Lloh502:
	adrp	x8, l__unnamed_cfstring_.37@PAGE
Lloh503:
	add	x8, x8, l__unnamed_cfstring_.37@PAGEOFF
	adrp	x20, _gDetectedRotation@PAGE
	str	w22, [x10, _gDetectRawFBS@PAGEOFF]
	adrp	x21, _gRotationSource@PAGE
	cmp	w9, #4
	b.lo	LBB7_54
; %bb.51:
	ldr	x0, [x21, _gRotationSource@PAGEOFF]
	str	x8, [x21, _gRotationSource@PAGEOFF]
	bl	_objc_release
	sub	w9, w19, #1
Lloh504:
	adrp	x8, l__unnamed_cfstring_.170@PAGE
Lloh505:
	add	x8, x8, l__unnamed_cfstring_.170@PAGEOFF
	cmp	w9, #4
	b.lo	LBB7_54
; %bb.52:
	ldr	x0, [x21, _gRotationSource@PAGEOFF]
	str	x8, [x21, _gRotationSource@PAGEOFF]
	bl	_objc_release
	sub	w9, w22, #1
Lloh506:
	adrp	x8, l__unnamed_cfstring_.179@PAGE
Lloh507:
	add	x8, x8, l__unnamed_cfstring_.179@PAGEOFF
	cmp	w9, #4
	b.lo	LBB7_54
; %bb.53:
	ldr	x0, [x21, _gRotationSource@PAGEOFF]
	str	x8, [x21, _gRotationSource@PAGEOFF]
	bl	_objc_release
	sub	w9, w23, #1
Lloh508:
	adrp	x8, l__unnamed_cfstring_.176@PAGE
Lloh509:
	add	x8, x8, l__unnamed_cfstring_.176@PAGEOFF
	cmp	w9, #4
	b.hs	LBB7_60
LBB7_54:
Lloh510:
	adrp	x10, l_switch.table.ti_refresh_geometry.954@PAGE
Lloh511:
	add	x10, x10, l_switch.table.ti_refresh_geometry.954@PAGEOFF
	ldr	w19, [x10, w9, uxtw #2]
LBB7_55:
	ldr	x0, [x21, _gRotationSource@PAGEOFF]
	str	x8, [x21, _gRotationSource@PAGEOFF]
	bl	_objc_release
LBB7_56:
	str	w19, [x20, _gDetectedRotation@PAGEOFF]
	mov	w8, #1                          ; =0x1
	strb	w8, [x25, _gHaveRotation@PAGEOFF]
LBB7_57:
Lloh512:
	adrp	x20, _gLock@PAGE
Lloh513:
	add	x20, x20, _gLock@PAGEOFF
	mov	x0, x20
	bl	_pthread_mutex_lock
Lloh514:
	adrp	x8, _gState@PAGE
Lloh515:
	add	x8, x8, _gState@PAGEOFF
	stp	d9, d8, [x8]
	mov	w9, #1                          ; =0x1
	stp	w19, w9, [x8, #16]
	mov	x0, x20
	bl	_pthread_mutex_unlock
Lloh516:
	adrp	x8, _gTestWin@PAGE
Lloh517:
	ldr	x8, [x8, _gTestWin@PAGEOFF]
	cbz	x8, LBB7_59
; %bb.58:
	bl	_ti_test_layout
LBB7_59:
	mov	x0, x19
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #96               ; 16-byte Folded Reload
	retab
LBB7_60:
	ldr	x0, [x21, _gRotationSource@PAGEOFF]
	str	x8, [x21, _gRotationSource@PAGEOFF]
	bl	_objc_release
	ldrb	w8, [x25, _gHaveRotation@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB7_62
; %bb.61:
	ldr	w19, [x20, _gDetectedRotation@PAGEOFF]
	ldr	x0, [x21, _gRotationSource@PAGEOFF]
Lloh518:
	adrp	x8, l__unnamed_cfstring_.406@PAGE
Lloh519:
	add	x8, x8, l__unnamed_cfstring_.406@PAGEOFF
	str	x8, [x21, _gRotationSource@PAGEOFF]
	bl	_objc_release
	tbz	w19, #31, LBB7_56
LBB7_62:
	mov	w19, #0                         ; =0x0
Lloh520:
	adrp	x8, l__unnamed_cfstring_.8@PAGE
Lloh521:
	add	x8, x8, l__unnamed_cfstring_.8@PAGEOFF
	b	LBB7_55
LBB7_63:
Ltmp447:
	cmp	w1, #1
	b.ne	LBB7_73
; %bb.64:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w23, #0                         ; =0x0
	b	LBB7_50
LBB7_65:
Ltmp432:
	cmp	w1, #1
	b.ne	LBB7_73
; %bb.66:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w21, #0                         ; =0x0
	b	LBB7_27
LBB7_67:
Ltmp425:
	cmp	w1, #1
	b.ne	LBB7_73
; %bb.68:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w20, #0                         ; =0x0
	b	LBB7_19
LBB7_69:
Ltmp420:
	cmp	w1, #1
	b.ne	LBB7_73
; %bb.70:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w19, #0                         ; =0x0
	b	LBB7_16
LBB7_71:
Ltmp410:
	cmp	w1, #1
	b.ne	LBB7_73
; %bb.72:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	movi.2d	v9, #0000000000000000
	movi.2d	v8, #0000000000000000
	b	LBB7_5
LBB7_73:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh462, Lloh463, Lloh464
	.loh AdrpLdrGotLdr	Lloh459, Lloh460, Lloh461
	.loh AdrpLdr	Lloh467, Lloh468
	.loh AdrpAdrp	Lloh465, Lloh467
	.loh AdrpLdr	Lloh465, Lloh466
	.loh AdrpLdr	Lloh469, Lloh470
	.loh AdrpLdr	Lloh477, Lloh478
	.loh AdrpAdrp	Lloh475, Lloh477
	.loh AdrpLdr	Lloh475, Lloh476
	.loh AdrpAdd	Lloh473, Lloh474
	.loh AdrpAdd	Lloh471, Lloh472
	.loh AdrpLdr	Lloh479, Lloh480
	.loh AdrpLdr	Lloh481, Lloh482
	.loh AdrpLdr	Lloh483, Lloh484
	.loh AdrpLdr	Lloh485, Lloh486
	.loh AdrpLdr	Lloh487, Lloh488
	.loh AdrpLdr	Lloh489, Lloh490
	.loh AdrpLdr	Lloh491, Lloh492
	.loh AdrpAdd	Lloh493, Lloh494
	.loh AdrpLdr	Lloh495, Lloh496
	.loh AdrpLdr	Lloh497, Lloh498
	.loh AdrpAdd	Lloh502, Lloh503
	.loh AdrpAdrp	Lloh501, Lloh502
	.loh AdrpAdrp	Lloh500, Lloh501
	.loh AdrpAdrp	Lloh499, Lloh500
	.loh AdrpAdd	Lloh504, Lloh505
	.loh AdrpAdd	Lloh506, Lloh507
	.loh AdrpAdd	Lloh508, Lloh509
	.loh AdrpAdd	Lloh510, Lloh511
	.loh AdrpLdr	Lloh516, Lloh517
	.loh AdrpAdd	Lloh514, Lloh515
	.loh AdrpAdd	Lloh512, Lloh513
	.loh AdrpAdd	Lloh518, Lloh519
	.loh AdrpAdd	Lloh520, Lloh521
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
	.uleb128 Ltmp406-Lfunc_begin6           ; >> Call Site 1 <<
	.uleb128 Ltmp409-Ltmp406                ;   Call between Ltmp406 and Ltmp409
	.uleb128 Ltmp410-Lfunc_begin6           ;     jumps to Ltmp410
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp409-Lfunc_begin6           ; >> Call Site 2 <<
	.uleb128 Ltmp411-Ltmp409                ;   Call between Ltmp409 and Ltmp411
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp411-Lfunc_begin6           ; >> Call Site 3 <<
	.uleb128 Ltmp414-Ltmp411                ;   Call between Ltmp411 and Ltmp414
	.uleb128 Ltmp415-Lfunc_begin6           ;     jumps to Ltmp415
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp414-Lfunc_begin6           ; >> Call Site 4 <<
	.uleb128 Ltmp416-Ltmp414                ;   Call between Ltmp414 and Ltmp416
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp416-Lfunc_begin6           ; >> Call Site 5 <<
	.uleb128 Ltmp419-Ltmp416                ;   Call between Ltmp416 and Ltmp419
	.uleb128 Ltmp420-Lfunc_begin6           ;     jumps to Ltmp420
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp419-Lfunc_begin6           ; >> Call Site 6 <<
	.uleb128 Ltmp421-Ltmp419                ;   Call between Ltmp419 and Ltmp421
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp421-Lfunc_begin6           ; >> Call Site 7 <<
	.uleb128 Ltmp424-Ltmp421                ;   Call between Ltmp421 and Ltmp424
	.uleb128 Ltmp425-Lfunc_begin6           ;     jumps to Ltmp425
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp424-Lfunc_begin6           ; >> Call Site 8 <<
	.uleb128 Ltmp426-Ltmp424                ;   Call between Ltmp424 and Ltmp426
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp426-Lfunc_begin6           ; >> Call Site 9 <<
	.uleb128 Ltmp431-Ltmp426                ;   Call between Ltmp426 and Ltmp431
	.uleb128 Ltmp432-Lfunc_begin6           ;     jumps to Ltmp432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp431-Lfunc_begin6           ; >> Call Site 10 <<
	.uleb128 Ltmp433-Ltmp431                ;   Call between Ltmp431 and Ltmp433
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp433-Lfunc_begin6           ; >> Call Site 11 <<
	.uleb128 Ltmp434-Ltmp433                ;   Call between Ltmp433 and Ltmp434
	.uleb128 Ltmp435-Lfunc_begin6           ;     jumps to Ltmp435
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp436-Lfunc_begin6           ; >> Call Site 12 <<
	.uleb128 Ltmp441-Ltmp436                ;   Call between Ltmp436 and Ltmp441
	.uleb128 Ltmp442-Lfunc_begin6           ;     jumps to Ltmp442
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp441-Lfunc_begin6           ; >> Call Site 13 <<
	.uleb128 Ltmp443-Ltmp441                ;   Call between Ltmp441 and Ltmp443
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp443-Lfunc_begin6           ; >> Call Site 14 <<
	.uleb128 Ltmp446-Ltmp443                ;   Call between Ltmp443 and Ltmp446
	.uleb128 Ltmp447-Lfunc_begin6           ;     jumps to Ltmp447
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp446-Lfunc_begin6           ; >> Call Site 15 <<
	.uleb128 Lfunc_end6-Ltmp446             ;   Call between Ltmp446 and Lfunc_end6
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
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2007:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2007
Lttbase6:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function ti_test_layout
lCPI8_0:
	.quad	0x406b800000000000              ; double 220
lCPI8_1:
	.quad	0x3fd6666666666666              ; double 0.34999999999999998
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_ti_test_layout:                        ; @ti_test_layout
Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception7
; %bb.0:
	pacibsp
	sub	sp, sp, #192
	stp	d13, d12, [sp, #80]             ; 16-byte Folded Spill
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
	.cfi_offset b12, -104
	.cfi_offset b13, -112
	adrp	x20, _gTestWin@PAGE
	ldr	x8, [x20, _gTestWin@PAGEOFF]
	adrp	x22, _gTestView@PAGE
	ldr	x9, [x22, _gTestView@PAGEOFF]
	adrp	x21, _gTestLabel@PAGE
	ldr	x10, [x21, _gTestLabel@PAGEOFF]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	ccmp	x10, #0, #4, ne
	b.eq	LBB8_21
; %bb.1:
Ltmp448:
Lloh522:
	adrp	x0, _gLock@PAGE
Lloh523:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp449:
; %bb.2:
Lloh524:
	adrp	x8, _gState@PAGE
Lloh525:
	add	x8, x8, _gState@PAGEOFF
	ldp	d8, d9, [x8]
	ldr	w19, [x8, #16]
Ltmp450:
Lloh526:
	adrp	x0, _gLock@PAGE
Lloh527:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp451:
; %bb.3:
	fmov	d0, #1.00000000
	fcmp	d8, d0
	fccmp	d9, d0, #0, hi
	b.ls	LBB8_21
; %bb.4:
	adrp	x23, _gTestWindowModeKnown@PAGE
	ldrb	w8, [x23, _gTestWindowModeKnown@PAGEOFF]
	tbnz	w8, #0, LBB8_11
; %bb.5:
	ldr	x0, [x20, _gTestWin@PAGEOFF]
Lloh528:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.384@PAGE
Lloh529:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.384@PAGEOFF]
Ltmp453:
	bl	_objc_msgSend
Ltmp454:
; %bb.6:
	mov.16b	v10, v2
	mov.16b	v11, v3
	fmov	d0, #1.00000000
	fcmp	d2, d0
	fccmp	d3, d0, #0, hi
	b.ls	LBB8_21
; %bb.7:
Ltmp455:
	mov.16b	v0, v10
	mov.16b	v1, v11
	mov.16b	v2, v8
	mov.16b	v3, v9
	bl	_ti_window_mode
Ltmp456:
; %bb.8:
	adrp	x24, _gTestWindowMode@PAGE
	str	w0, [x24, _gTestWindowMode@PAGEOFF]
	mov	w8, #1                          ; =0x1
	strb	w8, [x23, _gTestWindowModeKnown@PAGEOFF]
Ltmp457:
Lloh530:
	adrp	x0, _gLock@PAGE
Lloh531:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp458:
; %bb.9:
Lloh532:
	adrp	x8, _gState@PAGE+24
Lloh533:
	add	x8, x8, _gState@PAGEOFF+24
	stp	d10, d11, [x8]
Ltmp459:
Lloh534:
	adrp	x0, _gLock@PAGE
Lloh535:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp460:
; %bb.10:
	ldr	w8, [x24, _gTestWindowMode@PAGEOFF]
Lloh536:
	adrp	x9, l_.str.431@PAGE
Lloh537:
	add	x9, x9, l_.str.431@PAGEOFF
Lloh538:
	adrp	x10, l_.str.430@PAGE
Lloh539:
	add	x10, x10, l_.str.430@PAGEOFF
	cmp	w8, #1
	csel	x8, x10, x9, eq
Ltmp461:
	stp	d8, d9, [sp, #24]
	stp	d10, d11, [sp, #8]
	str	x8, [sp]
Lloh540:
	adrp	x0, l__unnamed_cfstring_.429@PAGE
Lloh541:
	add	x0, x0, l__unnamed_cfstring_.429@PAGEOFF
	bl	_rl_log
Ltmp462:
LBB8_11:
Lloh542:
	adrp	x8, _gTestWindowMode@PAGE
Lloh543:
	ldr	w23, [x8, _gTestWindowMode@PAGEOFF]
	stp	xzr, xzr, [sp, #64]
Ltmp464:
	add	x1, sp, #72
	add	x2, sp, #64
	mov	x0, x19
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_ti_logical_size
Ltmp465:
; %bb.12:
	ldr	d1, [sp, #72]
	mov	x8, #-4589730970243956736       ; =0xc04e000000000000
	fmov	d2, x8
	fadd	d0, d1, d2
Lloh544:
	adrp	x8, lCPI8_0@PAGE
Lloh545:
	ldr	d3, [x8, lCPI8_0@PAGEOFF]
	fcmp	d0, d3
	fcsel	d3, d3, d0, gt
	fmov	d0, #0.50000000
	fmul	d10, d1, d0
	mov	x8, #4635329916471083008        ; =0x4054000000000000
	fmov	d1, x8
	fcmp	d3, d1
	fcsel	d12, d10, d3, mi
	ldr	d1, [sp, #64]
	fadd	d2, d1, d2
	mov	x8, #4638989091168321536        ; =0x4061000000000000
	fmov	d3, x8
	fcmp	d2, d3
	fcsel	d2, d3, d2, gt
Lloh546:
	adrp	x8, lCPI8_1@PAGE
Lloh547:
	ldr	d3, [x8, lCPI8_1@PAGEOFF]
	fmul	d3, d1, d3
	mov	x8, #4633641066610819072        ; =0x404e000000000000
	fmov	d4, x8
	fcmp	d2, d4
	fcsel	d13, d3, d2, mi
	fmov	d2, #1.00000000
	fcmp	d12, d2
	fccmp	d13, d2, #8, pl
	b.mi	LBB8_21
; %bb.13:
	fmul	d11, d1, d0
	stp	xzr, xzr, [sp, #48]
Ltmp467:
	add	x1, sp, #56
	add	x2, sp, #48
	mov	x0, x19
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_ti_logical_to_natural
Ltmp468:
; %bb.14:
	mov.16b	v8, v13
	mov.16b	v9, v12
	mov.16b	v1, v11
	mov.16b	v0, v10
	cbnz	w23, LBB8_16
; %bb.15:
	ldp	d1, d0, [sp, #48]
	cmp	w19, #90
	fcsel	d2, d13, d12, ne
	fcsel	d3, d12, d13, ne
	cmp	w19, #270
	fcsel	d8, d12, d2, eq
	fcsel	d9, d13, d3, eq
LBB8_16:
	fmov	d2, #0.50000000
	fmul	d3, d9, d2
	fsub	d0, d0, d3
	fmul	d2, d8, d2
	fsub	d1, d1, d2
	ldr	x0, [x20, _gTestWin@PAGEOFF]
Lloh548:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.433@PAGE
Lloh549:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.433@PAGEOFF]
Ltmp470:
	mov	x1, x20
	mov.16b	v2, v9
	mov.16b	v3, v8
	bl	_objc_msgSend
Ltmp471:
; %bb.17:
	ldr	x0, [x22, _gTestView@PAGEOFF]
Ltmp472:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x1, x20
	mov.16b	v2, v9
	mov.16b	v3, v8
	bl	_objc_msgSend
Ltmp473:
; %bb.18:
	fmov	d0, #-20.00000000
	fadd	d2, d9, d0
	fadd	d3, d8, d0
	ldr	x0, [x21, _gTestLabel@PAGEOFF]
Ltmp474:
	fmov	d0, #10.00000000
	fmov	d1, #10.00000000
	mov	x1, x20
	bl	_objc_msgSend
Ltmp475:
; %bb.19:
Ltmp477:
Lloh550:
	adrp	x0, _gLock@PAGE
Lloh551:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp478:
; %bb.20:
	cmp	w19, #90
	mov	w8, #270                        ; =0x10e
	ccmp	w19, w8, #4, ne
	fcsel	d0, d12, d13, eq
	fcsel	d1, d13, d12, eq
Lloh552:
	adrp	x8, _gState@PAGE+40
Lloh553:
	add	x8, x8, _gState@PAGEOFF+40
	mov	w9, #1                          ; =0x1
	stp	w23, w9, [x8]
	fmov	d2, #0.50000000
	fmul	d3, d12, d2
	fsub	d3, d10, d3
	fmul	d4, d13, d2
	fsub	d4, d11, d4
	stp	d3, d4, [x8, #408]
	stp	d12, d13, [x8, #424]
	stp	d10, d11, [x8, #440]
	ldp	d5, d3, [sp, #48]
	fmul	d4, d1, d2
	fsub	d4, d3, d4
	fmul	d2, d0, d2
	fsub	d2, d5, d2
	stp	d4, d2, [x8, #456]
	stp	d1, d0, [x8, #472]
	stp	d3, d5, [x8, #488]
	str	w9, [x8, #504]
Ltmp479:
Lloh554:
	adrp	x0, _gLock@PAGE
Lloh555:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp480:
LBB8_21:
	ldp	x29, x30, [sp, #176]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #160]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #144]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #128]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #112]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #96]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #80]             ; 16-byte Folded Reload
	add	sp, sp, #192
	retab
LBB8_22:
Ltmp469:
	b	LBB8_28
LBB8_23:
Ltmp481:
	b	LBB8_28
LBB8_24:
Ltmp466:
	b	LBB8_28
LBB8_25:
Ltmp476:
	b	LBB8_28
LBB8_26:
Ltmp463:
	b	LBB8_28
LBB8_27:
Ltmp452:
LBB8_28:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB8_33
; %bb.29:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh556:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh557:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Lloh558:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.131@PAGE
Lloh559:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.131@PAGEOFF]
Ltmp482:
	str	x19, [sp]
Lloh560:
	adrp	x2, l__unnamed_cfstring_.436@PAGE
Lloh561:
	add	x2, x2, l__unnamed_cfstring_.436@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp483:
; %bb.30:
	mov	x20, x0
Lloh562:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.870@PAGE
Lloh563:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.870@PAGEOFF]
Ltmp484:
	bl	_objc_msgSend
Ltmp485:
; %bb.31:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB8_21
LBB8_32:
Ltmp486:
	mov	x19, x0
	bl	_objc_end_catch
LBB8_33:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh522, Lloh523
	.loh AdrpAdd	Lloh526, Lloh527
	.loh AdrpAdd	Lloh524, Lloh525
	.loh AdrpLdr	Lloh528, Lloh529
	.loh AdrpAdd	Lloh530, Lloh531
	.loh AdrpAdd	Lloh534, Lloh535
	.loh AdrpAdd	Lloh532, Lloh533
	.loh AdrpAdd	Lloh540, Lloh541
	.loh AdrpAdd	Lloh538, Lloh539
	.loh AdrpAdd	Lloh536, Lloh537
	.loh AdrpLdr	Lloh542, Lloh543
	.loh AdrpLdr	Lloh546, Lloh547
	.loh AdrpLdr	Lloh544, Lloh545
	.loh AdrpLdr	Lloh548, Lloh549
	.loh AdrpAdd	Lloh550, Lloh551
	.loh AdrpAdd	Lloh554, Lloh555
	.loh AdrpAdd	Lloh552, Lloh553
	.loh AdrpAdd	Lloh560, Lloh561
	.loh AdrpLdr	Lloh558, Lloh559
	.loh AdrpAdrp	Lloh556, Lloh558
	.loh AdrpLdr	Lloh556, Lloh557
	.loh AdrpLdr	Lloh562, Lloh563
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
	.uleb128 Ltmp448-Lfunc_begin7           ; >> Call Site 1 <<
	.uleb128 Ltmp451-Ltmp448                ;   Call between Ltmp448 and Ltmp451
	.uleb128 Ltmp452-Lfunc_begin7           ;     jumps to Ltmp452
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp453-Lfunc_begin7           ; >> Call Site 2 <<
	.uleb128 Ltmp462-Ltmp453                ;   Call between Ltmp453 and Ltmp462
	.uleb128 Ltmp463-Lfunc_begin7           ;     jumps to Ltmp463
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp464-Lfunc_begin7           ; >> Call Site 3 <<
	.uleb128 Ltmp465-Ltmp464                ;   Call between Ltmp464 and Ltmp465
	.uleb128 Ltmp466-Lfunc_begin7           ;     jumps to Ltmp466
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp467-Lfunc_begin7           ; >> Call Site 4 <<
	.uleb128 Ltmp468-Ltmp467                ;   Call between Ltmp467 and Ltmp468
	.uleb128 Ltmp469-Lfunc_begin7           ;     jumps to Ltmp469
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp470-Lfunc_begin7           ; >> Call Site 5 <<
	.uleb128 Ltmp475-Ltmp470                ;   Call between Ltmp470 and Ltmp475
	.uleb128 Ltmp476-Lfunc_begin7           ;     jumps to Ltmp476
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp477-Lfunc_begin7           ; >> Call Site 6 <<
	.uleb128 Ltmp480-Ltmp477                ;   Call between Ltmp477 and Ltmp480
	.uleb128 Ltmp481-Lfunc_begin7           ;     jumps to Ltmp481
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp480-Lfunc_begin7           ; >> Call Site 7 <<
	.uleb128 Ltmp482-Ltmp480                ;   Call between Ltmp480 and Ltmp482
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp482-Lfunc_begin7           ; >> Call Site 8 <<
	.uleb128 Ltmp485-Ltmp482                ;   Call between Ltmp482 and Ltmp485
	.uleb128 Ltmp486-Lfunc_begin7           ;     jumps to Ltmp486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp485-Lfunc_begin7           ; >> Call Site 9 <<
	.uleb128 Lfunc_end7-Ltmp485             ;   Call between Ltmp485 and Lfunc_end7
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
Ltmp2008:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2008
Lttbase7:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function ti_probe_capabilities
_ti_probe_capabilities:                 ; @ti_probe_capabilities
Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception8
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	sub	sp, sp, #672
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
Lloh564:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh565:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh566:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x19, _gProbeResult@PAGE
	tbnz	w0, #0, LBB9_3
; %bb.1:
	ldr	x21, [x19, _gProbeResult@PAGEOFF]
	cbz	x21, LBB9_3
; %bb.2:
Lloh567:
	adrp	x8, _gProbeSBpid@PAGE
Lloh568:
	ldr	x8, [x8, _gProbeSBpid@PAGEOFF]
Lloh569:
	adrp	x9, _g_inj_sbpid@GOTPAGE
Lloh570:
	ldr	x9, [x9, _g_inj_sbpid@GOTPAGEOFF]
Lloh571:
	ldr	x9, [x9]
	cmp	x8, x9
	b.eq	LBB9_5
LBB9_3:
Lloh572:
	adrp	x27, _g_rl_ready@GOTPAGE
Lloh573:
	ldr	x27, [x27, _g_rl_ready@GOTPAGEOFF]
	ldr	w8, [x27]
Lloh574:
	adrp	x28, _g_inj_ready@GOTPAGE
Lloh575:
	ldr	x28, [x28, _g_inj_ready@GOTPAGEOFF]
	ldr	w9, [x28]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB9_6
; %bb.4:
	ldr	x0, [x19, _gProbeResult@PAGEOFF]
Lloh576:
	adrp	x8, l__unnamed_nsdictionary_.440@PAGE
Lloh577:
	add	x8, x8, l__unnamed_nsdictionary_.440@PAGEOFF
	str	x8, [x19, _gProbeResult@PAGEOFF]
	bl	_objc_release
Lloh578:
	adrp	x8, _g_inj_sbpid@GOTPAGE
Lloh579:
	ldr	x8, [x8, _g_inj_sbpid@GOTPAGEOFF]
Lloh580:
	ldr	x8, [x8]
	adrp	x9, _gProbeSBpid@PAGE
	str	x8, [x9, _gProbeSBpid@PAGEOFF]
	adrp	x8, _gApiAvailable@PAGE
	str	wzr, [x8, _gApiAvailable@PAGEOFF]
	ldr	x21, [x19, _gProbeResult@PAGEOFF]
LBB9_5:
	mov	x0, x21
	bl	_objc_retain
	b	LBB9_172
LBB9_6:
	adrp	x10, _gLocalHID@PAGE
	ldr	w8, [x10, _gLocalHID@PAGEOFF]
	cbnz	w8, LBB9_24
; %bb.7:
	mov	x8, #0                          ; =0x0
Lloh581:
	adrp	x20, _gLocalHID@PAGE+16
Lloh582:
	add	x20, x20, _gLocalHID@PAGEOFF+16
	mov	w9, #1                          ; =0x1
	str	w9, [x10, _gLocalHID@PAGEOFF]
Lloh583:
	adrp	x21, l___const.ti_load_local_hid.paths@PAGE
Lloh584:
	add	x21, x21, l___const.ti_load_local_hid.paths@PAGEOFF
LBB9_8:                                 ; =>This Inner Loop Header: Depth=1
	mov	x22, x9
	add	x8, x21, x8, lsl #3
	ldr	x19, [x8]
Ltmp487:
	mov	x0, x19
	mov	w1, #2                          ; =0x2
	bl	_dlopen
Ltmp488:
; %bb.9:                                ;   in Loop: Header=BB9_8 Depth=1
	cbnz	x0, LBB9_13
LBB9_10:                                ;   in Loop: Header=BB9_8 Depth=1
	mov	w9, #0                          ; =0x0
	mov	w8, #1                          ; =0x1
	tbnz	w22, #0, LBB9_8
	b	LBB9_14
LBB9_11:                                ;   in Loop: Header=BB9_8 Depth=1
Ltmp489:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB9_206
; %bb.12:                               ;   in Loop: Header=BB9_8 Depth=1
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB9_10
LBB9_13:
Lloh585:
	adrp	x8, _gLocalHID@PAGE+8
Lloh586:
	add	x8, x8, _gLocalHID@PAGEOFF+8
	str	x0, [x8], #8
	mov	x0, x8
	mov	x1, x19
	mov	w2, #192                        ; =0xc0
	mov	w3, #192                        ; =0xc0
	bl	___strlcpy_chk
LBB9_14:
Lloh587:
	adrp	x8, _gLocalHID@PAGE+8
Lloh588:
	ldr	x19, [x8, _gLocalHID@PAGEOFF+8]
	cbz	x19, LBB9_16
; %bb.15:
Lloh589:
	adrp	x1, l_.str.463@PAGE
Lloh590:
	add	x1, x1, l_.str.463@PAGEOFF
	mov	x0, x19
	bl	_dlsym
Lloh591:
	adrp	x20, _gLocalHID@PAGE+208
Lloh592:
	add	x20, x20, _gLocalHID@PAGEOFF+208
	str	x0, [x20]
Lloh593:
	adrp	x1, l_.str.464@PAGE
Lloh594:
	add	x1, x1, l_.str.464@PAGEOFF
	mov	x0, x19
	bl	_dlsym
	str	x0, [x20, #8]
Lloh595:
	adrp	x1, l_.str.465@PAGE
Lloh596:
	add	x1, x1, l_.str.465@PAGEOFF
	mov	x0, x19
	bl	_dlsym
	str	x0, [x20, #16]
Lloh597:
	adrp	x1, l_.str.466@PAGE
Lloh598:
	add	x1, x1, l_.str.466@PAGEOFF
	mov	x0, x19
	bl	_dlsym
	str	x0, [x20, #24]
Lloh599:
	adrp	x1, l_.str.467@PAGE
Lloh600:
	add	x1, x1, l_.str.467@PAGEOFF
	mov	x0, x19
	bl	_dlsym
	str	x0, [x20, #32]
Lloh601:
	adrp	x1, l_.str.573@PAGE
Lloh602:
	add	x1, x1, l_.str.573@PAGEOFF
	mov	x0, x19
	bl	_dlsym
	str	x0, [x20, #40]
	b	LBB9_17
LBB9_16:
Lloh603:
	adrp	x1, l_.str.463@PAGE
Lloh604:
	add	x1, x1, l_.str.463@PAGEOFF
	mov	x0, #-2                         ; =0xfffffffffffffffe
	bl	_dlsym
	str	x0, [x20, #192]
Lloh605:
	adrp	x1, l_.str.464@PAGE
Lloh606:
	add	x1, x1, l_.str.464@PAGEOFF
	mov	x0, #-2                         ; =0xfffffffffffffffe
	bl	_dlsym
	str	x0, [x20, #200]
Lloh607:
	adrp	x1, l_.str.465@PAGE
Lloh608:
	add	x1, x1, l_.str.465@PAGEOFF
	mov	x0, #-2                         ; =0xfffffffffffffffe
	bl	_dlsym
	str	x0, [x20, #208]
Lloh609:
	adrp	x1, l_.str.466@PAGE
Lloh610:
	add	x1, x1, l_.str.466@PAGEOFF
	mov	x0, #-2                         ; =0xfffffffffffffffe
	bl	_dlsym
	str	x0, [x20, #216]
Lloh611:
	adrp	x1, l_.str.467@PAGE
Lloh612:
	add	x1, x1, l_.str.467@PAGEOFF
	mov	x0, #-2                         ; =0xfffffffffffffffe
	bl	_dlsym
	str	x0, [x20, #224]
Lloh613:
	adrp	x1, l_.str.573@PAGE
Lloh614:
	add	x1, x1, l_.str.573@PAGEOFF
	mov	x0, #-2                         ; =0xfffffffffffffffe
	bl	_dlsym
	str	x0, [x20, #232]
Lloh615:
	adrp	x1, l_.str.574@PAGE
Lloh616:
	add	x1, x1, l_.str.574@PAGEOFF
	mov	x0, x20
	mov	w2, #192                        ; =0xc0
	mov	w3, #192                        ; =0xc0
	bl	___strlcpy_chk
	ldr	x0, [x20, #232]
LBB9_17:
Lloh617:
	adrp	x20, _gLocalHID@PAGE+4
Lloh618:
	add	x20, x20, _gLocalHID@PAGEOFF+4
	ldur	q0, [x20, #220]
	ldur	q1, [x20, #204]
	ldur	x8, [x20, #236]
	cmp	x8, #0
	cmeq.2d	v0, v0, #0
	cmeq.2d	v1, v1, #0
	uzp1.4s	v0, v1, v0
	umaxv.4s	s0, v0
	fmov	w8, s0
	eor	w8, w8, #0x1
	ccmp	x0, #0, #4, ne
	cset	w9, ne
	and	w8, w9, w8
	str	w8, [x20]
	ldur	x8, [x20, #4]
	cbz	x8, LBB9_23
; %bb.18:
	ldr	w8, [x27]
	cbz	w8, LBB9_23
; %bb.19:
	ldr	w8, [x28]
	cbz	w8, LBB9_23
; %bb.20:
Ltmp490:
Lloh619:
	adrp	x0, l_.str.459@PAGE
Lloh620:
	add	x0, x0, l_.str.459@PAGEOFF
	bl	_rl_fn
Ltmp491:
; %bb.21:
	cbnz	x0, LBB9_23
LBB9_22:
Ltmp493:
Lloh621:
	adrp	x0, _gLocalHID@PAGE+16
Lloh622:
	add	x0, x0, _gLocalHID@PAGEOFF+16
	mov	w1, #10                         ; =0xa
	bl	_dlopen
Ltmp494:
LBB9_23:
	ldur	x8, [x20, #4]
	cmp	x8, #0
	cset	w8, ne
	ldur	x9, [x20, #204]
	cmp	x9, #0
	cset	w9, ne
	ldur	x10, [x20, #212]
	cmp	x10, #0
	cset	w10, ne
	ldur	x11, [x20, #220]
	cmp	x11, #0
	cset	w11, ne
	ldur	x12, [x20, #228]
	cmp	x12, #0
	cset	w12, ne
	ldur	x13, [x20, #236]
	cmp	x13, #0
	cset	w13, ne
	ldur	x14, [x20, #244]
	cmp	x14, #0
	cset	w14, ne
	ldr	w15, [x20]
	add	x16, x20, #12
	stp	x13, x14, [sp, #56]
	stp	x11, x12, [sp, #40]
	stp	x9, x10, [sp, #24]
	stp	x8, x15, [sp, #8]
Lloh623:
	adrp	x0, l__unnamed_cfstring_.577@PAGE
Lloh624:
	add	x0, x0, l__unnamed_cfstring_.577@PAGEOFF
	str	x16, [sp]
	bl	_rl_log
LBB9_24:
	bl	_ti_sb_cache_check
Lloh625:
	adrp	x8, l__unnamed_cfstring_.443@PAGE
Lloh626:
	add	x8, x8, l__unnamed_cfstring_.443@PAGEOFF
	stur	x8, [x29, #-192]
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh627:
	adrp	x8, _gLocalHID@PAGE+208
Lloh628:
	ldr	x8, [x8, _gLocalHID@PAGEOFF+208]
	cmp	x8, #0
	cset	w2, ne
Lloh629:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh630:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
Ltmp496:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp497:
; %bb.25:
	mov	x19, x0
	stur	x0, [x29, #-144]
Lloh631:
	adrp	x8, l__unnamed_cfstring_.446@PAGE
Lloh632:
	add	x8, x8, l__unnamed_cfstring_.446@PAGEOFF
	stur	x8, [x29, #-184]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh633:
	adrp	x8, _gLocalHID@PAGE+216
Lloh634:
	ldr	x8, [x8, _gLocalHID@PAGEOFF+216]
	cmp	x8, #0
	cset	w2, ne
Ltmp498:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp499:
; %bb.26:
	mov	x26, x0
	stur	x0, [x29, #-136]
Lloh635:
	adrp	x8, l__unnamed_cfstring_.449@PAGE
Lloh636:
	add	x8, x8, l__unnamed_cfstring_.449@PAGEOFF
	stur	x8, [x29, #-176]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh637:
	adrp	x8, _gLocalHID@PAGE+224
Lloh638:
	ldr	x8, [x8, _gLocalHID@PAGEOFF+224]
	cmp	x8, #0
	cset	w2, ne
Ltmp500:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp501:
; %bb.27:
	mov	x22, x0
	stur	x0, [x29, #-128]
Lloh639:
	adrp	x8, l__unnamed_cfstring_.452@PAGE
Lloh640:
	add	x8, x8, l__unnamed_cfstring_.452@PAGEOFF
	stur	x8, [x29, #-168]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh641:
	adrp	x8, _gLocalHID@PAGE+232
Lloh642:
	ldr	x8, [x8, _gLocalHID@PAGEOFF+232]
	cmp	x8, #0
	cset	w2, ne
Ltmp502:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp503:
; %bb.28:
	mov	x23, x0
	stur	x0, [x29, #-120]
Lloh643:
	adrp	x8, l__unnamed_cfstring_.455@PAGE
Lloh644:
	add	x8, x8, l__unnamed_cfstring_.455@PAGEOFF
	stur	x8, [x29, #-160]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh645:
	adrp	x8, _gLocalHID@PAGE+240
Lloh646:
	ldr	x8, [x8, _gLocalHID@PAGEOFF+240]
	cmp	x8, #0
	cset	w2, ne
Ltmp504:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp505:
; %bb.29:
	mov	x24, x0
	stur	x0, [x29, #-112]
Lloh647:
	adrp	x8, l__unnamed_cfstring_.458@PAGE
Lloh648:
	add	x8, x8, l__unnamed_cfstring_.458@PAGEOFF
	stur	x8, [x29, #-152]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh649:
	adrp	x8, _gLocalHID@PAGE+248
Lloh650:
	ldr	x8, [x8, _gLocalHID@PAGEOFF+248]
	cmp	x8, #0
	cset	w2, ne
Ltmp506:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp507:
; %bb.30:
	mov	x25, x0
	stur	x0, [x29, #-104]
Lloh651:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
Lloh652:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
Lloh653:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.48@PAGE
Lloh654:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.48@PAGEOFF]
Ltmp508:
	sub	x2, x29, #144
	sub	x3, x29, #192
	str	x1, [sp, #152]                  ; 8-byte Folded Spill
	mov	w4, #6                          ; =0x6
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
Ltmp509:
; %bb.31:
Ltmp511:
	mov	x0, x25
	bl	_objc_release
Ltmp512:
; %bb.32:
Ltmp513:
	mov	x0, x24
	bl	_objc_release
Ltmp514:
; %bb.33:
Ltmp515:
	mov	x0, x23
	bl	_objc_release
Ltmp516:
; %bb.34:
Ltmp517:
	mov	x0, x22
	bl	_objc_release
Ltmp518:
; %bb.35:
Ltmp519:
	mov	x0, x26
	bl	_objc_release
Ltmp520:
; %bb.36:
Ltmp521:
	mov	x0, x19
	bl	_objc_release
Ltmp522:
; %bb.37:
Lloh655:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.51@PAGE
Lloh656:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.51@PAGEOFF]
Lloh657:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.53@PAGE
Lloh658:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.53@PAGEOFF]
Ltmp523:
	str	x1, [sp, #120]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]                  ; 8-byte Folded Spill
Ltmp524:
; %bb.38:
	mov	x20, #0                         ; =0x0
Lloh659:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.58@PAGE
Lloh660:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.58@PAGEOFF]
Lloh661:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh662:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Lloh663:
	adrp	x25, l___const.ti_probe_capabilities.sbNames@PAGE
Lloh664:
	add	x25, x25, l___const.ti_probe_capabilities.sbNames@PAGEOFF
LBB9_39:                                ; =>This Inner Loop Header: Depth=1
Lloh665:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh666:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	add	x8, x25, x20
	ldr	x23, [x8]
Ltmp526:
	mov	x0, x23
	mov	w1, #0                          ; =0x0
	bl	_ti_sb_sym
Ltmp527:
; %bb.40:                               ;   in Loop: Header=BB9_39 Depth=1
	cmp	x0, #0
	cset	w2, ne
Ltmp528:
	mov	x0, x22
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp529:
; %bb.41:                               ;   in Loop: Header=BB9_39 Depth=1
	mov	x22, x0
Lloh667:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh668:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Ltmp530:
	mov	x1, x19
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp531:
; %bb.42:                               ;   in Loop: Header=BB9_39 Depth=1
Ltmp532:
	mov	x23, x0
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	mov	x1, x24
	mov	x2, x22
	mov	x3, x23
	bl	_objc_msgSend
Ltmp533:
; %bb.43:                               ;   in Loop: Header=BB9_39 Depth=1
Ltmp535:
	mov	x0, x23
	bl	_objc_release
Ltmp536:
; %bb.44:                               ;   in Loop: Header=BB9_39 Depth=1
Ltmp537:
	mov	x0, x22
	bl	_objc_release
Ltmp538:
; %bb.45:                               ;   in Loop: Header=BB9_39 Depth=1
	add	x20, x20, #8
	cmp	x20, #96
	b.ne	LBB9_39
; %bb.46:
Ltmp539:
Lloh669:
	adrp	x0, l_.str.471@PAGE
Lloh670:
	add	x0, x0, l_.str.471@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_ti_sb_sym
	str	x0, [sp, #112]                  ; 8-byte Folded Spill
Ltmp540:
; %bb.47:
Lloh671:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh672:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	ldr	x8, [sp, #112]                  ; 8-byte Folded Reload
	cmp	x8, #0
	cset	w2, ne
Ltmp541:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp542:
; %bb.48:
Ltmp543:
	mov	x19, x0
Lloh673:
	adrp	x3, l__unnamed_cfstring_.474@PAGE
Lloh674:
	add	x3, x3, l__unnamed_cfstring_.474@PAGEOFF
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	mov	x1, x24
	mov	x2, x19
	bl	_objc_msgSend
Ltmp544:
; %bb.49:
Ltmp546:
	mov	x0, x19
	bl	_objc_release
Ltmp547:
; %bb.50:
Lloh675:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.51@PAGE
Lloh676:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.51@PAGEOFF]
Ltmp548:
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]                  ; 8-byte Folded Spill
Ltmp549:
; %bb.51:
	mov	x20, #0                         ; =0x0
Lloh677:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.58@PAGE
Lloh678:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.58@PAGEOFF]
Lloh679:
	adrp	x23, l___const.ti_probe_capabilities.bksNames@PAGE
Lloh680:
	add	x23, x23, l___const.ti_probe_capabilities.bksNames@PAGEOFF
LBB9_52:                                ; =>This Inner Loop Header: Depth=1
Lloh681:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh682:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	add	x8, x23, x20
	ldr	x25, [x8]
Ltmp551:
	mov	x0, x25
	mov	w1, #1                          ; =0x1
	bl	_ti_sb_sym
Ltmp552:
; %bb.53:                               ;   in Loop: Header=BB9_52 Depth=1
	cmp	x0, #0
	cset	w2, ne
Ltmp553:
	mov	x0, x22
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp554:
; %bb.54:                               ;   in Loop: Header=BB9_52 Depth=1
	mov	x22, x0
Lloh683:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh684:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Ltmp555:
	mov	x1, x19
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp556:
; %bb.55:                               ;   in Loop: Header=BB9_52 Depth=1
Ltmp557:
	mov	x25, x0
	ldr	x0, [sp, #160]                  ; 8-byte Folded Reload
	mov	x1, x24
	mov	x2, x22
	mov	x3, x25
	bl	_objc_msgSend
Ltmp558:
; %bb.56:                               ;   in Loop: Header=BB9_52 Depth=1
Ltmp560:
	mov	x0, x25
	bl	_objc_release
Ltmp561:
; %bb.57:                               ;   in Loop: Header=BB9_52 Depth=1
Ltmp562:
	mov	x0, x22
	bl	_objc_release
Ltmp563:
; %bb.58:                               ;   in Loop: Header=BB9_52 Depth=1
	add	x20, x20, #8
	cmp	x20, #24
	b.ne	LBB9_52
; %bb.59:
Lloh685:
	adrp	x8, l__unnamed_cfstring_.480@PAGE
Lloh686:
	add	x8, x8, l__unnamed_cfstring_.480@PAGEOFF
	stur	x8, [x29, #-256]
Lloh687:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh688:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	ldr	w8, [x27]
	ldr	w9, [x28]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB9_77
; %bb.60:
Ltmp564:
Lloh689:
	adrp	x0, l_.str.481@PAGE
Lloh690:
	add	x0, x0, l_.str.481@PAGEOFF
	bl	_rl_class
Ltmp565:
; %bb.61:
	cbz	x0, LBB9_77
; %bb.62:
Ltmp567:
	str	x0, [sp]
Lloh691:
	adrp	x0, l_.str.592@PAGE
Lloh692:
	add	x0, x0, l_.str.592@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp568:
; %bb.63:
	mov	x19, x0
	cbz	x0, LBB9_77
; %bb.64:
Ltmp570:
Lloh693:
	adrp	x0, l_.str.482@PAGE
Lloh694:
	add	x0, x0, l_.str.482@PAGEOFF
	bl	_rl_sel
Ltmp571:
; %bb.65:
	cbz	x0, LBB9_77
; %bb.66:
Ltmp572:
	stp	x19, x0, [sp]
Lloh695:
	adrp	x0, l_.str.593@PAGE
Lloh696:
	add	x0, x0, l_.str.593@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp573:
; %bb.67:
	and	w2, w0, #0x1
	b	LBB9_78
LBB9_68:
Ltmp495:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB9_206
; %bb.69:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB9_23
LBB9_70:
Ltmp492:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB9_206
; %bb.71:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB9_22
LBB9_72:
Ltmp569:
	b	LBB9_75
LBB9_73:
Ltmp574:
	b	LBB9_75
LBB9_74:
Ltmp566:
LBB9_75:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB9_197
; %bb.76:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB9_77:
	mov	w2, #0                          ; =0x0
LBB9_78:
Lloh697:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh698:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Ltmp575:
	mov	x0, x22
	str	x1, [sp, #144]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp576:
; %bb.79:
	mov	x19, x0
	stur	x0, [x29, #-224]
Lloh699:
	adrp	x8, l__unnamed_cfstring_.485@PAGE
Lloh700:
	add	x8, x8, l__unnamed_cfstring_.485@PAGEOFF
	stur	x8, [x29, #-248]
Lloh701:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh702:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp577:
Lloh703:
	adrp	x0, l_.str.486@PAGE
Lloh704:
	add	x0, x0, l_.str.486@PAGEOFF
	bl	_ti_class_has_sel
Ltmp578:
; %bb.80:
Ltmp579:
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp580:
; %bb.81:
	mov	x22, x0
	stur	x0, [x29, #-216]
Lloh705:
	adrp	x8, l__unnamed_cfstring_.489@PAGE
Lloh706:
	add	x8, x8, l__unnamed_cfstring_.489@PAGEOFF
	stur	x8, [x29, #-240]
Lloh707:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh708:
	ldr	x23, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp581:
Lloh709:
	adrp	x0, l_.str.490@PAGE
Lloh710:
	add	x0, x0, l_.str.490@PAGEOFF
	bl	_ti_class_has_sel
Ltmp582:
; %bb.82:
Ltmp583:
	mov	x2, x0
	mov	x0, x23
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp584:
; %bb.83:
	mov	x25, x0
	stur	x0, [x29, #-208]
Lloh711:
	adrp	x8, l__unnamed_cfstring_.493@PAGE
Lloh712:
	add	x8, x8, l__unnamed_cfstring_.493@PAGEOFF
	stur	x8, [x29, #-232]
Lloh713:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh714:
	ldr	x23, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp585:
Lloh715:
	adrp	x0, l_.str.494@PAGE
Lloh716:
	add	x0, x0, l_.str.494@PAGEOFF
	bl	_ti_class_has_sel
Ltmp586:
; %bb.84:
Ltmp587:
	mov	x2, x0
	mov	x0, x23
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp588:
; %bb.85:
	mov	x26, x0
	stur	x0, [x29, #-200]
Lloh717:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
Lloh718:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
Ltmp589:
	sub	x2, x29, #224
	sub	x3, x29, #256
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]                  ; 8-byte Folded Spill
Ltmp590:
; %bb.86:
Ltmp592:
	mov	x0, x26
	bl	_objc_release
Ltmp593:
; %bb.87:
Ltmp594:
	mov	x0, x25
	bl	_objc_release
Ltmp595:
; %bb.88:
Ltmp596:
	mov	x0, x22
	bl	_objc_release
Ltmp597:
; %bb.89:
Ltmp598:
	mov	x0, x19
	bl	_objc_release
Ltmp599:
; %bb.90:
Lloh719:
	adrp	x8, l__unnamed_cfstring_.497@PAGE
Lloh720:
	add	x8, x8, l__unnamed_cfstring_.497@PAGEOFF
	str	x8, [sp, #432]
Lloh721:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh722:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp600:
Lloh723:
	adrp	x0, l_.str.481@PAGE
Lloh724:
	add	x0, x0, l_.str.481@PAGEOFF
	bl	_rl_class
Ltmp601:
; %bb.91:
	cmp	x0, #0
	cset	w2, ne
Ltmp602:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp603:
; %bb.92:
	mov	x19, x0
	str	x0, [sp, #464]
Lloh725:
	adrp	x8, l__unnamed_cfstring_.500@PAGE
Lloh726:
	add	x8, x8, l__unnamed_cfstring_.500@PAGEOFF
	str	x8, [sp, #440]
Lloh727:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh728:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp604:
Lloh729:
	adrp	x0, l_.str.501@PAGE
Lloh730:
	add	x0, x0, l_.str.501@PAGEOFF
	bl	_rl_class
Ltmp605:
; %bb.93:
	cmp	x0, #0
	cset	w2, ne
Ltmp606:
	mov	x0, x22
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp607:
; %bb.94:
	mov	x22, x0
	str	x0, [sp, #472]
Lloh731:
	adrp	x8, l__unnamed_cfstring_.504@PAGE
Lloh732:
	add	x8, x8, l__unnamed_cfstring_.504@PAGEOFF
	str	x8, [sp, #448]
Lloh733:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh734:
	ldr	x23, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp608:
Lloh735:
	adrp	x0, l_.str.505@PAGE
Lloh736:
	add	x0, x0, l_.str.505@PAGEOFF
	bl	_rl_class
Ltmp609:
; %bb.95:
	cmp	x0, #0
	cset	w2, ne
Ltmp610:
	mov	x0, x23
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp611:
; %bb.96:
	mov	x25, x0
	str	x0, [sp, #480]
Lloh737:
	adrp	x8, l__unnamed_cfstring_.508@PAGE
Lloh738:
	add	x8, x8, l__unnamed_cfstring_.508@PAGEOFF
	str	x8, [sp, #456]
Lloh739:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh740:
	ldr	x23, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp612:
Lloh741:
	adrp	x0, l_.str.509@PAGE
Lloh742:
	add	x0, x0, l_.str.509@PAGEOFF
	bl	_rl_class
Ltmp613:
; %bb.97:
	cmp	x0, #0
	cset	w2, ne
Ltmp614:
	mov	x0, x23
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp615:
; %bb.98:
	mov	x26, x0
	str	x0, [sp, #488]
Lloh743:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
Lloh744:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
Ltmp616:
	add	x2, sp, #464
	add	x3, sp, #432
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]                  ; 8-byte Folded Spill
Ltmp617:
; %bb.99:
Ltmp619:
	mov	x0, x26
	bl	_objc_release
Ltmp620:
; %bb.100:
Ltmp621:
	mov	x0, x25
	bl	_objc_release
Ltmp622:
; %bb.101:
Ltmp623:
	mov	x0, x22
	bl	_objc_release
Ltmp624:
; %bb.102:
Ltmp625:
	mov	x0, x19
	bl	_objc_release
Ltmp626:
; %bb.103:
Lloh745:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.55@PAGE
Lloh746:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.55@PAGEOFF]
Ltmp627:
Lloh747:
	adrp	x2, l__unnamed_cfstring_.512@PAGE
Lloh748:
	add	x2, x2, l__unnamed_cfstring_.512@PAGEOFF
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp628:
; %bb.104:
	mov	x22, x0
Lloh749:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.60@PAGE
Lloh750:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.60@PAGEOFF]
Ltmp629:
	mov	x1, x25
	bl	_objc_msgSend
	str	w0, [sp, #108]                  ; 4-byte Folded Spill
Ltmp630:
; %bb.105:
Ltmp632:
	mov	x0, x22
	bl	_objc_release
Ltmp633:
; %bb.106:
Ltmp634:
Lloh751:
	adrp	x2, l__unnamed_cfstring_.515@PAGE
Lloh752:
	add	x2, x2, l__unnamed_cfstring_.515@PAGEOFF
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp635:
; %bb.107:
Ltmp636:
	mov	x22, x0
	mov	x1, x25
	bl	_objc_msgSend
	str	w0, [sp, #104]                  ; 4-byte Folded Spill
Ltmp637:
; %bb.108:
Ltmp639:
	mov	x0, x22
	bl	_objc_release
Ltmp640:
; %bb.109:
Ltmp641:
Lloh753:
	adrp	x2, l__unnamed_cfstring_.518@PAGE
Lloh754:
	add	x2, x2, l__unnamed_cfstring_.518@PAGEOFF
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp642:
; %bb.110:
Ltmp643:
	mov	x22, x0
	mov	x1, x25
	bl	_objc_msgSend
	str	w0, [sp, #84]                   ; 4-byte Folded Spill
Ltmp644:
; %bb.111:
Ltmp646:
	mov	x0, x22
	bl	_objc_release
Ltmp647:
; %bb.112:
Ltmp648:
Lloh755:
	adrp	x2, l__unnamed_cfstring_.521@PAGE
Lloh756:
	add	x2, x2, l__unnamed_cfstring_.521@PAGEOFF
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp649:
; %bb.113:
Ltmp650:
	mov	x22, x0
	mov	x1, x25
	bl	_objc_msgSend
	str	w0, [sp, #100]                  ; 4-byte Folded Spill
Ltmp651:
; %bb.114:
Ltmp653:
	mov	x0, x22
	bl	_objc_release
Ltmp654:
; %bb.115:
Ltmp655:
Lloh757:
	adrp	x2, l__unnamed_cfstring_.443@PAGE
Lloh758:
	add	x2, x2, l__unnamed_cfstring_.443@PAGEOFF
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp656:
; %bb.116:
Ltmp657:
	mov	x22, x0
	mov	x1, x25
	bl	_objc_msgSend
Ltmp658:
; %bb.117:
Ltmp660:
	mov	x27, x0
	mov	x0, x22
	bl	_objc_release
Ltmp661:
; %bb.118:
Ltmp662:
Lloh759:
	adrp	x2, l__unnamed_cfstring_.446@PAGE
Lloh760:
	add	x2, x2, l__unnamed_cfstring_.446@PAGEOFF
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp663:
; %bb.119:
Ltmp664:
	mov	x22, x0
	mov	x1, x25
	bl	_objc_msgSend
Ltmp665:
; %bb.120:
Ltmp667:
	mov	x26, x0
	mov	x0, x22
	bl	_objc_release
Ltmp668:
; %bb.121:
Ltmp669:
Lloh761:
	adrp	x2, l__unnamed_cfstring_.455@PAGE
Lloh762:
	add	x2, x2, l__unnamed_cfstring_.455@PAGEOFF
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp670:
; %bb.122:
Ltmp671:
	mov	x22, x0
	mov	x1, x25
	bl	_objc_msgSend
Ltmp672:
; %bb.123:
	mov	x28, x0
	ldr	x8, [sp, #112]                  ; 8-byte Folded Reload
	cmp	x8, #0
	cset	w23, ne
Ltmp674:
	mov	x0, x22
	bl	_objc_release
Ltmp675:
; %bb.124:
Lloh763:
	adrp	x8, _gLocalHID@PAGE+4
Lloh764:
	ldr	w8, [x8, _gLocalHID@PAGEOFF+4]
	str	w8, [sp, #112]                  ; 4-byte Folded Spill
	cmp	w8, #0
	cset	w20, ne
	ldp	w9, w8, [sp, #104]              ; 8-byte Folded Reload
	and	w8, w8, w9
	ldr	w9, [sp, #100]                  ; 4-byte Folded Reload
	and	w9, w9, w27
	and	w8, w8, w9
	and	w9, w26, w28
	and	w28, w8, w9
	cmp	w28, #1
	b.ne	LBB9_131
; %bb.125:
Ltmp676:
Lloh765:
	adrp	x2, l__unnamed_cfstring_.485@PAGE
Lloh766:
	add	x2, x2, l__unnamed_cfstring_.485@PAGEOFF
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp677:
; %bb.126:
Ltmp678:
	mov	x26, x0
	mov	x1, x25
	bl	_objc_msgSend
Ltmp679:
; %bb.127:
	cbz	w0, LBB9_132
; %bb.128:
Ltmp680:
Lloh767:
	adrp	x2, l__unnamed_cfstring_.497@PAGE
Lloh768:
	add	x2, x2, l__unnamed_cfstring_.497@PAGEOFF
	ldr	x0, [sp, #128]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp681:
; %bb.129:
Ltmp682:
	mov	x22, x0
	mov	x1, x25
	bl	_objc_msgSend
Ltmp683:
; %bb.130:
Ltmp685:
	mov	x27, x0
	mov	x0, x22
	bl	_objc_release
Ltmp686:
	b	LBB9_133
LBB9_131:
	mov	w19, #0                         ; =0x0
	mov	w27, #0                         ; =0x0
	b	LBB9_137
LBB9_132:
	mov	w27, #0                         ; =0x0
LBB9_133:
Ltmp687:
	mov	x0, x26
	bl	_objc_release
Ltmp688:
; %bb.134:
Ltmp689:
Lloh769:
	adrp	x2, l__unnamed_cfstring_.524@PAGE
Lloh770:
	add	x2, x2, l__unnamed_cfstring_.524@PAGEOFF
	ldr	x0, [sp, #160]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp690:
; %bb.135:
Ltmp691:
	mov	x22, x0
	mov	x1, x25
	bl	_objc_msgSend
Ltmp692:
; %bb.136:
Ltmp694:
	mov	x19, x0
	mov	x0, x22
	bl	_objc_release
Ltmp695:
LBB9_137:
	ldp	w9, w8, [sp, #104]              ; 8-byte Folded Reload
	and	w8, w20, w8
	ldr	w10, [sp, #84]                  ; 4-byte Folded Reload
	and	w9, w9, w10
	and	w8, w8, w9
	ldr	w9, [sp, #100]                  ; 4-byte Folded Reload
	and	w8, w8, w9
Lloh771:
	adrp	x20, _gApiAvailable@PAGE
Lloh772:
	add	x20, x20, _gApiAvailable@PAGEOFF
	and	w9, w28, w23
	strb	w8, [x20]
	strb	w9, [x20, #1]
	strb	w27, [x20, #2]
	strb	w19, [x20, #3]
Lloh773:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.51@PAGE
Lloh774:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.51@PAGEOFF]
Ltmp696:
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp697:
; %bb.138:
	mov	x19, x0
Lloh775:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh776:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh777:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh778:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp699:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp700:
; %bb.139:
	mov	x25, x0
	mov	x22, #0                         ; =0x0
Lloh779:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.58@PAGE
Lloh780:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.58@PAGEOFF]
Lloh781:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh782:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
LBB9_140:                               ; =>This Inner Loop Header: Depth=1
Lloh783:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh784:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	add	x8, x20, x22
	ldrb	w2, [x8]
Ltmp702:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp703:
; %bb.141:                              ;   in Loop: Header=BB9_140 Depth=1
	mov	x27, x0
Lloh785:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh786:
	ldr	x23, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Ltmp704:
	mov	x0, x22
	bl	_ti_api_name
Ltmp705:
; %bb.142:                              ;   in Loop: Header=BB9_140 Depth=1
Ltmp706:
	mov	x2, x0
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp707:
; %bb.143:                              ;   in Loop: Header=BB9_140 Depth=1
Ltmp708:
	mov	x23, x0
	mov	x0, x19
	mov	x1, x24
	mov	x2, x27
	mov	x3, x23
	bl	_objc_msgSend
Ltmp709:
; %bb.144:                              ;   in Loop: Header=BB9_140 Depth=1
Ltmp710:
	mov	x0, x23
	bl	_objc_release
Ltmp711:
; %bb.145:                              ;   in Loop: Header=BB9_140 Depth=1
Ltmp712:
	mov	x0, x27
	bl	_objc_release
Ltmp713:
; %bb.146:                              ;   in Loop: Header=BB9_140 Depth=1
	add	x8, x20, x22
	ldrb	w8, [x8]
	cmp	w8, #1
	b.ne	LBB9_151
; %bb.147:                              ;   in Loop: Header=BB9_140 Depth=1
Lloh787:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh788:
	ldr	x23, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Ltmp714:
	mov	x0, x22
	bl	_ti_api_name
Ltmp715:
; %bb.148:                              ;   in Loop: Header=BB9_140 Depth=1
Ltmp716:
	mov	x2, x0
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp717:
; %bb.149:                              ;   in Loop: Header=BB9_140 Depth=1
Ltmp718:
	mov	x23, x0
	mov	x0, x25
	mov	x1, x28
	mov	x2, x23
	bl	_objc_msgSend
Ltmp719:
; %bb.150:                              ;   in Loop: Header=BB9_140 Depth=1
Ltmp721:
	mov	x0, x23
	bl	_objc_release
Ltmp722:
LBB9_151:                               ;   in Loop: Header=BB9_140 Depth=1
	add	x22, x22, #1
	cmp	x22, #4
	b.ne	LBB9_140
; %bb.152:
	ldr	w8, [sp, #112]                  ; 4-byte Folded Reload
	cmp	w8, #0
	cset	w2, ne
Lloh789:
	adrp	x8, l__unnamed_cfstring_.11@PAGE
Lloh790:
	add	x8, x8, l__unnamed_cfstring_.11@PAGEOFF
Lloh791:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh792:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
	str	x9, [sp, #384]
Lloh793:
	adrp	x9, l__unnamed_cfstring_.527@PAGE
Lloh794:
	add	x9, x9, l__unnamed_cfstring_.527@PAGEOFF
	stp	x8, x9, [sp, #336]
	str	x8, [sp, #272]
Lloh795:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh796:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp723:
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp724:
; %bb.153:
	mov	x22, x0
	str	x0, [sp, #304]
Lloh797:
	adrp	x8, l__unnamed_cfstring_.530@PAGE
Lloh798:
	add	x8, x8, l__unnamed_cfstring_.530@PAGEOFF
	str	x8, [sp, #280]
Lloh799:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh800:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Ltmp725:
Lloh801:
	adrp	x2, _gLocalHID@PAGE+16
Lloh802:
	add	x2, x2, _gLocalHID@PAGEOFF+16
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp726:
; %bb.154:
	mov	x24, x0
Lloh803:
	adrp	x8, l__unnamed_cfstring_.533@PAGE
Lloh804:
	add	x8, x8, l__unnamed_cfstring_.533@PAGEOFF
	str	x0, [sp, #312]
	str	x8, [sp, #288]
Lloh805:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh806:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh807:
	adrp	x8, _gLocalHID@PAGE+8
Lloh808:
	ldr	x8, [x8, _gLocalHID@PAGEOFF+8]
	cmp	x8, #0
	cset	w2, ne
Ltmp727:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp728:
; %bb.155:
	mov	x21, x0
Lloh809:
	adrp	x20, l__unnamed_cfstring_.536@PAGE
Lloh810:
	add	x20, x20, l__unnamed_cfstring_.536@PAGEOFF
	str	x20, [sp, #296]
	ldr	x8, [sp, #88]                   ; 8-byte Folded Reload
	stp	x0, x8, [sp, #320]
Lloh811:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
Lloh812:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
Ltmp729:
	add	x2, sp, #304
	add	x3, sp, #272
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp730:
; %bb.156:
	mov	x26, x0
	str	x0, [sp, #392]
Lloh813:
	adrp	x8, l__unnamed_cfstring_.539@PAGE
Lloh814:
	add	x8, x8, l__unnamed_cfstring_.539@PAGEOFF
	str	x8, [sp, #352]
Lloh815:
	adrp	x8, l__unnamed_cfstring_.542@PAGE
Lloh816:
	add	x8, x8, l__unnamed_cfstring_.542@PAGEOFF
	stp	x20, x8, [sp, #208]
Lloh817:
	adrp	x8, l__unnamed_cfstring_.545@PAGE
Lloh818:
	add	x8, x8, l__unnamed_cfstring_.545@PAGEOFF
Lloh819:
	adrp	x9, l__unnamed_cfstring_.548@PAGE
Lloh820:
	add	x9, x9, l__unnamed_cfstring_.548@PAGEOFF
	ldr	x11, [sp, #168]                 ; 8-byte Folded Reload
	ldr	x10, [sp, #136]                 ; 8-byte Folded Reload
	stp	x11, x10, [sp, #240]
	stp	x8, x9, [sp, #224]
	ldr	x9, [sp, #128]                  ; 8-byte Folded Reload
	ldp	x1, x8, [sp, #152]              ; 16-byte Folded Reload
	stp	x9, x8, [sp, #256]
Lloh821:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
Lloh822:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
Ltmp731:
	add	x2, sp, #240
	add	x3, sp, #208
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp732:
; %bb.157:
	mov	x28, x0
Lloh823:
	adrp	x8, l__unnamed_cfstring_.20@PAGE
Lloh824:
	add	x8, x8, l__unnamed_cfstring_.20@PAGEOFF
	stp	x0, x19, [sp, #400]
Lloh825:
	adrp	x9, l__unnamed_cfstring_.23@PAGE
Lloh826:
	add	x9, x9, l__unnamed_cfstring_.23@PAGEOFF
	stp	x8, x9, [sp, #360]
Lloh827:
	adrp	x8, l__unnamed_cfstring_.551@PAGE
Lloh828:
	add	x8, x8, l__unnamed_cfstring_.551@PAGEOFF
	str	x8, [sp, #376]
Lloh829:
	adrp	x8, l__unnamed_nsdictionary_.567@PAGE
Lloh830:
	add	x8, x8, l__unnamed_nsdictionary_.567@PAGEOFF
	stp	x25, x8, [sp, #416]
Lloh831:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
Lloh832:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
Ltmp733:
	add	x2, sp, #384
	add	x3, sp, #336
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	mov	w4, #6                          ; =0x6
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp734:
; %bb.158:
Ltmp747:
	mov	x27, x0
	mov	x0, x28
	bl	_objc_release
Ltmp748:
; %bb.159:
Ltmp749:
	mov	x0, x26
	bl	_objc_release
Ltmp750:
; %bb.160:
Ltmp751:
	mov	x0, x21
	bl	_objc_release
Ltmp752:
; %bb.161:
Ltmp753:
	mov	x0, x24
	bl	_objc_release
Ltmp754:
; %bb.162:
Ltmp755:
	mov	x0, x22
	bl	_objc_release
Ltmp756:
; %bb.163:
	adrp	x8, _gProbeResult@PAGE
	ldr	x21, [x8, _gProbeResult@PAGEOFF]
	str	x27, [x8, _gProbeResult@PAGEOFF]
	mov	x0, x27
	bl	_objc_retain
Ltmp757:
	mov	x0, x21
	bl	_objc_release
Ltmp758:
; %bb.164:
Lloh833:
	adrp	x8, _g_inj_sbpid@GOTPAGE
Lloh834:
	ldr	x8, [x8, _g_inj_sbpid@GOTPAGEOFF]
Lloh835:
	ldr	x8, [x8]
	adrp	x9, _gProbeSBpid@PAGE
	str	x8, [x9, _gProbeSBpid@PAGEOFF]
Lloh836:
	adrp	x8, _gProbeResult@PAGE
Lloh837:
	ldr	x21, [x8, _gProbeResult@PAGEOFF]
	mov	x0, x21
	bl	_objc_retain
Ltmp759:
	mov	x0, x27
	bl	_objc_release
Ltmp760:
; %bb.165:
Ltmp761:
	mov	x0, x25
	bl	_objc_release
Ltmp762:
; %bb.166:
Ltmp763:
	mov	x0, x19
	bl	_objc_release
Ltmp764:
; %bb.167:
Ltmp765:
	ldr	x0, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp766:
; %bb.168:
Ltmp767:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp768:
; %bb.169:
Ltmp769:
	ldr	x0, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp770:
; %bb.170:
Ltmp771:
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp772:
; %bb.171:
Ltmp773:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp774:
LBB9_172:
	ldur	x8, [x29, #-96]
Lloh838:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh839:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh840:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB9_174
; %bb.173:
	mov	x0, x21
	add	sp, sp, #672
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2009
	brk	#0xc471
Ltmp2009:
	b	_objc_autoreleaseReturnValue
LBB9_174:
	bl	___stack_chk_fail
LBB9_175:
Ltmp693:
	b	LBB9_196
LBB9_176:
Ltmp701:
	b	LBB9_196
LBB9_177:
Ltmp698:
	b	LBB9_196
LBB9_178:
Ltmp550:
	b	LBB9_196
LBB9_179:
Ltmp525:
	b	LBB9_196
LBB9_180:
Ltmp684:
	b	LBB9_196
LBB9_181:
Ltmp673:
	b	LBB9_196
LBB9_182:
Ltmp666:
	b	LBB9_196
LBB9_183:
Ltmp659:
	b	LBB9_196
LBB9_184:
Ltmp652:
	b	LBB9_196
LBB9_185:
Ltmp645:
	b	LBB9_196
LBB9_186:
Ltmp638:
	b	LBB9_196
LBB9_187:
Ltmp631:
	b	LBB9_196
LBB9_188:
Ltmp545:
	b	LBB9_196
LBB9_189:
Ltmp735:
	b	LBB9_196
LBB9_190:
Ltmp510:
	b	LBB9_196
LBB9_191:
Ltmp591:
	b	LBB9_196
LBB9_192:
Ltmp618:
	b	LBB9_196
LBB9_193:
Ltmp559:
	b	LBB9_196
LBB9_194:
Ltmp534:
	b	LBB9_196
LBB9_195:
Ltmp720:
LBB9_196:
	mov	x19, x0
LBB9_197:
	cmp	w1, #1
	b.ne	LBB9_206
; %bb.198:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh841:
	adrp	x8, l__unnamed_cfstring_.11@PAGE
Lloh842:
	add	x8, x8, l__unnamed_cfstring_.11@PAGEOFF
Lloh843:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh844:
	ldr	x10, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh845:
	adrp	x9, l__unnamed_cfstring_.14@PAGE
Lloh846:
	add	x9, x9, l__unnamed_cfstring_.14@PAGEOFF
	str	x8, [sp, #176]
	stp	x9, x10, [sp, #184]
Lloh847:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh848:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Lloh849:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.131@PAGE
Lloh850:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.131@PAGEOFF]
Ltmp736:
	str	x19, [sp]
Lloh851:
	adrp	x2, l__unnamed_cfstring_.570@PAGE
Lloh852:
	add	x2, x2, l__unnamed_cfstring_.570@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp737:
; %bb.199:
	mov	x20, x0
	str	x0, [sp, #200]
Lloh853:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
Lloh854:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
Lloh855:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.48@PAGE
Lloh856:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.48@PAGEOFF]
Ltmp738:
	add	x2, sp, #192
	add	x3, sp, #176
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp739:
; %bb.200:
	adrp	x9, _gProbeResult@PAGE
	ldr	x8, [x9, _gProbeResult@PAGEOFF]
	str	x0, [x9, _gProbeResult@PAGEOFF]
Ltmp741:
	mov	x0, x8
	bl	_objc_release
Ltmp742:
; %bb.201:
Ltmp743:
	mov	x0, x20
	bl	_objc_release
Ltmp744:
; %bb.202:
Lloh857:
	adrp	x8, _g_inj_sbpid@GOTPAGE
Lloh858:
	ldr	x8, [x8, _g_inj_sbpid@GOTPAGEOFF]
Lloh859:
	ldr	x8, [x8]
	adrp	x9, _gProbeSBpid@PAGE
	str	x8, [x9, _gProbeSBpid@PAGEOFF]
Lloh860:
	adrp	x8, _gProbeResult@PAGE
Lloh861:
	ldr	x21, [x8, _gProbeResult@PAGEOFF]
	mov	x0, x21
	bl	_objc_retain
Ltmp745:
	mov	x0, x19
	bl	_objc_release
Ltmp746:
; %bb.203:
	bl	_objc_end_catch
	b	LBB9_172
LBB9_204:
Ltmp740:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB9_206
LBB9_205:
Ltmp775:
	mov	x19, x0
LBB9_206:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh564, Lloh565, Lloh566
	.loh AdrpLdrGotLdr	Lloh569, Lloh570, Lloh571
	.loh AdrpLdr	Lloh567, Lloh568
	.loh AdrpLdrGot	Lloh574, Lloh575
	.loh AdrpLdrGot	Lloh572, Lloh573
	.loh AdrpLdrGotLdr	Lloh578, Lloh579, Lloh580
	.loh AdrpAdd	Lloh576, Lloh577
	.loh AdrpAdd	Lloh583, Lloh584
	.loh AdrpAdd	Lloh581, Lloh582
	.loh AdrpAdd	Lloh585, Lloh586
	.loh AdrpLdr	Lloh587, Lloh588
	.loh AdrpAdd	Lloh601, Lloh602
	.loh AdrpAdd	Lloh599, Lloh600
	.loh AdrpAdd	Lloh597, Lloh598
	.loh AdrpAdd	Lloh595, Lloh596
	.loh AdrpAdd	Lloh593, Lloh594
	.loh AdrpAdd	Lloh591, Lloh592
	.loh AdrpAdd	Lloh589, Lloh590
	.loh AdrpAdd	Lloh615, Lloh616
	.loh AdrpAdd	Lloh613, Lloh614
	.loh AdrpAdd	Lloh611, Lloh612
	.loh AdrpAdd	Lloh609, Lloh610
	.loh AdrpAdd	Lloh607, Lloh608
	.loh AdrpAdd	Lloh605, Lloh606
	.loh AdrpAdd	Lloh603, Lloh604
	.loh AdrpAdd	Lloh617, Lloh618
	.loh AdrpAdd	Lloh619, Lloh620
	.loh AdrpAdd	Lloh621, Lloh622
	.loh AdrpAdd	Lloh623, Lloh624
	.loh AdrpLdr	Lloh629, Lloh630
	.loh AdrpLdr	Lloh627, Lloh628
	.loh AdrpAdd	Lloh625, Lloh626
	.loh AdrpLdr	Lloh633, Lloh634
	.loh AdrpAdd	Lloh631, Lloh632
	.loh AdrpLdr	Lloh637, Lloh638
	.loh AdrpAdd	Lloh635, Lloh636
	.loh AdrpLdr	Lloh641, Lloh642
	.loh AdrpAdd	Lloh639, Lloh640
	.loh AdrpLdr	Lloh645, Lloh646
	.loh AdrpAdd	Lloh643, Lloh644
	.loh AdrpLdr	Lloh649, Lloh650
	.loh AdrpAdd	Lloh647, Lloh648
	.loh AdrpLdr	Lloh653, Lloh654
	.loh AdrpAdrp	Lloh651, Lloh653
	.loh AdrpLdr	Lloh651, Lloh652
	.loh AdrpLdr	Lloh657, Lloh658
	.loh AdrpAdrp	Lloh655, Lloh657
	.loh AdrpLdr	Lloh655, Lloh656
	.loh AdrpAdd	Lloh663, Lloh664
	.loh AdrpLdr	Lloh661, Lloh662
	.loh AdrpAdrp	Lloh659, Lloh661
	.loh AdrpLdr	Lloh659, Lloh660
	.loh AdrpLdr	Lloh665, Lloh666
	.loh AdrpLdr	Lloh667, Lloh668
	.loh AdrpAdd	Lloh669, Lloh670
	.loh AdrpLdr	Lloh671, Lloh672
	.loh AdrpAdd	Lloh673, Lloh674
	.loh AdrpLdr	Lloh675, Lloh676
	.loh AdrpAdd	Lloh679, Lloh680
	.loh AdrpLdr	Lloh677, Lloh678
	.loh AdrpLdr	Lloh681, Lloh682
	.loh AdrpLdr	Lloh683, Lloh684
	.loh AdrpLdr	Lloh687, Lloh688
	.loh AdrpAdd	Lloh685, Lloh686
	.loh AdrpAdd	Lloh689, Lloh690
	.loh AdrpAdd	Lloh691, Lloh692
	.loh AdrpAdd	Lloh693, Lloh694
	.loh AdrpAdd	Lloh695, Lloh696
	.loh AdrpLdr	Lloh697, Lloh698
	.loh AdrpAdd	Lloh703, Lloh704
	.loh AdrpLdr	Lloh701, Lloh702
	.loh AdrpAdd	Lloh699, Lloh700
	.loh AdrpAdd	Lloh709, Lloh710
	.loh AdrpLdr	Lloh707, Lloh708
	.loh AdrpAdd	Lloh705, Lloh706
	.loh AdrpAdd	Lloh715, Lloh716
	.loh AdrpLdr	Lloh713, Lloh714
	.loh AdrpAdd	Lloh711, Lloh712
	.loh AdrpLdr	Lloh717, Lloh718
	.loh AdrpAdd	Lloh723, Lloh724
	.loh AdrpLdr	Lloh721, Lloh722
	.loh AdrpAdd	Lloh719, Lloh720
	.loh AdrpAdd	Lloh729, Lloh730
	.loh AdrpLdr	Lloh727, Lloh728
	.loh AdrpAdd	Lloh725, Lloh726
	.loh AdrpAdd	Lloh735, Lloh736
	.loh AdrpLdr	Lloh733, Lloh734
	.loh AdrpAdd	Lloh731, Lloh732
	.loh AdrpAdd	Lloh741, Lloh742
	.loh AdrpLdr	Lloh739, Lloh740
	.loh AdrpAdd	Lloh737, Lloh738
	.loh AdrpLdr	Lloh743, Lloh744
	.loh AdrpAdd	Lloh747, Lloh748
	.loh AdrpLdr	Lloh745, Lloh746
	.loh AdrpLdr	Lloh749, Lloh750
	.loh AdrpAdd	Lloh751, Lloh752
	.loh AdrpAdd	Lloh753, Lloh754
	.loh AdrpAdd	Lloh755, Lloh756
	.loh AdrpAdd	Lloh757, Lloh758
	.loh AdrpAdd	Lloh759, Lloh760
	.loh AdrpAdd	Lloh761, Lloh762
	.loh AdrpLdr	Lloh763, Lloh764
	.loh AdrpAdd	Lloh765, Lloh766
	.loh AdrpAdd	Lloh767, Lloh768
	.loh AdrpAdd	Lloh769, Lloh770
	.loh AdrpLdr	Lloh773, Lloh774
	.loh AdrpAdd	Lloh771, Lloh772
	.loh AdrpLdr	Lloh777, Lloh778
	.loh AdrpAdrp	Lloh775, Lloh777
	.loh AdrpLdr	Lloh775, Lloh776
	.loh AdrpLdr	Lloh781, Lloh782
	.loh AdrpAdrp	Lloh779, Lloh781
	.loh AdrpLdr	Lloh779, Lloh780
	.loh AdrpLdr	Lloh783, Lloh784
	.loh AdrpLdr	Lloh785, Lloh786
	.loh AdrpLdr	Lloh787, Lloh788
	.loh AdrpLdr	Lloh795, Lloh796
	.loh AdrpAdd	Lloh793, Lloh794
	.loh AdrpLdrGot	Lloh791, Lloh792
	.loh AdrpAdd	Lloh789, Lloh790
	.loh AdrpAdd	Lloh801, Lloh802
	.loh AdrpLdr	Lloh799, Lloh800
	.loh AdrpAdd	Lloh797, Lloh798
	.loh AdrpLdr	Lloh807, Lloh808
	.loh AdrpAdrp	Lloh805, Lloh807
	.loh AdrpLdr	Lloh805, Lloh806
	.loh AdrpAdd	Lloh803, Lloh804
	.loh AdrpLdr	Lloh811, Lloh812
	.loh AdrpAdd	Lloh809, Lloh810
	.loh AdrpLdr	Lloh821, Lloh822
	.loh AdrpAdd	Lloh819, Lloh820
	.loh AdrpAdd	Lloh817, Lloh818
	.loh AdrpAdd	Lloh815, Lloh816
	.loh AdrpAdd	Lloh813, Lloh814
	.loh AdrpLdr	Lloh831, Lloh832
	.loh AdrpAdd	Lloh829, Lloh830
	.loh AdrpAdd	Lloh827, Lloh828
	.loh AdrpAdd	Lloh825, Lloh826
	.loh AdrpAdd	Lloh823, Lloh824
	.loh AdrpLdr	Lloh836, Lloh837
	.loh AdrpLdrGotLdr	Lloh833, Lloh834, Lloh835
	.loh AdrpLdrGotLdr	Lloh838, Lloh839, Lloh840
	.loh AdrpAdd	Lloh851, Lloh852
	.loh AdrpLdr	Lloh849, Lloh850
	.loh AdrpAdrp	Lloh847, Lloh849
	.loh AdrpLdr	Lloh847, Lloh848
	.loh AdrpAdd	Lloh845, Lloh846
	.loh AdrpAdrp	Lloh843, Lloh845
	.loh AdrpLdrGot	Lloh843, Lloh844
	.loh AdrpAdd	Lloh841, Lloh842
	.loh AdrpLdr	Lloh855, Lloh856
	.loh AdrpAdrp	Lloh853, Lloh855
	.loh AdrpLdr	Lloh853, Lloh854
	.loh AdrpLdr	Lloh860, Lloh861
	.loh AdrpLdrGotLdr	Lloh857, Lloh858, Lloh859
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
	.uleb128 Ltmp487-Lfunc_begin8           ;   Call between Lfunc_begin8 and Ltmp487
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp487-Lfunc_begin8           ; >> Call Site 2 <<
	.uleb128 Ltmp488-Ltmp487                ;   Call between Ltmp487 and Ltmp488
	.uleb128 Ltmp489-Lfunc_begin8           ;     jumps to Ltmp489
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp488-Lfunc_begin8           ; >> Call Site 3 <<
	.uleb128 Ltmp490-Ltmp488                ;   Call between Ltmp488 and Ltmp490
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp490-Lfunc_begin8           ; >> Call Site 4 <<
	.uleb128 Ltmp491-Ltmp490                ;   Call between Ltmp490 and Ltmp491
	.uleb128 Ltmp492-Lfunc_begin8           ;     jumps to Ltmp492
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp493-Lfunc_begin8           ; >> Call Site 5 <<
	.uleb128 Ltmp494-Ltmp493                ;   Call between Ltmp493 and Ltmp494
	.uleb128 Ltmp495-Lfunc_begin8           ;     jumps to Ltmp495
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp494-Lfunc_begin8           ; >> Call Site 6 <<
	.uleb128 Ltmp496-Ltmp494                ;   Call between Ltmp494 and Ltmp496
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp496-Lfunc_begin8           ; >> Call Site 7 <<
	.uleb128 Ltmp509-Ltmp496                ;   Call between Ltmp496 and Ltmp509
	.uleb128 Ltmp510-Lfunc_begin8           ;     jumps to Ltmp510
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp511-Lfunc_begin8           ; >> Call Site 8 <<
	.uleb128 Ltmp522-Ltmp511                ;   Call between Ltmp511 and Ltmp522
	.uleb128 Ltmp775-Lfunc_begin8           ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp523-Lfunc_begin8           ; >> Call Site 9 <<
	.uleb128 Ltmp524-Ltmp523                ;   Call between Ltmp523 and Ltmp524
	.uleb128 Ltmp525-Lfunc_begin8           ;     jumps to Ltmp525
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp526-Lfunc_begin8           ; >> Call Site 10 <<
	.uleb128 Ltmp533-Ltmp526                ;   Call between Ltmp526 and Ltmp533
	.uleb128 Ltmp534-Lfunc_begin8           ;     jumps to Ltmp534
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp535-Lfunc_begin8           ; >> Call Site 11 <<
	.uleb128 Ltmp538-Ltmp535                ;   Call between Ltmp535 and Ltmp538
	.uleb128 Ltmp775-Lfunc_begin8           ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp539-Lfunc_begin8           ; >> Call Site 12 <<
	.uleb128 Ltmp544-Ltmp539                ;   Call between Ltmp539 and Ltmp544
	.uleb128 Ltmp545-Lfunc_begin8           ;     jumps to Ltmp545
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp546-Lfunc_begin8           ; >> Call Site 13 <<
	.uleb128 Ltmp547-Ltmp546                ;   Call between Ltmp546 and Ltmp547
	.uleb128 Ltmp775-Lfunc_begin8           ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp548-Lfunc_begin8           ; >> Call Site 14 <<
	.uleb128 Ltmp549-Ltmp548                ;   Call between Ltmp548 and Ltmp549
	.uleb128 Ltmp550-Lfunc_begin8           ;     jumps to Ltmp550
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp551-Lfunc_begin8           ; >> Call Site 15 <<
	.uleb128 Ltmp558-Ltmp551                ;   Call between Ltmp551 and Ltmp558
	.uleb128 Ltmp559-Lfunc_begin8           ;     jumps to Ltmp559
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp560-Lfunc_begin8           ; >> Call Site 16 <<
	.uleb128 Ltmp563-Ltmp560                ;   Call between Ltmp560 and Ltmp563
	.uleb128 Ltmp775-Lfunc_begin8           ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp564-Lfunc_begin8           ; >> Call Site 17 <<
	.uleb128 Ltmp565-Ltmp564                ;   Call between Ltmp564 and Ltmp565
	.uleb128 Ltmp566-Lfunc_begin8           ;     jumps to Ltmp566
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp567-Lfunc_begin8           ; >> Call Site 18 <<
	.uleb128 Ltmp568-Ltmp567                ;   Call between Ltmp567 and Ltmp568
	.uleb128 Ltmp569-Lfunc_begin8           ;     jumps to Ltmp569
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp570-Lfunc_begin8           ; >> Call Site 19 <<
	.uleb128 Ltmp573-Ltmp570                ;   Call between Ltmp570 and Ltmp573
	.uleb128 Ltmp574-Lfunc_begin8           ;     jumps to Ltmp574
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp573-Lfunc_begin8           ; >> Call Site 20 <<
	.uleb128 Ltmp575-Ltmp573                ;   Call between Ltmp573 and Ltmp575
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp575-Lfunc_begin8           ; >> Call Site 21 <<
	.uleb128 Ltmp590-Ltmp575                ;   Call between Ltmp575 and Ltmp590
	.uleb128 Ltmp591-Lfunc_begin8           ;     jumps to Ltmp591
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp592-Lfunc_begin8           ; >> Call Site 22 <<
	.uleb128 Ltmp599-Ltmp592                ;   Call between Ltmp592 and Ltmp599
	.uleb128 Ltmp775-Lfunc_begin8           ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp600-Lfunc_begin8           ; >> Call Site 23 <<
	.uleb128 Ltmp617-Ltmp600                ;   Call between Ltmp600 and Ltmp617
	.uleb128 Ltmp618-Lfunc_begin8           ;     jumps to Ltmp618
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp619-Lfunc_begin8           ; >> Call Site 24 <<
	.uleb128 Ltmp626-Ltmp619                ;   Call between Ltmp619 and Ltmp626
	.uleb128 Ltmp775-Lfunc_begin8           ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp627-Lfunc_begin8           ; >> Call Site 25 <<
	.uleb128 Ltmp630-Ltmp627                ;   Call between Ltmp627 and Ltmp630
	.uleb128 Ltmp631-Lfunc_begin8           ;     jumps to Ltmp631
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp632-Lfunc_begin8           ; >> Call Site 26 <<
	.uleb128 Ltmp633-Ltmp632                ;   Call between Ltmp632 and Ltmp633
	.uleb128 Ltmp775-Lfunc_begin8           ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp634-Lfunc_begin8           ; >> Call Site 27 <<
	.uleb128 Ltmp637-Ltmp634                ;   Call between Ltmp634 and Ltmp637
	.uleb128 Ltmp638-Lfunc_begin8           ;     jumps to Ltmp638
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp639-Lfunc_begin8           ; >> Call Site 28 <<
	.uleb128 Ltmp640-Ltmp639                ;   Call between Ltmp639 and Ltmp640
	.uleb128 Ltmp775-Lfunc_begin8           ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp641-Lfunc_begin8           ; >> Call Site 29 <<
	.uleb128 Ltmp644-Ltmp641                ;   Call between Ltmp641 and Ltmp644
	.uleb128 Ltmp645-Lfunc_begin8           ;     jumps to Ltmp645
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp646-Lfunc_begin8           ; >> Call Site 30 <<
	.uleb128 Ltmp647-Ltmp646                ;   Call between Ltmp646 and Ltmp647
	.uleb128 Ltmp775-Lfunc_begin8           ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp648-Lfunc_begin8           ; >> Call Site 31 <<
	.uleb128 Ltmp651-Ltmp648                ;   Call between Ltmp648 and Ltmp651
	.uleb128 Ltmp652-Lfunc_begin8           ;     jumps to Ltmp652
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp653-Lfunc_begin8           ; >> Call Site 32 <<
	.uleb128 Ltmp654-Ltmp653                ;   Call between Ltmp653 and Ltmp654
	.uleb128 Ltmp775-Lfunc_begin8           ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp655-Lfunc_begin8           ; >> Call Site 33 <<
	.uleb128 Ltmp658-Ltmp655                ;   Call between Ltmp655 and Ltmp658
	.uleb128 Ltmp659-Lfunc_begin8           ;     jumps to Ltmp659
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp660-Lfunc_begin8           ; >> Call Site 34 <<
	.uleb128 Ltmp661-Ltmp660                ;   Call between Ltmp660 and Ltmp661
	.uleb128 Ltmp775-Lfunc_begin8           ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp662-Lfunc_begin8           ; >> Call Site 35 <<
	.uleb128 Ltmp665-Ltmp662                ;   Call between Ltmp662 and Ltmp665
	.uleb128 Ltmp666-Lfunc_begin8           ;     jumps to Ltmp666
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp667-Lfunc_begin8           ; >> Call Site 36 <<
	.uleb128 Ltmp668-Ltmp667                ;   Call between Ltmp667 and Ltmp668
	.uleb128 Ltmp775-Lfunc_begin8           ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp669-Lfunc_begin8           ; >> Call Site 37 <<
	.uleb128 Ltmp672-Ltmp669                ;   Call between Ltmp669 and Ltmp672
	.uleb128 Ltmp673-Lfunc_begin8           ;     jumps to Ltmp673
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp674-Lfunc_begin8           ; >> Call Site 38 <<
	.uleb128 Ltmp675-Ltmp674                ;   Call between Ltmp674 and Ltmp675
	.uleb128 Ltmp775-Lfunc_begin8           ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp676-Lfunc_begin8           ; >> Call Site 39 <<
	.uleb128 Ltmp683-Ltmp676                ;   Call between Ltmp676 and Ltmp683
	.uleb128 Ltmp684-Lfunc_begin8           ;     jumps to Ltmp684
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp685-Lfunc_begin8           ; >> Call Site 40 <<
	.uleb128 Ltmp688-Ltmp685                ;   Call between Ltmp685 and Ltmp688
	.uleb128 Ltmp775-Lfunc_begin8           ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp689-Lfunc_begin8           ; >> Call Site 41 <<
	.uleb128 Ltmp692-Ltmp689                ;   Call between Ltmp689 and Ltmp692
	.uleb128 Ltmp693-Lfunc_begin8           ;     jumps to Ltmp693
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp694-Lfunc_begin8           ; >> Call Site 42 <<
	.uleb128 Ltmp695-Ltmp694                ;   Call between Ltmp694 and Ltmp695
	.uleb128 Ltmp775-Lfunc_begin8           ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp696-Lfunc_begin8           ; >> Call Site 43 <<
	.uleb128 Ltmp697-Ltmp696                ;   Call between Ltmp696 and Ltmp697
	.uleb128 Ltmp698-Lfunc_begin8           ;     jumps to Ltmp698
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp699-Lfunc_begin8           ; >> Call Site 44 <<
	.uleb128 Ltmp700-Ltmp699                ;   Call between Ltmp699 and Ltmp700
	.uleb128 Ltmp701-Lfunc_begin8           ;     jumps to Ltmp701
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp702-Lfunc_begin8           ; >> Call Site 45 <<
	.uleb128 Ltmp709-Ltmp702                ;   Call between Ltmp702 and Ltmp709
	.uleb128 Ltmp720-Lfunc_begin8           ;     jumps to Ltmp720
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp710-Lfunc_begin8           ; >> Call Site 46 <<
	.uleb128 Ltmp713-Ltmp710                ;   Call between Ltmp710 and Ltmp713
	.uleb128 Ltmp775-Lfunc_begin8           ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp714-Lfunc_begin8           ; >> Call Site 47 <<
	.uleb128 Ltmp719-Ltmp714                ;   Call between Ltmp714 and Ltmp719
	.uleb128 Ltmp720-Lfunc_begin8           ;     jumps to Ltmp720
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp721-Lfunc_begin8           ; >> Call Site 48 <<
	.uleb128 Ltmp722-Ltmp721                ;   Call between Ltmp721 and Ltmp722
	.uleb128 Ltmp775-Lfunc_begin8           ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp723-Lfunc_begin8           ; >> Call Site 49 <<
	.uleb128 Ltmp734-Ltmp723                ;   Call between Ltmp723 and Ltmp734
	.uleb128 Ltmp735-Lfunc_begin8           ;     jumps to Ltmp735
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp747-Lfunc_begin8           ; >> Call Site 50 <<
	.uleb128 Ltmp756-Ltmp747                ;   Call between Ltmp747 and Ltmp756
	.uleb128 Ltmp775-Lfunc_begin8           ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp756-Lfunc_begin8           ; >> Call Site 51 <<
	.uleb128 Ltmp757-Ltmp756                ;   Call between Ltmp756 and Ltmp757
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp757-Lfunc_begin8           ; >> Call Site 52 <<
	.uleb128 Ltmp758-Ltmp757                ;   Call between Ltmp757 and Ltmp758
	.uleb128 Ltmp775-Lfunc_begin8           ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp758-Lfunc_begin8           ; >> Call Site 53 <<
	.uleb128 Ltmp759-Ltmp758                ;   Call between Ltmp758 and Ltmp759
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp759-Lfunc_begin8           ; >> Call Site 54 <<
	.uleb128 Ltmp774-Ltmp759                ;   Call between Ltmp759 and Ltmp774
	.uleb128 Ltmp775-Lfunc_begin8           ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp774-Lfunc_begin8           ; >> Call Site 55 <<
	.uleb128 Ltmp736-Ltmp774                ;   Call between Ltmp774 and Ltmp736
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp736-Lfunc_begin8           ; >> Call Site 56 <<
	.uleb128 Ltmp739-Ltmp736                ;   Call between Ltmp736 and Ltmp739
	.uleb128 Ltmp740-Lfunc_begin8           ;     jumps to Ltmp740
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp741-Lfunc_begin8           ; >> Call Site 57 <<
	.uleb128 Ltmp744-Ltmp741                ;   Call between Ltmp741 and Ltmp744
	.uleb128 Ltmp775-Lfunc_begin8           ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp744-Lfunc_begin8           ; >> Call Site 58 <<
	.uleb128 Ltmp745-Ltmp744                ;   Call between Ltmp744 and Ltmp745
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp745-Lfunc_begin8           ; >> Call Site 59 <<
	.uleb128 Ltmp746-Ltmp745                ;   Call between Ltmp745 and Ltmp746
	.uleb128 Ltmp775-Lfunc_begin8           ;     jumps to Ltmp775
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp746-Lfunc_begin8           ; >> Call Site 60 <<
	.uleb128 Lfunc_end8-Ltmp746             ;   Call between Ltmp746 and Lfunc_end8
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
Ltmp2010:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2010
Lttbase8:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function ti_effective_sender_id
_ti_effective_sender_id:                ; @ti_effective_sender_id
Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception9
; %bb.0:
	pacibsp
	sub	sp, sp, #144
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
	mov	x19, x0
	bl	_ti_sb_cache_check
	adrp	x8, _gSenderIdOverride@PAGE
	ldr	x9, [x8, _gSenderIdOverride@PAGEOFF]
	cbz	x9, LBB10_2
; %bb.1:
Lloh862:
	adrp	x9, l__unnamed_cfstring_.27@PAGE
Lloh863:
	add	x9, x9, l__unnamed_cfstring_.27@PAGEOFF
	str	x9, [x19]
	ldr	x20, [x8, _gSenderIdOverride@PAGEOFF]
	b	LBB10_30
LBB10_2:
	adrp	x25, _gSenderId@PAGE
	ldr	x8, [x25, _gSenderId@PAGEOFF]
Lloh864:
	adrp	x26, _g_inj_sbpid@GOTPAGE
Lloh865:
	ldr	x26, [x26, _g_inj_sbpid@GOTPAGEOFF]
	adrp	x27, _gSenderIdPid@PAGE
	cbz	x8, LBB10_5
; %bb.3:
	ldr	x8, [x27, _gSenderIdPid@PAGEOFF]
	ldr	x9, [x26]
	cmp	x8, x9
	b.ne	LBB10_5
; %bb.4:
Lloh866:
	adrp	x8, _gSenderIdSource@PAGE
Lloh867:
	ldr	x8, [x8, _gSenderIdSource@PAGEOFF]
Lloh868:
	adrp	x9, l__unnamed_cfstring_.596@PAGE
Lloh869:
	add	x9, x9, l__unnamed_cfstring_.596@PAGEOFF
	cmp	x8, #0
	csel	x0, x9, x8, eq
	bl	_objc_retainAutorelease
	str	x0, [x19]
	ldr	x20, [x25, _gSenderId@PAGEOFF]
	b	LBB10_30
LBB10_5:
Ltmp776:
Lloh870:
	adrp	x0, l_.str.468@PAGE
Lloh871:
	add	x0, x0, l_.str.468@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_ti_sb_sym
Ltmp777:
; %bb.6:
Ltmp779:
	mov	x24, x0
Lloh872:
	adrp	x0, l_.str.469@PAGE
Lloh873:
	add	x0, x0, l_.str.469@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_ti_sb_sym
Ltmp780:
; %bb.7:
Ltmp782:
	mov	x23, x0
Lloh874:
	adrp	x0, l_.str.470@PAGE
Lloh875:
	add	x0, x0, l_.str.470@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_ti_sb_sym
Ltmp783:
; %bb.8:
Ltmp785:
	mov	x22, x0
Lloh876:
	adrp	x0, l_.str.597@PAGE
Lloh877:
	add	x0, x0, l_.str.597@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_ti_sb_sym
Ltmp786:
; %bb.9:
	mov	x20, #37746                     ; =0x9372
	movk	x20, #5937, lsl #16
	movk	x20, #8, lsl #32
	movk	x20, #32768, lsl #48
Lloh878:
	adrp	x28, l__unnamed_cfstring_.604@PAGE
Lloh879:
	add	x28, x28, l__unnamed_cfstring_.604@PAGEOFF
	cbz	x24, LBB10_29
; %bb.10:
	cbz	x23, LBB10_29
; %bb.11:
	cbz	x22, LBB10_29
; %bb.12:
	mov	x21, x0
	strb	wzr, [sp, #47]
Ltmp788:
Lloh880:
	adrp	x0, l_.str.598@PAGE
Lloh881:
	add	x0, x0, l_.str.598@PAGEOFF
	bl	_rl_cstr
	mov	x1, x0
Ltmp789:
; %bb.13:
Ltmp790:
	add	x5, sp, #47
	mov	x0, x24
	mov	x2, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	mov	w4, #1                          ; =0x1
	bl	_ti_sb_call
Ltmp791:
; %bb.14:
	ldrb	w8, [sp, #47]
	cmp	w8, #1
	b.ne	LBB10_29
; %bb.15:
	mov	x2, x0
	cbz	x0, LBB10_29
; %bb.16:
Ltmp793:
	add	x5, sp, #47
	mov	x0, x23
	mov	x1, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	mov	w4, #2                          ; =0x2
	bl	_ti_sb_call
Ltmp794:
; %bb.17:
	ldrb	w8, [sp, #47]
	cmp	w8, #1
	b.ne	LBB10_29
; %bb.18:
	mov	x23, x0
	cbz	x0, LBB10_29
; %bb.19:
	str	xzr, [sp, #32]
Ltmp796:
	add	x1, sp, #32
	mov	w0, #8                          ; =0x8
	bl	_rl_scratch
Ltmp797:
; %bb.20:
	mov	x24, x0
	cbz	x0, LBB10_25
; %bb.21:
	str	xzr, [x24]
	strb	wzr, [sp, #31]
	ldr	x2, [sp, #32]
Ltmp799:
	add	x5, sp, #31
	mov	x0, x22
	mov	x1, x23
	mov	x3, #0                          ; =0x0
	mov	w4, #2                          ; =0x2
	bl	_ti_sb_call
Ltmp800:
; %bb.22:
	ldrb	w8, [sp, #31]
	cmp	w8, #1
	b.ne	LBB10_24
; %bb.23:
	ldr	x22, [x24]
Lloh882:
	adrp	x8, l__unnamed_cfstring_.601@PAGE
Lloh883:
	add	x8, x8, l__unnamed_cfstring_.601@PAGEOFF
	cmp	x22, #0
	csel	x24, xzr, x8, eq
	b	LBB10_26
LBB10_24:
	mov	x24, #0                         ; =0x0
LBB10_25:
	mov	x22, #0                         ; =0x0
LBB10_26:
	cbz	x21, LBB10_28
; %bb.27:
Ltmp801:
	mov	x0, x21
	mov	x1, x23
	mov	x2, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	mov	w4, #1                          ; =0x1
	mov	x5, #0                          ; =0x0
	bl	_ti_sb_call
Ltmp802:
LBB10_28:
	cmp	x22, #0
	csel	x28, x28, x24, eq
	csel	x20, x20, x22, eq
LBB10_29:
	str	x20, [x25, _gSenderId@PAGEOFF]
	adrp	x8, _gSenderIdSource@PAGE
	ldr	x0, [x8, _gSenderIdSource@PAGEOFF]
	str	x28, [x8, _gSenderIdSource@PAGEOFF]
	bl	_objc_release
	ldr	x8, [x26]
	str	x8, [x27, _gSenderIdPid@PAGEOFF]
Lloh884:
	adrp	x8, l__unnamed_cfstring_.610@PAGE
Lloh885:
	add	x8, x8, l__unnamed_cfstring_.610@PAGEOFF
	cmp	x28, #0
	csel	x8, x8, x28, eq
	stp	x20, x8, [sp]
Lloh886:
	adrp	x0, l__unnamed_cfstring_.607@PAGE
Lloh887:
	add	x0, x0, l__unnamed_cfstring_.607@PAGEOFF
Lloh888:
	adrp	x8, l__unnamed_cfstring_.114@PAGE
Lloh889:
	add	x8, x8, l__unnamed_cfstring_.114@PAGEOFF
	csel	x21, x8, x28, eq
	bl	_rl_log
	mov	x0, x21
	bl	_objc_retainAutorelease
	str	x21, [x19]
LBB10_30:
	mov	x0, x20
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #144
	retab
LBB10_31:
Ltmp798:
	b	LBB10_39
LBB10_32:
Ltmp803:
	b	LBB10_39
LBB10_33:
Ltmp795:
	b	LBB10_39
LBB10_34:
Ltmp792:
	b	LBB10_39
LBB10_35:
Ltmp787:
	b	LBB10_39
LBB10_36:
Ltmp784:
	b	LBB10_39
LBB10_37:
Ltmp781:
	b	LBB10_39
LBB10_38:
Ltmp778:
LBB10_39:
	cmp	w1, #1
	b.ne	LBB10_41
; %bb.40:
	mov	x20, #37746                     ; =0x9372
	movk	x20, #5937, lsl #16
	movk	x20, #8, lsl #32
	movk	x20, #32768, lsl #48
	bl	_objc_begin_catch
	bl	_objc_end_catch
Lloh890:
	adrp	x28, l__unnamed_cfstring_.604@PAGE
Lloh891:
	add	x28, x28, l__unnamed_cfstring_.604@PAGEOFF
	b	LBB10_29
LBB10_41:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh862, Lloh863
	.loh AdrpLdrGot	Lloh864, Lloh865
	.loh AdrpAdd	Lloh868, Lloh869
	.loh AdrpLdr	Lloh866, Lloh867
	.loh AdrpAdd	Lloh870, Lloh871
	.loh AdrpAdd	Lloh872, Lloh873
	.loh AdrpAdd	Lloh874, Lloh875
	.loh AdrpAdd	Lloh876, Lloh877
	.loh AdrpAdd	Lloh878, Lloh879
	.loh AdrpAdd	Lloh880, Lloh881
	.loh AdrpAdd	Lloh882, Lloh883
	.loh AdrpAdd	Lloh888, Lloh889
	.loh AdrpAdd	Lloh886, Lloh887
	.loh AdrpAdd	Lloh884, Lloh885
	.loh AdrpAdd	Lloh890, Lloh891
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
	.uleb128 Ltmp776-Lfunc_begin9           ;   Call between Lfunc_begin9 and Ltmp776
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp776-Lfunc_begin9           ; >> Call Site 2 <<
	.uleb128 Ltmp777-Ltmp776                ;   Call between Ltmp776 and Ltmp777
	.uleb128 Ltmp778-Lfunc_begin9           ;     jumps to Ltmp778
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp779-Lfunc_begin9           ; >> Call Site 3 <<
	.uleb128 Ltmp780-Ltmp779                ;   Call between Ltmp779 and Ltmp780
	.uleb128 Ltmp781-Lfunc_begin9           ;     jumps to Ltmp781
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp782-Lfunc_begin9           ; >> Call Site 4 <<
	.uleb128 Ltmp783-Ltmp782                ;   Call between Ltmp782 and Ltmp783
	.uleb128 Ltmp784-Lfunc_begin9           ;     jumps to Ltmp784
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp785-Lfunc_begin9           ; >> Call Site 5 <<
	.uleb128 Ltmp786-Ltmp785                ;   Call between Ltmp785 and Ltmp786
	.uleb128 Ltmp787-Lfunc_begin9           ;     jumps to Ltmp787
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp788-Lfunc_begin9           ; >> Call Site 6 <<
	.uleb128 Ltmp791-Ltmp788                ;   Call between Ltmp788 and Ltmp791
	.uleb128 Ltmp792-Lfunc_begin9           ;     jumps to Ltmp792
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp793-Lfunc_begin9           ; >> Call Site 7 <<
	.uleb128 Ltmp794-Ltmp793                ;   Call between Ltmp793 and Ltmp794
	.uleb128 Ltmp795-Lfunc_begin9           ;     jumps to Ltmp795
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp796-Lfunc_begin9           ; >> Call Site 8 <<
	.uleb128 Ltmp797-Ltmp796                ;   Call between Ltmp796 and Ltmp797
	.uleb128 Ltmp798-Lfunc_begin9           ;     jumps to Ltmp798
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp799-Lfunc_begin9           ; >> Call Site 9 <<
	.uleb128 Ltmp802-Ltmp799                ;   Call between Ltmp799 and Ltmp802
	.uleb128 Ltmp803-Lfunc_begin9           ;     jumps to Ltmp803
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp802-Lfunc_begin9           ; >> Call Site 10 <<
	.uleb128 Lfunc_end9-Ltmp802             ;   Call between Ltmp802 and Lfunc_end9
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
Ltmp2011:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2011
Lttbase9:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function ti_test_info
_ti_test_info:                          ; @ti_test_info
	.cfi_startproc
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
	sub	sp, sp, #448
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
Lloh892:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh893:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh894:
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
Lloh895:
	adrp	x0, _gLock@PAGE
Lloh896:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Lloh897:
	adrp	x8, _gState@PAGE+352
Lloh898:
	add	x8, x8, _gState@PAGEOFF+352
	ldp	x28, x27, [x8]
	ldp	x26, x25, [x8, #16]
	ldr	x9, [x8, #32]
	str	x9, [sp, #56]                   ; 8-byte Folded Spill
	ldp	d11, d10, [x8, #96]
	ldp	d9, d8, [x8, #112]
	ldp	d13, d12, [x8, #144]
	ldp	d1, d0, [x8, #160]
	stp	d1, d0, [sp, #64]               ; 16-byte Folded Spill
	ldp	d15, d14, [x8, #128]
	ldp	d1, d0, [x8, #176]
	str	d1, [sp, #80]                   ; 8-byte Folded Spill
	str	d0, [sp, #96]                   ; 8-byte Folded Spill
	ldr	w8, [x8, #92]
	str	w8, [sp, #124]                  ; 4-byte Folded Spill
	cbz	w8, LBB11_2
; %bb.1:
Lloh899:
	adrp	x8, _gState@PAGE+392
Lloh900:
	add	x8, x8, _gState@PAGEOFF+392
	ldp	d1, d0, [x8, #32]
	stp	d1, d0, [sp]                    ; 16-byte Folded Spill
	ldp	d1, d0, [x8, #16]
	stp	d1, d0, [sp, #16]               ; 16-byte Folded Spill
	ldp	d1, d0, [x8]
	stp	d1, d0, [sp, #32]               ; 16-byte Folded Spill
	ldr	w8, [x8, #48]
	str	w8, [sp, #48]                   ; 4-byte Folded Spill
	b	LBB11_3
LBB11_2:
	str	wzr, [sp, #48]                  ; 4-byte Folded Spill
	movi.2d	v0, #0000000000000000
	stp	d0, d0, [sp]                    ; 16-byte Folded Spill
	stp	d0, d0, [sp, #16]               ; 16-byte Folded Spill
	stp	d0, d0, [sp, #32]               ; 16-byte Folded Spill
LBB11_3:
Lloh901:
	adrp	x8, _gState@PAGE+24
Lloh902:
	add	x8, x8, _gState@PAGEOFF+24
	ldr	w9, [x8, #520]
	str	w9, [sp, #52]                   ; 4-byte Folded Spill
	ldr	w9, [x8, #16]
	str	w9, [sp, #92]                   ; 4-byte Folded Spill
	ldp	d1, d0, [x8]
	stp	d1, d0, [sp, #104]              ; 16-byte Folded Spill
Lloh903:
	adrp	x0, _gLock@PAGE
Lloh904:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Lloh905:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.51@PAGE
Lloh906:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.51@PAGEOFF]
Lloh907:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.53@PAGE
Lloh908:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.53@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh909:
	adrp	x8, _gTestWin@PAGE
Lloh910:
	ldr	x8, [x8, _gTestWin@PAGEOFF]
	cmp	x8, #0
	cset	w2, ne
Lloh911:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh912:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh913:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh914:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Lloh915:
	adrp	x3, l__unnamed_cfstring_.613@PAGE
Lloh916:
	add	x3, x3, l__unnamed_cfstring_.613@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh917:
	adrp	x8, _gTestShown@PAGE
	ldrb	w2, [x8, _gTestShown@PAGEOFF]
Lloh918:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh919:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh920:
	adrp	x3, l__unnamed_cfstring_.310@PAGE
Lloh921:
	add	x3, x3, l__unnamed_cfstring_.310@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
Lloh922:
	adrp	x2, l__unnamed_cfstring_.616@PAGE
Lloh923:
	add	x2, x2, l__unnamed_cfstring_.616@PAGEOFF
Lloh924:
	adrp	x3, l__unnamed_cfstring_.619@PAGE
Lloh925:
	add	x3, x3, l__unnamed_cfstring_.619@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
Lloh926:
	adrp	x2, l__unnamed_cfstring_.622@PAGE
Lloh927:
	add	x2, x2, l__unnamed_cfstring_.622@PAGEOFF
Lloh928:
	adrp	x3, l__unnamed_cfstring_.625@PAGE
Lloh929:
	add	x3, x3, l__unnamed_cfstring_.625@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
Lloh930:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh931:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh932:
	ldr	d0, [x8]
	fmov	d1, #20.00000000
	fadd	d0, d0, d1
Lloh933:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh934:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh935:
	adrp	x3, l__unnamed_cfstring_.628@PAGE
Lloh936:
	add	x3, x3, l__unnamed_cfstring_.628@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh937:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.65@PAGE
Lloh938:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.65@PAGEOFF]
	mov	x1, x20
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
Lloh939:
	adrp	x3, l__unnamed_cfstring_.185@PAGE
Lloh940:
	add	x3, x3, l__unnamed_cfstring_.185@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x2, x28
	bl	_objc_msgSend
	mov	x0, x28
	bl	_objc_release
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mov	x1, x20
	mov	x2, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
Lloh941:
	adrp	x3, l__unnamed_cfstring_.631@PAGE
Lloh942:
	add	x3, x3, l__unnamed_cfstring_.631@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x2, x27
	bl	_objc_msgSend
	mov	x0, x27
	bl	_objc_release
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mov	x1, x20
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh943:
	adrp	x3, l__unnamed_cfstring_.634@PAGE
Lloh944:
	add	x3, x3, l__unnamed_cfstring_.634@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x2, x26
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mov	x1, x20
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lloh945:
	adrp	x3, l__unnamed_cfstring_.637@PAGE
Lloh946:
	add	x3, x3, l__unnamed_cfstring_.637@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x2, x25
	bl	_objc_msgSend
	mov	x0, x25
	bl	_objc_release
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mov	x1, x20
	ldr	x2, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh947:
	adrp	x3, l__unnamed_cfstring_.640@PAGE
Lloh948:
	add	x3, x3, l__unnamed_cfstring_.640@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	ldr	w8, [sp, #52]                   ; 4-byte Folded Reload
	cmp	w8, #0
	cset	w2, ne
	str	x22, [sp, #56]                  ; 8-byte Folded Spill
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh949:
	adrp	x3, l__unnamed_cfstring_.643@PAGE
Lloh950:
	add	x3, x3, l__unnamed_cfstring_.643@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
Lloh951:
	adrp	x8, l__unnamed_cfstring_.646@PAGE
Lloh952:
	add	x8, x8, l__unnamed_cfstring_.646@PAGEOFF
	stur	x8, [x29, #-224]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mov	x1, x23
	mov.16b	v0, v11
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	stur	x0, [x29, #-192]
Lloh953:
	adrp	x8, l__unnamed_cfstring_.649@PAGE
Lloh954:
	add	x8, x8, l__unnamed_cfstring_.649@PAGEOFF
	stur	x8, [x29, #-216]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mov	x1, x23
	mov.16b	v0, v10
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stur	x0, [x29, #-184]
Lloh955:
	adrp	x8, l__unnamed_cfstring_.652@PAGE
Lloh956:
	add	x8, x8, l__unnamed_cfstring_.652@PAGEOFF
	stur	x8, [x29, #-208]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mov	x1, x23
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	stur	x0, [x29, #-176]
Lloh957:
	adrp	x8, l__unnamed_cfstring_.655@PAGE
Lloh958:
	add	x8, x8, l__unnamed_cfstring_.655@PAGEOFF
	stur	x8, [x29, #-200]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mov	x1, x23
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	stur	x0, [x29, #-168]
Lloh959:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
Lloh960:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
Lloh961:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.48@PAGE
Lloh962:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.48@PAGEOFF]
	sub	x2, x29, #192
	sub	x3, x29, #224
	mov	x1, x22
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
Lloh963:
	adrp	x3, l__unnamed_cfstring_.658@PAGE
Lloh964:
	add	x3, x3, l__unnamed_cfstring_.658@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x2, x28
	bl	_objc_msgSend
	mov	x0, x28
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
Lloh965:
	adrp	x27, l__unnamed_cfstring_.646@PAGE
Lloh966:
	add	x27, x27, l__unnamed_cfstring_.646@PAGEOFF
	stur	x27, [x29, #-256]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mov	x1, x23
	mov.16b	v0, v15
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh967:
	adrp	x28, l__unnamed_cfstring_.649@PAGE
Lloh968:
	add	x28, x28, l__unnamed_cfstring_.649@PAGEOFF
	stp	x28, x0, [x29, #-248]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mov	x1, x23
	mov.16b	v0, v14
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stur	x0, [x29, #-232]
Lloh969:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
Lloh970:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
	sub	x2, x29, #240
	sub	x3, x29, #256
	mov	x1, x22
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh971:
	adrp	x3, l__unnamed_cfstring_.661@PAGE
Lloh972:
	add	x3, x3, l__unnamed_cfstring_.661@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x2, x26
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	str	x27, [sp, #272]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mov	x1, x23
	mov.16b	v0, v13
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #304]
	str	x28, [sp, #280]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mov	x1, x23
	mov.16b	v0, v12
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #312]
Lloh973:
	adrp	x8, l__unnamed_cfstring_.652@PAGE
Lloh974:
	add	x8, x8, l__unnamed_cfstring_.652@PAGEOFF
	str	x8, [sp, #288]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mov	x1, x23
	ldr	d0, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #320]
Lloh975:
	adrp	x8, l__unnamed_cfstring_.655@PAGE
Lloh976:
	add	x8, x8, l__unnamed_cfstring_.655@PAGEOFF
	str	x8, [sp, #296]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mov	x1, x23
	ldr	d0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #328]
Lloh977:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
Lloh978:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
	add	x2, sp, #304
	add	x3, sp, #272
	mov	x1, x22
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
Lloh979:
	adrp	x3, l__unnamed_cfstring_.664@PAGE
Lloh980:
	add	x3, x3, l__unnamed_cfstring_.664@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x2, x28
	bl	_objc_msgSend
	mov	x0, x28
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
Lloh981:
	adrp	x8, l__unnamed_cfstring_.646@PAGE
Lloh982:
	add	x8, x8, l__unnamed_cfstring_.646@PAGEOFF
	str	x8, [sp, #240]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mov	x1, x23
	ldr	d0, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh983:
	adrp	x8, l__unnamed_cfstring_.649@PAGE
Lloh984:
	add	x8, x8, l__unnamed_cfstring_.649@PAGEOFF
	stp	x8, x0, [sp, #248]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mov	x1, x23
	ldr	d0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #264]
Lloh985:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
Lloh986:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
	add	x2, sp, #256
	add	x3, sp, #240
	str	x22, [sp, #96]                  ; 8-byte Folded Spill
	mov	x1, x22
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh987:
	adrp	x3, l__unnamed_cfstring_.667@PAGE
Lloh988:
	add	x3, x3, l__unnamed_cfstring_.667@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x2, x26
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
Lloh989:
	adrp	x8, l__unnamed_cfstring_.673@PAGE
Lloh990:
	add	x8, x8, l__unnamed_cfstring_.673@PAGEOFF
Lloh991:
	adrp	x9, l__unnamed_cfstring_.670@PAGE
Lloh992:
	add	x9, x9, l__unnamed_cfstring_.670@PAGEOFF
	ldr	w10, [sp, #92]                  ; 4-byte Folded Reload
	cmp	w10, #1
	csel	x2, x9, x8, eq
Lloh993:
	adrp	x3, l__unnamed_cfstring_.676@PAGE
Lloh994:
	add	x3, x3, l__unnamed_cfstring_.676@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mov	x1, x23
	ldr	d0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh995:
	adrp	x3, l__unnamed_cfstring_.679@PAGE
Lloh996:
	add	x3, x3, l__unnamed_cfstring_.679@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mov	x1, x23
	ldr	d0, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh997:
	adrp	x3, l__unnamed_cfstring_.682@PAGE
Lloh998:
	add	x3, x3, l__unnamed_cfstring_.682@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	w8, [sp, #124]                  ; 4-byte Folded Reload
	cbz	w8, LBB11_5
; %bb.4:
Lloh999:
	adrp	x8, l__unnamed_cfstring_.40@PAGE
Lloh1000:
	add	x8, x8, l__unnamed_cfstring_.40@PAGEOFF
	str	x8, [sp, #128]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mov	x1, x23
	ldr	d0, [sp]                        ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #184]
Lloh1001:
	adrp	x8, l__unnamed_cfstring_.45@PAGE
Lloh1002:
	add	x8, x8, l__unnamed_cfstring_.45@PAGEOFF
	str	x8, [sp, #136]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mov	x1, x23
	ldr	d0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #192]
Lloh1003:
	adrp	x8, l__unnamed_cfstring_.685@PAGE
Lloh1004:
	add	x8, x8, l__unnamed_cfstring_.685@PAGEOFF
	str	x8, [sp, #144]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mov	x1, x23
	ldr	d0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #200]
Lloh1005:
	adrp	x8, l__unnamed_cfstring_.688@PAGE
Lloh1006:
	add	x8, x8, l__unnamed_cfstring_.688@PAGEOFF
	str	x8, [sp, #152]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mov	x1, x23
	ldr	d0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #208]
Lloh1007:
	adrp	x8, l__unnamed_cfstring_.691@PAGE
Lloh1008:
	add	x8, x8, l__unnamed_cfstring_.691@PAGEOFF
	str	x8, [sp, #160]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mov	x1, x23
	ldr	d0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #216]
Lloh1009:
	adrp	x8, l__unnamed_cfstring_.694@PAGE
Lloh1010:
	add	x8, x8, l__unnamed_cfstring_.694@PAGEOFF
	str	x8, [sp, #168]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mov	x1, x23
	ldr	d0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #224]
Lloh1011:
	adrp	x8, l__unnamed_cfstring_.697@PAGE
Lloh1012:
	add	x8, x8, l__unnamed_cfstring_.697@PAGEOFF
	str	x8, [sp, #176]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
	ldr	w2, [sp, #48]                   ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #232]
Lloh1013:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
Lloh1014:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
	add	x2, sp, #184
	add	x3, sp, #128
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	mov	w4, #7                          ; =0x7
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh1015:
	adrp	x3, l__unnamed_cfstring_.700@PAGE
Lloh1016:
	add	x3, x3, l__unnamed_cfstring_.700@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x2, x24
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	b	LBB11_6
LBB11_5:
Lloh1017:
	adrp	x2, ___NSDictionary0__struct@GOTPAGE
Lloh1018:
	ldr	x2, [x2, ___NSDictionary0__struct@GOTPAGEOFF]
Lloh1019:
	adrp	x3, l__unnamed_cfstring_.700@PAGE
Lloh1020:
	add	x3, x3, l__unnamed_cfstring_.700@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
LBB11_6:
	ldur	x8, [x29, #-160]
Lloh1021:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1022:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1023:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB11_8
; %bb.7:
	mov	x0, x19
	add	sp, sp, #448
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
	tbz	x16, #62, Ltmp2012
	brk	#0xc471
Ltmp2012:
	b	_objc_autoreleaseReturnValue
LBB11_8:
	bl	___stack_chk_fail
	.loh AdrpAdd	Lloh897, Lloh898
	.loh AdrpAdd	Lloh895, Lloh896
	.loh AdrpLdrGotLdr	Lloh892, Lloh893, Lloh894
	.loh AdrpAdd	Lloh899, Lloh900
	.loh AdrpAdd	Lloh997, Lloh998
	.loh AdrpAdd	Lloh995, Lloh996
	.loh AdrpAdd	Lloh993, Lloh994
	.loh AdrpAdd	Lloh991, Lloh992
	.loh AdrpAdd	Lloh989, Lloh990
	.loh AdrpAdd	Lloh987, Lloh988
	.loh AdrpLdr	Lloh985, Lloh986
	.loh AdrpAdd	Lloh983, Lloh984
	.loh AdrpAdd	Lloh981, Lloh982
	.loh AdrpAdd	Lloh979, Lloh980
	.loh AdrpLdr	Lloh977, Lloh978
	.loh AdrpAdd	Lloh975, Lloh976
	.loh AdrpAdd	Lloh973, Lloh974
	.loh AdrpAdd	Lloh971, Lloh972
	.loh AdrpLdr	Lloh969, Lloh970
	.loh AdrpAdd	Lloh967, Lloh968
	.loh AdrpAdd	Lloh965, Lloh966
	.loh AdrpAdd	Lloh963, Lloh964
	.loh AdrpLdr	Lloh961, Lloh962
	.loh AdrpAdrp	Lloh959, Lloh961
	.loh AdrpLdr	Lloh959, Lloh960
	.loh AdrpAdd	Lloh957, Lloh958
	.loh AdrpAdd	Lloh955, Lloh956
	.loh AdrpAdd	Lloh953, Lloh954
	.loh AdrpAdd	Lloh951, Lloh952
	.loh AdrpAdd	Lloh949, Lloh950
	.loh AdrpAdd	Lloh947, Lloh948
	.loh AdrpAdd	Lloh945, Lloh946
	.loh AdrpAdd	Lloh943, Lloh944
	.loh AdrpAdd	Lloh941, Lloh942
	.loh AdrpAdd	Lloh939, Lloh940
	.loh AdrpLdr	Lloh937, Lloh938
	.loh AdrpAdd	Lloh935, Lloh936
	.loh AdrpLdr	Lloh933, Lloh934
	.loh AdrpLdrGotLdr	Lloh930, Lloh931, Lloh932
	.loh AdrpAdd	Lloh928, Lloh929
	.loh AdrpAdd	Lloh926, Lloh927
	.loh AdrpAdd	Lloh924, Lloh925
	.loh AdrpAdd	Lloh922, Lloh923
	.loh AdrpAdd	Lloh920, Lloh921
	.loh AdrpLdr	Lloh918, Lloh919
	.loh AdrpAdrp	Lloh917, Lloh918
	.loh AdrpAdd	Lloh915, Lloh916
	.loh AdrpLdr	Lloh913, Lloh914
	.loh AdrpLdr	Lloh911, Lloh912
	.loh AdrpLdr	Lloh909, Lloh910
	.loh AdrpLdr	Lloh907, Lloh908
	.loh AdrpAdrp	Lloh905, Lloh907
	.loh AdrpLdr	Lloh905, Lloh906
	.loh AdrpAdd	Lloh903, Lloh904
	.loh AdrpAdd	Lloh901, Lloh902
	.loh AdrpAdd	Lloh1015, Lloh1016
	.loh AdrpLdr	Lloh1013, Lloh1014
	.loh AdrpAdd	Lloh1011, Lloh1012
	.loh AdrpAdd	Lloh1009, Lloh1010
	.loh AdrpAdd	Lloh1007, Lloh1008
	.loh AdrpAdd	Lloh1005, Lloh1006
	.loh AdrpAdd	Lloh1003, Lloh1004
	.loh AdrpAdd	Lloh1001, Lloh1002
	.loh AdrpAdd	Lloh999, Lloh1000
	.loh AdrpAdd	Lloh1019, Lloh1020
	.loh AdrpLdrGot	Lloh1017, Lloh1018
	.loh AdrpLdrGotLdr	Lloh1021, Lloh1022, Lloh1023
	.cfi_endproc
                                        ; -- End function
	.globl	_touchinject_phase              ; -- Begin function touchinject_phase
	.p2align	2
_touchinject_phase:                     ; @touchinject_phase
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #112
	stp	d9, d8, [sp, #16]               ; 16-byte Folded Spill
	stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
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
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	mov	x21, x3
	mov	x20, x2
	mov	x23, x1
	mov.16b	v8, v1
	mov.16b	v9, v0
	mov	x19, x0
	bl	_objc_retain
	mov	x0, x20
	bl	_objc_retain
	mov	x0, x21
	bl	_objc_retain
	mov	x0, x19
	bl	_ti_trim_lower
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	_objc_retainAutorelease
Lloh1024:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.224@PAGE
Lloh1025:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.224@PAGEOFF]
	bl	_objc_msgSend
	bl	_ti_phase_from_string
	tbnz	w0, #31, LBB12_2
; %bb.1:
	cmp	w0, #3
	cset	w4, eq
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov	x1, x20
	mov	x2, x23
	mov	x3, x21
	bl	_ti_phase_impl
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	LBB12_3
LBB12_2:
Lloh1026:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1027:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Lloh1028:
	adrp	x8, l__unnamed_cfstring_.114@PAGE
Lloh1029:
	add	x8, x8, l__unnamed_cfstring_.114@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
Lloh1030:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.131@PAGE
Lloh1031:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.131@PAGEOFF]
	str	x8, [sp]
Lloh1032:
	adrp	x2, l__unnamed_cfstring_.227@PAGE
Lloh1033:
	add	x2, x2, l__unnamed_cfstring_.227@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov.16b	v0, v9
	mov.16b	v1, v8
	bl	_ti_input_error_coords
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x24
	mov	x1, x25
	bl	_ti_error_result
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
LBB12_3:
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #112
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2013
	brk	#0xc471
Ltmp2013:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh1024, Lloh1025
	.loh AdrpAdd	Lloh1032, Lloh1033
	.loh AdrpLdr	Lloh1030, Lloh1031
	.loh AdrpAdd	Lloh1028, Lloh1029
	.loh AdrpAdrp	Lloh1026, Lloh1028
	.loh AdrpLdr	Lloh1026, Lloh1027
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ti_trim_lower
_ti_trim_lower:                         ; @ti_trim_lower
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
	mov	x19, x0
	bl	_objc_retain
Lloh1034:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1035:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB13_3
; %bb.1:
Lloh1036:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.294@PAGE
Lloh1037:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.294@PAGEOFF]
Lloh1038:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.296@PAGE
Lloh1039:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.296@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh1040:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.298@PAGE
Lloh1041:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.298@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Lloh1042:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.261@PAGE
Lloh1043:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.261@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cbz	x0, LBB13_4
; %bb.2:
Lloh1044:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.702@PAGE
Lloh1045:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.702@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	LBB13_5
LBB13_3:
	mov	x21, #0                         ; =0x0
	b	LBB13_6
LBB13_4:
	mov	x21, #0                         ; =0x0
LBB13_5:
	mov	x0, x20
	bl	_objc_release
LBB13_6:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2014
	brk	#0xc471
Ltmp2014:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh1034, Lloh1035
	.loh AdrpLdr	Lloh1042, Lloh1043
	.loh AdrpLdr	Lloh1040, Lloh1041
	.loh AdrpLdr	Lloh1038, Lloh1039
	.loh AdrpAdrp	Lloh1036, Lloh1038
	.loh AdrpLdr	Lloh1036, Lloh1037
	.loh AdrpLdr	Lloh1044, Lloh1045
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ti_error_result
_ti_error_result:                       ; @ti_error_result
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #144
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
	mov	x20, x1
	mov	x19, x0
Lloh1046:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1047:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1048:
	ldr	x8, [x8]
	stur	x8, [x29, #-40]
Lloh1049:
	adrp	x8, l__unnamed_cfstring_.11@PAGE
Lloh1050:
	add	x8, x8, l__unnamed_cfstring_.11@PAGEOFF
Lloh1051:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1052:
	ldr	x9, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1053:
	adrp	x10, l__unnamed_cfstring_.111@PAGE
Lloh1054:
	add	x10, x10, l__unnamed_cfstring_.111@PAGEOFF
	stp	x8, x10, [sp, #8]
Lloh1055:
	adrp	x8, l__unnamed_cfstring_.114@PAGE
Lloh1056:
	add	x8, x8, l__unnamed_cfstring_.114@PAGEOFF
	stp	x9, x8, [sp, #48]
Lloh1057:
	adrp	x8, l__unnamed_cfstring_.120@PAGE
Lloh1058:
	add	x8, x8, l__unnamed_cfstring_.120@PAGEOFF
Lloh1059:
	adrp	x9, ___NSDictionary0__struct@GOTPAGE
Lloh1060:
	ldr	x9, [x9, ___NSDictionary0__struct@GOTPAGEOFF]
	cmp	x1, #0
	csel	x9, x9, x1, eq
Lloh1061:
	adrp	x10, l__unnamed_cfstring_.14@PAGE
Lloh1062:
	add	x10, x10, l__unnamed_cfstring_.14@PAGEOFF
	stp	x8, x10, [sp, #24]
	cmp	x0, #0
	csel	x8, x10, x0, eq
	stp	x9, x8, [sp, #64]
Lloh1063:
	adrp	x8, l__unnamed_cfstring_.96@PAGE
Lloh1064:
	add	x8, x8, l__unnamed_cfstring_.96@PAGEOFF
Lloh1065:
	adrp	x9, l__unnamed_cfstring_.93@PAGE
Lloh1066:
	add	x9, x9, l__unnamed_cfstring_.93@PAGEOFF
	str	x8, [sp, #40]
	str	x9, [sp, #80]
Lloh1067:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
Lloh1068:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
Lloh1069:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.48@PAGE
Lloh1070:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.48@PAGEOFF]
	mov	x0, x1
	bl	_objc_retain
	mov	x0, x19
	bl	_objc_retain
	add	x2, sp, #48
	add	x3, sp, #8
	mov	x0, x21
	mov	x1, x22
	mov	w4, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-40]
Lloh1071:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1072:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1073:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB14_2
; %bb.1:
	mov	x0, x21
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	add	sp, sp, #144
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2015
	brk	#0xc471
Ltmp2015:
	b	_objc_autoreleaseReturnValue
LBB14_2:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh1071, Lloh1072, Lloh1073
	.loh AdrpLdr	Lloh1069, Lloh1070
	.loh AdrpAdrp	Lloh1067, Lloh1069
	.loh AdrpLdr	Lloh1067, Lloh1068
	.loh AdrpAdd	Lloh1065, Lloh1066
	.loh AdrpAdd	Lloh1063, Lloh1064
	.loh AdrpAdd	Lloh1061, Lloh1062
	.loh AdrpLdrGot	Lloh1059, Lloh1060
	.loh AdrpAdd	Lloh1057, Lloh1058
	.loh AdrpAdd	Lloh1055, Lloh1056
	.loh AdrpAdd	Lloh1053, Lloh1054
	.loh AdrpLdrGot	Lloh1051, Lloh1052
	.loh AdrpAdd	Lloh1049, Lloh1050
	.loh AdrpLdrGotLdr	Lloh1046, Lloh1047, Lloh1048
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ti_input_error_coords
_ti_input_error_coords:                 ; @ti_input_error_coords
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #144
	stp	d9, d8, [sp, #64]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -72
	.cfi_offset b9, -80
	mov.16b	v8, v1
Lloh1074:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1075:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1076:
	ldr	x8, [x8]
	str	x8, [sp, #56]
Lloh1077:
	adrp	x8, l__unnamed_cfstring_.705@PAGE
Lloh1078:
	add	x8, x8, l__unnamed_cfstring_.705@PAGEOFF
Lloh1079:
	adrp	x9, l__unnamed_cfstring_.646@PAGE
Lloh1080:
	add	x9, x9, l__unnamed_cfstring_.646@PAGEOFF
	str	x8, [sp, #40]
	str	x9, [sp, #8]
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh1081:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh1082:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh1083:
	adrp	x8, l__unnamed_cfstring_.649@PAGE
Lloh1084:
	add	x8, x8, l__unnamed_cfstring_.649@PAGEOFF
	stp	x8, x0, [sp, #16]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mov	x1, x19
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #32]
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
Lloh1085:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.48@PAGE
Lloh1086:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.48@PAGEOFF]
	add	x2, sp, #24
	add	x3, sp, #8
	mov	x1, x19
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #48]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
	add	x2, sp, #48
	add	x3, sp, #40
	mov	x1, x19
	mov	w4, #1                          ; =0x1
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
	ldr	x8, [sp, #56]
Lloh1087:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1088:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1089:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB15_2
; %bb.1:
	mov	x0, x19
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #64]               ; 16-byte Folded Reload
	add	sp, sp, #144
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2016
	brk	#0xc471
Ltmp2016:
	b	_objc_autoreleaseReturnValue
LBB15_2:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh1087, Lloh1088, Lloh1089
	.loh AdrpLdr	Lloh1085, Lloh1086
	.loh AdrpAdd	Lloh1083, Lloh1084
	.loh AdrpLdr	Lloh1081, Lloh1082
	.loh AdrpAdd	Lloh1079, Lloh1080
	.loh AdrpAdd	Lloh1077, Lloh1078
	.loh AdrpLdrGotLdr	Lloh1074, Lloh1075, Lloh1076
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function ti_phase_impl
lCPI16_0:
	.quad	0x3fa47ae147ae147b              ; double 0.040000000000000001
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_ti_phase_impl:                         ; @ti_phase_impl
Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception10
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
	sub	sp, sp, #1136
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
	mov	x22, x4
	mov	x19, x3
	mov	x24, x2
	mov.16b	v8, v1
	mov.16b	v9, v0
	str	w0, [sp, #296]                  ; 4-byte Folded Spill
Lloh1090:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1091:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1092:
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
	str	x1, [sp, #312]                  ; 8-byte Folded Spill
	mov	x0, x1
	bl	_objc_retain
	str	x19, [sp, #304]                 ; 8-byte Folded Spill
	mov	x0, x19
	bl	_objc_retain
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB16_3
; %bb.1:
Lloh1093:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1094:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1095:
	ldr	w8, [x8]
Lloh1096:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1097:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1098:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB16_9
; %bb.2:
Lloh1099:
	adrp	x0, l__unnamed_cfstring_.230@PAGE
Lloh1100:
	add	x0, x0, l__unnamed_cfstring_.230@PAGEOFF
	b	LBB16_4
LBB16_3:
Lloh1101:
	adrp	x0, l__unnamed_cfstring_.219@PAGE
Lloh1102:
	add	x0, x0, l__unnamed_cfstring_.219@PAGEOFF
LBB16_4:
	mov	x1, #0                          ; =0x0
	bl	_ti_error_result
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
LBB16_5:
Ltmp1355:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1356:
; %bb.6:
Ltmp1357:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1358:
; %bb.7:
	ldur	x8, [x29, #-144]
Lloh1103:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1104:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1105:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB16_419
; %bb.8:
	mov	x0, x27
	add	sp, sp, #1136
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
	tbz	x16, #62, Ltmp2017
	brk	#0xc471
Ltmp2017:
	b	_objc_autoreleaseReturnValue
LBB16_9:
	mov	x0, x24
	bl	_ti_finger_valid
	cbz	w0, LBB16_14
; %bb.10:
	ldr	x23, [sp, #312]                 ; 8-byte Folded Reload
	mov	x0, x23
	bl	_ti_trim_lower
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh1106:
	adrp	x8, l__unnamed_cfstring_.99@PAGE
Lloh1107:
	add	x8, x8, l__unnamed_cfstring_.99@PAGEOFF
	cmp	x0, #0
	csel	x21, x8, x0, eq
	mov	x0, x21
	bl	_objc_retain
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	_objc_retainAutorelease
Lloh1108:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.224@PAGE
Lloh1109:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.224@PAGEOFF]
	str	x21, [sp, #264]                 ; 8-byte Folded Spill
	mov	x1, x20
	bl	_objc_msgSend
	bl	_ti_space_from_string
	tbnz	w0, #31, LBB16_15
; %bb.11:
	mov	x21, x0
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_ti_trim_lower
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh1110:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.261@PAGE
Lloh1111:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.261@PAGEOFF]
	str	x1, [sp, #288]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	str	x19, [sp, #240]                 ; 8-byte Folded Spill
	cbz	x0, LBB16_13
; %bb.12:
Lloh1112:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.713@PAGE
Lloh1113:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.713@PAGEOFF]
Lloh1114:
	adrp	x2, l__unnamed_cfstring_.105@PAGE
Lloh1115:
	add	x2, x2, l__unnamed_cfstring_.105@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
	tbz	w0, #0, LBB16_16
LBB16_13:
	mov	w23, #-1                        ; =0xffffffff
	b	LBB16_17
LBB16_14:
Lloh1116:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1117:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Lloh1118:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.131@PAGE
Lloh1119:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.131@PAGEOFF]
	mov	w8, #7                          ; =0x7
	str	x8, [sp]
Lloh1120:
	adrp	x2, l__unnamed_cfstring_.708@PAGE
Lloh1121:
	add	x2, x2, l__unnamed_cfstring_.708@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov.16b	v0, v9
	mov.16b	v1, v8
	bl	_ti_input_error_coords
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	_ti_error_result
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	b	LBB16_5
LBB16_15:
Lloh1122:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1123:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Lloh1124:
	adrp	x8, l__unnamed_cfstring_.114@PAGE
Lloh1125:
	add	x8, x8, l__unnamed_cfstring_.114@PAGEOFF
	cmp	x23, #0
	csel	x8, x8, x23, eq
Lloh1126:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.131@PAGE
Lloh1127:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.131@PAGEOFF]
	str	x8, [sp]
Lloh1128:
	adrp	x2, l__unnamed_cfstring_.711@PAGE
Lloh1129:
	add	x2, x2, l__unnamed_cfstring_.711@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov.16b	v0, v9
	mov.16b	v1, v8
	bl	_ti_input_error_coords
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	_ti_error_result
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	b	LBB16_392
LBB16_16:
	mov	x0, x19
	bl	_objc_retainAutorelease
	mov	x1, x20
	bl	_objc_msgSend
	bl	_ti_api_from_string
	mov	x23, x0
	tbnz	w0, #31, LBB16_30
LBB16_17:
Ltmp804:
	bl	_ti_refresh_geometry
Ltmp805:
; %bb.18:
	tbnz	w0, #31, LBB16_28
; %bb.19:
Ltmp806:
Lloh1130:
	adrp	x0, _gLock@PAGE
Lloh1131:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp807:
; %bb.20:
Lloh1132:
	adrp	x8, _gState@PAGE
Lloh1133:
	add	x8, x8, _gState@PAGEOFF
	ldp	d10, d11, [x8]
	ldr	w20, [x8, #16]
Ltmp808:
Lloh1134:
	adrp	x0, _gLock@PAGE
Lloh1135:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp809:
; %bb.21:
	ldr	w8, [sp, #296]                  ; 4-byte Folded Reload
	cmp	w8, #3
	b.ne	LBB16_36
; %bb.22:
	cbz	w22, LBB16_36
; %bb.23:
	fmov	x8, d9
	and	x9, x8, #0x7fffffffffffffff
	fmov	x8, d8
	and	x8, x8, #0x7fffffffffffffff
	mov	x10, #9218868437227405311       ; =0x7fefffffffffffff
	cmp	x8, x10
	cset	w8, gt
	cmp	x9, x10
	b.gt	LBB16_25
; %bb.24:
	cbz	w8, LBB16_36
LBB16_25:
Ltmp811:
Lloh1136:
	adrp	x0, _gLock@PAGE
Lloh1137:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp812:
; %bb.26:
Lloh1138:
	adrp	x8, _gState@PAGE+232
Lloh1139:
	add	x8, x8, _gState@PAGEOFF+232
	ldr	w19, [x8, w24, sxtw #2]
	cbz	w19, LBB16_31
; %bb.27:
Lloh1140:
	adrp	x8, _gState@PAGE+104
Lloh1141:
	add	x8, x8, _gState@PAGEOFF+104
	ldr	d9, [x8, w24, sxtw #3]
	add	x8, x8, #64
	ldr	d8, [x8, w24, sxtw #3]
	b	LBB16_32
LBB16_28:
Ltmp1333:
Lloh1142:
	adrp	x0, l__unnamed_cfstring_.719@PAGE
Lloh1143:
	add	x0, x0, l__unnamed_cfstring_.719@PAGEOFF
	mov	x1, #0                          ; =0x0
	bl	_ti_error_result
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1334:
; %bb.29:
	mov	x27, x0
	b	LBB16_391
LBB16_30:
Lloh1144:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1145:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Lloh1146:
	adrp	x8, l__unnamed_cfstring_.114@PAGE
Lloh1147:
	add	x8, x8, l__unnamed_cfstring_.114@PAGEOFF
	ldr	x9, [sp, #304]                  ; 8-byte Folded Reload
	cmp	x9, #0
	csel	x8, x8, x9, eq
Lloh1148:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.131@PAGE
Lloh1149:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.131@PAGEOFF]
	str	x8, [sp]
Lloh1150:
	adrp	x2, l__unnamed_cfstring_.716@PAGE
Lloh1151:
	add	x2, x2, l__unnamed_cfstring_.716@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov.16b	v0, v9
	mov.16b	v1, v8
	bl	_ti_input_error_coords
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	_ti_error_result
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	b	LBB16_391
LBB16_31:
	movi.2d	v8, #0000000000000000
	movi.2d	v9, #0000000000000000
LBB16_32:
Ltmp813:
Lloh1152:
	adrp	x0, _gLock@PAGE
Lloh1153:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp814:
; %bb.33:
	cbnz	w19, LBB16_36
; %bb.34:
	str	xzr, [sp, #976]
	str	xzr, [sp, #832]
Ltmp816:
	add	x1, sp, #976
	add	x2, sp, #832
	mov	x0, x20
	mov.16b	v0, v10
	mov.16b	v1, v11
	bl	_ti_logical_size
Ltmp817:
; %bb.35:
	ldr	d0, [sp, #976]
	fmov	d1, #0.50000000
	fmul	d9, d0, d1
	ldr	d0, [sp, #832]
	fmul	d8, d0, d1
LBB16_36:
Ltmp819:
	add	x2, sp, #400
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov	x0, x21
	mov	x1, x20
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_ti_convert_point
Ltmp820:
; %bb.37:
	cbz	w0, LBB16_43
; %bb.38:
Lloh1154:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1155:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Ltmp821:
	bl	_ti_error_string
Ltmp822:
; %bb.39:
Lloh1156:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.131@PAGE
Lloh1157:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.131@PAGEOFF]
Ltmp823:
	str	x0, [sp]
Lloh1158:
	adrp	x2, l__unnamed_cfstring_.722@PAGE
Lloh1159:
	add	x2, x2, l__unnamed_cfstring_.722@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
Ltmp824:
; %bb.40:
Ltmp825:
	mov.16b	v0, v9
	mov.16b	v1, v8
	bl	_ti_input_error_coords
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp826:
; %bb.41:
Ltmp827:
	mov	x19, x0
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_ti_error_result
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp828:
; %bb.42:
	mov	x27, x0
	b	LBB16_389
LBB16_43:
	str	w23, [sp, #224]                 ; 4-byte Folded Spill
	str	x20, [sp, #128]                 ; 8-byte Folded Spill
	str	x24, [sp, #200]                 ; 8-byte Folded Spill
	str	xzr, [sp, #392]
Ltmp830:
	add	x0, sp, #392
	bl	_ti_effective_sender_id
	str	x0, [sp, #184]                  ; 8-byte Folded Spill
Ltmp831:
; %bb.44:
	ldr	x21, [sp, #392]
	mov	x0, x21
	bl	_objc_retain
Lloh1160:
	adrp	x20, l__unnamed_cfstring_.646@PAGE
Lloh1161:
	add	x20, x20, l__unnamed_cfstring_.646@PAGEOFF
	str	x20, [sp, #832]
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
	ldr	x19, [x25, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	ldr	d10, [sp, #464]
Lloh1162:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh1163:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
	str	x21, [sp, #216]                 ; 8-byte Folded Spill
	mov	x0, x21
	bl	_objc_retain
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_retain
Ltmp833:
	mov	x0, x19
	mov	x1, x27
	mov.16b	v0, v10
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
Ltmp834:
; %bb.45:
	ldr	x8, [sp, #280]                  ; 8-byte Folded Reload
	str	x8, [sp, #976]
Lloh1164:
	adrp	x19, l__unnamed_cfstring_.649@PAGE
Lloh1165:
	add	x19, x19, l__unnamed_cfstring_.649@PAGEOFF
	str	x19, [sp, #840]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	ldr	d0, [sp, #472]
Ltmp835:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]                  ; 8-byte Folded Spill
Ltmp836:
; %bb.46:
	ldr	x8, [sp, #256]                  ; 8-byte Folded Reload
	str	x8, [sp, #984]
Lloh1166:
	adrp	x8, l__unnamed_cfstring_.767@PAGE
Lloh1167:
	add	x8, x8, l__unnamed_cfstring_.767@PAGEOFF
	str	x8, [sp, #848]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	ldr	d0, [sp, #464]
Ltmp837:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]                  ; 8-byte Folded Spill
Ltmp838:
; %bb.47:
	ldr	x8, [sp, #208]                  ; 8-byte Folded Reload
	str	x8, [sp, #992]
Lloh1168:
	adrp	x8, l__unnamed_cfstring_.770@PAGE
Lloh1169:
	add	x8, x8, l__unnamed_cfstring_.770@PAGEOFF
	str	x8, [sp, #856]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	ldr	d0, [sp, #472]
Ltmp839:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]                  ; 8-byte Folded Spill
Ltmp840:
; %bb.48:
Lloh1170:
	adrp	x8, l__unnamed_cfstring_.773@PAGE
Lloh1171:
	add	x8, x8, l__unnamed_cfstring_.773@PAGEOFF
Lloh1172:
	adrp	x9, l__unnamed_cfstring_.776@PAGE
Lloh1173:
	add	x9, x9, l__unnamed_cfstring_.776@PAGEOFF
	ldr	x10, [sp, #192]                 ; 8-byte Folded Reload
	str	x10, [sp, #1000]
	str	x9, [sp, #1008]
Lloh1174:
	adrp	x9, l__unnamed_cfstring_.685@PAGE
Lloh1175:
	add	x9, x9, l__unnamed_cfstring_.685@PAGEOFF
	str	x8, [sp, #864]
	str	x9, [sp, #872]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	ldr	d0, [sp, #432]
Ltmp841:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]                  ; 8-byte Folded Spill
Ltmp842:
; %bb.49:
	ldr	x8, [sp, #168]                  ; 8-byte Folded Reload
	str	x8, [sp, #1016]
Lloh1176:
	adrp	x8, l__unnamed_cfstring_.688@PAGE
Lloh1177:
	add	x8, x8, l__unnamed_cfstring_.688@PAGEOFF
	str	x8, [sp, #880]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	ldr	d0, [sp, #440]
Ltmp843:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]                  ; 8-byte Folded Spill
Ltmp844:
; %bb.50:
	ldr	x8, [sp, #160]                  ; 8-byte Folded Reload
	str	x8, [sp, #1024]
Lloh1178:
	adrp	x8, l__unnamed_cfstring_.155@PAGE
Lloh1179:
	add	x8, x8, l__unnamed_cfstring_.155@PAGEOFF
	str	x8, [sp, #888]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	ldr	d0, [sp, #448]
Ltmp845:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]                  ; 8-byte Folded Spill
Ltmp846:
; %bb.51:
	ldr	x8, [sp, #152]                  ; 8-byte Folded Reload
	str	x8, [sp, #1032]
Lloh1180:
	adrp	x8, l__unnamed_cfstring_.158@PAGE
Lloh1181:
	add	x8, x8, l__unnamed_cfstring_.158@PAGEOFF
	str	x8, [sp, #896]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	ldr	d0, [sp, #456]
Ltmp847:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
Ltmp848:
; %bb.52:
	ldr	x8, [sp, #144]                  ; 8-byte Folded Reload
	str	x8, [sp, #1040]
Lloh1182:
	adrp	x8, l__unnamed_cfstring_.40@PAGE
Lloh1183:
	add	x8, x8, l__unnamed_cfstring_.40@PAGEOFF
	str	x8, [sp, #904]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	ldr	d0, [sp, #400]
Ltmp849:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]                  ; 8-byte Folded Spill
Ltmp850:
; %bb.53:
	ldr	x8, [sp, #136]                  ; 8-byte Folded Reload
	str	x8, [sp, #1048]
Lloh1184:
	adrp	x8, l__unnamed_cfstring_.45@PAGE
Lloh1185:
	add	x8, x8, l__unnamed_cfstring_.45@PAGEOFF
	str	x8, [sp, #912]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	ldr	d0, [sp, #408]
Ltmp851:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp852:
; %bb.54:
	mov	x28, x0
	str	x0, [sp, #1056]
Lloh1186:
	adrp	x8, l__unnamed_cfstring_.161@PAGE
Lloh1187:
	add	x8, x8, l__unnamed_cfstring_.161@PAGEOFF
	str	x8, [sp, #920]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	ldr	d0, [sp, #416]
Ltmp853:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp854:
; %bb.55:
	mov	x22, x0
	str	x0, [sp, #1064]
Lloh1188:
	adrp	x8, l__unnamed_cfstring_.164@PAGE
Lloh1189:
	add	x8, x8, l__unnamed_cfstring_.164@PAGEOFF
	str	x8, [sp, #928]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	ldr	d0, [sp, #424]
Ltmp855:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp856:
; %bb.56:
	mov	x21, x0
Lloh1190:
	adrp	x8, l__unnamed_cfstring_.149@PAGE
Lloh1191:
	add	x8, x8, l__unnamed_cfstring_.149@PAGEOFF
	str	x0, [sp, #1072]
	str	x8, [sp, #936]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	ldr	w2, [sp, #480]
Lloh1192:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh1193:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
Ltmp857:
	str	x1, [sp, #248]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp858:
; %bb.57:
	mov	x23, x0
Lloh1194:
	adrp	x8, l__unnamed_cfstring_.334@PAGE
Lloh1195:
	add	x8, x8, l__unnamed_cfstring_.334@PAGEOFF
	str	x0, [sp, #1080]
	ldr	x9, [sp, #264]                  ; 8-byte Folded Reload
	str	x9, [sp, #1088]
Lloh1196:
	adrp	x9, l__unnamed_cfstring_.705@PAGE
Lloh1197:
	add	x9, x9, l__unnamed_cfstring_.705@PAGEOFF
	str	x8, [sp, #944]
	str	x9, [sp, #952]
	str	x20, [sp, #800]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp859:
	mov	x1, x27
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp860:
; %bb.58:
	mov	x24, x0
	str	x0, [sp, #816]
	str	x19, [sp, #808]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp861:
	mov	x1, x27
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp862:
; %bb.59:
	mov	x25, x0
	str	x0, [sp, #824]
Lloh1198:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
Lloh1199:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
Lloh1200:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.48@PAGE
Lloh1201:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.48@PAGEOFF]
Ltmp863:
	add	x2, sp, #816
	add	x3, sp, #800
	str	x1, [sp, #232]                  ; 8-byte Folded Spill
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp864:
; %bb.60:
	mov	x26, x0
Lloh1202:
	adrp	x8, l__unnamed_cfstring_.134@PAGE
Lloh1203:
	add	x8, x8, l__unnamed_cfstring_.134@PAGEOFF
	str	x0, [sp, #1096]
	str	x8, [sp, #960]
Lloh1204:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1205:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Lloh1206:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.131@PAGE
Lloh1207:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.131@PAGEOFF]
Ltmp865:
	ldr	x8, [sp, #184]                  ; 8-byte Folded Reload
	str	x8, [sp]
Lloh1208:
	adrp	x2, l__unnamed_cfstring_.129@PAGE
Lloh1209:
	add	x2, x2, l__unnamed_cfstring_.129@PAGEOFF
	str	x1, [sp, #272]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp866:
; %bb.61:
	mov	x27, x0
Lloh1210:
	adrp	x8, l__unnamed_cfstring_.137@PAGE
Lloh1211:
	add	x8, x8, l__unnamed_cfstring_.137@PAGEOFF
Lloh1212:
	adrp	x9, l__unnamed_cfstring_.114@PAGE
Lloh1213:
	add	x9, x9, l__unnamed_cfstring_.114@PAGEOFF
	str	x8, [sp, #968]
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
	cmp	x8, #0
	csel	x8, x9, x8, eq
	str	x0, [sp, #1104]
	str	x8, [sp, #1112]
Lloh1214:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
Lloh1215:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
Ltmp867:
	add	x2, sp, #976
	add	x3, sp, #832
	ldr	x1, [sp, #232]                  ; 8-byte Folded Reload
	mov	w4, #18                         ; =0x12
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]                  ; 8-byte Folded Spill
Ltmp868:
; %bb.62:
Ltmp870:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp871:
; %bb.63:
Ltmp872:
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp873:
; %bb.64:
Ltmp874:
	mov	x0, x27
	bl	_objc_release
Ltmp875:
; %bb.65:
Ltmp876:
	mov	x0, x26
	bl	_objc_release
Ltmp877:
; %bb.66:
Ltmp878:
	mov	x0, x25
	bl	_objc_release
Ltmp879:
; %bb.67:
Ltmp880:
	mov	x0, x24
	bl	_objc_release
Ltmp881:
; %bb.68:
Ltmp882:
	mov	x0, x23
	bl	_objc_release
Ltmp883:
; %bb.69:
Ltmp884:
	mov	x0, x21
	bl	_objc_release
Ltmp885:
; %bb.70:
Ltmp886:
	mov	x0, x22
	bl	_objc_release
Ltmp887:
; %bb.71:
Ltmp888:
	mov	x0, x28
	bl	_objc_release
Ltmp889:
; %bb.72:
Ltmp890:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp891:
; %bb.73:
Ltmp892:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp893:
; %bb.74:
Ltmp894:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp895:
; %bb.75:
Ltmp896:
	ldr	x0, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp897:
; %bb.76:
Ltmp898:
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp899:
; %bb.77:
Ltmp900:
	ldr	x0, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp901:
; %bb.78:
Ltmp902:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp903:
; %bb.79:
Ltmp904:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp905:
; %bb.80:
Ltmp906:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp907:
; %bb.81:
	ldr	w8, [sp, #224]                  ; 4-byte Folded Reload
	tbnz	w8, #31, LBB16_83
; %bb.82:
	str	w8, [sp, #976]
	mov	w19, #1                         ; =0x1
	ldr	x20, [sp, #200]                 ; 8-byte Folded Reload
	b	LBB16_89
LBB16_83:
Lloh1216:
	adrp	x8, _gLastGoodApi@PAGE
Lloh1217:
	ldr	w8, [x8, _gLastGoodApi@PAGEOFF]
Lloh1218:
	adrp	x9, l___const.ti_phase_impl.order@PAGE
Lloh1219:
	add	x9, x9, l___const.ti_phase_impl.order@PAGEOFF
	cmp	w8, #4
	ldr	x20, [sp, #200]                 ; 8-byte Folded Reload
	b.hs	LBB16_88
; %bb.84:
	mov	x10, #0                         ; =0x0
	str	w8, [sp, #976]
	mov	w19, #1                         ; =0x1
	add	x11, sp, #976
LBB16_85:                               ; =>This Inner Loop Header: Depth=1
	add	x12, x9, x10
	ldr	w12, [x12]
	cmp	w12, w8
	b.eq	LBB16_87
; %bb.86:                               ;   in Loop: Header=BB16_85 Depth=1
	str	w12, [x11, w19, sxtw #2]
	add	w19, w19, #1
LBB16_87:                               ;   in Loop: Header=BB16_85 Depth=1
	add	x10, x10, #4
	cmp	x10, #16
	b.ne	LBB16_85
	b	LBB16_89
LBB16_88:
	ldr	q0, [x9]
	str	q0, [sp, #976]
	mov	w19, #4                         ; =0x4
LBB16_89:
Lloh1220:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1221:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1222:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1223:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp908:
	str	x1, [sp, #104]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
Ltmp909:
; %bb.90:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.58@PAGE
	cmp	w19, #1
	b.lt	LBB16_286
; %bb.91:
	str	xzr, [sp, #256]                 ; 8-byte Folded Spill
Lloh1224:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh1225:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
	str	x8, [sp, #208]                  ; 8-byte Folded Spill
Lloh1226:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.784@PAGE
Lloh1227:
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.784@PAGEOFF]
Lloh1228:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.789@PAGE
Lloh1229:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.789@PAGEOFF]
	stp	x8, x10, [sp, #160]             ; 16-byte Folded Spill
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.58@PAGEOFF]
	str	x8, [sp, #192]                  ; 8-byte Folded Spill
	mov	w27, w19
	add	x25, sp, #976
Lloh1230:
	adrp	x8, lCPI16_0@PAGE
Lloh1231:
	ldr	d10, [x8, lCPI16_0@PAGEOFF]
LBB16_92:                               ; =>This Inner Loop Header: Depth=1
	mov	w28, #0                         ; =0x0
	ldr	w8, [x25], #4
	cmp	w8, #1
	b.gt	LBB16_107
; %bb.93:                               ;   in Loop: Header=BB16_92 Depth=1
	cbz	w8, LBB16_118
; %bb.94:                               ;   in Loop: Header=BB16_92 Depth=1
Lloh1232:
	adrp	x23, l__unnamed_cfstring_.779@PAGE
Lloh1233:
	add	x23, x23, l__unnamed_cfstring_.779@PAGEOFF
	mov	x26, x8
	cmp	w8, #1
	b.ne	LBB16_227
; %bb.95:                               ;   in Loop: Header=BB16_92 Depth=1
Ltmp966:
	add	x0, sp, #510
	bl	_ti_sb_client
Ltmp967:
; %bb.96:                               ;   in Loop: Header=BB16_92 Depth=1
	mov	w28, #0                         ; =0x0
	ldrb	w8, [sp, #510]
	cmp	w8, #1
	b.ne	LBB16_153
; %bb.97:                               ;   in Loop: Header=BB16_92 Depth=1
	mov	x21, x0
Lloh1234:
	adrp	x23, l__unnamed_cfstring_.792@PAGE
Lloh1235:
	add	x23, x23, l__unnamed_cfstring_.792@PAGEOFF
	cbz	x0, LBB16_227
; %bb.98:                               ;   in Loop: Header=BB16_92 Depth=1
Ltmp968:
Lloh1236:
	adrp	x0, l_.str.460@PAGE
Lloh1237:
	add	x0, x0, l_.str.460@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_ti_sb_sym
Ltmp969:
; %bb.99:                               ;   in Loop: Header=BB16_92 Depth=1
	mov	x24, x0
	cbz	x0, LBB16_202
; %bb.100:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp970:
Lloh1238:
	adrp	x0, l_.str.471@PAGE
Lloh1239:
	add	x0, x0, l_.str.471@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_ti_sb_sym
Ltmp971:
; %bb.101:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x23, x0
	str	xzr, [sp, #800]
Ltmp972:
	add	x1, sp, #400
	add	x4, sp, #800
	ldr	w0, [sp, #296]                  ; 4-byte Folded Reload
	ldr	x2, [sp, #200]                  ; 8-byte Folded Reload
                                        ; kill: def $w2 killed $w2 killed $x2
	ldr	x3, [sp, #184]                  ; 8-byte Folded Reload
	bl	_ti_sb_build_event
Ltmp973:
; %bb.102:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x20, x0
	ldr	x22, [sp, #800]
	mov	x0, x22
	bl	_objc_retain
	cbz	x20, LBB16_203
; %bb.103:                              ;   in Loop: Header=BB16_92 Depth=1
	strb	wzr, [sp, #509]
Ltmp974:
	add	x5, sp, #509
	mov	x0, x24
	mov	x1, x21
	mov	x2, x20
	mov	x3, #0                          ; =0x0
	mov	w4, #2                          ; =0x2
	bl	_ti_sb_call
Ltmp975:
; %bb.104:                              ;   in Loop: Header=BB16_92 Depth=1
	cbz	x23, LBB16_106
; %bb.105:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp976:
	mov	x0, x23
	mov	x1, x20
	mov	x2, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	mov	w4, #1                          ; =0x1
	mov	x5, #0                          ; =0x0
	bl	_ti_sb_call
Ltmp977:
LBB16_106:                              ;   in Loop: Header=BB16_92 Depth=1
	ldrb	w28, [sp, #509]
	cmp	w28, #0
Lloh1240:
	adrp	x8, l__unnamed_cfstring_.810@PAGE
Lloh1241:
	add	x8, x8, l__unnamed_cfstring_.810@PAGEOFF
	csel	x23, xzr, x8, ne
	b	LBB16_205
LBB16_107:                              ;   in Loop: Header=BB16_92 Depth=1
	cmp	w8, #2
	b.eq	LBB16_139
; %bb.108:                              ;   in Loop: Header=BB16_92 Depth=1
Lloh1242:
	adrp	x23, l__unnamed_cfstring_.779@PAGE
Lloh1243:
	add	x23, x23, l__unnamed_cfstring_.779@PAGEOFF
	mov	x26, x8
	cmp	w8, #3
	b.ne	LBB16_227
; %bb.109:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp911:
Lloh1244:
	adrp	x0, l_.str.475@PAGE
Lloh1245:
	add	x0, x0, l_.str.475@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_ti_sb_sym
Ltmp912:
; %bb.110:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x20, x0
	cbz	x0, LBB16_151
; %bb.111:                              ;   in Loop: Header=BB16_92 Depth=1
	str	xzr, [sp, #832]
Ltmp913:
	add	x1, sp, #400
	add	x4, sp, #832
	ldr	w0, [sp, #296]                  ; 4-byte Folded Reload
	ldr	x2, [sp, #200]                  ; 8-byte Folded Reload
                                        ; kill: def $w2 killed $w2 killed $x2
	ldr	x3, [sp, #184]                  ; 8-byte Folded Reload
	bl	_ti_sb_build_event
Ltmp914:
; %bb.112:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x22, x0
	ldr	x21, [sp, #832]
	mov	x0, x21
	bl	_objc_retain
	cbz	x22, LBB16_154
; %bb.113:                              ;   in Loop: Header=BB16_92 Depth=1
	strb	wzr, [sp, #511]
Ltmp915:
	add	x5, sp, #511
	mov	x0, x20
	mov	x1, x22
	mov	x2, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	mov	w4, #1                          ; =0x1
	bl	_ti_sb_call
Ltmp916:
; %bb.114:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp917:
Lloh1246:
	adrp	x0, l_.str.471@PAGE
Lloh1247:
	add	x0, x0, l_.str.471@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_ti_sb_sym
Ltmp918:
; %bb.115:                              ;   in Loop: Header=BB16_92 Depth=1
	cbz	x0, LBB16_117
; %bb.116:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp919:
	mov	x1, x22
	mov	x2, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	mov	w4, #1                          ; =0x1
	mov	x5, #0                          ; =0x0
	bl	_ti_sb_call
Ltmp920:
LBB16_117:                              ;   in Loop: Header=BB16_92 Depth=1
	ldrb	w28, [sp, #511]
	cmp	w28, #0
Lloh1248:
	adrp	x8, l__unnamed_cfstring_.868@PAGE
Lloh1249:
	add	x8, x8, l__unnamed_cfstring_.868@PAGEOFF
	csel	x23, xzr, x8, ne
	b	LBB16_156
LBB16_118:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x26, x8
Lloh1250:
	adrp	x8, _gLocalHID@PAGE+4
Lloh1251:
	ldr	w8, [x8, _gLocalHID@PAGEOFF+4]
	cbz	w8, LBB16_150
; %bb.119:                              ;   in Loop: Header=BB16_92 Depth=1
Lloh1252:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1253:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp982:
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp983:
; %bb.120:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp984:
	mov	x24, x0
Lloh1254:
	adrp	x0, l_.str.459@PAGE
Lloh1255:
	add	x0, x0, l_.str.459@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_ti_sb_sym
Ltmp985:
; %bb.121:                              ;   in Loop: Header=BB16_92 Depth=1
	cbnz	x0, LBB16_123
; %bb.122:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp986:
	mov	x0, x24
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
Lloh1256:
	adrp	x2, l__unnamed_cfstring_.512@PAGE
Lloh1257:
	add	x2, x2, l__unnamed_cfstring_.512@PAGEOFF
	bl	_objc_msgSend
Ltmp987:
LBB16_123:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp988:
Lloh1258:
	adrp	x0, l_.str.460@PAGE
Lloh1259:
	add	x0, x0, l_.str.460@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_ti_sb_sym
Ltmp989:
; %bb.124:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x19, x0
	cbnz	x0, LBB16_126
; %bb.125:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp990:
	mov	x0, x24
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
Lloh1260:
	adrp	x2, l__unnamed_cfstring_.515@PAGE
Lloh1261:
	add	x2, x2, l__unnamed_cfstring_.515@PAGEOFF
	bl	_objc_msgSend
Ltmp991:
LBB16_126:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp992:
Lloh1262:
	adrp	x0, l_.str.461@PAGE
Lloh1263:
	add	x0, x0, l_.str.461@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_ti_sb_sym
Ltmp993:
; %bb.127:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x22, x0
	cbnz	x0, LBB16_129
; %bb.128:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp994:
	mov	x0, x24
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
Lloh1264:
	adrp	x2, l__unnamed_cfstring_.518@PAGE
Lloh1265:
	add	x2, x2, l__unnamed_cfstring_.518@PAGEOFF
	bl	_objc_msgSend
Ltmp995:
LBB16_129:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp996:
Lloh1266:
	adrp	x0, l_.str.462@PAGE
Lloh1267:
	add	x0, x0, l_.str.462@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_ti_sb_sym
Ltmp997:
; %bb.130:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x21, x0
	cbnz	x0, LBB16_132
; %bb.131:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp998:
	mov	x0, x24
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
Lloh1268:
	adrp	x2, l__unnamed_cfstring_.521@PAGE
Lloh1269:
	add	x2, x2, l__unnamed_cfstring_.521@PAGEOFF
	bl	_objc_msgSend
Ltmp999:
LBB16_132:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1000:
Lloh1270:
	adrp	x0, l_.str.471@PAGE
Lloh1271:
	add	x0, x0, l_.str.471@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_ti_sb_sym
Ltmp1001:
; %bb.133:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1002:
	mov	x20, x0
	mov	x0, x24
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1003:
; %bb.134:                              ;   in Loop: Header=BB16_92 Depth=1
	cbz	x0, LBB16_157
; %bb.135:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1004:
	mov	x0, x24
	bl	_ti_missing_symbols_message
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1005:
; %bb.136:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1006:
	mov	x19, x0
Lloh1272:
	adrp	x0, l__unnamed_cfstring_.787@PAGE
Lloh1273:
	add	x0, x0, l__unnamed_cfstring_.787@PAGEOFF
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1007:
; %bb.137:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1008:
	mov	x23, x0
	bl	_objc_autorelease
Ltmp1009:
; %bb.138:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1010:
	mov	x0, x19
	bl	_objc_release
Ltmp1011:
	b	LBB16_225
LBB16_139:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp925:
	mov	x26, x8
Lloh1274:
	adrp	x0, l_.str.486@PAGE
Lloh1275:
	add	x0, x0, l_.str.486@PAGEOFF
	bl	_ti_class_has_sel
Ltmp926:
; %bb.140:                              ;   in Loop: Header=BB16_92 Depth=1
	cbz	w0, LBB16_149
; %bb.141:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp927:
Lloh1276:
	adrp	x0, l_.str.481@PAGE
Lloh1277:
	add	x0, x0, l_.str.481@PAGEOFF
	bl	_rl_class
Ltmp928:
; %bb.142:                              ;   in Loop: Header=BB16_92 Depth=1
	cbz	x0, LBB16_152
; %bb.143:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp930:
Lloh1278:
	adrp	x1, l_.str.482@PAGE
Lloh1279:
	add	x1, x1, l_.str.482@PAGEOFF
	mov	w2, #0                          ; =0x0
	bl	_rl_m
Ltmp931:
; %bb.144:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x21, x0
	cbz	x0, LBB16_152
; %bb.145:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp932:
Lloh1280:
	adrp	x0, l_.str.486@PAGE
Lloh1281:
	add	x0, x0, l_.str.486@PAGEOFF
	bl	_rl_sel
Ltmp933:
; %bb.146:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp934:
	str	x0, [sp]
	mov	x0, x21
Lloh1282:
	adrp	x1, l_.str.853@PAGE
Lloh1283:
	add	x1, x1, l_.str.853@PAGEOFF
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp935:
; %bb.147:                              ;   in Loop: Header=BB16_92 Depth=1
	tbnz	w0, #0, LBB16_206
; %bb.148:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	w28, #0                         ; =0x0
Lloh1284:
	adrp	x23, l__unnamed_cfstring_.856@PAGE
Lloh1285:
	add	x23, x23, l__unnamed_cfstring_.856@PAGEOFF
	b	LBB16_227
LBB16_149:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	w28, #0                         ; =0x0
Lloh1286:
	adrp	x23, l__unnamed_cfstring_.849@PAGE
Lloh1287:
	add	x23, x23, l__unnamed_cfstring_.849@PAGEOFF
	b	LBB16_227
LBB16_150:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	w28, #0                         ; =0x0
Lloh1288:
	adrp	x23, l__unnamed_cfstring_.782@PAGE
Lloh1289:
	add	x23, x23, l__unnamed_cfstring_.782@PAGEOFF
	b	LBB16_227
LBB16_151:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	w28, #0                         ; =0x0
Lloh1290:
	adrp	x23, l__unnamed_cfstring_.865@PAGE
Lloh1291:
	add	x23, x23, l__unnamed_cfstring_.865@PAGEOFF
	b	LBB16_227
LBB16_152:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	w28, #0                         ; =0x0
Lloh1292:
	adrp	x23, l__unnamed_cfstring_.852@PAGE
Lloh1293:
	add	x23, x23, l__unnamed_cfstring_.852@PAGEOFF
	b	LBB16_227
LBB16_153:                              ;   in Loop: Header=BB16_92 Depth=1
Lloh1294:
	adrp	x23, l__unnamed_cfstring_.792@PAGE
Lloh1295:
	add	x23, x23, l__unnamed_cfstring_.792@PAGEOFF
	b	LBB16_227
LBB16_154:                              ;   in Loop: Header=BB16_92 Depth=1
	cmp	x21, #0
Lloh1296:
	adrp	x8, l__unnamed_cfstring_.837@PAGE
Lloh1297:
	add	x8, x8, l__unnamed_cfstring_.837@PAGEOFF
	csel	x23, x8, x21, eq
Ltmp921:
	mov	x0, x23
	bl	_objc_retainAutorelease
Ltmp922:
; %bb.155:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	w28, #0                         ; =0x0
LBB16_156:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp923:
	mov	x0, x21
	bl	_objc_release
Ltmp924:
	b	LBB16_227
LBB16_157:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1012:
	add	x0, sp, #508
	bl	_ti_sb_client
	str	x0, [sp, #152]                  ; 8-byte Folded Spill
Ltmp1013:
; %bb.158:                              ;   in Loop: Header=BB16_92 Depth=1
	stp	x21, x20, [sp, #136]            ; 16-byte Folded Spill
	str	x19, [sp, #120]                 ; 8-byte Folded Spill
	mov	w28, #0                         ; =0x0
	ldrb	w8, [sp, #508]
Lloh1298:
	adrp	x23, l__unnamed_cfstring_.792@PAGE
Lloh1299:
	add	x23, x23, l__unnamed_cfstring_.792@PAGEOFF
	cmp	w8, #1
	b.ne	LBB16_226
; %bb.159:                              ;   in Loop: Header=BB16_92 Depth=1
	ldr	x8, [sp, #152]                  ; 8-byte Folded Reload
	cbz	x8, LBB16_226
; %bb.160:                              ;   in Loop: Header=BB16_92 Depth=1
Lloh1300:
	adrp	x8, _gLocalHID@PAGE+4
Lloh1301:
	ldr	w8, [x8, _gLocalHID@PAGEOFF+4]
	cbz	w8, LBB16_213
; %bb.161:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1014:
	bl	_mach_absolute_time
Ltmp1015:
	str	x22, [sp, #112]                 ; 8-byte Folded Spill
; %bb.162:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x28, x0
Lloh1302:
	adrp	x8, _gLocalHID@PAGE+208
Lloh1303:
	ldr	x19, [x8, _gLocalHID@PAGEOFF+208]
Ltmp1016:
	ldr	w0, [sp, #296]                  ; 4-byte Folded Reload
	bl	_ti_hand_event_mask
Ltmp1017:
; %bb.163:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x21, x0
	ldp	d11, d12, [sp, #464]
Ltmp1018:
	ldr	w0, [sp, #296]                  ; 4-byte Folded Reload
	bl	_ti_hand_range
Ltmp1019:
; %bb.164:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1020:
	mov	x20, x0
	ldr	w0, [sp, #296]                  ; 4-byte Folded Reload
	bl	_ti_hand_touch
Ltmp1021:
; %bb.165:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1022:
	str	wzr, [sp, #4]
	strb	w0, [sp]
	movi.2d	v2, #0000000000000000
	movi.2d	v3, #0000000000000000
	movi.2d	v4, #0000000000000000
	and	w7, w20, #0xff
	mov	x0, #0                          ; =0x0
	mov	x1, x28
	mov	w2, #3                          ; =0x3
	mov	w3, #0                          ; =0x0
	mov	w4, #1                          ; =0x1
	mov	x5, x21
	mov	w6, #0                          ; =0x0
	mov.16b	v0, v11
	mov.16b	v1, v12
	blraaz	x19
Ltmp1023:
; %bb.166:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x21, x0
	cbz	x0, LBB16_216
; %bb.167:                              ;   in Loop: Header=BB16_92 Depth=1
Lloh1304:
	adrp	x8, _gLocalHID@PAGE+216
Lloh1305:
	ldr	x23, [x8, _gLocalHID@PAGEOFF+216]
Ltmp1025:
	ldr	w0, [sp, #296]                  ; 4-byte Folded Reload
	bl	_ti_finger_event_mask
Ltmp1026:
; %bb.168:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x20, x0
	ldp	d11, d12, [sp, #464]
Ltmp1027:
	ldr	w0, [sp, #296]                  ; 4-byte Folded Reload
	bl	_ti_finger_range
Ltmp1028:
; %bb.169:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1029:
	mov	x19, x0
	ldr	w0, [sp, #296]                  ; 4-byte Folded Reload
	bl	_ti_finger_touch
Ltmp1030:
; %bb.170:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1031:
	ldr	x8, [sp, #200]                  ; 8-byte Folded Reload
	add	w2, w8, #1
	add	w3, w8, #3
	movi.2d	v2, #0000000000000000
	movi.2d	v3, #0000000000000000
	movi.2d	v4, #0000000000000000
	and	w5, w19, #0xff
	and	w6, w0, #0xff
	mov	x0, #0                          ; =0x0
	mov	x1, x28
	mov	x4, x20
	mov.16b	v0, v11
	mov.16b	v1, v12
	mov	w7, #0                          ; =0x0
	blraaz	x23
Ltmp1032:
; %bb.171:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x23, x0
	cbz	x0, LBB16_219
; %bb.172:                              ;   in Loop: Header=BB16_92 Depth=1
Lloh1306:
	adrp	x8, _gLocalHID@PAGE+224
Lloh1307:
	ldr	x8, [x8, _gLocalHID@PAGEOFF+224]
Ltmp1033:
	mov	x0, x21
	mov	w1, #25                         ; =0x19
	movk	w1, #11, lsl #16
	mov	w2, #1                          ; =0x1
	blraaz	x8
Ltmp1034:
; %bb.173:                              ;   in Loop: Header=BB16_92 Depth=1
Lloh1308:
	adrp	x8, _gLocalHID@PAGE+224
Lloh1309:
	ldr	x8, [x8, _gLocalHID@PAGEOFF+224]
Ltmp1035:
	mov	x0, x21
	mov	w1, #4                          ; =0x4
	mov	w2, #1                          ; =0x1
	blraaz	x8
Ltmp1036:
; %bb.174:                              ;   in Loop: Header=BB16_92 Depth=1
Lloh1310:
	adrp	x8, _gLocalHID@PAGE+224
Lloh1311:
	ldr	x8, [x8, _gLocalHID@PAGEOFF+224]
Ltmp1037:
	mov	x0, x23
	mov	w1, #25                         ; =0x19
	movk	w1, #11, lsl #16
	mov	w2, #1                          ; =0x1
	blraaz	x8
Ltmp1038:
; %bb.175:                              ;   in Loop: Header=BB16_92 Depth=1
Lloh1312:
	adrp	x8, _gLocalHID@PAGE+224
Lloh1313:
	ldr	x8, [x8, _gLocalHID@PAGEOFF+224]
Ltmp1039:
	mov	x0, x23
	mov	w1, #4                          ; =0x4
	mov	w2, #1                          ; =0x1
	blraaz	x8
Ltmp1040:
; %bb.176:                              ;   in Loop: Header=BB16_92 Depth=1
Lloh1314:
	adrp	x8, _gLocalHID@PAGE+232
Lloh1315:
	ldr	x8, [x8, _gLocalHID@PAGEOFF+232]
Ltmp1041:
	mov	x0, x23
	mov	w1, #20                         ; =0x14
	movk	w1, #11, lsl #16
	mov.16b	v0, v10
	blraaz	x8
Ltmp1042:
; %bb.177:                              ;   in Loop: Header=BB16_92 Depth=1
Lloh1316:
	adrp	x8, _gLocalHID@PAGE+232
Lloh1317:
	ldr	x8, [x8, _gLocalHID@PAGEOFF+232]
Ltmp1043:
	mov	x0, x23
	mov	w1, #21                         ; =0x15
	movk	w1, #11, lsl #16
	mov.16b	v0, v10
	blraaz	x8
Ltmp1044:
; %bb.178:                              ;   in Loop: Header=BB16_92 Depth=1
Lloh1318:
	adrp	x8, _gLocalHID@PAGE+240
Lloh1319:
	ldr	x8, [x8, _gLocalHID@PAGEOFF+240]
Ltmp1045:
	mov	x0, x21
	mov	x1, x23
	mov	w2, #0                          ; =0x0
	blraaz	x8
Ltmp1046:
; %bb.179:                              ;   in Loop: Header=BB16_92 Depth=1
Lloh1320:
	adrp	x8, _gLocalHID@PAGE+248
Lloh1321:
	ldr	x8, [x8, _gLocalHID@PAGEOFF+248]
Ltmp1047:
	mov	x0, #0                          ; =0x0
	mov	x1, x21
	blraaz	x8
Ltmp1048:
; %bb.180:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x19, x0
	cbz	x0, LBB16_221
; %bb.181:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1049:
	mov	x0, x19
	bl	_CFDataGetLength
Ltmp1050:
; %bb.182:                              ;   in Loop: Header=BB16_92 Depth=1
	cmp	x0, #0
	b.le	LBB16_220
; %bb.183:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1051:
	mov	x0, x19
	bl	_CFDataGetLength
Ltmp1052:
; %bb.184:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1053:
	mov	x22, x0
	mov	x0, x19
	bl	_CFDataGetBytePtr
Ltmp1054:
; %bb.185:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x20, x0
	cbz	x0, LBB16_241
; %bb.186:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x8, #-131073                    ; =0xfffffffffffdffff
	add	x8, x22, x8
	cmn	x8, #32, lsl #12                ; =131072
	b.lo	LBB16_241
; %bb.187:                              ;   in Loop: Header=BB16_92 Depth=1
	str	xzr, [sp, #496]
Ltmp1055:
	add	x1, sp, #496
	mov	x0, x22
	bl	_rl_scratch
Ltmp1056:
; %bb.188:                              ;   in Loop: Header=BB16_92 Depth=1
	cbz	x0, LBB16_246
; %bb.189:                              ;   in Loop: Header=BB16_92 Depth=1
	ldr	x8, [sp, #496]
	cbz	x8, LBB16_246
; %bb.190:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x1, x20
	mov	x2, x22
	bl	_memcpy
Ltmp1063:
	mov	x0, x19
	bl	_CFRelease
Ltmp1064:
; %bb.191:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1065:
	mov	x0, x21
	bl	_CFRelease
Ltmp1066:
; %bb.192:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1067:
	mov	x0, x23
	bl	_CFRelease
Ltmp1068:
; %bb.193:                              ;   in Loop: Header=BB16_92 Depth=1
	strb	wzr, [sp, #495]
	ldr	x2, [sp, #496]
Ltmp1069:
	add	x5, sp, #495
	ldr	x0, [sp, #112]                  ; 8-byte Folded Reload
	mov	x1, #0                          ; =0x0
	mov	x3, x22
	mov	w4, #3                          ; =0x3
	bl	_ti_sb_call
Ltmp1070:
; %bb.194:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	w28, #0                         ; =0x0
	ldrb	w8, [sp, #495]
	cmp	w8, #1
	b.ne	LBB16_250
; %bb.195:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x21, x0
Lloh1322:
	adrp	x23, l__unnamed_cfstring_.804@PAGE
Lloh1323:
	add	x23, x23, l__unnamed_cfstring_.804@PAGEOFF
	cbz	x0, LBB16_226
; %bb.196:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1071:
	add	x5, sp, #495
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	mov	x1, x21
	ldr	x2, [sp, #184]                  ; 8-byte Folded Reload
	mov	x3, #0                          ; =0x0
	mov	w4, #2                          ; =0x2
	bl	_ti_sb_call
Ltmp1072:
; %bb.197:                              ;   in Loop: Header=BB16_92 Depth=1
	ldrb	w8, [sp, #495]
	tbz	w8, #0, LBB16_251
; %bb.198:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1075:
	add	x5, sp, #495
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	mov	x2, x21
	mov	x3, #0                          ; =0x0
	mov	w4, #2                          ; =0x2
	bl	_ti_sb_call
Ltmp1076:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
; %bb.199:                              ;   in Loop: Header=BB16_92 Depth=1
	cbz	x0, LBB16_201
; %bb.200:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1077:
	mov	x1, x21
	mov	x2, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	mov	w4, #1                          ; =0x1
	mov	x5, #0                          ; =0x0
	bl	_ti_sb_call
Ltmp1078:
LBB16_201:                              ;   in Loop: Header=BB16_92 Depth=1
	ldrb	w28, [sp, #495]
	cmp	w28, #0
Lloh1324:
	adrp	x8, l__unnamed_cfstring_.810@PAGE
Lloh1325:
	add	x8, x8, l__unnamed_cfstring_.810@PAGEOFF
	csel	x23, xzr, x8, ne
	b	LBB16_226
LBB16_202:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	w28, #0                         ; =0x0
Lloh1326:
	adrp	x23, l__unnamed_cfstring_.834@PAGE
Lloh1327:
	add	x23, x23, l__unnamed_cfstring_.834@PAGEOFF
	b	LBB16_227
LBB16_203:                              ;   in Loop: Header=BB16_92 Depth=1
	cmp	x22, #0
Lloh1328:
	adrp	x8, l__unnamed_cfstring_.837@PAGE
Lloh1329:
	add	x8, x8, l__unnamed_cfstring_.837@PAGEOFF
	csel	x23, x8, x22, eq
Ltmp978:
	mov	x0, x23
	bl	_objc_retainAutorelease
Ltmp979:
; %bb.204:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	w28, #0                         ; =0x0
LBB16_205:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp980:
	mov	x0, x22
	bl	_objc_release
Ltmp981:
	b	LBB16_227
LBB16_206:                              ;   in Loop: Header=BB16_92 Depth=1
	str	xzr, [sp, #816]
Ltmp937:
	add	x1, sp, #400
	add	x4, sp, #816
	ldr	w0, [sp, #296]                  ; 4-byte Folded Reload
	ldr	x2, [sp, #200]                  ; 8-byte Folded Reload
                                        ; kill: def $w2 killed $w2 killed $x2
	ldr	x3, [sp, #184]                  ; 8-byte Folded Reload
	bl	_ti_sb_build_event
Ltmp938:
; %bb.207:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x20, x0
	ldr	x24, [sp, #816]
	mov	x0, x24
	bl	_objc_retain
	cbz	x20, LBB16_214
; %bb.208:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp940:
	str	x20, [sp]
	mov	x0, x21
Lloh1330:
	adrp	x1, l_.str.486@PAGE
Lloh1331:
	add	x1, x1, l_.str.486@PAGEOFF
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp941:
; %bb.209:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp950:
Lloh1332:
	adrp	x0, l_.str.471@PAGE
Lloh1333:
	add	x0, x0, l_.str.471@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_ti_sb_sym
Ltmp951:
; %bb.210:                              ;   in Loop: Header=BB16_92 Depth=1
	cbz	x0, LBB16_217
; %bb.211:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	w28, #1                         ; =0x1
Ltmp952:
	mov	x1, x20
	mov	x2, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	mov	w4, #1                          ; =0x1
	mov	x5, #0                          ; =0x0
	bl	_ti_sb_call
Ltmp953:
; %bb.212:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x23, #0                         ; =0x0
	b	LBB16_218
LBB16_213:                              ;   in Loop: Header=BB16_92 Depth=1
Lloh1334:
	adrp	x21, l__unnamed_cfstring_.819@PAGE
Lloh1335:
	add	x21, x21, l__unnamed_cfstring_.819@PAGEOFF
	b	LBB16_223
LBB16_214:                              ;   in Loop: Header=BB16_92 Depth=1
	cmp	x24, #0
Lloh1336:
	adrp	x8, l__unnamed_cfstring_.837@PAGE
Lloh1337:
	add	x8, x8, l__unnamed_cfstring_.837@PAGEOFF
	csel	x23, x8, x24, eq
Ltmp962:
	mov	x0, x23
	bl	_objc_retainAutorelease
Ltmp963:
LBB16_215:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	w28, #0                         ; =0x0
	b	LBB16_218
LBB16_216:                              ;   in Loop: Header=BB16_92 Depth=1
Lloh1338:
	adrp	x21, l__unnamed_cfstring_.822@PAGE
Lloh1339:
	add	x21, x21, l__unnamed_cfstring_.822@PAGEOFF
	b	LBB16_223
LBB16_217:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x23, #0                         ; =0x0
	mov	w28, #1                         ; =0x1
LBB16_218:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp964:
	mov	x0, x24
	bl	_objc_release
Ltmp965:
	b	LBB16_227
LBB16_219:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1097:
	mov	x0, x21
	bl	_CFRelease
Ltmp1098:
Lloh1340:
	adrp	x21, l__unnamed_cfstring_.825@PAGE
Lloh1341:
	add	x21, x21, l__unnamed_cfstring_.825@PAGEOFF
	b	LBB16_223
LBB16_220:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1090:
	mov	x0, x19
	bl	_CFRelease
Ltmp1091:
LBB16_221:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1092:
	mov	x0, x21
	bl	_CFRelease
Ltmp1093:
; %bb.222:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1094:
	mov	x0, x23
	bl	_CFRelease
Ltmp1095:
Lloh1342:
	adrp	x21, l__unnamed_cfstring_.828@PAGE
Lloh1343:
	add	x21, x21, l__unnamed_cfstring_.828@PAGEOFF
LBB16_223:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x0, x21
	bl	_objc_retain
	cmp	x21, #0
Lloh1344:
	adrp	x8, l__unnamed_cfstring_.795@PAGE
Lloh1345:
	add	x8, x8, l__unnamed_cfstring_.795@PAGEOFF
	csel	x23, x8, x21, eq
Ltmp1112:
	mov	x0, x23
	bl	_objc_retainAutorelease
Ltmp1113:
; %bb.224:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1114:
	mov	x0, x21
	bl	_objc_release
Ltmp1115:
LBB16_225:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	w28, #0                         ; =0x0
LBB16_226:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1116:
	mov	x0, x24
	bl	_objc_release
Ltmp1117:
LBB16_227:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x0, x23
	bl	_objc_retain
LBB16_228:                              ;   in Loop: Header=BB16_92 Depth=1
Lloh1346:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1347:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Ltmp1118:
	mov	x0, x26
	bl	_ti_api_name
Ltmp1119:
; %bb.229:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1120:
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1121:
; %bb.230:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x21, x0
	str	x0, [sp, #776]
Lloh1348:
	adrp	x8, l__unnamed_cfstring_.111@PAGE
Lloh1349:
	add	x8, x8, l__unnamed_cfstring_.111@PAGEOFF
	str	x8, [sp, #752]
Lloh1350:
	adrp	x8, l__unnamed_cfstring_.11@PAGE
Lloh1351:
	add	x8, x8, l__unnamed_cfstring_.11@PAGEOFF
	str	x8, [sp, #760]
Lloh1352:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh1353:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp1122:
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1123:
; %bb.231:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x20, x0
Lloh1354:
	adrp	x8, l__unnamed_cfstring_.14@PAGE
Lloh1355:
	add	x8, x8, l__unnamed_cfstring_.14@PAGEOFF
	str	x8, [sp, #768]
	cmp	x23, #0
Lloh1356:
	adrp	x8, l__unnamed_cfstring_.114@PAGE
Lloh1357:
	add	x8, x8, l__unnamed_cfstring_.114@PAGEOFF
	csel	x8, x8, x23, eq
	str	x0, [sp, #784]
	str	x8, [sp, #792]
Lloh1358:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
Lloh1359:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
Ltmp1124:
	add	x2, sp, #776
	add	x3, sp, #752
	ldr	x1, [sp, #232]                  ; 8-byte Folded Reload
	mov	w4, #3                          ; =0x3
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1125:
; %bb.232:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1126:
	mov	x19, x0
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1127:
; %bb.233:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1129:
	mov	x0, x19
	bl	_objc_release
Ltmp1130:
; %bb.234:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1131:
	mov	x0, x20
	bl	_objc_release
Ltmp1132:
; %bb.235:                              ;   in Loop: Header=BB16_92 Depth=1
	tbnz	w28, #0, LBB16_287
; %bb.236:                              ;   in Loop: Header=BB16_92 Depth=1
Lloh1360:
	adrp	x9, _gApiFails@PAGE
Lloh1361:
	add	x9, x9, _gApiFails@PAGEOFF
	ldr	x8, [x9, w26, sxtw #3]
	add	x8, x8, #1
	str	x8, [x9, w26, sxtw #3]
	cmp	x23, #0
Lloh1362:
	adrp	x8, l__unnamed_cfstring_.728@PAGE
Lloh1363:
	add	x8, x8, l__unnamed_cfstring_.728@PAGEOFF
	csel	x0, x8, x23, eq
	mov	x22, x0
	bl	_objc_retain
Ltmp1133:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1134:
; %bb.237:                              ;   in Loop: Header=BB16_92 Depth=1
	ldr	w8, [sp, #224]                  ; 4-byte Folded Reload
	mvn	w8, w8
	lsr	w8, w8, #31
	cbnz	w8, LBB16_288
; %bb.238:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1135:
	mov	x0, x21
	bl	_objc_release
Ltmp1136:
; %bb.239:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1137:
	mov	x0, x23
	bl	_objc_release
Ltmp1138:
; %bb.240:                              ;   in Loop: Header=BB16_92 Depth=1
	str	x22, [sp, #256]                 ; 8-byte Folded Spill
	subs	x27, x27, #1
	b.ne	LBB16_92
	b	LBB16_292
LBB16_241:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1079:
	mov	x0, x19
	bl	_CFRelease
Ltmp1080:
; %bb.242:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1081:
	mov	x0, x21
	bl	_CFRelease
Ltmp1082:
; %bb.243:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1083:
	mov	x0, x23
	bl	_CFRelease
Ltmp1084:
; %bb.244:                              ;   in Loop: Header=BB16_92 Depth=1
Lloh1364:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1365:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Ltmp1085:
	str	x22, [sp]
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
Lloh1366:
	adrp	x2, l__unnamed_cfstring_.798@PAGE
Lloh1367:
	add	x2, x2, l__unnamed_cfstring_.798@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1086:
; %bb.245:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1088:
	mov	x23, x0
	bl	_objc_autorelease
Ltmp1089:
	b	LBB16_225
LBB16_246:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1057:
	mov	x0, x19
	bl	_CFRelease
Ltmp1058:
; %bb.247:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1059:
	mov	x0, x21
	bl	_CFRelease
Ltmp1060:
; %bb.248:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1061:
	mov	x0, x23
	bl	_CFRelease
Ltmp1062:
; %bb.249:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	w28, #0                         ; =0x0
Lloh1368:
	adrp	x23, l__unnamed_cfstring_.801@PAGE
Lloh1369:
	add	x23, x23, l__unnamed_cfstring_.801@PAGEOFF
	b	LBB16_226
LBB16_250:                              ;   in Loop: Header=BB16_92 Depth=1
Lloh1370:
	adrp	x23, l__unnamed_cfstring_.804@PAGE
Lloh1371:
	add	x23, x23, l__unnamed_cfstring_.804@PAGEOFF
	b	LBB16_226
LBB16_251:                              ;   in Loop: Header=BB16_92 Depth=1
	ldr	x8, [sp, #144]                  ; 8-byte Folded Reload
	cbz	x8, LBB16_253
; %bb.252:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1073:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	mov	x1, x21
	mov	x2, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	mov	w4, #1                          ; =0x1
	mov	x5, #0                          ; =0x0
	bl	_ti_sb_call
Ltmp1074:
LBB16_253:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	w28, #0                         ; =0x0
Lloh1372:
	adrp	x23, l__unnamed_cfstring_.807@PAGE
Lloh1373:
	add	x23, x23, l__unnamed_cfstring_.807@PAGEOFF
	b	LBB16_226
LBB16_254:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp942:
	mov	x23, x1
	mov	x21, x0
	cmp	w23, #1
	b.ne	LBB16_274
; %bb.255:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x0, x21
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh1374:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1375:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Ltmp943:
	str	x20, [sp]
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
Lloh1376:
	adrp	x2, l__unnamed_cfstring_.859@PAGE
Lloh1377:
	add	x2, x2, l__unnamed_cfstring_.859@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp944:
; %bb.256:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp946:
	mov	x23, x0
	bl	_objc_autorelease
Ltmp947:
; %bb.257:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp948:
	mov	x0, x20
	bl	_objc_release
Ltmp949:
; %bb.258:                              ;   in Loop: Header=BB16_92 Depth=1
	bl	_objc_end_catch
	b	LBB16_215
LBB16_259:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp945:
	mov	x23, x1
	mov	x21, x0
	bl	_objc_end_catch
	b	LBB16_274
LBB16_260:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1096:
	b	LBB16_265
LBB16_261:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp939:
	b	LBB16_273
LBB16_262:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp954:
	b	LBB16_273
LBB16_263:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1024:
	b	LBB16_265
LBB16_264:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1099:
LBB16_265:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x23, x1
	mov	x21, x0
	cmp	w23, #1
	b.ne	LBB16_282
; %bb.266:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x0, x21
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh1378:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1379:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Ltmp1100:
	str	x20, [sp]
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
Lloh1380:
	adrp	x2, l__unnamed_cfstring_.831@PAGE
Lloh1381:
	add	x2, x2, l__unnamed_cfstring_.831@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1101:
; %bb.267:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1108:
	mov	x21, x0
	bl	_objc_autorelease
Ltmp1109:
; %bb.268:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1110:
	mov	x0, x20
	bl	_objc_release
Ltmp1111:
; %bb.269:                              ;   in Loop: Header=BB16_92 Depth=1
	bl	_objc_end_catch
	b	LBB16_223
LBB16_270:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1102:
	b	LBB16_280
LBB16_271:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp929:
	b	LBB16_273
LBB16_272:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp936:
LBB16_273:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x23, x1
	mov	x21, x0
LBB16_274:                              ;   in Loop: Header=BB16_92 Depth=1
	cmp	w23, #1
	b.ne	LBB16_282
; %bb.275:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x0, x21
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh1382:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1383:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Ltmp955:
	str	x20, [sp]
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
Lloh1384:
	adrp	x2, l__unnamed_cfstring_.862@PAGE
Lloh1385:
	add	x2, x2, l__unnamed_cfstring_.862@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp956:
; %bb.276:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp958:
	mov	x23, x0
	bl	_objc_autorelease
Ltmp959:
; %bb.277:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp960:
	mov	x0, x20
	bl	_objc_release
Ltmp961:
; %bb.278:                              ;   in Loop: Header=BB16_92 Depth=1
	bl	_objc_end_catch
	mov	w28, #0                         ; =0x0
	b	LBB16_227
LBB16_279:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp957:
LBB16_280:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x23, x1
	mov	x21, x0
	bl	_objc_end_catch
	b	LBB16_282
LBB16_281:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1087:
	mov	x23, x1
	mov	x21, x0
LBB16_282:                              ;   in Loop: Header=BB16_92 Depth=1
	cmp	w23, #1
	b.ne	LBB16_439
; %bb.283:                              ;   in Loop: Header=BB16_92 Depth=1
	mov	x0, x21
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1386:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1387:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Ltmp1103:
	str	x19, [sp]
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
Lloh1388:
	adrp	x2, l__unnamed_cfstring_.725@PAGE
Lloh1389:
	add	x2, x2, l__unnamed_cfstring_.725@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1104:
; %bb.284:                              ;   in Loop: Header=BB16_92 Depth=1
Ltmp1106:
	mov	x23, x0
	mov	x0, x19
	bl	_objc_release
Ltmp1107:
; %bb.285:                              ;   in Loop: Header=BB16_92 Depth=1
	bl	_objc_end_catch
	mov	w28, #0                         ; =0x0
	b	LBB16_228
LBB16_286:
	str	xzr, [sp, #256]                 ; 8-byte Folded Spill
	mov	x28, #0                         ; =0x0
	mov	w26, #-1                        ; =0xffffffff
	b	LBB16_293
LBB16_287:
	mov	x22, #0                         ; =0x0
	b	LBB16_289
LBB16_288:
	mov	x0, x22
	bl	_objc_retain
	mov	w26, #-1                        ; =0xffffffff
	str	x22, [sp, #256]                 ; 8-byte Folded Spill
LBB16_289:
Ltmp1139:
	mov	x0, x21
	bl	_objc_release
Ltmp1140:
; %bb.290:
Ltmp1141:
	mov	x0, x23
	bl	_objc_release
Ltmp1142:
; %bb.291:
	ldr	x20, [sp, #200]                 ; 8-byte Folded Reload
	mov	x28, x22
	b	LBB16_293
LBB16_292:
	mov	w26, #-1                        ; =0xffffffff
	str	x22, [sp, #256]                 ; 8-byte Folded Spill
	mov	x28, #0                         ; =0x0
	ldr	x20, [sp, #200]                 ; 8-byte Folded Reload
LBB16_293:
Ltmp1143:
	bl	_CACurrentMediaTime
Ltmp1144:
; %bb.294:
	ldr	w19, [sp, #224]                 ; 4-byte Folded Reload
	str	w26, [sp, #208]                 ; 4-byte Folded Spill
	str	x28, [sp, #112]                 ; 8-byte Folded Spill
	tbnz	w26, #31, LBB16_300
; %bb.295:
	mov.16b	v10, v0
Lloh1390:
	adrp	x8, _gLastGoodApi@PAGE
	str	w26, [x8, _gLastGoodApi@PAGEOFF]
Lloh1391:
	adrp	x8, _gApiSends@PAGE
Lloh1392:
	add	x8, x8, _gApiSends@PAGEOFF
	ldr	x9, [x8, w26, uxtw #3]
	add	x9, x9, #1
	str	x9, [x8, w26, uxtw #3]
Lloh1393:
	adrp	x8, _gApiLastAt@PAGE
Lloh1394:
	add	x8, x8, _gApiLastAt@PAGEOFF
	str	d0, [x8, w26, uxtw #3]
Ltmp1202:
Lloh1395:
	adrp	x0, _gLock@PAGE
Lloh1396:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1203:
; %bb.296:
	ldr	w8, [sp, #296]                  ; 4-byte Folded Reload
	cmp	w8, #1
	b.gt	LBB16_311
; %bb.297:
	cbz	w8, LBB16_314
; %bb.298:
	cmp	w8, #1
	b.ne	LBB16_316
; %bb.299:
	adrp	x8, _gState@PAGE+64
	ldr	x9, [x8, _gState@PAGEOFF+64]
	add	x9, x9, #1
	str	x9, [x8, _gState@PAGEOFF+64]
	b	LBB16_316
LBB16_300:
Ltmp1146:
Lloh1397:
	adrp	x0, _gLock@PAGE
Lloh1398:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1147:
; %bb.301:
Lloh1399:
	adrp	x8, _gState@PAGE+48
Lloh1400:
	add	x8, x8, _gState@PAGEOFF+48
	ldr	x9, [x8, #48]
	add	x9, x9, #1
	str	x9, [sp, #120]                  ; 8-byte Folded Spill
	str	x9, [x8, #48]
	ldp	x10, x11, [x8]
	str	x10, [sp, #192]                 ; 8-byte Folded Spill
	ldp	x10, x9, [x8, #16]
	stp	x10, x11, [sp, #160]            ; 16-byte Folded Spill
	str	x9, [sp, #152]                  ; 8-byte Folded Spill
	ldp	x8, x9, [x8, #32]
	stp	x9, x8, [sp, #136]              ; 16-byte Folded Spill
Ltmp1148:
Lloh1401:
	adrp	x0, _gLock@PAGE
Lloh1402:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1149:
; %bb.302:
Ltmp1150:
	mov	x0, x28
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1151:
; %bb.303:
	cbnz	x0, LBB16_306
; %bb.304:
	tbnz	w19, #31, LBB16_393
; %bb.305:
Lloh1403:
	adrp	x8, l__unnamed_cfstring_.731@PAGE
Lloh1404:
	add	x8, x8, l__unnamed_cfstring_.731@PAGEOFF
	ldr	x9, [sp, #256]                  ; 8-byte Folded Reload
	cmp	x9, #0
	csel	x28, x8, x9, eq
LBB16_306:
	mov	x0, x28
	bl	_objc_retain
LBB16_307:
Lloh1405:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.870@PAGE
Lloh1406:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.870@PAGEOFF]
Ltmp1194:
	mov	x0, x28
	bl	_objc_msgSend
Ltmp1195:
; %bb.308:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
Ltmp1196:
	mov	x0, x8
	bl	_objc_release
Ltmp1197:
; %bb.309:
Ltmp1198:
	ldr	w0, [sp, #296]                  ; 4-byte Folded Reload
	bl	_ti_phase_name
Ltmp1199:
	adrp	x21, _OBJC_SELECTOR_REFERENCES_.58@PAGE
; %bb.310:
	ldp	d0, d1, [sp, #464]
Ltmp1200:
	str	x28, [sp, #56]
	stp	d0, d1, [sp, #40]
	ldr	x9, [sp, #128]                  ; 8-byte Folded Reload
	ldr	x8, [sp, #264]                  ; 8-byte Folded Reload
	stp	x8, x9, [sp, #24]
	stp	d9, d8, [sp, #8]
Lloh1407:
	adrp	x8, l__unnamed_cfstring_.743@PAGE
Lloh1408:
	add	x8, x8, l__unnamed_cfstring_.743@PAGEOFF
	str	x0, [sp]
	mov	x0, x8
	bl	_rl_log
Ltmp1201:
	b	LBB16_326
LBB16_311:
	cmp	w8, #2
	b.eq	LBB16_315
; %bb.312:
	cmp	w8, #3
	b.ne	LBB16_316
; %bb.313:
	adrp	x8, _gState@PAGE+80
	ldr	x9, [x8, _gState@PAGEOFF+80]
	add	x9, x9, #1
	str	x9, [x8, _gState@PAGEOFF+80]
	b	LBB16_316
LBB16_314:
	adrp	x8, _gState@PAGE+56
	ldr	x9, [x8, _gState@PAGEOFF+56]
	add	x9, x9, #1
	str	x9, [x8, _gState@PAGEOFF+56]
	b	LBB16_316
LBB16_315:
	adrp	x8, _gState@PAGE+72
	ldr	x9, [x8, _gState@PAGEOFF+72]
	add	x9, x9, #1
	str	x9, [x8, _gState@PAGEOFF+72]
LBB16_316:
Lloh1409:
	adrp	x9, _gState@PAGE+88
Lloh1410:
	add	x9, x9, _gState@PAGEOFF+88
	ldr	x8, [x9]
	add	x12, x8, #1
	str	x12, [x9]
	ldp	d0, d1, [sp, #400]
	stp	d0, d1, [x9, #208]
	ldr	q2, [sp, #464]
	str	q2, [x9, #224]
	ldr	w11, [sp, #296]                 ; 4-byte Folded Reload
	stp	w20, w11, [x9, #248]
	str	d10, [x9, #240]
	mov	w8, #1                          ; =0x1
	str	w8, [x9, #256]
	cmp	w11, #2
	str	x12, [sp, #136]                 ; 8-byte Folded Spill
	b.hi	LBB16_318
; %bb.317:
Lloh1411:
	adrp	x9, _gState@PAGE+104
Lloh1412:
	add	x9, x9, _gState@PAGEOFF+104
	str	d0, [x9, w20, sxtw #3]
	add	x10, x9, #64
	str	d1, [x10, w20, sxtw #3]
	add	x9, x9, #128
	str	w8, [x9, w20, sxtw #2]
	cmp	w11, #2
	b.ne	LBB16_319
LBB16_318:
Lloh1413:
	adrp	x8, _gState@PAGE+264
Lloh1414:
	add	x8, x8, _gState@PAGEOFF+264
	str	wzr, [x8, w20, sxtw #2]
	b	LBB16_320
LBB16_319:
Lloh1415:
	adrp	x8, _gState@PAGE+264
Lloh1416:
	add	x8, x8, _gState@PAGEOFF+264
	mov	w9, #1                          ; =0x1
	str	w9, [x8, w20, sxtw #2]
LBB16_320:
Lloh1417:
	adrp	x8, _gState@PAGE+48
Lloh1418:
	add	x8, x8, _gState@PAGEOFF+48
	ldr	x9, [x8, #48]
	str	x9, [sp, #120]                  ; 8-byte Folded Spill
	ldp	x10, x11, [x8]
	str	x10, [sp, #192]                 ; 8-byte Folded Spill
	ldp	x10, x9, [x8, #16]
	stp	x10, x11, [sp, #160]            ; 16-byte Folded Spill
	ldr	x8, [x8, #32]
	stp	x8, x9, [sp, #144]              ; 16-byte Folded Spill
Ltmp1204:
Lloh1419:
	adrp	x0, _gLock@PAGE
Lloh1420:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1205:
; %bb.321:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
	str	xzr, [x8, _gLastError@PAGEOFF]
Ltmp1207:
	bl	_objc_release
Ltmp1208:
; %bb.322:
Ltmp1209:
	ldr	w0, [sp, #296]                  ; 4-byte Folded Reload
	bl	_ti_phase_name
	mov	x20, x0
Ltmp1210:
	ldr	x19, [sp, #200]                 ; 8-byte Folded Reload
	adrp	x21, _OBJC_SELECTOR_REFERENCES_.58@PAGE
	ldr	w0, [sp, #208]                  ; 4-byte Folded Reload
; %bb.323:
Ltmp1211:
	bl	_ti_api_name
Ltmp1212:
; %bb.324:
	ldr	q0, [sp, #464]
	ldr	q1, [sp, #432]
	ldp	d2, d3, [sp, #400]
Ltmp1213:
	ldr	x9, [sp, #184]                  ; 8-byte Folded Reload
	ldr	x8, [sp, #128]                  ; 8-byte Folded Reload
	stp	x8, x9, [sp, #80]
	stp	d2, d3, [sp, #64]
	stp	q0, q1, [sp, #32]
	ldr	x8, [sp, #264]                  ; 8-byte Folded Reload
	stp	x19, x8, [sp, #16]
Lloh1421:
	adrp	x8, l__unnamed_cfstring_.746@PAGE
Lloh1422:
	add	x8, x8, l__unnamed_cfstring_.746@PAGEOFF
	stp	x20, x0, [sp]
	mov	x0, x8
	bl	_rl_log
Ltmp1214:
; %bb.325:
Lloh1423:
	adrp	x28, l__unnamed_cfstring_.114@PAGE
Lloh1424:
	add	x28, x28, l__unnamed_cfstring_.114@PAGEOFF
LBB16_326:
Lloh1425:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1426:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Ltmp1215:
	ldr	w0, [sp, #296]                  ; 4-byte Folded Reload
	bl	_ti_phase_name
Ltmp1216:
; %bb.327:
	mov	x2, x0
	ldr	x21, [x21, _OBJC_SELECTOR_REFERENCES_.58@PAGEOFF]
Ltmp1217:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1218:
; %bb.328:
	adrp	x9, _gLastAction@PAGE
	ldr	x8, [x9, _gLastAction@PAGEOFF]
	str	x0, [x9, _gLastAction@PAGEOFF]
Ltmp1220:
	mov	x0, x8
	bl	_objc_release
Ltmp1221:
; %bb.329:
	ldr	w19, [sp, #208]                 ; 4-byte Folded Reload
	mvn	w8, w19
	lsr	w8, w8, #31
	cbz	w8, LBB16_332
; %bb.330:
	ldr	x19, [sp, #176]                 ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
	adrp	x8, _gLastCoords@PAGE
	ldr	x0, [x8, _gLastCoords@PAGEOFF]
	str	x19, [x8, _gLastCoords@PAGEOFF]
Ltmp1222:
	bl	_objc_release
Ltmp1223:
; %bb.331:
	ldr	w19, [sp, #208]                 ; 4-byte Folded Reload
LBB16_332:
Lloh1427:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.51@PAGE
Lloh1428:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.51@PAGEOFF]
Lloh1429:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.53@PAGE
Lloh1430:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.53@PAGEOFF]
Ltmp1224:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1225:
; %bb.333:
	mov	x27, x0
Lloh1431:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh1432:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mvn	w8, w19
	lsr	w24, w8, #31
Ltmp1226:
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	mov	x2, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1227:
; %bb.334:
	mov	x19, x0
Lloh1433:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh1434:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Ltmp1228:
Lloh1435:
	adrp	x3, l__unnamed_cfstring_.11@PAGE
Lloh1436:
	add	x3, x3, l__unnamed_cfstring_.11@PAGEOFF
	mov	x0, x27
	mov	x1, x23
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1229:
; %bb.335:
Ltmp1230:
	mov	x0, x19
	bl	_objc_release
Ltmp1231:
; %bb.336:
	ldr	w22, [sp, #208]                 ; 4-byte Folded Reload
	mvn	w8, w22
	lsr	w8, w8, #31
	cbz	w8, LBB16_340
; %bb.337:
Lloh1437:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1438:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Ltmp1232:
	mov	x0, x22
	bl	_ti_api_name
Ltmp1233:
; %bb.338:
Ltmp1234:
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1235:
; %bb.339:
	mov	x20, x0
	b	LBB16_341
LBB16_340:
Lloh1439:
	adrp	x20, l__unnamed_cfstring_.114@PAGE
Lloh1440:
	add	x20, x20, l__unnamed_cfstring_.114@PAGEOFF
LBB16_341:
Ltmp1236:
Lloh1441:
	adrp	x3, l__unnamed_cfstring_.111@PAGE
Lloh1442:
	add	x3, x3, l__unnamed_cfstring_.111@PAGEOFF
	mov	x0, x27
	mov	x1, x23
	mov	x2, x20
	bl	_objc_msgSend
Ltmp1237:
; %bb.342:
	tbnz	w22, #31, LBB16_344
; %bb.343:
Ltmp1238:
	mov	x0, x20
	bl	_objc_release
Ltmp1239:
LBB16_344:
Ltmp1240:
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1241:
; %bb.345:
Lloh1443:
	adrp	x8, l__unnamed_cfstring_.105@PAGE
Lloh1444:
	add	x8, x8, l__unnamed_cfstring_.105@PAGEOFF
	cmp	x0, #0
	ldr	x9, [sp, #240]                  ; 8-byte Folded Reload
	csel	x2, x8, x9, eq
Ltmp1242:
Lloh1445:
	adrp	x3, l__unnamed_cfstring_.749@PAGE
Lloh1446:
	add	x3, x3, l__unnamed_cfstring_.749@PAGEOFF
	mov	x0, x27
	mov	x1, x23
	bl	_objc_msgSend
Ltmp1243:
; %bb.346:
Lloh1447:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1448:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Ltmp1244:
	ldr	w0, [sp, #296]                  ; 4-byte Folded Reload
	bl	_ti_phase_name
Ltmp1245:
; %bb.347:
Ltmp1246:
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1247:
; %bb.348:
Ltmp1248:
	mov	x19, x0
Lloh1449:
	adrp	x3, l__unnamed_cfstring_.238@PAGE
Lloh1450:
	add	x3, x3, l__unnamed_cfstring_.238@PAGEOFF
	mov	x0, x27
	mov	x1, x23
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1249:
; %bb.349:
Ltmp1250:
	mov	x0, x19
	bl	_objc_release
Ltmp1251:
; %bb.350:
Ltmp1252:
Lloh1451:
	adrp	x3, l__unnamed_cfstring_.334@PAGE
Lloh1452:
	add	x3, x3, l__unnamed_cfstring_.334@PAGEOFF
	mov	x0, x27
	mov	x1, x23
	ldr	x2, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1253:
; %bb.351:
Ltmp1254:
Lloh1453:
	adrp	x3, l__unnamed_cfstring_.120@PAGE
Lloh1454:
	add	x3, x3, l__unnamed_cfstring_.120@PAGEOFF
	mov	x0, x27
	mov	x1, x23
	ldr	x2, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1255:
; %bb.352:
Lloh1455:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh1456:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp1256:
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #200]                  ; 8-byte Folded Reload
                                        ; kill: def $w2 killed $w2 killed $x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1257:
; %bb.353:
Ltmp1258:
	mov	x19, x0
Lloh1457:
	adrp	x3, l__unnamed_cfstring_.752@PAGE
Lloh1458:
	add	x3, x3, l__unnamed_cfstring_.752@PAGEOFF
	mov	x0, x27
	mov	x1, x23
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1259:
; %bb.354:
Ltmp1260:
	mov	x0, x19
	bl	_objc_release
Ltmp1261:
; %bb.355:
Lloh1459:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh1460:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp1262:
	ldr	x8, [sp, #200]                  ; 8-byte Folded Reload
	add	w2, w8, #1
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1263:
; %bb.356:
Ltmp1264:
	mov	x19, x0
Lloh1461:
	adrp	x3, l__unnamed_cfstring_.755@PAGE
Lloh1462:
	add	x3, x3, l__unnamed_cfstring_.755@PAGEOFF
	mov	x0, x27
	mov	x1, x23
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1265:
; %bb.357:
Ltmp1266:
	mov	x0, x19
	bl	_objc_release
Ltmp1267:
; %bb.358:
Lloh1463:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh1464:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp1268:
	ldr	x8, [sp, #200]                  ; 8-byte Folded Reload
	add	w2, w8, #3
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1269:
; %bb.359:
Ltmp1270:
	mov	x19, x0
Lloh1465:
	adrp	x3, l__unnamed_cfstring_.758@PAGE
Lloh1466:
	add	x3, x3, l__unnamed_cfstring_.758@PAGEOFF
	mov	x0, x27
	mov	x1, x23
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1271:
; %bb.360:
Ltmp1272:
	mov	x0, x19
	bl	_objc_release
Ltmp1273:
; %bb.361:
Lloh1467:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh1468:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp1274:
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	mov	x2, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1275:
; %bb.362:
Ltmp1276:
	mov	x19, x0
Lloh1469:
	adrp	x3, l__unnamed_cfstring_.266@PAGE
Lloh1470:
	add	x3, x3, l__unnamed_cfstring_.266@PAGEOFF
	mov	x0, x27
	mov	x1, x23
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1277:
; %bb.363:
Ltmp1278:
	mov	x0, x19
	bl	_objc_release
Ltmp1279:
; %bb.364:
Ltmp1280:
Lloh1471:
	adrp	x3, l__unnamed_cfstring_.271@PAGE
Lloh1472:
	add	x3, x3, l__unnamed_cfstring_.271@PAGEOFF
	mov	x0, x27
	mov	x1, x23
	ldr	x2, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1281:
; %bb.365:
Lloh1473:
	adrp	x8, l__unnamed_cfstring_.185@PAGE
Lloh1474:
	add	x8, x8, l__unnamed_cfstring_.185@PAGEOFF
	str	x8, [sp, #512]
Lloh1475:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh1476:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh1477:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.65@PAGE
Lloh1478:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.65@PAGEOFF]
Ltmp1282:
	mov	x1, x26
	ldr	x2, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
Ltmp1283:
; %bb.366:
	ldr	x8, [sp, #296]                  ; 8-byte Folded Reload
	str	x8, [sp, #568]
Lloh1479:
	adrp	x8, l__unnamed_cfstring_.188@PAGE
Lloh1480:
	add	x8, x8, l__unnamed_cfstring_.188@PAGEOFF
	str	x8, [sp, #520]
Lloh1481:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh1482:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp1284:
	mov	x1, x26
	ldr	x2, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
Ltmp1285:
; %bb.367:
	ldr	x8, [sp, #288]                  ; 8-byte Folded Reload
	str	x8, [sp, #576]
Lloh1483:
	adrp	x8, l__unnamed_cfstring_.191@PAGE
Lloh1484:
	add	x8, x8, l__unnamed_cfstring_.191@PAGEOFF
	str	x8, [sp, #528]
Lloh1485:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh1486:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp1286:
	mov	x1, x26
	ldr	x2, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1287:
; %bb.368:
	mov	x24, x0
	str	x0, [sp, #584]
Lloh1487:
	adrp	x8, l__unnamed_cfstring_.194@PAGE
Lloh1488:
	add	x8, x8, l__unnamed_cfstring_.194@PAGEOFF
	str	x8, [sp, #536]
Lloh1489:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh1490:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp1288:
	mov	x1, x26
	ldr	x2, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1289:
; %bb.369:
	mov	x25, x0
	str	x0, [sp, #592]
Lloh1491:
	adrp	x8, l__unnamed_cfstring_.197@PAGE
Lloh1492:
	add	x8, x8, l__unnamed_cfstring_.197@PAGEOFF
	str	x8, [sp, #544]
Lloh1493:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh1494:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp1290:
	mov	x1, x26
	ldr	x2, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1291:
; %bb.370:
	mov	x21, x0
	str	x0, [sp, #600]
Lloh1495:
	adrp	x8, l__unnamed_cfstring_.63@PAGE
Lloh1496:
	add	x8, x8, l__unnamed_cfstring_.63@PAGEOFF
	str	x8, [sp, #552]
Lloh1497:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh1498:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp1292:
	mov	x1, x26
	ldr	x2, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1293:
; %bb.371:
	mov	x22, x0
	str	x0, [sp, #608]
Lloh1499:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh1500:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
	str	x8, [sp, #560]
Lloh1501:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh1502:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp1294:
	mov	x1, x26
	ldr	x2, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1295:
; %bb.372:
	mov	x20, x0
	str	x0, [sp, #616]
Lloh1503:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
Lloh1504:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
Ltmp1296:
	add	x2, sp, #568
	add	x3, sp, #512
	ldr	x1, [sp, #232]                  ; 8-byte Folded Reload
	mov	w4, #7                          ; =0x7
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1297:
; %bb.373:
Ltmp1298:
	mov	x19, x0
Lloh1505:
	adrp	x3, l__unnamed_cfstring_.200@PAGE
Lloh1506:
	add	x3, x3, l__unnamed_cfstring_.200@PAGEOFF
	mov	x0, x27
	mov	x1, x23
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1299:
; %bb.374:
Ltmp1300:
	mov	x0, x19
	bl	_objc_release
Ltmp1301:
; %bb.375:
Ltmp1302:
	mov	x0, x20
	bl	_objc_release
Ltmp1303:
; %bb.376:
Ltmp1304:
	mov	x0, x22
	bl	_objc_release
Ltmp1305:
; %bb.377:
Ltmp1306:
	mov	x0, x21
	bl	_objc_release
Ltmp1307:
; %bb.378:
Ltmp1308:
	mov	x0, x25
	bl	_objc_release
Ltmp1309:
; %bb.379:
Ltmp1310:
	mov	x0, x24
	bl	_objc_release
Ltmp1311:
; %bb.380:
Ltmp1312:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1313:
; %bb.381:
Ltmp1314:
	ldr	x0, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1315:
; %bb.382:
Ltmp1316:
Lloh1507:
	adrp	x3, l__unnamed_cfstring_.14@PAGE
Lloh1508:
	add	x3, x3, l__unnamed_cfstring_.14@PAGEOFF
	mov	x0, x27
	mov	x1, x23
	mov	x2, x28
	bl	_objc_msgSend
Ltmp1317:
; %bb.383:
Ltmp1318:
Lloh1509:
	adrp	x2, l__unnamed_cfstring_.93@PAGE
Lloh1510:
	add	x2, x2, l__unnamed_cfstring_.93@PAGEOFF
Lloh1511:
	adrp	x3, l__unnamed_cfstring_.96@PAGE
Lloh1512:
	add	x3, x3, l__unnamed_cfstring_.96@PAGEOFF
	mov	x0, x27
	mov	x1, x23
	bl	_objc_msgSend
Ltmp1319:
; %bb.384:
Ltmp1321:
	mov	x0, x28
	bl	_objc_release
Ltmp1322:
; %bb.385:
Ltmp1323:
	ldr	x0, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1324:
; %bb.386:
Ltmp1325:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1326:
; %bb.387:
Ltmp1327:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1328:
; %bb.388:
	ldr	x19, [sp, #176]                 ; 8-byte Folded Reload
LBB16_389:
Ltmp1329:
	mov	x0, x19
	bl	_objc_release
Ltmp1330:
; %bb.390:
Ltmp1331:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1332:
LBB16_391:
Ltmp1351:
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1352:
LBB16_392:
Ltmp1353:
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1354:
	b	LBB16_5
LBB16_393:
Lloh1513:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1514:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp1152:
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1153:
; %bb.394:
	mov	x21, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #352]
	stp	q0, q0, [sp, #320]
	ldr	x19, [sp, #280]                 ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
Lloh1515:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.367@PAGE
Lloh1516:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.367@PAGEOFF]
Ltmp1154:
	add	x2, sp, #320
	add	x3, sp, #624
	mov	x0, x19
	str	x1, [sp, #224]                  ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1155:
; %bb.395:
	mov	x23, x0
	cbz	x0, LBB16_414
; %bb.396:
	ldr	x8, [sp, #336]
	ldr	x26, [x8]
Lloh1517:
	adrp	x27, l__unnamed_cfstring_.14@PAGE
Lloh1518:
	add	x27, x27, l__unnamed_cfstring_.14@PAGEOFF
LBB16_397:                              ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB16_398 Depth 2
	mov	x25, #0                         ; =0x0
Lloh1519:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.55@PAGE
Lloh1520:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.55@PAGEOFF]
Lloh1521:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh1522:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
LBB16_398:                              ;   Parent Loop BB16_397 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	LBB16_400
; %bb.399:                              ;   in Loop: Header=BB16_398 Depth=2
Ltmp1157:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp1158:
LBB16_400:                              ;   in Loop: Header=BB16_398 Depth=2
	ldr	x8, [sp, #328]
	add	x8, x8, x25, lsl #3
	ldr	x20, [x8]
Ltmp1159:
	mov	x0, x20
	mov	x1, x24
	mov	x2, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1160:
; %bb.401:                              ;   in Loop: Header=BB16_398 Depth=2
Ltmp1161:
	mov	x19, x0
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1162:
; %bb.402:                              ;   in Loop: Header=BB16_398 Depth=2
Ltmp1163:
	mov	x28, x0
	mov	x0, x19
	bl	_objc_release
Ltmp1164:
; %bb.403:                              ;   in Loop: Header=BB16_398 Depth=2
	cbz	x28, LBB16_411
; %bb.404:                              ;   in Loop: Header=BB16_398 Depth=2
Lloh1523:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1524:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Ltmp1165:
	mov	x0, x20
	mov	x1, x24
Lloh1525:
	adrp	x2, l__unnamed_cfstring_.111@PAGE
Lloh1526:
	add	x2, x2, l__unnamed_cfstring_.111@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1166:
; %bb.405:                              ;   in Loop: Header=BB16_398 Depth=2
Ltmp1167:
	mov	x28, x0
	mov	x0, x20
	mov	x1, x24
	mov	x2, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1168:
; %bb.406:                              ;   in Loop: Header=BB16_398 Depth=2
Ltmp1169:
	mov	x20, x0
	stp	x28, x0, [sp]
	mov	x0, x19
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
Lloh1527:
	adrp	x2, l__unnamed_cfstring_.734@PAGE
Lloh1528:
	add	x2, x2, l__unnamed_cfstring_.734@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1170:
; %bb.407:                              ;   in Loop: Header=BB16_398 Depth=2
Ltmp1171:
	mov	x19, x0
	mov	x0, x21
	mov	x1, x22
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1172:
; %bb.408:                              ;   in Loop: Header=BB16_398 Depth=2
Ltmp1174:
	mov	x0, x19
	bl	_objc_release
Ltmp1175:
; %bb.409:                              ;   in Loop: Header=BB16_398 Depth=2
Ltmp1176:
	mov	x0, x20
	bl	_objc_release
Ltmp1177:
; %bb.410:                              ;   in Loop: Header=BB16_398 Depth=2
Ltmp1178:
	mov	x0, x28
	bl	_objc_release
Ltmp1179:
LBB16_411:                              ;   in Loop: Header=BB16_398 Depth=2
	add	x25, x25, #1
	cmp	x23, x25
	b.ne	LBB16_398
; %bb.412:                              ;   in Loop: Header=BB16_397 Depth=1
Ltmp1180:
	add	x2, sp, #320
	add	x3, sp, #624
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1181:
; %bb.413:                              ;   in Loop: Header=BB16_397 Depth=1
	mov	x23, x0
	cbnz	x0, LBB16_397
LBB16_414:
Ltmp1183:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1184:
; %bb.415:
Lloh1529:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1530:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Lloh1531:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.352@PAGE
Lloh1532:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.352@PAGEOFF]
Ltmp1185:
Lloh1533:
	adrp	x2, l__unnamed_cfstring_.740@PAGE
Lloh1534:
	add	x2, x2, l__unnamed_cfstring_.740@PAGEOFF
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1186:
; %bb.416:
Ltmp1187:
	mov	x20, x0
	str	x0, [sp]
Lloh1535:
	adrp	x2, l__unnamed_cfstring_.737@PAGE
Lloh1536:
	add	x2, x2, l__unnamed_cfstring_.737@PAGEOFF
	mov	x0, x19
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1188:
; %bb.417:
Ltmp1190:
	mov	x28, x0
	mov	x0, x20
	bl	_objc_release
Ltmp1191:
; %bb.418:
Ltmp1192:
	mov	x0, x21
	bl	_objc_release
Ltmp1193:
	b	LBB16_307
LBB16_419:
	bl	___stack_chk_fail
LBB16_420:
Ltmp1105:
	mov	x23, x1
	mov	x21, x0
	bl	_objc_end_catch
	b	LBB16_439
LBB16_421:
Ltmp1156:
	b	LBB16_438
LBB16_422:
Ltmp1189:
	b	LBB16_438
LBB16_423:
Ltmp818:
	b	LBB16_438
LBB16_424:
Ltmp1145:
	b	LBB16_438
LBB16_425:
Ltmp910:
	b	LBB16_438
LBB16_426:
Ltmp832:
	b	LBB16_438
LBB16_427:
Ltmp1182:
	b	LBB16_438
LBB16_428:
Ltmp815:
	b	LBB16_438
LBB16_429:
Ltmp1206:
	b	LBB16_438
LBB16_430:
Ltmp810:
	b	LBB16_438
LBB16_431:
Ltmp1219:
	b	LBB16_438
LBB16_432:
Ltmp1335:
	b	LBB16_438
LBB16_433:
Ltmp829:
	b	LBB16_438
LBB16_434:
Ltmp869:
	b	LBB16_438
LBB16_435:
Ltmp1320:
	b	LBB16_438
LBB16_436:
Ltmp1128:
	b	LBB16_438
LBB16_437:
Ltmp1173:
LBB16_438:
	mov	x23, x1
	mov	x21, x0
LBB16_439:
	cmp	w23, #1
	b.ne	LBB16_450
; %bb.440:
	mov	x0, x21
	bl	_objc_begin_catch
	mov	x21, x0
	bl	_objc_retain
Lloh1537:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1538:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Lloh1539:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.131@PAGE
Lloh1540:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.131@PAGEOFF]
Ltmp1336:
	str	x21, [sp]
Lloh1541:
	adrp	x2, l__unnamed_cfstring_.761@PAGE
Lloh1542:
	add	x2, x2, l__unnamed_cfstring_.761@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1337:
; %bb.441:
	mov	x22, x0
Lloh1543:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.870@PAGE
Lloh1544:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.870@PAGEOFF]
Ltmp1338:
	bl	_objc_msgSend
Ltmp1339:
; %bb.442:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
Ltmp1340:
	mov	x0, x8
	bl	_objc_release
Ltmp1341:
; %bb.443:
Ltmp1342:
	str	x21, [sp]
Lloh1545:
	adrp	x0, l__unnamed_cfstring_.764@PAGE
Lloh1546:
	add	x0, x0, l__unnamed_cfstring_.764@PAGEOFF
	bl	_rl_log
Ltmp1343:
; %bb.444:
Ltmp1344:
	mov	x0, x22
	mov	x1, #0                          ; =0x0
	bl	_ti_error_result
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1345:
; %bb.445:
Ltmp1347:
	mov	x27, x0
	mov	x0, x22
	bl	_objc_release
Ltmp1348:
; %bb.446:
Ltmp1349:
	mov	x0, x21
	bl	_objc_release
Ltmp1350:
; %bb.447:
	bl	_objc_end_catch
	b	LBB16_391
LBB16_448:
Ltmp1346:
	mov	x21, x0
	bl	_objc_end_catch
	b	LBB16_450
LBB16_449:
Ltmp1359:
	mov	x21, x0
LBB16_450:
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1090, Lloh1091, Lloh1092
	.loh AdrpLdrGotLdr	Lloh1096, Lloh1097, Lloh1098
	.loh AdrpLdrGotLdr	Lloh1093, Lloh1094, Lloh1095
	.loh AdrpAdd	Lloh1099, Lloh1100
	.loh AdrpAdd	Lloh1101, Lloh1102
	.loh AdrpLdrGotLdr	Lloh1103, Lloh1104, Lloh1105
	.loh AdrpLdr	Lloh1108, Lloh1109
	.loh AdrpAdd	Lloh1106, Lloh1107
	.loh AdrpLdr	Lloh1110, Lloh1111
	.loh AdrpAdd	Lloh1114, Lloh1115
	.loh AdrpLdr	Lloh1112, Lloh1113
	.loh AdrpAdd	Lloh1120, Lloh1121
	.loh AdrpLdr	Lloh1118, Lloh1119
	.loh AdrpAdrp	Lloh1116, Lloh1118
	.loh AdrpLdr	Lloh1116, Lloh1117
	.loh AdrpAdd	Lloh1128, Lloh1129
	.loh AdrpLdr	Lloh1126, Lloh1127
	.loh AdrpAdd	Lloh1124, Lloh1125
	.loh AdrpAdrp	Lloh1122, Lloh1124
	.loh AdrpLdr	Lloh1122, Lloh1123
	.loh AdrpAdd	Lloh1130, Lloh1131
	.loh AdrpAdd	Lloh1134, Lloh1135
	.loh AdrpAdd	Lloh1132, Lloh1133
	.loh AdrpAdd	Lloh1136, Lloh1137
	.loh AdrpAdd	Lloh1138, Lloh1139
	.loh AdrpAdd	Lloh1140, Lloh1141
	.loh AdrpAdd	Lloh1142, Lloh1143
	.loh AdrpAdd	Lloh1150, Lloh1151
	.loh AdrpLdr	Lloh1148, Lloh1149
	.loh AdrpAdd	Lloh1146, Lloh1147
	.loh AdrpAdrp	Lloh1144, Lloh1146
	.loh AdrpLdr	Lloh1144, Lloh1145
	.loh AdrpAdd	Lloh1152, Lloh1153
	.loh AdrpLdr	Lloh1154, Lloh1155
	.loh AdrpAdd	Lloh1158, Lloh1159
	.loh AdrpLdr	Lloh1156, Lloh1157
	.loh AdrpLdr	Lloh1162, Lloh1163
	.loh AdrpAdd	Lloh1160, Lloh1161
	.loh AdrpAdd	Lloh1164, Lloh1165
	.loh AdrpAdd	Lloh1166, Lloh1167
	.loh AdrpAdd	Lloh1168, Lloh1169
	.loh AdrpAdd	Lloh1174, Lloh1175
	.loh AdrpAdd	Lloh1172, Lloh1173
	.loh AdrpAdd	Lloh1170, Lloh1171
	.loh AdrpAdd	Lloh1176, Lloh1177
	.loh AdrpAdd	Lloh1178, Lloh1179
	.loh AdrpAdd	Lloh1180, Lloh1181
	.loh AdrpAdd	Lloh1182, Lloh1183
	.loh AdrpAdd	Lloh1184, Lloh1185
	.loh AdrpAdd	Lloh1186, Lloh1187
	.loh AdrpAdd	Lloh1188, Lloh1189
	.loh AdrpLdr	Lloh1192, Lloh1193
	.loh AdrpAdd	Lloh1190, Lloh1191
	.loh AdrpAdd	Lloh1196, Lloh1197
	.loh AdrpAdd	Lloh1194, Lloh1195
	.loh AdrpLdr	Lloh1200, Lloh1201
	.loh AdrpAdrp	Lloh1198, Lloh1200
	.loh AdrpLdr	Lloh1198, Lloh1199
	.loh AdrpAdd	Lloh1208, Lloh1209
	.loh AdrpLdr	Lloh1206, Lloh1207
	.loh AdrpAdrp	Lloh1204, Lloh1206
	.loh AdrpLdr	Lloh1204, Lloh1205
	.loh AdrpAdd	Lloh1202, Lloh1203
	.loh AdrpLdr	Lloh1214, Lloh1215
	.loh AdrpAdd	Lloh1212, Lloh1213
	.loh AdrpAdd	Lloh1210, Lloh1211
	.loh AdrpAdd	Lloh1218, Lloh1219
	.loh AdrpLdr	Lloh1216, Lloh1217
	.loh AdrpLdr	Lloh1222, Lloh1223
	.loh AdrpAdrp	Lloh1220, Lloh1222
	.loh AdrpLdr	Lloh1220, Lloh1221
	.loh AdrpLdr	Lloh1230, Lloh1231
	.loh AdrpLdr	Lloh1228, Lloh1229
	.loh AdrpAdrp	Lloh1226, Lloh1228
	.loh AdrpLdr	Lloh1226, Lloh1227
	.loh AdrpLdr	Lloh1224, Lloh1225
	.loh AdrpAdd	Lloh1232, Lloh1233
	.loh AdrpAdd	Lloh1234, Lloh1235
	.loh AdrpAdd	Lloh1236, Lloh1237
	.loh AdrpAdd	Lloh1238, Lloh1239
	.loh AdrpAdd	Lloh1240, Lloh1241
	.loh AdrpAdd	Lloh1242, Lloh1243
	.loh AdrpAdd	Lloh1244, Lloh1245
	.loh AdrpAdd	Lloh1246, Lloh1247
	.loh AdrpAdd	Lloh1248, Lloh1249
	.loh AdrpLdr	Lloh1250, Lloh1251
	.loh AdrpLdr	Lloh1252, Lloh1253
	.loh AdrpAdd	Lloh1254, Lloh1255
	.loh AdrpAdd	Lloh1256, Lloh1257
	.loh AdrpAdd	Lloh1258, Lloh1259
	.loh AdrpAdd	Lloh1260, Lloh1261
	.loh AdrpAdd	Lloh1262, Lloh1263
	.loh AdrpAdd	Lloh1264, Lloh1265
	.loh AdrpAdd	Lloh1266, Lloh1267
	.loh AdrpAdd	Lloh1268, Lloh1269
	.loh AdrpAdd	Lloh1270, Lloh1271
	.loh AdrpAdd	Lloh1272, Lloh1273
	.loh AdrpAdd	Lloh1274, Lloh1275
	.loh AdrpAdd	Lloh1276, Lloh1277
	.loh AdrpAdd	Lloh1278, Lloh1279
	.loh AdrpAdd	Lloh1280, Lloh1281
	.loh AdrpAdd	Lloh1282, Lloh1283
	.loh AdrpAdd	Lloh1284, Lloh1285
	.loh AdrpAdd	Lloh1286, Lloh1287
	.loh AdrpAdd	Lloh1288, Lloh1289
	.loh AdrpAdd	Lloh1290, Lloh1291
	.loh AdrpAdd	Lloh1292, Lloh1293
	.loh AdrpAdd	Lloh1294, Lloh1295
	.loh AdrpAdd	Lloh1296, Lloh1297
	.loh AdrpAdd	Lloh1298, Lloh1299
	.loh AdrpLdr	Lloh1300, Lloh1301
	.loh AdrpLdr	Lloh1302, Lloh1303
	.loh AdrpLdr	Lloh1304, Lloh1305
	.loh AdrpLdr	Lloh1306, Lloh1307
	.loh AdrpLdr	Lloh1308, Lloh1309
	.loh AdrpLdr	Lloh1310, Lloh1311
	.loh AdrpLdr	Lloh1312, Lloh1313
	.loh AdrpLdr	Lloh1314, Lloh1315
	.loh AdrpLdr	Lloh1316, Lloh1317
	.loh AdrpLdr	Lloh1318, Lloh1319
	.loh AdrpLdr	Lloh1320, Lloh1321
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
	.loh AdrpLdr	Lloh1346, Lloh1347
	.loh AdrpLdr	Lloh1352, Lloh1353
	.loh AdrpAdd	Lloh1350, Lloh1351
	.loh AdrpAdd	Lloh1348, Lloh1349
	.loh AdrpLdr	Lloh1358, Lloh1359
	.loh AdrpAdd	Lloh1356, Lloh1357
	.loh AdrpAdd	Lloh1354, Lloh1355
	.loh AdrpAdd	Lloh1362, Lloh1363
	.loh AdrpAdd	Lloh1360, Lloh1361
	.loh AdrpAdd	Lloh1366, Lloh1367
	.loh AdrpLdr	Lloh1364, Lloh1365
	.loh AdrpAdd	Lloh1368, Lloh1369
	.loh AdrpAdd	Lloh1370, Lloh1371
	.loh AdrpAdd	Lloh1372, Lloh1373
	.loh AdrpAdd	Lloh1376, Lloh1377
	.loh AdrpLdr	Lloh1374, Lloh1375
	.loh AdrpAdd	Lloh1380, Lloh1381
	.loh AdrpLdr	Lloh1378, Lloh1379
	.loh AdrpAdd	Lloh1384, Lloh1385
	.loh AdrpLdr	Lloh1382, Lloh1383
	.loh AdrpAdd	Lloh1388, Lloh1389
	.loh AdrpLdr	Lloh1386, Lloh1387
	.loh AdrpAdd	Lloh1395, Lloh1396
	.loh AdrpAdd	Lloh1393, Lloh1394
	.loh AdrpAdd	Lloh1391, Lloh1392
	.loh AdrpAdrp	Lloh1390, Lloh1391
	.loh AdrpAdd	Lloh1397, Lloh1398
	.loh AdrpAdd	Lloh1401, Lloh1402
	.loh AdrpAdd	Lloh1399, Lloh1400
	.loh AdrpAdd	Lloh1403, Lloh1404
	.loh AdrpLdr	Lloh1405, Lloh1406
	.loh AdrpAdd	Lloh1407, Lloh1408
	.loh AdrpAdd	Lloh1409, Lloh1410
	.loh AdrpAdd	Lloh1411, Lloh1412
	.loh AdrpAdd	Lloh1413, Lloh1414
	.loh AdrpAdd	Lloh1415, Lloh1416
	.loh AdrpAdd	Lloh1419, Lloh1420
	.loh AdrpAdd	Lloh1417, Lloh1418
	.loh AdrpAdd	Lloh1421, Lloh1422
	.loh AdrpAdd	Lloh1423, Lloh1424
	.loh AdrpLdr	Lloh1425, Lloh1426
	.loh AdrpLdr	Lloh1429, Lloh1430
	.loh AdrpAdrp	Lloh1427, Lloh1429
	.loh AdrpLdr	Lloh1427, Lloh1428
	.loh AdrpLdr	Lloh1431, Lloh1432
	.loh AdrpAdd	Lloh1435, Lloh1436
	.loh AdrpLdr	Lloh1433, Lloh1434
	.loh AdrpLdr	Lloh1437, Lloh1438
	.loh AdrpAdd	Lloh1439, Lloh1440
	.loh AdrpAdd	Lloh1441, Lloh1442
	.loh AdrpAdd	Lloh1445, Lloh1446
	.loh AdrpAdd	Lloh1443, Lloh1444
	.loh AdrpLdr	Lloh1447, Lloh1448
	.loh AdrpAdd	Lloh1449, Lloh1450
	.loh AdrpAdd	Lloh1451, Lloh1452
	.loh AdrpAdd	Lloh1453, Lloh1454
	.loh AdrpLdr	Lloh1455, Lloh1456
	.loh AdrpAdd	Lloh1457, Lloh1458
	.loh AdrpLdr	Lloh1459, Lloh1460
	.loh AdrpAdd	Lloh1461, Lloh1462
	.loh AdrpLdr	Lloh1463, Lloh1464
	.loh AdrpAdd	Lloh1465, Lloh1466
	.loh AdrpLdr	Lloh1467, Lloh1468
	.loh AdrpAdd	Lloh1469, Lloh1470
	.loh AdrpAdd	Lloh1471, Lloh1472
	.loh AdrpLdr	Lloh1477, Lloh1478
	.loh AdrpAdrp	Lloh1475, Lloh1477
	.loh AdrpLdr	Lloh1475, Lloh1476
	.loh AdrpAdd	Lloh1473, Lloh1474
	.loh AdrpLdr	Lloh1481, Lloh1482
	.loh AdrpAdd	Lloh1479, Lloh1480
	.loh AdrpLdr	Lloh1485, Lloh1486
	.loh AdrpAdd	Lloh1483, Lloh1484
	.loh AdrpLdr	Lloh1489, Lloh1490
	.loh AdrpAdd	Lloh1487, Lloh1488
	.loh AdrpLdr	Lloh1493, Lloh1494
	.loh AdrpAdd	Lloh1491, Lloh1492
	.loh AdrpLdr	Lloh1497, Lloh1498
	.loh AdrpAdd	Lloh1495, Lloh1496
	.loh AdrpLdr	Lloh1501, Lloh1502
	.loh AdrpAdd	Lloh1499, Lloh1500
	.loh AdrpLdr	Lloh1503, Lloh1504
	.loh AdrpAdd	Lloh1505, Lloh1506
	.loh AdrpAdd	Lloh1507, Lloh1508
	.loh AdrpAdd	Lloh1511, Lloh1512
	.loh AdrpAdd	Lloh1509, Lloh1510
	.loh AdrpLdr	Lloh1513, Lloh1514
	.loh AdrpLdr	Lloh1515, Lloh1516
	.loh AdrpAdd	Lloh1517, Lloh1518
	.loh AdrpLdr	Lloh1521, Lloh1522
	.loh AdrpAdrp	Lloh1519, Lloh1521
	.loh AdrpLdr	Lloh1519, Lloh1520
	.loh AdrpAdd	Lloh1525, Lloh1526
	.loh AdrpLdr	Lloh1523, Lloh1524
	.loh AdrpAdd	Lloh1527, Lloh1528
	.loh AdrpAdd	Lloh1533, Lloh1534
	.loh AdrpLdr	Lloh1531, Lloh1532
	.loh AdrpAdrp	Lloh1529, Lloh1531
	.loh AdrpLdr	Lloh1529, Lloh1530
	.loh AdrpAdd	Lloh1535, Lloh1536
	.loh AdrpAdd	Lloh1541, Lloh1542
	.loh AdrpLdr	Lloh1539, Lloh1540
	.loh AdrpAdrp	Lloh1537, Lloh1539
	.loh AdrpLdr	Lloh1537, Lloh1538
	.loh AdrpLdr	Lloh1543, Lloh1544
	.loh AdrpAdd	Lloh1545, Lloh1546
Lfunc_end10:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table16:
Lexception10:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase10-Lttbaseref10
Lttbaseref10:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end10-Lcst_begin10
Lcst_begin10:
	.uleb128 Lfunc_begin10-Lfunc_begin10    ; >> Call Site 1 <<
	.uleb128 Ltmp1355-Lfunc_begin10         ;   Call between Lfunc_begin10 and Ltmp1355
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1355-Lfunc_begin10         ; >> Call Site 2 <<
	.uleb128 Ltmp1358-Ltmp1355              ;   Call between Ltmp1355 and Ltmp1358
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1358-Lfunc_begin10         ; >> Call Site 3 <<
	.uleb128 Ltmp804-Ltmp1358               ;   Call between Ltmp1358 and Ltmp804
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp804-Lfunc_begin10          ; >> Call Site 4 <<
	.uleb128 Ltmp805-Ltmp804                ;   Call between Ltmp804 and Ltmp805
	.uleb128 Ltmp1335-Lfunc_begin10         ;     jumps to Ltmp1335
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp806-Lfunc_begin10          ; >> Call Site 5 <<
	.uleb128 Ltmp809-Ltmp806                ;   Call between Ltmp806 and Ltmp809
	.uleb128 Ltmp810-Lfunc_begin10          ;     jumps to Ltmp810
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp811-Lfunc_begin10          ; >> Call Site 6 <<
	.uleb128 Ltmp812-Ltmp811                ;   Call between Ltmp811 and Ltmp812
	.uleb128 Ltmp815-Lfunc_begin10          ;     jumps to Ltmp815
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1333-Lfunc_begin10         ; >> Call Site 7 <<
	.uleb128 Ltmp1334-Ltmp1333              ;   Call between Ltmp1333 and Ltmp1334
	.uleb128 Ltmp1335-Lfunc_begin10         ;     jumps to Ltmp1335
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1334-Lfunc_begin10         ; >> Call Site 8 <<
	.uleb128 Ltmp813-Ltmp1334               ;   Call between Ltmp1334 and Ltmp813
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp813-Lfunc_begin10          ; >> Call Site 9 <<
	.uleb128 Ltmp814-Ltmp813                ;   Call between Ltmp813 and Ltmp814
	.uleb128 Ltmp815-Lfunc_begin10          ;     jumps to Ltmp815
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp816-Lfunc_begin10          ; >> Call Site 10 <<
	.uleb128 Ltmp817-Ltmp816                ;   Call between Ltmp816 and Ltmp817
	.uleb128 Ltmp818-Lfunc_begin10          ;     jumps to Ltmp818
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp819-Lfunc_begin10          ; >> Call Site 11 <<
	.uleb128 Ltmp828-Ltmp819                ;   Call between Ltmp819 and Ltmp828
	.uleb128 Ltmp829-Lfunc_begin10          ;     jumps to Ltmp829
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp830-Lfunc_begin10          ; >> Call Site 12 <<
	.uleb128 Ltmp831-Ltmp830                ;   Call between Ltmp830 and Ltmp831
	.uleb128 Ltmp832-Lfunc_begin10          ;     jumps to Ltmp832
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp831-Lfunc_begin10          ; >> Call Site 13 <<
	.uleb128 Ltmp833-Ltmp831                ;   Call between Ltmp831 and Ltmp833
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp833-Lfunc_begin10          ; >> Call Site 14 <<
	.uleb128 Ltmp868-Ltmp833                ;   Call between Ltmp833 and Ltmp868
	.uleb128 Ltmp869-Lfunc_begin10          ;     jumps to Ltmp869
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp870-Lfunc_begin10          ; >> Call Site 15 <<
	.uleb128 Ltmp907-Ltmp870                ;   Call between Ltmp870 and Ltmp907
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp908-Lfunc_begin10          ; >> Call Site 16 <<
	.uleb128 Ltmp909-Ltmp908                ;   Call between Ltmp908 and Ltmp909
	.uleb128 Ltmp910-Lfunc_begin10          ;     jumps to Ltmp910
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp966-Lfunc_begin10          ; >> Call Site 17 <<
	.uleb128 Ltmp973-Ltmp966                ;   Call between Ltmp966 and Ltmp973
	.uleb128 Ltmp1087-Lfunc_begin10         ;     jumps to Ltmp1087
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp973-Lfunc_begin10          ; >> Call Site 18 <<
	.uleb128 Ltmp974-Ltmp973                ;   Call between Ltmp973 and Ltmp974
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp974-Lfunc_begin10          ; >> Call Site 19 <<
	.uleb128 Ltmp914-Ltmp974                ;   Call between Ltmp974 and Ltmp914
	.uleb128 Ltmp1087-Lfunc_begin10         ;     jumps to Ltmp1087
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp914-Lfunc_begin10          ; >> Call Site 20 <<
	.uleb128 Ltmp915-Ltmp914                ;   Call between Ltmp914 and Ltmp915
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp915-Lfunc_begin10          ; >> Call Site 21 <<
	.uleb128 Ltmp1007-Ltmp915               ;   Call between Ltmp915 and Ltmp1007
	.uleb128 Ltmp1087-Lfunc_begin10         ;     jumps to Ltmp1087
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1008-Lfunc_begin10         ; >> Call Site 22 <<
	.uleb128 Ltmp1011-Ltmp1008              ;   Call between Ltmp1008 and Ltmp1011
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp925-Lfunc_begin10          ; >> Call Site 23 <<
	.uleb128 Ltmp926-Ltmp925                ;   Call between Ltmp925 and Ltmp926
	.uleb128 Ltmp1087-Lfunc_begin10         ;     jumps to Ltmp1087
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp927-Lfunc_begin10          ; >> Call Site 24 <<
	.uleb128 Ltmp928-Ltmp927                ;   Call between Ltmp927 and Ltmp928
	.uleb128 Ltmp929-Lfunc_begin10          ;     jumps to Ltmp929
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp930-Lfunc_begin10          ; >> Call Site 25 <<
	.uleb128 Ltmp935-Ltmp930                ;   Call between Ltmp930 and Ltmp935
	.uleb128 Ltmp936-Lfunc_begin10          ;     jumps to Ltmp936
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp921-Lfunc_begin10          ; >> Call Site 26 <<
	.uleb128 Ltmp924-Ltmp921                ;   Call between Ltmp921 and Ltmp924
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1012-Lfunc_begin10         ; >> Call Site 27 <<
	.uleb128 Ltmp1015-Ltmp1012              ;   Call between Ltmp1012 and Ltmp1015
	.uleb128 Ltmp1087-Lfunc_begin10         ;     jumps to Ltmp1087
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1016-Lfunc_begin10         ; >> Call Site 28 <<
	.uleb128 Ltmp1023-Ltmp1016              ;   Call between Ltmp1016 and Ltmp1023
	.uleb128 Ltmp1024-Lfunc_begin10         ;     jumps to Ltmp1024
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1025-Lfunc_begin10         ; >> Call Site 29 <<
	.uleb128 Ltmp1046-Ltmp1025              ;   Call between Ltmp1025 and Ltmp1046
	.uleb128 Ltmp1099-Lfunc_begin10         ;     jumps to Ltmp1099
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1047-Lfunc_begin10         ; >> Call Site 30 <<
	.uleb128 Ltmp1050-Ltmp1047              ;   Call between Ltmp1047 and Ltmp1050
	.uleb128 Ltmp1096-Lfunc_begin10         ;     jumps to Ltmp1096
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1051-Lfunc_begin10         ; >> Call Site 31 <<
	.uleb128 Ltmp1056-Ltmp1051              ;   Call between Ltmp1051 and Ltmp1056
	.uleb128 Ltmp1087-Lfunc_begin10         ;     jumps to Ltmp1087
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1056-Lfunc_begin10         ; >> Call Site 32 <<
	.uleb128 Ltmp1063-Ltmp1056              ;   Call between Ltmp1056 and Ltmp1063
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1063-Lfunc_begin10         ; >> Call Site 33 <<
	.uleb128 Ltmp1078-Ltmp1063              ;   Call between Ltmp1063 and Ltmp1078
	.uleb128 Ltmp1087-Lfunc_begin10         ;     jumps to Ltmp1087
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp978-Lfunc_begin10          ; >> Call Site 34 <<
	.uleb128 Ltmp981-Ltmp978                ;   Call between Ltmp978 and Ltmp981
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp937-Lfunc_begin10          ; >> Call Site 35 <<
	.uleb128 Ltmp938-Ltmp937                ;   Call between Ltmp937 and Ltmp938
	.uleb128 Ltmp939-Lfunc_begin10          ;     jumps to Ltmp939
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp938-Lfunc_begin10          ; >> Call Site 36 <<
	.uleb128 Ltmp940-Ltmp938                ;   Call between Ltmp938 and Ltmp940
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp940-Lfunc_begin10          ; >> Call Site 37 <<
	.uleb128 Ltmp941-Ltmp940                ;   Call between Ltmp940 and Ltmp941
	.uleb128 Ltmp942-Lfunc_begin10          ;     jumps to Ltmp942
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp950-Lfunc_begin10          ; >> Call Site 38 <<
	.uleb128 Ltmp953-Ltmp950                ;   Call between Ltmp950 and Ltmp953
	.uleb128 Ltmp954-Lfunc_begin10          ;     jumps to Ltmp954
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp962-Lfunc_begin10          ; >> Call Site 39 <<
	.uleb128 Ltmp965-Ltmp962                ;   Call between Ltmp962 and Ltmp965
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1097-Lfunc_begin10         ; >> Call Site 40 <<
	.uleb128 Ltmp1098-Ltmp1097              ;   Call between Ltmp1097 and Ltmp1098
	.uleb128 Ltmp1099-Lfunc_begin10         ;     jumps to Ltmp1099
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1090-Lfunc_begin10         ; >> Call Site 41 <<
	.uleb128 Ltmp1095-Ltmp1090              ;   Call between Ltmp1090 and Ltmp1095
	.uleb128 Ltmp1096-Lfunc_begin10         ;     jumps to Ltmp1096
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1095-Lfunc_begin10         ; >> Call Site 42 <<
	.uleb128 Ltmp1112-Ltmp1095              ;   Call between Ltmp1095 and Ltmp1112
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1112-Lfunc_begin10         ; >> Call Site 43 <<
	.uleb128 Ltmp1117-Ltmp1112              ;   Call between Ltmp1112 and Ltmp1117
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1117-Lfunc_begin10         ; >> Call Site 44 <<
	.uleb128 Ltmp1118-Ltmp1117              ;   Call between Ltmp1117 and Ltmp1118
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1118-Lfunc_begin10         ; >> Call Site 45 <<
	.uleb128 Ltmp1127-Ltmp1118              ;   Call between Ltmp1118 and Ltmp1127
	.uleb128 Ltmp1128-Lfunc_begin10         ;     jumps to Ltmp1128
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1129-Lfunc_begin10         ; >> Call Site 46 <<
	.uleb128 Ltmp1132-Ltmp1129              ;   Call between Ltmp1129 and Ltmp1132
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1132-Lfunc_begin10         ; >> Call Site 47 <<
	.uleb128 Ltmp1133-Ltmp1132              ;   Call between Ltmp1132 and Ltmp1133
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1133-Lfunc_begin10         ; >> Call Site 48 <<
	.uleb128 Ltmp1138-Ltmp1133              ;   Call between Ltmp1133 and Ltmp1138
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1079-Lfunc_begin10         ; >> Call Site 49 <<
	.uleb128 Ltmp1086-Ltmp1079              ;   Call between Ltmp1079 and Ltmp1086
	.uleb128 Ltmp1087-Lfunc_begin10         ;     jumps to Ltmp1087
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1088-Lfunc_begin10         ; >> Call Site 50 <<
	.uleb128 Ltmp1089-Ltmp1088              ;   Call between Ltmp1088 and Ltmp1089
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1057-Lfunc_begin10         ; >> Call Site 51 <<
	.uleb128 Ltmp1074-Ltmp1057              ;   Call between Ltmp1057 and Ltmp1074
	.uleb128 Ltmp1087-Lfunc_begin10         ;     jumps to Ltmp1087
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1074-Lfunc_begin10         ; >> Call Site 52 <<
	.uleb128 Ltmp943-Ltmp1074               ;   Call between Ltmp1074 and Ltmp943
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp943-Lfunc_begin10          ; >> Call Site 53 <<
	.uleb128 Ltmp944-Ltmp943                ;   Call between Ltmp943 and Ltmp944
	.uleb128 Ltmp945-Lfunc_begin10          ;     jumps to Ltmp945
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp946-Lfunc_begin10          ; >> Call Site 54 <<
	.uleb128 Ltmp949-Ltmp946                ;   Call between Ltmp946 and Ltmp949
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp949-Lfunc_begin10          ; >> Call Site 55 <<
	.uleb128 Ltmp1100-Ltmp949               ;   Call between Ltmp949 and Ltmp1100
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1100-Lfunc_begin10         ; >> Call Site 56 <<
	.uleb128 Ltmp1101-Ltmp1100              ;   Call between Ltmp1100 and Ltmp1101
	.uleb128 Ltmp1102-Lfunc_begin10         ;     jumps to Ltmp1102
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1108-Lfunc_begin10         ; >> Call Site 57 <<
	.uleb128 Ltmp1111-Ltmp1108              ;   Call between Ltmp1108 and Ltmp1111
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1111-Lfunc_begin10         ; >> Call Site 58 <<
	.uleb128 Ltmp955-Ltmp1111               ;   Call between Ltmp1111 and Ltmp955
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp955-Lfunc_begin10          ; >> Call Site 59 <<
	.uleb128 Ltmp956-Ltmp955                ;   Call between Ltmp955 and Ltmp956
	.uleb128 Ltmp957-Lfunc_begin10          ;     jumps to Ltmp957
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp958-Lfunc_begin10          ; >> Call Site 60 <<
	.uleb128 Ltmp961-Ltmp958                ;   Call between Ltmp958 and Ltmp961
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp961-Lfunc_begin10          ; >> Call Site 61 <<
	.uleb128 Ltmp1103-Ltmp961               ;   Call between Ltmp961 and Ltmp1103
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1103-Lfunc_begin10         ; >> Call Site 62 <<
	.uleb128 Ltmp1104-Ltmp1103              ;   Call between Ltmp1103 and Ltmp1104
	.uleb128 Ltmp1105-Lfunc_begin10         ;     jumps to Ltmp1105
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1106-Lfunc_begin10         ; >> Call Site 63 <<
	.uleb128 Ltmp1107-Ltmp1106              ;   Call between Ltmp1106 and Ltmp1107
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1107-Lfunc_begin10         ; >> Call Site 64 <<
	.uleb128 Ltmp1139-Ltmp1107              ;   Call between Ltmp1107 and Ltmp1139
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1139-Lfunc_begin10         ; >> Call Site 65 <<
	.uleb128 Ltmp1142-Ltmp1139              ;   Call between Ltmp1139 and Ltmp1142
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1143-Lfunc_begin10         ; >> Call Site 66 <<
	.uleb128 Ltmp1144-Ltmp1143              ;   Call between Ltmp1143 and Ltmp1144
	.uleb128 Ltmp1145-Lfunc_begin10         ;     jumps to Ltmp1145
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1202-Lfunc_begin10         ; >> Call Site 67 <<
	.uleb128 Ltmp1149-Ltmp1202              ;   Call between Ltmp1202 and Ltmp1149
	.uleb128 Ltmp1206-Lfunc_begin10         ;     jumps to Ltmp1206
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1150-Lfunc_begin10         ; >> Call Site 68 <<
	.uleb128 Ltmp1151-Ltmp1150              ;   Call between Ltmp1150 and Ltmp1151
	.uleb128 Ltmp1219-Lfunc_begin10         ;     jumps to Ltmp1219
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1151-Lfunc_begin10         ; >> Call Site 69 <<
	.uleb128 Ltmp1194-Ltmp1151              ;   Call between Ltmp1151 and Ltmp1194
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1194-Lfunc_begin10         ; >> Call Site 70 <<
	.uleb128 Ltmp1195-Ltmp1194              ;   Call between Ltmp1194 and Ltmp1195
	.uleb128 Ltmp1219-Lfunc_begin10         ;     jumps to Ltmp1219
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1196-Lfunc_begin10         ; >> Call Site 71 <<
	.uleb128 Ltmp1197-Ltmp1196              ;   Call between Ltmp1196 and Ltmp1197
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1198-Lfunc_begin10         ; >> Call Site 72 <<
	.uleb128 Ltmp1201-Ltmp1198              ;   Call between Ltmp1198 and Ltmp1201
	.uleb128 Ltmp1219-Lfunc_begin10         ;     jumps to Ltmp1219
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1204-Lfunc_begin10         ; >> Call Site 73 <<
	.uleb128 Ltmp1205-Ltmp1204              ;   Call between Ltmp1204 and Ltmp1205
	.uleb128 Ltmp1206-Lfunc_begin10         ;     jumps to Ltmp1206
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1207-Lfunc_begin10         ; >> Call Site 74 <<
	.uleb128 Ltmp1208-Ltmp1207              ;   Call between Ltmp1207 and Ltmp1208
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1209-Lfunc_begin10         ; >> Call Site 75 <<
	.uleb128 Ltmp1218-Ltmp1209              ;   Call between Ltmp1209 and Ltmp1218
	.uleb128 Ltmp1219-Lfunc_begin10         ;     jumps to Ltmp1219
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1220-Lfunc_begin10         ; >> Call Site 76 <<
	.uleb128 Ltmp1221-Ltmp1220              ;   Call between Ltmp1220 and Ltmp1221
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1221-Lfunc_begin10         ; >> Call Site 77 <<
	.uleb128 Ltmp1222-Ltmp1221              ;   Call between Ltmp1221 and Ltmp1222
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1222-Lfunc_begin10         ; >> Call Site 78 <<
	.uleb128 Ltmp1223-Ltmp1222              ;   Call between Ltmp1222 and Ltmp1223
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1224-Lfunc_begin10         ; >> Call Site 79 <<
	.uleb128 Ltmp1229-Ltmp1224              ;   Call between Ltmp1224 and Ltmp1229
	.uleb128 Ltmp1320-Lfunc_begin10         ;     jumps to Ltmp1320
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1230-Lfunc_begin10         ; >> Call Site 80 <<
	.uleb128 Ltmp1231-Ltmp1230              ;   Call between Ltmp1230 and Ltmp1231
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1232-Lfunc_begin10         ; >> Call Site 81 <<
	.uleb128 Ltmp1237-Ltmp1232              ;   Call between Ltmp1232 and Ltmp1237
	.uleb128 Ltmp1320-Lfunc_begin10         ;     jumps to Ltmp1320
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1238-Lfunc_begin10         ; >> Call Site 82 <<
	.uleb128 Ltmp1239-Ltmp1238              ;   Call between Ltmp1238 and Ltmp1239
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1240-Lfunc_begin10         ; >> Call Site 83 <<
	.uleb128 Ltmp1249-Ltmp1240              ;   Call between Ltmp1240 and Ltmp1249
	.uleb128 Ltmp1320-Lfunc_begin10         ;     jumps to Ltmp1320
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1250-Lfunc_begin10         ; >> Call Site 84 <<
	.uleb128 Ltmp1251-Ltmp1250              ;   Call between Ltmp1250 and Ltmp1251
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1252-Lfunc_begin10         ; >> Call Site 85 <<
	.uleb128 Ltmp1259-Ltmp1252              ;   Call between Ltmp1252 and Ltmp1259
	.uleb128 Ltmp1320-Lfunc_begin10         ;     jumps to Ltmp1320
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1260-Lfunc_begin10         ; >> Call Site 86 <<
	.uleb128 Ltmp1261-Ltmp1260              ;   Call between Ltmp1260 and Ltmp1261
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1262-Lfunc_begin10         ; >> Call Site 87 <<
	.uleb128 Ltmp1265-Ltmp1262              ;   Call between Ltmp1262 and Ltmp1265
	.uleb128 Ltmp1320-Lfunc_begin10         ;     jumps to Ltmp1320
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1266-Lfunc_begin10         ; >> Call Site 88 <<
	.uleb128 Ltmp1267-Ltmp1266              ;   Call between Ltmp1266 and Ltmp1267
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1268-Lfunc_begin10         ; >> Call Site 89 <<
	.uleb128 Ltmp1271-Ltmp1268              ;   Call between Ltmp1268 and Ltmp1271
	.uleb128 Ltmp1320-Lfunc_begin10         ;     jumps to Ltmp1320
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1272-Lfunc_begin10         ; >> Call Site 90 <<
	.uleb128 Ltmp1273-Ltmp1272              ;   Call between Ltmp1272 and Ltmp1273
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1274-Lfunc_begin10         ; >> Call Site 91 <<
	.uleb128 Ltmp1277-Ltmp1274              ;   Call between Ltmp1274 and Ltmp1277
	.uleb128 Ltmp1320-Lfunc_begin10         ;     jumps to Ltmp1320
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1278-Lfunc_begin10         ; >> Call Site 92 <<
	.uleb128 Ltmp1279-Ltmp1278              ;   Call between Ltmp1278 and Ltmp1279
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1280-Lfunc_begin10         ; >> Call Site 93 <<
	.uleb128 Ltmp1299-Ltmp1280              ;   Call between Ltmp1280 and Ltmp1299
	.uleb128 Ltmp1320-Lfunc_begin10         ;     jumps to Ltmp1320
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1300-Lfunc_begin10         ; >> Call Site 94 <<
	.uleb128 Ltmp1315-Ltmp1300              ;   Call between Ltmp1300 and Ltmp1315
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1316-Lfunc_begin10         ; >> Call Site 95 <<
	.uleb128 Ltmp1319-Ltmp1316              ;   Call between Ltmp1316 and Ltmp1319
	.uleb128 Ltmp1320-Lfunc_begin10         ;     jumps to Ltmp1320
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1321-Lfunc_begin10         ; >> Call Site 96 <<
	.uleb128 Ltmp1354-Ltmp1321              ;   Call between Ltmp1321 and Ltmp1354
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1152-Lfunc_begin10         ; >> Call Site 97 <<
	.uleb128 Ltmp1153-Ltmp1152              ;   Call between Ltmp1152 and Ltmp1153
	.uleb128 Ltmp1189-Lfunc_begin10         ;     jumps to Ltmp1189
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1153-Lfunc_begin10         ; >> Call Site 98 <<
	.uleb128 Ltmp1154-Ltmp1153              ;   Call between Ltmp1153 and Ltmp1154
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1154-Lfunc_begin10         ; >> Call Site 99 <<
	.uleb128 Ltmp1155-Ltmp1154              ;   Call between Ltmp1154 and Ltmp1155
	.uleb128 Ltmp1156-Lfunc_begin10         ;     jumps to Ltmp1156
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1157-Lfunc_begin10         ; >> Call Site 100 <<
	.uleb128 Ltmp1162-Ltmp1157              ;   Call between Ltmp1157 and Ltmp1162
	.uleb128 Ltmp1173-Lfunc_begin10         ;     jumps to Ltmp1173
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1163-Lfunc_begin10         ; >> Call Site 101 <<
	.uleb128 Ltmp1164-Ltmp1163              ;   Call between Ltmp1163 and Ltmp1164
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1165-Lfunc_begin10         ; >> Call Site 102 <<
	.uleb128 Ltmp1172-Ltmp1165              ;   Call between Ltmp1165 and Ltmp1172
	.uleb128 Ltmp1173-Lfunc_begin10         ;     jumps to Ltmp1173
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1174-Lfunc_begin10         ; >> Call Site 103 <<
	.uleb128 Ltmp1179-Ltmp1174              ;   Call between Ltmp1174 and Ltmp1179
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1180-Lfunc_begin10         ; >> Call Site 104 <<
	.uleb128 Ltmp1181-Ltmp1180              ;   Call between Ltmp1180 and Ltmp1181
	.uleb128 Ltmp1182-Lfunc_begin10         ;     jumps to Ltmp1182
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1183-Lfunc_begin10         ; >> Call Site 105 <<
	.uleb128 Ltmp1184-Ltmp1183              ;   Call between Ltmp1183 and Ltmp1184
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1185-Lfunc_begin10         ; >> Call Site 106 <<
	.uleb128 Ltmp1188-Ltmp1185              ;   Call between Ltmp1185 and Ltmp1188
	.uleb128 Ltmp1189-Lfunc_begin10         ;     jumps to Ltmp1189
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1190-Lfunc_begin10         ; >> Call Site 107 <<
	.uleb128 Ltmp1193-Ltmp1190              ;   Call between Ltmp1190 and Ltmp1193
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1193-Lfunc_begin10         ; >> Call Site 108 <<
	.uleb128 Ltmp1336-Ltmp1193              ;   Call between Ltmp1193 and Ltmp1336
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1336-Lfunc_begin10         ; >> Call Site 109 <<
	.uleb128 Ltmp1339-Ltmp1336              ;   Call between Ltmp1336 and Ltmp1339
	.uleb128 Ltmp1346-Lfunc_begin10         ;     jumps to Ltmp1346
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1340-Lfunc_begin10         ; >> Call Site 110 <<
	.uleb128 Ltmp1341-Ltmp1340              ;   Call between Ltmp1340 and Ltmp1341
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1342-Lfunc_begin10         ; >> Call Site 111 <<
	.uleb128 Ltmp1345-Ltmp1342              ;   Call between Ltmp1342 and Ltmp1345
	.uleb128 Ltmp1346-Lfunc_begin10         ;     jumps to Ltmp1346
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1347-Lfunc_begin10         ; >> Call Site 112 <<
	.uleb128 Ltmp1350-Ltmp1347              ;   Call between Ltmp1347 and Ltmp1350
	.uleb128 Ltmp1359-Lfunc_begin10         ;     jumps to Ltmp1359
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1350-Lfunc_begin10         ; >> Call Site 113 <<
	.uleb128 Lfunc_end10-Ltmp1350           ;   Call between Ltmp1350 and Lfunc_end10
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
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2018:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2018
Lttbase10:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function touchinject_tap_ex
lCPI17_0:
	.quad	0x408f400000000000              ; double 1000
lCPI17_1:
	.quad	0x412e848000000000              ; double 1.0E+6
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchinject_tap_ex
	.p2align	2
_touchinject_tap_ex:                    ; @touchinject_tap_ex
Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception11
; %bb.0:
	pacibsp
	sub	sp, sp, #208
	stp	d11, d10, [sp, #80]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #96]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #112]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #128]            ; 16-byte Folded Spill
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
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	mov	x20, x2
	mov	x19, x1
	mov	x23, x0
	mov.16b	v8, v2
	mov.16b	v10, v1
	mov.16b	v11, v0
Lloh1547:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1548:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1549:
	ldr	x8, [x8]
	str	x8, [sp, #72]
	mov	x0, x1
	bl	_objc_retain
	mov	x0, x20
	bl	_objc_retain
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB17_3
; %bb.1:
Lloh1550:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1551:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1552:
	ldr	w8, [x8]
Lloh1553:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1554:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1555:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB17_5
; %bb.2:
Lloh1556:
	adrp	x0, l__unnamed_cfstring_.230@PAGE
Lloh1557:
	add	x0, x0, l__unnamed_cfstring_.230@PAGEOFF
	b	LBB17_4
LBB17_3:
Lloh1558:
	adrp	x0, l__unnamed_cfstring_.219@PAGE
Lloh1559:
	add	x0, x0, l__unnamed_cfstring_.219@PAGEOFF
LBB17_4:
	mov	x1, #0                          ; =0x0
	bl	_ti_error_result
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	LBB17_94
LBB17_5:
	mov.16b	v0, v8
	bl	_ti_clamp_duration
	mov.16b	v9, v0
Ltmp1360:
	mov	w0, #0                          ; =0x0
	mov.16b	v0, v11
	mov.16b	v1, v10
	mov	x1, x19
	mov	x2, x23
	mov	x3, x20
	mov	w4, #0                          ; =0x0
	bl	_ti_phase_impl
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1361:
; %bb.6:
	mov	x21, x0
Lloh1560:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.55@PAGE
Lloh1561:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.55@PAGEOFF]
Ltmp1362:
Lloh1562:
	adrp	x2, l__unnamed_cfstring_.11@PAGE
Lloh1563:
	add	x2, x2, l__unnamed_cfstring_.11@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1363:
; %bb.7:
	mov	x24, x0
Lloh1564:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.60@PAGE
Lloh1565:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.60@PAGEOFF]
Ltmp1364:
	mov	x1, x26
	bl	_objc_msgSend
Ltmp1365:
; %bb.8:
	mov	x25, x0
	mov	x0, x24
	bl	_objc_release
	tbz	w25, #0, LBB17_65
; %bb.9:
Ltmp1392:
Lloh1566:
	adrp	x2, l__unnamed_cfstring_.111@PAGE
Lloh1567:
	add	x2, x2, l__unnamed_cfstring_.111@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
Ltmp1393:
; %bb.10:
Lloh1568:
	adrp	x8, lCPI17_0@PAGE
Lloh1569:
	ldr	d0, [x8, lCPI17_0@PAGEOFF]
	fdiv	d1, d9, d0
	fcvtzs	d2, d1
	scvtf	d2, d2
	fmsub	d0, d2, d0, d9
Lloh1570:
	adrp	x8, lCPI17_1@PAGE
Lloh1571:
	ldr	d2, [x8, lCPI17_1@PAGEOFF]
	fmul	d0, d0, d2
	fcvtzs	x8, d0
	bic	x8, x8, x8, asr #63
	mov	w9, #51711                      ; =0xc9ff
	movk	w9, #15258, lsl #16
	cmp	x8, x9
	csel	x8, x8, x9, lt
	fcvtzs	x9, d1
	stp	x9, x8, [sp, #32]
Ltmp1395:
	add	x0, sp, #32
	mov	x1, #0                          ; =0x0
	bl	_nanosleep
Ltmp1396:
; %bb.11:
Lloh1572:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.261@PAGE
Lloh1573:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.261@PAGEOFF]
Ltmp1398:
	ldr	x24, [sp, #8]                   ; 8-byte Folded Reload
	mov	x0, x24
	bl	_objc_msgSend
Ltmp1399:
; %bb.12:
	cmp	x0, #0
	csel	x3, x20, x24, eq
Ltmp1400:
	mov	w0, #2                          ; =0x2
	mov.16b	v0, v11
	mov.16b	v1, v10
	mov	x1, x19
	mov	x2, x23
	mov	w4, #0                          ; =0x0
	bl	_ti_phase_impl
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1401:
; %bb.13:
Ltmp1403:
Lloh1574:
	adrp	x2, l__unnamed_cfstring_.11@PAGE
Lloh1575:
	add	x2, x2, l__unnamed_cfstring_.11@PAGEOFF
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1404:
; %bb.14:
Ltmp1405:
	mov	x23, x0
	mov	x1, x26
	bl	_objc_msgSend
	str	w0, [sp, #20]                   ; 4-byte Folded Spill
Ltmp1406:
; %bb.15:
Ltmp1407:
	mov	x0, x23
	bl	_objc_release
Ltmp1408:
; %bb.16:
	ldr	w8, [sp, #20]                   ; 4-byte Folded Reload
	cbz	w8, LBB17_19
; %bb.17:
Ltmp1409:
Lloh1576:
	adrp	x0, _gLock@PAGE
Lloh1577:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1410:
; %bb.18:
	adrp	x8, _gState@PAGE+48
	ldr	x9, [x8, _gState@PAGEOFF+48]
	add	x9, x9, #1
	str	x9, [x8, _gState@PAGEOFF+48]
Ltmp1411:
Lloh1578:
	adrp	x0, _gLock@PAGE
Lloh1579:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1412:
LBB17_19:
Lloh1580:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.51@PAGE
Lloh1581:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.51@PAGEOFF]
Lloh1582:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.263@PAGE
Lloh1583:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.263@PAGEOFF]
Ltmp1414:
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1415:
; %bb.20:
	mov	x23, x0
Lloh1584:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh1585:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Ltmp1416:
Lloh1586:
	adrp	x2, l__unnamed_cfstring_.235@PAGE
Lloh1587:
	add	x2, x2, l__unnamed_cfstring_.235@PAGEOFF
Lloh1588:
	adrp	x3, l__unnamed_cfstring_.238@PAGE
Lloh1589:
	add	x3, x3, l__unnamed_cfstring_.238@PAGEOFF
	mov	x1, x26
	bl	_objc_msgSend
Ltmp1417:
; %bb.21:
Lloh1590:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh1591:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh1592:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh1593:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
Ltmp1418:
	ldr	w2, [sp, #20]                   ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1419:
; %bb.22:
Ltmp1420:
	mov	x24, x0
Lloh1594:
	adrp	x3, l__unnamed_cfstring_.11@PAGE
Lloh1595:
	add	x3, x3, l__unnamed_cfstring_.11@PAGEOFF
	mov	x0, x23
	mov	x1, x26
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1421:
; %bb.23:
Ltmp1422:
	mov	x0, x24
	bl	_objc_release
Ltmp1423:
; %bb.24:
Ltmp1424:
Lloh1596:
	adrp	x2, l__unnamed_cfstring_.111@PAGE
Lloh1597:
	add	x2, x2, l__unnamed_cfstring_.111@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1425:
; %bb.25:
	mov	x24, x0
Lloh1598:
	adrp	x8, l__unnamed_cfstring_.114@PAGE
Lloh1599:
	add	x8, x8, l__unnamed_cfstring_.114@PAGEOFF
	cmp	x0, #0
	csel	x2, x8, x0, eq
Ltmp1426:
Lloh1600:
	adrp	x3, l__unnamed_cfstring_.111@PAGE
Lloh1601:
	add	x3, x3, l__unnamed_cfstring_.111@PAGEOFF
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
Ltmp1427:
; %bb.26:
Ltmp1428:
	mov	x0, x24
	bl	_objc_release
Ltmp1429:
; %bb.27:
Lloh1602:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh1603:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh1604:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh1605:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
Ltmp1430:
	mov	x1, x27
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1431:
; %bb.28:
Ltmp1432:
	mov	x24, x0
Lloh1606:
	adrp	x3, l__unnamed_cfstring_.241@PAGE
Lloh1607:
	add	x3, x3, l__unnamed_cfstring_.241@PAGEOFF
	mov	x0, x23
	mov	x1, x26
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1433:
; %bb.29:
Ltmp1434:
	mov	x0, x24
	bl	_objc_release
Ltmp1435:
; %bb.30:
Lloh1608:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh1609:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp1436:
	mov	x1, x27
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1437:
; %bb.31:
Ltmp1438:
	mov	x24, x0
Lloh1610:
	adrp	x3, l__unnamed_cfstring_.244@PAGE
Lloh1611:
	add	x3, x3, l__unnamed_cfstring_.244@PAGEOFF
	mov	x0, x23
	mov	x1, x26
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1439:
; %bb.32:
Ltmp1440:
	mov	x0, x24
	bl	_objc_release
Ltmp1441:
; %bb.33:
	ldr	x8, [sp, #24]                   ; 8-byte Folded Reload
	stp	x21, x8, [sp, #48]
Lloh1612:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.245@PAGE
Lloh1613:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.245@PAGEOFF]
Lloh1614:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.247@PAGE
Lloh1615:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.247@PAGEOFF]
Ltmp1442:
	add	x2, sp, #48
	mov	w3, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1443:
; %bb.34:
Ltmp1444:
	mov	x24, x0
Lloh1616:
	adrp	x3, l__unnamed_cfstring_.250@PAGE
Lloh1617:
	add	x3, x3, l__unnamed_cfstring_.250@PAGEOFF
	mov	x0, x23
	mov	x1, x26
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1445:
; %bb.35:
Ltmp1447:
	mov	x0, x24
	bl	_objc_release
Ltmp1448:
; %bb.36:
Ltmp1449:
Lloh1618:
	adrp	x2, l__unnamed_cfstring_.266@PAGE
Lloh1619:
	add	x2, x2, l__unnamed_cfstring_.266@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1450:
; %bb.37:
	mov	x28, x0
Lloh1620:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.268@PAGE
Lloh1621:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.268@PAGEOFF]
Ltmp1451:
	mov	x1, x24
	bl	_objc_msgSend
Ltmp1452:
; %bb.38:
Ltmp1453:
	mov	x27, x0
Lloh1622:
	adrp	x2, l__unnamed_cfstring_.266@PAGE
Lloh1623:
	add	x2, x2, l__unnamed_cfstring_.266@PAGEOFF
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1454:
; %bb.39:
Ltmp1455:
	mov	x25, x0
	mov	x1, x24
	bl	_objc_msgSend
Ltmp1456:
; %bb.40:
Ltmp1457:
	mov	x24, x0
	mov	x0, x25
	bl	_objc_release
Ltmp1458:
; %bb.41:
Ltmp1459:
	mov	x0, x28
	bl	_objc_release
Ltmp1460:
; %bb.42:
Lloh1624:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh1625:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh1626:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.65@PAGE
Lloh1627:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.65@PAGEOFF]
Ltmp1461:
	add	x2, x24, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1462:
; %bb.43:
Ltmp1463:
	mov	x24, x0
Lloh1628:
	adrp	x3, l__unnamed_cfstring_.266@PAGE
Lloh1629:
	add	x3, x3, l__unnamed_cfstring_.266@PAGEOFF
	mov	x0, x23
	mov	x1, x26
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1464:
; %bb.44:
Ltmp1466:
	mov	x0, x24
	bl	_objc_release
Ltmp1467:
; %bb.45:
Lloh1630:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1631:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1632:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1633:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1468:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1469:
; %bb.46:
Ltmp1470:
	mov	x28, x0
Lloh1634:
	adrp	x2, l__unnamed_cfstring_.271@PAGE
Lloh1635:
	add	x2, x2, l__unnamed_cfstring_.271@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1471:
; %bb.47:
	mov	x24, x0
Lloh1636:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.245@PAGE
Lloh1637:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.245@PAGEOFF]
Ltmp1472:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1473:
; %bb.48:
Ltmp1474:
	mov	x0, x24
	bl	_objc_opt_isKindOfClass
Ltmp1475:
; %bb.49:
Ltmp1476:
	mov	x25, x0
	mov	x0, x24
	bl	_objc_release
Ltmp1477:
; %bb.50:
	tbz	w25, #0, LBB17_54
; %bb.51:
Ltmp1478:
Lloh1638:
	adrp	x2, l__unnamed_cfstring_.271@PAGE
Lloh1639:
	add	x2, x2, l__unnamed_cfstring_.271@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1479:
; %bb.52:
	mov	x24, x0
Lloh1640:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.273@PAGE
Lloh1641:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.273@PAGEOFF]
Ltmp1480:
	mov	x0, x28
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1481:
; %bb.53:
Ltmp1482:
	mov	x0, x24
	bl	_objc_release
Ltmp1483:
LBB17_54:
Ltmp1484:
Lloh1642:
	adrp	x2, l__unnamed_cfstring_.271@PAGE
Lloh1643:
	add	x2, x2, l__unnamed_cfstring_.271@PAGEOFF
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1485:
; %bb.55:
	mov	x24, x0
Lloh1644:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.245@PAGE
Lloh1645:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.245@PAGEOFF]
Ltmp1486:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1487:
; %bb.56:
Ltmp1488:
	mov	x0, x24
	bl	_objc_opt_isKindOfClass
Ltmp1489:
; %bb.57:
Ltmp1490:
	mov	x25, x0
	mov	x0, x24
	bl	_objc_release
Ltmp1491:
; %bb.58:
	tbz	w25, #0, LBB17_62
; %bb.59:
Ltmp1492:
Lloh1646:
	adrp	x2, l__unnamed_cfstring_.271@PAGE
Lloh1647:
	add	x2, x2, l__unnamed_cfstring_.271@PAGEOFF
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1493:
; %bb.60:
	mov	x24, x0
Lloh1648:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.273@PAGE
Lloh1649:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.273@PAGEOFF]
Ltmp1494:
	mov	x0, x28
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1495:
; %bb.61:
Ltmp1496:
	mov	x0, x24
	bl	_objc_release
Ltmp1497:
LBB17_62:
Ltmp1498:
Lloh1650:
	adrp	x3, l__unnamed_cfstring_.271@PAGE
Lloh1651:
	add	x3, x3, l__unnamed_cfstring_.271@PAGEOFF
	mov	x0, x23
	mov	x1, x26
	mov	x2, x28
	bl	_objc_msgSend
Ltmp1499:
; %bb.63:
	ldr	w8, [sp, #20]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB17_77
; %bb.64:
Ltmp1508:
Lloh1652:
	adrp	x2, l__unnamed_cfstring_.114@PAGE
Lloh1653:
	add	x2, x2, l__unnamed_cfstring_.114@PAGEOFF
Lloh1654:
	adrp	x3, l__unnamed_cfstring_.14@PAGE
Lloh1655:
	add	x3, x3, l__unnamed_cfstring_.14@PAGEOFF
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
Ltmp1509:
	b	LBB17_81
LBB17_65:
Lloh1656:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.232@PAGE
Lloh1657:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.232@PAGEOFF]
Ltmp1367:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp1368:
; %bb.66:
	mov	x23, x0
Lloh1658:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh1659:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Ltmp1369:
Lloh1660:
	adrp	x2, l__unnamed_cfstring_.235@PAGE
Lloh1661:
	add	x2, x2, l__unnamed_cfstring_.235@PAGEOFF
Lloh1662:
	adrp	x3, l__unnamed_cfstring_.238@PAGE
Lloh1663:
	add	x3, x3, l__unnamed_cfstring_.238@PAGEOFF
	mov	x1, x25
	bl	_objc_msgSend
Ltmp1370:
; %bb.67:
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh1664:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh1665:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
Ltmp1371:
	mov	x1, x24
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1372:
; %bb.68:
Ltmp1373:
	mov	x26, x0
Lloh1666:
	adrp	x3, l__unnamed_cfstring_.241@PAGE
Lloh1667:
	add	x3, x3, l__unnamed_cfstring_.241@PAGEOFF
	mov	x0, x23
	mov	x1, x25
	mov	x2, x26
	bl	_objc_msgSend
Ltmp1374:
; %bb.69:
	mov	x0, x26
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp1375:
	mov	x1, x24
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1376:
; %bb.70:
Ltmp1377:
	mov	x24, x0
Lloh1668:
	adrp	x3, l__unnamed_cfstring_.244@PAGE
Lloh1669:
	add	x3, x3, l__unnamed_cfstring_.244@PAGEOFF
	mov	x0, x23
	mov	x1, x25
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1378:
; %bb.71:
	mov	x0, x24
	bl	_objc_release
	str	x21, [sp, #64]
Lloh1670:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.245@PAGE
Lloh1671:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.245@PAGEOFF]
Lloh1672:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.247@PAGE
Lloh1673:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.247@PAGEOFF]
Ltmp1379:
	add	x2, sp, #64
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1380:
; %bb.72:
Ltmp1381:
	mov	x24, x0
Lloh1674:
	adrp	x3, l__unnamed_cfstring_.250@PAGE
Lloh1675:
	add	x3, x3, l__unnamed_cfstring_.250@PAGEOFF
	mov	x0, x23
	mov	x1, x25
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1382:
; %bb.73:
Ltmp1383:
	mov	x0, x24
	bl	_objc_release
Ltmp1384:
; %bb.74:
Ltmp1385:
Lloh1676:
	adrp	x2, l__unnamed_cfstring_.253@PAGE
Lloh1677:
	add	x2, x2, l__unnamed_cfstring_.253@PAGEOFF
Lloh1678:
	adrp	x3, l__unnamed_cfstring_.256@PAGE
Lloh1679:
	add	x3, x3, l__unnamed_cfstring_.256@PAGEOFF
	mov	x0, x23
	mov	x1, x25
	bl	_objc_msgSend
Ltmp1386:
; %bb.75:
Ltmp1387:
Lloh1680:
	adrp	x2, l__unnamed_cfstring_.14@PAGE
Lloh1681:
	add	x2, x2, l__unnamed_cfstring_.14@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1388:
; %bb.76:
	mov	x22, x0
Lloh1682:
	adrp	x8, l__unnamed_cfstring_.259@PAGE
Lloh1683:
	add	x8, x8, l__unnamed_cfstring_.259@PAGEOFF
	cmp	x0, #0
	csel	x2, x8, x0, eq
Ltmp1389:
Lloh1684:
	adrp	x3, l__unnamed_cfstring_.14@PAGE
Lloh1685:
	add	x3, x3, l__unnamed_cfstring_.14@PAGEOFF
	mov	x0, x23
	mov	x1, x25
	bl	_objc_msgSend
Ltmp1390:
	b	LBB17_92
LBB17_77:
Ltmp1500:
Lloh1686:
	adrp	x2, l__unnamed_cfstring_.276@PAGE
Lloh1687:
	add	x2, x2, l__unnamed_cfstring_.276@PAGEOFF
Lloh1688:
	adrp	x3, l__unnamed_cfstring_.256@PAGE
Lloh1689:
	add	x3, x3, l__unnamed_cfstring_.256@PAGEOFF
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
Ltmp1501:
; %bb.78:
Ltmp1502:
Lloh1690:
	adrp	x2, l__unnamed_cfstring_.14@PAGE
Lloh1691:
	add	x2, x2, l__unnamed_cfstring_.14@PAGEOFF
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1503:
; %bb.79:
	mov	x24, x0
Lloh1692:
	adrp	x8, l__unnamed_cfstring_.279@PAGE
Lloh1693:
	add	x8, x8, l__unnamed_cfstring_.279@PAGEOFF
	cmp	x0, #0
	csel	x2, x8, x0, eq
Ltmp1504:
Lloh1694:
	adrp	x3, l__unnamed_cfstring_.14@PAGE
Lloh1695:
	add	x3, x3, l__unnamed_cfstring_.14@PAGEOFF
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
Ltmp1505:
; %bb.80:
Ltmp1506:
	mov	x0, x24
	bl	_objc_release
Ltmp1507:
LBB17_81:
Ltmp1510:
Lloh1696:
	adrp	x2, l__unnamed_cfstring_.200@PAGE
Lloh1697:
	add	x2, x2, l__unnamed_cfstring_.200@PAGEOFF
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1511:
; %bb.82:
	mov	x27, x0
	mov	x24, x0
	cbnz	x0, LBB17_85
; %bb.83:
Ltmp1512:
Lloh1698:
	adrp	x2, l__unnamed_cfstring_.200@PAGE
Lloh1699:
	add	x2, x2, l__unnamed_cfstring_.200@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1513:
; %bb.84:
	mov	x24, x0
LBB17_85:
Ltmp1514:
Lloh1700:
	adrp	x3, l__unnamed_cfstring_.200@PAGE
Lloh1701:
	add	x3, x3, l__unnamed_cfstring_.200@PAGEOFF
	mov	x0, x23
	mov	x1, x26
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1515:
; %bb.86:
	cbnz	x27, LBB17_88
; %bb.87:
Ltmp1532:
	mov	x0, x24
	bl	_objc_release
Ltmp1533:
LBB17_88:
Ltmp1534:
	mov	x0, x27
	bl	_objc_release
Ltmp1535:
; %bb.89:
Ltmp1536:
	mov	x0, x28
	bl	_objc_release
Ltmp1537:
; %bb.90:
Ltmp1538:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1539:
; %bb.91:
	ldr	x22, [sp, #8]                   ; 8-byte Folded Reload
LBB17_92:
Ltmp1540:
	mov	x0, x22
	bl	_objc_release
Ltmp1541:
; %bb.93:
Ltmp1542:
	mov	x0, x21
	bl	_objc_release
Ltmp1543:
LBB17_94:
Ltmp1544:
	mov	x0, x20
	bl	_objc_release
Ltmp1545:
; %bb.95:
Ltmp1546:
	mov	x0, x19
	bl	_objc_release
Ltmp1547:
; %bb.96:
	ldr	x8, [sp, #72]
Lloh1702:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1703:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1704:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB17_98
; %bb.97:
	mov	x0, x23
	ldp	x29, x30, [sp, #192]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #176]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #160]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #144]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #128]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #112]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #96]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #80]             ; 16-byte Folded Reload
	add	sp, sp, #208
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2019
	brk	#0xc471
Ltmp2019:
	b	_objc_autoreleaseReturnValue
LBB17_98:
	bl	___stack_chk_fail
LBB17_99:
Ltmp1397:
	b	LBB17_108
LBB17_100:
Ltmp1394:
	b	LBB17_108
LBB17_101:
Ltmp1402:
	b	LBB17_108
LBB17_102:
Ltmp1413:
	b	LBB17_108
LBB17_103:
Ltmp1465:
	b	LBB17_108
LBB17_104:
Ltmp1366:
	b	LBB17_108
LBB17_105:
Ltmp1391:
	b	LBB17_108
LBB17_106:
Ltmp1446:
	b	LBB17_108
LBB17_107:
Ltmp1516:
LBB17_108:
	mov	x21, x0
	cmp	w1, #1
	b.ne	LBB17_119
; %bb.109:
	mov	x0, x21
	bl	_objc_begin_catch
	mov	x21, x0
	bl	_objc_retain
Lloh1705:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1706:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Lloh1707:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.131@PAGE
Lloh1708:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.131@PAGEOFF]
Ltmp1517:
	str	x21, [sp]
Lloh1709:
	adrp	x2, l__unnamed_cfstring_.282@PAGE
Lloh1710:
	add	x2, x2, l__unnamed_cfstring_.282@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1518:
; %bb.110:
	mov	x22, x0
Lloh1711:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.870@PAGE
Lloh1712:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.870@PAGEOFF]
Ltmp1519:
	bl	_objc_msgSend
Ltmp1520:
; %bb.111:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
Ltmp1521:
	mov	x0, x8
	bl	_objc_release
Ltmp1522:
; %bb.112:
Ltmp1523:
	str	x21, [sp]
Lloh1713:
	adrp	x0, l__unnamed_cfstring_.285@PAGE
Lloh1714:
	add	x0, x0, l__unnamed_cfstring_.285@PAGEOFF
	bl	_rl_log
Ltmp1524:
; %bb.113:
Ltmp1525:
	mov	x0, x22
	mov	x1, #0                          ; =0x0
	bl	_ti_error_result
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1526:
; %bb.114:
Ltmp1528:
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
Ltmp1529:
; %bb.115:
Ltmp1530:
	mov	x0, x21
	bl	_objc_release
Ltmp1531:
; %bb.116:
	bl	_objc_end_catch
	b	LBB17_94
LBB17_117:
Ltmp1527:
	mov	x21, x0
	bl	_objc_end_catch
	b	LBB17_119
LBB17_118:
Ltmp1548:
	mov	x21, x0
LBB17_119:
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1547, Lloh1548, Lloh1549
	.loh AdrpLdrGotLdr	Lloh1553, Lloh1554, Lloh1555
	.loh AdrpLdrGotLdr	Lloh1550, Lloh1551, Lloh1552
	.loh AdrpAdd	Lloh1556, Lloh1557
	.loh AdrpAdd	Lloh1558, Lloh1559
	.loh AdrpAdd	Lloh1562, Lloh1563
	.loh AdrpLdr	Lloh1560, Lloh1561
	.loh AdrpLdr	Lloh1564, Lloh1565
	.loh AdrpAdd	Lloh1566, Lloh1567
	.loh AdrpLdr	Lloh1570, Lloh1571
	.loh AdrpAdrp	Lloh1568, Lloh1570
	.loh AdrpLdr	Lloh1568, Lloh1569
	.loh AdrpLdr	Lloh1572, Lloh1573
	.loh AdrpAdd	Lloh1574, Lloh1575
	.loh AdrpAdd	Lloh1576, Lloh1577
	.loh AdrpAdd	Lloh1578, Lloh1579
	.loh AdrpLdr	Lloh1582, Lloh1583
	.loh AdrpAdrp	Lloh1580, Lloh1582
	.loh AdrpLdr	Lloh1580, Lloh1581
	.loh AdrpAdd	Lloh1588, Lloh1589
	.loh AdrpAdd	Lloh1586, Lloh1587
	.loh AdrpLdr	Lloh1584, Lloh1585
	.loh AdrpLdr	Lloh1592, Lloh1593
	.loh AdrpAdrp	Lloh1590, Lloh1592
	.loh AdrpLdr	Lloh1590, Lloh1591
	.loh AdrpAdd	Lloh1594, Lloh1595
	.loh AdrpAdd	Lloh1596, Lloh1597
	.loh AdrpAdd	Lloh1600, Lloh1601
	.loh AdrpAdd	Lloh1598, Lloh1599
	.loh AdrpLdr	Lloh1604, Lloh1605
	.loh AdrpAdrp	Lloh1602, Lloh1604
	.loh AdrpLdr	Lloh1602, Lloh1603
	.loh AdrpAdd	Lloh1606, Lloh1607
	.loh AdrpLdr	Lloh1608, Lloh1609
	.loh AdrpAdd	Lloh1610, Lloh1611
	.loh AdrpLdr	Lloh1614, Lloh1615
	.loh AdrpAdrp	Lloh1612, Lloh1614
	.loh AdrpLdr	Lloh1612, Lloh1613
	.loh AdrpAdd	Lloh1616, Lloh1617
	.loh AdrpAdd	Lloh1618, Lloh1619
	.loh AdrpLdr	Lloh1620, Lloh1621
	.loh AdrpAdd	Lloh1622, Lloh1623
	.loh AdrpLdr	Lloh1626, Lloh1627
	.loh AdrpAdrp	Lloh1624, Lloh1626
	.loh AdrpLdr	Lloh1624, Lloh1625
	.loh AdrpAdd	Lloh1628, Lloh1629
	.loh AdrpLdr	Lloh1632, Lloh1633
	.loh AdrpAdrp	Lloh1630, Lloh1632
	.loh AdrpLdr	Lloh1630, Lloh1631
	.loh AdrpAdd	Lloh1634, Lloh1635
	.loh AdrpLdr	Lloh1636, Lloh1637
	.loh AdrpAdd	Lloh1638, Lloh1639
	.loh AdrpLdr	Lloh1640, Lloh1641
	.loh AdrpAdd	Lloh1642, Lloh1643
	.loh AdrpLdr	Lloh1644, Lloh1645
	.loh AdrpAdd	Lloh1646, Lloh1647
	.loh AdrpLdr	Lloh1648, Lloh1649
	.loh AdrpAdd	Lloh1650, Lloh1651
	.loh AdrpAdd	Lloh1654, Lloh1655
	.loh AdrpAdd	Lloh1652, Lloh1653
	.loh AdrpLdr	Lloh1656, Lloh1657
	.loh AdrpAdd	Lloh1662, Lloh1663
	.loh AdrpAdd	Lloh1660, Lloh1661
	.loh AdrpLdr	Lloh1658, Lloh1659
	.loh AdrpLdr	Lloh1664, Lloh1665
	.loh AdrpAdd	Lloh1666, Lloh1667
	.loh AdrpAdd	Lloh1668, Lloh1669
	.loh AdrpLdr	Lloh1672, Lloh1673
	.loh AdrpAdrp	Lloh1670, Lloh1672
	.loh AdrpLdr	Lloh1670, Lloh1671
	.loh AdrpAdd	Lloh1674, Lloh1675
	.loh AdrpAdd	Lloh1678, Lloh1679
	.loh AdrpAdd	Lloh1676, Lloh1677
	.loh AdrpAdd	Lloh1680, Lloh1681
	.loh AdrpAdd	Lloh1684, Lloh1685
	.loh AdrpAdd	Lloh1682, Lloh1683
	.loh AdrpAdd	Lloh1688, Lloh1689
	.loh AdrpAdd	Lloh1686, Lloh1687
	.loh AdrpAdd	Lloh1690, Lloh1691
	.loh AdrpAdd	Lloh1694, Lloh1695
	.loh AdrpAdd	Lloh1692, Lloh1693
	.loh AdrpAdd	Lloh1696, Lloh1697
	.loh AdrpAdd	Lloh1698, Lloh1699
	.loh AdrpAdd	Lloh1700, Lloh1701
	.loh AdrpLdrGotLdr	Lloh1702, Lloh1703, Lloh1704
	.loh AdrpAdd	Lloh1709, Lloh1710
	.loh AdrpLdr	Lloh1707, Lloh1708
	.loh AdrpAdrp	Lloh1705, Lloh1707
	.loh AdrpLdr	Lloh1705, Lloh1706
	.loh AdrpLdr	Lloh1711, Lloh1712
	.loh AdrpAdd	Lloh1713, Lloh1714
Lfunc_end11:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table17:
Lexception11:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase11-Lttbaseref11
Lttbaseref11:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end11-Lcst_begin11
Lcst_begin11:
	.uleb128 Lfunc_begin11-Lfunc_begin11    ; >> Call Site 1 <<
	.uleb128 Ltmp1360-Lfunc_begin11         ;   Call between Lfunc_begin11 and Ltmp1360
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1360-Lfunc_begin11         ; >> Call Site 2 <<
	.uleb128 Ltmp1365-Ltmp1360              ;   Call between Ltmp1360 and Ltmp1365
	.uleb128 Ltmp1366-Lfunc_begin11         ;     jumps to Ltmp1366
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1365-Lfunc_begin11         ; >> Call Site 3 <<
	.uleb128 Ltmp1392-Ltmp1365              ;   Call between Ltmp1365 and Ltmp1392
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1392-Lfunc_begin11         ; >> Call Site 4 <<
	.uleb128 Ltmp1393-Ltmp1392              ;   Call between Ltmp1392 and Ltmp1393
	.uleb128 Ltmp1394-Lfunc_begin11         ;     jumps to Ltmp1394
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1395-Lfunc_begin11         ; >> Call Site 5 <<
	.uleb128 Ltmp1396-Ltmp1395              ;   Call between Ltmp1395 and Ltmp1396
	.uleb128 Ltmp1397-Lfunc_begin11         ;     jumps to Ltmp1397
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1398-Lfunc_begin11         ; >> Call Site 6 <<
	.uleb128 Ltmp1401-Ltmp1398              ;   Call between Ltmp1398 and Ltmp1401
	.uleb128 Ltmp1402-Lfunc_begin11         ;     jumps to Ltmp1402
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1403-Lfunc_begin11         ; >> Call Site 7 <<
	.uleb128 Ltmp1406-Ltmp1403              ;   Call between Ltmp1403 and Ltmp1406
	.uleb128 Ltmp1413-Lfunc_begin11         ;     jumps to Ltmp1413
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1407-Lfunc_begin11         ; >> Call Site 8 <<
	.uleb128 Ltmp1408-Ltmp1407              ;   Call between Ltmp1407 and Ltmp1408
	.uleb128 Ltmp1548-Lfunc_begin11         ;     jumps to Ltmp1548
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1409-Lfunc_begin11         ; >> Call Site 9 <<
	.uleb128 Ltmp1412-Ltmp1409              ;   Call between Ltmp1409 and Ltmp1412
	.uleb128 Ltmp1413-Lfunc_begin11         ;     jumps to Ltmp1413
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1414-Lfunc_begin11         ; >> Call Site 10 <<
	.uleb128 Ltmp1421-Ltmp1414              ;   Call between Ltmp1414 and Ltmp1421
	.uleb128 Ltmp1446-Lfunc_begin11         ;     jumps to Ltmp1446
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1422-Lfunc_begin11         ; >> Call Site 11 <<
	.uleb128 Ltmp1423-Ltmp1422              ;   Call between Ltmp1422 and Ltmp1423
	.uleb128 Ltmp1548-Lfunc_begin11         ;     jumps to Ltmp1548
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1424-Lfunc_begin11         ; >> Call Site 12 <<
	.uleb128 Ltmp1427-Ltmp1424              ;   Call between Ltmp1424 and Ltmp1427
	.uleb128 Ltmp1446-Lfunc_begin11         ;     jumps to Ltmp1446
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1428-Lfunc_begin11         ; >> Call Site 13 <<
	.uleb128 Ltmp1429-Ltmp1428              ;   Call between Ltmp1428 and Ltmp1429
	.uleb128 Ltmp1548-Lfunc_begin11         ;     jumps to Ltmp1548
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1430-Lfunc_begin11         ; >> Call Site 14 <<
	.uleb128 Ltmp1433-Ltmp1430              ;   Call between Ltmp1430 and Ltmp1433
	.uleb128 Ltmp1446-Lfunc_begin11         ;     jumps to Ltmp1446
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1434-Lfunc_begin11         ; >> Call Site 15 <<
	.uleb128 Ltmp1435-Ltmp1434              ;   Call between Ltmp1434 and Ltmp1435
	.uleb128 Ltmp1548-Lfunc_begin11         ;     jumps to Ltmp1548
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1436-Lfunc_begin11         ; >> Call Site 16 <<
	.uleb128 Ltmp1439-Ltmp1436              ;   Call between Ltmp1436 and Ltmp1439
	.uleb128 Ltmp1446-Lfunc_begin11         ;     jumps to Ltmp1446
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1440-Lfunc_begin11         ; >> Call Site 17 <<
	.uleb128 Ltmp1441-Ltmp1440              ;   Call between Ltmp1440 and Ltmp1441
	.uleb128 Ltmp1548-Lfunc_begin11         ;     jumps to Ltmp1548
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1442-Lfunc_begin11         ; >> Call Site 18 <<
	.uleb128 Ltmp1445-Ltmp1442              ;   Call between Ltmp1442 and Ltmp1445
	.uleb128 Ltmp1446-Lfunc_begin11         ;     jumps to Ltmp1446
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1447-Lfunc_begin11         ; >> Call Site 19 <<
	.uleb128 Ltmp1448-Ltmp1447              ;   Call between Ltmp1447 and Ltmp1448
	.uleb128 Ltmp1548-Lfunc_begin11         ;     jumps to Ltmp1548
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1449-Lfunc_begin11         ; >> Call Site 20 <<
	.uleb128 Ltmp1456-Ltmp1449              ;   Call between Ltmp1449 and Ltmp1456
	.uleb128 Ltmp1465-Lfunc_begin11         ;     jumps to Ltmp1465
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1457-Lfunc_begin11         ; >> Call Site 21 <<
	.uleb128 Ltmp1460-Ltmp1457              ;   Call between Ltmp1457 and Ltmp1460
	.uleb128 Ltmp1548-Lfunc_begin11         ;     jumps to Ltmp1548
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1461-Lfunc_begin11         ; >> Call Site 22 <<
	.uleb128 Ltmp1464-Ltmp1461              ;   Call between Ltmp1461 and Ltmp1464
	.uleb128 Ltmp1465-Lfunc_begin11         ;     jumps to Ltmp1465
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1466-Lfunc_begin11         ; >> Call Site 23 <<
	.uleb128 Ltmp1467-Ltmp1466              ;   Call between Ltmp1466 and Ltmp1467
	.uleb128 Ltmp1548-Lfunc_begin11         ;     jumps to Ltmp1548
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1468-Lfunc_begin11         ; >> Call Site 24 <<
	.uleb128 Ltmp1475-Ltmp1468              ;   Call between Ltmp1468 and Ltmp1475
	.uleb128 Ltmp1516-Lfunc_begin11         ;     jumps to Ltmp1516
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1476-Lfunc_begin11         ; >> Call Site 25 <<
	.uleb128 Ltmp1477-Ltmp1476              ;   Call between Ltmp1476 and Ltmp1477
	.uleb128 Ltmp1548-Lfunc_begin11         ;     jumps to Ltmp1548
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1478-Lfunc_begin11         ; >> Call Site 26 <<
	.uleb128 Ltmp1481-Ltmp1478              ;   Call between Ltmp1478 and Ltmp1481
	.uleb128 Ltmp1516-Lfunc_begin11         ;     jumps to Ltmp1516
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1482-Lfunc_begin11         ; >> Call Site 27 <<
	.uleb128 Ltmp1483-Ltmp1482              ;   Call between Ltmp1482 and Ltmp1483
	.uleb128 Ltmp1548-Lfunc_begin11         ;     jumps to Ltmp1548
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1484-Lfunc_begin11         ; >> Call Site 28 <<
	.uleb128 Ltmp1489-Ltmp1484              ;   Call between Ltmp1484 and Ltmp1489
	.uleb128 Ltmp1516-Lfunc_begin11         ;     jumps to Ltmp1516
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1490-Lfunc_begin11         ; >> Call Site 29 <<
	.uleb128 Ltmp1491-Ltmp1490              ;   Call between Ltmp1490 and Ltmp1491
	.uleb128 Ltmp1548-Lfunc_begin11         ;     jumps to Ltmp1548
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1492-Lfunc_begin11         ; >> Call Site 30 <<
	.uleb128 Ltmp1495-Ltmp1492              ;   Call between Ltmp1492 and Ltmp1495
	.uleb128 Ltmp1516-Lfunc_begin11         ;     jumps to Ltmp1516
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1496-Lfunc_begin11         ; >> Call Site 31 <<
	.uleb128 Ltmp1497-Ltmp1496              ;   Call between Ltmp1496 and Ltmp1497
	.uleb128 Ltmp1548-Lfunc_begin11         ;     jumps to Ltmp1548
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1498-Lfunc_begin11         ; >> Call Site 32 <<
	.uleb128 Ltmp1509-Ltmp1498              ;   Call between Ltmp1498 and Ltmp1509
	.uleb128 Ltmp1516-Lfunc_begin11         ;     jumps to Ltmp1516
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1367-Lfunc_begin11         ; >> Call Site 33 <<
	.uleb128 Ltmp1374-Ltmp1367              ;   Call between Ltmp1367 and Ltmp1374
	.uleb128 Ltmp1391-Lfunc_begin11         ;     jumps to Ltmp1391
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1374-Lfunc_begin11         ; >> Call Site 34 <<
	.uleb128 Ltmp1375-Ltmp1374              ;   Call between Ltmp1374 and Ltmp1375
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1375-Lfunc_begin11         ; >> Call Site 35 <<
	.uleb128 Ltmp1378-Ltmp1375              ;   Call between Ltmp1375 and Ltmp1378
	.uleb128 Ltmp1391-Lfunc_begin11         ;     jumps to Ltmp1391
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1378-Lfunc_begin11         ; >> Call Site 36 <<
	.uleb128 Ltmp1379-Ltmp1378              ;   Call between Ltmp1378 and Ltmp1379
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1379-Lfunc_begin11         ; >> Call Site 37 <<
	.uleb128 Ltmp1382-Ltmp1379              ;   Call between Ltmp1379 and Ltmp1382
	.uleb128 Ltmp1391-Lfunc_begin11         ;     jumps to Ltmp1391
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1383-Lfunc_begin11         ; >> Call Site 38 <<
	.uleb128 Ltmp1384-Ltmp1383              ;   Call between Ltmp1383 and Ltmp1384
	.uleb128 Ltmp1548-Lfunc_begin11         ;     jumps to Ltmp1548
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1385-Lfunc_begin11         ; >> Call Site 39 <<
	.uleb128 Ltmp1390-Ltmp1385              ;   Call between Ltmp1385 and Ltmp1390
	.uleb128 Ltmp1391-Lfunc_begin11         ;     jumps to Ltmp1391
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1500-Lfunc_begin11         ; >> Call Site 40 <<
	.uleb128 Ltmp1505-Ltmp1500              ;   Call between Ltmp1500 and Ltmp1505
	.uleb128 Ltmp1516-Lfunc_begin11         ;     jumps to Ltmp1516
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1506-Lfunc_begin11         ; >> Call Site 41 <<
	.uleb128 Ltmp1507-Ltmp1506              ;   Call between Ltmp1506 and Ltmp1507
	.uleb128 Ltmp1548-Lfunc_begin11         ;     jumps to Ltmp1548
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1510-Lfunc_begin11         ; >> Call Site 42 <<
	.uleb128 Ltmp1515-Ltmp1510              ;   Call between Ltmp1510 and Ltmp1515
	.uleb128 Ltmp1516-Lfunc_begin11         ;     jumps to Ltmp1516
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1532-Lfunc_begin11         ; >> Call Site 43 <<
	.uleb128 Ltmp1547-Ltmp1532              ;   Call between Ltmp1532 and Ltmp1547
	.uleb128 Ltmp1548-Lfunc_begin11         ;     jumps to Ltmp1548
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1547-Lfunc_begin11         ; >> Call Site 44 <<
	.uleb128 Ltmp1517-Ltmp1547              ;   Call between Ltmp1547 and Ltmp1517
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1517-Lfunc_begin11         ; >> Call Site 45 <<
	.uleb128 Ltmp1520-Ltmp1517              ;   Call between Ltmp1517 and Ltmp1520
	.uleb128 Ltmp1527-Lfunc_begin11         ;     jumps to Ltmp1527
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1521-Lfunc_begin11         ; >> Call Site 46 <<
	.uleb128 Ltmp1522-Ltmp1521              ;   Call between Ltmp1521 and Ltmp1522
	.uleb128 Ltmp1548-Lfunc_begin11         ;     jumps to Ltmp1548
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1523-Lfunc_begin11         ; >> Call Site 47 <<
	.uleb128 Ltmp1526-Ltmp1523              ;   Call between Ltmp1523 and Ltmp1526
	.uleb128 Ltmp1527-Lfunc_begin11         ;     jumps to Ltmp1527
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1528-Lfunc_begin11         ; >> Call Site 48 <<
	.uleb128 Ltmp1531-Ltmp1528              ;   Call between Ltmp1528 and Ltmp1531
	.uleb128 Ltmp1548-Lfunc_begin11         ;     jumps to Ltmp1548
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1531-Lfunc_begin11         ; >> Call Site 49 <<
	.uleb128 Lfunc_end11-Ltmp1531           ;   Call between Ltmp1531 and Lfunc_end11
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
Ltmp2020:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2020
Lttbase11:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchinject_tap                ; -- Begin function touchinject_tap
	.p2align	2
_touchinject_tap:                       ; @touchinject_tap
	.cfi_startproc
; %bb.0:
Lloh1715:
	adrp	x1, l__unnamed_cfstring_.99@PAGE
Lloh1716:
	add	x1, x1, l__unnamed_cfstring_.99@PAGEOFF
	fmov	d2, #30.00000000
	mov	w0, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	b	_touchinject_tap_ex
	.loh AdrpAdd	Lloh1715, Lloh1716
	.cfi_endproc
                                        ; -- End function
	.globl	_touchinject_down               ; -- Begin function touchinject_down
	.p2align	2
_touchinject_down:                      ; @touchinject_down
	.cfi_startproc
; %bb.0:
	mov	x1, x0
Lloh1717:
	adrp	x0, l__unnamed_cfstring_.253@PAGE
Lloh1718:
	add	x0, x0, l__unnamed_cfstring_.253@PAGEOFF
Lloh1719:
	adrp	x2, l__unnamed_cfstring_.99@PAGE
Lloh1720:
	add	x2, x2, l__unnamed_cfstring_.99@PAGEOFF
	mov	x3, #0                          ; =0x0
	b	_touchinject_phase
	.loh AdrpAdd	Lloh1719, Lloh1720
	.loh AdrpAdd	Lloh1717, Lloh1718
	.cfi_endproc
                                        ; -- End function
	.globl	_touchinject_move               ; -- Begin function touchinject_move
	.p2align	2
_touchinject_move:                      ; @touchinject_move
	.cfi_startproc
; %bb.0:
	mov	x1, x0
Lloh1721:
	adrp	x0, l__unnamed_cfstring_.288@PAGE
Lloh1722:
	add	x0, x0, l__unnamed_cfstring_.288@PAGEOFF
Lloh1723:
	adrp	x2, l__unnamed_cfstring_.99@PAGE
Lloh1724:
	add	x2, x2, l__unnamed_cfstring_.99@PAGEOFF
	mov	x3, #0                          ; =0x0
	b	_touchinject_phase
	.loh AdrpAdd	Lloh1723, Lloh1724
	.loh AdrpAdd	Lloh1721, Lloh1722
	.cfi_endproc
                                        ; -- End function
	.globl	_touchinject_up                 ; -- Begin function touchinject_up
	.p2align	2
_touchinject_up:                        ; @touchinject_up
	.cfi_startproc
; %bb.0:
	mov	x1, x0
Lloh1725:
	adrp	x0, l__unnamed_cfstring_.276@PAGE
Lloh1726:
	add	x0, x0, l__unnamed_cfstring_.276@PAGEOFF
Lloh1727:
	adrp	x2, l__unnamed_cfstring_.99@PAGE
Lloh1728:
	add	x2, x2, l__unnamed_cfstring_.99@PAGEOFF
	mov	x3, #0                          ; =0x0
	b	_touchinject_phase
	.loh AdrpAdd	Lloh1727, Lloh1728
	.loh AdrpAdd	Lloh1725, Lloh1726
	.cfi_endproc
                                        ; -- End function
	.globl	_touchinject_cancel             ; -- Begin function touchinject_cancel
	.p2align	2
_touchinject_cancel:                    ; @touchinject_cancel
	.cfi_startproc
; %bb.0:
	mov	x1, x0
Lloh1729:
	adrp	x0, l__unnamed_cfstring_.291@PAGE
Lloh1730:
	add	x0, x0, l__unnamed_cfstring_.291@PAGEOFF
Lloh1731:
	adrp	x2, l__unnamed_cfstring_.99@PAGE
Lloh1732:
	add	x2, x2, l__unnamed_cfstring_.99@PAGEOFF
	mov	x3, #0                          ; =0x0
	b	_touchinject_phase
	.loh AdrpAdd	Lloh1731, Lloh1732
	.loh AdrpAdd	Lloh1729, Lloh1730
	.cfi_endproc
                                        ; -- End function
	.globl	_touchinject_config             ; -- Begin function touchinject_config
	.p2align	2
_touchinject_config:                    ; @touchinject_config
Lfunc_begin12:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception12
; %bb.0:
	pacibsp
	sub	sp, sp, #80
	stp	x24, x23, [sp, #16]             ; 16-byte Folded Spill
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
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x19, x0
	bl	_objc_retain
Lloh1733:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
Lloh1734:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
Ltmp1549:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1550:
; %bb.1:
Ltmp1551:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp1552:
; %bb.2:
	tbz	w0, #0, LBB23_22
; %bb.3:
Lloh1735:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.55@PAGE
Lloh1736:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.55@PAGEOFF]
Ltmp1553:
Lloh1737:
	adrp	x2, l__unnamed_cfstring_.134@PAGE
Lloh1738:
	add	x2, x2, l__unnamed_cfstring_.134@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1554:
; %bb.4:
	mov	x21, x0
	bl	_objc_release
	cbz	x21, LBB23_22
; %bb.5:
Ltmp1555:
Lloh1739:
	adrp	x2, l__unnamed_cfstring_.134@PAGE
Lloh1740:
	add	x2, x2, l__unnamed_cfstring_.134@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1556:
; %bb.6:
	mov	x20, x0
Lloh1741:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh1742:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp1558:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1559:
; %bb.7:
Ltmp1560:
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
Ltmp1561:
; %bb.8:
	tbz	w0, #0, LBB23_11
; %bb.9:
Lloh1743:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.293@PAGE
Lloh1744:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.293@PAGEOFF]
Ltmp1585:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp1586:
; %bb.10:
	mov	x22, x0
	b	LBB23_20
LBB23_11:
Lloh1745:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1746:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Ltmp1562:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1563:
; %bb.12:
Ltmp1564:
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
Ltmp1565:
; %bb.13:
	tbz	w0, #0, LBB23_26
; %bb.14:
Lloh1747:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.294@PAGE
Lloh1748:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.294@PAGEOFF]
Lloh1749:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.296@PAGE
Lloh1750:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.296@PAGEOFF]
Ltmp1566:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1567:
; %bb.15:
	mov	x22, x0
Lloh1751:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.298@PAGE
Lloh1752:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.298@PAGEOFF]
Ltmp1568:
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1569:
; %bb.16:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Lloh1753:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.261@PAGE
Lloh1754:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.261@PAGEOFF]
Ltmp1570:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp1571:
; %bb.17:
	cbz	x0, LBB23_25
; %bb.18:
	mov	x0, x21
	bl	_objc_retainAutorelease
Lloh1755:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.224@PAGE
Lloh1756:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.224@PAGEOFF]
Ltmp1572:
	bl	_objc_msgSend
Ltmp1573:
; %bb.19:
	mov	x1, #0                          ; =0x0
	mov	w2, #0                          ; =0x0
	bl	_strtoull
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
LBB23_20:
	adrp	x8, _gSenderIdOverride@PAGE
	str	x22, [x8, _gSenderIdOverride@PAGEOFF]
Ltmp1587:
	str	x22, [sp]
Lloh1757:
	adrp	x0, l__unnamed_cfstring_.304@PAGE
Lloh1758:
	add	x0, x0, l__unnamed_cfstring_.304@PAGEOFF
	bl	_rl_log
Ltmp1588:
; %bb.21:
	mov	x0, x20
	bl	_objc_release
LBB23_22:
Ltmp1590:
	bl	_touchinject_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1591:
; %bb.23:
	mov	x21, x0
LBB23_24:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2021
	brk	#0xc471
Ltmp2021:
	b	_objc_autoreleaseReturnValue
LBB23_25:
	mov	x0, x21
	bl	_objc_release
LBB23_26:
Ltmp1575:
	bl	_touchinject_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1576:
; %bb.27:
	mov	x22, x0
Lloh1759:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.232@PAGE
Lloh1760:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.232@PAGEOFF]
Ltmp1578:
	bl	_objc_msgSend
Ltmp1579:
; %bb.28:
	mov	x21, x0
Lloh1761:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh1762:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Ltmp1580:
Lloh1763:
	adrp	x2, ___kCFBooleanFalse@GOTPAGE
Lloh1764:
	ldr	x2, [x2, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1765:
	adrp	x3, l__unnamed_cfstring_.11@PAGE
Lloh1766:
	add	x3, x3, l__unnamed_cfstring_.11@PAGEOFF
	mov	x1, x23
	bl	_objc_msgSend
Ltmp1581:
; %bb.29:
Ltmp1582:
Lloh1767:
	adrp	x2, l__unnamed_cfstring_.301@PAGE
Lloh1768:
	add	x2, x2, l__unnamed_cfstring_.301@PAGEOFF
Lloh1769:
	adrp	x3, l__unnamed_cfstring_.14@PAGE
Lloh1770:
	add	x3, x3, l__unnamed_cfstring_.14@PAGEOFF
	mov	x0, x21
	mov	x1, x23
	bl	_objc_msgSend
Ltmp1583:
; %bb.30:
	mov	x0, x22
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	b	LBB23_24
LBB23_31:
Ltmp1577:
	b	LBB23_37
LBB23_32:
Ltmp1574:
	b	LBB23_37
LBB23_33:
Ltmp1557:
	b	LBB23_37
LBB23_34:
Ltmp1584:
	b	LBB23_37
LBB23_35:
Ltmp1589:
	b	LBB23_37
LBB23_36:
Ltmp1592:
LBB23_37:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB23_47
; %bb.38:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Ltmp1593:
	bl	_touchinject_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1594:
; %bb.39:
	mov	x22, x0
Lloh1771:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.232@PAGE
Lloh1772:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.232@PAGEOFF]
Ltmp1596:
	bl	_objc_msgSend
Ltmp1597:
; %bb.40:
	mov	x21, x0
Lloh1773:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh1774:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Ltmp1598:
Lloh1775:
	adrp	x2, ___kCFBooleanFalse@GOTPAGE
Lloh1776:
	ldr	x2, [x2, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1777:
	adrp	x3, l__unnamed_cfstring_.11@PAGE
Lloh1778:
	add	x3, x3, l__unnamed_cfstring_.11@PAGEOFF
	mov	x1, x23
	bl	_objc_msgSend
Ltmp1599:
; %bb.41:
Lloh1779:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1780:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Lloh1781:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.131@PAGE
Lloh1782:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.131@PAGEOFF]
Ltmp1600:
	str	x20, [sp]
Lloh1783:
	adrp	x2, l__unnamed_cfstring_.307@PAGE
Lloh1784:
	add	x2, x2, l__unnamed_cfstring_.307@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1601:
; %bb.42:
Ltmp1602:
	mov	x24, x0
Lloh1785:
	adrp	x3, l__unnamed_cfstring_.14@PAGE
Lloh1786:
	add	x3, x3, l__unnamed_cfstring_.14@PAGEOFF
	mov	x0, x21
	mov	x1, x23
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1603:
; %bb.43:
	mov	x0, x24
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB23_24
LBB23_44:
Ltmp1595:
	b	LBB23_46
LBB23_45:
Ltmp1604:
LBB23_46:
	mov	x20, x0
	bl	_objc_end_catch
LBB23_47:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1733, Lloh1734
	.loh AdrpAdd	Lloh1737, Lloh1738
	.loh AdrpLdr	Lloh1735, Lloh1736
	.loh AdrpAdd	Lloh1739, Lloh1740
	.loh AdrpLdr	Lloh1741, Lloh1742
	.loh AdrpLdr	Lloh1743, Lloh1744
	.loh AdrpLdr	Lloh1745, Lloh1746
	.loh AdrpLdr	Lloh1749, Lloh1750
	.loh AdrpAdrp	Lloh1747, Lloh1749
	.loh AdrpLdr	Lloh1747, Lloh1748
	.loh AdrpLdr	Lloh1751, Lloh1752
	.loh AdrpLdr	Lloh1753, Lloh1754
	.loh AdrpLdr	Lloh1755, Lloh1756
	.loh AdrpAdd	Lloh1757, Lloh1758
	.loh AdrpLdr	Lloh1759, Lloh1760
	.loh AdrpAdd	Lloh1765, Lloh1766
	.loh AdrpLdrGot	Lloh1763, Lloh1764
	.loh AdrpLdr	Lloh1761, Lloh1762
	.loh AdrpAdd	Lloh1769, Lloh1770
	.loh AdrpAdd	Lloh1767, Lloh1768
	.loh AdrpLdr	Lloh1771, Lloh1772
	.loh AdrpAdd	Lloh1777, Lloh1778
	.loh AdrpLdrGot	Lloh1775, Lloh1776
	.loh AdrpLdr	Lloh1773, Lloh1774
	.loh AdrpAdd	Lloh1783, Lloh1784
	.loh AdrpLdr	Lloh1781, Lloh1782
	.loh AdrpAdrp	Lloh1779, Lloh1781
	.loh AdrpLdr	Lloh1779, Lloh1780
	.loh AdrpAdd	Lloh1785, Lloh1786
Lfunc_end12:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table23:
Lexception12:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase12-Lttbaseref12
Lttbaseref12:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end12-Lcst_begin12
Lcst_begin12:
	.uleb128 Lfunc_begin12-Lfunc_begin12    ; >> Call Site 1 <<
	.uleb128 Ltmp1549-Lfunc_begin12         ;   Call between Lfunc_begin12 and Ltmp1549
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1549-Lfunc_begin12         ; >> Call Site 2 <<
	.uleb128 Ltmp1554-Ltmp1549              ;   Call between Ltmp1549 and Ltmp1554
	.uleb128 Ltmp1592-Lfunc_begin12         ;     jumps to Ltmp1592
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1554-Lfunc_begin12         ; >> Call Site 3 <<
	.uleb128 Ltmp1555-Ltmp1554              ;   Call between Ltmp1554 and Ltmp1555
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1555-Lfunc_begin12         ; >> Call Site 4 <<
	.uleb128 Ltmp1556-Ltmp1555              ;   Call between Ltmp1555 and Ltmp1556
	.uleb128 Ltmp1557-Lfunc_begin12         ;     jumps to Ltmp1557
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1558-Lfunc_begin12         ; >> Call Site 5 <<
	.uleb128 Ltmp1565-Ltmp1558              ;   Call between Ltmp1558 and Ltmp1565
	.uleb128 Ltmp1589-Lfunc_begin12         ;     jumps to Ltmp1589
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1566-Lfunc_begin12         ; >> Call Site 6 <<
	.uleb128 Ltmp1569-Ltmp1566              ;   Call between Ltmp1566 and Ltmp1569
	.uleb128 Ltmp1574-Lfunc_begin12         ;     jumps to Ltmp1574
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1569-Lfunc_begin12         ; >> Call Site 7 <<
	.uleb128 Ltmp1570-Ltmp1569              ;   Call between Ltmp1569 and Ltmp1570
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1570-Lfunc_begin12         ; >> Call Site 8 <<
	.uleb128 Ltmp1571-Ltmp1570              ;   Call between Ltmp1570 and Ltmp1571
	.uleb128 Ltmp1574-Lfunc_begin12         ;     jumps to Ltmp1574
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1571-Lfunc_begin12         ; >> Call Site 9 <<
	.uleb128 Ltmp1572-Ltmp1571              ;   Call between Ltmp1571 and Ltmp1572
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1572-Lfunc_begin12         ; >> Call Site 10 <<
	.uleb128 Ltmp1573-Ltmp1572              ;   Call between Ltmp1572 and Ltmp1573
	.uleb128 Ltmp1574-Lfunc_begin12         ;     jumps to Ltmp1574
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1573-Lfunc_begin12         ; >> Call Site 11 <<
	.uleb128 Ltmp1587-Ltmp1573              ;   Call between Ltmp1573 and Ltmp1587
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1587-Lfunc_begin12         ; >> Call Site 12 <<
	.uleb128 Ltmp1588-Ltmp1587              ;   Call between Ltmp1587 and Ltmp1588
	.uleb128 Ltmp1589-Lfunc_begin12         ;     jumps to Ltmp1589
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1588-Lfunc_begin12         ; >> Call Site 13 <<
	.uleb128 Ltmp1590-Ltmp1588              ;   Call between Ltmp1588 and Ltmp1590
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1590-Lfunc_begin12         ; >> Call Site 14 <<
	.uleb128 Ltmp1591-Ltmp1590              ;   Call between Ltmp1590 and Ltmp1591
	.uleb128 Ltmp1592-Lfunc_begin12         ;     jumps to Ltmp1592
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1591-Lfunc_begin12         ; >> Call Site 15 <<
	.uleb128 Ltmp1575-Ltmp1591              ;   Call between Ltmp1591 and Ltmp1575
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1575-Lfunc_begin12         ; >> Call Site 16 <<
	.uleb128 Ltmp1576-Ltmp1575              ;   Call between Ltmp1575 and Ltmp1576
	.uleb128 Ltmp1577-Lfunc_begin12         ;     jumps to Ltmp1577
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1578-Lfunc_begin12         ; >> Call Site 17 <<
	.uleb128 Ltmp1583-Ltmp1578              ;   Call between Ltmp1578 and Ltmp1583
	.uleb128 Ltmp1584-Lfunc_begin12         ;     jumps to Ltmp1584
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1583-Lfunc_begin12         ; >> Call Site 18 <<
	.uleb128 Ltmp1593-Ltmp1583              ;   Call between Ltmp1583 and Ltmp1593
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1593-Lfunc_begin12         ; >> Call Site 19 <<
	.uleb128 Ltmp1594-Ltmp1593              ;   Call between Ltmp1593 and Ltmp1594
	.uleb128 Ltmp1595-Lfunc_begin12         ;     jumps to Ltmp1595
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1596-Lfunc_begin12         ; >> Call Site 20 <<
	.uleb128 Ltmp1603-Ltmp1596              ;   Call between Ltmp1596 and Ltmp1603
	.uleb128 Ltmp1604-Lfunc_begin12         ;     jumps to Ltmp1604
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1603-Lfunc_begin12         ; >> Call Site 21 <<
	.uleb128 Lfunc_end12-Ltmp1603           ;   Call between Ltmp1603 and Lfunc_end12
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
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2022:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2022
Lttbase12:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchinject_test_view          ; -- Begin function touchinject_test_view
	.p2align	2
_touchinject_test_view:                 ; @touchinject_test_view
Lfunc_begin13:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception13
; %bb.0:
	pacibsp
	sub	sp, sp, #96
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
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
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB24_3
; %bb.1:
Lloh1787:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1788:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1789:
	ldr	w8, [x8]
Lloh1790:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1791:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1792:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB24_5
; %bb.2:
Lloh1793:
	adrp	x0, l__unnamed_cfstring_.230@PAGE
Lloh1794:
	add	x0, x0, l__unnamed_cfstring_.230@PAGEOFF
	b	LBB24_4
LBB24_3:
Lloh1795:
	adrp	x0, l__unnamed_cfstring_.219@PAGE
Lloh1796:
	add	x0, x0, l__unnamed_cfstring_.219@PAGEOFF
LBB24_4:
	mov	x1, #0                          ; =0x0
	bl	_ti_error_result
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	LBB24_28
LBB24_5:
	str	xzr, [sp, #8]
Ltmp1605:
	add	x1, sp, #8
	bl	_ti_test_show
Ltmp1606:
; %bb.6:
	mov	x21, x0
	ldr	x20, [sp, #8]
	mov	x0, x20
	bl	_objc_retain
Lloh1797:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.51@PAGE
Lloh1798:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.51@PAGEOFF]
Lloh1799:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.53@PAGE
Lloh1800:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.53@PAGEOFF]
Ltmp1608:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1609:
; %bb.7:
	mov	x19, x0
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh1801:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh1802:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
Ltmp1610:
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1611:
; %bb.8:
	mov	x23, x0
Lloh1803:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh1804:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Ltmp1612:
Lloh1805:
	adrp	x3, l__unnamed_cfstring_.11@PAGE
Lloh1806:
	add	x3, x3, l__unnamed_cfstring_.11@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	mov	x2, x23
	bl	_objc_msgSend
Ltmp1613:
; %bb.9:
	mov	x0, x23
	bl	_objc_release
Lloh1807:
	adrp	x8, _gLastGoodApi@PAGE
Lloh1808:
	ldr	w23, [x8, _gLastGoodApi@PAGEOFF]
	tbnz	w23, #31, LBB24_13
; %bb.10:
Lloh1809:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1810:
	ldr	x24, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Ltmp1614:
	mov	x0, x23
	bl	_ti_api_name
Ltmp1615:
; %bb.11:
	mov	x2, x0
Lloh1811:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.58@PAGE
Lloh1812:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.58@PAGEOFF]
Ltmp1616:
	mov	x0, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1617:
; %bb.12:
	mov	x24, x0
	b	LBB24_14
LBB24_13:
Lloh1813:
	adrp	x24, l__unnamed_cfstring_.105@PAGE
Lloh1814:
	add	x24, x24, l__unnamed_cfstring_.105@PAGEOFF
LBB24_14:
Ltmp1618:
Lloh1815:
	adrp	x3, l__unnamed_cfstring_.111@PAGE
Lloh1816:
	add	x3, x3, l__unnamed_cfstring_.111@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1619:
; %bb.15:
	tbnz	w23, #31, LBB24_17
; %bb.16:
	mov	x0, x24
	bl	_objc_release
LBB24_17:
Lloh1817:
	adrp	x8, _gLastCoords@PAGE
Lloh1818:
	ldr	x8, [x8, _gLastCoords@PAGEOFF]
Lloh1819:
	adrp	x9, ___NSDictionary0__struct@GOTPAGE
Lloh1820:
	ldr	x9, [x9, ___NSDictionary0__struct@GOTPAGEOFF]
	cmp	x8, #0
	csel	x2, x9, x8, eq
Ltmp1620:
Lloh1821:
	adrp	x3, l__unnamed_cfstring_.120@PAGE
Lloh1822:
	add	x3, x3, l__unnamed_cfstring_.120@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
Ltmp1621:
; %bb.18:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh1823:
	adrp	x8, _gTestShown@PAGE
	ldrb	w2, [x8, _gTestShown@PAGEOFF]
Lloh1824:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh1825:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Ltmp1622:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1623:
; %bb.19:
Ltmp1624:
	mov	x23, x0
Lloh1826:
	adrp	x3, l__unnamed_cfstring_.310@PAGE
Lloh1827:
	add	x3, x3, l__unnamed_cfstring_.310@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	mov	x2, x23
	bl	_objc_msgSend
Ltmp1625:
; %bb.20:
	mov	x0, x23
	bl	_objc_release
Ltmp1626:
	bl	_ti_test_info
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1627:
; %bb.21:
Ltmp1628:
	mov	x23, x0
Lloh1828:
	adrp	x3, l__unnamed_cfstring_.206@PAGE
Lloh1829:
	add	x3, x3, l__unnamed_cfstring_.206@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	mov	x2, x23
	bl	_objc_msgSend
Ltmp1629:
; %bb.22:
	mov	x0, x23
	bl	_objc_release
Lloh1830:
	adrp	x8, l__unnamed_cfstring_.313@PAGE
Lloh1831:
	add	x8, x8, l__unnamed_cfstring_.313@PAGEOFF
	cmp	x20, #0
	csel	x23, x8, x20, eq
Lloh1832:
	adrp	x8, l__unnamed_cfstring_.114@PAGE
Lloh1833:
	add	x8, x8, l__unnamed_cfstring_.114@PAGEOFF
	cmp	w21, #0
	csel	x2, x8, x23, ne
Ltmp1630:
Lloh1834:
	adrp	x3, l__unnamed_cfstring_.14@PAGE
Lloh1835:
	add	x3, x3, l__unnamed_cfstring_.14@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
Ltmp1631:
; %bb.23:
Ltmp1632:
Lloh1836:
	adrp	x2, l__unnamed_cfstring_.93@PAGE
Lloh1837:
	add	x2, x2, l__unnamed_cfstring_.93@PAGEOFF
Lloh1838:
	adrp	x3, l__unnamed_cfstring_.96@PAGE
Lloh1839:
	add	x3, x3, l__unnamed_cfstring_.96@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
Ltmp1633:
; %bb.24:
	tbnz	w21, #0, LBB24_27
; %bb.25:
Lloh1840:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.870@PAGE
Lloh1841:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.870@PAGEOFF]
Ltmp1634:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp1635:
; %bb.26:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
LBB24_27:
	mov	x0, x20
	bl	_objc_release
LBB24_28:
	mov	x0, x19
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #96
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2023
	brk	#0xc471
Ltmp2023:
	b	_objc_autoreleaseReturnValue
LBB24_29:
Ltmp1607:
	b	LBB24_31
LBB24_30:
Ltmp1636:
LBB24_31:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB24_37
; %bb.32:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh1842:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1843:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Lloh1844:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.131@PAGE
Lloh1845:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.131@PAGEOFF]
Ltmp1637:
	str	x20, [sp]
Lloh1846:
	adrp	x2, l__unnamed_cfstring_.316@PAGE
Lloh1847:
	add	x2, x2, l__unnamed_cfstring_.316@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1638:
; %bb.33:
	mov	x21, x0
Lloh1848:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.870@PAGE
Lloh1849:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.870@PAGEOFF]
Ltmp1639:
	bl	_objc_msgSend
Ltmp1640:
; %bb.34:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp1641:
	mov	x0, x21
	mov	x1, #0                          ; =0x0
	bl	_ti_error_result
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1642:
; %bb.35:
	mov	x19, x0
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB24_28
LBB24_36:
Ltmp1643:
	mov	x19, x0
	bl	_objc_end_catch
LBB24_37:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1790, Lloh1791, Lloh1792
	.loh AdrpLdrGotLdr	Lloh1787, Lloh1788, Lloh1789
	.loh AdrpAdd	Lloh1793, Lloh1794
	.loh AdrpAdd	Lloh1795, Lloh1796
	.loh AdrpLdr	Lloh1799, Lloh1800
	.loh AdrpAdrp	Lloh1797, Lloh1799
	.loh AdrpLdr	Lloh1797, Lloh1798
	.loh AdrpLdr	Lloh1801, Lloh1802
	.loh AdrpAdd	Lloh1805, Lloh1806
	.loh AdrpLdr	Lloh1803, Lloh1804
	.loh AdrpLdr	Lloh1807, Lloh1808
	.loh AdrpLdr	Lloh1809, Lloh1810
	.loh AdrpLdr	Lloh1811, Lloh1812
	.loh AdrpAdd	Lloh1813, Lloh1814
	.loh AdrpAdd	Lloh1815, Lloh1816
	.loh AdrpAdd	Lloh1821, Lloh1822
	.loh AdrpLdrGot	Lloh1819, Lloh1820
	.loh AdrpLdr	Lloh1817, Lloh1818
	.loh AdrpLdr	Lloh1824, Lloh1825
	.loh AdrpAdrp	Lloh1823, Lloh1824
	.loh AdrpAdd	Lloh1826, Lloh1827
	.loh AdrpAdd	Lloh1828, Lloh1829
	.loh AdrpAdd	Lloh1834, Lloh1835
	.loh AdrpAdd	Lloh1832, Lloh1833
	.loh AdrpAdd	Lloh1830, Lloh1831
	.loh AdrpAdd	Lloh1838, Lloh1839
	.loh AdrpAdd	Lloh1836, Lloh1837
	.loh AdrpLdr	Lloh1840, Lloh1841
	.loh AdrpAdd	Lloh1846, Lloh1847
	.loh AdrpLdr	Lloh1844, Lloh1845
	.loh AdrpAdrp	Lloh1842, Lloh1844
	.loh AdrpLdr	Lloh1842, Lloh1843
	.loh AdrpLdr	Lloh1848, Lloh1849
Lfunc_end13:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table24:
Lexception13:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase13-Lttbaseref13
Lttbaseref13:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end13-Lcst_begin13
Lcst_begin13:
	.uleb128 Lfunc_begin13-Lfunc_begin13    ; >> Call Site 1 <<
	.uleb128 Ltmp1605-Lfunc_begin13         ;   Call between Lfunc_begin13 and Ltmp1605
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1605-Lfunc_begin13         ; >> Call Site 2 <<
	.uleb128 Ltmp1606-Ltmp1605              ;   Call between Ltmp1605 and Ltmp1606
	.uleb128 Ltmp1607-Lfunc_begin13         ;     jumps to Ltmp1607
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1606-Lfunc_begin13         ; >> Call Site 3 <<
	.uleb128 Ltmp1608-Ltmp1606              ;   Call between Ltmp1606 and Ltmp1608
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1608-Lfunc_begin13         ; >> Call Site 4 <<
	.uleb128 Ltmp1613-Ltmp1608              ;   Call between Ltmp1608 and Ltmp1613
	.uleb128 Ltmp1636-Lfunc_begin13         ;     jumps to Ltmp1636
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1613-Lfunc_begin13         ; >> Call Site 5 <<
	.uleb128 Ltmp1614-Ltmp1613              ;   Call between Ltmp1613 and Ltmp1614
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1614-Lfunc_begin13         ; >> Call Site 6 <<
	.uleb128 Ltmp1619-Ltmp1614              ;   Call between Ltmp1614 and Ltmp1619
	.uleb128 Ltmp1636-Lfunc_begin13         ;     jumps to Ltmp1636
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1619-Lfunc_begin13         ; >> Call Site 7 <<
	.uleb128 Ltmp1620-Ltmp1619              ;   Call between Ltmp1619 and Ltmp1620
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1620-Lfunc_begin13         ; >> Call Site 8 <<
	.uleb128 Ltmp1625-Ltmp1620              ;   Call between Ltmp1620 and Ltmp1625
	.uleb128 Ltmp1636-Lfunc_begin13         ;     jumps to Ltmp1636
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1625-Lfunc_begin13         ; >> Call Site 9 <<
	.uleb128 Ltmp1626-Ltmp1625              ;   Call between Ltmp1625 and Ltmp1626
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1626-Lfunc_begin13         ; >> Call Site 10 <<
	.uleb128 Ltmp1629-Ltmp1626              ;   Call between Ltmp1626 and Ltmp1629
	.uleb128 Ltmp1636-Lfunc_begin13         ;     jumps to Ltmp1636
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1629-Lfunc_begin13         ; >> Call Site 11 <<
	.uleb128 Ltmp1630-Ltmp1629              ;   Call between Ltmp1629 and Ltmp1630
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1630-Lfunc_begin13         ; >> Call Site 12 <<
	.uleb128 Ltmp1635-Ltmp1630              ;   Call between Ltmp1630 and Ltmp1635
	.uleb128 Ltmp1636-Lfunc_begin13         ;     jumps to Ltmp1636
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1635-Lfunc_begin13         ; >> Call Site 13 <<
	.uleb128 Ltmp1637-Ltmp1635              ;   Call between Ltmp1635 and Ltmp1637
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1637-Lfunc_begin13         ; >> Call Site 14 <<
	.uleb128 Ltmp1640-Ltmp1637              ;   Call between Ltmp1637 and Ltmp1640
	.uleb128 Ltmp1643-Lfunc_begin13         ;     jumps to Ltmp1643
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1640-Lfunc_begin13         ; >> Call Site 15 <<
	.uleb128 Ltmp1641-Ltmp1640              ;   Call between Ltmp1640 and Ltmp1641
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1641-Lfunc_begin13         ; >> Call Site 16 <<
	.uleb128 Ltmp1642-Ltmp1641              ;   Call between Ltmp1641 and Ltmp1642
	.uleb128 Ltmp1643-Lfunc_begin13         ;     jumps to Ltmp1643
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1642-Lfunc_begin13         ; >> Call Site 17 <<
	.uleb128 Lfunc_end13-Ltmp1642           ;   Call between Ltmp1642 and Lfunc_end13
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
Ltmp2024:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2024
Lttbase13:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function ti_test_show
lCPI25_0:
	.quad	0x4060400000000000              ; double 130
lCPI25_1:
	.quad	0x3fdae147ae147ae1              ; double 0.41999999999999998
lCPI25_2:
	.quad	0x3fa999999999999a              ; double 0.050000000000000003
lCPI25_3:
	.quad	0x3fea3d70a3d70a3d              ; double 0.81999999999999995
lCPI25_4:
	.quad	0x4066800000000000              ; double 180
lCPI25_5:
	.quad	0x405b800000000000              ; double 110
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_ti_test_show:                          ; @ti_test_show
Lfunc_begin14:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception14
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
	mov	x19, x1
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB25_3
; %bb.1:
Lloh1850:
	adrp	x21, _g_rl_ready@GOTPAGE
Lloh1851:
	ldr	x21, [x21, _g_rl_ready@GOTPAGEOFF]
	ldr	w8, [x21]
Lloh1852:
	adrp	x22, _g_inj_ready@GOTPAGE
Lloh1853:
	ldr	x22, [x22, _g_inj_ready@GOTPAGEOFF]
	ldr	w9, [x22]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB25_5
LBB25_2:
	mov	w0, #0                          ; =0x0
Lloh1854:
	adrp	x8, l__unnamed_cfstring_.17@PAGE
Lloh1855:
	add	x8, x8, l__unnamed_cfstring_.17@PAGEOFF
	b	LBB25_4
LBB25_3:
	mov	w0, #0                          ; =0x0
Lloh1856:
	adrp	x8, l__unnamed_cfstring_.873@PAGE
Lloh1857:
	add	x8, x8, l__unnamed_cfstring_.873@PAGEOFF
LBB25_4:
	str	x8, [x19]
	b	LBB25_21
LBB25_5:
	mov	x20, x0
	bl	_ti_drop_stale_test_window
	bl	_ti_refresh_geometry
	adrp	x24, _gTestWin@PAGE
	ldr	x0, [x24, _gTestWin@PAGEOFF]
	cbz	w20, LBB25_17
; %bb.6:
	adrp	x25, _gTestView@PAGE
	adrp	x23, _gTestLabel@PAGE
	cbz	x0, LBB25_22
; %bb.7:
	ldr	x8, [x25, _gTestView@PAGEOFF]
	cbz	x8, LBB25_22
; %bb.8:
	ldr	x8, [x23, _gTestLabel@PAGEOFF]
	cbz	x8, LBB25_22
LBB25_9:
Ltmp1752:
	bl	_ti_test_layout
Ltmp1753:
; %bb.10:
	ldr	x0, [x24, _gTestWin@PAGEOFF]
Lloh1858:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.875@PAGE
Lloh1859:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.875@PAGEOFF]
Ltmp1754:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1755:
; %bb.11:
	adrp	x8, _gTestShown@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gTestShown@PAGEOFF]
Ltmp1757:
Lloh1860:
	adrp	x0, _gLock@PAGE
Lloh1861:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1758:
; %bb.12:
Lloh1862:
	adrp	x8, _gState@PAGE+352
Lloh1863:
	ldr	x20, [x8, _gState@PAGEOFF+352]
Ltmp1759:
Lloh1864:
	adrp	x0, _gLock@PAGE
Lloh1865:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1760:
; %bb.13:
Lloh1866:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1867:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Lloh1868:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.131@PAGE
Lloh1869:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.131@PAGEOFF]
Ltmp1761:
	str	x20, [sp]
Lloh1870:
	adrp	x2, l__unnamed_cfstring_.878@PAGE
Lloh1871:
	add	x2, x2, l__unnamed_cfstring_.878@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1762:
; %bb.14:
	mov	x20, x0
	ldr	x0, [x23, _gTestLabel@PAGEOFF]
Lloh1872:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.376@PAGE
Lloh1873:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.376@PAGEOFF]
Ltmp1763:
	mov	x2, x20
	bl	_objc_msgSend
Ltmp1764:
; %bb.15:
	mov	x0, x20
	bl	_objc_release
LBB25_16:
Lloh1874:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh1875:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh1876:
	ldr	d0, [x8]
	fmov	d1, #20.00000000
	fadd	d0, d0, d1
Lloh1877:
	adrp	x8, _gState@PAGE+464
Lloh1878:
	add	x8, x8, _gState@PAGEOFF+464
	ldp	d1, d2, [x8]
Ltmp1766:
	stp	d1, d2, [sp, #8]
	str	d0, [sp]
Lloh1879:
	adrp	x0, l__unnamed_cfstring_.881@PAGE
Lloh1880:
	add	x0, x0, l__unnamed_cfstring_.881@PAGEOFF
	bl	_rl_log
Ltmp1767:
	b	LBB25_20
LBB25_17:
	cbz	x0, LBB25_20
; %bb.18:
Lloh1881:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.875@PAGE
Lloh1882:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.875@PAGEOFF]
Ltmp1644:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1645:
LBB25_19:
	adrp	x8, _gTestShown@PAGE
	strb	wzr, [x8, _gTestShown@PAGEOFF]
Lloh1883:
	adrp	x0, l__unnamed_cfstring_.887@PAGE
Lloh1884:
	add	x0, x0, l__unnamed_cfstring_.887@PAGEOFF
	bl	_rl_log
LBB25_20:
	mov	w0, #1                          ; =0x1
LBB25_21:
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	add	sp, sp, #160
	retab
LBB25_22:
	ldr	w8, [x21]
	ldr	w9, [x22]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB25_2
; %bb.23:
Ltmp1647:
	bl	_ti_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1648:
; %bb.24:
	mov	x26, x0
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.888@PAGE
	adrp	x23, _OBJC_SELECTOR_REFERENCES_.892@PAGE
	cbz	x0, LBB25_28
; %bb.25:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.888@PAGEOFF]
Ltmp1650:
	bl	_objc_alloc
Ltmp1651:
; %bb.26:
Lloh1885:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.890@PAGE
Lloh1886:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.890@PAGEOFF]
Ltmp1652:
	mov	x2, x26
	bl	_objc_msgSend
Ltmp1653:
; %bb.27:
	mov	x21, x0
	cbnz	x0, LBB25_33
LBB25_28:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.888@PAGEOFF]
Ltmp1655:
	bl	_objc_alloc
Ltmp1656:
; %bb.29:
	mov	x21, x0
Lloh1887:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.380@PAGE
Lloh1888:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.380@PAGEOFF]
Lloh1889:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.382@PAGE
Lloh1890:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.382@PAGEOFF]
Ltmp1657:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1658:
; %bb.30:
	mov	x22, x0
Lloh1891:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.384@PAGE
Lloh1892:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.384@PAGEOFF]
Ltmp1659:
	bl	_objc_msgSend
Ltmp1660:
; %bb.31:
	ldr	x1, [x23, _OBJC_SELECTOR_REFERENCES_.892@PAGEOFF]
Ltmp1661:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp1662:
; %bb.32:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
	cbz	x21, LBB25_84
LBB25_33:
	str	x26, [sp, #32]                  ; 8-byte Folded Spill
Lloh1893:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.896@PAGE
Lloh1894:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.896@PAGEOFF]
Lloh1895:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.898@PAGE
Lloh1896:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.898@PAGEOFF]
Ltmp1664:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1665:
; %bb.34:
	mov	x20, x0
Lloh1897:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.900@PAGE
Lloh1898:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.900@PAGEOFF]
Ltmp1666:
	mov	x0, x21
	mov	x1, x26
	mov	x2, x20
	bl	_objc_msgSend
Ltmp1667:
; %bb.35:
	mov	x0, x20
	bl	_objc_release
Lloh1899:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.902@PAGE
Lloh1900:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.902@PAGEOFF]
Ltmp1668:
	mov	x0, x21
	mov	x1, x28
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1669:
; %bb.36:
Lloh1901:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh1902:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh1903:
	ldr	d0, [x8]
	fmov	d1, #20.00000000
	fadd	d8, d0, d1
Lloh1904:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.904@PAGE
Lloh1905:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.904@PAGEOFF]
Ltmp1670:
	mov	x0, x21
	mov.16b	v0, v8
	bl	_objc_msgSend
Ltmp1671:
; %bb.37:
Lloh1906:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.906@PAGE
Lloh1907:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.906@PAGEOFF]
Ltmp1672:
	mov	x0, x21
	str	x1, [sp, #40]                   ; 8-byte Folded Spill
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1673:
; %bb.38:
Lloh1908:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.875@PAGE
Lloh1909:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.875@PAGEOFF]
Ltmp1674:
	mov	x0, x21
	str	x1, [sp, #24]                   ; 8-byte Folded Spill
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1675:
; %bb.39:
Lloh1910:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.907@PAGE
Lloh1911:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.907@PAGEOFF]
Ltmp1677:
	bl	_objc_alloc
Ltmp1678:
; %bb.40:
	ldr	x27, [x23, _OBJC_SELECTOR_REFERENCES_.892@PAGEOFF]
Ltmp1679:
	mov	x8, #4641240890982006784        ; =0x4069000000000000
	fmov	d2, x8
Lloh1912:
	adrp	x8, lCPI25_0@PAGE
Lloh1913:
	ldr	d3, [x8, lCPI25_0@PAGEOFF]
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x1, x27
	bl	_objc_msgSend
Ltmp1680:
; %bb.41:
	mov	x23, x0
	cbz	x0, LBB25_73
; %bb.42:
Lloh1914:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.896@PAGE
Lloh1915:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.896@PAGEOFF]
Lloh1916:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.912@PAGE
Lloh1917:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.912@PAGEOFF]
Ltmp1681:
Lloh1918:
	adrp	x8, lCPI25_1@PAGE
Lloh1919:
	ldr	d1, [x8, lCPI25_1@PAGEOFF]
Lloh1920:
	adrp	x8, lCPI25_2@PAGE
Lloh1921:
	ldr	d2, [x8, lCPI25_2@PAGEOFF]
Lloh1922:
	adrp	x8, lCPI25_3@PAGE
Lloh1923:
	ldr	d3, [x8, lCPI25_3@PAGEOFF]
	fmov	d0, #1.00000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1682:
; %bb.43:
Ltmp1683:
	mov	x20, x0
	mov	x0, x23
	mov	x1, x26
	mov	x2, x20
	bl	_objc_msgSend
Ltmp1684:
; %bb.44:
	mov	x0, x20
	bl	_objc_release
Ltmp1685:
	mov	x0, x23
	mov	x1, x28
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1686:
; %bb.45:
Ltmp1687:
	mov	x0, x23
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1688:
; %bb.46:
Lloh1924:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.914@PAGE
Lloh1925:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.914@PAGEOFF]
Ltmp1689:
	mov	x0, x23
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1690:
; %bb.47:
Lloh1926:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.916@PAGE
Lloh1927:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.916@PAGEOFF]
Ltmp1691:
	mov	x0, x23
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1692:
; %bb.48:
	mov	x20, x0
Lloh1928:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.918@PAGE
Lloh1929:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.918@PAGEOFF]
Ltmp1693:
	fmov	d0, #18.00000000
	bl	_objc_msgSend
Ltmp1694:
; %bb.49:
	mov	x0, x20
	bl	_objc_release
Ltmp1695:
	mov	x0, x23
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1696:
; %bb.50:
	mov	x20, x0
Lloh1930:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.920@PAGE
Lloh1931:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.920@PAGEOFF]
Ltmp1697:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1698:
; %bb.51:
	mov	x0, x20
	bl	_objc_release
Lloh1932:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.922@PAGE
Lloh1933:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.922@PAGEOFF]
Ltmp1699:
	mov	x0, x23
	mov	x1, x28
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp1700:
; %bb.52:
Lloh1934:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.923@PAGE
Lloh1935:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.923@PAGEOFF]
Ltmp1702:
	bl	_objc_alloc
Ltmp1703:
; %bb.53:
Ltmp1704:
Lloh1936:
	adrp	x8, lCPI25_4@PAGE
Lloh1937:
	ldr	d2, [x8, lCPI25_4@PAGEOFF]
Lloh1938:
	adrp	x8, lCPI25_5@PAGE
Lloh1939:
	ldr	d3, [x8, lCPI25_5@PAGEOFF]
	fmov	d0, #10.00000000
	fmov	d1, #10.00000000
	mov	x1, x27
	bl	_objc_msgSend
Ltmp1705:
; %bb.54:
	mov	x27, x0
Lloh1940:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.896@PAGE
Lloh1941:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.896@PAGEOFF]
Ltmp1706:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1707:
; %bb.55:
Ltmp1708:
	mov	x20, x0
	mov	x0, x27
	mov	x1, x26
	mov	x2, x20
	bl	_objc_msgSend
Ltmp1709:
; %bb.56:
	mov	x0, x20
	bl	_objc_release
Lloh1942:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.376@PAGE
Lloh1943:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.376@PAGEOFF]
Ltmp1710:
Lloh1944:
	adrp	x2, l__unnamed_cfstring_.926@PAGE
Lloh1945:
	add	x2, x2, l__unnamed_cfstring_.926@PAGEOFF
	mov	x0, x27
	bl	_objc_msgSend
Ltmp1711:
; %bb.57:
Lloh1946:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.896@PAGE
Lloh1947:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.896@PAGEOFF]
Lloh1948:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.928@PAGE
Lloh1949:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.928@PAGEOFF]
Ltmp1712:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1713:
; %bb.58:
	mov	x20, x0
Lloh1950:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.930@PAGE
Lloh1951:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.930@PAGEOFF]
Ltmp1714:
	mov	x0, x27
	mov	x2, x20
	bl	_objc_msgSend
Ltmp1715:
; %bb.59:
	mov	x0, x20
	bl	_objc_release
Lloh1952:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.931@PAGE
Lloh1953:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.931@PAGEOFF]
Lloh1954:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.933@PAGE
Lloh1955:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.933@PAGEOFF]
Ltmp1716:
	fmov	d0, #20.00000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1717:
; %bb.60:
	mov	x20, x0
Lloh1956:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.935@PAGE
Lloh1957:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.935@PAGEOFF]
Ltmp1718:
	mov	x0, x27
	mov	x2, x20
	bl	_objc_msgSend
Ltmp1719:
; %bb.61:
	mov	x0, x20
	bl	_objc_release
Lloh1958:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.937@PAGE
Lloh1959:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.937@PAGEOFF]
Ltmp1720:
	mov	x0, x27
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1721:
; %bb.62:
Lloh1960:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.939@PAGE
Lloh1961:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.939@PAGEOFF]
Ltmp1722:
	mov	x0, x27
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1723:
; %bb.63:
Lloh1962:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.941@PAGE
Lloh1963:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.941@PAGEOFF]
Ltmp1724:
	mov	x0, x27
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1725:
; %bb.64:
Ltmp1726:
	mov	x0, x27
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1727:
; %bb.65:
Ltmp1728:
	mov	x0, x27
	mov	x1, x28
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp1729:
; %bb.66:
Lloh1964:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.943@PAGE
Lloh1965:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.943@PAGEOFF]
Ltmp1730:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x27
	bl	_objc_msgSend
Ltmp1731:
; %bb.67:
Ltmp1732:
	mov	x0, x21
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
Ltmp1733:
; %bb.68:
	mov	x0, x21
	bl	_objc_retain
	ldr	x0, [x24, _gTestWin@PAGEOFF]
	str	x21, [x24, _gTestWin@PAGEOFF]
	bl	_objc_release
	mov	x0, x23
	bl	_objc_retain
	ldr	x0, [x25, _gTestView@PAGEOFF]
	str	x23, [x25, _gTestView@PAGEOFF]
	bl	_objc_release
Ltmp1734:
Lloh1966:
	adrp	x0, _gLock@PAGE
Lloh1967:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1735:
; %bb.69:
	mov	x0, x27
	bl	_objc_retain
	adrp	x8, _gTestLabel@PAGE
	ldr	x0, [x8, _gTestLabel@PAGEOFF]
	str	x27, [x8, _gTestLabel@PAGEOFF]
	bl	_objc_release
Ltmp1736:
Lloh1968:
	adrp	x0, _gLock@PAGE
Lloh1969:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1737:
; %bb.70:
Lloh1970:
	adrp	x8, _g_inj_sbpid@GOTPAGE
Lloh1971:
	ldr	x8, [x8, _g_inj_sbpid@GOTPAGEOFF]
Lloh1972:
	ldr	x8, [x8]
	adrp	x9, _gTestWindowSBpid@PAGE
	str	x8, [x9, _gTestWindowSBpid@PAGEOFF]
Lloh1973:
	adrp	x8, _gTestWindowModeKnown@PAGE
	strb	wzr, [x8, _gTestWindowModeKnown@PAGEOFF]
Lloh1974:
	adrp	x8, _gTestWindowMode@PAGE
	str	wzr, [x8, _gTestWindowMode@PAGEOFF]
Lloh1975:
	adrp	x8, _gTestShown@PAGE
	strb	wzr, [x8, _gTestShown@PAGEOFF]
Ltmp1738:
	mov	x0, x21
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_rl_when_app_gone
Ltmp1739:
LBB25_71:
Ltmp1741:
	str	d8, [sp]
Lloh1976:
	adrp	x0, l__unnamed_cfstring_.946@PAGE
Lloh1977:
	add	x0, x0, l__unnamed_cfstring_.946@PAGEOFF
	bl	_rl_log
Ltmp1742:
; %bb.72:
	mov	x0, x27
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
	adrp	x23, _gTestLabel@PAGE
	b	LBB25_9
LBB25_73:
Ltmp1744:
	mov	x0, x21
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1745:
LBB25_74:
Lloh1978:
	adrp	x8, l__unnamed_cfstring_.910@PAGE
Lloh1979:
	add	x8, x8, l__unnamed_cfstring_.910@PAGEOFF
	str	x8, [x19]
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	b	LBB25_85
LBB25_75:
Ltmp1746:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB25_102
; %bb.76:
	mov	x0, x22
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB25_74
LBB25_77:
Ltmp1740:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB25_102
; %bb.78:
	mov	x0, x22
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB25_71
LBB25_79:
Ltmp1649:
	b	LBB25_101
LBB25_80:
Ltmp1654:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB25_102
; %bb.81:
	mov	x0, x22
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB25_28
LBB25_82:
Ltmp1663:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB25_102
; %bb.83:
	mov	x0, x22
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB25_84:
Lloh1980:
	adrp	x8, l__unnamed_cfstring_.895@PAGE
Lloh1981:
	add	x8, x8, l__unnamed_cfstring_.895@PAGEOFF
	str	x8, [x19]
	mov	x0, x26
LBB25_85:
	bl	_objc_release
LBB25_86:
	mov	w0, #0                          ; =0x0
	b	LBB25_21
LBB25_87:
Ltmp1646:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB25_108
; %bb.88:
	mov	x0, x22
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB25_19
LBB25_89:
Ltmp1676:
	b	LBB25_101
LBB25_90:
Ltmp1765:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB25_96
; %bb.91:
	mov	x0, x22
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB25_16
LBB25_92:
Ltmp1756:
	b	LBB25_95
LBB25_93:
Ltmp1701:
	b	LBB25_101
LBB25_94:
Ltmp1768:
LBB25_95:
	mov	x22, x0
LBB25_96:
	cmp	w1, #1
	b.ne	LBB25_108
; %bb.97:
	mov	x0, x22
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh1982:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1983:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Lloh1984:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.131@PAGE
Lloh1985:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.131@PAGEOFF]
Ltmp1769:
	str	x20, [sp]
Lloh1986:
	adrp	x2, l__unnamed_cfstring_.884@PAGE
Lloh1987:
	add	x2, x2, l__unnamed_cfstring_.884@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1770:
; %bb.98:
	bl	_objc_autorelease
	str	x0, [x19]
	adrp	x8, _gTestShown@PAGE
	strb	wzr, [x8, _gTestShown@PAGEOFF]
	b	LBB25_105
LBB25_99:
Ltmp1771:
	b	LBB25_107
LBB25_100:
Ltmp1743:
LBB25_101:
	mov	x22, x0
LBB25_102:
	cmp	w1, #1
	b.ne	LBB25_108
; %bb.103:
	mov	x0, x22
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh1988:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh1989:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Lloh1990:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.131@PAGE
Lloh1991:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.131@PAGEOFF]
Ltmp1747:
	str	x20, [sp]
Lloh1992:
	adrp	x2, l__unnamed_cfstring_.949@PAGE
Lloh1993:
	add	x2, x2, l__unnamed_cfstring_.949@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1748:
; %bb.104:
	bl	_objc_autorelease
	str	x0, [x19]
Ltmp1749:
	bl	_ti_test_window_retire
Ltmp1750:
LBB25_105:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB25_86
LBB25_106:
Ltmp1751:
LBB25_107:
	mov	x22, x0
	bl	_objc_end_catch
LBB25_108:
	mov	x0, x22
	bl	__Unwind_Resume
	.loh AdrpLdrGot	Lloh1852, Lloh1853
	.loh AdrpLdrGot	Lloh1850, Lloh1851
	.loh AdrpAdd	Lloh1854, Lloh1855
	.loh AdrpAdd	Lloh1856, Lloh1857
	.loh AdrpLdr	Lloh1858, Lloh1859
	.loh AdrpAdd	Lloh1860, Lloh1861
	.loh AdrpAdd	Lloh1864, Lloh1865
	.loh AdrpLdr	Lloh1862, Lloh1863
	.loh AdrpAdd	Lloh1870, Lloh1871
	.loh AdrpLdr	Lloh1868, Lloh1869
	.loh AdrpAdrp	Lloh1866, Lloh1868
	.loh AdrpLdr	Lloh1866, Lloh1867
	.loh AdrpLdr	Lloh1872, Lloh1873
	.loh AdrpAdd	Lloh1879, Lloh1880
	.loh AdrpAdd	Lloh1877, Lloh1878
	.loh AdrpLdrGotLdr	Lloh1874, Lloh1875, Lloh1876
	.loh AdrpLdr	Lloh1881, Lloh1882
	.loh AdrpAdd	Lloh1883, Lloh1884
	.loh AdrpLdr	Lloh1885, Lloh1886
	.loh AdrpLdr	Lloh1889, Lloh1890
	.loh AdrpAdrp	Lloh1887, Lloh1889
	.loh AdrpLdr	Lloh1887, Lloh1888
	.loh AdrpLdr	Lloh1891, Lloh1892
	.loh AdrpLdr	Lloh1895, Lloh1896
	.loh AdrpAdrp	Lloh1893, Lloh1895
	.loh AdrpLdr	Lloh1893, Lloh1894
	.loh AdrpLdr	Lloh1897, Lloh1898
	.loh AdrpLdr	Lloh1899, Lloh1900
	.loh AdrpLdr	Lloh1904, Lloh1905
	.loh AdrpLdrGotLdr	Lloh1901, Lloh1902, Lloh1903
	.loh AdrpLdr	Lloh1906, Lloh1907
	.loh AdrpLdr	Lloh1908, Lloh1909
	.loh AdrpLdr	Lloh1910, Lloh1911
	.loh AdrpLdr	Lloh1912, Lloh1913
	.loh AdrpLdr	Lloh1922, Lloh1923
	.loh AdrpAdrp	Lloh1920, Lloh1922
	.loh AdrpLdr	Lloh1920, Lloh1921
	.loh AdrpAdrp	Lloh1918, Lloh1920
	.loh AdrpLdr	Lloh1918, Lloh1919
	.loh AdrpAdrp	Lloh1916, Lloh1918
	.loh AdrpLdr	Lloh1916, Lloh1917
	.loh AdrpAdrp	Lloh1914, Lloh1916
	.loh AdrpLdr	Lloh1914, Lloh1915
	.loh AdrpLdr	Lloh1924, Lloh1925
	.loh AdrpLdr	Lloh1926, Lloh1927
	.loh AdrpLdr	Lloh1928, Lloh1929
	.loh AdrpLdr	Lloh1930, Lloh1931
	.loh AdrpLdr	Lloh1932, Lloh1933
	.loh AdrpLdr	Lloh1934, Lloh1935
	.loh AdrpLdr	Lloh1938, Lloh1939
	.loh AdrpAdrp	Lloh1936, Lloh1938
	.loh AdrpLdr	Lloh1936, Lloh1937
	.loh AdrpLdr	Lloh1940, Lloh1941
	.loh AdrpAdd	Lloh1944, Lloh1945
	.loh AdrpLdr	Lloh1942, Lloh1943
	.loh AdrpLdr	Lloh1948, Lloh1949
	.loh AdrpAdrp	Lloh1946, Lloh1948
	.loh AdrpLdr	Lloh1946, Lloh1947
	.loh AdrpLdr	Lloh1950, Lloh1951
	.loh AdrpLdr	Lloh1954, Lloh1955
	.loh AdrpAdrp	Lloh1952, Lloh1954
	.loh AdrpLdr	Lloh1952, Lloh1953
	.loh AdrpLdr	Lloh1956, Lloh1957
	.loh AdrpLdr	Lloh1958, Lloh1959
	.loh AdrpLdr	Lloh1960, Lloh1961
	.loh AdrpLdr	Lloh1962, Lloh1963
	.loh AdrpLdr	Lloh1964, Lloh1965
	.loh AdrpAdd	Lloh1966, Lloh1967
	.loh AdrpAdd	Lloh1968, Lloh1969
	.loh AdrpAdrp	Lloh1974, Lloh1975
	.loh AdrpAdrp	Lloh1973, Lloh1974
	.loh AdrpLdrGotLdr	Lloh1970, Lloh1971, Lloh1972
	.loh AdrpAdd	Lloh1976, Lloh1977
	.loh AdrpAdd	Lloh1978, Lloh1979
	.loh AdrpAdd	Lloh1980, Lloh1981
	.loh AdrpAdd	Lloh1986, Lloh1987
	.loh AdrpLdr	Lloh1984, Lloh1985
	.loh AdrpAdrp	Lloh1982, Lloh1984
	.loh AdrpLdr	Lloh1982, Lloh1983
	.loh AdrpAdd	Lloh1992, Lloh1993
	.loh AdrpLdr	Lloh1990, Lloh1991
	.loh AdrpAdrp	Lloh1988, Lloh1990
	.loh AdrpLdr	Lloh1988, Lloh1989
Lfunc_end14:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table25:
Lexception14:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase14-Lttbaseref14
Lttbaseref14:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end14-Lcst_begin14
Lcst_begin14:
	.uleb128 Lfunc_begin14-Lfunc_begin14    ; >> Call Site 1 <<
	.uleb128 Ltmp1752-Lfunc_begin14         ;   Call between Lfunc_begin14 and Ltmp1752
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1752-Lfunc_begin14         ; >> Call Site 2 <<
	.uleb128 Ltmp1755-Ltmp1752              ;   Call between Ltmp1752 and Ltmp1755
	.uleb128 Ltmp1756-Lfunc_begin14         ;     jumps to Ltmp1756
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1757-Lfunc_begin14         ; >> Call Site 3 <<
	.uleb128 Ltmp1760-Ltmp1757              ;   Call between Ltmp1757 and Ltmp1760
	.uleb128 Ltmp1768-Lfunc_begin14         ;     jumps to Ltmp1768
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1761-Lfunc_begin14         ; >> Call Site 4 <<
	.uleb128 Ltmp1764-Ltmp1761              ;   Call between Ltmp1761 and Ltmp1764
	.uleb128 Ltmp1765-Lfunc_begin14         ;     jumps to Ltmp1765
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1764-Lfunc_begin14         ; >> Call Site 5 <<
	.uleb128 Ltmp1766-Ltmp1764              ;   Call between Ltmp1764 and Ltmp1766
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1766-Lfunc_begin14         ; >> Call Site 6 <<
	.uleb128 Ltmp1767-Ltmp1766              ;   Call between Ltmp1766 and Ltmp1767
	.uleb128 Ltmp1768-Lfunc_begin14         ;     jumps to Ltmp1768
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1644-Lfunc_begin14         ; >> Call Site 7 <<
	.uleb128 Ltmp1645-Ltmp1644              ;   Call between Ltmp1644 and Ltmp1645
	.uleb128 Ltmp1646-Lfunc_begin14         ;     jumps to Ltmp1646
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1645-Lfunc_begin14         ; >> Call Site 8 <<
	.uleb128 Ltmp1647-Ltmp1645              ;   Call between Ltmp1645 and Ltmp1647
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1647-Lfunc_begin14         ; >> Call Site 9 <<
	.uleb128 Ltmp1648-Ltmp1647              ;   Call between Ltmp1647 and Ltmp1648
	.uleb128 Ltmp1649-Lfunc_begin14         ;     jumps to Ltmp1649
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1650-Lfunc_begin14         ; >> Call Site 10 <<
	.uleb128 Ltmp1653-Ltmp1650              ;   Call between Ltmp1650 and Ltmp1653
	.uleb128 Ltmp1654-Lfunc_begin14         ;     jumps to Ltmp1654
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1655-Lfunc_begin14         ; >> Call Site 11 <<
	.uleb128 Ltmp1662-Ltmp1655              ;   Call between Ltmp1655 and Ltmp1662
	.uleb128 Ltmp1663-Lfunc_begin14         ;     jumps to Ltmp1663
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1662-Lfunc_begin14         ; >> Call Site 12 <<
	.uleb128 Ltmp1664-Ltmp1662              ;   Call between Ltmp1662 and Ltmp1664
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1664-Lfunc_begin14         ; >> Call Site 13 <<
	.uleb128 Ltmp1667-Ltmp1664              ;   Call between Ltmp1664 and Ltmp1667
	.uleb128 Ltmp1676-Lfunc_begin14         ;     jumps to Ltmp1676
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1667-Lfunc_begin14         ; >> Call Site 14 <<
	.uleb128 Ltmp1668-Ltmp1667              ;   Call between Ltmp1667 and Ltmp1668
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1668-Lfunc_begin14         ; >> Call Site 15 <<
	.uleb128 Ltmp1675-Ltmp1668              ;   Call between Ltmp1668 and Ltmp1675
	.uleb128 Ltmp1676-Lfunc_begin14         ;     jumps to Ltmp1676
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1677-Lfunc_begin14         ; >> Call Site 16 <<
	.uleb128 Ltmp1684-Ltmp1677              ;   Call between Ltmp1677 and Ltmp1684
	.uleb128 Ltmp1701-Lfunc_begin14         ;     jumps to Ltmp1701
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1684-Lfunc_begin14         ; >> Call Site 17 <<
	.uleb128 Ltmp1685-Ltmp1684              ;   Call between Ltmp1684 and Ltmp1685
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1685-Lfunc_begin14         ; >> Call Site 18 <<
	.uleb128 Ltmp1694-Ltmp1685              ;   Call between Ltmp1685 and Ltmp1694
	.uleb128 Ltmp1701-Lfunc_begin14         ;     jumps to Ltmp1701
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1694-Lfunc_begin14         ; >> Call Site 19 <<
	.uleb128 Ltmp1695-Ltmp1694              ;   Call between Ltmp1694 and Ltmp1695
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1695-Lfunc_begin14         ; >> Call Site 20 <<
	.uleb128 Ltmp1698-Ltmp1695              ;   Call between Ltmp1695 and Ltmp1698
	.uleb128 Ltmp1701-Lfunc_begin14         ;     jumps to Ltmp1701
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1698-Lfunc_begin14         ; >> Call Site 21 <<
	.uleb128 Ltmp1699-Ltmp1698              ;   Call between Ltmp1698 and Ltmp1699
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1699-Lfunc_begin14         ; >> Call Site 22 <<
	.uleb128 Ltmp1700-Ltmp1699              ;   Call between Ltmp1699 and Ltmp1700
	.uleb128 Ltmp1701-Lfunc_begin14         ;     jumps to Ltmp1701
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1702-Lfunc_begin14         ; >> Call Site 23 <<
	.uleb128 Ltmp1709-Ltmp1702              ;   Call between Ltmp1702 and Ltmp1709
	.uleb128 Ltmp1743-Lfunc_begin14         ;     jumps to Ltmp1743
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1709-Lfunc_begin14         ; >> Call Site 24 <<
	.uleb128 Ltmp1710-Ltmp1709              ;   Call between Ltmp1709 and Ltmp1710
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1710-Lfunc_begin14         ; >> Call Site 25 <<
	.uleb128 Ltmp1715-Ltmp1710              ;   Call between Ltmp1710 and Ltmp1715
	.uleb128 Ltmp1743-Lfunc_begin14         ;     jumps to Ltmp1743
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1715-Lfunc_begin14         ; >> Call Site 26 <<
	.uleb128 Ltmp1716-Ltmp1715              ;   Call between Ltmp1715 and Ltmp1716
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1716-Lfunc_begin14         ; >> Call Site 27 <<
	.uleb128 Ltmp1719-Ltmp1716              ;   Call between Ltmp1716 and Ltmp1719
	.uleb128 Ltmp1743-Lfunc_begin14         ;     jumps to Ltmp1743
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1719-Lfunc_begin14         ; >> Call Site 28 <<
	.uleb128 Ltmp1720-Ltmp1719              ;   Call between Ltmp1719 and Ltmp1720
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1720-Lfunc_begin14         ; >> Call Site 29 <<
	.uleb128 Ltmp1733-Ltmp1720              ;   Call between Ltmp1720 and Ltmp1733
	.uleb128 Ltmp1743-Lfunc_begin14         ;     jumps to Ltmp1743
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1733-Lfunc_begin14         ; >> Call Site 30 <<
	.uleb128 Ltmp1734-Ltmp1733              ;   Call between Ltmp1733 and Ltmp1734
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1734-Lfunc_begin14         ; >> Call Site 31 <<
	.uleb128 Ltmp1735-Ltmp1734              ;   Call between Ltmp1734 and Ltmp1735
	.uleb128 Ltmp1743-Lfunc_begin14         ;     jumps to Ltmp1743
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1735-Lfunc_begin14         ; >> Call Site 32 <<
	.uleb128 Ltmp1736-Ltmp1735              ;   Call between Ltmp1735 and Ltmp1736
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1736-Lfunc_begin14         ; >> Call Site 33 <<
	.uleb128 Ltmp1737-Ltmp1736              ;   Call between Ltmp1736 and Ltmp1737
	.uleb128 Ltmp1743-Lfunc_begin14         ;     jumps to Ltmp1743
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1738-Lfunc_begin14         ; >> Call Site 34 <<
	.uleb128 Ltmp1739-Ltmp1738              ;   Call between Ltmp1738 and Ltmp1739
	.uleb128 Ltmp1740-Lfunc_begin14         ;     jumps to Ltmp1740
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1741-Lfunc_begin14         ; >> Call Site 35 <<
	.uleb128 Ltmp1742-Ltmp1741              ;   Call between Ltmp1741 and Ltmp1742
	.uleb128 Ltmp1743-Lfunc_begin14         ;     jumps to Ltmp1743
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1742-Lfunc_begin14         ; >> Call Site 36 <<
	.uleb128 Ltmp1744-Ltmp1742              ;   Call between Ltmp1742 and Ltmp1744
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1744-Lfunc_begin14         ; >> Call Site 37 <<
	.uleb128 Ltmp1745-Ltmp1744              ;   Call between Ltmp1744 and Ltmp1745
	.uleb128 Ltmp1746-Lfunc_begin14         ;     jumps to Ltmp1746
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1745-Lfunc_begin14         ; >> Call Site 38 <<
	.uleb128 Ltmp1769-Ltmp1745              ;   Call between Ltmp1745 and Ltmp1769
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1769-Lfunc_begin14         ; >> Call Site 39 <<
	.uleb128 Ltmp1770-Ltmp1769              ;   Call between Ltmp1769 and Ltmp1770
	.uleb128 Ltmp1771-Lfunc_begin14         ;     jumps to Ltmp1771
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1770-Lfunc_begin14         ; >> Call Site 40 <<
	.uleb128 Ltmp1747-Ltmp1770              ;   Call between Ltmp1770 and Ltmp1747
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1747-Lfunc_begin14         ; >> Call Site 41 <<
	.uleb128 Ltmp1748-Ltmp1747              ;   Call between Ltmp1747 and Ltmp1748
	.uleb128 Ltmp1751-Lfunc_begin14         ;     jumps to Ltmp1751
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1748-Lfunc_begin14         ; >> Call Site 42 <<
	.uleb128 Ltmp1749-Ltmp1748              ;   Call between Ltmp1748 and Ltmp1749
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1749-Lfunc_begin14         ; >> Call Site 43 <<
	.uleb128 Ltmp1750-Ltmp1749              ;   Call between Ltmp1749 and Ltmp1750
	.uleb128 Ltmp1751-Lfunc_begin14         ;     jumps to Ltmp1751
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1750-Lfunc_begin14         ; >> Call Site 44 <<
	.uleb128 Lfunc_end14-Ltmp1750           ;   Call between Ltmp1750 and Lfunc_end14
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
Ltmp2025:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2025
Lttbase14:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_touchinject_test_tap           ; -- Begin function touchinject_test_tap
	.p2align	2
_touchinject_test_tap:                  ; @touchinject_test_tap
Lfunc_begin15:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception15
; %bb.0:
	pacibsp
	sub	sp, sp, #192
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
	mov	x19, x0
Lloh1994:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1995:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1996:
	ldr	x8, [x8]
	str	x8, [sp, #72]
	bl	_objc_retain
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB26_3
; %bb.1:
Lloh1997:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1998:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1999:
	ldr	w8, [x8]
Lloh2000:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh2001:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh2002:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB26_5
; %bb.2:
Lloh2003:
	adrp	x0, l__unnamed_cfstring_.230@PAGE
Lloh2004:
	add	x0, x0, l__unnamed_cfstring_.230@PAGEOFF
	b	LBB26_4
LBB26_3:
Lloh2005:
	adrp	x0, l__unnamed_cfstring_.219@PAGE
Lloh2006:
	add	x0, x0, l__unnamed_cfstring_.219@PAGEOFF
LBB26_4:
	mov	x1, #0                          ; =0x0
	bl	_ti_error_result
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	LBB26_38
LBB26_5:
	adrp	x8, _gTestShown@PAGE
	ldrb	w8, [x8, _gTestShown@PAGEOFF]
	tbz	w8, #0, LBB26_7
; %bb.6:
	mov	x20, #0                         ; =0x0
	b	LBB26_9
LBB26_7:
	str	xzr, [sp, #16]
Ltmp1772:
	add	x1, sp, #16
	mov	w0, #1                          ; =0x1
	bl	_ti_test_show
Ltmp1773:
; %bb.8:
	mov	x21, x0
	ldr	x20, [sp, #16]
	mov	x0, x20
	bl	_objc_retain
	tbz	w21, #0, LBB26_35
LBB26_9:
Ltmp1777:
	bl	_ti_test_layout
Ltmp1778:
; %bb.10:
Ltmp1780:
Lloh2007:
	adrp	x0, _gLock@PAGE
Lloh2008:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1781:
; %bb.11:
Lloh2009:
	adrp	x8, _gState@PAGE+352
Lloh2010:
	add	x8, x8, _gState@PAGEOFF+352
	ldr	w21, [x8, #192]
	ldp	d9, d8, [x8, #128]
	ldr	x25, [x8]
Ltmp1782:
Lloh2011:
	adrp	x0, _gLock@PAGE
Lloh2012:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1783:
; %bb.12:
	cbz	w21, LBB26_34
; %bb.13:
Ltmp1784:
Lloh2013:
	adrp	x1, l__unnamed_cfstring_.99@PAGE
Lloh2014:
	add	x1, x1, l__unnamed_cfstring_.99@PAGEOFF
	fmov	d2, #30.00000000
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov	w0, #0                          ; =0x0
	mov	x2, x19
	bl	_touchinject_tap_ex
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1785:
; %bb.14:
Ltmp1786:
	mov	x22, x0
	mov	w0, #14464                      ; =0x3880
	movk	w0, #1, lsl #16
	bl	_usleep
Ltmp1787:
; %bb.15:
Ltmp1789:
Lloh2015:
	adrp	x0, _gLock@PAGE
Lloh2016:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1790:
; %bb.16:
Lloh2017:
	adrp	x8, _gState@PAGE+352
Lloh2018:
	ldr	x26, [x8, _gState@PAGEOFF+352]
Ltmp1791:
Lloh2019:
	adrp	x0, _gLock@PAGE
Lloh2020:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1792:
; %bb.17:
Lloh2021:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.232@PAGE
Lloh2022:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.232@PAGEOFF]
Ltmp1794:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp1795:
; %bb.18:
Ltmp1796:
	mov	x21, x0
	bl	_ti_test_info
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1797:
; %bb.19:
	mov	x27, x0
Lloh2023:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh2024:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Ltmp1798:
Lloh2025:
	adrp	x3, l__unnamed_cfstring_.206@PAGE
Lloh2026:
	add	x3, x3, l__unnamed_cfstring_.206@PAGEOFF
	mov	x0, x21
	mov	x1, x24
	mov	x2, x27
	bl	_objc_msgSend
Ltmp1799:
; %bb.20:
	mov	x0, x27
	bl	_objc_release
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh2027:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.65@PAGE
Lloh2028:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.65@PAGEOFF]
Ltmp1800:
	mov	x1, x27
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1801:
; %bb.21:
Ltmp1802:
	mov	x28, x0
Lloh2029:
	adrp	x3, l__unnamed_cfstring_.325@PAGE
Lloh2030:
	add	x3, x3, l__unnamed_cfstring_.325@PAGEOFF
	mov	x0, x21
	mov	x1, x24
	mov	x2, x28
	bl	_objc_msgSend
Ltmp1803:
; %bb.22:
	mov	x0, x28
	bl	_objc_release
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp1804:
	mov	x1, x27
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1805:
; %bb.23:
Ltmp1806:
	mov	x27, x0
Lloh2031:
	adrp	x3, l__unnamed_cfstring_.328@PAGE
Lloh2032:
	add	x3, x3, l__unnamed_cfstring_.328@PAGEOFF
	mov	x0, x21
	mov	x1, x24
	mov	x2, x27
	bl	_objc_msgSend
Ltmp1807:
; %bb.24:
	mov	x0, x27
	bl	_objc_release
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	cmp	x26, x25
	cset	w2, gt
Lloh2033:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh2034:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
Ltmp1808:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1809:
; %bb.25:
Ltmp1810:
	mov	x25, x0
Lloh2035:
	adrp	x3, l__unnamed_cfstring_.331@PAGE
Lloh2036:
	add	x3, x3, l__unnamed_cfstring_.331@PAGEOFF
	mov	x0, x21
	mov	x1, x24
	mov	x2, x25
	bl	_objc_msgSend
Ltmp1811:
; %bb.26:
	mov	x0, x25
	bl	_objc_release
Lloh2037:
	adrp	x8, l__unnamed_cfstring_.40@PAGE
Lloh2038:
	add	x8, x8, l__unnamed_cfstring_.40@PAGEOFF
	str	x8, [sp, #24]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh2039:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh2040:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
Ltmp1812:
	mov	x1, x26
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1813:
; %bb.27:
	mov	x25, x0
	str	x0, [sp, #48]
Lloh2041:
	adrp	x8, l__unnamed_cfstring_.45@PAGE
Lloh2042:
	add	x8, x8, l__unnamed_cfstring_.45@PAGEOFF
	str	x8, [sp, #32]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Ltmp1814:
	mov	x1, x26
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1815:
; %bb.28:
	mov	x26, x0
Lloh2043:
	adrp	x8, l__unnamed_cfstring_.334@PAGE
Lloh2044:
	add	x8, x8, l__unnamed_cfstring_.334@PAGEOFF
	str	x8, [sp, #40]
Lloh2045:
	adrp	x8, l__unnamed_cfstring_.99@PAGE
Lloh2046:
	add	x8, x8, l__unnamed_cfstring_.99@PAGEOFF
	stp	x0, x8, [sp, #56]
Lloh2047:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGE
Lloh2048:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.46@PAGEOFF]
Lloh2049:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.48@PAGE
Lloh2050:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.48@PAGEOFF]
Ltmp1816:
	add	x2, sp, #48
	add	x3, sp, #24
	mov	w4, #3                          ; =0x3
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1817:
; %bb.29:
Ltmp1818:
	mov	x23, x0
Lloh2051:
	adrp	x3, l__unnamed_cfstring_.337@PAGE
Lloh2052:
	add	x3, x3, l__unnamed_cfstring_.337@PAGEOFF
	mov	x0, x21
	mov	x1, x24
	mov	x2, x23
	bl	_objc_msgSend
Ltmp1819:
; %bb.30:
Ltmp1821:
	mov	x0, x23
	bl	_objc_release
Ltmp1822:
; %bb.31:
Ltmp1823:
	mov	x0, x26
	bl	_objc_release
Ltmp1824:
; %bb.32:
Ltmp1825:
	mov	x0, x25
	bl	_objc_release
Ltmp1826:
; %bb.33:
Ltmp1827:
	mov	x0, x22
	bl	_objc_release
Ltmp1828:
	b	LBB26_37
LBB26_34:
Ltmp1829:
Lloh2053:
	adrp	x0, l__unnamed_cfstring_.322@PAGE
Lloh2054:
	add	x0, x0, l__unnamed_cfstring_.322@PAGEOFF
	mov	x1, #0                          ; =0x0
	bl	_ti_error_result
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1830:
	b	LBB26_36
LBB26_35:
Lloh2055:
	adrp	x8, l__unnamed_cfstring_.319@PAGE
Lloh2056:
	add	x8, x8, l__unnamed_cfstring_.319@PAGEOFF
	cmp	x20, #0
	csel	x0, x8, x20, eq
Ltmp1774:
	mov	x1, #0                          ; =0x0
	bl	_ti_error_result
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1775:
LBB26_36:
	mov	x21, x0
LBB26_37:
Ltmp1845:
	mov	x0, x20
	bl	_objc_release
Ltmp1846:
LBB26_38:
Ltmp1847:
	mov	x0, x19
	bl	_objc_release
Ltmp1848:
; %bb.39:
	ldr	x8, [sp, #72]
Lloh2057:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2058:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2059:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB26_41
; %bb.40:
	mov	x0, x21
	ldp	x29, x30, [sp, #176]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #160]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #144]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #128]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #112]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #96]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #80]               ; 16-byte Folded Reload
	add	sp, sp, #192
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2026
	brk	#0xc471
Ltmp2026:
	b	_objc_autoreleaseReturnValue
LBB26_41:
	bl	___stack_chk_fail
LBB26_42:
Ltmp1776:
	b	LBB26_48
LBB26_43:
Ltmp1793:
	b	LBB26_48
LBB26_44:
Ltmp1788:
	b	LBB26_48
LBB26_45:
Ltmp1779:
	b	LBB26_48
LBB26_46:
Ltmp1831:
	b	LBB26_48
LBB26_47:
Ltmp1820:
LBB26_48:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB26_58
; %bb.49:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh2060:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh2061:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Lloh2062:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.131@PAGE
Lloh2063:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.131@PAGEOFF]
Ltmp1832:
	str	x20, [sp]
Lloh2064:
	adrp	x2, l__unnamed_cfstring_.340@PAGE
Lloh2065:
	add	x2, x2, l__unnamed_cfstring_.340@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1833:
; %bb.50:
	mov	x22, x0
Lloh2066:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.870@PAGE
Lloh2067:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.870@PAGEOFF]
Ltmp1834:
	bl	_objc_msgSend
Ltmp1835:
; %bb.51:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
Ltmp1836:
	mov	x0, x8
	bl	_objc_release
Ltmp1837:
; %bb.52:
Ltmp1838:
	mov	x0, x22
	mov	x1, #0                          ; =0x0
	bl	_ti_error_result
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1839:
; %bb.53:
Ltmp1841:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Ltmp1842:
; %bb.54:
Ltmp1843:
	mov	x0, x20
	bl	_objc_release
Ltmp1844:
; %bb.55:
	bl	_objc_end_catch
	b	LBB26_38
LBB26_56:
Ltmp1840:
	mov	x20, x0
	bl	_objc_end_catch
	b	LBB26_58
LBB26_57:
Ltmp1849:
	mov	x20, x0
LBB26_58:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1994, Lloh1995, Lloh1996
	.loh AdrpLdrGotLdr	Lloh2000, Lloh2001, Lloh2002
	.loh AdrpLdrGotLdr	Lloh1997, Lloh1998, Lloh1999
	.loh AdrpAdd	Lloh2003, Lloh2004
	.loh AdrpAdd	Lloh2005, Lloh2006
	.loh AdrpAdd	Lloh2007, Lloh2008
	.loh AdrpAdd	Lloh2011, Lloh2012
	.loh AdrpAdd	Lloh2009, Lloh2010
	.loh AdrpAdd	Lloh2013, Lloh2014
	.loh AdrpAdd	Lloh2015, Lloh2016
	.loh AdrpAdd	Lloh2019, Lloh2020
	.loh AdrpLdr	Lloh2017, Lloh2018
	.loh AdrpLdr	Lloh2021, Lloh2022
	.loh AdrpAdd	Lloh2025, Lloh2026
	.loh AdrpLdr	Lloh2023, Lloh2024
	.loh AdrpLdr	Lloh2027, Lloh2028
	.loh AdrpAdd	Lloh2029, Lloh2030
	.loh AdrpAdd	Lloh2031, Lloh2032
	.loh AdrpLdr	Lloh2033, Lloh2034
	.loh AdrpAdd	Lloh2035, Lloh2036
	.loh AdrpLdr	Lloh2039, Lloh2040
	.loh AdrpAdd	Lloh2037, Lloh2038
	.loh AdrpAdd	Lloh2041, Lloh2042
	.loh AdrpLdr	Lloh2049, Lloh2050
	.loh AdrpAdrp	Lloh2047, Lloh2049
	.loh AdrpLdr	Lloh2047, Lloh2048
	.loh AdrpAdd	Lloh2045, Lloh2046
	.loh AdrpAdd	Lloh2043, Lloh2044
	.loh AdrpAdd	Lloh2051, Lloh2052
	.loh AdrpAdd	Lloh2053, Lloh2054
	.loh AdrpAdd	Lloh2055, Lloh2056
	.loh AdrpLdrGotLdr	Lloh2057, Lloh2058, Lloh2059
	.loh AdrpAdd	Lloh2064, Lloh2065
	.loh AdrpLdr	Lloh2062, Lloh2063
	.loh AdrpAdrp	Lloh2060, Lloh2062
	.loh AdrpLdr	Lloh2060, Lloh2061
	.loh AdrpLdr	Lloh2066, Lloh2067
Lfunc_end15:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table26:
Lexception15:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase15-Lttbaseref15
Lttbaseref15:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end15-Lcst_begin15
Lcst_begin15:
	.uleb128 Lfunc_begin15-Lfunc_begin15    ; >> Call Site 1 <<
	.uleb128 Ltmp1772-Lfunc_begin15         ;   Call between Lfunc_begin15 and Ltmp1772
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1772-Lfunc_begin15         ; >> Call Site 2 <<
	.uleb128 Ltmp1773-Ltmp1772              ;   Call between Ltmp1772 and Ltmp1773
	.uleb128 Ltmp1779-Lfunc_begin15         ;     jumps to Ltmp1779
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1773-Lfunc_begin15         ; >> Call Site 3 <<
	.uleb128 Ltmp1777-Ltmp1773              ;   Call between Ltmp1773 and Ltmp1777
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1777-Lfunc_begin15         ; >> Call Site 4 <<
	.uleb128 Ltmp1778-Ltmp1777              ;   Call between Ltmp1777 and Ltmp1778
	.uleb128 Ltmp1779-Lfunc_begin15         ;     jumps to Ltmp1779
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1780-Lfunc_begin15         ; >> Call Site 5 <<
	.uleb128 Ltmp1783-Ltmp1780              ;   Call between Ltmp1780 and Ltmp1783
	.uleb128 Ltmp1831-Lfunc_begin15         ;     jumps to Ltmp1831
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1784-Lfunc_begin15         ; >> Call Site 6 <<
	.uleb128 Ltmp1787-Ltmp1784              ;   Call between Ltmp1784 and Ltmp1787
	.uleb128 Ltmp1788-Lfunc_begin15         ;     jumps to Ltmp1788
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1789-Lfunc_begin15         ; >> Call Site 7 <<
	.uleb128 Ltmp1792-Ltmp1789              ;   Call between Ltmp1789 and Ltmp1792
	.uleb128 Ltmp1793-Lfunc_begin15         ;     jumps to Ltmp1793
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1794-Lfunc_begin15         ; >> Call Site 8 <<
	.uleb128 Ltmp1799-Ltmp1794              ;   Call between Ltmp1794 and Ltmp1799
	.uleb128 Ltmp1820-Lfunc_begin15         ;     jumps to Ltmp1820
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1799-Lfunc_begin15         ; >> Call Site 9 <<
	.uleb128 Ltmp1800-Ltmp1799              ;   Call between Ltmp1799 and Ltmp1800
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1800-Lfunc_begin15         ; >> Call Site 10 <<
	.uleb128 Ltmp1803-Ltmp1800              ;   Call between Ltmp1800 and Ltmp1803
	.uleb128 Ltmp1820-Lfunc_begin15         ;     jumps to Ltmp1820
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1803-Lfunc_begin15         ; >> Call Site 11 <<
	.uleb128 Ltmp1804-Ltmp1803              ;   Call between Ltmp1803 and Ltmp1804
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1804-Lfunc_begin15         ; >> Call Site 12 <<
	.uleb128 Ltmp1807-Ltmp1804              ;   Call between Ltmp1804 and Ltmp1807
	.uleb128 Ltmp1820-Lfunc_begin15         ;     jumps to Ltmp1820
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1807-Lfunc_begin15         ; >> Call Site 13 <<
	.uleb128 Ltmp1808-Ltmp1807              ;   Call between Ltmp1807 and Ltmp1808
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1808-Lfunc_begin15         ; >> Call Site 14 <<
	.uleb128 Ltmp1811-Ltmp1808              ;   Call between Ltmp1808 and Ltmp1811
	.uleb128 Ltmp1820-Lfunc_begin15         ;     jumps to Ltmp1820
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1811-Lfunc_begin15         ; >> Call Site 15 <<
	.uleb128 Ltmp1812-Ltmp1811              ;   Call between Ltmp1811 and Ltmp1812
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1812-Lfunc_begin15         ; >> Call Site 16 <<
	.uleb128 Ltmp1819-Ltmp1812              ;   Call between Ltmp1812 and Ltmp1819
	.uleb128 Ltmp1820-Lfunc_begin15         ;     jumps to Ltmp1820
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1821-Lfunc_begin15         ; >> Call Site 17 <<
	.uleb128 Ltmp1828-Ltmp1821              ;   Call between Ltmp1821 and Ltmp1828
	.uleb128 Ltmp1849-Lfunc_begin15         ;     jumps to Ltmp1849
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1829-Lfunc_begin15         ; >> Call Site 18 <<
	.uleb128 Ltmp1830-Ltmp1829              ;   Call between Ltmp1829 and Ltmp1830
	.uleb128 Ltmp1831-Lfunc_begin15         ;     jumps to Ltmp1831
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1774-Lfunc_begin15         ; >> Call Site 19 <<
	.uleb128 Ltmp1775-Ltmp1774              ;   Call between Ltmp1774 and Ltmp1775
	.uleb128 Ltmp1776-Lfunc_begin15         ;     jumps to Ltmp1776
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1845-Lfunc_begin15         ; >> Call Site 20 <<
	.uleb128 Ltmp1848-Ltmp1845              ;   Call between Ltmp1845 and Ltmp1848
	.uleb128 Ltmp1849-Lfunc_begin15         ;     jumps to Ltmp1849
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1848-Lfunc_begin15         ; >> Call Site 21 <<
	.uleb128 Ltmp1832-Ltmp1848              ;   Call between Ltmp1848 and Ltmp1832
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1832-Lfunc_begin15         ; >> Call Site 22 <<
	.uleb128 Ltmp1835-Ltmp1832              ;   Call between Ltmp1832 and Ltmp1835
	.uleb128 Ltmp1840-Lfunc_begin15         ;     jumps to Ltmp1840
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1836-Lfunc_begin15         ; >> Call Site 23 <<
	.uleb128 Ltmp1837-Ltmp1836              ;   Call between Ltmp1836 and Ltmp1837
	.uleb128 Ltmp1849-Lfunc_begin15         ;     jumps to Ltmp1849
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1838-Lfunc_begin15         ; >> Call Site 24 <<
	.uleb128 Ltmp1839-Ltmp1838              ;   Call between Ltmp1838 and Ltmp1839
	.uleb128 Ltmp1840-Lfunc_begin15         ;     jumps to Ltmp1840
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1841-Lfunc_begin15         ; >> Call Site 25 <<
	.uleb128 Ltmp1844-Ltmp1841              ;   Call between Ltmp1841 and Ltmp1844
	.uleb128 Ltmp1849-Lfunc_begin15         ;     jumps to Ltmp1849
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1844-Lfunc_begin15         ; >> Call Site 26 <<
	.uleb128 Lfunc_end15-Ltmp1844           ;   Call between Ltmp1844 and Lfunc_end15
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
Ltmp2027:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2027
Lttbase15:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function touchinject_ctor
_touchinject_ctor:                      ; @touchinject_ctor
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
Lloh2068:
	adrp	x8, _gInstalled@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gInstalled@PAGEOFF]
Lloh2069:
	adrp	x8, _gTestWin@PAGE
Lloh2070:
	ldr	x8, [x8, _gTestWin@PAGEOFF]
Lloh2071:
	adrp	x9, _gTestView@PAGE
Lloh2072:
	ldr	x9, [x9, _gTestView@PAGEOFF]
Lloh2073:
	adrp	x10, _gTestLabel@PAGE
Lloh2074:
	ldr	x10, [x10, _gTestLabel@PAGEOFF]
	cmp	x8, #0
	ccmp	x9, #0, #0, eq
	ccmp	x10, #0, #0, eq
	adrp	x21, _gLastError@PAGE
	b.eq	LBB27_2
; %bb.1:
Ltmp1850:
	bl	_ti_test_window_retire
Ltmp1851:
LBB27_2:
	ldr	x0, [x21, _gLastError@PAGEOFF]
	str	xzr, [x21, _gLastError@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gLastAction@PAGE
	ldr	x0, [x8, _gLastAction@PAGEOFF]
	str	xzr, [x8, _gLastAction@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gLastCoords@PAGE
	ldr	x0, [x8, _gLastCoords@PAGEOFF]
	str	xzr, [x8, _gLastCoords@PAGEOFF]
	bl	_objc_release
Lloh2075:
	adrp	x8, _gLastGoodApi@PAGE
	mov	w9, #-1                         ; =0xffffffff
	str	w9, [x8, _gLastGoodApi@PAGEOFF]
Lloh2076:
	adrp	x8, _gSenderIdOverride@PAGE
	str	xzr, [x8, _gSenderIdOverride@PAGEOFF]
Lloh2077:
	adrp	x8, _gApiSends@PAGE
Lloh2078:
	add	x8, x8, _gApiSends@PAGEOFF
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x8]
Lloh2079:
	adrp	x8, _gApiFails@PAGE
Lloh2080:
	add	x8, x8, _gApiFails@PAGEOFF
	stp	q0, q0, [x8]
Lloh2081:
	adrp	x8, _gApiLastAt@PAGE
Lloh2082:
	add	x8, x8, _gApiLastAt@PAGEOFF
	stp	q0, q0, [x8]
Lloh2083:
	adrp	x8, _gOrientNotifStarted@PAGE
	strb	wzr, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh2084:
	adrp	x8, _gHaveRotation@PAGE
	strb	wzr, [x8, _gHaveRotation@PAGEOFF]
Lloh2085:
	adrp	x8, _gLastOrientPoll@PAGE
	str	xzr, [x8, _gLastOrientPoll@PAGEOFF]
Lloh2086:
	adrp	x8, _gDetectedRotation@PAGE
	str	wzr, [x8, _gDetectedRotation@PAGEOFF]
Lloh2087:
	adrp	x8, _gRotationSource@PAGE
	ldr	x0, [x8, _gRotationSource@PAGEOFF]
Lloh2088:
	adrp	x9, l__unnamed_cfstring_.8@PAGE
Lloh2089:
	add	x9, x9, l__unnamed_cfstring_.8@PAGEOFF
	str	x9, [x8, _gRotationSource@PAGEOFF]
	bl	_objc_release
Lloh2090:
	adrp	x8, _gDetectRawFBS@PAGE
	str	wzr, [x8, _gDetectRawFBS@PAGEOFF]
Lloh2091:
	adrp	x8, _gDetectRawActive@PAGE
	str	wzr, [x8, _gDetectRawActive@PAGEOFF]
Lloh2092:
	adrp	x8, _gDetectRawScene@PAGE
	str	wzr, [x8, _gDetectRawScene@PAGEOFF]
Lloh2093:
	adrp	x8, _gDetectRawUI@PAGE
	str	wzr, [x8, _gDetectRawUI@PAGEOFF]
Lloh2094:
	adrp	x8, _gDetectRawDevice@PAGE
	str	wzr, [x8, _gDetectRawDevice@PAGEOFF]
Lloh2095:
	adrp	x8, _gSBCache@PAGE
Lloh2096:
	ldr	x0, [x8, _gSBCache@PAGEOFF]
	cbz	x0, LBB27_4
; %bb.3:
Lloh2097:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.951@PAGE
Lloh2098:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.951@PAGEOFF]
Ltmp1852:
	bl	_objc_msgSend
Ltmp1853:
LBB27_4:
Lloh2099:
	adrp	x8, _gSBCacheSBpid@PAGE
	str	xzr, [x8, _gSBCacheSBpid@PAGEOFF]
Lloh2100:
	adrp	x8, _gSBHandleIOKit@PAGE
	str	xzr, [x8, _gSBHandleIOKit@PAGEOFF]
Lloh2101:
	adrp	x8, _gSBHandleBKS@PAGE
	str	xzr, [x8, _gSBHandleBKS@PAGEOFF]
Lloh2102:
	adrp	x8, _gSBClient@PAGE
	str	xzr, [x8, _gSBClient@PAGEOFF]
Lloh2103:
	adrp	x8, _gSBClientPid@PAGE
	str	xzr, [x8, _gSBClientPid@PAGEOFF]
Lloh2104:
	adrp	x8, _gSenderId@PAGE
	str	xzr, [x8, _gSenderId@PAGEOFF]
Lloh2105:
	adrp	x8, _gSenderIdSource@PAGE
	ldr	x0, [x8, _gSenderIdSource@PAGEOFF]
	str	xzr, [x8, _gSenderIdSource@PAGEOFF]
	bl	_objc_release
Lloh2106:
	adrp	x8, _gSenderIdPid@PAGE
	str	xzr, [x8, _gSenderIdPid@PAGEOFF]
Lloh2107:
	adrp	x8, _gProbeResult@PAGE
	ldr	x0, [x8, _gProbeResult@PAGEOFF]
	str	xzr, [x8, _gProbeResult@PAGEOFF]
	bl	_objc_release
Lloh2108:
	adrp	x8, _gProbeSBpid@PAGE
	str	xzr, [x8, _gProbeSBpid@PAGEOFF]
Lloh2109:
	adrp	x8, _gApiAvailable@PAGE
	str	wzr, [x8, _gApiAvailable@PAGEOFF]
Ltmp1854:
Lloh2110:
	adrp	x0, _gLock@PAGE
Lloh2111:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1855:
; %bb.5:
Lloh2112:
	adrp	x0, _gState@PAGE
Lloh2113:
	add	x0, x0, _gState@PAGEOFF
	mov	w1, #552                        ; =0x228
	bl	_bzero
Ltmp1856:
Lloh2114:
	adrp	x0, _gLock@PAGE
Lloh2115:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1857:
; %bb.6:
Lloh2116:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh2117:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh2118:
	ldr	w8, [x8]
Ltmp1858:
	str	x8, [sp]
Lloh2119:
	adrp	x0, l__unnamed_cfstring_.343@PAGE
Lloh2120:
	add	x0, x0, l__unnamed_cfstring_.343@PAGEOFF
	bl	_rl_log
Ltmp1859:
; %bb.7:
Ltmp1860:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1861:
; %bb.8:
Ltmp1862:
	mov	x19, x0
Lloh2121:
	adrp	x0, ___block_literal_global@PAGE
Lloh2122:
	add	x0, x0, ___block_literal_global@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1863:
; %bb.9:
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	_dispatch_async
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2028
	brk	#0xc471
Ltmp2028:
	b	_objc_release
LBB27_10:
Ltmp1864:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB27_15
; %bb.11:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2123:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh2124:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Lloh2125:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.131@PAGE
Lloh2126:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.131@PAGEOFF]
Ltmp1865:
	str	x19, [sp]
Lloh2127:
	adrp	x2, l__unnamed_cfstring_.361@PAGE
Lloh2128:
	add	x2, x2, l__unnamed_cfstring_.361@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1866:
; %bb.12:
	ldr	x8, [x21, _gLastError@PAGEOFF]
	str	x0, [x21, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp1867:
	str	x19, [sp]
Lloh2129:
	adrp	x0, l__unnamed_cfstring_.364@PAGE
Lloh2130:
	add	x0, x0, l__unnamed_cfstring_.364@PAGEOFF
	bl	_rl_log
Ltmp1868:
; %bb.13:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2029
	brk	#0xc471
Ltmp2029:
	b	_objc_end_catch
LBB27_14:
Ltmp1869:
	mov	x19, x0
	bl	_objc_end_catch
LBB27_15:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh2073, Lloh2074
	.loh AdrpLdr	Lloh2071, Lloh2072
	.loh AdrpLdr	Lloh2069, Lloh2070
	.loh AdrpAdrp	Lloh2068, Lloh2069
	.loh AdrpLdr	Lloh2095, Lloh2096
	.loh AdrpAdrp	Lloh2094, Lloh2095
	.loh AdrpAdrp	Lloh2093, Lloh2094
	.loh AdrpAdrp	Lloh2092, Lloh2093
	.loh AdrpAdrp	Lloh2091, Lloh2092
	.loh AdrpAdrp	Lloh2090, Lloh2091
	.loh AdrpAdd	Lloh2088, Lloh2089
	.loh AdrpAdrp	Lloh2086, Lloh2087
	.loh AdrpAdrp	Lloh2085, Lloh2086
	.loh AdrpAdrp	Lloh2084, Lloh2085
	.loh AdrpAdrp	Lloh2083, Lloh2084
	.loh AdrpAdd	Lloh2081, Lloh2082
	.loh AdrpAdd	Lloh2079, Lloh2080
	.loh AdrpAdd	Lloh2077, Lloh2078
	.loh AdrpAdrp	Lloh2076, Lloh2077
	.loh AdrpAdrp	Lloh2075, Lloh2076
	.loh AdrpLdr	Lloh2097, Lloh2098
	.loh AdrpAdd	Lloh2110, Lloh2111
	.loh AdrpAdrp	Lloh2108, Lloh2109
	.loh AdrpAdrp	Lloh2106, Lloh2107
	.loh AdrpAdrp	Lloh2104, Lloh2105
	.loh AdrpAdrp	Lloh2103, Lloh2104
	.loh AdrpAdrp	Lloh2102, Lloh2103
	.loh AdrpAdrp	Lloh2101, Lloh2102
	.loh AdrpAdrp	Lloh2100, Lloh2101
	.loh AdrpAdrp	Lloh2099, Lloh2100
	.loh AdrpAdd	Lloh2114, Lloh2115
	.loh AdrpAdd	Lloh2112, Lloh2113
	.loh AdrpAdd	Lloh2119, Lloh2120
	.loh AdrpLdrGotLdr	Lloh2116, Lloh2117, Lloh2118
	.loh AdrpAdd	Lloh2121, Lloh2122
	.loh AdrpAdd	Lloh2127, Lloh2128
	.loh AdrpLdr	Lloh2125, Lloh2126
	.loh AdrpAdrp	Lloh2123, Lloh2125
	.loh AdrpLdr	Lloh2123, Lloh2124
	.loh AdrpAdd	Lloh2129, Lloh2130
Lfunc_end16:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table27:
Lexception16:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase16-Lttbaseref16
Lttbaseref16:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end16-Lcst_begin16
Lcst_begin16:
	.uleb128 Ltmp1850-Lfunc_begin16         ; >> Call Site 1 <<
	.uleb128 Ltmp1851-Ltmp1850              ;   Call between Ltmp1850 and Ltmp1851
	.uleb128 Ltmp1864-Lfunc_begin16         ;     jumps to Ltmp1864
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1851-Lfunc_begin16         ; >> Call Site 2 <<
	.uleb128 Ltmp1852-Ltmp1851              ;   Call between Ltmp1851 and Ltmp1852
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1852-Lfunc_begin16         ; >> Call Site 3 <<
	.uleb128 Ltmp1853-Ltmp1852              ;   Call between Ltmp1852 and Ltmp1853
	.uleb128 Ltmp1864-Lfunc_begin16         ;     jumps to Ltmp1864
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1853-Lfunc_begin16         ; >> Call Site 4 <<
	.uleb128 Ltmp1854-Ltmp1853              ;   Call between Ltmp1853 and Ltmp1854
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1854-Lfunc_begin16         ; >> Call Site 5 <<
	.uleb128 Ltmp1855-Ltmp1854              ;   Call between Ltmp1854 and Ltmp1855
	.uleb128 Ltmp1864-Lfunc_begin16         ;     jumps to Ltmp1864
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1855-Lfunc_begin16         ; >> Call Site 6 <<
	.uleb128 Ltmp1856-Ltmp1855              ;   Call between Ltmp1855 and Ltmp1856
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1856-Lfunc_begin16         ; >> Call Site 7 <<
	.uleb128 Ltmp1863-Ltmp1856              ;   Call between Ltmp1856 and Ltmp1863
	.uleb128 Ltmp1864-Lfunc_begin16         ;     jumps to Ltmp1864
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1863-Lfunc_begin16         ; >> Call Site 8 <<
	.uleb128 Ltmp1865-Ltmp1863              ;   Call between Ltmp1863 and Ltmp1865
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1865-Lfunc_begin16         ; >> Call Site 9 <<
	.uleb128 Ltmp1866-Ltmp1865              ;   Call between Ltmp1865 and Ltmp1866
	.uleb128 Ltmp1869-Lfunc_begin16         ;     jumps to Ltmp1869
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1866-Lfunc_begin16         ; >> Call Site 10 <<
	.uleb128 Ltmp1867-Ltmp1866              ;   Call between Ltmp1866 and Ltmp1867
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1867-Lfunc_begin16         ; >> Call Site 11 <<
	.uleb128 Ltmp1868-Ltmp1867              ;   Call between Ltmp1867 and Ltmp1868
	.uleb128 Ltmp1869-Lfunc_begin16         ;     jumps to Ltmp1869
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1868-Lfunc_begin16         ; >> Call Site 12 <<
	.uleb128 Lfunc_end16-Ltmp1868           ;   Call between Ltmp1868 and Lfunc_end16
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end16:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2030:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2030
Lttbase16:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __touchinject_ctor_block_invoke
___touchinject_ctor_block_invoke:       ; @__touchinject_ctor_block_invoke
Lfunc_begin17:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception17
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
	adrp	x22, _gInstalled@PAGE
	ldrb	w8, [x22, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB28_7
; %bb.1:
Ltmp1870:
	bl	_ti_sb_cache_check
Ltmp1871:
; %bb.2:
Ltmp1873:
	mov	w0, #1                          ; =0x1
	bl	_ti_probe_capabilities
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1874:
; %bb.3:
	mov	x19, x0
Lloh2131:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.55@PAGE
Lloh2132:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.55@PAGEOFF]
Ltmp1876:
Lloh2133:
	adrp	x2, l__unnamed_cfstring_.23@PAGE
Lloh2134:
	add	x2, x2, l__unnamed_cfstring_.23@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1877:
; %bb.4:
	mov	x21, x0
Lloh2135:
	adrp	x8, ___NSArray0__struct@GOTPAGE
Lloh2136:
	ldr	x8, [x8, ___NSArray0__struct@GOTPAGEOFF]
	cmp	x0, #0
	csel	x20, x8, x0, eq
	mov	x0, x20
	bl	_objc_retain
	mov	x0, x21
	bl	_objc_release
Lloh2137:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.352@PAGE
Lloh2138:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.352@PAGEOFF]
Ltmp1878:
Lloh2139:
	adrp	x2, l__unnamed_cfstring_.350@PAGE
Lloh2140:
	add	x2, x2, l__unnamed_cfstring_.350@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1879:
; %bb.5:
	mov	x21, x0
	ldrb	w8, [x22, _gInstalled@PAGEOFF]
Lloh2141:
	adrp	x9, _g_rl_ready@GOTPAGE
Lloh2142:
	ldr	x9, [x9, _g_rl_ready@GOTPAGEOFF]
Lloh2143:
	ldr	w9, [x9]
	cmp	w9, #0
Lloh2144:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh2145:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh2146:
	ldr	w9, [x9]
	ccmp	w9, #0, #4, ne
	cset	w9, ne
Ltmp1880:
	stp	x0, x8, [sp]
	str	x9, [sp, #16]
Lloh2147:
	adrp	x0, l__unnamed_cfstring_.347@PAGE
Lloh2148:
	add	x0, x0, l__unnamed_cfstring_.347@PAGEOFF
	bl	_rl_log
Ltmp1881:
; %bb.6:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2031
	brk	#0xc471
Ltmp2031:
	b	_objc_release
LBB28_7:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #80
	retab
LBB28_8:
Ltmp1875:
	b	LBB28_11
LBB28_9:
Ltmp1872:
	b	LBB28_11
LBB28_10:
Ltmp1882:
LBB28_11:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB28_16
; %bb.12:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2149:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh2150:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Lloh2151:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.131@PAGE
Lloh2152:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.131@PAGEOFF]
Ltmp1883:
	str	x19, [sp]
Lloh2153:
	adrp	x2, l__unnamed_cfstring_.355@PAGE
Lloh2154:
	add	x2, x2, l__unnamed_cfstring_.355@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1884:
; %bb.13:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp1885:
	str	x19, [sp]
Lloh2155:
	adrp	x0, l__unnamed_cfstring_.358@PAGE
Lloh2156:
	add	x0, x0, l__unnamed_cfstring_.358@PAGEOFF
	bl	_rl_log
Ltmp1886:
; %bb.14:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2032
	brk	#0xc471
Ltmp2032:
	b	_objc_end_catch
LBB28_15:
Ltmp1887:
	mov	x19, x0
	bl	_objc_end_catch
LBB28_16:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2133, Lloh2134
	.loh AdrpLdr	Lloh2131, Lloh2132
	.loh AdrpAdd	Lloh2139, Lloh2140
	.loh AdrpLdr	Lloh2137, Lloh2138
	.loh AdrpLdrGot	Lloh2135, Lloh2136
	.loh AdrpAdd	Lloh2147, Lloh2148
	.loh AdrpLdrGotLdr	Lloh2144, Lloh2145, Lloh2146
	.loh AdrpLdrGotLdr	Lloh2141, Lloh2142, Lloh2143
	.loh AdrpAdd	Lloh2153, Lloh2154
	.loh AdrpLdr	Lloh2151, Lloh2152
	.loh AdrpAdrp	Lloh2149, Lloh2151
	.loh AdrpLdr	Lloh2149, Lloh2150
	.loh AdrpAdd	Lloh2155, Lloh2156
Lfunc_end17:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table28:
Lexception17:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase17-Lttbaseref17
Lttbaseref17:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end17-Lcst_begin17
Lcst_begin17:
	.uleb128 Ltmp1870-Lfunc_begin17         ; >> Call Site 1 <<
	.uleb128 Ltmp1871-Ltmp1870              ;   Call between Ltmp1870 and Ltmp1871
	.uleb128 Ltmp1872-Lfunc_begin17         ;     jumps to Ltmp1872
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1873-Lfunc_begin17         ; >> Call Site 2 <<
	.uleb128 Ltmp1874-Ltmp1873              ;   Call between Ltmp1873 and Ltmp1874
	.uleb128 Ltmp1875-Lfunc_begin17         ;     jumps to Ltmp1875
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1876-Lfunc_begin17         ; >> Call Site 3 <<
	.uleb128 Ltmp1877-Ltmp1876              ;   Call between Ltmp1876 and Ltmp1877
	.uleb128 Ltmp1882-Lfunc_begin17         ;     jumps to Ltmp1882
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1877-Lfunc_begin17         ; >> Call Site 4 <<
	.uleb128 Ltmp1878-Ltmp1877              ;   Call between Ltmp1877 and Ltmp1878
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1878-Lfunc_begin17         ; >> Call Site 5 <<
	.uleb128 Ltmp1881-Ltmp1878              ;   Call between Ltmp1878 and Ltmp1881
	.uleb128 Ltmp1882-Lfunc_begin17         ;     jumps to Ltmp1882
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1881-Lfunc_begin17         ; >> Call Site 6 <<
	.uleb128 Ltmp1883-Ltmp1881              ;   Call between Ltmp1881 and Ltmp1883
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1883-Lfunc_begin17         ; >> Call Site 7 <<
	.uleb128 Ltmp1884-Ltmp1883              ;   Call between Ltmp1883 and Ltmp1884
	.uleb128 Ltmp1887-Lfunc_begin17         ;     jumps to Ltmp1887
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1884-Lfunc_begin17         ; >> Call Site 8 <<
	.uleb128 Ltmp1885-Ltmp1884              ;   Call between Ltmp1884 and Ltmp1885
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1885-Lfunc_begin17         ; >> Call Site 9 <<
	.uleb128 Ltmp1886-Ltmp1885              ;   Call between Ltmp1885 and Ltmp1886
	.uleb128 Ltmp1887-Lfunc_begin17         ;     jumps to Ltmp1887
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1886-Lfunc_begin17         ; >> Call Site 10 <<
	.uleb128 Lfunc_end17-Ltmp1886           ;   Call between Ltmp1886 and Lfunc_end17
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
Ltmp2033:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2033
Lttbase17:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function ti_sb_cache_check
_ti_sb_cache_check:                     ; @ti_sb_cache_check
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
	adrp	x19, _gSBCache@PAGE
	ldr	x8, [x19, _gSBCache@PAGEOFF]
	cbnz	x8, LBB29_2
; %bb.1:
Lloh2157:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.51@PAGE
Lloh2158:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.51@PAGEOFF]
Lloh2159:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.53@PAGE
Lloh2160:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.53@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, _gSBCache@PAGEOFF]
	str	x0, [x19, _gSBCache@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
LBB29_2:
	adrp	x20, _gSBCacheSBpid@PAGE
	ldr	x8, [x20, _gSBCacheSBpid@PAGEOFF]
Lloh2161:
	adrp	x21, _g_inj_sbpid@GOTPAGE
Lloh2162:
	ldr	x21, [x21, _g_inj_sbpid@GOTPAGEOFF]
	ldr	x9, [x21]
	cmp	x8, x9
	b.eq	LBB29_4
; %bb.3:
	ldr	x0, [x19, _gSBCache@PAGEOFF]
Lloh2163:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.951@PAGE
Lloh2164:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.951@PAGEOFF]
	bl	_objc_msgSend
	ldr	x8, [x21]
	str	x8, [x20, _gSBCacheSBpid@PAGEOFF]
Lloh2165:
	adrp	x8, _gSBHandleIOKit@PAGE
	str	xzr, [x8, _gSBHandleIOKit@PAGEOFF]
Lloh2166:
	adrp	x8, _gSBHandleBKS@PAGE
	str	xzr, [x8, _gSBHandleBKS@PAGEOFF]
Lloh2167:
	adrp	x8, _gSBClient@PAGE
	str	xzr, [x8, _gSBClient@PAGEOFF]
Lloh2168:
	adrp	x8, _gSBClientPid@PAGE
	str	xzr, [x8, _gSBClientPid@PAGEOFF]
Lloh2169:
	adrp	x8, _gSenderId@PAGE
	str	xzr, [x8, _gSenderId@PAGEOFF]
Lloh2170:
	adrp	x8, _gSenderIdSource@PAGE
	ldr	x0, [x8, _gSenderIdSource@PAGEOFF]
	str	xzr, [x8, _gSenderIdSource@PAGEOFF]
	bl	_objc_release
Lloh2171:
	adrp	x8, _gSenderIdPid@PAGE
	str	xzr, [x8, _gSenderIdPid@PAGEOFF]
Lloh2172:
	adrp	x8, _gSBDefaultTried@PAGE
	strb	wzr, [x8, _gSBDefaultTried@PAGEOFF]
LBB29_4:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh2159, Lloh2160
	.loh AdrpAdrp	Lloh2157, Lloh2159
	.loh AdrpLdr	Lloh2157, Lloh2158
	.loh AdrpLdrGot	Lloh2161, Lloh2162
	.loh AdrpAdrp	Lloh2171, Lloh2172
	.loh AdrpAdrp	Lloh2169, Lloh2170
	.loh AdrpAdrp	Lloh2168, Lloh2169
	.loh AdrpAdrp	Lloh2167, Lloh2168
	.loh AdrpAdrp	Lloh2166, Lloh2167
	.loh AdrpAdrp	Lloh2165, Lloh2166
	.loh AdrpLdr	Lloh2163, Lloh2164
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ti_test_window_retire
_ti_test_window_retire:                 ; @ti_test_window_retire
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
	adrp	x19, _gTestWin@PAGE
	ldr	x0, [x19, _gTestWin@PAGEOFF]
	cbz	x0, LBB30_2
; %bb.1:
	bl	_ti_retire_object
LBB30_2:
	adrp	x20, _gTestView@PAGE
	ldr	x0, [x20, _gTestView@PAGEOFF]
	cbz	x0, LBB30_4
; %bb.3:
	bl	_ti_retire_object
LBB30_4:
	adrp	x21, _gTestLabel@PAGE
	ldr	x0, [x21, _gTestLabel@PAGEOFF]
	cbz	x0, LBB30_6
; %bb.5:
	bl	_ti_retire_object
LBB30_6:
	ldr	x0, [x19, _gTestWin@PAGEOFF]
	str	xzr, [x19, _gTestWin@PAGEOFF]
	bl	_objc_release
	ldr	x0, [x20, _gTestView@PAGEOFF]
	str	xzr, [x20, _gTestView@PAGEOFF]
	bl	_objc_release
	ldr	x0, [x21, _gTestLabel@PAGEOFF]
	str	xzr, [x21, _gTestLabel@PAGEOFF]
	bl	_objc_release
Lloh2173:
	adrp	x8, _gTestShown@PAGE
	strb	wzr, [x8, _gTestShown@PAGEOFF]
Lloh2174:
	adrp	x8, _gTestWindowSBpid@PAGE
	str	xzr, [x8, _gTestWindowSBpid@PAGEOFF]
Lloh2175:
	adrp	x8, _gTestWindowModeKnown@PAGE
	strb	wzr, [x8, _gTestWindowModeKnown@PAGEOFF]
Lloh2176:
	adrp	x8, _gTestWindowMode@PAGE
	str	wzr, [x8, _gTestWindowMode@PAGEOFF]
Lloh2177:
	adrp	x19, _gLock@PAGE
Lloh2178:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
	adrp	x8, _gState@PAGE+44
	str	wzr, [x8, _gState@PAGEOFF+44]
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2034
	brk	#0xc471
Ltmp2034:
	b	_pthread_mutex_unlock
	.loh AdrpAdd	Lloh2177, Lloh2178
	.loh AdrpAdrp	Lloh2175, Lloh2176
	.loh AdrpAdrp	Lloh2174, Lloh2175
	.loh AdrpAdrp	Lloh2173, Lloh2174
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ti_retire_object
_ti_retire_object:                      ; @ti_retire_object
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
	mov	x19, x0
	bl	_objc_retain
	adrp	x20, _gRetiredProxies@PAGE
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
	cbnz	x0, LBB31_2
; %bb.1:
Lloh2179:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2180:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2181:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh2182:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, _gRetiredProxies@PAGEOFF]
	str	x0, [x20, _gRetiredProxies@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
LBB31_2:
Lloh2183:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh2184:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2035
	brk	#0xc471
Ltmp2035:
	b	_objc_release
	.loh AdrpLdr	Lloh2181, Lloh2182
	.loh AdrpAdrp	Lloh2179, Lloh2181
	.loh AdrpLdr	Lloh2179, Lloh2180
	.loh AdrpLdr	Lloh2183, Lloh2184
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ti_active_scene
_ti_active_scene:                       ; @ti_active_scene
Lfunc_begin18:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception18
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
Lloh2185:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2186:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2187:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh2188:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.392@PAGE
Lloh2189:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.392@PAGEOFF]
Lloh2190:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.394@PAGE
Lloh2191:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.394@PAGEOFF]
Ltmp1888:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1889:
; %bb.1:
Ltmp1890:
	mov	x19, x0
Lloh2192:
	adrp	x0, l__unnamed_cfstring_.409@PAGE
Lloh2193:
	add	x0, x0, l__unnamed_cfstring_.409@PAGEOFF
	bl	_NSSelectorFromString
	mov	x1, x0
Ltmp1891:
; %bb.2:
Ltmp1892:
	mov	x0, x19
	bl	_objc_opt_respondsToSelector
Ltmp1893:
; %bb.3:
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.367@PAGE
	str	x19, [sp, #8]                   ; 8-byte Folded Spill
	tbz	w0, #0, LBB32_26
; %bb.4:
Ltmp1895:
Lloh2194:
	adrp	x0, l__unnamed_cfstring_.409@PAGE
Lloh2195:
	add	x0, x0, l__unnamed_cfstring_.409@PAGEOFF
	bl	_NSSelectorFromString
Ltmp1896:
; %bb.5:
	mov	x2, x0
Lloh2196:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.411@PAGE
Lloh2197:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.411@PAGEOFF]
Ltmp1897:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1898:
; %bb.6:
	mov	x28, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_.367@PAGEOFF]
Ltmp1900:
Lloh2198:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh2199:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1901:
; %bb.7:
	mov	x24, x0
	cbz	x0, LBB32_24
; %bb.8:
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
Lloh2200:
	adrp	x25, l__unnamed_nsarray_@PAGE
Lloh2201:
	add	x25, x25, l__unnamed_nsarray_@PAGEOFF
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.419@PAGE
LBB32_9:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB32_10 Depth 2
	mov	x27, #0                         ; =0x0
LBB32_10:                               ;   Parent Loop BB32_9 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB32_12
; %bb.11:                               ;   in Loop: Header=BB32_10 Depth=2
Ltmp1903:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp1904:
LBB32_12:                               ;   in Loop: Header=BB32_10 Depth=2
	ldr	x8, [sp, #104]
	add	x8, x8, x27, lsl #3
	ldr	x0, [x8]
Ltmp1906:
	bl	_NSSelectorFromString
Ltmp1907:
; %bb.13:                               ;   in Loop: Header=BB32_10 Depth=2
	cbz	x28, LBB32_21
; %bb.14:                               ;   in Loop: Header=BB32_10 Depth=2
Ltmp1908:
	mov	x21, x0
	mov	x0, x28
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp1909:
; %bb.15:                               ;   in Loop: Header=BB32_10 Depth=2
	tbz	w0, #0, LBB32_21
; %bb.16:                               ;   in Loop: Header=BB32_10 Depth=2
Ltmp1911:
	mov	x0, x28
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1912:
; %bb.17:                               ;   in Loop: Header=BB32_10 Depth=2
	mov	x21, x0
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.419@PAGEOFF]
Ltmp1913:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1914:
; %bb.18:                               ;   in Loop: Header=BB32_10 Depth=2
Ltmp1915:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp1916:
; %bb.19:                               ;   in Loop: Header=BB32_10 Depth=2
	tbnz	w0, #0, LBB32_50
; %bb.20:                               ;   in Loop: Header=BB32_10 Depth=2
Ltmp1918:
	mov	x0, x21
	bl	_objc_release
Ltmp1919:
LBB32_21:                               ;   in Loop: Header=BB32_10 Depth=2
	add	x27, x27, #1
	cmp	x24, x27
	b.ne	LBB32_10
; %bb.22:                               ;   in Loop: Header=BB32_9 Depth=1
Ltmp1920:
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x25
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1921:
; %bb.23:                               ;   in Loop: Header=BB32_9 Depth=1
	mov	x24, x0
	cbnz	x0, LBB32_9
LBB32_24:
Ltmp1923:
	mov	x0, x28
	bl	_objc_release
Ltmp1924:
; %bb.25:
	ldr	x19, [sp, #8]                   ; 8-byte Folded Reload
LBB32_26:
Ltmp1925:
Lloh2202:
	adrp	x0, l__unnamed_cfstring_.422@PAGE
Lloh2203:
	add	x0, x0, l__unnamed_cfstring_.422@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp1926:
; %bb.27:
	mov	x22, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh2204:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.424@PAGE
Lloh2205:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.424@PAGEOFF]
Ltmp1928:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1929:
; %bb.28:
	mov	x28, x0
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.367@PAGEOFF]
Ltmp1930:
	add	x2, sp, #32
	add	x3, sp, #160
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1931:
; %bb.29:
	mov	x24, x0
	cbz	x0, LBB32_49
; %bb.30:
	mov	x21, x28
	str	xzr, [sp, #24]                  ; 8-byte Folded Spill
	ldr	x8, [sp, #48]
	ldr	x28, [x8]
	mov	x23, #-1                        ; =0xffffffffffffffff
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.419@PAGE
LBB32_31:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB32_32 Depth 2
	mov	x20, #0                         ; =0x0
Lloh2206:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.426@PAGE
Lloh2207:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.426@PAGEOFF]
LBB32_32:                               ;   Parent Loop BB32_31 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB32_34
; %bb.33:                               ;   in Loop: Header=BB32_32 Depth=2
Ltmp1933:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp1934:
LBB32_34:                               ;   in Loop: Header=BB32_32 Depth=2
	ldr	x8, [sp, #40]
	add	x8, x8, x20, lsl #3
	ldr	x26, [x8]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.419@PAGEOFF]
Ltmp1935:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1936:
; %bb.35:                               ;   in Loop: Header=BB32_32 Depth=2
Ltmp1937:
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
Ltmp1938:
; %bb.36:                               ;   in Loop: Header=BB32_32 Depth=2
	tbz	w0, #0, LBB32_45
; %bb.37:                               ;   in Loop: Header=BB32_32 Depth=2
	cbz	x22, LBB32_40
; %bb.38:                               ;   in Loop: Header=BB32_32 Depth=2
Ltmp1940:
	mov	x0, x26
	mov	x1, x22
	bl	_objc_opt_isKindOfClass
Ltmp1941:
; %bb.39:                               ;   in Loop: Header=BB32_32 Depth=2
	mov	x27, x0
	b	LBB32_41
LBB32_40:                               ;   in Loop: Header=BB32_32 Depth=2
	mov	w27, #0                         ; =0x0
LBB32_41:                               ;   in Loop: Header=BB32_32 Depth=2
Ltmp1942:
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
Ltmp1943:
; %bb.42:                               ;   in Loop: Header=BB32_32 Depth=2
	tst	w27, #0x1
	mov	w8, #2                          ; =0x2
	csel	x8, x8, xzr, ne
	cmp	x0, #0
	cinc	x27, x8, eq
	cmp	x27, x23
	b.le	LBB32_45
; %bb.43:                               ;   in Loop: Header=BB32_32 Depth=2
	mov	x0, x26
	bl	_objc_retain
Ltmp1945:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1946:
; %bb.44:                               ;   in Loop: Header=BB32_32 Depth=2
	str	x26, [sp, #24]                  ; 8-byte Folded Spill
	mov	x23, x27
LBB32_45:                               ;   in Loop: Header=BB32_32 Depth=2
	add	x20, x20, #1
	cmp	x24, x20
	b.ne	LBB32_32
; %bb.46:                               ;   in Loop: Header=BB32_31 Depth=1
Ltmp1947:
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x21
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1948:
; %bb.47:                               ;   in Loop: Header=BB32_31 Depth=1
	mov	x24, x0
	cbnz	x0, LBB32_31
; %bb.48:
	mov	x28, x21
	ldr	x21, [sp, #24]                  ; 8-byte Folded Reload
	b	LBB32_50
LBB32_49:
	mov	x21, #0                         ; =0x0
LBB32_50:
Ltmp1950:
	mov	x0, x28
	bl	_objc_release
Ltmp1951:
; %bb.51:
Ltmp1952:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1953:
LBB32_52:
	ldur	x8, [x29, #-96]
Lloh2208:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2209:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2210:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB32_54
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
	tbz	x16, #62, Ltmp2036
	brk	#0xc471
Ltmp2036:
	b	_objc_autoreleaseReturnValue
LBB32_54:
	bl	___stack_chk_fail
LBB32_55:
Ltmp1902:
	b	LBB32_69
LBB32_56:
Ltmp1927:
	b	LBB32_69
LBB32_57:
Ltmp1922:
	b	LBB32_69
LBB32_58:
Ltmp1899:
	b	LBB32_69
LBB32_59:
Ltmp1932:
	b	LBB32_69
LBB32_60:
Ltmp1894:
	b	LBB32_69
LBB32_61:
Ltmp1949:
	b	LBB32_69
LBB32_62:
Ltmp1905:
	b	LBB32_69
LBB32_63:
Ltmp1917:
	b	LBB32_69
LBB32_64:
Ltmp1910:
	b	LBB32_69
LBB32_65:
Ltmp1954:
LBB32_66:
	bl	__Unwind_Resume
LBB32_67:
Ltmp1944:
	b	LBB32_69
LBB32_68:
Ltmp1939:
LBB32_69:
	cmp	w1, #1
	b.ne	LBB32_66
; %bb.70:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB32_52
	.loh AdrpLdr	Lloh2190, Lloh2191
	.loh AdrpAdrp	Lloh2188, Lloh2190
	.loh AdrpLdr	Lloh2188, Lloh2189
	.loh AdrpLdrGotLdr	Lloh2185, Lloh2186, Lloh2187
	.loh AdrpAdd	Lloh2192, Lloh2193
	.loh AdrpAdd	Lloh2194, Lloh2195
	.loh AdrpLdr	Lloh2196, Lloh2197
	.loh AdrpAdd	Lloh2198, Lloh2199
	.loh AdrpAdd	Lloh2200, Lloh2201
	.loh AdrpAdd	Lloh2202, Lloh2203
	.loh AdrpLdr	Lloh2204, Lloh2205
	.loh AdrpLdr	Lloh2206, Lloh2207
	.loh AdrpLdrGotLdr	Lloh2208, Lloh2209, Lloh2210
Lfunc_end18:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table32:
Lexception18:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase18-Lttbaseref18
Lttbaseref18:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end18-Lcst_begin18
Lcst_begin18:
	.uleb128 Ltmp1888-Lfunc_begin18         ; >> Call Site 1 <<
	.uleb128 Ltmp1893-Ltmp1888              ;   Call between Ltmp1888 and Ltmp1893
	.uleb128 Ltmp1894-Lfunc_begin18         ;     jumps to Ltmp1894
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1895-Lfunc_begin18         ; >> Call Site 2 <<
	.uleb128 Ltmp1898-Ltmp1895              ;   Call between Ltmp1895 and Ltmp1898
	.uleb128 Ltmp1899-Lfunc_begin18         ;     jumps to Ltmp1899
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1900-Lfunc_begin18         ; >> Call Site 3 <<
	.uleb128 Ltmp1901-Ltmp1900              ;   Call between Ltmp1900 and Ltmp1901
	.uleb128 Ltmp1902-Lfunc_begin18         ;     jumps to Ltmp1902
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1903-Lfunc_begin18         ; >> Call Site 4 <<
	.uleb128 Ltmp1904-Ltmp1903              ;   Call between Ltmp1903 and Ltmp1904
	.uleb128 Ltmp1905-Lfunc_begin18         ;     jumps to Ltmp1905
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1906-Lfunc_begin18         ; >> Call Site 5 <<
	.uleb128 Ltmp1909-Ltmp1906              ;   Call between Ltmp1906 and Ltmp1909
	.uleb128 Ltmp1910-Lfunc_begin18         ;     jumps to Ltmp1910
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1911-Lfunc_begin18         ; >> Call Site 6 <<
	.uleb128 Ltmp1916-Ltmp1911              ;   Call between Ltmp1911 and Ltmp1916
	.uleb128 Ltmp1917-Lfunc_begin18         ;     jumps to Ltmp1917
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1918-Lfunc_begin18         ; >> Call Site 7 <<
	.uleb128 Ltmp1919-Ltmp1918              ;   Call between Ltmp1918 and Ltmp1919
	.uleb128 Ltmp1954-Lfunc_begin18         ;     jumps to Ltmp1954
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1920-Lfunc_begin18         ; >> Call Site 8 <<
	.uleb128 Ltmp1921-Ltmp1920              ;   Call between Ltmp1920 and Ltmp1921
	.uleb128 Ltmp1922-Lfunc_begin18         ;     jumps to Ltmp1922
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1923-Lfunc_begin18         ; >> Call Site 9 <<
	.uleb128 Ltmp1924-Ltmp1923              ;   Call between Ltmp1923 and Ltmp1924
	.uleb128 Ltmp1954-Lfunc_begin18         ;     jumps to Ltmp1954
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1925-Lfunc_begin18         ; >> Call Site 10 <<
	.uleb128 Ltmp1926-Ltmp1925              ;   Call between Ltmp1925 and Ltmp1926
	.uleb128 Ltmp1927-Lfunc_begin18         ;     jumps to Ltmp1927
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1928-Lfunc_begin18         ; >> Call Site 11 <<
	.uleb128 Ltmp1931-Ltmp1928              ;   Call between Ltmp1928 and Ltmp1931
	.uleb128 Ltmp1932-Lfunc_begin18         ;     jumps to Ltmp1932
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1933-Lfunc_begin18         ; >> Call Site 12 <<
	.uleb128 Ltmp1938-Ltmp1933              ;   Call between Ltmp1933 and Ltmp1938
	.uleb128 Ltmp1939-Lfunc_begin18         ;     jumps to Ltmp1939
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1940-Lfunc_begin18         ; >> Call Site 13 <<
	.uleb128 Ltmp1943-Ltmp1940              ;   Call between Ltmp1940 and Ltmp1943
	.uleb128 Ltmp1944-Lfunc_begin18         ;     jumps to Ltmp1944
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1943-Lfunc_begin18         ; >> Call Site 14 <<
	.uleb128 Ltmp1945-Ltmp1943              ;   Call between Ltmp1943 and Ltmp1945
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1945-Lfunc_begin18         ; >> Call Site 15 <<
	.uleb128 Ltmp1946-Ltmp1945              ;   Call between Ltmp1945 and Ltmp1946
	.uleb128 Ltmp1954-Lfunc_begin18         ;     jumps to Ltmp1954
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1947-Lfunc_begin18         ; >> Call Site 16 <<
	.uleb128 Ltmp1948-Ltmp1947              ;   Call between Ltmp1947 and Ltmp1948
	.uleb128 Ltmp1949-Lfunc_begin18         ;     jumps to Ltmp1949
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1950-Lfunc_begin18         ; >> Call Site 17 <<
	.uleb128 Ltmp1953-Ltmp1950              ;   Call between Ltmp1950 and Ltmp1953
	.uleb128 Ltmp1954-Lfunc_begin18         ;     jumps to Ltmp1954
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1953-Lfunc_begin18         ; >> Call Site 18 <<
	.uleb128 Lfunc_end18-Ltmp1953           ;   Call between Ltmp1953 and Lfunc_end18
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
Ltmp2037:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2037
Lttbase18:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function ti_sb_sym
_ti_sb_sym:                             ; @ti_sb_sym
Lfunc_begin19:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception19
; %bb.0:
	pacibsp
	sub	sp, sp, #96
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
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
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	mov	x23, #0                         ; =0x0
	cbz	x0, LBB33_36
; %bb.1:
Lloh2211:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh2212:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh2213:
	ldr	w8, [x8]
Lloh2214:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh2215:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh2216:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB33_36
; %bb.2:
	mov	x22, x1
	mov	x21, x0
	bl	_ti_sb_cache_check
Lloh2217:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh2218:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Lloh2219:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.131@PAGE
Lloh2220:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.131@PAGEOFF]
	stp	x22, x21, [sp]
Lloh2221:
	adrp	x2, l__unnamed_cfstring_.580@PAGE
Lloh2222:
	add	x2, x2, l__unnamed_cfstring_.580@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x24, _gSBCache@PAGE
	ldr	x0, [x24, _gSBCache@PAGEOFF]
Lloh2223:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.55@PAGE
Lloh2224:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.55@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, LBB33_4
; %bb.3:
Lloh2225:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.293@PAGE
Lloh2226:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.293@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x23, x0
	b	LBB33_35
LBB33_4:
	tst	w22, #0xfffffffd
	b.ne	LBB33_14
; %bb.5:
Ltmp1955:
	mov	x0, x21
	bl	_rl_fn
Ltmp1956:
; %bb.6:
	mov	x23, x0
	cmp	x0, #0
	cset	w8, eq
	cbnz	w22, LBB33_15
; %bb.7:
	cbnz	x23, LBB33_15
; %bb.8:
	adrp	x25, _gSBHandleIOKit@PAGE
	ldr	x23, [x25, _gSBHandleIOKit@PAGEOFF]
	cbnz	x23, LBB33_13
; %bb.9:
Ltmp1957:
Lloh2227:
	adrp	x0, l_.str.571@PAGE
Lloh2228:
	add	x0, x0, l_.str.571@PAGEOFF
	bl	_rl_cstr
Ltmp1958:
; %bb.10:
Ltmp1959:
	mov	w8, #2                          ; =0x2
	stp	x0, x8, [sp]
Lloh2229:
	adrp	x0, l_.str.581@PAGE
Lloh2230:
	add	x0, x0, l_.str.581@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp1960:
; %bb.11:
	str	x0, [x25, _gSBHandleIOKit@PAGEOFF]
Ltmp1961:
	str	x0, [sp]
Lloh2231:
	adrp	x0, l__unnamed_cfstring_.584@PAGE
Lloh2232:
	add	x0, x0, l__unnamed_cfstring_.584@PAGEOFF
	bl	_rl_log
Ltmp1962:
; %bb.12:
	ldr	x23, [x25, _gSBHandleIOKit@PAGEOFF]
	cbz	x23, LBB33_30
LBB33_13:
Ltmp1963:
	mov	x0, x21
	bl	_rl_cstr
Ltmp1964:
	b	LBB33_23
LBB33_14:
	mov	x23, #0                         ; =0x0
	mov	w8, #1                          ; =0x1
LBB33_15:
	cmp	w22, #1
	b.ne	LBB33_25
; %bb.16:
	cbz	w8, LBB33_25
; %bb.17:
	adrp	x25, _gSBHandleBKS@PAGE
	ldr	x23, [x25, _gSBHandleBKS@PAGEOFF]
	cbnz	x23, LBB33_22
; %bb.18:
Ltmp1965:
Lloh2233:
	adrp	x0, l_.str.586@PAGE
Lloh2234:
	add	x0, x0, l_.str.586@PAGEOFF
	bl	_rl_cstr
Ltmp1966:
; %bb.19:
Ltmp1967:
	mov	w8, #2                          ; =0x2
	stp	x0, x8, [sp]
Lloh2235:
	adrp	x0, l_.str.581@PAGE
Lloh2236:
	add	x0, x0, l_.str.581@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp1968:
; %bb.20:
	str	x0, [x25, _gSBHandleBKS@PAGEOFF]
Ltmp1969:
	str	x0, [sp]
Lloh2237:
	adrp	x0, l__unnamed_cfstring_.589@PAGE
Lloh2238:
	add	x0, x0, l__unnamed_cfstring_.589@PAGEOFF
	bl	_rl_log
Ltmp1970:
; %bb.21:
	ldr	x23, [x25, _gSBHandleBKS@PAGEOFF]
	cbz	x23, LBB33_34
LBB33_22:
Ltmp1971:
	mov	x0, x21
	bl	_rl_cstr
Ltmp1972:
LBB33_23:
Ltmp1973:
	stp	x23, x0, [sp]
Lloh2239:
	adrp	x0, l_.str.585@PAGE
Lloh2240:
	add	x0, x0, l_.str.585@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp1974:
; %bb.24:
	mov	x23, x0
LBB33_25:
	cbnz	x23, LBB33_34
; %bb.26:
	tst	w22, #0xfffffffd
	b.ne	LBB33_29
; %bb.27:
	cbz	w22, LBB33_30
; %bb.28:
	adrp	x8, _gSBDefaultTried@PAGE
	ldrb	w8, [x8, _gSBDefaultTried@PAGEOFF]
	cbz	w8, LBB33_30
LBB33_29:
	mov	x23, #0                         ; =0x0
	b	LBB33_34
LBB33_30:
Ltmp1976:
	mov	x0, x21
	bl	_rl_cstr
Ltmp1977:
; %bb.31:
Ltmp1978:
	mov	x8, #-2                         ; =0xfffffffffffffffe
	stp	x8, x0, [sp]
Lloh2241:
	adrp	x0, l_.str.585@PAGE
Lloh2242:
	add	x0, x0, l_.str.585@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp1979:
; %bb.32:
	mov	x23, x0
	cbz	x0, LBB33_34
; %bb.33:
	adrp	x8, _gSBDefaultTried@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gSBDefaultTried@PAGEOFF]
LBB33_34:
Lloh2243:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh2244:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
Lloh2245:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.591@PAGE
Lloh2246:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.591@PAGEOFF]
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x24, _gSBCache@PAGEOFF]
Lloh2247:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh2248:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
	mov	x2, x21
	mov	x3, x19
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
LBB33_35:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
LBB33_36:
	mov	x0, x23
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #96
	retab
LBB33_37:
Ltmp1980:
	b	LBB33_39
LBB33_38:
Ltmp1975:
LBB33_39:
	cmp	w1, #1
	b.ne	LBB33_41
; %bb.40:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB33_29
LBB33_41:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh2214, Lloh2215, Lloh2216
	.loh AdrpLdrGotLdr	Lloh2211, Lloh2212, Lloh2213
	.loh AdrpLdr	Lloh2223, Lloh2224
	.loh AdrpAdd	Lloh2221, Lloh2222
	.loh AdrpLdr	Lloh2219, Lloh2220
	.loh AdrpAdrp	Lloh2217, Lloh2219
	.loh AdrpLdr	Lloh2217, Lloh2218
	.loh AdrpLdr	Lloh2225, Lloh2226
	.loh AdrpAdd	Lloh2227, Lloh2228
	.loh AdrpAdd	Lloh2229, Lloh2230
	.loh AdrpAdd	Lloh2231, Lloh2232
	.loh AdrpAdd	Lloh2233, Lloh2234
	.loh AdrpAdd	Lloh2235, Lloh2236
	.loh AdrpAdd	Lloh2237, Lloh2238
	.loh AdrpAdd	Lloh2239, Lloh2240
	.loh AdrpAdd	Lloh2241, Lloh2242
	.loh AdrpLdr	Lloh2247, Lloh2248
	.loh AdrpLdr	Lloh2245, Lloh2246
	.loh AdrpAdrp	Lloh2243, Lloh2245
	.loh AdrpLdr	Lloh2243, Lloh2244
Lfunc_end19:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table33:
Lexception19:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase19-Lttbaseref19
Lttbaseref19:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end19-Lcst_begin19
Lcst_begin19:
	.uleb128 Lfunc_begin19-Lfunc_begin19    ; >> Call Site 1 <<
	.uleb128 Ltmp1955-Lfunc_begin19         ;   Call between Lfunc_begin19 and Ltmp1955
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1955-Lfunc_begin19         ; >> Call Site 2 <<
	.uleb128 Ltmp1974-Ltmp1955              ;   Call between Ltmp1955 and Ltmp1974
	.uleb128 Ltmp1975-Lfunc_begin19         ;     jumps to Ltmp1975
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1976-Lfunc_begin19         ; >> Call Site 3 <<
	.uleb128 Ltmp1979-Ltmp1976              ;   Call between Ltmp1976 and Ltmp1979
	.uleb128 Ltmp1980-Lfunc_begin19         ;     jumps to Ltmp1980
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1979-Lfunc_begin19         ; >> Call Site 4 <<
	.uleb128 Lfunc_end19-Ltmp1979           ;   Call between Ltmp1979 and Lfunc_end19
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
Ltmp2038:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2038
Lttbase19:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function ti_class_has_sel
_ti_class_has_sel:                      ; @ti_class_has_sel
Lfunc_begin20:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception20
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
Lloh2249:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh2250:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh2251:
	ldr	w8, [x8]
Lloh2252:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh2253:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh2254:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB34_11
; %bb.1:
Ltmp1981:
	mov	x19, x0
Lloh2255:
	adrp	x0, l_.str.481@PAGE
Lloh2256:
	add	x0, x0, l_.str.481@PAGEOFF
	bl	_rl_class
Ltmp1982:
; %bb.2:
	mov	x20, x0
	cbz	x0, LBB34_11
; %bb.3:
Ltmp1984:
	mov	x0, x19
	bl	_rl_sel
Ltmp1985:
; %bb.4:
	cbz	x0, LBB34_12
; %bb.5:
Ltmp1986:
	stp	x20, x0, [sp]
Lloh2257:
	adrp	x0, l_.str.593@PAGE
Lloh2258:
	add	x0, x0, l_.str.593@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp1987:
; %bb.6:
	and	w0, w0, #0x1
	b	LBB34_12
LBB34_7:
Ltmp1983:
	b	LBB34_9
LBB34_8:
Ltmp1988:
LBB34_9:
	cmp	w1, #1
	b.ne	LBB34_13
; %bb.10:
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB34_11:
	mov	w0, #0                          ; =0x0
LBB34_12:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB34_13:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh2252, Lloh2253, Lloh2254
	.loh AdrpLdrGotLdr	Lloh2249, Lloh2250, Lloh2251
	.loh AdrpAdd	Lloh2255, Lloh2256
	.loh AdrpAdd	Lloh2257, Lloh2258
Lfunc_end20:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table34:
Lexception20:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase20-Lttbaseref20
Lttbaseref20:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end20-Lcst_begin20
Lcst_begin20:
	.uleb128 Ltmp1981-Lfunc_begin20         ; >> Call Site 1 <<
	.uleb128 Ltmp1982-Ltmp1981              ;   Call between Ltmp1981 and Ltmp1982
	.uleb128 Ltmp1983-Lfunc_begin20         ;     jumps to Ltmp1983
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1984-Lfunc_begin20         ; >> Call Site 2 <<
	.uleb128 Ltmp1987-Ltmp1984              ;   Call between Ltmp1984 and Ltmp1987
	.uleb128 Ltmp1988-Lfunc_begin20         ;     jumps to Ltmp1988
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1987-Lfunc_begin20         ; >> Call Site 3 <<
	.uleb128 Lfunc_end20-Ltmp1987           ;   Call between Ltmp1987 and Lfunc_end20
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
Ltmp2039:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2039
Lttbase20:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function ti_sb_call
_ti_sb_call:                            ; @ti_sb_call
Lfunc_begin21:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception21
; %bb.0:
	pacibsp
	stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	sub	sp, sp, #496
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x19, x5
	mov	x20, x4
	mov	x21, x3
	mov	x22, x2
	mov	x23, x1
Lloh2259:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2260:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2261:
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	cbz	x5, LBB35_2
; %bb.1:
	strb	wzr, [x19]
LBB35_2:
	cbz	x0, LBB35_13
; %bb.3:
Lloh2262:
	adrp	x8, _g_pump_sign@GOTPAGE
Lloh2263:
	ldr	x8, [x8, _g_pump_sign@GOTPAGEOFF]
Lloh2264:
	ldr	x8, [x8]
	cbz	x8, LBB35_5
; %bb.4:
	and	x0, x0, #0x7fffffffff
	blraaz	x8
LBB35_5:
	mov	x8, #0                          ; =0x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #448]
	stp	q0, q0, [sp, #416]
	stp	q0, q0, [sp, #384]
	stp	q0, q0, [sp, #352]
	stp	q0, q0, [sp, #320]
	stp	q0, q0, [sp, #288]
	stp	x23, x22, [sp, #232]
	str	x21, [sp, #248]
	ubfiz	x9, x20, #3, #32
	add	x10, sp, #256
	add	x11, sp, #232
	stp	q0, q0, [sp, #256]
LBB35_6:                                ; =>This Inner Loop Header: Depth=1
	add	x12, x10, x8
	add	x13, x11, x8
	ldr	x13, [x13]
	str	x13, [x12]
	add	x8, x8, #8
	cmp	x9, x8
	b.ne	LBB35_6
; %bb.7:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
Ltmp1989:
	add	x1, sp, #256
	mov	x3, sp
	mov	w2, #224                        ; =0xe0
	mov	w4, #0                          ; =0x0
	bl	_rl_raw
Ltmp1990:
; %bb.8:
	cbz	w0, LBB35_10
LBB35_9:
	mov	x0, #0                          ; =0x0
	b	LBB35_13
LBB35_10:
	cbz	x19, LBB35_12
; %bb.11:
	mov	w8, #1                          ; =0x1
	strb	w8, [x19]
LBB35_12:
	ldr	x0, [sp]
LBB35_13:
	ldur	x8, [x29, #-56]
Lloh2265:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2266:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2267:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB35_15
; %bb.14:
	add	sp, sp, #496
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	retab
LBB35_15:
	bl	___stack_chk_fail
LBB35_16:
Ltmp1991:
	cmp	w1, #1
	b.ne	LBB35_18
; %bb.17:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB35_9
LBB35_18:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh2259, Lloh2260, Lloh2261
	.loh AdrpLdrGotLdr	Lloh2262, Lloh2263, Lloh2264
	.loh AdrpLdrGotLdr	Lloh2265, Lloh2266, Lloh2267
Lfunc_end21:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table35:
Lexception21:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase21-Lttbaseref21
Lttbaseref21:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end21-Lcst_begin21
Lcst_begin21:
	.uleb128 Lfunc_begin21-Lfunc_begin21    ; >> Call Site 1 <<
	.uleb128 Ltmp1989-Lfunc_begin21         ;   Call between Lfunc_begin21 and Ltmp1989
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1989-Lfunc_begin21         ; >> Call Site 2 <<
	.uleb128 Ltmp1990-Ltmp1989              ;   Call between Ltmp1989 and Ltmp1990
	.uleb128 Ltmp1991-Lfunc_begin21         ;     jumps to Ltmp1991
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1990-Lfunc_begin21         ; >> Call Site 3 <<
	.uleb128 Lfunc_end21-Ltmp1990           ;   Call between Ltmp1990 and Lfunc_end21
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
Ltmp2040:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2040
Lttbase21:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function ti_missing_symbols_message
_ti_missing_symbols_message:            ; @ti_missing_symbols_message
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
Lloh2268:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGE
Lloh2269:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.56@PAGEOFF]
Lloh2270:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.352@PAGE
Lloh2271:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.352@PAGEOFF]
Lloh2272:
	adrp	x2, l__unnamed_cfstring_.816@PAGE
Lloh2273:
	add	x2, x2, l__unnamed_cfstring_.816@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh2274:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.131@PAGE
Lloh2275:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.131@PAGEOFF]
	str	x0, [sp]
Lloh2276:
	adrp	x2, l__unnamed_cfstring_.813@PAGE
Lloh2277:
	add	x2, x2, l__unnamed_cfstring_.813@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2041
	brk	#0xc471
Ltmp2041:
	b	_objc_autoreleaseReturnValue
	.loh AdrpAdd	Lloh2276, Lloh2277
	.loh AdrpLdr	Lloh2274, Lloh2275
	.loh AdrpAdd	Lloh2272, Lloh2273
	.loh AdrpLdr	Lloh2270, Lloh2271
	.loh AdrpAdrp	Lloh2268, Lloh2270
	.loh AdrpLdr	Lloh2268, Lloh2269
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ti_sb_client
_ti_sb_client:                          ; @ti_sb_client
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
	mov	x19, x0
	strb	wzr, [x0]
	bl	_ti_sb_cache_check
	adrp	x20, _gSBClient@PAGE
	ldr	x0, [x20, _gSBClient@PAGEOFF]
	cbz	x0, LBB37_3
; %bb.1:
Lloh2278:
	adrp	x8, _gSBClientPid@PAGE
Lloh2279:
	ldr	x8, [x8, _gSBClientPid@PAGEOFF]
Lloh2280:
	adrp	x9, _g_inj_sbpid@GOTPAGE
Lloh2281:
	ldr	x9, [x9, _g_inj_sbpid@GOTPAGEOFF]
Lloh2282:
	ldr	x9, [x9]
	cmp	x8, x9
	b.ne	LBB37_3
; %bb.2:
	mov	w8, #1                          ; =0x1
	strb	w8, [x19]
	b	LBB37_7
LBB37_3:
Lloh2283:
	adrp	x0, l_.str.459@PAGE
Lloh2284:
	add	x0, x0, l_.str.459@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_ti_sb_sym
	cbz	x0, LBB37_7
; %bb.4:
	strb	wzr, [sp, #15]
	add	x5, sp, #15
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	mov	w4, #1                          ; =0x1
	bl	_ti_sb_call
	mov	x8, x0
	mov	x0, #0                          ; =0x0
	ldrb	w9, [sp, #15]
	cmp	w9, #1
	b.ne	LBB37_7
; %bb.5:
	cbz	x8, LBB37_7
; %bb.6:
	str	x8, [x20, _gSBClient@PAGEOFF]
Lloh2285:
	adrp	x9, _g_inj_sbpid@GOTPAGE
Lloh2286:
	ldr	x9, [x9, _g_inj_sbpid@GOTPAGEOFF]
Lloh2287:
	ldr	x9, [x9]
	adrp	x10, _gSBClientPid@PAGE
	str	x9, [x10, _gSBClientPid@PAGEOFF]
	mov	w9, #1                          ; =0x1
	strb	w9, [x19]
	mov	x0, x8
LBB37_7:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
	.loh AdrpLdrGotLdr	Lloh2280, Lloh2281, Lloh2282
	.loh AdrpLdr	Lloh2278, Lloh2279
	.loh AdrpAdd	Lloh2283, Lloh2284
	.loh AdrpLdrGotLdr	Lloh2285, Lloh2286, Lloh2287
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ti_sb_build_event
_ti_sb_build_event:                     ; @ti_sb_build_event
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #432
	stp	d9, d8, [sp, #320]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #336]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #352]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #368]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #384]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #400]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #416]            ; 16-byte Folded Spill
	add	x29, sp, #416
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
	mov	x22, x4
	mov	x20, x3
	mov	x27, x2
	mov	x26, x1
	mov	x28, x0
Lloh2288:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2289:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2290:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
Lloh2291:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2292:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2293:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh2294:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh2295:
	adrp	x0, l_.str.463@PAGE
Lloh2296:
	add	x0, x0, l_.str.463@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_ti_sb_sym
	cbnz	x0, LBB38_2
; %bb.1:
Lloh2297:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh2298:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
Lloh2299:
	adrp	x2, l__unnamed_cfstring_.443@PAGE
Lloh2300:
	add	x2, x2, l__unnamed_cfstring_.443@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
LBB38_2:
Lloh2301:
	adrp	x0, l_.str.464@PAGE
Lloh2302:
	add	x0, x0, l_.str.464@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_ti_sb_sym
	cbnz	x0, LBB38_4
; %bb.3:
Lloh2303:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh2304:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
Lloh2305:
	adrp	x2, l__unnamed_cfstring_.446@PAGE
Lloh2306:
	add	x2, x2, l__unnamed_cfstring_.446@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
LBB38_4:
Lloh2307:
	adrp	x0, l_.str.467@PAGE
Lloh2308:
	add	x0, x0, l_.str.467@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_ti_sb_sym
	mov	x24, x0
	cbnz	x0, LBB38_6
; %bb.5:
Lloh2309:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh2310:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
Lloh2311:
	adrp	x2, l__unnamed_cfstring_.455@PAGE
Lloh2312:
	add	x2, x2, l__unnamed_cfstring_.455@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
LBB38_6:
Lloh2313:
	adrp	x0, l_.str.462@PAGE
Lloh2314:
	add	x0, x0, l_.str.462@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_ti_sb_sym
	mov	x23, x0
	cbnz	x0, LBB38_8
; %bb.7:
Lloh2315:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh2316:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
Lloh2317:
	adrp	x2, l__unnamed_cfstring_.521@PAGE
Lloh2318:
	add	x2, x2, l__unnamed_cfstring_.521@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
LBB38_8:
Lloh2319:
	adrp	x0, l_.str.471@PAGE
Lloh2320:
	add	x0, x0, l_.str.471@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_ti_sb_sym
	mov	x21, x0
Lloh2321:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.784@PAGE
Lloh2322:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.784@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cbz	x0, LBB38_10
; %bb.9:
	mov	x0, x19
	bl	_ti_missing_symbols_message
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh2323:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.789@PAGE
Lloh2324:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.789@PAGEOFF]
Lloh2325:
	adrp	x0, l__unnamed_cfstring_.787@PAGE
Lloh2326:
	add	x0, x0, l__unnamed_cfstring_.787@PAGEOFF
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	bl	_objc_autorelease
	str	x0, [x22]
	mov	x0, x21
	bl	_objc_release
	mov	x25, #0                         ; =0x0
	b	LBB38_29
LBB38_10:
	str	x21, [sp, #40]                  ; 8-byte Folded Spill
Lloh2327:
	adrp	x0, l_.str.465@PAGE
Lloh2328:
	add	x0, x0, l_.str.465@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_ti_sb_sym
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Lloh2329:
	adrp	x0, l_.str.466@PAGE
Lloh2330:
	add	x0, x0, l_.str.466@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_ti_sb_sym
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
	bl	_mach_absolute_time
	mov	x21, x0
	ldp	d8, d9, [x26, #64]
Lloh2331:
	adrp	x0, l_.str.463@PAGE
Lloh2332:
	add	x0, x0, l_.str.463@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_ti_sb_sym
	cbz	x0, LBB38_24
; %bb.11:
	mov	x25, x0
	str	x20, [sp, #16]                  ; 8-byte Folded Spill
	str	x22, [sp, #48]                  ; 8-byte Folded Spill
	mov	x0, x28
	bl	_ti_hand_event_mask
	mov	x22, x0
	mov	x0, x28
	bl	_ti_hand_range
	mov	x20, x0
	mov	x0, x28
	bl	_ti_hand_touch
	stp	w0, wzr, [sp]
	add	x0, sp, #64
	movi.2d	v2, #0000000000000000
	movi.2d	v3, #0000000000000000
	movi.2d	v4, #0000000000000000
	mov	x1, x21
	mov	w2, #3                          ; =0x3
	mov	w3, #0                          ; =0x0
	mov	w4, #1                          ; =0x1
	mov	x5, x22
	mov	w6, #0                          ; =0x0
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov	x7, x20
	bl	_ti_pack_parent_frame
	add	x1, sp, #64
	add	x3, sp, #62
	mov	x0, x25
	mov	w2, #240                        ; =0xf0
	bl	_ti_call_frame
	ldrb	w8, [sp, #62]
Lloh2333:
	adrp	x20, l__unnamed_cfstring_.840@PAGE
Lloh2334:
	add	x20, x20, l__unnamed_cfstring_.840@PAGEOFF
	cmp	w8, #1
	b.ne	LBB38_27
; %bb.12:
	mov	x25, x0
	ldr	x22, [sp, #48]                  ; 8-byte Folded Reload
	cbz	x0, LBB38_28
; %bb.13:
	ldp	d8, d9, [x26, #64]
Lloh2335:
	adrp	x0, l_.str.464@PAGE
Lloh2336:
	add	x0, x0, l_.str.464@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_ti_sb_sym
	cbz	x0, LBB38_25
; %bb.14:
	mov	x26, x0
	mov	x0, x28
	bl	_ti_finger_event_mask
	mov	x20, x0
	mov	x0, x28
	bl	_ti_finger_range
	mov	x22, x0
	mov	x0, x28
	bl	_ti_finger_touch
	mov	x6, x0
	add	x0, sp, #64
	add	w2, w27, #1
	add	w3, w27, #3
	movi.2d	v2, #0000000000000000
	movi.2d	v3, #0000000000000000
	movi.2d	v4, #0000000000000000
	mov	x1, x21
	mov	x4, x20
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov	x5, x22
	ldr	x22, [sp, #48]                  ; 8-byte Folded Reload
	mov	w7, #0                          ; =0x0
	bl	_ti_pack_finger_frame
	add	x1, sp, #64
	add	x3, sp, #62
	mov	x0, x26
	mov	w2, #224                        ; =0xe0
	bl	_ti_call_frame
	ldrb	w8, [sp, #62]
	cmp	w8, #1
	b.ne	LBB38_25
; %bb.15:
	mov	x26, x0
	cbz	x0, LBB38_25
; %bb.16:
	mov	w20, #25                        ; =0x19
	movk	w20, #11, lsl #16
	ldr	x21, [sp, #24]                  ; 8-byte Folded Reload
	cbz	x21, LBB38_18
; %bb.17:
	mov	x0, x21
	mov	x1, x25
	mov	w2, #25                         ; =0x19
	movk	w2, #11, lsl #16
	mov	w3, #1                          ; =0x1
	mov	w4, #3                          ; =0x3
	mov	x5, #0                          ; =0x0
	bl	_ti_sb_call
	mov	x0, x21
	mov	x1, x25
	mov	w2, #4                          ; =0x4
	mov	w3, #1                          ; =0x1
	mov	w4, #3                          ; =0x3
	mov	x5, #0                          ; =0x0
	bl	_ti_sb_call
	mov	x0, x21
	mov	x1, x26
	mov	w2, #25                         ; =0x19
	movk	w2, #11, lsl #16
	mov	w3, #1                          ; =0x1
	mov	w4, #3                          ; =0x3
	mov	x5, #0                          ; =0x0
	bl	_ti_sb_call
	mov	x0, x21
	mov	x1, x26
	mov	w2, #4                          ; =0x4
	mov	w3, #1                          ; =0x1
	mov	w4, #3                          ; =0x3
	mov	x5, #0                          ; =0x0
	bl	_ti_sb_call
LBB38_18:
	ldr	x27, [sp, #32]                  ; 8-byte Folded Reload
	cbz	x27, LBB38_20
; %bb.19:
	add	x21, sp, #64
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x21, #192]
	stp	q0, q0, [x21, #160]
	stp	q0, q0, [x21, #128]
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	str	q0, [sp, #80]
	sub	x8, x20, #5
	stp	x26, x8, [sp, #64]
	mov	x22, #5243                      ; =0x147b
	movk	x22, #18350, lsl #16
	movk	x22, #31457, lsl #32
	movk	x22, #16292, lsl #48
	str	x22, [sp, #144]
	add	x1, sp, #64
	add	x3, sp, #63
	mov	x0, x27
	mov	w2, #224                        ; =0xe0
	bl	_ti_call_frame
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x21, #192]
	stp	q0, q0, [x21, #160]
	stp	q0, q0, [x21, #128]
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	str	q0, [sp, #80]
	sub	x8, x20, #4
	stp	x26, x8, [sp, #64]
	str	x22, [sp, #144]
	ldr	x22, [sp, #48]                  ; 8-byte Folded Reload
	add	x1, sp, #64
	add	x3, sp, #63
	mov	x0, x27
	mov	w2, #224                        ; =0xe0
	bl	_ti_call_frame
LBB38_20:
	add	x5, sp, #62
	mov	x0, x24
	mov	x1, x25
	mov	x2, x26
	mov	w3, #1                          ; =0x1
	mov	w4, #3                          ; =0x3
	bl	_ti_sb_call
	ldrb	w8, [sp, #62]
	tbz	w8, #0, LBB38_31
; %bb.21:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	cbz	x0, LBB38_33
; %bb.22:
	mov	x1, x26
	mov	x2, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	mov	w4, #1                          ; =0x1
	mov	x5, #0                          ; =0x0
	bl	_ti_sb_call
	add	x5, sp, #62
	mov	x0, x23
	mov	x1, x25
	ldr	x2, [sp, #16]                   ; 8-byte Folded Reload
	mov	x3, #0                          ; =0x0
	mov	w4, #2                          ; =0x2
	bl	_ti_sb_call
	ldrb	w8, [sp, #62]
	tbnz	w8, #0, LBB38_29
; %bb.23:
Lloh2337:
	adrp	x20, l__unnamed_cfstring_.807@PAGE
Lloh2338:
	add	x20, x20, l__unnamed_cfstring_.807@PAGEOFF
	b	LBB38_26
LBB38_24:
Lloh2339:
	adrp	x20, l__unnamed_cfstring_.840@PAGE
Lloh2340:
	add	x20, x20, l__unnamed_cfstring_.840@PAGEOFF
	b	LBB38_28
LBB38_25:
Lloh2341:
	adrp	x20, l__unnamed_cfstring_.843@PAGE
Lloh2342:
	add	x20, x20, l__unnamed_cfstring_.843@PAGEOFF
	ldr	x8, [sp, #40]                   ; 8-byte Folded Reload
	cbz	x8, LBB38_28
LBB38_26:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	mov	x1, x25
	mov	x2, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	mov	w4, #1                          ; =0x1
	mov	x5, #0                          ; =0x0
	bl	_ti_sb_call
	b	LBB38_28
LBB38_27:
	ldr	x22, [sp, #48]                  ; 8-byte Folded Reload
LBB38_28:
	mov	x25, #0                         ; =0x0
	str	x20, [x22]
LBB38_29:
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-112]
Lloh2343:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2344:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2345:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB38_36
; %bb.30:
	mov	x0, x25
	ldp	x29, x30, [sp, #416]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #400]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #384]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #368]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #352]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #336]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #320]              ; 16-byte Folded Reload
	add	sp, sp, #432
	retab
LBB38_31:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	cbz	x0, LBB38_35
; %bb.32:
	mov	x1, x26
	mov	x2, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	mov	w4, #1                          ; =0x1
	mov	x5, #0                          ; =0x0
	bl	_ti_sb_call
Lloh2346:
	adrp	x20, l__unnamed_cfstring_.846@PAGE
Lloh2347:
	add	x20, x20, l__unnamed_cfstring_.846@PAGEOFF
	b	LBB38_26
LBB38_33:
	add	x5, sp, #62
	mov	x0, x23
	mov	x1, x25
	ldr	x2, [sp, #16]                   ; 8-byte Folded Reload
	mov	x3, #0                          ; =0x0
	mov	w4, #2                          ; =0x2
	bl	_ti_sb_call
	ldrb	w8, [sp, #62]
	tbnz	w8, #0, LBB38_29
; %bb.34:
Lloh2348:
	adrp	x20, l__unnamed_cfstring_.807@PAGE
Lloh2349:
	add	x20, x20, l__unnamed_cfstring_.807@PAGEOFF
	b	LBB38_28
LBB38_35:
Lloh2350:
	adrp	x20, l__unnamed_cfstring_.846@PAGE
Lloh2351:
	add	x20, x20, l__unnamed_cfstring_.846@PAGEOFF
	b	LBB38_28
LBB38_36:
	bl	___stack_chk_fail
	.loh AdrpAdd	Lloh2295, Lloh2296
	.loh AdrpLdr	Lloh2293, Lloh2294
	.loh AdrpAdrp	Lloh2291, Lloh2293
	.loh AdrpLdr	Lloh2291, Lloh2292
	.loh AdrpLdrGotLdr	Lloh2288, Lloh2289, Lloh2290
	.loh AdrpAdd	Lloh2299, Lloh2300
	.loh AdrpLdr	Lloh2297, Lloh2298
	.loh AdrpAdd	Lloh2301, Lloh2302
	.loh AdrpAdd	Lloh2305, Lloh2306
	.loh AdrpLdr	Lloh2303, Lloh2304
	.loh AdrpAdd	Lloh2307, Lloh2308
	.loh AdrpAdd	Lloh2311, Lloh2312
	.loh AdrpLdr	Lloh2309, Lloh2310
	.loh AdrpAdd	Lloh2313, Lloh2314
	.loh AdrpAdd	Lloh2317, Lloh2318
	.loh AdrpLdr	Lloh2315, Lloh2316
	.loh AdrpLdr	Lloh2321, Lloh2322
	.loh AdrpAdd	Lloh2319, Lloh2320
	.loh AdrpAdd	Lloh2325, Lloh2326
	.loh AdrpLdr	Lloh2323, Lloh2324
	.loh AdrpAdd	Lloh2331, Lloh2332
	.loh AdrpAdd	Lloh2329, Lloh2330
	.loh AdrpAdd	Lloh2327, Lloh2328
	.loh AdrpAdd	Lloh2333, Lloh2334
	.loh AdrpAdd	Lloh2335, Lloh2336
	.loh AdrpAdd	Lloh2337, Lloh2338
	.loh AdrpAdd	Lloh2339, Lloh2340
	.loh AdrpAdd	Lloh2341, Lloh2342
	.loh AdrpLdrGotLdr	Lloh2343, Lloh2344, Lloh2345
	.loh AdrpAdd	Lloh2346, Lloh2347
	.loh AdrpAdd	Lloh2348, Lloh2349
	.loh AdrpAdd	Lloh2350, Lloh2351
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ti_call_frame
_ti_call_frame:                         ; @ti_call_frame
Lfunc_begin22:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception22
; %bb.0:
	pacibsp
	sub	sp, sp, #288
	stp	x22, x21, [sp, #240]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #256]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #272]            ; 16-byte Folded Spill
	add	x29, sp, #272
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x19, x3
	mov	x20, x2
	mov	x21, x1
Lloh2352:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2353:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2354:
	ldr	x8, [x8]
	stur	x8, [x29, #-40]
	strb	wzr, [x3]
Lloh2355:
	adrp	x8, _g_pump_sign@GOTPAGE
Lloh2356:
	ldr	x8, [x8, _g_pump_sign@GOTPAGEOFF]
Lloh2357:
	ldr	x8, [x8]
	cbz	x8, LBB39_2
; %bb.1:
	and	x0, x0, #0x7fffffffff
	blraaz	x8
LBB39_2:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
Ltmp1992:
	mov	x3, sp
	mov	x1, x21
	mov	x2, x20
	mov	w4, #0                          ; =0x0
	bl	_rl_raw
Ltmp1993:
; %bb.3:
	cbz	w0, LBB39_5
LBB39_4:
	mov	x0, #0                          ; =0x0
	b	LBB39_6
LBB39_5:
	mov	w8, #1                          ; =0x1
	strb	w8, [x19]
	ldr	x0, [sp]
LBB39_6:
	ldur	x8, [x29, #-40]
Lloh2358:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2359:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2360:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB39_8
; %bb.7:
	ldp	x29, x30, [sp, #272]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #256]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #240]            ; 16-byte Folded Reload
	add	sp, sp, #288
	retab
LBB39_8:
	bl	___stack_chk_fail
LBB39_9:
Ltmp1994:
	cmp	w1, #1
	b.ne	LBB39_11
; %bb.10:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB39_4
LBB39_11:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh2355, Lloh2356, Lloh2357
	.loh AdrpLdrGotLdr	Lloh2352, Lloh2353, Lloh2354
	.loh AdrpLdrGotLdr	Lloh2358, Lloh2359, Lloh2360
Lfunc_end22:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table39:
Lexception22:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase22-Lttbaseref22
Lttbaseref22:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end22-Lcst_begin22
Lcst_begin22:
	.uleb128 Lfunc_begin22-Lfunc_begin22    ; >> Call Site 1 <<
	.uleb128 Ltmp1992-Lfunc_begin22         ;   Call between Lfunc_begin22 and Ltmp1992
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1992-Lfunc_begin22         ; >> Call Site 2 <<
	.uleb128 Ltmp1993-Ltmp1992              ;   Call between Ltmp1992 and Ltmp1993
	.uleb128 Ltmp1994-Lfunc_begin22         ;     jumps to Ltmp1994
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1993-Lfunc_begin22         ; >> Call Site 3 <<
	.uleb128 Lfunc_end22-Ltmp1993           ;   Call between Ltmp1993 and Lfunc_end22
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
Ltmp2042:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2042
Lttbase22:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"TouchInject"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	11                              ; 0xb

	.section	__DATA,__const
	.globl	_kTouchInjectTweakIdentifier    ; @kTouchInjectTweakIdentifier
	.p2align	3, 0x0
_kTouchInjectTweakIdentifier:
	.quad	l__unnamed_cfstring_

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_:                     ; @OBJC_CLASS_NAME_
	.asciz	"TouchInjectTestView"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_TouchInjectTestView"
__OBJC_METACLASS_RO_$_TouchInjectTestView:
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
	.globl	_OBJC_METACLASS_$_TouchInjectTestView ; @"OBJC_METACLASS_$_TouchInjectTestView"
	.p2align	3, 0x0
_OBJC_METACLASS_$_TouchInjectTestView:
	.quad	_OBJC_METACLASS_$_NSProxy@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_TouchInjectTestView@AUTH(da,25080,addr)

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_:                  ; @OBJC_METH_VAR_NAME_
	.asciz	"touchesBegan:withEvent:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_:                  ; @OBJC_METH_VAR_TYPE_
	.asciz	"v32@0:8@16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1:                ; @OBJC_METH_VAR_NAME_.1
	.asciz	"touchesMoved:withEvent:"

l_OBJC_METH_VAR_NAME_.2:                ; @OBJC_METH_VAR_NAME_.2
	.asciz	"touchesEnded:withEvent:"

l_OBJC_METH_VAR_NAME_.3:                ; @OBJC_METH_VAR_NAME_.3
	.asciz	"touchesCancelled:withEvent:"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_TouchInjectTestView"
__OBJC_$_INSTANCE_METHODS_TouchInjectTestView:
	.long	24                              ; 0x18
	.long	4                               ; 0x4
	.quad	l_OBJC_METH_VAR_NAME_
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[TouchInjectTestView touchesBegan:withEvent:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.1
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[TouchInjectTestView touchesMoved:withEvent:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.2
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[TouchInjectTestView touchesEnded:withEvent:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.3
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[TouchInjectTestView touchesCancelled:withEvent:]"@AUTH(ia,0,addr)

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_TouchInjectTestView"
__OBJC_CLASS_RO_$_TouchInjectTestView:
	.long	128                             ; 0x80
	.long	8                               ; 0x8
	.long	8                               ; 0x8
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_
	.quad	__OBJC_$_INSTANCE_METHODS_TouchInjectTestView@AUTH(da,49936,addr)
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_TouchInjectTestView ; @"OBJC_CLASS_$_TouchInjectTestView"
	.p2align	3, 0x0
_OBJC_CLASS_$_TouchInjectTestView:
	.quad	_OBJC_METACLASS_$_TouchInjectTestView@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_TouchInjectTestView@AUTH(da,25080,addr)

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_.4:                   ; @OBJC_CLASS_NAME_.4
	.asciz	"TouchInjectTestWindow"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_TouchInjectTestWindow"
__OBJC_METACLASS_RO_$_TouchInjectTestWindow:
	.long	129                             ; 0x81
	.long	40                              ; 0x28
	.long	40                              ; 0x28
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.4
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_METACLASS_$_TouchInjectTestWindow ; @"OBJC_METACLASS_$_TouchInjectTestWindow"
	.p2align	3, 0x0
_OBJC_METACLASS_$_TouchInjectTestWindow:
	.quad	_OBJC_METACLASS_$_NSProxy@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_TouchInjectTestWindow@AUTH(da,25080,addr)

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_TouchInjectTestWindow"
__OBJC_CLASS_RO_$_TouchInjectTestWindow:
	.long	128                             ; 0x80
	.long	8                               ; 0x8
	.long	8                               ; 0x8
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.4
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_TouchInjectTestWindow ; @"OBJC_CLASS_$_TouchInjectTestWindow"
	.p2align	3, 0x0
_OBJC_CLASS_$_TouchInjectTestWindow:
	.quad	_OBJC_METACLASS_$_TouchInjectTestWindow@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_TouchInjectTestWindow@AUTH(da,25080,addr)

	.section	__TEXT,__cstring,cstring_literals
l_.str.7:                               ; @.str.7
	.asciz	"none"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.8
l__unnamed_cfstring_.8:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.7
	.quad	4                               ; 0x4

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @gRotationSource
_gRotationSource:
	.quad	l__unnamed_cfstring_.8

.zerofill __DATA,__bss,_gInstalled,1,0  ; @gInstalled
.zerofill __DATA,__bss,_gTestWin,8,3    ; @gTestWin
	.section	__TEXT,__cstring,cstring_literals
l_.str.10:                              ; @.str.10
	.asciz	"ok"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.11
l__unnamed_cfstring_.11:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.10
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.13:                              ; @.str.13
	.asciz	"error"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.14
l__unnamed_cfstring_.14:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.13
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.16:                              ; @.str.16
	.asciz	"not injected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.17
l__unnamed_cfstring_.17:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.16
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.19:                              ; @.str.19
	.asciz	"available"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.20
l__unnamed_cfstring_.20:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.19
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.22:                              ; @.str.22
	.asciz	"availableApis"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.23
l__unnamed_cfstring_.23:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.22
	.quad	13                              ; 0xd

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_cfstring_.20
	.quad	l__unnamed_cfstring_.23
	.quad	l__unnamed_cfstring_.14
	.quad	l__unnamed_cfstring_.11

	.p2align	3, 0x0                          ; @_unnamed_array_storage.24
__unnamed_array_storage.24:
	.quad	___NSDictionary0__struct
	.quad	___NSArray0__struct
	.quad	l__unnamed_cfstring_.17
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_
l__unnamed_nsdictionary_:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	4                               ; 0x4
	.quad	__unnamed_array_storage
	.quad	__unnamed_array_storage.24

.zerofill __DATA,__bss,_gSenderIdOverride,8,3 ; @gSenderIdOverride
	.section	__TEXT,__cstring,cstring_literals
l_.str.26:                              ; @.str.26
	.asciz	"override"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.27
l__unnamed_cfstring_.27:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.26
	.quad	8                               ; 0x8

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.28:               ; @OBJC_METH_VAR_NAME_.28
	.asciz	"array"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_.28

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @gLock
_gLock:
	.quad	850045863                       ; 0x32aaaba7
	.space	56

.zerofill __DATA,__bss,_gState,552,3    ; @gState
	.section	__TEXT,__cstring,cstring_literals
l_.str.30:                              ; @.str.30
	.asciz	"id"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.31
l__unnamed_cfstring_.31:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.30
	.quad	2                               ; 0x2

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.32"
_OBJC_CLASSLIST_REFERENCES_$_.32:
	.quad	_OBJC_CLASS_$_NSNumber

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.33:               ; @OBJC_METH_VAR_NAME_.33
	.asciz	"numberWithInt:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.34
_OBJC_SELECTOR_REFERENCES_.34:
	.quad	l_OBJC_METH_VAR_NAME_.33

	.section	__TEXT,__cstring,cstring_literals
l_.str.36:                              ; @.str.36
	.asciz	"active"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.37
l__unnamed_cfstring_.37:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.36
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.39:                              ; @.str.39
	.asciz	"uprightX"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.40
l__unnamed_cfstring_.40:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.39
	.quad	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.41:               ; @OBJC_METH_VAR_NAME_.41
	.asciz	"numberWithDouble:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.42
_OBJC_SELECTOR_REFERENCES_.42:
	.quad	l_OBJC_METH_VAR_NAME_.41

	.section	__TEXT,__cstring,cstring_literals
l_.str.44:                              ; @.str.44
	.asciz	"uprightY"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.45
l__unnamed_cfstring_.45:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.44
	.quad	8                               ; 0x8

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.46"
_OBJC_CLASSLIST_REFERENCES_$_.46:
	.quad	_OBJC_CLASS_$_NSDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.47:               ; @OBJC_METH_VAR_NAME_.47
	.asciz	"dictionaryWithObjects:forKeys:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.48
_OBJC_SELECTOR_REFERENCES_.48:
	.quad	l_OBJC_METH_VAR_NAME_.47

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.49:               ; @OBJC_METH_VAR_NAME_.49
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.50
_OBJC_SELECTOR_REFERENCES_.50:
	.quad	l_OBJC_METH_VAR_NAME_.49

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.51"
_OBJC_CLASSLIST_REFERENCES_$_.51:
	.quad	_OBJC_CLASS_$_NSMutableDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.52:               ; @OBJC_METH_VAR_NAME_.52
	.asciz	"dictionary"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.53
_OBJC_SELECTOR_REFERENCES_.53:
	.quad	l_OBJC_METH_VAR_NAME_.52

.zerofill __DATA,__bss,_gApiAvailable,4,2 ; @gApiAvailable
.zerofill __DATA,__bss,_gProbeResult,8,3 ; @gProbeResult
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.54:               ; @OBJC_METH_VAR_NAME_.54
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.55
_OBJC_SELECTOR_REFERENCES_.55:
	.quad	l_OBJC_METH_VAR_NAME_.54

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.56"
_OBJC_CLASSLIST_REFERENCES_$_.56:
	.quad	_OBJC_CLASS_$_NSString

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.57:               ; @OBJC_METH_VAR_NAME_.57
	.asciz	"stringWithUTF8String:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.58
_OBJC_SELECTOR_REFERENCES_.58:
	.quad	l_OBJC_METH_VAR_NAME_.57

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.59:               ; @OBJC_METH_VAR_NAME_.59
	.asciz	"boolValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.60
_OBJC_SELECTOR_REFERENCES_.60:
	.quad	l_OBJC_METH_VAR_NAME_.59

	.section	__TEXT,__cstring,cstring_literals
l_.str.62:                              ; @.str.62
	.asciz	"sends"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.63
l__unnamed_cfstring_.63:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.62
	.quad	5                               ; 0x5

.zerofill __DATA,__bss,_gApiSends,32,3  ; @gApiSends
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.64:               ; @OBJC_METH_VAR_NAME_.64
	.asciz	"numberWithLongLong:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.65
_OBJC_SELECTOR_REFERENCES_.65:
	.quad	l_OBJC_METH_VAR_NAME_.64

	.section	__TEXT,__cstring,cstring_literals
l_.str.67:                              ; @.str.67
	.asciz	"failures"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.68
l__unnamed_cfstring_.68:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.67
	.quad	8                               ; 0x8

.zerofill __DATA,__bss,_gApiFails,32,3  ; @gApiFails
	.section	__TEXT,__cstring,cstring_literals
l_.str.70:                              ; @.str.70
	.asciz	"lastAt"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.71
l__unnamed_cfstring_.71:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.70
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gApiLastAt,32,3 ; @gApiLastAt
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.72:               ; @OBJC_METH_VAR_NAME_.72
	.asciz	"setObject:forKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.73
_OBJC_SELECTOR_REFERENCES_.73:
	.quad	l_OBJC_METH_VAR_NAME_.72

	.section	__TEXT,__cstring,cstring_literals
l_.str.75:                              ; @.str.75
	.asciz	"tweak"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.76
l__unnamed_cfstring_.76:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.75
	.quad	5                               ; 0x5

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.78
l_.str.78:
	.short	21512                           ; 0x5408
	.short	25104                           ; 0x6210
	.short	12479                           ; 0x30bf
	.short	12483                           ; 0x30c3
	.short	12481                           ; 0x30c1
	.short	27880                           ; 0x6ce8
	.short	20837                           ; 0x5165
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.79
l__unnamed_cfstring_.79:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.78
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.81:                              ; @.str.81
	.asciz	"displayName"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.82
l__unnamed_cfstring_.82:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.81
	.quad	11                              ; 0xb

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.83:               ; @OBJC_METH_VAR_NAME_.83
	.asciz	"numberWithBool:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.84
_OBJC_SELECTOR_REFERENCES_.84:
	.quad	l_OBJC_METH_VAR_NAME_.83

	.section	__TEXT,__cstring,cstring_literals
l_.str.86:                              ; @.str.86
	.asciz	"installed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.87
l__unnamed_cfstring_.87:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.86
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.89:                              ; @.str.89
	.asciz	"injected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.90
l__unnamed_cfstring_.90:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.89
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.92:                              ; @.str.92
	.asciz	"[touchinject]"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.93
l__unnamed_cfstring_.93:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.92
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.95:                              ; @.str.95
	.asciz	"logTag"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.96
l__unnamed_cfstring_.96:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.95
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.98:                              ; @.str.98
	.asciz	"upright"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.99
l__unnamed_cfstring_.99:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.98
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.101:                             ; @.str.101
	.asciz	"defaultSpace"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.102
l__unnamed_cfstring_.102:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.101
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.104:                             ; @.str.104
	.asciz	"auto"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.105
l__unnamed_cfstring_.105:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.104
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.107:                             ; @.str.107
	.asciz	"defaultApi"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.108
l__unnamed_cfstring_.108:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.107
	.quad	10                              ; 0xa

	.section	__DATA,__data
	.p2align	2, 0x0                          ; @gLastGoodApi
_gLastGoodApi:
	.long	4294967295                      ; 0xffffffff

	.section	__TEXT,__cstring,cstring_literals
l_.str.110:                             ; @.str.110
	.asciz	"api"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.111
l__unnamed_cfstring_.111:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.110
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.113:                             ; @.str.113
	.space	1

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.114
l__unnamed_cfstring_.114:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.113
	.quad	0                               ; 0x0

	.section	__TEXT,__cstring,cstring_literals
l_.str.116:                             ; @.str.116
	.asciz	"lastApi"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.117
l__unnamed_cfstring_.117:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.116
	.quad	7                               ; 0x7

.zerofill __DATA,__bss,_gLastCoords,8,3 ; @gLastCoords
	.section	__TEXT,__cstring,cstring_literals
l_.str.119:                             ; @.str.119
	.asciz	"coords"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.120
l__unnamed_cfstring_.120:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.119
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gLastError,8,3  ; @gLastError
	.section	__TEXT,__cstring,cstring_literals
l_.str.122:                             ; @.str.122
	.asciz	"lastError"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.123
l__unnamed_cfstring_.123:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.122
	.quad	9                               ; 0x9

.zerofill __DATA,__bss,_gLastAction,8,3 ; @gLastAction
	.section	__TEXT,__cstring,cstring_literals
l_.str.125:                             ; @.str.125
	.asciz	"lastAction"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.126
l__unnamed_cfstring_.126:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.125
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.128:                             ; @.str.128
	.asciz	"0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.129
l__unnamed_cfstring_.129:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.128
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.130:              ; @OBJC_METH_VAR_NAME_.130
	.asciz	"stringWithFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.131
_OBJC_SELECTOR_REFERENCES_.131:
	.quad	l_OBJC_METH_VAR_NAME_.130

	.section	__TEXT,__cstring,cstring_literals
l_.str.133:                             ; @.str.133
	.asciz	"senderId"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.134
l__unnamed_cfstring_.134:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.133
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.136:                             ; @.str.136
	.asciz	"senderIdSource"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.137
l__unnamed_cfstring_.137:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.136
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.139:                             ; @.str.139
	.asciz	"senderIdOverride"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.140
l__unnamed_cfstring_.140:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.139
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.142:                             ; @.str.142
	.asciz	"apis"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.143
l__unnamed_cfstring_.143:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.142
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.145:                             ; @.str.145
	.asciz	"probe"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.146
l__unnamed_cfstring_.146:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.145
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.148:                             ; @.str.148
	.asciz	"rotation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.149
l__unnamed_cfstring_.149:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.148
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.151:                             ; @.str.151
	.asciz	"source"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.152
l__unnamed_cfstring_.152:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.151
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.154:                             ; @.str.154
	.asciz	"naturalWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.155
l__unnamed_cfstring_.155:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.154
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.157:                             ; @.str.157
	.asciz	"naturalHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.158
l__unnamed_cfstring_.158:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.157
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.160:                             ; @.str.160
	.asciz	"uprightWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.161
l__unnamed_cfstring_.161:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.160
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.163:                             ; @.str.163
	.asciz	"uprightHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.164
l__unnamed_cfstring_.164:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.163
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.166:                             ; @.str.166
	.asciz	"geometryKnown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.167
l__unnamed_cfstring_.167:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.166
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.169:                             ; @.str.169
	.asciz	"device"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.170
l__unnamed_cfstring_.170:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.169
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gDetectRawDevice,4,2 ; @gDetectRawDevice
	.section	__TEXT,__cstring,cstring_literals
l_.str.172:                             ; @.str.172
	.asciz	"statusBar"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.173
l__unnamed_cfstring_.173:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.172
	.quad	9                               ; 0x9

.zerofill __DATA,__bss,_gDetectRawUI,4,2 ; @gDetectRawUI
	.section	__TEXT,__cstring,cstring_literals
l_.str.175:                             ; @.str.175
	.asciz	"scene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.176
l__unnamed_cfstring_.176:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.175
	.quad	5                               ; 0x5

.zerofill __DATA,__bss,_gDetectRawScene,4,2 ; @gDetectRawScene
.zerofill __DATA,__bss,_gDetectRawActive,4,2 ; @gDetectRawActive
	.section	__TEXT,__cstring,cstring_literals
l_.str.178:                             ; @.str.178
	.asciz	"fbs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.179
l__unnamed_cfstring_.179:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.178
	.quad	3                               ; 0x3

.zerofill __DATA,__bss,_gDetectRawFBS,4,2 ; @gDetectRawFBS
	.section	__TEXT,__cstring,cstring_literals
l_.str.181:                             ; @.str.181
	.asciz	"orientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.182
l__unnamed_cfstring_.182:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.181
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.184:                             ; @.str.184
	.asciz	"taps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.185
l__unnamed_cfstring_.185:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.184
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.187:                             ; @.str.187
	.asciz	"downs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.188
l__unnamed_cfstring_.188:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.187
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.190:                             ; @.str.190
	.asciz	"moves"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.191
l__unnamed_cfstring_.191:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.190
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.193:                             ; @.str.193
	.asciz	"ups"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.194
l__unnamed_cfstring_.194:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.193
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.196:                             ; @.str.196
	.asciz	"cancels"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.197
l__unnamed_cfstring_.197:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.196
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.199:                             ; @.str.199
	.asciz	"counts"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.200
l__unnamed_cfstring_.200:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.199
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.202:                             ; @.str.202
	.asciz	"fingers"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.203
l__unnamed_cfstring_.203:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.202
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.205:                             ; @.str.205
	.asciz	"testView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.206
l__unnamed_cfstring_.206:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.205
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.208:                             ; @.str.208
	.asciz	"defaultDurationMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.209
l__unnamed_cfstring_.209:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.208
	.quad	17                              ; 0x11

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_
l__unnamed_nsconstantdoublenumber_:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x403e000000000000              ; double 30

	.section	__TEXT,__cstring,cstring_literals
l_.str.211:                             ; @.str.211
	.asciz	"maxFingers"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.212
l__unnamed_cfstring_.212:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.211
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.213:                             ; @.str.213
	.asciz	"i"

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_
l__unnamed_nsconstantintegernumber_:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.213
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.215:                             ; @.str.215
	.asciz	"config"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.216
l__unnamed_cfstring_.216:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.215
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.218:                             ; @.str.218
	.asciz	"TouchInject tweak is not loaded (enable its switch in Tweaks and Inject)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.219
l__unnamed_cfstring_.219:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.218
	.quad	72                              ; 0x48

	.section	__TEXT,__cstring,cstring_literals
l_.str.221:                             ; @.str.221
	.asciz	"touchinject_status exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.222
l__unnamed_cfstring_.222:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.221
	.quad	32                              ; 0x20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.223:              ; @OBJC_METH_VAR_NAME_.223
	.asciz	"UTF8String"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.224
_OBJC_SELECTOR_REFERENCES_.224:
	.quad	l_OBJC_METH_VAR_NAME_.223

	.section	__TEXT,__cstring,cstring_literals
l_.str.226:                             ; @.str.226
	.asciz	"unknown phase: %@ (use down, move, up or cancel)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.227
l__unnamed_cfstring_.227:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.226
	.quad	48                              ; 0x30

	.section	__TEXT,__cstring,cstring_literals
l_.str.229:                             ; @.str.229
	.asciz	"not injected: tap Inject on the Log tab first (or run_action {\"action\":\"inject\"})"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.230
l__unnamed_cfstring_.230:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.229
	.quad	81                              ; 0x51

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.231:              ; @OBJC_METH_VAR_NAME_.231
	.asciz	"mutableCopy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.232
_OBJC_SELECTOR_REFERENCES_.232:
	.quad	l_OBJC_METH_VAR_NAME_.231

	.section	__TEXT,__cstring,cstring_literals
l_.str.234:                             ; @.str.234
	.asciz	"tap"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.235
l__unnamed_cfstring_.235:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.234
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.237:                             ; @.str.237
	.asciz	"action"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.238
l__unnamed_cfstring_.238:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.237
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.240:                             ; @.str.240
	.asciz	"durationMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.241
l__unnamed_cfstring_.241:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.240
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.243:                             ; @.str.243
	.asciz	"requestedDurationMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.244
l__unnamed_cfstring_.244:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.243
	.quad	19                              ; 0x13

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.245"
_OBJC_CLASSLIST_REFERENCES_$_.245:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.246:              ; @OBJC_METH_VAR_NAME_.246
	.asciz	"arrayWithObjects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.247
_OBJC_SELECTOR_REFERENCES_.247:
	.quad	l_OBJC_METH_VAR_NAME_.246

	.section	__TEXT,__cstring,cstring_literals
l_.str.249:                             ; @.str.249
	.asciz	"steps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.250
l__unnamed_cfstring_.250:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.249
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.252:                             ; @.str.252
	.asciz	"down"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.253
l__unnamed_cfstring_.253:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.252
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.255:                             ; @.str.255
	.asciz	"failedStage"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.256
l__unnamed_cfstring_.256:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.255
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.258:                             ; @.str.258
	.asciz	"tap down failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.259
l__unnamed_cfstring_.259:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.258
	.quad	15                              ; 0xf

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.260:              ; @OBJC_METH_VAR_NAME_.260
	.asciz	"length"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.261
_OBJC_SELECTOR_REFERENCES_.261:
	.quad	l_OBJC_METH_VAR_NAME_.260

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.262:              ; @OBJC_METH_VAR_NAME_.262
	.asciz	"dictionaryWithDictionary:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.263
_OBJC_SELECTOR_REFERENCES_.263:
	.quad	l_OBJC_METH_VAR_NAME_.262

	.section	__TEXT,__cstring,cstring_literals
l_.str.265:                             ; @.str.265
	.asciz	"sent"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.266
l__unnamed_cfstring_.266:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.265
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.267:              ; @OBJC_METH_VAR_NAME_.267
	.asciz	"longLongValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.268
_OBJC_SELECTOR_REFERENCES_.268:
	.quad	l_OBJC_METH_VAR_NAME_.267

	.section	__TEXT,__cstring,cstring_literals
l_.str.270:                             ; @.str.270
	.asciz	"attempts"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.271
l__unnamed_cfstring_.271:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.270
	.quad	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.272:              ; @OBJC_METH_VAR_NAME_.272
	.asciz	"addObjectsFromArray:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.273
_OBJC_SELECTOR_REFERENCES_.273:
	.quad	l_OBJC_METH_VAR_NAME_.272

	.section	__TEXT,__cstring,cstring_literals
l_.str.275:                             ; @.str.275
	.asciz	"up"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.276
l__unnamed_cfstring_.276:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.275
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.278:                             ; @.str.278
	.asciz	"tap up failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.279
l__unnamed_cfstring_.279:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.278
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.281:                             ; @.str.281
	.asciz	"touchinject_tap exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.282
l__unnamed_cfstring_.282:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.281
	.quad	29                              ; 0x1d

	.section	__TEXT,__cstring,cstring_literals
l_.str.284:                             ; @.str.284
	.asciz	"[touchinject] tap exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.285
l__unnamed_cfstring_.285:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.284
	.quad	31                              ; 0x1f

	.section	__TEXT,__cstring,cstring_literals
l_.str.287:                             ; @.str.287
	.asciz	"move"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.288
l__unnamed_cfstring_.288:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.287
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.290:                             ; @.str.290
	.asciz	"cancel"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.291
l__unnamed_cfstring_.291:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.290
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.292:              ; @OBJC_METH_VAR_NAME_.292
	.asciz	"unsignedLongLongValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.293
_OBJC_SELECTOR_REFERENCES_.293:
	.quad	l_OBJC_METH_VAR_NAME_.292

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.294"
_OBJC_CLASSLIST_REFERENCES_$_.294:
	.quad	_OBJC_CLASS_$_NSCharacterSet

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.295:              ; @OBJC_METH_VAR_NAME_.295
	.asciz	"whitespaceAndNewlineCharacterSet"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.296
_OBJC_SELECTOR_REFERENCES_.296:
	.quad	l_OBJC_METH_VAR_NAME_.295

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.297:              ; @OBJC_METH_VAR_NAME_.297
	.asciz	"stringByTrimmingCharactersInSet:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.298
_OBJC_SELECTOR_REFERENCES_.298:
	.quad	l_OBJC_METH_VAR_NAME_.297

	.section	__TEXT,__cstring,cstring_literals
l_.str.300:                             ; @.str.300
	.asciz	"senderId must be a number or 0x... string"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.301
l__unnamed_cfstring_.301:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.300
	.quad	41                              ; 0x29

	.section	__TEXT,__cstring,cstring_literals
l_.str.303:                             ; @.str.303
	.asciz	"[touchinject] config: senderIdOverride=0x%llx (0 = auto)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.304
l__unnamed_cfstring_.304:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.303
	.quad	56                              ; 0x38

	.section	__TEXT,__cstring,cstring_literals
l_.str.306:                             ; @.str.306
	.asciz	"config exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.307
l__unnamed_cfstring_.307:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.306
	.quad	20                              ; 0x14

.zerofill __DATA,__bss,_gTestShown,1,0  ; @gTestShown
	.section	__TEXT,__cstring,cstring_literals
l_.str.309:                             ; @.str.309
	.asciz	"shown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.310
l__unnamed_cfstring_.310:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.309
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.312:                             ; @.str.312
	.asciz	"test view failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.313
l__unnamed_cfstring_.313:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.312
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.315:                             ; @.str.315
	.asciz	"touchinject_test_view exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.316
l__unnamed_cfstring_.316:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.315
	.quad	35                              ; 0x23

	.section	__TEXT,__cstring,cstring_literals
l_.str.318:                             ; @.str.318
	.asciz	"test view could not be shown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.319
l__unnamed_cfstring_.319:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.318
	.quad	28                              ; 0x1c

	.section	__TEXT,__cstring,cstring_literals
l_.str.321:                             ; @.str.321
	.asciz	"test view is not laid out yet"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.322
l__unnamed_cfstring_.322:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.321
	.quad	29                              ; 0x1d

	.section	__TEXT,__cstring,cstring_literals
l_.str.324:                             ; @.str.324
	.asciz	"beforeTestTaps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.325
l__unnamed_cfstring_.325:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.324
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.327:                             ; @.str.327
	.asciz	"afterTestTaps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.328
l__unnamed_cfstring_.328:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.327
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.330:                             ; @.str.330
	.asciz	"deliveredToTestView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.331
l__unnamed_cfstring_.331:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.330
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.333:                             ; @.str.333
	.asciz	"space"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.334
l__unnamed_cfstring_.334:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.333
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.336:                             ; @.str.336
	.asciz	"testPoint"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.337
l__unnamed_cfstring_.337:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.336
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.339:                             ; @.str.339
	.asciz	"touchinject_test_tap exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.340
l__unnamed_cfstring_.340:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.339
	.quad	34                              ; 0x22

	.section	__TEXT,__cstring,cstring_literals
l_.str.342:                             ; @.str.342
	.asciz	"[touchinject] TouchInject tweak loaded (tweak=TouchInject prefix=[touchinject] defaultSpace=upright defaultApi=auto g_rl_ready=%d)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.343
l__unnamed_cfstring_.343:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.342
	.quad	130                             ; 0x82

	.section	__TEXT,__cstring,cstring_literals
l_.str.344:                             ; @.str.344
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_32_e5_v8?0l" ; @"__block_descriptor_32_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_32_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.344
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___touchinject_ctor_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.346:                             ; @.str.346
	.asciz	"[touchinject] ready: availableApis=%@ installed=%d injected=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.347
l__unnamed_cfstring_.347:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.346
	.quad	62                              ; 0x3e

	.section	__TEXT,__cstring,cstring_literals
l_.str.349:                             ; @.str.349
	.asciz	","

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.350
l__unnamed_cfstring_.350:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.349
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.351:              ; @OBJC_METH_VAR_NAME_.351
	.asciz	"componentsJoinedByString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.352
_OBJC_SELECTOR_REFERENCES_.352:
	.quad	l_OBJC_METH_VAR_NAME_.351

	.section	__TEXT,__cstring,cstring_literals
l_.str.354:                             ; @.str.354
	.asciz	"init: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.355
l__unnamed_cfstring_.355:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.354
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.357:                             ; @.str.357
	.asciz	"[touchinject] initial probe exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.358
l__unnamed_cfstring_.358:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.357
	.quad	41                              ; 0x29

	.section	__TEXT,__cstring,cstring_literals
l_.str.360:                             ; @.str.360
	.asciz	"ctor: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.361
l__unnamed_cfstring_.361:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.360
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.363:                             ; @.str.363
	.asciz	"[touchinject] constructor exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.364
l__unnamed_cfstring_.364:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.363
	.quad	39                              ; 0x27

.zerofill __DATA,__bss,_gTestView,8,3   ; @gTestView
.zerofill __DATA,__bss,_gTestLabel,8,3  ; @gTestLabel
.zerofill __DATA,__bss,_gRetiredProxies,8,3 ; @gRetiredProxies
.zerofill __DATA,__bss,_gSBCache,8,3    ; @gSBCache
.zerofill __DATA,__bss,_gSenderIdSource,8,3 ; @gSenderIdSource
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.365"
_OBJC_CLASSLIST_REFERENCES_$_.365:
	.quad	_OBJC_CLASS_$_NSSet

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.366:              ; @OBJC_METH_VAR_NAME_.366
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.367
_OBJC_SELECTOR_REFERENCES_.367:
	.quad	l_OBJC_METH_VAR_NAME_.366

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.368:              ; @OBJC_METH_VAR_NAME_.368
	.asciz	"locationInView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.369
_OBJC_SELECTOR_REFERENCES_.369:
	.quad	l_OBJC_METH_VAR_NAME_.368

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.370:              ; @OBJC_METH_VAR_NAME_.370
	.asciz	"preciseLocationInView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.371
_OBJC_SELECTOR_REFERENCES_.371:
	.quad	l_OBJC_METH_VAR_NAME_.370

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.373
l_.str.373:
	.short	84                              ; 0x54
	.short	111                             ; 0x6f
	.short	117                             ; 0x75
	.short	99                              ; 0x63
	.short	104                             ; 0x68
	.short	73                              ; 0x49
	.short	110                             ; 0x6e
	.short	106                             ; 0x6a
	.short	101                             ; 0x65
	.short	99                              ; 0x63
	.short	116                             ; 0x74
	.short	32                              ; 0x20
	.short	12486                           ; 0x30c6
	.short	12473                           ; 0x30b9
	.short	12488                           ; 0x30c8
	.short	10                              ; 0xa
	.short	12479                           ; 0x30bf
	.short	12483                           ; 0x30c3
	.short	12503                           ; 0x30d7
	.short	58                              ; 0x3a
	.short	32                              ; 0x20
	.short	37                              ; 0x25
	.short	108                             ; 0x6c
	.short	108                             ; 0x6c
	.short	100                             ; 0x64
	.short	10                              ; 0xa
	.short	40                              ; 0x28
	.short	37                              ; 0x25
	.short	46                              ; 0x2e
	.short	48                              ; 0x30
	.short	102                             ; 0x66
	.short	44                              ; 0x2c
	.short	32                              ; 0x20
	.short	37                              ; 0x25
	.short	46                              ; 0x2e
	.short	48                              ; 0x30
	.short	102                             ; 0x66
	.short	41                              ; 0x29
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.374
l__unnamed_cfstring_.374:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.373
	.quad	38                              ; 0x26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.375:              ; @OBJC_METH_VAR_NAME_.375
	.asciz	"setText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.376
_OBJC_SELECTOR_REFERENCES_.376:
	.quad	l_OBJC_METH_VAR_NAME_.375

.zerofill __DATA,__bss,_gTestWindowSBpid,8,3 ; @gTestWindowSBpid
	.section	__TEXT,__cstring,cstring_literals
l_.str.378:                             ; @.str.378
	.asciz	"[touchinject] SpringBoard changed (pid %llu -> %llu): dropping stale test view references"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.379
l__unnamed_cfstring_.379:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.378
	.quad	89                              ; 0x59

.zerofill __DATA,__bss,_gTestWindowModeKnown,1,0 ; @gTestWindowModeKnown
.zerofill __DATA,__bss,_gTestWindowMode,4,2 ; @gTestWindowMode
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.380"
_OBJC_CLASSLIST_REFERENCES_$_.380:
	.quad	_OBJC_CLASS_$_UIScreen

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.381:              ; @OBJC_METH_VAR_NAME_.381
	.asciz	"mainScreen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.382
_OBJC_SELECTOR_REFERENCES_.382:
	.quad	l_OBJC_METH_VAR_NAME_.381

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.383:              ; @OBJC_METH_VAR_NAME_.383
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.384
_OBJC_SELECTOR_REFERENCES_.384:
	.quad	l_OBJC_METH_VAR_NAME_.383

.zerofill __DATA,__bss,_gHaveRotation,1,0 ; @gHaveRotation
.zerofill __DATA,__bss,_gLastOrientPoll,8,3 ; @gLastOrientPoll
.zerofill __DATA,__bss,_gDetectedRotation,4,2 ; @gDetectedRotation
.zerofill __DATA,__bss,_gOrientNotifStarted,1,0 ; @gOrientNotifStarted
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.385"
_OBJC_CLASSLIST_REFERENCES_$_.385:
	.quad	_OBJC_CLASS_$_UIDevice

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.386:              ; @OBJC_METH_VAR_NAME_.386
	.asciz	"currentDevice"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.387
_OBJC_SELECTOR_REFERENCES_.387:
	.quad	l_OBJC_METH_VAR_NAME_.386

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.388:              ; @OBJC_METH_VAR_NAME_.388
	.asciz	"beginGeneratingDeviceOrientationNotifications"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.389
_OBJC_SELECTOR_REFERENCES_.389:
	.quad	l_OBJC_METH_VAR_NAME_.388

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.390:              ; @OBJC_METH_VAR_NAME_.390
	.asciz	"orientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.391
_OBJC_SELECTOR_REFERENCES_.391:
	.quad	l_OBJC_METH_VAR_NAME_.390

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.392"
_OBJC_CLASSLIST_REFERENCES_$_.392:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.393:              ; @OBJC_METH_VAR_NAME_.393
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.394
_OBJC_SELECTOR_REFERENCES_.394:
	.quad	l_OBJC_METH_VAR_NAME_.393

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.395:              ; @OBJC_METH_VAR_NAME_.395
	.asciz	"statusBarOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.396
_OBJC_SELECTOR_REFERENCES_.396:
	.quad	l_OBJC_METH_VAR_NAME_.395

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.397:              ; @OBJC_METH_VAR_NAME_.397
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.398
_OBJC_SELECTOR_REFERENCES_.398:
	.quad	l_OBJC_METH_VAR_NAME_.397

	.section	__TEXT,__cstring,cstring_literals
l_.str.400:                             ; @.str.400
	.asciz	"FBSOrientationObserver"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.401
l__unnamed_cfstring_.401:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.400
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.402:              ; @OBJC_METH_VAR_NAME_.402
	.asciz	"interfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.403
_OBJC_SELECTOR_REFERENCES_.403:
	.quad	l_OBJC_METH_VAR_NAME_.402

	.section	__TEXT,__cstring,cstring_literals
l_.str.405:                             ; @.str.405
	.asciz	"last"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.406
l__unnamed_cfstring_.406:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.405
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.408:                             ; @.str.408
	.asciz	"windowSceneManager"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.409
l__unnamed_cfstring_.409:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.408
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.410:              ; @OBJC_METH_VAR_NAME_.410
	.asciz	"performSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.411
_OBJC_SELECTOR_REFERENCES_.411:
	.quad	l_OBJC_METH_VAR_NAME_.410

	.section	__TEXT,__cstring,cstring_literals
l_.str.413:                             ; @.str.413
	.asciz	"activeDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.414
l__unnamed_cfstring_.414:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.413
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.416:                             ; @.str.416
	.asciz	"embeddedDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.417
l__unnamed_cfstring_.417:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.416
	.quad	26                              ; 0x1a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.418
__unnamed_array_storage.418:
	.quad	l__unnamed_cfstring_.414
	.quad	l__unnamed_cfstring_.417

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.418

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.419"
_OBJC_CLASSLIST_REFERENCES_$_.419:
	.quad	_OBJC_CLASS_$_UIWindowScene

	.section	__TEXT,__cstring,cstring_literals
l_.str.421:                             ; @.str.421
	.asciz	"SBWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.422
l__unnamed_cfstring_.422:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.421
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.423:              ; @OBJC_METH_VAR_NAME_.423
	.asciz	"connectedScenes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.424
_OBJC_SELECTOR_REFERENCES_.424:
	.quad	l_OBJC_METH_VAR_NAME_.423

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.425:              ; @OBJC_METH_VAR_NAME_.425
	.asciz	"activationState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.426
_OBJC_SELECTOR_REFERENCES_.426:
	.quad	l_OBJC_METH_VAR_NAME_.425

	.section	__TEXT,__cstring,cstring_literals
l_.str.428:                             ; @.str.428
	.asciz	"[touchinject] test window coordinate space: %s bounds=%.0fx%.0f (natural=%.0fx%.0f)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.429
l__unnamed_cfstring_.429:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.428
	.quad	83                              ; 0x53

	.section	__TEXT,__cstring,cstring_literals
l_.str.430:                             ; @.str.430
	.asciz	"rotated"

l_.str.431:                             ; @.str.431
	.asciz	"natural"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.432:              ; @OBJC_METH_VAR_NAME_.432
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.433
_OBJC_SELECTOR_REFERENCES_.433:
	.quad	l_OBJC_METH_VAR_NAME_.432

	.section	__TEXT,__cstring,cstring_literals
l_.str.435:                             ; @.str.435
	.asciz	"test view layout: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.436
l__unnamed_cfstring_.436:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.435
	.quad	20                              ; 0x14

.zerofill __DATA,__bss,_gProbeSBpid,8,3 ; @gProbeSBpid
	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.438
__unnamed_array_storage.438:
	.quad	l__unnamed_cfstring_.20
	.quad	l__unnamed_cfstring_.23
	.quad	l__unnamed_cfstring_.14
	.quad	l__unnamed_cfstring_.11

	.p2align	3, 0x0                          ; @_unnamed_array_storage.439
__unnamed_array_storage.439:
	.quad	___NSDictionary0__struct
	.quad	___NSArray0__struct
	.quad	l__unnamed_cfstring_.17
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.440
l__unnamed_nsdictionary_.440:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	4                               ; 0x4
	.quad	__unnamed_array_storage.438
	.quad	__unnamed_array_storage.439

	.section	__TEXT,__cstring,cstring_literals
l_.str.442:                             ; @.str.442
	.asciz	"IOHIDEventCreateDigitizerEvent"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.443
l__unnamed_cfstring_.443:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.442
	.quad	30                              ; 0x1e

.zerofill __DATA,__bss,_gLocalHID,256,3 ; @gLocalHID
	.section	__TEXT,__cstring,cstring_literals
l_.str.445:                             ; @.str.445
	.asciz	"IOHIDEventCreateDigitizerFingerEvent"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.446
l__unnamed_cfstring_.446:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.445
	.quad	36                              ; 0x24

	.section	__TEXT,__cstring,cstring_literals
l_.str.448:                             ; @.str.448
	.asciz	"IOHIDEventSetIntegerValue"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.449
l__unnamed_cfstring_.449:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.448
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.451:                             ; @.str.451
	.asciz	"IOHIDEventSetFloatValue"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.452
l__unnamed_cfstring_.452:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.451
	.quad	23                              ; 0x17

	.section	__TEXT,__cstring,cstring_literals
l_.str.454:                             ; @.str.454
	.asciz	"IOHIDEventAppendEvent"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.455
l__unnamed_cfstring_.455:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.454
	.quad	21                              ; 0x15

	.section	__TEXT,__cstring,cstring_literals
l_.str.457:                             ; @.str.457
	.asciz	"IOHIDEventCreateData"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.458
l__unnamed_cfstring_.458:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.457
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.459:                             ; @.str.459
	.asciz	"IOHIDEventSystemClientCreate"

l_.str.460:                             ; @.str.460
	.asciz	"IOHIDEventSystemClientDispatchEvent"

l_.str.461:                             ; @.str.461
	.asciz	"IOHIDEventCreateWithBytes"

l_.str.462:                             ; @.str.462
	.asciz	"IOHIDEventSetSenderID"

l_.str.463:                             ; @.str.463
	.asciz	"IOHIDEventCreateDigitizerEvent"

l_.str.464:                             ; @.str.464
	.asciz	"IOHIDEventCreateDigitizerFingerEvent"

l_.str.465:                             ; @.str.465
	.asciz	"IOHIDEventSetIntegerValue"

l_.str.466:                             ; @.str.466
	.asciz	"IOHIDEventSetFloatValue"

l_.str.467:                             ; @.str.467
	.asciz	"IOHIDEventAppendEvent"

l_.str.468:                             ; @.str.468
	.asciz	"IOServiceMatching"

l_.str.469:                             ; @.str.469
	.asciz	"IOServiceGetMatchingService"

l_.str.470:                             ; @.str.470
	.asciz	"IORegistryEntryGetRegistryEntryID"

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__const.ti_probe_capabilities.sbNames
l___const.ti_probe_capabilities.sbNames:
	.quad	l_.str.459
	.quad	l_.str.460
	.quad	l_.str.461
	.quad	l_.str.462
	.quad	l_.str.463
	.quad	l_.str.464
	.quad	l_.str.465
	.quad	l_.str.466
	.quad	l_.str.467
	.quad	l_.str.468
	.quad	l_.str.469
	.quad	l_.str.470

	.section	__TEXT,__cstring,cstring_literals
l_.str.471:                             ; @.str.471
	.asciz	"CFRelease"

l_.str.473:                             ; @.str.473
	.asciz	"CFRelease"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.474
l__unnamed_cfstring_.474:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.473
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.475:                             ; @.str.475
	.asciz	"BKSHIDEventSendToFocusedProcess"

l_.str.476:                             ; @.str.476
	.asciz	"BKSHIDEventSetDigitizerInfo"

l_.str.477:                             ; @.str.477
	.asciz	"BKSHIDEventSetSimpleDeliveryInfo"

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__const.ti_probe_capabilities.bksNames
l___const.ti_probe_capabilities.bksNames:
	.quad	l_.str.475
	.quad	l_.str.476
	.quad	l_.str.477

	.section	__TEXT,__cstring,cstring_literals
l_.str.479:                             ; @.str.479
	.asciz	"UIApplication.sharedApplication"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.480
l__unnamed_cfstring_.480:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.479
	.quad	31                              ; 0x1f

	.section	__TEXT,__cstring,cstring_literals
l_.str.481:                             ; @.str.481
	.asciz	"UIApplication"

l_.str.482:                             ; @.str.482
	.asciz	"sharedApplication"

l_.str.484:                             ; @.str.484
	.asciz	"UIApplication._enqueueHIDEvent:"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.485
l__unnamed_cfstring_.485:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.484
	.quad	31                              ; 0x1f

	.section	__TEXT,__cstring,cstring_literals
l_.str.486:                             ; @.str.486
	.asciz	"_enqueueHIDEvent:"

l_.str.488:                             ; @.str.488
	.asciz	"UIApplication._handleEventQueue:"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.489
l__unnamed_cfstring_.489:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.488
	.quad	32                              ; 0x20

	.section	__TEXT,__cstring,cstring_literals
l_.str.490:                             ; @.str.490
	.asciz	"_handleEventQueue:"

l_.str.492:                             ; @.str.492
	.asciz	"UIApplication.sendEvent:"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.493
l__unnamed_cfstring_.493:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.492
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.494:                             ; @.str.494
	.asciz	"sendEvent:"

l_.str.496:                             ; @.str.496
	.asciz	"UIApplication"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.497
l__unnamed_cfstring_.497:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.496
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.499:                             ; @.str.499
	.asciz	"UIWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.500
l__unnamed_cfstring_.500:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.499
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.501:                             ; @.str.501
	.asciz	"UIWindow"

l_.str.503:                             ; @.str.503
	.asciz	"UITouch"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.504
l__unnamed_cfstring_.504:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.503
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.505:                             ; @.str.505
	.asciz	"UITouch"

l_.str.507:                             ; @.str.507
	.asciz	"UIEvent"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.508
l__unnamed_cfstring_.508:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.507
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.509:                             ; @.str.509
	.asciz	"UIEvent"

l_.str.511:                             ; @.str.511
	.asciz	"IOHIDEventSystemClientCreate"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.512
l__unnamed_cfstring_.512:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.511
	.quad	28                              ; 0x1c

	.section	__TEXT,__cstring,cstring_literals
l_.str.514:                             ; @.str.514
	.asciz	"IOHIDEventSystemClientDispatchEvent"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.515
l__unnamed_cfstring_.515:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.514
	.quad	35                              ; 0x23

	.section	__TEXT,__cstring,cstring_literals
l_.str.517:                             ; @.str.517
	.asciz	"IOHIDEventCreateWithBytes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.518
l__unnamed_cfstring_.518:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.517
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.520:                             ; @.str.520
	.asciz	"IOHIDEventSetSenderID"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.521
l__unnamed_cfstring_.521:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.520
	.quad	21                              ; 0x15

	.section	__TEXT,__cstring,cstring_literals
l_.str.523:                             ; @.str.523
	.asciz	"BKSHIDEventSendToFocusedProcess"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.524
l__unnamed_cfstring_.524:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.523
	.quad	31                              ; 0x1f

	.section	__TEXT,__cstring,cstring_literals
l_.str.526:                             ; @.str.526
	.asciz	"local"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.527
l__unnamed_cfstring_.527:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.526
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.529:                             ; @.str.529
	.asciz	"path"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.530
l__unnamed_cfstring_.530:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.529
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.532:                             ; @.str.532
	.asciz	"handle"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.533
l__unnamed_cfstring_.533:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.532
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.535:                             ; @.str.535
	.asciz	"symbols"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.536
l__unnamed_cfstring_.536:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.535
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.538:                             ; @.str.538
	.asciz	"springboard"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.539
l__unnamed_cfstring_.539:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.538
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.541:                             ; @.str.541
	.asciz	"selectors"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.542
l__unnamed_cfstring_.542:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.541
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.544:                             ; @.str.544
	.asciz	"classes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.545
l__unnamed_cfstring_.545:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.544
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.547:                             ; @.str.547
	.asciz	"bksSymbols"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.548
l__unnamed_cfstring_.548:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.547
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.550:                             ; @.str.550
	.asciz	"notes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.551
l__unnamed_cfstring_.551:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.550
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.553:                             ; @.str.553
	.asciz	"ptfake"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.554
l__unnamed_cfstring_.554:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.553
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.556:                             ; @.str.556
	.asciz	"UITouch fabrication (PTFakeTouch style) is not implemented: it needs private UIKit internals and was judged too risky for iOS 27; the SpringBoard UIApplication HID enqueue path is probed instead (UIApplication._enqueueHIDEvent:)."

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.557
l__unnamed_cfstring_.557:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.556
	.quad	229                             ; 0xe5

	.section	__TEXT,__cstring,cstring_literals
l_.str.559:                             ; @.str.559
	.asciz	"bks"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.560
l__unnamed_cfstring_.560:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.559
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.562:                             ; @.str.562
	.asciz	"bks_send only calls BKSHIDEventSendToFocusedProcess(event); BKSHIDEventSetDigitizerInfo / context binding is not applied."

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.563
l__unnamed_cfstring_.563:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.562
	.quad	121                             ; 0x79

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.565
__unnamed_array_storage.565:
	.quad	l__unnamed_cfstring_.560
	.quad	l__unnamed_cfstring_.554

	.p2align	3, 0x0                          ; @_unnamed_array_storage.566
__unnamed_array_storage.566:
	.quad	l__unnamed_cfstring_.563
	.quad	l__unnamed_cfstring_.557

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.567
l__unnamed_nsdictionary_.567:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.565
	.quad	__unnamed_array_storage.566

	.section	__TEXT,__cstring,cstring_literals
l_.str.569:                             ; @.str.569
	.asciz	"probe: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.570
l__unnamed_cfstring_.570:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.569
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.571:                             ; @.str.571
	.asciz	"/System/Library/Frameworks/IOKit.framework/IOKit"

l_.str.572:                             ; @.str.572
	.asciz	"/System/Library/PrivateFrameworks/IOKit.framework/IOKit"

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__const.ti_load_local_hid.paths
l___const.ti_load_local_hid.paths:
	.quad	l_.str.571
	.quad	l_.str.572

	.section	__TEXT,__cstring,cstring_literals
l_.str.573:                             ; @.str.573
	.asciz	"IOHIDEventCreateData"

l_.str.574:                             ; @.str.574
	.asciz	"(RTLD_DEFAULT)"

l_.str.576:                             ; @.str.576
	.asciz	"[touchinject] local IOKit: path=%s handle=%d ok=%d create=%d finger=%d setInt=%d setFloat=%d append=%d data=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.577
l__unnamed_cfstring_.577:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.576
	.quad	110                             ; 0x6e

	.section	__TEXT,__cstring,cstring_literals
l_.str.579:                             ; @.str.579
	.asciz	"sym:%d:%s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.580
l__unnamed_cfstring_.580:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.579
	.quad	9                               ; 0x9

.zerofill __DATA,__bss,_gSBHandleIOKit,8,3 ; @gSBHandleIOKit
	.section	__TEXT,__cstring,cstring_literals
l_.str.581:                             ; @.str.581
	.asciz	"dlopen"

l_.str.583:                             ; @.str.583
	.asciz	"[touchinject] SpringBoard dlopen IOKit handle=0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.584
l__unnamed_cfstring_.584:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.583
	.quad	52                              ; 0x34

	.section	__TEXT,__cstring,cstring_literals
l_.str.585:                             ; @.str.585
	.asciz	"dlsym"

.zerofill __DATA,__bss,_gSBHandleBKS,8,3 ; @gSBHandleBKS
l_.str.586:                             ; @.str.586
	.asciz	"/System/Library/PrivateFrameworks/BackBoardServices.framework/BackBoardServices"

l_.str.588:                             ; @.str.588
	.asciz	"[touchinject] SpringBoard dlopen BackBoardServices handle=0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.589
l__unnamed_cfstring_.589:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.588
	.quad	64                              ; 0x40

.zerofill __DATA,__bss,_gSBDefaultTried,1,0 ; @gSBDefaultTried
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.590:              ; @OBJC_METH_VAR_NAME_.590
	.asciz	"numberWithUnsignedLongLong:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.591
_OBJC_SELECTOR_REFERENCES_.591:
	.quad	l_OBJC_METH_VAR_NAME_.590

	.section	__TEXT,__cstring,cstring_literals
l_.str.592:                             ; @.str.592
	.asciz	"object_getClass"

l_.str.593:                             ; @.str.593
	.asciz	"class_respondsToSelector"

.zerofill __DATA,__bss,_gSenderId,8,3   ; @gSenderId
.zerofill __DATA,__bss,_gSenderIdPid,8,3 ; @gSenderIdPid
l_.str.595:                             ; @.str.595
	.asciz	"cached"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.596
l__unnamed_cfstring_.596:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.595
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.597:                             ; @.str.597
	.asciz	"IOObjectRelease"

l_.str.598:                             ; @.str.598
	.asciz	"AppleMultitouchDevice"

l_.str.600:                             ; @.str.600
	.asciz	"ioregistry:AppleMultitouchDevice"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.601
l__unnamed_cfstring_.601:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.600
	.quad	32                              ; 0x20

	.section	__TEXT,__cstring,cstring_literals
l_.str.603:                             ; @.str.603
	.asciz	"fallback:0x8000000817319372"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.604
l__unnamed_cfstring_.604:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.603
	.quad	27                              ; 0x1b

	.section	__TEXT,__cstring,cstring_literals
l_.str.606:                             ; @.str.606
	.asciz	"[touchinject] senderId resolved: 0x%llx source=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.607
l__unnamed_cfstring_.607:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.606
	.quad	49                              ; 0x31

	.section	__TEXT,__cstring,cstring_literals
l_.str.609:                             ; @.str.609
	.asciz	"?"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.610
l__unnamed_cfstring_.610:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.609
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.612:                             ; @.str.612
	.asciz	"exists"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.613
l__unnamed_cfstring_.613:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.612
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.615:                             ; @.str.615
	.asciz	"TouchInjectTestWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.616
l__unnamed_cfstring_.616:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.615
	.quad	21                              ; 0x15

	.section	__TEXT,__cstring,cstring_literals
l_.str.618:                             ; @.str.618
	.asciz	"windowClass"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.619
l__unnamed_cfstring_.619:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.618
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.621:                             ; @.str.621
	.asciz	"TouchInjectTestView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.622
l__unnamed_cfstring_.622:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.621
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.624:                             ; @.str.624
	.asciz	"viewClass"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.625
l__unnamed_cfstring_.625:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.624
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.627:                             ; @.str.627
	.asciz	"level"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.628
l__unnamed_cfstring_.628:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.627
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.630:                             ; @.str.630
	.asciz	"touchesBegan"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.631
l__unnamed_cfstring_.631:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.630
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.633:                             ; @.str.633
	.asciz	"touchesMoved"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.634
l__unnamed_cfstring_.634:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.633
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.636:                             ; @.str.636
	.asciz	"touchesEnded"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.637
l__unnamed_cfstring_.637:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.636
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.639:                             ; @.str.639
	.asciz	"touchesCancelled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.640
l__unnamed_cfstring_.640:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.639
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.642:                             ; @.str.642
	.asciz	"rectValid"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.643
l__unnamed_cfstring_.643:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.642
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.645:                             ; @.str.645
	.asciz	"x"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.646
l__unnamed_cfstring_.646:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.645
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.648:                             ; @.str.648
	.asciz	"y"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.649
l__unnamed_cfstring_.649:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.648
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.651:                             ; @.str.651
	.asciz	"width"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.652
l__unnamed_cfstring_.652:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.651
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.654:                             ; @.str.654
	.asciz	"height"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.655
l__unnamed_cfstring_.655:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.654
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.657:                             ; @.str.657
	.asciz	"frameUpright"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.658
l__unnamed_cfstring_.658:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.657
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.660:                             ; @.str.660
	.asciz	"centerUpright"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.661
l__unnamed_cfstring_.661:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.660
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.663:                             ; @.str.663
	.asciz	"rectNatural"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.664
l__unnamed_cfstring_.664:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.663
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.666:                             ; @.str.666
	.asciz	"centerNatural"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.667
l__unnamed_cfstring_.667:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.666
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.669:                             ; @.str.669
	.asciz	"rotated"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.670
l__unnamed_cfstring_.670:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.669
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.672:                             ; @.str.672
	.asciz	"natural"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.673
l__unnamed_cfstring_.673:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.672
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.675:                             ; @.str.675
	.asciz	"windowMode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.676
l__unnamed_cfstring_.676:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.675
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.678:                             ; @.str.678
	.asciz	"windowWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.679
l__unnamed_cfstring_.679:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.678
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.681:                             ; @.str.681
	.asciz	"windowHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.682
l__unnamed_cfstring_.682:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.681
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.684:                             ; @.str.684
	.asciz	"naturalX"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.685
l__unnamed_cfstring_.685:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.684
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.687:                             ; @.str.687
	.asciz	"naturalY"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.688
l__unnamed_cfstring_.688:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.687
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.690:                             ; @.str.690
	.asciz	"windowX"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.691
l__unnamed_cfstring_.691:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.690
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.693:                             ; @.str.693
	.asciz	"windowY"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.694
l__unnamed_cfstring_.694:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.693
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.696:                             ; @.str.696
	.asciz	"phase"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.697
l__unnamed_cfstring_.697:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.696
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.699:                             ; @.str.699
	.asciz	"lastPoint"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.700
l__unnamed_cfstring_.700:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.699
	.quad	9                               ; 0x9

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.701:              ; @OBJC_METH_VAR_NAME_.701
	.asciz	"lowercaseString"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.702
_OBJC_SELECTOR_REFERENCES_.702:
	.quad	l_OBJC_METH_VAR_NAME_.701

	.section	__TEXT,__cstring,cstring_literals
l_.str.704:                             ; @.str.704
	.asciz	"input"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.705
l__unnamed_cfstring_.705:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.704
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.707:                             ; @.str.707
	.asciz	"finger id must be 0..%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.708
l__unnamed_cfstring_.708:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.707
	.quad	23                              ; 0x17

	.section	__TEXT,__cstring,cstring_literals
l_.str.710:                             ; @.str.710
	.asciz	"unknown space: %@ (use upright, natural or normalized)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.711
l__unnamed_cfstring_.711:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.710
	.quad	54                              ; 0x36

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.712:              ; @OBJC_METH_VAR_NAME_.712
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.713
_OBJC_SELECTOR_REFERENCES_.713:
	.quad	l_OBJC_METH_VAR_NAME_.712

	.section	__TEXT,__cstring,cstring_literals
l_.str.715:                             ; @.str.715
	.asciz	"unknown api: %@ (use auto, iohid_local, iohid_sb, sb_enqueue, bks_send)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.716
l__unnamed_cfstring_.716:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.715
	.quad	71                              ; 0x47

	.section	__TEXT,__cstring,cstring_literals
l_.str.718:                             ; @.str.718
	.asciz	"not injected: bridge is not ready"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.719
l__unnamed_cfstring_.719:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.718
	.quad	33                              ; 0x21

	.section	__TEXT,__cstring,cstring_literals
l_.str.721:                             ; @.str.721
	.asciz	"coordinate error: %s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.722
l__unnamed_cfstring_.722:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.721
	.quad	20                              ; 0x14

	.section	__TEXT,__literal16,16byte_literals
	.p2align	2, 0x0                          ; @__const.ti_phase_impl.order
l___const.ti_phase_impl.order:
	.long	0                               ; 0x0
	.long	1                               ; 0x1
	.long	2                               ; 0x2
	.long	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.724:                             ; @.str.724
	.asciz	"exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.725
l__unnamed_cfstring_.725:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.724
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.727:                             ; @.str.727
	.asciz	"failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.728
l__unnamed_cfstring_.728:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.727
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.730:                             ; @.str.730
	.asciz	"injection failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.731
l__unnamed_cfstring_.731:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.730
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.733:                             ; @.str.733
	.asciz	"%@: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.734
l__unnamed_cfstring_.734:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.733
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.736:                             ; @.str.736
	.asciz	"all injection APIs failed (%@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.737
l__unnamed_cfstring_.737:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.736
	.quad	30                              ; 0x1e

	.section	__TEXT,__cstring,cstring_literals
l_.str.739:                             ; @.str.739
	.asciz	"; "

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.740
l__unnamed_cfstring_.740:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.739
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.742:                             ; @.str.742
	.asciz	"[touchinject] %s failed at (%.1f,%.1f) space=%@ rot=%d raw=(%.4f,%.4f): %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.743
l__unnamed_cfstring_.743:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.742
	.quad	74                              ; 0x4a

	.section	__TEXT,__cstring,cstring_literals
l_.str.745:                             ; @.str.745
	.asciz	"[touchinject] %s sent api=%s finger=%d space=%@ raw=(%.4f,%.4f) natural=(%.1f,%.1f) upright=(%.1f,%.1f) rot=%d sender=0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.746
l__unnamed_cfstring_.746:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.745
	.quad	124                             ; 0x7c

	.section	__TEXT,__cstring,cstring_literals
l_.str.748:                             ; @.str.748
	.asciz	"requestedApi"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.749
l__unnamed_cfstring_.749:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.748
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.751:                             ; @.str.751
	.asciz	"fingerId"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.752
l__unnamed_cfstring_.752:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.751
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.754:                             ; @.str.754
	.asciz	"fingerIndex"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.755
l__unnamed_cfstring_.755:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.754
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.757:                             ; @.str.757
	.asciz	"identity"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.758
l__unnamed_cfstring_.758:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.757
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.760:                             ; @.str.760
	.asciz	"touchinject exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.761
l__unnamed_cfstring_.761:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.760
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.763:                             ; @.str.763
	.asciz	"[touchinject] exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.764
l__unnamed_cfstring_.764:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.763
	.quad	27                              ; 0x1b

	.section	__TEXT,__cstring,cstring_literals
l_.str.766:                             ; @.str.766
	.asciz	"rawX"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.767
l__unnamed_cfstring_.767:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.766
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.769:                             ; @.str.769
	.asciz	"rawY"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.770
l__unnamed_cfstring_.770:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.769
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.772:                             ; @.str.772
	.asciz	"unit"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.773
l__unnamed_cfstring_.773:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.772
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.775:                             ; @.str.775
	.asciz	"normalized"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.776
l__unnamed_cfstring_.776:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.775
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.778:                             ; @.str.778
	.asciz	"unknown api"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.779
l__unnamed_cfstring_.779:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.778
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.781:                             ; @.str.781
	.asciz	"local IOKit symbols unavailable (IOHIDEventCreateDigitizerEvent / FingerEvent / CreateData)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.782
l__unnamed_cfstring_.782:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.781
	.quad	91                              ; 0x5b

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.783:              ; @OBJC_METH_VAR_NAME_.783
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.784
_OBJC_SELECTOR_REFERENCES_.784:
	.quad	l_OBJC_METH_VAR_NAME_.783

	.section	__TEXT,__cstring,cstring_literals
l_.str.786:                             ; @.str.786
	.asciz	"SpringBoard "

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.787
l__unnamed_cfstring_.787:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.786
	.quad	12                              ; 0xc

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.788:              ; @OBJC_METH_VAR_NAME_.788
	.asciz	"stringByAppendingString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.789
_OBJC_SELECTOR_REFERENCES_.789:
	.quad	l_OBJC_METH_VAR_NAME_.788

	.section	__TEXT,__cstring,cstring_literals
l_.str.791:                             ; @.str.791
	.asciz	"IOHIDEventSystemClientCreate returned NULL in SpringBoard"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.792
l__unnamed_cfstring_.792:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.791
	.quad	57                              ; 0x39

	.section	__TEXT,__cstring,cstring_literals
l_.str.794:                             ; @.str.794
	.asciz	"local event build failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.795
l__unnamed_cfstring_.795:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.794
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.797:                             ; @.str.797
	.asciz	"serialized event has invalid size %ld"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.798
l__unnamed_cfstring_.798:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.797
	.quad	37                              ; 0x25

	.section	__TEXT,__cstring,cstring_literals
l_.str.800:                             ; @.str.800
	.asciz	"rl_scratch failed for the serialized event"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.801
l__unnamed_cfstring_.801:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.800
	.quad	42                              ; 0x2a

	.section	__TEXT,__cstring,cstring_literals
l_.str.803:                             ; @.str.803
	.asciz	"IOHIDEventCreateWithBytes returned NULL in SpringBoard"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.804
l__unnamed_cfstring_.804:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.803
	.quad	54                              ; 0x36

	.section	__TEXT,__cstring,cstring_literals
l_.str.806:                             ; @.str.806
	.asciz	"IOHIDEventSetSenderID call failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.807
l__unnamed_cfstring_.807:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.806
	.quad	33                              ; 0x21

	.section	__TEXT,__cstring,cstring_literals
l_.str.809:                             ; @.str.809
	.asciz	"IOHIDEventSystemClientDispatchEvent call failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.810
l__unnamed_cfstring_.810:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.809
	.quad	47                              ; 0x2f

	.section	__TEXT,__cstring,cstring_literals
l_.str.812:                             ; @.str.812
	.asciz	"missing symbol(s): %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.813
l__unnamed_cfstring_.813:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.812
	.quad	21                              ; 0x15

	.section	__TEXT,__cstring,cstring_literals
l_.str.815:                             ; @.str.815
	.asciz	", "

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.816
l__unnamed_cfstring_.816:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.815
	.quad	2                               ; 0x2

.zerofill __DATA,__bss,_gSBClient,8,3   ; @gSBClient
.zerofill __DATA,__bss,_gSBClientPid,8,3 ; @gSBClientPid
	.section	__TEXT,__cstring,cstring_literals
l_.str.818:                             ; @.str.818
	.asciz	"local IOKit symbols unavailable"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.819
l__unnamed_cfstring_.819:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.818
	.quad	31                              ; 0x1f

	.section	__TEXT,__cstring,cstring_literals
l_.str.821:                             ; @.str.821
	.asciz	"IOHIDEventCreateDigitizerEvent returned NULL"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.822
l__unnamed_cfstring_.822:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.821
	.quad	44                              ; 0x2c

	.section	__TEXT,__cstring,cstring_literals
l_.str.824:                             ; @.str.824
	.asciz	"IOHIDEventCreateDigitizerFingerEvent returned NULL"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.825
l__unnamed_cfstring_.825:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.824
	.quad	50                              ; 0x32

	.section	__TEXT,__cstring,cstring_literals
l_.str.827:                             ; @.str.827
	.asciz	"IOHIDEventCreateData returned no bytes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.828
l__unnamed_cfstring_.828:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.827
	.quad	38                              ; 0x26

	.section	__TEXT,__cstring,cstring_literals
l_.str.830:                             ; @.str.830
	.asciz	"local build exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.831
l__unnamed_cfstring_.831:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.830
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.833:                             ; @.str.833
	.asciz	"SpringBoard IOHIDEventSystemClientDispatchEvent not found"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.834
l__unnamed_cfstring_.834:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.833
	.quad	57                              ; 0x39

	.section	__TEXT,__cstring,cstring_literals
l_.str.836:                             ; @.str.836
	.asciz	"SpringBoard event build failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.837
l__unnamed_cfstring_.837:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.836
	.quad	30                              ; 0x1e

	.section	__TEXT,__cstring,cstring_literals
l_.str.839:                             ; @.str.839
	.asciz	"IOHIDEventCreateDigitizerEvent returned NULL in SpringBoard"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.840
l__unnamed_cfstring_.840:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.839
	.quad	59                              ; 0x3b

	.section	__TEXT,__cstring,cstring_literals
l_.str.842:                             ; @.str.842
	.asciz	"IOHIDEventCreateDigitizerFingerEvent returned NULL in SpringBoard"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.843
l__unnamed_cfstring_.843:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.842
	.quad	65                              ; 0x41

	.section	__TEXT,__cstring,cstring_literals
l_.str.845:                             ; @.str.845
	.asciz	"IOHIDEventAppendEvent call failed in SpringBoard"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.846
l__unnamed_cfstring_.846:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.845
	.quad	48                              ; 0x30

	.section	__TEXT,__cstring,cstring_literals
l_.str.848:                             ; @.str.848
	.asciz	"UIApplication -_enqueueHIDEvent: is not available in SpringBoard"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.849
l__unnamed_cfstring_.849:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.848
	.quad	64                              ; 0x40

	.section	__TEXT,__cstring,cstring_literals
l_.str.851:                             ; @.str.851
	.asciz	"UIApplication sharedApplication returned nil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.852
l__unnamed_cfstring_.852:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.851
	.quad	44                              ; 0x2c

	.section	__TEXT,__cstring,cstring_literals
l_.str.853:                             ; @.str.853
	.asciz	"respondsToSelector:"

l_.str.855:                             ; @.str.855
	.asciz	"SpringBoard UIApplication does not respond to _enqueueHIDEvent:"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.856
l__unnamed_cfstring_.856:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.855
	.quad	63                              ; 0x3f

	.section	__TEXT,__cstring,cstring_literals
l_.str.858:                             ; @.str.858
	.asciz	"_enqueueHIDEvent: exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.859
l__unnamed_cfstring_.859:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.858
	.quad	31                              ; 0x1f

	.section	__TEXT,__cstring,cstring_literals
l_.str.861:                             ; @.str.861
	.asciz	"sb_enqueue exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.862
l__unnamed_cfstring_.862:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.861
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.864:                             ; @.str.864
	.asciz	"BKSHIDEventSendToFocusedProcess not found in SpringBoard BackBoardServices"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.865
l__unnamed_cfstring_.865:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.864
	.quad	74                              ; 0x4a

	.section	__TEXT,__cstring,cstring_literals
l_.str.867:                             ; @.str.867
	.asciz	"BKSHIDEventSendToFocusedProcess call failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.868
l__unnamed_cfstring_.868:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.867
	.quad	43                              ; 0x2b

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.869:              ; @OBJC_METH_VAR_NAME_.869
	.asciz	"copy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.870
_OBJC_SELECTOR_REFERENCES_.870:
	.quad	l_OBJC_METH_VAR_NAME_.869

	.section	__TEXT,__cstring,cstring_literals
l_.str.872:                             ; @.str.872
	.asciz	"TouchInject tweak is not loaded"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.873
l__unnamed_cfstring_.873:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.872
	.quad	31                              ; 0x1f

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.874:              ; @OBJC_METH_VAR_NAME_.874
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.875
_OBJC_SELECTOR_REFERENCES_.875:
	.quad	l_OBJC_METH_VAR_NAME_.874

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.877
l_.str.877:
	.short	84                              ; 0x54
	.short	111                             ; 0x6f
	.short	117                             ; 0x75
	.short	99                              ; 0x63
	.short	104                             ; 0x68
	.short	73                              ; 0x49
	.short	110                             ; 0x6e
	.short	106                             ; 0x6a
	.short	101                             ; 0x65
	.short	99                              ; 0x63
	.short	116                             ; 0x74
	.short	32                              ; 0x20
	.short	12486                           ; 0x30c6
	.short	12473                           ; 0x30b9
	.short	12488                           ; 0x30c8
	.short	10                              ; 0xa
	.short	12479                           ; 0x30bf
	.short	12483                           ; 0x30c3
	.short	12503                           ; 0x30d7
	.short	58                              ; 0x3a
	.short	32                              ; 0x20
	.short	37                              ; 0x25
	.short	108                             ; 0x6c
	.short	108                             ; 0x6c
	.short	100                             ; 0x64
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.878
l__unnamed_cfstring_.878:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.877
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.880:                             ; @.str.880
	.asciz	"[touchinject] test view shown: level=%.0f frameUpright=%.0fx%.0f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.881
l__unnamed_cfstring_.881:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.880
	.quad	64                              ; 0x40

	.section	__TEXT,__cstring,cstring_literals
l_.str.883:                             ; @.str.883
	.asciz	"test view show: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.884
l__unnamed_cfstring_.884:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.883
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.886:                             ; @.str.886
	.asciz	"[touchinject] test view hidden"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.887
l__unnamed_cfstring_.887:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.886
	.quad	30                              ; 0x1e

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.888"
_OBJC_CLASSLIST_REFERENCES_$_.888:
	.quad	_OBJC_CLASS_$_TouchInjectTestWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.889:              ; @OBJC_METH_VAR_NAME_.889
	.asciz	"initWithWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.890
_OBJC_SELECTOR_REFERENCES_.890:
	.quad	l_OBJC_METH_VAR_NAME_.889

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.891:              ; @OBJC_METH_VAR_NAME_.891
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.892
_OBJC_SELECTOR_REFERENCES_.892:
	.quad	l_OBJC_METH_VAR_NAME_.891

	.section	__TEXT,__cstring,cstring_literals
l_.str.894:                             ; @.str.894
	.asciz	"TouchInjectTestWindow could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.895
l__unnamed_cfstring_.895:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.894
	.quad	42                              ; 0x2a

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.896"
_OBJC_CLASSLIST_REFERENCES_$_.896:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.897:              ; @OBJC_METH_VAR_NAME_.897
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.898
_OBJC_SELECTOR_REFERENCES_.898:
	.quad	l_OBJC_METH_VAR_NAME_.897

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.899:              ; @OBJC_METH_VAR_NAME_.899
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.900
_OBJC_SELECTOR_REFERENCES_.900:
	.quad	l_OBJC_METH_VAR_NAME_.899

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.901:              ; @OBJC_METH_VAR_NAME_.901
	.asciz	"setOpaque:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.902
_OBJC_SELECTOR_REFERENCES_.902:
	.quad	l_OBJC_METH_VAR_NAME_.901

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.903:              ; @OBJC_METH_VAR_NAME_.903
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.904
_OBJC_SELECTOR_REFERENCES_.904:
	.quad	l_OBJC_METH_VAR_NAME_.903

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.905:              ; @OBJC_METH_VAR_NAME_.905
	.asciz	"setUserInteractionEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.906
_OBJC_SELECTOR_REFERENCES_.906:
	.quad	l_OBJC_METH_VAR_NAME_.905

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.907"
_OBJC_CLASSLIST_REFERENCES_$_.907:
	.quad	_OBJC_CLASS_$_TouchInjectTestView

	.section	__TEXT,__cstring,cstring_literals
l_.str.909:                             ; @.str.909
	.asciz	"TouchInjectTestView could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.910
l__unnamed_cfstring_.910:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.909
	.quad	40                              ; 0x28

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.911:              ; @OBJC_METH_VAR_NAME_.911
	.asciz	"colorWithRed:green:blue:alpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.912
_OBJC_SELECTOR_REFERENCES_.912:
	.quad	l_OBJC_METH_VAR_NAME_.911

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.913:              ; @OBJC_METH_VAR_NAME_.913
	.asciz	"setMultipleTouchEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.914
_OBJC_SELECTOR_REFERENCES_.914:
	.quad	l_OBJC_METH_VAR_NAME_.913

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.915:              ; @OBJC_METH_VAR_NAME_.915
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.916
_OBJC_SELECTOR_REFERENCES_.916:
	.quad	l_OBJC_METH_VAR_NAME_.915

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.917:              ; @OBJC_METH_VAR_NAME_.917
	.asciz	"setCornerRadius:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.918
_OBJC_SELECTOR_REFERENCES_.918:
	.quad	l_OBJC_METH_VAR_NAME_.917

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.919:              ; @OBJC_METH_VAR_NAME_.919
	.asciz	"setMasksToBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.920
_OBJC_SELECTOR_REFERENCES_.920:
	.quad	l_OBJC_METH_VAR_NAME_.919

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.921:              ; @OBJC_METH_VAR_NAME_.921
	.asciz	"setAutoresizingMask:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.922
_OBJC_SELECTOR_REFERENCES_.922:
	.quad	l_OBJC_METH_VAR_NAME_.921

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.923"
_OBJC_CLASSLIST_REFERENCES_$_.923:
	.quad	_OBJC_CLASS_$_UILabel

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.925
l_.str.925:
	.short	84                              ; 0x54
	.short	111                             ; 0x6f
	.short	117                             ; 0x75
	.short	99                              ; 0x63
	.short	104                             ; 0x68
	.short	73                              ; 0x49
	.short	110                             ; 0x6e
	.short	106                             ; 0x6a
	.short	101                             ; 0x65
	.short	99                              ; 0x63
	.short	116                             ; 0x74
	.short	32                              ; 0x20
	.short	12486                           ; 0x30c6
	.short	12473                           ; 0x30b9
	.short	12488                           ; 0x30c8
	.short	10                              ; 0xa
	.short	12479                           ; 0x30bf
	.short	12483                           ; 0x30c3
	.short	12503                           ; 0x30d7
	.short	58                              ; 0x3a
	.short	32                              ; 0x20
	.short	48                              ; 0x30
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.926
l__unnamed_cfstring_.926:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.925
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.927:              ; @OBJC_METH_VAR_NAME_.927
	.asciz	"whiteColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.928
_OBJC_SELECTOR_REFERENCES_.928:
	.quad	l_OBJC_METH_VAR_NAME_.927

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.929:              ; @OBJC_METH_VAR_NAME_.929
	.asciz	"setTextColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.930
_OBJC_SELECTOR_REFERENCES_.930:
	.quad	l_OBJC_METH_VAR_NAME_.929

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.931"
_OBJC_CLASSLIST_REFERENCES_$_.931:
	.quad	_OBJC_CLASS_$_UIFont

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.932:              ; @OBJC_METH_VAR_NAME_.932
	.asciz	"boldSystemFontOfSize:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.933
_OBJC_SELECTOR_REFERENCES_.933:
	.quad	l_OBJC_METH_VAR_NAME_.932

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.934:              ; @OBJC_METH_VAR_NAME_.934
	.asciz	"setFont:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.935
_OBJC_SELECTOR_REFERENCES_.935:
	.quad	l_OBJC_METH_VAR_NAME_.934

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.936:              ; @OBJC_METH_VAR_NAME_.936
	.asciz	"setTextAlignment:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.937
_OBJC_SELECTOR_REFERENCES_.937:
	.quad	l_OBJC_METH_VAR_NAME_.936

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.938:              ; @OBJC_METH_VAR_NAME_.938
	.asciz	"setNumberOfLines:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.939
_OBJC_SELECTOR_REFERENCES_.939:
	.quad	l_OBJC_METH_VAR_NAME_.938

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.940:              ; @OBJC_METH_VAR_NAME_.940
	.asciz	"setAdjustsFontSizeToFitWidth:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.941
_OBJC_SELECTOR_REFERENCES_.941:
	.quad	l_OBJC_METH_VAR_NAME_.940

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.942:              ; @OBJC_METH_VAR_NAME_.942
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.943
_OBJC_SELECTOR_REFERENCES_.943:
	.quad	l_OBJC_METH_VAR_NAME_.942

	.section	__TEXT,__cstring,cstring_literals
l_.str.945:                             ; @.str.945
	.asciz	"[touchinject] test view created: class=TouchInjectTestWindow level=%.0f class=TouchInjectTestView hidden=YES"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.946
l__unnamed_cfstring_.946:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.945
	.quad	108                             ; 0x6c

	.section	__TEXT,__cstring,cstring_literals
l_.str.948:                             ; @.str.948
	.asciz	"test view: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.949
l__unnamed_cfstring_.949:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.948
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.950:              ; @OBJC_METH_VAR_NAME_.950
	.asciz	"removeAllObjects"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.951
_OBJC_SELECTOR_REFERENCES_.951:
	.quad	l_OBJC_METH_VAR_NAME_.950

.zerofill __DATA,__bss,_gSBCacheSBpid,8,3 ; @gSBCacheSBpid
	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_TouchInjectTestView
	.quad	_OBJC_CLASS_$_TouchInjectTestWindow

	.section	__DATA,__rl_ctors,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_tweak_name
	.quad	_touchinject_ctor
	.no_dead_strip	_touchinject_cancel
	.no_dead_strip	_touchinject_config
	.no_dead_strip	_touchinject_down
	.no_dead_strip	_touchinject_move
	.no_dead_strip	_touchinject_phase
	.no_dead_strip	_touchinject_status
	.no_dead_strip	_touchinject_tap
	.no_dead_strip	_touchinject_tap_ex
	.no_dead_strip	_touchinject_test_tap
	.no_dead_strip	_touchinject_test_view
	.no_dead_strip	_touchinject_up
	.section	__TEXT,__literal16,16byte_literals
	.p2align	2, 0x0                          ; @switch.table.ti_refresh_geometry.954
l_switch.table.ti_refresh_geometry.954:
	.long	0                               ; 0x0
	.long	180                             ; 0xb4
	.long	90                              ; 0x5a
	.long	270                             ; 0x10e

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
	.asciz	"TouchInject"
	.section	__TEXT,__cstring,cstring_literals
l_rl_cn_0:
	.asciz	"TouchInjectTestView"
l_rl_sn_0:
	.asciz	"UIView"
l_rl_cn_1:
	.asciz	"TouchInjectTestWindow"
l_rl_sn_1:
	.asciz	"UIWindow"
	.section	__DATA,__rl_classes,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_cn_0
	.quad	l_rl_sn_0
	.quad	_OBJC_CLASS_$_TouchInjectTestView
	.quad	l_rl_cn_1
	.quad	l_rl_sn_1
	.quad	_OBJC_CLASS_$_TouchInjectTestWindow
.subsections_via_symbols
