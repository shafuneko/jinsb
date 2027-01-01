	.build_version ios, 15, 0	sdk_version 26, 5
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[TapSpamButtonView touchesBegan:withEvent:]
"-[TapSpamButtonView touchesBegan:withEvent:]": ; @"\01-[TapSpamButtonView touchesBegan:withEvent:]"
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
	bl	_tsp_handle_touches
Ltmp1:
LBB0_1:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2038
	brk	#0xc471
Ltmp2038:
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
Ltmp2039:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2039
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function tsp_handle_touches
lCPI1_0:
	.long	1                               ; 0x1
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0
lCPI1_1:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
lCPI1_2:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_tsp_handle_touches:                    ; @tsp_handle_touches
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception1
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
	mov	x20, x1
Lloh0:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2:
	ldr	x8, [x8]
	stur	x8, [x29, #-152]
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
	bl	_objc_retain
	stp	xzr, xzr, [sp, #232]
Lloh3:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.798@PAGE
Lloh4:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.798@PAGEOFF]
Ltmp3:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp4:
; %bb.1:
Ltmp5:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp6:
; %bb.2:
	tbnz	w0, #0, LBB1_6
; %bb.3:
Lloh5:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh6:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp7:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp8:
; %bb.4:
Ltmp9:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp10:
; %bb.5:
	tbz	w0, #0, LBB1_49
LBB1_6:
	add	x8, sp, #160
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x8, #32]
	str	q0, [x8, #16]
	str	q0, [sp, #160]
	ldr	x19, [sp, #32]                  ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
Lloh7:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.603@PAGE
Lloh8:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.603@PAGEOFF]
Ltmp12:
	add	x2, sp, #160
	add	x3, sp, #264
	mov	x0, x19
	str	x1, [sp, #8]                    ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp13:
; %bb.7:
	mov	x23, x0
	cbz	x0, LBB1_48
; %bb.8:
	str	w20, [sp, #4]                   ; 4-byte Folded Spill
	mov	x26, #0                         ; =0x0
	ldr	x8, [sp, #176]
	ldr	x19, [x8]
Lloh9:
	adrp	x24, _gLock@PAGE
Lloh10:
	add	x24, x24, _gLock@PAGEOFF
Lloh11:
	adrp	x22, _gShared@PAGE+16
Lloh12:
	add	x22, x22, _gShared@PAGEOFF+16
	fmov	d12, #1.00000000
LBB1_9:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB1_10 Depth 2
	mov	x20, #0                         ; =0x0
Lloh13:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.816@PAGE
Lloh14:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.816@PAGEOFF]
Lloh15:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.818@PAGE
Lloh16:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.818@PAGEOFF]
	stp	x8, x9, [sp, #16]               ; 16-byte Folded Spill
LBB1_10:                                ;   Parent Loop BB1_9 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB1_12
; %bb.11:                               ;   in Loop: Header=BB1_10 Depth=2
Ltmp15:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp16:
LBB1_12:                                ;   in Loop: Header=BB1_10 Depth=2
	ldr	x8, [sp, #168]
	add	x8, x8, x20, lsl #3
	ldr	x27, [x8]
	mov	x0, x27
	bl	_objc_retain
	cbnz	x26, LBB1_14
; %bb.13:                               ;   in Loop: Header=BB1_10 Depth=2
	mov	x0, x27
	bl	_objc_retain
	mov	x26, x27
LBB1_14:                                ;   in Loop: Header=BB1_10 Depth=2
	mov	x0, x27
	bl	_objc_retain
Ltmp18:
	mov	x0, x24
	bl	_pthread_mutex_lock
Ltmp19:
; %bb.15:                               ;   in Loop: Header=BB1_10 Depth=2
	ldp	d8, d9, [x22]
	ldp	w28, w21, [x22, #16]
	ldp	d10, d11, [x22, #24]
	ldr	w25, [x22, #56]
Ltmp20:
	mov	x0, x24
	bl	_pthread_mutex_unlock
Ltmp21:
; %bb.16:                               ;   in Loop: Header=BB1_10 Depth=2
	cbz	w25, LBB1_26
; %bb.17:                               ;   in Loop: Header=BB1_10 Depth=2
	fcmp	d8, d12
	fccmp	d9, d12, #4, gt
	b.le	LBB1_26
; %bb.18:                               ;   in Loop: Header=BB1_10 Depth=2
Ltmp22:
	mov	x0, x27
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp23:
; %bb.19:                               ;   in Loop: Header=BB1_10 Depth=2
	mov.16b	v4, v0
	mov.16b	v5, v1
	fmov	x8, d5
	fmov	x9, d4
	and	x9, x9, #0x7fffffffffffffff
	and	x8, x8, #0x7fffffffffffffff
	mov	x10, #9218868437227405311       ; =0x7fefffffffffffff
	cmp	x8, x10
	cset	w8, gt
	mov	x25, #9218868437227405311       ; =0x7fefffffffffffff
	cmp	x9, x10
	b.gt	LBB1_21
; %bb.20:                               ;   in Loop: Header=BB1_10 Depth=2
	tbz	w8, #0, LBB1_24
LBB1_21:                                ;   in Loop: Header=BB1_10 Depth=2
Ltmp25:
	mov	x0, x27
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp26:
; %bb.22:                               ;   in Loop: Header=BB1_10 Depth=2
	mov.16b	v4, v0
	mov.16b	v5, v1
	fmov	x8, d5
	fmov	x9, d4
	and	x9, x9, #0x7fffffffffffffff
	and	x8, x8, #0x7fffffffffffffff
	mov	x10, #9218868437227405311       ; =0x7fefffffffffffff
	cmp	x8, x10
	cset	w8, gt
	mov	x25, #9218868437227405311       ; =0x7fefffffffffffff
	cmp	x9, x10
	b.gt	LBB1_26
; %bb.23:                               ;   in Loop: Header=BB1_10 Depth=2
	tbnz	w8, #0, LBB1_26
LBB1_24:                                ;   in Loop: Header=BB1_10 Depth=2
	stp	xzr, xzr, [sp, #248]
Ltmp28:
	add	x2, sp, #256
	add	x3, sp, #248
	add	x4, sp, #240
	add	x5, sp, #232
	mov	x0, x21
	mov	x1, x28
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_ti_window_local_to_natural
Ltmp29:
; %bb.25:                               ;   in Loop: Header=BB1_10 Depth=2
	ldr	x8, [sp, #240]
	and	x8, x8, #0x7fffffffffffffff
	mov	x9, #9218868437227405312        ; =0x7ff0000000000000
	cmp	x8, x9
	b.lt	LBB1_29
LBB1_26:                                ;   in Loop: Header=BB1_10 Depth=2
Ltmp35:
	mov	x0, x27
	bl	_objc_release
Ltmp36:
; %bb.27:                               ;   in Loop: Header=BB1_10 Depth=2
Ltmp37:
	mov	x0, x27
	bl	_objc_release
Ltmp38:
LBB1_28:                                ;   in Loop: Header=BB1_10 Depth=2
	add	x20, x20, #1
	cmp	x23, x20
	b.ne	LBB1_10
	b	LBB1_36
LBB1_29:                                ;   in Loop: Header=BB1_10 Depth=2
	ldr	x8, [sp, #232]
	and	x8, x8, #0x7fffffffffffffff
	cmp	x8, x25
	cset	w21, gt
Ltmp31:
	mov	x0, x27
	bl	_objc_release
Ltmp32:
; %bb.30:                               ;   in Loop: Header=BB1_10 Depth=2
Ltmp33:
	mov	x0, x27
	bl	_objc_release
Ltmp34:
; %bb.31:                               ;   in Loop: Header=BB1_10 Depth=2
	tbz	w21, #0, LBB1_39
	b	LBB1_28
LBB1_32:                                ;   in Loop: Header=BB1_10 Depth=2
Ltmp27:
	cmp	w1, #1
	b.ne	LBB1_107
; %bb.33:                               ;   in Loop: Header=BB1_10 Depth=2
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB1_26
LBB1_34:                                ;   in Loop: Header=BB1_10 Depth=2
Ltmp24:
	cmp	w1, #1
	b.ne	LBB1_107
; %bb.35:                               ;   in Loop: Header=BB1_10 Depth=2
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB1_21
LBB1_36:                                ;   in Loop: Header=BB1_9 Depth=1
Ltmp39:
	add	x2, sp, #160
	add	x3, sp, #264
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp40:
; %bb.37:                               ;   in Loop: Header=BB1_9 Depth=1
	mov	x23, x0
	cbnz	x0, LBB1_9
; %bb.38:
	mov	w19, #0                         ; =0x0
	b	LBB1_40
LBB1_39:
	mov	w19, #1                         ; =0x1
LBB1_40:
Ltmp42:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp43:
; %bb.41:
	cbz	x26, LBB1_50
; %bb.42:
	ldr	w8, [sp, #4]                    ; 4-byte Folded Reload
	cmp	w8, #1
	b.eq	LBB1_54
; %bb.43:
	cbnz	w8, LBB1_59
; %bb.44:
	cbz	w19, LBB1_50
; %bb.45:
Ltmp64:
Lloh17:
	adrp	x0, _gLock@PAGE
Lloh18:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp65:
; %bb.46:
Lloh19:
	adrp	x8, _gShared@PAGE
Lloh20:
	add	x8, x8, _gShared@PAGEOFF
	ldr	w9, [x8]
	ldr	w10, [x8, #12]
	orr	w9, w9, w10
	cbz	w9, LBB1_74
; %bb.47:
Ltmp77:
Lloh21:
	adrp	x0, _gLock@PAGE
Lloh22:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp78:
	b	LBB1_50
LBB1_48:
Ltmp102:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp103:
LBB1_49:
	mov	x26, #0                         ; =0x0
LBB1_50:
Ltmp104:
	mov	x0, x26
	bl	_objc_release
Ltmp105:
LBB1_51:
Ltmp106:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp107:
; %bb.52:
	ldur	x8, [x29, #-152]
Lloh23:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh24:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh25:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB1_91
; %bb.53:
	add	sp, sp, #416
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
LBB1_54:
	cbz	w19, LBB1_50
; %bb.55:
Ltmp44:
Lloh26:
	adrp	x0, _gLock@PAGE
Lloh27:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp45:
; %bb.56:
Lloh28:
	adrp	x8, _gShared@PAGE
Lloh29:
	ldr	w8, [x8, _gShared@PAGEOFF]
	cbz	w8, LBB1_58
; %bb.57:
	ldp	d1, d0, [sp, #232]
Lloh30:
	adrp	x8, _gShared@PAGE+8
Lloh31:
	add	x8, x8, _gShared@PAGEOFF+8
	stp	d0, d1, [x8, #104]
	ldr	w8, [x8]
	cbz	w8, LBB1_79
LBB1_58:
Ltmp61:
Lloh32:
	adrp	x0, _gLock@PAGE
Lloh33:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp62:
	b	LBB1_50
LBB1_59:
Ltmp80:
Lloh34:
	adrp	x0, _gLock@PAGE
Lloh35:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp81:
; %bb.60:
Lloh36:
	adrp	x8, _gShared@PAGE
Lloh37:
	ldr	w8, [x8, _gShared@PAGEOFF]
	cbz	w8, LBB1_72
; %bb.61:
	cbz	w19, LBB1_63
; %bb.62:
	ldp	d1, d0, [sp, #232]
Lloh38:
	adrp	x8, _gShared@PAGE+112
Lloh39:
	add	x8, x8, _gShared@PAGEOFF+112
	stp	d0, d1, [x8]
LBB1_63:
Lloh40:
	adrp	x8, _gShared@PAGE
Lloh41:
	add	x8, x8, _gShared@PAGEOFF
	ldp	w20, w21, [x8, #4]
	ldr	w22, [x8, #12]
	ldr	w19, [x8, #160]
	str	xzr, [x8]
Ltmp82:
Lloh42:
	adrp	x0, _gLock@PAGE
Lloh43:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp83:
; %bb.64:
	orr	w8, w21, w22
	cbnz	w8, LBB1_66
; %bb.65:
Lloh44:
	adrp	x8, _gPassThrough@PAGE
Lloh45:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	wzr, [x8]
LBB1_66:
Lloh46:
	adrp	x8, l__unnamed_cfstring_.808@PAGE
Lloh47:
	add	x8, x8, l__unnamed_cfstring_.808@PAGEOFF
Lloh48:
	adrp	x9, l__unnamed_cfstring_.811@PAGE
Lloh49:
	add	x9, x9, l__unnamed_cfstring_.811@PAGEOFF
	cmp	w20, #0
	csel	x8, x9, x8, eq
Lloh50:
	adrp	x9, l__unnamed_cfstring_.805@PAGE
Lloh51:
	add	x9, x9, l__unnamed_cfstring_.805@PAGEOFF
	ldr	w10, [sp, #4]                   ; 4-byte Folded Reload
	cmp	w10, #3
	csel	x21, x9, x8, eq
	mov	x0, x21
	bl	_objc_retain
Ltmp84:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp85:
; %bb.67:
	mov	x22, x0
	add	x8, sp, #40
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #40]
Lloh52:
	adrp	x9, lCPI1_2@PAGE
Lloh53:
	ldr	d0, [x9, lCPI1_2@PAGEOFF]
	str	d0, [sp, #48]
	add	x8, x8, #16
	adrp	x16, ___tsp_handle_touches_block_invoke_2@PAGE
	add	x16, x16, ___tsp_handle_touches_block_invoke_2@PAGEOFF
	pacia	x16, x8
Lloh54:
	adrp	x8, "___block_descriptor_44_e8_32s_e5_v8?0l"@PAGE
Lloh55:
	add	x8, x8, "___block_descriptor_44_e8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #56]
	str	w19, [sp, #80]
	mov	x0, x21
	bl	_objc_retain
	str	x21, [sp, #72]
Ltmp86:
	add	x0, sp, #40
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp87:
; %bb.68:
	mov	x23, x0
	mov	x0, x22
	mov	x1, x23
	bl	_dispatch_async
Ltmp89:
	mov	x0, x23
	bl	_objc_release
Ltmp90:
; %bb.69:
Ltmp91:
	mov	x0, x22
	bl	_objc_release
Ltmp92:
; %bb.70:
	ldr	x0, [sp, #72]
Ltmp93:
	bl	_objc_release
Ltmp94:
; %bb.71:
Ltmp95:
	mov	x0, x21
	bl	_objc_release
Ltmp96:
	b	LBB1_73
LBB1_72:
Ltmp97:
Lloh56:
	adrp	x0, _gLock@PAGE
Lloh57:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp98:
LBB1_73:
Ltmp100:
	mov	x0, x26
	bl	_objc_release
Ltmp101:
	b	LBB1_51
LBB1_74:
	ldr	w9, [x8, #160]
	add	w19, w9, #1
	str	w19, [x8, #160]
Lloh58:
	adrp	x9, lCPI1_0@PAGE
Lloh59:
	ldr	q0, [x9, lCPI1_0@PAGEOFF]
	str	q0, [x8]
	ldp	d1, d0, [sp, #232]
	stp	d0, d1, [x8, #96]
	stp	d0, d1, [x8, #112]
	ldr	q2, [x8, #80]
	mov.d	v0[1], v1[0]
	fsub.2d	v0, v2, v0
	str	q0, [x8, #128]
Ltmp66:
Lloh60:
	adrp	x0, _gLock@PAGE
Lloh61:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp67:
; %bb.75:
Lloh62:
	adrp	x8, _gPassThrough@PAGE
Lloh63:
	add	x8, x8, _gPassThrough@PAGEOFF
	mov	w9, #1                          ; =0x1
	stlr	w9, [x8]
	ldp	d9, d8, [sp, #232]
Ltmp68:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp69:
; %bb.76:
	mov	x21, x0
	add	x8, sp, #104
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #104]
Lloh64:
	adrp	x9, lCPI1_1@PAGE
Lloh65:
	ldr	d0, [x9, lCPI1_1@PAGEOFF]
	str	d0, [sp, #112]
	add	x8, x8, #16
	adrp	x16, ___tsp_handle_touches_block_invoke@PAGE
	add	x16, x16, ___tsp_handle_touches_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh66:
	adrp	x8, "___block_descriptor_52_e5_v8?0l"@PAGE
Lloh67:
	add	x8, x8, "___block_descriptor_52_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #120]
	str	w19, [sp, #152]
	stp	d8, d9, [sp, #136]
Ltmp70:
	add	x0, sp, #104
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp71:
; %bb.77:
	mov	x22, x0
	mov	x0, x21
	mov	x1, x22
	bl	_dispatch_async
Ltmp73:
	mov	x0, x22
	bl	_objc_release
Ltmp74:
; %bb.78:
Ltmp75:
	mov	x0, x21
	bl	_objc_release
Ltmp76:
	b	LBB1_50
LBB1_79:
	adrp	x8, _gShared@PAGE+4
	ldr	w9, [x8, _gShared@PAGEOFF+4]
	cbnz	w9, LBB1_82
; %bb.80:
Lloh68:
	adrp	x9, _gShared@PAGE+96
Lloh69:
	add	x9, x9, _gShared@PAGEOFF+96
	ldp	d2, d3, [x9]
	fsub	d0, d0, d2
	fsub	d1, d1, d3
	ldr	d2, [x9, #48]
	fcmp	d2, #0.0
	fmov	d3, #12.00000000
	fcsel	d2, d2, d3, gt
	fmul	d1, d1, d1
	fmadd	d0, d0, d0, d1
	fmul	d1, d2, d2
	fcmp	d0, d1
	b.le	LBB1_58
; %bb.81:
	mov	w9, #1                          ; =0x1
	str	w9, [x8, _gShared@PAGEOFF+4]
LBB1_82:
	ldr	w21, [x22, #16]
	ldp	d9, d10, [x22]
	ldp	d12, d11, [x22, #112]
	ldr	d0, [x22, #136]
	fcmp	d0, #0.0
	mov	x8, #4634766966517661696        ; =0x4052000000000000
	fmov	d1, x8
	fcsel	d8, d0, d1, gt
Ltmp46:
Lloh70:
	adrp	x0, _gLock@PAGE
Lloh71:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp47:
; %bb.83:
	stp	xzr, xzr, [sp, #248]
Ltmp49:
	add	x1, sp, #256
	add	x2, sp, #248
	mov	x0, x21
	mov.16b	v0, v9
	mov.16b	v1, v10
	bl	_ti_logical_size
Ltmp50:
; %bb.84:
	stp	xzr, xzr, [sp, #88]
	ldp	d1, d0, [sp, #232]
	fadd	d0, d12, d0
	fadd	d1, d11, d1
	ldp	d3, d2, [sp, #248]
Ltmp52:
	add	x0, sp, #96
	add	x1, sp, #88
	mov.16b	v4, v8
	bl	_tsp_clamp_button_center
Ltmp53:
; %bb.85:
Ltmp54:
Lloh72:
	adrp	x0, _gLock@PAGE
Lloh73:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp55:
; %bb.86:
Lloh74:
	adrp	x8, _gShared@PAGE
Lloh75:
	add	x8, x8, _gShared@PAGEOFF
	ldp	w9, w8, [x8]
	cmp	w9, #0
	ccmp	w8, #0, #4, ne
	cset	w19, ne
	b.eq	LBB1_88
; %bb.87:
	ldp	d1, d0, [sp, #88]
Lloh76:
	adrp	x8, _gShared@PAGE+80
Lloh77:
	add	x8, x8, _gShared@PAGEOFF+80
	stp	d0, d1, [x8]
LBB1_88:
Ltmp56:
Lloh78:
	adrp	x0, _gLock@PAGE
Lloh79:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp57:
; %bb.89:
	cbz	w19, LBB1_50
; %bb.90:
Ltmp58:
	bl	_tsp_schedule_drag_layout
Ltmp59:
	b	LBB1_50
LBB1_91:
	bl	___stack_chk_fail
LBB1_92:
Ltmp51:
	b	LBB1_107
LBB1_93:
Ltmp48:
	b	LBB1_107
LBB1_94:
Ltmp60:
	b	LBB1_107
LBB1_95:
Ltmp72:
	b	LBB1_107
LBB1_96:
Ltmp63:
	b	LBB1_107
LBB1_97:
Ltmp79:
	b	LBB1_107
LBB1_98:
Ltmp88:
	b	LBB1_107
LBB1_99:
Ltmp99:
	b	LBB1_107
LBB1_100:
Ltmp14:
	b	LBB1_107
LBB1_101:
Ltmp41:
	b	LBB1_107
LBB1_102:
Ltmp11:
	b	LBB1_107
LBB1_103:
Ltmp17:
	b	LBB1_107
LBB1_104:
Ltmp108:
LBB1_105:
	bl	__Unwind_Resume
LBB1_106:
Ltmp30:
LBB1_107:
	cmp	w1, #1
	b.ne	LBB1_105
; %bb.108:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB1_51
	.loh AdrpLdr	Lloh3, Lloh4
	.loh AdrpLdrGotLdr	Lloh0, Lloh1, Lloh2
	.loh AdrpLdr	Lloh5, Lloh6
	.loh AdrpLdr	Lloh7, Lloh8
	.loh AdrpAdd	Lloh11, Lloh12
	.loh AdrpAdd	Lloh9, Lloh10
	.loh AdrpLdr	Lloh15, Lloh16
	.loh AdrpAdrp	Lloh13, Lloh15
	.loh AdrpLdr	Lloh13, Lloh14
	.loh AdrpAdd	Lloh17, Lloh18
	.loh AdrpAdd	Lloh19, Lloh20
	.loh AdrpAdd	Lloh21, Lloh22
	.loh AdrpLdrGotLdr	Lloh23, Lloh24, Lloh25
	.loh AdrpAdd	Lloh26, Lloh27
	.loh AdrpLdr	Lloh28, Lloh29
	.loh AdrpAdd	Lloh30, Lloh31
	.loh AdrpAdd	Lloh32, Lloh33
	.loh AdrpAdd	Lloh34, Lloh35
	.loh AdrpLdr	Lloh36, Lloh37
	.loh AdrpAdd	Lloh38, Lloh39
	.loh AdrpAdd	Lloh42, Lloh43
	.loh AdrpAdd	Lloh40, Lloh41
	.loh AdrpAdd	Lloh44, Lloh45
	.loh AdrpAdd	Lloh50, Lloh51
	.loh AdrpAdd	Lloh48, Lloh49
	.loh AdrpAdd	Lloh46, Lloh47
	.loh AdrpAdd	Lloh54, Lloh55
	.loh AdrpLdr	Lloh52, Lloh53
	.loh AdrpAdd	Lloh56, Lloh57
	.loh AdrpAdd	Lloh60, Lloh61
	.loh AdrpLdr	Lloh58, Lloh59
	.loh AdrpAdd	Lloh62, Lloh63
	.loh AdrpAdd	Lloh66, Lloh67
	.loh AdrpLdr	Lloh64, Lloh65
	.loh AdrpAdd	Lloh68, Lloh69
	.loh AdrpAdd	Lloh70, Lloh71
	.loh AdrpAdd	Lloh72, Lloh73
	.loh AdrpAdd	Lloh74, Lloh75
	.loh AdrpAdd	Lloh76, Lloh77
	.loh AdrpAdd	Lloh78, Lloh79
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
	.uleb128 Ltmp21-Ltmp18                  ;   Call between Ltmp18 and Ltmp21
	.uleb128 Ltmp30-Lfunc_begin1            ;     jumps to Ltmp30
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp22-Lfunc_begin1            ; >> Call Site 8 <<
	.uleb128 Ltmp23-Ltmp22                  ;   Call between Ltmp22 and Ltmp23
	.uleb128 Ltmp24-Lfunc_begin1            ;     jumps to Ltmp24
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp25-Lfunc_begin1            ; >> Call Site 9 <<
	.uleb128 Ltmp26-Ltmp25                  ;   Call between Ltmp25 and Ltmp26
	.uleb128 Ltmp27-Lfunc_begin1            ;     jumps to Ltmp27
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp28-Lfunc_begin1            ; >> Call Site 10 <<
	.uleb128 Ltmp29-Ltmp28                  ;   Call between Ltmp28 and Ltmp29
	.uleb128 Ltmp30-Lfunc_begin1            ;     jumps to Ltmp30
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp35-Lfunc_begin1            ; >> Call Site 11 <<
	.uleb128 Ltmp34-Ltmp35                  ;   Call between Ltmp35 and Ltmp34
	.uleb128 Ltmp108-Lfunc_begin1           ;     jumps to Ltmp108
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp34-Lfunc_begin1            ; >> Call Site 12 <<
	.uleb128 Ltmp39-Ltmp34                  ;   Call between Ltmp34 and Ltmp39
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp39-Lfunc_begin1            ; >> Call Site 13 <<
	.uleb128 Ltmp40-Ltmp39                  ;   Call between Ltmp39 and Ltmp40
	.uleb128 Ltmp41-Lfunc_begin1            ;     jumps to Ltmp41
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp42-Lfunc_begin1            ; >> Call Site 14 <<
	.uleb128 Ltmp43-Ltmp42                  ;   Call between Ltmp42 and Ltmp43
	.uleb128 Ltmp108-Lfunc_begin1           ;     jumps to Ltmp108
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp64-Lfunc_begin1            ; >> Call Site 15 <<
	.uleb128 Ltmp78-Ltmp64                  ;   Call between Ltmp64 and Ltmp78
	.uleb128 Ltmp79-Lfunc_begin1            ;     jumps to Ltmp79
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp102-Lfunc_begin1           ; >> Call Site 16 <<
	.uleb128 Ltmp107-Ltmp102                ;   Call between Ltmp102 and Ltmp107
	.uleb128 Ltmp108-Lfunc_begin1           ;     jumps to Ltmp108
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp44-Lfunc_begin1            ; >> Call Site 17 <<
	.uleb128 Ltmp62-Ltmp44                  ;   Call between Ltmp44 and Ltmp62
	.uleb128 Ltmp63-Lfunc_begin1            ;     jumps to Ltmp63
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp80-Lfunc_begin1            ; >> Call Site 18 <<
	.uleb128 Ltmp83-Ltmp80                  ;   Call between Ltmp80 and Ltmp83
	.uleb128 Ltmp99-Lfunc_begin1            ;     jumps to Ltmp99
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp83-Lfunc_begin1            ; >> Call Site 19 <<
	.uleb128 Ltmp84-Ltmp83                  ;   Call between Ltmp83 and Ltmp84
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp84-Lfunc_begin1            ; >> Call Site 20 <<
	.uleb128 Ltmp85-Ltmp84                  ;   Call between Ltmp84 and Ltmp85
	.uleb128 Ltmp88-Lfunc_begin1            ;     jumps to Ltmp88
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp85-Lfunc_begin1            ; >> Call Site 21 <<
	.uleb128 Ltmp86-Ltmp85                  ;   Call between Ltmp85 and Ltmp86
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp86-Lfunc_begin1            ; >> Call Site 22 <<
	.uleb128 Ltmp87-Ltmp86                  ;   Call between Ltmp86 and Ltmp87
	.uleb128 Ltmp88-Lfunc_begin1            ;     jumps to Ltmp88
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp89-Lfunc_begin1            ; >> Call Site 23 <<
	.uleb128 Ltmp96-Ltmp89                  ;   Call between Ltmp89 and Ltmp96
	.uleb128 Ltmp108-Lfunc_begin1           ;     jumps to Ltmp108
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp97-Lfunc_begin1            ; >> Call Site 24 <<
	.uleb128 Ltmp98-Ltmp97                  ;   Call between Ltmp97 and Ltmp98
	.uleb128 Ltmp99-Lfunc_begin1            ;     jumps to Ltmp99
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp100-Lfunc_begin1           ; >> Call Site 25 <<
	.uleb128 Ltmp101-Ltmp100                ;   Call between Ltmp100 and Ltmp101
	.uleb128 Ltmp108-Lfunc_begin1           ;     jumps to Ltmp108
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp66-Lfunc_begin1            ; >> Call Site 26 <<
	.uleb128 Ltmp67-Ltmp66                  ;   Call between Ltmp66 and Ltmp67
	.uleb128 Ltmp79-Lfunc_begin1            ;     jumps to Ltmp79
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp68-Lfunc_begin1            ; >> Call Site 27 <<
	.uleb128 Ltmp71-Ltmp68                  ;   Call between Ltmp68 and Ltmp71
	.uleb128 Ltmp72-Lfunc_begin1            ;     jumps to Ltmp72
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp73-Lfunc_begin1            ; >> Call Site 28 <<
	.uleb128 Ltmp76-Ltmp73                  ;   Call between Ltmp73 and Ltmp76
	.uleb128 Ltmp108-Lfunc_begin1           ;     jumps to Ltmp108
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp46-Lfunc_begin1            ; >> Call Site 29 <<
	.uleb128 Ltmp47-Ltmp46                  ;   Call between Ltmp46 and Ltmp47
	.uleb128 Ltmp48-Lfunc_begin1            ;     jumps to Ltmp48
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp49-Lfunc_begin1            ; >> Call Site 30 <<
	.uleb128 Ltmp50-Ltmp49                  ;   Call between Ltmp49 and Ltmp50
	.uleb128 Ltmp51-Lfunc_begin1            ;     jumps to Ltmp51
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp52-Lfunc_begin1            ; >> Call Site 31 <<
	.uleb128 Ltmp59-Ltmp52                  ;   Call between Ltmp52 and Ltmp59
	.uleb128 Ltmp60-Lfunc_begin1            ;     jumps to Ltmp60
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp59-Lfunc_begin1            ; >> Call Site 32 <<
	.uleb128 Lfunc_end1-Ltmp59              ;   Call between Ltmp59 and Lfunc_end1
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
Ltmp2040:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2040
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[TapSpamButtonView touchesMoved:withEvent:]
"-[TapSpamButtonView touchesMoved:withEvent:]": ; @"\01-[TapSpamButtonView touchesMoved:withEvent:]"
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
Ltmp109:
	mov	x0, x19
	mov	w1, #1                          ; =0x1
	bl	_tsp_handle_touches
Ltmp110:
LBB2_1:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2041
	brk	#0xc471
Ltmp2041:
	b	_objc_release
LBB2_2:
Ltmp111:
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
	.uleb128 Ltmp109-Lfunc_begin2           ;   Call between Lfunc_begin2 and Ltmp109
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp109-Lfunc_begin2           ; >> Call Site 2 <<
	.uleb128 Ltmp110-Ltmp109                ;   Call between Ltmp109 and Ltmp110
	.uleb128 Ltmp111-Lfunc_begin2           ;     jumps to Ltmp111
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp110-Lfunc_begin2           ; >> Call Site 3 <<
	.uleb128 Lfunc_end2-Ltmp110             ;   Call between Ltmp110 and Lfunc_end2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end2:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2042:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2042
Lttbase2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[TapSpamButtonView touchesEnded:withEvent:]
"-[TapSpamButtonView touchesEnded:withEvent:]": ; @"\01-[TapSpamButtonView touchesEnded:withEvent:]"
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
Ltmp112:
	mov	x0, x19
	mov	w1, #2                          ; =0x2
	bl	_tsp_handle_touches
Ltmp113:
LBB3_1:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2043
	brk	#0xc471
Ltmp2043:
	b	_objc_release
LBB3_2:
Ltmp114:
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
	.uleb128 Ltmp112-Lfunc_begin3           ;   Call between Lfunc_begin3 and Ltmp112
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp112-Lfunc_begin3           ; >> Call Site 2 <<
	.uleb128 Ltmp113-Ltmp112                ;   Call between Ltmp112 and Ltmp113
	.uleb128 Ltmp114-Lfunc_begin3           ;     jumps to Ltmp114
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp113-Lfunc_begin3           ; >> Call Site 3 <<
	.uleb128 Lfunc_end3-Ltmp113             ;   Call between Ltmp113 and Lfunc_end3
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end3:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2044:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2044
Lttbase3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[TapSpamButtonView touchesCancelled:withEvent:]
"-[TapSpamButtonView touchesCancelled:withEvent:]": ; @"\01-[TapSpamButtonView touchesCancelled:withEvent:]"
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
Ltmp115:
	mov	x0, x19
	mov	w1, #3                          ; =0x3
	bl	_tsp_handle_touches
Ltmp116:
LBB4_1:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2045
	brk	#0xc471
Ltmp2045:
	b	_objc_release
LBB4_2:
Ltmp117:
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
	.uleb128 Ltmp115-Lfunc_begin4           ;   Call between Lfunc_begin4 and Ltmp115
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp115-Lfunc_begin4           ; >> Call Site 2 <<
	.uleb128 Ltmp116-Ltmp115                ;   Call between Ltmp115 and Ltmp116
	.uleb128 Ltmp117-Lfunc_begin4           ;     jumps to Ltmp117
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp116-Lfunc_begin4           ; >> Call Site 3 <<
	.uleb128 Lfunc_end4-Ltmp116             ;   Call between Ltmp116 and Lfunc_end4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end4:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2046:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2046
Lttbase4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[TapSpamButtonView pointInside:withEvent:]
"-[TapSpamButtonView pointInside:withEvent:]": ; @"\01-[TapSpamButtonView pointInside:withEvent:]"
Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception5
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
Lloh80:
	adrp	x8, _gPassThrough@PAGE
Lloh81:
	add	x8, x8, _gPassThrough@PAGEOFF
	ldar	w8, [x8]
	cbnz	w8, LBB5_2
; %bb.1:
Lloh82:
	adrp	x8, _gTSShapeAtomic@PAGE
Lloh83:
	add	x8, x8, _gTSShapeAtomic@PAGEOFF
	ldar	w0, [x8]
Lloh84:
	adrp	x8, _gTSSizeMilliPt@PAGE
Lloh85:
	add	x8, x8, _gTSSizeMilliPt@PAGEOFF
	ldar	w8, [x8]
	scvtf	d0, w8
	mov	x8, #4636737291354636288        ; =0x4059000000000000
	fmov	d1, x8
	fdiv	d2, d0, d1
	fmov	d0, #1.00000000
	fcmp	d2, d0
	b.pl	LBB5_4
LBB5_2:
	mov	w20, #0                         ; =0x0
LBB5_3:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #48               ; 16-byte Folded Reload
	retab
LBB5_4:
Ltmp118:
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov.16b	v3, v2
	bl	_tsp_point_in_button
Ltmp119:
; %bb.5:
	cmp	w0, #0
	cset	w20, ne
	b	LBB5_3
LBB5_6:
Ltmp120:
	cmp	w1, #1
	b.ne	LBB5_8
; %bb.7:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB5_2
LBB5_8:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh80, Lloh81
	.loh AdrpAdd	Lloh84, Lloh85
	.loh AdrpAdd	Lloh82, Lloh83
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
	.uleb128 Ltmp118-Lfunc_begin5           ;   Call between Lfunc_begin5 and Ltmp118
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp118-Lfunc_begin5           ; >> Call Site 2 <<
	.uleb128 Ltmp119-Ltmp118                ;   Call between Ltmp118 and Ltmp119
	.uleb128 Ltmp120-Lfunc_begin5           ;     jumps to Ltmp120
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp119-Lfunc_begin5           ; >> Call Site 3 <<
	.uleb128 Lfunc_end5-Ltmp119             ;   Call between Ltmp119 and Lfunc_end5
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
Ltmp2047:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2047
Lttbase5:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[TapSpamButtonView hitTest:withEvent:]
"-[TapSpamButtonView hitTest:withEvent:]": ; @"\01-[TapSpamButtonView hitTest:withEvent:]"
Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception6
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
Lloh86:
	adrp	x8, _gPassThrough@PAGE
Lloh87:
	add	x8, x8, _gPassThrough@PAGEOFF
	ldar	w8, [x8]
	cbnz	w8, LBB6_7
; %bb.1:
Lloh88:
	adrp	x8, _gTSShapeAtomic@PAGE
Lloh89:
	add	x8, x8, _gTSShapeAtomic@PAGEOFF
	ldar	w0, [x8]
Lloh90:
	adrp	x8, _gTSSizeMilliPt@PAGE
Lloh91:
	add	x8, x8, _gTSSizeMilliPt@PAGEOFF
	ldar	w8, [x8]
	scvtf	d0, w8
	mov	x8, #4636737291354636288        ; =0x4059000000000000
	fmov	d1, x8
	fdiv	d2, d0, d1
	fmov	d0, #1.00000000
	fcmp	d2, d0
	b.mi	LBB6_7
; %bb.2:
Ltmp121:
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov.16b	v3, v2
	bl	_tsp_point_in_button
Ltmp122:
; %bb.3:
	cbz	w0, LBB6_7
; %bb.4:
	mov	x0, x20
	bl	_objc_retain
	b	LBB6_8
LBB6_5:
Ltmp123:
	cmp	w1, #1
	b.ne	LBB6_9
; %bb.6:
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB6_7:
	mov	x20, #0                         ; =0x0
LBB6_8:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #48               ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2048
	brk	#0xc471
Ltmp2048:
	b	_objc_autoreleaseReturnValue
LBB6_9:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh86, Lloh87
	.loh AdrpAdd	Lloh90, Lloh91
	.loh AdrpAdd	Lloh88, Lloh89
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
	.uleb128 Lfunc_begin6-Lfunc_begin6      ; >> Call Site 1 <<
	.uleb128 Ltmp121-Lfunc_begin6           ;   Call between Lfunc_begin6 and Ltmp121
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp121-Lfunc_begin6           ; >> Call Site 2 <<
	.uleb128 Ltmp122-Ltmp121                ;   Call between Ltmp121 and Ltmp122
	.uleb128 Ltmp123-Lfunc_begin6           ;     jumps to Ltmp123
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp122-Lfunc_begin6           ; >> Call Site 3 <<
	.uleb128 Lfunc_end6-Ltmp122             ;   Call between Ltmp122 and Lfunc_end6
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
Ltmp2049:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2049
Lttbase6:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[TapSpamButtonWindow pointInside:withEvent:]
"-[TapSpamButtonWindow pointInside:withEvent:]": ; @"\01-[TapSpamButtonWindow pointInside:withEvent:]"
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
Lloh92:
	adrp	x8, _gPassThrough@PAGE
Lloh93:
	add	x8, x8, _gPassThrough@PAGEOFF
	ldar	w8, [x8]
	cbnz	w8, LBB7_2
; %bb.1:
Lloh94:
	adrp	x8, _gTSShapeAtomic@PAGE
Lloh95:
	add	x8, x8, _gTSShapeAtomic@PAGEOFF
	ldar	w0, [x8]
Lloh96:
	adrp	x8, _gTSSizeMilliPt@PAGE
Lloh97:
	add	x8, x8, _gTSSizeMilliPt@PAGEOFF
	ldar	w8, [x8]
	scvtf	d0, w8
	mov	x8, #4636737291354636288        ; =0x4059000000000000
	fmov	d1, x8
	fdiv	d2, d0, d1
	fmov	d0, #1.00000000
	fcmp	d2, d0
	b.pl	LBB7_4
LBB7_2:
	mov	w20, #0                         ; =0x0
LBB7_3:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #48               ; 16-byte Folded Reload
	retab
LBB7_4:
Ltmp124:
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov.16b	v3, v2
	bl	_tsp_point_in_button
Ltmp125:
; %bb.5:
	cmp	w0, #0
	cset	w20, ne
	b	LBB7_3
LBB7_6:
Ltmp126:
	cmp	w1, #1
	b.ne	LBB7_8
; %bb.7:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB7_2
LBB7_8:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh92, Lloh93
	.loh AdrpAdd	Lloh96, Lloh97
	.loh AdrpAdd	Lloh94, Lloh95
Lfunc_end7:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table7:
Lexception7:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase7-Lttbaseref7
Lttbaseref7:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end7-Lcst_begin7
Lcst_begin7:
	.uleb128 Lfunc_begin7-Lfunc_begin7      ; >> Call Site 1 <<
	.uleb128 Ltmp124-Lfunc_begin7           ;   Call between Lfunc_begin7 and Ltmp124
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp124-Lfunc_begin7           ; >> Call Site 2 <<
	.uleb128 Ltmp125-Ltmp124                ;   Call between Ltmp124 and Ltmp125
	.uleb128 Ltmp126-Lfunc_begin7           ;     jumps to Ltmp126
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp125-Lfunc_begin7           ; >> Call Site 3 <<
	.uleb128 Lfunc_end7-Ltmp125             ;   Call between Ltmp125 and Lfunc_end7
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
Ltmp2050:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2050
Lttbase7:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[TapSpamButtonWindow hitTest:withEvent:]
"-[TapSpamButtonWindow hitTest:withEvent:]": ; @"\01-[TapSpamButtonWindow hitTest:withEvent:]"
Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception8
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
Lloh98:
	adrp	x8, _gPassThrough@PAGE
Lloh99:
	add	x8, x8, _gPassThrough@PAGEOFF
	ldar	w8, [x8]
	cbnz	w8, LBB8_10
; %bb.1:
Lloh100:
	adrp	x8, _gTSShapeAtomic@PAGE
Lloh101:
	add	x8, x8, _gTSShapeAtomic@PAGEOFF
	ldar	w0, [x8]
Lloh102:
	adrp	x8, _gTSSizeMilliPt@PAGE
Lloh103:
	add	x8, x8, _gTSSizeMilliPt@PAGEOFF
	ldar	w8, [x8]
	scvtf	d0, w8
	mov	x8, #4636737291354636288        ; =0x4059000000000000
	fmov	d1, x8
	fdiv	d2, d0, d1
	fmov	d0, #1.00000000
	fcmp	d2, d0
	b.mi	LBB8_10
; %bb.2:
Ltmp127:
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov.16b	v3, v2
	bl	_tsp_point_in_button
Ltmp128:
; %bb.3:
	cbz	w0, LBB8_10
; %bb.4:
Lloh104:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGE
Lloh105:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGEOFF]
	stp	x20, x8, [sp]
Lloh106:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh107:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp130:
	mov	x0, sp
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov	x2, x19
	bl	_objc_msgSendSuper2
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp131:
; %bb.5:
	mov	x21, x0
	cmp	x0, x20
	csel	x20, xzr, x0, eq
	mov	x0, x20
	bl	_objc_retain
	mov	x0, x21
	bl	_objc_release
	b	LBB8_11
LBB8_6:
Ltmp132:
	b	LBB8_8
LBB8_7:
Ltmp129:
LBB8_8:
	cmp	w1, #1
	b.ne	LBB8_12
; %bb.9:
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB8_10:
	mov	x20, #0                         ; =0x0
LBB8_11:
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
	tbz	x16, #62, Ltmp2051
	brk	#0xc471
Ltmp2051:
	b	_objc_autoreleaseReturnValue
LBB8_12:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh98, Lloh99
	.loh AdrpAdd	Lloh102, Lloh103
	.loh AdrpAdd	Lloh100, Lloh101
	.loh AdrpLdr	Lloh106, Lloh107
	.loh AdrpLdr	Lloh104, Lloh105
Lfunc_end8:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table8:
Lexception8:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase8-Lttbaseref8
Lttbaseref8:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end8-Lcst_begin8
Lcst_begin8:
	.uleb128 Lfunc_begin8-Lfunc_begin8      ; >> Call Site 1 <<
	.uleb128 Ltmp127-Lfunc_begin8           ;   Call between Lfunc_begin8 and Ltmp127
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp127-Lfunc_begin8           ; >> Call Site 2 <<
	.uleb128 Ltmp128-Ltmp127                ;   Call between Ltmp127 and Ltmp128
	.uleb128 Ltmp129-Lfunc_begin8           ;     jumps to Ltmp129
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp130-Lfunc_begin8           ; >> Call Site 3 <<
	.uleb128 Ltmp131-Ltmp130                ;   Call between Ltmp130 and Ltmp131
	.uleb128 Ltmp132-Lfunc_begin8           ;     jumps to Ltmp132
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp131-Lfunc_begin8           ; >> Call Site 4 <<
	.uleb128 Lfunc_end8-Ltmp131             ;   Call between Ltmp131 and Lfunc_end8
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
Ltmp2052:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2052
Lttbase8:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tapspam_status
lCPI9_0:
	.quad	0x408f400000000000              ; double 1000
lCPI9_1:
	.quad	0x406f400000000000              ; double 250
lCPI9_2:
	.quad	0x3fa999999999999a              ; double 0.050000000000000003
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_tapspam_status
	.p2align	2
_tapspam_status:                        ; @tapspam_status
Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception9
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
	sub	sp, sp, #3488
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
Lloh108:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh109:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh110:
	ldr	x8, [x8]
	stur	x8, [x29, #-168]
Ltmp133:
	bl	_tsp_drop_stale_button
Ltmp134:
; %bb.1:
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
Lloh111:
	adrp	x22, _g_rl_ready@GOTPAGE
Lloh112:
	ldr	x22, [x22, _g_rl_ready@GOTPAGEOFF]
	ldr	w9, [x22]
Lloh113:
	adrp	x28, _g_inj_ready@GOTPAGE
Lloh114:
	ldr	x28, [x28, _g_inj_ready@GOTPAGEOFF]
	ldr	w10, [x28]
	adrp	x11, _gSessionActive@PAGE
	cmp	w8, #1
	ccmp	w9, #0, #4, eq
	ccmp	w10, #0, #4, ne
	b.eq	LBB9_8
; %bb.2:
	ldrb	w8, [x11, _gSessionActive@PAGEOFF]
	tbnz	w8, #0, LBB9_8
; %bb.3:
Ltmp135:
Lloh115:
	adrp	x0, _gMachine@PAGE
Lloh116:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_holding
Ltmp136:
; %bb.4:
	cbnz	w0, LBB9_8
; %bb.5:
Ltmp137:
	bl	_tsp_refresh_geometry
Ltmp138:
; %bb.6:
Lloh117:
	adrp	x8, _gButtonWin@PAGE
Lloh118:
	ldr	x8, [x8, _gButtonWin@PAGEOFF]
	cbz	x8, LBB9_8
; %bb.7:
Ltmp139:
	bl	_tsp_layout_button
Ltmp140:
LBB9_8:
Ltmp142:
Lloh119:
	adrp	x0, _gLock@PAGE
Lloh120:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp143:
; %bb.9:
Lloh121:
	adrp	x8, _gShared@PAGE
Lloh122:
	add	x8, x8, _gShared@PAGEOFF
	ldp	w23, w9, [x8]
	str	w9, [sp, #368]                  ; 4-byte Folded Spill
	ldp	w10, w9, [x8, #8]
	str	w10, [sp, #360]                 ; 4-byte Folded Spill
	str	w9, [sp, #328]                  ; 4-byte Folded Spill
	ldr	w24, [x8, #36]
	ldr	w9, [x8, #72]
	str	w9, [sp, #128]                  ; 4-byte Folded Spill
	ldp	d13, d12, [x8, #40]
	ldp	d11, d10, [x8, #56]
Ltmp144:
Lloh123:
	adrp	x0, _gLock@PAGE
Lloh124:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp145:
; %bb.10:
Lloh125:
	adrp	x8, _gPassThrough@PAGE
Lloh126:
	add	x8, x8, _gPassThrough@PAGEOFF
	ldar	w8, [x8]
	cmp	w8, #0
	cset	w25, ne
Lloh127:
	adrp	x8, _gTSShapeAtomic@PAGE
Lloh128:
	add	x8, x8, _gTSShapeAtomic@PAGEOFF
	ldar	wzr, [x8]
	str	xzr, [sp, #672]
	str	xzr, [sp, #664]
Lloh129:
	adrp	x8, _gRotation@PAGE
Lloh130:
	ldr	w0, [x8, _gRotation@PAGEOFF]
Lloh131:
	adrp	x8, _gNatW@PAGE
Lloh132:
	ldr	d0, [x8, _gNatW@PAGEOFF]
Lloh133:
	adrp	x8, _gNatH@PAGE
Lloh134:
	ldr	d1, [x8, _gNatH@PAGEOFF]
Ltmp147:
	add	x1, sp, #672
	add	x2, sp, #664
	bl	_ti_logical_size
Ltmp148:
; %bb.11:
	str	xzr, [sp, #656]
	str	xzr, [sp, #648]
	ldr	d0, [sp, #672]
	ldr	d1, [sp, #664]
Lloh135:
	adrp	x8, _gCfg@PAGE
Lloh136:
	ldr	d2, [x8, _gCfg@PAGEOFF]
Ltmp150:
	add	x0, sp, #656
	add	x1, sp, #648
	bl	_tsp_default_button_center
Ltmp151:
; %bb.12:
Ltmp153:
	str	w24, [sp, #136]                 ; 4-byte Folded Spill
	str	w25, [sp, #320]                 ; 4-byte Folded Spill
	bl	_touchinject_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp154:
; %bb.13:
	mov	x21, x0
	cbz	x0, LBB9_41
; %bb.14:
Lloh137:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh138:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Ltmp156:
Lloh139:
	adrp	x2, l__unnamed_cfstring_.15@PAGE
Lloh140:
	add	x2, x2, l__unnamed_cfstring_.15@PAGEOFF
	mov	x0, x21
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp157:
; %bb.15:
	mov	x20, x0
Lloh141:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh142:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp158:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp159:
; %bb.16:
Ltmp160:
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
Ltmp161:
; %bb.17:
	str	x21, [sp, #336]                 ; 8-byte Folded Spill
	tbz	w0, #0, LBB9_19
; %bb.18:
Ltmp162:
Lloh143:
	adrp	x2, l__unnamed_cfstring_.15@PAGE
Lloh144:
	add	x2, x2, l__unnamed_cfstring_.15@PAGEOFF
	mov	x0, x21
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #344]                  ; 8-byte Folded Spill
Ltmp163:
	b	LBB9_20
LBB9_19:
Lloh145:
	adrp	x8, ___NSArray0__struct@GOTPAGE
Lloh146:
	ldr	x8, [x8, ___NSArray0__struct@GOTPAGEOFF]
	str	x8, [sp, #344]                  ; 8-byte Folded Spill
LBB9_20:
Ltmp165:
	mov	x0, x20
	bl	_objc_release
Ltmp166:
; %bb.21:
Ltmp167:
Lloh147:
	adrp	x2, l__unnamed_cfstring_.20@PAGE
Lloh148:
	add	x2, x2, l__unnamed_cfstring_.20@PAGEOFF
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp168:
; %bb.22:
	mov	x20, x0
	adrp	x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp169:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp170:
; %bb.23:
Ltmp171:
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
Ltmp172:
; %bb.24:
	tbz	w0, #0, LBB9_28
; %bb.25:
Ltmp173:
Lloh149:
	adrp	x2, l__unnamed_cfstring_.20@PAGE
Lloh150:
	add	x2, x2, l__unnamed_cfstring_.20@PAGEOFF
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp174:
; %bb.26:
	mov	x21, x0
Lloh151:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.23@PAGE
Lloh152:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.23@PAGEOFF]
Ltmp175:
	bl	_objc_msgSend
Ltmp176:
; %bb.27:
Ltmp178:
	mov	x24, x0
	mov	x0, x21
	bl	_objc_release
Ltmp179:
	b	LBB9_29
LBB9_28:
	mov	x24, #0                         ; =0x0
LBB9_29:
Ltmp180:
	mov	x0, x20
	bl	_objc_release
Ltmp181:
; %bb.30:
Ltmp182:
Lloh153:
	adrp	x2, l__unnamed_cfstring_.26@PAGE
Lloh154:
	add	x2, x2, l__unnamed_cfstring_.26@PAGEOFF
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp183:
; %bb.31:
	mov	x20, x0
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp184:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp185:
; %bb.32:
Ltmp186:
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
Ltmp187:
; %bb.33:
	tbz	w0, #0, LBB9_37
; %bb.34:
Ltmp188:
Lloh155:
	adrp	x2, l__unnamed_cfstring_.26@PAGE
Lloh156:
	add	x2, x2, l__unnamed_cfstring_.26@PAGEOFF
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp189:
; %bb.35:
	mov	x19, x0
Lloh157:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh158:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
Ltmp190:
	bl	_objc_msgSend
	str	w0, [sp, #132]                  ; 4-byte Folded Spill
Ltmp191:
; %bb.36:
Ltmp193:
	mov	x0, x19
	bl	_objc_release
Ltmp194:
	b	LBB9_38
LBB9_37:
	str	wzr, [sp, #132]                 ; 4-byte Folded Spill
LBB9_38:
Ltmp195:
	mov	x0, x20
	bl	_objc_release
Ltmp196:
	b	LBB9_42
LBB9_39:
Ltmp155:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB9_446
; %bb.40:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB9_41:
	str	xzr, [sp, #336]                 ; 8-byte Folded Spill
	mov	x24, #0                         ; =0x0
	str	wzr, [sp, #132]                 ; 4-byte Folded Spill
Lloh159:
	adrp	x8, ___NSArray0__struct@GOTPAGE
Lloh160:
	ldr	x8, [x8, ___NSArray0__struct@GOTPAGEOFF]
	str	x8, [sp, #344]                  ; 8-byte Folded Spill
LBB9_42:
	adrp	x21, _gDowns@PAGE
	ldr	x8, [x21, _gDowns@PAGEOFF]
	adrp	x26, _gUps@PAGE
	ldr	x9, [x26, _gUps@PAGEOFF]
	subs	x8, x8, x9
	stp	x24, x8, [sp, #24]              ; 16-byte Folded Spill
	adrp	x17, _gPendingDown@PAGE
	cset	w9, gt
	cmp	x24, #0
	cset	w8, gt
	stp	w8, w9, [sp, #16]               ; 8-byte Folded Spill
	adrp	x27, _gIntervalSampleCount@PAGE
	ldr	w8, [x27, _gIntervalSampleCount@PAGEOFF]
	cmp	w8, #1
	b.lt	LBB9_47
; %bb.43:
	mov	w1, #0                          ; =0x0
	cmp	w8, #64
	mov	w9, #64                         ; =0x40
	csel	w8, w8, w9, lo
	mov	x9, #-4503599627370496          ; =0xfff0000000000000
	mov	w10, #1022                      ; =0x3fe
	mov	x11, #4503599627370494          ; =0xffffffffffffe
Lloh161:
	adrp	x12, lCPI9_0@PAGE
Lloh162:
	ldr	d0, [x12, lCPI9_0@PAGEOFF]
	add	x12, sp, #2952
Lloh163:
	adrp	x13, _gIntervalSamples@PAGE
Lloh164:
	add	x13, x13, _gIntervalSamples@PAGEOFF
LBB9_44:                                ; =>This Inner Loop Header: Depth=1
	ldr	d1, [x13], #8
	fmov	x14, d1
	and	x15, x14, #0x7fffffffffffffff
	add	x15, x15, x9
	lsr	x15, x15, #53
	sub	x16, x14, #1
	cmp	x14, #0
	ccmp	x15, x10, #2, ge
	ccmp	x16, x11, #0, hi
	b.hi	LBB9_46
; %bb.45:                               ;   in Loop: Header=BB9_44 Depth=1
	fdiv	d1, d0, d1
	str	d1, [x12, w1, sxtw #3]
	add	w1, w1, #1
LBB9_46:                                ;   in Loop: Header=BB9_44 Depth=1
	subs	x8, x8, #1
	b.eq	LBB9_48
	b	LBB9_44
LBB9_47:
	mov	w1, #0                          ; =0x0
LBB9_48:
Ltmp197:
	mov	x25, x28
	ldrb	w8, [x17, _gPendingDown@PAGEOFF]
	str	w8, [sp, #12]                   ; 4-byte Folded Spill
	add	x0, sp, #2952
	add	x2, sp, #608
	bl	_tsp_summarize
Ltmp198:
; %bb.49:
	ldr	w1, [x27, _gIntervalSampleCount@PAGEOFF]
Ltmp199:
Lloh165:
	adrp	x19, _gIntervalSamples@PAGE
Lloh166:
	add	x19, x19, _gIntervalSamples@PAGEOFF
	add	x2, sp, #568
	mov	x0, x19
	bl	_tsp_summarize
Ltmp200:
; %bb.50:
	adrp	x24, _gHoldSampleCount@PAGE
	ldr	w1, [x24, _gHoldSampleCount@PAGEOFF]
Ltmp201:
Lloh167:
	adrp	x20, _gHoldSamples@PAGE
Lloh168:
	add	x20, x20, _gHoldSamples@PAGEOFF
	add	x2, sp, #528
	mov	x0, x20
	bl	_tsp_summarize
Ltmp202:
; %bb.51:
	adrp	x28, _gPointSampleCount@PAGE
	ldr	w1, [x28, _gPointSampleCount@PAGEOFF]
Ltmp203:
Lloh169:
	adrp	x0, _gPointXs@PAGE
Lloh170:
	add	x0, x0, _gPointXs@PAGEOFF
	add	x2, sp, #488
	bl	_tsp_summarize
Ltmp204:
; %bb.52:
	ldr	w1, [x28, _gPointSampleCount@PAGEOFF]
Ltmp205:
Lloh171:
	adrp	x0, _gPointYs@PAGE
Lloh172:
	add	x0, x0, _gPointYs@PAGEOFF
	add	x2, sp, #448
	bl	_tsp_summarize
Ltmp206:
; %bb.53:
	ldr	w8, [x27, _gIntervalSampleCount@PAGEOFF]
	movi.2d	v8, #0000000000000000
	movi.2d	v9, #0000000000000000
	subs	w8, w8, #1
	b.lt	LBB9_55
; %bb.54:
	ldr	d9, [x19, w8, uxtw #3]
LBB9_55:
	ldr	w8, [x24, _gHoldSampleCount@PAGEOFF]
	subs	w8, w8, #1
	b.lt	LBB9_57
; %bb.56:
	ldr	d8, [x20, w8, uxtw #3]
LBB9_57:
Lloh173:
	adrp	x8, _gTaps@PAGE
Lloh174:
	ldr	x9, [x8, _gTaps@PAGEOFF]
	ldr	x8, [x21, _gDowns@PAGEOFF]
	str	x8, [sp, #120]                  ; 8-byte Folded Spill
	ldr	x8, [x26, _gUps@PAGEOFF]
	stp	x9, x8, [sp, #104]              ; 16-byte Folded Spill
Lloh175:
	adrp	x8, _gFailures@PAGE
Lloh176:
	ldr	x9, [x8, _gFailures@PAGEOFF]
Lloh177:
	adrp	x8, _gSessions@PAGE
Lloh178:
	ldr	x8, [x8, _gSessions@PAGEOFF]
	stp	x8, x9, [sp, #88]               ; 16-byte Folded Spill
Lloh179:
	adrp	x8, _gLongPressStarts@PAGE
Lloh180:
	ldr	x9, [x8, _gLongPressStarts@PAGEOFF]
Lloh181:
	adrp	x8, _gDrags@PAGE
Lloh182:
	ldr	x8, [x8, _gDrags@PAGEOFF]
	stp	x8, x9, [sp, #72]               ; 16-byte Folded Spill
Lloh183:
	adrp	x8, _gShortPresses@PAGE
Lloh184:
	ldr	x9, [x8, _gShortPresses@PAGEOFF]
Lloh185:
	adrp	x8, _gCancels@PAGE
Lloh186:
	ldr	x8, [x8, _gCancels@PAGEOFF]
	stp	x8, x9, [sp, #56]               ; 16-byte Folded Spill
Lloh187:
	adrp	x8, _gUpFails@PAGE
Lloh188:
	ldr	x9, [x8, _gUpFails@PAGEOFF]
Lloh189:
	adrp	x8, _gResidualReleases@PAGE
Lloh190:
	ldr	x8, [x8, _gResidualReleases@PAGEOFF]
	stp	x8, x9, [sp, #40]               ; 16-byte Folded Spill
Lloh191:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.29@PAGE
Lloh192:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.29@PAGEOFF]
Lloh193:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.31@PAGE
Lloh194:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.31@PAGEOFF]
Ltmp208:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #392]                  ; 8-byte Folded Spill
Ltmp209:
; %bb.58:
Lloh195:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh196:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp210:
Lloh197:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh198:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh199:
	adrp	x3, l__unnamed_cfstring_.34@PAGE
Lloh200:
	add	x3, x3, l__unnamed_cfstring_.34@PAGEOFF
	ldr	x0, [sp, #392]                  ; 8-byte Folded Reload
	str	x1, [sp, #384]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
Ltmp211:
; %bb.59:
Ltmp212:
Lloh201:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh202:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
Lloh203:
	adrp	x3, l__unnamed_cfstring_.39@PAGE
Lloh204:
	add	x3, x3, l__unnamed_cfstring_.39@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp213:
; %bb.60:
Ltmp214:
Lloh205:
	adrp	x2, l__unnamed_cfstring_.42@PAGE
Lloh206:
	add	x2, x2, l__unnamed_cfstring_.42@PAGEOFF
Lloh207:
	adrp	x3, l__unnamed_cfstring_.45@PAGE
Lloh208:
	add	x3, x3, l__unnamed_cfstring_.45@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp215:
; %bb.61:
Lloh209:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh210:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh211:
	adrp	x8, _gInstalled@PAGE
	ldrb	w2, [x8, _gInstalled@PAGEOFF]
Lloh212:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh213:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
Ltmp216:
	str	x1, [sp, #352]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp217:
; %bb.62:
Ltmp218:
	mov	x19, x0
Lloh214:
	adrp	x3, l__unnamed_cfstring_.50@PAGE
Lloh215:
	add	x3, x3, l__unnamed_cfstring_.50@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp219:
; %bb.63:
Ltmp220:
	mov	x0, x19
	bl	_objc_release
Ltmp221:
; %bb.64:
Lloh216:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh217:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w8, [x22]
	cmp	w8, #0
	ldr	w8, [x25]
	ccmp	w8, #0, #4, ne
	cset	w2, ne
Lloh218:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh219:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
Ltmp222:
	str	x1, [sp, #376]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp223:
; %bb.65:
Ltmp224:
	mov	x19, x0
Lloh220:
	adrp	x3, l__unnamed_cfstring_.55@PAGE
Lloh221:
	add	x3, x3, l__unnamed_cfstring_.55@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp225:
; %bb.66:
Ltmp226:
	mov	x0, x19
	bl	_objc_release
Ltmp227:
; %bb.67:
Lloh222:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh223:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh224:
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w2, [x8, _gEnabledPref@PAGEOFF]
Ltmp228:
	ldr	x1, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp229:
; %bb.68:
Ltmp230:
	mov	x19, x0
Lloh225:
	adrp	x3, l__unnamed_cfstring_.58@PAGE
Lloh226:
	add	x3, x3, l__unnamed_cfstring_.58@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp231:
; %bb.69:
Ltmp232:
	mov	x0, x19
	bl	_objc_release
Ltmp233:
; %bb.70:
Lloh227:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh228:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh229:
	adrp	x8, _gButtonShown@PAGE
	ldrb	w8, [x8, _gButtonShown@PAGEOFF]
Lloh230:
	adrp	x9, _gButtonWin@PAGE
Lloh231:
	ldr	x9, [x9, _gButtonWin@PAGEOFF]
	cmp	x9, #0
	csel	w2, wzr, w8, eq
Ltmp234:
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp235:
; %bb.71:
Ltmp236:
	mov	x19, x0
Lloh232:
	adrp	x3, l__unnamed_cfstring_.61@PAGE
Lloh233:
	add	x3, x3, l__unnamed_cfstring_.61@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp237:
; %bb.72:
Ltmp238:
	mov	x0, x19
	bl	_objc_release
Ltmp239:
; %bb.73:
Lloh234:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh235:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh236:
	adrp	x9, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh237:
	ldr	x0, [x9, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh238:
	ldr	d0, [x8]
	fmov	d1, #15.00000000
	fadd	d14, d0, d1
Lloh239:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh240:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp240:
	mov	x1, x27
	mov.16b	v0, v14
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp241:
; %bb.74:
Ltmp242:
	mov	x19, x0
Lloh241:
	adrp	x3, l__unnamed_cfstring_.66@PAGE
Lloh242:
	add	x3, x3, l__unnamed_cfstring_.66@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp243:
; %bb.75:
Ltmp244:
	mov	x0, x19
	bl	_objc_release
Ltmp245:
; %bb.76:
Ltmp246:
Lloh243:
	adrp	x2, l__unnamed_cfstring_.69@PAGE
Lloh244:
	add	x2, x2, l__unnamed_cfstring_.69@PAGEOFF
Lloh245:
	adrp	x3, l__unnamed_cfstring_.72@PAGE
Lloh246:
	add	x3, x3, l__unnamed_cfstring_.72@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp247:
; %bb.77:
	cmp	w23, #0
	cset	w2, ne
Lloh247:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh248:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp248:
	ldr	x1, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp249:
; %bb.78:
Ltmp250:
	mov	x19, x0
Lloh249:
	adrp	x3, l__unnamed_cfstring_.75@PAGE
Lloh250:
	add	x3, x3, l__unnamed_cfstring_.75@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp251:
; %bb.79:
	ldr	w8, [sp, #368]                  ; 4-byte Folded Reload
	cmp	w8, #0
	cset	w20, ne
Ltmp252:
	mov	x0, x19
	bl	_objc_release
Ltmp253:
; %bb.80:
Lloh251:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh252:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp254:
	ldr	x1, [sp, #352]                  ; 8-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp255:
; %bb.81:
Ltmp256:
	mov	x19, x0
Lloh253:
	adrp	x3, l__unnamed_cfstring_.78@PAGE
Lloh254:
	add	x3, x3, l__unnamed_cfstring_.78@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp257:
; %bb.82:
	ldr	w8, [sp, #360]                  ; 4-byte Folded Reload
	cmp	w8, #0
	cset	w20, eq
Ltmp258:
	mov	x0, x19
	bl	_objc_release
Ltmp259:
; %bb.83:
Lloh255:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh256:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	cbnz	w20, LBB9_85
; %bb.84:
	mov	w2, #1                          ; =0x1
	b	LBB9_87
LBB9_85:
Ltmp260:
Lloh257:
	adrp	x0, _gMachine@PAGE
Lloh258:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_spamming
Ltmp261:
; %bb.86:
	cmp	w0, #0
	cset	w2, ne
LBB9_87:
Ltmp262:
	mov	x0, x19
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp263:
; %bb.88:
Ltmp264:
	mov	x19, x0
Lloh259:
	adrp	x3, l__unnamed_cfstring_.81@PAGE
Lloh260:
	add	x3, x3, l__unnamed_cfstring_.81@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp265:
; %bb.89:
	ldr	w8, [sp, #328]                  ; 4-byte Folded Reload
	cmp	w8, #0
	cset	w20, ne
Ltmp266:
	mov	x0, x19
	bl	_objc_release
Ltmp267:
; %bb.90:
Lloh261:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh262:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp268:
	ldr	x1, [sp, #352]                  ; 8-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp269:
; %bb.91:
Ltmp270:
	mov	x19, x0
Lloh263:
	adrp	x3, l__unnamed_cfstring_.84@PAGE
Lloh264:
	add	x3, x3, l__unnamed_cfstring_.84@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp271:
; %bb.92:
Ltmp272:
	mov	x0, x19
	bl	_objc_release
Ltmp273:
; %bb.93:
Lloh265:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh266:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp274:
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	ldr	w2, [sp, #320]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp275:
; %bb.94:
Ltmp276:
	mov	x19, x0
Lloh267:
	adrp	x3, l__unnamed_cfstring_.87@PAGE
Lloh268:
	add	x3, x3, l__unnamed_cfstring_.87@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp277:
; %bb.95:
Ltmp278:
	mov	x0, x19
	bl	_objc_release
Ltmp279:
; %bb.96:
Lloh269:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh270:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
	adrp	x20, _gMachine@PAGE
	ldr	w0, [x20, _gMachine@PAGEOFF]
Ltmp280:
	bl	_tsp_state_name
Ltmp281:
; %bb.97:
	mov	x2, x0
Lloh271:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.90@PAGE
Lloh272:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.90@PAGEOFF]
Ltmp282:
	mov	x0, x19
	str	x1, [sp, #360]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp283:
; %bb.98:
Ltmp284:
	mov	x19, x0
Lloh273:
	adrp	x3, l__unnamed_cfstring_.93@PAGE
Lloh274:
	add	x3, x3, l__unnamed_cfstring_.93@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp285:
; %bb.99:
Ltmp286:
	mov	x0, x19
	bl	_objc_release
Ltmp287:
; %bb.100:
Lloh275:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh276:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w2, [x20, _gMachine@PAGEOFF]
Ltmp288:
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp289:
; %bb.101:
Ltmp290:
	mov	x19, x0
Lloh277:
	adrp	x3, l__unnamed_cfstring_.96@PAGE
Lloh278:
	add	x3, x3, l__unnamed_cfstring_.96@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp291:
; %bb.102:
Ltmp292:
	mov	x0, x19
	bl	_objc_release
Ltmp293:
; %bb.103:
Lloh279:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh280:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh281:
	adrp	x8, _gSessionActive@PAGE
	ldrb	w2, [x8, _gSessionActive@PAGEOFF]
Ltmp294:
	ldr	x1, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp295:
; %bb.104:
Ltmp296:
	mov	x19, x0
Lloh282:
	adrp	x3, l__unnamed_cfstring_.99@PAGE
Lloh283:
	add	x3, x3, l__unnamed_cfstring_.99@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp297:
; %bb.105:
Ltmp298:
	mov	x0, x19
	bl	_objc_release
Ltmp299:
; %bb.106:
Lloh284:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh285:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	adrp	x20, _gFastTimer@PAGE
	ldr	x8, [x20, _gFastTimer@PAGEOFF]
	cmp	x8, #0
	cset	w2, ne
Ltmp300:
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp301:
; %bb.107:
Ltmp302:
	mov	x19, x0
Lloh286:
	adrp	x3, l__unnamed_cfstring_.102@PAGE
Lloh287:
	add	x3, x3, l__unnamed_cfstring_.102@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp303:
; %bb.108:
Ltmp304:
	mov	x0, x19
	bl	_objc_release
Ltmp305:
; %bb.109:
Lloh288:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh289:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	x8, [x20, _gFastTimer@PAGEOFF]
Lloh290:
	adrp	x9, _gIdleTimer@PAGE
Lloh291:
	ldr	x9, [x9, _gIdleTimer@PAGEOFF]
	cmp	x9, #0
Lloh292:
	adrp	x9, lCPI9_1@PAGE
Lloh293:
	ldr	d0, [x9, lCPI9_1@PAGEOFF]
	movi.2d	v1, #0000000000000000
	fcsel	d0, d1, d0, eq
	cmp	x8, #0
	fmov	d1, #2.00000000
	fcsel	d0, d0, d1, eq
Ltmp306:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp307:
; %bb.110:
Ltmp308:
	mov	x19, x0
Lloh294:
	adrp	x3, l__unnamed_cfstring_.105@PAGE
Lloh295:
	add	x3, x3, l__unnamed_cfstring_.105@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp309:
; %bb.111:
Ltmp310:
	mov	x0, x19
	bl	_objc_release
Ltmp311:
; %bb.112:
Lloh296:
	adrp	x22, l__unnamed_cfstring_.108@PAGE
Lloh297:
	add	x22, x22, l__unnamed_cfstring_.108@PAGEOFF
	str	x22, [sp, #2920]
Lloh298:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh299:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	adrp	x24, _gButtonUx@PAGE
	ldr	d0, [x24, _gButtonUx@PAGEOFF]
Ltmp312:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp313:
; %bb.113:
	mov	x19, x0
	str	x0, [sp, #2936]
Lloh300:
	adrp	x23, l__unnamed_cfstring_.111@PAGE
Lloh301:
	add	x23, x23, l__unnamed_cfstring_.111@PAGEOFF
	str	x23, [sp, #2928]
Lloh302:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh303:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	adrp	x25, _gButtonUy@PAGE
	ldr	d0, [x25, _gButtonUy@PAGEOFF]
Ltmp314:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp315:
; %bb.114:
	mov	x20, x0
	str	x0, [sp, #2944]
Lloh304:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGE
Lloh305:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGEOFF]
Lloh306:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.114@PAGE
Lloh307:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.114@PAGEOFF]
Ltmp316:
	add	x2, sp, #2936
	add	x3, sp, #2920
	str	x1, [sp, #368]                  ; 8-byte Folded Spill
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp317:
; %bb.115:
Ltmp318:
	mov	x21, x0
Lloh308:
	adrp	x3, l__unnamed_cfstring_.117@PAGE
Lloh309:
	add	x3, x3, l__unnamed_cfstring_.117@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x21
	bl	_objc_msgSend
Ltmp319:
; %bb.116:
Ltmp320:
	mov	x0, x21
	bl	_objc_release
Ltmp321:
; %bb.117:
Ltmp322:
	mov	x0, x20
	bl	_objc_release
Ltmp323:
; %bb.118:
Ltmp324:
	mov	x0, x19
	bl	_objc_release
Ltmp325:
; %bb.119:
	str	x22, [sp, #2888]
Lloh310:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh311:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh312:
	adrp	x8, _gButtonNatX@PAGE
Lloh313:
	ldr	d0, [x8, _gButtonNatX@PAGEOFF]
Ltmp326:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp327:
; %bb.120:
	mov	x19, x0
	str	x0, [sp, #2904]
	str	x23, [sp, #2896]
Lloh314:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh315:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh316:
	adrp	x8, _gButtonNatY@PAGE
Lloh317:
	ldr	d0, [x8, _gButtonNatY@PAGEOFF]
Ltmp328:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp329:
; %bb.121:
	mov	x20, x0
	str	x0, [sp, #2912]
Lloh318:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGE
Lloh319:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGEOFF]
Ltmp330:
	add	x2, sp, #2904
	add	x3, sp, #2888
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp331:
; %bb.122:
Ltmp332:
	mov	x21, x0
Lloh320:
	adrp	x3, l__unnamed_cfstring_.120@PAGE
Lloh321:
	add	x3, x3, l__unnamed_cfstring_.120@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x21
	bl	_objc_msgSend
Ltmp333:
; %bb.123:
Ltmp335:
	mov	x0, x21
	bl	_objc_release
Ltmp336:
; %bb.124:
Ltmp337:
	mov	x0, x20
	bl	_objc_release
Ltmp338:
; %bb.125:
Ltmp339:
	mov	x0, x19
	bl	_objc_release
Ltmp340:
; %bb.126:
Lloh322:
	adrp	x8, _gCfg@PAGE
Lloh323:
	ldr	d15, [x8, _gCfg@PAGEOFF]
Lloh324:
	adrp	x8, l__unnamed_cfstring_.123@PAGE
Lloh325:
	add	x8, x8, l__unnamed_cfstring_.123@PAGEOFF
	str	x8, [sp, #2600]
	str	x22, [sp, #2568]
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x24, _gButtonUx@PAGEOFF]
Ltmp341:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
Ltmp342:
; %bb.127:
	ldr	x8, [sp, #328]                  ; 8-byte Folded Reload
	str	x8, [sp, #2584]
	str	x23, [sp, #2576]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x25, _gButtonUy@PAGEOFF]
Ltmp343:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]                  ; 8-byte Folded Spill
Ltmp344:
; %bb.128:
	ldr	x8, [sp, #320]                  ; 8-byte Folded Reload
	str	x8, [sp, #2592]
Lloh326:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGE
Lloh327:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGEOFF]
Ltmp345:
	add	x2, sp, #2584
	add	x3, sp, #2568
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp346:
; %bb.129:
	ldr	x8, [sp, #312]                  ; 8-byte Folded Reload
	str	x8, [sp, #2744]
Lloh328:
	adrp	x8, l__unnamed_cfstring_.126@PAGE
Lloh329:
	add	x8, x8, l__unnamed_cfstring_.126@PAGEOFF
	str	x8, [sp, #2608]
	str	x22, [sp, #2536]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh330:
	adrp	x8, _gButtonNatX@PAGE
Lloh331:
	ldr	d0, [x8, _gButtonNatX@PAGEOFF]
Ltmp347:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]                  ; 8-byte Folded Spill
Ltmp348:
; %bb.130:
	ldr	x8, [sp, #304]                  ; 8-byte Folded Reload
	str	x8, [sp, #2552]
	str	x23, [sp, #2544]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh332:
	adrp	x8, _gButtonNatY@PAGE
Lloh333:
	ldr	d0, [x8, _gButtonNatY@PAGEOFF]
Ltmp349:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
Ltmp350:
; %bb.131:
	ldr	x8, [sp, #296]                  ; 8-byte Folded Reload
	str	x8, [sp, #2560]
Lloh334:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGE
Lloh335:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGEOFF]
Ltmp351:
	add	x2, sp, #2552
	add	x3, sp, #2536
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
Ltmp352:
; %bb.132:
	fmov	d0, #0.50000000
	fmul	d15, d15, d0
Lloh336:
	adrp	x8, l__unnamed_cfstring_.129@PAGE
Lloh337:
	add	x8, x8, l__unnamed_cfstring_.129@PAGEOFF
	ldr	x9, [sp, #288]                  ; 8-byte Folded Reload
	str	x9, [sp, #2752]
	str	x8, [sp, #2616]
	str	x22, [sp, #2472]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x24, _gButtonUx@PAGEOFF]
	fsub	d0, d0, d15
Ltmp353:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
Ltmp354:
; %bb.133:
	ldr	x8, [sp, #280]                  ; 8-byte Folded Reload
	str	x8, [sp, #2504]
	str	x23, [sp, #2480]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x25, _gButtonUy@PAGEOFF]
	fsub	d0, d0, d15
Ltmp355:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]                  ; 8-byte Folded Spill
Ltmp356:
; %bb.134:
	ldr	x8, [sp, #272]                  ; 8-byte Folded Reload
	str	x8, [sp, #2512]
Lloh338:
	adrp	x8, l__unnamed_cfstring_.132@PAGE
Lloh339:
	add	x8, x8, l__unnamed_cfstring_.132@PAGEOFF
	str	x8, [sp, #2488]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh340:
	adrp	x8, _gCfg@PAGE
Lloh341:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp357:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]                  ; 8-byte Folded Spill
Ltmp358:
; %bb.135:
	ldr	x8, [sp, #264]                  ; 8-byte Folded Reload
	str	x8, [sp, #2520]
Lloh342:
	adrp	x8, l__unnamed_cfstring_.135@PAGE
Lloh343:
	add	x8, x8, l__unnamed_cfstring_.135@PAGEOFF
	str	x8, [sp, #2496]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh344:
	adrp	x8, _gCfg@PAGE
Lloh345:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp359:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]                  ; 8-byte Folded Spill
Ltmp360:
; %bb.136:
	ldr	x8, [sp, #256]                  ; 8-byte Folded Reload
	str	x8, [sp, #2528]
Lloh346:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGE
Lloh347:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGEOFF]
Ltmp361:
	add	x2, sp, #2504
	add	x3, sp, #2472
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]                  ; 8-byte Folded Spill
Ltmp362:
; %bb.137:
Lloh348:
	adrp	x8, l__unnamed_cfstring_.138@PAGE
Lloh349:
	add	x8, x8, l__unnamed_cfstring_.138@PAGEOFF
	ldr	x9, [sp, #248]                  ; 8-byte Folded Reload
	str	x9, [sp, #2760]
	str	x8, [sp, #2624]
	str	x22, [sp, #2408]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh350:
	adrp	x8, _gButtonNatX@PAGE
Lloh351:
	ldr	d0, [x8, _gButtonNatX@PAGEOFF]
	fsub	d0, d0, d15
Ltmp363:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #240]                  ; 8-byte Folded Spill
Ltmp364:
; %bb.138:
	ldr	x8, [sp, #240]                  ; 8-byte Folded Reload
	str	x8, [sp, #2440]
	str	x23, [sp, #2416]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh352:
	adrp	x8, _gButtonNatY@PAGE
Lloh353:
	ldr	d0, [x8, _gButtonNatY@PAGEOFF]
	fsub	d0, d0, d15
Ltmp365:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]                  ; 8-byte Folded Spill
Ltmp366:
; %bb.139:
	ldr	x8, [sp, #232]                  ; 8-byte Folded Reload
	str	x8, [sp, #2448]
Lloh354:
	adrp	x8, l__unnamed_cfstring_.132@PAGE
Lloh355:
	add	x8, x8, l__unnamed_cfstring_.132@PAGEOFF
	str	x8, [sp, #2424]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh356:
	adrp	x8, _gCfg@PAGE
Lloh357:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp367:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]                  ; 8-byte Folded Spill
Ltmp368:
; %bb.140:
	ldr	x8, [sp, #224]                  ; 8-byte Folded Reload
	str	x8, [sp, #2456]
Lloh358:
	adrp	x8, l__unnamed_cfstring_.135@PAGE
Lloh359:
	add	x8, x8, l__unnamed_cfstring_.135@PAGEOFF
	str	x8, [sp, #2432]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh360:
	adrp	x8, _gCfg@PAGE
Lloh361:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp369:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
Ltmp370:
; %bb.141:
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
	str	x8, [sp, #2464]
Lloh362:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGE
Lloh363:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGEOFF]
Ltmp371:
	add	x2, sp, #2440
	add	x3, sp, #2408
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]                  ; 8-byte Folded Spill
Ltmp372:
; %bb.142:
	ldr	x8, [sp, #208]                  ; 8-byte Folded Reload
	str	x8, [sp, #2768]
Lloh364:
	adrp	x8, l__unnamed_cfstring_.141@PAGE
Lloh365:
	add	x8, x8, l__unnamed_cfstring_.141@PAGEOFF
	str	x8, [sp, #2632]
	str	x22, [sp, #2376]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #656]
Ltmp373:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
Ltmp374:
; %bb.143:
	ldr	x8, [sp, #200]                  ; 8-byte Folded Reload
	str	x8, [sp, #2392]
	str	x23, [sp, #2384]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #648]
Ltmp375:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]                  ; 8-byte Folded Spill
Ltmp376:
; %bb.144:
	ldr	x8, [sp, #192]                  ; 8-byte Folded Reload
	str	x8, [sp, #2400]
Lloh366:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGE
Lloh367:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGEOFF]
Ltmp377:
	add	x2, sp, #2392
	add	x3, sp, #2376
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]                  ; 8-byte Folded Spill
Ltmp378:
; %bb.145:
	ldr	x8, [sp, #184]                  ; 8-byte Folded Reload
	str	x8, [sp, #2776]
Lloh368:
	adrp	x8, l__unnamed_cfstring_.144@PAGE
Lloh369:
	add	x8, x8, l__unnamed_cfstring_.144@PAGEOFF
	str	x8, [sp, #2640]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh370:
	adrp	x8, _gCfg@PAGE
Lloh371:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp379:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]                  ; 8-byte Folded Spill
Ltmp380:
; %bb.146:
	ldr	x8, [sp, #176]                  ; 8-byte Folded Reload
	str	x8, [sp, #2784]
Lloh372:
	adrp	x8, l__unnamed_cfstring_.147@PAGE
Lloh373:
	add	x8, x8, l__unnamed_cfstring_.147@PAGEOFF
	str	x8, [sp, #2648]
Lloh374:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh375:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh376:
	adrp	x8, _gCfg@PAGE+80
Lloh377:
	ldr	w0, [x8, _gCfg@PAGEOFF+80]
Ltmp381:
	bl	_tsp_shape_name
Ltmp382:
; %bb.147:
Ltmp383:
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]                  ; 8-byte Folded Spill
Ltmp384:
; %bb.148:
	ldr	x8, [sp, #168]                  ; 8-byte Folded Reload
	str	x8, [sp, #2792]
Lloh378:
	adrp	x8, l__unnamed_cfstring_.150@PAGE
Lloh379:
	add	x8, x8, l__unnamed_cfstring_.150@PAGEOFF
	str	x8, [sp, #2656]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh380:
	adrp	x8, _gCfg@PAGE+8
Lloh381:
	ldr	d0, [x8, _gCfg@PAGEOFF+8]
Ltmp385:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]                  ; 8-byte Folded Spill
Ltmp386:
; %bb.149:
	ldr	x8, [sp, #160]                  ; 8-byte Folded Reload
	str	x8, [sp, #2800]
Lloh382:
	adrp	x8, l__unnamed_cfstring_.153@PAGE
Lloh383:
	add	x8, x8, l__unnamed_cfstring_.153@PAGEOFF
	str	x8, [sp, #2664]
	ldr	x19, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh384:
	adrp	x8, _gCfg@PAGE
Lloh385:
	add	x8, x8, _gCfg@PAGEOFF
	ldr	w0, [x8, #80]
	ldr	d0, [x8]
Ltmp387:
	bl	_tsp_corner_radius
Ltmp388:
; %bb.150:
Ltmp389:
	mov	x0, x19
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]                  ; 8-byte Folded Spill
Ltmp390:
; %bb.151:
Lloh386:
	adrp	x8, l__unnamed_cfstring_.156@PAGE
Lloh387:
	add	x8, x8, l__unnamed_cfstring_.156@PAGEOFF
Lloh388:
	adrp	x9, l__unnamed_cfstring_.159@PAGE
Lloh389:
	add	x9, x9, l__unnamed_cfstring_.159@PAGEOFF
	ldr	x10, [sp, #152]                 ; 8-byte Folded Reload
	str	x10, [sp, #2808]
	str	x9, [sp, #2816]
Lloh390:
	adrp	x9, l__unnamed_cfstring_.162@PAGE
Lloh391:
	add	x9, x9, l__unnamed_cfstring_.162@PAGEOFF
Lloh392:
	adrp	x10, l__unnamed_cfstring_.165@PAGE
Lloh393:
	add	x10, x10, l__unnamed_cfstring_.165@PAGEOFF
	str	x8, [sp, #2672]
	str	x9, [sp, #2680]
	str	x10, [sp, #2824]
Lloh394:
	adrp	x8, l__unnamed_cfstring_.168@PAGE
Lloh395:
	add	x8, x8, l__unnamed_cfstring_.168@PAGEOFF
	str	x8, [sp, #2688]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp391:
	mov	x1, x27
	mov.16b	v0, v14
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
Ltmp392:
; %bb.152:
Lloh396:
	adrp	x8, l__unnamed_cfstring_.171@PAGE
Lloh397:
	add	x8, x8, l__unnamed_cfstring_.171@PAGEOFF
Lloh398:
	adrp	x9, l__unnamed_cfstring_.177@PAGE
Lloh399:
	add	x9, x9, l__unnamed_cfstring_.177@PAGEOFF
Lloh400:
	adrp	x10, l__unnamed_cfstring_.174@PAGE
Lloh401:
	add	x10, x10, l__unnamed_cfstring_.174@PAGEOFF
	ldr	w11, [sp, #136]                 ; 4-byte Folded Reload
	cmp	w11, #1
	csel	x9, x10, x9, eq
	ldr	x10, [sp, #144]                 ; 8-byte Folded Reload
	str	x10, [sp, #2832]
	str	x9, [sp, #2840]
Lloh402:
	adrp	x9, l__unnamed_cfstring_.180@PAGE
Lloh403:
	add	x9, x9, l__unnamed_cfstring_.180@PAGEOFF
	str	x8, [sp, #2696]
	str	x9, [sp, #2704]
	str	x22, [sp, #2312]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp393:
	mov	x1, x27
	mov.16b	v0, v13
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]                  ; 8-byte Folded Spill
Ltmp394:
; %bb.153:
	ldr	x8, [sp, #136]                  ; 8-byte Folded Reload
	str	x8, [sp, #2344]
	str	x23, [sp, #2320]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp395:
	mov	x1, x27
	mov.16b	v0, v12
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp396:
; %bb.154:
	mov	x19, x0
	str	x0, [sp, #2352]
Lloh404:
	adrp	x8, l__unnamed_cfstring_.132@PAGE
Lloh405:
	add	x8, x8, l__unnamed_cfstring_.132@PAGEOFF
	str	x8, [sp, #2328]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp397:
	mov	x1, x27
	mov.16b	v0, v11
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp398:
; %bb.155:
	mov	x28, x0
	str	x0, [sp, #2360]
Lloh406:
	adrp	x8, l__unnamed_cfstring_.135@PAGE
Lloh407:
	add	x8, x8, l__unnamed_cfstring_.135@PAGEOFF
	str	x8, [sp, #2336]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp399:
	mov	x1, x27
	mov.16b	v0, v10
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp400:
; %bb.156:
	mov	x23, x0
	str	x0, [sp, #2368]
Lloh408:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGE
Lloh409:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGEOFF]
Ltmp401:
	add	x2, sp, #2344
	add	x3, sp, #2312
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp402:
; %bb.157:
	mov	x24, x0
	str	x0, [sp, #2848]
Lloh410:
	adrp	x8, l__unnamed_cfstring_.183@PAGE
Lloh411:
	add	x8, x8, l__unnamed_cfstring_.183@PAGEOFF
	str	x8, [sp, #2712]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w8, [sp, #128]                  ; 4-byte Folded Reload
	cmp	w8, #0
	cset	w2, ne
Ltmp403:
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp404:
; %bb.158:
	mov	x22, x0
	str	x0, [sp, #2856]
Lloh412:
	adrp	x8, l__unnamed_cfstring_.186@PAGE
Lloh413:
	add	x8, x8, l__unnamed_cfstring_.186@PAGEOFF
	str	x8, [sp, #2720]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh414:
	adrp	x8, _gNatW@PAGE
Lloh415:
	ldr	d0, [x8, _gNatW@PAGEOFF]
Ltmp405:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp406:
; %bb.159:
	mov	x21, x0
	str	x0, [sp, #2864]
Lloh416:
	adrp	x8, l__unnamed_cfstring_.189@PAGE
Lloh417:
	add	x8, x8, l__unnamed_cfstring_.189@PAGEOFF
	str	x8, [sp, #2728]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh418:
	adrp	x8, _gNatH@PAGE
Lloh419:
	ldr	d0, [x8, _gNatH@PAGEOFF]
Ltmp407:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp408:
; %bb.160:
	mov	x26, x0
Lloh420:
	adrp	x8, l__unnamed_cfstring_.192@PAGE
Lloh421:
	add	x8, x8, l__unnamed_cfstring_.192@PAGEOFF
	str	x0, [sp, #2872]
	str	x8, [sp, #2736]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh422:
	adrp	x8, _gButtonWin@PAGE
Lloh423:
	ldr	x8, [x8, _gButtonWin@PAGEOFF]
	cmp	x8, #0
	cset	w2, ne
Ltmp409:
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp410:
; %bb.161:
	mov	x25, x0
	str	x0, [sp, #2880]
Lloh424:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGE
Lloh425:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGEOFF]
Ltmp411:
	add	x2, sp, #2744
	add	x3, sp, #2600
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	mov	w4, #18                         ; =0x12
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp412:
; %bb.162:
Ltmp413:
	mov	x20, x0
Lloh426:
	adrp	x3, l__unnamed_cfstring_.195@PAGE
Lloh427:
	add	x3, x3, l__unnamed_cfstring_.195@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
Ltmp414:
; %bb.163:
Ltmp416:
	mov	x0, x20
	bl	_objc_release
Ltmp417:
; %bb.164:
Ltmp418:
	mov	x0, x25
	bl	_objc_release
Ltmp419:
; %bb.165:
Ltmp420:
	mov	x0, x26
	bl	_objc_release
Ltmp421:
; %bb.166:
Ltmp422:
	mov	x0, x21
	bl	_objc_release
Ltmp423:
; %bb.167:
Ltmp424:
	mov	x0, x22
	bl	_objc_release
Ltmp425:
; %bb.168:
Ltmp426:
	mov	x0, x24
	bl	_objc_release
Ltmp427:
; %bb.169:
Ltmp428:
	mov	x0, x23
	bl	_objc_release
Ltmp429:
; %bb.170:
Ltmp430:
	mov	x0, x28
	bl	_objc_release
Ltmp431:
; %bb.171:
Ltmp432:
	mov	x0, x19
	bl	_objc_release
Ltmp433:
; %bb.172:
Ltmp434:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp435:
; %bb.173:
Ltmp436:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp437:
; %bb.174:
Ltmp438:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp439:
; %bb.175:
Ltmp440:
	ldr	x0, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp441:
; %bb.176:
Ltmp442:
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp443:
; %bb.177:
Ltmp444:
	ldr	x0, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp445:
; %bb.178:
Ltmp446:
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp447:
; %bb.179:
Ltmp448:
	ldr	x0, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp449:
; %bb.180:
Ltmp450:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp451:
; %bb.181:
Ltmp452:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp453:
; %bb.182:
Ltmp454:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp455:
; %bb.183:
Ltmp456:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp457:
; %bb.184:
Ltmp458:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp459:
; %bb.185:
Ltmp460:
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp461:
; %bb.186:
Ltmp462:
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp463:
; %bb.187:
Ltmp464:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp465:
; %bb.188:
Ltmp466:
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp467:
; %bb.189:
Ltmp468:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp469:
; %bb.190:
Ltmp470:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp471:
; %bb.191:
Ltmp472:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp473:
; %bb.192:
Ltmp474:
	ldr	x0, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp475:
; %bb.193:
Ltmp476:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp477:
; %bb.194:
Ltmp478:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp479:
; %bb.195:
Ltmp480:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp481:
; %bb.196:
Ltmp482:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp483:
; %bb.197:
Lloh428:
	adrp	x9, _gCfg@PAGE
Lloh429:
	add	x9, x9, _gCfg@PAGEOFF
	ldr	d10, [x9]
Lloh430:
	adrp	x8, l__unnamed_cfstring_.147@PAGE
Lloh431:
	add	x8, x8, l__unnamed_cfstring_.147@PAGEOFF
	str	x8, [sp, #2152]
Lloh432:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh433:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
	ldr	w0, [x9, #80]
Ltmp484:
	bl	_tsp_shape_name
Ltmp485:
	adrp	x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
; %bb.198:
Ltmp486:
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
Ltmp487:
; %bb.199:
	ldr	x8, [sp, #328]                  ; 8-byte Folded Reload
	str	x8, [sp, #2232]
Lloh434:
	adrp	x8, l__unnamed_cfstring_.144@PAGE
Lloh435:
	add	x8, x8, l__unnamed_cfstring_.144@PAGEOFF
	str	x8, [sp, #2160]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh436:
	adrp	x8, _gCfg@PAGE
Lloh437:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp488:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp489:
; %bb.200:
	mov	x20, x0
	str	x0, [sp, #2240]
Lloh438:
	adrp	x8, l__unnamed_cfstring_.132@PAGE
Lloh439:
	add	x8, x8, l__unnamed_cfstring_.132@PAGEOFF
	str	x8, [sp, #2168]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh440:
	adrp	x8, _gCfg@PAGE
Lloh441:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp490:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp491:
; %bb.201:
	mov	x23, x0
	str	x0, [sp, #2248]
Lloh442:
	adrp	x8, l__unnamed_cfstring_.135@PAGE
Lloh443:
	add	x8, x8, l__unnamed_cfstring_.135@PAGEOFF
	str	x8, [sp, #2176]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh444:
	adrp	x8, _gCfg@PAGE
Lloh445:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp492:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp493:
; %bb.202:
	mov	x24, x0
Lloh446:
	adrp	x8, l__unnamed_cfstring_.198@PAGE
Lloh447:
	add	x8, x8, l__unnamed_cfstring_.198@PAGEOFF
	str	x0, [sp, #2256]
	str	x8, [sp, #2184]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh448:
	adrp	x8, _gCfg@PAGE
Lloh449:
	ldr	d0, [x8, _gCfg@PAGEOFF]
	fmov	d11, #0.50000000
	fmul	d0, d0, d11
Ltmp494:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp495:
; %bb.203:
	mov	x25, x0
Lloh450:
	adrp	x8, lCPI9_2@PAGE
Lloh451:
	ldr	d0, [x8, lCPI9_2@PAGEOFF]
	fmul	d0, d10, d0
	fmov	d1, #1.50000000
	fminnm	d10, d0, d1
Lloh452:
	adrp	x8, l__unnamed_cfstring_.201@PAGE
Lloh453:
	add	x8, x8, l__unnamed_cfstring_.201@PAGEOFF
	str	x0, [sp, #2264]
	str	x8, [sp, #2192]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh454:
	adrp	x8, _gCfg@PAGE
Lloh455:
	ldr	d0, [x8, _gCfg@PAGEOFF]
	fmul	d0, d0, d11
	fsub	d0, d0, d10
Ltmp496:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp497:
; %bb.204:
	mov	x26, x0
	str	x0, [sp, #2272]
Lloh456:
	adrp	x8, l__unnamed_cfstring_.204@PAGE
Lloh457:
	add	x8, x8, l__unnamed_cfstring_.204@PAGEOFF
	str	x8, [sp, #2200]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh458:
	adrp	x8, _gCfg@PAGE
Lloh459:
	ldr	d0, [x8, _gCfg@PAGEOFF]
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	fsub	d0, d0, d10
Ltmp498:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp499:
; %bb.205:
	mov	x22, x0
	str	x0, [sp, #2280]
Lloh460:
	adrp	x8, l__unnamed_cfstring_.207@PAGE
Lloh461:
	add	x8, x8, l__unnamed_cfstring_.207@PAGEOFF
	str	x8, [sp, #2208]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp500:
	mov	x1, x27
	mov.16b	v0, v10
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp501:
; %bb.206:
	mov	x21, x0
	str	x0, [sp, #2288]
Lloh462:
	adrp	x8, l__unnamed_cfstring_.153@PAGE
Lloh463:
	add	x8, x8, l__unnamed_cfstring_.153@PAGEOFF
	str	x8, [sp, #2216]
	ldr	x19, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh464:
	adrp	x8, _gCfg@PAGE
Lloh465:
	add	x8, x8, _gCfg@PAGEOFF
	ldr	w0, [x8, #80]
	ldr	d0, [x8]
Ltmp502:
	bl	_tsp_corner_radius
Ltmp503:
; %bb.207:
Ltmp504:
	mov	x0, x19
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp505:
; %bb.208:
	mov	x28, x0
Lloh466:
	adrp	x8, l__unnamed_cfstring_.210@PAGE
Lloh467:
	add	x8, x8, l__unnamed_cfstring_.210@PAGEOFF
	str	x8, [sp, #2224]
Lloh468:
	adrp	x8, l__unnamed_cfstring_.219@PAGE
Lloh469:
	add	x8, x8, l__unnamed_cfstring_.219@PAGEOFF
Lloh470:
	adrp	x9, _gCfg@PAGE+80
Lloh471:
	ldr	w9, [x9, _gCfg@PAGEOFF+80]
Lloh472:
	adrp	x10, l__unnamed_cfstring_.216@PAGE
Lloh473:
	add	x10, x10, l__unnamed_cfstring_.216@PAGEOFF
	cmp	w9, #1
Lloh474:
	adrp	x11, l__unnamed_cfstring_.213@PAGE
Lloh475:
	add	x11, x11, l__unnamed_cfstring_.213@PAGEOFF
	csel	x8, x10, x8, eq
	cmp	w9, #0
	csel	x8, x11, x8, eq
	str	x0, [sp, #2296]
	str	x8, [sp, #2304]
Lloh476:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGE
Lloh477:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGEOFF]
Ltmp506:
	add	x2, sp, #2232
	add	x3, sp, #2152
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	mov	w4, #10                         ; =0xa
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp507:
; %bb.209:
Ltmp508:
	mov	x19, x0
Lloh478:
	adrp	x3, l__unnamed_cfstring_.222@PAGE
Lloh479:
	add	x3, x3, l__unnamed_cfstring_.222@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp509:
; %bb.210:
Ltmp510:
	mov	x0, x19
	bl	_objc_release
Ltmp511:
; %bb.211:
Ltmp512:
	mov	x0, x28
	bl	_objc_release
Ltmp513:
; %bb.212:
Ltmp514:
	mov	x0, x21
	bl	_objc_release
Ltmp515:
; %bb.213:
Ltmp516:
	mov	x0, x22
	bl	_objc_release
Ltmp517:
; %bb.214:
Ltmp518:
	mov	x0, x26
	bl	_objc_release
Ltmp519:
; %bb.215:
Ltmp520:
	mov	x0, x25
	bl	_objc_release
Ltmp521:
; %bb.216:
Ltmp522:
	mov	x0, x24
	bl	_objc_release
Ltmp523:
; %bb.217:
Ltmp524:
	mov	x0, x23
	bl	_objc_release
Ltmp525:
; %bb.218:
Ltmp526:
	mov	x0, x20
	bl	_objc_release
Ltmp527:
; %bb.219:
Ltmp528:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp529:
; %bb.220:
Lloh480:
	adrp	x8, l__unnamed_cfstring_.58@PAGE
Lloh481:
	add	x8, x8, l__unnamed_cfstring_.58@PAGEOFF
	str	x8, [sp, #1768]
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w2, [x8, _gEnabledPref@PAGEOFF]
Ltmp530:
	ldr	x1, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
Ltmp531:
; %bb.221:
	ldr	x8, [sp, #328]                  ; 8-byte Folded Reload
	str	x8, [sp, #1960]
Lloh482:
	adrp	x8, l__unnamed_cfstring_.225@PAGE
Lloh483:
	add	x8, x8, l__unnamed_cfstring_.225@PAGEOFF
	str	x8, [sp, #1776]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh484:
	adrp	x8, _gButtonNatX@PAGE
Lloh485:
	ldr	d0, [x8, _gButtonNatX@PAGEOFF]
Ltmp532:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]                  ; 8-byte Folded Spill
Ltmp533:
; %bb.222:
	ldr	x8, [sp, #320]                  ; 8-byte Folded Reload
	str	x8, [sp, #1968]
Lloh486:
	adrp	x8, l__unnamed_cfstring_.228@PAGE
Lloh487:
	add	x8, x8, l__unnamed_cfstring_.228@PAGEOFF
	str	x8, [sp, #1784]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh488:
	adrp	x8, _gButtonNatY@PAGE
Lloh489:
	ldr	d0, [x8, _gButtonNatY@PAGEOFF]
Ltmp534:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp535:
; %bb.223:
	ldr	x8, [sp, #312]                  ; 8-byte Folded Reload
	str	x8, [sp, #1976]
Lloh490:
	adrp	x8, l__unnamed_cfstring_.231@PAGE
Lloh491:
	add	x8, x8, l__unnamed_cfstring_.231@PAGEOFF
	str	x8, [sp, #1792]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	adrp	x8, _gHasSavedPos@PAGE
	ldrb	w2, [x8, _gHasSavedPos@PAGEOFF]
Ltmp536:
	ldr	x1, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]                  ; 8-byte Folded Spill
Ltmp537:
; %bb.224:
	ldr	x8, [sp, #304]                  ; 8-byte Folded Reload
	str	x8, [sp, #1984]
Lloh492:
	adrp	x8, l__unnamed_cfstring_.234@PAGE
Lloh493:
	add	x8, x8, l__unnamed_cfstring_.234@PAGEOFF
	str	x8, [sp, #1800]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh494:
	adrp	x8, _gCfg@PAGE
Lloh495:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp538:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
Ltmp539:
; %bb.225:
	ldr	x8, [sp, #296]                  ; 8-byte Folded Reload
	str	x8, [sp, #1992]
Lloh496:
	adrp	x8, l__unnamed_cfstring_.147@PAGE
Lloh497:
	add	x8, x8, l__unnamed_cfstring_.147@PAGEOFF
	str	x8, [sp, #1808]
Lloh498:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh499:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh500:
	adrp	x8, _gCfg@PAGE+80
Lloh501:
	ldr	w0, [x8, _gCfg@PAGEOFF+80]
Ltmp540:
	bl	_tsp_shape_name
Ltmp541:
; %bb.226:
Ltmp542:
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #360]                  ; 8-byte Folded Spill
Ltmp543:
; %bb.227:
	ldr	x8, [sp, #360]                  ; 8-byte Folded Reload
	str	x8, [sp, #2000]
Lloh502:
	adrp	x8, l__unnamed_cfstring_.150@PAGE
Lloh503:
	add	x8, x8, l__unnamed_cfstring_.150@PAGEOFF
	str	x8, [sp, #1816]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh504:
	adrp	x8, _gCfg@PAGE+8
Lloh505:
	ldr	d0, [x8, _gCfg@PAGEOFF+8]
Ltmp544:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
Ltmp545:
; %bb.228:
	ldr	x8, [sp, #288]                  ; 8-byte Folded Reload
	str	x8, [sp, #2008]
Lloh506:
	adrp	x8, l__unnamed_cfstring_.237@PAGE
Lloh507:
	add	x8, x8, l__unnamed_cfstring_.237@PAGEOFF
	str	x8, [sp, #1824]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh508:
	adrp	x8, _gCfg@PAGE+16
Lloh509:
	ldr	d0, [x8, _gCfg@PAGEOFF+16]
Ltmp546:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
Ltmp547:
; %bb.229:
	ldr	x8, [sp, #280]                  ; 8-byte Folded Reload
	str	x8, [sp, #2016]
Lloh510:
	adrp	x8, l__unnamed_cfstring_.240@PAGE
Lloh511:
	add	x8, x8, l__unnamed_cfstring_.240@PAGEOFF
	str	x8, [sp, #1832]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh512:
	adrp	x8, _gCfg@PAGE+24
Lloh513:
	ldr	d0, [x8, _gCfg@PAGEOFF+24]
Ltmp548:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]                  ; 8-byte Folded Spill
Ltmp549:
; %bb.230:
	ldr	x8, [sp, #272]                  ; 8-byte Folded Reload
	str	x8, [sp, #2024]
Lloh514:
	adrp	x8, l__unnamed_cfstring_.243@PAGE
Lloh515:
	add	x8, x8, l__unnamed_cfstring_.243@PAGEOFF
	str	x8, [sp, #1840]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh516:
	adrp	x8, _gCfg@PAGE+32
Lloh517:
	ldr	d0, [x8, _gCfg@PAGEOFF+32]
Ltmp550:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]                  ; 8-byte Folded Spill
Ltmp551:
; %bb.231:
	ldr	x8, [sp, #264]                  ; 8-byte Folded Reload
	str	x8, [sp, #2032]
Lloh518:
	adrp	x8, l__unnamed_cfstring_.246@PAGE
Lloh519:
	add	x8, x8, l__unnamed_cfstring_.246@PAGEOFF
	str	x8, [sp, #1848]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	adrp	x19, _gCfg@PAGE+40
	ldr	d0, [x19, _gCfg@PAGEOFF+40]
Ltmp552:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]                  ; 8-byte Folded Spill
Ltmp553:
; %bb.232:
	ldr	x8, [sp, #256]                  ; 8-byte Folded Reload
	str	x8, [sp, #2040]
Lloh520:
	adrp	x8, l__unnamed_cfstring_.249@PAGE
Lloh521:
	add	x8, x8, l__unnamed_cfstring_.249@PAGEOFF
	str	x8, [sp, #1856]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x19, _gCfg@PAGEOFF+40]
Ltmp554:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp555:
; %bb.233:
	mov	x26, x0
	str	x0, [sp, #2048]
Lloh522:
	adrp	x8, l__unnamed_cfstring_.252@PAGE
Lloh523:
	add	x8, x8, l__unnamed_cfstring_.252@PAGEOFF
	str	x8, [sp, #1864]
	ldr	x19, [x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp556:
Lloh524:
	adrp	x0, _gCfg@PAGE
Lloh525:
	add	x0, x0, _gCfg@PAGEOFF
	bl	_tsp_rate_lower_hz
Ltmp557:
; %bb.234:
Ltmp558:
	mov	x0, x19
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp559:
; %bb.235:
	mov	x28, x0
	str	x0, [sp, #2056]
Lloh526:
	adrp	x8, l__unnamed_cfstring_.255@PAGE
Lloh527:
	add	x8, x8, l__unnamed_cfstring_.255@PAGEOFF
	str	x8, [sp, #1872]
	ldr	x19, [x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp560:
Lloh528:
	adrp	x0, _gCfg@PAGE
Lloh529:
	add	x0, x0, _gCfg@PAGEOFF
	bl	_tsp_rate_upper_hz
Ltmp561:
; %bb.236:
Ltmp562:
	mov	x0, x19
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp563:
; %bb.237:
	mov	x23, x0
	str	x0, [sp, #2064]
Lloh530:
	adrp	x8, l__unnamed_cfstring_.258@PAGE
Lloh531:
	add	x8, x8, l__unnamed_cfstring_.258@PAGEOFF
	str	x8, [sp, #1880]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh532:
	adrp	x8, _gCfg@PAGE+48
Lloh533:
	ldr	d0, [x8, _gCfg@PAGEOFF+48]
Ltmp564:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp565:
; %bb.238:
	mov	x19, x0
	str	x0, [sp, #2072]
Lloh534:
	adrp	x8, l__unnamed_cfstring_.261@PAGE
Lloh535:
	add	x8, x8, l__unnamed_cfstring_.261@PAGEOFF
	str	x8, [sp, #1888]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh536:
	adrp	x8, _gCfg@PAGE+56
Lloh537:
	ldr	d0, [x8, _gCfg@PAGEOFF+56]
Ltmp566:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp567:
; %bb.239:
	mov	x20, x0
	str	x0, [sp, #2080]
Lloh538:
	adrp	x8, l__unnamed_cfstring_.264@PAGE
Lloh539:
	add	x8, x8, l__unnamed_cfstring_.264@PAGEOFF
	str	x8, [sp, #1896]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh540:
	adrp	x8, _gCfg@PAGE+64
Lloh541:
	ldr	d0, [x8, _gCfg@PAGEOFF+64]
Ltmp568:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp569:
; %bb.240:
	mov	x22, x0
	str	x0, [sp, #2088]
Lloh542:
	adrp	x8, l__unnamed_cfstring_.267@PAGE
Lloh543:
	add	x8, x8, l__unnamed_cfstring_.267@PAGEOFF
	str	x8, [sp, #1904]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh544:
	adrp	x8, _gCfg@PAGE+72
Lloh545:
	ldr	d0, [x8, _gCfg@PAGEOFF+72]
Ltmp570:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp571:
; %bb.241:
	mov	x21, x0
	str	x0, [sp, #2096]
Lloh546:
	adrp	x8, l__unnamed_cfstring_.270@PAGE
Lloh547:
	add	x8, x8, l__unnamed_cfstring_.270@PAGEOFF
	str	x8, [sp, #1912]
	ldr	x24, [x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp572:
Lloh548:
	adrp	x0, _gCfg@PAGE
Lloh549:
	add	x0, x0, _gCfg@PAGEOFF
	bl	_tsp_effective_max_hold_ms
Ltmp573:
; %bb.242:
Ltmp574:
	mov	x0, x24
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp575:
; %bb.243:
	mov	x24, x0
Lloh550:
	adrp	x8, l__unnamed_nsarray_@PAGE
Lloh551:
	add	x8, x8, l__unnamed_nsarray_@PAGEOFF
	str	x0, [sp, #2104]
	str	x8, [sp, #2112]
Lloh552:
	adrp	x8, l__unnamed_cfstring_.273@PAGE
Lloh553:
	add	x8, x8, l__unnamed_cfstring_.273@PAGEOFF
Lloh554:
	adrp	x9, l__unnamed_cfstring_.291@PAGE
Lloh555:
	add	x9, x9, l__unnamed_cfstring_.291@PAGEOFF
	str	x8, [sp, #1920]
	str	x9, [sp, #1928]
Lloh556:
	adrp	x8, l__unnamed_nsarray_.298@PAGE
Lloh557:
	add	x8, x8, l__unnamed_nsarray_.298@PAGEOFF
Lloh558:
	adrp	x9, l__unnamed_cfstring_.301@PAGE
Lloh559:
	add	x9, x9, l__unnamed_cfstring_.301@PAGEOFF
Lloh560:
	adrp	x10, l__unnamed_nsdictionary_@PAGE
Lloh561:
	add	x10, x10, l__unnamed_nsdictionary_@PAGEOFF
	str	x8, [sp, #2120]
	str	x10, [sp, #2128]
Lloh562:
	adrp	x8, l__unnamed_cfstring_.316@PAGE
Lloh563:
	add	x8, x8, l__unnamed_cfstring_.316@PAGEOFF
	str	x9, [sp, #1936]
	str	x8, [sp, #1944]
Lloh564:
	adrp	x8, l__unnamed_nsdictionary_.322@PAGE
Lloh565:
	add	x8, x8, l__unnamed_nsdictionary_.322@PAGEOFF
Lloh566:
	adrp	x9, l__unnamed_cfstring_.325@PAGE
Lloh567:
	add	x9, x9, l__unnamed_cfstring_.325@PAGEOFF
	str	x9, [sp, #1952]
Lloh568:
	adrp	x9, l__unnamed_nsarray_.337@PAGE
Lloh569:
	add	x9, x9, l__unnamed_nsarray_.337@PAGEOFF
	str	x8, [sp, #2136]
	str	x9, [sp, #2144]
Lloh570:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGE
Lloh571:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGEOFF]
Ltmp576:
	add	x2, sp, #1960
	add	x3, sp, #1768
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	mov	w4, #24                         ; =0x18
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp577:
; %bb.244:
Ltmp578:
	mov	x25, x0
Lloh572:
	adrp	x3, l__unnamed_cfstring_.340@PAGE
Lloh573:
	add	x3, x3, l__unnamed_cfstring_.340@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x25
	bl	_objc_msgSend
Ltmp579:
; %bb.245:
Ltmp580:
	mov	x0, x25
	bl	_objc_release
Ltmp581:
; %bb.246:
Ltmp582:
	mov	x0, x24
	bl	_objc_release
Ltmp583:
; %bb.247:
Ltmp584:
	mov	x0, x21
	bl	_objc_release
Ltmp585:
; %bb.248:
Ltmp586:
	mov	x0, x22
	bl	_objc_release
Ltmp587:
; %bb.249:
Ltmp588:
	mov	x0, x20
	bl	_objc_release
Ltmp589:
; %bb.250:
Ltmp590:
	mov	x0, x19
	bl	_objc_release
Ltmp591:
; %bb.251:
Ltmp592:
	mov	x0, x23
	bl	_objc_release
Ltmp593:
; %bb.252:
Ltmp594:
	mov	x0, x28
	bl	_objc_release
Ltmp595:
; %bb.253:
Ltmp596:
	mov	x0, x26
	bl	_objc_release
Ltmp597:
; %bb.254:
Ltmp598:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp599:
; %bb.255:
Ltmp600:
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp601:
; %bb.256:
Ltmp602:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp603:
; %bb.257:
Ltmp604:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp605:
; %bb.258:
Ltmp606:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp607:
; %bb.259:
Ltmp608:
	ldr	x0, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp609:
; %bb.260:
Ltmp610:
	ldr	x0, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp611:
; %bb.261:
Ltmp612:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp613:
; %bb.262:
Ltmp614:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp615:
; %bb.263:
Ltmp616:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp617:
; %bb.264:
Ltmp618:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp619:
; %bb.265:
Lloh574:
	adrp	x8, l__unnamed_cfstring_.343@PAGE
Lloh575:
	add	x8, x8, l__unnamed_cfstring_.343@PAGEOFF
	str	x8, [sp, #1592]
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh576:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.345@PAGE
Lloh577:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.345@PAGEOFF]
Ltmp620:
	str	x1, [sp, #360]                  ; 8-byte Folded Spill
	ldr	x2, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
Ltmp621:
; %bb.266:
	ldr	x8, [sp, #328]                  ; 8-byte Folded Reload
	str	x8, [sp, #1680]
Lloh578:
	adrp	x8, l__unnamed_cfstring_.348@PAGE
Lloh579:
	add	x8, x8, l__unnamed_cfstring_.348@PAGEOFF
	str	x8, [sp, #1600]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp622:
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]                  ; 8-byte Folded Spill
Ltmp623:
; %bb.267:
	ldr	x8, [sp, #320]                  ; 8-byte Folded Reload
	str	x8, [sp, #1688]
Lloh580:
	adrp	x8, l__unnamed_cfstring_.351@PAGE
Lloh581:
	add	x8, x8, l__unnamed_cfstring_.351@PAGEOFF
	str	x8, [sp, #1608]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp624:
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp625:
; %bb.268:
	ldr	x8, [sp, #312]                  ; 8-byte Folded Reload
	str	x8, [sp, #1696]
Lloh582:
	adrp	x8, l__unnamed_cfstring_.354@PAGE
Lloh583:
	add	x8, x8, l__unnamed_cfstring_.354@PAGEOFF
	str	x8, [sp, #1616]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp626:
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp627:
; %bb.269:
	mov	x25, x0
	str	x0, [sp, #1704]
Lloh584:
	adrp	x8, l__unnamed_cfstring_.357@PAGE
Lloh585:
	add	x8, x8, l__unnamed_cfstring_.357@PAGEOFF
	str	x8, [sp, #1624]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp628:
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp629:
; %bb.270:
	mov	x26, x0
	str	x0, [sp, #1712]
Lloh586:
	adrp	x8, l__unnamed_cfstring_.360@PAGE
Lloh587:
	add	x8, x8, l__unnamed_cfstring_.360@PAGEOFF
	str	x8, [sp, #1632]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp630:
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp631:
; %bb.271:
	mov	x28, x0
	str	x0, [sp, #1720]
Lloh588:
	adrp	x8, l__unnamed_cfstring_.363@PAGE
Lloh589:
	add	x8, x8, l__unnamed_cfstring_.363@PAGEOFF
	str	x8, [sp, #1640]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp632:
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp633:
; %bb.272:
	mov	x22, x0
	str	x0, [sp, #1728]
Lloh590:
	adrp	x8, l__unnamed_cfstring_.366@PAGE
Lloh591:
	add	x8, x8, l__unnamed_cfstring_.366@PAGEOFF
	str	x8, [sp, #1648]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp634:
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp635:
; %bb.273:
	mov	x21, x0
	str	x0, [sp, #1736]
Lloh592:
	adrp	x8, l__unnamed_cfstring_.369@PAGE
Lloh593:
	add	x8, x8, l__unnamed_cfstring_.369@PAGEOFF
	str	x8, [sp, #1656]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp636:
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp637:
; %bb.274:
	mov	x19, x0
	str	x0, [sp, #1744]
Lloh594:
	adrp	x8, l__unnamed_cfstring_.372@PAGE
Lloh595:
	add	x8, x8, l__unnamed_cfstring_.372@PAGEOFF
	str	x8, [sp, #1664]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp638:
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp639:
; %bb.275:
	mov	x20, x0
	str	x0, [sp, #1752]
Lloh596:
	adrp	x8, l__unnamed_cfstring_.375@PAGE
Lloh597:
	add	x8, x8, l__unnamed_cfstring_.375@PAGEOFF
	str	x8, [sp, #1672]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp640:
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp641:
; %bb.276:
	mov	x24, x0
	str	x0, [sp, #1760]
Lloh598:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGE
Lloh599:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGEOFF]
Ltmp642:
	add	x2, sp, #1680
	add	x3, sp, #1592
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	mov	w4, #11                         ; =0xb
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp643:
; %bb.277:
Ltmp644:
	mov	x23, x0
Lloh600:
	adrp	x3, l__unnamed_cfstring_.378@PAGE
Lloh601:
	add	x3, x3, l__unnamed_cfstring_.378@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x23
	bl	_objc_msgSend
Ltmp645:
; %bb.278:
Ltmp646:
	mov	x0, x23
	bl	_objc_release
Ltmp647:
; %bb.279:
Ltmp648:
	mov	x0, x24
	bl	_objc_release
Ltmp649:
; %bb.280:
Ltmp650:
	mov	x0, x20
	bl	_objc_release
Ltmp651:
; %bb.281:
Ltmp652:
	mov	x0, x19
	bl	_objc_release
Ltmp653:
; %bb.282:
Ltmp654:
	mov	x0, x21
	bl	_objc_release
Ltmp655:
; %bb.283:
Ltmp656:
	mov	x0, x22
	bl	_objc_release
Ltmp657:
; %bb.284:
Ltmp658:
	mov	x0, x28
	bl	_objc_release
Ltmp659:
; %bb.285:
Ltmp660:
	mov	x0, x26
	bl	_objc_release
Ltmp661:
; %bb.286:
Ltmp662:
	mov	x0, x25
	bl	_objc_release
Ltmp663:
; %bb.287:
Ltmp664:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp665:
; %bb.288:
Ltmp666:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp667:
; %bb.289:
Ltmp668:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp669:
; %bb.290:
Lloh602:
	adrp	x8, l__unnamed_cfstring_.381@PAGE
Lloh603:
	add	x8, x8, l__unnamed_cfstring_.381@PAGEOFF
	str	x8, [sp, #1096]
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w2, [sp, #608]
Ltmp670:
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
Ltmp671:
; %bb.291:
	ldr	x8, [sp, #328]                  ; 8-byte Folded Reload
	str	x8, [sp, #1344]
Lloh604:
	adrp	x8, l__unnamed_cfstring_.384@PAGE
Lloh605:
	add	x8, x8, l__unnamed_cfstring_.384@PAGEOFF
	str	x8, [sp, #1104]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #632]
Ltmp672:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]                  ; 8-byte Folded Spill
Ltmp673:
; %bb.292:
	ldr	x8, [sp, #320]                  ; 8-byte Folded Reload
	str	x8, [sp, #1352]
Lloh606:
	adrp	x8, l__unnamed_cfstring_.387@PAGE
Lloh607:
	add	x8, x8, l__unnamed_cfstring_.387@PAGEOFF
	str	x8, [sp, #1112]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #616]
Ltmp674:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp675:
; %bb.293:
	ldr	x8, [sp, #312]                  ; 8-byte Folded Reload
	str	x8, [sp, #1360]
Lloh608:
	adrp	x8, l__unnamed_cfstring_.390@PAGE
Lloh609:
	add	x8, x8, l__unnamed_cfstring_.390@PAGEOFF
	str	x8, [sp, #1120]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #624]
Ltmp676:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]                  ; 8-byte Folded Spill
Ltmp677:
; %bb.294:
	ldr	x8, [sp, #304]                  ; 8-byte Folded Reload
	str	x8, [sp, #1368]
Lloh610:
	adrp	x8, l__unnamed_cfstring_.393@PAGE
Lloh611:
	add	x8, x8, l__unnamed_cfstring_.393@PAGEOFF
	str	x8, [sp, #1128]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #640]
Ltmp678:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
Ltmp679:
; %bb.295:
	ldr	x8, [sp, #296]                  ; 8-byte Folded Reload
	str	x8, [sp, #1376]
Lloh612:
	adrp	x8, l__unnamed_cfstring_.396@PAGE
Lloh613:
	add	x8, x8, l__unnamed_cfstring_.396@PAGEOFF
	str	x8, [sp, #1136]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w2, [sp, #568]
Ltmp680:
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
Ltmp681:
; %bb.296:
	ldr	x8, [sp, #288]                  ; 8-byte Folded Reload
	str	x8, [sp, #1384]
Lloh614:
	adrp	x8, l__unnamed_cfstring_.399@PAGE
Lloh615:
	add	x8, x8, l__unnamed_cfstring_.399@PAGEOFF
	str	x8, [sp, #1144]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #592]
Ltmp682:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
Ltmp683:
; %bb.297:
	ldr	x8, [sp, #280]                  ; 8-byte Folded Reload
	str	x8, [sp, #1392]
Lloh616:
	adrp	x8, l__unnamed_cfstring_.402@PAGE
Lloh617:
	add	x8, x8, l__unnamed_cfstring_.402@PAGEOFF
	str	x8, [sp, #1152]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #576]
Ltmp684:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]                  ; 8-byte Folded Spill
Ltmp685:
; %bb.298:
	ldr	x8, [sp, #272]                  ; 8-byte Folded Reload
	str	x8, [sp, #1400]
Lloh618:
	adrp	x8, l__unnamed_cfstring_.405@PAGE
Lloh619:
	add	x8, x8, l__unnamed_cfstring_.405@PAGEOFF
	str	x8, [sp, #1160]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #584]
Ltmp686:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]                  ; 8-byte Folded Spill
Ltmp687:
; %bb.299:
	ldr	x8, [sp, #264]                  ; 8-byte Folded Reload
	str	x8, [sp, #1408]
Lloh620:
	adrp	x8, l__unnamed_cfstring_.408@PAGE
Lloh621:
	add	x8, x8, l__unnamed_cfstring_.408@PAGEOFF
	str	x8, [sp, #1168]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #600]
Ltmp688:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]                  ; 8-byte Folded Spill
Ltmp689:
; %bb.300:
	ldr	x8, [sp, #256]                  ; 8-byte Folded Reload
	str	x8, [sp, #1416]
Lloh622:
	adrp	x8, l__unnamed_cfstring_.411@PAGE
Lloh623:
	add	x8, x8, l__unnamed_cfstring_.411@PAGEOFF
	str	x8, [sp, #1176]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp690:
	mov	x1, x27
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]                  ; 8-byte Folded Spill
Ltmp691:
; %bb.301:
	ldr	x8, [sp, #248]                  ; 8-byte Folded Reload
	str	x8, [sp, #1424]
Lloh624:
	adrp	x8, l__unnamed_cfstring_.414@PAGE
Lloh625:
	add	x8, x8, l__unnamed_cfstring_.414@PAGEOFF
	str	x8, [sp, #1184]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w2, [sp, #528]
Ltmp692:
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #240]                  ; 8-byte Folded Spill
Ltmp693:
; %bb.302:
	ldr	x8, [sp, #240]                  ; 8-byte Folded Reload
	str	x8, [sp, #1432]
Lloh626:
	adrp	x8, l__unnamed_cfstring_.417@PAGE
Lloh627:
	add	x8, x8, l__unnamed_cfstring_.417@PAGEOFF
	str	x8, [sp, #1192]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #552]
Ltmp694:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]                  ; 8-byte Folded Spill
Ltmp695:
; %bb.303:
	ldr	x8, [sp, #232]                  ; 8-byte Folded Reload
	str	x8, [sp, #1440]
Lloh628:
	adrp	x8, l__unnamed_cfstring_.420@PAGE
Lloh629:
	add	x8, x8, l__unnamed_cfstring_.420@PAGEOFF
	str	x8, [sp, #1200]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #536]
Ltmp696:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]                  ; 8-byte Folded Spill
Ltmp697:
; %bb.304:
	ldr	x8, [sp, #224]                  ; 8-byte Folded Reload
	str	x8, [sp, #1448]
Lloh630:
	adrp	x8, l__unnamed_cfstring_.423@PAGE
Lloh631:
	add	x8, x8, l__unnamed_cfstring_.423@PAGEOFF
	str	x8, [sp, #1208]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #544]
Ltmp698:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
Ltmp699:
; %bb.305:
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
	str	x8, [sp, #1456]
Lloh632:
	adrp	x8, l__unnamed_cfstring_.426@PAGE
Lloh633:
	add	x8, x8, l__unnamed_cfstring_.426@PAGEOFF
	str	x8, [sp, #1216]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #560]
Ltmp700:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]                  ; 8-byte Folded Spill
Ltmp701:
; %bb.306:
	ldr	x8, [sp, #208]                  ; 8-byte Folded Reload
	str	x8, [sp, #1464]
Lloh634:
	adrp	x8, l__unnamed_cfstring_.429@PAGE
Lloh635:
	add	x8, x8, l__unnamed_cfstring_.429@PAGEOFF
	str	x8, [sp, #1224]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp702:
	mov	x1, x27
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
Ltmp703:
; %bb.307:
	ldr	x8, [sp, #200]                  ; 8-byte Folded Reload
	str	x8, [sp, #1472]
Lloh636:
	adrp	x8, l__unnamed_cfstring_.432@PAGE
Lloh637:
	add	x8, x8, l__unnamed_cfstring_.432@PAGEOFF
	str	x8, [sp, #1232]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w2, [sp, #488]
Ltmp704:
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]                  ; 8-byte Folded Spill
Ltmp705:
; %bb.308:
	ldr	x8, [sp, #192]                  ; 8-byte Folded Reload
	str	x8, [sp, #1480]
Lloh638:
	adrp	x8, l__unnamed_cfstring_.435@PAGE
Lloh639:
	add	x8, x8, l__unnamed_cfstring_.435@PAGEOFF
	str	x8, [sp, #1240]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #520]
Ltmp706:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]                  ; 8-byte Folded Spill
Ltmp707:
; %bb.309:
	ldr	x8, [sp, #184]                  ; 8-byte Folded Reload
	str	x8, [sp, #1488]
Lloh640:
	adrp	x8, l__unnamed_cfstring_.438@PAGE
Lloh641:
	add	x8, x8, l__unnamed_cfstring_.438@PAGEOFF
	str	x8, [sp, #1248]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #480]
Ltmp708:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]                  ; 8-byte Folded Spill
Ltmp709:
; %bb.310:
	ldr	x8, [sp, #176]                  ; 8-byte Folded Reload
	str	x8, [sp, #1496]
Lloh642:
	adrp	x8, l__unnamed_cfstring_.441@PAGE
Lloh643:
	add	x8, x8, l__unnamed_cfstring_.441@PAGEOFF
	str	x8, [sp, #1256]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #496]
Ltmp710:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]                  ; 8-byte Folded Spill
Ltmp711:
; %bb.311:
	ldr	x8, [sp, #168]                  ; 8-byte Folded Reload
	str	x8, [sp, #1504]
Lloh644:
	adrp	x8, l__unnamed_cfstring_.444@PAGE
Lloh645:
	add	x8, x8, l__unnamed_cfstring_.444@PAGEOFF
	str	x8, [sp, #1264]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #504]
Ltmp712:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]                  ; 8-byte Folded Spill
Ltmp713:
; %bb.312:
	ldr	x8, [sp, #160]                  ; 8-byte Folded Reload
	str	x8, [sp, #1512]
Lloh646:
	adrp	x8, l__unnamed_cfstring_.447@PAGE
Lloh647:
	add	x8, x8, l__unnamed_cfstring_.447@PAGEOFF
	str	x8, [sp, #1272]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #456]
Ltmp714:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]                  ; 8-byte Folded Spill
Ltmp715:
; %bb.313:
	ldr	x8, [sp, #152]                  ; 8-byte Folded Reload
	str	x8, [sp, #1520]
Lloh648:
	adrp	x8, l__unnamed_cfstring_.450@PAGE
Lloh649:
	add	x8, x8, l__unnamed_cfstring_.450@PAGEOFF
	str	x8, [sp, #1280]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #464]
Ltmp716:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp717:
; %bb.314:
	mov	x26, x0
	str	x0, [sp, #1528]
Lloh650:
	adrp	x8, l__unnamed_cfstring_.453@PAGE
Lloh651:
	add	x8, x8, l__unnamed_cfstring_.453@PAGEOFF
	str	x8, [sp, #1288]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #512]
Ltmp718:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp719:
; %bb.315:
	mov	x28, x0
	str	x0, [sp, #1536]
Lloh652:
	adrp	x8, l__unnamed_cfstring_.456@PAGE
Lloh653:
	add	x8, x8, l__unnamed_cfstring_.456@PAGEOFF
	str	x8, [sp, #1296]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #472]
Ltmp720:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp721:
; %bb.316:
	mov	x19, x0
	str	x0, [sp, #1544]
Lloh654:
	adrp	x8, l__unnamed_cfstring_.459@PAGE
Lloh655:
	add	x8, x8, l__unnamed_cfstring_.459@PAGEOFF
	str	x8, [sp, #1304]
	add	x8, sp, #233
	ldur	q0, [x8, #255]
	add	x8, sp, #249
	ldur	q1, [x8, #255]
	stp	q0, q1, [sp, #400]
	ldr	x8, [sp, #520]
	str	x8, [sp, #432]
Ltmp722:
	add	x0, sp, #400
	bl	_tsp_summary_dict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp723:
; %bb.317:
	mov	x20, x0
	str	x0, [sp, #1552]
Lloh656:
	adrp	x8, l__unnamed_cfstring_.462@PAGE
Lloh657:
	add	x8, x8, l__unnamed_cfstring_.462@PAGEOFF
	str	x8, [sp, #1312]
	ldp	q0, q1, [sp, #448]
	stp	q0, q1, [sp, #400]
	ldr	x8, [sp, #480]
	str	x8, [sp, #432]
Ltmp724:
	add	x0, sp, #400
	bl	_tsp_summary_dict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp725:
; %bb.318:
	mov	x22, x0
	str	x0, [sp, #1560]
Lloh658:
	adrp	x8, l__unnamed_cfstring_.465@PAGE
Lloh659:
	add	x8, x8, l__unnamed_cfstring_.465@PAGEOFF
	str	x8, [sp, #1320]
	ldp	q0, q1, [sp, #608]
	stp	q0, q1, [sp, #400]
	ldr	x8, [sp, #640]
	str	x8, [sp, #432]
Ltmp726:
	add	x0, sp, #400
	bl	_tsp_summary_dict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp727:
; %bb.319:
	mov	x21, x0
	add	x8, sp, #568
	str	x0, [sp, #1568]
Lloh660:
	adrp	x9, l__unnamed_cfstring_.468@PAGE
Lloh661:
	add	x9, x9, l__unnamed_cfstring_.468@PAGEOFF
	str	x9, [sp, #1328]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #400]
	ldr	x8, [sp, #600]
	str	x8, [sp, #432]
Ltmp728:
	add	x0, sp, #400
	bl	_tsp_summary_dict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp729:
; %bb.320:
	mov	x25, x0
	str	x0, [sp, #1576]
Lloh662:
	adrp	x8, l__unnamed_cfstring_.471@PAGE
Lloh663:
	add	x8, x8, l__unnamed_cfstring_.471@PAGEOFF
	str	x8, [sp, #1336]
	ldp	q0, q1, [sp, #528]
	stp	q0, q1, [sp, #400]
	ldr	x8, [sp, #560]
	str	x8, [sp, #432]
Ltmp730:
	add	x0, sp, #400
	bl	_tsp_summary_dict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp731:
; %bb.321:
	mov	x24, x0
	str	x0, [sp, #1584]
Lloh664:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGE
Lloh665:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGEOFF]
Ltmp732:
	add	x2, sp, #1344
	add	x3, sp, #1096
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	mov	w4, #31                         ; =0x1f
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp733:
; %bb.322:
Ltmp734:
	mov	x23, x0
Lloh666:
	adrp	x3, l__unnamed_cfstring_.474@PAGE
Lloh667:
	add	x3, x3, l__unnamed_cfstring_.474@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x23
	bl	_objc_msgSend
Ltmp735:
; %bb.323:
Ltmp737:
	mov	x0, x23
	bl	_objc_release
Ltmp738:
; %bb.324:
Ltmp739:
	mov	x0, x24
	bl	_objc_release
Ltmp740:
; %bb.325:
Ltmp741:
	mov	x0, x25
	bl	_objc_release
Ltmp742:
; %bb.326:
Ltmp743:
	mov	x0, x21
	bl	_objc_release
Ltmp744:
; %bb.327:
Ltmp745:
	mov	x0, x22
	bl	_objc_release
Ltmp746:
; %bb.328:
Ltmp747:
	mov	x0, x20
	bl	_objc_release
Ltmp748:
; %bb.329:
Ltmp749:
	mov	x0, x19
	bl	_objc_release
Ltmp750:
; %bb.330:
Ltmp751:
	mov	x0, x28
	bl	_objc_release
Ltmp752:
; %bb.331:
Ltmp753:
	mov	x0, x26
	bl	_objc_release
Ltmp754:
; %bb.332:
Ltmp755:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp756:
; %bb.333:
Ltmp757:
	ldr	x0, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp758:
; %bb.334:
Ltmp759:
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp760:
; %bb.335:
Ltmp761:
	ldr	x0, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp762:
; %bb.336:
Ltmp763:
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp764:
; %bb.337:
Ltmp765:
	ldr	x0, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp766:
; %bb.338:
Ltmp767:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp768:
; %bb.339:
Ltmp769:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp770:
; %bb.340:
Ltmp771:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp772:
; %bb.341:
Ltmp773:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp774:
; %bb.342:
Ltmp775:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp776:
; %bb.343:
Ltmp777:
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp778:
; %bb.344:
Ltmp779:
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp780:
; %bb.345:
Ltmp781:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp782:
; %bb.346:
Ltmp783:
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp784:
; %bb.347:
Ltmp785:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp786:
; %bb.348:
Ltmp787:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp788:
; %bb.349:
Ltmp789:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp790:
; %bb.350:
Ltmp791:
	ldr	x0, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp792:
; %bb.351:
Ltmp793:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp794:
; %bb.352:
Ltmp795:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp796:
; %bb.353:
Ltmp797:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp798:
; %bb.354:
Ltmp799:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp800:
; %bb.355:
Lloh668:
	adrp	x8, _gLastPoints@PAGE
Lloh669:
	ldr	x0, [x8, _gLastPoints@PAGEOFF]
	cbz	x0, LBB9_358
; %bb.356:
Lloh670:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.476@PAGE
Lloh671:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.476@PAGEOFF]
Ltmp801:
	bl	_objc_msgSend
Ltmp802:
; %bb.357:
	mov	x2, x0
	b	LBB9_359
LBB9_358:
Lloh672:
	adrp	x2, ___NSArray0__struct@GOTPAGE
Lloh673:
	ldr	x2, [x2, ___NSArray0__struct@GOTPAGEOFF]
LBB9_359:
Ltmp803:
Lloh674:
	adrp	x3, l__unnamed_cfstring_.479@PAGE
Lloh675:
	add	x3, x3, l__unnamed_cfstring_.479@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	str	x2, [sp, #328]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
Ltmp804:
; %bb.360:
Lloh676:
	adrp	x8, _gLastPoint@PAGE
Lloh677:
	ldr	x8, [x8, _gLastPoint@PAGEOFF]
Lloh678:
	adrp	x9, ___NSDictionary0__struct@GOTPAGE
Lloh679:
	ldr	x9, [x9, ___NSDictionary0__struct@GOTPAGEOFF]
	cmp	x8, #0
	csel	x2, x9, x8, eq
Ltmp805:
Lloh680:
	adrp	x3, l__unnamed_cfstring_.482@PAGE
Lloh681:
	add	x3, x3, l__unnamed_cfstring_.482@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp806:
; %bb.361:
Lloh682:
	adrp	x8, l__unnamed_cfstring_.485@PAGE
Lloh683:
	add	x8, x8, l__unnamed_cfstring_.485@PAGEOFF
	str	x8, [sp, #1048]
Lloh684:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh685:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh686:
	adrp	x8, _gPendingDown@PAGE
	ldrb	w2, [x8, _gPendingDown@PAGEOFF]
Ltmp807:
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp808:
; %bb.362:
	mov	x19, x0
	str	x0, [sp, #1072]
Lloh687:
	adrp	x8, l__unnamed_cfstring_.488@PAGE
Lloh688:
	add	x8, x8, l__unnamed_cfstring_.488@PAGEOFF
	str	x8, [sp, #1056]
Lloh689:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh690:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh691:
	adrp	x8, _gPendingUx@PAGE
Lloh692:
	ldr	d0, [x8, _gPendingUx@PAGEOFF]
Ltmp809:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp810:
; %bb.363:
	mov	x21, x0
	str	x0, [sp, #1080]
Lloh693:
	adrp	x8, l__unnamed_cfstring_.491@PAGE
Lloh694:
	add	x8, x8, l__unnamed_cfstring_.491@PAGEOFF
	str	x8, [sp, #1064]
Lloh695:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh696:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh697:
	adrp	x8, _gPendingUy@PAGE
Lloh698:
	ldr	d0, [x8, _gPendingUy@PAGEOFF]
Ltmp811:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp812:
; %bb.364:
	mov	x20, x0
	str	x0, [sp, #1088]
Lloh699:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGE
Lloh700:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGEOFF]
Ltmp813:
	add	x2, sp, #1072
	add	x3, sp, #1048
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	mov	w4, #3                          ; =0x3
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp814:
; %bb.365:
Ltmp815:
	mov	x22, x0
Lloh701:
	adrp	x3, l__unnamed_cfstring_.494@PAGE
Lloh702:
	add	x3, x3, l__unnamed_cfstring_.494@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
Ltmp816:
; %bb.366:
Ltmp817:
	mov	x0, x22
	bl	_objc_release
Ltmp818:
; %bb.367:
Ltmp819:
	mov	x0, x20
	bl	_objc_release
Ltmp820:
; %bb.368:
Ltmp821:
	mov	x0, x21
	bl	_objc_release
Ltmp822:
; %bb.369:
Ltmp823:
	mov	x0, x19
	bl	_objc_release
Ltmp824:
; %bb.370:
Lloh703:
	adrp	x8, l__unnamed_cfstring_.497@PAGE
Lloh704:
	add	x8, x8, l__unnamed_cfstring_.497@PAGEOFF
	str	x8, [sp, #968]
Lloh705:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh706:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh707:
	adrp	x8, _gPendingDown@PAGE
	ldrb	w2, [x8, _gPendingDown@PAGEOFF]
Ltmp825:
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp826:
; %bb.371:
	mov	x19, x0
	str	x0, [sp, #1008]
Lloh708:
	adrp	x8, l__unnamed_cfstring_.500@PAGE
Lloh709:
	add	x8, x8, l__unnamed_cfstring_.500@PAGEOFF
	str	x8, [sp, #976]
Lloh710:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh711:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp827:
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp828:
; %bb.372:
	mov	x21, x0
	str	x0, [sp, #1016]
Lloh712:
	adrp	x8, l__unnamed_cfstring_.503@PAGE
Lloh713:
	add	x8, x8, l__unnamed_cfstring_.503@PAGEOFF
	str	x8, [sp, #984]
Lloh714:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh715:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp829:
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp830:
; %bb.373:
	mov	x22, x0
	str	x0, [sp, #1024]
Lloh716:
	adrp	x8, l__unnamed_cfstring_.506@PAGE
Lloh717:
	add	x8, x8, l__unnamed_cfstring_.506@PAGEOFF
	str	x8, [sp, #992]
Lloh718:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh719:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp831:
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	ldr	w2, [sp, #132]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp832:
; %bb.374:
	mov	x20, x0
Lloh720:
	adrp	x8, l__unnamed_cfstring_.509@PAGE
Lloh721:
	add	x8, x8, l__unnamed_cfstring_.509@PAGEOFF
	str	x8, [sp, #1000]
	str	x0, [sp, #1032]
	ldr	x8, [sp, #344]                  ; 8-byte Folded Reload
	str	x8, [sp, #1040]
Lloh722:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGE
Lloh723:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGEOFF]
Ltmp833:
	add	x2, sp, #1008
	add	x3, sp, #968
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	mov	w4, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp834:
; %bb.375:
Ltmp835:
	mov	x23, x0
Lloh724:
	adrp	x3, l__unnamed_cfstring_.512@PAGE
Lloh725:
	add	x3, x3, l__unnamed_cfstring_.512@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x23
	bl	_objc_msgSend
Ltmp836:
; %bb.376:
Ltmp837:
	mov	x0, x23
	bl	_objc_release
Ltmp838:
; %bb.377:
Ltmp839:
	mov	x0, x20
	bl	_objc_release
Ltmp840:
; %bb.378:
Ltmp841:
	mov	x0, x22
	bl	_objc_release
Ltmp842:
; %bb.379:
Ltmp843:
	mov	x0, x21
	bl	_objc_release
Ltmp844:
; %bb.380:
Ltmp845:
	mov	x0, x19
	bl	_objc_release
Ltmp846:
; %bb.381:
	ldp	w9, w8, [sp, #12]               ; 8-byte Folded Reload
	orr	w8, w9, w8
	ldr	w9, [sp, #132]                  ; 4-byte Folded Reload
	orr	w8, w8, w9
	ldr	w9, [sp, #20]                   ; 4-byte Folded Reload
	orr	w8, w8, w9
Lloh726:
	adrp	x9, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh727:
	ldr	x0, [x9, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp847:
	and	w2, w8, #0x1
	ldr	x1, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp848:
; %bb.382:
Ltmp849:
	mov	x19, x0
Lloh728:
	adrp	x3, l__unnamed_cfstring_.26@PAGE
Lloh729:
	add	x3, x3, l__unnamed_cfstring_.26@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp850:
; %bb.383:
Ltmp851:
	mov	x0, x19
	bl	_objc_release
Ltmp852:
; %bb.384:
Ltmp853:
Lloh730:
	adrp	x3, l__unnamed_cfstring_.515@PAGE
Lloh731:
	add	x3, x3, l__unnamed_cfstring_.515@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	ldr	x2, [sp, #344]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp854:
; %bb.385:
	adrp	x20, _gLastError@PAGE
	ldr	x8, [x20, _gLastError@PAGEOFF]
Lloh732:
	adrp	x19, l__unnamed_cfstring_.518@PAGE
Lloh733:
	add	x19, x19, l__unnamed_cfstring_.518@PAGEOFF
	cmp	x8, #0
	csel	x2, x19, x8, eq
Ltmp855:
Lloh734:
	adrp	x3, l__unnamed_cfstring_.521@PAGE
Lloh735:
	add	x3, x3, l__unnamed_cfstring_.521@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp856:
; %bb.386:
	ldr	x8, [x20, _gLastError@PAGEOFF]
	cmp	x8, #0
	csel	x2, x19, x8, eq
Ltmp857:
Lloh736:
	adrp	x3, l__unnamed_cfstring_.524@PAGE
Lloh737:
	add	x3, x3, l__unnamed_cfstring_.524@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp858:
; %bb.387:
Lloh738:
	adrp	x8, _gLastAction@PAGE
Lloh739:
	ldr	x8, [x8, _gLastAction@PAGEOFF]
	cmp	x8, #0
	csel	x2, x19, x8, eq
Ltmp859:
Lloh740:
	adrp	x3, l__unnamed_cfstring_.527@PAGE
Lloh741:
	add	x3, x3, l__unnamed_cfstring_.527@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp860:
; %bb.388:
Lloh742:
	adrp	x8, _gLastStopReason@PAGE
Lloh743:
	ldr	x8, [x8, _gLastStopReason@PAGEOFF]
	cmp	x8, #0
	csel	x2, x19, x8, eq
Ltmp861:
Lloh744:
	adrp	x3, l__unnamed_cfstring_.530@PAGE
Lloh745:
	add	x3, x3, l__unnamed_cfstring_.530@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp862:
; %bb.389:
Lloh746:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh747:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh748:
	adrp	x8, _gLastStartAt@PAGE
Lloh749:
	ldr	d0, [x8, _gLastStartAt@PAGEOFF]
Ltmp863:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp864:
; %bb.390:
Ltmp865:
	mov	x19, x0
Lloh750:
	adrp	x3, l__unnamed_cfstring_.533@PAGE
Lloh751:
	add	x3, x3, l__unnamed_cfstring_.533@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp866:
; %bb.391:
Ltmp867:
	mov	x0, x19
	bl	_objc_release
Ltmp868:
; %bb.392:
Lloh752:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh753:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh754:
	adrp	x8, _gLastStopAt@PAGE
Lloh755:
	ldr	d0, [x8, _gLastStopAt@PAGEOFF]
Ltmp869:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp870:
; %bb.393:
Ltmp871:
	mov	x19, x0
Lloh756:
	adrp	x3, l__unnamed_cfstring_.536@PAGE
Lloh757:
	add	x3, x3, l__unnamed_cfstring_.536@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp872:
; %bb.394:
Ltmp873:
	mov	x0, x19
	bl	_objc_release
Ltmp874:
; %bb.395:
Lloh758:
	adrp	x8, _gInitCleanup@PAGE
Lloh759:
	ldr	x8, [x8, _gInitCleanup@PAGEOFF]
Lloh760:
	adrp	x9, l__unnamed_nsdictionary_.543@PAGE
Lloh761:
	add	x9, x9, l__unnamed_nsdictionary_.543@PAGEOFF
	cmp	x8, #0
	csel	x2, x9, x8, eq
Ltmp875:
Lloh762:
	adrp	x3, l__unnamed_cfstring_.546@PAGE
Lloh763:
	add	x3, x3, l__unnamed_cfstring_.546@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp876:
; %bb.396:
Lloh764:
	adrp	x8, l__unnamed_cfstring_.549@PAGE
Lloh765:
	add	x8, x8, l__unnamed_cfstring_.549@PAGEOFF
	str	x8, [sp, #776]
Lloh766:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh767:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh768:
	adrp	x8, _gRotation@PAGE
Lloh769:
	ldr	w2, [x8, _gRotation@PAGEOFF]
Ltmp877:
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #360]                  ; 8-byte Folded Spill
Ltmp878:
; %bb.397:
Lloh770:
	adrp	x8, l__unnamed_cfstring_.552@PAGE
Lloh771:
	add	x8, x8, l__unnamed_cfstring_.552@PAGEOFF
Lloh772:
	adrp	x9, _gRotationSource@PAGE
Lloh773:
	ldr	x9, [x9, _gRotationSource@PAGEOFF]
Lloh774:
	adrp	x10, l__unnamed_cfstring_.12@PAGE
Lloh775:
	add	x10, x10, l__unnamed_cfstring_.12@PAGEOFF
	cmp	x9, #0
	csel	x9, x10, x9, eq
	ldr	x10, [sp, #360]                 ; 8-byte Folded Reload
	str	x10, [sp, #872]
	str	x9, [sp, #880]
Lloh776:
	adrp	x9, l__unnamed_cfstring_.555@PAGE
Lloh777:
	add	x9, x9, l__unnamed_cfstring_.555@PAGEOFF
	str	x8, [sp, #784]
	str	x9, [sp, #792]
Lloh778:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh779:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh780:
	adrp	x8, _gNatW@PAGE
Lloh781:
	ldr	d0, [x8, _gNatW@PAGEOFF]
Ltmp879:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #352]                  ; 8-byte Folded Spill
Ltmp880:
; %bb.398:
	ldr	x8, [sp, #352]                  ; 8-byte Folded Reload
	str	x8, [sp, #888]
Lloh782:
	adrp	x8, l__unnamed_cfstring_.558@PAGE
Lloh783:
	add	x8, x8, l__unnamed_cfstring_.558@PAGEOFF
	str	x8, [sp, #800]
Lloh784:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh785:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh786:
	adrp	x8, _gNatH@PAGE
Lloh787:
	ldr	d0, [x8, _gNatH@PAGEOFF]
Ltmp881:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp882:
; %bb.399:
	mov	x24, x0
	str	x0, [sp, #896]
Lloh788:
	adrp	x8, l__unnamed_cfstring_.561@PAGE
Lloh789:
	add	x8, x8, l__unnamed_cfstring_.561@PAGEOFF
	str	x8, [sp, #808]
Lloh790:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh791:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #672]
Ltmp883:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp884:
; %bb.400:
	mov	x25, x0
	str	x0, [sp, #904]
Lloh792:
	adrp	x8, l__unnamed_cfstring_.564@PAGE
Lloh793:
	add	x8, x8, l__unnamed_cfstring_.564@PAGEOFF
	str	x8, [sp, #816]
Lloh794:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh795:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #664]
Ltmp885:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp886:
; %bb.401:
	mov	x26, x0
	str	x0, [sp, #912]
Lloh796:
	adrp	x8, l__unnamed_cfstring_.567@PAGE
Lloh797:
	add	x8, x8, l__unnamed_cfstring_.567@PAGEOFF
	str	x8, [sp, #824]
Lloh798:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh799:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh800:
	adrp	x8, _gHaveGeometry@PAGE
	ldrb	w2, [x8, _gHaveGeometry@PAGEOFF]
Ltmp887:
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp888:
; %bb.402:
	mov	x27, x0
	str	x0, [sp, #920]
Lloh801:
	adrp	x8, l__unnamed_cfstring_.570@PAGE
Lloh802:
	add	x8, x8, l__unnamed_cfstring_.570@PAGEOFF
	str	x8, [sp, #832]
Lloh803:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh804:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh805:
	adrp	x8, _gRotRawDevice@PAGE
Lloh806:
	ldr	w2, [x8, _gRotRawDevice@PAGEOFF]
Ltmp889:
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp890:
; %bb.403:
	mov	x28, x0
	str	x0, [sp, #928]
Lloh807:
	adrp	x8, l__unnamed_cfstring_.573@PAGE
Lloh808:
	add	x8, x8, l__unnamed_cfstring_.573@PAGEOFF
	str	x8, [sp, #840]
Lloh809:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh810:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh811:
	adrp	x8, _gRotRawUI@PAGE
Lloh812:
	ldr	w2, [x8, _gRotRawUI@PAGEOFF]
Ltmp891:
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp892:
; %bb.404:
	mov	x22, x0
	str	x0, [sp, #936]
Lloh813:
	adrp	x8, l__unnamed_cfstring_.576@PAGE
Lloh814:
	add	x8, x8, l__unnamed_cfstring_.576@PAGEOFF
	str	x8, [sp, #848]
Lloh815:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh816:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh817:
	adrp	x8, _gRotRawScene@PAGE
Lloh818:
	ldr	w2, [x8, _gRotRawScene@PAGEOFF]
Ltmp893:
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp894:
; %bb.405:
	mov	x21, x0
	str	x0, [sp, #944]
Lloh819:
	adrp	x8, l__unnamed_cfstring_.579@PAGE
Lloh820:
	add	x8, x8, l__unnamed_cfstring_.579@PAGEOFF
	str	x8, [sp, #856]
Lloh821:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh822:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh823:
	adrp	x8, _gRotRawActive@PAGE
Lloh824:
	ldr	w2, [x8, _gRotRawActive@PAGEOFF]
Ltmp895:
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp896:
; %bb.406:
	mov	x20, x0
	str	x0, [sp, #952]
Lloh825:
	adrp	x8, l__unnamed_cfstring_.582@PAGE
Lloh826:
	add	x8, x8, l__unnamed_cfstring_.582@PAGEOFF
	str	x8, [sp, #864]
Lloh827:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh828:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh829:
	adrp	x8, _gRotRawFBS@PAGE
Lloh830:
	ldr	w2, [x8, _gRotRawFBS@PAGEOFF]
Ltmp897:
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp898:
; %bb.407:
	mov	x19, x0
	str	x0, [sp, #960]
Lloh831:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGE
Lloh832:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGEOFF]
Ltmp899:
	add	x2, sp, #872
	add	x3, sp, #776
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	mov	w4, #12                         ; =0xc
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp900:
; %bb.408:
Ltmp901:
	mov	x23, x0
Lloh833:
	adrp	x3, l__unnamed_cfstring_.585@PAGE
Lloh834:
	add	x3, x3, l__unnamed_cfstring_.585@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x23
	bl	_objc_msgSend
Ltmp902:
; %bb.409:
Ltmp903:
	mov	x0, x23
	bl	_objc_release
Ltmp904:
; %bb.410:
Ltmp905:
	mov	x0, x19
	bl	_objc_release
Ltmp906:
; %bb.411:
Ltmp907:
	mov	x0, x20
	bl	_objc_release
Ltmp908:
; %bb.412:
Ltmp909:
	mov	x0, x21
	bl	_objc_release
Ltmp910:
; %bb.413:
Ltmp911:
	mov	x0, x22
	bl	_objc_release
Ltmp912:
; %bb.414:
Ltmp913:
	mov	x0, x28
	bl	_objc_release
Ltmp914:
; %bb.415:
Ltmp915:
	mov	x0, x27
	bl	_objc_release
Ltmp916:
; %bb.416:
Ltmp917:
	mov	x0, x26
	bl	_objc_release
Ltmp918:
; %bb.417:
Ltmp919:
	mov	x0, x25
	bl	_objc_release
Ltmp920:
; %bb.418:
Ltmp921:
	mov	x0, x24
	bl	_objc_release
Ltmp922:
; %bb.419:
Ltmp923:
	ldr	x0, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp924:
; %bb.420:
Ltmp925:
	ldr	x0, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp926:
; %bb.421:
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbnz	w8, #0, LBB9_426
; %bb.422:
Ltmp927:
Lloh835:
	adrp	x2, l__unnamed_cfstring_.588@PAGE
Lloh836:
	add	x2, x2, l__unnamed_cfstring_.588@PAGEOFF
Lloh837:
	adrp	x3, l__unnamed_cfstring_.521@PAGE
Lloh838:
	add	x3, x3, l__unnamed_cfstring_.521@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp928:
; %bb.423:
Lloh839:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh840:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Ltmp929:
Lloh841:
	adrp	x2, l__unnamed_cfstring_.521@PAGE
Lloh842:
	add	x2, x2, l__unnamed_cfstring_.521@PAGEOFF
	ldr	x0, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp930:
; %bb.424:
Ltmp931:
	mov	x19, x0
Lloh843:
	adrp	x3, l__unnamed_cfstring_.524@PAGE
Lloh844:
	add	x3, x3, l__unnamed_cfstring_.524@PAGEOFF
	ldp	x1, x0, [sp, #384]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp932:
; %bb.425:
Ltmp947:
	mov	x0, x19
	bl	_objc_release
Ltmp948:
LBB9_426:
Ltmp949:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp950:
; %bb.427:
Ltmp951:
	ldr	x0, [sp, #344]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp952:
; %bb.428:
Ltmp953:
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp954:
LBB9_429:
	ldur	x8, [x29, #-168]
Lloh845:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh846:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh847:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB9_431
; %bb.430:
	ldr	x0, [sp, #392]                  ; 8-byte Folded Reload
	add	sp, sp, #3488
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
	tbz	x16, #62, Ltmp2053
	brk	#0xc471
Ltmp2053:
	b	_objc_autoreleaseReturnValue
LBB9_431:
	bl	___stack_chk_fail
LBB9_432:
Ltmp152:
	b	LBB9_434
LBB9_433:
Ltmp149:
LBB9_434:
	mov	x19, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
	b	LBB9_446
LBB9_435:
Ltmp141:
	mov	x19, x0
	cbnz	w1, LBB9_446
	b	LBB9_456
LBB9_436:
Ltmp146:
	b	LBB9_445
LBB9_437:
Ltmp164:
	b	LBB9_445
LBB9_438:
Ltmp192:
	b	LBB9_445
LBB9_439:
Ltmp177:
	b	LBB9_445
LBB9_440:
Ltmp207:
	b	LBB9_445
LBB9_441:
Ltmp415:
	b	LBB9_445
LBB9_442:
Ltmp933:
	b	LBB9_445
LBB9_443:
Ltmp334:
	b	LBB9_445
LBB9_444:
Ltmp736:
LBB9_445:
	mov	x19, x0
LBB9_446:
	cmp	w1, #1
	b.ne	LBB9_456
; %bb.447:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh848:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh849:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh850:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.593@PAGE
Lloh851:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.593@PAGEOFF]
Ltmp934:
	str	x19, [sp]
Lloh852:
	adrp	x2, l__unnamed_cfstring_.591@PAGE
Lloh853:
	add	x2, x2, l__unnamed_cfstring_.591@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp935:
; %bb.448:
	mov	x20, x0
Lloh854:
	adrp	x8, l__unnamed_cfstring_.34@PAGE
Lloh855:
	add	x8, x8, l__unnamed_cfstring_.34@PAGEOFF
Lloh856:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh857:
	ldr	x9, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh858:
	adrp	x10, l__unnamed_cfstring_.39@PAGE
Lloh859:
	add	x10, x10, l__unnamed_cfstring_.39@PAGEOFF
Lloh860:
	adrp	x11, l__unnamed_cfstring_@PAGE
Lloh861:
	add	x11, x11, l__unnamed_cfstring_@PAGEOFF
	str	x8, [sp, #680]
	str	x10, [sp, #688]
	str	x9, [sp, #728]
	str	x11, [sp, #736]
Lloh862:
	adrp	x8, l__unnamed_cfstring_.50@PAGE
Lloh863:
	add	x8, x8, l__unnamed_cfstring_.50@PAGEOFF
	str	x8, [sp, #696]
Lloh864:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh865:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh866:
	adrp	x8, _gInstalled@PAGE
	ldrb	w2, [x8, _gInstalled@PAGEOFF]
Lloh867:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh868:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
Ltmp936:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp937:
; %bb.449:
	mov	x21, x0
Lloh869:
	adrp	x8, l__unnamed_cfstring_.524@PAGE
Lloh870:
	add	x8, x8, l__unnamed_cfstring_.524@PAGEOFF
	str	x0, [sp, #744]
	str	x20, [sp, #752]
Lloh871:
	adrp	x9, l__unnamed_cfstring_.521@PAGE
Lloh872:
	add	x9, x9, l__unnamed_cfstring_.521@PAGEOFF
	str	x8, [sp, #704]
	str	x9, [sp, #712]
Lloh873:
	adrp	x8, l__unnamed_cfstring_.72@PAGE
Lloh874:
	add	x8, x8, l__unnamed_cfstring_.72@PAGEOFF
	str	x8, [sp, #720]
Lloh875:
	adrp	x8, l__unnamed_cfstring_.69@PAGE
Lloh876:
	add	x8, x8, l__unnamed_cfstring_.69@PAGEOFF
	str	x20, [sp, #760]
	str	x8, [sp, #768]
Lloh877:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGE
Lloh878:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGEOFF]
Lloh879:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.114@PAGE
Lloh880:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.114@PAGEOFF]
Ltmp938:
	add	x2, sp, #728
	add	x3, sp, #680
	mov	w4, #6                          ; =0x6
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #392]                  ; 8-byte Folded Spill
Ltmp939:
; %bb.450:
Ltmp941:
	mov	x0, x21
	bl	_objc_release
Ltmp942:
; %bb.451:
Ltmp943:
	mov	x0, x20
	bl	_objc_release
Ltmp944:
; %bb.452:
Ltmp945:
	mov	x0, x19
	bl	_objc_release
Ltmp946:
; %bb.453:
	bl	_objc_end_catch
	b	LBB9_429
LBB9_454:
Ltmp940:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB9_456
LBB9_455:
Ltmp955:
	mov	x19, x0
LBB9_456:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh108, Lloh109, Lloh110
	.loh AdrpLdrGot	Lloh113, Lloh114
	.loh AdrpLdrGot	Lloh111, Lloh112
	.loh AdrpAdd	Lloh115, Lloh116
	.loh AdrpLdr	Lloh117, Lloh118
	.loh AdrpAdd	Lloh119, Lloh120
	.loh AdrpAdd	Lloh123, Lloh124
	.loh AdrpAdd	Lloh121, Lloh122
	.loh AdrpLdr	Lloh133, Lloh134
	.loh AdrpAdrp	Lloh131, Lloh133
	.loh AdrpLdr	Lloh131, Lloh132
	.loh AdrpAdrp	Lloh129, Lloh131
	.loh AdrpLdr	Lloh129, Lloh130
	.loh AdrpAdd	Lloh127, Lloh128
	.loh AdrpAdd	Lloh125, Lloh126
	.loh AdrpLdr	Lloh135, Lloh136
	.loh AdrpAdd	Lloh139, Lloh140
	.loh AdrpLdr	Lloh137, Lloh138
	.loh AdrpLdr	Lloh141, Lloh142
	.loh AdrpAdd	Lloh143, Lloh144
	.loh AdrpLdrGot	Lloh145, Lloh146
	.loh AdrpAdd	Lloh147, Lloh148
	.loh AdrpAdd	Lloh149, Lloh150
	.loh AdrpLdr	Lloh151, Lloh152
	.loh AdrpAdd	Lloh153, Lloh154
	.loh AdrpAdd	Lloh155, Lloh156
	.loh AdrpLdr	Lloh157, Lloh158
	.loh AdrpLdrGot	Lloh159, Lloh160
	.loh AdrpAdd	Lloh163, Lloh164
	.loh AdrpLdr	Lloh161, Lloh162
	.loh AdrpAdd	Lloh165, Lloh166
	.loh AdrpAdd	Lloh167, Lloh168
	.loh AdrpAdd	Lloh169, Lloh170
	.loh AdrpAdd	Lloh171, Lloh172
	.loh AdrpLdr	Lloh193, Lloh194
	.loh AdrpAdrp	Lloh191, Lloh193
	.loh AdrpLdr	Lloh191, Lloh192
	.loh AdrpLdr	Lloh189, Lloh190
	.loh AdrpAdrp	Lloh187, Lloh189
	.loh AdrpLdr	Lloh187, Lloh188
	.loh AdrpLdr	Lloh185, Lloh186
	.loh AdrpAdrp	Lloh183, Lloh185
	.loh AdrpLdr	Lloh183, Lloh184
	.loh AdrpLdr	Lloh181, Lloh182
	.loh AdrpAdrp	Lloh179, Lloh181
	.loh AdrpLdr	Lloh179, Lloh180
	.loh AdrpLdr	Lloh177, Lloh178
	.loh AdrpAdrp	Lloh175, Lloh177
	.loh AdrpLdr	Lloh175, Lloh176
	.loh AdrpLdr	Lloh173, Lloh174
	.loh AdrpAdd	Lloh199, Lloh200
	.loh AdrpLdrGot	Lloh197, Lloh198
	.loh AdrpLdr	Lloh195, Lloh196
	.loh AdrpAdd	Lloh203, Lloh204
	.loh AdrpAdd	Lloh201, Lloh202
	.loh AdrpAdd	Lloh207, Lloh208
	.loh AdrpAdd	Lloh205, Lloh206
	.loh AdrpLdr	Lloh212, Lloh213
	.loh AdrpAdrp	Lloh211, Lloh212
	.loh AdrpAdrp	Lloh209, Lloh211
	.loh AdrpLdr	Lloh209, Lloh210
	.loh AdrpAdd	Lloh214, Lloh215
	.loh AdrpLdr	Lloh218, Lloh219
	.loh AdrpLdr	Lloh216, Lloh217
	.loh AdrpAdd	Lloh220, Lloh221
	.loh AdrpAdrp	Lloh222, Lloh224
	.loh AdrpLdr	Lloh222, Lloh223
	.loh AdrpAdd	Lloh225, Lloh226
	.loh AdrpLdr	Lloh230, Lloh231
	.loh AdrpAdrp	Lloh227, Lloh229
	.loh AdrpLdr	Lloh227, Lloh228
	.loh AdrpAdd	Lloh232, Lloh233
	.loh AdrpLdr	Lloh239, Lloh240
	.loh AdrpLdr	Lloh236, Lloh237
	.loh AdrpLdrGotLdr	Lloh234, Lloh235, Lloh238
	.loh AdrpAdd	Lloh241, Lloh242
	.loh AdrpAdd	Lloh245, Lloh246
	.loh AdrpAdd	Lloh243, Lloh244
	.loh AdrpLdr	Lloh247, Lloh248
	.loh AdrpAdd	Lloh249, Lloh250
	.loh AdrpLdr	Lloh251, Lloh252
	.loh AdrpAdd	Lloh253, Lloh254
	.loh AdrpLdr	Lloh255, Lloh256
	.loh AdrpAdd	Lloh257, Lloh258
	.loh AdrpAdd	Lloh259, Lloh260
	.loh AdrpLdr	Lloh261, Lloh262
	.loh AdrpAdd	Lloh263, Lloh264
	.loh AdrpLdr	Lloh265, Lloh266
	.loh AdrpAdd	Lloh267, Lloh268
	.loh AdrpLdr	Lloh269, Lloh270
	.loh AdrpLdr	Lloh271, Lloh272
	.loh AdrpAdd	Lloh273, Lloh274
	.loh AdrpLdr	Lloh275, Lloh276
	.loh AdrpAdd	Lloh277, Lloh278
	.loh AdrpAdrp	Lloh279, Lloh281
	.loh AdrpLdr	Lloh279, Lloh280
	.loh AdrpAdd	Lloh282, Lloh283
	.loh AdrpLdr	Lloh284, Lloh285
	.loh AdrpAdd	Lloh286, Lloh287
	.loh AdrpLdr	Lloh292, Lloh293
	.loh AdrpLdr	Lloh290, Lloh291
	.loh AdrpLdr	Lloh288, Lloh289
	.loh AdrpAdd	Lloh294, Lloh295
	.loh AdrpLdr	Lloh298, Lloh299
	.loh AdrpAdd	Lloh296, Lloh297
	.loh AdrpLdr	Lloh302, Lloh303
	.loh AdrpAdd	Lloh300, Lloh301
	.loh AdrpLdr	Lloh306, Lloh307
	.loh AdrpAdrp	Lloh304, Lloh306
	.loh AdrpLdr	Lloh304, Lloh305
	.loh AdrpAdd	Lloh308, Lloh309
	.loh AdrpLdr	Lloh312, Lloh313
	.loh AdrpAdrp	Lloh310, Lloh312
	.loh AdrpLdr	Lloh310, Lloh311
	.loh AdrpLdr	Lloh316, Lloh317
	.loh AdrpAdrp	Lloh314, Lloh316
	.loh AdrpLdr	Lloh314, Lloh315
	.loh AdrpLdr	Lloh318, Lloh319
	.loh AdrpAdd	Lloh320, Lloh321
	.loh AdrpAdd	Lloh324, Lloh325
	.loh AdrpAdrp	Lloh322, Lloh324
	.loh AdrpLdr	Lloh322, Lloh323
	.loh AdrpLdr	Lloh326, Lloh327
	.loh AdrpLdr	Lloh330, Lloh331
	.loh AdrpAdd	Lloh328, Lloh329
	.loh AdrpLdr	Lloh332, Lloh333
	.loh AdrpLdr	Lloh334, Lloh335
	.loh AdrpAdd	Lloh336, Lloh337
	.loh AdrpLdr	Lloh340, Lloh341
	.loh AdrpAdd	Lloh338, Lloh339
	.loh AdrpLdr	Lloh344, Lloh345
	.loh AdrpAdd	Lloh342, Lloh343
	.loh AdrpLdr	Lloh346, Lloh347
	.loh AdrpLdr	Lloh350, Lloh351
	.loh AdrpAdd	Lloh348, Lloh349
	.loh AdrpLdr	Lloh352, Lloh353
	.loh AdrpLdr	Lloh356, Lloh357
	.loh AdrpAdd	Lloh354, Lloh355
	.loh AdrpLdr	Lloh360, Lloh361
	.loh AdrpAdd	Lloh358, Lloh359
	.loh AdrpLdr	Lloh362, Lloh363
	.loh AdrpAdd	Lloh364, Lloh365
	.loh AdrpLdr	Lloh366, Lloh367
	.loh AdrpLdr	Lloh370, Lloh371
	.loh AdrpAdd	Lloh368, Lloh369
	.loh AdrpLdr	Lloh376, Lloh377
	.loh AdrpAdrp	Lloh374, Lloh376
	.loh AdrpLdr	Lloh374, Lloh375
	.loh AdrpAdd	Lloh372, Lloh373
	.loh AdrpLdr	Lloh380, Lloh381
	.loh AdrpAdd	Lloh378, Lloh379
	.loh AdrpAdd	Lloh384, Lloh385
	.loh AdrpAdd	Lloh382, Lloh383
	.loh AdrpAdd	Lloh394, Lloh395
	.loh AdrpAdd	Lloh392, Lloh393
	.loh AdrpAdd	Lloh390, Lloh391
	.loh AdrpAdd	Lloh388, Lloh389
	.loh AdrpAdd	Lloh386, Lloh387
	.loh AdrpAdd	Lloh402, Lloh403
	.loh AdrpAdd	Lloh400, Lloh401
	.loh AdrpAdd	Lloh398, Lloh399
	.loh AdrpAdd	Lloh396, Lloh397
	.loh AdrpAdd	Lloh404, Lloh405
	.loh AdrpAdd	Lloh406, Lloh407
	.loh AdrpLdr	Lloh408, Lloh409
	.loh AdrpAdd	Lloh410, Lloh411
	.loh AdrpLdr	Lloh414, Lloh415
	.loh AdrpAdd	Lloh412, Lloh413
	.loh AdrpLdr	Lloh418, Lloh419
	.loh AdrpAdd	Lloh416, Lloh417
	.loh AdrpLdr	Lloh422, Lloh423
	.loh AdrpAdd	Lloh420, Lloh421
	.loh AdrpLdr	Lloh424, Lloh425
	.loh AdrpAdd	Lloh426, Lloh427
	.loh AdrpLdr	Lloh432, Lloh433
	.loh AdrpAdd	Lloh430, Lloh431
	.loh AdrpAdd	Lloh428, Lloh429
	.loh AdrpLdr	Lloh436, Lloh437
	.loh AdrpAdd	Lloh434, Lloh435
	.loh AdrpLdr	Lloh440, Lloh441
	.loh AdrpAdd	Lloh438, Lloh439
	.loh AdrpLdr	Lloh444, Lloh445
	.loh AdrpAdd	Lloh442, Lloh443
	.loh AdrpLdr	Lloh448, Lloh449
	.loh AdrpAdd	Lloh446, Lloh447
	.loh AdrpLdr	Lloh454, Lloh455
	.loh AdrpAdd	Lloh452, Lloh453
	.loh AdrpAdrp	Lloh450, Lloh452
	.loh AdrpLdr	Lloh450, Lloh451
	.loh AdrpLdr	Lloh458, Lloh459
	.loh AdrpAdd	Lloh456, Lloh457
	.loh AdrpAdd	Lloh460, Lloh461
	.loh AdrpAdd	Lloh464, Lloh465
	.loh AdrpAdd	Lloh462, Lloh463
	.loh AdrpLdr	Lloh476, Lloh477
	.loh AdrpAdd	Lloh474, Lloh475
	.loh AdrpAdd	Lloh472, Lloh473
	.loh AdrpLdr	Lloh470, Lloh471
	.loh AdrpAdd	Lloh468, Lloh469
	.loh AdrpAdd	Lloh466, Lloh467
	.loh AdrpAdd	Lloh478, Lloh479
	.loh AdrpAdd	Lloh480, Lloh481
	.loh AdrpLdr	Lloh484, Lloh485
	.loh AdrpAdd	Lloh482, Lloh483
	.loh AdrpLdr	Lloh488, Lloh489
	.loh AdrpAdd	Lloh486, Lloh487
	.loh AdrpAdd	Lloh490, Lloh491
	.loh AdrpLdr	Lloh494, Lloh495
	.loh AdrpAdd	Lloh492, Lloh493
	.loh AdrpLdr	Lloh500, Lloh501
	.loh AdrpAdrp	Lloh498, Lloh500
	.loh AdrpLdr	Lloh498, Lloh499
	.loh AdrpAdd	Lloh496, Lloh497
	.loh AdrpLdr	Lloh504, Lloh505
	.loh AdrpAdd	Lloh502, Lloh503
	.loh AdrpLdr	Lloh508, Lloh509
	.loh AdrpAdd	Lloh506, Lloh507
	.loh AdrpLdr	Lloh512, Lloh513
	.loh AdrpAdd	Lloh510, Lloh511
	.loh AdrpLdr	Lloh516, Lloh517
	.loh AdrpAdd	Lloh514, Lloh515
	.loh AdrpAdd	Lloh518, Lloh519
	.loh AdrpAdd	Lloh520, Lloh521
	.loh AdrpAdd	Lloh524, Lloh525
	.loh AdrpAdd	Lloh522, Lloh523
	.loh AdrpAdd	Lloh528, Lloh529
	.loh AdrpAdd	Lloh526, Lloh527
	.loh AdrpLdr	Lloh532, Lloh533
	.loh AdrpAdd	Lloh530, Lloh531
	.loh AdrpLdr	Lloh536, Lloh537
	.loh AdrpAdd	Lloh534, Lloh535
	.loh AdrpLdr	Lloh540, Lloh541
	.loh AdrpAdd	Lloh538, Lloh539
	.loh AdrpLdr	Lloh544, Lloh545
	.loh AdrpAdd	Lloh542, Lloh543
	.loh AdrpAdd	Lloh548, Lloh549
	.loh AdrpAdd	Lloh546, Lloh547
	.loh AdrpLdr	Lloh570, Lloh571
	.loh AdrpAdd	Lloh568, Lloh569
	.loh AdrpAdd	Lloh566, Lloh567
	.loh AdrpAdd	Lloh564, Lloh565
	.loh AdrpAdd	Lloh562, Lloh563
	.loh AdrpAdd	Lloh560, Lloh561
	.loh AdrpAdd	Lloh558, Lloh559
	.loh AdrpAdd	Lloh556, Lloh557
	.loh AdrpAdd	Lloh554, Lloh555
	.loh AdrpAdd	Lloh552, Lloh553
	.loh AdrpAdd	Lloh550, Lloh551
	.loh AdrpAdd	Lloh572, Lloh573
	.loh AdrpLdr	Lloh576, Lloh577
	.loh AdrpAdd	Lloh574, Lloh575
	.loh AdrpAdd	Lloh578, Lloh579
	.loh AdrpAdd	Lloh580, Lloh581
	.loh AdrpAdd	Lloh582, Lloh583
	.loh AdrpAdd	Lloh584, Lloh585
	.loh AdrpAdd	Lloh586, Lloh587
	.loh AdrpAdd	Lloh588, Lloh589
	.loh AdrpAdd	Lloh590, Lloh591
	.loh AdrpAdd	Lloh592, Lloh593
	.loh AdrpAdd	Lloh594, Lloh595
	.loh AdrpAdd	Lloh596, Lloh597
	.loh AdrpLdr	Lloh598, Lloh599
	.loh AdrpAdd	Lloh600, Lloh601
	.loh AdrpAdd	Lloh602, Lloh603
	.loh AdrpAdd	Lloh604, Lloh605
	.loh AdrpAdd	Lloh606, Lloh607
	.loh AdrpAdd	Lloh608, Lloh609
	.loh AdrpAdd	Lloh610, Lloh611
	.loh AdrpAdd	Lloh612, Lloh613
	.loh AdrpAdd	Lloh614, Lloh615
	.loh AdrpAdd	Lloh616, Lloh617
	.loh AdrpAdd	Lloh618, Lloh619
	.loh AdrpAdd	Lloh620, Lloh621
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
	.loh AdrpAdd	Lloh646, Lloh647
	.loh AdrpAdd	Lloh648, Lloh649
	.loh AdrpAdd	Lloh650, Lloh651
	.loh AdrpAdd	Lloh652, Lloh653
	.loh AdrpAdd	Lloh654, Lloh655
	.loh AdrpAdd	Lloh656, Lloh657
	.loh AdrpAdd	Lloh658, Lloh659
	.loh AdrpAdd	Lloh660, Lloh661
	.loh AdrpAdd	Lloh662, Lloh663
	.loh AdrpLdr	Lloh664, Lloh665
	.loh AdrpAdd	Lloh666, Lloh667
	.loh AdrpLdr	Lloh668, Lloh669
	.loh AdrpLdr	Lloh670, Lloh671
	.loh AdrpLdrGot	Lloh672, Lloh673
	.loh AdrpAdd	Lloh674, Lloh675
	.loh AdrpAdd	Lloh680, Lloh681
	.loh AdrpLdrGot	Lloh678, Lloh679
	.loh AdrpLdr	Lloh676, Lloh677
	.loh AdrpAdrp	Lloh684, Lloh686
	.loh AdrpLdr	Lloh684, Lloh685
	.loh AdrpAdd	Lloh682, Lloh683
	.loh AdrpLdr	Lloh691, Lloh692
	.loh AdrpAdrp	Lloh689, Lloh691
	.loh AdrpLdr	Lloh689, Lloh690
	.loh AdrpAdd	Lloh687, Lloh688
	.loh AdrpLdr	Lloh697, Lloh698
	.loh AdrpAdrp	Lloh695, Lloh697
	.loh AdrpLdr	Lloh695, Lloh696
	.loh AdrpAdd	Lloh693, Lloh694
	.loh AdrpLdr	Lloh699, Lloh700
	.loh AdrpAdd	Lloh701, Lloh702
	.loh AdrpAdrp	Lloh705, Lloh707
	.loh AdrpLdr	Lloh705, Lloh706
	.loh AdrpAdd	Lloh703, Lloh704
	.loh AdrpLdr	Lloh710, Lloh711
	.loh AdrpAdd	Lloh708, Lloh709
	.loh AdrpLdr	Lloh714, Lloh715
	.loh AdrpAdd	Lloh712, Lloh713
	.loh AdrpLdr	Lloh718, Lloh719
	.loh AdrpAdd	Lloh716, Lloh717
	.loh AdrpLdr	Lloh722, Lloh723
	.loh AdrpAdd	Lloh720, Lloh721
	.loh AdrpAdd	Lloh724, Lloh725
	.loh AdrpLdr	Lloh726, Lloh727
	.loh AdrpAdd	Lloh728, Lloh729
	.loh AdrpAdd	Lloh730, Lloh731
	.loh AdrpAdd	Lloh734, Lloh735
	.loh AdrpAdd	Lloh732, Lloh733
	.loh AdrpAdd	Lloh736, Lloh737
	.loh AdrpAdd	Lloh740, Lloh741
	.loh AdrpLdr	Lloh738, Lloh739
	.loh AdrpAdd	Lloh744, Lloh745
	.loh AdrpLdr	Lloh742, Lloh743
	.loh AdrpLdr	Lloh748, Lloh749
	.loh AdrpAdrp	Lloh746, Lloh748
	.loh AdrpLdr	Lloh746, Lloh747
	.loh AdrpAdd	Lloh750, Lloh751
	.loh AdrpLdr	Lloh754, Lloh755
	.loh AdrpAdrp	Lloh752, Lloh754
	.loh AdrpLdr	Lloh752, Lloh753
	.loh AdrpAdd	Lloh756, Lloh757
	.loh AdrpAdd	Lloh762, Lloh763
	.loh AdrpAdd	Lloh760, Lloh761
	.loh AdrpLdr	Lloh758, Lloh759
	.loh AdrpLdr	Lloh768, Lloh769
	.loh AdrpAdrp	Lloh766, Lloh768
	.loh AdrpLdr	Lloh766, Lloh767
	.loh AdrpAdd	Lloh764, Lloh765
	.loh AdrpLdr	Lloh780, Lloh781
	.loh AdrpAdrp	Lloh778, Lloh780
	.loh AdrpLdr	Lloh778, Lloh779
	.loh AdrpAdd	Lloh776, Lloh777
	.loh AdrpAdd	Lloh774, Lloh775
	.loh AdrpLdr	Lloh772, Lloh773
	.loh AdrpAdd	Lloh770, Lloh771
	.loh AdrpLdr	Lloh786, Lloh787
	.loh AdrpAdrp	Lloh784, Lloh786
	.loh AdrpLdr	Lloh784, Lloh785
	.loh AdrpAdd	Lloh782, Lloh783
	.loh AdrpLdr	Lloh790, Lloh791
	.loh AdrpAdd	Lloh788, Lloh789
	.loh AdrpLdr	Lloh794, Lloh795
	.loh AdrpAdd	Lloh792, Lloh793
	.loh AdrpAdrp	Lloh798, Lloh800
	.loh AdrpLdr	Lloh798, Lloh799
	.loh AdrpAdd	Lloh796, Lloh797
	.loh AdrpLdr	Lloh805, Lloh806
	.loh AdrpAdrp	Lloh803, Lloh805
	.loh AdrpLdr	Lloh803, Lloh804
	.loh AdrpAdd	Lloh801, Lloh802
	.loh AdrpLdr	Lloh811, Lloh812
	.loh AdrpAdrp	Lloh809, Lloh811
	.loh AdrpLdr	Lloh809, Lloh810
	.loh AdrpAdd	Lloh807, Lloh808
	.loh AdrpLdr	Lloh817, Lloh818
	.loh AdrpAdrp	Lloh815, Lloh817
	.loh AdrpLdr	Lloh815, Lloh816
	.loh AdrpAdd	Lloh813, Lloh814
	.loh AdrpLdr	Lloh823, Lloh824
	.loh AdrpAdrp	Lloh821, Lloh823
	.loh AdrpLdr	Lloh821, Lloh822
	.loh AdrpAdd	Lloh819, Lloh820
	.loh AdrpLdr	Lloh829, Lloh830
	.loh AdrpAdrp	Lloh827, Lloh829
	.loh AdrpLdr	Lloh827, Lloh828
	.loh AdrpAdd	Lloh825, Lloh826
	.loh AdrpLdr	Lloh831, Lloh832
	.loh AdrpAdd	Lloh833, Lloh834
	.loh AdrpAdd	Lloh837, Lloh838
	.loh AdrpAdd	Lloh835, Lloh836
	.loh AdrpAdd	Lloh841, Lloh842
	.loh AdrpLdr	Lloh839, Lloh840
	.loh AdrpAdd	Lloh843, Lloh844
	.loh AdrpLdrGotLdr	Lloh845, Lloh846, Lloh847
	.loh AdrpAdd	Lloh852, Lloh853
	.loh AdrpLdr	Lloh850, Lloh851
	.loh AdrpAdrp	Lloh848, Lloh850
	.loh AdrpLdr	Lloh848, Lloh849
	.loh AdrpLdr	Lloh867, Lloh868
	.loh AdrpAdrp	Lloh866, Lloh867
	.loh AdrpAdrp	Lloh864, Lloh866
	.loh AdrpLdr	Lloh864, Lloh865
	.loh AdrpAdd	Lloh862, Lloh863
	.loh AdrpAdd	Lloh860, Lloh861
	.loh AdrpAdd	Lloh858, Lloh859
	.loh AdrpLdrGot	Lloh856, Lloh857
	.loh AdrpAdd	Lloh854, Lloh855
	.loh AdrpLdr	Lloh879, Lloh880
	.loh AdrpAdrp	Lloh877, Lloh879
	.loh AdrpLdr	Lloh877, Lloh878
	.loh AdrpAdd	Lloh875, Lloh876
	.loh AdrpAdd	Lloh873, Lloh874
	.loh AdrpAdd	Lloh871, Lloh872
	.loh AdrpAdd	Lloh869, Lloh870
Lfunc_end9:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table9:
Lexception9:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase9-Lttbaseref9
Lttbaseref9:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end9-Lcst_begin9
Lcst_begin9:
	.uleb128 Ltmp133-Lfunc_begin9           ; >> Call Site 1 <<
	.uleb128 Ltmp140-Ltmp133                ;   Call between Ltmp133 and Ltmp140
	.uleb128 Ltmp141-Lfunc_begin9           ;     jumps to Ltmp141
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp142-Lfunc_begin9           ; >> Call Site 2 <<
	.uleb128 Ltmp145-Ltmp142                ;   Call between Ltmp142 and Ltmp145
	.uleb128 Ltmp146-Lfunc_begin9           ;     jumps to Ltmp146
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp147-Lfunc_begin9           ; >> Call Site 3 <<
	.uleb128 Ltmp148-Ltmp147                ;   Call between Ltmp147 and Ltmp148
	.uleb128 Ltmp149-Lfunc_begin9           ;     jumps to Ltmp149
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp150-Lfunc_begin9           ; >> Call Site 4 <<
	.uleb128 Ltmp151-Ltmp150                ;   Call between Ltmp150 and Ltmp151
	.uleb128 Ltmp152-Lfunc_begin9           ;     jumps to Ltmp152
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp153-Lfunc_begin9           ; >> Call Site 5 <<
	.uleb128 Ltmp154-Ltmp153                ;   Call between Ltmp153 and Ltmp154
	.uleb128 Ltmp155-Lfunc_begin9           ;     jumps to Ltmp155
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp156-Lfunc_begin9           ; >> Call Site 6 <<
	.uleb128 Ltmp163-Ltmp156                ;   Call between Ltmp156 and Ltmp163
	.uleb128 Ltmp164-Lfunc_begin9           ;     jumps to Ltmp164
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp165-Lfunc_begin9           ; >> Call Site 7 <<
	.uleb128 Ltmp166-Ltmp165                ;   Call between Ltmp165 and Ltmp166
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp167-Lfunc_begin9           ; >> Call Site 8 <<
	.uleb128 Ltmp176-Ltmp167                ;   Call between Ltmp167 and Ltmp176
	.uleb128 Ltmp177-Lfunc_begin9           ;     jumps to Ltmp177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp178-Lfunc_begin9           ; >> Call Site 9 <<
	.uleb128 Ltmp181-Ltmp178                ;   Call between Ltmp178 and Ltmp181
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp182-Lfunc_begin9           ; >> Call Site 10 <<
	.uleb128 Ltmp191-Ltmp182                ;   Call between Ltmp182 and Ltmp191
	.uleb128 Ltmp192-Lfunc_begin9           ;     jumps to Ltmp192
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp193-Lfunc_begin9           ; >> Call Site 11 <<
	.uleb128 Ltmp196-Ltmp193                ;   Call between Ltmp193 and Ltmp196
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp196-Lfunc_begin9           ; >> Call Site 12 <<
	.uleb128 Ltmp197-Ltmp196                ;   Call between Ltmp196 and Ltmp197
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp197-Lfunc_begin9           ; >> Call Site 13 <<
	.uleb128 Ltmp206-Ltmp197                ;   Call between Ltmp197 and Ltmp206
	.uleb128 Ltmp207-Lfunc_begin9           ;     jumps to Ltmp207
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp208-Lfunc_begin9           ; >> Call Site 14 <<
	.uleb128 Ltmp219-Ltmp208                ;   Call between Ltmp208 and Ltmp219
	.uleb128 Ltmp334-Lfunc_begin9           ;     jumps to Ltmp334
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp220-Lfunc_begin9           ; >> Call Site 15 <<
	.uleb128 Ltmp221-Ltmp220                ;   Call between Ltmp220 and Ltmp221
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp222-Lfunc_begin9           ; >> Call Site 16 <<
	.uleb128 Ltmp225-Ltmp222                ;   Call between Ltmp222 and Ltmp225
	.uleb128 Ltmp334-Lfunc_begin9           ;     jumps to Ltmp334
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp226-Lfunc_begin9           ; >> Call Site 17 <<
	.uleb128 Ltmp227-Ltmp226                ;   Call between Ltmp226 and Ltmp227
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp228-Lfunc_begin9           ; >> Call Site 18 <<
	.uleb128 Ltmp231-Ltmp228                ;   Call between Ltmp228 and Ltmp231
	.uleb128 Ltmp334-Lfunc_begin9           ;     jumps to Ltmp334
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp232-Lfunc_begin9           ; >> Call Site 19 <<
	.uleb128 Ltmp233-Ltmp232                ;   Call between Ltmp232 and Ltmp233
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp234-Lfunc_begin9           ; >> Call Site 20 <<
	.uleb128 Ltmp237-Ltmp234                ;   Call between Ltmp234 and Ltmp237
	.uleb128 Ltmp334-Lfunc_begin9           ;     jumps to Ltmp334
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp238-Lfunc_begin9           ; >> Call Site 21 <<
	.uleb128 Ltmp239-Ltmp238                ;   Call between Ltmp238 and Ltmp239
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp240-Lfunc_begin9           ; >> Call Site 22 <<
	.uleb128 Ltmp243-Ltmp240                ;   Call between Ltmp240 and Ltmp243
	.uleb128 Ltmp334-Lfunc_begin9           ;     jumps to Ltmp334
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp244-Lfunc_begin9           ; >> Call Site 23 <<
	.uleb128 Ltmp245-Ltmp244                ;   Call between Ltmp244 and Ltmp245
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp246-Lfunc_begin9           ; >> Call Site 24 <<
	.uleb128 Ltmp251-Ltmp246                ;   Call between Ltmp246 and Ltmp251
	.uleb128 Ltmp334-Lfunc_begin9           ;     jumps to Ltmp334
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp252-Lfunc_begin9           ; >> Call Site 25 <<
	.uleb128 Ltmp253-Ltmp252                ;   Call between Ltmp252 and Ltmp253
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp254-Lfunc_begin9           ; >> Call Site 26 <<
	.uleb128 Ltmp257-Ltmp254                ;   Call between Ltmp254 and Ltmp257
	.uleb128 Ltmp334-Lfunc_begin9           ;     jumps to Ltmp334
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp258-Lfunc_begin9           ; >> Call Site 27 <<
	.uleb128 Ltmp259-Ltmp258                ;   Call between Ltmp258 and Ltmp259
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp260-Lfunc_begin9           ; >> Call Site 28 <<
	.uleb128 Ltmp265-Ltmp260                ;   Call between Ltmp260 and Ltmp265
	.uleb128 Ltmp334-Lfunc_begin9           ;     jumps to Ltmp334
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp266-Lfunc_begin9           ; >> Call Site 29 <<
	.uleb128 Ltmp267-Ltmp266                ;   Call between Ltmp266 and Ltmp267
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp268-Lfunc_begin9           ; >> Call Site 30 <<
	.uleb128 Ltmp271-Ltmp268                ;   Call between Ltmp268 and Ltmp271
	.uleb128 Ltmp334-Lfunc_begin9           ;     jumps to Ltmp334
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp272-Lfunc_begin9           ; >> Call Site 31 <<
	.uleb128 Ltmp273-Ltmp272                ;   Call between Ltmp272 and Ltmp273
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp274-Lfunc_begin9           ; >> Call Site 32 <<
	.uleb128 Ltmp277-Ltmp274                ;   Call between Ltmp274 and Ltmp277
	.uleb128 Ltmp334-Lfunc_begin9           ;     jumps to Ltmp334
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp278-Lfunc_begin9           ; >> Call Site 33 <<
	.uleb128 Ltmp279-Ltmp278                ;   Call between Ltmp278 and Ltmp279
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp280-Lfunc_begin9           ; >> Call Site 34 <<
	.uleb128 Ltmp285-Ltmp280                ;   Call between Ltmp280 and Ltmp285
	.uleb128 Ltmp334-Lfunc_begin9           ;     jumps to Ltmp334
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp286-Lfunc_begin9           ; >> Call Site 35 <<
	.uleb128 Ltmp287-Ltmp286                ;   Call between Ltmp286 and Ltmp287
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp288-Lfunc_begin9           ; >> Call Site 36 <<
	.uleb128 Ltmp291-Ltmp288                ;   Call between Ltmp288 and Ltmp291
	.uleb128 Ltmp334-Lfunc_begin9           ;     jumps to Ltmp334
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp292-Lfunc_begin9           ; >> Call Site 37 <<
	.uleb128 Ltmp293-Ltmp292                ;   Call between Ltmp292 and Ltmp293
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp294-Lfunc_begin9           ; >> Call Site 38 <<
	.uleb128 Ltmp297-Ltmp294                ;   Call between Ltmp294 and Ltmp297
	.uleb128 Ltmp334-Lfunc_begin9           ;     jumps to Ltmp334
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp298-Lfunc_begin9           ; >> Call Site 39 <<
	.uleb128 Ltmp299-Ltmp298                ;   Call between Ltmp298 and Ltmp299
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp300-Lfunc_begin9           ; >> Call Site 40 <<
	.uleb128 Ltmp303-Ltmp300                ;   Call between Ltmp300 and Ltmp303
	.uleb128 Ltmp334-Lfunc_begin9           ;     jumps to Ltmp334
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp304-Lfunc_begin9           ; >> Call Site 41 <<
	.uleb128 Ltmp305-Ltmp304                ;   Call between Ltmp304 and Ltmp305
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp306-Lfunc_begin9           ; >> Call Site 42 <<
	.uleb128 Ltmp309-Ltmp306                ;   Call between Ltmp306 and Ltmp309
	.uleb128 Ltmp334-Lfunc_begin9           ;     jumps to Ltmp334
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp310-Lfunc_begin9           ; >> Call Site 43 <<
	.uleb128 Ltmp311-Ltmp310                ;   Call between Ltmp310 and Ltmp311
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp312-Lfunc_begin9           ; >> Call Site 44 <<
	.uleb128 Ltmp319-Ltmp312                ;   Call between Ltmp312 and Ltmp319
	.uleb128 Ltmp334-Lfunc_begin9           ;     jumps to Ltmp334
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp320-Lfunc_begin9           ; >> Call Site 45 <<
	.uleb128 Ltmp325-Ltmp320                ;   Call between Ltmp320 and Ltmp325
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp326-Lfunc_begin9           ; >> Call Site 46 <<
	.uleb128 Ltmp333-Ltmp326                ;   Call between Ltmp326 and Ltmp333
	.uleb128 Ltmp334-Lfunc_begin9           ;     jumps to Ltmp334
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp335-Lfunc_begin9           ; >> Call Site 47 <<
	.uleb128 Ltmp340-Ltmp335                ;   Call between Ltmp335 and Ltmp340
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp341-Lfunc_begin9           ; >> Call Site 48 <<
	.uleb128 Ltmp414-Ltmp341                ;   Call between Ltmp341 and Ltmp414
	.uleb128 Ltmp415-Lfunc_begin9           ;     jumps to Ltmp415
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp416-Lfunc_begin9           ; >> Call Site 49 <<
	.uleb128 Ltmp483-Ltmp416                ;   Call between Ltmp416 and Ltmp483
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp484-Lfunc_begin9           ; >> Call Site 50 <<
	.uleb128 Ltmp509-Ltmp484                ;   Call between Ltmp484 and Ltmp509
	.uleb128 Ltmp736-Lfunc_begin9           ;     jumps to Ltmp736
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp510-Lfunc_begin9           ; >> Call Site 51 <<
	.uleb128 Ltmp529-Ltmp510                ;   Call between Ltmp510 and Ltmp529
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp530-Lfunc_begin9           ; >> Call Site 52 <<
	.uleb128 Ltmp579-Ltmp530                ;   Call between Ltmp530 and Ltmp579
	.uleb128 Ltmp736-Lfunc_begin9           ;     jumps to Ltmp736
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp580-Lfunc_begin9           ; >> Call Site 53 <<
	.uleb128 Ltmp619-Ltmp580                ;   Call between Ltmp580 and Ltmp619
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp620-Lfunc_begin9           ; >> Call Site 54 <<
	.uleb128 Ltmp645-Ltmp620                ;   Call between Ltmp620 and Ltmp645
	.uleb128 Ltmp736-Lfunc_begin9           ;     jumps to Ltmp736
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp646-Lfunc_begin9           ; >> Call Site 55 <<
	.uleb128 Ltmp669-Ltmp646                ;   Call between Ltmp646 and Ltmp669
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp670-Lfunc_begin9           ; >> Call Site 56 <<
	.uleb128 Ltmp735-Ltmp670                ;   Call between Ltmp670 and Ltmp735
	.uleb128 Ltmp736-Lfunc_begin9           ;     jumps to Ltmp736
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp737-Lfunc_begin9           ; >> Call Site 57 <<
	.uleb128 Ltmp800-Ltmp737                ;   Call between Ltmp737 and Ltmp800
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp801-Lfunc_begin9           ; >> Call Site 58 <<
	.uleb128 Ltmp816-Ltmp801                ;   Call between Ltmp801 and Ltmp816
	.uleb128 Ltmp933-Lfunc_begin9           ;     jumps to Ltmp933
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp817-Lfunc_begin9           ; >> Call Site 59 <<
	.uleb128 Ltmp824-Ltmp817                ;   Call between Ltmp817 and Ltmp824
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp825-Lfunc_begin9           ; >> Call Site 60 <<
	.uleb128 Ltmp836-Ltmp825                ;   Call between Ltmp825 and Ltmp836
	.uleb128 Ltmp933-Lfunc_begin9           ;     jumps to Ltmp933
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp837-Lfunc_begin9           ; >> Call Site 61 <<
	.uleb128 Ltmp846-Ltmp837                ;   Call between Ltmp837 and Ltmp846
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp847-Lfunc_begin9           ; >> Call Site 62 <<
	.uleb128 Ltmp850-Ltmp847                ;   Call between Ltmp847 and Ltmp850
	.uleb128 Ltmp933-Lfunc_begin9           ;     jumps to Ltmp933
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp851-Lfunc_begin9           ; >> Call Site 63 <<
	.uleb128 Ltmp852-Ltmp851                ;   Call between Ltmp851 and Ltmp852
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp853-Lfunc_begin9           ; >> Call Site 64 <<
	.uleb128 Ltmp866-Ltmp853                ;   Call between Ltmp853 and Ltmp866
	.uleb128 Ltmp933-Lfunc_begin9           ;     jumps to Ltmp933
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp867-Lfunc_begin9           ; >> Call Site 65 <<
	.uleb128 Ltmp868-Ltmp867                ;   Call between Ltmp867 and Ltmp868
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp869-Lfunc_begin9           ; >> Call Site 66 <<
	.uleb128 Ltmp872-Ltmp869                ;   Call between Ltmp869 and Ltmp872
	.uleb128 Ltmp933-Lfunc_begin9           ;     jumps to Ltmp933
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp873-Lfunc_begin9           ; >> Call Site 67 <<
	.uleb128 Ltmp874-Ltmp873                ;   Call between Ltmp873 and Ltmp874
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp875-Lfunc_begin9           ; >> Call Site 68 <<
	.uleb128 Ltmp902-Ltmp875                ;   Call between Ltmp875 and Ltmp902
	.uleb128 Ltmp933-Lfunc_begin9           ;     jumps to Ltmp933
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp903-Lfunc_begin9           ; >> Call Site 69 <<
	.uleb128 Ltmp926-Ltmp903                ;   Call between Ltmp903 and Ltmp926
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp927-Lfunc_begin9           ; >> Call Site 70 <<
	.uleb128 Ltmp932-Ltmp927                ;   Call between Ltmp927 and Ltmp932
	.uleb128 Ltmp933-Lfunc_begin9           ;     jumps to Ltmp933
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp947-Lfunc_begin9           ; >> Call Site 71 <<
	.uleb128 Ltmp954-Ltmp947                ;   Call between Ltmp947 and Ltmp954
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp954-Lfunc_begin9           ; >> Call Site 72 <<
	.uleb128 Ltmp934-Ltmp954                ;   Call between Ltmp954 and Ltmp934
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp934-Lfunc_begin9           ; >> Call Site 73 <<
	.uleb128 Ltmp939-Ltmp934                ;   Call between Ltmp934 and Ltmp939
	.uleb128 Ltmp940-Lfunc_begin9           ;     jumps to Ltmp940
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp941-Lfunc_begin9           ; >> Call Site 74 <<
	.uleb128 Ltmp946-Ltmp941                ;   Call between Ltmp941 and Ltmp946
	.uleb128 Ltmp955-Lfunc_begin9           ;     jumps to Ltmp955
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp946-Lfunc_begin9           ; >> Call Site 75 <<
	.uleb128 Lfunc_end9-Ltmp946             ;   Call between Ltmp946 and Lfunc_end9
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
Ltmp2054:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2054
Lttbase9:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tsp_drop_stale_button
_tsp_drop_stale_button:                 ; @tsp_drop_stale_button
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
	adrp	x20, _gButtonWin@PAGE
	ldr	x8, [x20, _gButtonWin@PAGEOFF]
Lloh881:
	adrp	x9, _gButtonWindowSBpid@PAGE
Lloh882:
	adrp	x10, _g_inj_sbpid@GOTPAGE
Lloh883:
	ldr	x10, [x10, _g_inj_sbpid@GOTPAGEOFF]
Lloh884:
	ldr	x9, [x9, _gButtonWindowSBpid@PAGEOFF]
Lloh885:
	ldr	x10, [x10]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	ccmp	x10, #0, #4, ne
	ccmp	x9, x10, #4, ne
	b.eq	LBB10_6
; %bb.1:
	stp	x9, x10, [sp]
Lloh886:
	adrp	x0, l__unnamed_cfstring_.899@PAGE
Lloh887:
	add	x0, x0, l__unnamed_cfstring_.899@PAGEOFF
	bl	_rl_log
	adrp	x19, _gFastTimer@PAGE
	ldr	x0, [x19, _gFastTimer@PAGEOFF]
	cbz	x0, LBB10_3
; %bb.2:
	bl	_dispatch_source_cancel
	ldr	x0, [x19, _gFastTimer@PAGEOFF]
	str	xzr, [x19, _gFastTimer@PAGEOFF]
	bl	_objc_release
LBB10_3:
	adrp	x19, _gIdleTimer@PAGE
	ldr	x0, [x19, _gIdleTimer@PAGEOFF]
	cbz	x0, LBB10_5
; %bb.4:
	bl	_dispatch_source_cancel
	ldr	x0, [x19, _gIdleTimer@PAGEOFF]
	str	xzr, [x19, _gIdleTimer@PAGEOFF]
	bl	_objc_release
LBB10_5:
Lloh888:
	adrp	x19, _gLock@PAGE
Lloh889:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh890:
	adrp	x8, _gShared@PAGE
Lloh891:
	add	x8, x8, _gShared@PAGEOFF
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x8]
	stp	q0, q0, [x8, #32]
	stp	q0, q0, [x8, #64]
	stp	q0, q0, [x8, #96]
	stp	q0, q0, [x8, #128]
	str	xzr, [x8, #160]
	mov	x0, x19
	bl	_pthread_mutex_unlock
Lloh892:
	adrp	x8, _gPassThrough@PAGE
Lloh893:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	wzr, [x8]
Lloh894:
	adrp	x0, _gMachine@PAGE
Lloh895:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_end
Lloh896:
	adrp	x8, _gSessionActive@PAGE
	strb	wzr, [x8, _gSessionActive@PAGEOFF]
Lloh897:
	adrp	x8, _gSimulated@PAGE
	strb	wzr, [x8, _gSimulated@PAGEOFF]
Lloh898:
	adrp	x8, _gPendingDown@PAGE
	strb	wzr, [x8, _gPendingDown@PAGEOFF]
Lloh899:
	adrp	x8, _gSpamFault@PAGE
	strb	wzr, [x8, _gSpamFault@PAGEOFF]
	bl	_tsp_button_retire
	ldr	x8, [x20, _gButtonWin@PAGEOFF]
LBB10_6:
	cbz	x8, LBB10_13
; %bb.7:
Lloh900:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh901:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh902:
	ldr	w8, [x8]
Lloh903:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh904:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh905:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB10_13
; %bb.8:
	adrp	x19, _gFastTimer@PAGE
	ldr	x0, [x19, _gFastTimer@PAGEOFF]
	cbz	x0, LBB10_10
; %bb.9:
	bl	_dispatch_source_cancel
	ldr	x0, [x19, _gFastTimer@PAGEOFF]
	str	xzr, [x19, _gFastTimer@PAGEOFF]
	bl	_objc_release
LBB10_10:
	adrp	x19, _gIdleTimer@PAGE
	ldr	x0, [x19, _gIdleTimer@PAGEOFF]
	cbz	x0, LBB10_12
; %bb.11:
	bl	_dispatch_source_cancel
	ldr	x0, [x19, _gIdleTimer@PAGEOFF]
	str	xzr, [x19, _gIdleTimer@PAGEOFF]
	bl	_objc_release
LBB10_12:
Lloh906:
	adrp	x19, _gLock@PAGE
Lloh907:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh908:
	adrp	x8, _gShared@PAGE
Lloh909:
	add	x8, x8, _gShared@PAGEOFF
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x8]
	stp	q0, q0, [x8, #32]
	stp	q0, q0, [x8, #64]
	stp	q0, q0, [x8, #96]
	stp	q0, q0, [x8, #128]
	str	xzr, [x8, #160]
	mov	x0, x19
	bl	_pthread_mutex_unlock
Lloh910:
	adrp	x8, _gPassThrough@PAGE
Lloh911:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	wzr, [x8]
Lloh912:
	adrp	x0, _gMachine@PAGE
Lloh913:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_end
Lloh914:
	adrp	x8, _gSessionActive@PAGE
	strb	wzr, [x8, _gSessionActive@PAGEOFF]
Lloh915:
	adrp	x8, _gSimulated@PAGE
	strb	wzr, [x8, _gSimulated@PAGEOFF]
Lloh916:
	adrp	x8, _gPendingDown@PAGE
	strb	wzr, [x8, _gPendingDown@PAGEOFF]
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2055
	brk	#0xc471
Ltmp2055:
	b	_tsp_button_retire
LBB10_13:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
	.loh AdrpLdrGotLdr	Lloh882, Lloh883, Lloh885
	.loh AdrpLdr	Lloh881, Lloh884
	.loh AdrpAdd	Lloh886, Lloh887
	.loh AdrpAdrp	Lloh898, Lloh899
	.loh AdrpAdrp	Lloh897, Lloh898
	.loh AdrpAdrp	Lloh896, Lloh897
	.loh AdrpAdd	Lloh894, Lloh895
	.loh AdrpAdd	Lloh892, Lloh893
	.loh AdrpAdd	Lloh890, Lloh891
	.loh AdrpAdd	Lloh888, Lloh889
	.loh AdrpLdrGotLdr	Lloh903, Lloh904, Lloh905
	.loh AdrpLdrGotLdr	Lloh900, Lloh901, Lloh902
	.loh AdrpAdrp	Lloh915, Lloh916
	.loh AdrpAdrp	Lloh914, Lloh915
	.loh AdrpAdd	Lloh912, Lloh913
	.loh AdrpAdd	Lloh910, Lloh911
	.loh AdrpAdd	Lloh908, Lloh909
	.loh AdrpAdd	Lloh906, Lloh907
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tsp_refresh_geometry
lCPI11_0:
	.quad	0x4079200000000000              ; double 402
lCPI11_1:
	.quad	0x408b500000000000              ; double 874
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_tsp_refresh_geometry:                  ; @tsp_refresh_geometry
Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception10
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
Lloh917:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh918:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh919:
	ldr	w8, [x8]
Lloh920:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh921:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh922:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB11_59
; %bb.1:
Lloh923:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.900@PAGE
Lloh924:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.900@PAGEOFF]
Lloh925:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.902@PAGE
Lloh926:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.902@PAGEOFF]
Ltmp956:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp957:
; %bb.2:
	mov	x19, x0
Lloh927:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.904@PAGE
Lloh928:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.904@PAGEOFF]
Ltmp958:
	bl	_objc_msgSend
Ltmp959:
; %bb.3:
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
	fcsel	d9, d2, d3, ne
	fcsel	d8, d1, d3, ne
	fcmp	d8, d0
	fccmp	d9, d0, #0, hi
	b.hi	LBB11_7
LBB11_4:
	adrp	x8, _gHaveGeometry@PAGE
	ldrb	w8, [x8, _gHaveGeometry@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB11_6
; %bb.5:
Lloh929:
	adrp	x8, _gNatW@PAGE
Lloh930:
	ldr	d8, [x8, _gNatW@PAGEOFF]
Lloh931:
	adrp	x8, _gNatH@PAGE
Lloh932:
	ldr	d9, [x8, _gNatH@PAGEOFF]
	b	LBB11_7
LBB11_6:
Lloh933:
	adrp	x8, lCPI11_0@PAGE
Lloh934:
	ldr	d8, [x8, lCPI11_0@PAGEOFF]
Lloh935:
	adrp	x8, lCPI11_1@PAGE
Lloh936:
	ldr	d9, [x8, lCPI11_1@PAGEOFF]
LBB11_7:
	bl	_CACurrentMediaTime
	adrp	x25, _gHaveRotation@PAGE
	ldrb	w9, [x25, _gHaveRotation@PAGEOFF]
	adrp	x8, _gLastGeomPoll@PAGE
	cmp	w9, #1
	b.ne	LBB11_10
; %bb.8:
	ldr	d1, [x8, _gLastGeomPoll@PAGEOFF]
	fsub	d1, d0, d1
	fmov	d2, #0.25000000
	fcmp	d1, d2
	b.pl	LBB11_10
; %bb.9:
Lloh937:
	adrp	x8, _gDetectedRotation@PAGE
Lloh938:
	ldr	w19, [x8, _gDetectedRotation@PAGEOFF]
	b	LBB11_58
LBB11_10:
	str	d0, [x8, _gLastGeomPoll@PAGEOFF]
	adrp	x8, _gOrientNotifStarted@PAGE
	ldrb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh939:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.907@PAGE
Lloh940:
	ldr	x19, [x10, _OBJC_SELECTOR_REFERENCES_.907@PAGEOFF]
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.905@PAGE
	tbnz	w9, #0, LBB11_14
; %bb.11:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.905@PAGEOFF]
Ltmp961:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp962:
; %bb.12:
	mov	x20, x0
Lloh941:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.909@PAGE
Lloh942:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.909@PAGEOFF]
Ltmp963:
	bl	_objc_msgSend
Ltmp964:
; %bb.13:
	mov	x0, x20
	bl	_objc_release
LBB11_14:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.905@PAGEOFF]
Ltmp966:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp967:
; %bb.15:
	mov	x20, x0
Lloh943:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.911@PAGE
Lloh944:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.911@PAGEOFF]
Ltmp968:
	bl	_objc_msgSend
Ltmp969:
; %bb.16:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
LBB11_17:
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.912@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.912@PAGEOFF]
Lloh945:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.914@PAGE
Lloh946:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.914@PAGEOFF]
Ltmp971:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp972:
; %bb.18:
	mov	x22, x0
Lloh947:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.916@PAGE
Lloh948:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.916@PAGEOFF]
Ltmp973:
	bl	_objc_msgSend
Ltmp974:
; %bb.19:
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
LBB11_20:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.912@PAGEOFF]
Ltmp976:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp977:
; %bb.21:
	mov	x22, x0
	cbz	x0, LBB11_26
; %bb.22:
Lloh949:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.918@PAGE
Lloh950:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.918@PAGEOFF]
Ltmp978:
	mov	x0, x22
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp979:
; %bb.23:
	tbz	w0, #0, LBB11_26
; %bb.24:
Ltmp980:
	mov	x0, x22
	mov	x1, x21
	bl	_objc_msgSend
Ltmp981:
; %bb.25:
	mov	x21, x0
	b	LBB11_27
LBB11_26:
	mov	w21, #0                         ; =0x0
LBB11_27:
	mov	x0, x22
	bl	_objc_release
LBB11_28:
Ltmp983:
Lloh951:
	adrp	x0, l__unnamed_cfstring_.921@PAGE
Lloh952:
	add	x0, x0, l__unnamed_cfstring_.921@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp984:
; %bb.29:
	cbz	x0, LBB11_44
; %bb.30:
Ltmp986:
	bl	_objc_alloc_init
Ltmp987:
; %bb.31:
	mov	x23, x0
	cbz	x0, LBB11_36
; %bb.32:
Lloh953:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.918@PAGE
Lloh954:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.918@PAGEOFF]
Ltmp988:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp989:
; %bb.33:
	tbz	w0, #0, LBB11_36
; %bb.34:
Ltmp990:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_msgSend
Ltmp991:
; %bb.35:
	mov	x22, x0
	b	LBB11_37
LBB11_36:
	mov	w22, #0                         ; =0x0
LBB11_37:
	mov	x0, x23
	bl	_objc_release
	b	LBB11_45
LBB11_38:
Ltmp965:
	cmp	w1, #1
	b.ne	LBB11_73
; %bb.39:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB11_14
LBB11_40:
Ltmp985:
	b	LBB11_42
LBB11_41:
Ltmp992:
LBB11_42:
	cmp	w1, #1
	b.ne	LBB11_73
; %bb.43:
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB11_44:
	mov	w22, #0                         ; =0x0
LBB11_45:
Ltmp993:
	bl	_tsp_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp994:
; %bb.46:
	mov	x24, x0
	cbz	x0, LBB11_49
; %bb.47:
Lloh955:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.923@PAGE
Lloh956:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.923@PAGEOFF]
Ltmp995:
	mov	x0, x24
	bl	_objc_msgSend
Ltmp996:
; %bb.48:
	mov	x23, x0
	b	LBB11_50
LBB11_49:
	mov	w23, #0                         ; =0x0
LBB11_50:
	mov	x0, x24
	bl	_objc_release
LBB11_51:
Lloh957:
	adrp	x8, _gRotRawDevice@PAGE
	str	w19, [x8, _gRotRawDevice@PAGEOFF]
Lloh958:
	adrp	x8, _gRotRawUI@PAGE
	adrp	x9, _gRotRawScene@PAGE
	str	w20, [x8, _gRotRawUI@PAGEOFF]
	str	w23, [x9, _gRotRawScene@PAGEOFF]
Lloh959:
	adrp	x8, _gRotRawActive@PAGE
	str	w21, [x8, _gRotRawActive@PAGEOFF]
	adrp	x10, _gRotRawFBS@PAGE
	sub	w9, w21, #1
Lloh960:
	adrp	x8, l__unnamed_cfstring_.579@PAGE
Lloh961:
	add	x8, x8, l__unnamed_cfstring_.579@PAGEOFF
	adrp	x20, _gDetectedRotation@PAGE
	str	w22, [x10, _gRotRawFBS@PAGEOFF]
	adrp	x21, _gRotationSource@PAGE
	cmp	w9, #4
	b.lo	LBB11_55
; %bb.52:
	ldr	x0, [x21, _gRotationSource@PAGEOFF]
	str	x8, [x21, _gRotationSource@PAGEOFF]
	bl	_objc_release
	sub	w9, w19, #1
Lloh962:
	adrp	x8, l__unnamed_cfstring_.570@PAGE
Lloh963:
	add	x8, x8, l__unnamed_cfstring_.570@PAGEOFF
	cmp	w9, #4
	b.lo	LBB11_55
; %bb.53:
	ldr	x0, [x21, _gRotationSource@PAGEOFF]
	str	x8, [x21, _gRotationSource@PAGEOFF]
	bl	_objc_release
	sub	w9, w22, #1
Lloh964:
	adrp	x8, l__unnamed_cfstring_.582@PAGE
Lloh965:
	add	x8, x8, l__unnamed_cfstring_.582@PAGEOFF
	cmp	w9, #4
	b.lo	LBB11_55
; %bb.54:
	ldr	x0, [x21, _gRotationSource@PAGEOFF]
	str	x8, [x21, _gRotationSource@PAGEOFF]
	bl	_objc_release
	sub	w9, w23, #1
Lloh966:
	adrp	x8, l__unnamed_cfstring_.576@PAGE
Lloh967:
	add	x8, x8, l__unnamed_cfstring_.576@PAGEOFF
	cmp	w9, #4
	b.hs	LBB11_60
LBB11_55:
Lloh968:
	adrp	x10, l_switch.table.tsp_refresh_geometry.1152@PAGE
Lloh969:
	add	x10, x10, l_switch.table.tsp_refresh_geometry.1152@PAGEOFF
	ldr	w19, [x10, w9, uxtw #2]
LBB11_56:
	ldr	x0, [x21, _gRotationSource@PAGEOFF]
	str	x8, [x21, _gRotationSource@PAGEOFF]
	bl	_objc_release
LBB11_57:
	str	w19, [x20, _gDetectedRotation@PAGEOFF]
	mov	w8, #1                          ; =0x1
	strb	w8, [x25, _gHaveRotation@PAGEOFF]
LBB11_58:
Lloh970:
	adrp	x8, _gNatW@PAGE
	str	d8, [x8, _gNatW@PAGEOFF]
Lloh971:
	adrp	x8, _gNatH@PAGE
	str	d9, [x8, _gNatH@PAGEOFF]
Lloh972:
	adrp	x8, _gRotation@PAGE
	str	w19, [x8, _gRotation@PAGEOFF]
Lloh973:
	adrp	x8, _gHaveGeometry@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gHaveGeometry@PAGEOFF]
LBB11_59:
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #96               ; 16-byte Folded Reload
	retab
LBB11_60:
	ldr	x0, [x21, _gRotationSource@PAGEOFF]
	str	x8, [x21, _gRotationSource@PAGEOFF]
	bl	_objc_release
	ldrb	w8, [x25, _gHaveRotation@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB11_62
; %bb.61:
	ldr	w19, [x20, _gDetectedRotation@PAGEOFF]
	ldr	x0, [x21, _gRotationSource@PAGEOFF]
Lloh974:
	adrp	x8, l__unnamed_cfstring_.926@PAGE
Lloh975:
	add	x8, x8, l__unnamed_cfstring_.926@PAGEOFF
	str	x8, [x21, _gRotationSource@PAGEOFF]
	bl	_objc_release
	tbz	w19, #31, LBB11_57
LBB11_62:
	mov	w19, #0                         ; =0x0
Lloh976:
	adrp	x8, l__unnamed_cfstring_.12@PAGE
Lloh977:
	add	x8, x8, l__unnamed_cfstring_.12@PAGEOFF
	b	LBB11_56
LBB11_63:
Ltmp997:
	cmp	w1, #1
	b.ne	LBB11_73
; %bb.64:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w23, #0                         ; =0x0
	b	LBB11_51
LBB11_65:
Ltmp982:
	cmp	w1, #1
	b.ne	LBB11_73
; %bb.66:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w21, #0                         ; =0x0
	b	LBB11_28
LBB11_67:
Ltmp975:
	cmp	w1, #1
	b.ne	LBB11_73
; %bb.68:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w20, #0                         ; =0x0
	b	LBB11_20
LBB11_69:
Ltmp970:
	cmp	w1, #1
	b.ne	LBB11_73
; %bb.70:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w19, #0                         ; =0x0
	b	LBB11_17
LBB11_71:
Ltmp960:
	cmp	w1, #1
	b.ne	LBB11_73
; %bb.72:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB11_4
LBB11_73:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh920, Lloh921, Lloh922
	.loh AdrpLdrGotLdr	Lloh917, Lloh918, Lloh919
	.loh AdrpLdr	Lloh925, Lloh926
	.loh AdrpAdrp	Lloh923, Lloh925
	.loh AdrpLdr	Lloh923, Lloh924
	.loh AdrpLdr	Lloh927, Lloh928
	.loh AdrpLdr	Lloh931, Lloh932
	.loh AdrpAdrp	Lloh929, Lloh931
	.loh AdrpLdr	Lloh929, Lloh930
	.loh AdrpLdr	Lloh935, Lloh936
	.loh AdrpAdrp	Lloh933, Lloh935
	.loh AdrpLdr	Lloh933, Lloh934
	.loh AdrpLdr	Lloh937, Lloh938
	.loh AdrpLdr	Lloh939, Lloh940
	.loh AdrpLdr	Lloh941, Lloh942
	.loh AdrpLdr	Lloh943, Lloh944
	.loh AdrpLdr	Lloh945, Lloh946
	.loh AdrpLdr	Lloh947, Lloh948
	.loh AdrpLdr	Lloh949, Lloh950
	.loh AdrpAdd	Lloh951, Lloh952
	.loh AdrpLdr	Lloh953, Lloh954
	.loh AdrpLdr	Lloh955, Lloh956
	.loh AdrpAdd	Lloh960, Lloh961
	.loh AdrpAdrp	Lloh959, Lloh960
	.loh AdrpAdrp	Lloh958, Lloh959
	.loh AdrpAdrp	Lloh957, Lloh958
	.loh AdrpAdd	Lloh962, Lloh963
	.loh AdrpAdd	Lloh964, Lloh965
	.loh AdrpAdd	Lloh966, Lloh967
	.loh AdrpAdd	Lloh968, Lloh969
	.loh AdrpAdrp	Lloh972, Lloh973
	.loh AdrpAdrp	Lloh971, Lloh972
	.loh AdrpAdrp	Lloh970, Lloh971
	.loh AdrpAdd	Lloh974, Lloh975
	.loh AdrpAdd	Lloh976, Lloh977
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
	.uleb128 Ltmp956-Lfunc_begin10          ; >> Call Site 1 <<
	.uleb128 Ltmp959-Ltmp956                ;   Call between Ltmp956 and Ltmp959
	.uleb128 Ltmp960-Lfunc_begin10          ;     jumps to Ltmp960
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp959-Lfunc_begin10          ; >> Call Site 2 <<
	.uleb128 Ltmp961-Ltmp959                ;   Call between Ltmp959 and Ltmp961
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp961-Lfunc_begin10          ; >> Call Site 3 <<
	.uleb128 Ltmp964-Ltmp961                ;   Call between Ltmp961 and Ltmp964
	.uleb128 Ltmp965-Lfunc_begin10          ;     jumps to Ltmp965
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp964-Lfunc_begin10          ; >> Call Site 4 <<
	.uleb128 Ltmp966-Ltmp964                ;   Call between Ltmp964 and Ltmp966
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp966-Lfunc_begin10          ; >> Call Site 5 <<
	.uleb128 Ltmp969-Ltmp966                ;   Call between Ltmp966 and Ltmp969
	.uleb128 Ltmp970-Lfunc_begin10          ;     jumps to Ltmp970
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp969-Lfunc_begin10          ; >> Call Site 6 <<
	.uleb128 Ltmp971-Ltmp969                ;   Call between Ltmp969 and Ltmp971
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp971-Lfunc_begin10          ; >> Call Site 7 <<
	.uleb128 Ltmp974-Ltmp971                ;   Call between Ltmp971 and Ltmp974
	.uleb128 Ltmp975-Lfunc_begin10          ;     jumps to Ltmp975
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp974-Lfunc_begin10          ; >> Call Site 8 <<
	.uleb128 Ltmp976-Ltmp974                ;   Call between Ltmp974 and Ltmp976
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp976-Lfunc_begin10          ; >> Call Site 9 <<
	.uleb128 Ltmp981-Ltmp976                ;   Call between Ltmp976 and Ltmp981
	.uleb128 Ltmp982-Lfunc_begin10          ;     jumps to Ltmp982
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp981-Lfunc_begin10          ; >> Call Site 10 <<
	.uleb128 Ltmp983-Ltmp981                ;   Call between Ltmp981 and Ltmp983
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp983-Lfunc_begin10          ; >> Call Site 11 <<
	.uleb128 Ltmp984-Ltmp983                ;   Call between Ltmp983 and Ltmp984
	.uleb128 Ltmp985-Lfunc_begin10          ;     jumps to Ltmp985
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp986-Lfunc_begin10          ; >> Call Site 12 <<
	.uleb128 Ltmp991-Ltmp986                ;   Call between Ltmp986 and Ltmp991
	.uleb128 Ltmp992-Lfunc_begin10          ;     jumps to Ltmp992
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp991-Lfunc_begin10          ; >> Call Site 13 <<
	.uleb128 Ltmp993-Ltmp991                ;   Call between Ltmp991 and Ltmp993
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp993-Lfunc_begin10          ; >> Call Site 14 <<
	.uleb128 Ltmp996-Ltmp993                ;   Call between Ltmp993 and Ltmp996
	.uleb128 Ltmp997-Lfunc_begin10          ;     jumps to Ltmp997
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp996-Lfunc_begin10          ; >> Call Site 15 <<
	.uleb128 Lfunc_end10-Ltmp996            ;   Call between Ltmp996 and Lfunc_end10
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
Ltmp2056:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2056
Lttbase10:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tsp_layout_button
_tsp_layout_button:                     ; @tsp_layout_button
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
	adrp	x19, _gButtonWin@PAGE
	ldr	x0, [x19, _gButtonWin@PAGEOFF]
	adrp	x20, _gButtonView@PAGE
	ldr	x8, [x20, _gButtonView@PAGEOFF]
	adrp	x21, _gButtonLabel@PAGE
	ldr	x9, [x21, _gButtonLabel@PAGEOFF]
	cmp	x0, #0
	ccmp	x8, #0, #4, ne
	ccmp	x9, #0, #4, ne
	b.eq	LBB12_22
; %bb.1:
Lloh978:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh979:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh980:
	ldr	w8, [x8]
Lloh981:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh982:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh983:
	ldr	w9, [x9]
	adrp	x10, _gHaveGeometry@PAGE
	ldrb	w10, [x10, _gHaveGeometry@PAGEOFF]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	ccmp	w10, #0, #4, ne
	b.eq	LBB12_22
; %bb.2:
	adrp	x22, _gWindowModeKnown@PAGE
	ldrb	w8, [x22, _gWindowModeKnown@PAGEOFF]
	tbnz	w8, #0, LBB12_7
; %bb.3:
Lloh984:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.904@PAGE
Lloh985:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.904@PAGEOFF]
Ltmp998:
	bl	_objc_msgSend
Ltmp999:
; %bb.4:
	mov.16b	v8, v2
	mov.16b	v9, v3
	fmov	d0, #1.00000000
	fcmp	d2, d0
	fccmp	d3, d0, #0, hi
	b.ls	LBB12_22
; %bb.5:
	adrp	x23, _gNatW@PAGE
	ldr	d2, [x23, _gNatW@PAGEOFF]
	adrp	x24, _gNatH@PAGE
	ldr	d3, [x24, _gNatH@PAGEOFF]
Ltmp1000:
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_ti_window_mode
Ltmp1001:
; %bb.6:
	adrp	x8, _gWindowMode@PAGE
	str	w0, [x8, _gWindowMode@PAGEOFF]
	mov	w8, #1                          ; =0x1
	strb	w8, [x22, _gWindowModeKnown@PAGEOFF]
Lloh986:
	adrp	x8, l_.str.953@PAGE
Lloh987:
	add	x8, x8, l_.str.953@PAGEOFF
Lloh988:
	adrp	x9, l_.str.952@PAGE
Lloh989:
	add	x9, x9, l_.str.952@PAGEOFF
	cmp	w0, #1
	csel	x8, x9, x8, eq
	ldr	d0, [x23, _gNatW@PAGEOFF]
	ldr	d1, [x24, _gNatH@PAGEOFF]
Ltmp1002:
	stp	d0, d1, [sp, #24]
	stp	d8, d9, [sp, #8]
	str	x8, [sp]
Lloh990:
	adrp	x0, l__unnamed_cfstring_.951@PAGE
Lloh991:
	add	x0, x0, l__unnamed_cfstring_.951@PAGEOFF
	bl	_rl_log
Ltmp1003:
LBB12_7:
	stp	xzr, xzr, [sp, #64]
	adrp	x22, _gRotation@PAGE
	ldr	w0, [x22, _gRotation@PAGEOFF]
	adrp	x24, _gNatW@PAGE
	ldr	d0, [x24, _gNatW@PAGEOFF]
	adrp	x23, _gNatH@PAGE
	ldr	d1, [x23, _gNatH@PAGEOFF]
Ltmp1005:
	add	x1, sp, #72
	add	x2, sp, #64
	bl	_ti_logical_size
Ltmp1006:
; %bb.8:
Lloh992:
	adrp	x8, _gCfg@PAGE
Lloh993:
	ldr	d0, [x8, _gCfg@PAGEOFF]
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
	mov	x9, #4642648265865560064        ; =0x406e000000000000
	fmov	d1, x9
	fcmp	d0, d1
	fcsel	d1, d1, d0, gt
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x8, x9
	mov	x8, #4631389266797133824        ; =0x4046000000000000
	fmov	d2, x8
	fccmp	d0, d2, #8, le
	fcsel	d8, d2, d1, mi
	stp	xzr, xzr, [sp, #48]
	adrp	x8, _gHasSavedPos@PAGE
	ldrb	w8, [x8, _gHasSavedPos@PAGEOFF]
	adrp	x26, _gButtonNatX@PAGE
	adrp	x27, _gButtonNatY@PAGE
	tbz	w8, #0, LBB12_11
; %bb.9:
	ldr	w0, [x22, _gRotation@PAGEOFF]
	ldr	d0, [x24, _gNatW@PAGEOFF]
	ldr	d1, [x23, _gNatH@PAGEOFF]
	ldr	d2, [x26, _gButtonNatX@PAGEOFF]
	ldr	d3, [x27, _gButtonNatY@PAGEOFF]
Ltmp1010:
	add	x1, sp, #56
	add	x2, sp, #48
	bl	_ti_natural_to_logical
Ltmp1011:
; %bb.10:
	ldp	d1, d0, [sp, #48]
	ldp	d3, d2, [sp, #64]
Ltmp1012:
	add	x0, sp, #56
	add	x1, sp, #48
	mov.16b	v4, v8
	bl	_tsp_clamp_button_center
Ltmp1013:
	b	LBB12_12
LBB12_11:
	ldp	d1, d0, [sp, #64]
Ltmp1008:
	add	x0, sp, #56
	add	x1, sp, #48
	mov.16b	v2, v8
	bl	_tsp_default_button_center
Ltmp1009:
LBB12_12:
	ldr	w0, [x22, _gRotation@PAGEOFF]
	ldr	d0, [x24, _gNatW@PAGEOFF]
	ldr	d1, [x23, _gNatH@PAGEOFF]
	ldp	d3, d2, [sp, #48]
Ltmp1014:
Lloh994:
	adrp	x1, _gButtonNatX@PAGE
Lloh995:
	add	x1, x1, _gButtonNatX@PAGEOFF
Lloh996:
	adrp	x2, _gButtonNatY@PAGE
Lloh997:
	add	x2, x2, _gButtonNatY@PAGEOFF
	bl	_ti_logical_to_natural
Ltmp1015:
; %bb.13:
	ldp	d1, d0, [sp, #48]
Lloh998:
	adrp	x8, _gButtonUx@PAGE
	str	d0, [x8, _gButtonUx@PAGEOFF]
Lloh999:
	adrp	x8, _gButtonUy@PAGE
	str	d1, [x8, _gButtonUy@PAGEOFF]
	adrp	x25, _gWindowMode@PAGE
	ldr	w8, [x25, _gWindowMode@PAGEOFF]
	ldr	d2, [x26, _gButtonNatX@PAGEOFF]
	ldr	d3, [x27, _gButtonNatY@PAGEOFF]
	cmp	w8, #0
	fcsel	d1, d3, d1, eq
	fcsel	d0, d2, d0, eq
	fmov	d2, #0.50000000
	fmul	d2, d8, d2
	fsub	d9, d0, d2
	fsub	d10, d1, d2
	ldr	x0, [x19, _gButtonWin@PAGEOFF]
Lloh1000:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.955@PAGE
Lloh1001:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.955@PAGEOFF]
Ltmp1017:
	mov	x1, x19
	mov.16b	v0, v9
	mov.16b	v1, v10
	mov.16b	v2, v8
	mov.16b	v3, v8
	bl	_objc_msgSend
Ltmp1018:
; %bb.14:
	ldr	x0, [x20, _gButtonView@PAGEOFF]
Ltmp1019:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x1, x19
	mov.16b	v2, v8
	mov.16b	v3, v8
	bl	_objc_msgSend
Ltmp1020:
; %bb.15:
	fmov	d0, #-12.00000000
	fadd	d2, d8, d0
	ldr	x0, [x21, _gButtonLabel@PAGEOFF]
Ltmp1021:
	fmov	d0, #6.00000000
	fmov	d1, #6.00000000
	mov	x1, x19
	mov.16b	v3, v2
	bl	_objc_msgSend
Ltmp1022:
; %bb.16:
	adrp	x21, _gCfg@PAGE+80
	ldr	w0, [x21, _gCfg@PAGEOFF+80]
Ltmp1023:
	mov.16b	v0, v8
	bl	_tsp_corner_radius
Ltmp1024:
; %bb.17:
	mov.16b	v11, v0
	ldr	x0, [x20, _gButtonView@PAGEOFF]
Lloh1002:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.957@PAGE
Lloh1003:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.957@PAGEOFF]
Ltmp1025:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1026:
; %bb.18:
	mov	x19, x0
Lloh1004:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.959@PAGE
Lloh1005:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.959@PAGEOFF]
Ltmp1027:
	mov.16b	v0, v11
	bl	_objc_msgSend
Ltmp1028:
; %bb.19:
	mov	x0, x19
	bl	_objc_release
Ltmp1029:
Lloh1006:
	adrp	x0, _gLock@PAGE
Lloh1007:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1030:
; %bb.20:
	ldr	d0, [x24, _gNatW@PAGEOFF]
Lloh1008:
	adrp	x8, _gShared@PAGE+16
Lloh1009:
	add	x8, x8, _gShared@PAGEOFF+16
	ldr	d1, [x23, _gNatH@PAGEOFF]
	stp	d0, d1, [x8]
	ldr	w9, [x22, _gRotation@PAGEOFF]
	ldr	w10, [x25, _gWindowMode@PAGEOFF]
	stp	w9, w10, [x8, #16]
	stp	d9, d10, [x8, #24]
	stp	d8, d8, [x8, #40]
	mov	w9, #1                          ; =0x1
	str	w9, [x8, #56]
	ldp	d1, d0, [sp, #48]
	stp	d0, d1, [x8, #64]
Lloh1010:
	adrp	x9, _gCfg@PAGE+64
Lloh1011:
	ldr	d0, [x9, _gCfg@PAGEOFF+64]
	stp	d0, d8, [x8, #128]
Ltmp1031:
Lloh1012:
	adrp	x0, _gLock@PAGE
Lloh1013:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1032:
; %bb.21:
	ldr	w8, [x21, _gCfg@PAGEOFF+80]
Lloh1014:
	adrp	x9, _gTSShapeAtomic@PAGE
Lloh1015:
	add	x9, x9, _gTSShapeAtomic@PAGEOFF
	stlr	w8, [x9]
	mov	x8, #4636737291354636288        ; =0x4059000000000000
	fmov	d0, x8
	fmul	d0, d8, d0
	fcvtas	x8, d0
Lloh1016:
	adrp	x9, _gTSSizeMilliPt@PAGE
Lloh1017:
	add	x9, x9, _gTSSizeMilliPt@PAGEOFF
	stlr	w8, [x9]
Ltmp1033:
	bl	_tsp_apply_button_style
Ltmp1034:
LBB12_22:
	ldp	x29, x30, [sp, #192]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #176]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #160]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #144]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #128]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #112]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #96]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #80]             ; 16-byte Folded Reload
	add	sp, sp, #208
	retab
LBB12_23:
Ltmp1007:
	b	LBB12_27
LBB12_24:
Ltmp1004:
	b	LBB12_27
LBB12_25:
Ltmp1016:
	b	LBB12_27
LBB12_26:
Ltmp1035:
LBB12_27:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB12_32
; %bb.28:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1018:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh1019:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh1020:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.593@PAGE
Lloh1021:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.593@PAGEOFF]
Ltmp1036:
	str	x19, [sp]
Lloh1022:
	adrp	x2, l__unnamed_cfstring_.962@PAGE
Lloh1023:
	add	x2, x2, l__unnamed_cfstring_.962@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1037:
; %bb.29:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp1038:
	str	x19, [sp]
Lloh1024:
	adrp	x0, l__unnamed_cfstring_.965@PAGE
Lloh1025:
	add	x0, x0, l__unnamed_cfstring_.965@PAGEOFF
	bl	_rl_log
Ltmp1039:
; %bb.30:
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB12_22
LBB12_31:
Ltmp1040:
	mov	x19, x0
	bl	_objc_end_catch
LBB12_32:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh981, Lloh982, Lloh983
	.loh AdrpLdrGotLdr	Lloh978, Lloh979, Lloh980
	.loh AdrpLdr	Lloh984, Lloh985
	.loh AdrpAdd	Lloh990, Lloh991
	.loh AdrpAdd	Lloh988, Lloh989
	.loh AdrpAdd	Lloh986, Lloh987
	.loh AdrpLdr	Lloh992, Lloh993
	.loh AdrpAdd	Lloh996, Lloh997
	.loh AdrpAdd	Lloh994, Lloh995
	.loh AdrpLdr	Lloh1000, Lloh1001
	.loh AdrpAdrp	Lloh998, Lloh999
	.loh AdrpLdr	Lloh1002, Lloh1003
	.loh AdrpLdr	Lloh1004, Lloh1005
	.loh AdrpAdd	Lloh1006, Lloh1007
	.loh AdrpAdd	Lloh1012, Lloh1013
	.loh AdrpLdr	Lloh1010, Lloh1011
	.loh AdrpAdd	Lloh1008, Lloh1009
	.loh AdrpAdd	Lloh1016, Lloh1017
	.loh AdrpAdd	Lloh1014, Lloh1015
	.loh AdrpAdd	Lloh1022, Lloh1023
	.loh AdrpLdr	Lloh1020, Lloh1021
	.loh AdrpAdrp	Lloh1018, Lloh1020
	.loh AdrpLdr	Lloh1018, Lloh1019
	.loh AdrpAdd	Lloh1024, Lloh1025
Lfunc_end11:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table12:
Lexception11:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase11-Lttbaseref11
Lttbaseref11:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end11-Lcst_begin11
Lcst_begin11:
	.uleb128 Ltmp998-Lfunc_begin11          ; >> Call Site 1 <<
	.uleb128 Ltmp1003-Ltmp998               ;   Call between Ltmp998 and Ltmp1003
	.uleb128 Ltmp1004-Lfunc_begin11         ;     jumps to Ltmp1004
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1005-Lfunc_begin11         ; >> Call Site 2 <<
	.uleb128 Ltmp1006-Ltmp1005              ;   Call between Ltmp1005 and Ltmp1006
	.uleb128 Ltmp1007-Lfunc_begin11         ;     jumps to Ltmp1007
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1010-Lfunc_begin11         ; >> Call Site 3 <<
	.uleb128 Ltmp1015-Ltmp1010              ;   Call between Ltmp1010 and Ltmp1015
	.uleb128 Ltmp1016-Lfunc_begin11         ;     jumps to Ltmp1016
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1017-Lfunc_begin11         ; >> Call Site 4 <<
	.uleb128 Ltmp1028-Ltmp1017              ;   Call between Ltmp1017 and Ltmp1028
	.uleb128 Ltmp1035-Lfunc_begin11         ;     jumps to Ltmp1035
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1028-Lfunc_begin11         ; >> Call Site 5 <<
	.uleb128 Ltmp1029-Ltmp1028              ;   Call between Ltmp1028 and Ltmp1029
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1029-Lfunc_begin11         ; >> Call Site 6 <<
	.uleb128 Ltmp1034-Ltmp1029              ;   Call between Ltmp1029 and Ltmp1034
	.uleb128 Ltmp1035-Lfunc_begin11         ;     jumps to Ltmp1035
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1034-Lfunc_begin11         ; >> Call Site 7 <<
	.uleb128 Ltmp1036-Ltmp1034              ;   Call between Ltmp1034 and Ltmp1036
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1036-Lfunc_begin11         ; >> Call Site 8 <<
	.uleb128 Ltmp1037-Ltmp1036              ;   Call between Ltmp1036 and Ltmp1037
	.uleb128 Ltmp1040-Lfunc_begin11         ;     jumps to Ltmp1040
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1037-Lfunc_begin11         ; >> Call Site 9 <<
	.uleb128 Ltmp1038-Ltmp1037              ;   Call between Ltmp1037 and Ltmp1038
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1038-Lfunc_begin11         ; >> Call Site 10 <<
	.uleb128 Ltmp1039-Ltmp1038              ;   Call between Ltmp1038 and Ltmp1039
	.uleb128 Ltmp1040-Lfunc_begin11         ;     jumps to Ltmp1040
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1039-Lfunc_begin11         ; >> Call Site 11 <<
	.uleb128 Lfunc_end11-Ltmp1039           ;   Call between Ltmp1039 and Lfunc_end11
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
Ltmp2057:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2057
Lttbase11:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tsp_summary_dict
_tsp_summary_dict:                      ; @tsp_summary_dict
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #176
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
	mov	x21, x0
Lloh1026:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1027:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1028:
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
Lloh1029:
	adrp	x8, l__unnamed_cfstring_.968@PAGE
Lloh1030:
	add	x8, x8, l__unnamed_cfstring_.968@PAGEOFF
	str	x8, [sp, #8]
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w2, [x21]
Lloh1031:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh1032:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh1033:
	adrp	x8, l__unnamed_cfstring_.304@PAGE
Lloh1034:
	add	x8, x8, l__unnamed_cfstring_.304@PAGEOFF
	str	x0, [sp, #48]
	str	x8, [sp, #16]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x21, #8]
Lloh1035:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1036:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #56]
Lloh1037:
	adrp	x8, l__unnamed_cfstring_.309@PAGE
Lloh1038:
	add	x8, x8, l__unnamed_cfstring_.309@PAGEOFF
	str	x8, [sp, #24]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x21, #16]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #64]
Lloh1039:
	adrp	x8, l__unnamed_cfstring_.971@PAGE
Lloh1040:
	add	x8, x8, l__unnamed_cfstring_.971@PAGEOFF
	str	x8, [sp, #32]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x21, #24]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #72]
Lloh1041:
	adrp	x8, l__unnamed_cfstring_.974@PAGE
Lloh1042:
	add	x8, x8, l__unnamed_cfstring_.974@PAGEOFF
	str	x8, [sp, #40]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x21, #32]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #80]
Lloh1043:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGE
Lloh1044:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGEOFF]
Lloh1045:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.114@PAGE
Lloh1046:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.114@PAGEOFF]
	add	x2, sp, #48
	add	x3, sp, #8
	mov	w4, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-72]
Lloh1047:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1048:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1049:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB13_2
; %bb.1:
	mov	x0, x21
	ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #96]             ; 16-byte Folded Reload
	add	sp, sp, #176
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2058
	brk	#0xc471
Ltmp2058:
	b	_objc_autoreleaseReturnValue
LBB13_2:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh1047, Lloh1048, Lloh1049
	.loh AdrpLdr	Lloh1045, Lloh1046
	.loh AdrpAdrp	Lloh1043, Lloh1045
	.loh AdrpLdr	Lloh1043, Lloh1044
	.loh AdrpAdd	Lloh1041, Lloh1042
	.loh AdrpAdd	Lloh1039, Lloh1040
	.loh AdrpAdd	Lloh1037, Lloh1038
	.loh AdrpLdr	Lloh1035, Lloh1036
	.loh AdrpAdd	Lloh1033, Lloh1034
	.loh AdrpLdr	Lloh1031, Lloh1032
	.loh AdrpAdd	Lloh1029, Lloh1030
	.loh AdrpLdrGotLdr	Lloh1026, Lloh1027, Lloh1028
	.cfi_endproc
                                        ; -- End function
	.globl	_tapspam_config                 ; -- Begin function tapspam_config
	.p2align	2
_tapspam_config:                        ; @tapspam_config
Lfunc_begin12:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception12
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	sub	sp, sp, #528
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
Lloh1050:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1051:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1052:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	str	x0, [sp, #152]                  ; 8-byte Folded Spill
	bl	_objc_retain
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB14_3
; %bb.1:
Lloh1053:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1054:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1055:
	ldr	w8, [x8]
Lloh1056:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1057:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1058:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB14_5
; %bb.2:
Lloh1059:
	adrp	x0, l__unnamed_cfstring_.596@PAGE
Lloh1060:
	add	x0, x0, l__unnamed_cfstring_.596@PAGEOFF
	b	LBB14_4
LBB14_3:
Lloh1061:
	adrp	x0, l__unnamed_cfstring_.588@PAGE
Lloh1062:
	add	x0, x0, l__unnamed_cfstring_.588@PAGEOFF
LBB14_4:
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	LBB14_317
LBB14_5:
Lloh1063:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGE
Lloh1064:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGEOFF]
Ltmp1041:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1042:
; %bb.6:
Ltmp1043:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp1044:
; %bb.7:
	tbnz	w0, #0, LBB14_9
; %bb.8:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
Lloh1065:
	adrp	x8, ___NSDictionary0__struct@GOTPAGE
Lloh1066:
	ldr	x8, [x8, ___NSDictionary0__struct@GOTPAGEOFF]
	str	x8, [sp, #152]                  ; 8-byte Folded Spill
LBB14_9:
Ltmp1045:
Lloh1067:
	adrp	x0, l__unnamed_cfstring_.340@PAGE
Lloh1068:
	add	x0, x0, l__unnamed_cfstring_.340@PAGEOFF
	bl	_tsp_abort_session
Ltmp1046:
; %bb.10:
Ltmp1047:
	bl	_tsp_refresh_geometry
Ltmp1048:
; %bb.11:
Lloh1069:
	adrp	x9, _gCfg@PAGE
Lloh1070:
	add	x9, x9, _gCfg@PAGEOFF
	ldp	q0, q1, [x9, #32]
	stp	q0, q1, [sp, #320]
	ldr	q0, [x9, #64]
	str	q0, [sp, #352]
	ldr	x8, [x9, #80]
	str	x8, [sp, #368]
	ldp	q0, q1, [x9]
	stp	q0, q1, [sp, #288]
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.597@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.597@PAGEOFF]
Lloh1071:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.599@PAGE
Lloh1072:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.599@PAGEOFF]
Ltmp1050:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
Ltmp1051:
; %bb.12:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.597@PAGEOFF]
Ltmp1053:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
Ltmp1054:
; %bb.13:
	str	xzr, [sp, #280]
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w8, [x8, _gEnabledPref@PAGEOFF]
	str	w8, [sp, #24]                   ; 4-byte Folded Spill
Lloh1073:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.601@PAGE
Lloh1074:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.601@PAGEOFF]
Ltmp1056:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]                  ; 8-byte Folded Spill
Ltmp1057:
; %bb.14:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #208]
	ldr	x19, [sp, #136]                 ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
Lloh1075:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.603@PAGE
Lloh1076:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.603@PAGEOFF]
Ltmp1058:
	add	x2, sp, #208
	sub	x3, x29, #224
	mov	x0, x19
	str	x1, [sp, #80]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1059:
; %bb.15:
	mov	x26, x0
	cbz	x0, LBB14_156
; %bb.16:
	str	wzr, [sp, #28]                  ; 4-byte Folded Spill
	stp	xzr, xzr, [sp, #32]             ; 16-byte Folded Spill
	stp	xzr, xzr, [sp, #48]             ; 16-byte Folded Spill
	str	wzr, [sp, #132]                 ; 4-byte Folded Spill
	str	wzr, [sp, #20]                  ; 4-byte Folded Spill
	ldr	x8, [sp, #224]
	ldr	x19, [x8]
                                        ; implicit-def: $x0
                                        ; kill: killed $x0
LBB14_17:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB14_18 Depth 2
	mov	x27, #0                         ; =0x0
Lloh1077:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh1078:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Lloh1079:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.605@PAGE
Lloh1080:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.605@PAGEOFF]
Lloh1081:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.613@PAGE
Lloh1082:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.613@PAGEOFF]
Lloh1083:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.625@PAGE
Lloh1084:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.625@PAGEOFF]
Lloh1085:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh1086:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	stp	x9, x8, [sp, #64]               ; 16-byte Folded Spill
Lloh1087:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.615@PAGE
Lloh1088:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.615@PAGEOFF]
Lloh1089:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.617@PAGE
Lloh1090:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.617@PAGEOFF]
	stp	x9, x8, [sp, #104]              ; 16-byte Folded Spill
Lloh1091:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.90@PAGE
Lloh1092:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.90@PAGEOFF]
	str	x8, [sp, #96]                   ; 8-byte Folded Spill
LBB14_18:                               ;   Parent Loop BB14_17 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB14_20
; %bb.19:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1061:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp1062:
LBB14_20:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	x8, [sp, #216]
	add	x8, x8, x27, lsl #3
	ldr	x22, [x8]
Ltmp1064:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x25
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1065:
; %bb.21:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1066:
	mov	x20, x0
	mov	x0, x22
	mov	x1, x24
Lloh1093:
	adrp	x2, l__unnamed_cfstring_.234@PAGE
Lloh1094:
	add	x2, x2, l__unnamed_cfstring_.234@PAGEOFF
	bl	_objc_msgSend
Ltmp1067:
; %bb.22:                               ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_27
; %bb.23:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1068:
	mov	x0, x22
	mov	x1, x24
Lloh1095:
	adrp	x2, l__unnamed_cfstring_.608@PAGE
Lloh1096:
	add	x2, x2, l__unnamed_cfstring_.608@PAGEOFF
	bl	_objc_msgSend
Ltmp1069:
; %bb.24:                               ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_27
; %bb.25:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1070:
	mov	x0, x22
	mov	x1, x24
Lloh1097:
	adrp	x2, l__unnamed_cfstring_.611@PAGE
Lloh1098:
	add	x2, x2, l__unnamed_cfstring_.611@PAGEOFF
	bl	_objc_msgSend
Ltmp1071:
; %bb.26:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_30
LBB14_27:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1201:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1202:
; %bb.28:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.29:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #288]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #132]                  ; 4-byte Folded Spill
	b	LBB14_141
LBB14_30:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1072:
	mov	x0, x22
	mov	x1, x24
Lloh1099:
	adrp	x2, l__unnamed_cfstring_.147@PAGE
Lloh1100:
	add	x2, x2, l__unnamed_cfstring_.147@PAGEOFF
	bl	_objc_msgSend
Ltmp1073:
; %bb.31:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_52
; %bb.32:                               ;   in Loop: Header=BB14_18 Depth=2
Lloh1101:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1102:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp1171:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1172:
; %bb.33:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1173:
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
Ltmp1174:
; %bb.34:                               ;   in Loop: Header=BB14_18 Depth=2
	mov	x21, x0
	mov	x0, x20
	tbz	w21, #0, LBB14_37
; %bb.35:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1175:
	mov	x0, x20
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]                  ; 8-byte Folded Spill
Ltmp1176:
; %bb.36:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
LBB14_37:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1177:
	bl	_tsp_trim_lower
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1178:
; %bb.38:                               ;   in Loop: Header=BB14_18 Depth=2
	mov	x28, x0
	tbz	w21, #0, LBB14_40
; %bb.39:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1180:
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1181:
LBB14_40:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	cbz	x28, LBB14_50
; %bb.41:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1182:
	mov	x0, x28
	bl	_objc_retainAutorelease
Ltmp1183:
; %bb.42:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1184:
	mov	x0, x28
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1185:
; %bb.43:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1186:
	bl	_tsp_shape_from_string
Ltmp1187:
; %bb.44:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	tbnz	w0, #31, LBB14_50
; %bb.45:                               ;   in Loop: Header=BB14_18 Depth=2
	str	w0, [sp, #368]
Lloh1103:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh1104:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Ltmp1188:
	bl	_tsp_shape_name
Ltmp1189:
; %bb.46:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1190:
	mov	x2, x0
	mov	x0, x21
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1191:
; %bb.47:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1192:
	mov	x21, x0
Lloh1105:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1106:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	mov	x1, x22
	mov	x2, x21
	bl	_prefs_set
Ltmp1193:
; %bb.48:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1194:
	mov	x0, x21
	bl	_objc_release
Ltmp1195:
; %bb.49:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
LBB14_50:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1196:
	mov	x0, x1
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
Ltmp1197:
; %bb.51:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1199:
	mov	x0, x28
	bl	_objc_release
Ltmp1200:
	b	LBB14_141
LBB14_52:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1074:
	mov	x0, x22
	mov	x1, x24
Lloh1107:
	adrp	x2, l__unnamed_cfstring_.150@PAGE
Lloh1108:
	add	x2, x2, l__unnamed_cfstring_.150@PAGEOFF
	bl	_objc_msgSend
Ltmp1075:
; %bb.53:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_57
; %bb.54:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1169:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1170:
; %bb.55:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.56:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #296]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #60]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_57:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1076:
	mov	x0, x22
	mov	x1, x24
Lloh1109:
	adrp	x2, l__unnamed_cfstring_.237@PAGE
Lloh1110:
	add	x2, x2, l__unnamed_cfstring_.237@PAGEOFF
	bl	_objc_msgSend
Ltmp1077:
; %bb.58:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_62
; %bb.59:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1167:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1168:
; %bb.60:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.61:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #304]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #56]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_62:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1078:
	mov	x0, x22
	mov	x1, x24
Lloh1111:
	adrp	x2, l__unnamed_cfstring_.240@PAGE
Lloh1112:
	add	x2, x2, l__unnamed_cfstring_.240@PAGEOFF
	bl	_objc_msgSend
Ltmp1079:
; %bb.63:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_67
; %bb.64:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1165:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1166:
; %bb.65:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.66:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #312]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #52]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_67:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1080:
	mov	x0, x22
	mov	x1, x24
Lloh1113:
	adrp	x2, l__unnamed_cfstring_.243@PAGE
Lloh1114:
	add	x2, x2, l__unnamed_cfstring_.243@PAGEOFF
	bl	_objc_msgSend
Ltmp1081:
; %bb.68:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_72
; %bb.69:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1163:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1164:
; %bb.70:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.71:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #320]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #48]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_72:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1082:
	mov	x0, x22
	mov	x1, x24
Lloh1115:
	adrp	x2, l__unnamed_cfstring_.246@PAGE
Lloh1116:
	add	x2, x2, l__unnamed_cfstring_.246@PAGEOFF
	bl	_objc_msgSend
Ltmp1083:
; %bb.73:                               ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_76
; %bb.74:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1084:
	mov	x0, x22
	mov	x1, x24
Lloh1117:
	adrp	x2, l__unnamed_cfstring_.249@PAGE
Lloh1118:
	add	x2, x2, l__unnamed_cfstring_.249@PAGEOFF
	bl	_objc_msgSend
Ltmp1085:
; %bb.75:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_79
LBB14_76:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1161:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1162:
; %bb.77:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.78:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #328]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #44]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_79:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1086:
	mov	x0, x22
	mov	x1, x24
Lloh1119:
	adrp	x2, l__unnamed_cfstring_.258@PAGE
Lloh1120:
	add	x2, x2, l__unnamed_cfstring_.258@PAGEOFF
	bl	_objc_msgSend
Ltmp1087:
; %bb.80:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_84
; %bb.81:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1159:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1160:
; %bb.82:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.83:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #336]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #40]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_84:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1088:
	mov	x0, x22
	mov	x1, x24
Lloh1121:
	adrp	x2, l__unnamed_cfstring_.261@PAGE
Lloh1122:
	add	x2, x2, l__unnamed_cfstring_.261@PAGEOFF
	bl	_objc_msgSend
Ltmp1089:
; %bb.85:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_89
; %bb.86:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1157:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1158:
; %bb.87:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.88:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #344]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #36]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_89:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1090:
	mov	x0, x22
	mov	x1, x24
Lloh1123:
	adrp	x2, l__unnamed_cfstring_.264@PAGE
Lloh1124:
	add	x2, x2, l__unnamed_cfstring_.264@PAGEOFF
	bl	_objc_msgSend
Ltmp1091:
; %bb.90:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_94
; %bb.91:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1155:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1156:
; %bb.92:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.93:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #352]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #32]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_94:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1092:
	mov	x0, x22
	mov	x1, x24
Lloh1125:
	adrp	x2, l__unnamed_cfstring_.267@PAGE
Lloh1126:
	add	x2, x2, l__unnamed_cfstring_.267@PAGEOFF
	bl	_objc_msgSend
Ltmp1093:
; %bb.95:                               ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_100
; %bb.96:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1094:
	mov	x0, x22
	mov	x1, x24
Lloh1127:
	adrp	x2, l__unnamed_cfstring_.620@PAGE
Lloh1128:
	add	x2, x2, l__unnamed_cfstring_.620@PAGEOFF
	bl	_objc_msgSend
Ltmp1095:
; %bb.97:                               ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_100
; %bb.98:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1096:
	mov	x0, x22
	mov	x1, x24
Lloh1129:
	adrp	x2, l__unnamed_cfstring_.623@PAGE
Lloh1130:
	add	x2, x2, l__unnamed_cfstring_.623@PAGEOFF
	bl	_objc_msgSend
Ltmp1097:
; %bb.99:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_103
LBB14_100:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1153:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1154:
; %bb.101:                              ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.102:                              ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #360]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #28]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_103:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1098:
	mov	x0, x22
	mov	x1, x24
Lloh1131:
	adrp	x2, l__unnamed_cfstring_.58@PAGE
Lloh1132:
	add	x2, x2, l__unnamed_cfstring_.58@PAGEOFF
	bl	_objc_msgSend
Ltmp1099:
; %bb.104:                              ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_111
; %bb.105:                              ;   in Loop: Header=BB14_18 Depth=2
Lloh1133:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1134:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp1114:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1115:
; %bb.106:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1116:
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
Ltmp1117:
; %bb.107:                              ;   in Loop: Header=BB14_18 Depth=2
	tbz	w0, #0, LBB14_125
; %bb.108:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1149:
	mov	x0, x20
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	str	w0, [sp, #24]                   ; 4-byte Folded Spill
Ltmp1150:
; %bb.109:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1151:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
Ltmp1152:
; %bb.110:                              ;   in Loop: Header=BB14_18 Depth=2
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #20]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_111:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1100:
	mov	x0, x22
	mov	x1, x24
Lloh1135:
	adrp	x2, l__unnamed_cfstring_.108@PAGE
Lloh1136:
	add	x2, x2, l__unnamed_cfstring_.108@PAGEOFF
	bl	_objc_msgSend
Ltmp1101:
; %bb.112:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_141
; %bb.113:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1102:
	mov	x0, x22
	mov	x1, x24
Lloh1137:
	adrp	x2, l__unnamed_cfstring_.111@PAGE
Lloh1138:
	add	x2, x2, l__unnamed_cfstring_.111@PAGEOFF
	bl	_objc_msgSend
Ltmp1103:
; %bb.114:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_141
; %bb.115:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1104:
	mov	x0, x22
	mov	x1, x24
Lloh1139:
	adrp	x2, l__unnamed_cfstring_.652@PAGE
Lloh1140:
	add	x2, x2, l__unnamed_cfstring_.652@PAGEOFF
	bl	_objc_msgSend
Ltmp1105:
; %bb.116:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_141
; %bb.117:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1106:
	mov	x0, x22
	mov	x1, x24
Lloh1141:
	adrp	x2, l__unnamed_cfstring_.655@PAGE
Lloh1142:
	add	x2, x2, l__unnamed_cfstring_.655@PAGEOFF
	bl	_objc_msgSend
Ltmp1107:
; %bb.118:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_141
; %bb.119:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1108:
	mov	x0, x22
	mov	x1, x24
Lloh1143:
	adrp	x2, l__unnamed_cfstring_.658@PAGE
Lloh1144:
	add	x2, x2, l__unnamed_cfstring_.658@PAGEOFF
	bl	_objc_msgSend
Ltmp1109:
; %bb.120:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_141
; %bb.121:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1110:
	mov	x0, x22
	mov	x1, x24
Lloh1145:
	adrp	x2, l__unnamed_cfstring_.661@PAGE
Lloh1146:
	add	x2, x2, l__unnamed_cfstring_.661@PAGEOFF
	bl	_objc_msgSend
Ltmp1111:
; %bb.122:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_141
; %bb.123:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1112:
	mov	x0, x22
	mov	x1, x24
Lloh1147:
	adrp	x2, l__unnamed_cfstring_.664@PAGE
Lloh1148:
	add	x2, x2, l__unnamed_cfstring_.664@PAGEOFF
	bl	_objc_msgSend
Ltmp1113:
; %bb.124:                              ;   in Loop: Header=BB14_18 Depth=2
	tbz	w0, #0, LBB14_140
	b	LBB14_141
LBB14_125:                              ;   in Loop: Header=BB14_18 Depth=2
Lloh1149:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh1150:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Ltmp1118:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1119:
; %bb.126:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1120:
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
Ltmp1121:
; %bb.127:                              ;   in Loop: Header=BB14_18 Depth=2
	tbz	w0, #0, LBB14_140
; %bb.128:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1122:
	mov	x0, x20
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1123:
; %bb.129:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1124:
	mov	x21, x0
	mov	x1, x24
Lloh1151:
	adrp	x2, l__unnamed_cfstring_.628@PAGE
Lloh1152:
	add	x2, x2, l__unnamed_cfstring_.628@PAGEOFF
	bl	_objc_msgSend
Ltmp1125:
; %bb.130:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_137
; %bb.131:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1126:
	mov	x0, x21
	mov	x1, x24
Lloh1153:
	adrp	x2, l__unnamed_cfstring_.631@PAGE
Lloh1154:
	add	x2, x2, l__unnamed_cfstring_.631@PAGEOFF
	bl	_objc_msgSend
Ltmp1127:
; %bb.132:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_137
; %bb.133:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1128:
	mov	x0, x21
	mov	x1, x24
Lloh1155:
	adrp	x2, l__unnamed_cfstring_.634@PAGE
Lloh1156:
	add	x2, x2, l__unnamed_cfstring_.634@PAGEOFF
	bl	_objc_msgSend
Ltmp1129:
; %bb.134:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_137
; %bb.135:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1130:
	mov	x0, x21
	mov	x1, x24
Lloh1157:
	adrp	x2, l__unnamed_cfstring_.637@PAGE
Lloh1158:
	add	x2, x2, l__unnamed_cfstring_.637@PAGEOFF
	bl	_objc_msgSend
Ltmp1131:
; %bb.136:                              ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_143
LBB14_137:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1144:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
Ltmp1145:
; %bb.138:                              ;   in Loop: Header=BB14_18 Depth=2
	mov	w8, #1                          ; =0x1
	stp	w8, w8, [sp, #20]               ; 8-byte Folded Spill
LBB14_139:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1147:
	mov	x0, x21
	bl	_objc_release
Ltmp1148:
	b	LBB14_141
LBB14_140:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1203:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
Ltmp1204:
LBB14_141:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1206:
	mov	x0, x20
	bl	_objc_release
Ltmp1207:
; %bb.142:                              ;   in Loop: Header=BB14_18 Depth=2
	add	x27, x27, #1
	cmp	x26, x27
	b.ne	LBB14_18
	b	LBB14_154
LBB14_143:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1132:
	mov	x0, x21
	mov	x1, x24
Lloh1159:
	adrp	x2, l__unnamed_cfstring_.640@PAGE
Lloh1160:
	add	x2, x2, l__unnamed_cfstring_.640@PAGEOFF
	bl	_objc_msgSend
Ltmp1133:
; %bb.144:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_151
; %bb.145:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1134:
	mov	x0, x21
	mov	x1, x24
Lloh1161:
	adrp	x2, l__unnamed_cfstring_.643@PAGE
Lloh1162:
	add	x2, x2, l__unnamed_cfstring_.643@PAGEOFF
	bl	_objc_msgSend
Ltmp1135:
; %bb.146:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_151
; %bb.147:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1136:
	mov	x0, x21
	mov	x1, x24
Lloh1163:
	adrp	x2, l__unnamed_cfstring_.646@PAGE
Lloh1164:
	add	x2, x2, l__unnamed_cfstring_.646@PAGEOFF
	bl	_objc_msgSend
Ltmp1137:
; %bb.148:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_151
; %bb.149:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1138:
	mov	x0, x21
	mov	x1, x24
Lloh1165:
	adrp	x2, l__unnamed_cfstring_.649@PAGE
Lloh1166:
	add	x2, x2, l__unnamed_cfstring_.649@PAGEOFF
	bl	_objc_msgSend
Ltmp1139:
; %bb.150:                              ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_153
LBB14_151:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1142:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
Ltmp1143:
; %bb.152:                              ;   in Loop: Header=BB14_18 Depth=2
	mov	w8, #1                          ; =0x1
	stp	w8, wzr, [sp, #20]              ; 8-byte Folded Spill
	b	LBB14_139
LBB14_153:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1140:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
Ltmp1141:
	b	LBB14_139
LBB14_154:                              ;   in Loop: Header=BB14_17 Depth=1
Ltmp1208:
	add	x2, sp, #208
	sub	x3, x29, #224
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #80]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1209:
; %bb.155:                              ;   in Loop: Header=BB14_17 Depth=1
	mov	x26, x0
	cbnz	x0, LBB14_17
	b	LBB14_157
LBB14_156:
	str	wzr, [sp, #28]                  ; 4-byte Folded Spill
	stp	xzr, xzr, [sp, #32]             ; 16-byte Folded Spill
	stp	xzr, xzr, [sp, #48]             ; 16-byte Folded Spill
	str	wzr, [sp, #132]                 ; 4-byte Folded Spill
	str	wzr, [sp, #20]                  ; 4-byte Folded Spill
LBB14_157:
Ltmp1211:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1212:
; %bb.158:
Ltmp1213:
	add	x0, sp, #288
	bl	_tsp_config_clamp
Ltmp1214:
; %bb.159:
	ldr	w8, [sp, #132]                  ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_164
; %bb.160:
Lloh1167:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1168:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #288]
Lloh1169:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1170:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1215:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1216:
; %bb.161:
Ltmp1217:
	mov	x20, x0
Lloh1171:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1172:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1173:
	adrp	x1, l__unnamed_cfstring_.234@PAGE
Lloh1174:
	add	x1, x1, l__unnamed_cfstring_.234@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1218:
; %bb.162:
Ltmp1219:
	mov	x0, x20
	bl	_objc_release
Ltmp1220:
; %bb.163:
Lloh1175:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.613@PAGE
Lloh1176:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.613@PAGEOFF]
Ltmp1221:
Lloh1177:
	adrp	x2, l__unnamed_cfstring_.234@PAGE
Lloh1178:
	add	x2, x2, l__unnamed_cfstring_.234@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1222:
LBB14_164:
	ldr	w8, [sp, #60]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_169
; %bb.165:
Lloh1179:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1180:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #296]
Lloh1181:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1182:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1223:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1224:
; %bb.166:
Ltmp1225:
	mov	x20, x0
Lloh1183:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1184:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1185:
	adrp	x1, l__unnamed_cfstring_.150@PAGE
Lloh1186:
	add	x1, x1, l__unnamed_cfstring_.150@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1226:
; %bb.167:
Ltmp1227:
	mov	x0, x20
	bl	_objc_release
Ltmp1228:
; %bb.168:
Lloh1187:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.613@PAGE
Lloh1188:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.613@PAGEOFF]
Ltmp1229:
Lloh1189:
	adrp	x2, l__unnamed_cfstring_.150@PAGE
Lloh1190:
	add	x2, x2, l__unnamed_cfstring_.150@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1230:
LBB14_169:
	ldr	w8, [sp, #56]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_174
; %bb.170:
Lloh1191:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1192:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #304]
Lloh1193:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1194:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1231:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1232:
; %bb.171:
Ltmp1233:
	mov	x20, x0
Lloh1195:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1196:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1197:
	adrp	x1, l__unnamed_cfstring_.237@PAGE
Lloh1198:
	add	x1, x1, l__unnamed_cfstring_.237@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1234:
; %bb.172:
Ltmp1235:
	mov	x0, x20
	bl	_objc_release
Ltmp1236:
; %bb.173:
Lloh1199:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.613@PAGE
Lloh1200:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.613@PAGEOFF]
Ltmp1237:
Lloh1201:
	adrp	x2, l__unnamed_cfstring_.237@PAGE
Lloh1202:
	add	x2, x2, l__unnamed_cfstring_.237@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1238:
LBB14_174:
	ldr	w8, [sp, #52]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_179
; %bb.175:
Lloh1203:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1204:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #312]
Lloh1205:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1206:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1239:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1240:
; %bb.176:
Ltmp1241:
	mov	x20, x0
Lloh1207:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1208:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1209:
	adrp	x1, l__unnamed_cfstring_.240@PAGE
Lloh1210:
	add	x1, x1, l__unnamed_cfstring_.240@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1242:
; %bb.177:
Ltmp1243:
	mov	x0, x20
	bl	_objc_release
Ltmp1244:
; %bb.178:
Lloh1211:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.613@PAGE
Lloh1212:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.613@PAGEOFF]
Ltmp1245:
Lloh1213:
	adrp	x2, l__unnamed_cfstring_.240@PAGE
Lloh1214:
	add	x2, x2, l__unnamed_cfstring_.240@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1246:
LBB14_179:
	ldr	w8, [sp, #48]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_184
; %bb.180:
Lloh1215:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1216:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #320]
Lloh1217:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1218:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1247:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1248:
; %bb.181:
Ltmp1249:
	mov	x20, x0
Lloh1219:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1220:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1221:
	adrp	x1, l__unnamed_cfstring_.243@PAGE
Lloh1222:
	add	x1, x1, l__unnamed_cfstring_.243@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1250:
; %bb.182:
Ltmp1251:
	mov	x0, x20
	bl	_objc_release
Ltmp1252:
; %bb.183:
Lloh1223:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.613@PAGE
Lloh1224:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.613@PAGEOFF]
Ltmp1253:
Lloh1225:
	adrp	x2, l__unnamed_cfstring_.243@PAGE
Lloh1226:
	add	x2, x2, l__unnamed_cfstring_.243@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1254:
LBB14_184:
	ldr	w8, [sp, #44]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_189
; %bb.185:
Lloh1227:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1228:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #328]
Lloh1229:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1230:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1255:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1256:
; %bb.186:
Ltmp1257:
	mov	x20, x0
Lloh1231:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1232:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1233:
	adrp	x1, l__unnamed_cfstring_.246@PAGE
Lloh1234:
	add	x1, x1, l__unnamed_cfstring_.246@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1258:
; %bb.187:
Ltmp1259:
	mov	x0, x20
	bl	_objc_release
Ltmp1260:
; %bb.188:
Lloh1235:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.613@PAGE
Lloh1236:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.613@PAGEOFF]
Ltmp1261:
Lloh1237:
	adrp	x2, l__unnamed_cfstring_.246@PAGE
Lloh1238:
	add	x2, x2, l__unnamed_cfstring_.246@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1262:
LBB14_189:
	ldr	w8, [sp, #40]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_194
; %bb.190:
Lloh1239:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1240:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #336]
Lloh1241:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1242:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1263:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1264:
; %bb.191:
Ltmp1265:
	mov	x20, x0
Lloh1243:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1244:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1245:
	adrp	x1, l__unnamed_cfstring_.258@PAGE
Lloh1246:
	add	x1, x1, l__unnamed_cfstring_.258@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1266:
; %bb.192:
Ltmp1267:
	mov	x0, x20
	bl	_objc_release
Ltmp1268:
; %bb.193:
Lloh1247:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.613@PAGE
Lloh1248:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.613@PAGEOFF]
Ltmp1269:
Lloh1249:
	adrp	x2, l__unnamed_cfstring_.258@PAGE
Lloh1250:
	add	x2, x2, l__unnamed_cfstring_.258@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1270:
LBB14_194:
	ldr	w8, [sp, #36]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_199
; %bb.195:
Lloh1251:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1252:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #344]
Lloh1253:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1254:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1271:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1272:
; %bb.196:
Ltmp1273:
	mov	x20, x0
Lloh1255:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1256:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1257:
	adrp	x1, l__unnamed_cfstring_.261@PAGE
Lloh1258:
	add	x1, x1, l__unnamed_cfstring_.261@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1274:
; %bb.197:
Ltmp1275:
	mov	x0, x20
	bl	_objc_release
Ltmp1276:
; %bb.198:
Lloh1259:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.613@PAGE
Lloh1260:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.613@PAGEOFF]
Ltmp1277:
Lloh1261:
	adrp	x2, l__unnamed_cfstring_.261@PAGE
Lloh1262:
	add	x2, x2, l__unnamed_cfstring_.261@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1278:
LBB14_199:
	ldr	w8, [sp, #32]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_204
; %bb.200:
Lloh1263:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1264:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #352]
Lloh1265:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1266:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1279:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1280:
; %bb.201:
Ltmp1281:
	mov	x20, x0
Lloh1267:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1268:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1269:
	adrp	x1, l__unnamed_cfstring_.264@PAGE
Lloh1270:
	add	x1, x1, l__unnamed_cfstring_.264@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1282:
; %bb.202:
Ltmp1283:
	mov	x0, x20
	bl	_objc_release
Ltmp1284:
; %bb.203:
Lloh1271:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.613@PAGE
Lloh1272:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.613@PAGEOFF]
Ltmp1285:
Lloh1273:
	adrp	x2, l__unnamed_cfstring_.264@PAGE
Lloh1274:
	add	x2, x2, l__unnamed_cfstring_.264@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1286:
LBB14_204:
	ldr	w8, [sp, #28]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_209
; %bb.205:
Lloh1275:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1276:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #360]
Lloh1277:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1278:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1287:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1288:
; %bb.206:
Ltmp1289:
	mov	x20, x0
Lloh1279:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1280:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1281:
	adrp	x1, l__unnamed_cfstring_.267@PAGE
Lloh1282:
	add	x1, x1, l__unnamed_cfstring_.267@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1290:
; %bb.207:
Ltmp1291:
	mov	x0, x20
	bl	_objc_release
Ltmp1292:
; %bb.208:
Lloh1283:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.613@PAGE
Lloh1284:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.613@PAGEOFF]
Ltmp1293:
Lloh1285:
	adrp	x2, l__unnamed_cfstring_.267@PAGE
Lloh1286:
	add	x2, x2, l__unnamed_cfstring_.267@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1294:
LBB14_209:
	ldp	q0, q1, [sp, #320]
Lloh1287:
	adrp	x9, _gCfg@PAGE
Lloh1288:
	add	x9, x9, _gCfg@PAGEOFF
	stp	q0, q1, [x9, #32]
	ldr	q0, [sp, #352]
	str	q0, [x9, #64]
	ldr	x8, [sp, #368]
	str	x8, [x9, #80]
	ldp	q0, q1, [sp, #288]
	stp	q0, q1, [x9]
	ldr	w8, [sp, #24]                   ; 4-byte Folded Reload
	and	w2, w8, #0x1
	adrp	x8, _gEnabledPref@PAGE
	strb	w2, [x8, _gEnabledPref@PAGEOFF]
	ldr	w8, [sp, #20]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_213
; %bb.210:
Lloh1289:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1290:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh1291:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh1292:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
Ltmp1295:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1296:
; %bb.211:
Ltmp1297:
	mov	x20, x0
Lloh1293:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1294:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1295:
	adrp	x1, l__unnamed_cfstring_.58@PAGE
Lloh1296:
	add	x1, x1, l__unnamed_cfstring_.58@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1298:
; %bb.212:
Ltmp1300:
	mov	x0, x20
	bl	_objc_release
Ltmp1301:
LBB14_213:
	stp	xzr, xzr, [sp, #192]
	adrp	x19, _gRotation@PAGE
	ldr	w0, [x19, _gRotation@PAGEOFF]
	adrp	x28, _gNatW@PAGE
	ldr	d0, [x28, _gNatW@PAGEOFF]
Lloh1297:
	adrp	x8, _gNatH@PAGE
Lloh1298:
	ldr	d1, [x8, _gNatH@PAGEOFF]
Ltmp1302:
	add	x1, sp, #200
	add	x2, sp, #192
	bl	_ti_logical_size
Ltmp1303:
; %bb.214:
Lloh1299:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh1300:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Ltmp1305:
Lloh1301:
	adrp	x2, l__unnamed_cfstring_.655@PAGE
Lloh1302:
	add	x2, x2, l__unnamed_cfstring_.655@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1306:
; %bb.215:
	mov	x23, x0
Lloh1303:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1304:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp1307:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1308:
; %bb.216:
Ltmp1309:
	mov	x0, x23
	bl	_objc_opt_isKindOfClass
Ltmp1310:
; %bb.217:
	tbz	w0, #0, LBB14_221
; %bb.218:
Ltmp1311:
Lloh1305:
	adrp	x2, l__unnamed_cfstring_.655@PAGE
Lloh1306:
	add	x2, x2, l__unnamed_cfstring_.655@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1312:
; %bb.219:
	mov	x21, x0
Lloh1307:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh1308:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
Ltmp1313:
	bl	_objc_msgSend
Ltmp1314:
; %bb.220:
Ltmp1316:
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1317:
	b	LBB14_222
LBB14_221:
	mov	w22, #0                         ; =0x0
LBB14_222:
Ltmp1318:
	mov	x0, x23
	bl	_objc_release
Ltmp1319:
; %bb.223:
Ltmp1320:
Lloh1309:
	adrp	x2, l__unnamed_cfstring_.652@PAGE
Lloh1310:
	add	x2, x2, l__unnamed_cfstring_.652@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1321:
; %bb.224:
	mov	x23, x0
Lloh1311:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1312:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp1322:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1323:
; %bb.225:
Ltmp1324:
	mov	x0, x23
	bl	_objc_opt_isKindOfClass
Ltmp1325:
; %bb.226:
	tbz	w0, #0, LBB14_230
; %bb.227:
Ltmp1326:
Lloh1313:
	adrp	x2, l__unnamed_cfstring_.652@PAGE
Lloh1314:
	add	x2, x2, l__unnamed_cfstring_.652@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1327:
; %bb.228:
	mov	x21, x0
Lloh1315:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh1316:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
Ltmp1328:
	bl	_objc_msgSend
Ltmp1329:
; %bb.229:
Ltmp1331:
	mov	x25, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1332:
	b	LBB14_231
LBB14_230:
	mov	w25, #0                         ; =0x0
LBB14_231:
Ltmp1333:
	mov	x0, x23
	bl	_objc_release
Ltmp1334:
; %bb.232:
Ltmp1335:
Lloh1317:
	adrp	x2, l__unnamed_cfstring_.108@PAGE
Lloh1318:
	add	x2, x2, l__unnamed_cfstring_.108@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1336:
; %bb.233:
Ltmp1338:
	mov	x26, x0
	bl	_objc_release
Ltmp1339:
; %bb.234:
Ltmp1340:
Lloh1319:
	adrp	x2, l__unnamed_cfstring_.111@PAGE
Lloh1320:
	add	x2, x2, l__unnamed_cfstring_.111@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1341:
; %bb.235:
	mov	x27, x0
	cmp	x26, #0
	cset	w21, ne
Ltmp1343:
	bl	_objc_release
Ltmp1344:
; %bb.236:
	stp	xzr, xzr, [sp, #176]
	cbz	w21, LBB14_248
; %bb.237:
Ltmp1345:
Lloh1321:
	adrp	x2, l__unnamed_cfstring_.108@PAGE
Lloh1322:
	add	x2, x2, l__unnamed_cfstring_.108@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1346:
; %bb.238:
Ltmp1347:
	mov	x21, x0
	add	x1, sp, #184
	bl	_tsp_obj_double
Ltmp1348:
; %bb.239:
Ltmp1350:
	mov	x23, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1351:
; %bb.240:
	cbz	x27, LBB14_249
LBB14_241:
Ltmp1352:
Lloh1323:
	adrp	x2, l__unnamed_cfstring_.111@PAGE
Lloh1324:
	add	x2, x2, l__unnamed_cfstring_.111@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1353:
; %bb.242:
Ltmp1354:
	mov	x21, x0
	add	x1, sp, #176
	bl	_tsp_obj_double
Ltmp1355:
; %bb.243:
Ltmp1356:
	mov	x24, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1357:
; %bb.244:
	cbz	w22, LBB14_250
LBB14_245:
	adrp	x8, _gHasSavedPos@PAGE
	strb	wzr, [x8, _gHasSavedPos@PAGEOFF]
Ltmp1420:
Lloh1325:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1326:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1327:
	adrp	x1, l__unnamed_cfstring_.108@PAGE
Lloh1328:
	add	x1, x1, l__unnamed_cfstring_.108@PAGEOFF
	mov	x2, #0                          ; =0x0
	bl	_prefs_set
Ltmp1421:
; %bb.246:
Ltmp1422:
Lloh1329:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1330:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1331:
	adrp	x1, l__unnamed_cfstring_.111@PAGE
Lloh1332:
	add	x1, x1, l__unnamed_cfstring_.111@PAGEOFF
	mov	x2, #0                          ; =0x0
	bl	_prefs_set
Ltmp1423:
; %bb.247:
Lloh1333:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.613@PAGE
Lloh1334:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.613@PAGEOFF]
Ltmp1424:
Lloh1335:
	adrp	x2, l__unnamed_cfstring_.655@PAGE
Lloh1336:
	add	x2, x2, l__unnamed_cfstring_.655@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1425:
	b	LBB14_292
LBB14_248:
	mov	w23, #0                         ; =0x0
	cbnz	x27, LBB14_241
LBB14_249:
	mov	w24, #0                         ; =0x0
	cbnz	w22, LBB14_245
LBB14_250:
	orr	x8, x26, x27
	cbz	x8, LBB14_258
; %bb.251:
	orr	w8, w23, w24
	cbz	w8, LBB14_258
; %bb.252:
Ltmp1377:
Lloh1337:
	adrp	x2, l__unnamed_cfstring_.658@PAGE
Lloh1338:
	add	x2, x2, l__unnamed_cfstring_.658@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1378:
; %bb.253:
	mov	x22, x0
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Ltmp1379:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1380:
; %bb.254:
Ltmp1381:
	mov	x0, x22
	bl	_objc_opt_isKindOfClass
Ltmp1382:
; %bb.255:
	mov	x25, x0
	tbz	w0, #0, LBB14_269
; %bb.256:
Ltmp1383:
Lloh1339:
	adrp	x2, l__unnamed_cfstring_.658@PAGE
Lloh1340:
	add	x2, x2, l__unnamed_cfstring_.658@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1384:
; %bb.257:
	mov	x26, x0
	b	LBB14_270
LBB14_258:
	cbz	w25, LBB14_268
; %bb.259:
	ldp	d3, d2, [sp, #192]
	fmov	d1, #0.50000000
	fmul	d0, d2, d1
	fmul	d1, d3, d1
	stp	d1, d0, [sp, #160]
Lloh1341:
	adrp	x8, _gCfg@PAGE
Lloh1342:
	ldr	d4, [x8, _gCfg@PAGEOFF]
Ltmp1358:
	add	x0, sp, #168
	add	x1, sp, #160
	bl	_tsp_clamp_button_center
Ltmp1359:
; %bb.260:
	ldr	w0, [x19, _gRotation@PAGEOFF]
	ldr	d0, [x28, _gNatW@PAGEOFF]
Lloh1343:
	adrp	x8, _gNatH@PAGE
Lloh1344:
	ldr	d1, [x8, _gNatH@PAGEOFF]
	ldp	d3, d2, [sp, #160]
Ltmp1360:
Lloh1345:
	adrp	x1, _gButtonNatX@PAGE
Lloh1346:
	add	x1, x1, _gButtonNatX@PAGEOFF
Lloh1347:
	adrp	x2, _gButtonNatY@PAGE
Lloh1348:
	add	x2, x2, _gButtonNatY@PAGEOFF
	bl	_ti_logical_to_natural
Ltmp1361:
; %bb.261:
	ldp	d0, d1, [sp, #160]
Lloh1349:
	adrp	x8, _gButtonUx@PAGE
	str	d1, [x8, _gButtonUx@PAGEOFF]
Lloh1350:
	adrp	x8, _gButtonUy@PAGE
	str	d0, [x8, _gButtonUy@PAGEOFF]
Lloh1351:
	adrp	x8, _gHasSavedPos@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gHasSavedPos@PAGEOFF]
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh1352:
	adrp	x8, _gButtonNatX@PAGE
Lloh1353:
	ldr	d0, [x8, _gButtonNatX@PAGEOFF]
Lloh1354:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.593@PAGE
Lloh1355:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.593@PAGEOFF]
Ltmp1362:
	str	d0, [sp]
Lloh1356:
	adrp	x2, l__unnamed_cfstring_.670@PAGE
Lloh1357:
	add	x2, x2, l__unnamed_cfstring_.670@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1363:
; %bb.262:
Ltmp1364:
	mov	x21, x0
Lloh1358:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1359:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1360:
	adrp	x1, l__unnamed_cfstring_.108@PAGE
Lloh1361:
	add	x1, x1, l__unnamed_cfstring_.108@PAGEOFF
	mov	x2, x21
	bl	_prefs_set
Ltmp1365:
; %bb.263:
Ltmp1366:
	mov	x0, x21
	bl	_objc_release
Ltmp1367:
; %bb.264:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh1362:
	adrp	x8, _gButtonNatY@PAGE
Lloh1363:
	ldr	d0, [x8, _gButtonNatY@PAGEOFF]
Ltmp1368:
	str	d0, [sp]
Lloh1364:
	adrp	x2, l__unnamed_cfstring_.670@PAGE
Lloh1365:
	add	x2, x2, l__unnamed_cfstring_.670@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1369:
; %bb.265:
Ltmp1370:
	mov	x20, x0
Lloh1366:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1367:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1368:
	adrp	x1, l__unnamed_cfstring_.111@PAGE
Lloh1369:
	add	x1, x1, l__unnamed_cfstring_.111@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1371:
; %bb.266:
Ltmp1372:
	mov	x0, x20
	bl	_objc_release
Ltmp1373:
; %bb.267:
Lloh1370:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.613@PAGE
Lloh1371:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.613@PAGEOFF]
Ltmp1374:
Lloh1372:
	adrp	x2, l__unnamed_cfstring_.652@PAGE
Lloh1373:
	add	x2, x2, l__unnamed_cfstring_.652@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1375:
	b	LBB14_292
LBB14_268:
	mov	w22, #0                         ; =0x0
	b	LBB14_293
LBB14_269:
	mov	x26, #0                         ; =0x0
LBB14_270:
Ltmp1385:
	mov	x0, x26
	bl	_tsp_trim_lower
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1386:
; %bb.271:
	mov	x21, x0
Lloh1374:
	adrp	x8, l__unnamed_cfstring_.667@PAGE
Lloh1375:
	add	x8, x8, l__unnamed_cfstring_.667@PAGEOFF
	cmp	x0, #0
	csel	x20, x8, x0, eq
	mov	x0, x20
	bl	_objc_retain
Ltmp1388:
	mov	x0, x21
	bl	_objc_release
Ltmp1389:
; %bb.272:
	tbz	w25, #0, LBB14_274
; %bb.273:
Ltmp1390:
	mov	x0, x26
	bl	_objc_release
Ltmp1391:
LBB14_274:
Ltmp1392:
	mov	x0, x22
	bl	_objc_release
Ltmp1393:
; %bb.275:
	adrp	x21, _gButtonUx@PAGE
	ldr	d1, [x21, _gButtonUx@PAGEOFF]
	adrp	x22, _gButtonUy@PAGE
	ldr	d0, [x22, _gButtonUy@PAGEOFF]
	stp	d0, d1, [sp, #160]
Lloh1376:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.605@PAGE
Lloh1377:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.605@PAGEOFF]
Ltmp1394:
Lloh1378:
	adrp	x2, l__unnamed_cfstring_.177@PAGE
Lloh1379:
	add	x2, x2, l__unnamed_cfstring_.177@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
Ltmp1395:
; %bb.276:
	cbz	w0, LBB14_278
; %bb.277:
Lloh1380:
	adrp	x8, _gButtonNatX@PAGE
Lloh1381:
	add	x8, x8, _gButtonNatX@PAGEOFF
	cmp	w23, #0
	add	x9, sp, #184
	csel	x8, x9, x8, ne
	ldr	d2, [x8]
Lloh1382:
	adrp	x8, _gButtonNatY@PAGE
Lloh1383:
	add	x8, x8, _gButtonNatY@PAGEOFF
	cmp	w24, #0
	add	x9, sp, #176
	csel	x8, x9, x8, ne
	ldr	d3, [x8]
	ldr	w0, [x19, _gRotation@PAGEOFF]
	ldr	d0, [x28, _gNatW@PAGEOFF]
Lloh1384:
	adrp	x8, _gNatH@PAGE
Lloh1385:
	ldr	d1, [x8, _gNatH@PAGEOFF]
Ltmp1396:
	add	x1, sp, #168
	add	x2, sp, #160
	bl	_ti_natural_to_logical
Ltmp1397:
	b	LBB14_282
LBB14_278:
	cbz	w23, LBB14_280
; %bb.279:
	ldr	d0, [sp, #184]
	str	d0, [sp, #168]
LBB14_280:
	cbz	w24, LBB14_282
; %bb.281:
	ldr	d0, [sp, #176]
	str	d0, [sp, #160]
LBB14_282:
	ldp	d1, d0, [sp, #160]
	ldp	d3, d2, [sp, #192]
Lloh1386:
	adrp	x8, _gCfg@PAGE
Lloh1387:
	ldr	d4, [x8, _gCfg@PAGEOFF]
Ltmp1399:
	add	x0, sp, #168
	add	x1, sp, #160
	bl	_tsp_clamp_button_center
Ltmp1400:
; %bb.283:
	ldr	w0, [x19, _gRotation@PAGEOFF]
	ldr	d0, [x28, _gNatW@PAGEOFF]
Lloh1388:
	adrp	x8, _gNatH@PAGE
Lloh1389:
	ldr	d1, [x8, _gNatH@PAGEOFF]
	ldp	d3, d2, [sp, #160]
Ltmp1401:
Lloh1390:
	adrp	x1, _gButtonNatX@PAGE
Lloh1391:
	add	x1, x1, _gButtonNatX@PAGEOFF
Lloh1392:
	adrp	x2, _gButtonNatY@PAGE
Lloh1393:
	add	x2, x2, _gButtonNatY@PAGEOFF
	bl	_ti_logical_to_natural
Ltmp1402:
; %bb.284:
	ldp	d0, d1, [sp, #160]
	str	d1, [x21, _gButtonUx@PAGEOFF]
	str	d0, [x22, _gButtonUy@PAGEOFF]
Lloh1394:
	adrp	x8, _gHasSavedPos@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gHasSavedPos@PAGEOFF]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh1395:
	adrp	x8, _gButtonNatX@PAGE
Lloh1396:
	ldr	d0, [x8, _gButtonNatX@PAGEOFF]
Lloh1397:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.593@PAGE
Lloh1398:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.593@PAGEOFF]
Ltmp1403:
	str	d0, [sp]
Lloh1399:
	adrp	x2, l__unnamed_cfstring_.670@PAGE
Lloh1400:
	add	x2, x2, l__unnamed_cfstring_.670@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1404:
; %bb.285:
Ltmp1405:
	mov	x21, x0
Lloh1401:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1402:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1403:
	adrp	x1, l__unnamed_cfstring_.108@PAGE
Lloh1404:
	add	x1, x1, l__unnamed_cfstring_.108@PAGEOFF
	mov	x2, x21
	bl	_prefs_set
Ltmp1406:
; %bb.286:
Ltmp1407:
	mov	x0, x21
	bl	_objc_release
Ltmp1408:
; %bb.287:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh1405:
	adrp	x8, _gButtonNatY@PAGE
Lloh1406:
	ldr	d0, [x8, _gButtonNatY@PAGEOFF]
Ltmp1409:
	str	d0, [sp]
Lloh1407:
	adrp	x2, l__unnamed_cfstring_.670@PAGE
Lloh1408:
	add	x2, x2, l__unnamed_cfstring_.670@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1410:
; %bb.288:
Ltmp1411:
	mov	x21, x0
Lloh1409:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1410:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1411:
	adrp	x1, l__unnamed_cfstring_.111@PAGE
Lloh1412:
	add	x1, x1, l__unnamed_cfstring_.111@PAGEOFF
	mov	x2, x21
	bl	_prefs_set
Ltmp1412:
; %bb.289:
Ltmp1413:
	mov	x0, x21
	bl	_objc_release
Ltmp1414:
; %bb.290:
Lloh1413:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.613@PAGE
Lloh1414:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.613@PAGEOFF]
Ltmp1415:
Lloh1415:
	adrp	x2, l__unnamed_cfstring_.673@PAGE
Lloh1416:
	add	x2, x2, l__unnamed_cfstring_.673@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1416:
; %bb.291:
Ltmp1418:
	mov	x0, x20
	bl	_objc_release
Ltmp1419:
LBB14_292:
	mov	w22, #1                         ; =0x1
LBB14_293:
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w8, [x8, _gEnabledPref@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB14_301
; %bb.294:
Ltmp1428:
	mov	w0, #1                          ; =0x1
	bl	_tsp_button_show
Ltmp1429:
; %bb.295:
	tbnz	w0, #0, LBB14_302
; %bb.296:
Ltmp1430:
	bl	_tapspam_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1431:
; %bb.297:
	mov	x21, x0
Lloh1417:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.675@PAGE
Lloh1418:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.675@PAGEOFF]
Ltmp1432:
	bl	_objc_msgSend
Ltmp1433:
; %bb.298:
Ltmp1434:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1435:
; %bb.299:
Lloh1419:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh1420:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp1436:
Lloh1421:
	adrp	x2, ___kCFBooleanFalse@GOTPAGE
Lloh1422:
	ldr	x2, [x2, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1423:
	adrp	x3, l__unnamed_cfstring_.34@PAGE
Lloh1424:
	add	x3, x3, l__unnamed_cfstring_.34@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp1437:
; %bb.300:
Lloh1425:
	adrp	x8, _gLastError@PAGE
Lloh1426:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh1427:
	adrp	x9, l__unnamed_cfstring_.678@PAGE
Lloh1428:
	add	x9, x9, l__unnamed_cfstring_.678@PAGEOFF
	cmp	x8, #0
	csel	x2, x9, x8, eq
Ltmp1438:
Lloh1429:
	adrp	x3, l__unnamed_cfstring_.524@PAGE
Lloh1430:
	add	x3, x3, l__unnamed_cfstring_.524@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp1439:
	b	LBB14_314
LBB14_301:
Ltmp1426:
	mov	w0, #0                          ; =0x0
	bl	_tsp_button_show
Ltmp1427:
LBB14_302:
Lloh1431:
	adrp	x8, _gButtonWin@PAGE
Lloh1432:
	ldr	x8, [x8, _gButtonWin@PAGEOFF]
	cbz	x8, LBB14_304
; %bb.303:
Ltmp1441:
	bl	_tsp_layout_button
Ltmp1442:
LBB14_304:
	adrp	x8, _gLastAction@PAGE
	ldr	x0, [x8, _gLastAction@PAGEOFF]
Lloh1433:
	adrp	x9, l__unnamed_cfstring_.340@PAGE
Lloh1434:
	add	x9, x9, l__unnamed_cfstring_.340@PAGEOFF
	str	x9, [x8, _gLastAction@PAGEOFF]
Ltmp1444:
	bl	_objc_release
Ltmp1445:
; %bb.305:
Ltmp1446:
	bl	_tapspam_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1447:
; %bb.306:
	mov	x21, x0
Lloh1435:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.675@PAGE
Lloh1436:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.675@PAGEOFF]
Ltmp1448:
	bl	_objc_msgSend
Ltmp1449:
; %bb.307:
Ltmp1450:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1451:
; %bb.308:
Lloh1437:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh1438:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp1452:
Lloh1439:
	adrp	x2, l__unnamed_cfstring_.340@PAGE
Lloh1440:
	add	x2, x2, l__unnamed_cfstring_.340@PAGEOFF
Lloh1441:
	adrp	x3, l__unnamed_cfstring_.664@PAGE
Lloh1442:
	add	x3, x3, l__unnamed_cfstring_.664@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
Ltmp1453:
; %bb.309:
Ltmp1454:
Lloh1443:
	adrp	x3, l__unnamed_cfstring_.681@PAGE
Lloh1444:
	add	x3, x3, l__unnamed_cfstring_.681@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	ldr	x2, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1455:
; %bb.310:
Ltmp1456:
Lloh1445:
	adrp	x3, l__unnamed_cfstring_.684@PAGE
Lloh1446:
	add	x3, x3, l__unnamed_cfstring_.684@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	ldr	x2, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1457:
; %bb.311:
Lloh1447:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1448:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh1449:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh1450:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
Ltmp1458:
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1459:
; %bb.312:
Ltmp1460:
	mov	x21, x0
Lloh1451:
	adrp	x3, l__unnamed_cfstring_.687@PAGE
Lloh1452:
	add	x3, x3, l__unnamed_cfstring_.687@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	mov	x2, x21
	bl	_objc_msgSend
Ltmp1461:
; %bb.313:
Ltmp1476:
	mov	x0, x21
	bl	_objc_release
Ltmp1477:
LBB14_314:
Ltmp1478:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1479:
; %bb.315:
Ltmp1480:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1481:
; %bb.316:
Ltmp1482:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1483:
LBB14_317:
Ltmp1484:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1485:
; %bb.318:
	ldur	x8, [x29, #-96]
Lloh1453:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1454:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1455:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB14_320
; %bb.319:
	mov	x0, x20
	add	sp, sp, #528
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2059
	brk	#0xc471
Ltmp2059:
	b	_objc_autoreleaseReturnValue
LBB14_320:
	bl	___stack_chk_fail
LBB14_321:
Ltmp1146:
	b	LBB14_345
LBB14_322:
Ltmp1398:
	b	LBB14_345
LBB14_323:
Ltmp1376:
	b	LBB14_345
LBB14_324:
Ltmp1440:
	b	LBB14_345
LBB14_325:
Ltmp1342:
	b	LBB14_345
LBB14_326:
Ltmp1337:
	b	LBB14_345
LBB14_327:
Ltmp1304:
	b	LBB14_345
LBB14_328:
Ltmp1060:
	b	LBB14_345
LBB14_329:
Ltmp1055:
	b	LBB14_345
LBB14_330:
Ltmp1052:
	b	LBB14_345
LBB14_331:
Ltmp1387:
	b	LBB14_345
LBB14_332:
Ltmp1349:
	b	LBB14_345
LBB14_333:
Ltmp1417:
	b	LBB14_345
LBB14_334:
Ltmp1330:
	b	LBB14_345
LBB14_335:
Ltmp1315:
	b	LBB14_345
LBB14_336:
Ltmp1049:
	mov	x20, x0
	cbnz	w1, LBB14_346
	b	LBB14_356
LBB14_337:
Ltmp1443:
	b	LBB14_345
LBB14_338:
Ltmp1462:
	b	LBB14_345
LBB14_339:
Ltmp1299:
	b	LBB14_345
LBB14_340:
Ltmp1210:
	b	LBB14_345
LBB14_341:
Ltmp1198:
	b	LBB14_345
LBB14_342:
Ltmp1179:
	b	LBB14_345
LBB14_343:
Ltmp1063:
	b	LBB14_345
LBB14_344:
Ltmp1205:
LBB14_345:
	mov	x20, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
LBB14_346:
	cmp	w1, #1
	b.ne	LBB14_356
; %bb.347:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x21, x0
	bl	_objc_retain
Lloh1456:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh1457:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh1458:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.593@PAGE
Lloh1459:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.593@PAGEOFF]
Ltmp1463:
	str	x21, [sp]
Lloh1460:
	adrp	x2, l__unnamed_cfstring_.690@PAGE
Lloh1461:
	add	x2, x2, l__unnamed_cfstring_.690@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1464:
; %bb.348:
	mov	x22, x0
	bl	_objc_retain
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
	str	x22, [x8, _gLastError@PAGEOFF]
Ltmp1465:
	bl	_objc_release
Ltmp1466:
; %bb.349:
Ltmp1467:
	str	x21, [sp]
Lloh1462:
	adrp	x0, l__unnamed_cfstring_.693@PAGE
Lloh1463:
	add	x0, x0, l__unnamed_cfstring_.693@PAGEOFF
	bl	_rl_log
Ltmp1468:
; %bb.350:
Ltmp1469:
	mov	x0, x22
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1470:
; %bb.351:
Ltmp1472:
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
Ltmp1473:
; %bb.352:
Ltmp1474:
	mov	x0, x21
	bl	_objc_release
Ltmp1475:
; %bb.353:
	bl	_objc_end_catch
	b	LBB14_317
LBB14_354:
Ltmp1471:
	mov	x20, x0
	bl	_objc_end_catch
	b	LBB14_356
LBB14_355:
Ltmp1486:
	mov	x20, x0
LBB14_356:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1050, Lloh1051, Lloh1052
	.loh AdrpLdrGotLdr	Lloh1056, Lloh1057, Lloh1058
	.loh AdrpLdrGotLdr	Lloh1053, Lloh1054, Lloh1055
	.loh AdrpAdd	Lloh1059, Lloh1060
	.loh AdrpAdd	Lloh1061, Lloh1062
	.loh AdrpLdr	Lloh1063, Lloh1064
	.loh AdrpLdrGot	Lloh1065, Lloh1066
	.loh AdrpAdd	Lloh1067, Lloh1068
	.loh AdrpLdr	Lloh1071, Lloh1072
	.loh AdrpAdd	Lloh1069, Lloh1070
	.loh AdrpLdr	Lloh1073, Lloh1074
	.loh AdrpLdr	Lloh1075, Lloh1076
	.loh AdrpLdr	Lloh1091, Lloh1092
	.loh AdrpLdr	Lloh1089, Lloh1090
	.loh AdrpAdrp	Lloh1087, Lloh1089
	.loh AdrpLdr	Lloh1087, Lloh1088
	.loh AdrpLdr	Lloh1085, Lloh1086
	.loh AdrpAdrp	Lloh1083, Lloh1085
	.loh AdrpLdr	Lloh1083, Lloh1084
	.loh AdrpAdrp	Lloh1081, Lloh1083
	.loh AdrpLdr	Lloh1081, Lloh1082
	.loh AdrpAdrp	Lloh1079, Lloh1081
	.loh AdrpLdr	Lloh1079, Lloh1080
	.loh AdrpAdrp	Lloh1077, Lloh1079
	.loh AdrpLdr	Lloh1077, Lloh1078
	.loh AdrpAdd	Lloh1093, Lloh1094
	.loh AdrpAdd	Lloh1095, Lloh1096
	.loh AdrpAdd	Lloh1097, Lloh1098
	.loh AdrpAdd	Lloh1099, Lloh1100
	.loh AdrpLdr	Lloh1101, Lloh1102
	.loh AdrpLdr	Lloh1103, Lloh1104
	.loh AdrpAdd	Lloh1105, Lloh1106
	.loh AdrpAdd	Lloh1107, Lloh1108
	.loh AdrpAdd	Lloh1109, Lloh1110
	.loh AdrpAdd	Lloh1111, Lloh1112
	.loh AdrpAdd	Lloh1113, Lloh1114
	.loh AdrpAdd	Lloh1115, Lloh1116
	.loh AdrpAdd	Lloh1117, Lloh1118
	.loh AdrpAdd	Lloh1119, Lloh1120
	.loh AdrpAdd	Lloh1121, Lloh1122
	.loh AdrpAdd	Lloh1123, Lloh1124
	.loh AdrpAdd	Lloh1125, Lloh1126
	.loh AdrpAdd	Lloh1127, Lloh1128
	.loh AdrpAdd	Lloh1129, Lloh1130
	.loh AdrpAdd	Lloh1131, Lloh1132
	.loh AdrpLdr	Lloh1133, Lloh1134
	.loh AdrpAdd	Lloh1135, Lloh1136
	.loh AdrpAdd	Lloh1137, Lloh1138
	.loh AdrpAdd	Lloh1139, Lloh1140
	.loh AdrpAdd	Lloh1141, Lloh1142
	.loh AdrpAdd	Lloh1143, Lloh1144
	.loh AdrpAdd	Lloh1145, Lloh1146
	.loh AdrpAdd	Lloh1147, Lloh1148
	.loh AdrpLdr	Lloh1149, Lloh1150
	.loh AdrpAdd	Lloh1151, Lloh1152
	.loh AdrpAdd	Lloh1153, Lloh1154
	.loh AdrpAdd	Lloh1155, Lloh1156
	.loh AdrpAdd	Lloh1157, Lloh1158
	.loh AdrpAdd	Lloh1159, Lloh1160
	.loh AdrpAdd	Lloh1161, Lloh1162
	.loh AdrpAdd	Lloh1163, Lloh1164
	.loh AdrpAdd	Lloh1165, Lloh1166
	.loh AdrpLdr	Lloh1169, Lloh1170
	.loh AdrpAdrp	Lloh1167, Lloh1169
	.loh AdrpLdr	Lloh1167, Lloh1168
	.loh AdrpAdd	Lloh1173, Lloh1174
	.loh AdrpAdd	Lloh1171, Lloh1172
	.loh AdrpAdd	Lloh1177, Lloh1178
	.loh AdrpLdr	Lloh1175, Lloh1176
	.loh AdrpLdr	Lloh1181, Lloh1182
	.loh AdrpAdrp	Lloh1179, Lloh1181
	.loh AdrpLdr	Lloh1179, Lloh1180
	.loh AdrpAdd	Lloh1185, Lloh1186
	.loh AdrpAdd	Lloh1183, Lloh1184
	.loh AdrpAdd	Lloh1189, Lloh1190
	.loh AdrpLdr	Lloh1187, Lloh1188
	.loh AdrpLdr	Lloh1193, Lloh1194
	.loh AdrpAdrp	Lloh1191, Lloh1193
	.loh AdrpLdr	Lloh1191, Lloh1192
	.loh AdrpAdd	Lloh1197, Lloh1198
	.loh AdrpAdd	Lloh1195, Lloh1196
	.loh AdrpAdd	Lloh1201, Lloh1202
	.loh AdrpLdr	Lloh1199, Lloh1200
	.loh AdrpLdr	Lloh1205, Lloh1206
	.loh AdrpAdrp	Lloh1203, Lloh1205
	.loh AdrpLdr	Lloh1203, Lloh1204
	.loh AdrpAdd	Lloh1209, Lloh1210
	.loh AdrpAdd	Lloh1207, Lloh1208
	.loh AdrpAdd	Lloh1213, Lloh1214
	.loh AdrpLdr	Lloh1211, Lloh1212
	.loh AdrpLdr	Lloh1217, Lloh1218
	.loh AdrpAdrp	Lloh1215, Lloh1217
	.loh AdrpLdr	Lloh1215, Lloh1216
	.loh AdrpAdd	Lloh1221, Lloh1222
	.loh AdrpAdd	Lloh1219, Lloh1220
	.loh AdrpAdd	Lloh1225, Lloh1226
	.loh AdrpLdr	Lloh1223, Lloh1224
	.loh AdrpLdr	Lloh1229, Lloh1230
	.loh AdrpAdrp	Lloh1227, Lloh1229
	.loh AdrpLdr	Lloh1227, Lloh1228
	.loh AdrpAdd	Lloh1233, Lloh1234
	.loh AdrpAdd	Lloh1231, Lloh1232
	.loh AdrpAdd	Lloh1237, Lloh1238
	.loh AdrpLdr	Lloh1235, Lloh1236
	.loh AdrpLdr	Lloh1241, Lloh1242
	.loh AdrpAdrp	Lloh1239, Lloh1241
	.loh AdrpLdr	Lloh1239, Lloh1240
	.loh AdrpAdd	Lloh1245, Lloh1246
	.loh AdrpAdd	Lloh1243, Lloh1244
	.loh AdrpAdd	Lloh1249, Lloh1250
	.loh AdrpLdr	Lloh1247, Lloh1248
	.loh AdrpLdr	Lloh1253, Lloh1254
	.loh AdrpAdrp	Lloh1251, Lloh1253
	.loh AdrpLdr	Lloh1251, Lloh1252
	.loh AdrpAdd	Lloh1257, Lloh1258
	.loh AdrpAdd	Lloh1255, Lloh1256
	.loh AdrpAdd	Lloh1261, Lloh1262
	.loh AdrpLdr	Lloh1259, Lloh1260
	.loh AdrpLdr	Lloh1265, Lloh1266
	.loh AdrpAdrp	Lloh1263, Lloh1265
	.loh AdrpLdr	Lloh1263, Lloh1264
	.loh AdrpAdd	Lloh1269, Lloh1270
	.loh AdrpAdd	Lloh1267, Lloh1268
	.loh AdrpAdd	Lloh1273, Lloh1274
	.loh AdrpLdr	Lloh1271, Lloh1272
	.loh AdrpLdr	Lloh1277, Lloh1278
	.loh AdrpAdrp	Lloh1275, Lloh1277
	.loh AdrpLdr	Lloh1275, Lloh1276
	.loh AdrpAdd	Lloh1281, Lloh1282
	.loh AdrpAdd	Lloh1279, Lloh1280
	.loh AdrpAdd	Lloh1285, Lloh1286
	.loh AdrpLdr	Lloh1283, Lloh1284
	.loh AdrpAdd	Lloh1287, Lloh1288
	.loh AdrpLdr	Lloh1291, Lloh1292
	.loh AdrpAdrp	Lloh1289, Lloh1291
	.loh AdrpLdr	Lloh1289, Lloh1290
	.loh AdrpAdd	Lloh1295, Lloh1296
	.loh AdrpAdd	Lloh1293, Lloh1294
	.loh AdrpLdr	Lloh1297, Lloh1298
	.loh AdrpAdd	Lloh1301, Lloh1302
	.loh AdrpLdr	Lloh1299, Lloh1300
	.loh AdrpLdr	Lloh1303, Lloh1304
	.loh AdrpAdd	Lloh1305, Lloh1306
	.loh AdrpLdr	Lloh1307, Lloh1308
	.loh AdrpAdd	Lloh1309, Lloh1310
	.loh AdrpLdr	Lloh1311, Lloh1312
	.loh AdrpAdd	Lloh1313, Lloh1314
	.loh AdrpLdr	Lloh1315, Lloh1316
	.loh AdrpAdd	Lloh1317, Lloh1318
	.loh AdrpAdd	Lloh1319, Lloh1320
	.loh AdrpAdd	Lloh1321, Lloh1322
	.loh AdrpAdd	Lloh1323, Lloh1324
	.loh AdrpAdd	Lloh1327, Lloh1328
	.loh AdrpAdd	Lloh1325, Lloh1326
	.loh AdrpAdd	Lloh1331, Lloh1332
	.loh AdrpAdd	Lloh1329, Lloh1330
	.loh AdrpAdd	Lloh1335, Lloh1336
	.loh AdrpLdr	Lloh1333, Lloh1334
	.loh AdrpAdd	Lloh1337, Lloh1338
	.loh AdrpAdd	Lloh1339, Lloh1340
	.loh AdrpLdr	Lloh1341, Lloh1342
	.loh AdrpAdd	Lloh1347, Lloh1348
	.loh AdrpAdd	Lloh1345, Lloh1346
	.loh AdrpLdr	Lloh1343, Lloh1344
	.loh AdrpAdd	Lloh1356, Lloh1357
	.loh AdrpLdr	Lloh1354, Lloh1355
	.loh AdrpAdrp	Lloh1352, Lloh1354
	.loh AdrpLdr	Lloh1352, Lloh1353
	.loh AdrpAdrp	Lloh1351, Lloh1352
	.loh AdrpAdrp	Lloh1350, Lloh1351
	.loh AdrpAdrp	Lloh1349, Lloh1350
	.loh AdrpAdd	Lloh1360, Lloh1361
	.loh AdrpAdd	Lloh1358, Lloh1359
	.loh AdrpAdd	Lloh1364, Lloh1365
	.loh AdrpLdr	Lloh1362, Lloh1363
	.loh AdrpAdd	Lloh1368, Lloh1369
	.loh AdrpAdd	Lloh1366, Lloh1367
	.loh AdrpAdd	Lloh1372, Lloh1373
	.loh AdrpLdr	Lloh1370, Lloh1371
	.loh AdrpAdd	Lloh1374, Lloh1375
	.loh AdrpAdd	Lloh1378, Lloh1379
	.loh AdrpLdr	Lloh1376, Lloh1377
	.loh AdrpLdr	Lloh1384, Lloh1385
	.loh AdrpAdd	Lloh1382, Lloh1383
	.loh AdrpAdd	Lloh1380, Lloh1381
	.loh AdrpLdr	Lloh1386, Lloh1387
	.loh AdrpAdd	Lloh1392, Lloh1393
	.loh AdrpAdd	Lloh1390, Lloh1391
	.loh AdrpLdr	Lloh1388, Lloh1389
	.loh AdrpAdd	Lloh1399, Lloh1400
	.loh AdrpLdr	Lloh1397, Lloh1398
	.loh AdrpAdrp	Lloh1395, Lloh1397
	.loh AdrpLdr	Lloh1395, Lloh1396
	.loh AdrpAdrp	Lloh1394, Lloh1395
	.loh AdrpAdd	Lloh1403, Lloh1404
	.loh AdrpAdd	Lloh1401, Lloh1402
	.loh AdrpAdd	Lloh1407, Lloh1408
	.loh AdrpLdr	Lloh1405, Lloh1406
	.loh AdrpAdd	Lloh1411, Lloh1412
	.loh AdrpAdd	Lloh1409, Lloh1410
	.loh AdrpAdd	Lloh1415, Lloh1416
	.loh AdrpLdr	Lloh1413, Lloh1414
	.loh AdrpLdr	Lloh1417, Lloh1418
	.loh AdrpAdd	Lloh1423, Lloh1424
	.loh AdrpLdrGot	Lloh1421, Lloh1422
	.loh AdrpLdr	Lloh1419, Lloh1420
	.loh AdrpAdd	Lloh1429, Lloh1430
	.loh AdrpAdd	Lloh1427, Lloh1428
	.loh AdrpLdr	Lloh1425, Lloh1426
	.loh AdrpLdr	Lloh1431, Lloh1432
	.loh AdrpAdd	Lloh1433, Lloh1434
	.loh AdrpLdr	Lloh1435, Lloh1436
	.loh AdrpAdd	Lloh1441, Lloh1442
	.loh AdrpAdd	Lloh1439, Lloh1440
	.loh AdrpLdr	Lloh1437, Lloh1438
	.loh AdrpAdd	Lloh1443, Lloh1444
	.loh AdrpAdd	Lloh1445, Lloh1446
	.loh AdrpLdr	Lloh1449, Lloh1450
	.loh AdrpAdrp	Lloh1447, Lloh1449
	.loh AdrpLdr	Lloh1447, Lloh1448
	.loh AdrpAdd	Lloh1451, Lloh1452
	.loh AdrpLdrGotLdr	Lloh1453, Lloh1454, Lloh1455
	.loh AdrpAdd	Lloh1460, Lloh1461
	.loh AdrpLdr	Lloh1458, Lloh1459
	.loh AdrpAdrp	Lloh1456, Lloh1458
	.loh AdrpLdr	Lloh1456, Lloh1457
	.loh AdrpAdd	Lloh1462, Lloh1463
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
	.uleb128 Ltmp1041-Lfunc_begin12         ;   Call between Lfunc_begin12 and Ltmp1041
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1041-Lfunc_begin12         ; >> Call Site 2 <<
	.uleb128 Ltmp1044-Ltmp1041              ;   Call between Ltmp1041 and Ltmp1044
	.uleb128 Ltmp1049-Lfunc_begin12         ;     jumps to Ltmp1049
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1044-Lfunc_begin12         ; >> Call Site 3 <<
	.uleb128 Ltmp1045-Ltmp1044              ;   Call between Ltmp1044 and Ltmp1045
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1045-Lfunc_begin12         ; >> Call Site 4 <<
	.uleb128 Ltmp1048-Ltmp1045              ;   Call between Ltmp1045 and Ltmp1048
	.uleb128 Ltmp1049-Lfunc_begin12         ;     jumps to Ltmp1049
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1050-Lfunc_begin12         ; >> Call Site 5 <<
	.uleb128 Ltmp1051-Ltmp1050              ;   Call between Ltmp1050 and Ltmp1051
	.uleb128 Ltmp1052-Lfunc_begin12         ;     jumps to Ltmp1052
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1053-Lfunc_begin12         ; >> Call Site 6 <<
	.uleb128 Ltmp1054-Ltmp1053              ;   Call between Ltmp1053 and Ltmp1054
	.uleb128 Ltmp1055-Lfunc_begin12         ;     jumps to Ltmp1055
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1056-Lfunc_begin12         ; >> Call Site 7 <<
	.uleb128 Ltmp1057-Ltmp1056              ;   Call between Ltmp1056 and Ltmp1057
	.uleb128 Ltmp1299-Lfunc_begin12         ;     jumps to Ltmp1299
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1057-Lfunc_begin12         ; >> Call Site 8 <<
	.uleb128 Ltmp1058-Ltmp1057              ;   Call between Ltmp1057 and Ltmp1058
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1058-Lfunc_begin12         ; >> Call Site 9 <<
	.uleb128 Ltmp1059-Ltmp1058              ;   Call between Ltmp1058 and Ltmp1059
	.uleb128 Ltmp1060-Lfunc_begin12         ;     jumps to Ltmp1060
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1061-Lfunc_begin12         ; >> Call Site 10 <<
	.uleb128 Ltmp1062-Ltmp1061              ;   Call between Ltmp1061 and Ltmp1062
	.uleb128 Ltmp1063-Lfunc_begin12         ;     jumps to Ltmp1063
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1064-Lfunc_begin12         ; >> Call Site 11 <<
	.uleb128 Ltmp1073-Ltmp1064              ;   Call between Ltmp1064 and Ltmp1073
	.uleb128 Ltmp1205-Lfunc_begin12         ;     jumps to Ltmp1205
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1171-Lfunc_begin12         ; >> Call Site 12 <<
	.uleb128 Ltmp1178-Ltmp1171              ;   Call between Ltmp1171 and Ltmp1178
	.uleb128 Ltmp1179-Lfunc_begin12         ;     jumps to Ltmp1179
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1180-Lfunc_begin12         ; >> Call Site 13 <<
	.uleb128 Ltmp1183-Ltmp1180              ;   Call between Ltmp1180 and Ltmp1183
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1184-Lfunc_begin12         ; >> Call Site 14 <<
	.uleb128 Ltmp1193-Ltmp1184              ;   Call between Ltmp1184 and Ltmp1193
	.uleb128 Ltmp1198-Lfunc_begin12         ;     jumps to Ltmp1198
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1194-Lfunc_begin12         ; >> Call Site 15 <<
	.uleb128 Ltmp1195-Ltmp1194              ;   Call between Ltmp1194 and Ltmp1195
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1196-Lfunc_begin12         ; >> Call Site 16 <<
	.uleb128 Ltmp1197-Ltmp1196              ;   Call between Ltmp1196 and Ltmp1197
	.uleb128 Ltmp1198-Lfunc_begin12         ;     jumps to Ltmp1198
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1199-Lfunc_begin12         ; >> Call Site 17 <<
	.uleb128 Ltmp1200-Ltmp1199              ;   Call between Ltmp1199 and Ltmp1200
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1074-Lfunc_begin12         ; >> Call Site 18 <<
	.uleb128 Ltmp1121-Ltmp1074              ;   Call between Ltmp1074 and Ltmp1121
	.uleb128 Ltmp1205-Lfunc_begin12         ;     jumps to Ltmp1205
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1122-Lfunc_begin12         ; >> Call Site 19 <<
	.uleb128 Ltmp1145-Ltmp1122              ;   Call between Ltmp1122 and Ltmp1145
	.uleb128 Ltmp1146-Lfunc_begin12         ;     jumps to Ltmp1146
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1147-Lfunc_begin12         ; >> Call Site 20 <<
	.uleb128 Ltmp1148-Ltmp1147              ;   Call between Ltmp1147 and Ltmp1148
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1203-Lfunc_begin12         ; >> Call Site 21 <<
	.uleb128 Ltmp1204-Ltmp1203              ;   Call between Ltmp1203 and Ltmp1204
	.uleb128 Ltmp1205-Lfunc_begin12         ;     jumps to Ltmp1205
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1206-Lfunc_begin12         ; >> Call Site 22 <<
	.uleb128 Ltmp1207-Ltmp1206              ;   Call between Ltmp1206 and Ltmp1207
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1132-Lfunc_begin12         ; >> Call Site 23 <<
	.uleb128 Ltmp1141-Ltmp1132              ;   Call between Ltmp1132 and Ltmp1141
	.uleb128 Ltmp1146-Lfunc_begin12         ;     jumps to Ltmp1146
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1208-Lfunc_begin12         ; >> Call Site 24 <<
	.uleb128 Ltmp1209-Ltmp1208              ;   Call between Ltmp1208 and Ltmp1209
	.uleb128 Ltmp1210-Lfunc_begin12         ;     jumps to Ltmp1210
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1211-Lfunc_begin12         ; >> Call Site 25 <<
	.uleb128 Ltmp1212-Ltmp1211              ;   Call between Ltmp1211 and Ltmp1212
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1213-Lfunc_begin12         ; >> Call Site 26 <<
	.uleb128 Ltmp1218-Ltmp1213              ;   Call between Ltmp1213 and Ltmp1218
	.uleb128 Ltmp1299-Lfunc_begin12         ;     jumps to Ltmp1299
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1219-Lfunc_begin12         ; >> Call Site 27 <<
	.uleb128 Ltmp1220-Ltmp1219              ;   Call between Ltmp1219 and Ltmp1220
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1221-Lfunc_begin12         ; >> Call Site 28 <<
	.uleb128 Ltmp1226-Ltmp1221              ;   Call between Ltmp1221 and Ltmp1226
	.uleb128 Ltmp1299-Lfunc_begin12         ;     jumps to Ltmp1299
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1227-Lfunc_begin12         ; >> Call Site 29 <<
	.uleb128 Ltmp1228-Ltmp1227              ;   Call between Ltmp1227 and Ltmp1228
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1229-Lfunc_begin12         ; >> Call Site 30 <<
	.uleb128 Ltmp1234-Ltmp1229              ;   Call between Ltmp1229 and Ltmp1234
	.uleb128 Ltmp1299-Lfunc_begin12         ;     jumps to Ltmp1299
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1235-Lfunc_begin12         ; >> Call Site 31 <<
	.uleb128 Ltmp1236-Ltmp1235              ;   Call between Ltmp1235 and Ltmp1236
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1237-Lfunc_begin12         ; >> Call Site 32 <<
	.uleb128 Ltmp1242-Ltmp1237              ;   Call between Ltmp1237 and Ltmp1242
	.uleb128 Ltmp1299-Lfunc_begin12         ;     jumps to Ltmp1299
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1243-Lfunc_begin12         ; >> Call Site 33 <<
	.uleb128 Ltmp1244-Ltmp1243              ;   Call between Ltmp1243 and Ltmp1244
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1245-Lfunc_begin12         ; >> Call Site 34 <<
	.uleb128 Ltmp1250-Ltmp1245              ;   Call between Ltmp1245 and Ltmp1250
	.uleb128 Ltmp1299-Lfunc_begin12         ;     jumps to Ltmp1299
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1251-Lfunc_begin12         ; >> Call Site 35 <<
	.uleb128 Ltmp1252-Ltmp1251              ;   Call between Ltmp1251 and Ltmp1252
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1253-Lfunc_begin12         ; >> Call Site 36 <<
	.uleb128 Ltmp1258-Ltmp1253              ;   Call between Ltmp1253 and Ltmp1258
	.uleb128 Ltmp1299-Lfunc_begin12         ;     jumps to Ltmp1299
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1259-Lfunc_begin12         ; >> Call Site 37 <<
	.uleb128 Ltmp1260-Ltmp1259              ;   Call between Ltmp1259 and Ltmp1260
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1261-Lfunc_begin12         ; >> Call Site 38 <<
	.uleb128 Ltmp1266-Ltmp1261              ;   Call between Ltmp1261 and Ltmp1266
	.uleb128 Ltmp1299-Lfunc_begin12         ;     jumps to Ltmp1299
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1267-Lfunc_begin12         ; >> Call Site 39 <<
	.uleb128 Ltmp1268-Ltmp1267              ;   Call between Ltmp1267 and Ltmp1268
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1269-Lfunc_begin12         ; >> Call Site 40 <<
	.uleb128 Ltmp1274-Ltmp1269              ;   Call between Ltmp1269 and Ltmp1274
	.uleb128 Ltmp1299-Lfunc_begin12         ;     jumps to Ltmp1299
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1275-Lfunc_begin12         ; >> Call Site 41 <<
	.uleb128 Ltmp1276-Ltmp1275              ;   Call between Ltmp1275 and Ltmp1276
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1277-Lfunc_begin12         ; >> Call Site 42 <<
	.uleb128 Ltmp1282-Ltmp1277              ;   Call between Ltmp1277 and Ltmp1282
	.uleb128 Ltmp1299-Lfunc_begin12         ;     jumps to Ltmp1299
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1283-Lfunc_begin12         ; >> Call Site 43 <<
	.uleb128 Ltmp1284-Ltmp1283              ;   Call between Ltmp1283 and Ltmp1284
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1285-Lfunc_begin12         ; >> Call Site 44 <<
	.uleb128 Ltmp1290-Ltmp1285              ;   Call between Ltmp1285 and Ltmp1290
	.uleb128 Ltmp1299-Lfunc_begin12         ;     jumps to Ltmp1299
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1291-Lfunc_begin12         ; >> Call Site 45 <<
	.uleb128 Ltmp1292-Ltmp1291              ;   Call between Ltmp1291 and Ltmp1292
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1293-Lfunc_begin12         ; >> Call Site 46 <<
	.uleb128 Ltmp1298-Ltmp1293              ;   Call between Ltmp1293 and Ltmp1298
	.uleb128 Ltmp1299-Lfunc_begin12         ;     jumps to Ltmp1299
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1300-Lfunc_begin12         ; >> Call Site 47 <<
	.uleb128 Ltmp1301-Ltmp1300              ;   Call between Ltmp1300 and Ltmp1301
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1302-Lfunc_begin12         ; >> Call Site 48 <<
	.uleb128 Ltmp1303-Ltmp1302              ;   Call between Ltmp1302 and Ltmp1303
	.uleb128 Ltmp1304-Lfunc_begin12         ;     jumps to Ltmp1304
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1305-Lfunc_begin12         ; >> Call Site 49 <<
	.uleb128 Ltmp1314-Ltmp1305              ;   Call between Ltmp1305 and Ltmp1314
	.uleb128 Ltmp1315-Lfunc_begin12         ;     jumps to Ltmp1315
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1316-Lfunc_begin12         ; >> Call Site 50 <<
	.uleb128 Ltmp1319-Ltmp1316              ;   Call between Ltmp1316 and Ltmp1319
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1320-Lfunc_begin12         ; >> Call Site 51 <<
	.uleb128 Ltmp1329-Ltmp1320              ;   Call between Ltmp1320 and Ltmp1329
	.uleb128 Ltmp1330-Lfunc_begin12         ;     jumps to Ltmp1330
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1331-Lfunc_begin12         ; >> Call Site 52 <<
	.uleb128 Ltmp1334-Ltmp1331              ;   Call between Ltmp1331 and Ltmp1334
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1335-Lfunc_begin12         ; >> Call Site 53 <<
	.uleb128 Ltmp1336-Ltmp1335              ;   Call between Ltmp1335 and Ltmp1336
	.uleb128 Ltmp1337-Lfunc_begin12         ;     jumps to Ltmp1337
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1338-Lfunc_begin12         ; >> Call Site 54 <<
	.uleb128 Ltmp1339-Ltmp1338              ;   Call between Ltmp1338 and Ltmp1339
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1340-Lfunc_begin12         ; >> Call Site 55 <<
	.uleb128 Ltmp1341-Ltmp1340              ;   Call between Ltmp1340 and Ltmp1341
	.uleb128 Ltmp1342-Lfunc_begin12         ;     jumps to Ltmp1342
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1343-Lfunc_begin12         ; >> Call Site 56 <<
	.uleb128 Ltmp1344-Ltmp1343              ;   Call between Ltmp1343 and Ltmp1344
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1345-Lfunc_begin12         ; >> Call Site 57 <<
	.uleb128 Ltmp1348-Ltmp1345              ;   Call between Ltmp1345 and Ltmp1348
	.uleb128 Ltmp1349-Lfunc_begin12         ;     jumps to Ltmp1349
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1350-Lfunc_begin12         ; >> Call Site 58 <<
	.uleb128 Ltmp1351-Ltmp1350              ;   Call between Ltmp1350 and Ltmp1351
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1352-Lfunc_begin12         ; >> Call Site 59 <<
	.uleb128 Ltmp1355-Ltmp1352              ;   Call between Ltmp1352 and Ltmp1355
	.uleb128 Ltmp1443-Lfunc_begin12         ;     jumps to Ltmp1443
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1356-Lfunc_begin12         ; >> Call Site 60 <<
	.uleb128 Ltmp1357-Ltmp1356              ;   Call between Ltmp1356 and Ltmp1357
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1420-Lfunc_begin12         ; >> Call Site 61 <<
	.uleb128 Ltmp1425-Ltmp1420              ;   Call between Ltmp1420 and Ltmp1425
	.uleb128 Ltmp1443-Lfunc_begin12         ;     jumps to Ltmp1443
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1377-Lfunc_begin12         ; >> Call Site 62 <<
	.uleb128 Ltmp1384-Ltmp1377              ;   Call between Ltmp1377 and Ltmp1384
	.uleb128 Ltmp1387-Lfunc_begin12         ;     jumps to Ltmp1387
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1358-Lfunc_begin12         ; >> Call Site 63 <<
	.uleb128 Ltmp1365-Ltmp1358              ;   Call between Ltmp1358 and Ltmp1365
	.uleb128 Ltmp1376-Lfunc_begin12         ;     jumps to Ltmp1376
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1366-Lfunc_begin12         ; >> Call Site 64 <<
	.uleb128 Ltmp1367-Ltmp1366              ;   Call between Ltmp1366 and Ltmp1367
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1368-Lfunc_begin12         ; >> Call Site 65 <<
	.uleb128 Ltmp1371-Ltmp1368              ;   Call between Ltmp1368 and Ltmp1371
	.uleb128 Ltmp1376-Lfunc_begin12         ;     jumps to Ltmp1376
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1372-Lfunc_begin12         ; >> Call Site 66 <<
	.uleb128 Ltmp1373-Ltmp1372              ;   Call between Ltmp1372 and Ltmp1373
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1374-Lfunc_begin12         ; >> Call Site 67 <<
	.uleb128 Ltmp1375-Ltmp1374              ;   Call between Ltmp1374 and Ltmp1375
	.uleb128 Ltmp1376-Lfunc_begin12         ;     jumps to Ltmp1376
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1385-Lfunc_begin12         ; >> Call Site 68 <<
	.uleb128 Ltmp1386-Ltmp1385              ;   Call between Ltmp1385 and Ltmp1386
	.uleb128 Ltmp1387-Lfunc_begin12         ;     jumps to Ltmp1387
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1386-Lfunc_begin12         ; >> Call Site 69 <<
	.uleb128 Ltmp1388-Ltmp1386              ;   Call between Ltmp1386 and Ltmp1388
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1388-Lfunc_begin12         ; >> Call Site 70 <<
	.uleb128 Ltmp1393-Ltmp1388              ;   Call between Ltmp1388 and Ltmp1393
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1394-Lfunc_begin12         ; >> Call Site 71 <<
	.uleb128 Ltmp1395-Ltmp1394              ;   Call between Ltmp1394 and Ltmp1395
	.uleb128 Ltmp1417-Lfunc_begin12         ;     jumps to Ltmp1417
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1396-Lfunc_begin12         ; >> Call Site 72 <<
	.uleb128 Ltmp1397-Ltmp1396              ;   Call between Ltmp1396 and Ltmp1397
	.uleb128 Ltmp1398-Lfunc_begin12         ;     jumps to Ltmp1398
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1399-Lfunc_begin12         ; >> Call Site 73 <<
	.uleb128 Ltmp1406-Ltmp1399              ;   Call between Ltmp1399 and Ltmp1406
	.uleb128 Ltmp1417-Lfunc_begin12         ;     jumps to Ltmp1417
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1407-Lfunc_begin12         ; >> Call Site 74 <<
	.uleb128 Ltmp1408-Ltmp1407              ;   Call between Ltmp1407 and Ltmp1408
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1409-Lfunc_begin12         ; >> Call Site 75 <<
	.uleb128 Ltmp1412-Ltmp1409              ;   Call between Ltmp1409 and Ltmp1412
	.uleb128 Ltmp1417-Lfunc_begin12         ;     jumps to Ltmp1417
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1413-Lfunc_begin12         ; >> Call Site 76 <<
	.uleb128 Ltmp1414-Ltmp1413              ;   Call between Ltmp1413 and Ltmp1414
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1415-Lfunc_begin12         ; >> Call Site 77 <<
	.uleb128 Ltmp1416-Ltmp1415              ;   Call between Ltmp1415 and Ltmp1416
	.uleb128 Ltmp1417-Lfunc_begin12         ;     jumps to Ltmp1417
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1418-Lfunc_begin12         ; >> Call Site 78 <<
	.uleb128 Ltmp1419-Ltmp1418              ;   Call between Ltmp1418 and Ltmp1419
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1428-Lfunc_begin12         ; >> Call Site 79 <<
	.uleb128 Ltmp1429-Ltmp1428              ;   Call between Ltmp1428 and Ltmp1429
	.uleb128 Ltmp1443-Lfunc_begin12         ;     jumps to Ltmp1443
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1430-Lfunc_begin12         ; >> Call Site 80 <<
	.uleb128 Ltmp1433-Ltmp1430              ;   Call between Ltmp1430 and Ltmp1433
	.uleb128 Ltmp1440-Lfunc_begin12         ;     jumps to Ltmp1440
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1434-Lfunc_begin12         ; >> Call Site 81 <<
	.uleb128 Ltmp1435-Ltmp1434              ;   Call between Ltmp1434 and Ltmp1435
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1436-Lfunc_begin12         ; >> Call Site 82 <<
	.uleb128 Ltmp1439-Ltmp1436              ;   Call between Ltmp1436 and Ltmp1439
	.uleb128 Ltmp1440-Lfunc_begin12         ;     jumps to Ltmp1440
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1426-Lfunc_begin12         ; >> Call Site 83 <<
	.uleb128 Ltmp1442-Ltmp1426              ;   Call between Ltmp1426 and Ltmp1442
	.uleb128 Ltmp1443-Lfunc_begin12         ;     jumps to Ltmp1443
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1444-Lfunc_begin12         ; >> Call Site 84 <<
	.uleb128 Ltmp1445-Ltmp1444              ;   Call between Ltmp1444 and Ltmp1445
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1446-Lfunc_begin12         ; >> Call Site 85 <<
	.uleb128 Ltmp1449-Ltmp1446              ;   Call between Ltmp1446 and Ltmp1449
	.uleb128 Ltmp1462-Lfunc_begin12         ;     jumps to Ltmp1462
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1450-Lfunc_begin12         ; >> Call Site 86 <<
	.uleb128 Ltmp1451-Ltmp1450              ;   Call between Ltmp1450 and Ltmp1451
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1452-Lfunc_begin12         ; >> Call Site 87 <<
	.uleb128 Ltmp1461-Ltmp1452              ;   Call between Ltmp1452 and Ltmp1461
	.uleb128 Ltmp1462-Lfunc_begin12         ;     jumps to Ltmp1462
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1476-Lfunc_begin12         ; >> Call Site 88 <<
	.uleb128 Ltmp1485-Ltmp1476              ;   Call between Ltmp1476 and Ltmp1485
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1485-Lfunc_begin12         ; >> Call Site 89 <<
	.uleb128 Ltmp1463-Ltmp1485              ;   Call between Ltmp1485 and Ltmp1463
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1463-Lfunc_begin12         ; >> Call Site 90 <<
	.uleb128 Ltmp1464-Ltmp1463              ;   Call between Ltmp1463 and Ltmp1464
	.uleb128 Ltmp1471-Lfunc_begin12         ;     jumps to Ltmp1471
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1464-Lfunc_begin12         ; >> Call Site 91 <<
	.uleb128 Ltmp1465-Ltmp1464              ;   Call between Ltmp1464 and Ltmp1465
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1465-Lfunc_begin12         ; >> Call Site 92 <<
	.uleb128 Ltmp1466-Ltmp1465              ;   Call between Ltmp1465 and Ltmp1466
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1467-Lfunc_begin12         ; >> Call Site 93 <<
	.uleb128 Ltmp1470-Ltmp1467              ;   Call between Ltmp1467 and Ltmp1470
	.uleb128 Ltmp1471-Lfunc_begin12         ;     jumps to Ltmp1471
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1472-Lfunc_begin12         ; >> Call Site 94 <<
	.uleb128 Ltmp1475-Ltmp1472              ;   Call between Ltmp1472 and Ltmp1475
	.uleb128 Ltmp1486-Lfunc_begin12         ;     jumps to Ltmp1486
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1475-Lfunc_begin12         ; >> Call Site 95 <<
	.uleb128 Lfunc_end12-Ltmp1475           ;   Call between Ltmp1475 and Lfunc_end12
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
Ltmp2060:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2060
Lttbase12:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tsp_error_status
_tsp_error_status:                      ; @tsp_error_status
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #160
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
	mov	x19, x0
Lloh1464:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1465:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1466:
	ldr	x8, [x8]
Lloh1467:
	adrp	x9, l__unnamed_cfstring_.34@PAGE
Lloh1468:
	add	x9, x9, l__unnamed_cfstring_.34@PAGEOFF
Lloh1469:
	adrp	x10, ___kCFBooleanFalse@GOTPAGE
Lloh1470:
	ldr	x10, [x10, ___kCFBooleanFalse@GOTPAGEOFF]
	stur	x8, [x29, #-40]
Lloh1471:
	adrp	x8, l__unnamed_cfstring_.39@PAGE
Lloh1472:
	add	x8, x8, l__unnamed_cfstring_.39@PAGEOFF
Lloh1473:
	adrp	x11, l__unnamed_cfstring_@PAGE
Lloh1474:
	add	x11, x11, l__unnamed_cfstring_@PAGEOFF
	stp	x9, x8, [sp, #8]
	stp	x10, x11, [sp, #56]
Lloh1475:
	adrp	x8, l__unnamed_cfstring_.50@PAGE
Lloh1476:
	add	x8, x8, l__unnamed_cfstring_.50@PAGEOFF
	str	x8, [sp, #24]
Lloh1477:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1478:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh1479:
	adrp	x8, _gInstalled@PAGE
	ldrb	w21, [x8, _gInstalled@PAGEOFF]
Lloh1480:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh1481:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
	bl	_objc_retain
	mov	x0, x20
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh1482:
	adrp	x8, l__unnamed_cfstring_.524@PAGE
Lloh1483:
	add	x8, x8, l__unnamed_cfstring_.524@PAGEOFF
	cmp	x19, #0
	csel	x9, x8, x19, eq
	stp	x0, x9, [sp, #72]
Lloh1484:
	adrp	x10, l__unnamed_cfstring_.521@PAGE
Lloh1485:
	add	x10, x10, l__unnamed_cfstring_.521@PAGEOFF
	stp	x8, x10, [sp, #32]
Lloh1486:
	adrp	x8, l__unnamed_cfstring_.72@PAGE
Lloh1487:
	add	x8, x8, l__unnamed_cfstring_.72@PAGEOFF
	str	x8, [sp, #48]
Lloh1488:
	adrp	x8, l__unnamed_cfstring_.69@PAGE
Lloh1489:
	add	x8, x8, l__unnamed_cfstring_.69@PAGEOFF
	stp	x9, x8, [sp, #88]
Lloh1490:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGE
Lloh1491:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGEOFF]
Lloh1492:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.114@PAGE
Lloh1493:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.114@PAGEOFF]
	add	x2, sp, #56
	add	x3, sp, #8
	mov	w4, #6                          ; =0x6
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	ldur	x8, [x29, #-40]
Lloh1494:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1495:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1496:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB15_2
; %bb.1:
	mov	x0, x20
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	add	sp, sp, #160
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2061
	brk	#0xc471
Ltmp2061:
	b	_objc_autoreleaseReturnValue
LBB15_2:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh1494, Lloh1495, Lloh1496
	.loh AdrpLdr	Lloh1492, Lloh1493
	.loh AdrpAdrp	Lloh1490, Lloh1492
	.loh AdrpLdr	Lloh1490, Lloh1491
	.loh AdrpAdd	Lloh1488, Lloh1489
	.loh AdrpAdd	Lloh1486, Lloh1487
	.loh AdrpAdd	Lloh1484, Lloh1485
	.loh AdrpAdd	Lloh1482, Lloh1483
	.loh AdrpLdr	Lloh1480, Lloh1481
	.loh AdrpAdrp	Lloh1479, Lloh1480
	.loh AdrpAdrp	Lloh1477, Lloh1479
	.loh AdrpLdr	Lloh1477, Lloh1478
	.loh AdrpAdd	Lloh1475, Lloh1476
	.loh AdrpAdd	Lloh1473, Lloh1474
	.loh AdrpAdd	Lloh1471, Lloh1472
	.loh AdrpLdrGot	Lloh1469, Lloh1470
	.loh AdrpAdd	Lloh1467, Lloh1468
	.loh AdrpLdrGotLdr	Lloh1464, Lloh1465, Lloh1466
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tsp_abort_session
_tsp_abort_session:                     ; @tsp_abort_session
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
	mov	x19, x0
	bl	_objc_retain
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB16_15
; %bb.1:
	adrp	x8, _gSessionActive@PAGE
	ldrb	w8, [x8, _gSessionActive@PAGEOFF]
	mov	w21, #1                         ; =0x1
	adrp	x20, _gPendingDown@PAGE
	tbnz	w8, #0, LBB16_4
; %bb.2:
	adrp	x8, _gSimulated@PAGE
	ldrb	w8, [x8, _gSimulated@PAGEOFF]
	tbnz	w8, #0, LBB16_4
; %bb.3:
Lloh1497:
	adrp	x0, _gMachine@PAGE
Lloh1498:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_holding
	cmp	w0, #0
	cset	w8, ne
	ldrb	w9, [x20, _gPendingDown@PAGEOFF]
	orr	w21, w8, w9
LBB16_4:
Lloh1499:
	adrp	x0, _gLock@PAGE
Lloh1500:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
	tbnz	w21, #0, LBB16_7
; %bb.5:
Lloh1501:
	adrp	x8, _gShared@PAGE
Lloh1502:
	ldr	w8, [x8, _gShared@PAGEOFF]
	cbnz	w8, LBB16_7
; %bb.6:
Lloh1503:
	adrp	x8, _gShared@PAGE+12
Lloh1504:
	ldr	w21, [x8, _gShared@PAGEOFF+12]
Lloh1505:
	adrp	x0, _gLock@PAGE
Lloh1506:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	cbnz	w21, LBB16_8
	b	LBB16_15
LBB16_7:
Lloh1507:
	adrp	x0, _gLock@PAGE
Lloh1508:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
LBB16_8:
Lloh1509:
	adrp	x8, l__unnamed_cfstring_.518@PAGE
Lloh1510:
	add	x8, x8, l__unnamed_cfstring_.518@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
	str	x8, [sp]
Lloh1511:
	adrp	x0, l__unnamed_cfstring_.977@PAGE
Lloh1512:
	add	x0, x0, l__unnamed_cfstring_.977@PAGEOFF
	bl	_rl_log
Lloh1513:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.825@PAGE
Lloh1514:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.825@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
Lloh1515:
	adrp	x8, l__unnamed_cfstring_.980@PAGE
Lloh1516:
	add	x8, x8, l__unnamed_cfstring_.980@PAGEOFF
	cmp	x0, #0
	csel	x1, x8, x19, eq
	mov	w0, #0                          ; =0x0
	bl	_tsp_end_session
	ldrb	w8, [x20, _gPendingDown@PAGEOFF]
	tbnz	w8, #0, LBB16_10
; %bb.9:
Lloh1517:
	adrp	x0, _gMachine@PAGE
Lloh1518:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_pending_down
	cbz	w0, LBB16_14
LBB16_10:
Lloh1519:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1520:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1521:
	ldr	w8, [x8]
	cbz	w8, LBB16_13
; %bb.11:
Lloh1522:
	adrp	x8, _g_inj_ready@GOTPAGE
Lloh1523:
	ldr	x8, [x8, _g_inj_ready@GOTPAGEOFF]
Lloh1524:
	ldr	w8, [x8]
	cbz	w8, LBB16_13
; %bb.12:
Lloh1525:
	adrp	x0, l__unnamed_cfstring_.980@PAGE
Lloh1526:
	add	x0, x0, l__unnamed_cfstring_.980@PAGEOFF
	bl	_tsp_release_pending
	b	LBB16_14
LBB16_13:
	strb	wzr, [x20, _gPendingDown@PAGEOFF]
LBB16_14:
Lloh1527:
	adrp	x8, _gMachine@PAGE
	str	wzr, [x8, _gMachine@PAGEOFF]
Lloh1528:
	adrp	x8, _gPassThrough@PAGE
Lloh1529:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	wzr, [x8]
LBB16_15:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2062
	brk	#0xc471
Ltmp2062:
	b	_objc_release
	.loh AdrpAdd	Lloh1497, Lloh1498
	.loh AdrpAdd	Lloh1499, Lloh1500
	.loh AdrpLdr	Lloh1501, Lloh1502
	.loh AdrpAdd	Lloh1505, Lloh1506
	.loh AdrpLdr	Lloh1503, Lloh1504
	.loh AdrpAdd	Lloh1507, Lloh1508
	.loh AdrpAdd	Lloh1515, Lloh1516
	.loh AdrpLdr	Lloh1513, Lloh1514
	.loh AdrpAdd	Lloh1511, Lloh1512
	.loh AdrpAdd	Lloh1509, Lloh1510
	.loh AdrpAdd	Lloh1517, Lloh1518
	.loh AdrpLdrGotLdr	Lloh1519, Lloh1520, Lloh1521
	.loh AdrpLdrGotLdr	Lloh1522, Lloh1523, Lloh1524
	.loh AdrpAdd	Lloh1525, Lloh1526
	.loh AdrpAdd	Lloh1528, Lloh1529
	.loh AdrpAdrp	Lloh1527, Lloh1528
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tsp_obj_double
_tsp_obj_double:                        ; @tsp_obj_double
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
	mov	x20, x1
	mov	x19, x0
	bl	_objc_retain
Lloh1530:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1531:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB17_4
; %bb.1:
Lloh1532:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.982@PAGE
Lloh1533:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.982@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x8, x9
	b.gt	LBB17_11
; %bb.2:
	str	d0, [x20]
LBB17_3:
	mov	w20, #1                         ; =0x1
	b	LBB17_12
LBB17_4:
Lloh1534:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh1535:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB17_11
; %bb.5:
Lloh1536:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.983@PAGE
Lloh1537:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.983@PAGEOFF]
Lloh1538:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.985@PAGE
Lloh1539:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.985@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh1540:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.987@PAGE
Lloh1541:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.987@PAGEOFF]
	mov	x0, x19
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Lloh1542:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.825@PAGE
Lloh1543:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.825@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	cbz	x0, LBB17_10
; %bb.6:
	str	xzr, [sp, #8]
	mov	x0, x21
	bl	_objc_retainAutorelease
Lloh1544:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.617@PAGE
Lloh1545:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.617@PAGEOFF]
	bl	_objc_msgSend
	add	x1, sp, #8
	bl	_strtod
	ldr	x8, [sp, #8]
	cbz	x8, LBB17_10
; %bb.7:
	ldrb	w9, [x8]
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
	mov	x10, #9218868437227405311       ; =0x7fefffffffffffff
	cmp	x8, x10
	cset	w8, gt
	cbnz	w9, LBB17_10
; %bb.8:
	tbnz	w8, #0, LBB17_10
; %bb.9:
	str	d0, [x20]
	mov	x0, x21
	bl	_objc_release
	b	LBB17_3
LBB17_10:
	mov	x0, x21
	bl	_objc_release
LBB17_11:
	mov	w20, #0                         ; =0x0
LBB17_12:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
	.loh AdrpLdr	Lloh1530, Lloh1531
	.loh AdrpLdr	Lloh1532, Lloh1533
	.loh AdrpLdr	Lloh1534, Lloh1535
	.loh AdrpLdr	Lloh1542, Lloh1543
	.loh AdrpLdr	Lloh1540, Lloh1541
	.loh AdrpLdr	Lloh1538, Lloh1539
	.loh AdrpAdrp	Lloh1536, Lloh1538
	.loh AdrpLdr	Lloh1536, Lloh1537
	.loh AdrpLdr	Lloh1544, Lloh1545
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tsp_trim_lower
_tsp_trim_lower:                        ; @tsp_trim_lower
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
Lloh1546:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh1547:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB18_3
; %bb.1:
Lloh1548:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.983@PAGE
Lloh1549:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.983@PAGEOFF]
Lloh1550:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.985@PAGE
Lloh1551:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.985@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh1552:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.987@PAGE
Lloh1553:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.987@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Lloh1554:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.825@PAGE
Lloh1555:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.825@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cbz	x0, LBB18_4
; %bb.2:
Lloh1556:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.625@PAGE
Lloh1557:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.625@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	LBB18_5
LBB18_3:
	mov	x21, #0                         ; =0x0
	b	LBB18_6
LBB18_4:
	mov	x21, #0                         ; =0x0
LBB18_5:
	mov	x0, x20
	bl	_objc_release
LBB18_6:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2063
	brk	#0xc471
Ltmp2063:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh1546, Lloh1547
	.loh AdrpLdr	Lloh1554, Lloh1555
	.loh AdrpLdr	Lloh1552, Lloh1553
	.loh AdrpLdr	Lloh1550, Lloh1551
	.loh AdrpAdrp	Lloh1548, Lloh1550
	.loh AdrpLdr	Lloh1548, Lloh1549
	.loh AdrpLdr	Lloh1556, Lloh1557
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tsp_button_show
lCPI19_0:
	.quad	0x3fb999999999999a              ; double 0.10000000000000001
lCPI19_1:
	.quad	0x3fe0a3d70a3d70a4              ; double 0.52000000000000002
lCPI19_2:
	.quad	0x3fc851eb851eb852              ; double 0.19
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_tsp_button_show:                       ; @tsp_button_show
Lfunc_begin13:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception13
; %bb.0:
	pacibsp
	sub	sp, sp, #176
	stp	d11, d10, [sp, #48]             ; 16-byte Folded Spill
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
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	adrp	x19, _gButtonWin@PAGE
	cbz	w0, LBB19_53
; %bb.1:
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w8, [x8, _gEnabledPref@PAGEOFF]
	ldr	x0, [x19, _gButtonWin@PAGEOFF]
	tbz	w8, #0, LBB19_57
; %bb.2:
	adrp	x22, _gButtonView@PAGE
	ldr	x8, [x22, _gButtonView@PAGEOFF]
Lloh1558:
	adrp	x9, _gButtonLabel@PAGE
Lloh1559:
	ldr	x9, [x9, _gButtonLabel@PAGEOFF]
	cmp	x0, #0
	ccmp	x8, #0, #4, ne
	ccmp	x9, #0, #4, ne
	b.ne	LBB19_64
; %bb.3:
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
Lloh1560:
	adrp	x9, _g_rl_ready@GOTPAGE
Lloh1561:
	ldr	x9, [x9, _g_rl_ready@GOTPAGEOFF]
Lloh1562:
	ldr	w9, [x9]
Lloh1563:
	adrp	x10, _g_inj_ready@GOTPAGE
Lloh1564:
	ldr	x10, [x10, _g_inj_ready@GOTPAGEOFF]
Lloh1565:
	ldr	w10, [x10]
	cmp	w8, #1
	ccmp	w9, #0, #4, eq
	ccmp	w10, #0, #4, ne
	b.eq	LBB19_78
; %bb.4:
Ltmp1493:
	bl	_tsp_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1494:
; %bb.5:
	mov	x23, x0
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.993@PAGE
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.997@PAGE
	cbz	x0, LBB19_9
; %bb.6:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.993@PAGEOFF]
Ltmp1496:
	bl	_objc_alloc
Ltmp1497:
; %bb.7:
Lloh1566:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.995@PAGE
Lloh1567:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.995@PAGEOFF]
Ltmp1498:
	mov	x2, x23
	bl	_objc_msgSend
Ltmp1499:
; %bb.8:
	mov	x20, x0
	cbnz	x0, LBB19_14
LBB19_9:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.993@PAGEOFF]
Ltmp1501:
	bl	_objc_alloc
Ltmp1502:
; %bb.10:
	mov	x20, x0
Lloh1568:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.900@PAGE
Lloh1569:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.900@PAGEOFF]
Lloh1570:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.902@PAGE
Lloh1571:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.902@PAGEOFF]
Ltmp1503:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1504:
; %bb.11:
	mov	x21, x0
Lloh1572:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.904@PAGE
Lloh1573:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.904@PAGEOFF]
Ltmp1505:
	bl	_objc_msgSend
Ltmp1506:
; %bb.12:
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.997@PAGEOFF]
Ltmp1507:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp1508:
; %bb.13:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
	cbz	x20, LBB19_77
LBB19_14:
	str	x23, [sp, #40]                  ; 8-byte Folded Spill
Lloh1574:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.874@PAGE
Lloh1575:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.874@PAGEOFF]
Lloh1576:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1002@PAGE
Lloh1577:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.1002@PAGEOFF]
Ltmp1510:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1511:
; %bb.15:
	mov	x21, x0
Lloh1578:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.878@PAGE
Lloh1579:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.878@PAGEOFF]
Ltmp1512:
	mov	x0, x20
	mov	x1, x26
	mov	x2, x21
	bl	_objc_msgSend
Ltmp1513:
; %bb.16:
	mov	x0, x21
	bl	_objc_release
Lloh1580:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1004@PAGE
Lloh1581:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.1004@PAGEOFF]
Ltmp1514:
	mov	x0, x20
	mov	x1, x27
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1515:
; %bb.17:
Lloh1582:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh1583:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh1584:
	ldr	d0, [x8]
	fmov	d1, #15.00000000
	fadd	d8, d0, d1
Lloh1585:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1006@PAGE
Lloh1586:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1006@PAGEOFF]
Ltmp1516:
	mov	x0, x20
	mov.16b	v0, v8
	bl	_objc_msgSend
Ltmp1517:
; %bb.18:
Lloh1587:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1008@PAGE
Lloh1588:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.1008@PAGEOFF]
Ltmp1518:
	mov	x0, x20
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1519:
; %bb.19:
Lloh1589:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.989@PAGE
Lloh1590:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.989@PAGEOFF]
Ltmp1520:
	mov	x0, x20
	str	x1, [sp, #32]                   ; 8-byte Folded Spill
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1521:
; %bb.20:
Lloh1591:
	adrp	x8, _gCfg@PAGE
Lloh1592:
	ldr	d9, [x8, _gCfg@PAGEOFF]
Lloh1593:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1009@PAGE
Lloh1594:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1009@PAGEOFF]
Ltmp1523:
	bl	_objc_alloc
Ltmp1524:
; %bb.21:
	ldr	x24, [x24, _OBJC_SELECTOR_REFERENCES_.997@PAGEOFF]
Ltmp1525:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x1, x24
	mov.16b	v2, v9
	mov.16b	v3, v9
	bl	_objc_msgSend
Ltmp1526:
; %bb.22:
	mov	x21, x0
	cbz	x0, LBB19_61
; %bb.23:
Lloh1595:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.874@PAGE
Lloh1596:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.874@PAGEOFF]
Lloh1597:
	adrp	x8, _gCfg@PAGE+8
Lloh1598:
	ldr	d3, [x8, _gCfg@PAGEOFF+8]
Lloh1599:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.876@PAGE
Lloh1600:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.876@PAGEOFF]
Ltmp1527:
Lloh1601:
	adrp	x8, lCPI19_0@PAGE
Lloh1602:
	ldr	d0, [x8, lCPI19_0@PAGEOFF]
Lloh1603:
	adrp	x8, lCPI19_1@PAGE
Lloh1604:
	ldr	d1, [x8, lCPI19_1@PAGEOFF]
	fmov	d2, #1.00000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1528:
; %bb.24:
Ltmp1529:
	mov	x28, x0
	mov	x0, x21
	mov	x1, x26
	mov	x2, x28
	bl	_objc_msgSend
Ltmp1530:
; %bb.25:
	mov	x0, x28
	bl	_objc_release
Ltmp1531:
	mov	x0, x21
	mov	x1, x27
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1532:
; %bb.26:
Ltmp1533:
	mov	x0, x21
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1534:
; %bb.27:
Lloh1605:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1014@PAGE
Lloh1606:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1014@PAGEOFF]
Ltmp1535:
	mov	x0, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1536:
; %bb.28:
Lloh1607:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.957@PAGE
Lloh1608:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.957@PAGEOFF]
Ltmp1537:
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1538:
; %bb.29:
	mov	x28, x0
Lloh1609:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1016@PAGE
Lloh1610:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1016@PAGEOFF]
Ltmp1539:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1540:
; %bb.30:
	mov	x0, x28
	bl	_objc_release
	adrp	x28, _gCfg@PAGE+80
	ldr	w0, [x28, _gCfg@PAGEOFF+80]
Ltmp1541:
	mov.16b	v0, v9
	bl	_tsp_corner_radius
Ltmp1542:
; %bb.31:
Ltmp1543:
	mov.16b	v10, v0
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1544:
; %bb.32:
	mov	x27, x0
Lloh1611:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.959@PAGE
Lloh1612:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.959@PAGEOFF]
Ltmp1545:
	mov.16b	v0, v10
	bl	_objc_msgSend
Ltmp1546:
; %bb.33:
	mov	x0, x27
	bl	_objc_release
Lloh1613:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1017@PAGE
Lloh1614:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1017@PAGEOFF]
Ltmp1548:
	bl	_objc_alloc
Ltmp1549:
	ldr	x27, [sp, #40]                  ; 8-byte Folded Reload
; %bb.34:
	fmov	d0, #-12.00000000
	fadd	d2, d9, d0
Ltmp1550:
	fmov	d0, #6.00000000
	fmov	d1, #6.00000000
	mov	x1, x24
	mov.16b	v3, v2
	bl	_objc_msgSend
Ltmp1551:
; %bb.35:
	mov	x24, x0
Lloh1615:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.874@PAGE
Lloh1616:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.874@PAGEOFF]
Ltmp1552:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1553:
; %bb.36:
Ltmp1554:
	mov	x25, x0
	mov	x0, x24
	mov	x1, x26
	mov	x2, x25
	bl	_objc_msgSend
Ltmp1555:
; %bb.37:
	mov	x0, x25
	bl	_objc_release
Lloh1617:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.880@PAGE
Lloh1618:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.880@PAGEOFF]
Ltmp1556:
Lloh1619:
	adrp	x2, l__unnamed_cfstring_.861@PAGE
Lloh1620:
	add	x2, x2, l__unnamed_cfstring_.861@PAGEOFF
	mov	x0, x24
	bl	_objc_msgSend
Ltmp1557:
; %bb.38:
Lloh1621:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.874@PAGE
Lloh1622:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.874@PAGEOFF]
Lloh1623:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1019@PAGE
Lloh1624:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1019@PAGEOFF]
Ltmp1558:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1559:
; %bb.39:
	mov	x25, x0
Lloh1625:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1021@PAGE
Lloh1626:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1021@PAGEOFF]
Ltmp1560:
	mov	x0, x24
	mov	x2, x25
	bl	_objc_msgSend
Ltmp1561:
; %bb.40:
	mov	x0, x25
	bl	_objc_release
Lloh1627:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.881@PAGE
Lloh1628:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.881@PAGEOFF]
Lloh1629:
	adrp	x8, lCPI19_2@PAGE
Lloh1630:
	ldr	d0, [x8, lCPI19_2@PAGEOFF]
	fmul	d0, d9, d0
	fmov	d1, #26.00000000
	fminnm	d0, d0, d1
	fmov	d1, #11.00000000
	fmaxnm	d0, d0, d1
Lloh1631:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.883@PAGE
Lloh1632:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.883@PAGEOFF]
Ltmp1562:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1563:
; %bb.41:
	mov	x25, x0
Lloh1633:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.885@PAGE
Lloh1634:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.885@PAGEOFF]
Ltmp1564:
	mov	x0, x24
	mov	x2, x25
	bl	_objc_msgSend
Ltmp1565:
; %bb.42:
	mov	x0, x25
	bl	_objc_release
Lloh1635:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1023@PAGE
Lloh1636:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1023@PAGEOFF]
Ltmp1566:
	mov	x0, x24
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1567:
; %bb.43:
Lloh1637:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1025@PAGE
Lloh1638:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1025@PAGEOFF]
Ltmp1568:
	mov	x0, x24
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1569:
; %bb.44:
Lloh1639:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1027@PAGE
Lloh1640:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1027@PAGEOFF]
Ltmp1570:
	mov	x0, x24
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1571:
; %bb.45:
Lloh1641:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1029@PAGE
Lloh1642:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1029@PAGEOFF]
Ltmp1572:
	fmov	d0, #0.50000000
	mov	x0, x24
	bl	_objc_msgSend
Ltmp1573:
; %bb.46:
Ltmp1574:
	mov	x0, x24
	mov	x1, x23
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1575:
; %bb.47:
Lloh1643:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1031@PAGE
Lloh1644:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1031@PAGEOFF]
Ltmp1576:
	mov	x0, x24
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp1577:
; %bb.48:
Lloh1645:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1033@PAGE
Lloh1646:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.1033@PAGEOFF]
Ltmp1578:
	mov	x0, x21
	mov	x1, x23
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1579:
; %bb.49:
Ltmp1580:
	mov	x0, x20
	mov	x1, x23
	mov	x2, x21
	bl	_objc_msgSend
Ltmp1581:
; %bb.50:
	mov	x0, x20
	bl	_objc_retain
	ldr	x0, [x19, _gButtonWin@PAGEOFF]
	str	x20, [x19, _gButtonWin@PAGEOFF]
	bl	_objc_release
	mov	x0, x21
	bl	_objc_retain
	ldr	x0, [x22, _gButtonView@PAGEOFF]
	str	x21, [x22, _gButtonView@PAGEOFF]
	bl	_objc_release
	mov	x0, x24
	bl	_objc_retain
	adrp	x8, _gButtonLabel@PAGE
	ldr	x0, [x8, _gButtonLabel@PAGEOFF]
	str	x24, [x8, _gButtonLabel@PAGEOFF]
	bl	_objc_release
Lloh1647:
	adrp	x8, _g_inj_sbpid@GOTPAGE
Lloh1648:
	ldr	x8, [x8, _g_inj_sbpid@GOTPAGEOFF]
Lloh1649:
	ldr	x8, [x8]
	adrp	x9, _gButtonWindowSBpid@PAGE
	str	x8, [x9, _gButtonWindowSBpid@PAGEOFF]
Lloh1650:
	adrp	x8, _gWindowModeKnown@PAGE
	strb	wzr, [x8, _gWindowModeKnown@PAGEOFF]
Lloh1651:
	adrp	x8, _gWindowMode@PAGE
	str	wzr, [x8, _gWindowMode@PAGEOFF]
Lloh1652:
	adrp	x8, _gButtonShown@PAGE
	strb	wzr, [x8, _gButtonShown@PAGEOFF]
Ltmp1582:
	mov	x0, x20
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_rl_when_app_gone
Ltmp1583:
LBB19_51:
	ldr	w0, [x28, _gCfg@PAGEOFF+80]
Ltmp1585:
	bl	_tsp_shape_name
Ltmp1586:
; %bb.52:
Ltmp1587:
	str	x0, [sp, #16]
	stp	d8, d9, [sp]
Lloh1653:
	adrp	x0, l__unnamed_cfstring_.1036@PAGE
Lloh1654:
	add	x0, x0, l__unnamed_cfstring_.1036@PAGEOFF
	bl	_rl_log
Ltmp1588:
	b	LBB19_63
LBB19_53:
	ldr	x0, [x19, _gButtonWin@PAGEOFF]
	cbz	x0, LBB19_55
; %bb.54:
Lloh1655:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.989@PAGE
Lloh1656:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.989@PAGEOFF]
Ltmp1487:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1488:
LBB19_55:
	adrp	x8, _gButtonShown@PAGE
	strb	wzr, [x8, _gButtonShown@PAGEOFF]
	bl	_tsp_idle_timer_stop
Lloh1657:
	adrp	x8, _gPassThrough@PAGE
Lloh1658:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	wzr, [x8]
LBB19_56:
	mov	w0, #1                          ; =0x1
	b	LBB19_79
LBB19_57:
	cbz	x0, LBB19_60
; %bb.58:
Lloh1659:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.989@PAGE
Lloh1660:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.989@PAGEOFF]
Ltmp1490:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1491:
LBB19_59:
	adrp	x8, _gButtonShown@PAGE
	strb	wzr, [x8, _gButtonShown@PAGEOFF]
LBB19_60:
	bl	_tsp_idle_timer_stop
	b	LBB19_78
LBB19_61:
Ltmp1590:
	mov	x0, x20
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1591:
LBB19_62:
	adrp	x8, _gLastError@PAGE
	ldr	x24, [x8, _gLastError@PAGEOFF]
Lloh1661:
	adrp	x9, l__unnamed_cfstring_.1012@PAGE
Lloh1662:
	add	x9, x9, l__unnamed_cfstring_.1012@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	ldr	x27, [sp, #40]                  ; 8-byte Folded Reload
LBB19_63:
	mov	x0, x24
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	cbz	x21, LBB19_78
LBB19_64:
	bl	_tsp_refresh_geometry
	adrp	x8, _gHaveGeometry@PAGE
	ldrb	w8, [x8, _gHaveGeometry@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB19_78
; %bb.65:
	bl	_tsp_layout_button
	ldr	x0, [x19, _gButtonWin@PAGEOFF]
Lloh1663:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.989@PAGE
Lloh1664:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.989@PAGEOFF]
Ltmp1600:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1601:
; %bb.66:
	adrp	x8, _gButtonShown@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gButtonShown@PAGEOFF]
Ltmp1602:
	bl	_tsp_apply_button_style
Ltmp1603:
; %bb.67:
Ltmp1604:
	bl	_tsp_idle_timer_start
Ltmp1605:
	b	LBB19_56
LBB19_68:
Ltmp1592:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB19_92
; %bb.69:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB19_62
LBB19_70:
Ltmp1584:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB19_92
; %bb.71:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	ldr	x27, [sp, #40]                  ; 8-byte Folded Reload
	b	LBB19_51
LBB19_72:
Ltmp1495:
	b	LBB19_91
LBB19_73:
Ltmp1500:
	mov	x20, x23
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB19_92
; %bb.74:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x23, x20
	b	LBB19_9
LBB19_75:
Ltmp1509:
	mov	x19, x23
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB19_92
; %bb.76:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x23, x19
LBB19_77:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh1665:
	adrp	x9, l__unnamed_cfstring_.1000@PAGE
Lloh1666:
	add	x9, x9, l__unnamed_cfstring_.1000@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
LBB19_78:
	mov	w0, #0                          ; =0x0
LBB19_79:
	ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #96]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #80]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #64]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #176
	retab
LBB19_80:
Ltmp1492:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB19_99
; %bb.81:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB19_59
LBB19_82:
Ltmp1606:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB19_99
; %bb.83:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1667:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh1668:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh1669:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.593@PAGE
Lloh1670:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.593@PAGEOFF]
Ltmp1607:
	str	x19, [sp]
Lloh1671:
	adrp	x2, l__unnamed_cfstring_.992@PAGE
Lloh1672:
	add	x2, x2, l__unnamed_cfstring_.992@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1608:
; %bb.84:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	adrp	x8, _gButtonShown@PAGE
	strb	wzr, [x8, _gButtonShown@PAGEOFF]
	b	LBB19_96
LBB19_85:
Ltmp1609:
	b	LBB19_98
LBB19_86:
Ltmp1522:
	b	LBB19_91
LBB19_87:
Ltmp1489:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB19_99
; %bb.88:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB19_55
LBB19_89:
Ltmp1547:
	b	LBB19_91
LBB19_90:
Ltmp1589:
LBB19_91:
	mov	x23, x0
LBB19_92:
	cmp	w1, #1
	b.ne	LBB19_99
; %bb.93:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1673:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh1674:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh1675:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.593@PAGE
Lloh1676:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.593@PAGEOFF]
Ltmp1593:
	str	x19, [sp]
Lloh1677:
	adrp	x2, l__unnamed_cfstring_.1039@PAGE
Lloh1678:
	add	x2, x2, l__unnamed_cfstring_.1039@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1594:
; %bb.94:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp1595:
	str	x19, [sp]
Lloh1679:
	adrp	x0, l__unnamed_cfstring_.1042@PAGE
Lloh1680:
	add	x0, x0, l__unnamed_cfstring_.1042@PAGEOFF
	bl	_rl_log
Ltmp1596:
; %bb.95:
Ltmp1597:
	bl	_tsp_button_retire
Ltmp1598:
LBB19_96:
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB19_78
LBB19_97:
Ltmp1599:
LBB19_98:
	mov	x23, x0
	bl	_objc_end_catch
LBB19_99:
	mov	x0, x23
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1558, Lloh1559
	.loh AdrpLdrGotLdr	Lloh1563, Lloh1564, Lloh1565
	.loh AdrpLdrGotLdr	Lloh1560, Lloh1561, Lloh1562
	.loh AdrpLdr	Lloh1566, Lloh1567
	.loh AdrpLdr	Lloh1570, Lloh1571
	.loh AdrpAdrp	Lloh1568, Lloh1570
	.loh AdrpLdr	Lloh1568, Lloh1569
	.loh AdrpLdr	Lloh1572, Lloh1573
	.loh AdrpLdr	Lloh1576, Lloh1577
	.loh AdrpAdrp	Lloh1574, Lloh1576
	.loh AdrpLdr	Lloh1574, Lloh1575
	.loh AdrpLdr	Lloh1578, Lloh1579
	.loh AdrpLdr	Lloh1580, Lloh1581
	.loh AdrpLdr	Lloh1585, Lloh1586
	.loh AdrpLdrGotLdr	Lloh1582, Lloh1583, Lloh1584
	.loh AdrpLdr	Lloh1587, Lloh1588
	.loh AdrpLdr	Lloh1589, Lloh1590
	.loh AdrpLdr	Lloh1593, Lloh1594
	.loh AdrpAdrp	Lloh1591, Lloh1593
	.loh AdrpLdr	Lloh1591, Lloh1592
	.loh AdrpLdr	Lloh1603, Lloh1604
	.loh AdrpAdrp	Lloh1601, Lloh1603
	.loh AdrpLdr	Lloh1601, Lloh1602
	.loh AdrpAdrp	Lloh1599, Lloh1601
	.loh AdrpLdr	Lloh1599, Lloh1600
	.loh AdrpAdrp	Lloh1597, Lloh1599
	.loh AdrpLdr	Lloh1597, Lloh1598
	.loh AdrpAdrp	Lloh1595, Lloh1597
	.loh AdrpLdr	Lloh1595, Lloh1596
	.loh AdrpLdr	Lloh1605, Lloh1606
	.loh AdrpLdr	Lloh1607, Lloh1608
	.loh AdrpLdr	Lloh1609, Lloh1610
	.loh AdrpLdr	Lloh1611, Lloh1612
	.loh AdrpLdr	Lloh1613, Lloh1614
	.loh AdrpLdr	Lloh1615, Lloh1616
	.loh AdrpAdd	Lloh1619, Lloh1620
	.loh AdrpLdr	Lloh1617, Lloh1618
	.loh AdrpLdr	Lloh1623, Lloh1624
	.loh AdrpAdrp	Lloh1621, Lloh1623
	.loh AdrpLdr	Lloh1621, Lloh1622
	.loh AdrpLdr	Lloh1625, Lloh1626
	.loh AdrpLdr	Lloh1631, Lloh1632
	.loh AdrpAdrp	Lloh1629, Lloh1631
	.loh AdrpLdr	Lloh1629, Lloh1630
	.loh AdrpAdrp	Lloh1627, Lloh1629
	.loh AdrpLdr	Lloh1627, Lloh1628
	.loh AdrpLdr	Lloh1633, Lloh1634
	.loh AdrpLdr	Lloh1635, Lloh1636
	.loh AdrpLdr	Lloh1637, Lloh1638
	.loh AdrpLdr	Lloh1639, Lloh1640
	.loh AdrpLdr	Lloh1641, Lloh1642
	.loh AdrpLdr	Lloh1643, Lloh1644
	.loh AdrpLdr	Lloh1645, Lloh1646
	.loh AdrpAdrp	Lloh1651, Lloh1652
	.loh AdrpAdrp	Lloh1650, Lloh1651
	.loh AdrpLdrGotLdr	Lloh1647, Lloh1648, Lloh1649
	.loh AdrpAdd	Lloh1653, Lloh1654
	.loh AdrpLdr	Lloh1655, Lloh1656
	.loh AdrpAdd	Lloh1657, Lloh1658
	.loh AdrpLdr	Lloh1659, Lloh1660
	.loh AdrpAdd	Lloh1661, Lloh1662
	.loh AdrpLdr	Lloh1663, Lloh1664
	.loh AdrpAdd	Lloh1665, Lloh1666
	.loh AdrpAdd	Lloh1671, Lloh1672
	.loh AdrpLdr	Lloh1669, Lloh1670
	.loh AdrpAdrp	Lloh1667, Lloh1669
	.loh AdrpLdr	Lloh1667, Lloh1668
	.loh AdrpAdd	Lloh1677, Lloh1678
	.loh AdrpLdr	Lloh1675, Lloh1676
	.loh AdrpAdrp	Lloh1673, Lloh1675
	.loh AdrpLdr	Lloh1673, Lloh1674
	.loh AdrpAdd	Lloh1679, Lloh1680
Lfunc_end13:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table19:
Lexception13:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase13-Lttbaseref13
Lttbaseref13:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end13-Lcst_begin13
Lcst_begin13:
	.uleb128 Ltmp1493-Lfunc_begin13         ; >> Call Site 1 <<
	.uleb128 Ltmp1494-Ltmp1493              ;   Call between Ltmp1493 and Ltmp1494
	.uleb128 Ltmp1495-Lfunc_begin13         ;     jumps to Ltmp1495
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1496-Lfunc_begin13         ; >> Call Site 2 <<
	.uleb128 Ltmp1499-Ltmp1496              ;   Call between Ltmp1496 and Ltmp1499
	.uleb128 Ltmp1500-Lfunc_begin13         ;     jumps to Ltmp1500
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1501-Lfunc_begin13         ; >> Call Site 3 <<
	.uleb128 Ltmp1508-Ltmp1501              ;   Call between Ltmp1501 and Ltmp1508
	.uleb128 Ltmp1509-Lfunc_begin13         ;     jumps to Ltmp1509
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1508-Lfunc_begin13         ; >> Call Site 4 <<
	.uleb128 Ltmp1510-Ltmp1508              ;   Call between Ltmp1508 and Ltmp1510
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1510-Lfunc_begin13         ; >> Call Site 5 <<
	.uleb128 Ltmp1513-Ltmp1510              ;   Call between Ltmp1510 and Ltmp1513
	.uleb128 Ltmp1522-Lfunc_begin13         ;     jumps to Ltmp1522
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1513-Lfunc_begin13         ; >> Call Site 6 <<
	.uleb128 Ltmp1514-Ltmp1513              ;   Call between Ltmp1513 and Ltmp1514
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1514-Lfunc_begin13         ; >> Call Site 7 <<
	.uleb128 Ltmp1521-Ltmp1514              ;   Call between Ltmp1514 and Ltmp1521
	.uleb128 Ltmp1522-Lfunc_begin13         ;     jumps to Ltmp1522
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1523-Lfunc_begin13         ; >> Call Site 8 <<
	.uleb128 Ltmp1530-Ltmp1523              ;   Call between Ltmp1523 and Ltmp1530
	.uleb128 Ltmp1547-Lfunc_begin13         ;     jumps to Ltmp1547
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1530-Lfunc_begin13         ; >> Call Site 9 <<
	.uleb128 Ltmp1531-Ltmp1530              ;   Call between Ltmp1530 and Ltmp1531
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1531-Lfunc_begin13         ; >> Call Site 10 <<
	.uleb128 Ltmp1540-Ltmp1531              ;   Call between Ltmp1531 and Ltmp1540
	.uleb128 Ltmp1547-Lfunc_begin13         ;     jumps to Ltmp1547
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1540-Lfunc_begin13         ; >> Call Site 11 <<
	.uleb128 Ltmp1541-Ltmp1540              ;   Call between Ltmp1540 and Ltmp1541
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1541-Lfunc_begin13         ; >> Call Site 12 <<
	.uleb128 Ltmp1546-Ltmp1541              ;   Call between Ltmp1541 and Ltmp1546
	.uleb128 Ltmp1547-Lfunc_begin13         ;     jumps to Ltmp1547
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1546-Lfunc_begin13         ; >> Call Site 13 <<
	.uleb128 Ltmp1548-Ltmp1546              ;   Call between Ltmp1546 and Ltmp1548
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1548-Lfunc_begin13         ; >> Call Site 14 <<
	.uleb128 Ltmp1555-Ltmp1548              ;   Call between Ltmp1548 and Ltmp1555
	.uleb128 Ltmp1589-Lfunc_begin13         ;     jumps to Ltmp1589
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1555-Lfunc_begin13         ; >> Call Site 15 <<
	.uleb128 Ltmp1556-Ltmp1555              ;   Call between Ltmp1555 and Ltmp1556
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1556-Lfunc_begin13         ; >> Call Site 16 <<
	.uleb128 Ltmp1561-Ltmp1556              ;   Call between Ltmp1556 and Ltmp1561
	.uleb128 Ltmp1589-Lfunc_begin13         ;     jumps to Ltmp1589
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1561-Lfunc_begin13         ; >> Call Site 17 <<
	.uleb128 Ltmp1562-Ltmp1561              ;   Call between Ltmp1561 and Ltmp1562
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1562-Lfunc_begin13         ; >> Call Site 18 <<
	.uleb128 Ltmp1565-Ltmp1562              ;   Call between Ltmp1562 and Ltmp1565
	.uleb128 Ltmp1589-Lfunc_begin13         ;     jumps to Ltmp1589
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1565-Lfunc_begin13         ; >> Call Site 19 <<
	.uleb128 Ltmp1566-Ltmp1565              ;   Call between Ltmp1565 and Ltmp1566
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1566-Lfunc_begin13         ; >> Call Site 20 <<
	.uleb128 Ltmp1581-Ltmp1566              ;   Call between Ltmp1566 and Ltmp1581
	.uleb128 Ltmp1589-Lfunc_begin13         ;     jumps to Ltmp1589
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1581-Lfunc_begin13         ; >> Call Site 21 <<
	.uleb128 Ltmp1582-Ltmp1581              ;   Call between Ltmp1581 and Ltmp1582
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1582-Lfunc_begin13         ; >> Call Site 22 <<
	.uleb128 Ltmp1583-Ltmp1582              ;   Call between Ltmp1582 and Ltmp1583
	.uleb128 Ltmp1584-Lfunc_begin13         ;     jumps to Ltmp1584
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1585-Lfunc_begin13         ; >> Call Site 23 <<
	.uleb128 Ltmp1588-Ltmp1585              ;   Call between Ltmp1585 and Ltmp1588
	.uleb128 Ltmp1589-Lfunc_begin13         ;     jumps to Ltmp1589
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1487-Lfunc_begin13         ; >> Call Site 24 <<
	.uleb128 Ltmp1488-Ltmp1487              ;   Call between Ltmp1487 and Ltmp1488
	.uleb128 Ltmp1489-Lfunc_begin13         ;     jumps to Ltmp1489
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1490-Lfunc_begin13         ; >> Call Site 25 <<
	.uleb128 Ltmp1491-Ltmp1490              ;   Call between Ltmp1490 and Ltmp1491
	.uleb128 Ltmp1492-Lfunc_begin13         ;     jumps to Ltmp1492
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1590-Lfunc_begin13         ; >> Call Site 26 <<
	.uleb128 Ltmp1591-Ltmp1590              ;   Call between Ltmp1590 and Ltmp1591
	.uleb128 Ltmp1592-Lfunc_begin13         ;     jumps to Ltmp1592
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1591-Lfunc_begin13         ; >> Call Site 27 <<
	.uleb128 Ltmp1600-Ltmp1591              ;   Call between Ltmp1591 and Ltmp1600
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1600-Lfunc_begin13         ; >> Call Site 28 <<
	.uleb128 Ltmp1605-Ltmp1600              ;   Call between Ltmp1600 and Ltmp1605
	.uleb128 Ltmp1606-Lfunc_begin13         ;     jumps to Ltmp1606
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1605-Lfunc_begin13         ; >> Call Site 29 <<
	.uleb128 Ltmp1607-Ltmp1605              ;   Call between Ltmp1605 and Ltmp1607
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1607-Lfunc_begin13         ; >> Call Site 30 <<
	.uleb128 Ltmp1608-Ltmp1607              ;   Call between Ltmp1607 and Ltmp1608
	.uleb128 Ltmp1609-Lfunc_begin13         ;     jumps to Ltmp1609
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1608-Lfunc_begin13         ; >> Call Site 31 <<
	.uleb128 Ltmp1593-Ltmp1608              ;   Call between Ltmp1608 and Ltmp1593
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1593-Lfunc_begin13         ; >> Call Site 32 <<
	.uleb128 Ltmp1594-Ltmp1593              ;   Call between Ltmp1593 and Ltmp1594
	.uleb128 Ltmp1599-Lfunc_begin13         ;     jumps to Ltmp1599
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1594-Lfunc_begin13         ; >> Call Site 33 <<
	.uleb128 Ltmp1595-Ltmp1594              ;   Call between Ltmp1594 and Ltmp1595
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1595-Lfunc_begin13         ; >> Call Site 34 <<
	.uleb128 Ltmp1598-Ltmp1595              ;   Call between Ltmp1595 and Ltmp1598
	.uleb128 Ltmp1599-Lfunc_begin13         ;     jumps to Ltmp1599
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1598-Lfunc_begin13         ; >> Call Site 35 <<
	.uleb128 Lfunc_end13-Ltmp1598           ;   Call between Ltmp1598 and Lfunc_end13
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
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2064:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2064
Lttbase13:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_tapspam_set_enabled            ; -- Begin function tapspam_set_enabled
	.p2align	2
_tapspam_set_enabled:                   ; @tapspam_set_enabled
Lfunc_begin14:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception14
; %bb.0:
	pacibsp
	sub	sp, sp, #96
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
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB20_3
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
	b.ne	LBB20_6
; %bb.2:
Lloh1687:
	adrp	x0, l__unnamed_cfstring_.596@PAGE
Lloh1688:
	add	x0, x0, l__unnamed_cfstring_.596@PAGEOFF
	b	LBB20_4
LBB20_3:
Lloh1689:
	adrp	x0, l__unnamed_cfstring_.588@PAGE
Lloh1690:
	add	x0, x0, l__unnamed_cfstring_.588@PAGEOFF
LBB20_4:
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
LBB20_5:
	mov	x0, x21
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #96
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2065
	brk	#0xc471
Ltmp2065:
	b	_objc_autoreleaseReturnValue
LBB20_6:
	mov	x21, x0
Lloh1691:
	adrp	x8, l__unnamed_cfstring_.699@PAGE
Lloh1692:
	add	x8, x8, l__unnamed_cfstring_.699@PAGEOFF
Lloh1693:
	adrp	x9, l__unnamed_cfstring_.696@PAGE
Lloh1694:
	add	x9, x9, l__unnamed_cfstring_.696@PAGEOFF
	cmp	w0, #0
	csel	x19, x9, x8, ne
Ltmp1610:
	mov	x0, x19
	bl	_tsp_abort_session
Ltmp1611:
; %bb.7:
	adrp	x22, _gEnabledPref@PAGE
	strb	w21, [x22, _gEnabledPref@PAGEOFF]
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh1695:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh1696:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
Ltmp1612:
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1613:
; %bb.8:
Ltmp1614:
	mov	x20, x0
Lloh1697:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1698:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1699:
	adrp	x1, l__unnamed_cfstring_.58@PAGE
Lloh1700:
	add	x1, x1, l__unnamed_cfstring_.58@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1615:
; %bb.9:
	mov	x0, x20
	bl	_objc_release
Ltmp1616:
	bl	_tsp_refresh_geometry
Ltmp1617:
; %bb.10:
	ldrb	w0, [x22, _gEnabledPref@PAGEOFF]
Ltmp1619:
	bl	_tsp_button_show
Ltmp1620:
; %bb.11:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_retain
	adrp	x8, _gLastAction@PAGE
	ldr	x0, [x8, _gLastAction@PAGEOFF]
	str	x19, [x8, _gLastAction@PAGEOFF]
	bl	_objc_release
Lloh1701:
	adrp	x8, l_.str.704@PAGE
Lloh1702:
	add	x8, x8, l_.str.704@PAGEOFF
Lloh1703:
	adrp	x9, l_.str.703@PAGE
Lloh1704:
	add	x9, x9, l_.str.703@PAGEOFF
	cmp	w21, #0
	csel	x8, x9, x8, ne
	ldrb	w9, [x22, _gEnabledPref@PAGEOFF]
	adrp	x10, _gButtonShown@PAGE
	ldrb	w10, [x10, _gButtonShown@PAGEOFF]
Ltmp1621:
	stp	x9, x10, [sp, #8]
	str	x8, [sp]
Lloh1705:
	adrp	x0, l__unnamed_cfstring_.702@PAGE
Lloh1706:
	add	x0, x0, l__unnamed_cfstring_.702@PAGEOFF
	bl	_rl_log
Ltmp1622:
; %bb.12:
Ltmp1624:
	bl	_tapspam_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1625:
; %bb.13:
	mov	x22, x0
Lloh1707:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.675@PAGE
Lloh1708:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.675@PAGEOFF]
Ltmp1626:
	bl	_objc_msgSend
Ltmp1627:
; %bb.14:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh1709:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh1710:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
Ltmp1628:
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1629:
; %bb.15:
	mov	x23, x0
Lloh1711:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh1712:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp1630:
Lloh1713:
	adrp	x3, l__unnamed_cfstring_.34@PAGE
Lloh1714:
	add	x3, x3, l__unnamed_cfstring_.34@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	mov	x2, x23
	bl	_objc_msgSend
Ltmp1631:
; %bb.16:
	mov	x0, x23
	bl	_objc_release
Ltmp1632:
Lloh1715:
	adrp	x3, l__unnamed_cfstring_.664@PAGE
Lloh1716:
	add	x3, x3, l__unnamed_cfstring_.664@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1633:
; %bb.17:
	tbnz	w20, #0, LBB20_5
; %bb.18:
Lloh1717:
	adrp	x8, _gLastError@PAGE
Lloh1718:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh1719:
	adrp	x9, l__unnamed_cfstring_.707@PAGE
Lloh1720:
	add	x9, x9, l__unnamed_cfstring_.707@PAGEOFF
	cmp	x8, #0
	csel	x2, x9, x8, eq
Ltmp1634:
Lloh1721:
	adrp	x3, l__unnamed_cfstring_.524@PAGE
Lloh1722:
	add	x3, x3, l__unnamed_cfstring_.524@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
Ltmp1635:
	b	LBB20_5
LBB20_19:
Ltmp1623:
	b	LBB20_22
LBB20_20:
Ltmp1618:
	b	LBB20_22
LBB20_21:
Ltmp1636:
LBB20_22:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB20_27
; %bb.23:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1723:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh1724:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh1725:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.593@PAGE
Lloh1726:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.593@PAGEOFF]
Ltmp1637:
	str	x19, [sp]
Lloh1727:
	adrp	x2, l__unnamed_cfstring_.710@PAGE
Lloh1728:
	add	x2, x2, l__unnamed_cfstring_.710@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1638:
; %bb.24:
	mov	x20, x0
	bl	_objc_retain
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
	str	x20, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
Ltmp1639:
	mov	x0, x20
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1640:
; %bb.25:
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB20_5
LBB20_26:
Ltmp1641:
	mov	x19, x0
	bl	_objc_end_catch
LBB20_27:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1684, Lloh1685, Lloh1686
	.loh AdrpLdrGotLdr	Lloh1681, Lloh1682, Lloh1683
	.loh AdrpAdd	Lloh1687, Lloh1688
	.loh AdrpAdd	Lloh1689, Lloh1690
	.loh AdrpAdd	Lloh1693, Lloh1694
	.loh AdrpAdd	Lloh1691, Lloh1692
	.loh AdrpLdr	Lloh1695, Lloh1696
	.loh AdrpAdd	Lloh1699, Lloh1700
	.loh AdrpAdd	Lloh1697, Lloh1698
	.loh AdrpAdd	Lloh1705, Lloh1706
	.loh AdrpAdd	Lloh1703, Lloh1704
	.loh AdrpAdd	Lloh1701, Lloh1702
	.loh AdrpLdr	Lloh1707, Lloh1708
	.loh AdrpLdr	Lloh1709, Lloh1710
	.loh AdrpAdd	Lloh1713, Lloh1714
	.loh AdrpLdr	Lloh1711, Lloh1712
	.loh AdrpAdd	Lloh1715, Lloh1716
	.loh AdrpAdd	Lloh1721, Lloh1722
	.loh AdrpAdd	Lloh1719, Lloh1720
	.loh AdrpLdr	Lloh1717, Lloh1718
	.loh AdrpAdd	Lloh1727, Lloh1728
	.loh AdrpLdr	Lloh1725, Lloh1726
	.loh AdrpAdrp	Lloh1723, Lloh1725
	.loh AdrpLdr	Lloh1723, Lloh1724
Lfunc_end14:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table20:
Lexception14:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase14-Lttbaseref14
Lttbaseref14:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end14-Lcst_begin14
Lcst_begin14:
	.uleb128 Lfunc_begin14-Lfunc_begin14    ; >> Call Site 1 <<
	.uleb128 Ltmp1610-Lfunc_begin14         ;   Call between Lfunc_begin14 and Ltmp1610
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1610-Lfunc_begin14         ; >> Call Site 2 <<
	.uleb128 Ltmp1615-Ltmp1610              ;   Call between Ltmp1610 and Ltmp1615
	.uleb128 Ltmp1618-Lfunc_begin14         ;     jumps to Ltmp1618
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1615-Lfunc_begin14         ; >> Call Site 3 <<
	.uleb128 Ltmp1616-Ltmp1615              ;   Call between Ltmp1615 and Ltmp1616
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1616-Lfunc_begin14         ; >> Call Site 4 <<
	.uleb128 Ltmp1617-Ltmp1616              ;   Call between Ltmp1616 and Ltmp1617
	.uleb128 Ltmp1618-Lfunc_begin14         ;     jumps to Ltmp1618
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1619-Lfunc_begin14         ; >> Call Site 5 <<
	.uleb128 Ltmp1620-Ltmp1619              ;   Call between Ltmp1619 and Ltmp1620
	.uleb128 Ltmp1623-Lfunc_begin14         ;     jumps to Ltmp1623
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1620-Lfunc_begin14         ; >> Call Site 6 <<
	.uleb128 Ltmp1621-Ltmp1620              ;   Call between Ltmp1620 and Ltmp1621
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1621-Lfunc_begin14         ; >> Call Site 7 <<
	.uleb128 Ltmp1622-Ltmp1621              ;   Call between Ltmp1621 and Ltmp1622
	.uleb128 Ltmp1623-Lfunc_begin14         ;     jumps to Ltmp1623
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1624-Lfunc_begin14         ; >> Call Site 8 <<
	.uleb128 Ltmp1627-Ltmp1624              ;   Call between Ltmp1624 and Ltmp1627
	.uleb128 Ltmp1636-Lfunc_begin14         ;     jumps to Ltmp1636
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1627-Lfunc_begin14         ; >> Call Site 9 <<
	.uleb128 Ltmp1628-Ltmp1627              ;   Call between Ltmp1627 and Ltmp1628
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1628-Lfunc_begin14         ; >> Call Site 10 <<
	.uleb128 Ltmp1631-Ltmp1628              ;   Call between Ltmp1628 and Ltmp1631
	.uleb128 Ltmp1636-Lfunc_begin14         ;     jumps to Ltmp1636
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1631-Lfunc_begin14         ; >> Call Site 11 <<
	.uleb128 Ltmp1632-Ltmp1631              ;   Call between Ltmp1631 and Ltmp1632
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1632-Lfunc_begin14         ; >> Call Site 12 <<
	.uleb128 Ltmp1635-Ltmp1632              ;   Call between Ltmp1632 and Ltmp1635
	.uleb128 Ltmp1636-Lfunc_begin14         ;     jumps to Ltmp1636
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1635-Lfunc_begin14         ; >> Call Site 13 <<
	.uleb128 Ltmp1637-Ltmp1635              ;   Call between Ltmp1635 and Ltmp1637
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1637-Lfunc_begin14         ; >> Call Site 14 <<
	.uleb128 Ltmp1638-Ltmp1637              ;   Call between Ltmp1637 and Ltmp1638
	.uleb128 Ltmp1641-Lfunc_begin14         ;     jumps to Ltmp1641
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1638-Lfunc_begin14         ; >> Call Site 15 <<
	.uleb128 Ltmp1639-Ltmp1638              ;   Call between Ltmp1638 and Ltmp1639
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1639-Lfunc_begin14         ; >> Call Site 16 <<
	.uleb128 Ltmp1640-Ltmp1639              ;   Call between Ltmp1639 and Ltmp1640
	.uleb128 Ltmp1641-Lfunc_begin14         ;     jumps to Ltmp1641
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1640-Lfunc_begin14         ; >> Call Site 17 <<
	.uleb128 Lfunc_end14-Ltmp1640           ;   Call between Ltmp1640 and Lfunc_end14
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
Ltmp2066:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2066
Lttbase14:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_tapspam_reset_position         ; -- Begin function tapspam_reset_position
	.p2align	2
_tapspam_reset_position:                ; @tapspam_reset_position
Lfunc_begin15:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception15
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
	tbz	w8, #0, LBB21_3
; %bb.1:
Lloh1729:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1730:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1731:
	ldr	w8, [x8]
Lloh1732:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1733:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1734:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB21_5
; %bb.2:
Lloh1735:
	adrp	x0, l__unnamed_cfstring_.596@PAGE
Lloh1736:
	add	x0, x0, l__unnamed_cfstring_.596@PAGEOFF
	b	LBB21_4
LBB21_3:
Lloh1737:
	adrp	x0, l__unnamed_cfstring_.588@PAGE
Lloh1738:
	add	x0, x0, l__unnamed_cfstring_.588@PAGEOFF
LBB21_4:
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	LBB21_18
LBB21_5:
Ltmp1642:
Lloh1739:
	adrp	x19, l__unnamed_cfstring_.713@PAGE
Lloh1740:
	add	x19, x19, l__unnamed_cfstring_.713@PAGEOFF
	mov	x0, x19
	bl	_tsp_abort_session
Ltmp1643:
; %bb.6:
Ltmp1644:
	bl	_tsp_refresh_geometry
Ltmp1645:
; %bb.7:
	adrp	x8, _gHasSavedPos@PAGE
	strb	wzr, [x8, _gHasSavedPos@PAGEOFF]
Ltmp1646:
Lloh1741:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1742:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1743:
	adrp	x1, l__unnamed_cfstring_.108@PAGE
Lloh1744:
	add	x1, x1, l__unnamed_cfstring_.108@PAGEOFF
	mov	x2, #0                          ; =0x0
	bl	_prefs_set
Ltmp1647:
; %bb.8:
Ltmp1648:
Lloh1745:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1746:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1747:
	adrp	x1, l__unnamed_cfstring_.111@PAGE
Lloh1748:
	add	x1, x1, l__unnamed_cfstring_.111@PAGEOFF
	mov	x2, #0                          ; =0x0
	bl	_prefs_set
Ltmp1649:
; %bb.9:
Lloh1749:
	adrp	x8, _gButtonWin@PAGE
Lloh1750:
	ldr	x8, [x8, _gButtonWin@PAGEOFF]
	cbz	x8, LBB21_11
; %bb.10:
Ltmp1650:
	bl	_tsp_layout_button
Ltmp1651:
	b	LBB21_13
LBB21_11:
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w8, [x8, _gEnabledPref@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB21_13
; %bb.12:
Ltmp1652:
	mov	w0, #1                          ; =0x1
	bl	_tsp_button_show
Ltmp1653:
LBB21_13:
	adrp	x8, _gLastAction@PAGE
	ldr	x0, [x8, _gLastAction@PAGEOFF]
	str	x19, [x8, _gLastAction@PAGEOFF]
	bl	_objc_release
Lloh1751:
	adrp	x8, _gButtonUx@PAGE
Lloh1752:
	ldr	d0, [x8, _gButtonUx@PAGEOFF]
Lloh1753:
	adrp	x8, _gButtonUy@PAGE
Lloh1754:
	ldr	d1, [x8, _gButtonUy@PAGEOFF]
Ltmp1654:
	stp	d0, d1, [sp]
Lloh1755:
	adrp	x0, l__unnamed_cfstring_.716@PAGE
Lloh1756:
	add	x0, x0, l__unnamed_cfstring_.716@PAGEOFF
	bl	_rl_log
Ltmp1655:
; %bb.14:
Ltmp1657:
	bl	_tapspam_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1658:
; %bb.15:
	mov	x20, x0
Lloh1757:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.675@PAGE
Lloh1758:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.675@PAGEOFF]
Ltmp1659:
	bl	_objc_msgSend
Ltmp1660:
; %bb.16:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
Lloh1759:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh1760:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp1661:
Lloh1761:
	adrp	x2, l__unnamed_cfstring_.713@PAGE
Lloh1762:
	add	x2, x2, l__unnamed_cfstring_.713@PAGEOFF
Lloh1763:
	adrp	x3, l__unnamed_cfstring_.664@PAGE
Lloh1764:
	add	x3, x3, l__unnamed_cfstring_.664@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1662:
; %bb.17:
Ltmp1663:
Lloh1765:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh1766:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh1767:
	adrp	x3, l__unnamed_cfstring_.34@PAGE
Lloh1768:
	add	x3, x3, l__unnamed_cfstring_.34@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1664:
LBB21_18:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2067
	brk	#0xc471
Ltmp2067:
	b	_objc_autoreleaseReturnValue
LBB21_19:
Ltmp1665:
	b	LBB21_21
LBB21_20:
Ltmp1656:
LBB21_21:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB21_26
; %bb.22:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh1769:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh1770:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh1771:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.593@PAGE
Lloh1772:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.593@PAGEOFF]
Ltmp1666:
	str	x20, [sp]
Lloh1773:
	adrp	x2, l__unnamed_cfstring_.719@PAGE
Lloh1774:
	add	x2, x2, l__unnamed_cfstring_.719@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1667:
; %bb.23:
	mov	x21, x0
	bl	_objc_retain
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
	str	x21, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
Ltmp1668:
	mov	x0, x21
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1669:
; %bb.24:
	mov	x19, x0
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB21_18
LBB21_25:
Ltmp1670:
	mov	x19, x0
	bl	_objc_end_catch
LBB21_26:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1732, Lloh1733, Lloh1734
	.loh AdrpLdrGotLdr	Lloh1729, Lloh1730, Lloh1731
	.loh AdrpAdd	Lloh1735, Lloh1736
	.loh AdrpAdd	Lloh1737, Lloh1738
	.loh AdrpAdd	Lloh1739, Lloh1740
	.loh AdrpAdd	Lloh1743, Lloh1744
	.loh AdrpAdd	Lloh1741, Lloh1742
	.loh AdrpAdd	Lloh1747, Lloh1748
	.loh AdrpAdd	Lloh1745, Lloh1746
	.loh AdrpLdr	Lloh1749, Lloh1750
	.loh AdrpAdd	Lloh1755, Lloh1756
	.loh AdrpLdr	Lloh1753, Lloh1754
	.loh AdrpAdrp	Lloh1751, Lloh1753
	.loh AdrpLdr	Lloh1751, Lloh1752
	.loh AdrpLdr	Lloh1757, Lloh1758
	.loh AdrpAdd	Lloh1763, Lloh1764
	.loh AdrpAdd	Lloh1761, Lloh1762
	.loh AdrpLdr	Lloh1759, Lloh1760
	.loh AdrpAdd	Lloh1767, Lloh1768
	.loh AdrpLdrGot	Lloh1765, Lloh1766
	.loh AdrpAdd	Lloh1773, Lloh1774
	.loh AdrpLdr	Lloh1771, Lloh1772
	.loh AdrpAdrp	Lloh1769, Lloh1771
	.loh AdrpLdr	Lloh1769, Lloh1770
Lfunc_end15:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table21:
Lexception15:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase15-Lttbaseref15
Lttbaseref15:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end15-Lcst_begin15
Lcst_begin15:
	.uleb128 Lfunc_begin15-Lfunc_begin15    ; >> Call Site 1 <<
	.uleb128 Ltmp1642-Lfunc_begin15         ;   Call between Lfunc_begin15 and Ltmp1642
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1642-Lfunc_begin15         ; >> Call Site 2 <<
	.uleb128 Ltmp1653-Ltmp1642              ;   Call between Ltmp1642 and Ltmp1653
	.uleb128 Ltmp1656-Lfunc_begin15         ;     jumps to Ltmp1656
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1653-Lfunc_begin15         ; >> Call Site 3 <<
	.uleb128 Ltmp1654-Ltmp1653              ;   Call between Ltmp1653 and Ltmp1654
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1654-Lfunc_begin15         ; >> Call Site 4 <<
	.uleb128 Ltmp1655-Ltmp1654              ;   Call between Ltmp1654 and Ltmp1655
	.uleb128 Ltmp1656-Lfunc_begin15         ;     jumps to Ltmp1656
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1657-Lfunc_begin15         ; >> Call Site 5 <<
	.uleb128 Ltmp1660-Ltmp1657              ;   Call between Ltmp1657 and Ltmp1660
	.uleb128 Ltmp1665-Lfunc_begin15         ;     jumps to Ltmp1665
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1660-Lfunc_begin15         ; >> Call Site 6 <<
	.uleb128 Ltmp1661-Ltmp1660              ;   Call between Ltmp1660 and Ltmp1661
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1661-Lfunc_begin15         ; >> Call Site 7 <<
	.uleb128 Ltmp1664-Ltmp1661              ;   Call between Ltmp1661 and Ltmp1664
	.uleb128 Ltmp1665-Lfunc_begin15         ;     jumps to Ltmp1665
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1664-Lfunc_begin15         ; >> Call Site 8 <<
	.uleb128 Ltmp1666-Ltmp1664              ;   Call between Ltmp1664 and Ltmp1666
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1666-Lfunc_begin15         ; >> Call Site 9 <<
	.uleb128 Ltmp1667-Ltmp1666              ;   Call between Ltmp1666 and Ltmp1667
	.uleb128 Ltmp1670-Lfunc_begin15         ;     jumps to Ltmp1670
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1667-Lfunc_begin15         ; >> Call Site 10 <<
	.uleb128 Ltmp1668-Ltmp1667              ;   Call between Ltmp1667 and Ltmp1668
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1668-Lfunc_begin15         ; >> Call Site 11 <<
	.uleb128 Ltmp1669-Ltmp1668              ;   Call between Ltmp1668 and Ltmp1669
	.uleb128 Ltmp1670-Lfunc_begin15         ;     jumps to Ltmp1670
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1669-Lfunc_begin15         ; >> Call Site 12 <<
	.uleb128 Lfunc_end15-Ltmp1669           ;   Call between Ltmp1669 and Lfunc_end15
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
Ltmp2068:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2068
Lttbase15:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tapspam_simulate
lCPI22_0:
	.quad	0x4097700000000000              ; double 1500
lCPI22_1:
	.quad	0x40c3880000000000              ; double 1.0E+4
lCPI22_3:
	.quad	0x408f400000000000              ; double 1000
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0
lCPI22_2:
	.long	1                               ; 0x1
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	1                               ; 0x1
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_tapspam_simulate
	.p2align	2
_tapspam_simulate:                      ; @tapspam_simulate
Lfunc_begin16:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception16
; %bb.0:
	pacibsp
	sub	sp, sp, #112
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -72
	.cfi_offset b9, -80
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB22_3
; %bb.1:
Lloh1775:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1776:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1777:
	ldr	w8, [x8]
Lloh1778:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1779:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1780:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB22_6
; %bb.2:
Lloh1781:
	adrp	x0, l__unnamed_cfstring_.596@PAGE
Lloh1782:
	add	x0, x0, l__unnamed_cfstring_.596@PAGEOFF
	b	LBB22_4
LBB22_3:
Lloh1783:
	adrp	x0, l__unnamed_cfstring_.588@PAGE
Lloh1784:
	add	x0, x0, l__unnamed_cfstring_.588@PAGEOFF
LBB22_4:
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
LBB22_5:
	mov	x19, x0
	b	LBB22_29
LBB22_6:
	fmov	x8, d0
	ands	x9, x8, #0x7fffffffffffffff
	sub	x10, x9, #1
	mov	x11, #4503599627370495          ; =0xfffffffffffff
	cmp	x10, x11
	cset	w10, lo
	mov	x11, #-4503599627370496         ; =0xfff0000000000000
	add	x9, x9, x11
	lsr	x9, x9, #53
	cmp	x9, #1023
	cset	w9, lo
	cmp	x8, #0
	csel	w9, wzr, w9, ge
	csel	w10, wzr, w10, ge
	ands	x8, x8, #0x7fffffffffffffff
	csinc	w10, w10, wzr, ne
	mov	x11, #9218868437227405312       ; =0x7ff0000000000000
	cmp	x8, x11
	csinc	w8, w10, wzr, ne
	csinc	w8, w8, wzr, le
	orr	w8, w8, w9
	cmp	w8, #0
Lloh1785:
	adrp	x8, lCPI22_0@PAGE
Lloh1786:
	ldr	d1, [x8, lCPI22_0@PAGEOFF]
	fcsel	d0, d1, d0, ne
Lloh1787:
	adrp	x8, lCPI22_1@PAGE
Lloh1788:
	ldr	d1, [x8, lCPI22_1@PAGEOFF]
	fcmp	d0, d1
	fcsel	d1, d1, d0, gt
	mov	x8, #4636737291354636288        ; =0x4059000000000000
	fmov	d2, x8
	fcmp	d0, d2
	fcsel	d8, d2, d1, mi
Ltmp1671:
Lloh1789:
	adrp	x0, l__unnamed_cfstring_.722@PAGE
Lloh1790:
	add	x0, x0, l__unnamed_cfstring_.722@PAGEOFF
	bl	_tsp_abort_session
Ltmp1672:
; %bb.7:
Ltmp1673:
	bl	_tsp_refresh_geometry
Ltmp1674:
; %bb.8:
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w9, [x8, _gEnabledPref@PAGEOFF]
	tbnz	w9, #0, LBB22_10
; %bb.9:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gEnabledPref@PAGEOFF]
Ltmp1675:
Lloh1791:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1792:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1793:
	adrp	x1, l__unnamed_cfstring_.58@PAGE
Lloh1794:
	add	x1, x1, l__unnamed_cfstring_.58@PAGEOFF
Lloh1795:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh1796:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
	bl	_prefs_set
Ltmp1676:
LBB22_10:
Lloh1797:
	adrp	x8, _gButtonWin@PAGE
Lloh1798:
	ldr	x8, [x8, _gButtonWin@PAGEOFF]
	cbz	x8, LBB22_12
; %bb.11:
Ltmp1677:
	mov	w0, #1                          ; =0x1
	bl	_tsp_button_show
Ltmp1678:
	b	LBB22_14
LBB22_12:
Ltmp1679:
	mov	w0, #1                          ; =0x1
	bl	_tsp_button_show
Ltmp1680:
; %bb.13:
	tbz	w0, #0, LBB22_30
LBB22_14:
Ltmp1683:
	bl	_tsp_layout_button
Ltmp1684:
; %bb.15:
Ltmp1686:
	bl	_CACurrentMediaTime
Ltmp1687:
; %bb.16:
Ltmp1689:
	mov.16b	v9, v0
Lloh1799:
	adrp	x0, _gLock@PAGE
Lloh1800:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1690:
; %bb.17:
Lloh1801:
	adrp	x8, _gShared@PAGE
Lloh1802:
	add	x8, x8, _gShared@PAGEOFF
	ldr	w9, [x8, #160]
	add	w19, w9, #1
	str	w19, [x8, #160]
Lloh1803:
	adrp	x9, lCPI22_2@PAGE
Lloh1804:
	ldr	q0, [x9, lCPI22_2@PAGEOFF]
	str	q0, [x8]
	adrp	x20, _gButtonUx@PAGE
	ldr	d0, [x20, _gButtonUx@PAGEOFF]
	adrp	x21, _gButtonUy@PAGE
	ldr	d1, [x21, _gButtonUy@PAGEOFF]
	stp	d0, d1, [x8, #96]
	stp	d0, d1, [x8, #112]
	stp	xzr, xzr, [x8, #128]
Ltmp1691:
Lloh1805:
	adrp	x0, _gLock@PAGE
Lloh1806:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1692:
; %bb.18:
Lloh1807:
	adrp	x8, _gPassThrough@PAGE
Lloh1808:
	add	x8, x8, _gPassThrough@PAGEOFF
	mov	w9, #1                          ; =0x1
	stlr	w9, [x8]
Lloh1809:
	adrp	x8, lCPI22_3@PAGE
Lloh1810:
	ldr	d0, [x8, lCPI22_3@PAGEOFF]
	fdiv	d0, d8, d0
	fadd	d0, d0, d9
	adrp	x23, _gSimulatedUntil@PAGE
	str	d0, [x23, _gSimulatedUntil@PAGEOFF]
	ldr	d0, [x20, _gButtonUx@PAGEOFF]
	ldr	d1, [x21, _gButtonUy@PAGEOFF]
Ltmp1693:
	mov	x0, x19
	mov	w1, #1                          ; =0x1
	mov.16b	v2, v8
	bl	_tsp_begin_session
Ltmp1694:
; %bb.19:
	adrp	x8, _gLastAction@PAGE
	ldr	x0, [x8, _gLastAction@PAGEOFF]
Lloh1811:
	adrp	x9, l__unnamed_cfstring_.725@PAGE
Lloh1812:
	add	x9, x9, l__unnamed_cfstring_.725@PAGEOFF
	str	x9, [x8, _gLastAction@PAGEOFF]
	bl	_objc_release
	ldr	d0, [x20, _gButtonUx@PAGEOFF]
	ldr	d1, [x21, _gButtonUy@PAGEOFF]
Lloh1813:
	adrp	x8, _gCfg@PAGE
Lloh1814:
	ldr	d2, [x8, _gCfg@PAGEOFF]
Ltmp1695:
	stp	d1, d2, [sp, #16]
	stp	d8, d0, [sp]
Lloh1815:
	adrp	x0, l__unnamed_cfstring_.728@PAGE
Lloh1816:
	add	x0, x0, l__unnamed_cfstring_.728@PAGEOFF
	bl	_rl_log
Ltmp1696:
; %bb.20:
Ltmp1698:
	bl	_tapspam_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1699:
; %bb.21:
	mov	x20, x0
Lloh1817:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.675@PAGE
Lloh1818:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.675@PAGEOFF]
Ltmp1700:
	bl	_objc_msgSend
Ltmp1701:
; %bb.22:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
Lloh1819:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh1820:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp1702:
Lloh1821:
	adrp	x2, l__unnamed_cfstring_.725@PAGE
Lloh1822:
	add	x2, x2, l__unnamed_cfstring_.725@PAGEOFF
Lloh1823:
	adrp	x3, l__unnamed_cfstring_.664@PAGE
Lloh1824:
	add	x3, x3, l__unnamed_cfstring_.664@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1703:
; %bb.23:
Ltmp1704:
Lloh1825:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh1826:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh1827:
	adrp	x3, l__unnamed_cfstring_.731@PAGE
Lloh1828:
	add	x3, x3, l__unnamed_cfstring_.731@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1705:
; %bb.24:
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh1829:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1830:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1706:
	mov	x1, x21
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1707:
; %bb.25:
Ltmp1708:
	mov	x22, x0
Lloh1831:
	adrp	x3, l__unnamed_cfstring_.620@PAGE
Lloh1832:
	add	x3, x3, l__unnamed_cfstring_.620@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
Ltmp1709:
; %bb.26:
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x23, _gSimulatedUntil@PAGEOFF]
Ltmp1710:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1711:
; %bb.27:
Ltmp1712:
	mov	x21, x0
Lloh1833:
	adrp	x3, l__unnamed_cfstring_.734@PAGE
Lloh1834:
	add	x3, x3, l__unnamed_cfstring_.734@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
Ltmp1713:
; %bb.28:
	mov	x0, x21
	bl	_objc_release
Ltmp1714:
Lloh1835:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh1836:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh1837:
	adrp	x3, l__unnamed_cfstring_.34@PAGE
Lloh1838:
	add	x3, x3, l__unnamed_cfstring_.34@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1715:
LBB22_29:
	mov	x0, x19
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	add	sp, sp, #112
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2069
	brk	#0xc471
Ltmp2069:
	b	_objc_autoreleaseReturnValue
LBB22_30:
Lloh1839:
	adrp	x8, _gLastError@PAGE
Lloh1840:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh1841:
	adrp	x9, l__unnamed_cfstring_.707@PAGE
Lloh1842:
	add	x9, x9, l__unnamed_cfstring_.707@PAGEOFF
	cmp	x8, #0
	csel	x0, x9, x8, eq
Ltmp1681:
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1682:
	b	LBB22_5
LBB22_31:
Ltmp1688:
	b	LBB22_35
LBB22_32:
Ltmp1697:
	b	LBB22_35
LBB22_33:
Ltmp1685:
	b	LBB22_35
LBB22_34:
Ltmp1716:
LBB22_35:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB22_40
; %bb.36:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh1843:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh1844:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh1845:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.593@PAGE
Lloh1846:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.593@PAGEOFF]
Ltmp1717:
	str	x20, [sp]
Lloh1847:
	adrp	x2, l__unnamed_cfstring_.737@PAGE
Lloh1848:
	add	x2, x2, l__unnamed_cfstring_.737@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1718:
; %bb.37:
	mov	x21, x0
	bl	_objc_retain
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
	str	x21, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
Ltmp1719:
	mov	x0, x21
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1720:
; %bb.38:
	mov	x19, x0
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB22_29
LBB22_39:
Ltmp1721:
	mov	x19, x0
	bl	_objc_end_catch
LBB22_40:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1778, Lloh1779, Lloh1780
	.loh AdrpLdrGotLdr	Lloh1775, Lloh1776, Lloh1777
	.loh AdrpAdd	Lloh1781, Lloh1782
	.loh AdrpAdd	Lloh1783, Lloh1784
	.loh AdrpAdd	Lloh1789, Lloh1790
	.loh AdrpLdr	Lloh1787, Lloh1788
	.loh AdrpAdrp	Lloh1785, Lloh1787
	.loh AdrpLdr	Lloh1785, Lloh1786
	.loh AdrpLdrGot	Lloh1795, Lloh1796
	.loh AdrpAdd	Lloh1793, Lloh1794
	.loh AdrpAdd	Lloh1791, Lloh1792
	.loh AdrpLdr	Lloh1797, Lloh1798
	.loh AdrpAdd	Lloh1799, Lloh1800
	.loh AdrpAdd	Lloh1805, Lloh1806
	.loh AdrpLdr	Lloh1803, Lloh1804
	.loh AdrpAdd	Lloh1801, Lloh1802
	.loh AdrpLdr	Lloh1809, Lloh1810
	.loh AdrpAdd	Lloh1807, Lloh1808
	.loh AdrpAdd	Lloh1815, Lloh1816
	.loh AdrpLdr	Lloh1813, Lloh1814
	.loh AdrpAdd	Lloh1811, Lloh1812
	.loh AdrpLdr	Lloh1817, Lloh1818
	.loh AdrpAdd	Lloh1823, Lloh1824
	.loh AdrpAdd	Lloh1821, Lloh1822
	.loh AdrpLdr	Lloh1819, Lloh1820
	.loh AdrpAdd	Lloh1827, Lloh1828
	.loh AdrpLdrGot	Lloh1825, Lloh1826
	.loh AdrpLdr	Lloh1829, Lloh1830
	.loh AdrpAdd	Lloh1831, Lloh1832
	.loh AdrpAdd	Lloh1833, Lloh1834
	.loh AdrpAdd	Lloh1837, Lloh1838
	.loh AdrpLdrGot	Lloh1835, Lloh1836
	.loh AdrpAdd	Lloh1841, Lloh1842
	.loh AdrpLdr	Lloh1839, Lloh1840
	.loh AdrpAdd	Lloh1847, Lloh1848
	.loh AdrpLdr	Lloh1845, Lloh1846
	.loh AdrpAdrp	Lloh1843, Lloh1845
	.loh AdrpLdr	Lloh1843, Lloh1844
Lfunc_end16:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table22:
Lexception16:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase16-Lttbaseref16
Lttbaseref16:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end16-Lcst_begin16
Lcst_begin16:
	.uleb128 Lfunc_begin16-Lfunc_begin16    ; >> Call Site 1 <<
	.uleb128 Ltmp1671-Lfunc_begin16         ;   Call between Lfunc_begin16 and Ltmp1671
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1671-Lfunc_begin16         ; >> Call Site 2 <<
	.uleb128 Ltmp1684-Ltmp1671              ;   Call between Ltmp1671 and Ltmp1684
	.uleb128 Ltmp1685-Lfunc_begin16         ;     jumps to Ltmp1685
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1686-Lfunc_begin16         ; >> Call Site 3 <<
	.uleb128 Ltmp1687-Ltmp1686              ;   Call between Ltmp1686 and Ltmp1687
	.uleb128 Ltmp1688-Lfunc_begin16         ;     jumps to Ltmp1688
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1689-Lfunc_begin16         ; >> Call Site 4 <<
	.uleb128 Ltmp1694-Ltmp1689              ;   Call between Ltmp1689 and Ltmp1694
	.uleb128 Ltmp1697-Lfunc_begin16         ;     jumps to Ltmp1697
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1694-Lfunc_begin16         ; >> Call Site 5 <<
	.uleb128 Ltmp1695-Ltmp1694              ;   Call between Ltmp1694 and Ltmp1695
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1695-Lfunc_begin16         ; >> Call Site 6 <<
	.uleb128 Ltmp1696-Ltmp1695              ;   Call between Ltmp1695 and Ltmp1696
	.uleb128 Ltmp1697-Lfunc_begin16         ;     jumps to Ltmp1697
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1698-Lfunc_begin16         ; >> Call Site 7 <<
	.uleb128 Ltmp1701-Ltmp1698              ;   Call between Ltmp1698 and Ltmp1701
	.uleb128 Ltmp1716-Lfunc_begin16         ;     jumps to Ltmp1716
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1701-Lfunc_begin16         ; >> Call Site 8 <<
	.uleb128 Ltmp1702-Ltmp1701              ;   Call between Ltmp1701 and Ltmp1702
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1702-Lfunc_begin16         ; >> Call Site 9 <<
	.uleb128 Ltmp1709-Ltmp1702              ;   Call between Ltmp1702 and Ltmp1709
	.uleb128 Ltmp1716-Lfunc_begin16         ;     jumps to Ltmp1716
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1709-Lfunc_begin16         ; >> Call Site 10 <<
	.uleb128 Ltmp1710-Ltmp1709              ;   Call between Ltmp1709 and Ltmp1710
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1710-Lfunc_begin16         ; >> Call Site 11 <<
	.uleb128 Ltmp1713-Ltmp1710              ;   Call between Ltmp1710 and Ltmp1713
	.uleb128 Ltmp1716-Lfunc_begin16         ;     jumps to Ltmp1716
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1713-Lfunc_begin16         ; >> Call Site 12 <<
	.uleb128 Ltmp1714-Ltmp1713              ;   Call between Ltmp1713 and Ltmp1714
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1714-Lfunc_begin16         ; >> Call Site 13 <<
	.uleb128 Ltmp1715-Ltmp1714              ;   Call between Ltmp1714 and Ltmp1715
	.uleb128 Ltmp1716-Lfunc_begin16         ;     jumps to Ltmp1716
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1715-Lfunc_begin16         ; >> Call Site 14 <<
	.uleb128 Ltmp1681-Ltmp1715              ;   Call between Ltmp1715 and Ltmp1681
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1681-Lfunc_begin16         ; >> Call Site 15 <<
	.uleb128 Ltmp1682-Ltmp1681              ;   Call between Ltmp1681 and Ltmp1682
	.uleb128 Ltmp1685-Lfunc_begin16         ;     jumps to Ltmp1685
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1682-Lfunc_begin16         ; >> Call Site 16 <<
	.uleb128 Ltmp1717-Ltmp1682              ;   Call between Ltmp1682 and Ltmp1717
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1717-Lfunc_begin16         ; >> Call Site 17 <<
	.uleb128 Ltmp1718-Ltmp1717              ;   Call between Ltmp1717 and Ltmp1718
	.uleb128 Ltmp1721-Lfunc_begin16         ;     jumps to Ltmp1721
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1718-Lfunc_begin16         ; >> Call Site 18 <<
	.uleb128 Ltmp1719-Ltmp1718              ;   Call between Ltmp1718 and Ltmp1719
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1719-Lfunc_begin16         ; >> Call Site 19 <<
	.uleb128 Ltmp1720-Ltmp1719              ;   Call between Ltmp1719 and Ltmp1720
	.uleb128 Ltmp1721-Lfunc_begin16         ;     jumps to Ltmp1721
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1720-Lfunc_begin16         ; >> Call Site 20 <<
	.uleb128 Lfunc_end16-Ltmp1720           ;   Call between Ltmp1720 and Lfunc_end16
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
Ltmp2070:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2070
Lttbase16:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tsp_begin_session
lCPI23_0:
	.quad	0x408f400000000000              ; double 1000
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_tsp_begin_session:                     ; @tsp_begin_session
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #288
	stp	d11, d10, [sp, #160]            ; 16-byte Folded Spill
	stp	d9, d8, [sp, #176]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #192]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #208]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #224]            ; 16-byte Folded Spill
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
	adrp	x23, _gInstalled@PAGE
	ldrb	w8, [x23, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB23_28
; %bb.1:
Lloh1849:
	adrp	x25, _g_rl_ready@GOTPAGE
Lloh1850:
	ldr	x25, [x25, _g_rl_ready@GOTPAGEOFF]
	ldr	w8, [x25]
Lloh1851:
	adrp	x24, _g_inj_ready@GOTPAGE
Lloh1852:
	ldr	x24, [x24, _g_inj_ready@GOTPAGEOFF]
	ldr	w9, [x24]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB23_3
LBB23_2:
Lloh1853:
	adrp	x8, _gPassThrough@PAGE
Lloh1854:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	wzr, [x8]
	b	LBB23_28
LBB23_3:
	mov.16b	v10, v2
	mov	x19, x1
	mov.16b	v8, v1
	mov.16b	v9, v0
	mov	x20, x0
Lloh1855:
	adrp	x21, _gLock@PAGE
Lloh1856:
	add	x21, x21, _gLock@PAGEOFF
	mov	x0, x21
	bl	_pthread_mutex_lock
Lloh1857:
	adrp	x8, _gShared@PAGE
Lloh1858:
	add	x8, x8, _gShared@PAGEOFF
	ldr	w22, [x8, #160]
	ldr	w26, [x8]
	mov	x0, x21
	bl	_pthread_mutex_unlock
	cmp	w22, w20
	ccmp	w26, #0, #4, eq
	b.ne	LBB23_5
; %bb.4:
	tbz	w19, #0, LBB23_2
	b	LBB23_28
LBB23_5:
	adrp	x21, _gPendingDown@PAGE
	ldrb	w8, [x21, _gPendingDown@PAGEOFF]
	tbnz	w8, #0, LBB23_7
; %bb.6:
Lloh1859:
	adrp	x0, _gMachine@PAGE
Lloh1860:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_pending_down
	cbz	w0, LBB23_8
LBB23_7:
Lloh1861:
	adrp	x0, l__unnamed_cfstring_.1045@PAGE
Lloh1862:
	add	x0, x0, l__unnamed_cfstring_.1045@PAGEOFF
	bl	_tsp_release_pending
LBB23_8:
	bl	_tsp_drop_stale_button
	adrp	x22, _gButtonWin@PAGE
	ldr	x8, [x22, _gButtonWin@PAGEOFF]
	cbnz	x8, LBB23_11
; %bb.9:
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w8, [x8, _gEnabledPref@PAGEOFF]
	tbz	w8, #0, LBB23_11
; %bb.10:
	mov	w0, #1                          ; =0x1
	bl	_tsp_button_show
	tbz	w0, #0, LBB23_2
LBB23_11:
	adrp	x8, _gHaveGeometry@PAGE
	ldrb	w8, [x8, _gHaveGeometry@PAGEOFF]
	tbnz	w8, #0, LBB23_13
; %bb.12:
	bl	_tsp_refresh_geometry
LBB23_13:
	ldr	x8, [x22, _gButtonWin@PAGEOFF]
	cbz	x8, LBB23_15
; %bb.14:
	bl	_tsp_layout_button
LBB23_15:
Lloh1863:
	adrp	x22, _gMachine@PAGE
Lloh1864:
	add	x22, x22, _gMachine@PAGEOFF
	bl	_CACurrentMediaTime
	mov.16b	v11, v0
	adrp	x8, _gSimulated@PAGE
	strb	w19, [x8, _gSimulated@PAGEOFF]
	movi.2d	v0, #0000000000000000
	cbz	w19, LBB23_17
; %bb.16:
Lloh1865:
	adrp	x8, lCPI23_0@PAGE
Lloh1866:
	ldr	d0, [x8, lCPI23_0@PAGEOFF]
	fdiv	d0, d10, d0
	fadd	d0, d0, d11
LBB23_17:
Lloh1867:
	adrp	x8, _gSimulatedUntil@PAGE
	str	d0, [x8, _gSimulatedUntil@PAGEOFF]
Lloh1868:
	adrp	x8, _gSessionActive@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gSessionActive@PAGEOFF]
Lloh1869:
	adrp	x8, _gSpamFault@PAGE
	strb	wzr, [x8, _gSpamFault@PAGEOFF]
Lloh1870:
	adrp	x8, _gConsecutiveFailures@PAGE
	str	wzr, [x8, _gConsecutiveFailures@PAGEOFF]
	strb	wzr, [x21, _gPendingDown@PAGEOFF]
Lloh1871:
	adrp	x8, _gLastDownAt@PAGE
	str	xzr, [x8, _gLastDownAt@PAGEOFF]
Lloh1872:
	adrp	x8, _gLastRecord@PAGE
	ldr	x0, [x8, _gLastRecord@PAGEOFF]
	str	xzr, [x8, _gLastRecord@PAGEOFF]
	bl	_objc_release
	ldr	x8, [x22, #120]
	adrp	x9, _gSessionStartDowns@PAGE
	str	x8, [x9, _gSessionStartDowns@PAGEOFF]
	adrp	x26, _gButtonUx@PAGE
	ldr	d0, [x26, _gButtonUx@PAGEOFF]
	adrp	x27, _gButtonUy@PAGE
	ldr	d1, [x27, _gButtonUy@PAGEOFF]
	cmp	w19, #0
	fcsel	d8, d1, d8, ne
	fcsel	d9, d0, d9, ne
Lloh1873:
	adrp	x21, _gCfg@PAGE
Lloh1874:
	add	x21, x21, _gCfg@PAGEOFF
	mov	x0, x22
	mov.16b	v0, v11
	mov.16b	v1, v9
	mov.16b	v2, v8
	mov	x1, x21
	bl	_tsp_machine_begin
Lloh1875:
	adrp	x8, _gSessions@PAGE
	ldr	x9, [x8, _gSessions@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gSessions@PAGEOFF]
Lloh1876:
	adrp	x8, _gLastStartAt@PAGE
	str	d11, [x8, _gLastStartAt@PAGEOFF]
Lloh1877:
	adrp	x8, _gLastStopReason@PAGE
	ldr	x0, [x8, _gLastStopReason@PAGEOFF]
	str	xzr, [x8, _gLastStopReason@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gLastAction@PAGE
	ldr	x0, [x8, _gLastAction@PAGEOFF]
Lloh1878:
	adrp	x9, l__unnamed_cfstring_.1048@PAGE
Lloh1879:
	add	x9, x9, l__unnamed_cfstring_.1048@PAGEOFF
	str	x9, [x8, _gLastAction@PAGEOFF]
	bl	_objc_release
Lloh1880:
	adrp	x0, _gLock@PAGE
Lloh1881:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
	adrp	x8, _gShared@PAGE+8
	str	wzr, [x8, _gShared@PAGEOFF+8]
	cbz	w19, LBB23_19
; %bb.18:
	ldr	d0, [x26, _gButtonUx@PAGEOFF]
Lloh1882:
	adrp	x8, _gShared@PAGE+96
Lloh1883:
	add	x8, x8, _gShared@PAGEOFF+96
	ldr	d1, [x27, _gButtonUy@PAGEOFF]
	stp	d0, d1, [x8]
	stp	d0, d1, [x8, #16]
	stp	xzr, xzr, [x8, #32]
LBB23_19:
Lloh1884:
	adrp	x0, _gLock@PAGE
Lloh1885:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	bl	_tsp_apply_button_style
	adrp	x28, _gFastTimer@PAGE
	ldr	x8, [x28, _gFastTimer@PAGEOFF]
	cbnz	x8, LBB23_27
; %bb.20:
	ldrb	w8, [x23, _gInstalled@PAGEOFF]
	cbz	w8, LBB23_27
; %bb.21:
	ldr	w8, [x25]
	cbz	w8, LBB23_27
; %bb.22:
	ldr	w8, [x24]
	cbz	w8, LBB23_27
; %bb.23:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh1886:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh1887:
	ldr	x0, [x0, __dispatch_source_type_timer@GOTPAGEOFF]
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, x23
	bl	_dispatch_source_create
	mov	x22, x0
	mov	x0, x23
	bl	_objc_release
	cbz	x22, LBB23_25
; %bb.24:
	mov	x0, #0                          ; =0x0
	mov	x1, #0                          ; =0x0
	bl	_dispatch_time
	mov	x1, x0
	mov	x0, x22
	mov	w2, #33920                      ; =0x8480
	movk	w2, #30, lsl #16
	mov	w3, #37856                      ; =0x93e0
	movk	w3, #4, lsl #16
	bl	_dispatch_source_set_timer
Lloh1888:
	adrp	x0, ___block_literal_global.1056@PAGE
Lloh1889:
	add	x0, x0, ___block_literal_global.1056@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	mov	x1, x23
	bl	_jinsb_timer_handler
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_dispatch_resume
	mov	x0, x22
	bl	_objc_retain
	ldr	x0, [x28, _gFastTimer@PAGEOFF]
	str	x22, [x28, _gFastTimer@PAGEOFF]
	b	LBB23_26
LBB23_25:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh1890:
	adrp	x9, l__unnamed_cfstring_.1054@PAGE
Lloh1891:
	add	x9, x9, l__unnamed_cfstring_.1054@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
LBB23_26:
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
LBB23_27:
	ldp	q1, q0, [x21, #16]
	stp	q0, q1, [sp, #112]              ; 32-byte Folded Spill
	ldr	d10, [x21, #48]
	ldr	d11, [x21]
	ldr	w0, [x21, #80]
	bl	_tsp_shape_name
	ldr	d0, [x26, _gButtonUx@PAGEOFF]
	ldr	d1, [x27, _gButtonUy@PAGEOFF]
	stp	d0, d1, [sp, #88]
	str	x0, [sp, #80]
	stp	d10, d11, [sp, #64]
	ldp	q1, q0, [sp, #112]              ; 32-byte Folded Reload
	stp	q0, q1, [sp, #32]
	stp	d9, d8, [sp, #16]
Lloh1892:
	adrp	x0, l__unnamed_cfstring_.1051@PAGE
Lloh1893:
	add	x0, x0, l__unnamed_cfstring_.1051@PAGEOFF
	stp	x20, x19, [sp]
	bl	_rl_log
LBB23_28:
	ldp	x29, x30, [sp, #272]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #256]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #240]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #224]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #208]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #192]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #176]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #160]            ; 16-byte Folded Reload
	add	sp, sp, #288
	retab
	.loh AdrpLdrGot	Lloh1851, Lloh1852
	.loh AdrpLdrGot	Lloh1849, Lloh1850
	.loh AdrpAdd	Lloh1853, Lloh1854
	.loh AdrpAdd	Lloh1857, Lloh1858
	.loh AdrpAdd	Lloh1855, Lloh1856
	.loh AdrpAdd	Lloh1859, Lloh1860
	.loh AdrpAdd	Lloh1861, Lloh1862
	.loh AdrpAdd	Lloh1863, Lloh1864
	.loh AdrpLdr	Lloh1865, Lloh1866
	.loh AdrpAdd	Lloh1880, Lloh1881
	.loh AdrpAdd	Lloh1878, Lloh1879
	.loh AdrpAdrp	Lloh1876, Lloh1877
	.loh AdrpAdrp	Lloh1875, Lloh1876
	.loh AdrpAdd	Lloh1873, Lloh1874
	.loh AdrpAdrp	Lloh1871, Lloh1872
	.loh AdrpAdrp	Lloh1870, Lloh1871
	.loh AdrpAdrp	Lloh1869, Lloh1870
	.loh AdrpAdrp	Lloh1868, Lloh1869
	.loh AdrpAdrp	Lloh1867, Lloh1868
	.loh AdrpAdd	Lloh1882, Lloh1883
	.loh AdrpAdd	Lloh1884, Lloh1885
	.loh AdrpLdrGot	Lloh1886, Lloh1887
	.loh AdrpAdd	Lloh1888, Lloh1889
	.loh AdrpAdd	Lloh1890, Lloh1891
	.loh AdrpAdd	Lloh1892, Lloh1893
	.cfi_endproc
                                        ; -- End function
	.globl	_tapspam_cancel                 ; -- Begin function tapspam_cancel
	.p2align	2
_tapspam_cancel:                        ; @tapspam_cancel
Lfunc_begin17:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception17
; %bb.0:
	pacibsp
	sub	sp, sp, #128
	stp	x28, x27, [sp, #32]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #48]             ; 16-byte Folded Spill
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
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB24_3
; %bb.1:
Lloh1894:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1895:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1896:
	ldr	w8, [x8]
Lloh1897:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1898:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1899:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB24_5
; %bb.2:
Lloh1900:
	adrp	x0, l__unnamed_cfstring_.596@PAGE
Lloh1901:
	add	x0, x0, l__unnamed_cfstring_.596@PAGEOFF
	b	LBB24_4
LBB24_3:
Lloh1902:
	adrp	x0, l__unnamed_cfstring_.588@PAGE
Lloh1903:
	add	x0, x0, l__unnamed_cfstring_.588@PAGEOFF
LBB24_4:
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	LBB24_30
LBB24_5:
	adrp	x8, _gSessionActive@PAGE
	ldrb	w8, [x8, _gSessionActive@PAGEOFF]
	mov	w20, #1                         ; =0x1
	tbnz	w8, #0, LBB24_10
; %bb.6:
	adrp	x8, _gSimulated@PAGE
	ldrb	w8, [x8, _gSimulated@PAGEOFF]
	tbnz	w8, #0, LBB24_10
; %bb.7:
	adrp	x8, _gPendingDown@PAGE
	ldrb	w8, [x8, _gPendingDown@PAGEOFF]
	tbnz	w8, #0, LBB24_10
; %bb.8:
Ltmp1722:
Lloh1904:
	adrp	x0, _gMachine@PAGE
Lloh1905:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_holding
Ltmp1723:
; %bb.9:
	cmp	w0, #0
	cset	w20, ne
LBB24_10:
Ltmp1724:
Lloh1906:
	adrp	x0, l__unnamed_cfstring_.740@PAGE
Lloh1907:
	add	x0, x0, l__unnamed_cfstring_.740@PAGEOFF
	bl	_tsp_abort_session
Ltmp1725:
; %bb.11:
Ltmp1727:
	mov	x0, #0                          ; =0x0
	bl	_touchinject_cancel_all
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1728:
; %bb.12:
	mov	x19, x0
Lloh1908:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh1909:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Ltmp1730:
Lloh1910:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh1911:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1731:
; %bb.13:
	mov	x22, x0
Lloh1912:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh1913:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
Ltmp1732:
	bl	_objc_msgSend
Ltmp1733:
; %bb.14:
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
	adrp	x8, _gLastAction@PAGE
	ldr	x0, [x8, _gLastAction@PAGEOFF]
Lloh1914:
	adrp	x9, l__unnamed_cfstring_.743@PAGE
Lloh1915:
	add	x9, x9, l__unnamed_cfstring_.743@PAGEOFF
	str	x9, [x8, _gLastAction@PAGEOFF]
	bl	_objc_release
Ltmp1734:
Lloh1916:
	adrp	x2, l__unnamed_cfstring_.749@PAGE
Lloh1917:
	add	x2, x2, l__unnamed_cfstring_.749@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1735:
; %bb.15:
	mov	x22, x0
Lloh1918:
	adrp	x8, l__unnamed_nsconstantintegernumber_.306@PAGE
Lloh1919:
	add	x8, x8, l__unnamed_nsconstantintegernumber_.306@PAGEOFF
	cmp	x0, #0
	csel	x8, x8, x0, eq
Ltmp1736:
	stp	x23, x8, [sp, #8]
	str	x20, [sp]
Lloh1920:
	adrp	x0, l__unnamed_cfstring_.746@PAGE
Lloh1921:
	add	x0, x0, l__unnamed_cfstring_.746@PAGEOFF
	bl	_rl_log
Ltmp1737:
; %bb.16:
	mov	x0, x22
	bl	_objc_release
Ltmp1739:
	bl	_tapspam_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1740:
; %bb.17:
	mov	x24, x0
Lloh1922:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.675@PAGE
Lloh1923:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.675@PAGEOFF]
Ltmp1741:
	bl	_objc_msgSend
Ltmp1742:
; %bb.18:
	mov	x22, x0
	mov	x0, x24
	bl	_objc_release
Lloh1924:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh1925:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp1743:
Lloh1926:
	adrp	x2, l__unnamed_cfstring_.743@PAGE
Lloh1927:
	add	x2, x2, l__unnamed_cfstring_.743@PAGEOFF
Lloh1928:
	adrp	x3, l__unnamed_cfstring_.664@PAGE
Lloh1929:
	add	x3, x3, l__unnamed_cfstring_.664@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
Ltmp1744:
; %bb.19:
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh1930:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh1931:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
Ltmp1745:
	mov	x1, x25
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1746:
; %bb.20:
Ltmp1747:
	mov	x26, x0
Lloh1932:
	adrp	x3, l__unnamed_cfstring_.752@PAGE
Lloh1933:
	add	x3, x3, l__unnamed_cfstring_.752@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	mov	x2, x26
	bl	_objc_msgSend
Ltmp1748:
; %bb.21:
	mov	x0, x26
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp1749:
	mov	x1, x25
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1750:
; %bb.22:
Ltmp1751:
	mov	x26, x0
Lloh1934:
	adrp	x3, l__unnamed_cfstring_.755@PAGE
Lloh1935:
	add	x3, x3, l__unnamed_cfstring_.755@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	mov	x2, x26
	bl	_objc_msgSend
Ltmp1752:
; %bb.23:
	mov	x0, x26
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	orn	w8, w23, w20
Ltmp1753:
	and	w2, w8, #0x1
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1754:
; %bb.24:
Ltmp1755:
	mov	x20, x0
Lloh1936:
	adrp	x3, l__unnamed_cfstring_.34@PAGE
Lloh1937:
	add	x3, x3, l__unnamed_cfstring_.34@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	mov	x2, x20
	bl	_objc_msgSend
Ltmp1756:
; %bb.25:
	mov	x0, x20
	bl	_objc_release
	tbnz	w23, #0, LBB24_29
; %bb.26:
Ltmp1757:
Lloh1938:
	adrp	x2, l__unnamed_cfstring_.524@PAGE
Lloh1939:
	add	x2, x2, l__unnamed_cfstring_.524@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1758:
; %bb.27:
	mov	x20, x0
Lloh1940:
	adrp	x8, l__unnamed_cfstring_.758@PAGE
Lloh1941:
	add	x8, x8, l__unnamed_cfstring_.758@PAGEOFF
	cmp	x0, #0
	csel	x2, x8, x0, eq
Ltmp1759:
Lloh1942:
	adrp	x3, l__unnamed_cfstring_.524@PAGE
Lloh1943:
	add	x3, x3, l__unnamed_cfstring_.524@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
Ltmp1760:
; %bb.28:
	mov	x0, x20
	bl	_objc_release
LBB24_29:
	mov	x0, x19
	bl	_objc_release
LBB24_30:
	mov	x0, x22
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #128
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2071
	brk	#0xc471
Ltmp2071:
	b	_objc_autoreleaseReturnValue
LBB24_31:
Ltmp1729:
	b	LBB24_35
LBB24_32:
Ltmp1726:
	b	LBB24_35
LBB24_33:
Ltmp1738:
	b	LBB24_35
LBB24_34:
Ltmp1761:
LBB24_35:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB24_40
; %bb.36:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1944:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh1945:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh1946:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.593@PAGE
Lloh1947:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.593@PAGEOFF]
Ltmp1762:
	str	x19, [sp]
Lloh1948:
	adrp	x2, l__unnamed_cfstring_.761@PAGE
Lloh1949:
	add	x2, x2, l__unnamed_cfstring_.761@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1763:
; %bb.37:
	mov	x20, x0
	bl	_objc_retain
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
	str	x20, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
Ltmp1764:
	mov	x0, x20
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1765:
; %bb.38:
	mov	x22, x0
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB24_30
LBB24_39:
Ltmp1766:
	mov	x19, x0
	bl	_objc_end_catch
LBB24_40:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1897, Lloh1898, Lloh1899
	.loh AdrpLdrGotLdr	Lloh1894, Lloh1895, Lloh1896
	.loh AdrpAdd	Lloh1900, Lloh1901
	.loh AdrpAdd	Lloh1902, Lloh1903
	.loh AdrpAdd	Lloh1904, Lloh1905
	.loh AdrpAdd	Lloh1906, Lloh1907
	.loh AdrpAdd	Lloh1910, Lloh1911
	.loh AdrpLdr	Lloh1908, Lloh1909
	.loh AdrpLdr	Lloh1912, Lloh1913
	.loh AdrpAdd	Lloh1916, Lloh1917
	.loh AdrpAdd	Lloh1914, Lloh1915
	.loh AdrpAdd	Lloh1920, Lloh1921
	.loh AdrpAdd	Lloh1918, Lloh1919
	.loh AdrpLdr	Lloh1922, Lloh1923
	.loh AdrpAdd	Lloh1928, Lloh1929
	.loh AdrpAdd	Lloh1926, Lloh1927
	.loh AdrpLdr	Lloh1924, Lloh1925
	.loh AdrpLdr	Lloh1930, Lloh1931
	.loh AdrpAdd	Lloh1932, Lloh1933
	.loh AdrpAdd	Lloh1934, Lloh1935
	.loh AdrpAdd	Lloh1936, Lloh1937
	.loh AdrpAdd	Lloh1938, Lloh1939
	.loh AdrpAdd	Lloh1942, Lloh1943
	.loh AdrpAdd	Lloh1940, Lloh1941
	.loh AdrpAdd	Lloh1948, Lloh1949
	.loh AdrpLdr	Lloh1946, Lloh1947
	.loh AdrpAdrp	Lloh1944, Lloh1946
	.loh AdrpLdr	Lloh1944, Lloh1945
Lfunc_end17:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table24:
Lexception17:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase17-Lttbaseref17
Lttbaseref17:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end17-Lcst_begin17
Lcst_begin17:
	.uleb128 Lfunc_begin17-Lfunc_begin17    ; >> Call Site 1 <<
	.uleb128 Ltmp1722-Lfunc_begin17         ;   Call between Lfunc_begin17 and Ltmp1722
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1722-Lfunc_begin17         ; >> Call Site 2 <<
	.uleb128 Ltmp1725-Ltmp1722              ;   Call between Ltmp1722 and Ltmp1725
	.uleb128 Ltmp1726-Lfunc_begin17         ;     jumps to Ltmp1726
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1727-Lfunc_begin17         ; >> Call Site 3 <<
	.uleb128 Ltmp1728-Ltmp1727              ;   Call between Ltmp1727 and Ltmp1728
	.uleb128 Ltmp1729-Lfunc_begin17         ;     jumps to Ltmp1729
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1730-Lfunc_begin17         ; >> Call Site 4 <<
	.uleb128 Ltmp1733-Ltmp1730              ;   Call between Ltmp1730 and Ltmp1733
	.uleb128 Ltmp1738-Lfunc_begin17         ;     jumps to Ltmp1738
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1733-Lfunc_begin17         ; >> Call Site 5 <<
	.uleb128 Ltmp1734-Ltmp1733              ;   Call between Ltmp1733 and Ltmp1734
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1734-Lfunc_begin17         ; >> Call Site 6 <<
	.uleb128 Ltmp1737-Ltmp1734              ;   Call between Ltmp1734 and Ltmp1737
	.uleb128 Ltmp1738-Lfunc_begin17         ;     jumps to Ltmp1738
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1737-Lfunc_begin17         ; >> Call Site 7 <<
	.uleb128 Ltmp1739-Ltmp1737              ;   Call between Ltmp1737 and Ltmp1739
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1739-Lfunc_begin17         ; >> Call Site 8 <<
	.uleb128 Ltmp1742-Ltmp1739              ;   Call between Ltmp1739 and Ltmp1742
	.uleb128 Ltmp1761-Lfunc_begin17         ;     jumps to Ltmp1761
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1742-Lfunc_begin17         ; >> Call Site 9 <<
	.uleb128 Ltmp1743-Ltmp1742              ;   Call between Ltmp1742 and Ltmp1743
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1743-Lfunc_begin17         ; >> Call Site 10 <<
	.uleb128 Ltmp1748-Ltmp1743              ;   Call between Ltmp1743 and Ltmp1748
	.uleb128 Ltmp1761-Lfunc_begin17         ;     jumps to Ltmp1761
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1748-Lfunc_begin17         ; >> Call Site 11 <<
	.uleb128 Ltmp1749-Ltmp1748              ;   Call between Ltmp1748 and Ltmp1749
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1749-Lfunc_begin17         ; >> Call Site 12 <<
	.uleb128 Ltmp1752-Ltmp1749              ;   Call between Ltmp1749 and Ltmp1752
	.uleb128 Ltmp1761-Lfunc_begin17         ;     jumps to Ltmp1761
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1752-Lfunc_begin17         ; >> Call Site 13 <<
	.uleb128 Ltmp1753-Ltmp1752              ;   Call between Ltmp1752 and Ltmp1753
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1753-Lfunc_begin17         ; >> Call Site 14 <<
	.uleb128 Ltmp1756-Ltmp1753              ;   Call between Ltmp1753 and Ltmp1756
	.uleb128 Ltmp1761-Lfunc_begin17         ;     jumps to Ltmp1761
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1756-Lfunc_begin17         ; >> Call Site 15 <<
	.uleb128 Ltmp1757-Ltmp1756              ;   Call between Ltmp1756 and Ltmp1757
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1757-Lfunc_begin17         ; >> Call Site 16 <<
	.uleb128 Ltmp1760-Ltmp1757              ;   Call between Ltmp1757 and Ltmp1760
	.uleb128 Ltmp1761-Lfunc_begin17         ;     jumps to Ltmp1761
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1760-Lfunc_begin17         ; >> Call Site 17 <<
	.uleb128 Ltmp1762-Ltmp1760              ;   Call between Ltmp1760 and Ltmp1762
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1762-Lfunc_begin17         ; >> Call Site 18 <<
	.uleb128 Ltmp1763-Ltmp1762              ;   Call between Ltmp1762 and Ltmp1763
	.uleb128 Ltmp1766-Lfunc_begin17         ;     jumps to Ltmp1766
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1763-Lfunc_begin17         ; >> Call Site 19 <<
	.uleb128 Ltmp1764-Ltmp1763              ;   Call between Ltmp1763 and Ltmp1764
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1764-Lfunc_begin17         ; >> Call Site 20 <<
	.uleb128 Ltmp1765-Ltmp1764              ;   Call between Ltmp1764 and Ltmp1765
	.uleb128 Ltmp1766-Lfunc_begin17         ;     jumps to Ltmp1766
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1765-Lfunc_begin17         ; >> Call Site 21 <<
	.uleb128 Lfunc_end17-Ltmp1765           ;   Call between Ltmp1765 and Lfunc_end17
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
Ltmp2072:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2072
Lttbase17:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tapspam_ctor
lCPI25_0:
	.quad	0x40bc200000000000              ; double 7200
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_tapspam_ctor:                          ; @tapspam_ctor
Lfunc_begin18:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception18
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
Lloh1950:
	adrp	x8, _gInstalled@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gInstalled@PAGEOFF]
Lloh1951:
	adrp	x8, _gButtonWin@PAGE
Lloh1952:
	ldr	x8, [x8, _gButtonWin@PAGEOFF]
Lloh1953:
	adrp	x9, _gButtonView@PAGE
Lloh1954:
	ldr	x9, [x9, _gButtonView@PAGEOFF]
Lloh1955:
	adrp	x10, _gButtonLabel@PAGE
Lloh1956:
	ldr	x10, [x10, _gButtonLabel@PAGEOFF]
	cmp	x8, #0
	ccmp	x9, #0, #0, eq
	ccmp	x10, #0, #0, eq
	adrp	x21, _gLastError@PAGE
	b.eq	LBB25_2
; %bb.1:
Ltmp1767:
	bl	_tsp_button_retire
Ltmp1768:
LBB25_2:
	adrp	x19, _gFastTimer@PAGE
	ldr	x0, [x19, _gFastTimer@PAGEOFF]
	cbz	x0, LBB25_4
; %bb.3:
	bl	_dispatch_source_cancel
	ldr	x0, [x19, _gFastTimer@PAGEOFF]
	str	xzr, [x19, _gFastTimer@PAGEOFF]
	bl	_objc_release
LBB25_4:
	adrp	x19, _gIdleTimer@PAGE
	ldr	x0, [x19, _gIdleTimer@PAGEOFF]
	cbz	x0, LBB25_6
; %bb.5:
	bl	_dispatch_source_cancel
	ldr	x0, [x19, _gIdleTimer@PAGEOFF]
	str	xzr, [x19, _gIdleTimer@PAGEOFF]
	bl	_objc_release
LBB25_6:
Lloh1957:
	adrp	x8, _gEnabledPref@PAGE
	strb	wzr, [x8, _gEnabledPref@PAGEOFF]
Lloh1958:
	adrp	x8, _gButtonShown@PAGE
	strb	wzr, [x8, _gButtonShown@PAGEOFF]
Lloh1959:
	adrp	x8, _gHasSavedPos@PAGE
	strb	wzr, [x8, _gHasSavedPos@PAGEOFF]
Lloh1960:
	adrp	x8, _gNatW@PAGE
	mov	x9, #35184372088832             ; =0x200000000000
	movk	x9, #16505, lsl #48
	str	x9, [x8, _gNatW@PAGEOFF]
Lloh1961:
	adrp	x8, _gNatH@PAGE
	mov	x9, #87960930222080             ; =0x500000000000
	movk	x9, #16523, lsl #48
	str	x9, [x8, _gNatH@PAGEOFF]
Lloh1962:
	adrp	x8, _gRotation@PAGE
	str	wzr, [x8, _gRotation@PAGEOFF]
Lloh1963:
	adrp	x8, _gHaveGeometry@PAGE
	strb	wzr, [x8, _gHaveGeometry@PAGEOFF]
Lloh1964:
	adrp	x8, _gLastGeomPoll@PAGE
	str	xzr, [x8, _gLastGeomPoll@PAGEOFF]
Lloh1965:
	adrp	x8, _gOrientNotifStarted@PAGE
	strb	wzr, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh1966:
	adrp	x8, _gHaveRotation@PAGE
	strb	wzr, [x8, _gHaveRotation@PAGEOFF]
Lloh1967:
	adrp	x8, _gDetectedRotation@PAGE
	str	wzr, [x8, _gDetectedRotation@PAGEOFF]
Lloh1968:
	adrp	x8, _gRotationSource@PAGE
	ldr	x0, [x8, _gRotationSource@PAGEOFF]
Lloh1969:
	adrp	x9, l__unnamed_cfstring_.12@PAGE
Lloh1970:
	add	x9, x9, l__unnamed_cfstring_.12@PAGEOFF
	str	x9, [x8, _gRotationSource@PAGEOFF]
	bl	_objc_release
Lloh1971:
	adrp	x8, _gRotRawFBS@PAGE
	str	wzr, [x8, _gRotRawFBS@PAGEOFF]
Lloh1972:
	adrp	x8, _gRotRawActive@PAGE
	str	wzr, [x8, _gRotRawActive@PAGEOFF]
Lloh1973:
	adrp	x8, _gRotRawScene@PAGE
	str	wzr, [x8, _gRotRawScene@PAGEOFF]
Lloh1974:
	adrp	x8, _gRotRawUI@PAGE
	str	wzr, [x8, _gRotRawUI@PAGEOFF]
Lloh1975:
	adrp	x8, _gRotRawDevice@PAGE
	str	wzr, [x8, _gRotRawDevice@PAGEOFF]
Lloh1976:
	adrp	x8, _gWindowModeKnown@PAGE
	strb	wzr, [x8, _gWindowModeKnown@PAGEOFF]
Lloh1977:
	adrp	x8, _gWindowMode@PAGE
	str	wzr, [x8, _gWindowMode@PAGEOFF]
Lloh1978:
	adrp	x8, _gSessionActive@PAGE
	strb	wzr, [x8, _gSessionActive@PAGEOFF]
Lloh1979:
	adrp	x8, _gSimulated@PAGE
	strb	wzr, [x8, _gSimulated@PAGEOFF]
Lloh1980:
	adrp	x8, _gSimulatedUntil@PAGE
	str	xzr, [x8, _gSimulatedUntil@PAGEOFF]
Lloh1981:
	adrp	x8, _gSpamFault@PAGE
	strb	wzr, [x8, _gSpamFault@PAGEOFF]
Lloh1982:
	adrp	x8, _gPendingDown@PAGE
	strb	wzr, [x8, _gPendingDown@PAGEOFF]
Lloh1983:
	adrp	x8, _gPendingDownAt@PAGE
	str	xzr, [x8, _gPendingDownAt@PAGEOFF]
Lloh1984:
	adrp	x8, _gPendingUy@PAGE
	str	xzr, [x8, _gPendingUy@PAGEOFF]
Lloh1985:
	adrp	x8, _gPendingUx@PAGE
	str	xzr, [x8, _gPendingUx@PAGEOFF]
Lloh1986:
	adrp	x8, _gLastDownAt@PAGE
	str	xzr, [x8, _gLastDownAt@PAGEOFF]
Lloh1987:
	adrp	x8, _gConsecutiveFailures@PAGE
	str	wzr, [x8, _gConsecutiveFailures@PAGEOFF]
Lloh1988:
	adrp	x8, _gSessionStartDowns@PAGE
	str	xzr, [x8, _gSessionStartDowns@PAGEOFF]
Lloh1989:
	adrp	x8, _gResidualReleases@PAGE
	str	xzr, [x8, _gResidualReleases@PAGEOFF]
Lloh1990:
	adrp	x8, _gUpFails@PAGE
	str	xzr, [x8, _gUpFails@PAGEOFF]
Lloh1991:
	adrp	x8, _gCancels@PAGE
	str	xzr, [x8, _gCancels@PAGEOFF]
Lloh1992:
	adrp	x8, _gShortPresses@PAGE
	str	xzr, [x8, _gShortPresses@PAGEOFF]
Lloh1993:
	adrp	x8, _gDrags@PAGE
	str	xzr, [x8, _gDrags@PAGEOFF]
Lloh1994:
	adrp	x8, _gLongPressStarts@PAGE
	str	xzr, [x8, _gLongPressStarts@PAGEOFF]
Lloh1995:
	adrp	x8, _gSessions@PAGE
	str	xzr, [x8, _gSessions@PAGEOFF]
Lloh1996:
	adrp	x8, _gFailures@PAGE
	str	xzr, [x8, _gFailures@PAGEOFF]
Lloh1997:
	adrp	x8, _gTaps@PAGE
	str	xzr, [x8, _gTaps@PAGEOFF]
Lloh1998:
	adrp	x8, _gUps@PAGE
	str	xzr, [x8, _gUps@PAGEOFF]
Lloh1999:
	adrp	x8, _gDowns@PAGE
	str	xzr, [x8, _gDowns@PAGEOFF]
Lloh2000:
	adrp	x8, _gIntervalSampleCount@PAGE
	str	wzr, [x8, _gIntervalSampleCount@PAGEOFF]
Lloh2001:
	adrp	x8, _gHoldSampleCount@PAGE
	str	wzr, [x8, _gHoldSampleCount@PAGEOFF]
Lloh2002:
	adrp	x8, _gPointSampleCount@PAGE
	str	wzr, [x8, _gPointSampleCount@PAGEOFF]
Lloh2003:
	adrp	x8, _gLastPoints@PAGE
	ldr	x0, [x8, _gLastPoints@PAGEOFF]
	str	xzr, [x8, _gLastPoints@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gLastRecord@PAGE
	ldr	x0, [x8, _gLastRecord@PAGEOFF]
	str	xzr, [x8, _gLastRecord@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gLastPoint@PAGE
	ldr	x0, [x8, _gLastPoint@PAGEOFF]
	str	xzr, [x8, _gLastPoint@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gPointSeq@PAGE
	str	xzr, [x8, _gPointSeq@PAGEOFF]
	ldr	x0, [x21, _gLastError@PAGEOFF]
	str	xzr, [x21, _gLastError@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gLastAction@PAGE
	ldr	x0, [x8, _gLastAction@PAGEOFF]
	str	xzr, [x8, _gLastAction@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gLastStopReason@PAGE
	ldr	x0, [x8, _gLastStopReason@PAGEOFF]
	str	xzr, [x8, _gLastStopReason@PAGEOFF]
	bl	_objc_release
Lloh2004:
	adrp	x8, _gLastStartAt@PAGE
	str	xzr, [x8, _gLastStartAt@PAGEOFF]
Lloh2005:
	adrp	x8, _gLastStopAt@PAGE
	str	xzr, [x8, _gLastStopAt@PAGEOFF]
Lloh2006:
	adrp	x8, _gInitCleanup@PAGE
	ldr	x0, [x8, _gInitCleanup@PAGEOFF]
	str	xzr, [x8, _gInitCleanup@PAGEOFF]
	bl	_objc_release
Lloh2007:
	adrp	x8, _gButtonNatY@PAGE
	str	xzr, [x8, _gButtonNatY@PAGEOFF]
Lloh2008:
	adrp	x8, _gButtonNatX@PAGE
	str	xzr, [x8, _gButtonNatX@PAGEOFF]
Lloh2009:
	adrp	x8, _gButtonUy@PAGE
	str	xzr, [x8, _gButtonUy@PAGEOFF]
Lloh2010:
	adrp	x8, _gButtonUx@PAGE
	str	xzr, [x8, _gButtonUx@PAGEOFF]
Ltmp1769:
Lloh2011:
	adrp	x0, _gCfg@PAGE
Lloh2012:
	add	x0, x0, _gCfg@PAGEOFF
	bl	_tsp_config_defaults
Ltmp1770:
; %bb.7:
Ltmp1771:
Lloh2013:
	adrp	x0, _gMachine@PAGE
Lloh2014:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_reset
Ltmp1772:
; %bb.8:
Lloh2015:
	adrp	x8, _gPassThrough@PAGE
Lloh2016:
	add	x8, x8, _gPassThrough@PAGEOFF
Lloh2017:
	adrp	x9, _gTSShapeAtomic@PAGE
Lloh2018:
	add	x9, x9, _gTSShapeAtomic@PAGEOFF
	stlr	wzr, [x8]
	stlr	wzr, [x9]
Lloh2019:
	adrp	x8, lCPI25_0@PAGE
Lloh2020:
	ldr	d0, [x8, lCPI25_0@PAGEOFF]
	fcvtas	x8, d0
Lloh2021:
	adrp	x9, _gTSSizeMilliPt@PAGE
Lloh2022:
	add	x9, x9, _gTSSizeMilliPt@PAGEOFF
	stlr	w8, [x9]
Lloh2023:
	adrp	x8, _gDragLayoutPending@PAGE
Lloh2024:
	add	x8, x8, _gDragLayoutPending@PAGEOFF
	stlr	wzr, [x8]
Ltmp1773:
Lloh2025:
	adrp	x0, _gLock@PAGE
Lloh2026:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1774:
; %bb.9:
Lloh2027:
	adrp	x8, _gShared@PAGE
Lloh2028:
	add	x8, x8, _gShared@PAGEOFF
	str	xzr, [x8, #160]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x8, #128]
	stp	q0, q0, [x8, #96]
	stp	q0, q0, [x8, #64]
	stp	q0, q0, [x8, #32]
	stp	q0, q0, [x8]
Ltmp1775:
Lloh2029:
	adrp	x0, _gLock@PAGE
Lloh2030:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1776:
; %bb.10:
Lloh2031:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh2032:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh2033:
	ldr	d0, [x8]
	fmov	d1, #15.00000000
	fadd	d0, d0, d1
Lloh2034:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh2035:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh2036:
	ldr	w8, [x8]
Ltmp1777:
	mov	x9, #4634766966517661696        ; =0x4052000000000000
	stp	x9, x8, [sp, #8]
	str	d0, [sp]
Lloh2037:
	adrp	x0, l__unnamed_cfstring_.764@PAGE
Lloh2038:
	add	x0, x0, l__unnamed_cfstring_.764@PAGEOFF
	bl	_rl_log
Ltmp1778:
; %bb.11:
Ltmp1779:
Lloh2039:
	adrp	x0, l_.str.765@PAGE
Lloh2040:
	add	x0, x0, l_.str.765@PAGEOFF
Lloh2041:
	adrp	x1, ___block_literal_global@PAGE
Lloh2042:
	add	x1, x1, ___block_literal_global@PAGEOFF
	bl	_rl_pref_changed
Ltmp1780:
; %bb.12:
Ltmp1781:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1782:
; %bb.13:
Ltmp1783:
	mov	x19, x0
Lloh2043:
	adrp	x0, ___block_literal_global.768@PAGE
Lloh2044:
	add	x0, x0, ___block_literal_global.768@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1784:
; %bb.14:
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	_dispatch_async
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2073
	brk	#0xc471
Ltmp2073:
	b	_objc_release
LBB25_15:
Ltmp1785:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB25_20
; %bb.16:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2045:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh2046:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh2047:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.593@PAGE
Lloh2048:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.593@PAGEOFF]
Ltmp1786:
	str	x19, [sp]
Lloh2049:
	adrp	x2, l__unnamed_cfstring_.794@PAGE
Lloh2050:
	add	x2, x2, l__unnamed_cfstring_.794@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1787:
; %bb.17:
	ldr	x8, [x21, _gLastError@PAGEOFF]
	str	x0, [x21, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp1788:
	str	x19, [sp]
Lloh2051:
	adrp	x0, l__unnamed_cfstring_.797@PAGE
Lloh2052:
	add	x0, x0, l__unnamed_cfstring_.797@PAGEOFF
	bl	_rl_log
Ltmp1789:
; %bb.18:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2074
	brk	#0xc471
Ltmp2074:
	b	_objc_end_catch
LBB25_19:
Ltmp1790:
	mov	x19, x0
	bl	_objc_end_catch
LBB25_20:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1955, Lloh1956
	.loh AdrpLdr	Lloh1953, Lloh1954
	.loh AdrpLdr	Lloh1951, Lloh1952
	.loh AdrpAdrp	Lloh1950, Lloh1951
	.loh AdrpAdd	Lloh2011, Lloh2012
	.loh AdrpAdrp	Lloh2009, Lloh2010
	.loh AdrpAdrp	Lloh2008, Lloh2009
	.loh AdrpAdrp	Lloh2007, Lloh2008
	.loh AdrpAdrp	Lloh2005, Lloh2006
	.loh AdrpAdrp	Lloh2004, Lloh2005
	.loh AdrpAdrp	Lloh2002, Lloh2003
	.loh AdrpAdrp	Lloh2001, Lloh2002
	.loh AdrpAdrp	Lloh2000, Lloh2001
	.loh AdrpAdrp	Lloh1999, Lloh2000
	.loh AdrpAdrp	Lloh1998, Lloh1999
	.loh AdrpAdrp	Lloh1997, Lloh1998
	.loh AdrpAdrp	Lloh1996, Lloh1997
	.loh AdrpAdrp	Lloh1995, Lloh1996
	.loh AdrpAdrp	Lloh1994, Lloh1995
	.loh AdrpAdrp	Lloh1993, Lloh1994
	.loh AdrpAdrp	Lloh1992, Lloh1993
	.loh AdrpAdrp	Lloh1991, Lloh1992
	.loh AdrpAdrp	Lloh1990, Lloh1991
	.loh AdrpAdrp	Lloh1989, Lloh1990
	.loh AdrpAdrp	Lloh1988, Lloh1989
	.loh AdrpAdrp	Lloh1987, Lloh1988
	.loh AdrpAdrp	Lloh1986, Lloh1987
	.loh AdrpAdrp	Lloh1985, Lloh1986
	.loh AdrpAdrp	Lloh1984, Lloh1985
	.loh AdrpAdrp	Lloh1983, Lloh1984
	.loh AdrpAdrp	Lloh1982, Lloh1983
	.loh AdrpAdrp	Lloh1981, Lloh1982
	.loh AdrpAdrp	Lloh1980, Lloh1981
	.loh AdrpAdrp	Lloh1979, Lloh1980
	.loh AdrpAdrp	Lloh1978, Lloh1979
	.loh AdrpAdrp	Lloh1977, Lloh1978
	.loh AdrpAdrp	Lloh1976, Lloh1977
	.loh AdrpAdrp	Lloh1975, Lloh1976
	.loh AdrpAdrp	Lloh1974, Lloh1975
	.loh AdrpAdrp	Lloh1973, Lloh1974
	.loh AdrpAdrp	Lloh1972, Lloh1973
	.loh AdrpAdrp	Lloh1971, Lloh1972
	.loh AdrpAdd	Lloh1969, Lloh1970
	.loh AdrpAdrp	Lloh1967, Lloh1968
	.loh AdrpAdrp	Lloh1966, Lloh1967
	.loh AdrpAdrp	Lloh1965, Lloh1966
	.loh AdrpAdrp	Lloh1964, Lloh1965
	.loh AdrpAdrp	Lloh1963, Lloh1964
	.loh AdrpAdrp	Lloh1962, Lloh1963
	.loh AdrpAdrp	Lloh1961, Lloh1962
	.loh AdrpAdrp	Lloh1960, Lloh1961
	.loh AdrpAdrp	Lloh1959, Lloh1960
	.loh AdrpAdrp	Lloh1958, Lloh1959
	.loh AdrpAdrp	Lloh1957, Lloh1958
	.loh AdrpAdd	Lloh2013, Lloh2014
	.loh AdrpAdd	Lloh2025, Lloh2026
	.loh AdrpAdd	Lloh2023, Lloh2024
	.loh AdrpAdd	Lloh2021, Lloh2022
	.loh AdrpLdr	Lloh2019, Lloh2020
	.loh AdrpAdd	Lloh2017, Lloh2018
	.loh AdrpAdd	Lloh2015, Lloh2016
	.loh AdrpAdd	Lloh2029, Lloh2030
	.loh AdrpAdd	Lloh2027, Lloh2028
	.loh AdrpAdd	Lloh2037, Lloh2038
	.loh AdrpLdrGotLdr	Lloh2034, Lloh2035, Lloh2036
	.loh AdrpLdrGotLdr	Lloh2031, Lloh2032, Lloh2033
	.loh AdrpAdd	Lloh2041, Lloh2042
	.loh AdrpAdd	Lloh2039, Lloh2040
	.loh AdrpAdd	Lloh2043, Lloh2044
	.loh AdrpAdd	Lloh2049, Lloh2050
	.loh AdrpLdr	Lloh2047, Lloh2048
	.loh AdrpAdrp	Lloh2045, Lloh2047
	.loh AdrpLdr	Lloh2045, Lloh2046
	.loh AdrpAdd	Lloh2051, Lloh2052
Lfunc_end18:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table25:
Lexception18:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase18-Lttbaseref18
Lttbaseref18:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end18-Lcst_begin18
Lcst_begin18:
	.uleb128 Ltmp1767-Lfunc_begin18         ; >> Call Site 1 <<
	.uleb128 Ltmp1768-Ltmp1767              ;   Call between Ltmp1767 and Ltmp1768
	.uleb128 Ltmp1785-Lfunc_begin18         ;     jumps to Ltmp1785
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1768-Lfunc_begin18         ; >> Call Site 2 <<
	.uleb128 Ltmp1769-Ltmp1768              ;   Call between Ltmp1768 and Ltmp1769
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1769-Lfunc_begin18         ; >> Call Site 3 <<
	.uleb128 Ltmp1784-Ltmp1769              ;   Call between Ltmp1769 and Ltmp1784
	.uleb128 Ltmp1785-Lfunc_begin18         ;     jumps to Ltmp1785
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1784-Lfunc_begin18         ; >> Call Site 4 <<
	.uleb128 Ltmp1786-Ltmp1784              ;   Call between Ltmp1784 and Ltmp1786
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1786-Lfunc_begin18         ; >> Call Site 5 <<
	.uleb128 Ltmp1787-Ltmp1786              ;   Call between Ltmp1786 and Ltmp1787
	.uleb128 Ltmp1790-Lfunc_begin18         ;     jumps to Ltmp1790
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1787-Lfunc_begin18         ; >> Call Site 6 <<
	.uleb128 Ltmp1788-Ltmp1787              ;   Call between Ltmp1787 and Ltmp1788
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1788-Lfunc_begin18         ; >> Call Site 7 <<
	.uleb128 Ltmp1789-Ltmp1788              ;   Call between Ltmp1788 and Ltmp1789
	.uleb128 Ltmp1790-Lfunc_begin18         ;     jumps to Ltmp1790
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1789-Lfunc_begin18         ; >> Call Site 8 <<
	.uleb128 Lfunc_end18-Ltmp1789           ;   Call between Ltmp1789 and Lfunc_end18
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end18:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2075:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2075
Lttbase18:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __tapspam_ctor_block_invoke
___tapspam_ctor_block_invoke:           ; @__tapspam_ctor_block_invoke
	.cfi_startproc
; %bb.0:
	b	_tsp_pref_changed
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tsp_pref_changed
_tsp_pref_changed:                      ; @tsp_pref_changed
	.cfi_startproc
; %bb.0:
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB27_2
; %bb.1:
	pacibsp
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
Lloh2053:
	adrp	x0, l_.str.765@PAGE
Lloh2054:
	add	x0, x0, l_.str.765@PAGEOFF
Lloh2055:
	adrp	x1, ___block_literal_global.1132@PAGE
Lloh2056:
	add	x1, x1, ___block_literal_global.1132@PAGEOFF
	bl	_rl_pref_changed
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh2057:
	adrp	x0, ___block_literal_global.1134@PAGE
Lloh2058:
	add	x0, x0, ___block_literal_global.1134@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	_dispatch_async
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2076
	brk	#0xc471
Ltmp2076:
	b	_objc_release
LBB27_2:
	ret
	.loh AdrpAdd	Lloh2057, Lloh2058
	.loh AdrpAdd	Lloh2055, Lloh2056
	.loh AdrpAdd	Lloh2053, Lloh2054
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __tapspam_ctor_block_invoke_2
___tapspam_ctor_block_invoke_2:         ; @__tapspam_ctor_block_invoke_2
Lfunc_begin19:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception19
; %bb.0:
	pacibsp
	sub	sp, sp, #240
	stp	d11, d10, [sp, #112]            ; 16-byte Folded Spill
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
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB28_6
; %bb.1:
Lloh2059:
	adrp	x25, _g_rl_ready@GOTPAGE
Lloh2060:
	ldr	x25, [x25, _g_rl_ready@GOTPAGEOFF]
	ldr	w8, [x25]
Lloh2061:
	adrp	x26, _g_inj_ready@GOTPAGE
Lloh2062:
	ldr	x26, [x26, _g_inj_ready@GOTPAGEOFF]
	ldr	w9, [x26]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB28_7
; %bb.2:
Ltmp1791:
	mov	x0, #0                          ; =0x0
	bl	_touchinject_cancel_all
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1792:
; %bb.3:
	cbz	x0, LBB28_7
; %bb.4:
Lloh2063:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.675@PAGE
Lloh2064:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.675@PAGEOFF]
Ltmp1794:
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
Ltmp1795:
; %bb.5:
	mov	x20, x0
	mov	w21, #1                         ; =0x1
	b	LBB28_9
LBB28_6:
	ldp	x29, x30, [sp, #224]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #208]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #192]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #176]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #160]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #144]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #128]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #112]            ; 16-byte Folded Reload
	add	sp, sp, #240
	retab
LBB28_7:
Lloh2065:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.29@PAGE
Lloh2066:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.29@PAGEOFF]
Lloh2067:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.31@PAGE
Lloh2068:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.31@PAGEOFF]
Ltmp1796:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1797:
; %bb.8:
	mov	x20, x0
	str	xzr, [sp, #104]                 ; 8-byte Folded Spill
	mov	w21, #0                         ; =0x0
LBB28_9:
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh2069:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh2070:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
Ltmp1798:
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1799:
; %bb.10:
	mov	x23, x0
Lloh2071:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh2072:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp1800:
Lloh2073:
	adrp	x3, l__unnamed_cfstring_.539@PAGE
Lloh2074:
	add	x3, x3, l__unnamed_cfstring_.539@PAGEOFF
	mov	x0, x20
	mov	x1, x22
	mov	x2, x23
	bl	_objc_msgSend
Ltmp1801:
; %bb.11:
	mov	x0, x23
	bl	_objc_release
	ldr	x24, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh2075:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.769@PAGE
Lloh2076:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.769@PAGEOFF]
Lloh2077:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.771@PAGE
Lloh2078:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.771@PAGEOFF]
Ltmp1802:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1803:
; %bb.12:
	mov	x23, x0
Lloh2079:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.773@PAGE
Lloh2080:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.773@PAGEOFF]
Ltmp1804:
	bl	_objc_msgSend
Ltmp1805:
; %bb.13:
Lloh2081:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh2082:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1806:
	mov	x0, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1807:
; %bb.14:
Ltmp1808:
	mov	x24, x0
Lloh2083:
	adrp	x3, l__unnamed_cfstring_.776@PAGE
Lloh2084:
	add	x3, x3, l__unnamed_cfstring_.776@PAGEOFF
	mov	x0, x20
	mov	x1, x22
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1809:
; %bb.15:
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	tbnz	w21, #0, LBB28_17
; %bb.16:
Ltmp1810:
Lloh2085:
	adrp	x2, l__unnamed_cfstring_.779@PAGE
Lloh2086:
	add	x2, x2, l__unnamed_cfstring_.779@PAGEOFF
Lloh2087:
	adrp	x3, l__unnamed_cfstring_.524@PAGE
Lloh2088:
	add	x3, x3, l__unnamed_cfstring_.524@PAGEOFF
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
Ltmp1811:
LBB28_17:
Lloh2089:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.476@PAGE
Lloh2090:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.476@PAGEOFF]
Ltmp1812:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp1813:
; %bb.18:
	adrp	x9, _gInitCleanup@PAGE
	ldr	x8, [x9, _gInitCleanup@PAGEOFF]
	str	x0, [x9, _gInitCleanup@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	w8, [x25]
	cmp	w8, #0
	ldr	w8, [x26]
	ccmp	w8, #0, #4, ne
	cset	w26, ne
	adrp	x19, _gEnabledPref@PAGE
	b.eq	LBB28_23
; %bb.19:
Ltmp1815:
	bl	_tsp_refresh_geometry
Ltmp1816:
; %bb.20:
Ltmp1817:
	bl	_tsp_prefs_load
Ltmp1818:
; %bb.21:
	ldrb	w8, [x19, _gEnabledPref@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB28_23
; %bb.22:
Ltmp1819:
	mov	w0, #1                          ; =0x1
	bl	_tsp_button_show
Ltmp1820:
LBB28_23:
	ldrb	w27, [x19, _gEnabledPref@PAGEOFF]
Lloh2091:
	adrp	x8, _gButtonShown@PAGE
	ldrb	w28, [x8, _gButtonShown@PAGEOFF]
Lloh2092:
	adrp	x8, _gCfg@PAGE
Lloh2093:
	add	x8, x8, _gCfg@PAGEOFF
	ldr	d8, [x8]
	ldr	w0, [x8, #80]
Ltmp1821:
	bl	_tsp_shape_name
Ltmp1822:
; %bb.24:
	mov	x23, x0
Lloh2094:
	adrp	x8, _gCfg@PAGE+24
Lloh2095:
	add	x8, x8, _gCfg@PAGEOFF+24
	ldp	d9, d10, [x8]
	ldr	d11, [x8, #16]
Lloh2096:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh2097:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Ltmp1823:
Lloh2098:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh2099:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x0, x20
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1824:
; %bb.25:
	mov	x22, x0
Lloh2100:
	adrp	x8, ___kCFBooleanFalse@GOTPAGE
Lloh2101:
	ldr	x8, [x8, ___kCFBooleanFalse@GOTPAGEOFF]
	cmp	x0, #0
	csel	x19, x8, x0, eq
Ltmp1825:
Lloh2102:
	adrp	x2, l__unnamed_cfstring_.785@PAGE
Lloh2103:
	add	x2, x2, l__unnamed_cfstring_.785@PAGEOFF
	mov	x0, x20
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1826:
; %bb.26:
Ltmp1827:
	mov	x24, x0
Lloh2104:
	adrp	x2, l__unnamed_cfstring_.749@PAGE
Lloh2105:
	add	x2, x2, l__unnamed_cfstring_.749@PAGEOFF
	mov	x0, x20
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1828:
; %bb.27:
	mov	x25, x0
Lloh2106:
	adrp	x8, l__unnamed_nsconstantintegernumber_.306@PAGE
Lloh2107:
	add	x8, x8, l__unnamed_nsconstantintegernumber_.306@PAGEOFF
	cmp	x24, #0
	csel	x9, x8, x24, eq
	cmp	x0, #0
	csel	x8, x8, x0, eq
Ltmp1829:
	stp	x9, x8, [sp, #80]
	stp	x21, x19, [sp, #64]
	stp	d10, d11, [sp, #48]
	str	d9, [sp, #40]
	str	x23, [sp, #32]
	str	d8, [sp, #24]
	stp	x28, x26, [sp, #8]
Lloh2108:
	adrp	x0, l__unnamed_cfstring_.782@PAGE
Lloh2109:
	add	x0, x0, l__unnamed_cfstring_.782@PAGEOFF
	str	x27, [sp]
	bl	_rl_log
Ltmp1830:
; %bb.28:
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	ldp	x29, x30, [sp, #224]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #208]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #192]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #176]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #160]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #144]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #128]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #112]            ; 16-byte Folded Reload
	add	sp, sp, #240
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2077
	brk	#0xc471
Ltmp2077:
	b	_objc_release
LBB28_29:
Ltmp1793:
	b	LBB28_32
LBB28_30:
Ltmp1831:
	b	LBB28_32
LBB28_31:
Ltmp1814:
LBB28_32:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB28_37
; %bb.33:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2110:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh2111:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh2112:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.593@PAGE
Lloh2113:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.593@PAGEOFF]
Ltmp1832:
	str	x19, [sp]
Lloh2114:
	adrp	x2, l__unnamed_cfstring_.788@PAGE
Lloh2115:
	add	x2, x2, l__unnamed_cfstring_.788@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1833:
; %bb.34:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp1834:
	str	x19, [sp]
Lloh2116:
	adrp	x0, l__unnamed_cfstring_.791@PAGE
Lloh2117:
	add	x0, x0, l__unnamed_cfstring_.791@PAGEOFF
	bl	_rl_log
Ltmp1835:
; %bb.35:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #224]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #208]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #192]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #176]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #160]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #144]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #128]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #112]            ; 16-byte Folded Reload
	add	sp, sp, #240
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2078
	brk	#0xc471
Ltmp2078:
	b	_objc_end_catch
LBB28_36:
Ltmp1836:
	mov	x19, x0
	bl	_objc_end_catch
LBB28_37:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGot	Lloh2061, Lloh2062
	.loh AdrpLdrGot	Lloh2059, Lloh2060
	.loh AdrpLdr	Lloh2063, Lloh2064
	.loh AdrpLdr	Lloh2067, Lloh2068
	.loh AdrpAdrp	Lloh2065, Lloh2067
	.loh AdrpLdr	Lloh2065, Lloh2066
	.loh AdrpLdr	Lloh2069, Lloh2070
	.loh AdrpAdd	Lloh2073, Lloh2074
	.loh AdrpLdr	Lloh2071, Lloh2072
	.loh AdrpLdr	Lloh2077, Lloh2078
	.loh AdrpAdrp	Lloh2075, Lloh2077
	.loh AdrpLdr	Lloh2075, Lloh2076
	.loh AdrpLdr	Lloh2079, Lloh2080
	.loh AdrpLdr	Lloh2081, Lloh2082
	.loh AdrpAdd	Lloh2083, Lloh2084
	.loh AdrpAdd	Lloh2087, Lloh2088
	.loh AdrpAdd	Lloh2085, Lloh2086
	.loh AdrpLdr	Lloh2089, Lloh2090
	.loh AdrpAdd	Lloh2092, Lloh2093
	.loh AdrpAdrp	Lloh2091, Lloh2092
	.loh AdrpAdd	Lloh2098, Lloh2099
	.loh AdrpLdr	Lloh2096, Lloh2097
	.loh AdrpAdd	Lloh2094, Lloh2095
	.loh AdrpAdd	Lloh2102, Lloh2103
	.loh AdrpLdrGot	Lloh2100, Lloh2101
	.loh AdrpAdd	Lloh2104, Lloh2105
	.loh AdrpAdd	Lloh2108, Lloh2109
	.loh AdrpAdd	Lloh2106, Lloh2107
	.loh AdrpAdd	Lloh2114, Lloh2115
	.loh AdrpLdr	Lloh2112, Lloh2113
	.loh AdrpAdrp	Lloh2110, Lloh2112
	.loh AdrpLdr	Lloh2110, Lloh2111
	.loh AdrpAdd	Lloh2116, Lloh2117
Lfunc_end19:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table28:
Lexception19:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase19-Lttbaseref19
Lttbaseref19:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end19-Lcst_begin19
Lcst_begin19:
	.uleb128 Ltmp1791-Lfunc_begin19         ; >> Call Site 1 <<
	.uleb128 Ltmp1792-Ltmp1791              ;   Call between Ltmp1791 and Ltmp1792
	.uleb128 Ltmp1793-Lfunc_begin19         ;     jumps to Ltmp1793
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1794-Lfunc_begin19         ; >> Call Site 2 <<
	.uleb128 Ltmp1801-Ltmp1794              ;   Call between Ltmp1794 and Ltmp1801
	.uleb128 Ltmp1814-Lfunc_begin19         ;     jumps to Ltmp1814
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1801-Lfunc_begin19         ; >> Call Site 3 <<
	.uleb128 Ltmp1802-Ltmp1801              ;   Call between Ltmp1801 and Ltmp1802
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1802-Lfunc_begin19         ; >> Call Site 4 <<
	.uleb128 Ltmp1809-Ltmp1802              ;   Call between Ltmp1802 and Ltmp1809
	.uleb128 Ltmp1814-Lfunc_begin19         ;     jumps to Ltmp1814
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1809-Lfunc_begin19         ; >> Call Site 5 <<
	.uleb128 Ltmp1810-Ltmp1809              ;   Call between Ltmp1809 and Ltmp1810
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1810-Lfunc_begin19         ; >> Call Site 6 <<
	.uleb128 Ltmp1813-Ltmp1810              ;   Call between Ltmp1810 and Ltmp1813
	.uleb128 Ltmp1814-Lfunc_begin19         ;     jumps to Ltmp1814
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1813-Lfunc_begin19         ; >> Call Site 7 <<
	.uleb128 Ltmp1815-Ltmp1813              ;   Call between Ltmp1813 and Ltmp1815
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1815-Lfunc_begin19         ; >> Call Site 8 <<
	.uleb128 Ltmp1830-Ltmp1815              ;   Call between Ltmp1815 and Ltmp1830
	.uleb128 Ltmp1831-Lfunc_begin19         ;     jumps to Ltmp1831
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1830-Lfunc_begin19         ; >> Call Site 9 <<
	.uleb128 Ltmp1832-Ltmp1830              ;   Call between Ltmp1830 and Ltmp1832
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1832-Lfunc_begin19         ; >> Call Site 10 <<
	.uleb128 Ltmp1833-Ltmp1832              ;   Call between Ltmp1832 and Ltmp1833
	.uleb128 Ltmp1836-Lfunc_begin19         ;     jumps to Ltmp1836
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1833-Lfunc_begin19         ; >> Call Site 11 <<
	.uleb128 Ltmp1834-Ltmp1833              ;   Call between Ltmp1833 and Ltmp1834
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1834-Lfunc_begin19         ; >> Call Site 12 <<
	.uleb128 Ltmp1835-Ltmp1834              ;   Call between Ltmp1834 and Ltmp1835
	.uleb128 Ltmp1836-Lfunc_begin19         ;     jumps to Ltmp1836
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1835-Lfunc_begin19         ; >> Call Site 13 <<
	.uleb128 Lfunc_end19-Ltmp1835           ;   Call between Ltmp1835 and Lfunc_end19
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
Ltmp2079:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2079
Lttbase19:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tsp_prefs_load
lCPI29_0:
	.quad	0x3fe4cccccccccccd              ; double 0.65000000000000002
lCPI29_1:
	.quad	0x406f400000000000              ; double 250
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_tsp_prefs_load:                        ; @tsp_prefs_load
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #176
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
	add	x0, sp, #24
	bl	_tsp_config_defaults
Lloh2118:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh2119:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh2120:
	adrp	x1, l__unnamed_cfstring_.58@PAGE
Lloh2121:
	add	x1, x1, l__unnamed_cfstring_.58@PAGEOFF
	bl	_prefs_get
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
	tbz	w0, #0, LBB29_2
; %bb.1:
Lloh2122:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh2123:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x21, x0
	b	LBB29_15
LBB29_2:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB29_14
; %bb.3:
Lloh2124:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.625@PAGE
Lloh2125:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.625@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh2126:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.605@PAGE
Lloh2127:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.605@PAGEOFF]
Lloh2128:
	adrp	x2, l__unnamed_cfstring_.628@PAGE
Lloh2129:
	add	x2, x2, l__unnamed_cfstring_.628@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB29_7
; %bb.4:
Lloh2130:
	adrp	x2, l__unnamed_cfstring_.631@PAGE
Lloh2131:
	add	x2, x2, l__unnamed_cfstring_.631@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB29_7
; %bb.5:
Lloh2132:
	adrp	x2, l__unnamed_cfstring_.634@PAGE
Lloh2133:
	add	x2, x2, l__unnamed_cfstring_.634@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB29_7
; %bb.6:
Lloh2134:
	adrp	x2, l__unnamed_cfstring_.637@PAGE
Lloh2135:
	add	x2, x2, l__unnamed_cfstring_.637@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbz	w0, #0, LBB29_9
LBB29_7:
	mov	w21, #1                         ; =0x1
LBB29_8:
	mov	x0, x20
	bl	_objc_release
	b	LBB29_15
LBB29_9:
Lloh2136:
	adrp	x2, l__unnamed_cfstring_.640@PAGE
Lloh2137:
	add	x2, x2, l__unnamed_cfstring_.640@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB29_12
; %bb.10:
Lloh2138:
	adrp	x2, l__unnamed_cfstring_.643@PAGE
Lloh2139:
	add	x2, x2, l__unnamed_cfstring_.643@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB29_12
; %bb.11:
Lloh2140:
	adrp	x2, l__unnamed_cfstring_.646@PAGE
Lloh2141:
	add	x2, x2, l__unnamed_cfstring_.646@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	cbz	w0, LBB29_13
LBB29_12:
	mov	w21, #0                         ; =0x0
	b	LBB29_8
LBB29_13:
Lloh2142:
	adrp	x2, l__unnamed_cfstring_.649@PAGE
Lloh2143:
	add	x2, x2, l__unnamed_cfstring_.649@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
LBB29_14:
	mov	w21, #0                         ; =0x0
LBB29_15:
	mov	x0, x19
	bl	_objc_release
	adrp	x8, _gEnabledPref@PAGE
	strb	w21, [x8, _gEnabledPref@PAGEOFF]
Lloh2144:
	adrp	x0, l__unnamed_cfstring_.234@PAGE
Lloh2145:
	add	x0, x0, l__unnamed_cfstring_.234@PAGEOFF
	mov	x8, #4634766966517661696        ; =0x4052000000000000
	fmov	d0, x8
	bl	_tsp_pref_number
	str	d0, [sp, #24]
Lloh2146:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh2147:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh2148:
	adrp	x1, l__unnamed_cfstring_.147@PAGE
Lloh2149:
	add	x1, x1, l__unnamed_cfstring_.147@PAGEOFF
	bl	_prefs_get
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB29_18
; %bb.16:
Lloh2150:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.825@PAGE
Lloh2151:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.825@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cbz	x0, LBB29_18
; %bb.17:
	mov	x0, x19
	bl	_objc_retain
	mov	x20, x19
	b	LBB29_21
LBB29_18:
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB29_20
; %bb.19:
Lloh2152:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.615@PAGE
Lloh2153:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.615@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	LBB29_21
LBB29_20:
Lloh2154:
	adrp	x20, l__unnamed_cfstring_.328@PAGE
Lloh2155:
	add	x20, x20, l__unnamed_cfstring_.328@PAGEOFF
LBB29_21:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	_tsp_trim_lower
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
	cbz	x19, LBB29_24
; %bb.22:
	mov	x0, x19
	bl	_objc_retainAutorelease
Lloh2156:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.617@PAGE
Lloh2157:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.617@PAGEOFF]
	bl	_objc_msgSend
	bl	_tsp_shape_from_string
	tbnz	w0, #31, LBB29_24
; %bb.23:
	str	w0, [sp, #104]
LBB29_24:
Lloh2158:
	adrp	x0, l__unnamed_cfstring_.150@PAGE
Lloh2159:
	add	x0, x0, l__unnamed_cfstring_.150@PAGEOFF
Lloh2160:
	adrp	x8, lCPI29_0@PAGE
Lloh2161:
	ldr	d0, [x8, lCPI29_0@PAGEOFF]
	bl	_tsp_pref_number
	str	d0, [sp, #32]
Lloh2162:
	adrp	x0, l__unnamed_cfstring_.237@PAGE
Lloh2163:
	add	x0, x0, l__unnamed_cfstring_.237@PAGEOFF
Lloh2164:
	adrp	x8, lCPI29_1@PAGE
Lloh2165:
	ldr	d0, [x8, lCPI29_1@PAGEOFF]
	bl	_tsp_pref_number
	str	d0, [sp, #40]
Lloh2166:
	adrp	x0, l__unnamed_cfstring_.240@PAGE
Lloh2167:
	add	x0, x0, l__unnamed_cfstring_.240@PAGEOFF
	fmov	d0, #15.00000000
	bl	_tsp_pref_number
	str	d0, [sp, #48]
Lloh2168:
	adrp	x0, l__unnamed_cfstring_.243@PAGE
Lloh2169:
	add	x0, x0, l__unnamed_cfstring_.243@PAGEOFF
	fmov	d0, #25.00000000
	bl	_tsp_pref_number
	str	d0, [sp, #56]
Lloh2170:
	adrp	x0, l__unnamed_cfstring_.246@PAGE
Lloh2171:
	add	x0, x0, l__unnamed_cfstring_.246@PAGEOFF
	fmov	d0, #20.00000000
	bl	_tsp_pref_number
	str	d0, [sp, #64]
Lloh2172:
	adrp	x0, l__unnamed_cfstring_.258@PAGE
Lloh2173:
	add	x0, x0, l__unnamed_cfstring_.258@PAGEOFF
	fmov	d0, #15.00000000
	bl	_tsp_pref_number
	str	d0, [sp, #72]
Lloh2174:
	adrp	x0, l__unnamed_cfstring_.261@PAGE
Lloh2175:
	add	x0, x0, l__unnamed_cfstring_.261@PAGEOFF
	fmov	d0, #1.00000000
	bl	_tsp_pref_number
	str	d0, [sp, #80]
Lloh2176:
	adrp	x0, l__unnamed_cfstring_.264@PAGE
Lloh2177:
	add	x0, x0, l__unnamed_cfstring_.264@PAGEOFF
	fmov	d0, #12.00000000
	bl	_tsp_pref_number
	str	d0, [sp, #88]
Lloh2178:
	adrp	x0, l__unnamed_cfstring_.267@PAGE
Lloh2179:
	add	x0, x0, l__unnamed_cfstring_.267@PAGEOFF
	movi.2d	v0, #0000000000000000
	bl	_tsp_pref_number
	str	d0, [sp, #96]
	add	x0, sp, #24
	bl	_tsp_config_clamp
Lloh2180:
	adrp	x8, _gCfg@PAGE
Lloh2181:
	add	x8, x8, _gCfg@PAGEOFF
	ldur	q0, [sp, #56]
	ldur	q1, [sp, #72]
	stp	q0, q1, [x8, #32]
	ldur	q0, [sp, #88]
	str	q0, [x8, #64]
	ldr	x9, [sp, #104]
	str	x9, [x8, #80]
	ldur	q0, [sp, #24]
	ldur	q1, [sp, #40]
	stp	q0, q1, [x8]
	stp	xzr, xzr, [sp, #8]
Lloh2182:
	adrp	x20, l__unnamed_cfstring_@PAGE
Lloh2183:
	add	x20, x20, l__unnamed_cfstring_@PAGEOFF
Lloh2184:
	adrp	x1, l__unnamed_cfstring_.108@PAGE
Lloh2185:
	add	x1, x1, l__unnamed_cfstring_.108@PAGEOFF
	mov	x0, x20
	bl	_prefs_get
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x1, sp, #16
	bl	_tsp_obj_double
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
Lloh2186:
	adrp	x1, l__unnamed_cfstring_.111@PAGE
Lloh2187:
	add	x1, x1, l__unnamed_cfstring_.111@PAGEOFF
	mov	x0, x20
	bl	_prefs_get
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x1, sp, #8
	bl	_tsp_obj_double
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
	mov	w8, #0                          ; =0x0
	cbz	w22, LBB29_30
; %bb.25:
	cbz	w20, LBB29_30
; %bb.26:
	ldr	d0, [sp, #16]
	fmov	x8, d0
	and	x9, x8, #0x7fffffffffffffff
	mov	x8, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x9, x8
	b.gt	LBB29_28
; %bb.27:
	ldr	d1, [sp, #8]
	fmov	x9, d1
	and	x9, x9, #0x7fffffffffffffff
	cmp	x9, x8
	b.le	LBB29_29
LBB29_28:
	mov	w8, #0                          ; =0x0
	b	LBB29_30
LBB29_29:
Lloh2188:
	adrp	x8, _gCfg@PAGE
Lloh2189:
	ldr	d2, [x8, _gCfg@PAGEOFF]
	fmov	d3, #0.50000000
	fmul	d2, d2, d3
	fcmp	d0, d2
	fcsel	d0, d2, d0, mi
	fcmp	d1, d2
	fcsel	d1, d2, d1, mi
Lloh2190:
	adrp	x8, _gNatW@PAGE
Lloh2191:
	ldr	d3, [x8, _gNatW@PAGEOFF]
	fsub	d3, d3, d2
	fcmp	d0, d3
	fcsel	d0, d3, d0, gt
Lloh2192:
	adrp	x8, _gNatH@PAGE
Lloh2193:
	ldr	d3, [x8, _gNatH@PAGEOFF]
	fsub	d2, d3, d2
	fcmp	d1, d2
	fcsel	d1, d2, d1, gt
Lloh2194:
	adrp	x8, _gButtonNatX@PAGE
	str	d0, [x8, _gButtonNatX@PAGEOFF]
Lloh2195:
	adrp	x8, _gButtonNatY@PAGE
	str	d1, [x8, _gButtonNatY@PAGEOFF]
	mov	w8, #1                          ; =0x1
LBB29_30:
	adrp	x9, _gHasSavedPos@PAGE
	strb	w8, [x9, _gHasSavedPos@PAGEOFF]
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            ; 16-byte Folded Reload
	add	sp, sp, #176
	retab
	.loh AdrpAdd	Lloh2120, Lloh2121
	.loh AdrpAdd	Lloh2118, Lloh2119
	.loh AdrpLdr	Lloh2122, Lloh2123
	.loh AdrpAdd	Lloh2128, Lloh2129
	.loh AdrpLdr	Lloh2126, Lloh2127
	.loh AdrpLdr	Lloh2124, Lloh2125
	.loh AdrpAdd	Lloh2130, Lloh2131
	.loh AdrpAdd	Lloh2132, Lloh2133
	.loh AdrpAdd	Lloh2134, Lloh2135
	.loh AdrpAdd	Lloh2136, Lloh2137
	.loh AdrpAdd	Lloh2138, Lloh2139
	.loh AdrpAdd	Lloh2140, Lloh2141
	.loh AdrpAdd	Lloh2142, Lloh2143
	.loh AdrpAdd	Lloh2148, Lloh2149
	.loh AdrpAdd	Lloh2146, Lloh2147
	.loh AdrpAdd	Lloh2144, Lloh2145
	.loh AdrpLdr	Lloh2150, Lloh2151
	.loh AdrpLdr	Lloh2152, Lloh2153
	.loh AdrpAdd	Lloh2154, Lloh2155
	.loh AdrpLdr	Lloh2156, Lloh2157
	.loh AdrpAdd	Lloh2186, Lloh2187
	.loh AdrpAdd	Lloh2184, Lloh2185
	.loh AdrpAdd	Lloh2182, Lloh2183
	.loh AdrpAdd	Lloh2180, Lloh2181
	.loh AdrpAdd	Lloh2178, Lloh2179
	.loh AdrpAdd	Lloh2176, Lloh2177
	.loh AdrpAdd	Lloh2174, Lloh2175
	.loh AdrpAdd	Lloh2172, Lloh2173
	.loh AdrpAdd	Lloh2170, Lloh2171
	.loh AdrpAdd	Lloh2168, Lloh2169
	.loh AdrpAdd	Lloh2166, Lloh2167
	.loh AdrpLdr	Lloh2164, Lloh2165
	.loh AdrpAdd	Lloh2162, Lloh2163
	.loh AdrpLdr	Lloh2160, Lloh2161
	.loh AdrpAdd	Lloh2158, Lloh2159
	.loh AdrpAdrp	Lloh2194, Lloh2195
	.loh AdrpAdrp	Lloh2192, Lloh2194
	.loh AdrpLdr	Lloh2192, Lloh2193
	.loh AdrpAdrp	Lloh2190, Lloh2192
	.loh AdrpLdr	Lloh2190, Lloh2191
	.loh AdrpAdrp	Lloh2188, Lloh2190
	.loh AdrpLdr	Lloh2188, Lloh2189
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __tsp_handle_touches_block_invoke
___tsp_handle_touches_block_invoke:     ; @__tsp_handle_touches_block_invoke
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
	ldr	w8, [x0, #48]
	ldp	d0, d1, [x0, #32]
Ltmp1837:
	movi.2d	v2, #0000000000000000
	mov	x0, x8
	mov	w1, #0                          ; =0x0
	bl	_tsp_begin_session
Ltmp1838:
; %bb.1:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB30_2:
Ltmp1839:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB30_6
; %bb.3:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2196:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh2197:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh2198:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.593@PAGE
Lloh2199:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.593@PAGEOFF]
Ltmp1840:
	str	x19, [sp]
Lloh2200:
	adrp	x2, l__unnamed_cfstring_.801@PAGE
Lloh2201:
	add	x2, x2, l__unnamed_cfstring_.801@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1841:
; %bb.4:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2080
	brk	#0xc471
Ltmp2080:
	b	_objc_end_catch
LBB30_5:
Ltmp1842:
	mov	x19, x0
	bl	_objc_end_catch
LBB30_6:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2200, Lloh2201
	.loh AdrpLdr	Lloh2198, Lloh2199
	.loh AdrpAdrp	Lloh2196, Lloh2198
	.loh AdrpLdr	Lloh2196, Lloh2197
Lfunc_end20:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table30:
Lexception20:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase20-Lttbaseref20
Lttbaseref20:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end20-Lcst_begin20
Lcst_begin20:
	.uleb128 Ltmp1837-Lfunc_begin20         ; >> Call Site 1 <<
	.uleb128 Ltmp1838-Ltmp1837              ;   Call between Ltmp1837 and Ltmp1838
	.uleb128 Ltmp1839-Lfunc_begin20         ;     jumps to Ltmp1839
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1838-Lfunc_begin20         ; >> Call Site 2 <<
	.uleb128 Ltmp1840-Ltmp1838              ;   Call between Ltmp1838 and Ltmp1840
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1840-Lfunc_begin20         ; >> Call Site 3 <<
	.uleb128 Ltmp1841-Ltmp1840              ;   Call between Ltmp1840 and Ltmp1841
	.uleb128 Ltmp1842-Lfunc_begin20         ;     jumps to Ltmp1842
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1841-Lfunc_begin20         ; >> Call Site 4 <<
	.uleb128 Lfunc_end20-Ltmp1841           ;   Call between Ltmp1841 and Lfunc_end20
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end20:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2081:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2081
Lttbase20:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tsp_schedule_drag_layout
_tsp_schedule_drag_layout:              ; @tsp_schedule_drag_layout
	.cfi_startproc
; %bb.0:
Lloh2202:
	adrp	x8, _gDragLayoutPending@PAGE
Lloh2203:
	add	x8, x8, _gDragLayoutPending@PAGEOFF
	mov	w9, #1                          ; =0x1
	swpal	w9, w8, [x8]
	cbz	w8, LBB31_2
; %bb.1:
	ret
LBB31_2:
	pacibsp
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh2204:
	adrp	x0, ___block_literal_global.820@PAGE
Lloh2205:
	add	x0, x0, ___block_literal_global.820@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	_dispatch_async
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2082
	brk	#0xc471
Ltmp2082:
	b	_objc_release
	.loh AdrpAdd	Lloh2202, Lloh2203
	.loh AdrpAdd	Lloh2204, Lloh2205
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __tsp_handle_touches_block_invoke_2
___tsp_handle_touches_block_invoke_2:   ; @__tsp_handle_touches_block_invoke_2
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
	ldr	w8, [x0, #40]
	ldr	x1, [x0, #32]
Ltmp1843:
	mov	x0, x8
	bl	_tsp_end_session
Ltmp1844:
; %bb.1:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB32_2:
Ltmp1845:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB32_6
; %bb.3:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2206:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh2207:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh2208:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.593@PAGE
Lloh2209:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.593@PAGEOFF]
Ltmp1846:
	str	x19, [sp]
Lloh2210:
	adrp	x2, l__unnamed_cfstring_.814@PAGE
Lloh2211:
	add	x2, x2, l__unnamed_cfstring_.814@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1847:
; %bb.4:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2083
	brk	#0xc471
Ltmp2083:
	b	_objc_end_catch
LBB32_5:
Ltmp1848:
	mov	x19, x0
	bl	_objc_end_catch
LBB32_6:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2210, Lloh2211
	.loh AdrpLdr	Lloh2208, Lloh2209
	.loh AdrpAdrp	Lloh2206, Lloh2208
	.loh AdrpLdr	Lloh2206, Lloh2207
Lfunc_end21:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table32:
Lexception21:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase21-Lttbaseref21
Lttbaseref21:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end21-Lcst_begin21
Lcst_begin21:
	.uleb128 Ltmp1843-Lfunc_begin21         ; >> Call Site 1 <<
	.uleb128 Ltmp1844-Ltmp1843              ;   Call between Ltmp1843 and Ltmp1844
	.uleb128 Ltmp1845-Lfunc_begin21         ;     jumps to Ltmp1845
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1844-Lfunc_begin21         ; >> Call Site 2 <<
	.uleb128 Ltmp1846-Ltmp1844              ;   Call between Ltmp1844 and Ltmp1846
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1846-Lfunc_begin21         ; >> Call Site 3 <<
	.uleb128 Ltmp1847-Ltmp1846              ;   Call between Ltmp1846 and Ltmp1847
	.uleb128 Ltmp1848-Lfunc_begin21         ;     jumps to Ltmp1848
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1847-Lfunc_begin21         ; >> Call Site 4 <<
	.uleb128 Lfunc_end21-Ltmp1847           ;   Call between Ltmp1847 and Lfunc_end21
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end21:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2084:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2084
Lttbase21:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tsp_end_session
_tsp_end_session:                       ; @tsp_end_session
Lfunc_begin22:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception22
; %bb.0:
	pacibsp
	sub	sp, sp, #160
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
	mov	x19, x1
	mov	x20, x0
	mov	x0, x1
	bl	_objc_retain
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB33_28
; %bb.1:
Lloh2212:
	adrp	x0, _gLock@PAGE
Lloh2213:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Lloh2214:
	adrp	x8, _gShared@PAGE+160
Lloh2215:
	ldr	w8, [x8, _gShared@PAGEOFF+160]
	cbz	w20, LBB33_4
; %bb.2:
	cmp	w8, w20
	b.eq	LBB33_4
; %bb.3:
Lloh2216:
	adrp	x0, _gLock@PAGE
Lloh2217:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	b	LBB33_28
LBB33_4:
Lloh2218:
	adrp	x9, _gShared@PAGE
Lloh2219:
	add	x9, x9, _gShared@PAGEOFF
	ldp	w24, w26, [x9, #4]
	add	w8, w8, #1
	stp	xzr, xzr, [x9]
	str	w8, [x9, #160]
Lloh2220:
	adrp	x0, _gLock@PAGE
Lloh2221:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	bl	_tsp_fast_timer_stop
Lloh2222:
	adrp	x22, _gMachine@PAGE
Lloh2223:
	add	x22, x22, _gMachine@PAGEOFF
	mov	x0, x22
	bl	_tsp_machine_spamming
	mov	x21, x0
	ldr	w27, [x22]
	mov	x0, x22
	bl	_tsp_machine_end
	cmp	w0, #0
	cset	w23, ne
	adrp	x8, _gPendingDown@PAGE
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.825@PAGE
	cbnz	w0, LBB33_6
; %bb.5:
	ldrb	w9, [x8, _gPendingDown@PAGEOFF]
	cbz	w9, LBB33_9
LBB33_6:
Lloh2224:
	adrp	x9, _g_rl_ready@GOTPAGE
Lloh2225:
	ldr	x9, [x9, _g_rl_ready@GOTPAGEOFF]
Lloh2226:
	ldr	w9, [x9]
Lloh2227:
	adrp	x10, _g_inj_ready@GOTPAGE
Lloh2228:
	ldr	x10, [x10, _g_inj_ready@GOTPAGEOFF]
Lloh2229:
	ldr	w10, [x10]
	cmp	w9, #0
	ccmp	w10, #0, #4, ne
	b.ne	LBB33_8
; %bb.7:
	strb	wzr, [x8, _gPendingDown@PAGEOFF]
	adrp	x8, _gLastRecord@PAGE
	ldr	x0, [x8, _gLastRecord@PAGEOFF]
	str	xzr, [x8, _gLastRecord@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gLastDownAt@PAGE
	str	xzr, [x8, _gLastDownAt@PAGEOFF]
	b	LBB33_9
LBB33_8:
	ldr	x1, [x25, _OBJC_SELECTOR_REFERENCES_.825@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
Lloh2230:
	adrp	x8, l__unnamed_cfstring_.828@PAGE
Lloh2231:
	add	x8, x8, l__unnamed_cfstring_.828@PAGEOFF
	cmp	x0, #0
	csel	x0, x8, x19, eq
	bl	_tsp_release_pending
LBB33_9:
	mov	w8, #0                          ; =0x0
	cbnz	w26, LBB33_13
; %bb.10:
	cbnz	w21, LBB33_13
; %bb.11:
	cmp	w27, #4
	b.eq	LBB33_13
; %bb.12:
Lloh2232:
	adrp	x8, _gMachine@PAGE+120
Lloh2233:
	ldr	x8, [x8, _gMachine@PAGEOFF+120]
Lloh2234:
	adrp	x9, _gSessionStartDowns@PAGE
Lloh2235:
	ldr	x9, [x9, _gSessionStartDowns@PAGEOFF]
	cmp	x8, x9
	cset	w8, le
LBB33_13:
	adrp	x26, _gSimulated@PAGE
	cbz	w24, LBB33_19
; %bb.14:
Lloh2236:
	adrp	x8, _gDrags@PAGE
	ldr	x9, [x8, _gDrags@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gDrags@PAGEOFF]
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh2237:
	adrp	x8, _gButtonNatX@PAGE
Lloh2238:
	ldr	d0, [x8, _gButtonNatX@PAGEOFF]
Lloh2239:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.593@PAGE
Lloh2240:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.593@PAGEOFF]
Ltmp1849:
	str	d0, [sp]
Lloh2241:
	adrp	x2, l__unnamed_cfstring_.670@PAGE
Lloh2242:
	add	x2, x2, l__unnamed_cfstring_.670@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1850:
; %bb.15:
Ltmp1851:
	mov	x22, x0
Lloh2243:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh2244:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh2245:
	adrp	x1, l__unnamed_cfstring_.108@PAGE
Lloh2246:
	add	x1, x1, l__unnamed_cfstring_.108@PAGEOFF
	mov	x2, x22
	bl	_prefs_set
Ltmp1852:
; %bb.16:
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh2247:
	adrp	x8, _gButtonNatY@PAGE
Lloh2248:
	ldr	d0, [x8, _gButtonNatY@PAGEOFF]
Ltmp1853:
	str	d0, [sp]
Lloh2249:
	adrp	x2, l__unnamed_cfstring_.670@PAGE
Lloh2250:
	add	x2, x2, l__unnamed_cfstring_.670@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1854:
; %bb.17:
Ltmp1855:
	mov	x21, x0
Lloh2251:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh2252:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh2253:
	adrp	x1, l__unnamed_cfstring_.111@PAGE
Lloh2254:
	add	x1, x1, l__unnamed_cfstring_.111@PAGEOFF
	mov	x2, x21
	bl	_prefs_set
Ltmp1856:
; %bb.18:
	mov	x0, x21
	bl	_objc_release
	adrp	x8, _gHasSavedPos@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gHasSavedPos@PAGEOFF]
	b	LBB33_22
LBB33_19:
	cmp	w20, #0
	csel	w8, wzr, w8, eq
	cmp	w8, #1
	b.ne	LBB33_22
; %bb.20:
	ldrb	w8, [x26, _gSimulated@PAGEOFF]
	tbnz	w8, #0, LBB33_22
; %bb.21:
	adrp	x8, _gShortPresses@PAGE
	ldr	x9, [x8, _gShortPresses@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gShortPresses@PAGEOFF]
LBB33_22:
Lloh2255:
	adrp	x8, _gPassThrough@PAGE
Lloh2256:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	wzr, [x8]
	strb	wzr, [x26, _gSimulated@PAGEOFF]
Lloh2257:
	adrp	x8, _gSimulatedUntil@PAGE
	str	xzr, [x8, _gSimulatedUntil@PAGEOFF]
Lloh2258:
	adrp	x8, _gSessionActive@PAGE
	strb	wzr, [x8, _gSessionActive@PAGEOFF]
Lloh2259:
	adrp	x8, _gSpamFault@PAGE
	strb	wzr, [x8, _gSpamFault@PAGEOFF]
	bl	_CACurrentMediaTime
	adrp	x8, _gLastStopAt@PAGE
	str	d0, [x8, _gLastStopAt@PAGEOFF]
	ldr	x1, [x25, _OBJC_SELECTOR_REFERENCES_.825@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
Lloh2260:
	adrp	x21, l__unnamed_cfstring_.518@PAGE
Lloh2261:
	add	x21, x21, l__unnamed_cfstring_.518@PAGEOFF
	cbz	x0, LBB33_24
; %bb.23:
Lloh2262:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.476@PAGE
Lloh2263:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.476@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	b	LBB33_25
LBB33_24:
	mov	x0, x21
LBB33_25:
	cmp	w24, #0
	cset	w22, ne
	adrp	x9, _gLastStopReason@PAGE
	ldr	x8, [x9, _gLastStopReason@PAGEOFF]
	str	x0, [x9, _gLastStopReason@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	adrp	x8, _gLastAction@PAGE
	ldr	x0, [x8, _gLastAction@PAGEOFF]
Lloh2264:
	adrp	x9, l__unnamed_cfstring_.831@PAGE
Lloh2265:
	add	x9, x9, l__unnamed_cfstring_.831@PAGEOFF
	str	x9, [x8, _gLastAction@PAGEOFF]
	bl	_objc_release
	bl	_tsp_apply_button_style
	cmp	x19, #0
	csel	x8, x21, x19, eq
Lloh2266:
	adrp	x9, _gTaps@PAGE
Lloh2267:
	ldr	x9, [x9, _gTaps@PAGEOFF]
Lloh2268:
	adrp	x10, _gDowns@PAGE
Lloh2269:
	ldr	x10, [x10, _gDowns@PAGEOFF]
Lloh2270:
	adrp	x11, _gUps@PAGE
Lloh2271:
	ldr	x11, [x11, _gUps@PAGEOFF]
Lloh2272:
	adrp	x12, _gCancels@PAGE
Lloh2273:
	ldr	x12, [x12, _gCancels@PAGEOFF]
	stp	x23, x22, [sp, #48]
	stp	x11, x12, [sp, #32]
	stp	x9, x10, [sp, #16]
Lloh2274:
	adrp	x0, l__unnamed_cfstring_.834@PAGE
Lloh2275:
	add	x0, x0, l__unnamed_cfstring_.834@PAGEOFF
	stp	x20, x8, [sp]
	bl	_rl_log
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w8, [x8, _gEnabledPref@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB33_28
; %bb.26:
Lloh2276:
	adrp	x8, _gIdleTimer@PAGE
Lloh2277:
	ldr	x8, [x8, _gIdleTimer@PAGEOFF]
	cbnz	x8, LBB33_28
; %bb.27:
	bl	_tsp_idle_timer_start
LBB33_28:
	mov	x0, x19
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #160
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2085
	brk	#0xc471
Ltmp2085:
	b	_objc_release
LBB33_29:
Ltmp1857:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB33_22
	.loh AdrpLdr	Lloh2214, Lloh2215
	.loh AdrpAdd	Lloh2212, Lloh2213
	.loh AdrpAdd	Lloh2216, Lloh2217
	.loh AdrpAdd	Lloh2222, Lloh2223
	.loh AdrpAdd	Lloh2220, Lloh2221
	.loh AdrpAdd	Lloh2218, Lloh2219
	.loh AdrpLdrGotLdr	Lloh2227, Lloh2228, Lloh2229
	.loh AdrpLdrGotLdr	Lloh2224, Lloh2225, Lloh2226
	.loh AdrpAdd	Lloh2230, Lloh2231
	.loh AdrpLdr	Lloh2234, Lloh2235
	.loh AdrpLdr	Lloh2232, Lloh2233
	.loh AdrpAdd	Lloh2241, Lloh2242
	.loh AdrpLdr	Lloh2239, Lloh2240
	.loh AdrpAdrp	Lloh2237, Lloh2239
	.loh AdrpLdr	Lloh2237, Lloh2238
	.loh AdrpAdrp	Lloh2236, Lloh2237
	.loh AdrpAdd	Lloh2245, Lloh2246
	.loh AdrpAdd	Lloh2243, Lloh2244
	.loh AdrpAdd	Lloh2249, Lloh2250
	.loh AdrpLdr	Lloh2247, Lloh2248
	.loh AdrpAdd	Lloh2253, Lloh2254
	.loh AdrpAdd	Lloh2251, Lloh2252
	.loh AdrpAdd	Lloh2260, Lloh2261
	.loh AdrpAdrp	Lloh2258, Lloh2259
	.loh AdrpAdrp	Lloh2257, Lloh2258
	.loh AdrpAdd	Lloh2255, Lloh2256
	.loh AdrpLdr	Lloh2262, Lloh2263
	.loh AdrpAdd	Lloh2274, Lloh2275
	.loh AdrpLdr	Lloh2272, Lloh2273
	.loh AdrpLdr	Lloh2270, Lloh2271
	.loh AdrpLdr	Lloh2268, Lloh2269
	.loh AdrpLdr	Lloh2266, Lloh2267
	.loh AdrpAdd	Lloh2264, Lloh2265
	.loh AdrpLdr	Lloh2276, Lloh2277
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
	.uleb128 Ltmp1849-Lfunc_begin22         ;   Call between Lfunc_begin22 and Ltmp1849
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1849-Lfunc_begin22         ; >> Call Site 2 <<
	.uleb128 Ltmp1852-Ltmp1849              ;   Call between Ltmp1849 and Ltmp1852
	.uleb128 Ltmp1857-Lfunc_begin22         ;     jumps to Ltmp1857
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1852-Lfunc_begin22         ; >> Call Site 3 <<
	.uleb128 Ltmp1853-Ltmp1852              ;   Call between Ltmp1852 and Ltmp1853
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1853-Lfunc_begin22         ; >> Call Site 4 <<
	.uleb128 Ltmp1856-Ltmp1853              ;   Call between Ltmp1853 and Ltmp1856
	.uleb128 Ltmp1857-Lfunc_begin22         ;     jumps to Ltmp1857
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1856-Lfunc_begin22         ; >> Call Site 5 <<
	.uleb128 Lfunc_end22-Ltmp1856           ;   Call between Ltmp1856 and Lfunc_end22
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end22:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2086:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2086
Lttbase22:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	___copy_helper_block_e8_32s ; -- Begin function __copy_helper_block_e8_32s
	.globl	___copy_helper_block_e8_32s
	.weak_def_can_be_hidden	___copy_helper_block_e8_32s
	.p2align	2
___copy_helper_block_e8_32s:            ; @__copy_helper_block_e8_32s
	.cfi_startproc
; %bb.0:
	ldr	x0, [x1, #32]
	b	_objc_retain
	.cfi_endproc
                                        ; -- End function
	.private_extern	___destroy_helper_block_e8_32s ; -- Begin function __destroy_helper_block_e8_32s
	.globl	___destroy_helper_block_e8_32s
	.weak_def_can_be_hidden	___destroy_helper_block_e8_32s
	.p2align	2
___destroy_helper_block_e8_32s:         ; @__destroy_helper_block_e8_32s
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #32]
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __tsp_schedule_drag_layout_block_invoke
___tsp_schedule_drag_layout_block_invoke: ; @__tsp_schedule_drag_layout_block_invoke
Lfunc_begin23:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception23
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
Lloh2278:
	adrp	x8, _gDragLayoutPending@PAGE
Lloh2279:
	add	x8, x8, _gDragLayoutPending@PAGEOFF
	swpal	wzr, w8, [x8]
	cbz	w8, LBB36_10
; %bb.1:
Lloh2280:
	adrp	x19, _gLock@PAGE
Lloh2281:
	add	x19, x19, _gLock@PAGEOFF
Lloh2282:
	adrp	x26, _gShared@PAGE+80
Lloh2283:
	add	x26, x26, _gShared@PAGEOFF+80
	adrp	x27, _gRotation@PAGE
	adrp	x28, _gNatW@PAGE
	adrp	x23, _gNatH@PAGE
	adrp	x24, _gButtonUy@PAGE
Lloh2284:
	adrp	x20, _gButtonNatX@PAGE
Lloh2285:
	add	x20, x20, _gButtonNatX@PAGEOFF
	adrp	x22, _gHasSavedPos@PAGE
	mov	w25, #1                         ; =0x1
Lloh2286:
	adrp	x21, _gButtonNatY@PAGE
Lloh2287:
	add	x21, x21, _gButtonNatY@PAGEOFF
LBB36_2:                                ; =>This Inner Loop Header: Depth=1
Lloh2288:
	adrp	x8, _gButtonWin@PAGE
Lloh2289:
	ldr	x8, [x8, _gButtonWin@PAGEOFF]
Lloh2290:
	adrp	x9, _gButtonView@PAGE
Lloh2291:
	ldr	x9, [x9, _gButtonView@PAGEOFF]
	adrp	x10, _gHaveGeometry@PAGE
	ldrb	w10, [x10, _gHaveGeometry@PAGEOFF]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	ccmp	w10, #0, #4, ne
	b.eq	LBB36_10
; %bb.3:                                ;   in Loop: Header=BB36_2 Depth=1
	stp	xzr, xzr, [sp, #32]
Ltmp1858:
	mov	x0, x19
	bl	_pthread_mutex_lock
Ltmp1859:
; %bb.4:                                ;   in Loop: Header=BB36_2 Depth=1
	ldp	d0, d1, [x26]
	stp	d1, d0, [sp, #32]
Ltmp1860:
	mov	x0, x19
	bl	_pthread_mutex_unlock
Ltmp1861:
; %bb.5:                                ;   in Loop: Header=BB36_2 Depth=1
	stp	xzr, xzr, [sp, #16]
	ldr	w0, [x27, _gRotation@PAGEOFF]
	ldr	d0, [x28, _gNatW@PAGEOFF]
	ldr	d1, [x23, _gNatH@PAGEOFF]
Ltmp1863:
	add	x1, sp, #24
	add	x2, sp, #16
	bl	_ti_logical_size
Ltmp1864:
; %bb.6:                                ;   in Loop: Header=BB36_2 Depth=1
	ldp	d1, d0, [sp, #32]
	ldp	d3, d2, [sp, #16]
Lloh2292:
	adrp	x8, _gCfg@PAGE
Lloh2293:
	ldr	d4, [x8, _gCfg@PAGEOFF]
Ltmp1865:
	add	x0, sp, #40
	add	x1, sp, #32
	bl	_tsp_clamp_button_center
Ltmp1866:
; %bb.7:                                ;   in Loop: Header=BB36_2 Depth=1
	ldp	d3, d2, [sp, #32]
	adrp	x8, _gButtonUx@PAGE
	str	d2, [x8, _gButtonUx@PAGEOFF]
	str	d3, [x24, _gButtonUy@PAGEOFF]
	ldr	w0, [x27, _gRotation@PAGEOFF]
	ldr	d0, [x28, _gNatW@PAGEOFF]
	ldr	d1, [x23, _gNatH@PAGEOFF]
Ltmp1867:
	mov	x1, x20
	mov	x2, x21
	bl	_ti_logical_to_natural
Ltmp1868:
; %bb.8:                                ;   in Loop: Header=BB36_2 Depth=1
	strb	w25, [x22, _gHasSavedPos@PAGEOFF]
Ltmp1869:
	bl	_tsp_layout_button
Ltmp1870:
; %bb.9:                                ;   in Loop: Header=BB36_2 Depth=1
Lloh2294:
	adrp	x8, _gDragLayoutPending@PAGE
Lloh2295:
	add	x8, x8, _gDragLayoutPending@PAGEOFF
	swpal	wzr, w8, [x8]
	cbnz	w8, LBB36_2
LBB36_10:
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #144
	retab
LBB36_11:
Ltmp1862:
	b	LBB36_13
LBB36_12:
Ltmp1871:
LBB36_13:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB36_17
; %bb.14:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2296:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh2297:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh2298:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.593@PAGE
Lloh2299:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.593@PAGEOFF]
Ltmp1872:
	str	x19, [sp]
Lloh2300:
	adrp	x2, l__unnamed_cfstring_.823@PAGE
Lloh2301:
	add	x2, x2, l__unnamed_cfstring_.823@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1873:
; %bb.15:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB36_10
LBB36_16:
Ltmp1874:
	mov	x19, x0
	bl	_objc_end_catch
LBB36_17:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2278, Lloh2279
	.loh AdrpAdd	Lloh2286, Lloh2287
	.loh AdrpAdd	Lloh2284, Lloh2285
	.loh AdrpAdd	Lloh2282, Lloh2283
	.loh AdrpAdd	Lloh2280, Lloh2281
	.loh AdrpLdr	Lloh2290, Lloh2291
	.loh AdrpLdr	Lloh2288, Lloh2289
	.loh AdrpLdr	Lloh2292, Lloh2293
	.loh AdrpAdd	Lloh2294, Lloh2295
	.loh AdrpAdd	Lloh2300, Lloh2301
	.loh AdrpLdr	Lloh2298, Lloh2299
	.loh AdrpAdrp	Lloh2296, Lloh2298
	.loh AdrpLdr	Lloh2296, Lloh2297
Lfunc_end23:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table36:
Lexception23:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase23-Lttbaseref23
Lttbaseref23:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end23-Lcst_begin23
Lcst_begin23:
	.uleb128 Ltmp1858-Lfunc_begin23         ; >> Call Site 1 <<
	.uleb128 Ltmp1861-Ltmp1858              ;   Call between Ltmp1858 and Ltmp1861
	.uleb128 Ltmp1862-Lfunc_begin23         ;     jumps to Ltmp1862
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1863-Lfunc_begin23         ; >> Call Site 2 <<
	.uleb128 Ltmp1870-Ltmp1863              ;   Call between Ltmp1863 and Ltmp1870
	.uleb128 Ltmp1871-Lfunc_begin23         ;     jumps to Ltmp1871
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1870-Lfunc_begin23         ; >> Call Site 3 <<
	.uleb128 Ltmp1872-Ltmp1870              ;   Call between Ltmp1870 and Ltmp1872
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1872-Lfunc_begin23         ; >> Call Site 4 <<
	.uleb128 Ltmp1873-Ltmp1872              ;   Call between Ltmp1872 and Ltmp1873
	.uleb128 Ltmp1874-Lfunc_begin23         ;     jumps to Ltmp1874
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1873-Lfunc_begin23         ; >> Call Site 5 <<
	.uleb128 Lfunc_end23-Ltmp1873           ;   Call between Ltmp1873 and Lfunc_end23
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
Ltmp2087:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2087
Lttbase23:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tsp_fast_timer_stop
_tsp_fast_timer_stop:                   ; @tsp_fast_timer_stop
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
	adrp	x19, _gFastTimer@PAGE
	ldr	x0, [x19, _gFastTimer@PAGEOFF]
	cbz	x0, LBB37_2
; %bb.1:
	bl	_dispatch_source_cancel
	ldr	x0, [x19, _gFastTimer@PAGEOFF]
	str	xzr, [x19, _gFastTimer@PAGEOFF]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2088
	brk	#0xc471
Ltmp2088:
	b	_objc_release
LBB37_2:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tsp_release_pending
_tsp_release_pending:                   ; @tsp_release_pending
Lfunc_begin24:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception24
; %bb.0:
	pacibsp
	sub	sp, sp, #144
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
	mov	x19, x0
	bl	_objc_retain
Lloh2302:
	adrp	x0, _gMachine@PAGE
Lloh2303:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_pending_down
	adrp	x8, _gPendingDown@PAGE
	ldrb	w27, [x8, _gPendingDown@PAGEOFF]
	tbnz	w27, #0, LBB38_2
; %bb.1:
	cbz	w0, LBB38_28
LBB38_2:
Lloh2304:
	adrp	x9, _gPendingUx@PAGE
Lloh2305:
	ldr	d8, [x9, _gPendingUx@PAGEOFF]
Lloh2306:
	adrp	x9, _gPendingUy@PAGE
Lloh2307:
	ldr	d9, [x9, _gPendingUy@PAGEOFF]
	strb	wzr, [x8, _gPendingDown@PAGEOFF]
Ltmp1875:
Lloh2308:
	adrp	x0, l__unnamed_cfstring_.743@PAGE
Lloh2309:
	add	x0, x0, l__unnamed_cfstring_.743@PAGEOFF
Lloh2310:
	adrp	x2, l__unnamed_cfstring_.667@PAGE
Lloh2311:
	add	x2, x2, l__unnamed_cfstring_.667@PAGEOFF
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov	w1, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	bl	_touchinject_phase
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1876:
; %bb.3:
	mov	x20, x0
Lloh2312:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh2313:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Ltmp1877:
Lloh2314:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh2315:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1878:
; %bb.4:
	mov	x21, x0
Lloh2316:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh2317:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
Ltmp1879:
	mov	x1, x25
	bl	_objc_msgSend
Ltmp1880:
; %bb.5:
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
	tbz	w22, #0, LBB38_7
; %bb.6:
	mov	x21, #0                         ; =0x0
	mov	w23, #1                         ; =0x1
	b	LBB38_25
LBB38_7:
Ltmp1881:
Lloh2318:
	adrp	x2, l__unnamed_cfstring_.524@PAGE
Lloh2319:
	add	x2, x2, l__unnamed_cfstring_.524@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1882:
; %bb.8:
	mov	x22, x0
Lloh2320:
	adrp	x8, l__unnamed_cfstring_.837@PAGE
Lloh2321:
	add	x8, x8, l__unnamed_cfstring_.837@PAGEOFF
	cmp	x0, #0
	csel	x21, x8, x0, eq
	mov	x0, x21
	bl	_objc_retain
	mov	x0, x22
	bl	_objc_release
Ltmp1884:
Lloh2322:
	adrp	x0, l__unnamed_cfstring_.840@PAGE
Lloh2323:
	add	x0, x0, l__unnamed_cfstring_.840@PAGEOFF
Lloh2324:
	adrp	x2, l__unnamed_cfstring_.667@PAGE
Lloh2325:
	add	x2, x2, l__unnamed_cfstring_.667@PAGEOFF
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov	w1, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	bl	_touchinject_phase
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1885:
; %bb.9:
Ltmp1886:
	mov	x22, x0
Lloh2326:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh2327:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1887:
; %bb.10:
Ltmp1888:
	mov	x24, x0
	mov	x1, x25
	bl	_objc_msgSend
Ltmp1889:
; %bb.11:
	mov	x26, x0
	mov	x0, x24
	bl	_objc_release
	tbz	w26, #0, LBB38_13
; %bb.12:
	mov	w23, #1                         ; =0x1
	b	LBB38_24
LBB38_13:
Ltmp1890:
Lloh2328:
	adrp	x2, l__unnamed_cfstring_.524@PAGE
Lloh2329:
	add	x2, x2, l__unnamed_cfstring_.524@PAGEOFF
	mov	x0, x22
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1891:
; %bb.14:
	mov	x26, x0
	cmp	x0, #0
	csel	x24, x21, x0, eq
	mov	x0, x24
	bl	_objc_retain
	mov	x0, x21
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	adrp	x8, _gUpFails@PAGE
	ldr	x9, [x8, _gUpFails@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gUpFails@PAGEOFF]
Ltmp1893:
	mov	x0, #0                          ; =0x0
	bl	_touchinject_cancel_all
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1894:
; %bb.15:
Ltmp1895:
	mov	x22, x0
Lloh2330:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh2331:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1896:
; %bb.16:
Ltmp1897:
	mov	x21, x0
	mov	x1, x25
	bl	_objc_msgSend
Ltmp1898:
; %bb.17:
	mov	x25, x0
	mov	x0, x21
	bl	_objc_release
	cbz	w25, LBB38_19
; %bb.18:
	adrp	x8, _gResidualReleases@PAGE
	ldr	x9, [x8, _gResidualReleases@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gResidualReleases@PAGEOFF]
	mov	w23, #1                         ; =0x1
	b	LBB38_23
LBB38_19:
	adrp	x8, _gFailures@PAGE
	ldr	x9, [x8, _gFailures@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gFailures@PAGEOFF]
Ltmp1900:
Lloh2332:
	adrp	x2, l__unnamed_cfstring_.524@PAGE
Lloh2333:
	add	x2, x2, l__unnamed_cfstring_.524@PAGEOFF
	mov	x0, x22
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1901:
; %bb.20:
	mov	x23, x0
Lloh2334:
	adrp	x8, l__unnamed_cfstring_.843@PAGE
Lloh2335:
	add	x8, x8, l__unnamed_cfstring_.843@PAGEOFF
	cmp	x0, #0
	csel	x21, x8, x0, eq
	mov	x0, x21
	bl	_objc_retain
	mov	x0, x23
	bl	_objc_release
Lloh2336:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh2337:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh2338:
	adrp	x8, l__unnamed_cfstring_.518@PAGE
Lloh2339:
	add	x8, x8, l__unnamed_cfstring_.518@PAGEOFF
	cmp	x19, #0
	csel	x23, x8, x19, eq
Lloh2340:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.593@PAGE
Lloh2341:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.593@PAGEOFF]
Ltmp1902:
	stp	x24, x21, [sp, #8]
	str	x23, [sp]
Lloh2342:
	adrp	x2, l__unnamed_cfstring_.846@PAGE
Lloh2343:
	add	x2, x2, l__unnamed_cfstring_.846@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1903:
; %bb.21:
	adrp	x25, _gLastError@PAGE
	ldr	x8, [x25, _gLastError@PAGEOFF]
	str	x0, [x25, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x8, [x25, _gLastError@PAGEOFF]
Ltmp1904:
	stp	x23, x8, [sp]
Lloh2344:
	adrp	x0, l__unnamed_cfstring_.849@PAGE
Lloh2345:
	add	x0, x0, l__unnamed_cfstring_.849@PAGEOFF
	bl	_rl_log
Ltmp1905:
; %bb.22:
	mov	x0, x21
	bl	_objc_release
	mov	w23, #0                         ; =0x0
LBB38_23:
	mov	x21, x24
LBB38_24:
	mov	x0, x22
	bl	_objc_release
LBB38_25:
	mov	x0, x20
	bl	_objc_release
	and	w8, w27, w23
	cmp	w8, #1
	b.ne	LBB38_27
; %bb.26:
Lloh2346:
	adrp	x8, _gUps@PAGE
	ldr	x9, [x8, _gUps@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gUps@PAGEOFF]
Lloh2347:
	adrp	x8, _gCancels@PAGE
	ldr	x9, [x8, _gCancels@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gCancels@PAGEOFF]
Lloh2348:
	adrp	x8, l__unnamed_cfstring_.518@PAGE
Lloh2349:
	add	x8, x8, l__unnamed_cfstring_.518@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
	stp	d8, d9, [sp, #8]
	str	x8, [sp]
Lloh2350:
	adrp	x0, l__unnamed_cfstring_.858@PAGE
Lloh2351:
	add	x0, x0, l__unnamed_cfstring_.858@PAGEOFF
	bl	_rl_log
LBB38_27:
	adrp	x8, _gLastRecord@PAGE
	ldr	x0, [x8, _gLastRecord@PAGEOFF]
	str	xzr, [x8, _gLastRecord@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gLastDownAt@PAGE
	str	xzr, [x8, _gLastDownAt@PAGEOFF]
	mov	x0, x21
	bl	_objc_release
LBB38_28:
	mov	x0, x19
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	add	sp, sp, #144
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2089
	brk	#0xc471
Ltmp2089:
	b	_objc_release
LBB38_29:
Ltmp1906:
	b	LBB38_31
LBB38_30:
Ltmp1899:
LBB38_31:
	mov	x20, x0
	mov	x21, x24
	b	LBB38_34
LBB38_32:
Ltmp1892:
	mov	x20, x0
	b	LBB38_34
LBB38_33:
Ltmp1883:
	mov	x20, x0
	mov	x21, #0                         ; =0x0
LBB38_34:
	cmp	w1, #1
	b.ne	LBB38_39
; %bb.35:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh2352:
	adrp	x8, _gFailures@PAGE
	ldr	x9, [x8, _gFailures@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gFailures@PAGEOFF]
Lloh2353:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh2354:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh2355:
	adrp	x8, l__unnamed_cfstring_.518@PAGE
Lloh2356:
	add	x8, x8, l__unnamed_cfstring_.518@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
Lloh2357:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.593@PAGE
Lloh2358:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.593@PAGEOFF]
Ltmp1907:
	stp	x8, x20, [sp]
Lloh2359:
	adrp	x2, l__unnamed_cfstring_.852@PAGE
Lloh2360:
	add	x2, x2, l__unnamed_cfstring_.852@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1908:
; %bb.36:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp1909:
	str	x20, [sp]
Lloh2361:
	adrp	x0, l__unnamed_cfstring_.855@PAGE
Lloh2362:
	add	x0, x0, l__unnamed_cfstring_.855@PAGEOFF
	bl	_rl_log
Ltmp1910:
; %bb.37:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB38_27
LBB38_38:
Ltmp1911:
	mov	x20, x0
	bl	_objc_end_catch
LBB38_39:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2302, Lloh2303
	.loh AdrpAdd	Lloh2310, Lloh2311
	.loh AdrpAdd	Lloh2308, Lloh2309
	.loh AdrpLdr	Lloh2306, Lloh2307
	.loh AdrpAdrp	Lloh2304, Lloh2306
	.loh AdrpLdr	Lloh2304, Lloh2305
	.loh AdrpAdd	Lloh2314, Lloh2315
	.loh AdrpLdr	Lloh2312, Lloh2313
	.loh AdrpLdr	Lloh2316, Lloh2317
	.loh AdrpAdd	Lloh2318, Lloh2319
	.loh AdrpAdd	Lloh2324, Lloh2325
	.loh AdrpAdd	Lloh2322, Lloh2323
	.loh AdrpAdd	Lloh2320, Lloh2321
	.loh AdrpAdd	Lloh2326, Lloh2327
	.loh AdrpAdd	Lloh2328, Lloh2329
	.loh AdrpAdd	Lloh2330, Lloh2331
	.loh AdrpAdd	Lloh2332, Lloh2333
	.loh AdrpAdd	Lloh2342, Lloh2343
	.loh AdrpLdr	Lloh2340, Lloh2341
	.loh AdrpAdd	Lloh2338, Lloh2339
	.loh AdrpAdrp	Lloh2336, Lloh2338
	.loh AdrpLdr	Lloh2336, Lloh2337
	.loh AdrpAdd	Lloh2334, Lloh2335
	.loh AdrpAdd	Lloh2344, Lloh2345
	.loh AdrpAdd	Lloh2350, Lloh2351
	.loh AdrpAdd	Lloh2348, Lloh2349
	.loh AdrpAdrp	Lloh2347, Lloh2348
	.loh AdrpAdrp	Lloh2346, Lloh2347
	.loh AdrpAdd	Lloh2359, Lloh2360
	.loh AdrpLdr	Lloh2357, Lloh2358
	.loh AdrpAdd	Lloh2355, Lloh2356
	.loh AdrpAdrp	Lloh2353, Lloh2355
	.loh AdrpLdr	Lloh2353, Lloh2354
	.loh AdrpAdrp	Lloh2352, Lloh2353
	.loh AdrpAdd	Lloh2361, Lloh2362
Lfunc_end24:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table38:
Lexception24:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase24-Lttbaseref24
Lttbaseref24:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end24-Lcst_begin24
Lcst_begin24:
	.uleb128 Lfunc_begin24-Lfunc_begin24    ; >> Call Site 1 <<
	.uleb128 Ltmp1875-Lfunc_begin24         ;   Call between Lfunc_begin24 and Ltmp1875
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1875-Lfunc_begin24         ; >> Call Site 2 <<
	.uleb128 Ltmp1880-Ltmp1875              ;   Call between Ltmp1875 and Ltmp1880
	.uleb128 Ltmp1883-Lfunc_begin24         ;     jumps to Ltmp1883
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1880-Lfunc_begin24         ; >> Call Site 3 <<
	.uleb128 Ltmp1881-Ltmp1880              ;   Call between Ltmp1880 and Ltmp1881
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1881-Lfunc_begin24         ; >> Call Site 4 <<
	.uleb128 Ltmp1882-Ltmp1881              ;   Call between Ltmp1881 and Ltmp1882
	.uleb128 Ltmp1883-Lfunc_begin24         ;     jumps to Ltmp1883
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1882-Lfunc_begin24         ; >> Call Site 5 <<
	.uleb128 Ltmp1884-Ltmp1882              ;   Call between Ltmp1882 and Ltmp1884
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1884-Lfunc_begin24         ; >> Call Site 6 <<
	.uleb128 Ltmp1889-Ltmp1884              ;   Call between Ltmp1884 and Ltmp1889
	.uleb128 Ltmp1892-Lfunc_begin24         ;     jumps to Ltmp1892
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1889-Lfunc_begin24         ; >> Call Site 7 <<
	.uleb128 Ltmp1890-Ltmp1889              ;   Call between Ltmp1889 and Ltmp1890
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1890-Lfunc_begin24         ; >> Call Site 8 <<
	.uleb128 Ltmp1891-Ltmp1890              ;   Call between Ltmp1890 and Ltmp1891
	.uleb128 Ltmp1892-Lfunc_begin24         ;     jumps to Ltmp1892
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1891-Lfunc_begin24         ; >> Call Site 9 <<
	.uleb128 Ltmp1893-Ltmp1891              ;   Call between Ltmp1891 and Ltmp1893
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1893-Lfunc_begin24         ; >> Call Site 10 <<
	.uleb128 Ltmp1898-Ltmp1893              ;   Call between Ltmp1893 and Ltmp1898
	.uleb128 Ltmp1899-Lfunc_begin24         ;     jumps to Ltmp1899
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1898-Lfunc_begin24         ; >> Call Site 11 <<
	.uleb128 Ltmp1900-Ltmp1898              ;   Call between Ltmp1898 and Ltmp1900
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1900-Lfunc_begin24         ; >> Call Site 12 <<
	.uleb128 Ltmp1901-Ltmp1900              ;   Call between Ltmp1900 and Ltmp1901
	.uleb128 Ltmp1906-Lfunc_begin24         ;     jumps to Ltmp1906
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1901-Lfunc_begin24         ; >> Call Site 13 <<
	.uleb128 Ltmp1902-Ltmp1901              ;   Call between Ltmp1901 and Ltmp1902
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1902-Lfunc_begin24         ; >> Call Site 14 <<
	.uleb128 Ltmp1903-Ltmp1902              ;   Call between Ltmp1902 and Ltmp1903
	.uleb128 Ltmp1906-Lfunc_begin24         ;     jumps to Ltmp1906
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1903-Lfunc_begin24         ; >> Call Site 15 <<
	.uleb128 Ltmp1904-Ltmp1903              ;   Call between Ltmp1903 and Ltmp1904
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1904-Lfunc_begin24         ; >> Call Site 16 <<
	.uleb128 Ltmp1905-Ltmp1904              ;   Call between Ltmp1904 and Ltmp1905
	.uleb128 Ltmp1906-Lfunc_begin24         ;     jumps to Ltmp1906
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1905-Lfunc_begin24         ; >> Call Site 17 <<
	.uleb128 Ltmp1907-Ltmp1905              ;   Call between Ltmp1905 and Ltmp1907
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1907-Lfunc_begin24         ; >> Call Site 18 <<
	.uleb128 Ltmp1908-Ltmp1907              ;   Call between Ltmp1907 and Ltmp1908
	.uleb128 Ltmp1911-Lfunc_begin24         ;     jumps to Ltmp1911
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1908-Lfunc_begin24         ; >> Call Site 19 <<
	.uleb128 Ltmp1909-Ltmp1908              ;   Call between Ltmp1908 and Ltmp1909
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1909-Lfunc_begin24         ; >> Call Site 20 <<
	.uleb128 Ltmp1910-Ltmp1909              ;   Call between Ltmp1909 and Ltmp1910
	.uleb128 Ltmp1911-Lfunc_begin24         ;     jumps to Ltmp1911
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1910-Lfunc_begin24         ; >> Call Site 21 <<
	.uleb128 Lfunc_end24-Ltmp1910           ;   Call between Ltmp1910 and Lfunc_end24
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
Ltmp2090:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2090
Lttbase24:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tsp_apply_button_style
lCPI39_0:
	.quad	0x3fc3333333333333              ; double 0.14999999999999999
lCPI39_1:
	.quad	0x3fe28f5c28f5c28f              ; double 0.57999999999999996
lCPI39_2:
	.quad	0x3fe199999999999a              ; double 0.55000000000000004
lCPI39_3:
	.quad	0x3fdccccccccccccd              ; double 0.45000000000000001
lCPI39_4:
	.quad	0x3fe8f5c28f5c28f6              ; double 0.78000000000000003
lCPI39_5:
	.quad	0x3fc70a3d70a3d70a              ; double 0.17999999999999999
lCPI39_6:
	.quad	0x3fc47ae147ae147b              ; double 0.16
lCPI39_7:
	.quad	0x3fcc28f5c28f5c29              ; double 0.22
lCPI39_8:
	.quad	0x3fe0a3d70a3d70a4              ; double 0.52000000000000002
lCPI39_9:
	.quad	0x3fb999999999999a              ; double 0.10000000000000001
lCPI39_10:
	.quad	0x3fe3d70a3d70a3d7              ; double 0.62
lCPI39_11:
	.quad	0x3fc851eb851eb852              ; double 0.19
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_tsp_apply_button_style:                ; @tsp_apply_button_style
Lfunc_begin25:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception25
; %bb.0:
	pacibsp
	stp	d13, d12, [sp, #-112]!          ; 16-byte Folded Spill
	stp	d11, d10, [sp, #16]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -72
	.cfi_offset b9, -80
	.cfi_offset b10, -88
	.cfi_offset b11, -96
	.cfi_offset b12, -104
	.cfi_offset b13, -112
	adrp	x22, _gButtonView@PAGE
	ldr	x8, [x22, _gButtonView@PAGEOFF]
	adrp	x21, _gButtonLabel@PAGE
	ldr	x9, [x21, _gButtonLabel@PAGEOFF]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	b.ne	LBB39_2
; %bb.1:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #16]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp], #112            ; 16-byte Folded Reload
	retab
LBB39_2:
Lloh2363:
	adrp	x19, _gLock@PAGE
Lloh2364:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh2365:
	adrp	x8, _gShared@PAGE
Lloh2366:
	add	x8, x8, _gShared@PAGEOFF
	ldp	w20, w24, [x8]
	ldr	w23, [x8, #8]
	mov	x0, x19
	bl	_pthread_mutex_unlock
Lloh2367:
	adrp	x8, _gCfg@PAGE+8
Lloh2368:
	ldr	d0, [x8, _gCfg@PAGEOFF+8]
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
	fmov	d11, #1.00000000
	fcmp	d0, d11
	fcsel	d1, d11, d0, gt
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x8, x9
Lloh2369:
	adrp	x8, lCPI39_0@PAGE
Lloh2370:
	ldr	d13, [x8, lCPI39_0@PAGEOFF]
	fccmp	d0, d13, #8, le
	fcsel	d12, d13, d1, mi
Lloh2371:
	adrp	x8, _gSpamFault@PAGE
	ldrb	w8, [x8, _gSpamFault@PAGEOFF]
	tbz	w8, #0, LBB39_4
; %bb.3:
Lloh2372:
	adrp	x19, l__unnamed_cfstring_.864@PAGE
Lloh2373:
	add	x19, x19, l__unnamed_cfstring_.864@PAGEOFF
Lloh2374:
	adrp	x8, lCPI39_1@PAGE
Lloh2375:
	ldr	d8, [x8, lCPI39_1@PAGEOFF]
Lloh2376:
	adrp	x8, lCPI39_2@PAGE
Lloh2377:
	ldr	d9, [x8, lCPI39_2@PAGEOFF]
	mov.16b	v10, v9
	b	LBB39_10
LBB39_4:
	cbz	w24, LBB39_6
; %bb.5:
Lloh2378:
	adrp	x19, l__unnamed_cfstring_.867@PAGE
Lloh2379:
	add	x19, x19, l__unnamed_cfstring_.867@PAGEOFF
Lloh2380:
	adrp	x8, lCPI39_3@PAGE
Lloh2381:
	ldr	d8, [x8, lCPI39_3@PAGEOFF]
Lloh2382:
	adrp	x8, lCPI39_4@PAGE
Lloh2383:
	ldr	d10, [x8, lCPI39_4@PAGEOFF]
Lloh2384:
	adrp	x8, lCPI39_5@PAGE
Lloh2385:
	ldr	d9, [x8, lCPI39_5@PAGEOFF]
	b	LBB39_10
LBB39_6:
	fmov	d9, #1.00000000
Lloh2386:
	adrp	x8, lCPI39_6@PAGE
Lloh2387:
	ldr	d8, [x8, lCPI39_6@PAGEOFF]
Lloh2388:
	adrp	x8, lCPI39_7@PAGE
Lloh2389:
	ldr	d10, [x8, lCPI39_7@PAGEOFF]
	cbnz	w23, LBB39_9
; %bb.7:
Ltmp1912:
Lloh2390:
	adrp	x0, _gMachine@PAGE
Lloh2391:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_spamming
Ltmp1913:
; %bb.8:
	cbz	w0, LBB39_16
LBB39_9:
Lloh2392:
	adrp	x19, l__unnamed_cfstring_.870@PAGE
Lloh2393:
	add	x19, x19, l__unnamed_cfstring_.870@PAGEOFF
LBB39_10:
	fadd	d0, d12, d13
	fminnm	d0, d0, d11
	cmp	w20, #0
	fcsel	d3, d12, d0, eq
Lloh2394:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.874@PAGE
Lloh2395:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.874@PAGEOFF]
Lloh2396:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.876@PAGE
Lloh2397:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.876@PAGEOFF]
Ltmp1914:
	mov.16b	v0, v9
	mov.16b	v1, v10
	mov.16b	v2, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1915:
; %bb.11:
	mov	x20, x0
	ldr	x0, [x22, _gButtonView@PAGEOFF]
Lloh2398:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.878@PAGE
Lloh2399:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.878@PAGEOFF]
Ltmp1916:
	mov	x2, x20
	bl	_objc_msgSend
Ltmp1917:
; %bb.12:
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x21, _gButtonLabel@PAGEOFF]
Lloh2400:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.880@PAGE
Lloh2401:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.880@PAGEOFF]
Ltmp1918:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1919:
; %bb.13:
Lloh2402:
	adrp	x8, _gCfg@PAGE
Lloh2403:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Lloh2404:
	adrp	x8, lCPI39_11@PAGE
Lloh2405:
	ldr	d1, [x8, lCPI39_11@PAGEOFF]
	fmul	d0, d0, d1
	fmov	d1, #26.00000000
	fminnm	d0, d0, d1
	fmov	d1, #11.00000000
	fmaxnm	d0, d0, d1
Lloh2406:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.881@PAGE
Lloh2407:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.881@PAGEOFF]
Lloh2408:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.883@PAGE
Lloh2409:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.883@PAGEOFF]
Ltmp1921:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1922:
; %bb.14:
	mov	x19, x0
	ldr	x0, [x21, _gButtonLabel@PAGEOFF]
Lloh2410:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.885@PAGE
Lloh2411:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.885@PAGEOFF]
Ltmp1923:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1924:
; %bb.15:
	mov	x0, x19
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #16]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp], #112            ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2091
	brk	#0xc471
Ltmp2091:
	b	_objc_release
LBB39_16:
	adrp	x8, lCPI39_9@PAGE
	cbz	w20, LBB39_18
; %bb.17:
Lloh2412:
	adrp	x19, l__unnamed_cfstring_.873@PAGE
Lloh2413:
	add	x19, x19, l__unnamed_cfstring_.873@PAGEOFF
	ldr	d8, [x8, lCPI39_9@PAGEOFF]
Lloh2414:
	adrp	x8, lCPI39_10@PAGE
Lloh2415:
	ldr	d10, [x8, lCPI39_10@PAGEOFF]
	b	LBB39_10
LBB39_18:
	fmov	d8, #1.00000000
Lloh2416:
	adrp	x19, l__unnamed_cfstring_.861@PAGE
Lloh2417:
	add	x19, x19, l__unnamed_cfstring_.861@PAGEOFF
Lloh2418:
	adrp	x9, lCPI39_8@PAGE
Lloh2419:
	ldr	d10, [x9, lCPI39_8@PAGEOFF]
	ldr	d9, [x8, lCPI39_9@PAGEOFF]
	b	LBB39_10
LBB39_19:
Ltmp1925:
	cmp	w1, #1
	b.ne	LBB39_21
	b	LBB39_22
LBB39_20:
Ltmp1920:
LBB39_21:
	cmp	w1, #1
	b.ne	LBB39_23
LBB39_22:
	bl	_objc_begin_catch
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #16]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp], #112            ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2092
	brk	#0xc471
Ltmp2092:
	b	_objc_end_catch
LBB39_23:
	bl	__Unwind_Resume
	.loh AdrpAdrp	Lloh2369, Lloh2371
	.loh AdrpLdr	Lloh2369, Lloh2370
	.loh AdrpLdr	Lloh2367, Lloh2368
	.loh AdrpAdd	Lloh2365, Lloh2366
	.loh AdrpAdd	Lloh2363, Lloh2364
	.loh AdrpLdr	Lloh2376, Lloh2377
	.loh AdrpAdrp	Lloh2374, Lloh2376
	.loh AdrpLdr	Lloh2374, Lloh2375
	.loh AdrpAdd	Lloh2372, Lloh2373
	.loh AdrpLdr	Lloh2384, Lloh2385
	.loh AdrpAdrp	Lloh2382, Lloh2384
	.loh AdrpLdr	Lloh2382, Lloh2383
	.loh AdrpAdrp	Lloh2380, Lloh2382
	.loh AdrpLdr	Lloh2380, Lloh2381
	.loh AdrpAdd	Lloh2378, Lloh2379
	.loh AdrpLdr	Lloh2388, Lloh2389
	.loh AdrpAdrp	Lloh2386, Lloh2388
	.loh AdrpLdr	Lloh2386, Lloh2387
	.loh AdrpAdd	Lloh2390, Lloh2391
	.loh AdrpAdd	Lloh2392, Lloh2393
	.loh AdrpLdr	Lloh2396, Lloh2397
	.loh AdrpAdrp	Lloh2394, Lloh2396
	.loh AdrpLdr	Lloh2394, Lloh2395
	.loh AdrpLdr	Lloh2398, Lloh2399
	.loh AdrpLdr	Lloh2400, Lloh2401
	.loh AdrpLdr	Lloh2408, Lloh2409
	.loh AdrpAdrp	Lloh2406, Lloh2408
	.loh AdrpLdr	Lloh2406, Lloh2407
	.loh AdrpAdrp	Lloh2404, Lloh2406
	.loh AdrpLdr	Lloh2404, Lloh2405
	.loh AdrpAdrp	Lloh2402, Lloh2404
	.loh AdrpLdr	Lloh2402, Lloh2403
	.loh AdrpLdr	Lloh2410, Lloh2411
	.loh AdrpLdr	Lloh2414, Lloh2415
	.loh AdrpAdd	Lloh2412, Lloh2413
	.loh AdrpLdr	Lloh2418, Lloh2419
	.loh AdrpAdd	Lloh2416, Lloh2417
Lfunc_end25:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table39:
Lexception25:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase25-Lttbaseref25
Lttbaseref25:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end25-Lcst_begin25
Lcst_begin25:
	.uleb128 Lfunc_begin25-Lfunc_begin25    ; >> Call Site 1 <<
	.uleb128 Ltmp1912-Lfunc_begin25         ;   Call between Lfunc_begin25 and Ltmp1912
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1912-Lfunc_begin25         ; >> Call Site 2 <<
	.uleb128 Ltmp1917-Ltmp1912              ;   Call between Ltmp1912 and Ltmp1917
	.uleb128 Ltmp1920-Lfunc_begin25         ;     jumps to Ltmp1920
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1917-Lfunc_begin25         ; >> Call Site 3 <<
	.uleb128 Ltmp1918-Ltmp1917              ;   Call between Ltmp1917 and Ltmp1918
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1918-Lfunc_begin25         ; >> Call Site 4 <<
	.uleb128 Ltmp1919-Ltmp1918              ;   Call between Ltmp1918 and Ltmp1919
	.uleb128 Ltmp1920-Lfunc_begin25         ;     jumps to Ltmp1920
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1921-Lfunc_begin25         ; >> Call Site 5 <<
	.uleb128 Ltmp1924-Ltmp1921              ;   Call between Ltmp1921 and Ltmp1924
	.uleb128 Ltmp1925-Lfunc_begin25         ;     jumps to Ltmp1925
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1924-Lfunc_begin25         ; >> Call Site 6 <<
	.uleb128 Lfunc_end25-Ltmp1924           ;   Call between Ltmp1924 and Lfunc_end25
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
Ltmp2093:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2093
Lttbase25:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tsp_idle_timer_start
_tsp_idle_timer_start:                  ; @tsp_idle_timer_start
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
	adrp	x21, _gIdleTimer@PAGE
	ldr	x8, [x21, _gIdleTimer@PAGEOFF]
	adrp	x9, _gInstalled@PAGE
	ldrb	w9, [x9, _gInstalled@PAGEOFF]
Lloh2420:
	adrp	x10, _g_rl_ready@GOTPAGE
Lloh2421:
	ldr	x10, [x10, _g_rl_ready@GOTPAGEOFF]
Lloh2422:
	adrp	x11, _g_inj_ready@GOTPAGE
Lloh2423:
	ldr	x11, [x11, _g_inj_ready@GOTPAGEOFF]
Lloh2424:
	ldr	w10, [x10]
Lloh2425:
	ldr	w11, [x11]
	cmp	x8, #0
	ccmp	w9, #0, #4, eq
	ccmp	w10, #0, #4, ne
	ccmp	w11, #0, #4, ne
	b.ne	LBB40_2
; %bb.1:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB40_2:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh2426:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh2427:
	ldr	x0, [x0, __dispatch_source_type_timer@GOTPAGEOFF]
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, x20
	bl	_dispatch_source_create
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
	cbz	x19, LBB40_4
; %bb.3:
	mov	x0, #0                          ; =0x0
	mov	w1, #45696                      ; =0xb280
	movk	w1, #3814, lsl #16
	bl	_dispatch_time
	mov	x1, x0
	mov	x0, x19
	mov	w2, #45696                      ; =0xb280
	movk	w2, #3814, lsl #16
	mov	w3, #61568                      ; =0xf080
	movk	w3, #762, lsl #16
	bl	_dispatch_source_set_timer
Lloh2428:
	adrp	x0, ___block_literal_global.890@PAGE
Lloh2429:
	add	x0, x0, ___block_literal_global.890@PAGEOFF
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
	ldr	x0, [x21, _gIdleTimer@PAGEOFF]
	str	x19, [x21, _gIdleTimer@PAGEOFF]
	b	LBB40_5
LBB40_4:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh2430:
	adrp	x9, l__unnamed_cfstring_.888@PAGE
Lloh2431:
	add	x9, x9, l__unnamed_cfstring_.888@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
LBB40_5:
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2094
	brk	#0xc471
Ltmp2094:
	b	_objc_release
	.loh AdrpLdrGotLdr	Lloh2422, Lloh2423, Lloh2425
	.loh AdrpLdrGotLdr	Lloh2420, Lloh2421, Lloh2424
	.loh AdrpLdrGot	Lloh2426, Lloh2427
	.loh AdrpAdd	Lloh2428, Lloh2429
	.loh AdrpAdd	Lloh2430, Lloh2431
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __tsp_idle_timer_start_block_invoke
___tsp_idle_timer_start_block_invoke:   ; @__tsp_idle_timer_start_block_invoke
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
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB41_14
; %bb.1:
Lloh2432:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh2433:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh2434:
	ldr	w8, [x8]
Lloh2435:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh2436:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh2437:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB41_3
; %bb.2:
	bl	_tsp_idle_timer_stop
	bl	_tsp_fast_timer_stop
Lloh2438:
	adrp	x19, _gLock@PAGE
Lloh2439:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh2440:
	adrp	x8, _gShared@PAGE
Lloh2441:
	add	x8, x8, _gShared@PAGEOFF
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x8]
	stp	q0, q0, [x8, #32]
	stp	q0, q0, [x8, #64]
	stp	q0, q0, [x8, #96]
	stp	q0, q0, [x8, #128]
	str	xzr, [x8, #160]
	mov	x0, x19
	bl	_pthread_mutex_unlock
Lloh2442:
	adrp	x8, _gPassThrough@PAGE
Lloh2443:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	wzr, [x8]
Lloh2444:
	adrp	x0, _gMachine@PAGE
Lloh2445:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_end
Lloh2446:
	adrp	x8, _gSessionActive@PAGE
	strb	wzr, [x8, _gSessionActive@PAGEOFF]
Lloh2447:
	adrp	x8, _gSimulated@PAGE
	strb	wzr, [x8, _gSimulated@PAGEOFF]
Lloh2448:
	adrp	x8, _gPendingDown@PAGE
	strb	wzr, [x8, _gPendingDown@PAGEOFF]
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2095
	brk	#0xc471
Ltmp2095:
	b	_tsp_button_retire
LBB41_3:
	bl	_tsp_drop_stale_button
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w8, [x8, _gEnabledPref@PAGEOFF]
	tbz	w8, #0, LBB41_15
; %bb.4:
	adrp	x19, _gButtonWin@PAGE
	ldr	x8, [x19, _gButtonWin@PAGEOFF]
	cbnz	x8, LBB41_6
; %bb.5:
	mov	w0, #1                          ; =0x1
	bl	_tsp_button_show
	cbz	w0, LBB41_14
LBB41_6:
	adrp	x20, _gSessionActive@PAGE
	ldrb	w8, [x20, _gSessionActive@PAGEOFF]
	tbnz	w8, #0, LBB41_11
; %bb.7:
Lloh2449:
	adrp	x0, _gMachine@PAGE
Lloh2450:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_holding
	cbnz	w0, LBB41_10
; %bb.8:
	bl	_tsp_refresh_geometry
	ldr	x8, [x19, _gButtonWin@PAGEOFF]
	cbz	x8, LBB41_10
; %bb.9:
	bl	_tsp_layout_button
LBB41_10:
	ldrb	w8, [x20, _gSessionActive@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB41_14
LBB41_11:
Lloh2451:
	adrp	x20, _gLock@PAGE
Lloh2452:
	add	x20, x20, _gLock@PAGEOFF
	mov	x0, x20
	bl	_pthread_mutex_lock
Lloh2453:
	adrp	x8, _gShared@PAGE
Lloh2454:
	add	x8, x8, _gShared@PAGEOFF
	ldr	w19, [x8, #160]
	ldr	w21, [x8]
	ldr	w22, [x8, #12]
	mov	x0, x20
	bl	_pthread_mutex_unlock
	cbz	w22, LBB41_13
; %bb.12:
	bl	_CACurrentMediaTime
Lloh2455:
	adrp	x8, _gSimulatedUntil@PAGE
Lloh2456:
	ldr	d1, [x8, _gSimulatedUntil@PAGEOFF]
	fcmp	d0, d1
	b.ge	LBB41_16
LBB41_13:
	cbz	w21, LBB41_17
LBB41_14:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB41_15:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2096
	brk	#0xc471
Ltmp2096:
	b	_tsp_idle_timer_stop
LBB41_16:
Lloh2457:
	adrp	x1, l__unnamed_cfstring_.893@PAGE
Lloh2458:
	add	x1, x1, l__unnamed_cfstring_.893@PAGEOFF
	b	LBB41_18
LBB41_17:
Lloh2459:
	adrp	x1, l__unnamed_cfstring_.896@PAGE
Lloh2460:
	add	x1, x1, l__unnamed_cfstring_.896@PAGEOFF
LBB41_18:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2097
	brk	#0xc471
Ltmp2097:
	b	_tsp_end_session
	.loh AdrpLdrGotLdr	Lloh2435, Lloh2436, Lloh2437
	.loh AdrpLdrGotLdr	Lloh2432, Lloh2433, Lloh2434
	.loh AdrpAdrp	Lloh2447, Lloh2448
	.loh AdrpAdrp	Lloh2446, Lloh2447
	.loh AdrpAdd	Lloh2444, Lloh2445
	.loh AdrpAdd	Lloh2442, Lloh2443
	.loh AdrpAdd	Lloh2440, Lloh2441
	.loh AdrpAdd	Lloh2438, Lloh2439
	.loh AdrpAdd	Lloh2449, Lloh2450
	.loh AdrpAdd	Lloh2453, Lloh2454
	.loh AdrpAdd	Lloh2451, Lloh2452
	.loh AdrpLdr	Lloh2455, Lloh2456
	.loh AdrpAdd	Lloh2457, Lloh2458
	.loh AdrpAdd	Lloh2459, Lloh2460
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tsp_idle_timer_stop
_tsp_idle_timer_stop:                   ; @tsp_idle_timer_stop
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
	adrp	x19, _gIdleTimer@PAGE
	ldr	x0, [x19, _gIdleTimer@PAGEOFF]
	cbz	x0, LBB42_2
; %bb.1:
	bl	_dispatch_source_cancel
	ldr	x0, [x19, _gIdleTimer@PAGEOFF]
	str	xzr, [x19, _gIdleTimer@PAGEOFF]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2098
	brk	#0xc471
Ltmp2098:
	b	_objc_release
LBB42_2:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tsp_button_retire
_tsp_button_retire:                     ; @tsp_button_retire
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
	adrp	x19, _gButtonWin@PAGE
	ldr	x0, [x19, _gButtonWin@PAGEOFF]
	cbz	x0, LBB43_2
; %bb.1:
	bl	_tsp_retire_object
LBB43_2:
	adrp	x20, _gButtonView@PAGE
	ldr	x0, [x20, _gButtonView@PAGEOFF]
	cbz	x0, LBB43_4
; %bb.3:
	bl	_tsp_retire_object
LBB43_4:
	adrp	x21, _gButtonLabel@PAGE
	ldr	x0, [x21, _gButtonLabel@PAGEOFF]
	cbz	x0, LBB43_6
; %bb.5:
	bl	_tsp_retire_object
LBB43_6:
	ldr	x0, [x19, _gButtonWin@PAGEOFF]
	str	xzr, [x19, _gButtonWin@PAGEOFF]
	bl	_objc_release
	ldr	x0, [x20, _gButtonView@PAGEOFF]
	str	xzr, [x20, _gButtonView@PAGEOFF]
	bl	_objc_release
	ldr	x0, [x21, _gButtonLabel@PAGEOFF]
	str	xzr, [x21, _gButtonLabel@PAGEOFF]
	bl	_objc_release
Lloh2461:
	adrp	x8, _gButtonShown@PAGE
	strb	wzr, [x8, _gButtonShown@PAGEOFF]
Lloh2462:
	adrp	x8, _gButtonWindowSBpid@PAGE
	str	xzr, [x8, _gButtonWindowSBpid@PAGEOFF]
Lloh2463:
	adrp	x8, _gWindowModeKnown@PAGE
	strb	wzr, [x8, _gWindowModeKnown@PAGEOFF]
Lloh2464:
	adrp	x19, _gLock@PAGE
Lloh2465:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
	adrp	x8, _gShared@PAGE+72
	str	wzr, [x8, _gShared@PAGEOFF+72]
	mov	x0, x19
	bl	_pthread_mutex_unlock
Lloh2466:
	adrp	x8, _gPassThrough@PAGE
Lloh2467:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	wzr, [x8]
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh2466, Lloh2467
	.loh AdrpAdd	Lloh2464, Lloh2465
	.loh AdrpAdrp	Lloh2462, Lloh2463
	.loh AdrpAdrp	Lloh2461, Lloh2462
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tsp_retire_object
_tsp_retire_object:                     ; @tsp_retire_object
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
	cbnz	x0, LBB44_2
; %bb.1:
Lloh2468:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.597@PAGE
Lloh2469:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.597@PAGEOFF]
Lloh2470:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.599@PAGE
Lloh2471:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.599@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, _gRetiredProxies@PAGEOFF]
	str	x0, [x20, _gRetiredProxies@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
LBB44_2:
Lloh2472:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.613@PAGE
Lloh2473:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.613@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2099
	brk	#0xc471
Ltmp2099:
	b	_objc_release
	.loh AdrpLdr	Lloh2470, Lloh2471
	.loh AdrpAdrp	Lloh2468, Lloh2470
	.loh AdrpLdr	Lloh2468, Lloh2469
	.loh AdrpLdr	Lloh2472, Lloh2473
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tsp_active_scene
_tsp_active_scene:                      ; @tsp_active_scene
Lfunc_begin26:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception26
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
Lloh2474:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2475:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2476:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh2477:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.912@PAGE
Lloh2478:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.912@PAGEOFF]
Lloh2479:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.914@PAGE
Lloh2480:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.914@PAGEOFF]
Ltmp1926:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1927:
; %bb.1:
Ltmp1928:
	mov	x19, x0
Lloh2481:
	adrp	x0, l__unnamed_cfstring_.929@PAGE
Lloh2482:
	add	x0, x0, l__unnamed_cfstring_.929@PAGEOFF
	bl	_NSSelectorFromString
	mov	x1, x0
Ltmp1929:
; %bb.2:
Ltmp1930:
	mov	x0, x19
	bl	_objc_opt_respondsToSelector
Ltmp1931:
; %bb.3:
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.603@PAGE
	str	x19, [sp, #8]                   ; 8-byte Folded Spill
	tbz	w0, #0, LBB45_26
; %bb.4:
Ltmp1933:
Lloh2483:
	adrp	x0, l__unnamed_cfstring_.929@PAGE
Lloh2484:
	add	x0, x0, l__unnamed_cfstring_.929@PAGEOFF
	bl	_NSSelectorFromString
Ltmp1934:
; %bb.5:
	mov	x2, x0
Lloh2485:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.931@PAGE
Lloh2486:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.931@PAGEOFF]
Ltmp1935:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1936:
; %bb.6:
	mov	x28, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_.603@PAGEOFF]
Ltmp1938:
Lloh2487:
	adrp	x0, l__unnamed_nsarray_.940@PAGE
Lloh2488:
	add	x0, x0, l__unnamed_nsarray_.940@PAGEOFF
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1939:
; %bb.7:
	mov	x24, x0
	cbz	x0, LBB45_24
; %bb.8:
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
Lloh2489:
	adrp	x25, l__unnamed_nsarray_.940@PAGE
Lloh2490:
	add	x25, x25, l__unnamed_nsarray_.940@PAGEOFF
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.941@PAGE
LBB45_9:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB45_10 Depth 2
	mov	x27, #0                         ; =0x0
LBB45_10:                               ;   Parent Loop BB45_9 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB45_12
; %bb.11:                               ;   in Loop: Header=BB45_10 Depth=2
Ltmp1941:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp1942:
LBB45_12:                               ;   in Loop: Header=BB45_10 Depth=2
	ldr	x8, [sp, #104]
	add	x8, x8, x27, lsl #3
	ldr	x0, [x8]
Ltmp1944:
	bl	_NSSelectorFromString
Ltmp1945:
; %bb.13:                               ;   in Loop: Header=BB45_10 Depth=2
	cbz	x28, LBB45_21
; %bb.14:                               ;   in Loop: Header=BB45_10 Depth=2
Ltmp1946:
	mov	x21, x0
	mov	x0, x28
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp1947:
; %bb.15:                               ;   in Loop: Header=BB45_10 Depth=2
	tbz	w0, #0, LBB45_21
; %bb.16:                               ;   in Loop: Header=BB45_10 Depth=2
Ltmp1949:
	mov	x0, x28
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1950:
; %bb.17:                               ;   in Loop: Header=BB45_10 Depth=2
	mov	x21, x0
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.941@PAGEOFF]
Ltmp1951:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1952:
; %bb.18:                               ;   in Loop: Header=BB45_10 Depth=2
Ltmp1953:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp1954:
; %bb.19:                               ;   in Loop: Header=BB45_10 Depth=2
	tbnz	w0, #0, LBB45_50
; %bb.20:                               ;   in Loop: Header=BB45_10 Depth=2
Ltmp1956:
	mov	x0, x21
	bl	_objc_release
Ltmp1957:
LBB45_21:                               ;   in Loop: Header=BB45_10 Depth=2
	add	x27, x27, #1
	cmp	x24, x27
	b.ne	LBB45_10
; %bb.22:                               ;   in Loop: Header=BB45_9 Depth=1
Ltmp1958:
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x25
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1959:
; %bb.23:                               ;   in Loop: Header=BB45_9 Depth=1
	mov	x24, x0
	cbnz	x0, LBB45_9
LBB45_24:
Ltmp1961:
	mov	x0, x28
	bl	_objc_release
Ltmp1962:
; %bb.25:
	ldr	x19, [sp, #8]                   ; 8-byte Folded Reload
LBB45_26:
Ltmp1963:
Lloh2491:
	adrp	x0, l__unnamed_cfstring_.944@PAGE
Lloh2492:
	add	x0, x0, l__unnamed_cfstring_.944@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp1964:
; %bb.27:
	mov	x22, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh2493:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.946@PAGE
Lloh2494:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.946@PAGEOFF]
Ltmp1966:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1967:
; %bb.28:
	mov	x28, x0
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.603@PAGEOFF]
Ltmp1968:
	add	x2, sp, #32
	add	x3, sp, #160
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1969:
; %bb.29:
	mov	x24, x0
	cbz	x0, LBB45_49
; %bb.30:
	mov	x21, x28
	str	xzr, [sp, #24]                  ; 8-byte Folded Spill
	ldr	x8, [sp, #48]
	ldr	x28, [x8]
	mov	x23, #-1                        ; =0xffffffffffffffff
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.941@PAGE
LBB45_31:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB45_32 Depth 2
	mov	x20, #0                         ; =0x0
Lloh2495:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.948@PAGE
Lloh2496:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.948@PAGEOFF]
LBB45_32:                               ;   Parent Loop BB45_31 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB45_34
; %bb.33:                               ;   in Loop: Header=BB45_32 Depth=2
Ltmp1971:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp1972:
LBB45_34:                               ;   in Loop: Header=BB45_32 Depth=2
	ldr	x8, [sp, #40]
	add	x8, x8, x20, lsl #3
	ldr	x26, [x8]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.941@PAGEOFF]
Ltmp1973:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1974:
; %bb.35:                               ;   in Loop: Header=BB45_32 Depth=2
Ltmp1975:
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
Ltmp1976:
; %bb.36:                               ;   in Loop: Header=BB45_32 Depth=2
	tbz	w0, #0, LBB45_45
; %bb.37:                               ;   in Loop: Header=BB45_32 Depth=2
	cbz	x22, LBB45_40
; %bb.38:                               ;   in Loop: Header=BB45_32 Depth=2
Ltmp1978:
	mov	x0, x26
	mov	x1, x22
	bl	_objc_opt_isKindOfClass
Ltmp1979:
; %bb.39:                               ;   in Loop: Header=BB45_32 Depth=2
	mov	x27, x0
	b	LBB45_41
LBB45_40:                               ;   in Loop: Header=BB45_32 Depth=2
	mov	w27, #0                         ; =0x0
LBB45_41:                               ;   in Loop: Header=BB45_32 Depth=2
Ltmp1980:
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
Ltmp1981:
; %bb.42:                               ;   in Loop: Header=BB45_32 Depth=2
	tst	w27, #0x1
	mov	w8, #2                          ; =0x2
	csel	x8, x8, xzr, ne
	cmp	x0, #0
	cinc	x27, x8, eq
	cmp	x27, x23
	b.le	LBB45_45
; %bb.43:                               ;   in Loop: Header=BB45_32 Depth=2
	mov	x0, x26
	bl	_objc_retain
Ltmp1983:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1984:
; %bb.44:                               ;   in Loop: Header=BB45_32 Depth=2
	str	x26, [sp, #24]                  ; 8-byte Folded Spill
	mov	x23, x27
LBB45_45:                               ;   in Loop: Header=BB45_32 Depth=2
	add	x20, x20, #1
	cmp	x24, x20
	b.ne	LBB45_32
; %bb.46:                               ;   in Loop: Header=BB45_31 Depth=1
Ltmp1985:
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x21
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1986:
; %bb.47:                               ;   in Loop: Header=BB45_31 Depth=1
	mov	x24, x0
	cbnz	x0, LBB45_31
; %bb.48:
	mov	x28, x21
	ldr	x21, [sp, #24]                  ; 8-byte Folded Reload
	b	LBB45_50
LBB45_49:
	mov	x21, #0                         ; =0x0
LBB45_50:
Ltmp1988:
	mov	x0, x28
	bl	_objc_release
Ltmp1989:
; %bb.51:
Ltmp1990:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1991:
LBB45_52:
	ldur	x8, [x29, #-96]
Lloh2497:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2498:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2499:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB45_54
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
	tbz	x16, #62, Ltmp2100
	brk	#0xc471
Ltmp2100:
	b	_objc_autoreleaseReturnValue
LBB45_54:
	bl	___stack_chk_fail
LBB45_55:
Ltmp1940:
	b	LBB45_69
LBB45_56:
Ltmp1965:
	b	LBB45_69
LBB45_57:
Ltmp1960:
	b	LBB45_69
LBB45_58:
Ltmp1937:
	b	LBB45_69
LBB45_59:
Ltmp1970:
	b	LBB45_69
LBB45_60:
Ltmp1932:
	b	LBB45_69
LBB45_61:
Ltmp1987:
	b	LBB45_69
LBB45_62:
Ltmp1943:
	b	LBB45_69
LBB45_63:
Ltmp1955:
	b	LBB45_69
LBB45_64:
Ltmp1948:
	b	LBB45_69
LBB45_65:
Ltmp1992:
LBB45_66:
	bl	__Unwind_Resume
LBB45_67:
Ltmp1982:
	b	LBB45_69
LBB45_68:
Ltmp1977:
LBB45_69:
	cmp	w1, #1
	b.ne	LBB45_66
; %bb.70:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB45_52
	.loh AdrpLdr	Lloh2479, Lloh2480
	.loh AdrpAdrp	Lloh2477, Lloh2479
	.loh AdrpLdr	Lloh2477, Lloh2478
	.loh AdrpLdrGotLdr	Lloh2474, Lloh2475, Lloh2476
	.loh AdrpAdd	Lloh2481, Lloh2482
	.loh AdrpAdd	Lloh2483, Lloh2484
	.loh AdrpLdr	Lloh2485, Lloh2486
	.loh AdrpAdd	Lloh2487, Lloh2488
	.loh AdrpAdd	Lloh2489, Lloh2490
	.loh AdrpAdd	Lloh2491, Lloh2492
	.loh AdrpLdr	Lloh2493, Lloh2494
	.loh AdrpLdr	Lloh2495, Lloh2496
	.loh AdrpLdrGotLdr	Lloh2497, Lloh2498, Lloh2499
Lfunc_end26:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table45:
Lexception26:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase26-Lttbaseref26
Lttbaseref26:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end26-Lcst_begin26
Lcst_begin26:
	.uleb128 Ltmp1926-Lfunc_begin26         ; >> Call Site 1 <<
	.uleb128 Ltmp1931-Ltmp1926              ;   Call between Ltmp1926 and Ltmp1931
	.uleb128 Ltmp1932-Lfunc_begin26         ;     jumps to Ltmp1932
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1933-Lfunc_begin26         ; >> Call Site 2 <<
	.uleb128 Ltmp1936-Ltmp1933              ;   Call between Ltmp1933 and Ltmp1936
	.uleb128 Ltmp1937-Lfunc_begin26         ;     jumps to Ltmp1937
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1938-Lfunc_begin26         ; >> Call Site 3 <<
	.uleb128 Ltmp1939-Ltmp1938              ;   Call between Ltmp1938 and Ltmp1939
	.uleb128 Ltmp1940-Lfunc_begin26         ;     jumps to Ltmp1940
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1941-Lfunc_begin26         ; >> Call Site 4 <<
	.uleb128 Ltmp1942-Ltmp1941              ;   Call between Ltmp1941 and Ltmp1942
	.uleb128 Ltmp1943-Lfunc_begin26         ;     jumps to Ltmp1943
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1944-Lfunc_begin26         ; >> Call Site 5 <<
	.uleb128 Ltmp1947-Ltmp1944              ;   Call between Ltmp1944 and Ltmp1947
	.uleb128 Ltmp1948-Lfunc_begin26         ;     jumps to Ltmp1948
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1949-Lfunc_begin26         ; >> Call Site 6 <<
	.uleb128 Ltmp1954-Ltmp1949              ;   Call between Ltmp1949 and Ltmp1954
	.uleb128 Ltmp1955-Lfunc_begin26         ;     jumps to Ltmp1955
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1956-Lfunc_begin26         ; >> Call Site 7 <<
	.uleb128 Ltmp1957-Ltmp1956              ;   Call between Ltmp1956 and Ltmp1957
	.uleb128 Ltmp1992-Lfunc_begin26         ;     jumps to Ltmp1992
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1958-Lfunc_begin26         ; >> Call Site 8 <<
	.uleb128 Ltmp1959-Ltmp1958              ;   Call between Ltmp1958 and Ltmp1959
	.uleb128 Ltmp1960-Lfunc_begin26         ;     jumps to Ltmp1960
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1961-Lfunc_begin26         ; >> Call Site 9 <<
	.uleb128 Ltmp1962-Ltmp1961              ;   Call between Ltmp1961 and Ltmp1962
	.uleb128 Ltmp1992-Lfunc_begin26         ;     jumps to Ltmp1992
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1963-Lfunc_begin26         ; >> Call Site 10 <<
	.uleb128 Ltmp1964-Ltmp1963              ;   Call between Ltmp1963 and Ltmp1964
	.uleb128 Ltmp1965-Lfunc_begin26         ;     jumps to Ltmp1965
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1966-Lfunc_begin26         ; >> Call Site 11 <<
	.uleb128 Ltmp1969-Ltmp1966              ;   Call between Ltmp1966 and Ltmp1969
	.uleb128 Ltmp1970-Lfunc_begin26         ;     jumps to Ltmp1970
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1971-Lfunc_begin26         ; >> Call Site 12 <<
	.uleb128 Ltmp1976-Ltmp1971              ;   Call between Ltmp1971 and Ltmp1976
	.uleb128 Ltmp1977-Lfunc_begin26         ;     jumps to Ltmp1977
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1978-Lfunc_begin26         ; >> Call Site 13 <<
	.uleb128 Ltmp1981-Ltmp1978              ;   Call between Ltmp1978 and Ltmp1981
	.uleb128 Ltmp1982-Lfunc_begin26         ;     jumps to Ltmp1982
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1981-Lfunc_begin26         ; >> Call Site 14 <<
	.uleb128 Ltmp1983-Ltmp1981              ;   Call between Ltmp1981 and Ltmp1983
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1983-Lfunc_begin26         ; >> Call Site 15 <<
	.uleb128 Ltmp1984-Ltmp1983              ;   Call between Ltmp1983 and Ltmp1984
	.uleb128 Ltmp1992-Lfunc_begin26         ;     jumps to Ltmp1992
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1985-Lfunc_begin26         ; >> Call Site 16 <<
	.uleb128 Ltmp1986-Ltmp1985              ;   Call between Ltmp1985 and Ltmp1986
	.uleb128 Ltmp1987-Lfunc_begin26         ;     jumps to Ltmp1987
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1988-Lfunc_begin26         ; >> Call Site 17 <<
	.uleb128 Ltmp1991-Ltmp1988              ;   Call between Ltmp1988 and Ltmp1991
	.uleb128 Ltmp1992-Lfunc_begin26         ;     jumps to Ltmp1992
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1991-Lfunc_begin26         ; >> Call Site 18 <<
	.uleb128 Lfunc_end26-Ltmp1991           ;   Call between Ltmp1991 and Lfunc_end26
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
Ltmp2101:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2101
Lttbase26:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function __tsp_fast_timer_start_block_invoke
lCPI46_0:
	.quad	0x412e848000000000              ; double 1.0E+6
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
___tsp_fast_timer_start_block_invoke:   ; @__tsp_fast_timer_start_block_invoke
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #176
	stp	d13, d12, [sp, #64]             ; 16-byte Folded Spill
	stp	d11, d10, [sp, #80]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #96]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -72
	.cfi_offset b9, -80
	.cfi_offset b10, -88
	.cfi_offset b11, -96
	.cfi_offset b12, -104
	.cfi_offset b13, -112
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB46_27
; %bb.1:
Lloh2500:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh2501:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh2502:
	ldr	w8, [x8]
Lloh2503:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh2504:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh2505:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB46_3
; %bb.2:
	bl	_tsp_fast_timer_stop
Lloh2506:
	adrp	x19, _gLock@PAGE
Lloh2507:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh2508:
	adrp	x8, _gShared@PAGE
Lloh2509:
	add	x8, x8, _gShared@PAGEOFF
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x8]
	stp	q0, q0, [x8, #32]
	stp	q0, q0, [x8, #64]
	stp	q0, q0, [x8, #96]
	stp	q0, q0, [x8, #128]
	str	xzr, [x8, #160]
	mov	x0, x19
	bl	_pthread_mutex_unlock
Lloh2510:
	adrp	x8, _gPassThrough@PAGE
Lloh2511:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	wzr, [x8]
Lloh2512:
	adrp	x0, _gMachine@PAGE
Lloh2513:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_end
Lloh2514:
	adrp	x8, _gSessionActive@PAGE
	strb	wzr, [x8, _gSessionActive@PAGEOFF]
Lloh2515:
	adrp	x8, _gSimulated@PAGE
	strb	wzr, [x8, _gSimulated@PAGEOFF]
Lloh2516:
	adrp	x8, _gPendingDown@PAGE
	strb	wzr, [x8, _gPendingDown@PAGEOFF]
	ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #96]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #80]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #176
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2102
	brk	#0xc471
Ltmp2102:
	b	_tsp_button_retire
LBB46_3:
	bl	_tsp_drop_stale_button
	adrp	x8, _gSessionActive@PAGE
	ldrb	w8, [x8, _gSessionActive@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB46_8
; %bb.4:
Lloh2517:
	adrp	x0, _gMachine@PAGE
Lloh2518:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_holding
	cbz	w0, LBB46_8
; %bb.5:
	bl	_CACurrentMediaTime
	mov.16b	v8, v0
Lloh2519:
	adrp	x20, _gLock@PAGE
Lloh2520:
	add	x20, x20, _gLock@PAGEOFF
	mov	x0, x20
	bl	_pthread_mutex_lock
Lloh2521:
	adrp	x8, _gShared@PAGE
Lloh2522:
	add	x8, x8, _gShared@PAGEOFF
	ldr	w19, [x8, #160]
	ldp	w22, w21, [x8]
	ldr	w23, [x8, #12]
	ldp	d9, d10, [x8, #112]
	mov	x0, x20
	bl	_pthread_mutex_unlock
	cbz	w23, LBB46_9
; %bb.6:
Lloh2523:
	adrp	x8, _gSimulatedUntil@PAGE
Lloh2524:
	ldr	d0, [x8, _gSimulatedUntil@PAGEOFF]
	fcmp	d8, d0
	b.lt	LBB46_9
; %bb.7:
Lloh2525:
	adrp	x1, l__unnamed_cfstring_.893@PAGE
Lloh2526:
	add	x1, x1, l__unnamed_cfstring_.893@PAGEOFF
	b	LBB46_22
LBB46_8:
	ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #96]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #80]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #176
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2103
	brk	#0xc471
Ltmp2103:
	b	_tsp_fast_timer_stop
LBB46_9:
	cbz	w22, LBB46_21
; %bb.10:
	adrp	x22, _gMachine@PAGE
	ldr	w8, [x22, _gMachine@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB46_13
; %bb.11:
	cbz	w21, LBB46_13
; %bb.12:
Lloh2527:
	adrp	x8, _gCfg@PAGE+64
Lloh2528:
	ldr	d3, [x8, _gCfg@PAGEOFF+64]
Lloh2529:
	adrp	x19, _gMachine@PAGE
Lloh2530:
	add	x19, x19, _gMachine@PAGEOFF
	mov	x0, x19
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	bl	_tsp_machine_move
	mov	x0, x19
	bl	_tsp_machine_spamming
	cbz	w0, LBB46_23
LBB46_13:
Lloh2531:
	adrp	x19, _gMachine@PAGE
Lloh2532:
	add	x19, x19, _gMachine@PAGEOFF
	mov	x0, x19
	bl	_tsp_machine_spamming
	mov	x21, x0
	str	wzr, [sp, #60]
	mov	w0, #16961                      ; =0x4241
	movk	w0, #15, lsl #16
	bl	_arc4random_uniform
	ucvtf	d0, w0
Lloh2533:
	adrp	x8, lCPI46_0@PAGE
Lloh2534:
	ldr	d11, [x8, lCPI46_0@PAGEOFF]
	fdiv	d9, d0, d11
	mov	w0, #16961                      ; =0x4241
	movk	w0, #15, lsl #16
	bl	_arc4random_uniform
	ucvtf	d0, w0
	fdiv	d10, d0, d11
	mov	w0, #16961                      ; =0x4241
	movk	w0, #15, lsl #16
	bl	_arc4random_uniform
	ucvtf	d0, w0
	fdiv	d3, d0, d11
Lloh2535:
	adrp	x20, _gCfg@PAGE
Lloh2536:
	add	x20, x20, _gCfg@PAGEOFF
	add	x2, sp, #60
	mov	x0, x19
	mov.16b	v0, v8
	mov	x1, x20
	mov.16b	v1, v9
	mov.16b	v2, v10
	bl	_tsp_machine_tick
	mov	x19, x0
	cbnz	w21, LBB46_16
; %bb.14:
Lloh2537:
	adrp	x0, _gMachine@PAGE
Lloh2538:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_spamming
	cbz	w0, LBB46_16
; %bb.15:
Lloh2539:
	adrp	x8, _gLongPressStarts@PAGE
	ldr	x9, [x8, _gLongPressStarts@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gLongPressStarts@PAGEOFF]
Lloh2540:
	adrp	x8, _gLastAction@PAGE
	ldr	x0, [x8, _gLastAction@PAGEOFF]
Lloh2541:
	adrp	x9, l__unnamed_cfstring_.1062@PAGE
Lloh2542:
	add	x9, x9, l__unnamed_cfstring_.1062@PAGEOFF
	str	x9, [x8, _gLastAction@PAGEOFF]
	bl	_objc_release
Lloh2543:
	adrp	x8, _gButtonUx@PAGE
Lloh2544:
	ldr	d10, [x8, _gButtonUx@PAGEOFF]
Lloh2545:
	adrp	x8, _gButtonUy@PAGE
Lloh2546:
	ldr	d11, [x8, _gButtonUy@PAGEOFF]
	ldr	d12, [x20]
	ldr	w0, [x20, #80]
	bl	_tsp_shape_name
	mov	x21, x0
	mov	x0, x20
	bl	_tsp_rate_lower_hz
	mov.16b	v9, v0
	mov	x0, x20
	bl	_tsp_rate_upper_hz
	ldr	d1, [x20, #32]
	stp	d0, d1, [sp, #40]
	str	d9, [sp, #32]
	str	x21, [sp, #24]
	stp	d11, d12, [sp, #8]
Lloh2547:
	adrp	x0, l__unnamed_cfstring_.1065@PAGE
Lloh2548:
	add	x0, x0, l__unnamed_cfstring_.1065@PAGEOFF
	str	d10, [sp]
	bl	_rl_log
LBB46_16:
	cbz	w19, LBB46_27
; %bb.17:
	ldr	w8, [sp, #60]
	cmp	w8, #3
	b.eq	LBB46_26
; %bb.18:
	cmp	w8, #2
	b.eq	LBB46_24
; %bb.19:
	cmp	w8, #1
	b.ne	LBB46_27
; %bb.20:
	mov.16b	v0, v8
	bl	_tsp_do_tap_down
	b	LBB46_27
LBB46_21:
Lloh2549:
	adrp	x1, l__unnamed_cfstring_.1059@PAGE
Lloh2550:
	add	x1, x1, l__unnamed_cfstring_.1059@PAGEOFF
LBB46_22:
	mov	x0, x19
	ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #96]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #80]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #176
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2104
	brk	#0xc471
Ltmp2104:
	b	_tsp_end_session
LBB46_23:
	ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #96]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #80]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #176
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2105
	brk	#0xc471
Ltmp2105:
	b	_tsp_apply_button_style
LBB46_24:
	mov.16b	v0, v8
	bl	_tsp_do_tap_up
	ldr	w8, [x22, _gMachine@PAGEOFF]
	cmp	w8, #4
	b.ne	LBB46_27
; %bb.25:
	adrp	x8, _gSpamFault@PAGE
	ldrb	w8, [x8, _gSpamFault@PAGEOFF]
	tbnz	w8, #0, LBB46_27
LBB46_26:
Lloh2551:
	adrp	x0, l__unnamed_cfstring_.1068@PAGE
Lloh2552:
	add	x0, x0, l__unnamed_cfstring_.1068@PAGEOFF
	bl	_tsp_finish_spam
LBB46_27:
	ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #96]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #80]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #176
	retab
	.loh AdrpLdrGotLdr	Lloh2503, Lloh2504, Lloh2505
	.loh AdrpLdrGotLdr	Lloh2500, Lloh2501, Lloh2502
	.loh AdrpAdrp	Lloh2515, Lloh2516
	.loh AdrpAdrp	Lloh2514, Lloh2515
	.loh AdrpAdd	Lloh2512, Lloh2513
	.loh AdrpAdd	Lloh2510, Lloh2511
	.loh AdrpAdd	Lloh2508, Lloh2509
	.loh AdrpAdd	Lloh2506, Lloh2507
	.loh AdrpAdd	Lloh2517, Lloh2518
	.loh AdrpAdd	Lloh2521, Lloh2522
	.loh AdrpAdd	Lloh2519, Lloh2520
	.loh AdrpLdr	Lloh2523, Lloh2524
	.loh AdrpAdd	Lloh2525, Lloh2526
	.loh AdrpAdd	Lloh2529, Lloh2530
	.loh AdrpLdr	Lloh2527, Lloh2528
	.loh AdrpAdd	Lloh2535, Lloh2536
	.loh AdrpLdr	Lloh2533, Lloh2534
	.loh AdrpAdd	Lloh2531, Lloh2532
	.loh AdrpAdd	Lloh2537, Lloh2538
	.loh AdrpAdd	Lloh2547, Lloh2548
	.loh AdrpLdr	Lloh2545, Lloh2546
	.loh AdrpAdrp	Lloh2543, Lloh2545
	.loh AdrpLdr	Lloh2543, Lloh2544
	.loh AdrpAdd	Lloh2541, Lloh2542
	.loh AdrpAdrp	Lloh2539, Lloh2540
	.loh AdrpAdd	Lloh2549, Lloh2550
	.loh AdrpAdd	Lloh2551, Lloh2552
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tsp_do_tap_down
lCPI47_0:
	.quad	0x412e848000000000              ; double 1.0E+6
lCPI47_1:
	.quad	0x408f400000000000              ; double 1000
lCPI47_2:
	.quad	0x40ed4c0000000000              ; double 6.0E+4
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_tsp_do_tap_down:                       ; @tsp_do_tap_down
	.cfi_startproc
; %bb.0:
Lloh2553:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh2554:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh2555:
	ldr	w8, [x8]
Lloh2556:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh2557:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh2558:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB47_32
; %bb.1:
	pacibsp
	sub	sp, sp, #336
	stp	d15, d14, [sp, #176]            ; 16-byte Folded Spill
	stp	d13, d12, [sp, #192]            ; 16-byte Folded Spill
	stp	d11, d10, [sp, #208]            ; 16-byte Folded Spill
	stp	d9, d8, [sp, #224]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #240]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #256]            ; 16-byte Folded Spill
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
	mov.16b	v8, v0
	stp	xzr, xzr, [sp, #152]
	adrp	x23, _gRotation@PAGE
	ldr	w0, [x23, _gRotation@PAGEOFF]
	adrp	x24, _gNatW@PAGE
	ldr	d0, [x24, _gNatW@PAGEOFF]
	adrp	x25, _gNatH@PAGE
	ldr	d1, [x25, _gNatH@PAGEOFF]
	add	x1, sp, #160
	add	x2, sp, #152
	bl	_ti_logical_size
	stp	xzr, xzr, [sp, #136]
Lloh2559:
	adrp	x27, _gCfg@PAGE
Lloh2560:
	add	x27, x27, _gCfg@PAGEOFF
	ldr	w19, [x27, #80]
Lloh2561:
	adrp	x8, _gButtonUx@PAGE
Lloh2562:
	ldr	d9, [x8, _gButtonUx@PAGEOFF]
Lloh2563:
	adrp	x8, _gButtonUy@PAGE
Lloh2564:
	ldr	d10, [x8, _gButtonUy@PAGEOFF]
	ldr	d11, [x27]
	ldp	d13, d12, [sp, #152]
	mov	w0, #16961                      ; =0x4241
	movk	w0, #15, lsl #16
	bl	_arc4random_uniform
	ucvtf	d0, w0
Lloh2565:
	adrp	x8, lCPI47_0@PAGE
Lloh2566:
	ldr	d15, [x8, lCPI47_0@PAGEOFF]
	fdiv	d14, d0, d15
	mov	w0, #16961                      ; =0x4241
	movk	w0, #15, lsl #16
	bl	_arc4random_uniform
	ucvtf	d0, w0
	fdiv	d6, d0, d15
	add	x1, sp, #144
	add	x2, sp, #136
	mov	x0, x19
	mov.16b	v0, v9
	mov.16b	v1, v10
	mov.16b	v2, v11
	mov.16b	v3, v12
	mov.16b	v4, v13
	mov.16b	v5, v14
	bl	_tsp_pick_tap_point
	cbz	w0, LBB47_8
; %bb.2:
	ldp	d1, d0, [sp, #136]
Lloh2567:
	adrp	x0, l__unnamed_cfstring_.485@PAGE
Lloh2568:
	add	x0, x0, l__unnamed_cfstring_.485@PAGEOFF
Lloh2569:
	adrp	x2, l__unnamed_cfstring_.667@PAGE
Lloh2570:
	add	x2, x2, l__unnamed_cfstring_.667@PAGEOFF
	mov	w1, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	bl	_touchinject_phase
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh2571:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh2572:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Lloh2573:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh2574:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh2575:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh2576:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	bl	_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
	tbz	w22, #0, LBB47_10
; %bb.3:
	adrp	x8, _gConsecutiveFailures@PAGE
	str	wzr, [x8, _gConsecutiveFailures@PAGEOFF]
	adrp	x9, _gDowns@PAGE
	ldr	x8, [x9, _gDowns@PAGEOFF]
	add	x8, x8, #1
	str	x8, [x9, _gDowns@PAGEOFF]
	adrp	x21, _gLastDownAt@PAGE
	ldr	d0, [x21, _gLastDownAt@PAGEOFF]
	fcmp	d0, #0.0
	b.le	LBB47_13
; %bb.4:
	fsub	d0, d8, d0
Lloh2577:
	adrp	x8, lCPI47_1@PAGE
Lloh2578:
	ldr	d1, [x8, lCPI47_1@PAGEOFF]
	fmul	d9, d0, d1
	fmov	x8, d9
	sub	x9, x8, #1
	and	x10, x8, #0x7fffffffffffffff
	mov	x11, #-4503599627370496         ; =0xfff0000000000000
	add	x11, x10, x11
	lsr	x11, x11, #53
	cmp	x11, #1023
	ccmn	x8, #1, #4, lo
	mov	x8, #4503599627370495           ; =0xfffffffffffff
	ccmp	x9, x8, #0, le
	cset	w8, lo
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x10, x9
	ccmp	w8, #0, #4, le
	b.eq	LBB47_13
; %bb.5:
Lloh2579:
	adrp	x8, lCPI47_2@PAGE
Lloh2580:
	ldr	d0, [x8, lCPI47_2@PAGEOFF]
	fcmp	d9, d0
	b.pl	LBB47_13
; %bb.6:
	adrp	x9, _gIntervalSampleCount@PAGE
	ldrsw	x8, [x9, _gIntervalSampleCount@PAGEOFF]
	cmp	w8, #63
	b.gt	LBB47_12
; %bb.7:
	add	w10, w8, #1
	str	w10, [x9, _gIntervalSampleCount@PAGEOFF]
Lloh2581:
	adrp	x9, _gIntervalSamples@PAGE
Lloh2582:
	add	x9, x9, _gIntervalSamples@PAGEOFF
	str	d9, [x9, x8, lsl #3]
	b	LBB47_13
LBB47_8:
	adrp	x8, _gFailures@PAGE
	ldr	x9, [x8, _gFailures@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gFailures@PAGEOFF]
	adrp	x19, _gConsecutiveFailures@PAGE
	ldr	w8, [x19, _gConsecutiveFailures@PAGEOFF]
	add	w8, w8, #1
	str	w8, [x19, _gConsecutiveFailures@PAGEOFF]
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh2583:
	adrp	x9, l__unnamed_cfstring_.1071@PAGE
Lloh2584:
	add	x9, x9, l__unnamed_cfstring_.1071@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
Lloh2585:
	adrp	x0, _gMachine@PAGE
Lloh2586:
	add	x0, x0, _gMachine@PAGEOFF
	mov.16b	v0, v8
	bl	_tsp_machine_down_failed
	ldr	w8, [x19, _gConsecutiveFailures@PAGEOFF]
	cmp	w8, #5
	b.lt	LBB47_31
; %bb.9:
	adrp	x8, _gSpamFault@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gSpamFault@PAGEOFF]
Lloh2587:
	adrp	x0, l__unnamed_cfstring_.1074@PAGE
Lloh2588:
	add	x0, x0, l__unnamed_cfstring_.1074@PAGEOFF
	bl	_tsp_finish_spam
	b	LBB47_31
LBB47_10:
	adrp	x8, _gFailures@PAGE
	ldr	x9, [x8, _gFailures@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gFailures@PAGEOFF]
	adrp	x22, _gConsecutiveFailures@PAGE
	ldr	w8, [x22, _gConsecutiveFailures@PAGEOFF]
	add	w8, w8, #1
	str	w8, [x22, _gConsecutiveFailures@PAGEOFF]
Lloh2589:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh2590:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh2591:
	adrp	x2, l__unnamed_cfstring_.524@PAGE
Lloh2592:
	add	x2, x2, l__unnamed_cfstring_.524@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh2593:
	adrp	x8, l__unnamed_cfstring_.518@PAGE
Lloh2594:
	add	x8, x8, l__unnamed_cfstring_.518@PAGEOFF
	cmp	x0, #0
	csel	x8, x8, x0, eq
Lloh2595:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.593@PAGE
Lloh2596:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.593@PAGEOFF]
	str	x8, [sp]
Lloh2597:
	adrp	x2, l__unnamed_cfstring_.1077@PAGE
Lloh2598:
	add	x2, x2, l__unnamed_cfstring_.1077@PAGEOFF
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	adrp	x21, _gLastError@PAGE
	ldr	x8, [x21, _gLastError@PAGEOFF]
	str	x0, [x21, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
Lloh2599:
	adrp	x0, _gMachine@PAGE
Lloh2600:
	add	x0, x0, _gMachine@PAGEOFF
	mov.16b	v0, v8
	bl	_tsp_machine_down_failed
	ldr	x8, [x21, _gLastError@PAGEOFF]
	ldr	w9, [x22, _gConsecutiveFailures@PAGEOFF]
	stp	x9, x8, [sp]
Lloh2601:
	adrp	x0, l__unnamed_cfstring_.1080@PAGE
Lloh2602:
	add	x0, x0, l__unnamed_cfstring_.1080@PAGEOFF
	bl	_rl_log
	ldr	w8, [x22, _gConsecutiveFailures@PAGEOFF]
	cmp	w8, #5
	b.lt	LBB47_30
; %bb.11:
	adrp	x8, _gSpamFault@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gSpamFault@PAGEOFF]
Lloh2603:
	adrp	x0, l__unnamed_cfstring_.1083@PAGE
Lloh2604:
	add	x0, x0, l__unnamed_cfstring_.1083@PAGEOFF
	bl	_tsp_finish_spam
	b	LBB47_30
LBB47_12:
Lloh2605:
	adrp	x20, _gIntervalSamples@PAGE
Lloh2606:
	add	x20, x20, _gIntervalSamples@PAGEOFF
	add	x1, x20, #8
	mov	x0, x20
	mov	w2, #504                        ; =0x1f8
	bl	_memmove
	str	d9, [x20, #504]
LBB47_13:
	str	d8, [x21, _gLastDownAt@PAGEOFF]
Lloh2607:
	adrp	x8, _gPendingDown@PAGE
	mov	w21, #1                         ; =0x1
	strb	w21, [x8, _gPendingDown@PAGEOFF]
	ldp	d0, d1, [sp, #136]
Lloh2608:
	adrp	x8, _gPendingUx@PAGE
	str	d1, [x8, _gPendingUx@PAGEOFF]
Lloh2609:
	adrp	x8, _gPendingUy@PAGE
	str	d0, [x8, _gPendingUy@PAGEOFF]
Lloh2610:
	adrp	x8, _gPendingDownAt@PAGE
	str	d8, [x8, _gPendingDownAt@PAGEOFF]
Lloh2611:
	adrp	x20, _gLock@PAGE
Lloh2612:
	add	x20, x20, _gLock@PAGEOFF
	mov	x0, x20
	bl	_pthread_mutex_lock
	adrp	x8, _gShared@PAGE+8
	str	w21, [x8, _gShared@PAGEOFF+8]
	mov	x0, x20
	bl	_pthread_mutex_unlock
	stp	xzr, xzr, [sp, #120]
	ldr	w0, [x23, _gRotation@PAGEOFF]
	ldr	d0, [x24, _gNatW@PAGEOFF]
	ldr	d1, [x25, _gNatH@PAGEOFF]
	ldp	d3, d2, [sp, #136]
	add	x1, sp, #128
	add	x2, sp, #120
	bl	_ti_logical_to_natural
	adrp	x26, _gPointSeq@PAGE
	ldr	x8, [x26, _gPointSeq@PAGEOFF]
	add	x8, x8, #1
	str	x8, [x26, _gPointSeq@PAGEOFF]
	ldr	d9, [sp, #144]
	fmov	x8, d9
	and	x8, x8, #0x7fffffffffffffff
	mov	x22, #9218868437227405311       ; =0x7fefffffffffffff
	adrp	x21, _gPointSampleCount@PAGE
	cmp	x8, x22
	b.gt	LBB47_17
; %bb.14:
	ldrsw	x8, [x21, _gPointSampleCount@PAGEOFF]
	cmp	w8, #63
	b.gt	LBB47_16
; %bb.15:
	add	w9, w8, #1
	str	w9, [x21, _gPointSampleCount@PAGEOFF]
Lloh2613:
	adrp	x9, _gPointXs@PAGE
Lloh2614:
	add	x9, x9, _gPointXs@PAGEOFF
	str	d9, [x9, x8, lsl #3]
	b	LBB47_17
LBB47_16:
Lloh2615:
	adrp	x20, _gPointXs@PAGE
Lloh2616:
	add	x20, x20, _gPointXs@PAGEOFF
	add	x1, x20, #8
	mov	x0, x20
	mov	w2, #504                        ; =0x1f8
	bl	_memmove
	str	d9, [x20, #504]
LBB47_17:
	ldr	d10, [sp, #136]
	fmov	x8, d10
	and	x8, x8, #0x7fffffffffffffff
	cmp	x8, x22
	b.gt	LBB47_21
; %bb.18:
	ldrsw	x8, [x21, _gPointSampleCount@PAGEOFF]
	cmp	w8, #63
	b.gt	LBB47_20
; %bb.19:
	add	w9, w8, #1
	str	w9, [x21, _gPointSampleCount@PAGEOFF]
Lloh2617:
	adrp	x9, _gPointYs@PAGE
Lloh2618:
	add	x9, x9, _gPointYs@PAGEOFF
	str	d10, [x9, x8, lsl #3]
	b	LBB47_21
LBB47_20:
Lloh2619:
	adrp	x20, _gPointYs@PAGE
Lloh2620:
	add	x20, x20, _gPointYs@PAGEOFF
	add	x1, x20, #8
	mov	x0, x20
	mov	w2, #504                        ; =0x1f8
	bl	_memmove
	str	d10, [x20, #504]
LBB47_21:
Lloh2621:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.29@PAGE
Lloh2622:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_.29@PAGEOFF]
	adrp	x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh2623:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh2624:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
	mov	x1, x25
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #136]
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #128]
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #120]
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	mov	x1, x25
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	x2, [x26, _gPointSeq@PAGEOFF]
Lloh2625:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.345@PAGE
Lloh2626:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.345@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh2627:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1099@PAGE
Lloh2628:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1099@PAGEOFF]
Lloh2629:
	adrp	x8, l__unnamed_cfstring_.1097@PAGE
Lloh2630:
	add	x8, x8, l__unnamed_cfstring_.1097@PAGEOFF
	stp	x8, xzr, [sp, #96]
Lloh2631:
	adrp	x8, l__unnamed_nsconstantdoublenumber_.1094@PAGE
Lloh2632:
	add	x8, x8, l__unnamed_nsconstantdoublenumber_.1094@PAGEOFF
Lloh2633:
	adrp	x9, l__unnamed_cfstring_.1092@PAGE
Lloh2634:
	add	x9, x9, l__unnamed_cfstring_.1092@PAGEOFF
	stp	x9, x8, [sp, #80]
Lloh2635:
	adrp	x8, l__unnamed_cfstring_.776@PAGE
Lloh2636:
	add	x8, x8, l__unnamed_cfstring_.776@PAGEOFF
Lloh2637:
	adrp	x9, l__unnamed_cfstring_.1089@PAGE
Lloh2638:
	add	x9, x9, l__unnamed_cfstring_.1089@PAGEOFF
	stp	x8, x0, [sp, #64]
	stp	x9, x25, [sp, #48]
Lloh2639:
	adrp	x8, l__unnamed_cfstring_.1086@PAGE
Lloh2640:
	add	x8, x8, l__unnamed_cfstring_.1086@PAGEOFF
	stp	x8, x24, [sp, #32]
Lloh2641:
	adrp	x8, l__unnamed_cfstring_.491@PAGE
Lloh2642:
	add	x8, x8, l__unnamed_cfstring_.491@PAGEOFF
Lloh2643:
	adrp	x9, l__unnamed_cfstring_.488@PAGE
Lloh2644:
	add	x9, x9, l__unnamed_cfstring_.488@PAGEOFF
	stp	x8, x23, [sp, #16]
	stp	x9, x22, [sp]
	mov	x0, x20
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	adrp	x23, _gLastPoints@PAGE
	ldr	x0, [x23, _gLastPoints@PAGEOFF]
	cbnz	x0, LBB47_23
; %bb.22:
Lloh2645:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.597@PAGE
Lloh2646:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.597@PAGEOFF]
Lloh2647:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.599@PAGE
Lloh2648:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.599@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x23, _gLastPoints@PAGEOFF]
	str	x0, [x23, _gLastPoints@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x23, _gLastPoints@PAGEOFF]
LBB47_23:
Lloh2649:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.613@PAGE
Lloh2650:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.613@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
Lloh2651:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1101@PAGE
Lloh2652:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.1101@PAGEOFF]
	ldr	x0, [x23, _gLastPoints@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	cmp	w0, #13
	adrp	x24, _gButtonUx@PAGE
	adrp	x25, _gButtonUy@PAGE
	b.lt	LBB47_26
; %bb.24:
Lloh2653:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1103@PAGE
Lloh2654:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.1103@PAGEOFF]
LBB47_25:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x23, _gLastPoints@PAGEOFF]
	mov	x1, x22
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	ldr	x0, [x23, _gLastPoints@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	cmp	w0, #12
	b.gt	LBB47_25
LBB47_26:
	adrp	x8, _gLastRecord@PAGE
	ldr	x21, [x8, _gLastRecord@PAGEOFF]
	str	x20, [x8, _gLastRecord@PAGEOFF]
	mov	x0, x20
	bl	_objc_retain
	mov	x0, x21
	bl	_objc_release
Lloh2655:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.476@PAGE
Lloh2656:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.476@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	adrp	x9, _gLastPoint@PAGE
	ldr	x8, [x9, _gLastPoint@PAGEOFF]
	str	x0, [x9, _gLastPoint@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
Lloh2657:
	adrp	x8, _gDowns@PAGE
Lloh2658:
	ldr	x20, [x8, _gDowns@PAGEOFF]
	cmp	x20, #11
	b.lt	LBB47_28
; %bb.27:
	mov	x8, #-8608480567731124088       ; =0x8888888888888888
	movk	x8, #34953
	umulh	x8, x20, x8
	lsr	x8, x8, #3
	sub	x8, x8, x8, lsl #4
	add	x8, x20, x8
	cbnz	x8, LBB47_29
LBB47_28:
	ldp	d9, d8, [sp, #136]
	ldp	d11, d10, [sp, #120]
	ldr	d12, [x24, _gButtonUx@PAGEOFF]
	ldr	d13, [x25, _gButtonUy@PAGEOFF]
	ldr	d14, [x27]
	ldr	w0, [x27, #80]
	bl	_tsp_shape_name
Lloh2659:
	adrp	x8, _gMachine@PAGE+104
Lloh2660:
	ldr	d0, [x8, _gMachine@PAGEOFF+104]
	str	d0, [sp, #72]
	str	x0, [sp, #64]
	stp	d13, d14, [sp, #48]
	stp	d11, d12, [sp, #32]
	stp	d9, d10, [sp, #16]
	str	d8, [sp, #8]
Lloh2661:
	adrp	x0, l__unnamed_cfstring_.1106@PAGE
Lloh2662:
	add	x0, x0, l__unnamed_cfstring_.1106@PAGEOFF
	str	x20, [sp]
	bl	_rl_log
LBB47_29:
	bl	_tsp_apply_button_style
LBB47_30:
	mov	x0, x19
	bl	_objc_release
LBB47_31:
	ldp	x29, x30, [sp, #320]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #304]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #288]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #272]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #256]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #240]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #224]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #208]            ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #192]            ; 16-byte Folded Reload
	ldp	d15, d14, [sp, #176]            ; 16-byte Folded Reload
	add	sp, sp, #336
	autibsp
LBB47_32:
	ret
	.loh AdrpLdrGotLdr	Lloh2556, Lloh2557, Lloh2558
	.loh AdrpLdrGotLdr	Lloh2553, Lloh2554, Lloh2555
	.loh AdrpLdr	Lloh2565, Lloh2566
	.loh AdrpLdr	Lloh2563, Lloh2564
	.loh AdrpAdrp	Lloh2561, Lloh2563
	.loh AdrpLdr	Lloh2561, Lloh2562
	.loh AdrpAdd	Lloh2559, Lloh2560
	.loh AdrpLdr	Lloh2575, Lloh2576
	.loh AdrpAdd	Lloh2573, Lloh2574
	.loh AdrpLdr	Lloh2571, Lloh2572
	.loh AdrpAdd	Lloh2569, Lloh2570
	.loh AdrpAdd	Lloh2567, Lloh2568
	.loh AdrpLdr	Lloh2577, Lloh2578
	.loh AdrpLdr	Lloh2579, Lloh2580
	.loh AdrpAdd	Lloh2581, Lloh2582
	.loh AdrpAdd	Lloh2585, Lloh2586
	.loh AdrpAdd	Lloh2583, Lloh2584
	.loh AdrpAdd	Lloh2587, Lloh2588
	.loh AdrpAdd	Lloh2601, Lloh2602
	.loh AdrpAdd	Lloh2599, Lloh2600
	.loh AdrpAdd	Lloh2597, Lloh2598
	.loh AdrpLdr	Lloh2595, Lloh2596
	.loh AdrpAdd	Lloh2593, Lloh2594
	.loh AdrpAdd	Lloh2591, Lloh2592
	.loh AdrpLdr	Lloh2589, Lloh2590
	.loh AdrpAdd	Lloh2603, Lloh2604
	.loh AdrpAdd	Lloh2605, Lloh2606
	.loh AdrpAdd	Lloh2611, Lloh2612
	.loh AdrpAdrp	Lloh2609, Lloh2610
	.loh AdrpAdrp	Lloh2608, Lloh2609
	.loh AdrpAdrp	Lloh2607, Lloh2608
	.loh AdrpAdd	Lloh2613, Lloh2614
	.loh AdrpAdd	Lloh2615, Lloh2616
	.loh AdrpAdd	Lloh2617, Lloh2618
	.loh AdrpAdd	Lloh2619, Lloh2620
	.loh AdrpAdd	Lloh2643, Lloh2644
	.loh AdrpAdd	Lloh2641, Lloh2642
	.loh AdrpAdd	Lloh2639, Lloh2640
	.loh AdrpAdd	Lloh2637, Lloh2638
	.loh AdrpAdd	Lloh2635, Lloh2636
	.loh AdrpAdd	Lloh2633, Lloh2634
	.loh AdrpAdd	Lloh2631, Lloh2632
	.loh AdrpAdd	Lloh2629, Lloh2630
	.loh AdrpAdrp	Lloh2627, Lloh2629
	.loh AdrpLdr	Lloh2627, Lloh2628
	.loh AdrpLdr	Lloh2625, Lloh2626
	.loh AdrpLdr	Lloh2623, Lloh2624
	.loh AdrpAdrp	Lloh2621, Lloh2623
	.loh AdrpLdr	Lloh2621, Lloh2622
	.loh AdrpLdr	Lloh2647, Lloh2648
	.loh AdrpAdrp	Lloh2645, Lloh2647
	.loh AdrpLdr	Lloh2645, Lloh2646
	.loh AdrpLdr	Lloh2651, Lloh2652
	.loh AdrpLdr	Lloh2649, Lloh2650
	.loh AdrpLdr	Lloh2653, Lloh2654
	.loh AdrpLdr	Lloh2657, Lloh2658
	.loh AdrpLdr	Lloh2655, Lloh2656
	.loh AdrpAdd	Lloh2661, Lloh2662
	.loh AdrpLdr	Lloh2659, Lloh2660
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tsp_do_tap_up
lCPI48_0:
	.quad	0x408f400000000000              ; double 1000
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_tsp_do_tap_up:                         ; @tsp_do_tap_up
Lfunc_begin27:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception27
; %bb.0:
	pacibsp
	sub	sp, sp, #144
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
	adrp	x27, _gPendingDown@PAGE
	ldrb	w8, [x27, _gPendingDown@PAGEOFF]
	tbz	w8, #0, LBB48_4
; %bb.1:
Lloh2663:
	adrp	x8, _gPendingUx@PAGE
Lloh2664:
	ldr	d8, [x8, _gPendingUx@PAGEOFF]
Lloh2665:
	adrp	x8, _gPendingUy@PAGE
Lloh2666:
	ldr	d9, [x8, _gPendingUy@PAGEOFF]
Lloh2667:
	adrp	x8, _gPendingDownAt@PAGE
Lloh2668:
	ldr	d1, [x8, _gPendingDownAt@PAGEOFF]
	fsub	d0, d0, d1
Lloh2669:
	adrp	x8, lCPI48_0@PAGE
Lloh2670:
	ldr	d1, [x8, lCPI48_0@PAGEOFF]
	fmul	d0, d0, d1
	fmov	x8, d0
	and	x9, x8, #0x7fffffffffffffff
	sub	x10, x9, #1
	mov	x11, #4503599627370495          ; =0xfffffffffffff
	cmp	x10, x11
	cset	w10, lo
	mov	x11, #-4503599627370496         ; =0xfff0000000000000
	add	x11, x9, x11
	lsr	x11, x11, #53
	cmp	x11, #1023
	cset	w11, lo
	cmp	x8, #0
	csel	w8, wzr, w11, ge
	csel	w10, wzr, w10, ge
	mov	x11, #9218868437227405312       ; =0x7ff0000000000000
	cmp	x9, x11
	csinc	w9, w10, wzr, ne
	csinc	w9, w9, wzr, le
	orr	w8, w9, w8
	cmp	w8, #0
	movi.2d	v1, #0000000000000000
	fcsel	d10, d1, d0, ne
Lloh2671:
	adrp	x0, l__unnamed_cfstring_.840@PAGE
Lloh2672:
	add	x0, x0, l__unnamed_cfstring_.840@PAGEOFF
Lloh2673:
	adrp	x2, l__unnamed_cfstring_.667@PAGE
Lloh2674:
	add	x2, x2, l__unnamed_cfstring_.667@PAGEOFF
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov	w1, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	bl	_touchinject_phase
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh2675:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh2676:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Lloh2677:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh2678:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh2679:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh2680:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
	cbz	w21, LBB48_5
; %bb.2:
Lloh2681:
	adrp	x8, _gUps@PAGE
	ldr	x9, [x8, _gUps@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gUps@PAGEOFF]
Lloh2682:
	adrp	x8, _gTaps@PAGE
	ldr	x9, [x8, _gTaps@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gTaps@PAGEOFF]
	adrp	x9, _gHoldSampleCount@PAGE
	ldrsw	x8, [x9, _gHoldSampleCount@PAGEOFF]
	cmp	w8, #63
	b.gt	LBB48_15
; %bb.3:
	add	w10, w8, #1
	str	w10, [x9, _gHoldSampleCount@PAGEOFF]
Lloh2683:
	adrp	x9, _gHoldSamples@PAGE
Lloh2684:
	add	x9, x9, _gHoldSamples@PAGEOFF
	str	d10, [x9, x8, lsl #3]
	b	LBB48_16
LBB48_4:
Lloh2685:
	adrp	x8, _gFailures@PAGE
	ldr	x9, [x8, _gFailures@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gFailures@PAGEOFF]
Lloh2686:
	adrp	x8, _gLastError@PAGE
	ldr	x19, [x8, _gLastError@PAGEOFF]
Lloh2687:
	adrp	x9, l__unnamed_cfstring_.1109@PAGE
Lloh2688:
	add	x9, x9, l__unnamed_cfstring_.1109@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	b	LBB48_25
LBB48_5:
Lloh2689:
	adrp	x2, l__unnamed_cfstring_.524@PAGE
Lloh2690:
	add	x2, x2, l__unnamed_cfstring_.524@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh2691:
	adrp	x8, l__unnamed_cfstring_.1112@PAGE
Lloh2692:
	add	x8, x8, l__unnamed_cfstring_.1112@PAGEOFF
	cmp	x0, #0
	csel	x20, x8, x0, eq
	mov	x0, x20
	bl	_objc_retain
	mov	x0, x21
	bl	_objc_release
Lloh2693:
	adrp	x8, _gFailures@PAGE
	ldr	x9, [x8, _gFailures@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gFailures@PAGEOFF]
Lloh2694:
	adrp	x8, _gUpFails@PAGE
	ldr	x9, [x8, _gUpFails@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gUpFails@PAGEOFF]
Lloh2695:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh2696:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh2697:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.593@PAGE
Lloh2698:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.593@PAGEOFF]
	str	x20, [sp]
Lloh2699:
	adrp	x2, l__unnamed_cfstring_.1115@PAGE
Lloh2700:
	add	x2, x2, l__unnamed_cfstring_.1115@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	adrp	x28, _gLastError@PAGE
	ldr	x8, [x28, _gLastError@PAGEOFF]
	str	x0, [x28, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	str	x20, [sp]
Lloh2701:
	adrp	x0, l__unnamed_cfstring_.1118@PAGE
Lloh2702:
	add	x0, x0, l__unnamed_cfstring_.1118@PAGEOFF
	bl	_rl_log
Ltmp1993:
Lloh2703:
	adrp	x0, l__unnamed_cfstring_.743@PAGE
Lloh2704:
	add	x0, x0, l__unnamed_cfstring_.743@PAGEOFF
Lloh2705:
	adrp	x2, l__unnamed_cfstring_.667@PAGE
Lloh2706:
	add	x2, x2, l__unnamed_cfstring_.667@PAGEOFF
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov	w1, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	bl	_touchinject_phase
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1994:
; %bb.6:
Ltmp1995:
	mov	x24, x0
Lloh2707:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh2708:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1996:
; %bb.7:
Ltmp1997:
	mov	x25, x0
	mov	x1, x23
	bl	_objc_msgSend
Ltmp1998:
; %bb.8:
	mov	x26, x0
	mov	x0, x25
	bl	_objc_release
	tbnz	w26, #0, LBB48_14
; %bb.9:
Ltmp2000:
	mov	x0, #0                          ; =0x0
	bl	_touchinject_cancel_all
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2001:
; %bb.10:
Ltmp2002:
	mov	x25, x0
Lloh2709:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh2710:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2003:
; %bb.11:
Ltmp2004:
	mov	x26, x0
	mov	x1, x23
	bl	_objc_msgSend
Ltmp2005:
; %bb.12:
	mov	x23, x0
	mov	x0, x26
	bl	_objc_release
	cbz	w23, LBB48_20
; %bb.13:
	adrp	x8, _gResidualReleases@PAGE
	ldr	x9, [x8, _gResidualReleases@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gResidualReleases@PAGEOFF]
	mov	x0, x25
	bl	_objc_release
LBB48_14:
	mov	x0, x24
	bl	_objc_release
Lloh2711:
	adrp	x8, _gUps@PAGE
	ldr	x9, [x8, _gUps@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gUps@PAGEOFF]
Lloh2712:
	adrp	x8, _gCancels@PAGE
	ldr	x9, [x8, _gCancels@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gCancels@PAGEOFF]
	b	LBB48_23
LBB48_15:
Lloh2713:
	adrp	x20, _gHoldSamples@PAGE
Lloh2714:
	add	x20, x20, _gHoldSamples@PAGEOFF
	add	x1, x20, #8
	mov	x0, x20
	mov	w2, #504                        ; =0x1f8
	bl	_memmove
	str	d10, [x20, #504]
LBB48_16:
	adrp	x21, _gLastRecord@PAGE
	ldr	x8, [x21, _gLastRecord@PAGEOFF]
	cbz	x8, LBB48_18
; %bb.17:
Lloh2715:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh2716:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh2717:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh2718:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
	mov.16b	v0, v10
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x21, _gLastRecord@PAGEOFF]
Lloh2719:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh2720:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Lloh2721:
	adrp	x3, l__unnamed_cfstring_.1097@PAGE
Lloh2722:
	add	x3, x3, l__unnamed_cfstring_.1097@PAGEOFF
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x21, _gLastRecord@PAGEOFF]
Lloh2723:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.476@PAGE
Lloh2724:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.476@PAGEOFF]
	bl	_objc_msgSend
	adrp	x9, _gLastPoint@PAGE
	ldr	x8, [x9, _gLastPoint@PAGEOFF]
	str	x0, [x9, _gLastPoint@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x20, [x21, _gLastRecord@PAGEOFF]
	b	LBB48_19
LBB48_18:
	mov	x20, #0                         ; =0x0
LBB48_19:
	strb	wzr, [x27, _gPendingDown@PAGEOFF]
	str	xzr, [x21, _gLastRecord@PAGEOFF]
	b	LBB48_24
LBB48_20:
Lloh2725:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh2726:
	ldr	x23, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Ltmp2006:
Lloh2727:
	adrp	x2, l__unnamed_cfstring_.524@PAGE
Lloh2728:
	add	x2, x2, l__unnamed_cfstring_.524@PAGEOFF
	mov	x0, x25
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2007:
; %bb.21:
	mov	x22, x0
Lloh2729:
	adrp	x8, l__unnamed_cfstring_.518@PAGE
Lloh2730:
	add	x8, x8, l__unnamed_cfstring_.518@PAGEOFF
	cmp	x0, #0
	csel	x8, x8, x0, eq
Ltmp2008:
	stp	x20, x8, [sp]
Lloh2731:
	adrp	x2, l__unnamed_cfstring_.1121@PAGE
Lloh2732:
	add	x2, x2, l__unnamed_cfstring_.1121@PAGEOFF
	mov	x0, x23
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2009:
; %bb.22:
	ldr	x8, [x28, _gLastError@PAGEOFF]
	str	x0, [x28, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
LBB48_23:
	strb	wzr, [x27, _gPendingDown@PAGEOFF]
	adrp	x8, _gLastRecord@PAGE
	ldr	x0, [x8, _gLastRecord@PAGEOFF]
	str	xzr, [x8, _gLastRecord@PAGEOFF]
	bl	_objc_release
Lloh2733:
	adrp	x8, _gLastDownAt@PAGE
	str	xzr, [x8, _gLastDownAt@PAGEOFF]
Lloh2734:
	adrp	x8, _gSpamFault@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gSpamFault@PAGEOFF]
Lloh2735:
	adrp	x0, l__unnamed_cfstring_.1127@PAGE
Lloh2736:
	add	x0, x0, l__unnamed_cfstring_.1127@PAGEOFF
	bl	_tsp_finish_spam
LBB48_24:
	mov	x0, x20
	bl	_objc_release
LBB48_25:
	mov	x0, x19
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #144
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2106
	brk	#0xc471
Ltmp2106:
	b	_objc_release
LBB48_26:
Ltmp2010:
	b	LBB48_28
LBB48_27:
Ltmp1999:
LBB48_28:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB48_32
; %bb.29:
	mov	x0, x22
	bl	_objc_begin_catch
	mov	x22, x0
	bl	_objc_retain
Lloh2737:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh2738:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Ltmp2011:
	stp	x20, x22, [sp]
Lloh2739:
	adrp	x2, l__unnamed_cfstring_.1124@PAGE
Lloh2740:
	add	x2, x2, l__unnamed_cfstring_.1124@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2012:
; %bb.30:
	ldr	x8, [x28, _gLastError@PAGEOFF]
	str	x0, [x28, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB48_23
LBB48_31:
Ltmp2013:
	mov	x22, x0
	bl	_objc_end_catch
LBB48_32:
	mov	x0, x22
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh2679, Lloh2680
	.loh AdrpAdd	Lloh2677, Lloh2678
	.loh AdrpLdr	Lloh2675, Lloh2676
	.loh AdrpAdd	Lloh2673, Lloh2674
	.loh AdrpAdd	Lloh2671, Lloh2672
	.loh AdrpLdr	Lloh2669, Lloh2670
	.loh AdrpAdrp	Lloh2667, Lloh2669
	.loh AdrpLdr	Lloh2667, Lloh2668
	.loh AdrpAdrp	Lloh2665, Lloh2667
	.loh AdrpLdr	Lloh2665, Lloh2666
	.loh AdrpAdrp	Lloh2663, Lloh2665
	.loh AdrpLdr	Lloh2663, Lloh2664
	.loh AdrpAdrp	Lloh2681, Lloh2682
	.loh AdrpAdd	Lloh2683, Lloh2684
	.loh AdrpAdd	Lloh2687, Lloh2688
	.loh AdrpAdrp	Lloh2685, Lloh2686
	.loh AdrpAdd	Lloh2705, Lloh2706
	.loh AdrpAdd	Lloh2703, Lloh2704
	.loh AdrpAdd	Lloh2701, Lloh2702
	.loh AdrpAdd	Lloh2699, Lloh2700
	.loh AdrpLdr	Lloh2697, Lloh2698
	.loh AdrpAdrp	Lloh2695, Lloh2697
	.loh AdrpLdr	Lloh2695, Lloh2696
	.loh AdrpAdrp	Lloh2694, Lloh2695
	.loh AdrpAdrp	Lloh2693, Lloh2694
	.loh AdrpAdd	Lloh2691, Lloh2692
	.loh AdrpAdd	Lloh2689, Lloh2690
	.loh AdrpAdd	Lloh2707, Lloh2708
	.loh AdrpAdd	Lloh2709, Lloh2710
	.loh AdrpAdrp	Lloh2711, Lloh2712
	.loh AdrpAdd	Lloh2713, Lloh2714
	.loh AdrpLdr	Lloh2723, Lloh2724
	.loh AdrpAdd	Lloh2721, Lloh2722
	.loh AdrpLdr	Lloh2719, Lloh2720
	.loh AdrpLdr	Lloh2717, Lloh2718
	.loh AdrpAdrp	Lloh2715, Lloh2717
	.loh AdrpLdr	Lloh2715, Lloh2716
	.loh AdrpAdd	Lloh2727, Lloh2728
	.loh AdrpLdr	Lloh2725, Lloh2726
	.loh AdrpAdd	Lloh2731, Lloh2732
	.loh AdrpAdd	Lloh2729, Lloh2730
	.loh AdrpAdd	Lloh2735, Lloh2736
	.loh AdrpAdrp	Lloh2733, Lloh2734
	.loh AdrpAdd	Lloh2739, Lloh2740
	.loh AdrpLdr	Lloh2737, Lloh2738
Lfunc_end27:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table48:
Lexception27:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase27-Lttbaseref27
Lttbaseref27:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end27-Lcst_begin27
Lcst_begin27:
	.uleb128 Lfunc_begin27-Lfunc_begin27    ; >> Call Site 1 <<
	.uleb128 Ltmp1993-Lfunc_begin27         ;   Call between Lfunc_begin27 and Ltmp1993
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1993-Lfunc_begin27         ; >> Call Site 2 <<
	.uleb128 Ltmp1998-Ltmp1993              ;   Call between Ltmp1993 and Ltmp1998
	.uleb128 Ltmp1999-Lfunc_begin27         ;     jumps to Ltmp1999
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1998-Lfunc_begin27         ; >> Call Site 3 <<
	.uleb128 Ltmp2000-Ltmp1998              ;   Call between Ltmp1998 and Ltmp2000
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2000-Lfunc_begin27         ; >> Call Site 4 <<
	.uleb128 Ltmp2005-Ltmp2000              ;   Call between Ltmp2000 and Ltmp2005
	.uleb128 Ltmp2010-Lfunc_begin27         ;     jumps to Ltmp2010
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2005-Lfunc_begin27         ; >> Call Site 5 <<
	.uleb128 Ltmp2006-Ltmp2005              ;   Call between Ltmp2005 and Ltmp2006
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2006-Lfunc_begin27         ; >> Call Site 6 <<
	.uleb128 Ltmp2009-Ltmp2006              ;   Call between Ltmp2006 and Ltmp2009
	.uleb128 Ltmp2010-Lfunc_begin27         ;     jumps to Ltmp2010
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2009-Lfunc_begin27         ; >> Call Site 7 <<
	.uleb128 Ltmp2011-Ltmp2009              ;   Call between Ltmp2009 and Ltmp2011
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2011-Lfunc_begin27         ; >> Call Site 8 <<
	.uleb128 Ltmp2012-Ltmp2011              ;   Call between Ltmp2011 and Ltmp2012
	.uleb128 Ltmp2013-Lfunc_begin27         ;     jumps to Ltmp2013
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2012-Lfunc_begin27         ; >> Call Site 9 <<
	.uleb128 Lfunc_end27-Ltmp2012           ;   Call between Ltmp2012 and Lfunc_end27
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
Ltmp2107:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2107
Lttbase27:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tsp_finish_spam
_tsp_finish_spam:                       ; @tsp_finish_spam
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #96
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
	mov	x19, x0
	bl	_objc_retain
	adrp	x8, _gMachine@PAGE
	mov	w9, #4                          ; =0x4
	str	w9, [x8, _gMachine@PAGEOFF]
Lloh2741:
	adrp	x20, _gLock@PAGE
Lloh2742:
	add	x20, x20, _gLock@PAGEOFF
	mov	x0, x20
	bl	_pthread_mutex_lock
	adrp	x8, _gShared@PAGE+8
	str	wzr, [x8, _gShared@PAGEOFF+8]
	mov	x0, x20
	bl	_pthread_mutex_unlock
	bl	_tsp_fast_timer_stop
Lloh2743:
	adrp	x8, _gPassThrough@PAGE
Lloh2744:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	wzr, [x8]
	bl	_tsp_apply_button_style
Lloh2745:
	adrp	x8, l__unnamed_cfstring_.518@PAGE
Lloh2746:
	add	x8, x8, l__unnamed_cfstring_.518@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
Lloh2747:
	adrp	x9, _gTaps@PAGE
Lloh2748:
	ldr	x9, [x9, _gTaps@PAGEOFF]
Lloh2749:
	adrp	x10, _gDowns@PAGE
Lloh2750:
	ldr	x10, [x10, _gDowns@PAGEOFF]
Lloh2751:
	adrp	x11, _gUps@PAGE
Lloh2752:
	ldr	x11, [x11, _gUps@PAGEOFF]
	adrp	x12, _gSpamFault@PAGE
	ldrb	w12, [x12, _gSpamFault@PAGEOFF]
	stp	x11, x12, [sp, #24]
	stp	x9, x10, [sp, #8]
	str	x8, [sp]
Lloh2753:
	adrp	x0, l__unnamed_cfstring_.1130@PAGE
Lloh2754:
	add	x0, x0, l__unnamed_cfstring_.1130@PAGEOFF
	bl	_rl_log
	adrp	x8, _gSimulated@PAGE
	ldrb	w8, [x8, _gSimulated@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB49_2
; %bb.1:
	mov	x0, x20
	bl	_pthread_mutex_lock
Lloh2755:
	adrp	x8, _gShared@PAGE+160
Lloh2756:
	ldr	w21, [x8, _gShared@PAGEOFF+160]
	mov	x0, x20
	bl	_pthread_mutex_unlock
Lloh2757:
	adrp	x8, l__unnamed_cfstring_.893@PAGE
Lloh2758:
	add	x8, x8, l__unnamed_cfstring_.893@PAGEOFF
	cmp	x19, #0
	csel	x1, x8, x19, eq
	mov	x0, x21
	bl	_tsp_end_session
LBB49_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #96
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2108
	brk	#0xc471
Ltmp2108:
	b	_objc_release
	.loh AdrpAdd	Lloh2753, Lloh2754
	.loh AdrpLdr	Lloh2751, Lloh2752
	.loh AdrpLdr	Lloh2749, Lloh2750
	.loh AdrpLdr	Lloh2747, Lloh2748
	.loh AdrpAdd	Lloh2745, Lloh2746
	.loh AdrpAdd	Lloh2743, Lloh2744
	.loh AdrpAdd	Lloh2741, Lloh2742
	.loh AdrpAdd	Lloh2757, Lloh2758
	.loh AdrpLdr	Lloh2755, Lloh2756
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __tsp_pref_changed_block_invoke
___tsp_pref_changed_block_invoke:       ; @__tsp_pref_changed_block_invoke
	.cfi_startproc
; %bb.0:
	b	_tsp_pref_changed
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __tsp_pref_changed_block_invoke_2
___tsp_pref_changed_block_invoke_2:     ; @__tsp_pref_changed_block_invoke_2
Lfunc_begin28:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception28
; %bb.0:
	pacibsp
	sub	sp, sp, #160
	stp	d9, d8, [sp, #112]              ; 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #144]            ; 16-byte Folded Spill
	add	x29, sp, #144
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset b8, -40
	.cfi_offset b9, -48
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB51_13
; %bb.1:
Lloh2759:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh2760:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh2761:
	ldr	w8, [x8]
Lloh2762:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh2763:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh2764:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB51_13
; %bb.2:
Ltmp2014:
Lloh2765:
	adrp	x0, l__unnamed_cfstring_.1143@PAGE
Lloh2766:
	add	x0, x0, l__unnamed_cfstring_.1143@PAGEOFF
	bl	_tsp_abort_session
Ltmp2015:
; %bb.3:
Ltmp2016:
	bl	_tsp_drop_stale_button
Ltmp2017:
; %bb.4:
Ltmp2018:
	bl	_tsp_refresh_geometry
Ltmp2019:
; %bb.5:
Ltmp2020:
	bl	_tsp_prefs_load
Ltmp2021:
; %bb.6:
	adrp	x19, _gEnabledPref@PAGE
	ldrb	w8, [x19, _gEnabledPref@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB51_10
; %bb.7:
Ltmp2024:
	mov	w0, #1                          ; =0x1
	bl	_tsp_button_show
Ltmp2025:
; %bb.8:
	tbnz	w0, #0, LBB51_11
; %bb.9:
Lloh2767:
	adrp	x8, _gLastError@PAGE
Lloh2768:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh2769:
	adrp	x9, l__unnamed_cfstring_.518@PAGE
Lloh2770:
	add	x9, x9, l__unnamed_cfstring_.518@PAGEOFF
	cmp	x8, #0
	csel	x8, x9, x8, eq
Ltmp2026:
	str	x8, [sp]
Lloh2771:
	adrp	x0, l__unnamed_cfstring_.1146@PAGE
Lloh2772:
	add	x0, x0, l__unnamed_cfstring_.1146@PAGEOFF
	bl	_rl_log
Ltmp2027:
	b	LBB51_11
LBB51_10:
Ltmp2022:
	mov	w0, #0                          ; =0x0
	bl	_tsp_button_show
Ltmp2023:
LBB51_11:
	ldrb	w19, [x19, _gEnabledPref@PAGEOFF]
Lloh2773:
	adrp	x8, _gButtonShown@PAGE
	ldrb	w20, [x8, _gButtonShown@PAGEOFF]
Lloh2774:
	adrp	x8, _gCfg@PAGE
Lloh2775:
	add	x8, x8, _gCfg@PAGEOFF
	ldr	d8, [x8]
	ldr	w0, [x8, #80]
Ltmp2028:
	bl	_tsp_shape_name
Ltmp2029:
; %bb.12:
Lloh2776:
	adrp	x8, _gCfg@PAGE+8
Lloh2777:
	add	x8, x8, _gCfg@PAGEOFF+8
	ldp	q0, q1, [x8]
	ldp	q2, q3, [x8, #32]
	ldr	d4, [x8, #64]
	adrp	x8, _gHasSavedPos@PAGE
	ldrb	w8, [x8, _gHasSavedPos@PAGEOFF]
Ltmp2030:
	str	x8, [sp, #104]
	str	d4, [sp, #96]
	stp	q2, q3, [sp, #64]
	stp	q0, q1, [sp, #32]
	str	x0, [sp, #24]
	str	d8, [sp, #16]
Lloh2778:
	adrp	x0, l__unnamed_cfstring_.1149@PAGE
Lloh2779:
	add	x0, x0, l__unnamed_cfstring_.1149@PAGEOFF
	stp	x19, x20, [sp]
	bl	_rl_log
Ltmp2031:
LBB51_13:
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #112]              ; 16-byte Folded Reload
	add	sp, sp, #160
	retab
LBB51_14:
Ltmp2032:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB51_19
; %bb.15:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2780:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh2781:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
Lloh2782:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.593@PAGE
Lloh2783:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.593@PAGEOFF]
Ltmp2033:
	str	x19, [sp]
Lloh2784:
	adrp	x2, l__unnamed_cfstring_.1137@PAGE
Lloh2785:
	add	x2, x2, l__unnamed_cfstring_.1137@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2034:
; %bb.16:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp2035:
	str	x19, [sp]
Lloh2786:
	adrp	x0, l__unnamed_cfstring_.1140@PAGE
Lloh2787:
	add	x0, x0, l__unnamed_cfstring_.1140@PAGEOFF
	bl	_rl_log
Ltmp2036:
; %bb.17:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #112]              ; 16-byte Folded Reload
	add	sp, sp, #160
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2109
	brk	#0xc471
Ltmp2109:
	b	_objc_end_catch
LBB51_18:
Ltmp2037:
	mov	x19, x0
	bl	_objc_end_catch
LBB51_19:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh2762, Lloh2763, Lloh2764
	.loh AdrpLdrGotLdr	Lloh2759, Lloh2760, Lloh2761
	.loh AdrpAdd	Lloh2765, Lloh2766
	.loh AdrpAdd	Lloh2771, Lloh2772
	.loh AdrpAdd	Lloh2769, Lloh2770
	.loh AdrpLdr	Lloh2767, Lloh2768
	.loh AdrpAdd	Lloh2774, Lloh2775
	.loh AdrpAdrp	Lloh2773, Lloh2774
	.loh AdrpAdd	Lloh2778, Lloh2779
	.loh AdrpAdd	Lloh2776, Lloh2777
	.loh AdrpAdd	Lloh2784, Lloh2785
	.loh AdrpLdr	Lloh2782, Lloh2783
	.loh AdrpAdrp	Lloh2780, Lloh2782
	.loh AdrpLdr	Lloh2780, Lloh2781
	.loh AdrpAdd	Lloh2786, Lloh2787
Lfunc_end28:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table51:
Lexception28:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase28-Lttbaseref28
Lttbaseref28:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end28-Lcst_begin28
Lcst_begin28:
	.uleb128 Ltmp2014-Lfunc_begin28         ; >> Call Site 1 <<
	.uleb128 Ltmp2031-Ltmp2014              ;   Call between Ltmp2014 and Ltmp2031
	.uleb128 Ltmp2032-Lfunc_begin28         ;     jumps to Ltmp2032
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp2031-Lfunc_begin28         ; >> Call Site 2 <<
	.uleb128 Ltmp2033-Ltmp2031              ;   Call between Ltmp2031 and Ltmp2033
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2033-Lfunc_begin28         ; >> Call Site 3 <<
	.uleb128 Ltmp2034-Ltmp2033              ;   Call between Ltmp2033 and Ltmp2034
	.uleb128 Ltmp2037-Lfunc_begin28         ;     jumps to Ltmp2037
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2034-Lfunc_begin28         ; >> Call Site 4 <<
	.uleb128 Ltmp2035-Ltmp2034              ;   Call between Ltmp2034 and Ltmp2035
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2035-Lfunc_begin28         ; >> Call Site 5 <<
	.uleb128 Ltmp2036-Ltmp2035              ;   Call between Ltmp2035 and Ltmp2036
	.uleb128 Ltmp2037-Lfunc_begin28         ;     jumps to Ltmp2037
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2036-Lfunc_begin28         ; >> Call Site 6 <<
	.uleb128 Lfunc_end28-Ltmp2036           ;   Call between Ltmp2036 and Lfunc_end28
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end28:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2110:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2110
Lttbase28:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tsp_pref_number
_tsp_pref_number:                       ; @tsp_pref_number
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
	mov.16b	v8, v0
	mov	x1, x0
Lloh2788:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh2789:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	bl	_prefs_get
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	d8, [sp, #8]
	add	x1, sp, #8
	bl	_tsp_obj_double
	ldr	d0, [sp, #8]
	cmp	w0, #0
	fcsel	d8, d0, d8, ne
	mov	x0, x19
	bl	_objc_release
	mov.16b	v0, v8
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
	.loh AdrpAdd	Lloh2788, Lloh2789
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"TapSpam"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	7                               ; 0x7

	.section	__DATA,__const
	.globl	_kTapSpamTweakIdentifier        ; @kTapSpamTweakIdentifier
	.p2align	3, 0x0
_kTapSpamTweakIdentifier:
	.quad	l__unnamed_cfstring_

.zerofill __DATA,__bss,_gTSShapeAtomic,4,2 ; @gTSShapeAtomic
.zerofill __DATA,__bss,_gTSSizeMilliPt,4,2 ; @gTSSizeMilliPt
	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_:                     ; @OBJC_CLASS_NAME_
	.asciz	"TapSpamButtonView"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_TapSpamButtonView"
__OBJC_METACLASS_RO_$_TapSpamButtonView:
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
	.globl	_OBJC_METACLASS_$_TapSpamButtonView ; @"OBJC_METACLASS_$_TapSpamButtonView"
	.p2align	3, 0x0
_OBJC_METACLASS_$_TapSpamButtonView:
	.quad	_OBJC_METACLASS_$_NSProxy@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_TapSpamButtonView@AUTH(da,25080,addr)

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

l_OBJC_METH_VAR_NAME_.4:                ; @OBJC_METH_VAR_NAME_.4
	.asciz	"pointInside:withEvent:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.5:                ; @OBJC_METH_VAR_TYPE_.5
	.asciz	"B40@0:8{CGPoint=dd}16@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.6:                ; @OBJC_METH_VAR_NAME_.6
	.asciz	"hitTest:withEvent:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.7:                ; @OBJC_METH_VAR_TYPE_.7
	.asciz	"@40@0:8{CGPoint=dd}16@32"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_TapSpamButtonView"
__OBJC_$_INSTANCE_METHODS_TapSpamButtonView:
	.long	24                              ; 0x18
	.long	6                               ; 0x6
	.quad	l_OBJC_METH_VAR_NAME_
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[TapSpamButtonView touchesBegan:withEvent:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.1
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[TapSpamButtonView touchesMoved:withEvent:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.2
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[TapSpamButtonView touchesEnded:withEvent:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.3
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[TapSpamButtonView touchesCancelled:withEvent:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.4
	.quad	l_OBJC_METH_VAR_TYPE_.5
	.quad	"-[TapSpamButtonView pointInside:withEvent:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.6
	.quad	l_OBJC_METH_VAR_TYPE_.7
	.quad	"-[TapSpamButtonView hitTest:withEvent:]"@AUTH(ia,0,addr)

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_TapSpamButtonView"
__OBJC_CLASS_RO_$_TapSpamButtonView:
	.long	128                             ; 0x80
	.long	8                               ; 0x8
	.long	8                               ; 0x8
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_
	.quad	__OBJC_$_INSTANCE_METHODS_TapSpamButtonView@AUTH(da,49936,addr)
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_TapSpamButtonView ; @"OBJC_CLASS_$_TapSpamButtonView"
	.p2align	3, 0x0
_OBJC_CLASS_$_TapSpamButtonView:
	.quad	_OBJC_METACLASS_$_TapSpamButtonView@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_TapSpamButtonView@AUTH(da,25080,addr)

	.globl	_OBJC_CLASS_$_TapSpamButtonWindow ; @"OBJC_CLASS_$_TapSpamButtonWindow"
	.p2align	3, 0x0
_OBJC_CLASS_$_TapSpamButtonWindow:
	.quad	_OBJC_METACLASS_$_TapSpamButtonWindow@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_TapSpamButtonWindow@AUTH(da,25080,addr)

	.section	__DATA,__objc_superrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_SUP_REFS_$_"
l_OBJC_CLASSLIST_SUP_REFS_$_:
	.quad	_OBJC_CLASS_$_TapSpamButtonWindow

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_.6

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_.8:                   ; @OBJC_CLASS_NAME_.8
	.asciz	"TapSpamButtonWindow"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_TapSpamButtonWindow"
__OBJC_METACLASS_RO_$_TapSpamButtonWindow:
	.long	129                             ; 0x81
	.long	40                              ; 0x28
	.long	40                              ; 0x28
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.8
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_METACLASS_$_TapSpamButtonWindow ; @"OBJC_METACLASS_$_TapSpamButtonWindow"
	.p2align	3, 0x0
_OBJC_METACLASS_$_TapSpamButtonWindow:
	.quad	_OBJC_METACLASS_$_NSProxy@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_TapSpamButtonWindow@AUTH(da,25080,addr)

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_TapSpamButtonWindow"
__OBJC_$_INSTANCE_METHODS_TapSpamButtonWindow:
	.long	24                              ; 0x18
	.long	2                               ; 0x2
	.quad	l_OBJC_METH_VAR_NAME_.4
	.quad	l_OBJC_METH_VAR_TYPE_.5
	.quad	"-[TapSpamButtonWindow pointInside:withEvent:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.6
	.quad	l_OBJC_METH_VAR_TYPE_.7
	.quad	"-[TapSpamButtonWindow hitTest:withEvent:]"@AUTH(ia,0,addr)

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_TapSpamButtonWindow"
__OBJC_CLASS_RO_$_TapSpamButtonWindow:
	.long	128                             ; 0x80
	.long	8                               ; 0x8
	.long	8                               ; 0x8
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.8
	.quad	__OBJC_$_INSTANCE_METHODS_TapSpamButtonWindow@AUTH(da,49936,addr)
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__TEXT,__cstring,cstring_literals
l_.str.11:                              ; @.str.11
	.asciz	"none"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.12
l__unnamed_cfstring_.12:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.11
	.quad	4                               ; 0x4

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @gRotationSource
_gRotationSource:
	.quad	l__unnamed_cfstring_.12

.zerofill __DATA,__bss,_gInstalled,1,0  ; @gInstalled
.zerofill __DATA,__bss,_gSessionActive,1,0 ; @gSessionActive
.zerofill __DATA,__bss,_gMachine,136,3  ; @gMachine
.zerofill __DATA,__bss,_gButtonWin,8,3  ; @gButtonWin
	.p2align	3, 0x0                          ; @gLock
_gLock:
	.quad	850045863                       ; 0x32aaaba7
	.space	56

.zerofill __DATA,__bss,_gShared,168,4   ; @gShared
.zerofill __DATA,__bss,_gRotation,4,2   ; @gRotation
	.p2align	3, 0x0                          ; @gNatW
_gNatW:
	.quad	0x4079200000000000              ; double 402

	.p2align	3, 0x0                          ; @gNatH
_gNatH:
	.quad	0x408b500000000000              ; double 874

.zerofill __DATA,__bss,_gCfg,88,3       ; @gCfg
	.section	__TEXT,__cstring,cstring_literals
l_.str.14:                              ; @.str.14
	.asciz	"downFingers"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.15
l__unnamed_cfstring_.15:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.14
	.quad	11                              ; 0xb

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.16:               ; @OBJC_METH_VAR_NAME_.16
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.17
_OBJC_SELECTOR_REFERENCES_.17:
	.quad	l_OBJC_METH_VAR_NAME_.16

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__cstring,cstring_literals
l_.str.19:                              ; @.str.19
	.asciz	"downFingerCount"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.20
l__unnamed_cfstring_.20:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.19
	.quad	15                              ; 0xf

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.21"
_OBJC_CLASSLIST_REFERENCES_$_.21:
	.quad	_OBJC_CLASS_$_NSNumber

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.22:               ; @OBJC_METH_VAR_NAME_.22
	.asciz	"longLongValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.23
_OBJC_SELECTOR_REFERENCES_.23:
	.quad	l_OBJC_METH_VAR_NAME_.22

	.section	__TEXT,__cstring,cstring_literals
l_.str.25:                              ; @.str.25
	.asciz	"residualDown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.26
l__unnamed_cfstring_.26:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.25
	.quad	12                              ; 0xc

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.27:               ; @OBJC_METH_VAR_NAME_.27
	.asciz	"boolValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.28
_OBJC_SELECTOR_REFERENCES_.28:
	.quad	l_OBJC_METH_VAR_NAME_.27

.zerofill __DATA,__bss,_gDowns,8,3      ; @gDowns
.zerofill __DATA,__bss,_gUps,8,3        ; @gUps
.zerofill __DATA,__bss,_gPendingDown,1,0 ; @gPendingDown
.zerofill __DATA,__bss,_gIntervalSampleCount,4,2 ; @gIntervalSampleCount
.zerofill __DATA,__bss,_gIntervalSamples,512,3 ; @gIntervalSamples
.zerofill __DATA,__bss,_gHoldSamples,512,3 ; @gHoldSamples
.zerofill __DATA,__bss,_gHoldSampleCount,4,2 ; @gHoldSampleCount
.zerofill __DATA,__bss,_gPointXs,512,3  ; @gPointXs
.zerofill __DATA,__bss,_gPointSampleCount,4,2 ; @gPointSampleCount
.zerofill __DATA,__bss,_gPointYs,512,3  ; @gPointYs
.zerofill __DATA,__bss,_gTaps,8,3       ; @gTaps
.zerofill __DATA,__bss,_gFailures,8,3   ; @gFailures
.zerofill __DATA,__bss,_gSessions,8,3   ; @gSessions
.zerofill __DATA,__bss,_gLongPressStarts,8,3 ; @gLongPressStarts
.zerofill __DATA,__bss,_gDrags,8,3      ; @gDrags
.zerofill __DATA,__bss,_gShortPresses,8,3 ; @gShortPresses
.zerofill __DATA,__bss,_gCancels,8,3    ; @gCancels
.zerofill __DATA,__bss,_gUpFails,8,3    ; @gUpFails
.zerofill __DATA,__bss,_gResidualReleases,8,3 ; @gResidualReleases
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.29"
_OBJC_CLASSLIST_REFERENCES_$_.29:
	.quad	_OBJC_CLASS_$_NSMutableDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.30:               ; @OBJC_METH_VAR_NAME_.30
	.asciz	"dictionary"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.31
_OBJC_SELECTOR_REFERENCES_.31:
	.quad	l_OBJC_METH_VAR_NAME_.30

	.section	__TEXT,__cstring,cstring_literals
l_.str.33:                              ; @.str.33
	.asciz	"ok"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.34
l__unnamed_cfstring_.34:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.33
	.quad	2                               ; 0x2

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.35:               ; @OBJC_METH_VAR_NAME_.35
	.asciz	"setObject:forKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.36
_OBJC_SELECTOR_REFERENCES_.36:
	.quad	l_OBJC_METH_VAR_NAME_.35

	.section	__TEXT,__cstring,cstring_literals
l_.str.38:                              ; @.str.38
	.asciz	"tweak"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.39
l__unnamed_cfstring_.39:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.38
	.quad	5                               ; 0x5

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.41
l_.str.41:
	.short	36899                           ; 0x9023
	.short	25171                           ; 0x6253
	.short	12508                           ; 0x30dc
	.short	12479                           ; 0x30bf
	.short	12531                           ; 0x30f3
	.short	65288                           ; 0xff08
	.short	84                              ; 0x54
	.short	97                              ; 0x61
	.short	112                             ; 0x70
	.short	83                              ; 0x53
	.short	112                             ; 0x70
	.short	97                              ; 0x61
	.short	109                             ; 0x6d
	.short	65289                           ; 0xff09
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.42
l__unnamed_cfstring_.42:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.41
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.44:                              ; @.str.44
	.asciz	"displayName"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.45
l__unnamed_cfstring_.45:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.44
	.quad	11                              ; 0xb

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.46:               ; @OBJC_METH_VAR_NAME_.46
	.asciz	"numberWithBool:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.47
_OBJC_SELECTOR_REFERENCES_.47:
	.quad	l_OBJC_METH_VAR_NAME_.46

	.section	__TEXT,__cstring,cstring_literals
l_.str.49:                              ; @.str.49
	.asciz	"installed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.50
l__unnamed_cfstring_.50:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.49
	.quad	9                               ; 0x9

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.51:               ; @OBJC_METH_VAR_NAME_.51
	.asciz	"numberWithInt:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.52
_OBJC_SELECTOR_REFERENCES_.52:
	.quad	l_OBJC_METH_VAR_NAME_.51

	.section	__TEXT,__cstring,cstring_literals
l_.str.54:                              ; @.str.54
	.asciz	"injected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.55
l__unnamed_cfstring_.55:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.54
	.quad	8                               ; 0x8

.zerofill __DATA,__bss,_gEnabledPref,1,0 ; @gEnabledPref
	.section	__TEXT,__cstring,cstring_literals
l_.str.57:                              ; @.str.57
	.asciz	"enabled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.58
l__unnamed_cfstring_.58:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.57
	.quad	7                               ; 0x7

.zerofill __DATA,__bss,_gButtonShown,1,0 ; @gButtonShown
	.section	__TEXT,__cstring,cstring_literals
l_.str.60:                              ; @.str.60
	.asciz	"shown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.61
l__unnamed_cfstring_.61:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.60
	.quad	5                               ; 0x5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.62:               ; @OBJC_METH_VAR_NAME_.62
	.asciz	"numberWithDouble:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.63
_OBJC_SELECTOR_REFERENCES_.63:
	.quad	l_OBJC_METH_VAR_NAME_.62

	.section	__TEXT,__cstring,cstring_literals
l_.str.65:                              ; @.str.65
	.asciz	"level"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.66
l__unnamed_cfstring_.66:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.65
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.68:                              ; @.str.68
	.asciz	"[tapspam]"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.69
l__unnamed_cfstring_.69:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.68
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.71:                              ; @.str.71
	.asciz	"logTag"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.72
l__unnamed_cfstring_.72:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.71
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.74:                              ; @.str.74
	.asciz	"holding"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.75
l__unnamed_cfstring_.75:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.74
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.77:                              ; @.str.77
	.asciz	"dragging"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.78
l__unnamed_cfstring_.78:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.77
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.80:                              ; @.str.80
	.asciz	"spamActive"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.81
l__unnamed_cfstring_.81:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.80
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.83:                              ; @.str.83
	.asciz	"simulated"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.84
l__unnamed_cfstring_.84:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.83
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.86:                              ; @.str.86
	.asciz	"passThrough"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.87
l__unnamed_cfstring_.87:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.86
	.quad	11                              ; 0xb

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.88"
_OBJC_CLASSLIST_REFERENCES_$_.88:
	.quad	_OBJC_CLASS_$_NSString

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.89:               ; @OBJC_METH_VAR_NAME_.89
	.asciz	"stringWithUTF8String:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.90
_OBJC_SELECTOR_REFERENCES_.90:
	.quad	l_OBJC_METH_VAR_NAME_.89

	.section	__TEXT,__cstring,cstring_literals
l_.str.92:                              ; @.str.92
	.asciz	"state"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.93
l__unnamed_cfstring_.93:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.92
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.95:                              ; @.str.95
	.asciz	"stateCode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.96
l__unnamed_cfstring_.96:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.95
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.98:                              ; @.str.98
	.asciz	"sessionActive"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.99
l__unnamed_cfstring_.99:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.98
	.quad	13                              ; 0xd

.zerofill __DATA,__bss,_gFastTimer,8,3  ; @gFastTimer
	.section	__TEXT,__cstring,cstring_literals
l_.str.101:                             ; @.str.101
	.asciz	"timerRunning"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.102
l__unnamed_cfstring_.102:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.101
	.quad	12                              ; 0xc

.zerofill __DATA,__bss,_gIdleTimer,8,3  ; @gIdleTimer
	.section	__TEXT,__cstring,cstring_literals
l_.str.104:                             ; @.str.104
	.asciz	"timerIntervalMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.105
l__unnamed_cfstring_.105:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.104
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.107:                             ; @.str.107
	.asciz	"x"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.108
l__unnamed_cfstring_.108:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.107
	.quad	1                               ; 0x1

.zerofill __DATA,__bss,_gButtonUx,8,3   ; @gButtonUx
	.section	__TEXT,__cstring,cstring_literals
l_.str.110:                             ; @.str.110
	.asciz	"y"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.111
l__unnamed_cfstring_.111:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.110
	.quad	1                               ; 0x1

.zerofill __DATA,__bss,_gButtonUy,8,3   ; @gButtonUy
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.112"
_OBJC_CLASSLIST_REFERENCES_$_.112:
	.quad	_OBJC_CLASS_$_NSDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.113:              ; @OBJC_METH_VAR_NAME_.113
	.asciz	"dictionaryWithObjects:forKeys:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.114
_OBJC_SELECTOR_REFERENCES_.114:
	.quad	l_OBJC_METH_VAR_NAME_.113

	.section	__TEXT,__cstring,cstring_literals
l_.str.116:                             ; @.str.116
	.asciz	"buttonCenterUpright"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.117
l__unnamed_cfstring_.117:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.116
	.quad	19                              ; 0x13

.zerofill __DATA,__bss,_gButtonNatX,8,3 ; @gButtonNatX
.zerofill __DATA,__bss,_gButtonNatY,8,3 ; @gButtonNatY
	.section	__TEXT,__cstring,cstring_literals
l_.str.119:                             ; @.str.119
	.asciz	"buttonCenterNatural"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.120
l__unnamed_cfstring_.120:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.119
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.122:                             ; @.str.122
	.asciz	"centerUpright"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.123
l__unnamed_cfstring_.123:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.122
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.125:                             ; @.str.125
	.asciz	"centerNatural"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.126
l__unnamed_cfstring_.126:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.125
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.128:                             ; @.str.128
	.asciz	"frameUpright"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.129
l__unnamed_cfstring_.129:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.128
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.131:                             ; @.str.131
	.asciz	"width"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.132
l__unnamed_cfstring_.132:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.131
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.134:                             ; @.str.134
	.asciz	"height"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.135
l__unnamed_cfstring_.135:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.134
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.137:                             ; @.str.137
	.asciz	"frameNatural"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.138
l__unnamed_cfstring_.138:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.137
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.140:                             ; @.str.140
	.asciz	"defaultCenterUpright"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.141
l__unnamed_cfstring_.141:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.140
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.143:                             ; @.str.143
	.asciz	"sizePt"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.144
l__unnamed_cfstring_.144:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.143
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.146:                             ; @.str.146
	.asciz	"shape"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.147
l__unnamed_cfstring_.147:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.146
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.149:                             ; @.str.149
	.asciz	"opacity"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.150
l__unnamed_cfstring_.150:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.149
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.152:                             ; @.str.152
	.asciz	"cornerRadius"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.153
l__unnamed_cfstring_.153:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.152
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.155:                             ; @.str.155
	.asciz	"windowClass"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.156
l__unnamed_cfstring_.156:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.155
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.158:                             ; @.str.158
	.asciz	"TapSpamButtonWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.159
l__unnamed_cfstring_.159:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.158
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.161:                             ; @.str.161
	.asciz	"viewClass"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.162
l__unnamed_cfstring_.162:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.161
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.164:                             ; @.str.164
	.asciz	"TapSpamButtonView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.165
l__unnamed_cfstring_.165:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.164
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.167:                             ; @.str.167
	.asciz	"windowLevel"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.168
l__unnamed_cfstring_.168:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.167
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.170:                             ; @.str.170
	.asciz	"windowMode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.171
l__unnamed_cfstring_.171:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.170
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.173:                             ; @.str.173
	.asciz	"rotated"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.174
l__unnamed_cfstring_.174:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.173
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.176:                             ; @.str.176
	.asciz	"natural"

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
	.asciz	"windowFrame"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.180
l__unnamed_cfstring_.180:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.179
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.182:                             ; @.str.182
	.asciz	"windowFrameValid"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.183
l__unnamed_cfstring_.183:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.182
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.185:                             ; @.str.185
	.asciz	"windowWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.186
l__unnamed_cfstring_.186:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.185
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.188:                             ; @.str.188
	.asciz	"windowHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.189
l__unnamed_cfstring_.189:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.188
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.191:                             ; @.str.191
	.asciz	"exists"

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
	.asciz	"button"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.195
l__unnamed_cfstring_.195:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.194
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.197:                             ; @.str.197
	.asciz	"radius"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.198
l__unnamed_cfstring_.198:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.197
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.200:                             ; @.str.200
	.asciz	"innerRadius"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.201
l__unnamed_cfstring_.201:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.200
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.203:                             ; @.str.203
	.asciz	"halfExtent"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.204
l__unnamed_cfstring_.204:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.203
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.206:                             ; @.str.206
	.asciz	"innerPadPt"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.207
l__unnamed_cfstring_.207:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.206
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.209:                             ; @.str.209
	.asciz	"description"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.210
l__unnamed_cfstring_.210:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.209
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.212:                             ; @.str.212
	.asciz	"uniform random point inside the circle (r = (size/2 - pad) * sqrt(u), angle = 2*pi*v)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.213
l__unnamed_cfstring_.213:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.212
	.quad	85                              ; 0x55

	.section	__TEXT,__cstring,cstring_literals
l_.str.215:                             ; @.str.215
	.asciz	"random point inside the rounded-rect shape (1.5 pt inside)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.216
l__unnamed_cfstring_.216:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.215
	.quad	58                              ; 0x3a

	.section	__TEXT,__cstring,cstring_literals
l_.str.218:                             ; @.str.218
	.asciz	"random point inside the square (1.5 pt inside)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.219
l__unnamed_cfstring_.219:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.218
	.quad	46                              ; 0x2e

	.section	__TEXT,__cstring,cstring_literals
l_.str.221:                             ; @.str.221
	.asciz	"spamRange"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.222
l__unnamed_cfstring_.222:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.221
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.224:                             ; @.str.224
	.asciz	"xNat"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.225
l__unnamed_cfstring_.225:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.224
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.227:                             ; @.str.227
	.asciz	"yNat"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.228
l__unnamed_cfstring_.228:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.227
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.230:                             ; @.str.230
	.asciz	"hasSavedPos"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.231
l__unnamed_cfstring_.231:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.230
	.quad	11                              ; 0xb

.zerofill __DATA,__bss,_gHasSavedPos,1,0 ; @gHasSavedPos
	.section	__TEXT,__cstring,cstring_literals
l_.str.233:                             ; @.str.233
	.asciz	"buttonSizePt"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.234
l__unnamed_cfstring_.234:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.233
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.236:                             ; @.str.236
	.asciz	"longPressDelayMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.237
l__unnamed_cfstring_.237:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.236
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.239:                             ; @.str.239
	.asciz	"baseRateHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.240
l__unnamed_cfstring_.240:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.239
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.242:                             ; @.str.242
	.asciz	"maxRateHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.243
l__unnamed_cfstring_.243:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.242
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.245:                             ; @.str.245
	.asciz	"rateTolerance"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.246
l__unnamed_cfstring_.246:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.245
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.248:                             ; @.str.248
	.asciz	"rateTolerancePct"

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
	.asciz	"rateLowerHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.252
l__unnamed_cfstring_.252:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.251
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.254:                             ; @.str.254
	.asciz	"rateUpperHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.255
l__unnamed_cfstring_.255:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.254
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.257:                             ; @.str.257
	.asciz	"tapHoldMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.258
l__unnamed_cfstring_.258:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.257
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.260:                             ; @.str.260
	.asciz	"jitterMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.261
l__unnamed_cfstring_.261:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.260
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.263:                             ; @.str.263
	.asciz	"dragThresholdPt"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.264
l__unnamed_cfstring_.264:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.263
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.266:                             ; @.str.266
	.asciz	"maxHoldMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.267
l__unnamed_cfstring_.267:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.266
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.269:                             ; @.str.269
	.asciz	"effectiveMaxHoldMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.270
l__unnamed_cfstring_.270:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.269
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.272:                             ; @.str.272
	.asciz	"rateChoicesHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.273
l__unnamed_cfstring_.273:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.272
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.274:                             ; @.str.274
	.asciz	"i"

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_
l__unnamed_nsconstantintegernumber_:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.274
	.quad	5                               ; 0x5

	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.276
l__unnamed_nsconstantintegernumber_.276:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.274
	.quad	8                               ; 0x8

	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.278
l__unnamed_nsconstantintegernumber_.278:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.274
	.quad	10                              ; 0xa

	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.280
l__unnamed_nsconstantintegernumber_.280:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.274
	.quad	12                              ; 0xc

	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.282
l__unnamed_nsconstantintegernumber_.282:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.274
	.quad	15                              ; 0xf

	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.284
l__unnamed_nsconstantintegernumber_.284:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.274
	.quad	20                              ; 0x14

	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.286
l__unnamed_nsconstantintegernumber_.286:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.274
	.quad	25                              ; 0x19

	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.288
l__unnamed_nsconstantintegernumber_.288:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.274
	.quad	30                              ; 0x1e

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_nsconstantintegernumber_
	.quad	l__unnamed_nsconstantintegernumber_.276
	.quad	l__unnamed_nsconstantintegernumber_.278
	.quad	l__unnamed_nsconstantintegernumber_.280
	.quad	l__unnamed_nsconstantintegernumber_.282
	.quad	l__unnamed_nsconstantintegernumber_.284
	.quad	l__unnamed_nsconstantintegernumber_.286
	.quad	l__unnamed_nsconstantintegernumber_.288

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	8                               ; 0x8
	.quad	__unnamed_array_storage

	.section	__TEXT,__cstring,cstring_literals
l_.str.290:                             ; @.str.290
	.asciz	"maxRateChoicesHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.291
l__unnamed_cfstring_.291:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.290
	.quad	16                              ; 0x10

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.293
l__unnamed_nsconstantintegernumber_.293:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.274
	.quad	35                              ; 0x23

	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.295
l__unnamed_nsconstantintegernumber_.295:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.274
	.quad	40                              ; 0x28

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.297
__unnamed_array_storage.297:
	.quad	l__unnamed_nsconstantintegernumber_
	.quad	l__unnamed_nsconstantintegernumber_.276
	.quad	l__unnamed_nsconstantintegernumber_.278
	.quad	l__unnamed_nsconstantintegernumber_.280
	.quad	l__unnamed_nsconstantintegernumber_.282
	.quad	l__unnamed_nsconstantintegernumber_.284
	.quad	l__unnamed_nsconstantintegernumber_.286
	.quad	l__unnamed_nsconstantintegernumber_.288
	.quad	l__unnamed_nsconstantintegernumber_.293
	.quad	l__unnamed_nsconstantintegernumber_.295

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.298
l__unnamed_nsarray_.298:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	10                              ; 0xa
	.quad	__unnamed_array_storage.297

	.section	__TEXT,__cstring,cstring_literals
l_.str.300:                             ; @.str.300
	.asciz	"toleranceRangePct"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.301
l__unnamed_cfstring_.301:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.300
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.303:                             ; @.str.303
	.asciz	"min"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.304
l__unnamed_cfstring_.304:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.303
	.quad	3                               ; 0x3

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.306
l__unnamed_nsconstantintegernumber_.306:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.274
	.quad	0                               ; 0x0

	.section	__TEXT,__cstring,cstring_literals
l_.str.308:                             ; @.str.308
	.asciz	"max"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.309
l__unnamed_cfstring_.309:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.308
	.quad	3                               ; 0x3

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.311
l__unnamed_nsconstantintegernumber_.311:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.274
	.quad	50                              ; 0x32

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.312
__unnamed_array_storage.312:
	.quad	l__unnamed_cfstring_.309
	.quad	l__unnamed_cfstring_.304

	.p2align	3, 0x0                          ; @_unnamed_array_storage.313
__unnamed_array_storage.313:
	.quad	l__unnamed_nsconstantintegernumber_.311
	.quad	l__unnamed_nsconstantintegernumber_.306

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_
l__unnamed_nsdictionary_:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.312
	.quad	__unnamed_array_storage.313

	.section	__TEXT,__cstring,cstring_literals
l_.str.315:                             ; @.str.315
	.asciz	"sizeRangePt"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.316
l__unnamed_cfstring_.316:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.315
	.quad	11                              ; 0xb

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_
l__unnamed_nsconstantdoublenumber_:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x4046000000000000              ; double 44

	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_.318
l__unnamed_nsconstantdoublenumber_.318:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x406e000000000000              ; double 240

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.320
__unnamed_array_storage.320:
	.quad	l__unnamed_cfstring_.309
	.quad	l__unnamed_cfstring_.304

	.p2align	3, 0x0                          ; @_unnamed_array_storage.321
__unnamed_array_storage.321:
	.quad	l__unnamed_nsconstantdoublenumber_.318
	.quad	l__unnamed_nsconstantdoublenumber_

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.322
l__unnamed_nsdictionary_.322:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.320
	.quad	__unnamed_array_storage.321

	.section	__TEXT,__cstring,cstring_literals
l_.str.324:                             ; @.str.324
	.asciz	"shapes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.325
l__unnamed_cfstring_.325:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.324
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.327:                             ; @.str.327
	.asciz	"circle"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.328
l__unnamed_cfstring_.328:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.327
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.330:                             ; @.str.330
	.asciz	"rounded"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.331
l__unnamed_cfstring_.331:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.330
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.333:                             ; @.str.333
	.asciz	"square"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.334
l__unnamed_cfstring_.334:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.333
	.quad	6                               ; 0x6

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.336
__unnamed_array_storage.336:
	.quad	l__unnamed_cfstring_.328
	.quad	l__unnamed_cfstring_.331
	.quad	l__unnamed_cfstring_.334

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.337
l__unnamed_nsarray_.337:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	3                               ; 0x3
	.quad	__unnamed_array_storage.336

	.section	__TEXT,__cstring,cstring_literals
l_.str.339:                             ; @.str.339
	.asciz	"config"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.340
l__unnamed_cfstring_.340:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.339
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.342:                             ; @.str.342
	.asciz	"downs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.343
l__unnamed_cfstring_.343:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.342
	.quad	5                               ; 0x5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.344:              ; @OBJC_METH_VAR_NAME_.344
	.asciz	"numberWithLongLong:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.345
_OBJC_SELECTOR_REFERENCES_.345:
	.quad	l_OBJC_METH_VAR_NAME_.344

	.section	__TEXT,__cstring,cstring_literals
l_.str.347:                             ; @.str.347
	.asciz	"ups"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.348
l__unnamed_cfstring_.348:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.347
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.350:                             ; @.str.350
	.asciz	"taps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.351
l__unnamed_cfstring_.351:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.350
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.353:                             ; @.str.353
	.asciz	"failures"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.354
l__unnamed_cfstring_.354:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.353
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.356:                             ; @.str.356
	.asciz	"sessions"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.357
l__unnamed_cfstring_.357:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.356
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.359:                             ; @.str.359
	.asciz	"longPressStarts"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.360
l__unnamed_cfstring_.360:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.359
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.362:                             ; @.str.362
	.asciz	"drags"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.363
l__unnamed_cfstring_.363:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.362
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.365:                             ; @.str.365
	.asciz	"shortPresses"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.366
l__unnamed_cfstring_.366:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.365
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.368:                             ; @.str.368
	.asciz	"cancels"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.369
l__unnamed_cfstring_.369:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.368
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.371:                             ; @.str.371
	.asciz	"upFails"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.372
l__unnamed_cfstring_.372:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.371
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.374:                             ; @.str.374
	.asciz	"residualReleases"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.375
l__unnamed_cfstring_.375:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.374
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.377:                             ; @.str.377
	.asciz	"counts"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.378
l__unnamed_cfstring_.378:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.377
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.380:                             ; @.str.380
	.asciz	"rateSamples"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.381
l__unnamed_cfstring_.381:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.380
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.383:                             ; @.str.383
	.asciz	"rateAvgHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.384
l__unnamed_cfstring_.384:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.383
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.386:                             ; @.str.386
	.asciz	"rateMinHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.387
l__unnamed_cfstring_.387:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.386
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.389:                             ; @.str.389
	.asciz	"rateMaxHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.390
l__unnamed_cfstring_.390:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.389
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.392:                             ; @.str.392
	.asciz	"rateStdHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.393
l__unnamed_cfstring_.393:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.392
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.395:                             ; @.str.395
	.asciz	"intervalSamples"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.396
l__unnamed_cfstring_.396:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.395
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.398:                             ; @.str.398
	.asciz	"intervalAvgMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.399
l__unnamed_cfstring_.399:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.398
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.401:                             ; @.str.401
	.asciz	"intervalMinMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.402
l__unnamed_cfstring_.402:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.401
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.404:                             ; @.str.404
	.asciz	"intervalMaxMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.405
l__unnamed_cfstring_.405:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.404
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.407:                             ; @.str.407
	.asciz	"intervalStdMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.408
l__unnamed_cfstring_.408:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.407
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.410:                             ; @.str.410
	.asciz	"lastIntervalMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.411
l__unnamed_cfstring_.411:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.410
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.413:                             ; @.str.413
	.asciz	"holdSamples"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.414
l__unnamed_cfstring_.414:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.413
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.416:                             ; @.str.416
	.asciz	"holdAvgMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.417
l__unnamed_cfstring_.417:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.416
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.419:                             ; @.str.419
	.asciz	"holdMinMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.420
l__unnamed_cfstring_.420:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.419
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.422:                             ; @.str.422
	.asciz	"holdMaxMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.423
l__unnamed_cfstring_.423:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.422
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.425:                             ; @.str.425
	.asciz	"holdStdMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.426
l__unnamed_cfstring_.426:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.425
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.428:                             ; @.str.428
	.asciz	"lastHoldMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.429
l__unnamed_cfstring_.429:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.428
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.431:                             ; @.str.431
	.asciz	"pointSamples"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.432
l__unnamed_cfstring_.432:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.431
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.434:                             ; @.str.434
	.asciz	"pointStdX"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.435
l__unnamed_cfstring_.435:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.434
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.437:                             ; @.str.437
	.asciz	"pointStdY"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.438
l__unnamed_cfstring_.438:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.437
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.440:                             ; @.str.440
	.asciz	"pointMinX"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.441
l__unnamed_cfstring_.441:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.440
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.443:                             ; @.str.443
	.asciz	"pointMaxX"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.444
l__unnamed_cfstring_.444:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.443
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.446:                             ; @.str.446
	.asciz	"pointMinY"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.447
l__unnamed_cfstring_.447:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.446
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.449:                             ; @.str.449
	.asciz	"pointMaxY"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.450
l__unnamed_cfstring_.450:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.449
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.452:                             ; @.str.452
	.asciz	"pointMeanX"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.453
l__unnamed_cfstring_.453:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.452
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.455:                             ; @.str.455
	.asciz	"pointMeanY"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.456
l__unnamed_cfstring_.456:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.455
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.458:                             ; @.str.458
	.asciz	"pointStdXSummary"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.459
l__unnamed_cfstring_.459:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.458
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.461:                             ; @.str.461
	.asciz	"pointStdYSummary"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.462
l__unnamed_cfstring_.462:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.461
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.464:                             ; @.str.464
	.asciz	"rateSummary"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.465
l__unnamed_cfstring_.465:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.464
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.467:                             ; @.str.467
	.asciz	"intervalSummary"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.468
l__unnamed_cfstring_.468:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.467
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.470:                             ; @.str.470
	.asciz	"holdSummary"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.471
l__unnamed_cfstring_.471:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.470
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.473:                             ; @.str.473
	.asciz	"measured"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.474
l__unnamed_cfstring_.474:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.473
	.quad	8                               ; 0x8

.zerofill __DATA,__bss,_gLastPoints,8,3 ; @gLastPoints
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.475:              ; @OBJC_METH_VAR_NAME_.475
	.asciz	"copy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.476
_OBJC_SELECTOR_REFERENCES_.476:
	.quad	l_OBJC_METH_VAR_NAME_.475

	.section	__TEXT,__cstring,cstring_literals
l_.str.478:                             ; @.str.478
	.asciz	"lastPoints"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.479
l__unnamed_cfstring_.479:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.478
	.quad	10                              ; 0xa

.zerofill __DATA,__bss,_gLastPoint,8,3  ; @gLastPoint
	.section	__TEXT,__cstring,cstring_literals
l_.str.481:                             ; @.str.481
	.asciz	"lastPoint"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.482
l__unnamed_cfstring_.482:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.481
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.484:                             ; @.str.484
	.asciz	"down"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.485
l__unnamed_cfstring_.485:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.484
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.487:                             ; @.str.487
	.asciz	"uprightX"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.488
l__unnamed_cfstring_.488:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.487
	.quad	8                               ; 0x8

.zerofill __DATA,__bss,_gPendingUx,8,3  ; @gPendingUx
	.section	__TEXT,__cstring,cstring_literals
l_.str.490:                             ; @.str.490
	.asciz	"uprightY"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.491
l__unnamed_cfstring_.491:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.490
	.quad	8                               ; 0x8

.zerofill __DATA,__bss,_gPendingUy,8,3  ; @gPendingUy
	.section	__TEXT,__cstring,cstring_literals
l_.str.493:                             ; @.str.493
	.asciz	"pending"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.494
l__unnamed_cfstring_.494:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.493
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.496:                             ; @.str.496
	.asciz	"tapspamPendingDown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.497
l__unnamed_cfstring_.497:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.496
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.499:                             ; @.str.499
	.asciz	"downUpDelta"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.500
l__unnamed_cfstring_.500:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.499
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.502:                             ; @.str.502
	.asciz	"touchInjectDownFingerCount"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.503
l__unnamed_cfstring_.503:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.502
	.quad	26                              ; 0x1a

	.section	__TEXT,__cstring,cstring_literals
l_.str.505:                             ; @.str.505
	.asciz	"touchInjectResidualDown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.506
l__unnamed_cfstring_.506:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.505
	.quad	23                              ; 0x17

	.section	__TEXT,__cstring,cstring_literals
l_.str.508:                             ; @.str.508
	.asciz	"touchInjectDownFingers"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.509
l__unnamed_cfstring_.509:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.508
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.511:                             ; @.str.511
	.asciz	"residual"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.512
l__unnamed_cfstring_.512:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.511
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.514:                             ; @.str.514
	.asciz	"residualFingers"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.515
l__unnamed_cfstring_.515:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.514
	.quad	15                              ; 0xf

.zerofill __DATA,__bss,_gLastError,8,3  ; @gLastError
	.section	__TEXT,__cstring,cstring_literals
l_.str.517:                             ; @.str.517
	.space	1

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.518
l__unnamed_cfstring_.518:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.517
	.quad	0                               ; 0x0

	.section	__TEXT,__cstring,cstring_literals
l_.str.520:                             ; @.str.520
	.asciz	"lastError"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.521
l__unnamed_cfstring_.521:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.520
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.523:                             ; @.str.523
	.asciz	"error"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.524
l__unnamed_cfstring_.524:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.523
	.quad	5                               ; 0x5

.zerofill __DATA,__bss,_gLastAction,8,3 ; @gLastAction
	.section	__TEXT,__cstring,cstring_literals
l_.str.526:                             ; @.str.526
	.asciz	"lastAction"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.527
l__unnamed_cfstring_.527:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.526
	.quad	10                              ; 0xa

.zerofill __DATA,__bss,_gLastStopReason,8,3 ; @gLastStopReason
	.section	__TEXT,__cstring,cstring_literals
l_.str.529:                             ; @.str.529
	.asciz	"lastStopReason"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.530
l__unnamed_cfstring_.530:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.529
	.quad	14                              ; 0xe

.zerofill __DATA,__bss,_gLastStartAt,8,3 ; @gLastStartAt
	.section	__TEXT,__cstring,cstring_literals
l_.str.532:                             ; @.str.532
	.asciz	"lastStartAt"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.533
l__unnamed_cfstring_.533:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.532
	.quad	11                              ; 0xb

.zerofill __DATA,__bss,_gLastStopAt,8,3 ; @gLastStopAt
	.section	__TEXT,__cstring,cstring_literals
l_.str.535:                             ; @.str.535
	.asciz	"lastStopAt"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.536
l__unnamed_cfstring_.536:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.535
	.quad	10                              ; 0xa

.zerofill __DATA,__bss,_gInitCleanup,8,3 ; @gInitCleanup
	.section	__TEXT,__cstring,cstring_literals
l_.str.538:                             ; @.str.538
	.asciz	"done"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.539
l__unnamed_cfstring_.539:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.538
	.quad	4                               ; 0x4

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.541
__unnamed_array_storage.541:
	.quad	l__unnamed_cfstring_.539

	.p2align	3, 0x0                          ; @_unnamed_array_storage.542
__unnamed_array_storage.542:
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.543
l__unnamed_nsdictionary_.543:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	1                               ; 0x1
	.quad	__unnamed_array_storage.541
	.quad	__unnamed_array_storage.542

	.section	__TEXT,__cstring,cstring_literals
l_.str.545:                             ; @.str.545
	.asciz	"initCleanup"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.546
l__unnamed_cfstring_.546:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.545
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.548:                             ; @.str.548
	.asciz	"rotation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.549
l__unnamed_cfstring_.549:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.548
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.551:                             ; @.str.551
	.asciz	"source"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.552
l__unnamed_cfstring_.552:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.551
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.554:                             ; @.str.554
	.asciz	"naturalWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.555
l__unnamed_cfstring_.555:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.554
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.557:                             ; @.str.557
	.asciz	"naturalHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.558
l__unnamed_cfstring_.558:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.557
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.560:                             ; @.str.560
	.asciz	"uprightWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.561
l__unnamed_cfstring_.561:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.560
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.563:                             ; @.str.563
	.asciz	"uprightHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.564
l__unnamed_cfstring_.564:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.563
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.566:                             ; @.str.566
	.asciz	"geometryKnown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.567
l__unnamed_cfstring_.567:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.566
	.quad	13                              ; 0xd

.zerofill __DATA,__bss,_gHaveGeometry,1,0 ; @gHaveGeometry
	.section	__TEXT,__cstring,cstring_literals
l_.str.569:                             ; @.str.569
	.asciz	"device"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.570
l__unnamed_cfstring_.570:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.569
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gRotRawDevice,4,2 ; @gRotRawDevice
	.section	__TEXT,__cstring,cstring_literals
l_.str.572:                             ; @.str.572
	.asciz	"statusBar"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.573
l__unnamed_cfstring_.573:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.572
	.quad	9                               ; 0x9

.zerofill __DATA,__bss,_gRotRawUI,4,2   ; @gRotRawUI
	.section	__TEXT,__cstring,cstring_literals
l_.str.575:                             ; @.str.575
	.asciz	"scene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.576
l__unnamed_cfstring_.576:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.575
	.quad	5                               ; 0x5

.zerofill __DATA,__bss,_gRotRawScene,4,2 ; @gRotRawScene
	.section	__TEXT,__cstring,cstring_literals
l_.str.578:                             ; @.str.578
	.asciz	"active"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.579
l__unnamed_cfstring_.579:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.578
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gRotRawActive,4,2 ; @gRotRawActive
	.section	__TEXT,__cstring,cstring_literals
l_.str.581:                             ; @.str.581
	.asciz	"fbs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.582
l__unnamed_cfstring_.582:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.581
	.quad	3                               ; 0x3

.zerofill __DATA,__bss,_gRotRawFBS,4,2  ; @gRotRawFBS
	.section	__TEXT,__cstring,cstring_literals
l_.str.584:                             ; @.str.584
	.asciz	"orientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.585
l__unnamed_cfstring_.585:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.584
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.587:                             ; @.str.587
	.asciz	"TapSpam tweak is not loaded (enable its switch in Tweaks and Inject)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.588
l__unnamed_cfstring_.588:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.587
	.quad	68                              ; 0x44

	.section	__TEXT,__cstring,cstring_literals
l_.str.590:                             ; @.str.590
	.asciz	"tapspam_status exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.591
l__unnamed_cfstring_.591:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.590
	.quad	28                              ; 0x1c

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.592:              ; @OBJC_METH_VAR_NAME_.592
	.asciz	"stringWithFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.593
_OBJC_SELECTOR_REFERENCES_.593:
	.quad	l_OBJC_METH_VAR_NAME_.592

	.section	__TEXT,__cstring,cstring_literals
l_.str.595:                             ; @.str.595
	.asciz	"not injected: tap Inject on the Log tab first (or run_action {\"action\":\"inject\"})"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.596
l__unnamed_cfstring_.596:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.595
	.quad	81                              ; 0x51

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.597"
_OBJC_CLASSLIST_REFERENCES_$_.597:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.598:              ; @OBJC_METH_VAR_NAME_.598
	.asciz	"array"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.599
_OBJC_SELECTOR_REFERENCES_.599:
	.quad	l_OBJC_METH_VAR_NAME_.598

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.600:              ; @OBJC_METH_VAR_NAME_.600
	.asciz	"allKeys"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.601
_OBJC_SELECTOR_REFERENCES_.601:
	.quad	l_OBJC_METH_VAR_NAME_.600

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.602:              ; @OBJC_METH_VAR_NAME_.602
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.603
_OBJC_SELECTOR_REFERENCES_.603:
	.quad	l_OBJC_METH_VAR_NAME_.602

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.604:              ; @OBJC_METH_VAR_NAME_.604
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.605
_OBJC_SELECTOR_REFERENCES_.605:
	.quad	l_OBJC_METH_VAR_NAME_.604

	.section	__TEXT,__cstring,cstring_literals
l_.str.607:                             ; @.str.607
	.asciz	"buttonSize"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.608
l__unnamed_cfstring_.608:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.607
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.610:                             ; @.str.610
	.asciz	"size"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.611
l__unnamed_cfstring_.611:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.610
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.612:              ; @OBJC_METH_VAR_NAME_.612
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.613
_OBJC_SELECTOR_REFERENCES_.613:
	.quad	l_OBJC_METH_VAR_NAME_.612

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.614:              ; @OBJC_METH_VAR_NAME_.614
	.asciz	"stringValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.615
_OBJC_SELECTOR_REFERENCES_.615:
	.quad	l_OBJC_METH_VAR_NAME_.614

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.616:              ; @OBJC_METH_VAR_NAME_.616
	.asciz	"UTF8String"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.617
_OBJC_SELECTOR_REFERENCES_.617:
	.quad	l_OBJC_METH_VAR_NAME_.616

	.section	__TEXT,__cstring,cstring_literals
l_.str.619:                             ; @.str.619
	.asciz	"durationMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.620
l__unnamed_cfstring_.620:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.619
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.622:                             ; @.str.622
	.asciz	"duration"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.623
l__unnamed_cfstring_.623:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.622
	.quad	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.624:              ; @OBJC_METH_VAR_NAME_.624
	.asciz	"lowercaseString"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.625
_OBJC_SELECTOR_REFERENCES_.625:
	.quad	l_OBJC_METH_VAR_NAME_.624

	.section	__TEXT,__cstring,cstring_literals
l_.str.627:                             ; @.str.627
	.asciz	"1"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.628
l__unnamed_cfstring_.628:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.627
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.630:                             ; @.str.630
	.asciz	"true"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.631
l__unnamed_cfstring_.631:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.630
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.633:                             ; @.str.633
	.asciz	"yes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.634
l__unnamed_cfstring_.634:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.633
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.636:                             ; @.str.636
	.asciz	"on"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.637
l__unnamed_cfstring_.637:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.636
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.639:                             ; @.str.639
	.asciz	"0"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.640
l__unnamed_cfstring_.640:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.639
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.642:                             ; @.str.642
	.asciz	"false"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.643
l__unnamed_cfstring_.643:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.642
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.645:                             ; @.str.645
	.asciz	"no"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.646
l__unnamed_cfstring_.646:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.645
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.648:                             ; @.str.648
	.asciz	"off"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.649
l__unnamed_cfstring_.649:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.648
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.651:                             ; @.str.651
	.asciz	"center"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.652
l__unnamed_cfstring_.652:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.651
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.654:                             ; @.str.654
	.asciz	"resetPosition"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.655
l__unnamed_cfstring_.655:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.654
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.657:                             ; @.str.657
	.asciz	"space"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.658
l__unnamed_cfstring_.658:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.657
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.660:                             ; @.str.660
	.asciz	"all"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.661
l__unnamed_cfstring_.661:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.660
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.663:                             ; @.str.663
	.asciz	"action"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.664
l__unnamed_cfstring_.664:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.663
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.666:                             ; @.str.666
	.asciz	"upright"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.667
l__unnamed_cfstring_.667:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.666
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.669:                             ; @.str.669
	.asciz	"%.1f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.670
l__unnamed_cfstring_.670:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.669
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.672:                             ; @.str.672
	.asciz	"position"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.673
l__unnamed_cfstring_.673:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.672
	.quad	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.674:              ; @OBJC_METH_VAR_NAME_.674
	.asciz	"mutableCopy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.675
_OBJC_SELECTOR_REFERENCES_.675:
	.quad	l_OBJC_METH_VAR_NAME_.674

	.section	__TEXT,__cstring,cstring_literals
l_.str.677:                             ; @.str.677
	.asciz	"button show failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.678
l__unnamed_cfstring_.678:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.677
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.680:                             ; @.str.680
	.asciz	"applied"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.681
l__unnamed_cfstring_.681:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.680
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.683:                             ; @.str.683
	.asciz	"ignored"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.684
l__unnamed_cfstring_.684:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.683
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.686:                             ; @.str.686
	.asciz	"positionChanged"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.687
l__unnamed_cfstring_.687:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.686
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.689:                             ; @.str.689
	.asciz	"tapspam_config exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.690
l__unnamed_cfstring_.690:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.689
	.quad	28                              ; 0x1c

	.section	__TEXT,__cstring,cstring_literals
l_.str.692:                             ; @.str.692
	.asciz	"[tapspam] config exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.693
l__unnamed_cfstring_.693:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.692
	.quad	30                              ; 0x1e

	.section	__TEXT,__cstring,cstring_literals
l_.str.695:                             ; @.str.695
	.asciz	"enable"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.696
l__unnamed_cfstring_.696:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.695
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.698:                             ; @.str.698
	.asciz	"disable"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.699
l__unnamed_cfstring_.699:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.698
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.701:                             ; @.str.701
	.asciz	"[tapspam] %s: enabled=%d shown=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.702
l__unnamed_cfstring_.702:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.701
	.quad	33                              ; 0x21

	.section	__TEXT,__cstring,cstring_literals
l_.str.703:                             ; @.str.703
	.asciz	"enable"

l_.str.704:                             ; @.str.704
	.asciz	"disable"

l_.str.706:                             ; @.str.706
	.asciz	"button could not be shown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.707
l__unnamed_cfstring_.707:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.706
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.709:                             ; @.str.709
	.asciz	"tapspam_set_enabled exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.710
l__unnamed_cfstring_.710:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.709
	.quad	33                              ; 0x21

	.section	__TEXT,__cstring,cstring_literals
l_.str.712:                             ; @.str.712
	.asciz	"reset_position"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.713
l__unnamed_cfstring_.713:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.712
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.715:                             ; @.str.715
	.asciz	"[tapspam] position reset to default (%.1f, %.1f) upright"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.716
l__unnamed_cfstring_.716:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.715
	.quad	56                              ; 0x38

	.section	__TEXT,__cstring,cstring_literals
l_.str.718:                             ; @.str.718
	.asciz	"tapspam_reset_position exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.719
l__unnamed_cfstring_.719:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.718
	.quad	36                              ; 0x24

	.section	__TEXT,__cstring,cstring_literals
l_.str.721:                             ; @.str.721
	.asciz	"simulate_restart"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.722
l__unnamed_cfstring_.722:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.721
	.quad	16                              ; 0x10

.zerofill __DATA,__bss,_gPassThrough,4,2 ; @gPassThrough
.zerofill __DATA,__bss,_gSimulatedUntil,8,3 ; @gSimulatedUntil
	.section	__TEXT,__cstring,cstring_literals
l_.str.724:                             ; @.str.724
	.asciz	"simulate"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.725
l__unnamed_cfstring_.725:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.724
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.727:                             ; @.str.727
	.asciz	"[tapspam] simulate started: duration=%.0fms button=(%.1f,%.1f) size=%.0f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.728
l__unnamed_cfstring_.728:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.727
	.quad	72                              ; 0x48

	.section	__TEXT,__cstring,cstring_literals
l_.str.730:                             ; @.str.730
	.asciz	"started"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.731
l__unnamed_cfstring_.731:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.730
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.733:                             ; @.str.733
	.asciz	"simulatedUntil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.734
l__unnamed_cfstring_.734:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.733
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.736:                             ; @.str.736
	.asciz	"tapspam_simulate exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.737
l__unnamed_cfstring_.737:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.736
	.quad	30                              ; 0x1e

.zerofill __DATA,__bss,_gSimulated,1,0  ; @gSimulated
	.section	__TEXT,__cstring,cstring_literals
l_.str.739:                             ; @.str.739
	.asciz	"mcp_cancel"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.740
l__unnamed_cfstring_.740:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.739
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.742:                             ; @.str.742
	.asciz	"cancel"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.743
l__unnamed_cfstring_.743:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.742
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.745:                             ; @.str.745
	.asciz	"[tapspam] cancel: active=%d touchinjectCancelAllOk=%d errors=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.746
l__unnamed_cfstring_.746:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.745
	.quad	63                              ; 0x3f

	.section	__TEXT,__cstring,cstring_literals
l_.str.748:                             ; @.str.748
	.asciz	"errors"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.749
l__unnamed_cfstring_.749:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.748
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.751:                             ; @.str.751
	.asciz	"aborted"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.752
l__unnamed_cfstring_.752:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.751
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.754:                             ; @.str.754
	.asciz	"cancelAllOk"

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
	.asciz	"touchinject_cancel_all failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.758
l__unnamed_cfstring_.758:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.757
	.quad	29                              ; 0x1d

	.section	__TEXT,__cstring,cstring_literals
l_.str.760:                             ; @.str.760
	.asciz	"tapspam_cancel exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.761
l__unnamed_cfstring_.761:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.760
	.quad	28                              ; 0x1c

	.section	__TEXT,__cstring,cstring_literals
l_.str.763:                             ; @.str.763
	.asciz	"[tapspam] TapSpam tweak loaded (tweak=TapSpam prefix=[tapspam] level=%.0f size=%.0f shape=circle g_rl_ready=%d)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.764
l__unnamed_cfstring_.764:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.763
	.quad	111                             ; 0x6f

	.section	__TEXT,__cstring,cstring_literals
l_.str.765:                             ; @.str.765
	.asciz	"TapSpam"

l_.str.766:                             ; @.str.766
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_32_e5_v8?0l" ; @"__block_descriptor_32_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_32_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.766
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tapspam_ctor_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.p2align	3, 0x0                          ; @__block_literal_global.768
___block_literal_global.768:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tapspam_ctor_block_invoke_2@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.769"
_OBJC_CLASSLIST_REFERENCES_$_.769:
	.quad	_OBJC_CLASS_$_NSDate

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.770:              ; @OBJC_METH_VAR_NAME_.770
	.asciz	"date"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.771
_OBJC_SELECTOR_REFERENCES_.771:
	.quad	l_OBJC_METH_VAR_NAME_.770

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.772:              ; @OBJC_METH_VAR_NAME_.772
	.asciz	"timeIntervalSince1970"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.773
_OBJC_SELECTOR_REFERENCES_.773:
	.quad	l_OBJC_METH_VAR_NAME_.772

	.section	__TEXT,__cstring,cstring_literals
l_.str.775:                             ; @.str.775
	.asciz	"at"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.776
l__unnamed_cfstring_.776:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.775
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.778:                             ; @.str.778
	.asciz	"skipped: bridge not ready"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.779
l__unnamed_cfstring_.779:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.778
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.781:                             ; @.str.781
	.asciz	"[tapspam] ready: enabled=%d shown=%d injected=%d size=%.0f shape=%s base=%.1f max=%.1f tol=%.0f initCleanup done=%d ok=%@ sent=%@ errors=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.782
l__unnamed_cfstring_.782:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.781
	.quad	139                             ; 0x8b

	.section	__TEXT,__cstring,cstring_literals
l_.str.784:                             ; @.str.784
	.asciz	"sent"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.785
l__unnamed_cfstring_.785:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.784
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.787:                             ; @.str.787
	.asciz	"init: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.788
l__unnamed_cfstring_.788:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.787
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.790:                             ; @.str.790
	.asciz	"[tapspam] initial apply exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.791
l__unnamed_cfstring_.791:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.790
	.quad	37                              ; 0x25

	.section	__TEXT,__cstring,cstring_literals
l_.str.793:                             ; @.str.793
	.asciz	"ctor: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.794
l__unnamed_cfstring_.794:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.793
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.796:                             ; @.str.796
	.asciz	"[tapspam] constructor exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.797
l__unnamed_cfstring_.797:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.796
	.quad	35                              ; 0x23

.zerofill __DATA,__bss,_gButtonView,8,3 ; @gButtonView
.zerofill __DATA,__bss,_gButtonLabel,8,3 ; @gButtonLabel
.zerofill __DATA,__bss,_gRetiredProxies,8,3 ; @gRetiredProxies
.zerofill __DATA,__bss,_gLastRecord,8,3 ; @gLastRecord
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.798"
_OBJC_CLASSLIST_REFERENCES_$_.798:
	.quad	_OBJC_CLASS_$_NSSet

	.section	__TEXT,__cstring,cstring_literals
l_.str.800:                             ; @.str.800
	.asciz	"begin: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.801
l__unnamed_cfstring_.801:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.800
	.quad	9                               ; 0x9

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_.802:                 ; @OBJC_CLASS_NAME_.802
	.space	1

	.private_extern	"___block_descriptor_52_e5_v8?0l" ; @"__block_descriptor_52_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_52_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_52_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_52_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	52                              ; 0x34
	.quad	l_.str.766
	.quad	l_OBJC_CLASS_NAME_.802

	.section	__TEXT,__cstring,cstring_literals
l_.str.804:                             ; @.str.804
	.asciz	"touch_cancelled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.805
l__unnamed_cfstring_.805:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.804
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.807:                             ; @.str.807
	.asciz	"drag_end"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.808
l__unnamed_cfstring_.808:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.807
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.810:                             ; @.str.810
	.asciz	"touch_end"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.811
l__unnamed_cfstring_.811:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.810
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.813:                             ; @.str.813
	.asciz	"end: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.814
l__unnamed_cfstring_.814:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.813
	.quad	7                               ; 0x7

	.private_extern	"___block_descriptor_44_e8_32s_e5_v8?0l" ; @"__block_descriptor_44_e8_32s_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_44_e8_32s_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_44_e8_32s_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_44_e8_32s_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	44                              ; 0x2c
	.quad	___copy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	l_.str.766
	.quad	256                             ; 0x100

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.815:              ; @OBJC_METH_VAR_NAME_.815
	.asciz	"locationInView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.816
_OBJC_SELECTOR_REFERENCES_.816:
	.quad	l_OBJC_METH_VAR_NAME_.815

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.817:              ; @OBJC_METH_VAR_NAME_.817
	.asciz	"preciseLocationInView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.818
_OBJC_SELECTOR_REFERENCES_.818:
	.quad	l_OBJC_METH_VAR_NAME_.817

.zerofill __DATA,__bss,_gDragLayoutPending,4,2 ; @gDragLayoutPending
	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.820
___block_literal_global.820:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tsp_schedule_drag_layout_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.822:                             ; @.str.822
	.asciz	"drag layout: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.823
l__unnamed_cfstring_.823:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.822
	.quad	15                              ; 0xf

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.824:              ; @OBJC_METH_VAR_NAME_.824
	.asciz	"length"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.825
_OBJC_SELECTOR_REFERENCES_.825:
	.quad	l_OBJC_METH_VAR_NAME_.824

	.section	__TEXT,__cstring,cstring_literals
l_.str.827:                             ; @.str.827
	.asciz	"session_end"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.828
l__unnamed_cfstring_.828:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.827
	.quad	11                              ; 0xb

.zerofill __DATA,__bss,_gLastDownAt,8,3 ; @gLastDownAt
.zerofill __DATA,__bss,_gSessionStartDowns,8,3 ; @gSessionStartDowns
.zerofill __DATA,__bss,_gSpamFault,1,0  ; @gSpamFault
	.section	__TEXT,__cstring,cstring_literals
l_.str.830:                             ; @.str.830
	.asciz	"end"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.831
l__unnamed_cfstring_.831:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.830
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.833:                             ; @.str.833
	.asciz	"[tapspam] session end: gen=%d reason=%@ taps=%lld downs=%lld ups=%lld cancels=%lld pending=%d drag=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.834
l__unnamed_cfstring_.834:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.833
	.quad	101                             ; 0x65

	.section	__TEXT,__cstring,cstring_literals
l_.str.836:                             ; @.str.836
	.asciz	"cancel failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.837
l__unnamed_cfstring_.837:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.836
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.839:                             ; @.str.839
	.asciz	"up"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.840
l__unnamed_cfstring_.840:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.839
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.842:                             ; @.str.842
	.asciz	"cancel_all failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.843
l__unnamed_cfstring_.843:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.842
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.845:                             ; @.str.845
	.asciz	"pending release FAILED (%@): cancel/up: %@; cancel_all: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.846
l__unnamed_cfstring_.846:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.845
	.quad	58                              ; 0x3a

	.section	__TEXT,__cstring,cstring_literals
l_.str.848:                             ; @.str.848
	.asciz	"[tapspam] pending release FAILED (%@): %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.849
l__unnamed_cfstring_.849:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.848
	.quad	41                              ; 0x29

	.section	__TEXT,__cstring,cstring_literals
l_.str.851:                             ; @.str.851
	.asciz	"pending release exception (%@): %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.852
l__unnamed_cfstring_.852:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.851
	.quad	34                              ; 0x22

	.section	__TEXT,__cstring,cstring_literals
l_.str.854:                             ; @.str.854
	.asciz	"[tapspam] pending release exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.855
l__unnamed_cfstring_.855:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.854
	.quad	39                              ; 0x27

	.section	__TEXT,__cstring,cstring_literals
l_.str.857:                             ; @.str.857
	.asciz	"[tapspam] pending release ok (%@) at (%.1f, %.1f)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.858
l__unnamed_cfstring_.858:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.857
	.quad	49                              ; 0x31

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.860
l_.str.860:
	.short	36899                           ; 0x9023
	.short	25171                           ; 0x6253
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.861
l__unnamed_cfstring_.861:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.860
	.quad	2                               ; 0x2

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.863
l_.str.863:
	.short	20572                           ; 0x505c
	.short	27490                           ; 0x6b62
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.864
l__unnamed_cfstring_.864:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.863
	.quad	2                               ; 0x2

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.866
l_.str.866:
	.short	31227                           ; 0x79fb
	.short	21205                           ; 0x52d5
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.867
l__unnamed_cfstring_.867:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.866
	.quad	2                               ; 0x2

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.869
l_.str.869:
	.short	36899                           ; 0x9023
	.short	25171                           ; 0x6253
	.short	20013                           ; 0x4e2d
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.870
l__unnamed_cfstring_.870:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.869
	.quad	3                               ; 0x3

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.872
l_.str.872:
	.short	24453                           ; 0x5f85
	.short	27231                           ; 0x6a5f
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.873
l__unnamed_cfstring_.873:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.872
	.quad	2                               ; 0x2

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.874"
_OBJC_CLASSLIST_REFERENCES_$_.874:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.875:              ; @OBJC_METH_VAR_NAME_.875
	.asciz	"colorWithRed:green:blue:alpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.876
_OBJC_SELECTOR_REFERENCES_.876:
	.quad	l_OBJC_METH_VAR_NAME_.875

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.877:              ; @OBJC_METH_VAR_NAME_.877
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.878
_OBJC_SELECTOR_REFERENCES_.878:
	.quad	l_OBJC_METH_VAR_NAME_.877

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.879:              ; @OBJC_METH_VAR_NAME_.879
	.asciz	"setText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.880
_OBJC_SELECTOR_REFERENCES_.880:
	.quad	l_OBJC_METH_VAR_NAME_.879

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.881"
_OBJC_CLASSLIST_REFERENCES_$_.881:
	.quad	_OBJC_CLASS_$_UIFont

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.882:              ; @OBJC_METH_VAR_NAME_.882
	.asciz	"boldSystemFontOfSize:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.883
_OBJC_SELECTOR_REFERENCES_.883:
	.quad	l_OBJC_METH_VAR_NAME_.882

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.884:              ; @OBJC_METH_VAR_NAME_.884
	.asciz	"setFont:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.885
_OBJC_SELECTOR_REFERENCES_.885:
	.quad	l_OBJC_METH_VAR_NAME_.884

	.section	__TEXT,__cstring,cstring_literals
l_.str.887:                             ; @.str.887
	.asciz	"TapSpam idle timer could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.888
l__unnamed_cfstring_.888:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.887
	.quad	39                              ; 0x27

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.890
___block_literal_global.890:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tsp_idle_timer_start_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.892:                             ; @.str.892
	.asciz	"simulated_done"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.893
l__unnamed_cfstring_.893:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.892
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.895:                             ; @.str.895
	.asciz	"watchdog"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.896
l__unnamed_cfstring_.896:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.895
	.quad	8                               ; 0x8

.zerofill __DATA,__bss,_gButtonWindowSBpid,8,3 ; @gButtonWindowSBpid
.zerofill __DATA,__bss,_gWindowModeKnown,1,0 ; @gWindowModeKnown
	.section	__TEXT,__cstring,cstring_literals
l_.str.898:                             ; @.str.898
	.asciz	"[tapspam] SpringBoard changed (pid %llu -> %llu): dropping stale button references and stopping"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.899
l__unnamed_cfstring_.899:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.898
	.quad	95                              ; 0x5f

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.900"
_OBJC_CLASSLIST_REFERENCES_$_.900:
	.quad	_OBJC_CLASS_$_UIScreen

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.901:              ; @OBJC_METH_VAR_NAME_.901
	.asciz	"mainScreen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.902
_OBJC_SELECTOR_REFERENCES_.902:
	.quad	l_OBJC_METH_VAR_NAME_.901

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.903:              ; @OBJC_METH_VAR_NAME_.903
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.904
_OBJC_SELECTOR_REFERENCES_.904:
	.quad	l_OBJC_METH_VAR_NAME_.903

.zerofill __DATA,__bss,_gHaveRotation,1,0 ; @gHaveRotation
.zerofill __DATA,__bss,_gLastGeomPoll,8,3 ; @gLastGeomPoll
.zerofill __DATA,__bss,_gDetectedRotation,4,2 ; @gDetectedRotation
.zerofill __DATA,__bss,_gOrientNotifStarted,1,0 ; @gOrientNotifStarted
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.905"
_OBJC_CLASSLIST_REFERENCES_$_.905:
	.quad	_OBJC_CLASS_$_UIDevice

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.906:              ; @OBJC_METH_VAR_NAME_.906
	.asciz	"currentDevice"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.907
_OBJC_SELECTOR_REFERENCES_.907:
	.quad	l_OBJC_METH_VAR_NAME_.906

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.908:              ; @OBJC_METH_VAR_NAME_.908
	.asciz	"beginGeneratingDeviceOrientationNotifications"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.909
_OBJC_SELECTOR_REFERENCES_.909:
	.quad	l_OBJC_METH_VAR_NAME_.908

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.910:              ; @OBJC_METH_VAR_NAME_.910
	.asciz	"orientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.911
_OBJC_SELECTOR_REFERENCES_.911:
	.quad	l_OBJC_METH_VAR_NAME_.910

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.912"
_OBJC_CLASSLIST_REFERENCES_$_.912:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.913:              ; @OBJC_METH_VAR_NAME_.913
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.914
_OBJC_SELECTOR_REFERENCES_.914:
	.quad	l_OBJC_METH_VAR_NAME_.913

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.915:              ; @OBJC_METH_VAR_NAME_.915
	.asciz	"statusBarOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.916
_OBJC_SELECTOR_REFERENCES_.916:
	.quad	l_OBJC_METH_VAR_NAME_.915

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.917:              ; @OBJC_METH_VAR_NAME_.917
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.918
_OBJC_SELECTOR_REFERENCES_.918:
	.quad	l_OBJC_METH_VAR_NAME_.917

	.section	__TEXT,__cstring,cstring_literals
l_.str.920:                             ; @.str.920
	.asciz	"FBSOrientationObserver"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.921
l__unnamed_cfstring_.921:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.920
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.922:              ; @OBJC_METH_VAR_NAME_.922
	.asciz	"interfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.923
_OBJC_SELECTOR_REFERENCES_.923:
	.quad	l_OBJC_METH_VAR_NAME_.922

	.section	__TEXT,__cstring,cstring_literals
l_.str.925:                             ; @.str.925
	.asciz	"last"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.926
l__unnamed_cfstring_.926:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.925
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.928:                             ; @.str.928
	.asciz	"windowSceneManager"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.929
l__unnamed_cfstring_.929:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.928
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.930:              ; @OBJC_METH_VAR_NAME_.930
	.asciz	"performSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.931
_OBJC_SELECTOR_REFERENCES_.931:
	.quad	l_OBJC_METH_VAR_NAME_.930

	.section	__TEXT,__cstring,cstring_literals
l_.str.933:                             ; @.str.933
	.asciz	"activeDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.934
l__unnamed_cfstring_.934:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.933
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.936:                             ; @.str.936
	.asciz	"embeddedDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.937
l__unnamed_cfstring_.937:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.936
	.quad	26                              ; 0x1a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.939
__unnamed_array_storage.939:
	.quad	l__unnamed_cfstring_.934
	.quad	l__unnamed_cfstring_.937

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.940
l__unnamed_nsarray_.940:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.939

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.941"
_OBJC_CLASSLIST_REFERENCES_$_.941:
	.quad	_OBJC_CLASS_$_UIWindowScene

	.section	__TEXT,__cstring,cstring_literals
l_.str.943:                             ; @.str.943
	.asciz	"SBWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.944
l__unnamed_cfstring_.944:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.943
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.945:              ; @OBJC_METH_VAR_NAME_.945
	.asciz	"connectedScenes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.946
_OBJC_SELECTOR_REFERENCES_.946:
	.quad	l_OBJC_METH_VAR_NAME_.945

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.947:              ; @OBJC_METH_VAR_NAME_.947
	.asciz	"activationState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.948
_OBJC_SELECTOR_REFERENCES_.948:
	.quad	l_OBJC_METH_VAR_NAME_.947

.zerofill __DATA,__bss,_gWindowMode,4,2 ; @gWindowMode
	.section	__TEXT,__cstring,cstring_literals
l_.str.950:                             ; @.str.950
	.asciz	"[tapspam] button window coordinate space: %s bounds=%.0fx%.0f (natural=%.0fx%.0f)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.951
l__unnamed_cfstring_.951:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.950
	.quad	81                              ; 0x51

	.section	__TEXT,__cstring,cstring_literals
l_.str.952:                             ; @.str.952
	.asciz	"rotated"

l_.str.953:                             ; @.str.953
	.asciz	"natural"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.954:              ; @OBJC_METH_VAR_NAME_.954
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.955
_OBJC_SELECTOR_REFERENCES_.955:
	.quad	l_OBJC_METH_VAR_NAME_.954

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.956:              ; @OBJC_METH_VAR_NAME_.956
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.957
_OBJC_SELECTOR_REFERENCES_.957:
	.quad	l_OBJC_METH_VAR_NAME_.956

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.958:              ; @OBJC_METH_VAR_NAME_.958
	.asciz	"setCornerRadius:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.959
_OBJC_SELECTOR_REFERENCES_.959:
	.quad	l_OBJC_METH_VAR_NAME_.958

	.section	__TEXT,__cstring,cstring_literals
l_.str.961:                             ; @.str.961
	.asciz	"button layout: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.962
l__unnamed_cfstring_.962:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.961
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.964:                             ; @.str.964
	.asciz	"[tapspam] button layout error: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.965
l__unnamed_cfstring_.965:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.964
	.quad	33                              ; 0x21

	.section	__TEXT,__cstring,cstring_literals
l_.str.967:                             ; @.str.967
	.asciz	"count"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.968
l__unnamed_cfstring_.968:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.967
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.970:                             ; @.str.970
	.asciz	"mean"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.971
l__unnamed_cfstring_.971:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.970
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.973:                             ; @.str.973
	.asciz	"stddev"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.974
l__unnamed_cfstring_.974:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.973
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.976:                             ; @.str.976
	.asciz	"[tapspam] aborting active session: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.977
l__unnamed_cfstring_.977:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.976
	.quad	37                              ; 0x25

	.section	__TEXT,__cstring,cstring_literals
l_.str.979:                             ; @.str.979
	.asciz	"abort"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.980
l__unnamed_cfstring_.980:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.979
	.quad	5                               ; 0x5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.981:              ; @OBJC_METH_VAR_NAME_.981
	.asciz	"doubleValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.982
_OBJC_SELECTOR_REFERENCES_.982:
	.quad	l_OBJC_METH_VAR_NAME_.981

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.983"
_OBJC_CLASSLIST_REFERENCES_$_.983:
	.quad	_OBJC_CLASS_$_NSCharacterSet

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.984:              ; @OBJC_METH_VAR_NAME_.984
	.asciz	"whitespaceAndNewlineCharacterSet"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.985
_OBJC_SELECTOR_REFERENCES_.985:
	.quad	l_OBJC_METH_VAR_NAME_.984

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.986:              ; @OBJC_METH_VAR_NAME_.986
	.asciz	"stringByTrimmingCharactersInSet:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.987
_OBJC_SELECTOR_REFERENCES_.987:
	.quad	l_OBJC_METH_VAR_NAME_.986

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.988:              ; @OBJC_METH_VAR_NAME_.988
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.989
_OBJC_SELECTOR_REFERENCES_.989:
	.quad	l_OBJC_METH_VAR_NAME_.988

	.section	__TEXT,__cstring,cstring_literals
l_.str.991:                             ; @.str.991
	.asciz	"button show: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.992
l__unnamed_cfstring_.992:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.991
	.quad	15                              ; 0xf

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.993"
_OBJC_CLASSLIST_REFERENCES_$_.993:
	.quad	_OBJC_CLASS_$_TapSpamButtonWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.994:              ; @OBJC_METH_VAR_NAME_.994
	.asciz	"initWithWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.995
_OBJC_SELECTOR_REFERENCES_.995:
	.quad	l_OBJC_METH_VAR_NAME_.994

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.996:              ; @OBJC_METH_VAR_NAME_.996
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.997
_OBJC_SELECTOR_REFERENCES_.997:
	.quad	l_OBJC_METH_VAR_NAME_.996

	.section	__TEXT,__cstring,cstring_literals
l_.str.999:                             ; @.str.999
	.asciz	"TapSpamButtonWindow could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1000
l__unnamed_cfstring_.1000:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.999
	.quad	40                              ; 0x28

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1001:             ; @OBJC_METH_VAR_NAME_.1001
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1002
_OBJC_SELECTOR_REFERENCES_.1002:
	.quad	l_OBJC_METH_VAR_NAME_.1001

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1003:             ; @OBJC_METH_VAR_NAME_.1003
	.asciz	"setOpaque:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1004
_OBJC_SELECTOR_REFERENCES_.1004:
	.quad	l_OBJC_METH_VAR_NAME_.1003

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1005:             ; @OBJC_METH_VAR_NAME_.1005
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1006
_OBJC_SELECTOR_REFERENCES_.1006:
	.quad	l_OBJC_METH_VAR_NAME_.1005

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1007:             ; @OBJC_METH_VAR_NAME_.1007
	.asciz	"setUserInteractionEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1008
_OBJC_SELECTOR_REFERENCES_.1008:
	.quad	l_OBJC_METH_VAR_NAME_.1007

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1009"
_OBJC_CLASSLIST_REFERENCES_$_.1009:
	.quad	_OBJC_CLASS_$_TapSpamButtonView

	.section	__TEXT,__cstring,cstring_literals
l_.str.1011:                            ; @.str.1011
	.asciz	"TapSpamButtonView could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1012
l__unnamed_cfstring_.1012:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1011
	.quad	38                              ; 0x26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1013:             ; @OBJC_METH_VAR_NAME_.1013
	.asciz	"setMultipleTouchEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1014
_OBJC_SELECTOR_REFERENCES_.1014:
	.quad	l_OBJC_METH_VAR_NAME_.1013

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1015:             ; @OBJC_METH_VAR_NAME_.1015
	.asciz	"setMasksToBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1016
_OBJC_SELECTOR_REFERENCES_.1016:
	.quad	l_OBJC_METH_VAR_NAME_.1015

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1017"
_OBJC_CLASSLIST_REFERENCES_$_.1017:
	.quad	_OBJC_CLASS_$_UILabel

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1018:             ; @OBJC_METH_VAR_NAME_.1018
	.asciz	"whiteColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1019
_OBJC_SELECTOR_REFERENCES_.1019:
	.quad	l_OBJC_METH_VAR_NAME_.1018

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1020:             ; @OBJC_METH_VAR_NAME_.1020
	.asciz	"setTextColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1021
_OBJC_SELECTOR_REFERENCES_.1021:
	.quad	l_OBJC_METH_VAR_NAME_.1020

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1022:             ; @OBJC_METH_VAR_NAME_.1022
	.asciz	"setTextAlignment:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1023
_OBJC_SELECTOR_REFERENCES_.1023:
	.quad	l_OBJC_METH_VAR_NAME_.1022

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1024:             ; @OBJC_METH_VAR_NAME_.1024
	.asciz	"setNumberOfLines:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1025
_OBJC_SELECTOR_REFERENCES_.1025:
	.quad	l_OBJC_METH_VAR_NAME_.1024

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1026:             ; @OBJC_METH_VAR_NAME_.1026
	.asciz	"setAdjustsFontSizeToFitWidth:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1027
_OBJC_SELECTOR_REFERENCES_.1027:
	.quad	l_OBJC_METH_VAR_NAME_.1026

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1028:             ; @OBJC_METH_VAR_NAME_.1028
	.asciz	"setMinimumScaleFactor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1029
_OBJC_SELECTOR_REFERENCES_.1029:
	.quad	l_OBJC_METH_VAR_NAME_.1028

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1030:             ; @OBJC_METH_VAR_NAME_.1030
	.asciz	"setAutoresizingMask:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1031
_OBJC_SELECTOR_REFERENCES_.1031:
	.quad	l_OBJC_METH_VAR_NAME_.1030

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1032:             ; @OBJC_METH_VAR_NAME_.1032
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1033
_OBJC_SELECTOR_REFERENCES_.1033:
	.quad	l_OBJC_METH_VAR_NAME_.1032

	.section	__TEXT,__cstring,cstring_literals
l_.str.1035:                            ; @.str.1035
	.asciz	"[tapspam] button created: class=TapSpamButtonWindow level=%.0f size=%.0f shape=%s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1036
l__unnamed_cfstring_.1036:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1035
	.quad	81                              ; 0x51

	.section	__TEXT,__cstring,cstring_literals
l_.str.1038:                            ; @.str.1038
	.asciz	"button create: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1039
l__unnamed_cfstring_.1039:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1038
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.1041:                            ; @.str.1041
	.asciz	"[tapspam] button create failed: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1042
l__unnamed_cfstring_.1042:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1041
	.quad	34                              ; 0x22

	.section	__TEXT,__cstring,cstring_literals
l_.str.1044:                            ; @.str.1044
	.asciz	"stale_before_begin"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1045
l__unnamed_cfstring_.1045:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1044
	.quad	18                              ; 0x12

.zerofill __DATA,__bss,_gConsecutiveFailures,4,2 ; @gConsecutiveFailures
	.section	__TEXT,__cstring,cstring_literals
l_.str.1047:                            ; @.str.1047
	.asciz	"begin"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1048
l__unnamed_cfstring_.1048:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1047
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.1050:                            ; @.str.1050
	.asciz	"[tapspam] session begin: gen=%d simulated=%d point=(%.1f,%.1f) delay=%.0fms base=%.1fHz max=%.1fHz tol=%.0f%% hold=%.0fms size=%.0f shape=%s button=(%.1f,%.1f)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1051
l__unnamed_cfstring_.1051:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1050
	.quad	159                             ; 0x9f

	.section	__TEXT,__cstring,cstring_literals
l_.str.1053:                            ; @.str.1053
	.asciz	"TapSpam spam timer could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1054
l__unnamed_cfstring_.1054:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1053
	.quad	39                              ; 0x27

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.1056
___block_literal_global.1056:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tsp_fast_timer_start_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.1058:                            ; @.str.1058
	.asciz	"watchdog_no_finger"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1059
l__unnamed_cfstring_.1059:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1058
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.1061:                            ; @.str.1061
	.asciz	"spam_start"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1062
l__unnamed_cfstring_.1062:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1061
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.1064:                            ; @.str.1064
	.asciz	"[tapspam] long press reached: spam start button=(%.1f,%.1f) size=%.0f shape=%s range=[target %.1f..%.1f Hz, max %.1f Hz]"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1065
l__unnamed_cfstring_.1065:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1064
	.quad	120                             ; 0x78

	.section	__TEXT,__cstring,cstring_literals
l_.str.1067:                            ; @.str.1067
	.asciz	"max_hold"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1068
l__unnamed_cfstring_.1068:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1067
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.1070:                            ; @.str.1070
	.asciz	"tsp_pick_tap_point failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1071
l__unnamed_cfstring_.1071:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1070
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.1073:                            ; @.str.1073
	.asciz	"pick_failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1074
l__unnamed_cfstring_.1074:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1073
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.1076:                            ; @.str.1076
	.asciz	"tap down failed: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1077
l__unnamed_cfstring_.1077:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1076
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.1079:                            ; @.str.1079
	.asciz	"[tapspam] tap down failed #%d: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1080
l__unnamed_cfstring_.1080:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1079
	.quad	33                              ; 0x21

	.section	__TEXT,__cstring,cstring_literals
l_.str.1082:                            ; @.str.1082
	.asciz	"down_failures"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1083
l__unnamed_cfstring_.1083:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1082
	.quad	13                              ; 0xd

.zerofill __DATA,__bss,_gPendingDownAt,8,3 ; @gPendingDownAt
.zerofill __DATA,__bss,_gPointSeq,8,3   ; @gPointSeq
	.section	__TEXT,__cstring,cstring_literals
l_.str.1085:                            ; @.str.1085
	.asciz	"naturalX"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1086
l__unnamed_cfstring_.1086:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1085
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.1088:                            ; @.str.1088
	.asciz	"naturalY"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1089
l__unnamed_cfstring_.1089:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1088
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.1091:                            ; @.str.1091
	.asciz	"index"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1092
l__unnamed_cfstring_.1092:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1091
	.quad	5                               ; 0x5

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_.1094
l__unnamed_nsconstantdoublenumber_.1094:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x0000000000000000              ; double 0

	.section	__TEXT,__cstring,cstring_literals
l_.str.1096:                            ; @.str.1096
	.asciz	"holdMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1097
l__unnamed_cfstring_.1097:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1096
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1098:             ; @OBJC_METH_VAR_NAME_.1098
	.asciz	"dictionaryWithObjectsAndKeys:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1099
_OBJC_SELECTOR_REFERENCES_.1099:
	.quad	l_OBJC_METH_VAR_NAME_.1098

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1100:             ; @OBJC_METH_VAR_NAME_.1100
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1101
_OBJC_SELECTOR_REFERENCES_.1101:
	.quad	l_OBJC_METH_VAR_NAME_.1100

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1102:             ; @OBJC_METH_VAR_NAME_.1102
	.asciz	"removeObjectAtIndex:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1103
_OBJC_SELECTOR_REFERENCES_.1103:
	.quad	l_OBJC_METH_VAR_NAME_.1102

	.section	__TEXT,__cstring,cstring_literals
l_.str.1105:                            ; @.str.1105
	.asciz	"[tapspam] tap #%lld down upright=(%.1f,%.1f) natural=(%.1f,%.1f) buttonUpright=(%.1f,%.1f) size=%.0f shape=%s interval=%.1fms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1106
l__unnamed_cfstring_.1106:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1105
	.quad	125                             ; 0x7d

	.section	__TEXT,__cstring,cstring_literals
l_.str.1108:                            ; @.str.1108
	.asciz	"tap up without a pending down"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1109
l__unnamed_cfstring_.1109:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1108
	.quad	29                              ; 0x1d

	.section	__TEXT,__cstring,cstring_literals
l_.str.1111:                            ; @.str.1111
	.asciz	"up failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1112
l__unnamed_cfstring_.1112:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1111
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.1114:                            ; @.str.1114
	.asciz	"tap up failed: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1115
l__unnamed_cfstring_.1115:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1114
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.1117:                            ; @.str.1117
	.asciz	"[tapspam] tap up failed: %@ -> emergency cancel"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1118
l__unnamed_cfstring_.1118:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1117
	.quad	47                              ; 0x2f

	.section	__TEXT,__cstring,cstring_literals
l_.str.1120:                            ; @.str.1120
	.asciz	"tap up failed (%@) and cancel_all failed (%@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1121
l__unnamed_cfstring_.1121:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1120
	.quad	45                              ; 0x2d

	.section	__TEXT,__cstring,cstring_literals
l_.str.1123:                            ; @.str.1123
	.asciz	"tap up failed (%@) and cancel exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1124
l__unnamed_cfstring_.1124:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1123
	.quad	43                              ; 0x2b

	.section	__TEXT,__cstring,cstring_literals
l_.str.1126:                            ; @.str.1126
	.asciz	"up_failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1127
l__unnamed_cfstring_.1127:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1126
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.1129:                            ; @.str.1129
	.asciz	"[tapspam] spam stopped: reason=%@ taps=%lld downs=%lld ups=%lld fault=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1130
l__unnamed_cfstring_.1130:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1129
	.quad	72                              ; 0x48

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.1132
___block_literal_global.1132:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tsp_pref_changed_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.p2align	3, 0x0                          ; @__block_literal_global.1134
___block_literal_global.1134:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tsp_pref_changed_block_invoke_2@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.1136:                            ; @.str.1136
	.asciz	"pref apply: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1137
l__unnamed_cfstring_.1137:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1136
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.1139:                            ; @.str.1139
	.asciz	"[tapspam] pref apply exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1140
l__unnamed_cfstring_.1140:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1139
	.quad	34                              ; 0x22

	.section	__TEXT,__cstring,cstring_literals
l_.str.1142:                            ; @.str.1142
	.asciz	"pref_changed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1143
l__unnamed_cfstring_.1143:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1142
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.1145:                            ; @.str.1145
	.asciz	"[tapspam] enabled but button show failed: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1146
l__unnamed_cfstring_.1146:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1145
	.quad	44                              ; 0x2c

	.section	__TEXT,__cstring,cstring_literals
l_.str.1148:                            ; @.str.1148
	.asciz	"[tapspam] prefs applied: enabled=%d shown=%d size=%.0f shape=%s opacity=%.2f delay=%.0f base=%.1f max=%.1f tol=%.0f hold=%.1f jitter=%.1f drag=%.0f maxHold=%.0f savedPos=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1149
l__unnamed_cfstring_.1149:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1148
	.quad	172                             ; 0xac

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_TapSpamButtonView
	.quad	_OBJC_CLASS_$_TapSpamButtonWindow

	.section	__DATA,__rl_ctors,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_tweak_name
	.quad	_tapspam_ctor
	.no_dead_strip	_tapspam_cancel
	.no_dead_strip	_tapspam_config
	.no_dead_strip	_tapspam_reset_position
	.no_dead_strip	_tapspam_set_enabled
	.no_dead_strip	_tapspam_simulate
	.no_dead_strip	_tapspam_status
	.section	__TEXT,__literal16,16byte_literals
	.p2align	2, 0x0                          ; @switch.table.tsp_refresh_geometry.1152
l_switch.table.tsp_refresh_geometry.1152:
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
	.asciz	"TapSpam"
	.section	__TEXT,__cstring,cstring_literals
l_rl_cn_0:
	.asciz	"TapSpamButtonView"
l_rl_sn_0:
	.asciz	"UIView"
l_rl_cn_1:
	.asciz	"TapSpamButtonWindow"
l_rl_sn_1:
	.asciz	"UIWindow"
	.section	__DATA,__rl_classes,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_cn_0
	.quad	l_rl_sn_0
	.quad	_OBJC_CLASS_$_TapSpamButtonView
	.quad	l_rl_cn_1
	.quad	l_rl_sn_1
	.quad	_OBJC_CLASS_$_TapSpamButtonWindow
.subsections_via_symbols
